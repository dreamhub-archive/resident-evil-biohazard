obj/Other
	Broken_Butterfly_Rack
		icon='Guns/Icons/Handguns.dmi'
		icon_state="BBwall"
		name = "Pistol Rack"
		density=1
		DblClick()
			if(usr in oview(src,1))
				src.Buy_Revolver(usr)
		proc/Buy_Revolver(var/mob/player/client/M)
			if(!(src in oview(1))||M.shopping||M.tm_inmenu)return
			var/Random = input("Would you like to buy the Broken Butterfly for $3000","Destroy") in list("Buy","Cancel")
			if(Random == "Cancel")
				return
			if(Random == "Buy")
				if(M.items>=M.maxitems){M<<"Your inventory is full.";return}
				if(M.cash < 3000) {M<< "You do not have enough cash to do this!";return}
				M.cash -= 3000
				M.contents+=new/obj/Pickup/Guns/Broken_Butterfly
				M.update_items()
				switch(rand(1,8))
					if(1)view(6)<<"<font color = black>[usr] says: I'm gonna put them back in the ground!"
					if(2)view(6)<<"<font color = black>[usr] says: You undead punks feeling lucky?"
					if(3)view(6)<<"<font color = black>[usr] says: Oh, it feels so good in my hands..."
					if(4)view(6)<<"<font color = black>[usr] says: Draw, motherfuckers!"
					if(5)view(6)<<"<font color = black>[usr] says: Go ahead slackjaw, make my day!"
					if(6)view(6)<<"<font color = black>[usr] says: Six shots, six kills!"
					if(7)view(6)<<"<font color = black>[usr] says: Reminds me of the Wild Wild West."
					if(8)view(6)<<"<font color = black>[usr] says: The Americans did something right."
				M << "You recieved a <font color = red>Broken Butterfly</font> from the Pistol Rack. It has been added to your inventory."
