/datum/reagent/consumable
	name = "Consumable"
	id = "consumable"
	cases = list("пищевой продукт", "пищевого продукта", "пищевому продукту", "пищевой продукт", "пищевым продуктом", "пищевом продукте")
	gender = MALE
	custom_metabolism = FOOD_METABOLISM
	nutriment_factor = 0.25
	taste_message = null
	var/last_volume = 0 // Check digestion code below.

	data = list()

/datum/reagent/consumable/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(volume > last_volume)
		var/nutriment_value = nutriment_factor * custom_metabolism * M.mob_metabolism_mod.Get()
		var/to_add = rand(0, volume - last_volume) * nutriment_value
		M.reagents.add_reagent("nutriment", ((volume - last_volume) * nutriment_value) - to_add)
		if(diet_flags & DIET_ALL)
			M.reagents.add_reagent("nutriment", to_add)
		else if(diet_flags & DIET_MEAT)
			M.reagents.add_reagent("protein", to_add)
		else if(diet_flags & DIET_PLANT)
			M.reagents.add_reagent("plantmatter", to_add)
		else if(diet_flags & DIET_DAIRY)
			M.reagents.add_reagent("dairy", to_add)
		last_volume = volume
	return TRUE

/datum/reagent/nutriment
	name = "Nutriment"
	id = "nutriment"
	cases = list("нутриенты", "нутриентов", "нутриентам", "нутриенты", "нутриентами", "нутриентах")
	gender = PLURAL
	description = "Все витамины, минералы и углеводы, необходимые организму, в чистом виде."
	reagent_state = SOLID
	nutriment_factor = 8 // 1 nutriment reagent is 10 nutrition actually, which is confusing, but it works.
	custom_metabolism = FOOD_METABOLISM * 2 // It's balanced so you gain the nutrition, but slightly faster.
	color = "#664330" // rgb: 102, 67, 48
	taste_message = "пресной еды"

/datum/reagent/nutriment/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(istype(M))
		if(iscarbon(M))
			var/mob/living/carbon/C = M
			if(C.can_eat(diet_flags))
				C.nutrition += nutriment_factor
				if(prob(50))
					C.adjustBruteLoss(-1)
		else
			M.nutrition += nutriment_factor
	return TRUE

/datum/reagent/nutriment/protein // Meat-based protein, digestable by carnivores and omnivores, worthless to herbivores
	name = "Protein"
	id = "protein"
	cases = list("белок", "белка", "белку", "белок", "белком", "белке")
	gender = MALE
	description = "Различные незаменимые белки и жиры, обычно содержащиеся в мясе и крови животных."
	diet_flags = DIET_MEAT
	taste_message = "мяса"

/datum/reagent/nutriment/protein/on_skrell_digest(mob/living/M)
	M.adjustToxLoss(2 * FOOD_METABOLISM)
	return FALSE

/datum/reagent/nutriment/plantmatter // Plant-based biomatter, digestable by herbivores and omnivores, worthless to carnivores
	name = "Plant-matter"
	id = "plantmatter"
	cases = list("растительная материя", "растительной материи", "растительной материи", "растительную материю", "растительной материей", "растительной материи")
	gender = FEMALE
	description = "Богатые витаминами волокна и природные сахара, обычно содержащиеся в свежих плодах."
	diet_flags = DIET_PLANT
	taste_message = "растительности"

/datum/reagent/nutriment/dairy // Milk-based biomatter.
	name = "dairy"
	id = "dairy"
	cases = list("молочные продукты", "молочных продуктов", "молочным продуктам", "молочные продукты", "молочными продуктами", "молочных продуктах")
	gender = PLURAL
	description = "Вкусная субстанция, которую дают коровы, съевшие много травы."
	diet_flags = DIET_DAIRY
	taste_message = "молочных продуктов"

