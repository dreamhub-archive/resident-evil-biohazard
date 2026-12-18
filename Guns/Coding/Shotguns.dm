obj/Pickup
	Guns

// ======== Teir 1 ===========
		Hades
			name = "Hades"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "Hades"
			clip=2
			mclip=2
			maxammo=MAXSGAMMO
			firerate=11
			fire_power=50
			reload_time=20
			reload_sound=SOUND_SAWNOFF_RELOAD
			shell_reload_sound=SOUND_SHELL_IN
			fire_sound=SOUND_SAWNOFF_FIRE
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Guns/Fireing_States/BAR.dmi'
			sound_wav=60
			at=3
			cost=2560
			gunpower_level_cost=200
			reloadtime_level_cost=200
			firerate_level_cost=200
			can_upgrade_cc=0
			clip_level=1
			upgrade_mc=list(2)
			upgrade_fr=list(9,8.5,6)
			upgrade_fp=list(58,60,65,66,70)
			upgrade_rs=list(8,7,6,4,2)
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			stype = 4
			spread = 1
			verb
				Change_Ammo()
					set category = "Commands"
					set src in usr
					set category = null
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver)return
					var/list/ammol = list("Normal", "Incendiary Rounds")
					var/answer = input(M,"Change ammo type to?","Change Ammo")as null|anything in ammol
					if(answer)

						if(answer == "Normal")
							src.firerate=11
							src.ammo_path=/obj/Pickup/Items/Ammo_Shotgun
							src.ammo_type="12 Gauge Shells"
							src.fire_power=50
							src.reload_time=10
							src.projectile = null
							maxammo = MAXSGAMMO
							src.clip = 2
							src.mclip = 2
							src.identify_ammo(M)

						if(answer == "Incendiary Rounds")
							src.firerate=16
							src.ammo_type="Flame Rounds"
							src.ammo_path=/obj/Pickup/Items/Ammo_Flame
							src.projectile = null
							maxammo = MAXNADEAMMO
							src.clip = 2
							src.mclip = 2
							src.identify_ammo(M)

		Raid
			name = "Raid"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "Raid"
			clip=10
			mclip=10
			maxammo = MAXSGAMMO
			firerate=14
			fire_power=24
			reload_time=15
			reload_sound=SOUND_SHOTGUN_RELOAD
			shell_reload_sound=SOUND_SPAZ_12_RELOAD
			fire_sound=SOUND_SPAZ_12_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Guns/Fireing_States/Spaz12.dmi'
			sound_wav=70
			at=3
			cost=2640
			upgrade_mc=list(15,16,17,18,20)
			upgrade_fr=list(12,11,10,9,8)
			upgrade_fp=list(25,26,30,40)
			upgrade_rs=list(10)
			firerate_level_cost=2000
			gunpower_level_cost=2000
			stype = 4
			spread = 1

		Spaz_24
			name = "Spaz 24"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "Spaz_24"
			clip=24
			mclip=24
			maxammo = MAXSGAMMO
			firerate=1
			fire_power=60
			reload_time=5
			reload_sound=SOUND_PUMP_1
			shell_reload_sound=SOUND_SHELL_IN
			fire_sound=SOUND_M3
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Guns/Fireing_States/Protecta.dmi'
			sound_wav=60
			at=3
			cost=50000
			gunpower_level_cost=2000
			reloadtime_level_cost=200
			upgrade_mc=list(24)
			upgrade_fr=list(1)
			upgrade_fp=list(80)
			upgrade_rs=list(3,1)
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			stype = 4
			spread2 = 1

