/datum/reagent/blood
	data = list()
	name = "Blood"
	id = "blood"
	cases = list("кровь", "крови", "крови", "кровь", "кровью", "крови")
	gender = FEMALE
	reagent_state = LIQUID
	color = "#c80000" // rgb: 200, 0, 0
	taste_message = "<span class='warning'>крови</span>"

/datum/reagent/blood/reaction_mob(mob/M, method=TOUCH, volume)
	var/datum/reagent/blood/self = src
	src = null

	if(self.data && self.data["virus2"] && iscarbon(M))//infecting...
		var/list/vlist = self.data["virus2"]
		if(vlist.len)
			for(var/ID in vlist)
				var/datum/disease2/disease/V = vlist[ID]
				if(method == TOUCH)
					infect_virus2(M,V.getcopy())
				else
					infect_virus2(M,V.getcopy(),1) //injected, force infection!

	if(self.data && self.data["antibodies"] && iscarbon(M))//... and curing
		var/mob/living/carbon/C = M
		C.antibodies |= self.data["antibodies"]

/datum/reagent/blood/on_diona_digest(mob/living/M)
	M.adjustCloneLoss(-REM)
	return FALSE // Returning false would mean that generic digestion proc won't be used.

/datum/reagent/blood/reaction_turf(turf/simulated/T, volume)//splash the blood all over the place
	. = ..()
	if(!istype(T))
		return
	var/datum/reagent/blood/self = src
	if(!(volume >= 3))
		return

	var/mob/living/carbon/donor = locate(self.data["donor"])
	if(!istype(donor)) // if donor was deleted and ref changed to random thing
		donor = null

	if(!donor || ishuman(donor))
		var/obj/effect/decal/cleanable/blood/blood_prop = locate() in T //find some blood here
		if(!blood_prop) //first blood!
			blood_prop = new(T)
			if(self.data["blood_DNA"])
				if(self.data["blood_type"])
					blood_prop.blood_DNA[self.data["blood_DNA"]] = self.data["blood_type"]
				else
					blood_prop.blood_DNA[self.data["blood_DNA"]] = BLOOD_O_PLUS

		if(self.data["virus2"])
			blood_prop.virus2 = virus_copylist(self.data["virus2"])

	else if(ismonkey(donor))
		var/obj/effect/decal/cleanable/blood/blood_prop = locate() in T
		if(!blood_prop)
			blood_prop = new(T)
			blood_prop.blood_DNA["Non-Human DNA"] = BLOOD_A_PLUS

	else if(isxeno(donor))
		var/obj/effect/decal/cleanable/blood/xeno/blood_prop = locate() in T
		if(!blood_prop)
			blood_prop = new(T)
			blood_prop.blood_DNA["UNKNOWN DNA STRUCTURE"] = "X*"

/datum/reagent/lube
	name = "Space Lube"
	id = "lube"
	cases = list("космическая смазка", "космической смазки", "космической смазке", "космическую смазку", "космической смазкой", "космической смазке")
	gender = FEMALE
	description = "Смазка — вещество, вводимое между двумя движущимися поверхностями для снижения трения и износа между ними. Гиггити."
	reagent_state = LIQUID
	color = "#009ca8" // rgb: 0, 156, 168
	overdose = REAGENTS_OVERDOSE
	taste_message = "масла"

	needed_aspects = list(ASPECT_WACKY = 1)

/datum/reagent/lube/reaction_turf(turf/simulated/T, volume)
	. = ..()
	if(!istype(T))
		return
	if(volume >= 1)
		T.make_wet_floor(LUBE_FLOOR)

/datum/reagent/plasticide
	name = "Plasticide"
	id = "plasticide"
	cases = list("пластицид", "пластицида", "пластициду", "пластицид", "пластицидом", "пластициде")
	gender = MALE
	description = "Жидкий пластик, не употреблять в пищу."
	reagent_state = LIQUID
	color = "#cf3600" // rgb: 207, 54, 0
	custom_metabolism = 0.01
	taste_message = "пластика"

/datum/reagent/plasticide/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	// Toxins are really weak, but without being treated, last very long.
	M.adjustToxLoss(0.2)

/datum/reagent/glycerol
	name = "Glycerol"
	id = "glycerol"
	cases = list("глицерин", "глицерина", "глицерину", "глицерин", "глицерином", "глицерине")
	gender = MALE
	description = "Глицерин — простейший трёхатомный спирт. Обладает сладким вкусом и низкой токсичностью."
	reagent_state = LIQUID
	color = "#808080" // rgb: 128, 128, 128
	taste_message = "сладости"
	custom_metabolism = 0.01

/datum/reagent/nitroglycerin
	name = "Nitroglycerin"
	id = "nitroglycerin"
	cases = list("нитроглицерин", "нитроглицерина", "нитроглицерину", "нитроглицерин", "нитроглицерином", "нитроглицерине")
	gender = MALE
	description = "Нитроглицерин — тяжёлая бесцветная маслянистая взрывоопасная жидкость, получаемая путём нитрования глицерина."
	reagent_state = LIQUID
	color = "#808080" // rgb: 128, 128, 128
	taste_message = "масла" // Wait. Is it really oil though? Or does it here mean oil, as in "?????"?
	custom_metabolism = 0.01

/datum/reagent/thermite
	name = "Thermite"
	id = "thermite"
	cases = list("термит", "термита", "термиту", "термит", "термитом", "термите")
	gender = MALE
	description = "Термит запускает алюмотермическую реакцию, известную как термитная реакция. Может использоваться для прожигания стен."
	reagent_state = SOLID
	color = "#673910" // rgb: 103, 57, 16

/datum/reagent/thermite/reaction_turf(turf/T, volume)
	. = ..()
	if(volume >= 15)
		if(iswallturf(T))
			var/turf/simulated/wall/W = T
			W.thermite = 1
			W.add_overlay(image('icons/effects/effects.dmi',icon_state = "#673910"))