/datum/reagent/consumable/sprinkles
	name = "Sprinkles"
	id = "sprinkles"
	cases = list("кондитерская посыпка", "кондитерской посыпки", "кондитерской посыпке", "кондитерскую посыпку", "кондитерской посыпкой", "кондитерской посыпке")
	gender = FEMALE
	description = "Разноцветные сахарные крошки, которыми обычно посыпают пончики. Любимое лакомство копов."
	color = "#ff00ff" // rgb: 255, 0, 255
	taste_message = "сладости"

/datum/reagent/consumable/sprinkles/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(ishuman(M) && (M.job in list("Security Officer", "Head of Security", "Detective", "Warden", "Captain")))
		M.heal_bodypart_damage(1, 1)

/datum/reagent/consumable/syndicream
	name = "Cream filling"
	id = "syndicream"
	cases = list("кремовая начинка", "кремовой начинки", "кремовой начинке", "кремовую начинку", "кремовой начинкой", "кремовой начинке")
	gender = FEMALE
	description = "Вкуснейшая кремовая начинка загадочного происхождения. Преступно хороша на вкус."
	color = "#ab7878" // rgb: 171, 120, 120

/datum/reagent/consumable/syndicream/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(ishuman(M) && M.mind && M.mind.special_role)
		M.heal_bodypart_damage(1, 1)

/datum/reagent/nutriment/dairy/on_skrell_digest(mob/living/M) // Is not as poisonous to skrell.
	M.adjustToxLoss(1 * FOOD_METABOLISM)
	return FALSE

/datum/reagent/consumable/strangejam
	name = "Strange Jam"
	id = "strangejam"
	cases = list("странный джем", "странного джема", "странному джему", "странный джем", "странным джемом", "странном джеме")
	gender = MALE
	description = "Мерцающая субстанция, добытая из счастливых таяранских детей."
	taste_message = "счастья"
	color = "#9e1023" // rgb: 158, 16, 35

/datum/reagent/consumable/strangejam/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(prob(20))
		to_chat(M, "<span class='notice'>The world seems... kinder.</span>")
		M.heal_bodypart_damage(1, 1)

/datum/reagent/consumable/soysauce
	name = "Soysauce"
	id = "soysauce"
	cases = list("соевый соус", "соевого соуса", "соевому соусу", "соевый соус", "соевым соусом", "соевом соусе")
	gender = MALE
	description = "Солёный соус, приготовленный из сои."
	reagent_state = LIQUID
	nutriment_factor = 0.5
	color = "#792300" // rgb: 121, 35, 0
	taste_message = "соли"
	diet_flags = DIET_MEAT

/datum/reagent/consumable/ketchup
	name = "Ketchup"
	id = "ketchup"
	cases = list("кетчуп", "кетчупа", "кетчупу", "кетчуп", "кетчупом", "кетчупе")
	gender = MALE
	description = "Кетчуп, томатный соус — как ни назови, это томатная паста."
	reagent_state = LIQUID
	nutriment_factor = 1.25
	color = "#731008" // rgb: 115, 16, 8
	taste_message = "кетчупа"
	diet_flags = DIET_PLANT

/datum/reagent/consumable/flour
	name = "Flour"
	id = "flour"
	cases = list("мука", "муки", "муке", "муку", "мукой", "муке")
	gender = FEMALE
	description = "Именно этим обмазываются с ног до головы, чтобы притворяться привидением."
	reagent_state = LIQUID
	nutriment_factor = 0.1
	color = "#f5eaea" // rgb: 245, 234, 234
	taste_message = "муки"
	diet_flags = DIET_PLANT

/datum/reagent/consumable/capsaicin
	name = "Capsaicin Oil"
	id = "capsaicin"
	cases = list("капсаициновое масло", "капсаицинового масла", "капсаициновому маслу", "капсаициновое масло", "капсаициновым маслом", "капсаициновом масле")
	gender = NEUTER
	description = "Именно это делает перец чили острым."
	reagent_state = LIQUID
	color = "#b31008" // rgb: 179, 16, 8
	taste_message = "<span class='warning'>ЖГУЧЕЙ ОСТРОТЫ</span>"

