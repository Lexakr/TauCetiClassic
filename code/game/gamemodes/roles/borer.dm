/datum/role/borer
	name = BORER
	id = BORER
	disallow_job = TRUE

	logo_state = "borer-logo"

/datum/role/borer/Greet(greeting, custom)
	. = ..()
	to_chat(antag.current, "Используйте способность Infest (Заразить), чтобы заползти в ухо носителя и слиться с его мозгом.")
	to_chat(antag.current, "Вы можете перехватывать контроль лишь временно и с риском навредить носителю, поэтому будьте осторожны и хитры; носитель может помогать вам, чем сможет.")
	to_chat(antag.current, "Для общения с другими борерами используйте префикс ;")

/datum/role/borer/forgeObjectives()
	if(!..())
		return FALSE
	AppendObjective(/datum/objective/borer_survive)
	AppendObjective(/datum/objective/borer_reproduce)
	AppendObjective(/datum/objective/escape)
	return TRUE
