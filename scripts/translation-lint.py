#!/usr/bin/env python3
"""Static localization linter for TauCetiClassic.

Uses only the Python 3 standard library (no PyYAML or external dependencies).
Checks:
  1. Mixed Cyrillic+Latin homoglyphs inside a single word (with glossary allowlist).
  2. English BYOND text macros (\\the, \\a, \\his, ...) in lines containing Cyrillic.
  3. Cyrillic text inside admin/debug/game/combat log calls and attack_log +=.
  4. All cases = list(...) definitions have exactly 6 non-empty string literals.
  5. Inheritance shadowing: subtype overrides name without overriding ancestor cases.
  6. Missing/invalid explicit gender on /obj, /turf, /area, /datum/reagent with cases.
  7. Proc calls directly inside CASE(...), C_CASE(...), CASEPLUS(...).
  8. Forbidden glossary terms/typos and disallowed EN terms in RU lines from glossary.yml.
"""

from __future__ import annotations

import argparse
from collections import defaultdict
import os
import re
import sys
from pathlib import Path
from typing import Any


CYRILLIC_RE = re.compile(r"[А-Яа-яЁё]")
LATIN_RE = re.compile(r"[A-Za-z]")
WORD_RE = re.compile(r"[A-Za-zА-Яа-яЁё]+")
ESC_BEFORE_CYR_RE = re.compile(r"(?<!\\)((?:\\\\)*)\\[ntrb](?=[А-Яа-яЁё])")
BYOND_EN_MACRO_RE = re.compile(
    r"(?<!\\)(?:\\\\)*\\(?:the|The|a|A|an|An|his|His|him|Him|himself|Himself)(?![A-Za-z0-9_])"
)
LOG_CALL_RE = re.compile(
    r"(?<!/)\b(?:log_admin|message_admins|log_debug|log_game|log_combat|msg_admin_attack)\s*\("
)
ATTACK_LOG_RE = re.compile(r"\battack_log\s*\+=")
CASE_CALL_RE = re.compile(r"\b(?:C_CASE|CASEPLUS|CASE)\s*\(")
PROC_CALL_IN_ARGS_RE = re.compile(r"[A-Za-z_]\w*\s*\(")
CASES_LIST_RE = re.compile(r"(?<![A-Za-z0-9_])(?:var/(?:list/)?)?cases\s*=\s*list\s*\(")

TYPE_HEADER_RE = re.compile(r"^(/[A-Za-z_][A-Za-z0-9_/]*)\s*$")
PARENT_TYPE_RE = re.compile(r"^parent_type\s*=\s*(/[A-Za-z_][A-Za-z0-9_/]*)\s*$")
NAME_ASSIGN_RE = re.compile(r"^(?:var/)?name\s*=\s*(.+)$")
GENDER_ASSIGN_RE = re.compile(r"^(?:var/)?gender\s*=\s*(\S+)\s*$")
CASES_ASSIGN_RE = re.compile(r"^(?:var/(?:list/)?)?cases\s*=\s*(.+)$")

QUOTED_DM_STR_RE = re.compile(r'^(?:"(?:\\.|[^"\\])*"|\{"[\s\S]*"\})$')

VALID_GENDERS = {"MALE", "FEMALE", "NEUTER", "PLURAL"}
GENDER_REQUIRED_ROOTS = ("/obj", "/turf", "/area", "/datum/reagent")
WORD_CHAR_CLASS = r"A-Za-zА-Яа-яЁё0-9_"


# ---------------------------------------------------------------------------
# Minimal stdlib YAML 1.2 parser (covers the simple structured glossary.yml)
# ---------------------------------------------------------------------------

def _strip_yaml_comment(line: str) -> str:
    in_single = False
    in_double = False
    esc = False
    for idx, ch in enumerate(line):
        if in_double:
            if esc:
                esc = False
            elif ch == "\\":
                esc = True
            elif ch == '"':
                in_double = False
        elif in_single:
            if ch == "'":
                in_single = False
        else:
            if ch == '"':
                in_double = True
            elif ch == "'":
                in_single = True
            elif ch == "#":
                if idx == 0 or line[idx - 1].isspace():
                    return line[:idx].rstrip()
    return line.rstrip()


