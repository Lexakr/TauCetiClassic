/datum/faction/gang
	name = "Super Duper Gang" // Its name will be cnhanged
	ID = F_FAMILIES
	cases = list("банда", "банды", "банде", "банду", "бандой", "банде")
	required_pref = ROLE_FAMILIES

	initroletype = /datum/role/gangster/leader
	roletype = /datum/role/gangster

	min_roles = 1
	max_roles = 2

	/// The number of family members more that a family may have over other active families. Can be set externally; used internally.
	var/gang_balance_cap = 5
	/// The abbreviation of this family.
	var/gang_id = "LLJK"
	/// Contains all graffiti created by gang
	var/list/gang_tags = list()
	/// The list of clothes that are acceptable to show allegiance to this family.
	var/list/acceptable_clothes = list()
	/// The list of clothes that are given to family members upon induction into the family.
	var/list/free_clothes = list()
	/// Each gang has its own type of objective
	var/gang_objective_type
	/// Used for gun dealers
	var/help_sent = FALSE

/datum/faction/gang/New()
	logo_state = gang_id
	..()

/datum/faction/gang/forgeObjectives()
	. = ..()
	AppendObjective(/datum/objective/gang/points)
	AppendObjective(gang_objective_type)
	AppendObjective(/datum/objective/gang/steal_lowrisk)

/datum/faction/gang/custom_result()
	var/alive_gangsters = 0
	var/alive_cops = 0
	for(var/datum/role/gangster/G in members)
		if(!ishuman(G.antag.current))
			continue
		var/mob/living/carbon/human/H = G.antag.current
		if(H.stat != CONSCIOUS)
			continue
		alive_gangsters++
	var/datum/faction/cops/C = find_faction_by_type(/datum/faction/cops)
	for(var/datum/role/cop/cop in C.members)
		if(!ishuman(cop.antag.current)) // always returns false
			continue
		var/mob/living/carbon/human/H = cop.antag.current
		if(H.stat != CONSCIOUS)
			continue
		alive_cops++
	if(alive_gangsters > alive_cops)
		return "<span class='green'>Банда смогла выжить</span>"
	return "<span class='red'>НаноТрейзен уничтожила банду</span>"

/datum/faction/gang/GetScoreboard()
	. = ..()
	. += "Очки: [round(points)]"

/datum/faction/gang/AdminPanelEntry()
	. = ..()
	. += "<br>Очки: [points]"
	. += "<br>Граффити: [gang_tags.len]"

/// Adds points to the points var.
/datum/faction/gang/proc/adjust_points(points_to_adjust)
	points += points_to_adjust

/datum/faction/gang/red
	name = "San Fierro Triad"
	cases = list("Триада Сан-Фиерро", "Триады Сан-Фиерро", "Триаде Сан-Фиерро", "Триаду Сан-Фиерро", "Триадой Сан-Фиерро", "Триаде Сан-Фиерро")
	gang_id = "SFT"
	acceptable_clothes = list(/obj/item/clothing/head/soft/red,
							/obj/item/clothing/mask/scarf/red,
							/obj/item/clothing/suit/jacket/letterman_red,
							/obj/item/clothing/under/color/red,
							/obj/item/clothing/mask/bandana/red,
							/obj/item/clothing/under/suit_jacket/red)
	free_clothes = list(/obj/item/clothing/suit/jacket/letterman_red,
						/obj/item/clothing/under/color/red,
						/obj/item/toy/crayon/spraycan)
	gang_objective_type = /datum/objective/gang/kill_undercover_cops

