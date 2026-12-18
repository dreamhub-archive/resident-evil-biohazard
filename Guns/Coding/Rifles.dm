obj/Pickup
	Guns

// ======== Teir 1 ===========
// ======== Teir 2 ===========

		Patriot
			name = "Patriot"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "Patriot"
			clip=999999999
			mclip=999999999
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=27
			reload_time=28
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_M4
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M16.dmi'
			sound_wav=50
			at=5
			cost=2305
			clip_level_cost=250
			upgrade_mc=list(999999999)
			upgrade_fp=list(27.5,28,28.5,29,30,31)
			upgrade_rs=list(26,25,23,21,17)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single Shot"=1,"3-Burst Shot"=2,"Full-Auto"=3)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return
				src.stype=answer

		AK_74fu2
			name = "AK-74fu2"
			icon = 'Guns/Icons/custom guns.dmi'
			icon_state = "AK-74fu2"
			clip=40
			mclip=40
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=290
			reload_time=24
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_M16_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineL"
			overlay_add='Guns/Fireing_States/AK-74u.dmi'
			sound_wav=50
			at=5
			cost=231000
			clip_level_cost=280
			upgrade_mc=list(50,52,56)
			upgrade_fp=list(310.5,380,390.5,420,450,500)
			upgrade_rs=list(22,20,18,16,14)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		RD
			name = "Red Death"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "Red Death"
			clip=100
			mclip=100
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=150
			reload_time=1
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/shin.dmi'
			sound_wav=55
			at=5
			cost=220000
			clip_level_cost=1900
			upgrade_mc=list(250)
			upgrade_fp=list(200)
			upgrade_rs=list(1)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			can_upgrade_rs = 0
			firerate_level=1
			reloadtime_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		G16GL35
			name = "G16-GL35"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "G16-GL35"
			clip=45
			mclip=45
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=50
			reload_time=20
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_M4
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M16.dmi'
			sound_wav=50
			at=5
			cost=120000
			clip_level_cost=250
			upgrade_mc=list(54,56)
			upgrade_fp=list(57.5,58,58.5,59,60,86)
			upgrade_rs=list(16,15,13,12,8)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single Shot"=1,"3-Burst Shot"=2,"Full-Auto"=3)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return
				src.stype=answer

		Predator
			name = "Predator"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "Predator"
			clip=40
			mclip=40
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=36
			reload_time=10
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_M4
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M16.dmi'
			sound_wav=50
			at=5
			cost=520000
			clip_level_cost=2500
			upgrade_mc=list(44,46)
			upgrade_fp=list(37.5,38,38.5,39,50,76)
			upgrade_rs=list(6,5,3,2,1)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single Shot"=1,"3-Burst Shot"=2,"Full-Auto"=3)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return
				src.stype=answer

		Mnesia
			name = "Mnesia"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "Mnesia"
			clip=16
			mclip=16
			maxammo = MAXNATOAMMO
			firerate=5
			fire_power=300
			reload_time=1
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M14.dmi'
			sound_wav=55
			at=5
			stype=1
			cost=800000
			clip_level_cost=1900
			upgrade_mc=list(80)
			upgrade_fp=list(550)
			upgrade_rs=list(1)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			can_upgrade_rs = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		Skullcrusher
			name = "Skullcrusher"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "Skullcrusher"
			clip=40
			mclip=40
			maxammo = MAXNATOAMMO
			fire_power=50
			reload_time=26
			firerate=1
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M4203.dmi'
			sound_wav=55
			at=5
			cost=200000
			clip_level_cost=260
			upgrade_mc=list(52,54,96)
			upgrade_fp=list(55,60,65,900)
			upgrade_rs=list(24,23,21,20,16)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb
				Change_Ammo()
					set category = "Commands"
					set src in usr
					set category = null
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver)return
					var/list/ammol = list("Assault Rifle", "Shotgun")
					var/answer = input(M,"Change ammo type to?","Change Ammo")as null|anything in ammol
					if(answer)

						if(answer == "Assault Rifle")
							src.ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
							src.ammo_type="5.56mm NatO Rounds"
							src.firerate=1
							src.projectile = null
							maxammo = MAXNATOAMMO
							src.clip = 40
							src.mclip = 40
							src.identify_ammo(M)

						if(answer == "Shotgun")
							src.firerate=10
							src.ammo_path=/obj/Pickup/Items/Ammo_Shotgun
							src.ammo_type="12 Gauge Shells"
							src.fire_power=12
							src.reload_time=20
							src.projectile = null
							maxammo = MAXSGAMMO
							src.clip = 7
							src.mclip = 7
							src.identify_ammo(M)

		AUG50M3
			name ="AUG-50M3"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "AUG-50M3"
			clip=30
			mclip=30
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=40
			reload_time=20
			reload_sound=SOUND_M3_PUMP
			fire_sound=SOUND_AUG_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/AUG.dmi'
			sound_wav=55
			at=5
			cost=231400
			clip_level_cost=300
			upgrade_mc=list(36,42)
			upgrade_fp=list(46.5,47,47.5,49,50)
			upgrade_rs=list(19,18,17,16,10)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb
				Change_Ammo()
					set category = "Commands"
					set src in usr
					set category = null
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver)return
					var/list/ammol = list("Assault Rifle", "Shotgun")
					var/answer = input(M,"Change ammo type to?","Change Ammo")as null|anything in ammol
					if(answer)

						if(answer == "Assault Rifle")
							src.ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
							src.ammo_type="5.56mm NatO Rounds"
							src.firerate=1
							src.projectile = null
							maxammo = MAXNATOAMMO
							src.clip = 30
							src.mclip = 30
							src.identify_ammo(M)

						if(answer == "Shotgun")
							src.firerate=10
							src.ammo_path=/obj/Pickup/Items/Ammo_Shotgun
							src.ammo_type="12 Gauge Shells"
							src.fire_power=12
							src.reload_time=10
							src.projectile = null
							maxammo = MAXSGAMMO
							src.clip = 7
							src.mclip = 7
							src.identify_ammo(M)

		EPC_WN
			name = "EPC WN"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "EPC WN"
			clip=30
			mclip=30
			maxammo = MAXNATOAMMO
			firerate=5
			fire_power=180
			reload_time=1
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M14.dmi'
			sound_wav=55
			at=5
			stype=2
			cost=800000
			clip_level_cost=1900
			upgrade_mc=list(60)
			upgrade_fp=list(200)
			upgrade_rs=list(1)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			can_upgrade_rs = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun


// ======== Teir 3 ===========

		SD
			name = "Silent Destruction"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "SD"
			clip=50
			mclip=50
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=150
			reload_time=1
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/shin.dmi'
			sound_wav=55
			at=5
			cost=110000
			clip_level_cost=1900
			upgrade_mc=list(200)
			upgrade_fp=list(200)
			upgrade_rs=list(1)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			can_upgrade_rs = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		G3
			name = "G3 Semi Auto"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "G3"
			clip=70
			mclip=70
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=100
			reload_time=1
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/G3SG1.dmi'
			sound_wav=55
			at=5
			stype=1
			cost=85000
			clip_level_cost=1900
			upgrade_mc=list(100)
			upgrade_fp=list(150)
			upgrade_rs=list(1)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			can_upgrade_rs = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		F2000
			name = "F2000"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "F2000"
			clip=45
			mclip=45
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=130
			reload_time=1
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/shin.dmi'
			sound_wav=55
			at=5
			cost=95000
			clip_level_cost=1900
			upgrade_mc=list(50)
			upgrade_fp=list(250)
			upgrade_rs=list(1)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			can_upgrade_rs = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		M1A1
			name = "M1A1 Carbine"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "M1A1"
			clip=15
			mclip=15
			maxammo = MAXNATOAMMO
			firerate=5
			fire_power=300
			reload_time=1
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M14.dmi'
			sound_wav=55
			at=5
			stype=1
			cost=80000
			clip_level_cost=1900
			upgrade_mc=list(50)
			upgrade_fp=list(350)
			upgrade_rs=list(1)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			can_upgrade_rs = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		Browning_Auto
			name = "Browning Automatic Rifle"
			icon = 'Guns/Icons/custom guns.dmi'
			icon_state = "Browning"
			clip=20
			mclip=20
			maxammo = MAXNATOAMMO
			firerate=2
			fire_power=45
			reload_time=1
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineL"
			overlay_add='Guns/Fireing_States/BAR.dmi'
			sound_wav=55
			at=5
			stype=1
			cost=100000
			clip_level_cost=1900
			upgrade_mc=list(50)
			upgrade_fp=list(350,500,800,1000,2000,6000)
			upgrade_rs=list(1)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			can_upgrade_rs = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		Browning
			name = "Browning LMG"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "browning"
			clip=200
			mclip=200
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=20
			reload_time=1
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/RPK.dmi'
			sound_wav=55
			at=5
			cost=160000
			clip_level_cost=19000
			upgrade_mc=list(500)
			upgrade_fp=list(50)
			upgrade_rs=list(1)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			can_upgrade_rs = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