/datum/reagent/consumable/capsaicin/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(!data["ticks"])
		data["ticks"] = 1
	switch(data["ticks"])
		if(1 to 15)
			M.adjust_bodytemperature(5 * TEMPERATURE_DAMAGE_COEFFICIENT)
			if(holder.has_reagent("frostoil"))
				holder.remove_reagent("frostoil", 5)
			if(isslime(M))
				M.adjust_bodytemperature(rand(5,20))
		if(15 to 25)
			M.adjust_bodytemperature(10 * TEMPERATURE_DAMAGE_COEFFICIENT)
			if(isslime(M))
				M.adjust_bodytemperature(rand(10,20))
		if(25 to INFINITY)
			M.adjust_bodytemperature(15 * TEMPERATURE_DAMAGE_COEFFICIENT)
			if(isslime(M))
				M.adjust_bodytemperature(rand(15,20))
	data["ticks"]++

/datum/reagent/consumable/condensedcapsaicin
	name = "Condensed Capsaicin"
	id = "condensedcapsaicin"
	cases = list("концентрированный капсаицин", "концентрированного капсаицина", "концентрированному капсаицину", "концентрированный капсаицин", "концентрированным капсаицином", "концентрированном капсаицине")
	gender = MALE
	description = "Химическое вещество, применяемое для самообороны и в работе полиции."
	reagent_state = LIQUID
	color = "#b31008" // rgb: 179, 16, 8
	taste_message = "<span class='userdanger'>ЧИСТОГО ОГНЯ</span>"

/datum/reagent/consumable/condensedcapsaicin/reaction_mob(mob/living/M, method=TOUCH, volume)
	if(!isliving(M))
		return
	if(HAS_TRAIT(M, TRAIT_NO_PAIN))
		return
	if(method == TOUCH)
		if(ishuman(M))
			var/mob/living/carbon/human/victim = M
			var/mouth_covered = 0
			var/eyes_covered = 0
			var/obj/item/safe_thing = null
			if(victim.wear_mask)
				if (victim.wear_mask.flags & MASKCOVERSEYES)
					eyes_covered = 1
					safe_thing = victim.wear_mask
				if (victim.wear_mask.flags & MASKCOVERSMOUTH)
					mouth_covered = 1
					safe_thing = victim.wear_mask
			if(victim.head)
				if (victim.head.flags & MASKCOVERSEYES)
					eyes_covered = 1
					safe_thing = victim.head
				if (victim.head.flags & MASKCOVERSMOUTH)
					mouth_covered = 1
					safe_thing = victim.head
			if(victim.glasses)
				eyes_covered = 1
				if (!safe_thing)
					safe_thing = victim.glasses
			if (eyes_covered && mouth_covered)
				to_chat(victim, "<span class='userdanger'>Your [safe_thing] protects you from the pepperspray!</span>")
				return
			else if (mouth_covered)	// Reduced effects if partially protected
				to_chat(victim, "<span class='userdanger'> Your [safe_thing] protect you from most of the pepperspray!</span>")
				victim.blurEyes(15)
				victim.eye_blind = max(M.eye_blind, 5)
				victim.Stun(5)
				victim.Weaken(5)
				return
			else if (eyes_covered) // Eye cover is better than mouth cover
				to_chat(victim, "<span class='userdanger'> Your [safe_thing] protects your eyes from the pepperspray!</span>")
				victim.emote("scream")
				victim.blurEyes(5)
				return
			else // Oh dear :D
				victim.emote("scream")
				to_chat(victim, "<span class='userdanger'> You're sprayed directly in the eyes with pepperspray!</span>")
				victim.blurEyes(25)
				victim.eye_blind = max(M.eye_blind, 10)
				victim.Stun(5)
				victim.Weaken(5)

/datum/reagent/consumable/condensedcapsaicin/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(prob(5))
		M.visible_message("<span class='warning'>[M] [pick("dry heaves!","coughs!","splutters!")]</span>")

