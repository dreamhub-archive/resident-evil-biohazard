obj/Pickup
	Guns


// ======== Teir 1 ===========

		Tac_Pistol
			name = "C-3000 b1at-ch35 "
			icon_state = "Tac Pistol"
			icon = 'Guns/Icons/Handguns.dmi'
			clip=25
			mclip=25
			maxammo = MAXLHAMMO
			firerate=8
			fire_power=40
			reload_time=18
			reload_sound=SOUND_M92F_CUSTOM_HANDGUN_RELOAD
			fire_sound=SOUND_GLOCK18_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Light_Handgun
			ammo_type="9mm Parabellum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/Tac Pistol.dmi'
			sound_wav=65
			at=1
			cost=9200
			clip_level_cost=300
			upgrade_mc=list(27,29,31,33)
			upgrade_fr=list(7.5,7,6.5,6,5)
			upgrade_fp=list(45,55,59,62,75,80,95)
			upgrade_rs=list(17,16,15.5,12,8)
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				var/list/firel=list("Single Shot"=3,"3-Burst Shot"=2)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer)return
				if(!(src in M))return
				src.stype=answer

		Barry_Magnum
			name = "Barry's Magnum"
			icon = 'Guns/Icons/Handguns.dmi'
			icon_state = "raging bull"
			clip=6
			mclip=6
			maxammo = MAXHHAMMO
			clip_level=1
			gunpower_level_cost=200
			firerate=14
			fire_power=1755
			reload_time=34
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_DESERT_EAGLE
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Handgun
			ammo_type=".357 Magnum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/357.dmi'
			sound_wav=50
			at=2
			spread=1
			stype=3
			cost=750000
			upgrade_mc=list(6)
			upgrade_fr=list(13,12,11,10,8)
			upgrade_fp=list(1855)
			upgrade_rs=list(32,26,24,18,8)
			can_upgrade_cc = 0

		Magnum_2
			name = ".357 Plus 1 K1L-u"
			icon = 'Guns/Icons/Handguns.dmi'
			icon_state = "358"
			clip=6
			mclip=6
			maxammo = MAXHHAMMO
			clip_level=1
			gunpower_level_cost=200
			firerate=14
			fire_power=300
			reload_time=34
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_DESERT_EAGLE
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Handgun
			ammo_type=".357 Magnum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/357.dmi'
			sound_wav=50
			at=2
			spread=1
			stype=3
			cost=75000
			upgrade_mc=list(12)
			upgrade_fr=list(13,12,11,10,8)
			upgrade_fp=list(385,390,410,440,500)
			upgrade_rs=list(32,26,24,18,8)
			can_upgrade_cc = 0

		Samurai_Edge
			name = "Samurai Edge"
			icon = 'Guns/Icons/Handguns.dmi'
			icon_state = "Samurai Edge"
			clip=15
			mclip=15
			maxammo = MAXLHAMMO
			firerate=4.50
			fire_power=300
			reload_time=13
			reload_sound=SOUND_M92F_CUSTOM_HANDGUN_RELOAD
			fire_sound=SOUND_M92F_CUSTOM_HANDGUN_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Light_Handgun
			ammo_type="9mm Parabellum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/CustomH.dmi'
			sound_wav=60
			stype = 2
			at=1
			cost=230200
			upgrade_mc=list(10,12,14,16)
			upgrade_fr=list(7,6.5,6,5.5,4.6)
			upgrade_fp=list(310,320,330,340,350,560)
			upgrade_rs=list(11,9.5,8.5,7)

		VP07_Burst
			name = "Matilda"
			icon = 'Guns/Icons/Handguns.dmi'
			icon_state = "Matilda"
			clip=15
			mclip=15
			maxammo = MAXLHAMMO
			firerate=5.50
			fire_power=28
			reload_time=14
			reload_sound=SOUND_M92F_CUSTOM_HANDGUN_RELOAD
			fire_sound=SOUND_M92F_CUSTOM_HANDGUN_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Light_Handgun
			ammo_type="9mm Parabellum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/VP07.dmi'
			sound_wav=60
			at=1
			stype = 2
			cost=18580
			upgrade_mc=list(18,21,27,30,100)
			upgrade_fr=list(8,7.5,7,6.5,6)
			upgrade_fp=list(29,30,31,32,33,34)
			upgrade_rs=list(13,12,11.5,10,8)

		Handcannon
			name = "Handcannon"
			icon = 'Guns/Icons/Handguns.dmi'
			icon_state = "Handcannon"
			clip=3
			mclip=3
			maxammo = MAXHHAMMO
			clip_level=1
			gunpower_level_cost=20000
			firerate=14
			fire_power=30
			reload_time=34
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_DESERT_EAGLE
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Handgun
			ammo_type=".357 Magnum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/357.dmi'
			sound_wav=50
			at=2
			spread=1
			stype=3
			cost=750000
			upgrade_mc=list(5,6,8,10,99999)
			upgrade_fr=list(13,12,11,10,7)
			upgrade_fp=list(60,5000)
			upgrade_rs=list(32,26,24,18,8)
			can_upgrade_cc = 0

		EZ_Gun
			name = "EZ Gun"
			icon = 'Guns/Icons/Handguns.dmi'
			icon_state = "EZ Gun"
			clip=9999999999
			mclip=999999999
			maxammo = MAXHHAMMO
			clip_level=1
			gunpower_level_cost=20000
			firerate=2
			fire_power=30000
			reload_time=34
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_DESERT_EAGLE
			ammo_path=/obj/Pickup/Items/Ammo_Light_Handgun
			ammo_type="9mm Parabellum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/357.dmi'
			sound_wav=50
			at=2
			spread=1
			stype=3
			cost=75000000000
			upgrade_mc=list(999999999)
			upgrade_fr=list(1)
			upgrade_fp=list(30000)
			upgrade_rs=list(32)
			can_upgrade_cc = 0
