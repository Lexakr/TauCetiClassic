/obj/item/clothing/head/wizard
	name = "wizard hat"
	cases = list("шляпа мага", "шляпы мага", "шляпе мага", "шляпу мага", "шляпой мага", "шляпе мага")
	gender = FEMALE
	desc = "Странного вида шляпа, несомненно принадлежащая настоящему волшебнику."
	icon_state = "wizard"
	//Not given any special protective value since the magic robes are full-body protection --NEO
	siemens_coefficient = 0.4
	body_parts_covered = 0

/obj/item/clothing/head/wizard/atom_init(mapload, ...)
	. = ..()
	AddComponent(/datum/component/magic_item/wizard)

/obj/item/clothing/head/wizard/santa
	name = "Santa's hat"
	cases = list("колпак Санты", "колпака Санты", "колпаку Санты", "колпак Санты", "колпаком Санты", "колпаке Санты")
	gender = MALE
	desc = "Хо-хо-хо! С Рождеством!"
	icon_state = "santahat"
	flags = HEADCOVERSEYES
	render_flags = parent_type::render_flags | HIDE_ALL_HAIR
	body_parts_covered = HEAD

/obj/item/clothing/head/wizard/ushanka
	name = "ushanka"
	cases = list("ушанка", "ушанки", "ушанке", "ушанку", "ушанкой", "ушанке")
	gender = FEMALE
	desc = "Идеально для зимы в Сибири, да?"
	flags_inv = HIDEEARS
	icon_state = "ushanka_black_brown-down"
	var/ushanka_state = "ushanka_black_brown"
	cold_protection = HEAD
	min_cold_protection_temperature = HELMET_MIN_COLD_PROTECTION_TEMPERATURE

/obj/item/clothing/head/wizard/ushanka/atom_init()
	. = ..()
	icon_state = "[ushanka_state]-down"
	item_state = "[ushanka_state]-down"

/obj/item/clothing/head/wizard/ushanka/attack_self(mob/user)
	if(flags_inv & HIDEEARS)
		icon_state = "[ushanka_state]-up"
		item_state = "[ushanka_state]-up"
		flags_inv &= ~HIDEEARS
		to_chat(user, "You raise the ear flaps on the ushanka.")
	else
		icon_state = "[ushanka_state]-down"
		item_state = "[ushanka_state]-down"
		flags_inv |= HIDEEARS
		to_chat(user, "You lower the ear flaps on the ushanka.")

/obj/item/clothing/head/wizard/ushanka/black
	ushanka_state = "ushanka_black"
	icon_state = "ushanka_black-down"

/obj/item/clothing/head/wizard/ushanka/brown
	ushanka_state = "ushanka_brown_brown"
	icon_state = "ushanka_brown_brown-down"

/obj/item/clothing/head/wizard/ushanka/black_white
	ushanka_state = "ushanka_black_white"
	icon_state = "ushanka_black_white-down"

/obj/item/clothing/head/wizard/ushanka/brown_white
	ushanka_state = "ushanka_brown_white"
	icon_state = "ushanka_brown_white-down"

/obj/item/clothing/head/wizard/red
	name = "red wizard hat"
	cases = list("красная шляпа мага", "красной шляпы мага", "красной шляпе мага", "красную шляпу мага", "красной шляпой мага", "красной шляпе мага")
	gender = FEMALE
	desc = "Странного вида красная шляпа, несомненно принадлежащая настоящему волшебнику."
	icon_state = "redwizard"

/obj/item/clothing/head/wizard/fake
	name = "wizard hat"
	cases = list("шляпа мага", "шляпы мага", "шляпе мага", "шляпу мага", "шляпой мага", "шляпе мага")
	gender = FEMALE
	desc = "Блёстками на ней вышито «ВОЛШЫБНИК». В комплекте идёт крутая борода."
	icon_state = "wizard-fake"
	body_parts_covered = HEAD|FACE

/obj/item/clothing/head/wizard/pirate
	name = "pirate hat"
	cases = list("пиратская треуголка", "пиратской треуголки", "пиратской треуголке", "пиратскую треуголку", "пиратской треуголкой", "пиратской треуголке")
	gender = FEMALE
	desc = "Аррр."
	icon_state = "pirate"
	item_state = "pirate"

