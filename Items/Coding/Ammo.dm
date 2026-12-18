obj/Pickup
	Items

		Ammo_Light_Handgun
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "ammo"
			name="9mm Parabellum Rounds"
			ammotogive=50
			max_grouped_item=10
			cost=80
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["9mm Parabellum Rounds"] = M.weapon.ammo
					if(M.ammo["9mm Parabellum Rounds"] >= MAXLHAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["9mm Parabellum Rounds"] += src.ammotogive
					if(M.ammo["9mm Parabellum Rounds"] >= MAXLHAMMO+M.ammoadd)
						M.ammo["9mm Parabellum Rounds"] = MAXLHAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["9mm Parabellum Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
		Ammo_Heavy_Handgun
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "ammo4"
			name=".357 Magnum Rounds"
			ammotogive=20
			max_grouped_item=10
			cost=220
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo[".357 Magnum Rounds"] = M.weapon.ammo
					if(M.ammo[".357 Magnum Rounds"] >= MAXHHAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo[".357 Magnum Rounds"] += src.ammotogive
					if(M.ammo[".357 Magnum Rounds"] >= MAXHHAMMO+M.ammoadd)
						M.ammo[".357 Magnum Rounds"] = MAXHHAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo[".357 Magnum Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
		Ammo_Shotgun
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "ammo2"
			name="12 Gauge Shells"
			ammotogive=30
			max_grouped_item=10
			cost=170
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["12 Gauge Shells"] = M.weapon.ammo
					if(M.ammo["12 Gauge Shells"] >= MAXSGAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["12 Gauge Shells"] += src.ammotogive
					if(M.ammo["12 Gauge Shells"] >= MAXSGAMMO+M.ammoadd)
						M.ammo["12 Gauge Shells"] = MAXSGAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["12 Gauge Shells"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
		Ammo_Light_Machinegun
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "ammo3"
			name=".45 ACP Rounds"
			ammotogive=100
			max_grouped_item=10
			cost=148
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo[".45 ACP Rounds"] = M.weapon.ammo
					if(M.ammo[".45 ACP Rounds"] >= MAXACPAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo[".45 ACP Rounds"] += src.ammotogive
					if(M.ammo[".45 ACP Rounds"] >= MAXACPAMMO+M.ammoadd)
						M.ammo[".45 ACP Rounds"] = MAXACPAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo[".45 ACP Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
		Ammo_Heavy_Machinegun
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "ammo6"
			name="5.56mm NatO Rounds"
			ammotogive=100
			max_grouped_item=10
			cost=190
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["5.56mm NatO Rounds"] = M.weapon.ammo
					if(M.ammo["5.56mm NatO Rounds"] >= MAXNATOAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["5.56mm NatO Rounds"] += src.ammotogive
					if(M.ammo["5.56mm NatO Rounds"] >= MAXNATOAMMO+M.ammoadd)
						M.ammo["5.56mm NatO Rounds"] = MAXNATOAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["5.56mm NatO Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)

		Ammo_Vulcan
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "ammo10"
			name="Vulcan Minigun Rounds"
			ammotogive=200
			max_grouped_item=10
			cost=160
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["Vulcan Minigun Rounds"] = M.weapon.ammo
					if(M.ammo["Vulcan Minigun Rounds"] >= MAXVMAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Vulcan Minigun Rounds"] += src.ammotogive
					if(M.ammo["Vulcan Minigun Rounds"] >= MAXVMAMMO+M.ammoadd)
						M.ammo["Vulcan Minigun Rounds"] = MAXVMAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["Vulcan Minigun Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)

		Ammo_Sniper
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "ammo5"
			name="7.62x54mmR Rounds"
			ammotogive=50
			max_grouped_item=10
			cost=440
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["7.62x54mmR Rounds"] = M.weapon.ammo
					if(M.ammo["7.62x54mmR Rounds"] >= MAXMMRAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["7.62x54mmR Rounds"] += src.ammotogive
					if(M.ammo["7.62x54mmR Rounds"] >= MAXMMRAMMO+M.ammoadd)
						M.ammo["7.62x54mmR Rounds"] = MAXMMRAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["7.62x54mmR Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
		Ammo_Sniper2
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "ammo7"
			name=".50 CC Rounds"
			ammotogive=20
			max_grouped_item=10
			cost=660
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo[".50 CC Rounds"] = M.weapon.ammo
					if(M.ammo[".50 CC Rounds"] >= MAX50CCAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo[".50 CC Rounds"] += src.ammotogive
					if(M.ammo[".50 CC Rounds"] >= MAX50CCAMMO+M.ammoadd)
						M.ammo[".50 CC Rounds"] = MAX50CCAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo[".50 CC Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
		Ammo_Flame
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "flame"
			name="Flame Rounds"
			ammotogive=10
			max_grouped_item=10
			cost=320
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/flame)
								M.ammo["Flame Rounds"] = M.weapon.ammo
					if(M.ammo["Flame Rounds"] >= MAXNADEAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Flame Rounds"] += src.ammotogive
					if(M.ammo["Flame Rounds"] >= MAXNADEAMMO+M.ammoadd)
						M.ammo["Flame Rounds"] = MAXNADEAMMO+M.ammoadd
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/flame)
								M.weapon.ammo = M.ammo["Flame Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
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
		Ammo_Acid
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "acid"
			name="Acid Rounds"
			ammotogive=20
			max_grouped_item=10
			cost=320
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/acid)
								M.ammo["Acid Rounds"] = M.weapon.ammo
					if(M.ammo["Acid Rounds"] >= MAXNADEAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Acid Rounds"] += src.ammotogive
					if(M.ammo["Acid Rounds"] >= MAXNADEAMMO+M.ammoadd)
						M.ammo["Acid Rounds"] = MAXNADEAMMO+M.ammoadd
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/acid)
								M.weapon.ammo = M.ammo["Acid Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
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
		Ammo_Freeze
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "freeze"
			name="Freeze Rounds"
			ammotogive=20
			max_grouped_item=10
			cost=320
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/freeze)
								M.ammo["Freeze Rounds"] = M.weapon.ammo
					if(M.ammo["Freeze Rounds"] >= MAXNADEAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Freeze Rounds"] += src.ammotogive
					if(M.ammo["Freeze Rounds"] >= MAXNADEAMMO+M.ammoadd)
						M.ammo["Freeze Rounds"] = MAXNADEAMMO+M.ammoadd
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/freeze)
								M.weapon.ammo = M.ammo["Freeze Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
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
		Ammo_Explosive
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "explosive"
			name="Explosive Rounds"
			ammotogive=20
			max_grouped_item=10
			cost=320
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/explosive)
								M.ammo["Explosive Rounds"] = M.weapon.ammo
					if(M.ammo["Explosive Rounds"] >= MAXNADEAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Explosive Rounds"] += src.ammotogive
					if(M.ammo["Explosive Rounds"] >= MAXNADEAMMO+M.ammoadd)
						M.ammo["Explosive Rounds"] = MAXNADEAMMO+M.ammoadd
					if(M.weapon)
						if(M.weapon.grenade_launcher)
							if(M.weapon.projectile == /obj/projectiles/explosive)
								M.weapon.ammo = M.ammo["Explosive Rounds"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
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

		Ammo_Rocket
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "rocket"
			name="Rocket Ammo"
			ammotogive=3
			max_grouped_item=10
			cost=400
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["Rocket Ammo"] = M.weapon.ammo
					if(M.ammo["Rocket Ammo"] >= MAXROCKETAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Rocket Ammo"] += src.ammotogive
					if(M.ammo["Rocket Ammo"] >= MAXROCKETAMMO+M.ammoadd)
						M.ammo["Rocket Ammo"] = MAXROCKETAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["Rocket Ammo"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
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
		Ammo_Lightning
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "ammo9"
			name="Lightning Shot Ammo"
			ammotogive=10
			max_grouped_item=10
			cost=190
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["Lightning Shot Ammo"] = M.weapon.ammo
					if(M.ammo["Lightning Shot Ammo"] >= MAXLAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Lightning Shot Ammo"] += src.ammotogive
					if(M.ammo["Lightning Shot Ammo"] >= MAXLAMMO+M.ammoadd)
						M.ammo["Lightning Shot Ammo"] = MAXLAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["Lightning Shot Ammo"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)

		Ammo_Lightning2
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "ammob"
			name="Black Lightning Shot Ammo"
			ammotogive=10
			max_grouped_item=10
			cost=190
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["Black Lightning Shot Ammo"] = M.weapon.ammo
					if(M.ammo["Black Lightning Shot Ammo"] >= MAXLAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Black Lightning Shot Ammo"] += src.ammotogive
					if(M.ammo["Black Lightning Shot Ammo"] >= MAXLAMMO+M.ammoadd)
						M.ammo["Black Lightning Shot Ammo"] = MAXLAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["Black Lightning Shot Ammo"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)

		Ammo_Flame_Charge
			icon = 'icons/Ammo.dmi'
			icon_state = "ammo15"
			name="Flame Charge"
			ammotogive=20
			max_grouped_item=10
			cost=400
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["Flame Charge"] = M.weapon.ammo
					if(M.ammo["Flame Charge"] >= MAXFLAMEAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Flame Charge"] += src.ammotogive
					if(M.ammo["Flame Charge"] >= MAXFLAMEAMMO+M.ammoadd)
						M.ammo["Flame Charge"] = MAXFLAMEAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["Flame Charge"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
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

		Ammo_Freeze_Charge
			icon = 'icons/Ammo.dmi'
			icon_state = "ammo14"
			name="Freeze Charge"
			ammotogive=20
			max_grouped_item=10
			cost=400
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["Freeze Charge"] = M.weapon.ammo
					if(M.ammo["Freeze Charge"] >= MAXICEAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Freeze Charge"] += src.ammotogive
					if(M.ammo["Freeze Charge"] >= MAXICEAMMO+M.ammoadd)
						M.ammo["Freeze Charge"] = MAXICEAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["Freeze Charge"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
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

		Ammo_Acid_Charge
			icon = 'icons/Ammo.dmi'
			icon_state = "ammo13"
			name="Acid Charge"
			ammotogive=20
			max_grouped_item=10
			cost=400
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["Acid Charge"] = M.weapon.ammo
					if(M.ammo["Acid Charge"] >= MAXACIDAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["Acid Charge"] += src.ammotogive
					if(M.ammo["Acid Charge"] >= MAXACIDAMMO+M.ammoadd)
						M.ammo["Acid Charge"] = MAXACIDAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["Acid Charge"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)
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

		Ammo_SB_Rockets
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "ammo11"
			name="SwitchBlade Rocket Ammo"
			ammotogive=4
			max_grouped_item=10
			cost=500
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["SwitchBlade Rocket Ammo"] = M.weapon.ammo
					if(M.ammo["SwitchBlade Rocket Ammo"] >= MAXSBRAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["SwitchBlade Rocket Ammo"] += src.ammotogive
					if(M.ammo["SwitchBlade Rocket Ammo"] >= MAXSBRAMMO+M.ammoadd)
						M.ammo["SwitchBlade Rocket Ammo"] = MAXSBRAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["SwitchBlade Rocket Ammo"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)

		Ammo_SB_Machinegun
			icon = 'Items/Icons/Ammo.dmi'
			icon_state = "ammo12"
			name="SwitchBlade Machinegun Ammo"
			ammotogive=100
			max_grouped_item=10
			cost=300
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.ammo["SwitchBlade Machinegun Ammo"] = M.weapon.ammo
					if(M.ammo["SwitchBlade Machinegun Ammo"] >= MAXSBMAMMO+M.ammoadd)
						M<<"Ammo is full"
						return
					src.ammount--
					if(src.ammount <=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					M.ammo["SwitchBlade Machinegun Ammo"] += src.ammotogive
					if(M.ammo["SwitchBlade Machinegun Ammo"] >= MAXSBMAMMO+M.ammoadd)
						M.ammo["SwitchBlade Machinegun Ammo"] = MAXSBMAMMO+M.ammoadd
					if(M.weapon && M.weapon.ammo_type == src.name)
						M.weapon.ammo = M.ammo["SwitchBlade Machinegun Ammo"]
					if(src.ammount <= 0) M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(src.ammount <= 0)del(src)