/datum/reagent/thermite/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjustFireLoss(1)

/datum/reagent/virus_food
	name = "Virus Food"
	id = "virusfood"
	cases = list("питательная среда", "питательной среды", "питательной среде", "питательную среду", "питательной средой", "питательной среде")
	gender = FEMALE
	description = "Смесь воды, молока и кислорода. Вирусы могут использовать эту смесь для размножения."
	reagent_state = LIQUID
	nutriment_factor = 2 * REAGENTS_METABOLISM
	color = "#899613" // rgb: 137, 150, 19

/datum/reagent/virus_food/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.nutrition += nutriment_factor * REM

/datum/reagent/virus_vood/on_skrell_digest(mob/living/M)
	M.adjustToxLoss(2 * REM)
	return FALSE

/datum/reagent/fuel
	name = "Welding fuel"
	id = "fuel"
	cases = list("сварочное топливо", "сварочного топлива", "сварочному топливу", "сварочное топливо", "сварочным топливом", "сварочном топливе")
	gender = NEUTER
	description = "Необходимо для сварочных аппаратов. Огнеопасно."
	reagent_state = LIQUID
	color = "#660000" // rgb: 102, 0, 0
	overdose = REAGENTS_OVERDOSE
	taste_message = "моторного масла"

/datum/reagent/fuel/reaction_obj(obj/O, volume)
	var/turf/the_turf = get_turf(O)
	if(!the_turf)
		return //No sense trying to start a fire if you don't have a turf to set on fire. --NEO
	new /obj/effect/decal/cleanable/liquid_fuel(the_turf, volume)

/datum/reagent/fuel/reaction_turf(turf/T, volume)
	. = ..()
	new /obj/effect/decal/cleanable/liquid_fuel(T, volume)

/datum/reagent/fuel/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjustToxLoss(1)

/datum/reagent/fuel/reaction_mob(mob/living/M, method=TOUCH, volume)//Splashing people with welding fuel to make them easy to ignite!
	if(!isliving(M))
		return
	if(method == TOUCH)
		M.adjust_fire_stacks(volume / 10)

/datum/reagent/space_cleaner
	name = "Space cleaner"
	id = "cleaner"
	cases = list("космический очиститель", "космического очистителя", "космическому очистителю", "космический очиститель", "космическим очистителем", "космическом очистителе")
	gender = MALE
	description = "Средство для очистки поверхностей. Теперь на 50% больше гипохлорита натрия!"
	reagent_state = LIQUID
	color = "#a5f0ee" // rgb: 165, 240, 238
	overdose = REAGENTS_OVERDOSE
	taste_message = "средства для мытья полов"

/datum/reagent/space_cleaner/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjustToxLoss(0.2)

	if(prob(10))
		M.emote("hiccup")
		var/image/I = image('icons/effects/effects.dmi', M, "bubbles", MOB_LAYER + 1)
		I.appearance_flags = APPEARANCE_UI_IGNORE_ALPHA
		I.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
		flick_overlay_view(I, M, 30)

/datum/reagent/space_cleaner/reaction_obj(obj/O, volume)
	if(istype(O,/obj/effect/decal/cleanable))
		qdel(O)
	else
		if(O)
			O.clean_blood()

/datum/reagent/space_cleaner/reaction_turf(turf/T, volume)
	. = ..()
	if(volume >= 1)
		if(istype(T, /turf/simulated))
			var/turf/simulated/S = T
			S.dirt = 0
		T.clean_blood()
		for(var/obj/effect/decal/cleanable/C in T.contents)
			reaction_obj(C, volume)
			qdel(C)

		for(var/mob/living/carbon/slime/M in T)
			M.adjustToxLoss(rand(5,10))

/datum/reagent/space_cleaner/reaction_mob(mob/M, method=TOUCH, volume)
	if(iscarbon(M))
		var/mob/living/carbon/C = M
		if(ishuman(M))
			var/mob/living/carbon/human/H = M
			if(H.lip_style)
				H.lip_style = null
				H.update_body(BP_HEAD, update_preferences = TRUE) // should update only lips in the future
		if(C.r_hand)
			C.r_hand.clean_blood()
		if(C.l_hand)
			C.l_hand.clean_blood()
		if(C.wear_mask)
			C.wear_mask.clean_blood()
		if(ishuman(M))
			var/mob/living/carbon/human/H = C
			if(H.head)
				H.head.clean_blood()
			if(H.wear_suit)
				H.wear_suit.clean_blood()
			else if(H.w_uniform)
				H.w_uniform.clean_blood()
			if(H.shoes)
				H.shoes.clean_blood()
			var/obj/item/organ/external/l_foot = H.bodyparts_by_name[BP_L_LEG]
			var/obj/item/organ/external/r_foot = H.bodyparts_by_name[BP_R_LEG]
			var/no_legs = FALSE
			if(!l_foot && !r_foot)
				no_legs = TRUE
			if(!no_legs)
				if(H.shoes)
					H.shoes.clean_blood()
				else
					H.feet_blood_DNA = null
					H.feet_dirt_color = null
					H.update_inv_slot(SLOT_SHOES)
		M.clean_blood()

/datum/reagent/fluorosurfactant//foam precursor
	name = "Fluorosurfactant"
	id = "fluorosurfactant"
	cases = list("фторсурфактант", "фторсурфактанта", "фторсурфактанту", "фторсурфактант", "фторсурфактантом", "фторсурфактанте")
	gender = MALE
	description = "Перфторированная сульфокислота, образующая пену при смешивании с водой."
	reagent_state = LIQUID
	color = "#9e6b38" // rgb: 158, 107, 56
	taste_message = null