// ======== Teir 2 ===========
// ======== Teir 3 ===========
// ======== Teir 4 ===========

		Glock_18
			name = "Glock 17"
			icon_state = "Glock 17"
			icon = 'Guns/Icons/Handguns.dmi'
			clip=15
			mclip=15
			maxammo = MAXLHAMMO
			firerate=8
			fire_power=40
			reload_time=18
			reload_sound=SOUND_M92F_CUSTOM_HANDGUN_RELOAD
			fire_sound=SOUND_GLOCK18_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Light_Handgun
			ammo_type="9mm Parabellum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/Glock18.dmi'
			sound_wav=65
			duableg=1
			at=1
			cost=5200
			clip_level_cost=300
			upgrade_mc=list(17,19,31,33)
			upgrade_fr=list(7.5,7,6.5,6,5)
			upgrade_fp=list(45,55,59,62,75,80,95)
			upgrade_rs=list(17,16,15.5,12,8)
			verb/Change_Fire()
				set src in usr
				set category = null
				var/mob/player/client/M=usr
				if(src.mclip<=30){M<<"You need a extended clip of '30'.";return}
				var/list/firel=list("Single Shot"=3,"3-Burst Shot"=2)
				var/answer=firel[input(M,"Change fire to?","Switch")as null|anything in firel]
				if(!answer)return
				if(!(src in M))return
				src.stype=answer

		Magnum
			name = "Desert Eagle .50AE"
			icon = 'Guns/Icons/Handguns.dmi'
			icon_state = "Mag"
			clip=7
			mclip=7
			maxammo = MAXHHAMMO
			clip_level=1
			gunpower_level_cost=200
			firerate=14
			fire_power=175
			reload_time=34
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_DESERT_EAGLE
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Handgun
			ammo_type=".357 Magnum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/DEagle.dmi'
			sound_wav=50
			at=2
			stype=3
			cost=7500
			upgrade_mc=list(7)
			upgrade_fr=list(13,12,11,10,8)
			upgrade_fp=list(185,190,200,210,220)
			upgrade_rs=list(32,26,24,18,8)
			can_upgrade_cc = 0

		Magnum_357
			name = ".357 Revolver"
			icon = 'Guns/Icons/Handguns.dmi'
			icon_state = "357"
			clip=6
			mclip=6
			maxammo = MAXHHAMMO
			clip_level=1
			gunpower_level_cost=200
			firerate=14
			fire_power=175
			reload_time=34
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_DESERT_EAGLE
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Handgun
			ammo_type=".357 Magnum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/357.dmi'
			sound_wav=50
			at=2
			spread=1
			stype=3
			cost=7500
			upgrade_mc=list(6)
			upgrade_fr=list(13,12,11,10,8)
			upgrade_fp=list(185,190,210,240,300)
			upgrade_rs=list(32,26,24,18,8)
			can_upgrade_cc = 0

		Broken_Butterfly
			name = "Broken Butterfly"
			icon = 'Guns/Icons/Handguns.dmi'
			icon_state = "Broken Butterfly"
			clip=6
			mclip=6
			maxammo = MAXHHAMMO
			clip_level=1
			gunpower_level_cost=2000
			firerate=14
			fire_power=182
			reload_time=34
			reload_sound=SOUND_RELOADING_2
			fire_sound=SOUND_DESERT_EAGLE
			ammo_path=/obj/Pickup/Items/Ammo_Heavy_Handgun
			ammo_type=".357 Magnum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/357.dmi'
			sound_wav=50
			at=2
			spread=1
			stype=3
			cost=7500
			upgrade_mc=list(6,8,10,12)
			upgrade_fr=list(13,12,11,10,8)
			upgrade_fp=list(185,190,210,240,280)
			upgrade_rs=list(32,26,24,18,8)
			can_upgrade_cc = 0

