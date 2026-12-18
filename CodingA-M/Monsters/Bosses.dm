//DevilJester AI
mob/Monster/Boss/DevilJester
	icon='icons/Bosses/DevilJester.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

//Garrador AI
mob/Monster/Boss/Garrador
	icon='icons/Bosses/Garrador.dmi'
	icon_state="normal"
	resistance = list("fire" = -100, "acid" = -100)
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

//Lisa AI
mob/Monster/Boss/Lisa_Trevor
	icon='icons/Bosses/Lisa_Trevor.dmi'
	icon_state="normal"
	resistance = list("fire" = -100, "acid" = -100)
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()


//Shadow_Krauser AI
mob/Monster/Boss/Shadow_Krauser
	icon='icons/Bosses/Shadow_Krauser.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=4
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

//Krauser AI
mob/Monster/Boss/Krauser_Boss
	icon='icons/Bosses/Krauser_Boss.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=4
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

//Yawn AI
mob/Monster/Boss/Yawn
	icon='icons/Bosses/Yawn.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=3
	resistance = list("fire" = -100, "acid" = -100)
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

//Morpheus Tyrant AI
mob/Monster/Boss/Morpheus_Tyrant
	icon='icons/Bosses/Morpheus Tyrant.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=3
	resistance = list("fire" = -100, "acid" = -100)
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

//MRX AI
mob/Monster/Boss/MR_X
	icon='icons/Bosses/MR.X.dmi'
	icon_state="normal"
	resistance = list("fire" = -670, "acid" = 320)
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.SPEED1 = 7
		src.SPEED2 = 19
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

//TYRANT AI
mob/Monster/Boss/Tyrant
	icon='icons/Bosses/Tyrant.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=3
	resistance = list("fire" = 100, "acid" = 100)
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()


//TYRANT2 AI
mob/Monster/Boss/Tyrant2
	icon='icons/Bosses/Tyrant2.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=3
	resistance = list("fire" = 100, "acid" = 100)
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()


//WILLIAM BIRKIN AI
mob/Monster/Boss/William
	icon='icons/Bosses/William Birkin.dmi'
	icon_state="normal"
	resistance = list("fire" = 240, "acid" = 240)
	see_in_dark=10
	attack=3
	isHS=0
	isBoss=1
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

mob/Monster/Boss/William2
	icon='icons/Bosses/William Birkin2.dmi'
	icon_state="normal"
	resistance = list("fire" = 240, "acid" = 240)
	see_in_dark=10
	attack=3
	isHS=0
	isBoss=1
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

mob/Monster/Boss/William3
	icon='icons/Bosses/William Birkin3.dmi'
	icon_state="normal"
	resistance = list("fire" = 240, "acid" = 240)
	see_in_dark=10
	attack=3
	isHS=0
	isBoss=1
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

mob/Monster/Boss/William4
	icon='icons/Bosses/William Birkin4.dmi'
	icon_state="normal"
	resistance = list("fire" = 240, "acid" = 240)
	see_in_dark=10
	attack=3
	isHS=0
	isBoss=1
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

//Krauser AI
mob/Monster/Boss/Krauser
	icon='icons/Bosses/Krauser_Boss.dmi'
	icon_state="normal"
	resistance = list("fire" = -100, "acid" = -100)
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

//Alexia AI
mob/Monster/Boss/Alexia
	icon='icons/Bosses/AlexiaAshford.dmi'
	icon_state="normal"
	resistance = list("fire" = 600, "acid" = 300)
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

//Thanatos AI
mob/Monster/Boss/Thanatos
	icon='icons/Bosses/Thanatos.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=3
	resistance = list("fire" = 150, "acid" = 150)
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()


//Troll AI
mob/Monster/Boss/Troll
	icon='icons/Bosses/Troll.dmi'
	icon_state="normal"
	resistance = list("fire" = -100, "acid" = -100)
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

//Hypnos Tyrant AI
mob/Monster/Boss/Hypnos_Tyrant
	icon='icons/Bosses/Hypnos Tyrant.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=3
	resistance = list("fire" = 100, "acid" = 100)
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

//NEMISES AI
mob/Monster/Boss/Nemises
	icon='icons/Bosses/Nemises.dmi'
	icon_state="normal"
	resistance = list("fire" = 240, "acid" = -670)
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()
		src.SPEED1 = 5
		src.SPEED2 = 20

//BLACK FLASHER AI
mob/Monster/Boss/Black_Flasher
	icon='icons/Bosses/black Flasher.dmi'
	icon_state="normal"
	resistance = list("fire" = 240, "acid" = -670)
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.SPEED1 = 4
		src.SPEED2 = 20
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

mob/Monster/Boss/BitoresMendez
	resistance = list("fire" = 240, "acid" = -670)
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		var/ran=rand(1,2)
		switch(ran)
			if(1){icon='icons/Bosses/Bitores Mendez.dmi'; icon_state="normal"}
			if(2){icon='icons/Bosses/Bitores Mendez 2.dmi'; icon_state="normal"}
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

mob/Monster/Boss/Nosferatu
	icon='icons/Bosses/Nosferatu.dmi'
	icon_state="normal"
	resistance = list("fire" = 600, "acid" = 300)
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()

mob/Monster/Boss/Steve
	icon='icons/Bosses/Steve.dmi'
	icon_state="normal"
	resistance = list("fire" = 600, "acid" = 300)
	see_in_dark=10
	attack=3
	isHS=0
	New()
		..()
		src.SPEED1 = 5
		src.SPEED2 = 15
		src.maxhealth=60000
		src.health=src.maxhealth
		src.Get_Target()
		spawn()src.Walk()