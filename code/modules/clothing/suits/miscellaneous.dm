/*
 * Contains:
 *		Lasertag
 *		Costume
 *		Misc
 */

/*
 * Lasertag
 */
/obj/item/clothing/suit/lasertag
	name = "laser tag armour"
	cases = list("лазертаг-жилет", "лазертаг-жилета", "лазертаг-жилету", "лазертаг-жилет", "лазертаг-жилетом", "лазертаг-жилете")
	gender = MALE
	desc = "Не принадлежи никому, стреляй во всех!"
	icon_state = "bluetag"
	item_state = "bluetag"
	blood_overlay_type = "armor"
	body_parts_covered = UPPER_TORSO
	allowed = list(/obj/item/weapon/gun/energy/laser/selfcharging/lasertag)
	siemens_coefficient = 3.0

	var/lasertag_color = "none"

/obj/item/clothing/suit/lasertag/bluetag
	name = "blue laser tag armour"
	cases = list("синий лазертаг-жилет", "синего лазертаг-жилета", "синему лазертаг-жилету", "синий лазертаг-жилет", "синим лазертаг-жилетом", "синем лазертаг-жилете")
	gender = MALE
	desc = "Гордость синей команды на всю станцию."
	icon_state = "bluetag"
	item_state = "bluetag"
	allowed = list(/obj/item/weapon/gun/energy/laser/selfcharging/lasertag/bluetag)
	lasertag_color = "blue"

/obj/item/clothing/suit/lasertag/redtag
	name = "red laser tag armour"
	cases = list("красный лазертаг-жилет", "красного лазертаг-жилета", "красному лазертаг-жилету", "красный лазертаг-жилет", "красным лазертаг-жилетом", "красном лазертаг-жилете")
	gender = MALE
	desc = "По слухам, в нём бегаешь быстрее."
	icon_state = "redtag"
	item_state = "redtag"
	allowed = list(/obj/item/weapon/gun/energy/laser/selfcharging/lasertag/redtag)
	lasertag_color = "red"

/*
 * Costume
 */
/obj/item/clothing/suit/pirate
	name = "pirate coat"
	cases = list("пиратский камзол", "пиратского камзола", "пиратскому камзолу", "пиратский камзол", "пиратским камзолом", "пиратском камзоле")
	gender = MALE
	desc = "Аррр."
	icon_state = "pirate"
	item_state = "pirate"
	body_parts_covered = UPPER_TORSO|ARMS


/obj/item/clothing/suit/hgpirate
	name = "pirate captain coat"
	cases = list("камзол капитана пиратов", "камзола капитана пиратов", "камзолу капитана пиратов", "камзол капитана пиратов", "камзолом капитана пиратов", "камзоле капитана пиратов")
	gender = MALE
	desc = "Аррр."
	icon_state = "hgpirate"
	item_state = "hgpirate"
	flags_inv = HIDEJUMPSUIT
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS


/obj/item/clothing/suit/cyborg_suit
	name = "cyborg suit"
	cases = list("костюм киборга", "костюма киборга", "костюму киборга", "костюм киборга", "костюмом киборга", "костюме киборга")
	gender = MALE
	desc = "Костюм для маскарада в образе киборга."
	icon_state = "death"
	item_state = "death"
	flags = CONDUCT
	fire_resist = T0C+5200
	flags_inv = HIDEGLOVES|HIDESHOES|HIDEJUMPSUIT


/obj/item/clothing/suit/greatcoat
	name = "great coat"
	cases = list("шинель", "шинели", "шинели", "шинель", "шинелью", "шинели")
	gender = FEMALE
	desc = "Нацистская шинель."
	icon_state = "nazi"
	item_state = "nazi"


/obj/item/clothing/suit/johnny_coat
	name = "johnny~~ coat"
	cases = list("пиджак «Джонни~~»", "пиджака «Джонни~~»", "пиджаку «Джонни~~»", "пиджак «Джонни~~»", "пиджаком «Джонни~~»", "пиджаке «Джонни~~»")
	gender = MALE
	desc = "Джонни~~"
	icon_state = "johnny"
	item_state = "johnny"


/obj/item/clothing/suit/justice
	name = "justice suit"
	cases = list("костюм правосудия", "костюма правосудия", "костюму правосудия", "костюм правосудия", "костюмом правосудия", "костюме правосудия")
	gender = MALE
	desc = "Выглядит откровенно нелепо."
	icon_state = "justice"
	item_state = "justice"
	flags_inv = HIDEGLOVES|HIDESHOES|HIDEJUMPSUIT
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS


/obj/item/clothing/suit/judgerobe
	name = "judge's robe"
	cases = list("мантия судьи", "мантии судьи", "мантии судьи", "мантию судьи", "мантией судьи", "мантии судьи")
	gender = FEMALE
	desc = "Эта мантия внушает уважение."
	icon_state = "judge"
	item_state = "judge"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS
	allowed = list(/obj/item/weapon/storage/fancy/cigarettes,/obj/item/weapon/spacecash)
	flags_inv = HIDEJUMPSUIT

/obj/item/clothing/suit/apron/overalls
	name = "coveralls"
	cases = list("джинсовый комбинезон", "джинсового комбинезона", "джинсовому комбинезону", "джинсовый комбинезон", "джинсовым комбинезоном", "джинсовом комбинезоне")
	gender = MALE
	desc = "Плотный джинсовый комбинезон."
	icon_state = "overalls"
	item_state = "overalls"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS


