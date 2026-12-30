/*
	Datum based languages. Easily editable and modular.
*/

#define MESSAGE_LIMIT 20

/datum/language
	var/name = "an unknown language" // Fluff name of language if any.
	var/desc = "Язык."         // Short description for 'Check Languages'.
	var/speech_verb = "говорит"         // 'says', 'hisses', 'farts'.
	var/ask_verb = "спрашивает"            // Used when sentence ends in a ?
	var/exclaim_verb = "восклицает" // Used when sentence ends in a !
	var/signlang_verb = list()       // list of emotes that might be displayed if this language has NONVERBAL or SIGNLANG flags
	var/colour = "body"         // CSS style to use for strings in this language.
	var/list/key = list()                    // Character used to speak in language eg. :o for Unathi.
	var/flags = 0                    // Various language flags.
	var/list/syllables               // Used when scrambling text for a non-speaker.
	var/list/space_chance = 55 // Likelihood of getting a space in the random scramble string.

	// Symbols(sounds) exclusively available to (native speakers) of this language, and their approximations for those who can't pronounce them
	var/list/approximations
	// Special symbol combinations to produce exclusive to native speakers sounds.
	var/list/special_symbols
	// Approximations, but which carriers of the language produce when not speaking in this language.
	var/list/accents

	// Names of species in both of these.
	// What species can understand but can't speak
	// var/list/allowed_understand
	// What species can speak(and thus understand). Is used in loadout language choosing.
	var/list/allowed_speak

/datum/language/Topic(href, href_list)
	var/mob/M = locate(href_list["usr"])
	if(!istype(M))
		return

	if(isnull(M.languages[src]))
		to_chat(M, "<span class='warning'>Вы не знаете этот язык.</span>")
		return

	// Can't speak and not native.
	if(M.languages[src] == LANGUAGE_CAN_UNDERSTAND)
		return

	if(M.default_language == name)
		// Please make Galactic Common a language one day? ~Luduk
		if(ismonkey(M))
			to_chat(M, "<span class='notice'>Вы изо всех сил пытаетесь подражать человеческой речи...</span>")
		else
			to_chat(M, "<span class='notice'>Теперь по умолчанию вы говорите на Общегалактическом.</span>")
		M.default_language = null
		M.check_languages()
		return

	to_chat(M, "<span class='notice'>Теперь по умолчанию вы говорите на [name].</span>")
	M.default_language = name
	M.check_languages()

/datum/language/proc/color_message(message)
	return "<span class='message'><span class='[colour]'>[capitalize(message)]</span></span>"

/datum/language/proc/format_message(message, verb)
	return "[verb], <span class='message'><span class='[colour]'>\"[capitalize(message)]\"</span></span>"

/datum/language/proc/format_message_radio(message, verb)
	return "[verb], <span class='[colour]'>\"[capitalize(message)]\"</span>"

// How the bearer of this language pronounces stuff in their non-native language.
/datum/language/proc/accentuate(input, datum/language/speaking)
	if(!accents)
		return input
	return replace_characters(input, accents)

/datum/language/proc/scramble(input)

	if(!syllables || !syllables.len)
		return stars(input)

	var/input_size = length_char(input)
	var/scrambled_text = ""

	if(input_size > MESSAGE_LIMIT)
		input_size = MESSAGE_LIMIT	//limitation on abracadabra

	for(var/i in 1 to input_size)
		scrambled_text += pick(syllables)

		if(i != input_size)
			if(prob(5))
				scrambled_text += ", "
			else if(prob(space_chance))
				scrambled_text += " "

	scrambled_text = capitalize(trim(scrambled_text))

	var/input_ending = copytext(input, -1)
	if(input_ending in list("!","?","."))
		scrambled_text += input_ending

	return scrambled_text

/datum/language/proc/get_spoken_verb(msg_end)
	switch(msg_end)
		if("!")
			return exclaim_verb
		if("?")
			return ask_verb
	return speech_verb

