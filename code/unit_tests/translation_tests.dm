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
	var/list/exp_anymorph_empty = list("", "", "", "и")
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
		assert_eq(errors, "ANYMORPH empty([B.gender])", ANYMORPH(B, "", "", "", "и"), exp_anymorph_empty[gi])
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


/datum/unit_test/translation_jobs_reagents
	name = "TRANSLATION: jobs, departments, reagents, and holder localization API."

/datum/unit_test/translation_jobs_reagents/proc/assert_eq(list/errors, label, actual, expected)
	if(actual != expected)
		errors += "[label]: expected [json_encode(expected)], got [json_encode(actual)]."

/datum/unit_test/translation_jobs_reagents/start_test()
	var/list/errors = list()

	// --- A. /datum/job, job_ru_title(), job_case() ---
	var/datum/job/J_empty = new
	assert_eq(errors, "job empty fallback", J_empty.get_ru_name(NOMINATIVE_CASE), "[J_empty]")

	var/datum/job/J = new
	J.title = "Test Job"
	assert_eq(errors, "job title fallback get_ru_name", J.get_ru_name(NOMINATIVE_CASE), "Test Job")
	assert_eq(errors, "job title fallback CASE", CASE(J, GENITIVE_CASE), "Test Job")

	J.ru_title = "Тестовая должность"
	assert_eq(errors, "job ru_title fallback NOM", J.get_ru_name(NOMINATIVE_CASE), "Тестовая должность")
	assert_eq(errors, "job ru_title fallback GEN", J.get_ru_name(GENITIVE_CASE), "Тестовая должность")

	var/list/job_cases = list("инженер", "инженера", "инженеру", "инженера", "инженером", "инженере")
	J.cases = job_cases
	for(var/i in NOMINATIVE_CASE to PREPOSITIONAL_CASE)
		assert_eq(errors, "job get_ru_name([i])", J.get_ru_name(i), job_cases[i])
		assert_eq(errors, "job CASE([i])", CASE(J, i), job_cases[i])

	assert_eq(errors, "job OOB 0 with ru_title", J.get_ru_name(0), "Тестовая должность")
	assert_eq(errors, "job OOB 7 with ru_title", J.get_ru_name(7), "Тестовая должность")
	J.ru_title = null
	assert_eq(errors, "job OOB 0 without ru_title", J.get_ru_name(0), "Test Job")
	assert_eq(errors, "job OOB 7 without ru_title", J.get_ru_name(7), "Test Job")

	var/list/short_job_cases = list("инженер", "инженера")
	J.cases = short_job_cases
	assert_eq(errors, "job short cases NOM", J.get_ru_name(NOMINATIVE_CASE), "инженер")
	assert_eq(errors, "job short cases DAT fallback", J.get_ru_name(DATIVE_CASE), "Test Job")

	assert_eq(errors, "job_ru_title(null)", job_ru_title(null), "")
	assert_eq(errors, "job_ru_title(empty)", job_ru_title(""), "")
	assert_eq(errors, "job_case(null)", job_case(null, NOMINATIVE_CASE), "")
	assert_eq(errors, "job_case(empty)", job_case("", GENITIVE_CASE), "")
	assert_eq(errors, "job_ru_title(unknown)", job_ru_title("Unknown Job"), "Unknown Job")
	assert_eq(errors, "job_case(unknown)", job_case("Unknown Job", GENITIVE_CASE), "Unknown Job")

	if(SSjob && length(SSjob.all_occupations))
		var/datum/job/real_job = null
		for(var/datum/job/candidate as anything in SSjob.all_occupations)
			if(candidate && candidate.title && SSjob.name_occupations?[candidate.title] == candidate)
				real_job = candidate
				break
		if(real_job)
			var/orig_ru_title = real_job.ru_title
			var/list/orig_cases = real_job.cases
			real_job.ru_title = null
			real_job.cases = null
			assert_eq(errors, "real job title fallback ru_title", job_ru_title(real_job.title), real_job.title)
			assert_eq(errors, "real job title fallback case", job_case(real_job.title, GENITIVE_CASE), real_job.title)

			real_job.cases = job_cases
			assert_eq(errors, "real job cases capitalize ru_title", job_ru_title(real_job.title), "Инженер")
			assert_eq(errors, "real job cases NOM", job_case(real_job.title, NOMINATIVE_CASE), "инженер")
			assert_eq(errors, "real job cases GEN", job_case(real_job.title, GENITIVE_CASE), "инженера")
			assert_eq(errors, "real job cases OOB 0", job_case(real_job.title, 0), real_job.title)

			real_job.ru_title = "Главный инженер"
			assert_eq(errors, "real job explicit ru_title", job_ru_title(real_job.title), "Главный инженер")
			assert_eq(errors, "real job cases DAT with ru_title", job_case(real_job.title, DATIVE_CASE), "инженеру")
			assert_eq(errors, "real job cases OOB 7 with ru_title", job_case(real_job.title, 7), "Главный инженер")

			real_job.ru_title = orig_ru_title
			real_job.cases = orig_cases

	// --- B. /datum/department, department_ru_title(), department_case() ---
	var/datum/department/DEP_empty = new
	assert_eq(errors, "department empty fallback", DEP_empty.get_ru_name(NOMINATIVE_CASE), "[DEP_empty]")

	var/datum/department/DEP = new
	DEP.title = "Test Department"
	assert_eq(errors, "department title fallback NOM", DEP.get_ru_name(NOMINATIVE_CASE), "Test Department")
	assert_eq(errors, "department title fallback CASE", CASE(DEP, GENITIVE_CASE), "Test Department")

	DEP.ru_title = "Тестовый отдел"
	assert_eq(errors, "department ru_title fallback NOM", DEP.get_ru_name(NOMINATIVE_CASE), "Тестовый отдел")
	assert_eq(errors, "department ru_title fallback GEN", DEP.get_ru_name(GENITIVE_CASE), "Тестовый отдел")

	var/list/dep_cases = list("инженерный отдел", "инженерного отдела", "инженерному отделу", "инженерный отдел", "инженерным отделом", "инженерном отделе")
	DEP.cases = dep_cases
	for(var/i in NOMINATIVE_CASE to PREPOSITIONAL_CASE)
		assert_eq(errors, "department get_ru_name([i])", DEP.get_ru_name(i), dep_cases[i])
		assert_eq(errors, "department CASE([i])", CASE(DEP, i), dep_cases[i])

	assert_eq(errors, "department OOB 0 with ru_title", DEP.get_ru_name(0), "Тестовый отдел")
	assert_eq(errors, "department OOB 7 with ru_title", DEP.get_ru_name(7), "Тестовый отдел")
	DEP.ru_title = null
	assert_eq(errors, "department OOB 0 without ru_title", DEP.get_ru_name(0), "Test Department")
	assert_eq(errors, "department OOB 7 without ru_title", DEP.get_ru_name(7), "Test Department")

	assert_eq(errors, "department_ru_title(null)", department_ru_title(null), "")
	assert_eq(errors, "department_ru_title(empty)", department_ru_title(""), "")
	assert_eq(errors, "department_case(null)", department_case(null, NOMINATIVE_CASE), "")
	assert_eq(errors, "department_case(empty)", department_case("", GENITIVE_CASE), "")
	assert_eq(errors, "department_ru_title(unknown)", department_ru_title("Unknown Department"), "Unknown Department")
	assert_eq(errors, "department_case(unknown)", department_case("Unknown Department", GENITIVE_CASE), "Unknown Department")

	if(SSjob && length(SSjob.departments))
		var/datum/department/real_dep = null
		for(var/datum/department/candidate as anything in SSjob.departments)
			if(candidate && candidate.title && SSjob.name_departments?[candidate.title] == candidate)
				real_dep = candidate
				break
		if(real_dep)
			var/orig_dep_ru_title = real_dep.ru_title
			var/list/orig_dep_cases = real_dep.cases
			real_dep.ru_title = null
			real_dep.cases = null
			assert_eq(errors, "real dep title fallback ru_title", department_ru_title(real_dep.title), real_dep.title)
			assert_eq(errors, "real dep title fallback case", department_case(real_dep.title, GENITIVE_CASE), real_dep.title)

			real_dep.cases = dep_cases
			assert_eq(errors, "real dep cases capitalize ru_title", department_ru_title(real_dep.title), "Инженерный отдел")
			assert_eq(errors, "real dep cases GEN", department_case(real_dep.title, GENITIVE_CASE), "инженерного отдела")

			real_dep.ru_title = "Отдел инженерии"
			assert_eq(errors, "real dep explicit ru_title", department_ru_title(real_dep.title), "Отдел инженерии")
			assert_eq(errors, "real dep cases ABL with ru_title", department_case(real_dep.title, ABLATIVE_CASE), "инженерным отделом")
			assert_eq(errors, "real dep cases OOB 7 with ru_title", department_case(real_dep.title, 7), "Отдел инженерии")

			real_dep.ru_title = orig_dep_ru_title
			real_dep.cases = orig_dep_cases

	// --- C. /datum/reagent ---
	var/datum/reagent/R = new
	assert_eq(errors, "reagent default gender", R.gender, NEUTER)
	assert_eq(errors, "reagent default fallback get_ru_name", R.get_ru_name(NOMINATIVE_CASE), R.name)
	assert_eq(errors, "reagent default fallback CASE", CASE(R, GENITIVE_CASE), R.name)

	R.name = "Water"
	assert_eq(errors, "reagent renamed fallback", R.get_ru_name(NOMINATIVE_CASE), "Water")

	var/list/genders = list(MALE, FEMALE, NEUTER, PLURAL)
	var/list/exp_anymorph = list("жидкий", "жидкая", "жидкое", "жидкие")
	var/list/exp_they = list("он", "она", "оно", "они")
	var/list/exp_verb = list("", "а", "о", "и")
	for(var/gi in 1 to length(genders))
		R.gender = genders[gi]
		assert_eq(errors, "reagent ANYMORPH([R.gender])", ANYMORPH(R, "жидкий", "жидкая", "жидкое", "жидкие"), exp_anymorph[gi])
		assert_eq(errors, "reagent THEY_RU([R.gender])", THEY_RU(R), exp_they[gi])
		assert_eq(errors, "reagent VERB_RU([R.gender])", VERB_RU(R), exp_verb[gi])

	var/list/reagent_cases = list("вода", "воды", "воде", "воду", "водой", "воде")
	R.cases = reagent_cases
	for(var/i in NOMINATIVE_CASE to PREPOSITIONAL_CASE)
		assert_eq(errors, "reagent get_ru_name([i])", R.get_ru_name(i), reagent_cases[i])
		assert_eq(errors, "reagent CASE([i])", CASE(R, i), reagent_cases[i])
	assert_eq(errors, "reagent OOB 0", R.get_ru_name(0), "Water")
	assert_eq(errors, "reagent OOB 7", R.get_ru_name(7), "Water")

	var/list/short_reagent_cases = list("вода")
	R.cases = short_reagent_cases
	assert_eq(errors, "reagent short cases NOM", R.get_ru_name(NOMINATIVE_CASE), "вода")
	assert_eq(errors, "reagent short cases GEN fallback", R.get_ru_name(GENITIVE_CASE), "Water")

	// --- D. /datum/reagents/get_master_reagent_ru_name() ---
	var/datum/reagents/holder = new(100)
	assert_eq(errors, "holder empty NOM", holder.get_master_reagent_ru_name(), null)
	assert_eq(errors, "holder empty GEN", holder.get_master_reagent_ru_name(GENITIVE_CASE), null)

	var/datum/reagent/R1 = new
	R1.name = "Plain Reagent"
	R1.volume = 10
	holder.reagent_list += R1
	assert_eq(errors, "holder single no cases NOM", holder.get_master_reagent_ru_name(), "Plain Reagent")
	assert_eq(errors, "holder single no cases GEN", holder.get_master_reagent_ru_name(GENITIVE_CASE), "Plain Reagent")

	var/list/r1_cases = list("спирт", "спирта", "спирту", "спирт", "спиртом", "спирте")
	R1.cases = r1_cases
	assert_eq(errors, "holder single with cases NOM", holder.get_master_reagent_ru_name(NOMINATIVE_CASE), "спирт")
	assert_eq(errors, "holder single with cases GEN", holder.get_master_reagent_ru_name(GENITIVE_CASE), "спирта")

	var/datum/reagent/R2 = new
	R2.name = "Major Reagent"
	var/list/r2_cases = list("кислота", "кислоты", "кислоте", "кислоту", "кислотой", "кислоте")
	R2.cases = r2_cases
	R2.volume = 25
	holder.reagent_list += R2
	assert_eq(errors, "holder multi picks R2 NOM", holder.get_master_reagent_ru_name(NOMINATIVE_CASE), "кислота")
	assert_eq(errors, "holder multi picks R2 GEN", holder.get_master_reagent_ru_name(GENITIVE_CASE), "кислоты")

	R1.volume = 40
	assert_eq(errors, "holder multi picks R1 NOM", holder.get_master_reagent_ru_name(NOMINATIVE_CASE), "спирт")
	assert_eq(errors, "holder multi picks R1 GEN", holder.get_master_reagent_ru_name(GENITIVE_CASE), "спирта")

	qdel(J)
	qdel(J_empty)
	qdel(DEP)
	qdel(DEP_empty)
	qdel(R)
	qdel(holder)

	if(length(errors))
		fail("\n" + jointext(errors, "\n"))
		return FALSE
	pass("All job, department, reagent, and holder localization checks passed.")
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
		for(var/datum/department/D as anything in SSjob.departments)
			if(!D)
				continue
			checked++
			if(check_datum_cases(errors, D, "department [D.title] ([D.type])"))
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
