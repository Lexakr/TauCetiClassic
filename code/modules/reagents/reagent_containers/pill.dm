////////////////////////////////////////////////////////////////////////////////
/// Pills.
////////////////////////////////////////////////////////////////////////////////
/obj/item/weapon/reagent_containers/pill
	name = "pill"
	cases = list("таблетка", "таблетки", "таблетке", "таблетку", "таблеткой", "таблетке")
	gender = FEMALE
	desc = "Таблетка."
	icon = 'icons/obj/chemical.dmi'
	icon_state = null
	item_state = "pill"
	possible_transfer_amounts = null
	w_class = SIZE_MINUSCULE
	volume = 50
	var/halved = FALSE // if set to TRUE pill cannot be split in halves again

/obj/item/weapon/reagent_containers/pill/twopart
	flags = NOREACT

/obj/item/weapon/reagent_containers/pill/atom_init()
	. = ..()
	if(!icon_state)
		icon_state = "pill[rand(1,20)]"

/obj/item/weapon/reagent_containers/pill/attackby(obj/item/weapon/W, mob/user)
	if(istype(W, /obj/item/weapon/pen))
		var/new_name = sanitize_safe(input(user,"Name:","Name your pill!", "Pill") as text|null, MAX_NAME_LEN)
		if(!new_name)
			return
		if (!user.Adjacent(src))
			return
		name = new_name
		cases = null
		custom_cases = FALSE
		return
	if(istype(W, /obj/item/weapon/reagent_containers/pill))
		var/obj/item/weapon/reagent_containers/pill/P1 = W
		if(P1.halved && halved)
			var/obj/item/weapon/reagent_containers/pill/twopart/P = new(get_turf(src))
			P1.reagents.trans_to(P, P1.reagents.total_volume)
			reagents.trans_to(P, reagents.total_volume)
			to_chat(user, "<span class='notice'>You unite [src] with other halved pill.</span>")
			P.name = "Pill"
			P.set_ru_cases(list("таблетка", "таблетки", "таблетке", "таблетку", "таблеткой", "таблетке"))
			P.gender = FEMALE
			P.icon_state = P1.icon_state
			qdel(P1)
			qdel(src)
		return
	return ..()

/obj/item/weapon/reagent_containers/pill/attack_self(mob/user)
	if(halved)
		return
	// reset flags and call reaction for pill/twopart pills
	flags &= ~NOREACT
	reagents.handle_reactions()
	user.drop_from_inventory(src)
	var/volume_half = reagents.total_volume / 2
	var/pill_gen = CASE(src, GENITIVE_CASE)
	for(var/part in list("top", "bottom"))
		var/obj/item/weapon/reagent_containers/pill/P = new(user.loc)
		P.name = "half of [name]"
		P.set_ru_cases(list("половинка [pill_gen]", "половинки [pill_gen]", "половинке [pill_gen]", "половинку [pill_gen]", "половинкой [pill_gen]", "половинке [pill_gen]"))
		P.gender = FEMALE
		P.icon_state = icon_state
		P.add_filter("pill_alpha", 3, alpha_mask_filter(icon = icon(icon, "pill_half_[part]")))
		P.add_overlay(icon(icon, "pill_half_border_[part]"))
		P.halved = TRUE
		reagents.trans_to(P.reagents, volume_half)
		user.put_in_any_hand_if_possible(P)
	to_chat(user, "<span class='notice'>You split [src] in two halves.</span>")
	qdel(src)

