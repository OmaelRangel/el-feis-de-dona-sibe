pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
function _init()
poke(0x5f2e, 1)printh"\n\n----"
	poke(0x5f2c,3)
 ♪,noinput=true,true
 pal0={128,129,1,130,2,6,7,8,9,4,5,141,13,14,15}
 pal(pal0,1)
 fireoff,blots=0,{}
	⧗,x,y,xx,yy,cx,cy=0,0,0,0,0,110,0
 _upd,_drw=_upd1,_drw1
 --_upd,_drw=_upd2pre,_drw2
 --_upd,_drw=_upd3pre,_drw3
 -- _upd,_drw=_upd4pre,_drw4
wipe()
end
function _update60()
 ⧗+=.0625
	if(pause==nil)for s in all(█s)do s:upd()end
 if(_upd)_upd()
end
function _draw()
 if(_drw)_drw()
 for b in all(blots)do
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
🐱ac,🐱ac⧗,punch,combo=1,0,0,0
function m🐱(x,y,xmin,ymin,xmax,ymax,flpx)
	s=🐱 or m█(x,y,1,"🐱")
--	printh("m🐱("..x..","..y..",xmin,ymin,xmax,ymax,flpx")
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
		if (st=="idl" or st=="wlk")
		   and noinput==nil
		then
		 if(btn(❎))s:chst"pow"sfx(59)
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
	 	if tst%.25==0then
	 	m_dust(x,y+4,
	 	    flpx and-rnd() and rnd(),
	 	    -rnd())
	 	end
	 	if(ax==0 and ay==0)s:chst"idl"
	 elseif st=="hit"then
	  🐱ac=1
	  noinput=true
	  if(tst<.75)ax,dx=1,s.flpx and 1.5or -1.5
	 	if(tst>2)s:chst"idl"noinput=nil
	 elseif st=="pow"then
   if(s.tst==.125)punch+=1 
   --if(s.tst>.4 and btn(🅾️))s:chst"cmb"
	  if(s.tst>.5)s:chst"idl"
	  local 😐ls,😐rs={},{}
	  for e in all(😐s)do
	   if e.typ==12 then--only nmes
		   if e.x<🐱.x then add(😐ls,e)
		   else add(😐rs,e)end
	   end
	  end
	  local 😐,hitany=nil,nil
	  if s.flpx then
	   😐=closest█(s,😐ls)
	   if 😐 and dist(s,😐)<17then
		   if 😐.st=="fed"then
		    e=m😐(😐.x,😐.y,4)
		    e:chst"up"
		   end
		   😐:chst"hit"
		   😐.ax,shk=-1.5,1
		   s.x+=1 hitany=1
		   flip()flip()
		  end	if(not hitany)s.x-=.0625
	  else
	   😐=closest█(s,😐rs)
	   if 😐 and dist(s,😐)<15then
		   if 😐.st=="fed"then
		    e=m😐(😐.x,😐.y,4)
		    e:chst"up"
		   end
		   😐:chst"hit"
		   😐.ax,shk=1.5,1
		   s.x-=1 hitany=1
		   flip()flip()
		  end if(not hitany)s.x+=.0625
	  end
	 elseif st=="mov"then
	  if s.tx==nil and s.ty==nil then
	   s:chst"idl"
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
	 end--elseif mov
	 
 	if(ax*ay!=0)ax*=0.707 ay*=0.707
		
 	for 😐 in all(😐s) do-----cols
  	if 🐱.st!="hit"--bump into 😐
  	   and 😐.st!="dwn" 
  	   and 😐.st!="up"
  	   and 😐.st!="hit"
  	   and 😐.st!="run"
  	   and 😐.st!="ded"then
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
			s.x=mid(s.xmin+4,s.x,s.xmax+4)
			s.y=mid(s.ymin+4,s.y,s.ymax+4)
		end
		--upd globals:
  s.ax,s.ay,s.flpx=ax,ay,flpx
	end
	s.drw=function(s)
	 --palstrobo()
	 pal()
	 local sp,st,tst,y=33,s.st,s.tst,s.y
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
   if(tst<.4and tst%.1<.0625)m_circles(s.x-2+rnd(4),y+rnd(4)-2)
   if tst>1.4 then sp=52
   elseif tst>.35 then sp=48
   else sp=32 end
   if (tst<.5 and tst%.25<.2) 
   or (tst>1 and tst%.25<.2and tst<1.75)then
    for i=1,15do pal(i,s.tst%.25>.125 and 7or 0)end
   end
   if tst>0 and tst<=.675then
    y+=-36*(1-(tst*2-1)^2)*(1-tst*2*.9)^2  
   end
   if(tst==.675 or tst==.0625)shk=5
	 elseif st=="mov" then
	  sp=49+tst*8%4	  
	  if(s.tx)s.flpx=s.x>s.tx
	 end
	 if(st=="pow")sp=61+punch%3
		spr(sp,s.x-4,y-4,1,1,s.flpx)		
		palstrobo()
	 if st=="pow"then--fx
	  pal(13,12)pal(7,14)
	  spr(70+(tst+.125)*6,
	   s.x-4+((s.flpx and-1or 1)*tst)*16,
	   s.y-8.5+rnd(3),1,2,s.flpx)
   palstrobo()
	  spr(70+tst*6,
	   s.x-4+(s.flpx and-3or 3)+((s.flpx and-1or 1)*tst)*16,
	   s.y-8.5+rnd(3),1,2,s.flpx)
  end
  --pset(s.x,s.y,8)
		--print(s.st..":"..s.x\1 ..","..s.y\1 ,s.x,s.y-10,7)
	end
 s.destroy=function(s)
 	s:destroy()
 end
	🐱=s
