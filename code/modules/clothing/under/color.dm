// Polychromic jumpsuit - greyscale base + pattern overlay with independent colors
/obj/item/clothing/under/color/polychromic
	name = "polychromic jumpsuit"
	cases = list("полихромный комбинезон", "полихромного комбинезона", "полихромному комбинезону", "полихромный комбинезон", "полихромным комбинезоном", "полихромном комбинезоне")
	gender = MALE
	desc = "Комбинезон с настраиваемой расцветкой."
	icon = 'icons/mob/uniform_poly.dmi'
	icon_state = "world_base_standard"
	item_state = "white"
	flags = ONESIZEFITSALL|HEAR_TALK
	poly_colors = list("#ffffff", "#ffffff")
	// This cached ref is for the icon/dye/worn render paths below.
	// TODO: rework update_icon and add COMSIG_ATOM_UPDATE_ICON
	var/datum/element/polychromic/poly

/obj/item/clothing/under/color/polychromic/atom_init()
	poly_style = global.poly_styles_by_key[POLY_STYLE_STD]
	AddElement(/datum/element/polychromic)
	poly = SSdcs.GetElement(list(/datum/element/polychromic))
	. = ..()

/obj/item/clothing/under/color/polychromic/update_icon()
	..()
	poly.build_icon(src)

/obj/item/clothing/under/color/polychromic/update_world_icon()
	update_icon()

/obj/item/clothing/under/color/polychromic/get_standing_overlay(mob/living/carbon/human/H, def_icon_path, sprite_sheet_slot, layer, bloodied_icon_state = null, icon_state_appendix = null, spare_icon_path = FALSE)
	if(sprite_sheet_slot == SPRITE_SHEET_HELD || !length(poly_colors))
		return ..()
	return poly.build_worn(src, H, layer, bloodied_icon_state)

/obj/item/clothing/under/color/polychromic/wash_act(w_color)
	if(w_color && poly.try_dye(src, w_color))
		return
	return ..()

/obj/item/clothing/under/color/polychromic/rollsuit()
	set name = "Roll Down Jumpsuit"
	set category = "Object"
	set src in usr
	if(!can_rollsuit(usr))
		return
	if(!poly_style.can_roll)
		to_chat(usr, "<span class='notice'>You cannot roll down a turtleneck!</span>")
		return
	rolled_down = !rolled_down
	update_inv_mob()

/obj/item/clothing/under/color/black
	name = "black jumpsuit"
	cases = list("чёрный комбинезон", "чёрного комбинезона", "чёрному комбинезону", "чёрный комбинезон", "чёрным комбинезоном", "чёрном комбинезоне")
	gender = MALE
	icon_state = "black"
	item_state = "black"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/color/blackf
	name = "feminine black jumpsuit"
	cases = list("женский чёрный комбинезон", "женского чёрного комбинезона", "женскому чёрному комбинезону", "женский чёрный комбинезон", "женским чёрным комбинезоном", "женском чёрном комбинезоне")
	gender = MALE
	desc = "Очень элегантный комбинезон женского кроя!"
	icon_state = "black"
	item_state = "blackf"

/obj/item/clothing/under/color/blue
	name = "blue jumpsuit"
	cases = list("синий комбинезон", "синего комбинезона", "синему комбинезону", "синий комбинезон", "синим комбинезоном", "синем комбинезоне")
	gender = MALE
	icon_state = "blue"
	item_state = "blue"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/color/green
	name = "green jumpsuit"
	cases = list("зелёный комбинезон", "зелёного комбинезона", "зелёному комбинезону", "зелёный комбинезон", "зелёным комбинезоном", "зелёном комбинезоне")
	gender = MALE
	icon_state = "green"
	item_state = "green"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/color/grey
	name = "grey jumpsuit"
	cases = list("серый комбинезон", "серого комбинезона", "серому комбинезону", "серый комбинезон", "серым комбинезоном", "сером комбинезоне")
	gender = MALE
	icon_state = "grey"
	item_state = "grey"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/color/orange
	name = "orange jumpsuit"
	cases = list("оранжевый комбинезон", "оранжевого комбинезона", "оранжевому комбинезону", "оранжевый комбинезон", "оранжевым комбинезоном", "оранжевом комбинезоне")
	gender = MALE
	desc = "Стандартная тюремная роба НаноТрейзен. Датчики костюма заблокированы в режиме максимального отслеживания."
	icon_state = "orange"
	item_state = "orange"
	has_sensor = 2
	sensor_mode = SUIT_SENSOR_TRACKING
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/color/pink
	name = "pink jumpsuit"
	cases = list("розовый комбинезон", "розового комбинезона", "розовому комбинезону", "розовый комбинезон", "розовым комбинезоном", "розовом комбинезоне")
	gender = MALE
	icon_state = "pink"
	item_state = "pink"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/color/red
	name = "red jumpsuit"
	cases = list("красный комбинезон", "красного комбинезона", "красному комбинезону", "красный комбинезон", "красным комбинезоном", "красном комбинезоне")
	gender = MALE
	icon_state = "red"
	item_state = "red"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/color/white
	name = "white jumpsuit"
	cases = list("белый комбинезон", "белого комбинезона", "белому комбинезону", "белый комбинезон", "белым комбинезоном", "белом комбинезоне")
	gender = MALE
	icon_state = "white"
	item_state = "white"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/color/yellow
	name = "yellow jumpsuit"
	cases = list("жёлтый комбинезон", "жёлтого комбинезона", "жёлтому комбинезону", "жёлтый комбинезон", "жёлтым комбинезоном", "жёлтом комбинезоне")
	gender = MALE
	icon_state = "yellow"
	item_state = "yellow"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/psyche
	name = "psychedelic"
	cases = list("психоделический комбинезон", "психоделического комбинезона", "психоделическому комбинезону", "психоделический комбинезон", "психоделическим комбинезоном", "психоделическом комбинезоне")
	gender = MALE
	desc = "Улётно!"
	icon_state = "psyche"

