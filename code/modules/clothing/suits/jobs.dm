/*
 * Job related
 */

//Botonist
/obj/item/clothing/suit/apron
	name = "apron"
	cases = list("фартук", "фартука", "фартуку", "фартук", "фартуком", "фартуке")
	gender = MALE
	desc = "Простой синий фартук."
	icon_state = "apron"
	item_state = "overalls"
	blood_overlay_type = "armor"
	body_parts_covered = 0
	allowed = list (/obj/item/weapon/reagent_containers/spray/plantbgone,/obj/item/device/plant_analyzer,/obj/item/seeds,/obj/item/nutrient,/obj/item/weapon/minihoe)

//Captain
/obj/item/clothing/suit/captunic
	name = "captain's parade tunic"
	cases = list("парадный китель капитана", "парадного кителя капитана", "парадному кителю капитана", "парадный китель капитана", "парадным кителем капитана", "парадном кителе капитана")
	gender = MALE
	desc = "Парадный китель капитана, подчёркивающий его статус. Также имеет крепление для бронепластины."
	icon_state = "captunic"
	item_state = "bio_suit"
	valid_accessory_slots = list("armband", "decor", "armor")
	restricted_accessory_slots = list("armband", "armor")
	body_parts_covered = UPPER_TORSO|ARMS
	flags_inv = HIDEJUMPSUIT

/obj/item/clothing/suit/captunic/capjacket
	name = "captain's uniform jacket"
	cases = list("повседневный китель капитана", "повседневного кителя капитана", "повседневному кителю капитана", "повседневный китель капитана", "повседневным кителем капитана", "повседневном кителе капитана")
	gender = MALE
	desc = "Менее официальный китель для повседневного ношения капитаном. Также имеет крепление для бронепластины."
	icon_state = "capjacket"

//Chaplain
/obj/item/clothing/suit/chaplain_hoodie
	name = "chaplain hoodie"
	cases = list("ряса священника", "рясы священника", "рясе священника", "рясу священника", "рясой священника", "рясе священника")
	gender = FEMALE
	desc = "Эта ряса всем своим видом велит вам «молчать»!"
	icon_state = "chaplain_hoodie"
	item_state = "chaplain_hoodie"
	body_parts_covered = UPPER_TORSO|ARMS

/obj/item/clothing/suit/hooded/skhima
	name = "Skhima Suit"
	cases = list("схима", "схимы", "схиме", "схиму", "схимой", "схиме")
	gender = FEMALE
	desc = "Древнее монашеское облачение — схима, украшенная белыми рунами и символами. Обычно её носят монахи."
	icon_state = "skhima"
	item_state = "skhima"
	icon_suit_up = "skhima_up"
	hoodtype = /obj/item/clothing/head/skhima_hood
	flags_inv = HIDEJUMPSUIT
	flags = ONESIZEFITSALL
	siemens_coefficient = 0.9
	allowed = list (/obj/item/weapon/storage/bible,
					/obj/item/weapon/reagent_containers/food/drinks/bottle/holywater,
					/obj/item/device/pda,
					/obj/item/weapon/lighter,
					/obj/item/weapon/storage/fancy/crayons,
					/obj/item/weapon/paper)

/obj/item/clothing/suit/hooded/nun
	name = "nun robe"
	cases = list("ряса монахини", "рясы монахини", "рясе монахини", "рясу монахини", "рясой монахини", "рясе монахини")
	gender = FEMALE
	desc = "Традиционное женское религиозное облачение, которое носят сёстры монастыря."
	icon_state = "nun"
	item_state = "nun"
	var/sleeves = TRUE
	hoodtype = /obj/item/clothing/head/nun_hood
	flags_inv = HIDEJUMPSUIT
	flags = ONESIZEFITSALL
	siemens_coefficient = 0.9
	allowed = list (/obj/item/weapon/storage/bible,
					/obj/item/weapon/reagent_containers/food/drinks/bottle/holywater,
					/obj/item/device/pda,
					/obj/item/weapon/lighter,
					/obj/item/weapon/storage/fancy/crayons,
					/obj/item/weapon/paper)