end
-->8
--draw
function _drw4()
	cls(0)
 drwclub()
 if ⧗<100 and 🐱.y>121 then
 local d=1-(⧗%3\1)/24--up arrow
		sspro(120,72,8,8,36,100*d,24,24)  
		sspro(120,72,8,8,386,100*d,24,24)  
 end
 pal()pal(7,0)pal(15,7)pal(9,6)pal(10,8)
 srand(⧗\.75)--lucrecia
 spr(100+rnd(6),222,104,1,1,⧗%24<12)
 for i=199,min((⧗-4)*32,250),6do--fire dance
  spr(168+(⧗*2+i/8)%4,i,97-sin((i-199)/97)*16,1,2)
 end--fire
 palstrobo()
 --cxo,cyo=0,0--zoomed offset
	--if(peek(0x5f2c)>0)cxo,cyo=20,24
 if shk then 
  shk*=.75
	 camera(cx+rnd(shk*2)-shk,cy+rnd(shk*2)-shk)
	 if(shk<.125)shk=nil
	else
	 camera(cx,cy)shk=0
 end
end
function _drw3ovr()
	rectfill(-1,81,446,83,4)--barandal
	rectfill(-1,84,446,89,1)
	local eup,edw,es={},{}
	for e in all(😐s)do
	 if e.st=="fed" then
	  if e.y>100then add(edw,e)
   else add(eup,e)end
	 end
	end
	es=edw
	if(_upd==_upd4)es=eup
 local ⧗⧗=⧗-8
 if ⧗⧗>0 and ⧗⧗<18 and _upd==_upd3 then
  local ss=⧗⧗<9and"      fEAST!" or"fEAST MY dARLINGS!"
  rectfill(cx+67,cy+2,cx+116,cy+50,10)
  printo(sub(ss,1,(⧗⧗)*4%36),cx+58,cy+4,8)
  pal(3,0)
  sspr(96,96,32,32,cx+50,cy,64,64)
 end

end
function _drw3()
	cls(0)
 drwclub()
 --fire
 for i=32+fireoff,86,4do
  spr(168+(⧗*2+i/8)%4,i-2+(i>58 and 328 or 0),108-(i/8%2),1,2)
 end
 for i=199,min((⧗+2)*32,250),6do--fire dance
  spr(168+(⧗*2+i/8)%4,i,97-sin((i-199)/97)*16,1,2)
 end
 --lucrecia
 pal()pal(7,0)pal(15,7)pal(9,15)pal(10,8)
 srand(⧗\.75)
 local sp=100+rnd(6)
 if(⧗>10and ⧗<40)sp=1
 spr(sp,223,104,1,1,⧗%24>12and ⧗>36)
 --big sprite on ovr 
 palstrobo()
 
 if shk then 
  shk*=.75
	 camera(cx+rnd(shk*2)-shk,cy+rnd(shk*2)-shk)
	 if(shk<.125)shk=nil
	else
	 camera(cx,cy)shk=0
 end
	if(peek(0x5f2c)>0)camera(150,38)
 
end
function _drw2()
	cls(0)
	drwclub()
	if peek(0x5f2c)>0then
	 camera(cx+46,cy+60+((⧗\1==3or ⧗\1==0)and rnd(3)-1.5 or 0))
 end
end
function _drw1()
	cls()
	if not _btnprs then
 	spr(128,-40+min(42,⧗*⧗),14,8,4)
 else 
	 cls(⧗%1>.65 and ⧗%3+6 or 0)
	end
	if ⧗>7 and ⧗%1.5>.35 and not _btnprs then
	 print("pRESS x TO PUNCH",1,52,14)
	end
end
function drwclub()
	local yy,ani=6,⧗%8<2 and 0 or ((⧗*2%4)\1)*3
	pal(5,2)pal(4,1)pal(13,4)pal(12,3)pal(6,5)

 --fans
	circfill(52,31+yy,12,⧗/2%2+1)
	circfill(227,31+yy,12,⧗/2%2+1)
	circfill(356,31+yy,12,⧗/2%2+1)
	spr(208+ani,41,20+yy,3,3)
	spr(208+ani,216,20+yy,3,3)
	spr(208+ani,345,20+yy,3,3)
 palstrobo()
	local sep=32
	map(52,0,-9,0)
	for i=9,13 do--cages 
	 if (i!=11)then
		 local yy=i%3>1 and 20+3 or 20+6
			line(i*sep+1,20,i*sep+(⧗+i)%3,yy,2)
			spr(136+(⧗+i/8)%2\1*2,-7+i*sep,yy,2,2,⧗/8%2>1)
	 end
	end
	for i=2,12 do--cages
	 if (i<6 or i>8)then
		 local yy=i%3>1 and 93 or 96
			line(7+i*sep,89,7+i*sep-1+(⧗+i)%3,yy,2)
			spr(136+(⧗+i/8)%2\1*2,0+i*sep,yy,2,2,⧗/8%2>1)
	 end
	end
	--pole up
	print("t\n|\n|",109,15,2)
	print("t\n|\n|",133,15,2)
	spr(38+⧗*1.5%2,107+sin(⧗/16%1)*4,24-(⧗%8>2 and 0 or cos(⧗/8%1)*2),1,1,⧗%4>2)
	spr(38+⧗*1.5%2,131-sin((⧗/16+.25)%1)*4,24-(⧗%8<2 and 0 or cos((⧗/8+.5)%1)*2),1,1,⧗%4<2)
	spr(2+⧗*1.5%2,118,24,1,1,⧗%8<4)
	--pole down
	print("t\n|\n|",109+80,95,2)
	print("t\n|\n|",133+128,95,2)
	spr(38+⧗*1.5%2,107+80+sin(⧗/16%1)*4,104-(⧗%8>2 and 0 or cos(⧗/8%1)*2),1,1,⧗%4>2)
	spr(38+⧗*1.5%2,131+128-sin((⧗/16+.25)%1)*4,104-(⧗%8<2 and 0 or cos((⧗/8+.5)%1)*2),1,1,⧗%4<2)
 --logos
 spr(74,-8,105,4,3)
 spr(74,423,105,4,3)
 --jacket
 srand(1)
 for i=0,420,29 do--82 tkn,improv
  local xx,yy=i+rnd(24),129+rnd(24)
		print("◀",i+4+xx,yy,1)
		print("$",i+6+xx,yy,3)
		print("◜",i+3+xx,yy,3)
		print("、",i+rnd(99),yy-rnd(10)+7,3)
		print(",",i+rnd(99),yy-rnd(10)+5,3)
	end
	srand(⧗)
