# Общий план локализации TauCetiClassic v2.0

Этот документ заменяет устаревшую 3-этапную схему из [wiki/Перевод](https://wiki.taucetistation.org/%D0%9F%D0%B5%D1%80%D0%B5%D0%B2%D0%BE%D0%B4) и расширяет [TRANSLATION.md](../../.github/wiki/TRANSLATION.md). Основан на аудите кодовой базы `upstream/master @ 90c8ac555e` (см. [AUDIT.md](AUDIT.md)). Подробная нарезка на атомарные пакеты задач для PR / ИИ-агентов вынесена в [BACKLOG.md](BACKLOG.md).

---

## 1. Принципы новой стратегии (v2.0)

1. **Сначала фундамент и автоматика (Этап 0), потом массовый перевод.** Ни один новый батч не должен уходить в `master` без фикса P0-багов, безопасного `case_ru()`, CI-линтера и юнит-теста на shadowing.
2. **Строгий граф зависимостей вместо размытых «Этапов 1–3».** Сначала слой восприятия и UI (Этап 1) параллельно со словарями сущностей (Этап 2), затем геймплейные сообщения с `CASE()`/`gender` (Этап 3), затем зависимые системы вроде R&D, фабрикаторов и целей антагов (Этап 4), и только в конце legacy-UI, вербы и массовый перевод карт `.dmm` (Этап 5).
3. **Эволюционная совместимость.** Не ломаем уже написанные `759` определений `cases` и `330` вызовов `CASE()`, а делаем сам механизм безопасным (проверка границ, `null`, `name != initial(name)`).
4. **Атомарность и нулевые изменения логики.** Один PR / сессия агента = один пакет задач (`WP-X.Y`), без ребаланса, фич и правок механик (кроме инфраструктурных PR Этапа 0).
5. **Обязательный глоссарий и контроль качества на CI.** Всё, что можно проверить машиной (6 падежей, shadowing, гомоглифы, `log_admin`, английские макросы в русском тексте, глоссарий, сборка TGUI), проверяется машиной.

---

## 2. Дорожная карта и граф зависимостей

```mermaid
flowchart TD
    S0["Этап 0: Фундамент (багфиксы P0/P1, ядро case_ru, CI-линтеры, глоссарий)"]
    S1["Этап 1: Слой восприятия (клиент, tgui-panel, TGUI, examine, чат/радио, профессии, антог-интро)"]
    S2["Этап 2: Сущности (cases + gender + desc для зон, реагентов, органов, одежды, предметов, машин)"]
    S3["Этап 3: Геймплейные интеракции по отделам (to_chat / visible_message с CASE)"]
    S4["Этап 4: Зависимые системы (R&D/дизайны, фабрикаторы, цели антагов, гейммоды)"]
    S5["Этап 5: Legacy UI (NanoUI, browse HTML), вербы, карты .dmm"]
    S6["Этап 6: Аудит остатков, политика для новых PR, опциональные/OOC модули"]

    S0 --> S1
    S0 --> S2
    S1 --> S3
    S2 --> S3
    S2 --> S4
    S3 --> S4
    S2 --> S5
    S3 --> S5
    S4 --> S6
    S5 --> S6
```

---

## 3. Техническая спецификация ядра локализации

Затрагиваемые файлы: [datum.dm](../../code/datums/datum.dm), [_translation.dm](../../code/__DEFINES/_translation.dm), [text.dm](../../code/__HELPERS/text.dm).

### 3.1. Безопасная процедура `case_ru()` вместо небезопасного тернарного макроса

Сохраняем обратную совместимость со всеми существующими вызовами `CASE(datum, case)`, переводя макрос на вызов процедуры (убирает тройное вычисление аргумента, `null`-краши, out-of-bounds и проблему устаревших `cases` при переопределении `name` в картах и в рантайме):

```dm
// code/datums/datum.dm
/// Если true — cases заданы/обновлены программно и не должны сбрасываться при name != initial(name)
var/custom_cases = FALSE

/// Хелпер для безопасного суффикса/метки, сохраняющего склонения (этикетки, APC и т.п.)
/datum/proc/set_ru_cases(list/new_cases)
	cases = new_cases
	custom_cases = TRUE

/datum/proc/append_ru_cases_suffix(suffix)
	if(length(cases) < PREPOSITIONAL_CASE)
		return FALSE
	var/list/updated = cases.Copy()
	for(var/i in NOMINATIVE_CASE to PREPOSITIONAL_CASE)
		updated[i] = "[updated[i]][suffix]"
	cases = updated
	custom_cases = TRUE
	return TRUE

/// Виртуальный прок (без запрещённого оператора `:`)
/datum/proc/get_ru_name(case_id = NOMINATIVE_CASE)
	if(case_id >= NOMINATIVE_CASE && length(cases) >= case_id && cases[case_id])
		return cases[case_id]
	return "[src]"

// Переопределение в /atom (code/game/atoms.dm)
/atom/get_ru_name(case_id = NOMINATIVE_CASE)
	// Если имя переопределено картой (.dmm) или в рантайме без обновления cases — не врём старым переводом
	if(name != initial(name) && !custom_cases)
		return name
	if(case_id >= NOMINATIVE_CASE && length(cases) >= case_id && cases[case_id])
		return cases[case_id]
	return name

// code/__HELPERS/text.dm (или отдельный code/__HELPERS/translation.dm)
/proc/case_ru(datum/D, case_id = NOMINATIVE_CASE)
	if(!D)
		return ""
	if(istext(D))
		return D
	if(!istype(D, /datum))
		return "[D]"
	return D.get_ru_name(case_id)

/proc/case_ru_plus(datum/D, case_id = NOMINATIVE_CASE)
	if(!D)
		return ""
	if(istext(D))
		return D
	if(!istype(D, /datum))
		return "[D]"
	var/has_ru = (case_id >= NOMINATIVE_CASE && length(D.cases) >= case_id && D.cases[case_id])
	if(isatom(D))
		var/atom/A = D
		if(!has_ru || (A.name != initial(A.name) && !A.custom_cases))
			return A.name
		return "\the [A.name] ([capitalize(A.cases[case_id])])"
	return D.get_ru_name(case_id)
```

> [!WARNING]
> По [CODE_CONVENTION.md](../../.github/wiki/CODE_CONVENTION.md) оператор `:` запрещён. Для фоллбека на `name` у `/datum/reagent` аналогично переопределить `/datum/reagent/get_ru_name(case_id = NOMINATIVE_CASE)`.
> Учитывать два ограничения BYOND DM:
> 1. `name != initial(name) && !custom_cases` затронет не только `apc.dm`, но и другие уже локализованные объекты с динамическим изменением `name` (в частности [_implantcase.dm](../../code/game/objects/items/weapons/implants/_implantcase.dm#L29), `L47` и [_implanter.dm](../../code/game/objects/items/weapons/implants/_implanter.dm#L27)) — для них нужно сохранять/обновлять `cases` с `custom_cases = TRUE`.
> 2. В DM `initial()` не работает для `list`-переменных (всегда возвращает `null`), поэтому сбрасывать `cases = initial(cases)` нельзя.

```dm
// В code/__DEFINES/_translation.dm
#define CASE(datum, case) case_ru(datum, case)
#define C_CASE(datum, case) capitalize(case_ru(datum, case))
#define CASEPLUS(datum, case) case_ru_plus(datum, case)
```

### 3.2. Исправление макросов родов и местоимений в `_translation.dm`

1. Обернуть **каждый** аргумент и **весь** макрос в скобки `(...)`, переписать цепочки `&&`/`||` на тернарный оператор `? :` — это чинит баг с пустой строкой `""` в `ANYMORPH` и защищает от приоритета операторов:

```dm
#define ANYMORPH(atom, w_male, w_female, w_neuter, w_plural) \
	((atom).gender == MALE ? (w_male) : \
	((atom).gender == FEMALE ? (w_female) : \
	((atom).gender == NEUTER ? (w_neuter) : (w_plural))))
```

2. Исправить средний род (`NEUTER`) на нормативный русский язык:
   - `THEIR_RU`: `"этого"` → `"его"`
   - `TO_RU`: `"этому"` → `"ему"`
   - `TO2_RU`: `"этому"` → `"нему"`
   - `THEM_RU`: `"это"` → `"его"`
   - `THEM2_RU`: `"этого"` → `"него"`
   - `BY_RU`: `"этим"` → `"им"`
   - `IN_RU`: `"этом"` → `"нём"`
   - `ABOUT_RU`: `"об этом"` → `"о нём"`
   *(На срезе `90c8ac555e` у `THEIR_RU`..`ABOUT_RU` нет вызовов в коде вне `_translation.dm`.)*
3. Добавить `BY2_RU(atom)` для творительного падежа с предлогом (`"ним"` / `"ней"` / `"ним"` / `"ними"` — «с ним», «под ней», «над ними»).
4. При использовании макросов родов в цикле/со сложным выражением сначала сохранять объект в локальную переменную (`var/atom/A = get_target()`), чтобы не вычислять выражение многократно.

### 3.3. Исправление `pluralize_russian()` и `capitalize()` в `text.dm`

```dm
/proc/pluralize_russian(n, one, two, five)
	if(!five)
		five = two
	// Дробные числа в русском языке всегда требуют родительный ед. ч.: "1.5 юнита", "2.3 секунды"
	if(n != round(n))
		return two
	n = abs(n) % 100
	if(5 <= n && n <= 20)
		return five
	n %= 10
	switch(n)
		if(1)
			return one
		if(2 to 4)
			return two
		else
			return five

/proc/capitalize(text)
	if(!length(text))
		return ""
	return uppertext(text[1]) + copytext(text, 1 + length(text[1]))
```

Унификация `PLURALIZE_RUSSIAN_POINTS`: все `PLUR_*` макросы возвращают **только слово без числа** (`"очко"`/`"очка"`/`"очков"`). В [scoreboard.dm](../../code/game/gamemodes/scoreboard.dm#L160-L175) явно выводить число перед макросом.

---

## 4. Матрица правил: `name` / `id` / `title` vs `cases` vs `gender`

| Тип сущности | Трогать `name` / `id` / `title`? | Как переводить | `gender` |
| --- | --- | --- | --- |
| `/atom` (`/obj`, `/mob`, `/turf`, `/area`) | **НЕТ** | `cases = list(...)` (6 форм) + `desc` | **Обязательно** для `/obj`, `/turf`, `/area` по русскому роду (`MALE`, `FEMALE`, `NEUTER`, `PLURAL`). Для `/mob` — биологический пол. |
| `/datum/reagent` | **НЕТ (`id` и `name`)** | `cases = list(...)` + `description` + `taste_message` | По русскому роду реагента (`MALE`/`FEMALE`/`NEUTER`); сначала объявить `var/gender = NEUTER` в `/datum/reagent` |
| `/datum/job` | **НЕТ (`title`)** | `ru_title` + `cases` + хелпер `job_ru_title(title)` / `job_case(title, case)` | `var/gender` на `/datum/job` не заводится — в сообщениях используется `gender` моба-игрока |
| `/datum/role`, `/datum/faction` | **НЕТ (`name`/`id`)** | Отдельные отображаемые поля `ru_name` / `cases` | По контексту |
| `/datum/design`, `/datum/gene`, `/datum/event_meta`, `/datum/subsystem` | **НЕТ (`id`/`name`)** | Отображаемое поле (`ru_name`/`cases`) или кэшируемый хелпер по `build_path` | По целевому объекту |
| `/atom/movable/screen/alert`, `/datum/ai_laws`, `/datum/status_effect`, `/datum/spawner_menu` | **ДА (допустимо)** | Прямой перевод `name` и `desc` (проверить, что нет строковых сравнений в коде/сейвфайлах) | При необходимости |
| `/datum/quality`, заклинания, ритуалы | **Осторожно (проверить сейвы и поиск по имени!)** | Если не используется как ключ сохранения/поиска — можно `name`, иначе `cases`/`ru_name` | При необходимости |

**Оформление `cases`:**
- Строго **6 элементов** в порядке: `NOMINATIVE`, `GENITIVE`, `DATIVE`, `ACCUSATIVE`, `ABLATIVE`, `PREPOSITIONAL`.
- **Строчная буква** в начале всех форм, кроме имён собственных и аббревиатур (`КПП`, `КСН Исход`, `Центком`, `НТС Велосити`, `ИИ`). В начале предложения — всегда `C_CASE(x, ...)`.
- **Правило наследования:** добавляя `cases` родителю, обязательно либо прописать `cases` всем подтипам с другим `name`, либо не вешать `cases` на абстрактный/обобщающий родитель.

---

## 5. Специальные технические решения для сложных подсистем

### 5.1. Химия и реагенты (`code/modules/reagents/`)
- **`id` не трогать никогда** (ключ `global.chemical_reagents_list`, рецепты, [chemistry_tests.dm](../../code/unit_tests/chemistry_tests.dm), аллергии).
- `/datum/reagent` уже наследует `var/list/cases` от `/datum`, **но не имеет `var/gender`** (встроена только у `/atom`) — в `WP-0.6` явно объявить `var/gender = NEUTER` в `/datum/reagent` ([Chemistry-Reagents.dm](../../code/modules/reagents/Chemistry-Reagents.dm)).
- Добавить `/datum/reagent/get_ru_name(case_id = NOMINATIVE_CASE)` и `/datum/reagents/proc/get_master_reagent_ru_name(case_id = NOMINATIVE_CASE)`.
- Перевести `cases`, `description`, `taste_message` в `reagent_types/*.dm` (582 реагента), затем перевести вывод в `examine()`, `ChemDispenser`, `Sleeper`, `BodyScanner` и этикетки.

### 5.2. Профессии (`code/game/jobs/`)
- **`title` не трогать** — используется в БД, `preferences_savefile.dm`, банах, `assigned_role ==` по всему коду.
- Добавить в `/datum/job` поля `var/ru_title` и `cases` (6 форм), а также переопределить `/datum/job/get_ru_name(case_id = NOMINATIVE_CASE)` (иначе базовый `/datum/proc/get_ru_name()` вернёт `"[src]"` = `"/datum/job/..."` вместо `ru_title || title`).
- Добавить в `/datum/department` ([_departament.dm](../../code/game/jobs/_departament.dm)) `var/ru_title` / `cases` и аналогичный фоллбек (словарь `SSjob.name_departments`).
- Добавить глобальные хелперы `job_ru_title(title)` и `job_case(title, case_id = NOMINATIVE_CASE)` по словарю `SSjob?.name_occupations?[title]` (не вызывать `SSjob.GetJob()` без проверки инициализации — он вызывает `CRASH()` до старта `SSjob`).
- Использовать их в UI, ID-картах, КПК, целях антагонистов (вместо сырого `[target.assigned_role]`), скорборде, манифесте и лобби.

### 5.3. Осмотр (`examine()` в `atoms.dm` и `human/examine.dm`)
- Переводится централизованно в **Этапе 1**, чтобы сразу убрать гибридный вывод на всём сервере.
- В `/atom/proc/get_examine_name()` заменить `"\a [name]."` на `[CASE(src, NOMINATIVE_CASE)]` (убрав английские артикли `"a"`/`"some"` и заменив `"That's "` → `"Это "`).
- В `/atom/proc/examine()` перевести `"It contains:"`, `"[vol] units of liquid."`, `"Nothing."`, использовать `PLUR_UNITS()` и `R.get_ru_name(GENITIVE_CASE)`.

### 5.4. Политика по UI-стекам
| Стек | Решение | Важные ограничения |
| --- | --- | --- |
| **TGUI** (`64` интерфейса) | **Главный приоритет (Этап 1)** | НЕ переводить ключи `act('...')` и `data.*`. Обязательно проверять `NODE_VERSION=20 bash scripts/build_tgui.sh`! |
| **`tgui-panel`** (`47` файлов) | **Этап 1** | Настройки чата, вкладки, кнопки — только UI-текст; не трогать ключи Redux/localStorage |
| **`interface/skin.dmf`** | **Этап 1** | Перевести заголовки окон/кнопок, НЕ трогать `command=` и `id=` элементов |
| **NanoUI** (`17` шаблонов) | **Этап 5 (заморозить перевод кандидатов на порт)** | Не тратить время на перевод `.tmpl`, которые скоро переедут на TGUI (как `dna_modifier.tmpl` → `DnaModifier.js` в `#14267`); переводить `.tmpl` только для долгоживущих консолей (`pda.tmpl`, `rdconsole.tmpl`, `identification_computer.tmpl`, `air_alarm.tmpl`) |
| **Raw HTML** (`browse()` / `datum/browser`) | **Этап 5** | Переводить только текст внутри тегов; НЕ трогать `href='byond://?src=\ref[src];...'`, имена параметров и ветки `Topic()` |

### 5.5. Карты (`.dmm`)
- **Не править карты массово вручную на ранних этапах.** Проверка `name != initial(name) && !custom_cases` в `/atom/get_ru_name()` предотвращает показ неверного перевода на `9 536` переопределениях.
- На Этапе 5 выполнить полуавтоматическую выгрузку уникальных `name=`/`desc=` в словарь (JSON/CSV), вычитать переводы и применить Python-скриптом с сохранением TGM-формата, прогоном `scripts/maps-tgm-checker.py`, `dmm-merge-tool` и unit-тестов всех 6 карт CI (`boxstation`, `gamma`, `delta`, `falcon`, `prometheus`, `stroechka`).

### 5.6. R&D, фабрикаторы и цели антагонистов
- Переводятся строго **после Этапа 2** (когда у создаваемых/целевых предметов и зон уже есть `cases` и `gender`).
- В BYOND DM нельзя вызывать `CASE(build_path, ...)` на тайппасе (рантайм) и `initial(path.cases)` для списков всегда возвращает `null`. Поэтому в `designs.dm` и фабрикаторах (`autolathe`, `protolathe`, `circuit_imprinter`) использовать один из рабочих подходов: задавать `ru_name` / `cases` в `/datum/design` и `/datum/autolathe_recipe`, использовать текстовую `var/ru_name` у атомов (`initial(A.ru_name)` работает для строк), либо кэшируемый маппинг/хелпер по `build_path`.
- В целях антагонистов обязательно использовать `job_case()` и `CASE()` — это устраняет причину отката `#12935`.

### 5.7. Строгий стоп-лист (НЕ переводим)
- `log_admin()`, `message_admins()`, `log_debug()`, `log_game()`, `log_combat()`, `attack_log +=`, `msg_admin_attack()`, `WARNING()`, `CRASH()`, `stack_trace()`, техлоги подсистем.
- Технические `id`, `tag`, `icon_state`, пути типов, ключи JSON/БД/сейвфайлов, параметры `href`/`Topic`/`tgui_act`.
- Админ-инструменты (`code/modules/admin/`, `datumvars.dm`, `buildmode`) и юнит-тесты — остаются на английском (кроме опционального пересмотра в самом конце Этапа 6).

---

## 6. Автоматизация и CI-контроль качества

### 6.1. Новый Python-линтер `scripts/translation-lint.py`
Подключить в [run-test.sh](../../test/run-test.sh) внутри `run_code_tests`:
1. Запрет смешанных кириллица+латиница гомоглифов внутри одного слова (с явным allowlist для `admin.dm:68`, `language.dm`, `negativeish.dm`, `tables_racks.dm`, `events.dm:155`, `gamemode.dm:105`).
2. Запрет BYOND-английских макросов (`\the`, `\a`, `\his`, `\him`, `\himself`) в строках с кириллицей.
3. Запрет кириллицы внутри `log_admin()`, `message_admins()`, `log_debug()`, `log_game()`, `log_combat()`, `attack_log +=`, `msg_admin_attack()`.
4. Статическая проверка всех `cases = list(...)` по дереву типов: ровно `6` строковых элементов, нет пустых строк.
5. **Детектор inheritance shadowing** по дереву типов: если подтип меняет `name` относительно родителя с `cases`, но не переопределяет `cases` → fail со списком нарушителей.
6. Отчёт по типам с `cases`, у которых не задан `gender` (на этапе миграции — warning/allowlist, после завершения — fail).
7. Запрет вызовов процедур внутри `CASE(...)`.
8. Проверка глоссария и запрещённых опечаток из `docs/translation/glossary.yml` (`ЦентКом`, `ПДА`, `НаноТрайзен`, `Возгарание`, `сначало` и т.д.).

### 6.2. Новый юнит-тест `code/unit_tests/translation_tests.dm`
*(В BYOND DM `initial()` не работает для списков, а массово инстанцировать все `subtypesof(/datum)`/`/atom` небезопасно — поэтому полная проверка дерева типов выполняется в `scripts/translation-lint.py`, а юнит-тест проверяет рантайм-поведение и уже созданные реестры.)*
1. Рантайм-тесты ядра: `case_ru()`, `case_ru_plus()`, `get_ru_name()`, `append_ru_cases_suffix()`, `ANYMORPH()` (включая `""`!), `pluralize_russian()` (включая дробные числа), `capitalize()` (включая `""`), `job_ru_title()`/`job_case()`, `get_master_reagent_ru_name()`.
2. Проверка уже инстанцированных реестров: `global.chemical_reagents_list`, `SSjob.all_occupations`, `all_areas` — для записей с ненулевым `cases`: `length(cases) == 6`, все элементы непустые строки, нет out-of-bounds.

---

## 7. Стайлгайд и Глоссарий v2.0

Планируемый машиночитаемый файл: `docs/translation/glossary.yml` (источник истины и для людей, и для `translation-lint.py`, и для ИИ-агентов).

### 7.1. Языковые правила
- **Обращение:** строго **«Вы»** (со строчной в середине фразы: «вы», «ваш», «вам») во всех системных, UI- и экшен-сообщениях. «Ты» допустимо только в репликах NPC, художественных текстах религии, галлюцинациях и разговорных описаниях квирков.
- **Время действий:** **настоящее время** («Вы открываете...», «[user] вставляет...»).
- **Буква «ё»:** **всегда писать «ё»** (в т.ч. «ещё», «всё», «лёгкий», «приём», «мёртвый») — в соответствии с актуальным PR `#14629`.
- **Переносы строк:** `<br>` в HTML и `to_chat()`; `\n` — только в plain-text (`tgui_alert`, `input`, текстовые поля без HTML-рендера).

### 7.2. Стартовая таблица глоссария (унификация противоречий)

| Оригинал | Каноничный перевод | Запрещено / статус |
| --- | --- | --- |
| `CentComm` / `Central Command` | `Центком` / `Центральное Командование` (сокр. `ЦК`) | Запретить `ЦентКом` |
| `NanoTrasen` | `НаноТрейзен` *(к утверждению: `НаноТрейзен` — 56 вхождений vs `Нанотрейзен` — 12)* | Запретить `НаноТрайзен`, `Nanotrasen` в RU-тексте |
| `PDA` | `КПК` | Запретить `ПДА`, `PDA` в RU-тексте |
| `Bluespace` | `блюспейс` | — |
| `Phoron` / `Plasma` (ксено) | `форон` (минерал/газ) / `плазма` (ксеноморфы) | Не путать! |
| `Plating` | `обшивка` | Заменить остатки `покрытие` в контексте обшивки (`floor.dm`) |
| `Catwalk` / `Rods` | `помост` / `стержни` | Уже в вики |
| `Airlock` | `шлюз` | *(зафиксировать)* |
| `APC` | `электрощит` *(к утверждению: `электрощит` vs `ЛКП`)* | Унифицировать с `apc.dm` и `Apc.js` |
| `Units` (реагенты) | `юниты` (`PLUR_UNITS`) | Унифицировать с `единицы` (`_implantcase.dm`) |
| `Brute` / `Burn` / `Tox` / `Oxy` | `механические` / `термические` / `интоксикация` / `асфиксия` | Соответствует сканеру тела (`#12174`) |
| `Changeling` / `Blob` / `Shadowling` | `генокрад` / `блоб` / `шедоулинг` | Уже в вики |
| `Captain` / `HoP` / `HoS` / `RD` / `CMO` / `CE` | `Капитан` / `Глава Персонала (ГП)` / `Глава Службы Безопасности (ГСБ)` / `Научный руководитель (НР/ДИР)` / `Главный врач (ГВ)` / `Главный инженер (ГИ)` | Унифицировать с вики `Directory` (убрать `СМО`/`ХоС`/`РД` в системных текстах) |
| `AI` / `Cyborg` / `pAI` / `QM` / `IAA` / `Blueshield` | `ИИ` / `киборг` / `пИИ` / `квартирмейстер (КМ)` / `агент внутренних дел (АВД)` / `офицер Blueshield` | Согласовано с `ai_laws.dm` и вики |

---

## 8. Регламент работы с ИИ-агентом (AI-Assisted Workflow)

### 8.1. Размер батча и границы PR
- **1 сессия агента = 1 PR = 1 пакет (`WP-X.Y`)** из [BACKLOG.md](BACKLOG.md).
- Оптимальный размер: **3–15 файлов** или **150–400 переводимых строк**.
- **Запрещено** в одном PR смешивать перевод с рефакторингом логики, изменением баланса или переписыванием механик.

### 8.2. Шаблон промпта для агента

```text
Задача: выполнить пакет локализации <WP-X.Y> (<краткое название>) в репозитории TauCetiClassic.
Файлы в скоупе: <список точных путей>.

Строгие правила:
1. Не менять игровую логику, id, tag, icon_state, пути типов, ключи БД/сейвфайлов, act()/data.* в TGUI, href/Topic-параметры в HTML.
2. Не переводить log_admin(), message_admins(), log_debug(), log_game(), log_combat(), attack_log +=, msg_admin_attack(), WARNING(), CRASH().
3. Для /atom (/obj, /mob, /turf, /area), /datum/reagent и /datum/job НЕ менять name/id/title — добавлять cases = list(И, Р, Д, В, Т, П) со строчной буквы (кроме имён собственных/аббревиатур) и обязательно задавать gender = MALE|FEMALE|NEUTER|PLURAL по русскому роду.
4. Проверять всех прямых/косвенных подтипов, переопределяющих name: при наследовании от родителя с cases обязательно задавать собственные cases (никакого shadowing!).
5. Использовать CASE(), C_CASE(), pluralize_russian() / PLUR_* и макросы родов из code/__DEFINES/_translation.dm. Не передавать вызовы процедур прямо в CASE().
6. Стиль: настоящее время, обращение на «вы» (не «ты»), всегда буква «ё», <br> в HTML/to_chat(). Следовать docs/translation/glossary.yml.
7. Никаких смешанных кириллица+латиница гомоглифов внутри одного слова и никаких \the/\a/\his в русских строках.
8. В конце прогнать проверки (см. чеклист) и вывести сводку изменённых файлов и спорных терминов.
```

### 8.3. Обязательный чеклист проверки после каждого батча
1. `python3 scripts/translation-lint.py` (после `WP-0.5`).
2. `awk -f scripts/indentation.awk <изменённые .dm>` (только табы в блоках кода).
3. `python3 scripts/tag-matcher.py .` и `python3 scripts/color-hex-checker.py .` (для DM).
4. `NODE_VERSION=20 bash scripts/build_tgui.sh` (если затронуты файлы `tgui/`).
5. `python3 scripts/maps-tgm-checker.py maps/` (если затронуты `.dmm`).
6. Компиляция (`DreamChecker` / `OpenDream` / BYOND `dm.sh`) и юнит-тесты (`code/unit_tests/translation_tests.dm`).
7. Ручное ревью диффа: отсутствие случайных правок логики, естественность русского языка, соответствие глоссарию.
