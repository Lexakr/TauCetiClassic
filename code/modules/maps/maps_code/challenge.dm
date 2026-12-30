//Challenge Areas

/area/awaymission/challenge/start
	name = "Where Am I?"
	cases = list("неизвестное место", "неизвестного места", "неизвестному месту", "неизвестное место", "неизвестным местом", "неизвестном месте")
	gender = NEUTER
	icon_state = "away"

/area/awaymission/challenge/main
	name = "Danger Room"
	cases = list("опасная комната", "опасной комнаты", "опасной комнате", "опасную комнату", "опасной комнатой", "опасной комнате")
	gender = FEMALE
	icon_state = "away1"
	requires_power = 0

/area/awaymission/challenge/end
	name = "Administration"
	cases = list("администрация", "администрации", "администрации", "администрацию", "администрацией", "администрации")
	gender = FEMALE
	icon_state = "away2"
	requires_power = 0


/obj/machinery/power/emitter/energycannon
	name = "Energy Cannon"
	desc = "A heavy duty industrial laser"
	icon = 'icons/obj/singularity.dmi'
	icon_state = "emitter"
	anchored = TRUE
	density = TRUE

	use_power = NO_POWER_USE
	idle_power_usage = 0
	active_power_usage = 0

	active = 1
	locked = 1
	state = 2
