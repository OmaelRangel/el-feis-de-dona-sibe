pico-8 cartridge // http://www.pico-8.com
version 29
__lua__
function _init()
	cartdata("bauble")
 poke(0x5f2c, 3)--intro
	--dset(0,nil)
	--dset(1,nil)
	bx,by,px,py,pdx,--bar and plane
	cx,cy,⧗,⧗2,--cam and timer
	웃=
		64,125,30,5,2,
		0,-40,0,0--,웃=nil
	seed,shk,snow=7,0,0
	maxdx,maxdy=2.5,4.5
	
	score,lvl,lock=0,1,nil
	best,bestlvl=dget(0),
														dget(1)
														
	maxballs=3
	cleared,required=0,25
	for i=1,3do
  █(i*32)
	end
-- _upd,_drw=upd_play,drw_play startlvl() poke(0x5f2c,0)
 _upd,_drw=upd_intro,drw_intro
-- _upd,_drw=upd_end,drw_end
-- _upd,_drw=upd_pre,drw_pre
end

_coroutines={}
function runcors()
 for c in all(_coroutines) do
  if costatus(c) != 'dead' then
   coresume(c)
  else
   del(_coroutines,c)
  end 
 end
end
_coroutineshud={}
function runcorshud()
 for c in all(_coroutineshud) do
  if costatus(c) != 'dead' then
   coresume(c)
  else
   del(_coroutineshud,c)
  end 
 end
end
---------lib--------------------
function dist(o1,o2)
 local dx,dy=abs(o1.x-o2.x),abs(o1.y-o2.y)
 return max(dx,dy)*0.9609+min(dx,dy)*0.3984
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

-----------------------------fxs
_fxs={}
function m_fx(x,y,dx,dy,life,c)
 s={x=x,y=y,dx=dx,dy=dy,
    life=life,c=c or {},ci=0,
    drw=function(s)
     u_fx(s)
--     circ(s.x,s.y,2.5,s.cnow)
    end,
    destroy=x_fx
   }
 add(_fxs,s) return s
end
function x_fx(s)
 del(_fxs,s)
