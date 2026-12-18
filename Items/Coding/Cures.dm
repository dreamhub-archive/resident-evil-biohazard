obj/Pickup
	Items

		TCure
			icon = 'Items/Icons/Cures.dmi'
			icon_state = "t-cure"
			name="T-Cure"
			mouse_drag_pointer = "t-cure"
			max_grouped_item=3
			cost=300
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.infected)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						M.infected=0
						M.infection=0
						M<<"You've been cured."
						if(!src.suffix)M.contents-=src
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)
			MouseDrop(var/mob/player/client/p)
				var/mob/player/M=usr
				if(!(src in M))return
				if(istype(p,/mob/player/client))
					if(get_dist(M,p)>2)return
					if(p.infected)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						p.infected=0
						p.infection=0
						if(p != M)
							p<<"[M] cured you."
							M<<"You've cured [p]."
						else M<<"You've been cured."
						if(!src.suffix)p.contents-=src
						p.update_items()
						p<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)

		STCure
			icon = 'Items/Icons/Cures.dmi'
			icon_state = "st-cure"
			name="Super T-Cure"
			mouse_drag_pointer = "st-cure"
			max_grouped_item=1
			cost=700
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.infected)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						M.infected=0
						M.infection=0
						M.health=M.maxhealth
						M.healthbar()
						M<<"You've been fully healed."
						if(!src.suffix)M.contents-=src
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)

		Spray
			icon = 'Items/Icons/Cures.dmi'
			icon_state = "spray"
			mouse_drag_pointer = "spray"
			name="Spray"
			max_grouped_item=99
			cost=200
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.health<M.maxhealth)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						M.health=M.maxhealth
						M.healthbar()
						M<<"Your healed"
						if(!src.suffix)M.contents-=src
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)
			MouseDrop(var/mob/player/client/p)
				var/mob/player/M=usr
				if(!(src in M))return
				if(istype(p,/mob/player/client))
					if(get_dist(M,p)>2)return
					if(p.health < p.maxhealth)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						p.health=p.maxhealth
						p.healthbar()
						if(p != M)
							p<<"[M] healed you."
							M<<"You've healed [p]."
						else M<<"You've been healed."
						if(!src.suffix)p.contents-=src
						p.update_items()
						p<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)
		/*Juggernog
			icon = 'Items/Icons/Perk a Cola.dmi'
			icon_state = "Juggernog"
			mouse_drag_pointer = "Juggernog"
			name="Juggernog"
			max_grouped_item=99
			cost=2500
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.health<M.maxhealth)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						M.maxhealth += 50
						M.health = src.maxhealth
						M.healthbar()
						M.resist_inf -= 45
						M.infdelay = 50
						M.damageadd -= 50
						M<<"You drink the Juggernog and feel like you can take on an army of zombies"
						switch(rand(1,8))
							if(1)view(6)<<"<font color = green>[usr] says: Now, I am Russian bear!"
							if(2)view(6)<<"<font color = green>[usr] says: Juggernog is fuel for honor!"
							if(3)view(6)<<"<font color = green>[usr] says: Yah! I'm always into Jugg-a-nog."
							if(4)view(6)<<"<font color = green>[usr] says: *singing* I'll be drinking Jugg-er-nog tonight and uh *stops singing* I can totally get inside that chick"
							if(5)view(6)<<"<font color = green>[usr] says: Urgh! That was worst vodka I ever taste."
							if(6)view(6)<<"<font color = green>[usr] says: Hail to the chief!"
							if(7)view(6)<<"<font color = green>[usr] says: Ooh, I feel good now"
							if(8)view(6)<<"<font color = green>[usr] says: This will enhance the defense capability two-fold."
						if(!src.suffix)M.contents-=src
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)
			MouseDrop(var/mob/player/client/p)
				var/mob/player/M=usr
				if(!(src in M))return
				if(istype(p,/mob/player/client))
					if(get_dist(M,p)>2)return
					if(p.health < p.maxhealth)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						p.maxhealth += 50
						p.health=p.maxhealth
						p.healthbar()
						p.resist_inf -= 45
						p.infdelay = 50
						p.damageadd -= 50
						if(p != M)
							p<<"[M] gave you his Juggernog."
							M<<"You gave [p] your Juggernog."
						else M<<"You take a swig of the Juggernog and start to feel Like ."
						if(!src.suffix)p.contents-=src
						p.update_items()
						p<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)

		Speed_Cola
			icon = 'Items/Icons/Perk a Cola.dmi'
			icon_state = "Speed Cola"
			mouse_drag_pointer = "Speed Cola"
			name="Speed Cola"
			max_grouped_item=99
			cost=2500
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.health<M.maxhealth)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						M.walkdelay-=1
						M<<"You drink the Speed Cola and start to twitch uncontrolably"
						switch(rand(1,8))
							if(1)view(6)<<"<font color = green>[usr] says: Speed Cola speed up your might!"
							if(2)view(6)<<"<font color = green>[usr] says: Feeeeeelin' speedy!"
							if(3)view(6)<<"<font color = green>[usr] says: I can't be sure but I think the active ingredient rots your mind."
							if(4)view(6)<<"<font color = green>[usr] says: (said very fast) This drink is my favorite, I cannot express how much I enjoy it's infinite taste and exceptional finish."
							if(5)view(6)<<"<font color = green>[usr] says: I feel like DANCING!"
							if(6)view(6)<<"<font color = green>[usr] says: Now that I have speed, maybe I can drink vodka between kills! Yeah?"
							if(7)view(6)<<"<font color = green>[usr] says: Livin' the fast life, that's the way I roll."
							if(8)view(6)<<"<font color = green>[usr] says: Dude, I love Bossa-nova..."
						if(!src.suffix)M.contents-=src
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)
			MouseDrop(var/mob/player/client/p)
				var/mob/player/M=usr
				if(!(src in M))return
				if(istype(p,/mob/player/client))
					if(get_dist(M,p)>2)return
					if(p.health < p.maxhealth)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						p.walkdelay-=1
						if(p != M)
							p<<"[M] gave you his Speed Cola."
							M<<"You gave [p] your Speed Cola."
						else M<<"You take a swig of the Speed Cola and start to fidgit uncontrolably."
						if(!src.suffix)p.contents-=src
						p.update_items()
						p<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)

		Double_Tap_Root_Beer
			icon = 'Items/Icons/Perk a Cola.dmi'
			icon_state = "Double Tap Root Beer"
			mouse_drag_pointer = "Double Tap Root Beer"
			name="Double Tap Root Beer"
			max_grouped_item=99
			cost=2500
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(M.health<M.maxhealth)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						src.firerate=1
						M<<"You drink the Double Tap Root Beer and notice that your fingers start to jitter"
						switch(rand(1,4))
							if(1)view(6)<<"<font color = green>[usr] says: Reminds me of the o-o-old West."
							if(2)view(6)<<"<font color = green>[usr] says: What in the world is a Root Beer shelf?"
							if(3)view(6)<<"<font color = green>[usr] says: Yeah, I'm real thirsty partner..."
							if(4)view(6)<<"<font color = green>[usr] says: I am fast shooting Eastern cowboy!"
						if(!src.suffix)M.contents-=src
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)
			MouseDrop(var/mob/player/client/p)
				var/mob/player/M=usr
				if(!(src in M))return
				if(istype(p,/mob/player/client))
					if(get_dist(M,p)>2)return
					if(p.health < p.maxhealth)
						src.ammount--
						if(src.ammount<=0)src.suffix=null
						else src.suffix="x[src.ammount]"
						src.firerate=1
						if(p != M)
							p<<"[M] gave you his Double Tap Root Beer."
							M<<"You gave [p] your Double Tap Root Beer."
						else M<<"You take a swig of the Double Tap Root Beer and start to shake your fingers."
						if(!src.suffix)p.contents-=src
						p.update_items()
						p<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)*/