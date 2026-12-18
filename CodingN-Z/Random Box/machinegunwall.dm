obj/Other
	M16_Rack
		icon='Guns/Icons/Rifles.dmi'
		icon_state="wall"
		name = "Rifle Rack"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_Rifle(usr)
		proc/Buy_Rifle(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy the M16 for $3000","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 3000) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 3000
				M.contents+=new/obj/Pickup/Guns/M16
				M.update_items()
				switch(rand(1,11))
					if(1)view(6)<<"<font color = black>[usr] says: I like big guns, and I cannot lie."
					if(2)view(6)<<"<font color = black>[usr] says: A big toy for a big boy!"
					if(3)view(6)<<"<font color = black>[usr] says: Same weapon I used to kill my second wife. It was accident!...She talked too much."
					if(4)view(6)<<"<font color = black>[usr] says: Even I can hit something with this!"
					if(5)view(6)<<"<font color = black>[usr] says: Time to rip shit up!"
					if(6)view(6)<<"<font color = black>[usr] says: Rat-a-tat-tat meat sacks!"
					if(7)view(6)<<"<font color = black>[usr] says: As Teddy Roosevelt once said: walk lightly and carry a BFG!"
					if(8)view(6)<<"<font color = black>[usr] says: Lead is gonna fly, and heads are gonna roll!"
					if(9)view(6)<<"<font color = black>[usr] says: Heavy weaponry, ha ha, a real man's toy."
					if(12)view(6)<<"<font color = black>[usr] says: To kill quickly ja, with skill? no."
					if(10)view(6)<<"<font color = black>[usr] says: Fast, strong, deadly, accurate, like my weapon!"
					if(11)view(6)<<"<font color = black>[usr] says: The only thing better than an M16 is, well, two M16s!"
				M << "You recieved a <font color = red>M16</font> from the Rifle Rack. It has been added to your inventory."

	FN_FAL_Rack
		icon='Guns/Icons/Rifles.dmi'
		icon_state="FALwall"
		name = "Rifle Rack"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_Rifle(usr)
		proc/Buy_Rifle(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy the FN FAL for $2500","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 2500) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 2500
				M.contents+=new/obj/Pickup/Guns/FN_FAL
				M.update_items()
				switch(rand(1,6))
					if(1)view(6)<<"<font color = black>[usr] says: Wait,so i cannot just fire with reckless abandon?"
					if(2)view(6)<<"<font color = black>[usr] says: I love this F-ing gun! Get it? FN? Just like... fuck!"
					if(3)view(6)<<"<font color = black>[usr] says: Ah the Falafel - good for eating AND killing."
					if(4)view(6)<<"<font color = black>[usr] says: I wonder if i can make this fully automatic?"
					if(5)view(6)<<"<font color = black>[usr] says: This will protect, While I sing about old Petrovia!"
					if(6)view(6)<<"<font color = black>[usr] says: This will hurt like syphilis. Believe me, I know."
				M << "You recieved a <font color = red>FN FAL</font> from the Rifle Rack. It has been added to your inventory."


	M14_Rack
		icon='Guns/Icons/Rifles.dmi'
		icon_state="wall"
		name = "Rifle Rack"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_Rifle(usr)
		proc/Buy_Rifle(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy the M14 for $500","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 500) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 500
				M.contents+=new/obj/Pickup/Guns/M14
				M.update_items()
				switch(rand(1,11))
					if(1)view(6)<<"<font color = black>[usr] says: This just turned the fun knob up to 11!"
					if(2)view(6)<<"<font color = black>[usr] says: Ugh, this is just so... heavy"
					if(3)view(6)<<"<font color = black>[usr] says: Holding this up makes my arms so tired!"
					if(4)view(6)<<"<font color = black>[usr] says: Hello beautiful, I'll 'cock' you gently"
					if(5)view(6)<<"<font color = black>[usr] says: Snipers may wear diapers, but they get all the ladies!"
					if(6)view(6)<<"<font color = black>[usr] says: I'm an idealist...with a sniper rifle."
					if(7)view(6)<<"<font color = black>[usr] says: Give me a rifle so I can kill all the hippies I see!"
					if(8)view(6)<<"<font color = black>[usr] says: I'm gonna love it, and hug it, and call it Checkers!"
					if(9)view(6)<<"<font color = black>[usr] says: Lets turn those rotten empty heads inside out."
					if(10)view(6)<<"<font color = black>[usr] says: Wonder if they'll even know what hit them?"
					if(11)view(6)<<"<font color = black>[usr] says: Yes, now their kidneys will be all MINE!"
				M << "You recieved a <font color = red>M14</font> from the Rifle Rack. It has been added to your inventory."

	MP5K_Rack
		icon='Guns/Icons/MachineGuns.dmi'
		icon_state="wall"
		name = "SMG Rack"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_SMG(usr)
		proc/Buy_SMG(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy the MP5K Prototype for $1500","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 1500) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 1500
				M.contents+=new/obj/Pickup/Guns/MP5K_Prototype
				M.update_items()
				switch(rand(1,11))
					if(1)view(6)<<"<font color = black>[usr] says: An SMG... now I just need one for my other hand!"
					if(2)view(6)<<"<font color = black>[usr] says: People who like this kind of thing will find this as a sort of thing they like."
					if(3)view(6)<<"<font color = black>[usr] says: That's it? Only one?!"
					if(4)view(6)<<"<font color = black>[usr] says: SMG! Recommended use: short bursts for maximum elicitation of death."
					if(5)view(6)<<"<font color = black>[usr] says: An automatic carbine designed to fire pistol cartridges... genius!"
					if(6)view(6)<<"<font color = black>[usr] says: I like this, a lot."
					if(7)view(6)<<"<font color = black>[usr] says: Nothing like an SMG"
					if(8)view(6)<<"<font color = black>[usr] says: Come baby...we do the 59, eh? He he..."
					if(9)view(6)<<"<font color = black>[usr] says: Not as accurate as my formulas, but it will do."
					if(10)view(6)<<"<font color = black>[usr] says: Ahh.. .a small weapon, very dangerous, just like me."
					if(11)view(6)<<"<font color = black>[usr] says: A most interesting weapon"
				M << "You recieved a <font color = red>MP5K</font> from the SMG Rack. It has been added to your inventory."

	AK_74u_Rack
		icon='Guns/Icons/MachineGuns.dmi'
		icon_state="wall"
		name = "Rifle Rack"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_SMG(usr)
		proc/Buy_SMG(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy the AK-74u for $2500","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 2500) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 2500
				M.contents+=new/obj/Pickup/Guns/AK_74u
				M.update_items()
				switch(rand(1,11))
					if(1)view(6)<<"<font color = black>[usr] says: One hundred twenty rounds per second. More then enough!"
					if(2)view(6)<<"<font color = black>[usr] says: Life is like a box of ammo!"
					if(3)view(6)<<"<font color = black>[usr] says: This I can not wait to use!"
					if(4)view(6)<<"<font color = black>[usr] says: This is what my dreams are made of."
					if(5)view(6)<<"<font color = black>[usr] says: Oh ja, this will work nicely!"
					if(6)view(6)<<"<font color = black>[usr] says: I like this, a lot."
					if(7)view(6)<<"<font color = black>[usr] says: Bitch'in!"
					if(8)view(6)<<"<font color = black>[usr] says: Hear that freak bags, your gunna die!"
					if(9)view(6)<<"<font color = black>[usr] says: I will fire honor at them mightily!"
					if(10)view(6)<<"<font color = black>[usr] says: Chestnuts roasting... as I open fire!"
					if(11)view(6)<<"<font color = black>[usr] says: Vasili would be proud!"
				M << "You recieved a <font color = red>AK-74u</font> from the Rifle Rack. It has been added to your inventory."


	Mosin_Rack
		icon='Guns/Icons/Rifles.dmi'
		icon_state="wall"
		name = "Rifle Rack"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_Rifle(usr)
		proc/Buy_Rifle(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy the Mosin Nagant for $1500","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 1500) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 1500
				M.contents+=new/obj/Pickup/Guns/MosinNagant
				M.update_items()
				switch(rand(1,9))
					if(1)view(6)<<"<font color = black>[usr] says: Shh... I'm gonna take his head off."
					if(2)view(6)<<"<font color = black>[usr] says: They will never hear me coming...*burp*"
					if(3)view(6)<<"<font color = black>[usr] says: *Demented Laughing*"
					if(4)view(6)<<"<font color = black>[usr] says: This one is MINE!!!"
					if(5)view(6)<<"<font color = black>[usr] says: Well, this will do the trick."
					if(6)view(6)<<"<font color = black>[usr] says: The sounds of your brains exploding is like music to my ears"
					if(7)view(6)<<"<font color = black>[usr] says: I will aim carefully, pull the trigger at just the right time... wait, I am too drunk for this."
					if(8)view(6)<<"<font color = black>[usr] says: Great, now I have to hold up both arms!"
					if(9)view(6)<<"<font color = black>[usr] says: Gather around, gather around... it's story time, my children..."
				M << "You recieved a <font color = red>M14</font> from the Rifle Rack. It has been added to your inventory."


	AK_47_Rack
		icon='Guns/Icons/Rifles.dmi'
		icon_state="AKwall"
		name = "Rifle Rack"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_SMG(usr)
		proc/Buy_SMG(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy the AK-47 for $1500","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 1500) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 1500
				M.contents+=new/obj/Pickup/Guns/AK_47
				M.update_items()
				switch(rand(1,11))
					if(1)view(6)<<"<font color = black>[usr] says: What a handsome weapon! Oh, that's my reflection! He he.."
					if(2)view(6)<<"<font color = black>[usr] says: If only divorce was this easy."
					if(3)view(6)<<"<font color = black>[usr] says: Time to rip shit up!"
					if(4)view(6)<<"<font color = black>[usr] says: I used this to kill my relative. She was my fifth wife!"
					if(5)view(6)<<"<font color = black>[usr] says: NOT A CHANCE IN HELL YOU MAGGOT ADDICTS!"
					if(6)view(6)<<"<font color = black>[usr] says: Now serving number one-fifteen!"
					if(7)view(6)<<"<font color = black>[usr] says: No more Mr. Nice Samurai!"
					if(8)view(6)<<"<font color = black>[usr] says: Back to your graves, death pigs!"
					if(9)view(6)<<"<font color = black>[usr] says: Feel the wrath of the Motherland!"
					if(10)view(6)<<"<font color = black>[usr] says: Oorah, Slackjaw sauce comin' up!"
					if(11)view(6)<<"<font color = black>[usr] says: Vasili would be proud!"
				M << "You recieved a <font color = red>AK-47</font> from the Rifle Rack. It has been added to your inventory."
