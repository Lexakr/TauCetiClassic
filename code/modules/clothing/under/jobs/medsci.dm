/*
 * Science
 */
/obj/item/clothing/under/rank/research_director
	desc = "Комбинезон тех, кому хватило знаний, чтобы занять должность «Научный руководитель». Ткань обеспечивает слабую защиту от биологических загрязнений."
	name = "research director's jumpsuit"
	cases = list("комбинезон научного руководителя", "комбинезона научного руководителя", "комбинезону научного руководителя", "комбинезон научного руководителя", "комбинезоном научного руководителя", "комбинезоне научного руководителя")
	gender = MALE
	icon_state = "director"
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 10, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/research_director/rdalt
	desc = "Деловой костюм и брюки, испачканные упорным трудом и преданностью науке. Может, и чем-то ещё, но в основном трудом и преданностью."
	name = "head researcher uniform"
	cases = list("униформа научного руководителя", "униформы научного руководителя", "униформе научного руководителя", "униформу научного руководителя", "униформой научного руководителя", "униформе научного руководителя")
	gender = FEMALE
	icon_state = "rdalt"
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 10, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/research_director/dress_rd
	name = "research director dress uniform"
	cases = list("парадная форма научного руководителя", "парадной формы научного руководителя", "парадной форме научного руководителя", "парадную форму научного руководителя", "парадной формой научного руководителя", "парадной форме научного руководителя")
	gender = FEMALE
	desc = "Женственный наряд для стильного научного руководителя. Ткань обеспечивает слабую защиту от биологических загрязнений."
	icon_state = "dress_rd"
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 10, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS

/obj/item/clothing/under/rank/scientist
	desc = "Сделан из особого волокна, обеспечивающего слабую защиту от биологических угроз. Отмечен знаками отличия учёного."
	name = "scientist's jumpsuit"
	cases = list("комбинезон учёного", "комбинезона учёного", "комбинезону учёного", "комбинезон учёного", "комбинезоном учёного", "комбинезоне учёного")
	gender = MALE
	icon_state = "science"
	item_state = "sciencewhite"
	permeability_coefficient = 0.50
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 10, bio = 0, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK


/obj/item/clothing/under/rank/chemist
	desc = "Сделан из особого волокна, обеспечивающего защиту от биологических угроз. На нём нашивка химика."
	name = "chemist's jumpsuit"
	cases = list("комбинезон химика", "комбинезона химика", "комбинезону химика", "комбинезон химика", "комбинезоном химика", "комбинезоне химика")
	gender = MALE
	icon_state = "chemistry"
	item_state = "chemistrywhite"
	permeability_coefficient = 0.50
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 10, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/chemist/skirt
	name = "chemist's jumpskirt"
	cases = list("юбка-комбинезон химика", "юбки-комбинезона химика", "юбке-комбинезону химика", "юбку-комбинезон химика", "юбкой-комбинезоном химика", "юбке-комбинезоне химика")
	gender = FEMALE
	icon_state = "skirt_chemistry"
	item_state = "skirt_chemistry"
	flags = NONE

/*
 * Medical
 */
/obj/item/clothing/under/rank/chief_medical_officer
	desc = "Комбинезон тех, кому хватило опыта, чтобы стать «Главным врачом». Обеспечивает слабую биологическую защиту."
	name = "chief medical officer's jumpsuit"
	cases = list("комбинезон главного врача", "комбинезона главного врача", "комбинезону главного врача", "комбинезон главного врача", "комбинезоном главного врача", "комбинезоне главного врача")
	gender = MALE
	icon_state = "cmo"
	item_state = "cmo"
	flags = ONESIZEFITSALL|HEAR_TALK
	permeability_coefficient = 0.50
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 10, rad = 0)

/obj/item/clothing/under/rank/chief_medical_officer/skirt
	name = "chief medical officer's jumpskirt"
	cases = list("юбка-комбинезон главного врача", "юбки-комбинезона главного врача", "юбке-комбинезону главного врача", "юбку-комбинезон главного врача", "юбкой-комбинезоном главного врача", "юбке-комбинезоне главного врача")
	gender = FEMALE
	icon_state = "skirt_cmo"
	item_state = "skirt_cmo"
	flags = NONE

