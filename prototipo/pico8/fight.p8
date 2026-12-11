pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
function _init()
poke(0x5f2e, 1)
poke(0x5f2c,3)
 ⧗,🐱x,🐱y,cx,cy,
 noinput,fireoff,blots,spwn_trkr
  =0,0,0,0,0,
   true,0,{},3
 pal0=split"128,129,1,130,2,6,7,8,9,4,5,141,13,14,15"
 --palstrobo()--pal(pal0,1)
	
 _upd,_drw=_upd1,_drw1
 --_upd=_upd2pre
-- _upd=_upd3pre
--_drwovr=_drw3ovr
 -- _upd=_upd4pre
--  _upd=_upd5pre
--if(dget(0)==2)_upd,_drwovr=_upd6pre,_drw3ovr
 --_upd=_upd6pre
 -- _upd=_upd7pre
--  _upd=_upd8pre
wipe()
end
function _update60()
 ⧗+=.0625
	if(not pause)for s in all(█s)do s:upd()end
 if(_upd)_upd()
end
function _draw()
 cls()drwclub()
 if(_drw)_drw()
 for b in all(blots)do
  --[[if _upd==_upd8 and intro then
   b[1]+=b[1]>226 and -1 or 1
   b[2]+=b[2]>110 and -1 or 1
  end--33tokens]]
  pal()
  ovalfill(b[1]-3.5,b[2]-1,b[1]+3.5,b[2]+1,4)
  palstrobo()
 end
 sort(█s,function(a,b)--YsORTING
			 	return a.y>b.y+1 end)
 for s in all(█s)do s:drw()end
 for s in all(░s)do s:drw()end
 if(_drwovr)_drwovr()
 runcors()
 --print(🐱♥,cx+4,cy+3,7)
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
			_winperc=0 
			fillp""
			while _winperc<1 do
				if(_winperc>.2)fillp(⌂)
				if(_winperc>.4)fillp(♥)
				if(_winperc>.65)fillp(ˇ)
				rectfill(0,0,327,cy+64-64*_winperc,0)
				rectfill(0,cy+64+64*_winperc,327,127,0)
				_winperc+=1/32 yield()
			end
			fillp""
		end))				
end
-->8
--🐱
--🐱=nil
🐱ac,🐱ac⧗,punch,
combo,combox,comboy,🐱
  =1,0,0,0,2,48
function m🐱(x,y,flpx,xmin,ymin,xmax,ymax) 
	--if(🐱)🐱:chst"idl"
	s=🐱 or m█(x,y,1,"idl","🐱")
--	printh("m🐱("..x..","..y..",xmin,ymin,xmax,ymax,flpx")
	🐱♥,s.x,s.y,
	s.xmin,s.ymin,s.xmax,s.ymax,
	s.flpx,s.inv=
	 5,x,y,xmin,ymin,xmax,ymax,flpx,1
	if y>=60 and y<=78then
 	s.xmin,s.ymin,s.xmax,s.ymax
 	  =22,64,420,83
	elseif y>=124 and y<=156then
 	s.xmin,s.ymin,s.xmax,s.ymax
 	  =2,128,440,160
	end
	s.upd=function(s)
		s:█upd()
		local x,y,--🐱ac es var global
		ax,ay,dx,dy,
		st,tst=					s.x,s.y,
														0,0,🐱ac,🐱ac,
														s.st,s.tst

		if combo⧗ then
		 combo⧗-=.03125
		 if(combo⧗<0)combo,combo⧗=0
		end
		if (st=="off")return
		if (st=="idl" or st=="wlk")
		   and noinput==nil
		then
		 if(btn(❎))s:chst"pow"sfx(59)
		 if(btnp(🅾️))s:chst"rol"sfx(62)
			if(btn(➡️))ax,flpx=1
			if(btn(⬅️))ax,flpx=-1,true
			if(btn(⬆️))ay=-.8125-- 2 look
			if(btn(⬇️))ay=.8125--+accurate
	  --ax,ay=ax/2,ay/2
		end
	 if st=="idl" then
			if(ax!=0 or ay!=0)s:chst"wlk"
			🐱ac,s.ax,s.ay=0,0,0
	  --trying out noinput here
	 elseif st=="wlk"then
	 	🐱ac=1
	 	if tst%.25==0then
	 	m_dust(x,y,
	 	    flpx and-rnd() and rnd(),
	 	    -rnd())
	 	end
	 	if(ax==0 and ay==0)s:chst"idl"
	 elseif st=="hit"then
	  🐱ac,noinput=1,true
	  noinput=true
	  if(tst<.75)ax,dx=1,s.flpx and 1.5or -1.5
	  if(tst==.03125)🐱♥-=1
	  if tst==.75 and 🐱♥<1then
	   s:chst"ded"
	  end
	 	if tst>2then
	 	 s:chst"idl"
	 	 s.inv,noinput=4
	 	end
	 elseif st=="ded"then
	  if(tst>5)load("fight")
	 elseif st=="rol"then
	  ax=1
	  local delta=3.5-(tst*3)
	  if(btn(⬅️))s.flpx=true
	  if(btn(➡️))s.flpx=nil
	  dx=s.flpx and -delta or delta
	  if(tst==.03125)s.inv=.5
	  if(tst>1)s:chst"idl"bounce=nil
	  if tst<.2 or tst>.7 and tst%.05>.03
	  then
	  	 	m_dust(x,y,
	 	    flpx and-rnd() and rnd(),
	 	    -rnd(2)-1)
	 	end
	 	if tst>.35 and tst <.8then
	 	 if btnp(❎) then sfx(62)
		 	  m_circles(x,y)
		 	  if bounce then 
		 	   bounce+=1
	 	   else	bounce=1 end
	  	  m_puff(x,y-4)
		 	  s.tst,shk=0,7--this resets
		 	  😐=closest█(s,😐s)
			   if 😐 and dist(s,😐)<12
			   -- and 😐.typ!=41 
			    and 😐.typ!=168 
			    then
				   😐:chst"hit"
				   combo+=1combo⧗=5
				   flip()
				  end
		 	end	
	 	end
	 	
	 elseif st=="pow"then
   if(tst==.125)punch+=1 
	  if(s.tst>.5)s:chst"idl"
	  local 😐ls,😐rs={},{}
	  for e in all(😐s)do
	   if e.st!="hit" and
	     (e.typ==12 or e.typ==41)
	    then--only nmes
		   if e.x<🐱x then add(😐ls,e)
		   else add(😐rs,e)end
	   end
	  end
	  local 😐,hitany=nil,nil
	  if s.flpx then
	   😐=closest█(s,😐ls)
	   if 😐 and dist(s,😐)<17then
		   if 😐.st=="fed"then
--move to enemy---------^hacky
		    e=m😐(😐.x,😐.y,4)
		    e:chst"up"
		   end
		   😐:chst"hit"
		   😐.ax,shk=-2.5,1
		   s.x+=1 hitany=1
		  end	if(not hitany)s.x-=.0625
	  else
	   😐=closest█(s,😐rs)
	   if 😐 and dist(s,😐)<17then
		   if 😐.st=="fed"then
		    e=m😐(😐.x,😐.y,4)
		    e:chst"up"
		   end
		   😐:chst"hit"
		   😐.ax,shk=2.5,1
		   s.x-=1 hitany=1
		  end	if(not hitany)s.x+=.0625
	  end
	  
	  if hitany then flip()
	   combo+=1combo⧗=6
	   --printh("combo:"..combo)
	  else s.x+=.0625 end
		  
	 elseif st=="mov"then
	  noinput=true
-- [[---mine
	  if s.tx==nil and s.ty==nil then
	   s:chst"idl" noinput=nil
	  else --tx and ty
			 if s.ty then
				 if abs(s.ty-🐱y)>.5then 
				  s.y+=(🐱y-s.ty>0 and -1 or 1)
				 else 
				  s.y=s.ty 
				  if s.ty2 then 
				   if(s.tx2==nil)s.ty=s.ty2 s.ty2=nil
				  else s.ty=nil end 
				 end
				end
				if s.tx then
				 if abs(s.tx-🐱x)>.5then 
				  s.x+=(🐱x-s.tx>0 and -1 or 1)
				 else 
				  s.x=s.tx 
				  if s.tx2 then 
				   s.tx=s.tx2 s.tx2=nil
				  else s.tx=nil end 
				 end
				end	  
	  end
	 end--elseif mov]]


 	if(ax*ay!=0)ax*=0.707 ay*=0.707
		
 	for 😐 in all(😐s) do-----cols
 	 local 😐st=😐.st
  	if 🐱.st!="hit"--bump into 😐
  	   and not 🐱.inv
  	   --[[and 😐st!="dwn"--invert!!
  	   and 😐st!="up"
  	   and 😐st!="hit"
  	   and 😐st!="run"
  	   and 😐st!="ded"
  	   and 😐st!="spw"
  	   and 😐st!="off"]]
  	   and (
  	   😐st=="idl" or 
  	   😐st=="fed")  
  	   then
				if col➡️(s,😐)and ax>.025 and 😐.x>s.x then--to the right
					ax=0
				elseif col⬅️(s,😐)and ax<-.025 and 😐.x<s.x then--to the left
					ax=0
				end--col⬅️➡️
				if col⬇️(s,😐)and ay>.025 and 😐.y>s.y then--to top
					ay=0 
				elseif col⬆️(s,😐)and ay<-.025 and 😐.y<s.y then--to the bottom
					ay=0 
				end--col⬆️⬇️
	 	end
  end--cols
		s.x+=ax*dx*🐱ac
		s.y+=ay*dy*🐱ac
		if st!="mov"then--don'tlimit
			s.x=mid(s.xmin,s.x,s.xmax)
			s.y=mid(s.ymin,s.y,s.ymax)
		end
		--upd globals:
  s.ax,s.ay,s.flpx,🐱x,🐱y,🐱flpx
   =ax,ay,flpx,s.x,s.y,flpx
	end
	s.drw=function(s)
	 s:█drw()
	 --palstrobo()
	 pal()
	 local sp,st,tst,x,y,flpx=33,s.st,
	   s.tst,s.x,s.y,s.flpx
	 if st=="ded"then
   sspro(32,56,24,8,cx+32,cy+100-tst*16,72,16)
	  sp=48 
	 end
	 if (st=="off")return
	 if(st=="idl")sp=33+tst*3%3 
	 if st=="wlk" then
	  local dirsp=0
	  if s.ax!=0 then
	   dirsp=0
	  else
	   if(s.ay>0 or btn(⬇️))dirsp=4
	   if(s.ay<0or btn(⬆️))dirsp=8
	  end
	  sp=49+tst*4%4+dirsp
	 elseif st=="hit" then
	  if(tst==.0625)sfx(58)show♥=0.0625
   if(tst<.4and tst%.1<.0625)m_circles(s.x-2+rnd(4),y+rnd(4)-2)
   if tst>1.4 then sp=52
   elseif tst>.35 then 
    sp=48
   else sp=32 end
   if (tst<.5 and tst%.25<.2) 
   or (tst>1 and tst%.25<.2and tst<1.75)then
    for i=1,15do pal(i,tst%.25>.125 and 7or 0)end
   end
   if tst>0 and tst<=.675then
    y+=-36*(1-(tst*2-1)^2)*(1-tst*2*.9)^2  
   end
   if(tst==.675 or tst==.0625)shk=5
	 elseif st=="rol"then
	  if(tst<.25)m_dust(x,y-3,rnd(4)-1,rnd(4))
	  sp=17+tst*12%3 
   y+=-8*(1-(tst*4%2-1)^2)
   if(bounce and bounce>1)pal(5,4)pal(13,⧗%1>.5and 5or 8)pal(12,5)
	 elseif st=="mov" then
	  sp=49+tst*8%4 +(not 🐱.tx and 8or 0)
	  if(s.tx)flpx=x>s.tx
	 end
	 if(st=="pow")sp=61+punch%3
