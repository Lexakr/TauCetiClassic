/datum/event/space_ninja/start()
	if(!length(landmarks_list["ninja"]))
		kill()
		return

	create_spawner(/datum/spawner/ninja_event)

/*
Also a dynamic ninja mission generator.
I decided to scrap round-specific objectives since keeping track of them would require some form of tracking.
When I already created about 4 new objectives, this doesn't seem terribly important or needed.
*/
/proc/space_ninja_arrival(assign_key = null, assign_mission = null)

	var/ninja_key = null
	var/mob/candidate_mob
	var/list/candidates = list()

	if(assign_key)
		ninja_key = assign_key
		for(var/mob/M in player_list)
			if((M.key == ninja_key || M.ckey == ninja_key) && M.client)
				candidates += M
				break
		if(!candidates.len)
			to_chat(usr, "<span class='warning'>[assign_key]'s mob not found</span>")
			return
		candidates = pollCandidates("У Клана Паука есть особое задание для ВАС! Хотите сыграть за космического ниндзя?", ROLE_NINJA, ROLE_NINJA, group = candidates)
		if(!candidates.len)
			to_chat(usr, "<span class='warning'>The ninja ([assign_key]) did not accept the role in time</span>")
			return
	else
		candidates = pollGhostCandidates("У Клана Паука есть задание для настоящего космического ниндзя. Хотите сыграть эту роль?", ROLE_NINJA, ROLE_NINJA)
		if(!candidates.len)
			message_admins("Candidates for Space Ninja not found. Shutting down.")
			return
		candidates = shuffle(candidates)//Incorporating Donkie's list shuffle
		candidate_mob = pick(candidates)
		ninja_key = candidate_mob.ckey

	//Here we pick a location and spawn the ninja.
	var/turf/spawn_loc = pick_landmarked_location("ninja")
	if(!spawn_loc)
		spawn_loc = get_turf(latejoin)

	//The ninja will be created on the right spawn point or at late join.
	var/mob/living/carbon/human/new_ninja = create_space_ninja(spawn_loc)
	new_ninja.key = ninja_key

	var/datum/faction/ninja/N = create_uniq_faction(/datum/faction/ninja)
	add_faction_member(N, new_ninja, FALSE)

	message_admins("[new_ninja] has spawned at [COORD(new_ninja)] [ADMIN_JMP(new_ninja)] [ADMIN_FLW(new_ninja)].")

	if(assign_mission)
		new_ninja.mind.store_memory("<B>Миссия:</B> <span class='warning'>[assign_mission].</span><br>")
		to_chat(new_ninja, "<span class='notice'><br>Вы — элитный наёмный убийца Клана Паука, [new_ninja.real_name]. Грозный <span class='warning'><B>КОСМИЧЕСКИЙ НИНДЗЯ</B></span>! Благодаря наноусиленной киберброне в вашем распоряжении множество способностей. Помните о своих тренировках!<br>Ваша текущая миссия: <span class='warning'><B>[assign_mission]</B></span></span>")
	else
		set_ninja_objectives(new_ninja)

	return TRUE



/*
 *  DYNAMIC NINJA MISSION GENERATOR.
 */
#define NT_SIDE  "НаноТрейзен"
#define SYNDICATE_SIDE   "Синдикат"
#define SYNDICATE_ENEMIES_LIST 1
#define NANOTRASEN_ENEMIES_LIST  2
#define KILL              1
#define STEAL             2
#define PROTECT           3
#define DEBRAIN           4
#define DOWNLOAD_RESEARCH 5
#define CAPTURE           6

