/obj/structure/rail_centcomm
	name = "monorail"
	cases = list("монорельс", "монорельса", "монорельсу", "монорельс", "монорельсом", "монорельсе")
	gender = MALE
	desc = "Монорельс — рельсовая транспортная система, основанная на одном рельсе."
	icon = 'icons/locations/centcomm/centcomm.dmi'
	density = FALSE
	anchored = TRUE
	layer = 2.7

/obj/structure/stool/bed/chair/schair/monorail_chair
	name = "monorail chair"
	cases = list("кресло монорельса", "кресла монорельса", "креслу монорельса", "кресло монорельса", "креслом монорельса", "кресле монорельса")
	gender = NEUTER
	desc = "Вы сидите в этом. Либо по своей воле, либо по принуждению."
	icon = 'icons/locations/centcomm/monorail_chair.dmi'
	icon_state = "s01"

/obj/structure/sign/monorail_map
	name = "Velocity monorail map"
	cases = list("схема монорельса Велосити", "схемы монорельса Велосити", "схеме монорельса Велосити", "схему монорельса Велосити", "схемой монорельса Велосити", "схеме монорельса Велосити")
	gender = FEMALE
	desc = "Схема монорельса. Вы находитесь где-то здесь."
	icon = 'icons/locations/centcomm/velocity_signs.dmi'
	icon_state = "map"
