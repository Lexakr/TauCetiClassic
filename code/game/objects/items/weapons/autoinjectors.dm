//AUTOINJECTOR
/obj/item/weapon/reagent_containers/hypospray/autoinjector/combat
	name = "combat autoinjector"
	cases = list("боевой автоинъектор", "боевого автоинъектора", "боевому автоинъектору", "боевой автоинъектор", "боевым автоинъектором", "боевом автоинъекторе")
	gender = MALE
	desc = "Младший брат боевого гипоспрея."
	icon_state = "stimpen"
	item_state = "autoinjector_empty"
	volume = 15
	list_reagents = list("doctorsdelight" = 5, "stimulants" = 1, "bicaridine" = 2.5, "oxycodone" = 2.5, "kelotane" = 5)

/obj/item/weapon/reagent_containers/hypospray/autoinjector/bicaridine
	name = "bicaridine autoinjector"
	cases = list("автоинъектор бикаридина", "автоинъектора бикаридина", "автоинъектору бикаридина", "автоинъектор бикаридина", "автоинъектором бикаридина", "автоинъекторе бикаридина")
	gender = MALE
	desc = "От механических повреждений."
	icon_state = "autobrut"
	item_state = "autobrut"
	volume = 20
	list_reagents = list("bicaridine" = 20)

/obj/item/weapon/reagent_containers/hypospray/autoinjector/dermaline
	name = "dermaline autoinjector"
	cases = list("автоинъектор дермалина", "автоинъектора дермалина", "автоинъектору дермалина", "автоинъектор дермалина", "автоинъектором дермалина", "автоинъекторе дермалина")
	gender = MALE
	desc = "От термических ожогов."
	icon_state = "autoburn"
	item_state = "autoburn"
	volume = 15
	list_reagents = list("dermaline" = 15)

/obj/item/weapon/reagent_containers/hypospray/autoinjector/tramadol
	name = "tramadol autoinjector"
	cases = list("автоинъектор трамадола", "автоинъектора трамадола", "автоинъектору трамадола", "автоинъектор трамадола", "автоинъектором трамадола", "автоинъекторе трамадола")
	gender = MALE
	desc = "Обезболивающее."
	icon_state = "autopainkiller"
	item_state = "autopainkiller"
	volume = 15
	list_reagents = list("tramadol" = 15)

/obj/item/weapon/reagent_containers/hypospray/autoinjector/antitox
	name = "anti-toxin autoinjector"
	cases = list("автоинъектор антитоксина", "автоинъектора антитоксина", "автоинъектору антитоксина", "автоинъектор антитоксина", "автоинъектором антитоксина", "автоинъекторе антитоксина")
	gender = MALE
	desc = "Нейтрализует многие распространённые токсины."
	icon_state = "autoantitox"
	item_state = "autoantitox"
	volume = 20
	list_reagents = list("anti_toxin" = 20)

/obj/item/weapon/reagent_containers/hypospray/autoinjector/stimpack_imp
	name = "improved stimpack"
	cases = list("улучшенный стимпак", "улучшенного стимпака", "улучшенному стимпаку", "улучшенный стимпак", "улучшенным стимпаком", "улучшенном стимпаке")
	gender = MALE
	desc = "Не содержит кофеина."
	icon_state = "auto_minig_t2"
	item_state = "autoburn"
	volume = 20
	list_reagents = list("kelotane" = 1.5, "bicaridine" = 1.5, "paracetamol" = 10, "tricordrazine" = 7)

/obj/item/weapon/reagent_containers/hypospray/autoinjector/stimpack_adv
	name = "advanced stimpack"
	cases = list("продвинутый стимпак", "продвинутого стимпака", "продвинутому стимпаку", "продвинутый стимпак", "продвинутым стимпаком", "продвинутом стимпаке")
	gender = MALE
	desc = "Ещё больше добытой руды!"
	icon_state = "auto_minig_t3"
	item_state = "autobrut"
	volume = 25
	list_reagents = list("dermaline" = 2.5, "bicaridine" = 2.5, "tramadol" = 9, "dexalinp" = 1, "doctorsdelight" = 10)

/obj/item/weapon/reagent_containers/hypospray/autoinjector/leporazine
	name = "leporazine autoinjector"
	cases = list("автоинъектор лепоразина", "автоинъектора лепоразина", "автоинъектору лепоразина", "автоинъектор лепоразина", "автоинъектором лепоразина", "автоинъекторе лепоразина")
	gender = MALE
	desc = "Лепоразин помогает стабилизировать температуру тела."
	icon_state = "autoinjector"
	volume = 15
	list_reagents = list("leporazine" = 15)

