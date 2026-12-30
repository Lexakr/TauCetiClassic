/obj/item/clothing/accessory
	name = "tie"
	cases = list("галстук", "галстука", "галстуку", "галстук", "галстуком", "галстуке")
	gender = MALE
	desc = "Галстук из неошёлка на клипсе."
	icon = 'icons/obj/clothing/accessory.dmi'
	icon_state = "bluetie"
	slot_flags = SLOT_FLAGS_TIE
	w_class = SIZE_TINY

	var/slot = "decor"
	var/obj/item/clothing/has_suit = null // the suit the accessory may be attached to
	var/image/inv_overlay = null                // overlay used when attached to clothing.
	var/layer_priority = 0                      // so things such as medals won't be drawn under webbings or holsters on mob, still problem with inside inventory.

/obj/item/clothing/accessory/atom_init()
	. = ..()
	inv_overlay = image("icon" = 'icons/obj/clothing/accessory_overlay.dmi', "icon_state" = icon_state)
	inv_overlay.appearance_flags = RESET_COLOR // don't tint with the clothing's color (e.g. polychromic jumpsuits)

//when user attached an accessory to S
/obj/item/clothing/accessory/proc/on_attached(obj/item/clothing/S, mob/user, silent)
	if(!istype(S))
		return
	has_suit = S
	loc = has_suit
	has_suit.add_overlay(inv_overlay)

	if(!silent)
		to_chat(user, "<span class='notice'>You attach [src] to [has_suit].</span>")
	add_fingerprint(user)

/obj/item/clothing/accessory/proc/on_removed(mob/user)
	if(!has_suit)
		return
	has_suit.cut_overlay(inv_overlay)
	has_suit = null
	usr.put_in_hands(src)
	add_fingerprint(user)

/obj/item/clothing/accessory/attack_hand(mob/user)
	if(has_suit)
		has_suit.remove_accessory(user)
		return // we aren't an object on the ground so don't call parent
	..()

/obj/item/clothing/accessory/attackby(obj/item/I, mob/user, params)
	if(attack_accessory(I, user, params))
		return
	return ..()

/// Return TRUE if accessory should block attackby.
/obj/item/clothing/accessory/proc/attack_accessory(obj/item/I, mob/user, params)
	return FALSE

/obj/item/clothing/accessory/tie
	layer_priority = 0.1
	slot_flags = SLOT_FLAGS_NECK | SLOT_FLAGS_TIE

/obj/item/clothing/accessory/tie/blue
	name = "blue tie"
	cases = list("синий галстук", "синего галстука", "синему галстуку", "синий галстук", "синим галстуком", "синем галстуке")
	gender = MALE
	icon_state = "bluetie"

/obj/item/clothing/accessory/tie/red
	name = "red tie"
	cases = list("красный галстук", "красного галстука", "красному галстуку", "красный галстук", "красным галстуком", "красном галстуке")
	gender = MALE
	icon_state = "redtie"

/obj/item/clothing/accessory/tie/black
	name = "black tie"
	cases = list("чёрный галстук", "чёрного галстука", "чёрному галстуку", "чёрный галстук", "чёрным галстуком", "чёрном галстуке")
	gender = MALE
	icon_state = "blacktie"

/obj/item/clothing/accessory/tie/horrible
	name = "horrible tie"
	cases = list("ужасный галстук", "ужасного галстука", "ужасному галстуку", "ужасный галстук", "ужасным галстуком", "ужасном галстуке")
	gender = MALE
	desc = "Галстук из неошёлка на клипсе. Этот — просто отвратителен."
	icon_state = "horribletie"

/obj/item/clothing/accessory/tie/waistcoat
	name = "waistcoat"
	cases = list("жилет", "жилета", "жилету", "жилет", "жилетом", "жилете")
	gender = MALE
	desc = "Для изысканного, убийственного веселья."
	icon_state = "waistcoat"
	slot_flags = SLOT_FLAGS_TIE