/proc/set_ninja_objectives(mob/living/carbon/human/new_ninja)
	var/datum/mind/ninja_mind = new_ninja.mind//For easier reference.
	//Xenos and deathsquads take precedence over everything else.

	/*Is the ninja playing for the good or bad guys? Is the ninja helping or hurting the station?
	Their directives also influence behavior. At least in theory.*/
	var/side = pick(NT_SIDE, SYNDICATE_SIDE)

	var/datum/mind/current_mind
	var/list/xeno_list = list()//Aliens.
	var/list/commando_list = list()//Commandos.
	var/list/antagonist_list = list()//The main bad guys. Evil minds that plot destruction.
	var/list/protagonist_list = get_living_heads()//The good guys. Mostly Heads. Who are alive.

	/*No longer need to determine what mode it is since bad guys are basically universal.
	And there is now a mode with two types of bad guys.*/

	for(var/type in subtypesof(/datum/faction))
		var/datum/faction/F = find_faction_by_type(type)
		if(!F)
			continue
		for(var/datum/role/R in F.members)
			if(R.antag.current && R.antag.current.stat != DEAD)
				antagonist_list += R.antag

	if(protagonist_list.len)//If the mind is both a protagonist and antagonist.
		for(current_mind in protagonist_list)
			if(current_mind in antagonist_list)
				protagonist_list -= current_mind//We only want it in one list.
	/*
	Malf AIs/silicons aren't added. Monkeys aren't added. Messes with objective completion. Only humans are added.
	*/

	//Unless the xenos are hiding in a locker somewhere, this'll find em.
	for(var/mob/living/carbon/xenomorph/humanoid/xeno in player_list)
		if(istype(xeno))
			xeno_list += xeno

	var/datum/role/ninja/ninja = ninja_mind.GetRole(NINJA)
	if(xeno_list.len > 3)//If there are more than three humanoid xenos on the station, time to get dangerous.
		//Here we want the ninja to murder all the queens. The other aliens don't really matter.
		var/list/xeno_queen_list = list()
		for(var/mob/living/carbon/xenomorph/humanoid/queen/xeno_queen in xeno_list)
			if(xeno_queen.mind && xeno_queen.stat != DEAD)
				xeno_queen_list += xeno_queen
		if(xeno_queen_list.len && side == NT_SIDE)//If there are queen about and the probability is 50.
			for(var/mob/living/carbon/xenomorph/humanoid/queen/xeno_queen in xeno_queen_list)
				var/datum/objective/target/assassinate/ninja_objective = ninja.AppendObjective(/datum/objective/target/assassinate)
				//We'll do some manual overrides to properly set it up.
				ninja_objective.target = xeno_queen.mind
				ninja_objective.explanation_text = "Убить [CASE(xeno_queen, ACCUSATIVE_CASE)]."

	if(sent_strike_team && side == SYNDICATE_SIDE && antagonist_list.len)//If a strike team was sent, murder them all like a champ.
		for(current_mind in antagonist_list)//Search and destroy. Since we already have an antagonist list, they should appear there.
			if(isdeathsquad(current_mind.current))
				commando_list += current_mind
		if(commando_list.len)//If there are living commandos still in play.
			for(var/mob/living/carbon/human/commando in commando_list)
				var/datum/objective/target/assassinate/ninja_objective = ninja.AppendObjective(/datum/objective/target/assassinate)
				ninja_objective.find_target_by_role(commando.mind.special_role,1)
	/*
	If there are no antogonists left it could mean one of two things:
		A) The round is about to end. No harm in spawning the ninja here.
		B) The round is still going and ghosts are probably rioting for something to happen.
	In either case, it's a good idea to spawn the ninja with a semi-random set of objectives.
	*/
	if(!ninja.objectives.objectives.len)//If mission was not set.
		var/list/current_minds //List being looked on in the following code.
		var/side_list = (side == NT_SIDE) ? NANOTRASEN_ENEMIES_LIST : SYNDICATE_ENEMIES_LIST//For logic gating.
		var/list/hostile_targets = list()//The guys actually picked for the assassination or whatever.
		var/list/friendly_targets = list()//The guys the ninja must protect.

		for(var/enemies_list in SYNDICATE_ENEMIES_LIST to NANOTRASEN_ENEMIES_LIST)//Two lists.
			if(enemies_list == NANOTRASEN_ENEMIES_LIST) //Which list are we looking at?
				current_minds = antagonist_list
			else
				current_minds = protagonist_list
			for(var/t = 3, (current_minds.len && t > 0), t--)//While the list is not empty and targets remain. Also, 3 targets is good.
				current_mind = pick(current_minds)//Pick a random person.
				/*I'm creating a logic gate here based on the ninja affiliation that compares the list being
				looked at to the affiliation. Affiliation is just a number used to compare. Meaning comes from the logic involved.
				If the list being looked at is equal to the ninja's affiliation, add the mind to hostiles.
				If not, add the mind to friendlies. Since it can't be both, it will be added only to one or the other.*/
				if(enemies_list == side_list)
					hostile_targets += current_mind
					friendly_targets += null
				else
					hostile_targets += null
					friendly_targets += current_mind
				current_minds -= current_mind//Remove the mind so it's not picked again.

		var/list/objective_list = list(KILL, STEAL, PROTECT, DEBRAIN, DOWNLOAD_RESEARCH, CAPTURE)//To remove later.
		for(var/i in 1 to rand(1, 3))//Want to get a few random objectives. Currently up to 3.
			if(!hostile_targets.len)//Remove appropriate choices from switch list if the target lists are empty.
				objective_list -= KILL
				objective_list -= DEBRAIN
			if(!friendly_targets.len)
				objective_list -= PROTECT
			switch(pick(objective_list))
				if(KILL)
					current_mind = pick(hostile_targets)

					if(current_mind)
						var/datum/objective/target/assassinate/ninja_objective = ninja.AppendObjective(/datum/objective/target/assassinate)
						ninja_objective.find_target_by_role((current_mind.special_role ? current_mind.special_role : current_mind.assigned_role),(current_mind.special_role ? 1 : 0))//If they have a special role, use that instead to find em.

					else
						i++

					hostile_targets -= current_mind//Remove them from the list.
				if(STEAL)
					var/datum/objective/steal/ninja_objective = ninja.AppendObjective(/datum/objective/steal)
					var/target_item = pick(ninja_objective.possible_items_special)
					ninja_objective.set_target(target_item)

					objective_list -= STEAL
				if(PROTECT)
					current_mind = pick(friendly_targets)

					if(current_mind)

						var/datum/objective/target/protect/ninja_objective = ninja.AppendObjective(/datum/objective/target/protect)
						ninja_objective.find_target_by_role((current_mind.special_role ? current_mind.special_role : current_mind.assigned_role), (current_mind.special_role ? 1 : 0))

					else
						i++

					friendly_targets -= current_mind
				if(DEBRAIN)
					current_mind = pick(hostile_targets)

					if(current_mind)

						var/datum/objective/target/debrain/ninja_objective = ninja.AppendObjective(/datum/objective/target/debrain)
						ninja_objective.find_target_by_role((current_mind.special_role ? current_mind.special_role : current_mind.assigned_role), (current_mind.special_role ? 1 : 0))

					else
						i++

					hostile_targets -= current_mind//Remove them from the list.
				if(DOWNLOAD_RESEARCH)
					ninja.AppendObjective(/datum/objective/download)

					objective_list -= DOWNLOAD_RESEARCH
				if(CAPTURE)
					var/datum/objective/capture/ninja_objective = ninja.AppendObjective(/datum/objective/capture)
					ninja_objective.gen_amount_goal()

					objective_list -= CAPTURE

	if(!ninja.objectives.objectives.len)//If they somehow did not get an objective at this point, time to destroy the station.
		var/nuke_code
		var/temp_code
		for(var/obj/machinery/nuclearbomb/N in poi_list)
			temp_code = text2num(N.r_code)
			if(temp_code)//if it's actually a number. It won't convert any non-numericals.
				nuke_code = N.r_code
				break
		if(nuke_code)//If there is a nuke device in world and we got the code.
			var/datum/objective/nuclear/ninja_objective = ninja.AppendObjective(/datum/objective/nuclear)
			ninja_objective.explanation_text = "Уничтожьте станцию с помощью ядерного устройства. Код: [nuke_code]." //Let them know what the code is.

	//Finally add a survival objective since it's usually broad enough for any round type.
	ninja.AppendObjective(/datum/objective/survive)

	ninja.AnnounceObjectives()

	var/directive = generate_ninja_directive(side)
	to_chat(new_ninja, "<span class='notice'><br>Вы — элитный наёмный убийца Клана Паука, [new_ninja.real_name]. Грозный <span class='warning'><B>КОСМИЧЕСКИЙ НИНДЗЯ</B></span>! Благодаря наноусиленной киберброне в вашем распоряжении множество способностей. Помните о своих тренировках (инициализируйте костюм, нажав по нему правой кнопкой мыши)!<br>Ваша текущая директива: <span class='warning'><B>[directive]</B></span></span>")
	new_ninja.mind.store_memory("<B>Директива:</B> <span class='warning'>[directive]</span><br>")

