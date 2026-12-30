 ////////////////////
 //SPACE STRUCTURES//
 ////////////////////

//DJSTATION

/area/space_structures/djstation
	name = "Ruskie DJ Station"
	cases = list("русская диджей-станция", "русской диджей-станции", "русской диджей-станции", "русскую диджей-станцию", "русской диджей-станцией", "русской диджей-станции")
	gender = FEMALE
	icon_state = "DJ"

/area/space_structures/djstation/solars
	name = "DJ Station Solars"
	cases = list("солнечные панели диджей-станции", "солнечных панелей диджей-станции", "солнечным панелям диджей-станции", "солнечные панели диджей-станции", "солнечными панелями диджей-станции", "солнечных панелях диджей-станции")
	gender = PLURAL
	icon_state = "DJ"


//DERELICT

/area/space_structures/derelict
	name = "Derelict Station"
	cases = list("заброшенная станция", "заброшенной станции", "заброшенной станции", "заброшенную станцию", "заброшенной станцией", "заброшенной станции")
	gender = FEMALE
	icon_state = "storage"
	looped_ambience = 'sound/ambience/loop_space.ogg'

/area/space_structures/derelict/hallway/primary
	name = "Derelict Primary Hallway"
	cases = list("главный коридор заброшенной станции", "главного коридора заброшенной станции", "главному коридору заброшенной станции", "главный коридор заброшенной станции", "главным коридором заброшенной станции", "главном коридоре заброшенной станции")
	gender = MALE
	icon_state = "hallP"

/area/space_structures/derelict/hallway/secondary
	name = "Derelict Secondary Hallway"
	cases = list("вторичный коридор заброшенной станции", "вторичного коридора заброшенной станции", "вторичному коридору заброшенной станции", "вторичный коридор заброшенной станции", "вторичным коридором заброшенной станции", "вторичном коридоре заброшенной станции")
	gender = MALE
	icon_state = "hallS"

/area/space_structures/derelict/arrival
	name = "Derelict Arrival Centre"
	cases = list("центр прибытия заброшенной станции", "центра прибытия заброшенной станции", "центру прибытия заброшенной станции", "центр прибытия заброшенной станции", "центром прибытия заброшенной станции", "центре прибытия заброшенной станции")
	gender = MALE
	icon_state = "yellow"

/area/space_structures/derelict/bridge
	name = "Derelict Control Room"
	cases = list("комната управления заброшенной станции", "комнаты управления заброшенной станции", "комнате управления заброшенной станции", "комнату управления заброшенной станции", "комнатой управления заброшенной станции", "комнате управления заброшенной станции")
	gender = FEMALE
	icon_state = "bridge"

/area/space_structures/derelict/bridge/access
	name = "Derelict Control Room Access"
	cases = list("вход в комнату управления заброшенной станции", "входа в комнату управления заброшенной станции", "входу в комнату управления заброшенной станции", "вход в комнату управления заброшенной станции", "входом в комнату управления заброшенной станции", "входе в комнату управления заброшенной станции")
	gender = MALE
	icon_state = "auxstorage"

/area/space_structures/derelict/bridge/ai_upload
	name = "Derelict Computer Core"
	cases = list("компьютерное ядро заброшенной станции", "компьютерного ядра заброшенной станции", "компьютерному ядру заброшенной станции", "компьютерное ядро заброшенной станции", "компьютерным ядром заброшенной станции", "компьютерном ядре заброшенной станции")
	gender = NEUTER
	icon_state = "ai"

/area/space_structures/derelict/solar_control
	name = "Derelict Solar Control"
	cases = list("комната управления солнечными панелями заброшенной станции", "комнаты управления солнечными панелями заброшенной станции", "комнате управления солнечными панелями заброшенной станции", "комнату управления солнечными панелями заброшенной станции", "комнатой управления солнечными панелями заброшенной станции", "комнате управления солнечными панелями заброшенной станции")
	gender = FEMALE
	icon_state = "engine"

/area/space_structures/derelict/medical
	name = "Derelict Medbay"
	cases = list("медблок заброшенной станции", "медблока заброшенной станции", "медблоку заброшенной станции", "медблок заброшенной станции", "медблоком заброшенной станции", "медблоке заброшенной станции")
	gender = MALE
	icon_state = "medbay"

