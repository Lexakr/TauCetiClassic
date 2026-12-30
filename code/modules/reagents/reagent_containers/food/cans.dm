/obj/item/weapon/reagent_containers/food/drinks/cans
	name = "soda can"
	cases = list("банка газировки", "банки газировки", "банке газировки", "банку газировки", "банкой газировки", "банке газировки")
	gender = FEMALE
	var/canopened = FALSE

/obj/item/weapon/reagent_containers/food/drinks/cans/atom_init()
	. = ..()

	if(!canopened)
		flags &= ~OPENCONTAINER
		verbs -= /obj/item/weapon/reagent_containers/food/drinks/proc/gulp_whole

/obj/item/weapon/reagent_containers/food/drinks/cans/update_world_icon()
	. = ..()

	if(flags_2 & IN_INVENTORY || flags_2 & IN_STORAGE)
		update_icon()
	else
		cut_overlays()


/obj/item/weapon/reagent_containers/food/drinks/cans/update_icon()
	. = ..()
	if(canopened)
		add_overlay(image(icon_state, "can_open"))

	var/datum/reagents/R = src.reagents
	if(!R?.total_volume)
		item_state_world = "[initial(item_state_world)]_empty"
	else
		item_state_world = initial(item_state_world)


/obj/item/weapon/reagent_containers/food/drinks/cans/attack_self(mob/user)
	if (!canopened)
		playsound(src, pick(SOUNDIN_CAN_OPEN), VOL_EFFECTS_MASTER, rand(10, 50))
		to_chat(user, "<span class='notice'>You open the drink with an audible pop!</span>")
		flags |= OPENCONTAINER
		verbs += /obj/item/weapon/reagent_containers/food/drinks/proc/gulp_whole
		canopened = TRUE
		update_icon()
	else
		return

/obj/item/weapon/reagent_containers/food/drinks/cans/attack(mob/living/M, mob/user, def_zone)
	if(!CanEat(user, M, src, "drink")) return

	if (!canopened)
		to_chat(user, "<span class='notice'>You need to open the drink!</span>")
		return
	var/datum/reagents/R = src.reagents
	var/fillevel = gulp_size

	if(!R.total_volume || !R)
		to_chat(user, "<span class='warning'>None of [src] left, oh no!</span>")
		update_icon()
		return 0

	if(M == user)
		if(isliving(M))
			var/mob/living/L = M
			if(taste)
				L.taste_reagents(src.reagents)
		to_chat(M, "<span class='notice'>You swallow a gulp of [src].</span>")
		if(reagents.total_volume)
			reagents.trans_to_ingest(M, gulp_size)

		update_icon()
		playsound(M, 'sound/items/drink.ogg', VOL_EFFECTS_MASTER, rand(10, 50))
		return 1
	else if (!canopened)
		to_chat(user, "<span class='notice'> You need to open the drink!</span>")
		return

	else
		M.visible_message("<span class='rose'>[user] attempts to feed [M] [src].</span>", \
						"<span class='warning'><B>[user]</B> attempts to feed you <B>[src]</B>.</span>")
		if(!do_mob(user, M)) return
		M.visible_message("<span class='rose'>[user] feeds [M] [src].</span>", \
						"<span class='warning'><B>[user]</B> feeds you <B>[src]</B>.</span>")

		M.log_combat(user, "fed [name], reagents: [reagentlist(src)] (INTENT: [uppertext(user.a_intent)])")

		if(reagents.total_volume)
			reagents.trans_to_ingest(M, gulp_size)

		if(isrobot(user)) //Cyborg modules that include drinks automatically refill themselves, but drain the borg's cell
			var/mob/living/silicon/robot/bro = user
			bro.cell.use(30)
			var/refill = R.get_master_reagent_id()
			addtimer(CALLBACK(R, TYPE_PROC_REF(/datum/reagents, add_reagent), refill, fillevel), 600)
		update_icon()
		playsound(M, 'sound/items/drink.ogg', VOL_EFFECTS_MASTER, rand(10, 50))
		return 1

