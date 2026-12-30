/mob/living/silicon/robot/examine(mob/user)
	var/msg = "<span class='info'>*---------*<br>Это [bicon(src)] <EM>[src]</EM>[custom_name ? ", [modtype] [braintype]" : ""]!<br>"
	msg += "<span class='warning'>"
	if(getBruteLoss())
		if(getBruteLoss() < maxHealth * 0.375)
			msg += "Он выглядит слегка помятым.<br>"
		else
			msg += "<B>Он выглядит сильно помятым!</B><br>"
	if(getFireLoss())
		if(getFireLoss() < maxHealth * 0.375)
			msg += "Он выглядит слегка обугленным.<br>"
		else
			msg += "<B>Он сильно обгорел и деформирован от жара!</B><br>"
	msg += "</span>"

	if(opened)
		msg += "<span class='warning'>Его панель открыта, и батарея [cell ? "установлена" : "отсутствует"].</span><br>"
	else
		msg += "Его панель закрыта.<br>"

	if(!has_power)
		msg += "<span class='warning'>Похоже, он работает от резервного питания.</span><br>"

	if(fire_stacks > 0)
		msg += "Он покрыт чем-то горючим.<br>"
	if(fire_stacks < 0)
		msg += "Он выглядит слегка промокшим.<br>"

	switch(stat)
		if(CONSCIOUS)
			if(!client)
				msg += "Похоже, он находится в режиме ожидания.<br>" //afk
		if(UNCONSCIOUS)
			msg += "<span class='warning'>Похоже, он не отвечает.</span><br>"
		if(DEAD)
			msg += "<span class='deadsay'>Он выглядит полностью не подлежащим восстановлению.</span><br>"

	if(w_class)
		msg += "Это существо [get_size_flavor()] размера.<br>"

	msg += "*---------*</span>"

	var/flavor = print_flavor_text()
	if(flavor)
		msg += "<br>[flavor]<br>"

	if(pose)
		if(findtext(pose, ".", -1) == 0 && findtext(pose, "!", -1) == 0 && findtext(pose, "?", -1) == 0)
			pose = addtext(pose, ".") //Makes sure all emotes end with a period.
		msg += "<br>Он [pose]"

	to_chat(user, msg)

	..()