/obj/item/clothing/suit/hooded/nun/verb/adjust_sleeves()
	set name = "Toggle Sleeves"
	set category = "Object"
	set src in usr

	if(usr.incapacitated())
		return

	if(sleeves)
		icon_state = "nun_rolled"
		to_chat(usr, "You roll up your sleeves.")
		sleeves = FALSE
	else
		icon_state = "nun"
		to_chat(usr, "You let off your sleeves.")
		sleeves = TRUE
	update_inv_mob()

//Chef
/obj/item/clothing/suit/chef
	name = "chef's apron"
	cases = list("китель шеф-повара", "кителя шеф-повара", "кителю шеф-повара", "китель шеф-повара", "кителем шеф-повара", "кителе шеф-повара")
	gender = MALE
	desc = "Китель высококлассного шеф-повара."
	icon_state = "chef"
	item_state = "chef"
	gas_transfer_coefficient = 0.90
	permeability_coefficient = 0.50
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS
	var/rolled = FALSE

/obj/item/clothing/suit/chef/verb/roll_down()
	set name = "Rolled Down Apron"
	set category = "Object"
	set src in usr

	if(usr.incapacitated())
		return

	if(rolled)
		icon_state = initial(icon_state)
		item_state = initial(icon_state)
		to_chat(usr, "You roll up [src] sleeves")
		rolled = FALSE
	else
		icon_state += "_r"
		item_state += "_r"
		to_chat(usr, "You roll down [src] sleeves")
		rolled = TRUE
	update_inv_mob()

//Chef
/obj/item/clothing/suit/chef_classic
	name = "A classic chef's apron"
	cases = list("классический фартук повара", "классического фартука повара", "классическому фартуку повара", "классический фартук повара", "классическим фартуком повара", "классическом фартуке повара")
	gender = MALE
	desc = "Простой, скучный белый поварской фартук."
	icon_state = "apronchef"
	item_state = "apronchef"
	blood_overlay_type = "armor"
	gas_transfer_coefficient = 0.90
	permeability_coefficient = 0.50
	allowed = list (/obj/item/weapon/kitchenknife, /obj/item/weapon/kitchen/rollingpin)


//Detective
/obj/item/clothing/suit/storage/det_suit
	name = "detective's brown trenchcoat"
	cases = list("коричневый плащ детектива", "коричневого плаща детектива", "коричневому плащу детектива", "коричневый плащ детектива", "коричневым плащом детектива", "коричневом плаще детектива")
	gender = MALE
	desc = "Многофункциональный плащ XVIII века. Тот, кто его носит, явно настроен серьёзно."
	icon_state = "detective_trenchcoat_brown"
	item_state = "detective_trenchcoat_brown"
	blood_overlay_type = "coat"
	allowed = list(/obj/item/weapon/tank/emergency_oxygen, /obj/item/device/flashlight,/obj/item/weapon/gun/energy,/obj/item/weapon/gun/projectile,/obj/item/ammo_box/magazine,/obj/item/ammo_casing,/obj/item/weapon/melee/baton,/obj/item/weapon/handcuffs,/obj/item/weapon/storage/fancy/cigarettes,/obj/item/weapon/lighter,/obj/item/device/detective_scanner,/obj/item/device/taperecorder,/obj/item/weapon/swab,/obj/item/weapon/forensic_sample_kit,/obj/item/weapon/forensic_sample)
	body_parts_covered = UPPER_TORSO|ARMS
	armor = list(melee = 50, bullet = 10, laser = 25, energy = 10, bomb = 0, bio = 0, rad = 0)
	var/is_fasten = TRUE

/obj/item/clothing/suit/storage/det_suit/verb/toggle()
	set name = "Toggle Trenchcoat Belt"
	set category = "Object"
	set src in usr

	if(usr.incapacitated())
		return

	if(!is_fasten)
		icon_state = initial(icon_state)
		to_chat(usr, "You have fasteneded [src]")
		is_fasten = TRUE
	else
		icon_state += "_open"
		to_chat(usr, "You have unfastened [src]")
		is_fasten = FALSE
	update_inv_mob()

/obj/item/clothing/suit/storage/det_suit/gray
	name = "detective's gray trenchcoat"
	cases = list("серый плащ детектива", "серого плаща детектива", "серому плащу детектива", "серый плащ детектива", "серым плащом детектива", "сером плаще детектива")
	gender = MALE
	icon_state = "detective_trenchcoat_gray"
	item_state = "detective_trenchcoat_gray"

