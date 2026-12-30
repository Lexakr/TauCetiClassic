#define IS_NOT_MOLOTOV 0
#define IS_MOLOTOV 1
#define IS_LIT 2

///////////////////////////////////////////////Alchohol bottles! -Agouri //////////////////////////
//Functionally identical to regular drinks. The only difference is that the default bottle size is 100. - Darem
//Bottles now weaken and break when smashed on people's heads. - Giacom

/obj/item/weapon/reagent_containers/food/drinks/bottle
	amount_per_transfer_from_this = 10
	volume = 100
	item_state = "broken_beer" //Generic held-item sprite until unique ones are made.
	var/const/duration = 13 //Directly relates to the 'weaken' duration. Lowered by armor (i.e. helmets)
	var/is_glass = 1 //Whether the 'bottle' is made of glass or not so that milk cartons dont shatter when someone gets hit by it
	var/is_transparent = 1 //Determines whether an overlay of liquid should be added to bottle when it fills

	var/stop_spin_bottle = FALSE //Gotta stop the rotation.

	var/molotov_state = IS_NOT_MOLOTOV
	var/lit_time = null
	resistance_flags = CAN_BE_HIT
	max_integrity = 1 //glass is very fragile

/obj/item/weapon/reagent_containers/food/drinks/bottle/atom_init()
	. = ..()
	if (!is_glass)
		verbs -= /obj/item/weapon/reagent_containers/food/drinks/bottle/verb/spin_bottle

/obj/item/weapon/reagent_containers/food/drinks/bottle/verb/spin_bottle()
	set name = "Spin bottle"
	set category = "Object"
	set src in view(1)

	if(!ishuman(usr))  //Checking human and status
		return
	if(usr.incapacitated())
		return
	if(usr.is_busy())
		return

	if(!stop_spin_bottle)
		if(usr.get_active_hand() == src || usr.get_inactive_hand() == src)
			usr.drop_from_inventory(src)

		visible_message("<span class='warning'>[usr] spins \the [src]!</span>")
		if(isturf(loc))
			var/speed = rand(1, 3)
			var/loops
			var/sleep_not_stacking
			switch(speed) //At a low speed, the bottle should not make 10 loops
				if(3)
					loops = rand(7, 10)
					sleep_not_stacking = 40
				if(1 to 2)
					loops = rand(10, 15)
					sleep_not_stacking = 25

			stop_spin_bottle = TRUE
			playsound(src, 'sound/items/glass_containers/bottle_spin.ogg', VOL_EFFECTS_MASTER)
			SpinAnimation(speed, loops, pick(0, 1)) //SpinAnimation(speed, loops, clockwise, segments)
			transform = turn(matrix(), dir2angle(pick(alldirs)))
			sleep(sleep_not_stacking) //Not stacking
			stop_spin_bottle = FALSE

/obj/item/weapon/reagent_containers/food/drinks/bottle/pickup(mob/living/user)
	. = ..()
	animate(src, transform = null, time = 0) //Restore bottle to its original position
	if(reagents.total_volume > 0)
		playsound(user, 'sound/items/glass_containers/bottle_take-liquid.ogg', VOL_EFFECTS_MASTER)
	else
		playsound(user, 'sound/items/glass_containers/bottle_take-empty.ogg', VOL_EFFECTS_MASTER)

/obj/item/weapon/reagent_containers/food/drinks/bottle/dropped(mob/user)
	. = ..()
	if(isturf(loc) && (user.loc != loc))
		if(reagents.total_volume > 0)
			playsound(user, 'sound/items/glass_containers/bottle_put-liquid.ogg', VOL_EFFECTS_MASTER)
		else
			playsound(user, 'sound/items/glass_containers/bottle_put-empty.ogg', VOL_EFFECTS_MASTER)

/obj/item/weapon/reagent_containers/food/drinks/bottle/proc/blend_icon(obj/item/weapon/broken_bottle/bottle)
	var/icon/I = new('icons/obj/drinks.dmi', icon_state)
	I.Blend(bottle.broken_outline, ICON_OVERLAY, rand(5), 1)
	I.SwapColor(rgb(255, 0, 220, 255), rgb(0, 0, 0, 0))
	bottle.icon = I

