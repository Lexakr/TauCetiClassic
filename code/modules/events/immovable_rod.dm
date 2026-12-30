/*
Immovable rod random event.
The rod will spawn at some location outside the station, and travel in a straight line to the opposite side of the station
Everything solid in the way will be ex_act()'d
In my current plan for it, 'solid' will be defined as anything with density == 1

--NEOFite
*/

/datum/event/immovable_rod
	announceWhen = 5
	announcement = new /datum/announcement/centcomm/irod

/datum/event/immovable_rod/start()
	var/startside = pick(cardinal)
	var/z = pick(SSmapping.levels_by_trait(ZTRAIT_STATION))
	var/turf/startT = spaceDebrisStartLoc(startside, z)
	var/turf/endT = get_edge_target_turf(get_random_station_turf(), turn(startside, 180))
	//rod time!
	var/obj/O = new /obj/effect/immovable_rod(startT, endT)
	notify_ghosts("[C_CASE(O, NOMINATIVE_CASE)] приближается!", source = O, action = NOTIFY_ORBIT, header = "[C_CASE(O, NOMINATIVE_CASE)]")

/obj/effect/immovable_rod
	name = "Immovable Rod"
	cases = list("недвижимый стержень", "недвижимого стержня", "недвижимому стержню", "недвижимый стержень", "недвижимым стержнем", "недвижимом стержне")
	gender = MALE
	desc = "Что это, чёрт возьми, такое?"
	icon = 'icons/obj/objects.dmi'
	icon_state = "immrod"
	throwforce = 100
	density = TRUE
	anchored = TRUE
	var/z_original = 0
	var/destination
	var/notify = TRUE
	var/bumped = FALSE

/obj/effect/immovable_rod/atom_init(mapload, turf/end)
	. = ..()
	if(notify)
		message_admins("[src] has spawned at [COORD(src)] [ADMIN_JMP(src)] [ADMIN_FLW(src)].")
	z_original = z
	destination = end
	if(end && end.z == z_original)
		walk_towards(src, destination, 1)

/obj/effect/immovable_rod/Moved()
	if(z != z_original || loc == destination)
		qdel(src)
	return ..()

/obj/effect/immovable_rod/Destroy()
	walk(src,0) //this cancels the walk_towards() proc
	return ..()

/obj/effect/immovable_rod/Bump(atom/clong)
	if(!bumped)
		bumped = TRUE
		var/turf/T = get_turf(clong)
		var/area/T_area = get_area(T)
		message_admins("<span class='warning'>[src] hit [clong] in [T_area] [ADMIN_JMP(T)] [ADMIN_FLW(src)].</span>")

	if(prob(10))
		playsound(src, 'sound/effects/bang.ogg', VOL_EFFECTS_MASTER)
		audible_message("<span class='danger'>ЗВЯК!</span>", "Вы чувствуете вибрацию.")

	if(clong && prob(25))
		x = clong.x
		y = clong.y

	if((istype(clong, /turf/simulated) || isobj(clong)) && clong.density)
		clong.ex_act(EXPLODE_HEAVY)

	if(istype(clong, /turf/simulated/shuttle) || clong == src) //Skip shuttles without actually deleting the rod
		return

	else if(ismob(clong))
		if(ishuman(clong))
			var/mob/living/carbon/human/H = clong
			H.visible_message("<span class='danger'>Недвижимый стержень пронзает [H.name]!</span>", "<span class='userdanger'>Стержень пронзает вас!</span>", "<span class='danger'>Вы слышите громкий лязг!</span>")
			H.adjustBruteLoss(160)
		if(clong.density || prob(10))
			clong.ex_act(EXPLODE_HEAVY)
	else if(istype(clong, type))
		var/obj/effect/immovablerod/other = clong
		visible_message("<span class='danger'>[C_CASE(src, NOMINATIVE_CASE)] сталкивается с [CASE(other, ABLATIVE_CASE)]!</span>")
		var/datum/effect/effect/system/smoke_spread/smoke = new
		smoke.set_up(2, get_turf(src))
		smoke.start()
		qdel(src)
		qdel(other)

/obj/effect/immovable_rod/ex_act(severity, target)
	return 0

/obj/effect/immovablerod/singularity_act()
	return

/obj/effect/immovablerod/singularity_pull()
	return
