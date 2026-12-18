//Variables!!!
atom
	var/tmp								//Atom Variables!!!
		health
		maxhealth
		on_fire = 0
	proc/Death()
	proc/on_fire(delay = 0,damage = 1,mob/player/client/owner=null)
		if(src.on_fire)return
		src.on_fire = 1
		src.overlays += FLAME_ICON
		while(src.on_fire && delay--)
			if(GameOver)break
			if(prob(50))
				src.health -= damage
				if(src.health<=0)
					if(istype(src,/mob))
						var/mob/M = src
						if(M.alignment)
							var/team
							if(owner.team)team = owner.team
							if(owner)owner.kills++
							death_zombie(team,M)
					else src.Death()
			sleep(20)
		if(!GameOver)
			src.on_fire = 0
			src.overlays -= FLAME_ICON

obj
	var/tmp
		attackable = 0

mob
	var/tmp
		alignment=0
		attack=1
		isHS=0
		isBoss=0
		frozen=0
		icon/inis_icon = null
		resistance = list("fire" = 0, "acid" = 0)
	proc/is_frozen(delay = 0)
		if(src.frozen)return
		src.frozen = 1
		src.inis_icon = src.icon
		src.icon += rgb(0,153,153)
		spawn(delay)
			if(src.frozen && !GameOver)
				src.frozen = 0
				src.icon = src.inis_icon
				src.inis_icon = null


mob/player/var/tmp
	gamein=0
	infected=0
	infection=0
	grenade=3
	throwed=0

mob/player/client/var									//Mob Variables!!!
	music=0
	ini_icon='icons/Normal/Leon K..dmi'
	ini_hicon=null
	bold
	chat_color=""
	name_color=""
	cash=0
	level=1
	lkills=0
	kname=null
	exp=0
	expn=1000
	list/chest=new/list()
	list/item_save=new/list()
	list/scommand = list("F1" = "Zombies!","F2" = "Run!","F3" = "I need ammo!","F4" = "I need healing!","F5" = "","F6" = "","F7" = "","F8" = "")
	save_check=0
	maxitems=8
	chest_capacity=4
	prefix=""
	prefix_color=""
