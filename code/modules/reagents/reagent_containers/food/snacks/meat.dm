/obj/item/weapon/reagent_containers/food/snacks/meat
	name = "meat"
	cases = list("мясо", "мяса", "мясу", "мясо", "мясом", "мясе")
	gender = NEUTER
	desc = "Ломоть мяса."
	icon_state = "meat"
	max_integrity = 180
	filling_color = "#ff1c1c"
	bitesize = 3
	list_reagents = list("protein" = 3)
	food_type = NATURAL_FOOD
	food_moodlet = /datum/mood_event/natural_food
	cookingThreshold = 10
	fire_act_result = /obj/item/weapon/reagent_containers/food/snacks/meatsteak

/obj/item/weapon/reagent_containers/food/snacks/meat/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/weapon/kitchenknife))
		new /obj/item/weapon/reagent_containers/food/snacks/rawcutlet(src)
		new /obj/item/weapon/reagent_containers/food/snacks/rawcutlet(src)
		new /obj/item/weapon/reagent_containers/food/snacks/rawcutlet(src)
		to_chat(user, "You cut the meat in thin strips.")
		qdel(src)
	else
		return ..()

/obj/item/weapon/reagent_containers/food/snacks/meat/syntiflesh
	name = "synthetic meat"
	cases = list("синтетическое мясо", "синтетического мяса", "синтетическому мясу", "синтетическое мясо", "синтетическим мясом", "синтетическом мясе")
	gender = NEUTER
	desc = "Синтетический кусок плоти."

/obj/item/weapon/reagent_containers/food/snacks/meat/human
	name = "meat"
	cases = list("мясо", "мяса", "мясу", "мясо", "мясом", "мясе")
	gender = NEUTER
	var/subjectname = ""
	var/subjectjob = null

/obj/item/weapon/reagent_containers/food/snacks/meat/slab/meatproduct
	name = "meat product"
	cases = list("мясной продукт", "мясного продукта", "мясному продукту", "мясной продукт", "мясным продуктом", "мясном продукте")
	gender = MALE
	desc = "Кусок переработанного и химически обработанного станционного мясного продукта."

/obj/item/weapon/reagent_containers/food/snacks/meat/monkey
	//same as plain meat

/obj/item/weapon/reagent_containers/food/snacks/meat/corgi
	name = "meat"
	cases = list("мясо", "мяса", "мясу", "мясо", "мясом", "мясе")
	gender = NEUTER
	desc = "На вкус как... что-то корейское..."

/obj/item/weapon/reagent_containers/food/snacks/meat/corgi/ian
	desc = "На вкус как... ID-карта..."

/obj/item/weapon/reagent_containers/food/snacks/meat/pug
	name = "meat"
	cases = list("мясо", "мяса", "мясу", "мясо", "мясом", "мясе")
	gender = NEUTER
	desc = "На вкус как... э-э-э..."

/obj/item/weapon/reagent_containers/food/snacks/meat/ham
	name = "Ham"
	cases = list("ветчина", "ветчины", "ветчине", "ветчину", "ветчиной", "ветчине")
	gender = FEMALE
	desc = "На вкус как бекон."

/obj/item/weapon/reagent_containers/food/snacks/meat/meatwheat
	name = "meatwheat clump"
	cases = list("комок мясной пшеницы", "комка мясной пшеницы", "комку мясной пшеницы", "комок мясной пшеницы", "комком мясной пшеницы", "комке мясной пшеницы")
	gender = MALE
	desc = "Это не похоже на мясо, но ваши стандарты изначально <i>не очень-то</i> высоки."
	filling_color = rgb(150, 0, 0)
	icon_state = "meatwheat_clump"
	bitesize = 4
	list_reagents = list("nutriment" = 3, "vitamin" = 2, "blood" = 5)
