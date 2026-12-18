mob/player/client/var
	perk1 = "Vaccine"
	perk2 = "Demoman"
	perk3 = "Commander"
	damageadd = 0
	exp_mult = 2
	infdelay = 0
	ammoadd = 0
	expadd = 0
	deadexpl = 0
	heal_loop = 0
	adren_loop = 0
	bleed_loop = 0

obj/perk
	perkholder
		icon = 'Perk Icons.dmi'
		icon_state = "Perkholder"
		layer = MOB_LAYER+99999

	perk
		icon = 'Perk Icons.dmi'
		icon_state = "Perkholder"
		layer = MOB_LAYER+99999
mob/player/client/proc
	Perk_Loop()
		spawn()src.Perk1()
		spawn()src.Perk2()
		spawn()src.Perk3()
	Perk1()
		switch(src.perk1)
			if("Berserker")
				src.maxhealth += 26
				src.health = src.maxhealth
				src.damageadd += 50
				src.client.view -= 2
				src.walkdelay += 1.5
				src.resist_inf -= 40
			if("Vaccine")
				src.resist_inf -= 45
				src.infdelay = 50
			if("F.N.G")
				src.exp_mult = 0
				src.maxhealth = 30
				src.health = src.maxhealth
				src.ammoadd += 100
				src.damageadd += 30
			if("T for Turtle Virus")
				src.damageadd -= 50
				src.infdelay = 50
				src.heal_loop++
				while(!GameOver && src.gamein==1 && !src.alignment && src.heal_loop<=1)
					if(src.health<src.maxhealth)
						src.health++
					sleep(100)
				src.heal_loop--
			if("Stack Up")
				src.heal_loop++
				while(!GameOver && src.gamein==1 && !src.alignment && src.heal_loop<=1)
					for(var/mob/player/client/M in view(src))
						if(M==src)continue
						if(src.health<src.maxhealth)
							src.health++
					sleep(100)
				src.heal_loop--
	Perk2()
		switch(src.perk2)
			if("Demoman")
				src.expadd += 3
			if("Packmule")
				src.ammoadd += 500
			if("Martyrdom")
				src.deadexpl += 1
			if("Grenadeir")
				src.grenade += 40
				src.ammoadd -= 100
			if("Bleed")
				src.damageadd +=50
				src.resist_inf -=95
				src.bleed_loop ++
				while(!GameOver && src.gamein==1 && !src.alignment && src.bleed_loop<=1)
					if(src.health>1)
						src.health--
					sleep(100)
				src.bleed_loop --
	Perk3()
		switch(src.perk3)
			if("Commander")
				src.bhcommand = -2
				src.acommand = -2
			if("Keen to Win")
				src.maxhealth -= 5
				src.health = src.maxhealth
			if("Eagle Vision")
				src.client.view += 3
				src.see_in_dark = 14
				src.sight = SEE_MOBS
			if("Adrenaline")
				src.adren_loop++
				var/added1 = 0
				var/added2 = 0
				var/added3 = 0
				while(!GameOver && src.gamein==1 && !src.alignment && src.adren_loop<=1)
					if(src.health == 1 && !added1 && added2 && added3)
						src.walkdelay -= 0.4
						src.damageadd += 30
						added1 = 1
					else if(src.health<=(src.maxhealth/3) && !added2 && added3)
						src.walkdelay -= 0.5
						src.damageadd += 30
						added2 = 1
					else if(src.health<=(src.maxhealth/2) && !added3)
						src.walkdelay -= 1
						src.damageadd += 30
						added3 = 1
					if(added1)
						if(src.health> 1)
							src.damageadd-=30
							src.walkdelay += 0.4
							added1 =0
					if(added2)
						if(src.health>(src.maxhealth/3))
							src.damageadd-=30
							src.walkdelay += 0.5
							added2 =0
					if(added3)
						if(src.health>(src.maxhealth/2))
							src.damageadd-=30
							src.walkdelay += 1
							added3 =0
					if(src.walkdelay<0)src.walkdelay=0
					sleep(1)
				src.adren_loop--

			if("Marathon")
				src.walkdelay-=1.5
				if(src.walkdelay<0)src.walkdelay=0
	Remove_Perk()
		for(var/obj/perk/P in src.client.screen)
			if(P)del(P)
	Add_Perk_Holders()
		for(var/i=3,i>0,i--)
			var/obj/perk/perkholder/N = new()
			src.client.screen+=N
			N.screen_loc = "[i],15"
	Perk_Hud()
		var/obj/perk/perk/P1 = new()
		P1.icon_state = src.perk1
		src.client.screen+=P1
		P1.screen_loc = "1,15"


		var/obj/perk/perk/P2 = new()
		P2.icon_state = src.perk2
		src.client.screen+=P2
		P2.screen_loc = "2,15"


		var/obj/perk/perk/P3 = new()
		P3.icon_state = src.perk3
		src.client.screen+=P3
		P3.screen_loc = "3,15"
