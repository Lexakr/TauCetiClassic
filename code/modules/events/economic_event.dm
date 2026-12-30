
/datum/event/economic_event
	endWhen = 50			//this will be set randomly, later
	announceWhen = 15
	var/event_type = 0
	var/list/cheaper_goods = list()
	var/list/dearer_goods = list()
	var/datum/trade_destination/affected_dest

/datum/event/economic_event/start()
	affected_dest = pickweight(weighted_randomevent_locations)
	if(affected_dest.viable_random_events.len)
		endWhen = rand(60,300)
		event_type = pick(affected_dest.viable_random_events)

		if(!event_type)
			return

		switch(event_type)
			if(RIOTS)
				dearer_goods = list(SECURITY)
				cheaper_goods = list(MINERALS, FOOD)
			if(WILD_ANIMAL_ATTACK)
				cheaper_goods = list(ANIMALS)
				dearer_goods = list(FOOD, BIOMEDICAL)
			if(INDUSTRIAL_ACCIDENT)
				dearer_goods = list(EMERGENCY, BIOMEDICAL, ROBOTICS)
			if(BIOHAZARD_OUTBREAK)
				dearer_goods = list(BIOMEDICAL, VESPENE_GAS)
			if(PIRATES)
				dearer_goods = list(SECURITY, MINERALS)
			if(CORPORATE_ATTACK)
				dearer_goods = list(SECURITY, MAINTENANCE)
			if(ALIEN_RAIDERS)
				dearer_goods = list(BIOMEDICAL, ANIMALS)
				cheaper_goods = list(VESPENE_GAS, MINERALS)
			if(AI_LIBERATION)
				dearer_goods = list(EMERGENCY, VESPENE_GAS, MAINTENANCE)
			if(MOURNING)
				cheaper_goods = list(MINERALS, MAINTENANCE)
			if(CULT_CELL_REVEALED)
				dearer_goods = list(SECURITY, BIOMEDICAL, MAINTENANCE)
			if(SECURITY_BREACH)
				dearer_goods = list(SECURITY)
			if(ANIMAL_RIGHTS_RAID)
				dearer_goods = list(ANIMALS)
			if(FESTIVAL)
				dearer_goods = list(FOOD, ANIMALS)
		for(var/good_type in dearer_goods)
			affected_dest.temp_price_change[good_type] = rand(1,100)
		for(var/good_type in cheaper_goods)
			affected_dest.temp_price_change[good_type] = rand(1,100) / 100

