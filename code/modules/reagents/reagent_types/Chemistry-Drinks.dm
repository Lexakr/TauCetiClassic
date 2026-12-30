/datum/reagent/consumable/drink
	name = "Drink"
	id = "drink"
	cases = list("напиток", "напитка", "напитку", "напиток", "напитком", "напитке")
	gender = MALE
	description = "Хм, какой-то напиток."
	reagent_state = LIQUID
	color = "#e78108" // rgb: 231, 129, 8
	custom_metabolism = DRINK_METABOLISM
	nutriment_factor = 0
	var/adj_dizzy = 0
	var/adj_drowsy = 0
	var/adj_sleepy = 0
	var/adj_temp = 0

/datum/reagent/consumable/drink/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(adj_dizzy)
		M.dizziness = max(0,M.dizziness + adj_dizzy)
	if(adj_drowsy)
		M.drowsyness = max(0,M.drowsyness + adj_drowsy)
	if(adj_sleepy)
		M.AdjustSleeping(adj_sleepy)
	if(adj_temp)
		M.adjust_bodytemperature(adj_temp * TEMPERATURE_DAMAGE_COEFFICIENT, BODYTEMP_COLD_DAMAGE_LIMIT, BODYTEMP_HEAT_DAMAGE_LIMIT)

/datum/reagent/consumable/drink/orangejuice
	name = "Orange juice"
	id = "orangejuice"
	cases = list("апельсиновый сок", "апельсинового сока", "апельсиновому соку", "апельсиновый сок", "апельсиновым соком", "апельсиновом соке")
	gender = MALE
	description = "И вкусный, И богатый витамином С — чего ещё желать?"
	color = "#e78108" // rgb: 231, 129, 8
	taste_message = "апельсина"

/datum/reagent/consumable/drink/orangejuice/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(M.getOxyLoss() && prob(30))
		M.adjustOxyLoss(-1)

/datum/reagent/consumable/drink/tomatojuice
	name = "Tomato Juice"
	id = "tomatojuice"
	cases = list("томатный сок", "томатного сока", "томатному соку", "томатный сок", "томатным соком", "томатном соке")
	gender = MALE
	description = "Сок из томатов. Ну и перевод больших сочных помидоров, правда?"
	color = "#731008" // rgb: 115, 16, 8
	taste_message = "томата"

/datum/reagent/consumable/drink/tomatojuice/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(M.getFireLoss() && prob(20))
		M.heal_bodypart_damage(0, 1)

/datum/reagent/consumable/drink/limejuice
	name = "Lime Juice"
	id = "limejuice"
	cases = list("лаймовый сок", "лаймового сока", "лаймовому соку", "лаймовый сок", "лаймовым соком", "лаймовом соке")
	gender = MALE
	description = "Кисло-сладкий сок лаймов."
	color = "#365e30" // rgb: 54, 94, 48
	taste_message = "лайма"

/datum/reagent/consumable/drink/limejuice/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(M.getToxLoss() && prob(20))
		M.adjustToxLoss(-1 * REM)

/datum/reagent/consumable/drink/carrotjuice
	name = "Carrot juice"
	id = "carrotjuice"
	cases = list("морковный сок", "морковного сока", "морковному соку", "морковный сок", "морковным соком", "морковном соке")
	gender = MALE
	description = "Точно как морковь, только без хруста."
	color = "#973800" // rgb: 151, 56, 0
	taste_message = "моркови"

/datum/reagent/consumable/drink/carrotjuice/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjustBlurriness(-1)
	M.eye_blind = max(M.eye_blind - 1, 0)
	if(!data["ticks"])
		data["ticks"] = 1
	switch(data["ticks"])
		if(21 to INFINITY)
			if(prob(data["ticks"] - 10))
				M.cure_nearsighted(EYE_DAMAGE_TRAIT)
	data["ticks"]++

/datum/reagent/consumable/drink/berryjuice
	name = "Berry Juice"
	id = "berryjuice"
	cases = list("ягодный сок", "ягодного сока", "ягодному соку", "ягодный сок", "ягодным соком", "ягодном соке")
	gender = MALE
	description = "Вкусная смесь нескольких разных видов ягод."
	color = "#990066" // rgb: 153, 0, 102
	taste_message = "ягод"

/datum/reagent/consumable/drink/grapejuice
	name = "Grape Juice"
	id = "grapejuice"
	cases = list("виноградный сок", "виноградного сока", "виноградному соку", "виноградный сок", "виноградным соком", "виноградном соке")
	gender = MALE
	description = "Он виногр-р-радный!"
	color = "#863333" // rgb: 134, 51, 51
	taste_message = "винограда"

/datum/reagent/consumable/drink/grapesoda
	name = "Grape Soda"
	id = "grapesoda"
	cases = list("виноградная газировка", "виноградной газировки", "виноградной газировке", "виноградную газировку", "виноградной газировкой", "виноградной газировке")
	gender = FEMALE
	description = "Виноград, превращённый в отличный напиток."
	color = "#421c52" // rgb: 98, 57, 53
	taste_message = "винограда"
	adj_drowsy 	= 	-3

/datum/reagent/consumable/drink/poisonberryjuice
	name = "Poison Berry Juice"
	id = "poisonberryjuice"
	cases = list("сок ядовитых ягод", "сока ядовитых ягод", "соку ядовитых ягод", "сок ядовитых ягод", "соком ядовитых ягод", "соке ядовитых ягод")
	gender = MALE
	description = "Вкусный сок из смеси различных крайне смертоносных и токсичных ягод."
	color = "#863353" // rgb: 134, 51, 83
	taste_message = "горечи"

/datum/reagent/consumable/drink/poisonberryjuice/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjustToxLoss(1)

/datum/reagent/consumable/drink/poisonberryjuice/on_skrell_digest(mob/living/M)
	M.nutrition += 5 * REM
	return !flags[IS_ORGANIC]

/datum/reagent/consumable/drink/watermelonjuice
	name = "Watermelon Juice"
	id = "watermelonjuice"
	cases = list("арбузный сок", "арбузного сока", "арбузному соку", "арбузный сок", "арбузным соком", "арбузном соке")
	gender = MALE
	description = "Вкусный сок, выжатый из арбуза."
	color = "#863333" // rgb: 134, 51, 51
	taste_message = "арбуза"

/datum/reagent/consumable/drink/lemonjuice
	name = "Lemon Juice"
	id = "lemonjuice"
	cases = list("лимонный сок", "лимонного сока", "лимонному соку", "лимонный сок", "лимонным соком", "лимонном соке")
	gender = MALE
	description = "Этот сок ОЧЕНЬ кислый."
	color = "#863333" // rgb: 175, 175, 0
	taste_message = "кислятины"

/datum/reagent/consumable/drink/banana
	name = "Banana Juice"
	id = "banana"
	cases = list("банановый сок", "бананового сока", "банановому соку", "банановый сок", "банановым соком", "банановом соке")
	gender = MALE
	description = "Чистая эссенция банана."
	color = "#863333" // rgb: 175, 175, 0
	taste_message = "банана"

/datum/reagent/consumable/drink/nothing
	name = "Nothing"
	id = "nothing"
	cases = list("ничто", "ничего", "ничему", "ничто", "ничем", "ничём")
	gender = NEUTER
	description = "Абсолютно ничего."
	taste_message = "ничего... но как?"

/datum/reagent/consumable/drink/nothing/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(HAS_TRAIT(M, TRAIT_MIMING))
		M.heal_bodypart_damage(1, 1)

/datum/reagent/consumable/drink/potato_juice
	name = "Potato Juice"
	id = "potato"
	cases = list("картофельный сок", "картофельного сока", "картофельному соку", "картофельный сок", "картофельным соком", "картофельном соке")
	gender = MALE
	description = "Сок из картофеля. Фу."
	nutriment_factor = 0.5
	color = "#302000" // rgb: 48, 32, 0
	taste_message = "рвоты — вы в этом почти уверены"

/datum/reagent/consumable/drink/gourd_juice
	name = "Gourd Juice"
	id = "gourd"
	cases = list("тыквячий сок", "тыквячьего сока", "тыквячьему соку", "тыквячий сок", "тыквячьим соком", "тыквячьем соке")
	gender = MALE
	description = "Тыквячий сок. Выглядит хорошо, на вкус — не очень."
	color = "#95ba43" // rgb: 149, 186, 067
	taste_message = "болота"

	toxin_absorption = 2.0

/datum/reagent/consumable/drink/gourd_juice/New()
	. = ..()
	name = "[get_gourd_name()] juice"

/datum/reagent/consumable/drink/gourd_juice/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(!ishuman(M))
		return
	var/mob/living/carbon/human/H = M

	H.adjust_bodytemperature(-2 * TEMPERATURE_DAMAGE_COEFFICIENT, BODYTEMP_COLD_DAMAGE_LIMIT, BODYTEMP_HEAT_DAMAGE_LIMIT)

	if(prob(10))
		to_chat(H, "<span class='warning'>Any more and you'll probably puke.</span>")

	if(H.reagents.total_volume >= 3)
		H.invoke_vomit_async()

/datum/reagent/consumable/drink/gourd_juice/on_unathi_digest(mob/living/M)
	M.adjust_bodytemperature(-2 * TEMPERATURE_DAMAGE_COEFFICIENT, BODYTEMP_COLD_DAMAGE_LIMIT, BODYTEMP_HEAT_DAMAGE_LIMIT)
	return FALSE

/datum/reagent/consumable/drink/gourd_juice/reaction_turf(turf/simulated/T, volume)
	. = ..()
	new /obj/effect/decal/cleanable/gourd(T)

/datum/reagent/consumable/drink/milk
	name = "Milk"
	id = "milk"
	cases = list("молоко", "молока", "молоку", "молоко", "молоком", "молоке")
	gender = NEUTER
	description = "Непрозрачная белая жидкость, вырабатываемая молочными железами млекопитающих."
	color = "#dfdfdf" // rgb: 223, 223, 223
	taste_message = "молока"
	diet_flags = DIET_DAIRY

