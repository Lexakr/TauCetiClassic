/obj/item/device/radio/intercom/pod
	name = "station intercom"
	cases = list("интерком станции", "интеркома станции", "интеркому станции", "интерком станции", "интеркомом станции", "интеркоме станции")
	gender = MALE
	icon = 'icons/locations/shuttles/intercom.dmi'
	icon_state = "intercom"
	var/emagged = FALSE

/obj/item/device/radio/intercom/pod/emag_act(mob/user)
	if(emagged)
		return FALSE
	to_chat(user, "<span class='notice'>На маленьком экране появляется сообщение:</span><span class='warning'> Запуск возможен без активированной системы эвакуации; выбран более удачный маршрут. Приятного полёта, агент Доу!</span>")
	playsound(src, 'sound/effects/sparks4.ogg', VOL_EFFECTS_MASTER)
	emagged = TRUE
