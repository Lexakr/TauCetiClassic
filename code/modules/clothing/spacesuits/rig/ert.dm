/obj/item/clothing/head/helmet/space/rig/ert
	name = "emergency response team helmet"
	cases = list("шлем ОБР", "шлема ОБР", "шлему ОБР", "шлем ОБР", "шлемом ОБР", "шлеме ОБР")
	gender = MALE
	desc = "Шлем бойцов отряда быстрого реагирования НаноТрейзен. Бронированный и пригодный для космоса."
	icon_state = "rig0-ert_commander"
	item_state = "ert_commander"
	armor = list(melee = 50, bullet = 35, laser = 30,energy = 15, bomb = 30, bio = 100, rad = 60)
	max_heat_protection_temperature = FIRE_HELMET_MAX_HEAT_PROTECTION_TEMPERATURE
	rig_variant = "ert_commander"
	var/obj/machinery/camera/camera
	can_be_modded = FALSE

/obj/item/clothing/head/helmet/space/rig/ert/atom_init()
	. = ..()
	holochip = new /obj/item/holochip/ert(src)
	holochip.holder = src

/obj/item/clothing/head/helmet/space/rig/ert/attack_self(mob/user)
	if(camera)
		..(user)
	else
		camera = new /obj/machinery/camera(src)
		camera.replace_networks(list("ERT"))
		cameranet.removeCamera(camera)
		camera.c_tag = user.name
		to_chat(user, "<span class='notice'>User scanned as [camera.c_tag]. Camera activated.</span>")

/obj/item/clothing/head/helmet/space/rig/ert/examine(mob/user)
	..()
	if(src in view(1, user))
		to_chat(user, "This helmet has a built-in camera. It's [camera ? "" : "in"]active.")

/obj/item/clothing/suit/space/rig/ert
	name = "emergency response team suit"
	cases = list("скафандр ОБР", "скафандра ОБР", "скафандру ОБР", "скафандр ОБР", "скафандром ОБР", "скафандре ОБР")
	gender = MALE
	desc = "Скафандр бойцов отряда быстрого реагирования НаноТрейзен. Бронированный, герметичный и огнеупорный."
	icon_state = "ert_commander"
	item_state = "ert_commander"
	w_class = SIZE_SMALL
	can_be_modded = FALSE
	allowed = list(/obj/item/weapon/gun,/obj/item/ammo_box/magazine,/obj/item/ammo_casing,
	/obj/item/weapon/melee/baton,/obj/item/weapon/melee/energy/sword,/obj/item/weapon/handcuffs,
	/obj/item/weapon/tank,/obj/item/weapon/rcd)
	slowdown = 0.5
	armor = list(melee = 60, bullet = 35, laser = 30,energy = 15, bomb = 30, bio = 100, rad = 60)
	max_heat_protection_temperature = FIRESUIT_MAX_HEAT_PROTECTION_TEMPERATURE
	max_mounted_devices = 6
	initial_modules = list(/obj/item/rig_module/simple_ai, /obj/item/rig_module/selfrepair, /obj/item/rig_module/device/flash)
	helmet_type = /obj/item/clothing/head/helmet/space/rig/ert

/obj/item/clothing/suit/space/rig/ert/atom_init()
	. = ..()
	var/obj/item/clothing/shoes/magboots/ert/SB = new(src)
	boots = SB

//Commander
/obj/item/clothing/head/helmet/space/rig/ert/commander
	name = "emergency response team commander helmet"
	cases = list("шлем командира ОБР", "шлема командира ОБР", "шлему командира ОБР", "шлем командира ОБР", "шлемом командира ОБР", "шлеме командира ОБР")
	gender = MALE
	desc = "Шлем командира отряда быстрого реагирования НаноТрейзен. С синими полосами. Бронированный и пригодный для космоса."
	icon_state = "rig0-ert_commander"
	rig_variant = "ert_commander"
	armor = list(melee = 60, bullet = 65, laser = 55, energy = 45, bomb = 50, bio = 100, rad = 60)