/datum/reagent/consumable/drink/milk/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(M.IsSleeping())
		M.AdjustDrunkenness(-1)

	if(M.getBruteLoss() && prob(20))
		M.heal_bodypart_damage(1, 0)
	if(holder.has_reagent("capsaicin"))
		holder.remove_reagent("capsaicin", 10 * REAGENTS_METABOLISM)

/datum/reagent/consumable/drink/milk/soymilk
	name = "Soy Milk"
	id = "soymilk"
	cases = list("соевое молоко", "соевого молока", "соевому молоку", "соевое молоко", "соевым молоком", "соевом молоке")
	gender = NEUTER
	description = "Непрозрачная белая жидкость, изготовленная из соевых бобов."
	color = "#dfdfc7" // rgb: 223, 223, 199
	taste_message = "ненастоящего молока"
	diet_flags = DIET_ALL

/datum/reagent/consumable/drink/milk/cream
	name = "Cream"
	id = "cream"
	cases = list("сливки", "сливок", "сливкам", "сливки", "сливками", "сливках")
	gender = PLURAL
	description = "Жирная, но всё ещё жидкая часть молока. Почему бы не смешать это со скотчем, а?"
	color = "#dfd7af" // rgb: 223, 215, 175
	taste_message = "сливок"
	diet_flags = DIET_DAIRY

/datum/reagent/consumable/drink/grenadine
	name = "Grenadine Syrup"
	id = "grenadine"
	cases = list("сироп гренадин", "сиропа гренадин", "сиропу гренадин", "сироп гренадин", "сиропом гренадин", "сиропе гренадин")
	gender = MALE
	description = "Сделан по современным технологиям с добротным заменителем граната. Кто вообще использует настоящие фрукты?"
	color = "#ff004f" // rgb: 255, 0, 79
	taste_message = "гренадина"

/datum/reagent/consumable/drink/hot_coco
	name = "Hot Chocolate"
	id = "hot_coco"
	cases = list("горячий шоколад", "горячего шоколада", "горячему шоколаду", "горячий шоколад", "горячим шоколадом", "горячем шоколаде")
	gender = MALE
	description = "Сделан с любовью! И из какао-бобов."
	nutriment_factor = 0.25
	color = "#403010" // rgb: 64, 48, 16
	adj_temp = 5
	taste_message = "шоколада"

/datum/reagent/consumable/drink/coffee
	name = "Coffee"
	id = "coffee"
	cases = list("кофе", "кофе", "кофе", "кофе", "кофе", "кофе")
	gender = MALE
	description = "Кофе — заваренный напиток из обжаренных семян кофейного дерева, обычно называемых кофейными зёрнами."
	color = "#482000" // rgb: 72, 32, 0
	adj_dizzy = -5
	adj_drowsy = -3
	adj_sleepy = -40
	adj_temp = 25
	taste_message = "кофе"

/datum/reagent/consumable/drink/coffee/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.AdjustDrunkenness(-1)
	if(M.IsSleeping())
		M.AdjustDrunkenness(-2)

	if(holder.get_reagent_amount("coffee") > 30)
		M.make_jittery(5)

	if(adj_temp > 0 && holder.has_reagent("frostoil"))
		holder.remove_reagent("frostoil", 10 * REAGENTS_METABOLISM)

	if(!iscarbon(M))
		return
	var/mob/living/carbon/C = M
	C.AdjustClumsyStatus(-2)

/datum/reagent/consumable/drink/coffee/icecoffee
	name = "Iced Coffee"
	id = "icecoffee"
	cases = list("холодный кофе", "холодного кофе", "холодному кофе", "холодный кофе", "холодным кофе", "холодном кофе")
	gender = MALE
	description = "Кофе со льдом — освежающий и прохладный."
	color = "#102838" // rgb: 16, 40, 56
	adj_temp = -5
	taste_message = "кофе"

/datum/reagent/consumable/drink/coffee/soy_latte
	name = "Soy Latte"
	id = "soy_latte"
	cases = list("соевый латте", "соевого латте", "соевому латте", "соевый латте", "соевым латте", "соевом латте")
	gender = MALE
	description = "Приятный и вкусный напиток для чтения хипповских книг."
	color = "#664300" // rgb: 102, 67, 0
	adj_sleepy = 0
	adj_temp = 5

/datum/reagent/consumable/drink/coffee/soy_latte/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.SetSleeping(0)
	if(M.getBruteLoss() && prob(20))
		M.heal_bodypart_damage(1, 0)

/datum/reagent/consumable/drink/coffee/cafe_latte
	name = "Cafe Latte"
	id = "cafe_latte"
	cases = list("латте", "латте", "латте", "латте", "латте", "латте")
	gender = MALE
	description = "Приятный, крепкий и вкусный напиток, отлично подходящий для чтения."
	color = "#664300" // rgb: 102, 67, 0
	adj_sleepy = 0
	adj_temp = 5
	diet_flags = DIET_DAIRY

/datum/reagent/consumable/drink/coffee/cafe_latte/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.SetSleeping(0)
	if(M.getBruteLoss() && prob(20))
		M.heal_bodypart_damage(1, 0)

/datum/reagent/consumable/drink/tea
	name = "Tea"
	id = "tea"
	cases = list("чай", "чая", "чаю", "чай", "чаем", "чае")
	gender = MALE
	description = "Вкусный чёрный чай с антиоксидантами — он полезен для вас!"
	color = "#101000" // rgb: 16, 16, 0
	adj_dizzy = -2
	adj_drowsy = -1
	adj_sleepy = -60
	adj_temp = 20
	taste_message = "чая"

/datum/reagent/consumable/drink/tea/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(M.getToxLoss() && prob(20))
		M.adjustToxLoss(-1)

/datum/reagent/consumable/drink/tea/icetea
	name = "Iced Tea"
	id = "icetea"
	cases = list("холодный чай", "холодного чая", "холодному чаю", "холодный чай", "холодным чаем", "холодном чае")
	gender = MALE
	description = "Не имеет никакого отношения к известному рэперу и актёру."
	color = "#104038" // rgb: 16, 64, 56
	adj_temp = -5

/datum/reagent/consumable/drink/kogelmogel
	name = "Kogelmogel"
	id = "kogelmogel"
	cases = list("гоголь-моголь", "гоголь-моголя", "гоголь-моголю", "гоголь-моголь", "гоголь-моголем", "гоголь-моголе")
	gender = MALE
	description = "Новогодняя сладость."
	adj_temp = 3
	color = "#ffe58a"
	taste_message = "сладкого яйца"

/datum/reagent/consumable/drink/cold
	name = "Cold drink"
	cases = list("холодный напиток", "холодного напитка", "холодному напитку", "холодный напиток", "холодным напитком", "холодном напитке")
	gender = MALE
	adj_temp = -5
	taste_message = "прохлады"

/datum/reagent/consumable/drink/cold/tonic
	name = "Tonic Water"
	id = "tonic"
	cases = list("тоник", "тоника", "тонику", "тоник", "тоником", "тонике")
	gender = MALE
	description = "На вкус странновато, но хотя бы хинин защищает от космической малярии."
	color = "#664300" // rgb: 102, 67, 0
	adj_dizzy = -5
	adj_drowsy = -3
	adj_sleepy = -40

/datum/reagent/consumable/drink/cold/sodawater
	name = "Soda Water"
	id = "sodawater"
	cases = list("содовая", "содовой", "содовой", "содовую", "содовой", "содовой")
	gender = FEMALE
	description = "Банка клубной содовой. Почему бы не сделать виски с содовой?"
	color = "#619494" // rgb: 97, 148, 148
	adj_dizzy = -5
	adj_drowsy = -3

/datum/reagent/consumable/drink/cold/ice
	name = "Ice"
	id = "ice"
	cases = list("лёд", "льда", "льду", "лёд", "льдом", "льде")
	gender = MALE
	description = "Замёрзшая вода; ваш стоматолог не одобрил бы, если бы вы её грызли."
	reagent_state = SOLID
	color = "#619494" // rgb: 97, 148, 148

/datum/reagent/consumable/drink/cold/space_cola
	name = "Space Cola"
	id = "cola"
	cases = list("космическая кола", "космической колы", "космической коле", "космическую колу", "космической колой", "космической коле")
	gender = FEMALE
	description = "Освежающий напиток."
	reagent_state = LIQUID
	color = "#100800" // rgb: 16, 8, 0
	adj_drowsy 	= 	-3
	taste_message = "колы"

/datum/reagent/consumable/drink/cold/nuka_cola
	name = "Nuka Cola"
	id = "nuka_cola"
	cases = list("ядер-кола", "ядер-колы", "ядер-коле", "ядер-колу", "ядер-колой", "ядер-коле")
	gender = FEMALE
	description = "Кола, кола никогда не меняется."
	color = "#100800" // rgb: 16, 8, 0
	adj_sleepy = -40
	taste_message = "колы"

/datum/reagent/consumable/drink/cold/nuka_cola/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.make_jittery(20)
	M.adjustDrugginess(3)
	M.dizziness += 5
	M.drowsyness = 0

/datum/reagent/consumable/drink/cold/spacemountainwind
	name = "Mountain Wind"
	id = "spacemountainwind"
	cases = list("горный ветер", "горного ветра", "горному ветру", "горный ветер", "горным ветром", "горном ветре")
	gender = MALE
	description = "Продувает вас насквозь, словно космический ветер."
	color = "#102000" // rgb: 16, 32, 0
	adj_drowsy = -7
	adj_sleepy = -20
	taste_message = "лаймовой газировки"

/datum/reagent/consumable/drink/cold/dr_gibb
	name = "Dr. Gibb"
	id = "dr_gibb"
	cases = list("доктор Гибб", "доктора Гибба", "доктору Гиббу", "доктор Гибб", "доктором Гиббом", "докторе Гиббе")
	gender = MALE
	description = "Восхитительная смесь 42 различных вкусов."
	color = "#102000" // rgb: 16, 32, 0
	adj_drowsy = -6
	taste_message = "вишнёвой газировки"

/datum/reagent/consumable/drink/cold/space_up
	name = "Space-Up"
	id = "space_up"
	cases = list("спейс-ап", "спейс-апа", "спейс-апу", "спейс-ап", "спейс-апом", "спейс-апе")
	gender = MALE
	description = "На вкус как разгерметизация во рту."
	color = "#202800" // rgb: 32, 40, 0
	adj_temp = -8
	taste_message = "лимонной газировки"

/datum/reagent/consumable/drink/cold/lemon_lime
	name = "Lemon Lime"
	description = "Терпкий напиток, содержащий 0.5% натуральных цитрусовых!"
	id = "lemon_lime"
	cases = list("лимон-лайм", "лимон-лайма", "лимон-лайму", "лимон-лайм", "лимон-лаймом", "лимон-лайме")
	gender = MALE
	color = "#878f00" // rgb: 135, 40, 0
	adj_temp = -8
	taste_message = "цитрусовой газировки"

/datum/reagent/consumable/drink/cold/lemonade
	name = "Lemonade"
	description = "Ох, какая ностальгия..."
	id = "lemonade"
	cases = list("лимонад", "лимонада", "лимонаду", "лимонад", "лимонадом", "лимонаде")
	gender = MALE
	color = "#ffff00" // rgb: 255, 255, 0
	taste_message = "лимонада"

/datum/reagent/consumable/drink/cold/kiraspecial
	name = "Kira Special"
	description = "Да здравствует парень, которого все принимали за девушку. Бака!"
	id = "kiraspecial"
	cases = list("особый коктейль Киры", "особого коктейля Киры", "особому коктейлю Киры", "особый коктейль Киры", "особым коктейлем Киры", "особом коктейле Киры")
	gender = MALE
	color = "#cccc99" // rgb: 204, 204, 153
	taste_message = "цитрусовой газировки"

/datum/reagent/consumable/drink/cold/brownstar
	name = "Brown Star"
	description = "Это не то, о чём вы подумали..."
	id = "brownstar"
	cases = list("коричневая звезда", "коричневой звезды", "коричневой звезде", "коричневую звезду", "коричневой звездой", "коричневой звезде")
	gender = FEMALE
	color = "#9f3400" // rgb: 159, 052, 000
	adj_temp = - 2
	taste_message = "апельсиновой газировки"

/datum/reagent/consumable/drink/cold/milkshake
	name = "Milkshake"
	description = "Великолепная леденящая мозг смесь."
	id = "milkshake"
	cases = list("молочный коктейль", "молочного коктейля", "молочному коктейлю", "молочный коктейль", "молочным коктейлем", "молочном коктейле")
	gender = MALE
	color = "#aee5e4" // rgb" 174, 229, 228
	adj_temp = -9
	taste_message = "молочного коктейля"
	diet_flags = DIET_DAIRY

/datum/reagent/consumable/drink/cold/milkshake/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(!data["ticks"])
		data["ticks"] = 1
	switch(data["ticks"])
		if(1 to 15)
			M.adjust_bodytemperature(-5 * TEMPERATURE_DAMAGE_COEFFICIENT)
			if(holder.has_reagent("capsaicin"))
				holder.remove_reagent("capsaicin", 5)
			if(isslime(M))
				M.adjust_bodytemperature(-rand(5,20))
		if(15 to 25)
			M.adjust_bodytemperature(-10 * TEMPERATURE_DAMAGE_COEFFICIENT)
			if(isslime(M))
				M.adjust_bodytemperature(-rand(10,20))
		if(25 to INFINITY)
			M.adjust_bodytemperature(-15 * TEMPERATURE_DAMAGE_COEFFICIENT)
			if(prob(1))
				M.emote("shiver")
			if(isslime(M))
				M.adjust_bodytemperature(-rand(15,20))
	data["ticks"]++

/datum/reagent/consumable/drink/cold/milkshake/chocolate
	name = "Chocolate Milkshake"
	description = "Великолепная леденящая мозг смесь. Теперь с какао!"
	id = "milkshake_chocolate"
	cases = list("шоколадный молочный коктейль", "шоколадного молочного коктейля", "шоколадному молочному коктейлю", "шоколадный молочный коктейль", "шоколадным молочным коктейлем", "шоколадном молочном коктейле")
	gender = MALE
	color = "#aee5e4" // rgb" 174, 229, 228
	adj_temp = -9
	taste_message = "шоколадного молока"

/datum/reagent/consumable/drink/cold/milkshake/strawberry
	name = "Strawberry Milkshake"
	description = "Великолепная леденящая мозг смесь. Такая сладкая!"
	id = "milkshake_strawberry"
	cases = list("клубничный молочный коктейль", "клубничного молочного коктейля", "клубничному молочному коктейлю", "клубничный молочный коктейль", "клубничным молочным коктейлем", "клубничном молочном коктейле")
	gender = MALE
	color = "#aee5e4" // rgb" 174, 229, 228
	adj_temp = -9
	taste_message = "клубничного молока"

/datum/reagent/consumable/drink/cold/rewriter
	name = "Rewriter"
	description = "Секрет святилища библиотекаря..."
	id = "rewriter"
	cases = list("рерайтер", "рерайтера", "рерайтеру", "рерайтер", "рерайтером", "рерайтере")
	gender = MALE
	color = "#485000" // rgb:72, 080, 0
	taste_message = "кофейной... газировки?"

/datum/reagent/consumable/drink/cold/rewriter/on_general_digest(mob/living/M )
	. = ..()
	if(!.)
		return

	M.make_jittery(5)

/datum/reagent/consumable/drink/cold/kvass
	name = "Kvass"
	id = "kvass"
	cases = list("квас", "кваса", "квасу", "квас", "квасом", "квасе")
	gender = MALE
	description = "Прохладный освежающий напиток со вкусом социализма."
	reagent_state = LIQUID
	color = "#381600" // rgb: 56, 22, 0
	adj_temp = -7
	taste_message = "коммунизма"

/datum/reagent/consumable/doctor_delight
	name = "The Doctor's Delight"
	id = "doctorsdelight"
	cases = list("восторг доктора", "восторга доктора", "восторгу доктора", "восторг доктора", "восторгом доктора", "восторге доктора")
	gender = MALE
	description = "Один глоток в день — и медбот не нужен. Наверное, оно и к лучшему."
	reagent_state = LIQUID
	color = "#ff8cff" // rgb: 255, 140, 255
	custom_metabolism = FOOD_METABOLISM
	nutriment_factor = 0.25
	taste_message = "здорового питания"

/datum/reagent/consumable/doctor_delight/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(M.getOxyLoss() && prob(50))
		M.adjustOxyLoss(-2)
	if(M.getBruteLoss() && prob(60))
		M.heal_bodypart_damage(2, 0)
	if(M.getFireLoss() && prob(50))
		M.heal_bodypart_damage(0, 2)
	if(M.getToxLoss() && prob(50))
		M.adjustToxLoss(-2)
	if(M.dizziness !=0)
		M.dizziness = max(0, M.dizziness - 15)
	if(M.confused !=0)
		M.AdjustConfused(-5)

/datum/reagent/consumable/honey
	name = "Honey"
	id = "Honey"
	cases = list("мёд", "мёда", "мёду", "мёд", "мёдом", "мёде")
	gender = MALE
	description = "Золотисто-жёлтый сироп, переполненный сахарной сладостью."
	reagent_state = LIQUID
	color = "#feae00"
	nutriment_factor = 2.5
	taste_message = "мёда"

/datum/reagent/consumable/honey/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(ishuman(M))
		var/mob/living/carbon/human/H = M
		if(!holder)
			return
		if(H.getBruteLoss() && prob(60))
			M.heal_bodypart_damage(2, 0)
		if(H.getFireLoss() && prob(50))
			M.heal_bodypart_damage(0, 2)
		if(H.getToxLoss() && prob(50))
			H.adjustToxLoss(-2)

//////////////////////////////////////////////The ten friggen million reagents that get you drunk//////////////////////////////////////////////

/datum/reagent/consumable/atomicbomb
	name = "Atomic Bomb"
	id = "atomicbomb"
	cases = list("атомная бомба", "атомной бомбы", "атомной бомбе", "атомную бомбу", "атомной бомбой", "атомной бомбе")
	gender = FEMALE
	description = "Распространение ядерного оружия ещё никогда не было таким вкусным."
	reagent_state = LIQUID
	color = "#666300" // rgb: 102, 99, 0
	taste_message = "фруктового алкоголя"

/datum/reagent/consumable/atomicbomb/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjustDrugginess(5)
	if(!HAS_TRAIT(M, TRAIT_ALCOHOL_TOLERANCE))
		M.AdjustConfused(2)
		M.make_dizzy(10)
	M.AdjustStuttering(4)
	if(!data["ticks"])
		data["ticks"] = 1
	data["ticks"]++
	switch(data["ticks"])
		if(51 to 200)
			M.SetSleeping(20 SECONDS)
		if(201 to INFINITY)
			M.SetSleeping(20 SECONDS)
			M.adjustToxLoss(2)

/datum/reagent/consumable/atomicbomb/on_diona_digest(mob/living/M)
	return FALSE

/datum/reagent/consumable/gargle_blaster
	name = "Pan-Galactic Gargle Blaster"
	id = "gargleblaster"
	cases = list("пангалактический грызлодёр", "пангалактического грызлодёра", "пангалактическому грызлодёру", "пангалактический грызлодёр", "пангалактическим грызлодёром", "пангалактическом грызлодёре")
	gender = MALE
	description = "Ого, эта штука выглядит взрывоопасной!"
	reagent_state = LIQUID
	color = "#664300" // rgb: 102, 67, 0
	taste_message = "числа сорок два"

/datum/reagent/consumable/gargle_blaster/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(!data["ticks"])
		data["ticks"] = 1
	data["ticks"]++
	M.dizziness += 6
	if(data["ticks"] >= 15 && data["ticks"] < 45)
		M.AdjustStuttering(4)
	else if(data["ticks"] >= 45 && prob(50) && data["ticks"] < 55)
		M.AdjustConfused(3)
	else if(data["ticks"] >=55)
		M.adjustDrugginess(5)
	else if(data["ticks"] >=200)
		M.adjustToxLoss(2)

/datum/reagent/consumable/gargle_blaster/on_diona_digest(mob/living/M)
	return FALSE

/datum/reagent/consumable/neurotoxin
	name = "Neurotoxin"
	id = "neurotoxin"
	cases = list("нейротоксин", "нейротоксина", "нейротоксину", "нейротоксин", "нейротоксином", "нейротоксине")
	gender = MALE
	description = "Сильный нейротоксин, вводящий субъекта в состояние, подобное смерти."
	reagent_state = LIQUID
	color = "#2e2e61" // rgb: 46, 46, 97
	taste_message = "повреждения моооозга"

/datum/reagent/consumable/neurotoxin/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(data["ticks"])
		data["ticks"]++
	else
		data["ticks"] = 1

	M.make_dizzy(6)
	switch(data["ticks"])
		if(1 to 5)
			M.make_jittery(20)
			M.Stuttering(4)
		if(5 to 45)
			M.Stun(3)
			M.Weaken(3)
		if(45 to 200)
			M.Stun(3)
			M.Weaken(3)
			M.adjustDrugginess(5)
		if(200 to INFINITY)
			M.Stun(3)
			M.Weaken(3)
			M.adjustToxLoss(2)

/datum/reagent/consumable/neurotoxin/on_diona_digest(mob/living/M)
	return FALSE

/datum/reagent/consumable/hippies_delight
	name = "Hippies' Delight"
	id = "hippiesdelight"
	cases = list("восторг хиппи", "восторга хиппи", "восторгу хиппи", "восторг хиппи", "восторгом хиппи", "восторге хиппи")
	gender = MALE
	description = "Вы просто не врубаетесь, чува-а-ак."
	reagent_state = LIQUID
	color = "#664300" // rgb: 102, 67, 0
	custom_metabolism = FOOD_METABOLISM * 0.5
	taste_message = "ми-и-ира"

/datum/reagent/consumable/hippies_delight/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjustDrugginess(5)
	if(!data["ticks"])
		data["ticks"] = 1
	data["ticks"]++
	switch(data["ticks"])
		if(1 to 5)
			M.Stuttering(1)
			M.make_dizzy(10)
			if(prob(10))
				M.emote(pick("twitch","giggle"))
		if(5 to 10)
			M.Stuttering(1)
			M.make_jittery(20)
			M.make_dizzy(20)
			M.adjustDrugginess(4)
			if(prob(20))
				M.emote(pick("twitch","giggle"))
		if(10 to 200)
			M.Stuttering(1)
			M.make_jittery(40)
			M.make_dizzy(40)
			M.adjustDrugginess(6)
			if(prob(30))
				M.emote(pick("twitch","giggle"))
		if(200 to INFINITY)
			M.Stuttering(1)
			M.make_jittery(60)
			M.make_dizzy(60)
			M.adjustDrugginess(7)
			if(prob(40))
				M.emote(pick("twitch","giggle"))
			if(prob(30))
				M.adjustToxLoss(2)

/datum/reagent/consumable/hippies_delight/on_diona_digest(mob/living/M)
	return FALSE

/datum/reagent/consumable/lean
	name = "Lean"
	id = "lean"
	cases = list("лин", "лина", "лину", "лин", "лином", "лине")
	gender = MALE
	description = "Рекреационный наркотический напиток на основе опиоидов, приготовленный из сиропа от кашля, газировки и сахара."
	reagent_state = LIQUID
	color = "#de55ed" // rgb: 222, 85, 237
	custom_metabolism = FOOD_METABOLISM * 0.5
	taste_message = "сладкой дурманящей газировки"
	overdose = 20

/datum/reagent/consumable/lean/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjustDrugginess(5)
	M.Stuttering(1)
	if(volume >= overdose)
		if(M.losebreath <= 3)
			M.losebreath = max(0, M.losebreath + 3)
			M.adjustOxyLoss(1)

/datum/reagent/consumable/lean/on_diona_digest(mob/living/M)
	return FALSE

/*boozepwr chart
1-2 = non-toxic alcohol
3 = medium-toxic
4 = the hard stuff
5 = potent mixes
<6 = deadly toxic
*/

/datum/reagent/consumable/ethanol
	name = "Ethanol" //Parent class for all alcoholic reagents.
	id = "ethanol"
	cases = list("этанол", "этанола", "этанолу", "этанол", "этанолом", "этаноле")
	gender = MALE
	description = "Широко известный спирт с множеством применений."
	reagent_state = LIQUID
	nutriment_factor = 0 //So alcohol can fill you up! If they want to.
	color = "#404030" // rgb: 64, 64, 48
	custom_metabolism = DRINK_METABOLISM * 0.4

	var/boozepwr = 5 //higher numbers mean the booze will have an effect faster.

	var/dizzy_adj = 0
	var/adj_drowsy = 0
	var/adj_sleepy = 0
	var/slurr_adj = 0
	var/confused_adj = 0

	taste_message = "жидкого огня"
	flags = list(IS_ORGANIC)

/datum/reagent/consumable/ethanol/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.drowsyness = max(0, M.drowsyness + adj_drowsy)
	M.AdjustSleeping(adj_sleepy)

	var/drunkpwr = boozepwr

	if(HAS_TRAIT(M, TRAIT_ALCOHOL_TOLERANCE)) //we're an accomplished drinker
		drunkpwr *= 0.7

	if(HAS_TRAIT(M, TRAIT_LIGHT_DRINKER))
		drunkpwr *= 2

	M.AdjustDrunkenness(drunkpwr)

	M.dizziness += dizzy_adj
	M.slurring += slurr_adj
	M.AdjustConfused(confused_adj)

	return TRUE

/datum/reagent/consumable/ethanol/on_diona_digest(mob/living/M)
	return FALSE

/datum/reagent/consumable/ethanol/on_skrell_digest(mob/living/M)
	return !flags[IS_ORGANIC]

/datum/reagent/consumable/ethanol/reaction_obj(obj/O, volume)
	if(istype(O,/obj/item/weapon/paper))
		var/obj/item/weapon/paper/paperaffected = O
		paperaffected.clearpaper()
		to_chat(usr, "The solution dissolves the ink on the paper.")
	if(istype(O,/obj/item/weapon/book))
		if(istype(O,/obj/item/weapon/storage/bible/tome))
			to_chat(usr, "The solution does nothing. Whatever this is, it isn't normal ink.")
			return
		if(volume >= 5)
			var/obj/item/weapon/book/affectedbook = O
			affectedbook.dat = null
			to_chat(usr, "The solution dissolves the ink on the book.")
		else
			to_chat(usr, "It wasn't enough...")
	return
/datum/reagent/consumable/ethanol/reaction_mob(mob/living/M, method=TOUCH, volume)//Splashing people with ethanol isn't quite as good as fuel.
	if(!isliving(M))
		return
	if(method == TOUCH)
		M.adjust_fire_stacks(volume / 15)
		return


/datum/reagent/consumable/ethanol/beer
	name = "Beer"
	id = "beer"
	cases = list("пиво", "пива", "пиву", "пиво", "пивом", "пиве")
	gender = NEUTER
	description = "Алкогольный напиток из солодового зерна, хмеля, дрожжей и воды."
	color = "#fbbf0d" // rgb: 251, 191, 13
	boozepwr = 1
	nutriment_factor = 0.25
	taste_message = "пива"

/datum/reagent/consumable/ethanol/beer/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.jitteriness = max(M.jitteriness - 3,0)
	if(HAS_TRAIT(M, TRAIT_DWARF))
		M.heal_bodypart_damage(1, 1)

/datum/reagent/consumable/ethanol/gourd_beer
	name = "Gourd Beer"
	id = "gourdbeer"
	cases = list("тыквячье пиво", "тыквячьего пива", "тыквячьему пиву", "тыквячье пиво", "тыквячьим пивом", "тыквячьем пиве")
	gender = NEUTER
	description = "Тыквячье пиво. Красивое, но не очень вкусное."
	color = "#6aa72d" // rgb: 106, 167, 45
	boozepwr = 1.5
	nutriment_factor = 0.25
	taste_message = "болотного пива"

	toxin_absorption = 4.0

/datum/reagent/consumable/ethanol/gourd_beer/New()
	. = ..()
	name = "[get_gourd_name()] beer"

/datum/reagent/consumable/ethanol/gourd_beer/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(!ishuman(M))
		return
	var/mob/living/carbon/human/H = M

	H.adjust_bodytemperature(-4 * TEMPERATURE_DAMAGE_COEFFICIENT, BODYTEMP_COLD_DAMAGE_LIMIT, BODYTEMP_HEAT_DAMAGE_LIMIT)

	if(prob(10))
		to_chat(H, "<span class='warning'>Any more and you'll probably puke.</span>")

	H.heal_bodypart_damage(1, 1)

	if(H.reagents.total_volume >= 3)
		H.invoke_vomit_async()

/datum/reagent/consumable/ethanol/gourd_beer/on_unathi_digest(mob/living/M)
	M.adjust_bodytemperature(-2 * TEMPERATURE_DAMAGE_COEFFICIENT, BODYTEMP_COLD_DAMAGE_LIMIT, BODYTEMP_HEAT_DAMAGE_LIMIT)
	M.heal_bodypart_damage(1, 1)
	return FALSE

/datum/reagent/consumable/ethanol/gourd_beer/reaction_turf(turf/simulated/T, volume)
	. = ..()
	new /obj/effect/decal/cleanable/gourd(T)

/datum/reagent/consumable/ethanol/kahlua
	name = "Kahlua"
	id = "kahlua"
	cases = list("калуа", "калуа", "калуа", "калуа", "калуа", "калуа")
	gender = MALE
	description = "Широко известный мексиканский кофейный ликёр. Производится с 1936 года!"
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 1.5
	dizzy_adj = -5
	adj_drowsy = -3
	adj_sleepy = -40

/datum/reagent/consumable/ethanol/kahlua/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.make_jittery(5)

/datum/reagent/consumable/ethanol/whiskey
	name = "Whiskey"
	id = "whiskey"
	cases = list("виски", "виски", "виски", "виски", "виски", "виски")
	gender = MALE
	description = "Превосходный выдержанный односолодовый виски. Чёрт возьми."
	color = "#ee7732" // rgb: 238, 119, 50
	boozepwr = 2
	dizzy_adj = 4

/datum/reagent/consumable/ethanol/specialwhiskey
	name = "Special Blend Whiskey"
	id = "specialwhiskey"
	cases = list("особый купажированный виски", "особого купажированного виски", "особому купажированному виски", "особый купажированный виски", "особым купажированным виски", "особом купажированном виски")
	gender = MALE
	description = "Только вы подумали, что обычный станционный виски хорош... как появляется эта шелковистая янтарная прелесть и всё портит."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 2
	dizzy_adj = 4
	taste_message = "высокого класса"

/datum/reagent/consumable/ethanol/thirteenloko
	name = "Thirteen Loko"
	id = "thirteenloko"
	cases = list("тринадцать локо", "тринадцать локо", "тринадцать локо", "тринадцать локо", "тринадцать локо", "тринадцать локо")
	gender = MALE
	description = "Мощная смесь кофеина и алкоголя."
	color = "#102000" // rgb: 16, 32, 0
	boozepwr = 2
	nutriment_factor = 0.25
	taste_message = "вечеринки"

/datum/reagent/consumable/ethanol/thirteenloko/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.drowsyness = max(0, M.drowsyness - 7)
	M.adjust_bodytemperature(-5 * TEMPERATURE_DAMAGE_COEFFICIENT, min_temp = BODYTEMP_NORMAL)
	if(!HAS_TRAIT(M, TRAIT_ALCOHOL_TOLERANCE))
		M.make_jittery(5)

/datum/reagent/consumable/ethanol/vodka
	name = "Vodka"
	id = "vodka"
	cases = list("водка", "водки", "водке", "водку", "водкой", "водке")
	gender = FEMALE
	description = "Напиток — и топливо — номер один для русских по всему миру."
	color = "#619494" // rgb: 97, 148, 148
	boozepwr = 2

/datum/reagent/consumable/ethanol/vodka/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.radiation = max(M.radiation - 1,0)

/datum/reagent/consumable/ethanol/bilk
	name = "Bilk"
	id = "bilk"
	cases = list("пиволоко", "пиволока", "пиволоку", "пиволоко", "пиволоком", "пиволоке")
	gender = NEUTER
	description = "Похоже, это пиво, смешанное с молоком. Отвратительно."
	color = "#895c4c" // rgb: 137, 92, 76
	boozepwr = 1
	nutriment_factor = 0.5
	taste_message = "пиволока"

/datum/reagent/consumable/ethanol/threemileisland
	name = "Three Mile Island Iced Tea"
	id = "threemileisland"
	cases = list("холодный чай «Три-Майл-Айленд»", "холодного чая «Три-Майл-Айленд»", "холодному чаю «Три-Майл-Айленд»", "холодный чай «Три-Майл-Айленд»", "холодным чаем «Три-Майл-Айленд»", "холодном чае «Три-Майл-Айленд»")
	gender = MALE
	description = "Создан для женщины, достаточно крепок для мужчины."
	color = "#666340" // rgb: 102, 99, 64
	boozepwr = 5
	taste_message = "фруктового алкоголя"

/datum/reagent/consumable/ethanol/threemileisland/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjustDrugginess(5)

/datum/reagent/consumable/ethanol/gin
	name = "Gin"
	id = "gin"
	cases = list("джин", "джина", "джину", "джин", "джином", "джине")
	gender = MALE
	description = "Это джин. В космосе. Осмелюсь заметить, добрый сэр."
	color = "#cdd1da" // rgb: 205, 209, 218
	boozepwr = 1
	dizzy_adj = 3
	taste_message = "джина"

/datum/reagent/consumable/ethanol/rum
	name = "Rum"
	id = "rum"
	cases = list("ром", "рома", "рому", "ром", "ромом", "роме")
	gender = MALE
	description = "Йо-хо-хо и всё такое."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 1.5
	taste_message = "рома"

/datum/reagent/consumable/ethanol/champagne
	name = "Champagne"
	id = "champagne"
	cases = list("шампанское", "шампанского", "шампанскому", "шампанское", "шампанским", "шампанском")
	gender = NEUTER
	description = "Восхитительный напиток."
	color = "#fcfcee" // rgb: 252, 252, 238
	boozepwr = 1
	taste_message = "шампанского"

/datum/reagent/consumable/ethanol/tequilla
	name = "Tequila"
	id = "tequilla"
	cases = list("текила", "текилы", "текиле", "текилу", "текилой", "текиле")
	gender = FEMALE
	description = "Крепкий мексиканский напиток с мягким вкусом. Жажда мучает, амиго?"
	color = "#ffff91" // rgb: 255, 255, 145
	boozepwr = 2
	taste_message = "текилы"

/datum/reagent/consumable/ethanol/vermouth
	name = "Vermouth"
	id = "vermouth"
	cases = list("вермут", "вермута", "вермуту", "вермут", "вермутом", "вермуте")
	gender = MALE
	description = "Вам внезапно захотелось мартини..."
	color = "#91ff91" // rgb: 145, 255, 145
	boozepwr = 1.5
	taste_message = "вермута"

/datum/reagent/consumable/ethanol/wine
	name = "Wine"
	id = "wine"
	cases = list("вино", "вина", "вину", "вино", "вином", "вине")
	gender = NEUTER
	description = "Премиальный алкогольный напиток из сброженного виноградного сока."
	color = "#7e4043" // rgb: 126, 64, 67
	boozepwr = 1.5
	dizzy_adj = 2
	taste_message = "вина"

	needed_aspects = list(ASPECT_FOOD = 1, ASPECT_RESCUE = 1)

/datum/reagent/consumable/ethanol/cognac
	name = "Cognac"
	id = "cognac"
	cases = list("коньяк", "коньяка", "коньяку", "коньяк", "коньяком", "коньяке")
	gender = MALE
	description = "Сладкий и крепкий алкогольный напиток, полученный путём многократной перегонки и многолетней выдержки. Чертовски благородно."
	color = "#ab3c05" // rgb: 171, 60, 5
	boozepwr = 1.5
	dizzy_adj = 4
	taste_message = "коньяка"

/datum/reagent/consumable/ethanol/hooch
	name = "Hooch"
	id = "hooch"
	cases = list("самогон", "самогона", "самогону", "самогон", "самогоном", "самогоне")
	gender = MALE
	description = "То ли чья-то неудача в смешивании коктейлей, то ли попытка кустарного производства алкоголя. В любом случае — вы точно хотите это пить?"
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 2
	dizzy_adj = 6
	slurr_adj = 5
	taste_message = "рвоты"

/datum/reagent/consumable/ethanol/ale
	name = "Ale"
	id = "ale"
	cases = list("эль", "эля", "элю", "эль", "элем", "эле")
	gender = MALE
	description = "Тёмный алкогольный напиток из ячменного солода и дрожжей."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 1
	taste_message = "эля"

/datum/reagent/consumable/ethanol/ale/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(HAS_TRAIT(M, TRAIT_DWARF))
		M.heal_bodypart_damage(1, 1)

/datum/reagent/consumable/ethanol/absinthe
	name = "Absinthe"
	id = "absinthe"
	cases = list("абсент", "абсента", "абсенту", "абсент", "абсентом", "абсенте")
	gender = MALE
	description = "Осторожнее, как бы за вами не пришла Зелёная Фея!"
	color = "#33ee00" // rgb: 51, 238, 0
	boozepwr = 4
	dizzy_adj = 5
	taste_message = "абсента"


/datum/reagent/consumable/ethanol/pwine
	name = "Poison Wine"
	id = "pwine"
	cases = list("отравленное вино", "отравленного вина", "отравленному вину", "отравленное вино", "отравленным вином", "отравленном вине")
	gender = NEUTER
	description = "Это вообще вино? Токсично! Вызывает галлюцинации! Наверняка потребляется вашим начальством вёдрами!"
	color = "#000000" // rgb: 0, 0, 0 SHOCKER
	boozepwr = 1
	dizzy_adj = 1
	taste_message = "горького вина"

	needed_aspects = list(ASPECT_FOOD = 1, ASPECT_OBSCURE = 1)

/datum/reagent/consumable/ethanol/pwine/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjustDrugginess(5)
	if(!data["ticks"])
		data["ticks"] = 1
	data["ticks"]++
	switch(data["ticks"])
		if(1 to 25)
			M.Stuttering(1)
			M.make_dizzy(1)
			M.hallucination = max(M.hallucination, 3)
			if(prob(1))
				M.emote(pick("twitch","giggle"))
		if(25 to 75)
			M.Stuttering(1)
			M.hallucination = max(M.hallucination, 10)
			M.make_jittery(2)
			M.make_dizzy(2)
			M.adjustDrugginess(4)
			if(prob(5))
				M.emote(pick("twitch","giggle"))
		if(75 to 150)
			M.Stuttering(1)
			M.hallucination = max(M.hallucination, 60)
			M.make_jittery(4)
			M.make_dizzy(4)
			M.adjustDrugginess(6)
			if(prob(10))
				M.emote(pick("twitch","giggle"))
			if(prob(30))
				M.adjustToxLoss(2)
		if(150 to 300)
			M.Stuttering(1)
			M.hallucination = max(M.hallucination, 60)
			M.make_jittery(4)
			M.make_dizzy(4)
			M.adjustDrugginess(6)
			if(prob(10))
				M.emote(pick("twitch","giggle"))
			if(prob(30))
				M.adjustToxLoss(2)
			if(prob(5) && ishuman(M))
				var/mob/living/carbon/human/H = M
				var/obj/item/organ/internal/heart/IO = H.organs_by_name[O_HEART]
				if(istype(IO))
					IO.take_damage(5, 0)
		if(300 to INFINITY)
			if(ishuman(M))
				var/mob/living/carbon/human/H = M
				var/obj/item/organ/internal/heart/IO = H.organs_by_name[O_HEART]
				if(istype(IO))
					IO.take_damage(100, 0)

/datum/reagent/consumable/ethanol/deadrum
	name = "Deadrum"
	id = "rum"
	cases = list("мёртвый ром", "мёртвого рома", "мёртвому рому", "мёртвый ром", "мёртвым ромом", "мёртвом роме")
	gender = MALE
	description = "Популярен среди моряков. Не слишком популярен среди всех остальных."
	color = "#f09f42" // rgb: 240, 159, 66
	boozepwr = 1
	taste_message = "рома"

/datum/reagent/consumable/ethanol/deadrum/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(!HAS_TRAIT(M, TRAIT_ALCOHOL_TOLERANCE))
		M.dizziness += 5

/datum/reagent/consumable/ethanol/sake
	name = "Sake"
	id = "sake"
	cases = list("сакэ", "сакэ", "сакэ", "сакэ", "сакэ", "сакэ")
	gender = NEUTER
	description = "Любимый напиток в аниме."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 2
	taste_message = "сакэ"


/////////////////////////////////////////////////////////////////cocktail entities//////////////////////////////////////////////


/datum/reagent/consumable/ethanol/goldschlager
	name = "Goldschlager"
	id = "goldschlager"
	cases = list("гольдшлегер", "гольдшлегера", "гольдшлегеру", "гольдшлегер", "гольдшлегером", "гольдшлегере")
	gender = MALE
	description = "Крепкий 50-градусный шнапс с корицей, созданный для подвыпивших студенток на весенних каникулах."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 3
	taste_message = "шнапса"

/datum/reagent/consumable/ethanol/patron
	name = "Patron"
	id = "patron"
	cases = list("патрон", "патрона", "патрону", "патрон", "патроном", "патроне")
	gender = MALE
	description = "Текила с серебром, любимый напиток клубных тусовщиц."
	color = "#585840" // rgb: 88, 88, 64
	boozepwr = 1.5
	taste_message = "лёгкой текилы"

/datum/reagent/consumable/ethanol/gintonic
	name = "Gin and Tonic"
	id = "gintonic"
	cases = list("джин-тоник", "джин-тоника", "джин-тонику", "джин-тоник", "джин-тоником", "джин-тонике")
	gender = MALE
	description = "Вечная классика, мягкий коктейль."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 1
	taste_message = "джин-тоника"

/datum/reagent/consumable/ethanol/cuba_libre
	name = "Cuba Libre"
	id = "cubalibre"
	cases = list("куба либре", "куба либре", "куба либре", "куба либре", "куба либре", "куба либре")
	gender = MALE
	description = "Ром, смешанный с колой. Да здравствует революция!"
	color = "#3e1b00" // rgb: 62, 27, 0
	boozepwr = 1.5
	taste_message = "фруктового алкоголя"

/datum/reagent/consumable/ethanol/whiskey_cola
	name = "Whiskey Cola"
	id = "whiskeycola"
	cases = list("виски-кола", "виски-колы", "виски-коле", "виски-колу", "виски-колой", "виски-коле")
	gender = FEMALE
	description = "Виски, смешанный с колой. На удивление освежает."
	color = "#3e1b00" // rgb: 62, 27, 0
	boozepwr = 2
	taste_message = "виски с колой"

/datum/reagent/consumable/ethanol/martini
	name = "Classic Martini"
	id = "martini"
	cases = list("классический мартини", "классического мартини", "классическому мартини", "классический мартини", "классическим мартини", "классическом мартини")
	gender = MALE
	description = "Вермут с джином. Не совсем так, как любил 007, но всё равно вкусно."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 2
	taste_message = "мартини"

/datum/reagent/consumable/ethanol/vodkamartini
	name = "Vodka Martini"
	id = "vodkamartini"
	cases = list("водочный мартини", "водочного мартини", "водочному мартини", "водочный мартини", "водочным мартини", "водочном мартини")
	gender = MALE
	description = "Водка с джином. Не совсем так, как любил 007, но всё равно вкусно."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 4
	taste_message = "горького мартини"

/datum/reagent/consumable/ethanol/white_russian
	name = "White Russian"
	id = "whiterussian"
	cases = list("белый русский", "белого русского", "белому русскому", "белый русский", "белым русским", "белом русском")
	gender = MALE
	description = "Ну, это, типа, чисто ваше мнение, чувак..."
	color = "#a68340" // rgb: 166, 131, 64
	boozepwr = 3
	taste_message = "сливочного алкоголя"

/datum/reagent/consumable/ethanol/screwdrivercocktail
	name = "Screwdriver"
	id = "screwdrivercocktail"
	cases = list("отвёртка", "отвёртки", "отвёртке", "отвёртку", "отвёрткой", "отвёртке")
	gender = FEMALE
	description = "Водка, смешанная с обычным апельсиновым соком. На удивление вкусно."
	color = "#a68310" // rgb: 166, 131, 16
	boozepwr = 3
	taste_message = "фруктового алкоголя"

/datum/reagent/consumable/ethanol/booger
	name = "Booger"
	id = "booger"
	cases = list("козявка", "козявки", "козявке", "козявку", "козявкой", "козявке")
	gender = FEMALE
	description = "Фу-у..."
	color = "#8cff8c" // rgb: 140, 255, 140
	boozepwr = 1.5
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/bloody_mary
	name = "Bloody Mary"
	id = "bloodymary"
	cases = list("кровавая Мэри", "кровавой Мэри", "кровавой Мэри", "кровавую Мэри", "кровавой Мэри", "кровавой Мэри")
	gender = FEMALE
	description = "Странная, но приятная смесь водки, томатного и лаймового соков. По крайней мере, вы НАДЕЕТЕСЬ, что красное — это томатный сок."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 3
	taste_message = "томатов с выпивкой"

/datum/reagent/consumable/ethanol/brave_bull
	name = "Brave Bull"
	id = "bravebull"
	cases = list("храбрый бык", "храброго быка", "храброму быку", "храбрый бык", "храбрым быком", "храбром быке")
	gender = MALE
	description = "Действует не хуже, чем рюмка для храбрости!"
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 3
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/tequilla_sunrise
	name = "Tequila Sunrise"
	id = "tequillasunrise"
	cases = list("текила санрайз", "текилы санрайз", "текиле санрайз", "текилу санрайз", "текилой санрайз", "текиле санрайз")
	gender = FEMALE
	description = "Текила с апельсиновым соком. Почти как «Отвёртка», только по-мексикански~"
	color = "#ffe48c" // rgb: 255, 228, 140
	boozepwr = 2
	taste_message = "фруктового алкоголя"

/datum/reagent/consumable/ethanol/toxins_special
	name = "Toxins Special"
	id = "toxins_special"
	cases = list("особый токсикологический", "особого токсикологического", "особому токсикологическому", "особый токсикологический", "особым токсикологическим", "особом токсикологическом")
	gender = MALE
	description = "Эта штука ГОРИТ! ВЫЗЫВАЙТЕ ЧЁРТОВ ШАТТЛ!"
	reagent_state = LIQUID
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 5
	taste_message = "ОГНЯ"

/datum/reagent/consumable/ethanol/toxins_special/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjust_bodytemperature(15 * TEMPERATURE_DAMAGE_COEFFICIENT, max_temp = BODYTEMP_NORMAL + 20)

/datum/reagent/consumable/ethanol/beepsky_smash
	name = "Beepsky Smash"
	id = "beepskysmash"
	cases = list("удар Бипски", "удара Бипски", "удару Бипски", "удар Бипски", "ударом Бипски", "ударе Бипски")
	gender = MALE
	description = "Откажитесь это пить — и готовьтесь встретиться с ЗАКОНОМ."
	reagent_state = LIQUID
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 6
	taste_message = "ЗАКОНА"

/datum/reagent/consumable/ethanol/beepsky_smash/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(!HAS_TRAIT(M, TRAIT_ALCOHOL_TOLERANCE))
		M.MakeConfused(3)

/datum/reagent/consumable/ethanol/irish_cream
	name = "Irish Cream"
	id = "irishcream"
	cases = list("ирландский крем", "ирландского крема", "ирландскому крему", "ирландский крем", "ирландским кремом", "ирландском креме")
	gender = MALE
	description = "Сливки, пропитанные виски — чего ещё ожидать от ирландцев."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 2
	taste_message = "сливочного алкоголя"

/datum/reagent/consumable/ethanol/manly_dorf
	name = "The Manly Dorf"
	id = "manlydorf"
	cases = list("мужицкий дворф", "мужицкого дворфа", "мужицкому дворфу", "мужицкий дворф", "мужицким дворфом", "мужицком дворфе")
	gender = MALE
	description = "Пиво и эль, соединённые в восхитительную смесь. Предназначено только для настоящих мужчин."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 2
	taste_message = "мужественности"

/datum/reagent/consumable/ethanol/manly_dorf/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(HAS_TRAIT(M, TRAIT_DWARF))
		M.heal_bodypart_damage(3, 3)

/datum/reagent/consumable/ethanol/longislandicedtea
	name = "Long Island Iced Tea"
	id = "longislandicedtea"
	cases = list("лонг-айленд айс-ти", "лонг-айленд айс-ти", "лонг-айленд айс-ти", "лонг-айленд айс-ти", "лонг-айленд айс-ти", "лонг-айленд айс-ти")
	gender = MALE
	description = "Весь домашний бар, соединённый в восхитительную смесь. Предназначено только для подвыпивших женщин средних лет."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 4
	taste_message = "фруктового алкоголя"

/datum/reagent/consumable/ethanol/moonshine
	name = "Moonshine"
	id = "moonshine"
	cases = list("первач", "первача", "первачу", "первач", "первачом", "перваче")
	gender = MALE
	description = "Вот вы и достигли самого дна... ваша печень собрала чемоданы и ушла прошлой ночью."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 4
	taste_message = "сухого закона"

/datum/reagent/consumable/ethanol/b52
	name = "B-52"
	id = "b52"
	cases = list("Б-52", "Б-52", "Б-52", "Б-52", "Б-52", "Б-52")
	gender = MALE
	description = "Кофе, ирландский крем и коньяк. Вас разнесёт в пух и прах."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 4
	taste_message = "сливочного алкоголя"

