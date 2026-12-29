/datum/preferences/proc/ShowGeneral(mob/user)
	var/datum/species/specie_obj = all_species[species]
	var/height_label = height
	switch(height)
		if(HUMANHEIGHT_SHORTEST)
			height_label = "Очень низкий"
		if(HUMANHEIGHT_SHORT)
			height_label = "Низкий"
		if(HUMANHEIGHT_MEDIUM)
			height_label = "Средний"
		if(HUMANHEIGHT_TALL)
			height_label = "Высокий"
		if(HUMANHEIGHT_TALLEST)
			height_label = "Очень высокий"
	var/nt_relation_label = nanotrasen_relation
	switch(nanotrasen_relation)
		if("Loyal")
			nt_relation_label = "Лояльное"
		if("Supportive")
			nt_relation_label = "Благосклонное"
		if("Neutral")
			nt_relation_label = "Нейтральное"
		if("Skeptical")
			nt_relation_label = "Скептическое"
		if("Opposed")
			nt_relation_label = "Враждебное"
	. =  "<table cellspacing='0' width='100%'>"	//Main body table start
	. += 	"<tr>"
	. += 		"<td width='340px' height='320px' style='padding-left:25px'>"

	//General
	. += 			"<table width='100%' cellpadding='5' cellspacing='0'>"	//General table start
	. += 				"<tr valign='top'>"
	. += 					"<td colspan='2'>"
	. += 						"<b>Имя:</b> "
	. += 						"<a href='byond://?_src_=prefs;preference=name;task=input'><b>[real_name]</b></a>"
	. += 						"<br>(<a href='byond://?_src_=prefs;preference=name;task=random'>Случайное имя</a>)"
	. += 						"(<a href='byond://?_src_=prefs;preference=name'>Всегда случайное имя: [be_random_name ? "Да" : "Нет"]</a>)"
	. += 						"<br><b>Возраст:</b> <a href='byond://?_src_=prefs;preference=age;task=input'>[age]</a>"
	if(!specie_obj.flags[NO_GENDERS])
		. += 					"<br><b>Пол:</b> <a href='byond://?_src_=prefs;preference=gender'><b>[gender == MALE ? "Мужской" : "Женский"]</b></a>"
	if(species == IPC)  // only ipc can change their voice at this moment
		. += 					"<br><b>Голос:</b> <a href='byond://?_src_=prefs;preference=gendervoice'><b>[neuter_gender_voice == MALE ? "Мужской" : "Женский"]</b></a>"
	if(specie_obj.flags[HAS_BODYTYPE_SELECTION] && (gender == FEMALE))
		. += 					"<br><b>Телосложение:</b> <a href='byond://?_src_=prefs;preference=bodytype'><b>[bodytype_name == AVERAGE_BODYTYPE ? "Обычное" : "Стройное"]</b></a>"
	. += 						"<br><b>Рост:</b> <a href='byond://?_src_=prefs;preference=height;task=input'>[height_label]</a>"
	. += 						"<br><b>Случайный слот персонажа:</b> <a href='byond://?_src_=prefs;preference=randomslot'><b>[randomslot ? "Да" : "Нет"]</b></a>"
	. += 						"<hr>"
	. += 					"</td>"
	. += 				"</tr>"

	//Character setup menu
	. += 				"<tr>"
	. += 					"<td>"
	. += 						"<center>"
	. += 						"<b>Настройка персонажа</b>"
	. += 						"<br>"
	. += 						"[submenu_type=="body"?"<b>Тело</b>":"<a href=\"byond://?src=\ref[user];preference=body\">Тело</a>"] - "
	. += 						"[submenu_type=="organs"?"<b>Органы</b>":"<a href=\"byond://?src=\ref[user];preference=organs\">Органы</a>"] - "
	. += 						"[submenu_type=="appearance"?"<b>Внешность</b>":"<a href=\"byond://?src=\ref[user];preference=appearance\">Внешность</a>"] - "
	. += 						"[submenu_type=="gear"?"<b>Экипировка</b>":"<a href=\"byond://?src=\ref[user];preference=gear\">Экипировка</a>"]"
	. += 						"</center>"
	. += 						"<br>"
	. += 						"<table border width='100%' background='opacity7.png' bordercolor='5A6E7D' cellspacing='0'>"	//Submenu table start
	. += 							"<tr valign='top'>"
	. += 								"<td height='180px'>"

	switch(submenu_type)	//Submenu
		//Body
		if("body")
			. += "Тело: <a href='byond://?_src_=prefs;preference=all;task=random'>&reg;</a>"
			. += "<br>Раса: <a href='byond://?src=\ref[user];preference=species;task=input'>[species]</a>"
			. += "<br>Дополнительный язык: <a href='byond://?src=\ref[user];preference=language;task=input'>[language]</a>"
			. += "<br>Страховка: <a href='byond://?src=\ref[user];preference=insurance;task=input'>[insurance]</a>"
			if(specie_obj.flags[HAS_SKIN_TONE])
				var/datum/skin_tone/tone = global.skin_tones_by_name[s_tone]
				. += "<br>Оттенок кожи: <a href='byond://?_src_=prefs;preference=s_tone;task=input'>[CASE(tone, NOMINATIVE_CASE)]</a>"

		//Organs
		if("organs")
			. += "Конечности и внутренние органы: <a href='byond://?src=\ref[user];preference=organs;task=input'>Настроить</a>"

			//(display limbs below)
			var/ind = 0
			for(var/name in organ_data)
				//world << "[ind] \ [organ_data.len]"
				var/status = organ_data[name]
				if(status == "cyborg")
					++ind
					switch(name)
						if(BP_L_ARM)
							. += "<li>Механический протез левой руки</li>"
						if(BP_R_ARM)
							. += "<li>Механический протез правой руки</li>"
						if(BP_L_LEG)
							. += "<li>Механический протез левой ноги</li>"
						if(BP_R_LEG)
							. += "<li>Механический протез правой ноги</li>"
						else
							. += "<li>Механический протез ([parse_zone(name)])</li>"
				else if(status == "amputated")
					++ind
					switch(name)
						if(BP_L_ARM)
							. += "<li>Ампутирована левая рука</li>"
						if(BP_R_ARM)
							. += "<li>Ампутирована правая рука</li>"
						if(BP_L_LEG)
							. += "<li>Ампутирована левая нога</li>"
						if(BP_R_LEG)
							. += "<li>Ампутирована правая нога</li>"
						else
							. += "<li>Ампутировано ([parse_zone(name)])</li>"
				else if(status == "cybernetic")
					++ind
					switch(name)
						if(O_HEART)
							. += "<li>Кибернетическое сердце</li>"
						if(O_EYES)
							. += "<li>Кибернетические глаза</li>"
						if(O_LUNGS)
							. += "<li>Кибернетические лёгкие</li>"
						if(O_LIVER)
							. += "<li>Кибернетическая печень</li>"
						if(O_KIDNEYS)
							. += "<li>Кибернетические почки</li>"
						else
							. += "<li>Кибернетический орган ([parse_zone(name)])</li>"
			if(species == IPC)
				. += "<br>Голова: <a href='byond://?src=\ref[user];preference=ipc_head;task=input'>[ipc_head]</a>"

			if(!ind)
				. += "<br>\[...\]"
		//Appearance
		if("appearance")
			if(species == IPC)
				. += "<b>Экран IPC</b>"
			else
				. += "<b>Волосы</b>"
			. += "<br>"
			if(specie_obj.flags[HAS_HAIR_COLOR])
				. += "<a href='byond://?_src_=prefs;preference=hair;task=input'>Изменить цвет</a> [color_square(r_hair, g_hair, b_hair)]"
				. += " Стиль: <a class='white' href='byond://?_src_=prefs;preference=h_style_left;task=input'><</a> <a class='white' href='byond://?_src_=prefs;preference=h_style_right;task=input'>></a> <a href='byond://?_src_=prefs;preference=h_style;task=input'>[h_style]</a><br>"
				. += "<b>Градиент</b>"
				. += "<br><a href='byond://?_src_=prefs;preference=grad_color;task=input'>Изменить цвет</a> [color_square(r_grad, g_grad, b_grad)] "
				. += " Стиль: <a class='white' href='byond://?_src_=prefs;preference=grad_style_left;task=input'><</a> <a class='white' href='byond://?_src_=prefs;preference=grad_style_right;task=input'>></a> <a href='byond://?_src_=prefs;preference=grad_style;task=input'>[grad_style]</a><br>"
			else
				. += " Стиль: <a class='white' href='byond://?_src_=prefs;preference=h_style_left;task=input'><</a> <a class='white' href='byond://?_src_=prefs;preference=h_style_right;task=input'>></a> <a href='byond://?_src_=prefs;preference=h_style;task=input'>[h_style]</a><br>"
			. += "<b>Борода и усы</b>"
			. += "<br><a href='byond://?_src_=prefs;preference=facial;task=input'>Изменить цвет</a> [color_square(r_facial, g_facial, b_facial)]"
			. += " Стиль: <a class='white' href='byond://?_src_=prefs;preference=f_style_left;task=input'><</a> <a class='white' href='byond://?_src_=prefs;preference=f_style_right;task=input'>></a> <a href='byond://?_src_=prefs;preference=f_style;task=input'>[f_style]</a><br>"
			. += "<b>Глаза</b>"
			. += "<br><a href='byond://?_src_=prefs;preference=eyes;task=input'>Изменить цвет</a> [color_square(r_eyes, g_eyes, b_eyes)]<br>"

			if(specie_obj.flags[HAS_SKIN_COLOR])
				. += "<b>Цвет тела</b>"
				. += "<br><a href='byond://?_src_=prefs;preference=skin;task=input'>Изменить цвет</a> [color_square(r_skin, g_skin, b_skin)]<br>"
			if(species == UNATHI)
				. += "<b>Цвет живота и челюсти</b>"
				. += "<br><a href='byond://?_src_=prefs;preference=belly;task=input'>Изменить цвет</a> [color_square(r_belly, g_belly, b_belly)]"

		//Gear
		if("gear")
			. += "<b>Экипировка:</b><br>"
			if(specie_obj.flags[HAS_UNDERWEAR])
				. += "Нижнее бельё: <a href ='byond://?_src_=prefs;preference=underwear;task=input'>[underwear ? underwear_t[underwear] : "Нет"]</a><br>"
				. += "Майка: <a href='byond://?_src_=prefs;preference=undershirt;task=input'>[undershirt ? undershirt_t[undershirt] : "Нет"]</a><br>"
				if(undershirt)
					. += "Принт на майке: <a href='byond://?_src_=prefs;preference=undershirt_print;task=input'>[undershirt_print ? undershirt_print : "Нет"]</a><br>"
				. += "Носки: <a href='byond://?_src_=prefs;preference=socks;task=input'>[socks ? socks_t[socks] : "Нет"]</a><br>"
			. += "Тип рюкзака: <a href ='byond://?_src_=prefs;preference=bag;task=input'>[backbaglist[backbag]]</a><br>"
			. += "Униформа с юбкой: <a href ='byond://?_src_=prefs;preference=use_skirt;task=input'>[use_skirt ? "Да" : "Нет"]</a><br>"
			. += "Стиль комбинезона: <a href='byond://?_src_=prefs;preference=jumpsuit_style;task=input'>[jumpsuit_style == POLY_STYLE_JOB ? "По профессии" : poly_style_name(jumpsuit_style)]</a><br>"
			if(jumpsuit_style != POLY_STYLE_JOB)
				. += "<table style='margin-left:8px;border-spacing:0 2px'>"
				if(species != VOX)
					if(is_poly_white_base(jumpsuit_style))
						. += "<tr><td>Основа:&nbsp;</td><td><a href='byond://?_src_=prefs;preference=jumpsuit_base_color;task=input'><font color='[jumpsuit_base_color]'>&#9608;&#9608;</font></a></td></tr>"
					if(jumpsuit_style != POLY_STYLE_TURT)
						. += "<tr><td>Узор:&nbsp;</td><td><a href='byond://?_src_=prefs;preference=jumpsuit_pattern;task=input'>[jumpsuit_pattern ? (poly_pattern_display[jumpsuit_pattern] || jumpsuit_pattern) : "Нет"]</a></td></tr>"
				else
					. += "<tr><td>Основа:&nbsp;</td><td><a href='byond://?_src_=prefs;preference=jumpsuit_base_color;task=input'><font color='[jumpsuit_base_color]'>&#9608;&#9608;</font></a></td></tr>"
				. += "<tr><td>Акцент:&nbsp;</td><td><a href='byond://?_src_=prefs;preference=jumpsuit_color;task=input'><font color='[jumpsuit_color]'>&#9608;&#9608;</font></a></td></tr>"
				. += "</table>"
			. += "Рингтон КПК: <a href ='byond://?_src_=prefs;preference=ringtone;task=input'>[chosen_ringtone]</a>"

	. += 								"</td>"
	. += 							"</tr>"
	. += 						"</table>"	//Submenu table end
	. += 					"</td>"
	. += 				"</tr>"

	. += 			"</table>"	//General table end
	. += 		"</td>"

	. += 		"<td width='300px' height='300px' valign='top'>"
	. += 			"<table width='100%' cellpadding='5'>"	//Backstory table start
	. += 				"<tr>"
	. += 					"<td>"

	//Backstory
	. += 						"<b>Биография:</b>"
	. += 						"<br>Отношение к НаноТрейзен: <a href ='byond://?_src_=prefs;preference=nt_relation;task=input'>[nt_relation_label]</a>"
	. += 						"<br>Родная система: <a href='byond://?src=\ref[user];preference=home_system;task=input'>[home_system]</a>"
	. += 						"<br>Гражданство: <a href='byond://?src=\ref[user];preference=citizenship;task=input'>[citizenship]</a>"
	. += 						"<br>Фракция: <a href='byond://?src=\ref[user];preference=faction;task=input'>[faction]</a>"
	. += 						"<br>Религия: <a href='byond://?src=\ref[user];preference=religion;task=input'>[religion]</a>"
	if(species == VOX)
		. += 						"<br>Ранг: <a href='byond://?src=\ref[user];preference=vox_rank;task=input'>[vox_rank]</a>"
	. += 						"<br>"

	if(jobban_isbanned(user, "Records"))
		. += 					"<br><b>Вам запрещено использовать записи персонажа.</b><br>"
	else
		. += 					"<br><b>Записи:</b>"
		. += 					"<br>Медицинские записи:"
		. += 					" <a href=\"byond://?src=\ref[user];preference=records;task=med_record\">[length(med_record)>0?"[copytext_char(med_record, 1, 3)]...":"\[...\]"]</a>"
		. += 					"<br>Записи службы безопасности:"
		. += 					" <a href=\"byond://?src=\ref[user];preference=records;task=sec_record\">[length(sec_record)>0?"[copytext_char(sec_record, 1, 3)]...":"\[...\]"]</a>"
		. += 					"<br>Записи о трудоустройстве:"
		. += 					" <a href=\"byond://?src=\ref[user];preference=records;task=gen_record\">[length(gen_record)>0?"[copytext_char(gen_record, 1, 3)]...":"\[...\]"]</a>"

	. += 						"<br><br>"

	. += 						"<b>Описание внешности:</b>"
	. += 						" <a href='byond://?src=\ref[user];preference=flavor_text;task=input'>[length(flavor_text)>0?"[copytext_char(flavor_text, 1, 3)]...":"\[...\]"]</a>"
	. += 					"</td>"
	. += 				"</tr>"
	. += 			"</table>"	//Backstory table end
	. += 		"</td>"
	. += 	"</tr>"
	. += "</table>"	//Main body table end

