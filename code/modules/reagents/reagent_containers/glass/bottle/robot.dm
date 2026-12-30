
/obj/item/weapon/reagent_containers/glass/bottle/robot
	amount_per_transfer_from_this = 10
	possible_transfer_amounts = list(5,10,15,25,30,50,100)
	flags = OPENCONTAINER
	volume = 60
	var/reagent = ""
	resistance_flags = FULL_INDESTRUCTIBLE
	fragile = FALSE

/obj/item/weapon/reagent_containers/glass/bottle/robot/inaprovaline
	name = "internal inaprovaline bottle"
	cases = list("внутренняя бутылочка инапровалина", "внутренней бутылочки инапровалина", "внутренней бутылочке инапровалина", "внутреннюю бутылочку инапровалина", "внутренней бутылочкой инапровалина", "внутренней бутылочке инапровалина")
	gender = FEMALE
	desc = "Небольшая бутылочка. Содержит инапровалин — используется для стабилизации пациентов."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle1"
	reagent = "inaprovaline"

/obj/item/weapon/reagent_containers/glass/bottle/robot/inaprovaline/atom_init()
	. = ..()
	reagents.add_reagent("inaprovaline", 60)


/obj/item/weapon/reagent_containers/glass/bottle/robot/antitoxin
	name = "internal anti-toxin bottle"
	cases = list("внутренняя бутылочка антитоксина", "внутренней бутылочки антитоксина", "внутренней бутылочке антитоксина", "внутреннюю бутылочку антитоксина", "внутренней бутылочкой антитоксина", "внутренней бутылочке антитоксина")
	gender = FEMALE
	desc = "Небольшая бутылочка с антитоксином. Нейтрализует яды и устраняет повреждения — чудесное лекарство."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "bottle1"
	reagent = "anti_toxin"

/obj/item/weapon/reagent_containers/glass/bottle/robot/antitoxin/atom_init()
	. = ..()
	reagents.add_reagent("anti_toxin", 60)
