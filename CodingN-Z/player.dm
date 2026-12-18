mob/player/client/proc
	get_macro_page()
		var/html={"
			<html>
			<head>
			<title>Speech Macros</title>
			</head>
			<body>
			<form method=get action=''>
			<input type=hidden name=src value=\ref[src]>
			<style type="text/css">
				body{background-color: black; color: white}
				input{background-color: white ;color: black; border-color: grey}
				select{background-color: white ;color: black}
				radio{background-color: black; color: black}
			</style>
			<center><big><b><u>Speech Macros</u></b></big></center>
			<br>
			<table cellpadding="3" cellspacing="6" border="1" align="center">
			<td>
			<table cellpadding="3" cellspacing="0" border="0" align="center">
			"}
		for(var/i=1,i<=8,i++)
			var/direc = "F[i]"
			html+={"
				<tr>
					<td>F[i]:</td><td><input type="text" name="f[i]" value="[src.scommand[direc]]" maxlength="30" size="38"></td>
				</tr>
				"}
		html+={"
			</td>
			</table>
			<input type="hidden" name="action" value="speech_macros">
			<center><input type="submit" value="Submit"> - <input type="reset" value="Reset"></center>
			</table>
			</form>
			</body>
			</html>
			"}
		return html
	schecker()
		if(!src)return null
		if(src.cash>(maxcash+1)||src.maxitems>=9||src.chest_capacity>=7)return 1
		if(length(src.item_save))
			for(var/obj/Pickup/Guns/G in src.item_save)
				if(!G)continue
				if(G.check_upgrades())
					return 1
		if(length(src.chest))
			for(var/obj/Pickup/Guns/G in src.chest)
				if(!G)continue
				if(G.check_upgrades())
					return 1
	target(atom/M)
		if(src.enemy_marker)del(src.enemy_marker)
		src.enemy_marker=image(src.tcc,M)
		src<<src.enemy_marker
	check_items()
		var/count=(length(src.contents)-1)
		if(count>=src.maxitems)
			return 0
		else return 1
	update_items(itype=0)
		src.items=(length(src.contents)-1)
		if(!itype&&src.inventory)src.updateihud(1,1)
	healthbar()
		src.overlays -= src.hpbar
		src.hpbar.icon_state = "[src.lastvital]"
		src.overlays += src.hpbar
	reload()
		if(src.weapon&&src.weapon2)
			var/i=src.weapon
			var/i2 =src.weapon2
			src<<"<i>Reloading..."
			if(src.weapon.spread)
				var/take=src.weapon.mclip
				take-=src.weapon.clip
				if(src.weapon.ammo<take)take=src.weapon.ammo
				for(var/r=1,r<=take, r++)
					if(!src.weapon||i != src.weapon)break
					src.weapon.clip++
					src.weapon.suffix="[src.weapon.clip]/[src.weapon.mclip]"
					view(src)<<sound(src.weapon.shell_reload_sound,0,volume=(80-master_vol))
					src.weapon.ammo--
					sleep(round(src.weapon.reload_time/3))
				spawn(2)
					if(src.weapon && i == src.weapon)
						view(src)<<sound(src.weapon.reload_sound,0,volume=(80-master_vol))
				if(src.weapon.ammo)
					take=src.weapon2.mclip
					take-=src.weapon2.clip
					if(src.weapon.ammo<take)take=src.weapon.ammo
					for(var/r2 =1,r2<=take, r2++)
						if(!src.weapon||i != src.weapon||!src.weapon2||i2 != src.weapon2)break
						src.weapon2.clip++
						src.weapon2.suffix="[src.weapon2.clip]/[src.weapon2.mclip]"
						view(src)<<sound(src.weapon2.shell_reload_sound,0,volume=(80-master_vol))
						src.weapon.ammo--
						sleep(round(src.weapon2.reload_time/3))
					sleep(2)
					if(src.weapon2 && i2 == src.weapon2)
						view(src)<<sound(src.weapon2.reload_sound,0,volume=(80-master_vol))
				else sleep(2)
				src<<"<i>...Reloaded"
			if(src.weapon.spread2)
				sleep((src.weapon.reload_time+src.weapon2.reload_time))
				if(i==src.weapon&&i2 ==src.weapon2)
					view(src)<<sound(src.weapon.reload_sound,0,volume=(80-master_vol))
					var/take=src.weapon.mclip
					take-=src.weapon.clip
					if(src.weapon.ammo<take)take=src.weapon.ammo
					src.weapon.clip+=take
					src.weapon.suffix="[src.weapon.clip]/[src.weapon.mclip]"
					src.weapon.ammo-=take
					if(src.weapon.ammo)
						view(src)<<sound(src.weapon2.reload_sound,0,volume=(80-master_vol))
						take=src.weapon2.mclip
						take-=src.weapon2.clip
						if(src.weapon.ammo<take)take=src.weapon.ammo
						src.weapon2.clip+=take
						src.weapon2.suffix="[src.weapon2.clip]/[src.weapon2.mclip]"
						src.weapon.ammo-=take
				src<<"<i>...Reloaded"
			if(src.weapon.reload1)
				var/take=src.weapon.mclip
				take-=src.weapon.clip
				if(src.weapon.ammo<take)take=src.weapon.ammo
				for(var/r=1,r<=take, r++)
					if(!src.weapon||i != src.weapon)break
					src.weapon.clip++
					src.weapon.suffix="[src.weapon.clip]/[src.weapon.mclip]"
					view(src)<<sound(src.weapon.shell_reload_sound,0,volume=(80-master_vol))
					src.weapon.ammo--
					sleep(round(src.weapon.reload_time/3))
				spawn(2)
					if(src.weapon && i == src.weapon)
						view(src)<<sound(src.weapon.reload_sound,0,volume=(80-master_vol))
				if(src.weapon.ammo)
					take=src.weapon2.mclip
					take-=src.weapon2.clip
					if(src.weapon.ammo<take)take=src.weapon.ammo
					for(var/r2 =1,r2<=take, r2++)
						if(!src.weapon||i != src.weapon||!src.weapon2||i2 != src.weapon2)break
						src.weapon2.clip++
						src.weapon2.suffix="[src.weapon2.clip]/[src.weapon2.mclip]"
						view(src)<<sound(src.weapon2.shell_reload_sound,0,volume=(80-master_vol))
						src.weapon.ammo--
						sleep(round(src.weapon2.reload_time/3))
					sleep(2)
					if(src.weapon2 && i2 == src.weapon2)
						view(src)<<sound(src.weapon2.reload_sound,0,volume=(80-master_vol))
				else sleep(2)
				src<<"<i>...Reloaded"
			else
				sleep((src.weapon.reload_time+src.weapon2.reload_time))
				if(i==src.weapon&&i2 ==src.weapon2)
					view(src)<<sound(src.weapon.reload_sound,0,volume=(80-master_vol))
					var/take=src.weapon.mclip
					take-=src.weapon.clip
					if(src.weapon.ammo<take)take=src.weapon.ammo
					src.weapon.clip+=take
					src.weapon.suffix="[src.weapon.clip]/[src.weapon.mclip]"
					src.weapon.ammo-=take
					if(src.weapon.ammo)
						view(src)<<sound(src.weapon2.reload_sound,0,volume=(80-master_vol))
						take=src.weapon2.mclip
						take-=src.weapon2.clip
						if(src.weapon.ammo<take)take=src.weapon.ammo
						src.weapon2.clip+=take
						src.weapon2.suffix="[src.weapon2.clip]/[src.weapon2.mclip]"
						src.weapon.ammo-=take
				src<<"<i>...Reloaded"
		else if(src.weapon)
			var/i=src.weapon
			src<<"<i>Reloading..."
			if(src.weapon.spread)
				var/take=src.weapon.mclip
				take-=src.weapon.clip
				if(src.weapon.ammo<take)take=src.weapon.ammo
				for(var/r=1,r<=take, r++)
					if(!src.weapon||i != src.weapon)break
					src.weapon.clip++
					src.weapon.suffix="[src.weapon.clip]/[src.weapon.mclip]"
					view(src)<<sound(src.weapon.shell_reload_sound,0,volume=(80-master_vol))
					src.weapon.ammo--
					sleep(round(src.weapon.reload_time/3))
				sleep(2)
				if(src.weapon && i == src.weapon)
					view(src)<<sound(src.weapon.reload_sound,0,volume=(80-master_vol))
				src<<"<i>...Reloaded"
			else
				sleep(src.weapon.reload_time)
				if(i==src.weapon&&!src.weapon2)
					view(src)<<sound(src.weapon.reload_sound,0,volume=(80-master_vol))
					var/take=src.weapon.mclip
					take-=src.weapon.clip
					if(src.weapon.ammo<take)take=src.weapon.ammo
					src.weapon.clip+=take
					src.weapon.suffix="[src.weapon.clip]/[src.weapon.mclip]"
					src.weapon.ammo-=take
					src<<"<i>...Reloaded"
		sleep(10)
	create_tag(var/t)
		var/obj/O=new/obj
		O.icon='icons/teamtags.dmi'
		O.icon_state="[t]"
		O.pixel_y=17
		O.layer=6
		src.overlays+=O
	spec_eye(var/dire)
		if(!dire)return
		switch(dire)
			if(1)
				if((src.eye_y+1)<=world.maxy)
					src.eye_y++
			if(2)
				if((src.eye_y-1)>0)
					src.eye_y--
			if(3)
				if((src.eye_x+1)<=world.maxx)
					src.eye_x++
			if(4)
				if((src.eye_x-1)>0)
					src.eye_x--
		src.client.eye=locate(src.eye_x,src.eye_y,src.eye_z)
	addname(var/text)
		var/text_len=length(text)
		text_len=round(length(text)/2)
		var/leftspot=round(text_len*-3.65)
		for(var/i=1,i<=length(text),i++)
			var/T=copytext(text,i,i+1)
			if(T==" "){leftspot+=4;continue}
			else
				var/obj/N=new/obj/name
				N.pixel_x=leftspot
				N.icon_state="[T]"
				src.overlays+=N
				leftspot+=4
	screen_update()
		if(src.gamein && !GameOver)
			if(src.infection!=src.lastinfn)
				src.lastinfn=src.infection
				src.update_hud(1)
			if(src.kills != src.lastkilln)
				src.lastkilln=src.kills
				src.update_hud(2)
			if(src.cash != src.lastcashn)
				src.lastcashn=src.cash
				src.update_hud(3)
			if(src.LS_Icon)
				var/message="Fine"
				if(src.health<=round(src.maxhealth/2.5))
					message="Danger"
				else if(src.health<=round(src.maxhealth/1.5))
					message="Caution"
				if(src.lastvital != message)
					src.lastvital = "[message]"
					src.healthbar()
					switch(message)
						if("Fine")src.LS_Icon.icon='icons/lifespan(1).dmi'
						if("Caution")src.LS_Icon.icon='icons/lifespan(2).dmi'
						if("Danger")src.LS_Icon.icon='icons/lifespan(3).dmi'
			if(src.weapon)
				if(src.weapon.clip != src.lastclipn)
					src.lastclipn = src.weapon.clip
					src.update_hud(4)
				if(src.weapon2)
					if(src.weapon2.clip != src.lastclipn2)
						src.lastclipn2 = src.weapon2.clip
						src.update_hud(5)
		spawn(20) src.screen_update()
mob/player/client
	see_in_dark=4
	Death()
		if(!src.gamein)return
		if(src.deadexpl)
			var/obj/A = new()
			A.loc = src.loc
			A.BlowUp(8,2275,src)
		src.Remove_Perk()
		src.gamein=0
		src.weapon=null
		src.weapon2 =null
		if(src.incar)
			if(src.incar.main.topright.topright==src)
				src.incar.main.topright.topright=0
				if(src.incar.main.driver)
					if(src in src.incar.main.driver.trspot)
						src.incar.main.driver.trspot-=src
			else if(src.incar.main.bottomright.bottomright==src)
				src.incar.main.bottomright.bottomright=0
				if(src.incar.main.driver)
					if(src in src.incar.main.driver.brspot)
						src.incar.main.driver.brspot-=src
			else if(src.incar.main.bottomleft.bottomleft==src)
				src.incar.main.bottomleft.bottomleft=0
				if(src.incar.main.driver)
					if(src in src.incar.main.driver.blspot)
						src.incar.main.driver.blspot-=src
			src.invisibility=0
			src.incar=0
		else if(src.driver)
			src.driver.main.driver=0
			src.driver=0
			src.tlspot=new/list()
			src.trspot=new/list()
			src.blspot=new/list()
			src.brspot=new/list()
			src.invisibility = 0
		if(src.sniper_mode)
			src.sniper_mode = 0
			src.client.eye = src
			src.eye_x=10
			src.eye_y=10
			src.eye_z=1
		src.hideunhide_hud(2,1,null)
		if(src.inventory)
			src.inventory=0
			src.updateihud(2)
			src.inventoryo(2)
		if(src.enemy_marker)del(src.enemy_marker)
		if(length(src.under_command))src.under_command=new/list()
		if(src.gender=="female")world<<"<b>*([src]) Screams for her life! ([src.kills] Kills)*"
		else world<<"<b>*([src]) Screams for his life! ([src.kills] Kills)*"
		check_r("[src.team]")
		src.mouse_over_pointer=null
		if(!pz||gamemode=="Team Survival")
			src.icon=null
			src.icon_state=null
			src.invisibility=1
			src.watch=1
			src.eye_x=src.x
			src.eye_y=src.y
			src.eye_z=src.z
			src.see_in_dark=14
			src.sight=SEE_MOBS
			src.client.eye=locate(src.eye_x,src.eye_y,src.eye_z)
			var/list/tscreen = new/list()
			for(var/turf/Locations/Title/L in world)
				tscreen += L
			src.loc=pick(tscreen)
			src.verbs+=/mob/Ogame/verb/Observe
		else
			if(src.kills>=15000)
				src.isHS=0
				src.isBoss=1
				var/i2 =rand(1,2)
				if(i2 ==1){src.icon='icons/Rape Bosses/WeskerBoss.dmi';src.maxhealth=1.#INF;src.health=1.#INF;src.walkdelay=0}
				if(i2 ==2){src.icon='icons/Rape Bosses/Abomination.dmi';src.maxhealth=1.#INF;src.health=1.#INF;src.walkdelay=0}
				if(i2 ==3){src.icon='icons/Rape Bosses/Wesker_Dragon Icon.dmi';src.maxhealth=1.#INF;src.health=1.#INF;src.walkdelay=0}
				if(i2 ==4){src.icon='icons/Rape Bosses/Mr.X Mutated.dmi';src.maxhealth=1.#INF;src.health=1.#INF;src.walkdelay=0}

			else if(src.kills>=4000)
				src.isHS=0
				src.isBoss=1
				var/i2 =rand(1,18)
				if(i2 ==1){src.icon='icons/Bosses/Hypnos Tyrant.dmi';src.maxhealth=17000;src.walkdelay=2}
				if(i2 ==2){src.icon='icons/Bosses/Thanatos.dmi';src.maxhealth=12000;src.walkdelay=1}
				if(i2 ==3){src.icon='icons/Bosses/AlexiaAshford.dmi';src.maxhealth=15000;src.walkdelay=1}
				if(i2 ==4){src.icon='icons/Bosses/William Birkin.dmi';src.maxhealth=13000;src.walkdelay=2}
				if(i2 ==5){src.icon='icons/Bosses/Troll.dmi';src.maxhealth=11000;src.walkdelay=3}
				if(i2 ==6){src.icon='icons/Bosses/Morpheus Tyrant.dmi';src.maxhealth=12500;src.walkdelay=2}
				if(i2 ==7){src.icon='icons/Bosses/Nemises.dmi';src.maxhealth=10000;src.walkdelay=2}
				if(i2 ==8){src.icon='icons/Bosses/Tyrant.dmi';src.maxhealth=9000;src.walkdelay=1}
				if(i2 ==9){src.icon='icons/Bosses/Mr.X.dmi';src.maxhealth=12000;src.walkdelay=3}
				if(i2 ==10){src.icon='icons/Bosses/Yawn.dmi';src.maxhealth=13000;src.walkdelay=2}
				if(i2 ==11){src.icon='icons/Bosses/Shadow_Krauser.dmi';src.maxhealth=23000;src.walkdelay=1}
				if(i2 ==12){src.icon='icons/Bosses/DevilJester.dmi';src.maxhealth=18000;src.walkdelay=1}
				if(i2 ==13){src.icon='icons/Bosses/Garrador.dmi';src.maxhealth=13000;src.walkdelay=1}
				if(i2 ==14){src.icon='icons/Bosses/Krauser_Boss.dmi';src.maxhealth=19000;src.walkdelay=2}
				if(i2 ==15){src.icon='icons/Bosses/Lisa_Trevor.dmi';src.maxhealth=14000;src.walkdelay=3}
				if(i2 ==16){src.icon='icons/Bosses/Tyrant2.dmi';src.maxhealth=10000;src.walkdelay=3}
				if(i2 ==17){src.icon='icons/Bosses/Bitores Mendez.dmi';src.maxhealth=15000;src.walkdelay=2}
				if(i2 ==18){src.icon='icons/Bosses/Bitores Mendez 2.dmi';src.maxhealth=20000;src.walkdelay=2}
				src.icon_state="normal"
			else if(src.kills>=700)
				src.isHS=0
				src.icon='Cerberus.dmi'
				src.maxhealth=4000
				src.walkdelay=2
				src.icon_state="normal"
				src.isBoss=1
			else if(src.kills>=500)
				src.isHS=0
				src.icon='Spider.dmi'
				src.maxhealth=3000
				src.walkdelay=2
				src.icon_state="normal"
			else if(src.kills>=400)
				src.isHS=0
				src.icon='Crimson2.dmi'
				src.maxhealth=2000
				src.walkdelay=2
				src.icon_state="normal"
			else if(src.kills>=300)
				src.isHS=0
				src.icon='Crimson.dmi'
				src.maxhealth=1500
				src.walkdelay=2
				src.icon_state="normal"
			else if(src.kills>=200)
				src.isHS=0
				src.icon='Wolf.dmi'
				src.maxhealth=1000
				src.walkdelay=3
				src.icon_state="normal"
			else if(src.kills>=180)
				src.isHS=0
				src.resistance = list("fire" = 240, "acid" = 320)
				if(Difficulty=="Easy")src.maxhealth=rand(500,550)
				else if(Difficulty=="Medium")src.maxhealth=rand(575,650)
				else if(Difficulty=="Hard")src.maxhealth=rand(675,775)
				else if(Difficulty=="Extreme")src.maxhealth=rand(700,850)
				src.icon='Hunter.dmi'
				src.icon_state="normal"

			else if(src.kills<=150)
				src.isHS=0
				if(Difficulty=="Easy")src.maxhealth=rand(285,495)
				else if(Difficulty=="Medium")src.maxhealth=rand(360,485)
				else if(Difficulty=="Hard")src.maxhealth=rand(485,535)
				else if(Difficulty=="Extreme")src.maxhealth=rand(485,635)
				src.icon='licker.dmi'
				src.icon_state="normal"
				src.walkdelay=1

			else if(src.kills<=70)
				src.isHS=1
				src.walkdelay=2
				if(Difficulty=="Easy")src.maxhealth=rand(250,300)
				else if(Difficulty=="Medium")src.maxhealth=rand(275,375)
				else if(Difficulty=="Hard")src.maxhealth=rand(475,575)
				else if(Difficulty=="Extreme"){src.maxhealth=rand(600,775);src.isHS=0}
				var/randomer=rand(1,15)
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
			src.health=src.maxhealth
			if(length(spawn_zone))
				src.loc=pick(spawn_zone)
			src.alignment=1
			src.overlays -= src.hpbar
			src.see_in_dark=12
			src.sight=SEE_MOBS