/obj/item/clothing/under/lightblue
	name = "lightblue"
	cases = list("голубой комбинезон", "голубого комбинезона", "голубому комбинезону", "голубой комбинезон", "голубым комбинезоном", "голубом комбинезоне")
	gender = MALE
	desc = "Голубой комбинезон."
	icon_state = "lightblue"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/aqua
	name = "aqua"
	cases = list("бирюзовый комбинезон", "бирюзового комбинезона", "бирюзовому комбинезону", "бирюзовый комбинезон", "бирюзовым комбинезоном", "бирюзовом комбинезоне")
	gender = MALE
	desc = "Бирюзовый комбинезон."
	icon_state = "aqua"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/purple
	name = "purple"
	cases = list("фиолетовый комбинезон", "фиолетового комбинезона", "фиолетовому комбинезону", "фиолетовый комбинезон", "фиолетовым комбинезоном", "фиолетовом комбинезоне")
	gender = MALE
	desc = "Фиолетовый комбинезон."
	icon_state = "purple"
	item_state = "purple"

/obj/item/clothing/under/lightpurple
	name = "lightpurple"
	cases = list("сиреневый комбинезон", "сиреневого комбинезона", "сиреневому комбинезону", "сиреневый комбинезон", "сиреневым комбинезоном", "сиреневом комбинезоне")
	gender = MALE
	desc = "Сиреневый комбинезон."
	icon_state = "lightpurple"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/lightgreen
	name = "lightgreen"
	cases = list("салатовый комбинезон", "салатового комбинезона", "салатовому комбинезону", "салатовый комбинезон", "салатовым комбинезоном", "салатовом комбинезоне")
	gender = MALE
	desc = "Салатовый комбинезон."
	icon_state = "lightgreen"

/obj/item/clothing/under/lightblue
	name = "lightblue"
	cases = list("голубой комбинезон", "голубого комбинезона", "голубому комбинезону", "голубой комбинезон", "голубым комбинезоном", "голубом комбинезоне")
	gender = MALE
	desc = "Голубой комбинезон."
	icon_state = "lightblue"

/obj/item/clothing/under/lightbrown
	name = "lightbrown"
	cases = list("светло-коричневый комбинезон", "светло-коричневого комбинезона", "светло-коричневому комбинезону", "светло-коричневый комбинезон", "светло-коричневым комбинезоном", "светло-коричневом комбинезоне")
	gender = MALE
	desc = "Светло-коричневый комбинезон."
	icon_state = "lightbrown"

/obj/item/clothing/under/brown
	name = "brown"
	cases = list("коричневый комбинезон", "коричневого комбинезона", "коричневому комбинезону", "коричневый комбинезон", "коричневым комбинезоном", "коричневом комбинезоне")
	gender = MALE
	desc = "Коричневый комбинезон."
	icon_state = "brown"

/obj/item/clothing/under/yellowgreen
	name = "yellowgreen"
	cases = list("жёлто-зелёный комбинезон", "жёлто-зелёного комбинезона", "жёлто-зелёному комбинезону", "жёлто-зелёный комбинезон", "жёлто-зелёным комбинезоном", "жёлто-зелёном комбинезоне")
	gender = MALE
	desc = "Жёлто-зелёный комбинезон."
	icon_state = "yellowgreen"

/obj/item/clothing/under/darkblue
	name = "darkblue"
	cases = list("тёмно-синий комбинезон", "тёмно-синего комбинезона", "тёмно-синему комбинезону", "тёмно-синий комбинезон", "тёмно-синим комбинезоном", "тёмно-синем комбинезоне")
	gender = MALE
	desc = "Тёмно-синий комбинезон."
	icon_state = "darkblue"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/lightred
	name = "lightred"
	cases = list("светло-красный комбинезон", "светло-красного комбинезона", "светло-красному комбинезону", "светло-красный комбинезон", "светло-красным комбинезоном", "светло-красном комбинезоне")
	gender = MALE
	desc = "Светло-красный комбинезон."
	icon_state = "lightred"

/obj/item/clothing/under/darkred
	name = "darkred"
	cases = list("тёмно-красный комбинезон", "тёмно-красного комбинезона", "тёмно-красному комбинезону", "тёмно-красный комбинезон", "тёмно-красным комбинезоном", "тёмно-красном комбинезоне")
	gender = MALE
	desc = "Тёмно-красный комбинезон."
	icon_state = "darkred"
	flags = ONESIZEFITSALL|HEAR_TALK