/datum/faction/gang/purple
	name = "Ballas"
	cases = list("Балласы", "Балласов", "Балласам", "Балласов", "Балласами", "Балласах")
	gang_id = "B"
	acceptable_clothes = list(/obj/item/clothing/head/soft/purple,
							/obj/item/clothing/under/lightpurple,
							/obj/item/clothing/mask/scarf/violet,
							/obj/item/clothing/gloves/purple,
							/obj/item/clothing/mask/bandana/skull,
							/obj/item/clothing/under/color/pink)

	free_clothes = list(/obj/item/clothing/under/lightpurple,
						/obj/item/clothing/gloves/purple,
						/obj/item/toy/crayon/spraycan)
	gang_objective_type = /datum/objective/gang/protect_security

/datum/faction/gang/green
	name = "Grove Street Families"
	cases = list("Семьи Гроув-Стрит", "Семей Гроув-Стрит", "Семьям Гроув-Стрит", "Семьи Гроув-Стрит", "Семьями Гроув-Стрит", "Семьях Гроув-Стрит")
	gang_id = "GSF"
	acceptable_clothes = list(/obj/item/clothing/head/soft/green,
							/obj/item/clothing/under/lightgreen,
							/obj/item/clothing/mask/scarf/green,
							/obj/item/clothing/suit/poncho/green,
							/obj/item/clothing/mask/bandana/green)
	free_clothes = list(/obj/item/clothing/mask/bandana/green,
						/obj/item/clothing/under/lightgreen,
						/obj/item/toy/crayon/spraycan)
	gang_objective_type = /datum/objective/gang/capture_station

/datum/faction/gang/russian_mafia
	name = "Russian Mafia"
	cases = list("Русская мафия", "Русской мафии", "Русской мафии", "Русскую мафию", "Русской мафией", "Русской мафии")
	gang_id = "RM"
	acceptable_clothes = list(/obj/item/clothing/head/soft/red,
							/obj/item/clothing/mask/scarf/red,
							/obj/item/clothing/suit/jacket,
							/obj/item/clothing/under/suit_jacket/rouge,
							/obj/item/clothing/head/ushanka)
	free_clothes = list(/obj/item/clothing/head/ushanka,
						/obj/item/clothing/suit/jacket,
						/obj/item/clothing/under/suit_jacket/rouge,
						/obj/item/toy/crayon/spraycan)
	gang_objective_type = /datum/objective/gang/save_bottle

/datum/faction/gang/italian_mob
	name = "Italian Mob"
	cases = list("Итальянская мафия", "Итальянской мафии", "Итальянской мафии", "Итальянскую мафию", "Итальянской мафией", "Итальянской мафии")
	gang_id = "IM"
	acceptable_clothes = list(/obj/item/clothing/under/mafia,
							/obj/item/clothing/head/fedora,
							/obj/item/clothing/mask/scarf/green,
							/obj/item/clothing/mask/bandana/green)
	free_clothes = list(/obj/item/clothing/head/fedora,
						/obj/item/clothing/under/mafia,
						/obj/item/toy/crayon/spraycan)
	gang_objective_type = /datum/objective/gang/church_tradition

/datum/faction/gang/tunnel_snakes
	name = "Tunnel Snakes"
	cases = list("Туннельные змеи", "Туннельных змей", "Туннельным змеям", "Туннельных змей", "Туннельными змеями", "Туннельных змеях")
	gang_id = "TS"
	acceptable_clothes = list(/obj/item/clothing/under/pants/classicjeans,
							/obj/item/clothing/suit/jacket,
							/obj/item/clothing/mask/bandana/skull)
	free_clothes = list(/obj/item/clothing/suit/jacket,
						/obj/item/clothing/under/pants/classicjeans,
						/obj/item/toy/crayon/spraycan)
	gang_objective_type = /datum/objective/gang/tunnel_snake

