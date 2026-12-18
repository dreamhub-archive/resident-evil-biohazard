//ZOMBIE AI
mob/Monster/Zombie
	icon_state="normal"
	see_in_dark=5
	attack=2
	isHS=1
	New()
		tzombies++
		src.SPEED1 = Speed1
		src.SPEED2 = Speed2
		..()
		var/randomer=rand(1,33)
		switch(randomer)
			if(1){src.icon='icons/Zombies/Set 1/Zombie.dmi';src.icon_state="normal[rand(1,2)]"}
			if(2){src.icon='icons/Zombies/Set 1/Zombie_1.dmi';src.icon_state="normal[rand(1,2)]"}
			if(3){src.icon='icons/Zombies/Set 1/Zombie_2.dmi';src.icon_state="normal[rand(1,2)]"}
			if(4){src.icon='icons/Zombies/Set 1/Zombie_3.dmi';src.icon_state="normal[rand(1,2)]"}
			if(5){src.icon='icons/Zombies/Set 1/Zombie_4.dmi';src.icon_state="normal[rand(1,2)]"}
			if(6){src.icon='icons/Zombies/Set 2/Zombie.dmi';src.icon_state="normal[rand(1,2)]"}
			if(7){src.icon='icons/Zombies/Set 2/Zombie_1.dmi';src.icon_state="normal[rand(1,2)]"}
			if(8){src.icon='icons/Zombies/Set 2/Zombie_2.dmi';src.icon_state="normal[rand(1,2)]"}
			if(9){src.icon='icons/Zombies/Set 2/Zombie_3.dmi';src.icon_state="normal[rand(1,2)]"}
			if(10){src.icon='icons/Zombies/Set 2/Zombie_4.dmi';src.icon_state="normal"}
			if(11){src.icon='icons/Zombies/Set 3/Zombie.dmi';src.icon_state="normal[rand(1,2)]"}
			if(12){src.icon='icons/Zombies/Set 3/Zombie_1.dmi';src.icon_state="normal[rand(1,2)]"}
			if(13){src.icon='icons/Zombies/Set 3/Zombie_2.dmi';src.icon_state="normal[rand(1,2)]"}
			if(14){src.icon='icons/Zombies/Set 3/Zombie_3.dmi';src.icon_state="normal[rand(1,2)]"}
			if(15){src.icon='icons/Zombies/Set 3/Zombie_4.dmi';src.icon_state="normal"}
			if(16){src.icon='icons/Zombies/Set 4/NewZombie.dmi';src.icon_state="normal"}
			if(17){src.icon='icons/Zombies/Set 4/NewZombie2.dmi';src.icon_state="normal"}
			if(18){src.icon='icons/Zombies/Set 4/NewZombie3.dmi';src.icon_state="normal"}
			if(19){src.icon='icons/Zombies/Set 4/NewZombie4.dmi';src.icon_state="normal"}
			if(20){src.icon='icons/Zombies/Set 4/NewZombie5.dmi';src.icon_state="normal"}
			if(21){src.icon='icons/Zombies/Set 4/NewZombie6.dmi';src.icon_state="normal"}
			if(22){src.icon='icons/Zombies/Set 4/NewZombie7.dmi';src.icon_state="normal"}
			if(23){src.icon='icons/Zombies/Set 4/NewZombie8.dmi';src.icon_state="normal"}
			if(24){src.icon='icons/Zombies/Set 4/NewZombie9.dmi';src.icon_state="normal"}
			if(25){src.icon='icons/Zombies/Set 4/NewZombie10.dmi';src.icon_state="normal"}
			if(26){src.icon='icons/Zombies/Set 4/NewZombie11.dmi';src.icon_state="normal"}
			if(27){src.icon='icons/Zombies/Set 4/NewZombie12.dmi';src.icon_state="normal"}
			if(28){src.icon='icons/Zombies/Set 4/NewZombie13.dmi';src.icon_state="normal"}
			if(29){src.icon='icons/Zombies/Set 4/NewZombie14.dmi';src.icon_state="normal"}
			if(30){src.icon='icons/Zombies/Set 4/NewZombie15.dmi';src.icon_state="normal"}
			if(31){src.icon='icons/Zombies/Set 4/NewZombie16.dmi';src.icon_state="normal[rand(1,2)]"}
			if(32){src.icon='icons/Zombies/Set 4/NewZombie17.dmi';src.icon_state="normal[rand(1,2)]"}
			if(33){src.icon='icons/Zombies/Set 4/NewZombie18.dmi';src.icon_state="normal"}
		switch(Difficulty)
			if("Easy")
				src.maxhealth=rand(160,210)
				if(prob(10))src.attack+=1
				src.Get_Target()
				src.health=src.maxhealth
				spawn()src.Walk()
			if("Medium")
				src.maxhealth=rand(210,285)
				src.health=src.maxhealth
				if(prob(25))src.attack+=3
				src.Get_Target()
				spawn()src.Walk()
			if("Hard")
				src.maxhealth=rand(460,610)
				src.health=src.maxhealth
				src.isHS=rand(0,1)
				if(prob(50))src.attack+=rand(3,4)
				src.Get_Target()
				spawn()src.Walk()
			if("Extreme")
				src.isHS=0
				src.maxhealth=rand(720,945)
				src.health=src.maxhealth
				src.attack+=5
				src.Get_Target()
				spawn()src.Walk()