/obj/item/clothing/suit/space/rig/ert/commander
	name = "emergency response team commander suit"
	cases = list("скафандр командира ОБР", "скафандра командира ОБР", "скафандру командира ОБР", "скафандр командира ОБР", "скафандром командира ОБР", "скафандре командира ОБР")
	gender = MALE
	desc = "Скафандр командира отряда быстрого реагирования НаноТрейзен. С синими полосами. Бронированный, герметичный и огнеупорный."
	icon_state = "ert_commander"
	item_state = "ert_commander"
	armor = list(melee = 60, bullet = 65, laser = 55, energy = 55, bomb = 50, bio = 100, rad = 60)
	breach_threshold = 28
	initial_modules = list(/obj/item/rig_module/simple_ai/advanced, /obj/item/rig_module/selfrepair, /obj/item/rig_module/mounted/taser, /obj/item/rig_module/mounted, /obj/item/rig_module/grenade_launcher/flashbang, /obj/item/rig_module/cooling_unit)
	helmet_type = /obj/item/clothing/head/helmet/space/rig/ert/commander

//Security
/obj/item/clothing/head/helmet/space/rig/ert/security
	name = "emergency response team security helmet"
	cases = list("шлем офицера безопасности ОБР", "шлема офицера безопасности ОБР", "шлему офицера безопасности ОБР", "шлем офицера безопасности ОБР", "шлемом офицера безопасности ОБР", "шлеме офицера безопасности ОБР")
	gender = MALE
	desc = "Шлем офицера безопасности отряда быстрого реагирования НаноТрейзен. С красными полосами. Бронированный и пригодный для космоса."
	icon_state = "rig0-ert_security"
	rig_variant = "ert_security"
	armor = list(melee = 60, bullet = 60, laser = 60, energy = 30, bomb = 65, bio = 100, rad = 10)

/obj/item/clothing/suit/space/rig/ert/security
	name = "emergency response team security suit"
	cases = list("скафандр офицера безопасности ОБР", "скафандра офицера безопасности ОБР", "скафандру офицера безопасности ОБР", "скафандр офицера безопасности ОБР", "скафандром офицера безопасности ОБР", "скафандре офицера безопасности ОБР")
	gender = MALE
	desc = "Скафандр офицера безопасности отряда быстрого реагирования НаноТрейзен. С красными полосами. Бронированный, герметичный и огнеупорный."
	icon_state = "ert_security"
	armor = list(melee = 60, bullet = 60, laser = 60, energy = 30, bomb = 65, bio = 100, rad = 10)
	breach_threshold = 25
	slowdown = 0.7
	initial_modules = list(/obj/item/rig_module/simple_ai, /obj/item/rig_module/selfrepair, /obj/item/rig_module/device/flash, /obj/item/rig_module/mounted/taser)
	helmet_type = /obj/item/clothing/head/helmet/space/rig/ert/security

//Engineer
/obj/item/clothing/head/helmet/space/rig/ert/engineer
	name = "emergency response team engineer helmet"
	cases = list("шлем инженера ОБР", "шлема инженера ОБР", "шлему инженера ОБР", "шлем инженера ОБР", "шлемом инженера ОБР", "шлеме инженера ОБР")
	gender = MALE
	desc = "Шлем инженера отряда быстрого реагирования НаноТрейзен. С оранжевыми полосами. Бронированный и пригодный для космоса."
	icon_state = "rig0-ert_engineer"
	rig_variant = "ert_engineer"
	siemens_coefficient = 0
	armor = list(melee = 60, bullet = 35, laser = 30,energy = 15, bomb = 30, bio = 100, rad = 75)

