/datum/role/abductor
	cases = list("абдуктор", "абдуктора", "абдуктору", "абдуктора", "абдуктором", "абдукторе")
	disallow_job = TRUE
	required_pref = ROLE_ABDUCTOR

	antag_hud_type = ANTAG_HUD_ABDUCTOR
	antag_hud_name = "abductor"

	logo_state = "abductor-logo"
	skillset_type = /datum/skillset/abductor

/datum/role/abductor/Greet(greeting, custom)
	if(!..())
		return FALSE

	var/faction_text = faction ? " [CASE(faction, GENITIVE_CASE)]" : ""
	to_chat(antag.current, "<span class='info'><B>Вы — <font color='red'>[CASE(src, NOMINATIVE_CASE)]</font>[faction_text]!</B></span>")
	to_chat(antag.current, "<span class='info'>Вместе с напарником похищайте членов экипажа станции и проводите над ними эксперименты!</span>")

	return TRUE

/datum/role/abductor/proc/equip_common()
	var/mob/living/carbon/human/agent = antag.current
	var/radio_freq = SYND_FREQ
	var/obj/item/device/radio/R = new /obj/item/device/radio/headset/syndicate/alt(agent)
	R.set_frequency(radio_freq)
	agent.equip_to_slot_or_del(R, SLOT_L_EAR)
	agent.equip_to_slot_or_del(new /obj/item/clothing/shoes/black(agent), SLOT_SHOES)
	agent.equip_to_slot_or_del(new /obj/item/clothing/under/color/grey(agent), SLOT_W_UNIFORM) //they're greys gettit
	agent.equip_to_slot_or_del(new /obj/item/weapon/storage/backpack(agent), SLOT_BACK)

/datum/role/abductor/proc/equip_class()
	return

/datum/role/abductor/proc/move_to_positions()
	return

/datum/role/abductor/OnPostSetup(laterole)
	. = ..()
	move_to_positions()
	var/mob/living/carbon/human/abductor/H = antag.current
	H.set_species(ABDUCTOR)
	H.real_name = "[pick(global.greek_pronunciation)]" + " " + name
	H.mind.name = H.real_name
	H.f_style = "Shaved"
	H.h_style = "Bald"
	H.flavor_text = ""
	equip_common(H)
	equip_class()
	H.regenerate_icons(update_body_preferences = TRUE)
	SEND_SIGNAL(antag.current, COMSIG_ADD_MOOD_EVENT, "abductor", /datum/mood_event/abductor)
	return TRUE

/datum/role/abductor/agent
	name = "Agent"
	id = ABDUCTOR_AGENT
	cases = list("агент", "агента", "агенту", "агента", "агентом", "агенте")
	skillset_type = /datum/skillset/abductor/agent

/datum/role/abductor/agent/Greet(greeting, custom)
	if(!..())
		return FALSE

	to_chat(antag.current, "<span class='info'>Используйте технологии скрытности и своё снаряжение, чтобы обездвиживать людей для последующего извлечения вашим учёным.</span>")

	return TRUE

/datum/role/abductor/agent/move_to_positions()
	var/datum/faction/abductors/mothership = faction
	if(mothership)
		var/obj/effect/landmark/L = agent_landmarks[clamp(mothership.num_agents, 1, 4)]
		antag.current.forceMove(L.loc)

/datum/role/abductor/agent/equip_class()
	var/mob/living/carbon/human/agent = antag.current
	var/obj/item/clothing/suit/armor/abductor/vest/V = new /obj/item/clothing/suit/armor/abductor/vest(agent)
	var/obj/item/weapon/abductor_baton/B = new(agent)
	agent.equip_to_slot_or_del(V, SLOT_WEAR_SUIT)
	agent.equip_to_slot_or_del(B, SLOT_IN_BACKPACK)
	agent.equip_to_slot_or_del(new /obj/item/weapon/gun/energy/decloner/alien(agent), SLOT_BELT)
	agent.equip_to_slot_or_del(new /obj/item/device/abductor/silencer(agent), SLOT_IN_BACKPACK)
	agent.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/abductor(agent), SLOT_HEAD)

/datum/role/abductor/scientist
	name = "Scientist"
	id = ABDUCTOR_SCI
	cases = list("учёный", "учёного", "учёному", "учёного", "учёным", "учёном")
	skillset_type = /datum/skillset/abductor/scientist

/datum/role/abductor/scientist/Greet(greeting, custom)
	if(!..())
		return FALSE

	to_chat(antag.current, "<span class='info'>Используйте свои инструменты и корабельные консоли, чтобы помогать агенту и телепортировать подопытных на борт.</span>")

	return TRUE

/datum/role/abductor/scientist/move_to_positions()
	var/datum/faction/abductors/mothership = faction
	if(mothership)
		var/obj/effect/landmark/L = scientist_landmarks[clamp(mothership.num_scientists, 1, 4)]
		antag.current.forceMove(L.loc)

/datum/role/abductor/scientist/equip_class()
	var/mob/living/carbon/human/scientist = antag.current
	var/obj/item/device/abductor/gizmo/G = new /obj/item/device/abductor/gizmo(scientist)
	scientist.equip_to_slot_or_del(G, SLOT_IN_BACKPACK)
	var/obj/item/weapon/implant/abductor/beamplant = new /obj/item/weapon/implant/abductor(scientist)
	for(var/obj/machinery/abductor/console/console in range(2, scientist))
		console.gizmo = G
		G.console = console
		beamplant.home = console.pad
		break

/datum/role/abductor/assistant
	name = "Assistant"
	id = ABDUCTOR_ASSISTANT
	cases = list("ассистент", "ассистента", "ассистенту", "ассистента", "ассистентом", "ассистенте")
	skillset_type = /datum/skillset/abductor/scientist

/datum/role/abductor/assistant/equip_common()
	return

/datum/role/abductor/assistant/Greet(greeting, custom)
	if(!..())
		return FALSE

	to_chat(antag.current, "<span class='info'>Помогайте команде: проводите за них операции, ищите подопытных — или чем там вообще занимается ассистент?</span>")

	return TRUE
