/datum/preferences/proc/ShowGlobal(mob/user)
	. =  "<table cellspacing='0' width='100%'>"
	. += 	"<tr valign='top'>"
	. += 		"<td width='50%'>"
	. += 			"<table width='100%'>"
	. += 				"<tr><td><b>Стиль интерфейса:</b> <a href='byond://?_src_=prefs;preference=ui'><b>[UI_style]</b></a></td></tr>"
	. += 				"<tr><td><b>Настройка интерфейса</b> (рекомендуется для White UI):</td></tr>"
	. += 				"<tr><td><a href='byond://?_src_=prefs;preference=UIcolor'><b>Изменить цвет</b></a> <table border cellspacing='0' style='display:inline;' bgcolor='[UI_style_color]'><tr><td width='20' height='15'></td></tr></table></td></tr>"
	. += 				"<tr><td>Прозрачность (Alpha): <a href='byond://?_src_=prefs;preference=UIalpha'><b>[UI_style_alpha]</b></a></td></tr>"
	. += 				"<tr><td colspan='3'><a href='byond://?_src_=prefs;task=reset'>Сбросить настройки интерфейса</a></td></tr>"
	. +=				"<tr><td>Режим окна TGUI: <a href='byond://?_src_=prefs;preference=tgui_fancy'><b>[tgui_fancy ? "Улучшенный (по умолчанию)" : "Совместимый (медленнее)"]</b></a></td></tr>"
	. += 				"<tr><td>Размещение окон TGUI: <a href='byond://?_src_=prefs;preference=tgui_lock'><b>[tgui_lock ? "Основной монитор" : "Свободное (по умолчанию)"]</b></a></td></tr>"
	. += 				"<tr><td>Масштаб браузера: <a href='byond://?_src_=prefs;preference=window_scale'><b>[window_scale ? "Крупнее (по умолчанию)" : "Мельче"]</b></a></td></tr>"
	. += 				"<tr><td>Обводка: <a href='byond://?_src_=prefs;preference=outline_enabled'>[outline_enabled ? "Включена" : "Выключена"]</a></td></tr>"
	. += 				"<tr><td>Цвет обводки: <span style='border:1px solid #161616; background-color: [outline_color];'>&nbsp;&nbsp;&nbsp;</span> <a href='byond://?_src_=prefs;preference=outline_color'>Изменить</a></td></tr>"
	. += 				"<tr><td>FPS: <a href='byond://?_src_=prefs;preference=change_fps'>[clientfps]</a></td></tr>"
	. +=			"<tr><td><br><b>OOC-заметки: </b><a href='byond://?_src_=prefs;preference=metadata;task=input'>[length(metadata)>0?"[copytext_char(metadata, 1, 3)]...":"\[...\]"]</a></td></tr>"
	//if(user.client) TG
	//	if(user.client.holder)
	//		. += "<b>Announce Login:</b> <a href='byond://?_src_=prefs;preference=announce_login'>[(toggles & ANNOUNCE_LOGIN)?"On":"Off"]</a><br>"

	//	if(unlock_content || check_rights_for(user.client, R_ADMIN))
	//		. += "<b>OOC:</b> <span style='border: 1px solid #161616; background-color: [ooccolor ? ooccolor : normal_ooc_colour];'>&nbsp;&nbsp;&nbsp;</span> <a href='byond://?_src_=prefs;preference=ooccolor;task=input'>Change</a><br>"

	//	if(unlock_content)
	//		. += "<b>BYOND Membership Publicity:</b> <a href='byond://?_src_=prefs;preference=publicity'>[(toggles & MEMBER_PUBLIC) ? "Public" : "Hidden"]</a><br>"
	//		. += "<b>Ghost Form:</b> <a href='byond://?_src_=prefs;task=input;preference=ghostform'>[ghost_form]</a><br>"
	. += 			"</table>"
	. += 		"</td>"
	. += 		"<td>"
	. += 			"<table width='100%'>"
	. += 				"<tr><td colspan='2'><b>Настройки:</b></td></tr>"
	. += 				"<tr>"
	. += 					"<td width='45%'>Слух призрака:</td>"
	. += 					"<td><a href='byond://?_src_=prefs;preference=ghost_ears'><b>[(chat_toggles & CHAT_GHOSTEARS) ? "Вся речь" : "Ближайшие существа"]</b></a></td>"
	. += 				"</tr>"
	. +=				"<tr>"
	. += 					"<td width='45%'>Слух призрака (NPC):</td>"
	. += 					"<td><a href='byond://?_src_=prefs;preference=npc_ghost_ears'><b>[(chat_toggles & CHAT_GHOSTNPC) ? "Вся речь" : "Ближайшие существа"]</b></a></td>"
	. += 				"</tr>"
	. += 				"<tr>"
	. += 					"<td width='45%'>Зрение призрака:</td>"
	. += 					"<td><a href='byond://?_src_=prefs;preference=ghost_sight'><b>[(chat_ghostsight == CHAT_GHOSTSIGHT_ALL) ? "Все эмоции" : ((chat_ghostsight == CHAT_GHOSTSIGHT_ALLMANUAL) ? "Только ручные эмоции" : "Ближайшие существа")]</b></a></td>"
	. += 				"</tr>"
	. += 				"<tr>"
	. += 					"<td width='45%'>Радио для призрака:</td>"
	. += 					"<td><a href='byond://?_src_=prefs;preference=ghost_radio'><b>[(chat_toggles & CHAT_GHOSTRADIO) ? "Весь радиоэфир" : "Ближайшие динамики"]</b></a></td>"
	. += 				"</tr>"
	. += 				"<tr>"
	. += 					"<td width='45%'>OOC:</td>"
	. += 					"<td><a href='byond://?_src_=prefs;preference=see_ooc'><b>[(chat_toggles & CHAT_OOC) ? "Показан" : "Скрыт"]</b></a></td>"
	. += 				"</tr>"
	. += 				"<tr>"
	. += 					"<td width='45%'>LOOC:</td>"
	. += 					"<td><a href='byond://?_src_=prefs;preference=see_looc'><b>[(chat_toggles & CHAT_LOOC) ? "Показан" : "Скрыт"]</b></a></td>"
	. += 				"</tr>"
	. += 				"<tr>"
	. += 					"<td width='45%'>Параллакс (космос):</td>"
	. += 					"<td><b><a href='byond://?_src_=prefs;preference=parallaxdown' oncontextmenu='window.location.href=\"byond://?_src_=prefs;preference=parallaxup\";return false;'>"
	switch (parallax)
		if (PARALLAX_LOW)
			. += "Низкий"
		if (PARALLAX_MED)
			. += "Средний"
		if (PARALLAX_INSANE)
			. += "Безумный"
		if (PARALLAX_DISABLE)
			. += "Выключен"
		else
			. += "Высокий"
	. += 					"</a></b></td>"
	. += 				"</tr>"
	. += 				"<tr>"
	. += 					"<td width='45%'>Анимация в лобби:</td>"
	. += 					"<td><a href='byond://?_src_=prefs;preference=lobbyanimation'><b>[lobbyanimation ? "Включена" : "Выключена"]</b></a></td>"
	. += 				"</tr>"
	. += 				"<tr>"
	. += 					"<td width='45%'>Затенение (AO):</td>"
	. += 					"<td><a href='byond://?_src_=prefs;preference=ambientocclusion'><b>[ambientocclusion ? "Включено" : "Выключено"]</b></a></td>"
	. += 				"</tr>"
	. += 				"<tr>"
	. += 					"<td width='45%'>Свечение экранов:</td>"
	. += 					"<td><a href='byond://?_src_=prefs;preference=emissive_lighting'><b>[emissive_lighting ? "Включено" : "Выключено"]</b></a></td>"
	. += 				"</tr>"
	. += 				"<tr>"
	. += 					"<td width='45%'>Подгонка экрана:</td>"
	. += 					"<td><a href='byond://?_src_=prefs;preference=auto_fit_viewport'><b>[auto_fit_viewport ? "Авто" : "Вручную"]</b></a></td>"
	. += 				"</tr>"
	. += 				"<tr>"
	. += 					"<td width='45%'>Анимация ближнего боя:</td>"
	. += 					"<td><a href='byond://?_src_=prefs;preference=see_animations'><b>[(toggles & SHOW_ANIMATIONS) ? "Да" : "Нет"]</b></a></td>"
	. += 				"</tr>"
	. += 				"<tr>"
	. += 					"<td width='45%'>Индикатор прогресса:</td>"
	. += 					"<td><a href='byond://?_src_=prefs;preference=see_progbar'><b>[(toggles & SHOW_PROGBAR) ? "Да" : "Нет"]</b></a></td>"
	. += 				"</tr>"
	. +=				"<tr>"
	. += 					"<td width='45%'>Подсказки предметов:</td>"
	. +=					"<td><a href='byond://?_src_=prefs;preference=tooltip_show'><b>[tooltip ? "Скрыть" : "Показать"]</b></a></td>"
	. += 				"</tr>"
	. +=				"<tr>"
	. += 					"<td width='45%'>Шрифт подсказок предметов:</td>"
	. +=					"<td><a href='byond://?_src_=prefs;preference=change_font_tooltip'><b>Изменить</b></a></td>"
	. += 				"</tr>"
	. +=				"<tr>"
	. += 					"<td width='45%'>Размер подсказок предметов:</td>"
	. +=					"<td><a href='byond://?_src_=prefs;preference=change_size_tooltip'><b>[tooltip_size]</b></a></td>"
	. += 				"</tr>"
	. += 			"</table>"
	. += 		"</td>"
	. += 	"</tr>"
	. += "</table>"