/datum/language/unathi
	name = LANGUAGE_SINTAUNATHI
	desc = "Общий язык Могеса, состоящий из свистящего шипения и хриплых звуков. Родной язык унатхов."
	speech_verb = "шипит"
	ask_verb = "шипит"
	exclaim_verb = "рычит"
	colour = "soghun"
	key = list("o", "щ")
	syllables = list("çs","ss","ss","ꚗs","skak","seeki","resh","las","esi","kor","sh")
	approximations = list(
		"ç" = "с",
		"ꚗ" = "ш",
	)
	special_symbols = list(
		"*С" = "Ç",
		"*с" = "ç",
		"*Ш" = "Ꚗ",
		"*ш" = "ꚗ",
	)
	accents = list(
		"с" = "сс",
	)
	allowed_speak = list(IPC)

/datum/language/tajaran
	name = LANGUAGE_SIIKMAAS
	desc = "Традиционный язык Адомая, состоящий из выразительного мяуканья и урчания. Родной язык таяран."
	speech_verb = "мурлычет"
	ask_verb = "мурлычет"
	exclaim_verb = "воет"
	colour = "tajaran"
	allowed_speak = list(IPC)
	key = list("j", "о")
	syllables = list("rr","rr","tajr","kir","raj","kii","mir","kra","ahk","nal","vah","khaz","jri","ran","darr", \
	"mi","jri","dynh","manq","rhe","zar","rrhaz","kal","chur","eech","thaa","dra","jurl","mæh","sænu","dra","ii'r", \
	"ka","aasi","far","wa","baq","ara","qara","zir","sam","mæk","hrar","nja","rir","khan","jun","dar","rik","kah", \
	"hal","kət","jurl","mah","tul","cresh","azu","ragh")
	approximations = list(
		"æ" = "ae",
		"ə" = "e",
	)
	special_symbols = list(
		"*А" = "Æ",
		"*а" = "æ",
		"*Е" = "Ə",
		"*е" = "ə",
	)
	accents = list(
		"р" = "рр",
	)

/datum/language/tajaran/accentuate(input, datum/language/speaking)
	if(speaking && speaking.name == LANGUAGE_SIIKTAJR)
		return input
	return ..()

/datum/language/tajaran_sign
	name = LANGUAGE_SIIKTAJR
	desc = "Выразительный язык, сочетающий мяуканье и урчание с языком тела, движением хвоста и ушей. Используется многими таяранами."
	speech_verb = "мурлычет"
	ask_verb = "мурлычет"
	exclaim_verb = "воет"
	colour = "tajaran_signlang"
	key = list("y", "н")
	signlang_verb = list("шевелит левым ухом", "шевелит правым ухом", "поворачивает уши", "подёргивает хвостом", "загибает кончик хвоста", "выгибает хвост", "виляет кончиком хвоста", "машет хвостом", "поднимает коготь", "жестикулирует левой рукой", "жестикулирует правой рукой", "делает жест хвостом", "делает жест ушами")
	flags = NONVERBAL

/datum/language/skrell
	name = LANGUAGE_SKRELLIAN
	desc = "Мелодичный и сложный язык скреллов Керрбалака. Некоторые его ноты неразличимы для человеческого слуха."
	speech_verb = "булькает"
	ask_verb = "булькает"
	exclaim_verb = "булькает"
	colour = "skrell"
	key = list("k", "л")
	allowed_speak = list(IPC)
	syllables = list("qr","qrr","xuq","qil","quun","xuqn","rol","xrin","zaoo","qu-uu","qix","qoo","zix","*","!","♭","♮","♯")

/datum/language/vox
	name = LANGUAGE_VOXPIDGIN
	desc = "Общий язык кораблей воксов, составляющих Стаю. Для всех остальных звучит как хаотичный визг."
	speech_verb = "визжит"
	ask_verb = "клекочет"
	exclaim_verb = "ВИЗЖИТ"
	colour = "vox"
	key = list("v", "м")
	syllables = list("ti","ti","ti","hi","hi","ki","ki","ki","ki","ya","ta","ha","ka","ya","chi","cha","kah", \
	"SKRE","AHK","EHK","RAWK","KRA","AAA","EEE","KI","II","KRI","KA")
	allowed_speak = list(IPC)

