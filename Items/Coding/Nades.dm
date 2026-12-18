obj/Pickup
	Items

		Grenade
			icon = 'Items/Icons/Nades.dmi'
			icon_state = "grenade"
			density=0
			name="Grenade"
			New()
				..()
				var/x=rand(1,2)
				var/xp=rand(1,8)
				var/y=rand(1,2)
				var/yp=rand(1,8)
				switch(x)
					if(1)src.pixel_x+=xp
					if(2)src.pixel_x-=xp
				switch(y)
					if(1)src.pixel_y+=yp
					if(2)src.pixel_y-=yp