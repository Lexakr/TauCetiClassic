/*
 * Contains:
 *		Fire protection
 *		Bomb protection
 *		Radiation protection
 */

/*
 * Fire protection
 */

/obj/item/clothing/suit/fire
	name = "firesuit"
	cases = list("пожарный костюм", "пожарного костюма", "пожарному костюму", "пожарный костюм", "пожарным костюмом", "пожарном костюме")
	gender = MALE
	desc = "Костюм, защищающий от огня и жара."
	icon_state = "fire"
	item_state = "fire_suit"
	w_class = SIZE_NORMAL//bulky item
	gas_transfer_coefficient = 0.90
	permeability_coefficient = 0.50
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS
	allowed = list(/obj/item/device/flashlight,/obj/item/weapon/tank/emergency_oxygen,/obj/item/weapon/reagent_containers/spray/extinguisher)
	slowdown = 0.1
	flags_inv = HIDEGLOVES|HIDESHOES|HIDEJUMPSUIT
	render_flags = parent_type::render_flags | HIDE_TAIL
	flags_pressure = STOPS_HIGHPRESSUREDMAGE
	heat_protection = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS
	max_heat_protection_temperature = FIRESUIT_MAX_HEAT_PROTECTION_TEMPERATURE
	cold_protection = UPPER_TORSO | LOWER_TORSO | LEGS | ARMS


/obj/item/clothing/suit/fire/firefighter
	icon_state = "firesuit"
	item_state = "firefighter"


/obj/item/clothing/suit/fire/heavy
	name = "firesuit"
	cases = list("тяжёлый пожарный костюм", "тяжёлого пожарного костюма", "тяжёлому пожарному костюму", "тяжёлый пожарный костюм", "тяжёлым пожарным костюмом", "тяжёлом пожарном костюме")
	gender = MALE
	desc = "Костюм, защищающий от экстремального огня и жара."
	//icon_state = "thermal"
	item_state = "ro_suit"
	w_class = SIZE_NORMAL//bulky item
	slowdown = 0.7

/*
 * Bomb protection
 */
/obj/item/clothing/head/bomb_hood
	name = "bomb hood"
	cases = list("сапёрный шлем", "сапёрного шлема", "сапёрному шлему", "сапёрный шлем", "сапёрным шлемом", "сапёрном шлеме")
	gender = MALE
	desc = "Используйте в случае угрозы взрыва."
	icon_state = "bombsuit"
	flags = HEADCOVERSEYES|HEADCOVERSMOUTH
	render_flags = parent_type::render_flags | HIDE_ALL_HAIR
	armor = list(melee = 0, bullet = 0, laser = 0, energy = 0, bomb = 100, bio = 0, rad = 0)
	flags_pressure = STOPS_LOWPRESSUREDMAGE
	flags_inv = HIDEMASK|HIDEEARS|HIDEEYES
	body_parts_covered = HEAD|FACE|EYES
	siemens_coefficient = 0.2


/obj/item/clothing/suit/bomb_suit
	name = "bomb suit"
	cases = list("сапёрный костюм", "сапёрного костюма", "сапёрному костюму", "сапёрный костюм", "сапёрным костюмом", "сапёрном костюме")
	gender = MALE
	desc = "Костюм, предназначенный для безопасной работы со взрывчаткой."
	icon_state = "bombsuit"
	item_state = "bombsuit"
	w_class = SIZE_NORMAL//bulky item
	gas_transfer_coefficient = 0.01
	permeability_coefficient = 0.01
	slowdown = 0.2
	armor = list(melee = 0, bullet = 0, laser = 0, energy = 0, bomb = 100, bio = 0, rad = 0)
	flags_pressure = STOPS_LOWPRESSUREDMAGE
	flags_inv = HIDEJUMPSUIT
	render_flags = parent_type::render_flags | HIDE_TAIL
	heat_protection = UPPER_TORSO|LOWER_TORSO
	max_heat_protection_temperature = ARMOR_MAX_HEAT_PROTECTION_TEMPERATURE
	siemens_coefficient = 0.2


/obj/item/clothing/head/bomb_hood/security
	icon_state = "bombsuitsec"
	item_state = "bombsuitsec"
	body_parts_covered = HEAD

/obj/item/clothing/suit/bomb_suit/security
	icon_state = "bombsuitsec"
	item_state = "bombsuitsec"
	allowed = list(/obj/item/weapon/gun/energy,/obj/item/weapon/gun/plasma,/obj/item/weapon/melee/baton,/obj/item/weapon/handcuffs)
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS

/*
 * Radiation protection
 */
/obj/item/clothing/head/radiation
	name = "radiation hood"
	cases = list("противорадиационный капюшон", "противорадиационного капюшона", "противорадиационному капюшону", "противорадиационный капюшон", "противорадиационным капюшоном", "противорадиационном капюшоне")
	gender = MALE
	icon_state = "rad"
	item_state_world = "rad_w"
	desc = "Капюшон с защитой от радиации. На бирке: «Сделано со свинцом, не есть утеплитель»."
	flags = HEADCOVERSEYES|HEADCOVERSMOUTH
	render_flags = parent_type::render_flags | HIDE_ALL_HAIR
	body_parts_covered = HEAD|FACE|EYES
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 60, rad = 100)


/obj/item/clothing/suit/radiation
	name = "radiation suit"
	cases = list("противорадиационный костюм", "противорадиационного костюма", "противорадиационному костюму", "противорадиационный костюм", "противорадиационным костюмом", "противорадиационном костюме")
	gender = MALE
	desc = "Костюм, защищающий от радиации. На бирке: «Сделано со свинцом, не есть утеплитель»."
	icon_state = "rad"
	item_state = "rad_suit"
	item_state_world = "rad_w"
	w_class = SIZE_NORMAL//bulky item
	gas_transfer_coefficient = 0.90
	permeability_coefficient = 0.50
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|LEGS|ARMS
	allowed = list(/obj/item/device/flashlight,/obj/item/weapon/tank/emergency_oxygen,/obj/item/clothing/head/radiation,/obj/item/clothing/mask/breath/gas)
	slowdown = 0.15
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 60, rad = 100)
	flags_inv = HIDEJUMPSUIT
	render_flags = parent_type::render_flags | HIDE_TAIL