/datum/language/diona
	name = LANGUAGE_ROOTSPEAK
	desc = "Скрипучий субвокальный язык, на котором инстинктивно говорят дионы. Из-за уникального строения дионы одна фраза может сочетать от одного до двенадцати отдельных голосов и тонов."
	speech_verb = "скрипит и шелестит"
	ask_verb = "скрипит"
	exclaim_verb = "шелестит"
	allowed_speak = list(IPC)
	colour = "soghun"
	key = list("q", "й")
	syllables = list("hs","zt","kr","st","sh")

/datum/language/diona_space
	name = LANGUAGE_ROOTSONG
	desc = "Язык, представляющий собой серию высокочастотных волн, похожих на радиоволны. Их невозможно уловить без специального оборудования, но они распространяются в космосе."
	allowed_speak = list(IPC, DIONA)
	colour = "soghun"
	key = list("f", "а")
	signlang_verb = list("издаёт серию коротких писков", "пищит серией сигналов", "издаёт короткие импульсы", "передаёт серию скрипучих сигналов")
	flags = SIGNLANG // For all intents and purposes, this is basically a sign language.

/datum/language/human
	name = LANGUAGE_SOLCOMMON
	desc = "Упрощённый гибрид разговорного английского с элементами китайского (мандаринского); общий язык системы Сол."
	colour = "rough"
	key = list("1")
	allowed_speak = list(IPC, DIONA, SKRELL, UNATHI, TAJARAN, VOX)
	syllables = list("tao","shi","tzu","yi","com","be","is","i","op","vi","ed","lec","mo","cle","te","dis","e")

/datum/language/ipc
	name = LANGUAGE_TRINARY
	desc = "Модифицированный язык IPC на основе троичной нечёткой логики. По сути представляет собой последовательность нулей, единиц и двоек."
	speech_verb = "пищит"
	ask_verb = "пикает"
	exclaim_verb = "гудит"
	colour = "ipc"
	key = list("p", "з")
	syllables = list("000", "111", "222", "001", "010", "100", "002", "020", "200", "011", "101", "110", "022", "202", "220", "112", "121", "211", "122", "212", "221", "012", "021", "120", "210", "102", "201")

// Galactic common languages (systemwide accepted standards).
/datum/language/trader
	name = LANGUAGE_TRADEBAND
	desc = "Поддерживаемый торговыми картелями крупнейших систем, этот изящный структурированный язык используется для торговли и переговоров."
	speech_verb = "произносит"
	colour = "say_quote"
	key = list("2")
	allowed_speak = list(IPC, HUMAN, DIONA, SKRELL, UNATHI, TAJARAN, VOX, PLUVIAN)
	syllables = list("lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit",
					 "sed", "do", "eiusmod", "tempor", "incididunt", "ut", "labore", "et", "dolore",
					 "magna", "aliqua", "ut", "enim", "ad", "minim", "veniam", "quis", "nostrud",
					 "exercitation", "ullamco", "laboris", "nisi", "ut", "aliquip", "ex", "ea", "commodo",
					 "consequat", "duis", "aute", "irure", "dolor", "in", "reprehenderit", "in",
					 "voluptate", "velit", "esse", "cillum", "dolore", "eu", "fugiat", "nulla",
					 "pariatur", "excepteur", "sint", "occaecat", "cupidatat", "non", "proident", "sunt",
					 "in", "culpa", "qui", "officia", "deserunt", "mollit", "anim", "id", "est", "laborum")
	accents = list(
		"ё" = "ю",
	)

/datum/language/gutter
	name = LANGUAGE_GUTTER
	desc = "Подобно Общегалактическому, этот грубый жаргонный язык произошёл из множества наречий и служит торговым языком преступного мира."
	speech_verb = "рычит"
	colour = "rough"
	key = list("3")
	allowed_speak = list(IPC, HUMAN, DIONA, SKRELL, UNATHI, TAJARAN, VOX, PLUVIAN)
	syllables = list ("gra","ba","ba","breg","bra","rag","dur","ra","ro","gro","go","ber","bar","geg","gra")
	accents = list(
		"х" = "г",
	)

