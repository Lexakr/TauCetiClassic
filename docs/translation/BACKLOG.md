# Поэтапный бэклог локализации TauCetiClassic (`WP-0.1` – `WP-6.3`)

Рабочая разбивка для [MASTER_PLAN.md](MASTER_PLAN.md) на основе [AUDIT.md](AUDIT.md) (`upstream/master @ 90c8ac555e`). Каждый пакет `WP-X.Y` рассчитан на **1 PR** или **1–2 сессии с ИИ-агентом** (для крупных папок указано деление на подпакеты `a/b/c/d`).

**Легенда статусов:**
- `[ ]` — не начато
- `[~]` — частично переведено в репозитории (нужна добивка/унификация)
- `[x]` — завершено

---

## Этап 0. Фундамент, багфиксы и автоматизация *(обязательный пререквизит)*

Без закрытия Этапа 0 массовый перевод Этапов 1–5 будет множить баги наследования, краши и разнобой глоссария.

### `[x]` `WP-0.1` — Хотфиксы P0/P1 в уже переведённом коде
- **Приоритет:** P0 | **Зависимости:** нет
- **Файлы:**
  - [station_areas.dm](../../code/game/area/station_areas.dm#L817-L819) — добавить недостающий именительный падеж в `/area/station/rnd/xenobiology` (сейчас `5` элементов → out-of-bounds).
  - [scoreboard.dm](../../code/game/gamemodes/scoreboard.dm#L160-L175) — вернуть вывод числа перед `PLURALIZE_RUSSIAN_POINTS(...)` в 15 строках.
  - [centcomm.dm](../../code/datums/announcements/centcomm.dm#L37) — вынести `get_area(user)` в локальную переменную перед `CASE()`.
  - [ticker.dm](../../code/controllers/subsystem/ticker.dm#L156-L160) — `"секунда"` → `PLUR_SECONDS_IN`.
  - [communications.dm](../../code/game/machinery/computer/communications.dm#L477) — `"минута"` → `PLUR_MINUTES_IN` (как на `L522`).
  - [nuclearbomb.dm](../../code/game/gamemodes/modes_gameplays/nuclear/nuclearbomb.dm#L116) — `PREPOSITIONAL_CASE` вместо неверного падежа на строках `L116`, `L119`, `L141`, `L144` (и `L362`).
  - [_implantcase.dm](../../code/game/objects/items/weapons/implants/_implantcase.dm#L3-L57) — `NOMINATIVE_CASE` → `ACCUSATIVE_CASE` (`L30`), `PLUR_UNITS` (`L57`), чистка латинской `c` (`L3`); аналогично [_implanter.dm](../../code/game/objects/items/weapons/implants/_implanter.dm#L28): `NOMINATIVE_CASE` → `ACCUSATIVE_CASE`.
  - [rune_datum.dm](../../code/game/gamemodes/modes_gameplays/cult/rune_datum.dm#L448) — согласовать число глагола (`начинает`/`начинают`).
  - [replicator_attacks.dm](../../code/modules/replicators/replicator_attacks.dm#L171) и `L223` — перевести заглушку `cases = list("mine", ...)` и `buzzes.`.
  - [narsie.dm](../../code/game/gamemodes/modes_gameplays/cult/narsie.dm#L45) — `[A.name]` → `CASE(A, PREPOSITIONAL_CASE)` и убрать латинскую `C` в `Нар-Cи`.
  - [rune.dm](../../code/game/gamemodes/modes_gameplays/cult/structures/rune.dm#L75) — `[I]` → `CASE(I, GENITIVE_CASE)`.
- **DoD:** Все перечисленные баги исправлены, компиляция без предупреждений, скорборд выводит числа.

### `[x]` `WP-0.2` — Рефакторинг ядра локализации
- **Приоритет:** P0 | **Зависимости:** нет
- **Файлы:** [datum.dm](../../code/datums/datum.dm), [_translation.dm](../../code/__DEFINES/_translation.dm), [text.dm](../../code/__HELPERS/text.dm), [atoms.dm](../../code/game/atoms.dm) (`/atom/get_ru_name()`).
- **Задачи:**
  - Реализовать `var/custom_cases = FALSE`, `set_ru_cases()`, `append_ru_cases_suffix()`, виртуальный `get_ru_name(case_id)` и безопасные `case_ru()` / `case_ru_plus()` с проверками `null`, `!istype(D, /datum)`, `case_id >= NOMINATIVE_CASE`, `length(cases) >= case_id` и `name != initial(name) && !custom_cases`.
  - Переписать `CASE`, `C_CASE`, `CASEPLUS` на вызовы процедур (без оператора `:`).
  - Переписать `ANYMORPH` и местоимения на скобки + `? :`, исправить `NEUTER`-формы (включая `THEM_RU`: `"это"` → `"его"`), добавить `BY2_RU`.
  - Починить дробные числа в `pluralize_russian()` и пустую строку в `capitalize()`.
  - Обновить [apc.dm](../../code/modules/power/apc.dm#L176) (`L176`, `L230`, `L235`), [_implantcase.dm](../../code/game/objects/items/weapons/implants/_implantcase.dm#L29) (`L29`, `L47`) и [_implanter.dm](../../code/game/objects/items/weapons/implants/_implanter.dm#L27) с учётом `custom_cases = TRUE` / `append_ru_cases_suffix()` (сброс `cases = initial(cases)` в DM не работает, т.к. `initial()` для списков возвращает `null`).
- **Ловушки:** На `90c8ac555e` у `THEIR_RU`..`ABOUT_RU` нет вызовов вне `_translation.dm`; проверить единичный вызов `CASEPLUS` в [serial_number.dm](../../code/datums/components/serial_number.dm#L27) и `THEM_RU` после правки.
- **DoD:** Обратная совместимость со всеми `759` `cases`, компиляция + unit-тесты зелёные.

### `[x]` `WP-0.3` — Ликвидация 239 багов shadowing и проставление `gender`
- **Приоритет:** P1 | **Зависимости:** `WP-0.1`, `WP-0.2`
- **Разбиение на 2 PR:**
  - `[x]` `WP-0.3a`: **47 `/area`** (`35` `/area/station`, `7` `/area/shuttle`, `4` `/area/centcom`, `1` `/area/custom` — включая 16 комнат голодека, `delta_areas.dm`, `gamma_areas.dm`, `centcom_areas.dm`, `shuttle_areas.dm`).
  - `[x]` `WP-0.3b`: **192 не-`/area`** (`185` `/obj/item` включая `disks.dm`, `cult_items.dm`; `3` `/obj/structure` — `table/abductor`, `picture_frame/{wooden,metal}`; `3` `/obj/effect/ebeam/tape/{police,engineering,science}`; `1` `/obj/machinery/computer/communications/evac`) + проставление `gender` для всех `732` типов с `cases`, у которых он ещё не задан.
- **DoD:** `0` shadowing-ошибок по всей базе; у всех существующих `cases` корректный `gender`.

### `[x]` `WP-0.4` — Чистка гомоглифов, опечаток и нарушений глоссария
- **Приоритет:** P2 | **Зависимости:** нет
- **Файлы:**
  - Гомоглифы: [_implantcase.dm](../../code/game/objects/items/weapons/implants/_implantcase.dm#L3), [station_areas.dm](../../code/game/area/station_areas.dm#L141), [traitors.dm](../../code/game/gamemodes/modes_declares/traitors.dm#L12), [wizard.dm](../../code/game/gamemodes/modes_declares/wizard.dm#L16), [narsie.dm](../../code/game/gamemodes/modes_gameplays/cult/narsie.dm#L45), [newscaster.dm](../../code/game/machinery/newscaster.dm#L1126), [adminhelp.dm](../../code/modules/admin/verbs/adminhelp.dm#L447), [drone.dm](../../code/modules/mob/living/simple_animal/hostile/retaliate/drone.dm#L4), [grown.dm](../../code/modules/reagents/reagent_containers/food/snacks/grown.dm#L1247). *(НЕ трогать анти-мисклик ловушку `'Дa'` в [admin.dm](../../code/controllers/admin.dm#L68)!)*
  - Опечатки: [alert.dm](../../code/_onclick/hud/alert.dm#L232), [syndicate.dm](../../code/datums/components/gamemodes/syndicate.dm#L195), [revolution.dm](../../code/game/gamemodes/roles/revolution.dm#L64) и `L102`, [quirkieish.dm](../../code/datums/qualities/quirkieish.dm#L417).
  - Глоссарий: `ЦентКом` → `Центком` (`13` мест, в т.ч. [shuttle_areas.dm](../../code/game/area/shuttle_areas.dm#L45)), `ПДА` → `КПК` (`7` мест), `покрытие` → `обшивка` в [floor.dm](../../code/game/turfs/simulated/floor.dm#L465) (`L465`, `L572`, `L589`, `L600`), унификация `НаноТрейзен` (`70+` мест после утверждения варианта).
- **DoD:** `0` случайных гомоглифов и нарушений глоссария.

### `[x]` `WP-0.5` — Глоссарий, документация, Python-линтер и юнит-тест
- **Приоритет:** P0 | **Зависимости:** `WP-0.2`, `WP-0.3`
- **Файлы:**
  - Новый `docs/translation/glossary.yml`
  - Обновить [TRANSLATION.md](../../.github/wiki/TRANSLATION.md) (актуальные макросы, `PLURAL`, матрица `name`/`cases`, UI, `examine`, CI)
  - Новый `scripts/translation-lint.py` + подключение в [run-test.sh](../../test/run-test.sh) (`run_code_tests`) — статическая проверка дерева типов: `len==6`, непустые строки, **детектор inheritance shadowing**, отчёт по `gender`, гомоглифы, английские макросы, `log_*`/`attack_log +=`, глоссарий
  - Новый `code/unit_tests/translation_tests.dm` — рантайм-тесты хелперов/макросов и проверка уже инстанцированных реестров (`global.chemical_reagents_list`, `SSjob.all_occupations`, `all_areas`)
- **DoD:** CI-линтер и юнит-тест проходят на `localization` зелёными.

### `[x]` `WP-0.6` — Инфраструктура для профессий, отделов и реагентов
- **Приоритет:** P1 | **Зависимости:** `WP-0.2`
- **Файлы:** [\_job.dm](../../code/game/jobs/_job.dm), [\_departament.dm](../../code/game/jobs/_departament.dm), [Chemistry-Reagents.dm](../../code/modules/reagents/Chemistry-Reagents.dm), [Chemistry-Holder.dm](../../code/modules/reagents/Chemistry-Holder.dm).
- **Задачи:**
  - Добавить `var/ru_title` и переопределить `get_ru_name(case_id)` в `/datum/job` и `/datum/department` (иначе базовый `/datum/proc/get_ru_name()` вернёт `"[src]"`).
  - Добавить глобальные `job_ru_title(title)` / `job_case(title, case_id)` через `SSjob?.name_occupations?[title]` (не вызывать `SSjob.GetJob()` без проверки инициализации — он вызывает `CRASH()` до старта `SSjob`).
  - Объявить `var/gender = NEUTER` в `/datum/reagent` (встроена только у `/atom`, без неё `WP-2.2a/b/c` не скомпилируются).
  - Добавить `/datum/reagent/get_ru_name(case_id)` и `/datum/reagents/proc/get_master_reagent_ru_name(case_id)`.
- **DoD:** Проверено компиляцией; `id`/`title` не изменены.

---

## Этап 1. Базовый слой восприятия игрока *(параллельно с Этапом 2)*

Даёт максимальный визуальный эффект для всех игроков в каждом раунде.

### `[x]` `WP-1.1` — Клиентский интерфейс, скин и окно чата (`tgui-panel`)
- **Разбиение на 2 PR:**
  - `[x]` `WP-1.1a`: `interface/skin.dmf`, `interface/interface.dm`, `tgui/packages/tgui-panel/` (пересобранные бандлы в `tgui/public/`) и расширение `scripts/translation-lint.py` на `tgui-panel`.
  - `[x]` `WP-1.1b`: `code/modules/client/` (меню лобби, преференсов и клиентские сообщения).
- **Ловушки:** Не трогать `command=`/`id=` в `skin.dmf` и ключи Redux/localStorage в `tgui-panel`.
- **DoD:** `NODE_VERSION=20 bash scripts/build_tgui.sh` зелёный; клиентские кнопки, вкладки и настройки чата на русском.

### `[~]` `WP-1.2` — Базовый осмотр (`examine()`)
- **Объём:** [atoms.dm](../../code/game/atoms.dm#L298-L355) (`get_examine_name`, `get_examine_string`, `examine`, `dirt_description`), [examine.dm](../../code/modules/mob/living/carbon/human/examine.dm) (`619` строк), осмотр других мобов (силиконы, животные, ксеносы).
- **Зависимости:** `WP-0.2`, `WP-0.6` (для реагентов в ёмкостях при осмотре).
- **Ловушки:** Избегать конструкций типа «Это a wrench.» — убирать английские артикли `\a`/`a`/`some`, аккуратно использовать `CASE()`.
- **DoD:** Осмотр человека и любого предмета/ёмкости формируется полностью на русском (с фоллбеком имени для непереведённых предметов).

### `[~]` `WP-1.3` — Базовый чат, речь, языки, радио и HUD
- **Объём:** `code/modules/mob/say.dm`, `hear_say.dm`, `language.dm`, `living/silicon/say.dm`, `code/game/objects/items/devices/radio/radio.dm`, `code/_onclick/hud/` (добивка оставшихся `desc` и EN-сообщений).
- **Ловушки:** Не трогать намеренную кириллицу/умлауты в вымышленных языках `language.dm`!
- **DoD:** Сообщения речи, радио-префиксы и HUD-алерты на русском.

### `[ ]` `WP-1.4` — Профессии, отделы и доступы
- **Объём:** `code/game/jobs/*.dm` (`12` файлов: заполнение `ru_title` и `cases`), `tgui/packages/tgui/interfaces/common/AccessList.js`, `SkillsConsole.js`.
- **Зависимости:** `WP-0.6`.
- **Ловушки:** **Не менять `var/title`** (`preferences_savefile.dm`, БД, баны, `assigned_role ==`).
- **DoD:** Все должности и отделы имеют `ru_title`+`cases`; список доступов и консоль навыков на русском.

### `[~]` `WP-1.5` — TGUI Batch 1: общие модалки и системные панели (~11 файлов)
- **Файлы:** `AlertModal.js`, `ListInput.js`, `ProfileSettings.js` (добивка), `EmotePanelEditor.js`, `InteractionPanel.tsx` (ревью — уже RU), `Orbit.js`, `Vote.tsx` (ревью), `CustomAnnounce.js`, `MafiaPanel.js` (добивка), `BloomEdit.js` (добивка), `NoticeBoard.js`.
- **DoD:** `build_tgui.sh` зелёный; `act()`/`data.*` не изменены.

### `[~]` `WP-1.6` — TGUI Batch 2: медицина, вирусология, генетика и наука (~8 файлов)
- **Файлы:** `ChemDispenser.js`, `DiseaseSplicer.js`, `DishIncubator.js`, `IsolationCentrifuge.js`, `DnaModifier.js` *(портирован из NanoUI в `#14267`!)*, `BodyScanner.js` (ревью), `Cryo.js` (ревью), `VendingConsole.tsx`. *(Заметка: `Autolathe.js` завершать вместе с `WP-4.1`.)*
- **DoD:** `build_tgui.sh` зелёный; термины согласованы с `#12174` и глоссарием.

### `[ ]` `WP-1.7` — TGUI Batch 3: инженерка, атмосферика и шлюзы (~16 файлов)
- **Файлы:** `Smes.js`, `Canister.js`, `GasPump.js`, `PortablePump.js`, `PortableScrubber.js`, `common/PortableAtmos.js`, `SpaceHeater.js`, `Tank.js`, `TransferValve.js`, `SamplerPipe.js`, `DisposalUnit.js`, `AccessAirlockController.tsx`, `AdvancedAirlockController.tsx`, `AirlockController.tsx`, `common/AirlockControllerBase.tsx`, `AirlockElectronics.tsx`.
- **DoD:** `build_tgui.sh` зелёный.

### `[ ]` `WP-1.8` — TGUI Batch 4: СБ, карго, шахтёры, гражданка и утилиты (~21 файл)
- **Файлы:** `CameraConsole.tsx`, `CrewMonitor.tsx`, `GuestPass.js`, `Fax.tsx`, `Photocopier.js`, `CardPay.js`, `SmartFridge.js`, `GPS.js`, `Safe.js`, `SecureSafe.js`, `Stack.js`, `MiningOreProcessingConsole.js`, `MiningStackingConsole.js`, `MiningVendor.js`, `common/Mining.js`, `Lootcrate.js`, `ReligiousTool.js`, `Canvas.js`, `Minesweeper.js`, `Filteriffic.js`, `Particool.js`.
- **DoD:** `build_tgui.sh` зелёный.

### `[~]` `WP-1.9` — Анонсы, вводные тексты ролей, фракций и событий *(без целей)*
- **Объём:** `code/datums/announcements/` (`5` файлов), `code/game/gamemodes/roles/` (`30` файлов), `code/game/gamemodes/factions/` (`26` файлов), `code/modules/events/` (`84` файла — только видимые игрокам тексты, не трогать техлоги!).
- **Зависимости:** `WP-0.1`, `WP-0.3a`.
- **DoD:** Нет сырых `[A.name]` и `[target.assigned_role]` в русских строках.

---

## Этап 2. Базовые словари сущностей (`cases` + `gender` + `desc`)

Переводим сущности **до** массового перевода взаимодействий и фабрикаторов. *(Количества `name`/`desc` указаны ориентировочно по базовому аудиту.)*

| Пакет | Статус | Путь и объём | Примечания / деление |
| --- | --- | --- | --- |
| `WP-2.1` | `[~]` | `code/game/area/` (`awaymission_areas.dm`, `space_structures_areas.dm`, добивка остальных `10` файлов), `code/datums/space_structures.dm`, `code/modules/locations/` | Следить за аббревиатурами (`КПП`, `КСН`, `НТС`), не допустить shadowing |
| `WP-2.2a` | `[ ]` | `reagent_types/Chemistry-Core.dm` (`51`) + `Chemistry-Medicine.dm` (`107`) | **Не трогать `id` и `name`!** Заполнять `cases`, `gender`, `description`, `taste_message` |
| `WP-2.2b` | `[ ]` | `reagent_types/Chemistry-Toxic.dm` (`96`) + `Chemistry-Miscellaneous.dm` (`81`) | Аналогично |
| `WP-2.2c` | `[~]` | `reagent_types/Chemistry-Drinks.dm` (`197`) + `Chemistry-Foods.dm` (`50`) | Аналогично |
| `WP-2.3` | `[~]` | `code/modules/reagents/reagent_containers/` (`23` файла) | Разбить на 2 PR: (a) ёмкости/шприцы/таблетки/спреи, (b) еда/напитки/снеки/мясо |
| `WP-2.4` | `[~]` | `code/modules/surgery/organs/` (`19` файлов) | Сверить с `BodyScanner.js` |
| `WP-2.5a` | `[ ]` | `code/modules/clothing/under/` (`15` файлов: ~`302` `name` / `265` `desc`) | Разбить на 2–3 PR по подфайлам |
| `WP-2.5b` | `[~]` | `code/modules/clothing/suits/` + `spacesuits/` | Проверить `armor.dm` — часть уже переведена |
| `WP-2.5c` | `[ ]` | `code/modules/clothing/head/`, `masks/`, `glasses/` | Учитывать `PLURAL` для очков (`очки`) |
| `WP-2.5d` | `[ ]` | `code/modules/clothing/gloves/`, `shoes/`, `neck/`, `clothing.dm` | `PLURAL` для перчаток и обуви |
| `WP-2.6a` | `[~]` | `code/game/objects/items/`: `stacks/`, корневые файлы, `robot/` | Инструменты, материалы, стаки |
| `WP-2.6b` | `[~]` | `code/game/objects/items/devices/` (`48` файлов) | КПК, радио, сканеры, GPS, фонарики |
| `WP-2.6c` | `[~]` | `code/game/objects/items/weapons/` (`102` файла) | Разбить на 3–4 PR: ближний бой, медицина, импланты/хранилища, гранаты/прочее |
| `WP-2.6d` | `[~]` | `code/modules/projectiles/` (`guns/`, `ammunition/`, `projectile/`) | Сверить со словарём патронов (`#12281`) |
| `WP-2.7` | `[~]` | `code/game/objects/structures/`, `code/game/turfs/`, `code/game/objects/effects/`, `random/` | Разбить на 3–4 PR: `crates_lockers`, `signs`+`stool_bed_chair_nest`+`windows`, корень структур, `turfs`+`effects`+`random` |
| `WP-2.8` | `[~]` | `code/game/machinery/` (сущности), `code/modules/atmospheric/machinery/`, `code/modules/power/`, `code/game/mecha/` | Только `cases`/`gender`/`desc`, без сообщений взаимодействий (они в Этапе 3) |
| `WP-2.9` | `[~]` | `code/modules/mob/living/` (сущности), `code/datums/uplinks_items.dm`, `code/modules/cargo/`, `code/game/machinery/vending/` | Для каталогов аплинка/карго — переводить вместе с описаниями |

**Общий DoD Этапа 2:** `translation_tests.dm` зелёный (0 shadowing, все `cases` длиной 6, `gender` задан), `translation-lint.py` зелёный.

---

## Этап 3. Геймплейные взаимодействия и сообщения по отделам

Требует `WP-1.2` и соответствующих сущностей из Этапа 2. Все сообщения переводятся с `CASE()`, `C_CASE()`, `PLUR_*` и макросами родов.

| Пакет | Отдел / модули | Рекомендуемое деление |
| --- | --- | --- |
| `WP-3.1` | **Медицина:** `code/modules/surgery/`, `Sleeper.dm`, `cryo`, `defib`, `adv_med.dm` (добивка), мед-компьютеры | 2 PR: операции (`surgery/`), мед-оборудование |
| `WP-3.2` | **Химия и вирусология:** `code/modules/reagents/`, `code/modules/virus2/` | 2–3 PR: химия, реагент-контейнеры, вирусология (`virus2/`) |
| `WP-3.3` | **Инженерка, энергетика, атмос:** `code/modules/power/`, `code/modules/atmospheric/`, `supermatter/`, `turfs/` добивка, `machinery/doors/`, `constructable_frame.dm`, `pipe/` | 3 PR: энергия/двигатели, атмос/двери/трубы, полы/стены/сборка |
| `WP-3.4` | **СБ, боёвка, детективка:** `projectiles/`, `unarmed_combat/`, `mob_grab.dm`, `detectivework/`, `machinery/camera/`, `portable_turret.dm` | 2–3 PR: боёвка/грабы/патроны, детективка, камеры/турели |
| `WP-3.5` | **Гражданка:** `kitchen/`, `icecream_vat.dm`, `hydroponics.dm`, `newscaster.dm`, `barber.dm`, `paperwork/`, `library/`, `religion/`, `musical_instruments/`, `sports/`, `holodeck/`, `holidays/` | 2–3 PR: кухня/гидропоника/бар, бумаги/библиотека/ньюскастер, религия/отдых |
| `WP-3.6` | **Карго, шахты, экономика, утилизация:** `mining/`, `cargo/`, `economy/`, `recycling/`, `scrap/`, `vehicles/`, `droppod.dm` | 2 PR: шахты/дроппод/транспорт, карго/экономика/утилизация |
| `WP-3.7` | **Мобы, боты, мехи, силиконы:** `mob/living/carbon/`, `silicon/`, `simple_animal/`, `dead/`, `living/` корень, `machinery/bots/`, `game/mecha/` | 6–8 PR (`carbon` на 3 PR, `silicon` на 2, `simple_animal`, `bots`, `mecha`) |
| `WP-3.8` | **Остальные предметы, структуры, машины, системы:** `objects/items/`, `objects/structures/`, `machinery/` корень, `computer/`, `datums/wires/`, `datums/components/`, `assembly/`, `ventcrawl/`, `shieldgen/`, `telesci/`, `game/dna/` | 8–12 PR по подпапкам (`weapons`, `devices`, `structures`, `computer`, корневые машины, мелкие модули) |

**Общий DoD Этапа 3:** В переведённых файлах `0` сырых английских `[src]`/`[I]`/`[M]` в кириллических строках, все CI-проверки зелёные.

---

## Этап 4. Зависимые системы (R&D, цели антагов, геймплеи)

Строго **после** Этапов 2 и 3.

### `[ ]` `WP-4.1` — Наука, R&D, ксеноархеология, ксенобиология и фабрикаторы
- **Объём:** `code/modules/research/` (`designs.dm`, `xenoarchaeology/`, `xenobiology/`), `code/game/machinery/autolathe.dm`, `code/modules/crafting/`, `tgui/packages/tgui/interfaces/Autolathe.js`.
- **Подход:** Для `designs.dm` и автолата/протолата задавать `ru_name` / `cases` в `/datum/design` и `/datum/autolathe_recipe`, либо использовать текстовую `var/ru_name` у атомов (`initial(A.ru_name)` работает для строк) или кэшируемый маппинг по `build_path` (`CASE(build_path, ...)` и `initial(path.cases)` в DM не работают).
- **Разбить на:** 4–5 PR (`designs.dm`, `xenoarchaeology/`, `xenobiology/`, фабрикаторы + `Autolathe.js`, `crafting/`).

### `[ ]` `WP-4.2` — Цели антагонистов и статистика *(с учётом уроков отката `#12935`)*
- **Объём:** `code/game/gamemodes/objectives/` (`59` файлов), `code/datums/mind.dm`, `code/game/gamemodes/role.dm`, `code/modules/statistic/gamemode_stat.dm`.
- **Зависимости:** `WP-1.4` (`job_case()`), `WP-2.x` (`CASE()`).
- **DoD:** Все цели используют `job_case()` и `CASE()` вместо сырых `[target.assigned_role]` и `[item.name]`.

### `[~]` `WP-4.3` — Геймплеи антагонистов и способности
- **Объём:** `code/game/gamemodes/modes_gameplays/` (`104` файла), `code/modules/replicators/`, `code/datums/spells/`.
- **Разбить на 5 PR:**
  1. Синдикат / нюка / трейторы / аплинк.
  2. Генокрад / вампир / шедоулинг.
  3. Культ / маги / ниндзя / заклинания.
  4. Блоб / абдукторы / воксы / бореры / семьи.
  5. Малф-ИИ и репликаторы.

---

## Этап 5. Legacy UI, вербы и карты `.dmm`

### `[~]` `WP-5.1` — Ревизия 17 шаблонов NanoUI (`nano/templates/`)
*(Шаблон `dna_modifier.tmpl` уже удалён и перенесён в TGUI `DnaModifier.js` в PR `#14267`.)*
- Разделить на **2 списка** перед началом работы:
  1. **Портировать сразу на TGUI с русским текстом:** `alarm_monitor.tmpl`, `freezer.tmpl`, `omni_filter.tmpl`, `omni_mixer.tmpl`, `power_monitor.tmpl`, `pressure_regulator.tmpl`, `rcon.tmpl`, `geoscanner.tmpl`, `hardsuit.tmpl`, `fusion_control.tmpl`, `accounts_terminal.tmpl`, `pathogenic_isolator.tmpl`.
  2. **Перевести `.tmpl` напрямую**, если порт не планируется в ближайшее время: `pda.tmpl`, `shop.tmpl`, `rdconsole.tmpl`, `identification_computer.tmpl`, `air_alarm.tmpl`.

### `[ ]` `WP-5.2` — Сырой HTML (`browse()` / `datum/browser`)
- **Объём:** `146` вызовов `browse()` и `293` упоминаний `datum/browser`.
- **Подход:** Переводить батчами по отделам; **категорически не трогать** `href='byond://?src=\ref[src];...'`, названия параметров и ветки `Topic()`.

### `[ ]` `WP-5.3` — Пользовательские вербы (`set name =`, `set category =`)
- **Объём:** `703` объявления `set name =` (переведено `5`).
- **Скоуп:** Только игровые категории (`Object`, `IC`, `OOC`, `AI Commands`, `Ghost`, `Preferences`, антагонистские способности).
- **Стоп-лист:** **НЕ переводить** `Admin`, `Debug`, `Server`, `Mapping`, `Event`, `Logs`, `Special Verbs` (`Fun`).
- **Ловушка:** Проверить, не ссылаются ли `interface/skin.dmf`, `code/modules/keybindings/` или текстовые подсказки на английские имена вербов!

### `[ ]` `WP-5.4` — Полуавтоматическая локализация карт `.dmm`
- **Объём:** `91` карта, `9 536` `name=` (`7` RU), `660` `desc=` (`2` RU).
- **Шаги:**
  1. Написать одноразовый Python-скрипт выгрузки уникальных `(type, name, desc)` из всех `.dmm` (приоритет: `sign`, `door`, `door_control`, `computer`, `closet`, `device`, `area`).
  2. Перевести и вычитать словарь уникальных строк (обычно их на порядок меньше, чем вхождений!).
  3. Применить к `.dmm` с сохранением TGM-формата (прогонять через `dmm-merge-tool` / `maps-tgm-checker.py`).
  4. Проверить CI unit-тесты **всех 6 карт** (`boxstation`, `gamma`, `delta`, `falcon`, `prometheus`, `stroechka`).

---

## Этап 6. Финальный аудит, полировка и поддержка процесса

### `[ ]` `WP-6.1` — Глобальный скан «остатков»
- Добить оставшиеся `MSG_MX` (смешанные EN/RU строки) и сырые `[src]`/`[I]`/`[M]` в кириллице.
- Пройти ключевой игровой цикл руками на локальном сервере: лобби → старт раунда → осмотр себя/окружения/реагентов → консоли TGUI → бой/лечение → конец раунда (скорборд).

### `[ ]` `WP-6.2` — OOC/справка/менторы *(опциональный финал)*
- `code/modules/mentor/`, `config/example/motd.txt`, `code/datums/keybinding/`.
- Явно зафиксировать решение по `code/modules/admin/`, `datumvars.dm` и `buildmode` — рекомендуется оставить на английском.

### `[ ]` `WP-6.3` — Обновление вики и постоянная политика для новых PR
- Перенести актуальный план v2.0 на `wiki.taucetistation.org/Перевод`.
- Убедиться, что `translation-lint.py` и `translation_tests.dm` обязательны в CI для всех новых PR и ловят регрессии (гомоглифы, shadowing, битый `cases`, кириллицу в `log_admin`).