/*
This proc will give the ninja a directive to follow. They are not obligated to do so but it's a fun roleplay reminder.
Making this random or semi-random will probably not work without it also being incredibly silly.
As such, it's hard-coded for now. No reason for it not to be, really.
*/
/proc/generate_ninja_directive(side)
	var/directive = "Ваш наниматель — [side]. "//Let them know which side they're on.
	var/xenorace = pick("унати", "таяран", "скреллов")
	directive += pick(list(
		"Клан Паука не должен быть связан с этой операцией. Оставайтесь в тени и действуйте скрытно, когда это возможно.",
		"Станция [station_name_ru()] финансируется врагом Клана Паука. Нанесите максимально возможный структурный ущерб.",
		"Состоятельный защитник прав животных сделал запрос, от которого мы не можем отказаться. По возможности старайтесь спасать жизни животных.",
		"Клан Паука ни в коем случае не должен быть связан с этой операцией. Устраняйте свидетелей на своё усмотрение.",
		"Сейчас мы ведём переговоры с Центкомом НаноТрейзен. Старайтесь сохранять жизни людей, а не отнимать их.",
		"Мы вовлечены в судебную тяжбу из-за станции [station_name_ru()]. Если на борту есть юрист, заставьте его сотрудничать с нами в этом деле.",
		"Финансовый покровитель сделал предложение, от которого мы не можем отказаться. Подставьте Синдикат так, чтобы все решили, что это его рук дело.",
		"Пусть никто не сомневается в милосердии Клана Паука. Обеспечьте безопасность всего неключевого персонала, который встретите.",
		"Свободный агент предложил выгодную сделку. Подставьте НаноТрейзен так, чтобы все решили, что это её рук дело.",
		"На кону наша репутация. Причините как можно меньше вреда гражданским и невинным.",
		"На кону наша честь. Используйте только честные приёмы в бою с противниками.",
		"Сейчас мы ведём переговоры с лидером Синдиката. Маскируйте убийства под самоубийства или естественные причины.",
		"Несколько недовольных сотрудников НаноТрейзен поддержали наши операции. Следите за любым несправедливым обращением со стороны командного состава.",
		"Группа радикалов из числа [xenorace] верно поддерживает Клан Паука. Благоволите членам экипажа из числа [xenorace], когда это возможно.",
		"Клан Паука недавно обвинили в неуважении к религии. Постарайтесь поговорить со священником и опровергнуть эти обвинения.",
		"Клан Паука ведёт переговоры с конкурирующим производителем протезов. Постарайтесь выставить протезы НаноТрейзен в дурном свете.",
		"Клан Паука недавно начал вербовку новичков со стороны. Присмотритесь к подходящим кандидатам и оцените их поведение среди экипажа.",
		"Группа освобождения киборгов заинтересовалась нашими услугами. Докажите, что Клан Паука милосерден к синтетикам, связанным законами.",
		"Особых дополнительных указаний на этот раз нет."
		))
	return directive

#undef NT_SIDE
#undef SYNDICATE_SIDE
#undef SYNDICATE_ENEMIES_LIST
#undef NANOTRASEN_ENEMIES_LIST
#undef KILL
#undef STEAL
#undef PROTECT
#undef DEBRAIN
#undef DOWNLOAD_RESEARCH
#undef CAPTURE