def _parse_yaml_scalar(raw: str) -> Any:
    val = raw.strip()
    if val == "":
        return ""
    if val.startswith('"') and val.endswith('"') and len(val) >= 2:
        out: list[str] = []
        i = 1
        end = len(val) - 1
        while i < end:
            ch = val[i]
            if ch == "\\" and i + 1 < end:
                nxt = val[i + 1]
                if nxt == "n":
                    out.append("\n")
                elif nxt == "t":
                    out.append("\t")
                elif nxt == "r":
                    out.append("\r")
                elif nxt in ('"', "\\", "/"):
                    out.append(nxt)
                else:
                    out.append("\\" + nxt)
                i += 2
            else:
                out.append(ch)
                i += 1
        return "".join(out)
    if val.startswith("'") and val.endswith("'") and len(val) >= 2:
        return val[1:-1].replace("''", "'")
    low = val.lower()
    if low == "true":
        return True
    if low == "false":
        return False
    if low in ("null", "~"):
        return None
    if re.fullmatch(r"-?\d+", val):
        return int(val)
    return val


def _split_yaml_mapping(text: str) -> tuple[str, str] | None:
    in_single = False
    in_double = False
    esc = False
    for idx, ch in enumerate(text):
        if in_double:
            if esc:
                esc = False
            elif ch == "\\":
                esc = True
            elif ch == '"':
                in_double = False
        elif in_single:
            if ch == "'":
                in_single = False
        else:
            if ch == '"':
                in_double = True
            elif ch == "'":
                in_single = True
            elif ch == ":" and (idx + 1 == len(text) or text[idx + 1].isspace()):
                key = text[:idx].strip()
                if key:
                    return str(_parse_yaml_scalar(key)), text[idx + 1 :].strip()
    return None


def load_simple_yaml(text: str) -> Any:
    """Parse a clean subset of YAML 1.2 (dicts, lists, scalars) using stdlib only."""
    tokens: list[tuple[int, str]] = []
    for raw_line in text.splitlines():
        cleaned = _strip_yaml_comment(raw_line)
        if not cleaned.strip():
            continue
        indent = len(cleaned) - len(cleaned.lstrip(" "))
        tokens.append((indent, cleaned.lstrip(" ")))

    if not tokens:
        return {}

    def parse_block(index: int, expected_indent: int) -> tuple[Any, int]:
        if index >= len(tokens):
            return None, index
        indent, content = tokens[index]
        if content == "-" or content.startswith("- "):
            return parse_list(index, indent)
        return parse_dict(index, indent)

    def parse_list(index: int, list_indent: int) -> tuple[list[Any], int]:
        items: list[Any] = []
        while index < len(tokens):
            indent, content = tokens[index]
            if indent < list_indent or not (content == "-" or content.startswith("- ")):
                break
            if indent > list_indent:
                break
            after_dash = content[1:].lstrip(" ")
            index += 1
            if not after_dash:
                if index < len(tokens) and tokens[index][0] > list_indent:
                    item_val, index = parse_block(index, tokens[index][0])
                    items.append(item_val)
                else:
                    items.append(None)
                continue

            kv = _split_yaml_mapping(after_dash)
            if kv is not None:
                entry: dict[str, Any] = {}
                key, raw_val = kv
                entry_indent = list_indent + (len(content) - len(after_dash))
                if raw_val == "":
                    if index < len(tokens) and tokens[index][0] > list_indent:
                        val, index = parse_block(index, tokens[index][0])
                        entry[key] = val
                    else:
                        entry[key] = None
                else:
                    entry[key] = _parse_yaml_scalar(raw_val)

                # Parse sibling keys belonging to the same list item mapping
                while index < len(tokens):
                    next_indent, next_content = tokens[index]
                    if next_indent < entry_indent:
                        break
                    if next_indent == list_indent and (
                        next_content == "-" or next_content.startswith("- ")
                    ):
                        break
                    next_kv = _split_yaml_mapping(next_content)
                    if next_kv is None:
                        break
                    n_key, n_raw_val = next_kv
                    index += 1
                    if n_raw_val == "":
                        if index < len(tokens) and tokens[index][0] > next_indent:
                            n_val, index = parse_block(index, tokens[index][0])
                            entry[n_key] = n_val
                        else:
                            entry[n_key] = None
                    else:
                        entry[n_key] = _parse_yaml_scalar(n_raw_val)
                items.append(entry)
            else:
                items.append(_parse_yaml_scalar(after_dash))
        return items, index

    def parse_dict(index: int, dict_indent: int) -> tuple[dict[str, Any], int]:
        mapping: dict[str, Any] = {}
        while index < len(tokens):
            indent, content = tokens[index]
            if indent < dict_indent:
                break
            if indent > dict_indent:
                break
            if content == "-" or content.startswith("- "):
                break
            kv = _split_yaml_mapping(content)
            if kv is None:
                raise ValueError(f"Cannot parse YAML line: {content!r}")
            key, raw_val = kv
            index += 1
            if raw_val == "":
                if index < len(tokens) and tokens[index][0] > dict_indent:
                    val, index = parse_block(index, tokens[index][0])
                    mapping[key] = val
                else:
                    mapping[key] = None
            else:
                mapping[key] = _parse_yaml_scalar(raw_val)
        return mapping, index

    result, _ = parse_block(0, tokens[0][0])
    return result