/obj/item/weapon/reagent_containers/pill/attack(mob/living/M, mob/user, def_zone)
	if(!CanEat(user, M, src, "take")) return
	if(M == user)
		to_chat(M, "<span class='notice'>You swallow [src].</span>")
		M.attack_log += text("\[[time_stamp()]\] <font color='red'>Swallow [src.name]. Reagents: [reagentlist(src)]</font>")
		M.drop_from_inventory(src) //icon update
		if(reagents.total_volume)
			reagents.trans_to_ingest(M, reagents.total_volume)
			qdel(src)
		else
			qdel(src)
		return 1

	else
		user.visible_message("<span class='warning'>[user] attempts to force [M] to swallow [src].</span>")

		var/ingestion_time = apply_skill_bonus(user, SKILL_TASK_TOUGH, list(/datum/skill/medical = SKILL_LEVEL_NOVICE), -0.2)
		if(!do_mob(user, M, ingestion_time))
			return

		user.drop_from_inventory(src) //icon update
		user.visible_message("<span class='warning'>[user] forces [M] to swallow [src].</span>")

		M.log_combat(user, "fed with [name], reagents: [reagentlist(src)] (INTENT: [uppertext(user.a_intent)])")

		if(reagents.total_volume)
			reagents.trans_to_ingest(M, reagents.total_volume)
			qdel(src)
		else
			qdel(src)

		return 1

/obj/item/weapon/reagent_containers/pill/afterattack(atom/target, mob/user, proximity, params)
	if(!proximity)
		return

	if(target.is_open_container() && target.reagents)
		if(!target.reagents.total_volume)
			to_chat(user, "<span class='warning'>[target] is empty. Cant dissolve pill.</span>")
			return
		to_chat(user, "<span class='notice'>You dissolve the pill in [target]</span>")

		user.attack_log += text("\[[time_stamp()]\] <font color='red'>Spiked \a [target] with a pill. Reagents: [reagentlist(src)]</font>")
		msg_admin_attack("[user.name] ([user.ckey]) spiked \a [target] with a pill. Reagents: [reagentlist(src)] (INTENT: [uppertext(user.a_intent)])", user)

		reagents.trans_to(target, reagents.total_volume)
		user.visible_message("<span class='warning'>[user] puts something in \the [target].</span>", viewing_distance = 2)

		spawn(5)
			qdel(src)

	return

/obj/item/weapon/reagent_containers/pill/examine(mob/user)
	..()
	if(!is_skill_competent(user, list(/datum/skill/chemistry = SKILL_LEVEL_TRAINED)))
		return
	to_chat(user, "It contains:")
	if(reagents.reagent_list.len)
		for(var/datum/reagent/R in reagents.reagent_list)
			to_chat(user, "<span class='info'>[R.volume + R.volume * rand(-25,25) / 100] units of [R.name]</span>")

////////////////////////////////////////////////////////////////////////////////
/// Pills. END
////////////////////////////////////////////////////////////////////////////////

//Pills
/obj/item/weapon/reagent_containers/pill/dylovene
	name = "Anti-toxins pill (25u)"
	cases = list("таблетка антитоксина (25 юн.)", "таблетки антитоксина (25 юн.)", "таблетке антитоксина (25 юн.)", "таблетку антитоксина (25 юн.)", "таблеткой антитоксина (25 юн.)", "таблетке антитоксина (25 юн.)")
	gender = FEMALE
	desc = "Нейтрализует многие распространённые токсины."
	icon_state = "pill17"

/obj/item/weapon/reagent_containers/pill/dylovene/atom_init()
	. = ..()
	reagents.add_reagent("anti_toxin", 25)

/obj/item/weapon/reagent_containers/pill/tox
	name = "Toxins pill"
	cases = list("таблетка токсина", "таблетки токсина", "таблетке токсина", "таблетку токсина", "таблеткой токсина", "таблетке токсина")
	gender = FEMALE
	desc = "Крайне токсична."
	icon_state = "pill5"

/obj/item/weapon/reagent_containers/pill/dermaline
	name = "Dermaline pill (15u)"
	cases = list("таблетка дермалина (15 юн.)", "таблетки дермалина (15 юн.)", "таблетке дермалина (15 юн.)", "таблетку дермалина (15 юн.)", "таблеткой дермалина (15 юн.)", "таблетке дермалина (15 юн.)")
	gender = FEMALE
	desc = "Используется для лечения ожогов."
	icon_state = "pill11"

/obj/item/weapon/reagent_containers/pill/dermaline/atom_init()
	. = ..()
	reagents.add_reagent("dermaline", 15)

/obj/item/weapon/reagent_containers/pill/tox/atom_init()
	. = ..()
	reagents.add_reagent("toxin", 50)