/obj/item/clothing/accessory/stethoscope
	name = "stethoscope"
	cases = list("стетоскоп", "стетоскопа", "стетоскопу", "стетоскоп", "стетоскопом", "стетоскопе")
	gender = MALE
	desc = "Устаревший медицинский прибор для прослушивания звуков человеческого тела. А ещё он придаёт вам вид человека, который понимает, что делает."
	icon_state = "stethoscope"
	layer_priority = 0.1
	m_amt = 150
	g_amt = 20

/obj/item/clothing/accessory/stethoscope/attack(mob/living/carbon/human/M, mob/living/user)
	if(ishuman(M) && isliving(user))
		var/obj/item/organ/internal/heart/H = M.organs_by_name[O_HEART]
		if(user.a_intent == INTENT_HELP)
			var/target_zone = parse_zone(user.get_targetzone())
			if(target_zone)
				var/their = "their"
				switch(M.gender)
					if(MALE)	their = "his"
					if(FEMALE)	their = "her"
				if(M == user)
					their = "your"
				user.visible_message("<span class='notice'>[user] places [src] against [M]'s [target_zone] and starts listen attentively.</span>",
									"<span class='notice'>You place [src] against [their] [target_zone] and start to listen attentively.</span>")
				if(M.stat != DEAD && !(M.status_flags & FAKEDEATH))
					if(target_zone == BP_CHEST)
						if(H)
							if(H.heart_status == HEART_FIBR)
								user.playsound_local(null, 'sound/machines/cardio/pulse_fibrillation.ogg', VOL_EFFECTS_MASTER, vary = FALSE)
							else if(H.heart_status == HEART_NORMAL)
								user.playsound_local(null, 'sound/machines/cardio/pulse.ogg', VOL_EFFECTS_MASTER, vary = FALSE)
						var/obj/item/organ/internal/lungs/L = M.organs_by_name[O_LUNGS]
						if(L)
							if(L.is_bruised())
								user.playsound_local(null, 'sound/machines/cardio/wheezes.ogg', VOL_EFFECTS_MASTER, vary = FALSE)
							else if(L.germ_level > INFECTION_LEVEL_ONE)
								user.playsound_local(null, 'sound/machines/cardio/crackles.ogg', VOL_EFFECTS_MASTER, vary = FALSE)
							else
								user.playsound_local(null, 'sound/machines/cardio/normal.ogg', VOL_EFFECTS_MASTER, vary = FALSE)
				if(do_after(user, 25, target = M) && src)
					var/pulse_status = "pulse"
					var/pulse_strength = "hear a weak"
					var/chest_inspected = FALSE

					if(M.stat == DEAD || (M.status_flags & FAKEDEATH) || H.heart_status == HEART_FAILURE)
						pulse_strength = "cannot hear"
						pulse_status = "anything"
					else
						switch(target_zone)
							if(BP_CHEST)
								pulse_status = "pulse"
								if(H.heart_status == HEART_NORMAL && M.getOxyLoss() < 50)
									pulse_strength = "hear a healthy"
								else if(H.heart_status == HEART_FIBR)
									pulse_strength = "hear an odd pulse"
								var/obj/item/organ/internal/lungs/L = M.organs_by_name[O_LUNGS]
								if(L)
									if(L.is_bruised())
										chest_inspected = "<span class='warning'>You can hear noises and wheezing, \the [M]'s [L.name] may be bruised!</span>"
									else if(L.germ_level > INFECTION_LEVEL_ONE)
										chest_inspected = "<span class='warning'>\The [M]'s [L.name] sound like he got respitory tract infection!</span>"
									else
										chest_inspected = "<span class='notice'>\The [M]'s [L.name] sound normal.</span>"
								else
									chest_inspected = "<span class='notice'>You don't hear [M] breathing.</span>"
							if(O_EYES, O_MOUTH)
								pulse_strength = "cannot hear"
								pulse_status = "anything"
					if(!M.pulse)
						pulse_strength = "cannot hear"
						pulse_status = "anything"
					user.visible_message("<span class='notice'>[user] ends up listening to [M]'s [target_zone].</span>",
										"<span class='notice'>You finish listening to [M]'s [target_zone].</span>")
					if(!chest_inspected)
						to_chat(user, "<span class='notice'> You [pulse_strength] [pulse_status].</span>")
					else if(pulse_strength == "hear a healthy")
						to_chat(user, "<span class='notice'> You [pulse_strength] [pulse_status].</span> [chest_inspected]")
					else
						to_chat(user, "<span class='warning'> You [pulse_strength] [pulse_status].</span> [chest_inspected]")
				return
	return ..(M, user)

