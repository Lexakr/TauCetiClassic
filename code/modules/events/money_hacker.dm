/datum/event/money_hacker
	var/datum/money_account/affected_account
	endWhen = 100
	var/end_time

/datum/event/money_hacker/setup()
	end_time = world.time + 6000
	if(all_money_accounts.len)
		affected_account = pick(all_money_accounts)
	else
		kill()

/datum/event/money_hacker/announce()
	var/message = "Обнаружена попытка подбора пароля (атака продолжается с [worldtime2text()]). Цель атаки: финансовый счёт №[affected_account.account_number]. \
	Без вмешательства взлом завершится примерно через 10 минут. Требуемые меры: временно приостановить обслуживание затронутого счёта до прекращения атаки. \
	Обновления будут отправляться по мере поступления.<br>"
	var/my_department = "Подсистемы межсетевого экрана станции [station_name_ru()]"
	for(var/obj/machinery/message_server/MS in message_servers)
		if(!MS.active)
			continue
		MS.send_rc_message("Head of Personnel's Desk", my_department, message, "", "", 2)

/datum/event/money_hacker/tick()
	if(world.time >= end_time)
		endWhen = activeFor
	else
		endWhen = activeFor + 10

/datum/event/money_hacker/end()
	var/message
	if(affected_account && !affected_account.suspended)
		//hacker wins
		message = "Попытка взлома завершилась успешно."

		//subtract the money
		var/lost = affected_account.money * 0.8 + (rand(2,4) - 2) / 10
		affected_account.adjust_money(-lost)

		//create a taunting log entry
		var/datum/transaction/T = new()
		T.target_name = pick("","братуха от другой мамки","эль Президенте","глАвНыЙ нАгИбАтОр")
		T.purpose = pick("Н3 ---ёт ср%дств иниц*&лизац@*я","ВЕРНИ ДОЛГ МАМКЕ","Снятие средств","П0вНяШкА","элитный взлом","освобождение")
		T.amount = pick("","([rand(0,99999)])","все бабки","9001$","ДЕНЕГ НАМ ДАВАЙ","([lost])")
		var/date1 = "31 декабря 1999"
		var/date2 = "[num2text(rand(1,31))] [pick("января","февраля","марта","апреля","мая","июня","июля","августа","сентября","октября","ноября","декабря")] [rand(1000,3000)]"
		T.date = pick("", current_date_string, date1, date2)
		var/time1 = rand(0, 99999999)
		var/time2 = "[round(time1 / 36000)+12]:[(time1 / 600 % 60) < 10 ? add_zero(time1 / 600 % 60, 1) : time1 / 600 % 60]"
		T.time = pick("", worldtime2text(), time2)
		T.source_terminal = pick("","Терминал GalaxyNet «[pick("Бисель","Новый Гибсон")]» №[rand(111,999)]","квартира твоей мамки","главный штаб нанатрезен")

		affected_account.transaction_log.Add(T)

	else
		//crew wins
		message = "Атака прекращена, работу затронутого счёта можно возобновить."

	var/my_department = "Подсистемы межсетевого экрана станции [station_name_ru()]"

	for(var/obj/machinery/message_server/MS in message_servers)
		if(!MS.active) continue
		MS.send_rc_message("Head of Personnel's Desk", my_department, message, "", "", 2)
