//toggles
/client/verb/toggle_ghost_ears()
	set name = "Show/Hide GhostEars"
	set category = "Preferences"
	set desc = "Переключить отображение речи всех существ или только ближайших."
	prefs.chat_toggles ^= CHAT_GHOSTEARS
	to_chat(src, "Будучи призраком, вы теперь [(prefs.chat_toggles & CHAT_GHOSTEARS) ? "видите речь всех существ в мире" : "видите речь только ближайших существ"].")
	prefs.save_preferences()
	feedback_add_details("admin_verb","TGE") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/verb/toggle_ghost_npc()
	set name = "Show/Hide GhostNPCsSpeech"
	set category = "Preferences"
	set desc = "Переключить отображение речи всех NPC или только ближайших."
	prefs.chat_toggles ^= CHAT_GHOSTNPC
	to_chat(src, "Будучи призраком, вы теперь [(prefs.chat_toggles & CHAT_GHOSTNPC) ? "видите речь всех NPC в мире" : "видите речь только ближайших NPC"].")
	prefs.save_preferences()
	feedback_add_details("admin_verb","TGN")

/client/verb/toggle_ghost_radio()
	set name = "Enable/Disable GhostRadio"
	set category = "Preferences"
	set desc = "Переключить прослушивание всего радиоэфира или только ближайших динамиков."
	prefs.chat_toggles ^= CHAT_GHOSTRADIO
	to_chat(src, "Будучи призраком, вы теперь [(prefs.chat_toggles & CHAT_GHOSTRADIO) ? "слышите весь радиоэфир в мире" : "слышите только ближайшие динамики"].")
	prefs.save_preferences()
	feedback_add_details("admin_verb","TGR")