end
function palstrobo()
	 pal()pal(pal0,1)---strobo
	 pal(4,⧗*.5%3+3)--repetido
	 pal(5,⧗*.5%3+2)
	 local arrcols={4,5,140}--escenario
	 pal(10,arrcols[(⧗*.5\1%3)+1])	
	 pal(2,4-⧗*.75%2)--carpet	
end
-->8
--update
function _upd4pre()
 poke(0x5f2c,0)--216
	if(not 🐱)m🐱(416,129,-2,120,440,152,nil)
	_upd,_drw,_drwovr,⧗--,cx,cy
	 =_upd4,_drw4,_drw3ovr,0--,110,120
	for i=0,2do
	 local xx=🐱.x<222and 400-i*12or 40+i*12
	 e=m😐(xx,i*8+61,12)
	 e.♥=1
	end
	e=m😐(🐱.x<222and 400or 40,70,12)
	e:chst"fed"
 e.♥=1
end
function _upd4()
 local x,y,ymin=🐱.x,🐱.y,🐱.ymin
 local tcx=x-30-(🐱.flpx and 56 or 0)
 if(abs(tcx-cx)>1)cx+=(tcx-cx)/16 
 cx,cy=mid(-8,cx,326),min(y*.5-32,50)
 local es={}
	for e in all(😐s)do
	 if(e.st=="fed"and e.y<111)add(es,e)
	end  

 if ⧗>5 then
	 if(not _es or _es!=#es)then
	  _es=#es
	  if#es>0then
	   show_rescue(_es)
	  else show_cleared()end
	 end
	end
 
 if x<23 and y<100 then
  --left stair going down
  if 🐱.st!="mov" then--start
   🐱.tx,🐱.ty,
   🐱.tx2,🐱.ty2=4,86,
    													52,123
   🐱:chst"mov"
  end
 elseif x==52 and y==123 then
  m🐱(53,124,-2,120,440,152)
 elseif x>39 and x<63 and y==124 then
  if 🐱.st!="mov"
   and btn(⬅️)or btn(⬆️)then
   🐱.tx,🐱.ty,--⬅️stair going up
   🐱.tx2,🐱.ty2=4,86,
    													28,68
   🐱:chst"mov"
  end
 elseif x==28 and y==68 then
  m🐱(28,68,-2,56,440,74)
 elseif x>420 and y<100 then
  if 🐱.st!="mov" then
   🐱.tx,🐱.ty,--➡️stair going down
   🐱.tx2,🐱.ty2=444,86,
    													381,123
   🐱:chst"mov"
  end
 elseif x==381 and y==123 then
  m🐱(380,124,-2,120,440,152,true)
 elseif x>376+4 and x<410 and y==124 then
  if 🐱.st!="mov" 
   and btn(➡️)or btn(⬆️)then
   🐱.tx,🐱.ty,--➡️ stair going up
   🐱.tx2,🐱.ty2=444,86,
    													420,67
   🐱:chst"mov"
  end
 elseif x==420 and y==67 then
  --s:chst"wlk"
  m🐱(419,68,0,56,440,74,true)
 end
  ------_msg triggers--------
  --[[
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
			end))--]]
end

function _upd3pre()
 --poke(0x5f2c,0)
	cls()fireoff,tcx,⧗=0,cx,0
	wipe()
 if(not 🐱)m🐱(136,129,-2,120,440,152,nil) 
srand(6)
 for i=8,420,36 do
  e=m😐(i+rnd(50),
        124+rnd(22)
      +((i>120 and i<250)and-66 or 0),12)
  --printh("😐.x "..e.x)
  e:chst"fed"e.tst=rnd(i)
 end srand(⧗)
 _upd,_drwovr,⧗,cx,cy=_upd3,_drw3ovr,0,110,0
end
function _upd3()
	 local x,y,ymin=🐱.x,🐱.y,🐱.ymin 
  local es={}
		for e in all(😐s)do
		 if(e.st=="fed"and e.y>111)add(es,e)
		end
  tcx=x-30-(🐱.flpx and 56 or 0)
  --panning
  if(⧗==3)🐱.tx,🐱.ty,🐱.flpx=164,140🐱:chst"mov"
 	if(⧗>5 and ⧗<14)tcx=160
 	if(⧗>26)noinput=nil
		if #es<1then --unlock and next
		 tcx=🐱.x>200 and 350or-8
		 if(abs(tcx-cx<1))fireoff+=1
		 if fireoff>60 then
		  _upd,⧗=_upd4pre,0
		 end
		end
		if(peek(0x5f2c)==0)then
	  if abs(tcx-cx)>1 then
	   cx+=(tcx-cx)/16
	  end
	  cx=mid(-8,cx,326)
	  cy=min(y*.5-32,50)
  end
 if ⧗>26 and ⧗<34 do
  poke(0x5f2c,3)--216
 else
   poke(0x5f2c,0)--216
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
	wipe()if(♪)music(7)
 m🐱(141,129,-2,120,440,152,nil)
 🐱:chst"pow"
 local 😐=m😐(149,126,12)
 😐:chst"dwn"
 😐.♥=0
 
 m_puff(😐.x,😐.y)
 srand(7)
 for i=0,7do
	 local 😐=m😐(152+(i>3and-50-rnd(150)or 50+rnd(200)),128+i*3,4)
	end --srand(⧗)
 _upd,⧗,cx,cy=_upd2,0,0,0