/obj/item/clothing/suit/syndicatefake
	name = "red space suit replica"
	cases = list("реплика красного скафандра", "реплики красного скафандра", "реплике красного скафандра", "реплику красного скафандра", "репликой красного скафандра", "реплике красного скафандра")
	gender = FEMALE
	icon_state = "syndicate"
	item_state = "space_suit_syndicate"
	desc = "Пластиковая копия скафандра Синдиката — в ней вы будете выглядеть прямо как настоящий убийца! Это игрушка, она не предназначена для космоса!"
	w_class = SIZE_SMALL
	allowed = list(/obj/item/device/flashlight,/obj/item/weapon/tank/emergency_oxygen,/obj/item/toy)
	flags_inv = HIDEGLOVES|HIDESHOES|HIDEJUMPSUIT
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS

/obj/item/clothing/suit/hastur
	name = "Hastur's Robes"
	cases = list("одеяния Хастура", "одеяний Хастура", "одеяниям Хастура", "одеяния Хастура", "одеяниями Хастура", "одеяниях Хастура")
	gender = PLURAL
	desc = "Одеяния, не предназначенные для смертных."
	icon_state = "hastur"
	item_state = "hastur"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS
	flags_inv = HIDEGLOVES|HIDESHOES|HIDEJUMPSUIT


/obj/item/clothing/suit/imperium_monk
	name = "imperium monk"
	cases = list("облачение монаха Империума", "облачения монаха Империума", "облачению монаха Империума", "облачение монаха Империума", "облачением монаха Империума", "облачении монаха Империума")
	gender = NEUTER
	desc = "А ВЫ убили сегодня ксеноса?"
	icon_state = "imperium_monk"
	item_state = "imperium_monk"
	body_parts_covered = HEAD|UPPER_TORSO|LOWER_TORSO|LEGS|ARMS
	flags_inv = HIDESHOES|HIDEJUMPSUIT


/obj/item/clothing/suit/chickensuit
	name = "chicken suit"
	cases = list("костюм курицы", "костюма курицы", "костюму курицы", "костюм курицы", "костюмом курицы", "костюме курицы")
	gender = MALE
	desc = "Костюм, созданный давным-давно древней империей KFC."
	icon_state = "chickensuit"
	item_state = "chickensuit"
	body_parts_covered = UPPER_TORSO|ARMS|LOWER_TORSO|LEGS
	flags_inv = HIDESHOES|HIDEJUMPSUIT
	siemens_coefficient = 2.0


/obj/item/clothing/suit/monkeysuit
	name = "monkey suit"
	cases = list("костюм обезьяны", "костюма обезьяны", "костюму обезьяны", "костюм обезьяны", "костюмом обезьяны", "костюме обезьяны")
	gender = MALE
	desc = "Костюм, в котором вы выглядите как примат."
	icon_state = "monkeysuit"
	item_state = "monkeysuit"
	body_parts_covered = UPPER_TORSO|ARMS|LOWER_TORSO|LEGS
	flags_inv = HIDEGLOVES|HIDESHOES|HIDEJUMPSUIT
	siemens_coefficient = 2.0


/obj/item/clothing/suit/holidaypriest
	name = "holiday priest"
	cases = list("праздничная ряса священника", "праздничной рясы священника", "праздничной рясе священника", "праздничную рясу священника", "праздничной рясой священника", "праздничной рясе священника")
	gender = FEMALE
	desc = "Прекрасный праздник, сын мой."
	icon_state = "holidaypriest"
	item_state = "holidaypriest"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS
	flags_inv = HIDEJUMPSUIT


/obj/item/clothing/suit/cardborg
	name = "cardborg suit"
	cases = list("костюм картонборга", "костюма картонборга", "костюму картонборга", "костюм картонборга", "костюмом картонборга", "костюме картонборга")
	gender = MALE
	desc = "Обычная картонная коробка с прорезями по бокам."
	icon_state = "cardborg"
	item_state = "cardborg"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO
	flags_inv = HIDEJUMPSUIT

/obj/item/clothing/suit/cardborg/equipped(mob/living/user, slot)
	..()
	if(slot == SLOT_WEAR_SUIT)
		disguise(user)

/obj/item/clothing/suit/cardborg/dropped(mob/living/user)
	..()
	user.remove_alt_appearance("standard_borg_disguise")

/obj/item/clothing/suit/cardborg/proc/disguise(mob/living/carbon/human/H, obj/item/clothing/head/cardborg/borghead)
	if(istype(H))
		if(!borghead)
			borghead = H.head
		if(istype(borghead, /obj/item/clothing/head/cardborg)) //why is this done this way? because equipped() is called BEFORE THE ITEM IS IN THE SLOT WHYYYY
			var/image/I = image(icon = 'icons/mob/robots.dmi' , icon_state = "robot", loc = H)
			I.override = 1
			I.add_overlay(mutable_appearance('icons/mob/robots.dmi', "eyes-robot")) //gotta look realistic
			add_alt_appearance(/datum/atom_hud/alternate_appearance/basic/silicons, "standard_borg_disguise", I) //you look like a robot to robots! (including yourself because you're totally a robot)

/obj/item/clothing/suit/byzantine_dress
	name = "Byzantine dress"
	cases = list("византийское платье", "византийского платья", "византийскому платью", "византийское платье", "византийским платьем", "византийском платье")
	gender = NEUTER
	desc = "Роскошная дорогая одежда из Космической Византии."
	icon_state = "Byzantine_dress"
	item_state = "Byzantine_dress"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS

/*
 * Misc
 */

/obj/item/clothing/suit/straight_jacket
	name = "straight jacket"
	cases = list("смирительная рубашка", "смирительной рубашки", "смирительной рубашке", "смирительную рубашку", "смирительной рубашкой", "смирительной рубашке")
	gender = FEMALE
	desc = "Костюм, полностью сковывающий движения."
	icon_state = "straight_jacket"
	item_state = "straight_jacket"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS
	flags_inv = HIDEGLOVES|HIDESHOES|HIDEJUMPSUIT
	render_flags = parent_type::render_flags | HIDE_TAIL

/obj/item/clothing/suit/ianshirt
	name = "worn shirt"
	cases = list("потёртая футболка", "потёртой футболки", "потёртой футболке", "потёртую футболку", "потёртой футболкой", "потёртой футболке")
	gender = FEMALE
	desc = "Поношенная, но на удивление удобная футболка с изображением Яна. Не сказать, что в ней чувствуешь себя как в объятиях, но очень похоже. Хороша для сна."
	icon_state = "ianshirt"
	item_state = "ianshirt"
	body_parts_covered = UPPER_TORSO|ARMS

/obj/item/clothing/suit/nerdshirt
	name = "gamer shirt"
	cases = list("геймерская футболка", "геймерской футболки", "геймерской футболке", "геймерскую футболку", "геймерской футболкой", "геймерской футболке")
	gender = FEMALE
	desc = "Мешковатая футболка с персонажем старой игры. Зачем кому-то это носить?"
	icon_state = "nerdshirt"
	item_state = "nerdshirt"

/obj/item/clothing/suit/blueshirt
	name = "blue shirt"
	cases = list("синяя футболка", "синей футболки", "синей футболке", "синюю футболку", "синей футболкой", "синей футболке")
	gender = FEMALE
	desc = "Синяя футболка со странными символами. Берегитесь пришельцев!"
	icon_state = "blueshirt"
	item_state = "blueshirt"

/obj/item/clothing/suit/chemshirt
	name = "chemistry shirt"
	cases = list("футболка химика", "футболки химика", "футболке химика", "футболку химика", "футболкой химика", "футболке химика")
	gender = FEMALE
	desc = "Симпатичная оранжевая футболка из особой ткани, скрывающей пятна от реагентов. На ней изображена колба со светящейся кислотой. Поварим?"
	icon_state = "chemshirt"
	item_state = "chemshirt"

/obj/item/clothing/suit/roundshirt
	name = "science shirt"
	cases = list("научная футболка", "научной футболки", "научной футболке", "научную футболку", "научной футболкой", "научной футболке")
	gender = FEMALE
	desc = "Фиолетовая научная футболка с изображением горящей звезды. Спасите Землю! Ой, погодите, уже поздно."
	icon_state = "roundshirt"
	item_state = "roundshirt"

/obj/item/clothing/suit/catshirt
	name = "cat shirt"
	cases = list("футболка с котиком", "футболки с котиком", "футболке с котиком", "футболку с котиком", "футболкой с котиком", "футболке с котиком")
	gender = FEMALE
	desc = "Очень удобная серая футболка с милым котиком. И самое лучшее: любая кошачья или таяранская шерсть идеально вписывается в дизайн!"
	icon_state = "catshirt"
	item_state = "catshirt"

/obj/item/clothing/suit/engishirt
	name = "engineer shirt"
	cases = list("футболка инженера", "футболки инженера", "футболке инженера", "футболку инженера", "футболкой инженера", "футболке инженера")
	gender = FEMALE
	desc = "Свободная футболка из изолирующего материала. Поверьте, я инженер."
	icon_state = "engishirt"
	item_state = "engishirt"

/obj/item/clothing/suit/badengishirt
	name = "bad engineer shirt"
	cases = list("футболка плохого инженера", "футболки плохого инженера", "футболке плохого инженера", "футболку плохого инженера", "футболкой плохого инженера", "футболке плохого инженера")
	gender = FEMALE
	desc = "Свободная футболка из изолирующего материала с изображением гравитационной сингулярности. Не верьте мне, я плохой инженер."
	icon_state = "badengishirt"
	item_state = "badengishirt"

/obj/item/clothing/suit/docshirt
	name = "doc shirt"
	cases = list("футболка врача", "футболки врача", "футболке врача", "футболку врача", "футболкой врача", "футболке врача")
	gender = FEMALE
	desc = "Приятная белая футболка, чтобы показать, что вы модный врач. Пятна крови в комплект не входят."
	icon_state = "docshirt"
	item_state = "docshirt"

/obj/item/clothing/suit/battonshirt
	name = "stunning shirt"
	cases = list("оглушающая футболка", "оглушающей футболки", "оглушающей футболке", "оглушающую футболку", "оглушающей футболкой", "оглушающей футболке")
	gender = FEMALE
	desc = "Красная футболка из прочной ткани рипстоп с изображением окровавленной электродубинки. Аж оглушает."
	icon_state = "battonshirt"
	item_state = "battonshirt"

/obj/item/clothing/suit/arstotzkashirt
	name = "dictator shirt"
	cases = list("футболка диктатора", "футболки диктатора", "футболке диктатора", "футболку диктатора", "футболкой диктатора", "футболке диктатора")
	gender = FEMALE
	desc = "Суровая футболка с изображением красного орла. Отличное знамя для создания собственного государства в отдельно взятом отделе."
	icon_state = "arstotzkashirt"
	item_state = "arstotzkashirt"