/obj/item/weapon/reagent_containers/pill/cyanide
	name = "Cyanide pill"
	cases = list("таблетка цианида", "таблетки цианида", "таблетке цианида", "таблетку цианида", "таблеткой цианида", "таблетке цианида")
	gender = FEMALE
	desc = "Не глотайте это."
	icon_state = "pill5"

/obj/item/weapon/reagent_containers/pill/cyanide/atom_init()
	. = ..()
	reagents.add_reagent("cyanide", 50)

/obj/item/weapon/reagent_containers/pill/stox
	name = "Sleeping pill (15u)"
	cases = list("снотворная таблетка (15 юн.)", "снотворной таблетки (15 юн.)", "снотворной таблетке (15 юн.)", "снотворную таблетку (15 юн.)", "снотворной таблеткой (15 юн.)", "снотворной таблетке (15 юн.)")
	gender = FEMALE
	desc = "Обычно используется для лечения бессонницы."
	icon_state = "pill8"

/obj/item/weapon/reagent_containers/pill/stox/atom_init()
	. = ..()
	reagents.add_reagent("stoxin", 15)

/obj/item/weapon/reagent_containers/pill/kelotane
	name = "Kelotane pill (15u)"
	cases = list("таблетка келотана (15 юн.)", "таблетки келотана (15 юн.)", "таблетке келотана (15 юн.)", "таблетку келотана (15 юн.)", "таблеткой келотана (15 юн.)", "таблетке келотана (15 юн.)")
	gender = FEMALE
	desc = "Используется для лечения ожогов."
	icon_state = "pill11"

/obj/item/weapon/reagent_containers/pill/kelotane/atom_init()
	. = ..()
	reagents.add_reagent("kelotane", 15)

/obj/item/weapon/reagent_containers/pill/paracetamol
	name = "Paracetamol pill (15u)"
	cases = list("таблетка парацетамола (15 юн.)", "таблетки парацетамола (15 юн.)", "таблетке парацетамола (15 юн.)", "таблетку парацетамола (15 юн.)", "таблеткой парацетамола (15 юн.)", "таблетке парацетамола (15 юн.)")
	gender = FEMALE
	desc = "Тайленол! Обезболивающее на все времена. Жевательная!"
	icon_state = "pill8"

/obj/item/weapon/reagent_containers/pill/paracetamol/atom_init()
	. = ..()
	reagents.add_reagent("paracetamol", 15)

/obj/item/weapon/reagent_containers/pill/tramadol
	name = "Tramadol pill (15u)"
	cases = list("таблетка трамадола (15 юн.)", "таблетки трамадола (15 юн.)", "таблетке трамадола (15 юн.)", "таблетку трамадола (15 юн.)", "таблеткой трамадола (15 юн.)", "таблетке трамадола (15 юн.)")
	gender = FEMALE
	desc = "Простое обезболивающее."
	icon_state = "pill8"

/obj/item/weapon/reagent_containers/pill/tramadol/atom_init()
	. = ..()
	reagents.add_reagent("tramadol", 15)

/obj/item/weapon/reagent_containers/pill/methylphenidate
	name = "Methylphenidate pill (15u)"
	cases = list("таблетка метилфенидата (15 юн.)", "таблетки метилфенидата (15 юн.)", "таблетке метилфенидата (15 юн.)", "таблетку метилфенидата (15 юн.)", "таблеткой метилфенидата (15 юн.)", "таблетке метилфенидата (15 юн.)")
	gender = FEMALE
	desc = "Улучшает способность концентрироваться."
	icon_state = "pill8"

/obj/item/weapon/reagent_containers/pill/methylphenidate/atom_init()
	. = ..()
	reagents.add_reagent("methylphenidate", 15)

/obj/item/weapon/reagent_containers/pill/citalopram
	name = "Citalopram pill (15u)"
	cases = list("таблетка циталопрама (15 юн.)", "таблетки циталопрама (15 юн.)", "таблетке циталопрама (15 юн.)", "таблетку циталопрама (15 юн.)", "таблеткой циталопрама (15 юн.)", "таблетке циталопрама (15 юн.)")
	gender = FEMALE
	desc = "Лёгкий антидепрессант."
	icon_state = "pill8"