/datum/reagent/foaming_agent // Metal foaming agent. This is lithium hydride. Add other recipes (e.g. LiH + H2O -> LiOH + H2) eventually.
	name = "Foaming agent"
	id = "foaming_agent"
	cases = list("пенообразователь", "пенообразователя", "пенообразователю", "пенообразователь", "пенообразователем", "пенообразователе")
	gender = MALE
	description = "Реагент, образующий металлическую пену при смешивании с лёгким металлом и сильной кислотой."
	reagent_state = SOLID
	color = "#664b63" // rgb: 102, 75, 99
	taste_message = null

/datum/reagent/ammonia
	name = "Ammonia"
	id = "ammonia"
	cases = list("аммиак", "аммиака", "аммиаку", "аммиак", "аммиаком", "аммиаке")
	gender = MALE
	description = "Едкое вещество, обычно используемое в удобрениях или бытовых чистящих средствах."
	reagent_state = GAS
	color = "#404030" // rgb: 64, 64, 48
	taste_message = "средства для мытья полов"

/datum/reagent/ammonia/reaction_obj(obj/O, volume)
	if(istype(O, /obj/machinery/camera))
		var/obj/machinery/camera/C = O
		C.color = null
		C.remove_paint_state()

/datum/reagent/ultraglue
	name = "Ultra Glue"
	id = "glue"
	cases = list("ультраклей", "ультраклея", "ультраклею", "ультраклей", "ультраклеем", "ультраклее")
	gender = MALE
	description = "Чрезвычайно сильное связующее вещество."
	color = "#ffffcc" // rgb: 255, 255, 204
	taste_message = null

/datum/reagent/diethylamine
	name = "Diethylamine"
	id = "diethylamine"
	cases = list("диэтиламин", "диэтиламина", "диэтиламину", "диэтиламин", "диэтиламином", "диэтиламине")
	gender = MALE
	description = "Вторичный амин, умеренно едкий."
	reagent_state = LIQUID
	color = "#604030" // rgb: 96, 64, 48

/datum/reagent/diethylamine/on_diona_digest(mob/living/M)
	M.nutrition += 2 * REM
	return FALSE

/datum/reagent/diethylamine/reaction_mob(mob/M, method = TOUCH, volume)
	if(volume >= 1 && ishuman(M))
		var/mob/living/carbon/human/H = M
		if(!H.species.flags[HAS_HAIR])
			return
		var/list/species_hair = list()
		if(!(H.head && ((H.head.render_flags & HIDE_ALL_HAIR) || (H.head.flags & HIDEEARS))))
			for(var/i in hair_styles_list)
				var/datum/sprite_accessory/hair/tmp_hair = hair_styles_list[i]
				if(i == "Bald")
					continue
				if(H.species.name in tmp_hair.species_allowed)
					species_hair += i
			if(species_hair.len)
				H.h_style = pick(species_hair)
		var/list/species_facial_hair = list()
		if(!((H.wear_mask && (H.wear_mask.flags & MASKCOVERSMOUTH)) || (H.head && (H.head.flags & MASKCOVERSMOUTH))))
			for(var/i in facial_hair_styles_list) // In case of a not so far future.
				var/datum/sprite_accessory/hair/tmp_hair = facial_hair_styles_list[i]
				if(i == "Shaved")
					continue
				if(H.species.name in tmp_hair.species_allowed)
					species_facial_hair += i
			if(species_facial_hair.len)
				H.f_style = pick(species_facial_hair)
		H.update_body(BP_HEAD, update_preferences = TRUE)

/////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////// Chemlights ///////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////

/datum/reagent/luminophore_temp //Temporary holder of vars used in mixing colors
	name = "Luminophore"
	id = "luminophore"
	cases = list("люминофор", "люминофора", "люминофору", "люминофор", "люминофором", "люминофоре")
	gender = MALE
	description = "Хм, какой-то напиток."
	reagent_state = LIQUID
	nutriment_factor = 0.2
	color = "#ffffff"
	custom_metabolism = 0.2
	taste_message = "горечи"

/datum/reagent/luminophore
	name = "Luminophore"
	id = "luminophore"
	cases = list("люминофор", "люминофора", "люминофору", "люминофор", "люминофором", "люминофоре")
	gender = MALE
	description = "Хм, какой-то напиток."
	reagent_state = LIQUID
	color = "#ffffff"
	custom_metabolism = 0.2
	taste_message = "горечи"

/datum/reagent/luminophore/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(ishuman(M))
		var/mob/living/carbon/human/H = M
		H.invoke_vomit_async()
	irradiate_one_mob(M, 1)

/////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////// Nanobots /////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/datum/reagent/nanites2
	name = "Friendly Nanites"
	id = "nanites2"
	cases = list("дружелюбные наниты", "дружелюбных нанитов", "дружелюбным нанитам", "дружелюбных нанитов", "дружелюбными нанитами", "дружелюбных нанитах")
	gender = PLURAL
	description = "Дружелюбные микроскопические строительные роботы."
	reagent_state = LIQUID
	color = "#535e66" //rgb: 83, 94, 102
	taste_message = "наномашин, сынок"

/datum/reagent/nanobots
	name = "Nanobots"
	id = "nanobots"
	cases = list("наноботы", "наноботов", "наноботам", "наноботов", "наноботами", "наноботах")
	gender = PLURAL
	description = "Микроскопические роботы, предназначенные для использования в организме человека. Для пользы их необходимо загрузить дополнительными химикатами."
	reagent_state = LIQUID
	color = "#3e3959" //rgb: 62, 57, 89
	taste_message = "наномашин, сынок"

