/obj/structure/stool/bed/chair/schair/monorail_chair
	name = "monorail chair"
	cases = list("кресло монорельса", "кресла монорельса", "креслу монорельса", "кресло монорельса", "креслом монорельса", "кресле монорельса")
	gender = NEUTER
	desc = "Вы сидите в этом. Либо по своей воле, либо по принуждению."
	icon = 'icons/locations/centcomm/monorail_chair.dmi'
	icon_state = "s01"

/obj/structure/stool/bed/chair/schair/monorail_chair/rotate()
	return

/obj/structure/rail_centcomm
	name = "monorail"
	cases = list("монорельс", "монорельса", "монорельсу", "монорельс", "монорельсом", "монорельсе")
	gender = MALE
	desc = "Монорельс — рельсовая транспортная система, основанная на одном рельсе."
	icon = 'icons/locations/centcomm/centcomm.dmi'
	density = FALSE
	anchored = TRUE
	layer = 2.7

/obj/structure/sign/monorail_map
	name = "Velocity monorail map"
	cases = list("схема монорельса Велосити", "схемы монорельса Велосити", "схеме монорельса Велосити", "схему монорельса Велосити", "схемой монорельса Велосити", "схеме монорельса Велосити")
	gender = FEMALE
	desc = "Схема монорельса. Вы находитесь где-то здесь."
	icon = 'icons/locations/centcomm/velocity_signs.dmi'
	icon_state = "map"

/obj/structure/sign/tablo
	name = "Velocity LED Display"
	cases = list("светодиодное табло Велосити", "светодиодного табло Велосити", "светодиодному табло Велосити", "светодиодное табло Велосити", "светодиодным табло Велосити", "светодиодном табло Велосити")
	gender = NEUTER
	desc = "Табло, на котором иногда отображается полезная информация."
	icon = 'icons/locations/centcomm/tablo.dmi'
	icon_state = "tablo01"

/obj/structure/sign/tablo/display_90
	icon = 'icons/locations/centcomm/monitor_90.dmi'

/obj/structure/sign/tablo/display
	icon = 'icons/locations/centcomm/monitor.dmi'

/obj/structure/sign/velocity_shuttle
	name = "Velocity Shuttle"
	cases = list("шаттл Велосити", "шаттла Велосити", "шаттлу Велосити", "шаттл Велосити", "шаттлом Велосити", "шаттле Велосити")
	gender = MALE
	desc = "Шаттл Велосити."
	icon = 'icons/locations/centcomm/velocity_signs.dmi'
	icon_state = "vel_s01"

/obj/structure/stool/bed/chair/schair/velocity_s_chair
	name = "monorail chair"
	cases = list("кресло монорельса", "кресла монорельса", "креслу монорельса", "кресло монорельса", "креслом монорельса", "кресле монорельса")
	gender = NEUTER
	desc = "Вы сидите в этом. Либо по своей воле, либо по принуждению."
	icon = 'icons/locations/centcomm/monorail_chair.dmi'
	icon_state = "vel_s"

/obj/structure/sign/velocity_overlay
	layer = 2
	icon = 'icons/locations/centcomm/overlay_velocity.dmi'
	name = "Object"
	cases = list("объект", "объекта", "объекту", "объект", "объектом", "объекте")
	gender = MALE
	desc = "Просто объект."
	icon_state = "tool"

/obj/structure/sign/velocity_overlay/car_impala
	layer = 4
	icon = 'icons/locations/centcomm/car_impala.dmi'
	name = "Chevrolet Impala"
	cases = list("Chevrolet Impala", "Chevrolet Impala", "Chevrolet Impala", "Chevrolet Impala", "Chevrolet Impala", "Chevrolet Impala")
	gender = MALE
	desc = "Ого! Это Chevrolet Impala Velocity 1981 года!"
	icon_state = "1981 Chevrolet Impala Velocity"

/obj/structure/sign/velocity_overlay/car_carmageddon
	layer = 4
	icon = 'icons/locations/centcomm/car_carmageddon.dmi'
	name = "CGR <<CARMAGEDDON>>"
	cases = list("CGR «CARMAGEDDON»", "CGR «CARMAGEDDON»", "CGR «CARMAGEDDON»", "CGR «CARMAGEDDON»", "CGR «CARMAGEDDON»", "CGR «CARMAGEDDON»")
	gender = MALE
	desc = "Очень большая машина!"
	icon_state = "carmageddon"

/obj/structure/sign/velocity_overlay/car_ferrari
	layer = 4
	icon = 'icons/locations/centcomm/car_ferrari.dmi'
	name = "Ferrari Daytona"
	cases = list("Ferrari Daytona", "Ferrari Daytona", "Ferrari Daytona", "Ferrari Daytona", "Ferrari Daytona", "Ferrari Daytona")
	gender = MALE
	desc = "Ferrari Daytona."
	icon_state = "Ferrari Daytona"

/obj/structure/sign/velocity_overlay/car_M105
	layer = 4
	icon = 'icons/locations/centcomm/car_m105.dmi'
	name = "M105"
	cases = list("M105", "M105", "M105", "M105", "M105", "M105")
	gender = MALE
	desc = "M105."
	icon_state = "M105"

/obj/structure/sign/velocity_overlay/reklama
	layer = 4
	icon = 'icons/locations/centcomm/reklama.dmi'
	name = "Object"
	cases = list("объект", "объекта", "объекту", "объект", "объектом", "объекте")
	gender = MALE
	desc = "Просто объект."
	icon_state = "SpaceBeer_Anim"