/datum/event/economic_event/announce()
	//copy-pasted from the admin verbs to submit new newscaster messages
	var/datum/feed_message/newMsg = new /datum/feed_message
	newMsg.author = "Ежедневник [system_name_ru()]"
	newMsg.is_admin_message = 1

	//see if our location has custom event info for this event
	newMsg.body = affected_dest.get_custom_eventstring()
	if(!newMsg.body)
		switch(event_type)
			if(RIOTS)
				newMsg.body = "На планете [affected_dest.name] вспыхнули [pick("беспорядки", "массовые волнения")]. Власти призывают к спокойствию, пока [pick("различные стороны конфликта", "мятежники", "миротворческие силы", "«УДАЛЕНО»")] спешно закупают оружие и броню. Тем временем цены на продовольствие и минералы падают — местные предприятия пытаются распродать склады, опасаясь мародёрства."
			if(WILD_ANIMAL_ATTACK)
				newMsg.body = "Местная [pick("дикая природа", "живность", "фауна")] на планете [affected_dest.name] проявляет всё большую агрессию и нападает на окраинные поселения в поисках пищи. Для борьбы с проблемой привлечены профессиональные охотники, однако уже зафиксированы многочисленные пострадавшие."
			if(INDUSTRIAL_ACCIDENT)
				newMsg.body = "[pick("Промышленная авария", "Авария в литейном цеху", "Неисправность оборудования", "Халатность при техобслуживании", "Утечка хладагента", "Разгерметизация трубопровода")] [pick("на заводе", "на производственном объекте", "на электростанции", "на верфях")] в районе [affected_dest.name] привела к серьёзным разрушениям и многочисленным травмам. Восстановительные работы продолжаются."
			if(BIOHAZARD_OUTBREAK)
				newMsg.body = "Из-за [pick("«УДАЛЕНО»", "биологической угрозы", "вспышки заболевания", "неизвестного вируса")] на [affected_dest.name] был введён карантин, что надолго остановило грузоперевозки в секторе. Хотя карантин уже снят, власти запрашивают срочные поставки медикаментов для лечения заражённых и газов на замену загрязнённым запасам."
			if(PIRATES)
				newMsg.body = "[pick("Пираты", "Преступные элементы", "Боевики [pick("Синдиката", "Donk Co.", "Waffle Co.", "«УДАЛЕНО»")]")] сегодня [pick("совершили налёт на", "блокировали", "попытались шантажировать", "атаковали")] [affected_dest.name]. Меры безопасности усилены, но преступники успели похитить множество ценных минералов."
			if(CORPORATE_ATTACK)
				newMsg.body = "Небольшой флот [pick("пиратов", "Cybersun Industries", "Мародёров Gorlex", "Синдиката")] совершил точечный прыжок вблизи [affected_dest.name] [pick("для молниеносного грабежа", "в ходе диверсионного налёта", "для открытой демонстрации враждебности")]. Нанесён значительный ущерб; после инцидента охрана объекта была усилена."
			if(ALIEN_RAIDERS)
				if(prob(20))
					newMsg.body = "Тигриный Кооператив совершил налёт на [affected_dest.name] — несомненно, по приказу своих загадочных хозяев. Похищены дикие и сельскохозяйственные животные, материалы медицинских исследований, а также гражданские лица. Силы НаноТрейзен приведены в готовность для отражения возможных актов биотерроризма."
				else
					newMsg.body = "[pick("Инопланетный вид под обозначением «United Exolitics»", "Инопланетный вид под обозначением «УДАЛЕНО»", "Неизвестный инопланетный вид")] сегодня совершил налёт на [affected_dest.name], похитив диких и сельскохозяйственных животных, медицинские исследовательские образцы и гражданских лиц. Похоже, пришельцы стремятся узнать о нас больше — в следующий раз флот будет готов оказать им тёплый приём."
			if(AI_LIBERATION)
				newMsg.body = "Сегодня на [affected_dest.name] [pick("обнаружили «УДАЛЕНО»", "проник агент S.E.L.F.", "выявили вредоносный компьютерный вирус", "задержали сбежавшего хакера")], однако злоумышленникам удалось заразить [pick("«УДАЛЕНО»", "разумную подсистему", "ИИ первого класса", "разумную систему обороны")], прежде чем их успели остановить. Машина успела погубить множество жизней, и на восстановление повреждённых секторов потребуется немало времени."
			if(MOURNING)
				var/person_gender = pick(MALE, FEMALE)
				var/person_name = pick(40; random_name(person_gender), 1; "«УДАЛЕНО»")
				var/title_ru = pick("профессор", "артист", "певец", "исследователь", "государственный служащий", "администратор", "капитан корабля", "«УДАЛЕНО»")
				var/adj_ru = pick("популярный", "любимый публикой", "выдающийся", "знаменитый")
				var/death_ru = pick("скончался", "покончил с собой", "был убит", "погиб в результате нелепого несчастного случая")
				if(person_gender == FEMALE)
					title_ru = pick("профессор", "артистка", "певица", "исследовательница", "государственная служащая", "администратор", "капитан корабля", "«УДАЛЕНО»")
					adj_ru = pick("популярная", "любимая публикой", "выдающаяся", "знаменитая")
					death_ru = pick("скончалась", "покончила с собой", "была убита", "погибла в результате нелепого несчастного случая")
				if(person_name == "«УДАЛЕНО»")
					newMsg.body = "Сегодня на [affected_dest.name] трагически оборвалась жизнь одной из самых [pick("популярных", "уважаемых", "выдающихся", "знаменитых")] фигур — «УДАЛЕНО». Вся планета в трауре; цены на промышленные товары снижаются на фоне упадка боевого духа рабочих."
				else
					newMsg.body = "Сегодня на [affected_dest.name] [death_ru] [adj_ru] [title_ru] [person_name]. Вся планета в трауре; цены на промышленные товары снижаются на фоне упадка боевого духа рабочих."
			if(CULT_CELL_REVEALED)
				newMsg.body = "Сегодня на [affected_dest.name] [pick("обнаружили", "разоблачили", "раскрыли", "предали огласке деятельность")] [pick("коварного", "кровожадного", "злобного", "безумного")] культа [pick("Древних Богов", "Нар-Си", "апокалиптической секты", "«УДАЛЕНО»")]. Общественное спокойствие было подорвано тем, что несколько [pick("влиятельных", "известных", "популярных")] личностей успели [pick("совершить акты «УДАЛЕНО»", "заявить о своей приверженности культу", "присягнуть лидеру культа", "пообещать поддержку культу")], прежде чем их удалось привлечь к ответственности. Редакция напоминает всему персоналу, что сверхъестественные суеверия на объектах НаноТрейзен недопустимы."
			if(SECURITY_BREACH)
				newMsg.body = "Этим утром [pick("произошёл взлом системы безопасности", "зафиксирован несанкционированный доступ", "предотвращена попытка кражи", "совершён анархистский налёт", "проведена дерзкая диверсия")] в [pick("строго охраняемом", "закрытом", "засекреченном", "«УДАЛЕНО»")] [pick("секторе", "отделе", "квартале", "объекте")] на [affected_dest.name]. После инцидента меры безопасности были усилены; редакция заверяет весь персонал НаноТрейзен, что подобные сбои крайне редки."
			if(ANIMAL_RIGHTS_RAID)
				newMsg.body = "Сегодня на [affected_dest.name] [pick("радикальные зоозащитники", "члены террористической группировки «Консорциум прав животных»", "члены террористической группировки «УДАЛЕНО»")] [pick("развязали кампанию террора", "оставили за собой полосу разрушений", "совершили налёт на фермы и пастбища", "проникли на объект «УДАЛЕНО»")], освободив множество [pick("сельскохозяйственных животных", "животных", "«УДАЛЕНО»")]. В результате цены на домашних и племенных животных резко выросли."
			if(FESTIVAL)
				var/official_gender = pick(MALE, FEMALE)
				var/official_name = random_name(official_gender)
				var/official_title = pick("губернатор", "комиссар", "генерал", "комендант", "администратор")
				var/declared_verb = official_gender == FEMALE ? "объявила" : "объявил"
				var/child_ru = pick("сына", "дочери")
				newMsg.body = "На [affected_dest.name] [official_title] [official_name] [declared_verb] [pick("фестиваль", "недельный праздник", "день торжеств", "общепланетный выходной")] в честь [pick("рождения своего [child_ru]", "совершеннолетия своего [child_ru]", "усмирения мятежной военной ячейки", "поимки опасного преступника, долгое время терроризировавшего планету")]. Были скуплены огромные запасы еды и мяса, что привело к росту цен по всей планете."

	for(var/datum/feed_channel/FC in news_network.network_channels)
		if(FC.channel_name == "[system_name()] Daily")
			FC.messages += newMsg
			break
	for(var/obj/machinery/newscaster/NEWSCASTER in allCasters)
		NEWSCASTER.newsAlert("[system_name()] Daily")

/datum/event/economic_event/end()
	for(var/good_type in dearer_goods)
		affected_dest.temp_price_change[good_type] = 1
	for(var/good_type in cheaper_goods)
		affected_dest.temp_price_change[good_type] = 1
