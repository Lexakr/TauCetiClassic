# Перевод на русский язык

* Координация ведётся в канале [#build-translation](https://discord.gg/5E9fh4rXjc) нашего дискорда.
* Общий план локализации (v2.0): [docs/translation/MASTER_PLAN.md](/docs/translation/MASTER_PLAN.md)
* Машиночитаемый глоссарий и allowlist: [docs/translation/glossary.yml](/docs/translation/glossary.yml)
* Пошаговый бэклог пакетов задач: [docs/translation/BACKLOG.md](/docs/translation/BACKLOG.md)
* Макросы для работы с переводами: [code/__DEFINES/_translation.dm](/code/__DEFINES/_translation.dm)

## Матрица правил: `name` / `id` / `title` vs `cases` vs `gender`

| Тип сущности | Трогать `name` / `id` / `title`? | Как переводить | `gender` |
| --- | --- | --- | --- |
| `/atom` (`/obj`, `/mob`, `/turf`, `/area`) | **НЕТ** | `cases = list(...)` (6 форм) + `desc` | **Обязательно** для `/obj`, `/turf`, `/area` по русскому роду (`MALE`, `FEMALE`, `NEUTER`, `PLURAL`). Для `/mob` — биологический пол. |
| `/datum/reagent` | **НЕТ (`id` и `name`)** | `cases = list(...)` + `description` + `taste_message` + `get_master_reagent_ru_name()` | `var/gender = NEUTER` по умолчанию; задавать по русскому роду реагента (`MALE`/`FEMALE`/`NEUTER`/`PLURAL`) |
| `/datum/job`, `/datum/department` | **НЕТ (`title`)** | `ru_title` + `cases` + `job_ru_title()` / `job_case()` / `department_ru_title()` / `department_case()` | `var/gender` не заводится — для профессий используется `gender` моба-игрока |
| `/datum/role`, `/datum/faction` | **НЕТ (`name`/`id`)** | Отдельные отображаемые поля `ru_name` / `cases` | По контексту |
| `/datum/design`, `/datum/gene`, `/datum/event_meta`, `/datum/subsystem` | **НЕТ (`id`/`name`)** | Отображаемое поле (`ru_name`/`cases`) или кэшируемый хелпер по `build_path` | По целевому объекту |
| `/atom/movable/screen/alert`, `/datum/ai_laws`, `/datum/status_effect`, `/datum/spawner_menu` | **ДА (допустимо)** | Прямой перевод `name` и `desc` (проверить, что нет строковых сравнений в коде/сейвфайлах) | При необходимости |
| `/datum/quality`, заклинания, ритуалы | **Осторожно (проверить сейвы и поиск по имени!)** | Если не используется как ключ сохранения/поиска — можно `name`, иначе `cases`/`ru_name` | При необходимости |

## Оформление `cases`, наследование и безопасность вызовов

Для сущностей, у которых `name` остаётся на английском, задаётся `cases` — список ровно из **6 непустых строковых элементов**:

```dm
/obj/something
	name = "Atom"
	cases = list("атом", "атома", "атому", "атом", "атомом", "атоме")
	gender = MALE
```

| Падеж | DEFINE в коде | Позиция в массиве `cases` |
| --- | --- | --- |
| Именительный | `NOMINATIVE_CASE` | 1 |
| Родительный | `GENITIVE_CASE` | 2 |
| Дательный | `DATIVE_CASE` | 3 |
| Винительный | `ACCUSATIVE_CASE` | 4 |
| Творительный | `ABLATIVE_CASE` | 5 |
| Предложный | `PREPOSITIONAL_CASE` | 6 |

**Обязательные правила:**
* **Регистр:** строчная буква в начале всех 6 форм, кроме имён собственных и аббревиатур (`КПП`, `КСН Исход`, `Центком`, `ИИ`). В начале предложения всегда используйте `C_CASE(x, ...)`.
* **Запрет inheritance shadowing:** если вы добавляете `cases` родителю, обязательно либо пропишите собственные `cases` всем подтипам, переопределяющим `name`, либо не вешайте `cases` на абстрактный/обобщающий родитель. Нарушения ловит `scripts/translation-lint.py`.
* **Запрет вызовов процедур внутри `CASE(...)` / `C_CASE(...)` / `CASEPLUS(...)`:** сначала сохраняйте результат в локальную переменную:
  ```dm
  // Плохо:
  to_chat(user, "Вы находитесь в [CASE(get_area(user), PREPOSITIONAL_CASE)].")

  // Хорошо:
  var/area/A = get_area(user)
  to_chat(user, "Вы находитесь в [CASE(A, PREPOSITIONAL_CASE)].")
  ```
  То же правило рекомендуется соблюдать для макросов родов при сложных выражениях.

## Падежные макросы и динамические имена (`custom_cases`)

Макросы из [code/__DEFINES/_translation.dm](/code/__DEFINES/_translation.dm) работают через безопасные процедуры [case_ru() / case_ru_plus()](/code/__HELPERS/text.dm) и виртуальный прок [get_ru_name()](/code/datums/datum.dm) (без запрещённого оператора `:`):

| Макрос | Реализация | Поведение |
| --- | --- | --- |
| `CASE(datum, case)` | `case_ru(datum, case)` | Безопасно обрабатывает `null` (`""`), текст (возвращает как есть), не-`/datum` (`"[D]"`), out-of-bounds/пустой элемент (`get_ru_name()` возвращает фоллбек) |
| `C_CASE(datum, case)` | `capitalize(case_ru(datum, case))` | То же самое, но с заглавной первой буквой (включая кириллицу и `ё` -> `Ё`; пустая строка безопасно возвращает `""`) |
| `CASEPLUS(datum, case)` | `case_ru_plus(datum, case)` | Для атома с валидными `cases` выводит `"\the [A.name] ([Capitalized])"`; если `cases` отсутствуют или имя изменено без `custom_cases`, возвращает `A.name` |

Пример:
```dm
to_chat(user, "Вы поджигаете [CASE(src, ACCUSATIVE_CASE)] при помощи [CASE(item, GENITIVE_CASE)]!")
```

### Переопределение `name` в картах и рантайме (`custom_cases`)

В `/atom/get_ru_name()` ([code/game/atoms.dm](/code/game/atoms.dm)) реализована защита от устаревшего перевода: если `name != initial(name) && !custom_cases`, возвращается актуальный `name`, а не старые `cases` (например, для переопределений `name=` в `.dmm`-картах или при переименовании ручкой).

Для программного обновления `cases` используйте хелперы из [code/datums/datum.dm](/code/datums/datum.dm):

| Хелпер | Поведение |
| --- | --- |
| `set_ru_cases(list/new_cases)` | Устанавливает `cases = new_cases` и выставляет `custom_cases = TRUE` |
| `append_ru_cases_suffix(suffix)` | Копирует `cases`, дописывает `suffix` ко всем 6 формам, выставляет `custom_cases = TRUE` и возвращает `TRUE`. Если `length(cases) < PREPOSITIONAL_CASE` (6) — ничего не меняет и возвращает `FALSE` |

> [!WARNING]
> В BYOND DM функция `initial()` **не работает для `list`-переменных** (всегда возвращает `null`). Не пытайтесь сбрасывать склонения через `cases = initial(cases)` — сохраняйте копию списка или обновляйте через `set_ru_cases()` / `append_ru_cases_suffix()`.

### Профессии, отделы и реагенты

Инфраструктура реализована в [code/game/jobs/_job.dm](/code/game/jobs/_job.dm), [code/game/jobs/_departament.dm](/code/game/jobs/_departament.dm), [code/modules/reagents/Chemistry-Reagents.dm](/code/modules/reagents/Chemistry-Reagents.dm) и [code/modules/reagents/Chemistry-Holder.dm](/code/modules/reagents/Chemistry-Holder.dm):

| Сущность / прок | Поведение |
| --- | --- |
| `/datum/job`, `/datum/department`: `var/ru_title` | Отображаемое русское название (по умолчанию `null`). Техническое поле `var/title` не меняется (используется в БД, сейвфайлах и банах). |
| `/datum/job/get_ru_name(case_id)` / `/datum/department/get_ru_name(case_id)` | Возвращает валидный `cases[case_id]`; иначе фоллбек `ru_title || title || "[src]"`. |
| `job_ru_title(title)` / `department_ru_title(title)` | Безопасный поиск через `SSjob?.name_occupations?[title]` / `SSjob?.name_departments?[title]` (не вызывает `SSjob.GetJob()`). Для пустого `title` возвращает `""`; для найденного датума — `ru_title`, иначе `capitalize(cases[NOMINATIVE_CASE])`, иначе `title`. |
| `job_case(title, case_id)` / `department_case(title, case_id)` | Безопасный поиск через те же словари `SSjob`; возвращает `get_ru_name(case_id)` или `"[title]"`. |
| `/datum/reagent`: `var/gender = NEUTER` | Явное объявление рода на `/datum/reagent` (в BYOND `gender` встроен только в `/atom`) для работы макросов родов и местоимений. |
| `/datum/reagent/get_ru_name(case_id)` | Возвращает валидный `cases[case_id]`; иначе фоллбек на `name` (`id` и `name` не меняются). |
| `/datum/reagents/proc/get_master_reagent_ru_name(case_id)` | Возвращает `get_ru_name(case_id)` реагента с максимальным `volume` или `null` для пустого холдера. Оригинальный `get_master_reagent_name()` оставлен без изменений. |

## Род (`gender`), местоимения и глаголы

Для правильной работы местоимений и окончаний глаголов необходимо явно задавать `gender` у каждого `/obj`, `/turf`, `/area` (и `/datum/reagent`) с `cases`. Род задаётся по русскому языку (для `/mob` — биологический пол).

Возможные значения `gender`: **`MALE`**, **`FEMALE`**, **`NEUTER`**, **`PLURAL`** (для слов во множественном числе: очки, перчатки, ножницы, стержни).

### Полная таблица макросов родов и местоимений

Все макросы реализованы через скобки и тернарный оператор `? :` (поддерживают пустую строку `""` как нулевое окончание):

| Макрос | `MALE` | `FEMALE` | `NEUTER` | `PLURAL` | Пример |
| --- | --- | --- | --- | --- | --- |
| `THEY_RU(atom)` | `он` | `она` | `оно` | `они` | `"[THEY_RU(src)] падает"` |
| `THEIR_RU(atom)` | `его` | `её` | `его` | `их` | `"У вас больше нет [THEIR_RU(src)]"` |
| `TO_RU(atom)` | `ему` | `ей` | `ему` | `им` | `"Вы передали [TO_RU(src)] предмет"` |
| `TO2_RU(atom)` | `нему` | `ней` | `нему` | `ним` | `"По [TO2_RU(src)] сразу видно"` |
| `THEM_RU(atom)` | `его` | `её` | `его` | `их` | `"Вы больше не видите [THEM_RU(src)]"` |
| `THEM2_RU(atom)` | `него` | `неё` | `него` | `них` | `"У [THEM2_RU(src)] начинаются спазмы"` |
| `BY_RU(atom)` | `им` | `ею` | `им` | `ими` | `"Вы пытаетесь ударить [BY_RU(src)]"` |
| `BY2_RU(atom)` | `ним` | `ней` | `ним` | `ними` | `"Вы стоите рядом с [BY2_RU(src)]"` |
| `IN_RU(atom)` | `нём` | `ней` | `нём` | `них` | `"Вы уверены в [IN_RU(src)]"` |
| `ABOUT_RU(atom)` | `о нём` | `о ней` | `о нём` | `о них` | `"Вы думаете [ABOUT_RU(src)]"` |
| `MY_RU(atom)` | `мой` | `моя` | `моё` | `мои` | `"[MY_RU(src)] зрение"` |
| `YOURS_RU(atom)` | `ваш` | `ваша` | `ваше` | `ваши` | `"[YOURS_RU(src)] ноги"` |
| `WHICH_RU(atom)` | `этот` | `эта` | `это` | `эти` | `"[WHICH_RU(src)] лезвие"` |
| `VERB_RU(atom)` | `""` | `а` | `о` | `и` | `"делал[VERB_RU(src)]"` |
| `VERB2_RU(atom)` | `ся` | `ась` | `ось` | `ись` | `"отказал[VERB2_RU(src)]"` |
| `ANYMORPH(atom, m, f, n, p)` | `m` | `f` | `n` | `p` | `"[ANYMORPH(vessel, "полон", "полна", "полно", "полны")]"` |

В `_translation.dm` также определены английские аналоги `P_THEY(atom)`, `P_THEM(atom)`, `P_THEIR(atom)`.

## Склонения числительных

Процедура `pluralize_russian(n, one, two, five)` ([code/__HELPERS/text.dm](/code/__HELPERS/text.dm)) принимает число (поддерживает целые, отрицательные и **дробные** — для дробных всегда возвращается форма `two`, например `"1.5 юнита"`, `"2.3 секунды"`) и формы для 1, 2 и 5. Если `five` не передан, используется `two`.

Все готовые макросы возвращают **только слово без числа** — число нужно выводить явно перед макросом:

| Макрос | Формы (`one` / `two` / `five`) | Пример вывода |
| --- | --- | --- |
| `PLUR_UNITS(units)` | `юнит` / `юнита` / `юнитов` | `"[n] [PLUR_UNITS(n)]"` -> `"5 юнитов"`, `"1.5 юнита"` |
| `PLUR_SECONDS_LEFT(seconds)` | `секунда` / `секунды` / `секунд` | `"Осталась [n] [PLUR_SECONDS_LEFT(n)]"` |
| `PLUR_SECONDS_IN(seconds)` | `секунду` / `секунды` / `секунд` | `"Через [n] [PLUR_SECONDS_IN(n)]"` |
| `PLUR_MINUTES_LEFT(minutes)` | `минута` / `минуты` / `минут` | `"Осталась [n] [PLUR_MINUTES_LEFT(n)]"` |
| `PLUR_MINUTES_IN(minutes)` | `минуту` / `минуты` / `минут` | `"Через [n] [PLUR_MINUTES_IN(n)]"` |
| `PLURALIZE_RUSSIAN_POINTS(points)` | `очко` / `очка` / `очков` | `"[points] [PLURALIZE_RUSSIAN_POINTS(points)]"` |

## Правила стиля, глоссарий и стоп-лист

* **Обращение:** строго на **«вы»** (со строчной в середине фразы: «вы», «ваш», «вам») во всех системных, UI- и экшен-сообщениях. «Ты» допустимо только в репликах NPC, художественных текстах религии, галлюцинациях и разговорных описаниях квирков.
* **Время действий:** **настоящее время** («Вы открываете...», «[user] вставляет...»).
* **Буква «ё»:** **всегда писать «ё»** (в т.ч. «ещё», «всё», «лёгкий», «приём», «мёртвый»).
* **Переносы строк:** `<br>` в HTML и `to_chat()`; `\n` — только в plain-text (`tgui_alert`, `input`, текстовые поля без HTML-рендера).
* **Глоссарий:** сверяться с [docs/translation/glossary.yml](/docs/translation/glossary.yml) (запрещённые варианты и опечатки проверяются автоматически).
* **Чистота текста:** никаких смешанных кириллица+латиница гомоглифов внутри одного слова и никаких BYOND-английских макросов (`\the`, `\The`, `\a`, `\A`, `\an`, `\An`, `\his`, `\His`, `\him`, `\Him`, `\himself`, `\Himself`) в русских строках.

### Строгий стоп-лист (НЕ переводим)

* Логи и отладка: `log_admin()`, `message_admins()`, `log_debug()`, `log_game()`, `log_combat()`, `attack_log +=`, `msg_admin_attack()`, `WARNING()`, `CRASH()`, `stack_trace()`, техлоги подсистем.
* Технические идентификаторы: `id`, `tag`, `icon_state`, пути типов, ключи JSON/БД/сейвфайлов, параметры `href`/`Topic`/`tgui_act`.
* Админ-инструменты (`code/modules/admin/`, `datumvars.dm`, `buildmode`) и юнит-тесты.

## Правила перевода UI и `examine()`

* **TGUI:** НЕ переводить ключи `act('...')`, `data.*` и ключи Redux/localStorage. После правок обязательно проверять сборку: `NODE_VERSION=20 bash scripts/build_tgui.sh`.
* **Raw HTML (`browse()` / `datum/browser`):** переводить только видимый текст внутри HTML-тегов. Категорически НЕ трогать `href='byond://?src=\ref[src];...'`, имена параметров и ветки `Topic()`.
* **`examine()`:** убирать английские артикли `\a` / `a` / `some` (не допускать конструкций вроде «Это a wrench.»), использовать `CASE()` и `PLUR_UNITS()`.

## Локальные и CI-проверки

Перед открытием PR с переводом обязательно прогоните проверки:

1. **Линтер локализации** (подключён в [test/run-test.sh](/test/run-test.sh)):
   ```bash
   python3 scripts/translation-lint.py
   ```
   Проверяет гомоглифы, английские BYOND-макросы в кириллице, кириллицу в логах, формат `cases = list(...)` (ровно 6 непустых строк), inheritance shadowing, наличие `gender`, вызовы процедур внутри `CASE()` и запрещённые термины из `glossary.yml`.
2. **Отступы (только табы в блоках кода):**
   ```bash
   awk -f scripts/indentation.awk <изменённые .dm>
   ```
3. **Парность HTML-тегов и регистр HEX-цветов:**
   ```bash
   python3 scripts/tag-matcher.py .
   python3 scripts/color-hex-checker.py .
   ```
4. **Сборка TGUI** (если затронуты файлы в `tgui/`):
   ```bash
   NODE_VERSION=20 bash scripts/build_tgui.sh
   ```
5. **Компиляция и юнит-тесты** ([code/unit_tests/translation_tests.dm](/code/unit_tests/translation_tests.dm)):
   ```bash
   scripts/dm.sh taucetistation.dme
   scripts/dm.sh -DUNIT_TEST taucetistation.dme
   ```