/obj/item/clothing/under/rank/geneticist
	desc = "Сделан из особого волокна, обеспечивающего защиту от биологических угроз. На нём нашивка генетика."
	name = "geneticist's jumpsuit"
	cases = list("комбинезон генетика", "комбинезона генетика", "комбинезону генетика", "комбинезон генетика", "комбинезоном генетика", "комбинезоне генетика")
	gender = MALE
	icon_state = "genetics"
	item_state = "geneticswhite"
	permeability_coefficient = 0.50
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 10, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/geneticist/skirt
	name = "geneticist's jumpskirt"
	cases = list("юбка-комбинезон генетика", "юбки-комбинезона генетика", "юбке-комбинезону генетика", "юбку-комбинезон генетика", "юбкой-комбинезоном генетика", "юбке-комбинезоне генетика")
	gender = FEMALE
	icon_state = "skirt_genetics"
	item_state = "skirt_genetics"
	flags = NONE // there is no sprite for this in uniform_fat.dmi yet

/obj/item/clothing/under/rank/virologist
	desc = "Сделан из особого волокна, обеспечивающего защиту от биологических угроз. На нём нашивка вирусолога."
	name = "virologist's jumpsuit"
	cases = list("комбинезон вирусолога", "комбинезона вирусолога", "комбинезону вирусолога", "комбинезон вирусолога", "комбинезоном вирусолога", "комбинезоне вирусолога")
	gender = MALE
	icon_state = "virology"
	item_state = "virologywhite"
	permeability_coefficient = 0.50
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 10, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/virologist/skirt
	name = "virologist's jumpskirt"
	cases = list("юбка-комбинезон вирусолога", "юбки-комбинезона вирусолога", "юбке-комбинезону вирусолога", "юбку-комбинезон вирусолога", "юбкой-комбинезоном вирусолога", "юбке-комбинезоне вирусолога")
	gender = FEMALE
	icon_state = "skirt_virology"
	item_state = "skirt_virology"
	flags = NONE // there is no sprite for this in uniform_fat.dmi yet

/obj/item/clothing/under/rank/nursesuit
	desc = "Комбинезон, который обычно носит средний медперсонал."
	name = "nurse's suit"
	cases = list("костюм медсестры", "костюма медсестры", "костюму медсестры", "костюм медсестры", "костюмом медсестры", "костюме медсестры")
	gender = MALE
	icon_state = "nursesuit"
	item_state = "nursesuit"
	permeability_coefficient = 0.50
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 10, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK
	body_parts_covered = UPPER_TORSO|LOWER_TORSO

/obj/item/clothing/under/rank/nurse
	desc = "Платье, которое обычно носит средний медперсонал."
	name = "nurse's dress"
	cases = list("платье медсестры", "платья медсестры", "платью медсестры", "платье медсестры", "платьем медсестры", "платье медсестры")
	gender = NEUTER
	icon_state = "nurse"
	item_state = "nurse"
	permeability_coefficient = 0.50
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 10, rad = 0)
	body_parts_covered = UPPER_TORSO|LOWER_TORSO

/obj/item/clothing/under/rank/orderly
	desc = "Белая униформа для аккуратных людей, любящих порядок."
	name = "orderly's uniform"
	cases = list("униформа санитара", "униформы санитара", "униформе санитара", "униформу санитара", "униформой санитара", "униформе санитара")
	gender = FEMALE
	icon_state = "orderly"
	item_state = "orderly"
	permeability_coefficient = 0.50
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 10, rad = 0)