/datum/reagent/consumable/frostoil
	name = "Frost Oil"
	id = "frostoil"
	cases = list("морозное масло", "морозного масла", "морозному маслу", "морозное масло", "морозным маслом", "морозном масле")
	gender = NEUTER
	description = "Особое масло, заметно охлаждающее тело. Добывается из ледяного перца."
	reagent_state = LIQUID
	color = "#b31008" // rgb: 139, 166, 233
	taste_message = "<font color='lightblue'>холода</font>"
	diet_flags = DIET_PLANT

/datum/reagent/consumable/frostoil/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(prob(1))
		M.emote("shiver")
	if(isslime(M))
		M.adjust_bodytemperature(-10 * TEMPERATURE_DAMAGE_COEFFICIENT - rand(10, 20))
	else
		M.adjust_bodytemperature(-10 * TEMPERATURE_DAMAGE_COEFFICIENT)
	holder.remove_reagent("capsaicin", 5)
	holder.remove_reagent(src.id, FOOD_METABOLISM)

/datum/reagent/consumable/frostoil/reaction_turf(turf/simulated/T, volume)
	. = ..()
	for(var/mob/living/carbon/slime/M in T)
		M.adjustToxLoss(rand(15,30))

/datum/reagent/consumable/sodiumchloride
	name = "Table Salt"
	id = "sodiumchloride"
	cases = list("поваренная соль", "поваренной соли", "поваренной соли", "поваренную соль", "поваренной солью", "поваренной соли")
	gender = FEMALE
	description = "Соль из хлорида натрия. Обычно используется для приправы блюд."
	reagent_state = SOLID
	color = "#ffffff" // rgb: 255,255,255
	overdose = REAGENTS_OVERDOSE
	taste_message = "соли"

/datum/reagent/consumable/blackpepper
	name = "Black Pepper"
	id = "blackpepper"
	cases = list("чёрный перец", "чёрного перца", "чёрному перцу", "чёрный перец", "чёрным перцем", "чёрном перце")
	gender = MALE
	description = "Порошок из молотых горошин перца. *АПЧХИ*"
	reagent_state = SOLID
	// no color (ie, black)
	taste_message = "перца"
	diet_flags = DIET_PLANT

/datum/reagent/consumable/coco
	name = "Coco Powder"
	id = "coco"
	cases = list("какао-порошок", "какао-порошка", "какао-порошку", "какао-порошок", "какао-порошком", "какао-порошке")
	gender = MALE
	description = "Жирная горьковатая паста из какао-бобов."
	reagent_state = SOLID
	nutriment_factor = 2.5
	color = "#302000" // rgb: 48, 32, 0
	taste_message = "какао"
	diet_flags = DIET_PLANT

/datum/reagent/consumable/hot_coco
	name = "Hot Chocolate"
	id = "hot_coco"
	cases = list("горячий шоколад", "горячего шоколада", "горячему шоколаду", "горячий шоколад", "горячим шоколадом", "горячем шоколаде")
	gender = MALE
	description = "Сделан с любовью! И из какао-бобов."
	reagent_state = LIQUID
	nutriment_factor = 0.25
	color = "#403010" // rgb: 64, 48, 16
	taste_message = "шоколада"
	diet_flags = DIET_PLANT

/datum/reagent/consumable/hot_coco/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjust_bodytemperature(5 * TEMPERATURE_DAMAGE_COEFFICIENT, max_temp = BODYTEMP_NORMAL)

/datum/reagent/consumable/psilocybin
	name = "Psilocybin"
	id = "psilocybin"
	cases = list("псилоцибин", "псилоцибина", "псилоцибину", "псилоцибин", "псилоцибином", "псилоцибине")
	gender = MALE
	description = "Сильное психотропное вещество, получаемое из некоторых видов грибов."
	color = "#e700e7" // rgb: 231, 0, 231
	overdose = REAGENTS_OVERDOSE
	custom_metabolism = FOOD_METABOLISM * 0.5