//Forensics
/obj/item/clothing/suit/storage/forensics
	name = "jacket"
	cases = list("пиджак", "пиджака", "пиджаку", "пиджак", "пиджаком", "пиджаке")
	gender = MALE
	desc = "Пиджак криминалиста."
	item_state = "det_suit"
	allowed = list(/obj/item/weapon/tank/emergency_oxygen, /obj/item/device/flashlight,/obj/item/weapon/gun/energy,/obj/item/weapon/gun/projectile,/obj/item/ammo_box/magazine,/obj/item/ammo_casing,/obj/item/weapon/melee/baton,/obj/item/weapon/handcuffs,/obj/item/device/detective_scanner,/obj/item/device/taperecorder,/obj/item/weapon/swab,/obj/item/weapon/forensic_sample_kit,/obj/item/weapon/forensic_sample)
	body_parts_covered = UPPER_TORSO|ARMS
	armor = list(melee = 10, bullet = 10, laser = 15, energy = 10, bomb = 0, bio = 0, rad = 0)

/obj/item/clothing/suit/storage/forensics/red
	name = "red jacket"
	cases = list("красный пиджак", "красного пиджака", "красному пиджаку", "красный пиджак", "красным пиджаком", "красном пиджаке")
	gender = MALE
	desc = "Красный пиджак криминалиста."
	icon_state = "forensicsredsuit"
	item_state = "forensicsredsuit"

/obj/item/clothing/suit/storage/forensics/blue
	name = "blue jacket"
	cases = list("синий пиджак", "синего пиджака", "синему пиджаку", "синий пиджак", "синим пиджаком", "синем пиджаке")
	gender = MALE
	desc = "Синий пиджак криминалиста."
	icon_state = "forensicsblusuit"
	item_state = "forensicsblusuit"

//Engineering
/obj/item/clothing/suit/storage/hazardvest
	name = "hazard vest"
	cases = list("сигнальный жилет", "сигнального жилета", "сигнальному жилету", "сигнальный жилет", "сигнальным жилетом", "сигнальном жилете")
	gender = MALE
	desc = "Сигнальный жилет, используемый в рабочих зонах."
	icon_state = "hazard_orange"
	item_state = "hazard_orange"
	blood_overlay_type = "armor"
	allowed = list (/obj/item/device/analyzer, /obj/item/device/flashlight, /obj/item/device/multitool, /obj/item/device/radio, /obj/item/device/t_scanner,
	/obj/item/weapon/crowbar, /obj/item/weapon/screwdriver, /obj/item/weapon/weldingtool, /obj/item/weapon/wirecutters, /obj/item/weapon/wrench, /obj/item/weapon/tank/emergency_oxygen,
	/obj/item/clothing/mask/breath/gas, /obj/item/taperoll/engineering)
	body_parts_covered = UPPER_TORSO

/obj/item/clothing/suit/storage/hazardvest/atom_init()
	. = ..()
	var/vest_color = pick("orange", "black")
	icon_state = "hazard_[vest_color]"
	item_state = icon_state
	var/ru_color = vest_color == "orange" ? "оранжевый" : "чёрный"
	desc = "Сигнальный [ru_color] жилет, используемый в рабочих зонах."

//Lawyer
/obj/item/clothing/suit/storage/lawyer/bluejacket
	name = "blue suit jacket"
	cases = list("синий пиджак", "синего пиджака", "синему пиджаку", "синий пиджак", "синим пиджаком", "синем пиджаке")
	gender = MALE
	desc = "Элегантный деловой пиджак."
	icon_state = "suitjacket_blue_open"
	item_state = "suitjacket_blue_open"
	blood_overlay_type = "coat"
	body_parts_covered = UPPER_TORSO|ARMS

/obj/item/clothing/suit/storage/lawyer/purpjacket
	name = "purple suit jacket"
	cases = list("фиолетовый пиджак", "фиолетового пиджака", "фиолетовому пиджаку", "фиолетовый пиджак", "фиолетовым пиджаком", "фиолетовом пиджаке")
	gender = MALE
	desc = "Элегантный деловой пиджак."
	icon_state = "suitjacket_purp"
	item_state = "suitjacket_purp"
	blood_overlay_type = "coat"
	body_parts_covered = UPPER_TORSO|ARMS

