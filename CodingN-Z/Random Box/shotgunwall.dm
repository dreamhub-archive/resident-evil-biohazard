obj/Other
	Olympia_Rack
		icon='Guns/Icons/Shotguns.dmi'
		icon_state="wall"
		name = "Shotgun Rack"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_Shotgun(usr)
		proc/Buy_Shotgun(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy the Olympia for $500","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 500) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 500
				M.contents+=new/obj/Pickup/Guns/Olympia
				M.update_items()
				switch(rand(1,8))
					if(1)view(6)<<"<font color = black>[usr] says: I used this to kill a bear once, she was also my first wife."
					if(2)view(6)<<"<font color = black>[usr] says: Nothing says I love you quite like a shotgun."
					if(3)view(6)<<"<font color = black>[usr] says: Death is inevitable, like hangovers, I know."
					if(4)view(6)<<"<font color = black>[usr] says: This is gonna put their guts on the outside"
					if(5)view(6)<<"<font color = black>[usr] says: Time to make some Z chowder."
					if(6)view(6)<<"<font color = black>[usr] says: I'm gonna spill their guts all over the place, HAHA!"
					if(7)view(6)<<"<font color = black>[usr] says: A Skill-less, yet powerful weapon!"
					if(8)view(6)<<"<font color = black>[usr] says: Eenie meenie miney SHOTGUN!"
				M << "You recieved a <font color = red>Olympia</font> from the Shotgun Rack. It has been added to your inventory."

	Spas_12_Rack
		icon='Guns/Icons/Shotguns.dmi'
		icon_state="wall"
		name = "Shotgun Rack"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_Shotgun(usr)
		proc/Buy_Shotgun(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy the Spas 12 for $1500","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 1500) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 1500
				M.contents+=new/obj/Pickup/Guns/Spaz_12
				M.update_items()
				switch(rand(1,8))
					if(1)view(6)<<"<font color = black>[usr] says: Blowin' off limbs is one of my specialties!"
					if(2)view(6)<<"<font color = black>[usr] says: I got two words for you: ka-fucking-boom freak bag!"
					if(3)view(6)<<"<font color = black>[usr] says: They're going down. One. Limb. At a time."
					if(4)view(6)<<"<font color = black>[usr] says: Ah, the same weapon I used to kill my first wife. She was bitch!"
					if(5)view(6)<<"<font color = black>[usr] says: NO! THE VOICES! STOP!"
					if(6)view(6)<<"<font color = black>[usr] says: An operation is best performed with a shotgun."
					if(7)view(6)<<"<font color = black>[usr] says: I used this to kill a bear once, she was also my first wife."
					if(8)view(6)<<"<font color = black>[usr] says: I here this weapon cures living."
				M << "You recieved a <font color = red>Spas 12</font> from the Shotgun Rack. It has been added to your inventory."

	Stakeout_Rack
		icon='Guns/Icons/Shotguns.dmi'
		icon_state="wall"
		name = "Shotgun Rack"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_Shotgun(usr)
		proc/Buy_Shotgun(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy the Stakeout for $1000","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 1000) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 1000
				M.contents+=new/obj/Pickup/Guns/Stakeout
				M.update_items()
				switch(rand(1,7))
					if(1)view(6)<<"<font color = black>[usr] says: Alright, who wants a buckshot rye?"
					if(2)view(6)<<"<font color = black>[usr] says: No more nice guy Bone Jaw, I'm gonna kick your ass"
					if(3)view(6)<<"<font color = black>[usr] says: Just like the one I keep under my bed!"
					if(4)view(6)<<"<font color = black>[usr] says: The Fist of Stalin... up your ass!"
					if(5)view(6)<<"<font color = black>[usr] says: Time to make some noise!"
					if(6)view(6)<<"<font color = black>[usr] says: This makes [usr] very happy, like first date! ...I bring home flowers!"
					if(7)view(6)<<"<font color = black>[usr] says: I will cut them down... one limb at a time!"
				M << "You recieved a <font color = red>Stakeout</font> from the Shotgun Rack. It has been added to your inventory."