/obj/item/weapon/reagent_containers/pill/citalopram/atom_init()
	. = ..()
	reagents.add_reagent("citalopram", 15)

/obj/item/weapon/reagent_containers/pill/paroxetine
	name = "Paroxetine (10u)"
	cases = list("пароксетин (10 юн.)", "пароксетина (10 юн.)", "пароксетину (10 юн.)", "пароксетин (10 юн.)", "пароксетином (10 юн.)", "пароксетине (10 юн.)")
	gender = MALE
	desc = "Прежде чем пустить пулю в лоб — попробуйте проглотить это!"
	icon_state = "pill4"

/obj/item/weapon/reagent_containers/pill/paroxetine/atom_init()
	. = ..()
	reagents.add_reagent("paroxetine", 10)

/obj/item/weapon/reagent_containers/pill/inaprovaline
	name = "Inaprovaline pill (30u)"
	cases = list("таблетка инапровалина (30 юн.)", "таблетки инапровалина (30 юн.)", "таблетке инапровалина (30 юн.)", "таблетку инапровалина (30 юн.)", "таблеткой инапровалина (30 юн.)", "таблетке инапровалина (30 юн.)")
	gender = FEMALE
	desc = "Используется для стабилизации пациентов."
	icon_state = "pill20"

/obj/item/weapon/reagent_containers/pill/inaprovaline/atom_init()
	. = ..()
	reagents.add_reagent("inaprovaline", 30)

/obj/item/weapon/reagent_containers/pill/dexalin
	name = "Dexalin pill (15u)"
	cases = list("таблетка дексалина (15 юн.)", "таблетки дексалина (15 юн.)", "таблетке дексалина (15 юн.)", "таблетку дексалина (15 юн.)", "таблеткой дексалина (15 юн.)", "таблетке дексалина (15 юн.)")
	gender = FEMALE
	desc = "Используется при кислородном голодании."
	icon_state = "pill16"

/obj/item/weapon/reagent_containers/pill/dexalin/atom_init()
	. = ..()
	reagents.add_reagent("dexalin", 15)

/obj/item/weapon/reagent_containers/pill/dexalin_plus
	name = "Dexalin plus pill (10u)"
	cases = list("таблетка дексалина плюс (10 юн.)", "таблетки дексалина плюс (10 юн.)", "таблетке дексалина плюс (10 юн.)", "таблетку дексалина плюс (10 юн.)", "таблеткой дексалина плюс (10 юн.)", "таблетке дексалина плюс (10 юн.)")
	gender = FEMALE
	desc = "Используется при тяжёлом кислородном голодании."
	icon_state = "pill16"

/obj/item/weapon/reagent_containers/pill/dexalin_plus/atom_init()
	. = ..()
	reagents.add_reagent("dexalinp", 10)

/obj/item/weapon/reagent_containers/pill/bicaridine
	name = "Bicaridine pill (20u)"
	cases = list("таблетка бикаридина (20 юн.)", "таблетки бикаридина (20 юн.)", "таблетке бикаридина (20 юн.)", "таблетку бикаридина (20 юн.)", "таблеткой бикаридина (20 юн.)", "таблетке бикаридина (20 юн.)")
	gender = FEMALE
	desc = "Используется для лечения механических повреждений."
	icon_state = "pill18"

/obj/item/weapon/reagent_containers/pill/bicaridine/atom_init()
	. = ..()
	reagents.add_reagent("bicaridine", 20)

/obj/item/weapon/reagent_containers/pill/happy
	name = "Happy pill"
	cases = list("таблетка счастья", "таблетки счастья", "таблетке счастья", "таблетку счастья", "таблеткой счастья", "таблетке счастья")
	gender = FEMALE
	desc = "Счастье, радость, веселье!"
	icon_state = "pill18"

/obj/item/weapon/reagent_containers/pill/happy/atom_init()
	. = ..()
	reagents.add_reagent("space_drugs", 15)
	reagents.add_reagent("sugar", 15)