/obj/item/clothing/head/wizard/crusader
	name = "crusader topfhelm"
	cases = list("топфхельм крестоносца", "топфхельма крестоносца", "топфхельму крестоносца", "топфхельм крестоносца", "топфхельмом крестоносца", "топфхельме крестоносца")
	gender = MALE
	desc = "Пусть зовут вас ведроголовым, но кто будет смеяться, когда начнётся крестовый поход?"
	icon_state = "crusader"
	flags = HEADCOVERSEYES|HEADCOVERSMOUTH
	render_flags = parent_type::render_flags | HIDE_ALL_HAIR
	flags_inv = HIDEMASK|HIDEEARS|HIDEEYES

/obj/item/clothing/head/wizard/black_hood
	name = "black hood"
	cases = list("чёрный капюшон", "чёрного капюшона", "чёрному капюшону", "чёрный капюшон", "чёрным капюшоном", "чёрном капюшоне")
	gender = MALE
	desc = "Капюшон, скрывающий голову."
	icon_state = "necromancer"
	item_state = "necromancer"
	flags = HEADCOVERSEYES
	render_flags = parent_type::render_flags | HIDE_ALL_HAIR

/obj/item/clothing/head/wizard/nimb
	name = "Nimb"
	cases = list("нимб", "нимба", "нимбу", "нимб", "нимбом", "нимбе")
	gender = MALE
	desc = "Просто нимб."
	icon_state = "wizard_nimb"

/obj/item/clothing/head/wizard/cowboy
	name = "cowboy hat"
	cases = list("ковбойская шляпа", "ковбойской шляпы", "ковбойской шляпе", "ковбойскую шляпу", "ковбойской шляпой", "ковбойской шляпе")
	gender = FEMALE
	icon_state = "cowboy_hat"
	item_state = "cowboy_hat"
	desc = "Здорово, партнёр!"

/obj/item/clothing/head/wizard/bearpelt
	name = "bear pelt hat"
	cases = list("шапка из медвежьей шкуры", "шапки из медвежьей шкуры", "шапке из медвежьей шкуры", "шапку из медвежьей шкуры", "шапкой из медвежьей шкуры", "шапке из медвежьей шкуры")
	gender = FEMALE
	desc = "Пушистая."
	icon_state = "bearpelt"
	item_state = "bearpelt"
	render_flags = parent_type::render_flags | HIDE_ALL_HAIR

/obj/item/clothing/head/wizard/gnome_hat
	name = "gnome hat"
	cases = list("колпак гнома", "колпака гнома", "колпаку гнома", "колпак гнома", "колпаком гнома", "колпаке гнома")
	gender = MALE
	desc = "Остроконечный красный колпак."
	icon_state = "gnome_hat"

/obj/item/clothing/head/wizard/marisa
	name = "witch hat"
	cases = list("шляпа ведьмы", "шляпы ведьмы", "шляпе ведьмы", "шляпу ведьмы", "шляпой ведьмы", "шляпе ведьмы")
	gender = FEMALE
	desc = "Странного вида шляпа — так и хочется пустить огненный шар."
	icon_state = "marisa"

/obj/item/clothing/head/wizard/magus
	name = "magus helm"
	cases = list("шлем магуса", "шлема магуса", "шлему магуса", "шлем магуса", "шлемом магуса", "шлеме магуса")
	gender = MALE
	desc = "Загадочный шлем, гудящий от неземной силы."
	icon_state = "magus"
	item_state = "magus"
	body_parts_covered = HEAD|FACE|EYES

/obj/item/clothing/head/wizard/amp
	name = "psychic amplifier"
	cases = list("пси-усилитель", "пси-усилителя", "пси-усилителю", "пси-усилитель", "пси-усилителем", "пси-усилителе")
	gender = MALE
	desc = "Пси-усилитель в виде тернового венца. Похож на тиару, скрещённую с промышленным роботом."
	icon_state = "amp"

/obj/item/clothing/head/wizard/amp/shielded
	name = "tiara of protection"
	cases = list("тиара защиты", "тиары защиты", "тиаре защиты", "тиару защиты", "тиарой защиты", "тиаре защиты")
	gender = FEMALE
	desc = "Пси-усилитель в виде тернового венца. Похож на тиару, скрещённую с промышленным роботом. Эта излучает защитную ауру."

/obj/item/clothing/head/wizard/amp/shielded/atom_init()
	. = ..()

	var/obj/effect/effect/forcefield/F = new
	AddComponent(/datum/component/forcefield, "wizard field", 20, 3 SECONDS, 5 SECONDS, F, TRUE, TRUE)