/obj/item/weapon/reagent_containers/food/drinks/cans/afterattack(atom/target, mob/user, proximity, params)
	if(!proximity) return
	update_icon()
	if (!is_open_container())
		to_chat(user, "<span class='notice'>You need to open [src]!</span>")
		return
	if(istype(target, /obj/structure/reagent_dispensers)) //A dispenser. Transfer FROM it TO us.
		var/obj/structure/reagent_dispensers/RD = target
		if(!RD.reagents.total_volume)
			to_chat(user, "<span class='warning'>[RD] is empty.</span>")
			return

		if(reagents.total_volume >= reagents.maximum_volume)
			to_chat(user, "<span class='warning'>[src] is full.</span>")
			return

		var/trans = RD.reagents.trans_to(src, RD.amount_per_transfer_from_this)
		to_chat(user, "<span class='notice'>You fill [src] with [trans] units of the contents of [target].</span>")

	else if(target.is_open_container()) //Something like a glass. Player probably wants to transfer TO it.
		if(!reagents.total_volume)
			to_chat(user, "<span class='warning'>[src] is empty.</span>")
			return

		if(target.reagents.total_volume >= target.reagents.maximum_volume)
			to_chat(user, "<span class='warning'>[target] is full.</span>")
			return

		var/datum/reagent/refill
		var/datum/reagent/refillName
		if(isrobot(user))
			refill = reagents.get_master_reagent_id()
			refillName = reagents.get_master_reagent_name()

		var/trans = reagents.trans_to(target, amount_per_transfer_from_this)
		to_chat(user, "<span class='notice'>You transfer [trans] units of the solution to [target].</span>")

		if(isrobot(user)) //Cyborg modules that include drinks automatically refill themselves, but drain the borg's cell
			var/mob/living/silicon/robot/bro = user
			var/chargeAmount = max(30,4*trans)
			bro.cell.use(chargeAmount)
			to_chat(user, "Now synthesizing [trans] units of [refillName]...")
			addtimer(CALLBACK(src, PROC_REF(refill_by_borg), user, refill, trans), 300)

	else if((user.a_intent == INTENT_HARM) && reagents.total_volume && istype(target, /turf/simulated))
		to_chat(user, "<span class = 'notice'>You splash the solution onto [target].</span>")
		reagents.standard_splash(target, user=user)
		update_icon()

//DRINKS

/obj/item/weapon/reagent_containers/food/drinks/cans/cola
	name = "Space Cola"
	cases = list("космическая кола", "космической колы", "космической коле", "космическую колу", "космической колой", "космической коле")
	gender = FEMALE
	desc = "Кола. В космосе."
	icon_state = "cola"
	item_state_inventory = "cola"
	item_state_world = "cola_w"
	list_reagents = list("cola" = 30)

/obj/item/weapon/reagent_containers/food/drinks/cans/brepsi
	name = "Brepsi"
	cases = list("брепси", "брепси", "брепси", "брепси", "брепси", "брепси")
	gender = FEMALE
	desc = "Три или четыре глотка абсолютно освежающего напитка."
	icon_state = "brepsi"
	item_state_inventory = "brepsi"
	item_state_world = "brepsi_w"
	list_reagents = list("cola" = 30)

/obj/item/weapon/reagent_containers/food/drinks/cans/space_mountain_wind
	name = "Space Mountain Wind"
	cases = list("космический горный ветер", "космического горного ветра", "космическому горному ветру", "космический горный ветер", "космическим горным ветром", "космическом горном ветре")
	gender = MALE
	desc = "Продувает вас насквозь, словно космический ветер."
	icon_state = "space_mountain_wind"
	item_state_inventory = "space_mountain_wind"
	item_state_world = "space_mountain_wind_w"
	list_reagents = list("spacemountainwind" = 30)