/datum/language/syndi
	name = LANGUAGE_SYCODE
	desc = "Искусственный язык, используемый агентами и оперативниками Синдиката. Состоит из фонетического алфавита НАТО и названий алкоголя. Значение каждого слога заранее задаётся условиями операции."
	speech_verb = "передаёт"
	colour = "syndcode"
	key = list("0")
	syllables = list ("alpha","bravo","charlie","delta","echo","foxtrot","golf","hotel","india","juliett","kilo","lima","mike","november","oscar",
					  "papa", "quebec", "romeo", "sierra", "tango", "uniform", "victor", "whiskey", "xray", "yankee", "zulu",
					  "nadazero", "unaone", "bissatwo", "terrathree", "kartefour", "pantafive", "soxisix", "setteseven", "oktoeight", "novenine",
					  "ale", "cognac", "kahlua", "soda", "tequila", "vermouth", "whiskey", "beer", "gin", "rum", "lemon lime", "vodka", "wine")
	flags = RESTRICTED
	space_chance = 100

/datum/language/unisign
	name = LANGUAGE_USL
	desc = "Стандартный язык жестов. Общий язык глухих и немых."
	colour = "rough"
	key = list("4")
	allowed_speak = list(IPC, HUMAN, DIONA, SKRELL, UNATHI, TAJARAN, VOX, PLUVIAN)
	signlang_verb = list("показывает знаки руками", "жестикулирует", "размахивает руками", "делает знаки руками")
	flags = SIGNLANG

/datum/language/monkey
	name = LANGUAGE_MONKEY
	desc = "Примитивный язык хрюканья и уханья, распространённый среди обезьян изученного космоса."
	speech_verb = "ухает"
	ask_verb = "визжит"
	exclaim_verb = "вопит"
	colour = "monkey"
	syllables = list("УУ", "У-А", "УУУ", "АА", "АУ", "УА", "ААА", "ИИ", "ОО")
	flags = RESTRICTED
	space_chance = 40

/datum/language/xenomorph
	name = LANGUAGE_XENOMORPH
	desc = "Язык ксеноморфов."
	speech_verb = "шипит"
	ask_verb = "шипит"
	exclaim_verb = "шипит"
	colour = "alien"
	syllables = list("сс", "хсс", "ссс", "щсс", "щсхх", "ссс", "сс")
	flags = RESTRICTED

/datum/language/shkiondioniovioion
	name = LANGUAGE_SHKIONDIONIOVIOION
	desc = "Дрёвнёй, зёбётёй ёзёк, ёгё кёрнё ёхёдёт в нёзёпёмётнёё врёмёнё."
	speech_verb = "говорит"
	ask_verb = "спрашивает"
	exclaim_verb = "восклицает"
	colour = "body"
	key = list("`", "ё")
	syllables = list("ёх", "ёс", "ёс", "ём", "ён", "бён", "вёл", "гёр", "мёг", "трё", "лёс", "рёйд", "ё", "мём", "ёнт")

	var/list/replacements

/datum/language/shkiondioniovioion/New()
	var/list/lowercase_vowels = list()

	for(var/vowel in ENGLISH_VOWELS)
		lowercase_vowels += vowel

	var/list/ru_vowels = RUSSIAN_VOWELS
	// Define problems
	ru_vowels = ru_vowels.Copy()
	ru_vowels.Remove("ё")

	for(var/vowel in ru_vowels)
		lowercase_vowels += vowel

	replacements = list()
	for(var/vowel in lowercase_vowels)
		replacements[vowel] = "ё"

/datum/language/shkiondioniovioion/scramble(input)
	return replace_characters(input, replacements)

