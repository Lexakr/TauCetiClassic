//Alphabetical order of civilian jobs.

/obj/item/clothing/under/rank/bartender
	desc = "Выглядит так, будто ей не помешало бы чуть больше изящества."
	name = "bartender's uniform"
	cases = list("униформа бармена", "униформы бармена", "униформе бармена", "униформу бармена", "униформой бармена", "униформе бармена")
	gender = FEMALE
	icon_state = "ba_suit"
	item_state = "ba_suit"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/bartender/alt
	icon_state = "alt_ba_suit"
	item_state = "alt_ba_suit"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/captain //Alright, technically not a 'civilian' but its better then giving a .dm file for a single define.
	desc = "Синий комбинезон с золотыми нашивками, обозначающими звание «Капитан»."
	name = "captain's jumpsuit"
	cases = list("комбинезон капитана", "комбинезона капитана", "комбинезону капитана", "комбинезон капитана", "комбинезоном капитана", "комбинезоне капитана")
	gender = MALE
	icon_state = "captain"
	item_state = "captain"
	flags = ONESIZEFITSALL|HEAR_TALK


/obj/item/clothing/under/rank/cargo
	name = "quartermaster's jumpsuit"
	cases = list("комбинезон квартирмейстера", "комбинезона квартирмейстера", "комбинезону квартирмейстера", "комбинезон квартирмейстера", "комбинезоном квартирмейстера", "комбинезоне квартирмейстера")
	gender = MALE
	desc = "Комбинезон квартирмейстера. Специально разработан для предотвращения травм спины от перекладывания бумажек."
	icon_state = "qm"
	item_state = "qm"
	item_state_world = "qm_w"

	flags = ONESIZEFITSALL|HEAR_TALK


/obj/item/clothing/under/rank/cargotech
	name = "cargo technician's jumpsuit"
	cases = list("комбинезон грузчика", "комбинезона грузчика", "комбинезону грузчика", "комбинезон грузчика", "комбинезоном грузчика", "комбинезоне грузчика")
	gender = MALE
	desc = "Шо-о-орты! Они удобные и легко носятся!"
	icon_state = "cargotech"
	item_state = "cargo"
	item_state_world = "cargotech_w"

	flags = ONESIZEFITSALL|HEAR_TALK
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS

/obj/item/clothing/under/rank/recycler
	name = "recycler's jumpsuit"
	cases = list("комбинезон мусорщика", "комбинезона мусорщика", "комбинезону мусорщика", "комбинезон мусорщика", "комбинезоном мусорщика", "комбинезоне мусорщика")
	gender = MALE
	desc = "Вонючий."
	icon_state = "recycler"
	item_state = "recycler"
	item_state_world = "recycler_w"

	flags = ONESIZEFITSALL|HEAR_TALK
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS

/obj/item/clothing/under/rank/chaplain
	desc = "Тёмная ряса, которую часто носят служители религии."
	name = "chaplain's dark robe"
	cases = list("тёмная ряса священника", "тёмной рясы священника", "тёмной рясе священника", "тёмную рясу священника", "тёмной рясой священника", "тёмной рясе священника")
	gender = FEMALE
	icon_state = "chaplain_dark"
	item_state = "chaplain_dark"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/chaplain/light
	desc = "Светлая ряса, которую часто носят служители религии."
	name = "chaplain's light robe"
	cases = list("светлая ряса священника", "светлой рясы священника", "светлой рясе священника", "светлую рясу священника", "светлой рясой священника", "светлой рясе священника")
	gender = FEMALE
	icon_state = "chaplain_light"
	item_state = "chaplain_light"


//Chef
/obj/item/clothing/under/rank/chef
	desc = "Фартук, который выдаётся только самым <b>хардкорным</b> шеф-поварам в космосе."
	name = "chef's uniform"
	cases = list("униформа шеф-повара", "униформы шеф-повара", "униформе шеф-повара", "униформу шеф-повара", "униформой шеф-повара", "униформе шеф-повара")
	gender = FEMALE
	icon_state = "chef_uniform"
	item_state = "chef_uniform"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/chef/sushi
	name = "sushi master robe"
	cases = list("роба суши-мастера", "робы суши-мастера", "робе суши-мастера", "робу суши-мастера", "робой суши-мастера", "робе суши-мастера")
	gender = FEMALE
	desc = "Тот, кто носит это, явно знает толк в рыбе, рисе и прекрасно понимает заморскую речь."
	icon_state = "sushirobe"
	item_state = "sushirobe"


/obj/item/clothing/under/rank/clown
	name = "clown suit"
	cases = list("костюм клоуна", "костюма клоуна", "костюму клоуна", "костюм клоуна", "костюмом клоуна", "костюме клоуна")
	gender = MALE
	desc = "<i>«ХОНК!»</i>"
	icon_state = "clown"
	item_state = "clown"
	flags = ONESIZEFITSALL|HEAR_TALK


