/obj/item/weapon/reagent_containers/hypospray/combat
	name = "combat stimulant injector"
	cases = list("боевой гипоспрей", "боевого гипоспрея", "боевому гипоспрею", "боевой гипоспрей", "боевым гипоспреем", "боевом гипоспрее")
	gender = MALE
	desc = "Модифицированный безыгольный автоинъектор, используемый подготовленными боевыми медиками для быстрого лечения ранений в полевых условиях."
	amount_per_transfer_from_this = 10
	icon = 'icons/obj/items.dmi'
	icon_state = "combat_hypo"
	item_state = "combat_hypo"
	volume = 60
	list_reagents = list("stimulants" = 5, "bicaridine" = 15, "oxycodone" = 15, "kelotane" = 15, "doctorsdelight" = 10)
/obj/item/weapon/reagent_containers/hypospray/combat/atom_init()
	. = ..()
	if (!possible_transfer_amounts)
		src.verbs -= /obj/item/weapon/reagent_containers/verb/set_APTFT

//FIRST-AID KIT
/obj/item/weapon/storage/firstaid/tactical
	name = "first-aid kit"
	icon_state = "bezerk"
	item_state = "firstaid-syndi"
	item_state_world = "bezerk_w"
	desc = "I hope you've got insurance."
	max_w_class = SIZE_SMALL

/obj/item/weapon/storage/firstaid/tactical/atom_init()
	. = ..()
	if (empty)
		return
	new /obj/item/weapon/reagent_containers/hypospray/combat(src)
	new /obj/item/weapon/storage/pill_bottle/bicaridine(src)
	new /obj/item/weapon/storage/pill_bottle/dermaline(src)
	new /obj/item/weapon/storage/pill_bottle/dylovene(src)
	new /obj/item/weapon/storage/pill_bottle/tramadol(src)
	new /obj/item/stack/medical/suture(src)
	new /obj/item/device/healthanalyzer(src)

/obj/item/weapon/storage/firstaid/small_firstaid_kit
	item_state_world = null

/obj/item/weapon/storage/firstaid/small_firstaid_kit/combat
	name = "Combat first-aid small kit"
	icon_state = "first_aid_kit_com"
	desc = "A small kit of auto injectors with drugs placed in his pocket. It`s combat version"
	max_w_class = SIZE_TINY
	w_class = SIZE_TINY