/obj/item/clothing/suit/toxicshirt
	name = "toxic shirt"
	cases = list("токсичная футболка", "токсичной футболки", "токсичной футболке", "токсичную футболку", "токсичной футболкой", "токсичной футболке")
	gender = FEMALE
	desc = "Кислотно-зелёная футболка, чтобы сразу было видно, кто здесь главный гад."
	icon_state = "toxicshirt"
	item_state = "toxicshirt"

/obj/item/clothing/suit/jacket
	name = "bomber jacket"
	cases = list("куртка-бомбер", "куртки-бомбера", "куртке-бомберу", "куртку-бомбер", "курткой-бомбером", "куртке-бомбере")
	gender = FEMALE
	desc = "Очки-авиаторы в комплект не входят."
	icon_state = "bomberjacket"
	item_state = "johnny"
	allowed = list(/obj/item/device/flashlight,/obj/item/weapon/tank/emergency_oxygen,/obj/item/toy,/obj/item/weapon/storage/fancy/cigarettes,/obj/item/weapon/lighter)

/obj/item/clothing/suit/jacket/leather
	name = "leather jacket"
	cases = list("кожаная куртка", "кожаной куртки", "кожаной куртке", "кожаную куртку", "кожаной курткой", "кожаной куртке")
	gender = FEMALE
	desc = "Причёска-помпадур в комплект не входит."
	icon_state = "leatherjacket"
	item_state = "hostrench"

/obj/item/clothing/suit/jacket/leather/overcoat
	name = "leather overcoat"
	cases = list("кожаный плащ", "кожаного плаща", "кожаному плащу", "кожаный плащ", "кожаным плащом", "кожаном плаще")
	gender = MALE
	desc = "Чертовски хороший плащ."
	icon_state = "leather_overcoat"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS
	cold_protection = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS

/obj/item/clothing/suit/jacket/puffer
	name = "puffer jacket"
	cases = list("пуховик", "пуховика", "пуховику", "пуховик", "пуховиком", "пуховике")
	gender = MALE
	desc = "Плотная куртка с прорезиненным водонепроницаемым покрытием."
	icon_state = "pufferjacket"
	item_state = "hostrench"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO
	cold_protection = UPPER_TORSO|LOWER_TORSO
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 35, rad = 0)

/obj/item/clothing/suit/jacket/puffer/vest
	name = "puffer vest"
	cases = list("дутый жилет", "дутого жилета", "дутому жилету", "дутый жилет", "дутым жилетом", "дутом жилете")
	gender = MALE
	desc = "Плотный жилет с прорезиненным водонепроницаемым покрытием."
	icon_state = "puffervest"
	item_state = "armor"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO
	cold_protection = UPPER_TORSO|LOWER_TORSO
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 30, rad = 0)

/obj/item/clothing/suit/storage/postal_dude_coat
	name = "black trenchcoat"
	cases = list("чёрный плащ", "чёрного плаща", "чёрному плащу", "чёрный плащ", "чёрным плащом", "чёрном плаще")
	gender = MALE
	desc = "Чёрный плащ."
	icon_state = "dude_coat"
	item_state = "dude_coat"

//pyjamas
//originally intended to be pinstripes >.>

/obj/item/clothing/under/bluepyjamas
	name = "blue pyjamas"
	cases = list("синяя пижама", "синей пижамы", "синей пижаме", "синюю пижаму", "синей пижамой", "синей пижаме")
	gender = FEMALE
	desc = "Слегка старомодная одежда для сна."
	icon_state = "blue_pyjamas"
	item_state = "blue_pyjamas"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS

/obj/item/clothing/under/redpyjamas
	name = "red pyjamas"
	cases = list("красная пижама", "красной пижамы", "красной пижаме", "красную пижаму", "красной пижамой", "красной пижаме")
	gender = FEMALE
	desc = "Слегка старомодная одежда для сна."
	icon_state = "red_pyjamas"
	item_state = "red_pyjamas"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS

//coats

/obj/item/clothing/suit/leathercoat
	name = "leather coat"
	cases = list("кожаный плащ", "кожаного плаща", "кожаному плащу", "кожаный плащ", "кожаным плащом", "кожаном плаще")
	gender = MALE
	desc = "Развевающийся чёрный плащ."
	icon_state = "leathercoat"
	item_state = "leathercoat"

/obj/item/clothing/suit/serifcoat
	name = "serif coat"
	cases = list("пальто шерифа", "пальто шерифа", "пальто шерифа", "пальто шерифа", "пальто шерифа", "пальто шерифа")
	gender = NEUTER
	desc = "Старое пальто."
	icon_state = "serif_coat"
	item_state = "det_suit"

//stripper
/obj/item/clothing/under/stripper
	body_parts_covered = 0

/obj/item/clothing/under/stripper/stripper_pink
	name = "pink swimsuit"
	cases = list("розовый купальник", "розового купальника", "розовому купальнику", "розовый купальник", "розовым купальником", "розовом купальнике")
	gender = MALE
	desc = "Весьма откровенный розовый купальник."
	icon_state = "stripper_p"
	siemens_coefficient = 1

/obj/item/clothing/under/stripper/stripper_green
	name = "green swimsuit"
	cases = list("зелёный купальник", "зелёного купальника", "зелёному купальнику", "зелёный купальник", "зелёным купальником", "зелёном купальнике")
	gender = MALE
	desc = "Весьма откровенный зелёный купальник."
	icon_state = "stripper_g"
	siemens_coefficient = 1

