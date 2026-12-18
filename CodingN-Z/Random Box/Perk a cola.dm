obj/Other
	Juggernog_Machine
		icon='icons/Chest.dmi'
		icon_state="Juggernog"
		name = "Juggernog Machine"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_Juggernog(usr)
		proc/Buy_Juggernog(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy a bottle of Juggernog for $2500","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 2500) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 2500
				M.contents+=new/obj/Pickup/Items/Juggernog
				M.update_items()

	Speed_Cola_Machine
		icon='icons/Chest.dmi'
		icon_state="Speed Cola"
		name = "Speed Cola Machine"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_Juggernog(usr)
		proc/Buy_Juggernog(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy a can of Speed Cola for $3000","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 3000) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 3000
				M.contents+=new/obj/Pickup/Items/Speed_Cola
				M.update_items()

	Candolier_Machine
		icon='icons/Chest.dmi'
		icon_state="Candolier"
		name = "Candolier Machine"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_Juggernog(usr)
		proc/Buy_Juggernog(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy a can of Candolier for $1500","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 1500) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 1500
				M.contents+=new/obj/Pickup/Items/Candolier
				M.update_items()

	Boomshine_Machine
		icon='icons/Chest.dmi'
		icon_state="Boomshine"
		name = "BoomShine Machine"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_Juggernog(usr)
		proc/Buy_Juggernog(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy a bottle of BoomShine for $500","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 500) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 500
				M.contents+=new/obj/Pickup/Items/BoomShine
				M.update_items()