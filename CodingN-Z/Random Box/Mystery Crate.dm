obj/Other
	RandomBox4
		icon='icons/Chest.dmi'
		icon_state="Mystery"
		name = "Mystery Crate"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Roll(usr)
		proc/Roll(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to random roll? 7500 Per Roll. Small chance to get a special gun.","Destroy") in list("Roll","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Roll")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 7500) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 7500
				var/they_see_me_rollin = rand(1,52)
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
										/obj/Pickup/Guns/LNitro_Assault_Rifle,\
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
										/obj/Pickup/Guns/SD,\
										/obj/Pickup/Guns/Avenger,\
										/obj/Pickup/Guns/RD,\
										/obj/Pickup/Guns/Pump_Shotgun,\
										/obj/Pickup/Guns/Sawnoff,\
										/obj/Pickup/Guns/MP5,\
										/obj/Pickup/Guns/MAC11_SubMachine_Gun,\
										/obj/Pickup/Guns/UMP45,\
										/obj/Pickup/Guns/Uzi,\
										/obj/Pickup/Guns/Assualt_Rifle,\
										/obj/Pickup/Guns/M4_Carbine,\
										/obj/Pickup/Guns/Reaper,\
										/obj/Pickup/Guns/M16,\
										/obj/Pickup/Guns/AK_47,\
										/obj/Pickup/Guns/G3SG1,\
										/obj/Pickup/Guns/Ultimax_100_MK4_LMG,\
										/obj/Pickup/Guns/M249,\
										/obj/Pickup/Guns/MP40,\
										/obj/Pickup/Guns/TMP,\
										/obj/Pickup/Guns/MosinNagant,\
										/obj/Pickup/Guns/Sig,\
										/obj/Pickup/Guns/RPK,\
										/obj/Pickup/Guns/Rocket_Launcher,\
										/obj/Pickup/Guns/LightningShot)
				var/obj/Pickup/varItem = getlist[they_see_me_rollin]
				M.contents+=new varItem.type
				M.update_items()
				M << "You recieved a <font color = red>[varItem.name]</font> from the Random Box. It has been added to your inventory."