/obj/item/clothing/accessory/bronze_cross
	name = "bronze cross"
	cases = list("бронзовый крестик", "бронзового крестика", "бронзовому крестику", "бронзовый крестик", "бронзовым крестиком", "бронзовом крестике")
	gender = MALE
	desc = "Маленький бронзовый крестик для ношения под одеждой."
	icon_state = "bronze_cross"
	slot_flags = SLOT_FLAGS_NECK | SLOT_FLAGS_TIE

/obj/item/clothing/accessory/metal_cross
	name = "metal cross"
	cases = list("металлический крестик", "металлического крестика", "металлическому крестику", "металлический крестик", "металлическим крестиком", "металлическом крестике")
	gender = MALE
	desc = "Маленький металлический крестик для ношения под одеждой."
	icon_state = "metal_cross"
	slot_flags = SLOT_FLAGS_NECK | SLOT_FLAGS_TIE

//Medals
/datum/medal
	// string, anything
	var/key
	// string, anything
	var/target_name
	// string, anything
	var/medal_name
	// string, anything
	var/parent_name // person who awarded medal
	//string, anything
	var/reason
	//object, icons
	var/image //icon of medal

/datum/medal/New(key, target_name, medal_name, parent_name, reason, image)
	..()
	src.key = key
	src.target_name = target_name
	src.medal_name = medal_name
	src.parent_name = parent_name
	src.reason = reason
	src.image = image

/obj/item/clothing/accessory/medal
	name = "bronze medal"
	cases = list("бронзовая медаль", "бронзовой медали", "бронзовой медали", "бронзовую медаль", "бронзовой медалью", "бронзовой медали")
	gender = FEMALE
	desc = "Бронзовая медаль."
	icon_state = "bronze"
	layer_priority = 0.1
	m_amt = 1000
	var/medaltype = "medal" //Sprite used for medalbox
	var/commended = FALSE

//Pinning medals on people
/obj/item/clothing/accessory/medal/attack(mob/living/M, mob/living/user, def_zone)
	if(ishuman(M) && user.a_intent != INTENT_HARM)
		var/mob/living/carbon/human/H = M
		var/obj/item/wearing = H.w_uniform

		if(!wearing || H.wear_suit?.flags_inv & HIDEJUMPSUIT) //Check if the jumpsuit is covered
			wearing = H.wear_suit

		if(!wearing || !istype(wearing, /obj/item/clothing))
			to_chat(user, "<span class='warning'>You can't pin a medal to [H].</span>")
			return
		var/obj/item/clothing/C = wearing

		var/delay = 20
		if(user == H)
			delay = 0
		else
			user.visible_message("<span class='notice'>[user] is trying to pin [src] on [H]'s chest.</span>", \
				"<span class='notice'>You try to pin [src] on [H]'s chest.</span>")
		var/input
		var/awarded_name
		if(!commended && user != H)
			awarded_name = sanitize(input(user, "Name of awarded person?", "Name", H.name) as null|text, MAX_LNAME_LEN)
			input = sanitize(input(user, "Reason for this commendation? Describe their accomplishments", "Commendation") as null|text, MAX_MEDAL_REASON_LEN)
		if(do_after(user, delay, target = H))
			C.attach_accessory(src, user)
			if(user != H)
				user.visible_message("<span class='notice'>[user] pins \the [src] on [H]'s chest.</span>", \
					"<span class='notice'>You pin \the [src] on [H]'s chest.</span>")
				if(input)
					commended = TRUE
					desc += "<br>Надпись гласит: [input] — [user.real_name]"
					log_game("<b>[key_name(H)]</b> was given the following commendation by <b>[key_name(user)]</b>: [input]")
					message_admins("<b>[key_name_admin(H)]</b> was given the following commendation by <b>[key_name_admin(user)]</b>: [input]")
					if(awarded_name)
						var/parent_name = sanitize(user.name)
						var/datum/medal/medal = new(H.key, awarded_name, name, parent_name, input, image(icon, icon_state))
						SSticker.medal_list.Add(medal)
						SSStatistics.add_medal(H.key, awarded_name, name, parent_name, input)
		return

	..()

