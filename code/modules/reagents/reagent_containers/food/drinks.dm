////////////////////////////////////////////////////////////////////////////////
/// Drinks.
////////////////////////////////////////////////////////////////////////////////
/obj/item/weapon/reagent_containers/food/drinks
	name = "drink"
	desc = "Вкусно!"
	icon = 'icons/obj/drinks.dmi'
	icon_state = null
	flags = OPENCONTAINER
	var/gulp_size = 5
	possible_transfer_amounts = list(5,10,25)
	volume = 50

/obj/item/weapon/reagent_containers/food/drinks/atom_init()
	. = ..()
	if(is_open_container())
		verbs += /obj/item/weapon/reagent_containers/food/drinks/proc/gulp_whole

/obj/item/weapon/reagent_containers/food/drinks/on_reagent_change()
	if (gulp_size < 5)
		gulp_size = 5
	else
		gulp_size = max(round(reagents.total_volume / 5), 5)

/obj/item/weapon/reagent_containers/food/drinks/attack_self(mob/user)
	return

/obj/item/weapon/reagent_containers/food/drinks/attack(mob/living/M, mob/user, def_zone)
	if (!is_open_container())
		return 0

	if(reagents.total_volume <= 0)
		to_chat(user, "<span class='warning'>None of [src] left, oh no!</span>")
		return 0

	if(!CanEat(user, M, src, "drink"))
		return

	var/fillevel = gulp_size

	if(M == user)
		if(user.a_intent != INTENT_HELP && user.a_intent != INTENT_HARM)
			gulp_whole()
			return

		if(isliving(M))
			var/mob/living/L = M
			if(taste)
				L.taste_reagents(reagents)
		to_chat(M, "<span class='notice'>You swallow a gulp of [src].</span>")
		if(reagents.total_volume)
			reagents.trans_to_ingest(M, gulp_size)

		playsound(M, 'sound/items/drink.ogg', VOL_EFFECTS_MASTER, rand(10, 50))
		update_icon()
		return 1
	else
		M.visible_message("<span class='rose'>[user] attempts to feed [M] [src].</span>", \
						"<span class='warning'><B>[user]</B> attempts to feed you <B>[src]</B>.</span>")
		if(!do_mob(user, M))
			return
		M.visible_message("<span class='rose'>[user] feeds [M] [src].</span>", \
						"<span class='warning'><B>[user]</B> feeds you <B>[src]</B>.</span>")

		M.log_combat(user, "fed [name], reagents: [reagentlist(src)] (INTENT: [uppertext(user.a_intent)])")

		if(reagents.total_volume)
			reagents.trans_to_ingest(M, gulp_size)

		if(isrobot(user)) //Cyborg modules that include drinks automatically refill themselves, but drain the borg's cell
			var/mob/living/silicon/robot/bro = user
			bro.cell.use(30)
			var/refill = reagents.get_master_reagent_id()
			addtimer(CALLBACK(reagents, TYPE_PROC_REF(/datum/reagents, add_reagent), refill, fillevel), 600)

		playsound(M, 'sound/items/drink.ogg', VOL_EFFECTS_MASTER, rand(10, 50))
		update_icon()
		return 1

/obj/item/weapon/reagent_containers/food/drinks/afterattack(atom/target, mob/user, proximity, params)
	if(!proximity)
		return

	if (!is_open_container())
		to_chat(user, "<span class='notice'>You need to open [src]!</span>")
		return

	if(istype(target, /obj/structure/reagent_dispensers)) //A dispenser. Transfer FROM it TO us.
		var/obj/structure/reagent_dispensers/RD = target

		if(!RD.reagents.total_volume)
			to_chat(user, "<span class='warning'>[RD] is empty.</span>")
			return
		if (!reagents.maximum_volume) // Locked or broken container
			to_chat(user, "<span class='warning'> [src] can't hold this.</span>")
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
		if(!target.reagents.maximum_volume)
			to_chat(user, "<span class='warning'> [target] can't hold this.</span>")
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

/obj/item/weapon/reagent_containers/food/drinks/proc/refill_by_borg(user, refill, trans)
	reagents.add_reagent(refill, trans)
	to_chat(user, "Cyborg [src] refilled.")
	update_icon()