/obj/item/weapon/reagent_containers/food/drinks/bottle/proc/smash(mob/living/target, mob/living/user)

	//Creates a shattering noise and replaces the bottle with a broken_bottle
	user.drop_item()
	var/obj/item/weapon/broken_bottle/B = new /obj/item/weapon/broken_bottle(user.loc)
	user.put_in_active_hand(B)
	if(prob(33))
		new/obj/item/weapon/shard(target.loc) // Create a glass shard at the target's location!
	B.icon_state = src.icon_state

	blend_icon(B)

	playsound(src, pick(SOUNDIN_SHATTER), VOL_EFFECTS_MASTER)
	user.put_in_active_hand(B)
	transfer_fingerprints_to(B)
	if(molotov_state == IS_LIT)
		var/turf/T = get_turf(target)
		T.hotspot_expose(1000, 500)

	qdel(src)

/obj/item/weapon/reagent_containers/food/drinks/bottle/on_reagent_change()
	if(is_glass && is_transparent)
		update_icon()

/obj/item/weapon/reagent_containers/food/drinks/bottle/update_icon()
	show_filler_on_icon(3, 24, 0)
	cut_overlays()
	if(molotov_state == IS_MOLOTOV)
		add_overlay(image(icon, "molotov"))
	if(molotov_state == IS_LIT)
		add_overlay(image(icon, "molotov_lit"))

/obj/item/weapon/reagent_containers/food/drinks/bottle/proc/can_smash()
	return is_glass

/obj/item/weapon/reagent_containers/food/drinks/bottle/attack(mob/living/target, mob/living/user, def_zone)
	if(user.a_intent != INTENT_HARM || !can_smash())
		return ..()

	if(!target)
		return

	force = 15 //Smashing bottles over someoen's head hurts.

	var/armor_block = 0 //Get the target's armour values for normal attack damage.
	var/armor_duration = 0 //The more force the bottle has, the longer the duration.

	//Calculating duration and calculating damage.
	if(ishuman(target))

		var/mob/living/carbon/human/H = target
		armor_block = H.run_armor_check(def_zone, MELEE) // For normal attack damage

		//Calculating the weakening duration for the target.
		if(def_zone == BP_HEAD)
			armor_duration = (duration - armor_block) + force

	else
		//Only humans can have armour, right?
		armor_block = target.run_armor_check(def_zone, MELEE)
		if(def_zone == BP_HEAD)
			armor_duration = duration + force
	armor_duration /= 10

	//Apply the damage!
	target.apply_damage(force, BRUTE, def_zone, armor_block)

	// You are going to knock someone out for longer if they are not wearing a helmet.
	if(def_zone == BP_HEAD && iscarbon(target))

		//Display an attack message.
		if(target != user)
			user.visible_message("<span class='warning'><B>[target] has been hit over the head with a bottle of [src.name], by [user]!</B></span>")
		else
			user.visible_message("<span class='warning'><B>[target] hit himself with a bottle of [src.name] on the head!</B></span>")
		//Weaken the target for the duration that we calculated and divide it by 5.
		if(armor_duration)
			target.apply_effect(min(armor_duration, 10) , WEAKEN) // Never weaken more than a flash!

	else
		//Default attack message and don't weaken the target.
		if(target != user)
			user.visible_message("<span class='warning'><B>[target] has been attacked with a bottle of [src.name], by [user]!</B></span>")
		else
			user.visible_message("<span class='warning'><B>[target] has attacked himself with a bottle of [src.name]!</B></span>")

	//Attack logs
	target.log_combat(user, "smashed with a [name], reagents: [reagentlist(src)] (INTENT: [uppertext(user.a_intent)])")

	//The reagents in the bottle splash all over the target, thanks for the idea Nodrak
	if(src.reagents)
		for(var/mob/O in viewers(user, null))
			O.show_message(text("<span class='notice'><B>The contents of the [src] splashes all over [target]!</B></span>"), 1)
		reagents.standard_splash(target, user = user)

	//Finally, smash the bottle. This kills (del) the bottle.
	smash(target, user)

	// We're smashing the bottle into mob's face. There's no need for an afterattack.
	return TRUE

/obj/item/weapon/reagent_containers/food/drinks/bottle/afterattack(atom/target, mob/user, proximity, params)
	. = ..()
	if(target.is_open_container())
		if(reagents.total_volume && target.reagents.total_volume < target.reagents.maximum_volume)
			playsound(user, 'sound/items/glass_containers/bottle_pouring.ogg', VOL_EFFECTS_MASTER, 800)