/area/space_structures/derelict/medical/chapel
	name = "Derelict Chapel"
	cases = list("церковь заброшенной станции", "церкви заброшенной станции", "церкви заброшенной станции", "церковь заброшенной станции", "церковью заброшенной станции", "церкви заброшенной станции")
	gender = FEMALE
	icon_state = "chapel"

/area/space_structures/derelict/solar/starboard
	name = "Derelict Starboard Solar Array"
	cases = list("восточные солнечные панели заброшенной станции", "восточных солнечных панелей заброшенной станции", "восточным солнечным панелям заброшенной станции", "восточные солнечные панели заброшенной станции", "восточными солнечными панелями заброшенной станции", "восточных солнечных панелях заброшенной станции")
	gender = PLURAL
	icon_state = "panelsS"
	looped_ambience = 'sound/ambience/loop_space.ogg'

/area/space_structures/derelict/solar/aft
	name = "Derelict Aft Solar Array"
	cases = list("южные солнечные панели заброшенной станции", "южных солнечных панелей заброшенной станции", "южным солнечным панелям заброшенной станции", "южные солнечные панели заброшенной станции", "южными солнечными панелями заброшенной станции", "южных солнечных панелях заброшенной станции")
	gender = PLURAL
	icon_state = "panelsA"

/area/space_structures/derelict/singularity_engine
	name = "Derelict Singularity Engine"
	cases = list("двигатель сингулярности заброшенной станции", "двигателя сингулярности заброшенной станции", "двигателю сингулярности заброшенной станции", "двигатель сингулярности заброшенной станции", "двигателем сингулярности заброшенной станции", "двигателе сингулярности заброшенной станции")
	gender = MALE
	icon_state = "engine"

//Random structures

/area/space_structures/teleporter
	name = "Derelict Teleporter"
	cases = list("заброшенный телепортер", "заброшенного телепортера", "заброшенному телепортеру", "заброшенный телепортер", "заброшенным телепортером", "заброшенном телепортере")
	gender = MALE
	icon_state = "teleporter"

/area/space_structures/abandoned_ship
	name = "Abandoned Ship"
	cases = list("заброшенный корабль", "заброшенного корабля", "заброшенному кораблю", "заброшенный корабль", "заброшенным кораблём", "заброшенном корабле")
	gender = MALE
	icon_state = "yellow"

/area/space_structures/agrospheregarden
	name = "Agroshere Structure"
	cases = list("агросфера", "агросферы", "агросфере", "агросферу", "агросферой", "агросфере")
	gender = FEMALE
	icon_state = "yellow"
	requires_power = 0
	dynamic_lighting = TRUE

/area/space_structures/planetarium
	name = "Planetarium"
	cases = list("планетарий", "планетария", "планетарию", "планетарий", "планетарием", "планетарии")
	gender = MALE
	icon_state = "yellow"
	requires_power = 0
	dynamic_lighting = TRUE

/area/space_structures/robostatoin
	name = "Robostation"
	cases = list("робостанция", "робостанции", "робостанции", "робостанцию", "робостанцией", "робостанции")
	gender = FEMALE
	icon_state = "yellow"
	requires_power = 0
	dynamic_lighting = TRUE

/area/space_structures/robostation2
	name = "Robostation2"
	cases = list("робостанция №2", "робостанции №2", "робостанции №2", "робостанцию №2", "робостанцией №2", "робостанции №2")
	gender = FEMALE
	icon_state = "yellow"
	requires_power = 0
	dynamic_lighting = TRUE

/area/space_structures/ghostship
	name = "Ghost Ship"
	cases = list("корабль-призрак", "корабля-призрака", "кораблю-призраку", "корабль-призрак", "кораблём-призраком", "корабле-призраке")
	gender = MALE
	icon_state = "yellow"
	always_unpowered = 1
	dynamic_lighting = TRUE

/area/space_structures/delivery_shuttle
	name = "Delivery Shuttle"
	cases = list("шаттл доставки", "шаттла доставки", "шаттлу доставки", "шаттл доставки", "шаттлом доставки", "шаттле доставки")
	gender = MALE
	icon_state = "shuttle"
	dynamic_lighting = TRUE

