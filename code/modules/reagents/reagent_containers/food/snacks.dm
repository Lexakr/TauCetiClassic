//Food items that are eaten normally and don't leave anything behind.
/obj/item/weapon/reagent_containers/food/snacks
	var/eat_sound = 'sound/items/eatfood.ogg'
	name = "snack"
	desc = "Yummy!"
	icon = 'icons/obj/food.dmi'
	icon_state = null
	var/food_type = TASTY_FOOD
	var/food_moodlet = /datum/mood_event/tasty_food
	var/bitesize = 1
	var/bitecount = 0
	var/trash = null
	var/slice_path
	var/slices_num
	var/deepfried = 0
	var/cookingProgress = 0
	var/cookingThreshold = 50
	var/fire_act_result = /obj/item/weapon/reagent_containers/food/snacks/badrecipe
	//Placeholder for effect that trigger on eating that aren't tied to reagents.
/obj/item/weapon/reagent_containers/food/snacks/proc/On_Consume(mob/M, silent = FALSE)
	if(!usr)	return
	if(isliving(M))
		var/mob/living/L = M
		if(taste)
			L.taste_reagents(reagents)
	if(HAS_TRAIT(src, TRAIT_XENO_FUR))
		var/mob/living/carbon/human/H = M
		if(istype(H) && !H.species.flags[FUR])
			if(prob(50) && SEND_SIGNAL(H, COMSIG_ADD_MOOD_EVENT, "nasty_throat_feel", /datum/mood_event/nasty_throat_feel))
				to_chat(H, "<span class='warning'>You feel like something enveloping in your throat...</span>")
	if(!reagents.total_volume)
		if(!silent)
			M.visible_message("<span class='notice'>[M] finishes eating \the [src].</span>", "<span class='notice'>You finish eating \the [src].</span>")
		if(food_type)
			SEND_SIGNAL(M, COMSIG_ADD_MOOD_EVENT, "food_type", food_moodlet)
		SSStatistics.score.foodeaten++
		usr.drop_from_inventory(src)	//so icons update :[

		if(trash)
			if(ispath(trash,/obj/item))
				var/obj/item/TrashItem = new trash(usr)
				usr.put_in_hands(TrashItem)
			else if(isitem(trash))
				usr.put_in_hands(trash)
		qdel(src)
	return

/obj/item/weapon/reagent_containers/food/snacks/attack_self(mob/user)
	return

/obj/item/weapon/reagent_containers/food/snacks/attack(mob/living/M, mob/user, def_zone, silent = FALSE)
	if(!reagents || !reagents.total_volume)				//Shouldn't be needed but it checks to see if it has anything left in it.
		to_chat(user, "<span class='rose'>None of [src] left, oh no!</span>")
		M.drop_from_inventory(src)	//so icons update :[
		qdel(src)
		return FALSE

	if(!CanEat(user, M, src, "eat"))
		return	//tc code

	if(iscarbon(M))
		var/mob/living/carbon/C = M
		var/fullness = C.get_satiation()
		if(C == user) // If you're eating it yourself
			if(HAS_TRAIT(C, TRAIT_PICKY_EATER) && src.food_type != VERY_TASTY_FOOD)
				to_chat(C, "<span class='rose'>You can't eat this horrible, nasty and cheap food!</span>")
				return FALSE
			else if(fullness > (NUTRITION_LEVEL_FAT * (1 + M.overeatduration / 2000) + 100)) // The more you eat - the more you can eat
				to_chat(C, "<span class='rose'>You cannot force any more of [src] to go down your throat.</span>")
				return FALSE
			else if(fullness > NUTRITION_LEVEL_NORMAL)
				to_chat(C, "<span class='notice'>You unwillingly chew a bit of [src].</span>")
			else if(fullness > NUTRITION_LEVEL_FED)
				to_chat(C, "<span class='notice'>You take a bite of [src].</span>")
			else if(fullness > NUTRITION_LEVEL_HUNGRY)
				to_chat(C, "<span class='notice'>You hungrily begin to eat [src].</span>")
			else
				to_chat(C, "<span class='rose'>You hungrily chew out a piece of [src] and gobble it!</span>")

		else
			if(!isslime(M))		//If you're feeding it to someone else.

				if (fullness <= (550 * (1 + M.overeatduration / 1000)))
					M.visible_message("<span class='rose'>[user] attempts to feed [M] [src].</span>", \
						"<span class='warning'><B>[user]</B> attempts to feed you <B>[src]</B>.</span>")
				else
					user.visible_message("<span class='rose'>[user] cannot force anymore of [src] down [M]'s throat.</span>")
					return

				if(!do_mob(user, M)) return

				M.log_combat(user, "fed [name], reagents: [reagentlist(src)] (INTENT: [uppertext(user.a_intent)])")

				M.visible_message("<span class='rose'>[user] feeds [M] [src].</span>", \
						"<span class='warning'><B>[user]</B> feeds you <B>[src]</B>.</span>")

			else
				to_chat(user, "This creature does not seem to have a mouth!</span>")
				return


		if(reagents)								//Handle ingestion of the reagent.
			playsound(M, eat_sound, VOL_EFFECTS_MASTER, rand(20, 50))
			if(reagents.total_volume)
				if(reagents.total_volume > bitesize)
					/*
					 * I totally cannot understand what this code supposed to do.
					 * Right now every snack consumes in 2 bites, my popcorn does not work right, so I simplify it. -- rastaf0
					var/temp_bitesize =  max(reagents.total_volume /2, bitesize)
					reagents.trans_to(M, temp_bitesize)
					*/
					reagents.trans_to_ingest(M, bitesize)
				else
					reagents.trans_to_ingest(M, reagents.total_volume)
				bitecount++
				SEND_SIGNAL(M, COMSIG_HUMAN_ON_CONSUME, src)
				On_Consume(M, silent)
			return TRUE

	return FALSE

/obj/item/weapon/reagent_containers/food/snacks/afterattack(atom/target, mob/user, proximity, params)
	return

/obj/item/weapon/reagent_containers/food/snacks/examine(mob/user)
	..()
	if(src in user)
		if (bitecount == 0)
			return
		else if (bitecount == 1)
			to_chat(user, "<span class='info'>\The [src] was bitten by someone!</span>")
		else if (bitecount <= 3)
			to_chat(user, "<span class='info'>\The [src] was bitten [bitecount] times!</span>")
		else
			to_chat(user, "<span class='info'>\The [src] was bitten multiple times!</span>")

/obj/item/weapon/reagent_containers/food/snacks/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/weapon/storage))
		return ..() // -> item/attackby()

	add_fingerprint(user)
	if(istype(I, /obj/item/weapon/kitchen/utensil))
		var/obj/item/weapon/kitchen/utensil/U = I

		if(U.contents.len >= U.max_contents)
			to_chat(user, "<span class='warning'>You cannot fit anything else on your [U].")
			return

		user.visible_message( \
			"[user] scoops up some [src] with \the [U]!", \
			"<span class='notice'>You scoop up some [src] with \the [U]!</span>" \
		)

		bitecount++
		U.create_food_overlay(filling_color)

		var/obj/item/weapon/reagent_containers/food/snacks/collected = new type
		collected.loc = U
		collected.reagents.remove_any(collected.reagents.total_volume)
		collected.trash = null
		if(reagents.total_volume > bitesize)
			reagents.trans_to(collected, bitesize)
		else
			reagents.trans_to(collected, reagents.total_volume)
			if(trash)
				var/obj/item/TrashItem
				if(ispath(trash,/obj/item))
					TrashItem = new trash(src)
				else if(isitem(trash))
					TrashItem = trash
				TrashItem.forceMove(loc)
			qdel(src)
		return

	try_slice(I, user)

/obj/item/weapon/reagent_containers/food/snacks/Destroy()
	if(contents)
		for(var/atom/movable/something in contents)
			something.loc = get_turf(src)
	return ..()

/obj/item/weapon/reagent_containers/food/snacks/proc/bite_food(mob/user)
	user.do_attack_animation(src)
	user.SetNextMove(CLICK_CD_MELEE)
	if(bitecount == 0 || prob(50))
		user.visible_message("<b>[user]</b> nibbles away at the [src]")
	bitecount++
	if(bitecount >= 5)
		var/sattisfaction_text = pick("burps from enjoyment", "yaps for more", "woofs twice", "looks at the area where the [src] was")
		user.visible_message("<b>[user]</b> [sattisfaction_text]")
		qdel(src)

/obj/item/weapon/reagent_containers/food/snacks/attack_animal(mob/M)
	..()
	if(iscorgi(M))
		bite_food(M)
	else if(ismouse(M))
		var/mob/living/simple_animal/mouse/N = M
		if(M.layer == MOB_LAYER)
			if(N.nutrition < 80)
				N.visible_message("<span class ='notice'><b>[N]</b> nibbles away at [src].</span>", "<span class='notice'>You nibble away at [src].</span>")
				N.health = min(N.health + 1, N.maxHealth)
				N.nutrition += 0.5 * bitesize
				reagents.remove_any(0.5 * bitesize)
			else
				to_chat(N, "<span class='warning'>You are too full to eat any more, greedy little mouse!</span>")
			if(reagents.total_volume <= 0)
				N.visible_message("<span class='notice'><b>[N]</b> just ate \the [src]!</span>", "<span class='notice'>You just ate \the [src], [pick("delicious", "wonderful", "smooth", "disgusting")]!</span>")
				qdel(src)
		else
			to_chat(N, text("<span class='notice'>You are unable to nibble away at \the [src] while being hidden.</span>"))

/obj/item/weapon/reagent_containers/food/snacks/fire_act(datum/gas_mixture/air, exposed_temperature, exposed_volume)
	if(exposed_temperature >= T0C+100)
		cookingProgress++

	if(cookingProgress >= cookingThreshold)
		var/turf/T = get_turf(src)
		var/obj/item/cooking = new fire_act_result(T)
		cooking.pixel_x = pixel_x
		cooking.pixel_y = pixel_y
		qdel(src)

////////////////////////////////////////////////////////////////////////////////
/// FOOD END
////////////////////////////////////////////////////////////////////////////////











//////////////////////////////////////////////////
////////////////////////////////////////////Snacks
//////////////////////////////////////////////////
//Items in the "Snacks" subcategory are food items that people actually eat. The key points are that they are created
//	already filled with reagents and are destroyed when empty. Additionally, they make a "munching" noise when eaten.

//Notes by Darem: Food in the "snacks" subtype can hold a maximum of 50 units Generally speaking, you don't want to go over 40
//	total for the item because you want to leave space for extra condiments. If you want effect besides healing, add a reagent for
//	it. Try to stick to existing reagents when possible (so if you want a stronger healing effect, just use Tricordrazine). On use
//	effect (such as the old officer eating a donut code) requires a unique reagent (unless you can figure out a better way).

//The nutriment reagent and bitesize variable replace the old heal_amt and amount variables. Each unit of nutriment is equal to
//	2 of the old heal_amt variable. Bitesize is the rate at which the reagents are consumed. So if you have 6 nutriment and a
//	bitesize of 2, then it'll take 3 bites to eat. Unlike the old system, the contained reagents are evenly spread among all
//	the bites. No more contained reagents = no more bites.

//Here is an example of the new formatting for anyone who wants to add more food items.
///obj/item/weapon/reagent_containers/food/snacks/xenoburger			//Identification path for the object.
//	name = "Xenoburger"													//Name that displays in the UI.
//	desc = "Smells caustic. Tastes like heresy."						//Duh
//	icon_state = "xburger"												//Refers to an icon in food.dmi
//	New()																//Don't mess with this.
//		..()															//Same here.
//		reagents.add_reagent("xenomicrobes", 10)						//This is what is in the food item. you may copy/paste
//		reagents.add_reagent("nutriment", 2)							//	this line of code for all the contents.
//		bitesize = 3													//This is the amount each bite consumes.




/obj/item/weapon/reagent_containers/food/snacks/aesirsalad
	name = "Aesir salad"
	cases = list("салат асов", "салата асов", "салату асов", "салат асов", "салатом асов", "салате асов")
	gender = MALE
	desc = "Вероятно, слишком невероятен, чтобы смертные могли насладиться им в полной мере."
	icon_state = "aesirsalad"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#468c00"
	bitesize = 3
	list_reagents = list("nutriment" = 8, "doctorsdelight" = 8, "vitamin" = 6)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/khel_tiraza
	name = "Khel`Tiraza"
	cases = list("Кхел'Тираза", "Кхел'Тиразы", "Кхел'Тиразе", "Кхел'Тиразу", "Кхел'Тиразой", "Кхел'Тиразе")
	gender = FEMALE
	desc = "Не знаю, съедобно ли это, но выглядит дорого."
	icon_state = "khel-tiraza"
	item_state_world = "khel-tiraza_world"
	bitesize = 2
	list_reagents = list("nutriment" = 2, "sugar" = 2, "poisonberryjuice" = 10)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/candy
	name = "candy"
	cases = list("конфета", "конфеты", "конфете", "конфету", "конфетой", "конфете")
	gender = FEMALE
	desc = "Нуга — любите вы её или ненавидите."
	filling_color = "#7d5f46"
	bitesize = 2
	list_reagents = list("nutriment" = 1, "sugar" = 3)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food

/obj/item/weapon/reagent_containers/food/snacks/candy/donor
	name = "Donor Candy"
	cases = list("конфета донора", "конфеты донора", "конфете донора", "конфету донора", "конфетой донора", "конфете донора")
	gender = FEMALE
	desc = "Небольшое угощение для доноров крови."
	trash = /obj/item/trash/candy
	bitesize = 5
	list_reagents = list("nutriment" = 10, "sugar" = 3)
	food_type = TASTY_FOOD
	food_moodlet = /datum/mood_event/tasty_food

/obj/item/weapon/reagent_containers/food/snacks/candy_corn
	name = "candy corn"
	cases = list("конфетная кукуруза", "конфетной кукурузы", "конфетной кукурузе", "конфетную кукурузу", "конфетной кукурузой", "конфетной кукурузе")
	gender = FEMALE
	desc = "Горсть конфетной кукурузы. Увы, в шляпу детектива не помещается."
	icon_state = "candy_corn"
	filling_color = "#fffcb0"
	bitesize = 2
	list_reagents = list("nutriment" = 4, "sugar" = 2)

/obj/item/weapon/reagent_containers/food/snacks/chips
	name = "chips"
	cases = list("чипсы", "чипсов", "чипсам", "чипсы", "чипсами", "чипсах")
	gender = PLURAL
	desc = "Хрустяшки «Что-За-Чипсы» от коммандера Райкера."
	eat_sound = 'sound/items/chips_bite.ogg'
	w_class = SIZE_MIDGET
	icon_state = "chips-1"
	filling_color = "#e8c31e"
	bitesize = 2
	list_reagents = list("nutriment"= 1, "sodiumchloride" = 1)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food

/obj/item/weapon/reagent_containers/food/snacks/chips/atom_init()
	. = ..()
	icon_state = "chips-[pick("1", "2", "3", "4")]"

/obj/item/weapon/reagent_containers/food/snacks/cookie
	name = "cookie"
	cases = list("печенье", "печенья", "печенью", "печенье", "печеньем", "печенье")
	gender = NEUTER
	desc = "ПЕЧЕНЬКА!!!"
	icon_state = "COOKIE!!!"
	filling_color = "#dbc94f"
	bitesize = 1
	list_reagents = list("nutriment" = 3)
//Peacekeeper stuff
/obj/item/weapon/reagent_containers/food/snacks/cookie/toxin_cookie
	list_reagents = list("pacid" = 5)

/obj/item/weapon/reagent_containers/food/snacks/chocolatebar
	name = "Chocolate Bar"
	cases = list("плитка шоколада", "плитки шоколада", "плитке шоколада", "плитку шоколада", "плиткой шоколада", "плитке шоколада")
	gender = FEMALE
	desc = "Такая сладкая и калорийная еда."
	icon_state = "chocolatebar"
	filling_color = "#7d5f46"
	bitesize = 2
	list_reagents = list("nutriment" = 2, "sugar" = 2, "coco" = 2)

/obj/item/weapon/reagent_containers/food/snacks/chocolateegg
	name = "Chocolate Egg"
	cases = list("шоколадное яйцо", "шоколадного яйца", "шоколадному яйцу", "шоколадное яйцо", "шоколадным яйцом", "шоколадном яйце")
	gender = NEUTER
	desc = "Такая сладкая и калорийная еда."
	icon_state = "chocolateegg"
	filling_color = "#7d5f46"
	bitesize = 2
	list_reagents = list("nutriment" = 4, "sugar" = 2, "coco" = 2, "egg" = 5)

/obj/item/weapon/reagent_containers/food/snacks/donut
	name = "donut"
	cases = list("пончик", "пончика", "пончику", "пончик", "пончиком", "пончике")
	gender = MALE
	desc = "Отлично сочетается с крепким кофе."
	icon_state = "donut"
	filling_color = "#d9c386"
	var/donut_sprite_type = "plain"
	bitesize = 3
	food_type = null

/obj/item/weapon/reagent_containers/food/snacks/donut/atom_init()
	. = ..()
	icon_state = "[initial(icon_state)]_[donut_sprite_type]"

/obj/item/weapon/reagent_containers/food/snacks/donut/normal
	donut_sprite_type = "plain"
	list_reagents = list("nutriment" = 3, "sugar" = 3)

/obj/item/weapon/reagent_containers/food/snacks/donut/classic
	donut_sprite_type = "classic"
	list_reagents = list("nutriment" = 3, "sprinkles" = 3)

/obj/item/weapon/reagent_containers/food/snacks/donut/syndie
	donut_sprite_type = "classic"
	list_reagents = list("nutriment" = 3, "syndicream" = 3)

/obj/item/weapon/reagent_containers/food/snacks/donut/choco
	desc = "С вкусной шоколадной глазурью."
	donut_sprite_type = "choco"
	list_reagents = list("nutriment" = 2, "coco" = 2, "sprinkles" = 2)

/obj/item/weapon/reagent_containers/food/snacks/donut/banana
	desc = "Клоуну это понравится. ХОНК!"
	donut_sprite_type = "banana"
	list_reagents = list("nutriment" = 2, "banana" = 2, "kelotane" = 2)

/obj/item/weapon/reagent_containers/food/snacks/donut/berry
	desc = "Ягоды? Обожаю!"
	donut_sprite_type = "berries"
	filling_color = "#ed1169"
	list_reagents = list("nutriment" = 2, "berryjuice" = 2, "bicaridine" = 2)

/obj/item/weapon/reagent_containers/food/snacks/donut/cherryjelly
	desc = "Завидуешь?"
	donut_sprite_type = "jelly"
	filling_color = "#ed1169"
	list_reagents = list("nutriment" = 2, "sprinkles" = 2, "cherryjelly" = 2)

/obj/item/weapon/reagent_containers/food/snacks/donut/slimejelly
	desc = "Завидуешь?"
	donut_sprite_type = "jelly"
	filling_color = "#ed1169"
	list_reagents = list("nutriment" = 2, "sprinkles" = 2, "slimejelly" = 2)

/obj/item/weapon/reagent_containers/food/snacks/donut/ambrosia
	desc = "Пахнет травой..."
	donut_sprite_type = "ambrosia"
	filling_color = "#ed1169"
	list_reagents = list("nutriment" = 1, "anti_toxin" = 3, "plantmatter" = 2)

/obj/item/weapon/reagent_containers/food/snacks/donut/chaos
	desc = "Хаос Неделимый — в этом самом пончике!"
	donut_sprite_type = "chaos"
	filling_color = "#ed1169"

/obj/item/weapon/reagent_containers/food/snacks/donut/chaos/atom_init()
	. = ..()
	reagents.add_reagent(pick(global.chemical_reagents_list), 5)

/obj/item/weapon/reagent_containers/food/snacks/egg
	name = "egg"
	cases = list("яйцо", "яйца", "яйцу", "яйцо", "яйцом", "яйце")
	gender = NEUTER
	desc = "Яйцо!"
	icon_state = "egg"
	item_state_world = "egg_world"
	w_class = SIZE_MINUSCULE
	filling_color = "#fdffd1"
	list_reagents = list("nutriment" = 1, "egg" = 5)
	cookingThreshold = 10
	fire_act_result = /obj/item/weapon/reagent_containers/food/snacks/friedegg
	var/egg_color = "" // default egg color is white, can be changed with crayons

/obj/item/weapon/reagent_containers/food/snacks/egg/throw_impact(atom/hit_atom, datum/thrownthing/throwingdatum)
	if(..())
		return
	new /obj/effect/decal/cleanable/egg_smudge(loc)
	if(prob(13))
		if(global.chicken_count < MAX_CHICKENS)
			new /mob/living/simple_animal/chick(loc)
	// Yeah, eggs splash too it turns out.
	reagents.standard_splash(hit_atom, user=throwingdatum.thrower)
	visible_message("<span class='rose'>\The [src.name] has been squashed.</span>", "<span class='rose'>You hear a smack.</span>")
	qdel(src)

/obj/item/weapon/reagent_containers/food/snacks/egg/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/toy/crayon))
		var/obj/item/toy/crayon/C = I
		var/clr = C.colourName

		if(!(clr in list("blue","green","mime","orange","purple","rainbow","red","yellow")))
			to_chat(usr, "<span class='info'>The egg refuses to take on this color!</span>")

		to_chat(usr, "<span class='notice'>You color \the [src] [clr].</span>")
		egg_color = clr
		update_icon()
	else
		return ..()

/obj/item/weapon/reagent_containers/food/snacks/egg/update_icon()
	item_state_inventory = "egg-[egg_color]"
	item_state_world = "egg-[egg_color]_world"
	icon_state = "egg-[egg_color]"
	update_world_icon()
	update_inv_mob()

/obj/item/weapon/reagent_containers/food/snacks/egg/blue
	icon_state = "egg-blue"
	item_state_world = "egg-blue_world"
	egg_color = "blue"

/obj/item/weapon/reagent_containers/food/snacks/egg/green
	icon_state = "egg-green"
	item_state_world = "egg-green_world"
	egg_color = "green"

/obj/item/weapon/reagent_containers/food/snacks/egg/mime
	icon_state = "egg-mime"
	item_state = "egg"
	item_state_world = "egg-mime_world"
	egg_color = "mime"

/obj/item/weapon/reagent_containers/food/snacks/egg/orange
	icon_state = "egg-orange"
	item_state_world = "egg-orange_world"
	egg_color = "orange"

/obj/item/weapon/reagent_containers/food/snacks/egg/purple
	icon_state = "egg-purple"
	item_state_world = "egg-purple_world"
	egg_color = "purple"

/obj/item/weapon/reagent_containers/food/snacks/egg/rainbow
	icon_state = "egg-rainbow"
	item_state_world = "egg-rainbow_world"
	egg_color = "rainbow"

/obj/item/weapon/reagent_containers/food/snacks/egg/red
	icon_state = "egg-red"
	item_state_world = "egg-red_world"
	egg_color = "red"

/obj/item/weapon/reagent_containers/food/snacks/egg/yellow
	icon_state = "egg-yellow"
	item_state_world = "egg-yellow_world"
	egg_color = "yellow"

/obj/item/weapon/reagent_containers/food/snacks/friedegg
	name = "Fried egg"
	cases = list("яичница", "яичницы", "яичнице", "яичницу", "яичницей", "яичнице")
	gender = FEMALE
	desc = "Жареное яйцо с щепоткой соли и перца."
	icon_state = "friedegg"
	filling_color = "#ffdf78"
	bitesize = 4
	list_reagents = list("nutriment" = 3, "sodiumchloride" = 1, "blackpepper" = 1, "egg" = 5)