/datum/reagent/consumable/psilocybin/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjustDrugginess(3)
	if(!data["ticks"])
		data["ticks"] = 1
	switch(data["ticks"])
		if(1 to 5)
			M.Stuttering(1)
			M.make_dizzy(5)
			if(prob(10))
				M.emote(pick("twitch","giggle"))
		if(5 to 10)
			M.Stuttering(1)
			M.make_jittery(10)
			M.make_dizzy(10)
			M.adjustDrugginess(3)
			if(prob(20))
				M.emote(pick("twitch","giggle"))
		if(10 to INFINITY)
			M.Stuttering(1)
			M.make_jittery(20)
			M.make_dizzy(20)
			M.adjustDrugginess(4)
			if(prob(30))
				M.emote(pick("twitch","giggle"))
	data["ticks"]++

/datum/reagent/consumable/psilocybin/on_diona_digest(mob/living/M)
	return FALSE

/datum/reagent/consumable/psilocybin/on_skrell_digest(mob/living/M)
	M.adjustDrugginess(3)
	M.nutrition += 10 * REM
	return FALSE

/datum/reagent/consumable/cornoil
	name = "Corn Oil"
	id = "cornoil"
	cases = list("кукурузное масло", "кукурузного масла", "кукурузному маслу", "кукурузное масло", "кукурузным маслом", "кукурузном масле")
	gender = NEUTER
	description = "Масло, получаемое из различных сортов кукурузы."
	reagent_state = LIQUID
	nutriment_factor = 0.5
	color = "#302000" // rgb: 48, 32, 0
	taste_message = "масла"
	diet_flags = DIET_PLANT

/datum/reagent/consumable/cornoil/reaction_turf(turf/simulated/T, volume)
	. = ..()
	if (!istype(T))
		return
	if(volume >= 3)
		T.make_wet_floor(WATER_FLOOR)
	var/hotspot = (locate(/obj/fire) in T)
	if(hotspot)
		var/datum/gas_mixture/lowertemp = T.remove_air(T:air:total_moles)
		lowertemp.temperature = max( min(lowertemp.temperature-2000,lowertemp.temperature / 2) ,0)
		lowertemp.react()
		T.assume_air(lowertemp)
		qdel(hotspot)

/datum/reagent/consumable/enzyme
	name = "Universal Enzyme"
	id = "enzyme"
	cases = list("универсальный фермент", "универсального фермента", "универсальному ферменту", "универсальный фермент", "универсальным ферментом", "универсальном ферменте")
	gender = MALE
	description = "Универсальный фермент, используемый при приготовлении некоторых химикатов и блюд."
	reagent_state = LIQUID
	color = "#365e30" // rgb: 54, 94, 48
	overdose = REAGENTS_OVERDOSE
	taste_message = null

/datum/reagent/consumable/dry_ramen
	name = "Dry Ramen"
	id = "dry_ramen"
	cases = list("сухой рамен", "сухого рамена", "сухому рамену", "сухой рамен", "сухим раменом", "сухом рамене")
	gender = MALE
	description = "Еда космической эры с 25 августа 1958 года. Содержит сушёную лапшу, пару крошечных овощей и химикаты со вкусом курицы, закипающие при контакте с водой."
	reagent_state = SOLID
	nutriment_factor = 0.5
	color = "#302000" // rgb: 48, 32, 0
	taste_message = "сухого рамена, сдобренного, похоже, вашими слезами"

/datum/reagent/consumable/dry_ramen/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	SEND_SIGNAL(M, COMSIG_ADD_MOOD_EVENT, "junk_food", /datum/mood_event/junk_food)

/datum/reagent/consumable/hot_ramen
	name = "Hot Ramen"
	id = "hot_ramen"
	cases = list("горячий рамен", "горячего рамена", "горячему рамену", "горячий рамен", "горячим раменом", "горячем рамене")
	gender = MALE
	description = "Лапша сварена, ароматизаторы искусственные — прямо как в школьные годы."
	reagent_state = LIQUID
	nutriment_factor = 1
	color = "#302000" // rgb: 48, 32, 0
	taste_message = "рамена"