/area/space_structures/cloning_lab
	name = "Cloning Facility"
	cases = list("лаборатория клонирования", "лаборатории клонирования", "лаборатории клонирования", "лабораторию клонирования", "лабораторией клонирования", "лаборатории клонирования")
	gender = FEMALE
	icon_state = "purple"
	dynamic_lighting = TRUE

/area/space_structures/listening_post
	name = "Listening Post"
	cases = list("аванпост прослушивания", "аванпоста прослушивания", "аванпосту прослушивания", "аванпост прослушивания", "аванпостом прослушивания", "аванпосте прослушивания")
	gender = MALE
	icon_state = "syndie-elite"
	dynamic_lighting = TRUE

/area/space_structures/syndicate_fighter
	name = "Shiv Fighter"
	cases = list("истребитель «Шив»", "истребителя «Шив»", "истребителю «Шив»", "истребитель «Шив»", "истребителем «Шив»", "истребителе «Шив»")
	gender = MALE
	icon_state = "syndie-elite"
	dynamic_lighting = TRUE
	requires_power = 0

/area/space_structures/iss
	name = "Ancient Space Station"
	cases = list("древняя космическая станция", "древней космической станции", "древней космической станции", "древнюю космическую станцию", "древней космической станцией", "древней космической станции")
	gender = FEMALE
	icon_state = "yellow"
	dynamic_lighting = TRUE
	requires_power = 0

/area/space_structures/nasa_satellite
	name = "NASA_satellite"
	cases = list("спутник НАСА", "спутника НАСА", "спутнику НАСА", "спутник НАСА", "спутником НАСА", "спутнике НАСА")
	gender = MALE
	icon_state = "yellow"
	requires_power = 0
	dynamic_lighting = TRUE
	looped_ambience = 'sound/music/space_oddity.ogg'

/area/space_structures/derelict_lab
	name = "Abandoned Lab"
	cases = list("заброшенная лаборатория", "заброшенной лаборатории", "заброшенной лаборатории", "заброшенную лабораторию", "заброшенной лабораторией", "заброшенной лаборатории")
	gender = FEMALE
	icon_state = "yellow"

/area/space_structures/tree_asteroid
	name = "Tree Asteroid"
	cases = list("лесной астероид", "лесного астероида", "лесному астероиду", "лесной астероид", "лесным астероидом", "лесном астероиде")
	gender = MALE
	icon_state = "yellow"
	dynamic_lighting = TRUE
	requires_power = 0

/area/space_structures/resource_shuttle
	name = "Abandoned Cargo Shuttle"
	cases = list("заброшенный грузовой шаттл", "заброшенного грузового шаттла", "заброшенному грузовому шаттлу", "заброшенный грузовой шаттл", "заброшенным грузовым шаттлом", "заброшенном грузовом шаттле")
	gender = MALE
	icon_state = "yellow"
	dynamic_lighting = TRUE
	requires_power = 0

/area/space_structures/nt_fighter_blaton
	name = "NT Fighter \"Blaton\""
	cases = list("истребитель НТ «Блатон»", "истребителя НТ «Блатон»", "истребителю НТ «Блатон»", "истребитель НТ «Блатон»", "истребителем НТ «Блатон»", "истребителе НТ «Блатон»")
	gender = MALE
	icon_state = "yellow"
	dynamic_lighting = TRUE
	requires_power = 1

/area/space_structures/nt_fighter_skeora
	name = "NT Fighter \"Skeora\""
	cases = list("истребитель НТ «Скеора»", "истребителя НТ «Скеора»", "истребителю НТ «Скеора»", "истребитель НТ «Скеора»", "истребителем НТ «Скеора»", "истребителе НТ «Скеора»")
	gender = MALE
	icon_state = "yellow"
	dynamic_lighting = TRUE
	requires_power = 1

/area/space_structures/nt_troopship
	name = "NT Troopship"
	cases = list("десантный корабль НТ", "десантного корабля НТ", "десантному кораблю НТ", "десантный корабль НТ", "десантным кораблём НТ", "десантном корабле НТ")
	gender = MALE
	icon_state = "yellow"
	dynamic_lighting = TRUE
	requires_power = 1

/area/space_structures/secrete_lab
	name = "Secrete Lab"
	cases = list("секретная лаборатория", "секретной лаборатории", "секретной лаборатории", "секретную лабораторию", "секретной лабораторией", "секретной лаборатории")
	gender = FEMALE
	icon_state = "yellow"
	dynamic_lighting = TRUE
	requires_power = 0

