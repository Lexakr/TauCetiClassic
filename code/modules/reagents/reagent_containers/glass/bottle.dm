
//Not to be confused with /obj/item/weapon/reagent_containers/food/drinks/bottle

/obj/item/weapon/reagent_containers/glass/bottle
	name = "bottle"
	cases = list("бутылочка", "бутылочки", "бутылочке", "бутылочку", "бутылочкой", "бутылочке")
	gender = FEMALE
	desc = "Небольшая бутылочка."
	icon = 'icons/obj/chemical.dmi'
	icon_state = null
	item_state = "bottle1"
	amount_per_transfer_from_this = 10
	possible_transfer_amounts = list(5,10,15,25,30)
	flags = OPENCONTAINER
	volume = 30
	var/filler_margin_y = 11
	var/filler_height = 7
	var/current_offset = -1
	resistance_flags = CAN_BE_HIT
	fragile = TRUE

/obj/item/weapon/reagent_containers/glass/bottle/atom_init()
	. = ..()
	if(!icon_state)
		icon_state = "bottle[rand(1,3)]"

/obj/item/weapon/reagent_containers/glass/bottle/update_icon()
	current_offset = show_filler_on_icon(filler_margin_y, filler_height, current_offset)

	cut_overlays()
	if (!is_open_container())
		var/image/lid = image(icon, src, "lid_bottle")
		add_overlay(lid)

/obj/item/weapon/reagent_containers/glass/bottle/on_reagent_change()
	..()
	update_icon()

