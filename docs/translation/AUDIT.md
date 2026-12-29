# Ревью-аудит локализации TauCetiClassic

> [!IMPORTANT]
> **Аудированный срез:** репозиторий `TauCetiClassic`, база `upstream/master @ 90c8ac555e` (ветка `localization`, перепроверено 2026-12-24/30 после обновления на 118+ коммитов от предыдущего среза `7e4597a7b1`).

Документ разбирает фактическое состояние русского перевода в коде, оценивает актуальность [wiki/Перевод](https://wiki.taucetistation.org/%D0%9F%D0%B5%D1%80%D0%B5%D0%B2%D0%BE%D0%B4) и [TRANSLATION.md](../../.github/wiki/TRANSLATION.md), и фиксирует подтверждённые баги уровней **P0 / P1 / P2**.

---

## 1. Сводка фактического покрытия

Статистический скан выполнен по всем `2 695` `.dm`-файлам в `code/`, `64` TGUI-интерфейсам, `47` файлам `tgui-panel`, `17` NanoUI-шаблонам, `interface/`, `html/`, `config/` и `91` карте `.dmm`.

| Слой / метрика | Покрытие | Детали |
| --- | --- | --- |
| Кодировка `code/**/*.dm` | **100% OK** | `2 695` файлов; `0` не-UTF-8, `0` файлов с UTF-8 BOM |
| `desc = "..."` | **1 119 / 6 192 (~18,1%)** | На `7e4597a7b1` было `1 086 / 6 187`. Лучше всего переведены `projectiles`, `defines`, `hud`, `qualities`, `spawners_menu`, `mafia`, `status_effects` |
| `cases = list(...)` vs `name = "..."` | **759 / 10 622 (~7,1%)** | На `7e4597a7b1` было `729 / 10 894`. Прирост в основном за счёт новых/обновлённых предметов и локаций |
| Явный `gender =` у типов с `cases` | **27 / 759 (~3,6%)** | У **96,4%** локализованных типов `gender` не задан и остаётся дефолтным `NEUTER` |
| Кириллица напрямую в `name = "..."` | **380 типов** | На `7e4597a7b1` было `364` (`religion`, `gamemodes`, `spawners_menu`, `spells`, `_onclick/hud`, `ai_laws.dm`, `mafia`, `status_effects`, `paperwork` и др.) |
| Пользовательские сообщения (`to_chat`, `visible_message`, `show_message`, `balloon_alert`, `tgui_alert`, `tgui_input_*`, `alert`, `input`, `browse`, `audible_message`, `custom_emote`) | **1 483 RU / 101 MIX / 10 675 EN (~12,1% чистый RU)** | `413` русских строк дополнительно содержат сырые интерполяции `[src]`/`[I]`/`[M]`/`[A.name]`, протекающие английскими именами |
| TGUI-интерфейсы (`tgui/packages/tgui/interfaces`) | **9 RU / 3 MIX / 52 EN** | **RU:** `Apc.js`, `BodyScanner.js`, `Cryo.js`, `InteractionPanel.tsx` *(новый!)*, `NuclearBomb.js`, `SpawnersMenu.js`, `Vote.tsx`, `Wires.js`, `common/InterfaceLockNoticeBox.js`. **MIX:** `BloomEdit.js` (`10/10`), `MafiaPanel.js` (`12/1`), `ProfileSettings.js` (`2/1`). Остальные `52` (включая новый `DnaModifier.js` из `#14267`) — полностью EN |
| `tgui-panel` (окно чата, вкладки, настройки, эмоции) | **0 / 47 (0%)** | `0` кириллических символов |
| NanoUI (`nano/templates`) | **0 RU / 2 MIX / 15 EN** | **MIX:** `pda.tmpl`, `shop.tmpl`. `dna_modifier.tmpl` удалён и портирован на TGUI (`#14267`) |
| Сырой HTML в DM | `146` вызовов `browse()` / `293` упоминаний `datum/browser` | Единого учёта покрытия нет |
| Клиентский скин `interface/skin.dmf` | **0%** | `interface/interface.dm` переведён частично |
| `examine()` | **39 / 227 (~17,2%)** | Базовые `/atom/proc/get_examine_name` и `/atom/proc/examine` ([atoms.dm](../../code/game/atoms.dm#L298-L355)) и `/mob/living/carbon/human/examine` ([examine.dm](../../code/modules/mob/living/carbon/human/examine.dm#L1-L70)) — **100% EN** |
| Вербы (`set name =`) | **5 / 703 (<1%)** | Топ категорий: `Object`, `Debug`, `Admin`, `Server`, `Preferences`, `IC`, `Fun` |
| Карты `.dmm` (`91` файл) | **7 / 9 536 `name`, 2 / 660 `desc`** | Топ `name=`-переопределений: `/obj/machinery/door`, `/obj/item/device`, `/obj/machinery/power`, `/obj/machinery/door_control`, `/obj/machinery/atmospherics`, `/obj/effect/landmark`, `/obj/structure/sign`, `/turf/simulated/floor`, `/obj/machinery/computer`, `/area/station/security` |
| Использование макросов ([_translation.dm](../../code/__DEFINES/_translation.dm)) | активно, но неравномерно | Вне `_translation.dm` (без комментариев): `CASE`: `327`, `pluralize_russian`: `45`, `C_CASE`: `26`, `PLURALIZE_RUSSIAN_POINTS`: `15`, `VERB_RU`: `10`, `ANYMORPH`: `8`, `THEY_RU`: `4`, `PLUR_SECONDS_LEFT`: `3`, `PLUR_UNITS`: `2`, `PLUR_SECONDS_IN`: `2`, `CASEPLUS`: `1`, `VERB2_RU`: `1`, `PLUR_MINUTES_IN`: `1`; остальные `*_RU` и `PLUR_MINUTES_LEFT`: `0` вызовов |

---

## 2. Ревью текущего плана на вики (`wiki.taucetistation.org/Перевод`)

Текущая страница на вики выполняет роль координационной заметки, но как рабочий план устарела и не отражает реальное состояние репозитория.

### 2.1. Что устарело или противоречит фактам

1. **Размытые и ложные статусы этапов.**
   - Вики пишет: «Этап 1 (мы сейчас тут)» и «Этап 2 (мы частично тут уже, рокетсайнс и не стоит всех затрат технических и временных затрат...)».
   - По факту проект давно работает **одновременно** в Этапах 1, 2 и 3: в `master` уже есть `759` определений `cases`, локализованы локации (`#13060`), гидропоника (`#13532`), импланты (`#12903`), броня (`#12855`), органы (`#12716`), патроны (`#12281`), законы ИИ, эмоции (`#14629`), а макросы `_translation.dm` работают в проде. Формулировка про «рокетсайнс» вводит новых контрибьюторов и агентов в заблуждение.

2. **Противоречие по антагонистам и целям.**
   - Этап 1 разрешает «Описания для антагов», но крупный PR перевода целей и статистики антагонистов (`#12843`) был **полностью откачен** в `#12935` (`f8727e5208`, 52 файла).
   - Сейчас `code/game/gamemodes/objectives/` (`59` файлов) практически не переведён, а в `roles/` и `factions/` остались непереведённые сообщения и сырые `[target.assigned_role]`.

3. **Раздел «Медицинский отдел / хим. вещества ID или иная реализация / Вирусология» технически некорректен.**
   - В `code/modules/reagents/reagent_types/` находится **582 реагента** (`Core`: 51, `Medicine`: 107, `Toxic`: 96, `Miscellaneous`: 81, `Drinks`: 197, `Foods`: 50), и они почти не переведены (`0` `cases` в `reagent_types`; кириллица есть только в паре десятков строк `Drinks` и `Toxic`, в остальном переведены контейнеры и растения).
   - **«Перевод ID» недопустим:** `id` реагента является строковым ключом в `global.chemical_reagents_list`, рецептах ([chemistry_tests.dm](../../code/unit_tests/chemistry_tests.dm)), аллергиях и картах. Локализовать нужно отображаемое имя через `cases` (не трогая `id` и осторожно работая с `name` — есть `29` обращений к `chemical_reagents_list` / `reagent_name`, включая `get_master_reagent_name()`).
   - В `code/modules/virus2/` (`12` файлов) перевод фактически нулевой (только `184` символа кириллицы в `effect.dm`), хотя интерфейсы вирусологии уже перенесены на TGUI (`#14184`: `DiseaseSplicer.js`, `DishIncubator.js`, `IsolationCentrifuge.js` — все три сейчас на английском).

4. **Двусмысленный и застрявший пункт «Перевод полов, требуются опытные кодеры».**
   - Неясно, речь о **полах (`turf/simulated/floor`)** или о **роде/поле (`gender`)**:
     - Если про **полы**: [floor.dm](../../code/game/turfs/simulated/floor.dm#L465-L645) уже частично переведён, но застрял в разнобое («покрытие» на строках 465, 572, 589, 600 vs «обшивка» на 562, 630, 637–644).
     - Если про **`gender`**: системный конфликт действительно не решён — BYOND смешивает биологический пол моба и грамматический род объекта, при этом у `96,4%` объектов с `cases` `gender` вообще не выставлен.

5. **Уже выполненные пункты до сих пор значатся «Под вопросом».**
   - Автоматические эмоуты (`code/datums/emotes/`) переведены в PR `#14629` (июнь 2026), а в `#14782`/новых PR добавлена переведённая `InteractionPanel.tsx`.
   - Законы ИИ ([ai_laws.dm](../../code/datums/ai_laws.dm)) уже переведены.

### 2.2. Критические слепые зоны (чего в старом плане нет вообще)

1. **Нет «Этапа 0» (фундамент, багфиксы, CI-проверки).** Без автоматических проверок в `master` уже попали out-of-bounds в `cases`, сломанный скорборд, 239 shadowing-багов и гомоглифы.
2. **Нет стратегии по `9 536` переопределениям `name=` и `660` `desc=` в `.dmm` картах** и динамическим переименованиям (ручка, этикетировщик, APC, ID-карты, КПК).
3. **Нет разделения UI-стеков:** TGUI (актуальный) vs NanoUI (выводится из эксплуатации) vs сырой HTML (`browse()`/`datum/browser`) vs `tgui-panel` vs `interface/skin.dmf`.
4. **Нет плана по базовому `examine()`** — главному источнику гибридных сообщений «That's a ... / русское desc / It contains: 50 units of liquid.» для игрока.
5. **Нет явного стоп-листа («не переводим вообще / в последнюю очередь»):** админ-модули (`code/modules/admin/`), `datumvars.dm`, `buildmode`, `debug`, юнит-тесты.
6. **Нет машиночитаемого глоссария и регламента для ИИ-агентов / малых PR-батчей.**
7. **Словарь на вики слишком мал:** отсутствуют даже `NanoTrasen` (в коде 5 разных вариантов!), `Phoron` vs `Plasma`, `Syndicate`, `Airlock`, `APC`, `AI`/`Cyborg`/`pAI`, единицы измерения (`units`/`юниты`), профессии (кроме глав) и единая политика по `ё`.

---

## 3. Ревью техдока `.github/wiki/TRANSLATION.md`

Файл [TRANSLATION.md](../../.github/wiki/TRANSLATION.md) полезен как минимальная памятка, но отстаёт от реальной кодовой базы:

| Проблема | Факт в коде |
| --- | --- |
| Утверждает: «Мы не трогаем оригинальное `name` объекта» | В коде уже **380 типов** с кириллицей в `name` (`alert.dm`, `religion`, `spawners_menu`, `spells`, `ai_laws.dm`, `mafia`, `status_effects`). При этом есть `1 724` опасных паттерна `.name ==` / `get_area_by_name` / `assigned_role ==` / `job.title ==` и уже были откаты (`#12207`, `#10118`). Нет чёткой матрицы «где можно, где нельзя». |
| Перечисляет `gender` только как `MALE`, `FEMALE`, `NEUTER` | Упущено значение **`PLURAL`** (ножницы, очки, перчатки, стержни и т.д.), которое уже используется в `ANYMORPH`, `VERB_RU`, `THEY_RU` и явно объявлено в коде. |
| Утверждает, что `CASE()` «безопасно использовать даже если не определены `cases`» | Умалчивает о 4 рисках: (1) out-of-bounds рантайм при `length(cases) < case`; (2) тройное вычисление аргумента `datum`; (3) краш при `datum == null`; (4) inheritance shadowing (подтип молча наследует чужие `cases` родителя). |
| Не описывает половину `_translation.dm` | Не упомянуты `C_CASE`, `CASEPLUS`, `VERB_RU`, `VERB2_RU`, `ANYMORPH`, `PLUR_UNITS`, `PLUR_SECONDS_LEFT/IN`, `PLUR_MINUTES_LEFT/IN`, `PLURALIZE_RUSSIAN_POINTS`. |
| Нет правил для UI, `examine()`, динамических имён и CI | Не описано, как переводить TGUI (не трогать `act()`/`data.*`), `browse()` (не трогать `href`/`Topic`), `examine()`, `reagent`/`job`, и какие линтеры/тесты запускать перед PR. |

---

## 4. Реестр подтверждённых багов (на `90c8ac555e`)

### 4.1. P0 — Критические (рантайм-краш или сломанный вывод в продакшене)

| № | Файл и строка | Суть проблемы |
| --- | --- | --- |
| P0-1 | [station_areas.dm](../../code/game/area/station_areas.dm#L817-L819) | У `/area/station/rnd/xenobiology` только **5 элементов** в `cases`: пропущен именительный падеж, все индексы сдвинуты, обращение с `PREPOSITIONAL_CASE` (`6`) даёт **рантайм out-of-bounds**. |
| P0-2 | [scoreboard.dm](../../code/game/gamemodes/scoreboard.dm#L160-L175), [_translation.dm](../../code/__DEFINES/_translation.dm#L167) | В PR `#13929` (`1e9c322639`) при переносе `PLURALIZE_RUSSIAN_POINTS` в `_translation.dm` из результата убрали `[points]`, но 15 строк в `scoreboard.dm` не обновили. Итоговый счёт раунда выводит `(очков)` и `(-очков)` **без чисел**. |
| P0-3 | [_translation.dm](../../code/__DEFINES/_translation.dm#L20), [centcomm.dm](../../code/datums/announcements/centcomm.dm#L37) | Макрос `CASE(datum, case)` трижды вычисляет `datum` и не проверяет `null` и `length(cases) >= case`. В `centcomm.dm:37` в него передан вызов процедуры: `CASE((get_area(user)), PREPOSITIONAL_CASE)`. |

### 4.2. P1 — Высокие (системные дефекты и массовые искажения текста)

1. **239 багов наследования `cases` (inheritance shadowing).** *(Выросло с `225` на `7e4597a7b1`!)*
   Родитель задаёт `cases`, потомок переопределяет `name`, но не переопределяет `cases` — `CASE()` возвращает русское имя **родителя**:
   - **`185` в `/obj/item`**, например:
     - `/obj/item/weapon/disk/nuclear` (`"nuclear authentication disk"`) наследует `"дискета"` от `/obj/item/weapon/disk` ([disks.dm](../../code/game/objects/items/weapons/disks.dm#L11)), аналогично тех-диски, языковые диски и т.д.;
     - `/obj/item/weapon/storage/backpack/cultpack` (`"trophy rack"`) наследует `"рюкзак"` от `/obj/item/weapon/storage/backpack` ([cult_items.dm](../../code/game/gamemodes/modes_gameplays/cult/cult_items.dm#L172)).
   - **`47` в `/area`** (`35` `/area/station`, `7` `/area/shuttle`, `4` `/area/centcom`, `1` `/area/custom`), например:
     - `/area/station/engineering/rust` (`"Tokamak Core"`) наследует `"инженерный отдел"` ([gamma_areas.dm](../../code/game/area/gamma_areas.dm#L11));
     - `16` подзон голодека наследуют `"голодек"` ([station_areas.dm](../../code/game/area/station_areas.dm#L468-L516));
     - подзоны `delta_areas.dm`, `centcom_areas.dm`, `shuttle_areas.dm`.
   - **`3` в `/obj/structure`:**
     - `/obj/structure/table/abductor` (`"alien table"`) наследует `"стол"` ([abduction_gear.dm](../../code/game/gamemodes/modes_gameplays/abduction/abduction_gear.dm#L574));
     - `/obj/structure/picture_frame/wooden` и `/obj/structure/picture_frame/metal` ([picture_frame.dm](../../code/modules/paperwork/picture_frame.dm#L162-L166)) *(новое)*.
   - **`3` в `/obj/effect`:** `/obj/effect/ebeam/tape/{police,engineering,science}` ([tape.dm](../../code/game/objects/items/weapons/tape.dm#L20-L50)) *(новое)*.
   - **`1` в `/obj/machinery`:** `/obj/machinery/computer/communications/evac` (`"Shuttle communications console"`) наследует `"консоль коммуникаций"` ([communications.dm](../../code/game/machinery/computer/communications.dm#L582)).

2. **Дефекты макросов в [_translation.dm](../../code/__DEFINES/_translation.dm#L51-L150):**
   - Нет внешних скобок и скобок вокруг `atom` — риск сломать приоритет операторов при подстановке выражений.
   - `ANYMORPH` реализован через `&&`/`||`: если передать пустую строку `""` для `w_male`/`w_female`/`w_neuter` (например, нулевое окончание), она ложна в DM и проваливается в ветку `w_plural`.
   - Некорректный средний род (`NEUTER`): `THEIR_RU`, `TO_RU`, `TO2_RU`, `THEM_RU`, `THEM2_RU`, `BY_RU`, `IN_RU`, `ABOUT_RU` возвращают `"этого"` / `"этому"` / `"это"` / `"этим"` / `"этом"` / `"об этом"` вместо личных местоимений среднего рода `"его"` / `"ему"` / `"нему"` / `"его"` / `"него"` / `"им"` / `"нём"` / `"о нём"`.
   - Отсутствует творительный с предлогом `BY2_RU` (`"ним"` / `"ней"` / `"ним"` / `"ними"` для конструкций «с ним», «перед ней»).

3. **Ошибка дробных чисел в `pluralize_russian()` ([text.dm](../../code/__HELPERS/text.dm#L464-L477)):**
   - При дробном значении `1.5 % 10 = 1.5` не попадает ни в `if(1)`, ни в `if(2 to 4)` и возвращает форму `five` («1.5 юнитов» вместо «1.5 юнита»).
   - Реально затронуты [adv_med.dm](../../code/game/machinery/adv_med.dm#L396) (`blood_volume`) и [_implantcase.dm](../../code/game/objects/items/weapons/implants/_implantcase.dm#L57) (`I.reagents.total_volume`).

4. **96,4% типов с `cases` не задают `gender`** (`27` из `759`), из-за чего `ANYMORPH`/`VERB_RU`/`THEY_RU` склоняют их как средний род (`NEUTER`).

5. **Динамическая мутация `name` в обход `cases`:**
   - [apc.dm](../../code/modules/power/apc.dm#L176) (`L176`, `L230`, `L235`) дописывает `CASE(area, GENITIVE_CASE)` к `cases` — при shadowing или отсутствии `cases` у зоны даёт гибрид или неверную комнату.
   - [_implantcase.dm](../../code/game/objects/items/weapons/implants/_implantcase.dm#L47) при переименовании ручкой меняет только `name`, оставляя старые `cases`.
   - `9 536` переопределений `name=` в `.dmm`-картах не отражаются в статических `cases`.

6. **Конкретные ошибки падежей, числа и непереведённых подстановок:**
   - [nuclearbomb.dm](../../code/game/gamemodes/modes_gameplays/nuclear/nuclearbomb.dm#L116): неверный падеж на строках `L116` (`ACCUSATIVE_CASE`), `L119` (`DATIVE_CASE`), `L141` (`ACCUSATIVE_CASE`), `L144` (`DATIVE_CASE`) — везде нужен `PREPOSITIONAL_CASE` (также `L362`: `DATIVE_CASE` → `PREPOSITIONAL_CASE`).
   - [_implantcase.dm](../../code/game/objects/items/weapons/implants/_implantcase.dm#L30): `Содержит [CASE(implant, NOMINATIVE_CASE)]` вместо `ACCUSATIVE_CASE`; `L57`: `[transfer_amount] единиц` без `PLUR_UNITS`. Аналогично в [_implanter.dm](../../code/game/objects/items/weapons/implants/_implanter.dm#L28): `NOMINATIVE_CASE` → `ACCUSATIVE_CASE`. (Оба также меняют `name` в `update_desc()`.)
   - [ticker.dm](../../code/controllers/subsystem/ticker.dm#L156-L160): `через ... "секунда"` вместо `"секунду"` (`PLUR_SECONDS_IN`).
   - [communications.dm](../../code/game/machinery/computer/communications.dm#L477): `подождите еще ... "минута"` вместо `"минуту"` (при том что на `L522` уже используется `PLUR_MINUTES_IN`).
   - [rune_datum.dm](../../code/game/gamemodes/modes_gameplays/cult/rune_datum.dm#L448): `[pluralize_russian(pylons, "Пилон", "Пилоны")] начинают` -> «Пилон начинают» (несогласование сказуемого).
   - [replicator_attacks.dm](../../code/modules/replicators/replicator_attacks.dm#L171): `cases = list("mine", ...)` (английская заглушка); `L223`: `[C_CASE(src, NOMINATIVE_CASE)] buzzes.` (гибрид).
   - [narsie.dm](../../code/game/gamemodes/modes_gameplays/cult/narsie.dm#L45): `в [A.name]` вместо `CASE(A, PREPOSITIONAL_CASE)`.
   - [rune.dm](../../code/game/gamemodes/modes_gameplays/cult/structures/rune.dm#L75): `силой [I]` (сырой английский `[I]` вместо `CASE(I, GENITIVE_CASE)`).
   - Масштаб остатка: `413` русских строк с сырыми `[src]`/`[I]`/`[M]`/`[A.name]` и `101` смешанное EN/RU сообщение.

### 4.3. P2 — Средние (гомоглифы, глоссарий, стиль, опечатки)

1. **Смешанные кириллица/латиница гомоглифы** (не считая намеренной ловушки `'Дa'` в [admin.dm](../../code/controllers/admin.dm#L68) и вымышленных языков в `language.dm` / `negativeish.dm` / `events.dm:155` / `gamemode.dm:105` / `tables_racks.dm`):
   - [_implantcase.dm](../../code/game/objects/items/weapons/implants/_implantcase.dm#L3): латинская `c` во всех 6 формах `cтеклянный футляр`.
   - [station_areas.dm](../../code/game/area/station_areas.dm#L141): `cборочная линия` / `cборочной линии` (латинская `c`).
   - [traitors.dm](../../code/game/gamemodes/modes_declares/traitors.dm#L12) и [wizard.dm](../../code/game/gamemodes/modes_declares/wizard.dm#L16): `Cиндиката` (латинская `C`).
   - [narsie.dm](../../code/game/gamemodes/modes_gameplays/cult/narsie.dm#L45): `Нар-Cи` (латинская `C`).
   - [newscaster.dm](../../code/game/machinery/newscaster.dm#L1126): `Ученыe` (латинская `e`).
   - [adminhelp.dm](../../code/modules/admin/verbs/adminhelp.dm#L447): `раcсматривает` (латинская `c`).
   - [drone.dm](../../code/modules/mob/living/simple_animal/hostile/retaliate/drone.dm#L4): `Сombat drone` (кириллическая `С` в английском `name`!).
   - [grown.dm](../../code/modules/reagents/reagent_containers/food/snacks/grown.dm#L1247): `Сhur'eech nut` (кириллическая `С` в английском `name`!).

2. **Нарушения глоссария и разнобой стиля:**
   - `ЦентКом` (`13` вхождений, в т.ч. [shuttle_areas.dm](../../code/game/area/shuttle_areas.dm#L45)) vs `Центком` (`7`) — прямое нарушение вики «Центком (не ЦентКом)».
   - `ПДА` (`7`) vs `КПК` (`21`) — нарушение голосования Discord.
   - `НаноТрейзен` (`56`) / `Нанотрейзен` (`12`) / `НаноТрайзен` (`2`) / `NanoTrasen` (`8`) / `Nanotrasen` (`2`) — **5 вариантов** написания.
   - `покрытие` vs `обшивка` в одном файле [floor.dm](../../code/game/turfs/simulated/floor.dm#L465-L644).
   - `ты/тебе/тебя/твой` vs правило «Вы».
   - `еще` (`24`) vs `ещё` (`23`) — отсутствие зафиксированного стандарта по букве `ё`.

3. **Опечатки в уже переведённых строках:**
   - [alert.dm](../../code/_onclick/hud/alert.dm#L232): `Возгарание` → `Возгорание`.
   - [syndicate.dm](../../code/datums/components/gamemodes/syndicate.dm#L195) и [revolution.dm](../../code/game/gamemodes/roles/revolution.dm#L64): `обратится` → `обратиться`.
   - [revolution.dm](../../code/game/gamemodes/roles/revolution.dm#L102): `сначало` → `сначала`.
   - [quirkieish.dm](../../code/datums/qualities/quirkieish.dm#L417): `Коммандования` → `Командования`.

---

## 5. Итоги аудита

Связанные документы:
- Общая архитектура, техспека и правила работы с агентом: [MASTER_PLAN.md](MASTER_PLAN.md)
- Пошаговый бэклог задач по этапам (`WP-0.1` – `WP-6.3`): [BACKLOG.md](BACKLOG.md)