//	class="Default"
	tmp
		obj/Pickup/Guns/weapon
		obj/Pickup/Guns/weapon2
		sniper_mode = 0
		sniper_range = 16
		attacked = 0
		command = 0
		acommand=0
		bhcommand=0
		team = null
		under_command=new/list()
		obj/huds/affected/AV_Icon
		obj/huds/affected/LS_Icon
		obj/healthbar/hpbar = new
		eye_x=10
		eye_y=10
		eye_z=1
		pwiped=1
		isSaving=0
		dualturn=0
		title=null
		flood=0
		repeat=0
		remember_txt
		warning=0
		watch=0
		choose=0
		ctbackup=0
		uabackup=0
		usbackup=0
		upbackup=0
		ubhbackup=0
		umbase=0
		starsbackup=0
		speechmacuses=0
		door=0
		enemy_marker=0
		tcc=new/obj/effects/Target
		saved=0
		//maxgrenade=6
		mine=3
		//maxmine=5
		items=0
		kills=0
		reloading=0
		special="Grenade"
		flicking=0
		fired=0
		inshop=0
		open_chest=0
		obj/Vehicle/incar=0
		obj/Vehicle/driver=0
		list/tlspot=new/list()
		list/trspot=new/list()
		list/blspot=new/list()
		list/brspot=new/list()
		walked=0
		walkdelay=2
		list/ammo = list("Black Lightning Shot Ammo" = 100, "Lightning Shot Ammo" = 50,"9mm Parabellum Rounds" = 200,".357 Magnum Rounds" = 300,"12 Gauge Shells" = 200,".45 ACP Rounds" = 300, "5.56mm NatO Rounds" = 500, "7.62x54mmR Rounds" = 100, ".50 CC Rounds" = 100, "Rocket Ammo" = 10, "Flame Rounds" = 50, "Freeze Rounds" = 50, "Acid Rounds" = 50, "Explosive Rounds" = 50, "Vulcan Minigun Rounds" = 500, "Flame Charge" = 100, "Freeze Charge" = 100, "Acid Charge" = 100, "SwitchBlade Rocket Ammo" = 50, "SwitchBlade Machinegun Ammo" = 200)
		list/otherammo = list("Acid" = 10, "Flame" = 10, "Freeze" = 10, "Explosive" = 10)
		list/ammolimits = list("Minibase" = 1,"Basic MediPack" = 5,"Basic Ammo Pack" = 5,"Basic DemoPack" = 5,"Army Backup Radio" = 1,"S.W.A.T. Backup Radio" = 1,"Police Backup Radio" = 1,"S.T.A.R.S. Backup Radio" = 1,"Black Hand Backup Radio" = 1,"CloneTrooper Backup Radio" = 1, "Army Quick Setup Barricade" = 5, "BlackHand Quick Setup Barricade" = 5, "CloneTrooper Quick Setup Barricade" = 5, "Army Second Gun Turret" = 3,"Black Hand Second Gun Turret" = 3,"S.W.A.T. Quick Setup Barricade" = 5,"Army Quick Setup Turret" = 5,"S.W.A.T. Quick Setup Turret" = 5,"Spray" = 99,"T-Cure" = 3,"Super T-Cure" = 1,"C4" = 20,"Trip Wire" = 10,"Land Mine"=15,"Grenade"=20,"Rocket Ammo" = 3,"Lightning Shot Ammo" = 3,"Black Lightning Shot Ammo" = 3,"9mm Parabellum Rounds" = 3,".357 Magnum Rounds" = 3,"12 Gauge Shells" = 2,".45 ACP Rounds" = 5, "5.56mm NatO Rounds" = 3, "7.62x54mmR Rounds" = 10, ".50 CC Rounds" = 3, "Flame Rounds" = 3, "Freeze Rounds" = 3, "Acid Rounds" = 3, "Explosive Rounds" = 3,"Vulcan Minigun Rounds" = 3, "Flame Charge" = 3, "Freeze Charge" = 3, "Acid Charge" = 3, "SwitchBlade Rockets" = 3, "SwitchBlade Machinegun Ammo" = 4, "Juggernog" = 5, "Speed Cola" = 5, "Candolier" = 5, "Boomshine" = 3)
		shopping=0

var/motd={"
	<html>
	<title>Motd</title>
	<body>
	<STYLE>BODY{background-color: black; color:white}</STYLE>
	<table cellpadding="0" cellspacing="0" border="0" align="center">
	<td>
	<center><u><font size=4><font color=green>Nazi Zombies</center></u></font></font size><p>

	[motdmessage]<p>
	</td>
	</table>
	</body>
	</html>
	"}
var/motdmessage={"
<center>
Welcome to Nazi Zombies [Version].<p>

This Is Ss4gogeta0's Version which includes new Chars, Wep, Items...

* Save before you logout. *
</center>
"}
var/explosive=0
var/blueadd=0
var/redadd=0
//var/aaim=1
//var/pvp=0
//var/max_lives=3

var/maploading=0
var/timer=0
var/bossspawned=0
var/bosssa=0
var/nomounting=1
var/protect=0
var/gamemode="Survival"
var/bluekills=0
var/redkills=0
var/td=0
var/maxnpc = 200
var/lj=1
var/pz=1
var/list/latejoiner_list=new/list()
var/list/remember_list=new/list()
var/list/spawn_zone=new/list()
var/Difficulty="Medium"
var/Current_Music=MUSIC_TITLE_THEME
var/Round=1
var/Custom=0
var/GameOver=0
var/GameOn=0
var/Host="Unknown"
var/maxpeople=16
var/iconnection="Unknown"
var/current_map="Custom"
var/Speed1 =5
var/Speed2 =28
var/maxzombies=5000
var/zombies=600
var/tzombies=0
var/lickers=100
var/tlickers=0
var/hunters=70
var/thunters=0
var/crimsons=50
var/tcrimsons=0
var/spiders=50
var/tspiders=0
var/cerberuss=50
var/tcerberuss=0
var/wolves=50
var/twolves=0
var/killed=0
var/autoh=0
var/wpwipe=0