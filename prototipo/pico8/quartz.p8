pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
function _init()
poke( 0x5f2e, 1 )printh"\n\n----"
 ♪=true
 pal0={128,129,1,130,2,6,7,8,9,4,5,141,13,14,15}
 --pal1={0,128,129,1,130,11,6,10,10,5,12,13,9}
 --pal0={0,128,129,1,130,11,6,10,10,5,12,13,9}
 pal(pal0,1)
	⧗,x,y,xx,yy,cx,cy=0,0,0,0,0,210,0
 _upd,_drw=_upd1pre,_drw1
 _upd,_drw=_upd2pre,_drw2
 --_upd,_drw=_upd3pre,_drw3

end
function _update60()
 ⧗+=.0625
   if(cx<0)cx=0
	if(pause==nil)for s in all(█s)do s:upd()end
 if(_upd)_upd()
end
function _draw()
 if(_drw)_drw()
 sort(█s,function(a,b)--YsORTING
			 	return a.y>b.y+1 end)
 for s in all(█s)do s:drw()end
 if(_drwovr)_drwovr()
 for s in all(░s)do s:drw()end

 runcors()
end
----------------------------cors
_cors={}
function runcors()
 for c in all(_cors) do
  if costatus(c) != 'dead' then
   coresume(c)
  else
   del(_cors,c)
  end 
 end
end

function wipe()
	add(_cors,cocreate(function()
			pause=true
		 --for i=1,45 do yield() enれ➡️:d
			_winperc=0 
			fillp""
			while _winperc<1 do
				if(_winperc>.2)fillp(⌂)
				if(_winperc>.4)fillp(♥)
				if(_winperc>.65)fillp(ˇ)
				rectfill(0,0,327,64-64*_winperc,0)
				rectfill(0,64+64*_winperc,327,127,0)
				_winperc+=1/32 yield()
			end
			pause=nil fillp""
		end))				
