obj/Other
	RandomBox2
		icon='icons/Chest.dmi'
		icon_state="random1"
		name = "Teir 4 Random Box"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Roll(usr)
		proc/Roll(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to random roll? 2500 Per Roll. Small chance to get a Teir 2 gun.","Destroy") in list("Roll","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Roll")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 2500) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 2500
				var/they_see_me_rollin = rand(1,30)
				var/tmp/list/getlist = newlist(/obj/Pickup/Guns/Glock_18,\
										/obj/Pickup/Guns/Magnum,\
										/obj/Pickup/Guns/Magnum_357,\
										/obj/Pickup/Guns/Rocket_Launcher,\
										/obj/Pickup/Guns/Grenade_Launcher,\
										/obj/Pickup/Guns/B_O_W,\
										/obj/Pickup/Guns/M29,\
										/obj/Pickup/Guns/P90,\
										/obj/Pickup/Guns/FlameThrower,\
										/obj/Pickup/Guns/Reaper,\
										/obj/Pickup/Guns/Morrita,\
										/obj/Pickup/Guns/Acid_Shooter,\
										/obj/Pickup/Guns/Freeze_Ray,\
										/obj/Pickup/Guns/M4203,\
										/obj/Pickup/Guns/M60,\
										/obj/Pickup/Guns/DoomsDay,\
										/obj/Pickup/Guns/R700,\
										/obj/Pickup/Guns/Scout,\
										/obj/Pickup/Guns/Assault_Shotgun,\
										/obj/Pickup/Guns/FiftyCaliber,\
										/obj/Pickup/Guns/RPD,\
										/obj/Pickup/Guns/HMG,\
										/obj/Pickup/Guns/Thompson,\
										/obj/Pickup/Guns/Famas,\
										/obj/Pickup/Guns/Rem870,\
										/obj/Pickup/Guns/MP5K,\
										/obj/Pickup/Guns/Beowulf,\
										/obj/Pickup/Guns/RD)
				var/obj/Pickup/varItem = getlist[they_see_me_rollin]
				M.contents+=new varItem.type
				M.update_items()
				M << "You recieved a <font color = red>[varItem.name]</font> from the Random Box. It has been added to your inventory."