# ---------------------------------------------------------------------------
# Comment strippers preserving newlines and string literals
# ---------------------------------------------------------------------------

def strip_dm_comments(text: str) -> str:
    """Replace DM // and /* */ comments with spaces while keeping line numbers intact."""
    out: list[str] = []
    i = 0
    n = len(text)
    in_str = False
    in_raw_str = False
    in_squote = False
    in_block = False
    while i < n:
        ch = text[i]
        nxt = text[i + 1] if i + 1 < n else ""
        if in_block:
            if ch == "*" and nxt == "/":
                out.append("  ")
                in_block = False
                i += 2
            elif ch == "\n":
                out.append("\n")
                i += 1
            else:
                out.append(" ")
                i += 1
        elif in_raw_str:
            if ch == '"' and nxt == "}":
                out.append('"}')
                in_raw_str = False
                i += 2
            else:
                out.append(ch)
                i += 1
        elif in_str:
            if ch == "\\" and i + 1 < n:
                out.append(ch)
                out.append(nxt)
                i += 2
            elif ch == '"':
                out.append(ch)
                in_str = False
                i += 1
            else:
                out.append(ch)
                i += 1
        elif in_squote:
            if ch == "\\" and i + 1 < n:
                out.append(ch)
                out.append(nxt)
                i += 2
            elif ch == "'":
                out.append(ch)
                in_squote = False
                i += 1
            else:
                out.append(ch)
                i += 1
        else:
            if ch == "/" and nxt == "*":
                out.append("  ")
                in_block = True
                i += 2
            elif ch == "/" and nxt == "/":
                while i < n and text[i] != "\n":
                    out.append(" ")
                    i += 1
            elif ch == "{" and nxt == '"':
                out.append('{"')
                in_raw_str = True
                i += 2
            elif ch == '"':
                out.append(ch)
                in_str = True
                i += 1
            elif ch == "'":
                out.append(ch)
                in_squote = True
                i += 1
            else:
                out.append(ch)
                i += 1
    return "".join(out)


def strip_js_comments(text: str) -> str:
    """Replace JS/TS // and /* */ comments with spaces while keeping line numbers intact."""
    out: list[str] = []
    i = 0
    n = len(text)
    in_str = ""
    in_block = False
    while i < n:
        ch = text[i]
        nxt = text[i + 1] if i + 1 < n else ""
        if in_block:
            if ch == "*" and nxt == "/":
                out.append("  ")
                in_block = False
                i += 2
            elif ch == "\n":
                out.append("\n")
                i += 1
            else:
                out.append(" ")
                i += 1
        elif in_str:
            if ch == "\\" and i + 1 < n:
                out.append(ch)
                out.append(nxt)
                i += 2
            elif ch == in_str:
                out.append(ch)
                in_str = ""
                i += 1
            else:
                out.append(ch)
                i += 1
        else:
            if ch == "/" and nxt == "*":
                out.append("  ")
                in_block = True
                i += 2
            elif ch == "/" and nxt == "/":
                while i < n and text[i] != "\n":
                    out.append(" ")
                    i += 1
            elif ch in ('"', "'", "`"):
                out.append(ch)
                in_str = ch
                i += 1
            else:
                out.append(ch)
                i += 1
    return "".join(out)


# ---------------------------------------------------------------------------
# DM paren / string scanning helpers
# ---------------------------------------------------------------------------

def extract_balanced_parens(text: str, open_paren_idx: int) -> tuple[str, int] | None:
    """Given index of '(', return (inner_text, close_paren_idx) respecting DM strings."""
    n = len(text)
    if open_paren_idx >= n or text[open_paren_idx] != "(":
        return None
    depth = 1
    i = open_paren_idx + 1
    in_str = False
    in_raw_str = False
    while i < n and depth > 0:
        ch = text[i]
        nxt = text[i + 1] if i + 1 < n else ""
        if in_raw_str:
            if ch == '"' and nxt == "}":
                in_raw_str = False
                i += 2
                continue
        elif in_str:
            if ch == "\\" and i + 1 < n:
                i += 2
                continue
            if ch == '"':
                in_str = False
        else:
            if ch == "{" and nxt == '"':
                in_raw_str = True
                i += 2
                continue
            if ch == '"':
                in_str = True
            elif ch == "(":
                depth += 1
            elif ch == ")":
                depth -= 1
                if depth == 0:
                    return text[open_paren_idx + 1 : i], i
        i += 1
    return None