/obj/item/weapon/reagent_containers/hypospray/autoinjector/nutriment
	name = "nutriment autoinjector"
	cases = list("автоинъектор с нутриентами", "автоинъектора с нутриентами", "автоинъектору с нутриентами", "автоинъектор с нутриентами", "автоинъектором с нутриентами", "автоинъекторе с нутриентами")
	gender = MALE
	desc = "Утоляет голод."
	icon_state = "autonutriment"
	item_state = "autonutriment"
	volume = 10
	list_reagents = list("nutriment" = 10)

/obj/item/weapon/reagent_containers/hypospray/autoinjector/bonepen
	name = "Bone-R"
	cases = list("автоинъектор «Кост-Р»", "автоинъектора «Кост-Р»", "автоинъектору «Кост-Р»", "автоинъектор «Кост-Р»", "автоинъектором «Кост-Р»", "автоинъекторе «Кост-Р»")
	gender = MALE
	desc = "Восстанавливает кости. Использовать с осторожностью."
	icon_state = "bonepen"
	item_state = "bonepen"
	volume = 30
	list_reagents = list("nanocalcium" = 30)

/obj/item/weapon/reagent_containers/hypospray/autoinjector/nuka_cola
	name = "nuka cola autoinjector"
	cases = list("автоинъектор ядер-колы", "автоинъектора ядер-колы", "автоинъектору ядер-колы", "автоинъектор ядер-колы", "автоинъектором ядер-колы", "автоинъекторе ядер-колы")
	gender = MALE
	desc = "Наркотики... наркотики никогда не меняются."
	icon_state = "autobrut"
	item_state = "autobrut"
	volume = 15
	list_reagents = list("nuka_cola" = 15)

/obj/item/weapon/reagent_containers/hypospray/autoinjector/hippiesdelight
	name = "hippie's delight autoinjector"
	cases = list("автоинъектор «Восторга хиппи»", "автоинъектора «Восторга хиппи»", "автоинъектору «Восторга хиппи»", "автоинъектор «Восторга хиппи»", "автоинъектором «Восторга хиппи»", "автоинъекторе «Восторга хиппи»")
	gender = MALE
	desc = "Наркотики... наркотики никогда не меняются."
	icon_state = "autoantitox"
	item_state = "autoantitox"
	volume = 15
	list_reagents = list("hippiesdelight" = 15)

/obj/item/weapon/reagent_containers/hypospray/autoinjector/lean
	name = "lean autoinjector"
	cases = list("автоинъектор лина", "автоинъектора лина", "автоинъектору лина", "автоинъектор лина", "автоинъектором лина", "автоинъекторе лина")
	gender = MALE
	desc = "Наркотики... наркотики никогда не меняются."
	icon_state = "autopainkiller"
	item_state = "autopainkiller"
	volume = 15
	list_reagents = list("lean" = 15)

/obj/item/weapon/reagent_containers/hypospray/autoinjector/space_drugs
	name = "space drugs autoinjector"
	cases = list("автоинъектор космических наркотиков", "автоинъектора космических наркотиков", "автоинъектору космических наркотиков", "автоинъектор космических наркотиков", "автоинъектором космических наркотиков", "автоинъекторе космических наркотиков")
	gender = MALE
	desc = "Наркотики... наркотики никогда не меняются."
	icon_state = "autonutriment"
	item_state = "autonutriment"
	volume = 15
	list_reagents = list("space_drugs" = 15)

// shitspawn only
/obj/item/weapon/lazarus_injector/revive
	name = "heal injector"
	desc = "An injector with a cocktail of nanomachines and chemicals, this device can seemingly raise spacemans from the dead, making them become friendly to the user... or something like that. Five uses only."
	loaded = 5

/obj/item/weapon/lazarus_injector/revive/revive(mob/living/target, mob/living/user)
	if(user.is_busy(src) || !do_after(user, 5 SECONDS, target = target))
		return
	target.revive()
	loaded--
	user.visible_message("<span class='notice'>[user] injects [target] with [src], completely healing it.</span>")
	playsound(src, 'sound/effects/refill.ogg', VOL_EFFECTS_MASTER)

	if(!loaded)
		icon_state = "lazarus_empty"
