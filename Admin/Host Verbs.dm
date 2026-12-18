mob/Host/verb
	Toggle_Blood()
		set category = "Host"
		set name = "Toggle Blood"
		set desc = "This will toggle on/off the blood settings."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		if(!MAX_BLOOD)
			MAX_BLOOD = 5
			BLOODDROPRATE = 40
			info(null,list(src),"Blood has been enabled.")
		else
			MAX_BLOOD = 0
			BLOODDROPRATE = 0
			info(null,list(src),"Blood has been disabled.")
	World_Info()
		set category = "Host"
		set name = "World Info"
		set desc = "See the server's information"
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		info(null,list(src),"* Server information *")
		info(null,list(src),"Address\t: [world.address]:[world.port]")
		info(null,list(src),"Computer\t: [world.system_type]")
		info(null,list(src),"CPU Usage\t: [world.cpu]")
		info(null,list(src),"Uptime\t\t: [duration(world.time)]")
		info(null,list(src),"Status\t\t: <br>\[[world.status]]")
	ASave_Check()
		set category = "Host"
		set name="A-Save Check"
		set desc = "This allows you to check all players saves."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		info(null,list(src),"<b>** Key | Cheating **")
		for(var/mob/player/client/p in world)
			if(!p||!p.client)continue
			var/c="No"
			for(var/obj/Pickup/Guns/G in p.contents)
				if(G.check_upgrades()){c="Yes";break}
			info(null,list(src),"*[p] | ([c])*")
	View_Enforcers()
		set category = "Host"
		set name = "View Enforcer's"
		set desc = "Lets you see the server enforcers."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		if(!length(Enforcer)){src<<"Enforcer list is empty.";return}
		var/list/L=new/list()
		for(var/mob/player/client/p in world)
			if(!p||!p.client)continue
			L+=p.key
		usr<<"<b>Enforcers</b>:"
		for(var/v in Enforcer)
			var/online="Offline"
			if(v in L)online="Online"
			usr<<"\t[v]: [online]."
	Ban(mob/M in world)
		set category = "Host"
		set name = "Ban"
		set desc = "Ban a noobs Key/IP."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		if(M.GM_Level>usr.GM_Level)
			GMMessage("[usr] tried Baning [M].")
			GMMessage("Admin Protection Activated! [usr] has been booted!")
			del usr
			return
		if(M)
			var/BanKey = M.key
			var/BanIP = M.client.address
			if(BanIP)BanIP=world.address
			switch(alert(usr,"How will you ban [M.key]?","Ban","Key","Ip","Key and Ip"))
				if("Key")
					var/reason = input(usr,"Why are you banning?","Ban Reason")as null|text
					if(!reason) reason = "No reason supplied."
					if(BanKey in BanList)return
					addban(BanKey,null)
					if(M)del(M)
					info(null,world,"[BanKey] has been banned.([reason])")
				if("Ip")
					var/reason = input(usr,"Why are you banning?","Ban Reason")as null|text
					if(!reason) reason = "No reason supplied."
					if(BanIP in IPBanList)return
					addban(null,BanIP)
					if(M)del(M)
					info(null,world,"[BanKey] has been banned.([reason])")
				if("Key and Ip")
					var/reason = input(usr,"Why are you banning?","Ban Reason")as null|text
					if(!reason) reason = "No reason supplied."
					if(!(BanKey in BanList))addban(BanKey,null)
					if(!(BanIP in IPBanList))addban(null,BanIP)
					if(M)del(M)
					info(null,world,"[BanKey] has been banned.([reason])")
	Unban()
		set category = "Host"
		set name = "Unban"
		set desc = "Unban someone who was reacently banned."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		switch(alert(usr,"Unban by...?","Unban","Key","IP","Cancel"))
			if("Key")
				if(!length(BanList)){info(,list(usr),"The BanList is empty.")}
				var/UnbanKey = input(usr,"Unban which key?","Unban a Key")as null|anything in BanList
				if(UnbanKey)
					remban(UnbanKey,null)
					info(,list(src),"[UnbanKey] has been unbanned.")
			if("IP")
				if(!length(IPBanList)){info(null,list(src),"The IPBanList is empty.");return}
				var/UnbanIP = input(usr,"Unban which IP ?","Unban an IP") as null|anything in IPBanList
				if(UnbanIP)
					remban(null,UnbanIP)
					info(null,list(src),"[UnbanIP] has been unbanned.")
	Mute(mob/M in world)
		set category = "Host"
		set name="Mute"
		set desc = "Mute a noobs Key/IP."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		if(M.GM_Level>usr.GM_Level)
			GMMessage("[usr] tried Muteing [M].")
			GMMessage("Admin Protection Activated! [usr] has been booted!")
			del usr
			return
		if(M)
			var/MuteKey = M.key
			var/MuteIP = M.client.address
			if(!MuteIP)MuteIP = world.address
			switch(alert(src,"How will you mute [M.key]","Mute","Key","Ip","Key and Ip"))
				if("Key")
					var/reason = input(usr,"Why are you key-muting [MuteKey]?","Mute Reason")as null|text
					if(!reason) reason = "No reason supplied."
					if(MuteKey in MuteList)return
					addmute(MuteKey,null)
					info(null,world,"[MuteKey] has been muted.([reason])")
				if("Ip")
					var/reason = input(usr,"Why are you ip-muting [MuteKey]?","Mute Reason")as null|text
					if(!reason) reason = "No reason supplied."
					if(MuteIP in IPMuteList)return
					addmute(null,MuteIP)
					info(null,world,"[MuteKey] has been muted.([reason])")
				if("Key and Ip")
					var/reason = input(usr,"Why are you muting [MuteKey]?","Mute Reason")as null|text
					if(!reason) reason = "No reason supplied."
					if(!(MuteKey in MuteList))addmute(MuteKey,null)
					if(!(MuteIP in IPMuteList))addmute(null,MuteIP)
					info(null,world,"[MuteKey] has been muted.([reason])")
	Unmute()
		set category = "Host"
		set name="Unmute"
		set desc = "Unmute Key/IP."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		switch(alert(usr,"Unmute by...?","Unmute","Key","IP","Cancel"))
			if("Key")
				if(!length(MuteList)){info(null,list(src),"The MuteList is empty.");return}
				var/UnmuteKey=input(src,"Unmute which key?","Unmute by Key")as null|anything in MuteList
				if(UnmuteKey)
					remmute(UnmuteKey,null)
					info(null,list(src),"[UnmuteKey] has been key-unmuted.")
			if("IP")
				if(!length(IPMuteList)){info(null,list(src),"The IPMuteList is empty.");return}
				var/UnmuteIP=input(src,"Unmute which ip?","Unmute by IP")as null|anything in IPMuteList
				if(UnmuteIP)
					remmute(null,UnmuteIP)
					info(null,list(src),"[UnmuteIP] has been ip-unmuted.")
	Add_Enforcer()
		set category = "Host"
		set name = "Add Enforcer"
		set desc = "Gives any player enforcer powers to watch the server if your too busy."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		if(length(Enforcer)>=maxenforcer){src<<"Maximum number of enforcers reached.([maxenforcer])";return}
		var/list/PCList[] = new()
		for(var/mob/player/client/p in world)
			if(!p||!p.client)continue
			if(p==usr||isenforcer(p))continue
			PCList["[p] ([p.key])"] = p
		var/mob/player/client/p = PCList[input(usr,"Add who?","Add Enforcer") as null|anything in PCList]
		if(p&&!isenforcer(p))
			if(length(Enforcer)>=maxenforcer){src<<"Maximum number of enforcers reached.([maxenforcer])";return}
			Enforcer+=p.key
			p.verbs+=typesof(/mob/enforce/verb)
			p.GM_Level=1
			p.title = "<font color = #800080>Enforcer"
			info(src,world,"gave [p] enforcer powers.")
	Remove_Enforcer()
		set category = "Host"
		set name = "Remove Enforcer"
		set desc = "Removes a enforcer's powers."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		if(!length(Enforcer)){info(null,list(src),"The Enforcer list is empty.");return}
		var/Key=input(usr,"Remove which Enforcer?","Remove Enforcer")as null|anything in Enforcer
		if(Key&&Enforcer.Find(Key))
			Enforcer-=Key
			for(var/mob/player/client/p in world)
				if(p.key==Key)
					p.verbs-=typesof(/mob/enforce/verb)
					p.GM_Level=0
			info(src,world,"has removed [Key] enforcer powers.")
	Server_Connection()
		set category = "Host"
		set name = "Server_Connection"
		set desc = "You can input your internet connection so people can see what i-connection there playing on."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		var/mess=input(src,"Enter your internet connection. 1 - 12","Server Connection",iconnection)as null|text
		if(mess)
			if(length(mess)>12)mess=copytext(mess,1,12)
			iconnection=mess
			info(null,list(src),"Connection Changed.")
			updates()
	Motd()
		set category = "Host"
		set name = "Motd"
		set desc = "This will change the 'message of the day'."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		var/mess=input("Change motd to?","Motd",motdmessage)as null|message
		if(mess)
			motdmessage=mess
			info(null,world,"Motd has been changed.")
			motd={"
				<html>
				<title>Motd</title>
				<body>
				<STYLE>BODY{background-color: black; color:white}</STYLE>
				<table cellpadding="0" cellspacing="0" border="0" align="center">
				<td>
				<center><u><font size=4><font color=blue>Fall of Man</center></u></font></font size><p>

				[motdmessage]<p>
				</td>
				</table>
				</body>
				</html>
				"}
	Toggle_AutoHost()
		set category = "Host"
		set name = "Toggle AutoHost"
		set desc = "This will toggle on/off the autohost which runs the server if you go AFK."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		if(autoh)
			autoh=0
			ahostm="Off"
			info(null,list(src),"Autohost will be deactivated next round or reboot.")
		else
			autoh=1
			ahostm="On"
			info(null,list(src),"Autohost will be activated next round or reboot.")
	Game_Start()
		set category = "Host"
		set name = "Start"
		set desc = "Starts the game."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		if(GameOn==1)
			var/rdy=new/list()
			for(var/mob/player/client/M in world)
				if(!M||!M.client)continue
				if(M.gamein)rdy+=M.key
			if(length(rdy)<=1)
				if(gamemode=="Team Survival"){info(null,list(src),"* Not enough players to start the game. *");return}
			if(!length(rdy)){info(null,list(src),"* Theres no players to start the game. *");return}
			var/list/startlist=new/list()
			for(var/turf/Locations/Mayham_Start/L in world)
				startlist+=L
			if(!length(startlist)){info(null,list(src),"* error! start location was not found. *");return}
			GameOn=2
			game_status="Game In Progress"
			src.verbs-=/mob/Host/verb/Game_Start
			src.verbs+=/mob/Host/verb/Spawn_Boss
			Current_Music=pick(rand_map_music)
			if(gamemode=="Team Survival")
				blueadd=0
				redadd=0
				for(var/mob/player/client/M in world)
					if(!M||!M.client)continue
					if(M.gamein)
						if(blueadd>redadd){redadd++;M.team="Red"}
						else {blueadd++;M.team="Blue"}
						M.create_tag(M.team)
			for(var/mob/player/client/M in world)
				if(!M||!M.client)continue
				if(M.gamein)
					if(M.music){
						M<<sound(null)
						latejoiner_list+="[M.key]"
						M<<sound(null)
						M.verbs+=/mob/player/client/verb/Suicide
						M<<sound(Current_Music,1,volume=80)}
					if(M.team=="Red")M.loc=locate(/turf/Locations/Red)
					else if(M.team=="Blue")M.loc=locate(/turf/Locations/Blue)
					else M.loc=pick(startlist)
					latejoiner_list+="[M.key]"
				else
					if(!lj)M.verbs-=/mob/player/client/verb/Join_game
					M.verbs+=/mob/Ogame/verb/Observe
			if(gamemode=="Protect The Teammate")
				var/list/pl=new/list()
				for(var/mob/player/client/M in world)
					if(!M||!M.client)continue
					if(M.gamein)pl+="[M.key]"
				protect=pick(pl)
				info(null,world,"<b><font size='4' color='#4682B4'> Protect: [protect]</font></b>")
			world << "<font color=[FIRSTCOLOR]><b>- <font color=green>Samantha<font color=null>: Round Begining. All Player be on guard. Estimated time till Zombies reach outter barrier (30 Seconds)."
			spawn()
				nomounting=0
				explosive=1
				if(!timespawn(30))return
				var/C_MUSIC=MUSIC_MZ
				var/volumes = 0

				if(Difficulty=="easy")C_MUSIC=pick(rand_battle_music_easy)
				else if(Difficulty=="Medium")C_MUSIC=pick(rand_battle_music_medium)
				else if(Difficulty=="Hard")C_MUSIC=pick(rand_battle_music_hard)
				else if(Difficulty=="Extreme")
					C_MUSIC = pick(rand_battle_music_expert)
				Current_Music=C_MUSIC
				for(var/mob/player/client/M in world)
					if(!M||!M.client)continue
					if(M.gamein||M.watch)
						if(M.music){M<<sound(null);M<<sound(Current_Music,1,volume=volumes)}
						//else {M<<sound(null);M<<sound(MUSIC_MZ,1,volume=60)}
				world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Samantha<font color=null>: Attention Everyone! Zombies have been detected within your vacinity!"
				switch(rand(1,5))
					if(1)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Tank Dempsey<font color=null>: Hey, Ss4gogeta0! Can we get a new objective, please?"
					if(2)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Dr. Richtofen<font color=null>: Why is there no Light? Where did all the 3-D go? (long pause) Who am I talking to?"
					if(3)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Nikolai Belinski<font color=null>: There are plenty of zombies for everyone, I just happen to be killing them all!"
					if(4)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Tank Dempsey<font color=null>: Hear that freak bags, your gunna die!"
					if(5)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Takeo Masaki<font color=null>: I must give light to this dark, dead place."
					if(1)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Nikolai Belinski<font color=null>: Your Breath Smells Like Death."
					if(2)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Dr. Richtofen<font color=null>: The voices usually sound so angry!"
					if(3)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Dr. Richtofen<font color=null>: It rubs the lotion on the Zombie, it does this every time... Or else it gets the hose again"
					if(4)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Dr. Richtofen<font color=null>: Ze doctor is in!"
					if(5)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Dr. Richtofen<font color=null>: I believe they are trying to commu- oh! No they aren't"
					if(1)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Dr. Richtofen<font color=null>: Who keeps turning off the power wherever we go? And now taken the 3-D? WHO IS DOING THIS!?"
					if(2)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Dr. Richtofen<font color=null>: If given enough time I could create a generator from spare parts- why is it 2-D now?"
					if(3)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Nikolai Belinski<font color=null>: First objective: Turn on power. Second objective: Drink. Or vice versa. You know what I choose."
					if(4)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Tank Dempsey<font color=null>: Hey, check it out, 2-D bitches!"
					if(5)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Takeo Masaki<font color=null>: Yeah yeah, there's no power. HOLY CRAP, NO 3-D EITHER!!"
					if(1)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Nikolai Belinski<font color=null>: Your Breath Smells Like Death."
					if(2)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Dr. Richtofen<font color=null>: The voices usually sound so angry!"
					if(3)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Dr. Richtofen<font color=null>: It rubs the lotion on the Zombie, it does this every time... Or else it gets the hose again"
					if(4)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Dr. Richtofen<font color=null>: Ze doctor is in!"
					if(5)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Dr. Richtofen<font color=null>: I believe they are trying to commu- oh! No they aren't"
				spawn()spawner(/mob/Monster/Zombie, zombies, zombies, rand(5,20), spawn_zone)
				spawn()timer()
				bosssa=1
				if(!timespawn(200))return
				world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Samantha<font color=null>: Attention Everyone! Lickers have been detected within your area!"
				spawn()spawner(/mob/Monster/Licker, lickers, rand(1,3), rand(60,160), spawn_zone)
				if(!timespawn(200))return
				switch(rand(1,9))
					if(1)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Tank Dempsey<font color=null>: Shouldn't you guys be on a leash?"
					if(2)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Nikolai Belinski<font color=null>: The air hangs heavy with the stench of dog shit."
					if(3)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Dr. Richtofen<font color=null>: Fluffy? Is that you?"
					if(4)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Tank Dempsey<font color=null>: *clicks tongue* C'mere puppy! I Got something for ya!"
					if(5)world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Tank Dempsey<font color=null>: I hear some angry fucking dogs."
					if(6)world<<"<b><font color=[FIRSTCOLOR]>- <font color=red>Dr. Richtofen<font color=null>: Poor puppies, they know no better."
					if(7)world<<"<b><font color=[FIRSTCOLOR]>- <font color=red>Dr. Richtofen<font color=null>: Mommy told me not to hurt animals any more!"
					if(8)world<<"<b><font color=[FIRSTCOLOR]>- <font color=red>Dr. Richtofen<font color=null>: Aww, the poor puppies!"
					if(9)world<<"<b><font color=[FIRSTCOLOR]>- <font color=red>Dr. Richtofen<font color=null>: What have you done to the POOR PUPPIES!?"
				spawn()spawner(/mob/Monster/Cerberus, cerberuss, rand(1,3), rand(60,160), spawn_zone)
				if(!timespawn(200))return
				world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Samantha<font color=null>: ATTENTION! Hunters are en route!!"
				spawn()spawner(/mob/Monster/Hunter, hunters, rand(1,3), rand(60,160), spawn_zone)
				if(!timespawn(200))return
				world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Samantha<font color=null>: Who are you, fucking Rasputin? Stay dead this time!"
				spawn()spawner(/mob/Monster/Crimson, crimsons, rand(1,3), rand(60,160), spawn_zone)
				if(!timespawn(200))return
				world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Samantha<font color=null>: GOD DAMN EIGHT LEGGED FREAKS!!!!"
				spawn()spawner(/mob/Monster/Spider, spiders, rand(1,3), rand(60,160), spawn_zone)
				if(!timespawn(200))return
				world<<"<b><font color=[FIRSTCOLOR]>- <font color=green>Samantha<font color=null>: What The Hell is that? Cujo?"
				spawn()spawner(/mob/Monster/Wolf, wolves, rand(1,3), rand(60,160), spawn_zone)
			updates()
	Spawn_Boss()
		set category = "Host"
		set name = "Spawn Boss"
		set desc = "This will force a boss to spawn."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		if(GameOver||GameOn!=2||bossspawned||!bosssa)return
		var/i22=rand(1,18)
		Current_Music=MUSIC_MENACING_NEMISES
		switch(i22)
			if(1){info(null,world,"<b><font color=#8B0000>S..T..A..R..S..!");Current_Music=MUSIC_MENACING_NEMISES}
			if(2){info(null,world,"<b><font color=#006400>Tyrant program activated!");Current_Music=MUSIC_TITLE_Namek}
			if(3){info(null,world,"<b><font color=#00008B>You hear several loud crashes not too far from here...");Current_Music=MUSIC_MR_X}
			if(4){info(null,world,"<b><font color=#8B008B>Hypnos Tyrant activated");Current_Music=MUSIC_Igniz}
			if(5){info(null,world,"<b><font color=#1E90FF>Thanatos program activated!");Current_Music=MUSIC_RYTHMIC_HALLUCINATION}
			if(6){info(null,world,"<b><font color=#006400>I am Alexia Ashford,for the pride of the Ashford family,I will kill all who disrespect the ashford name! ");Current_Music=MUSIC_ALEXIA}
			if(7){info(null,world,"<b><font color=#FFA500>You here automatic gunfire and the screams of U.S.S. Soldiers far off in the distance...");Current_Music=MUSIC_MALFORMATION_OF_G}
			if(8){info(null,world,"<b><font color=null>RAAAAAAAAAAWR!");Current_Music=MUSIC_MR_X}
			if(9){info(null,world,"<b><font color=#4682B4>Morpheus Tyrant unleased!");Current_Music=MUSIC_TRYRANT}
			if(10){info(null,world,"<b><font color=#4682B4>I'm Sick of these Mother Fuckin Snakes on this Mother Fuckin Plane!");Current_Music=MUSIC_C62}
			if(11){info(null,world,"<b><font color=#4682B4>Hito no motsu ka nou sei toyara, Misete Mouraou ");Current_Music=MUSIC_0}
			if(12){info(null,world,"<b><font color=#8B0000>FETCH ME THEIR SOULS!!!!!");Current_Music=MUSIC_GEESE}
			if(13){info(null,world,"<b><font color=#1E90FF>You hear the sound of claws scraping on a wall...");Current_Music=MUSIC_MAD_FANTASY}
			if(14){info(null,world,"<b><font color=null>You feel the ground shake and several loud noises around!");Current_Music=MUSIC_RUMBLING_IN_THE_CITY}
			if(15){info(null,world,"<b><font color=#4682B4>Krauser will have his revenge on mankind!");Current_Music=MUSIC_DESERT_REQUIEM}
			if(16){info(null,world,"<b><font color=#006400>Secondary Tyrant program activated!");Current_Music=MUSIC_TRYRANT}
			if(17){info(null,world,"<b><font color=#4682B4>Ohhh great.... THE BIG CHEESE!!!!.");Current_Music=MUSIC_Dias}
			if(18){info(null,world,"<b><font color=#006400>Kattazu kette yaru ze!");Current_Music=MUSIC_Trash_Head}
			if(19){info(null,world,"<b><font color=#FFA500>You here a satanic screech far off in the distance...");Current_Music=MUSIC_MALFORMATION_OF_G}
			if(20){info(null,world,"<b><font color=#FFA500>You here a satanic screech far off in the distance...");Current_Music=MUSIC_MALFORMATION_OF_G}
			if(21){info(null,world,"<b><font color=#FFA500>You feel the ground tremble...");Current_Music=MUSIC_MALFORMATION_OF_G}

		for(var/mob/player/client/M in world)
			if(!M||!M.client)continue
			if(M.gamein||M.watch)
				if(M.music){M<<sound(null);M<<sound(Current_Music,1)}
		if(i22==1)spawn()spawner(/mob/Monster/Boss/Nemises, 2, 2, 10, spawn_zone)
		else if(i22==2)spawn()spawner(/mob/Monster/Boss/Tyrant, 3, 3, 10, spawn_zone)
		else if(i22==3)spawn()spawner(/mob/Monster/Boss/MR_X, 4, 4, 10, spawn_zone)
		else if(i22==4)spawn()spawner(/mob/Monster/Boss/Hypnos_Tyrant, 2, 2, 10, spawn_zone)
		else if(i22==5)spawn()spawner(/mob/Monster/Boss/Thanatos, 3, 3, 10, spawn_zone)
		else if(i22==6)spawn()spawner(/mob/Monster/Boss/Alexia, 4, 4, 10, spawn_zone)
		else if(i22==7)spawn()spawner(/mob/Monster/Boss/William, 5, 5, 10, spawn_zone)
		else if(i22==8)spawn()spawner(/mob/Monster/Boss/Troll, 4, 4, 10, spawn_zone)
		else if(i22==9)spawn()spawner(/mob/Monster/Boss/Morpheus_Tyrant, 5, 5, 10, spawn_zone)
		else if(i22==10)spawn()spawner(/mob/Monster/Boss/Yawn, 3, 3, 10, spawn_zone)
		else if(i22==11)spawn()spawner(/mob/Monster/Boss/Shadow_Krauser, 4, 4, 10, spawn_zone)
		else if(i22==12)spawn()spawner(/mob/Monster/Boss/DevilJester, 5, 5, 10, spawn_zone)
		else if(i22==13)spawn()spawner(/mob/Monster/Boss/Garrador, 4, 4, 10, spawn_zone)
		else if(i22==14)spawn()spawner(/mob/Monster/Boss/Lisa_Trevor, 3, 3, 10, spawn_zone)
		else if(i22==15)spawn()spawner(/mob/Monster/Boss/Krauser_Boss, 5, 5, 10, spawn_zone)
		else if(i22==16)spawn()spawner(/mob/Monster/Boss/Tyrant2, 4, 4, 10, spawn_zone)
		else if(i22==17)spawn()spawner(/mob/Monster/Boss/BitoresMendez, 5, 5, 10, spawn_zone)
		else if(i22==18)spawn()spawner(/mob/Monster/Boss/Black_Flasher, 5, 5, 10, spawn_zone)
		else if(i22==19)spawn()spawner(/mob/Monster/Boss/William2, 5, 5, 10, spawn_zone)
		else if(i22==20)spawn()spawner(/mob/Monster/Boss/William3, 5, 5, 10, spawn_zone)
		else if(i22==21)spawn()spawner(/mob/Monster/Boss/William4, 5, 5, 10, spawn_zone)

	Set_Server_Limit()
		set category = "Host"
		set name = "Server Limit"
		set desc = "This will set how many players are allowed in your server."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		var/limit=input("Enter a number to set the server limit.","Server Limit",maxpeople) as null|num
		limit=round(limit)
		if(!limit||limit<0)return
		if(limit>100){info(null,list(src),"limit is too long 100 is limit.");limit=100}
		maxpeople=limit
		info(null,list(src),"MaxPeople: [maxpeople]")
		updates()
	World_Shutdown()
		set category="Host"
		set name = "World Shutdown"
		set desc = "Shutdown the world."
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		world.Del()
	World_Reboot()
		set category = "Host"
		set name = "World Reboot"
		set desc = "Reboot the world"
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			return
		world.Reboot()
	Boot(mob/M in world)
		set category = "Host"
		if(GMLockCheck())
			usr<<"<font color=red>Your Admin Powers Are Locked."
			GMMessage("[usr] tried Booting [M] but his/her Admin powers are locked!")
			return
		switch(alert("Are you sure you want to boot [M]?","Boot [M]","Yes","No"))
			if("Yes")
				if(M.GM_Level>GM_Level)
					GMMessage("[usr] tried Booting [M].")
					GMMessage("Admin Protection Activated! [usr] has been booted!")
					del usr
					return
				else
					var/Reason=input("Input a reason if wanted.")as null|text
					if(Reason)
						world<<"<b>[M] has been <font color = red>Booted</font> by [src]. ([Reason])"
						del M
					else
						world<<"<b>[M] has been <font color = red>Booted</font> by [src]."
						del M
			if("No")
				return