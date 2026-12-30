/obj/item/clothing/suit/storage/labcoat
	name = "labcoat"
	cases = list("лабораторный халат", "лабораторного халата", "лабораторному халату", "лабораторный халат", "лабораторным халатом", "лабораторном халате")
	gender = MALE
	desc = "Халат, защищающий от небольших пролитий химикатов."
	icon_state = "labcoat"
	item_state = "labcoat"
	blood_overlay_type = "coat"
	var/can_button_up = 1
	var/is_button_up = 1
	flags = ONESIZEFITSALL|HEAR_TALK
	body_parts_covered = UPPER_TORSO|ARMS
	allowed = list(/obj/item/device/analyzer,/obj/item/stack/medical,/obj/item/weapon/dnainjector,/obj/item/weapon/reagent_containers/dropper,/obj/item/weapon/reagent_containers/syringe,/obj/item/weapon/reagent_containers/hypospray,/obj/item/device/healthanalyzer,/obj/item/device/flashlight/pen,/obj/item/weapon/reagent_containers/glass/bottle,/obj/item/weapon/reagent_containers/glass/beaker,/obj/item/weapon/reagent_containers/pill,/obj/item/weapon/storage/pill_bottle,/obj/item/weapon/paper,/obj/item/weapon/gun/energy/pyrometer,/obj/item/device/science_tool)
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 50, rad = 0)
	var/base_icon_state = null // used for fluff labcoats

/obj/item/clothing/suit/storage/labcoat/verb/toggle()
	set name = "Toggle Labcoat Buttons"
	set category = "Object"
	set src in usr

	if(usr.incapacitated())
		return 0
	if(!can_button_up)
		to_chat(usr, "You attempt to button-up the velcro on your [src], before promptly realising how silly you are.")
		return 0

	if(!src.is_button_up)
		if(base_icon_state)
			icon_state = base_icon_state
		else
			icon_state = initial(icon_state)
		to_chat(usr, "You button up your labcoat.")
		src.is_button_up = 1
	else
		src.icon_state += "_open"
		to_chat(usr, "You unbutton your labcoat.")
		src.is_button_up = 0
	update_inv_mob() //so our overlays update

/obj/item/clothing/suit/storage/labcoat/red
	name = "red labcoat"
	cases = list("красный лабораторный халат", "красного лабораторного халата", "красному лабораторному халату", "красный лабораторный халат", "красным лабораторным халатом", "красном лабораторном халате")
	gender = MALE
	desc = "Халат, защищающий от небольших пролитий химикатов. Этот — красный."
	icon_state = "red_labcoat"
	item_state = "red_labcoat"

/obj/item/clothing/suit/storage/labcoat/blue
	name = "blue labcoat"
	cases = list("синий лабораторный халат", "синего лабораторного халата", "синему лабораторному халату", "синий лабораторный халат", "синим лабораторным халатом", "синем лабораторном халате")
	gender = MALE
	desc = "Халат, защищающий от небольших пролитий химикатов. Этот — синий."
	icon_state = "blue_labcoat"
	item_state = "blue_labcoat"

/obj/item/clothing/suit/storage/labcoat/purple
	name = "purple labcoat"
	cases = list("фиолетовый лабораторный халат", "фиолетового лабораторного халата", "фиолетовому лабораторному халату", "фиолетовый лабораторный халат", "фиолетовым лабораторным халатом", "фиолетовом лабораторном халате")
	gender = MALE
	desc = "Халат, защищающий от небольших пролитий химикатов. Этот — фиолетовый."
	icon_state = "purple_labcoat"
	item_state = "purple_labcoat"

/obj/item/clothing/suit/storage/labcoat/orange
	name = "orange labcoat"
	cases = list("оранжевый лабораторный халат", "оранжевого лабораторного халата", "оранжевому лабораторному халату", "оранжевый лабораторный халат", "оранжевым лабораторным халатом", "оранжевом лабораторном халате")
	gender = MALE
	desc = "Халат, защищающий от небольших пролитий химикатов. Этот — оранжевый."
	icon_state = "orange_labcoat"
	item_state = "orange_labcoat"