end
-->8
--🐱
🐱=nil
🐱ac,🐱ac⧗=1,0
function m🐱(x,y,xmin,ymin,xmax,ymax,flpx)
	s=🐱 or m█(x,y,1,"🐱")
	s.x,s.y,
	s.xmin,s.ymin,s.xmax,s.ymax,s.flpx=
	 x,y,xmin,ymin,xmax,ymax,flpx
	s.upd=function(s)
		s:█upd()
		local x,y,--🐱ac es var global
		ax,ay,dx,dy,
		st,tst=					s.x,s.y,
														0,0,🐱ac,🐱ac,
														s.st,s.tst
		if(🐱ac⧗>0)🐱ac⧗-=1
			
		if (st=="idl" or st=="wlk")
		   and noinput==nil
		then
			if(btn(➡️))ax,flpx=1
			if(btn(⬅️))ax,flpx=-1,true
			if(btn(⬆️))ay=-.8125-- 2 look
			if(btn(⬇️))ay=.8125--+accurate
	  --ax,ay=ax/2,ay/2
		end
	 if st=="idl" then
				if(ax!=0 or ay!=0)s:chst"wlk"
			🐱ac,s.ax,s.ay,combo=0,0,0,0
	 elseif st=="wlk"then
	 	🐱ac=1
	 	if(ax==0 and ay==0)s:chst"idl"
	 elseif st=="mov"then
	  if s.tx==nil and s.ty==nil then
	   s:chst"wlk"
	  else --tx and ty
			 if s.ty then
				 if abs(s.ty-s.y)>.5then 
				  s.y+=(s.y-s.ty>0 and -1 or 1)
				 else 
				  s.y=s.ty 
				  if s.ty2 then 
				   if(s.tx2==nil)s.ty=s.ty2 s.ty2=nil
				  else s.ty=nil end 
				 end
				end
				if s.tx then
				 if abs(s.tx-s.x)>.5then 
				  s.x+=(s.x-s.tx>0 and -1 or 1)
				 else 
				  s.x=s.tx 
				  if s.tx2 then 
				   s.tx=s.tx2 s.tx2=nil
				  else s.tx=nil end 
				 end
				end	  
	  end
	 end
	 
 	if(ax*ay!=0)ax*=0.707 ay*=0.707
		

 	for 😐 in all(😐s) do-----cols
  	if(col🅾️(s,😐,-3))then
  	 if 😐.typ==20 or 😐.typ==4 then--id==21774 then
  	  if not _msgbump then
  	  			sfx(61)
  	  			add(_cors,cocreate(function()
									_msgperc,_msgbumps=0,
									split"sTOP,wHO ARE YOU?,hEY,yOU PARTY?,pARTYING?,bUYING?,pARTY!,nO,i SAID NO!,nOPE,sELLING?,dUDE!,iT'S TOO LOUD!,i CAN'T HEAR YOU,wHAT YOU SAID?,wHAT?,oH MY,jEEZ...,eY!,sTOP THAT,hELLO,nOT INTERESTED,kEEP GOING,jUST DANCE..."
									_msgbump=_msgbumps[(rnd(#_msgbumps)\1+1)]
									while _msgperc<2.5 do
									 print(sub(_msgbump,0,min(1,_msgperc)*#_msgbump),
									       😐.x,😐.y-6,5)
									 _msgperc+=1/16 yield()
								 end
								 _msgbump,_msgperc=nil	
								end))
  	  end
  	 end
  	end 
			if col➡️(s,😐,-3)and ax>.025 and 😐.x>s.x then--to the right
				--ax=0 printh"col➡️"
				ax=-ax*3 --printh"col➡️"
				😐.tst=0
			elseif col⬅️(s,😐,-3)and ax<-.025 and 😐.x<s.x then--to the left
				--ax=0 printh"col⬅️"
				ax=-ax*3 
				😐.tst=0--printh("col⬅️ : "..😐.x.." w="..😐.w)
			end--col⬅️➡️
			if col⬇️(s,😐,-3)and ay>.025 and 😐.y>s.y then--to top
				ay=0 --printh"col⬇️"
				😐.tst=0
			elseif col⬆️(s,😐,-3)and ay<-.025 and 😐.y<s.y then--to the bottom
				ay=0 --printh"col⬆️"
				😐.tst=0 
			end--col⬆️⬇️
  	
  end
		s.x+=ax*dx*🐱ac
		s.y+=ay*dy*🐱ac
		if st!="mov"then--don'tlimit
			s.x=mid(s.xmin,s.x,s.xmax)
			s.y=mid(s.ymin,s.y,s.ymax)
		end
		--upd globals:
  s.ax,s.ay,s.flpx=ax,ay,flpx
	end
	s.drw=function(s)
	 local sp=33
	 if(s.st=="idl")sp=33+s.tst*3%3
	 if s.st=="wlk" then
	  local dirsp=0
	  if s.ax!=0 then
	   dirsp=0
	  else
	   if (s.ay>0 or btn(⬇️))dirsp=4
	   if (s.ay<0or btn(⬆️))dirsp=8
	    
	  end
	  sp=49+s.tst*4%4+dirsp
	     
	 elseif s.st=="mov" then
	  sp=49+s.tst*8%4
	  if(s.tx)s.flpx=s.x>s.tx
	 end
	 if(drop⧗)sp=32
		spro(sp,s.x,s.y,1,1,s.flpx)
		-- print(s.st..":"..s.x..","..s.y,s.x,s.y-10,7)
		--if(drop⧗)print(drop⧗,s.x,s.y-18,8)
 end
 s.destroy=function(s)
 	s:destroy()
 end
	🐱=s
end
-->8
--draw
function _drw3()
	cls(0)
	local yy,ani=6,⧗%8<2 and 0 or ((⧗*2%4)\1)*3
	pal(5,2)pal(4,1)pal(13,4)pal(12,3)pal(6,5)

 --fans
	circfill(25+59-32,31+yy,12,⧗/2%2+1)
	circfill(25+59+143,31+yy,12,⧗/2%2+1)
	circfill(25+59+208+64,31+yy,12,⧗/2%2+1)
	spr(208+ani,25+48-32,20+yy,3,3)
	spr(208+ani,25+48+143,20+yy,3,3)
	spr(208+ani,25+48+208+64,20+yy,3,3)
 palstrobo()
	
	map(52,0,-9,0)
		for i=9,13 do
	 sep=32
	 if (i!=11)then
		 local yy=i%3>1 and 20+3 or 20+6
--palt(1,true)			
			line(i*sep+1,20,i*sep+(⧗+i)%3,yy,2)
		--palt(⧗%3,⧗<1%2)	
			spr(136+(⧗+i/8)%2\1*2,-7+i*sep,yy,2,2,⧗/8%2>1)			
   if (drop⧗)yy+=drop⧗
			spr(36+(⧗-i/8)%2,-3+i*sep,yy+4,1,1,⧗%16>8)

	 end
	end
	palstrobo()
	if _bat and _bat>0 then
	 spr(42+⧗*3%3,_bat,60+sin(⧗/3)*3) _bat-=1
	end
	for i=2,12 do--cages
	 sep=32
	 if (i<6 or i>8)then
		 local yy=i%3>1 and 90+3 or 90+6
			line(7+i*sep,89,7+i*sep-1+(⧗+i)%3,yy,2)
			spr(136+(⧗+i/8)%2\1*2,0+i*sep,yy,2,2,⧗/8%2>1)
   if (drop⧗)then--puff while dropping
    yy+=drop⧗
    if(yy>102 and yy<130 and yy%5<1)m_puff(i*sep+5,yy)

   end
   --dancer that drops
   
			if not dropped then
			 local sp=36+(⧗-i/8)%2
			 if drop⧗ and drop⧗>1then
			  sp=28
    end
			 spr(sp,4+i*sep,yy+4,1,1,⧗%16>8)
			 	
			end
			 
	 end
	end
	--pole up
	print("T\n|\n|",109,15,2)
	print("T\n|\n|",133,15,2 )
	spr(38+⧗*1.5%2,107+sin(⧗/16%1)*4,24-(⧗%8>2 and 0 or cos(⧗/8%1)*2),1,1,⧗%4>2)
	spr(38+⧗*1.5%2,131-sin((⧗/16+.25)%1)*4,24-(⧗%8<2 and 0 or cos((⧗/8+.5)%1)*2),1,1,⧗%4<2)
	spr(2+⧗*1.5%2,118,24,1,1,⧗%8<4)
	--pole down
	print("T\n|\n|",109+80,95,2)
	print("T\n|\n|",133+128,95,2)
	spr(38+⧗*1.5%2,107+80+sin(⧗/16%1)*4,104-(⧗%8>2 and 0 or cos(⧗/8%1)*2),1,1,⧗%4>2)
	spr(38+⧗*1.5%2,131+128-sin((⧗/16+.25)%1)*4,104-(⧗%8<2 and 0 or cos((⧗/8+.5)%1)*2),1,1,⧗%4<2)
 
 if show⧗ then
  if show⧗<50 then
	  if show⧗>25  then
	   spr(140,223,101+max(show⧗-40,0),1,2)
	   if show⧗>35 then
	    pal(7,0)pal(9,7)pal(10,8)
	    spr(4+show⧗%8,224,104)
	    pal(7,7)--pal()pal(pal0)
	    if(show⧗<36)spr(172,223,101,1,2)
     
	   end
	  elseif show⧗>16 then
	   spr(140,223,111-(show⧗-16),1,2)
	  end
	 end
  --print(show⧗.."------",236,102,7)
  if show⧗>12and show⧗<32 and show⧗%.5<.125then
   m_puff(202+rnd(42),100+rnd(8))
  end
  
  if show⧗>9 then--stairs
   local l=show⧗-9
   for y=0,min(l,15) do
    line(222,y+112,232,y+112,y%2+4)
   end  
   if show⧗==39 or show⧗==55.5 or show⧗==61.5then
    m_puff(203,106)
    m_puff(246,106)
   end
   if show⧗>39 and show⧗\1!=56and show⧗\1!=62then
    spr(168+⧗*2%3,202,95,1,2)
    spr(168+(⧗*2+2)%3,244,95,1,2)
   end
   if show⧗==50 or show⧗==57.5 or show⧗==63.5then
    m_puff(208,115)
    m_puff(238,115)
   end
   if show⧗>50 and show⧗\1!=58and show⧗\1!=64then
	   spr(168+(⧗*2+1)%3,207,104,1,2)
	   spr(168+⧗*2%3,237,104,1,2)
   end
   if show⧗==53 or show⧗==59.5 or show⧗==65.5then
    m_puff(215,123)
    m_puff(234,123)
   end
   if show⧗>53and show⧗\1!=60and show⧗\1!=66then
	   spr(168+(⧗*2+2)%3,214,112,1,2)
	   spr(168+(⧗*2+1)%3,233,112,1,2)   
   end

  end
  if show⧗>50 then
   pal(7,0)pal(9,7)pal(10,8)
   spr(4+show⧗%8,224,104+min((show⧗-52),16))
   pal()pal(pal0)  
  end
  --if show⧗>70 then
  -- spr(141,223,109,1,3)--pinup
  --end
 end
--logo
 spr(74,-8,105,4,3)
 spr(74,423,105,4,3)
 
	camera(cx,cy)
	--pal(14,15) --go-> if not ➡️
	if(btn(➡️))__btnprsd=⧗
	if (⧗>9 and ⧗<15 and not __btnprsd)spr(29,2+(⧗*8)%12+cx,38,3,3)

end
function palstrobo()
	 pal()pal(pal0,1)---strobo
	 pal(4,⧗*.5%3+3)--repetido
	 pal(5,⧗*.5%3+2)
	 local arrcols={4,5,128+12}--escenario
	 pal(10,arrcols[(⧗*.5\1%3)+1])	
	 pal(2,4-⧗*.75%2)--carpet	
end
function _drw3ovr()
	rectfill(-1,81,446,83,4)--baramdal
	rectfill(-1,84,446,89,1)
 if dropped then
  cls()
  spr(32,🐱.x,🐱.y)
 end
 
	if drop⧗ then
	 local d⧗=min(drop⧗,12)
  palstrobo()
  for j=0,max(0,(drop⧗-20)/3)
  do
   local xx,yy=🐱.x+33-32*j,
               🐱.y-88-6*j
   local yyy=j
			rectfill(xx-2+6,yy-2+16,xx+34,16+yy+64-3,8)
			rectfill(xx-1+6,yy-1+16,xx+33,16+yy+63-3,0)
			--cage
			spr(142,xx+16+4,yy-d⧗+24,2,2)
			yy=yy-8*j--xtras are higher
			--right hand
			spr(254,xx+16,yy+47+d⧗*2.5,4,1)
			--body
			spr(189,xx+8,yy+24+d⧗*1.75,4,4)
			if(drop⧗%4>3 and drop⧗<9)m_puff(xx+16,yy+27-d⧗)
			--left claw
			spr(204,xx+d⧗*.8,yy+43-d⧗*.2,1,4)
			--print(drop⧗,xx+40,yy-20,7)  
  end
		if drop⧗<30then drop⧗+=.5
		elseif not dropped then
		 dropped=0 
		else 
		 dropped+=1
		 if (dropped>150)load("fight")
		end--,drop⧗=nil

 end

	--print(🐱.x.."\n"..🐱.y.."\n"..🐱.st.."\n"..(pause and "pausa" or ""),🐱.x,🐱.y+10,7)
	--print(🐱.tx.."\n"..🐱.tx.."\n"..(pause and "pausa" or ""),🐱.x,🐱.y+40,7)
end

function _drw2()
	cls(0)
	map(0,16,0,0)
	--print(🐱.y,10,10,7)
	local ani=⧗%8<2 and 0 or ((⧗*2%4)\1)*3
	local ani2=(⧗+4)%8<2 and 0 or ((⧗*2%4)\1)*3
	--door
	local	yy=0
	print("a GAME BY oMAEL",34,122,12)
	--back of stairs
	rectfill(112,80+yy,127,103+yy,⧗%3+1)
	--stairs
	rectfill(125,90+yy,127,103+yy,⧗%3+2)
	rectfill(124,92+yy,127,103+yy,⧗%3+3)
	rectfill(122,94+yy,127,103+yy,⧗%3+2)
	rectfill(120,96+yy,127,103+yy,⧗%3+3)
	rectfill(118,98+yy,127,103+yy,⧗%3+2)
	rectfill(116,100+yy,127,103+yy,⧗%3+3)
	rectfill(114,102+yy,127,103+yy,⧗%3+2)

	pal(5,2)pal(4,1)
	pal(13,4)
	pal(12,3)
	pal(6,5)
	yy=30
	circfill(59-36+5,-9+yy,12,⧗/2%2+1)
	circfill(59+36+5,-9+yy,12,⧗/2%2+1)

	spr(208+ani,48-36+5,-20+yy,3,3)
	spr(208+ani2,48+36+5,-20+yy,3,3)
	
 pal(3,2)pal(1,0)pal(2,0)pal(4,0)pal(5,4)
 spr(74,48,64,4,3)

	pal()pal(pal0,1)
	camera(0,0)
	rectfill(0,75,10,103,1)

	rectfill(109,80,111,111,1)
	rectfill(109,80,127,82,1)
	rectfill(126,81,127,111,1)
	
end
function _drw1()
	cls(0)pal()pal(pal0,1)
	circfill(140+cx/2,4,10,6)
	
	srand(5)
	for i=1,8 do
	 rectfill(i*30+cx/4,rnd()*55,i*30+10+rnd()*14+cx/4,128,2)
	end
	srand(⧗)
	map()
	if (⧗<50) then
	 if(cx>0)cx=210-⧗*8
	end

--	spr(103,271,93,3,2,1)
	--spr(103,210,93,3,2)
	
	spr(103,-3,65+3,3,2)
	spr(103,18,67+3,3,2,1)
	spr(103,25,70+3,3,2)
	spr(103,30,72+3,3,2)
	
	if (⧗<27)then
	 if(⧗<6.7)ovalfill(287-⧗*12,118,307-⧗*12,123,14)
	 if(⧗>6.7)pal(13,12)
	 spr(100,300-⧗*12,108-(⧗*⧗)/60,3,2,1)
	 
	end
	pal()pal(pal0,1)
	if (⧗>27)then--karmann guia
	 if (⧗>33)pal(8,4)pal(15,5)pal(12,1)
	 pal(13,12)
	 spr(100,min(4,⧗*8-260),71,3,2)
	 pal()pal(pal0,1)
	end
	
--dancers
 if ⧗<36  then
	 spr(36+⧗%2,128,0,1,1,⧗%4>2)
	 spr(36+⧗%2,144,16,1,1,⧗%2<1)
	 spr(36+⧗%2,160,24,1,1,⧗%3>1.5)
	 spr(36+⧗%2,192,24,1,1,⧗%3<2)
	 spr(36+⧗%2,200,24,1,1,⧗%4>2)
 end

	local cc=250-cx/2
	--first panel
 if (⧗<17)rectfill(cc,36-13,36+cc,78-13,⧗<7 and 13 or 12)rectfill(3+cc,39-13,33+cc,71-13,4)spr(132,cc+2,40-13,4,4)print("iT'S HERE",cc+1,73-13,7)
 pal()pal(pal0,1)
	
 --"elclub"
 cc=5
if (⧗>10 and ⧗<47)rectfill(160-cx/1.5+cc,16,163-cx/1.5+29+cc,23,12)print("eL cLUB",163-cx/1.5+cc,17,7)
 cc=50
 if (⧗>36 and ⧗<47)rectfill(1,86-cc,36,126-cc,12)rectfill(3,88-cc,33,124-cc,1)spr(128,3,90-cc,4,4) 
 if (⧗>38 and ⧗<46)print("hEY! uP THERE!",2,30,7)
 if (⧗>34 and ⧗<48)spr(33,10,85,1,1)

 --logo
 if(⧗%5>4 and ⧗<25)pal(5,⧗%.5>.2 and 14 or 2,0)   
 spr(74,273,44,4,3)
	spr(74,104,25,4,3)
 pal()pal(pal0,1)
	
	
	if (⧗<45)spr(40,7*8,4*8,1,1,⧗>44)
	if(⧗==45)m_puff(56,32)
 --pal(pal0,0)
	camera(cx,cy)


		if(⧗>27 and ⧗<36)then
  rectfill(4,14,10,31,5)
  rectfill(6,22,32,30,4)
  print("cIUDAD mONSTRUO",6,16,7)
  if(⧗>30)print("3:07AM",8,24,7)
 end
 if (⧗>52 and ⧗<60 )spr(29,2+(⧗*4)%12+cx,48,3,3)
 if(🐱)then
  --the doors
  if 🐱.x>90 and 🐱.x<132 then
   pal(14, 0)
   local sp=(🐱.x>94 and 🐱.x<126)and 79 or 78
   spr(sp,112,64,1,3,1)
   spr(sp,120,64,1,3)
   pal(pal0,1)
  end
	if _bat and _bat>0 then
	 spr(42+⧗*3%3,_bat,6+sin(⧗/3)*3) 
	 _bat-=.625
	end

  if not _bat then
   spr(40,288,8)
  elseif _bat>0 then
   _bat-=1
  end

  --print(🐱.x..",\n "..🐱.y,26+cx,26,7)
 end

end
-->8
--update
function _upd3pre()
	wipe()
 if(♪)music(7)
 _msg1="i HAVEN`T\nSEEN YOU\nHERE BEFORE"
 _msg2="hEY!\ni KMOW YOU,\nwHO LET YOU IN?"
 _msg3="wHERE DO YOU\nTHINK YOU\nARE GOING?"
 _msg4="tHAT'S THE WOMAN"
	_msg5="aND NOW!\nfEEL THE HEAT\nOF THE fIERY                                                                                                           \n      lucrecia!!!"
 _msg6="!"

 _upd,_drwovr,⧗,cx,cy=_upd3,_drw3ovr,0,0,0
 for 😐 in all(😐s)do 😐:ded()end
 m🐱(118,63,0,56,440,74)
 for i=0.125,1,.125do--blockleft
  m😐(48+cos(i)*18,65+sin(i)*9,4)
 end
 for i=170,400,64 do
  m😐(i+rnd(32)+6,54+rnd(13),4)
  if(rnd()>.45)m😐(i-rnd(14)-5,57+rnd(13),20)
  m😐(i-rnd(32),126+rnd(24),20)
  m😐(i+rnd(32),122+rnd(24),4)
 end
 -- [[
 for i=60,470,22 do
  m😐(i+rnd(14),128+rnd(19),4)
 end--extras]]
 --door
	add(_cors,cocreate(function()
		pause=true
		_doorperc=-1
		while _doorperc<1 do
		fillp""			pause=true
	  rectfill(123-(11-max(_doorperc,0)*11),49,123+(11-max(_doorperc,0)*11),63,0)
		 _doorperc+=1/32 yield()
	 end
	 sfx(63)
	 pause=nil	
	end))
end

function _upd3show()
 --if(⧗==1)drop⧗=0
  🐱.flpx=nil--face the show
 if (⧗==3) then
  for i=32,280,7 do--extras
   	m😐(i+50,128+10+rnd(15),4)
   --	m😐(i+125,131+10+rnd(12),4)
  end
  for e in all(😐s)do
   if e.x>220and e.x<230and e.y>99
   then
     e:ded()--pasillo
   end
  end
  add(_cors,cocreate(function()
				_msgperc2=-.5
				while _msgperc2<3 do
				 if _msgperc2>0 then
					 print(sub(_msg5,0,min(1,_msgperc2)*#_msg5),
					       129,
					       7-(_msgperc2>1.5and ⧗*3%2 or 0),
					       14)
				 end
				 _msgperc2+=1/64 yield()
			 end
			 _msg5,_msgperc2=nil	
			end))
	end
 if ⧗==15then
  show⧗=0
 elseif ⧗>15then 
  for e in all(😐s)do
   if e.x>174 and e.x<288 then
	   if (e.y>(128+e.id%15))e.y-=.125
	   if (e.y<74)e.y+=.125
   end
   if(e.typ==20 and e.y>99)e:ded()
  end
  if(show⧗)show⧗+=.0625
 end
	
--⧗-=.03125--slomo
	if ⧗>97 
	then
	 
	 _upd,⧗,noinput,show⧗,_msg5=_upd3,0
	 --for 😐 in all(😐s)do 😐:ded()end
 end
 if(⧗==15) then
  tcx,tcy=162,49
 elseif ⧗==25then
  if(♪)music(20)
 elseif(⧗==90)then
  tcx,tcy=tcx2,tcy2
  --if(♪)music(7)
 end
 if tcx  then
	 if abs(cx-tcx)<1then
	   cx=tcx tcx=nil
	 else
	   cx=cx-(cx-tcx>0 and 1.5 or -1.5)
	 end
	 
	end
	if tcy  then
	  if abs(cy-tcy)<1then
	   cy=tcy tcy=nil
	  else
	   cy=cy-(cy-tcy>0 and 1 or -1)
	  end
	end
end
function _upd3()
 local x,y,ymin=🐱.x,🐱.y,🐱.ymin
  if not noinput then
	 	if(x>cx+60 and cx<🐱.xmax-114)cx=x-60
		 if(x-40<cx and cx>-8)cx=x-40
	  cy=min(y*.5-32,50)
	  
  end
  if x<23 and y<100 then
   --left stair going down
	  if 🐱.st!="mov" then--start
	   🐱.tx,🐱.ty,
	   🐱.tx2,🐱.ty2=0,82,
	    													48,119
	   🐱:chst"mov"
   end
	 elseif x==48 and y==119 then
	  m🐱(49,120,-2,120,440,152)
	 elseif x>35 and x<58 and y==120 then
	  if 🐱.st!="mov" 
	   and btn(⬅️)or btn(⬆️)then
 	  --printh(x.."--left stair going down")
	   🐱.tx,🐱.ty,
	   🐱.tx2,🐱.ty2=0,82,
	    													24,64
	   🐱:chst"mov"
   end
	 elseif x==24 and y==64 then
	  m🐱(24,64,-2,56,440,74)
	 elseif x>416 and y<100 then
	  --printh"--right stair going down"
	  if 🐱.st!="mov" then
	   🐱.tx,🐱.ty,
	   🐱.tx2,🐱.ty2=440,82,
	    													377,119
	   🐱:chst"mov"
   end
	 elseif x==377 and y==119 then
	  m🐱(376,120,-2,120,440,152,true)
	 elseif x>376 and x<406 and y==120 then
	  --printh"--right stair going up"
	  if 🐱.st!="mov" 
	   and btn(➡️)or btn(⬆️)then
	   🐱.tx,🐱.ty,
	   🐱.tx2,🐱.ty2=440,82,
	    													416,63
	   🐱:chst"mov"
   end
	 elseif x==416 and y==63 then
	  --s:chst"wlk"
	  m🐱(415,64,0,56,440,74,true)
  end
  ------_msg triggers--------
  if x<60 and y >119 and _msg5 then
			tcx,tcy,tcx2,tcy2=70,-4,cx,cy
		 _upd,⧗,noinput=_upd3show,0,true
			--_msg=_msg5
			--_msg5=nil
  elseif x>350 and y< 100 and _msg1 then
			add(_cors,cocreate(function()
				_msgperc2=-1
				while _msgperc2<3 do
				 print(sub(_msg1,0,min(1,_msgperc2)*#_msg1),
				       364,48,14)
				 _msgperc2+=1/64 yield()
			 end
			 _msg1,_msgperc2=nil	
			end))
  elseif x<345 and y> 100 and _msg2 then
			add(_cors,cocreate(function()
				_msgperc2=0
				while _msgperc2<3 do
				 print(sub(_msg2,0,min(1,_msgperc2)*#_msg2),
				       340,140,14)
				 _msgperc2+=1/64 yield()
				 if (_msgperc2==.5)then
				  for e in all(😐s)do 
				   if e.id==28711 then 
				    _bat=e.x
				    m_puff(e.x,e.y)
				    e:ded() 
				   end
				  end
				 end-- perc==.5
			 end
			 _msg2,_msgperc2=nil	
			end))
  elseif x<210 and y> 100 and _msg3 then
			add(_cors,cocreate(function()
				_msgperc2=0
				while _msgperc2<3 do
				 print(sub(_msg3,0,min(1,_msgperc2)*#_msg3),
				       207,139,14)
				 _msgperc2+=1/64 yield()
			 end
			 _msg3,_msgperc2=nil	
			end))
  elseif x>39 and y> 119
      and _msg4 and not _msg5 then
   _msg=_msg4
   _msg4=nil
			add(_cors,cocreate(function()
				_msgperc2=0
				while _msgperc2<3 do
				 print(sub(_msg,0,min(1,_msgperc2)*#_msg),
				       🐱.x+5,🐱.y-7,14)
				 _msgperc2+=1/64 yield()
			 end
			 _msgperc2,_msg=nil
    🐱.flpx=nil--face the show	
			end))
  end
  if x>146 and y> 119 and _msg6 and not _msg5 then
			drop⧗,noinput=0,true
			add(_cors,cocreate(function()
				_msgperc=0
				yield()
				if(_msgperc==.5)noinput=true
				while _msgperc<2 do
				 print(sub(_msg6,0,min(1,_msgperc)*#_msg6),
				       🐱.x+5,🐱.y-5,14)
				 _msgperc+=1/32 yield()
			 end
			 _msgperc,_msg6=nil	
			end))
  end

end
function _upd2pre()
 wipe()
 if(♪)music(1)
 for 😐 in all(😐s)do 😐:ded()end
 _upd,⧗,cx,cy=_upd2,0,0,0
 m🐱(8,102,0,96,120,104)
 --m😐(60,95,8)
 --door
	add(_cors,cocreate(function()
		pause=true
		_doorperc=-2
		fillp""
		while _doorperc<1 do
		 rectfill(0+max(0,_doorperc)*5,76,10-max(0,_doorperc)*5,103,4)
		 _doorperc+=1/24 pause=true yield()
	 end
	 sfx(63)
	 pause=nil	
	end))
end
function _upd2()
  if 🐱.x>=120 then
   _upd,_drw=_upd3pre,_drw3
  elseif 🐱.x>112 then
   if(btn(⬆️) and 🐱.y<98)_upd,_drw=_upd3pre,_drw3
  end
end
function _upd1pre()
 _msg="hSSS!"
	m😐(247,99,71)
	m😐(182,99,71)
	m😐(294,99,71)
	m😐(271,99,71)
	m😐(210,99,71)
	_upd=_upd1
end
function _upd1()

	if (btn(❎) and ⧗<46)⧗+=2
 if(⧗==48)m🐱(10,85,0,80,312,120)
	if(⧗==6.5 or ⧗==33.25)sfx(63)
	--if(⧗<6 and ⧗%1==0)sfx(62)
	if 🐱 then
--	 u🐱(🐱)--camera next
	 if(🐱.x>cx+60)cx=🐱.x-60
	 if(🐱.x-40<cx and cx>0)cx=🐱.x-40

  --door
  if 🐱.x>105 and 🐱.x<125 then
   if btn(⬆️) and 🐱.y<81then
    _upd,_drw=_upd2pre,_drw2
   end
  end
  if 🐱.x>240 and _msg then
			add(_cors,cocreate(function()
				_msgperc2=0
				while _msgperc2<3 do
				 print(sub(_msg,0,min(1,_msgperc2)*#_msg),
				       294,4,14)
				 _msgperc2+=1/16 yield()

			 end
			 m_puff(288,8)
			 _bat,_msg,_msgperc2=288
			end))
 
  end
	end
	
end
-->8
--npcs
😐s={}
function m😐(x,y,typ)
		srand(#😐s)
	local w,h,spxof,spyof,
									spw,sph,sp,name,qmsg,q●
									=8,8,0,0,
										1,1,typ
	local dx,dy,ico=0,0,"웃"
 --if(typ==-238)sp,name=238,"dRakIDnAPER"
	if(typ==71)name,w,h,spw,sph,ico="car",24,10,3,2,"█"
	if(typ==8)name,w,h,ico="guard",6,7,"♥"
	if(typ==4)name,w,h,ico="dancer",6,7,"웃"
	if(typ==20)name,h,ico="dancer",7,"웃"
	
		
	s=m█(x,y,typ,ico,w,h)
	--if(typ==1)s.sp=66
	s.typ,s.sp,s.spxof,s.spyof,
		s.spw,s.sph,
		s.flpx,s.coltrig
			=typ,sp,spxof,spyof,
				spw,sph,
				rnd()>.5
		s.qmsg,s.q●=qmsg,q●
  if(name)s.name=name

--  s.dx=dx
--  s.dy=dy
	s.upd,s.drw,s.ded=function(s)
	 s:█upd()
	end,function(s)--drw
	 local typ,tst,ani=s.typ,s.tst,s.tst%2
	 pal()pal(pal0,1)
	 if typ==4 then
	 	ani=(tst%8<6.2) and (tst*2%2) or (tst*2%2+2)
   if(tst%16<8)ani+=4
	 	if(tst%2==.5)s.flpx=not s.flpx
	  --pal()pal(pal0,1)
   pal(7,1)pal(15,1)pal(8,12)pal(9,4)pal(10,2)
	  if(s.id%4==1)pal(8,11)pal(7,5)pal(15,4)pal(9,10)
	  if(s.id%4==2)pal(8,5)pal(7,0)pal(10,5)pal(9,1)
	  if(s.id%4==3)pal(8,5)pal(7,1)pal(15,10)pal(10,12)pal(9,10)
	 elseif typ==20 then
	 	ani=(tst%8<6.2) and (tst*2%2) or (tst*2%2+2)
   if(tst%16<8)ani+=4
	 	if(tst%2==.5)s.flpx=not s.flpx
	  --pal()pal(pal0,1)
		 if(s.id%4==1)pal(5,11)pal(9,10)pal(2,1)
	  if(s.id%4==2)pal(5,10)pal(9,15)pal(10,9)
	  if(s.id%4==3)pal(5,14)pal(9,15)pal(2,9)
	 elseif typ==8 then--guard
	 	if(tst%4==.5)s.flpx=not s.flpx
	  
	  pal(8,11)pal(7,5)pal(15,4)pal(9,10)
	 elseif typ==71 then--car
	  ani=s.id%2==1 and 0 or 32
	  --s.flpx= s.id%4<3
	 end	 
	 spr(s.sp+ani\1,s.x,s.y,s.spw,s.sph,s.flpx)
  --print(s.id%10,s.x,s.y-20,7)
  pal()pal(pal0,1)
	end,function(s)--ded
	 del(😐s,s)
	 s:█destroy()
	end
	add(😐s,s)return s
end
-->8
---------------------------utils
function spro(n,x,y,w,h,fx,fy)
 for i=1,15 do pal(i,0)end
	for i=-1,1do for j=-1,1do
	 spr(n,x+i,y+j,w,h,fx,fy)
	end end
	pal()pal(pal0,1)
	spr(n,x,y,w,h,fx,fy)
end
function dist(o1,o2)
 local dx,dy=abs(o1.x-o2.x),abs(o1.y-o2.y)
 return max(dx,dy)*0.9609+min(dx,dy)*0.3984
end
function closest█(█,everything)
	local d,maxd,😐d,closest
							=999,72--<60 feels cheaty
	for 😐 in all(█s)do
		if	😐.st!="ded"and █!=😐 then
 	 if everything or 😐.typ<0 then
				😐d=dist(█,😐)
				if 😐d<d and 😐d<maxd then
					d,closest=😐d,😐
				end--closest
			end--everything
		end--enemy
	end--for
	return closest
end

function sort(a,cmp)
	for i=1,#a do
  local j = i
  while j > 1 and cmp(a[j-1],a[j]) do
        a[j],a[j-1] = a[j-1],a[j]
   j -= 1
  end
 end
end
----------------------collisions
function col🅾️(s,o,brdr)--around 2px
	local brdr=brdr or 2
 return s.x-brdr < o.x+o.w and
        o.x < s.x+brdr+s.w and
        s.y-brdr < o.y+o.h and
        o.y < s.y+brdr+s.h   end
function col➡️(s,o,brdr)
  local brdr=brdr or 2
  return s.x+brdr < o.x+o.w and
         o.x < s.x+brdr+s.w and
         s.y-brdr < o.y+o.h and
         o.y < s.y+brdr+s.h       end
function col⬅️(s,o,brdr)
  local brdr=brdr or 2
  return s.x-brdr < o.x+o.w and
         o.x < s.x-brdr+s.w and
         s.y-brdr < o.y+o.h and
         o.y < s.y+brdr+s.h       end
function col⬆️(s,o,brdr)
  local brdr=brdr or 2
  return s.x < o.x+o.w and
         o.x < s.x+s.w and
         s.y-brdr < o.y+o.h and
         o.y < s.y-brdr+s.h     end
function col⬇️(s,o,brdr)
local brdr=brdr or 2
  return s.x < o.x+o.w and
         o.x < s.x+s.w and
         s.y+brdr < o.y+o.h and
         o.y < s.y+brdr+s.h     end
-------------------------display
function printo(s,x1,y1,c,c2)
	for i=-1,1do for j=-1,1do
		?s,x1+i,y1+j,c2 or 1
	end end
	?s,x1,y1,c or 8
end
function printoc(s,y,c,c2)
	printo(s,64-#s*2,y,c,c2)
end


-->8
-----------------------------fxs
░s={}
function m░(x,y,life,dx,dy,c)
 local s={x=x,y=y,life=life,
								 	dx=dx or 0,
								 	dy=dy or 0,
								 	rnd101=rnd(2)-1,
								 	c=c or{15,7,6},ci=0,
							 		drw=d░,ded=x░}
	add(░s,s)return s
end
function x░(s)
	del(░s,s)
end
function d░(s)
--	s.cnow,s.cnow2=s.c[ceil(s.ci)%#s.c+1],
--		               s.c[ceil(s.ci+2)%#s.c+1]
	s.ci+=.125
	if(s.life<0)s:ded()return
	if(s.x)s.x+=s.dx 
	if(s.y)s.y+=s.dy 
	s.life-=1
end
function m_dust(x,y,dx,dy)
	local s=m░(x,y,15,dx,dy)
	s.drw=function(s)
		d░(s)
		if(s.dx)s.dx=0
		if(s.dy)s.dy=0
		pset(s.x,s.y,7+s.ci%2)
	end
end
function m_puff(x,y)
	local s=m░(x,y,29)
	s.drw=function(s)
		d░(s)
		spr(122+s.ci,s.x+s.rnd101,
															s.y+s.rnd101,1,1,
															s.rnd101>0)
	end 
end
-------------------------------
--█    abstract base obj
█s={}
function m█(x,y,typ,ico,w,h)
	srand(#█s)
	local r,id=-1,1
	while r==-1 do
		r=rnd(32767)\1--slo but safe
		for █ in all(█s)do
		 if r==█.id then break
		 else id=r end
		end
	end
	s={id=id,x=x,y=y,typ=typ,ico=ico or "??",
				dx=0,dy=0,
				w=w or 8,h=h or 8,sp=typ,
				--outl,
				st="idl",tst=rnd(16)\1,
	█upd=function(s)
		s.tst+=.03125
	end,
	█drw=function(s)
			--[[--
			rectfill(s.x-s.w/2,
												s.y-s.h/2,
												s.x+s.w/2,
												s.y+s.h/2,10)
			?s.st,s.x,s.y-18,7												
			--]]
	end,
	█destroy=function(s)
		del(█s,s)
	end,
	chst=function(s,nst)
		if s.st!=nst then
		 s.st,s.tst=nst,0 
		 printh(s.ico.."="..s.id.." new st<-"..nst)
		 return true
		end
	end
	}--s={}
	printh(s.ico..":created :"..s.x..","..s.y.." wh="..s.w..","..s.h)
	add(█s,s)return s
end

__gfx__
00000000000000000011000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000001111000001100000077000000f7700000770000000000000077000000770000007700000077000000000000000000000000000000000000
00700700000000000144100001111000007f90000097f000097f0f000007000000f70000007f0000007f0000097f0f0000000000000000000000000000000000
0007700000000000004400000144104009f80f000008900000f890000f777f00000890000089000000f8900000f8900000000000000000000000000000000000
000770000000000000040040004404000080000000080f00000800000977790000980f000080f00009080f000088000000000000000000000000000000000000
00700700000000000041440004014000098f000000f8f00000f8f00000f8f00009f8f0000f8f000000f8f9000f80f00000000000000000000000000000000000
000000000000000004011000040110000a0900000090900000900900009090000a0900000909000000900a000909000000000000000000000000000000000000
00000000000000001111111111111111000a000000a00a000a000a0000a0a0000000a0000a00a0000a0000000a00a00000000000000000000000000000000000
0002dd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000
09022d09000000000000000000000000002200000000000000000000000220000002200000000000000000000000000000b006000000eee00000000000000000
00f2d9f000002dd00000000000002dd0009200000002200000002200090920000009220000022000090220900000000000babb00000ee0e00000000000000000
000fff00000022d000002dd0000022d000902000000290000002920000590200000900000002909000599500000220000033a00000ee0e000000000000000000
000f990000ff2d9000ff22d0000f2d9005595000002955000005590000055500005550000905550000055200000220000b2220000ee0000000ee000000000000
000ddd00090f9909090f2d9900ff990000900000005c90000000c59000cc5900090ccc90005c000000ccc00000522500608b8600ee00eee00ee0e0e000000000
00d0d000000ddd00000fff00090ddd000c0c0000000c0c00000c00c00500c00000c005000c00c00000500c00000cc00000bbb060e0ee00e0ee00e0ee00000000
0000000000d000d000ddddd000d000d0050050000050050000050500000005000005000000505000000005000059950000000000e0000eeee00ee0eee0000000
0000dd00000000000000000000000000010000000010000000000000000000000000000000000000000000000000000000000000ee00ee0ee0ee00eeee000000
000c5d000000cdd00000cdd0000000000011100000011100001000000000000000222000000000000000000000000000000000000eeee000eee000eeeee00000
000cc9000000c5d0000225d00000cdd020221020000221000002210000111000007222200000000002020000020200200000002000000000000000eeeeee0000
0002230900022c9000333c900000c5d0012221000202220200022100012210000076020000000000002000002020022022020220e0ee00eee00eeeeeeeeee000
00233730003337300093373900022c90000110000010111000011100002210000008507000000000202020002020255222202552e0ee00eee00eeeeeeeeeee00
0032370009033709000367000033373000111000000111000011001000011100008882000000000002c2520002c2500000205000e0ee00eee00eeeeeeeeeeee0
009cddd0000ddd00000ddd00092ddd29010100000001010001010000001010000074500000000000002c05200000000000c20000e0ee00eee00eeeeeeeeeeeee
003dd030003000300020003000300030000010000000001000001000010001000050028000000000000000000000000000000000e0ee00eee00eeeeeeeeeeee0
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0ee00eee00eeeeeeeeeee00
000000000000cdd0000000000000cdd0000000000000000000cdc0000000000000cdc0000000000000cdc0000000000000cdc000e0ee00eee00eeeeeeeeee000
000000000000c5d0000cdd000000c5d0000cdd0000cdc000005d500000cdc000005d500000cdc000005d500000cdc000005d500000000000000000eeeeee0000
0000000000002c90000c5d0000002c90000c5d00005d500000a9a300005d500000a9a000095d500000333000005d59000033300000000000000000eeeee00000
00000000003327390002c900003372900002c90003a9a3900037390093a9a300933330000333330000333300033333000333300000000000000000eeee000000
00000000090ddd00002337000093d3000003379090272000032d200000272090002d230000222090032d290090232000092d330000000000000000eee0000000
0000000000200dd0000d9d0000dd00d0002d9d000200dd000290d0000dd0020000d092000240dd000200d0000dd0420000d0020000000000000000ee00000000
00000000000000020000c2000200020000002c00000000200002000020000000000200000000002000020000200000000002000000000000000000e000000000
4444444411111111114444441111111144444411111111110000000000000000000000000000000000000000333333333333330000000000e1222222eee12222
4444444411111111114444444444444444444411111111110000000000000000000000000000000000000033111151111111153300000000e1222222eee12222
4444444411111111114444444444444444444411111122110022000000000002222222000000000000003311122525522225525133000000e1222222eee12222
4444444411111111114444444444444444444411111222210222200000000022222221200000000000331152251551151151551511330000e1211122eee12112
4444444411111111114444444444444444444411112222222222220000000211131131120000000003111515515111151511151122113000e1211122eee12112
4444444411111111114444444444444444444411111effe10effe00000002311131113112222000031122551111511511511111552221300e1222222eee12222
44444444111111111144444444444444444444111111ee1100ee000000222311131113311223200011215151115151515111555515122130e1222222eee12222
4444444411111111114444444444444444444411111122110022000002333333333333333334300012111115551511111155111155112211e1222222eee12222
2222222222222222111111110000000011111111111221110022000004333223332233223333200012111151511155111511155111511121e1222222eee12222
2222222222222222114444440000000044444441111221110022000013332112333332112332100012111155111111115115515511111121e1222222eee12222
2222222212222222114444440000000044444441111221110022000011321441322221441211200012111511155515111515115151111121e1222222eee12222
2222222211111111114444440000000044444441111221110022000002221441211221441112000012511111551115515511111551115121e1211122eee12112
2222222211111111114444440000000044444441111221110022000022222112222222112220000012551151515115111151111115151521e1211122eee12112
2222222211111111114444440000000044444441111221110022000000000000000000000000000012551551151111511511151115151121e1222222eee12222
2222222211111111114444440000000044444441111221110022000000000000000000000000000012515151555151155151515151515121e1222222eee12222
2222222211111111114444440000000044444441111221110022000000000000000000000000000012515151511155111151511155511521e1222222eee12222
aaaaaaaa22222222333333330000000000000000000000000000000000000000000000000000000012515151555151515151151151511521e1222222eee12222
aaaaaaaa22222222333333330000000000000000000000000000000000000000000000000000000011515151511151515151115151555221e1222222eee12222
aaaaaaaa22222222333333330000000000000000000000000000000000000000111111000000000001111151511151515155115511122111e1222222eee12222
aaaaaaaa21111112333333330000000000000000000000000000000000000001211111100000000000011252555155515551551122211100e1211122eee12112
aaaaaaaa21111112333333330000000000000000000000000000000000000012242242210000000000000111122211111111222211110000e1211122eee12112
aaaaaaaa22222222333333330000000000000000000000000000000001111122422242241111000000000000111122211222111110000000e1222222eee12222
aaaaaaaa22222222333333330000000000000000000000000000000014111224422242241111110000000000000111122111100000000000e1222222eee12222
aaaaaaaa22222222333333330000000000000004555510000000000043444444444444444444441000000000000000111100000000000000e1222222eee12222
555555554444444411111111111111110000041ddddd510000000000144444114411444441114430000000000077700000770000070000000000000000000000
55555555444444441111111111111111000454d141c115555000000021414122144444441221144200777700077777700777d07077d000000000000000000000
555555554444444411111111111111110055dd11411114dddd50000012221244211111112442142207777770077770700d77d0000d0000000000000000000000
55555555444444441111111111111111058ddddddddddddddddf0000012222442112211024421110077777707777777700dd0770000000000000000000000000
555555551111111100000000444444446dd4114ddddddd4114dd6000001111221111100012211100077777d0d077777d700d777d007007700000000000000000
555555551111111100000000444444440541b614ddddd41b614400000000000000000000000000000d777dd00777dddd0077d77d000077d00000000000000000
555555551111111100000000444444440001bb144444441bb100000000000000000000000000000000dddd000dddddd0077d0dd077007d000000000000000000
555555551111111100000000444444440000110000000001100000000000000000000000000000000000000000dd000000d000007d0000000000000000000000
2222222222222222ddddd000000000005511155111151444cccccc01111100000000222222200000000022222220000000355500000000000000000000000200
222222222222222ccccccd00000000005514544541554405000055c1111110000022222222222000002222222222200003555550000000000000000000020000
22222222222222c5ccccc5500000000015145445445140ddddd00555c01111000200222222200200020022222220020035555555000000000000003333330000
2222222222222c555ccc5c55000000005515444451545dcccccc00055cc111100200200200200200020020020020020035555555000000000000330330033000
2222222222222c5455555c54000000001115411451105ccccc55c00055cc11110200200200200200020020020020020035555555000733300003303300330300
2222222222222c55c4555c54000000001145155154055c5cc5c45c00055c1111020020020020020002002002002002000355555000f037370003003003300300
2222222222222c5455555cc5000000005555111150045c5554c45c00055111110200200200200200020020020020020003555550070077730033333333000300
2222222222222255c455cccd00000000144111440fa45c55554c5c00055111cc020020020020020002002002002002000355555000733f370332200203303300
22222222222222545555c550000000004444444af995cc5555c45c00054111c502002002002002000020020020020020003555000007f7370302002200333300
2222222222233235c4cc5990000000004444440fb99dccc5554c4c00c4111cc50200200200200200002002002002002000355500000888730220022002033000
22222222233332233555a99000000000444400dbbb9055c5555c500c41111cc50200200200200200002002002002002000355500000085300022220020032000
1111122233333322233320000000000000000dbbb000f95cc5452ddd111011c5020020020020020000200200200200200000000000007f300002200222322200
44444123333333332222220000000000000fffbb0000f99522233333dd0111cc0200222222200200002002222222002000000000077785000000222220222220
444444333444333333322200000000000ff999b0000000933333223333d3115c0222000000022200002220000000002000000000777f88500000000000222220
111113333444333333322210000000000f99999000110d3333223333333311050022000000022000000200000002220000000000f7f88f700000000000022222
555533334444333333333311000000000999999311110d32223333344333111500002222222000000000222222200000000000007f00ff770000000000002222
555533344244333333333311000000000999999311111d23333333344433111000000000000000000000000000000000034400000f80ff770000000000000000
555233330244333333333331100000000a999933110dd3333333333444330111000200000002000000000000000000003444000000800ff70000000000000000
5511233322443333333333311000000000dbb33300dd133333333111111001110002202000000000000000000002000034440000000000700000000000000000
5111223322243333333333311000000000db333330d1333333331111111110110000000000000000002820000002202034440000000000700000000000000000
111cc22220224333333333311000000000d333333311333333311111111110000000000000288800208e80000008202234440000000007f000000000007d0000
11cdda99990143333333333210000000b0b3333333333333333111111111100002228800228e8800008e80800028200034440000000008700000000007db0000
1cddcca9990433333233332339900000b003333333333333331111111111101128e88800228ee82002888888028820000344400000000080000000000dd00000
cddccaa9994433333223333333aa9000bbb0333333333333331111111111111188eee8200228e882022888e828ee880003444000000000000000000000600000
ddccccaaa00042222222333333999000bbb03333333333333211111111111111288eee820288e8e8228888228eeee8200034400000000000007d000007600000
dccccccc04dd22444424223322999000bb044433333003302211111111111111028eeee8088eee882eeee8208eeeee80003440000000000007db000007600000
cccccccc45dddd2222220002a999a000bb04444444422222411111111111111108eeeee80eeeee828eeeee8028eeee8200344000000000000db0000076600000
cccccccc5dddddddddddf0000aaa0000bb04444444442222011111111111111128eee7e80eeeee8208e7ee82088eeee800000000000000006db0a01776000000
ccccccc45ddd4dddddddf00000000000111004444444222201111111111111112ee77ee208e77ee008ee77e808ee77e800000000000001000baa010766000000
c4cccc445ddd4dddddddff00000000001111104444442222011111111111111028e777e202e777e008e777e008e777e200000000000010000aa11a7abba01a00
4c4cc4404dddd4dddddddf00000000001111110444422222111111111111111102e777e200e777e000e777e002e777e20000000000011000aa11aa1111a11000
4444440000000000000000000000000011111110444222221111111111111111008e7e80008e7e80008e7e80008e7e800000000000010000a11aa1111aa11000
000000045555555500000005500000005555555554545454122222222222222150000000555555551000000000000001766000000011000111111111aa11a010
000000541444444400000044440000004444444454545454112222222222221154000000444444411100000000000011707700000111000011111111aa110010
00000454115555550000055555500000555555555454545411122222222221115450000055555511111000000000011100777770011100011111111111111110
00005454111444440000444444440000444444445454545411112222222211115454000044444111111100000000111176776677017111111666661116111100
00045454111155550005555555555000555555555454545411111222222111115454500055551111111110000001111170766607017611116688666666661100
00545454111114440044444444444400444444445454545411111122221111115454540044411111111111000011111170700007011761166888877668861110
04545454111111550555555555555550555555555454545411111112211111115454545055111111111111100111111100700000001176066666777688861110
54545454111111144444444444444444444444445454545411111111111111115454545441111111111111111111111100000000000176777777171766666160
00000000444444400000000000000000000001100000000000000000666666600000000000000000666666660000000000000000000000716667777777761160
0000004466666d400000000000000044400004d11000000000000066ddddd6666000000000000066dddddd666000000000000000001007717761111667761660
00000466666dddd44000000000000466640004ddd10000000000066ddddd66ddd60000000000066ddddd666dd600000000000000000017117771111766776600
0000466666dddddd40000000000446666640004ddd11000000006d66ddd66ddddd600000000666ddddd6666ddd66000000000000000a17111711111777676000
00046666d44444ddd40000000004666dd440044dd66100000006dd6dd44444ddddd60000000666ddd44444ddddd60000000000000aa0171117155511711770aa
000411144d66dd44d4004000004666d44ddddd44d6664000006ddd644d66dd44ddd66000006d66d44d6ddd44dddd6000000000000a000711115545557117500a
00000044d66dddd44400440004666d44ddddddd44666d40006d6dd44d66dddd44d66660006dd6644666dddd44d666600000000000a00077111444445555540aa
0000044d6d444d664404d400046dd44ddd444dd64466d4000666d44d66444ddd44d6660006ddd44d66444d6664666600000000000aaaa77711774771444460a0
004414d644ddd446644d6d404dddd4dd44ddd44664dddd406d6dd4d664ddd44dd466dd606dddd4d664ddd44664666d600000000000aaa6677766776771170aa0
04664d664ddddd46dd466d4046dd45dd4ddddd4d654ddd406dd64d664ddddd4ddd4ddd606ddd4dd64ddddd46664ddd60000000000000aa66766677667117da00
466d4d64ddd2ddd4d6466d404ddd4dd4dd212dd4654dd6406ddd4d64dd121dd4dd4ddd60666d4d64dd121dd4dd4ddd60000000000000000666666666777ddd00
466d4664dd212dd46d46dd404dd64d64dd121dd4554d66606ddd4dd4dd212dd4dd4ddd6066664dd4dd212dd4dd4ddd6000000000000000000666666667aadd60
46dd45d4ddd2ddd4dd4ddd404d6646d4dd212dd45d4d66406ddd45d4dd121dd4dd4ddd606d6645d4dd121dd4dd4ddd60000000000000000000bbbbb660000d66
4ddd45d54ddddd45d54ddd404d664dd54ddddd455d46640066d645d54ddddd45d54ddd606ddd45d54ddddd45d54d6d600000000000000000000000bb00000d66
4555d45544ddd44554dd55404d6d445544ddd445d41440006666d45544ddd44554dd55606555d45544ddd4455466666000000000000000000000000000000d66
04555445554445554455540004d4044555444d5d440000000665544555444555445556000655544555444555446666000000000000000000000000000000dd66
04555544555555544555540004400444555555d440000000065555445555555445665600065555445555555445566600000000000000000000000dd777066660
0045555445555544555540000040045445555d441114000000655554455555445566600000655556455555445556600000000000000000000000d667777d6660
00015555440044555554000000000455544444d555540000000655555466445555560000000666666444445555560000000000000000000066777667777ddd00
00011555400045555544000000000045555555555540000000006655566655555660000000066566555555555566000000000000000000006007760777706670
00000155540004555400000000000044555555555400000000000066666555566000000000000665555555555600000000000000000000000077000777066677
00000011540000444000000000000000455555544000000000000000666666600000000000000066555555566000000000000000000000000777000777000777
00000000110000000000000000000000444444400000000000000000000000000000000000000000666666600000000000000000000000000770000770007777
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007700000770077770
__label__
0000000000000000000000000000000000000000000000000000000000000000000000000000000000g000000000000000000000066666666666666666660000
000000000000000000000hhhhhhhhhhhhhhhhhhhhh0000000000000000000000000000000000000ggg0000000000000000000000666666666666666666666000
000000000000000000000hhhhhhhhhhhhhhhhhhhhh00000hh0000000000000000000000000000h0ghh0h000hh000000000000000666666666666666666666000
000000000000000000000hhhhhhhhhhhhhhhhhhhhh0000hhhh0000000000000000000000000000ghhhg000hhhh00000000000000666666666666666666666000
000000000000000000000hhhhhhhhhhhhhhhhhhhhh000hhhhhh0000000000000000000000000000gg0000hhhhhh0000000000000666666666666666666666000
000000000000000000000hhhhhhhhhhhhhhhhhhhhh0000effe00000000000000000000000000000ggg0000effe00000000000000666666666666666666666000
000000000000000000000hhhhhhhhhhhhhhhhhhhhh00000ee0000000000000000000000000000000g0g0000ee000000000000000666666666666666666666000
000000000000000000000hhhhhhhhhhhhhhhhhhhhh00000hh000000000000000000000000000000g0000000hh000000000000000666666666666666666666000
000000000000000000000hhhhhhhhhhhhhhhhhhhhhhhhggghhggghhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh00hh000000000000000066666666666666666660000
000000000000000000000hhhhhhhhhhhhhhhhhhhhhhhhggghhggghhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh00hh000000000000000066666666666666666660000
000000000000000000000hhhhhhhhhhhhhhhhghhhhhhhggghhggghhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh00hh000000000000000006666666666666666600000
000000000000000000000hhhhhhhhhhhhhhhhggggggggggghhggghhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh00hh000000000000000000666666666666666000000
000000000000000000000hhhhhhhhhhhhhhhhggggggggggghhggghhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh00hh000000000000000000066666666666660000000
000000000000000000000hhhhhhhhhhhhhhhhggggggggggghhggghhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh00hh000000000000000000006666666666600000000
000000000000000000000hhhhhhhhhhhhhhhhggggggggggghhggghhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh00hh000000000000000000000066666660000000000
000000000000000000000hhhhhhhhhhhhhhhhggggggggggghhggghhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh00hh000000000000000000000000000000000000000
000000000000000000000hhhhhhhhgggggggggggggggghhhhhhhhgggggggggggggggggggggggggggttttttttttttttttttttttttttttttttt000000000000000
000000000000000000000hhhhhhhhgggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiiiiittt777tttttttttt77ttttttttttttttt000000000000000
000000000000000000000hhhhhhhhgggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiiiiittt7ttt7ttttttt7ttt7ttt7t7t77tttt000000000000000
000000000000000000000hhhhhhhhgggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiiiiittt77tt7ttttttt7ttt7ttt7t7t77tttt000000000000000
000000000000000000000hhhhhhhhgggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiiiiittt7ttt7ttttttt7ttt7ttt7t7t7t7ttthhhhhhhhhh00000
000000000000000000000hhhhhhhhgggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiiiiittt777tt77tttttt77tt77tt77t777ttthhhhhhhhhh00000
000000000000000000000hhhhhhhhgggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiiiiittttttttttttttttttttttttttttttttthhhhhhhhhh00000
000000000000000000000hhhhhhhhgggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiiiiittttttttttttttttttttttttttttttttthhhhhhhhhh00000
000000000000000000000gggggggggggggggghhhhhhhhgggggggggggggggggggggggggggggggggggggggggggggggghhhhhhhh0000000000hhhghhhhhhhh00000
000000000000000000000gggggggggggggggghhhhhhhhiiiiiiiiiiiiiiii11111111111111iiiiiiiiiiiiiiiiiihhhhhhhh0000000000ggghhhhhhhhh00000
000000000000000000000gggggggggggggggghhhhhhhhiiiiiiiiiiiiii11ggggegggggggge11iiiiiiiiiiiiiiiihhhhhhhh00000000h0ghhhhhhhhhhh00000
000000000000000000000gggggggggggggggghhhhhhhhiiiiiiiiiiii11ggghheheehhhheeheg11iiiiiiiiiiiiiihhhhhhhh000000000ghhhghhhhhhhh00000
000000000000000000000gggggggggggggggghhhhhhhhiiiiiiiiii11ggehhegeeggeggegeegegg11iiiiiiiiiiiihhhhhhhh0000000000gghhhhhhhhhh00000
000000000000000000000gggggggggggggggghhhhhhhhiiiiiiiii1gggegeegeggggegegggegghhgg1iiiiiiiiiiihhhhhhhh0000000000ggghhhhhhhhh00000
000000000000000000000gggggggggggggggghhhhhhhhiiiiiiii1gghheeggggeggeggegggggeehhhg1iiiiiiiiiihhhhhhhh0000000000hghghhhhhhhh00000
000000000000000000000gggggggggggggggghhhhhhhhiiiiiiiigghgegegggegegegegggeeeegeghhg1iiiiiiiiihhhhhhhh0000000000ghhhhhhhhhhh00000
0000000000000gggggggggggggggghhhhhhhhggggggggggggggggghgggggeeegeggggggeeggggeegghhgggggggggggggggggghhhhhhhhhhhhhhhhhhhhhh00ggg
hhhhhhhhhh000gggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiighggggegegggeegggegggeegggeggghgiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhhhhh00ggg
hhhhhhh7hhhh0gggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiighggggeeggggggggeggeegeegggggghgiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhhhhh00ggg
hhhhhhh760h00gggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiighgggegggeeegegggegeggegeggggghgiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhhhhh00ggg
hhhhhhhh82070gggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiighegggggeegggeegeegggggeegggeghgiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhhhhh00ggg
hhhhhhh888h00gggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiigheeggegegeggeggggeggggggegegehgiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhhhhh00ggg
hhhhhhh7i2000gggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiigheegeeggeggggeggegggegggegegghgiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhhhhh00ggg
hhhhhhh200h80gggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiighegegegeeegeggeegegegegegegeghgiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhhhhh00ggg
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhggggggggggggggggggggggggghegegegegggeeggggegegggeeeggehggggggggggggggggggggggggghhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiighegegegeeegegegegeggeggegeggehgiiiiiiiiiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhh
hhhhhghhhhhhhghhhhhhhhhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiiggegegegegggegegegegggegegeeehhgiiiiiiiiiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhh
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiiigggggegegggegegegeeggeeggghhgggiiiiiiiiiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhh
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiiiiiggheheeegeeegeeegeegghhhgggiiiiiiiiiiiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhh
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiiiiiiigggghhhgggggggghhhhggggiiiiiiiiiiiiiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhh
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiigggghhhgghhhgggggiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhh
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiigggghhggggiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhh
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhhhhhgggghhhhhhhhhhhhhhhhhhhhhhiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiighhhhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiggggggggggggggggggggggggggggggggggggggggggggggggiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiggggggggggggggggggggggggggggggggggggggggggggggggiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiggggggggggggggggggggggggggggggggggggggggggggggggiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiggggggggggggggggggggggggggggggggggggggggggggggggiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiggggggggggggggggggggggggggggggggggggggggggggggggiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggggggggggiiiiiiiiiiiiiiiiggggggggggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihgggggghhgggggghiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihgggggghhgggggghiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiggggggggiiiiiiiihgggggghhgggggghiiiiiiiiggggggggiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiggggggggiiiiiiiihgggggghhgggggghiiiiiiiiggggggggiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiiiggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggiiiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
igggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
i1ggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihgggggghhgggggghiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
iihgggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihgggggghhgggggghiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ihhgggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
ggggggggggggggggggggghhhhhhhhiiiiiiiiiiiiiiggggggggggiiiiiiiihhhhhhhhhhhhhhhhiiiiiiiiggggggggggiiiiiiiiiiiiiihhhhhhhhggggggggggg
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhghhhhhhhghh
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
ggggggggggggggggggggg2222igggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggg2tttttgigggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggg2222ggtgigti2igggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggg2ttttiggggiggtt22ggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
ggggghhhhhhhhftttttttttttttttt82ggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggghhhhhhhhhhhhhhhhhhhhhhhhggg
ggggghhhhhhh6ttiggitttttttiggitt6gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggghhhhhhhhhhhhhhhhhhhhhhhhggg
gggggghhhhhhhiig65gitttttig65gi2gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggghhhhhhhghhhhhhhghhhhhhhggg
gggggggggggggggg55giiiiiiig55ggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
ggggggggggggghhhhhhhhhhhhhhhhhhhhhhhhgggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggghhhhhhhhhhhhhhhhhhh
ggggggggggggghhhhhhhhhhhhhhhhhhhhhhhhgggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggghhhhhhhhhhhhhhhhhhh
gggggggggggggghhhhhhhghhhhhhhghhhhhhhggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggghhhhhhhghhhhhhhghh
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg

__gff__
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__map__
0000000000000000000000004600000000460000000000000000004150005150005150510050515061404340404340404340414173737373737373737373737373737373737373737373737373737373737373737373737373737373737373737373737373737373737373737340404040404040404040404040404000000000
0000000000000000000000515550505050560000000000000000514150005150004150410050505061434343434343434343414140717171717171717171717171737373737373737171717171717171717171717171717171717171717171717171717171717171717171717140404040404040404040404040404040000000
0000000000000000000041415043434343500000000000000000005050515151514141415141414161444344444344444344414141727272727272727272727272556060606060557272727272417272727272727241727272727272727272727272727272727272727272727241414100000000000000000000004040000000
0000000000000000004141504343434343435000000000000000005050415040544141414141415061404340404340404340414141720000007200000072000000556060606060550000007200410072000000720041007200000072000000720000007200000072000000720041414100000000000000000000004040000000
004600000000000041415043434343434343435050004141524343434343434343434541414550506143434343434343434341414100000000000000000000000055c1c4c4c4c9550000000000410000000000000041000000000000000000000000000000000000000000000041414141000000000000000000004040000000
0056000000005151515043434343434343434343505050415442524341415243414455414155505061444344444344444344414141000000000000000000000000407373737373400000000000410000000000000041000000000000000000000000000000000000000000000041414141000000000000000000004040000000
0056000000004141415040405151515151514040504141434343434343434343434351515151515061404340404340404340414141000000000000000000000000005441554152000000000000410000000000000041000000000000000000000000000000000000000000000041414100000000000000000000004040000000
0056000000004141415040444143404043414240504141405243434343424150524354544354544361434343434343434343414141000000270000000000002600cb5441554152ca00000027cb41ca0000250000cb41ca0026000000000000000000002700000000000000000041414100000000000000000000004040000000
61560000000041414150404441406161404142405041414442524354444441505254544354414141614443444443444443444141410000c05050606060507070505070707070705050707050505050507070705050505050707050507070505060606050707050507070c8000041414100000000000000000000004040000000
515600000050414141504040414061614041404050414144425243544444415051515151515151516140434040434040434000004100c0c55050505050505070705050505050505070705050505050505050505050505050505050505050505050505050505050505050c5c80041414100000000000000000000004040000000
4141414141414141415040444140616140414240504141404243434340424150424244435444444461434343434343434343000041c0c5c55050505050505050507070707070707050505050505050505050505050505050505050505050505050505050505050505050c5c5c841414100000000000000000000004040000000
7070707070707070707070707070707070707070707070707070707070707070707070707070707061444344444344444344000041c1c4c4c3720000007200004100720000007200410000cb7373737373737373737373ca0000004100000072000000410000007200c2c4c4c941000000000000000000000000004040000000
707070707070707070707070707070707070707070707070707070707070707070707070707070706140434040434040434000004141c1c4c4c300000000000041000000000000004100004160605260606060605460604100000041000000000000004100000000c2c4c4c94141000000000000000000000000004040000000
51515151515151515151515151515151515151515151515151515151515151515151515151515151614343434343434343430000414141c1c4c4c3000000000041000000000000004100cb41606052606060606054606041ca0000410000000000000041000000c2c4c4c9414141000000000000000000000000004040000000
5141414141414151515141414141414141414151515141414141414141414141414141414151515161444344444344444344000041414141c1c4c4c300000000410000000000000041cb417373524343434343434354737341ca004100000000000000410000c2c4c4c941414141000000000000000000000000004040000000
515141414141414151515141414141414141414151515141414141414141414141414141414151516140434040434040434000004141414141c1c4c4c30027cb41ca26002500cb41737373404443434343434343434342407373737341ca25002426cb41cac2c4c4c94141414141000000000000000000000000004040000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044505050505050505050505050505050505050507070505050507070707070707050505050707050505050505050505050505050505050505042000000000000000000000000004040000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044505050505050505050505050505050505050707070505050505070707070705050505050707070505050505050505050505050505050505042000000000000000000000000004040000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044505050505050505050505050505050507070707070705050505050505050505050505070707070707050505050505050505050505050505042000000000000000000000000004040000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044505050505050505050505050505050505070707070707070505050505050505050707070707070705050505050505050505050505050505042000000000000000000000000004040000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041414141414141414141414141414141414141414141414141414141414141414141414141414141414141414141414141414141414141414141000000000000000000000000004040000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041727272727272727272727241417272727272727272727272727272727272727272727272727272727241417272727272727272727272727241000000000000000000000000004040000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410000000000000000000000414100000000000000c472c47272c2c4c4c4c4c37272c472c4727272720041410000000000000000000000000041000000000000000000000000004040000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000041410000000000000000000000c2c4c2c4c4c3c4c300004141414141410041410000000000000000000000000041000000000000000000000000004040000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000404000000000000000000000c2c4c2c4c4c4c4c3c4c3000000000000000040400000000000000000000000000000000000000000000000000000004040000000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004040000000000000000000c2c4c2c4c4c4c4c4c4c3c4c30000000000000040400000000000000000000000000000000000000000000000000000004040000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040400000000000000000c2c4c2c4c4c4c4c4c4c4c4c3c4c300000000000040400000000000000000000000000000000000000000000000000000004040000000
00005050252750502624505027005050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000404000000000000000c2c4c2c4c4c4c4c4c4c4c4c4c4c3c4c3000000000040400000000000000000000000000000000000000000000000000000004040000000
5050505050505050505050505050505050507172505000000000000000000000000000000000000000000000000000000000000000000000000000000000000040405050505050505050505050505050505050505050505050505050505040400000000000000000000000000000000000000000000000000000004040000000
4141414141414141414141414141414171724141415000000000000000000000000000000000000000000000000000000000000000000000000000000000000040404040404040404040404040404040404040404040404040404040404040404040404040404040404040404040404040404040404040404040404040000000
0000000000000000000000000000000041414141414100000000000000000000000000000000000000000000000000000000000000000000000000000000000040404040404040404040404040404041414141404040404040404040404040404040404040404040404040404040404040404040404040404040404000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041414141414141414141414141414141414141414141414141000000000000000000000000000000000000000000000000000000000000000000000000000000
__sfx__
010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
010e00200c073000000c0730c0630c0730000000000000000c073000000c0730c0530c0730000000000000000c073000000c0730c0630c0730000000000000000c073000000c0630c0530c073000000000000000
010e002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040740407307074070730b0740b07300000
011c0020111220c1120f11211122000000c1220f1120c112111120c1120f11211122000000c1220f1120c1120c112071120a1120c12200000071220a112071120c112071120a1120c12200000000000000000000
010e000013135000001314500000131250000013125000001312500000131350000013145000001f1141f1121f125000001f1121f1121f11500000181121811200000000001a1120000021112211150000000000
110e002013135000001314500000131250000013125000001312500000131350000013145000001f1101f1101f125000001f1101f1101f11500000181121811200000000001a1120000021112211150000000000
011000200c073000000c0730c07300000000000c073000000c073000000c0730c073000000000000000000000c0731207317073120730c0730000000000000000c073000000c0730c07300000000000000000000
010700200c073000000000000000000000000000000000000c073000000000000000000000000000000000000c073000000000000000000000000000000000000c07300000000000000000000000000000000000
010700200214002120021100014000120021400212002110051400512005110041400412004110000000000002140021200211000140001200000000000000000514005120051100414004120041100000000000
010700000014000120001150414004120041200411500000000000214002120051400512005110000000714007120021400212002120021100000013050041400412002140021200212002110000000000004140
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
011800000e5500c5500b55007550095500000009550105500e5500e5500c5500c5500b5500b550000000b550000000b5500e550000000e550000000c5500b5500b550000000b5500b550000000b5500000000000
011000000e5500c5500b55007550095500000009550105500e5500e5500c5500c5501b55019550000000b550000000b5500e550000000e550000000c5500b5500b550000000b5500b550000000b5500000000000
01181c001755015550145501055012550125501955019550175501755015550155501455014552145521755017550155501455012550105501055012550215552055521555205552155500000000000000000000
011807001255012550215502055021550205502155000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
010c00001555015550155501555019550195501955019550000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
011000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
010100000956000570005700077000770007700d0401803020020270102b0101c0101400011000100000f0000f0000f0000f0000f0000f0000f0000f0000f0000f0000f0000f0000000000000000000000000000
00010000191501555011750100401004010030100201102012020140201501017010180101a0101c0101e0101f71021510221102410025300262002720028400294002a6002b6002b6002c4002c4002c4002d200
0001000011530070500217002670067600c04011120153301671014000115000e5000b7000a7000a7000b7000c7000e7000f7000f7000f7000e7000d7000c7000c7000c7000c7000d7000d7000d7000d7000d700
__music__
01 41024345
00 01024344
00 01024344
00 01024345
00 01024345
01 01020345
00 01020344
00 01020344
00 01020344
00 01020305
02 05020301
00 05020301
00 05020301
02 45020301
03 07084344
00 45424344
00 06074344
00 45424344
00 45424344
00 45424344
01 0d4c4344
02 0e424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344
00 45424344