/*Perks:
Teir 1: (Aimed at keeping you alive longer)
Berserkur = Lowered vision (View) but increased damage and health
Vaccine = Lowered chance of getting infection
FNG(Fucking New Guy) = Reduces all exp to 0, but allowed increased damage, ammo and health
T for Turtle Virus = Health slowly regenerates and infection is slowed down
Stack Up = Health slowly regenerates depending on how many players are around you

Teir 2: (Aimed at getting you more kills)
Demoman = Increased explosion radius
Packmule = Ammo x 2
Out with a Bang = When you die, you explode
Grenadier = Start off with and can hold 40 grenades
Bleed = Your health will always slowly drain down to 1, but zombies will be more attracted to you, you will not get infected and your damage is increased

Teir 3: (Aimed at making you more agile)
Commander = More controlled NPCs
Keen to Win = Increased exp but lowered health
Hawk Eye = Increased view- Changed to:
Eagle Vision = Can see darkened areas and increased view

Adrenaline = Increased speed and damage when low on health
Night Vision = Can see darkened areas, removed, added:
Sprint = Increased speed

Not allowed together:
Vaccine and Bleed
T for Turtle Virus and Bleed
FNG(Fucking New Guy) and Keen to Win
Hawk Eye and Berserkur
*/

obj/NPC
	Perk_Changer
		name="Specialist"
		icon='icons/Merchant.dmi'
		density=1
		icon_state="normal"
		density=1
		var/list
			perks_life = list("Berserkur","Vaccine","F.N.G","T for Turtle Virus","Stack Up")
			perks_kills = list("Demoman","Packmule","Out with a Bang","Grenadeir","Bleed")
			perks_ability = list("Commander","Keen to Win","Eagle Vision","Adrenaline","Sprint")
		verb/Change_Perks()
			set src in oview(1)
			var/mob/player/client/M = usr
			if(M.shopping||M.tm_inmenu)return
			M.shopping = 1
			start
			M.Remove_Perk()
			M.Add_Perk_Holders()
			M.Perk_Hud()
			var/tmp/list
				perk1 = list("<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=1>Berserker</a>\] You will have increased damage and health, but less view and speed</td></tr><br>",\
							 "<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=2>Vaccine</a>\] You will be infected much less and it will increase less</td></tr><br>",\
							 "<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=3>F.N.G</a>\] You will Not gain any exp, but you will have more ammo, health and damage</td></tr><br>",\
							 "<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=4>T for Turtle Virus</a>\] You will slowly Regen health, but do less damage</td></tr><br>",\
							 "<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=5>Stack Up</a>\] You will slowly Regen health depending on how many people are on your screen</td></tr>")

				perk2 = list("<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=1>Demoman</a>\] Increased Explosion Radius</td></tr><br>",\
							 "<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=2>Packmule</a>\] Increased Ammo</td></tr><br>",\
							 "<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=3>Martyrdom</a>\] When you die, YOU ASPLODE</td></tr><br>",\
							 "<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=4>Grenadeir</a>\] Grenades Galore, but less ammo</td></tr><br>",\
							 "<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=5>Bleed</a>\] Your health will always drain to 1, but you will have more damage, and zombies will be more attracted to you</td></tr>")

				perk3 = list("<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=1>Commander</a>\] Can command more Turrets</td></tr><br>",\
							 "<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=2>Keen to Win</a>\] More exp, but less health</td></tr><br>",\
							 "<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=3>Eagle Vision</a>\] Much more View and can see darkened areas</td></tr><br>",\
							 "<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=4>Adrenaline</a>\] The lower your health, the faster and more damage you will do</td></tr><br>",\
							 "<tr align=left bgcolor=[SUBBGCOLORWINDOW]><td align=left>\[<a href=?src=\ref[M];action=i;i=5>Marathon</a>\] Weeeee!</td></tr>")
			if(!src||!M)return
			if(!(src in oview(1))||GameOn!=1){M.shopping=0;return}
			switch(tm_option(M,null,"Looking to change yer perks? Changes won't take place untill next round.","Specialist","300x340",list("Change Life Perk","Change Kill Perk","Change Ability Perk","Leave"),"select list"))
				if("1")
					if(!src||!M)return
					if(!(src in oview(1))||GameOn!=1){M.shopping=0;return}
					var/confirm = tm_option(M,null,"What perk solider?","Specialist","300x340",perk1,"select custom list")
					if(confirm)


						if(src.perks_life[confirm] == "Vaccine")
							if(M.perk2 == "Bleed")
								M<<"Sorry, you're not allowed Vaccine and Bleed!"
								goto start

						else if(src.perks_life[confirm] == "T for Turtle Virus")
							if(M.perk2 == "Bleed")
								M<<"Sorry, you're not allowed T for Turtle Virus and Bleed!"
								goto start

						else if(src.perks_life[confirm] == "Stack Up")
							if(M.perk2 == "Bleed")
								M<<"Sorry, you're not allowed Stack Up and Bleed!"
								goto start

						else if(src.perks_life[confirm] == "Berserker")
							if(M.perk3 == "Eagle Vision")
								M<<"Sorry, you're not allowed Berserkur and Eagle Vision, what are you? Blind?"
								goto start

						else if(src.perks_life[confirm] == "F.N.G")
							if(M.perk3 == "Keen to Win")
								M<<"Sorry, you're not allowed F.N.G and Keen to Win, you fuckin new guy!"
								goto start


						M.perk1 = src.perks_life[confirm]
						M<<"Your life perk has been changed to [src.perks_life[confirm]]"
						goto start
				if("2")
					if(!src||!M)return
					if(!(src in oview(1))||GameOn!=1){M.shopping=0;return}
					var/confirm = tm_option(M,null,"What perk solider?","Specialist","300x340",perk2,"select custom list")
					if(confirm)


						if(src.perks_kills[confirm] == "Bleed")
							if(M.perk1 == "Vaccine")
								M<<"Sorry, you're not allowed Bleed and Vaccine!"
								goto start

						else if(src.perks_kills[confirm] == "Bleed")
							if(M.perk1 == "T for Turtle Virus")
								M<<"Sorry, you're not allowed Bleed and T for Turtle Virus!"
								goto start

						else if(src.perks_kills[confirm] == "Bleed")
							if(M.perk2 == "Stack Up")
								M<<"Sorry, you're not allowed Bleed and Stack Up!"
								goto start


						M.perk2 = src.perks_kills[confirm]
						M<<"Your kill perk has been changed to [src.perks_kills[confirm]]"
						goto start
				if("3")
					if(!src||!M)return
					if(!(src in oview(1))||GameOn!=1){M.shopping=0;return}
					var/confirm = tm_option(M,null,"What perk solider?","Specialist","300x340",perk3,"select custom list")
					if(confirm)



						if(src.perks_ability[confirm] == "Eagle Vision")
							if(M.perk1 == "Berserker")
								M<<"Sorry, you're not allowed Eagle Vision and Berserkur, what are you? Blind?"
								goto start

						else if(src.perks_ability[confirm] == "Keen to Win")
							if(M.perk1 == "F.N.G")
								M<<"Sorry, you're not allowed Keen to Win and F.N.G, you fuckin noob guy!"
								goto start

						M.perk3 = src.perks_ability[confirm]
						M<<"Your ability perk has been changed to [src.perks_ability[confirm]]"
						goto start
				else
					M.shopping=0;return
