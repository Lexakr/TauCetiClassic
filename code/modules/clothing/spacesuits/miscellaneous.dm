//Deathsquad suit
/obj/item/clothing/head/helmet/space/deathsquad
	name = "deathsquad helmet"
	cases = list("шлем отряда смерти", "шлема отряда смерти", "шлему отряда смерти", "шлем отряда смерти", "шлемом отряда смерти", "шлеме отряда смерти")
	gender = MALE
	desc = "Это не красная краска. Это настоящая кровь."
	icon_state = "deathsquad"
	item_state = "deathsquad"
	armor = list(melee = 80, bullet = 70, laser = 70,energy = 70, bomb = 70, bio = 30, rad = 30)

/obj/item/clothing/head/helmet/space/deathsquad/leader
	icon_state = "deathsquadleader"

/obj/item/clothing/head/helmet/space/deathsquad/beret
	name = "special operations officer's beret"
	cases = list("берет офицера спецопераций", "берета офицера спецопераций", "берету офицера спецопераций", "берет офицера спецопераций", "беретом офицера спецопераций", "берете офицера спецопераций")
	gender = MALE
	desc = "Бронированный берет офицеров специальных операций."
	icon_state = "beret_badge"
	armor = list(melee = 80, bullet = 70, laser = 60,energy = 10, bomb = 25, bio = 10, rad = 0)
	cold_protection = HEAD
	min_cold_protection_temperature = SPACE_HELMET_MIN_COLD_PROTECTION_TEMPERATURE
	siemens_coefficient = 0.9
	force = 0
	hitsound = list()

/obj/item/clothing/head/helmet/space/deathsquad/atom_init()
	. = ..()
	holochip = new /obj/item/holochip/deathsquad(src)
	holochip.holder = src

//Space santa outfit suit
/obj/item/clothing/head/helmet/space/santahat
	name = "Santa's hat"
	cases = list("колпак Санты", "колпака Санты", "колпаку Санты", "колпак Санты", "колпаком Санты", "колпаке Санты")
	gender = MALE
	desc = "Хо-хо-хо! С Рождеством!"
	icon_state = "santahat"
	flags = HEADCOVERSEYES
	render_flags = parent_type::render_flags | HIDE_ALL_HAIR
	body_parts_covered = HEAD
	force = 0
	hitsound = list()

/obj/item/clothing/suit/space/santa
	name = "Santa's suit"
	cases = list("костюм Санты", "костюма Санты", "костюму Санты", "костюм Санты", "костюмом Санты", "костюме Санты")
	gender = MALE
	desc = "Праздничный!"
	icon_state = "santa"
	item_state = "santa"
	slowdown = 0
	flags = ONESIZEFITSALL
	allowed = list(/obj/item) //for stuffing exta special presents

//Space pirate outfit
/obj/item/clothing/head/helmet/space/pirate
	name = "pirate hat"
	cases = list("пиратская треуголка", "пиратской треуголки", "пиратской треуголке", "пиратскую треуголку", "пиратской треуголкой", "пиратской треуголке")
	gender = FEMALE
	desc = "Аррр."
	icon_state = "pirate"
	item_state = "pirate"
	armor = list(melee = 60, bullet = 35, laser = 60,energy = 60, bomb = 30, bio = 30, rad = 30)
	flags = HEADCOVERSEYES
	render_flags = parent_type::render_flags | HIDE_ALL_HAIR
	force = 0
	hitsound = list()

/obj/item/clothing/suit/space/pirate
	name = "pirate coat"
	cases = list("пиратский камзол", "пиратского камзола", "пиратскому камзолу", "пиратский камзол", "пиратским камзолом", "пиратском камзоле")
	gender = MALE
	desc = "Аррр."
	icon_state = "pirate"
	item_state = "pirate"
	w_class = SIZE_SMALL
	allowed = list(/obj/item/weapon/gun,/obj/item/ammo_box/magazine,/obj/item/ammo_casing,/obj/item/weapon/melee/baton,/obj/item/weapon/handcuffs,/obj/item/weapon/tank)
	slowdown = 0
	armor = list(melee = 60, bullet = 35, laser = 60,energy = 60, bomb = 30, bio = 30, rad = 30)
	breach_threshold = 25

//Buget suit

/obj/item/clothing/suit/space/cheap
	name = "budget spacesuit"
	cases = list("бюджетный скафандр", "бюджетного скафандра", "бюджетному скафандру", "бюджетный скафандр", "бюджетным скафандром", "бюджетном скафандре")
	gender = MALE
	desc = "Попытка заставить ассистентов работать в космосе. Надпись сбоку гласит: «Не для атеистов»."
	resilience = 0.6

/obj/item/clothing/head/helmet/space/cheap
	name = "budget spacesuit helmet"
	cases = list("шлем бюджетного скафандра", "шлема бюджетного скафандра", "шлему бюджетного скафандра", "шлем бюджетного скафандра", "шлемом бюджетного скафандра", "шлеме бюджетного скафандра")
	gender = MALE
	desc = "Попытка заставить ассистентов работать в космосе. По крайней мере 60% из них в нём выжили."

//Mime's Hardsuit
/obj/item/clothing/head/helmet/space/mime
	name = "mime hardsuit helmet"
	cases = list("шлем скафандра мима", "шлема скафандра мима", "шлему скафандра мима", "шлем скафандра мима", "шлемом скафандра мима", "шлеме скафандра мима")
	gender = MALE
	desc = "Шлем скафандра, созданный специально для мима."
	icon_state = "mim"
	item_state = "mim"

/obj/item/clothing/suit/space/mime
	name = "mime hardsuit"
	cases = list("скафандр мима", "скафандра мима", "скафандру мима", "скафандр мима", "скафандром мима", "скафандре мима")
	gender = MALE
	desc = "Скафандр, созданный специально для мима."
	icon_state = "mime"
	item_state = "mime"
	allowed = list(/obj/item/weapon/tank)

/obj/item/clothing/head/helmet/space/clown
	name = "clown hardsuit helmet"
	cases = list("шлем скафандра клоуна", "шлема скафандра клоуна", "шлему скафандра клоуна", "шлем скафандра клоуна", "шлемом скафандра клоуна", "шлеме скафандра клоуна")
	gender = MALE
	desc = "Шлем скафандра, созданный специально для клоуна. КОСМОХОНК!"
	icon_state = "kluwne"
	item_state = "kluwne"

/obj/item/clothing/suit/space/clown
	name = "clown hardsuit"
	cases = list("скафандр клоуна", "скафандра клоуна", "скафандру клоуна", "скафандр клоуна", "скафандром клоуна", "скафандре клоуна")
	gender = MALE
	desc = "Скафандр, созданный специально для клоуна. КОСМОХОНК!"
	icon_state = "clowan"
	item_state = "clowan"
	allowed = list(/obj/item/weapon/tank)
