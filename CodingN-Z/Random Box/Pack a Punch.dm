obj/Other
	RandomBox3
		icon='icons/Chest.dmi'
		icon_state="Pack-a-Punch"
		name = "Pack-a-Punch Machine"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Roll(usr)
		proc/Roll(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to random roll? 15000 Per Roll.","Destroy") in list("Roll","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Roll")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 10000) {M<< "You do not have enough cash to do this!";return}
					/*switch(rand(1,23))
						if(1)view(6)<<"<font color = black>[usr] says: I need more money first, why do we not share the points?"
						if(2)view(6)<<"<font color = black>[usr] says: I require more money."
						if(3)view(6)<<"<font color = black>[usr] says: C'mon, I'm good for it!"
						if(4)view(6)<<"<font color = black>[usr] says: But I want it!"
						if(5)view(6)<<"<font color = black>[usr] says: Im the president of the United States. Open!"
						if(6)view(6)<<"<font color = black>[usr] says: Wait what?! I deserve a celebrity discount!"
						if(7)view(6)<<"<font color = black>[usr] says: Argh...Taxing me like a democrat!"
						if(8)view(6)<<"<font color = black>[usr] says: You dare overprice this!?"
						if(9)view(6)<<"<font color = black>[usr] says: If I were in Cuba this wouldn't happen!"
						if(10)view(6)<<"<font color = black>[usr] says: Ladrón capitalista!"
						if(11)view(6)<<"<font color = black>[usr] says: Insufficient funds..."
						if(12)view(6)<<"<font color = black>[usr] says: Damn, my math was wrong!"
						if(13)view(6)<<"<font color = black>[usr] says: Not enough money? Time to re-examine the budget!"
						if(14)view(6)<<"<font color = black>[usr] says: Guess I shouldn't have made those budget cuts"
						if(15)view(6)<<"<font color = black>[usr] says: Lesson number 8: Be prepared to re-examine your reasoning."
						if(16)view(6)<<"<font color = black>[usr] says: Please, I have no job!"
						if(17)view(6)<<"<font color = black>[usr] says: What?! That stripper must've stolen my money!"
						if(18)view(6)<<"<font color = black>[usr] says: I need more honor!"
						if(19)view(6)<<"<font color = black>[usr] says: I am nothing but a peasant!"
						if(20)view(6)<<"<font color = black>[usr] says: Alas, the doctor is too poor to buy this..."
						if(21)view(6)<<"<font color = black>[usr] says: Oh, the inflation is killing me!"
						if(22)view(6)<<"<font color = black>[usr] says: I must destroy more undead for this gift"
						if(23)view(6)<<"<font color = black>[usr] says: That stripper DID take all my money!... Bitch..."*/
				if(M.cash >= 10000)
					M.cash -= 10000
					var/they_see_me_rollin = rand(1,24)
					var/tmp/list/getlist = newlist(/obj/Pickup/Guns/Tac_Pistol,\
											/obj/Pickup/Guns/MP115_Kollider,\
											/obj/Pickup/Guns/SD,\
											/obj/Pickup/Guns/LNitro_Assault_Rifle,\
											/obj/Pickup/Guns/Lightning_Strike,\
											/obj/Pickup/Guns/Wunderwaffe,\
											/obj/Pickup/Guns/Predator,\
												/obj/Pickup/Guns/Magnum_2,\
											/obj/Pickup/Guns/Samurai_Edge,\
											/obj/Pickup/Guns/Gibs,\
											/obj/Pickup/Guns/AK_74fu2,\
											/obj/Pickup/Guns/VP07_Burst,\
											/obj/Pickup/Guns/Freeze_Ray2,\
											/obj/Pickup/Guns/G16GL35,\
											/obj/Pickup/Guns/Mnesia,\
											/obj/Pickup/Guns/Skullcrusher,\
											/obj/Pickup/Guns/AUG50M3,\
											/obj/Pickup/Guns/Hades,\
											/obj/Pickup/Guns/Custom_TMP,\
											/obj/Pickup/Guns/Handcannon,\
											/obj/Pickup/Guns/EPC_WN,\
											/obj/Pickup/Guns/Spaz_24,\
											/obj/Pickup/Guns/Raid,\
											/obj/Pickup/Guns/RD)
					var/obj/Pickup/varItem = getlist[they_see_me_rollin]
					M.contents+=new varItem.type
					M.update_items()
					M << "You recieved a <font color = red>[varItem.name]</font> from the Pack-a-Punch Machine. It has been added to your inventory."
					switch(rand(1,18))
						if(1)view(6)<<"<font color = black>[usr] says: The doctor is in!"
						if(2)view(6)<<"<font color = black>[usr] says: Oorah Pack a Punch! Where's that dead meat?"
						if(3)view(6)<<"<font color = black>[usr] says: That's what I need... more fucking firepower!!"
						if(4)view(6)<<"<font color = black>[usr] says: I'm makin' some freak-meat stew! Who wants some?"
						if(5)view(6)<<"<font color = black>[usr] says: Pack-a-punch? Oh my God, I think it makes vodka"
						if(6)view(6)<<"<font color = black>[usr] says: This weapon has honor!"
						if(7)view(6)<<"<font color = black>[usr] says: This will do very nicely... hehehe."
						if(8)view(6)<<"<font color = black>[usr] says: We are going to need more body-bags!"
						if(9)view(6)<<"<font color = black>[usr] says: Ahh, I love it. STAY AWAY THIS IS MINE!"
						if(10)view(6)<<"<font color = black>[usr] says: Ask not what your gun can do for you, but what you can do for your gun!"
						if(11)view(6)<<"<font color = black>[usr] says: This is how you pack-a-punch."
						if(12)view(6)<<"<font color = black>[usr] says: Bring on the hippies! The commies! The commies and the hippies! Bah! Both of them!"
						if(13)view(6)<<"<font color = black>[usr] says: I might actually smile...*might*."
						if(14)view(6)<<"<font color = black>[usr] says: That's right...you're going to give me what I want."
						if(15)view(6)<<"<font color = black>[usr] says: No more Mr. Nice Secretary!"
						if(16)view(6)<<"<font color = black>[usr] says: Don't worry guys! Nikolai is coming for you!"
						if(17)view(6)<<"<font color = black>[usr] says: I'm going to kill SOOOOO many now."
						if(18)view(6)<<"<font color = black>[usr] says: The Fatherland would be so proud! Such a shame......"
					/*
					if(19)view(6)<<"<font color = black>[usr] says: We are going to need more body-bags!"
					if(20)view(6)<<"<font color = black>[usr] says: Ahh, I love it. STAY AWAY THIS IS MINE!"
					if(21)view(6)<<"<font color = black>[usr] says: The doctor is in!"
					if(22)view(6)<<"<font color = black>[usr] says: Oorah Pack a Punch! Where's that dead meat?"
					if(23)view(6)<<"<font color = black>[usr] says: That's what I need... more fucking firepower!!"
					if(24)view(6)<<"<font color = black>[usr] says: I'm makin' some freak-meat stew! Who wants some?"
					if(25)view(6)<<"<font color = black>[usr] says: Pack-a-punch? Oh my God, I think it makes vodka"
					if(26)view(6)<<"<font color = black>[usr] says: This weapon has honor!"
					if(27)view(6)<<"<font color = black>[usr] says: This will do very nicely... hehehe."
					if(28)view(6)<<"<font color = black>[usr] says: We are going to need more body-bags!"
					if(29)view(6)<<"<font color = black>[usr] says: Ahh, I love it. STAY AWAY THIS IS MINE!"
					if(30)view(6)<<"<font color = black>[usr] says: The doctor is in!"
					if(31)view(6)<<"<font color = black>[usr] says: Oorah Pack a Punch! Where's that dead meat?"
					if(32)view(6)<<"<font color = black>[usr] says: That's what I need... more fucking firepower!!"
					if(33)view(6)<<"<font color = black>[usr] says: I'm makin' some freak-meat stew! Who wants some?"
					if(34)view(6)<<"<font color = black>[usr] says: Pack-a-punch? Oh my God, I think it makes vodka"
					if(35)view(6)<<"<font color = black>[usr] says: This weapon has honor!"
					if(36)view(6)<<"<font color = black>[usr] says: This will do very nicely... hehehe."
					if(37)view(6)<<"<font color = black>[usr] says: We are going to need more body-bags!"
					if(38)view(6)<<"<font color = black>[usr] says: Ahh, I love it. STAY AWAY THIS IS MINE!"*/