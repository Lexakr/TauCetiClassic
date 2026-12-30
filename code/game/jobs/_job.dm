/datum/job
	// The name of the job, used for preferences, bans and more. Make sure you know what you're doing before changing this.
	var/title
	// Localized Russian display title for UI, manifests, ID cards, etc. (does not replace var/title)
	var/ru_title = null
	// Departments this job is belongs to
	var/list/departments

	// order in department manifests/etc.
	var/order = CREW_INTEND_UNDEFINED

	var/list/access = list()

	//How many players can be this job
	var/total_positions = 0

	//How many players can spawn in as this job
	var/spawn_positions = 0

	// total_positions override by map
	var/map_total_positions
	// spawn_positions override by map
	var/map_spawn_positions

	//How many players have this job
	var/current_positions = 0

	//Supervisors, who this person answers to directly
	var/supervisors = ""

	//Sellection screen color
	var/selection_color = "#ffffff"

	//the type of the ID the player will have
	var/idtype = /obj/item/weapon/card/id

	//List of alternate titles, if any. outfits as assoc values.
	var/list/alt_titles

	//If this is set to 1, a text is printed to the player when jobs are assigned, telling him that he should let admins know that he has to disconnect.
	var/req_admin_notify

	//If you have use_age_restriction_for_jobs config option enabled and the database set up, this option will add a requirement for players to be at least minimal_player_age days old. (meaning they first signed in at least that many days before.)
	var/minimal_player_age = 0

	var/outfit = null

	var/list/skillsets

	//If you have use_age_restriction_for_jobs config option enabled and the database set up, this option will add a requirement for players to be at least minimal_player_ingame_minutes ingame minutes old. (meaning they must play a game.)
	var/minimal_player_ingame_minutes = 0

	//Should we spawn and give him his selected loadout items
	var/give_loadout_items = TRUE

	var/salary = 0
	//salary ratio - for global salary changes
	var/salary_ratio = 1
	// Some jobs don't have a salary but still would like to eat roundstart. They have some starting money.
	var/starting_money = 0

	/*
		HEY YOU!
		ANY TIME YOU TOUCH THIS, PLEASE CONSIDER GOING TO preferences_savefile.dm
		AND BUMPING UP THE SAVEFILE_VERSION_MAX, AND SAVEFILE_VERSION_SPECIES_JOBS
		~Luduk
	*/
	/// Species that can not be this job.
	var/list/restricted_species = list()
	/// Species flags that can not do this job.
	var/list/restricted_species_flags = list()

	// What movesets does this job grant.
	var/list/moveset_types

	// Which department stocks this job has on arrival.
	var/list/department_stocks

	var/quota = QUOTA_NEUTRAL

/*/datum/job/New()
	world.log << "Creating [src.type] : [src.title]"
	..()*/

/datum/job/proc/post_equip(mob/living/carbon/human/H, visualsOnly = FALSE)
	return

/datum/job/proc/equip(mob/living/carbon/human/H, visualsOnly = FALSE, alt_title)
	if(!H)
		return FALSE

	var/outfit_type = get_outfit(H, alt_title)
	if(outfit_type)
		H.equipOutfit(outfit_type, visualsOnly)

	for(var/moveset in moveset_types)
		H.add_moveset(new moveset(), MOVESET_JOB)

	if (H.mind)
		H.mind.skills.add_available_skillset(get_skillset(H))
		H.mind.skills.maximize_active_skills()

	post_equip(H, visualsOnly)
	return TRUE

/datum/job/proc/get_outfit(mob/living/carbon/human/H, alt_title)
	if(H.mind)
		if(alt_titles && H.mind.role_alt_title)
			return alt_titles[H.mind.role_alt_title] || outfit
	if(alt_title && alt_titles)
		return alt_titles[alt_title] || outfit
	return outfit

/datum/job/proc/get_access()
	return access.Copy()

//If the configuration option is set to require players to be logged as old enough to play certain jobs, then this proc checks that they are, otherwise it just returns 1
/datum/job/proc/player_old_enough(client/C)
	if(config.use_ingame_minutes_restriction_for_jobs)
		if(available_in_real_minutes(C) == 0)
			return 1	//Available in 0 minutes = available right now = player is old enough to play.
	else
		if(available_in_days(C) == 0)
			return 1	//Available in 0 days = available right now = player is old enough to play.
	return 0