/datum/faction/gang/vagos
	name = "Los Santos Vagos"
	cases = list("Лос-Сантос Вагос", "Лос-Сантос Вагос", "Лос-Сантос Вагос", "Лос-Сантос Вагос", "Лос-Сантос Вагос", "Лос-Сантос Вагос")
	gang_id = "LSV"
	acceptable_clothes = list(/obj/item/clothing/head/soft/yellow,
							/obj/item/clothing/under/color/yellow,
							/obj/item/clothing/mask/scarf/yellow,
							/obj/item/clothing/mask/bandana/gold)
	free_clothes = list(/obj/item/clothing/mask/bandana/gold,
						/obj/item/clothing/under/color/yellow,
						/obj/item/toy/crayon/spraycan)
	gang_objective_type = /datum/objective/gang/rob_nt

/datum/faction/gang/henchmen
	name = "Monarch Crew"
	cases = list("Команда Монарха", "Команды Монарха", "Команде Монарха", "Команду Монарха", "Командой Монарха", "Команде Монарха")
	gang_id = "HENCH"
	acceptable_clothes = list(/obj/item/clothing/head/soft/yellow,
							/obj/item/clothing/under/henchmen,
							/obj/item/clothing/mask/scarf/yellow,
							/obj/item/clothing/mask/bandana/gold,
							/obj/item/weapon/storage/backpack/henchmen)
	free_clothes = list(/obj/item/weapon/storage/backpack/henchmen,
						/obj/item/clothing/under/henchmen,
						/obj/item/toy/crayon/spraycan)
	gang_objective_type = /datum/objective/target/assassinate/kill_head

/datum/faction/gang/yakuza
	name = "Tojo Clan"
	cases = list("Клан Тодзё", "Клана Тодзё", "Клану Тодзё", "Клан Тодзё", "Кланом Тодзё", "Клане Тодзё")
	gang_id = "YAK"
	acceptable_clothes = list(/obj/item/clothing/head/soft/yellow,
							/obj/item/clothing/under/yakuza,
							/obj/item/clothing/shoes/yakuza,
							/obj/item/clothing/mask/scarf/yellow,
							/obj/item/clothing/mask/bandana/gold,
							/obj/item/clothing/suit/jacket/leather)
	free_clothes = list(/obj/item/clothing/under/yakuza,
						/obj/item/clothing/shoes/yakuza,
						/obj/item/clothing/suit/jacket/leather,
						/obj/item/toy/crayon/spraycan)
	gang_objective_type = /datum/objective/save_station/gang

/datum/faction/gang/jackbros
	name = "Jack Bros"
	cases = list("Братья Джек", "Братьев Джек", "Братьям Джек", "Братьев Джек", "Братьями Джек", "Братьях Джек")
	gang_id = "JB"
	acceptable_clothes = list(/obj/item/clothing/head/soft/blue,
							/obj/item/clothing/under/jackbros,
							/obj/item/clothing/shoes/jackbros,
							/obj/item/clothing/head/jackbros,
							/obj/item/clothing/mask/bandana/blue)
	free_clothes = list(/obj/item/clothing/under/jackbros,
						/obj/item/clothing/shoes/jackbros,
						/obj/item/clothing/head/jackbros,
						/obj/item/toy/crayon/spraycan)
	gang_objective_type = /datum/objective/gang/become_captain

/datum/faction/gang/dutch
	name = "Dutch van der Linde's Gang"
	cases = list("Банда Датча ван дер Линде", "Банды Датча ван дер Линде", "Банде Датча ван дер Линде", "Банду Датча ван дер Линде", "Бандой Датча ван дер Линде", "Банде Датча ван дер Линде")
	gang_id = "VDL"
	acceptable_clothes = list(/obj/item/clothing/head/soft/sec/corp,
							/obj/item/clothing/under/dutch,
							/obj/item/clothing/suit/dutch,
							/obj/item/clothing/head/bowler,
							/obj/item/clothing/mask/bandana/black)
	free_clothes = list(/obj/item/clothing/under/dutch,
						/obj/item/clothing/head/bowler,
						/obj/item/clothing/suit/dutch,
						/obj/item/toy/crayon/spraycan)
	gang_objective_type = /datum/objective/gang/steal_gold
