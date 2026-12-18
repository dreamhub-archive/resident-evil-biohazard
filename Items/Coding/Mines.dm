obj/Pickup
	Items

		Land_Mine
			var
				armed=0
				owner=null
			icon = 'Items/Icons/Mines.dmi'
			icon_state = "mine"
			name="Land Mine"
			Trigger(var/mob/M)
				if(!src.armed||src.owner == M)return
				src.BlowUp(2,575,src.owner)
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,3)
				var/y=rand(1,2)
				var/yp=rand(1,3)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp