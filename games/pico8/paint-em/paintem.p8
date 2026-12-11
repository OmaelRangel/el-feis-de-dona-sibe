pico-8 cartridge // http://www.pico-8.com
version 29
__lua__
--init
function _init()
cartdata("paintem")
poke(0x5f2d,1)
shake=0
score=0
deaths=0
--dset(1,0)dset(2,0)dset(3,0)dset(4,0)dset(5,0)dset(6,0)
best=dget(0) or 0
_medal1=dget(1) or 0--50
_medal2=dget(2) or 0--100
_medal3=dget(3) or 0--1000
_medal4=dget(4) or 0--lvl 10
_medal5=dget(5) or 0--lvl 20
_medal6=dget(6) or 0--lvl 30
_medaldelay,_medaltxt=0,""
--lvl=0
ticks=0
needs={1,0,0}
 for i=1,3 do
  m_person()
 end

-- m_enemy(110,38)
 _mapw,_maph=127,127
 _upd,_drw=upd_intro,drw_intro
 sfx(7)

 lvl=0
 printh(lvl)
 
 
 
end
function newneeds()
 needs={0,0,0}
 for i=1,(lvl+4)/3 do--cada 3 niveles excepto el primero
					  local r=rnd{1,2,3}
					--  printh()
					  needs[r]+=1
					--  printh("random:"..r.."?"..needs[r].."--")
					 end
end
function _restart()
 music(0)
 if lvl!=0 then
	 for i=1,3 do--#_barrels<3
	  local s=_barrels[i]
	 	s.c=i
	 	s.st="ent"
	 	s.y=128
	  if(i==1)s.c1,s.c2=14,8
	  if(i==2)s.c1,s.c2=11,3
	  if(i==3)s.c1,s.c2=10,9	 	
	 end 
	end
 lvl+=1
 if(_medal4==0 and lvl>=10)earnmedal(4)
 if(_medal5==0 and lvl>=20)earnmedal(5)
 if(_medal6==0 and lvl>=30)earnmedal(6)
 timer:newlvl()
 ticks=0
 
end

-->8
function _update60()
 ticks+=1
 _upd()

	_mx,_my,_mb,_mb1,_mb2,_mb3
	 =stat(32),stat(33),stat(34),
	  stat(34)==1,stat(34)==2,stat(34)==4
 _my=max(_my,9)	  
end
function upd_intro()
 if(_mb1 and _stkid!=nil)then
	 for i=1,3 do--#_barrels<3
	 	m_barrel(i*34-8,111,1)
	 end
	 _upd,_drw=upd_needs,drw_needs
	 hwin=0
	 _restart()
 end
 for s in all(_objs)do s:upd()end
end
function upd_play()
 timer:upd()
 if(ticks%300==0)m_person()
 for s in all(_objs)do s:upd()end

end
hwin=0
function upd_score()
 if(_mb>0 and ticks>60)then
  --buscamos a una persona caminando y del color
  for p in all(_persons) do
   if(p.st=="wlk" and needs[p.c]>0)then
    needs[p.c]-=1 
    p:destroy()
    m_points(p.x-7,p.y-5,"+20",20)
    timer:addt(20)
   end
  end--just count walking ppl
  shake+=2
  for i=1,2 do
   m_person()
  end
  _restart()
  newneeds()
  ticks=0
  _upd,_drw=upd_needs,drw_needs
  hwin=0
 end
 for s in all(_objs)do s:upd()end
end
function upd_needs()
 if ticks>200 then
  _upd,_drw=upd_play,drw_play
 end
 for s in all(_objs)do s:upd()end

end
function upd_gover()
 if(_mb>0 and ticks>120) then
  timer:reset()
  for s in all(_persons)do
  	s:destroy()
  end
  for i=1,3 do m_person()end
  
  _restart()
  _upd,_drw=upd_play,drw_play
 end
for s in all(_objs)do s:upd()end
 	
end
-->8
seed=0
function _draw()
	bg()
 _drw()

	--if(_mx>-10 )--mouse
	spr(32+_mb*2,_mx-5*_mb,-flr((t()*2)%2)+_my-_mb*8,2,2)

 if _medaldelay>0 then
  local ywin=140-_medaldelay
  draw_rwin2(16,ywin,96,20,10,1,2,9)
  printoc("medal earned!",ywin-2,t()*2%1>.5 and 8 or 9, 1)
  printoc(_medaltxt,ywin+9,t()*2%1>.5 and 7 or 10, 1)
  _medaldelay-=1
 end
 --screenshake
	if(shake>0)then
  camera(rnd(2)-1,rnd(4)-2)
  shake-=1
 elseif shake==0 then
  camera(0,0)
 else
  shake=0
 end
 pal(11,128+11,1)
 pal(10,128+7,1)
-- pal(3,128+3,1)
 --pal(9,128+9,1)
 pal(8,128+8,1)
 pal(0,128+16,1)
end
function drw_intro()
	sort(_persons,function(a,b)
  return a.y>b.y
 end)	
 for s in all(_persons)do s:drw()end
 for s in all(_fxs)do s:drw()end
 for s in all(_barrels)do s:drw()end
end
function drw_play()
 sort(_persons,function(a,b)
  return a.y>b.y
 end)	
 for s in all(_persons)do s:drw()end

 for s in all(_barrels)do s:drw()end  
 timer:drw()
 for s in all(_fxs)do s:drw()end
end

function drw_score()
 for s in all(_persons)do s:drw()end
 for s in all(_barrels)do s:drw()end  
-- timer:drw()
 for s in all(_fxs)do s:drw()end


 local wwin,ywin=64,34  --hwin en upd
 if(hwin<58)hwin+=2 
 draw_rwin2(32,ywin,wwin,hwin,10,1,2,9)
 local y=6
 printoc("level up!",ywin-1,7,1) 	
 if(hwin>ywin+12)printoc("level",ywin+12,6,1)
 if(hwin>ywin+20)then
	 printoc(lvl,ywin+20,7,1)
	 printoc(((score>best) and "best " or "").."score",ywin+32,6,1)
	 printoc(score,ywin+40,(score>best and t()*2%1>.5) and 10 or 7,1)
	 if(t()*2%1>.4 and ticks>60)printoc("ready?",ywin+54,10,1)
 end
end
function drw_needs()

 local wwin,ywin=64,34  --hwin en upd
 if(hwin<36)hwin+=2 
 draw_rwin2(32,ywin,wwin,hwin,10,1,2,9)
 local y=6
 printoc("paint'em",ywin-1,9,1) 
 if(hwin>20)then
  printoc(5-ticks\40,ywin+32,10,1)
	 printoc("and make'em run",ywin+20,6,1)
 
  local x=32
  for i=1,3 do
   spr(4+i,x+i*13,ywin+8)
   printo(needs[i],7+x+i*13,ywin+10,6,1)
  end
 end
 for s in all(_persons)do s:drw()end
 for s in all(_barrels)do s:drw()end  
 --timer:drw()
 for s in all(_fxs)do s:drw()end

end
function drw_gover()
 for s in all(_persons)do s:drw()end
 for s in all(_barrels)do s:drw()end  
-- timer:drw()
 for s in all(_fxs)do s:drw()end

 local wwin,ywin=64,34  --hwin en upd
 if(hwin<68)drw_play()hwin+=2 camera(rnd(2),rnd(2))
 draw_rwin2(32,ywin,wwin,hwin,10,1,2,9)
-- draw_rwin2(32,ywin,wwin,hwin,14,13,1,9)
 local y=6
 printoc("time's up!",ywin-1,9,1) 
 if(hwin>ywin+10)printoc("level",ywin+8,6,1)
 if(hwin>ywin+16)then
	 printoc(lvl,ywin+16,7,1)
	 printoc(((score>best) and "best " or "").."score",ywin+27,6,1)
	 printoc(score,ywin+35,(score>best and t()*2%1>.5) and 10 or 7,1)
	 if(t()*2%1>.4 and ticks>80)printoc("try again?",ywin+64,10,1)
 end
 if(hwin>ywin+30)then
  printoc("deaths",ywin+47,6,1)
  printoc(deaths,ywin+55,7,1)
	 
 end

end
function earnmedal(n)
 if(n==1)then
  dset(n,1)--guardar
  _medal1=1
  _medaltxt="50 deaths"
 elseif(n==2)then
  dset(n,2)--guardar
  _medal2=1
  _medaltxt="200 deaths"
 elseif(n==3)then
  dset(n,3)--guardar
  _medal3=1
  _medaltxt="500 deaths"
 elseif(n==4)then
  dset(n,4)--guardar
  _medal4=1
  _medaltxt="level 10"
 elseif(n==5)then
  dset(n,5)--guardar
  _medal5=1
  _medaltxt="level 20"
 elseif(n==6)then
  dset(n,6)--guardar
  _medal6=1
  _medaltxt="level 30"
 end
 sfx(8)
 _medaldelay=180
 shake+=15
end
function bg()
	cls(12)
 circfill(64,24-t()/8,16-t()/64,7)
	rectfill(-2,24,129,129,13)
 srand(10)
	for i=0,99 do
	 ?"ˇ",rnd(123),rnd(100)+24,2
	end
 srand(t())
  if(#_barrels<3)then--tutorial
  spro(8,30,48,8,4)
  spr(8,30,48,8,4)
  if(t()%1>.4)printoc("grab someone to start",90,7,1)
  printoc("a game by gnomael",120,13,2)
 else
 end	

end
-->8
--objs
_objs={}
function m_obj(x,y,w,h)
 s={x=x,y=y,w=w or 8,h=h or 8,x0=x,y0=y,
 dx=0,dy=0,ax=0,ay=0,flipx,flipy,
 t=0,tst=flr(rnd(16)),prevtst=-1,st="idl",
 hit=false,lives=1,
 oob=false,
 upd=u_obj,drw=d_obj,
 col=col,destroy=x_obj,
 chst=function(s,nst)--chst 2 nst
	 s.pst,s.st,s.tst=s.st,nst,0
	end,
 out_of_bounds=function(s)
  if(  s.y-s.h>_maph or s.y+s.h*5<0
    or s.x-s.w>_mapw or s.x+s.w<0)
     then
      s.oob=true--if oob no sfx
      s:destroy() return true
  end
  return false--inside screen
 end
 }
 
 add(_objs,s) return s
end
function x_obj(s)
 del(_objs,s)
 return
end
function u_obj(s)
 s.t+=1
 s.tst+=1
 local frames=14
 s.anim2f1=s.tst\frames%2
 s.anim2f2=s.tst\(frames/2)%2
 s.anim2f3=s.tst\(frames/3)%2
 s.anim3f1=s.tst\frames%3
 s.anim3f2=s.tst\(frames/2)%3
 s.anim3f3=s.tst\(frames/3)%3
 s.anim3f4=s.tst\(frames/4)%3
 s.anim4f1=s.tst\frames%4
 s.anim4f2=s.tst\(frames/2)%4
 s.anim4f3=s.tst\(frames/3)%4
 s.anim4f4=s.tst\(frames/4)%4
-- s.anim6f1=s.tst\frames%6
-- s.anim6f2=s.tst\(frames/2)%6
-- s.anim6f3=s.tst\(frames/3)%6
-- s.anim8f1=s.tst\frames%8
-- s.anim8f2=s.tst\(frames/2)%8
-- s.anim8f3=s.tst\(frames/3)%8
 s.anim12f1=s.tst\frames%10
 s:out_of_bounds()
end
--function d_obj(s)--hitbox
--d_hitbox(s)
--end
function d_hitbox(s)--hitbox
  rectfill(s.x-s.w/2,s.y-s.h/2,s.x+s.w/2-1,s.y+s.h/2-1,8)
-- rectfill(s.x,s.y,
--          s.x+s.w-1,s.y+s.h-1,10)
end
--function col(s,o)
--  return s.x < o.x+o.w and
--         o.x < s.x+s.w and
--         s.y < o.y+o.h and
--         o.y < s.y+s.h
--end

--point to box intersection.
function intersects_point_box(px,py,x,y,w,h)
	if flr(px)>=flr(x) and flr(px)<flr(x+w) and
				flr(py)>=flr(y) and flr(py)<flr(y+h) then
		return true
	else
		return false
	end
end
--box to box intersection
function intersects_box_box(
	x1,y1,
	w1,h1,
	x2,y2,
	w2,h2)
	local xd=x1-x2
	local xs=w1*0.5+w2*0.5
	if abs(xd)>=xs then return false end
	local yd=y1-y2
	local ys=h1*0.5+h2*0.5
	if abs(yd)>=ys then return false end
	return true
end
-->8
--person
_persons={}
_stkid=nil
function m_person()
 s=m_obj(0,17,16,16)
 s.x0=flr(rnd(20))*5+8--{12,24,36,48,64}
 s.msgs,s.msg={},""
 s.speed0=.75
	s.speed=0
 s.c=0--color
 s.c1=7 s.c2=12
 s.id=#_persons+1
 s.value=0
 
 s:chst("ent")
 s.upd,s.drw,s.destroy=function(s)
 	u_obj(s)
  if(s.c==1)s.c1,s.c2=14,8
  if(s.c==2)s.c1,s.c2=11,3
  if(s.c==3)s.c1,s.c2=10,9

  local st,x,y,w,h=s.st,s.x,s.y,s.w,s.h

  if st=="idl" then
   if _mb>0 and not _stkid and intersects_box_box(_mx,_my,4,4,x,y,w,h) then
    s:chst"hld"
    sfx(2)
    _stkid=s.id
   end
  elseif st=="ent" then
   if (x<s.x0)then
    s.x+=1
   else
    s:chst"idl"
    s.flipx=s.x>64
    m_points(s.x-8,s.y-8,rnd{"grab me","hello","i♥u"},45)
   end
  elseif st=="hld"then
    if(s.tst%60==0)m_points(_mx-16,_my-8,rnd{"let me go!","release me"},45)
    if _my>y-12 then
   --  _my=s.shadowy-12
    else
     s.y=_my+12
    end
    s.x=_mx
   
   if(_mb==0) then--release
    s.y=_my+12
    if(s.c!=0)then
     s:chst"wlk"
     s.value=0
     s.speed=s.speed0
     sfx(0)
    else
     s:chst"fal"
     sfx(1)
    end
    
    _stkid=nil

   end
  elseif st=="fal" then
			s.y+=2.5
			if(s.tst==10)m_points(s.x-8,s.y-8,rnd{"weEEE!","geronimo!","yay!"},25) 
			if(y>128)sfx(6)timer:addt(-20)s:destroy()
	  if(y<111) then
	      
	  else
	   for b in all(_barrels)do
	   
	   	if(intersects_box_box(b.x+4,b.y,b.w-6,b.h,
	   	                      x,y,w/2+2,h))
	   	then
      s.c=b.c	   
	     sfx(0)
	     for i=0,min(512,s.tst*20) do
	      m_dust(x,
	             b.y-b.h/2,
	             rnd(8)-4,-rnd(2.5),rnd(25)+10,
	             {b.c1,b.c2})
	     end
	     s:chst"pnt"
	     b:chst"pnt"
	     timer:addt(1)
	     m_points(x-4,y-16,"+1",20)
      shake+=2
	    end--if
	   end--for
	  end--else y<110
	 elseif st=="pnt" then
	 	if(s.tst%150==0)m_points(s.x-10,s.y-8,rnd{"out! now!","i'm wet","get me out!"},35) 

	  if(y>100)then
	   s.y-=.5 
	  end
   if _mb>0 and not _stkid and intersects_box_box(_mx,_my,4,4,x,y,w,h) then
    s:chst"hld"
    sfx(2)
    _stkid=s.id

    for i=0,128 do
     m_dust(x,
            y-h/2,
            rnd(8)-4,-rnd(2.5),rnd(25)+10,
            {s.c1,s.c2})
    end    
   end

  elseif st=="wlk" then
   s.x=(x+(s.flipx and -s.speed or s.speed))
   
   if(s.x>_mapw)then
    s.flipx=true  
    if(_upd==upd_play)then
     s.speed*=1.25 
	    if(s.speed>=2.5)then
		    s.value+=1
		    timer:addt(s.value) 
		    m_points(s.x-12,s.y-13,"+"..s.value,20)
		   end
		  end
   elseif(s.x<0)then
    s.flipx=false 
    if(_upd==upd_play)then
	    s.speed*=1.25
	    if(s.speed>=2.5)then
	     s.value+=1 
		    timer:addt(s.value) 
	     m_points(s.x+6,s.y-13,"+"..s.value,20)
	    end
	   end
   end
   s.speed=min(s.speed,3)
   if(s.speed>=3)then
 	 	if(s.tst%60==0)then
 	 	 m_points(s.x-16,s.y-4,rnd{"sonic fast","i'm fast","weEEEE","stop me!","grab me!","boom","tick tock","out of control"},25) 
 	 	end
    if(rnd()>.99)then
     shake+=15
	    timer:addt(-2)
    	s:destroy()
    	sfx(3)
    end
   end
   
   if _mb>0 and not _stkid and intersects_box_box(_mx,_my,4,4,x,y,w,h) then
    s:chst"hld"
    _stkid=s.id
    if s.speed>=2 then
	     timer:addt(5)
	     m_points(x-4,y-13,"+5",20)    
	     m_points(x-16,y-20,rnd{"thank you","you saved me"},30)    
    end
   end   
  end

 end,function(s)--drw
-- 	d_hitbox(s)
  local st,x,y,w,h,flipx
   =s.st,s.x,s.y,s.w,s.h,s.flipx
  --ovalfill(x-w/(3-(s.y0-y)/50),s.y0-2+8,
  --         x+w/(3-(s.y0-y)/50)-1,s.y0+8,2)
  --blink
  

  
--  if(s.c==0)pal()
  local c1,c2=7,12
  if(s.c==1)c1=14 c2=8
  if(s.c==2)c1=11 c2=3
  if(s.c==3)c1=10 c2=9
  if(s.anim12f1==1)then pal(13,c1)
  else pal(13,1) end  
  pal(7,c1)pal(12,c2)
  
  --pal()
  if(st=="wlk" and s.speed>=2 and s.tst/15%1>.5)pal(1,8)
		if(st=="ent")	spr(96+flr((t()*8)%6)*2,x-w/2,y-h/2,2,2,flipx)  
  if(st=="idl")	spr(64+s.anim3f2*2,x-w/2,y-h/2,2,2,flipx)
		if(st=="wlk")	spr(96+flr((t()*8)%6)*2,x-w/2,y-h/2,2,2,flipx)
		if(st=="fal")	spr(78,x-w/2,y-h/2,2,2,flipx)
		if(st=="pnt")	spr(108,x-w/2,y-h/2,2,2,flipx)
		if(st=="hld")	spr(70+flr((t()*2)%2)*4,_mx-8,_my+9-8,2,2,flipx)
--  pset(x,y,10)
--?s.y,x,y-26,7
 -- ?s.tst,x,y-21,5
	 pal()
	 
 end,function(s)--destroy
   deaths+=1
   if(_medal1==0 and deaths>=50)earnmedal(1)
   if(_medal2==0 and deaths>=200)earnmedal(2)
   if(_medal3==0 and deaths>=500)earnmedal(3)
   
 	 m_points(s.x-4,s.y-13,rnd{"oops","oopsie","uh-oh","bye bye","bye"},20)
 
     sfx(3)
	    for i=0,128 do
	     m_dust(s.x+rnd(8)-4,
	            s.y-s.h/2,
	            rnd(8)-4,-rnd(2.5),rnd(25)+10,
	            {s.c1,s.c2})
	    end
 
  del(_persons,s)del(_objs,s)
 end
	add(_persons,s) return s
end
-->8
--barrels
_barrels={}
function m_barrel(x,y,c)
	s=m_obj(x,127,16,16)
 s.st="ent"
 s.y0=y
 s.c=c or rnd{1,2,3,4}
  if(c==1)s.c1,s.c2=14,8
  if(c==2)s.c1,s.c2=11,3
  if(c==3)s.c1,s.c2=10,9
 
 s.upd=function(s)
  u_obj(s)
  if(s.st=="ent")then
   if(s.y>s.y0)s.y-=1
  end
 end
	s.drw=function(s)
  local st,x,y,w,h,c
      =s.st,s.x,s.y,s.w,s.h,s.c
  
  --if(st=="idl")	
  if st=="pnt" and s.tst<15 then
   spro(199,x-w/2,y-h/2,3,3)
  else
   spro(205,x-w/2,y-h/2,3,3)

  end
  if(c==1)pal(8,8)pal(14,14)
  if(c==2)pal(8,3)pal(14,11)
  if(c==3)pal(8,9)pal(14,10)
  --if(c==4)pal(8,15)pal(14,7)
  if st=="pnt" and s.tst<15 then

  	spr(199,x-w/2,y-h/2,3,3)
  else
	  spr(st=="idl" and 202 or 205,x-w/2,y-h/2,3,3)
	 end
		pal()
	end
	
	add(_barrels,s)return s
end
-->8
--fxs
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
 s.cnow,s.cnow2=s.c[ceil(s.ci)%#s.c+1],
                s.c[ceil(s.ci+2)%#s.c+1]
 s.ci+=.25
 if(s.life<0 or s.y>128)s:destroy()return
 s.x+=s.dx
 s.y+=s.dy
 s.life-=1
end
dusts={}
function m_dust(x,y,dx,dy,life,c)
	local s=m_fx(x,y,dx,dy,life,c)
	s.upd=function(s)
  u_fx(s)
  s.y+=(30-s.life)--grav
 end
	s.drw,s.destroy=function(s)
		s:upd() pset(s.x,s.y,s.cnow)
	end,function(s)--destroy
		del(dusts,s) x_fx(s)
	end
	add(dusts,s) return s
end
points={}
function m_points(x,y,txt,life)
 
 local s=m_fx(x,y,0,-.3,
         life or 45,
         (#txt>3)and {14} or {11})
s.txt=txt..""
 s.drw,s.destroy=function(s)
 	u_fx(s) 
 	printo(s.txt,s.x,s.y,
 	 (ticks%15>7) and s.cnow or 6,1)
 end,function(s)--destroy
 	del(points,s) x_fx(s)
 end
 add(points,s)return s
end
hearts={}
function m_heart(x,y,dx,dy,life)
	local s=m_fx(x,y,dx,dy,life,{8,12,8,7,8,7})
	s.drw,s.destroy=function(s)
		u_fx(s) printo("♥",s.x,s.y,s.cnow,cnoww)
	end,function(s)--destroy
		del(hearts,s) x_fx(s)
	end
	add(hearts,s) return s
end
-->8
--------------------------------
--            mine            --
--------------------------------
function spro(sp,x,y,a,b,h,v,transparent)
 local a=a or 1
 local b=b or 1
 local h=h or false
 local v=v or false
 local transp=transparent or 0
 outline=1
 --palr(transp)
 pal()
 for i=0,15 do pal(i,outline) end
 for i=-1,1 do for j=-1,1 do
  spr(sp,x+i,y+j,a,b,h,v)
 end end
 pal()
 --palr(transp)
 --spr(sp,x,y,a,b,h,v)
end
function sspro(outline,sx,sy,sw,sh,dx,dy,dw,dh)
 local i,j
 for i=0,15 do if(i!=outline)pal(i,outline) end
 for i=-1,1 do for j=-1,1 do
  sspr(sx,sy,sw,sh,dx+i,dy+j,dw,dh)
 end end
 palr()
 sspr(sx,sy,sw,sh,dx,dy,dw,dh)
end

function printo(str, x, y, c0, c1)
for xx = -1, 1 do
 for yy = -1, 1 do
  print(str, x+xx, y+yy, c1)
 end
end
print(str,x,y,c0)
end
function printoc(str,y,c0,c1)
 local xs=0
 local str=tostr(str)
 for i=0,#str do
  if(sub(str,i,i)=="❎")xs+=1
 end
 local x=(128-(#str*4+xs*4)+2)/2
 printo(str,x,y,c0,c1)
end

function printc(str,y,c0)
-- local xs=0
-- for i=0,#str do
--  if(sub(str,i,i)=="❎")xs+=1
-- end
 local x=(128-(#str*4)+2)/2

 print(str,x,y,c0)
end


-------------------------------
function draw_rwin2(_x,_y,_w,_h,_c1,_c2,_c3,_c4)
 draw_rwin(_x,_y,_w,_h,_c1,_c2)
 draw_rwin(_x+2,_y+2,_w-4,_h-4,_c3,_c4)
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
function sort(a,cmp)
   for i=1,#a do
       local j = i
       while j > 1 and cmp(a[j-1],a[j]) do
           a[j],a[j-1] = a[j-1],a[j]
     j = j - 1
       end
   end
end
-->8
timer={
   lvl=1,t=100,delta=.05,
   barcols={8,9,10,11},
   upd=function(s)
   	if s.t<1 then
   	 if s.lvl>1 then-- lvl>red
   	  s.lvl-=1 s.t=100
   	 else--time s up
			   _upd,_drw=upd_gover,drw_gover
			   if(score>best)best=score dset(0,score)
			   ticks=0
			   sfx(6)
			   hwin=0--min height
  	   --cam:shake(15,8)sfx(snd.gover)   	  
   	 end
   	end
   	s.t-=s.delta
   end,drw=function(s)  --drw
    pal(15,1)
    local x,y,w,h,i=18,123,84,2,0
    w=78
    x=6
    printo("⧗",1,y-2,6,15)
    local pw=s.t/100*w--perc
 			rectfill(x-1,y-1,x+w+1,y+h+1,15)--border
 			if(s.lvl>1)then
 			 rectfill(x,y,x+w,y+h,
 			     s.barcols[s.lvl-1])--back bar
 			end
 			local blink=nil
 			if(s.lvl<2 and s.t<50)blink=0
 			if(s.lvl>4)blink=7
 			
 		 rectfill(x,y,x+pw,y+h,--per%
         (blink and t()*2%1>.5) or s.barcols[s.lvl])
    printoc(flr(s.t),y-2,6,15)
    printo("⧗",1,y-2,6,15)
    --bars done
    x=74 --brackets[●]
    rectfill(x+18,122,126,126,1)
--    local counts={[0]=0,0,0,0}
    local counts={needs[1],needs[2],needs[3]}
    for p in all(_persons) do
     if(p.st=="wlk" and counts[p.c]>0)then
      counts[p.c]=counts[p.c]-1
     end
    end--just count walking ppl
    for i=1,3 do
     spr(4+i,x+i*13,119)
     printo(counts[i],7+x+i*13,121,6,1)
    end
    if counts[1]==0 and counts[2]==0 and counts[3]==0 
    then--nothing left to do
     if _upd!=upd_score then
      shake+=2
      hwin=0
      ticks=0
      sfx(4)      
      _upd,_drw=upd_score,drw_score
     end
    end
 			printoc("score: "..score,1,6,1)
 			printo("level: "..lvl,92,1,6,1)
 			printo("best: "..best,1,1,6,1)
   end,newlvl=function(s)
    s.delta=.05+s.lvl*0.01
   
   end,reset=function(s,_lvl)--reset
    --lvl=_lvl or 0--(bestlvl\5)*5-1
    lvl=0
    score=0
    deaths=0
    s.lvl,s.delta,s.t=2,.05+s.lvl*0.01,100
   end,addt=function(s,n)
			 score+=n
			 s.t+=n
			 if(s.t>100)then 
			  if(s.lvl<#s.barcols)then
				  s.t=s.t%100 
				  s.lvl+=1
			  else
			   s.t=100 s.lvl=#s.barcols
			  end
			 end
   end--addtime
 }--timer
__gfx__
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa11111110111111101111111011111110000000000000000000000000000000000000000000000000000000cccccc0000
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa1cc77710188eee10133bbb10199aaa10000000000000000000000000000000000000000000000000000000cd777c0000
aa7aa7aaaaaaaaaaaaaaaaaaaaaaaaaa1cc77710188eee10133bbb10199aaa10000000000000000000000000000000000000000000000000000000cd777c0000
aaa77aaaaaaaaaaaaaaaaaaaaaaaaaaa1cc77710188eee10133bbb10199aaa10000000000000000cccc0000000000000000ccccc00000000000000cd777c0000
aaa77aaaaaaaaaaaaaaaaaaaaaaaaaaa01171110011e1110011b1110011a11100000000000000ccc77ccc0000000000000ccd77cc0000000000000cd777c0000
aa7aa7aaaaaaaaaaaaaaaaaaaaaaaaaa01c77100018ee100013bb100019aa100000000000000cc777777cc000cccc00000ccd777c0000000000000cd777c0000
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa01c171000181e1000131b1000191a10000000ccc000cc77777777cc0cd77ccccccccccc7c00000000000cccd777ccccc
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa0111110001111100011111000111110000000c7ccccc7777777777c0c77777ccdcccd7cccccc0ccccc00cd777777777c
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa0000000000000000000011177111000000000cd77cd77777777777ccd777777cd77cd777cd77cd7777cccd777777777c
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000001c777771000000000cd777d77777777777cd7777777cd77cd777cd7777777777cd777777777c
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000001c777771000000000ccd7777777cccc777cd77777777777cd777cd77777777777c777777777c
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000001c7777710000000000cd777777c000c777cd77ccc777777cd777cd77777777777ccd777ccccc
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000001c7777710000000000cd77777c0000c777cd7c000c77777cd777cd777777777777cd777cc000
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000001c771c710000000000cd77777c0000c777cd7c000c77777cd777cd7777ccd77777cd777cc000
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000001c7101c10000000000cd77777c000c7777cd7c000c77777cdd77cd777ccccd7777cd777cc00c
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa00000000000000000000111101110000000000cc777777ccc77777cd77ccc777777ccd77cd777c000cd777cd777cc0cc
0111000000000000000000000000000000000000000000000000000000000000000000cd77777777777777cd77777777777ccd77cd777c000cd777cd777ccc7c
1c77100000000000000000000000000000000000000000000000000000000000000000cd7777777777777ccd77777777d77ccd77cd777c000cd777cd777cc7cc
1c7710000000000000000000000000000000000000000000000000000000000000000cd7777777777cccc00cd777777cd77ccd77cd777c000cd777cd777cd7c0
1c7771000000000000111110000000000066666000000000006666600000000000000cd777777cccc000000cd77777ccd77cccd7cd777c000cd777ccd77777c0
1cc777111111100001177771111000000667777666600000066777766660000000000cd7777ccc0000000000ccccccc0cccc00cccd7cc00000cccc0cd7777c00
01c7771c71c7110011c77771c7111000667777767766600066777776776660000000cdd777cc000000000222000002222000000cccc0000000000000cd77c000
01cc7777777771001ccc7777771c7100677777777767760067777777776776000000cd777cc0000000000282200022888222000000022222000022000ccc0000
001cc777777771001cc1c77777777100677677777777760067767777777776000000cd777c000000000028ee200028eeeee822000228ee822222882200000000
0111cc77777771001cc11c7777777100676667777777760067666777777776000000cd77cc00000000028eee20028eee228ee200028eeeee28eeee8220000000
1cc1cc777777710011111cc77777710066666777777776006666677777777600000cd777c000000000022e222002eee228eee820228eeeeee28eeee822000000
1ccccc77777771001cccccc77777710067777777777776006777777777777600000cd77cc0000000000022200002eeeeeeee822028eeeeeeeeeeeeee82000000
1cccccc7777711001cccccccc77cc10067777777777766006777777777776600000cd77c00000000000000000028e2222222200028eeeeeeeeeeeeee82000000
01cccccccc11100001cccccccccc10000677777777766000067777777776600000cdd7cc00000000000000000028ee8220000000228eeeeeeeee8eeee8200000
00111ccc11100000001111cccc1100000066666666660000006666666666000000cd7cc000000000000000000022eeee82222220028eee28eee828eee8200000
0000011110000000000000111100000000000066660000000000006666000000000ccc000000000000000000000228eeeeeee820028eee828ee8222ee8200000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022222222200022222222222200222000000
00111111111110000000000000000000000000000000000000100011111110000010001111111100001000011111110000000000000000000000000000000000
001ccc7777771000001111111111100000000000000000000011011ccccc11000011011ccccc111000110011ccccc11000000000000000000000011111111000
001ccc7777771000001ccc77777710000001111111111100001111ccccccc100001101ccccccc1100011011ccccccc100000000000000000000001ccc7771111
001ccc7777771000001ccc77777710000001ccc77777710000111cccccccc100001111cccccccc10001111cccccccc100000000000000000000001ccc7777771
001ccc7d777d1000001ccc77777710000001ccc777777100001c1cccccccc100001c11cccccccc10001c1ccccccccc100001111111111100000001ccc7777771
001ccc7777771000001ccc7d777d10000001ccc777777100001c1cccccccc100001cc1c7cccccc10001c1cc7cccccc100001ccc777777100000001ccc7777771
001ccc7777771000001ccc77777710000001ccc7d777d100001c1c77cccc7100001cc1c777777710001cc1c7777777100001ccc777777100011111ccc7d77771
00011c7777771000001ccc77777710000001ccc777777100001cc77777777100001cccc777777710001cccc7777777100001ccc77777710001c711ccc77777d1
000011177111000000011c77777710000001ccc777777100001cc77777777100011ccccc77777710001cccc7777771000001ccc71777110011c711ccc7777771
00001c77777100000000111771110000000011c777777100001c1cc77777710001ccc1ccc7777100001cc1cc777771000001ccc7777771001c1c711cc7777710
00001c777771000000011777777110000000111771111000001c71cccccc100001ccc711cccc1000001cc711cccc10000001ccc7777771001c71771777771100
00001c77777100000001c7777777100000001c7777710000001c77111111000001cc777111110000001c777111110000000011c77777710001cc777711111000
00001c77777100000001cc777777100000011c7777711000001c77771000000001c7777710000000001c7777100000000001cc1177111000011cc77111000000
00001c771c71000000001c771c7100000001cc777777100001cc71c71000000001c771c710000000001c71c710000000001ccccc11cc10000011111100000000
00001c7101c1000000001c7101c100000001cc7111c7100001c71c710000000001c7101c100000000001c71c71000000001cc77101cc71000000000000000000
00001111011100000000111101110000000011100011000001111111000000000111101110000000000011111100000000011111011111000000000000000000
0011111111111000000000000000000000011111111111000000111111111110000000000000000000000000000000000001111111111100aaaaaaaaaaaaaaaa
001ccc777777100000111111111110000001ccc77777710000001ccc77777710000011111111111000011111111111000001c77777777100aaaaaaaaaaaaaaaa
001ccc7777771000001ccc77777710000001ccc77777710000001ccc7777771000001ccc777777100001ccc7777771000001c777777771007aaaaaaaaaaaaaaa
001ccc7777771000001ccc77777710000001ccc77777710000001ccc7777771000001ccc777777100001ccc7777771000001c777777771007aaaaaaaaaaaaaaa
001ccc7d777d1000001ccc77777710000001ccc7d777d10000001ccc7d777d1000001ccc777777100001ccc7777771000001c7d777d771007aaaaaaaaaaaaaaa
001ccc7777771000001ccc7d777d10000001ccc77777710000001ccc7777771000001ccc7d777d100001ccc7d777d1000001c777777771007aaaaaaaaaaaaaaa
001ccc7777771000001ccc77777710000001ccc77777710000001ccc7777771000001ccc777777100001ccc7777771000001c777777771007aaaaaaaaaaaaaaa
00011c7777771000001ccc7777771000000011c7777771000000011c7777771000001ccc777777100001ccc7777771000001cc7777777100aaaaaaaaaaaaaaaa
000011177111000000011c7777771000000001117711100000000001177111000000011c77777710000011c7777771000000111771111000eeeeeeeedddddddd
00001c77777100000000111771110000000001c7777710000000001c7771000000000011177111000000011177111000000001c777710000eeeeeeeedddddddd
00001c777771000000001c777771000000001c7777777100000111c777771000000001c77771000000001c7777710000000001c777710000eeeeeeeedddddddd
00001c777771000000001c77777710000001cc7777777100001ccc777777100000001c77777710000000177777710000000001c777710000eeeeeeeedddddddd
000001c771c1000000001c771c7710000001cc7711c71000001cc7771177710000001c777777100000001cc7777100000000001c77100000eeeeeeeedddddddd
000001177711000000001c7771c100000001c7711cc100000017771101cc77100001cc77717710000000011c777100000000001c17100000eeeeeeeedddddddd
000001117710000000000117711000000001c7101110000000011100001cc7100001cc711c71100000000001771000000000001c17100000eeeeeeeedddddddd
0000000011100000000000111100000000001100000000000000000000011110000011101111000000000001110000000000000101000000eeeeeeeedddddddd
00111111111110000000000000000000000000000000000000100011111110000010001111111100001000011111110000000000000000000000000000000000
001cccc777771000001111111111100000000000000000000011011ccccc11000011011ccccc111000110011ccccc11000000000000000000000011111111000
001cccc777771100001ccc77777710000001111111111100001111ccccccc100001101ccccccc1100011011ccccccc100000000000000000000001ccc7771111
00144c7777772410001ccc77777711000001ccc77777710000111cccccccc100001111cccccccc10001111cccccccc100000000000000000000001ccc7777771
01244c717771241000144c77777724100001ccc777777110001c1cccccccc100001c11cccccccc10001c1ccccccccc100001111111111100000001ccc7777771
01224c777777241001244c7177712410000144c777777241001c1cccccccc100001cc1c7cccccc10001c1cc7cccccc100001ccc777777100000001ccc7777771
001224777774210001224c7777772410001244c717771241001c1c77cccc7100001cc1c777777710001cc1c7777777100001ccc777777100011111ccc7177771
00011c77777710000012247777742100001224c777777241001cc77777777100001cccc777777710001cccc7777777100001ccc777777100017711ccc7777711
000011177111100000011c77777710000001224777774210001cc77777777100011ccccc77777710001cccc7777771000001ccc717771100177711ccc7777771
00001c77777100000000111771110000000011c777777100001c1cc77777710001ccc1ccc7777100001cc1cc777771000001ccc7777771001777711cc7777710
00001c777771000000011777777110000000111771110000001c71cccccc100001ccc711cccc1000001cc711cccc10000001ccc7777771001cc7771777771100
00001c77777100000001c7777777100000001c7777710000001c77111111000001cc777111110000001c777111110000000011c77777710001cc777711111000
00001c77777100000001cc777777100000011c7777711000001c77771000000001c7777710000000001c7777100000000001cc117711100001ccc77111000000
00001c771cc1000000001c771c7100000001cc777777100001cc71c71000000001c771c710000000001c71c710000000001ccccc11cc10000011111100000000
00001c7101c1000000001c7101c100000001cc7111c7100001c71c710000000001c7101c100000000001c71c71000000001cc77101cc71000000000000000000
00001111011100000000111101110000000011100011000001111111000000000111101110000000000011111100000000011111011111000000000000000000
001111111111100000000000000000000001111111111100000011111111111000000000000000000000000000000000aaaaaa7aaaaaa777aaaaaaaaaaaaaaaa
001ccc777777100000111111111110000001ccc77777710000001ccc7777771000001111111111100001111111111100aaaaa777aaaaaaa7aaaaaaaaaaaaaaaa
001ccc7777771000001ccc77777710000001ccc77777710000001ccc7777771000001ccc777777100001ccc777777100aaaaa777aa7aaaa77aaaaaaaaaaaaaaa
001ccc7777771000001ccc77777710000001ccc77777710000001ccc7777771000001ccc777777100001ccc777777100aaaa77aaa777aaaa7aaaaaaaaaaaaaaa
001ccc7177711000001ccc77777710000001ccc71777110000001ccc7177711000001ccc777777100001ccc777777100aaaa77aaa7a77aaa7aaaaaaaaaaaaaaa
001ccc7777771000001ccc71777110000001ccc77777710000001ccc7777771000001ccc717771100001ccc717771100aaaaa77777aa77aa7aaaaaaaaaaaaaaa
001ccc7777771000001ccc77777710000001ccc77777710000001ccc7777771000001ccc777777100001ccc777777100aaaaaaaaaaaaa7777aaaaaaaaaaaaaaa
00011c7777771000001ccc7777771000000011c7777771000000011c7777771000001ccc777777100001ccc777777100aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
000011177111000000011c7777771000000001117711100000000001177111000000011c77777710000011c777777100eeeeeeeeeeeeeeeeeeeeeeeedddddddd
00001c77777100000000111771110000000001c7777710000000001c7771000000000011177111000000011177111000eeeeeeeeeeeeeeeeeeeeeeeedddddddd
00001c777771000000001c777771000000001c7777777100000111c777771000000001c77771000000001c7777710000eeeeeeeeeeeeeeeeeeeeeeeedddddddd
00001c777771000000001c77777710000001cc7777777100001ccc777777100000001c77777710000000177777710000eeeeeeeeeeeeeeeeeeeeeeeedddddddd
000001c771c1000000001c771c7710000001cc7711c71000001cc7771177710000001c777777100000001cc777710000eeeeeeeeeeeeeeeeeeeeeeeedddddddd
000001177711000000001c7771c100000001c7711cc100000017771101cc77100001cc77717710000000011c77710000eeeeeeeeeeeeeeeeeeeeeeeedddddddd
000001117710000000000117711000000001c71011100000000111000000000000000000000000000000000177100000eeeeeeeeeeeeeeeeeeeeeeeedddddddd
00000000111000000000001111000000000011000000000000000000001cc7100001cc711c7110000000000111000000eeeeeeeeeeeeeeeeeeeeeeeedddddddd
0000000000000000000000000000000000000000000000000011111100000000000000000000000004999999999aaaaaaaaaa99004898e8ee8988eea8eee8880
000000ccc0000000000000ccc000000000111111111111000113333b0001111000001110111100000444444499999999999999900444484889998e8998e89980
00000cccc000000000000cccc00000000113333bbbbbbb101813333304999999999aaaaaaaaaa990002222222222222222222200002222222222288222822200
00000cccc000000000000cccc000000018133333bb333b1018137173044444449999999999999990004222444999999999994400004222444999989999994400
00000cccc000000000000cccc000000018137173b1bbb11011137173002222222222222222222200004222444999999999994400004222444999999999994400
00000cccc000000000000cccc000000011137173bbbbbb1001817773004222444999999999994400004222444999999999994400004222444999999999994400
000000cc00000000000000cc0000000001817773bbbbbb100181333300422244499999999999440004999999999aaaaaaaaaa99004899898999aaaeaaaeaa990
0000ccccc00000000000ccccc000000001813333bbbbbb100111333304999999999aaaaaaaaaa990044444449999999999999990044444449999999999899980
0000ccccc00000000000ccccc0000000011133333b1111100000033b044444449999999999999990002222222222222222222200002222222222222222222200
0000ccccc00000000000ccccc00000000000033bbbb100000011139f022222222222222222222240009222444999919999994400009222444999919999994400
0000ccccc00000000000ccccc00000000011139ffff10000001bb39f099222444999919999994440009222444999181999994400009222444999181999994400
0000cccccc0000000000cccccc000000001bb39ffff10000001133919992224449991819999944440092224449918e81999944000092224449918e8199994400
000ccc0ccc000000000ccc0ccc0000000011339ffff100000001133b9922244499918e819999944400922244491888e81999440000922244491888e819994400
000ccc00cc0000000cccc000cc0000000001133b9bb10000000001bb99222444991888e819999444009222444918888819994400009222444918888819994400
000ccc00cccc00000ccc0000cccc00000000013b1b1000000000013b099222444918888819994440009222444991888199994400009222444991888199994400
000cccc0cccc000000ccc000cccc0000000000111100000000000011099222444991888199994400009222444999111999994400009222444999111999994400
0001111111111100000000000000000000000000000000000000000000922244499911199999440004999999999aaaaaaaaaa99004999e89999aeaaaaaeaa990
0019999fffffff10000111111111110000000000000000000000000004999999999aaaaaaaaaa990044444449999999999999990044444449999999999999980
00199999ffffff100019999fffffff10000000000000000000000000044444449999999999999990002222222222222222222200002222222222222222222200
0019ff99f1fef11000199999ffffff10000000000000000000000000002222222222222222222200009222444999999999994400009222444999999999994400
0019f999fffeff100019ff99f1fef110000000000000000000000000092224449999999999999440009222444999999999994400009222444999999999994400
0019ff99ffffff100019f999fffeff10000000000000000000000000099222444999999999994440009222444999999999994400009222444999999999994400
000199999fffff100019ff99ffffff1000000000000000000000000004999999999aaaaaaaaaa99004999999999aaaaaaaaaa99004899999999aaaaaaaeaa980
000119999911111000019999ffffff10000000000000000000000000044444449999999999999990044444449999999999999990044488849999899998889980
0000113bffb10000000119999f111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000133bbb100000000113bffb10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000133bbb1000000000133bbb10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000122ddd1000000000133bbb10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000012212d100000000012dddd10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000001221d1000000000012d15d10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000122111000000000012d11100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000011110000000000011110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__label__
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
ccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc7777777cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccc7777777777777ccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccccccccccccccccccccccccccccccc77777777777777777ccccccccccccccccccccccccccccccccccccccccccccccccccccccc
ccccccccccccccccccccccccccccccccccccccccccccccccccccccc77777777777777777711111111111cccccccccccccccccccccccccccccccccccccccccccc
ccccccccccccccccccccccccccc11111111111ccccccccc111111111117777777777777771777777ccc1cccccccccccccccccccccccccccccccccccccccccccc
ccccccccccccccccccccccccccc1ccc7777771ccccccccc1ccc77777717777777777777771777777ccc1cccccccccccccccccccccccccccccccccccccccccccc
ccccccccccccccccccccccccccc1ccc7777771ccccccccc1ccc77777717777777777777771777777ccc1cccccccccccccccccccccccccccccccccccccccccccc
ccccccccccccccccccccccccccc1ccc7777771ccccccccc1ccc77777717777777777777771177717ccc1cccccccccccccccccccccccccccccccccccccccccccc
ccccccccccccccccccccccccccc1ccc7177711ccccccccc1ccc71777117777777777777771777777ccc1cccccccccccccccccccccccccccccccccccccccccccc
ccccccccccccccccccccccccccc1ccc7777771ccccccccc1ccc77777717777777777777771777777ccc1cccccccccccccccccccccccccccccccccccccccccccc
ccccccccccccccccccccccccccc1ccc7777771ccccccccc1ccc77777717777777777777771777777c11ccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccc11c7777771cccccccccc11c7777771777777777777777711177111cccccccccccccccccccccccccccccccccccccccccccccc
ccccccccccccccccccccccccccccc11177111cccccccccccc1117711177777777777777777177777c1cccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccc1177777711cccccccccc11777777117777777777777777177777c1cccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccc1c77777771cccccccccc1c777777717777777777777777177777c1cccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccc1cc7777771cccccccccc1cc77777717777777777777777177777c1cccccccccccccccccccccccccccccccccccccccccccccc
ccccccccccccccccccccccccccccc1c771c71cccccccccccc1c771c717777777777777777717c177c1cccccccccccccccccccccccccccccccccccccccccccccc
ccccccccccccccccccccccccccccc1c71c1c1cccccccccccc1c7171c1777777777777777771c1717c1cccccccccccccccccccccccccccccccccccccccccccccc
ddddddddddddddddddddddddddddd1111d111dddddddddddd1111d111ddddddddddddddddd111d1111dddddddddddddddddddddddddddddddddddddddddddddd
ddddddddddd2d2dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
dddddddddddd2dd2d22d2ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
dddddddddddd2d2d2dd2dd2d2dddddddddddddddddddddddddddddddddddddd2d2d2d2dddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
ddddddddddddd2dd2d2dddd2dddddddddddddddddddddddddddddddddddddddd2dd222d2d2dddddddddddddddddddddddddddddddddddddddddddddddddddddd
ddddddddddddddddd2dddddddddddddddddddddddddddddddddddddddddddddddddd2ddd2ddddddddddddddddddddddddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddddddddddddddddddddd2d2dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddd2dd2d2dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddd2d2dddddddddddddddddddddd2d2ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddd2dd2d2ddddddddddddddddddd2dd2d2dddddddddddddddddddddddddd2d2dddddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddd2dddddddddddddddddddddddd2dddddddddddddddddddddddddddd2dd2d2dddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2ddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddd2d2ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2d2ddddddddddddd
ddddddddddddddddddddddddddddd2dd2d2ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd222d2d2ddddddddd
ddddddddddddddddddddddddddddddddd22d2dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2dd222dd2d2dddd
dddddddddddddddddddddddddddddddddd222d2d2dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2dddd2dd2d2
ddddddddddddddddddddddddddddddddddd2dd222ddddddd2d2dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2d2dddddd2d
ddddddddddddd2d2ddddddddddddddddddddddd2ddddddddd2dd2d2ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2dd2d2dddd
dddddddddddddd2dd2d2ddddddddddddddddddddddddddddddddd2dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2ddddd
2d2ddddddddddddddd2ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
d2dd2d2ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
ddddd2ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2d2dddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2dd2d2ddddddddd11111111ddddddddd2d2ddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2dddddddddd1cccccc1dddddddddd2dd2d2ddddddddddddddddddddd
ddddddddddddddddddddddddddddddddd2d2dddddddddddddddddddddddddddddd111dddddddddddddd1cd777c1dddddddddddddd2dddddddddddddddddddddd
dddddddddddddddddddddddddddddddddd2dd2d2dddd111111dddddddddddddd11c7711dddddd2d2ddd1cd777c1ddddddddddddddddddddd2d2ddddddddddddd
dddddddddddddddddddddddddddddddddddddd2ddd111cccc111ddddddddddd111c77111dddddd2dd2d1cd777c1dddddddddddddddddddddd2dd2d2ddddddddd
ddddddddddddddddddddddddddddddddddddddddd11ccc77ccc11d111111ddd1c1c77711dddddddddd21cd777c1dddddddddddddddddddddddddd2dddddddddd
ddddddddddddddddd2d2dddddddddddddd11111d11cc777777cc111cccc11111c1cc7771111111ddd111cd777c11111ddddddddddddddddddddddddddddddddd
dddddddddddddddddd2dd2d2dddddddddd1ccc111cc77777777cc1cd77cccccccc1c7771c71c711111cccd777ccccc1ddddddddddddddddddddddddddd2d2ddd
dddddddddddddddddddddd2ddddd2d2ddd1c7ccccc7777777777c1c77777ccdccc1cc7777777771c11cd777777777c1dddddddddddddddddddddddd2d2d2dd2d
ddddddddd2d2ddddddddddddddddd2dd2d1cd77cd77777777777ccd777777cd77cd1cc7777777717cccd777777777c1ddddddddddddddddddddddddd2dd2d2d2
dddddddddd2dd2d2ddddddddddddddddd21cd777d77777777777cd7777777cd77c111cc77777771777cd777777777c1ddddddddddddddddddddddddddddd2ddd
dddddddddddddd2ddddddddddddddddddd1ccd7777777cccc777cd777777777771cc1cc777777717777c777777777c1dddddddddddddddddddddddddd2d2dddd
dddddddddddddddddddddddddddddddddd11cd777777c111c777cd77ccc7777771ccccc777777717777ccd777ccccc1ddddddddddddddddddddddddddd2dd2d2
ddddddddddddddddddddddddddddddddddd1cd77777c11d1c777cd7c111c777771cccccc777771177777cd777cc1111ddddddddddddddddddddddddddddddd2d
ddddddddddddddddddddddddddddddddddd1cd77777c1d11c777cd7c1d1c77777c1cccccccc111d77777cd777cc1111ddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddddddddddd1cd77777c111c7777cd7c111c77777cd111ccc111cccd7777cd777cc11c1ddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddddddddddd1cc777777ccc77777cd77ccc777777ccd7711117c111cd777cd777cc1cc1ddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddddddddddd1cd77777777777777cd77777777777ccd77cd777c1d1cd777cd777ccc7c12dddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddd11cd7777777777777ccd77777777d77ccd77cd777c1d1cd777cd777cc7cc1ddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddddddd2d21cd7777777777cccc11cd777777cd77ccd77cd777c1d1cd777cd777cd7c11ddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddd2d1cd777777cccc111111cd77777ccd77cccd7cd777c1d1cd777ccd77777c1dddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddddddddd11cd7777ccc1111dd1111ccccccc1cccc11cccd7cc11d11cccc1cd7777c11dddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddddddddd1cdd777cc111ddddd1222111112222111111cccc1111111111111cd77c11ddddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddddddddd1cd777cc11dddddd112o221d122ooo222111111122222111122111ccc11dddddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddd2d2ddd1cd777c11dddddd112oee21112oeeeeeo221d122oeeo22222oo2211111ddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddd2dd211cd77cc1ddddddd12oeee2112oeee22oee21112oeeeee2oeeeeo2211ddddddddddddddddddddddddddddddddddddddd
dddddddddddd2d2ddddddddddddddddd1cd777c11ddddddd122e222112eee22oeeeo2122oeeeeee2oeeeeo221ddddddddddddddddddddddddddddddddddddddd
ddddddddddddd2dd2d2d2d2ddddddddd1cd77cc1dddddddd1122211112eeeeeeeeo2212oeeeeeeeeeeeeeeo21ddddddddddddddd2d2ddddddddddddddddddddd
ddddddddddddddddd2ddd2dd2d2dddd11cd77c11ddddddddd11111d12oe222222221112oeeeeeeeeeeeeeeo211ddddddddddddddd2dd2d2ddddddddddddddddd
ddddddddddddddddddddddddd2ddddd1cdd7cc1dddddddddddddddd12oeeo22111111122oeeeeeeeeeoeeeeo21ddddddddddddddddddd2dddddddddddddddddd
ddddddddddddddddddddddddddddddd1cd7cc11dddddddddddddddd122eeeeo222222112oeee2oeeeo2oeeeo212d2ddddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddddddd11ccc11ddddddddddddddddd1122oeeeeeeeo2112oeeeo2oeeo222eeo21d2dd2d2ddddddddddddddddddddddddddddddd
ddddddddddddd2d2dddddddddddddddd11111ddddddddddddd2d2ddd1112222222221112222222222221122211ddddd2ddddddddddddddddddddddddd2d2dddd
dddddddddddddd2dd2d2ddddddddddddddddddddddddddd2d2d2dd2d2d11111111111d1111111111111111111dd2d2dddddddd2d2ddddddddddddddddd2dd2d2
dddddddddddddddddd2ddddddddddddddddddddddddddddd2dd2d2d2dddddddddddddddd22d2222ddddddddddddd2dd2d2ddddd2dd2d2ddddddddddddddddd2d
ddddddddddddddddddddddddddddddd2d2dddddddddddddddddd2ddddddddddddddddddddddd222ddddddddddddddddd2dddddddddd2dddddddddddddddddddd
dddddddddddddddddddddddddddddddd2dd2d2ddddddddddddddddddddddddddddddddddddddd2dd2d2dddddddddddddddddddd2d2dddddddddddddddddddddd
ddd2d2dddddddddddddddddddddddddddddd2dddddddddddddddddd2d2ddddddddddddddddddddddd2dddddddddddddddddddddd2dd2222ddddddddddddddddd
dddd2dd2d2dddddddddddddddddddddddddddddddddddddddddddddd2dd2d2dddddddddd2d2ddddddddddddddddddddddddddddddddd22dd2d2ddddddddddddd
dddddddd2ddddddddddd2d2ddddddddddddddddddddddddddddddddddddd2dd2d2ddddddd2dd2d2ddddddd2d2dddddddddddddddddddddddd2dddddddddddddd
ddddddddddddddddddddd2dd2d2ddddddddddddddddddddddddddddddddddddd2dddddddddddd2ddddddddd2dd2d2ddddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddd2ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2ddddddddddddddddddddddd2d2dddddddddd
ddddddddddddddddddddddd1111111111111111dddd1111111111111111111111111111ddd111111111dddd11111111111111111111ddddddddd2dd2d2dddddd
dddddddddddddddddddddd11771777177717771ddd11771177177717771177177117771ddd177711771ddd117717771777177717771ddddddddddddd2ddddddd
dddddddddd2d2ddddddddd17111717171717171ddd17111717177717111717171717111ddd117117171ddd171111711717171711711ddddddddddddddddddddd
ddddddddddd2dd2d2ddddd17111771177717711ddd1777171717171771171717171771ddddd17117171ddd17771171177717711171dddddddddddddddddddddd
ddddddddddddddd2dddddd17171717171717171ddd11171717171717111717171717111dddd17117171ddd11171171171717171171dddddddddddddddddddddd
dddddddddddddddddddddd17771717171717771ddd17711771171717771771171717771dddd17117711ddd17711171171717171171dddddddddddddddddddddd
dddddddddddddddddddddd11111111111111111ddd11111111111111111111111111111dddd1111111dddd1111d111111111111111dddddddddddddddddddddd
ddddddddddddddddddddddddddddd2d2ddddddddddddddddddd2d2dddddddddddddddddddddddddddddddddddddddd2dd2d2dddddddddddddddddddddddddddd
ddddd2d2dddddddddddddddddddddd2dd2d2dddddddddddddddd2dd2d2dd2d2dddddddddddddddddddddddddddd2d22d2d2ddddddddddddddddddddddddddddd
dddddd2dd2d2dddddddddddddddddddddd2ddddddddddddddddddddd2dddd2dd2d2ddddddddddddddddddddddddd2dd2d22d2ddddddddddddddddddddddddddd
dddddd2d2d2dddddddddddddddddddddddddddddddddddddddddddddddddddddd2dddddddddddddddddddddddddddddd2dd2ddddddddd2d2dddddddddddddddd
ddddddd2dd2d2ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2dd2d2dddddddddddd
ddddddddddd2dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2ddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2d2dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2dd2d2dddddddddddddddddddddddddddd2d2ddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2dddddddddddddddddddddddddddddd2dd2d2ddddddddddddddddddddddd
ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2dddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddd2d2ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddddddddddddddddddddddddd2d2222ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddddddddddddddddd2d2dddddddd22d2d2dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
ddddddddddddddddddddddddddd2d2dd2d2ddddddd2dd2d2dddddddd2ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddd2dd2d2dd2d2ddddddd2ddddddddddddddddddddddddddddddddddddddddddddddddddd2d2ddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddd2d2d2dd2ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2dd2d2ddd2d2ddddddddddddddddd
ddddddddddddddddddddddddddddddd2d22d2d2dddddddddddddddddddddddddddd2d2ddddddddddddddddddddddddddddddddd2ddddd2dd2d2ddddddddddddd
ddddddddddddddddddddddddddddddddddd2d2ddddddddddddddddddddddddddd2d22dd2d2dddddddddddddddddddd2d2dddddddddddddddd2dddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2dd2d22dddddddddddddddddddddd2dd2d2ddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2dddddddddddd2d2ddddddddddddd2dddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2dd2d2dddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd2ddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddd22222dddd2222222222222222ddd222222222dddd2222222d222222222222222222ddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddd2ddd2ddd22dd2ddd2ddd2ddd2ddd2ddd2d2d2d2d22dd2dd222dd2ddd2ddd2ddd2d2dddddd2d2dddddddddddddddddddddd
dddddddddddddddddddddddddddddd2d2d2ddd2d222d2d2ddd2d222ddd2d2d2d2d2dd22d222d2d2d2d2ddd2d2d2d222d2ddddddd2dd2d2dddddddddddddddddd
dddddddddddddddddddddddddddddd2ddd2ddd2d222ddd2d2d2dd2dddd2dd22ddd2d2d2d222d2d2d2d2d2d2ddd2dd22d2ddddddddddd2ddddddddddddd2d2ddd
ddddddddddddddddddddddd2d2dddd2d2d2ddd2d2d2d2d2d2d2d222ddd2d2d222d2dd22d2d2d2d2d2d2d2d2d2d2d222d222dddddddddddddddddddddddd2dd2d
dddddddddddddddddd2d2ddd2dd2d22d2d2ddd2ddd2d2d2d2d2ddd2ddd2ddd2ddd2ddd2ddd2d2d2dd22d2d2d2d2ddd2ddd2dddddddddddddddddddddddddddd2
ddddddddddddddddddd2dd2d2ddd2d22222ddd22222222222222222ddd222222222ddd22222222222222222222222222222ddddddddddddddddddddddddddddd
ddddddddddddddddddddddd2dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd

__sfx__
00030000190601d0700b0700505002030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00040000245401f5401a53016520125200e5100c510095000000000000000000d6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000300000a5500e350000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
010300002565223652266522665221652266522f6522b6520000000000185001d500245001c500195000000000000145001b5001f50017500165000000000000000001c500255001f5001a500000000000000000
000200001f3500000000000273500000000000000002f350000000000000000283500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000e5500f5500000009550000000d5500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00080000105500a550075500255001550000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00100000135500000019550000000000000000105500000000000000000000000000135500000000000125501a5500000000000125500e5500f55000000000000000000000000000000000000000000000000000
000c000013052160501c05012050150501a05012050150501a0501405018050200602007220075000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
011000201d0501a050180501d052000001d0501a050180521d0501d052000001a0501c05021050230501a052000001a0501c0501d05200000230501a052000001a0501f050180501f052000001f0501c05200000
011000201d0501a0501f0501d0501a0501f05200000000001d050180501d0501f050180502105223050000001d0501a0501f0501d0501a0501f05200000000001d050180501d0501f05018050210522305024050
011000001a0501c0501d05018052000001a0501c052000001a0501c0501a0501f052000001c0501a052000001a0501c0501f0501a052000001a0501c052000001d0501a0501f0501c052000001c0502305021052
011000001a0501c0501d050180501a052000001f050000001a0501a0501c0501f0501c0501f05200000000001a0501c0501d050180501a0501f0501f052000001a0501a050190501f0501c0501f0502605200000
__music__
01 0b424344
00 0c424344
00 0e424344
00 0d424344
00 0b424344
00 0e424344
02 0c424344