//Great healing powers. Metabolizes extremely slowly, but gets used up when it heals damage.
//Dangerous in amounts over 5 units, healing that occurs while over 5 units adds to a counter. That counter affects gib chance. Guaranteed gib over 20 units.
/datum/reagent/mednanobots
	name = "Medical Nanobots"
	id = "mednanobots"
	cases = list("медицинские наноботы", "медицинских наноботов", "медицинским наноботам", "медицинских наноботов", "медицинскими наноботами", "медицинских наноботах")
	gender = PLURAL
	description = "Микроскопические роботы, предназначенные для использования в организме человека. Настроены на быстрое исцеление при попадании в тело."
	reagent_state = LIQUID
	color = "#593948" //rgb: 89, 57, 72
	custom_metabolism = 0.005
	var/spawning_horror = 0
	var/percent_machine = 0
	taste_message = "наномашин, сынок"

	data = list()

/datum/reagent/mednanobots/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(!data["ticks"])
		data["ticks"] = 1
	if(ishuman(M))
		var/mob/living/carbon/human/H = M
		switch(volume)
			if(0 to 5)
				var/obj/item/organ/external/BP = H.bodyparts_by_name[BP_CHEST] // it was H.get_bodypart(????) with nothing as arg, so its always a chest?
				for(var/datum/wound/W in BP.wounds)
					BP.wounds -= W
					H.visible_message("<span class='warning'>[H]'s wounds close up in the blink of an eye!</span>")
				if(H.getOxyLoss() > 0 && prob(90))
					if(holder && holder.has_reagent(id, 0.1))
						H.adjustOxyLoss(-4)
						holder.remove_reagent(id, 0.1)  //The number/40 means that every time it heals, it uses up number/40ths of a unit, meaning each unit heals 40 damage

				if(H.getBruteLoss() > 0 && prob(90))
					if(holder && holder.has_reagent(id, 0.125))
						H.heal_bodypart_damage(5, 0)
						holder.remove_reagent(id, 0.125)

				if(H.getFireLoss() > 0 && prob(90))
					if(holder && holder.has_reagent(id, 0.125))
						H.heal_bodypart_damage(0, 5)
						holder.remove_reagent(id, 0.125)

				if(H.getToxLoss() > 0 && prob(50))
					if(holder && holder.has_reagent(id, 0.05))
						H.adjustToxLoss(-2)
						holder.remove_reagent(id, 0.05)

				if(H.getCloneLoss() > 0 && prob(60))
					if(holder && holder.has_reagent(id, 0.05))
						H.adjustCloneLoss(-2)
						holder.remove_reagent(id, 0.05)

				if(percent_machine > 5)
					if(holder && holder.has_reagent(id))
						percent_machine -= 1
						if(prob(20))
							to_chat(M, pick("You feel more like yourself again."))
				if(H.dizziness != 0)
					H.dizziness = max(0, H.dizziness - 15)
				if(H.confused != 0)
					H.AdjustConfused(-5)
				if(holder && holder.has_reagent(id))
					for(var/ID in H.virus2)
						var/datum/disease2/disease/D = H.virus2[ID]
						D.spreadtype = DISEASE_SPREAD_REMISSIVE
						D.stage--
						if(D.stage < 1 && prob(data["ticks"] / 4))
							D.cure(H)
				data["ticks"]++
			if(5 to 20)		//Danger zone healing. Adds to a human mob's "percent machine" var, which is directly translated into the chance that it will turn horror each tick that the reagent is above 5u.
				var/obj/item/organ/external/BP = H.bodyparts_by_name[BP_CHEST]
				for(var/datum/wound/W in BP.wounds)
					BP.wounds -= W
					H.visible_message("<span class='warning'>[H]'s wounds close up in the blink of an eye!</span>")
				if(H.getOxyLoss() > 0 && prob(90))
					if(holder && holder.has_reagent(id, 0.1))
						H.adjustOxyLoss(-4)
						holder.remove_reagent(id, 0.1)  //The number/40 means that every time it heals, it uses up number/40ths of a unit, meaning each unit heals 40 damage
						percent_machine += 0.5
						if(prob(20))
							to_chat(M, pick("<span class='warning'>Something shifts inside you...</span>", "<span class='warning'>You feel different, somehow...</span>"))

				if(H.getBruteLoss() > 0 && prob(90))
					if(holder && holder.has_reagent(id, 0.125))
						H.heal_bodypart_damage(5, 0)
						holder.remove_reagent(id, 0.125)
						percent_machine += 0.5
						if(prob(20))
							to_chat(M, pick("<span class='warning'> Something shifts inside you...</span>", "<span class='warning'>You feel different, somehow...</span>"))

				if(H.getFireLoss() > 0 && prob(90))
					if(holder && holder.has_reagent(id, 0.125))
						H.heal_bodypart_damage(0, 5)
						holder.remove_reagent(id, 0.125)
						percent_machine += 0.5
						if(prob(20))
							to_chat(M, pick("<span class='warning'>Something shifts inside you...</span>", "<span class='warning'>You feel different, somehow...</span>"))

				if(H.getToxLoss() > 0 && prob(50))
					if(holder && holder.has_reagent(id, 0.05))
						H.adjustToxLoss(-2)
						holder.remove_reagent(id, 0.05)
						percent_machine += 0.5
						if(prob(20))
							to_chat(M, pick("<span class='warning'>Something shifts inside you...</span>", "<span class='warning'>You feel different, somehow...</span>"))

				if(H.getCloneLoss() > 0 && prob(60))
					if(holder && holder.has_reagent(id, 0.05))
						H.adjustCloneLoss(-2)
						holder.remove_reagent(id, 0.05)
						percent_machine += 0.5
						if(prob(20))
							to_chat(M, pick("<span class='warning'>Something shifts inside you...</span>", "<span class='warning'>You feel different, somehow...</span>"))

				if(H.dizziness != 0)
					H.dizziness = max(0, H.dizziness - 15)
				if(H.confused != 0)
					H.AdjustConfused(-5)
				if(holder && holder.has_reagent(id))
					for(var/ID in H.virus2)
						var/datum/disease2/disease/D = H.virus2[ID]
						D.spreadtype = DISEASE_SPREAD_REMISSIVE
						D.stage--
						if(D.stage < 1 && prob(data["ticks"] / 4))
							D.cure(H)
				if(holder && prob(percent_machine))
					holder.add_reagent(id, 20)
					to_chat(M, pick("<b><span class='warning'>Your body lurches!</b></span>"))
				data["ticks"] += 2
			if(20 to INFINITY)
				spawning_horror = 1
				to_chat(M, pick("<b><span class='warning'>Something doesn't feel right...</span></b>", "<b><span class='warning'>Something is growing inside you!</span></b>", "<b><span class='warning'>You feel your insides rearrange!</span></b>"))
				spawn(60)
					if(spawning_horror)
						to_chat(M, pick( "<b><span class='warning'>Something bursts out from inside you!</span></b>"))
						message_admins("[key_name(H)] has gibbed and spawned a new cyber horror due to nanobots. (<A href='byond://?_src_=holder;adminmoreinfo=\ref[H]'>?</A>) [ADMIN_JMP(H)]")
						log_game("[key_name(H)] has gibbed and spawned a new cyber horror due to nanobots")
						new /mob/living/simple_animal/hostile/cyber_horror(H.loc)
						spawning_horror = 0
						H.gib()
	else
		holder.del_reagent(id)

