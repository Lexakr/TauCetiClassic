//Academy Areas

/area/awaymission/academy
	name = "Academy Asteroids"
	cases = list("астероиды Академии", "астероидов Академии", "астероидам Академии", "астероиды Академии", "астероидами Академии", "астероидах Академии")
	gender = PLURAL
	icon_state = "away"

/area/awaymission/academy/headmaster
	name = "Academy Fore Block"
	cases = list("носовой отсек Академии", "носового отсека Академии", "носовому отсеку Академии", "носовой отсек Академии", "носовым отсеком Академии", "носовом отсеке Академии")
	gender = MALE
	icon_state = "away1"

/area/awaymission/academy/classrooms
	name = "Academy Classroom Block"
	cases = list("учебный отсек Академии", "учебного отсека Академии", "учебному отсеку Академии", "учебный отсек Академии", "учебным отсеком Академии", "учебном отсеке Академии")
	gender = MALE
	icon_state = "away2"

/area/awaymission/academy/academyaft
	name = "Academy Ship Aft Block"
	cases = list("кормовой отсек корабля Академии", "кормового отсека корабля Академии", "кормовому отсеку корабля Академии", "кормовой отсек корабля Академии", "кормовым отсеком корабля Академии", "кормовом отсеке корабля Академии")
	gender = MALE
	icon_state = "away3"

/area/awaymission/academy/academygate
	name = "Academy Gateway"
	cases = list("врата Академии", "врат Академии", "вратам Академии", "врата Академии", "вратами Академии", "вратах Академии")
	gender = PLURAL
	icon_state = "away4"

//Academy Items

/obj/singularity/gravitational/academy
	dissipate = 0
	move_self = 0
	grav_pull = 1

/obj/singularity/gravitational/academy/admin_investigate_setup()
	return

/obj/singularity/gravitational/academy/process()
	eat()
	if(prob(1))
		mezzer()


/obj/item/clothing/glasses/meson/truesight
	name = "The Lens of Truesight"
	desc = "I can see forever!"
	icon_state = "monocle"
	item_state_world = "monocle_w"
	item_state = "headset"
	toggleable = 0
