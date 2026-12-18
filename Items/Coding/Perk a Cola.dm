obj/Pickup
	Items
		Juggernog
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
			/*MouseDrop(var/mob/player/client/p)
				var/mob/player/M=usr
				if(!(src in M))return
				if(istype(p,/mob/player/client))
					if(get_dist(M,p)>2)return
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
					if(!src.suffix)del(src)*/

		Speed_Cola
			icon = 'Items/Icons/Perk a Cola.dmi'
			icon_state = "Speed Cola"
			mouse_drag_pointer = "Speed Cola"
			name="Speed Cola"
			max_grouped_item=99
			cost=3000
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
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
			/*MouseDrop(var/mob/player/client/p)
				var/mob/player/M=usr
				if(!(src in M))return
				if(istype(p,/mob/player/client))
					if(get_dist(M,p)>2)return
					if(p.health < p.maxhealth)
						p.walkdelay-=1
						if(p != M)
							p<<"[M] gave you his Speed Cola."
							M<<"You gave [p] your Speed Cola."
						else M<<"You take a swig of the Speed Cola and start to fidgit uncontrolably."
						if(!src.suffix)p.contents-=src
						p.update_items()
						p<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)*/

		Candolier
			icon = 'Items/Icons/Perk a Cola.dmi'
			icon_state = "Candolier"
			mouse_drag_pointer = "Candolier"
			name="Candolier"
			max_grouped_item=99
			cost=1500
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					M.ammoadd += 500
					M.grenade += 40
					M.mine += 40
					M.expadd += 3
					M.maxitems += 4
					M<<"You drink the Candolier and begin to feel as light as a feather"
					switch(rand(1,8))
						if(1)view(6)<<"<font color = green>[usr] says: Tastes like... fermented herring dipped in cat piss... ugh."
						if(2)view(6)<<"<font color = green>[usr] says: Hmm, a drink that requires a... mature palette."
						if(3)view(6)<<"<font color = green>[usr] says: I think that guy was right. It is a bit fishy."
						if(4)view(6)<<"<font color = green>[usr] says: I fucking HATE fish!"
						if(5)view(6)<<"<font color = green>[usr] says: Some things get better with age, Candolier's not one of them!"
						if(6)view(6)<<"<font color = green>[usr] says: A taste that reminds me of home."
						if(7)view(6)<<"<font color = green>[usr] says: Mmm... This taste a little like sushi!"
						if(8)view(6)<<"<font color = green>[usr] says: I've been in the navy for years and I've never tasted anything that fishy."
					if(!src.suffix)M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(!src.suffix)del(src)
			/*MouseDrop(var/mob/player/client/p)
				var/mob/player/M=usr
				if(!(src in M))return
				if(istype(p,/mob/player/client))
					if(get_dist(M,p)>2)return
						p.ammoadd += 500
						p.grenade += 40
						p.mine += 40
						p.expadd += 3
						p.maxitems += 4
						if(p != M)
							p<<"[M] gave you his Candolier."
							M<<"You gave [p] your Candolier."
						else M<<"You take a swig of the Candolier and start to fel like you can carry more stuff."
						if(!src.suffix)p.contents-=src
						p.update_items()
						p<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)*/
		BoomShine
			icon = 'Items/Icons/Perk a Cola.dmi'
			icon_state = "Boomshine"
			mouse_drag_pointer = "Boomshine"
			name="Boomshine"
			max_grouped_item=99
			cost=500
			DblClick()
				var/mob/player/client/M=usr
				if(!(src in M))return
				if(!M.gamein||GameOver)return
				if(length(M.contents)&&M.contents.Find(src))
					M.deadexpl += 1
					M<<"You drink the BoomShine and begin to feel as though your insides are going to burst as you yell out a badass one liner in retort..."
					switch(rand(1,33))
						if(1)view(6)<<"<font color = green>[usr] says: I am the white void. I am the cold steel. I am the just sword. With my Gun in hand shall I reap the Undead of this world, and cleanse them in the fires of HELL!!! I am [usr]! The end has come!"
						if(2)view(6)<<"<font color = green>[usr] says: This is the collection agency, ZOMBITCH!!! Your ass is six month overdue... and it's mine!"
						if(3)view(6)<<"<font color = green>[usr] says: You just tried to bite me, didn't you. You know, you could've killed me, right? And you knew that, which means you were trying to kill me, right? So no matter what happens to you now, you can't complain, right?"
						if(4)view(6)<<"<font color = green>[usr] says: All right, you primitive deadheads, listen up! See this? This... is my BOOMSTICK!!!!"
						if(5)view(6)<<"<font color = green>[usr] says: First, I'm going to delete you. Then, I'm to to right-click on Recylce Bin and select Empty, because otherwise you'd just be taking up space. In other words, I'm going to kill you."
						if(6)view(6)<<"<font color = green>[usr] says: Even if I'm digging my own grave, as long as I take you with me, it's my victory! "
						if(7)view(6)<<"<font color = green>[usr] says: Who am I? I am [usr]. Warrior. Survivor of the Zombie Apocalypse. I am the right hand of vengeance, and the boot that is going to kick your sorry ass all the way back to Hell, Bitch! I am Death Incarnate, and the last living thing that you are ever going to see. Good bye."
						if(8)view(6)<<"<font color = green>[usr] says: Ever notice how you come across somebody once in a while you shouldn't have fucked with? That's me."
						if(9)view(6)<<"<font color = green>[usr] says: I don't care about myself. I don't care about the world. But... at least I will get to fuck you UP!"
						if(10)view(6)<<"<font color = green>[usr] says: There once was a tiger-striped cat. This cat died a million deaths, was revived, and lived a million lives, and he was owned by various people who he really didn't care for. The cat wasn't afraid to die. Then one day the cat became a stray cat which meant he was free. He met a white female cat and the two of them spent their days together happily. Well, years passed and the white cat grew weak and died of old age. The tiger-striped cat cried a million times, and then he died too. Except this time, he didn't come back to life."
						if(11)view(6)<<"<font color = green>[usr] says: You who are wicked, evil, and mean - I'm the nastiest creep you've ever seen! Come one, come all, put up a fight; I'll pound your ASS with my Shotgun's MIGHT!"
						if(12)view(6)<<"<font color = green>[usr] says: I. Am. The. New. God. All is one in [usr]. This mighty body is my church. When I command your surrender, I speak with three billion voices... When I make a fist to crush your resistance, it is with three billion hands! When I stare into your eyes and shatter your undead dreams, and break your undead hearts, it is with six billion eyes! Nothing like [usr] has ever come among you: nothing will again, I will take you to a hell without exit or end, and there I will murder your souls! And make you crawl and beg! And DIE! DIE! DIE FOR ME!!!"
						if(13)view(6)<<"<font color = green>[usr] says: If there's a wall in my way, I smash it down! If there isn't a path, I carve it out myself! The magma of my soul burns with a mighty flame! I will fight till my last breath! WHO THE HELL DO YOU THINK I AM?"
						if(14)view(6)<<"<font color = green>[usr] says: In the name of God, impure souls of the living dead shall be banished into eternal damnation. Amen."
						if(15)view(6)<<"<font color = green>[usr] says: My body is a sword, and this place i stand in is a burial ground. Let those who wish to die step forth!"
						if(16)view(6)<<"<font color = green>[usr] says: BURN THE HERETICS! KILL THE MUTANTS! PURGE THE UNCLEAN!"
						if(17)view(6)<<"<font color = green>[usr] says: Rejoice, for very bad things are about to happen."
						if(18)view(6)<<"<font color = green>[usr] says: WHEN I HUNT I KILL. NO ONE IS SAFE. NOTHING IS SACRED. I AM DEATH. I AM THE LAST LINE OF DEFENSE. I WILL KILL ANYTHING TO HOLD THE REDLINE. IT IS THE LAST LINE TO EVER HOLD."
						if(19)view(6)<<"<font color = green>[usr] says: May the Emperor have mercy on your soul... because I will not!"
						if(20)view(6)<<"<font color = green>[usr] says: White feathers for innocence. Black feathers for darkest sin. I am the message endeavor of God, come to deliver righteous justice! Let sinners be punished. Let justice be done!"
						if(21)view(6)<<"<font color = green>[usr] says: Guess again, slackjaw. I'm coming back to town, and the last thing that's gonna go through your mind before you die... is my size- 13 boot!"
						if(22)view(6)<<"<font color = green>[usr] says: First I whip it out! Then I thrust it! With great force! Every angle...! It penetrates! Until...! With great strength! I... ram it in! In the end... We are all satisfied... And you are set free!"
						if(23)view(6)<<"<font color = green>[usr] says: The healthy human mind doesn't wake up in the morning thinking this is its last day on Earth. But I think that's a luxury. Not a curse. To know you're close to the end is a kind of freedom. Good time to take...inventory. Outgunned. Outnumbered. Out of our minds. On a suicide mission. But the sand and the rocks here, stained with thousands of years of warfare...They will remember us. For this. Because out of all our vast array of nightmares, this is the one we choose for ourselves. We go forward like a breath exhaled from the Earth. With vigor in our hearts and one goal in sight: We. Will. Kill Them"
						if(24)view(6)<<"<font color = green>[usr] says: Kyoufu o oshiete yarou!"
						if(25)view(6)<<"<font color = green>[usr] says: I got the tools, I got the team, I got the motivation, and baby, I just ate me a whole ROLL of Mentos!"
						if(26)view(6)<<"<font color = green>[usr] says: It's time to kick ass and chew bubble gum... and I'm all outta gum!"
						if(27)view(6)<<"<font color = green>[usr] says: Oh...your ass is grass and I've got the weed-whacker!"
						if(28)view(6)<<"<font color = green>[usr] says: Little pig, Little pig let me in? Or I'll huff and I'll puff and I'll kick your ass in!"
						if(29)view(6)<<"<font color = green>[usr] says: Well, enough talk then. Come get some! Oh, Slackjaw, one more thing. I'm gonna enjoy pissin' on your undead body!"
						if(30)view(6)<<"<font color = green>[usr] says: Come on out, DeadHead. There's just two ways this can end, and in both of them, you die!"
						if(31)view(6)<<"<font color = green>[usr] says: Temae no tsura miteruto makatsukun da yo!"
						if(32)view(6)<<"<font color = green>[usr] says: My boot, your face; the perfect couple.!"
						if(33)view(6)<<"<font color = green>[usr] says: Hitto wa nanika wo nasu tame ni sei wo uke...Nashi oeta toki, shinde yuku..."
					if(!src.suffix)M.contents-=src
					M.update_items()
					M<<sound(SOUND_CLICK,0,0,0,volume=40)
					if(!src.suffix)del(src)
			/*MouseDrop(var/mob/player/client/p)
				var/mob/player/M=usr
				if(!(src in M))return
				if(istype(p,/mob/player/client))
					if(get_dist(M,p)>2)return
						p.deadexpl += 1
						if(p != M)
							p<<"[M] gave you his BoomShine."
							M<<"You gave [p] your BoomShine."
						else M<<"You take a swig of the BoomShine and begin to feel as though your insides are going to BURST!!!."
						if(!src.suffix)p.contents-=src
						p.update_items()
						p<<sound(SOUND_CLICK,0,0,0,volume=40)
						if(!src.suffix)del(src)*/

		/*Double_Tap_Root_Beer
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