/obj/item/weapon/reagent_containers/food/drinks/cans/thirteenloko
	name = "Thirteen Loko"
	cases = list("тринадцать локо", "тринадцать локо", "тринадцать локо", "тринадцать локо", "тринадцать локо", "тринадцать локо")
	gender = MALE
	desc = "Главный врач предупреждает экипаж, что употребление «Тринадцать локо» может привести к судорогам, слепоте, опьянению или даже смерти. Пожалуйста, пейте ответственно."
	icon_state = "thirteen_loko"
	item_state_inventory = "thirteen_loko"
	item_state_world = "thirteen_loko_w"
	list_reagents = list("thirteenloko" = 30)

/obj/item/weapon/reagent_containers/food/drinks/cans/dr_gibb
	name = "Dr. Gibb"
	cases = list("доктор Гибб", "доктора Гибба", "доктору Гиббу", "доктора Гибба", "доктором Гиббом", "докторе Гиббе")
	gender = MALE
	desc = "Восхитительное сочетание 42 различных вкусов."
	icon_state = "dr_gibb"
	item_state_inventory = "dr_gibb"
	item_state_world = "dr_gibb_w"
	list_reagents = list("dr_gibb" = 30)

/obj/item/weapon/reagent_containers/food/drinks/cans/starkist
	name = "Star-kist"
	cases = list("стар-кист", "стар-киста", "стар-кисту", "стар-кист", "стар-кистом", "стар-кисте")
	gender = MALE
	desc = "Вкус звезды в жидкой форме. И, кажется, немного тунца..?"
	icon_state = "starkist"
	item_state_inventory = "starkist"
	item_state_world = "starkist_w"
	list_reagents = list("sodawater" = 15, "orangejuice" = 15)

/obj/item/weapon/reagent_containers/food/drinks/cans/space_up
	name  = "Space-Up"
	cases = list("спейс-ап", "спейс-апа", "спейс-апу", "спейс-ап", "спейс-апом", "спейс-апе")
	gender = MALE
	desc  = "На вкус как разгерметизация прямо во рту."
	icon_state = "space-up"
	item_state_inventory = "space-up"
	item_state_world = "space-up_w"
	list_reagents = list("space_up" = 30)

/obj/item/weapon/reagent_containers/food/drinks/cans/lemon_lime
	name = "Lemon-Lime"
	cases = list("лимон-лайм", "лимон-лайма", "лимон-лайму", "лимон-лайм", "лимон-лаймом", "лимон-лайме")
	gender = MALE
	desc = "Вы хотели АПЕЛЬСИН. Он выдал вам лимон-лайм."
	icon_state = "lemon-lime"
	item_state_inventory = "lemon-lime"
	item_state_world = "lemon-lime_w"
	list_reagents = list("lemon_lime" = 30)

/obj/item/weapon/reagent_containers/food/drinks/cans/iced_tea
	name = "Vrisk Serket Iced Tea"
	cases = list("холодный чай «Вриск Серкет»", "холодного чая «Вриск Серкет»", "холодному чаю «Вриск Серкет»", "холодный чай «Вриск Серкет»", "холодным чаем «Вриск Серкет»", "холодном чае «Вриск Серкет»")
	gender = MALE
	desc = "Этот сладкий, освежающий вкус юга Земли. Он ведь оттуда, правда? С юга Земли?"
	icon_state = "ice_tea_can"
	item_state_inventory = "ice_tea_can"
	item_state_world = "ice_tea_can_w"
	list_reagents = list("icetea" = 30)

/obj/item/weapon/reagent_containers/food/drinks/cans/grape_juice
	name = "Grapel Juice"
	cases = list("виноградный сок «Grapel»", "виноградного сока «Grapel»", "виноградному соку «Grapel»", "виноградный сок «Grapel»", "виноградным соком «Grapel»", "виноградном соке «Grapel»")
	gender = MALE
	desc = "500 страниц правил о том, как правильно вступать в бой с этим соком!"
	icon_state = "purple_can"
	item_state_inventory = "purple_can"
	item_state_world = "purple_can_w"
	list_reagents = list("grapejuice" = 30)

