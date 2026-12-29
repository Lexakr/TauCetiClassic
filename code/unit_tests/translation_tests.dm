/datum/unit_test/translation_core
	name = "TRANSLATION: core macros, case_ru, gender, pluralization, and capitalize."

/datum/unit_test/translation_core/proc/assert_eq(list/errors, label, actual, expected)
	if(actual != expected)
		errors += "[label]: expected [json_encode(expected)], got [json_encode(actual)]."

/datum/unit_test/translation_core/start_test()
	var/list/errors = list()
	var/datum/D = new
	var/atom/movable/A = new
	var/atom/movable/B = new

	// --- A. case_ru() / CASE() / C_CASE() ---
	assert_eq(errors, "CASE(null, NOM)", CASE(null, NOMINATIVE_CASE), "")
	assert_eq(errors, "C_CASE(null, NOM)", C_CASE(null, NOMINATIVE_CASE), "")
	assert_eq(errors, "CASE(text, GEN)", CASE("текст", GENITIVE_CASE), "текст")
	assert_eq(errors, "C_CASE(text, GEN)", C_CASE("текст", GENITIVE_CASE), "Текст")
	assert_eq(errors, "CASE(num, NOM)", CASE(42, NOMINATIVE_CASE), "42")

	assert_eq(errors, "datum fallback CASE", CASE(D, NOMINATIVE_CASE), "[D]")
	assert_eq(errors, "datum fallback get_ru_name", D.get_ru_name(GENITIVE_CASE), "[D]")

	var/list/datum_cases = list("предмет", "предмета", "предмету", "предмет", "предметом", "предмете")
	D.cases = datum_cases
	for(var/i in NOMINATIVE_CASE to PREPOSITIONAL_CASE)
		assert_eq(errors, "datum CASE([i])", CASE(D, i), datum_cases[i])
	assert_eq(errors, "datum C_CASE(NOM)", C_CASE(D, NOMINATIVE_CASE), "Предмет")
	assert_eq(errors, "datum C_CASE(GEN)", C_CASE(D, GENITIVE_CASE), "Предмета")

	// Out-of-bounds must fall back safely without runtimes
	assert_eq(errors, "case_ru OOB 0", case_ru(D, 0), "[D]")
	assert_eq(errors, "case_ru OOB 7", case_ru(D, 7), "[D]")

	// Short cases list (< 6)
	var/list/short_cases = list("один", "два")
	D.cases = short_cases
	assert_eq(errors, "short cases[1]", case_ru(D, NOMINATIVE_CASE), "один")
	assert_eq(errors, "short cases[2]", case_ru(D, GENITIVE_CASE), "два")
	assert_eq(errors, "short cases[3] fallback", case_ru(D, DATIVE_CASE), "[D]")

	// Sparse list with null and empty elements
	var/list/sparse_cases = list("раз", null, "", "четыре", "пять", "шесть")
	D.cases = sparse_cases
	assert_eq(errors, "sparse cases[1]", case_ru(D, NOMINATIVE_CASE), "раз")
	assert_eq(errors, "sparse cases[2] null fallback", case_ru(D, GENITIVE_CASE), "[D]")
	assert_eq(errors, "sparse cases[3] empty fallback", case_ru(D, DATIVE_CASE), "[D]")
	assert_eq(errors, "sparse cases[4]", case_ru(D, ACCUSATIVE_CASE), "четыре")

	// Restore valid cases on D for CASEPLUS non-atom check below
	D.cases = datum_cases

	// --- B. /atom/get_ru_name(), custom_cases, set_ru_cases(), append_ru_cases_suffix() ---
	var/list/atom_cases = list("тестовый предмет", "тестового предмета", "тестовому предмету", "тестовый предмет", "тестовым предметом", "тестовом предмете")
	A.cases = atom_cases
	for(var/i in NOMINATIVE_CASE to PREPOSITIONAL_CASE)
		assert_eq(errors, "atom get_ru_name([i])", A.get_ru_name(i), atom_cases[i])

	A.name = "custom name"
	assert_eq(errors, "atom renamed !custom_cases get_ru_name", A.get_ru_name(NOMINATIVE_CASE), "custom name")
	assert_eq(errors, "atom renamed !custom_cases CASE", CASE(A, GENITIVE_CASE), "custom name")

	var/list/renamed_cases = list("новый предмет", "нового предмета", "новому предмету", "новый предмет", "новым предметом", "новом предмете")
	A.set_ru_cases(renamed_cases)
	assert_eq(errors, "set_ru_cases sets custom_cases", A.custom_cases, TRUE)
	assert_eq(errors, "set_ru_cases NOM", A.get_ru_name(NOMINATIVE_CASE), "новый предмет")
	assert_eq(errors, "set_ru_cases PREP", CASE(A, PREPOSITIONAL_CASE), "новом предмете")

	var/suffix_ok = A.append_ru_cases_suffix(" (тест)")
	assert_eq(errors, "append_ru_cases_suffix return", suffix_ok, TRUE)
	assert_eq(errors, "append_ru_cases_suffix custom_cases", A.custom_cases, TRUE)
	for(var/i in NOMINATIVE_CASE to PREPOSITIONAL_CASE)
		assert_eq(errors, "append_ru_cases_suffix([i])", A.get_ru_name(i), "[renamed_cases[i]] (тест)")
	assert_eq(errors, "append_ru_cases_suffix does not mutate input", renamed_cases[NOMINATIVE_CASE], "новый предмет")

	var/no_cases_suffix = B.append_ru_cases_suffix(" (тест)")
	assert_eq(errors, "append_ru_cases_suffix on null cases", no_cases_suffix, FALSE)
	assert_eq(errors, "B custom_cases stays FALSE", B.custom_cases, FALSE)
	assert_eq(errors, "B fallback get_ru_name", B.get_ru_name(NOMINATIVE_CASE), B.name)

	B.cases = short_cases
	assert_eq(errors, "append_ru_cases_suffix on short cases", B.append_ru_cases_suffix(" (тест)"), FALSE)
	B.cases = null

	// --- C. case_ru_plus() / CASEPLUS() ---
	assert_eq(errors, "CASEPLUS(null, NOM)", CASEPLUS(null, NOMINATIVE_CASE), "")
	assert_eq(errors, "CASEPLUS(text, NOM)", CASEPLUS("текст", NOMINATIVE_CASE), "текст")
	assert_eq(errors, "CASEPLUS(num, NOM)", CASEPLUS(42, NOMINATIVE_CASE), "42")

	var/en_prefix = "\the [A.name]"
	assert_eq(errors, "CASEPLUS(atom with custom_cases)", CASEPLUS(A, NOMINATIVE_CASE), "[en_prefix] (Новый предмет (тест))")
	A.custom_cases = FALSE
	assert_eq(errors, "CASEPLUS(atom renamed !custom_cases)", CASEPLUS(A, NOMINATIVE_CASE), "custom name")
	assert_eq(errors, "CASEPLUS(atom without cases)", CASEPLUS(B, NOMINATIVE_CASE), B.name)
	assert_eq(errors, "CASEPLUS(non-atom datum)", CASEPLUS(D, NOMINATIVE_CASE), "предмет")

	// --- D. Gender macros for all 4 genders ---
	var/list/genders = list(MALE, FEMALE, NEUTER, PLURAL)
	var/list/exp_anymorph = list("полон", "полна", "полно", "полны")
	var/list/exp_verb = list("", "а", "о", "и")
	var/list/exp_verb2 = list("ся", "ась", "ось", "ись")
	var/list/exp_they = list("он", "она", "оно", "они")
	var/list/exp_their = list("его", "её", "его", "их")
	var/list/exp_to = list("ему", "ей", "ему", "им")
	var/list/exp_to2 = list("нему", "ней", "нему", "ним")
	var/list/exp_them = list("его", "её", "его", "их")
	var/list/exp_them2 = list("него", "неё", "него", "них")
	var/list/exp_by = list("им", "ею", "им", "ими")
	var/list/exp_by2 = list("ним", "ней", "ним", "ними")
	var/list/exp_in = list("нём", "ней", "нём", "них")
	var/list/exp_about = list("о нём", "о ней", "о нём", "о них")
	var/list/exp_my = list("мой", "моя", "моё", "мои")
	var/list/exp_yours = list("ваш", "ваша", "ваше", "ваши")
	var/list/exp_which = list("этот", "эта", "это", "эти")

	for(var/gi in 1 to length(genders))
		B.gender = genders[gi]
		assert_eq(errors, "ANYMORPH([B.gender])", ANYMORPH(B, "полон", "полна", "полно", "полны"), exp_anymorph[gi])
		assert_eq(errors, "ANYMORPH empty([B.gender])", ANYMORPH(B, "", "", "", "и"), exp_verb[gi])
		assert_eq(errors, "VERB_RU([B.gender])", VERB_RU(B), exp_verb[gi])
		assert_eq(errors, "VERB2_RU([B.gender])", VERB2_RU(B), exp_verb2[gi])
		assert_eq(errors, "THEY_RU([B.gender])", THEY_RU(B), exp_they[gi])
		assert_eq(errors, "THEIR_RU([B.gender])", THEIR_RU(B), exp_their[gi])
		assert_eq(errors, "TO_RU([B.gender])", TO_RU(B), exp_to[gi])
		assert_eq(errors, "TO2_RU([B.gender])", TO2_RU(B), exp_to2[gi])
		assert_eq(errors, "THEM_RU([B.gender])", THEM_RU(B), exp_them[gi])
		assert_eq(errors, "THEM2_RU([B.gender])", THEM2_RU(B), exp_them2[gi])
		assert_eq(errors, "BY_RU([B.gender])", BY_RU(B), exp_by[gi])
		assert_eq(errors, "BY2_RU([B.gender])", BY2_RU(B), exp_by2[gi])
		assert_eq(errors, "IN_RU([B.gender])", IN_RU(B), exp_in[gi])
		assert_eq(errors, "ABOUT_RU([B.gender])", ABOUT_RU(B), exp_about[gi])
		assert_eq(errors, "MY_RU([B.gender])", MY_RU(B), exp_my[gi])
		assert_eq(errors, "YOURS_RU([B.gender])", YOURS_RU(B), exp_yours[gi])
		assert_eq(errors, "WHICH_RU([B.gender])", WHICH_RU(B), exp_which[gi])

	// --- E. pluralize_russian() and PLUR_* ---
	var/list/plur_nums = list(0, 1, 2, 3, 4, 5, 11, 12, 14, 21, 22, 25, 101, 111, -1, -2, -5, 1.5, 2.3, 0.5)
	var/list/plur_exp = list(
		"юнитов", "юнит", "юнита", "юнита", "юнита", "юнитов",
		"юнитов", "юнитов", "юнитов", "юнит", "юнита", "юнитов",
		"юнит", "юнитов", "юнит", "юнита", "юнитов",
		"юнита", "юнита", "юнита"
	)
	for(var/pi in 1 to length(plur_nums))
		var/n = plur_nums[pi]
		assert_eq(errors, "PLUR_UNITS([n])", PLUR_UNITS(n), plur_exp[pi])

	assert_eq(errors, "pluralize_russian frac 1.5", pluralize_russian(1.5, "секунду", "секунды", "секунд"), "секунды")
	assert_eq(errors, "pluralize_russian 3-arg fallback", pluralize_russian(5, "пилон", "пилоны"), "пилоны")

	assert_eq(errors, "PLUR_SECONDS_LEFT(1)", PLUR_SECONDS_LEFT(1), "секунда")
	assert_eq(errors, "PLUR_SECONDS_LEFT(2)", PLUR_SECONDS_LEFT(2), "секунды")
	assert_eq(errors, "PLUR_SECONDS_LEFT(5)", PLUR_SECONDS_LEFT(5), "секунд")
	assert_eq(errors, "PLUR_SECONDS_IN(1)", PLUR_SECONDS_IN(1), "секунду")
	assert_eq(errors, "PLUR_SECONDS_IN(2)", PLUR_SECONDS_IN(2), "секунды")
	assert_eq(errors, "PLUR_SECONDS_IN(5)", PLUR_SECONDS_IN(5), "секунд")
	assert_eq(errors, "PLUR_MINUTES_LEFT(1)", PLUR_MINUTES_LEFT(1), "минута")
	assert_eq(errors, "PLUR_MINUTES_LEFT(2)", PLUR_MINUTES_LEFT(2), "минуты")
	assert_eq(errors, "PLUR_MINUTES_LEFT(5)", PLUR_MINUTES_LEFT(5), "минут")
	assert_eq(errors, "PLUR_MINUTES_IN(1)", PLUR_MINUTES_IN(1), "минуту")
	assert_eq(errors, "PLUR_MINUTES_IN(2)", PLUR_MINUTES_IN(2), "минуты")
	assert_eq(errors, "PLUR_MINUTES_IN(5)", PLUR_MINUTES_IN(5), "минут")
	assert_eq(errors, "PLURALIZE_RUSSIAN_POINTS(1)", PLURALIZE_RUSSIAN_POINTS(1), "очко")
	assert_eq(errors, "PLURALIZE_RUSSIAN_POINTS(2)", PLURALIZE_RUSSIAN_POINTS(2), "очка")
	assert_eq(errors, "PLURALIZE_RUSSIAN_POINTS(5)", PLURALIZE_RUSSIAN_POINTS(5), "очков")

	// --- F. capitalize() ---
	assert_eq(errors, "capitalize empty", capitalize(""), "")
	assert_eq(errors, "capitalize ru", capitalize("тест"), "Тест")
	assert_eq(errors, "capitalize en", capitalize("test"), "Test")
	assert_eq(errors, "capitalize yo", capitalize("ёж"), "Ёж")

	qdel(D)
	qdel(A)
	qdel(B)

	if(length(errors))
		fail("\n" + jointext(errors, "\n"))
		return FALSE
	pass("All core translation helpers, macros, genders, pluralization, and capitalize checks passed.")
	return TRUE