/obj/item/clothing/suit/space/rig/ert/engineer
	name = "emergency response team engineer suit"
	cases = list("скафандр инженера ОБР", "скафандра инженера ОБР", "скафандру инженера ОБР", "скафандр инженера ОБР", "скафандром инженера ОБР", "скафандре инженера ОБР")
	gender = MALE
	desc = "Скафандр инженера отряда быстрого реагирования НаноТрейзен. С оранжевыми полосами. Бронированный, герметичный и огнеупорный."
	icon_state = "ert_engineer"
	item_state = "ert_engineer"
	siemens_coefficient = 0
	armor = list(melee = 60, bullet = 35, laser = 30,energy = 15, bomb = 30, bio = 100, rad = 75)
	initial_modules = list(/obj/item/rig_module/simple_ai, /obj/item/rig_module/selfrepair, /obj/item/rig_module/device/flash, /obj/item/rig_module/device/rcd, /obj/item/rig_module/device/extinguisher, /obj/item/rig_module/cooling_unit)
	allowed = list(/obj/item/weapon/gun,/obj/item/ammo_box/magazine,/obj/item/ammo_casing,
	/obj/item/weapon/melee/baton,/obj/item/weapon/melee/energy/sword,/obj/item/weapon/handcuffs,
	/obj/item/weapon/tank,/obj/item/weapon/rcd, /obj/item/weapon/storage/lockbox/anti_singulo)
	helmet_type = /obj/item/clothing/head/helmet/space/rig/ert/engineer

//Medical
/obj/item/clothing/head/helmet/space/rig/ert/medical
	name = "emergency response team medical helmet"
	cases = list("медицинский шлем ОБР", "медицинского шлема ОБР", "медицинскому шлему ОБР", "медицинский шлем ОБР", "медицинским шлемом ОБР", "медицинском шлеме ОБР")
	gender = MALE
	desc = "Шлем медика отряда быстрого реагирования НаноТрейзен. С белыми полосами. Бронированный и пригодный для космоса."
	icon_state = "rig0-ert_medical"
	rig_variant = "ert_medical"

/obj/item/clothing/suit/space/rig/ert/medical
	name = "emergency response team medical suit"
	cases = list("медицинский скафандр ОБР", "медицинского скафандра ОБР", "медицинскому скафандру ОБР", "медицинский скафандр ОБР", "медицинским скафандром ОБР", "медицинском скафандре ОБР")
	gender = MALE
	desc = "Скафандр медика отряда быстрого реагирования НаноТрейзен. С белыми полосами. Бронированный и пригодный для космоса."
	icon_state = "ert_medical"
	item_state = "ert_medical"
	slowdown = 0.4
	initial_modules = list(/obj/item/rig_module/simple_ai, /obj/item/rig_module/selfrepair, /obj/item/rig_module/device/flash, /obj/item/rig_module/device/healthscanner, /obj/item/rig_module/chem_dispenser/medical/ert)
	helmet_type = /obj/item/clothing/head/helmet/space/rig/ert/medical

/obj/item/clothing/head/helmet/space/rig/ert/stealth
	name = "emergency response team stealth helmet"
	cases = list("шлем скрытого агента ОБР", "шлема скрытого агента ОБР", "шлему скрытого агента ОБР", "шлем скрытого агента ОБР", "шлемом скрытого агента ОБР", "шлеме скрытого агента ОБР")
	gender = MALE
	desc = "Шлем скрытого оперативника отряда быстрого реагирования НаноТрейзен."
	icon_state = "rig0-ert_stealth"
	armor = list(melee = 30, bullet = 15, laser = 20,energy = 5, bomb = 20, bio = 100, rad = 100)
	light_color = "#c388eb"
	rig_variant = "ert_stealth"

/obj/item/clothing/suit/space/rig/ert/stealth
	name = "emergency response team stealth suit"
	cases = list("скафандр скрытого агента ОБР", "скафандра скрытого агента ОБР", "скафандру скрытого агента ОБР", "скафандр скрытого агента ОБР", "скафандром скрытого агента ОБР", "скафандре скрытого агента ОБР")
	gender = MALE
	desc = "Скафандр скрытого оперативника отряда быстрого реагирования НаноТрейзен."
	icon_state = "ert_stealth"
	item_state = "ert_stealth"
	armor = list(melee = 40, bullet = 20, laser = 30,energy = 10, bomb = 30, bio = 100, rad = 100)
	slowdown = 0.3
	initial_modules = list(/obj/item/rig_module/simple_ai/advanced, /obj/item/rig_module/selfrepair, /obj/item/rig_module/device/flash, /obj/item/rig_module/stealth, /obj/item/rig_module/nuclear_generator,/obj/item/rig_module/chem_dispenser/combat)
	helmet_type = /obj/item/clothing/head/helmet/space/rig/ert/stealth