/obj/item/clothing/accessory/medal/conduct
	name = "distinguished conduct medal"
	cases = list("медаль за безупречную службу", "медали за безупречную службу", "медали за безупречную службу", "медаль за безупречную службу", "медалью за безупречную службу", "медали за безупречную службу")
	gender = FEMALE
	desc = "Бронзовая медаль за безупречную службу. Хотя это и большая честь, она является самой базовой наградой НаноТрейзен. Часто вручается капитаном членам экипажа."

/obj/item/clothing/accessory/medal/bronze_heart
	name = "bronze heart medal"
	cases = list("медаль «Бронзовое сердце»", "медали «Бронзовое сердце»", "медали «Бронзовое сердце»", "медаль «Бронзовое сердце»", "медалью «Бронзовое сердце»", "медали «Бронзовое сердце»")
	gender = FEMALE
	desc = "Бронзовая медаль в форме сердца, вручаемая за самопожертвование. Часто присуждается посмертно или за тяжёлые ранения при исполнении долга."
	icon_state = "bronze_heart"

/obj/item/clothing/accessory/medal/cargo
	name = "\"cargo tech of the shift\" award"
	cases = list("награда «Грузчик смены»", "награды «Грузчик смены»", "награде «Грузчик смены»", "награду «Грузчик смены»", "наградой «Грузчик смены»", "награде «Грузчик смены»")
	gender = FEMALE
	desc = "Награда, присуждаемая лишь тем грузчикам, которые проявили преданность своему делу в лучших традициях Каргонии."
	icon_state = "ribbon_cargo"

/obj/item/clothing/accessory/medal/silver
	name = "silver medal"
	cases = list("серебряная медаль", "серебряной медали", "серебряной медали", "серебряную медаль", "серебряной медалью", "серебряной медали")
	gender = FEMALE
	desc = "Серебряная медаль."
	icon_state = "silver"
	medaltype = "medal-silver"
	m_amt = 0

/obj/item/clothing/accessory/medal/silver/valor
	name = "medal of valor"
	cases = list("медаль за отвагу", "медали за отвагу", "медали за отвагу", "медаль за отвагу", "медалью за отвагу", "медали за отвагу")
	gender = FEMALE
	desc = "Серебряная медаль, вручаемая за проявление исключительной отваги."

/obj/item/clothing/accessory/medal/silver/security
	name = "robust security award"
	cases = list("награда за стойкую службу безопасности", "награды за стойкую службу безопасности", "награде за стойкую службу безопасности", "награду за стойкую службу безопасности", "наградой за стойкую службу безопасности", "награде за стойкую службу безопасности")
	gender = FEMALE
	desc = "Награда за выдающийся бой и самопожертвование при защите коммерческих интересов НаноТрейзен. Часто вручается сотрудникам службы безопасности."