/obj/item/weapon/reagent_containers/food/drinks/examine(mob/user)
	..()
	if(src in user)
		if(!reagents || reagents.total_volume==0)
			to_chat(user, "<span class='notice'>\The [src] is empty!</span>")
		else if (reagents.total_volume<=src.volume/4)
			to_chat(user, "<span class='notice'>\The [src] is almost empty!</span>")
		else if (reagents.total_volume<=src.volume*0.66)
			to_chat(user, "<span class='notice'>\The [src] is half full!</span>")
		else if (reagents.total_volume<=src.volume*0.90)
			to_chat(user, "<span class='notice'>\The [src] is almost full!</span>")
		else
			to_chat(user, "<span class='notice'>\The [src] is full!</span>")

/obj/item/weapon/reagent_containers/food/drinks/proc/gulp_whole()
	set category = "Object"
	set name = "Gulp Down"
	set src in view(1)

	if(usr.incapacitated())
		return

	if(!is_open_container())
		to_chat(usr, "<span class='notice'>You need to open [src]!</span>")
		return

	usr.visible_message("<span class='notice'>[usr] prepares to gulp down [src].</span>", "<span class='notice'>You prepare to gulp down [src].</span>")

	if(!CanEat(usr, usr, src, eatverb="gulp"))
		return

	if(!do_after(usr, reagents.total_volume, target=src, can_move=FALSE))
		usr.visible_message("<span class='warning'>[usr] splashed the [src] all over!</span>", "<span class='warning'>You splashed the [src] all over!</span>")
		reagents.standard_splash(loc, user=usr)
		return

	if(!CanEat(usr, usr, src, eatverb="gulp"))
		return

	if(taste && isliving(usr))
		var/mob/living/L = usr
		L.taste_reagents(reagents)

	usr.visible_message("<span class='notice'>[usr] gulped down the whole [src]!</span>", "<span class='notice'>You gulped down the whole [src]!</span>")
	reagents.trans_to_ingest(usr, reagents.total_volume)
	playsound(usr, 'sound/items/drink.ogg', VOL_EFFECTS_MASTER, rand(15, 55))

////////////////////////////////////////////////////////////////////////////////
/// Drinks. END
////////////////////////////////////////////////////////////////////////////////

/obj/item/weapon/reagent_containers/food/drinks/golden_cup
	desc = "Золотой кубок."
	name = "golden cup"
	cases = list("золотой кубок", "золотого кубка", "золотому кубку", "золотой кубок", "золотым кубком", "золотом кубке")
	gender = MALE
	icon_state = "golden_cup"
	item_state = "" //nope :(
	w_class = SIZE_NORMAL
	force = 14
	throwforce = 10
	amount_per_transfer_from_this = 20
	possible_transfer_amounts = null
	volume = 150
	flags = CONDUCT | OPENCONTAINER

/obj/item/weapon/reagent_containers/food/drinks/golden_cup/tournament_26_06_2011
	desc = "Золотой кубок. Будет вручён победителю турнира 26 июня, и имя победителя будет выгравировано на нём."


///////////////////////////////////////////////Drinks
//Notes by Darem: Drinks are simply containers that start preloaded. Unlike condiments, the contents can be ingested directly
//	rather then having to add it to something else first. They should only contain liquids. They have a default container size of 50.
//	Formatting is the same as food.

/obj/item/weapon/reagent_containers/food/drinks/milk
	name = "Space Milk"
	cases = list("космическое молоко", "космического молока", "космическому молоку", "космическое молоко", "космическим молоком", "космическом молоке")
	gender = NEUTER
	desc = "Это молоко. Белая и питательная вкуснятина!"
	icon_state = "milk"
	item_state = "carton"
	list_reagents = list("milk" = 50)

/obj/item/weapon/reagent_containers/food/drinks/milk/update_icon()
	if(!reagents.total_volume)
		icon_state = "milk_empty"
	else
		icon_state = "milk"

/obj/item/weapon/reagent_containers/food/drinks/milk/on_reagent_change()
	update_icon()

/* Flour is no longer a reagent
/obj/item/weapon/reagent_containers/food/drinks/flour
	name = "flour sack"
	desc = "A big bag of flour. Good for baking!"
	icon = 'icons/obj/food.dmi'
	icon_state = "flour"
	item_state = "flour"

/obj/item/weapon/reagent_containers/food/drinks/flour/atom_init()
	. = ..()
	reagents.add_reagent("flour", 30)
	pixel_x = rand(-10.0, 10)
	pixel_y = rand(-10.0, 10)
*/

/obj/item/weapon/reagent_containers/food/drinks/soymilk
	name = "SoyMilk"
	cases = list("соевое молоко", "соевого молока", "соевому молоку", "соевое молоко", "соевым молоком", "соевом молоке")
	gender = NEUTER
	desc = "Это соевое молоко. Белая и питательная вкуснятина!"
	icon_state = "soymilk"
	item_state = "carton"
	list_reagents = list("soymilk" = 50)

