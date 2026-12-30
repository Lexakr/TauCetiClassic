/datum/department/engineering
	title = DEP_ENGINEERING
	ru_title = "Инженерный отдел"
	cases = list("инженерный отдел", "инженерного отдела", "инженерному отделу", "инженерный отдел", "инженерным отделом", "инженерном отделе")
	head = JOB_CHIEF_ENGINEER
	order = 4
	color = "#ffd699"

/datum/job/chief_engineer
	title = JOB_CHIEF_ENGINEER
	ru_title = "Главный инженер"
	cases = list("главный инженер", "главного инженера", "главному инженеру", "главного инженера", "главным инженером", "главном инженере")
	departments = list(DEP_ENGINEERING, DEP_COMMAND)
	order = CREW_INTEND_HEADS(4)
	total_positions = 1
	spawn_positions = 1
	supervisors = "Капитану"
	selection_color = "#ffeeaa"
	idtype = /obj/item/weapon/card/id/engGold
	req_admin_notify = 1
	access = list(
		access_engine, access_engine_equip, access_tech_storage, access_maint_tunnels,
		access_teleporter, access_external_airlocks, access_atmospherics, access_emergency_storage, access_eva,
		access_heads, access_construction, access_sec_doors, access_minisat,
		access_ce, access_RC_announce, access_keycard_auth, access_tcomsat, access_ai_upload, access_engineering_lobby
	)
	salary = 250
	minimal_player_age = 7
	minimal_player_ingame_minutes = 2400
	outfit = /datum/outfit/job/chief_engineer
	skillsets = list("Chief Engineer" = /datum/skillset/ce)
	/*
		HEY YOU!
		ANY TIME YOU TOUCH THIS, PLEASE CONSIDER GOING TO preferences_savefile.dm
		AND BUMPING UP THE SAVEFILE_VERSION_MAX, AND SAVEFILE_VERSION_SPECIES_JOBS
		~Luduk
	*/
	restricted_species = list(TAJARAN, VOX, DIONA)

/datum/job/engineer
	title = JOB_ENGINEER
	ru_title = "Станционный инженер"
	cases = list("станционный инженер", "станционного инженера", "станционному инженеру", "станционного инженера", "станционным инженером", "станционном инженере")
	departments = list(DEP_ENGINEERING)
	order = CREW_INTEND_EMPLOYEE(1)
	total_positions = 5
	spawn_positions = 5
	supervisors = "Главному инженеру"
	selection_color = "#fff5cc"
	idtype = /obj/item/weapon/card/id/eng
	access = list(access_engine, access_engine_equip, access_tech_storage, access_maint_tunnels, access_external_airlocks, access_construction, access_engineering_lobby)
	alt_titles = list("Maintenance Technician","Engine Technician","Electrician")
	outfit = /datum/outfit/job/engineer
	skillsets = list("Station Engineer" = /datum/skillset/engineer)
	salary = 160
	minimal_player_age = 3
	minimal_player_ingame_minutes = 540

/datum/job/atmos
	title = JOB_ATMOS
	ru_title = "Атмосферный техник"
	cases = list("атмосферный техник", "атмосферного техника", "атмосферному технику", "атмосферного техника", "атмосферным техником", "атмосферном технике")
	departments = list(DEP_ENGINEERING)
	order = CREW_INTEND_EMPLOYEE(2)
	total_positions = 3
	spawn_positions = 2
	supervisors = "Главному инженеру"
	selection_color = "#fff5cc"
	idtype = /obj/item/weapon/card/id/eng
	access = list(access_atmospherics, access_maint_tunnels, access_emergency_storage, access_construction, access_external_airlocks, access_engineering_lobby)
	salary = 160
	minimal_player_age = 3
	minimal_player_ingame_minutes = 600
	outfit = /datum/outfit/job/atmos
	skillsets = list("Atmospheric Technician" = /datum/skillset/atmostech)

/datum/job/technical_assistant
	title = JOB_TECHNICAL_ASSISTANT
	ru_title = "Технический ассистент"
	cases = list("технический ассистент", "технического ассистента", "техническому ассистенту", "технического ассистента", "техническим ассистентом", "техническом ассистенте")
	departments = list(DEP_ENGINEERING)
	order = CREW_INTEND_ASSIST(1)
	total_positions = 3
	spawn_positions = 3
	supervisors = "Главному инженеру"
	selection_color = "#fff5cc"
	idtype = /obj/item/weapon/card/id/eng
	access = list(access_engineering_lobby, access_construction, access_maint_tunnels)
	salary = 50
	outfit = /datum/outfit/job/technical_assistant
	skillsets = list("Technical Assistant" = /datum/skillset/technicassistant)

/proc/get_airlock_wires_identification()
	var/list/wire_list = same_wires[/obj/machinery/door/airlock]
	var/static/list/wire_color_names = list(
		"red" = "Красный",
		"blue" = "Синий",
		"green" = "Зелёный",
		"white" = "Белый",
		"orange" = "Оранжевый",
		"brown" = "Коричневый",
		"gold" = "Золотой",
		"grey" = "Серый",
		"cyan" = "Голубой",
		"lime" = "Лаймовый",
		"purple" = "Фиолетовый",
		"pink" = "Розовый",
		"crimson" = "Малиновый",
		"magenta" = "Пурпурный",
		"silver" = "Серебристый",
		"violet" = "Сиреневый",
		"yellow" = "Жёлтый",
	)
	var/list/wire_functions_list = list(
		"[AIRLOCK_WIRE_IDSCAN]"      = "сканирование ID-карт",
		"[AIRLOCK_WIRE_MAIN_POWER1]" = "основное питание",
		"[AIRLOCK_WIRE_MAIN_POWER2]" = "резервное питание",
		"[AIRLOCK_WIRE_DOOR_BOLTS]"  = "болты шлюза",
		"[AIRLOCK_WIRE_OPEN_DOOR]"   = "открытие шлюза",
		"[AIRLOCK_WIRE_AI_CONTROL]"  = "управление ИИ",
		"[AIRLOCK_WIRE_ELECTRIFY]"   = "электризация",
		"[AIRLOCK_WIRE_SAFETY]"      = "защита шлюза",
		"[AIRLOCK_WIRE_SPEED]"       = "механизм скорости",
		"[AIRLOCK_WIRE_LIGHT]"       = "подсветка болтов",
		"[AIRLOCK_WIRE_UNRES_SIDE]"  = "стороны свободного доступа"
	)

	var/info = ""

	for(var/wire in wire_list)
		var/current_wire_index = wire_list[wire]
		var/current_wire_function = wire_functions_list["[current_wire_index]"]

		if(current_wire_function)
			var/wire_name = wire_color_names[wire] || capitalize(wire)
			info += "[wire_name] провод — [current_wire_function].<br>"

	return info