/datum/unit_test/translation_registries
	name = "TRANSLATION: instantiated registries cases integrity."

/datum/unit_test/translation_registries/proc/check_datum_cases(list/errors, datum/D, label)
	if(isnull(D.cases))
		return FALSE
	if(!islist(D.cases))
		errors += "[label]: cases is not a list."
		return TRUE
	if(length(D.cases) != PREPOSITIONAL_CASE)
		errors += "[label]: expected [PREPOSITIONAL_CASE] case forms, got [length(D.cases)]."
		return TRUE
	for(var/i in NOMINATIVE_CASE to PREPOSITIONAL_CASE)
		var/form = D.cases[i]
		if(!istext(form) || !length(form))
			errors += "[label]: case form #[i] is empty or not text."
		var/resolved = D.get_ru_name(i)
		if(!istext(resolved) || !length(resolved))
			errors += "[label]: get_ru_name([i]) returned empty or non-text."
	return TRUE

/datum/unit_test/translation_registries/start_test()
	var/list/errors = list()
	var/checked = 0
	var/localized = 0

	for(var/reagent_id in global.chemical_reagents_list)
		var/datum/reagent/R = global.chemical_reagents_list[reagent_id]
		if(!R)
			continue
		checked++
		if(check_datum_cases(errors, R, "reagent [reagent_id] ([R.type])"))
			localized++

	if(SSjob)
		for(var/datum/job/J as anything in SSjob.all_occupations)
			if(!J)
				continue
			checked++
			if(check_datum_cases(errors, J, "job [J.title] ([J.type])"))
				localized++

	for(var/area/A as anything in global.all_areas)
		if(!A)
			continue
		checked++
		if(check_datum_cases(errors, A, "area [A.name] ([A.type])"))
			localized++

	if(length(errors))
		fail("\n" + jointext(errors, "\n"))
		return FALSE
	pass("Checked [checked] registry entries ([localized] with cases); all valid.")
	return TRUE
