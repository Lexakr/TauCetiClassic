 ////////////////
 //AWAY MISSION//
 ////////////////

//Away Missions
/area/awaymission
	name = "Strange Location"
	cases = list("странная локация", "странной локации", "странной локации", "странную локацию", "странной локацией", "странной локации")
	gender = FEMALE
	icon_state = "away"
	dynamic_lighting = TRUE

//Example map
/area/awaymission/example
	name = "Strange Station"
	cases = list("странная станция", "странной станции", "странной станции", "странную станцию", "странной станцией", "странной станции")
	gender = FEMALE

//Wild West
/area/awaymission/wildwest/mines
	name = "Wild West Mines"
	cases = list("шахты Дикого Запада", "шахт Дикого Запада", "шахтам Дикого Запада", "шахты Дикого Запада", "шахтами Дикого Запада", "шахтах Дикого Запада")
	gender = PLURAL
	icon_state = "away1"
	requires_power = 0

/area/awaymission/wildwest/mansion
	name = "Wild West Mansion"
	cases = list("особняк Дикого Запада", "особняка Дикого Запада", "особняку Дикого Запада", "особняк Дикого Запада", "особняком Дикого Запада", "особняке Дикого Запада")
	gender = MALE
	icon_state = "away2"
	requires_power = 0

/area/awaymission/wildwest/refinery
	name = "Wild West Refinery"
	cases = list("перерабатывающий завод Дикого Запада", "перерабатывающего завода Дикого Запада", "перерабатывающему заводу Дикого Запада", "перерабатывающий завод Дикого Запада", "перерабатывающим заводом Дикого Запада", "перерабатывающем заводе Дикого Запада")
	gender = MALE
	icon_state = "away3"
	requires_power = 0

/area/awaymission/wildwest/vault
	name = "Wild West Vault"
	cases = list("хранилище Дикого Запада", "хранилища Дикого Запада", "хранилищу Дикого Запада", "хранилище Дикого Запада", "хранилищем Дикого Запада", "хранилище Дикого Запада")
	gender = NEUTER
	icon_state = "away3"

/area/awaymission/wildwest/vaultdoors
	name = "Wild West Vault Doors"  // this is to keep the vault area being entirely lit because of requires_power
	cases = list("двери хранилища Дикого Запада", "дверей хранилища Дикого Запада", "дверям хранилища Дикого Запада", "двери хранилища Дикого Запада", "дверями хранилища Дикого Запада", "дверях хранилища Дикого Запада")
	gender = PLURAL
	icon_state = "away2"
	requires_power = 0

//Junkyard
/area/awaymission/junkyard
	name = "Junkyard"
	cases = list("свалка", "свалки", "свалке", "свалку", "свалкой", "свалке")
	gender = FEMALE
	icon_state = "away"
	always_unpowered = 1
	outdoors = TRUE
	var/list/mob_spawn_list = list(
		/mob/living/simple_animal/tindalos = 5,
		/mob/living/simple_animal/lizard = 4,
		/mob/living/simple_animal/mouse = 1,
		/mob/living/simple_animal/yithian = 3,
		/mob/living/simple_animal/hostile/asteroid/goldgrub = 2
	)

/area/awaymission/junkyard/medium
	mob_spawn_list = list(
		/mob/living/simple_animal/hostile/asteroid/goliath = 3,
		/mob/living/simple_animal/hostile/asteroid/basilisk = 3,
		/mob/living/simple_animal/hostile/asteroid/hivelord = 3,
		/mob/living/simple_animal/hostile/retaliate/malf_drone/mining = 1,
	)

/area/awaymission/junkyard/hard
	mob_spawn_list = list(
		/mob/living/simple_animal/hostile/giant_spider/hunter = 1,
		/mob/living/simple_animal/hostile/giant_spider = 1
	)

/area/awaymission/junkyard/atom_init()
	. = ..()
	AddComponent(/datum/component/spawn_area,
		"junkyard",
		CALLBACK(src, PROC_REF(Spawn)),
		CALLBACK(src, PROC_REF(Despawn)),
		CALLBACK(src, PROC_REF(CheckSpawn)),
		8,
		16,
		10 SECONDS,
		1 MINUTE,
	)

/area/awaymission/junkyard/proc/Spawn(turf/T)
	var/to_spawn = pickweight(mob_spawn_list)
	var/atom/A = new to_spawn(T)
	if(A)
		return list(A)
	return null