/obj/item/weapon/reagent_containers/food/drinks/soymilk/update_icon()
	if(!reagents.total_volume)
		icon_state = "soymilk_empty"
	else
		icon_state = "soymilk"

/obj/item/weapon/reagent_containers/food/drinks/soymilk/on_reagent_change()
	update_icon()

/obj/item/weapon/reagent_containers/food/drinks/coffee
	name = "Robust Coffee"
	cases = list("крепкий кофе", "крепкого кофе", "крепкому кофе", "крепкий кофе", "крепким кофе", "крепком кофе")
	gender = MALE
	desc = "Осторожно, напиток, которым вы собираетесь насладиться, чрезвычайно горячий."
	icon_state = "coffee"
	list_reagents = list("coffee" = 30)

/obj/item/weapon/reagent_containers/food/drinks/coffee/update_icon()
	if(!reagents.total_volume)
		icon_state = "coffee_empty"
	else
		icon_state = "coffee"

/obj/item/weapon/reagent_containers/food/drinks/tea
	name = "Duke Purple Tea"
	cases = list("чай «Герцог Пёрпл»", "чая «Герцог Пёрпл»", "чаю «Герцог Пёрпл»", "чай «Герцог Пёрпл»", "чаем «Герцог Пёрпл»", "чае «Герцог Пёрпл»")
	gender = MALE
	desc = "Оскорбление герцога Пёрпла — это оскорбление Космической Королевы! Любой настоящий джентльмен вызовет вас на дуэль, если вы опорочите этот чай."
	icon_state = "teacup"
	item_state = "coffee"
	list_reagents = list("tea" = 30)

/obj/item/weapon/reagent_containers/food/drinks/tea/atom_init()
	. = ..()
	pixel_y = rand(0, 20)       // the teacup is very low on the 32x32 grid so if it's -y then it clips into the tile below it.

/obj/item/weapon/reagent_containers/food/drinks/ice
	name = "Ice Cup"
	cases = list("стаканчик льда", "стаканчика льда", "стаканчику льда", "стаканчик льда", "стаканчиком льда", "стаканчике льда")
	gender = MALE
	desc = "Осторожно, холодный лёд — не грызите."
	icon_state = "coffee"
	list_reagents = list("ice" = 30)

/obj/item/weapon/reagent_containers/food/drinks/h_chocolate
	name = "Dutch Hot Coco"
	cases = list("голландский горячий шоколад", "голландского горячего шоколада", "голландскому горячему шоколаду", "голландский горячий шоколад", "голландским горячим шоколадом", "голландском горячем шоколаде")
	gender = MALE
	desc = "Сделано в космической Южной Америке."
	icon_state = "hot_coco"
	item_state = "coffee"
	list_reagents = list("hot_coco" = 30)

/obj/item/weapon/reagent_containers/food/drinks/h_chocolate/update_icon()
	if(!reagents.total_volume)
		icon_state = "hot_coco_empty"
	else
		icon_state = "hot_coco"

/obj/item/weapon/reagent_containers/food/drinks/dry_ramen
	name = "Dosi Ramen"
	cases = list("лапша «Доси Рамен»", "лапши «Доси Рамен»", "лапше «Доси Рамен»", "лапшу «Доси Рамен»", "лапшой «Доси Рамен»", "лапше «Доси Рамен»")
	gender = FEMALE
	desc = "Просто добавьте 10 мл воды — саморазогревается! Самая дешёвая и популярная лапша в космосе. Классический рамен со вкусом курицы." // Now this is a reference not to original ramen.
	icon_state = "ramen"
	list_reagents = list("dry_ramen" = 30)
	flags = 0 // Default - closed container

/obj/item/weapon/reagent_containers/food/drinks/dry_ramen/update_icon()
	if(!is_open_container())
		icon_state = initial(icon_state)
	else if(!reagents.total_volume)
		icon_state = "ramen_empty"
	else
		icon_state = "ramen_open"

/obj/item/weapon/reagent_containers/food/drinks/dry_ramen/on_reagent_change()
	// Don't trust total_volume before all reactions end
	if(!reagents.total_volume && !reagents.is_reaction_in_proccessing())
		// Ramen can't be refilled. We have only one icon for content of ramen container and it's dohi ramen
		// If ramen container empty and no reaction proccessing - remove volume
		// Locking container return it to initial state and show message to open the container
		reagents.maximum_volume = 0
		update_icon()
		return
	update_icon()
	..()