/obj/item/weapon/reagent_containers/food/drinks/bottle/throw_impact(atom/hit_atom, datum/thrownthing/throwingdatum)
	if(..())
		return
	if(is_glass)
		var/obj/item/weapon/broken_bottle/BB =  new /obj/item/weapon/broken_bottle(loc)
		blend_icon(BB)
		playsound(src, pick(SOUNDIN_SHATTER), VOL_EFFECTS_MASTER)
		new /obj/item/weapon/shard(loc)
		reagents.standard_splash(loc)
		if(molotov_state == IS_LIT)
			var/turf/T = get_turf(hit_atom)
			T.hotspot_expose(1000, 500)
			if(isliving(hit_atom))
				var/mob/living/L = hit_atom
				L.IgniteMob()
		qdel(src)

/obj/item/weapon/reagent_containers/food/drinks/bottle/bullet_act(obj/item/projectile/Proj, def_zone)
	if(Proj.checkpass(PASSGLASS))
		return PROJECTILE_FORCE_MISS

	return ..()

/obj/item/weapon/reagent_containers/food/drinks/bottle/deconstruct()
	var/obj/item/weapon/broken_bottle/BB =  new /obj/item/weapon/broken_bottle(loc)
	blend_icon(BB)
	BB.pixel_x = rand(-5, 5)
	BB.pixel_y = rand(-5, 5)
	playsound(src, pick(SOUNDIN_SHATTER), VOL_EFFECTS_MASTER)
	var/obj/item/weapon/shard/S = new(loc)
	if(prob(75))
		S.throw_at(get_step(src, pick(alldirs)), rand(1, 6), 2)
	S.pixel_x = rand(-5, 5)
	S.pixel_y = rand(-5, 5)
	reagents.standard_splash(loc)
	..()

/obj/item/weapon/reagent_containers/food/drinks/bottle/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/stack/sheet/cloth) && is_glass && molotov_state == IS_NOT_MOLOTOV)
		var/obj/item/stack/sheet/cloth/C = I
		C.use(1)
		molotov_state = IS_MOLOTOV
		flags ^= OPENCONTAINER
		to_chat(user, "<span class='notice'You stuff some cloth into the bottleneck.</span>")

	if(istype(I, /obj/item/weapon/lighter))
		var/obj/item/weapon/lighter/L = I
		if(L.lit && molotov_state == IS_MOLOTOV)
			molotov_state = IS_LIT
			lit_time = world.time + rand(200, 400)
			user.visible_message("<span class='warning'>[user] lights up a molotov!</span>")
			playsound(src, 'sound/items/torch.ogg', VOL_EFFECTS_MASTER)
			START_PROCESSING(SSobj, src)

	update_icon()

/obj/item/weapon/reagent_containers/food/drinks/bottle/process()
	if(world.time >= lit_time)
		throw_impact(loc)

/obj/item/weapon/reagent_containers/food/drinks/bottle/attack_self(mob/user)
	if(molotov_state == IS_MOLOTOV)
		new /obj/item/stack/sheet/cloth(user.loc)
		molotov_state = IS_NOT_MOLOTOV
		flags |= OPENCONTAINER
		update_icon()

/obj/item/weapon/reagent_containers/food/drinks/bottle/try_wrap_up(wrap_type, wrap_icon_state = "deliverybottle")
	. = ..()

//Keeping this here for now, I'll ask if I should keep it here.
/obj/item/weapon/broken_bottle
	name = "Broken Bottle"
	cases = list("разбитая бутылка", "разбитой бутылки", "разбитой бутылке", "разбитую бутылку", "разбитой бутылкой", "разбитой бутылке")
	gender = FEMALE
	desc = "Бутылка с острым разбитым донышком."
	w_class = SIZE_TINY
	icon = 'icons/obj/drinks.dmi'
	icon_state = "broken_bottle"
	force = 9.0
	throwforce = 5.0
	throw_speed = 3
	throw_range = 5
	item_state = "beer"
	attack_verb = list("stabbed", "slashed", "attacked")
	sharp = 1
	edge = 0
	var/icon/broken_outline = icon('icons/obj/drinks.dmi', "broken")
	resistance_flags = CAN_BE_HIT
	max_integrity = 1 //glass is very fragile

/obj/item/weapon/broken_bottle/attack(mob/living/carbon/M, mob/living/carbon/user)
	playsound(src, 'sound/weapons/bladeslice.ogg', VOL_EFFECTS_MASTER)
	return ..()

/obj/item/weapon/broken_bottle/after_throw(datum/callback/callback)
	..()
	deconstruct()

/obj/item/weapon/broken_bottle/bullet_act(obj/item/projectile/Proj, def_zone)
	if(Proj.checkpass(PASSGLASS))
		return PROJECTILE_FORCE_MISS

	return ..()