/obj/item/clothing/suit/stripper_pink
	name = "pink skimpy dress"
	cases = list("откровенное розовое платье", "откровенного розового платья", "откровенному розовому платью", "откровенное розовое платье", "откровенным розовым платьем", "откровенном розовом платье")
	gender = NEUTER
	desc = "Весьма откровенное розовое платье."
	icon_state = "stripper_p"
	siemens_coefficient = 1

/obj/item/clothing/suit/stripper_green
	name = "green skimpy dress"
	cases = list("откровенное зелёное платье", "откровенного зелёного платья", "откровенному зелёному платью", "откровенное зелёное платье", "откровенным зелёным платьем", "откровенном зелёном платье")
	gender = NEUTER
	desc = "Весьма откровенное зелёное платье."
	icon_state = "stripper_g"
	siemens_coefficient = 1

/obj/item/clothing/under/stripper/mankini
	name = "the mankini"
	cases = list("манкини", "манкини", "манкини", "манкини", "манкини", "манкини")
	gender = NEUTER
	desc = "Ни один порядочный человек не наденет эту мерзость."
	icon_state = "mankini"
	siemens_coefficient = 1

/obj/item/clothing/suit/xenos
	name = "xenos suit"
	cases = list("костюм ксеноса", "костюма ксеноса", "костюму ксеноса", "костюм ксеноса", "костюмом ксеноса", "костюме ксеноса")
	gender = MALE
	desc = "Костюм из хитиновой шкуры пришельца."
	icon_state = "xenos"
	item_state = "xenos_helm"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS
	flags_inv = HIDEGLOVES|HIDESHOES|HIDEJUMPSUIT
	siemens_coefficient = 2.0
//swimsuit
/obj/item/clothing/under/swimsuit
	siemens_coefficient = 1
	body_parts_covered = 0
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/swimsuit/black
	name = "black swimsuit"
	cases = list("чёрный купальник", "чёрного купальника", "чёрному купальнику", "чёрный купальник", "чёрным купальником", "чёрном купальнике")
	gender = MALE
	desc = "Старомодный чёрный купальник."
	icon_state = "swim_black"
	siemens_coefficient = 1

/obj/item/clothing/under/swimsuit/blue
	name = "blue swimsuit"
	cases = list("синий купальник", "синего купальника", "синему купальнику", "синий купальник", "синим купальником", "синем купальнике")
	gender = MALE
	desc = "Старомодный синий купальник."
	icon_state = "swim_blue"
	siemens_coefficient = 1

/obj/item/clothing/under/swimsuit/purple
	name = "purple swimsuit"
	cases = list("фиолетовый купальник", "фиолетового купальника", "фиолетовому купальнику", "фиолетовый купальник", "фиолетовым купальником", "фиолетовом купальнике")
	gender = MALE
	desc = "Старомодный фиолетовый купальник."
	icon_state = "swim_purp"
	siemens_coefficient = 1

/obj/item/clothing/under/swimsuit/green
	name = "green swimsuit"
	cases = list("зелёный купальник", "зелёного купальника", "зелёному купальнику", "зелёный купальник", "зелёным купальником", "зелёном купальнике")
	gender = MALE
	desc = "Старомодный зелёный купальник."
	icon_state = "swim_green"
	siemens_coefficient = 1

/obj/item/clothing/under/swimsuit/red
	name = "red swimsuit"
	cases = list("красный купальник", "красного купальника", "красному купальнику", "красный купальник", "красным купальником", "красном купальнике")
	gender = MALE
	desc = "Старомодный красный купальник."
	icon_state = "swim_red"
	siemens_coefficient = 1

/obj/item/clothing/suit/batman
	name = "Batman costume"
	cases = list("костюм Бэтмена", "костюма Бэтмена", "костюму Бэтмена", "костюм Бэтмена", "костюмом Бэтмена", "костюме Бэтмена")
	gender = MALE
	desc = "Мои родители мертвы."
	icon_state = "batman"
	item_state = "batman"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS
	flags_inv = HIDESHOES|HIDEJUMPSUIT

/obj/item/clothing/suit/superman
	name = "Superman costume"
	cases = list("костюм Супермена", "костюма Супермена", "костюму Супермена", "костюм Супермена", "костюмом Супермена", "костюме Супермена")
	gender = MALE
	desc = "Это птица? Это самолёт?"
	icon_state = "superman"
	item_state = "superman"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS
	flags_inv = HIDESHOES|HIDEJUMPSUIT


/obj/item/clothing/suit/storage/miljacket_army
	name = "field jacket olive"
	cases = list("оливковая полевая куртка", "оливковой полевой куртки", "оливковой полевой куртке", "оливковую полевую куртку", "оливковой полевой курткой", "оливковой полевой куртке")
	gender = FEMALE
	desc = "Изначально разработана для вооружённых сил США по стандарту MIL-DTL-43455K, а теперь носится и как гражданская одежда. Классический оливковый цвет."
	icon_state = "miljacket_army"
	item_state = "miljacket_army"
	item_state_world = "miljacket_army_w"
	var/can_button_up = 1
	var/is_button_up = 1
	cold_protection = UPPER_TORSO|LOWER_TORSO|ARMS
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/suit/storage/miljacket_army/verb/toggle()
	set name = "Toggle Jacket Buttons"
	set category = "Object"
	set src in usr

	if(usr.incapacitated())
		return 0
	if(!can_button_up)
		to_chat(usr, "You attempt to button-up the velcro on your [src], before promptly realising how silly you are.")
		return 0

	if(!src.is_button_up)
		src.icon_state = initial(icon_state)
		to_chat(usr, "You button up your jacket.")
		src.is_button_up = 1
	else
		src.icon_state += "_open"
		to_chat(usr, "You unbutton your jacket.")
		src.is_button_up = 0
	update_inv_mob() //so our overlays update