/obj/item/weapon/reagent_containers/food/snacks/boiledegg
	name = "Boiled egg"
	cases = list("варёное яйцо", "варёного яйца", "варёному яйцу", "варёное яйцо", "варёным яйцом", "варёном яйце")
	gender = NEUTER
	desc = "Яйцо, сваренное вкрутую."
	icon_state = "egg"
	item_state_world = "egg_world"
	filling_color = "#ffffff"
	bitesize = 3
	list_reagents = list("nutriment" = 2, "vitamin" = 1, "egg" = 5)
	var/egg_color = "" // default egg color is white, can be changed with crayons

/obj/item/weapon/reagent_containers/food/snacks/boiledegg/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/toy/crayon))
		var/obj/item/toy/crayon/C = I
		var/clr = C.colourName

		var/static/list/valid_colors = list("blue","green","mime","orange","purple","rainbow","red","yellow")
		if(!(clr in valid_colors))
			to_chat(usr, "<span class='info'>The egg refuses to take on this color!</span>")
			return

		to_chat(usr, "<span class='notice'>You color \the [src] [clr].</span>")
		egg_color = clr
		update_icon()
	else
		return ..()

/obj/item/weapon/reagent_containers/food/snacks/boiledegg/update_icon()
	..()
	item_state_inventory = "egg-[egg_color]"
	item_state_world = "egg-[egg_color]_world"
	icon_state = "egg-[egg_color]"
	update_world_icon()
	update_inv_mob()

/obj/item/weapon/reagent_containers/food/snacks/boiledegg/blue
	icon_state = "egg-blue"
	item_state_world = "egg-blue_world"
	egg_color = "blue"

/obj/item/weapon/reagent_containers/food/snacks/boiledegg/green
	icon_state = "egg-green"
	item_state_world = "egg-green_world"
	egg_color = "green"

/obj/item/weapon/reagent_containers/food/snacks/boiledegg/mime
	icon_state = "egg-mime"
	item_state = "egg"
	item_state_world = "egg-mime_world"
	egg_color = "mime"

/obj/item/weapon/reagent_containers/food/snacks/boiledegg/orange
	icon_state = "egg-orange"
	item_state_world = "egg-orange_world"
	egg_color = "orange"

/obj/item/weapon/reagent_containers/food/snacks/boiledegg/purple
	icon_state = "egg-purple"
	item_state_world = "egg-purple_world"
	egg_color = "purple"

/obj/item/weapon/reagent_containers/food/snacks/boiledegg/rainbow
	icon_state = "egg-rainbow"
	item_state_world = "egg-rainbow_world"
	egg_color = "rainbow"

/obj/item/weapon/reagent_containers/food/snacks/boiledegg/red
	icon_state = "egg-red"
	item_state_world = "egg-red_world"
	egg_color = "red"

/obj/item/weapon/reagent_containers/food/snacks/boiledegg/yellow
	icon_state = "egg-yellow"
	item_state_world = "egg-yellow_world"
	egg_color = "yellow"

/obj/item/weapon/reagent_containers/food/snacks/appendix
//yes, this is the same as meat. I might do something different in future
	name = "appendix"
	cases = list("аппендикс", "аппендикса", "аппендиксу", "аппендикс", "аппендиксом", "аппендиксе")
	gender = MALE
	desc = "Аппендикс, выглядящий совершенно здоровым."
	icon = 'icons/obj/surgery.dmi'
	icon_state = "appendix"
	filling_color = "#e00d34"
	bitesize = 3
	list_reagents = list("protein" = 3, "vitamin" = 2)
	food_type = NATURAL_FOOD
	food_moodlet = /datum/mood_event/natural_food

/obj/item/weapon/reagent_containers/food/snacks/appendix/inflamed
	name = "inflamed appendix"
	cases = list("воспалённый аппендикс", "воспалённого аппендикса", "воспалённому аппендиксу", "воспалённый аппендикс", "воспалённым аппендиксом", "воспалённом аппендиксе")
	gender = MALE
	desc = "Аппендикс, который выглядит воспалённым."
	icon_state = "appendixinflamed"
	filling_color = "#e00d7a"
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food

/obj/item/weapon/reagent_containers/food/snacks/tofu
	name = "Tofu"
	cases = list("тофу", "тофу", "тофу", "тофу", "тофу", "тофу")
	gender = NEUTER
	icon_state = "tofu"
	desc = "Мы все любим тофу."
	filling_color = "#fffee0"
	bitesize = 3
	list_reagents = list("plantmatter" = 3)
	food_type = null

/obj/item/weapon/reagent_containers/food/snacks/tofurkey
	name = "Tofurkey"
	cases = list("индейка из тофу", "индейки из тофу", "индейке из тофу", "индейку из тофу", "индейкой из тофу", "индейке из тофу")
	gender = FEMALE
	desc = "Фальшивая индейка, сделанная из тофу."
	icon_state = "tofurkey"
	filling_color = "#fffee0"
	bitesize = 3
	trash = /obj/item/trash/tray
	list_reagents = list("nutriment" = 12, "stoxin" = 3)

/obj/item/weapon/reagent_containers/food/snacks/stuffing
	name = "Stuffing"
	cases = list("начинка", "начинки", "начинке", "начинку", "начинкой", "начинке")
	gender = FEMALE
	desc = "Влажные перчёные сухарики для фарширования мёртвых птиц. Налетайте!"
	icon_state = "stuffing"
	filling_color = "#c9ac83"
	bitesize = 1
	list_reagents = list("nutriment" = 3)

/obj/item/weapon/reagent_containers/food/snacks/carpmeat
	name = "carp fillet"
	cases = list("филе карпа", "филе карпа", "филе карпа", "филе карпа", "филе карпа", "филе карпа")
	gender = NEUTER
	desc = "Филе мяса космического карпа."
	icon_state = "fishfillet"
	filling_color = "#ffdefe"
	bitesize = 6
	list_reagents = list("protein" = 3, "carpotoxin" = 3)
	food_type = NATURAL_FOOD
	food_moodlet = /datum/mood_event/natural_food
	cookingThreshold = 10
	fire_act_result = /obj/item/weapon/reagent_containers/food/snacks/salmonsteak

/obj/item/weapon/reagent_containers/food/snacks/fishfingers
	name = "Fish Fingers"
	cases = list("рыбные палочки", "рыбных палочек", "рыбным палочкам", "рыбные палочки", "рыбными палочками", "рыбных палочках")
	gender = PLURAL
	desc = "Палочки из рыбы."
	icon_state = "fishfingers"
	filling_color = "#ffdefe"
	bitesize = 3
	list_reagents = list("protein" = 4, "carpotoxin" = 3)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/hugemushroomslice
	name = "huge mushroom slice"
	cases = list("большой ломтик гриба", "большого ломтика гриба", "большому ломтику гриба", "большой ломтик гриба", "большим ломтиком гриба", "большом ломтике гриба")
	gender = MALE
	desc = "Ломтик огромного гриба."
	icon_state = "hugemushroomslice"
	filling_color = "#e0d7c5"
	bitesize = 6
	list_reagents = list("plantmatter" = 3, "vitamin" = 1)
	food_type = NATURAL_FOOD
	food_moodlet = /datum/mood_event/natural_food

/obj/item/weapon/reagent_containers/food/snacks/tomatomeat
	name = "tomato slice"
	cases = list("ломтик помидора", "ломтика помидора", "ломтику помидора", "ломтик помидора", "ломтиком помидора", "ломтике помидора")
	gender = MALE
	desc = "Ломтик огромного помидора."
	icon_state = "tomatomeat"
	filling_color = "#db0000"
	bitesize = 6
	list_reagents = list("protein" = 2)
	food_type = NATURAL_FOOD
	food_moodlet = /datum/mood_event/natural_food

/obj/item/weapon/reagent_containers/food/snacks/bearmeat
	name = "bear meat"
	cases = list("медвежатина", "медвежатины", "медвежатине", "медвежатину", "медвежатиной", "медвежатине")
	gender = FEMALE
	desc = "Очень мужественный кусок мяса."
	icon_state = "bearmeat"
	filling_color = "#db0000"
	bitesize = 3
	list_reagents = list("protein" = 12, "vodka" = 5, "vitamin" = 2)
	food_type = NATURAL_FOOD
	food_moodlet = /datum/mood_event/natural_food

/obj/item/weapon/reagent_containers/food/snacks/xenomeat
	name = "meat"
	cases = list("мясо", "мяса", "мясу", "мясо", "мясом", "мясе")
	gender = NEUTER
	desc = "Ломоть мяса."
	icon_state = "xenomeat"
	filling_color = "#43de18"
	bitesize = 6
	list_reagents = list("protein" = 3, "vitamin" = 1, "xenojelly_un" = 5)
	food_type = NATURAL_FOOD
	food_moodlet = /datum/mood_event/natural_food

/obj/item/weapon/reagent_containers/food/snacks/spidermeat
	name = "spider meat"
	cases = list("паучье мясо", "паучьего мяса", "паучьему мясу", "паучье мясо", "паучьим мясом", "паучьем мясе")
	gender = NEUTER
	desc = "Кусок паучьего мяса."
	icon_state = "spidermeat"
	bitesize = 3
	list_reagents = list("protein" = 3, "toxin" = 2, "vitamin" = 1)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food

/obj/item/weapon/reagent_containers/food/snacks/spiderleg
	name = "spider leg"
	cases = list("лапа паука", "лапы паука", "лапе паука", "лапу паука", "лапой паука", "лапе паука")
	gender = FEMALE
	desc = "Всё ещё подёргивающаяся лапа гигантского паука... вы же правда не хотите это есть?"
	icon_state = "spiderleg"
	list_reagents = list("protein" = 2, "toxin" = 2)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food

/obj/item/weapon/reagent_containers/food/snacks/meatball
	name = "meatball"
	cases = list("фрикаделька", "фрикадельки", "фрикадельке", "фрикадельку", "фрикаделькой", "фрикадельке")
	gender = FEMALE
	desc = "Отличное блюдо во всех отношениях."
	icon_state = "meatball"
	filling_color = "#db0000"
	bitesize = 2
	list_reagents = list("protein" = 4, "vitamin" = 1)
	food_type = NATURAL_FOOD
	food_moodlet = /datum/mood_event/natural_food

