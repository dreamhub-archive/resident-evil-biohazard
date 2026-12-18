obj/Pickup
	Items

		AQS_Barricade
			icon = 'Items/Icons/QS_Items.dmi'
			icon_state = "barricade"
			mouse_drag_pointer = "barricade"
			name="Army Quick Setup Barricade"
			max_grouped_item=5
			cost=500
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				var/varItem = /obj/Pushable_Obj/Destroyable/Barricade3
				new varItem(locate(M.x,M.y,M.z))
				M<<"Barricade Activated."
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)

		SQS_Barricade
			icon = 'Items/Icons/QS_Items.dmi'
			icon_state = "barricade2"
			mouse_drag_pointer = "barricade2"
			name="S.W.A.T. Quick Setup Barricade"
			max_grouped_item=5
			cost=700
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				var/varItem = /obj/Pushable_Obj/Destroyable/Barricade4
				new varItem(locate(M.x,M.y,M.z))
				M<<"Barricade Activated."
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)

		BH_Barricade
			icon = 'Items/Icons/QS_Items.dmi'
			icon_state = "barricade3"
			mouse_drag_pointer = "barricade3"
			name="BlackHand Quick Setup Barricade"
			max_grouped_item=5
			cost=700
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				var/varItem = /obj/Pushable_Obj/Destroyable/Barricade5
				new varItem(locate(M.x,M.y,M.z))
				M<<"Barricade Activated."
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)

		CT_Barricade
			icon = 'Items/Icons/QS_Items.dmi'
			icon_state = "barricade4"
			mouse_drag_pointer = "barricade4"
			name="CloneTrooper Quick Setup Barricade"
			max_grouped_item=5
			cost=700
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				var/varItem = /obj/Pushable_Obj/Destroyable/Barricade6
				new varItem(locate(M.x,M.y,M.z))
				M<<"Barricade Activated."
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)

		AQS_Turret
			icon = 'icons/turret.dmi'
			icon_state = "item"
			mouse_drag_pointer = "item"
			name="Army Quick Setup Turret"
			max_grouped_item=5
			cost=1200
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				var/varItem = /mob/player/NPC/Obj/AQS_turret
				new varItem(locate(M.x,M.y,M.z))
				M<<"Turret Activated."
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)

		SQS_Turret
			icon = 'icons/turret.dmi'
			icon_state = "item2"
			mouse_drag_pointer = "item"
			name="S.W.A.T. Quick Setup Turret"
			max_grouped_item=5
			cost=1400
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				var/varItem = /mob/player/NPC/Obj/SQS_turret
				new varItem(locate(M.x,M.y,M.z))
				M<<"Turret Activated."
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)

		A_Backup
			icon = 'Items/Icons/QS_Items.dmi'
			icon_state = "army radio"
			mouse_drag_pointer = "army radio"
			name="Army Backup Radio"
			max_grouped_item=1
			cost=3500
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(M.uabackup == 1)
					M << "You have used your only allowed Army Backup Radio this round!"
					return
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				M.uabackup=1
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				M<<"Backup Requested, ETA (10 seconds)"
				sleep(100)
				var/varItem = /mob/player/NPC/Mob/Army
				new varItem(locate(M.x-1,M.y-1,M.z))
				new varItem(locate(M.x-1,M.y+1,M.z))
				new varItem(locate(M.x+1,M.y+1,M.z))
				new varItem(locate(M.x+1,M.y-1,M.z))
				M<<"Backup has arrived!"
				world<<"<font color=[FIRSTCOLOR]><b>- <font color=green>BioHazard A.I.<font color=null>: [M] has called for Military Assistance!"
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,3)
				var/y=rand(1,2)
				var/yp=rand(1,3)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp

		C_Backup
			icon = 'Items/Icons/QS_Items.dmi'
			icon_state = "clone radio"
			mouse_drag_pointer = "clone radio"
			name="CloneTrooper Backup Radio"
			max_grouped_item=1
			cost=3500
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(M.ctbackup == 1)
					M << "You have used your only allowed CloneTrooper Backup Radio this round!"
					return
				if(!(src in M))return
				M.ctbackup=1
				if(!M.gamein||GameOver)return
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				M<<"Backup Called for, Estimated time till arrival (10 seconds)"
				sleep(100)
				var/varItem = /mob/player/NPC/Mob/Clone_Trooper
				new varItem(locate(M.x-1,M.y-1,M.z))
				new varItem(locate(M.x-1,M.y+1,M.z))
				new varItem(locate(M.x+1,M.y+1,M.z))
				new varItem(locate(M.x+1,M.y-1,M.z))
				M<<"Backup has arrived!"
				world<<"<font color=[FIRSTCOLOR]><b>- <font color=green>BioHazard A.I.<font color=null>: [M] has called for CloneTrooper Assistance!"
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,3)
				var/y=rand(1,2)
				var/yp=rand(1,3)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp
		P_Backup
			icon = 'Items/Icons/QS_Items.dmi'
			icon_state = "police radio"
			mouse_drag_pointer = "police radio"
			name="Police Backup Radio"
			max_grouped_item=1
			cost=5500
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(M.upbackup == 1)
					M << "You have used your only allowed Police Backup Radio this round!"
					return
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				M.upbackup=1
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				M<<"Backup Requested, ETA (10 seconds)"
				sleep(100)
				var/varItem = /mob/player/NPC/Mob/RPD_male
				new varItem(locate(M.x-2,M.y,M.z))
				new varItem(locate(M.x+2,M.y,M.z))
				new varItem(locate(M.x-1,M.y+2,M.z))
				new varItem(locate(M.x+1,M.y+2,M.z))
				new varItem(locate(M.x-1,M.y-2,M.z))
				new varItem(locate(M.x+1,M.y-2,M.z))
				M<<"Backup has arrived!"
				world<<"<font color=[FIRSTCOLOR]><b>- <font color=green>BioHazard A.I.<font color=blue>: [M] has called for Police Assistance!"
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,3)
				var/y=rand(1,2)
				var/yp=rand(1,3)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp


		S_Backup
			icon = 'Items/Icons/QS_Items.dmi'
			icon_state = "swat radio"
			mouse_drag_pointer = "swat radio"
			name="S.W.A.T. Backup Radio"
			max_grouped_item=1
			cost=5500
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(M.usbackup == 1)
					M << "You have used your only allowed S.W.A.T. Backup Radio this round!"
					return
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				M.usbackup=1
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				M<<"Backup Requested, ETA (10 seconds)"
				sleep(100)
				var/varItem = /mob/player/NPC/Mob/Swat
				new varItem(locate(M.x-2,M.y,M.z))
				new varItem(locate(M.x+2,M.y,M.z))
				new varItem(locate(M.x-1,M.y+2,M.z))
				new varItem(locate(M.x+1,M.y+2,M.z))
				new varItem(locate(M.x-1,M.y-2,M.z))
				new varItem(locate(M.x+1,M.y-2,M.z))
				M<<"Backup has arrived!"
				world<<"<font color=[FIRSTCOLOR]><b>- <font color=green>BioHazard A.I.<font color=blue>: [M] has called for S.W.A.T. Assistance!"
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,3)
				var/y=rand(1,2)
				var/yp=rand(1,3)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp

		UBCS_Backup
			icon = 'Items/Icons/QS_Items.dmi'
			icon_state = "blackhand radio"
			mouse_drag_pointer = "blackhand radio"
			name="UBCS Backup Radio"
			max_grouped_item=1
			cost=4500
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(M.ubhbackup == 1)
					M << "You have used your only allowed UBCS Backup Radio this round!"
					return
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				M.ubhbackup=1
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				M<<"Backup Requested, ETA (10 seconds)"
				sleep(100)
				var/varItem = /mob/player/NPC/Mob/Nicholai
				new varItem(locate(M.x-2,M.y+1,M.z))
				var/varItem2 = /mob/player/NPC/Mob/UBCS
				new varItem2(locate(M.x+2,M.y+1,M.z))
				new varItem2(locate(M.x,M.y-2,M.z))
				M<<"Backup has arrived!"
				world<<"<font color=[FIRSTCOLOR]><b>- <font color=green>BioHazard A.I.<font color=null>: [M] has called for UBCS Assistance!"
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,3)
				var/y=rand(1,2)
				var/yp=rand(1,3)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp
		STARS_Backup
			icon = 'Items/Icons/QS_Items.dmi'
			icon_state = "S.T.A.R.S. Alpha Team radio"
			mouse_drag_pointer = "blackhand radio"
			name="S.T.A.R.S. Alpha Team Backup Radio"
			max_grouped_item=1
			cost=4500
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(M.ubhbackup == 1)
					M << "You have used your only allowed S.T.A.R.S. Alpha Team Backup Radio this round!"
					return
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				M.ubhbackup=1
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				M<<"Backup Requested, ETA (10 seconds)"
				sleep(100)
				var/varItem2 = /mob/player/NPC/Mob/Chris
				new varItem2(locate(M.x-2,M.y,M.z))
				var/varItem3 = /mob/player/NPC/Mob/Barry
				new varItem3(locate(M.x+2,M.y,M.z))
				var/varItem4 = /mob/player/NPC/Mob/Jill
				new varItem4(locate(M.x,M.y-2,M.z))
				var/varItem5 = /mob/player/NPC/Mob/Wesker
				new varItem5(locate(M.x,M.y+2,M.z))
				M<<"Backup has arrived!"
				world<<"<font color=[FIRSTCOLOR]><b>- <font color=green>BioHazard A.I.<font color=null>: [M] has called for S.T.A.R.S. Assistance!"
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,3)
				var/y=rand(1,2)
				var/yp=rand(1,3)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp

		STARS_Backup2
			icon = 'Items/Icons/QS_Items.dmi'
			icon_state = "S.T.A.R.S. Bravo Team radio"
			mouse_drag_pointer = "blackhand radio"
			name="S.T.A.R.S. Bravo Team Backup Radio"
			max_grouped_item=1
			cost=4500
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(M.ubhbackup == 1)
					M << "You have used your only allowed S.T.A.R.S. Bravo Team Backup Radio this round!"
					return
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				M.ubhbackup=1
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				M<<"Backup Requested, ETA (10 seconds)"
				sleep(100)
				var/varItem2 = /mob/player/NPC/Mob/Enrico
				new varItem2(locate(M.x-1,M.y,M.z))
				var/varItem3 = /mob/player/NPC/Mob/Kenneth
				new varItem3(locate(M.x+1,M.y,M.z))
				var/varItem4 = /mob/player/NPC/Mob/Rebecca
				new varItem4(locate(M.x,M.y-1,M.z))
				var/varItem5 = /mob/player/NPC/Mob/Richard
				new varItem5(locate(M.x,M.y+1,M.z))
				var/varItem6 = /mob/player/NPC/Mob/Forest
				new varItem6(locate(M.x-2,M.y,M.z))
				var/varItem7 = /mob/player/NPC/Mob/Edward
				new varItem7(locate(M.x+2,M.y,M.z))
				var/varItem8 = /mob/player/NPC/Mob/Brad
				new varItem8(locate(M.x,M.y-2,M.z))
				M<<"Backup has arrived!"
				world<<"<font color=[FIRSTCOLOR]><b>- <font color=green>BioHazard A.I.<font color=null>: [M] has called for S.T.A.R.S. Assistance!"
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,3)
				var/y=rand(1,2)
				var/yp=rand(1,3)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp

		Minibase
			icon = 'icons/Obj.dmi'
			icon_state = "wood_box"
			mouse_drag_pointer = "Wood_Box"
			name="Minibase"
			max_grouped_item=1
			cost=12000
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(M.umbase == 1)
					M << "You have used your only allowed Minibase for this round!"
					return
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				M.umbase=1
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				world<<"<font color=[FIRSTCOLOR]><b>- <font color=green>BioHazard A.I.<font color=red>: [usr] Is setting up a Mini Base"
				M<<"Engineer here! Gotta set this up real quick!"
				sleep(100)
				M<<"OK those Barricades Are done, Lemme call in a couple guys!"
				var/varItem = /obj/Pushable_Obj/Destroyable/Barricade2
				new varItem(locate(M.x-1,M.y-1,M.z))
				new varItem(locate(M.x-1,M.y,M.z))
				new varItem(locate(M.x-1,M.y+1,M.z))
				new varItem(locate(M.x,M.y+1,M.z))
				new varItem(locate(M.x,M.y-1,M.z))
				new varItem(locate(M.x+1,M.y-1,M.z))
				new varItem(locate(M.x+1,M.y+1,M.z))
				new varItem(locate(M.x+1,M.y,M.z))
				sleep(100)
				var/varItem2 = /mob/player/NPC/Mob/Alex_Shepherd
				new varItem2(locate(M.x-2,M.y,M.z))
				var/varItem3 = /mob/player/NPC/Mob/Harry_Mason
				new varItem3(locate(M.x+2,M.y,M.z))
				var/varItem4 = /mob/player/NPC/Mob/James_Sunderland
				new varItem4(locate(M.x,M.y-2,M.z))
				var/varItem5 = /mob/player/NPC/Mob/Jordan_Harris
				new varItem5(locate(M.x,M.y+2,M.z))
				M<<"Its Turret Time!"
				sleep(50)
				var/varItem6 = /mob/player/NPC/Obj/AQS_turret
				new varItem6(locate(M.x+3,M.y+3,M.z))
				var/varItem7 = /mob/player/NPC/Obj/SQS_turret
				new varItem7(locate(M.x-3,M.y+3,M.z))
				var/varItem8 = /mob/player/NPC/Obj/Army_Turret
				new varItem8(locate(M.x,M.y-3,M.z))
				M<<"There we go, Hope to Seeya soon! *leave*"
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)


		Army_QS_Turret
			icon = 'Items/Icons/QS_Items.dmi'
			icon_state = "item2"
			density=0
			max_grouped_item=3
			cost=7500
			name="Army Second Gun Turret"
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				var/varItem = /mob/player/NPC/Obj/Army_QS_Turret
				new varItem(locate(M.x,M.y-1,M.z))
				M<<"Turret Activated."
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)

		BH_QS_Turret
			icon = 'Items/Icons/QS_Items.dmi'
			icon_state = "item3"
			density=0
			max_grouped_item=3
			cost=8000
			name="Black Hand Second Gun Turret"
			DblClick()
				if(GameOn == 1)
					usr << "You can not activate this in the startroom!"
					return
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				var/varItem = /mob/player/NPC/Obj/BH_QS_Turret
				new varItem(locate(M.x,M.y-1,M.z))
				M<<"Turret Activated."
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)