/datum/reagent/mednanobots/on_diona_digest(mob/living/M)
	return FALSE

/datum/reagent/paint
	name = "Paint"
	id = "paint_"
	cases = list("краска", "краски", "краске", "краску", "краской", "краске")
	gender = FEMALE
	reagent_state = LIQUID
	data = list("r_color"=128,"g_color"=128,"b_color"=128)
	description = "Эта краска ложится только на напольную плитку."
	color = "#808080"
	color_weight = 20
	taste_message = "насыщенного жидкого красителя"

/datum/reagent/paint/red
	name = "Red Paint"
	id = "paint_red"
	cases = list("красная краска", "красной краски", "красной краске", "красную краску", "красной краской", "красной краске")
	gender = FEMALE
	color = "#fe191a"
	data = list("r_color"=254,"g_color"=25,"b_color"=26)

/datum/reagent/paint/green
	name = "Green Paint"
	color = "#18a31a"
	id = "paint_green"
	cases = list("зелёная краска", "зелёной краски", "зелёной краске", "зелёную краску", "зелёной краской", "зелёной краске")
	gender = FEMALE
	data = list("r_color"=24,"g_color"=163,"b_color"=26)

/datum/reagent/paint/blue
	name = "Blue Paint"
	color = "#247cff"
	id = "paint_blue"
	cases = list("синяя краска", "синей краски", "синей краске", "синюю краску", "синей краской", "синей краске")
	gender = FEMALE
	data = list("r_color"=36,"g_color"=124,"b_color"=255)

/datum/reagent/paint/yellow
	name = "Yellow Paint"
	color = "#fdfe7d"
	id = "paint_yellow"
	cases = list("жёлтая краска", "жёлтой краски", "жёлтой краске", "жёлтую краску", "жёлтой краской", "жёлтой краске")
	gender = FEMALE
	data = list("r_color"=253,"g_color"=254,"b_color"=125)

/datum/reagent/paint/violet
	name = "Violet Paint"
	color = "#cc0099"
	id = "paint_violet"
	cases = list("фиолетовая краска", "фиолетовой краски", "фиолетовой краске", "фиолетовую краску", "фиолетовой краской", "фиолетовой краске")
	gender = FEMALE
	data = list("r_color"=253,"g_color"=254,"b_color"=125)

/datum/reagent/paint/black
	name = "Black Paint"
	color = "#333333"
	id = "paint_black"
	cases = list("чёрная краска", "чёрной краски", "чёрной краске", "чёрную краску", "чёрной краской", "чёрной краске")
	gender = FEMALE
	data = list("r_color"=51,"g_color"=51,"b_color"=51)

/datum/reagent/paint/white
	name = "White Paint"
	color = "#f0f8ff"
	id = "paint_white"
	cases = list("белая краска", "белой краски", "белой краске", "белую краску", "белой краской", "белой краске")
	gender = FEMALE
	data = list("r_color"=240,"g_color"=248,"b_color"=255)

/datum/reagent/paint/custom
	name = "Custom Paint"
	id = "paint_custom"
	cases = list("смешанная краска", "смешанной краски", "смешанной краске", "смешанную краску", "смешанной краской", "смешанной краске")
	gender = FEMALE

/datum/reagent/paint/reaction_turf(turf/T, volume)
	. = ..()
	if(!istype(T) || isspaceturf(T))
		return
	if(color_weight < 15 || volume < 5)
		return
	var/ind = "[initial(T.icon)]|[color]"
	if(!cached_icons[ind])
		var/icon/overlay = new/icon(T.icon)
		overlay.Blend(color, ICON_MULTIPLY)
		overlay.SetIntensity(color_weight * 0.1)
		T.icon = overlay
		cached_icons[ind] = T.icon
	else
		T.icon = cached_icons[ind]