/obj/item/clothing/suit/storage/labcoat/green
	name = "green labcoat"
	cases = list("зелёный лабораторный халат", "зелёного лабораторного халата", "зелёному лабораторному халату", "зелёный лабораторный халат", "зелёным лабораторным халатом", "зелёном лабораторном халате")
	gender = MALE
	desc = "Халат, защищающий от небольших пролитий химикатов. Этот — зелёный."
	icon_state = "green_labcoat"
	item_state = "green_labcoat"

/obj/item/clothing/suit/storage/labcoat/cmo
	name = "chief medical officer's labcoat"
	cases = list("халат главного врача", "халата главного врача", "халату главного врача", "халат главного врача", "халатом главного врача", "халате главного врача")
	gender = MALE
	desc = "Более синий, чем стандартная модель."
	icon_state = "labcoat_cmo"
	item_state = "labcoat_cmo"
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 70, rad = 10)

/obj/item/clothing/suit/storage/labcoat/mad
	name = "The Mad's labcoat"
	cases = list("халат безумного учёного", "халата безумного учёного", "халату безумного учёного", "халат безумного учёного", "халатом безумного учёного", "халате безумного учёного")
	gender = MALE
	desc = "В нём вы выглядите способным оглушить кого-нибудь по макушке и запустить в космос."
	icon_state = "labgreen"
	item_state = "labgreen"

/obj/item/clothing/suit/storage/labcoat/genetics
	name = "geneticist labcoat"
	cases = list("лабораторный халат генетика", "лабораторного халата генетика", "лабораторному халату генетика", "лабораторный халат генетика", "лабораторным халатом генетика", "лабораторном халате генетика")
	gender = MALE
	desc = "Халат, защищающий от небольших пролитий химикатов. С синей полосой на плече."
	icon_state = "labcoat_gen"

/obj/item/clothing/suit/storage/labcoat/chemist
	name = "chemist labcoat"
	cases = list("лабораторный халат химика", "лабораторного халата химика", "лабораторному халату химика", "лабораторный халат химика", "лабораторным халатом химика", "лабораторном халате химика")
	gender = MALE
	desc = "Халат, защищающий от небольших пролитий химикатов. С оранжевой полосой на плече."
	icon_state = "labcoat_chem"

/obj/item/clothing/suit/storage/labcoat/virologist
	name = "virologist labcoat"
	cases = list("лабораторный халат вирусолога", "лабораторного халата вирусолога", "лабораторному халату вирусолога", "лабораторный халат вирусолога", "лабораторным халатом вирусолога", "лабораторном халате вирусолога")
	gender = MALE
	desc = "Халат, защищающий от небольших пролитий химикатов. Чуть лучше защищает от биоугроз, чем стандартная модель. С зелёной полосой на плече."
	icon_state = "labcoat_vir"
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 60, rad = 0)

/obj/item/clothing/suit/storage/labcoat/science
	name = "scientist labcoat"
	cases = list("лабораторный халат учёного", "лабораторного халата учёного", "лабораторному халату учёного", "лабораторный халат учёного", "лабораторным халатом учёного", "лабораторном халате учёного")
	gender = MALE
	desc = "Халат, защищающий от небольших пролитий химикатов. С фиолетовой полосой на плече."
	icon_state = "labcoat_tox"

/obj/item/clothing/suit/storage/labcoat/rd
	name = "research director's labcoat"
	cases = list("халат научного руководителя", "халата научного руководителя", "халату научного руководителя", "халат научного руководителя", "халатом научного руководителя", "халате научного руководителя")
	gender = MALE
	desc = "Пахнет странной наукой."
	icon_state = "labcoat_rd"
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 20, bio = 50, rad = 50)