--	 if(s.fir)spr(168+tst*8%4,x-4,y-11,1,2)
	 if not s.inv or s.inv%.25>.1
	    or st=="rol"then
		 spro(sp,x-4,y-8,1,1,flpx,s.fir and tst%.5>.25 and 8 or nil)		
		end
		palstrobo()
	 if st=="pow"then--fx
		 palstrobo()
	  sspr(48+tst*6\1*8,32,8,16,
     x-5+((flpx and-2or 2)*tst)*16,
     y-17-1.5+rnd(3),16,32,flpx
   )--]]
	  pal(13,12)pal(7,14)
	  -- [[
	  sspr(48+(tst+.125)*6\1*8,32,8,16,
	        
		    x-5+((flpx and-1or 1)*tst)*12,
		    y-17-1.5+rnd(3),16,32,flpx
		    )
--[[
	  spr(70+(tst+.125)*6,
	    x-4+((flpx and-1or 1)*tst)*16,
	    y-12.5+rnd(3),1,2,flpx)
   palstrobo()
	  spr(70+tst*6,
	   x-4+(flpx and-3or 3)+((flpx and-1or 1)*tst)*16,
	   y-12.5+rnd(3),1,2,flpx)
--]]
  end
  if show♥ then
  	for i=1,min(🐱♥,show♥*5) do
		  printo("♥",🐱x+i*7-6-🐱♥*3.5,🐱y-show♥*6-12+(show♥\.2%5==i and -1.75 or 0),8)
		 end show♥+=.03125
		 if(show♥>4)show♥=nil
  end
 -- pset(x,y,8)
		--print((⧗\1)..":"..x\1 ..","..y\1 ,x,y-10,7)
	end
-- s.destroy=function(s)s:destroy()end
	🐱,🐱x,🐱y=s,s.x,s.y
end
-->8
--draw
--function _drw0()
--cls(1)rectfill(2,20,62,60,0)
--end
function _drw7()
 if fireoff>40then
  local d=1-(🐱y<99 and -1 or 1)*(⧗%3\1)/24--up arrow
		sspro(120,72,8,8,216,(🐱y<99and 82or 140)*d,24,24,nil,🐱y<99)  
 end
 if intro and intro<4 then
  drwher()
  printo(sub("cATCH ME, IF YOU DARE",1,intro*8),170,12,8)
 end
 camera128()
end
function _drw6()
 if 🐱y<121 then
  for x=2,424,422 do
   sspro(120,72,8,8,x,88*(1+⧗%3\1/24),24,24,nil,1)
  end
 end
 if ⧗<18then
  printo(sub(⧗<9and"aND THAT'S MY CUE TO LEAVE"or"         bAAAAAT!",1,⧗*4%36),72,18,14)
  if ⧗>13 then
   spro(41+⧗*3%3,⧗*12-25,20,1,1)
  end
 end
 if(⧗\.5==24)m_puff(120,24)shk=2
 camera128()
end
function _drw5() 
 if ⧗>1 and ⧗<18then
   printo(sub(⧗<9and"  tHIS eNCORE'S LOADING..."
                  or"       aND IT'S fIRE!",
                  1,⧗*4%36),68,18,14) 

 end
 if fireoffup then
	 for i=min(fireoffup\1,10),⧗>16 and min(⧗*2-32,9)or -1do
	  spr(168+(⧗*2+i)%4,((i<5) and 17 or 420)-i%3,50+(i%5*4),1,2)
	 end
 end
 camera128()
end
function _drw4()
 if 🐱y>121 then
  local d=1-(⧗%3\1)/24--up arrow
  for x=36,386,350 do
			sspro(120,72,8,8,x,100*d,24,24)  
		end
 end
 camera128()
end
function _drw3()
 --firewall (fireoff to turn off)
 for i=32+fireoff,86,4do
  spr(168+(⧗*2+i/8)%4,i-2+(i>58 and 328 or 0),114-(i/8%2),1,2)
 end
  if 🐱 and 🐱.st=="wlk"--fire burns
    --and 🐱y>120 and 🐱y<132
    and 🐱y\12==10
    and(
    (🐱x>24 and 🐱x<64)
    or(🐱x>384 and 🐱x<418)
    )then
  🐱.fir=3 🐱:chst"hit"
 end
 camera128()
	if(peek(0x5f2c)>0)camera(156,38)
end
function _drw2()
	if ⧗>5 and ⧗<9then
		printo(sub("i SEE...",1,(⧗-5)*8),
			       🐱x+5,🐱y-12,13)
	elseif 🐱 and ⧗>10.5 and ⧗<20then
	 printo(sub("iT'S GONNA BE\nONE OF\nTHOSE NIGHTS",1,(⧗-10.5)*33),
			       🐱x-2,🐱y-25,13)

	end
	camera(cx+46,cy+60+((⧗\1==3or ⧗\1==0)and rnd(3)-1.5 or 0))
end
function _drw1()
	cls()pal()pal(pal0,1)
	if not _btnprs then
 	spr(128,-40+min(40,⧗*⧗),14,8,4)
 else 
	 cls(⧗%1>.65 and ⧗%3+6 or 0)
	end
	if ⧗>7 and ⧗%1.5>.35 and not _btnprs then
	 ?"pRESS x TO PUNCH",1,52,14
	end
end
function _drw3ovr()
	rectfill(-1,82,446,83,4)--barandal
	rectfill(-2,84,447,89,1)
 if combo>1 and not pause then
  local d,dd=combo⧗>3 and 1 or (combo⧗/3)^.7,0
  local r=combo⧗>4.75 and rnd(2)-1 or 0
  local rr=combo⧗>4.75 and rnd(2)-1 or 0
	 local tx,ty=cx+(🐱flpx and 60or 2),
	            -- cy+(🐱.y>120and 28 or 84)
	             cy+(🐱y>120and 4 or 108)
	 local delta=abs(tx-combox)	 
	 if delta<1 then combox=tx
	 else
   combox+=delta/4*(tx>combox and 1 or -1)
	 end
  delta=abs(ty-comboy)	 
	 if delta<1 then comboy=ty
	 else
   comboy+=delta/16*(ty>comboy and 1 or -1)
	 end
	 local xx,yy,d2=combox,comboy,1-d
	 sspr(56,56,24,8,xx+d2*24+(combo<10 and 🐱flpx and 9 or 0),yy,48*d,16*d)
	 xx+=r yy+=rr --vibrate number
	 if combo<10 then
	  n=combo --xx-=9
	  if(not 🐱flpx)xx-=9
	 else
	  n,nn=combo%10,combo\10
	  sspro(96+nn*3,80,3,8,xx+33+17*d,yy+dd,6*1.25*d,16*1.25*d) 
	 end
 	sspro(96+n*3,80,3,8,xx+34+25*d,yy+dd,6*1.25*d,16*1.25*d) 
 end-- END COMBO
 
 local ⧗⧗=⧗-8
 if _upd==_upd3 and ⧗⧗>0and ⧗⧗<18then
  local ss=⧗⧗<9and"      fEAST!" or"fEAST MY dARLINGS!"
  if(⧗%1.2>.4 and ⧗%17<9)pal(14,15)
  drwher()
  printo(sub(ss,1,(⧗⧗)*4%36),cx+58,cy+4,8)
 end  
 
 if _upd==_upd6 and p⧗ then
  ⧗⧗=⧗-p⧗    
  if ⧗⧗>1 then
	  if(⧗⧗%1.2>.4 and ⧗⧗%10<7)pal(14,15)
	  drwher()
	  printo(sub(⧗⧗<10 
	     and"tHIS PLACE EATS HEROES"
	    or"aND YOU SMELL LIKE TACOS"
	  		,1,⧗⧗*4%40),164,36,8)
  end
 end
 if outro then
  if p2⧗ then
   ⧗⧗=⧗-p2⧗
   --if ⧗⧗>1 then
	   if(⧗⧗%1.2>.4 and ⧗⧗%10<7)pal(14,15)
	   drwher()
	   printo(sub(⧗⧗<10
	     and"i LIKE MY MEAT WELL DONE"
	    or"tIME TO TURN THE HEAT UP"
	  		,1,⧗⧗*4%40),165,cy+8,8)
	  --end
	 end 
 end
end
function drwher()
 rectfill(cx+67,cy+2,cx+116,cy+50,10)
 pal(3,0)
 sspro(96,96,32,32,cx+50,cy,64,64)

end
function drwclub()
	local yy,ani=6,⧗%8<2 and 0 or ((⧗*2%4)\1)*3
	--pal(5,2)pal(4,1)	pal(13,4)pal(12,3)pal(6,5)
	pal(split"1,2,3,1,2,5,7,8,9,10,11,3,4,14,15")
 --fans
	for x in all{52,227,356}do circfill(x,31+yy,12,⧗/2%2+1)end
 for x in all{41,216,345}do spr(208+ani,x,20+yy,3,3)end

 palstrobo()
	map(52,0,-9)
	--lucrecia
 
 srand(⧗\.75)--make her dance
 --lucup`s a global that rise`er
 local sp,lup=100+rnd(6),lucup or 0
 if(⧗>7and ⧗<40and _upd==_upd3)sp=1
 if(outro)sp=1
 spro(sp,223,104-lup,1,1,⧗%24>12and ⧗>36,nil,split"1,2,3,4,5,6,0,8,15,8,11,12,13,14,7")
 palstrobo()
 for i=199+fireoff\8*8,min((⧗+7)*18,247),6do--fire dance
  spr(168+(⧗*2+i/8)%4,i,97-sin((i-199)/97)*16,1,2)
 end--fire
 if   _upd!=_upd8
    and 🐱 and 🐱.st=="wlk"--fire burns
    and 🐱x>216 and 🐱x<236 
    and 🐱y>120 and 🐱y<132then
  🐱.fir=4 🐱:chst"hit"
 end
 
	for i=9,13 do--cages 
	 if (i!=11)then
		 local yy=i%3>1 and 20+3 or 20+6
			line(i*32+1,20,i*32+(⧗+i)%3,yy,2)
			spr(136+(⧗+i/8)%2\1*2,-7+i*32,yy,2,2,⧗/8%2>1)
	 end
	end
	for i=2,12 do--cages
	 if (i<6 or i>8)then
		 local yy=i%3>1 and 93 or 96
			line(7+i*32,89,7+i*32-1+(⧗+i)%3,yy,2)
			spr(136+(⧗+i/8)%2\1*2,0+i*32,yy,2,2,⧗/8%2>1)
	 end
	end
	local s=38+⧗*1.5%2
	for oy=0,80,80 do
	 ? "t\n|\n|",109+oy,15+oy,2
	 ? "t\n|\n|",133+(oy>0 and 128 or 0),15+oy,2
	 local by=24+(oy>0 and 80 or 0)
	 spr(s,107+oy+sin(⧗/16%1)*4,by-(⧗%8>2 and 0 or cos(⧗/8%1)*2),1,1,⧗%4>2)
	 spr(s,131+(oy>0 and 128 or 0)-sin((⧗/16+.25)%1)*4,by-(⧗%8<2 and 0 or cos((⧗/8+.5)%1)*2),1,1,⧗%4<2)
	end
	
	if (_upd!=_upd6 or ⧗<13)
	   and _drw!=_drw7 then
	 spr(2+⧗*1.5%2,118,24,1,1,⧗%8<4)
	end
	--[[pole up
	?"t\n|\n|",109,15,2
	?"t\n|\n|",133,15,2
	spr(38+⧗*1.5%2,107+sin(⧗/16%1)*4,24-(⧗%8>2 and 0 or cos(⧗/8%1)*2),1,1,⧗%4>2)
	spr(38+⧗*1.5%2,131-sin((⧗/16+.25)%1)*4,24-(⧗%8<2 and 0 or cos((⧗/8+.5)%1)*2),1,1,⧗%4<2)
 --dj
	if _upd!=_upd6 and _drw!=_drw7
	   or ⧗<13 then spr(2+⧗*1.5%2,118,24,1,1,⧗%8<4)
 end
	--pole down
	?"t\n|\n|",109+80,95,2
	?"t\n|\n|",133+128,95,2
	spr(38+⧗*1.5%2,107+80+sin(⧗/16%1)*4,104-(⧗%8>2 and 0 or cos(⧗/8%1)*2),1,1,⧗%4>2)
	spr(38+⧗*1.5%2,131+128-sin((⧗/16+.25)%1)*4,104-(⧗%8<2 and 0 or cos((⧗/8+.5)%1)*2),1,1,⧗%4<2)
--]]
 --logos
 spr(74,-8,105,4,3)
 spr(74,423,105,4,3)
 --jacket
 srand(1)
 for i=0,420,20 do--82 tkn,improv
  local xx,yy=i+rnd(24),129+rnd(24)
		spr(83,i+4+xx,yy)
		?rnd()>.5 and "、"or",",i+rnd(99),yy-rnd(7),3
	end
	srand(⧗)
end
function palstrobo()
	 pal()pal(pal0,1)---strobo
	 pal(4,⧗*.5%3+3)--repetido
	 pal(5,⧗*.5%3+2)
	 local arrcols=split"4,5,140"--escenario
	 pal(10,arrcols[(⧗*.5\1%3)+1])	
	 pal(2,4-⧗*.75%2)--carpet	
end
function camera128()
 if shk then
  shk*=.75
	 camera(cx+rnd(shk*2)-shk,cy+rnd(shk*2)-shk)
	 if(shk<.125)shk=nil
	else
	 camera(cx,cy)shk=0
 end	
end
-->8
--update
--[[spwnxs,spwnys=split"",split""
xmin⬆️,ymin⬆️,
xmax⬆️,ymax⬆️,
xmin⬇️,ymin⬇️,
xmax⬇️,ymax⬇️=22,56,416,74,
              -2,120,440,152

function _upd0pre()
	noinput,_upd=nil,_upd0
	m😐(40,30,41,"fly")
	m😐(40,40,12,"fed")
	m😐(95,30,41,"fly")
	m😐(95,40,12,"spw")
m🐱(55,50,nil,2,40,124,60)
	🐱.inv=nil
end
function _upd0()

end--]]
function _upd8pre()
	 --[[
	 for i=0,3 do for j=0,2 do
	   m😐(216+i*8,64+j*9,168,"off",1<<i)--3+i*9)
	 end end--]]
 _upd,⧗,spwn_trkr
  =_upd8,0,30
end
function _upd8()
	--if(⧗%1==0)
	spwn_on(🐱y>99 and 128 or 64)
	stairs()
 if 🐱x\60==3 then-- 200=>x>240
	 if  🐱y<100 and lucup!=999
	          and not intro then
	  intro,noinput,pause=0,true,true
	 elseif 🐱y==128and btnp(⬆️) and not outro then
   outro,noinput,🐱.tx,🐱.ty--,🐱.inv
   =0,true,227,127--,5
   🐱:chst"mov"
  end
 end
 if intro then
  intro+=.03125
  if intro==9 then
   intro,noinput,pause=nil
  elseif 
  intro<6 and intro>3 then
   lucup=999
   m_puff(220+rnd(8),10+intro*16)
  elseif intro>7then
   fireoff+=1
  end
 end
 if outro and not 🐱.tx then 
  outro+=.03125
  if outro==.75 then
   show_cleared()
   m_puff(🐱x,🐱y)
   🐱:chst"off"
  elseif outro>7 then 
   load"quartz"
  elseif outro==.03125then
 --  printh"mov"
   🐱.ty=106 🐱:chst"mov"
  end
 end
 camera128clip(tcx)
end
function _upd7pre()
--	if(not 🐱)m🐱(226,144)
		_upd,_drw=_upd7,_drw7
	 for i=0,20 do
	  for j=0,2 do
	   e=m😐(74+i*16+j%2*(i>9and 4or-4),134+j*12,168,"fir",i>9 and 1<<(i+3)%4 or 8>>(i+1)%4)
	   e.tst+=j*.125
	  end
	 end
end
function _upd7()
 if(🐱y<100)_upd=_upd8pre
	stairs()
 camera128clip(tcx)
end
function _upd6pre()
	--if(not 🐱)
--	m🐱(30,70)
		_upd,_drw,spwn_trkr,⧗,
 		intro,noinput
	 =_upd6,_drw6,1,0,
	  true,true
	 --m😐(218,78,12)
end
function _upd6()
 if ⧗==.5 then
  tcx=60 --pan to dj
 end
 if ⧗==19then
  tcx,noinput=nil --pan back
 end
 if 🐱y>122and intro then--LUCRECIA
 	noinput,p⧗,tcx,intro
 	  =true,⧗,164
 end
 if p⧗ and (⧗-p⧗)>20then
  for i=0,3 do 
   m😐(226,i*8+136,12,"up",1)
  end
  tcx,noinput,p⧗=nil
 end --spawn a line in the middle]]

 if 🐱y>100 and not p⧗ 
   and not intro and not outro then 
  spwn_on(138)

  if count😐(true)<1 and spwn_trkr<1 then
   outro,tcx,p2⧗,🐱.tx,🐱.ty
    =0,164,⧗,226,144
   🐱:chst"mov"
	 end 
	end
	if outro then
	 outro+=.03125
	 if outro\3==3then
	  lucup,p2⧗=999 
 	 m_puff(218+rnd(8),248-outro*16)
	 elseif outro==12then
	  lucup,tcx=44 
	 elseif outro==15 then
	  _upd,outro=_upd7pre
	 end
	end
 stairs()
 camera128clip(tcx)
