mob/Monster/Boss/Wesker_Dragon
	icon='icons/Rape Bosses/Wesker_Dragon Icon.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=9999999
	resistance = list("fire" = 100, "acid" = 100)
	isHS=0
	New()
		..()
		src.SPEED1 = 3
		src.SPEED2 = 12
		src.maxhealth=1.#INF
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()