/obj/item/clothing/suit/storage/miljacket_army/miljacket_ranger
	name = "field jacket desert"
	cases = list("пустынная полевая куртка", "пустынной полевой куртки", "пустынной полевой куртке", "пустынную полевую куртку", "пустынной полевой курткой", "пустынной полевой куртке")
	gender = FEMALE
	desc = "Изначально разработана для вооружённых сил США по стандарту MIL-DTL-43455K, а теперь носится и как гражданская одежда. Пустынная расцветка морской пехоты."
	icon_state = "miljacket_ranger"
	item_state = "miljacket_ranger"
	item_state_world = "miljacket_ranger_w"

/obj/item/clothing/suit/storage/miljacket_army/miljacket_navy
	name = "field jacket navy"
	cases = list("флотская полевая куртка", "флотской полевой куртки", "флотской полевой куртке", "флотскую полевую куртку", "флотской полевой курткой", "флотской полевой куртке")
	gender = FEMALE
	desc = "Изначально разработана для вооружённых сил США по стандарту MIL-DTL-43455K, а теперь носится и как гражданская одежда. В стиле морского спецназа."
	icon_state = "miljacket_navy"
	item_state = "miljacket_navy"
	item_state_world = "miljacket_navy_w"

/obj/item/clothing/suit/poncho
	name = "poncho"
	cases = list("пончо", "пончо", "пончо", "пончо", "пончо", "пончо")
	gender = NEUTER
	desc = "Классическое, совершенно не расистское пончо."
	icon_state = "classicponcho"
	item_state = "classicponcho"

/obj/item/clothing/suit/poncho/green
	name = "green poncho"
	cases = list("зелёное пончо", "зелёного пончо", "зелёному пончо", "зелёное пончо", "зелёным пончо", "зелёном пончо")
	gender = NEUTER
	desc = "Классическое, совершенно не расистское пончо. Это — зелёное."
	icon_state = "greenponcho"
	item_state = "greenponcho"

/obj/item/clothing/suit/poncho/rainbow
	name = "green poncho"
	cases = list("радужное пончо", "радужного пончо", "радужному пончо", "радужное пончо", "радужным пончо", "радужном пончо")
	gender = NEUTER
	desc = "Классическое, совершенно не расистское пончо. Это — радужное."
	icon_state = "rainbowponcho"
	item_state = "rainbowponcho"

/obj/item/clothing/suit/poncho/red
	name = "red poncho"
	cases = list("красное пончо", "красного пончо", "красному пончо", "красное пончо", "красным пончо", "красном пончо")
	gender = NEUTER
	desc = "Классическое, совершенно не расистское пончо. Это — красное."
	icon_state = "redponcho"
	item_state = "redponcho"

/obj/item/clothing/suit/poncho/ponchoshame
	name = "poncho of shame"
	cases = list("пончо позора", "пончо позора", "пончо позора", "пончо позора", "пончо позора", "пончо позора")
	gender = NEUTER
	desc = "Обречённые нести бремя постыдного притворства мексиканцем, вы и ваше пончо стали неразлучны. Буквально."
	icon_state = "ponchoshame"
	item_state = "ponchoshame"

/obj/item/clothing/suit/pluvia_morality
	name = "Path of Morality"
	cases = list("облачение «Путь Морали»", "облачения «Путь Морали»", "облачению «Путь Морали»", "облачение «Путь Морали»", "облачением «Путь Морали»", "облачении «Путь Морали»")
	gender = NEUTER
	icon_state = "pluvia_morality"
	item_state = "pluvia_morality"
	flags = ONESIZEFITSALL

/obj/item/clothing/suit/pluvia_trick
	name = "Path of Trick"
	cases = list("облачение «Путь Хитрости»", "облачения «Путь Хитрости»", "облачению «Путь Хитрости»", "облачение «Путь Хитрости»", "облачением «Путь Хитрости»", "облачении «Путь Хитрости»")
	gender = NEUTER
	icon_state = "pluvia_trick"
	item_state = "pluvia_trick"
	flags = ONESIZEFITSALL

/obj/item/clothing/suit/pluvia_balance
	name = "Path of Balance"
	cases = list("облачение «Путь Баланса»", "облачения «Путь Баланса»", "облачению «Путь Баланса»", "облачение «Путь Баланса»", "облачением «Путь Баланса»", "облачении «Путь Баланса»")
	gender = NEUTER
	icon_state = "pluvia_balance"
	item_state = "pluvia_balance"
	flags = ONESIZEFITSALL

//Mafia
/obj/item/clothing/suit/browntrenchcoat
	name = "brown trench coat"
	cases = list("коричневый плащ", "коричневого плаща", "коричневому плащу", "коричневый плащ", "коричневым плащом", "коричневом плаще")
	gender = MALE
	desc = "Выделяет вас из толпы — полная противоположность тому, зачем его обычно носят. Хорошая попытка затеряться."
	icon_state = "trenchcoat_brown"
	item_state = "trenchcoat_brown"