/obj/item/clothing/under/rank/head_of_personnel
	desc = "Комбинезон того, кто занимает должность «Глава Персонала»."
	name = "head of personnel's jumpsuit"
	cases = list("комбинезон главы персонала", "комбинезона главы персонала", "комбинезону главы персонала", "комбинезон главы персонала", "комбинезоном главы персонала", "комбинезоне главы персонала")
	gender = MALE
	icon_state = "hop"
	item_state = "hop"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/head_of_personnel_whimsy
	desc = "Синий пиджак и красный галстук с подходящими красными манжетами! Шикарно. В нём вы чувствуете себя важнее, чем позволяет ваша должность."
	name = "head of personnel's suit"
	cases = list("костюм главы персонала", "костюма главы персонала", "костюму главы персонала", "костюм главы персонала", "костюмом главы персонала", "костюме главы персонала")
	gender = MALE
	icon_state = "hopwhimsy"
	item_state = "hopwhimsy"
	flags = ONESIZEFITSALL|HEAR_TALK


/obj/item/clothing/under/rank/hydroponics
	desc = "Комбинезон, предназначенный для защиты от незначительных опасностей, связанных с растениями."
	name = "botanist's jumpsuit"
	cases = list("комбинезон ботаника", "комбинезона ботаника", "комбинезону ботаника", "комбинезон ботаника", "комбинезоном ботаника", "комбинезоне ботаника")
	gender = MALE
	icon_state = "hydroponics"
	item_state = "hydroponics"
	permeability_coefficient = 0.50
	flags = ONESIZEFITSALL|HEAR_TALK


/obj/item/clothing/under/rank/internalaffairs
	desc = "Строгая деловая одежда агента внутренних дел. Воротничок <i>безупречно</i> накрахмален."
	name = "internal affairs uniform"
	cases = list("униформа агента внутренних дел", "униформы агента внутренних дел", "униформе агента внутренних дел", "униформу агента внутренних дел", "униформой агента внутренних дел", "униформе агента внутренних дел")
	gender = FEMALE
	icon_state = "internalaffairs"
	item_state = "internalaffairs"
	flags = ONESIZEFITSALL|HEAR_TALK


/obj/item/clothing/under/rank/janitor
	desc = "Официальная униформа станционного уборщика. Обеспечивает незначительную защиту от биологических угроз."
	name = "janitor's jumpsuit"
	cases = list("комбинезон уборщика", "комбинезона уборщика", "комбинезону уборщика", "комбинезон уборщика", "комбинезоном уборщика", "комбинезоне уборщика")
	gender = MALE
	icon_state = "janitor"
	item_state = "janitor"
	item_state_world = "janitor_w"
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 10, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK
	can_get_wet = FALSE


/obj/item/clothing/under/lawyer
	desc = "Элегантный костюм."
	name = "lawyer suit"
	cases = list("костюм юриста", "костюма юриста", "костюму юриста", "костюм юриста", "костюмом юриста", "костюме юриста")
	gender = MALE


/obj/item/clothing/under/lawyer/black
	icon_state = "lawyer_black"
	item_state = "lawyer_black"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/lawyer/female
	icon_state = "black_suit_neck"
	item_state = "black_suit_neck"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/lawyer/red
	icon_state = "lawyer_red"
	item_state = "lawyer_red"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/lawyer/bluesuit
	name = "blue suit"
	cases = list("синий костюм", "синего костюма", "синему костюму", "синий костюм", "синим костюмом", "синем костюме")
	gender = MALE
	desc = "Стильный костюм с галстуком."
	icon_state = "bluesuit"
	item_state = "bluesuit"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/lawyer/purpsuit
	name = "purple suit"
	cases = list("фиолетовый костюм", "фиолетового костюма", "фиолетовому костюму", "фиолетовый костюм", "фиолетовым костюмом", "фиолетовом костюме")
	gender = MALE
	icon_state = "lawyer_purp"
	item_state = "lawyer_purp"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/lawyer/oldman
	name = "old man's suit"
	cases = list("старомодный костюм", "старомодного костюма", "старомодному костюму", "старомодный костюм", "старомодным костюмом", "старомодном костюме")
	gender = MALE
	desc = "Классический костюм для пожилого джентльмена со встроенной поддержкой спины."
	icon_state = "oldman"
	item_state = "oldman"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/librarian
	name = "sensible suit"
	cases = list("деловой костюм", "делового костюма", "деловому костюму", "деловой костюм", "деловым костюмом", "деловом костюме")
	gender = MALE
	desc = "Он очень... деловой."
	icon_state = "red_suit"
	item_state = "red_suit"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/mime
	name = "mime's outfit"
	cases = list("наряд мима", "наряда мима", "наряду мима", "наряд мима", "нарядом мима", "наряде мима")
	gender = MALE
	desc = "Не слишком яркий."
	icon_state = "mimesuit"
	item_state = "mimesuit"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/miner
	desc = "Стильный комбинезон с прочной рабочей робой поверх. Очень грязный."
	name = "shaft miner's jumpsuit"
	cases = list("комбинезон шахтёра", "комбинезона шахтёра", "комбинезону шахтёра", "комбинезон шахтёра", "комбинезоном шахтёра", "комбинезоне шахтёра")
	gender = MALE
	icon_state = "miner"
	item_state = "miner"
	item_state_world = "miner_w"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/barber
	desc = "Яркая розовая рубашка в паре с белоснежными брюками. Пока ещё без пятен крови и рвоты."
	name = "barber's uniform"
	cases = list("униформа парикмахера", "униформы парикмахера", "униформе парикмахера", "униформу парикмахера", "униформой парикмахера", "униформе парикмахера")
	gender = FEMALE
	icon_state = "barber"
	item_state = "barber"
	flags = ONESIZEFITSALL|HEAR_TALK
