obj/Special
	Item
		Detonator
			var/clicked=0
			icon = 'Items/Icons/C4.dmi'
			icon_state="Detonator"
			DblClick()
				var/mob/player/client/p=usr
				if(!p.gamein||GameOver||clicked)return
				src.clicked=1;spawn(20)if(src)src.clicked=0
				for(var/obj/Pickup/Items/C4/C in world)
					if(GameOver)break
					if(C.armed&&C.owner==p.key)
						C.BlowUp(3,675,p)
						sleep(10)

obj/Pickup
	Items

		C4
			var
				armed=0
				owner=0
			icon = 'Items/Icons/C4.dmi'
			icon_state = "C4"
			name="C4"
			max_grouped_item=20
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					src.ammount--
					if(src.ammount<=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					if(src.ammount<=0)
						src.armed=1
						src.owner=M.key
						src.icon_state="C4_Set"
						src.loc=M.loc
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
						M.update_items()
					else
						var/obj/Pickup/Items/C4/O=new src.type(M.loc)
						O.armed=1
						O.owner=M.key
						O.icon_state="C4_Set"
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)