end
function _upd5pre()
-- poke(0x5f2c,0)
 fireoffup,intro,up
  =0,true,true
	_upd,_drw,⧗,noinput--,cx,cy
	 =_upd5,_drw5,0,true--,110,120
	--if(not 🐱)m🐱(32,68)
	spwn_trkr=1
	m😐(50,70,12)
end
function _upd5()
 if up then
  
	 if ⧗==.0625then--DJ INTERMISSION
	  tcx,pause=60,true
	 elseif ⧗==15 then
	  tcx=🐱x>222 and 403or -4
	 elseif ⧗==22 then
	  🐱.inv,pause,noinput,tcx=5
	 elseif ⧗==32 then
	  show_cleared(true)--beat em all
	 end
 
  if(⧗>20)spwn_on(64)
	 if 🐱x<28 or 🐱x>419then--fire
	  🐱:chst"hit" 🐱.fir,🐱.flpx=5,🐱x<99 and true or nil 
	 end--lit firewalls

	 if count😐()<1then
	   fireoffup,noinput,tcx,
	    up=.125,true,
	       🐱x>200 and 350or-8	          
		end
	else--up
		fireoffup+=0.125
	 if(fireoffup==10)show_cleared()
	 if(fireoffup>20)_upd,tcx,noinput=_upd6pre
	end--down
 
 camera128clip(tcx)
end
function _upd4pre()
-- poke(0x5f2c,0)--128x128
--	if(not 🐱)
--m🐱(46,132)
	_upd,_drw,⧗,spwn_trkr,noinput
	 =_upd4,_drw4,0,1
 m😐(🐱x<222and 400or 40,74,12,"fed",2)