/client/proc/toggle_hear_radio()
	set name = "Show/Hide RadioChatter"
	set category = "Preferences"
	set desc = "Переключить отображение сообщений от радио и динамиков."
	if(!holder) return
	prefs.chat_toggles ^= CHAT_RADIO
	prefs.save_preferences()
	to_chat(usr, "Вы [(prefs.chat_toggles & CHAT_RADIO) ? "теперь" : "больше не"] видите сообщения от радио и динамиков.")
	feedback_add_details("admin_verb","THR") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/verb/deadchat() // Deadchat toggle is usable by anyone.
	set name = "Show/Hide Deadchat"
	set category = "Preferences"
	set desc = "Переключить отображение чата мёртвых."
	prefs.chat_toggles ^= CHAT_DEAD
	prefs.save_preferences()

	if(src.holder)
		to_chat(src, "Вы [(prefs.chat_toggles & CHAT_DEAD) ? "теперь" : "больше не"] видите чат мёртвых.")
	else
		to_chat(src, "Будучи призраком, вы [(prefs.chat_toggles & CHAT_DEAD) ? "теперь" : "больше не"] видите чат мёртвых.")

	feedback_add_details("admin_verb","TDV") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/toggleprayers()
	set name = "Show/Hide Prayers"
	set category = "Preferences"
	set desc = "Переключить отображение молитв."
	prefs.chat_toggles ^= CHAT_PRAYER
	prefs.save_preferences()
	to_chat(src, "Вы [(prefs.chat_toggles & CHAT_PRAYER) ? "теперь" : "больше не"] видите молитвы.")
	feedback_add_details("admin_verb","TP") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/verb/listen_ooc()
	set name = "Show/Hide OOC"
	set category = "Preferences"
	set desc = "Переключить отображение OOC-чата."
	prefs.chat_toggles ^= CHAT_OOC
	prefs.save_preferences()
	to_chat(src, "Вы [(prefs.chat_toggles & CHAT_OOC) ? "теперь" : "больше не"] видите сообщения в канале OOC.")
	feedback_add_details("admin_verb","TOOC") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/verb/listen_looc()
	set name = "Show/Hide LOOC"
	set category = "Preferences"
	set desc = "Переключить отображение LOOC-чата."
	prefs.chat_toggles ^= CHAT_LOOC
	prefs.save_preferences()

	to_chat(src, "Вы [(prefs.chat_toggles & CHAT_LOOC) ? "теперь" : "больше не"] видите сообщения в канале LOOC.")
	feedback_add_details("admin_verb","TLOOC") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/verb/toggle_be_role(role in special_roles)
	set name = "Toggle SpecialRole Candidacy"
	set category = "Preferences"
	set desc = "Выбрать особые роли, на которые вы хотите претендовать во время раунда."
	var/role_type = role
	if(!role_type)	return
	if(role_type in prefs.be_role)
		prefs.be_role -= role_type
	else
		prefs.be_role += role_type
	prefs.save_preferences()
	to_chat(src, "Вы [(role_type in prefs.be_role) ? "теперь" : "больше не"] рассматриваетесь на роль «[role]» (где это возможно).")
	feedback_add_details("admin_verb","TBeSpecial") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/verb/toggle_ignored_role()
	set name = "Toggle Ignore Roles"
	set category = "Preferences"
	set desc = "Сбросить игнорирование опросов для ролей."

	var/role = input(usr, "Проигнорированные опросы для ролей в текущем раунде:") as null|anything in prefs.ignore_question
	if(!role)
		return
	prefs.ignore_question -= role
	to_chat(src, "Вы снова будете получать приглашения для роли «[role]».")
	feedback_add_details("admin_verb","TBeSpecialIgnore") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/verb/change_ui()
	set name = "Change UI"
	set category = "Preferences"
	set desc = "Настроить пользовательский интерфейс."

	if(!ishuman(usr))
		to_chat(usr, "Эта настройка доступна только для людей.")
		return

	var/UI_style_new = input(usr, "Выберите стиль (для настройки цвета рекомендуется White):") as null|anything in sortList(global.available_ui_styles)
	if(!UI_style_new)
		return

	var/UI_alpha_new = input(usr, "Укажите новое значение прозрачности (Alpha) интерфейса от 50 до 255:") as num
	if(!UI_alpha_new || !(UI_alpha_new <= 255 && UI_alpha_new >= 50))
		return

	var/UI_color_new = input(usr, "Выберите цвет интерфейса (тёмные цвета не рекомендуются):") as color|null
	if(!UI_color_new)
		return

	var/datum/hud/hud = usr.hud_used

	//update UI
	var/list/screens = hud.main + hud.adding + hud.hotkeybuttons

	for(var/atom/movable/screen/complex/complex as anything in hud.complex)
		screens += complex.screens

	var/ui_style = ui_style2icon(UI_style_new)
	var/list/icon_states = icon_states(ui_style) // so it wont break hud with dmi that has no specific icon_state.

	hud.ui_style = ui_style
	hud.ui_color = UI_color_new
	hud.ui_alpha = UI_alpha_new

	for(var/atom/movable/screen/screen as anything in screens)
		if(screen.alpha && (screen.icon_state in icon_states))
			screen.update_by_hud(hud)

	if(tgui_alert(usr, "Нравится результат? Сохранить изменения?",, list("Да", "Нет")) == "Да")
		prefs.UI_style = UI_style_new
		prefs.UI_style_alpha = UI_alpha_new
		prefs.UI_style_color = UI_color_new
		prefs.save_preferences()
		to_chat(usr, "Настройки интерфейса сохранены.")
		return

	hud.ui_style = ui_style2icon(prefs.UI_style)
	hud.ui_color = prefs.UI_style_color
	hud.ui_alpha = prefs.UI_style_alpha

	for(var/atom/movable/screen/screen as anything in screens)
		if(screen.alpha && (screen.icon_state in icon_states))
			screen.update_by_hud(hud)

/client/verb/toggle_lobby_animation()
	set name = "Toggle Lobby Animation"
	set category = "Preferences"
	set desc = "Переключить анимацию в лобби."
	prefs.lobbyanimation = !prefs.lobbyanimation
	prefs.save_preferences()
	if(isnewplayer(mob))
		var/mob/dead/new_player/M = mob
		M.show_titlescreen()
	if(prefs.lobbyanimation)
		to_chat(src, "Анимация в лобби включена.")
	else
		to_chat(src, "Анимация в лобби выключена.")