def strip_dm_string_literals(text: str) -> str:
    """Blank out string literals in a DM expression to scan code tokens safely."""
    out: list[str] = []
    i = 0
    n = len(text)
    in_str = False
    in_raw_str = False
    while i < n:
        ch = text[i]
        nxt = text[i + 1] if i + 1 < n else ""
        if in_raw_str:
            if ch == '"' and nxt == "}":
                out.append("  ")
                in_raw_str = False
                i += 2
            else:
                out.append("\n" if ch == "\n" else " ")
                i += 1
        elif in_str:
            if ch == "\\" and i + 1 < n:
                out.append("  ")
                i += 2
            elif ch == '"':
                out.append(" ")
                in_str = False
                i += 1
            else:
                out.append("\n" if ch == "\n" else " ")
                i += 1
        else:
            if ch == "{" and nxt == '"':
                out.append("  ")
                in_raw_str = True
                i += 2
            elif ch == '"':
                out.append(" ")
                in_str = True
                i += 1
            else:
                out.append(ch)
                i += 1
    return "".join(out)


def split_top_level_commas(inner: str) -> list[str]:
    """Split a DM argument list by top-level commas, respecting strings and nesting."""
    items: list[str] = []
    cur: list[str] = []
    depth = 0
    in_str = False
    in_raw_str = False
    i = 0
    n = len(inner)
    while i < n:
        ch = inner[i]
        nxt = inner[i + 1] if i + 1 < n else ""
        if in_raw_str:
            cur.append(ch)
            if ch == '"' and nxt == "}":
                cur.append(nxt)
                in_raw_str = False
                i += 2
                continue
        elif in_str:
            cur.append(ch)
            if ch == "\\" and i + 1 < n:
                cur.append(nxt)
                i += 2
                continue
            if ch == '"':
                in_str = False
        else:
            if ch == "{" and nxt == '"':
                in_raw_str = True
                cur.append(ch)
                cur.append(nxt)
                i += 2
                continue
            if ch == '"':
                in_str = True
                cur.append(ch)
            elif ch in "([":
                depth += 1
                cur.append(ch)
            elif ch in ")]":
                depth -= 1
                cur.append(ch)
            elif ch == "," and depth == 0:
                tok = "".join(cur).strip()
                if tok:
                    items.append(tok)
                cur = []
                i += 1
                continue
            else:
                cur.append(ch)
        i += 1
    tok = "".join(cur).strip()
    if tok:
        items.append(tok)
    return items


def is_nonempty_dm_string(tok: str) -> bool:
    """Return True if tok is a single DM string literal with non-whitespace content."""
    if not QUOTED_DM_STR_RE.match(tok):
        return False
    if tok.startswith('{"') and tok.endswith('"}'):
        return bool(tok[2:-2].strip())
    return bool(tok[1:-1].strip())


def line_number_at(text: str, pos: int) -> int:
    return text.count("\n", 0, pos) + 1


# ---------------------------------------------------------------------------
# Linter implementation
# ---------------------------------------------------------------------------

def collect_files(root: Path) -> tuple[list[tuple[str, Path]], list[tuple[str, Path]]]:
    dm_files: list[tuple[str, Path]] = []
    tgui_files: list[tuple[str, Path]] = []

    code_dir = root / "code"
    if code_dir.is_dir():
        for dirpath, _, filenames in os.walk(code_dir):
            for fn in filenames:
                if fn.endswith(".dm"):
                    p = Path(dirpath) / fn
                    rel = p.relative_to(root).as_posix()
                    dm_files.append((rel, p))

    for tgui_pkg in ("tgui", "tgui-panel"):
        tgui_dir = root / "tgui" / "packages" / tgui_pkg
        if tgui_dir.is_dir():
            for dirpath, _, filenames in os.walk(tgui_dir):
                for fn in filenames:
                    if fn.endswith((".js", ".jsx", ".ts", ".tsx")):
                        p = Path(dirpath) / fn
                        rel = p.relative_to(root).as_posix()
                        tgui_files.append((rel, p))

    dm_files.sort(key=lambda x: x[0])
    tgui_files.sort(key=lambda x: x[0])
    return dm_files, tgui_files


def compile_term_regex(term: str, case_sensitive: bool, word_boundary: bool) -> re.Pattern[str]:
    flags = 0 if case_sensitive else re.IGNORECASE
    escaped = re.escape(term)
    if word_boundary:
        pat = rf"(?<![{WORD_CHAR_CLASS}]){escaped}(?![{WORD_CHAR_CLASS}])"
    else:
        pat = escaped
    return re.compile(pat, flags)