end
function _upd2()
 local x,y,ymin=🐱.x,🐱.y,🐱.ymin
  --if not noinput then
	 	if(x>cx+60 and cx<🐱.xmax-114)cx=x-60
		 if(x-52<cx and cx>-8)cx=x-52
	  cy=min(y*.5-32,50)
  --end
 if ⧗==5 then
		_msg1="i SEE..."
 	add(_cors,cocreate(function()
			_msgperc=0
			while _msgperc<2.5 do
			 printo(sub(_msg1,1,_msgperc*#_msg1),
			       🐱.x+4,🐱.y-9,13)
			 _msgperc+=1/32 yield()
		 end
		 _msg1,_msgperc=nil	
		end))
	end
 if ⧗==10 then
		_msg2="iT'S GONNA BE\nONE OF\nTHOSE NIGHTS."
	 add(_cors,cocreate(function()
			_msgperc=0
			while _msgperc<5 do
			 printo(sub(_msg2,1,_msgperc*#_msg2),
			       🐱.x-3,🐱.y-22,13)
			 _msgperc+=1/32 yield()
		 end
		 _msg2,_msgperc=nil	
		end))
  for 😐 in all(😐s)do 
   if(😐.typ==4)😐:chst"run"😐.tst=-rnd(5)
  end
 end
 if(⧗>20)_upd,_drw,⧗,cx,cy,shk=_upd3pre,_drw3,0,0,0,9
end
function _upd1()
 if(⧗>7 and btn(❎))_btnprs=⧗
 if(_btnprs and ⧗-_btnprs>4)wipe() _upd,_drw,⧗=_upd2pre,_drw2,0
end
function show_cleared()
	add(_cors,cocreate(function()
  for i=0,3.5,0.03125 do
		 local dd,yy=🐱.x-24,0
		 local d=i<.5 and i*2 or 1+(1-i)*.2
			if(i>1)d=1 
			if(i>2)yy=(i-2)*40*(🐱.y<111and -1 or 1)
			dd=cx-32*d+64
			pal(14,8)
			sspro(96,64,27,8,dd,84-yy,81*d,24*d)
			
   palstrobo()
   yield()
  end
  
 end))

end
function show_rescue(n)
	add(_cors,cocreate(function()
  for i=0,3,0.03125 do
		 local dd,yy=🐱.x-24,0
		 local d=i<.5 and i*2 or 1+(1-i)*.2
			if(i>1)d=1 
			if(i>1.5)yy=(i-1.5)*40*(🐱.y<111and -1 or 1)
			dd=cx-32*d+64
			sspro(96,72,23,8,dd,84-yy,46*d,16*d)
			--pal(14,8)
			sspro(96+n*3,80,3,8,50*d+dd,84-1.5-yy,6*1.25*d,16*1.25*d) 
   palstrobo()
   yield()
  end
  
 end))

end

-->8
--npcs
😐s={}
function m😐(x,y,typ)
		srand(#😐s)
	local w,h,spxof,spyof,
									spw,sph,sp,♥,
									name
									=8,8,0,0,
										1,1,typ,3
	local dx,dy,ico=0,0,"웃"
	--if(typ==71)name,w,h,spw,sph,ico="car",24,10,3,2,"█"
	if(typ==12)name,ico="bride","웃"
	
	s=m█(x,y,typ,ico,w,h)
	s.typ,s.sp,s.♥,s.spxof,s.spyof,
		s.spw,s.sph,
		s.flpx,s.coltrig
			=typ,sp,♥,spxof,spyof,
				spw,sph,
				rnd()>.5
  if(name)s.name=name
--  s.dx=dx
--  s.dy=dy
	s.upd,s.drw,s.ded=function(s)
	 s:█upd()
	 local tst,st=s.tst,s.st
	 if s.ax then
	  s.x+=s.ax
	  s.ax*=.85
	 end
		if st=="run"or st=="atk" 
		  or st=="dwn" or st=="hit"then
	 	local xmin,xmax=0,446--down
	  if(s.y<99)xmin,xmax=24,418--up
	  if(s.x<xmin)s.x,s.flpx=xmin,nil
	  if(s.x>xmax)s.x,s.flpx=xmax,true
	 end
	 if st=="hit"then
	  if tst>1 then
	   s.♥-=1
		  m_puff(s.x-4,s.y)--fall
	 		s:chst(s.♥>0 and"dwn"or"ded")
	 	elseif tst%.125==0 then
	 	 m_dust(s.x+rnd(6)-3,s.y+rnd(6)-2,
	         rnd(1)-.5,-rnd(2))
	 	end
  elseif st=="ded"  then
   if(tst>.5 and tst<2.25)m_blood(s.x,s.y+2-rnd(4))
   if(tst>3)s:ded()
  elseif st=="up"then
  	if tst>5 then
  	 if typ==4then s:chst"run"
	 		else s:chst"idl" end
	 	end
  elseif st=="dwn"then
	 	if tst>10 then
	 	 m_puff(s.x,s.y)
	 		s:chst"up"
	 	end
	 elseif st=="run" then
	  s.x+=s.flpx and -.625 or .625
	  --[[local xmin,xmax=0,442
	  if(s.y<100)xmin,xmax=24,416
   if s.x<xmin or s.x>xmax then
    s.flpx=not s.flpx
    --if(rnd()>.9)s:ded()
   end]]
   --if(s.x<-8 or s.x>500)s:ded()
  elseif st=="idl"  then
   if(tst>4 and s.typ==12)s:chst"atk"
  elseif st=="atk"  then
   if(tst==.125)sfx(60)--attack
   if(tst>.5 and tst<1.125)s.ax=(s.flpx and -1 or 1)
   if tst>.5 and 🐱.st!="hit" and tst<1.35then
    if 🐱 and dist(s,🐱)<8 then
     🐱:chst"hit"
     flip()flip()flip()
     sfx(62)
     end
   end
   if(tst==2)s:chst"idl"
  --elseif st=="fed"  then
  end
	end,function(s)--drw
	 local typ,st,tst,x,y,ani,sp
	       =s.typ,s.st,s.tst,
	        s.x,s.y,s.tst%2,s.typ
	 palstrobo()
	 if typ==4 then--bystander
	  ani=(tst*3%4)

   if st=="up"then
    sp,ani=8,tst>2.5and 1 or 0 
    if(tst>1.5 and tst<2.5and tst%.5>.1)then
     print("♥",s.x-2,s.y-7-tst*4%2,14)
    elseif tst>2.5then
     pal()
     print(sub("tHANK YOU!",1,(tst-2.5)*8),s.x-8,s.y-5-4,5)
     palstrobo()
    end
   elseif st=="run"then
    local msgs=split"aHH!,nOOO,oUT!,aHH,nOPE!,eEEH"
    local msg=msgs[s.id%#msgs\1+1]
    if tst<5 and tst>0 and ⧗<40then
     pal()
     print(sub(msg,1,min(tst*2,#msg+1)),s.x-3,s.y-9,5)
     palstrobo()
    end
   end

   pal(7,1)pal(15,1)pal(8,12)pal(9,4)pal(10,2)
	  if(s.id%4==1)pal(8,11)pal(7,5)pal(15,4)pal(9,10)
	  if(s.id%4==2)pal(8,5)pal(7,0)pal(10,5)pal(9,1)
	  if(s.id%4==3)pal(8,5)pal(7,1)pal(15,10)pal(10,12)pal(9,10)
	 elseif typ==12 then--bride
	  ani=0
	  if s.♥>=2 then
	   --pal()
	  elseif s.♥<2then
	   pal(6,12)pal(7,13)pal(10,2)
	  --else pal(7,14)pal(6,13)
	  end
	  if st=="hit" then
	   sp=15
	   if  tst<.125 then
	    for i=1,15do pal(i,7)end
	   end
	   y=s.y+sin(s.tst*.5)*5
	  elseif st=="dwn" then
	   sp=47
	  elseif st=="up"then
	   sp,y=44,y+1
	  elseif st=="ded"then
	   sp=47
	   if(tst==1.5)add(blots,{s.x-1,s.y+4})
	   if (tst>1.5)sp=0
	   if tst%.5>.3 then
	    for i=1,15do pal(i,7)end
	   end
	  elseif st=="atk" then
	   local fs=split"28,29,30,31"
	   sp=fs[tst*2\1+1]--shorten later
	  elseif st=="fed"then
	   --circfill(s.x,s.y,4,7-⧗%2)
	   spr(11,s.x-4,s.y-4+1,1,1,tst%4>2)
    if(tst%1<.35)m_blood(s.x-4+3+rnd(3),s.y+6-4)
    pal()
    if(tst%8<2.5)print(sub("hELP!",1,min((tst%8)*4,5)),s.x-8,s.y+5,5)
	   palstrobo()
	   sp,ani=45,tst*3.5%2
	   y-=2
	  else--IDL 
	   ani=tst*2%3
	  end
	 elseif typ==20 then
	 	ani=tst*3%2 
		 if(s.id%4==1)pal(5,11)pal(9,10)pal(2,1)
	  if(s.id%4==2)pal(5,10)pal(9,15)pal(10,9)
	  if(s.id%4==3)pal(5,14)pal(9,15)pal(2,9)
	 end 
	 
	 if st!="dwn"and st!="ded"and
	    st!="run"and st!="atk"then
	  s.flpx=s.x>🐱.x
	 end
	 spr(sp+ani\1,s.x-s.w\2,y-s.h\2,s.spw,s.sph,s.flpx)
  if st=="atk" and tst>.5 and tst <1.5then
  	pal(7,14)pal(13,8)
  	spr(70+(tst-.125)*1.5,s.x-s.w\2+(s.flpx and-3 or 3),y-2-s.h\2,1,2,s.flpx)
  	palstrobo()
  	spr(70+tst*1.5,s.x-s.w\2+(s.flpx and-5 or 5),y-2-s.h\2,1,2,s.flpx)
  end
  --print(s.x,x,y-7,8)
  palstrobo()
	end,function(s)--ded
	 del(😐s,s)
	 s:█destroy()
	end
	add(😐s,s)return s
end
-->8
---------------------------utils
function dist(o1,o2)
 local dx,dy=abs(o1.x-o2.x),abs(o1.y-o2.y)
 return max(dx,dy)*0.9609+min(dx,dy)*0.3984
end
function closest█(█,everything)
	local d,maxd,😐d,closest
							=999,72--<60 feels cheaty
	for 😐 in all(everything)do
		if	😐.st!="ded"and █!=😐 then
-- 	 if everything or 😐.typ<0 then
				😐d=dist(█,😐)
				if 😐d<d and 😐d<maxd then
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
function col🅾️(s,o,brdr)--around 2px
	local brdr=brdr or -3
 return s.x-brdr < o.x+o.w and
        o.x < s.x+brdr+s.w and
        s.y-brdr < o.y+o.h and
        o.y < s.y+brdr+s.h end
function col➡️(s,o,brdr)
  local brdr=brdr or -3
  return s.x+brdr < o.x+o.w and
         o.x < s.x+brdr+s.w and
         s.y-brdr < o.y+o.h and
         o.y < s.y+brdr+s.h end
function col⬅️(s,o,brdr)
  local brdr=brdr or -3
  return s.x-brdr < o.x+o.w and
         o.x < s.x-brdr+s.w and
         s.y-brdr < o.y+o.h and
         o.y < s.y+brdr+s.h end
function col⬆️(s,o,brdr)
  local brdr=brdr or -3
  return s.x < o.x+o.w and
         o.x < s.x+s.w and
         s.y-brdr < o.y+o.h and
         o.y < s.y-brdr+s.h end
function col⬇️(s,o)
local brdr=brdr or -3
  return s.x < o.x+o.w and
         o.x < s.x+s.w and
         s.y+brdr < o.y+o.h and
         o.y < s.y+brdr+s.h end
-------------------------display
function printo(s,x1,y1,c,c2)
	for i=-1,1do for j=-1,1do
		?s,x1+i,y1+j,c2 or 1
	end end
	?s,x1,y1,c or 8
end
spr(n,x,y,w,h,flip_x,flip_y)
function spro(n,x,y,w,h,flip_x,flip_y)
	for i=1,15do pal(i,0)end
	for i=-1,1do for j=-1,1do
  spr(n,x+i,y+j,w,h,flip_x,flip_y)
	end end
	pal()palstrobo()
 spr(n,x,y,w,h,flip_x,flip_y)
end
function sspro(sx,sy,sw,sh,dx,dy,dw,dh,flip_x,flip_y)
	for i=1,15do pal(i,1)end
	for i=-1,1do for j=-1,1do
  sspr(sx,sy,sw,sh,dx+i,dy+j,dw,dh,flip_x,flip_y)
	end end
	pal()palstrobo()
 sspr(sx,sy,sw,sh,dx,dy,dw,dh,flip_x,flip_y)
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
	s.ci+=.125
	if(s.life<0)s:ded()return
	if(s.x)s.x+=s.dx s.dx*=.9
	if(s.y)s.y+=s.dy s.dy*=.9
	s.life-=1
end
function m_blood(x,y)
	local s=m░(x,y,15,rnd()-.5,-rnd(),{8,4,3})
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
	local s=m░(x,y,15,0,0)
	s.drw=function(s)d░(s)
  local tst=(15-s.life)/15
   if tst<.65 and rnd()>.5then
    circfill(s.x,s.y,tst*9+3,0)
   end
   if tst>.5and rnd()>.5  then
    circfill(s.x,s.y,(tst-.5)*10,7)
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
				st="idl",tst=rnd(16)\4,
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
00000000000000000011000000000000000000000000000000000000000000000000000000000000000000000000000000011010001000000001111000100000
0000000000f077000111100000110000000770000000000000077000000000000000000000000000007700000000000000116111000111010011611000110000
000000000009f7000e4e1000011110000007f000000077000007f000000770000000000000077000007f000000000000001d878070116116001d878101701600
0000000000008f00004400000e4e1040009f89f000007f00009780f00007f000000077000007f00000f890000000000000167770061d87800016757016876000
0000000000008090000400400044040000008000009080f0000f8900000f8f000008f7000008000009080f000000000006da600000d6777000d6500001d6aa00
00000000000f8f000041440004014000000f8f00000f89000000ff00000f8000009890000098900000f8f900014a041070aa066000aa000007aa77000000aa60
0000000000900900040110000401100000a9009000008f90000a90000009f0000f0af9000f0af90000900a00051445000060d000006dd00076000d600006000d
00000000000a00a011111111111111110000000a000a0a000000a0000000a00000a00a0000a00a000a000000514554410d000d000d000d000d000d0000000000
000cdd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110100000000000000111000000000
090c5d090000cdd00000cdd000000000000220000002200000000000000220000002200000000000000000000000000001116110001110000001161000011000
00fcc9f00000c5d0000225d00000cdd0002290000002900000002200090920000009220000022000090220900000000001878d00001611000701d87100111100
000fff0000022c9000333c900000c5d000009000002090900002920000590200000900000002909000599500000220000177710071d878000061d77076111d10
000f9900003337300093373900022c90009555000005550000055900000555000055500009055500000552000002200006daa000066777000000aa67001a6700
000ddd00090337090003c70000333730000cc0900005cc000000c59000cc5900090cc900005c000000ccc000005225000060a60000aa0000000aa000001a1000
00d0d000000ddd00000ddd00092ddd29000c0c00000c9050000c00c00500c00000c0c0000c00c00000500c00000cc0000d000d00006ad000000600000060d000
000000000030003000200030003000300005500000500000000505000000050000055000005050000000050000599500000000d0d600000000d000000d000d00
00000000000000000000000000000000010000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000
cdd00000000000000000000000000000001110000001110000100000000000000022200000000000000000000000000000011100000000000000000000000000
c5d090000000cdd0000000000000cdd0202210200002210000022100001110000072222003000000030030300000303000116110000011100000000000000000
cc9f00000000c5d00000cdd00000c5d001222100020222020002210001221000007c0200033030330330030300000300011d8781000161110000110000000000
fff0000000ffcd9000ffc5d0000fcd90000110000010111000011100002210000008507035530333355303030003030307d67770007686810001111100000000
f99f0000090f99090909cc9900ff990000111000000111000011001000011100008882000005030000053c3000353c3070aaa000071a6660007111d100111000
ddd00000000ddd0000099d00090ddd90010100000001010001010000001010000074500000003c00000000000350c300006ad600001aa016001a86a0016d1a60
0d0d000000c000c000cdd0c000c000c000001000000000100000100001000100005002800000000000000000000000000d000d700100010001060610611d6ad6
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
2222222222222222114444440000000044444441111221110077770000000dd0000000000000000012111155111111115115515511111121007777777fff0000
2222222212222222114444440000000044444441111221110777700000000d0000000000000000001211151115551511151511515111112107fff77ff8880000
22222222111111111144444400000000444444411112211177700000000000000000000000000000125111115511155155111115511151210ff88ff888880000
22222222111111111144444400000000444444411112211100000000000000000000000000000000125511515151151111511111151515210088888588850000
22222222111111111144444400000000444444411112211100000000000000000000000000000000125515511511115115111511151511210008888555500000
22222222111111111144444400000000444444411112211100000000000000000000000000000000125151515551511551515151515151210005555885500000
22222222111111111144444400000000444444411112211100000000000000000000000000000000125151515111551111515111555115210000058885000000
aaaaaaaa222222223333333300000000000000000000000000000000000000000000000000000000125151515551515151511511515115210000000000000000
aaaaaaaa2222222233333333000000000077000000f7700000770000007700000077000000770000115151515111515151511151515552210000000000000000
aaaaaaaa222222223333333300000000007f90000097f000097f0f00007f0000007f0000097f0f00011111515111515151551155111221110000000000000000
aaaaaaaa21111112333333330000000009f80f000008900000f890000089000000f8900000f89000000112525551555155515511222111000000000000000000
aaaaaaaa2111111233333333000000000080000000080f00000800000080f00009080f0000880000000001111222111111112222111100000000000000000000
aaaaaaaa222222223333333300000000098f000000f8f00000f8f0000f8f000000f8f9000f80f000000000001111222112221111100000000000000000000000
aaaaaaaa2222222233333333000000000a09000000909000009009000909000000900a0009090000000000000001111221111000000000000000000000000000
aaaaaaaa222222223333333300000000000a000000a00a000a000a000a00a0000a0000000a00a000000000000000001111000000000000000000000000000000
55555555444444441111111111111111000000000000000000000000000000000000000000000000000000000077700000770000070000000000000000000000
5555555544444444111111111111111100000000000000000000000000000000000000000000000000777700077777700777d07077d000000000000000000000
5555555544444444111111111111111100000000000000000000000000000000000000000000000007777770077770700d77d0000d0000000000000000000000
55555555444444441111111111111111000000000000000000000000000000000000000000000000077777707777777700dd0770000000000000000000000000
55555555111111110000000044444444000000000000000000000000000000000000000000000000077777d0d077777d700d777d007007700000000000000000
555555551111111100000000444444440000000000000000000000000000000000000000000000000d777dd00777dddd0077d77d000077d00000000000000000
5555555511111111000000004444444400000000000000000000000000000000000000000000000000dddd000dddddd0077d0dd077007d000000000000000000
555555551111111100000000444444440000000000000000000000000000000000000000000000000000000000dd000000d000007d0000000000000000000000
000000000000000011100000000000000000000000000ddddd00000000000000000022222220000000002222222000000e00000000000000000000000e000000
00000000000001011000000000000000000000000000ddddddd000000000000000222222222220000022222222222000e0e0e00ee00e00ee00ee0ee00e000000
0000000000001101111000076000000000000000000ccdcccccd00000009a00002002222222002000200222222200200e0e0e00e00e0e0e0e0e00e0e0e000000
0000000001101111111111760000000000000000000ccccc22cdd00000a9fa0002002002002002000200200200200200e000e00ee0eee0ee00ee0e0e0e000000
00000000010111111111116600000000000000000000cddcc2ccd00009fff9a002002002002002000200200200200200e000e00e00e0e0e0e0e00e0e0e000000
0000000011111111887611110000000000000000000cddddccccd0000aa999a002002002002002000200200200200200e0e0ee0ee0e0e0e0e0ee0ee00e000000
0000000111111176887661111000000000000000000cd9999cccd0000a9999a202002002002002000200200200200200e0e00000000000000000000000000000
000000011111176b6667661111110000000000000000911199ddd00000a99a22020020020020020002002002002002000e00888888888888888888800e000000
00000010111186666167166051111000000077000000991419dd00000001232202002002002002000020020020020020ee0000000000000000000000000e0000
0000001011188b666117116511100000077766666000095599da22022012332202002002002002000020020020020020e0e0eee00ee00e00e0e0eee000e0e000
0000001111176666115551550100666667777006222200999aaa11212221322002002002002002000020020020020020e0e0e000e000e0e0e0e0e0000e000e00
00000011117666711544455600066666767777222111222aaaaaaa111219222202002002002002000020020020020020ee00ee00ee00e000e0e0ee00e00000e0
000000001116677114446660006666000007772111111ffff9a999ffaaaa933202002222222002000020022222220020e0e0e00000e0e000e0e0e00eeee0eee0
0000000666161171145660000666000000312211999a99999999999f9a9aa23202220000000222000022200000000020e0e0e0e0e0e0e0e0e0e0e00e00e0e000
0000070006666111166600000b66000000321199fff99fff9ff99f99f999a32200220000000220000002000000022200e0e00e000e000e000ee0e0e000eee000
070076000000661166bbb0067b6000000003319ff9a99fff9999fffff999232200002222222000000000222222200000e00000000000000000000e0000000000
700060007000066160bbbb667b550000000033222a9999ff99afffffa99232220000000000000000000000000000000008008008008000888808888888808000
7000600700000066000bbb6777755000fff003222222299999aa99aaa03332200005500000050000000000000000000080888080880880880080000880880800
76006076000000000006666777755000f9933233322222aaaafaaaf1322332200005505000000000000000000005000080808000800880880080000880880800
7660666600000000006677677775500ff3222232332222299999f9f1322222000000000000000000005850000005505080808000808080888088000808008888
07666666000000005577777b6755000f3322233232222223a9a99a11322200000000000000588800508e80000008505580808008000888800880808080800800
00766660000000006b557776554400003222232332222222999f99a13220000005558800558e8800008e80800058500080808008000800800880808080800800
000776660000007766b577754444550322222323222233332a9afa9a2000000058e88800558ee850058888880588500080808080080800800880808080880800
00000777700000766b055554445555633233332223333222299a999ac000000088eee8500558e885055888e858ee880008088888808000888008008008008000
000000007777077bb0055554455556663333222233222aaaa999999adc000000588eee850588e8e8558888558eeee8500e000000000000000000000000000000
00000000000777bb00015544555556666603322233300cdcca999cccdcc00000058eeee8088eee885eeee8508eeeee80e0e0e0e0ee00e0e0e0e0e0ee00000000
000000000000070000000055555557776660333332000dcddcccccccccd0000008eeeee80eeeee858eeeee8058eeee85e000e0e0e0e0e0e0e0e0e0ee00000000
000000000000000000000666655567777666000000000ddccddddddcddddd00058eee7e80eeeee8508e7ee85088eeee80e00e0e0ee00e0e0e0e0e0e000000000
000000000000000000067776666566777766000000000ddddcccddccddddddd05ee77ee508e77ee008ee77e808ee77e800e0e0e0e0e0e0e0e0e0e0ee00000000
00000000000000000077777666606677776660000000ddddcdddddccccdddddd58e777e505e777e008e777e008e777e500e0e0e0e0e00e00e00e00e000000000
0000000000000000077777666660067777766600000ddddcdddcccccdcccdddd05e777e500e777e000e777e005e777e5e0e00ee0e0e00e00e00e00ee00000000
0000000000000000667666666600006777666600000dddcdddccc00ddcccdddd008e7e80008e7e80008e7e80008e7e800e000000000000000000000000000000
00000004555555550000000550000000555555555454545412222222222222215000000055555555100000000000000100000000000000000000000000000000
00000054144444440000004444000000444444445454545411222222222222115400000044444441110000000000001100000000000000000000000000000000
00000454115555550000055555500000555555555454545411122222222221115450000055555511111000000000011100000000000000000000000000000000
00005454111444440000444444440000444444445454545411112222222211115454000044444111111100000000111100000000000000000000000000000000
00045454111155550005555555555000555555555454545411111222222111115454500055551111111110000001111100000000000000000000000000000000
00545454111114440044444444444400444444445454545411111122221111115454540044411111111111000011111100000000000000000000000000000000
04545454111111550555555555555550555555555454545411111112211111115454545055111111111111100111111100000000000070000000000000000000
5454545411111114444444444444444444444444545454541111111111111111545454544111111111111111111111110000000000f070000000000000000000
0000000044444440000000000000000000000110000000000000000066666660000000000000000066666666000000000000000000f777070000003333333300
0000004466666d400000000000000044400004d11000000000000066ddddd6666000000000000066dddddd666000000000000000000f77700000033337333330
00000466666dddd44000000000000466640004ddd10000000000066ddddd66ddd60000000000066ddddd666dd6000000000000000000fff00000033777733330
0000466666dddddd40000000000446666640004ddd11000000006d66ddd66ddddd600000000666ddddd6666ddd6600000000000000000f7f7000030b77b73330
00046666d44444ddd40000000004666dd440044dd66100000006dd6dd44444ddddd60000000666ddd44444ddddd6000000000000000000f7f7000307f7773300
000411144d66dd44d4004000004666d44ddddd44d6664000006ddd644d66dd44ddd66000006d66d44d6ddd44dddd6000000000000000000f7777030775777300
00000044d66dddd44400440004666d44ddddddd44666d40006d6dd44d66dddd44d66660006dd6644666dddd44d66660000000000000000000ffff307787f0300
0000044d6d444d664404d400046dd44ddd444dd64466d4000666d44d66444ddd44d6660006ddd44d66444d6664666600000000000000000000fff77077f03300
004414d644ddd446644d6d404dddd4dd44ddd44664dddd406d6dd4d664ddd44dd466dd606dddd4d664ddd44664666d600000000000000000000f7770fff03000
04664d664ddddd46dd466d4046dd45dd4ddddd4d654ddd406dd64d664ddddd4ddd4ddd606ddd4dd64ddddd46664ddd600000000000000000000fff7777777000
466d4d64ddd2ddd4d6466d404ddd4dd4dd212dd4654dd6406ddd4d64dd121dd4dd4ddd60666d4d64dd121dd4dd4ddd600000000000000000000888ff77fff700
466d4664dd212dd46d46dd404dd64d64dd121dd4554d66606ddd4dd4dd212dd4dd4ddd6066664dd4dd212dd4dd4ddd60000000000000000000088888ff88ff00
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
0000000011000000000000000000000044444440000000000000000000000000000000000000000066666660000000000000000000000ffff00000ff777f0000
000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007f7f0000fff77f0000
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