// ======== Teir 5 ===========

		M92F_Custom_Handgun
			name = "M92F Custom Handgun"
			icon = 'Guns/Icons/Handguns.dmi'
			icon_state = "M92F Custom Handgun"
			clip=8
			mclip=8
			maxammo = MAXLHAMMO
			firerate=7.50
			fire_power=30
			reload_time=13
			reload_sound=SOUND_M92F_CUSTOM_HANDGUN_RELOAD
			fire_sound=SOUND_M92F_CUSTOM_HANDGUN_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Light_Handgun
			ammo_type="9mm Parabellum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/CustomH.dmi'
			sound_wav=60
			duableg=1
			at=1
			cost=2302
			upgrade_mc=list(10,12,14,16)
			upgrade_fr=list(7,6.5,6,5.5,4.6)
			upgrade_fp=list(31,32,33,34,35,36)
			upgrade_rs=list(11,9.5,8.5,7)

		VP07
			name = "VP70"
			icon = 'Guns/Icons/Handguns.dmi'
			icon_state = "VP07"
			clip=10
			mclip=10
			maxammo = MAXLHAMMO
			firerate=9.50
			fire_power=28
			reload_time=14
			reload_sound=SOUND_M92F_CUSTOM_HANDGUN_RELOAD
			fire_sound=SOUND_M92F_CUSTOM_HANDGUN_FIRE
			ammo_path=/obj/Pickup/Items/Ammo_Light_Handgun
			ammo_type="9mm Parabellum Rounds"
			flicker="ShootingHandgun"
			overlay_add='Guns/Fireing_States/VP07.dmi'
			sound_wav=60
			duableg=1
			at=1
			cost=1858
			upgrade_mc=list(12,14,16,18,20)
			upgrade_fr=list(8,7.5,7,6.5,6)
			upgrade_fp=list(29,30,31,32,33,34)
			upgrade_rs=list(13,12,11.5,10,8)

