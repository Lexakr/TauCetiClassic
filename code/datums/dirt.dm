// todo: this also works as blood properties holder, this is dumb and we need to create separate blood datums
// dirt can be handled by decals

/datum/dirt_cover
	var/name = "red blood"
	cases = list("красная кровь", "красной крови", "красной крови", "красную кровь", "красной кровью", "красной крови")
	var/color = "#a10808"
	var/alpha = 255

/datum/dirt_cover/get_ru_name(case_id = NOMINATIVE_CASE)
	if(case_id >= NOMINATIVE_CASE && length(cases) >= case_id && cases[case_id])
		return cases[case_id]
	return name

/datum/dirt_cover/New(datum/dirt_cover/cover)
	var/static/list/proto_cache = list()
	if(cover)
		// just to be safe, handle both object and typepath
		// we need to rewrite these ancient datums anyway
		if(ispath(cover))
			name = cover::name
			color = cover::color
			alpha = cover::alpha
			var/datum/dirt_cover/proto = proto_cache[cover]
			if(!proto)
				proto = new cover()
				proto_cache[cover] = proto
			if(length(proto.cases))
				cases = proto.cases.Copy()
			else
				cases = null
		else
			name = cover.name
			color = cover.color
			alpha = cover.alpha
			if(length(cover.cases))
				cases = cover.cases.Copy()
			else
				cases = null
	..()

// mix colors of old and new dirt
/datum/dirt_cover/proc/add_dirt(datum/dirt_cover/cover)
	var/list/added_color
	var/added_alpha
	if(ispath(cover))
		added_color = rgb2num(cover::color)
		added_alpha = cover::alpha
	else
		added_color = rgb2num(cover.color)
		added_alpha = cover.alpha

	var/list/current_color = rgb2num(color)

	color = rgb((current_color[1] + added_color[1]) / 2, (current_color[2] + added_color[2]) / 2, (current_color[3] + added_color[3]) / 2)
	alpha = (alpha + added_alpha) / 2

	if(prob(50))
		name = "mixed dirt"
		set_ru_cases(list("смешанная грязь", "смешанной грязи", "смешанной грязи", "смешанную грязь", "смешанной грязью", "смешанной грязи"))

/datum/dirt_cover/dirt
	name = "dirt"
	cases = list("земля", "земли", "земле", "землю", "землёй", "земле")
	color = "#784800"

/datum/dirt_cover/mud
	name = "mud"
	cases = list("грязь", "грязи", "грязи", "грязь", "грязью", "грязи")
	color = "#4d2f02"

/datum/dirt_cover/oil
	name = "oil"
	cases = list("масло", "масла", "маслу", "масло", "маслом", "масле")
	color = "#1f181f"

/datum/dirt_cover/snow
	name = "snow"
	cases = list("снег", "снега", "снегу", "снег", "снегом", "снегу")
	color = "#aaaaaa"
	alpha = 80

/datum/dirt_cover/red_blood
	name = "red blood"
	cases = list("красная кровь", "красной крови", "красной крови", "красную кровь", "красной кровью", "красной крови")
	color = "#a10808"

/datum/dirt_cover/blue_blood
	name = "blue blood"
	cases = list("синяя кровь", "синей крови", "синей крови", "синюю кровь", "синей кровью", "синей крови")
	color = "#2299fc"

/datum/dirt_cover/purple_blood
	name = "purple blood"
	cases = list("фиолетовая кровь", "фиолетовой крови", "фиолетовой крови", "фиолетовую кровь", "фиолетовой кровью", "фиолетовой крови")
	color = "#8817c1"

/datum/dirt_cover/green_blood
	name = "green blood"
	cases = list("зелёная кровь", "зелёной крови", "зелёной крови", "зелёную кровь", "зелёной кровью", "зелёной крови")
	color = "#004400"

/datum/dirt_cover/gray_blood
	name = "gray blood"
	cases = list("серая кровь", "серой крови", "серой крови", "серую кровь", "серой кровью", "серой крови")
	color = "#bcbcbc"

/datum/dirt_cover/black_blood
	name = "black blood"
	cases = list("чёрная кровь", "чёрной крови", "чёрной крови", "чёрную кровь", "чёрной кровью", "чёрной крови")
	color = "#000000"

/datum/dirt_cover/adamant_blood
	name = "liquid adamant"
	cases = list("жидкий адамант", "жидкого адаманта", "жидкому адаманту", "жидкий адамант", "жидким адамантом", "жидком адаманте")
	color = "#515573"

/datum/dirt_cover/xeno_blood
	name = "xeno blood"
	cases = list("кровь ксеноморфа", "крови ксеноморфа", "крови ксеноморфа", "кровь ксеноморфа", "кровью ксеноморфа", "крови ксеноморфа")
	color = "#05ee05"

/datum/dirt_cover/hemolymph
	name = "hemolymph"
	cases = list("гемолимфа", "гемолимфы", "гемолимфе", "гемолимфу", "гемолимфой", "гемолимфе")
	color = "#525252"

/*
/proc/get_dirt_mixed_color(list/dms)
	if(!dms)
		return 0
	var/red = 0
	var/green = 0
	var/blue = 0
	for(var/datum/dirt_cover/cover in dms)
		red += hex2num(copytext(cover.color,2,4))
		green += hex2num(copytext(cover.color,4,6))
		blue += hex2num(copytext(cover.color,6,8))
	red /= dms.len
	green /= dms.len
	blue /= dms.len
	return rgb(red,green,blue)
*/