/obj/item/weapon/storage/firstaid/small_firstaid_kit/combat/atom_init()
	. = ..()

	if (empty)
		return

	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/combat(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/bicaridine(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/dermaline(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/antitox(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/tramadol(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/metatrombine(src)
	new /obj/item/device/healthanalyzer(src)

/obj/item/weapon/storage/firstaid/small_firstaid_kit/psyops
	name = "psyops small kit"
	icon_state = "first_aid_kit_com"
	desc = "A small kit of auto injectors with drugs. Like the real deal drugs."
	max_w_class = SIZE_TINY
	w_class = SIZE_TINY

/obj/item/weapon/storage/firstaid/small_firstaid_kit/psyops/atom_init()
	. = ..()

	if (empty)
		return

	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/nuka_cola(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/hippiesdelight(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/lean(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/space_drugs(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/nuka_cola(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/hippiesdelight(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/lean(src)

/obj/item/weapon/storage/firstaid/small_firstaid_kit/space
	name = "Space first-aid small kit"
	icon_state = "first_aid_kit_sp"
	desc = "A small kit of auto injectors with drugs placed in his pocket. It`s space version"
	max_w_class = SIZE_TINY
	w_class = SIZE_TINY

/obj/item/weapon/storage/firstaid/small_firstaid_kit/space/atom_init()
	. = ..()

	if (empty)
		return

	new /obj/item/weapon/patcher(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/bicaridine(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/dermaline(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/antitox(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/tramadol(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector(src)
	new /obj/item/device/healthanalyzer(src)

/obj/item/weapon/storage/firstaid/small_firstaid_kit/civilian
	name = "Civilan first-aid small kit"
	icon_state = "first_aid_kit_civilan"
	desc = "A small cheap kit with medical items."
	max_w_class = SIZE_TINY
	w_class = SIZE_TINY

/obj/item/weapon/storage/firstaid/small_firstaid_kit/civilian/atom_init()
	. = ..()

	if (empty)
		return

	new /obj/item/stack/medical/ointment(src)
	new /obj/item/stack/medical/bruise_pack(src)
	new /obj/item/weapon/reagent_containers/pill/dylovene(src)
	new /obj/item/weapon/reagent_containers/pill/dexalin(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector(src)
	new /obj/item/weapon/reagent_containers/hypospray/autoinjector/metatrombine(src)
	new /obj/item/device/healthanalyzer(src)

/obj/item/weapon/storage/firstaid/small_firstaid_kit/civilian/strike
	name = "Emergency Small first-aid kit"

/obj/item/weapon/storage/firstaid/small_firstaid_kit/civilian/strike/atom_init()
	. = ..()

	if (empty)
		return

	new /obj/item/stack/medical/suture(src)

/obj/item/weapon/storage/firstaid/small_firstaid_kit/nutriment
	name = "Emergency nutriment kit"
	icon_state = "emergency_nutriment_kit"
	desc = "A small kit to satisfy hunger."
	max_w_class = SIZE_TINY
	w_class = SIZE_TINY

/obj/item/weapon/storage/firstaid/small_firstaid_kit/nutriment/atom_init()
	. = ..()

	if (empty)
		return

	for (var/i in 1 to 7)
		new /obj/item/weapon/reagent_containers/hypospray/autoinjector/nutriment(src)

/obj/item/weapon/reagent_containers/hypospray/combat/bleed
	name = "bloodloss hypospray"
	cases = list("кровоостанавливающий гипоспрей", "кровоостанавливающего гипоспрея", "кровоостанавливающему гипоспрею", "кровоостанавливающий гипоспрей", "кровоостанавливающим гипоспреем", "кровоостанавливающем гипоспрее")
	gender = MALE
	desc = "Модифицированный безыгольный автоинъектор, используемый подготовленными боевыми медиками для быстрого лечения ранений в полевых условиях. Этот заполнен реагентами для остановки кровотечения."
	icon_state = "qc_hypo"
	volume = 100
	list_reagents = list("metatrombine" = 5, "iron" = 25, "dexalin" = 25, "bicaridine" = 25, "inaprovaline" = 20)

/obj/item/weapon/reagent_containers/hypospray/combat/bruteburn
	name = "bruteburn hypospray"
	cases = list("гипоспрей от травм и ожогов", "гипоспрея от травм и ожогов", "гипоспрею от травм и ожогов", "гипоспрей от травм и ожогов", "гипоспреем от травм и ожогов", "гипоспрее от травм и ожогов")
	gender = MALE
	desc = "Модифицированный безыгольный автоинъектор, используемый подготовленными боевыми медиками для быстрого лечения ранений в полевых условиях. Этот заполнен реагентами от механических и термических повреждений."
	icon_state = "bruteburn_hypo"
	volume = 100
	list_reagents = list("kelotane" = 25, "dermaline" = 25, "bicaridine" = 25, "tricordrazine" = 25)

/obj/item/weapon/reagent_containers/hypospray/combat/dexalin
	name = "dexalin+ hypospray"
	cases = list("гипоспрей дексалина плюс", "гипоспрея дексалина плюс", "гипоспрею дексалина плюс", "гипоспрей дексалина плюс", "гипоспреем дексалина плюс", "гипоспрее дексалина плюс")
	gender = MALE
	desc = "Модифицированный безыгольный автоинъектор, используемый подготовленными боевыми медиками для быстрого лечения ранений в полевых условиях. Этот заполнен чистым дексалином плюс."
	amount_per_transfer_from_this = 1
	icon_state = "dex_hypo"
	volume = 10
	list_reagents = list("dexalinp" = 10)

/obj/item/weapon/reagent_containers/hypospray/combat/atoxin
	name = "anti-toxin hypospray"
	cases = list("антитоксинный гипоспрей", "антитоксинного гипоспрея", "антитоксинному гипоспрею", "антитоксинный гипоспрей", "антитоксинным гипоспреем", "антитоксинном гипоспрее")
	gender = MALE
	desc = "Модифицированный безыгольный автоинъектор, используемый подготовленными боевыми медиками для быстрого лечения ранений в полевых условиях. Этот заполнен реагентами против радиационных и обычных отравлений."
	icon_state = "atox_hypo"
	volume = 100
	list_reagents = list("anti_toxin" = 60, "hyronalin" = 40)

/obj/item/weapon/reagent_containers/hypospray/combat/intdam
	name = "internal damage hypospray"
	cases = list("гипоспрей для внутренних органов", "гипоспрея для внутренних органов", "гипоспрею для внутренних органов", "гипоспрей для внутренних органов", "гипоспреем для внутренних органов", "гипоспрее для внутренних органов")
	gender = MALE
	desc = "Модифицированный безыгольный автоинъектор, используемый подготовленными боевыми медиками для быстрого лечения ранений в полевых условиях. Этот заполнен реагентами для восстановления внутренних органов пациента."
	icon_state = "intdam_hypo"
	volume = 100
	list_reagents = list("peridaxon" = 25, "dextromethorphan" = 25, "alkysine" = 25, "imidazoline" = 25)

/obj/item/weapon/reagent_containers/hypospray/combat/pain
	name = "painstop hypospray"
	cases = list("обезболивающий гипоспрей", "обезболивающего гипоспрея", "обезболивающему гипоспрею", "обезболивающий гипоспрей", "обезболивающим гипоспреем", "обезболивающем гипоспрее")
	gender = MALE
	desc = "Модифицированный безыгольный автоинъектор, используемый подготовленными боевыми медиками для быстрого лечения ранений в полевых условиях. Этот заполнен реагентами для снятия боли."
	icon_state = "pain_hypo"
	volume = 100
	list_reagents = list("tramadol" = 25, "paracetamol" = 25, "oxycodone" = 25, "inaprovaline" = 25)

/obj/item/weapon/reagent_containers/hypospray/combat/bone
	name = "Bone-repair hypospray"
	cases = list("гипоспрей для сращивания костей", "гипоспрея для сращивания костей", "гипоспрею для сращивания костей", "гипоспрей для сращивания костей", "гипоспреем для сращивания костей", "гипоспрее для сращивания костей")
	gender = MALE
	desc = "Модифицированный безыгольный автоинъектор, используемый подготовленными боевыми медиками для быстрого лечения ранений в полевых условиях. Этот заполнен реагентами для восстановления костей."
	icon_state = "bone_hypo"
	amount_per_transfer_from_this = 10.3
	volume = 100
	list_reagents = list("nanocalcium" = 60, "mednanobots" = 1.8)