/obj/item/weapon/reagent_containers/food/drinks/dry_ramen/attack_self(mob/user)
	if (!is_open_container())
		flags |= OPENCONTAINER
		verbs += /obj/item/weapon/reagent_containers/food/drinks/proc/gulp_whole
		playsound(src, 'sound/items/crumple.ogg', VOL_EFFECTS_MASTER, rand(10, 50))
		to_chat(user, "<span class='notice'>You open the [src].</span>")
		update_icon()

/obj/item/weapon/reagent_containers/food/drinks/dry_ramen/hell_ramen
	name = "Dosi Ramen (Spicy)"
	cases = list("острая лапша «Доси Рамен»", "острой лапши «Доси Рамен»", "острой лапше «Доси Рамен»", "острую лапшу «Доси Рамен»", "острой лапшой «Доси Рамен»", "острой лапше «Доси Рамен»")
	gender = FEMALE
	desc = "Просто добавьте 10 мл воды — саморазогревается! Любимая острая лапша унати. ОСТОРОЖНО: ОЧЕНЬ ОСТРАЯ! НЕ РЕКОМЕНДУЕТСЯ ТАДЖАРАМ!"
	icon_state = "ramen_spicy"
	list_reagents = list("hell_ramen" = 30)

/obj/item/weapon/reagent_containers/food/drinks/sillycup
	name = "Paper Cup"
	cases = list("бумажный стаканчик", "бумажного стаканчика", "бумажному стаканчику", "бумажный стаканчик", "бумажным стаканчиком", "бумажном стаканчике")
	gender = MALE
	desc = "Бумажный стаканчик для воды."
	icon_state = "water_cup_e"
	possible_transfer_amounts = null
	volume = 10

/obj/item/weapon/reagent_containers/food/drinks/sillycup/on_reagent_change()
	if(reagents.total_volume)
		icon_state = "water_cup"
	else
		icon_state = "water_cup_e"

//////////////////////////drinkingglass and shaker//
//Note by Darem: This code handles the mixing of drinks. New drinks go in three places: In Chemistry-Reagents.dm (for the drink
//	itself), in Chemistry-Recipes.dm (for the reaction that changes the components into the drink), and here (for the drinking glass
//	icon states.

/obj/item/weapon/reagent_containers/food/drinks/shaker
	name = "Shaker"
	cases = list("шейкер", "шейкера", "шейкеру", "шейкер", "шейкером", "шейкере")
	gender = MALE
	desc = "Металлический шейкер для смешивания напитков."
	icon_state = "shaker"
	amount_per_transfer_from_this = 10
	volume = 100

/obj/item/weapon/reagent_containers/food/drinks/flask
	name = "Captain's Flask"
	cases = list("фляга Капитана", "фляги Капитана", "фляге Капитана", "флягу Капитана", "флягой Капитана", "фляге Капитана")
	gender = FEMALE
	desc = "Металлическая фляга, принадлежащая Капитану."
	icon_state = "flask"
	volume = 60

/obj/item/weapon/reagent_containers/food/drinks/flask/detflask
	name = "Detective's Flask"
	cases = list("фляга детектива", "фляги детектива", "фляге детектива", "флягу детектива", "флягой детектива", "фляге детектива")
	gender = FEMALE
	desc = "Металлическая фляга с кожаной оплёткой и золотым значком, принадлежащая детективу."
	icon_state = "detflask"
	volume = 60

/obj/item/weapon/reagent_containers/food/drinks/flask/barflask
	name = "flask"
	cases = list("фляга", "фляги", "фляге", "флягу", "флягой", "фляге")
	gender = FEMALE
	desc = "Для тех, кому лень торчать в баре, чтобы выпить."
	icon_state = "barflask"
	volume = 60

/obj/item/weapon/reagent_containers/food/drinks/flask/vacuumflask
	name = "vacuum flask"
	cases = list("термос", "термоса", "термосу", "термос", "термосом", "термосе")
	gender = MALE
	desc = "Сохраняет ваши напитки идеальной температуры с 1892 года."
	icon_state = "vacuumflask"
	volume = 60

/obj/item/weapon/reagent_containers/food/drinks/britcup
	name = "cup"
	cases = list("кружка", "кружки", "кружке", "кружку", "кружкой", "кружке")
	gender = FEMALE
	desc = "Кружка с изображением британского флага."
	icon_state = "britcup"
	volume = 30