/datum/language/salackyi
	name = LANGUAGE_SALACKYI
	desc = "Один из самых заметных космославянских языков. Состоит из множества забавных звуков и обладает глубокой мелодичной структурой."
	speech_verb = "говорит"
	ask_verb = "спрашивает"
	exclaim_verb = "восклицает"
	colour = "body"
	key = list("x", "ч")
	syllables = list("на", "ня", "ні", "нає", "ма", "мі", "та", "тя", "ко", "нко", "ля", "ла", "ша", "шо", "ха", "хо", "хи", "ги", "ґи", "юк", "як")

	approximations = list(
		"і" = "и",
	)

	var/list/replacements

/datum/language/salackyi/New()
	var/list/lowercase_letters = list(
		"и" = "і",
		"ы" = "и",
		"э" = "е",
		"е" = "є",
		"ё" = "йо",
		"г" = "ґ",
		"чт" = "ш",
	)

	replacements = list()
	for(var/letter in lowercase_letters)
		var/replacement = lowercase_letters[letter]
		replacements[letter] = replacement

/datum/language/salackyi/scramble(input)
	return replace_characters(input, replacements)

// Language handling.
/mob/proc/add_language(language, flags=LANGUAGE_CAN_SPEAK)
	if(isnull(flags))
		flags = LANGUAGE_CAN_SPEAK

	var/datum/language/new_language = all_languages[language]
	if(!new_language)
		return FALSE

	if((new_language in languages) && languages[new_language] >= flags)
		return FALSE

	if(flags != LANGUAGE_CAN_UNDERSTAND)
		for(var/sound in new_language.approximations)
			remove_approximation(sound)

		for(var/sound in new_language.special_symbols)
			add_approximation(sound, new_language.special_symbols[sound], case_sensitive=TRUE)

	languages[new_language] = flags
	return TRUE

/mob/proc/remove_language(language, flags)
	var/datum/language/L = all_languages[language]
	if(!L)
		return FALSE

	if(languages[L] != LANGUAGE_CAN_UNDERSTAND)
		for(var/sound in L.approximations)
			add_approximation(sound, L.approximations[sound])

		for(var/sound in L.special_symbols)
			remove_approximation(sound, case_sensitive=TRUE)

	languages.Remove(L)

	if(default_language == L.name)
		default_language = null

	return TRUE

/mob/proc/can_understand(datum/language/speaking)
	return universal_understand || (speaking in languages)

// Can we speak this language, as opposed to just understanding it?
/mob/proc/can_speak(datum/language/speaking)
	if(universal_speak)
		return TRUE

	if(!languages)
		return FALSE

	return languages[speaking] >= LANGUAGE_CAN_SPEAK

//TBD
/mob/verb/check_languages()
	set name = "Check Known Languages"
	set category = "IC"
	set src = usr

	var/dat = ""

	for(var/datum/language/L in languages)
		var/lang_name = L.name
		var/link_class = ""
		if(L.name == default_language)
			link_class = "class='good'"

		if(languages[L] != LANGUAGE_CAN_UNDERSTAND)
			lang_name = "<a href='byond://?src=\ref[L];usr=\ref[src]'[link_class]>[lang_name]</a>"

		dat += "<b>[lang_name] "
		for(var/l_key in L.key)
			dat += "(:[l_key])"

		if(languages[L] != LANGUAGE_CAN_UNDERSTAND)
			var/sound_macros = ""
			var/first_macro = TRUE
			for(var/m_key in L.special_symbols)
				if(m_key == uppertext(m_key))
					continue
				if(!first_macro)
					sound_macros += ", "
				first_macro = FALSE
				sound_macros += "[m_key]"

			if(sound_macros != "")
				dat += " ([sound_macros])"

		var/remark = ""
		if(languages[L] == LANGUAGE_CAN_UNDERSTAND)
			remark += " <i>(не может говорить)</i>"

		dat += " </b><br/>[L.desc][remark]<br/><br/>"

	var/datum/browser/popup = new(src, "checklanguage", "Известные языки")
	popup.set_content(dat)
	popup.open()

#undef MESSAGE_LIMIT