/obj/item/clothing/head/wizard/amp/shielded/proc/activate(mob/living/user)
	if(iswizard(user) || iswizardapprentice(user))
		SEND_SIGNAL(src, COMSIG_FORCEFIELD_PROTECT, user)

/obj/item/clothing/head/wizard/amp/shielded/proc/deactivate(mob/living/user)
	SEND_SIGNAL(src, COMSIG_FORCEFIELD_UNPROTECT, user)

/obj/item/clothing/head/wizard/amp/shielded/equipped(mob/living/user, slot)
	. = ..()

	if(slot == SLOT_HEAD)
		activate(user)

/obj/item/clothing/head/wizard/amp/shielded/dropped(mob/living/user)
	. = ..()
	if(slot_equipped == SLOT_HEAD)
		deactivate(user)

/obj/item/clothing/head/wizard/cap
	name = "gentlemans cap"
	cases = list("джентльменская кепка", "джентльменской кепки", "джентльменской кепке", "джентльменскую кепку", "джентльменской кепкой", "джентльменской кепке")
	gender = FEMALE
	desc = "Серая клетчатая кепка, сотканная из редчайших нитей."
	icon_state = "gentcap"

/obj/item/clothing/head/wizard/redhood
	name = "wizard hood"
	cases = list("капюшон мага", "капюшона мага", "капюшону мага", "капюшон мага", "капюшоном мага", "капюшоне мага")
	gender = MALE
	desc = "Странный красный капюшон, расшитый самоцветами."
	icon_state = "wiz_red_hood"

/obj/item/clothing/head/wizard/bluehood
	name = "wizard hood"
	cases = list("капюшон мага", "капюшона мага", "капюшону мага", "капюшон мага", "капюшоном мага", "капюшоне мага")
	gender = MALE
	desc = "Странный синий капюшон, расшитый самоцветами."
	icon_state = "wiz_blue_hood"

/obj/item/clothing/suit/wizrobe
	name = "wizard robe"
	cases = list("мантия мага", "мантии мага", "мантии мага", "мантию мага", "мантией мага", "мантии мага")
	gender = FEMALE
	desc = "Великолепная мантия, расшитая самоцветами и, похоже, излучающая силу."
	icon_state = "wizard"
	item_state = "wizrobe"
	gas_transfer_coefficient = 0.01 // IT'S MAGICAL OKAY JEEZ +1 TO NOT DIE
	permeability_coefficient = 0.01
	armor = list(melee = 30, bullet = 10, laser = 10,energy = 20, bomb = 20, bio = 20, rad = 20)
	allowed = list(/obj/item/weapon/teleportation_scroll)
	siemens_coefficient = 0.4
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS

/obj/item/clothing/suit/wizrobe/atom_init(mapload, ...)
	. = ..()
	AddComponent(/datum/component/magic_item/wizard)

/obj/item/clothing/suit/wizrobe/santa
	name = "Santa's suit"
	cases = list("костюм Санты", "костюма Санты", "костюму Санты", "костюм Санты", "костюмом Санты", "костюме Санты")
	gender = MALE
	desc = "Праздничный!"
	icon_state = "santa"
	item_state = "santa"

/obj/item/clothing/suit/wizrobe/wiz_blue
	name = "blue jacket"
	cases = list("синяя куртка", "синей куртки", "синей куртке", "синюю куртку", "синей курткой", "синей куртке")
	gender = FEMALE
	desc = "Стильная куртка, расшитая самоцветами, прямо из глубокого космоса."
	icon_state = "mage_jacket_blue"
	item_state = "mage_jacket_blue"

/obj/item/clothing/suit/wizrobe/wiz_red
	name = "red jacket"
	cases = list("красная куртка", "красной куртки", "красной куртке", "красную куртку", "красной курткой", "красной куртке")
	gender = FEMALE
	desc = "Стильная куртка, расшитая самоцветами, прямо из глубокого космоса."
	icon_state = "mage_jacket_red"
	item_state = "mage_jacket_red"

/obj/item/clothing/suit/wizrobe/red
	name = "red wizard robe"
	cases = list("красная мантия мага", "красной мантии мага", "красной мантии мага", "красную мантию мага", "красной мантией мага", "красной мантии мага")
	gender = FEMALE
	desc = "Великолепная красная мантия, расшитая самоцветами и, похоже, излучающая силу."
	icon_state = "redwizard"
	item_state = "redwizrobe"