/client/verb/toggle_anim_attacks()
	set name = "Show/Hide Melee Animations"
	set category = "Preferences"
	set desc = "Переключить отображение анимаций ближнего боя."
	prefs.toggles ^= SHOW_ANIMATIONS
	prefs.save_preferences()
	to_chat(src, "Вы [(prefs.toggles & SHOW_ANIMATIONS) ? "теперь" : "больше не"] видите анимации ближнего боя.")
	feedback_add_details("admin_verb","MAA") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/verb/toggle_progress_bar()
	set name = "Show/Hide Progress Bar"
	set category = "Preferences"
	set desc = "Переключить отображение индикатора прогресса."
	prefs.toggles ^= SHOW_PROGBAR
	prefs.save_preferences()
	to_chat(src, "Вы [(prefs.toggles & SHOW_PROGBAR) ? "теперь" : "больше не"] видите индикаторы прогресса.")
	feedback_add_details("admin_verb","PRB") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/verb/set_ckey_show()
	set name = "Show/Hide Ckey"
	set desc = "Переключить отображение вашего сикея в LOOC и чате мёртвых."
	set category = "Preferences"
	prefs.chat_toggles ^= CHAT_CKEY
	prefs.save_preferences()
	to_chat(src, "Вы [(prefs.chat_toggles & CHAT_CKEY) ? "теперь" : "больше не"] показываете свой сикей в LOOC и чате мёртвых.")
	feedback_add_details("admin_verb","SC") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/verb/toggle_ambient_occlusion()
	set name = "Toggle Ambient Occlusion"
	set category = "Preferences"
	set desc = "Переключить затенение (AO)."

	prefs.ambientocclusion = !prefs.ambientocclusion
	to_chat(src, "Затенение (AO): [prefs.ambientocclusion ? "Включено" : "Выключено"].")
	prefs.save_preferences()
	update_plane_masters(/atom/movable/screen/plane_master/game_world)
	feedback_add_details("admin_verb","TAC")

/client/verb/toggle_emissive_lighting()
	set name = "Lighting: Emissive Lighting"
	set category = "Preferences"
	set desc = "Переключить свечение экранов и индикаторов."

	prefs.emissive_lighting = !prefs.emissive_lighting
	to_chat(src, "Свечение экранов: [prefs.emissive_lighting ? "Включено" : "Выключено"].")
	prefs.save_preferences()
	update_plane_masters(/atom/movable/screen/plane_master/emissive_mask)
	update_plane_masters(/atom/movable/screen/plane_master/emissive_visibility)
	update_plane_masters(/atom/movable/screen/plane_master/emissive)
	feedback_add_details("admin_verb", "EMLI")

/client/verb/set_glow_level()
	set name = "Lighting: Glow Level"
	set category = "Preferences"

	var/new_setting = input(src, "Выберите уровень свечения источников света:") as null|anything in list("Выключено", "Низкий", "Средний (по умолчанию)", "Высокий")
	if(!new_setting)
		return

	switch(new_setting)
		if("Выключено")
			prefs.glowlevel = GLOW_DISABLE
		if("Низкий")
			prefs.glowlevel = GLOW_LOW
		if("Средний (по умолчанию)")
			prefs.glowlevel = GLOW_MED
		if("Высокий")
			prefs.glowlevel = GLOW_HIGH

	to_chat(src, "Уровень свечения: [new_setting].")
	prefs.save_preferences()
	update_plane_masters(/atom/movable/screen/plane_master/lamps_selfglow)
	feedback_add_details("admin_verb","LGL")