/obj/item/weapon/broken_bottle/deconstruct()
	playsound(src, pick(SOUNDIN_SHATTER), VOL_EFFECTS_MASTER)
	var/obj/item/weapon/shard/S = new(loc)
	if(prob(75))
		S.throw_at(get_step(src, pick(alldirs)), rand(1, 6), 2)
	S.pixel_x = rand(-5, 5)
	S.pixel_y = rand(-5, 5)
	..()

/obj/item/weapon/reagent_containers/food/drinks/bottle/gin
	name = "Griffeater Gin"
	cases = list("джин «Гриффитер»", "джина «Гриффитер»", "джину «Гриффитер»", "джин «Гриффитер»", "джином «Гриффитер»", "джине «Гриффитер»")
	gender = MALE
	desc = "Бутылка высококачественного джина, произведённого на космической станции Новый Лондон."
	icon_state = "ginbottle"
	list_reagents = list("gin" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/whiskey
	name = "Uncle Git's Special Reserve"
	cases = list("виски «Особый резерв дядюшки Гита»", "виски «Особый резерв дядюшки Гита»", "виски «Особый резерв дядюшки Гита»", "виски «Особый резерв дядюшки Гита»", "виски «Особый резерв дядюшки Гита»", "виски «Особый резерв дядюшки Гита»")
	gender = MALE
	desc = "Первоклассный односолодовый виски, бережно выдержанный в туннелях ядерного убежища. ТУННЕЛЬНЫЙ ВИСКИ РУЛИТ."
	icon_state = "whiskeybottle"
	list_reagents = list("whiskey" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/vodka
	name = "Tunguska Triple Distilled"
	cases = list("водка «Тунгуска» тройной перегонки", "водки «Тунгуска» тройной перегонки", "водке «Тунгуска» тройной перегонки", "водку «Тунгуска» тройной перегонки", "водкой «Тунгуска» тройной перегонки", "водке «Тунгуска» тройной перегонки")
	gender = FEMALE
	desc = "Ах, водка. Любимый напиток И топливо русских по всему миру."
	icon_state = "vodkabottle"
	list_reagents = list("vodka" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/tequilla
	name = "Caccavo Guaranteed Quality Tequilla"
	cases = list("текила «Каккаво» гарантированного качества", "текилы «Каккаво» гарантированного качества", "текиле «Каккаво» гарантированного качества", "текилу «Каккаво» гарантированного качества", "текилой «Каккаво» гарантированного качества", "текиле «Каккаво» гарантированного качества")
	gender = FEMALE
	desc = "Изготовлена из отборных нефтепродуктов, чистого талидомида и других первоклассных ингредиентов!"
	icon_state = "tequillabottle"
	list_reagents = list("tequilla" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/bottleofnothing
	name = "Bottle of Nothing"
	cases = list("бутылка ничего", "бутылки ничего", "бутылке ничего", "бутылку ничего", "бутылкой ничего", "бутылке ничего")
	gender = FEMALE
	desc = "Бутылка, наполненная ничем."
	icon_state = "bottleofnothing"
	list_reagents = list("nothing" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/patron
	name = "Wrapp Artiste Patron"
	cases = list("патрон «Рэпп Артист»", "патрона «Рэпп Артист»", "патрону «Рэпп Артист»", "патрон «Рэпп Артист»", "патроном «Рэпп Артист»", "патроне «Рэпп Артист»")
	gender = MALE
	desc = "Текила с серебром, подаваемая в космических ночных клубах по всей галактике."
	icon_state = "patronbottle"
	list_reagents = list("patron" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/rum
	name = "Captain Pete's Cuban Spiced Rum"
	cases = list("кубинский пряный ром «Капитан Пит»", "кубинского пряного рома «Капитан Пит»", "кубинскому пряному рому «Капитан Пит»", "кубинский пряный ром «Капитан Пит»", "кубинским пряным ромом «Капитан Пит»", "кубинском пряном роме «Капитан Пит»")
	gender = MALE
	desc = "Это не просто ром, о нет. Это буквально ГРИФ в бутылке."
	icon_state = "rumbottle"
	list_reagents = list("rum" = 100)
/obj/item/weapon/reagent_containers/food/drinks/bottle/champagne
	name = "Duc de Paris Brut"
	cases = list("шампанское «Дюк де Пари Брют»", "шампанского «Дюк де Пари Брют»", "шампанскому «Дюк де Пари Брют»", "шампанское «Дюк де Пари Брют»", "шампанским «Дюк де Пари Брют»", "шампанском «Дюк де Пари Брют»")
	gender = NEUTER
	desc = "Изысканный напиток. Подавать охлаждённым."
	icon_state = "chambottle"
	list_reagents = list("champagne" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/holywater
	name = "Holy Flask"
	cases = list("святая фляга", "святой фляги", "святой фляге", "святую флягу", "святой флягой", "святой фляге")
	gender = FEMALE
	desc = "Фляга со священной водой капеллана."
	icon_state = "holyflask"
	list_reagents = list("water" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/vermouth
	name = "Goldeneye Vermouth"
	cases = list("вермут «Золотой глаз»", "вермута «Золотой глаз»", "вермуту «Золотой глаз»", "вермут «Золотой глаз»", "вермутом «Золотой глаз»", "вермуте «Золотой глаз»")
	gender = MALE
	desc = "Сладкая, сладкая сухость~"
	icon_state = "vermouthbottle"
	list_reagents = list("vermouth" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/kahlua
	name = "Robert Robust's Coffee Liqueur"
	cases = list("кофейный ликёр Роберта Робуста", "кофейного ликёра Роберта Робуста", "кофейному ликёру Роберта Робуста", "кофейный ликёр Роберта Робуста", "кофейным ликёром Роберта Робуста", "кофейном ликёре Роберта Робуста")
	gender = MALE
	desc = "Широко известный мексиканский ликёр со вкусом кофе. Производится с 1936 года, ХОНК!"
	icon_state = "kahluabottle"
	list_reagents = list("kahlua" = 100)
	is_transparent = 0

/obj/item/weapon/reagent_containers/food/drinks/bottle/goldschlager
	name = "College Girl Goldschlager"
	cases = list("гольдшлегер «Студентка»", "гольдшлегера «Студентка»", "гольдшлегеру «Студентка»", "гольдшлегер «Студентка»", "гольдшлегером «Студентка»", "гольдшлегере «Студентка»")
	gender = MALE
	desc = "Потому что только они станут пить 50-градусный коричный шнапс."
	icon_state = "goldschlagerbottle"
	list_reagents = list("goldschlager" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/cognac
	name = "Chateau De Baton Premium Cognac"
	cases = list("премиум-коньяк «Шато де Батон»", "премиум-коньяка «Шато де Батон»", "премиум-коньяку «Шато де Батон»", "премиум-коньяк «Шато де Батон»", "премиум-коньяком «Шато де Батон»", "премиум-коньяке «Шато де Батон»")
	gender = MALE
	desc = "Сладкий и крепкий алкогольный напиток, созданный после многочисленных перегонок и долгих лет выдержки. Может, в этот раз не стоит кричать «ШИТКЬЮРИТИ»."
	icon_state = "cognacbottle"
	list_reagents = list("cognac" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/wine
	name = "Doublebeard Bearded Special Wine"
	cases = list("вино «Особое бородатое»", "вина «Особое бородатое»", "вину «Особое бородатое»", "вино «Особое бородатое»", "вином «Особое бородатое»", "вине «Особое бородатое»")
	gender = NEUTER
	desc = "Вокруг бутылки витает слабая аура неловкости и жгучего стыда."
	icon_state = "winebottle"
	list_reagents = list("wine" = 100)
	is_transparent = 0

/obj/item/weapon/reagent_containers/food/drinks/bottle/absinthe
	name = "Jailbreaker Verte"
	cases = list("абсент «Побег из тюрьмы»", "абсента «Побег из тюрьмы»", "абсенту «Побег из тюрьмы»", "абсент «Побег из тюрьмы»", "абсентом «Побег из тюрьмы»", "абсенте «Побег из тюрьмы»")
	gender = MALE
	desc = "Один глоток — и вы точно знаете, что вечер удастся."
	icon_state = "absinthebottle"
	list_reagents = list("absinthe" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/melonliquor
	name = "Emeraldine Melon Liquor"
	cases = list("дынный ликёр «Эмеральдин»", "дынного ликёра «Эмеральдин»", "дынному ликёру «Эмеральдин»", "дынный ликёр «Эмеральдин»", "дынным ликёром «Эмеральдин»", "дынном ликёре «Эмеральдин»")
	gender = MALE
	desc = "Бутылка 23-градусного дынного ликёра «Эмеральдин». Сладкий и лёгкий."
	icon_state = "melonliquorbottle"
	list_reagents = list("melonliquor" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/bluecuracao
	name = "Miss Blue Curacao"
	cases = list("ликёр «Мисс Блю Кюрасао»", "ликёра «Мисс Блю Кюрасао»", "ликёру «Мисс Блю Кюрасао»", "ликёр «Мисс Блю Кюрасао»", "ликёром «Мисс Блю Кюрасао»", "ликёре «Мисс Блю Кюрасао»")
	gender = MALE
	desc = "Фруктовый, исключительно лазурный напиток. Не даёт выпившему способности применять пятую магию."
	icon_state = "bluecuracaobottle"
	list_reagents = list("bluecuracao" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/grenadine
	name = "Briar Rose Grenadine Syrup"
	cases = list("сироп гренадин «Шиповник»", "сиропа гренадин «Шиповник»", "сиропу гренадин «Шиповник»", "сироп гренадин «Шиповник»", "сиропом гренадин «Шиповник»", "сиропе гренадин «Шиповник»")
	gender = MALE
	desc = "Сладкий с кислинкой барный сироп, используемый для придания напиткам цвета и вкуса."
	icon_state = "grenadinebottle"
	list_reagents = list("grenadine" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/pwine
	name = "Warlock's Velvet"
	cases = list("вино «Бархат чернокнижника»", "вина «Бархат чернокнижника»", "вину «Бархат чернокнижника»", "вино «Бархат чернокнижника»", "вином «Бархат чернокнижника»", "вине «Бархат чернокнижника»")
	gender = NEUTER
	desc = "Какая восхитительная упаковка для наверняка первоклассного вина! Урожай, должно быть, изумительный!"
	icon_state = "pwinebottle"
	list_reagents = list("pwine" = 100)
	is_transparent = 0

//////////////////////////JUICES AND STUFF ///////////////////////

/obj/item/weapon/reagent_containers/food/drinks/bottle/orangejuice
	name = "Orange Juice"
	cases = list("апельсиновый сок", "апельсинового сока", "апельсиновому соку", "апельсиновый сок", "апельсиновым соком", "апельсиновом соке")
	gender = MALE
	desc = "Полон витаминов и вкуса!"
	icon_state = "orangejuice"
	item_state = "carton"
	list_reagents = list("orangejuice" = 100)
	is_glass = 0

/obj/item/weapon/reagent_containers/food/drinks/bottle/cream
	name = "Milk Cream"
	cases = list("сливки", "сливок", "сливкам", "сливки", "сливками", "сливках")
	gender = PLURAL
	desc = "Это сливки. Сделаны из молока. А вы чего ожидали внутри?"
	icon_state = "cream"
	item_state = "carton"
	list_reagents = list("cream" = 100)
	is_glass = 0

/obj/item/weapon/reagent_containers/food/drinks/bottle/tomatojuice
	name = "Tomato Juice"
	cases = list("томатный сок", "томатного сока", "томатному соку", "томатный сок", "томатным соком", "томатном соке")
	gender = MALE
	desc = "Ну, по крайней мере, он ВЫГЛЯДИТ как томатный сок. Из-за всей этой красноты не разберёшь."
	icon_state = "tomatojuice"
	item_state = "carton"
	list_reagents = list("tomatojuice" = 100)
	is_glass = 0

/obj/item/weapon/reagent_containers/food/drinks/bottle/limejuice
	name = "Lime Juice"
	cases = list("лаймовый сок", "лаймового сока", "лаймовому соку", "лаймовый сок", "лаймовым соком", "лаймовом соке")
	gender = MALE
	desc = "Кисло-сладкая вкуснятина."
	icon_state = "limejuice"
	item_state = "carton"
	list_reagents = list("limejuice" = 100)
	is_glass = 0

/obj/item/weapon/reagent_containers/food/drinks/bottle/ale
	name = "Magm-Ale"
	cases = list("магм-эль", "магм-эля", "магм-элю", "магм-эль", "магм-элем", "магм-эле")
	gender = MALE
	desc = "Любимый напиток настоящего дворфа."
	icon_state = "alebottle"
	list_reagents = list("ale" = 100)

/obj/item/weapon/reagent_containers/food/drinks/bottle/beer
	name = "Space Beer"
	cases = list("космическое пиво", "космического пива", "космическому пиву", "космическое пиво", "космическим пивом", "космическом пиве")
	gender = NEUTER
	desc = "Содержит только воду, солод, хмель и антибиотики."
	icon_state = "beer"
	list_reagents = list("beer" = 90, "spaceacillin" = 10)

