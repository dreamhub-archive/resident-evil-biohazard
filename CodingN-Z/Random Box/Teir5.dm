obj/Other
	RandomBox1
		icon='icons/Chest.dmi'
		icon_state="random1"
		name = "Teir 5 Random Box"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Roll(usr)
		proc/Roll(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to random roll? 2000 Per Roll. Small chance to get a Teir 4 gun.","Destroy") in list("Roll","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Roll")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 2000) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 2000
				var/they_see_me_rollin = rand(1,22)
				var/tmp/list/getlist = newlist(/obj/Pickup/Guns/Spaz_12,\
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