/datum/job/proc/is_species_permitted(species)
	if(!config.use_alien_job_restriction)
		return TRUE
	if(species in restricted_species)
		return FALSE

	var/datum/species/S = all_species[species]
	if(S && special_species_check(S))
		for(var/flag in restricted_species_flags)
			if(S.flags[flag] == restricted_species_flags[flag])
				return FALSE

		return TRUE

	return FALSE

/// Return TRUE to allow the species S to be this job.
/datum/job/proc/special_species_check(datum/species/S)
	return TRUE

/datum/job/proc/available_in_days(client/C)
	if(!C)
		return 0
	if(!config.use_age_restriction_for_jobs)
		return 0
	if(!isnum(C.player_age))
		return 0 //This is only a number if the db connection is established, otherwise it is text: "Requires database", meaning these restrictions cannot be enforced
	if(!isnum(minimal_player_age))
		return 0

	return max(0, minimal_player_age - C.player_age)

/datum/job/proc/available_in_real_minutes(client/C)
	if(!C)
		return 0
	if(C.holder || C.deadmin_holder)
		return 0
	if(!config.use_age_restriction_for_jobs)
		return 0
	if(!isnum(C.player_ingame_age))
		return 0
	if(!isnum(minimal_player_ingame_minutes))
		return 0

	return max(0, minimal_player_ingame_minutes - C.player_ingame_age)

//Not sure where to put this proc, lets leave it here for now.
/proc/role_available_in_minutes(mob/M, role)
	if(!M || !istype(M) || !M.ckey)
		return 0
	var/client/C = M.client
	if(!C)
		return 0
	if(C.holder || C.deadmin_holder)
		return 0
	if(!config.use_age_restriction_for_jobs)
		return 0
	if(!config.use_ingame_minutes_restriction_for_jobs)
		return 0
	if(!isnum(C.player_ingame_age))
		return 0
	if(!(role in roles_ingame_minute_unlock))
		return 0

	return max(0, roles_ingame_minute_unlock[role] - C.player_ingame_age)

/datum/job/proc/is_position_available()
	return (current_positions < total_positions) || (total_positions == -1)

/datum/job/proc/map_check()
	return TRUE

/datum/job/proc/get_skillset(mob/living/carbon/human/H)
	if(alt_titles && H.mind.role_alt_title)
		return skillsets[H.mind.role_alt_title] || skillsets[title]
	return skillsets[title]

/datum/job/get_ru_name(case_id = NOMINATIVE_CASE)
	if(case_id >= NOMINATIVE_CASE && length(cases) >= case_id && cases[case_id])
		return cases[case_id]
	return ru_title || title || "[src]"

/proc/job_ru_title(title)
	if(!title)
		return ""
	var/datum/job/J
	if(istext(title))
		J = SSjob?.name_occupations?[title]
	if(J)
		if(J.ru_title)
			return J.ru_title
		if(length(J.cases) >= NOMINATIVE_CASE && J.cases[NOMINATIVE_CASE])
			return capitalize(J.cases[NOMINATIVE_CASE])
		return J.title || "[title]"
	if(istext(title))
		var/static/list/alt_ru_titles = list(
			"Cook" = "Повар",
			"Hydroponicist" = "Гидропонист",
			"Stylist" = "Стилист",
			"Counselor" = "Духовный наставник",
			"Test Subject" = "Подопытный",
			"Lawyer" = "Адвокат",
			"Private Eye" = "Частный детектив",
			"Journalist" = "Журналист",
			"Waiter" = "Официант",
			"Vice Officer" = "Офицер нравов",
			"Paranormal Investigator" = "Исследователь паранормального",
			"Mecha Operator" = "Оператор меха",
			"Maintenance Technician" = "Техник обслуживания",
			"Engine Technician" = "Техник двигателя",
			"Electrician" = "Электрик",
			"Surgeon" = "Хирург",
			"Nurse" = "Медработник",
			"Pharmacist" = "Фармацевт",
			"Pathologist" = "Патологоанатом",
			"Microbiologist" = "Микробиолог",
			"Psychologist" = "Психолог",
			"Phoron Researcher" = "Исследователь форона",
			"Biomechanical Engineer" = "Инженер-биомеханик",
			"Mechatronic Engineer" = "Инженер-мехатроник",
			"Android" = "Андроид",
			"Robot" = "Робот",
		)
		if(alt_ru_titles[title])
			return alt_ru_titles[title]
	return "[title]"