//Licker AI
mob/Monster/Licker
	icon='Licker.dmi'
	icon_state="normal"
	see_in_dark=10
	attack=1
	isHS=0
	New()
		src.SPEED1 = 4
		src.SPEED2 = 10
		tlickers++
		..()
		if(Difficulty=="Easy")
			src.maxhealth=rand(285,495)
			src.Get_Target()
			src.health=src.maxhealth
			spawn()src.Walk()
		else if(Difficulty=="Medium")
			src.maxhealth=rand(360,485)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Hard")
			src.maxhealth=rand(485,535)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Extreme")
			src.isHS=0
			src.maxhealth=rand(485,635)
			src.health=src.maxhealth
			src.attack+=1
			src.Get_Target()
			spawn()src.Walk()


//HUNTER AI
mob/Monster/Hunter
	icon='Hunter.dmi'
	icon_state="normal"
	see_in_dark=10
	resistance = list("fire" = 240, "acid" = 320)
	attack=2
	isHS=0
	New()
		thunters++
		src.SPEED1 = 5
		src.SPEED2 = 18
		..()
		if(Difficulty=="Easy")
			src.maxhealth=rand(1700,2050)
			src.Get_Target()
			src.health=src.maxhealth
			spawn()src.Walk()
		else if(Difficulty=="Medium")
			src.maxhealth=rand(2075,2650)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Hard")
			src.maxhealth=rand(2675,3775)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Extreme")
			src.maxhealth=rand(3700,4850)
			src.health=src.maxhealth
			src.attack+=1
			src.Get_Target()
			spawn()src.Walk()

//CRIMSON AI
mob/Monster/Crimson
	icon='Crimson.dmi'
	icon_state="normal"
	see_in_dark=10
	resistance = list("acid" = 320)
	attack=2
	isHS=0
	isBoss=1
	New()
		tcrimsons++
		src.SPEED1 = 5
		src.SPEED2 = 15
		..()
		if(Difficulty=="Easy")
			src.maxhealth=rand(1000,1550)
			src.Get_Target()
			src.health=src.maxhealth
			spawn()src.Walk()
		else if(Difficulty=="Medium")
			src.maxhealth=rand(2075,2550)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Hard")
			src.maxhealth=rand(3075,3575)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Extreme")
			src.maxhealth=rand(5100,5950)
			src.health=src.maxhealth
			src.attack+=1
			src.Get_Target()
			spawn()src.Walk()

//CEREBUS AI
mob/Monster/Cerberus
	icon='Cerberus.dmi'
	icon_state="normal"
	see_in_dark=10
	resistance = list("acid" = 320)
	attack=2
	isHS=0
	isBoss=1
	New()
		tcerberuss++
		src.SPEED1 = 4
		src.SPEED2 = 12
		..()
		if(Difficulty=="Easy")
			src.maxhealth=rand(1500,1550)
			src.Get_Target()
			src.health=src.maxhealth
			spawn()src.Walk()
		else if(Difficulty=="Medium")
			src.maxhealth=rand(1575,1650)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Hard")
			src.maxhealth=rand(1675,1775)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Extreme")
			src.maxhealth=rand(2000,2550)
			src.health=src.maxhealth
			src.attack+=1
			src.Get_Target()
			spawn()src.Walk()


//Wolf AI
mob/Monster/Wolf
	see_in_dark=10
	resistance = list("acid" = 320)
	attack=2
	isBoss=1
	isHS=0
	New()
		src.SPEED1 = 4
		src.SPEED2 = 18
		twolves++
		..()
		icon='Wolf.dmi'
		icon_state="normal[rand(1,2)]"
		if(Difficulty=="Easy")
			src.maxhealth=rand(6000,8050)
			src.Get_Target()
			src.health=src.maxhealth
			spawn()src.Walk()
		else if(Difficulty=="Medium")
			src.maxhealth=rand(8075,10150)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Hard")
			src.maxhealth=rand(10075,12175)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Extreme")
			src.maxhealth=rand(12100,15150)
			src.health=src.maxhealth
			src.attack+=1
			src.Get_Target()
			spawn()src.Walk()
//SPIDER AI
mob/Monster/Spider
	see_in_dark=10
	resistance = list("acid" = 320)
	attack=2
	isBoss=1
	isHS=0
	New()
		src.SPEED1 = 3
		src.SPEED2 = 20
		tspiders++
		..()
		icon='Spider.dmi'
		icon_state="normal[rand(1,4)]"
		if(Difficulty=="Easy")
			src.maxhealth=rand(3500,3550)
			src.Get_Target()
			src.health=src.maxhealth
			spawn()src.Walk()
		else if(Difficulty=="Medium")
			src.maxhealth=rand(4575,4650)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Hard")
			src.maxhealth=rand(5675,5775)
			src.health=src.maxhealth
			src.Get_Target()
			spawn()src.Walk()
		else if(Difficulty=="Extreme")
			src.maxhealth=rand(6000,7550)
			src.health=src.maxhealth
			src.attack+=1
			src.Get_Target()
			spawn()src.Walk()