/obj/item/clothing/suit/blacktrenchcoat
	name = "black trench coat"
	cases = list("чёрный плащ", "чёрного плаща", "чёрному плащу", "чёрный плащ", "чёрным плащом", "чёрном плаще")
	gender = MALE
	desc = "Этот оттенок чёрного придаёт вам чуточку более зловещий вид. В самый раз для мафиози."
	icon_state = "trenchcoat_black"
	item_state = "trenchcoat_black"

/obj/item/clothing/suit/necromancer_hoodie
	name = "necromancer hoodie"
	cases = list("балахон некроманта", "балахона некроманта", "балахону некроманта", "балахон некроманта", "балахоном некроманта", "балахоне некроманта")
	gender = MALE
	desc = "Этот балахон всем своим видом велит вам «молчать»!"
	icon_state = "necromancer"
	item_state = "necromancer"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS

/obj/item/clothing/suit/chaplain_hoodie/brown
	name = "brown robe"
	cases = list("коричневая ряса", "коричневой рясы", "коричневой рясе", "коричневую рясу", "коричневой рясой", "коричневой рясе")
	gender = FEMALE
	icon_state = "brown_robe"
	item_state = "brown_robe"

/obj/item/clothing/suit/chaplain_hoodie/green
	name = "green robe"
	cases = list("зелёная ряса", "зелёной рясы", "зелёной рясе", "зелёную рясу", "зелёной рясой", "зелёной рясе")
	gender = FEMALE
	icon_state = "green_robe"
	item_state = "green_robe"

/obj/item/clothing/suit/chaplain_hoodie/black
	name = "black robe"
	cases = list("чёрная ряса", "чёрной рясы", "чёрной рясе", "чёрную рясу", "чёрной рясой", "чёрной рясе")
	gender = FEMALE
	icon_state = "black_robe"

/obj/item/clothing/suit/armor/vest/cuirass
	name = "cuirass"
	cases = list("кираса", "кирасы", "кирасе", "кирасу", "кирасой", "кирасе")
	gender = FEMALE
	desc = "Металлический доспех, защищающий туловище."
	icon_state = "cuirass"
	item_state = "cuirass"
	blood_overlay_type = "armor"
	armor = list(melee = 50, bullet = 30, laser = 10, energy = 10, bomb = 25, bio = 0, rad = 0)

/obj/item/clothing/suit/goodman_jacket
	name = "brown jacket"
	cases = list("коричневый пиджак", "коричневого пиджака", "коричневому пиджаку", "коричневый пиджак", "коричневым пиджаком", "коричневом пиджаке")
	gender = MALE
	desc = "Хороший пиджак для хороших людей."
	icon_state = "gmjacket"

/obj/item/clothing/suit/goodman_jacket/verb/toggle()
	set name = "Toggle Jacket Buttons"
	set category = "Object"
	set src in usr

	if(usr.incapacitated())
		return 0

	if(src.icon_state == "gmjacket_open")
		src.icon_state = "gmjacket"
		src.item_state = "gmjacket"
		to_chat(usr, "You button up the suit jacket.")
	else if(src.icon_state == "gmjacket")
		src.icon_state = "gmjacket_open"
		src.item_state = "gmjacket_open"
		to_chat(usr, "You unbutton the suit jacket.")
	else
		to_chat(usr, "You button-up some imaginary buttons on your [src].")
		return
	update_inv_mob()

/obj/item/clothing/suit/hooded/carp_costume
	name = "carp costume"
	cases = list("костюм карпа", "костюма карпа", "костюму карпа", "костюм карпа", "костюмом карпа", "костюме карпа")
	gender = MALE
	desc = "Костюм из «синтетической» чешуи карпа, пахнет соответствующе."
	icon_state = "carp_casual"
	item_state = "labcoat"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS
	cold_protection = UPPER_TORSO|LOWER_TORSO|ARMS //Space carp like space, so you should too
	allowed = list(/obj/item/weapon/tank/emergency_oxygen)
	hoodtype = /obj/item/clothing/head/hooded/carp_hood

/obj/item/clothing/suit/hooded/ian_costume	//It's Ian, rub his bell- oh god what happened to his inside parts?
	name = "corgi costume"
	cases = list("костюм корги", "костюма корги", "костюму корги", "костюм корги", "костюмом корги", "костюме корги")
	gender = MALE
	desc = "Костюм человекоподобного корги. Поглаживания по животику не гарантируются."
	icon_state = "ian"
	item_state = "labcoat"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS
	allowed = list()
	hoodtype = /obj/item/clothing/head/hooded/ian_hood

/obj/item/clothing/suit/hooded/angel_suit
	name = "Angel Suit"
	cases = list("костюм ангела", "костюма ангела", "костюму ангела", "костюм ангела", "костюмом ангела", "костюме ангела")
	gender = MALE
	desc = "Костюм ангела, излучающий ауру света."
	icon_state = "angela_suit"
	hoodtype = /obj/item/clothing/head/angel_nimb

/obj/item/clothing/suit/student_jacket
	name = "Student Jacket"
	cases = list("студенческая куртка", "студенческой куртки", "студенческой куртке", "студенческую куртку", "студенческой курткой", "студенческой куртке")
	gender = FEMALE
	desc = "Студенческая куртка из восьмидесятых."
	icon_state = "student_jacket"
	item_action_types = list(/datum/action/item_action/hands_free/to_fasten)
	var/fastened = TRUE
/datum/action/item_action/hands_free/to_fasten
	name = "To Fasten"

