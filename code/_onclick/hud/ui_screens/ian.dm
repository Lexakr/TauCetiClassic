/atom/movable/screen/health/ian
	copy_flags = HUD_COPY_ICON

/atom/movable/screen/inventory/hand/r/corgi
	name = "mouth"
	icon_state = "mouth"
	screen_loc = ui_ian_mouth
	slot_id = SLOT_MOUTH
	hand_index = 0

/atom/movable/screen/inventory/corgi_neck
	name = "шея"
	icon_state = "id"
	screen_loc = ui_ian_neck
	slot_id = SLOT_IAN_NECK

/atom/movable/screen/resist/ian
	screen_loc = ui_drop_throw

/atom/movable/screen/corgi/ability
	name = "лизать или нюхать"
	icon_state = "ability0"
	screen_loc = ui_ian_ability

/atom/movable/screen/corgi/ability/update_icon(mob/mymob)
	var/mob/living/carbon/ian/IAN = mymob
	icon_state = "ability[IAN.ian_action]"

/atom/movable/screen/corgi/ability/add_to_hud(datum/hud/hud)
	. = ..()
	update_icon(hud.mymob)

/atom/movable/screen/corgi/ability/action()
	var/mob/living/carbon/ian/IAN = usr //shouldn't be in anywhere else, so no type check.
	if(IAN.stat != CONSCIOUS)
		return

	switch(tgui_alert(usr, "Хотите что-нибудь лизнуть или понюхать?",, list("Ничего", "Язык", "Нос")))
		if("Ничего")
			if(IAN.ian_action == IAN_STANDARD) // Do nothing, if we already using this mode.
				return
			IAN.nose_memory = null
			to_chat(IAN, "<span class='notice'>Обычное действие по клику восстановлено.</span>")
			IAN.ian_action = IAN_STANDARD
		if("Язык")
			if(IAN.ian_action == IAN_LICK)
				return
			to_chat(IAN, "<span class='notice'>Хочу что-нибудь лизнуть!</span>") //>_<, you dummy!
			IAN.ian_action = IAN_LICK
		if("Нос")
			if(IAN.ian_action == IAN_SNIFF)
				return
			to_chat(IAN, "<span class='notice'>Хочу что-нибудь понюхать! (Нажмите на себя, чтобы сбросить текущий запах)</span>")
			IAN.ian_action = IAN_SNIFF
	update_icon(IAN)

/atom/movable/screen/corgi/stamina_bar
	name = "выносливость"
	icon = 'icons/effects/staminabar.dmi'
	icon_state = "stam_bar_100"
	screen_loc = ui_stamina

	copy_flags = NONE

/atom/movable/screen/corgi/stamina_bar/update_icon(mob/living/carbon/ian/mymob)
	icon_state = "stam_bar_[round(mymob.stamina, 5)]"

/atom/movable/screen/corgi/stamina_bar/add_to_hud(datum/hud/hud)
	..()
	hud.mymob.staminadisplay = src
	update_icon(hud.mymob)

/atom/movable/screen/corgi/sit_lie
	name = "выбор позы"
	icon_state = "sit_lie"
	screen_loc = ui_ian_pselect

/atom/movable/screen/corgi/sit_lie/action(location, control,params)
	var/mob/living/carbon/ian/IAN = usr //shouldn't be in anywhere else, so no type check.
	if(IAN.stat != CONSCIOUS)
		return

	var/list/PL = params2list(params)
	var/icon_x = text2num(PL[ICON_X])
	var/icon_y = text2num(PL[ICON_Y])

	switch(icon_x)
		if(4 to 29)
			switch(icon_y)
				if(4 to 16)  // lie
					IAN.crawl()
				if(17 to 29) // sit
					IAN.ian_sit()
