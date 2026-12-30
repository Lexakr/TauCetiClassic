/mob/living/silicon/pai/say(msg)
	if(silence_time)
		to_chat(src, "<font color='green'>Цепи связи ещё не инициализированы.</font>")
	else
		..(msg)