end
function u_fx(s)
	--if not sspeed or ticks%5==0then
		s.cnow,s.cnow2=s.c[ceil(s.ci)%#s.c+1],
		               s.c[ceil(s.ci+2)%#s.c+1]
		s.ci+=.125
		if(s.life<0)s:destroy()return
		s.x+=s.dx
		s.y+=s.dy
		s.life-=1
	
end
-- [[
_dusts={}
function m_dust(x,y,dx,dy,life,c)
	local s=m_fx(x,y,dx,dy,life,c)
	s.upd=function(s)
		u_fx(s)
		--snow+=1/10000
			if(not sspeed or ticks%10==0)then
			 s.y+=(20-s.life)--grav
			end
 end
	s.drw,s.destroy=function(s)
		s:upd() pset(s.x,s.y,s.cnow)
	end,function(s)--destroy
		del(_dusts,s) x_fx(s)
	end
	add(_dusts,s) return s
end
--]]
_points={}
function m_points(x,y,txt,life)
 local s=m_fx(x,y,0,-.3,
         life or 23,
         (#txt>3)and {2} or {8})
s.txt=txt..""
 s.drw,s.destroy=function(s)
 	u_fx(s) 
 	printo(s.txt,s.x,s.y,
 	 (⧗2%6<3) and s.cnow or 14,(⧗2%6<3) and 7 or s.cnow2)
 end,function(s)--destroy
 	del(_points,s) x_fx(s)
 end
 add(_points,s)return s
end
--[[_hearts={}
function m_heart(x,y,dx,dy,life)
	local s=m_fx(x,y,dx,dy,life,{8,12,8,7,8,7})
	s.drw,s.destroy=function(s)
		u_fx(s) printo("♥",s.x,s.y,s.cnow,cnoww)
	end,function(s)--destroy
		del(_hearts,s) x_fx(s)
	end
	add(_hearts,s) return s
end--]]--
bubbles={}
function m_bubble(x,y,dx,dy,
                   life,c,r,dr)
 s=m_fx(x,y,dx,dy,life,c)
 s.r=r or 1
 s.dr=dr or 0
 s.drw=function(s)
  u_fx(s)
  s.r+=s.dr
  --if(s.cnow!=10)
  fillp(░)
--  if s.cnow==0 or s.cnow==1 
--  or s.cnow==2 then
   circfill(s.x,s.y,s.r,s.cnow)
--  else
--  	circ(s.x,s.y,s.r,s.cnow)
--  end
		fillp()
 end
 s.destroy=function(s)
  del(bubbles,s)
  x_fx(s)
 end
 add(bubbles,s) return s
end
----------------------fin de fxs
function printo(s,x1,y1,c,c2)
	for i=-1,1do for j=-1,1do
		?s,x1+i,y1+j,c2 or 0
	end end
	?s,x1,y1,c or 8
end
function printoc(s,y,c,c2)
	printo(s,64-#s*2,y,c,c2)
end
-- [[103 tokens
function spro(sp,x,y,w,h,f,pals,t,o)
	local w,h=w or 1,h or 1
	for i=0,15do pal(i,o or 0)end
	if(t)palt(0,false)palt(t,true)
	for j=-1,1do for i=-1,1 do
		spr(sp,x+i,y+j,w,h,f)
	end end pal()
	if(pals and pals!="")pal(split(pals))
	if(t)palt(0,false)palt(t,true)
	spr(sp,x,y,w,h,f)
	pal()
end--]]

function draw_rwin2(_x,_y,_w,_h,_c1,_c2,_c3,_c4)
 draw_rwin(_x,_y,_w,_h,_c2,_c1)
 draw_rwin(_x+2,_y+2,_w-4,_h-4,_c4,_c3)
end
function draw_rwin(_x,_y,_w,_h,_c1,_c2)
 -- would check screen bounds but may want to scroll window on?
 if (_w<12 or _h<12) return(false) -- min size
 -- okay draw inside
 rectfill(_x+3,_y+1,_x+_w-3,_y+_h-1,_c1) -- x big middle bit
 line(_x+2,_y+3,_x+2,_y+_h-3,_c1) -- x left edge taller
 line(_x+1,_y+5,_x+1,_y+_h-5,_c1) -- x left edge shorter
 line(_x+_w-2,_y+3,_x+_w-2,_y+_h-3,_c1) -- x right edge taller
 line(_x+_w-1,_y+5,_x+_w-1,_y+_h-5,_c1) -- x right edge shorter
 --now the border left side
 line(_x,_y+5,_x,_y+_h-5,_c2) -- x longest leftmost edge
 line(_x+1,_y+3,_x+1,_y+4,_c2) -- x 2 left top
 line(_x+1,_y+_h-4,_x+1,_y+_h-3,_c2) -- x 2 left btm
 pset(_x+2,_y+2,_c2)  -- x 1 top dot
 pset(_x+2,_y+_h-2,_c2)  -- x 1 btm dot
 line(_x+3,_y+1,_x+4,_y+1,_c2)  -- x 2 top curve
 line(_x+3,_y+_h-1,_x+4,_y+_h-1,_c2)  -- x 2 btm curve
 --now the border right side
 line(_x+_w,_y+5,_x+_w,_y+_h-5,_c2) -- x longest leftmost edge
 line(_x+_w-1,_y+3,_x+_w-1,_y+4,_c2) -- x 2 left top
 line(_x+_w-1,_y+_h-4,_x+_w-1,_y+_h-3,_c2) -- x 2 left btm
 pset(_x+_w-2,_y+2,_c2)  -- x 1 top dot
 pset(_x+_w-2,_y+_h-2,_c2)  -- x 1 btm dot
 line(_x+_w-3,_y+1,_x+_w-4,_y+1,_c2)  -- x 2 top curve
 line(_x+_w-3,_y+_h-1,_x+_w-4,_y+_h-1,_c2)  -- x 2 btm curve
 -- top and bottom!
 line(_x+5,_y,_x+_w-5,_y,_c2) -- x top
 line(_x+5,_y+_h,_x+_w-5,_y+_h,_c2) -- x bottom
end

function lerp2(t)return t*t end
function lerp3(t)return t*t*t end
function lerp4(t)return t*t*t*t end
function lerpin2(t)return t-(1-t)*(1-t)end
function lerpin3(t)return t-(1-t)*(1-t)*(1-t)end
function lerpin4(t)return t-(1-t)*(1-t)*(1-t)*(1-t)end
-->8
--●
●s={}
--typ:
	--1 red
	--2 yelo
	--3 cane
	--4 1up
	--5 bow
function ●(x,y,typ)
	local s={x=x,y=y,dy=0,ddy=.125,
	r=4,typ=typ,st="idl",
	tst=rnd(8),
	chst=chst,
	upd=function(s)
		st,tst,typ,x,y=s.st,s.tst,s.typ,s.x,s.y
		s.tst+=1
		if st=="idl" then

		elseif st=="pop" then
   if(tst==1)sfx(32)
   if(tst==2)score+=3m_points(s.x-2,s.y-5,"3")
			if typ==3then--cane
			 if(tst==1)sfx(37)
				if(tst>150)s:destroy()
				for i=1,tst/60 do m_dust(x,y+5,rnd(4)-2,rnd(4)-2,25,split"2,8,7,6")end 			
			elseif typ==5then--bow
			 if(tst%46==0)sfx(38)
				if(tst>400)s:destroy()
			elseif typ==2 then--yellow->red
			 if tst==5 then			  
			 elseif  tst<8 then
					for i=1,6 do m_dust(x,y+5,rnd(4)-2,-2-rnd(4),20,split"9,7,10,7,9")end
				elseif tst==8 then
						s.typ=1
					 s:chst"idl"	
				end			 
			elseif typ==4 then--rockets
				s.dy-=s.ddy*4	
				s.y+=s.dy
				if tst==1 then
					sfx(36)
				 shk=2
				elseif tst==10then
     sfx(63)--oh!xmastree! x2
				elseif tst<15 then
			  for i=1,7 do m_dust(x,y+5,rnd(4)-2,rnd(4)-2,25,split"9,8,9,10")end
				elseif tst>45 then
					m웃(s.x+10,-64)
					m웃(s.x-10,-64)
					s:destroy()
					add(_coroutineshud,cocreate(function()
						sfx(39)--boom
						for i=0,2,.8do
						 yield()
						 cls(9-i)yield()
						end
						for i=0,127,3do
						 line(20,i-2,107,i-2,8)
						 line(20,i+6,107,i+6,8)
						 printoc("extra gnomes!",i,7,2)
							yield()
						end
					end))
				end
			elseif typ==1 then--red
		  for i=1,6 do m_dust(x,y+5,rnd(4)-2,1-rnd(4),25,split"10,8,14,10")end				
				if(s.tst>5)s:destroy()
			end--typ
		end
	end,drw=function(s)
		local typ,st,tst,x,y,r=s.typ,s.st,s.tst,s.x,s.y,s.r
		if typ==1 or typ==2 then
		 local pals
			--if(typ==2)pals="129,9,3,139,11,6,7,10,9,10,131,12,13,7,128"
			if(typ==2)pal(8,10)pal(2,9)pal(14,7)
			spr(16+▥/3.5,x-r,y-r+(rnd()>.99 and 1or 0)+(shk>2 and -1 or 0))--,1,1,nil,pals)--,nil,typ==1 and 1 or 2)
		elseif typ==3 then--cane
			local ani=flr((⧗2*4)%8)
			if st=="idl" then
				ani=0
				spro(128+ani*2,x-8,y-10+(rnd()>.99 and 1or 0)+(shk>2 and -1 or 0),2,2,nil,nil,nil,2)
			else--todo:blink
			 if(tst<90 or (tst\10)%2>1)then
			  spro(128+ani*2,x-8,y-10+(rnd()>.99 and 1or 0)+(shk>2 and -1 or 0),2,2,nil,nil,nil,tst%30>15 and 8 or 2)
 			end
			end
		elseif typ==4 then--rocket
			local ani=(⧗2)%4
			spro(73+ani,x-4,y-10+(rnd()>.99 and 1or 0)+(shk>2 and -1 or 0),1,3,nil,nil,nil,1)
		elseif typ==5 then--bow
			local ani=(⧗2*2)%4\1
			if(st!="pop")ani=0
			if(st=="pop" and (⧗*2)%2>.7 or tst<300)or st=="idl"then
 			spro(160+(st=="pop"and ani*2+4 or 0),
 								x-r,y-r+(rnd()>.99 and 1or 0)+(shk>2 and -1 or 0),2,2,nil,nil,nil,15)
   end
		end	
		pal()
	end,destroy=function(s)
		del(●s,s)				
	end
	}
	if(s.typ=="5")s.r=8
	add(●s,s)
end
✽s={}
function ✽(x,y)
	local s={x=x,y=y,r=1,
	upd=function(s)
	end,drw=function(s)
	 pset(s.x,s.y+shk/3,(t()+s.x)%1>.63and 10or 3)
	 pset(s.x,s.y-1+shk/3,(t()+s.x)%1>.63and 7or 11)
	 pset(s.x,s.y-2,11)
	end,destroy=function(s)
		del(✽s,s)
	end}
	add(✽s,s)
end
function chst(s,st)
		if(st!=s.st)s.st,s.tst=st,0
end
█s={}
function █(x)
	local s={x=x,y=135,r=10,
	upd=function(s)end,
	drw=function(s)
		spr(64+ニ\1*3,s.x-12,s.y-8,3,3)
	end,destroy=function(s)
		del(█s,s)
	end
	}
	add(█s,s)
end
-->8
--웃
웃s={}
function m웃(x,y)
	local s={
	x=x,y=y,
	dx=0,dy=0,
	ddx=.125,ddy=.125,
	r=3,st="idl",hit=nil,
	tst=rnd(8),
	chst=chst,
	upd=function(s)
	 if(s.hit)then 
	 	s.hit-=1
	 	if(s.hit<1)s.hit=nil
		end
		if s.x<0 then
			s.x,s.dx=0,-s.dx
			sfx(34)
		elseif s.x>127 then
			s.x,s.dx=127,-s.dx
			sfx(34)
		end
		if s.y>140 then
			if cleared<required then sfx(30)
			else sfx(61)
			end		 shk=15
			s:destroy()
		elseif s.y>120 then
		 if abs(s.x-bx)<12 then
		 	s.dx=(s.x-bx)/4
				s.y=120
				s.dy*=-1
				sfx(33)
			end
		end
		--s.hit=nil
		for ● in all(●s)do
			if dist(s,●)<7 then
				s.dx=(s.x-bx)/5
				if(s.dy>0)s.dy*=-1--rebota para arriba solamente	
				if(●.typ==5)s.dx=0s.dy=0
				seed=⧗\2
 			sfx(31)
 			s.hit=10
				●:chst"pop"
			end
		end--endcols
		s.dy=mid(-maxdy,s.dy+s.ddy,maxdy)
		s.dx=mid(-maxdx,s.dx,maxdx)
		s.y=s.y+s.dy
		s.x+=s.dx		
	end,drw=function(s)
		circ(s.x,s.y,s.r+2,s.hit and 8 or 7)
		circ(s.x,s.y,s.r+1+(s.hit and s.hit/2.5 or 0),s.hit and 7 or 5)
		if(s.hit)circ(s.x,s.y,s.r+3+ニ,14)
		spro(48+⧗2*2%8,s.x-s.r,s.y-s.r,1,1,nil,nil,nil,1)
		--pset(s.x,s.y,8)
	end,destroy=function(s)
		del(웃s,s)	
	end
	}add(웃s,s)
	return s
end

-->8
--upd
function _update60()
 newgrounds_update()
 ⧗,⧗2,の,ニ,▤,▥      --⧗+=1
 =⧗+.125,⧗2+.25,⧗%9,⧗%2,⧗%3,⧗%4
	if(btn(⬅️))bx-=2.75
	if(btn(➡️))bx+=2.75
	bx=mid(8,bx,119)
 _upd()
end
function upd_intro()
 if(btnp(➡️)and lvl<bestlvl)lvl+=1
 if(btnp(⬅️)and lvl>1)lvl-=1
	if btnp(❎)and not lock and ⧗>3then
		lock=true
	 sfx(35)
		add(_coroutineshud,
						cocreate(function()
							pdx=0
							for i=0,38 do
								py+=i/15
								pal(2,4)
								spr(48+⧗2%8,px,py,1,1,pdx<0)
								if(⧗2%1>.4)circ(px+4,py+4,5,7)
								yield()
							end sfx(59)pal()
							for j=50,111 do	    
							 spr(8+(⧗2\1%2)*4,j,
							 				55+ニ,4,2,flp)
							 for i=0,.5,.03125 do
								 circfill(j+cos(⧗2+i)*4
								 									+27,
								 									--+(flp and -11 or 11),
								 									62+ニ+sin(⧗2+i)*6,
								 								 1+i*4,i>.4 and 6 or 7)
								end
								yield()
     	  printo("BY @gNOMAEL",46,51,8,0)
							end
							for i=0,64,4 do
								rectfill(0,0,99,i,10)
								rectfill(50,0,60,i,8)--bow
							 yield()
							end
							poke(0x5f2c,0)camera(0,-30)
							--lvl=1
							⧗,_upd,_drw=0,upd_pre,drw_pre
							pdx,px=3,-30
							for i=130,0,-8 do
								rectfill(0,i-40,127,-40,10)
								rectfill(30,i-40,51,-40,8)
							 yield()
							end
							lock=nil
						end))
					
	end
 if(px>64+20)pdx=-.5--127+24
 if(px<64-20)pdx=.5-----------plane
 px+=pdx	
end
function upd_play()
 cleared=(100-(#●s/#lvls[lvl])*100)*10\10
 if cleared>required and #웃s<1then
  ⧗,_upd,_drw=0,upd_clear,drw_clear
 elseif balls==0 and #웃s<1 then
  ⧗,_upd,_drw=0,upd_gover,drw_gover
 end
 --plane
 if(px>151)pdx=-2--127+24
 if(px<-24)pdx=2-----------plane
 if btnp(❎)then
  if balls>0then
  		sfx(35)
  	 balls-=1
 	  m웃(px,py-7)shk=5--and #웃s<1
    m_points(px,py+15,"go! ",25)
  else
   shk=9
   sfx(40)
  end
	end
	if(btn(⬆️))cy=min(cy-2,-19)--snow+=1
	if(btn(⬇️))cy=min(cy+2,19)--snow-=1
	for s in all(●s)do s:upd()end
	for s in all(웃s)do s:upd()end
end

function upd_pre()
 if ⧗==.125then py,pdx=120,4
		poke(0x5f2c,0)
		startlvl() 
	end
 --plane
 if(px>151)pdx=-2--127+24
 if(px<-24)pdx=2-----------plane
 if(py>-50)then py-=.75 cy=py-64
 else
  ⧗,_upd,_drw=0,upd_play,drw_play
 end
end
function upd_gover()
 if ⧗==.125then
  if(score>best)then
   best=score dset(0,best) 
   printh("new best "..best)
   
   ng_post_score("9807", score.."")
  end
	end
	if btnp(❎)and not lock and ⧗>3
	then
		lock=true
	 --lvl=1
		add(_coroutineshud,
						cocreate(function()
							for i=0,200,8 do
								rectfill(0,i-40,127,-40,11)
								rectfill(30,i-40,51,-40,10)
							 yield()
							end							
							poke(0x5f2c,3)camera(35,8)--camera(0,-30)
							--lvl=1
							⧗,_upd,_drw=0,upd_intro,drw_intro
							pdx,px,py=3,30,5
							for i=64,0,-4 do
								rectfill(0,0,99,i,11)
								rectfill(50,0,60,i,10)--bow
							 yield()
							end
							lock=nil
						end))
	end
	for s in all(●s)do s:upd()end
end
function upd_clear()
 if ⧗==.125then
	 score+=cleared-required+balls*50
  if(score>best)then
   dset(0,score)best=score 
   printh("new best "..best)   
   ng_post_score("9807", score.."")
  end
  if((lvl+1)>bestlvl)bestlvl=lvl+1 dset(1,bestlvl)printh("new lvl "..bestlvl)
	end

	if btnp(❎)and not lock and ⧗>3
	then
	 sfx(62)
		add(_coroutineshud,
						cocreate(wipelvlcor))
	end
	for s in all(●s)do s:upd()end
end
function upd_end()
 if(px>98)pdx=-2--127+24
 if(px<10)pdx=2-----------plane
 px+=pdx
end
-->8
--drw
function _draw()cls(1)
	_drw()
	runcors()	
	runcorshud()
	camera(cx,cy)
	if(shk>0)shk-=1 camera(cx+rnd(2)-1,cy-shk%2)
	pal(0,130,1)
	pal(split"129,2,3,139,11,6,7,8,9,10,131,12,13,14,128",1)
--?cy,4,4,7
end
function drw_end()
 camera()
 local cs=split"2,8,14,2,15,5,4,3"
 for i=0,#cs do
  rectfill(3+i*2,11+i*2,123-i*2,116-i*2,cs[i])
 end
	for i=0,127,16do
		spro(160+((⧗2+i/8)%8)\1*2,i,0,2,2)
		spro(160+((⧗2+i/8)%8)\1*2,i,113,2,2)
	end
	srand(5)
	for i=0,32 do
	 local x,y=i*4,rnd(64)
	 pset(x,(y+⧗*6)%128,7)
	 pset(x,(y+⧗*6+64)%128,6)
	end
	srand(⧗)
	printoc("you saved xmas!",30)
	printoc("congratulations, you",42,7)
	printoc("had beaten the game.",50,7)
	pal(4,2)pal(3,2)pal(5,2)
 if(⧗%40<24)then
  sspr(8+(⧗%4)\1*8,16,8,8,px,84,16,16,pdx<0)
 else 
 	sspr((⧗%8)\1*8,24,8,8,px,84,16,16,pdx<0)
	end
	pal()
	
	printoc("if you want more",62,7)
	printoc("levels let me know in",70,7)
	printoc("the comments.",78,7)
	printoc("merry xmas",108,8,7)
	printo("-gNOMAEL.",91,120,7,15)
end
function drw_intro()
 cls(15)fillp(♥)rectfill(0,-100,127,127,0)fillp()
	camera(35,8)
	local yof=lerpin4(min(⧗/4,1))*50-33
	spro(200,28,yof,8,4,nil,nil,nil,11)
 if(pdx!=0)spr(33+▥,px,yof-8,1,1,pdx<0)
	if(py<54)spr(40,54,56,4,2,nil,nil,nil,15)
 local blink=(⧗/2)%2
	if ⧗%4>1 and pdx!=0then
	 printo("❎ TO sTART",46,51,5,11)  
 end
 if(lvl>1 and blink>1)print("<",74,67,3)
 spr(6,78,69,2,1)
 print(lvl,90,67,5,11)
 if(lvl<best and blink<1 and lvl<10)print(">",94,67,3)
end
function drw_pre()
	for s in all(█s)do s:drw()end
 drwtree(seed)
	for s in all(✽s)do s:drw()end
	for s in all(●s)do s:drw()end
	for s in all(_fxs)do s:drw()end
	for s in all(웃s)do s:drw()end
 drwplane()
 local cs=split"1,7,5,6,7"
 for i=1,#cs do
  rectfill(27+i,i+⧗,100-i,27-i+⧗,cs[i])
 end
 printoc("lEVEL "..lvl,⧗-3,10,2)
 printoc("cLEAR    %",⧗+8,7,1)
 printoc("      "..reqs[lvl],⧗+8,8,1)
 printoc("TO COMPLETE.",⧗+15,7,1)

end

function drw_play()
	for s in all(█s)do s:drw()end
 drwtree(seed)
	for s in all(✽s)do s:drw()end
	for s in all(●s)do s:drw()end
	for s in all(_fxs)do s:drw()end
	for s in all(웃s)do s:drw()end
 --if(balls>0)
 drwplane()
	--palette, camera y shake
 local cyoffs=30
 if not btn(⬇️) then
		if #웃s<1 then--no balls
			if(cy>py-cyoffs) cy-=2
		elseif #웃s>1 then--multiball
			if(cy<0) cy+=3.5
		else--1ball
		 local 웃y=웃s[1].y
		 if 웃y<0 then--cam not in tree
		 	 if(cy>웃y-cyoffs)cy-=2.5
		 	 if(cy<웃y-cyoffs)cy+=2.5
		 elseif 웃y>125 then--ball down
		 	cy+=5
		 else--falling from plane
		 	if(cy<0)cy+=2
		 	if(cy<-cyoffs)cy+=2
		 end
		end
	end--btn
	hud()
end
function drw_gover()
	for s in all(█s)do s:drw()end
 drwtree(seed)
	for s in all(✽s)do s:drw()end
	for s in all(●s)do s:drw()end
	for s in all(_fxs)do s:drw()end
	for s in all(웃s)do s:drw()end
 if(balls>0)drwplane()	 
 clip(0,0,127,⧗*22+30)
 draw_rwin2(22,42,80,62,2,10,9,15)
 printoc("game over",40,5,3)
 printoc("lEVEL "..lvl,50,10,2)
 printo("rEQUIRED",28,60,7,2)
 printo(required.."%",86,60,7,2)
spr(22,68,59)
 printo("cLEARED",28,69,7,2)
 printo(cleared.."%",86,69,10,2)
spr(23,68,68)
 line(43,77,83,77,6)
 printo("mISSED BY",28,81)
 printo(required-cleared.."%",86,81,5,2)
 if(ニ>.8)printoc("❎ to retry ",93,7,2)
end
function drw_clear()
	for s in all(█s)do s:drw()end
 drwtree(seed)
	for s in all(✽s)do s:drw()end
	for s in all(●s)do s:drw()end
	for s in all(_fxs)do s:drw()end
	for s in all(웃s)do s:drw()end
 if(balls>0)drwplane()
 local prescore=score-cleared+required+balls*50
 printoc("sCORE "..prescore+min(⧗*2,score-prescore)\1,38,7,2)
 clip(0,0,127,⧗*22+30)
 draw_rwin2(22,48,80,72,2,10,9,1)
 printoc("level "..lvl.." cleared!",47,7,2)
 printo("required",28,58,7,11)
 printo(required.."%",86,58,7,2)
  spr(22,68,57)
 printo("cleared",28,67,7,11)
 printo(cleared.."%",86,67,10,2)
  spr(23,68,66)
 line(43,75,83,75,6)
 printo("extra",28,79,7,11)
 printo(min(cleared-required,⧗)\1,86,79,7,2)
 if balls>0 then
	 printo("gnomes left",28,88,7,11)
 	printo(min(balls*50,⧗*4)\1,86,88,7,2)
 	for i=1,min(⧗/2,balls) do
 		spr(48,67+i*5,87)
 	end
 end
 printo("bonus points",28,100,7,11)
 printo(min(cleared-required+balls*50,⧗*3.75)\1,86,100,10,2)
 line(43,96,83,96,6)

 if(⧗%4>1)printoc("❎ to continue ",109,7,2)
end
yofhud=8
function hud()
	camera()	
 local yof=yofhud
	printo("lVL ",1,yof,5,11)
	printo(lvl,14,yof,7,11)
	printo(score,45,yof,(score>best and ニ>1) and 10 or 7,2)
	printo("sCORE ",23,yof,14,2)
	printo(best,86,yof,(score>best and ニ>1) and 14 or 7,2)
	printo("bEST ",68,yof,5,11)
 printo(balls.."⁙",110,yof,7,11)
 --printo("⁙",114,8,5,11)
 circ(122,yof+3+(btn(❎)and rnd(3) or 0),4,14)
 spr(48,118,yof-1+⧗2%2,1,1,true)	
	
	local barw,barprog=110
	barprog=cleared/100*barw
	local barreq=required/100*barw
 rect(6,yof-8+1,7+barw,yof-8+5,2)
 rectfill(6,yof-8+2,7+barreq,yof-8+4,8)

	printo(required.."%",4+barreq,yof-7,7)
 rect(6,yof-8+1,7+barprog,yof-8+5,2)
 rectfill(6,yof-8+2,7+barprog,yof-8+4,(cleared>required and ニ>.8)and 7 or 5)
 line(7+barreq,yof-9,7+barreq,yof-2,ニ>1 and 5 or 8)
	spr(22,1,yof-8)
	spr(23,120,yof-8)
 printo(cleared.."%",2+barprog,yof-7,(cleared>required and ニ>.8)and 10 or 7,11)
 if(cleared>required)printo("cLEARED",15,yof-7,(cleared>required and ニ>.8)and 10 or 7,11)

	if cy<-10 then--and ニ>1
		if(ニ>.7)line(bx-10,125,bx+10,125,2)
		line(bx-10,126,bx+10,126,ニ>1and 2or 5)
	elseif cy>-20 then--plane line
		--if(balls>0)
		if(ニ>.7)line(px-12,0,px+12,0,8)
		line(px-12,1,px+12,1,12)
	end
end
function drwbar()
 if ⧗<50 then
  if ニ>1 then
 		spr(38,bx-18,by-4)
 	else
 	 spr(39,bx+14,by-4)
 	end
 end
 line(bx-6,by,bx+6,by,2)
 line(bx-6,by+1,bx+6,by+1,0)
	spr(0+(▥+1)%4,bx-12,by-3-▥/3,1,1,nil)--,"1,2,3,139,11,6,7,8,9,10,5,12,13,14,128")
	spr(0+▥,bx+5,by-3-▥/2.5,1,1,true)--,"1,2,3,139,11,6,7,8,9,10,5,12,13,14,128")	
end
function drwplane()
 if(⧗%9<.1 and balls>0)m_points(mid(1,px-10,88),py-8,"❎ to jump",44)
 local flp=pdx<0
 px+=pdx
 if(rnd()>.9)m_bubble(px+(flp and 9 or -9),py+rnd(6)-2,flp and .5 or -.5,0,23,{7,6,13,13},1,.25)
 spr(8+(⧗2\1%2)*4,px-16,
 				py-7+ニ,4,2,flp)
 for i=0,.5,.03125 do
	 circfill(px+cos(⧗2+i)*4--*(flp and 1 or -1)
	 									+(flp and -11 or 11),
	 									py+ニ+sin(⧗2+i)*6,
	 								 1+i*4,i>.4 and 6 or 7)
	end
end
function drwtree(seed)
 for i=1,15do pal(i,0)end
 for i=-2,128,43do
  for j=-99,66,50 do
 	 spr(202,i,j,6,4)
 	end
	end pal()
	rectfill(58,25,70,127,15)--trunk
	drwbar()
	srand(seed)
 if(snow%5>=1)pal(3,11)pal(4,4)pal(5,7)
 if(snow%5>=2)pal(3,11)pal(4,7)pal(5,6)
 if(snow%5>=3)pal(3,13)pal(4,6)pal(5,7)
 --if(snow%5>=4and (⧗*2)%2>1.2)pal(3,13)pal(4,10)pal(5,7)
 if(snow%5>=4)pal(3,12)pal(4,7)pal(5,6)

	for j=-2,112,6 do
 	for i=-j/2-4,j/2,4do
			for k=1,3 do
			 ?"★",i+61.5+rnd(k+1),j+rnd(5),2+k
			end
		end
	end srand(⧗)
	spr(46,55,-12+(shk>2 and -1 or 0),2,2)
 pal()
end

function wipelvlcor()
	lock=true
	local str=""
	for i=1,4do	str..=" level "..lvl end
	for i=0,64,3do	 
		rectfill(0,-20,127,i,8)fillp(∧)
		rectfill(0,-20,127,i*.77,14)fillp()
		for j=0,16do circfill(j*8,i,4,7)end
		printo(str,-2,i-6,7,3)
		rectfill(0,200,127,127-i,8)fillp(∧)
		rectfill(0,200,127,127-i*.77,14)fillp()
		for j=0,16do circfill(j*8,127-i,4,7)end
		printo(str,-2,129-i,7,3)
		yield()
	end
	cls(14)yield()
	if lvl<20 then
		lvl+=1startlvl()shk=19
		_upd,_drw=upd_pre,drw_pre
	else
		_upd,_drw=upd_end,drw_end

	end
	⧗,px=0,-32
 str=""
	for i=1,4do	str..=" level "..lvl end
	for i=67,-20,-4do			
		rectfill(0,-20,127,i,8)fillp(∧)
		rectfill(0,-20,127,i*.8,14)fillp()
		for j=0,16do circfill(j*8,i,4,7)end
		printo(str,-2,i-6,7,3)
		rectfill(0,200,127,127-i,8)fillp(∧)
		rectfill(0,200,127,127-i*.8,14)fillp()
		for j=0,16do circfill(j*8,127-i,4,7)end			
		printo(str,-2,129-i,7,3)
		yield()
	end
	lock=nil				
end
-->8
--lvls
reqs=split"42,54,47,42,50,88,56,69,75,65,95,85,85,92,79,90,86,83,91,95,1"
lvls={
split"1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1",--lvl1
split"2,1,1,4,2,2,2,1,1,1,1,1,1,1,1,1,2,1,1,1,1,2,2,1,1,1,1,1,1,1,2,1,2,1,2,1,2",--lvl2
split"2,2,1,2,2,1,1,1,3,1,2,1,1,1,2,3,1,1,2,2,1,1,1,2,1,1,2,3,2,1,1,2,1,2,1,2,1",--lvl3
split"1,1,3,3,1,2,2,2,2,2,1,1,1,1,1,2,2,2,2,2,1,1,1,1,1,2,2,1,2,2,3,3,3,3,3,3,3",--lvl4
split"1,1,1,1,1,2,2,2,2,2,1,1,1,1,1,3,3,3,3,3,1,1,1,1,1,2,2,2,2,2,3,2,3,2,3,2,3",--lvl5
split"1,1,1,1,1,4,2,2,2,4,1,1,1,1,1,3,4,3,4,3,1,1,1,1,1,2,2,2,2,3,2,3,2,3,2,3,2",--lvl6
split"5,1,1,1,1,2,2,2,2,2,1,2,5,2,1,3,2,4,2,3,1,1,1,1,1,2,2,2,2,3,2,3,2,3,2,3,2",--lvl7
split"2,1,1,1,1,5,2,1,1,1,1,5,1,5,1,3,2,1,2,1,1,3,3,1,1,2,2,2,3,1,2,2,3,2,2,2,2",--lvl8
split"1,2,1,1,2,5,2,2,2,2,1,1,1,1,1,3,4,3,3,3,1,1,1,1,1,2,2,2,2,2,5,2,3,5,3,2,5",--lvl9
split"1,3,1,1,2,5,2,2,2,2,1,1,1,1,1,5,2,2,3,3,1,1,1,1,1,2,2,2,2,2,5,2,5,1,5,2,5",--lvl10
split"1,4,1,1,1,4,1,1,1,4,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1",--lvl11
split"2,5,3,1,1,4,1,2,4,2,1,2,1,2,1,3,5,3,1,3,1,1,1,1,1,2,2,2,2,1,2,5,2,5,2,5,2",--lvl12
split"2,1,1,4,2,2,2,5,2,5,1,1,1,1,1,1,2,1,1,1,1,2,2,1,1,5,1,5,1,5,2,3,2,3,2,3,2",--lvl13
split"1,5,4,2,3,2,2,4,1,4,1,2,1,2,1,3,1,3,1,2,1,2,1,2,1,2,3,2,2,3,2,2,2,2,2,2,2",--lvl14
split"1,2,5,1,2,1,2,1,1,5,2,2,2,2,1,1,1,1,5,1,2,1,2,1,2,1,2,2,2,5,3,1,3,1,3,1,3",--lvl15
split"2,5,1,4,2,2,2,1,1,1,1,1,1,1,1,1,2,1,1,1,1,2,2,1,1,1,5,1,1,1,5,3,2,3,2,3,2",--lvl16
split"5,3,4,1,5,2,2,2,2,2,1,5,1,2,1,2,4,2,5,2,3,2,2,2,2,2,5,5,2,3,2,3,2,3,2,3,2",--lvl7
split"2,2,1,2,2,1,1,1,3,1,2,1,5,1,2,3,1,5,2,2,1,4,1,2,5,1,2,5,2,1,1,2,1,2,1,2,1",--lvl18
split"2,3,5,2,2,5,2,2,2,2,5,2,2,3,2,2,2,2,2,2,5,2,5,2,5,2,4,2,2,2,2,2,2,2,2,2,3",--lvl19
split"3,2,2,2,5,2,5,5,2,5,2,3,2,3,2,5,2,2,2,3,5,4,5,2,2,2,2,2,2,2,2,2,2,2,5,2,5",--lvl19
split"5",--lvl8
}
function startlvl()
 for s in all(●s)do s:destroy()end	
 for s in all(✽s)do s:destroy()end	
 for s in all(웃s)do balls+=1s:destroy()end	
	snow=lvl-1
	--timer=1
	balls,required=maxballs,reqs[lvl]
	local k=0
	for j=3,114,12do 
	 for i=-j/2,j/2,18do k+=1
	  if(lvls[lvl][k])then
			 ●(i+60+rnd(12),j+rnd(6)-3,lvls[lvl][k])--typ)
			end--lvls lvl k
		 ✽(i+65+rnd(6),j+rnd(8)-4)
	end end

end
-->8
function ng_post_score(id,score,decimal_places)
	ng_post_score_id=id
	ng_post_score_value=tostr(score)
	ng_post_score_decimals=decimal_places
end

function ng_open_html_scoreboard(id)
	ng_html_scoreboard_id=id
end

function newgrounds_update()
	local mtype=peek(0x5f81)

	if (mtype!=0) memset(0x5f80,0,128)
	if peek(0x5f80)==0 then
		if ng_html_scoreboard_id then
			poke(0x5f80,6)
			ng_write_string_digits(ng_html_scoreboard_id,2)
			ng_html_scoreboard_id=nil
		elseif ng_post_score_id then
			poke(0x5f80,4)
			ng_write_string_digits(ng_post_score_id,2)
			ng_write_number(ng_post_score_value,3+#ng_post_score_id,ng_post_score_decimals or 0)
			ng_post_score_id=nil
		end
	end
end

function ng_write_string_digits(digits,offset)
	digits=digits..""
	offset+=0x5f80
	-- if you get an error here:
	-- did you forget to send your
	-- id-number as a string value?
	poke(offset,#digits)
	for i=1,#digits do
		poke(offset+i,sub(digits,i,i)+0)
	end
end

function ng_write_number(number,offset,decimal_places)
	number=max(number)
	offset+=0x5f80
	poke(offset,5+decimal_places)
	for i=1,5+decimal_places do
		poke(offset+i,number/10^(5-i)%10)
		if (i==5) number%=1
	end
end
__gfx__
00000000003500000050000000550000000000000000000080080808008000000000000000355500011111100000000000000000000550000111111000000000
03555000000550000035500000055000000000000000000080080808000000000000000000033350122222210000000000000000003335501222222100000000
00035500000355000003550000035500000000000000000088008008808000000011110000103335282888221000000000111100001033352828882210000000
003553000035530000355300003353000000000000000000000000000000000001ddc11111219191111118811000000001ddc111112191911111188110000000
009191000091910000919100009191000000000000000000000000000000000001ddcc19912277761dccc1111100000001ddcc19912277761dccc11111000000
007777000077770000777700007777000000000000000000000000000000000001ddccc111111111dcccccc11310000001ddccc111111111dcccccc113100000
0055730000557330005573000355730000000000000000000000000000000000001111ccccccccccccccccc135310000001111ccccccccccccccccc135310000
03000030030000000300003000000030000000000000000000000000000000000199991c1111111111ccccc1353100000199991c1111111111ccccc135310000
000d0000000d0000000000000000000000878000000000000003000000030000199aaa9122282888221dddd133310000199aaa9122282888221dddd133310000
00d6600000d660000000000000000000067227000000000000343000003030000199992228822888221ddddd131000000199992228822888221ddddd13100000
00888000002880000000000000000000082068000000000000343000003030000011112888228888221dddd1110000000011112888228888221dddd111000000
021e1800028ee8000000000000000000000027000000000003444300030003000000012222888882221111110000000000000122228888822211111100000000
02888800028888000000000000000000000068000000000003444300030003000000012888888222210000000000000000000128888882222100000000000000
02288200022882000000000000000000000027000000000034444430333333300000012288822221100000000000000000000122888222211000000000000000
00222000002220000000000000000000000068000000000000030000000300000000001222222110000000000000000000000012222221100000000000000000
00000000000000000000000000000000000027000000000000000000000000000000000111111000000000000000000000000001111110000000000000000000
33bb00000000000000000000000000000044000000000000000a70007a0000000000000000000000011111100000000000000000000000000000000090000000
0333b000000000000444000004444000030440000000000000a7200027a0000000000000000000001222222100000000000000000000000000000009a0000000
0909288000444000303440003033430000034400000000000a720000027a000000111100001000002828882210011000000000000000000000000009aa000000
077288e80303440000344300009191000034430000000000a72000000027a00001ddc111112100011111188110166100000000000000000000000099aa000000
0339888900344300009191000066160000919100000000002a700000007a200001ddcc19912210161dccc11111661000000000000000000000000999aaa00000
33b22822009191000066760000567400006676000000000002a7000007a2000001ddccc111111111dcccccc113161000000000000000000099999999aa99999a
003022200066760000546400000600000054640000000000002a70007a200000001111ccccccccccccccccc13531000000000000000000000aa99999a9999aa0
00000000030460300030300000030000000330000000000000022000220000000199991c1111111111ccccc135310000000000000000000000aaaa9999aaaa00
2220000000200000000002000020000000000000000002000000000000000000199aaa9122282888221dddd1733100000000000000000000000aaaa99aaaa000
02220000022220000000022000620200020002000002200000000200000220000199992228822888221ddd176310000000000000000000000000999a9aaa0000
02222000000222000226902020260200022620200096226202162000002219000011112888228888221dd177610000000000000000000000000099aa99aaa000
091910000001922000261220022712200667620002197620229760000229962000000122228888822211117610000000000000000000000000099aaa999aa000
06676000026791200067922002699220091912000229100022162000022172200000012888888222210000110000000000000000000000000009aaaa999aaa00
0226200026226900002612000091220002222000002220022296220002006202000001228882222110000000000000000000000000000000009aaaa229999a00
0200020000022000020000000002200000000000000222202000000002002600000000122222211000000000000000000000000000000000009aa00220099aa0
000000000020000000000000000000000000000000000000020000000020020000000001111110000000000000000000000000000000000009a0002222000990
00000000000220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000008882aa220000000000000000000222200000000000000000000000000000000000002e0000002e0000002e0000002e000000000000000000000000000
000000822288aaa2200000000000000022aaaa22000000000000000000000000000000000028e8000028e8000028e8000028e800000000000000000000000000
00000829aa28228882200000000000288829aa99220000000000000000000000000000000028ee000028ee000028ee000028ee00000000000000000000000000
000222899988888228a2200000002282228829222222000000000000000000000000000002288e8002288e8002288e8002288e80000000000000000000000000
0009aa288822889a289aa0000002a829aa28828882a2200000000000000000000000000002888e8002888e8002888e8002888e80000000000000000000000000
000999a22889288888aaa0000099aa88888288aa289aaa00000000000000000000000000228888e8228888e8228888e8228888e8000000000000000000000000
0009999288aa92289aaaa000009999222889889888aaaa00000000000000000000000000228888e8228888e8228888e8228888e8000000000000000000000000
0009999229aaaaaaaaaaa0000099992288aa92889aaaaa0000000000000000000000000022888882228888822288888222888882000000000000000000000000
000099922999aaaaaaaaa0000099992299aaaaaaaaaaaa0000000000000000000000000002222260022222200222222002222220000000000000000000000000
000022922999aaaaaa990000000299229999aaaaaaaa900000000000000000000000000006226620066226600867226008877220000000000000000000000000
000099222999aaaa99aa0000000922229999aaaaaa99a00000000000000000000000000008877820068877200668876006678860000000000000000000000000
000099922299aa99aaaa0000000999229999aaaa99aaa00000000000022000000000000006678860086778200887772008887760000000000000000000000000
00009992292299aaaaaa0000000999922299aa99aaaaa000000000022aa220000000000006888720086888600667882006677820000000000000000000000000
000099922999aaaaaaaa000000099992292299aaaaaaa0000000022aaaaaa2200000000008877820068877200688876008688860000000000000000000000000
000099922999aaaaaaaa0000000999922999aaaaaaaaa00000022aaaaaaa88822000000000222200002222000022220000222200000000000000000000000000
000099922999aaaaaaaa0000000099922999aaaaaaaa0000022aaaaaaa8888aaa220000000096000000960000009600000096000000000288882888880000000
000000922999aaaaaa000000000000922999aaaaaa00000009aaaaaa8888aaaaaaa0000000090600000906000009060000090600000002800082000228000000
000000002999aaaa00000000000000002999aaaa000000000999aa8888aaaaaaaaa0000000090000000900000009000000090000000002822228222228999000
000000000099aa0000000000000000000099aa000000000009999288aaaaaaaaaaa0000000000600000006000000060000000600000022288822888822299000
00000000000000000000000000000000000000000000000009999229aaaaaaaaaaa0000000000000000000000000000000000000000999999922999999299000
0000000000000000000000000000000000000000000000000099922999aaaaaaaaa0000000000600000006000000060000000600000aaaaaa88aaaaaa9292000
0000000000000000000000000000000000000000000000000022922999aaaaaa9900000000000000000000000000000000000000000aaaaaa88aaaaaa9229000
0000000000000000000000000000000000000000000000000099222999aaaa99aa00000000000000000000000000000000000000000aaaaaa88aaaaaa9299000
0000000000990a00220000000000000000000000000000000099922299aa99aaaa00000000000000000000000000000000000000000999999889999992299000
000000000000992200000000000000000000000000000000009992292299aaaaaa000000000000000000000000000000000000000009aaaaa88aaaaa99299000
0000000000000a00000000000000000000000000000000000099922999aaaaaaaa000000000000000000000000000000000000000009aaaaa88aaaaa99299000
0000000000000a00000000000000000000000000000000000099922999aaaaaaaa000000000000000000000000000000000000000009aaaaa88aaaaa99299000
000000aa00000a00000099000000000000000000000000000099922999aaaaaaaa000000000000000000000000000000000000000009aaaaa88aaaaa99290000
00000000aa000a00009900000000000000000000000000000000922999aaaaaa00000000000000000000000000000000000000000009aaaaa88aaaaa99200000
0000000000aa0a00990000000000000000000000000000000000002999aaaa0000000000000000000000000000000000000000000009aaaaa88aaaaa99000000
000000000000aa99000000000000000000000000000000000000000099aa00000000000000000000000000000000000000000000000999999889999990000000
00000000000000000000000000000000000000000000000000000000000000000000007200000000000000000000020000000000000000000000000000000000
00000000000000000000000000000000000000000000000007000000000000000000008600000000000000000000687000000000000000000000000000000000
00000000000000000000000000000000000000000000000028200000000000000000007200000000000000000002720000000000000000000000000000000000
00000000000000000000000000000000000000000000000006760000000000000000008600000000000000000068600000000000000000000000000000000000
00000000000000000000000000000000000000000000000000282000800000000000007200000000000000000272000000000000000000000000000000000000
00000000000000000000000000000000000000086000000000067602760000000000008600000000000000006860000000000000000000000000000000000000
00000087800000000000068700000000000000027800000000002820280000000000007200000000000000027200000000000007878787870000000000000000
00000672270000000000872680000000000000002700000000000672670000000000008602800000000000072020000000000082626262620000000872000000
00000820680000000000020270000000262626262800000000000027800000000000007227600000000000086278000000000072000000000000007627600000
00000000270000000000002720000000787878787000000000000000000000000000000878000000000000007860000000000087200000000000008202820000
00000000680000000000068600000000000000000000000000000000000000000000000000000000000000000000000000000006800000000000006720676000
00000000270000000000272000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800028200
00000000680000000006860000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006760
00000000270000000027200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000282
00000000680000000786000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000070
00000000270000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000eeeeeee000000000000000000000000022222000000000000000000000000000222220000000000000000000000000000000000000
0000000000000000000000ee8888ee000000002222200000000002eeeee820000000002222200000000008eeee82000000000000000000000000000000000000
00000000000000000000008888888e00000022eeeee2200000002eeeee8ee200000002eeeee200000002ee8888ee200000000000000000000000000000000000
000000000000000000000088888822000002ee88888ee2000002ee88ee888e200002eee8888ee200002ee8888888e0000eeee000000000000000000000000000
0eeee000000eeee00000002111882000002eee88888eee000002e88222288820002e8ee88888ee20002eee22228ee200e8888ee2000000000eeee000000eeee0
08888e222ee8888e00eeee2218122000000eeee222ee8e02000e8882882888e2028e88e222eeee8202e88e2882eeee208888888e000eeee008888e222ee8888e
e88888e2e88888880ee222e22122000002e88ee8882288e2002e882888828ee202e88228882288e202e8828888288e202888888222e88880e88888e2e8888888
88888882288888820e1112e12220000002e88288888288e2002e8e28888eeee202e88288888288e202e8828888288e20288111222e88888e8888888228888882
2888112222111882028881121000000002e88218888288e2002eee28888288e202e8828e888288e202e8828888288e2022181222288888882888112222111882
2111222222218122088888882000000002e88221812288e2002ee881888188e202e8812888ee88e202e88ee882188e2002212200221188822111222222218122
22222000002212200288888220000000021eeee222e88e820002e88821288e20028e8ee122e1ee12002ee1e122e8e20000222000222211122222200000221220
02220000000222000122822210000000002ee88888ee8e20000218888e888e20002eee88888eee20002eee8888ee120000000000000222220222000000022200
0000000000000000001222110000000000021e8888ee1200000028888ee8120000021e88888e120000021e8888ee200000000000000022200000000000000000
000000000000000000000000000000000000221ee1e2200000000281ee1e20000000221ee1e22000000028e1e182000000000000000000000000000000000000
00000000000000000000000000000000000000222220000000000022222200000000002222200000000002222220000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000070777777777777777777777777777777777777777770700
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000007000700070007000700070007000700070007000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000070707070707070707070707070707070707070700000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000700070007000700070007000700070007000700070000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000005000000080000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000070708077777777777777777777705077777080777770700
00000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000005000000080000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000008088800000555000800000805055500080005550000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000008800080005000500800000805500050080050005000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000008000008050000050800000805000005080500000500
00000000000000000000000000000000000000000000000000000000000000000000000000000000000008000008050000050800000805000005080500555500
00000000000000000000000000000000000000000000000000000000000000000000000000000000000008000008050000050800000805000005080500000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000500800080005000550080008800500050080050000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000500088800000555050008880808055500080005550000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000500000000000000000000000008000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000505550008000008000555500888888005550008088800
00000000000000000000000000000000000000000000000000000000000000000000000000000000000550005008000008005000050008000050005008800080
00000000000000000000000000000000000000000000000000000000000000000000000000000000000500000508000008050000000008000500000508000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000500000508000008055555550008000500555508000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000500000508000008000000050008000500000008000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000050005000800088050000500008000050000008000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000005550000088808005555000000888005550008000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000070777777777777777777777777777777777777777770700
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000700070007000700070007000700070007000700070000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000070707070707070707070707070707070707070700000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000007000700070007000700070007000700070007000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000070777777777777777777777777777777777777777770700
__label__
hhhh3hhhhhhhhhhhhhhhhhhhhhhjjjjjjjjjjjjjhhhhhhhhhhhhhhhhh9aaaaggiiiibiihiiiiighhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh3hhhh
hii3r3222222222222222222222j777j7j7j7j7j222222222222222222222222i777b7i2i7i7i22222222222222222222222222222222222222222iiii3i3iii
hhh3r3bbbbbbbbbbbbbbbbbbbbbjjj7j7j7jjj7j888888888888888888888888i7iib7iiiii7ieghhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh2hhhh3h3hhh
hh3rrr3bbbbbbbbbbbbbbbbbbbbj777j777jj7jj888888888888888888888888i777b777ii7ii8ghhhihhhhhhihhhihhhihhhihhhihhhihhhihhh2hhh3hhh3hh
hh3rrr3bbbbbbbbbbbbbbbbbbbbj7jjjjj7j7jjj888888888888888888888888iii7b7i7i7iii2gihihihhhhihihihihihihihihihihihihihihi2ihi3ihi3ih
h3rrrrr32222222222222222222j777j2j7j7j7j222222222222222222222222i777b777i7i7i22222222222222222222222222222222222222222hi3333333i
hhhi3hhhhhhhhhhhhhhhhhhhhhhjjjjjhjjjjjjjhhhhhhihhhhhhhhhhh777g2hiiiibiiiiiiii2ghhhhhhhhhhihhhhhhhhhhhhhhhhhhhhhhhihhhhhhhih3hhhh
jjjihiiiiiiiijjjjjiiiii2222ihiiiiihihiiiiiii2222222222222rr77g22222jjjjj22h22gghiiiii222222222222222iiiiiiiiijjjjjhiiiiihee222ii
jbjijjjjjjjhhj777jhhhh22ee22222222222222222h2777277727772hrrrgg222gjbbbjjjjjjjjjjjjjh277227772727272hhhhhhhhhj777jjjjjheei222ehh
jbjijbjbjbjhhjjj7jhihh2e2222ee22ee2ee22eee2h2722222727272jrjrrgggggjbjbjbbbjjbbjbbbji22722727272727222hhhihhhj7j7j7j7jheh2222eii
jbjijbjbjbjhihhj7jhihh2eee2e222e2e2e2e2ee22h2777227727772jjjjjj7rrrjbbjjbbjjbjjjjbjjhi2722727277727772ihhihhhj7j7jj7jjehhh9h9heh
jbjjjbbbjbjjjhhj7jhihh222e2e222e2e2ee22e222i2227222727272jjjjjj7rrrjbjbjbjjjjjbjjbjhh22722727222727272hihihhhj7j7j7j7jeih6766heh
jbbbjjbjjjbbjhhj7jhihh2ee222ee2ee22e2e22ee2i2777277727772jjjjjihjrrjbbbjjbbjbbjjjbjii277727772h2727772hihihhhj777jjjjjeih2622hei
jjjjjjjjhjjjjhhjjjhihh2222h2222222222222222h2222222222222jj37jijhrjjjjjjjjjjjjjhjjjhh222222222h2222222hihihhhjjjjjhhhhhe2ihi2ehh
hihhihhhihhhihhhiihhihhhiihhihhhihh77777hhhhihhihhhihrr777r777j77j777777hhhihhihhihhhhhihhihhhihhhihhhiihhihhhiihhihhhieeihheehh
hihhhiiihhhhhiiihihhhiiihihihiiihh7hhhbi7ihhihhhiiihj777777rjjrr7777777777ihhhihhhiiihhihhhiiihhhhhiiihihhhiiihihihiiihhheeehiii
hihhhhhhhhhhhhhhhhhhhhhhhhhihhhhh7hh2hhhb7hhihhhhhhjjj77777rrjjr7rrrj7777hjhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhihhhhhhhhhhhhhh
hihiiihhhihhhhhihhhiiiihhiiiiiih7ih2222hhi7iihiiijjjjj7777777jrrj7hjjrii7jjjiiihhhihhh2ehhiihhhihhhhhihhhiiiihhiiiiiihhiiihhhihi
hiihhhihhihhhhhihhihhhhihhhihhhh7bhhh222hh7hiihhhijjjjr77777jj7j7jjjr7rjjrj7jjhihhiih28e8hhhihhihhhhhihhihhhhihhhihhhhihhhihhiih
hihhhhhihihhhhhihihhhhhhhhhihhhi7bhhhh922h7hihhhhhjhrr777rjjrj7777rr777rrr777hhhihihh28eehhhhihihhhhhihihhhhhhhhhihhhihhhhhihihh
hihhhhhihihhhhhihiiiiiiihhhihhhi7hh2679h2h7hihhhhhih77777jj777j7777777rr7777777iihih2288e8hhhihihhhhhihiiiiiiihhhihhhihhiiiihihh
hihhhhhihihhhhhihhhhhhhihhhihhhi7h262269hh7hihhhhhihr77jjrrr77r7rrr7777rr77r77hhhhhh2888e8hhhihihhhhhihhhhhhhihhhihhhihhhhhhhihh
hhihhhihhhihhhiihihhhhihhhhihhhhihhhh22hh7hhhihhhihrrrhhrrrr7rrrrrr7777rr7jrr7hhhhh228888e8hihhhihhhiihihhhhihhhhihhhhihhhhhhihh
hhhiiihhhhhiiihihhiiiihhhhhhiiihhi7h2hhh7hhhhhiiirrr7rrrrrrrrirrr7777777rr7rrrrhhhh228888e8hhhhhhiiihihhiiiihhhhhhiiihhiiihhhihh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh77hhhhhhhhhhr77rrrr7rrgrrr77777777rrarrrhhhhh22888882hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii77rr77r777rr7777777jrj7j777iriiiihh222226hhiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhjjj77rrj7777777777777jgg7777777hhhhhh622662hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hihhhihhhihhhihhhihhhihhhihhhihhhihhhihhhihhihhhjj7jr777777j77777jg7gg7j7777jj7hihhh887782hihhhihhhihhhihhhihhhihhhihhhihhhihhhi
hhihihihihihihihihihihihihihihihihihihihihhhhihijrhi77a7hjjj7777jgggg77777jjj777hihh667886hhihihihihihihihihihihihihihihihihihih
hhhihhhihhhihhhihhhihhhihhhihhhihhhihhhihhhhhhihrr777777jjj777jrjgg777777jj7777777ih688872hhhihhhihhhihhhihhhihhhihhhihhhihhhihh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhrrr7r7777eeeee77rrr7gr7j7777jr77777jhh887782hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiijr7rr7jee7rj77eerr77rjjj7jjrrr7jrr7jjhh2222hhiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhj7rrrrrer777777rre7rrrrjjjjrrrrrrrrdrrhhhe6hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhjjjj7rrre777hhhrr7rjejrrjjrrrrrrrrrrd66jhhh9h6hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhj7j7rhje77hh2hhhg7jejrj7jrrrrrrrhrh8887hhheehhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh773hjhe777h2222hhr7jejgarrrrrrhr7h2heh87hehhehhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh77777r7de777hhh222hh7jejjjrrrrr7h7jj28888777jeehhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhj777rrd6e777hhhh922h7je7rj7jjj77777j2288277hjh6hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhr7rrrr88er7hh2679h2h7re777777777778j7222hr7h3hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh77777rjrrjrr2hee87h262269hh77e777jr77777j77777hhhhjhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh78887jrjjj7j2888ejhhhh22hh7rerr777777777j78887hhhjeeeehhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh77787rjjj7772288e7r7h2hhh7rrerrr77777778777887hjjjej777hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh7887rr77777r2227ejrhhh77rrerrrrg7rr7777777887h7jje7e7777hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh77787rrj777j777r77eej7jrjeer7jgr77rr7r8777877788j7r77777hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh78887h777r7777777rrjeeeee777jjj77jrrjrrr888887777rr78hh7hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh7777777rrrr77777rjrjjjrgg7jjr77jjjrjjjrr7778878rr8rrr88hh8hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhjj77777rr7rhhrr7j7jjhgd7grrr77jjjjjhrrrj7887rrrr8rrhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhjj77777777hjrrrr77777jhd66rrr7jrjjjrrrrr8778888rrrrr8h8hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhrr7777777jj777777777jjaaarr7jjjjjrrrrr88788888r88rrrrhhhhh8hhhhhh8hhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhjr7jj77jj7777r77777779h7hajjjjrrr7rr7777787787rr8r87h8h8hhhhhhhhh8hhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhrhhj7jrjj777j7j7rrj79aaaajjrr7j777r8777878877888h777hhh88hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii7iiiirr7rjr7jjj7rrrrrr99aa9jj7777777777iii7788877j777888i88iiiii8ii8iiiiiiiiiiiiiiiiiiiiiiiii
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh777hhhhrarr7rrj77jrrrrhh999r3g77777777hhh8h8878787j87878h78hhhhhh88hhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhihhhihhhihhhihhhihhhihhhihhhi7777777irrrr777777jj77rrrrrr7rr777g7g7g7rhihh7787j77777887787ihh88hh8ihhhihhhihhhihhhihhhihhhihh
hhihihihihihihihihihihihihihihihi77777ijir7777r7jjr7rrrjjjr77777777jgggrrrhjjj77777777788778877hihihi8ihihihihihihihihihihihihih
hihhhihhhihhhihhhihhhihehihhdihhh7rrr7ejjrj77rrr77777rr7j777777777r7jrrr7rrrjj7jj77777rrr77777h8h8hihhhihhhihhhihhhihhhihhhihhhi
hhhihhhhhhhhhhhhhhhhhhhhhhhd66hhhhrrjjj77jjrrrrrrr777777j7777r7rjr777jr777r7j7ih87rr888r88jjr7rhhhhhhhhhhhhhhhhhhihhhhhhhihhhhhh
hihihiiiiiiiiiiiiiiiiiiiiih8e8iiiirir7777jrer7rr7r7rji777j77ggrr7777j777j777778788rjjjrjj77778rr8iiiiiiiiiiiiiiihihiiiiihihiiiii
hhhihhhhhhhhhhhhhhhhhhhhhh2heh8hhhhrr7777rre777777hjjj7hhj777gr7777jj77rj77j777hhjhjjjjjj78888rr8hhhhhhhhhhhhhhhhihhhhhhhihhhhhh
hhhihiiihhhhhiiihhhihhhhhi28888ihrrr777rrr7777777jjrj7jd737777777jj77jrr77jj777hjjjjrhh8877787jr8hhiiihhhihhhhhihihiiihhhihhhiii
hhhiihhhihhhihhhihhihhhhhi22882hrr777777rrj7777777rr77d66777777777jjrr77jjj777jjj8jrrjj77a78877jjh8h8h8hhihhhhhihiihhhihhihhihhh
hhhihhhhhihihhhhhieihhhhheh222rrrrr7777jrrr7rr7rrr77778887jjr77jrrjg7rr77j77777jj8r8rr8887778787hihhh8hihihhhhhihihhhhhihihihhhh
hhhihhhhhihihhhhhihihhhhhihihjjrrr7jjjj777rrrrrrrrr7r2heh8jgrgrrrrrggggggja7rgggggg777rr7788887777hhhhhihihhhhhihihhhhhihihihhii
hhhihhhhhihihhhhhihihhhhhihihhjr7jr7jrjj7jr77hrrrrr77288887gjjjrrrrgeeeeggggggeee8g87778787877777ihrhhhihihhhhhihihhhhhihihihhhh
hihhihhhihhhihhhiihhihhhiihhihjhirrarrrhjjjh77rihhr7h22882gjjjr7rrgg8888e222ee88888878887rrh78rh8hrrrhiihhihhhiihhihhhihhihhihhh
hihhhiiihhhhhiiihihhhiiihihihi7rr7rrrrjjjj7j777hjr7777222jjjrrrr77ge88888e2e8888888g77787r8r8ihhrr8rrrrihhhiiihihihiiihhhihhhiii
hihhhhhhhhhhhhhhhhhhhhhhhhhih777777rrr7jj777777j7777777jj7je7jjrr7g88888882288888828j7888888r7hjj7rrrrhhhhhhhhhhhihhhhhhhhhhhhhh
hihiiihhhihhhhhihhhiiiihhii77777777r777777777jrrr7777jjj77jjgejrj7g2888hh2222hhh882g87787rrr7877777jhrhhhiiiihhiiiiiihhiiihhhihi
hiihhhihhihhhhhihhihhhhihhhj7jj777jjj7777rr7rrjrr7r7rr77777777jgg7g2hhh2222222h8h22g88887777878887777ihhjhhhhihhhihhhhihhhihhiih
hihhhhhihihhhhhihihhhhhhhhhr7rj7jjjjj7jj7rrrrrjrjjrrrrj777e7gggrggg22222ggggg22h22g8777777r777778777hihi7hhhhhhhhihhhihhhhhihihh
hihhhhhihihhhhhihiiiiiiihh7irjjrrhjriihehrrhjjrjjrrrjj77hj7jggrrr7gg222gghrrgg222g8jr7jih8r788788777hihiaiiiiihhhihhhihhiiiihihh
hihhhhhihihhhhhihhhhhhhih777jjjrrjrreh7ihhjhjh22222rr77jj777rrrj777gggggrrrrrgggggr3rjj78rr7r77787778ihhhhhhhihhhihhhihhhhhhhihh
hhihhhihhhihhhiihihhhhi777jjjjrrr7rrr777hrj7h2287822777777777re7777d7jr7rrrrr7778rrjjj7r888777888778778i8hhhihhh8ihhhhihhhhhhihh
hhhiiihhhhhiiihihhiiiihh777jrrr77a77777jrr7772672272777777777rj777d66r77jr7777787r777777777jj7777877788riiiihhhhhhiiihhiiihhhihh
hhhhhhhhhhhhhhhhhhhhhhhj7rrj7777777777rr7777728226827rrr7rrr7j777gaaa7jjj78777778777j777r877j2heh8r8r7rhhhhhhhhhhhhhhhhhhhhhhhhh
hiiiiiiiiiiiiiiiiieiiiirrrrrr77777777rrrr777r2222272rjjjrrrj777r79h7ha77777j7jjrj77rr7rrj78rj28888riiirriiiiiii8iiiiiiiiiiiiiiii
hhhhhhhhhhhhhhhhhhhhhhhhrrrr777r77j7rrrrr777rrrh2682jjjjr7grj7rrr9aaaagj7777jjrrr7j8r88rrjrrr22882hhjhrr7hhhhhhhhhhhhhhhhhhhhhhh
hihhhihhhihhhihhhihhhihhrr7777rrrjr7err7777777rr2272jjrj777rrrrrr99aa9j77hhhrr8rr7rhjhhrrr7rr7222hhjrrr777rihhhihhhihhhihhhihhhi
hhihihihihihihihehihihrrrjj7rrrjjj777eje77777rri2682jr77r777rrrrrr999j7rhijihrrr87788rr7j777777777jj87777777ihihihihihihihihihih
hhhihhhihhhihhhihhhih22222j7rrrr7777jjjd77r777rh22e2rrr777777rggrr7jj777rjj8rr777jj777778777778887jj7877777hhihhhihhhihhhihhhihh
hhhhhhhhhhhhhhhhhhhh2287822rrrrrj7777jd667777hrr2682drr777777rgjr7j7777jjjrr7777777777777778777787j77j7hhj7hhhhhhhhhhhhhhhhhhhhh
hiiiiiiiiiiiiiiiiii726722e2r7r777r77rr888rre7jj7227d66rirjjj7j7777j77777jr77j787jr77jj78777ijj7887777r77i88iiiiiiiiiiiiiiiiiiiii
hhhhhhhhhhhhhhhhhh772822682777r7rrrr72heh8hhjhjr222888rrrr7jj777j7777777rrrjjj7jjj7r8jjj777jj77787r7rrrhhhhhhhhh8hhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhh7777222227e777r7rrre728888hjjjjj772heh8rr777j77j7jj77drrrjjjjjjjjjjrrr777jjj878887rrrrrr8h7hhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhj777rrr268277ee77777j22882jjjj7777288887777jjjj777jjd66rrrjjjjjjjrrrrj8777jjr77777rrr7rrj777hhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhh7rjjrr2272r77777j777j2227jjr7777722882r7jjr377777jr888rj7j7j3j77hrrrrr7rrrr77777jja7777777777hhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhehhhrj2682h7777777jjj7hhjj7777777j222hh7hjjrr77jrr2heh87777777777rhh7rrrrr7777777787jjj77777hhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhjhhjjj2272hh7ehh7jhhjjhhrrr777rjjjjjerhhj7gr7jgjjr28888777777777777778777777777hrj877aj7jah7hhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhehjjjhhr72682hhhhhhhhhj7jh7hrr7rrhjjjjjrrrj777777j7jr22882rhh77777777h77787h77877hrrr7a7a7777777hhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhjjjjejerr2272rhhhhhhjj777777rhhhrjjjjr7rj777777jj777jj222rr7777777787h7hh7j7rhrhrrrr77777788877777hhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhjjrr777r22227jjh7hj7777777777jjjjj77777re777777777777rrrrrr7jj7777777hh7j777rrrharrr7777a7787777rrhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhrrrer77r777777r7j77r77777777j77j7777e77rr7rr7rr7777jjj7rrrr7hj777777h7j777ararrjrjj77j8r77887rr7rhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhrrer7jjr77777777j777rr7rrjjjr7j77777777rrrrrrg7grg7jjrrjjjrjrr7jjr7jjdj777rrrr7jj7jj8rj8a7878jjrhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhh77jj77jj7hrrr7drr7rrr7hrrrr7r7j77r7rdr7rhhgrgggggggjgggjrj7jhrr7rrjrda68a7rj87777a7rr7j788878jjjhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhdhh7j77jjjhhhrrd66rrjrrhhrhh777j777rrd66jrhhrg7ggrgggj7ggrr777rr777jrraaahjhh7a777788a888777778j8hhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhd66h73jjj7jjjhrhaaarjjjrhhj777j777777raaarrrrr777rrrgj77r7777rr777jrrr9h7hahha77jhar82a262626288jrhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhh8887777j777jh7r9h7haj7rjjrj7777j77err9h7hajr777rerrj7d777j7777rr777jrr9aaaaaa77jjrra87878787aa88rrrhhhhhhhhhhhhhhhh
hhhhhhhhhhh72eeh8777e777r7779aaaa777jrj7r7rjj7hhrr9aaaajrr77jrrr7d66e7jj7rjr77jrjrh99aa9r7jjj77ra88888888888rrrrr7hhhhhhhhhhhhhh
hhhhhhhhhhrr288887rr7777777799aa977rr7jrrrrrrjhr7799aa93rjjjjr77raaa773jrrrjjjjjjjrra997j7ajjaarj77rrrrrr77jrrrr777hhhhhhhhhhhhh
hhhhhhhhhh7r22882rrr7rrj777j79997777rr3rrrrrjrrrr7r99977jjjjr7r79h7hajrrrrr7rjjjjj7rr7a77r7jarjjah7arra7jj7jr77r77777hhhhhhhhhhh
hhhhhhhhh777h222hrrrr7jjjhjjj7rrrrh7rjjjrrrrjhrrrrrrj777eh7r77779aaaajjrrr777jhhhjhr77777aj3jjajh77a7a777j7jjjrrr777hhhhhhhhhhhh
hhhhhhh7777777jjrrrrjjjjjjj7rrrrrr7jjjrrrrrrrhrrrrrr777j7r77777e99aa9rjr7777777rh7ha8777jjjjjjj777777aa7a7jjrrrr7rr7hh7hhhhhhhhh
hhhhhhhh7777jjjrrr777jjrrjjj7rrr7777jjjrrrrr7rr7rr77777777r7j7777999rjjjr77777rr77rhhr7a7jjajjjj777aj777jjjjrar7778hh777hhhhhhhh
hhhhhhhh7hhr7rr7rrr77rrrrjrr7rjjj777j7rr7rr77777r7j777jr77r777rrrrrjjjj7r7hhrr777rrrra7rajrraa7222aar7rrrjj7j77777j7777777hhhhhh
hhhhhhhhhhjrjj77rjj7rjrr777rrrjrj7jjj7h7777ejj777777hjrr22222jrrrrrgjr777rrjjrrrrrr7rrjrrrr77a228a822rrarr777j777jdr77777hhhhhhh
hhhhhhhrjjjjj7ej7j7hhj77777r7hh7jjjjje77jj777j7jjr7jrrr2287822rgggr7j77777jjj7jdrrra7j777rrr7a2672272jjj7raa7j7jjd667rrr7hhhhhhh
hhhhhhrrrjjjjjjjjrhjhhh777222e2h3jjjjj7jjj7jjj7hrr7hjer2672272gggg7jjj77777j77d66hj777a777hh7r2822682jjjr777rjrhraaarrrrhhhhhhhh
hhhhrrr7rjjdjjjjrrjjjhh772287822jjhhjjjjjjjjjjrrr77r7jj2822682gg7jjjjj77777777aaa77777a7777raa2222272hr377arrrjr9h7harrrrhhhhhhh
hhhhhr777jd66jrrjjejjjjr726722727jjjjrjjjjdjjjj777r777j22222727gr7j7jjr7777779h7ha77777777arrjrr72682rrrarrrrrrr9aaaarrrhhhhhhhh
hhhh777773aaaj777jjjj7jjj282268277jr7rjr7d6677jrr77777777j2682rrrj7777j7rrr7r9aaaa7hrh7rrrr77j77a22a27rr7arr7rrr99aa9jhrhhjhhhhh
hhhhh77779h7harr7j77jjjjr2222272777777rrraaar7j77r777777772272jr7j7777jrhhjrr99aa97rrjjrrrrr777772682jjajar7777779997jjhhhjhhhhh
hhhhh7hhh9aaaarr7h777jjjj7hh26827777jr779h7ha73ehj7hj7r7rr2682j7j37777rrhrrrrr999rrrrrrrj7jj7rj7722a27jaj7777jja7777j77jjh3hhhhh
hhhhhhhh799aa9hrhhr77j77777h2272777jrrrh9aaaa777jjjhhrrrrr2272777rrrr7rrrrrrrrj7harrrrrr777rjjaah26a2j77a7r777jaj7rjjjjjhhhhhhhh
hhhhhh7777999777hrrrhj77777726827jrrrrrr99aa97jjjjjrrrrrrr2682e7rrrgrrrrrrrr7rrrhjrrrr777777777772272777777rrh7hhjjjjrjjhhjrhhhh
hhhhhjr77777777rrr7rj7777777227277jrr7rrr999777j7jjjrrrrrr2272rrrr7jjr7jrrr777rhjjjhr7777777777r72222777777rr77rr7jjrrr7hjrr7hhh
hhhhrrr7jr7jjj7rr7j77777jjrr2682rjjr777rr7rr7rr777jjrjjrrr2222rrr777j777777777jj7rjjrj777rr7777j7rjrr7r77rr7777777rrrr7jrrr777rh
hhjjjrrjrrrhjjr7777j77jjjjjr2272rr777777777rre77777jjj7rj77jjrr777777777777777777jjjjjajjrjj7jjjrjjjrrr7rjrra77j777r7777j7777777
hhhjjjrrrrrrrrjj777j7rhrrrjr2222rrr77777777r7h77777j77j7777rrrrr77777777777jj77777jjajjhjjjjjrjjjjjjrhhjjjrj7jjj7jjr7777jr77777h
hhhjhhjrrrrrhrrj7jjj7hhjrrjrrhrrrrr7hhh77hhh7h7hhr7rr77j7777rrrr7ggg7g77777jhh7777jrhhjhjhhjjajjhhjhhhhhjjjjjjjjjjjhh7hhh77hhh7h
hhhhhhjrhhjrhrhjhrhehhhhrhhhrhrhhhrhhhhhhhhhhhehhrhhhehj77gjrgggrggggg7hhh7hhh7rhh7rhhhhhhhjhhhjhhhhhhhhjhhjjhajhhjhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhggggggggggggghhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh3bhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhggggggggggggghhhhhhhhhhhhhhhhhhhhahhhhhhhhhhahhahhhabbhhhhhhhhhhhhhhhb
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhggggggggggggghhhhhhhhhhhhhhhhhhahhhhhhhhhhhhhhhhhhhh3bbhhhhhhhhhhhhhbb
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhggggggggggggghhhhhhhhhhhahhhhhhhhhhhhhhhhhhhhhhhahh3bb3hhhhhhhhhhhhh3b
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhggggggggggggghhhhhhhhhhhhhhahhhhhhhhhhhhhhhhhhhhahh9h9h2222222222222h9
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhggggggggggggghhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh7777222222222222277
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhggggggggggggghhhhhhhhhhaahhhhhhhhhhhhhhhhhhhhhhhhahbb733hhhhhhhhhhh337
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhh2222hhhhhhhhhhhhhhhhhhhhhhhhhhhh2222hhhhhhhhhhhhhhhhhhhhhhhhhhhh2222hhhhhhhhhh3hhhhhhhhhhhhhhhhhhh

__map__
00000000000000000000b8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__sfx__
011f00001705017055150501505515050150551505015055000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
010c000013050130551805018055180501a05018050170501505015055150501505515050150551a0501a0551a0501c0501a05018050170501705013050130551305013055000000000000000000000000000000
010c0000130551305015050150501a0501a0501705017050180501805018050180500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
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
0006000021330173400c3400934005340033500035000320000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000200001433000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000200002f33005300153001030010300103000560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000300002305016050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000300001505035030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0001000008010090100a0200b0300b0300c0400c0400d0500e0500f060100601307016070170701a0601e060240502c0503304038030000000000000000000000000000000000000000000000000000000000000
000100000e0200c0300a03008040070400704007040070400804009040090400a0500a0500a0600a0600b0600c0600e0601005012050130501405015050190501a0501d0501f050210502305025050280502b050
00060000170501c05016050100500d0500f050160501e0501c0501805013050110500e0500d050170501e050210501e050180501405011050100500e0500c0500c0501105015050180501d0501c0501705012050
01020000101101612015120121200f1200d1201012013120171201a12018120121200c1200b1200e11013110191101a110141100e11012120151201a1301913014140111300e1300c12011120151201811018110
0002000020650236401f6401b6301f60022650256402663035630000001e650266302f6203a6203d6200000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000700000e050000000a0500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000b00003205038050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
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
010800001f050000002805000000260500000024050000001f0501f0501f0501f055000001f0501f0501f0521f055000002805000000260500000024050000002105021050210502105000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
010c000013050130551805018055180501a05018050170501505015055150501505515050150551a0501a0551a0501c0501a05018050170501705013050130551305013050130550000000000000000000000000
010a0000130551305015050150501a0501a0501705017050180501805018050180501804500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
010c000013050130501805518055180501805018035000000000000000000001a0501a0501c0551c0551c0501c0401c0350000000000000000000000000000000000000000000000000000000000000000000000
__music__
01 01424344
00 01424344
02 02424344