/obj/item/weapon/reagent_containers/food/snacks/sausage
	name = "Sausage"
	cases = list("сосиска", "сосиски", "сосиске", "сосиску", "сосиской", "сосиске")
	gender = FEMALE
	desc = "Длинный кусок перемолотого мяса."
	icon_state = "sausage"
	filling_color = "#db0000"
	bitesize = 2
	list_reagents = list("protein" = 6, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/donkpocket
	name = "Donk-pocket"
	cases = list("Донк-покет", "Донк-покета", "Донк-покету", "Донк-покет", "Донк-покетом", "Донк-покете")
	gender = MALE
	desc = "Любимая еда бывалого предателя."
	icon_state = "donkpocket"
	filling_color = "#dedeab"
	var/warm = FALSE
	food_type = null
	list_reagents = list("nutriment" = 4)

/obj/item/weapon/reagent_containers/food/snacks/brainburger
	name = "brainburger"
	cases = list("мозгобургер", "мозгобургера", "мозгобургеру", "мозгобургер", "мозгобургером", "мозгобургере")
	gender = MALE
	desc = "Странноватый на вид бургер. Кажется, он почти разумен."
	icon_state = "brainburger"
	item_state = "brainburger"
	item_state_world = "brainburger_world"
	filling_color = "#f2b6ea"
	bitesize = 2
	list_reagents = list("nutriment" = 2, "protein" = 4, "alkysine" = 6)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/ghostburger
	name = "Ghost Burger"
	cases = list("призрачный бургер", "призрачного бургера", "призрачному бургеру", "призрачный бургер", "призрачным бургером", "призрачном бургере")
	gender = MALE
	desc = "Жуть! Выглядит не слишком сытно."
	icon_state = "ghostburger"
	item_state = "ghostburger"
	item_state_world = "ghostburger_world"
	filling_color = "#fff2ff"
	bitesize = 2
	list_reagents = list("nutriment" = 6, "ectoplasm" = 1)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/human
	var/hname = ""
	var/job = null
	filling_color = "#d63c3c"

/obj/item/weapon/reagent_containers/food/snacks/human/burger
	name = "-burger"
	cases = list("-бургер", "-бургера", "-бургеру", "-бургер", "-бургером", "-бургере")
	gender = MALE
	desc = "Кровавый бургер."
	icon_state = "hburger"
	item_state = "hburger"
	item_state_world = "hburger_world"
	bitesize = 2
	list_reagents = list("nutriment" = 2, "protein" = 4, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/cheeseburger
	name = "cheeseburger"
	cases = list("чизбургер", "чизбургера", "чизбургеру", "чизбургер", "чизбургером", "чизбургере")
	gender = MALE
	desc = "Сыр придаёт отличный вкус."
	icon_state = "cheeseburger"
	item_state = "cheeseburger"
	item_state_world = "cheeseburger_world"
	list_reagents = list("nutriment" = 8, "cheese" = 8, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/monkeyburger
	name = "burger"
	cases = list("бургер", "бургера", "бургеру", "бургер", "бургером", "бургере")
	gender = MALE
	desc = "Основа любого питательного завтрака."
	icon_state = "hburger"
	item_state_world = "hburger_world"
	item_state = "hburger"
	filling_color = "#d63c3c"
	bitesize = 2
	list_reagents = list("nutriment" = 4, "protein" = 8, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/fishburger
	name = "Fillet -o- Carp Sandwich"
	cases = list("сэндвич филе-о-карп", "сэндвича филе-о-карп", "сэндвичу филе-о-карп", "сэндвич филе-о-карп", "сэндвичем филе-о-карп", "сэндвиче филе-о-карп")
	gender = MALE
	desc = "Словно где-то кричит карп... Верните мне моё филе-о-карп, верните мне этого карпа!"
	icon_state = "fishburger"
	item_state_world = "fishburger_world"
	item_state = "fishburger"
	filling_color = "#ffdefe"
	bitesize = 3
	list_reagents = list("protein" = 6, "carpotoxin" = 3)

/obj/item/weapon/reagent_containers/food/snacks/tofuburger
	name = "Tofu Burger"
	cases = list("тофу-бургер", "тофу-бургера", "тофу-бургеру", "тофу-бургер", "тофу-бургером", "тофу-бургере")
	gender = MALE
	desc = "Это что... мясо?"
	icon_state = "tofuburger"
	item_state = "tofuburger"
	item_state_world = "tofuburger_world"
	filling_color = "#fffee0"
	bitesize = 2
	list_reagents = list("plantmatter" = 6, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/roburger
	name = "roburger"
	cases = list("робургер", "робургера", "робургеру", "робургер", "робургером", "робургере")
	gender = MALE
	desc = "Лист салата — единственный органический компонент. Бип."
	icon_state = "roburger"
	item_state = "roburger"
	item_state_world = "roburger_world"
	filling_color = "#cccccc"
	bitesize = 2
	list_reagents = list("nutriment" = 6, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/xenoburger
	name = "xenoburger"
	cases = list("ксенобургер", "ксенобургера", "ксенобургеру", "ксенобургер", "ксенобургером", "ксенобургере")
	gender = MALE
	desc = "Пахнет едко. На вкус как ересь."
	icon_state = "xburger"
	item_state = "xburger"
	item_state_world = "xburger_world"
	filling_color = "#43de18"
	bitesize = 2
	list_reagents = list("protein" = 6, "vitamin" = 1, "xenojelly_un" = 5)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/clownburger
	name = "Clown Burger"
	cases = list("клоунский бургер", "клоунского бургера", "клоунскому бургеру", "клоунский бургер", "клоунским бургером", "клоунском бургере")
	gender = MALE
	desc = "Забавный вкус... и ХОНКАЕТ!"
	icon_state = "clownburger"
	item_state = "clownburger"
	item_state_world = "clownburger_world"
	filling_color = "#ff00ff"
	bitesize = 2
	var/cooldown = FALSE
	list_reagents = list("nutriment" = 6, "vitamin" = 1)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/clownburger/attack_self(mob/user)
	if(cooldown <= world.time)
		cooldown = world.time + 8
		playsound(src, 'sound/items/bikehorn.ogg', VOL_EFFECTS_MISC)
		add_fingerprint(user)
	return

/obj/item/weapon/reagent_containers/food/snacks/mimeburger
	name = "Mime Burger"
	cases = list("бургер мима", "бургера мима", "бургеру мима", "бургер мима", "бургером мима", "бургере мима")
	gender = MALE
	desc = "Его вкус не поддаётся описанию."
	icon_state = "mimeburger"
	item_state = "mimeburger"
	item_state_world = "mimeburger_world"
	filling_color = "#ffffff"
	bitesize = 2
	list_reagents = list("nutriment" = 6)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/omelette
	name = "Omelette Du Fromage"
	cases = list("сырный омлет", "сырного омлета", "сырному омлету", "сырный омлет", "сырным омлетом", "сырном омлете")
	gender = MALE
	desc = "Это всё, что вы можете сказать!"
	icon_state = "omelette"
	trash = /obj/item/trash/plate
	filling_color = "#fff9a8"
	bitesize = 4
	list_reagents = list("nutriment" = 6, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/muffin
	name = "Muffin"
	cases = list("маффин", "маффина", "маффину", "маффин", "маффином", "маффине")
	gender = MALE
	desc = "Вкусный и воздушный маленький кексик."
	icon_state = "muffin"
	filling_color = "#e0cf9b"
	bitesize = 2
	list_reagents = list("nutriment" = 6)

/obj/item/weapon/reagent_containers/food/snacks/pie
	name = "Banana Cream Pie"
	cases = list("банановый кремовый пирог", "бананового кремового пирога", "банановому кремовому пирогу", "банановый кремовый пирог", "банановым кремовым пирогом", "банановом кремовом пироге")
	gender = MALE
	desc = "Прямо как дома, на планете клоунов! ХОНК!"
	icon_state = "pie"
	trash = /obj/item/trash/plate
	filling_color = "#fbffb8"
	bitesize = 3
	list_reagents = list("plantmatter" = 6, "banana" = 5, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/pie/throw_impact(atom/hit_atom, datum/thrownthing/throwingdatum)
	if(..())
		return
	new/obj/effect/decal/cleanable/pie_smudge(src.loc)
	visible_message("<span class='rose'>[src.name] splats.</span>","<span class='rose'>You hear a splat.</span>")
	qdel(src)

/obj/item/weapon/reagent_containers/food/snacks/berryclafoutis
	name = "Berry Clafoutis"
	cases = list("ягодный клафути", "ягодного клафути", "ягодному клафути", "ягодный клафути", "ягодным клафути", "ягодном клафути")
	gender = MALE
	desc = "Никаких чёрных дроздов — это хороший знак."
	icon_state = "berryclafoutis"
	trash = /obj/item/trash/plate
	bitesize = 3
	list_reagents = list("plantmatter" = 10, "berryjuice" = 5)

/obj/item/weapon/reagent_containers/food/snacks/waffles
	name = "waffles"
	cases = list("вафли", "вафель", "вафлям", "вафли", "вафлями", "вафлях")
	gender = PLURAL
	desc = "М-м-м, вафли."
	icon_state = "waffles"
	trash = /obj/item/trash/waffles
	filling_color = "#e6deb5"
	bitesize = 2
	list_reagents = list("nutriment" = 8, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/eggplantparm
	name = "Eggplant Parmigiana"
	cases = list("баклажаны пармиджана", "баклажанов пармиджана", "баклажанам пармиджана", "баклажаны пармиджана", "баклажанами пармиджана", "баклажанах пармиджана")
	gender = PLURAL
	desc = "Единственный удачный рецепт из баклажанов."
	icon_state = "eggplantparm"
	trash = /obj/item/trash/plate
	filling_color = "#4d2f5e"
	bitesize = 2
	list_reagents = list("nutriment" = 6, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/soylentgreen
	name = "Soylent Green"
	cases = list("сойлент грин", "сойлент грина", "сойлент грину", "сойлент грин", "сойлент грином", "сойлент грине")
	gender = MALE
	desc = "Не из людей. Честно." //Totally people.
	icon_state = "soylent_green"
	trash = /obj/item/trash/waffles
	filling_color = "#b8e6b5"
	bitesize = 2
	list_reagents = list("protein" = 10, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/soylenviridians
	name = "Soylen Virdians"
	cases = list("сойлен виридианс", "сойлен виридианс", "сойлен виридианс", "сойлен виридианс", "сойлен виридианс", "сойлен виридианс")
	gender = MALE
	desc = "Не из людей. Честно." //Actually honest for once.
	icon_state = "soylent_yellow"
	trash = /obj/item/trash/waffles
	filling_color = "#e6fa61"
	bitesize = 2
	list_reagents = list("plantmatter" = 10, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/meatpie
	name = "Meat-pie"
	cases = list("мясной пирог", "мясного пирога", "мясному пирогу", "мясной пирог", "мясным пирогом", "мясном пироге")
	gender = MALE
	icon_state = "meatpie"
	desc = "Старый рецепт брадобрея, очень вкусный!"
	trash = /obj/item/trash/plate
	filling_color = "#948051"
	bitesize = 2
	list_reagents = list("protein" = 10, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/tofupie
	name = "Tofu-pie"
	cases = list("пирог с тофу", "пирога с тофу", "пирогу с тофу", "пирог с тофу", "пирогом с тофу", "пироге с тофу")
	gender = MALE
	icon_state = "meatpie"
	desc = "Вкусный пирог с тофу."
	trash = /obj/item/trash/plate
	filling_color = "#fffee0"
	bitesize = 2
	list_reagents = list("plantmatter" = 10, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/amanita_pie
	name = "amanita pie"
	cases = list("пирог из мухоморов", "пирога из мухоморов", "пирогу из мухоморов", "пирог из мухоморов", "пирогом из мухоморов", "пироге из мухоморов")
	gender = MALE
	desc = "Сладкий и вкусный ядовитый пирог."
	icon_state = "amanita_pie"
	filling_color = "#ffcccc"
	bitesize = 3
	list_reagents = list("plantmatter" = 5, "amatoxin" = 3, "psilocybin" = 1, "vitamin" = 4)

/obj/item/weapon/reagent_containers/food/snacks/plump_pie
	name = "plump pie"
	cases = list("пирог из толстошлемника", "пирога из толстошлемника", "пирогу из толстошлемника", "пирог из толстошлемника", "пирогом из толстошлемника", "пироге из толстошлемника")
	gender = MALE
	desc = "Спорим, вы обожаете всё, что сделано из толстошлемников!"
	icon_state = "plump_pie"
	filling_color = "#b8279b"
	bitesize = 2
	list_reagents = list("nutriment" = 8, "tricordrazine" = 5, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/xemeatpie
	name = "Xeno-pie"
	cases = list("ксенопирог", "ксенопирога", "ксенопирогу", "ксенопирог", "ксенопирогом", "ксенопироге")
	gender = MALE
	icon_state = "xenomeatpie"
	desc = "Вкусный мясной пирог. Возможно, еретический."
	trash = /obj/item/trash/plate
	filling_color = "#43de18"
	bitesize = 2
	list_reagents = list("protein" = 10, "vitamin" = 2, "xenojelly_un" = 5)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/wingfangchu
	name = "Wing Fang Chu"
	cases = list("Винг Фанг Чу", "Винг Фанг Чу", "Винг Фанг Чу", "Винг Фанг Чу", "Винг Фанг Чу", "Винг Фанг Чу")
	gender = NEUTER
	desc = "Пикантное блюдо из инопланетных крылышек в соевом соусе."
	icon_state = "wingfangchu"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#43de18"
	bitesize = 2
	list_reagents = list("protein" = 6, "vitamin" = 2, "xenojelly_un" = 5)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/human/kabob
	name = "-kabob"
	cases = list("-кебаб", "-кебаба", "-кебабу", "-кебаб", "-кебабом", "-кебабе")
	gender = MALE
	icon_state = "kabob"
	desc = "Человеческое мясо на палочке."
	trash = /obj/item/stack/rods
	filling_color = "#a85340"
	bitesize = 2
	list_reagents = list("protein" = 8)

/obj/item/weapon/reagent_containers/food/snacks/kabob
	name = "Meat-kabob"
	cases = list("мясной кебаб", "мясного кебаба", "мясному кебабу", "мясной кебаб", "мясным кебабом", "мясном кебабе")
	gender = MALE
	icon_state = "kabob"
	desc = "Вкусное мясо на палочке."
	trash = /obj/item/stack/rods
	filling_color = "#a85340"
	bitesize = 2
	list_reagents = list("protein" = 8)

/obj/item/weapon/reagent_containers/food/snacks/tofukabob
	name = "Tofu-kabob"
	cases = list("тофу-кебаб", "тофу-кебаба", "тофу-кебабу", "тофу-кебаб", "тофу-кебабом", "тофу-кебабе")
	gender = MALE
	icon_state = "kabob"
	desc = "Веганское мясо на палочке."
	trash = /obj/item/stack/rods
	filling_color = "#fffee0"
	bitesize = 2
	list_reagents = list("plantmatter" = 8)

/obj/item/weapon/reagent_containers/food/snacks/cubancarp
	name = "Cuban Carp"
	cases = list("кубинский карп", "кубинского карпа", "кубинскому карпу", "кубинского карпа", "кубинским карпом", "кубинском карпе")
	gender = MALE
	desc = "Грифастический сэндвич, который обжигает язык, а потом оставляет его онемевшим!"
	icon_state = "cubancarp"
	trash = /obj/item/trash/plate
	filling_color = "#e9adff"
	bitesize = 3
	list_reagents = list("protein" = 6, "carpotoxin" = 3, "capsaicin" = 3)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/popcorn
	name = "Popcorn"
	cases = list("попкорн", "попкорна", "попкорну", "попкорн", "попкорном", "попкорне")
	gender = MALE
	desc = "Теперь бы найти кинотеатр."
	icon_state = "popcorn"
	trash = /obj/item/trash/popcorn
	var/unpopped = 0
	filling_color = "#fffad4"
	bitesize = 0.1 //this snack is supposed to be eating during looooong time. And this it not dinner food! --rastaf0
	list_reagents = list("nutriment" = 2)

/obj/item/weapon/reagent_containers/food/snacks/cornflakesbox
	name = "cornflakes box"
	cases = list("коробка кукурузных хлопьев", "коробки кукурузных хлопьев", "коробке кукурузных хлопьев", "коробку кукурузных хлопьев", "коробкой кукурузных хлопьев", "коробке кукурузных хлопьев")
	gender = FEMALE
	desc = "Хрустящие кукурузные хлопья."
	icon_state = "cereal_box"
	filling_color = "#fcb954"
	bitesize = 2
	list_reagents = list("nutriment" = 2, "vitamin" = 2, "honey" = 2)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/popcorn/atom_init()
	. = ..()
	unpopped = rand(1,10)

/obj/item/weapon/reagent_containers/food/snacks/popcorn/On_Consume()
	if(prob(unpopped))	//lol ...what's the point?
		to_chat(usr, "<span class='rose'>You bite down on an un-popped kernel!</span>")
		unpopped = max(0, unpopped-1)
	..()

/obj/item/weapon/reagent_containers/food/snacks/sosjerky
	name = "Scaredy's Private Reserve Beef Jerky"
	cases = list("вяленая говядина «Особый резерв»", "вяленой говядины «Особый резерв»", "вяленой говядине «Особый резерв»", "вяленую говядину «Особый резерв»", "вяленой говядиной «Особый резерв»", "вяленой говядине «Особый резерв»")
	gender = FEMALE
	icon_state = "sosjerky"
	desc = "Вяленая говядина из лучших космических коров."
	filling_color = "#631212"
	w_class = SIZE_MIDGET
	bitesize = 2
	list_reagents = list("protein" = 1, "sugar" = 1)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food


/obj/item/weapon/reagent_containers/food/snacks/sosjerky/atom_init()
	. = ..()
	icon_state = "sosjerky-[pick("1", "2")]"

/obj/item/weapon/reagent_containers/food/snacks/no_raisin
	name = "4no Raisins"
	cases = list("изюм «4no»", "изюма «4no»", "изюму «4no»", "изюм «4no»", "изюмом «4no»", "изюме «4no»")
	gender = MALE
	icon_state = "4no_raisins"
	desc = "Самый питательный изюм во вселенной. Неизвестно почему."
	filling_color = "#343834"
	w_class = SIZE_MIDGET
	bitesize = 6
	list_reagents = list("plantmatter" = 3, "sugar" = 3)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food


/obj/item/weapon/reagent_containers/food/snacks/no_raisin/atom_init()
	. = ..()
	icon_state = "4no_raisins-[pick("1", "2")]"

/obj/item/weapon/reagent_containers/food/snacks/spacetwinkie
	name = "Space Twinkie"
	cases = list("космический твинки", "космического твинки", "космическому твинки", "космический твинки", "космическим твинки", "космическом твинки")
	gender = MALE
	icon_state = "space_twinkie"
	desc = "Гарантированно переживёт вас."
	filling_color = "#ffe591"
	bitesize = 2
	list_reagents = list("sugar" = 4)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food


/obj/item/weapon/reagent_containers/food/snacks/cheesiehonkers
	name = "Cheesie Honkers"
	cases = list("сырные хонкеры", "сырных хонкеров", "сырным хонкерам", "сырные хонкеры", "сырными хонкерами", "сырных хонкерах")
	gender = PLURAL
	icon_state = "cheesie_honkers-1"
	desc = "Сырные снеки на один укус, которые так и хонкают во рту."
	eat_sound = 'sound/items/chips_bite.ogg'
	w_class = SIZE_MIDGET
	filling_color = "#ffa305"
	bitesize = 2
	list_reagents = list("nutriment" = 1, "sugar" = 1)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food

/obj/item/weapon/reagent_containers/food/snacks/cheesiehonkers/atom_init()
	. = ..()
	icon_state = "cheesie_honkers-[pick("1", "2", "3", "4")]"

/obj/item/weapon/reagent_containers/food/snacks/chinese/chowmein
	name = "chow mein"
	cases = list("чоу-мейн", "чоу-мейна", "чоу-мейну", "чоу-мейн", "чоу-мейном", "чоу-мейне")
	gender = MALE
	desc = "Да и вообще, что в ней внутри?"
	icon_state = "chinese1"
	trash = /obj/item/trash/chinese1
	list_reagents = list("nutriment" = 3, "sugar" = 2)

/obj/item/weapon/reagent_containers/food/snacks/chinese/sweetsourchickenball
	name = "Sweet & Sour Chicken Balls"
	cases = list("куриные шарики в кисло-сладком соусе", "куриных шариков в кисло-сладком соусе", "куриным шарикам в кисло-сладком соусе", "куриные шарики в кисло-сладком соусе", "куриными шариками в кисло-сладком соусе", "куриных шариках в кисло-сладком соусе")
	gender = PLURAL
	desc = "Эта курица вообще готова? Шансы повыше, чем в «вок, ножницы, бумага»."
	icon_state = "chickenball"
	trash = /obj/item/trash/snack_bowl
	list_reagents = list("nutriment" = 2, "sugar" = 2)

/obj/item/weapon/reagent_containers/food/snacks/chinese/tao
	name = "Admiral Yamamoto carp"
	cases = list("карп адмирала Ямамото", "карпа адмирала Ямамото", "карпу адмирала Ямамото", "карпа адмирала Ямамото", "карпом адмирала Ямамото", "карпе адмирала Ямамото")
	gender = MALE
	desc = "На вкус как курица."
	icon_state = "chinese2"
	trash = /obj/item/trash/chinese2
	list_reagents = list("nutriment" = 1, "protein" = 1, "sugar" = 4)

/obj/item/weapon/reagent_containers/food/snacks/chinese/newdles
	name = "chinese newdles"
	cases = list("китайская лапша", "китайской лапши", "китайской лапше", "китайскую лапшу", "китайской лапшой", "китайской лапше")
	gender = FEMALE
	desc = "Свежего приготовления, каждую неделю!"
	icon_state = "chinese3"
	trash = /obj/item/trash/chinese3
	list_reagents = list("nutriment" = 1, "sugar" = 3)

/obj/item/weapon/reagent_containers/food/snacks/chinese/rice
	name = "fried rice"
	cases = list("жареный рис", "жареного риса", "жареному рису", "жареный рис", "жареным рисом", "жареном рисе")
	gender = MALE
	desc = "Бессмертная классика."
	icon_state = "chinese4"
	trash = /obj/item/trash/chinese4
	list_reagents = list("nutriment" = 1, "sugar" = 2, "rice" = 3)

/obj/item/weapon/reagent_containers/food/snacks/chinese/lunarice
	name = "luna-rice"
	desc = "Это просто рис с синим пищевым красителем. ВЫ ПЕРЕПЛАЧИВАЕТЕ ЗА БРЕНД. ОСТАНОВИТЕСЬ."
	cases = list("Луна-рис", "Луна-риса", "Луна-рису", "Луна-рис", "Луна-рисом", "Луна-рисе")
	gender = MALE
	icon_state = "lunarice"
	item_state_world = "lunarice_world"
	trash = /obj/item/trash/lunarice
	list_reagents = list("nutriment" = 3, "sugar" = 3, "rice" = 3)


/obj/item/weapon/reagent_containers/food/snacks/syndicake
	name = "Syndi-Cake"
	cases = list("синди-кекс", "синди-кекса", "синди-кексу", "синди-кекс", "синди-кексом", "синди-кексе")
	gender = MALE
	icon_state = "syndi_cakes"
	desc = "Чрезвычайно влажный кекс, который одинаково вкусен даже после ядерного взрыва."
	filling_color = "#ff5d05"
	bitesize = 3
	list_reagents = list("nutriment" = 4, "syndicream" = 5)

/obj/item/weapon/reagent_containers/food/snacks/syndicake/atom_init()
	. = ..()
	icon_state = "syndi_cakes-[pick("1", "2")]"

/obj/item/weapon/reagent_containers/food/snacks/simplewaffle
	name = "Simple Waffle"
	cases = list("простая вафля", "простой вафли", "простой вафле", "простую вафлю", "простой вафлей", "простой вафле")
	gender = FEMALE
	icon_state = "simplewaffle"
	item_state_world = "simplewaffle_world"
	desc = "Одна вафелька. Пахнет детством!"
	filling_color = "#9c5e25"
	bitesize = 2
	list_reagents = list("nutriment" = 4, "strangejam" = 5)

/obj/item/weapon/reagent_containers/food/snacks/loadedbakedpotato
	name = "Loaded Baked Potato"
	cases = list("печёный картофель с начинкой", "печёного картофеля с начинкой", "печёному картофелю с начинкой", "печёный картофель с начинкой", "печёным картофелем с начинкой", "печёном картофеле с начинкой")
	gender = MALE
	desc = "Полностью запечённый."
	icon_state = "loadedbakedpotato"
	filling_color = "#9c7a68"
	bitesize = 2
	list_reagents = list("nutriment" = 6)

/obj/item/weapon/reagent_containers/food/snacks/fries
	name = "Space Fries"
	cases = list("космический картофель фри", "космического картофеля фри", "космическому картофелю фри", "космический картофель фри", "космическим картофелем фри", "космическом картофеле фри")
	gender = MALE
	desc = "Также известен как картофель фри, картофель свободы и т. д."
	icon_state = "fries"
	trash = /obj/item/trash/plate
	filling_color = "#eddd00"
	bitesize = 2
	list_reagents = list("nutriment" = 8)

/obj/item/weapon/reagent_containers/food/snacks/soydope
	name = "Soy Dope"
	cases = list("соевая дурь", "соевой дури", "соевой дури", "соевую дурь", "соевой дурью", "соевой дури")
	gender = FEMALE
	desc = "Дурь из сои."
	icon_state = "soydope"
	trash = /obj/item/trash/plate
	filling_color = "#c4bf76"
	bitesize = 2
	list_reagents = list("nutriment" = 2)

/obj/item/weapon/reagent_containers/food/snacks/spagetti
	name = "Spaghetti"
	cases = list("спагетти", "спагетти", "спагетти", "спагетти", "спагетти", "спагетти")
	gender = PLURAL
	desc = "Пучок сырых спагетти."
	icon_state = "spagetti"
	filling_color = "#eddd00"
	bitesize = 1
	list_reagents = list("nutriment" = 1, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/cheesyfries
	name = "Cheesy Fries"
	cases = list("сырный картофель фри", "сырного картофеля фри", "сырному картофелю фри", "сырный картофель фри", "сырным картофелем фри", "сырном картофеле фри")
	gender = MALE
	desc = "Картофель фри. Политый сыром. Очевидно же."
	icon_state = "cheesyfries"
	trash = /obj/item/trash/plate
	filling_color = "#eddd00"
	bitesize = 2
	list_reagents = list("nutriment" = 12)

/obj/item/weapon/reagent_containers/food/snacks/fortunecookie
	name = "Fortune cookie"
	cases = list("печенье с предсказанием", "печенья с предсказанием", "печенью с предсказанием", "печенье с предсказанием", "печеньем с предсказанием", "печенье с предсказанием")
	gender = NEUTER
	desc = "Истинное пророчество в каждой печеньке!"
	icon_state = "fortune_cookie"
	filling_color = "#e8e79e"
	bitesize = 2
	list_reagents = list("nutriment" = 3)

/obj/item/weapon/reagent_containers/food/snacks/badrecipe
	name = "Burned mess"
	cases = list("горелое месиво", "горелого месива", "горелому месиву", "горелое месиво", "горелым месивом", "горелом месиве")
	gender = NEUTER
	desc = "Кого-то стоило бы разжаловать из поваров за такое."
	icon_state = "badrecipe"
	filling_color = "#211f02"
	bitesize = 2
	list_reagents = list("toxin" = 1, "carbon" = 3)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food

/obj/item/weapon/reagent_containers/food/snacks/meatsteak
	name = "Meat steak"
	cases = list("мясной стейк", "мясного стейка", "мясному стейку", "мясной стейк", "мясным стейком", "мясном стейке")
	gender = MALE
	desc = "Кусок горячего пряного мяса."
	icon_state = "meatstake"
	trash = /obj/item/trash/plate
	filling_color = "#7a3d11"
	bitesize = 3
	list_reagents = list("protein" = 6, "sodiumchloride" = 1, "blackpepper" = 1)

/obj/item/weapon/reagent_containers/food/snacks/spacylibertyduff
	name = "Spacy Liberty Duff"
	cases = list("пудинг из псилоцибе", "пудинга из псилоцибе", "пудингу из псилоцибе", "пудинг из псилоцибе", "пудингом из псилоцибе", "пудинге из псилоцибе")
	gender = MALE
	desc = "Желатиновый пудинг из кулинарной книги Альфреда Хаббарда."
	icon_state = "spacylibertyduff"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#42b873"
	bitesize = 3
	list_reagents = list("plantmatter" = 6, "psilocybin" = 6)

/obj/item/weapon/reagent_containers/food/snacks/amanitajelly
	name = "Amanita Jelly"
	cases = list("желе из мухомора", "желе из мухомора", "желе из мухомора", "желе из мухомора", "желе из мухомора", "желе из мухомора")
	gender = NEUTER
	desc = "Выглядит подозрительно ядовито."
	icon_state = "amanitajelly"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#ed0758"
	bitesize = 3
	list_reagents = list("plantmatter" = 6, "amatoxin" = 6, "psilocybin" = 3)

/obj/item/weapon/reagent_containers/food/snacks/poppypretzel
	name = "Poppy pretzel"
	cases = list("крендель с маком", "кренделя с маком", "кренделю с маком", "крендель с маком", "кренделем с маком", "кренделе с маком")
	gender = MALE
	desc = "Весь перекрученный!"
	icon_state = "poppypretzel"
	bitesize = 2
	filling_color = "#916e36"
	bitesize = 2
	list_reagents = list("nutriment" = 5)

//SOUPS

/obj/item/weapon/reagent_containers/food/snacks/soup
	eat_sound = 'sound/items/drink.ogg'

/obj/item/weapon/reagent_containers/food/snacks/soup/beetsoup
	name = "beet soup"
	cases = list("свекольный суп", "свекольного супа", "свекольному супу", "свекольный суп", "свекольным супом", "свекольном супе")
	gender = MALE
	desc = "Постойте, как это вообще пишется..?"
	icon_state = "beetsoup"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#fac9ff"
	bitesize = 2
	list_reagents = list("nutriment" = 8, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/soup/beetsoup/atom_init()
	. = ..()
	gender = MALE
	switch(rand(1,6))
		if(1)
			name = "borsch"
			set_ru_cases(list("борщ", "борща", "борщу", "борщ", "борщом", "борще"))
		if(2)
			name = "bortsch"
			set_ru_cases(list("борщь", "борщя", "борщю", "борщь", "борщём", "борще"))
		if(3)
			name = "borstch"
			set_ru_cases(list("боршч", "боршча", "боршчу", "боршч", "боршчом", "боршче"))
		if(4)
			name = "borsh"
			set_ru_cases(list("борш", "борша", "боршу", "борш", "боршом", "борше"))
		if(5)
			name = "borshch"
			set_ru_cases(list("борсч", "борсча", "борсчу", "борсч", "борсчом", "борсче"))
		if(6)
			name = "borscht"
			set_ru_cases(list("борщт", "борщта", "борщту", "борщт", "борщтом", "борщте"))

/obj/item/weapon/reagent_containers/food/snacks/soup/stew
	name = "Stew"
	cases = list("рагу", "рагу", "рагу", "рагу", "рагу", "рагу")
	gender = NEUTER
	desc = "Приятное и тёплое рагу. Полезное и наваристое."
	icon_state = "stew"
	filling_color = "#9e673a"
	bitesize = 10
	list_reagents = list("nutriment" = 10, "tomatojuice" = 5, "imidazoline" = 5, "water" = 5, "vitamin" = 5)

/obj/item/weapon/reagent_containers/food/snacks/soup/mushroomsoup
	name = "chantrelle soup"
	cases = list("суп из лисичек", "супа из лисичек", "супу из лисичек", "суп из лисичек", "супом из лисичек", "супе из лисичек")
	gender = MALE
	desc = "Вкусный и сытный грибной суп."
	icon_state = "mushroomsoup"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#e386bf"
	bitesize = 3
	list_reagents = list("plantmatter" = 8, "vitamin" = 4)

/obj/item/weapon/reagent_containers/food/snacks/soup/milosoup
	name = "Milosoup"
	cases = list("милосуп", "милосупа", "милосупу", "милосуп", "милосупом", "милосупе")
	gender = MALE
	desc = "Лучший суп во вселенной! Ням!!!"
	icon_state = "milosoup"
	trash = /obj/item/trash/snack_bowl
	bitesize = 4
	list_reagents = list("nutriment" = 8, "water" = 5, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/soup/meatballsoup
	name = "Meatball soup"
	cases = list("суп с фрикадельками", "супа с фрикадельками", "супу с фрикадельками", "суп с фрикадельками", "супом с фрикадельками", "супе с фрикадельками")
	gender = MALE
	desc = "У тебя есть яйца, парень, ЯЙЦА!"
	icon_state = "meatballsoup"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#785210"
	bitesize = 5
	list_reagents = list("protein" = 8, "water" = 5, "vitamin" = 4)

/obj/item/weapon/reagent_containers/food/snacks/soup/slimesoup
	name = "slime soup"
	cases = list("суп из слайма", "супа из слайма", "супу из слайма", "суп из слайма", "супом из слайма", "супе из слайма")
	gender = MALE
	desc = "Если воды нет под рукой, можно заменить её слезами."
	icon_state = "slimesoup"
	filling_color = "#c4dba0"
	bitesize = 5
	list_reagents = list("nutriment" = 4, "slimejelly" = 5, "water" = 10, "vitamin" = 4)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/soup/bloodsoup
	name = "Tomato soup"
	cases = list("томатный суп", "томатного супа", "томатному супу", "томатный суп", "томатным супом", "томатном супе")
	gender = MALE
	desc = "Пахнет медью."
	icon_state = "tomatosoup"
	filling_color = "#ff0000"
	bitesize = 5
	list_reagents = list("protein" = 2, "blood" = 10, "water" = 5, "vitamin" = 4)

/obj/item/weapon/reagent_containers/food/snacks/soup/tomatosoup
	name = "Tomato Soup"
	cases = list("томатный суп", "томатного супа", "томатному супу", "томатный суп", "томатным супом", "томатном супе")
	gender = MALE
	desc = "Пьёшь его и чувствуешь себя вампиром! Помидорным вампиром..."
	icon_state = "tomatosoup"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#d92929"
	bitesize = 3
	list_reagents = list("plantmatter" = 5, "tomatojuice" = 10, "vitamin" = 3)

/obj/item/weapon/reagent_containers/food/snacks/soup/clownstears
	name = "Clown's Tears"
	cases = list("слёзы клоуна", "слёз клоуна", "слезам клоуна", "слёзы клоуна", "слезами клоуна", "слезах клоуна")
	gender = PLURAL
	desc = "Не слишком-то смешно."
	icon_state = "clownstears"
	filling_color = "#c4fbff"
	bitesize = 5
	list_reagents = list("nutriment" = 4, "banana" = 5, "water" = 10, "vitamin" = 8)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/soup/vegetablesoup
	name = "Vegetable soup"
	cases = list("овощной суп", "овощного супа", "овощному супу", "овощной суп", "овощным супом", "овощном супе")
	gender = MALE
	desc = "Настоящее веганское блюдо." //TODO
	icon_state = "vegetablesoup"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#afc4b5"
	bitesize = 5
	list_reagents = list("plantmatter" = 8, "water" = 5, "vitamin" = 4)

/obj/item/weapon/reagent_containers/food/snacks/soup/nettlesoup
	name = "Nettle soup"
	cases = list("крапивный суп", "крапивного супа", "крапивному супу", "крапивный суп", "крапивным супом", "крапивном супе")
	gender = MALE
	desc = "Подумать только, ботаник мог бы забить вас до смерти одной из таких."
	icon_state = "nettlesoup"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#afc4b5"
	bitesize = 5
	list_reagents = list("plantmatter" = 8, "water" = 5, "tricordrazine" = 5, "vitamin" = 4)

/obj/item/weapon/reagent_containers/food/snacks/soup/mysterysoup
	name = "Mystery soup"
	cases = list("таинственный суп", "таинственного супа", "таинственному супу", "таинственный суп", "таинственным супом", "таинственном супе")
	gender = MALE
	desc = "Главная тайна — почему вы до сих пор его не едите?"
	icon_state = "mysterysoup"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#f082ff"
	bitesize = 5

/obj/item/weapon/reagent_containers/food/snacks/soup/mysterysoup/atom_init()
	. = ..()
	var/mysteryselect = pick(1,2,3,4,5,6,7,8,9,10)
	switch(mysteryselect)
		if(1)
			reagents.add_reagent("nutriment", 6)
			reagents.add_reagent("capsaicin", 3)
			reagents.add_reagent("tomatojuice", 2)
		if(2)
			reagents.add_reagent("nutriment", 6)
			reagents.add_reagent("frostoil", 3)
			reagents.add_reagent("tomatojuice", 2)
		if(3)
			reagents.add_reagent("nutriment", 5)
			reagents.add_reagent("water", 5)
			reagents.add_reagent("tricordrazine", 5)
		if(4)
			reagents.add_reagent("nutriment", 5)
			reagents.add_reagent("water", 10)
		if(5)
			reagents.add_reagent("nutriment", 2)
			reagents.add_reagent("banana", 10)
		if(6)
			reagents.add_reagent("nutriment", 6)
			reagents.add_reagent("blood", 10)
		if(7)
			reagents.add_reagent("slimejelly", 10)
			reagents.add_reagent("water", 10)
		if(8)
			reagents.add_reagent("carbon", 10)
			reagents.add_reagent("toxin", 10)
		if(9)
			reagents.add_reagent("nutriment", 5)
			reagents.add_reagent("tomatojuice", 10)
		if(10)
			reagents.add_reagent("nutriment", 6)
			reagents.add_reagent("tomatojuice", 5)
			reagents.add_reagent("imidazoline", 5)

/obj/item/weapon/reagent_containers/food/snacks/soup/wishsoup
	name = "Wish Soup"
	cases = list("суп желаний", "супа желаний", "супу желаний", "суп желаний", "супом желаний", "супе желаний")
	gender = MALE
	desc = "Хочу, чтобы это был суп."
	icon_state = "wishsoup"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#d1f4ff"
	bitesize = 5
	list_reagents = list("water" = 10)
	food_type = null


/obj/item/weapon/reagent_containers/food/snacks/soup/wishsoup/atom_init()
	. = ..()
	if(prob(25))
		src.desc = "Мечта сбылась!"
		reagents.add_reagent("nutriment", 8)
		reagents.add_reagent("vitamin", 1)

//END SOUPS

/obj/item/weapon/reagent_containers/food/snacks/hotchili
	name = "Hot Chili"
	cases = list("острое чили", "острого чили", "острому чили", "острое чили", "острым чили", "остром чили")
	gender = NEUTER
	desc = "Огненный техасский чили высшей категории!"
	icon_state = "hotchili"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#ff3c00"
	bitesize = 5
	list_reagents = list("plantmatter" = 6, "capsaicin" = 3, "tomatojuice" = 2, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/coldchili
	name = "Cold Chili"
	cases = list("холодное чили", "холодного чили", "холодному чили", "холодное чили", "холодным чили", "холодном чили")
	gender = NEUTER
	desc = "Эта ледяная каша едва ли может считаться жидкостью!"
	icon_state = "coldchili"
	filling_color = "#2b00ff"
	bitesize = 5
	trash = /obj/item/trash/snack_bowl
	list_reagents = list("plantmatter" = 6, "frostoil" = 3, "tomatojuice" = 2, "vitamin" = 2)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/* No more of this
/obj/item/weapon/reagent_containers/food/snacks/telebacon
	name = "Tele Bacon"
	desc = "It tastes a little odd but it is still delicious."
	icon_state = "bacon"
	var/obj/item/device/radio/beacon/bacon/baconbeacon
	bitesize = 2

/obj/item/weapon/reagent_containers/food/snacks/telebacon/atom_init()
	. = ..()
	reagents.add_reagent("nutriment", 4)
	baconbeacon = new /obj/item/device/radio/beacon/bacon(src)

/obj/item/weapon/reagent_containers/food/snacks/telebacon/On_Consume()
	if(!reagents.total_volume)
		baconbeacon.loc = usr
		baconbeacon.digest_delay()
*/

/obj/item/weapon/reagent_containers/food/snacks/monkeycube
	name = "monkey cube"
	cases = list("кубик обезьяны", "кубика обезьяны", "кубику обезьяны", "кубик обезьяны", "кубиком обезьяны", "кубике обезьяны")
	gender = MALE
	desc = "Просто добавьте воды!"
	icon_state = "monkeycube"
	bitesize = 12
	filling_color = "#adac7f"
	list_reagents = list("nutriment" = 10)

	var/wrapped = 0
	var/monkey_type = /mob/living/carbon/monkey

/obj/item/weapon/reagent_containers/food/snacks/monkeycube/afterattack(atom/target, mob/user, proximity, params)
	if(!proximity) return
	if(istype(target,/obj/structure/sink) && !wrapped)
		to_chat(user, "<span class='notice'>You place \the [name] under a stream of water...</span>")
		user.drop_from_inventory(src, get_turf(target))
		return Expand()
	..()

/obj/item/weapon/reagent_containers/food/snacks/monkeycube/entered_water_turf()
	Expand()

/obj/item/weapon/reagent_containers/food/snacks/monkeycube/attack_self(mob/user)
	if(wrapped)
		Unwrap(user)

/obj/item/weapon/reagent_containers/food/snacks/monkeycube/On_Consume(mob/M)
	to_chat(M, "<span class = 'warning'>Something inside of you suddently expands!</span>")

	if (ishuman(M))
		//Do not try to understand.
		var/obj/item/weapon/surprise = new/obj/item/weapon(M)
		var/mob/living/carbon/monkey/ook = new monkey_type(null) //no other way to get access to the vars, alas
		surprise.icon = ook.icon
		surprise.icon_state = ook.icon_state
		surprise.name = "malformed [ook.name]"
		var/ook_name = CASE(ook, NOMINATIVE_CASE)
		surprise.desc = "Выглядит как сильно деформированный [ook_name], маловатый для своего вида. Признаков жизни не подаёт."
		qdel(ook)	//rip nullspace monkey
		surprise.transform *= 0.6
		surprise.add_blood(M)
		var/mob/living/carbon/human/H = M
		var/obj/item/organ/external/BP = H.bodyparts_by_name[BP_CHEST]
		BP.fracture()
		for (var/obj/item/organ/internal/IO in BP.bodypart_organs)
			IO.take_damage(rand(IO.min_bruised_damage, IO.min_broken_damage + 1))

		if (!BP.hidden && prob(60)) //set it snuggly
			BP.hidden = surprise
			BP.cavity = 0
		else 		//someone is having a bad day
			BP.embed(surprise)
			BP.take_damage(30, 0, DAM_SHARP|DAM_EDGE, "Animal escaping the ribcage")
	else if (ismonkey(M))
		M.visible_message("<span class='danger'>[M] suddenly tears in half!</span>")
		var/mob/living/carbon/monkey/ook = new monkey_type(M.loc)
		ook.name = "malformed [ook.name]"
		ook.transform *= 0.6
		ook.add_blood(M)
		M.gib()
	..()

/obj/item/weapon/reagent_containers/food/snacks/monkeycube/proc/Expand()
	for(var/mob/M in viewers(src,7))
		to_chat(M, "<span class='rose'>\The [src] expands!</span>")
	new monkey_type(src)
	qdel(src)

/obj/item/weapon/reagent_containers/food/snacks/monkeycube/proc/Unwrap(mob/user)
	icon_state = "monkeycube"
	desc = "Просто добавьте воды!"
	to_chat(user, "You unwrap the cube.")
	wrapped = 0
	return

/obj/item/weapon/reagent_containers/food/snacks/monkeycube/wrapped
	desc = "Всё ещё завёрнут в какую-то бумагу."
	icon_state = "monkeycubewrap"
	wrapped = 1


/obj/item/weapon/reagent_containers/food/snacks/monkeycube/farwacube
	name = "farwa cube"
	cases = list("кубик фарвы", "кубика фарвы", "кубику фарвы", "кубик фарвы", "кубиком фарвы", "кубике фарвы")
	gender = MALE
	monkey_type = /mob/living/carbon/monkey/tajara

/obj/item/weapon/reagent_containers/food/snacks/monkeycube/wrapped/farwacube
	name = "farwa cube"
	cases = list("кубик фарвы", "кубика фарвы", "кубику фарвы", "кубик фарвы", "кубиком фарвы", "кубике фарвы")
	gender = MALE
	monkey_type = /mob/living/carbon/monkey/tajara


/obj/item/weapon/reagent_containers/food/snacks/monkeycube/stokcube
	name = "stok cube"
	cases = list("кубик стока", "кубика стока", "кубику стока", "кубик стока", "кубиком стока", "кубике стока")
	gender = MALE
	monkey_type = /mob/living/carbon/monkey/unathi

/obj/item/weapon/reagent_containers/food/snacks/monkeycube/wrapped/stokcube
	name = "stok cube"
	cases = list("кубик стока", "кубика стока", "кубику стока", "кубик стока", "кубиком стока", "кубике стока")
	gender = MALE
	monkey_type = /mob/living/carbon/monkey/unathi


/obj/item/weapon/reagent_containers/food/snacks/monkeycube/neaeracube
	name = "neaera cube"
	cases = list("кубик неэры", "кубика неэры", "кубику неэры", "кубик неэры", "кубиком неэры", "кубике неэры")
	gender = MALE
	monkey_type = /mob/living/carbon/monkey/skrell

/obj/item/weapon/reagent_containers/food/snacks/monkeycube/wrapped/neaeracube
	name = "neaera cube"
	cases = list("кубик неэры", "кубика неэры", "кубику неэры", "кубик неэры", "кубиком неэры", "кубике неэры")
	gender = MALE
	monkey_type = /mob/living/carbon/monkey/skrell


/obj/item/weapon/reagent_containers/food/snacks/spellburger
	name = "Spell Burger"
	cases = list("чаробургер", "чаробургера", "чаробургеру", "чаробургер", "чаробургером", "чаробургере")
	gender = MALE
	desc = "Это абсолютно точно Эй Нат!"
	icon_state = "spellburger"
	item_state = "spellburger"
	item_state_world = "spellburger_world"
	filling_color = "#d505ff"
	bitesize = 2
	list_reagents = list("nutriment" = 6, "vitamin" = 1)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/bigbiteburger
	name = "Big Bite Burger"
	cases = list("биг-байт бургер", "биг-байт бургера", "биг-байт бургеру", "биг-байт бургер", "биг-байт бургером", "биг-байт бургере")
	gender = MALE
	desc = "Забудьте про Биг Мак. ВОТ оно — будущее!"
	icon_state = "bigbiteburger"
	item_state = "bigbiteburger"
	item_state_world = "bigbiteburger_world"
	filling_color = "#e3d681"
	bitesize = 3
	list_reagents = list("nutriment" = 4, "protein" = 10, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/enchiladas
	name = "Enchiladas"
	cases = list("энчилада", "энчилады", "энчиладе", "энчиладу", "энчиладой", "энчиладе")
	gender = FEMALE
	desc = "Вива ла Мексика!"
	icon_state = "enchiladas"
	trash = /obj/item/trash/tray
	filling_color = "#a36a1f"
	bitesize = 4
	list_reagents = list("protein" = 8, "capsaicin" = 6)

/obj/item/weapon/reagent_containers/food/snacks/monkeysdelight
	name = "monkey's Delight"
	cases = list("восторг обезьяны", "восторга обезьяны", "восторгу обезьяны", "восторг обезьяны", "восторгом обезьяны", "восторге обезьяны")
	gender = MALE
	desc = "У-у-у и-и-и!"
	icon_state = "monkeysdelight"
	trash = /obj/item/trash/tray
	filling_color = "#5c3c11"
	bitesize = 6
	food_type = VERY_TASTY_FOOD
	list_reagents = list("nutriment" = 10, "banana" = 5, "blackpepper" = 1, "sodiumchloride" = 1, "vitamin" = 5)

/obj/item/weapon/reagent_containers/food/snacks/baguette
	name = "Baguette"
	cases = list("багет", "багета", "багету", "багет", "багетом", "багете")
	gender = MALE
	desc = "Приятного аппетита!"
	icon_state = "baguette"
	filling_color = "#e3d796"
	bitesize = 3
	list_reagents = list("nutriment" = 6, "blackpepper" = 1, "sodiumchloride" = 1, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/fishandchips
	name = "Fish and Chips"
	cases = list("рыба с картофелем фри", "рыбы с картофелем фри", "рыбе с картофелем фри", "рыбу с картофелем фри", "рыбой с картофелем фри", "рыбе с картофелем фри")
	gender = FEMALE
	desc = "Недурно, надо признать, дружище."
	icon_state = "fishandchips"
	filling_color = "#e3d796"
	bitesize = 3
	list_reagents = list("protein" = 6, "carpotoxin" = 3, "vitamin" = 2)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/sashimi
	name = "Carp sashimi"
	cases = list("сашими из карпа", "сашими из карпа", "сашими из карпа", "сашими из карпа", "сашими из карпа", "сашими из карпа")
	gender = NEUTER
	desc = "Отпразднуйте выживание после нападения враждебной инопланетной фауны, уложив себя в лазарет."
	icon_state = "sashimi"
	bitesize = 3
	list_reagents = list("protein" = 6, "capsaicin" = 3, "vitamin" = 2)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/sandwich
	name = "Sandwich"
	cases = list("сэндвич", "сэндвича", "сэндвичу", "сэндвич", "сэндвичем", "сэндвиче")
	gender = MALE
	desc = "Великое творение из мяса, сыра, хлеба и пары листьев салата! Артур Дент гордился бы."
	icon_state = "sandwich"
	filling_color = "#d9be29"
	bitesize = 2
	list_reagents = list("nutriment" = 6, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/toastedsandwich
	name = "Toasted Sandwich"
	cases = list("поджаренный сэндвич", "поджаренного сэндвича", "поджаренному сэндвичу", "поджаренный сэндвич", "поджаренным сэндвичем", "поджаренном сэндвиче")
	gender = MALE
	desc = "Вот бы сейчас ещё и перечницу."
	icon_state = "toastedsandwich"
	filling_color = "#d9be29"
	bitesize = 2
	list_reagents = list("nutriment" = 6, "carbon" = 2)

/obj/item/weapon/reagent_containers/food/snacks/grilledcheese
	name = "Grilled Cheese Sandwich"
	cases = list("горячий сэндвич с сыром", "горячего сэндвича с сыром", "горячему сэндвичу с сыром", "горячий сэндвич с сыром", "горячим сэндвичем с сыром", "горячем сэндвиче с сыром")
	gender = MALE
	desc = "Отлично сочетается с томатным супом!"
	icon_state = "toastedsandwich"
	filling_color = "#d9be29"
	bitesize = 2
	list_reagents = list("nutriment" = 7, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/rofflewaffles
	name = "Roffle Waffles"
	cases = list("роффл-вафли", "роффл-вафель", "роффл-вафлям", "роффл-вафли", "роффл-вафлями", "роффл-вафлях")
	gender = PLURAL
	desc = "Вафли от компании Roffle Co."
	icon_state = "rofflewaffles"
	trash = /obj/item/trash/waffles
	filling_color = "#ff00f7"
	bitesize = 4
	list_reagents = list("nutriment" = 8, "psilocybin" = 8, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/jelliedtoast
	name = "Jellied Toast"
	cases = list("тост с джемом", "тоста с джемом", "тосту с джемом", "тост с джемом", "тостом с джемом", "тосте с джемом")
	gender = MALE
	desc = "Ломтик хлеба, намазанный вкусным джемом."
	icon_state = "jellytoast"
	trash = /obj/item/trash/plate
	filling_color = "#b572ab"
	bitesize = 3
	list_reagents = list("nutriment" = 1, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/jelliedtoast/cherry
	list_reagents = list("cherryjelly" = 5)

/obj/item/weapon/reagent_containers/food/snacks/jelliedtoast/slime
	list_reagents = list("slimejelly" = 5)

/obj/item/weapon/reagent_containers/food/snacks/jellyburger
	name = "Jelly Burger"
	cases = list("бургер с желе", "бургера с желе", "бургеру с желе", "бургер с желе", "бургером с желе", "бургере с желе")
	gender = MALE
	desc = "Кулинарный восторг..?"
	icon_state = "jellyburger"
	item_state = "jellyburger"
	item_state_world = "jellyburger_world"
	filling_color = "#b572ab"
	bitesize = 2
	list_reagents = list("nutriment" = 5)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/jellyburger/slime
	list_reagents = list("slimejelly" = 5)

/obj/item/weapon/reagent_containers/food/snacks/jellyburger/cherry
	list_reagents = list("cherryjelly" = 5)

/obj/item/weapon/reagent_containers/food/snacks/stewedsoymeat
	name = "Stewed Soy Meat"
	cases = list("тушёное соевое мясо", "тушёного соевого мяса", "тушёному соевому мясу", "тушёное соевое мясо", "тушёным соевым мясом", "тушёном соевом мясе")
	gender = NEUTER
	desc = "Даже невегетарианцам это ПОНРАВИТСЯ!"
	icon_state = "stewedsoymeat"
	trash = /obj/item/trash/plate
	bitesize = 2
	list_reagents = list("plantmatter" = 8)

/obj/item/weapon/reagent_containers/food/snacks/boiledspagetti
	name = "Boiled Spaghetti"
	cases = list("варёные спагетти", "варёных спагетти", "варёным спагетти", "варёные спагетти", "варёными спагетти", "варёных спагетти")
	gender = PLURAL
	desc = "Простая тарелка макарон — тоска зелёная."
	icon_state = "spagettiboiled"
	trash = /obj/item/trash/plate
	filling_color = "#fcee81"
	bitesize = 2
	list_reagents = list("plantmatter" = 2, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/boiledrice
	name = "Boiled Rice"
	cases = list("варёный рис", "варёного риса", "варёному рису", "варёный рис", "варёным рисом", "варёном рисе")
	gender = MALE
	desc = "Скучное блюдо из скучного риса."
	icon_state = "boiledrice"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#fffbdb"
	bitesize = 2
	list_reagents = list("plantmatter" = 5, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/sushi
	name = "Sushi"
	cases = list("суши", "суши", "суши", "суши", "суши", "суши")
	gender = PLURAL
	desc = "Традиционное японское блюдо из приправленного уксусом риса с различными ингредиентами, в основном морепродуктами."
	icon_state = "sushi"
	filling_color = "#fffbdb"
	bitesize = 2
	list_reagents = list("nutriment" = 10, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/ricepudding
	name = "Rice Pudding"
	cases = list("рисовый пудинг", "рисового пудинга", "рисовому пудингу", "рисовый пудинг", "рисовым пудингом", "рисовом пудинге")
	gender = MALE
	desc = "Где джем?!"
	icon_state = "rpudding"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#fffbdb"
	bitesize = 2
	list_reagents = list("plantmatter" = 4, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/pastatomato
	name = "Spaghetti"
	cases = list("спагетти с томатами", "спагетти с томатами", "спагетти с томатами", "спагетти с томатами", "спагетти с томатами", "спагетти с томатами")
	gender = PLURAL
	desc = "Спагетти с толчёными помидорами. Прямо как готовил ваш отец-тиран!"
	icon_state = "pastatomato"
	trash = /obj/item/trash/plate
	filling_color = "#de4545"
	bitesize = 4
	list_reagents = list("plantmatter" = 6, "tomatojuice" = 10, "vitamin" = 4)

/obj/item/weapon/reagent_containers/food/snacks/meatballspagetti
	name = "Spaghetti & Meatballs"
	cases = list("спагетти с фрикадельками", "спагетти с фрикадельками", "спагетти с фрикадельками", "спагетти с фрикадельками", "спагетти с фрикадельками", "спагетти с фрикадельками")
	gender = PLURAL
	desc = "Вот это я понимаю — отличная фрикаделька!"
	icon_state = "meatballspagetti"
	trash = /obj/item/trash/plate
	filling_color = "#de4545"
	bitesize = 2
	list_reagents = list("protein" = 8, "vitamin" = 4)

/obj/item/weapon/reagent_containers/food/snacks/spesslaw
	name = "Spesslaw"
	cases = list("космический закон", "космического закона", "космическому закону", "космический закон", "космическим законом", "космическом законе")
	gender = MALE
	desc = "Любимое блюдо юриста."
	icon_state = "spesslaw"
	filling_color = "#de4545"
	bitesize = 2
	list_reagents = list("protein" = 8, "vitamin" = 4)

/obj/item/weapon/reagent_containers/food/snacks/poppypretzel
	name = "Poppy Pretzel"
	cases = list("крендель с маком", "кренделя с маком", "кренделю с маком", "крендель с маком", "кренделем с маком", "кренделе с маком")
	gender = MALE
	desc = "Большой мягкий крендель, усыпанный МАКОМ!"
	icon_state = "poppypretzel"
	filling_color = "#ab7d2e"
	bitesize = 2
	list_reagents = list("plantmatter" = 5)

/obj/item/weapon/reagent_containers/food/snacks/carrotfries
	name = "Carrot Fries"
	cases = list("морковь фри", "моркови фри", "моркови фри", "морковь фри", "морковью фри", "моркови фри")
	gender = FEMALE
	desc = "Вкусная соломка фри из свежей моркови."
	icon_state = "carrotfries"
	trash = /obj/item/trash/plate
	filling_color = "#faa005"
	bitesize = 2
	list_reagents = list("plantmatter" = 3, "imidazoline" = 3, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/superbiteburger
	name = "Super Bite Burger"
	cases = list("супер-байт бургер", "супер-байт бургера", "супер-байт бургеру", "супер-байт бургер", "супер-байт бургером", "супер-байт бургере")
	gender = MALE
	desc = "Целая гора бургера. ЕДА!"
	icon_state = "superbiteburger"
	item_state = "superbiteburger"
	item_state_world = "superbiteburger_world"
	filling_color = "#cca26a"
	bitesize = 10
	list_reagents = list("nutriment" = 32, "cheese" = 4, "protein" = 16, "vitamin" = 5)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/candiedapple
	name = "Candied Apple"
	cases = list("яблоко в карамели", "яблока в карамели", "яблоку в карамели", "яблоко в карамели", "яблоком в карамели", "яблоке в карамели")
	gender = NEUTER
	desc = "Яблоко, покрытое сладкой сахарной глазурью."
	icon_state = "candiedapple"
	filling_color = "#f21873"
	bitesize = 3
	list_reagents = list("nutriment" = 3, "sugar" = 2)

/obj/item/weapon/reagent_containers/food/snacks/applepie
	name = "Apple Pie"
	cases = list("яблочный пирог", "яблочного пирога", "яблочному пирогу", "яблочный пирог", "яблочным пирогом", "яблочном пироге")
	gender = MALE
	desc = "Пирог со сладкой-сладкой любовью... или яблоками."
	icon_state = "applepie"
	filling_color = "#e0edc5"
	bitesize = 3
	list_reagents = list("nutriment" = 10, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/cherrypie
	name = "Cherry Pie"
	cases = list("вишнёвый пирог", "вишнёвого пирога", "вишнёвому пирогу", "вишнёвый пирог", "вишнёвым пирогом", "вишнёвом пироге")
	gender = MALE
	desc = "Настолько вкусный, что доводит взрослых мужчин до слёз."
	icon_state = "cherrypie"
	filling_color = "#ff525a"
	bitesize = 3
	list_reagents = list("nutriment" = 10, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/twobread
	name = "Two Bread"
	cases = list("двойной хлеб", "двойного хлеба", "двойному хлебу", "двойной хлеб", "двойным хлебом", "двойном хлебе")
	gender = MALE
	desc = "Очень горький и винный."
	icon_state = "twobread"
	filling_color = "#dbcc9a"
	bitesize = 3
	list_reagents = list("nutriment" = 2, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/jellysandwich
	name = "Jelly Sandwich"
	cases = list("сэндвич с желе", "сэндвича с желе", "сэндвичу с желе", "сэндвич с желе", "сэндвичем с желе", "сэндвиче с желе")
	gender = MALE
	desc = "Жаль, что к нему нет арахисовой пасты..."
	icon_state = "jellysandwich"
	trash = /obj/item/trash/plate
	filling_color = "#9e3a78"
	bitesize = 3
	list_reagents = list("nutriment" = 2, "vitamin" = 2)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/jellysandwich/slime
	list_reagents = list("slimejelly" = 5)

/obj/item/weapon/reagent_containers/food/snacks/jellysandwich/cherry
	list_reagents = list("cherryjelly" = 5)

/obj/item/weapon/reagent_containers/food/snacks/boiledslimecore
	name = "Boiled slime Core"
	cases = list("варёное ядро слайма", "варёного ядра слайма", "варёному ядру слайма", "варёное ядро слайма", "варёным ядром слайма", "варёном ядре слайма")
	gender = NEUTER
	desc = "Варёная красная штука."
	icon_state = "boiledslimecore"
	bitesize = 3
	list_reagents = list("slimejelly" = 5)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/mint
	name = "mint"
	cases = list("мятная конфета", "мятной конфеты", "мятной конфете", "мятную конфету", "мятной конфетой", "мятной конфете")
	gender = FEMALE
	desc = "Тончайшая, словно вафля."
	icon_state = "mint"
	filling_color = "#f2f2f2"
	bitesize = 1
	trash = /obj/item/trash/plate
	list_reagents = list("minttoxin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/plumphelmetbiscuit
	name = "plump helmet biscuit"
	cases = list("печенье из толстошлемника", "печенья из толстошлемника", "печенью из толстошлемника", "печенье из толстошлемника", "печеньем из толстошлемника", "печенье из толстошлемника")
	gender = NEUTER
	desc = "Превосходно приготовленное печенье из толстошлемника. Ингредиенты — исключительно мелко нарезанный толстошлемник и отборная мука из дворфийской пшеницы."
	icon_state = "phelmbiscuit"
	filling_color = "#cfb4c4"
	bitesize = 2
	food_type = NATURAL_FOOD
	food_moodlet = /datum/mood_event/natural_food


/obj/item/weapon/reagent_containers/food/snacks/plumphelmetbiscuit/atom_init()
	. = ..()
	if(prob(10))
		name = "exceptional plump helmet biscuit"
		set_ru_cases(list("исключительное печенье из толстошлемника", "исключительного печенья из толстошлемника", "исключительному печенью из толстошлемника", "исключительное печенье из толстошлемника", "исключительным печеньем из толстошлемника", "исключительном печенье из толстошлемника"))
		desc = "Микроволновку охватило странное настроение! Она испекла исключительное печенье из толстошлемника!"
		reagents.add_reagent("nutriment", 8)
		reagents.add_reagent("tricordrazine", 5)
	else
		reagents.add_reagent("nutriment", 5)

/obj/item/weapon/reagent_containers/food/snacks/chawanmushi
	name = "chawanmushi"
	cases = list("тяванмуси", "тяванмуси", "тяванмуси", "тяванмуси", "тяванмуси", "тяванмуси")
	gender = NEUTER
	desc = "Легендарный яичный заварной крем, превращающий врагов в друзей. Пожалуй, слишком горячий для кошки."
	icon_state = "chawanmushi"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#f0f2e4"
	bitesize = 1
	food_type = VERY_TASTY_FOOD
	list_reagents = list("nutriment" = 5)

/obj/item/weapon/reagent_containers/food/snacks/tossedsalad
	name = "tossed salad"
	cases = list("лёгкий салат", "лёгкого салата", "лёгкому салату", "лёгкий салат", "лёгким салатом", "лёгком салате")
	gender = MALE
	desc = "Простой и правильный салат с кусочками моркови, помидора и яблока. Веганский!"
	icon_state = "herbsalad"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#76b87f"
	bitesize = 3
	list_reagents = list("plantmatter" = 8, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/validsalad
	name = "valid salad"
	cases = list("валидный салат", "валидного салата", "валидному салату", "валидный салат", "валидным салатом", "валидном салате")
	gender = MALE
	desc = "Всего лишь салат из сомнительных «травок» с фрикадельками и жареной картошкой. Ничего подозрительного."
	icon_state = "validsalad"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#76b87f"
	bitesize = 3
	list_reagents = list("plantmatter" = 8, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/olivyesalad
	name = "Olivye salad"
	cases = list("салат оливье", "салата оливье", "салату оливье", "салат оливье", "салатом оливье", "салате оливье")
	gender = MALE
	desc = "Традиционный салат русской кухни."
	icon_state = "olivyesalad"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#76b87f"
	bitesize = 3
	list_reagents = list("plantmatter" = 9, "vitamin" = 1, "protein" = 5)

/obj/item/weapon/reagent_containers/food/snacks/appletart
	name = "golden apple streusel tart"
	cases = list("тарт с золотым яблоком и штрейзелем", "тарта с золотым яблоком и штрейзелем", "тарту с золотым яблоком и штрейзелем", "тарт с золотым яблоком и штрейзелем", "тартом с золотым яблоком и штрейзелем", "тарте с золотым яблоком и штрейзелем")
	gender = MALE
	desc = "Вкусный десерт, который не пройдёт через металлодетектор."
	icon_state = "gappletart"
	trash = /obj/item/trash/plate
	filling_color = "#ffff00"
	bitesize = 3
	list_reagents = list("plantmatter" = 8, "gold" = 5, "vitamin" = 4)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/////////////////////////////////////////////////Sliceable////////////////////////////////////////
// All the food items that can be sliced into smaller bits like Meatbread and Cheesewheels

/obj/item/weapon/reagent_containers/food/snacks/sliceable
	w_class = SIZE_SMALL
	var/obj/item/weapon/storage/internal/sliceable/storage

/obj/item/weapon/storage/internal/sliceable
	name = "sliceable inventory"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/atom_init()
	. = ..()
	storage = new /obj/item/weapon/storage/internal/sliceable(src)
	storage.set_slots(5, w_class - 1)

/obj/item/weapon/reagent_containers/food/snacks/sliceable/MouseDrop(obj/over_object)
	if (!storage.handle_mousedrop(usr, over_object))
		..()

/obj/item/weapon/reagent_containers/food/snacks/proc/try_slice(obj/item/weapon/W, mob/user)
	user.SetNextMove(CLICK_CD_ACTION)
	if((slices_num <= 0 || !slices_num) || !slice_path)
		return FALSE
	var/inaccurate = FALSE
	if(!iscutter(W))
		inaccurate = TRUE

	if ( \
			!isturf(src.loc) || \
			!(locate(/obj/structure/table) in src.loc) && \
			!(locate(/obj/machinery/optable) in src.loc) && \
			!(locate(/obj/item/weapon/storage/visuals/tray) in src.loc) \
		)
		to_chat(user, "<span class='rose'>You cannot slice [src] here! You need a table or at least a tray to do it.</span>")
		return FALSE
	var/slices_lost = 0
	if(W.sharp)
		if(inaccurate)
			slices_lost = rand(1, min(1, round(slices_num * 0.5)))
			if(istype(W, /obj/item/weapon/melee/energy/sword))
				playsound(user, 'sound/items/esword_cutting.ogg', VOL_EFFECTS_MASTER, null, FALSE)
			else
				playsound(user, 'sound/items/shard_cutting.ogg', VOL_EFFECTS_MASTER, null, FALSE)
		else
			playsound(src, pick(SOUNDIN_KNIFE_CUTTING), VOL_EFFECTS_MASTER, null, FALSE)
		if(do_after(user, 35, target = src, can_move = FALSE))
			if(!inaccurate)
				user.visible_message("<span class='info'>[user] slices \the [src]!</span>", "<span class='notice'>You slice \the [src]!</span>")
			else
				user.visible_message("<span class='info'>[user] inaccurately slices \the [src] with [W]!</span>", "<span class='notice'>You inaccurately slice \the [src] with your [W]!</span>")
			var/reagents_per_slice = reagents.total_volume/slices_num
			for(var/i=1 to (slices_num-slices_lost))
				var/obj/slice = new slice_path (src.loc)
				reagents.trans_to(slice,reagents_per_slice)
			qdel(src)

/obj/item/weapon/reagent_containers/food/snacks/sliceable/attackby(obj/item/I, mob/user, params)
	if(user.a_intent == INTENT_HARM)
		return ..()

	var/holding = user.get_active_hand()
	if(!holding)
		return
	if(storage.can_be_inserted(holding))
		storage.handle_item_insertion(holding)

/obj/item/weapon/reagent_containers/food/snacks/sliceable/Destroy()
	storage.close_all()
	for(var/obj/item/I in storage)
		storage.remove_from_storage(I, get_turf(src))
	QDEL_NULL(storage)
	return ..()

// === BREAD ===

/obj/item/weapon/reagent_containers/food/snacks/sliceable/bread
	name = "Bread"
	cases = list("хлеб", "хлеба", "хлебу", "хлеб", "хлебом", "хлебе")
	gender = MALE
	desc = "Обычный старый добрый земной хлеб."
	icon_state = "Some plain old Earthen bread."
	icon_state = "bread"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/breadslice
	slices_num = 5
	filling_color = "#ffe396"
	bitesize = 2
	list_reagents = list("nutriment" = 12)


/obj/item/weapon/reagent_containers/food/snacks/breadslice
	name = "Bread slice"
	cases = list("ломтик хлеба", "ломтика хлеба", "ломтику хлеба", "ломтик хлеба", "ломтиком хлеба", "ломтике хлеба")
	gender = MALE
	desc = "Кусочек дома."
	icon_state = "breadslice"
	trash = /obj/item/trash/plate
	filling_color = "#d27332"
	bitesize = 2

/obj/item/weapon/reagent_containers/food/snacks/sliceable/bread/cheese
	name = "Cream Cheese Bread"
	cases = list("хлеб со сливочным сыром", "хлеба со сливочным сыром", "хлебу со сливочным сыром", "хлеб со сливочным сыром", "хлебом со сливочным сыром", "хлебе со сливочным сыром")
	gender = MALE
	desc = "Ням-ням-ням!"
	icon_state = "creamcheesebread"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/breadslice/cheese
	filling_color = "#fff896"
	list_reagents = list("nutriment" = 20, "cheese" = 10)

/obj/item/weapon/reagent_containers/food/snacks/breadslice/cheese
	name = "Cream Cheese Bread slice"
	cases = list("ломтик хлеба со сливочным сыром", "ломтика хлеба со сливочным сыром", "ломтику хлеба со сливочным сыром", "ломтик хлеба со сливочным сыром", "ломтиком хлеба со сливочным сыром", "ломтике хлеба со сливочным сыром")
	gender = MALE
	desc = "Кусочек вкуснятины!"
	icon_state = "creamcheesebreadslice"
	filling_color = "#fff896"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/bread/meat
	name = "meatbread loaf"
	cases = list("буханка мясного хлеба", "буханки мясного хлеба", "буханке мясного хлеба", "буханку мясного хлеба", "буханкой мясного хлеба", "буханке мясного хлеба")
	gender = FEMALE
	desc = "Кулинарная основа каждого уважающего себя красноречивого джентльмена."
	icon_state = "meatbread"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/breadslice/meat
	filling_color = "#ff7575"
	list_reagents = list("protein" = 20, "nutriment" = 10, "vitamin" = 5)

/obj/item/weapon/reagent_containers/food/snacks/breadslice/meat
	name = "meatbread slice"
	cases = list("ломтик мясного хлеба", "ломтика мясного хлеба", "ломтику мясного хлеба", "ломтик мясного хлеба", "ломтиком мясного хлеба", "ломтике мясного хлеба")
	gender = MALE
	desc = "Ломтик вкусного мясного хлеба."
	icon_state = "meatbreadslice"
	filling_color = "#ff7575"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/bread/xeno
	name = "xenomeatbread loaf"
	cases = list("буханка ксеномясного хлеба", "буханки ксеномясного хлеба", "буханке ксеномясного хлеба", "буханку ксеномясного хлеба", "буханкой ксеномясного хлеба", "буханке ксеномясного хлеба")
	gender = FEMALE
	desc = "Кулинарная основа каждого уважающего себя красноречивого джентльмена. Особо еретическая."
	icon_state = "xenomeatbread"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/breadslice/xeno
	filling_color = "#8aff75"
	list_reagents = list("protein" = 20, "nutriment" = 10, "vitamin" = 5, "xenojelly_un" = 5)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/breadslice/xeno
	name = "xenomeatbread slice"
	cases = list("ломтик ксеномясного хлеба", "ломтика ксеномясного хлеба", "ломтику ксеномясного хлеба", "ломтик ксеномясного хлеба", "ломтиком ксеномясного хлеба", "ломтике ксеномясного хлеба")
	gender = MALE
	desc = "Ломтик вкусного мясного хлеба. Особо еретический."
	icon_state = "xenobreadslice"
	filling_color = "#8aff75"
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/sliceable/bread/spider
	name = "spider meat loaf"
	cases = list("буханка хлеба из паучьего мяса", "буханки хлеба из паучьего мяса", "буханке хлеба из паучьего мяса", "буханку хлеба из паучьего мяса", "буханкой хлеба из паучьего мяса", "буханке хлеба из паучьего мяса")
	gender = FEMALE
	desc = "Успокаивающе зелёная буханка, сделанная из паучьего мяса."
	icon_state = "spidermeatbread"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/breadslice/spider
	list_reagents = list("protein" = 20, "nutriment" = 10, "vitamin" = 5, "toxin" = 15)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/breadslice/spider
	name = "spider meat bread slice"
	cases = list("ломтик хлеба из паучьего мяса", "ломтика хлеба из паучьего мяса", "ломтику хлеба из паучьего мяса", "ломтик хлеба из паучьего мяса", "ломтиком хлеба из паучьего мяса", "ломтике хлеба из паучьего мяса")
	gender = MALE
	desc = "Ломтик хлеба из существа, которое, скорее всего, до сих пор желает вам смерти."
	icon_state = "xenobreadslice"
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food


/obj/item/weapon/reagent_containers/food/snacks/sliceable/bread/banana
	name = "Banana-nut bread"
	cases = list("бананово-ореховый хлеб", "бананово-орехового хлеба", "бананово-ореховому хлебу", "бананово-ореховый хлеб", "бананово-ореховым хлебом", "бананово-ореховом хлебе")
	gender = MALE
	desc = "Божественное и сытное угощение."
	icon_state = "bananabread"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/breadslice/banana
	filling_color = "#ede5ad"
	list_reagents = list("banana" = 20, "nutriment" = 20)

/obj/item/weapon/reagent_containers/food/snacks/breadslice/banana
	name = "Banana-nut bread slice"
	cases = list("ломтик бананово-орехового хлеба", "ломтика бананово-орехового хлеба", "ломтику бананово-орехового хлеба", "ломтик бананово-орехового хлеба", "ломтиком бананово-орехового хлеба", "ломтике бананово-орехового хлеба")
	gender = MALE
	desc = "Ломтик вкусного бананового хлеба."
	icon_state = "bananabreadslice"
	filling_color = "#ede5ad"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/bread/tofu
	name = "Tofubread"
	cases = list("тофу-хлеб", "тофу-хлеба", "тофу-хлебу", "тофу-хлеб", "тофу-хлебом", "тофу-хлебе")
	gender = MALE
	desc = "Как мясной хлеб, только для вегетарианцев. Суперспособности не гарантируются."
	icon_state = "Like meatbread but for vegetarians. Not guaranteed to give superpowers."
	icon_state = "tofubread"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/breadslice/tofu
	filling_color = "#f7ffe0"
	list_reagents = list("plantmatter" = 20, "vitamin" = 10)

/obj/item/weapon/reagent_containers/food/snacks/breadslice/tofu
	name = "Tofubread slice"
	cases = list("ломтик тофу-хлеба", "ломтика тофу-хлеба", "ломтику тофу-хлеба", "ломтик тофу-хлеба", "ломтиком тофу-хлеба", "ломтике тофу-хлеба")
	gender = MALE
	desc = "Ломтик вкусного тофу-хлеба."
	icon_state = "tofubreadslice"
	filling_color = "#f7ffe0"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/bread/kulich
	name = "Kulich"
	cases = list("кулич", "кулича", "куличу", "кулич", "куличом", "куличе")
	gender = MALE
	desc = "Большой праздничный кекс цилиндрической формы."
	icon_state = "kulich"
	item_state_world = "kulich_world"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/breadslice/kulich
	filling_color = "#ede5ad"
	list_reagents = list("sugar" = 10, "nutriment" = 25)

/obj/item/weapon/reagent_containers/food/snacks/breadslice/kulich
	name = "Kulich slice"
	cases = list("ломтик кулича", "ломтика кулича", "ломтику кулича", "ломтик кулича", "ломтиком кулича", "ломтике кулича")
	gender = MALE
	desc = "Ломтик вкусного кулича."
	icon_state = "kulichslice"
	item_state_world = "kulichslice_world"
	item_state = "kulich"
	filling_color = "#ede5ad"
	trash = null

// === CAKE ===

/obj/item/weapon/reagent_containers/food/snacks/sliceable/cake
	name = "Vanilla Cake"
	cases = list("ванильный торт", "ванильного торта", "ванильному торту", "ванильный торт", "ванильным тортом", "ванильном торте")
	gender = MALE
	desc = "Обычный торт — и это не ложь."
	icon_state = "plaincake"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/cakeslice
	slices_num = 5
	filling_color = "#f7edd5"
	bitesize = 2
	list_reagents = list("nutriment" = 20, "sugar" = 5)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/cakeslice
	name = "Vanilla Cake slice"
	cases = list("кусочек ванильного торта", "кусочка ванильного торта", "кусочку ванильного торта", "кусочек ванильного торта", "кусочком ванильного торта", "кусочке ванильного торта")
	gender = MALE
	desc = "Просто кусочек торта — хватит на всех."
	icon_state = "plaincake_slice"
	trash = /obj/item/trash/plate
	filling_color = "#f7edd5"
	bitesize = 2
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/sliceable/cake/birthday
	name = "Birthday Cake"
	cases = list("праздничный торт", "праздничного торта", "праздничному торту", "праздничный торт", "праздничным тортом", "праздничном торте")
	gender = MALE
	desc = "С днём рождения..."
	icon_state = "birthdaycake"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/cakeslice/birthday
	filling_color = "#ffd6d6"
	list_reagents = list("nutriment" = 20, "sprinkles" = 10, "sugar" = 5)
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/cakeslice/birthday
	name = "Birthday Cake slice"
	cases = list("кусочек праздничного торта", "кусочка праздничного торта", "кусочку праздничного торта", "кусочек праздничного торта", "кусочком праздничного торта", "кусочке праздничного торта")
	gender = MALE
	desc = "Кусочек вашего дня рождения."
	icon_state = "birthdaycakeslice"
	filling_color = "#ffd6d6"
	food_type = VERY_TASTY_FOOD
	food_moodlet = /datum/mood_event/very_tasty_food

/obj/item/weapon/reagent_containers/food/snacks/sliceable/cake/apple
	name = "Apple Cake"
	cases = list("яблочный торт", "яблочного торта", "яблочному торту", "яблочный торт", "яблочным тортом", "яблочном торте")
	gender = MALE
	desc = "Торт с яблоками."
	icon_state = "applecake"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/cakeslice/apple
	filling_color = "#ebf5b8"
	list_reagents = list("nutriment" = 20, "vitamin" = 5)

/obj/item/weapon/reagent_containers/food/snacks/cakeslice/apple
	name = "Apple Cake slice"
	cases = list("кусочек яблочного торта", "кусочка яблочного торта", "кусочку яблочного торта", "кусочек яблочного торта", "кусочком яблочного торта", "кусочке яблочного торта")
	gender = MALE
	desc = "Кусочек божественного торта."
	icon_state = "applecakeslice"
	filling_color = "#ebf5b8"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/cake/pumpkin
	name = "Pumpkin Pie"
	cases = list("тыквенный пирог", "тыквенного пирога", "тыквенному пирогу", "тыквенный пирог", "тыквенным пирогом", "тыквенном пироге")
	gender = MALE
	desc = "Вкусное угощение для осенних месяцев."
	icon_state = "pumpkinpie"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/cakeslice/pumpkin
	filling_color = "#f5b951"
	list_reagents = list("nutriment" = 5, "vitamin" = 5, "sugar" = 5)

/obj/item/weapon/reagent_containers/food/snacks/cakeslice/pumpkin
	name = "Pumpkin Pie slice"
	cases = list("кусочек тыквенного пирога", "кусочка тыквенного пирога", "кусочку тыквенного пирога", "кусочек тыквенного пирога", "кусочком тыквенного пирога", "кусочке тыквенного пирога")
	gender = MALE
	desc = "Кусочек тыквенного пирога со взбитыми сливками сверху. Совершенство."
	icon_state = "pumpkinpieslice"
	filling_color = "#f5b951"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/cake/carrot
	name = "Carrot Cake"
	cases = list("морковный торт", "морковного торта", "морковному торту", "морковный торт", "морковным тортом", "морковном торте")
	gender = MALE
	desc = "Любимый десерт одного шустрого кролика. Не ложь."
	icon_state = "carrotcake"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/cakeslice/carrot
	filling_color = "#ffd675"
	list_reagents = list("nutriment" = 20, "imidazoline" = 10, "vitamin" = 5)

/obj/item/weapon/reagent_containers/food/snacks/cakeslice/carrot
	name = "Carrot Cake slice"
	cases = list("кусочек морковного торта", "кусочка морковного торта", "кусочку морковного торта", "кусочек морковного торта", "кусочком морковного торта", "кусочке морковного торта")
	gender = MALE
	desc = "Морковный кусочек морковного торта — морковь полезна для глаз! И тоже не ложь."
	icon_state = "carrotcake_slice"
	filling_color = "#ffd675"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/cake/brain
	name = "Brain Cake"
	cases = list("мозговой торт", "мозгового торта", "мозговому торту", "мозговой торт", "мозговым тортом", "мозговом торте")
	gender = MALE
	desc = "Мягкое тортоподобное нечто."
	icon_state = "braincake"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/cakeslice/brain
	filling_color = "#e6aedb"
	list_reagents = list("protein" = 10, "nutriment" = 10, "alkysine" = 10, "vitamin" = 5)
	food_type = VERY_TASTY_FOOD

/obj/item/weapon/reagent_containers/food/snacks/cakeslice/brain
	name = "Brain Cake slice"
	cases = list("кусочек мозгового торта", "кусочка мозгового торта", "кусочку мозгового торта", "кусочек мозгового торта", "кусочком мозгового торта", "кусочке мозгового торта")
	gender = MALE
	desc = "Позвольте рассказать вам кое-что о прионах. ОНИ ВКУСНЫЕ."
	icon_state = "braincakeslice"
	filling_color = "#e6aedb"
	food_type = VERY_TASTY_FOOD

/obj/item/weapon/reagent_containers/food/snacks/sliceable/cake/cheese
	name = "Cheese Cake"
	cases = list("чизкейк", "чизкейка", "чизкейку", "чизкейк", "чизкейком", "чизкейке")
	gender = MALE
	desc = "ОПАСНО сырный."
	icon_state = "cheesecake"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/cakeslice/cheese
	filling_color = "#faf7af"
	list_reagents = list("nutriment" = 20, "cheese" = 10)

/obj/item/weapon/reagent_containers/food/snacks/cakeslice/cheese
	name = "Cheese Cake slice"
	cases = list("кусочек чизкейка", "кусочка чизкейка", "кусочку чизкейка", "кусочек чизкейка", "кусочком чизкейка", "кусочке чизкейка")
	gender = MALE
	desc = "Кусочек чистого сырного удовольствия."
	icon_state = "cheesecake_slice"
	filling_color = "#faf7af"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/cake/orange
	name = "Orange Cake"
	cases = list("апельсиновый торт", "апельсинового торта", "апельсиновому торту", "апельсиновый торт", "апельсиновым тортом", "апельсиновом торте")
	gender = MALE
	desc = "Торт с добавлением апельсина."
	icon_state = "orangecake"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/cakeslice/orange
	filling_color = "#fada8e"
	list_reagents = list("nutriment" = 20, "vitamin" = 5)

/obj/item/weapon/reagent_containers/food/snacks/cakeslice/orange
	name = "Orange Cake slice"
	cases = list("кусочек апельсинового торта", "кусочка апельсинового торта", "кусочку апельсинового торта", "кусочек апельсинового торта", "кусочком апельсинового торта", "кусочке апельсинового торта")
	gender = MALE
	desc = "Просто кусочек торта — хватит на всех."
	icon_state = "orangecake_slice"
	filling_color = "#fada8e"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/cake/lime
	name = "Lime Cake"
	cases = list("лаймовый торт", "лаймового торта", "лаймовому торту", "лаймовый торт", "лаймовым тортом", "лаймовом торте")
	gender = MALE
	desc = "Торт с добавлением лайма."
	icon_state = "limecake"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/cakeslice/lime
	filling_color = "#cbfa8e"
	list_reagents = list("nutriment" = 20, "vitamin" = 5)

/obj/item/weapon/reagent_containers/food/snacks/cakeslice/lime
	name = "Lime Cake slice"
	cases = list("кусочек лаймового торта", "кусочка лаймового торта", "кусочку лаймового торта", "кусочек лаймового торта", "кусочком лаймового торта", "кусочке лаймового торта")
	gender = MALE
	desc = "Просто кусочек торта — хватит на всех."
	icon_state = "limecake_slice"
	filling_color = "#cbfa8e"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/cake/lemon
	name = "Lemon Cake"
	cases = list("лимонный торт", "лимонного торта", "лимонному торту", "лимонный торт", "лимонным тортом", "лимонном торте")
	gender = MALE
	desc = "Торт с добавлением лимона."
	icon_state = "lemoncake"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/cakeslice/lemon
	filling_color = "#fafa8e"
	list_reagents = list("nutriment" = 20, "vitamin" = 5)

/obj/item/weapon/reagent_containers/food/snacks/cakeslice/lemon
	name = "Lemon Cake slice"
	cases = list("кусочек лимонного торта", "кусочка лимонного торта", "кусочку лимонного торта", "кусочек лимонного торта", "кусочком лимонного торта", "кусочке лимонного торта")
	gender = MALE
	desc = "Просто кусочек торта — хватит на всех."
	icon_state = "lemoncake_slice"
	filling_color = "#fafa8e"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/cake/chocolate
	name = "Chocolate Cake"
	cases = list("шоколадный торт", "шоколадного торта", "шоколадному торту", "шоколадный торт", "шоколадным тортом", "шоколадном торте")
	gender = MALE
	desc = "Торт с добавлением шоколада."
	icon_state = "chocolatecake"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/cakeslice/chocolate
	filling_color = "#805930"
	list_reagents = list("nutriment" = 20, "coco" = 5)

/obj/item/weapon/reagent_containers/food/snacks/cakeslice/chocolate
	name = "Chocolate Cake slice"
	cases = list("кусочек шоколадного торта", "кусочка шоколадного торта", "кусочку шоколадного торта", "кусочек шоколадного торта", "кусочком шоколадного торта", "кусочке шоколадного торта")
	gender = MALE
	desc = "Просто кусочек торта — хватит на всех."
	icon_state = "chocolatecake_slice"
	filling_color = "#805930"

// === PIZZA ===

/obj/item/weapon/reagent_containers/food/snacks/sliceable/pizza
	slices_num = 6
	filling_color = "#baa14c"
	bitesize = 2

/obj/item/weapon/reagent_containers/food/snacks/sliceable/pizza/try_wrap_up(wrap_type, wrap_icon_state = "deliverypizzaround")
	. = ..()

/obj/item/weapon/reagent_containers/food/snacks/pizzaslice
	filling_color = "#baa14c"
	bitesize = 2

/obj/item/weapon/reagent_containers/food/snacks/sliceable/pizza/margherita
	name = "Margherita"
	cases = list("пицца «Маргарита»", "пиццы «Маргарита»", "пицце «Маргарита»", "пиццу «Маргарита»", "пиццей «Маргарита»", "пицце «Маргарита»")
	gender = FEMALE
	desc = "Золотой стандарт пиццы."
	icon_state = "pizzamargherita"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/pizzaslice/margherita
	list_reagents = list("plantmatter" = 30, "tomatojuice" = 6, "vitamin" = 5)

/obj/item/weapon/reagent_containers/food/snacks/pizzaslice/margherita
	name = "Margherita slice"
	cases = list("кусочек пиццы «Маргарита»", "кусочка пиццы «Маргарита»", "кусочку пиццы «Маргарита»", "кусочек пиццы «Маргарита»", "кусочком пиццы «Маргарита»", "кусочке пиццы «Маргарита»")
	gender = MALE
	desc = "Кусочек классической пиццы."
	icon_state = "pizzamargheritaslice"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/pizza/meat
	name = "Meatpizza"
	cases = list("мясная пицца", "мясной пиццы", "мясной пицце", "мясную пиццу", "мясной пиццей", "мясной пицце")
	gender = FEMALE
	desc = "Пицца с мясной начинкой."
	icon_state = "meatpizza"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/pizzaslice/meat
	list_reagents = list("protein" = 30, "tomatojuice" = 6, "vitamin" = 8)

/obj/item/weapon/reagent_containers/food/snacks/pizzaslice/meat
	name = "Meatpizza slice"
	cases = list("кусочек мясной пиццы", "кусочка мясной пиццы", "кусочку мясной пиццы", "кусочек мясной пиццы", "кусочком мясной пиццы", "кусочке мясной пиццы")
	gender = MALE
	desc = "Кусочек мясной пиццы."
	icon_state = "meatpizzaslice"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/pizza/mushroom
	name = "Mushroompizza"
	cases = list("грибная пицца", "грибной пиццы", "грибной пицце", "грибную пиццу", "грибной пиццей", "грибной пицце")
	gender = FEMALE
	desc = "Очень особенная пицца."
	icon_state = "mushroompizza"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/pizzaslice/mushroom
	list_reagents = list("plantmatter" = 30, "vitamin" = 5)

/obj/item/weapon/reagent_containers/food/snacks/pizzaslice/mushroom
	name = "Mushroompizza slice"
	cases = list("кусочек грибной пиццы", "кусочка грибной пиццы", "кусочку грибной пиццы", "кусочек грибной пиццы", "кусочком грибной пиццы", "кусочке грибной пиццы")
	gender = MALE
	desc = "Возможно, это последний кусочек пиццы в вашей жизни."
	icon_state = "mushroompizzaslice"

/obj/item/weapon/reagent_containers/food/snacks/sliceable/pizza/vegetable
	name = "Vegetable pizza"
	cases = list("овощная пицца", "овощной пиццы", "овощной пицце", "овощную пиццу", "овощной пиццей", "овощной пицце")
	gender = FEMALE
	desc = "Ни один томатосапиенс не пострадал при приготовлении этой пиццы."
	icon_state = "vegetablepizza"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/pizzaslice/vegetable
	list_reagents = list("plantmatter" = 25, "tomatojuice" = 6, "imidazoline" = 12, "vitamin" = 5)

/obj/item/weapon/reagent_containers/food/snacks/pizzaslice/vegetable
	name = "Vegetable pizza slice"
	cases = list("кусочек овощной пиццы", "кусочка овощной пиццы", "кусочку овощной пиццы", "кусочек овощной пиццы", "кусочком овощной пиццы", "кусочке овощной пиццы")
	gender = MALE
	desc = "Кусочек самой зелёной пиццы из всех пицц, не содержащих зелёных ингредиентов."
	icon_state = "vegetablepizzaslice"

// pizzabox code

/obj/item/pizzabox
	name = "pizza box"
	cases = list("коробка для пиццы", "коробки для пиццы", "коробке для пиццы", "коробку для пиццы", "коробкой для пиццы", "коробке для пиццы")
	gender = FEMALE
	desc = "Коробка для пиццы."
	icon = 'icons/obj/food.dmi'
	icon_state = "pizzabox1"
	item_state = "pizzabox"
	var/open = 0 // Is the box open?
	var/ismessy = 0 // Fancy mess on the lid
	var/obj/item/weapon/reagent_containers/food/snacks/sliceable/pizza/pizza // Content pizza
	var/list/boxes = list() // If the boxes are stacked, they come here
	var/boxtag = ""

/obj/item/pizzabox/update_icon()

	cut_overlays()

	// Set appropriate description
	if( open && pizza )
		var/pizza_name = CASE(pizza, NOMINATIVE_CASE)
		desc = "Коробка для пиццы. Похоже, внутри [pizza_name]."
	else if( boxes.len > 0 )
		var/total_boxes = boxes.len + 1
		desc = "Стопка коробок для пиццы. Похоже, в ней [total_boxes] [pluralize_russian(total_boxes, "коробка", "коробки", "коробок")]."

		var/obj/item/pizzabox/topbox = boxes[boxes.len]
		var/toptag = topbox.boxtag
		if( toptag != "" )
			desc = "[desc] На верхней коробке есть надпись: «[toptag]»."
	else
		desc = "Коробка для пиццы."

		if( boxtag != "" )
			desc = "[desc] На коробке есть надпись: «[boxtag]»."

	// Icon states and overlays
	if( open )
		if( ismessy )
			icon_state = "pizzabox_messy"
		else
			icon_state = "pizzabox_open"

		if( pizza )
			var/image/pizzaimg = image("food.dmi", icon_state = pizza.icon_state)
			pizzaimg.pixel_y = -3
			add_overlay(pizzaimg)

		return
	else
		// Stupid code because byondcode sucks
		var/doimgtag = 0
		if( boxes.len > 0 )
			var/obj/item/pizzabox/topbox = boxes[boxes.len]
			if( topbox.boxtag != "" )
				doimgtag = 1
		else
			if( boxtag != "" )
				doimgtag = 1

		if( doimgtag )
			var/image/tagimg = image("food.dmi", icon_state = "pizzabox_tag")
			tagimg.pixel_y = boxes.len * 3
			add_overlay(tagimg)

	icon_state = "pizzabox[boxes.len+1]"

/obj/item/pizzabox/attack_hand( mob/user )

	if( open && pizza )
		user.put_in_hands( pizza )

		to_chat(user, "<span class='notice'>You take the [src.pizza] out of the [src].</span>")
		src.pizza = null
		update_icon()
		return

	if( boxes.len > 0 )
		if( user.get_inactive_hand() != src )
			..()
			return

		var/obj/item/pizzabox/box = boxes[boxes.len]
		boxes -= box

		user.put_in_hands( box )
		to_chat(user, "<span class='notice'>You remove the topmost [src] from your hand.</span>")
		box.update_icon()
		update_icon()
		return
	..()

/obj/item/pizzabox/attack_self( mob/user )

	if( boxes.len > 0 )
		return

	open = !open

	if( open && pizza )
		ismessy = 1

	update_icon()

/obj/item/pizzabox/attackby(obj/item/I, mob/user, params)
	if( istype(I, /obj/item/pizzabox) )
		var/obj/item/pizzabox/box = I

		if( !box.open && !src.open )
			// Make a list of all boxes to be added
			var/list/boxestoadd = list()
			boxestoadd += box
			for(var/obj/item/pizzabox/i in box.boxes)
				boxestoadd += i

			if( (boxes.len+1) + boxestoadd.len <= 5 )
				user.drop_from_inventory(box, src)

				box.boxes = list() // Clear the box boxes so we don't have boxes inside boxes. - Xzibit
				boxes.Add( boxestoadd )

				box.update_icon()
				update_icon()

				to_chat(user, "<span class='notice'>You put the [box] ontop of the [src]!</span>")
			else
				to_chat(user, "<span class='rose'>The stack is too high!</span>")
		else
			to_chat(user, "<span class='rose'>Close the [box] first!</span>")

		return

	if( istype(I, /obj/item/weapon/reagent_containers/food/snacks/sliceable/pizza) ) // Long ass fucking object name

		if( src.open )
			user.drop_from_inventory(I, src)
			src.pizza = I

			update_icon()

			to_chat(user, "<span class='notice'>You put the [I] in the [src]!</span>")
		else
			to_chat(user, "<span class='rose'>You try to push the [I] through the lid but it doesn't work!</span>")
		return

	if( istype(I, /obj/item/weapon/pen) )

		if( src.open )
			return

		var/t = sanitize_safe(input("Enter what you want to add to the tag:", "Write", null, null) as text, MAX_LNAME_LEN)

		var/obj/item/pizzabox/boxtotagto = src
		if( boxes.len > 0 )
			boxtotagto = boxes[boxes.len]

		boxtotagto.boxtag = copytext_char("[boxtotagto.boxtag][t]", 1, 30)

		update_icon()
		return
	return ..()

/obj/item/pizzabox/try_wrap_up(wrap_type, wrap_icon_state = null)
	. = ..(wrap_type, wrap_icon_state = "deliverypizza[length(boxes)]")

/obj/item/pizzabox/margherita/atom_init()
	. = ..()
	pizza = new /obj/item/weapon/reagent_containers/food/snacks/sliceable/pizza/margherita(src)
	boxtag = "Margherita Deluxe"

/obj/item/pizzabox/vegetable/atom_init()
	. = ..()
	pizza = new /obj/item/weapon/reagent_containers/food/snacks/sliceable/pizza/vegetable(src)
	boxtag = "Gourmet Vegatable"

/obj/item/pizzabox/mushroom/atom_init()
	. = ..()
	pizza = new /obj/item/weapon/reagent_containers/food/snacks/sliceable/pizza/mushroom(src)
	boxtag = "Mushroom Special"

/obj/item/pizzabox/meat/atom_init()
	. = ..()
	pizza = new /obj/item/weapon/reagent_containers/food/snacks/sliceable/pizza/meat(src)
	boxtag = "Meatlover's Supreme"

// === OTHER ===

/obj/item/weapon/reagent_containers/food/snacks/sliceable/cheesewheel
	name = "Cheese wheel"
	cases = list("головка сыра", "головки сыра", "головке сыра", "головку сыра", "головкой сыра", "головке сыра")
	gender = FEMALE
	desc = "Большая головка вкусного чеддера."
	icon_state = "cheesewheel"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/cheesewedge
	slices_num = 5
	filling_color = "#fff700"
	list_reagents = list("nutriment" = 15, "vitamin" = 5, "cheese" = 20)
	bitesize = 2


/obj/item/weapon/reagent_containers/food/snacks/cheesewedge
	name = "Cheese wedge"
	cases = list("кусочек сыра", "кусочка сыра", "кусочку сыра", "кусочек сыра", "кусочком сыра", "кусочке сыра")
	gender = MALE
	desc = "Кусочек вкусного чеддера. Головка сыра, от которой его отрезали, вряд ли ушла далеко."
	icon_state = "cheesewedge"
	filling_color = "#fff700"
	bitesize = 2
	food_type = NATURAL_FOOD
	food_moodlet = /datum/mood_event/natural_food


/obj/item/weapon/reagent_containers/food/snacks/watermelonslice
	name = "Watermelon Slice"
	cases = list("ломоть арбуза", "ломтя арбуза", "ломтю арбуза", "ломоть арбуза", "ломтем арбуза", "ломте арбуза")
	gender = MALE
	desc = "Ломоть сочной водянистой вкуснятины."
	icon_state = "watermelonslice"
	filling_color = "#ff3867"
	bitesize = 2
	food_type = NATURAL_FOOD
	food_moodlet = /datum/mood_event/natural_food

/obj/item/weapon/reagent_containers/food/snacks/mandarinslice
	name = "Mandarin Slice"
	cases = list("долька мандарина", "дольки мандарина", "дольке мандарина", "дольку мандарина", "долькой мандарина", "дольке мандарина")
	gender = FEMALE
	desc = "Кусочек нового года."
	icon_state = "mandarinslice"
	item_state_world = "mandarinslice_world"
	filling_color = "#faad28"
	list_reagents = list("vitamin" = 1, "sugar" = 4)
	bitesize = 15
	food_type = NATURAL_FOOD
	food_moodlet = /datum/mood_event/natural_food

/obj/item/weapon/reagent_containers/food/snacks/cracker
	name = "Cracker"
	cases = list("крекер", "крекера", "крекеру", "крекер", "крекером", "крекере")
	gender = MALE
	desc = "Солёный крекер."
	icon_state = "cracker"
	filling_color = "#f5deb8"
	list_reagents = list("nutriment" = 1)

/obj/item/weapon/reagent_containers/food/snacks/dionaroast
	name = "roast diona"
	cases = list("жареная диона", "жареной дионы", "жареной дионе", "жареную диону", "жареной дионой", "жареной дионе")
	gender = FEMALE
	desc = "Похожа на огромную кожистую морковку. С глазом."
	icon_state = "dionaroast"
	trash = /obj/item/trash/plate
	filling_color = "#75754b"
	bitesize = 2
	list_reagents = list("plantmatter" = 4, "nutriment" = 2, "radium" = 2, "vitamin" = 4)

/obj/item/weapon/reagent_containers/food/snacks/boiledspiderleg
	name = "boiled spider leg"
	cases = list("варёная лапа паука", "варёной лапы паука", "варёной лапе паука", "варёную лапу паука", "варёной лапой паука", "варёной лапе паука")
	gender = FEMALE
	desc = "Лапа гигантского паука, которая всё ещё дёргается после варки. Фу!"
	icon_state = "spiderlegcooked"
	trash = /obj/item/trash/plate
	bitesize = 3
	list_reagents = list("nutriment" = 3, "capsaicin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/spidereggs
	name = "spider eggs"
	cases = list("паучьи яйца", "паучьих яиц", "паучьим яйцам", "паучьи яйца", "паучьими яйцами", "паучьих яйцах")
	gender = PLURAL
	desc = "Горстка сочных паучьих яиц. Отличный гарнир, если вам плевать на своё здоровье."
	icon_state = "spidereggs"
	food_type = VERY_TASTY_FOOD
	list_reagents = list("protein" = 2, "toxin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/spidereggsham
	name = "green eggs and ham"
	cases = list("зелёная яичница с ветчиной", "зелёной яичницы с ветчиной", "зелёной яичнице с ветчиной", "зелёную яичницу с ветчиной", "зелёной яичницей с ветчиной", "зелёной яичнице с ветчиной")
	gender = FEMALE
	desc = "Съели бы вы их в поезде? Съели бы в самолёте? Съели бы в ультрасовременной корпоративной смертельной ловушке, дрейфующей в космосе?"
	icon_state = "spidereggsham"
	trash = /obj/item/trash/plate
	bitesize = 4
	list_reagents = list("nutriment" = 6)

///////////////////////////////////////////
// new old food stuff from bs12
///////////////////////////////////////////

/obj/item/weapon/reagent_containers/food/snacks/dough
	name = "dough"
	cases = list("тесто", "теста", "тесту", "тесто", "тестом", "тесте")
	gender = NEUTER
	desc = "Кусок теста."
	icon = 'icons/obj/food_ingredients.dmi'
	icon_state = "dough"
	bitesize = 2
	list_reagents = list("nutriment" = 6)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food
	cookingThreshold = 10
	fire_act_result = /obj/item/weapon/reagent_containers/food/snacks/bun

// Dough + rolling pin = flat dough
/obj/item/weapon/reagent_containers/food/snacks/dough/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/weapon/kitchen/rollingpin))
		if(locate(/obj/structure/table) in loc)
			playsound(user, 'sound/items/rolling_pin.ogg', VOL_EFFECTS_MASTER, , FALSE)
			if(!user.is_busy(src) && do_after(user, 35, target = src))
				new /obj/item/weapon/reagent_containers/food/snacks/sliceable/flatdough(src)
				to_chat(user, "<span class='notice'>You flatten the dough.</span>")
				qdel(src)
		else
			to_chat(user, "<span class='rose'>You cannot roll out the dough here! You need a table to do it.</span>")

	else
		return ..()

// slicable into 3xdoughslices
/obj/item/weapon/reagent_containers/food/snacks/sliceable/flatdough
	name = "flat dough"
	cases = list("раскатанное тесто", "раскатанного теста", "раскатанному тесту", "раскатанное тесто", "раскатанным тестом", "раскатанном тесте")
	gender = NEUTER
	desc = "Пласт раскатанного теста."
	icon = 'icons/obj/food_ingredients.dmi'
	icon_state = "flat dough"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/doughslice
	slices_num = 3
	list_reagents = list("nutriment" = 6)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food
	cookingThreshold = 10
	fire_act_result = /obj/item/weapon/reagent_containers/food/snacks/flatbread

/obj/item/weapon/reagent_containers/food/snacks/doughslice
	name = "dough slice"
	cases = list("кусок теста", "куска теста", "куску теста", "кусок теста", "куском теста", "куске теста")
	gender = MALE
	desc = "Основа для впечатляющего блюда."
	icon = 'icons/obj/food_ingredients.dmi'
	icon_state = "doughslice"
	bitesize = 2
	list_reagents = list("nutriment" = 1)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food

/obj/item/weapon/reagent_containers/food/snacks/blin
	name = "blin"
	cases = list("блин", "блина", "блину", "блин", "блином", "блине")
	gender = MALE
	desc = "Первый — комом!"
	icon = 'icons/obj/food.dmi'
	icon_state = "blin"
	item_state_world = "blin_world"
	filling_color = "#fabc60"
	bitesize = 2
	list_reagents = list("nutriment" = 5)

/obj/item/weapon/reagent_containers/food/snacks/bun
	name = "bun"
	cases = list("булочка", "булочки", "булочке", "булочку", "булочкой", "булочке")
	gender = FEMALE
	desc = "Основа любого уважающего себя бургера."
	icon = 'icons/obj/food_ingredients.dmi'
	icon_state = "bun"
	bitesize = 2
	list_reagents = list("nutriment" = 1)

/obj/item/weapon/reagent_containers/food/snacks/bun/attackby(obj/item/I, mob/user, params)
	// Bun + cutlet = hamburger
	if(istype(I, /obj/item/weapon/reagent_containers/food/snacks/cutlet))
		new /obj/item/weapon/reagent_containers/food/snacks/monkeyburger(src)
		to_chat(user, "<span class='notice'>You make a burger.</span>")
		qdel(I)
		qdel(src)

	// Bun + sausage = hotdog
	else if(istype(I, /obj/item/weapon/reagent_containers/food/snacks/sausage))
		new /obj/item/weapon/reagent_containers/food/snacks/hotdog(src)
		to_chat(user, "<span class='notice'>You make a hotdog.</span>")
		qdel(I)
		qdel(src)

	else
		return ..()

// Burger + cheese wedge = cheeseburger
/obj/item/weapon/reagent_containers/food/snacks/monkeyburger/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/weapon/reagent_containers/food/snacks/cheesewedge))
		new /obj/item/weapon/reagent_containers/food/snacks/cheeseburger(src)
		to_chat(user, "<span class='notice'>You make a cheeseburger.</span>")
		qdel(I)
		qdel(src)

	else
		return ..()

// Human Burger + cheese wedge = cheeseburger
/obj/item/weapon/reagent_containers/food/snacks/human/burger/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/weapon/reagent_containers/food/snacks/cheesewedge))
		var/obj/item/weapon/reagent_containers/food/snacks/cheeseburger/C = new (src)
		C.name = name
		to_chat(user, "<span class='notice'>You make a cheeseburger.</span>")
		qdel(I)
		qdel(src)
		return
	else
		return ..()

/obj/item/weapon/reagent_containers/food/snacks/taco
	name = "taco"
	cases = list("тако", "тако", "тако", "тако", "тако", "тако")
	gender = NEUTER
	desc = "Попробуйте кусочек!"
	icon_state = "taco"
	bitesize = 3
	list_reagents = list("nutriment" = 7, "vitamin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/rawcutlet
	name = "raw cutlet"
	cases = list("сырая котлета", "сырой котлеты", "сырой котлете", "сырую котлету", "сырой котлетой", "сырой котлете")
	gender = FEMALE
	desc = "Тонкий кусочек сырого мяса."
	icon = 'icons/obj/food_ingredients.dmi'
	icon_state = "rawcutlet"
	bitesize = 1
	list_reagents = list("nutriment" = 1)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food
	cookingThreshold = 10
	fire_act_result = /obj/item/weapon/reagent_containers/food/snacks/cutlet

/obj/item/weapon/reagent_containers/food/snacks/cutlet
	name = "cutlet"
	cases = list("котлета", "котлеты", "котлете", "котлету", "котлетой", "котлете")
	gender = FEMALE
	desc = "Вкусный ломтик мяса."
	icon = 'icons/obj/food_ingredients.dmi'
	icon_state = "cutlet"
	bitesize = 2
	list_reagents = list("protein" = 2)

/obj/item/weapon/reagent_containers/food/snacks/rawcutlet/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/weapon/kitchenknife))
		new /obj/item/weapon/reagent_containers/food/snacks/raw_bacon(src)
		to_chat(user, "<span class='notice'>You make a bacon.</span>")
		qdel(src)
		return
	return ..()

/obj/item/weapon/reagent_containers/food/snacks/deepfryholder
	name = "Deep Fried Foods Holder Obj"
	cases = list("еда во фритюре", "еды во фритюре", "еде во фритюре", "еду во фритюре", "едой во фритюре", "еде во фритюре")
	gender = FEMALE
	desc = "Если вы видите это описание, значит код фритюрницы сломался к чертям."
	icon_state = "deepfried_holder_icon"
	filling_color = "#ffad33"
	bitesize = 2
	list_reagents = list("nutriment" = 3)

/obj/item/weapon/reagent_containers/food/snacks/rawmeatball
	name = "raw meatball"
	cases = list("сырая фрикаделька", "сырой фрикадельки", "сырой фрикадельке", "сырую фрикадельку", "сырой фрикаделькой", "сырой фрикадельке")
	gender = FEMALE
	desc = "Сырая фрикаделька."
	icon = 'icons/obj/food_ingredients.dmi'
	icon_state = "rawmeatball"
	bitesize = 2
	list_reagents = list("protein" = 2)
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food
	cookingThreshold = 10
	fire_act_result = /obj/item/weapon/reagent_containers/food/snacks/meatball

/obj/item/weapon/reagent_containers/food/snacks/hotdog
	name = "hotdog"
	cases = list("хот-дог", "хот-дога", "хот-догу", "хот-дог", "хот-догом", "хот-доге")
	gender = MALE
	desc = "Не имеет отношения к собакам. Наверное."
	icon_state = "hotdog"
	bitesize = 2
	list_reagents = list("protein" = 12)

/obj/item/weapon/reagent_containers/food/snacks/flatbread
	name = "flatbread"
	cases = list("лепёшка", "лепёшки", "лепёшке", "лепёшку", "лепёшкой", "лепёшке")
	gender = FEMALE
	desc = "Пресноватая, но сытная."
	icon = 'icons/obj/food_ingredients.dmi'
	icon_state = "flatbread"
	bitesize = 2
	list_reagents = list("plantmatter" = 3, "vitamin" = 1)

// potato + knife = raw sticks
/obj/item/weapon/reagent_containers/food/snacks/grown/potato/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/weapon/kitchenknife))
		new /obj/item/weapon/reagent_containers/food/snacks/rawsticks(src)
		to_chat(user, "You cut the potato.")
		qdel(src)
	else
		return ..()

/obj/item/weapon/reagent_containers/food/snacks/rawsticks
	name = "raw potato sticks"
	cases = list("сырая картофельная соломка", "сырой картофельной соломки", "сырой картофельной соломке", "сырую картофельную соломку", "сырой картофельной соломкой", "сырой картофельной соломке")
	gender = FEMALE
	desc = "Сырая картошка фри — не слишком вкусно."
	icon = 'icons/obj/food_ingredients.dmi'
	icon_state = "rawsticks"
	bitesize = 2
	list_reagents = list("plantmatter" = 3)

////////////////////////////////FOOD ADDITIONS////////////////////////////////////////////

/obj/item/weapon/reagent_containers/food/snacks/beans
	name = "tin of beans"
	cases = list("банка фасоли", "банки фасоли", "банке фасоли", "банку фасоли", "банкой фасоли", "банке фасоли")
	gender = FEMALE
	desc = "Музыкальный продукт в чуть менее музыкальной банке."
	icon_state = "beans"
	bitesize = 2
	list_reagents = list("nutriment" = 10, "vitamin" = 3)

/obj/item/weapon/reagent_containers/food/snacks/wrap
	name = "egg wrap"
	cases = list("яичный рулетик", "яичного рулетика", "яичному рулетику", "яичный рулетик", "яичным рулетиком", "яичном рулетике")
	gender = MALE
	desc = "Предшественник сосисок в тесте."
	icon_state = "wrap"
	bitesize = 2
	list_reagents = list("nutriment" = 5)

/obj/item/weapon/reagent_containers/food/snacks/benedict
	name = "eggs benedict"
	cases = list("яйца Бенедикт", "яиц Бенедикт", "яйцам Бенедикт", "яйца Бенедикт", "яйцами Бенедикт", "яйцах Бенедикт")
	gender = PLURAL
	desc = "Здесь всего одно яйцо — какая грубость."
	icon_state = "benedict"
	bitesize = 3
	list_reagents = list("nutriment" = 6, "vitamin" = 4, "egg" = 3)

/obj/item/weapon/reagent_containers/food/snacks/meatbun
	name = "meat bun"
	cases = list("булочка с мясом", "булочки с мясом", "булочке с мясом", "булочку с мясом", "булочкой с мясом", "булочке с мясом")
	gender = FEMALE
	desc = "Есть шанс, что это не собака."
	icon_state = "meatbun"
	bitesize = 2
	list_reagents = list("protein" = 6)

/obj/item/weapon/reagent_containers/food/snacks/icecreamsandwich
	name = "icecream sandwich"
	cases = list("сэндвич с мороженым", "сэндвича с мороженым", "сэндвичу с мороженым", "сэндвич с мороженым", "сэндвичем с мороженым", "сэндвиче с мороженым")
	gender = MALE
	desc = "Портативное мороженое в собственной упаковке."
	icon_state = "icecreamsanwich"
	bitesize = 1
	list_reagents = list("nutriment" = 2, "ice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/notasandwich
	name = "not-a-sandwich"
	cases = list("не-сэндвич", "не-сэндвича", "не-сэндвичу", "не-сэндвич", "не-сэндвичем", "не-сэндвиче")
	gender = MALE
	desc = "Что-то с ним не так, но вы никак не поймёте что именно. Может, дело в усах."
	icon_state = "notasandwich"
	bitesize = 2
	list_reagents = list("nutriment" = 6, "vitamin" = 6)

/obj/item/weapon/reagent_containers/food/snacks/sugarcookie
	name = "sugar cookie"
	cases = list("сахарное печенье", "сахарного печенья", "сахарному печенью", "сахарное печенье", "сахарным печеньем", "сахарном печенье")
	gender = NEUTER
	desc = "Прямо как пекла ваша младшая сестра."
	icon_state = "sugarcookie"
	bitesize = 2
	list_reagents = list("nutriment" = 3, "sugar" = 3)

/obj/item/weapon/reagent_containers/food/snacks/friedbanana
	name = "Fried Banana"
	cases = list("жареный банан", "жареного банана", "жареному банану", "жареный банан", "жареным бананом", "жареном банане")
	gender = MALE
	desc = "Горенг писанг, также известный как жареные бананы."
	icon_state = "friedbanana"
	bitesize = 4
	list_reagents = list("sugar" = 5, "nutriment" = 8, "cornoil" = 4)

/obj/item/weapon/reagent_containers/food/snacks/sliceable/turkey
	name = "Turkey"
	cases = list("индейка", "индейки", "индейке", "индейку", "индейкой", "индейке")
	gender = FEMALE
	desc = "Традиционная индейка с начинкой."
	icon_state = "turkey"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/turkeyslice
	slices_num = 6
	bitesize = 3
	trash = /obj/item/trash/tray
	list_reagents = list("protein" = 24, "nutriment" = 18, "vitamin" = 5)

/obj/item/weapon/reagent_containers/food/snacks/turkeyslice
	name = "turkey serving"
	cases = list("порция индейки", "порции индейки", "порции индейки", "порцию индейки", "порцией индейки", "порции индейки")
	gender = FEMALE
	desc = "Порция нежной и вкусной индейки."
	icon_state = "turkeyslice"
	trash = /obj/item/trash/plate
	filling_color = "#b97a57"
	bitesize = 2

/obj/item/weapon/reagent_containers/food/snacks/herbsalad
	name = "herb salad"
	cases = list("салат из трав", "салата из трав", "салату из трав", "салат из трав", "салатом из трав", "салате из трав")
	gender = MALE
	desc = "Вкусный салат с яблоками сверху."
	icon_state = "herbsalad"
	trash = /obj/item/trash/snack_bowl
	filling_color = "#76b87f"
	bitesize = 3
	list_reagents = list("nutriment" = 4, "vitamin" = 3, "plantmatter" = 3)

/obj/item/weapon/reagent_containers/food/snacks/burrito
	name = "Burrito"
	cases = list("буррито", "буррито", "буррито", "буррито", "буррито", "буррито")
	gender = NEUTER
	desc = "Мясо, фасоль, сыр и рис, завёрнутые так, чтобы удобно было держать в руке."
	icon_state = "burrito"
	trash = /obj/item/trash/plate
	filling_color = "#a36a1f"
	bitesize = 1
	list_reagents = list("protein" = 8, "nutriment" = 6, "capsaicin" = 1)

/obj/item/weapon/reagent_containers/food/snacks/raw_bacon
	name = "raw bacon"
	cases = list("сырой бекон", "сырого бекона", "сырому бекону", "сырой бекон", "сырым беконом", "сыром беконе")
	gender = MALE
	desc = "Мясистый и розовый!"
	icon_state = "raw_bacon"
	bitesize = 3
	list_reagents = list("protein" = 1)
	cookingThreshold = 10
	fire_act_result = /obj/item/weapon/reagent_containers/food/snacks/bacon

/obj/item/weapon/reagent_containers/food/snacks/bacon
	name = "bacon"
	cases = list("бекон", "бекона", "бекону", "бекон", "беконом", "беконе")
	gender = MALE
	desc = "Выглядит сочно и на вкус просто потрясающе!"
	icon_state = "bacon"
	bitesize = 3
	list_reagents = list("protein" = 7)

/obj/item/weapon/reagent_containers/food/snacks/telebacon
	name = "Tele Bacon"
	cases = list("телебекон", "телебекона", "телебекону", "телебекон", "телебеконом", "телебеконе")
	gender = MALE
	desc = "На вкус немного странный, но всё равно очень вкусный."
	icon_state = "bacon_tele"
	bitesize = 1
	list_reagents = list("protein" = 6)

/obj/item/weapon/reagent_containers/food/snacks/salmonsteak
	name = "Salmon steak"
	cases = list("стейк из лосося", "стейка из лосося", "стейку из лосося", "стейк из лосося", "стейком из лосося", "стейке из лосося")
	gender = MALE
	desc = "Кусок свежеподжаренного лосося."
	icon_state = "salmonsteak"
	trash = /obj/item/trash/plate
	filling_color = "#7a3d11"
	bitesize = 4
	list_reagents = list("protein" = 4, "sodiumchloride" = 1, "blackpepper" = 1, "anti_toxin" = 5)

/obj/item/weapon/reagent_containers/food/snacks/candy/fudge
	name = "Fudge"
	cases = list("помадка", "помадки", "помадке", "помадку", "помадкой", "помадке")
	gender = FEMALE
	desc = "Шоколадная помадка — бессмертное классическое лакомство."
	icon_state = "fudge"
	filling_color = "#7d5f46"
	bitesize = 3
	list_reagents = list("cream" = 2, "nutriment" = 4)

/obj/item/weapon/reagent_containers/food/snacks/candy/fudge/cherry
	name = "Chocolate Cherry Fudge"
	cases = list("шоколадно-вишнёвая помадка", "шоколадно-вишнёвой помадки", "шоколадно-вишнёвой помадке", "шоколадно-вишнёвую помадку", "шоколадно-вишнёвой помадкой", "шоколадно-вишнёвой помадке")
	gender = FEMALE
	desc = "Шоколадная помадка со сладкой вишней внутри. Отличный способ заставить детей съесть хоть немного фруктов."
	icon_state = "fudge_cherry"
	filling_color = "#7d5f46"
	bitesize = 3
	list_reagents = list("cream" = 3, "nutriment" = 6)

/obj/item/weapon/reagent_containers/food/snacks/candy/fudge/cookies_n_cream
	name = "Cookies 'n' Cream Fudge"
	cases = list("помадка с печеньем и кремом", "помадки с печеньем и кремом", "помадке с печеньем и кремом", "помадку с печеньем и кремом", "помадкой с печеньем и кремом", "помадке с печеньем и кремом")
	gender = FEMALE
	desc = "Особо нежная сливочная помадка с кусочками настоящего шоколадного печенья. Хрустящая!"
	icon_state = "fudge_cookies_n_cream"
	filling_color = "#7d5f46"
	bitesize = 3
	list_reagents = list("cream" = 5, "nutriment" = 4)

/obj/item/weapon/reagent_containers/food/snacks/candy/fudge/turtle
	name = "Turtle Fudge"
	cases = list("помадка «Черепашка»", "помадки «Черепашка»", "помадке «Черепашка»", "помадку «Черепашка»", "помадкой «Черепашка»", "помадке «Черепашка»")
	gender = FEMALE
	desc = "Шоколадная помадка с карамелью и орехами. К счастью, настоящих черепах не содержит."
	icon_state = "fudge_turtle"
	filling_color = "#7d5f46"
	bitesize = 3
	list_reagents = list("cream" = 2, "nutriment" = 6)

/obj/item/weapon/reagent_containers/food/snacks/candy/toffee
	name = "Toffee"
	cases = list("ириска", "ириски", "ириске", "ириску", "ириской", "ириске")
	gender = FEMALE
	desc = "Твёрдая хрупкая конфета с характерным вкусом."
	icon_state = "toffee"
	filling_color = "#7d5f46"
	bitesize = 2
	list_reagents = list("nutriment" = 3, "sugar" = 3)

/obj/item/weapon/reagent_containers/food/snacks/candy/caramel
	name = "Caramel"
	cases = list("карамель", "карамели", "карамели", "карамель", "карамелью", "карамели")
	gender = FEMALE
	desc = "Плотная и тягучая, но буквально тает во рту!"
	icon_state = "caramel"
	filling_color = "#db944d"
	bitesize = 2
	list_reagents = list("cream" = 2, "sugar" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/candycane
	name = "candy cane"
	cases = list("леденцовая трость", "леденцовой трости", "леденцовой трости", "леденцовую трость", "леденцовой тростью", "леденцовой трости")
	gender = FEMALE
	desc = "Праздничная мятная леденцовая трость."
	icon_state = "candycane"
	item_state_world = "candycane_world"
	filling_color = "#f2f2f2"
	bitesize = 2
	list_reagents = list("sugar" = 5)

/obj/item/weapon/reagent_containers/food/snacks/candy/taffy
	name = "Saltwater Taffy"
	cases = list("морская ириска", "морской ириски", "морской ириске", "морскую ириску", "морской ириской", "морской ириске")
	gender = FEMALE
	desc = "Старомодная ириска на солёной воде. Тягучая!"
	icon_state = "candy1"
	filling_color = "#7d5f46"
	bitesize = 4
	list_reagents = list("nutriment" = 2, "sugar" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/nougat
	name = "Nougat"
	cases = list("нуга", "нуги", "нуге", "нугу", "нугой", "нуге")
	gender = FEMALE
	desc = "Мягкая тягучая сладость, часто встречающаяся в шоколадных батончиках."
	icon_state = "nougat"
	filling_color = "#7d5f46"
	bitesize = 2
	list_reagents = list("nutriment" = 3, "sugar" = 3)

///////////////////////////////////////////
// COTTONS :3
///////////////////////////////////////////

/obj/item/weapon/reagent_containers/food/snacks/candy/cotton
	name = "cotton candy"
	cases = list("сахарная вата", "сахарной ваты", "сахарной вате", "сахарную вату", "сахарной ватой", "сахарной вате")
	gender = FEMALE
	desc = "Лёгкая и воздушная, словно облачко из сахара!"
	icon_state = "cottoncandy_plain"
	filling_color = "#ffffff"
	trash = /obj/item/weapon/c_tube
	bitesize = 3
	list_reagents = list("sugar" = 15)

/obj/item/weapon/reagent_containers/food/snacks/candy/cotton/red
	name = "cotton candy"
	desc = "Лёгкая и воздушная, словно облачко из сахара!"
	icon_state = "cottoncandy_red"
	filling_color = "#801e28"
	trash = /obj/item/weapon/c_tube
	bitesize = 4
	list_reagents = list("cherryjelly" = 10)

/obj/item/weapon/reagent_containers/food/snacks/candy/cotton/blue
	name = "cotton candy"
	desc = "Лёгкая и воздушная, словно облачко из сахара!"
	icon_state = "cottoncandy_blue"
	filling_color = "#863333"
	trash = /obj/item/weapon/c_tube
	bitesize = 4
	list_reagents = list("berryjuice" = 10)

/obj/item/weapon/reagent_containers/food/snacks/candy/cotton/green
	name = "cotton candy"
	desc = "Лёгкая и воздушная, словно облачко из сахара!"
	icon_state = "cottoncandy_green"
	filling_color = "#365e30"
	trash = /obj/item/weapon/c_tube
	bitesize = 4
	list_reagents = list("limejuice" = 5)

/obj/item/weapon/reagent_containers/food/snacks/candy/cotton/yellow
	name = "cotton candy"
	desc = "Лёгкая и воздушная, словно облачко из сахара!"
	icon_state = "cottoncandy_yellow"
	filling_color = "#863333"
	trash = /obj/item/weapon/c_tube
	bitesize = 4
	list_reagents = list("lemonjuice" = 5)

/obj/item/weapon/reagent_containers/food/snacks/candy/cotton/orange
	name = "cotton candy"
	desc = "Лёгкая и воздушная, словно облачко из сахара!"
	icon_state = "cottoncandy_orange"
	filling_color = "#e78108"
	trash = /obj/item/weapon/c_tube
	bitesize = 4
	list_reagents = list("orangejuice" = 5)

/obj/item/weapon/reagent_containers/food/snacks/candy/cotton/purple
	name = "cotton candy"
	desc = "Лёгкая и воздушная, словно облачко из сахара!"
	icon_state = "cottoncandy_purple"
	filling_color = "#993399"
	trash = /obj/item/weapon/c_tube
	bitesize = 4
	list_reagents = list("grapejuice" = 5)

/obj/item/weapon/reagent_containers/food/snacks/candy/cotton/pink
	name = "cotton candy"
	desc = "Лёгкая и воздушная, словно облачко из сахара!"
	icon_state = "cottoncandy_pink"
	filling_color = "#863333"
	trash = /obj/item/weapon/c_tube
	bitesize = 4
	list_reagents = list("watermelonjuice" = 5)

/obj/item/weapon/reagent_containers/food/snacks/candy/cotton/rainbow
	name = "cotton candy"
	desc = "Лёгкая и воздушная, словно облачко из сахара!"
	icon_state = "cottoncandy_rainbow"
	filling_color = "#c8a5dc"
	trash = /obj/item/weapon/c_tube
	bitesize = 4
	list_reagents = list("nutriment" = 20, "psilocybin" = 1)

///////////////////////////////////////////
// GUM and SUCKERS :D :>
///////////////////////////////////////////

/obj/item/weapon/reagent_containers/food/snacks/candy/gummybear
	name = "gummy bear"
	cases = list("мармеладный мишка", "мармеладного мишки", "мармеладному мишке", "мармеладного мишку", "мармеладным мишкой", "мармеладном мишке")
	gender = MALE
	desc = "Маленький съедобный мишка. Мягкий и жевательный!"
	icon_state = "gbear"
	filling_color = "#ffffff"
	bitesize = 3
	list_reagents = list("sugar" = 10)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm
	name = "gummy worm"
	cases = list("мармеладный червяк", "мармеладного червяка", "мармеладному червяку", "мармеладного червяка", "мармеладным червяком", "мармеладном червяке")
	gender = MALE
	desc = "Съедобный червяк из желатина."
	icon_state = "gworm"
	filling_color = "#ffffff"
	bitesize = 3
	list_reagents = list("sugar" = 10)

/obj/item/weapon/reagent_containers/food/snacks/candy/jellybean
	name = "jelly bean"
	cases = list("желейный боб", "желейного боба", "желейному бобу", "желейный боб", "желейным бобом", "желейном бобе")
	gender = MALE
	desc = "Желейная конфетка. Гарантированно не вызывает газов."
	icon_state = "jbean"
	filling_color = "#ffffff"
	bitesize = 3
	list_reagents = list("sugar" = 10)

/obj/item/weapon/reagent_containers/food/snacks/candy/jawbreaker
	name = "jawbreaker"
	cases = list("леденец-челюстелом", "леденца-челюстелома", "леденцу-челюстелому", "леденец-челюстелом", "леденцом-челюстеломом", "леденце-челюстеломе")
	gender = MALE
	desc = "Невероятно твёрдая конфета. Название полностью оправдано."
	icon_state = "jawbreaker"
	filling_color = "#ed0758"
	bitesize = 0.1	//this is gonna take a while, you'll be working at this all shift.
	list_reagents = list("sugar" = 10)

/obj/item/weapon/reagent_containers/food/snacks/candy/cash
	name = "candy cash"
	cases = list("шоколадная купюра", "шоколадной купюры", "шоколадной купюре", "шоколадную купюру", "шоколадной купюрой", "шоколадной купюре")
	gender = FEMALE
	desc = "Не является законным платёжным средством. Зато вкусная."
	icon_state = "candy_cash"
	filling_color = "#302000"
	bitesize = 2
	list_reagents = list("nutriment" = 2, "hot_coco" = 4)

/obj/item/weapon/reagent_containers/food/snacks/candy/coin
	name = "chocolate coin"
	cases = list("шоколадная монетка", "шоколадной монетки", "шоколадной монетке", "шоколадную монетку", "шоколадной монеткой", "шоколадной монетке")
	gender = FEMALE
	desc = "Торговые автоматы её вряд ли примут."
	icon_state = "choc_coin"
	filling_color = "#302000"
	bitesize = 3
	list_reagents = list("nutriment" = 2, "hot_coco" = 4)


/obj/item/weapon/reagent_containers/food/snacks/candy/gum
	name = "bubblegum"
	cases = list("жвачка", "жвачки", "жвачке", "жвачку", "жвачкой", "жвачке")
	gender = FEMALE
	desc = "Жевательная!"
	icon_state = "bubblegum"
	filling_color = "#ff7495"
	bitesize = 0.2
	list_reagents = list("sugar" = 5)

/obj/item/weapon/reagent_containers/food/snacks/candy/sucker
	name = "sucker"
	cases = list("леденец", "леденца", "леденцу", "леденец", "леденцом", "леденце")
	gender = MALE
	desc = "Молодец, так держать!"
	icon_state = "sucker"
	filling_color = "#ffffff"
	bitesize = 1
	list_reagents = list("sugar" = 10)

///////////////////////////////////////////
// BEAR GYMS :3
///////////////////////////////////////////

/obj/item/weapon/reagent_containers/food/snacks/candy/gummybear/red
	name = "gummy bear"
	desc = "Маленький съедобный мишка. Красный!"
	icon_state = "gbear_red"
	filling_color = "#801e28"
	bitesize = 3
	list_reagents = list("cherryjelly" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummybear/blue
	name = "gummy bear"
	desc = "Маленький съедобный мишка. Синий!"
	icon_state = "gbear_blue"
	filling_color = "#863333"
	bitesize = 3
	list_reagents = list("berryjuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummybear/green
	name = "gummy bear"
	desc = "Маленький съедобный мишка. Зелёный!"
	icon_state = "gbear_green"
	filling_color = "#365e30"
	bitesize = 3
	list_reagents = list("limejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummybear/yellow
	name = "gummy bear"
	desc = "Маленький съедобный мишка. Жёлтый!"
	icon_state = "gbear_yellow"
	filling_color = "#863333"
	bitesize = 3
	list_reagents = list("lemonjuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummybear/orange
	name = "gummy bear"
	desc = "Маленький съедобный мишка. Оранжевый!"
	icon_state = "gbear_orange"
	filling_color = "#e78108"
	bitesize = 3
	list_reagents = list("orangejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummybear/purple
	name = "gummy bear"
	desc = "Маленький съедобный мишка. Фиолетовый!"
	icon_state = "gbear_purple"
	filling_color = "#993399"
	bitesize = 3
	list_reagents = list("grapejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummybear/wtf
	name = "gummy bear"
	desc = "Маленький мишка. Погодите... что?"
	icon_state = "gbear_wtf"
	filling_color = "#60a584"
	bitesize = 3
	list_reagents = list("space_drugs" = 2)

///////////////////////////////////////////
// WORM GYMS :3
///////////////////////////////////////////

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/red
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Красный!"
	icon_state = "gworm_red"
	filling_color = "#801e28"
	bitesize = 3
	list_reagents = list("cherryjelly" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/blue
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Синий!"
	icon_state = "gworm_blue"
	filling_color = "#863333"
	bitesize = 3
	list_reagents = list("berryjuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/green
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Зелёный!"
	icon_state = "gworm_green"
	filling_color = "#365e30"
	bitesize = 3
	list_reagents = list("limejuice" = 10)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/yellow
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Жёлтый!"
	icon_state = "gworm_yellow"
	filling_color = "#863333"
	bitesize = 3
	list_reagents = list("lemonjuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/orange
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Оранжевый!"
	icon_state = "gworm_orange"
	filling_color = "#e78108"
	bitesize = 3
	list_reagents = list("orangejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/purple
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Фиолетовый!"
	icon_state = "gworm_purple"
	filling_color = "#993399"
	bitesize = 3
	list_reagents = list("grapejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/pink
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Розовый!"
	icon_state = "gworm_pink"
	filling_color = "#fc73a7"
	bitesize = 3
	list_reagents = list("watermelonjuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/wtf
	name = "gummy worm"
	desc = "Съедобный червяк. Он только что пошевелился?"
	icon_state = "gworm_wtf"
	filling_color = "#60a584"
	bitesize = 3
	list_reagents = list("space_drugs" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/rainbow
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Радужный!"
	icon_state = "gworm_rainbow"
	filling_color = "#c8a5dc"
	bitesize = 4
	list_reagents = list("nutriment" = 20, "psilocybin" = 1)

///////////////////////////////////////////
// JELLY BEANS :3
///////////////////////////////////////////

/obj/item/weapon/reagent_containers/food/snacks/candy/jellybean/red
	name = "jelly bean"
	desc = "Желейная конфетка. Гарантированно не вызывает газов. Красная!"
	icon_state = "jbean_red"
	filling_color = "#801e28"
	bitesize = 3
	list_reagents = list("cherryjelly" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/jellybean/blue
	name = "jelly bean"
	desc = "Желейная конфетка. Гарантированно не вызывает газов. Синяя!"
	icon_state = "jbean_blue"
	filling_color = "#863333"
	bitesize = 3
	list_reagents = list("berryjuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/jellybean/green
	name = "jelly bean"
	desc = "Желейная конфетка. Гарантированно не вызывает газов. Зелёная!"
	icon_state = "jbean_green"
	filling_color = "#365e30"
	bitesize = 3
	list_reagents = list("limejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/jellybean/yellow
	name = "jelly bean"
	desc = "Желейная конфетка. Гарантированно не вызывает газов. Жёлтая!"
	icon_state = "jbean_yellow"
	filling_color = "#863333"
	bitesize = 3
	list_reagents = list("lemonjuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/jellybean/orange
	name = "jelly bean"
	desc = "Желейная конфетка. Гарантированно не вызывает газов. Оранжевая!"
	icon_state = "jbean_orange"
	filling_color = "#e78108"
	bitesize = 3
	list_reagents = list("orangejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/jellybean/purple
	name = "jelly bean"
	desc = "Желейная конфетка. Гарантированно не вызывает газов. Фиолетовая!"
	icon_state = "jbean_purple"
	filling_color = "#993399"
	bitesize = 3
	list_reagents = list("grapejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/jellybean/chocolate
	name = "jelly bean"
	desc = "Желейная конфетка. Гарантированно не вызывает газов. Шоколадная!"
	icon_state = "jbean_choc"
	filling_color = "#302000"
	bitesize = 3
	list_reagents = list("hot_coco" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/jellybean/popcorn
	name = "jelly bean"
	desc = "Желейная конфетка. Гарантированно не вызывает газов. Со вкусом попкорна!"
	icon_state = "jbean_popcorn"
	filling_color = "#664330"
	bitesize = 3
	list_reagents = list("nutriment" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/jellybean/cola
	name = "jelly bean"
	desc = "Желейная конфетка. Гарантированно не вызывает газов. Со вкусом колы!"
	icon_state = "jbean_cola"
	filling_color = "#102000"
	bitesize = 3
	list_reagents = list("cola" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/jellybean/drgibb
	name = "jelly bean"
	desc = "Желейная конфетка. Гарантированно не вызывает газов. Со вкусом доктора Гибба!"
	icon_state = "jbean_cola"
	filling_color = "#102000"
	bitesize = 3
	list_reagents = list("dr_gibb" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/jellybean/coffee
	name = "jelly bean"
	desc = "Желейная конфетка. Гарантированно не вызывает газов. Со вкусом кофе!"
	icon_state = "jbean_choc"
	filling_color = "#482000"
	bitesize = 3
	list_reagents = list("coffee" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/jellybean/wtf
	name = "jelly bean"
	desc = "Желейная конфетка. Гарантированно не вызывает газов. Вы не уверены, какого она цвета."
	icon_state = "jbean_wtf"
	filling_color = "#60a584"
	bitesize = 3
	list_reagents = list("space_drugs" = 2)

///////////////////////////////////////////
// CANDYBARS! :3
///////////////////////////////////////////

/obj/item/weapon/reagent_containers/food/snacks/candy/candybar
	name = "candy bar"
	cases = list("шоколадный батончик", "шоколадного батончика", "шоколадному батончику", "шоколадный батончик", "шоколадным батончиком", "шоколадном батончике")
	gender = MALE
	desc = "Нуга — любите вы её или ненавидите."
	icon_state = "candy"
	trash = /obj/item/trash/candy
	filling_color = "#7d5f46"

/obj/item/weapon/reagent_containers/food/snacks/candy/rice
	name = "Asteroid Crunch Bar"
	cases = list("батончик «Астероидный хруст»", "батончика «Астероидный хруст»", "батончику «Астероидный хруст»", "батончик «Астероидный хруст»", "батончиком «Астероидный хруст»", "батончике «Астероидный хруст»")
	gender = MALE
	desc = "Хрустящие рисовые вкрапления в восхитительном шоколаде! Любимец шахтёров по всей галактике."
	icon_state = "asteroidcrunch"
	trash = /obj/item/trash/candy
	filling_color = "#7d5f46"

/obj/item/weapon/reagent_containers/food/snacks/candy/yumbaton
	name = "Yum-baton Bar"
	cases = list("батончик «Вкусная дубинка»", "батончика «Вкусная дубинка»", "батончику «Вкусная дубинка»", "батончик «Вкусная дубинка»", "батончиком «Вкусная дубинка»", "батончике «Вкусная дубинка»")
	gender = MALE
	desc = "Шоколад и ириска в форме дубинки. Охрана точно знает, как с такими расправляться!"
	icon_state = "yumbaton"
	item_state = "baton"
	filling_color = "#7d5f46"

/obj/item/weapon/reagent_containers/food/snacks/candy/malper
	name = "Malper Bar"
	cases = list("батончик «Малпер»", "батончика «Малпер»", "батончику «Малпер»", "батончик «Малпер»", "батончиком «Малпер»", "батончике «Малпер»")
	gender = MALE
	desc = "Шоколадный шприц с карамельной начинкой. Именно то, что доктор прописал!"
	icon_state = "malper"
	filling_color = "#7d5f46"

/obj/item/weapon/reagent_containers/food/snacks/candy/caramel_nougat
	name = "Toxins Test Bar"
	cases = list("батончик «Испытание токсинов»", "батончика «Испытание токсинов»", "батончику «Испытание токсинов»", "батончик «Испытание токсинов»", "батончиком «Испытание токсинов»", "батончике «Испытание токсинов»")
	gender = MALE
	desc = "Взрывное сочетание шоколада, карамели и нуги. Наука ещё никогда не была такой вкусной!"
	icon_state = "toxinstest"
	filling_color = "#7d5f46"

/obj/item/weapon/reagent_containers/food/snacks/candy/toolerone
	name = "Tool-erone Bar"
	cases = list("батончик «Тул-ерон»", "батончика «Тул-ерон»", "батончику «Тул-ерон»", "батончик «Тул-ерон»", "батончиком «Тул-ерон»", "батончике «Тул-ерон»")
	gender = MALE
	desc = "Нуга в шоколаде в форме гаечного ключа. Отлично подходит для инженера на бегу!"
	icon_state = "toolerone"
	filling_color = "#7d5f46"

///////////////////////////////////////////
// SUCKERS! :3
///////////////////////////////////////////

/obj/item/weapon/reagent_containers/food/snacks/candy/sucker/red
	name = "sucker"
	desc = "Молодец, так держать! Красный!"
	icon_state = "sucker_red"
	filling_color = "#801e28"
	bitesize = 3
	list_reagents = list("cherryjelly" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/sucker/blue
	name = "sucker"
	desc = "Молодец, так держать! Синий!"
	icon_state = "sucker_blue"
	filling_color = "#863333"
	bitesize = 3
	list_reagents = list("berryjuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/sucker/green
	name = "sucker"
	desc = "Молодец, так держать! Зелёный!"
	icon_state = "sucker_green"
	filling_color = "#365e30"
	bitesize = 3
	list_reagents = list("limejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/sucker/yellow
	name = "sucker"
	desc = "Молодец, так держать! Жёлтый!"
	icon_state = "sucker_yellow"
	filling_color = "#863333"
	bitesize = 3
	list_reagents = list("lemonjuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/sucker/orange
	name = "sucker"
	desc = "Молодец, так держать! Оранжевый!"
	icon_state = "sucker_orange"
	filling_color = "#e78108"
	bitesize = 3
	list_reagents = list("orangejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/sucker/purple
	name = "sucker"
	desc = "Молодец, так держать! Фиолетовый!"
	icon_state = "sucker_purple"
	filling_color = "#993399"
	bitesize = 3
	list_reagents = list("grapejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/sucker/mystery
	name = "sucker?"
	cases = list("леденец?", "леденца?", "леденцу?", "леденец?", "леденцом?", "леденце?")
	gender = MALE
	desc = "???"
	icon_state = "sucker_mystery"
	filling_color = "#ffffff"
	bitesize = 3

/obj/item/weapon/reagent_containers/food/snacks/candy/sucker/mystery/atom_init()
	. = ..()
	reagents.add_reagent(pick(global.chemical_reagents_list), 5)

///////////////////////////////////////////
// WORM GYMS :3
///////////////////////////////////////////

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/red
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Красный!"
	icon_state = "gworm_red"
	filling_color = "#801e28"
	bitesize = 3
	list_reagents = list("cherryjelly" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/blue
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Синий!"
	icon_state = "gworm_blue"
	filling_color = "#863333"
	bitesize = 3
	list_reagents = list("berryjuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/green
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Зелёный!"
	icon_state = "gworm_green"
	filling_color = "#365e30"
	bitesize = 3
	list_reagents = list("limejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/yellow
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Жёлтый!"
	icon_state = "gworm_yellow"
	filling_color = "#863333"
	bitesize = 3
	list_reagents = list("lemonjuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/orange
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Оранжевый!"
	icon_state = "gworm_orange"
	filling_color = "#e78108"
	bitesize = 3
	list_reagents = list("orangejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/purple
	name = "gummy worm"
	desc = "Съедобный червяк из желатина. Фиолетовый!"
	icon_state = "gworm_purple"
	filling_color = "#993399"
	bitesize = 3
	list_reagents = list("grapejuice" = 2)

/obj/item/weapon/reagent_containers/food/snacks/candy/gummyworm/wtf
	name = "gummy worm"
	desc = "Съедобный червяк. Он только что пошевелился?"
	icon_state = "gworm_wtf"
	filling_color = "#60a584"
	bitesize = 3
	list_reagents = list("space_drugs" = 2)

///////////////////////////////////////////
// Ectoplasm o.O
///////////////////////////////////////////
/obj/item/weapon/reagent_containers/food/snacks/ectoplasm
	name = "ectoplasm"
	cases = list("эктоплазма", "эктоплазмы", "эктоплазме", "эктоплазму", "эктоплазмой", "эктоплазме")
	desc = "Жуть! Ни при каких обстоятельствах не употреблять внутрь."
	gender = FEMALE
	icon = 'icons/obj/wizard.dmi'
	icon_state = "ectoplasm"
	list_reagents = list("ectoplasm" = 5)
	origin_tech = "biotech=5"
	food_type = JUNK_FOOD
	food_moodlet = /datum/mood_event/junk_food

/obj/item/weapon/reagent_containers/food/snacks/fries/cardboard
	icon_state = "fries_cardboard"
	trash = /obj/item/trash/fries

/obj/item/weapon/reagent_containers/food/snacks/cheesyfries/cardboard
	icon_state = "cheesyfries_cardboard"
	trash = /obj/item/trash/fries


/// candy heart
/obj/item/weapon/reagent_containers/food/snacks/candyheart
	name = "candy heart"
	cases = list("конфета-сердечко", "конфеты-сердечка", "конфете-сердечку", "конфету-сердечко", "конфетой-сердечком", "конфете-сердечке")
	gender = FEMALE
	icon = 'icons/obj/valentines.dmi'
	icon_state = "candyheart"
	desc = "Конфета в форме сердца, наполненная любовью."
	bitesize = 3
	trash = /obj/item/weapon/paper/lovenote

/obj/item/weapon/reagent_containers/food/snacks/candyheart/atom_init()
	. = ..()
	reagents.add_reagent("nutriment", 2)
	reagents.add_reagent("sugar", 3)
	icon_state = pick("candyheart_pink", "candyheart_green", "candyheart_blue", "candyheart_yellow")

//Xeno species food

/obj/item/weapon/reagent_containers/food/snacks/el_ehum
	name = "El E'hum"
	cases = list("Эль Э'хум", "Эль Э'хума", "Эль Э'хуму", "Эль Э'хум", "Эль Э'хумом", "Эль Э'хуме")
	gender = MALE
	desc = "Тонкие полоски коры дерева элью'а эйл, прокопчённые с листьями сэйню'дра. Готовое блюдо по вкусу напоминает ветчину. Обычно его едят вместе с кусочком коры сэйню'дра, которую удобно носить с собой, что делает его незаменимым в странствиях таджар."
	icon_state = "el_ehum"
	bitesize = 3
	list_reagents = list("nutriment" = 3, "blackpepper" = 3, "bicaridine" = 3)

/obj/item/weapon/reagent_containers/food/snacks/rraasi
	name = "Rraasi"
	cases = list("ррааси", "ррааси", "ррааси", "ррааси", "ррааси", "ррааси")
	gender = NEUTER
	desc = "Популярное блюдо таджар, названное в честь одноглазой рыбы, используемой для его приготовления. Слегка пряный вкус с толчёным сэй'драа. Подаётся холодным на разогретой тарелке. Популяризованное кланом Иннад, это невероятно острое блюдо стало любимым для многих таджар по всему миру. Как правило, ррааси не вредит в разумных количествах, но может шокировать своей остротой."
	icon_state = "rraasi"
	bitesize = 3
	trash = /obj/item/trash/plate
	list_reagents = list("protein" = 3, "carpotoxin" = 3, "blackpepper" = 3)

/obj/item/weapon/reagent_containers/food/snacks/sliceable/kaholket_alkeha
	name = "Kahol'Ket Al'Keha"
	cases = list("Кахоль'Кет Аль'Кеха", "Кахоль'Кет Аль'Кеха", "Кахоль'Кет Аль'Кеха", "Кахоль'Кет Аль'Кеха", "Кахоль'Кет Аль'Кеха", "Кахоль'Кет Аль'Кеха")
	gender = MALE
	desc = "Простой пирог с орехами Чур'их и ягодами, запечённый в Элью'а Эйл."
	icon_state = "kaholket_alkeha"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/cakeslice/kaholket_alkeha
	slices_num = 5
	trash = /obj/item/trash/plate
	list_reagents = list("nutriment" = 12, "berryjuice" = 3, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/cakeslice/kaholket_alkeha
	name = "Kahol'Ket Al'Keha"
	cases = list("кусочек пирога Кахоль'Кет Аль'Кеха", "кусочка пирога Кахоль'Кет Аль'Кеха", "кусочку пирога Кахоль'Кет Аль'Кеха", "кусочек пирога Кахоль'Кет Аль'Кеха", "кусочком пирога Кахоль'Кет Аль'Кеха", "кусочке пирога Кахоль'Кет Аль'Кеха")
	gender = MALE
	desc = "Простой пирог с орехами Чур'их и ягодами, запечённый в Элью'а Эйл."
	icon_state = "kaholket_alkeha_slice"

/obj/item/weapon/reagent_containers/food/snacks/jundarek
	name = "Jun'Darek"
	cases = list("Джун'Дарек", "Джун'Дарека", "Джун'Дареку", "Джун'Дарек", "Джун'Дареком", "Джун'Дареке")
	gender = MALE
	desc = "Рыба, вымоченная в солёном вине."
	icon_state = "jundarek"
	bitesize = 5
	trash = /obj/item/trash/snack_bowl
	list_reagents = list("protein" = 3, "carpotoxin" = 3, "sodiumchloride" = 1, "wine" = 13)

/obj/item/weapon/reagent_containers/food/snacks/soup/fushstvessina
	name = "Fushst'vessina"
	cases = list("Фушст'вессина", "Фушст'вессины", "Фушст'вессине", "Фушст'вессину", "Фушст'вессиной", "Фушст'вессине")
	gender = FEMALE
	desc = "Традиционное пряное блюдо ксеносов."
	icon_state = "fushstvessina"
	bitesize = 5
	trash = /obj/item/trash/snack_bowl
	list_reagents = list("protein" = 2, "nutriment" = 2, "rice" = 3, "plantmatter" = 2, "capsaicin" = 4)

/obj/item/weapon/reagent_containers/food/snacks/adjurahma
	name = "Adjurah'Ma"
	cases = list("Аджура'Ма", "Аджура'Ма", "Аджура'Ма", "Аджура'Ма", "Аджура'Ма", "Аджура'Ма")
	gender = FEMALE
	desc = "Уваренный сироп, которому придают декоративную форму и посыпают хлопьями ореха Чур'их."
	icon_state = "adjurahma"
	bitesize = 3
	list_reagents = list("nutriment" = 2, "water" = 7, "sugar" = 6)

/obj/item/weapon/reagent_containers/food/snacks/julma_tulkrash
	name = "Jul'Ma Tul'Krush"
	cases = list("Джуль'Ма Туль'Краш", "Джуль'Ма Туль'Краша", "Джуль'Ма Туль'Крашу", "Джуль'Ма Туль'Краш", "Джуль'Ма Туль'Крашем", "Джуль'Ма Туль'Краше")
	gender = MALE
	desc = "Очень сладкий бульон из свежего жира, мяса и Джуль'Ма."
	icon_state = "julma_tulkrash"
	bitesize = 5
	trash = /obj/item/trash/snack_bowl
	list_reagents = list("nutriment" = 2, "water" = 8, "protein" = 3, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/sliceable/fasqhtongue
	name = "Fasqh'tongue"
	cases = list("язык фасха", "языка фасха", "языку фасха", "язык фасха", "языком фасха", "языке фасха")
	gender = MALE
	desc = "Сушёный и вяленый в уксусе язык сиссалики. Обычно приправляется чем-нибудь острым и подаётся целиком, занимая добрых полметра на столе."
	icon_state = "fasqhtongue"
	item_state = "fasqhtongue"
	item_state_world = "fasqhtongue_world"
	slice_path = /obj/item/weapon/reagent_containers/food/snacks/fasqhtongueslice
	slices_num = 5
	bitesize = 5
	trash = /obj/item/trash/tray
	list_reagents = list("protein" = 24, "blackpepper" = 3, "vitamin" = 2)

/obj/item/weapon/reagent_containers/food/snacks/fasqhtongueslice
	name = "Fasqh'tongue slice"
	cases = list("ломтик языка фасха", "ломтика языка фасха", "ломтику языка фасха", "ломтик языка фасха", "ломтиком языка фасха", "ломтике языка фасха")
	gender = MALE
	desc = "Ломтик острого инопланетного языка. Пахнет Могесом!"
	icon_state = "fasqhtongueslice"
	item_state = "fasqhtongueslice_world"
	item_state_world = "fasqhtongueslice_world"
	trash = /obj/item/trash/plate
	filling_color = "#bf6655"
	bitesize = 2

/obj/item/weapon/reagent_containers/food/snacks/kefeogeo
	name = "Kefeogeo"
	cases = list("Кефеогео", "Кефеогео", "Кефеогео", "Кефеогео", "Кефеогео", "Кефеогео")
	gender = NEUTER
	desc = "Небольшие ломтики мясной вырезки, высушенные на солнце в острых специях. Получается нечто вроде чипсов из вяленого мяса, которые очень любят дети. Традиционно подаётся на тарелке из съедобного листа папоротника одним из младших членов семьи."
	icon_state = "kefeogeo"
	bitesize = 4
	food_type = NATURAL_FOOD
	list_reagents = list("protein" = 5, "plantmatter" = 3, "sodiumchloride" = 1, "blackpepper" = 1)

