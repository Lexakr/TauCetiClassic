/datum/bodypart_controller/robot/ipc // This is crutch for correct update body parts

/obj/item/organ/external/chest/robot/ipc
	name = "ipc chest"
	cases = list("грудь IPC", "груди IPC", "груди IPC", "грудь IPC", "грудью IPC", "груди IPC")
	gender = FEMALE
	controller_type = /datum/bodypart_controller/robot/ipc

	// Only used for a quirk because our surgery code is stupid. Or dumb.
	var/posibrain_type = /obj/item/device/mmi/posibrain
	var/posibrain_species = IPC

/obj/item/organ/external/chest/robot/ipc/update_sprite()
	icon = species.icobase
	icon_state = "[body_zone]"

/obj/item/organ/external/head/robot/ipc
	name = "ipc head"
	cases = list("голова IPC", "головы IPC", "голове IPC", "голову IPC", "головой IPC", "голове IPC")
	gender = FEMALE
	vital = FALSE
	var/ipc_head = "Default"
	var/screen_toggle = TRUE
	var/screen_brightness = 2
	var/display_text

	controller_type = /datum/bodypart_controller/robot/ipc

/obj/item/organ/external/head/robot/ipc/is_compatible(mob/living/carbon/human/H)
	if(H.species.name == IPC)
		return TRUE

	return FALSE

/obj/item/organ/external/head/robot/ipc/update_sprite()
	icon = species.icobase
	icon_state = "[body_zone]_[ipc_head]"

/obj/item/organ/external/head/robot/ipc/is_hair_emissive()
	return owner && owner.stat != DEAD && screen_toggle && !is_stump && h_style != /datum/sprite_accessory/hair/ipc_screen_off::name

/obj/item/organ/external/head/robot/ipc/cobalt
	ipc_head = "Cobalt"

/obj/item/organ/external/head/robot/ipc/cathod
	ipc_head = "Cathod"

/obj/item/organ/external/head/robot/ipc/thorax
	ipc_head = "Thorax"

/obj/item/organ/external/head/robot/ipc/axon
	ipc_head = "Axon"

/obj/item/organ/external/groin/robot/ipc
	name = "ipc groin"
	cases = list("пах IPC", "паха IPC", "паху IPC", "пах IPC", "пахом IPC", "пахе IPC")
	gender = MALE

	controller_type = /datum/bodypart_controller/robot/ipc

/obj/item/organ/external/groin/robot/ipc/update_sprite()
	icon = species.icobase
	icon_state = "[body_zone]"

/obj/item/organ/external/l_arm/robot/ipc
	name = "left ipc arm"
	cases = list("левая рука IPC", "левой руки IPC", "левой руке IPC", "левую руку IPC", "левой рукой IPC", "левой руке IPC")
	gender = FEMALE

	controller_type = /datum/bodypart_controller/robot/ipc

/obj/item/organ/external/l_arm/robot/ipc/update_sprite()
	icon = species.icobase
	icon_state = "[body_zone]"

/obj/item/organ/external/r_arm/robot/ipc
	name = "right ipc arm"
	cases = list("правая рука IPC", "правой руки IPC", "правой руке IPC", "правую руку IPC", "правой рукой IPC", "правой руке IPC")
	gender = FEMALE

	controller_type = /datum/bodypart_controller/robot/ipc

/obj/item/organ/external/r_arm/robot/ipc/update_sprite()
	icon = species.icobase
	icon_state = "[body_zone]"

/obj/item/organ/external/r_leg/robot/ipc
	name = "right ipc leg"
	cases = list("правая нога IPC", "правой ноги IPC", "правой ноге IPC", "правую ногу IPC", "правой ногой IPC", "правой ноге IPC")
	gender = FEMALE

	controller_type = /datum/bodypart_controller/robot/ipc

/obj/item/organ/external/r_leg/robot/ipc/update_sprite()
	icon = species.icobase
	icon_state = "[body_zone]"

/obj/item/organ/external/l_leg/robot/ipc
	name = "left ipc leg"
	cases = list("левая нога IPC", "левой ноги IPC", "левой ноге IPC", "левую ногу IPC", "левой ногой IPC", "левой ноге IPC")
	gender = FEMALE

	controller_type = /datum/bodypart_controller/robot/ipc

/obj/item/organ/external/l_leg/robot/ipc/update_sprite()
	icon = species.icobase
	icon_state = "[body_zone]"
