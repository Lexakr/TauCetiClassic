 ///////////
 //CENTCOM//
 ///////////

// Respectful request when adding new zones, add RU cases. Since zones are starting to be actively used in translation.

//Centcom
/area/centcom
	name = "Centcom"
	cases = list("отделение ЦК", "отделения ЦК", "отделению ЦК", "отделения ЦК", "отделением ЦК", "отделении ЦК")
	gender = NEUTER
	icon_state = "centcom"
	requires_power = 0
	dynamic_lighting = TRUE

/area/centcom/control
	name = "Centcom Control"
	cases = list("центр управления ЦК", "центра управления ЦК", "центру управления ЦК", "центра управления ЦК", "центром управления ЦК", "центром управления ЦК")
	gender = MALE

/area/centcom/evac
	name = "Centcom Emergency Shuttle"
	cases = list("эвакуационный шаттл ЦК", "эвакуационного шаттла ЦК", "эвакуационному шаттлу ЦК", "эвакуационного шаттла ЦК", "эвакуационным шаттлом ЦК", "эвакуационном шаттле ЦК")
	gender = MALE

/area/centcom/ferry
	name = "Centcom Transport Shuttle"
	cases = list("транспортный шаттл ЦК", "транспортного шаттла ЦК", "транспортному шаттлу ЦК", "транспортного шаттла ЦК", "транспортным шаттлом ЦК", "транспортном шаттле ЦК")
	gender = MALE

/area/centcom/shuttle
	name = "Centcom Administration Shuttle"
	cases = list("административный шаттл ЦК", "административного шаттла ЦК", "административному шаттлу ЦК", "административного шаттла ЦК", "административным шаттлом ЦК", "административном шаттле ЦК")
	gender = MALE

/area/centcom/test
	name = "Centcom Testing Facility"
	cases = list("испытательное учреждение ЦК", "испытательного учреждения ЦК", "испытательному учреждению ЦК", "испытательное учреждение ЦК", "испытательным учреждением ЦК", "испытательном учреждении ЦК")
	gender = NEUTER

/area/centcom/living
	name = "Centcom Living Quarters"
	cases = list("жилые апартаменты ЦК", "жилых апартаментов ЦК", "жилым апартаментам ЦК", "жилые апартаменты ЦК", "жилыми апартаментами ЦК", "жилых апартаментах ЦК")
	gender = PLURAL

/area/centcom/specops
	name = "Centcom Special Ops"
	cases = list("штаб спец.сил ЦК", "штаба спец.сил ЦК", "штабу спец.сил ЦК", "штаб спец.сил ЦК", "штабом спец.сил ЦК", "штабе спец.сил ЦК")
	gender = MALE

/area/centcom/holding
	name = "Centcom Checkpoint"
	cases = list("КПП ЦК", "КПП ЦК", "КПП ЦК", "КПП ЦК", "КПП ЦК", "КПП ЦК")
	gender = MALE

/area/centcom/bar
	name = "Centcom Bar"
	cases = list("бар ЦК", "бара ЦК", "бару ЦК", "бар ЦК", "баром ЦК", "баре ЦК")
	gender = MALE

/area/centcom/waitingroom
	name = "Centcom Waiting Hall"
	cases = list("зал ожидания ЦК", "зала ожидания ЦК", "залу ожидания ЦК", "зал ожидания ЦК", "залом ожидания ЦК", "зале ожидания ЦК")
	gender = MALE

//PRISON
/area/centcom/prison
	name = "Solitary Confinement"
	cases = list("тюремное отделение ЦК", "тюремного отделения ЦК", "тюремному отделению ЦК", "тюремное отделение ЦК", "тюремным отделением ЦК", "тюремном отделении ЦК")
	gender = NEUTER
	icon_state = "brig"

//Thunderdome
/area/centcom/tdome
	name = "Thunderdome"
	cases = list("тандердом", "тандердома", "тандердому", "тандердом", "тандердомом", "тандердоме")
	gender = MALE
	icon_state = "thunder"
	requires_power = 0
	dynamic_lighting = TRUE

/area/centcom/tdome/tdome1
	name = "Thunderdome (Team 1)"
	cases = list("тандердом (команда 1)", "тандердома (команда 1)", "тандердому (команда 1)", "тандердом (команда 1)", "тандердомом (команда 1)", "тандердоме (команда 1)")
	gender = MALE
	icon_state = "green"

/area/centcom/tdome/tdome2
	name = "Thunderdome (Team 2)"
	cases = list("тандердом (команда 2)", "тандердома (команда 2)", "тандердому (команда 2)", "тандердом (команда 2)", "тандердомом (команда 2)", "тандердоме (команда 2)")
	gender = MALE
	icon_state = "yellow"

/area/centcom/tdome/tdomeadmin
	name = "Thunderdome (Admin.)"
	cases = list("тандердом (администрация)", "тандердома (администрация)", "тандердому (администрация)", "тандердом (администрация)", "тандердомом (администрация)", "тандердоме (администрация)")
	gender = MALE
	icon_state = "purple"

/area/centcom/tdome/tdomeobserve
	name = "Thunderdome (Observer.)"
	cases = list("тандердом (наблюдатели)", "тандердома (наблюдатели)", "тандердому (наблюдатели)", "тандердом (наблюдатели)", "тандердомом (наблюдатели)", "тандердоме (наблюдатели)")
	gender = MALE
	icon_state = "purple"

// CENTCOM AREA LIST
var/global/list/centcom_areas_typecache = typecacheof(centcom_shuttle_areas + typesof(/area/centcom))
