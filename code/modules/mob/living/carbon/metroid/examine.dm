/mob/living/carbon/slime/examine(mob/user)
	var/msg = "<span class='info'>*---------*<br>Это [bicon(src)] <EM>[CASE(src, NOMINATIVE_CASE)]</EM>!<br>"
	if(stat == DEAD)
		msg += "<span class='deadsay'>Он размяк и не реагирует.</span><br>"
	else
		if(getBruteLoss())
			msg += "<span class='warning'>"
			if(getBruteLoss() < 40)
				msg += "У него видно несколько дыр."
			else
				msg += "<B>У него серьёзные проколы и разрывы в теле.</B>"
			msg += "</span><br>"

		switch(powerlevel)
			if(2 to 3)
				msg += "Он слабо мерцает.<br>"
			if(4 to 5)
				msg += "Он слабо светится.<br>"
			if(6 to 9)
				msg += "<span class='warning'>Он ярко светится.</span><br>"
			if(10)
				msg += "<span class='warning'><B>Он горит очень ярким светом!</B></span><br>"

	if(w_class)
		msg += "Это существо [get_size_flavor()] размера.<br>"

	msg += "*---------*</span>"
	to_chat(user, msg)