/obj/item/weapon/reagent_containers/pill/zoom
	name = "Zoom pill"
	cases = list("таблетка «Зум»", "таблетки «Зум»", "таблетке «Зум»", "таблетку «Зум»", "таблеткой «Зум»", "таблетке «Зум»")
	gender = FEMALE
	desc = "Зуууум!"
	icon_state = "pill18"

/obj/item/weapon/reagent_containers/pill/zoom/atom_init()
	. = ..()
	reagents.add_reagent("impedrezene", 10)
	reagents.add_reagent("tramadol", 10)
	reagents.add_reagent("stimulants",5)
	reagents.add_reagent("toxin", 5)

/obj/item/weapon/reagent_containers/pill/hallucination_pills
	name = "Hallucination pills"
	cases = list("галлюциногенные таблетки", "галлюциногенных таблеток", "галлюциногенным таблеткам", "галлюциногенные таблетки", "галлюциногенными таблетками", "галлюциногенных таблетках")
	gender = PLURAL
	desc = "Ахаха, ого!"
	icon_state = "pill9"

/obj/item/weapon/reagent_containers/pill/hallucination_pills/atom_init()
	. = ..()
	reagents.add_reagent("mindbreaker", 15)

/obj/item/weapon/reagent_containers/pill/lipozine
	name = "Lipozine (15u)"
	cases = list("липозин (15 юн.)", "липозина (15 юн.)", "липозину (15 юн.)", "липозин (15 юн.)", "липозином (15 юн.)", "липозине (15 юн.)")
	gender = MALE
	desc = "Когда перепутал с маффином."
	icon_state = "pill18"

/obj/item/weapon/reagent_containers/pill/lipozine/atom_init()
	. = ..()
	reagents.add_reagent("lipozine", 15)

/obj/item/weapon/reagent_containers/pill/spaceacillin
	name = "Spaceacillin (10u)"
	cases = list("спейсациллин (10 юн.)", "спейсациллина (10 юн.)", "спейсациллину (10 юн.)", "спейсациллин (10 юн.)", "спейсациллином (10 юн.)", "спейсациллине (10 юн.)")
	gender = MALE
	desc = "Содержит противовирусные вещества."
	icon_state = "pill3"

/obj/item/weapon/reagent_containers/pill/spaceacillin/atom_init()
	. = ..()
	reagents.add_reagent("spaceacillin", 15)

/obj/item/weapon/reagent_containers/pill/hyronalin
	name = "Hyronalin (7u)"
	cases = list("гироналин (7 юн.)", "гироналина (7 юн.)", "гироналину (7 юн.)", "гироналин (7 юн.)", "гироналином (7 юн.)", "гироналине (7 юн.)")
	gender = MALE
	desc = "Используется для лечения лучевой болезни."
	icon_state = "pill1"
/obj/item/weapon/reagent_containers/pill/hyronalin/atom_init()
	. = ..()
	reagents.add_reagent("hyronalin", 7)

/obj/item/weapon/reagent_containers/pill/antirad
	name = "AntiRad"
	cases = list("АнтиРад", "АнтиРада", "АнтиРаду", "АнтиРад", "АнтиРадом", "АнтиРаде")
	gender = MALE
	desc = "Используется для лечения лучевой болезни."
	icon_state = "yellow"
/obj/item/weapon/reagent_containers/pill/antirad/atom_init()
	. = ..()
	reagents.add_reagent("hyronalin", 5)
	reagents.add_reagent("anti_toxin", 10)

/obj/item/weapon/reagent_containers/pill/adminordrazine
	name = "AB-X-7921 compound pill"
	cases = list("таблетка соединения AB-X-7921", "таблетки соединения AB-X-7921", "таблетке соединения AB-X-7921", "таблетку соединения AB-X-7921", "таблеткой соединения AB-X-7921", "таблетке соединения AB-X-7921")
	gender = FEMALE
	desc = "Экспериментальный химический препарат, предположительно полностью исцеляющий человека от любых повреждений при приёме."
	icon_state = "pillA"

/obj/item/weapon/reagent_containers/pill/adminordrazine/atom_init()
	. = ..()
	reagents.add_reagent("adminordrazine", 1)
