/obj/item/weapon/reagent_containers/food/drinks/drinkingglass
	name = "glass"
	cases = list("стакан", "стакана", "стакану", "стакан", "стаканом", "стакане")
	gender = MALE
	desc = "Обычный стакан для напитков."
	icon_state = "glass_empty"
	amount_per_transfer_from_this = 5
	m_amt = 0
	g_amt = 250
	volume = 25
	pickup_sound = 'sound/items/glass_containers/bottle_take-empty.ogg'
	dropped_sound = 'sound/items/glass_containers/bottle_put-empty.ogg'
	resistance_flags = CAN_BE_HIT
	max_integrity = 1 //glass is very fragile

/obj/item/weapon/reagent_containers/food/drinks/drinkingglass/afterattack(atom/target, mob/user, proximity, params)
	. = ..()
	if(target.is_open_container())
		if(reagents.total_volume && target.reagents.total_volume < target.reagents.maximum_volume)
			playsound(src, 'sound/effects/Liquid_transfer_mono.ogg', VOL_EFFECTS_MASTER)

/obj/item/weapon/reagent_containers/food/drinks/drinkingglass/bullet_act(obj/item/projectile/Proj, def_zone)
	if(Proj.checkpass(PASSGLASS))
		return PROJECTILE_FORCE_MISS

	return ..()

/obj/item/weapon/reagent_containers/food/drinks/drinkingglass/after_throw(datum/callback/callback)
	..()
	deconstruct()

/obj/item/weapon/reagent_containers/food/drinks/drinkingglass/deconstruct(damage_flag)
	playsound(src, pick(SOUNDIN_SHATTER), VOL_EFFECTS_MASTER)
	var/obj/item/weapon/shard/S = new(loc)
	if(prob(75))
		S.throw_at(get_step(src, pick(alldirs)), rand(1, 6), 2)
	S.pixel_x = rand(-5, 5)
	S.pixel_y = rand(-5, 5)
	reagents.standard_splash(loc)
	..()

/obj/item/weapon/reagent_containers/food/drinks/drinkingglass/dropped(mob/user)
	. = ..()