/obj/item/weapon/reagent_containers/glass/bottle/inaprovaline
	name = "inaprovaline bottle"
	cases = list("бутылочка инапровалина", "бутылочки инапровалина", "бутылочке инапровалина", "бутылочку инапровалина", "бутылочкой инапровалина", "бутылочке инапровалина")
	gender = FEMALE
	desc = "Небольшая бутылочка. Содержит инапровалин — используется для стабилизации пациентов."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle1"
	list_reagents = list("inaprovaline" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/kyphotorin
	name = "kyphotorin bottle"
	cases = list("бутылочка кифоторина", "бутылочки кифоторина", "бутылочке кифоторина", "бутылочку кифоторина", "бутылочкой кифоторина", "бутылочке кифоторина")
	gender = FEMALE
	desc = "Небольшая бутылочка. Содержит кифоторин — используется для лечения. Действует только при высокой температуре."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle1"
	list_reagents = list("kyphotorin" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/toxin
	name = "toxin bottle"
	cases = list("бутылочка токсина", "бутылочки токсина", "бутылочке токсина", "бутылочку токсина", "бутылочкой токсина", "бутылочке токсина")
	gender = FEMALE
	desc = "Небольшая бутылочка с токсином. Не пить — ядовито."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("toxin" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/synaptizine
	name = "synaptizine bottle"
	cases = list("бутылочка синаптизина", "бутылочки синаптизина", "бутылочке синаптизина", "бутылочку синаптизина", "бутылочкой синаптизина", "бутылочке синаптизина")
	gender = FEMALE
	desc = "Небольшая бутылочка с синаптизином. Не пить — очень ядовито."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("synaptizine" = 5)

/obj/item/weapon/reagent_containers/glass/bottle/phoron
	name = "phoron bottle"
	cases = list("бутылочка форона", "бутылочки форона", "бутылочке форона", "бутылочку форона", "бутылочкой форона", "бутылочке форона")
	gender = FEMALE
	desc = "Небольшая бутылочка с фороном. Не пить — очень ядовито."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("phoron" = 5)

/obj/item/weapon/reagent_containers/glass/bottle/cyanide
	name = "cyanide bottle"
	cases = list("бутылочка цианида", "бутылочки цианида", "бутылочке цианида", "бутылочку цианида", "бутылочкой цианида", "бутылочке цианида")
	gender = FEMALE
	desc = "Небольшая бутылочка с цианидом. Пахнет горьким миндалём?"
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("cyanide" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/stoxin
	name = "sleep-toxin bottle"
	cases = list("бутылочка снотворного токсина", "бутылочки снотворного токсина", "бутылочке снотворного токсина", "бутылочку снотворного токсина", "бутылочкой снотворного токсина", "бутылочке снотворного токсина")
	gender = FEMALE
	desc = "Небольшая бутылочка со снотворным токсином. От одних его паров клонит в сон."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("stoxin" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/chloralhydrate
	name = "Chloral Hydrate Bottle"
	cases = list("бутылочка хлоралгидрата", "бутылочки хлоралгидрата", "бутылочке хлоралгидрата", "бутылочку хлоралгидрата", "бутылочкой хлоралгидрата", "бутылочке хлоралгидрата")
	gender = FEMALE
	desc = "Небольшая бутылочка с хлоралгидратом. Любимое средство Микки!"
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("chloralhydrate" = 15)

/obj/item/weapon/reagent_containers/glass/bottle/sanguisacid
	name = "Sanguis acid Bottle"
	cases = list("бутылочка сангвис-кислоты", "бутылочки сангвис-кислоты", "бутылочке сангвис-кислоты", "бутылочку сангвис-кислоты", "бутылочкой сангвис-кислоты", "бутылочке сангвис-кислоты")
	gender = FEMALE
	desc = "Небольшая бутылочка с сангвис-кислотой. Выжигает кровь прямо внутри тела. Действует только на гуманоидов."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("sanguisacid" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/bonebreaker
	name = "BB EX-01 Bottle"
	cases = list("бутылочка BB EX-01", "бутылочки BB EX-01", "бутылочке BB EX-01", "бутылочку BB EX-01", "бутылочкой BB EX-01", "бутылочке BB EX-01")
	gender = FEMALE
	desc = "Небольшая бутылочка с BB EX-01, также известным как костоломный токсин."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("bonebreaker" = 5)

/obj/item/weapon/reagent_containers/glass/bottle/antitoxin
	name = "anti-toxin bottle"
	cases = list("бутылочка антитоксина", "бутылочки антитоксина", "бутылочке антитоксина", "бутылочку антитоксина", "бутылочкой антитоксина", "бутылочке антитоксина")
	gender = FEMALE
	desc = "Небольшая бутылочка с антитоксином. Нейтрализует яды и устраняет повреждения — чудесное лекарство."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle1"
	list_reagents = list("anti_toxin" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/mutagen
	name = "unstable mutagen bottle"
	cases = list("бутылочка нестабильного мутагена", "бутылочки нестабильного мутагена", "бутылочке нестабильного мутагена", "бутылочку нестабильного мутагена", "бутылочкой нестабильного мутагена", "бутылочке нестабильного мутагена")
	gender = FEMALE
	desc = "Небольшая бутылочка с нестабильным мутагеном. Случайным образом изменяет структуру ДНК любого, кто с ним соприкоснётся."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("mutagen" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/ammonia
	name = "ammonia bottle"
	cases = list("бутылочка аммиака", "бутылочки аммиака", "бутылочке аммиака", "бутылочку аммиака", "бутылочкой аммиака", "бутылочке аммиака")
	gender = FEMALE
	desc = "Небольшая бутылочка."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("ammonia" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/diethylamine
	name = "diethylamine bottle"
	cases = list("бутылочка диэтиламина", "бутылочки диэтиламина", "бутылочке диэтиламина", "бутылочку диэтиламина", "бутылочкой диэтиламина", "бутылочке диэтиламина")
	gender = FEMALE
	desc = "Небольшая бутылочка."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle1"
	list_reagents = list("diethylamine" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/pacid
	name = "Polytrinic Acid Bottle"
	cases = list("бутылочка политриновой кислоты", "бутылочки политриновой кислоты", "бутылочке политриновой кислоты", "бутылочку политриновой кислоты", "бутылочкой политриновой кислоты", "бутылочке политриновой кислоты")
	gender = FEMALE
	desc = "Небольшая бутылочка. Содержит немного политриновой кислоты."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle1"
	list_reagents = list("pacid" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/acid
	name = "Sulphuric Acid Bottle"
	cases = list("бутылочка серной кислоты", "бутылочки серной кислоты", "бутылочке серной кислоты", "бутылочку серной кислоты", "бутылочкой серной кислоты", "бутылочке серной кислоты")
	gender = FEMALE
	desc = "Небольшая бутылочка. Содержит немного серной кислоты."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle1"
	list_reagents = list("sacid" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/adminordrazine
	name = "Adminordrazine Bottle"
	cases = list("бутылочка админордразина", "бутылочки админордразина", "бутылочке админордразина", "бутылочку админордразина", "бутылочкой админордразина", "бутылочке админордразина")
	gender = FEMALE
	desc = "Небольшая бутылочка. Содержит жидкую эссенцию богов."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle1"
	list_reagents = list("adminordrazine" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/capsaicin
	name = "Capsaicin Bottle"
	cases = list("бутылочка капсаицинового масла", "бутылочки капсаицинового масла", "бутылочке капсаицинового масла", "бутылочку капсаицинового масла", "бутылочкой капсаицинового масла", "бутылочке капсаицинового масла")
	gender = FEMALE
	desc = "Небольшая бутылочка. Содержит острый соус."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle3"
	list_reagents = list("capsaicin" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/frostoil
	name = "Frost Oil Bottle"
	cases = list("бутылочка морозного масла", "бутылочки морозного масла", "бутылочке морозного масла", "бутылочку морозного масла", "бутылочкой морозного масла", "бутылочке морозного масла")
	gender = FEMALE
	desc = "Небольшая бутылочка. Содержит холодный соус."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle1"
	list_reagents = list("frostoil" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/chefspecial
	name = "Chef's Special bottle"
	cases = list("бутылочка фирменного соуса шефа", "бутылочки фирменного соуса шефа", "бутылочке фирменного соуса шефа", "бутылочку фирменного соуса шефа", "бутылочкой фирменного соуса шефа", "бутылочке фирменного соуса шефа")
	gender = FEMALE
	desc = "Небольшая бутылочка фирменного соуса шефа. Как ароматно!"
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle3"
	list_reagents = list("chefspecial" = 5)

/obj/item/weapon/reagent_containers/glass/bottle/alphaamanitin
	name = "alphaamanitin bottle"
	cases = list("бутылочка альфа-аманитина", "бутылочки альфа-аманитина", "бутылочке альфа-аманитина", "бутылочку альфа-аманитина", "бутылочкой альфа-аманитина", "бутылочке альфа-аманитина")
	gender = FEMALE
	desc = "Небольшая бутылочка с альфа-аманитином. Любите грибы?"
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("alphaamanitin" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/alphaamanitin/syndie
	list_reagents = list("alphaamanitin" = 20)

/obj/item/weapon/reagent_containers/glass/bottle/carpotoxin
	name = "carpotoxin bottle"
	cases = list("бутылочка карпотоксина", "бутылочки карпотоксина", "бутылочке карпотоксина", "бутылочку карпотоксина", "бутылочкой карпотоксина", "бутылочке карпотоксина")
	gender = FEMALE
	desc = "Небольшая бутылочка с карпотоксином. При получении вещества ни один карп не пострадал."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("carpotoxin" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/zombiepowder
	name = "zombiepowder bottle"
	cases = list("бутылочка зомби-порошка", "бутылочки зомби-порошка", "бутылочке зомби-порошка", "бутылочку зомби-порошка", "бутылочкой зомби-порошка", "бутылочке зомби-порошка")
	gender = FEMALE
	desc = "Небольшая бутылочка с зомби-порошком. Мы не несём ответственности за восстание мертвецов."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle1"
	list_reagents = list("zombiepowder" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/ambrosium
	name = "ambrosium bottle"
	cases = list("бутылочка амброзиума", "бутылочки амброзиума", "бутылочке амброзиума", "бутылочку амброзиума", "бутылочкой амброзиума", "бутылочке амброзиума")
	gender = FEMALE
	desc = "Небольшая бутылочка с амброзиумом. Сладко пахнет."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("ambrosium" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/jenkem
	name = "space jenkem bottle"
	cases = list("бутылочка космического дженкема", "бутылочки космического дженкема", "бутылочке космического дженкема", "бутылочку космического дженкема", "бутылочкой космического дженкема", "бутылочке космического дженкема")
	gender = FEMALE
	desc = "Небольшая бутылочка с космическим дженкемом. Попрощайтесь со своей печенью, если решите это попробовать."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("jenkem" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/peridaxon
	name = "peridaxon bottle"
	cases = list("бутылочка перидаксона", "бутылочки перидаксона", "бутылочке перидаксона", "бутылочку перидаксона", "бутылочкой перидаксона", "бутылочке перидаксона")
	gender = FEMALE
	desc = "Небольшая бутылочка с перидаксоном."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle1"
	list_reagents = list("peridaxon" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/lexorin
	name = "lexorin bottle"
	cases = list("бутылочка лексорина", "бутылочки лексорина", "бутылочке лексорина", "бутылочку лексорина", "бутылочкой лексорина", "бутылочке лексорина")
	gender = FEMALE
	desc = "Небольшая бутылочка с лексорином."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle1"
	list_reagents = list("lexorin" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/hair_dye
	name = "hair dye bottle"
	cases = list("бутылочка с краской для волос", "бутылочки с краской для волос", "бутылочке с краской для волос", "бутылочку с краской для волос", "бутылочкой с краской для волос", "бутылочке с краской для волос")
	gender = FEMALE
	desc = "Небольшая бутылочка с краской для волос."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"

/obj/item/weapon/reagent_containers/glass/bottle/hair_dye/white
	name = "white hair dye bottle"
	cases = list("бутылочка с белой краской для волос", "бутылочки с белой краской для волос", "бутылочке с белой краской для волос", "бутылочку с белой краской для волос", "бутылочкой с белой краской для волос", "бутылочке с белой краской для волос")
	gender = FEMALE
	list_reagents = list("whitehairdye" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/hair_dye/red
	name = "red hair dye bottle"
	cases = list("бутылочка с красной краской для волос", "бутылочки с красной краской для волос", "бутылочке с красной краской для волос", "бутылочку с красной краской для волос", "бутылочкой с красной краской для волос", "бутылочке с красной краской для волос")
	gender = FEMALE
	list_reagents = list("redhairdye" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/hair_dye/blue
	name = "blue hair dye bottle"
	cases = list("бутылочка с синей краской для волос", "бутылочки с синей краской для волос", "бутылочке с синей краской для волос", "бутылочку с синей краской для волос", "бутылочкой с синей краской для волос", "бутылочке с синей краской для волос")
	gender = FEMALE
	list_reagents = list("bluehairdye" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/hair_dye/green
	name = "green hair dye bottle"
	cases = list("бутылочка с зелёной краской для волос", "бутылочки с зелёной краской для волос", "бутылочке с зелёной краской для волос", "бутылочку с зелёной краской для волос", "бутылочкой с зелёной краской для волос", "бутылочке с зелёной краской для волос")
	gender = FEMALE
	list_reagents = list("greenhairdye" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/hair_dye/black
	name = "black hair dye bottle"
	cases = list("бутылочка с чёрной краской для волос", "бутылочки с чёрной краской для волос", "бутылочке с чёрной краской для волос", "бутылочку с чёрной краской для волос", "бутылочкой с чёрной краской для волос", "бутылочке с чёрной краской для волос")
	gender = FEMALE
	list_reagents = list("blackhairdye" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/hair_dye/brown
	name = "brown hair dye bottle"
	cases = list("бутылочка с коричневой краской для волос", "бутылочки с коричневой краской для волос", "бутылочке с коричневой краской для волос", "бутылочку с коричневой краской для волос", "бутылочкой с коричневой краской для волос", "бутылочке с коричневой краской для волос")
	gender = FEMALE
	list_reagents = list("brownhairdye" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/hair_dye/blond
	name = "blond hair dye bottle"
	cases = list("бутылочка со светлой краской для волос", "бутылочки со светлой краской для волос", "бутылочке со светлой краской для волос", "бутылочку со светлой краской для волос", "бутылочкой со светлой краской для волос", "бутылочке со светлой краской для волос")
	gender = FEMALE
	list_reagents = list("blondhairdye" = 30)

/obj/item/weapon/reagent_containers/glass/bottle/hair_growth_accelerator
	name = "hair growth accelerator bottle"
	cases = list("бутылочка с ускорителем роста волос", "бутылочки с ускорителем роста волос", "бутылочке с ускорителем роста волос", "бутылочку с ускорителем роста волос", "бутылочкой с ускорителем роста волос", "бутылочке с ускорителем роста волос")
	gender = FEMALE
	desc = "Небольшая бутылочка с ускорителем роста волос."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle2"
	list_reagents = list("hair_growth_accelerator" = 30)
