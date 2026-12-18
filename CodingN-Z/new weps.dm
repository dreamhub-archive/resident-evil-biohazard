mob/player/client/proc/choose_characterstart_items()
	if((length(src.contents)-1)>=(src.maxitems)||GameOn != 1)return
		if(src.ini_icon = 'Leon K..dmi')
			for(var/obj/Pickup/Guns/G in src.contents)
				if(src.items>=src.maxitems)break
				if(G.ammo_path)
					var/obj/Pickup/Items/A = new G.ammo_path
					if(src.ammolimits["[A.name]"]<=0){del(A);continue}
					A.ammount=src.ammolimits["[A.name]"]
					A.suffix="x[A.ammount]"
					src.contents+=A
					src.update_items(1)
		if("Medic")
			//Medic Class
			var/obj/Pickup/Items/S = new/obj/Pickup/Items/Spray
			S.ammount = 2
			S.suffix="x[S.ammount]"
			src.contents+=S
			src.update_items(1)
			if((length(src.contents)-1)<=(src.maxitems-1))
				src.contents+=new/obj/Pickup/Items/TCure
				src.update_items(1)
		if("Arms Specialist")
			for(var/obj/Pickup/Guns/G in src.contents)
				if(src.items>=src.maxitems)break
				if(G.ammo_path)
					var/obj/Pickup/Items/A = new G.ammo_path
					if(src.ammolimits["[A.name]"]<=0){del(A);continue}
					A.ammount=src.ammolimits["[A.name]"]
					A.suffix="x[A.ammount]"
					src.contents+=A
					src.update_items(1)
		if("Demolitions")
			var/obj/Pickup/Items/C = new/obj/Pickup/Items/C4
			C.ammount = 2
			C.suffix="x[C.ammount]"
			src.contents+=C
			src.update_items(1)
			if((length(src.contents)-1)<=(src.maxitems-1))
				var/obj/Pickup/Items/T = new/obj/Pickup/Items/TripWire
				T.ammount = 2
				T.suffix="x[T.ammount]"
				src.contents+=T
				src.update_items(1)
			src.grenade=5
			src.mine=5
		if("Infiltrator")
			src.contents+= new/obj/Pickup/Items/Spray
			src.update_items(1)
			if((length(src.contents)-1)<=(src.maxitems-1))
				src.contents+=new/obj/Pickup/Items/TripWire
				src.update_items(1)