/obj/item/weapon/reagent_containers/food/drinks/drinkingglass/on_reagent_change()
	/*if(reagents.reagent_list.len > 1 )
		icon_state = "glass_brown"
		name = "Glass of Hooch"
		desc = "Two or more drinks, mixed together."*/
	/*else if(reagents.reagent_list.len == 1)
		for(var/datum/reagent/R in reagents.reagent_list)
			switch(R.id)*/
	if (reagents.reagent_list.len > 0)
		//mrid = R.get_master_reagent_id()
		switch(reagents.get_master_reagent_id())
			if("beer")
				icon_state = "beerglass"
				name = "Beer glass"
				set_ru_cases(list("бокал пива", "бокала пива", "бокалу пива", "бокал пива", "бокалом пива", "бокале пива"))
				gender = MALE
				desc = "Ледяная пинта пива."
			if("beer2")
				icon_state = "beerglass"
				name = "Beer glass"
				set_ru_cases(list("бокал пива", "бокала пива", "бокалу пива", "бокал пива", "бокалом пива", "бокале пива"))
				gender = MALE
				desc = "Ледяная пинта пива."
			if("ale")
				icon_state = "aleglass"
				name = "Ale glass"
				set_ru_cases(list("бокал эля", "бокала эля", "бокалу эля", "бокал эля", "бокалом эля", "бокале эля"))
				gender = MALE
				desc = "Ледяная пинта восхитительного эля."
			if("milk")
				icon_state = "glass_white"
				name = "Glass of milk"
				set_ru_cases(list("стакан молока", "стакана молока", "стакану молока", "стакан молока", "стаканом молока", "стакане молока"))
				gender = MALE
				desc = "Белая и питательная вкуснятина!"
			if("cream")
				icon_state  = "glass_white"
				name = "Glass of cream"
				set_ru_cases(list("стакан сливок", "стакана сливок", "стакану сливок", "стакан сливок", "стаканом сливок", "стакане сливок"))
				gender = MALE
				desc = "Фу-у-у..."
			if("chocolate")
				icon_state  = "chocolateglass"
				name = "Glass of chocolate"
				set_ru_cases(list("стакан шоколада", "стакана шоколада", "стакану шоколада", "стакан шоколада", "стаканом шоколада", "стакане шоколада"))
				gender = MALE
				desc = "Вкусно!"
			if("lemonjuice")
				icon_state  = "lemonglass"
				name = "Glass of lemonjuice"
				set_ru_cases(list("стакан лимонного сока", "стакана лимонного сока", "стакану лимонного сока", "стакан лимонного сока", "стаканом лимонного сока", "стакане лимонного сока"))
				gender = MALE
				desc = "Кислятина..."
			if("cola")
				icon_state  = "glass_brown"
				name = "Glass of Space Cola"
				set_ru_cases(list("стакан космической колы", "стакана космической колы", "стакану космической колы", "стакан космической колы", "стаканом космической колы", "стакане космической колы"))
				gender = MALE
				desc = "Стакан освежающей космической колы."
			if("kvass")
				icon_state  = "kvass"
				name = "Glass of kvass"
				set_ru_cases(list("кружка кваса", "кружки кваса", "кружке кваса", "кружку кваса", "кружкой кваса", "кружке кваса"))
				gender = FEMALE
				desc = "Прохладный освежающий напиток со вкусом социализма."
			if("nuka_cola")
				icon_state = "nuka_colaglass"
				name = "Nuka Cola"
				set_ru_cases(list("ядер-кола", "ядер-колы", "ядер-коле", "ядер-колу", "ядер-колой", "ядер-коле"))
				gender = FEMALE
				desc = "Не плачь, не поднимай глаза — это лишь ядерная пустошь."
			if("orangejuice")
				icon_state = "glass_orange"
				name = "Glass of Orange juice"
				set_ru_cases(list("стакан апельсинового сока", "стакана апельсинового сока", "стакану апельсинового сока", "стакан апельсинового сока", "стаканом апельсинового сока", "стакане апельсинового сока"))
				gender = MALE
				desc = "Витамины! Ура!"
			if("tomatojuice")
				icon_state = "glass_red"
				name = "Glass of Tomato juice"
				set_ru_cases(list("стакан томатного сока", "стакана томатного сока", "стакану томатного сока", "стакан томатного сока", "стаканом томатного сока", "стакане томатного сока"))
				gender = MALE
				desc = "Вы уверены, что это томатный сок?"
			if("blood")
				icon_state = "glass_red"
				name = "Glass of Tomato juice"
				set_ru_cases(list("стакан томатного сока", "стакана томатного сока", "стакану томатного сока", "стакан томатного сока", "стаканом томатного сока", "стакане томатного сока"))
				gender = MALE
				desc = "Вы уверены, что это томатный сок?"
			if("limejuice")
				icon_state = "glass_green"
				name = "Glass of Lime juice"
				set_ru_cases(list("стакан лаймового сока", "стакана лаймового сока", "стакану лаймового сока", "стакан лаймового сока", "стаканом лаймового сока", "стакане лаймового сока"))
				gender = MALE
				desc = "Стакан кисло-сладкого лаймового сока."
			if("whiskey")
				icon_state = "whiskeyglass"
				name = "Glass of whiskey"
				set_ru_cases(list("стакан виски", "стакана виски", "стакану виски", "стакан виски", "стаканом виски", "стакане виски"))
				gender = MALE
				desc = "Шелковистый, дымный виски в этом стакане выглядит очень стильно."
			if("gin")
				icon_state = "ginvodkaglass"
				name = "Glass of gin"
				set_ru_cases(list("стакан джина", "стакана джина", "стакану джина", "стакан джина", "стаканом джина", "стакане джина"))
				gender = MALE
				desc = "Кристально чистый стакан джина «Гриффитер»."
			if("vodka")
				icon_state = "ginvodkaglass"
				name = "Glass of vodka"
				set_ru_cases(list("стакан водки", "стакана водки", "стакану водки", "стакан водки", "стаканом водки", "стакане водки"))
				gender = MALE
				desc = "В стакане налита водка. Хуета."
			if("sake")
				icon_state = "ginvodkaglass"
				name = "Glass of Sake"
				set_ru_cases(list("стакан сакэ", "стакана сакэ", "стакану сакэ", "стакан сакэ", "стаканом сакэ", "стакане сакэ"))
				gender = MALE
				desc = "Стакан сакэ."
			if("goldschlager")
				icon_state = "ginvodkaglass"
				name = "Glass of goldschlager"
				set_ru_cases(list("стакан гольдшлегера", "стакана гольдшлегера", "стакану гольдшлегера", "стакан гольдшлегера", "стаканом гольдшлегера", "стакане гольдшлегера"))
				gender = MALE
				desc = "50-градусное доказательство того, что студентки выпьют что угодно, если там есть золото."
			if("wine")
				icon_state = "wineglass"
				name = "Glass of wine"
				set_ru_cases(list("бокал вина", "бокала вина", "бокалу вина", "бокал вина", "бокалом вина", "бокале вина"))
				gender = MALE
				desc = "Весьма изысканный напиток."
			if("cognac")
				icon_state = "cognacglass"
				name = "Glass of cognac"
				set_ru_cases(list("бокал коньяка", "бокала коньяка", "бокалу коньяка", "бокал коньяка", "бокалом коньяка", "бокале коньяка"))
				gender = MALE
				desc = "Чёрт, с этим бокалом в руке чувствуешь себя каким-то французским аристократом."
			if ("kahlua")
				icon_state = "kahluaglass"
				name = "Glass of RR coffee Liquor"
				set_ru_cases(list("стакан кофейного ликёра", "стакана кофейного ликёра", "стакану кофейного ликёра", "стакан кофейного ликёра", "стаканом кофейного ликёра", "стакане кофейного ликёра"))
				gender = MALE
				desc = "ЧЁРТ, ВОТ ЭТО КРЕПКО!"
			if("vermouth")
				icon_state = "vermouthglass"
				name = "Glass of Vermouth"
				set_ru_cases(list("бокал вермута", "бокала вермута", "бокалу вермута", "бокал вермута", "бокалом вермута", "бокале вермута"))
				gender = MALE
				desc = "Вы сами удивляетесь, зачем вообще пьёте это в чистом виде."
			if("tequilla")
				icon_state = "tequillaglass"
				name = "Glass of Tequilla"
				set_ru_cases(list("стопка текилы", "стопки текилы", "стопке текилы", "стопку текилы", "стопкой текилы", "стопке текилы"))
				gender = FEMALE
				desc = "Не хватает только странных цветных очков!"
			if("champagne")
				icon_state = "chamglass"
				name = "Glass of Champagne"
				set_ru_cases(list("бокал шампанского", "бокала шампанского", "бокалу шампанского", "бокал шампанского", "бокалом шампанского", "бокале шампанского"))
				gender = MALE
				desc = "Очень изысканный напиток."
			if("patron")
				icon_state = "patronglass"
				name = "Glass of Patron"
				set_ru_cases(list("бокал патрона", "бокала патрона", "бокалу патрона", "бокал патрона", "бокалом патрона", "бокале патрона"))
				gender = MALE
				desc = "Пьёте патрон в баре в компании так себе дамочек."
			if("rum")
				icon_state = "rumglass"
				name = "Glass of Rum"
				set_ru_cases(list("стакан рома", "стакана рома", "стакану рома", "стакан рома", "стаканом рома", "стакане рома"))
				gender = MALE
				desc = "Так и хочется выпросить пиратский костюм, правда?"
			if("gintonic")
				icon_state = "gintonicglass"
				name = "Gin and Tonic"
				set_ru_cases(list("джин-тоник", "джин-тоника", "джин-тонику", "джин-тоник", "джин-тоником", "джин-тонике"))
				gender = MALE
				desc = "Лёгкий, но всё же отличный коктейль. Пейте до дна, как истинный англичанин."
			if("whiskeycola")
				icon_state = "whiskeycolaglass"
				name = "Whiskey Cola"
				set_ru_cases(list("виски-кола", "виски-колы", "виски-коле", "виски-колу", "виски-колой", "виски-коле"))
				gender = FEMALE
				desc = "Невинная на вид смесь колы и виски. Вкусно."
			if("whiterussian")
				icon_state = "whiterussianglass"
				name = "White Russian"
				set_ru_cases(list("белый русский", "белого русского", "белому русскому", "белого русского", "белым русским", "белом русском"))
				gender = MALE
				desc = "Очень приятный на вид напиток. Но это, типа, лишь ваше мнение, чувак."
			if("screwdrivercocktail")
				icon_state = "screwdriverglass"
				name = "Screwdriver"
				set_ru_cases(list("отвёртка", "отвёртки", "отвёртке", "отвёртку", "отвёрткой", "отвёртке"))
				gender = FEMALE
				desc = "Простая, но превосходная смесь водки и апельсинового сока. То, что нужно усталому инженеру."
			if("bloodymary")
				icon_state = "bloodymaryglass"
				name = "Bloody Mary"
				set_ru_cases(list("кровавая Мэри", "кровавой Мэри", "кровавой Мэри", "кровавую Мэри", "кровавой Мэри", "кровавой Мэри"))
				gender = FEMALE
				desc = "Томатный сок, смешанный с водкой и капелькой лайма. На вкус как жидкое убийство."
			if("martini")
				icon_state = "martiniglass"
				name = "Classic Martini"
				set_ru_cases(list("классический мартини", "классического мартини", "классическому мартини", "классический мартини", "классическим мартини", "классическом мартини"))
				gender = MALE
				desc = "Чёрт, бармен даже размешал его, а не взболтал."
			if("vodkamartini")
				icon_state = "martiniglass"
				name = "Vodka martini"
				set_ru_cases(list("водочный мартини", "водочного мартини", "водочному мартини", "водочный мартини", "водочным мартини", "водочном мартини"))
				gender = MALE
				desc = "Вольная интерпретация классического мартини. Но всё равно отличная."
			if("gargleblaster")
				icon_state = "gargleblasterglass"
				name = "Pan-Galactic Gargle Blaster"
				set_ru_cases(list("пангалактический грызлодёр", "пангалактического грызлодёра", "пангалактическому грызлодёру", "пангалактический грызлодёр", "пангалактическим грызлодёром", "пангалактическом грызлодёре"))
				gender = MALE
				desc = "Это... это что, значит, Артур и Форд на станции? Вот радость-то."
			if("bravebull")
				icon_state = "bravebullglass"
				name = "Brave Bull"
				set_ru_cases(list("храбрый бык", "храброго быка", "храброму быку", "храброго быка", "храбрым быком", "храбром быке"))
				gender = MALE
				desc = "Текила и кофейный ликёр в аппетитном сочетании. Пейте до дна."
			if("tequillasunrise")
				icon_state = "tequillasunriseglass"
				name = "Tequilla Sunrise"
				set_ru_cases(list("текила санрайз", "текилы санрайз", "текиле санрайз", "текилу санрайз", "текилой санрайз", "текиле санрайз"))
				gender = FEMALE
				desc = "Ну вот, теперь вас охватила ностальгия по рассветам на Терре..."
			if("toxins_special")
				icon_state = "toxinsspecialglass"
				name = "Toxins Special"
				set_ru_cases(list("особый токсикологический", "особого токсикологического", "особому токсикологическому", "особый токсикологический", "особым токсикологическим", "особом токсикологическом"))
				gender = MALE
				desc = "Ого, эта штука ПЫЛАЕТ!"
			if("beepskysmash")
				icon_state = "beepskysmashglass"
				name = "Beepsky Smash"
				set_ru_cases(list("удар Бипски", "удара Бипски", "удару Бипски", "удар Бипски", "ударом Бипски", "ударе Бипски"))
				gender = MALE
				desc = "Тяжёлый, жгучий и крепкий. Прямо как железный кулак ЗАКОНА."
			if("doctorsdelight")
				icon_state = "doctorsdelightglass"
				name = "Doctor's Delight"
				set_ru_cases(list("восторг доктора", "восторга доктора", "восторгу доктора", "восторг доктора", "восторгом доктора", "восторге доктора"))
				gender = MALE
				desc = "Полезная смесь соков, гарантированно поддерживающая вас в форме до следующей драки тулбоксами."
			if("manlydorf")
				icon_state = "manlydorfglass"
				name = "The Manly Dorf"
				set_ru_cases(list("мужицкий дворф", "мужицкого дворфа", "мужицкому дворфу", "мужицкого дворфа", "мужицким дворфом", "мужицком дворфе"))
				gender = MALE
				desc = "Суровая смесь эля и пива. Только для настоящих мужчин."
			if("irishcream")
				icon_state = "irishcreamglass"
				name = "Irish Cream"
				set_ru_cases(list("ирландский крем", "ирландского крема", "ирландскому крему", "ирландский крем", "ирландским кремом", "ирландском креме"))
				gender = MALE
				desc = "Это сливки, смешанные с виски. А чего ещё вы ждали от ирландцев?"
			if("cubalibre")
				icon_state = "cubalibreglass"
				name = "Cuba Libre"
				set_ru_cases(list("куба либре", "куба либре", "куба либре", "куба либре", "куба либре", "куба либре"))
				gender = MALE
				desc = "Классическая смесь рома и колы."
			if("b52")
				icon_state = "b52glass"
				name = "B-52"
				set_ru_cases(list("Б-52", "Б-52", "Б-52", "Б-52", "Б-52", "Б-52"))
				gender = MALE
				desc = "Калуа, ирландский крем и коньяк. Вас разнесёт в щепки."
			if("atomicbomb")
				icon_state = "atomicbombglass"
				name = "Atomic Bomb"
				set_ru_cases(list("атомная бомба", "атомной бомбы", "атомной бомбе", "атомную бомбу", "атомной бомбой", "атомной бомбе"))
				gender = FEMALE
				desc = "НаноТрейзен не несёт юридической ответственности за ваши действия после употребления."
			if("longislandicedtea")
				icon_state = "longislandicedteaglass"
				name = "Long Island Iced Tea"
				set_ru_cases(list("лонг-айленд айс-ти", "лонг-айленд айс-ти", "лонг-айленд айс-ти", "лонг-айленд айс-ти", "лонг-айленд айс-ти", "лонг-айленд айс-ти"))
				gender = MALE
				desc = "Весь барный шкаф, собранный в одной вкусной смеси. Только для пьющих женщин средних лет."
			if("threemileisland")
				icon_state = "threemileislandglass"
				name = "Three Mile Island Ice Tea"
				set_ru_cases(list("холодный чай «Три-Майл-Айленд»", "холодного чая «Три-Майл-Айленд»", "холодному чаю «Три-Майл-Айленд»", "холодный чай «Три-Майл-Айленд»", "холодным чаем «Три-Майл-Айленд»", "холодном чае «Три-Майл-Айленд»"))
				gender = MALE
				desc = "Стакан этого напитка наверняка предотвратит расплавление активной зоны."
			if("margarita")
				icon_state = "margaritaglass"
				name = "Margarita"
				set_ru_cases(list("маргарита", "маргариты", "маргарите", "маргариту", "маргаритой", "маргарите"))
				gender = FEMALE
				desc = "Со льдом и солью по краю бокала. Арриба~!"
			if("blackrussian")
				icon_state = "blackrussianglass"
				name = "Black Russian"
				set_ru_cases(list("чёрный русский", "чёрного русского", "чёрному русскому", "чёрного русского", "чёрным русским", "чёрном русском"))
				gender = MALE
				desc = "Для тех, у кого непереносимость лактозы. Всё так же стильно, как и белый русский."
			if("vodkatonic")
				icon_state = "vodkatonicglass"
				name = "Vodka and Tonic"
				set_ru_cases(list("водка с тоником", "водки с тоником", "водке с тоником", "водку с тоником", "водкой с тоником", "водке с тоником"))
				gender = FEMALE
				desc = "На случай, если джин-тоник недостаточно русский."
			if("manhattan")
				icon_state = "manhattanglass"
				name = "Manhattan"
				set_ru_cases(list("манхэттен", "манхэттена", "манхэттену", "манхэттен", "манхэттеном", "манхэттене"))
				gender = MALE
				desc = "Любимый напиток детектива под прикрытием. Он никогда не переносил джин..."
			if("manhattan_proj")
				icon_state = "proj_manhattanglass"
				name = "Manhattan Project"
				set_ru_cases(list("манхэттенский проект", "манхэттенского проекта", "манхэттенскому проекту", "манхэттенский проект", "манхэттенским проектом", "манхэттенском проекте"))
				gender = MALE
				desc = "Любимый напиток учёного, размышляющего, как бы взорвать станцию."
			if("ginfizz")
				icon_state = "ginfizzglass"
				name = "Gin Fizz"
				set_ru_cases(list("джин-физз", "джин-физза", "джин-физзу", "джин-физз", "джин-физзом", "джин-физзе"))
				gender = MALE
				desc = "Освежающе лимонный, восхитительно сухой."
			if("irishcoffee")
				icon_state = "irishcoffeeglass"
				name = "Irish Coffee"
				set_ru_cases(list("ирландский кофе", "ирландского кофе", "ирландскому кофе", "ирландский кофе", "ирландским кофе", "ирландском кофе"))
				gender = MALE
				desc = "Кофе с алкоголем. С утра гораздо веселее, чем мимоза."
			if("hooch")
				icon_state = "glass_brown2"
				name = "Hooch"
				set_ru_cases(list("самогон", "самогона", "самогону", "самогон", "самогоном", "самогоне"))
				gender = MALE
				desc = "Вы действительно опустились на самое дно... ваша печень собрала чемоданы и ушла ещё прошлой ночью."
			if("whiskeysoda")
				icon_state = "whiskeysodaglass2"
				name = "Whiskey Soda"
				set_ru_cases(list("виски с содовой", "виски с содовой", "виски с содовой", "виски с содовой", "виски с содовой", "виски с содовой"))
				gender = MALE
				desc = "Максимальное освежение."
			if("tonic")
				icon_state = "glass_clear"
				name = "Glass of Tonic Water"
				set_ru_cases(list("стакан тоника", "стакана тоника", "стакану тоника", "стакан тоника", "стаканом тоника", "стакане тоника"))
				gender = MALE
				desc = "У хинина странный вкус, но по крайней мере он спасёт от космической малярии."
			if("sodawater")
				icon_state = "glass_clear"
				name = "Glass of Soda Water"
				set_ru_cases(list("стакан содовой", "стакана содовой", "стакану содовой", "стакан содовой", "стаканом содовой", "стакане содовой"))
				gender = MALE
				desc = "Содовая вода. Почему бы не сделать скотч с содовой?"
			if("water")
				icon_state = "glass_clear"
				name = "Glass of Water"
				set_ru_cases(list("стакан воды", "стакана воды", "стакану воды", "стакан воды", "стаканом воды", "стакане воды"))
				gender = MALE
				desc = "Прародительница всех освежающих напитков."
			if("spacemountainwind")
				icon_state = "Space_mountain_wind_glass"
				name = "Glass of Space Mountain Wind"
				set_ru_cases(list("стакан космического горного ветра", "стакана космического горного ветра", "стакану космического горного ветра", "стакан космического горного ветра", "стаканом космического горного ветра", "стакане космического горного ветра"))
				gender = MALE
				desc = "Космический горный ветер. Как известно, в космосе нет гор — только ветер."
			if("thirteenloko")
				icon_state = "thirteen_loko_glass"
				name = "Glass of Thirteen Loko"
				set_ru_cases(list("стакан тринадцать локо", "стакана тринадцать локо", "стакану тринадцать локо", "стакан тринадцать локо", "стаканом тринадцать локо", "стакане тринадцать локо"))
				gender = MALE
				desc = "Это стакан «Тринадцать локо», похоже, высшего качества. Напиток, а не стакан."
			if("dr_gibb")
				icon_state = "dr_gibb_glass"
				name = "Glass of Dr. Gibb"
				set_ru_cases(list("стакан доктора Гибба", "стакана доктора Гибба", "стакану доктора Гибба", "стакан доктора Гибба", "стаканом доктора Гибба", "стакане доктора Гибба"))
				gender = MALE
				desc = "Доктор Гибб. Не так опасен, как могло бы показаться из названия."
			if("space_up")
				icon_state = "space-up_glass"
				name = "Glass of Space-up"
				set_ru_cases(list("стакан спейс-апа", "стакана спейс-апа", "стакану спейс-апа", "стакан спейс-апа", "стаканом спейс-апа", "стакане спейс-апа"))
				gender = MALE
				desc = "Спейс-ап. Помогает сохранять хладнокровие."
			if("moonshine")
				icon_state = "glass_clear"
				name = "Moonshine"
				set_ru_cases(list("первач", "первача", "первачу", "первач", "первачом", "перваче"))
				gender = MALE
				desc = "Вы действительно опустились на самое дно... ваша печень собрала чемоданы и ушла ещё прошлой ночью."
			if("soymilk")
				icon_state = "glass_white"
				name = "Glass of soy milk"
				set_ru_cases(list("стакан соевого молока", "стакана соевого молока", "стакану соевого молока", "стакан соевого молока", "стаканом соевого молока", "стакане соевого молока"))
				gender = MALE
				desc = "Белая и питательная соевая вкуснятина!"
			if("berryjuice")
				icon_state = "berryjuice"
				name = "Glass of berry juice"
				set_ru_cases(list("стакан ягодного сока", "стакана ягодного сока", "стакану ягодного сока", "стакан ягодного сока", "стаканом ягодного сока", "стакане ягодного сока"))
				gender = MALE
				desc = "Ягодный сок. А может, джем. Кому какая разница?"
			if("poisonberryjuice")
				icon_state = "poisonberryjuice"
				name = "Glass of poison berry juice"
				set_ru_cases(list("стакан сока ядовитых ягод", "стакана сока ядовитых ягод", "стакану сока ядовитых ягод", "стакан сока ядовитых ягод", "стаканом сока ядовитых ягод", "стакане сока ядовитых ягод"))
				gender = MALE
				desc = "Стакан смертельного сока."
			if("carrotjuice")
				icon_state = "carrotjuice"
				name = "Glass of  carrot juice"
				set_ru_cases(list("стакан морковного сока", "стакана морковного сока", "стакану морковного сока", "стакан морковного сока", "стаканом морковного сока", "стакане морковного сока"))
				gender = MALE
				desc = "Совсем как морковка, только хрустеть не надо."
			if("banana")
				icon_state = "banana"
				name = "Glass of banana juice"
				set_ru_cases(list("стакан бананового сока", "стакана бананового сока", "стакану бананового сока", "стакан бананового сока", "стаканом бананового сока", "стакане бананового сока"))
				gender = MALE
				desc = "Чистая эссенция банана. ХОНК!"
			if("bahama_mama")
				icon_state = "bahama_mama"
				name = "Bahama Mama"
				set_ru_cases(list("багама мама", "багама мамы", "багама маме", "багама маму", "багама мамой", "багама маме"))
				gender = FEMALE
				desc = "Тропический коктейль!"
			if("singulo")
				icon_state = "singulo"
				name = "Singulo"
				set_ru_cases(list("сингуло", "сингуло", "сингуло", "сингуло", "сингуло", "сингуло"))
				gender = MALE
				desc = "Блюспейс-напиток."
			if("alliescocktail")
				icon_state = "alliescocktail"
				name = "Allies cocktail"
				set_ru_cases(list("коктейль союзников", "коктейля союзников", "коктейлю союзников", "коктейль союзников", "коктейлем союзников", "коктейле союзников"))
				gender = MALE
				desc = "Напиток, приготовленный из ваших союзников."
			if("antifreeze")
				icon_state = "antifreeze"
				name = "Anti-freeze"
				set_ru_cases(list("антифриз", "антифриза", "антифризу", "антифриз", "антифризом", "антифризе"))
				gender = MALE
				desc = "Максимальное освежение."
			if("barefoot")
				icon_state = "b&p"
				name = "Barefoot"
				set_ru_cases(list("босиком", "босиком", "босиком", "босиком", "босиком", "босиком"))
				gender = MALE
				desc = "Босиком и беременная."
			if("demonsblood")
				icon_state = "demonsblood"
				name = "Demons Blood"
				set_ru_cases(list("кровь демона", "крови демона", "крови демона", "кровь демона", "кровью демона", "крови демона"))
				gender = FEMALE
				desc = "От одного взгляда на эту штуку волосы на затылке встают дыбом."
			if("booger")
				icon_state = "booger"
				name = "Booger"
				set_ru_cases(list("козявка", "козявки", "козявке", "козявку", "козявкой", "козявке"))
				gender = FEMALE
				desc = "Фу-у-у..."
			if("snowwhite")
				icon_state = "snowwhite"
				name = "Snow White"
				set_ru_cases(list("белоснежка", "белоснежки", "белоснежке", "белоснежку", "белоснежкой", "белоснежке"))
				gender = FEMALE
				desc = "Холодное освежение."
			if("aloe")
				icon_state = "aloe"
				name = "Aloe"
				set_ru_cases(list("алоэ", "алоэ", "алоэ", "алоэ", "алоэ", "алоэ"))
				gender = NEUTER
				desc = "Очень, очень, очень хорошо."
			if("andalusia")
				icon_state = "andalusia"
				name = "Andalusia"
				set_ru_cases(list("андалусия", "андалусии", "андалусии", "андалусию", "андалусией", "андалусии"))
				gender = FEMALE
				desc = "Приятный напиток со странным названием."
			if("sbiten")
				icon_state = "sbitenglass"
				name = "Sbiten"
				set_ru_cases(list("сбитень", "сбитня", "сбитню", "сбитень", "сбитнем", "сбитне"))
				gender = MALE
				desc = "Пряная смесь водки и специй. Очень горячий."
			if("red_mead")
				icon_state = "red_meadglass"
				name = "Red Mead"
				set_ru_cases(list("красная медовуха", "красной медовухи", "красной медовухе", "красную медовуху", "красной медовухой", "красной медовухе"))
				gender = FEMALE
				desc = "Напиток истинных викингов, хоть и странного цвета."
			if("mead")
				icon_state = "meadglass"
				name = "Mead"
				set_ru_cases(list("медовуха", "медовухи", "медовухе", "медовуху", "медовухой", "медовухе"))
				gender = FEMALE
				desc = "Напиток викингов, правда, дешёвенький."
			if("iced_beer")
				icon_state = "iced_beerglass"
				name = "Iced Beer"
				set_ru_cases(list("ледяное пиво", "ледяного пива", "ледяному пиву", "ледяное пиво", "ледяным пивом", "ледяном пиве"))
				gender = NEUTER
				desc = "Пиво настолько морозное, что воздух вокруг него замерзает."
			if("grog")
				icon_state = "grogglass"
				name = "Grog"
				set_ru_cases(list("грог", "грога", "грогу", "грог", "грогом", "гроге"))
				gender = MALE
				desc = "Отличный и дешёвый напиток для космоса."
			if("soy_latte")
				icon_state = "soy_latte"
				name = "Soy Latte"
				set_ru_cases(list("соевый латте", "соевого латте", "соевому латте", "соевый латте", "соевым латте", "соевом латте"))
				gender = MALE
				desc = "Приятный и освежающий напиток для чтения."
			if("cafe_latte")
				icon_state = "cafe_latte"
				name = "Cafe Latte"
				set_ru_cases(list("латте", "латте", "латте", "латте", "латте", "латте"))
				gender = MALE
				desc = "Приятный, крепкий и освежающий напиток для чтения."
			if("acidspit")
				icon_state = "acidspitglass"
				name = "Acid Spit"
				set_ru_cases(list("кислотный плевок", "кислотного плевка", "кислотному плевку", "кислотный плевок", "кислотным плевком", "кислотном плевке"))
				gender = MALE
				desc = "Напиток от НаноТрейзен. Изготовлен из живых пришельцев."
			if("amasec")
				icon_state = "amasecglass"
				name = "Amasec"
				set_ru_cases(list("амасек", "амасека", "амасеку", "амасек", "амасеком", "амасеке"))
				gender = MALE
				desc = "Всегда кстати перед БОЕМ!!!"
			if("neurotoxin")
				icon_state = "neurotoxinglass"
				name = "Neurotoxin"
				set_ru_cases(list("нейротоксин", "нейротоксина", "нейротоксину", "нейротоксин", "нейротоксином", "нейротоксине"))
				gender = MALE
				desc = "Напиток, который гарантированно собьёт вас с ног."
			if("hippiesdelight")
				icon_state = "hippiesdelightglass"
				name = "Hippie's Delight"
				set_ru_cases(list("восторг хиппи", "восторга хиппи", "восторгу хиппи", "восторг хиппи", "восторгом хиппи", "восторге хиппи"))
				gender = MALE
				desc = "Напиток, которым наслаждались люди в 1960-х."
			if("bananahonk")
				icon_state = "bananahonkglass"
				name = "Banana Honk"
				set_ru_cases(list("банана мама", "банана мамы", "банана маме", "банана маму", "банана мамой", "банана маме"))
				gender = FEMALE
				desc = "Напиток из Бананового Рая."
			if("silencer")
				icon_state = "silencerglass"
				name = "Silencer"
				set_ru_cases(list("глушитель", "глушителя", "глушителю", "глушитель", "глушителем", "глушителе"))
				gender = MALE
				desc = "Напиток из рая мимов."
			if("nothing")
				icon_state = "nothing"
				name = "Nothing"
				set_ru_cases(list("ничто", "ничего", "ничему", "ничто", "ничем", "ничём"))
				gender = NEUTER
				desc = "Абсолютно ничего."
			if("devilskiss")
				icon_state = "devilskiss"
				name = "Devils Kiss"
				set_ru_cases(list("поцелуй дьявола", "поцелуя дьявола", "поцелую дьявола", "поцелуй дьявола", "поцелуем дьявола", "поцелуе дьявола"))
				gender = MALE
				desc = "Жутковатое время!"
			if("changelingsting")
				icon_state = "changelingsting"
				name = "Changeling Sting"
				set_ru_cases(list("жало генокрада", "жала генокрада", "жалу генокрада", "жало генокрада", "жалом генокрада", "жале генокрада"))
				gender = NEUTER
				desc = "Жгучий напиток."
			if("irishcarbomb")
				icon_state = "irishcarbomb"
				name = "Irish Car Bomb"
				set_ru_cases(list("ирландская автобомба", "ирландской автобомбы", "ирландской автобомбе", "ирландскую автобомбу", "ирландской автобомбой", "ирландской автобомбе"))
				gender = FEMALE
				desc = "Ирландская автобомба."
			if("syndicatebomb")
				icon_state = "syndicatebomb"
				name = "Syndicate Bomb"
				set_ru_cases(list("бомба Синдиката", "бомбы Синдиката", "бомбе Синдиката", "бомбу Синдиката", "бомбой Синдиката", "бомбе Синдиката"))
				gender = FEMALE
				desc = "Бомба Синдиката."
			if("erikasurprise")
				icon_state = "erikasurprise"
				name = "Erika Surprise"
				set_ru_cases(list("сюрприз Эрики", "сюрприза Эрики", "сюрпризу Эрики", "сюрприз Эрики", "сюрпризом Эрики", "сюрпризе Эрики"))
				gender = MALE
				desc = "Сюрприз в том, что он зелёный!"
			if("driestmartini")
				icon_state = "driestmartiniglass"
				name = "Driest Martini"
				set_ru_cases(list("сушейший мартини", "сушейшего мартини", "сушейшему мартини", "сушейший мартини", "сушейшим мартини", "сушейшем мартини"))
				gender = MALE
				desc = "Только для опытных. Кажется, на дне стакана плавает песок."
			if("ice")
				icon_state = "iceglass"
				name = "Glass of ice"
				set_ru_cases(list("стакан льда", "стакана льда", "стакану льда", "стакан льда", "стаканом льда", "стакане льда"))
				gender = MALE
				desc = "Вообще-то сюда полагается налить что-нибудь ещё..."
			if("icecoffee")
				icon_state = "icedcoffeeglass"
				name = "Iced Coffee"
				set_ru_cases(list("холодный кофе", "холодного кофе", "холодному кофе", "холодный кофе", "холодным кофе", "холодном кофе"))
				gender = MALE
				desc = "Напиток, который взбодрит и освежит!"
			if("coffee")
				icon_state = "glass_brown"
				name = "Glass of coffee"
				set_ru_cases(list("стакан кофе", "стакана кофе", "стакану кофе", "стакан кофе", "стаканом кофе", "стакане кофе"))
				gender = MALE
				desc = "Не уроните, иначе повсюду разлетятся обжигающая жидкость и осколки стекла."
			if("bilk")
				icon_state = "glass_brown"
				name = "Glass of bilk"
				set_ru_cases(list("стакан пиволока", "стакана пиволока", "стакану пиволока", "стакан пиволока", "стаканом пиволока", "стакане пиволока"))
				gender = MALE
				desc = "Варево из молока и пива. Для алкоголиков, боящихся остеопороза."
			if("fuel")
				icon_state = "dr_gibb_glass"
				name = "Glass of welder fuel"
				set_ru_cases(list("стакан сварочного топлива", "стакана сварочного топлива", "стакану сварочного топлива", "стакан сварочного топлива", "стаканом сварочного топлива", "стакане сварочного топлива"))
				gender = MALE
				desc = "Если вы не промышленный инструмент, пить это, скорее всего, небезопасно."
			if("brownstar")
				icon_state = "brownstar"
				name = "Brown Star"
				set_ru_cases(list("коричневая звезда", "коричневой звезды", "коричневой звезде", "коричневую звезду", "коричневой звездой", "коричневой звезде"))
				gender = FEMALE
				desc = "Это не то, о чём вы подумали..."
			if("grapejuice")
				icon_state = "grapejuice"
				name = "Glass of grape juice"
				set_ru_cases(list("стакан виноградного сока", "стакана виноградного сока", "стакану виноградного сока", "стакан виноградного сока", "стаканом виноградного сока", "стакане виноградного сока"))
				gender = MALE
				desc = "Это же виногра-а-ад!"
			if("grapesoda")
				icon_state = "grapesoda"
				name = "Can of Grape Soda"
				set_ru_cases(list("банка виноградной газировки", "банки виноградной газировки", "банке виноградной газировки", "банку виноградной газировки", "банкой виноградной газировки", "банке виноградной газировки"))
				gender = FEMALE
				desc = "Выглядит как вкусный напиток!"
			if("icetea")
				icon_state = "icedteaglass"
				name = "Iced Tea"
				set_ru_cases(list("холодный чай", "холодного чая", "холодному чаю", "холодный чай", "холодным чаем", "холодном чае"))
				gender = MALE
				desc = "Не имеет отношения к известному рэперу и актёру."
			if("grenadine")
				icon_state = "grenadineglass"
				name = "Glass of grenadine syrup"
				set_ru_cases(list("стакан сиропа гренадин", "стакана сиропа гренадин", "стакану сиропа гренадин", "стакан сиропа гренадин", "стаканом сиропа гренадин", "стакане сиропа гренадин"))
				gender = MALE
				desc = "Сладкий с кислинкой барный сироп, используемый для придания напиткам цвета и вкуса."
			if("milkshake")
				icon_state = "milkshake"
				name = "Milkshake"
				set_ru_cases(list("молочный коктейль", "молочного коктейля", "молочному коктейлю", "молочный коктейль", "молочным коктейлем", "молочном коктейле"))
				gender = MALE
				desc = "Великолепная ледяная смесь, от которой замерзают мозги."
			if("milkshake_chocolate")
				icon_state = "milkshake_chocolate"
				name = "Cjocolate Milkshake"
				set_ru_cases(list("шоколадный молочный коктейль", "шоколадного молочного коктейля", "шоколадному молочному коктейлю", "шоколадный молочный коктейль", "шоколадным молочным коктейлем", "шоколадном молочном коктейле"))
				gender = MALE
				desc = "Великолепная ледяная смесь, от которой замерзают мозги. Теперь с какао!"
			if("milkshake_strawberry")
				icon_state = "milkshake_strawberry"
				name = "Strawberry Milkshake"
				set_ru_cases(list("клубничный молочный коктейль", "клубничного молочного коктейля", "клубничному молочному коктейлю", "клубничный молочный коктейль", "клубничным молочным коктейлем", "клубничном молочном коктейле"))
				gender = MALE
				desc = "Великолепная ледяная смесь, от которой замерзают мозги. Такая сладкая!"
			if("lemonade")
				icon_state = "lemonadeglass"
				name = "Lemonade"
				set_ru_cases(list("лимонад", "лимонада", "лимонаду", "лимонад", "лимонадом", "лимонаде"))
				gender = MALE
				desc = "Ох, какая ностальгия..."
			if("kiraspecial")
				icon_state = "kiraspecial"
				name = "Kira Special"
				set_ru_cases(list("особый коктейль Киры", "особого коктейля Киры", "особому коктейлю Киры", "особый коктейль Киры", "особым коктейлем Киры", "особом коктейле Киры"))
				gender = MALE
				desc = "Да здравствует парень, которого все принимали за девушку. Бака!"
			if("rewriter")
				icon_state = "rewriter"
				name = "Rewriter"
				set_ru_cases(list("рерайтер", "рерайтера", "рерайтеру", "рерайтер", "рерайтером", "рерайтере"))
				gender = MALE
				desc = "Тайна святилища библиотекаря..."
			if("suidream")
				icon_state = "sdreamglass"
				name = "Sui Dream"
				set_ru_cases(list("мечта Суи", "мечты Суи", "мечте Суи", "мечту Суи", "мечтой Суи", "мечте Суи"))
				gender = FEMALE
				desc = "Пышный, фруктовый и сладкий коктейль. Понимание названия приносит лишь стыд."
			if("melonliquor")
				icon_state = "emeraldglass"
				name = "Glass of Melon Liquor"
				set_ru_cases(list("бокал дынного ликёра", "бокала дынного ликёра", "бокалу дынного ликёра", "бокал дынного ликёра", "бокалом дынного ликёра", "бокале дынного ликёра"))
				gender = MALE
				desc = "Сравнительно сладкий и фруктовый 23-градусный ликёр."
			if("bluecuracao")
				icon_state = "curacaoglass"
				name = "Glass of Blue Curacao"
				set_ru_cases(list("бокал блю кюрасао", "бокала блю кюрасао", "бокалу блю кюрасао", "бокал блю кюрасао", "бокалом блю кюрасао", "бокале блю кюрасао"))
				gender = MALE
				desc = "Экзотический голубой фруктовый напиток, перегнанный из апельсинов."
			if("absinthe")
				icon_state = "absintheglass"
				name = "Glass of Absinthe"
				set_ru_cases(list("бокал абсента", "бокала абсента", "бокалу абсента", "бокал абсента", "бокалом абсента", "бокале абсента"))
				gender = MALE
				desc = "Полынь, анис — ох ты ж..."
			if("pwine")
				icon_state = "pwineglass"
				name = "Glass of ???"
				set_ru_cases(list("бокал ???", "бокала ???", "бокалу ???", "бокал ???", "бокалом ???", "бокале ???"))
				gender = MALE
				desc = "Чёрная жижа с маслянистым пурпурным отливом сверху. Вы уверены, что это стоит пить?"
			if("bacardi")
				icon_state = "bacardiglass"
				name = "Bacardi"
				set_ru_cases(list("бакарди", "бакарди", "бакарди", "бакарди", "бакарди", "бакарди"))
				gender = MALE
				desc = "Мягкий лёгкий напиток на основе рома."
			if("bacardialoha")
				icon_state = "bacardialohaglass"
				name = "Bacardi Aloha"
				set_ru_cases(list("бакарди алоха", "бакарди алоха", "бакарди алоха", "бакарди алоха", "бакарди алоха", "бакарди алоха"))
				gender = MALE
				desc = "Сладкая смесь рома, мартини и лаймовой газировки."
			if("bacardilemonade")
				icon_state = "bacardilemonadeglass"
				name = "Bacardi Lemonade"
				set_ru_cases(list("бакарди лимонад", "бакарди лимонада", "бакарди лимонаду", "бакарди лимонад", "бакарди лимонадом", "бакарди лимонаде"))
				gender = MALE
				desc = "Смесь освежающего лимонада и сладкого рома."
			if("lean")
				icon_state = "lean"
				name = "Lean"
				set_ru_cases(list("лин", "лина", "лину", "лин", "лином", "лине"))
				gender = MALE
				desc = "От этой дряни вас точно поведёт."
			if("sangria")
				icon_state = "sangriaglass"
				name = "Sangria"
				set_ru_cases(list("сангрия", "сангрии", "сангрии", "сангрию", "сангрией", "сангрии"))
				gender = FEMALE
				desc = "Вы чувствуете свежесть и умиротворение этого ягодно-винного напитка. Пейте!"
			if("strongmandrink")
				icon_state = "strongmandrinkglass"
				name = "Strongman's Drink"
				set_ru_cases(list("напиток силача", "напитка силача", "напитку силача", "напиток силача", "напитком силача", "напитке силача"))
				gender = MALE
				desc = "Сила и жизнь в одном стакане — чего ещё желать?"
			if("bluelagoone")
				icon_state = "bluelagooneglass"
				name = "The Blue Lagoone"
				set_ru_cases(list("голубая лагуна", "голубой лагуны", "голубой лагуне", "голубую лагуну", "голубой лагуной", "голубой лагуне"))
				gender = FEMALE
				desc = "Море... адреналин... как же не хватает тех времён."
			if("bloodykuds")
				icon_state = "bloodykudsglass"
				name = "Bloody Kuds"
				set_ru_cases(list("кровавый Кудс", "кровавого Кудса", "кровавому Кудсу", "кровавого Кудса", "кровавым Кудсом", "кровавом Кудсе"))
				gender = MALE
				desc = "Напиток безумца. Страшно?"
			if("sexbeach")
				icon_state = "sexbeachglass"
				name = "Sex On The Beach"
				set_ru_cases(list("секс на пляже", "секса на пляже", "сексу на пляже", "секс на пляже", "сексом на пляже", "сексе на пляже"))
				gender = MALE
				desc = "Для тех, кто скучает по пляжным вечеринкам!"
			if("mojito")
				icon_state = "mojitoglass"
				name = "Mojito"
				set_ru_cases(list("мохито", "мохито", "мохито", "мохито", "мохито", "мохито"))
				gender = MALE
				desc = "Старый добрый мохито — нестареющая классика."
			if("gourd")
				icon_state = "glass_gourd"
				name = "disgusting swamp juice"
				set_ru_cases(list("отвратительный болотный сок", "отвратительного болотного сока", "отвратительному болотному соку", "отвратительный болотный сок", "отвратительным болотным соком", "отвратительном болотном соке"))
				gender = MALE
				desc = "Тыквячий сок. Хороший способ облегчить желудок."
			if("gourdbeer")
				icon_state = "gourdbeer"
				name = "[get_gourd_name()] beer"
				set_ru_cases(list("тыквячье пиво", "тыквячьего пива", "тыквячьему пиву", "тыквячье пиво", "тыквячьим пивом", "тыквячьем пиве"))
				gender = NEUTER
				desc = "Тыквяк. Известный напиток на дрожжах из тыквячьего сока. Просто отвратителен."
			if("kogelmogel")
				icon_state = "kogelmogel"
				name = "Kogel-Mogel"
				set_ru_cases(list("гоголь-моголь", "гоголь-моголя", "гоголь-моголю", "гоголь-моголь", "гоголь-моголем", "гоголь-моголе"))
				gender = MALE
				desc = "Гоголь-Моголь. Сладкое лакомство."
			else
				icon_state ="glass_brown"
				name = "Glass of ..what?"
				set_ru_cases(list("стакан ...чего?", "стакана ...чего?", "стакану ...чего?", "стакан ...чего?", "стаканом ...чего?", "стакане ...чего?"))
				gender = MALE
				desc = "Сложно сказать, что именно это такое."
	else
		icon_state = "glass_empty"
		name = "Drinking glass"
		set_ru_cases(list("стакан", "стакана", "стакану", "стакан", "стаканом", "стакане"))
		gender = MALE
		desc = "Обычный стакан для напитков."
		return

