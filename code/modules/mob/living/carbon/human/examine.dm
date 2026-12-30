/mob/living/carbon/human/examine(mob/user)
	var/skipgloves = 0
	var/skipsuitstorage = 0
	var/skipjumpsuit = 0
	var/skipshoes = 0
	var/skipmask = 0
	var/skipears = 0
	var/skipeyes = 0
	var/skipface = 0

	//exosuits and helmets obscure our view and stuff.
	if(wear_suit)
		skipgloves = wear_suit.flags_inv & HIDEGLOVES
		skipsuitstorage = wear_suit.flags_inv & HIDESUITSTORAGE
		skipjumpsuit = wear_suit.flags_inv & HIDEJUMPSUIT
		skipshoes = wear_suit.flags_inv & HIDESHOES

	if(head)
		skipmask = head.flags_inv & HIDEMASK
		skipeyes = head.flags_inv & HIDEEYES
		skipears = head.flags_inv & HIDEEARS
		skipface = head.flags_inv & HIDEFACE

	if(wear_mask)
		skipface |= wear_mask.flags_inv & HIDEFACE

	if(get_species() == SKRELL && h_style != "Bald")
		skipears = TRUE

	var/obj/item/organ/external/head/MyHead = bodyparts_by_name[BP_HEAD]
	if(!istype(MyHead) || MyHead.is_stump)
		skipface = TRUE

	var/apparent_gender = (skipjumpsuit && skipface) ? PLURAL : gender

	var/t_He = "Оно"
	var/t_he = "оно"
	var/t_His = "Его"
	var/t_his = "его"
	var/t_u_nego = "У него"
	var/t_nego = "него"
	var/t_wear = "носит"
	var/t_hold = "держит"
	var/t_look = "выглядит"
	var/t_swing = "замахивается"
	var/t_tremble = "дрожит"
	var/t_twitch = "подёргивается"
	var/t_react = "реагирует"
	var/t_sleep = "спит"
	var/t_breathe = "дышит"
	var/t_press = "давит"
	var/t_suck = "высасывает"
	var/t_verb_past = "о"
	var/t_short = "о"
	var/t_malnourished = "истощено"
	var/t_pale = "бледным"
	var/t_soaked = "промокшим"

	switch(apparent_gender)
		if(MALE)
			t_He = "Он"
			t_he = "он"
			t_verb_past = ""
			t_short = ""
			t_malnourished = "истощён"
		if(FEMALE)
			t_He = "Она"
			t_he = "она"
			t_His = "Её"
			t_his = "её"
			t_u_nego = "У неё"
			t_nego = "неё"
			t_verb_past = "а"
			t_short = "а"
			t_malnourished = "истощена"
			t_pale = "бледной"
			t_soaked = "промокшей"
		if(PLURAL)
			t_He = "Они"
			t_he = "они"
			t_His = "Их"
			t_his = "их"
			t_u_nego = "У них"
			t_nego = "них"
			t_wear = "носят"
			t_hold = "держат"
			t_look = "выглядят"
			t_swing = "замахиваются"
			t_tremble = "дрожат"
			t_twitch = "подёргиваются"
			t_react = "реагируют"
			t_sleep = "спят"
			t_breathe = "дышат"
			t_press = "давят"
			t_suck = "высасывают"
			t_verb_past = "и"
			t_short = "ы"
			t_malnourished = "истощены"
			t_pale = "бледными"
			t_soaked = "промокшими"

	var/msg = "<span class='info'>*---------*<br>Это <EM>[name]"

	if(HAS_TRAIT_FROM(user, TRAIT_ANATOMIST, QUALITY_TRAIT) && !(skipface && skipjumpsuit))
		var/species_color = species.flesh_color
		var/species_name = get_species()
		if(!species.is_common)
			species_color = COLOR_GRAY
			species_name = "неизвестной расы"
		msg += ", <span style='color: [species_color]'>[species_name]</span>"
		if(species.is_common)
			var/name_hash = md5("[real_name][global.round_id][global.base_commit_sha]")
			var/accuracy = round(species.max_age / 10)
			var/min_bound = (text2ascii(name_hash[1]) + text2ascii(name_hash[2]) + text2ascii(name_hash[3])) % accuracy
			var/max_bound = (text2ascii(name_hash[length(name_hash)-3]) + text2ascii(name_hash[length(name_hash)-1]) + text2ascii(name_hash[length(name_hash)])) % accuracy
			msg += ", возраст от [max(age - min_bound, species.min_age)] до [min(age + max_bound, species.max_age)]"

	msg += "</EM>!<br>"

	//uniform
	if(w_uniform && !skipjumpsuit)
		if(w_uniform.dirt_overlay)
			msg += "<span class='warning'>[t_He] [t_wear] [bicon(w_uniform)] [w_uniform.dirt_description(null, ACCUSATIVE_CASE)][w_uniform.display_accessories()]!</span><br>"
		else if(w_uniform.wet)
			msg += "<span class='wet'>[t_He] [t_wear] [bicon(w_uniform)] [ANYMORPH(w_uniform, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(w_uniform, ACCUSATIVE_CASE)][w_uniform.display_accessories()]!</span><br>"
		else
			msg += "[t_He] [t_wear] [bicon(w_uniform)] [CASE(w_uniform, ACCUSATIVE_CASE)][w_uniform.display_accessories()].<br>"

	//head
	if(head)
		if(head.dirt_overlay)
			msg += "<span class='warning'>[t_He] [t_wear] на голове [bicon(head)] [head.dirt_description(null, ACCUSATIVE_CASE)][head.display_accessories()]!</span><br>"
		else if(head.wet)
			msg += "<span class='wet'>[t_He] [t_wear] на голове [bicon(head)] [ANYMORPH(head, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(head, ACCUSATIVE_CASE)][head.display_accessories()]!</span><br>"
		else
			msg += "[t_He] [t_wear] на голове [bicon(head)] [CASE(head, ACCUSATIVE_CASE)][head.display_accessories()].<br>"

	//suit/armour
	if(wear_suit)
		if(wear_suit.dirt_overlay)
			msg += "<span class='warning'>[t_He] [t_wear] [bicon(wear_suit)] [wear_suit.dirt_description(null, ACCUSATIVE_CASE)][wear_suit.display_accessories()]!</span><br>"
		else if(wear_suit.wet)
			msg += "<span class='wet'>[t_He] [t_wear] [bicon(wear_suit)] [ANYMORPH(wear_suit, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(wear_suit, ACCUSATIVE_CASE)][wear_suit.display_accessories()]!</span><br>"
		else
			msg += "[t_He] [t_wear] [bicon(wear_suit)] [CASE(wear_suit, ACCUSATIVE_CASE)][wear_suit.display_accessories()].<br>"

		//suit/armour storage
		if(s_store && !skipsuitstorage)
			if(s_store.dirt_overlay)
				msg += "<span class='warning'>[t_He] [t_wear] [bicon(s_store)] [s_store.dirt_description(null, ACCUSATIVE_CASE)] на [CASE(wear_suit, PREPOSITIONAL_CASE)]!</span><br>"
			else
				msg += "[t_He] [t_wear] [bicon(s_store)] [CASE(s_store, ACCUSATIVE_CASE)] на [CASE(wear_suit, PREPOSITIONAL_CASE)].<br>"

	//back
	if(back)
		if(back.dirt_overlay)
			msg += "<span class='warning'>[t_He] [t_wear] на спине [bicon(back)] [back.dirt_description(null, ACCUSATIVE_CASE)].</span><br>"
		else if(back.wet)
			msg += "<span class='wet'>[t_He] [t_wear] на спине [bicon(back)] [ANYMORPH(back, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(back, ACCUSATIVE_CASE)].</span><br>"
		else
			msg += "[t_He] [t_wear] на спине [bicon(back)] [CASE(back, ACCUSATIVE_CASE)].<br>"

	var/static/list/changeling_weapons = list(/obj/item/weapon/changeling_whip, /obj/item/weapon/shield/changeling, /obj/item/weapon/melee/arm_blade, /obj/item/weapon/melee/changeling_hammer)
	//left hand
	if(l_hand && !(l_hand.flags&ABSTRACT))
		if(l_hand.dirt_overlay)
			msg += "<span class='warning'>[t_He] [t_hold] в левой руке [bicon(l_hand)] [l_hand.dirt_description(null, ACCUSATIVE_CASE)]!</span><br>"
		else if(l_hand.wet)
			msg += "<span class='wet'>[t_He] [t_hold] в левой руке [bicon(l_hand)] [ANYMORPH(l_hand, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(l_hand, ACCUSATIVE_CASE)]!</span><br>"
		else
			msg += "[t_He] [t_hold] в левой руке [bicon(l_hand)] [CASE(l_hand, ACCUSATIVE_CASE)].<br>"
	else if(l_hand && (l_hand.type in changeling_weapons))
		msg += "<span class='warning'>[t_u_nego] [bicon(l_hand)] [CASE(l_hand, NOMINATIVE_CASE)] вместо левой руки!</span><br>"

	//right hand
	if(r_hand && !(r_hand.flags&ABSTRACT))
		if(r_hand.dirt_overlay)
			msg += "<span class='warning'>[t_He] [t_hold] в правой руке [bicon(r_hand)] [r_hand.dirt_description(null, ACCUSATIVE_CASE)]!</span><br>"
		else if(r_hand.wet)
			msg += "<span class='wet'>[t_He] [t_hold] в правой руке [bicon(r_hand)] [ANYMORPH(r_hand, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(r_hand, ACCUSATIVE_CASE)]!</span><br>"
		else
			msg += "[t_He] [t_hold] в правой руке [bicon(r_hand)] [CASE(r_hand, ACCUSATIVE_CASE)].<br>"
	else if(r_hand && (r_hand.type in changeling_weapons))
		msg += "<span class='warning'>[t_u_nego] [bicon(r_hand)] [CASE(r_hand, NOMINATIVE_CASE)] вместо правой руки!</span><br>"
	//Throw Swing
	if(in_throw_mode)
		var/obj/item/I = get_active_hand()
		if(I)
			msg += "<span class='warning'>[t_He] [t_swing] для броска, держа в руке [CASE(I, ACCUSATIVE_CASE)]!</span><br>"
	//gloves
	if(gloves && !skipgloves)
		if(gloves.dirt_overlay)
			msg += "<span class='warning'>[t_He] [t_wear] на руках [bicon(gloves)] [gloves.dirt_description(null, ACCUSATIVE_CASE)]!</span><br>"
		else if(gloves.wet)
			msg += "<span class='wet'>[t_He] [t_wear] на руках [bicon(gloves)] [ANYMORPH(gloves, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(gloves, ACCUSATIVE_CASE)]!</span><br>"
		else
			msg += "[t_He] [t_wear] на руках [bicon(gloves)] [CASE(gloves, ACCUSATIVE_CASE)].<br>"
	else if(hand_dirt_datum)
		msg += "<span class='warning'>[t_u_nego] руки в [hand_dirt_datum.get_ru_name(PREPOSITIONAL_CASE)]!</span><br>"

	//handcuffed?
	if(handcuffed)
		if(istype(handcuffed, /obj/item/weapon/handcuffs/cable))
			msg += "<span class='warning'>[t_He] [bicon(handcuffed)] связан[t_short] кабельной стяжкой!</span><br>"
		else
			msg += "<span class='warning'>[t_He] [bicon(handcuffed)] в наручниках!</span><br>"

	//buckled
	if(buckled)
		msg += "<span class='warning'>[t_He] [bicon(buckled)] пристёгнут[t_short] к [CASE(buckled, DATIVE_CASE)]!</span><br>"

	//belt
	if(belt)
		if(belt.dirt_overlay)
			msg += "<span class='warning'>[t_He] [t_wear] на поясе [bicon(belt)] [belt.dirt_description(null, ACCUSATIVE_CASE)]!</span><br>"
		else if(belt.wet)
			msg += "<span class='wet'>[t_He] [t_wear] на поясе [bicon(belt)] [ANYMORPH(belt, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(belt, ACCUSATIVE_CASE)]!</span><br>"
		else
			msg += "[t_He] [t_wear] на поясе [bicon(belt)] [CASE(belt, ACCUSATIVE_CASE)].<br>"

	//shoes
	if(shoes && !skipshoes)
		if(shoes.dirt_overlay)
			msg += "<span class='warning'>[t_He] [t_wear] на ногах [bicon(shoes)] [shoes.dirt_description(null, ACCUSATIVE_CASE)]!</span><br>"
		else if(shoes.wet)
			msg += "<span class='wet'>[t_He] [t_wear] на ногах [bicon(shoes)] [ANYMORPH(shoes, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(shoes, ACCUSATIVE_CASE)]!</span><br>"
		else
			msg += "[t_He] [t_wear] на ногах [bicon(shoes)] [CASE(shoes, ACCUSATIVE_CASE)].<br>"
	else if(feet_dirt_color)
		msg += "<span class='warning'>[t_u_nego] ноги в [feet_dirt_color.get_ru_name(PREPOSITIONAL_CASE)]!</span><br>"

	//mask
	if(wear_mask && !skipmask)
		if(wear_mask.dirt_overlay)
			msg += "<span class='warning'>[t_He] [t_wear] на лице [bicon(wear_mask)] [wear_mask.dirt_description(null, ACCUSATIVE_CASE)]!</span><br>"
		else if(wear_mask.wet)
			msg += "<span class='wet'>[t_He] [t_wear] на лице [bicon(wear_mask)] [ANYMORPH(wear_mask, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(wear_mask, ACCUSATIVE_CASE)]!</span><br>"
		else
			msg += "[t_He] [t_wear] на лице [bicon(wear_mask)] [CASE(wear_mask, ACCUSATIVE_CASE)].<br>"

	if(neck)
		if(neck.dirt_overlay)
			msg += "<span class='warning'>[t_He] [t_wear] на шее [bicon(neck)] [neck.dirt_description(null, ACCUSATIVE_CASE)]!</span><br>"
		else if(neck.wet)
			msg += "<span class='wet'>[t_He] [t_wear] на шее [bicon(neck)] [ANYMORPH(neck, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(neck, ACCUSATIVE_CASE)]!</span><br>"
		else
			msg += "[t_He] [t_wear] на шее [bicon(neck)] [CASE(neck, ACCUSATIVE_CASE)].<br>"

	//eyes
	if(!skipeyes)
		if(glasses)
			if(glasses.dirt_overlay)
				msg += "<span class='warning'>[t_He] [t_wear] на глазах [bicon(glasses)] [glasses.dirt_description(null, ACCUSATIVE_CASE)]!</span><br>"
			else if(glasses.wet)
				msg += "<span class='wet'>[t_He] [t_wear] на глазах [bicon(glasses)] [ANYMORPH(glasses, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(glasses, ACCUSATIVE_CASE)]!</span><br>"
			else
				msg += "[t_He] [t_wear] на глазах [bicon(glasses)] [CASE(glasses, ACCUSATIVE_CASE)].<br>"
		else if(HAS_TRAIT(src, TRAIT_CULT_EYES))
			msg += "<span class='warning'><B>[t_His] глаза светятся неестественным красным светом!</B></span><br>"

	//left ear
	if(l_ear && !skipears)
		msg += "[t_He] [t_wear] на левом ухе [bicon(l_ear)] [CASE(l_ear, ACCUSATIVE_CASE)].<br>"

	//right ear
	if(r_ear && !skipears)
		msg += "[t_He] [t_wear] на правом ухе [bicon(r_ear)] [CASE(r_ear, ACCUSATIVE_CASE)].<br>"

	//ID
	if(wear_id)
		msg += "[t_He] [t_wear] [bicon(wear_id)] [CASE(wear_id, ACCUSATIVE_CASE)].<br>"
		var/id_card = wear_id.GetID()
		if(istype(id_card, /obj/item/weapon/card/id))
			var/obj/item/weapon/card/id/ID = id_card
			if(ID.disabilities.len)
				msg += "[ENTITY_TAB][ID.GetDisabilities()]<br>"

	//Status effects
	var/status_examines = status_effect_examines()
	if(length(status_examines))
		msg += status_examines

	//Jitters
	if(is_jittery)
		if(jitteriness >= 300)
			msg += "<span class='warning'><B>[t_u_nego] сильные судороги!</B></span><br>"
		else if(jitteriness >= 200)
			msg += "<span class='warning'>[t_He] сильно [t_tremble].</span><br>"
		else if(jitteriness >= 100)
			msg += "<span class='warning'>[t_He] слегка [t_twitch].</span><br>"

	//splints
	for(var/bodypart in list(BP_L_LEG, BP_R_LEG, BP_L_ARM, BP_R_ARM))
		var/obj/item/organ/external/BP = bodyparts_by_name[bodypart]
		if(BP && (BP.status & ORGAN_SPLINTED))
			msg += "<span class='warning'>[t_u_nego] на [CASE(BP, PREPOSITIONAL_CASE)] наложена шина!</span><br>"

	if(pale)
		msg += "<span class='warning'>[t_He] [t_look] [t_pale].</span><br>"

	if(suiciding)
		msg += "<span class='warning'>Похоже, [t_he] покончил[t_verb_past] с собой... надежды на спасение нет.</span><br>"

	var/distance = get_dist(user, src)
	if(isobserver(user) || user.stat == DEAD) // ghosts can see anything
		distance = 1
	if(stat != CONSCIOUS || (iszombie(src) && (crawling || lying)))
		msg += "<span class='warning'>[t_He] не [t_react] на происходящее вокруг и, похоже, [t_sleep].</span><br>"
		if((stat == DEAD || losebreath || iszombie(src)) && distance <= 3)
			msg += "<span class='warning'>Похоже, [t_he] не [t_breathe].</span><br>"
		if(ishuman(user) && user.stat == CONSCIOUS && distance <= 1)
			user.visible_message("[user] проверяет пульс у [src].")
		spawn(15)
			if(distance <= 1 && user && user.stat != UNCONSCIOUS)
				if(!get_pulse())
					to_chat(user, "<span class='deadsay'>[t_u_nego] нет пульса[client ? "" : ", и [t_his] душа покинула тело"]...</span>")
				else
					to_chat(user, "<span class='deadsay'>[t_u_nego] есть пульс!</span>")

	msg += "<span class='warning'>"

	if(!species.flags[IS_SYNTHETIC])
		if(nutrition < 100)
			msg += "[t_He] сильно [t_malnourished].<br>"
		else if(nutrition >= 500)
			msg += "[t_He] довольно упитан[t_short].<br>"
	else
		var/obj/item/organ/internal/liver/IO = organs_by_name[O_LIVER]
		var/obj/item/weapon/stock_parts/cell/C = locate(/obj/item/weapon/stock_parts/cell) in IO
		if(C)
			if(nutrition < (C.maxcharge * 0.1))
				msg += "[t_His] индикатор заряда мигает красным.<br>"
		else
			msg += "[t_u_nego] нет батареи!<br>"

	if(fire_stacks > 0)
		msg += "[t_He] покрыт[t_short] чем-то горючим.<br>"
	if(fire_stacks < 0)
		msg += "[t_He] [t_look] слегка [t_soaked].<br>"

	msg += "</span>"

	if(bodyparts_by_name[BP_HEAD] && getBrainLoss() >= 60)
		msg += "[t_u_nego] глупое выражение лица.<br>"

	if(!key && has_brain() && stat != DEAD)
		msg += "<span class='deadsay'>[t_He] в глубокой кататонии. Тяготы жизни в дальнем космосе, должно быть, оказались слишком тяжелы для [t_nego]. Восстановление маловероятно.</span><br>"
	else if(!client && has_brain() && stat != DEAD)
		msg += "[t_He] внезапно уснул[t_verb_past].<br>"

	var/list/wound_flavor_text = list()
	var/list/is_destroyed = list()
	var/list/is_bleeding = list()
	var/applying_pressure = ""

	var/static/list/zone_genitive_ru = list(
		BP_HEAD = "головы",
		BP_CHEST = "груди",
		BP_GROIN = "паха",
		BP_L_ARM = "левой руки",
		BP_R_ARM = "правой руки",
		BP_L_LEG = "левой ноги",
		BP_R_LEG = "правой ноги",
		BP_EARS = "ушей",
		BP_TAIL = "хвоста",
		BP_WINGS = "крыльев"
	)

	var/static/list/wound_ru_map = list(
		"wound" = list("рана", "ран", FEMALE),
		"ugly ripped cut" = list("уродливый рваный порез", "уродливых рваных порезов", MALE),
		"ripped cut" = list("рваный порез", "рваных порезов", MALE),
		"cut" = list("порез", "порезов", MALE),
		"healing cut" = list("заживающий порез", "заживающих порезов", MALE),
		"small scab" = list("небольшая корочка", "небольших корочек", FEMALE),
		"ugly deep ripped cut" = list("уродливый глубокий рваный порез", "уродливых глубоких рваных порезов", MALE),
		"deep ripped cut" = list("глубокий рваный порез", "глубоких рваных порезов", MALE),
		"deep cut" = list("глубокий порез", "глубоких порезов", MALE),
		"clotted cut" = list("запёкшийся порез", "запёкшихся порезов", MALE),
		"scab" = list("корочка", "корочек", FEMALE),
		"fresh skin" = list("участок свежей кожи", "участков свежей кожи", MALE),
		"ugly ripped flesh wound" = list("уродливая рваная рана", "уродливых рваных ран", FEMALE),
		"ugly flesh wound" = list("уродливая рана", "уродливых ран", FEMALE),
		"flesh wound" = list("резаная рана", "резаных ран", FEMALE),
		"blood soaked clot" = list("пропитанный кровью сгусток", "пропитанных кровью сгустков", MALE),
		"large scab" = list("крупная корочка", "крупных корочек", FEMALE),
		"gaping wound" = list("зияющая рана", "зияющих ран", FEMALE),
		"large blood soaked clot" = list("крупный пропитанный кровью сгусток", "крупных пропитанных кровью сгустков", MALE),
		"large clot" = list("крупный сгусток крови", "крупных сгустков крови", MALE),
		"small angry scar" = list("небольшой воспалённый шрам", "небольших воспалённых шрамов", MALE),
		"small straight scar" = list("небольшой ровный шрам", "небольших ровных шрамов", MALE),
		"big gaping wound" = list("большая зияющая рана", "больших зияющих ран", FEMALE),
		"healing gaping wound" = list("заживающая зияющая рана", "заживающих зияющих ран", FEMALE),
		"large angry scar" = list("крупный воспалённый шрам", "крупных воспалённых шрамов", MALE),
		"large straight scar" = list("крупный ровный шрам", "крупных ровных шрамов", MALE),
		"massive wound" = list("огромная рана", "огромных ран", FEMALE),
		"massive healing wound" = list("огромная заживающая рана", "огромных заживающих ран", FEMALE),
		"massive angry scar" = list("огромный воспалённый шрам", "огромных воспалённых шрамов", MALE),
		"massive jagged scar" = list("огромный рваный шрам", "огромных рваных шрамов", MALE),
		"puncture" = list("прокол", "проколов", MALE),
		"healing puncture" = list("заживающий прокол", "заживающих проколов", MALE),
		"puncture wound" = list("колотая рана", "колотых ран", FEMALE),
		"small round scar" = list("небольшой круглый шрам", "небольших круглых шрамов", MALE),
		"gaping hole" = list("зияющая дыра", "зияющих дыр", FEMALE),
		"big gaping hole" = list("большая зияющая дыра", "больших зияющих дыр", FEMALE),
		"healing gaping hole" = list("заживающая зияющая дыра", "заживающих зияющих дыр", FEMALE),
		"large round scar" = list("крупный круглый шрам", "крупных круглых шрамов", MALE),
		"massive blood soaked clot" = list("огромный пропитанный кровью сгусток", "огромных пропитанных кровью сгустков", MALE),
		"monumental bruise" = list("чудовищный синяк", "чудовищных синяков", MALE),
		"huge bruise" = list("огромный синяк", "огромных синяков", MALE),
		"large bruise" = list("крупный синяк", "крупных синяков", MALE),
		"moderate bruise" = list("умеренный синяк", "умеренных синяков", MALE),
		"small bruise" = list("небольшой синяк", "небольших синяков", MALE),
		"tiny bruise" = list("крошечный синяк", "крошечных синяков", MALE),
		"ripped burn" = list("рваный ожог", "рваных ожогов", MALE),
		"moderate burn" = list("умеренный ожог", "умеренных ожогов", MALE),
		"healing moderate burn" = list("заживающий умеренный ожог", "заживающих умеренных ожогов", MALE),
		"ripped large burn" = list("рваный крупный ожог", "рваных крупных ожогов", MALE),
		"large burn" = list("крупный ожог", "крупных ожогов", MALE),
		"healing large burn" = list("заживающий крупный ожог", "заживающих крупных ожогов", MALE),
		"ripped severe burn" = list("рваный сильный ожог", "рваных сильных ожогов", MALE),
		"severe burn" = list("сильный ожог", "сильных ожогов", MALE),
		"healing severe burn" = list("заживающий сильный ожог", "заживающих сильных ожогов", MALE),
		"burn scar" = list("ожоговый шрам", "ожоговых шрамов", MALE),
		"ripped deep burn" = list("рваный глубокий ожог", "рваных глубоких ожогов", MALE),
		"deep burn" = list("глубокий ожог", "глубоких ожогов", MALE),
		"healing deep burn" = list("заживающий глубокий ожог", "заживающих глубоких ожогов", MALE),
		"large burn scar" = list("крупный ожоговый шрам", "крупных ожоговых шрамов", MALE),
		"carbonised area" = list("обугленный участок", "обугленных участков", MALE),
		"healing carbonised area" = list("заживающий обугленный участок", "заживающих обугленных участков", MALE),
		"massive burn scar" = list("огромный ожоговый шрам", "огромных ожоговых шрамов", MALE)
	)

	var/static/list/no_exclude = list(
		"gaping wound", "big gaping wound", "massive wound", "large bruise",
		"huge bruise", "massive bruise", "severe burn", "large burn",
		"deep burn", "carbonised area"
	)

	for(var/BP_ZONE in species.has_bodypart)
		var/BP_Name = parse_zone(BP_ZONE)
		var/bp_ru_gen = zone_genitive_ru[BP_ZONE] || BP_Name
		var/obj/item/organ/external/BP = bodyparts_by_name[BP_ZONE]
		if(!BP)
			is_destroyed[BP_Name] = 1
			wound_flavor_text[BP_Name] = "<span class='warning'><b>[t_u_nego] нет [bp_ru_gen].</b></span><br>"
		if(BP)
			if(istype(BP, /obj/item/organ/external/stump))
				is_destroyed[BP_Name] = 1
				wound_flavor_text[BP_Name] = "<span class='warning'><b>[t_u_nego] культя на месте [bp_ru_gen].</b></span><br>"
				continue
			if(BP.applied_pressure)
				if(BP.applied_pressure == src)
					applying_pressure = "<span class='info'>[t_He] [t_press] на [CASE(BP, ACCUSATIVE_CASE)].</span><br>"
				else
					applying_pressure = "<span class='info'>[BP.applied_pressure] давит на [t_his] [CASE(BP, ACCUSATIVE_CASE)].</span><br>"
			if(BP.is_robotic_part())
				if(!(BP.brute_dam + BP.burn_dam))
					if(!species.flags[IS_SYNTHETIC])
						wound_flavor_text[BP_Name] = "<span class='warning'>[t_u_nego] [CASE(BP, NOMINATIVE_CASE)]!</span><br>"
						continue
				else
					wound_flavor_text[BP_Name] = "<span class='warning'>На [t_his] [CASE(BP, PREPOSITIONAL_CASE)] видны"
				if(BP.brute_dam)
					switch(BP.brute_dam)
						if(0 to 20)
							wound_flavor_text[BP_Name] += " небольшие вмятины"
						if(21 to INFINITY)
							wound_flavor_text[BP_Name] += pick(" множество вмятин", " сильные вмятины")
				if(BP.brute_dam && BP.burn_dam)
					wound_flavor_text[BP_Name] += " и"
				if(BP.burn_dam)
					switch(BP.burn_dam)
						if(0 to 20)
							wound_flavor_text[BP_Name] += " небольшие подпалины"
						if(21 to INFINITY)
							wound_flavor_text[BP_Name] += pick(" множество подпалин", " сильные следы оплавления")
				if(wound_flavor_text[BP_Name])
					wound_flavor_text[BP_Name] += "!</span><br>"
			else if(BP.wounds.len > 0)
				var/list/wound_descriptors = list()
				var/list/wound_meta = list()
				for(var/datum/wound/W in BP.wounds)
					var/base_desc = W.desc
					var/is_salved = (W.damage_type == BURN && W.salved)
					var/is_bleed = W.bleeding()
					var/is_bandaged = (!is_bleed && W.bandaged)
					var/inf_level = 0
					if(W.germ_level > 600)
						inf_level = 2
					else if(W.germ_level > 330)
						inf_level = 1
					var/key = "[base_desc]|[is_salved]|[is_bleed]|[is_bandaged]|[inf_level]"
					if(key in wound_descriptors)
						wound_descriptors[key] += W.amount
						continue
					wound_descriptors[key] = W.amount
					wound_meta[key] = list(base_desc, is_salved, is_bleed, is_bandaged, inf_level)
				if(wound_descriptors.len)
					var/list/flavor_text = list()
					for(var/key in wound_descriptors)
						var/amount = wound_descriptors[key]
						var/list/meta = wound_meta[key]
						var/base_desc = meta[1]
						var/is_salved = meta[2]
						var/is_bleed = meta[3]
						var/is_bandaged = meta[4]
						var/inf_level = meta[5]
						var/uncertain = (amount <= 2 && prob(10) && !(base_desc in no_exclude))
						var/list/ru_entry = wound_ru_map[base_desc]
						if(ru_entry)
							var/is_pl = (amount >= 2)
							var/w_gender = ru_entry[3]
							var/mods = ""
							if(inf_level == 2)
								mods += is_pl ? "сильно инфицированных " : (w_gender == FEMALE ? "сильно инфицированная " : "сильно инфицированный ")
							else if(inf_level == 1)
								mods += is_pl ? "слегка инфицированных " : (w_gender == FEMALE ? "слегка инфицированная " : "слегка инфицированный ")
							if(is_bleed)
								mods += is_pl ? "кровоточащих " : (w_gender == FEMALE ? "кровоточащая " : "кровоточащий ")
							else if(is_bandaged)
								mods += is_pl ? "перевязанных " : (w_gender == FEMALE ? "перевязанная " : "перевязанный ")
							if(is_salved)
								mods += is_pl ? "обработанных мазью " : (w_gender == FEMALE ? "обработанная мазью " : "обработанный мазью ")
							switch(amount)
								if(1)
									flavor_text += "[uncertain ? "вроде бы " : ""][mods][ru_entry[1]]"
								if(2)
									flavor_text += "[uncertain ? "вроде бы " : ""]пара [mods][ru_entry[2]]"
								if(3 to 5)
									flavor_text += "несколько [mods][ru_entry[2]]"
								if(6 to INFINITY)
									flavor_text += "множество [mods][ru_entry[2]]"
						else
							var/list/tags = list()
							if(inf_level == 2)
								tags += "сильно инфицировано"
							else if(inf_level == 1)
								tags += "слегка инфицировано"
							if(is_bleed)
								tags += "кровоточит"
							else if(is_bandaged)
								tags += "перевязано"
							if(is_salved)
								tags += "обработано мазью"
							var/tag_str = length(tags) ? " ([tags.Join(", ")])" : ""
							switch(amount)
								if(1)
									flavor_text += "[uncertain ? "вроде бы " : ""][base_desc][tag_str]"
								if(2)
									flavor_text += "[uncertain ? "вроде бы " : ""]пара: [base_desc][tag_str]"
								if(3 to 5)
									flavor_text += "несколько: [base_desc][tag_str]"
								if(6 to INFINITY)
									flavor_text += "множество: [base_desc][tag_str]"
					wound_flavor_text[BP_Name] = "<span class='warning'>[t_u_nego] на [CASE(BP, PREPOSITIONAL_CASE)] [get_russian_list(flavor_text)].</span><br>"
				else
					wound_flavor_text[BP_Name] = ""
				if(BP.status & ORGAN_BLEEDING)
					is_bleeding[BP_Name] = 1
			else
				wound_flavor_text[BP_Name] = ""

	//Handles the text strings being added to the actual description.
	//If they have something that covers the limb, and it is not missing, put flavortext.  If it is covered but bleeding, add other flavortext.
	var/display_chest = 0
	var/display_shoes = 0
	var/display_gloves = 0
	if(wound_flavor_text["head"] && (is_destroyed["head"] || (!skipmask && !(wear_mask && istype(wear_mask, /obj/item/clothing/mask/breath/gas)))))
		msg += wound_flavor_text["head"]
	else if(is_bleeding["head"])
		msg += "<span class='warning'>По лицу [src] стекает кровь!</span><br>"
	if(wound_flavor_text["chest"] && !w_uniform && !skipjumpsuit) //No need.  A missing chest gibs you.
		msg += wound_flavor_text["chest"]
	else if(is_bleeding["chest"])
		display_chest = 1
	if(wound_flavor_text["left arm"] && (is_destroyed["left arm"] || (!w_uniform && !skipjumpsuit)))
		msg += wound_flavor_text["left arm"]
	else if(is_bleeding["left arm"])
		display_chest = 1
	if(wound_flavor_text["left hand"] && (is_destroyed["left hand"] || (!gloves && !skipgloves)))
		msg += wound_flavor_text["left hand"]
	else if(is_bleeding["left hand"])
		display_gloves = 1
	if(wound_flavor_text["right arm"] && (is_destroyed["right arm"] || (!w_uniform && !skipjumpsuit)))
		msg += wound_flavor_text["right arm"]
	else if(is_bleeding["right arm"])
		display_chest = 1
	if(wound_flavor_text["right hand"] && (is_destroyed["right hand"] || (!gloves && !skipgloves)))
		msg += wound_flavor_text["right hand"]
	else if(is_bleeding["right hand"])
		display_gloves = 1
	if(wound_flavor_text["groin"] && (is_destroyed["groin"] || (!w_uniform && !skipjumpsuit)))
		msg += wound_flavor_text["groin"]
	else if(is_bleeding["groin"])
		display_chest = 1
	if(wound_flavor_text["left leg"] && (is_destroyed["left leg"] || (!w_uniform && !skipjumpsuit)))
		msg += wound_flavor_text["left leg"]
	else if(is_bleeding["left leg"])
		display_chest = 1
	if(wound_flavor_text["left foot"] && (is_destroyed["left foot"] || (!shoes && !skipshoes)))
		msg += wound_flavor_text["left foot"]
	else if(is_bleeding["left foot"])
		display_shoes = 1
	if(wound_flavor_text["right leg"] && (is_destroyed["right leg"] || (!w_uniform && !skipjumpsuit)))
		msg += wound_flavor_text["right leg"]
	else if(is_bleeding["right leg"])
		display_chest = 1
	if(wound_flavor_text["right foot"] && (is_destroyed["right foot"] || (!shoes && !skipshoes)))
		msg += wound_flavor_text["right foot"]
	else if(is_bleeding["right foot"])
		display_shoes = 1
	if(display_chest)
		msg += "<span class='warning'><b>Сквозь одежду [src] проступает кровь!</b></span><br>"
	if(display_shoes)
		msg += "<span class='warning'><b>Из [t_his] обуви течёт кровь!</b></span><br>"
	if(display_gloves)
		msg += "<span class='warning'><b>Из-под [t_his] перчаток течёт кровь!</b></span><br>"

	var/list/implants = get_visible_implants(1)
	for(var/obj/item/implant as anything in implants)
		var/obj/item/organ/external/BP = implants[implant]
		msg += "<span class='warning'><b>Из [t_his] [CASE(BP, GENITIVE_CASE)] [ANYMORPH(implant, "торчит", "торчит", "торчит", "торчат")] [CASE(implant, NOMINATIVE_CASE)]!</b></span><br>"

	if(ischangeling(src))
		var/datum/role/changeling/C = mind.GetRoleByType(/datum/role/changeling)
		if(HAS_TRAIT_FROM(src, TRAIT_CHANGELING_ABSORBING, GENERIC_TRAIT))
			msg += "<span class='warning'><b>[t_He] [t_suck] жидкости из кого-то через гигантский хоботок!</b></span><br>"
		if(species.name == ABOMINATION)
			if(C.absorbed_dna.len)
				var/list/victims_names = list()
				for(var/datum/dna/D in C.absorbed_dna)
					victims_names += "[D.real_name]"
				msg += "<span class='warning'>На [t_his] постоянно меняющемся теле видны лица: [get_russian_list(victims_names)]...</span><br>"

	if(!skipface)
		var/obj/item/organ/external/head/BP = bodyparts_by_name[BP_HEAD]
		if(istype(BP) && BP.disfigured)
			msg += "<span class='warning'><b>[t_His] лицо страшно обезображено!</b></span><br>"

	if((!skipface || !skipjumpsuit || !skipgloves))
		if(HAS_TRAIT(src, TRAIT_BURNT))
			msg += "<span class='warning'><b>[t_His] кожа выглядит обгоревшей!</b></span><br>"
		else if(HAS_TRAIT(src, TRAIT_HUSK))
			msg += "<span class='warning'><b>[t_His] кожа выглядит иссушённой!</b></span><br>"

	if(!skipface)
		var/obj/item/organ/external/head/robot/ipc/BP = bodyparts_by_name[BP_HEAD]
		if(istype(BP) && !BP.disfigured && BP.ipc_head == "Default" && length(BP.display_text) && h_style == "IPC text screen")
			msg += "Отображает на экране: \"<span class=\"emojify\">[BP.display_text]</span>\"<br>"

	if(hasHUD(user, "security"))
		var/perpname = "wot"
		var/criminal = "None"

		if(wear_id)
			var/obj/item/weapon/card/id/I = wear_id.GetID()
			if(I)
				perpname = I.registered_name
			else
				perpname = name
		else
			perpname = name

		if(perpname)
			for(var/datum/data/record/E in data_core.general)
				if(E.fields["name"] == perpname)
					for(var/datum/data/record/R in data_core.security)
						if(R.fields["id"] == E.fields["id"])
							criminal = R.fields["criminal"]

			var/criminal_display = (criminal == "None") ? "Нет" : criminal
			msg += "<span class='deptradio'>Статус розыска:</span> <a href='byond://?src=\ref[src];criminal=1'>\[[criminal_display]\]</a><br>"
			msg += "<span class='deptradio'>Записи СБ:</span> <a href='byond://?src=\ref[src];secrecord=`'>\[Просмотр\]</a>  <a href='byond://?src=\ref[src];secrecordadd=`'>\[Добавить комментарий\]</a><br>"

	if(hasHUD(user, "medical"))
		if(hasHUD(user, "security"))
			msg += "---------<br>"
		var/perpname = "wot"
		var/medical = "None"
		var/insurance_type

		if(wear_id)
			if(istype(wear_id, /obj/item/weapon/card/id))
				var/obj/item/weapon/card/id/ID = wear_id
				perpname = ID.registered_name
			else if(istype(wear_id, /obj/item/device/pda))
				var/obj/item/device/pda/tempPda = wear_id
				perpname = tempPda.owner
		else
			perpname = name

		for(var/datum/data/record/E in data_core.general)
			if(E.fields["name"] == perpname)
				for(var/datum/data/record/R in data_core.general)
					if(R.fields["id"] == E.fields["id"])
						medical = R.fields["p_stat"]
						insurance_type = R.fields["insurance_type"]

		var/medical_display = (medical == "None") ? "Нет" : medical
		msg += "<span class='deptradio'>Физическое состояние:</span> <a href='byond://?src=\ref[src];medical=1'>\[[medical_display]\]</a><br>"
		msg += "<span class='deptradio'>Медицинские записи:</span> <a href='byond://?src=\ref[src];medrecord=`'>\[Просмотр\]</a> <a href='byond://?src=\ref[src];medrecordadd=`'>\[Добавить комментарий\]</a><br>"
		if(insurance_type)
			msg += "<span class='deptradio'>Страховка: [insurance_type]</span><br>"
		var/obj/item/clothing/under/C = w_uniform
		if(C?.sensor_mode >= SUIT_SENSOR_VITAL)
			msg += "<span class='deptradio'>Повреждения:</span> (<font color='blue'>[round(getOxyLoss(), 1)]</font>/<font color='green'>[round(getToxLoss(), 1)]</font>/<font color='#ffa500'>[round(getFireLoss(), 1)]</font>/<font color='red'>[round(getBruteLoss(), 1)]</font>)<br>"

	if(w_class)
		msg += "Это существо [get_size_flavor()] размера.<br>"

	if(!skipface)
		var/flavor = print_flavor_text()
		if(flavor)
			msg += "[flavor]<br>"

	msg += "*---------*</span><br>"

	if(applying_pressure)
		msg += applying_pressure
	else if(busy_with_action)
		msg += "<span class='info'>[t_He] чем-то занят[t_short]!</span><br>"
	if(pose)
		if(findtext(pose, ".", -1) == 0 && findtext(pose, "!", -1) == 0 && findtext(pose, "?", -1) == 0)
			pose = addtext(pose, ".") //Makes sure all emotes end with a period.
		msg += "[t_He] [pose]<br>"

	if(roundstart_quirks.len)
		var/should_see_quirks = HAS_TRAIT_FROM(user, TRAIT_ANATOMIST, QUALITY_TRAIT)
		if(isobserver(user))
			var/mob/dead/observer/O = user
			should_see_quirks = O.started_as_observer
		if(should_see_quirks)
			msg += "<span class='notice'>[t_u_nego] есть следующие особенности: [get_trait_string()].</span>"

	if(!isobserver(user) && user.IsAdvancedToolUser() && !HAS_TRAIT(src, TRAIT_NATURECHILD) && user != src && !check_covered_bodypart(src, LOWER_TORSO))
		SEND_SIGNAL(src, COMSIG_ADD_MOOD_EVENT, "naked", /datum/mood_event/naked)

	to_chat(user, msg)

	// todo: better names for signals
	SEND_SIGNAL(user, COMSIG_MOB_EXAMINED, src)
	SEND_SIGNAL(src, COMSIG_PARENT_EXAMINE, user)

//Helper procedure. Called by /mob/living/carbon/human/examine() and /mob/living/carbon/human/Topic() to determine HUD access to security and medical records.
// Only used for humans and other personal of station.
/proc/hasHUD(mob/M, hudtype)
	if(isobserver(M))
		return FALSE

	var/datum/atom_hud/A
	if(hudtype == "security")
		A = huds[DATA_HUD_SECURITY]
	else if(hudtype == "medical")
		A = huds[DATA_HUD_MEDICAL]

	if(A.hudusers[M])
		return TRUE

	return FALSE

/mob/living/proc/status_effect_examines() //You can include this in any mob's examine() to show the examine texts of status effects!
	var/list/dat = list()
	for(var/V in status_effects)
		var/datum/status_effect/E = V
		if(E.examine_text)
			dat += "[E.examine_text]<br>"
	if(dat.len)
		return dat.Join()

/mob/living/carbon/human/proc/get_pulse()
	if(stat == DEAD)
		return PULSE_NONE
	var/obj/item/organ/internal/heart/H = organs_by_name[O_HEART]
	return H ? H.pulse : PULSE_NONE