def run_lint(root: Path, glossary_path: Path, strict_gender: bool = True) -> int:
    if not glossary_path.is_file():
        print(f"ERROR: glossary file not found: {glossary_path}", file=sys.stderr)
        return 1

    glossary_text = glossary_path.read_text(encoding="utf-8")
    glossary = load_simple_yaml(glossary_text) or {}

    allowlist = glossary.get("allowlist") or {}
    hg_allow = allowlist.get("homoglyphs") or {}
    hg_allow_files = set(hg_allow.get("files") or [])
    hg_allow_entries_by_file: dict[str, list[dict[str, Any]]] = defaultdict(list)
    for entry in hg_allow.get("entries") or []:
        if isinstance(entry, dict) and entry.get("file"):
            hg_allow_entries_by_file[str(entry["file"])].append(entry)

    gl_allow = allowlist.get("glossary") or {}
    gl_allow_substrings = [str(s) for s in (gl_allow.get("substrings") or []) if s]
    gl_allow_entries_by_file: dict[str, list[dict[str, Any]]] = defaultdict(list)
    for entry in gl_allow.get("entries") or []:
        if isinstance(entry, dict) and entry.get("file"):
            gl_allow_entries_by_file[str(entry["file"])].append(entry)

    forbidden_rules: list[tuple[str, str, re.Pattern[str]]] = []
    for item in glossary.get("forbidden_terms") or []:
        term = str(item["term"])
        repl = str(item.get("replacement", ""))
        cs = bool(item.get("case_sensitive", True))
        wb = bool(item.get("word_boundary", False))
        forbidden_rules.append((term, repl, compile_term_regex(term, cs, wb)))

    forbidden_en_rules: list[tuple[str, str, re.Pattern[str]]] = []
    for item in glossary.get("forbidden_en_in_ru") or []:
        term = str(item["term"])
        repl = str(item.get("replacement", ""))
        cs = bool(item.get("case_sensitive", False))
        wb = bool(item.get("word_boundary", True))
        forbidden_en_rules.append((term, repl, compile_term_regex(term, cs, wb)))

    dm_files, tgui_files = collect_files(root)

    # Error buckets for all 8 checks
    errors: dict[str, list[str]] = {
        "homoglyphs": [],
        "byond_en_macros": [],
        "cyrillic_in_logs": [],
        "cases_format": [],
        "inheritance_shadowing": [],
        "missing_gender": [],
        "proc_in_case": [],
        "glossary": [],
    }
    warnings: list[str] = []

    def is_homoglyph_allowed(rel: str, lineno: int, word: str) -> bool:
        if rel in hg_allow_files:
            return True
        for entry in hg_allow_entries_by_file.get(rel, ()):
            e_line = entry.get("line")
            if e_line is not None and int(e_line) != lineno:
                continue
            e_word = entry.get("word")
            e_pat = entry.get("pattern")
            if e_word is not None:
                if word == str(e_word):
                    return True
            elif e_pat is not None:
                if str(e_pat) in word:
                    return True
            elif e_line is not None:
                return True
        return False

    def check_homoglyphs_and_glossary(rel: str, cleaned: str) -> None:
        file_gl_entries = gl_allow_entries_by_file.get(rel, ())
        for lineno, line in enumerate(cleaned.splitlines(), 1):
            # Skip empty lines quickly
            if not line.strip():
                continue

            has_cyr = bool(CYRILLIC_RE.search(line))
            if has_cyr:
                # Check 1: Mixed Cyrillic+Latin homoglyphs in a single word
                no_esc = ESC_BEFORE_CYR_RE.sub(r"\1 ", line)
                for m in WORD_RE.finditer(no_esc):
                    w = m.group(0)
                    if CYRILLIC_RE.search(w) and LATIN_RE.search(w):
                        if not is_homoglyph_allowed(rel, lineno, w):
                            errors["homoglyphs"].append(
                                f"{rel}:{lineno}: mixed Cyrillic+Latin word \"{w}\""
                            )

                # Check 8a: Forbidden Russian terms / typos
                for term, repl, rx in forbidden_rules:
                    if rx.search(line):
                        hint = f" -> use \"{repl}\"" if repl else ""
                        errors["glossary"].append(
                            f"{rel}:{lineno}: forbidden term \"{term}\"{hint}"
                        )

                # Check 8b: Forbidden English terms in Cyrillic lines
                if forbidden_en_rules:
                    masked_global = line
                    for sub in gl_allow_substrings:
                        if sub in masked_global:
                            masked_global = masked_global.replace(sub, " " * len(sub))
                    for term, repl, rx in forbidden_en_rules:
                        target = masked_global
                        for entry in file_gl_entries:
                            e_line = entry.get("line")
                            if e_line is not None and int(e_line) != lineno:
                                continue
                            e_term = entry.get("term")
                            if e_term is not None and str(e_term) != term:
                                continue
                            e_sub = entry.get("substring")
                            if e_sub and str(e_sub) in target:
                                s = str(e_sub)
                                target = target.replace(s, " " * len(s))
                        if rx.search(target):
                            hint = f" -> use \"{repl}\"" if repl else ""
                            errors["glossary"].append(
                                f"{rel}:{lineno}: forbidden English term \"{term}\" in Russian line{hint}"
                            )
            else:
                # Still check forbidden terms in case a rule is ASCII/non-Cyrillic
                for term, repl, rx in forbidden_rules:
                    if not CYRILLIC_RE.search(term) and rx.search(line):
                        hint = f" -> use \"{repl}\"" if repl else ""
                        errors["glossary"].append(
                            f"{rel}:{lineno}: forbidden term \"{term}\"{hint}"
                        )

    # Type tree state for checks 5 and 6
    types: dict[str, dict[str, Any]] = defaultdict(
        lambda: {
            "name": None,
            "name_loc": None,
            "cases": False,
            "cases_loc": None,
            "cases_null": False,
            "gender": None,
            "gender_loc": None,
            "parent_type": None,
        }
    )

    total_cases_lists = 0

    for rel, path in dm_files:
        raw = path.read_text(encoding="utf-8")
        cleaned = strip_dm_comments(raw)
        lines = cleaned.splitlines()

        # Checks 1 & 8 on DM file
        check_homoglyphs_and_glossary(rel, cleaned)

        # Check 2: BYOND English macros on lines with Cyrillic
        for lineno, line in enumerate(lines, 1):
            if CYRILLIC_RE.search(line) and BYOND_EN_MACRO_RE.search(line):
                errors["byond_en_macros"].append(
                    f"{rel}:{lineno}: English BYOND macro in Cyrillic line: {line.strip()[:100]}"
                )

        # Check 3a: Cyrillic inside log_admin/message_admins/log_debug/log_game/log_combat/msg_admin_attack
        for m in LOG_CALL_RE.finditer(cleaned):
            lineno = line_number_at(cleaned, m.start())
            # Ignore #define lines
            line_start = cleaned.rfind("\n", 0, m.start()) + 1
            if cleaned[line_start : m.start()].lstrip().startswith("#define"):
                continue
            paren_idx = m.end() - 1
            extracted = extract_balanced_parens(cleaned, paren_idx)
            if extracted is not None:
                inner, _ = extracted
                if CYRILLIC_RE.search(inner):
                    snippet = " ".join(inner.split())[:100]
                    errors["cyrillic_in_logs"].append(
                        f"{rel}:{lineno}: Cyrillic in {m.group(0).strip()}{snippet})"
                    )

        # Check 3b: Cyrillic in attack_log += statements
        for idx, line in enumerate(lines):
            if not ATTACK_LOG_RE.search(line):
                continue
            if line.lstrip().startswith("#define"):
                continue
            buf = line
            end_idx = idx
            while buf.rstrip().endswith("\\") and end_idx + 1 < len(lines):
                end_idx += 1
                buf += " " + lines[end_idx]
            if CYRILLIC_RE.search(buf):
                errors["cyrillic_in_logs"].append(
                    f"{rel}:{idx + 1}: Cyrillic in attack_log +=: {buf.strip()[:100]}"
                )

        # Check 4: All cases = list(...) definitions (type-level and proc-level)
        for m in CASES_LIST_RE.finditer(cleaned):
            total_cases_lists += 1
            lineno = line_number_at(cleaned, m.start())
            line_start = cleaned.rfind("\n", 0, m.start()) + 1
            if cleaned[line_start : m.start()].lstrip().startswith("#define"):
                continue
            paren_idx = m.end() - 1
            extracted = extract_balanced_parens(cleaned, paren_idx)
            if extracted is None:
                errors["cases_format"].append(
                    f"{rel}:{lineno}: unclosed cases = list(...)"
                )
                continue
            inner, _ = extracted
            elems = split_top_level_commas(inner)
            if len(elems) != 6:
                errors["cases_format"].append(
                    f"{rel}:{lineno}: expected 6 elements in cases = list(...), got {len(elems)}"
                )
                continue
            for pos, elem in enumerate(elems, 1):
                if not is_nonempty_dm_string(elem):
                    errors["cases_format"].append(
                        f"{rel}:{lineno}: element #{pos} in cases = list(...) is not a non-empty string: {elem}"
                    )

        # Check 7: Proc calls directly inside CASE/C_CASE/CASEPLUS
        for m in CASE_CALL_RE.finditer(cleaned):
            lineno = line_number_at(cleaned, m.start())
            line_start = cleaned.rfind("\n", 0, m.start()) + 1
            if cleaned[line_start : m.start()].lstrip().startswith("#define"):
                continue
            paren_idx = m.end() - 1
            extracted = extract_balanced_parens(cleaned, paren_idx)
            if extracted is None:
                continue
            inner, _ = extracted
            code_only = strip_dm_string_literals(inner)
            proc_match = PROC_CALL_IN_ARGS_RE.search(code_only)
            if proc_match:
                errors["proc_in_case"].append(
                    f"{rel}:{lineno}: proc call \"{proc_match.group(0)}\" inside {m.group(0).strip()}...)"
                )

        # Parse DM type definitions for checks 5 & 6
        current_type: str | None = None
        in_proc = False
        attr_indent: str | None = None
        i = 0
        while i < len(lines):
            line = lines[i]
            stripped = line.strip()
            if not stripped or stripped.startswith("#"):
                i += 1
                continue
            ws_len = len(line) - len(line.lstrip("\t "))
            if ws_len == 0:
                if stripped.startswith("/"):
                    if (
                        "(" in stripped
                        or "/proc/" in stripped
                        or "/verb/" in stripped
                        or stripped.endswith("/proc")
                        or stripped.endswith("/verb")
                    ):
                        current_type = None
                        in_proc = True
                        attr_indent = None
                    else:
                        mh = TYPE_HEADER_RE.match(stripped)
                        if mh:
                            current_type = mh.group(1)
                            in_proc = False
                            attr_indent = None
                            # Ensure entry exists
                            _ = types[current_type]
                        else:
                            current_type = None
                            in_proc = False
                            attr_indent = None
                else:
                    current_type = None
                    in_proc = False
                    attr_indent = None
                i += 1
                continue

            if current_type and not in_proc:
                leading_ws = line[:ws_len]
                # Skip nested proc/verb headers or deeper blocks
                if attr_indent is None:
                    # First attribute line establishes expected direct-attribute indentation
                    if re.match(r"^(?:proc|verb)\b", stripped):
                        in_proc = True
                        i += 1
                        continue
                    head = stripped.split("=", 1)[0]
                    if "(" in head:
                        in_proc = True
                        i += 1
                        continue
                    attr_indent = leading_ws

                if leading_ws != attr_indent:
                    i += 1
                    continue

                if re.match(r"^(?:proc|verb)\b", stripped):
                    i += 1
                    continue
                head = stripped.split("=", 1)[0]
                if "(" in head:
                    i += 1
                    continue

                start_line = i + 1
                mpt = PARENT_TYPE_RE.match(stripped)
                if mpt:
                    types[current_type]["parent_type"] = mpt.group(1)
                    i += 1
                    continue

                mn = NAME_ASSIGN_RE.match(stripped)
                if mn:
                    val = mn.group(1).strip()
                    if re.fullmatch(r'"(?:\\.|[^"\\])*"', val):
                        types[current_type]["name"] = val[1:-1]
                    else:
                        types[current_type]["name"] = val
                    types[current_type]["name_loc"] = f"{rel}:{start_line}"
                    i += 1
                    continue

                mg = GENDER_ASSIGN_RE.match(stripped)
                if mg:
                    types[current_type]["gender"] = mg.group(1).strip()
                    types[current_type]["gender_loc"] = f"{rel}:{start_line}"
                    i += 1
                    continue

                mc = CASES_ASSIGN_RE.match(stripped)
                if mc:
                    rhs = mc.group(1).strip()
                    if rhs == "null":
                        types[current_type]["cases_null"] = True
                        types[current_type]["cases"] = False
                        types[current_type]["cases_loc"] = f"{rel}:{start_line}"
                    elif re.match(r"^list\s*\(", rhs):
                        types[current_type]["cases"] = True
                        types[current_type]["cases_null"] = False
                        types[current_type]["cases_loc"] = f"{rel}:{start_line}"
                        # Advance past multiline cases = list(...) so inner lines aren't misread
                        open_idx = rhs.find("(")
                        buf = rhs
                        while extract_balanced_parens(buf, open_idx) is None and i + 1 < len(lines):
                            i += 1
                            buf += "\n" + lines[i]
                    i += 1
                    continue
            i += 1

    # Checks 1 & 8 on TGUI JS/JSX/TS/TSX files
    for rel, path in tgui_files:
        raw = path.read_text(encoding="utf-8")
        cleaned = strip_js_comments(raw)
        check_homoglyphs_and_glossary(rel, cleaned)

    # Check 5: Inheritance shadowing
    def get_parent(type_path: str) -> str | None:
        info = types.get(type_path)
        if info and info["parent_type"]:
            return info["parent_type"]
        idx = type_path.rfind("/")
        if idx <= 0:
            return None
        return type_path[:idx]

    def find_ancestor_field(type_path: str, field: str) -> tuple[Any, str | None]:
        cur = get_parent(type_path)
        visited = {type_path}
        while cur and cur not in visited:
            visited.add(cur)
            info = types.get(cur)
            if info:
                if field == "cases" and info["cases_null"]:
                    return None, cur
                if field == "cases" and info["cases"]:
                    return True, cur
                if field != "cases" and info[field] is not None:
                    return info[field], cur
            cur = get_parent(cur)
        return None, None

    for tpath in sorted(types):
        info = types[tpath]
        if info["name"] is None:
            continue
        if info["cases"] or info["cases_null"]:
            continue
        anc_has_cases, anc_cases_type = find_ancestor_field(tpath, "cases")
        if not anc_has_cases or anc_cases_type is None:
            continue
        anc_name, _ = find_ancestor_field(tpath, "name")
        if anc_name is not None and info["name"] == anc_name:
            continue
        anc_cases_name = types[anc_cases_type]["name"]
        if anc_cases_name is None:
            anc_cases_name, _ = find_ancestor_field(anc_cases_type, "name")
        if anc_cases_name is not None and info["name"] == anc_cases_name:
            continue
        errors["inheritance_shadowing"].append(
            f"{info['name_loc']}: {tpath} overrides name=\"{info['name']}\" "
            f"without overriding cases inherited from {anc_cases_type} "
            f"(ancestor name=\"{anc_name}\")"
        )

    # Check 6: Missing or invalid explicit gender on /obj, /turf, /area, /datum/reagent with cases
    gender_checked = 0
    for tpath in sorted(types):
        info = types[tpath]
        if not info["cases"]:
            continue
        if not any(tpath == r or tpath.startswith(r + "/") for r in GENDER_REQUIRED_ROOTS):
            continue
        gender_checked += 1
        g = info["gender"]
        if g not in VALID_GENDERS:
            msg = (
                f"{info['cases_loc']}: {tpath} defines cases without valid explicit gender "
                f"(found: {g!r})"
            )
            if strict_gender:
                errors["missing_gender"].append(msg)
            else:
                warnings.append(msg)

    # Print report
    print(
        f"translation-lint: scanned {len(dm_files)} DM files, {len(tgui_files)} TGUI files, "
        f"{len(types)} DM types, {total_cases_lists} cases=list() defs, "
        f"{gender_checked} gender-checked types"
    )

    check_order = [
        ("homoglyphs", "1. Homoglyphs (Cyrillic+Latin)"),
        ("byond_en_macros", "2. English BYOND macros in Cyrillic lines"),
        ("cyrillic_in_logs", "3. Cyrillic in log_*/attack_log"),
        ("cases_format", "4. cases = list(...) format (6 non-empty strings)"),
        ("inheritance_shadowing", "5. Inheritance shadowing (name without cases)"),
        ("missing_gender", "6. Explicit gender on types with cases"),
        ("proc_in_case", "7. Proc calls inside CASE/C_CASE/CASEPLUS"),
        ("glossary", "8. Glossary forbidden terms"),
    ]

    total_errors = 0
    for key, label in check_order:
        items = errors[key]
        total_errors += len(items)
        status = "PASS" if not items else "FAIL"
        print(f"[{status}] {label}: {len(items)} error(s)")
        for item in items:
            print(f"  - {item}")

    if warnings:
        print(f"[WARN] Gender warnings: {len(warnings)}")
        for w in warnings:
            print(f"  - {w}")

    if total_errors:
        print(f"\ntranslation-lint FAILED with {total_errors} error(s).")
        return 1

    print("\ntranslation-lint PASSED (0 errors).")
    return 0


def main() -> int:
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    if hasattr(sys.stderr, "reconfigure"):
        sys.stderr.reconfigure(encoding="utf-8", errors="replace")

    parser = argparse.ArgumentParser(description="TauCetiClassic localization linter")
    parser.add_argument("--root", default=".", help="Repository root directory (default: .)")
    parser.add_argument(
        "--glossary",
        default=None,
        help="Path to glossary.yml (default: <root>/docs/translation/glossary.yml)",
    )
    gender_group = parser.add_mutually_exclusive_group()
    gender_group.add_argument(
        "--strict-gender",
        dest="strict_gender",
        action="store_true",
        default=True,
        help="Fail on missing/invalid explicit gender (default)",
    )
    gender_group.add_argument(
        "--warn-gender",
        dest="strict_gender",
        action="store_false",
        help="Report missing/invalid explicit gender as warnings only",
    )
    args = parser.parse_args()

    root = Path(args.root).resolve()
    glossary_path = (
        Path(args.glossary).resolve()
        if args.glossary
        else root / "docs" / "translation" / "glossary.yml"
    )
    return run_lint(root, glossary_path, strict_gender=args.strict_gender)


if __name__ == "__main__":
    sys.exit(main())
