//Abomination AI
mob/Monster/Boss/Abomination
	icon='icons/Rape Bosses/Abomination.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=9999999
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=1.#INF
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

//Mutated Mr.X AI
mob/Monster/Boss/MutatedMrX
	icon='icons/Rape Bosses/Mr.X Mutated.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=9999999
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=1.#INF
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()


//Wesker AI
mob/Monster/Boss/Wesker
	icon='icons/Rape Bosses/WeskerBoss.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=9999999
	isHS=0
	New()
		..()
		src.SPEED1 = 1
		src.SPEED2 = 12
		src.maxhealth=1.#INF
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()