/area/awaymission/junkyard/proc/Despawn(atom/movable/instance)
	var/mob/M = instance
	if(M.stat == DEAD)
		return
	qdel(M)

/area/awaymission/junkyard/proc/CheckSpawn(turf/T)
	if(!istype(T, /turf/simulated/floor/plating/ironsand/junkyard))
		return FALSE
	return T.is_mob_placeable(null)

/area/awaymission/BMPship1
	name = "Aft Block"
	cases = list("кормовой отсек", "кормового отсека", "кормовому отсеку", "кормовой отсек", "кормовым отсеком", "кормовом отсеке")
	gender = MALE
	icon_state = "away1"

/area/awaymission/BMPship2
	name = "Midship Block"
	cases = list("средний отсек", "среднего отсека", "среднему отсеку", "средний отсек", "средним отсеком", "среднем отсеке")
	gender = MALE
	icon_state = "away2"

/area/awaymission/BMPship3
	name = "Fore Block"
	cases = list("носовой отсек", "носового отсека", "носовому отсеку", "носовой отсек", "носовым отсеком", "носовом отсеке")
	gender = MALE
	icon_state = "away3"

/area/awaymission/spacebattle
	name = "Space Battle"
	cases = list("зона космического боя", "зоны космического боя", "зоне космического боя", "зону космического боя", "зоной космического боя", "зоне космического боя")
	gender = FEMALE
	icon_state = "away"
	requires_power = 0

/area/awaymission/spacebattle/cruiser
	name = "Nanotrasen Cruiser"
	cases = list("крейсер НаноТрейзен", "крейсера НаноТрейзен", "крейсеру НаноТрейзен", "крейсер НаноТрейзен", "крейсером НаноТрейзен", "крейсере НаноТрейзен")
	gender = MALE

/area/awaymission/spacebattle/syndicate1
	name = "Syndicate Assault Ship 1"
	cases = list("штурмовой корабль Синдиката №1", "штурмового корабля Синдиката №1", "штурмовому кораблю Синдиката №1", "штурмовой корабль Синдиката №1", "штурмовым кораблём Синдиката №1", "штурмовом корабле Синдиката №1")
	gender = MALE

/area/awaymission/spacebattle/syndicate2
	name = "Syndicate Assault Ship 2"
	cases = list("штурмовой корабль Синдиката №2", "штурмового корабля Синдиката №2", "штурмовому кораблю Синдиката №2", "штурмовой корабль Синдиката №2", "штурмовым кораблём Синдиката №2", "штурмовом корабле Синдиката №2")
	gender = MALE

/area/awaymission/spacebattle/syndicate3
	name = "Syndicate Assault Ship 3"
	cases = list("штурмовой корабль Синдиката №3", "штурмового корабля Синдиката №3", "штурмовому кораблю Синдиката №3", "штурмовой корабль Синдиката №3", "штурмовым кораблём Синдиката №3", "штурмовом корабле Синдиката №3")
	gender = MALE

/area/awaymission/spacebattle/syndicate4
	name = "Syndicate War Sphere 1"
	cases = list("боевая сфера Синдиката №1", "боевой сферы Синдиката №1", "боевой сфере Синдиката №1", "боевую сферу Синдиката №1", "боевой сферой Синдиката №1", "боевой сфере Синдиката №1")
	gender = FEMALE

/area/awaymission/spacebattle/syndicate5
	name = "Syndicate War Sphere 2"
	cases = list("боевая сфера Синдиката №2", "боевой сферы Синдиката №2", "боевой сфере Синдиката №2", "боевую сферу Синдиката №2", "боевой сферой Синдиката №2", "боевой сфере Синдиката №2")
	gender = FEMALE

/area/awaymission/spacebattle/syndicate6
	name = "Syndicate War Sphere 3"
	cases = list("боевая сфера Синдиката №3", "боевой сферы Синдиката №3", "боевой сфере Синдиката №3", "боевую сферу Синдиката №3", "боевой сферой Синдиката №3", "боевой сфере Синдиката №3")
	gender = FEMALE

/area/awaymission/spacebattle/syndicate7
	name = "Syndicate Fighter"
	cases = list("истребитель Синдиката", "истребителя Синдиката", "истребителю Синдиката", "истребитель Синдиката", "истребителем Синдиката", "истребителе Синдиката")
	gender = MALE