/proc/job_case(title, case_id = NOMINATIVE_CASE)
	if(!title)
		return ""
	var/datum/job/J
	if(istext(title))
		J = SSjob?.name_occupations?[title]
	if(J)
		return J.get_ru_name(case_id)
	if(istext(title) && case_id >= NOMINATIVE_CASE && case_id <= PREPOSITIONAL_CASE)
		var/static/list/alt_ru_cases = list(
			"Cook" = list("повар", "повара", "повару", "повара", "поваром", "поваре"),
			"Hydroponicist" = list("гидропонист", "гидропониста", "гидропонисту", "гидропониста", "гидропонистом", "гидропонисте"),
			"Stylist" = list("стилист", "стилиста", "стилисту", "стилиста", "стилистом", "стилисте"),
			"Counselor" = list("духовный наставник", "духовного наставника", "духовному наставнику", "духовного наставника", "духовным наставником", "духовном наставнике"),
			"Test Subject" = list("подопытный", "подопытного", "подопытному", "подопытного", "подопытным", "подопытном"),
			"Lawyer" = list("адвокат", "адвоката", "адвокату", "адвоката", "адвокатом", "адвокате"),
			"Private Eye" = list("частный детектив", "частного детектива", "частному детективу", "частного детектива", "частным детективом", "частном детективе"),
			"Journalist" = list("журналист", "журналиста", "журналисту", "журналиста", "журналистом", "журналисте"),
			"Waiter" = list("официант", "официанта", "официанту", "официанта", "официантом", "официанте"),
			"Vice Officer" = list("офицер нравов", "офицера нравов", "офицеру нравов", "офицера нравов", "офицером нравов", "офицере нравов"),
			"Paranormal Investigator" = list("исследователь паранормального", "исследователя паранормального", "исследователю паранормального", "исследователя паранормального", "исследователем паранормального", "исследователе паранормального"),
			"Mecha Operator" = list("оператор меха", "оператора меха", "оператору меха", "оператора меха", "оператором меха", "операторе меха"),
			"Maintenance Technician" = list("техник обслуживания", "техника обслуживания", "технику обслуживания", "техника обслуживания", "техником обслуживания", "технике обслуживания"),
			"Engine Technician" = list("техник двигателя", "техника двигателя", "технику двигателя", "техника двигателя", "техником двигателя", "технике двигателя"),
			"Electrician" = list("электрик", "электрика", "электрику", "электрика", "электриком", "электрике"),
			"Surgeon" = list("хирург", "хирурга", "хирургу", "хирурга", "хирургом", "хирурге"),
			"Nurse" = list("медработник", "медработника", "медработнику", "медработника", "медработником", "медработнике"),
			"Pharmacist" = list("фармацевт", "фармацевта", "фармацевту", "фармацевта", "фармацевтом", "фармацевте"),
			"Pathologist" = list("патологоанатом", "патологоанатома", "патологоанатому", "патологоанатома", "патологоанатомом", "патологоанатоме"),
			"Microbiologist" = list("микробиолог", "микробиолога", "микробиологу", "микробиолога", "микробиологом", "микробиологе"),
			"Psychologist" = list("психолог", "психолога", "психологу", "психолога", "психологом", "психологе"),
			"Phoron Researcher" = list("исследователь форона", "исследователя форона", "исследователю форона", "исследователя форона", "исследователем форона", "исследователе форона"),
			"Biomechanical Engineer" = list("инженер-биомеханик", "инженера-биомеханика", "инженеру-биомеханику", "инженера-биомеханика", "инженером-биомехаником", "инженере-биомеханике"),
			"Mechatronic Engineer" = list("инженер-мехатроник", "инженера-мехатроника", "инженеру-мехатронику", "инженера-мехатроника", "инженером-мехатроником", "инженере-мехатронике"),
			"Android" = list("андроид", "андроида", "андроиду", "андроида", "андроидом", "андроиде"),
			"Robot" = list("робот", "робота", "роботу", "робота", "роботом", "роботе"),
		)
		var/list/alt_forms = alt_ru_cases[title]
		if(length(alt_forms) >= case_id && alt_forms[case_id])
			return alt_forms[case_id]
	return "[title]"
