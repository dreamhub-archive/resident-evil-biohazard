mob
	verb
		Say(msg as text)
			set category = "Commands"
			world << "<font color=[usr.name_color]><font size=3>- {Lvl: [usr.level]}<font color=[usr.prefix_color]>{[usr.prefix]}</font color>[usr.kname] says: <tt>[msg]</tt>"