// ======== Teir 2 ===========
// ======== Teir 3 ===========

		USAS
			name = "USAS 12"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "USAS12"
			clip=10
			mclip=10
			maxammo = MAXSGAMMO
			firerate=8
			fire_power=33
			reload_time=18
			reload_sound=SOUND_PUMP_1
			shell_reload_sound=SOUND_SHELL_IN
			fire_sound=SOUND_M3
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Guns/Fireing_States/Protecta.dmi'
			sound_wav=60
			at=3
			cost=35000
			gunpower_level_cost=200
			reloadtime_level_cost=200
			upgrade_mc=list(30)
			upgrade_fr=list(3)
			upgrade_fp=list(67)
			upgrade_rs=list(10,7)
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			stype = 1
			spread = 1

		AA12
			name = "AA-12"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "AA12"
			clip=10
			mclip=10
			maxammo = MAXSGAMMO
			firerate=7
			fire_power=33
			reload_time=18
			reload_sound=SOUND_PUMP_1
			shell_reload_sound=SOUND_SHELL_IN
			fire_sound=SOUND_M3
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Guns/Fireing_States/Protecta.dmi'
			sound_wav=60
			at=3
			cost=50000
			gunpower_level_cost=200
			reloadtime_level_cost=200
			upgrade_mc=list(30)
			upgrade_fr=list(3)
			upgrade_fp=list(57)
			upgrade_rs=list(10,7)
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			stype = 4
			spread2 = 1

		Assault_ShotgunEx
			name = "Assault Shotgun Ex"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "Assault Shotgun Ex"
			clip=12
			mclip=12
			maxammo = MAXSGAMMO
			firerate=12
			fire_power=12
			reload_time=30
			reload_sound=SOUND_SHOTGUN_RELOAD
			shell_reload_sound=SOUND_SPAZ_12_RELOAD
			fire_sound=SOUND_SPAZ_12_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Guns/Fireing_States/PumpShotgun.dmi'
			sound_wav=70
			at=3
			cost=28000
			upgrade_mc=list(18,25,35,40)
			upgrade_fr=list(12,11,10,5)
			upgrade_fp=list(19,32,54,65)
			upgrade_rs=list(26,24,23,1)
			firerate_level_cost=200
			gunpower_level_cost=200
			stype = 4
			spread2 = 1
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single-Action"=4,"Double-Action"=5)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return

// ======== Teir 4 ===========

		DoomsDay
			name = "DoomsDay"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "DoomsDay"
			clip=21
			mclip=21
			maxammo = MAXSGAMMO
			firerate=15
			fire_power=45
			reload_time=15
			reload_sound=SOUND_SHOTGUN_RELOAD
			shell_reload_sound=SOUND_SPAZ_12_RELOAD
			fire_sound=SOUND_SPAZ_12_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Guns/Fireing_States/PumpShotgun.dmi'
			sound_wav=70
			at=3
			cost=15000
			upgrade_mc=list(22,25)
			upgrade_fr=list(13,10,7.5)
			upgrade_fp=list(48,52,60,75)
			upgrade_rs=list(13.5,10,8)
			firerate_level_cost=200
			gunpower_level_cost=200
			stype = 4
			spread = 1
			verb/Change_fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single-Action"=4,"Double-Action"=5)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return

		Assault_Shotgun
			name = "Assault Shotgun"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "Assault Shotgun"
			clip=8
			mclip=8
			maxammo = MAXSGAMMO
			firerate=14
			fire_power=12
			reload_time=30
			reload_sound=SOUND_SHOTGUN_RELOAD
			shell_reload_sound=SOUND_SPAZ_12_RELOAD
			fire_sound=SOUND_SPAZ_12_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Guns/Fireing_States/PumpShotgun.dmi'
			sound_wav=70
			at=3
			cost=8000
			upgrade_mc=list(9,10,11,20)
			upgrade_fr=list(12,11,10,5)
			upgrade_fp=list(13,18,29,45)
			upgrade_rs=list(26,24,23,1)
			firerate_level_cost=200
			gunpower_level_cost=200
			stype = 4
			spread2 = 1
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single-Action"=4,"Double-Action"=5)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return

		Rem870
			name = "Remington M870"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "Remington M870"
			clip=6
			mclip=6
			maxammo = MAXSGAMMO
			firerate=14
			fire_power=14
			reload_time=28
			reload_sound=SOUND_PUMP_1
			shell_reload_sound=SOUND_SHELL_IN
			fire_sound=SOUND_M3
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Guns/Fireing_States/PumpShotgun.dmi'
			sound_wav=60
			at=3
			cost=6000
			gunpower_level_cost=200
			reloadtime_level_cost=200
			upgrade_mc=list(8,10,15,20)
			upgrade_fr=list(13,12.5,11,8)
			upgrade_fp=list(15,16,17,30)
			upgrade_rs=list(24,22,20,18,10)
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			stype = 4
			spread = 1