// ======== Teir 4 ===========

		Morrita
			name = "Morrita"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "Morrita"
			clip=50
			mclip=50
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=21
			reload_time=36
			reload_sound=SOUND_BOLT_REL
			fire_sound=SOUND_M249_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M249.dmi'
			sound_wav=50
			at=5
			cost=25000
			clip_level_cost=500
			gunpower_level_cost=200
			upgrade_mc=list(100)
			upgrade_fp=list(22,23,24.5,25,55)
			upgrade_rs=list(34,24,18,14)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun


		LNitro_Assault_Rifle
			name = "L Nitro Assault Rifle"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "L Nitro Assault Rifle"
			clip=32
			mclip=32
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=42
			reload_time=24
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/LNitro.dmi'
			sound_wav=55
			at=5
			cost=12000
			clip_level_cost=260
			upgrade_mc=list(38,45,60)
			upgrade_fp=list(72.5,85,100.5,108,120)
			upgrade_rs=list(20,18,15,13.5,8)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		Reaper
			name = "Reaper"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "Reaper"
			clip=50
			mclip=50
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=21
			reload_time=36
			reload_sound=SOUND_BOLT_REL
			fire_sound=SOUND_M249_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/AssualtRifle.dmi'
			sound_wav=50
			at=5
			cost=9000
			clip_level_cost=500
			gunpower_level_cost=200
			upgrade_mc=list(80,100,150)
			upgrade_fp=list(22,23,24.5,25,55)
			upgrade_rs=list(34,24,18,14,4)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		RPD
			name = "RPD"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "RPD"
			clip=50
			mclip=50
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=23
			reload_time=34
			reload_sound=SOUND_RELOADING_3
			fire_sound=SOUND_AK47
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/RPK.dmi'
			sound_wav=50
			at=5
			cost=4520
			clip_level_cost=800
			gunpower_level_cost=200
			upgrade_mc=list(200)
			upgrade_fp=list(24.5,25,26,27,59)
			upgrade_rs=list(32,30,26,23,20)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun


		HMG
			name = "50.cal HMG"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "50.cal HMG"
			clip=50
			mclip=50
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=21
			reload_time=36
			reload_sound=SOUND_BOLT_REL
			fire_sound=SOUND_M249_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M249.dmi'
			sound_wav=50
			at=5
			cost=9500
			clip_level_cost=500
			gunpower_level_cost=200
			upgrade_mc=list(80,100,150)
			upgrade_fp=list(22,23,24.5,25,75)
			upgrade_rs=list(34,24,18,14,4)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		Famas
			name = "Famas"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "Famas"
			clip=32
			mclip=32
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=27
			reload_time=28
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_M4
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M16.dmi'
			sound_wav=50
			at=5
			cost=12000
			clip_level_cost=250
			upgrade_mc=list(34,36)
			upgrade_fp=list(27.5,28,28.5,29,30,76)
			upgrade_rs=list(26,25,23,16,8)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single Shot"=1,"3-Burst Shot"=2,"Full-Auto"=3)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return
				src.stype=answer


		M60
			name = "M60"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "M60"
			clip=50
			mclip=50
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=30
			reload_time=30
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/m60.dmi'
			sound_wav=55
			at=5
			cost=16000
			clip_level_cost=260
			upgrade_mc=list(55,60,65)
			upgrade_fp=list(32.5,34,36,38,40,41,50)
			upgrade_rs=list(28,26,24,20,15)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb
				PropUp()
					set category = "Commands"
					set src in usr
					set category = null
					if(GameOn == 0)return
					if(GameOn == 1)return
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver)return
					if(src.propped==1)return
					src.propped=1
					M.frozen=1
					src.fire_power+=50
					src.reload_time=8
				Unprop()
					set category = "Commands"
					set src in usr
					set category = null
					if(GameOn == 0)return
					if(GameOn == 1)return
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver)return
					if(src.propped==0)return
					src.propped=0
					M.frozen=0
					src.fire_power-=50
					src.reload_time=15

		M4203
			name = "M4 Grenade Launcher"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "M4203"
			clip=30
			mclip=30
			maxammo = MAXNATOAMMO
			fire_power=45
			reload_time=26
			firerate=1
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M4203.dmi'
			sound_wav=55
			at=5
			cost=20000
			clip_level_cost=260
			upgrade_mc=list(32,34,36)
			upgrade_fp=list(50,55,60,65)
			upgrade_rs=list(24,23,21,20,16)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb
				Change_Ammo()
					set category = "Commands"
					set src in usr
					set category = null
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver)return
					var/list/ammol = list("Assault Rifle", "Explosive")
					var/answer = input(M,"Change ammo type to?","Change Ammo")as null|anything in ammol
					if(answer)

						if(answer == "Assault Rifle")
							src.ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
							src.ammo_type="5.56mm NatO Rounds"
							src.firerate=1
							src.projectile = null
							maxammo = MAXNATOAMMO
							src.clip = 36
							src.mclip = 36
							src.identify_ammo(M)

						if(answer == "Explosive")
							src.firerate=16
							src.ammo_type="Explosive Rounds"
							src.ammo_path=/obj/Pickup/Items/Ammo_Explosive
							src.projectile = /obj/projectiles/explosive
							maxammo = MAXNADEAMMO
							src.clip = 1
							src.mclip = 1
							src.identify_ammo(M)

