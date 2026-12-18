obj/Pickup
	Guns


// ======== Teir 1 ===========
// ======== Teir 2 ===========
// ======== Teir 3 ===========
// ======== Teir 4 ===========

		R700
			name = "R700"
			icon = 'Guns/Icons/Snipers.dmi'
			icon_state = "R700"
			clip=1
			mclip=1
			maxammo=MAX50CCAMMO
			firerate=50
			fire_power=200
			reload_time=20
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_MOSIN_FIRE
			ammo_type=".50 CC Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/50Caliber.dmi'
			sniper=1
			sound_wav=70
			at=6
			cost=8000
			range = 50
			clip_level_cost=400
			firerate_level_cost=200
			gunpower_level_cost=200
			upgrade_mc=list(4,5,10)
			upgrade_fp=list(220,240,260,280,360)
			upgrade_rs=list(19.5,19,18,17,11)
			upgrade_fr=list(40,30,20,10)
			ammo_path=/obj/Pickup/Items/Ammo_Sniper2
			verb
				Sniper_Mode()
					set category = "Commands"
					set src in usr
					set category = null
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver||M.sniper_mode)return
					if(M.weapon == src)
						var/turf/T = M.loc
						if(!T)return
						M.sniper_mode = 1
						M.eye_x=T.x
						M.eye_y=T.y
						M.eye_z=T.z
						M.client.eye=locate(M.eye_x, M.eye_y, M.eye_z)

		Scout
			name = "Scout"
			icon = 'Guns/Icons/Snipers.dmi'
			icon_state = "Scout"
			clip=1
			mclip=1
			maxammo=MAX50CCAMMO
			firerate=26
			fire_power=250
			reload_time=36
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_MOSIN_FIRE
			ammo_type="7.62x54mmR Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/Scout.dmi'
			sniper=1
			sound_wav=70
			at=6
			cost=6700
			range = 32
			clip_level_cost=400
			firerate_level_cost=200
			gunpower_level_cost=200
			upgrade_mc=list(4,8,12)
			upgrade_fp=list(270,300,350,370)
			upgrade_rs=list(28,22,14,10)
			upgrade_fr=list(24,22,20,18)
			ammo_path=/obj/Pickup/Items/Ammo_Sniper
			verb
				Sniper_Mode()
					set category = "Commands"
					set src in usr
					set category = null
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver||M.sniper_mode)return
					if(M.weapon == src)
						var/turf/T = M.loc
						if(!T)return
						M.sniper_mode = 1
						M.eye_x=T.x
						M.eye_y=T.y
						M.eye_z=T.z
						M.client.eye=locate(M.eye_x, M.eye_y, M.eye_z)
		FiftyCaliber
			name = "M107 .50 Caliber"
			icon = 'Guns/Icons/Snipers.dmi'
			icon_state = "50Caliber"
			clip=1
			mclip=1
			maxammo=MAX50CCAMMO
			firerate=28
			fire_power=200
			reload_time=48
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_MOSIN_FIRE
			ammo_type=".50 CC Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/50Caliber.dmi'
			sniper=1
			sound_wav=70
			at=6
			cost=8600
			range = 32
			clip_level_cost=400
			firerate_level_cost=200
			gunpower_level_cost=200
			upgrade_mc=list(4,8,10)
			upgrade_fp=list(210,220,230,240,250,260)
			upgrade_rs=list(46,40,36,32,30,26)
			upgrade_fr=list(24,22,20,18)
			ammo_path=/obj/Pickup/Items/Ammo_Sniper2
			verb
				Sniper_Mode()
					set category = "Commands"
					set src in usr
					set category = null
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver||M.sniper_mode)return
					if(M.weapon == src)
						var/turf/T = M.loc
						if(!T)return
						M.sniper_mode = 1
						M.eye_x=T.x
						M.eye_y=T.y
						M.eye_z=T.z
						M.client.eye=locate(M.eye_x, M.eye_y, M.eye_z)

// ======== Teir 5 ===========

		MosinNagant
			name = "Mosin-Nagant"
			icon = 'Guns/Icons/Snipers.dmi'
			icon_state = "Mosin-Nagant"
			clip=1
			mclip=1
			maxammo=MAXMMRAMMO
			firerate=12
			fire_power=76
			reload_time=42
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_MOSIN_FIRE
			ammo_type="7.62x54mmR Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/Mosin-Nagant.dmi'
			sniper=1
			sound_wav=70
			at=6
			cost=2718
			clip_level_cost=400
			firerate_level_cost=300
			upgrade_mc=list(5)
			upgrade_fp=list(80,84,88,90,94,100)
			upgrade_rs=list(40,36,32,28,24,20)
			upgrade_fr=list(11,10,9,8)
			ammo_path=/obj/Pickup/Items/Ammo_Sniper
			verb
				Sniper_Mode()
					set category = "Commands"
					set src in usr
					set category = null
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver||M.sniper_mode)return
					if(M.weapon == src)
						var/turf/T = M.loc
						if(!T)return
						M.sniper_mode = 1
						M.eye_x=T.x
						M.eye_y=T.y
						M.eye_z=T.z
						M.client.eye=locate(M.eye_x, M.eye_y, M.eye_z)