/datum/preferences/proc/process_link_glob(mob/user, list/href_list)
	switch(href_list["task"])
		if("input")
			if(href_list["preference"] == "metadata")
				var/new_metadata = sanitize(input(user, "Введите OOC-информацию, которую вы хотите показать другим игрокам:", "Настройки игры", input_default(metadata)) as message|null)
				if(new_metadata)
					metadata = new_metadata

		if("reset")
			UI_style_color = initial(UI_style_color)
			UI_style_alpha = initial(UI_style_alpha)

	switch(href_list["preference"])

		if("UIcolor")
			var/UI_style_color_new = input(user, "Выберите цвет интерфейса (тёмные цвета не рекомендуются):") as color|null
			if(!UI_style_color_new) return
			UI_style_color = UI_style_color_new

		if("UIalpha")
			var/UI_style_alpha_new = input(user, "Укажите новое значение прозрачности (Alpha) интерфейса от 50 до 255:") as num|null
			if(!UI_style_alpha_new || !(UI_style_alpha_new <= 255 && UI_style_alpha_new >= 50)) return
			UI_style_alpha = UI_style_alpha_new

		if("ui")
			var/pickedui = input(user, "Выберите стиль интерфейса.", "Настройки персонажа", UI_style) as null|anything in sortList(global.available_ui_styles)
			if(pickedui)
				UI_style = pickedui

		if("tgui_fancy")
			tgui_fancy = !tgui_fancy

		if("tgui_lock")
			tgui_lock = !tgui_lock
		
		if("window_scale")
			window_scale = !window_scale

		if("tooltip_show")
			parent?.toggle_tooltip()

		if("change_size_tooltip")
			parent?.change_size_tooltip()

		if("change_font_tooltip")
			parent?.change_font_tooltip()

		if("outline_enabled")
			outline_enabled = !outline_enabled

		if("outline_color")
			var/pickedOutlineColor = input(user, "Выберите цвет обводки.", "Общие настройки", outline_color) as color|null
			if(pickedOutlineColor)
				outline_color = pickedOutlineColor

		if("change_fps")
			var/desiredfps = input(user, "Укажите желаемый FPS.\n-1 — рекомендуемое значение (сейчас: [RECOMMENDED_FPS])\n0 — FPS сервера (сейчас: [world.fps])", "Настройки персонажа", clientfps)  as null|num
			if (!isnull(desiredfps))
				clientfps = sanitize_integer(desiredfps, -1, 1000, clientfps)
				parent.fps = (clientfps < 0) ? RECOMMENDED_FPS : clientfps

		if("parallaxup")
			parallax = WRAP(parallax + 1, PARALLAX_INSANE, PARALLAX_DISABLE + 1)
			if (parent && parent.mob && parent.mob.hud_used)
				parent.mob.hud_used.update_parallax_pref()

		if("parallaxdown")
			parallax = WRAP(parallax - 1, PARALLAX_INSANE, PARALLAX_DISABLE + 1)
			if (parent && parent.mob && parent.mob.hud_used)
				parent.mob.hud_used.update_parallax_pref()

		if("ambientocclusion")
			ambientocclusion = !ambientocclusion
			if(parent && parent.screen && parent.screen.len)
				parent.update_plane_masters(/atom/movable/screen/plane_master/game_world)

		if("emissive_lighting")
			parent?.toggle_emissive_lighting()

		if("lobbyanimation")
			lobbyanimation = !lobbyanimation // shouldn't prefs changes be saved somewhere here?
			if(isnewplayer(user))
				var/mob/dead/new_player/M = user
				M.show_titlescreen()

		if("auto_fit_viewport")
			auto_fit_viewport = !auto_fit_viewport
			if(auto_fit_viewport && parent)
				parent.fit_viewport()

		if("ghost_sight")
			switch(chat_ghostsight)
				if(CHAT_GHOSTSIGHT_ALL)
					chat_ghostsight = CHAT_GHOSTSIGHT_ALLMANUAL
				if(CHAT_GHOSTSIGHT_ALLMANUAL)
					chat_ghostsight = CHAT_GHOSTSIGHT_NEARBYMOBS
				if(CHAT_GHOSTSIGHT_NEARBYMOBS)
					chat_ghostsight = CHAT_GHOSTSIGHT_ALL

		if("ghost_ears")
			chat_toggles ^= CHAT_GHOSTEARS

		if("npc_ghost_ears")
			chat_toggles ^= CHAT_GHOSTNPC

		if("ghost_radio")
			chat_toggles ^= CHAT_GHOSTRADIO

		if("see_ooc")
			chat_toggles ^= CHAT_OOC

		if("see_looc")
			chat_toggles ^= CHAT_LOOC

		if("see_animations")
			toggles ^= SHOW_ANIMATIONS

		if("see_progbar")
			toggles ^= SHOW_PROGBAR