/datum/reagent/paint/reaction_mob(mob/M, method=TOUCH, volume)
	if(ishuman(M))
		var/mob/living/carbon/human/H = M
		var/r_tweak = ((data["r_color"] * volume * (color_weight / 10)) / 10) // volume of 10 basically just replaces the color alltogether, a potent hair dye this is.
		var/g_tweak = ((data["g_color"] * volume * (color_weight / 10)) / 10)
		var/b_tweak = ((data["b_color"] * volume * (color_weight / 10)) / 10)
		var/volume_coefficient = max((10-volume)/10, 0)
		var/hair_changes_occured = FALSE
		var/body_changes_occured = FALSE
		if(H.client && volume >= 5 && !H.glasses)
			H.blurEyes(volume)
			H.eye_blind = max(H.eye_blind, 1)
		if(volume >= 10 && H.species.flags[HAS_SKIN_COLOR])
			if(!H.wear_suit && !H.w_uniform && !H.shoes && !H.head && !H.wear_mask) // You either paint the full body, or beard/hair
				H.r_skin = clamp(round(H.r_skin * max((100 - volume)/100, 0) + r_tweak * 0.1), 0, 255) // Full body painting is costly! Hence, *0.1
				H.g_skin = clamp(round(H.g_skin * max((100 - volume)/100, 0) + g_tweak * 0.1), 0, 255)
				H.b_skin = clamp(round(H.b_skin * max((100 - volume)/100, 0) + b_tweak * 0.1), 0, 255)
				H.dyed_r_hair = clamp(round(H.dyed_r_hair * max((100 - volume)/100, 0) + r_tweak * 0.1), 0, 255) // If you're painting full body, all the painting is costly.
				H.dyed_g_hair = clamp(round(H.dyed_g_hair * max((100 - volume)/100, 0) + g_tweak * 0.1), 0, 255)
				H.dyed_b_hair = clamp(round(H.dyed_b_hair * max((100 - volume)/100, 0) + b_tweak * 0.1), 0, 255)
				H.hair_painted = TRUE
				H.dyed_r_facial = clamp(round(H.dyed_r_facial * max((100 - volume)/100, 0) + r_tweak * 0.1), 0, 255)
				H.dyed_g_facial = clamp(round(H.dyed_g_facial * max((100 - volume)/100, 0) + g_tweak * 0.1), 0, 255)
				H.dyed_b_facial = clamp(round(H.dyed_b_facial * max((100 - volume)/100, 0) + b_tweak * 0.1), 0, 255)
				H.facial_painted = TRUE
				hair_changes_occured = TRUE
				body_changes_occured = TRUE
		else if(H.species && (H.species.name in list(HUMAN, UNATHI, TAJARAN)))
			if(!(H.head && ((H.head.render_flags & HIDE_ALL_HAIR) || (H.head.flags & HIDEEARS))) && H.h_style != "Bald")
				if(!H.hair_painted)
					H.dyed_r_hair = clamp(round(H.r_hair * volume_coefficient + r_tweak), 0, 255)
					H.dyed_g_hair = clamp(round(H.g_hair * volume_coefficient + g_tweak), 0, 255)
					H.dyed_b_hair = clamp(round(H.b_hair * volume_coefficient + b_tweak), 0, 255)
					H.hair_painted = TRUE
				else
					H.dyed_r_hair = clamp(round(H.dyed_r_hair * volume_coefficient + r_tweak), 0, 255)
					H.dyed_g_hair = clamp(round(H.dyed_g_hair * volume_coefficient + g_tweak), 0, 255)
					H.dyed_b_hair = clamp(round(H.dyed_b_hair * volume_coefficient + b_tweak), 0, 255)
				hair_changes_occured = TRUE
			if(!((H.wear_mask && (H.wear_mask.flags & HEADCOVERSMOUTH)) || (H.head && (H.head.flags & HEADCOVERSMOUTH))) && H.f_style != "Shaved")
				if(!H.facial_painted)
					H.dyed_r_facial = clamp(round(H.r_facial * volume_coefficient + r_tweak), 0, 255)
					H.dyed_g_facial = clamp(round(H.g_facial * volume_coefficient + g_tweak), 0, 255)
					H.dyed_b_facial = clamp(round(H.b_facial * volume_coefficient + b_tweak), 0, 255)
					H.facial_painted = TRUE
				else
					H.dyed_r_facial = clamp(round(H.dyed_r_facial * volume_coefficient + r_tweak), 0, 255)
					H.dyed_g_facial = clamp(round(H.dyed_g_facial * volume_coefficient + g_tweak), 0, 255)
					H.dyed_b_facial = clamp(round(H.dyed_b_facial * volume_coefficient + b_tweak), 0, 255)
				hair_changes_occured = TRUE
		if(!H.head && !H.wear_mask && H.h_style == "Bald" && H.f_style == "Shaved" && volume >= 5)
			H.lip_style = "spray_face"
			H.lip_color = color
			hair_changes_occured = TRUE
			body_changes_occured = TRUE
		if(body_changes_occured)
			H.update_body(update_preferences = TRUE)
		else if (hair_changes_occured)
			H.update_body(BP_HEAD, update_preferences = TRUE)

/datum/reagent/paint/reaction_obj(obj/O, volume)
	if(istype(O, /obj/machinery/camera))
		var/obj/machinery/camera/C = O
		C.color = color
	if(istype(O, /obj/item/canvas))
		var/obj/item/canvas/C = O
		C.canvas_color = color
		C.reset_grid()

/datum/reagent/paint_remover
	name = "Paint Remover"
	id = "paint_remover"
	cases = list("растворитель краски", "растворителя краски", "растворителю краски", "растворитель краски", "растворителем краски", "растворителе краски")
	gender = MALE
	description = "Растворитель краски используется для удаления краски с напольной плитки."
	reagent_state = 2
	color = "#808080"

