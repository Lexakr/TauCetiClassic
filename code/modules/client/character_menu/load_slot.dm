/datum/preferences/proc/ShowLoadSlot(mob/user)
	. = "<center>"
	var/savefile/S = new /savefile(path)
	if(S)
		. += "<b>Выберите слот персонажа для загрузки</b><br>"
		var/name
		for(var/i in 1 to GET_MAX_SAVE_SLOTS(parent))
			S.cd = "/character[i]"
			S["real_name"] >> name
			if(!name)
				name = "Персонаж [i]"
			if(i==default_slot)
				name = "<b>[name]</b>"
			. += "<a href='byond://?_src_=prefs;preference=changeslot;num=[i];'>[name]</a><br>"
	. += "</center>"
