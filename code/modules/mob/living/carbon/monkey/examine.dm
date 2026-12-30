/mob/living/carbon/monkey/examine()
	set src in oview()

	if(!usr || !src)
		return
	if((usr.sdisabilities & BLIND || usr.blinded || usr.stat != CONSCIOUS) && !isobserver(usr))
		to_chat(usr, "<span class='notice'>Там что-то есть, но вы не можете это разглядеть.</span>")
		return

	var/msg = "<span class='info'>*---------*<br>Это [bicon(src)] <EM>[CASE(src, NOMINATIVE_CASE)]</EM>!<br>"

	if(handcuffed)
		msg += "Она [bicon(handcuffed)] в наручниках!<br>"
	if(wear_mask)
		msg += "У неё на голове [bicon(wear_mask)] [CASE(wear_mask, NOMINATIVE_CASE)].<br>"
	if(neck)
		msg += "У неё на шее [bicon(neck)] [CASE(neck, NOMINATIVE_CASE)].<br>"
	if(l_hand)
		msg += "Она держит в левой руке [bicon(l_hand)] [CASE(l_hand, ACCUSATIVE_CASE)].<br>"
	if(r_hand)
		msg += "Она держит в правой руке [bicon(r_hand)] [CASE(r_hand, ACCUSATIVE_CASE)].<br>"
	if(back)
		msg += "У неё на спине [bicon(back)] [CASE(back, NOMINATIVE_CASE)].<br>"
	if(stat == DEAD)
		msg += "<span class='deadsay'>Она обмякла и не подаёт признаков жизни.</span><br>"
	else
		msg += "<span class='warning'>"
		if(getBruteLoss())
			if(getBruteLoss() < 30)
				msg += "У неё лёгкие ушибы.<br>"
			else
				msg += "<B>У неё серьёзные ушибы!</B><br>"
		if(getFireLoss())
			if(getFireLoss() < 30)
				msg += "У неё лёгкие ожоги.<br>"
			else
				msg += "<B>У неё серьёзные ожоги!</B><br>"
		if(stat == UNCONSCIOUS)
			msg += "Она не реагирует на происходящее вокруг и, похоже, спит.<br>"
		msg += "</span>"

	if(w_class)
		msg += "Это существо [get_size_flavor()] размера.<br>"

	msg += "*---------*</span>"

	to_chat(usr, msg)
	return
