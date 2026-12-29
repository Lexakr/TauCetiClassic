/datum/department
	// tag of the department
	var/title
	// Localized Russian display title for UI, manifests, etc. (does not replace var/title)
	var/ru_title = null
	// tag of the job who is head of the department
	var/head
	// order in manifests/etc.
	var/order = 100
	// manifest color
	var/color = "#ffffff"
	// if we should create account for this department
	var/station_account = TRUE

/datum/department/get_ru_name(case_id = NOMINATIVE_CASE)
	if(case_id >= NOMINATIVE_CASE && length(cases) >= case_id && cases[case_id])
		return cases[case_id]
	return ru_title || title || "[src]"

/proc/department_ru_title(title)
	if(!title)
		return ""
	var/datum/department/D
	if(istext(title))
		D = SSjob?.name_departments?[title]
	if(D)
		if(D.ru_title)
			return D.ru_title
		if(length(D.cases) >= NOMINATIVE_CASE && D.cases[NOMINATIVE_CASE])
			return capitalize(D.cases[NOMINATIVE_CASE])
		return D.title || "[title]"
	return "[title]"

/proc/department_case(title, case_id = NOMINATIVE_CASE)
	if(!title)
		return ""
	var/datum/department/D
	if(istext(title))
		D = SSjob?.name_departments?[title]
	if(D)
		return D.get_ru_name(case_id)
	return "[title]"
