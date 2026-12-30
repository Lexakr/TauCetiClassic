/mob/living/carbon/ian/examine(mob/user)
	var/skipface = FALSE

	if(head)
		skipface = head.flags_inv & HIDEFACE

	var/t_He = "Он"
	var/t_he = "он"
	var/t_his = "его"
	var/t_u_nego = "У него"
	var/t_wear = "носит"
	var/t_hold = "держит"
	var/t_look = "выглядит"
	var/t_react = "реагирует"
	var/t_sleep = "спит"
	var/t_breathe = "дышит"
	var/t_short = ""
	var/t_soaked = "промокшим"

	var/msg = "<span class='info'>*---------*<br>Это "

	if(skipface)
		t_He = "Они"
		t_he = "они"
		t_his = "их"
		t_u_nego = "У них"
		t_wear = "носят"
		t_hold = "держат"
		t_look = "выглядят"
		t_react = "реагируют"
		t_sleep = "спят"
		t_breathe = "дышат"
		t_short = "ы"
		t_soaked = "промокшими"

	msg += "<EM>[name]</EM>!<br>"

	//head
	if(head)
		if(head.blood_DNA)
			msg += "<span class='warning'>[t_He] [t_wear] на голове [bicon(head)] [head.dirt_description(null, ACCUSATIVE_CASE)]!</span><br>"
		else if(head.wet)
			msg += "<span class='wet'>[t_He] [t_wear] на голове [bicon(head)] [ANYMORPH(head, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(head, ACCUSATIVE_CASE)]!</span><br>"
		else
			msg += "[t_He] [t_wear] на голове [bicon(head)] [CASE(head, ACCUSATIVE_CASE)].<br>"

	//back
	if(back)
		if(back.blood_DNA)
			msg += "<span class='warning'>[t_He] [t_wear] на спине [bicon(back)] [back.dirt_description(null, ACCUSATIVE_CASE)].</span><br>"
		else if(back.wet)
			msg += "<span class='wet'>[t_He] [t_wear] на спине [bicon(back)] [ANYMORPH(back, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(back, ACCUSATIVE_CASE)].</span><br>"
		else
			msg += "[t_He] [t_wear] на спине [bicon(back)] [CASE(back, ACCUSATIVE_CASE)].<br>"

	//hand (err.. mouth!)
	if(!skipface && mouth && !(mouth.flags&ABSTRACT)) // Yesh, hide hand if face is obscured. Err, i mean mouth!
		if(mouth.blood_DNA)
			msg += "<span class='warning'>[t_He] [t_hold] в пасти [bicon(mouth)] [mouth.dirt_description(null, ACCUSATIVE_CASE)]!</span><br>"
		else if(mouth.wet)
			msg += "<span class='wet'>[t_He] [t_hold] в пасти [bicon(mouth)] [ANYMORPH(mouth, "мокрый", "мокрую", "мокрое", "мокрые")] [CASE(mouth, ACCUSATIVE_CASE)]!</span><br>"
		else
			msg += "[t_He] [t_hold] в пасти [bicon(mouth)] [CASE(mouth, ACCUSATIVE_CASE)].<br>"

	//handcuffed?
	if(handcuffed)
		if(istype(handcuffed, /obj/item/weapon/handcuffs/cable))
			msg += "<span class='warning'>[t_He] [bicon(handcuffed)] связан[t_short] кабельной стяжкой!</span><br>"
		else
			msg += "<span class='warning'>[t_He] [bicon(handcuffed)] в наручниках!</span><br>"

	//buckled
	if(buckled)
		msg += "<span class='warning'>[t_He] [bicon(buckled)] пристёгнут[t_short] к [CASE(buckled, DATIVE_CASE)]!</span><br>"

	//ID
	if(neck)
		msg += "[t_He] [t_wear] на шее [bicon(neck)] [CASE(neck, ACCUSATIVE_CASE)].<br>"

	var/distance = get_dist(user, src)
	if(isobserver(user) || user.stat == DEAD) // ghosts can see anything
		distance = 1

	if(stat == DEAD)
		if(distance <= 3)
			msg += "<span class='warning'>Похоже, [t_he] не [t_breathe].</span><br>"
	else
		msg += "<span class='warning'>"
		if(getBruteLoss())
			if(getBruteLoss() < 30)
				msg += "[t_u_nego] лёгкие ушибы.<br>"
			else
				msg += "<B>[t_u_nego] серьёзные ушибы!</B><br>"
		if(getFireLoss())
			if(getFireLoss() < 30)
				msg += "[t_u_nego] лёгкие ожоги.<br>"
			else
				msg += "<B>[t_u_nego] серьёзные ожоги!</B><br>"
		if(fire_stacks > 0)
			msg += "[t_He] покрыт[t_short] чем-то горючим.<br>"
		if(fire_stacks < 0)
			msg += "[t_He] [t_look] слегка [t_soaked].<br>"
		if(stat == UNCONSCIOUS)
			msg += "[t_He] не [t_react] на происходящее вокруг и, похоже, [t_sleep].<br>"
		msg += "</span>"

	if(ishuman(user) && user.stat == CONSCIOUS && distance <= 1)
		visible_message("[user] проверяет пульс у [src].")
		spawn(15)
			if(distance <= 1 && user && user.stat != UNCONSCIOUS)
				if(stat == DEAD)
					to_chat(user, "<span class='deadsay'>[t_u_nego] нет пульса[client ? "" : ", и [t_his] душа покинула тело"]...</span>")
				else
					to_chat(user, "<span class='deadsay'>[t_u_nego] есть пульс!</span>")

	if(w_class)
		msg += "Это существо [get_size_flavor()] размера.<br>"

	msg += "*---------*</span>"

	to_chat(user, msg)
