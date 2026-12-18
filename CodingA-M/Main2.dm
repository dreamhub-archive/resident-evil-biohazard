
world
	hub ="Ss4gogeta0.Bio"
	hub_password = ""
	name="Nazi Zombies - Ss4gogeta0's Version"
	mob=/mob/player/client
	view = 10
	tick_lag=1
	New()
		log = file("RUNTIMES.txt")
		..()
		worldload()
		//check_if_server_up()
		spawn(20)if(autoh)spawn()auto_host()
	Del()
		worldsave()
		..()

var/const/help = {"
<html>
<head><title>How To Play</title></head>
<body>
<style type="text/css">
	body{background: url("Nacht_der_Untoten_Poster2.jpg"); background-position:vcenter;background-color: #000000; color: #FFFFFF; scrollbar-face-color: #303030; scrollbar-highlight-color: #7A7A7A; scrollbar-3dlight-color: #555555; scrollbar-darkshadow-color: #3D3D3D; scrollbar-shadow-color: #171717; scrollbar-arrow-color: #F7F7F7; scrollbar-track-color: #1C1C1C}
</style>
<table cellpadding="11" cellspacing="0" border="1">
<td>
<center><b><font color=green>Nazi Zombies</font></b></center><p>

<b>Controls</b><br>
- F key or Center(num 5) will shoot your weapon.<br>
- G key or Num 9 will pick up items.<br>
- R key or Num 7 will reload your weapon.<br>
- D key or Insert(num 0) will open and close doors.<br>
- S key will slash your knife.<br>
- J key will jump on any barricade in front of you.<br>
- C key or Num 1 will cycle through your special items.<br>
- T key or + will use your special item.<br>
- F1 - F8 will use speech macros.<br>
*note: capitalizing doesnt matter.*<p>

<b>Other Controls</b><br>
- Right clicking on certain obj's will bring up the interaction menu.<br>
- Double clicking is for Weapon Racks and Vending Machines... also the Pack A Punch machine and Mystery Boxes need to be Double Clicked to use.<br>
- Click shoot can also fire the weapon more accuratly.<p>

<b>The Merchant</b><br>
The merchant some of you may know from RE4. He is basicaly your weapon and item dealer.<br>
* <b>Buy:</b> Here you can buy pretty much everything from weapons to items.<br>
* <b>Upgrade:</b> Here is where you can upgrade your weapons attributes to make them stronger.<p>

<b>Storage Chest</b><br>
You can store any weapons here, So it might be a good idea to keep your upgraded weapons here if you do
not want to take them with you.<br>
* <b>Store:</b> You can store your weapons here for safe keeping.<br>
* <b>Take:</b> This will take any weapon you stored.<p>

<b>Upgraded Weapons</b><br>
Dropping weapons that were upgraded will be reseted. This will prevent people from cheating the system
so be cautious when droping items.<p>

<b>Speech Macros</b><br>
You can use this 10x each round.<p>

<b>Saves</b><br>
Save your game before you logout, altough game saves each round. Best not to take a chance
so save manualy if your gonna logout.<p>

<b>Other Info</b><br>
* I have added Perk a cola machines in the form of vending machines... double click them to use.<p>
</td>
</table>
</body>
</html>
"}

var/list/color_list = list("Black"=null,"Blue"="#0000FF","Dark Blue"="#00008B","Dodger Blue"="#1E90FF","Red"="#FF0000","Dark Red"="#8B0000","Green"="#008000","Dark Green"="#006400","Orange"="#FFA500","Dark Orange"="#FF8C00","Teal"="#008080","Tan"="#D2B48C","Turquoise"="#40E0D0","Cyan"="#00FFFF","Dark Cyan"="#008B8B","Steelblue"="#4682B4","Skyblue"="#87CEEB","Magenta"="#FF00FF","Dark Magenta"="#8B008B","Gray"="null")
var/list/ClientIP[] = new()				// Multiples connections
var/list/ClientKey = new/list()			// Multiples connections
var/list/MuteList= new/list()			// mute list
var/list/IPMuteList = new/list()		// IP Mute list
var/list/BanList = new/list()				// Ban list
var/list/IPBanList = new/list()				// IP Ban list
var/list/Enforcer = new/list()			// Enforcer List
var/list/LowAdmin = new/list()
var/list/MediumAdmin = new/list()
var/list/HighAdmin = new/list()
var/list/MasterAdmin = new/list()
var/list/EliteAdmin = new/list()
var/list/HeadAdmin = new/list()
var/const/max_ip_allowed=2				// maximum number of connection from the same IP address.
var/const/max_text_len=400 				// max message len, in letter.
var/const/BGCOLORWINDOW="#000000"		// topic background color
var/const/TEXTCOLORWINDOW="#000000"		// topic text color
var/const/SUBBGCOLORWINDOW="#D3D3D3"	// topic sub-background color
var/const/MESSAGECOLORWINDOW="#D3D3D3"	// topic message color
var/const/LINKCOLORWINDOW="#FF0000"		// topic link color
var/const/HOVERLINKCOLORWINDOW="#0000FF"// topic hoverLink color
var/const/max_speech_macros = 10
var/const/flood_lines=8					// gives 12 lines max
var/const/flood_interval=100			// for 10 secs.
var/const/repeat_num=3 					// allow how many repeats
var/const/mute_time=1200 				// mute time
var/const/ban_time=4000 				// ban time after user reached max_warning
var/const/max_warning=2 				// max warning before auto-ban
var/global/chat=1						// global var to turn on/off chat
var/const/maxsaves=2					// maximum times a person can save there game
var/const/savecheckwait=180				// time they wait after they exceed maxsave
var/const/doortime=5					// delay after a door has been opened or closed
var/const/maxenforcer=20					// max enforcers a server
mob/player/client/var/resist_inf=75					// resist prob
var/const/maxcash=999999999					// maxcash a player can get
var/const/HUPDATERATE=5				// wait 1 1/2 sec before hud updates
var/const/master_vol=30					// controls the volume
var/const/Version="<font color=#006400>V2.4.6 BETA</font>"
var/const/GameVersion=")HE%(H(*_)($U)JP(U)($&)(%$"
var/const/VersionS="BioV223Beta"
var/const/FIRSTCOLOR="#00008B"
var/const/SECCOLOR="#FF0000"
var/const/LOADERCOLOR="#006400"
var/const/bitdelay=5
// Hud Locations
		// Display Hud
var/const/dhud_x=0
var/const/dhud_y=-11
var/const/dhud_xx=2
var/const/dhud_yy=-14
		// Text Huds
var/const/thud_x=0
var/const/thud_y=-7
var/const/thud_xx=2
var/const/thud_yy=-16
		// AMMO RANGES
var/const/MAXLHAMMO = 200		//Max 9mm Parabellum Rounds
var/const/MAXHHAMMO = 200		//Max .357 Magnum Rounds
var/const/MAXSGAMMO = 300		//Max 12 Gauge Shells
var/const/MAXACPAMMO = 1000		//Max .45 ACP Rounds
var/const/MAXNATOAMMO = 1000		//Max 5.56mm NatO Rounds
var/const/MAXMMRAMMO = 300		//Max 7.62x54mmR Rounds
var/const/MAX50CCAMMO = 300		//Max .50 CC Rounds
var/const/MAXROCKETAMMO = 20		//Max Rockets
var/const/MAXNADEAMMO = 30		//Max G-launcher Ammo Rounds
var/const/MAXLAMMO = 100  //Max Lightning Ammo
var/const/MAXBLAMMO = 100
var/const/MAXVMAMMO = 2000 //Max Vulcan Minigun Ammo
var/const/MAXFLAMEAMMO = 100
var/const/MAXICEAMMO = 100
var/const/MAXACIDAMMO = 100
var/const/MAXSBRAMMO = 100
var/const/MAXSBMAMMO = 800
		// ICON OVERLAYS
var/const/FLAME_ICON = 'icons/flame.dmi'	//Fire Layer
var/const/BLANK_ICON = 'icons/blank.dmi'
		// LIMITS
var/MAX_BLOOD = 0			//MAX BLOOD A TILES CAN HOLD
var/BLOODDROPRATE = 0		//BLOODS DROP RATE


var/list/character_list=list("Resident Evil 0 - Albert W."='icons/Normal/ResearcherAlbertW..dmi',\
							 "Resident Evil 0 - Billy Coen"='icons/Normal/Billy C..dmi',\
							 "Resident Evil 0 - Billy Coen (Coat&Glasses)"='icons/Normal/Billy C. 2.dmi',\
							 "Resident Evil - Rebecca Chambers"='icons/Normal/Rebbecca C..dmi',\
							 "Resident Evil - Chris Redfield"='icons/Normal/Chris R. STARS.dmi',\
							 "Resident Evil - Barry Burton"='icons/Normal/Barry B..dmi',\
							 "Resident Evil - Jill Valentine"='icons/Normal/Jill_Re1.dmi',\
							 "Resident Evil - Albert Wesker"='icons/Normal/Albert W..dmi',\
							 "Resident Evil - Richard Aiken"='icons/Normal/RichardAiken.dmi',\
							 "Resident Evil - Kennith Sullivan"='icons/Normal/KennethJ.Sullivan.dmi',\
							 "Resident Evil - Enrico Marini"='icons/Normal/EnricoMarini.dmi',\
							 "Resident Evil - Edward Dewey"='icons/Normal/EdwardDewey.dmi',\
							 "Resident Evil - Forest Speyer"='icons/Normal/ForestSpeyer.dmi',\
							 "Resident Evil 2 - Leon Kennedy"='icons/Normal/Leon K..dmi',\
							 "Resident Evil 2 - Claire Redfield"='icons/Normal/ClaireRe2.dmi',\
							 "Resident Evil 2 - Ada Wong"='icons/Normal/AdaRe2.dmi',\
							 "Resident Evil 2 - Marvin"='icons/Normal/Marvin.dmi',\
							 "Resident Evil 2 - Hunk"='icons/Normal/Hunk.dmi',\
							 "Resident Evil 2 - William Birkin"='icons/Normal/WilliamBirkin.dmi',\
							 "Resident Evil 2 - Annette Birkin"='icons/Normal/Annette B..dmi',\
							 "Resident Evil 3 - Jill Valentine"='icons/Normal/Jill V..dmi',\
							 "Resident Evil 3 - Brad Vickers"='icons/Normal/BradVickers.dmi',\
							 "Resident Evil 3 - Carlos Olivera"='icons/Normal/Carlos O..dmi',\
							 "Resident Evil 3 - Nicholai Ginvaef"='icons/Normal/NicholaiGinvaef.dmi',\
							 "Resident Evil 3 - U.B.C.S Soldier"='icons/Custom/UBCS.dmi',\
							 "Resident Evil 3.5 - Leon Kennedy"='icons/Normal/LeonK.5.dmi',\
							 "Resident Evil 4 - Leon Kennedy"='icons/Normal/Leon.2.dmi',\
							 "Resident Evil 4 - Ada Wong"='icons/Normal/Ada W..dmi',\
							 "Resident Evil 4 - Ashley Graham"='icons/Normal/Ashley G..dmi',\
							 "Resident Evil 4 - Luis Sera"='icons/Normal/LuisSera.dmi',\
							 "Resident Evil 4 - Jack Krauser"='icons/Normal/Jack_Krauser.dmi',\
							 "Resident Evil 4 - Jack Krauser (Mercinaries)"='icons/Normal/Jack_Krauser_Merc.dmi',\
							 "Resident Evil 4 - Leon Kennedy (Mercinaries)"='icons/Normal/Leon.3.dmi',\
							 "Resident Evil 4 - Ada Wong (Assignment Ada)"='icons/Normal/AdaAssignmentAda.dmi',\
							 "Resident Evil 4 - Leon Kennedy (Gangster)"='icons/Normal/Leon.Mob.dmi',\
							 "Resident Evil 5 - Chris Redfield (BSAA)"='icons/Normal/Re_5_Chris_R..dmi',\
							 "Resident Evil 5 - Jill Valentine (BSAA)"='icons/Normal/JillVBSAA.dmi',\
							 "Resident Evil 5 - Sheva Alomar"='icons/Normal/Sheva.dmi',\
							 "Resident Evil 5 - Josh Stone"='icons/Normal/JoshStone.dmi',\
							 "Resident Evil 5 - Jill Valentine (Battlesuit)"='icons/Normal/JillVBattlesuit.dmi',\
							 "Resident Evil 5 - Wesker"='icons/Normal/Re5Wesker.dmi',\
							 "Resident Evil 5 - Wesker (Trenchcoat)"='icons/Normal/Re5WeskerTrench.dmi',\
							 "Resident Evil 5 - Sheva (Folklore)"='icons/Normal/ShevaFolklore.dmi',\
							 "Resident Evil Outbreak - George Hamilton"='icons/Normal/GeorgeHamilton.dmi',\
							 "Resident Evil Outbreak - Jim Chapman"='icons/Normal/JimChapman.dmi',\
							 "Resident Evil Outbreak - Kevin Ryman"='icons/Normal/KevinRyman.dmi',\
							 "Resident Evil Outbreak - David King"='icons/Normal/DavidKing.dmi',\
							 "Resident Evil Outbreak - Mark Wilkins"='icons/Normal/Markwilkins.dmi',\
							 "Resident Evil Outbreak - Cindy Lennox"='icons/Normal/Cindy L..dmi',\
							 "Resident Evil Outbreak - Alyssa Ashcroft"='icons/Normal/AlyssaAshcroft.dmi',\
							 "Resident Evil Outbreak - Yoko Suzuki"='icons/Normal/YokoSuzuki.dmi',\
							 "Resident Evil Dead Aim - Bruce McGivern"='icons/Normal/BruceMcgivern.dmi',\
							 "Resident Evil Dead Aim - Fong Ling"='icons/Normal/FongLing.dmi',\
							 "Resident Evil Survivor - Ark Thompson"='icons/Normal/Ark T..dmi',\
							 "Resident Evil Survivor - Vincent Goldman"='icons/Normal/VincentGoldman.dmi',\
							 "Resident Evil Code Veronica - Chris Redfield"='icons/Normal/Chris R..dmi',\
							 "Resident Evil Code Veronica - Claire Redfield"='icons/Normal/Claire R..dmi',\
							 "Resident Evil Code Veronica - Steve Burnside"='icons/Normal/SteveBurnside2.dmi',\
							 "Resident Evil Code Veronica - Albert Wesker"='icons/Normal/WeskerCV.dmi',\
							 "Resident Evil Code Veronica - Alfred Ashford"='icons/Normal/AlfredAshford.dmi',\
							 "Resident Evil Code Veronica - Alexia Ashford"='icons/Normal/AlexiaAshford.dmi',\
							 "Resident Evil Code Veronica X - Steve Burnside"='icons/Normal/SteveBurnside2.dmi',\
							 "Resident Evil Umbrella Chronicles - Sergei Vladimir"='icons/Normal/SergeiVladimir.dmi',\
							 "Resident Evil Darkside Chronicles - Jack Krauser"='icons/Normal/Jack_Krauser_Darkside.dmi',\
							 "Resident Evil Darkside Chronicles - Leon Kennedy"='icons/Normal/LeonOperationJavier.dmi',\
							 "Resident Evil Darkside Chronicles - Javier Hidalgo"='icons/Normal/JavierHidalgo.dmi',\
							 "Resident Evil Degeneration - Claire Redfield"='icons/Normal/Claire R. Degeneration.dmi',\
							 "Resident Evil Degeneration - Curtis Miller"='icons/Normal/CurtisMiller.dmi',\
							 "Resident Evil Revelations - Chris Redfield"='icons/Normal/ChrisRedfieldBSAA.dmi',\
							 "Resident Evil - U.S.S Soldier"='icons/Custom/Umbrella.dmi',\
							 "Resident Evil - R.P.D Female"='icons/Normal/RPD female.dmi',\
							 "Resident Evil - R.P.D Male"='icons/Normal/RPD male.dmi',\
							 "Resident Evil - R.F.D Firefighter"='icons/Custom/FireFighter.dmi',\
							 "Resident Evil - S.P.F Black"='icons/Custom/SPF 1.dmi',\
							 "Resident Evil - S.P.F Blue"='icons/Custom/SPF 2.dmi',\
							 "Silent Hill - Harry Mason"='icons/Custom/Harry Mason.dmi',\
							 "Silent Hill 2 - James Sunderland"='icons/Custom/James Sunderland.dmi',\
							 "Silent Hill 3 - Heather Mason"='icons/Custom/Heather Mason.dmi',\
							 "Silent Hill Homecoming - Alex Shepherd"='icons/Custom/Alex Shepherd.dmi',\
							 "House of The Dead - G"='icons/Custom/G.dmi',\
							 "Left 4 Dead - Bill"='icons/Custom/L4D_Bill.dmi',\
							 "Left 4 Dead - Francis"='icons/Custom/L4D_Francis.dmi',\
							 "Left 4 Dead - Louis"='icons/Custom/L4D_Louis.dmi',\
							 "Left 4 Dead - Zoey"='icons/Custom/L4D_Zoey.dmi',\
							 "Alan Wake - Alan Wake"='icons/Custom/Alan Wake.dmi')

var/list/funcharacter_list=list("Iron Man - Iron Man"='icons/Custom/IronMan.dmi',\
							 "Starship Troopers - Starship Trooper"='icons/Custom/Starship Trooper.dmi',\
							 "Travis Barker"='icons/Custom/Travis Barker.dmi',\
							 "Saw - Jigsaw"='icons/Custom/Jigsaw.dmi',\
							 "Medeval Knight"='icons/Custom/Paladin.dmi',\
							 "Halo - Master Chief"='icons/Custom/HALO.dmi',\
							 "Oxanna"='icons/Custom/Oxanna.dmi',\
							 "RamRod"='icons/Custom/ramm (2).dmi',\
							 "Command & Conquer - The Black Hand"='icons/Custom/Black Hand.dmi',\
							 "Command & Conquer - Kane"='icons/Custom/KaneTD.dmi',\
							 "Command & Conquer - Nod Commando"='icons/Custom/Nod_Commando.dmi',\
							 "Command & Conquer - Nod Soldier"='icons/Custom/nodsoldier.dmi',\
							 "Command & Conquer - Nod Squad Leader"='icons/Custom/nodsgt.dmi',\
							 "Metroid Fusion - Samus"='icons/Custom/Fusion_Samus.dmi',\
							 "Metal Gear Solid - Solid Snake"='icons/Custom/Solid Snake.dmi',\
							 "Star Wars - Clone Trooper"='icons/Custom/Clone_Trooper.dmi',\
							 "Star Wars - Clone Commando Sev"='icons/Custom/SevClone_Trooper.dmi',\
							 "Star Wars - Clone Commando"='icons/Custom/Clone_Commando.dmi',\
							 "Star Wars - Clone Commando Boss"='icons/Custom/Clone_CommandoBoss.dmi',\
							 "Star Wars - Clone Commando Fixer"='icons/Custom/Clone_CommandoFixer.dmi',\
							 "Star Wars - Clone Commando Scorch"='icons/Custom/Clone_CommandoScorch.dmi',\
							 "ViVi"='icons/Custom/Vivi.dmi',\
							 "Special Ops"='icons/Custom/Specops.dmi',\
							 "Commando"='icons/Custom/Commando.dmi',\
							 "Swat"='icons/Custom/Swat.dmi',\
							 "Army"='icons/Custom/Army3.dmi',\
							 "Call Of Duty 4 - Marines"='icons/Custom/Army.dmi',\
							 "Military (Winter Camo)"='icons/Custom/Army Winter.dmi',\
							 "Mercenary"='icons/Custom/merc(male).dmi',\
							 "SMultra"='icons/Custom/SMultra.dmi',\
							 "Mercenary Female"='icons/Custom/mercie.dmi',\
							 "Travis Barker"='icons/Custom/Travis Barker.dmi',\
							 "Honar Guard"='icons/Custom/HonarGuard.dmi')

var/list/adminc=list("Kayla"='icons/Normal/KaylaChan.dmi',\
					"Corey Uchima"='icons/Custom/CoreyUchima1.dmi',\
					"Helen Mendez"='icons/Custom/HelenMendez.dmi',\
					"Slaught"='icons/Custom/slaught.dmi',\
					"Richy221"='icons/Custom/Richy221.dmi',\
					"Shirorimaru"='icons/Custom/Shirorimaru.dmi',\
					"Ss4gogeta0"='icons/Custom/Jordan harris.dmi')



var/list/killrank_map_list=list("Airport",\
								"Alternate Midwich Elementary School",\
								"Ambush",\
								"City",\
								"Desert Base",\
								"Fortress",\
								"Fortress 2",\
								"Forest Outpost",\
								"Forest Outpost(2)",\
								"House",\
								"Mall",\
								"Mainstreet",\
								"Midwich Elementary School.dmm",\
								"R.P.D Station",\
								"School",\
								"Snowy Outpost",\
								"Townside",\
								"Umbrella Base",\
								"Umbrella Research Factory",\
								"Green Valley",\
								"Island of DM",\
								"A Ruined Village",\
								"A.E.B Complex",\
								"Abandoned Hospital Flashback",\
								"Apple Inn",\
								"Blood Beach",\
								"Bridges To Hell",\
								"Counter Strike",\
								"Death Trap",\
								"Desert Station",\
								"Docks",\
								"Main Commando Base",\
								"Old Army Base",\
								"Outbreak",\
								"Raccoon Hospital",\
								"Underground Facility",\
								"Utah Facility",\
								"Zanzibar",\
								"Residence",\
								"Spencer Estate",\
								"Subway",\
								"Swamp",\
								"The Warehouse",\
								"Umbrella Storage Facility",\
								"Hells Furnace",\
								"Extinction",\
								"Coliseum",\
								"Facility",\
								"Abandoned Gardens",\
								"Abandoned Hospital",\
								"Airport Nighttime",\
								"BoatYard",\
								"Capitol Streets",\
								"Chinatown Wars",\
								"Nazi Zombies",\
								"Ecliptic Express",\
								"Lake Hamilton",\
								"Mansion",\
								"Raccoon Bridge",\
								"Raccoon Bridge2",\
								"Raccoon Bridge2",\
								"Raccoon Cemetary",\
								"School Blackout",\
								"Theater",\
								"Underground Coal Mines",\
								"Woodrow Wilson School",\
								"Forest Base",\
								"Raccoon Highway",\
								"Raccoon University",\
								"Raccoon City Mansion",\
								"Shattered Church Hall",\
								"Alien Vs Pretador",\
								"Blood Gulch",\
								"Mall 2",\
								"ShipYard",\
								"Seedy Bar BETAA",\
								"Railway Convoy",\
								"R.P.D Station Mr.X Stalker Mode",\
								"Outbreak Hits Subway System",\
								"Oil Refinery.dmm",\
								"Motel.dmm",\
								"Last Chaos",\
								"Frozen Graveyard",\
								"Kijuju",\
								"Helms Deep",\
								"Fortress Nightime",\
								"Apartment",\
								"Fortress 3",\
								"Factory",\
								"Extinction 2",\
								"Every Man For Himself",\
								"Epidemic",\
								"City Daytime",\
								"Caliban Cove",\
								"Beach",\
								"Battle On The River",\
								"Arklay Labs",\
								"B.O.W. Testing Grounds",\
								"Arklay Mansion",\
								"Abandoned Store",\
								"Warehouse",\
								"XXX Fortress",\
								"Underground",\
								"Tundra",\
								"Tricell",\
								"Townside Elimination",\
								"Tower",\
								"Tat Trail",\
								"Targeting Practice",\
								"Snowy Fortress",\
								"Arklay_Labs ss4 edit.dmm",\
								"Apple Inn ss4 edit.dmm",\
								"Arklay_Mansion ss4 edit.dmm",\
								"EclipticExpress ss4 edit.dmm",\
								"Mall2 ss4 edit.dmm",\
								"Motel ss4 edit.dmm",\
								"Outbreak ss4 edit.dmm",\
								"Outbreak_Hits_Subway_System ss4 edit.dmm",\
								"Desperate Times.dmm",\
								"Small Town Night Ss4.dmm")

var/list/map_list=list("1"='mapys/Airport.dmm',\
						"2"='mapys/Ambush.dmm',\
						"3"='mapys/City.dmm',\
						"4"='mapys/Desert Base.dmm',\
						"5"='mapys/Fortress.dmm',\
						"6"='mapys/Fortress 2.dmm',\
						"7"='mapys/Forest Outpost.dmm',\
						"8"='mapys/Forest Outpost(2).dmm',\
						"9"='mapys/House.dmm',\
						"10"='mapys/Mall.dmm',\
						"11"='mapys/Mainstreet.dmm',\
						"12"='mapys/R.P.D Station.dmm',\
						"13"='mapys/School.dmm',\
						"14"='mapys/Snowy Outpost.dmm',\
						"15"='mapys/Townside.dmm',\
						"16"='mapys/Umbrella Base.dmm',\
						"17"='mapys/Umbrella Research Factory.dmm',\
						"18"='mapys/Green-Valley.dmm',\
						"19"='mapys/Island of DM.dmm',\
						"20"='mapys/A Ruined village.dmm',\
						"21"='mapys/A.E.B Complex.dmm',\
						"22"='mapys/Abandoned_Hospital_Flashback.dmm',\
						"23"='mapys/Apple Inn.dmm',\
						"24"='mapys/Bloody Beach.dmm',\
						"25"='mapys/Bridges To Hell.dmm',\
						"26"='mapys/Counter Strike.dmm',\
						"27"='mapys/Death Trap.dmm',\
						"28"='mapys/Desert Station.dmm',\
						"29"='mapys/Docks.dmm',\
						"30"='mapys/Main Commando Base.dmm',\
						"31"='mapys/Old Army Base.dmm',\
						"32"='mapys/Outbreak.dmm',\
						"33"='mapys/Raccoon Hospital.dmm',\
						"34"='mapys/Underground Base.dmm',\
						"35"='mapys/Utah_Facility.dmm',\
						"36"='mapys/Zanzibar.dmm',\
						"37"='mapys/Residence.dmm',\
						"38"='mapys/Spencer_Estate.dmm',\
						"39"='mapys/Subway.dmm',\
						"40"='mapys/Swamp.dmm',\
						"41"='mapys/The Warehouse.dmm',\
						"42"='mapys/Umbrella_Storage_Facility.dmm',\
						"43"='mapys/Hells Furnace.dmm',\
						"44"='mapys/Extinction.dmm',\
						"45"='mapys/Coliseum.dmm',\
						"46"='mapys/Facility.dmm',\
						"47"='mapys/AbandonedGardens.dmm',\
						"48"='mapys/AbandonedHospital.dmm',\
						"49"='mapys/AirportNightime.dmm',\
						"50"='mapys/BoatYard.dmm',\
						"51"='mapys/CapitolStreets.dmm',\
						"52"='mapys/Chinatownwars.dmm',\
						"53"='mapys/Nazi Zombies.dmm',\
						"54"='mapys/EclipticExpress.dmm',\
						"55"='mapys/LakeHamilton.dmm',\
						"56"='mapys/Mansion.dmm',\
						"57"='mapys/RaccoonBridge.dmm',\
						"58"='mapys/RaccoonBridge2.dmm',\
						"59"='mapys/RaccoonBridge2.dmm',\
						"60"='mapys/RaccoonCemetary.dmm',\
						"61"='mapys/SchoolBlackout.dmm',\
						"62"='mapys/Theater.dmm',\
						"63"='mapys/UndergroundCoalMines.dmm',\
						"64"='mapys/WoodrowWilsonSchool.dmm',\
						"65"='mapys/ForestBase.dmm',\
						"66"='mapys/RaccoonHighway.dmm',\
						"67"='mapys/RaccoonUniversity.dmm',\
						"68"='mapys/RaccoonCityMansion.dmm',\
						"69"='mapys/ShatteredChurchHall.dmm',\
						"70"='mapys/AlienvsPretador.dmm',\
						"71"='mapys/BloodGulch.dmm',\
						"72"='mapys/Mall2.dmm',\
						"73"='mapys/ShipYard.dmm',\
						"74"='mapys/Seedy_Bar_BETAA.dmm',\
						"75"='mapys/Railway_Convoy.dmm',\
						"76"='mapys/R.P.D_Station_Mr.X_Stalker_Mode.dmm',\
						"77"='mapys/Outbreak_Hits_Subway_System.dmm',\
						"78"='mapys/Oil Refinery.dmm',\
						"79"='mapys/Motel.dmm',\
						"80"='mapys/Last_Chaos.dmm',\
						"81"='mapys/Frozen_Graveyard.dmm',\
						"82"='mapys/Kijuju.dmm',\
						"83"='mapys/Helms Deep.dmm',\
						"84"='mapys/Fortress Nightime.dmm',\
						"85"='mapys/Apartment.dmm',\
						"86"='mapys/Fortress 3.dmm',\
						"87"='mapys/Factory.dmm',\
						"88"='mapys/Extinction 2.dmm',\
						"89"='mapys/Every_Man_For_Himself.dmm',\
						"90"='mapys/Epidemic.dmm',\
						"91"='mapys/City Daytime.dmm',\
						"92"='mapys/Caliban Cove.dmm',\
						"93"='mapys/Beach.dmm',\
						"94"='mapys/Battle_On_The_River.dmm',\
						"95"='mapys/Arklay_Labs.dmm',\
						"96"='mapys/B.O.W._Testing_Grounds.dmm',\
						"97"='mapys/Arklay_Mansion.dmm',\
						"98"='mapys/Abandoned_Store.dmm',\
						"99"='mapys/Warehouse.dmm',\
						"100"='mapys/XXX_Fortress.dmm',\
						"101"='mapys/Underground.dmm',\
						"102"='mapys/Tundra.dmm',\
						"103"='mapys/Tricell.dmm',\
						"104"='mapys/Townside_Elimination.dmm',\
						"105"='mapys/Tower.dmm',\
						"106"='mapys/Tat Trail.dmm',\
						"107"='mapys/Small Town Night Ss4.dmm',\
						"108"='mapys/Snowy_Fortress.dmm',\
						"109"='mapys/Shopping Multiplex.dmm',\
						"110"='mapys/Subway ss4 edit.dmm',\
						"111"='mapys/R.P.D Station Ss4 Edit.dmm',\
						"112"='mapys/Raccoon Hospital ss4 edit.dmm',\
						"113"='mapys/RaccoonUniversity ss4 edit.dmm',\
						"114"='mapys/Outbreak ss4 edit.dmm',\
						"115"='mapys/Mall2 ss4 edit.dmm',\
						"116"='mapys/Motel ss4 edit.dmm',\
						"117"='mapys/EclipticExpress ss4 edit.dmm',\
						"118"='mapys/Arklay_Mansion ss4 edit.dmm',\
						"119"='mapys/Arklay_Labs ss4 edit.dmm',\
						"120"='mapys/Apple Inn ss4 edit.dmm',\
						"121"='mapys/Alternate Midwich Elementary School.dmm',\
						"122"='mapys/Midwich Elementary School.dmm',\
						"123"='mapys/Desperate Times.dmm')

mob/player/client
	Login()
		..()
		var/list/tscreen = new/list()
		for(var/turf/Locations/Title/L in world)
			tscreen += L
		src.loc=pick(tscreen)
		while(!src.x || !src.y || !src.z)
			src.loc = pick(tscreen)
		src.load_game()
		if(wpwipe == 1)
			if(src.pwiped == 1)goto Next
			World_Pwipe(src)
		else
			src.pwiped = 0

		Next
		src.Check_Admin()
		if(src.kname == null)
			src.kname = src.key
		if(src.GM_Level > 2)
			switch(alert("Do you wish to Announce your arrival to the World?","Welcome to BioHazard","Yes","No"))
				if("Yes")
					world << "<font color=[FIRSTCOLOR]><b>- <font color=green>Samantha<font color=null>:</b> \red{[src.title] - GM Lvl [src.GM_Level]\red} <font color = #00008B>[src.kname] <font color=null>has joined us."
		else
			world << "<font color=[FIRSTCOLOR]><b>- <font color=green>Samantha<font color=null>: </b><font color=#00008B>[src.kname] <font color=null>has joined us."
		find(src)
		src<<browse(help)
		src<<browse(motd,"window=Motd;size=340x420;can_close=1;can_resize=1;can_minimize=1")
		src<<sound(MUSIC_TITLE_BIOHAZARD,1,volume=90)
		src.verbs-=/mob/player/client/verb/Suicide
		sleep(25)
		src<<sound(null)
		if(src.music)src<<sound(pick(rand_title_music),1,volume=70)
		if(GameOn==2)
			if(!lj||latejoiner_list.Find("[src.key]"))
				src.verbs-=/mob/player/client/verb/Join_game
			src.verbs+=/mob/Ogame/verb/Observe
			info(null,list(src),"*<b><font color=#00008B> Game is in progress. *")
		add_letter_hud("Infection:",1,0,12,0,"Infection")
		add_letter_hud("Kills:",1,2,12,-15,"Kill")
		add_letter_hud("Cash:",1,2,12,-30,"Cash")
		add_letter_hud("Chamber:",1,2,10,19,"Clip")
		add_letter_hud("Chamber:",1,2,10,4,"Clip2")
		add_hud()
		new/obj/huds/affected/invbutton(null,src)
		var/obj/huds/affected/avatar/A = new(null,src)
		var/obj/huds/affected/life_span/A2 = new(null,src)
		src.AV_Icon = A
		src.LS_Icon = A2
		spawn()src.screen_update()
	//	spawn()src.Check_Guns()
	Logout()
		if(src.gamein)
			src.gamein=null
			check_logr("[src.team]")
		if(remember_list.Find("[src.key]"))remember_list-="[src.key]"
		src.save_game()
		src.savenload_icon(1)
		..()
		info(null,world,"<b><font color=[SECCOLOR]>[src] has left us.")
		del(src)
/*	proc/Check_Guns(var/i = 0)
		var/Wiper = 0
		var/obj/Pickup/Guns/AGUN = null
		for(var/obj/Pickup/Guns/G in src.contents)
			if(G)
				if(istype(G,/obj/Pickup/Guns/SB))continue
				if(istype(G,/obj/Pickup/Guns/Minigun))continue
				if(istype(G,/obj/Pickup/Guns/M4203))continue
				if(istype(G,/obj/Pickup/Guns/M60))continue
				if(istype(G,/obj/Pickup/Guns/M249))continue
				AGUN = G
				if(length(G.upgrade_fr) >= G.firerate_level)
					if(G.firerate!=G.upgrade_fr[G.firerate_level]){Wiper = 1;break}
				else {Wiper = 1;break}

				if(length(G.upgrade_fp) >= G.gunpower_level)
					if(G.fire_power!=G.upgrade_fp[G.gunpower_level]){Wiper = 1;break}
				else {Wiper = 1;break}

				if(length(G.upgrade_rs) >= G.reloadtime_level)
					if(G.reload_time!=G.upgrade_rs[G.reloadtime_level]){Wiper = 1;break}
				else {Wiper = 1;break}

				if(length(G.upgrade_mc) >= G.clip_level)
					if(G.mclip!=G.upgrade_mc[G.clip_level]){Wiper = 1;break}
				else {Wiper = 1;break}
		if(Wiper)
			if(!i)src<<"You have been detected with a weapon with stats not equal to the levels it is with, this is possibly due to an update. If there were no updates recently, or this is hapening far too often, please report what weapons you had to Ss4gogeta0 or TheLegend12, and they will check the Guns stats so to be sure. We are sorry for this inconvinience, but the gun has been deleted."
			del(AGUN)
			src.Check_Guns(1)*/


mob/player/client/Stat()
	..()
	if(src.statgamep)
		statpanel("Game Info")
		stat("Auto-Host:","[ahostm]")
		stat("Late Joiners:","[latejm]")
		stat("Player Zombies:","[pzm]")
		stat("Terrain Destruction:","[tddm]")
		stat("--------","")
		stat("Difficulty:","[Difficulty]")
		stat("Map:","[current_map]")
		stat("Status:","[game_status]")
		stat("Game Mode:","[gamemode]")
		if(gamemode == "Protect The Teammate")
			if(protect)stat("Protect:","[protect]")
			else stat("Protect:","Unknown")
		stat("--------","")
		stat("Active Zombies:","[tzombies/zombies*100]%")
		stat("Lickers:","[tlickers/lickers*100]%")
		stat("Wolves:","[twolves/wolves*100]%")
		stat("Hunters:","[thunters/hunters*100]%")
		stat("Crimsons:","[tcrimsons/crimsons*100]%")
		stat("Spiders:","[tspiders/spiders*100]%")
		stat("Cerberus:","[tcerberuss/cerberuss*100]%")
		stat("--------","")
		if(gamemode == "Team Survival")
			stat("Red Kills:","[redkills/maxzombies*100]%")
			stat("Blue Kills:","[bluekills/maxzombies*100]%")
		else stat("Zombies Killed:","[killed/maxzombies*100]%")
		statpanel("Server Info")
		stat("World Host:", "24/7 Shell Server")
		stat("Shell Host:", "http://DBZenHosting.com")
		stat("--------","")
		stat("Game Version:", "[Version]")//Version Name
		stat("--------","")
		stat("Usage:", "[world.cpu]%")//CPU usage
		stat("--------","")
		stat("World Address:", "[world.address]:[world.port]")//host full addREIss
		stat("--------","")
		stat("World System:", "[world.system_type]")//Hosts Windows/Linux operating system.
		stat("--------","")
		stat("World Uptime:",Time())//Display the time the world has been running
		sleep(1)
	if(!src.gamein)
		statpanel("Status")
		stat("Cash:","[src.cash]$")
		stat("Level:","[src.level]")
		stat("Exp:","[src.exp]/[src.expn]")
		stat("Kills Last Round:","[src.lkills]")
	if(src.gamein && !GameOver)
		statpanel("Status")
		stat("Condition:","[src.lastvital]")
		stat("Infection:","[src.infection]%")
		stat("--------","")
		stat("Perk Life:","[src.perk1]")
		stat("Perk Kills:","[src.perk2]")
		stat("Perk Ability:","[src.perk3]")
		stat("--------","")
		stat("Kills:","[src.kills]")
		stat("Cash:","[src.cash]$")
		stat("Level:","[src.level]")
		stat("Exp:","[src.exp]/[src.expn]")
		stat("--------","")
		stat("Special:","[src.special]")
		stat("Grenades:","[src.grenade]/[src.ammolimits["Grenade"]]")
		stat("Mines:","[src.mine]/[src.ammolimits["Land Mine"]]")
		if(src.driver)
			stat("------Vehicle------")
			stat("Health:","[src.driver.health]/[src.driver.maxhealth]")
			stat("Gas:","[src.driver.gas]/[src.driver.maxgas]")
			stat("Driver Seat:","-[src]-")
			if(src.driver.topright.topright)stat("TopR Seat:","-[src.driver.topright.topright]-")
			else stat("TopR Seat:","-None-")
			if(src.driver.bottomleft.bottomleft)stat("BotL Seat:","-[src.driver.bottomleft.bottomleft]-")
			else stat("BotL Seat:","-None-")
			if(src.driver.bottomright.bottomright)stat("BotR Seat:","-[src.driver.bottomright.bottomright]-")
			else stat("BotR Seat:","-None-")
		else if(src.incar)
			stat("------Vehicle------")
			stat("Health:","[src.incar.health]/[src.incar.maxhealth]")
			stat("Gas:","[src.incar.gas]/[src.incar.maxgas]")
			if(src.incar.driver)stat("Driver Seat:","-[src.incar.driver]-")
			else stat("Driver Seat:","-None-")
			if(src.incar.topright.topright)stat("TopR Seat:","-[src.incar.topright.topright]-")
			else stat("TopR Seat:","-None-")
			if(src.driver.bottomleft.bottomleft)stat("BotL Seat:","-[src.driver.bottomleft.bottomleft]-")
			else stat("BotL Seat:","-None-")
			if(src.driver.bottomright.bottomright)stat("BotR Seat:","-[src.driver.bottomright.bottomright]-")
			else stat("BotR Seat:","-None-")
		if(src.weapon && src.weapon2)
			stat("------Dual [src.weapon.name]'s------")
			stat("Ammo:","[src.weapon.ammo]/[src.weapon.maxammo+src.ammoadd]")
			stat("Ammo Require:","[src.weapon.ammo_type]")
		else if(src.weapon)
			stat("------[src.weapon.name]------")
			stat("Ammo:","[src.weapon.ammo]/[src.weapon.maxammo+src.ammoadd]")
			stat("Ammo Require:","[src.weapon.ammo_type]")
		if(src.statitem)statpanel("Inventory")
		stat("------Inventory------")
		stat(src.contents)
		stat("[src.items]/[src.maxitems]")

mob/var/statgamep=1
mob/var/statitem=0

var/ahostm="Off"
var/latejm="Off"
var/pzm="Off"
var/tddm="Off"
var/game_status="Starting"