/area/space_structures/broken_breacher
	name = "Broken Breacher"
	cases = list("разбитый абордажный корабль", "разбитого абордажного корабля", "разбитому абордажному кораблю", "разбитый абордажный корабль", "разбитым абордажным кораблём", "разбитом абордажном корабле")
	gender = MALE
	icon_state = "broken_breacher"
	dynamic_lighting = TRUE
	requires_power = 0

/area/space_structures/export_outpost
	name = "TO-11312 Export Outpost"
	cases = list("экспортный аванпост TO-11312", "экспортного аванпоста TO-11312", "экспортному аванпосту TO-11312", "экспортный аванпост TO-11312", "экспортным аванпостом TO-11312", "экспортном аванпосте TO-11312")
	gender = MALE
	icon_state = "yellow"
	dynamic_lighting = TRUE
	requires_power = TRUE

/area/space_structures/research_ship
	name = "Research Ship"
	cases = list("исследовательский корабль", "исследовательского корабля", "исследовательскому кораблю", "исследовательский корабль", "исследовательским кораблём", "исследовательском корабле")
	gender = MALE
	icon_state = "yellow"
	dynamic_lighting = TRUE
	requires_power = TRUE

/area/space_structures/cult_ship
	name = "Spaceship"
	cases = list("космический корабль", "космического корабля", "космическому кораблю", "космический корабль", "космическим кораблём", "космическом корабле")
	gender = MALE
	icon_state = "yellow"
	dynamic_lighting = TRUE
	requires_power = TRUE

/area/space_structures/space_villa
	name = "SpaceVilla"
	cases = list("космическая вилла", "космической виллы", "космической вилле", "космическую виллу", "космической виллой", "космической вилле")
	gender = FEMALE
	icon_state = "yellow"
	dynamic_lighting = TRUE
	requires_power = TRUE

// Old Station
/area/space_structures/old_station
	name = "OldStation"
	cases = list("старая станция", "старой станции", "старой станции", "старую станцию", "старой станцией", "старой станции")
	gender = FEMALE
	icon_state = "yellow"
	dynamic_lighting = TRUE

/area/space_structures/old_station/central
	name = "Central Station"
	cases = list("центральный блок старой станции", "центрального блока старой станции", "центральному блоку старой станции", "центральный блок старой станции", "центральным блоком старой станции", "центральном блоке старой станции")
	gender = MALE
	icon_state = "hallC"
	sound_environment = SOUND_AREA_LARGE_METALLIC
	looped_ambience = 'sound/ambience/loop_maintenance.ogg'

/area/space_structures/old_station/central/kitchen
	name = "Kitchen"
	cases = list("кухня", "кухни", "кухне", "кухню", "кухней", "кухне")
	gender = FEMALE
	icon_state = "kitchen"

/area/space_structures/old_station/central/hydro
	name = "Hydroponic"
	cases = list("гидропоника", "гидропоники", "гидропонике", "гидропонику", "гидропоникой", "гидропонике")
	gender = FEMALE
	icon_state = "hydro"

/area/space_structures/old_station/central/bridge
	name = "Bridge"
	cases = list("мостик", "мостика", "мостику", "мостик", "мостиком", "мостике")
	gender = MALE
	icon_state = "bridge"

/area/space_structures/old_station/central/brig
	name = "Brig"
	cases = list("бриг", "брига", "бригу", "бриг", "бригом", "бриге")
	gender = MALE
	icon_state = "brig"

/area/space_structures/old_station/central/solars_c
	name = "Solars control room"
	cases = list("комната управления солнечными панелями", "комнаты управления солнечными панелями", "комнате управления солнечными панелями", "комнату управления солнечными панелями", "комнатой управления солнечными панелями", "комнате управления солнечными панелями")
	gender = FEMALE
	icon_state = "yellow"



/area/space_structures/old_station/left
	name = "Left Station"
	cases = list("левый блок старой станции", "левого блока старой станции", "левому блоку старой станции", "левый блок старой станции", "левым блоком старой станции", "левом блоке старой станции")
	gender = MALE
	power_equip = 0
	power_light = 0
	power_environ = 0
	is_force_ambience = TRUE
	ambience = list(
		'sound/ambience/space_1.ogg',
		'sound/ambience/space_2.ogg',
		'sound/ambience/space_3.ogg',
		'sound/ambience/space_4.ogg',
		'sound/ambience/space_5.ogg',
		'sound/ambience/space_6.ogg',
		'sound/ambience/space_7.ogg',
		'sound/ambience/space_8.ogg'
	)