/client/verb/toggle_lamp_exposure()
	set name = "Lighting: Lamp Exposure"
	set category = "Preferences"

	prefs.lampsexposure = !prefs.lampsexposure
	to_chat(src, "Экспозиция ламп: [prefs.lampsexposure ? "Включена" : "Выключена"].")
	prefs.save_preferences()
	update_plane_masters(/atom/movable/screen/plane_master/exposure)
	feedback_add_details("admin_verb","LEXP")

/client/verb/toggle_lamps_glare()
	set name = "Lighting: Lamp Glare"
	set category = "Preferences"

	prefs.lampsglare = !prefs.lampsglare
	to_chat(src, "Блики ламп: [prefs.lampsglare ? "Включены" : "Выключены"].")
	prefs.save_preferences()
	update_plane_masters(/atom/movable/screen/plane_master/lamps_glare)
	feedback_add_details("admin_verb","GLR")

/client/verb/eye_blur_effect()
	set name = "Blur effect"
	set category = "Preferences"

	prefs.eye_blur_effect = !prefs.eye_blur_effect
	to_chat(src, "Эффект размытия: [prefs.eye_blur_effect ? "Включён" : "Старый вариант"].")
	prefs.save_preferences()
	update_plane_masters(/atom/movable/screen/plane_master/game_world)
	feedback_add_details("admin_verb","EBE")

/client/verb/set_parallax_quality()
	set name = "Set Parallax Quality"
	set category = "Preferences"
	set desc = "Выбрать качество параллакса космоса."

	var/new_setting = input(src, "Качество параллакса:") as null|anything in list("Выключен", "Низкий", "Средний", "Высокий", "Безумный")
	if(!new_setting)
		return

	switch(new_setting)
		if("Выключен")
			prefs.parallax = PARALLAX_DISABLE
		if("Низкий")
			prefs.parallax = PARALLAX_LOW
		if("Средний")
			prefs.parallax = PARALLAX_MED
		if("Высокий")
			prefs.parallax = PARALLAX_HIGH
		if("Безумный")
			prefs.parallax = PARALLAX_INSANE

	to_chat(src, "Параллакс (космос): [new_setting].")
	prefs.save_preferences()
	feedback_add_details("admin_verb","TPX")

	if (mob && mob.hud_used)
		mob.hud_used.update_parallax_pref()

/client/verb/toggle_ghost_sight()
	set name = "Change Ghost Sight Options"
	set category = "Preferences"
	set desc = "Переключить отображение эмоций всех существ, только ручных эмоций или только эмоций ближайших существ."

	var/new_setting = input(src, "Параметры зрения призрака:") as null|anything in list("Абсолютно все эмоции", "Только ручные эмоции", "Только эмоции ближайших существ")
	if(!new_setting)
		return

	switch(new_setting)
		if("Абсолютно все эмоции")
			to_chat(src, "Будучи призраком, вы теперь видите абсолютно все эмоции в мире.")
			prefs.chat_ghostsight = CHAT_GHOSTSIGHT_ALL
		if("Только ручные эмоции")
			to_chat(src, "Будучи призраком, вы теперь видите только ручные эмоции (me, *emote и т. п.) во всём мире.")
			prefs.chat_ghostsight = CHAT_GHOSTSIGHT_ALLMANUAL
		if("Только эмоции ближайших существ")
			to_chat(src, "Будучи призраком, вы теперь видите эмоции только ближайших существ.")
			prefs.chat_ghostsight = CHAT_GHOSTSIGHT_NEARBYMOBS

	prefs.save_preferences()
	feedback_add_details("admin_verb","CGSO") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/verb/toggle_fancy_tgui()
	set name = "Toggle Fancy TGUI"
	set category = "Preferences"
	set desc = "Переключить улучшенный режим окон TGUI."

	prefs.tgui_fancy = !prefs.tgui_fancy
	prefs.save_preferences()
	feedback_add_details("admin_verb", "TFTGUI")