/proc/color_square(red, green, blue, hex)
	var/color = hex ? hex : "#[num2hex(red, 2)][num2hex(green, 2)][num2hex(blue, 2)]"
	return "<font face='fixedsys' size='3' color='[color]'><table border cellspacing='0' style='display:inline;' bgcolor='[color]'><tr><td width='20' height='15'></td></tr></table></font>"

/datum/preferences/proc/process_link_general(mob/user, list/href_list)
	switch(href_list["preference"])
		if("records")
			switch(href_list["task"])
				if("med_record")
					var/medmsg = sanitize(input(usr,"Введите ваши медицинские записи здесь.","Медицинские записи",input_default(med_record)) as message, MAX_PAPER_MESSAGE_LEN, extra = FALSE)

					if(medmsg != null)
						med_record = medmsg

				if("sec_record")
					var/secmsg = sanitize(input(usr,"Введите записи службы безопасности здесь.","Записи службы безопасности",input_default(sec_record)) as message, MAX_PAPER_MESSAGE_LEN, extra = FALSE)

					if(secmsg != null)
						sec_record = secmsg

				if("gen_record")
					var/genmsg = sanitize(input(usr,"Введите записи о трудоустройстве здесь.","Записи о трудоустройстве",input_default(gen_record)) as message, MAX_PAPER_MESSAGE_LEN, extra = FALSE)

					if(genmsg != null)
						gen_record = genmsg

	var/datum/species/specie_obj = all_species[species]

	switch(href_list["task"])
		if("random")
			switch(href_list["preference"])
				if("name")
					real_name = random_name(gender)
				if("age")
					age = rand(specie_obj.min_age, specie_obj.max_age)
				if("height")
					height = HUMANHEIGHT_MEDIUM
				if("hair")
					r_hair = rand(0,255)
					g_hair = rand(0,255)
					b_hair = rand(0,255)
				if("h_style")
					h_style = random_hair_style(gender, species, ipc_head)
				if("facial")
					r_facial = rand(0,255)
					g_facial = rand(0,255)
					b_facial = rand(0,255)
				if("f_style")
					f_style = random_facial_hair_style(gender, species)
				if("underwear")
					underwear = rand(0, underwear_t.len)
				if("undershirt")
					undershirt = rand(0, undershirt_t.len)
				if("undershirt_print")
					undershirt_print = prob(50) ? pick(undershirt_prints_t) : null
				if("socks")
					socks = rand(0, socks_t.len)
				if("eyes")
					r_eyes = rand(0,255)
					g_eyes = rand(0,255)
					b_eyes = rand(0,255)
				if("s_tone")
					s_tone = random_skin_tone()
				if("s_color")
					r_skin = rand(0,255)
					g_skin = rand(0,255)
					b_skin = rand(0,255)
				if("bag")
					backbag = rand(1, backbaglist.len)
				if("use_skirt")
					use_skirt = pick(TRUE, FALSE)
				if("ringtone")
					chosen_ringtone = pick(global.ringtones_by_names)
				if("all")
					randomize_appearance_for()	//no params needed
		if("input")
			switch(href_list["preference"])
				if("name")
					var/new_name = sanitize_name(input(user, "Выберите имя персонажа:", "Имя персонажа", real_name) as text|null)
					if(new_name)
						real_name = new_name
					else
						to_chat(user, "<font color='red'>Недопустимое имя. Имя должно содержать от 2 до [MAX_NAME_LEN] символов и состоять только из латинских букв A-Z, a-z, а также символов -, ' и .</font>")

				if("age")
					var/new_age = input(user, "Выберите возраст персонажа:\n([specie_obj.min_age]-[specie_obj.max_age])", "Возраст персонажа", age) as num|null
					if(new_age)
						age = max(min( round(text2num(new_age)), specie_obj.max_age), specie_obj.min_age)

				if("height")
					var/list/height_choices = list(
						"Очень низкий" = HUMANHEIGHT_SHORTEST,
						"Низкий" = HUMANHEIGHT_SHORT,
						"Средний" = HUMANHEIGHT_MEDIUM,
						"Высокий" = HUMANHEIGHT_TALL,
						"Очень высокий" = HUMANHEIGHT_TALLEST
					)
					var/current_height_label = "Средний"
					for(var/label in height_choices)
						if(height_choices[label] == height)
							current_height_label = label
							break
					var/new_height = input(user, "Выберите рост персонажа:", "Рост персонажа", current_height_label) as null|anything in height_choices
					if(new_height)
						height = height_choices[new_height]

				if("species")
					var/list/new_species = list(HUMAN)
					var/prev_species = species
					var/whitelisted = 0

					if(config.usealienwhitelist) //If we're using the whitelist, make sure to check it!
						for(var/S in whitelisted_species)
							if(is_alien_whitelisted(user,S))
								new_species += S
								whitelisted = 1
						if(!whitelisted)
							tgui_alert(user, "Вы не можете сменить расу, так как для этого требуется вайтлист. Если вы хотите попасть в вайтлист, загляните на наш форум.")
					else //Not using the whitelist? Aliens for everyone!
						new_species = whitelisted_species

					species = input("Выберите расу:", "Создание персонажа", prev_species) in new_species
					specie_obj = all_species[species]

					if(prev_species != species)
						f_style = random_facial_hair_style(gender, species)
						h_style = random_hair_style(gender, species, ipc_head)
						neuter_gender_voice = MALE
						age = rand(specie_obj.min_age, specie_obj.max_age)
						ResetJobs()
						UpdateAllowedQuirks()
						ResetQuirks()
						gender = MALE
						if(specie_obj.flags[NO_GENDERS])
							gender = NEUTER
						if(language && language != "None")
							var/datum/language/lang = all_languages[language]
							if(!(species in lang.allowed_speak))
								language = "None"
						if(gender == FEMALE)
							bodytype_name = specie_obj.females_standard_bodytype
						else
							bodytype_name = AVERAGE_BODYTYPE

				if("language")
					var/list/new_languages = list("None")
					var/datum/species/S = all_species[species]
					for(var/L in all_languages)
						var/datum/language/lang = all_languages[L]
						if(!(lang.flags & RESTRICTED) && (S.name in lang.allowed_speak))
							new_languages += lang.name

					language = input("Выберите дополнительный язык:", "Создание персонажа", language) in new_languages


				if("insurance")
					insurance = input("Выберите уровень страховки:", "Создание персонажа", insurance) in SSeconomy.insurance_prices

				if("hair")
					if(!specie_obj.flags[HAS_HAIR_COLOR])
						return
					var/new_hair = input(user, "Выберите цвет волос персонажа:", "Цвет волос персонажа", rgb(r_hair, g_hair, b_hair)) as color|null
					if(new_hair)
						r_hair = hex2num(copytext(new_hair, 2, 4))
						g_hair = hex2num(copytext(new_hair, 4, 6))
						b_hair = hex2num(copytext(new_hair, 6, 8))

				if("h_style")
					var/list/valid_hairstyles = get_valid_styles_from_cache(hairs_cache)
					if(!length(valid_hairstyles))
						return
					var/new_h_style = input(user, "Выберите причёску персонажа:", "Причёска персонажа", h_style) as null|anything in valid_hairstyles
					if(new_h_style)
						h_style = new_h_style

				if("h_style_left")
					var/list/valid_hairstyles = get_valid_styles_from_cache(hairs_cache)
					if(!length(valid_hairstyles))
						return
					h_style = valid_hairstyles[h_style][LEFT]

				if("h_style_right")
					var/list/valid_hairstyles = get_valid_styles_from_cache(hairs_cache)
					if(!length(valid_hairstyles))
						return
					h_style = valid_hairstyles[h_style][RIGHT]

				if("grad_color")
					if(!specie_obj.flags[HAS_HAIR_COLOR])
						return
					var/new_grad = input(user, "Выберите дополнительный цвет волос персонажа:", "Цвет градиента", rgb(r_grad, g_grad, b_grad)) as color|null
					if(new_grad)
						r_grad = hex2num(copytext(new_grad, 2, 4))
						g_grad = hex2num(copytext(new_grad, 4, 6))
						b_grad = hex2num(copytext(new_grad, 6, 8))

				if("grad_style")
					var/list/valid_gradients = hair_gradients
					var/new_grad_style = input(user, "Выберите стиль градиента волос:", "Стиль градиента", grad_style) as null|anything in valid_gradients
					if(new_grad_style)
						grad_style = new_grad_style

				if("grad_style_left")
					var/list/valid_gradients = hair_gradients
					var/grad_style_num = get_left_right_style_num(LEFT, valid_gradients, grad_style)
					grad_style = valid_gradients[grad_style_num]

				if("grad_style_right")
					var/list/valid_gradients = hair_gradients
					var/grad_style_num = get_left_right_style_num(RIGHT, valid_gradients, grad_style)
					grad_style = valid_gradients[grad_style_num]

				if("facial")
					var/new_facial = input(user, "Выберите цвет бороды и усов персонажа:", "Цвет бороды и усов", rgb(r_facial, g_facial, b_facial)) as color|null
					if(new_facial)
						r_facial = hex2num(copytext(new_facial, 2, 4))
						g_facial = hex2num(copytext(new_facial, 4, 6))
						b_facial = hex2num(copytext(new_facial, 6, 8))

				if("f_style")
					var/list/valid_facialhairstyles = get_valid_styles_from_cache(facial_hairs_cache)
					if(!length(valid_facialhairstyles))
						return
					var/new_f_style = input(user, "Выберите стиль бороды и усов персонажа:", "Стиль бороды и усов", f_style) as null|anything in valid_facialhairstyles
					if(new_f_style)
						f_style = new_f_style

				if("f_style_left")
					var/list/valid_facialhairstyles = get_valid_styles_from_cache(facial_hairs_cache)
					if(!length(valid_facialhairstyles))
						return
					f_style = valid_facialhairstyles[f_style][LEFT]

				if("f_style_right")
					var/list/valid_facialhairstyles = get_valid_styles_from_cache(facial_hairs_cache)
					if(!length(valid_facialhairstyles))
						return
					f_style = valid_facialhairstyles[f_style][RIGHT]

				if("underwear")
					if(!specie_obj.flags[HAS_UNDERWEAR])
						return
					var/new_underwear = input(user, "Выберите нижнее бельё персонажа:", "Настройки персонажа", underwear ? underwear_t[underwear] : "Нет") as null|anything in list("Нет") + underwear_t
					if(new_underwear)
						if(new_underwear == "Нет")
							underwear = 0
						else
							underwear = underwear_t.Find(new_underwear)

				if("undershirt")
					var/new_undershirt = input(user, "Выберите майку персонажа:", "Настройки персонажа", undershirt ? undershirt_t[undershirt] : "Нет") as null|anything in list("Нет") + undershirt_t
					if (new_undershirt)
						if(new_undershirt == "Нет")
							undershirt = 0
						else
							undershirt = undershirt_t.Find(new_undershirt)

				if("undershirt_print")
					var/new_undershirt_print = input(user, "Выберите принт на майке:", "Настройки персонажа", undershirt_print ? undershirt_print : "Нет") as null|anything in list("Нет") + undershirt_prints_t
					if (new_undershirt_print)
						if(new_undershirt_print == "Нет")
							undershirt_print = null
						else
							undershirt_print = new_undershirt_print

				if("socks")
					var/new_socks = input(user, "Выберите носки персонажа:", "Настройки персонажа", socks ? socks_t[socks] : "Нет") as null|anything in list("Нет") + socks_t
					if(new_socks)
						if(new_socks == "Нет")
							socks = 0
						else
							socks = socks_t.Find(new_socks)

				if("eyes")
					var/new_eyes = input(user, "Выберите цвет глаз персонажа:", "Настройки персонажа", rgb(r_eyes, g_eyes, b_eyes)) as color|null
					if(new_eyes)
						r_eyes = hex2num(copytext(new_eyes, 2, 4))
						g_eyes = hex2num(copytext(new_eyes, 4, 6))
						b_eyes = hex2num(copytext(new_eyes, 6, 8))

				if("s_tone")
					if(!specie_obj.flags[HAS_SKIN_TONE])
						return
					var/new_tone = input("Выберите оттенок кожи:", "Настройки персонажа") in global.skin_tones_by_ru_name
					var/datum/skin_tone/T = global.skin_tones_by_ru_name[new_tone]
					s_tone = T.name

				if("skin")
					if(!specie_obj.flags[HAS_SKIN_COLOR])
						return
					var/new_skin = input(user, "Выберите цвет кожи персонажа:", "Настройки персонажа", rgb(r_skin, g_skin, b_skin)) as color|null
					if(new_skin)
						r_skin = hex2num(copytext(new_skin, 2, 4))
						g_skin = hex2num(copytext(new_skin, 4, 6))
						b_skin = hex2num(copytext(new_skin, 6, 8))

				if("belly")
					var/new_belly = input(user, "Выберите цвет живота персонажа:", "Настройки персонажа", rgb(r_belly, g_belly, b_belly)) as color|null
					if(new_belly)
						r_belly = hex2num(copytext(new_belly, 2, 4))
						g_belly = hex2num(copytext(new_belly, 4, 6))
						b_belly = hex2num(copytext(new_belly, 6, 8))

				if("bag")
					var/new_backbag = input(user, "Выберите тип рюкзака персонажа:", "Настройки персонажа", backbaglist[backbag]) as null|anything in backbaglist
					if(new_backbag)
						backbag = backbaglist.Find(new_backbag)

				if("ringtone")
					var/list/pref_ringtones = global.ringtones_by_names + CUSTOM_RINGTONE_NAME
					var/Tone = input(user, "Выберите рингтон:", "Настройки персонажа", chosen_ringtone) as null|anything in pref_ringtones
					if(!Tone)
						return
					if(Tone == CUSTOM_RINGTONE_NAME)
						var/t = sanitize(input(user, "Введите новый рингтон") as message|null, MAX_CUSTOM_RINGTONE_LENGTH, extra = FALSE, ascii_only = TRUE)
						if (!t)
							return
						custom_melody = t

					chosen_ringtone = Tone

				if("use_skirt")
					use_skirt = !use_skirt

				if("jumpsuit_style")
					// Vox has no belt/turt sprites, so offer them only the white-base styles.
					var/list/style_choices = list("По профессии" = POLY_STYLE_JOB)
					for(var/key in global.poly_styles_by_key)
						if(species == VOX && (key == POLY_STYLE_BELT || key == POLY_STYLE_TURT))
							continue
						var/datum/poly_style/S = global.poly_styles_by_key[key]
						style_choices[S.display_name] = key
					var/choice = input(user, "Выберите стиль комбинезона:", "Настройки персонажа") as null|anything in style_choices
					if(choice)
						jumpsuit_style = style_choices[choice]

				if("jumpsuit_pattern")
					// turt is applied automatically by the turt_w style, so it isn't user-selectable here.
					var/list/patterns = list("Нет" = null)
					for(var/key in poly_pattern_display)
						if(key != POLY_PATTERN_TURT)
							patterns[poly_pattern_display[key]] = key
					var/choice = input(user, "Выберите узор комбинезона:", "Настройки персонажа") as null|anything in patterns
					if(!isnull(choice))
						jumpsuit_pattern = patterns[choice]

				if("jumpsuit_color")
					var/list/choices = global.poly_color_palette
					var/choice = input(user, "Выберите акцентный цвет:", "Настройки персонажа") as null|anything in choices
					if(choice)
						jumpsuit_color = global.poly_color_palette[choice]

				if("jumpsuit_base_color")
					var/list/base_choices = global.poly_color_palette
					var/base_choice = input(user, "Выберите основной цвет:", "Настройки персонажа") as null|anything in base_choices
					if(base_choice)
						jumpsuit_base_color = global.poly_color_palette[base_choice]

				if("nt_relation")
					var/list/relation_choices = list(
						"Лояльное" = "Loyal",
						"Благосклонное" = "Supportive",
						"Нейтральное" = "Neutral",
						"Скептическое" = "Skeptical",
						"Враждебное" = "Opposed"
					)
					var/current_relation_label = "Нейтральное"
					for(var/label in relation_choices)
						if(relation_choices[label] == nanotrasen_relation)
							current_relation_label = label
							break
					var/new_relation = input(user, "Выберите отношение к НаноТрейзен. Учтите, что это отражает информацию, которую другие могут узнать из вашего досье, а не истинные взгляды персонажа.", "Отношение к НаноТрейзен", current_relation_label) as null|anything in relation_choices
					if(new_relation)
						nanotrasen_relation = relation_choices[new_relation]

				if("home_system")
					var/choice = input(user, "Выберите родную систему.", "Родная система", home_system) as null|anything in home_system_choices + list("None","Другое") + home_system
					if(!choice)
						return
					if(choice == "Другое")
						var/raw_choice = sanitize_name(input(user, "Введите родную систему.", "Родная система", home_system) as text|null)
						if(raw_choice)
							home_system = raw_choice
						else
							to_chat(user, "<font color='red'>Недопустимое название. Название должно содержать от 2 до [MAX_NAME_LEN] символов и состоять только из латинских букв A-Z, a-z, а также символов -, ' и .</font>")
						return
					home_system = choice

				if("citizenship")
					var/choice = input(user, "Выберите ваше текущее гражданство.", "Гражданство", citizenship) as null|anything in citizenship_choices + list("None","Другое") + citizenship
					if(!choice)
						return
					if(choice == "Другое")
						var/raw_choice = sanitize_name(input(user, "Введите ваше текущее гражданство.", "Гражданство", citizenship) as text|null)
						if(raw_choice)
							citizenship = raw_choice
						else
							to_chat(user, "<font color='red'>Недопустимое название. Название должно содержать от 2 до [MAX_NAME_LEN] символов и состоять только из латинских букв A-Z, a-z, а также символов -, ' и .</font>")
						return
					citizenship = choice

				if("faction")
					var/choice = input(user, "Выберите фракцию, на которую вы работаете.", "Фракция", faction) as null|anything in faction_choices + list("None","Другое") + faction
					if(!choice)
						return
					if(choice == "Другое")
						var/raw_choice = sanitize_name(input(user, "Введите название фракции.", "Фракция", faction) as text|null)
						if(raw_choice)
							faction = raw_choice
						else
							to_chat(user, "<font color='red'>Недопустимое название. Название должно содержать от 2 до [MAX_NAME_LEN] символов и состоять только из латинских букв A-Z, a-z, а также символов -, ' и .</font>")
						return
					faction = choice

				if("religion")
					var/choice = input(user, "Выберите религию.", "Религия", religion) as null|anything in religion_choices + list("None","Другое") + religion
					if(!choice)
						return
					if(choice == "Другое")
						var/raw_choice = sanitize_name(input(user, "Введите название религии.", "Религия", religion) as text|null)
						if(raw_choice)
							religion = raw_choice
						else
							to_chat(user, "<font color='red'>Недопустимое название. Название должно содержать от 2 до [MAX_NAME_LEN] символов и состоять только из латинских букв A-Z, a-z, а также символов -, ' и .</font>")
						return
					religion = choice

				if("vox_rank")
					var/choice = input(user, "Выберите ранг вокса.", "Ранг", vox_rank) as null|anything in rank_choices
					if(!choice)
						return
					vox_rank = choice

				if("flavor_text")
					var/msg = sanitize(input(usr,"Задайте описание внешности персонажа (отображается при осмотре).","Описание внешности", input_default(flavor_text)) as message)

					if(msg != null)
						flavor_text = msg

				if("organs")
					var/menu_type = input(user, "Меню") as null|anything in list("Конечности", "Органы")
					if(!menu_type) return

					switch(menu_type)
						if("Конечности")
							var/limb_name = input(user, "Какую конечность вы хотите изменить?") as null|anything in list("Левая нога", "Правая нога", "Левая рука", "Правая рука")
							if(!limb_name) return

							var/limb = null
							switch(limb_name)
								if("Левая нога")
									limb = BP_L_LEG
								if("Правая нога")
									limb = BP_R_LEG
								if("Левая рука")
									limb = BP_L_ARM
								if("Правая рука")
									limb = BP_R_ARM

							var/new_state = input(user, "Какое состояние конечности вы хотите выбрать?") as null|anything in list("Нормальная", "Ампутирована", "Протез")
							if(!new_state) return

							switch(new_state)
								if("Нормальная")
									organ_data[limb] = null
								if("Ампутирована")
									organ_data[limb] = "amputated"
								if("Протез")
									organ_data[limb] = "cyborg"

						if("Органы")
							var/organ_name = input(user, "Какой внутренний орган вы хотите изменить?") as null|anything in list("Сердце", "Глаза", "Лёгкие", "Печень", "Почки")
							if(!organ_name) return

							var/organ = null
							switch(organ_name)
								if("Сердце")
									organ = O_HEART
								if("Глаза")
									organ = O_EYES
								if("Лёгкие")
									organ = O_LUNGS
								if("Печень")
									organ = O_LIVER
								if("Почки")
									organ = O_KIDNEYS

							var/new_state = input(user, "Какое состояние органа вы хотите выбрать?") as null|anything in list("Нормальный", "Кибернетический")

							if(!new_state) return

							switch(new_state)
								if("Нормальный")
									organ_data[organ] = null
								if("Кибернетический")
									organ_data[organ] = "cybernetic"
				// Choosing a head for an IPC
				if("ipc_head")
					var/list/ipc_heads = list("Default", "Cobalt", "Cathod", "Thorax", "Axon")
					ipc_head = input("Выберите тип головы:", "Создание персонажа", null) in ipc_heads
					h_style = random_hair_style(gender, species, ipc_head)

		else
			switch(href_list["preference"])
				if("gender")
					if(specie_obj.flags[NO_GENDERS])
						gender = NEUTER
						return
					if(gender == MALE)
						gender = FEMALE
						bodytype_name = specie_obj.females_standard_bodytype
					else
						gender = MALE
						bodytype_name = AVERAGE_BODYTYPE

					f_style = random_facial_hair_style(gender, species)
					h_style = random_hair_style(gender, species, ipc_head)

				if("gendervoice")
					neuter_gender_voice = neuter_gender_voice == MALE ? FEMALE : MALE

				if("bodytype")
					if(bodytype_name == AVERAGE_BODYTYPE)
						bodytype_name = SLIM_BODYTYPE
					else
						bodytype_name = AVERAGE_BODYTYPE

				if("randomslot")
					randomslot = !randomslot

				if("name")
					be_random_name = !be_random_name

				if("body")
					submenu_type = "body"

				if("organs")
					submenu_type = "organs"

				if("appearance")
					submenu_type = "appearance"

				if("gear")
					submenu_type = "gear"

/datum/preferences/proc/get_valid_styles_from_cache(list/styles_cache)
	var/hash = "[species][gender][species == IPC ? ipc_head : ""]"
	return styles_cache[hash] || list()

/proc/get_valid_styles_from_cache(styles_cache, species, gender, ipc_head = "Default")
	var/hash = "[species][gender][species == IPC ? ipc_head : ""]"
	return styles_cache[hash] || list()

/datum/preferences/proc/get_left_right_style_num(direction, list/styles_list, style)
	var/style_num = styles_list.Find(style)
	switch(direction)
		if(LEFT)
			style_num = (style_num != 1) ? style_num - 1 : styles_list.len
		if(RIGHT)
			style_num = (style_num != styles_list.len) ? style_num + 1 : 1
	return style_num
