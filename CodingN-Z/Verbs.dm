turf
	Locations
		Title
			layer = 9999999
		StartRoom
		Mayham_Start
		AdminRoom
		OwnerRoom
		teir1
		teir2
		teir3
		teir4
		Red/icon_state="red"
		Blue/icon_state="blue"
		New()
			..()
			icon_state = null

mob/Ogame/verb
	Observe()
		var/mob/player/client/PC=usr
		if(GameOver)return
		if(PC.watch)
			PC.client.eye=PC
			PC.watch=0
			PC.eye_x=10
			PC.eye_y=10
			PC.eye_z=1
			PC.see_in_dark=4
			PC.sight=null
			PC<<sound(null)
			if(PC.music)PC<<sound(pick(rand_title_music),1,volume=70)
			PC<<"You stop observing."
		else
			var/list/startlist=new/list()
			for(var/turf/Locations/Mayham_Start/L in world)
				startlist+=L
			if(!length(startlist)){info(null,list(src),"* error! start location was not found. *");return}
			var/turf/T=pick(startlist)
			PC.watch=1
			PC<<sound(null)
			if(PC.music)PC<<sound(Current_Music,1,volume=70)
			//else PC<<sound(MUSIC_MZ,1,volume=70)
			PC.eye_x=T.x
			PC.eye_y=T.y
			PC.eye_z=T.z
			PC.client.eye=locate(PC.eye_x,PC.eye_y,PC.eye_z)
			PC.see_in_dark=14
			PC.sight=SEE_MOBS
			PC<<"You are observing."

