/obj/item/clothing/head/bio_hood/new_hazmat
	icon_state = "hazmat_white_head"
	item_state_world = "hazmat_white_head_w"
	name = "hazmat helmet"
	cases = list("шлем химзащиты", "шлема химзащиты", "шлему химзащиты", "шлем химзащиты", "шлемом химзащиты", "шлеме химзащиты")
	gender = MALE
	desc = "Белого цвета, из новейшей коллекции. Унисекс!"

/obj/item/clothing/suit/bio_suit/new_hazmat
	icon_state = "hazmat_white"
	item_state = "hazmat_white"
	item_state_world = "hazmat_white_w"
	name = "hazmat suit"
	cases = list("костюм химзащиты", "костюма химзащиты", "костюму химзащиты", "костюм химзащиты", "костюмом химзащиты", "костюме химзащиты")
	gender = MALE
	desc = "Белого цвета, из новейшей коллекции. Унисекс!"
	flags_inv = HIDEGLOVES|HIDESHOES|HIDEJUMPSUIT
	render_flags = parent_type::render_flags | HIDE_TAIL
	flags = HEADCOVERSEYES|HEADCOVERSMOUTH|PHORONGUARD


/obj/item/clothing/suit/bio_suit/new_hazmat/security
	icon_state = "hazmat_sec"
	item_state = "hazmat_sec"
	item_state_world = "hazmat_sec_w"
	desc = "Красного цвета, из новейшей коллекции. Для правоохранительных органов."

/obj/item/clothing/head/bio_hood/new_hazmat/security
	icon_state = "hazmat_sec_head"
	item_state_world = "hazmat_sec_head_w"
	desc = "Красного цвета, из новейшей коллекции. Для правоохранительных органов."

/obj/item/clothing/suit/bio_suit/new_hazmat/general
	icon_state = "hazmat_yellow"
	item_state = "hazmat_yellow"
	item_state_world = "hazmat_yellow_w"
	desc = "Жёлтого цвета, из новейшей коллекции. Базовый дизайн."

/obj/item/clothing/head/bio_hood/new_hazmat/general
	icon_state = "hazmat_yellow_head"
	item_state_world = "hazmat_yellow_head_w"
	desc = "Жёлтого цвета, из новейшей коллекции. Базовый дизайн."

/obj/item/clothing/suit/bio_suit/new_hazmat/virology
	icon_state = "hazmat_green"
	item_state = "hazmat_green"
	item_state_world = "hazmat_green_w"
	desc = "Зелёного цвета, из новейшей коллекции. В стиле вирусологов."

/obj/item/clothing/head/bio_hood/new_hazmat/virology
	icon_state = "hazmat_green_head"
	item_state_world = "hazmat_green_head_w"
	desc = "Зелёного цвета, из новейшей коллекции. В стиле вирусологов."

/obj/item/clothing/suit/bio_suit/new_hazmat/cmo
	icon_state = "hazmat_cmo"
	item_state = "hazmat_cmo"
	item_state_world = "hazmat_cmo_w"
	desc = "Синего цвета, из новейшей коллекции. Только для высшего медперсонала."

/obj/item/clothing/head/bio_hood/new_hazmat/cmo
	icon_state = "hazmat_cmo_head"
	item_state_world = "hazmat_cmo_head_w"
	desc = "Синего цвета, из новейшей коллекции. Только для высшего медперсонала."

/obj/item/clothing/suit/bio_suit/new_hazmat/janitor
	icon_state = "hazmat_janitor"
	item_state = "hazmat_janitor"
	item_state_world = "hazmat_janitor_w"
	desc = "Новейшая коллекция для уборщика. Даже с таким стилем вы остаётесь всего лишь уборщиком."
	can_get_wet = FALSE

/obj/item/clothing/head/bio_hood/new_hazmat/janitor
	icon_state = "hazmat_janitor_head"
	item_state_world = "hazmat_janitor_head_w"
	desc = "Новейшая коллекция для уборщика. Даже с таким стилем вы остаётесь всего лишь уборщиком."
	can_get_wet = FALSE

/obj/item/clothing/suit/bio_suit/new_hazmat/scientist
	icon_state = "hazmat_cyan"
	item_state = "hazmat_cyan"
	item_state_world = "hazmat_cyan_w"
	desc = "Голубого цвета, из новейшей коллекции. Гарантия аннулируется при контакте с фороном, блюспейсом или инопланетными формами жизни."

/obj/item/clothing/head/bio_hood/new_hazmat/scientist
	icon_state = "hazmat_cyan_head"
	item_state_world = "hazmat_cyan_head_w"
	desc = "Голубого цвета, из новейшей коллекции. Гарантия аннулируется при контакте с фороном, блюспейсом или инопланетными формами жизни."