/datum/reagent/consumable/ethanol/irishcoffee
	name = "Irish Coffee"
	id = "irishcoffee"
	cases = list("ирландский кофе", "ирландского кофе", "ирландскому кофе", "ирландский кофе", "ирландским кофе", "ирландском кофе")
	gender = MALE
	description = "Кофе и алкоголь. Пить по утрам веселее, чем «Мимозу»."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 3
	taste_message = "кофе с выпивкой"

/datum/reagent/consumable/ethanol/margarita
	name = "Margarita"
	id = "margarita"
	cases = list("маргарита", "маргариты", "маргарите", "маргариту", "маргаритой", "маргарите")
	gender = FEMALE
	description = "Со льдом и солью по краю бокала. Арриба~!"
	color = "#8cff8c" // rgb: 140, 255, 140
	boozepwr = 3
	taste_message = "фруктового алкоголя"

/datum/reagent/consumable/ethanol/black_russian
	name = "Black Russian"
	id = "blackrussian"
	cases = list("чёрный русский", "чёрного русского", "чёрному русскому", "чёрный русский", "чёрным русским", "чёрном русском")
	gender = MALE
	description = "Для тех, у кого непереносимость лактозы. Всё так же изысканно, как «Белый русский»."
	color = "#360000" // rgb: 54, 0, 0
	boozepwr = 3
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/manhattan
	name = "Manhattan"
	id = "manhattan"
	cases = list("манхэттен", "манхэттена", "манхэттену", "манхэттен", "манхэттеном", "манхэттене")
	gender = MALE
	description = "Любимый напиток детектива под прикрытием. Он терпеть не мог джин..."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 3
	taste_message = "горького алкоголя"

/datum/reagent/consumable/ethanol/manhattan_proj
	name = "Manhattan Project"
	id = "manhattan_proj"
	cases = list("манхэттенский проект", "манхэттенского проекта", "манхэттенскому проекту", "манхэттенский проект", "манхэттенским проектом", "манхэттенском проекте")
	gender = MALE
	description = "Любимый напиток учёных для размышлений о способах взорвать станцию."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 5
	taste_message = "горького алкоголя"

/datum/reagent/consumable/ethanol/manhattan_proj/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjustDrugginess(3)

/datum/reagent/consumable/ethanol/whiskeysoda
	name = "Whiskey Soda"
	id = "whiskeysoda"
	cases = list("виски с содовой", "виски с содовой", "виски с содовой", "виски с содовой", "виски с содовой", "виски с содовой")
	gender = MALE
	description = "Для более утончённых грифонов."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 3
	taste_message = "посредственности"

/datum/reagent/consumable/ethanol/antifreeze
	name = "Anti-freeze"
	id = "antifreeze"
	cases = list("антифриз", "антифриза", "антифризу", "антифриз", "антифризом", "антифризе")
	gender = MALE
	description = "Абсолютная свежесть."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 4
	taste_message = "неудачных жизненных решений"

/datum/reagent/consumable/ethanol/antifreeze/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjust_bodytemperature(20 * TEMPERATURE_DAMAGE_COEFFICIENT, max_temp = BODYTEMP_NORMAL + 20)

/datum/reagent/consumable/ethanol/barefoot
	name = "Barefoot"
	id = "barefoot"
	cases = list("босиком", "босиком", "босиком", "босиком", "босиком", "босиком")
	gender = MALE
	description = "Босиком и в положении."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 1.5
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/snowwhite
	name = "Snow White"
	id = "snowwhite"
	cases = list("белоснежка", "белоснежки", "белоснежке", "белоснежку", "белоснежкой", "белоснежке")
	gender = FEMALE
	description = "Холодный освежающий коктейль."
	color = "#ffffff" // rgb: 255, 255, 255
	boozepwr = 1.5
	taste_message = "освежающего алкоголя"

/datum/reagent/consumable/ethanol/melonliquor
	name = "Melon Liquor"
	id = "melonliquor"
	cases = list("дынный ликёр", "дынного ликёра", "дынному ликёру", "дынный ликёр", "дынным ликёром", "дынном ликёре")
	gender = MALE
	description = "Довольно сладкий фруктовый 23-градусный ликёр."
	color = "#138808" // rgb: 19, 136, 8
	boozepwr = 1
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/bluecuracao
	name = "Blue Curacao"
	id = "bluecuracao"
	cases = list("блю кюрасао", "блю кюрасао", "блю кюрасао", "блю кюрасао", "блю кюрасао", "блю кюрасао")
	gender = MALE
	description = "Экзотический синий фруктовый напиток, перегнанный из апельсинов."
	color = "#0000cd" // rgb: 0, 0, 205
	boozepwr = 1.5
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/suidream
	name = "Sui Dream"
	id = "suidream"
	cases = list("мечта Суи", "мечты Суи", "мечте Суи", "мечту Суи", "мечтой Суи", "мечте Суи")
	gender = FEMALE
	description = "Состав: белая газировка, блю кюрасао, дынный ликёр."
	color = "#00a86b" // rgb: 0, 168, 107
	boozepwr = 0.5
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/demonsblood
	name = "Demons Blood"
	id = "demonsblood"
	cases = list("кровь демона", "крови демона", "крови демона", "кровь демона", "кровью демона", "крови демона")
	gender = FEMALE
	description = "А-А-А-А!!!!"
	color = "#820000" // rgb: 130, 0, 0
	boozepwr = 3
	taste_message = "<span class='warning'>зла</span>"

/datum/reagent/consumable/ethanol/vodkatonic
	name = "Vodka and Tonic"
	id = "vodkatonic"
	cases = list("водка с тоником", "водки с тоником", "водке с тоником", "водку с тоником", "водкой с тоником", "водке с тоником")
	gender = FEMALE
	description = "На случай, когда джин-тоник недостаточно русский."
	color = "#0064c8" // rgb: 0, 100, 200
	boozepwr = 3
	dizzy_adj = 4
	slurr_adj = 3
	taste_message = "шипучего алкоголя"

/datum/reagent/consumable/ethanol/ginfizz
	name = "Gin Fizz"
	id = "ginfizz"
	cases = list("джин-физз", "джин-физза", "джин-физзу", "джин-физз", "джин-физзом", "джин-физзе")
	gender = MALE
	description = "Освежающе лимонный, восхитительно сухой."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 1.5
	dizzy_adj = 4
	slurr_adj = 3
	taste_message = "шипучего алкоголя"

/datum/reagent/consumable/ethanol/bahama_mama
	name = "Bahama mama"
	id = "bahama_mama"
	cases = list("багама мама", "багама мамы", "багама маме", "багама маму", "багама мамой", "багама маме")
	gender = FEMALE
	description = "Тропический коктейль."
	color = "#ff7f3b" // rgb: 255, 127, 59
	boozepwr = 2
	taste_message = "фруктового алкоголя"

/datum/reagent/consumable/ethanol/singulo
	name = "Singulo"
	id = "singulo"
	cases = list("сингуло", "сингуло", "сингуло", "сингуло", "сингуло", "сингуло")
	gender = MALE
	description = "Блюспейс-напиток!"
	color = "#2e6671" // rgb: 46, 102, 113
	boozepwr = 5
	dizzy_adj = 15
	slurr_adj = 15
	taste_message = "бесконечности"

/datum/reagent/consumable/ethanol/sbiten
	name = "Sbiten"
	id = "sbiten"
	cases = list("сбитень", "сбитня", "сбитню", "сбитень", "сбитнем", "сбитне")
	gender = MALE
	description = "Пряная водка! Может оказаться жарковатой для малышей!"
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 3
	taste_message = "пряного алкоголя"

/datum/reagent/consumable/ethanol/sbiten/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjust_bodytemperature(50 * TEMPERATURE_DAMAGE_COEFFICIENT, max_temp = BODYTEMP_HEAT_DAMAGE_LIMIT)

/datum/reagent/consumable/ethanol/devilskiss
	name = "Devils Kiss"
	id = "devilskiss"
	cases = list("поцелуй дьявола", "поцелуя дьявола", "поцелую дьявола", "поцелуй дьявола", "поцелуем дьявола", "поцелуе дьявола")
	gender = MALE
	description = "Жутковато!"
	color = "#a68310" // rgb: 166, 131, 16
	boozepwr = 3
	taste_message = "крови"

/datum/reagent/consumable/ethanol/red_mead
	name = "Red Mead"
	id = "red_mead"
	cases = list("красная медовуха", "красной медовухи", "красной медовухе", "красную медовуху", "красной медовухой", "красной медовухе")
	gender = FEMALE
	description = "Настоящий напиток викингов! Хоть и странного красного цвета."
	color = "#c73c00" // rgb: 199, 60, 0
	boozepwr = 1.5
	taste_message = "крови"

/datum/reagent/consumable/ethanol/mead
	name = "Mead"
	id = "mead"
	cases = list("медовуха", "медовухи", "медовухе", "медовуху", "медовухой", "медовухе")
	gender = FEMALE
	description = "Напиток викингов, хоть и дешёвый."
	reagent_state = LIQUID
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 1.5
	nutriment_factor = 0.25
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/iced_beer
	name = "Iced Beer"
	id = "iced_beer"
	cases = list("ледяное пиво", "ледяного пива", "ледяному пиву", "ледяное пиво", "ледяным пивом", "ледяном пиве")
	gender = NEUTER
	description = "Пиво настолько холодное, что воздух вокруг него замерзает."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 1
	taste_message = "освежающего алкоголя"

/datum/reagent/consumable/ethanol/iced_beer/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	M.adjust_bodytemperature(-20 * TEMPERATURE_DAMAGE_COEFFICIENT, min_temp = BODYTEMP_NORMAL - 40)

/datum/reagent/consumable/ethanol/grog
	name = "Grog"
	id = "grog"
	cases = list("грог", "грога", "грогу", "грог", "грогом", "гроге")
	gender = MALE
	description = "Разбавленный ром — НаноТрейзен одобряет!"
	reagent_state = LIQUID
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 0.5
	taste_message = "рома"