/obj/item/weapon/reagent_containers/food/drinks/drinkingglass/attack(mob/target, mob/user, def_zone)
	if(user.a_intent == INTENT_HARM)
		if(ismob(target) && target.reagents && reagents.total_volume)
			to_chat(user, "<span class='warning'>You splash your drink in the [target] face!</span>")
			reagents.standard_splash(target, user=user)
			user.visible_message("<span class='warning'>[target] has been splashed with [src] in the face by [user]!</span>")
			return

	return ..()

/obj/item/weapon/reagent_containers/food/drinks/drinkingglass/attackby(obj/O, mob/user)
    if(istype(O, /obj/item/weapon/pen))
        var/newname = sanitize_safe(input(usr, "Как назвать ваш коктейль?"))
        if(newname)
            name = newname
            cases = null
            custom_cases = FALSE
        return
    return ..()

// for /obj/machinery/vending/sovietsoda
/obj/item/weapon/reagent_containers/food/drinks/drinkingglass/soda
	list_reagents = list("sodawater" = 25)

/obj/item/weapon/reagent_containers/food/drinks/drinkingglass/cola
	list_reagents = list("cola" = 25)

/obj/item/weapon/reagent_containers/food/drinks/drinkingglass/kvass
	list_reagents = list("kvass" = 25)

/obj/item/weapon/reagent_containers/food/drinks/drinkingglass/blood
	list_reagents = list("blood" = 25)

// for emaged /obj/machinery/vending/boozeomat
/obj/item/weapon/reagent_containers/food/drinks/drinkingglass/beepskysmash
	list_reagents = list("beepskysmash" = 25)