// ======== Teir 5 ===========

		Spaz_12
			name = "Spas 12 Gauge"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "Spaz_12"
			clip=8
			mclip=8
			maxammo = MAXSGAMMO
			firerate=14
			fire_power=12
			reload_time=30
			reload_sound=SOUND_SHOTGUN_RELOAD
			shell_reload_sound=SOUND_SPAZ_12_RELOAD
			fire_sound=SOUND_SPAZ_12_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Guns/Fireing_States/Spaz12.dmi'
			sound_wav=70
			at=3
			cost=2640
			upgrade_mc=list(9,10,11,12,14)
			upgrade_fr=list(12,11,10,9,8)
			upgrade_fp=list(13,14,15,16)
			upgrade_rs=list(26,24,23,22,18)
			firerate_level_cost=200
			gunpower_level_cost=200
			stype = 4
			spread = 1
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single-Action"=4,"Double-Action"=5)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return
				src.stype=answer

		Pump_Shotgun
			name = "Pump Shotgun"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "PumpShotgun"
			clip=6
			mclip=6
			maxammo = MAXSGAMMO
			firerate=14
			fire_power=14
			reload_time=28
			reload_sound=SOUND_PUMP_1
			shell_reload_sound=SOUND_SHELL_IN
			fire_sound=SOUND_M3
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Guns/Fireing_States/PumpShotgun.dmi'
			sound_wav=60
			at=3
			cost=2663
			gunpower_level_cost=200
			reloadtime_level_cost=200
			upgrade_mc=list(8,10,12)
			upgrade_fr=list(13,12.5,11,10)
			upgrade_fp=list(15,16,17,18)
			upgrade_rs=list(24,22,20,18,16)
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			stype = 4
			spread = 1

		Sawnoff
			name = "Sawnoff"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "Sawnoff"
			clip=2
			mclip=2
			maxammo=MAXSGAMMO
			firerate=11
			fire_power=12
			reload_time=20
			reload_sound=SOUND_SAWNOFF_RELOAD
			shell_reload_sound=SOUND_SHELL_IN
			fire_sound=SOUND_SAWNOFF_FIRE
			ammo_type="12 Gauge Shells"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/Sawnoff.dmi'
			sound_wav=60
			at=3
			cost=2560
			gunpower_level_cost=200
			reloadtime_level_cost=200
			firerate_level_cost=200
			can_upgrade_cc=0
			clip_level=1
			upgrade_mc=list(2)
			upgrade_fr=list(10,9.5,8)
			upgrade_fp=list(13,14,15,16,17)
			upgrade_rs=list(18,17,16,14,12)
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			duableg=1
			stype = 4
			spread = 1

		Olympia
			name = "Olympia"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "Ithaca"
			clip=2
			mclip=2
			maxammo=MAXSGAMMO
			firerate=11
			fire_power=25
			reload_time=20
			reload_sound=SOUND_SAWNOFF_RELOAD
			shell_reload_sound=SOUND_SHELL_IN
			fire_sound=SOUND_SAWNOFF_FIRE
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Guns/Fireing_States/BAR.dmi'
			sound_wav=60
			at=3
			cost=2560
			gunpower_level_cost=200
			reloadtime_level_cost=200
			firerate_level_cost=200
			can_upgrade_cc=0
			clip_level=1
			upgrade_mc=list(2)
			upgrade_fr=list(10,9.5,8)
			upgrade_fp=list(28,30,35,36,40)
			upgrade_rs=list(18,17,16,14,12)
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			stype = 4
			spread = 1

		Stakeout
			name = "Stakeout"
			icon = 'Guns/Icons/Shotguns.dmi'
			icon_state = "Stakeout"
			clip=4
			mclip=4
			maxammo = MAXSGAMMO
			firerate=14
			fire_power=12
			reload_time=30
			reload_sound=SOUND_SHOTGUN_RELOAD
			shell_reload_sound=SOUND_SPAZ_12_RELOAD
			fire_sound=SOUND_SPAZ_12_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Shotgun
			ammo_type="12 Gauge Shells"
			flicker="ShootingShotgun"
			overlay_add='Guns/Fireing_States/Spaz12.dmi'
			sound_wav=70
			at=3
			cost=2640
			upgrade_mc=list(5,6,7,8,10)
			upgrade_fr=list(12,11,10,9,8)
			upgrade_fp=list(13,14,15,16)
			upgrade_rs=list(26,24,23,22,18)
			firerate_level_cost=200
			gunpower_level_cost=200
			stype = 4
			spread = 1