// ======== Teir 5 ===========

		AK_47
			name = "AK-47"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "AKA"
			clip=28
			mclip=28
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=27
			reload_time=24
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_M16_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineL"
			overlay_add='Guns/Fireing_States/AK-47.dmi'
			sound_wav=50
			at=5
			cost=2310
			clip_level_cost=280
			upgrade_mc=list(30,32,36)
			upgrade_fp=list(26.5,27,27.5,28,29,30)
			upgrade_rs=list(22,20,18,16,14)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		AK_74u
			name = "AK-74u"
			icon = 'Guns/Icons/custom guns.dmi'
			icon_state = "AK-74u"
			clip=28
			mclip=28
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=29
			reload_time=24
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_M16_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineL"
			overlay_add='Guns/Fireing_States/AK-74u.dmi'
			sound_wav=50
			at=5
			cost=2310
			clip_level_cost=280
			upgrade_mc=list(30,32,36)
			upgrade_fp=list(31.5,38,39.5,42,45,50)
			upgrade_rs=list(22,20,18,16,14)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun


		Assualt_Rifle
			name = "Assault Rifle"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "Assault Rifle"
			clip=32
			mclip=32
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=26
			reload_time=28
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_ASSULT_RIFLE_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/AssualtRifle.dmi'
			sound_wav=75
			at=5
			cost=2320
			clip_level_cost=280
			upgrade_mc=list(34,36,38)
			upgrade_fp=list(25.5,26,26.5,27,28,29,30,31)
			upgrade_rs=list(26,25,23,21,18)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single Shot"=1,"3-Burst Shot"=2,"Full-Auto"=3)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return
				src.stype=answer

		Commando
			name = "Commando"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "Commando"
			clip=30
			mclip=30
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=26
			reload_time=28
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_ASSULT_RIFLE_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/AssualtRifle.dmi'
			sound_wav=75
			at=5
			cost=2320
			clip_level_cost=280
			upgrade_mc=list(34,36,38)
			upgrade_fp=list(25.5,26,26.5,27,28,29,30,31)
			upgrade_rs=list(26,25,23,21,18)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single Shot"=1,"3-Burst Shot"=2,"Full-Auto"=3)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return
				src.stype=answer

		M4_Carbine
			name = "M4 Carbine"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "M4A1 Carbine"
			clip=30
			mclip=30
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=26
			reload_time=26
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M4A1Carbine.dmi'
			sound_wav=55
			at=5
			cost=2315
			clip_level_cost=260
			upgrade_mc=list(32,34,36)
			upgrade_fp=list(26.5,27,27.5,28,29,31)
			upgrade_rs=list(24,23,21,20,16)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single Shot"=1,"3-Burst Shot"=2,"Full-Auto"=3)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return
				src.stype=answer

		M16
			name = "M16"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "M16"
			clip=32
			mclip=32
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=27
			reload_time=28
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_M4
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M16.dmi'
			sound_wav=50
			at=5
			cost=2305
			clip_level_cost=250
			upgrade_mc=list(34,36)
			upgrade_fp=list(27.5,28,28.5,29,30,31)
			upgrade_rs=list(26,25,23,21,17)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single Shot"=1,"3-Burst Shot"=2,"Full-Auto"=3)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return
				src.stype=answer
		Beowulf
			name = "Beowulf"
			icon = 'Guns/Icons/custom guns.dmi'
			icon_state = "Beowulf"
			clip=32
			mclip=32
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=50
			reload_time=28
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_M4
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/Beowulf.dmi'
			sound_wav=50
			at=5
			cost=2305
			clip_level_cost=250
			upgrade_mc=list(34,36)
			upgrade_fp=list(57.5,58,58.5,59,60,71,100,400,700,1000)
			upgrade_rs=list(26,25,23,21,17)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single Shot"=1,"3-Burst Shot"=2,"Full-Auto"=3)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer||!(src in M))return
				src.stype=answer


		AUG
			name ="AUG"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "AUG"
			clip=32
			mclip=32
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=26
			reload_time=24
			reload_sound=SOUND_M3_PUMP
			fire_sound=SOUND_AUG_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/AUG.dmi'
			sound_wav=55
			at=5
			cost=2314
			clip_level_cost=300
			upgrade_mc=list(36,42)
			upgrade_fp=list(26.5,27,27.5,29,30)
			upgrade_rs=list(22,20,18,17,14)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		G36C
			name ="G36C"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "G36C"
			clip=40
			mclip=40
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=34
			reload_time=18
			reload_sound=SOUND_M3_PUMP
			fire_sound=SOUND_AUG_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/G36C.dmi'
			sound_wav=55
			at=5
			cost=3800
			clip_level_cost=300
			upgrade_mc=list(36,42)
			upgrade_fp=list(38,42,54,75)
			upgrade_rs=list(14,5)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		Sig
			name ="SIG 556"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "SIG 556"
			clip=40
			mclip=40
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=34
			reload_time=18
			reload_sound=SOUND_M3_PUMP
			fire_sound=SOUND_AUG_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/G3SG1.dmi'
			sound_wav=55
			at=5
			cost=3500
			clip_level_cost=300
			upgrade_mc=list(55,70)
			upgrade_fp=list(38,42,54,75)
			upgrade_rs=list(14,5)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		G3SG1
			name = "G3SG1"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "G3SG1"
			clip=20
			mclip=20
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=28
			reload_time=28
			reload_sound=SOUND_BOLT_REL
			fire_sound=SOUND_G3SG1_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/G3SG1.dmi'
			sound_wav=70
			at=5
			cost=2318
			clip_level_cost=300
			upgrade_mc=list(26)
			upgrade_fp=list(28.5,29,30,31,32,34)
			upgrade_rs=list(26,24,22,20,17)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		Ultimax_100_MK4_LMG
			name = "Ultimax 100 MK4 LMG/SAW"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "Ultimax_100"
			clip=30
			mclip=30
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=23
			reload_time=34
			reload_sound=SOUND_RELOADING_3
			fire_sound=SOUND_AK47
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/Ultimax100.dmi'
			sound_wav=50
			at=5
			cost=2620
			clip_level_cost=800
			gunpower_level_cost=200
			upgrade_mc=list(100)
			upgrade_fp=list(24.5,25,26,27,28)
			upgrade_rs=list(32,30,26,23,20)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		RPK
			name = "RPK"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "RPK"
			clip=30
			mclip=30
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=23
			reload_time=34
			reload_sound=SOUND_RELOADING_3
			fire_sound=SOUND_AK47
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/RPK.dmi'
			sound_wav=50
			at=5
			cost=4520
			clip_level_cost=800
			gunpower_level_cost=200
			upgrade_mc=list(100)
			upgrade_fp=list(24.5,25,26,27,38)
			upgrade_rs=list(32,30,26,23,20)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		M249
			name = "M-249"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "M249"
			clip=50
			mclip=50
			maxammo = MAXNATOAMMO
			firerate=1
			fire_power=21
			reload_time=36
			reload_sound=SOUND_BOLT_REL
			fire_sound=SOUND_M249_1
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M249.dmi'
			sound_wav=50
			at=5
			cost=2680
			clip_level_cost=500
			gunpower_level_cost=200
			upgrade_mc=list(100,140,200)
			upgrade_fp=list(22,23,24.5,25,26)
			upgrade_rs=list(34,32,28,26,22)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun
			verb
				PropUp()
					set category = "Commands"
					set src in usr
					set category = null
					if(GameOn == 0)return
					if(GameOn == 1)return
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver)return
					if(src.propped==1)return
					src.propped=1
					M.frozen=1
					src.fire_power+=30
					src.reload_time=15
				Unprop()
					set category = "Commands"
					set src in usr
					set category = null
					if(GameOn == 0)return
					if(GameOn == 1)return
					var/mob/player/client/M=usr
					if(!(src in M))return
					if(!M.gamein||M.reloading||GameOver)return
					if(src.propped==0)return
					src.propped=0
					M.frozen=0
					src.fire_power-=30
					src.reload_time=22

		M14
			name = "M14"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "M14"
			clip=8
			mclip=8
			maxammo = MAXNATOAMMO
			firerate=5
			fire_power=200
			reload_time=1
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M14.dmi'
			sound_wav=55
			at=5
			stype=1
			cost=80000
			clip_level_cost=1900
			upgrade_mc=list(50)
			upgrade_fp=list(250)
			upgrade_rs=list(1)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			can_upgrade_rs = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

		FN_FAL
			name = "FN FAL"
			icon = 'Guns/Icons/Rifles.dmi'
			icon_state = "FN FAL"
			clip=20
			mclip=20
			maxammo = MAXNATOAMMO
			firerate=5
			fire_power=100
			reload_time=1
			reload_sound=SOUND_UMP45_BOLTPULL
			fire_sound=SOUND_M4A1_FIRE
			ammo_type="5.56mm NatO Rounds"
			flicker="ShootingMachineH"
			overlay_add='Guns/Fireing_States/M14.dmi'
			sound_wav=55
			at=5
			stype=1
			cost=80000
			clip_level_cost=1900
			upgrade_mc=list(30)
			upgrade_fp=list(150)
			upgrade_rs=list(1)
			upgrade_fr=list(1)
			can_upgrade_fr = 0
			can_upgrade_rs = 0
			firerate_level=1
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Machinegun

