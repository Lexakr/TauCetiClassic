//Regular syndicate space suit
/obj/item/clothing/head/helmet/space/syndicate
	name = "red space helmet"
	cases = list("красный космический шлем", "красного космического шлема", "красному космическому шлему", "красный космический шлем", "красным космическим шлемом", "красном космическом шлеме")
	gender = MALE
	icon_state = "syndicate-helm"
	item_state = "syndicate-helm"
	desc = "На бирке написано: «Точно не собственность враждебной корпорации, честно»."
	armor = list(melee = 60, bullet = 35, laser = 30,energy = 15, bomb = 30, bio = 30, rad = 30)
	var/brightness = 3 //light_range when on
	var/lit = FALSE
	species_restricted = list("exclude" , DIONA)
	var/image/lamp = null
	item_action_types = list(/datum/action/item_action/hands_free/toggle_helmet_light)

/datum/action/item_action/hands_free/toggle_helmet_light
	name = "Toggle Helmet Light"

/obj/item/clothing/head/helmet/space/syndicate/atom_init()
	. = ..()
	holochip = new /obj/item/holochip/nuclear(src)
	holochip.holder = src

/obj/item/clothing/suit/space/syndicate
	name = "red space suit"
	cases = list("красный скафандр", "красного скафандра", "красному скафандру", "красный скафандр", "красным скафандром", "красном скафандре")
	gender = MALE
	icon_state = "syndicate"
	item_state = "space_suit_syndicate"
	desc = "На бирке написано: «Точно не собственность враждебной корпорации, честно!»"
	w_class = SIZE_SMALL
	allowed = list(/obj/item/weapon/gun,
	               /obj/item/ammo_box/magazine,
	               /obj/item/ammo_casing,
	               /obj/item/weapon/melee/baton,
	               /obj/item/weapon/melee/energy/sword,
	               /obj/item/weapon/handcuffs,
	               /obj/item/weapon/tank/emergency_oxygen)
	slowdown = 0.5
	armor = list(melee = 60, bullet = 35, laser = 30,energy = 15, bomb = 30, bio = 30, rad = 30)
	species_restricted = list("exclude" , DIONA)

/obj/item/clothing/head/helmet/space/syndicate/update_icon(mob/user)
	. = ..()
	icon_state = "[initial(icon_state)][lit ? "-lit" : ""]"
	update_inv_mob()

/obj/item/clothing/head/helmet/space/syndicate/attack_self(mob/user)
	. = ..()
	lit = !lit
	set_light(lit ? brightness : 0)
	update_icon(user)
	update_item_actions()


//Civilian syndicate space suit
/obj/item/clothing/head/helmet/space/syndicate/civilian
	name = "civilian space helmet"
	cases = list("гражданский космический шлем", "гражданского космического шлема", "гражданскому космическому шлему", "гражданский космический шлем", "гражданским космическим шлемом", "гражданском космическом шлеме")
	gender = MALE
	desc = "Космический шлем неизвестного производителя."
	icon_state = "syndicate-helm-civ"
	item_state = "syndicate-helm-jailbreaker"
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 100, rad = 20)
	species_restricted = list("exclude" , UNATHI , TAJARAN , SKRELL , DIONA , VOX)

/obj/item/clothing/suit/space/syndicate/civilian
	name = "civilian space suit"
	cases = list("гражданский скафандр", "гражданского скафандра", "гражданскому скафандру", "гражданский скафандр", "гражданским скафандром", "гражданском скафандре")
	gender = MALE
	desc = "Космический скафандр неизвестного производителя."
	icon_state = "syndicate-civ"
	item_state = "s_suit"
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 100, rad = 20)


//Striker syndicate space suit
/obj/item/clothing/head/helmet/space/syndicate/striker
	name = "striker space helmet"
	cases = list("штурмовой космический шлем", "штурмового космического шлема", "штурмовому космическому шлему", "штурмовой космический шлем", "штурмовым космическим шлемом", "штурмовом космическом шлеме")
	gender = MALE
	desc = "Очевидно, какой-то военный космический шлем."
	icon_state = "syndicate-helm-striker"
	item_state = "syndicate-helm-striker"
	armor = list(melee = 60, bullet = 45, laser = 40,energy = 45, bomb = 50, bio = 100, rad = 30)
	brightness = 4

/obj/item/clothing/suit/space/syndicate/striker
	name = "striker space suit"
	cases = list("штурмовой скафандр", "штурмового скафандра", "штурмовому скафандру", "штурмовой скафандр", "штурмовым скафандром", "штурмовом скафандре")
	gender = MALE
	desc = "Очевидно, какой-то военный космический скафандр."
	icon_state = "syndicate-striker"
	item_state = "syndicate-striker"
	armor = list(melee = 60, bullet = 45, laser = 40,energy = 45, bomb = 50, bio = 100, rad = 30)
	breach_threshold = 12


