// NEW Captain's Spacesuit
/obj/item/clothing/head/helmet/space/rig/captain
	name = "captain hardsuit helmet"
	cases = list("шлем капитанского скафандра", "шлема капитанского скафандра", "шлему капитанского скафандра", "шлем капитанского скафандра", "шлемом капитанского скафандра", "шлеме капитанского скафандра")
	gender = MALE
	icon_state = "rig0-cap"
	item_state = "cap_helm"
	desc = "Специальный шлем скафандра для работы в опасных условиях низкого давления. Только для самых модных полководцев."
	armor = list(melee = 65, bullet = 55, laser = 50,energy = 25, bomb = 50, bio = 100, rad = 50)
	siemens_coefficient = 0.4
	item_state = "cap_helm"
	rig_variant = "cap"

/obj/item/clothing/suit/space/rig/captain
	name = "captain's hardsuit"
	cases = list("капитанский скафандр", "капитанского скафандра", "капитанскому скафандру", "капитанский скафандр", "капитанским скафандром", "капитанском скафандре")
	gender = MALE
	desc = "Громоздкий сверхпрочный эксклюзивный скафандр НаноТрейзен. ВЫ здесь главный!"
	icon_state = "rig-cap"
	item_state = "rig-cap"
	allowed = list(/obj/item/weapon/tank/emergency_oxygen, /obj/item/device/flashlight,/obj/item/weapon/gun/energy, /obj/item/weapon/gun/projectile, /obj/item/ammo_box/magazine, /obj/item/ammo_casing, /obj/item/weapon/melee/baton, /obj/item/weapon/handcuffs, /obj/item/weapon/tank/jetpack)
	helmet_type = /obj/item/clothing/head/helmet/space/rig/captain
	slowdown = 0.7
	armor = list(melee = 65, bullet = 55, laser = 50, energy = 25, bomb = 50, bio = 100, rad = 50)
	siemens_coefficient = 0.4

// OLD Captain's Spacesuit
/obj/item/clothing/head/helmet/space/capspace
	name = "space helmet"
	cases = list("космический шлем", "космического шлема", "космическому шлему", "космический шлем", "космическим шлемом", "космическом шлеме")
	gender = MALE
	icon_state = "capspace"
	item_state = "capspacehelmet"
	desc = "Специальный шлем для работы в опасных условиях низкого давления. Только для самых модных полководцев."
	flags = HEADCOVERSEYES | HEADCOVERSMOUTH | PHORONGUARD
	render_flags = parent_type::render_flags | HIDE_ALL_HAIR
	flags_pressure = STOPS_LOWPRESSUREDMAGE
	flags_inv = HIDEMASK|HIDEEARS|HIDEEYES|HIDEFACE
	permeability_coefficient = 0.01
	armor = list(melee = 65, bullet = 55, laser = 50,energy = 25, bomb = 50, bio = 100, rad = 50)
	siemens_coefficient = 0.4

//Captain's space suit This is not the proper path but I don't currently know enough about how this all works to mess with it.
/obj/item/clothing/suit/armor/capspace
	name = "captain's armor"
	cases = list("броня капитана", "брони капитана", "броне капитана", "броню капитана", "бронёй капитана", "броне капитана")
	gender = FEMALE
	desc = "Громоздкая сверхпрочная эксклюзивная броня НаноТрейзен. ВЫ здесь главный!"
	icon_state = "caparmor"
	item_state = "capspacesuit"
	w_class = SIZE_NORMAL
	gas_transfer_coefficient = 0.01
	permeability_coefficient = 0.02
	flags_pressure = STOPS_LOWPRESSUREDMAGE
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS
	pierce_protection = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS
	allowed = list(/obj/item/weapon/tank/emergency_oxygen, /obj/item/device/flashlight,/obj/item/weapon/gun/energy, /obj/item/weapon/gun/projectile, /obj/item/ammo_box/magazine, /obj/item/ammo_casing, /obj/item/weapon/melee/baton, /obj/item/weapon/handcuffs, /obj/item/weapon/tank/jetpack)
	slowdown = 0.7
	armor = list(melee = 65, bullet = 55, laser = 50, energy = 25, bomb = 50, bio = 100, rad = 50)
	flags_inv = HIDEGLOVES|HIDESHOES|HIDEJUMPSUIT
	render_flags = parent_type::render_flags | HIDE_TAIL
	cold_protection = UPPER_TORSO | LOWER_TORSO | LEGS | ARMS
	min_cold_protection_temperature = SPACE_SUIT_MIN_COLD_PROTECTION_TEMPERATURE
	siemens_coefficient = 0.4


