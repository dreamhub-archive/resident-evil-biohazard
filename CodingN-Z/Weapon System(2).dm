proc/death_zombie(var/t,var/mob/M,var/corpse)
	if(!M)return
	if(!t)killed++
	else if(t == "Red")redkills++
	else if(t == "Blue")bluekills++
	if(prob(80))
		var/moan=pick(list(SOUND_DEATH_1,SOUND_DEATH_2,SOUND_DEATH_3,SOUND_DEATH_4))
		range(3,src)<<sound(moan,0,volume=(rand(60,70))-master_vol)
	if(!corpse)
		if(!locate(/obj/blood_effects/corpse) in M.loc)
			var/icon/I = M.icon
			if(M.frozen) I = M.inis_icon
			new/obj/blood_effects/corpse(M.loc,I)
	if(prob(40) && !locate(/obj/Pickup/Items) in M.loc)
		switch(rand(1,13))
			if(1)if(prob(50))new/obj/Pickup/Items/Ammo_Light_Handgun(M.loc)
			if(2)if(prob(35))new/obj/Pickup/Items/Ammo_Shotgun(M.loc)
			if(3)if(prob(45))new/obj/Pickup/Items/Ammo_Light_Machinegun(M.loc)
			if(4)if(prob(25))new/obj/Pickup/Items/Ammo_Heavy_Machinegun(M.loc)
			if(5)if(prob(6))new/obj/Pickup/Items/Spray(M.loc)
			if(6)if(prob(12))new/obj/Pickup/Items/Ammo_Heavy_Handgun(M.loc)
			if(7)if(prob(10))new/obj/Pickup/Items/Ammo_Sniper(M.loc)
			if(8)if(prob(8))new/obj/Pickup/Items/Ammo_Sniper2(M.loc)
			if(9)if(prob(8))new/obj/Pickup/Items/Ammo_Flame(M.loc)
			if(10)if(prob(8))new/obj/Pickup/Items/Ammo_Acid(M.loc)
			if(11)if(prob(8))new/obj/Pickup/Items/Ammo_Freeze(M.loc)
			if(12)if(prob(8))new/obj/Pickup/Items/Ammo_Explosive(M.loc)
			if(13)if(prob(2))new/obj/Pickup/Items/Ammo_Rocket(M.loc)
	spawn()check_killr()
	if(M.frozen)
		M.frozen = 0
		M.icon = M.inis_icon
		M.inis_icon = null
	M.on_fire = 0
	M.loc = locate(0,0,0)
	var/timers = rand(200,300)
	if(M.client)
		M<<"You will respawn in [timers/10] seconds"
	spawn(timers)
		if( !GameOver )
			if(length(spawn_zone))
				if(M)M.loc=pick(spawn_zone)
			if(M)M.health=M.maxhealth
		else
			if(M&&!M.client)
				del(M)
	//else del(src)

obj/effects
	bullet
		density=0
		New()
			..()
		proc/bulletime(atom/T,var/list/L)
			var/counter=get_dist(src,T)
			while(counter--)
				step_towards(src,T)
				L+=src.loc
				for(var/mob/A in src.loc)L+=A
			del(src)

