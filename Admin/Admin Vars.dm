//-- Enforcer --
var/const/L1_GM1 =""
var/const/L1_GM2 =""
var/const/L1_GM3 =""
var/const/L1_GM4 =""
var/const/L1_GM5 =""

//-- Low --
var/const/L2_GM1 = "Kain_Bahamut"
var/const/L2_GM2 = ""
var/const/L2_GM3 = ""
var/const/L2_GM4 = ""
var/const/L2_GM5 = ""

//-- Medium --
var/const/L3_GM1 = ""
var/const/L3_GM2 = "WaterDude"
var/const/L3_GM3 = "Lightning Dragons"
var/const/L3_GM4 = "TheMisfits"
var/const/L3_GM5 = ""

//-- High --
var/const/L4_GM1 = ""
var/const/L4_GM2 = ""
var/const/L4_GM3 = "Gotrax"
var/const/L4_GM4 = "NUMBZERO"
var/const/L4_GM5 = "LEON773"

//-- Master --
var/const/L5_GM1 = "flippy of the dead"
var/const/L5_GM2 = "mav472"
var/const/L5_GM3 = "Supertino"
var/const/L5_GM4 = "Lestat"

//-- Elite --
var/const/L6_GM1 = "froglane"
var/const/L6_GM2 = "Kenshin 12"
var/const/L6_GM3 = "Kozuma3"
var/const/L6_GM4 = "Richy221"

//-- Head --

var/const/L7_GM1 = "TomEvil"
var/const/L7_GM2 = "Rushnut"

//-- Co-Owner --
var/const/L8_GM1 = "Jokers1424"
var/const/L8_GM2 = "TheLegend12"
var/const/L8_GM3 = ""

//-- Owner --
var/const/L9_GM1 = "LSSJ Chris"
var/const/L9_GM2 = "Ss4gogeta0"
var/const/L9_GM3 = "DarkerEmerald"


mob/var/GM_Level = 0
mob/var/GMLock = 0

proc/GMMessage(MSG)
	for(var/mob/player/client/C)
		if(C.GM_Level >= 2)
			if(C.GMLock == 1)return
			C << "\red Admin Info: \black [MSG]"

proc/GMChat(MSG)
	for(var/mob/player/client/C)
		if(C.GM_Level >= 2)
			if(C.GMLock == 1)return
			C << "\red (Admin Chat) [usr]: \black [MSG]"

mob/proc/GMLockCheck()
	if(usr.GMLock==1)
		return 1
	return 0

mob/proc/Remove_GM()
	src.verbs -= typesof(/mob/Admin/verb)
	src.verbs -= typesof(/mob/Admin/verb)
	src.verbs -= typesof(/mob/Admin/verb)



var/tmp
	rebooting = 0
	shutting_down = 0
	shutdown_time = 0

proc
	worldsave()
		var/savefile/World = new("save/world.sav")
		World["MuteList"]<<MuteList
		World["IPMuteList"]<<IPMuteList
		World["BanList"]<<BanList
		World["IPBanList"]<<IPBanList
		World["Enforcer"]<<Enforcer
		World["LowAdmin"]<<LowAdmin
		World["MediumAdmin"]<<MediumAdmin
		World["HighAdmin"]<<HighAdmin
		World["MasterAdmin"]<<MasterAdmin
		World["EliteAdmin"]<<EliteAdmin
		World["HeadAdmin"]<<HeadAdmin
		//World["**CHECK**"]<<cheat_html
		World["mp"]<<maxpeople
		World["ah"]<<autoh
		World["motd"]<<motdmessage
		World["IC"]<<iconnection
		World["wpwipe"]<<wpwipe
	worldload()
		if(fexists("save/world.sav"))
			var/savefile/World = new("save/world.sav")
			if(World["MuteList"])World["MuteList"]>>MuteList
			if(World["IPMuteList"])World["IPMuteList"]>>IPMuteList
			if(World["BanList"])World["BanList"]>>BanList
			if(World["IPBanList"])World["IPBanList"]>>IPBanList
			if(World["Enforcer"])World["Enforcer"]>>Enforcer
			if(World["LowAdmin"])World["LowAdmin"]>>LowAdmin
			if(World["MediumAdmin"])World["MediumAdmin"]>>MediumAdmin
			if(World["HighAdmin"])World["HighAdmin"]>>HighAdmin
			if(World["MasterAdmin"])World["MasterAdmin"]>>MasterAdmin
			if(World["EliteAdmin"])World["EliteAdmin"]>>EliteAdmin
			if(World["HeadAdmin"])World["HeadAdmin"]>>HeadAdmin
			World["wpwipe"]>>wpwipe
			//if(World["**CHECK**"])World["**CHECK**"]>>cheat_html
			World["mp"]>>maxpeople
			World["ah"]>>autoh
			World["motd"]>>motdmessage
			World["IC"]>>iconnection
			motd={"
				<html>
				<title>Motd</title>
				<body>
				<STYLE>BODY{background-color: black; color:white}</STYLE>
				<table cellpadding="0" cellspacing="0" border="0" align="center">
				<td>
				<center><u><font size=4><font color=green>BioHazard</center></u></font></font size><p>

				[motdmessage]<p>
				</td>
				</table>
				</body>
				</html>
				"}
	duration(ticks,flag)
		if(!ticks) return 0
		if(!flag) flag="WDHMS"
		var/duration
		if(findtext(flag,"W")&&(ticks/6048000)>=1) //6048000 = 1 week
			var/W = round(ticks/6048000)
			ticks-=(W*6048000)
			if(W>1) duration+="[W] weeks "
			else duration+="[W] week "
		if(findtext(flag,"D")&&(ticks/864000)>=1) //864000 = 1 day
			var/D = round(ticks/864000)
			ticks-=(D*864000)
			if(D>1) duration+="[D] days "
			else duration+="[D] day "
		if(findtext(flag,"H")&&(ticks/36000)>=1) //36000 = 1 hour
			var/H = round(ticks/36000)
			ticks-=(H*36000)
			if(H>1) duration+="[H] hours "
			else duration+="[H] hour "
		if(findtext(flag,"M")&&(ticks/600)>=1) //600 = 1 minute
			var/M = round(ticks/600)
			ticks-=(M*600)
			if(M>1) duration+="[M] minutes "
			else duration+="[M] minute "
		if(findtext(flag,"S")&&(ticks/10)>=1) //10 = 1 second
			var/S = round(ticks/10)
			ticks-=(S*10)
			if(S>1) duration+="[S] seconds "
			else duration+="[S] second "
		if(findtext(flag,"T")&&(ticks)>=1) duration+="[ticks] ms" //1 = 1 ticks (ms)
		return duration