/obj/structure/closet/secure_closet/velocity_security
	name = "Velocity Security Officer's Locker"
	cases = list("шкафчик офицера безопасности Велосити", "шкафчика офицера безопасности Велосити", "шкафчику офицера безопасности Велосити", "шкафчик офицера безопасности Велосити", "шкафчиком офицера безопасности Велосити", "шкафчике офицера безопасности Велосити")
	gender = MALE
	req_access = list(101)
	icon_state = "securevel"
	icon_closed = "securevel"
	icon_opened = "securevel_open"

/obj/structure/closet/secure_closet/velocity_security/full

/obj/structure/closet/secure_closet/velocity_security/full/PopulateContents()
	new /obj/item/clothing/glasses/sunglasses/hud/sechud(src)
	new /obj/item/device/flash(src)
	new /obj/item/weapon/reagent_containers/spray/pepper(src)
	new /obj/item/weapon/storage/box/handcuffs(src)
	new /obj/item/weapon/storage/box/flashbangs(src)
	new /obj/item/weapon/melee/classic_baton(src)
	new /obj/item/weapon/storage/firstaid/regular(src)
	new /obj/item/clothing/suit/armor/vest/velocity(src)
	new /obj/item/clothing/suit/storage/det_suit/velocity(src)
	new /obj/item/clothing/head/soft/sec/corp(src)
	new /obj/item/clothing/accessory/storage/webbing(src)
	new /obj/item/clothing/accessory/storage/black_vest(src)
	new /obj/item/weapon/storage/backpack/satchel(src)
	new /obj/item/weapon/storage/backpack/satchel/sec(src)
	new /obj/item/weapon/storage/belt/security(src)
	new /obj/item/clothing/gloves/left(src)
	new /obj/item/clothing/shoes/boots/combat(src)
	new /obj/item/clothing/gloves/combat(src)
	new /obj/item/clothing/shoes/sandal(src)
	new /obj/item/clothing/under/det/velocity(src)
	new /obj/item/weapon/storage/pouch/pistol_holster(src)
	new /obj/item/weapon/storage/pouch/baton_holster(src)
	new /obj/item/device/radio/headset/velocity(src)
	new /obj/item/device/contraband_finder(src)
	new /obj/item/device/reagent_scanner(src)

/obj/structure/object_wall/velocity

/obj/structure/sign/velocity_overlay/reklama/soda_ad
	name = "Space Cola Advertisement"
	cases = list("реклама «Космо-Колы»", "рекламы «Космо-Колы»", "рекламе «Космо-Колы»", "рекламу «Космо-Колы»", "рекламой «Космо-Колы»", "рекламе «Космо-Колы»")
	gender = FEMALE
	desc = "Покупайте «Космо-Колу»! Или умрите от обезвоживания в космосе, ведь в радиусе 3 миллионов километров нет газировки круче «Космо-Колы»!"
	icon = 'icons/locations/centcomm/soda_ad.dmi'
	icon_state = "soda"

/obj/structure/sign/velocity_overlay/reklama/pda_x
	name = "PDA X Advertisement"
	cases = list("реклама КПК X", "рекламы КПК X", "рекламе КПК X", "рекламу КПК X", "рекламой КПК X", "рекламе КПК X")
	gender = FEMALE
	desc = "Купите свой новенький КПК X уже сегодня!"
	icon = 'icons/locations/centcomm/monitor.dmi'
	icon_state = "PDA_X_on"

/obj/item/clothing/suit/storage/det_suit/velocity
	name = "velocity officer's coat"
	cases = list("куртка офицера Велосити", "куртки офицера Велосити", "куртке офицера Велосити", "куртку офицера Велосити", "курткой офицера Велосити", "куртке офицера Велосити")
	gender = FEMALE
	desc = "Чистая чёрная нейлоновая ветровка с вышитой золотыми нитями надписью «ОФИЦЕР ЗАКОНА» на спине. Ниже более мелким шрифтом со вкусом вышито «ВЕЛОСИТИ»."
	icon_state = "velocitycoat"
	item_state = "velocitycoat"

/obj/item/clothing/head/det_hat/velocity
	name = "velocity officer's cap"
	cases = list("фуражка офицера Велосити", "фуражки офицера Велосити", "фуражке офицера Велосити", "фуражку офицера Велосити", "фуражкой офицера Велосити", "фуражке офицера Велосити")
	gender = FEMALE
	desc = "Чистая, аккуратно выглаженная фуражка офицера Велосити. Значок начищен до блеска, а под надписью «ОФИЦЕР ЗАКОНА» профессионально выгравировано слово «ВЕЛОСИТИ»."
	icon_state = "velocitycap"

/obj/item/clothing/under/det/velocity
	name = "velocity officer's uniform"
	cases = list("униформа офицера Велосити", "униформы офицера Велосити", "униформе офицера Велосити", "униформу офицера Велосити", "униформой офицера Велосити", "униформе офицера Велосити")
	gender = FEMALE
	desc = "Безупречно чистая униформа охранника из дока 42 НТС «Велосити». На значке под номером 42 со вкусом и профессионализмом выгравирована надпись «ОФИЦЕР ЗАКОНА»."
	icon_state = "velocityuniform"
	item_state = "velocityuniform"

/obj/item/clothing/suit/armor/vest/velocity
	name = "CITS armored vest"
	cases = list("бронежилет CITS", "бронежилета CITS", "бронежилету CITS", "бронежилет CITS", "бронежилетом CITS", "бронежилете CITS")
	gender = MALE
	desc = "Бронежилет со значком отряда «Синий щит» лейтенанта службы безопасности CITS «Велосити»."
	icon_state = "velocityarmor"
	item_state = "velocityarmor"