/datum/action/item_action/hands_free/to_fasten/Activate()
	var/obj/item/clothing/suit/student_jacket/S = target
	if(S.fastened)
		S.icon_state = "student_jacket_open"
	else
		S.icon_state = "student_jacket"
	S.update_inv_mob()
	S.fastened = !S.fastened

/obj/item/clothing/suit/atlas_jacket
	name = "atlas jacket"
	cases = list("атласная куртка", "атласной куртки", "атласной куртке", "атласную куртку", "атласной курткой", "атласной куртке")
	gender = FEMALE
	desc = "Стильная белая атласная куртка с вышитым скорпионом на спине."
	icon_state = "atlas_jacket"

/obj/item/clothing/suit/shawl
	name = "shawl"
	cases = list("шаль", "шали", "шали", "шаль", "шалью", "шали")
	gender = FEMALE
	desc = "Розовая индийская женская шаль."
	icon_state = "shawl"

/obj/item/clothing/suit/sukeban_coat
	name = "sukeban coat"
	cases = list("пальто сукэбан", "пальто сукэбан", "пальто сукэбан", "пальто сукэбан", "пальто сукэбан", "пальто сукэбан")
	gender = NEUTER
	desc = "Просто уличное японское пальто."
	icon_state = "sukeban_coat"

/obj/item/clothing/suit/plaid
	name = "plaid"
	cases = list("плед", "пледа", "пледу", "плед", "пледом", "пледе")
	gender = MALE
	desc = "Тёплый домашний плед."
	icon_state = "plaid"

/obj/item/clothing/suit/tuxedo
	name = "tuxedo"
	cases = list("смокинг", "смокинга", "смокингу", "смокинг", "смокингом", "смокинге")
	gender = MALE
	desc = "Полуофициальный вечерний костюм, отличающийся атласной или репсовой отделкой лацканов."
	icon_state = "tuxedo"

/obj/item/clothing/suit/syndieshirt
	name = "red shirt"
	cases = list("красная футболка", "красной футболки", "красной футболке", "красную футболку", "красной футболкой", "красной футболке")
	gender = FEMALE
	desc = "Новенькая, невероятно удобная футболка с логотипом Синдиката."
	icon_state = "syndieshirt"
	item_state = "syndieshirt"
	body_parts_covered = UPPER_TORSO|ARMS

/obj/item/clothing/suit/jacket/letterman
	name = "letterman jacket"
	cases = list("университетская куртка", "университетской куртки", "университетской куртке", "университетскую куртку", "университетской курткой", "университетской куртке")
	gender = FEMALE
	desc = "Классическая коричневая университетская куртка. Выглядит жаркой и тяжёлой."
	icon_state = "letterman"

/obj/item/clothing/suit/jacket/letterman_red
	name = "red letterman jacket"
	cases = list("красная университетская куртка", "красной университетской куртки", "красной университетской куртке", "красную университетскую куртку", "красной университетской курткой", "красной университетской куртке")
	gender = FEMALE
	desc = "Университетская куртка яркого красного цвета. Круто."
	icon_state = "letterman_red"

/obj/item/clothing/suit/jacket/letterman_syndie
	name = "blood-red letterman jacket"
	cases = list("кроваво-красная университетская куртка", "кроваво-красной университетской куртки", "кроваво-красной университетской куртке", "кроваво-красную университетскую куртку", "кроваво-красной университетской курткой", "кроваво-красной университетской куртке")
	gender = FEMALE
	desc = "Странно, на спине у этой куртки красуется большая буква «S»..."
	icon_state = "letterman_s"

/obj/item/clothing/suit/jacket/letterman_nanotrasen
	name = "blue letterman jacket"
	cases = list("синяя университетская куртка", "синей университетской куртки", "синей университетской куртке", "синюю университетскую куртку", "синей университетской курткой", "синей университетской куртке")
	gender = FEMALE
	desc = "Синяя университетская куртка с гордой буквой «N» НаноТрейзен на спине. Бирка гласит, что сшита в Космическом Китае."
	icon_state = "letterman_n"

/obj/item/clothing/suit/kung
	name = "Kung jacket"
	cases = list("куртка «Кунг»", "куртки «Кунг»", "куртке «Кунг»", "куртку «Кунг»", "курткой «Кунг»", "куртке «Кунг»")
	gender = FEMALE
	desc = "Кожаная куртка со старым жетоном службы безопасности."
	icon_state = "kung_jacket"
	item_state = "kung_jacket"
	w_class = SIZE_SMALL

/obj/item/clothing/suit/storage/comissar
	name = "comissar's coat"
	cases = list("шинель комиссара", "шинели комиссара", "шинели комиссара", "шинель комиссара", "шинелью комиссара", "шинели комиссара")
	gender = FEMALE
	desc = "Красный и чёрный никогда не выйдут из моды."
	icon_state = "comissar"
	item_state = "comissar"
	blood_overlay_type = "coat"
	allowed = list(/obj/item/weapon/tank/emergency_oxygen, /obj/item/device/flashlight,/obj/item/weapon/gun/energy,/obj/item/weapon/gun/projectile,/obj/item/ammo_box/magazine,/obj/item/ammo_casing,/obj/item/weapon/melee/baton,/obj/item/weapon/handcuffs)
	body_parts_covered = UPPER_TORSO|ARMS
	armor = list(melee = 50, bullet = 40, laser = 40, energy = 30, bomb = 0, bio = 0, rad = 0)
