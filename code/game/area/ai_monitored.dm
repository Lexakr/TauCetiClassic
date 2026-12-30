/area/station/ai_monitored
	name = "AI Monitored Area"
	cases = list("зона наблюдения ИИ", "зоны наблюдения ИИ", "зоне наблюдения ИИ", "зону наблюдения ИИ", "зоной наблюдения ИИ", "зоне наблюдения ИИ")
	gender = FEMALE
	var/obj/machinery/camera/motioncamera = null


/area/station/ai_monitored/atom_init(mapload)
	. = ..()

	if(mapload)
		for (var/obj/machinery/camera/M in src)
			if(M.isMotion())
				motioncamera = M
				M.area_motion = src
				QDEL_NULL(M.proximity_monitor)
				return

/area/station/ai_monitored/Entered(atom/movable/O)
	..()
	if (ismob(O) && motioncamera)
		motioncamera.newTarget(O)

/area/station/ai_monitored/Exited(atom/movable/O)
	if (ismob(O) && motioncamera)
		motioncamera.lostTarget(O)