//Jailbreaker syndicate space suit
/obj/item/clothing/head/helmet/space/syndicate/jailbreaker
	name = "jailbreaker space helmet"
	cases = list("космический шлем диверсанта", "космического шлема диверсанта", "космическому шлему диверсанта", "космический шлем диверсанта", "космическим шлемом диверсанта", "космическом шлеме диверсанта")
	gender = MALE
	desc = "При взгляде на этот шлем хочется пристегнуться и разобрать пол в переполненной комнате."
	icon_state = "syndicate-helm-jailbreaker"
	item_state = "syndicate-helm-jailbreaker"

/obj/item/clothing/suit/space/syndicate/jailbreaker
	name = "jailbreaker space suit"
	cases = list("скафандр диверсанта", "скафандра диверсанта", "скафандру диверсанта", "скафандр диверсанта", "скафандром диверсанта", "скафандре диверсанта")
	gender = MALE
	desc = "При взгляде на этот скафандр хочется пристегнуться и разобрать пол в переполненной комнате."
	icon_state = "syndicate-jailbreaker"
	item_state = "syndicate-jailbreaker"


//Infiltrator syndicate space suit
/obj/item/clothing/head/helmet/space/syndicate/infiltrator
	name = "infiltrator space helmet"
	cases = list("космический шлем инфильтратора", "космического шлема инфильтратора", "космическому шлему инфильтратора", "космический шлем инфильтратора", "космическим шлемом инфильтратора", "космическом шлеме инфильтратора")
	gender = MALE
	desc = "Космический шлем неизвестного производителя из странного композитного материала."
	icon_state = "syndicate-helm-infiltrator"
	item_state = "syndicate-helm-elite"
	item_action_types = null

/obj/item/clothing/suit/space/syndicate/infiltrator
	name = "infiltrator space suit"
	cases = list("скафандр инфильтратора", "скафандра инфильтратора", "скафандру инфильтратора", "скафандр инфильтратора", "скафандром инфильтратора", "скафандре инфильтратора")
	gender = MALE
	desc = "Космический скафандр неизвестного производителя из странного композитного материала."
	icon_state = "syndicate-infiltrator"
	item_state = "syndicate-elite"

/obj/item/clothing/head/helmet/space/syndicate/infiltrator/attack_self(mob/user)
	return


//Striketeam syndicate space suit
/obj/item/clothing/head/helmet/space/syndicate/elite
	name = "elite striker space helmet"
	cases = list("элитный штурмовой шлем", "элитного штурмового шлема", "элитному штурмовому шлему", "элитный штурмовой шлем", "элитным штурмовым шлемом", "элитном штурмовом шлеме")
	gender = MALE
	desc = "Похоже, тот, кто это носит, мнит себя воплощением смерти."
	icon_state = "syndicate-helm-elite"
	item_state = "syndicate-helm-elite"
	armor = list(melee = 75, bullet = 65, laser = 65, energy = 65, bomb = 70, bio = 100, rad = 20)
	item_action_types = null

/obj/item/clothing/head/helmet/space/syndicate/elite/atom_init()
	. = ..()
	holochip = new /obj/item/holochip/nuclear(src)
	holochip.holder = src

/obj/item/clothing/head/helmet/space/syndicate/elite/attack_self(mob/user)
	return

/obj/item/clothing/suit/space/syndicate/elite
	name = "elite striker space suit"
	cases = list("элитный штурмовой скафандр", "элитного штурмового скафандра", "элитному штурмовому скафандру", "элитный штурмовой скафандр", "элитным штурмовым скафандром", "элитном штурмовом скафандре")
	gender = MALE
	desc = "Похоже, тот, кто это носит, мнит себя воплощением смерти."
	icon_state = "syndicate-elite"
	item_state = "syndicate-elite"
	armor = list(melee = 75, bullet = 65, laser = 65, energy = 65, bomb = 70, bio = 100, rad = 20)
	breach_threshold = 32


/obj/item/clothing/head/helmet/space/syndicate/elite/commander
	name = "striker commander space helmet"
	cases = list("шлем командира штурмовиков", "шлема командира штурмовиков", "шлему командира штурмовиков", "шлем командира штурмовиков", "шлемом командира штурмовиков", "шлеме командира штурмовиков")
	gender = MALE
	desc = "Тот, кто носил это, был воплощением смерти. Изнутри всё ещё веет мрачным пафосом."
	icon_state = "syndicate-helm-commander"
	item_state = "syndicate-helm-commander"

/obj/item/clothing/suit/space/syndicate/elite/commander
	name = "striker commander space suit"
	cases = list("скафандр командира штурмовиков", "скафандра командира штурмовиков", "скафандру командира штурмовиков", "скафандр командира штурмовиков", "скафандром командира штурмовиков", "скафандре командира штурмовиков")
	gender = MALE
	desc = "Тот, кто носил это, был воплощением смерти. Изнутри всё ещё веет мрачным пафосом."
	icon_state = "syndicate-commander"
	item_state = "syndicate-commander"
