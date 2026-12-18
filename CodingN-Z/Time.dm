proc/Time()
	var/hours = 0;var/minutes = 0;var/seconds = 0;var/temp
	temp = world.time-50
	seconds = round(temp/10)
	while(seconds >= 60)
		seconds -= 60
		++minutes
	while(minutes >= 60)
		minutes -= 60
		++hours
	if(minutes < 10)
		minutes = num2text(minutes)
		minutes = "0[minutes]"
	if(seconds < 10)
		seconds = num2text(seconds)
		seconds = "0[seconds]"
	return "[hours] hrs:[minutes] min(s):[seconds] secs"