/obj/item/clothing/under/rank/medical
	desc = "Сделан из особого волокна, обеспечивающего слабую защиту от биологических угроз. Крест на груди указывает на принадлежность к обученному медперсоналу."
	name = "medical doctor's jumpsuit"
	cases = list("комбинезон врача", "комбинезона врача", "комбинезону врача", "комбинезон врача", "комбинезоном врача", "комбинезоне врача")
	gender = MALE
	icon_state = "medical"
	item_state = "medical"
	permeability_coefficient = 0.50
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 10, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/medical/skirt
	name = "medical doctor's jumpskirt"
	cases = list("юбка-комбинезон врача", "юбки-комбинезона врача", "юбке-комбинезону врача", "юбку-комбинезон врача", "юбкой-комбинезоном врача", "юбке-комбинезоне врача")
	gender = FEMALE
	icon_state = "skirt_medical"
	item_state = "skirt_medical"
	flags = NONE // there is no sprite for this in uniform_fat.dmi yet

/obj/item/clothing/under/rank/medical/blue
	name = "medical scrubs"
	cases = list("медицинский костюм", "медицинского костюма", "медицинскому костюму", "медицинский костюм", "медицинским костюмом", "медицинском костюме")
	gender = MALE
	desc = "Сделан из особого волокна, обеспечивающего слабую защиту от биологических угроз. Этот — небесно-голубого цвета."
	icon_state = "scrubsblue"
	item_state = "scrubsblue"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/medical/green
	name = "medical scrubs"
	cases = list("медицинский костюм", "медицинского костюма", "медицинскому костюму", "медицинский костюм", "медицинским костюмом", "медицинском костюме")
	gender = MALE
	desc = "Сделан из особого волокна, обеспечивающего слабую защиту от биологических угроз. Этот — тёмно-зелёного цвета."
	icon_state = "scrubsgreen"
	item_state = "scrubsgreen"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/medical/purple
	name = "medical scrubs"
	cases = list("медицинский костюм", "медицинского костюма", "медицинскому костюму", "медицинский костюм", "медицинским костюмом", "медицинском костюме")
	gender = MALE
	desc = "Сделан из особого волокна, обеспечивающего слабую защиту от биологических угроз. Этот — насыщенно-фиолетового цвета."
	icon_state = "scrubspurple"
	item_state = "scrubspurple"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/psych
	desc = "Простой белый комбинезон с бирюзовыми полосами, обозначающими психиатра."
	name = "psychiatrist's jumpsuit"
	cases = list("комбинезон психиатра", "комбинезона психиатра", "комбинезону психиатра", "комбинезон психиатра", "комбинезоном психиатра", "комбинезоне психиатра")
	gender = MALE
	icon_state = "psych"
	item_state = "psych"
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/psych/turtleneck
	desc = "Бирюзовая водолазка и тёмно-синие брюки психолога."
	name = "psychologist's turtleneck"
	cases = list("водолазка психолога", "водолазки психолога", "водолазке психолога", "водолазку психолога", "водолазкой психолога", "водолазке психолога")
	gender = FEMALE
	icon_state = "psychturtle"
	item_state = "psychturtle"
	flags = NONE // there is no sprite for this in uniform_fat.dmi yet


/*
 * Medsci, unused (i think) stuff
 */
/obj/item/clothing/under/rank/geneticist_new
	desc = "Сделан из особого волокна, обеспечивающего слабую защиту от биологических угроз."
	name = "geneticist's jumpsuit"
	cases = list("комбинезон генетика", "комбинезона генетика", "комбинезону генетика", "комбинезон генетика", "комбинезоном генетика", "комбинезоне генетика")
	gender = MALE
	icon_state = "genetics_new"
	item_state = "genetics_new"
	permeability_coefficient = 0.50
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 0, bio = 10, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK

/obj/item/clothing/under/rank/scientist_new
	desc = "Сделан из особого волокна, обеспечивающего защиту от биологических угроз и небольших взрывов."
	name = "scientist's jumpsuit"
	cases = list("комбинезон учёного", "комбинезона учёного", "комбинезону учёного", "комбинезон учёного", "комбинезоном учёного", "комбинезоне учёного")
	gender = MALE
	icon_state = "scientist_new"
	item_state = "scientist_new"
	permeability_coefficient = 0.50
	armor = list(melee = 0, bullet = 0, laser = 0,energy = 0, bomb = 10, bio = 0, rad = 0)
	flags = ONESIZEFITSALL|HEAR_TALK