/obj/item/clothing/accessory/medal/silver/excellence
	name = "\proper the head of personnel award for outstanding achievement in the field of excellence"
	cases = list("награда главы персонала за выдающиеся достижения в области превосходства", "награды главы персонала за выдающиеся достижения в области превосходства", "награде главы персонала за выдающиеся достижения в области превосходства", "награду главы персонала за выдающиеся достижения в области превосходства", "наградой главы персонала за выдающиеся достижения в области превосходства", "награде главы персонала за выдающиеся достижения в области превосходства")
	gender = FEMALE
	desc = "Словарь НаноТрейзен определяет превосходство как «качество или состояние быть превосходным». Эта награда вручается тем редким членам экипажа, кто соответствует этому определению."

/obj/item/clothing/accessory/medal/silver/med_medal
	name = "exemplary performance medal"
	cases = list("медаль за образцовую работу", "медали за образцовую работу", "медали за образцовую работу", "медаль за образцовую работу", "медалью за образцовую работу", "медали за образцовую работу")
	gender = FEMALE
	desc = "Медаль, вручаемая тем, кто проявил образцовое поведение, результативность и инициативу в медицинском отделе."
	icon_state = "med_medal"

/obj/item/clothing/accessory/medal/silver/med_medal2
	name = "excellence in medicine medal"
	cases = list("медаль за превосходство в медицине", "медали за превосходство в медицине", "медали за превосходство в медицине", "медаль за превосходство в медицине", "медалью за превосходство в медицине", "медали за превосходство в медицине")
	gender = FEMALE
	desc = "Медаль, вручаемая тем, кто продемонстрировал легендарную результативность, компетентность и инициативу сверх всяких ожиданий в медицинском отделе."
	icon_state = "med_medal2"

/obj/item/clothing/accessory/medal/gold
	name = "gold medal"
	cases = list("золотая медаль", "золотой медали", "золотой медали", "золотую медаль", "золотой медалью", "золотой медали")
	gender = FEMALE
	desc = "Престижная золотая медаль."
	icon_state = "gold"
	medaltype = "medal-gold"
	m_amt = 0
	unacidable = TRUE

/obj/item/clothing/accessory/medal/gold/captain
	name = "medal of captaincy"
	cases = list("медаль капитанства", "медали капитанства", "медали капитанства", "медаль капитанства", "медалью капитанства", "медали капитанства")
	gender = FEMALE
	desc = "Золотая медаль, вручаемая исключительно тем, кто получил звание капитана. Олицетворяет ответственность капитана перед НаноТрейзен и его неоспоримую власть над экипажем."

/obj/item/clothing/accessory/medal/gold/heroism
	name = "medal of exceptional heroism"
	cases = list("медаль за исключительный героизм", "медали за исключительный героизм", "медали за исключительный героизм", "медаль за исключительный героизм", "медалью за исключительный героизм", "медали за исключительный героизм")
	gender = FEMALE
	desc = "Крайне редкая золотая медаль, вручаемая только Центкомом. Получение такой медали — высшая честь, поэтому их существует совсем немного. Почти никогда не вручается никому, кроме командиров."

/obj/item/clothing/accessory/medal/gold/bureaucracy
	name = "\improper Excellence in Bureaucracy Medal"
	cases = list("медаль за выдающуюся бюрократию", "медали за выдающуюся бюрократию", "медали за выдающуюся бюрократию", "медаль за выдающуюся бюрократию", "медалью за выдающуюся бюрократию", "медали за выдающуюся бюрократию")
	gender = FEMALE
	desc = "Вручается за образцовые управленческие услуги, оказанные по контракту с НаноТрейзен."
	icon_state = "medal_paperwork"

