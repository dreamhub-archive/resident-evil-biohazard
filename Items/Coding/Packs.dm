obj/Pickup
	Items

		BasicAmmopack
			icon = 'Items/Icons/Packs.dmi'
			icon_state = "apack"
			mouse_drag_pointer = "apack"
			name="Basic Ammo Pack"
			max_grouped_item=5
			cost=500
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				var/varItem = /obj/Pickup/Items/Ammo_Heavy_Machinegun
				new varItem(locate(M.x,M.y-1,M.z))
				new varItem(locate(M.x,M.y-1,M.z))
				new varItem(locate(M.x,M.y-1,M.z))
				new varItem(locate(M.x,M.y-1,M.z))
				var/varItem2 = /obj/Pickup/Items/Ammo_Shotgun
				new varItem2(locate(M.x,M.y-1,M.z))
				new varItem2(locate(M.x,M.y-1,M.z))
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)

		BasicMedipack
			icon = 'Items/Icons/Packs.dmi'
			icon_state = "mpack"
			mouse_drag_pointer = "mpack"
			name="Basic MediPack"
			max_grouped_item=5
			cost=500
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				var/varItem = /obj/Pickup/Items/TCure
				new varItem(locate(M.x,M.y-1,M.z))
				new varItem(locate(M.x,M.y-1,M.z))
				var/varItem2 = /obj/Pickup/Items/Spray
				new varItem2(locate(M.x,M.y-1,M.z))
				new varItem2(locate(M.x,M.y-1,M.z))
				var/varItem3 = /obj/Pickup/Items/Grenade
				new varItem3(locate(M.x,M.y-1,M.z))
				new varItem3(locate(M.x,M.y-1,M.z))
				new varItem3(locate(M.x,M.y-1,M.z))
				new varItem3(locate(M.x,M.y-1,M.z))
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)

		BasicDemopack
			icon = 'Items/Icons/Packs.dmi'
			icon_state = "dpack"
			mouse_drag_pointer = "dpack"
			name="Basic DemoPack"
			max_grouped_item=5
			cost=500
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				src.ammount--
				if(src.ammount<=0)src.suffix=null
				else src.suffix="x[src.ammount]"
				var/varItem = /obj/Pickup/Items/Grenade
				new varItem(locate(M.x,M.y-1,M.z))
				new varItem(locate(M.x,M.y-1,M.z))
				new varItem(locate(M.x,M.y-1,M.z))
				new varItem(locate(M.x,M.y-1,M.z))
				var/varItem2 = /obj/Pickup/Items/C4
				new varItem2(locate(M.x,M.y-1,M.z))
				new varItem2(locate(M.x,M.y-1,M.z))
				var/varItem3 = /obj/Pickup/Items/TripWire
				new varItem3(locate(M.x,M.y-1,M.z))
				new varItem3(locate(M.x,M.y-1,M.z))
				var/varItem4 = /obj/Pickup/Items/Land_Mine
				new varItem4(locate(M.x,M.y-1,M.z))
				new varItem4(locate(M.x,M.y-1,M.z))
				new varItem4(locate(M.x,M.y-1,M.z))
				new varItem4(locate(M.x,M.y-1,M.z))
				if(!src.suffix)M.contents-=src
				M.update_items()
				M<<sound(SOUND_CLICK,0,0,0,volume=40)
				if(!src.suffix)del(src)