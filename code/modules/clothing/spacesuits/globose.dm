/***********-White-***********/
/obj/item/clothing/suit/space/globose
	icon_state = "glob_white"

/obj/item/clothing/head/helmet/space/globose
	icon_state = "glob_white"

/***********-Science-***********/
/obj/item/clothing/suit/space/globose/science
	name = "science space suit"
	cases = list("научный скафандр", "научного скафандра", "научному скафандру", "научный скафандр", "научным скафандром", "научном скафандре")
	gender = MALE
	desc = "Устойчивый к давлению скафандр, частично изолирующий от экзотических инопланетных энергий."
	icon_state = "glob_science"
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 100, rad = 100)
	allowed = list(/obj/item/device/flashlight,/obj/item/weapon/tank,/obj/item/device/suit_cooling_unit)
	unacidable = TRUE

/obj/item/clothing/head/helmet/space/globose/science
	name = "science space helmet"
	cases = list("научный космический шлем", "научного космического шлема", "научному космическому шлему", "научный космический шлем", "научным космическим шлемом", "научном космическом шлеме")
	gender = MALE
	desc = "Устойчивый к давлению космический шлем, частично изолирующий от экзотических инопланетных энергий."
	icon_state = "glob_science"
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 100, rad = 100)
	unacidable = TRUE

/***********-Black-***********/
/obj/item/clothing/suit/space/globose/black
	name = "black space suit"
	cases = list("чёрный скафандр", "чёрного скафандра", "чёрному скафандру", "чёрный скафандр", "чёрным скафандром", "чёрном скафандре")
	gender = MALE
	desc = "На бирке написано: «Точно не собственность враждебной корпорации, честно»."
	icon_state = "glob_black"
	breach_threshold = 22
	slowdown = 0.5
	armor = list(melee = 60, bullet = 35, laser = 30,energy = 15, bomb = 30, bio = 30, rad = 30)
	allowed = list(/obj/item/weapon/gun,/obj/item/ammo_box/magazine,/obj/item/ammo_casing,/obj/item/weapon/melee/baton,/obj/item/weapon/melee/energy/sword,/obj/item/weapon/handcuffs,/obj/item/weapon/tank)

/obj/item/clothing/suit/space/globose/black/pirate
	name = "pirate space suit"
	cases = list("пиратский скафандр", "пиратского скафандра", "пиратскому скафандру", "пиратский скафандр", "пиратским скафандром", "пиратском скафандре")
	gender = MALE
	breach_threshold = 25
	armor = list(melee = 60, bullet = 35, laser = 60,energy = 60, bomb = 30, bio = 30, rad = 30)

/obj/item/clothing/head/helmet/space/globose/black
	name = "black space helmet"
	cases = list("чёрный космический шлем", "чёрного космического шлема", "чёрному космическому шлему", "чёрный космический шлем", "чёрным космическим шлемом", "чёрном космическом шлеме")
	gender = MALE
	desc = "На бирке написано: «Точно не собственность враждебной корпорации, честно»."
	icon_state = "glob_black"
	armor = list(melee = 60, bullet = 35, laser = 30,energy = 15, bomb = 30, bio = 30, rad = 30)

/obj/item/clothing/head/helmet/space/globose/black/pirate
	name = "black pirate space helmet"
	cases = list("чёрный пиратский шлем", "чёрного пиратского шлема", "чёрному пиратскому шлему", "чёрный пиратский шлем", "чёрным пиратским шлемом", "чёрном пиратском шлеме")
	gender = MALE
	desc = "Пиратский шлем, вселяющий ужас в сердца людей."
	icon_state = "glob_pirate"
	armor = list(melee = 60, bullet = 35, laser = 60,energy = 60, bomb = 30, bio = 30, rad = 30)

/obj/item/clothing/head/helmet/space/globose/black/pirate/leader
	name = "pirate captain space helmet"
	cases = list("шлем капитана пиратов", "шлема капитана пиратов", "шлему капитана пиратов", "шлем капитана пиратов", "шлемом капитана пиратов", "шлеме капитана пиратов")
	gender = MALE
	desc = "Космический шлем, принадлежащий печально известному пирату Красному Черепу!"
	icon_state = "glob_pirate_leader"

/***********-Mining-***********/
/obj/item/clothing/suit/space/globose/mining
	name = "mining space suit"
	cases = list("шахтёрский скафандр", "шахтёрского скафандра", "шахтёрскому скафандру", "шахтёрский скафандр", "шахтёрским скафандром", "шахтёрском скафандре")
	gender = MALE
	desc = "Шахтёрский скафандр для работы в условиях низкого давления. Усилен бронепластинами."
	icon_state = "glob_mining"
	breach_threshold = 18
	slowdown = 1
	armor = list(melee = 50, bullet = 5, laser = 10,energy = 5, bomb = 55, bio = 100, rad = 20)
	allowed = list(/obj/item/device/flashlight,/obj/item/weapon/tank,/obj/item/device/suit_cooling_unit,/obj/item/weapon/storage/bag/ore,/obj/item/weapon/storage/bag/holding)

/obj/item/clothing/head/helmet/space/globose/mining
	name = "mining space helmet"
	cases = list("шахтёрский космический шлем", "шахтёрского космического шлема", "шахтёрскому космическому шлему", "шахтёрский космический шлем", "шахтёрским космическим шлемом", "шахтёрском космическом шлеме")
	gender = MALE
	desc = "Шахтёрский космический шлем для работы в условиях низкого давления. Усилен бронепластинами."
	icon_state = "glob_mining"
	armor = list(melee = 50, bullet = 5, laser = 10,energy = 5, bomb = 55, bio = 100, rad = 20)

/obj/item/clothing/suit/space/globose/recycler
	name = "recycler space suit"
	cases = list("скафандр мусорщика", "скафандра мусорщика", "скафандру мусорщика", "скафандр мусорщика", "скафандром мусорщика", "скафандре мусорщика")
	gender = MALE
	desc = "Скафандр мусорщика для работы в условиях низкого давления."
	icon_state = "recycler_space"
	armor = list(melee = 40, bullet = 5, laser = 10,energy = 5, bomb = 55, bio = 100, rad = 40)
	allowed = list(/obj/item/device/flashlight,/obj/item/weapon/tank,/obj/item/device/suit_cooling_unit,/obj/item/weapon/storage/bag/trash/miners,/obj/item/weapon/shovel)

/obj/item/clothing/head/helmet/space/globose/recycler
	name = "recycler space helmet"
	cases = list("космический шлем мусорщика", "космического шлема мусорщика", "космическому шлему мусорщика", "космический шлем мусорщика", "космическим шлемом мусорщика", "космическом шлеме мусорщика")
	gender = MALE
	desc = "Космический шлем мусорщика для работы в условиях низкого давления. Усилен бронепластинами."
	icon_state = "glob_recycler"
	armor = list(melee = 40, bullet = 5, laser = 10,energy = 5, bomb = 55, bio = 100, rad = 20)