/obj/item/clothing/accessory/medal/gold/nanotrasen
	name = "NanoTrasen Exclusive award"
	cases = list("эксклюзивная награда НаноТрейзен", "эксклюзивной награды НаноТрейзен", "эксклюзивной награде НаноТрейзен", "эксклюзивную награду НаноТрейзен", "эксклюзивной наградой НаноТрейзен", "эксклюзивной награде НаноТрейзен")
	gender = FEMALE
	desc = "Самая редкая золотая медаль, вручаемая лишь высшими офицерами НаноТрейзен. Особых инструкций по её получению нет, ведь раньше её никто не удостаивался. Если вы её получили, вы, скорее всего, самый полезный человек в НаноТрейзен."
	icon_state = "gold_nt"

/obj/item/clothing/accessory/medal/plasma
	name = "plasma medal"
	cases = list("фороновая медаль", "фороновой медали", "фороновой медали", "фороновую медаль", "фороновой медалью", "фороновой медали")
	gender = FEMALE
	desc = "Эксцентричная медаль из форона."
	icon_state = "plasma"
	medaltype = "medal-plasma"

/obj/item/clothing/accessory/medal/plasma/nobel_science
	name = "nobel sciences award"
	cases = list("нобелевская премия по науке", "нобелевской премии по науке", "нобелевской премии по науке", "нобелевскую премию по науке", "нобелевской премией по науке", "нобелевской премии по науке")
	gender = FEMALE
	desc = "Фороновая медаль, отмечающая значительный вклад в науку или инженерию."

/*
	Holobadges are worn on the belt or neck, and can be used to show that the holder is an authorized
	Security agent - the user details can be imprinted on the badge with a Security-access ID card,
	or they can be emagged to accept any ID for use in disguises.
*/

/obj/item/clothing/accessory/holobadge
	name = "holobadge"
	cases = list("голозначок", "голозначка", "голозначку", "голозначок", "голозначком", "голозначке")
	gender = MALE
	desc = "Этот светящийся синий значок обозначает, что его владелец — ЗАКОН. Также оснащён встроенной камерой."
	icon_state = "holobadge"
	slot_flags = SLOT_FLAGS_BELT | SLOT_FLAGS_TIE

	var/emagged = FALSE // Emagging removes Sec check.
	var/stored_name = null
	var/obj/machinery/camera/camera

/obj/item/clothing/accessory/holobadge/cord
	icon_state = "holobadge-cord"
	slot_flags = SLOT_FLAGS_NECK | SLOT_FLAGS_TIE

/obj/item/clothing/accessory/holobadge/attack_self(mob/user)
	if(!stored_name)
		to_chat(user, "Waving around a badge before swiping an ID would be pretty pointless.")
		return
	if(isliving(user))
		user.visible_message(
			"<span class='warning'>[user] displays their NanoTrasen Internal Security Legal Authorization Badge.\nIt reads: [stored_name], NT Security.</span>",
			"<span class='warning'>You display your NanoTrasen Internal Security Legal Authorization Badge.\nIt reads: [stored_name], NT Security.</span>")

/obj/item/clothing/accessory/holobadge/attack_accessory(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/weapon/card/id) || istype(I, /obj/item/device/pda))
		var/obj/item/weapon/card/id/id_card = null
		user.SetNextMove(CLICK_CD_INTERACT)

		if(istype(I, /obj/item/weapon/card/id))
			id_card = I
		else
			var/obj/item/device/pda/pda = I
			id_card = pda.id

		if((access_security in id_card.access) || emagged)
			to_chat(user, "You imprint your ID details onto the badge.")
			stored_name = id_card.registered_name
			name = "holobadge ([stored_name])"
			set_ru_cases(list("голозначок ([stored_name])", "голозначка ([stored_name])", "голозначку ([stored_name])", "голозначок ([stored_name])", "голозначком ([stored_name])", "голозначке ([stored_name])"))
			desc = "Этот светящийся синий значок обозначает, что [stored_name] — ЗАКОН. Также оснащён встроенной камерой."

			if(stored_name && !camera)
				camera = new /obj/machinery/camera(src)
				camera.name = "bodycam"
				camera.replace_networks(list("SECURITY UNIT"))
				cameranet.removeCamera(camera)
				camera.status = FALSE
				if(has_suit)
					camera.status = TRUE
					to_chat(user, "<span class='notice'>[bicon(src)]Camera activated.</span>")
			to_chat(user, "<span class='notice'>User registered as [stored_name].</span>")
			if(camera)
				camera.c_tag = "[stored_name] #[rand(999)]"
		else
			to_chat(user, "[src] rejects your insufficient access rights.")
		return TRUE
	return FALSE