/obj/item/clothing/suit/wizrobe/pirate
	name = "pirate coat"
	cases = list("пиратский камзол", "пиратского камзола", "пиратскому камзолу", "пиратский камзол", "пиратским камзолом", "пиратском камзоле")
	gender = MALE
	desc = "Аррр."
	icon_state = "pirate"
	item_state = "pirate"
	body_parts_covered = UPPER_TORSO|ARMS

/obj/item/clothing/suit/wizrobe/crusader
	name = "crusader tabard"
	cases = list("табард крестоносца", "табарда крестоносца", "табарду крестоносца", "табард крестоносца", "табардом крестоносца", "табарде крестоносца")
	gender = MALE
	desc = "Кольчуга с накинутой поверх тканью. Non nobis domini и всё такое."
	icon_state = "crusader"
	item_state = "armor"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS
	allowed = list(/obj/item/weapon/claymore,/obj/item/weapon/shield/riot/roman)

/obj/item/clothing/suit/wizrobe/necromancer_hoodie
	name = "necromancer hoodie"
	cases = list("балахон некроманта", "балахона некроманта", "балахону некроманта", "балахон некроманта", "балахоном некроманта", "балахоне некроманта")
	gender = MALE
	desc = "Этот балахон всем своим видом велит вам «молчать»!"
	icon_state = "necromancer"
	item_state = "necromancer"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS

/obj/item/clothing/suit/wizrobe/holidaypriest
	name = "holiday priest"
	cases = list("праздничная ряса священника", "праздничной рясы священника", "праздничной рясе священника", "праздничную рясу священника", "праздничной рясой священника", "праздничной рясе священника")
	gender = FEMALE
	desc = "Прекрасный праздник, сын мой."
	icon_state = "holidaypriest"
	item_state = "holidaypriest"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS

/obj/item/clothing/suit/wizrobe/serifcoat
	name = "serif coat"
	cases = list("пальто шерифа", "пальто шерифа", "пальто шерифа", "пальто шерифа", "пальто шерифа", "пальто шерифа")
	gender = NEUTER
	desc = "Старое пальто."
	icon_state = "serif_coat"
	item_state = "det_suit"

/obj/item/clothing/suit/wizrobe/suspenders
	name = "suspenders"
	cases = list("подтяжки", "подтяжек", "подтяжкам", "подтяжки", "подтяжками", "подтяжках")
	gender = PLURAL
	desc = "Ярко-красные подтяжки."
	icon = 'icons/obj/clothing/belts.dmi'
	icon_state = "suspenders"
	blood_overlay_type = "armor"
	body_parts_covered = 0

/obj/item/clothing/suit/wizrobe/marisa
	name = "witch robe"
	cases = list("мантия ведьмы", "мантии ведьмы", "мантии ведьмы", "мантию ведьмы", "мантией ведьмы", "мантии ведьмы")
	gender = FEMALE
	desc = "В магии главное — сила заклинаний, да-зе!"
	icon_state = "marisa"
	item_state = "marisarobe"

/obj/item/clothing/suit/wizrobe/magusblue
	name = "magus robe"
	cases = list("облачение магуса", "облачения магуса", "облачению магуса", "облачение магуса", "облачением магуса", "облачении магуса")
	gender = NEUTER
	desc = "Бронированная мантия, словно излучающая тёмную силу."
	icon_state = "magusblue"
	item_state = "magusblue"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS

/obj/item/clothing/suit/wizrobe/magusred
	name = "magus robe"
	cases = list("облачение магуса", "облачения магуса", "облачению магуса", "облачение магуса", "облачением магуса", "облачении магуса")
	gender = NEUTER
	desc = "Бронированная мантия, словно излучающая тёмную силу."
	icon_state = "magusred"
	item_state = "magusred"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS

/obj/item/clothing/suit/wizrobe/psypurple
	name = "purple robes"
	cases = list("пурпурная мантия", "пурпурной мантии", "пурпурной мантии", "пурпурную мантию", "пурпурной мантией", "пурпурной мантии")
	gender = FEMALE
	desc = "Тяжёлая королевская пурпурная мантия, прошитая пси-усилителями и странными выпуклыми линзами. Не стирать в машинке."
	icon_state = "psyamp"
	item_state = "psyamp"
	allowed = list(/obj/item/weapon/scythe)

/obj/item/clothing/suit/wizrobe/gentlecoat
	name = "gentlemans coat"
	cases = list("джентльменское пальто", "джентльменского пальто", "джентльменскому пальто", "джентльменское пальто", "джентльменским пальто", "джентльменском пальто")
	gender = NEUTER
	desc = "Плотный серый твидовый пиджак. Для джентльмена особого рода."
	icon_state = "gentlecoat"
	item_state = "gentlecoat"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS

/obj/item/clothing/suit/wizrobe/fake
	name = "wizard robe"
	cases = list("мантия мага", "мантии мага", "мантии мага", "мантию мага", "мантией мага", "мантии мага")
	gender = FEMALE
	desc = "Довольно тусклая синяя мантия, пытающаяся сойти за настоящую мантию мага."
	icon_state = "wizard-fake"
	item_state = "wizrobe"
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 0, rad = 0)

/obj/item/clothing/head/wizard/marisa/fake
	name = "witch hat"
	cases = list("шляпа ведьмы", "шляпы ведьмы", "шляпе ведьмы", "шляпу ведьмы", "шляпой ведьмы", "шляпе ведьмы")
	gender = FEMALE
	desc = "Странного вида шляпа — так и хочется пустить огненный шар."
	icon_state = "marisa"
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 0, rad = 0)

/obj/item/clothing/suit/wizrobe/marisa/fake
	name = "witch robe"
	cases = list("мантия ведьмы", "мантии ведьмы", "мантии ведьмы", "мантию ведьмы", "мантией ведьмы", "мантии ведьмы")
	gender = FEMALE
	desc = "В магии главное — сила заклинаний, да-зе!"
	icon_state = "marisa"
	item_state = "marisa"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 0, rad = 0)

/obj/item/clothing/suit/wizrobe/tape
	name = "tape robe"
	cases = list("мантия из скотча", "мантии из скотча", "мантии из скотча", "мантию из скотча", "мантией из скотча", "мантии из скотча")
	gender = FEMALE
	desc = "Прекрасная мантия, склеенная из магически заряженного скотча."
	icon_state = "taperobe"
	item_state = "taperobe"

/obj/item/clothing/suit/wizrobe/black
	name = "black wizard robe"
	cases = list("чёрная мантия мага", "чёрной мантии мага", "чёрной мантии мага", "чёрную мантию мага", "чёрной мантией мага", "чёрной мантии мага")
	gender = FEMALE
	desc = "Зловещая чёрная мантия, расшитая самоцветами и источающая запах смерти и тлена."
	icon_state = "blackwizard"
	item_state = "blackwizard"

/obj/item/clothing/suit/wizrobe/yellow
	name = "yellow wizard robe"
	cases = list("жёлтая мантия мага", "жёлтой мантии мага", "жёлтой мантии мага", "жёлтую мантию мага", "жёлтой мантией мага", "жёлтой мантии мага")
	gender = FEMALE
	desc = "Великолепная жёлтая мантия, расшитая самоцветами и, похоже, излучающая силу."
	icon_state = "yellowwizard"
	item_state = "yellowwizard"

/obj/item/clothing/head/wizard/tape
	name = "tape hat"
	cases = list("шляпа из скотча", "шляпы из скотча", "шляпе из скотча", "шляпу из скотча", "шляпой из скотча", "шляпе из скотча")
	gender = FEMALE
	desc = "Магически заряженная шляпа, полностью сделанная из скотча. В ней почти ничего не видно."
	icon_state = "tapehat"
	item_state =  "tapehat"
	flags_inv = HIDEMASK|HIDEEARS|HIDEEYES|HIDEFACE
	render_flags = parent_type::render_flags | HIDE_ALL_HAIR
	body_parts_covered = FACE|EYES

/obj/item/clothing/head/wizard/black
	name = "black wizard hat"
	cases = list("чёрная шляпа мага", "чёрной шляпы мага", "чёрной шляпе мага", "чёрную шляпу мага", "чёрной шляпой мага", "чёрной шляпе мага")
	gender = FEMALE
	desc = "Странного вида чёрная шляпа, несомненно принадлежащая настоящему скелету. Жутковато."
	icon_state = "blackwizard"
	item_state = "blackwizard"

/obj/item/clothing/head/wizard/yellow
	name = "yellow wizard hat"
	cases = list("жёлтая шляпа мага", "жёлтой шляпы мага", "жёлтой шляпе мага", "жёлтую шляпу мага", "жёлтой шляпой мага", "жёлтой шляпе мага")
	gender = FEMALE
	desc = "Странного вида жёлтая шляпа, несомненно принадлежащая могущественному волшебнику."
	icon_state = "yellowwizard"
	item_state = "yellowwizard"
