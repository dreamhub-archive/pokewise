mob/player/layer=40
atom/movable/animate_movement=FORWARD_STEPS
client/control_freak=CONTROL_FREAK_ALL

world
	map_format=TOPDOWN_MAP
	loop_checks=0
	movement_mode=TILE_MOVEMENT_MODE
	fps=50
	//view="43x25"
	name="Poke Wise Brasil"
	hub="Klogaum.nw"
	hub_password="senha99333"
	mob=/mob/player
	icon_size=16

	New()
		..()
		log=file("Save/erro.txt")

	Del()
		for(var/mob/M)if(M.client)winset(M,null,"command=.quit")
		sleep(4)
		..()

turf
	map251
		icon='map251.dmi'

mob
	Login()
		spawn(1)
			winset(src,"Default","size=800x600;pos=0x0")
			winset(src,"Default","is-maximized=true")
			winset(src,"Mapa.mapBC","zoom=1")
			client.Full()
		icon='base1.dmi'
		loc=locate(3,3,1)
		side()
		..()

mob/var/tmp/stop=0

atom/movable/var/tmp/can_walk=1
mob/var/tmp{norteF=0;sulF=0;lesteF=0;oesteF=0}
mob/glide_size=2

mob/verb/downkey(o as text)
	set instant=1
	switch(o)
		if("1")norteF=1
		if("2")oesteF=1
		if("3")sulF=1
		if("4")lesteF=1

mob/verb/upkey(o as text)
	set instant=1
	switch(o)
		if("1")norteF=0
		if("2")oesteF=0
		if("3")sulF=0
		if("4")lesteF=0

atom/movable/var/gs=1
mob/proc/side()
	while(1)
		sleep(0.20)
		if(stop>0)goto final
		if(can_walk==0)goto final
		//foi
		can_walk=0
		spawn(gs)can_walk=1
		if(norteF&&lesteF)step(src,NORTHEAST);else if(norteF&&oesteF)step(src,NORTHWEST)
		else if(sulF&&lesteF)step(src,SOUTHEAST);else if(sulF&&oesteF)step(src,SOUTHWEST)
		else if(norteF)step(src,NORTH);else if(lesteF)step(src,EAST)
		else if(oesteF)step(src,WEST);else if(sulF)step(src,SOUTH)
		final


client/var/sc_size_x=3
client/var/sc_size_y=3

client/proc/Zoom()
	var/tanxtan=winget(src,"mapBC","size")
	var/posdox=text2num(findtext("[tanxtan]","x"))
	var/pos=text2num(copytext("[tanxtan]",posdox+1))
	var/numdozoom=text2num(winget(src,"mapBC","zoom"))
	winset(src,"mapBC","zoom='[numdozoom*pos/768]'")
client/proc/Full()
	Zoom()
	var/tanxtan=winget(src,"mapBC","size")
	var/posdox=text2num(findtext("[tanxtan]","x"))
	var/pre=text2num(copytext("[tanxtan]",1,posdox))
	var/pos=text2num(copytext("[tanxtan]",posdox+1))
	var/numdozoom=text2num(winget(src,"mapBC","zoom"))
	var/altura32=(((pos/numdozoom)/16)+1)
	var/largura32=rr(((pre/numdozoom)/16)+1)
	view="[largura32]x[altura32]"
	sc_size_x=pre
	sc_size_y=pos