/client/verb/toggle_tooltip()
	set name = "Tooltip: Show/Hide"
	set category = "Preferences"
	set desc = "Переключить подсказки с названиями предметов."

	prefs.tooltip = !prefs.tooltip

	if(prefs.tooltip)
		tooltip.set_state(TRUE)
	else
		tooltip.set_state(FALSE)

	prefs.save_preferences()
	to_chat(src, "Подсказки предметов [prefs.tooltip ? "включены" : "выключены"].")
	feedback_add_details("admin_verb", "TTIP")

/client/verb/change_font_tooltip()
	set name = "Tooltip: Change Font"
	set category = "Preferences"
	set desc = "Изменить шрифт подсказок предметов."

	var/list/fonts = list("System", "Fixedsys", "Small Fonts", "Times New Roman", "Serif", "Verdana", "Свой шрифт")

	var/font = input(usr, "Шрифт подсказок предметов:", "Шрифт", prefs.tooltip_font) as null|anything in fonts | prefs.tooltip_font

	if(font == "Свой шрифт")
		font = sanitize(input("Введите название шрифта, установленного на вашем компьютере:", "Шрифт") as null|text)

	if(!font)
		return

	prefs.tooltip_font = font

	prefs.save_preferences()
	feedback_add_details("admin_verb", "FTIP")

/client/verb/change_size_tooltip()
	set name = "Tooltip: Change Size"
	set category = "Preferences"
	set desc = "Изменить размер шрифта подсказок предметов."

	prefs.tooltip_size = input(usr, "Введите размер шрифта подсказок предметов:") as num

	tooltip.font_size = prefs.tooltip_size
	prefs.save_preferences()
	feedback_add_details("admin_verb", "LTIP")

/client/verb/toggle_outline()
	set name = "Toggle Outline"
	set category = "Preferences"
	set desc = "Переключить обводку объектов."

	prefs.outline_enabled = !prefs.outline_enabled
	prefs.save_preferences()
	to_chat(src, "Обводка [prefs.outline_enabled ? "включена" : "выключена"].")
	feedback_add_details("admin_verb", "TO")

/client/verb/change_outline_color()
	set name = "Change Outline Color"
	set category = "Preferences"
	set desc = "Изменить цвет обводки объектов."

	var/pickedOutlineColor = input(usr, "Выберите цвет обводки.", "Общие настройки", prefs.outline_color) as color|null
	if(!pickedOutlineColor)
		return
	prefs.outline_color = pickedOutlineColor
	prefs.save_preferences()
	to_chat(src, "Цвет обводки изменён.")
	feedback_add_details("admin_verb", "COC")

/client/verb/toggle_eorg()
	set name = "Toggle End of Round Deathmatch"
	set category = "Preferences"
	set desc = "В конце раунда вы будете телепортированы на арену Громового купола, чтобы свободно сразиться с коллегами."

	prefs.eorg_enabled = !prefs.eorg_enabled
	prefs.save_preferences()
	to_chat(src, "В конце раунда вы [prefs.eorg_enabled ? "будете" : "не будете"] телепортированы на Громовой купол.")
	feedback_add_details("admin_verb", "ED")

/client/verb/toggle_runechat()
	set name = "Toggle Runechat (Above-Head-Speech)"
	set category = "Preferences"
	prefs.show_runechat = !prefs.show_runechat

	to_chat(src, "Чат над головой [prefs.show_runechat ? "включён" : "выключен"].")
	feedback_add_details("admin_verb", "TRC")

/client/verb/toggle_hotkeys_mode()
	set name = "Toggle Hotkeys Mode"
	set category = "Preferences"

	prefs.toggle_hotkeys_mode()
	if(prefs.hotkeys)
		to_chat(src, "Режим горячих клавиш переключён: при клике в окно игры фокус будет переключён на окно игры.")
	else
		to_chat(src, "Режим горячих клавиш переключён: при клике в окно игры фокус останется на чате.")
	feedback_add_details("admin_verb", "thm")

/client/verb/edit_emote_panel()
	set name = "Edit Emote Panel"
	set category = "Preferences"

	if(!emote_panel_editor)
		emote_panel_editor = new /datum/emote_panel_editor(src)
	emote_panel_editor.tgui_interact(usr)