/datum/reagent/paint_remover/reaction_mob(mob/M, method=TOUCH, volume)
	if(method == TOUCH)
		if(ishuman(M))
			var/mob/living/carbon/human/H = M
			var/changes_occured = FALSE
			if(H.hair_painted && !(H.head && ((H.head.render_flags & HIDE_ALL_HAIR) || (H.head.flags & HIDEEARS))) && H.h_style != "Bald")
				H.dyed_r_hair = H.r_hair
				H.dyed_g_hair = H.g_hair
				H.dyed_b_hair = H.b_hair
				H.hair_painted = FALSE
				changes_occured = TRUE
			if(H.facial_painted && !((H.wear_mask && (H.wear_mask.flags & HEADCOVERSMOUTH)) || (H.head && (H.head.flags & HEADCOVERSMOUTH))) && H.f_style != "Shaved")
				H.dyed_r_facial = H.r_facial
				H.dyed_g_facial = H.g_facial
				H.dyed_b_facial = H.b_facial
				H.facial_painted = FALSE
				changes_occured = TRUE
			if(changes_occured)
				H.update_body(BP_HEAD, update_preferences = TRUE)

/datum/reagent/paint_remover/reaction_turf(turf/T, volume)
	. = ..()
	if(istype(T) && T.icon != initial(T.icon))
		T.icon = initial(T.icon)

/datum/reagent/paint_remover/reaction_obj(obj/O, volume)
	if(istype(O, /obj/machinery/camera))
		var/obj/machinery/camera/C = O
		C.remove_paint_state()
		C.color = null

////////////////////////////////////
///// All the barber's bullshit/////
////////////////////////////////////
/datum/reagent/paint/hair_dye
	name = "Hair Dye"
	id = "whitehairdye"
	cases = list("краска для волос", "краски для волос", "краске для волос", "краску для волос", "краской для волос", "краске для волос")
	gender = FEMALE
	description = "Состав для окрашивания волос. Любых волос."
	data = list("r_color"=255,"g_color"=255,"b_color"=255)
	reagent_state = LIQUID
	color = "#ffffff" // to see rgb just look into data!
	color_weight = 10
	taste_message = "жидкого красителя"

/*
TODO: Convert everything to custom hair dye. ~ Luduk.
*/

/datum/reagent/paint/hair_dye/red
	name = "Red Hair Dye"
	id = "redhairdye"
	cases = list("красная краска для волос", "красной краски для волос", "красной краске для волос", "красную краску для волос", "красной краской для волос", "красной краске для волос")
	gender = FEMALE
	data = list("r_color"=255,"g_color"=0,"b_color"=0)
	color = "#ff0000"

/datum/reagent/paint/hair_dye/green
	name = "Green Hair Dye"
	id = "greenhairdye"
	cases = list("зелёная краска для волос", "зелёной краски для волос", "зелёной краске для волос", "зелёную краску для волос", "зелёной краской для волос", "зелёной краске для волос")
	gender = FEMALE
	data = list("r_color"=0,"g_color"=255,"b_color"=0)
	color = "#00ff00"

/datum/reagent/paint/hair_dye/blue
	name = "Blue Hair Dye"
	id = "bluehairdye"
	cases = list("синяя краска для волос", "синей краски для волос", "синей краске для волос", "синюю краску для волос", "синей краской для волос", "синей краске для волос")
	gender = FEMALE
	data = list("r_color"=0,"g_color"=0,"b_color"=255)
	color = "#0000ff"

/datum/reagent/paint/hair_dye/black
	name = "Black Hair Dye"
	id = "blackhairdye"
	cases = list("чёрная краска для волос", "чёрной краски для волос", "чёрной краске для волос", "чёрную краску для волос", "чёрной краской для волос", "чёрной краске для волос")
	gender = FEMALE
	data = list("r_color"=0,"g_color"=0,"b_color"=0)
	color = "#000000"

/datum/reagent/paint/hair_dye/brown
	name = "Brown Hair Dye"
	id = "brownhairdye"
	cases = list("коричневая краска для волос", "коричневой краски для волос", "коричневой краске для волос", "коричневую краску для волос", "коричневой краской для волос", "коричневой краске для волос")
	gender = FEMALE
	data = list("r_color"=50,"g_color"=0,"b_color"=0)
	color = "#500000"

/datum/reagent/paint/hair_dye/blond
	name = "Blond Hair Dye"
	id = "blondhairdye"
	cases = list("светлая краска для волос", "светлой краски для волос", "светлой краске для волос", "светлую краску для волос", "светлой краской для волос", "светлой краске для волос")
	gender = FEMALE
	data = list("r_color"=255,"g_color"=225,"b_color"=135)
	color = "#ffe187"

/datum/reagent/paint/hair_dye/custom
	name = "Custom Hair Dye"
	id = "customhairdye"
	cases = list("смешанная краска для волос", "смешанной краски для волос", "смешанной краске для волос", "смешанную краску для волос", "смешанной краской для волос", "смешанной краске для волос")
	gender = FEMALE

/datum/reagent/hair_growth_accelerator
	name = "Hair Growth Accelerator"
	id = "hair_growth_accelerator"
	cases = list("ускоритель роста волос", "ускорителя роста волос", "ускорителю роста волос", "ускоритель роста волос", "ускорителем роста волос", "ускорителе роста волос")
	gender = MALE
	data = list("bald_hair_styles_list"=list("Bald", "Balding Hair", "Skinhead", "Unathi Horns", "Tajaran Ears"),"shaved_facial_hair_styles_list"=list("Shaved"),"allowed_races"=list(HUMAN, UNATHI, TAJARAN))
	description = "Средство для лысых. Восстанавливает волосы. Наносить на голову или пах."
	reagent_state = LIQUID
	color = "#efc769" // rgb: 239, 199, 105
	taste_message = "растущих внутри волос"