/area/awaymission/spacebattle/secret
	name = "Hidden Chamber"
	cases = list("скрытая камера", "скрытой камеры", "скрытой камере", "скрытую камеру", "скрытой камерой", "скрытой камере")
	gender = FEMALE

//Labs
/area/awaymission/labs/desert
	name = "Mars"
	cases = list("Марс", "Марса", "Марсу", "Марс", "Марсом", "Марсе")
	gender = MALE
	icon_state = "away"

/area/awaymission/labs/gateway
	name = "Labs Gateway"
	cases = list("врата лаборатории", "врат лаборатории", "вратам лаборатории", "врата лаборатории", "вратами лаборатории", "вратах лаборатории")
	gender = PLURAL
	icon_state = "teleporter"

/area/awaymission/labs/militarydivision
	name = "Military Division"
	cases = list("военное подразделение", "военного подразделения", "военному подразделению", "военное подразделение", "военным подразделением", "военном подразделении")
	gender = NEUTER
	icon_state = "Tactical"

/area/awaymission/labs/researchdivision
	name = "Labs RnD"
	cases = list("научный отдел лаборатории", "научного отдела лаборатории", "научному отделу лаборатории", "научный отдел лаборатории", "научным отделом лаборатории", "научном отделе лаборатории")
	gender = MALE
	icon_state = "research"

/area/awaymission/labs/cave
	name = "Labs cave"
	cases = list("пещера лаборатории", "пещеры лаборатории", "пещере лаборатории", "пещеру лаборатории", "пещерой лаборатории", "пещере лаборатории")
	gender = FEMALE
	icon_state = "mining"

/area/awaymission/labs/solars
	name = "Labs solars"
	cases = list("солнечные панели лаборатории", "солнечных панелей лаборатории", "солнечным панелям лаборатории", "солнечные панели лаборатории", "солнечными панелями лаборатории", "солнечных панелях лаборатории")
	gender = PLURAL
	icon_state = "panelsA"

/area/awaymission/labs/command
	name = "labs command"
	cases = list("командный отсек лаборатории", "командного отсека лаборатории", "командному отсеку лаборатории", "командный отсек лаборатории", "командным отсеком лаборатории", "командном отсеке лаборатории")
	gender = MALE
	icon_state = "bridge"

/area/awaymission/labs/cargo
	name = "Labs cargo"
	cases = list("отдел снабжения лаборатории", "отдела снабжения лаборатории", "отделу снабжения лаборатории", "отдел снабжения лаборатории", "отделом снабжения лаборатории", "отделе снабжения лаборатории")
	gender = MALE
	icon_state = "quartstorage"

/area/awaymission/labs/civilian
	name = "Labs civilian"
	cases = list("гражданский отсек лаборатории", "гражданского отсека лаборатории", "гражданскому отсеку лаборатории", "гражданский отсек лаборатории", "гражданским отсеком лаборатории", "гражданском отсеке лаборатории")
	gender = MALE
	icon_state = "cafeteria"

/area/awaymission/labs/security
	name = "Labs security"
	cases = list("отдел службы безопасности лаборатории", "отдела службы безопасности лаборатории", "отделу службы безопасности лаборатории", "отдел службы безопасности лаборатории", "отделом службы безопасности лаборатории", "отделе службы безопасности лаборатории")
	gender = MALE
	icon_state = "security"

/area/awaymission/labs/medical
	name = "Labs medical"
	cases = list("медблок лаборатории", "медблока лаборатории", "медблоку лаборатории", "медблок лаборатории", "медблоком лаборатории", "медблоке лаборатории")
	gender = MALE
	icon_state = "medbay"

//Listening Post
/area/awaymission/listeningpost
	name = "Listening Post"
	cases = list("аванпост прослушивания", "аванпоста прослушивания", "аванпосту прослушивания", "аванпост прослушивания", "аванпостом прослушивания", "аванпосте прослушивания")
	gender = MALE
	icon_state = "away"
	requires_power = 0

//Beach
/area/awaymission/beach
	name = "Beach"
	cases = list("пляж", "пляжа", "пляжу", "пляж", "пляжем", "пляже")
	gender = MALE
	icon_state = "null"
	dynamic_lighting = FALSE
	requires_power = 0