/obj/item/clothing/accessory/holobadge/attack(mob/living/carbon/human/M, mob/living/user)
	if(isliving(user))
		user.visible_message(
			"<span class='warning'>[user] invades [M]'s personal space, thrusting [src] into their face insistently.</span>",
			"<span class='warning'>You invade [M]'s personal space, thrusting [src] into their face insistently. You are the law.</span>")

/obj/item/clothing/accessory/holobadge/emag_act(mob/user)
	if(emagged)
		to_chat(user, "<span class='warning'>[src] is already cracked.</span>")
		return FALSE
	emagged = TRUE
	to_chat(user, "<span class='warning'>You swipe card and crack the holobadge security checks.</span>")
	if(camera)
		camera.status = FALSE
	return TRUE

/obj/item/clothing/accessory/holobadge/on_attached(obj/item/clothing/S, mob/user, silent)
	..()
	if(camera && !emagged)
		camera.status = TRUE
		to_chat(user, "<span class='notice'>[bicon(src)]Camera activated.</span>")

/obj/item/clothing/accessory/holobadge/on_removed(mob/user)
	..()
	if(camera && !emagged)
		camera.status = FALSE
		to_chat(user, "<span class='notice'>[bicon(src)]Camera deactivated.</span>")

/obj/item/clothing/accessory/holobadge/emp_act(severity)
	if(camera)
		camera.emp_act(1)


/obj/item/clothing/accessory/newbiebadge
	name = "newbie badge"
	cases = list("бейдж новичка", "бейджа новичка", "бейджу новичка", "бейдж новичка", "бейджем новичка", "бейдже новичка")
	gender = MALE
	desc = "Бейджик с надписью: \"Я здесь новенький!\"."
	icon_state = "newbieBadge"
	item_state_world = "newbieBadge_world"
	slot_flags = SLOT_FLAGS_NECK | SLOT_FLAGS_TIE

	item_action_types = list(/datum/action/item_action/hands_free/showBadge)

/obj/item/clothing/accessory/newbiebadge/attack(mob/living/carbon/human/M, mob/living/user)
	if(isliving(user))
		user.visible_message(
			"<span class='warning'>[user] invades [M]'s personal space, thrusting [src] into their face insistently.</span>",
			"<span class='warning'>You invade [M]'s personal space, thrusting [src] into their face insistently.</span>")

/obj/item/clothing/accessory/newbiebadge/attack_self(mob/user)
	if(isliving(user))
		user.visible_message(
			"<span class='warning'>[user] показывает свой бейдж NanoTrasen Employee Adaptation Program.\nС надписью: \"Я здесь новенький!\".</span>",
			"<span class='warning'>Вы показываете свой бейдж NanoTrasen Employee Adaptation Program.\nС надписью: \"Я здесь новенький!\".</span>")

/datum/action/item_action/hands_free/showBadge
	name = "Show Badge"

/datum/action/item_action/hands_free/showBadge/Activate()
	usr.visible_message(
		"<span class='warning'>[usr] показывает свой бейдж NanoTrasen Employee Adaptation Program.\nС надписью: \"Я здесь новенький!\".</span>",
		"<span class='warning'>Вы показываете свой бейдж NanoTrasen Employee Adaptation Program.\nС надписью: \"Я здесь новенький!\".</span>")