end
function _upd4()
 camera128clip()
 if 🐱y<88 then--up
  local es={}
		for e in all(😐s)do
		 if(e.st=="fed")add(es,e)--and e.y<88
		end
  spwn_on(64)
	 if(not _es or _es!=#es)then
	  _es=#es
	  if#es>0then
	   show_rescue(_es)
	  else show_cleared()
		  _upd=_upd5pre
	  end
	 end
	end
 stairs()
end

function _upd3pre()
 --poke(0x5f2c,0)
	fireoff,tcx,⧗=0,cx,0
	wipe()
-- if(not 🐱)m🐱(136,129)
 srand(823)
 for i=18,420,36 do
  e=m😐(i+rnd(40),
        128+rnd(21)
      +((i>110 and i<250)and-66 or 0),12,
						"fed"      
      )
   e.tst=rnd(4)
 end --srand(⧗)
 _upd,_drw,_drwovr,⧗--,cx--,cy
  =_upd3,_drw3,_drw3ovr,0--,110--,90
end
function _upd3()

  --if(⧗>20)spwn_on(128)
  local es={}
		for e in all(😐s)do
		 if(e.st=="fed"and e.y>111)add(es,e)
		end
  tcx=🐱x-30-(🐱.flpx and 56 or 0)
  --panning
  if(⧗==3)🐱.tx,🐱.ty,🐱.flpx=170,140🐱:chst"mov"
 	if(⧗>5 and ⧗<14)tcx=192
 	if(⧗>26)noinput=nil
		if #es<1then --unlock and next
		 tcx=🐱x>200 and 350or-8
		 if(abs(tcx-cx<1))fireoff+=1
		 if fireoff>60 then
		  _upd,⧗=_upd4pre,0
		 end
		end
		if(peek(0x5f2c)==0)then
--[[	 
	  if abs(tcx-cx)>1 then
	   cx+=(tcx-cx)/16
	  end
	  cx=mid(-8,cx,326)
	  cy=min(🐱y*.5-32,50)
  --]]camera128clip()
  end
 if ⧗>26 and ⧗<35.5 do
  poke(0x5f2c,3)--64
 else
  poke(0x5f2c,0)--128
 end
 if(not _last_es 
    or _last_es!=#es) and ⧗>36then
  _last_es=#es
  if #es>0 then
   show_rescue(#es)
  else show_cleared()end
 end
end
function _upd2pre()
	wipe()music(7)
 m🐱(131,129)
 🐱:chst"pow"
 m😐(140,128,12,"dwn",2)
 m_puff(140,128)
 srand(7)
 for i=0,7do
	 m😐(152+(i>3and-50-rnd(150)or 50+rnd(200)),134+i*3,4)
	end --srand(⧗)
 _upd,_drw,⧗--,cx,cy
  =_upd2,_drw2,0--,0,0
end
function _upd2()
 local x,y,ymin=🐱x,🐱y,🐱.ymin
  --if not noinput then
	 	if(x>cx+60 and cx<🐱.xmax-114)cx=x-60
		 if(x-52<cx and cx>-8)cx=x-52
	  cy=min(y*.5-32,50)
  --end
 if ⧗==8then
  🐱.tx=🐱x+16🐱:chst"mov"
 elseif ⧗==9then
  🐱:chst"pow"
	elseif ⧗==10.5 then
  for 😐 in all(😐s)do 
   if(😐.typ==4)😐:chst"run"😐.tst=-rnd(5)
  end
 end
 if(⧗>20)_upd=_upd3pre
end
function _upd1()
 if(btn(❎))_btnprs=⧗--⧗>7 and 
 if(_btnprs and ⧗-_btnprs>4)_upd=_upd2pre
end
---helper functions for updates

function camera128clip(tcx)
 local tcx=tcx or 🐱x-(🐱flpx and 100 or 36)
 if(abs(tcx-cx)>1)cx+=(tcx-cx)/16 
 cx,cy=mid(-8,cx,326),min(🐱y*.5-32,50)
end
function show_cleared(isprompt)
	add(_cors,cocreate(function()
  for i=0,3.5,0.03125 do
		 local dd,yy=🐱x-24,0
		 local d=i<.5 and i*2 or 1+(1-i)*.2
			if(i>1)d=1 
			if(i>2)yy=(i-2)*40*(🐱y<111and -1 or 1)
			dd=cx-32*d+64
			pal(14,8)
			sspro(96,64+(isprompt and 24 or 0),27+(isprompt and 7or 0),8,dd,84-yy,81*d,24*d)
   palstrobo()
   yield()
  end  
 end))
end
function show_rescue(n)
	add(_cors,cocreate(function()
  for i=0,3,0.03125 do
		 local dd,yy=🐱x-24,0
		 local d=i<.5 and i*2 or 1+(1-i)*.2
			if(i>1)d=1 
			if(i>1.5)yy=(i-1.5)*40*(🐱.y<111and -1 or 1)
			dd=cx-32*d+64
			sspro(96,72,23,8,dd,84-yy,46*d,16*d)
			sspro(96+n*3,80,3,8,50*d+dd,84-1.5-yy,6*1.25*d,16*1.25*d) 
   palstrobo()
   yield()
  end
 end))
end
function stairs()--up and down
 local st,x,y,ymin=🐱.st,🐱x,🐱.y
 if x<=26 and y<100  then
  --left stair going down
  if st=="wlk"--or st=="idl" 
  then
   🐱.tx,🐱.ty,--start
   🐱.tx2,🐱.ty2=4,90,
    													52,127
   🐱:chst"mov"
  end
 elseif x==52 and y==127 then
  m🐱(53,128)
 elseif x>39 and x<63 and y==128 then
  if st=="wlk"--(or st=="idl")
   and btn(⬅️)or btn(⬆️)then
   🐱.tx,🐱.ty,--⬅️stair going up
   🐱.tx2,🐱.ty2=4,90,
    													28,71
   🐱:chst"mov"
  end
 elseif x==28 and y==71 then
  m🐱(29,72)
 elseif x>=420 and y<100 then
  if st=="wlk" then--or st=="idl"
   🐱.tx,🐱.ty,--➡️stair going down
   🐱.tx2,🐱.ty2=444,90,
    													381,127
   🐱:chst"mov"
  end
 elseif x==381 and y==127 then
  m🐱(380,128,true)
 elseif x>380 and x<409 and y==128 then
  if st=="wlk"--(or st=="idl")
   and btn(➡️)or btn(⬆️)then
   🐱.tx,🐱.ty,--➡️ stair going up
   🐱.tx2,🐱.ty2=444,90,
    													419,71
   🐱:chst"mov"
  end
 elseif x==419 and y==71 then
  m🐱(416,72,true)
 end
end
-->8
--npcs
😐s={}
function m😐(x,y,typ,st,♥)
		srand(#😐s)
	local w,h,
									spw,sph,sp,♥,
									name
									=8,8,
										1,1,typ,♥ or 3
	local dx,dy,ico=0,0,"웃"
	--if(typ==71)name,w,h,spw,sph,ico="car",24,10,3,2,"█"
	if(typ==168)h,sph=4,2--,"fire","⬆️"
 if(typ==41)♥=1
	s=m█(x,y,typ,st,ico,w,h)
	s.typ,s.sp,s.♥,
		s.spw,s.sph,
		s.flpx
			=typ,sp,♥,
				spw,sph,
				rnd()>.5
 if(typ==168)s.tst=0--s.id%4*.125
	s.upd,s.drw,s.ded=function(s)
	-- if(🐱 and dist(s,🐱)>128)return
	 s:█upd()
	 local tst,st,typ,x,y,flpx
	   =s.tst,s.st,s.typ,s.x,s.y,s.flpx
	 
  if typ==168 then
   if tst/3%1==0 then
				s.st=(♥&(1<<((tst/3)%4))>0 and"fir"or"off")
--				s:chst(♥&(1<<((tst/3)%4))>0 and"fir"or"off")
   end
			if st=="fir"  then
			 local ✽s={}
			 for a in all(█s)do
			  if(not a.inv and a.typ!=168)then
			   add(✽s,a)
			  end
			 end
 		 local	😐=closest█(s,✽s)
	   if 😐 and dist(s,😐)<9
	      
	      then
		   😐:chst"hit"--flpx may b bad
		   😐.fir,😐.inv,😐.ax=5,2,flpx and 2 or -2
		  end
   end--fir
   return
  end--168
	 
	 if s.ax then
	  s.x+=s.ax
	  s.ax*=.85
	 end
		if st=="atk"--or st=="run" 
		  or st=="dwn" or st=="hit"then
	 	local xmin,xmax=0,446--down
	  if(y<99)xmin,xmax=24,418--up
	  if(x<xmin)s.x,s.flpx=xmin,nil
	  if(x>xmax)s.x,s.flpx=xmax,true
	 end
	 if st=="hit"then
	  if tst>1 then
	   s.♥-=1
		  m_puff(x-4,y)--fall
	 		s:chst(s.♥>0and"dwn"or"ded")
	 	elseif tst%.0625==0 then
	 	 m_dust(x,y+rnd(6)-5,
	         rnd(1.5)-.75,-rnd(2))
	 	end
  elseif st=="ded"  then
   if(tst==.5)if(typ==41)m😐(x,y+4,12,"up")
   if(tst<1.75)m_blood(x,y-rnd(6))
   if tst>3then
    s:ded()
   end
  elseif st=="up"then
  	if tst>3 then
  	 if typ==4then s:chst"run"
	 		else s:chst"idl" end
	 	end
  elseif st=="dwn"then
	 	if tst>10 then
	 	 m_puff(x,y)
	 		s:chst"up"
	 	end
	 elseif st=="spw"then
	  if tst>.35  then
	   m_puff(x+rnd(10)-7,y-4)
   end
   if(tst>.5) s:chst"idl"
	 elseif st=="run" then
	  s.x+=flpx and -.625 or .625
	  if(x<(y>99and 0or 26))s:ded()--.flpx=nil
	  if(x>(y>99and 448or 416))s:ded()--.flpx=true
  elseif st=="idl"  then
   if(tst>(♥<2and 1 or 4) and typ==12)s:chst"atk"
  elseif st=="atk"  then
   if(tst==.125)sfx(60)--attack
   if tst>.5 and tst<1.125 then
    s.ax=(flpx and -1 or 1)*s.♥*.4
    --if (s.♥<2)s.ax*=.5
   end
   if tst>.5 and 🐱.st!="hit" 
   and tst<1.35 and 🐱.st!="mov"
   and 🐱.st!="ded" then
    if 🐱 and dist(s,🐱)<12
          and not 🐱.inv 
          then
     🐱:chst"hit"
     flip()
     sfx(62)
     end
   end
   if(tst==2)s:chst"idl"
  elseif st=="fly" then
   s.ax=x>🐱x and -.75 or .75
   s.y+=y>🐱y-4 and-.125or.125
   --factorize dist
   if dist(🐱,s)<9 --add st!=off
            and 🐱.st!="hit"
            and 🐱.st!="ded"
   then
    if s.suk then
     s.suk-=.03125
     if s.suk<0 then
      🐱:chst"hit"
     end
    else
     s.suk=3
    end
    m_blood(🐱x,🐱y-3)
   else
    s.suk=nil   
   end
  end
	end,function(s)--drw
	s:█drw()
	 local typ,st,tst,x,y,w,h,flpx,ani,sp,
	       id4,♥,pal2
	       =s.typ,s.st,s.tst,
	        s.x,s.y,s.w,s.h,s.flpx,
	        s.tst%2,s.typ,
	        s.id%4,s.♥
	 palstrobo()
  
	 if x<cx and not noinput and typ==12then
   ?"<",cx,y-8,8
  elseif x>cx+127 and not noinput and typ==12then
   ?">",cx+125,y-8,8
  else
  	if(🐱 and dist(🐱,s)>127)return
		 if typ==4 then--bystander
		  ani=tst*3%4--run
	   if st=="up"then
	    sp,ani=8,tst>2.5and 1 or 0 
	    if(tst>1.5 and tst<2.5and tst%.5>.1)then
	     ?"♥",x-2,y-7-tst*4%2,14
	    elseif tst>2.5then
	     pal()
	     ?sub("tHANK YOU!",1,(tst-2.5)*8),x-8,y-9,5
	     palstrobo()
	    end
	   --run= 61 tokens
	   elseif st=="run"then
	    local msgs=split"aHH!,nOOO,oUT!,aHH,nOPE!,eEEH"
	    local msg=msgs[s.id%6+1]
	    if tst<5 and tst>0 and ⧗<40then
	     pal()
	     ?sub(msg,1,tst*2),x-3,y-13,5
	     palstrobo()
	    end
	   end
	   pal2=split"1,2,3,4,5,6,0,5,4,0,11,12,13,14,1"
	   --pal(7,1)pal(15,1)pal(8,12)pal(9,4)pal(10,2)	  
		  if(id4==1)pal2=split"1,2,3,4,5,6,5,11,2,10,11,12,13,14,4"
		  --pal(8,11)pal(7,5)pal(15,4)pal(9,10)
		  if(id4==2)pal2=split"1,2,3,4,5,6,0,5,1,5,11,12,13,14,10"
		  --pal(8,5)pal(7,0)pal(10,5)pal(9,1)
		  if(id4==3)pal2=split"1,2,3,4,5,6,1,5,10,12,11,12,13,14,10"
		  --pal(8,5)pal(7,1)pal(15,10)pal(10,12)pal(9,10)
		 elseif typ==12 then--bride
		  ani=0
		  if ♥>2 and ⧗%.25>.05 then
	--	   pal2=split"8,2,3,4,5,8,7,8,9,2,11,12,15,14,15"
		   pal2=split"5,2,3,4,5,6,7,8,9,10,11,12,13,14,15"
		  elseif ♥<2then
		   pal2=split"1,2,3,4,5,12,13,8,9,2,11,12,13,14,15"
		  end
		  if st=="hit" then
		   sp=15
		   if  tst<.125 then
		    for i=1,15do pal(i,7)end
		   end
		   y=y+sin(tst*.5)*5
		  elseif st=="spw" then
		  --setear 🐱x como fija al 0
		   if tst<=.5then
		    sp,ani=41,tst*8%3
		    x+=(x<🐱x and -24 or 24)*(1-tst*2)
		    y+=cos(tst*2)*3
		   end
		  elseif st=="dwn" then
		   sp=47
		  elseif st=="up"then
		   sp=44
		  elseif st=="ded"then
		   sp=47
		   if(tst==1.5)add(blots,{x,y})
		   if(tst>1.5)sp=0
		   if tst%.5>.3 then
	--change to blink
	--	    for i=1,15do pal(i,7)end
	     pal2=split"7,7,7,7,7,7,7,7,7,7,7,7,7,7,7"
		   end
		  elseif st=="atk" then
		   local fs=split"28,29,30,31"
		   sp=fs[tst*2\1+1]--shorten later
		  elseif st=="fed"then
		   --circfill(s.x,s.y,4,7-⧗%2)
		   spro(11,x-4,y-6,1,1,tst%4>2,tst%.75>.5 and 5)
	    if(tst%1<.35)m_blood(x-1+rnd(3),y)
	    pal()
	    if(tst%8<2.5)printo(sub("hELP!",1,tst%8*4,5),x-8,y+2,5)
--		   palstrobo()
		   sp,ani=45,tst*3.5%2
		   y-=2
		  else--IDL 
		   ani=tst*2%3
		  end
		 elseif typ==41 then--bat
		  ani=tst*8%3
		  y+=cos(tst)*2
		  if(st=="ded")sp,ani=0,0
	   pal2=split"1,2,5" 
		 elseif typ==168 then--fire
		  ani=tst*4%4
		  if(st=="fir"and tst%3==2.75)m_puff(x-4,y-4)
		  if(st=="off")return
		 end 
		 
		 if --st!="dwn"and st!="ded"and
		    --st!="run"and st!="atk"and
		    --st!="spw"
		    st=="idl" or st=="fly"
		    then
		  s.flpx=x>🐱x
		 end
		-- rectfill(x-w/2,y,x+w/2,y-h,10)
		 local isspro=(typ==12or typ==41) and spro or spr
		 pal(pal2)
		 isspro(sp+ani\1,x-w\2,y-s.sph*8,
		       s.spw,s.sph,s.flpx,
		       tst%.5>.325 and (s.fir or s.suk)
		       and 8 or nil,pal2)--typ==4 and 1 
	  if st=="atk" and tst>.5 and tst <1.5then
	  	pal(split"1,2,3,4,5,6,14,8,9,10,11,12,8,14,15")
		  sspr(48+(tst-.125)\.5*8,32,8,16,
	     x-8+((flpx and-.25or .25)*tst)*16,
	     y-18.5+rnd(3),16,32,flpx
	   )
				pal()
		  sspr(48+tst*2\1*8,32,8,16,
	     x-4+((flpx and-.325or .325)*tst)*16,
	     y-15.5+rnd(3),12,24,flpx
	   )
	  end
	  --print(s.st,x,y-7,0)
	  --pset(x,y,9)
	  palstrobo()
  end--cx
	end,function(s)--ded
	 del(😐s,s)
	 s:█destroy()
	end
	add(😐s,s)return s
end
-->8
---------------------------utils
function count😐(down)
	 local es={}
		for e in all(😐s)do
		 if (down and e.y>99or e.y<99) 
		     and e.typ==12
		 then
		  add(es,e)
		 end
		end
		return #es
end
function spwn_on(y)
	if (spwn_trkr<1)return
-- xmin,xmax,r1=🐱.xmin,🐱.xmax,rnd()
 --printh(⧗.."⧗ :"..#😐s.."#😐s")
 if ⧗%20==7 and count😐()<10 then
		spwn_trkr-=1
	 local x1,x2=🐱x-64,🐱x+64
--[[ 
 printh("-1 spwn_trkr: "..spwn_trkr)
  printh("   x : "..🐱x)
  printh("   x1: "..x1)
  printh("   x2: "..x2)--]]
  for i=0,2do
   if (rnd()>.65)m😐(rnd()>.5 and x1-32 or x2+32,y,41,"fly")
   if (🐱x>90 and rnd()>.65)m😐(x1-rnd(4)\.0625+(🐱.flpx and 0 or 32),y+rnd(20),12,"spw",rnd(2)\1+1)
   if(🐱x<350 and rnd()>.65)m😐(x2-rnd(4)\.0625-(🐱.flpx and 32 or 0),y+rnd(20),12,"spw",rnd(2)\1+1)
  end
 end
end

function dist(o1,o2)
 local dx,dy=abs(o1.x-o2.x),abs(o1.y-o2.y)
 return max(dx,dy)*0.9609+min(dx,dy)*0.3984
end
function closest█(█,everything)
	local d,😐d,closest
							=999--<60 feels cheaty
	for 😐 in all(everything)do
		if	😐.st!="ded"and █!=😐 then
-- 	 if everything or 😐.typ<0 then
				😐d=dist(█,😐)
				if 😐d<d and 😐d<72 then
					d,closest=😐d,😐
				end--closest
--			end--everything
		end--enemyf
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
--function col🅾️(s,o)--around 3px
-- return s.x+3 < o.x+o.w and
--        o.x < s.x+brdr+s.w and
--        s.y+3 < o.y+o.h and
--        o.y < s.y+brdr+s.h end
function col➡️(s,o)
  return s.x < o.x+o.w and
         o.x < s.x+s.w and
         s.y+2 < o.y+o.h and
         o.y+4 < s.y+s.h       end
function col⬅️(s,o)
  return s.x < o.x+o.w and
         o.x < s.x+s.w and
         s.y+2 < o.y+o.h and
         o.y+4 < s.y+s.h       end
function col⬆️(s,o)
  return s.x < o.x+o.w and
         o.x < s.x+s.w and
         s.y+2 < o.y+o.h and
         o.y+4 < s.y+2+s.h     end
function col⬇️(s,o)
  return s.x < o.x+o.w and
         o.x < s.x+s.w and
         s.y+2 < o.y+o.h and
         o.y+4 < s.y+2+s.h     end

--[[
function col➡️(s,o)
  return s.x-3 < o.x+o.w and
         o.x < s.x-3+s.w and
         s.y+4 < o.y+o.h and
         o.y < s.y-3+s.h end
function col⬅️(s,o)
  return s.x+3 < o.x+o.w and
         o.x < s.x+3+s.w and
         s.y+3 < o.y+o.h and
         o.y < s.y-3+s.h end
function col⬆️(s,o)
  return s.x < o.x+o.w and
         o.x < s.x+s.w and
         s.y+3 < o.y+o.h and
         o.y < s.y+3+s.h end
function col⬇️(s,o)
  return s.x < o.x+o.w and
         o.x < s.x+s.w and
         s.y-3 < o.y+o.h and
         o.y < s.y-3+s.h end
         --]]
-------------------------display
function printo(s,x1,y1,c,c2)
	for i=-1,1do for j=-1,1do
		?s,x1+i,y1+j,c2 or 1
	end end
	?s,x1,y1,c or 8
end
function spro(n,x,y,w,h,flip_x,c,pal2)
	for i=1,15do pal(i,c or 0)end
	for i=-1,1do for j=-1,1do
  spr(n,x+i,y+j,w,h,flip_x,flip_y)
	end end
	palstrobo()
	if(pal2)pal(pal2)
 spr(n,x,y,w,h,flip_x,flip_y)
end
function sspro(sx,sy,sw,sh,dx,dy,dw,dh,flip_x,flip_y)
	for i=1,15do pal(i,0)end
	for i=-1,1do for j=-1,1do
  sspr(sx,sy,sw,sh,dx+i,dy+j,dw,dh,flip_x,flip_y)
	end end
	pal()palstrobo()
 sspr(sx,sy,sw,sh,dx,dy,dw,dh,flip_x,flip_y)
end
--function printoc(s,y,c,c2)
--	printo(s,64-#s*2,y,c,c2)
--end


-->8
-----------------------------fxs
░s={}
function m░(x,y,life,dx,dy,c)
 local s={x=x,y=y,life=life,
								 	dx=dx or 0,
								 	dy=dy or 0,
								 	rnd101=rnd(2)-1,
								 	c=c or split"15,7,6",ci=0,
							 		drw=d░,ded=x░}
	add(░s,s)return s
end
function x░(s)
	del(░s,s)
end
function d░(s)
	s.ci+=.125
	if(s.life<0)s:ded()return
	if(s.x)s.x+=s.dx s.dx*=.9
	if(s.y)s.y+=s.dy s.dy*=.9
	s.life-=1
end
function m_blood(x,y)
	local s=m░(x,y,15,rnd()-.5,-rnd(),split"8,4,3")
	s.drw=function(s)
		d░(s)
		s.dy+=.0625 
		pset(s.x,s.y,s.c[s.ci\1%3+1])
	end
end
function m_dust(x,y,dx,dy)
	local s=m░(x,y,15,dx,dy)
	s.drw=function(s)
		d░(s) 
		s.dy+=.0625
		pset(s.x,s.y,14-s.ci%3)
	end
end
function m_circles(x,y)
	local s=m░(x+rnd(3)-1.5,y+rnd(3)-1.5,15,0,0)
	s.drw=function(s)d░(s)
  local tst=(15-s.life)/15
   if tst<.65 then
    circfill(s.x,s.y,tst*9+rnd(5),0)
   end
   if tst>.375and rnd()>.375  then
    circfill(s.x,s.y,(tst-.25)*rnd(11),7)
   end 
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
function m█(x,y,typ,st,ico,w,h)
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
				st=st or"idl",tst=rnd(12)\4-2,inv=1,
	█upd=function(s)
		s.tst+=.03125
		if s.inv then
		 s.inv-=0.03125
		 if(s.inv<=0)s.inv=nil
	 end--reduce invincibility
		if s.fir then
		 if s.fir>0then s.fir-=.03125
		 else s.fir=nil end
		end	 
	end,
	█drw=function(s)
	 if(s.fir)spr(168+s.tst*8%4,s.x-4,s.y-11-4,1,2)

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
--		 printh(s.ico.."="..s.id.." new st<-"..nst)
		 return --true
		end
	end
	}--s={}
--	printh(s.ico..":created :"..s.x..","..s.y.." wh="..s.w..","..s.h.." st:"..s.st)
	add(█s,s)return s
end

__gfx__
00000000000000000011000000000000000000000000000000000000000000000000000000000000000000000000000000011010001000000001111000100000
0000000000f077000111100000110000000770000000000000077000000000000000000000000000007700000000000000116111000111010011611000110000
000000000009f7000e4e1000011110000007f000000077000007f000000770000000000000077000007f000000000000001d878070116116001d878101701600
0000000000008f00004400000e4e1040009f89f000007f00009780f00007f000000077000007f00000f890000000000000167770061d87800016757016876000
0000000000008090000400400044040000008000009080f0000f8900000f8f000008f7000008000009080f000000000006da600000d6777000d6500001d6aa00
00000000000f8f000041440004014000000f8f00000f89000000ff00000f8000009890000098900000f8f900054a041070aa066000aa000007aa77000000aa60
0000000000900900040110000401100000a9009000008f90000a90000009f0000f0af9000f0af90000900a00001445000060d000006dd00076000d600006000d
00000000000a00a011111111111111110000000a000a0a000000a0000000a00000a00a0000a00a000a000000514054410d000d000d000d000d000d0000000000
eeecddee000000000000000000000000eeeeeeeeeecedeeeeeeeeeeeeeeeeeeeeeeeeeeeeeedeeeeeeeeeeeeee66eeee00110100000000000000111000000000
e9ec5de900cddd0000cddd00005dcd00eeeeee9eecddeeeeecdddeeeeecedeeeeeeeeeeeedecedeeeeeeeeeee6666eee01116110001110000001161000011000
eefcc9fe0cddffd00ccdfdd005dddfd0deeecccedd1deeeedd1deeeeecddeeeeeeeeeeeeedcdceeeeeeeeeeee8686eee01878d00001611000701d87100111100
eeefffee0cdd9fd005dcddd005ddffd0edffd5ceeedc1eeedddceeeedd1ded1deddedceeeedddeeeeddedceee666bb6e0177710071d878000061d77076111d10
eeef99ee05cdddd055dddd005ddccd00dd99dd9eddc1dd1deeee1d1ddddc11ddeddcdeeeeecdddeeeddcdeee6ebbbbe606daa000066777000000aa67001a6700
eeedddee05ccddc0555fdc0055dddc00ed99feeeededc1dceec1d1ddeec1dceceedddceeeecceeeeeedddceeeee66eee0060a60000aa0000000aa000001a1000
eededeee0055cc000555c00005555000eeeee9eeeeeeecceeecececeeceeededecdeceeeeceeeeeeecdeceeeeebbbbee0d000d00006ad000000600000060d000
eeeeeeee000000000000000000000000eeeeeefeeeeeeeddeedededeedeeeeeeceeeeeeeceeeeeeeceeeeeeeeebeebee000000d0d600000000d000000d000d00
0000000000000000000000000000000001000000001000000000000000000000eeeeeeee00000000000000000000000000000000000000000000000000000000
cdd0000000000000000000000000000000111000000111000010000000000000ee222eee00000000000000000000000000011100000000000000000000000000
c5d090000000cdd0000000000000cdd020221020000221000002210000111000ee72222e03000000030030300000303000116110000011100000000000000000
cc9f00000000c5d00000cdd00000c5d001222100020222020002210001221000ee7ce2ee033030330330030300000300011d8781000161110000110000000000
fff0000000ffcd9000ffc5d0000fcd9000011000001011100001110000221000eee85e7e35530333355303030003030307d67770007686810001111100000000
f99f0000090f99090909cc9900ff990000111000000111000011001000011100ee8882ee00050300000533300035333070aaa000071a6660007111d100111000
ddd00000000ddd0000099d00090ddd9001010000000101000101000000101000ee745eee000033000000000003503300006ad600001aa016001a86a0016d1a60
0d0d000000c000c000cdd0c000c000c000001000000000100000100001000100ee5ee28e0000000000000000000000000d000d700100010001060610611d6ad6
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000cdd0000000000
000000000000cdd0000000000000cdd0000000000000000000cdc0000000000000cdc0000000000000cdc0000000000000cdc000000cdd00000cc50000cdc000
000000000000c5d0000cdd000000cdd0000cdd0000cdc00000c5d00000cdc000005d500000cdc00000ddd00000cdc00000ddd000000c5d00000ccc00005d5090
dd909dd00000cc90000c5d000000ccdf000c5d00005d500000c99f00005d50000099c00009ddd00000fff00000ddd90000fff000090cc9000009f90000c990f0
d5dffd0d00ff9f99000cc900000f99f0000cc9000f999f90009ff9009f999f009ffff0000fffff00003fff000fffff000fffc00000f99ff90009fdd000ffff00
ccc00900090ddd0000f99f0000909f000009ff9090fff00003fdc00000fff090009dcf0000ccc09003cdc90090ccc00009cdcc0000990000000cc9c00dd9f000
0090000000c00dd0000d9d0000ddccd000cd9d000c00dd000c90d0000dd00c0000d09c000c40dd000c00d0000dd04c0000d00c000ddccd00000d00000c00d000
000000000000000c0000cc000c000c000000cd00000000c000000000c0000000000c0000000000c0000c0000c0000000000c0000c000c00000c0000000000c00
44444444111111111144444411111111444444110000000077700000000000000000000000000000000000003333333333333300000000000333333330000000
44444444111111111144444444444444444444110000000007777000000000000000000000000000000000331111511111111533000000003333373333000000
44444444111111111144444444444444444444110000000000777700000000000000000000000000000033111225255222255251330000003333777733000000
4444444411111111114444444444444444444411000000000007777000000d000000000000000000003311522515511511515515113300003337077003000000
4444444411111111114444444444444444444411000000000007777000000dd0000000000000000003111515515111151511151122113000033777f703000000
44444444111111111144444444444444444444110000000007777777000000dd0000070000000000311225511115115115111115522213000377777703000000
44444444111111111144444444444444444444110000000077777777000000dd000000700000000011215151115151515111555515122130030f777703000000
44444444111111111144444444444444444444110000000007777777000000dd0000007000000000121111155515111111551111551122110330f77000000000
22222222222222221111111100000000111111111112211100077770000000dd0000070000000000121111515111551115111551115111210030fff077700000
2222222222222222114444440003100044444441111221110077770000000dd0000000000000000012111155111111115115515511111121007777777fff0000
2222222212222222114444440031133044444441111221110777700000000d0000000000000000001211151115551511151511515111112107fff77ff8880000
22222222111111111144444401122300444444411112211177700000000000000000000000000000125111115511155155111115511151210ff88ff888880000
22222222111111111144444400312000444444411112211100000000000000000000000000000000125511515151151111511111151515210088888588850000
22222222111111111144444403300000444444411112211100000000000000000000000000000000125515511511115115111511151511210008888555500000
22222222111111111144444400000000444444411112211100000000000000000000000000000000125151515551511551515151515151210005555885500000
22222222111111111144444400000000444444411112211100000000000000000000000000000000125151515111551111515111555115210000058885000000
aaaaaaaa222222223333333300000000000000000000000000000000000000000000000000000000125151515551515151511511515115210000ddddd0000000
aaaaaaaa2222222233333333000770000077000000f770000077000000770000007700000077000011515151511151515151115151555221000cccccdd000000
aaaaaaaa22222222333333330009f900007f90000097f000097f0f00007f0000007f0000097f0f000111115151115151515511551112211105dcccdd5cc00000
aaaaaaaa2111111233333333000f8f0009f80f000008900000f890000089000000f8900000f8900000011252555155515551551122211100055dcd555cc00000
aaaaaaaa2111111233333333000080000080000000080f00000800000080f00009080f00008800000000011112221111111122221111000005a5d5aaa5540000
aaaaaaaa2222222233333333000f8f00098f000000f8f00000f8f0000f8f000000f8f9000f80f000000000001111222112221111100000000525d5a2a5cc0000
aaaaaaaa2222222233333333000900900a09000000909000009009000909000000900a000909000000000000000111122111100000000000cc5ddd555ccc0000
aaaaaaaa222222223333333300a000a0000a000000a00a000a000a000a00a0000a0000000a00a00000000000000000111100000000000000ccd999dddccc0000
55555555444444441111111111111111e000e000000000000000000005d000000000000000000000000000000077700000770000070000000777777ddc000000
55555555444444441111111111111111e000e00ee0ee0eee0eee0ee05d5d05d05d5d5dd005d0000000777700077777700777d07077d000007770077dc0000000
55555555444444441111111111111111e0e0e0e0e0e0e0e00e000e0e5d005d5d5ddd5d5d5d5d000007777770077770700d77d0000d000000007a977700000000
55555555444444441111111111111111e0e0e0eee0e000e00ee00e0e5d005d5d5ddd5dd05d5d0000077777707777777700dd07700000000000a9999000000000
55555555111111110000000044444444e0e0e0e0e00e00e00e000e0e5d005d5d5d5d5d5d5d5d0000077777d0d077777d700d777d007007700009990000000000
55555555111111110000000044444444e0e0e0e0e000e0e00e000e0e5d005d5d5d5d5d5d5d5d0a0a0d777dd00777dddd0077d77d000077d00007700000000000
555555551111111100000000444444448080808080808080080808085d5d05d05d5d5dd005d000a000dddd000dddddd0077d0dd077007d000000700000000000
5555555511111111000000004444444408080080800880800080088005d000000000000000000a0a0000000000dd000000d000007d0000000000000000000000
0000000000000000111000000000000000000000000ddddd5d00000000000000000022222220000000002222222000000e00000000000000000000000e000000
000000000000010110000000000000000000000005ddddd55dc000000000000000222222222220000022222222222000e0e0e00ee00e00ee00ee0ee00e000000
0000000000001101111000076000000000000000055d5555555c000000aaa22002002222222002000200222222200200e0e0e00e00e0e0e0e0e00e0e0e000000
000000000110111111111176000000000000000000555500555c00000a999a3202002002002002000200200200200200e000e00ee0eee0ee00ee0e0e0e000000
0000000001011111111111660000000000000000005dd55055cc0000aff9999302002002002002000200200200200200e000e00e00e0e0e0e0e00e0e0e000000
000000001111111188761111000000000000000005dccd5555dc000099a9999302002002002002000200200200200200e0e0ee0ee0e0e0e0e0ee0ee00e000000
00000001111111768876611110000000000000000dd999955dcc00000afa999202002002002002000200200200200200e0e00000000000000000000000000000
000000011111176b6667661111110000000000000d911199dccc0000009a99a2020020020020020002002002002002000e00888888888888888888800e000000
000000101111866661671660511110000000770000911419dcc00000000aaa2202002002002002000020020020020020ee0000000000000000000000000e0000
0000001011188b6661171165111000000777666660095599dca000222012332202002002002002000020020020020020e0e0eee00ee00e00e0e0eee000e0e000
00000011111766661155515501006666677770062200999dcaaa22112221322002002002002002000020020020020020e0e0e000e000e0e0e0e0e0000e000e00
000000111176667115444556000666667677772221222aaaaaaaa1111219222202002002002002000020020020020020ee00ee00ee00e000e0e0ee00e00000e0
000000001116677114446660006666000007772111111ffff9a999ffaaaa933202002222222002000020022222220020e0e0e00000e0e000e0e0e00eeee0eee0
0000000666161171145660000666000000312211999a99999999595f9a9aa23202220000000222000022200000000020e0e0e0e0e0e0e0e0e0e0e00e00e0e000
0000070006666111166600000b66000000321199fff99fff9ff9e599f999a32200220000000220000002000000022200e0e00e000e000e000ee0e0e000eee000
070076000000661166bbb0067b6000000003319ff9a99fff999555fff999232200002222222000000000222222200000e00000000000000000000e0000000000
700060007000066160bbbb667b550000000033222a9999ff99affe5fa99232220000000000000000000000000000000008008008008000888808888888808000
7000600700000066000bbb6777755000fff003222222299999aa998aa13332200005500000050000000000000000000080888080880880880080000880880800
7600607600000000000666677775500999a33233322222aaaafaaa91322332200005505000000000000000000005000080808000800880880080000880880800
7660666600000000006677677775500993222232332222299999f9a1322222000000000000000000005850000005505080808000808080888088000808008888
07666666000000005577777b675500093322233232222223a9a999a2222200000000000000588800508e80000008505580808008000888800880808080800800
00766660000000006b557776554400003222232332222222999f99a12220000005558800558e8800008e80800058500080808008000800800880808080800800
000776660000007766b577754444550322222323222233332a9afa9a2000000058e88800558ee850058888880588500080808080080800800880808080880800
00000777700000766b055554445555633233332223333222299a999ac000000088eee8500558e885055888e858ee880008088888808000888008008008008000
000000007777077bb0055554455556663333222233222aaaa999999adc000000588eee850588e8e8558888558eeee850ee0000000000000000000000e0000000
00000000000777bb00015544555556666603322233300cdcca9999ccdcc00000058eeee8088eee885eeee8508eeeee80e0e0ee00e0eee00ee0e0e00e0e0e00e0
000000000000070000000055555557776660333332000dcddcccccccccd0000008eeeee80eeeee858eeeee8058eeee85e0e0e00e0e0e00ae00eee00e0e0e00e0
000000000000000000000666655567777666000000000ddccdd5555cddddd00058eee7e80eeeee8508e7ee85088eeee8ee00ee0eee0e0e0ee0eee00eee0e00e0
000000000000000000067776666566777766000000000ddddccc55ccddddddd05ee77ee508e77ee008ee77e808ee77e8e0e0e00e0e0e000e00e0e00e0e0e00e0
00000000000000000077777666606677776660000000ddddcdddddccccdddddd58e777e505e777e008e777e008e777e5e0e0ee0e0e0e000ee0e0e00e0e0ee0ee
0000000000000000077777666660067777766600000ddddcdddcccccccccdddd05e777e500e777e000e777e005e777e5ee000000000000000000000e0e000000
0000000000000000667666666600006777666600000dddcdddccc00cccccdddd008e7e80008e7e80008e7e80008e7e8000000000000000000000000000000000
00000004555555550000000550000000555555555454545412222222222222215000000055555555100000000000000100000000000000000000000000000000
00000054144444440000004444000000444444445454545411222222222222115400000044444441110000000000001100000000000000000000000000000000
00000454115555550000055555500000555555555454545411122222222221115450000055555511111000000000011100000000000000000000000000000000
00005454111444440000444444440000444444445454545411112222222211115454000044444111111100000000111100000000000000000000000000000000
00045454111155550005555555555000555555555454545411111222222111115454500055551111111110000001111100000000000000000000000000000000
00545454111114440044444444444400444444445454545411111122221111115454540044411111111111000011111100000000000000000000000000000000
04545454111111550555555555555550555555555454545411111112211111115454545055111111111111100111111100000000000070000000000000000000
5454545411111114444444444444444444444444545454541111111111111111545454544111111111111111111111110000000000f070000000000033333000
0000000044444440000000000000000000000110000000000000000066666660000000000000000066666666000000000000000000f777070000003333333300
0000004466666d400000000000000044400004d11000000000000066ddddd6666000000000000066dddddd666000000000000000000f77740000033337333330
00000466666dddd44000000000000466640004ddd10000000000066ddddd66ddd60000000000066ddddd666dd6000000000000000000fff94000033777733330
0000466666dddddd40000000000446666640004ddd11000000006d66ddd66ddddd600000000666ddddd6666ddd6600000000000000000f749000030b77b73330
00046666d44444ddd40000000004666dd440044dd66100000006dd6dd44444ddddd60000000666ddd44444ddddd6000000000000000094f497000397f7773300
000411144d66dd44d4004000004666d44ddddd44d6664000006ddd644d66dd44ddd66000006d66d44d6ddd44dddd600000000000000090094777093775777300
00000044d66dddd44400440004666d44ddddddd44666d40006d6dd44d66dddd44d66660006dd6644666dddd44d6666000000000000004794ff7774977e7f9300
0000044d6d444d664404d400046dd44ddd444dd64466d4000666d44d66444ddd44d6660006ddd44d66444d6664666600000000000000044090fff74077f09300
004414d644ddd446644d6d404dddd4dd44ddd44664dddd406d6dd4d664ddd44dd466dd606dddd4d664ddd44664666d600000000000000079400f7770fff03000
04664d664ddddd46dd466d4046dd45dd4ddddd4d654ddd406dd64d664ddddd4ddd4ddd606ddd4dd64ddddd46664ddd600000000000000044000f87777fff7000
466d4d64ddd2ddd4d6466d404ddd4dd4dd212dd4654dd6406ddd4d64dd121dd4dd4ddd60666d4d64dd121dd4dd4ddd60000000000000000000088877f777f700
466d4664dd212dd46d46dd404dd64d64dd121dd4554d66606ddd4dd4dd212dd4dd4ddd6066664dd4dd212dd4dd4ddd60000000000000000000088888f778ff00
46dd45d4ddd2ddd4dd4ddd404d6646d4dd212dd45d4d66406ddd45d4dd121dd4dd4ddd606d6645d4dd121dd4dd4ddd6000000000000000000005888588888770
4ddd45d54ddddd45d54ddd404d664dd54ddddd455d46640066d645d54ddddd45d54ddd606ddd45d54ddddd45d54d6d6000000000000000000000555588885f70
4555d45544ddd44554dd55404d6d445544ddd445d41440006666d45544ddd44554dd55606555d45544ddd4455466666000000000000000000005558855570fff
04555445554445554455540004d4044555444d5d44000000066554455544455544555600065554455544455544666600000000000000000007788888850fff70
04555544555555544555540004400444555555d440000000065555445555555445665600065555445555555445566600000000000000000077778888000f7ff7
0045555445555544555540000040045445555d44111400000065555445555544556660000065555645555544555660000000000000000007777f8888f000ff00
00015555440044555554000000000455544444d555540000000655555466445555560000000666666444445555560000000000000000007777ff08f77f000000
00011555400045555544000000000045555555555540000000006655566655555660000000066566555555555566000000000000000000777ff00ff777f00000
0000015554000455540000000000004455555555540000000000006666655556600000000000066555555555560000000000000000000077ff000ff777f00000
0000001154000044400000000000000045555554400000000000000066666660000000000000006655555556600000000000000000000fffff000fff777f0000
0000000011000000000000000000000044444440000000000000000000000000000000000000000066666660000000000000000000000ffff50000ff777f0000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000088880000fff77f0000
__label__
hgiigiigiii2h000000000000000000000000000000ggghhggggggggg1111111111111111111111111111ggggggggghhggg00000000000000000000000000000
iiighihgiii2h000000000000000000000000000000ggghhggggggggggiiiiiiiiiiiiiiiiiiiiiiiiiigggggggggghhggg00000000000000000000000000000
iigghhgiihh2h000000000000000000000000000000iiiiiiiiggggggggggggggggggggggggggggggggggggggggiiiiiiii00000000000000000000000000000
gghhhgghhh2h0000000000000000000000000000000iiiiiiiiggggggggggggggggggggggggggggggggggggggggiiiiiiii00000000000000000000000000000
hhhhggh22h2h0000000000000000000000000000000iiiiiiiiggggggggggggggggggggggggggggggggggggggggiiiiiiii00000000000000000000000000000
hhhgghh222h00000000000000000000000000000000iiiiiiiiggggggggggggggggggggggggggggggggggggggggiiiiiiii00000000000000000000000000000
2gghhhhh2hh00000000000000000000000000000000iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii00000000000000000000000000000
2hhhhh22hh000000000000000000000000000000000iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii00000000000000000000000000000
hhhh22hhh0000000000000000000000000000000000iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii00000000000000000000000000000
2222hhhh00000000000000000000000000000000000iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii00000000000000000000000000000
hhhhhh000000000000000000000000000000000000000000000ggggggggggggggggggghhggggggggggggggggggg0000000000000000000000000000000000000
hhhh00000000000000000000000000000000000000000000000iiiiiiigggggggggggghhgggggggggggggiiiiii0000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000iiiiiiigggggggggggghhgggggggggggggiiiiii0000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000iiiiiiigggggggggggghhgggggggggggggiiiiii0000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000iiiiiiigggggggggggghhgggggggggggggiiiiii0000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000iiiiiiigggggggggggghhgggggggggggggiiiiii0000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000iiiiiiigggggggggggghhgggggggggggggiiiiii0000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000iiiiiiigggggggggggghhgggggggggggggiiiiii0000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000gggggggggggggggggggghhgggggggggggggggggggg000000000000000000000000000000000000
00000000000000000000000000000g0000000000000000000ggiiiiiiigggggggggggghhgggggggggggggiiiiiigg00000000000000000000000000000000000
000000000000000000000000000000hhg000000000000000gggiiiiiiigggggggggggghhgggggggggggggiiiiiiggg0000000000000000000000000000000022
000000000000000000000000000000hhg00000000000000ggggiiiiiiigggggggggggghhgggggggggggggiiiiiigggg000000000000000000000000000000222
000000000000000000000000000000ggg0000000000000gggggiiiiiiigggggggggggghhgggggggggggggiiiiiiggggg00000000000000000000000000000286
00000000000000000000000000000gg00g00000000000ggggggiiiiiiigggggggggggghhgggggggggggggiiiiiigggggg0000000000000000000000000000066
0000000000000000000000000000g0g0000000000000gggggggiiiiiiigggggggggggghhgggggggggggggiiiiiiggggggg000000000000000000000000000620
0000000000000000000000000000000g00000000000ggggggggiiiiiiigggggggggggghhgggggggggggggiiiiiigggggggg00000000000000000000000000002
22222222222hhhhhhhh1111111111111111hhhhhhhhhhhhhhhh1111111111111111100001111111111111111111hhhhhhhhhhhhhhhh1111111111111111hh000
22222222222hhhhhhhh1111111111111111hhhhhhhhhhhhhhhh1111111111111111002200011111111111111111hhhhhhhhhhhhhhhh1111111111111111hh0gi
22222222222hhhhhhhh1111111111111111hhhhhhhhhhhhhhhh1111111111111110022222011111111111111111hhhhhhhhhhhhhhhh1111111111111111h0001
22222222222hhhhhhhh1111111111111111hhhhhhhhhhhhhhhh11111111111111107222d2011111111111111111hhhhhhhhhhhhhhhh1111111111111111h0gii
22222222222hhhhhhhh1111111111111111hhhhhhhhhhhhhhhh1111111111111100248640011111111111111111hhhhhhhhhhhhhhhh1111111111111111h0000
22222222222hhhhhhhh1111111111111111hhhhhhhhhhhhhhhh1111111111111102060620111111111111111111hhhhhhhhhhhhhhhh1111111111111111hhhh8
22222222222hhhhhhhh1111111111111111hhhhhhhhhhhhhhhh1111111111111100009000111111111111111111hhhhhhhhhhhhhhhh1111111111111111hhhh8
22222222222hhhhhhhh1111111111111111hhhhhhhhhhhhhhhh1111111111111121i22ig2111111111111111111hhhhhhhhhhhhhhhh1111111111111111hhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhhhhhhhhhh222gii1222hhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhhhhhhhhhh21gi21iig2hhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhhhhhhhhhh2222222i22hhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhi
hhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhhhhhhhhhhhhhhhhhihh1hhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhhhhhhhhhhhhhhhh1ihhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhhhhhhhhhhhhhhihhhhhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh11111111111111111111111111i11111111111111111111111111111hhhhhhhhhhhhhhhhhhhhhhhhhhhhh
iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
00000000000ggggggggh000000000000000gggggggg00000000hggggggg000000000000000000000000hggggggg00000000gggggggg00000000h000000000000
00000000000gggggggg0h00000000000000gggggggg00000000hggggggg000000000000000000000000hggggggg00000000gggggggg000000000h0000000000g
00000000000000000000h00000000000000gggggggg00000000h0000000000000000000000000000000h000000000000000gggggggg000000000h000000000gg
00000000000000000hhhhhhh00000000000gggggggg0000000h00000000000000000000000000000000h000000000000000gggggggg000000hhhhhhh00000ggg
000000000000000hhhhhhhhhhh000000000gggggggg0000000h00000000000000000000000000000000h000000000000000gggggggg0000hhhhhhhhhhh00gggg
00000000000000h00hhhhhhh00h00000000gggggggg0000000h00000000000000000000000000000000h000000000000000gggggggg000h00hhhhhhh00hggggg
00000000000000h00h00h00h00h00000000gggggggg000000hhhhhhh0000000000000000000000000hhhhhhh00000000000gggggggg000h00h00h00h00hggggg
00000000000000h00h00h00h00h00000000gggggggg0000hhhhhhhhhhh000000000000000000000hhhhhhhhhhh000000000gggggggg000h00h00h00h00hggggg
00000000000000h00h00h00h00h00000000gggggggg000h00hhhhhhh00h0000000000000000000h00hhhhhhh00h00000000gggggggg000h00h00h00h00hggggg
00000000000000h00h00h00h00h00000000gggggggg000h00h00h00h00h0000000000000000000h00h00h00h00h00000000gggggggg000h00h00h00h00hggggg
00000000000000h00h00h00h00h00000000gggggggg000h00h00h00h00h0000000000000000000h00h00h00h00h00000000gggggggg000h00h00h00h00hggggg
0000000000000h00h00h00h00h000000000gggggggg000h00h00h00h00h0000000000000000000h00h00h00h00h00000000gggggggg000h00h00h00h00hggggg
0000000000000h00h00h00h00h000000000gggggggg000h00h00h00h00h0000000000000000000h00h00h00h00h00000000gggggggg000h00h00h00h00hggggg
0000000000000h00h00h00h00h000000000gggggggg000h00h00h00h00h0000000000000000000h00h00h00h00h00000000gggggggg000h00h00h00h00hggggg
0000000000000h00h00h00h00h000000000gggggggg00h00h00h00h00h0000000000000000000h00h00h00h00h000000000gggggggg000h00h00h00h00hggggg
0000000000000h00hhhhhhh00h000000000gggggggg00h00h00h00h00h0000000000000000000h00h00h00h00h000000000gggggggg000h00hhhhhhh0ghggggg
0000000000000h000000000hhh000000000gggggggg00h00h00h00h00h0000000000000000000h00h00h00h00h000000000gggggggg000hhh0000000hhhggggg
00000000000000hhh0000000h0000000000gggggggg00h00h00h00h00h0000000000000000000h00h00h00h00h000000000gggggggg0000hh000000ghhgggggg
00000000000000000hhhhhhh00000000000gggggggg00h00hhhhhhh00h0000000000000000000h00hhhhhhh00h000000000gggggggg000000hhhhhhhgggggggg
00000000000000000000000000000000000gggggggg00h000000000hhh0000000000000000000h000000000hhh000000000gggggggg0000000000ggggggggggg
00000000000000000000000000000000000gggggggg000hhh0000000h000000000000000000000hhh0000000h0000000000gggggggg000000000gggggggggggg
00000000000000000000000000000000000gggggggg000000hhhhhhh0000000000000000000000000hhhhhhh00000000000gggggggg00000000ggggggggggggg
00000000000000000000000000000000000gggggggg00000000000000000000000000000000000000000000000000000000gggggggg0000000gggggggggggggg
00000000000000000000000000000000000gggggggg00000000000000000000000000000000000000000000000000000000gggggggg000000ggggggggggggggg
01000100000000000000000000000000000gggggggg00000000000000000000000000000000000000000000000000000000gggggggg00000gggggggggggggggg
00000000000000000000000000000000000gggggggg00000000000000000000000000000000000000000000000000000000gggggggg0000ggggggggggggggggg
10000000000000000000000000000000000gggggggg00000000000000000000000000000000000000000000000000000000gggggggg000gggggggggggggiiiii
18881888000000000000000000000000000gggggggg00000000000000000000000000000000000000000000000000000000gggggggg00ggggggggggggggiiiii
8e118e88000000000000000000000000000gggggggg00000000000000000000000000000000000000000000000000000000gggggggg0gggggggggggggggiiiii
8e118ee8100000000000000000000000000gggggggg00000000000000000000000000000000000000000000000000000000ggggggggggggggggggggggggiiiii
18e118e881000000000000000000000000gggggggggg0000000000000000000000000g00000000000000000000gggggggggggggggggggggggggggggggggiiiii
88e188e8e800000000000000000000000gggggggggggg00000000g0000000000000000ggg0000000000000000ggggggggggggggggggggggggggggggggggiiiii
8ee88eee8800000000000ggg00000000gggggggggggggg00000000hhg0000000000000hhg000000000000000gggggggggggggggggggggggggggggggggggiiiii
eeeeeeee810000000000ghhg0000000gggggggggggggggg0000000hhg00000000000h0hhh0h000000000000ggggggggggggggggggggggggggggggggggggiiiii
eeeeeeee8100000000000hhg000000gggggggggggggggggg000000ggg000000000000g0ggg000000000000gggggggggggggiiiiiiiiiiiiiiiiiiiiiiiiiiiii
e778e77ee0000000000000ggg0000gggggggggggggggggggg0000gg00g000000000000ggg000000000000ggggggggggggggiiiiiiiiiiiiiiiiiiiiiiiiiiiii
e771e777e100000000000g0g0000gggggggggggggggggggggg00g0g000000000000000g0g00000000000gggggggggggggggiiiiiiiiiiiiiiiiiiiiiiiiiiiii
e777e777eii000000000g000g00gggggggggggggggggggggggg0000g00000000000000000g000000000ggggggggggggggggiiiiiiiiiiiiiiiiiiiiiiiiiiiii
8e7e8e7e8hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhiiiiiiiihhh
8hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhiiiiiihhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh000hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh1111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh0g000000hhhhhhhhhhhhh00000hhhhhhhhhhh1111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh0000ggg0g0hhhhhhhhhhhhh0ddt000hhhhhhhhh1111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh0d0ggtggt0hhhhhhhhhhhh00d1tff00111111111111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh00tgd8d800hhhhhhhhhhhh099tt9090111111111111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh00dtddd0hhhhhhhhhhhhh000d99000111111111111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhh111hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh0hh0000hhhhhhhhhhhhhh0t0ddt0h111111111111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhh111hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh00tdd00hhhhhhhhhhhhhhh0000800h111111111111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhh11gg111hhhhhhhhhhhhhhhhhhhhhhhhhhhh00000hhhhh0d000d0hhhhhhhhhhhhhhhhhhhhhhh111111111111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhg111hhhhhhhhhhhhhhhhhhhhhhhhhhhh00ggg000hhh000h900hhhhhhhhhhhhhhhhhhhhhhh111111111111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhh11hhhhhhhhhhhhhhhhhhhhhhhhhhhh0000000t00hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh111111111111111111111111hhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh000ggg0000hhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111111hhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh00g6dg2600hhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111111hhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh06ggd62d60hhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111111hhhhh
hhhhhhhhhhhhhhhhhhh1hhhhhhhhhhhhhhhhhhhhhhhhhhhhh0000090000hhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111111hhhhh
hhhhhhhhhhhhhhhhhh1hhhhhhhhhhhhhhhhhhhhhhhhhhhhh1hhhhhhhhhhhhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111111hhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111111hhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh111111111111111gg1111111111111111111111111111111hhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh1hhhhhhhhhhhhh111111111111111g11111111111111111111111111111111h1hhh
hhhhhhhhhhhhhhhhhhhh1hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh1hhhhhhhhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111
hhhhhhhhhhhhhhhhhhhhh1hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh1hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh1hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh111111111111111111111111111111111111111111111
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg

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
5141414141414151515141414141414141414151515141414141414141414141414141414151515161444344444344444344000041414141c1c4c4c300000000410000000000000041cb41737352434343c443434354737341ca004100000000000000410000c2c4c4c941414141000000000000000000000000004040000000
515141414141414151515141414141414141414151515141414141414141414141414141414151516140434040434040434000004141414141c1c4c4c30027cb41ca26002500cb41737373404443434343c44343434342407373737341ca25002426cb41cac2c4c4c94141414141000000000000000000000000004040000000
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
00005050000050500000505000005050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000404000000000000000c2c4c2c4c4c4c4c4c4c4c4c4c4c3c4c3000000000040400000000000000000000000000000000000000000000000000000004040000000
5050505050505050505050505050505050507172505000000000000000000000000000000000000000000000000000000000000000000000000000000000000040405050505050505050505050505050505050505050505050505050505040400000000000000000000000000000000000000000000000000000004040000000
4141414141414141414141414141414171724141415000000000000000000000000000000000000000000000000000000000000000000000000000000000000040404040404040404040404040404040404040404040404040404040404040404040404040404040404040404040404040404040404040404040404040000000
0000000000000000000000000000000041414141414100000000000000000000000000000000000000000000000000000000000000000000000000000000000040404040404040404040404040404041414141404040404040404040404040404040404040404040404040404040404040404040404040404040404000000000
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041414141414141414141414141414141414141414141414141000000000000000000000000000000000000000000000000000000000000000000000000000000
__sfx__
010000001705000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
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
000300001647016470162701637016370161701617016170141701417014170141701417014170141701417014160141301411014100141001410014100141001410014100141001410014100141001410014100
000100001365013350232302463025640256302533025320256202561025610253102531025610256002560025200251002540025600256002540025100252002560025600254002510025300256002560025400
000100003d5403d0503c1303c4203c0203d0203d2203d3103e0103e7003e4003e7003d0003d3003d2003c0003c0003c4003d1003d0003d5003e1003e5003e5003e5003b500385003750035500355003450033500
010100000956000570005700077000770007700d0401803020020270102b0101c0101400011000100000f0000f0000f0000f0000f0000f0000f0000f0000f0000f0000f0000f0000000000000000000000000000
00010000191501555011750100401004010030100201102012020140201501017010180101a0101c0101e0101f71021510221102410025300262002720028400294002a6002b6002b6002c4002c4002c4002d200
0001000017530070500217002670067600c04011120153301671014000115000e5000b7000a7000a7000b7000c7000e7000f7000f7000f7000e7000d7000c7000c7000c7000c7000d7000d7000d7000d7000d700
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

