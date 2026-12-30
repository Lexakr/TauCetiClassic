/*
 * Contains:
 *		Security
 *		Detective
 *		Head of Security
 */

/*
 * Security
 */
/obj/item/clothing/under/rank/warden
	desc = "Сшит из чуть более прочного материала, чем стандартные комбинезоны, для лучшей защиты. На плечах нашивка «Смотритель»."
	name = "warden's jumpsuit"
	cases = list("комбинезон смотрителя", "комбинезона смотрителя", "комбинезону смотрителя", "комбинезон смотрителя", "комбинезоном смотрителя", "комбинезоне смотрителя")
	gender = MALE
	icon_state = "warden"
	item_state = "warden"
	armor = list(melee = 10, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 0, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK
	siemens_coefficient = 0.9

/obj/item/clothing/under/rank/security
	name = "security officer's jumpsuit"
	cases = list("комбинезон офицера службы безопасности", "комбинезона офицера службы безопасности", "комбинезону офицера службы безопасности", "комбинезон офицера службы безопасности", "комбинезоном офицера службы безопасности", "комбинезоне офицера службы безопасности")
	gender = MALE
	desc = "Сшит из чуть более прочного материала, чем стандартные комбинезоны, для надёжной защиты."
	icon_state = "security"
	item_state = "secred"
	armor = list(melee = 10, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 0, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK
	siemens_coefficient = 0.9

/obj/item/clothing/under/rank/security/skirt
	name = "security officer's jumpskirt"
	cases = list("юбка-комбинезон офицера службы безопасности", "юбки-комбинезона офицера службы безопасности", "юбке-комбинезону офицера службы безопасности", "юбку-комбинезон офицера службы безопасности", "юбкой-комбинезоном офицера службы безопасности", "юбке-комбинезоне офицера службы безопасности")
	gender = FEMALE
	icon_state = "skirt_security"
	item_state = "secskirtred"
	flags = NONE // there is no sprite for this in uniform_fat.dmi yet

/obj/item/clothing/under/tactical
	name = "tactical jumpsuit"
	cases = list("тактический комбинезон", "тактического комбинезона", "тактическому комбинезону", "тактический комбинезон", "тактическим комбинезоном", "тактическом комбинезоне")
	gender = MALE
	desc = "Сшит из чуть более прочного материала, чем стандартные комбинезоны, для надёжной защиты."
	icon_state = "swatunder"
	item_state = "swatunder"
	armor = list(melee = 10, bullet = 5, laser = 5,energy = 0, bomb = 0, bio = 0, rad = 0)
	siemens_coefficient = 0.9

/obj/item/clothing/under/tactical/marinad
	name = "marine jumpsuit"
	cases = list("комбинезон морпеха", "комбинезона морпеха", "комбинезону морпеха", "комбинезон морпеха", "комбинезоном морпеха", "комбинезоне морпеха")
	gender = MALE
	desc = "Берцы и полевая форма."
	icon_state = "marinad"
	item_state = "marinad"
	armor = list(melee = 10, bullet = 5, laser = 5,energy = 0, bomb = 0, bio = 0, rad = 0)
	siemens_coefficient = 0.9

/obj/item/clothing/under/tactical/skrell
	name = "raskinta uniform"
	cases = list("униформа раскинта", "униформы раскинта", "униформе раскинта", "униформу раскинта", "униформой раскинта", "униформе раскинта")
	gender = FEMALE
	desc = "Традиционная сине-чёрная форма скрелльской касты воинов. Облегающая, прочная и слегка влажная."
	icon_state = "raskinta"
	item_state = "raskinta"
/*
 * Detective
 */
/obj/item/clothing/under/det
	name = "white hard-worn suit with brown pants"
	cases = list("потёртый белый костюм с коричневыми брюками", "потёртого белого костюма с коричневыми брюками", "потёртому белому костюму с коричневыми брюками", "потёртый белый костюм с коричневыми брюками", "потёртым белым костюмом с коричневыми брюками", "потёртом белом костюме с коричневыми брюками")
	gender = MALE
	desc = "Тот, кто это носит, явно настроен серьёзно."
	icon_state = "detective"
	item_state = "detective"
	armor = list(melee = 10, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 0, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK
	siemens_coefficient = 0.9

/obj/item/clothing/under/det/max_payne
	name = "white hard-worn suit with blue jeans"
	cases = list("потёртый белый костюм с синими джинсами", "потёртого белого костюма с синими джинсами", "потёртому белому костюму с синими джинсами", "потёртый белый костюм с синими джинсами", "потёртым белым костюмом с синими джинсами", "потёртом белом костюме с синими джинсами")
	gender = MALE
	desc = "Стильный костюм для тех, кто жаждет мести."
	icon_state = "max"
	item_state = "max"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/det/black
	name = "black hard-worn suit"
	cases = list("потёртый чёрный костюм", "потёртого чёрного костюма", "потёртому чёрному костюму", "потёртый чёрный костюм", "потёртым чёрным костюмом", "потёртом чёрном костюме")
	gender = MALE
	icon_state = "detective2"
	item_state = "detective2"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/det/slob
	name = "white hard-worn suit with grey pants"
	cases = list("потёртый белый костюм с серыми брюками", "потёртого белого костюма с серыми брюками", "потёртому белому костюму с серыми брюками", "потёртый белый костюм с серыми брюками", "потёртым белым костюмом с серыми брюками", "потёртом белом костюме с серыми брюками")
	gender = MALE
	icon_state = "polsuit"
	item_state = "polsuit"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/det/slob/verb/rollup()
	set name = "Roll suit sleeves"
	set category = "Object"
	set src in usr

	if(usr.incapacitated())
		return

	item_state = item_state == "polsuit" ? "polsuit_rolled" : "polsuit"
	update_inv_mob()

//Forensics
/obj/item/clothing/under/rank/forensic_technician
	desc = "Очень деловой костюм, подходящий для тех, кто занимается вскрытиями и осмотром мест преступлений."
	name = "forensics suit"
	cases = list("костюм криминалиста", "костюма криминалиста", "костюму криминалиста", "костюм криминалиста", "костюмом криминалиста", "костюме криминалиста")
	gender = MALE
	icon_state = "forensicsred"
	item_state = "forensicsred"
	armor = list(melee = 10, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 0, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK
	siemens_coefficient = 0.9

/obj/item/clothing/under/rank/forensic_technician/black
	icon_state = "forensicsblack"
	item_state = "forensicsblack"
	armor = list(melee = 10, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 0, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK
	siemens_coefficient = 0.9

/*
 * Head of Security
 */
/obj/item/clothing/under/rank/head_of_security
	desc = "Комбинезон тех немногих, кто проявил достаточно упорства, чтобы занять должность «Глава Службы Безопасности». Усилен дополнительной бронёй."
	name = "head of security's jumpsuit"
	cases = list("комбинезон главы службы безопасности", "комбинезона главы службы безопасности", "комбинезону главы службы безопасности", "комбинезон главы службы безопасности", "комбинезоном главы службы безопасности", "комбинезоне главы службы безопасности")
	gender = MALE
	icon_state = "hos"
	item_state = "hosred"
	armor = list(melee = 10, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 0, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK
	siemens_coefficient = 0.8

/obj/item/clothing/under/rank/head_of_security/turtleneck
	name = "head of security's turtleneck"
	cases = list("водолазка главы службы безопасности", "водолазки главы службы безопасности", "водолазке главы службы безопасности", "водолазку главы службы безопасности", "водолазкой главы службы безопасности", "водолазке главы службы безопасности")
	gender = FEMALE
	icon_state = "hos_turtleneck"
	item_state = "hos_turtleneck"
	flags = NONE // there is no sprite for this in uniform_fat.dmi yet

//Jensen cosplay gear
/obj/item/clothing/under/rank/head_of_security/jensen
	desc = "Вы никогда не просили ничего настолько стильного."
	name = "head of security's jumpsuit"
	cases = list("комбинезон главы службы безопасности", "комбинезона главы службы безопасности", "комбинезону главы службы безопасности", "комбинезон главы службы безопасности", "комбинезоном главы службы безопасности", "комбинезоне главы службы безопасности")
	gender = MALE
	icon_state = "jensen"
	item_state = "jensen"
	siemens_coefficient = 0.6

/obj/item/clothing/suit/armor/hos/jensen
	name = "armored trenchcoat"
	cases = list("армированный плащ", "армированного плаща", "армированному плащу", "армированный плащ", "армированным плащом", "армированном плаще")
	gender = MALE
	desc = "Плащ, усиленный особым сплавом ради защиты и стиля."
	icon_state = "jensencoat"
	item_state = "jensencoat"
	flags_inv = 0
	siemens_coefficient = 0.6
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS

/*
 * Space Police
 */
/obj/item/clothing/under/rank/security/beatcop
	name = "NanoTrasen uniform"
	cases = list("униформа НаноТрейзен", "униформы НаноТрейзен", "униформе НаноТрейзен", "униформу НаноТрейзен", "униформой НаноТрейзен", "униформе НаноТрейзен")
	gender = FEMALE
	desc = "Униформа НаноТрейзен, которую часто можно встретить в очередях у пончиковых."
	icon_state = "spacepolice_families"
	item_state = "spacepolice_families"

/obj/item/clothing/under/rank/clownpolice
	name = "police uniform"
	cases = list("полицейская униформа", "полицейской униформы", "полицейской униформе", "полицейскую униформу", "полицейской униформой", "полицейской униформе")
	gender = FEMALE
	desc = "Полицейская униформа, которую часто можно встретить в очередях у пончиковых."
	icon_state = "spacepolice_families"
	item_state = "spacepolice_families"

/obj/item/clothing/under/rank/blueshield
	name = "blueshield uniform"
	cases = list("униформа офицера Blueshield", "униформы офицера Blueshield", "униформе офицера Blueshield", "униформу офицера Blueshield", "униформой офицера Blueshield", "униформе офицера Blueshield")
	gender = FEMALE
	desc = "Сшита из чуть более прочного материала для надёжной защиты."
	icon_state = "blueshield"
	item_state = "blueshield"
	armor = list(melee = 10, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 0, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK
	siemens_coefficient = 0.9
