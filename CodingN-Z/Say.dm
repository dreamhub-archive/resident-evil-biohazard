mob/player/client/verb
	say(var/text as text)
		set category = "Commands"
		set name = "Say"
		set desc = "Sends a global message."
		if(!text)return
		if(global.chat == 0)
			src << "World Chat is disabled!"
			return
		if(src.key in MuteList)
			src << "You are muted!"
			return
		if(src.client.address in IPMuteList)
			src << "You are muted!"
			return
		if(src.GM_Level >= 1)
			world<< "<IMG CLASS=icon SRC=\ref[src.ini_icon] ICONSTATE='normal'><font color = [src.chat_color]>{Lvl: [src.level]}{[src.title]<font color = [src.chat_color]>}{<font color = [src.prefix_color]>[src.prefix]<font color = [src.chat_color]>}<font color = [src.name_color]> [src.kname]:<font color = [src.chat_color]> [text]"
		else
			world<< "<IMG CLASS=icon SRC=\ref[src.ini_icon] ICONSTATE='normal'><font color = [src.chat_color]>{Lvl: [src.level]}{<font color = [src.prefix_color]>[src.prefix]<font color = [src.chat_color]>}<font color = [src.name_color]> [src.kname]:<font color = [src.chat_color]> [text]"
