/obj/item/clothing/accessory/storage
	name = "load bearing equipment"
	cases = list("разгрузочная система", "разгрузочной системы", "разгрузочной системе", "разгрузочную систему", "разгрузочной системой", "разгрузочной системе")
	gender = FEMALE
	desc = "Используется для переноски вещей, когда рук не хватает."
	icon_state = "webbing"
	slot = "utility"
	flags = HEAR_TALK
	var/slots = 3
	var/max_w_class = SIZE_TINY //pocket sized
	var/obj/item/weapon/storage/internal/hold

/obj/item/clothing/accessory/storage/atom_init()
	. = ..()
	hold = new/obj/item/weapon/storage/internal(src)
	hold.set_slots(slots, max_w_class)

/obj/item/clothing/accessory/storage/attack_hand(mob/user)
	if (has_suit) // if we are part of a suit
		hold.open(user)
		return

	if (hold.handle_attack_hand(user)) // otherwise interact as a regular storage item
		..(user)

/obj/item/clothing/accessory/storage/MouseDrop(obj/over_object)
	if (has_suit)
		return

	if (hold.handle_mousedrop(usr, over_object))
		..(over_object)

/obj/item/clothing/accessory/storage/attack_accessory(obj/item/I, mob/user, params)
	hold.attackby(I, user, params)
	return TRUE

/obj/item/clothing/accessory/storage/emp_act(severity)
	hold.emplode(severity)
	..()

/obj/item/clothing/accessory/storage/hear_talk(mob/M, msg, verb, datum/language/speaking)
	hold.hear_talk(M, msg, verb, speaking)
	..()

/obj/item/clothing/accessory/storage/attack_self(mob/user)
	to_chat(user, "<span class='notice'>You empty [src].</span>")
	var/turf/T = get_turf(src)
	hold.hide_from(usr)
	for(var/obj/item/I in hold.contents)
		hold.remove_from_storage(I, T)
	add_fingerprint(user)

/obj/item/clothing/accessory/storage/webbing
	name = "webbing"
	cases = list("разгрузка", "разгрузки", "разгрузке", "разгрузку", "разгрузкой", "разгрузке")
	gender = FEMALE
	desc = "Прочное переплетение ремней и пряжек из синтетического хлопка, готовое разделить вашу ношу."
	icon_state = "webbing"

/obj/item/clothing/accessory/storage/black_vest
	name = "black webbing vest"
	cases = list("чёрный разгрузочный жилет", "чёрного разгрузочного жилета", "чёрному разгрузочному жилету", "чёрный разгрузочный жилет", "чёрным разгрузочным жилетом", "чёрном разгрузочном жилете")
	gender = MALE
	desc = "Прочный чёрный жилет из синтетического хлопка с множеством карманов для всего, что не помещается в руки."
	icon_state = "vest_black"
	slots = 5

/obj/item/clothing/accessory/storage/brown_vest
	name = "brown webbing vest"
	cases = list("коричневый разгрузочный жилет", "коричневого разгрузочного жилета", "коричневому разгрузочному жилету", "коричневый разгрузочный жилет", "коричневым разгрузочным жилетом", "коричневом разгрузочном жилете")
	gender = MALE
	desc = "Поношенный коричневый жилет из синтетического хлопка с множеством карманов, чтобы освободить руки."
	icon_state = "vest_brown"
	slots = 5

/obj/item/clothing/accessory/storage/syndi_vest
	name = "suspicious webbing vest"
	cases = list("подозрительный разгрузочный жилет", "подозрительного разгрузочного жилета", "подозрительному разгрузочному жилету", "подозрительный разгрузочный жилет", "подозрительным разгрузочным жилетом", "подозрительном разгрузочном жилете")
	gender = MALE
	desc = "Зловещий красный жилет из синтетического хлопка с множеством карманов, чтобы освободить руки."
	icon_state = "syndi_vest"
	slots = 5

/obj/item/clothing/accessory/storage/knifeharness
	name = "decorated harness"
	cases = list("украшенная перевязь", "украшенной перевязи", "украшенной перевязи", "украшенную перевязь", "украшенной перевязью", "украшенной перевязи")
	gender = FEMALE
	desc = "Богато украшенная перевязь из жил и кожи с двумя петлями для ножей."
	icon_state = "unathiharness2"
	slots = 2
	max_w_class = SIZE_SMALL //for knives

/obj/item/clothing/accessory/storage/knifeharness/atom_init()
	. = ..()
	hold.can_hold = list(
		/obj/item/weapon/hatchet/unathiknife,
		/obj/item/weapon/kitchenknife/plastic,
		/obj/item/weapon/kitchenknife,
		/obj/item/weapon/kitchenknife/ritual
		)
	new /obj/item/weapon/hatchet/unathiknife(hold)
	new /obj/item/weapon/hatchet/unathiknife(hold)

/obj/item/clothing/accessory/storage/black_vest/mauser_belt
	name = "Mauser holster"
	cases = list("кобура для «Маузера»", "кобуры для «Маузера»", "кобуре для «Маузера»", "кобуру для «Маузера»", "кобурой для «Маузера»", "кобуре для «Маузера»")
	gender = FEMALE
	desc = "Кобура для пистолета."
	icon_state = "Leather_belt_Mauser"