/datum/reagent/hair_growth_accelerator/reaction_mob(mob/M, method = TOUCH, volume)
	if(volume >= 1 && ishuman(M))
		var/mob/living/carbon/human/H = M
		if(H.species.name in data["allowed_races"])
			if(!(H.head && ((H.head.render_flags & HIDE_ALL_HAIR) || (H.head.flags & HIDEEARS))))
				var/list/species_hair = list()
				if(H.species)
					for(var/i in hair_styles_list)
						var/datum/sprite_accessory/hair/tmp_hair = hair_styles_list[i]
						if(i in data["bald_hair_styles_list"])
							continue
						if(H.species.name in tmp_hair.species_allowed)
							species_hair += i
				else
					species_hair = hair_styles_list

				if(species_hair.len)
					H.h_style = pick(species_hair)

			if(!((H.wear_mask && (H.wear_mask.flags & MASKCOVERSMOUTH)) || (H.head && (H.head.flags & MASKCOVERSMOUTH))))
				var/list/species_facial_hair = list()
				if(H.species)
					for(var/i in facial_hair_styles_list)
						var/datum/sprite_accessory/hair/tmp_hair = facial_hair_styles_list[i]
						if(i in data["shaved_facial_hair_styles_list"])
							continue
						if(H.species.name in tmp_hair.species_allowed)
							species_facial_hair += i
				else
					species_facial_hair = facial_hair_styles_list

				if(species_facial_hair.len)
					H.f_style = pick(species_facial_hair)
			H.update_body(BP_HEAD, update_preferences = TRUE)

/datum/reagent/ectoplasm
	name = "Ectoplasm"
	id = "ectoplasm"
	cases = list("эктоплазма", "эктоплазмы", "эктоплазме", "эктоплазму", "эктоплазмой", "эктоплазме")
	gender = FEMALE
	description = "Жутковатая субстанция, объясняющая существование призраков и всякой чертовщины."
	reagent_state = LIQUID
	taste_message = "жутких призраков"
	color = "#ffa8e4" // rgb: 255, 168, 228

	data = list()

	needed_aspects = list(ASPECT_MYSTIC = 1)

/datum/reagent/ectoplasm/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(!data["ticks"])
		data["ticks"] = 1
	M.hallucination += 1
	M.make_jittery(2)
	switch(data["ticks"])
		if(1 to 15)
			M.make_jittery(2)
			M.hallucination = max(M.hallucination, 3)
			if(prob(1))
				to_chat(src, "<span class='warning'>You see... [pick(nightmares)] ...</span>")
				M.Sleeping(10) // Seeing ghosts ain't an easy thing for your mind.
		if(15 to 45)
			M.make_jittery(4)
			M.adjustDrugginess(1)
			M.hallucination = max(M.hallucination, 10)
			if(prob(5))
				to_chat(src, "<span class='warning'>You see... [pick(nightmares)] ...</span>")
				M.Sleeping(10)
		if(45 to 90)
			M.make_jittery(8)
			M.adjustDrugginess(3)
			M.hallucination = max(M.hallucination, 60)
			if(prob(10))
				to_chat(src, "<span class='warning'>You see... [pick(nightmares)] ...</span>")
				M.Sleeping(10)
		if(90 to 180)
			M.make_jittery(8)
			M.adjustDrugginess(3)
			M.hallucination = max(M.hallucination, 60)
			if(prob(10))
				to_chat(src, "<span class='warning'>You see... [pick(nightmares)] ...</span>")
				M.Sleeping(10)
			if(prob(5))
				M.adjustBrainLoss(5)
		if(180 to INFINITY)
			M.adjustBrainLoss(100)
	data["ticks"]++

/datum/reagent/aqueous_foam
	name = "Aqueous Film Forming Foam"
	id = "aqueous_foam"
	cases = list("водная плёнкообразующая пена", "водной плёнкообразующей пены", "водной плёнкообразующей пене", "водную плёнкообразующую пену", "водной плёнкообразующей пеной", "водной плёнкообразующей пене")
	gender = FEMALE
	description = "Тушит огонь и блокирует воспламеняющиеся пары."
	reagent_state = LIQUID
	taste_message = "огнетушащего состава"
	color = "#c2eaed" // rgb: 194, 234, 237

/datum/reagent/aqueous_foam/reaction_turf(turf/T, method=TOUCH, volume)
	. = ..()
	var/obj/effect/effect/aqueous_foam/F = locate(/obj/effect/effect/aqueous_foam) in T
	if(F)
		INVOKE_ASYNC(F, TYPE_PROC_REF(/obj/effect/effect/aqueous_foam, performAction)) // So we don't instantinate a new object, but still make the room slightly colder.
	else if(!T.density)
		new /obj/effect/effect/aqueous_foam(T)

/datum/reagent/aqueous_foam/on_general_digest(mob/living/M)
	..()
	if(HAS_TRAIT(src, ELEMENT_TRAIT_SLIME))
		M.adjustToxLoss(REM)

/datum/reagent/consumable/drink/liquidelectricity
	name = "Liquid Electricity"
	description = "Кровь некоторых пришельцев и то, что поддерживает в них жизнь. Действует как энергетический напиток."
	id = "liquidelectricity"
	cases = list("жидкое электричество", "жидкого электричества", "жидкому электричеству", "жидкое электричество", "жидким электричеством", "жидком электричестве")
	gender = NEUTER
	nutriment_factor = 1.25
	taste_strength = 5
	color = "#97ee63"
	taste_message = "чистого электричества"

/datum/reagent/consumable/drink/liquidelectricity/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	var/shock_power = rand(5, 10)
	if(prob(shock_power * 10))
		M.electrocute_act(shock_power)

/datum/reagent/consumable/drink/liquidelectricity/reaction_mob(mob/M, method=TOUCH, volume)
	. = ..()
	new /obj/effect/effect/sparks/electricity_spark(get_turf(M))

/datum/reagent/consumable/drink/liquidelectricity/reaction_obj(obj/O, volume)
	. = ..()
	new /obj/effect/effect/sparks/electricity_spark(get_turf(O))

/datum/reagent/consumable/drink/liquidelectricity/reaction_turf(turf/T, volume)
	. = ..()
	new /obj/effect/effect/sparks/electricity_spark(T)
