/mob/living/silicon/ai/examine(mob/user)
	var/msg = "<span class='info'>*---------*<br>Это [bicon(src)] <EM>[src]</EM>!<br>"
	if(stat == DEAD)
		msg += "<span class='deadsay'>Кажется, он отключён.</span><br>"
	else
		msg += "<span class='warning'>"
		if(getBruteLoss())
			if(getBruteLoss() < 30)
				msg += "Он выглядит слегка помятым.<br>"
			else
				msg += "<B>Он выглядит сильно помятым!</B><br>"
		if(getFireLoss())
			if(getFireLoss() < 30)
				msg += "Он выглядит слегка обугленным.<br>"
			else
				msg += "<B>Его корпус расплавлен и деформирован от жара!</B><br>"

		if(stat == UNCONSCIOUS)
			msg += "Он не отвечает и выводит текст: \"RUNTIME: Sensory Overload, stack 26/3\".<br>"
		msg += "</span>"
	msg += "*---------*</span>"

	to_chat(user, msg)

	..()