/obj/item/weapon/reagent_containers/food/drinks/cans/tonic
	name = "T-Borg's Tonic Water"
	cases = list("тоник «Т-Борг»", "тоника «Т-Борг»", "тонику «Т-Борг»", "тоник «Т-Борг»", "тоником «Т-Борг»", "тонике «Т-Борг»")
	gender = MALE
	desc = "У хинина странный вкус, но по крайней мере он спасёт от космической малярии."
	icon_state = "tonic"
	item_state_inventory = "tonic"
	item_state_world = "tonic_w"
	list_reagents = list("tonic" = 50)

/obj/item/weapon/reagent_containers/food/drinks/cans/sodawater
	name = "Soda Water"
	cases = list("содовая", "содовой", "содовой", "содовую", "содовой", "содовой")
	gender = FEMALE
	desc = "Банка содовой. Более освежающая двоюродная сестра обычной воды."
	icon_state = "sodawater"
	item_state_inventory = "sodawater"
	item_state_world = "sodawater_w"
	list_reagents = list("sodawater" = 50)

/obj/item/weapon/reagent_containers/food/drinks/cans/waterbottle
	name = "Bottled Water"
	cases = list("бутылка воды", "бутылки воды", "бутылке воды", "бутылку воды", "бутылкой воды", "бутылке воды")
	gender = FEMALE
	desc = "Завезена в торговые автоматы по просьбе скреллов. Эта вода добыта прямо с полюсов Марса."
	icon_state  = "waterbottle"
	list_reagents = list("water" = 30)

///chem list, minus foods/drinks/base chems/paint and special chems, only for waterbottle/relic
#define RELIC_WATER_CHEM_LIST list(\
	"stoxin2", "inaprovaline", "ryetalyn", "paracetamol", "tramadol", "oxycodone", "sterilizine", "leporazine",\
	"kelotane", "dermaline", "dexalin", "dextromethorphan", "dexalinp", "tricordrazine", "anti_toxin", "thermopsis",\
	"synaptizine", "hyronalin", "arithrazine", "alkysine", "imidazoline", "aurisine", "peridaxon", "kyphotorin",\
	"bicaridine", "cryoxadone", "clonexadone", "rezadone", "spaceacillin", "ethylredoxrazine",\
	"vitamin", "lipozine", "stimulants", "nanocalcium", "toxin", "amatoxin", "mutagen", "phoron", "lexorin",\
	"slimejelly", "cyanide", "minttoxin", "carpotoxin", "zombiepowder", "mindbreaker", "plantbgone", "stoxin",\
	"chloralhydrate", "potassium_chloride", "potassium_chlorophoride", "beer2", "mutetoxin", "sacid", "pacid",\
	"alphaamanitin", "aflatoxin", "chefspecial", "dioxin", "mulligan", "mutationtoxin", "amutationtoxin", "space_drugs",\
	"serotrotium", "cryptobiolin", "impedrezene", "ectoplasm", "methylphenidate", "methylphenidate", "citalopram",\
	"citalopram", "paroxetine", "paroxetine", "lube", "plasticide", "glycerol", "nitroglycerin",\
	"thermite", "virusfood", "fuel", "cleaner", "fluorosurfactant", "foaming_agent", "nicotine",\
	"ammonia", "glue", "diethylamine", "luminophore", "nanites2", "nanobots", "mednanobots", "ectoplasm")

/obj/item/weapon/reagent_containers/food/drinks/cans/waterbottle/relic
	desc = "Бутылка воды, наполненная неизвестными жидкостями. Кажется, она излучает какую-то энергию."
	list_reagents = list()

/obj/item/weapon/reagent_containers/food/drinks/cans/waterbottle/relic/atom_init()
	var/reagents = volume
	while(reagents)
		var/newreagent = rand(1, min(reagents, 30))
		list_reagents += list(pick(RELIC_WATER_CHEM_LIST) = newreagent)
		reagents -= newreagent
	. = ..()

#undef RELIC_WATER_CHEM_LIST
