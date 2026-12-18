mob/player/client/proc/Check_Admin()
	if(key == L1_GM1 || key == L1_GM2 || key == L1_GM3 || key == L1_GM4 || key == L1_GM5 || Enforcer.Find(usr.key))
		GM_Level = 1
		title = "<font color = #800080>Enforcer"
		Apply_GM()

	if(!src.client.address||src.client.address==world.address)
		Host="[src.key]"
		updates()
		src.verbs+=typesof(/mob/Host/verb/)
		src.GM_Level=2
		src.title="\red Host"
		src.verbs-=/mob/Host/verb/Game_Start
		src.verbs-=/mob/Host/verb/Spawn_Boss
		if(!autoh && !GameOn)
			var/option=get_settings(src)
			src<<browse(option,"window=Options;size=540x550;can_close=0;can_resize=1;can_minimize=1")

	if(key == L2_GM1 || key == L2_GM2 || key == L2_GM3 || key == L2_GM4 || key == L2_GM5 || LowAdmin.Find(usr.key))
		GM_Level = 3
		title = "<font color = #00ff00>Low Admin"
		Apply_GM()
	if(key == L3_GM1 || key == L3_GM2 || key == L3_GM3 || key == L3_GM4 || key == L3_GM5 || MediumAdmin.Find(usr.key))
		GM_Level = 4
		title = "\blue Medium Admin"
		Apply_GM()
	if(key == L4_GM1 || key == L4_GM2 || key == L4_GM3 || key == L4_GM4 || key == L4_GM5 || HighAdmin.Find(usr.key))
		GM_Level = 5
		title = "\red High Admin"
		Apply_GM()
	if(key == L5_GM1 || key == L5_GM2 || key == L5_GM3 || key == L5_GM4 || MasterAdmin.Find(usr.key))
		GM_Level = 6
		title = "<font color = #FFAE00>Master Admin"
		Apply_GM()
	if(key == L6_GM1 || key == L6_GM2 || key == L6_GM3 || key == L6_GM4 || EliteAdmin.Find(usr.key))
		GM_Level = 7
		title = "<font color = #00fa9a>Elite Admin"
		Apply_GM()
	if(key == L7_GM1 || key == L7_GM2 || HeadAdmin.Find(usr.key))
		GM_Level = 8
		title = "<font color = blue>Head Admin"
		Apply_GM()
	if(key == L8_GM1 || key == L8_GM2 || key == L8_GM3)
		GM_Level = 9
		title = "<font color = #ffa500>Co-Owner"
		Apply_GM()
	if(key == L9_GM1 || key == L9_GM2 || key == L9_GM3)
		GM_Level = 10
		title = "<font color = #4682b4>Game Owner"
		Apply_GM()