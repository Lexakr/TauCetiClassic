// All chameleon gear shares /datum/element/chameleon. The element wires the item into the
// shared "Chameleon" action button and handles EMP, so items only attach it with their
// root type (blocked disguises per root type live in chameleon_blocked_disguises).

//*****************
//**Cham Jumpsuit**
//*****************

/obj/item/clothing/under/chameleon
//starts off as black
	name = "black jumpsuit"
	cases = list("чёрный комбинезон", "чёрного комбинезона", "чёрному комбинезону", "чёрный комбинезон", "чёрным комбинезоном", "чёрном комбинезоне")
	gender = MALE
	icon_state = "black"
	item_state = "bl_suit"
	desc = "Обычный комбинезон. Похоже, на запястье есть маленькое колёсико."
	origin_tech = "syndicate=3"

/obj/item/clothing/under/chameleon/atom_init()
	. = ..()
	AddElement(/datum/element/chameleon, /obj/item/clothing/under)

//*****************
//**Chameleon Hat**
//*****************

/obj/item/clothing/head/chameleon
	name = "grey cap"
	cases = list("серая кепка", "серой кепки", "серой кепке", "серую кепку", "серой кепкой", "серой кепке")
	gender = FEMALE
	icon_state = "greysoft"
	item_state = "greysoft"
	item_state_world = "greysoft_world"
	desc = "Выглядит как обычная кепка, но при ближайшем рассмотрении внутри обнаруживается продвинутый голографический модуль. Похоже, внутри есть маленькое колёсико."
	origin_tech = "syndicate=3"
	body_parts_covered = 0

/obj/item/clothing/head/chameleon/atom_init()
	. = ..()
	AddElement(/datum/element/chameleon, /obj/item/clothing/head)

//******************
//**Chameleon Suit**
//******************

/obj/item/clothing/suit/chameleon
	name = "armor"
	cases = list("бронежилет", "бронежилета", "бронежилету", "бронежилет", "бронежилетом", "бронежилете")
	gender = MALE
	icon_state = "armor"
	item_state = "armor"
	desc = "Выглядит как стандартный бронежилет, только в него встроено скрытое голографическое устройство маскировки, позволяющее менять внешний вид, но не дающее никакой защиты. Похоже, внутри есть маленькое колёсико."
	origin_tech = "syndicate=3"

/obj/item/clothing/suit/chameleon/atom_init()
	. = ..()
	AddElement(/datum/element/chameleon, /obj/item/clothing/suit)

//*******************
//**Chameleon Shoes**
//*******************
/obj/item/clothing/shoes/chameleon
	name = "black shoes"
	cases = list("чёрные ботинки", "чёрных ботинок", "чёрным ботинкам", "чёрные ботинки", "чёрными ботинками", "чёрных ботинках")
	gender = PLURAL
	icon_state = "black"
	item_state = "bl_shoes"
	desc = "Удобные чёрные ботинки со встроенной технологией маскировки. Похоже, на заднике каждого ботинка есть маленькое колёсико."
	origin_tech = "syndicate=3"

/obj/item/clothing/shoes/chameleon/atom_init()
	. = ..()
	AddElement(/datum/element/chameleon, /obj/item/clothing/shoes)

//**********************
//**Chameleon Backpack**
//**********************
/obj/item/weapon/storage/backpack/chameleon
	name = "backpack"
	cases = list("рюкзак", "рюкзака", "рюкзаку", "рюкзак", "рюкзаком", "рюкзаке")
	gender = MALE
	icon_state = "backpack"
	item_state = "backpack"
	desc = "Рюкзак, оснащённый технологией маскировки. Похоже, внутри, в стороне от основного отделения, есть маленькое колёсико."
	origin_tech = "syndicate=3"

/obj/item/weapon/storage/backpack/chameleon/atom_init()
	. = ..()
	AddElement(/datum/element/chameleon, /obj/item/weapon/storage/backpack)

//********************
//**Chameleon Gloves**
//********************

/obj/item/clothing/gloves/chameleon
	name = "black gloves"
	cases = list("чёрные перчатки", "чёрных перчаток", "чёрным перчаткам", "чёрные перчатки", "чёрными перчатками", "чёрных перчатках")
	gender = PLURAL
	icon_state = "black"
	item_state = "bgloves"
	desc = "Выглядит как обычная пара перчаток, но внутри, похоже, есть маленькое колёсико."
	origin_tech = "syndicate=3"

/obj/item/clothing/gloves/chameleon/atom_init()
	. = ..()
	AddElement(/datum/element/chameleon, /obj/item/clothing/gloves)

//******************
//**Chameleon Mask**
//******************

/obj/item/clothing/mask/chameleon
	name = "gas mask"
	cases = list("противогаз", "противогаза", "противогазу", "противогаз", "противогазом", "противогазе")
	gender = MALE
	icon_state = "gas_mask_tc"
	item_state = "gas_mask_tc"
	desc = "Выглядит как обычный противогаз, но при ближайшем рассмотрении внутри обнаруживается маленькое колёсико."
	origin_tech = "syndicate=3"

/obj/item/clothing/mask/chameleon/atom_init()
	. = ..()
	AddElement(/datum/element/chameleon, /obj/item/clothing/mask)

//*********************
//**Chameleon Glasses**
//*********************

/obj/item/clothing/glasses/chameleon
	name = "optical meson scanner"
	cases = list("оптический мезонный сканер", "оптического мезонного сканера", "оптическому мезонному сканеру", "оптический мезонный сканер", "оптическим мезонным сканером", "оптическом мезонном сканере")
	gender = MALE
	icon_state = "meson"
	item_state = "glasses"
	item_state_world = "meson_w"
	desc = "Выглядит как обычный мезонный сканер, но при ближайшем рассмотрении внутри обнаруживается маленькое колёсико."
	origin_tech = "syndicate=3"

/obj/item/clothing/glasses/chameleon/atom_init()
	. = ..()
	AddElement(/datum/element/chameleon, /obj/item/clothing/glasses)

//*****************
//**Chameleon Gun**
//*****************
/obj/item/weapon/gun/projectile/chameleon
	name = "desert eagle"
	cases = list("пистолет Desert Eagle", "пистолета Desert Eagle", "пистолету Desert Eagle", "пистолет Desert Eagle", "пистолетом Desert Eagle", "пистолете Desert Eagle")
	gender = MALE
	desc = "Поддельный Desert Eagle с колёсиком сбоку для смены маскировки."
	icon_state = "deagle"
	item_state = "deagle"
	w_class = SIZE_SMALL
	origin_tech = "combat=2;materials=2;syndicate=3"
	initial_mag = /obj/item/ammo_box/magazine/chameleon

/obj/item/weapon/gun/projectile/chameleon/atom_init()
	. = ..()
	AddElement(/datum/element/chameleon, /obj/item/weapon/gun)