/datum/reagent/consumable/hot_ramen/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	SEND_SIGNAL(M, COMSIG_ADD_MOOD_EVENT, "junk_food", /datum/mood_event/junk_food)
	M.adjust_bodytemperature(10 * TEMPERATURE_DAMAGE_COEFFICIENT, max_temp = BODYTEMP_NORMAL)

/datum/reagent/consumable/hell_ramen
	name = "Spicy Ramen"
	id = "hell_ramen"
	cases = list("острый рамен", "острого рамена", "острому рамену", "острый рамен", "острым раменом", "остром рамене")
	gender = MALE
	description = "Еда космической эры с 25 августа 1958 года. Содержит сушёную лапшу, пару крошечных овощей и острые химикаты, закипающие при контакте с водой."
	reagent_state = LIQUID
	nutriment_factor = 1
	color = "#302000" // rgb: 48, 32, 0
	taste_message = "сухого ОСТРОГО рамена"

/datum/reagent/consumable/hell_ramen/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	SEND_SIGNAL(M, COMSIG_ADD_MOOD_EVENT, "junk_food", /datum/mood_event/junk_food)
	M.adjust_bodytemperature(15 * TEMPERATURE_DAMAGE_COEFFICIENT, max_temp = BODYTEMP_NORMAL + 40)

/datum/reagent/consumable/hot_hell_ramen
	name = "Hot Spicy Ramen"
	id = "hot_hell_ramen"
	cases = list("горячий острый рамен", "горячего острого рамена", "горячему острому рамену", "горячий острый рамен", "горячим острым раменом", "горячем остром рамене")
	gender = MALE
	description = "Лапша сварена, ароматизаторы искусственные — прямо как в школьные годы."
	reagent_state = LIQUID
	nutriment_factor = 1
	color = "#302000" // rgb: 48, 32, 0
	taste_message = "ОСТРОГО рамена"

/datum/reagent/consumable/hot_hell_ramen/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	SEND_SIGNAL(M, COMSIG_ADD_MOOD_EVENT, "junk_food", /datum/mood_event/junk_food)
	M.adjust_bodytemperature(20 * TEMPERATURE_DAMAGE_COEFFICIENT, max_temp = BODYTEMP_NORMAL + 40)

/datum/reagent/consumable/rice
	name = "Rice"
	id = "rice"
	cases = list("рис", "риса", "рису", "рис", "рисом", "рисе")
	gender = MALE
	description = "Насладитесь великолепным вкусом ничего."
	reagent_state = SOLID
	nutriment_factor = 2
	color = "#ffffff" // rgb: 0, 0, 0
	taste_message = "риса"
	diet_flags = DIET_PLANT

/datum/reagent/consumable/cherryjelly
	name = "Cherry Jelly"
	id = "cherryjelly"
	cases = list("вишнёвое желе", "вишнёвого желе", "вишнёвому желе", "вишнёвое желе", "вишнёвым желе", "вишнёвом желе")
	gender = NEUTER
	description = "Бесспорно лучшее. Намазывать только на блюда с идеальной двусторонней симметрией."
	reagent_state = LIQUID
	nutriment_factor = 2
	color = "#801e28" // rgb: 128, 30, 40
	taste_message = "вишнёвого желе"
	diet_flags = DIET_PLANT

/datum/reagent/consumable/egg
	name = "Egg"
	id = "egg"
	cases = list("яйцо", "яйца", "яйцу", "яйцо", "яйцом", "яйце")
	gender = NEUTER
	description = "Текучая и вязкая смесь прозрачной и жёлтой жидкостей."
	reagent_state = LIQUID
	nutriment_factor = 1
	color = "#f0c814"
	taste_message = "яиц"
	diet_flags = DIET_MEAT

/datum/reagent/consumable/cheese
	name = "Cheese"
	id = "cheese"
	cases = list("сыр", "сыра", "сыру", "сыр", "сыром", "сыре")
	gender = MALE
	description = "Немного сыра. Вылейте его, чтобы он затвердел."
	reagent_state = SOLID
	nutriment_factor = 1
	color = "#ffff00"
	taste_message = "сыра"
	diet_flags = DIET_DAIRY