//Internal Affairs
/obj/item/clothing/suit/storage/internalaffairs
	name = "internal affairs jacket"
	cases = list("пиджак агента внутренних дел", "пиджака агента внутренних дел", "пиджаку агента внутренних дел", "пиджак агента внутренних дел", "пиджаком агента внутренних дел", "пиджаке агента внутренних дел")
	gender = MALE
	desc = "Строгий чёрный пиджак."
	icon_state = "ia_jacket_open"
	item_state = "ia_jacket"
	blood_overlay_type = "coat"
	body_parts_covered = UPPER_TORSO|ARMS

/obj/item/clothing/suit/storage/internalaffairs/verb/toggle()
	set name = "Toggle Coat Buttons"
	set category = "Object"
	set src in usr

	if(usr.incapacitated())
		return 0

	switch(icon_state)
		if("ia_jacket_open")
			src.icon_state = "ia_jacket"
			to_chat(usr, "You button up the jacket.")
		if("ia_jacket")
			src.icon_state = "ia_jacket_open"
			to_chat(usr, "You unbutton the jacket.")
		else
			to_chat(usr, "You attempt to button-up the velcro on your [src], before promptly realising how retarded you are.")
			return
	update_inv_mob() //so our overlays update

//Medical
/obj/item/clothing/suit/storage/fr_jacket
	name = "first responder jacket"
	cases = list("куртка парамедика", "куртки парамедика", "куртке парамедика", "куртку парамедика", "курткой парамедика", "куртке парамедика")
	gender = FEMALE
	desc = "Сигнальная куртка, которую носят парамедики."
	icon_state = "fr_jacket_open"
	item_state = "fr_jacket"
	blood_overlay_type = "armor"
	allowed = list(/obj/item/stack/medical, /obj/item/weapon/reagent_containers/dropper, /obj/item/weapon/reagent_containers/hypospray, /obj/item/weapon/reagent_containers/syringe,
	/obj/item/device/healthanalyzer, /obj/item/device/flashlight, /obj/item/device/radio, /obj/item/weapon/tank/emergency_oxygen)
	body_parts_covered = UPPER_TORSO|ARMS

/obj/item/clothing/suit/storage/fr_jacket/verb/toggle()
	set name = "Toggle Jacket Buttons"
	set category = "Object"
	set src in usr

	if(usr.incapacitated())
		return 0

	switch(icon_state)
		if("fr_jacket_open")
			src.icon_state = "fr_jacket"
			to_chat(usr, "You button up the jacket.")
		if("fr_jacket")
			src.icon_state = "fr_jacket_open"
			to_chat(usr, "You unbutton the jacket.")
	update_inv_mob() //so our overlays update

//Mime
/obj/item/clothing/suit/suspenders
	name = "suspenders"
	cases = list("подтяжки", "подтяжек", "подтяжкам", "подтяжки", "подтяжками", "подтяжках")
	gender = PLURAL
	desc = "Поддерживают иллюзию игры мима."
	icon = 'icons/obj/clothing/belts.dmi'
	icon_state = "suspenders"
	blood_overlay_type = "armor" //it's the less thing that I can put here
	body_parts_covered = 0

/obj/item/clothing/suit/surgicalapron
	name = "surgical apron"
	cases = list("хирургический фартук", "хирургического фартука", "хирургическому фартуку", "хирургический фартук", "хирургическим фартуком", "хирургическом фартуке")
	gender = MALE
	desc = "Стерильный синий фартук для проведения операций."
	icon_state = "surgical"
	item_state = "surgical"
	blood_overlay_type = "armor"
	body_parts_covered = UPPER_TORSO|LOWER_TORSO
	allowed = list(/obj/item/stack/medical, /obj/item/weapon/reagent_containers/dropper, /obj/item/weapon/reagent_containers/hypospray, /obj/item/weapon/reagent_containers/syringe,
	/obj/item/device/healthanalyzer, /obj/item/device/flashlight, /obj/item/device/radio, /obj/item/weapon/tank/emergency_oxygen,/obj/item/weapon/scalpel,/obj/item/weapon/retractor,/obj/item/weapon/hemostat,
	/obj/item/weapon/cautery, /obj/item/weapon/bonegel,/obj/item/weapon/FixOVein, /obj/item/clothing/gloves/latex)
