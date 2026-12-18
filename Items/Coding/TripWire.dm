obj/Pickup
	Items

		TripWire
			var
				isSet=0
				armed=0
				mob/owner=0
				list/lparts=new/list()
			icon = 'Items/Icons/TripWire.dmi'
			icon_state = "tripwire(off)"
			name="Trip Wire"
			max_grouped_item=10
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					if(!setTW(M))return
					src.ammount--
					if(src.ammount<=1)src.suffix=null
					else src.suffix="x[src.ammount]"
					if(src.ammount<=0)
						src.armed=1
						src.owner=M
						src.dir=turn(M.dir,190)
						src.icon_state="tripwire(on)"
						src.loc=M.loc
						src.createline()
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
					else
						var/obj/Pickup/Items/TripWire/O=new src.type(M.loc)
						O.armed=1
						O.owner=M
						O.dir=turn(M.dir,190)
						O.icon_state="tripwire(on)"
						O.createline()
						M.update_items()
						M<<sound(SOUND_CLICK,0,0,0,volume=40)
			proc
				setTW(mob/M)
					if(!M||M.dir==NORTHEAST||M.dir==NORTHWEST||M.dir==SOUTHEAST||M.dir==SOUTHWEST)return 0
					var/turf/TT=get_step(M,M.dir)
					if(!TT||!TT.density)return 0
					var/turf/T=M.loc
					if(!locate(/obj/Pickup/Items/TripWire) in T)
						var/obj/O = locate(/obj/effects/Laser_Wire) in T
						if(!O)return 1
						else if(O.dir!=src.dir)
							return 1
					return 0
				createline()
					var/obj/effects/LaserLead/L=new /obj/effects/LaserLead
					L.owner=src
					L.dir=src.dir
					L.loc=src.loc
					spawn()L.Run()
			Trigger()
				if(!src.isSet||!length(src.lparts))return
				for(var/obj/O in src.lparts)
					if(!O)continue
					del(O)
				src.BlowUp(2,575,src.owner)