/area/space_structures/old_station/left/med
	name = "Medbay"
	cases = list("медблок", "медблока", "медблоку", "медблок", "медблоком", "медблоке")
	gender = MALE
	icon_state = "medbay"
	ambience = list('sound/ambience/morgue_1.ogg', 'sound/ambience/morgue_2.ogg', 'sound/ambience/morgue_3.ogg')



/area/space_structures/old_station/right
	name = "Right Station"
	cases = list("правый блок старой станции", "правого блока старой станции", "правому блоку старой станции", "правый блок старой станции", "правым блоком старой станции", "правом блоке старой станции")
	gender = MALE
	icon_state = "scilab"
	sound_environment = SOUND_AREA_LARGE_METALLIC
	looped_ambience = 'sound/ambience/loop_maintenance.ogg'

/area/space_structures/old_station/right/rnd
	name = "Research and Development"
	cases = list("отдел исследований и разработки", "отдела исследований и разработки", "отделу исследований и разработки", "отдел исследований и разработки", "отделом исследований и разработки", "отделе исследований и разработки")
	gender = MALE
	icon_state = "research"

/area/space_structures/old_station/satellite
	name = "Satellite"
	cases = list("спутник", "спутника", "спутнику", "спутник", "спутником", "спутнике")
	gender = MALE
	icon_state = "storage"
	looped_ambience = 'sound/ambience/loop_aisatelite.ogg'
	power_equip = 0
	power_light = 0
	power_environ = 0

/area/space_structures/old_station/warehouse
	name = "Warehouse"
	cases = list("склад", "склада", "складу", "склад", "складом", "складе")
	gender = MALE
	icon_state = "purple"

/area/space_structures/old_station/armory
	name = "Armory"
	cases = list("оружейная", "оружейной", "оружейной", "оружейную", "оружейной", "оружейной")
	gender = FEMALE
	icon_state = "purple"

/area/space_structures/carp_space
	name = "dangerous space"
	cases = list("опасный космос", "опасного космоса", "опасному космосу", "опасный космос", "опасным космосом", "опасном космосе")
	gender = MALE
	icon_state = "space_carps"
	var/static/list/mob_spawn_list = list(
		/mob/living/simple_animal/hostile/carp = 5,
		/mob/living/simple_animal/hostile/carp/megacarp = 1
	)

/area/space_structures/carp_space/atom_init()
	. = ..()
	InitSpawnArea()

// Creates the spawn area component for this area.
/area/space_structures/carp_space/proc/InitSpawnArea()
	// 8 is 1 more than client's view. So mobs spawn right after the view's border
	// 16 is the entire screen diameter + 1. So mobs don't spawn on one side of the screen
	AddComponent(/datum/component/spawn_area,
		"space",
		CALLBACK(src, PROC_REF(spawnmob)),
		CALLBACK(src, PROC_REF(despawn)),
		CALLBACK(src, PROC_REF(checkspawn)),
		8,
		16,
		1 MINUTE,
		1 MINUTE,
	)

/area/space_structures/carp_space/proc/spawnmob(turf/T)
	var/to_spawn = pickweight(mob_spawn_list)
	var/atom/A = new to_spawn(T)
	if(A)
		return list(A)
	return null


/area/space_structures/carp_space/proc/despawn(atom/movable/instance)
	var/mob/M = instance
	if(M.stat == DEAD)
		return
	qdel(M)

/area/space_structures/carp_space/proc/checkspawn(turf/T)
	if(!isspaceturf(T))
		return FALSE
	return T.is_mob_placeable(null)

/area/space_structures/flagship
	name = "Destroyed Flagship"
	cases = list("уничтоженный флагман", "уничтоженного флагмана", "уничтоженному флагману", "уничтоженный флагман", "уничтоженным флагманом", "уничтоженном флагмане")
	gender = MALE
	icon_state = "syndie-elite"
	dynamic_lighting = TRUE
	ambience = list('sound/ambience/ambiruin4.ogg', 'sound/ambience/syndicate_station.ogg')
