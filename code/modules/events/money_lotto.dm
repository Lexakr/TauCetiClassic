/datum/event/money_lotto
	var/winner_name = "Иван Иванов"
	var/winner_sum = 0
	var/deposit_success = 0

/datum/event/money_lotto/start()
	winner_sum = pick(5000, 10000, 50000, 100000, 500000, 1000000, 1500000)
	var/list/employee_accounts = all_money_accounts.Copy()
	for(var/i in department_accounts)
		employee_accounts.Remove(department_accounts[i])
	employee_accounts.Remove(station_account)
	employee_accounts.Remove(centcomm_account)

	if(employee_accounts.len)
		var/datum/money_account/D = pick(employee_accounts)
		winner_name = D.owner_name
		if(charge_to_account(D.account_number, "Лотерея «Звёздный Джекпот» Ежедневника [system_name_ru()]", "Победитель!", "Терминал Бисель TCD №[rand(111,333)]", winner_sum))
			deposit_success = 1

/datum/event/money_lotto/announce()
	var/datum/feed_message/newMsg = new /datum/feed_message
	newMsg.author = "Редактор НаноТрейзен"
	newMsg.is_admin_message = 1

	newMsg.body = "«Ежедневник [system_name_ru()]» поздравляет <b>[winner_name]</b> с победой в лотерее «Звёздный Джекпот» и невероятным выигрышем в размере [winner_sum] [pluralize_russian(winner_sum, "кредит", "кредита", "кредитов")]!"
	if(!deposit_success)
		newMsg.body += "<br>К сожалению, нам не удалось подтвердить указанные реквизиты счёта, поэтому перевод не был выполнен. Отправьте чек на сумму $500 в офис лотереи «Звёздный Джекпот» на Бисель-Прайм с обновлёнными данными, и ваш выигрыш будет переведён повторно в течение месяца."

	for(var/datum/feed_channel/FC in news_network.network_channels)
		if(FC.channel_name == "[system_name()] Daily")
			FC.messages += newMsg
			break

	for(var/obj/machinery/newscaster/NEWSCASTER in allCasters)
		NEWSCASTER.newsAlert("[system_name()] Daily")