mob/player/client/verb
	fire()
		set hidden=1
		if(GameOver||src.fired)return
		if(src.alignment)
			if(src.frozen)return
			src.fired=1
			spawn(6)src.fired=0
			range(4,src)<<sound(SOUND_ZATTACK,volume=(60-master_vol))
			flick("[src.icon_state]_attack",src)
			var/turf/T = get_step(src,src.dir)
			if(!T)return
			if(src.isBoss && T.density)
				T.health-=rand(3,6)
				if(T.health<=0)T.Death()
				return
			for(var/atom/movable/A in T)
				if(!A||!A.density)continue
				if(istype(A,/obj/Windows))
					if(A.density)
						A.health-=rand(1,2)
						if(A.health<=0)A.Death()
						else if(A.health<=3)A.icon_state="[A.name]broke"
						else if(A.health<=6)A.icon_state="[A.name]brok"
						else if(A.health<=8)A.icon_state="[A.name]bro"
						break
				else if(istype(A,/obj/Vehicle))
					var/obj/Vehicle/V=A
					if(A.density&&prob(80))
						V.main.health-=rand(0,4)
						if(V.main.health<=0){V.main.Death()}
						return
				else if(istype(A,/obj/Destructable_Obj/Chainlink_Fence))
					if(A.health>0&&A.density)
						A.pixel_x=rand(-2,2)
						spawn(2)if(A)A.pixel_x=0
						A.health-=rand(1,6)
						if(A.health<=0)A.Death()
						return
				else if(istype(A,/obj/Pushable_Obj))
					var/obj/O=A
					if(istype(A,/obj/Pushable_Obj/Pushable))
						if(prob(10))step(A,src.dir)
						else if(prob(15))if(!locate(/obj/Pushable_Obj) in src.loc)O.loc=src.loc
					else if(istype(A,/obj/Pushable_Obj/Destroyable))
						if(A.health>0&&A.density)
							A.health-=rand(1,3)
							if(A.health<=0)A.Death()
							return
				else if(istype(A,/obj/Door))
					var/obj/Door/D=A
					if(D.health>0&&D.density)
						orange(D,3)<<sound(SOUND_DOOR,0,volume=(50-master_vol))
						D.health-=rand(4,8)
						if(D.health<=0)D.Death()
						return
				else if(istype(A,/obj/Secured_Stuff/Big_Doors))
					var/obj/Secured_Stuff/Big_Doors/D=A
					if(D.health>0&&D.density)
						D.health-=rand(4,8)
						if(D.health<=0)D.Death()
						return
				else if(istype(A,/mob/player))
					var/mob/player/p=A
					if(!p.gamein)continue
					if(p.client)spawn()p:infection()
					p.health-=rand(1,2)
					if(p.health<=0)p.Death()
					return
		else if(src.weapon)
			if(!src.gamein||src.reloading)return
			if(src.weapon&&src.weapon2)
				if(src.weapon.clip<=0&&src.weapon2.clip<=0)
					if(src.weapon.ammo>=1){src.reloading=1;src.reload();src.reloading=0}
					return
			else if(src.weapon.clip<=0)
				if(src.weapon.ammo>=1){src.reloading=1;src.reload();src.reloading=0}
				return
			src.fired=1
			var/power=0
			var/obj/Pickup/Guns/G = src.weapon
			var/flickinge = G.flicker
			var/SPREAD = G.spread
			var/SPREAD2 = G.spread2
			if(src.weapon2)
				flickinge="ShootingDualL"
				if(src.weapon.clip<=0&&src.weapon2.clip>0){src.dualturn=1;G=src.weapon2;flickinge="ShootingDualR"}
				else if(!src.dualturn&&src.weapon2.clip>0){src.dualturn=1;G=src.weapon2;flickinge="ShootingDualR"}
				else src.dualturn=0
			switch(G.stype)
				if(1)
					spawn(7)src.fired=0
					G.clip--
					G.suffix="[G.clip]/[G.mclip]"
					range(7,src)<<sound(G.fire_sound,0,volume=(G.sound_wav-master_vol))
					if(!src.weapon2&&!src.flicking){src.flicking=1;flick(flickinge,src);spawn(2)src.flicking=0}
					power=round(rand(G.fire_power*1.4,G.fire_power*2.5))
				if(2)
					spawn(10)src.fired=0
					var/bullet=G.clip
					if(bullet>=3)bullet=3
					power=round((G.fire_power*bullet))
					if(src.weapon2)flick(flickinge,src)
					else if(!src.flicking){src.flicking=1;flick(flickinge,src);spawn(2)src.flicking=0}
					for(var/i=1,i<=bullet,i++)
						G.clip--
						G.suffix="[G.clip]/[G.mclip]"
						range(7,src)<<sound(G.fire_sound,0,volume=(G.sound_wav-master_vol))
						sleep(1)
				if(3)
					var/time=G.firerate
					if(prob(30))time++
					if(src.weapon2&&!G.fshoot){time=(time/2);if(time<=6)time=6}
					spawn(time)src.fired=0
					G.clip--
					G.suffix="[G.clip]/[G.mclip]"
					range(7,src)<<sound(G.fire_sound,0,volume=(G.sound_wav-master_vol))
					if(src.weapon2)flick(flickinge,src)
					else if(!src.flicking){src.flicking=1;flick(flickinge,src);spawn(2)src.flicking=0}
					power=(G.fire_power-rand(0,8))
				if(4)
					spawn(G.firerate)src.fired=0
					G.clip--
					G.suffix="[G.clip]/[G.mclip]"
					range(7,src)<<sound(G.fire_sound,0,volume=(G.sound_wav-master_vol))
					flick(flickinge,src)
					power=round(G.fire_power*rand(8,12))
				if(5)
					spawn(G.firerate)src.fired=0
					var/bullet=G.clip
					if(bullet>=2)bullet=2
					power=round((G.fire_power*bullet)*rand(8,11))
					if(!src.weapon2&&!src.flicking){src.flicking=1;flick(flickinge,src);spawn(2)src.flicking=0}
					for(var/i=1,i<=bullet,i++)
						G.clip--
						G.suffix="[G.clip]/[G.mclip]"
						range(7,src)<<sound(G.fire_sound,0,volume=(G.sound_wav-master_vol))
						sleep(2)
			if(G.projectile)
				var/obj/projectiles/O = new G.projectile
				O.owner = src
				O.density = 1
				O.loc = src.loc
				O.dir = src.dir
				spawn()O.projectile_loop()
			else
				power+=src.damageadd
				if(power<1)power=1
				for(var/obj/Windows/W in get_step(src,src.dir))
					if(W.density){W.Death();return}
				var/mob/c_target = null
				for(var/mob/M in oview(src))
					if(!M.alignment)continue
					c_target=M
					break
				if(c_target)
					src.target(c_target)
					src.dir = get_dir(src,c_target)
					if(!SPREAD)
						//new/obj/blood_effects/splatter(c_target.loc)
						if(prob(BLOODDROPRATE) && length(c_target.loc.overlays) < MAX_BLOOD)c_target.loc.overlays += new/obj/blood_effects/blood
						c_target.health-=power
						if(c_target.health<=0)
							src.kills++
							death_zombie(src.team,c_target)
					if(SPREAD2)
						var/dir_2 =turn(src.dir,-45)
						var/dir_3 =turn(src.dir,45)
						var/count=rand(2,3)
						for(var/mob/Z in oview(7,src))
							if(!Z.alignment)continue
							else if(!count)break
							if(get_dir(src,Z)==src.dir||get_dir(src,Z)==dir_2||get_dir(src,Z)==dir_3)
								//new/obj/blood_effects/splatter(Z.loc)
								if(prob(BLOODDROPRATE) && length(Z.loc.overlays) < MAX_BLOOD)Z.loc.overlays += new/obj/blood_effects/blood
								Z.health-=power
								if(Z.health<=0)
									src.kills++
									death_zombie(src.team,Z)
								count--
					else
						var/dir_2 =turn(src.dir,-45)
						var/dir_3 =turn(src.dir,45)
						var/count=rand(2,3)
						for(var/mob/Z in oview(7,src))
							if(!Z.alignment)continue
							else if(!count)break
							if(get_dir(src,Z)==src.dir||get_dir(src,Z)==dir_2||get_dir(src,Z)==dir_3)
								//new/obj/blood_effects/splatter(Z.loc)
								if(prob(BLOODDROPRATE) && length(Z.loc.overlays) < MAX_BLOOD)Z.loc.overlays += new/obj/blood_effects/blood
								Z.health-=power
								if(Z.health<=0)
									src.kills++
									death_zombie(src.team,Z)
								count--
	Jumper()
		set category = null
		set hidden = 1
		if(GameOver||nomounting||src.incar||src.driver||!src.gamein)return
		var/jumped = 0
		for(var/obj/Pushable_Obj/O in get_step(src,src.dir))
			if(!O||!O.density)break
			src.loc=O.loc
			jumped=1
			break
		if(!jumped)
			for(var/obj/Destructable_Obj/O in get_step(src,src.dir))
				if(!O||!O.density)break
				src.loc=O.loc
				jumped=1
				break
	ViewMotd()
		set category = "Commands"
		src<<browse(motd,"window=Motd;size=320x420;can_close=1;can_resize=1;can_minimize=1")

	Whisper()
		set category = "Commands"
		var/varPeople = list()

		for(var/mob/player/client/M in world)
			if(M.key) varPeople += M

		var/varTo = input("Who would you like to Whisper?","Whisper") in varPeople + list("Cancel")

		if(varTo == "Cancel")
			return

		var/varSay = input("What would you like to say to [varTo]?","Whisper") as text|null

		if(!varSay)
			spawn() alert("Your message may not be blank.")
			return

		if(lentext(varSay) > 750)
			spawn() alert("Your message can not exceed 750 characters.")
			varSay = copytext(varSay,1,750)

		src << "<font color = purple>To [varTo:name]: [varSay]"

		varTo << "<font color = #F819F5><font color = blue>[usr]</a></font> Whispers: [varSay]"
	Suicide()
		set category = "Commands"
		//set hidden = 1
		set desc = "Suicide"
		if(!src.gamein)
			src.verbs -= /mob/player/client/verb/Suicide
			return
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
		if(src.gender=="female")
			world <<"<b>[src]: Theres no point in living anymore."
			sleep(5)
			world <<"<b>*A Gunshot rings out*"
			sleep(5)
			world<<"<b>*([src]) Has taken her own life! ([src.kills] Kills)*"
		else
			world <<"<b>[src]: Theres no point in living anymore."
			sleep(5)
			world <<"<b>*A Gunshot rings out*"
			sleep(5)
			world<<"<b>*([src]) Has taken his own life! ([src.kills] Kills)*"
		check_r("[src.team]")
		src.mouse_over_pointer=null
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
		src.overlays=new/list()
		src.health=src.maxhealth
		if(length(spawn_zone))
			src.loc=pick(spawn_zone)
		src.alignment=1
		src.see_in_dark=12
		src.sight=SEE_MOBS

	Send_File(mob/person in view(usr),filez as file)
		set category = "Commands"
		switch(alert(person,"[usr] is trying to send you [filez].  Do you accept the file?","**File Transfer**","Yes","No"))
			if("Yes")
				alert(usr,"[person] accepted the file","File Accepted")
				person<<ftp(filez)
			if("No")
				alert(usr,"[person] declined the file","File Declined")

	Option()
		set category = "Commands"
		//set hidden = 1
		set desc = "Option settings."
		if(!src.ini_icon)return
		var/musics="Off"
		if(src.music)musics="On"
		var/gamestatpanel="Off"
		if(src.statgamep)gamestatpanel="On"
		var/itemstatpanel="No"
		if(src.statitem)itemstatpanel="Yes"
		switch(input("Select An Option","Select!")in list("Check Motd","Kill Ranks","Character Settings","Toggle Settings","Save & Reset","Cancel"))
			if("Character Settings")
				switch(input("Select An Option","Select")in list("Change Character",/*"Change Class",*/"Chat Options","Speech Macros","Cancel"))
					if("Change Character")
						if(!src.ini_icon)return
						if(!src.choose)
							src.choose=1
							if(src.pick_character())src<<"Your character will be changed next time you join."
							src.choose=0
						return
				//	if("Change Class")
				//		src.pick_character_stats()
					if("Chat Options")
						switch(input("Select Chat Option!","Select")in list("Change Name Color","Change Chat Color","Change Prefix","Change Prefix Color","Cancel"))
							if("Change Chat Color")
								var/CC = input(src,"Change To?","Color") as null|anything in color_list
								if(CC)
									var/bolded
									switch(input("Do you wanna bold your chat color as well?","Bold")in list("Yes","No"))
										if("Yes")
											src.bold="<b>"
											bolded="Yes"
										if("No")
											src.bold=null
											bolded="No"
									src.chat_color=color_list[CC]
									src<<"- Chat Color: ([src.chat_color]), Bold: ([bolded])"
							if("Change Name Color")
								var/NC = input(src,"Change To?","Color") as null|anything in color_list
								if(NC)
									src.name_color=color_list[NC]
									src<<"- Chat Color: ([src.name_color])"
							if("Change Prefix")
								src.prefix = input(src,"Set your prefix to? 1 - 5","Prefix",src.prefix) as null|text
								src.prefix = copytext(src.prefix,1,6)
								src<<"- Chat Prefix: {[src.prefix]}"
							if("Change Prefix Color")
								var/pc = input(src,"Set your prefix color to?","Prefix Color") as null|anything in color_list
								if(pc)
									src.prefix_color = color_list[pc]
									src<<"- Chat Prefix Color: {[pc]}"
					if("Speech Macros")
						var/html = src.get_macro_page()
						src<<browse(html)
						//src<<browse(html,"window=speech_macros;size=540x525;titlebar=1")
			if("Toggle Settings")
				switch(input("Toggle which settings On/Off?","Toggle")in list("Separate Item Panel([itemstatpanel])","GamePanel([gamestatpanel])","Music([musics])","Cancel"))
					if("Separate Item Panel(Yes)")
						src.statitem=0
					if("Separate Item Panel(No)")
						src.statitem=1
					if("GamePanel(On)")
						src.statgamep=0
					if("GamePanel(Off)")
						src.statgamep=1
					if("Music(Off)")
						src.music=1
						switch(GameOn)
							if(0)src<<sound(MUSIC_TITLE_THEME,1)
							if(1)
								if(src.gamein)src<<sound(Current_Music,1)
								else src<<sound(MUSIC_TITLE_THEME,1)
							if(2)
								if(src.gamein||src.watch)src<<sound(Current_Music,1)
								else src<<sound(MUSIC_TITLE_THEME,1)
					if("Music(On)")
						src.music=0
						src<<sound(null)
						src<<sound(null)
			if("Kill Ranks")
				var/ranktype=input(src,"View which ranks?","Choose")as null|anything in list("Easy","Medium","Hard","Extreme")
				if(ranktype)
					var/rankmap=input(src,"View for which map?","Choose")as null|anything in killrank_map_list
					if(rankmap)RankingDisplay(src,ranktype,rankmap)
			if("Check Motd")
				var/motd2 ={"
					<html>
					<title>Motd</title>
					<body>
					<STYLE>BODY{background-color: black; color:white}</STYLE>
					<center><u><font size=3><font color=green>Nazi Zombies</center></u></font></font size><p>

					[motdmessage]<p>
					</body>
					</html>
					"}
				src<<browse(motd2,"window=Motd;size=340x420;can_close=1;can_resize=1;can_minimize=1")
			if("Save & Reset")
				switch(input(src,"Select An Option","Select!")in list("Save","Reset","Cancel"))
					if("Save")
						src.save_game()
					if("Reset")
						src.reset_game()
	Save()
		set category = "Commands"
		set desc = "Saves your game"

		src.save_game()
		src << "Your Game Stats Have Been Saved!"
	/*Say(var/text as text)
		set category = "Commands"
		set name = "Say"
		set desc = "Sends a global message."
		var/list/world_list = new()
		for(var/mob/player/client/p in world)
			world_list+=p
		if(text)chat(src,world_list,text)*/

	Who()
		set category = "Commands"
		set desc = "See whos online."
		var/whom_list
		var/counter=0
		var/counter2 =0
		for(var/mob/player/client/M in world)
			if(!M||!M.client)continue
			var/vstatus="Dead"
			if(M.gamein){vstatus="Alive";counter++}
			else counter2++
			if (M.GM_Level >= 1 && !M.name_color)whom_list+="<font color=#FFFFFF><font size=3>- {[M.title]<font>}{Lvl: [M.level]}<font color=[M.prefix_color]>{[M.prefix]}</font color>[M.kname]{[M.key]}([M.kills]) - [vstatus]"+"</font>"+"<br>"+"<hr>"
			if (M.GM_Level >= 1 && M.name_color)whom_list+="<font size=3>- <font color=[M.name_color]>{[M.title]<font color=[M.name_color]>}{Lvl: [M.level]}<font color=[M.prefix_color]>{[M.prefix]}</font color>[M.kname]{[M.key]}([M.kills]) - [vstatus]"+"</font>"+"<br>"+"<hr>"
			if (M.GM_Level == 0 && !M.name_color)whom_list+="<font color=#FFFFFF><font size=3>- {Lvl: [M.level]}<font color=[M.prefix_color]>{[M.prefix]}</font color>[M.kname]{[M.key]}([M.kills]) - [vstatus]"+"</font>"+"<br>"+"<hr>"
			if (M.GM_Level == 0 && M.name_color)whom_list+="<font color=[M.name_color]><font size=3>- {Lvl: [M.level]}<font color=[M.prefix_color]>{[M.prefix]}</font color>[M.kname]{[M.key]}([M.kills]) - [vstatus]"+"</font>"+"<br>"+"<hr>"
		var/updates = {"<html>
		<head>
		<title>Who</title>
		</head>
		<body bgcolor="black" text="white">
		<center><u><font size=4><font color=silver>..::[world.name]::..</font></font></u></center><br>
		<br><br>
		<hr>
		[whom_list]</center><br>
		<font color = silver><font size=3><b><u>Players Alive: [counter]</b></u></font><br>
		<font color = silver><font size=3><u><b>Players Dead: [counter2]</u></b></font><br>
		<font color = silver><font size=3><b><u>Total Players: [(counter+counter2)]</u></b></font><br>
		<font color = #8B0000><font size=3><b>Active Zombie's: [tzombies/zombies*100]%</b></font><br>
		<font color = #8B0000><font size=3><b>Zombie's killed: [killed/maxzombies*100]%</font><br>
		<font color = #00008B><font size=3><b>World Address: byond://[world.address]:[world.port]</b></b></font><br>
		<hr>
		<center><font color=#8B0000><b>REO2 Source © Darker Emerald, Biohazard Source © LSSJ Chris & Jokers1424 & TheLegend12, Nazi Zombies © Ss4gogeta0</b></font></center>
		</body>
		</html>
		"}
		usr<<browse(updates,"window=Who;size=454x484")
	Join_game()
		set category = "Commands"
		set desc = "Join the current round."
		if(src.gamein||GameOver||!src.ini_icon||latejoiner_list.Find("[src.key]"))return
		if(GameOn == 2 && !lj)
			src.verbs -= /mob/player/client/verb/Join_game
			src<<"Latejoining is disabled"
			return
		if(GameOn == 1)
			src.gamein = 1
			src.verbs -= /mob/player/client/verb/Join_game
			remember_list += "[src.key]"
			src.load()
			var/list/sroom = new/list()
			for(var/turf/Locations/StartRoom/L in world)
				sroom += L
			src.Add_Perk_Holders()
			src.Perk_Hud()
			spawn()src.Perk_Loop()
			src.loc=pick(sroom)
			if(src.music){src<<sound(null);src<<sound(Current_Music,1,volume=70)}
		else if(GameOn == 2)
			var/list/startlist = new/list()
			for(var/turf/Locations/Mayham_Start/L in world)
				startlist += L
			if(!length(startlist)){src<<"* error! start location was not found.";src.verbs-=/mob/player/client/verb/Join_game;return}
			src.gamein=1
			src.verbs-=/mob/player/client/verb/Join_game
			src.verbs+=/mob/player/client/verb/Suicide
			remember_list += "[src.key]"
			latejoiner_list += "[src.key]"
			src.load()
			src.Add_Perk_Holders()
			src.Perk_Hud()
			spawn()src.Perk_Loop()
			if(gamemode=="Team Survival")
				if(blueadd>redadd){redadd++;src.team="Red"}
				else {blueadd++;src.team="Blue"}
				src.create_tag(src.team)
			if(src.team=="Red")src.loc=locate(/turf/Locations/Red)
			else if(src.team=="Blue")src.loc=locate(/turf/Locations/Blue)
			else src.loc=pick(startlist)
			if(src.music){src<<sound(null);src<<sound(Current_Music,1,volume=70)}
			if(gamemode=="Protect The Teammate")src<<"*<b><font color=#00008B> Protect: [protect]. *"
	ReloadGun()
		set hidden=1
		if(GameOver||src.reloading||!src.gamein)return
		if(src.weapon)
			if(src.weapon&&src.weapon2)
				if(src.weapon.clip<src.weapon.mclip&&src.weapon2.clip<src.weapon2.mclip)
					if(src.weapon.ammo>=1){src.reloading=1;src.reload();src.reloading=0}
					else src<<"Your out of ammo."
			else if(src.weapon.clip<src.weapon.mclip)
				if(src.weapon.ammo>=1){src.reloading=1;src.reload();src.reloading=0}
				else src<<"Your out of ammo."
	Door()
		set hidden=1
		if(src.door||GameOver||!src.gamein)return
		src.door=1
		spawn(doortime)if(src!=null)src.door=0
		for(var/obj/Door/D in get_step(src,src.dir))
			if(D.broken){src<<"This door is broken.";return}
			else
				if(D.icon_state=="[D.name]_Open")
					D.density=1
					D.opacity=1
					D.icon_state="[D.name]_Closed"
					range(D,2)<<sound(SOUND_DOOR_CLOSE,0,volume=70)
				else
					D.density=0
					D.opacity=0
					D.icon_state="[D.name]_Open"
					range(D,2)<<sound(SOUND_DOOR,0,volume=70)
	Default()
		set hidden=1
	speechmacro1()
		set hidden=1
		if(!src.scommand["F1"])return
		if(!src.gamein||GameOn!=2)
			if(prob(20))src<<"<i>* you can only use speech macros during a game. *"
			return
		speechchat(src,src.scommand["F1"])
	speechmacro2()
		set hidden=1
		if(!src.scommand["F2"])return
		if(!src.gamein||GameOn!=2)
			if(prob(20))src<<"<i>* you can only use speech macros during a game. *"
			return
		speechchat(src,src.scommand["F2"])
	speechmacro3()
		set hidden=1
		if(!src.scommand["F3"])return
		if(!src.gamein||GameOn!=2)
			if(prob(20))src<<"<i>* you can only use speech macros during a game. *"
			return
		speechchat(src,src.scommand["F3"])
	speechmacro4()
		set hidden=1
		if(!src.scommand["F4"])return
		if(!src.gamein||GameOn!=2)
			if(prob(20))src<<"<i>* you can only use speech macros during a game. *"
			return
		speechchat(src,src.scommand["F4"])
	speechmacro5()
		set hidden=1
		if(!src.scommand["F5"])return
		if(!src.gamein||GameOn!=2)
			if(prob(20))src<<"<i>* you can only use speech macros during a game. *"
			return
		speechchat(src,src.scommand["F5"])
	speechmacro6()
		set hidden=1
		if(!src.scommand["F6"])return
		if(!src.gamein||GameOn!=2)
			if(prob(20))src<<"<i>* you can only use speech macros during a game. *"
			return
		speechchat(src,src.scommand["F6"])
	speechmacro7()
		set hidden=1
		if(!src.scommand["F7"])return
		if(!src.gamein||GameOn!=2)
			if(prob(20))src<<"<i>* you can only use speech macros during a game. *"
			return
		speechchat(src,src.scommand["F7"])
	speechmacro8()
		set hidden=1
		if(!src.scommand["F8"])return
		if(!src.gamein||GameOn!=2)
			if(prob(20))src<<"<i>* you can only use speech macros during a game. *"
			return
		speechchat(src,src.scommand["F8"])
	Special()
		set hidden=1
		if(src.throwed||GameOver||!src.gamein)return
		switch(src.special)
			if("Mine")
				if(src.mine>0)
					if(locate(/obj/Pickup/Items/Land_Mine) in src.loc)return
					src.throwed=1
					spawn(5)src.throwed=0
					src.mine--
					var/obj/Pickup/Items/Land_Mine/X = new(src.loc)
					X.armed=1
					X.owner=src
				else src << "You are out of mines!"
			if("Grenade")
				if(src.grenade>0)
					src.throwed=1
					spawn(15)src.throwed=0
					src.grenade--
					new/obj/effects/Grenade(src.loc,src.dir,1,src)
				else src << "You are out of grenades!"
	Switch()
		set hidden=1
		if(src.special=="Grenade")
			src.special="Mine"
			src<<"Special: Mine"
		else if(src.special=="Mine")
			src.special="Grenade"
			src<<"Special: Grenade"
	Knife()
		set hidden=1
		if(GameOver||src.fired||!src.gamein)return
		new/obj/effects/slash(get_step(src,src.dir),src.dir)
		range(7,src)<<sound(SOUND_SLASH,0,0,0,volume=(60-master_vol))
		for(var/mob/Z in get_step(src,src.dir))
			if(!Z.alignment)continue
			var/newdir=get_dir(src,Z)
			src.dir=newdir
			Z.health-=rand(10,15)
			if(Z.health<=0){src.kills++;death_zombie(src.team,Z)}
			return
		for(var/obj/Windows/A in get_step(src,src.dir))
			if(A.density)
				A.health-=rand(1,2)
				if(A.health<=0)A.Death()
				else if(A.health<=3)A.icon_state="[A.name]broke"
				else if(A.health<=6)A.icon_state="[A.name]brok"
				else if(A.health<=8)A.icon_state="[A.name]bro"
				return


turf
	MouseDown(location,icon_x,icon_y)
		//var/plist[] = params2list(params)
		var/px = icon_x//text2num(plist["icon-x"])
		var/py = icon_y//text2num(plist["icon-y"])
		var/mob/player/client/M=usr
		if(!M.gamein||GameOver||M.loc == src)return ..()
		if(M.command)
			if(length(M.under_command))
				for(var/mob/player/NPC/Mob/N in M.under_command)
					if(!N){M.under_command-=N;continue}
					N.walk_here(location)
				return ..()
		if(!M.weapon||M.fired||M.reloading)return ..()
		if(M.weapon&&M.weapon2)
			if(M.weapon.clip<=0&&M.weapon2.clip<=0)
				if(M.weapon.ammo>=1){M.reloading=1;M.reload();M.reloading=0}
				return
		else if(M.weapon.clip<=0)
			if(M.weapon.ammo>=1){M.reloading=1;M.reload();M.reloading=0}
			return
		M.fired=1
		var/power=0
		var/obj/Pickup/Guns/G = M.weapon
		var/flickinge = G.flicker
		if(M.weapon2)
			flickinge="ShootingDualL"
			if(M.weapon.clip<=0&&M.weapon2.clip>0){M.dualturn=1;G=M.weapon2;flickinge="ShootingDualR"}
			else if(!M.dualturn&&M.weapon2.clip>0){M.dualturn=1;G=M.weapon2;flickinge="ShootingDualR"}
			else M.dualturn=0
		switch(G.stype)
			if(1)
				spawn(7)if(M)M.fired=0
				G.clip--
				G.suffix="[G.clip]/[G.mclip]"
				range(7,M)<<sound(G.fire_sound,0,volume=(G.sound_wav-master_vol))
				if(!M.weapon2&&!M.flicking){M.flicking=1;flick(flickinge,M);spawn(2)if(M)M.flicking=0}
				power=round(rand(G.fire_power*1.4,G.fire_power*2.5))
			if(2)
				spawn(10)if(M)M.fired=0
				var/bullet=G.clip
				if(bullet>=3)bullet=3
				power=round((G.fire_power*bullet))
				if(M.weapon2)flick(flickinge,M)
				else if(!M.flicking){M.flicking=1;flick(flickinge,M);spawn(2)if(M)M.flicking=0}
				for(var/i=1,i<=bullet,i++)
					G.clip--
					G.suffix="[G.clip]/[G.mclip]"
					range(7,M)<<sound(G.fire_sound,0,volume=(G.sound_wav-master_vol))
					sleep(1)
			if(3)
				var/time=G.firerate
				if(prob(30))time++
				if(M.weapon2&&!G.fshoot){time=(time/2);if(time<=6)time=6}
				spawn(time)if(M)M.fired=0
				G.clip--
				G.suffix="[G.clip]/[G.mclip]"
				range(7,M)<<sound(G.fire_sound,0,volume=(G.sound_wav-master_vol))
				if(M.weapon2)flick(flickinge,M)
				else if(!M.flicking){M.flicking=1;flick(flickinge,M);spawn(2)if(M)M.flicking=0}
				power=(G.fire_power-rand(0,8))
			if(4)
				spawn(G.firerate)if(M)M.fired=0
				G.clip--
				G.suffix="[G.clip]/[G.mclip]"
				range(7,M)<<sound(G.fire_sound,0,volume=(G.sound_wav-master_vol))
				flick(flickinge,M)
				power=round(G.fire_power*rand(6,8))
			if(5)
				spawn(G.firerate)if(M)M.fired=0
				var/bullet=G.clip
				if(bullet>=2)bullet=2
				power=round((G.fire_power*bullet)*rand(6,8))
				if(!M.weapon2&&!M.flicking){M.flicking=1;flick(flickinge,M);spawn(2)if(M)M.flicking=0}
				for(var/i=1,i<=bullet,i++)
					G.clip--
					G.suffix="[G.clip]/[G.mclip]"
					range(7,M)<<sound(G.fire_sound,0,volume=(G.sound_wav-master_vol))
					sleep(2)
		if(G.projectile)
			var/obj/projectiles/O = new G.projectile
			O.owner = M
			O.density = 1
			O.loc = M.loc
			O.dir = get_dir(M,src)
			spawn()O.projectile_loop()
		else
			var/shots=1
			var/snipe_active=0
			if(G.at == 6)
				snipe_active = 1
				shots=rand(8,12)
			else if(G.at == 3)
				shots=rand(1,2)
			else if(G.at == 2)
				shots=3
			if(!M.sniper_mode)
				M.dir = get_dir(M,src)
			else
				var/T2M = get_dir(M,src)
				if(M.dir == NORTH)
					if(T2M == SOUTHEAST||T2M == SOUTHWEST||T2M == SOUTH)
						M.dir = SOUTH
				else if(M.dir == SOUTH)
					if(T2M == NORTHEAST||T2M == NORTHWEST||T2M == NORTH)
						M.dir = NORTH
				else if(M.dir == WEST)
					if(T2M == NORTHEAST||T2M == SOUTHEAST||T2M == EAST)
						M.dir = EAST
				else if(M.dir == EAST)
					if(T2M == NORTHWEST||T2M == SOUTHWEST||T2M == WEST)
						M.dir = WEST
		//	var/check=0
			var/list/L=new/list()
			var/obj/effects/bullet/B=new/obj/effects/bullet(M.loc)
			B.bulletime(src,L)
			if(!length(L))return..()
			var/count=0
			for(var/mob/Z in L)
				if(!Z||!Z.alignment)continue
				if(Z.loc == location && Z.isHS)
					var/hsh=100
					if(!snipe_active)
						hsh=(100-(get_dist(M,Z)*12))
					if(hsh <= 0) hsh = 0
					if(prob(hsh) && px >= 13 && py >= 21 && px <= 20 && py <= 30)
						//new/obj/blood_effects/splatter(Z.loc)
						if(prob(BLOODDROPRATE) && length(Z.loc.overlays) < MAX_BLOOD)Z.loc.overlays += new/obj/blood_effects/blood
						M.kills++
						death_zombie(M.team,Z)
					else
						//new/obj/blood_effects/splatter(Z.loc)
						if(prob(BLOODDROPRATE) && length(Z.loc.overlays) < MAX_BLOOD)Z.loc.overlays += new/obj/blood_effects/blood
						Z.health-=power
						if(Z.health<=0)
							M.kills++
							death_zombie(M.team,Z)
				else
					//new/obj/blood_effects/splatter(Z.loc)
					if(prob(BLOODDROPRATE) && length(Z.loc.overlays) < MAX_BLOOD)Z.loc.overlays += new/obj/blood_effects/blood
					Z.health-=power
					if(Z.health<=0)
						M.kills++
						death_zombie(M.team,Z)
			//	check=1
				count++
				if(count >= shots)break
				continue
		//	if(!check)
			//	var/icon/I = new(src.icon)
			//	I.DrawBox(rgb(0,0,0),px,py,(px+1),(py+1))
			//	src.icon = I
			//	new/obj/effects/bullet_hole(src,px,py)
	//	..()