/datum/reagent/consumable/ethanol/aloe
	name = "Aloe"
	id = "aloe"
	cases = list("алоэ", "алоэ", "алоэ", "алоэ", "алоэ", "алоэ")
	gender = NEUTER
	description = "Ну очень, очень, очень хорош."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 3
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/andalusia
	name = "Andalusia"
	id = "andalusia"
	cases = list("андалусия", "андалусии", "андалусии", "андалусию", "андалусией", "андалусии")
	gender = FEMALE
	description = "Приятный напиток со странным названием."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 3
	taste_message = "сладкого алкоголя"


/datum/reagent/consumable/ethanol/alliescocktail
	name = "Allies Cocktail"
	id = "alliescocktail"
	cases = list("коктейль союзников", "коктейля союзников", "коктейлю союзников", "коктейль союзников", "коктейлем союзников", "коктейле союзников")
	gender = MALE
	description = "Напиток, приготовленный из ваших союзников — не такой сладкий, как из врагов."
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 2
	taste_message = "горького алкоголя"

/datum/reagent/consumable/ethanol/acid_spit
	name = "Acid Spit"
	id = "acidspit"
	cases = list("кислотный плевок", "кислотного плевка", "кислотному плевку", "кислотный плевок", "кислотным плевком", "кислотном плевке")
	gender = MALE
	description = "Напиток для смельчаков: может оказаться смертельным при неправильном приготовлении!"
	reagent_state = LIQUID
	color = "#365000" // rgb: 54, 80, 0
	boozepwr = 1.5
	taste_message = "БОЛИ"

/datum/reagent/consumable/ethanol/amasec
	name = "Amasec"
	id = "amasec"
	cases = list("амасек", "амасека", "амасеку", "амасек", "амасеком", "амасеке")
	gender = MALE
	description = "Официальный напиток стрелкового клуба НаноТрейзен!"
	reagent_state = LIQUID
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 2
	taste_message = "оглушающей дубинки"

/datum/reagent/consumable/ethanol/changelingsting
	name = "Changeling Sting"
	id = "changelingsting"
	cases = list("жало генокрада", "жала генокрада", "жалу генокрада", "жало генокрада", "жалом генокрада", "жале генокрада")
	gender = NEUTER
	description = "Вы делаете крошечный глоток и чувствуете жжение..."
	color = "#2e6671" // rgb: 46, 102, 113
	boozepwr = 5
	taste_message = "лёгкого укола"

/datum/reagent/consumable/ethanol/irishcarbomb
	name = "Irish Car Bomb"
	id = "irishcarbomb"
	cases = list("ирландская автобомба", "ирландской автобомбы", "ирландской автобомбе", "ирландскую автобомбу", "ирландской автобомбой", "ирландской автобомбе")
	gender = FEMALE
	description = "Ммм, на вкус как шоколадный торт..."
	color = "#2e6671" // rgb: 46, 102, 113
	boozepwr = 3
	dizzy_adj = 5
	taste_message = "сливочного алкоголя"

/datum/reagent/consumable/ethanol/syndicatebomb
	name = "Syndicate Bomb"
	id = "syndicatebomb"
	cases = list("бомба Синдиката", "бомбы Синдиката", "бомбе Синдиката", "бомбу Синдиката", "бомбой Синдиката", "бомбе Синдиката")
	gender = FEMALE
	description = "На вкус как терроризм!"
	color = "#2e6671" // rgb: 46, 102, 113
	boozepwr = 5
	taste_message = "предложения о работе"

/datum/reagent/consumable/ethanol/erikasurprise
	name = "Erika Surprise"
	id = "erikasurprise"
	cases = list("сюрприз Эрики", "сюрприза Эрики", "сюрпризу Эрики", "сюрприз Эрики", "сюрпризом Эрики", "сюрпризе Эрики")
	gender = MALE
	description = "Сюрприз в том, что он зелёный!"
	color = "#2e6671" // rgb: 46, 102, 113
	boozepwr = 3
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/driestmartini
	name = "Driest Martini"
	id = "driestmartini"
	cases = list("сушейший мартини", "сушейшего мартини", "сушейшему мартини", "сушейший мартини", "сушейшим мартини", "сушейшем мартини")
	gender = MALE
	description = "Только для опытных. Вам кажется, что в бокале плавает песок."
	nutriment_factor = 0.25
	color = "#2e6671" // rgb: 46, 102, 113
	boozepwr = 4
	taste_message = "горького алкоголя"

/datum/reagent/consumable/ethanol/bananahonk
	name = "Banana Mama"
	id = "bananahonk"
	cases = list("банана мама", "банана мамы", "банана маме", "банана маму", "банана мамой", "банана маме")
	gender = FEMALE
	description = "Напиток из клоунского рая."
	nutriment_factor = 0.25
	color = "#ffff91" // rgb: 255, 255, 140
	boozepwr = 4
	taste_message = "хонков"

/datum/reagent/consumable/ethanol/silencer
	name = "Silencer"
	id = "silencer"
	cases = list("глушитель", "глушителя", "глушителю", "глушитель", "глушителем", "глушителе")
	gender = MALE
	description = "Напиток из рая мимов."
	nutriment_factor = 0.25
	color = "#664300" // rgb: 102, 67, 0
	boozepwr = 4
	taste_message = "мммфххх"

/datum/reagent/consumable/ethanol/silencer/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(HAS_TRAIT(M, TRAIT_MIMING))
		M.heal_bodypart_damage(1, 1)

/datum/reagent/consumable/ethanol/silencer/on_general_digest(mob/living/M)
	. = ..()
	if(!.)
		return

	if(!data["ticks"])
		data["ticks"] = 1
	data["ticks"]++
	M.dizziness += 10
	if(data["ticks"] >= 55 && data["ticks"] < 115)
		M.AdjustStuttering(11)
	else if(data["ticks"] >= 115 && prob(33))
		M.AdjustConfused(15)

/datum/reagent/consumable/ethanol/bacardi
	name = "Bacardi"
	id = "bacardi"
	cases = list("бакарди", "бакарди", "бакарди", "бакарди", "бакарди", "бакарди")
	gender = MALE
	description = "Мягкий лёгкий напиток на основе рома."
	reagent_state = LIQUID
	color = "#ffc0cb" // rgb: 255, 192, 203
	boozepwr = 3
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/bacardialoha
	name = "Bacardi Aloha"
	id = "bacardialoha"
	cases = list("бакарди алоха", "бакарди алоха", "бакарди алоха", "бакарди алоха", "бакарди алоха", "бакарди алоха")
	gender = MALE
	description = "Сладкая смесь рома, мартини и лаймовой газировки."
	reagent_state = LIQUID
	color = "#c5f415" // rgb: 197, 244, 21
	boozepwr = 4
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/bacardilemonade
	name = "Bacardi Lemonade"
	id = "bacardilemonade"
	cases = list("бакарди лимонад", "бакарди лимонада", "бакарди лимонаду", "бакарди лимонад", "бакарди лимонадом", "бакарди лимонаде")
	gender = MALE
	description = "Смесь освежающего лимонада и сладкого рома."
	reagent_state = LIQUID
	color = "#c5f415" // rgb: 197, 244, 21
	boozepwr = 3
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/sangria
	name = "Sangria"
	id = "sangria"
	cases = list("сангрия", "сангрии", "сангрии", "сангрию", "сангрией", "сангрии")
	gender = FEMALE
	description = "Вы чувствуете свежесть и умиротворение этого ягодно-винного напитка. Пейте до дна!"
	reagent_state = LIQUID
	color = "#9d40c1" // rgb: 157, 64, 93
	boozepwr = 3
	taste_message = "сладкого алкоголя"

/datum/reagent/consumable/ethanol/strongmandrink
	name = "Strongman's Drink"
	id = "strongmandrink"
	cases = list("напиток силача", "напитка силача", "напитку силача", "напиток силача", "напитком силача", "напитке силача")
	gender = MALE
	description = "Сила и жизнь в одном стакане — чего ещё желать?"
	reagent_state = LIQUID
	color = "#f36bad" // rgb: 243, 107, 173
	boozepwr = 3
	taste_message = "бодрящего алкоголя"

/datum/reagent/consumable/ethanol/bluelagoone
	name = "The Blue Lagoone"
	id = "bluelagoone"
	cases = list("голубая лагуна", "голубой лагуны", "голубой лагуне", "голубую лагуну", "голубой лагуной", "голубой лагуне")
	gender = FEMALE
	description = "Море... Адреналин... Как же не хватает тех времён."
	reagent_state = LIQUID
	color = "#4272ae" // rgb: 66, 114, 174
	boozepwr = 5
	taste_message = "пляжного алкоголя"

/datum/reagent/consumable/ethanol/bloodykuds
	name = "Bloody Kuds"
	id = "bloodykuds"
	cases = list("кровавый Кудс", "кровавого Кудса", "кровавому Кудсу", "кровавый Кудс", "кровавым Кудсом", "кровавом Кудсе")
	gender = MALE
	description = "Напиток безумца. Страшно?"
	reagent_state = LIQUID
	color = "#831d21" // rgb: 131, 29, 33
	boozepwr = 5
	taste_message = "крепкого алкоголя — ну и жжёт"

/datum/reagent/consumable/ethanol/sexbeach
	name = "Sex On The Beach"
	id = "sexbeach"
	cases = list("секс на пляже", "секса на пляже", "сексу на пляже", "секс на пляже", "сексом на пляже", "сексе на пляже")
	gender = MALE
	description = "Для тех, кто скучает по пляжным вечеринкам!"
	reagent_state = LIQUID
	color = "#831d21" // rgb: 131, 29, 33
	boozepwr = 3
	taste_message = "пляжного алкоголя"

/datum/reagent/consumable/ethanol/mojito
	name = "Mojito"
	id = "mojito"
	cases = list("мохито", "мохито", "мохито", "мохито", "мохито", "мохито")
	gender = MALE
	description = "Старый добрый мохито — нестареющая классика."
	reagent_state = LIQUID
	color = "#831d21" // rgb: 131, 29, 33
	boozepwr = 3
	taste_message = "сладкого алкоголя"
