pico-8 cartridge // http://www.pico-8.com
version 28
__lua__
--init/updates
--sfx 0:start
    --1:shot
    --2:enemy hit
    --3:enemy destroy
    --4:pickup
    --5:bomb
    --6:wave completed
    --7:player death
function _init()
 cartdata("virus")
 music(0)
 yspd=.5
 mapy=0
 shake=0
 playing=false
	twoframe=0 --two frame anims
 threeframe=2 -- three frame anims
	fourframe=1 -- four frame anims
 fiveframe=3 -- five frame anims
 sixframe=4 -- six frame anims
 maxdelay=16
 framedelay=maxdelay-1 
 frame60=0
 --dset(1,0)
 best=dget(0) or 0
 bestwave=dget(1) or 0
 
 start()
 ini_spawner()
 p1=m_player()
 p2=m_player()
 --m_powerup(64,64,3)

 
end
function start()
 tglobal=0
 waveleft=0
 score=0
 init_stars()
end
function _update60()
 tglobal+=1
 anim2f=(t()*4)%2
 anim2f2=(t()*8)%2
 anim2f4=(t()*16)%2
 framedelay-=1
 if (framedelay==0) then
  twoframe = (twoframe+1) % 2 --two frame anims
  threeframe = (threeframe+1) % 3 --two frame anims
  fourframe = (fourframe+1) % 4 -- four frame anims
  fiveframe = (fiveframe+1) % 5 -- five frame anims
  sixframe = (sixframe+1) % 6 -- six frame anims
  framedelay=maxdelay
  --scroll_tile(16) -- scroll water down
 end --framedelay
 frame60 = (frame60+1) % 60
 move_stars(4)
 p1:upd()
 p2:upd()
 for s in all(powerups)do
  s:upd()
 end
 for s in all(enemies)do
  s:upd()
 end
 for s in all(bullets)do
  s:upd()
 end
 if (tglobal%10==0) then--spawnear
  for i=1,3 do       --particulas
   m_bubble(flr(rnd(16)*8),
         flr(rnd(16))-8,(rnd()-.5)/2,
         1,120,{14},2.5+i*.5,-.02)
  end
 end--spawnear particulos
 if(playing) then
		if (tglobal%(45-wave*2)==0 
		    and #_msgs<1)then
		 local typ=enemy_spawner()--logic inside
	  if(typ)printh(tglobal..":"..typ)
	  if(not typ and #enemies<1)then--se acabo wave
				if(wave>1)addmsg("wave "..wave.." completed")
				if(wave==9)addmsg("how far can you get?")
				if(wave==10)addmsg("play more games in ")addmsg("http://omael.itch.io")
				if(wave>10)addmsg("thanks for playing")addmsg("play more games in ")addmsg("http://omael.itch.io")
				if(wave>11)addmsg("send me your best score")addmsg("'n u'll get something in ur dmS")
				addmsg("next wave incoming")
				addmsg("get ready")
				addmsg("go!")
				nextwave()
				
				sfx(6)
	  end
		end
 else--notplaying
 
 end
end
-->8
--draws
mapys={0,0,0}
function _draw()
 cls(8)
 draw_stars()
 for i=1,3 do-- parallax maps
  
  --pal(2,2+128,1)
  --palt(15,true)
  --pal(7,14)
  --pal(7,12)
  if(i==3)pal(2,14)pal(14,2)--pal(13,2)
  --if(i==1)pal(2,8)pal(8,14)
  if(i==2)pal(2,8)pal(8,14)
--pal(14,8)pal(8,14)

 -- pal(14,14+128,1)
	 mapys[i]=(mapys[i]+(yspd)*(i*.5+1))%512
	 map(16*(3-i),0,0,mapys[i]-512,16,64)
	 map(16*(3-i),0,0,mapys[i],16,64)
	 pal()palt()
 end
 for s in all(powerups)do
  s:drw()
 end 
 for s in all(enemies)do
  s:drw()
 end  
 for s in all(bullets)do
  s:drw()
 end  
 if(p1)p1:drw()
 if(p2)p2:drw()
 for f in all(fxs) do
  f:drw()
 end
 
 gui_score()
 if(not playing)then
  spro(9,0,39,32,7,4)
  spr(9,   39,32,7,4)
--  printoc("the war within",56,15,0)
  printoc("best score: "..best,56,15,0)
  if(score>0) printoc("your score: "..score,78,7,0)
  if(bestwave>8) printoc("best wave:  "..bestwave,66,15,0)
  printoc("a game by @gnomael",122,15,1)
 else
  gui_hud()
  
 end
 showmsg()

	if(shake>5)then
	 camera(rnd(4)-2,rnd(8)-4)
	 shake-=1
	elseif(shake>0)then
	 camera(rnd(2)-1,rnd(4)-2)
	 shake-=1
	elseif shake==0 then
	 camera(0,0)
	else
	 shake=0
	end
end

-->8
--fxs
fxs={}
function m_fx(x,y,dx,dy,life,c)
 s={x=x,y=y,dx=dx,dy=dy,
    life=life,c=c or {},ci=0,
    drw=function(s)
     u_fx(s)
     circ(s.x,s.y,2.5,s.cnow)
    end,
    destroy=x_fx
   }
 add(fxs,s) return s
end
function x_fx(s)
 del(fxs,s)
end
function u_fx(s)
 s.cnow=s.c[ceil(s.ci)%#s.c+1]
 s.cnow2=s.c[ceil(s.ci+2)%#s.c+1]
 s.ci+=.25
 if(s.life<0 
   or s.y>127 or s.y<0
   or s.x>128 or s.x<0)then
   s:destroy()
   --del(fxs,s)
   return
 end
 s.x=s.x+s.dx
 s.y=s.y+s.dy
 s.life-=1
end
explosions={}
function m_explosion(x,y,c1,c2,dx,dy,life)
 s=m_fx(x,y,dx or 0,dy or 0,life or 16,
   {c1,c2}or{3,11})
 s.t=0
 s.drw=function(s)
  u_fx(s)  s.t+=.26
  local t,explodex,explodey=flr(s.t),s.x,s.y
	 pal(9,c1)
	 pal(10,c2)
	 spr(124+t,explodex,explodey,1,1,false,false)
	 spr(124+t,explodex+8,explodey,1,1,true,false)
	 spr(124+t,explodex,explodey+8,1,1,false,true)
	 spr(124+t,explodex+8,explodey+8,1,1,true,true)
	 pal()
 end
 s.destroy=function(s)
  del(explosions,s)
  x_fx(s)
 end 
end
bubbles={}
function m_bubble(x,y,dx,dy,
                   life,c,r,dr)
 s=m_fx(x,y,dx,dy,life,c)
 s.r=r or 1
 s.dr=dr or 0
 s.drw=function(s)
  u_fx(s)
  s.r+=s.dr
  circ(s.x,s.y,s.r,s.cnow)
   
 end
 s.destroy=function(s)
  del(bubbles,s)
  x_fx(s)
 end
 add(bubbles,s) return s
end
 
-->8
--players
---todo:blink and invulnerability
players={}
function m_player() 
 s=m_obj(#players*64+26,74)
 s.pnum=#players+1
 s.w,s.h,s.dx,s.dy=11,13,1.75,1.75
 --s.w,s.h,s.dx,s.dy=7,8,1,1
 s.ini=i_player
 s.upd=u_player
 s.drw=d_player
 s.powup=powup
 s:ini()
 s.state="dead"
 s.nextstate=""
 s.score=0
 add(players,s)return s
end
function i_player(s)
 s.x=s.x0
 s.ax,s.ay=0,0
 s.a=0
 s.life=3
 s.bulltyp=0
 s.rate=22
 s.ratet=0
 s.delay=120
 s.y=128
 s.score=0
 s.state="entering"
                   --normal
                   --blink 
                   --dying 
 																 	--dead
 s.nextstate,s.prevstate="normal",""
end
function u_player(s)
 if(s.ratet>0)s.ratet-=1
 if(s.state!="dead")then--alive
	 if(s.delay>0)then s.delay-=1
	 else--delay<=0
	  if(s.nextstate!="")then
	   s.prevstate=s.state
	  	s.state=s.nextstate
		  s.nextstate=""
	  end
	 end
	 if s.state=="entering" then
	  if(s.y>s.y0)s.y=s.y0+(s.y-s.y0)*.97
	 end
	 if s.state=="normal"or 
	    s.state=="blink" or
	    s.state=="entering"
	 then read_control_player(s) end
	 --no colision on blink
	 if s.state=="normal"  then   
	  s.hit = check_hit(s) 
		 if s.hit then
		  m_explosion(s.x-3,s.y,3,11)
		  s.hit=false
		  s.life-=1
		  if(s.life<1) then
		   sfx(7)
		   s.state="dying"
		   s.delay=60
		   s.nextstate="dead"
		  else
		   s.bulltyp=0 s.rate=25
			  s.state="blink"
			  s.delay=60
			  s.nextstate="normal"	  
		  end
		  shake=10
		 end--s.hit
		end--!blink !dying !dead
		
	 s.x+=s.ax*s.dx--move depending
	 s.y+=s.ay*s.dy--on x/y axis
	 s.x=mid(0,s.x,128-s.w)--no out
	 s.y=mid(0,s.y,128-s.h)--o bound
	 s.a+=.05-s.ay*.025--rotate turbine
 else--if dead
  if(p1.state=="dead" and 
     p2.state=="dead") then
     playing=false
  end
	 if(btn(❎,s.pnum-1))then
	  s:ini()
	  if(not playing)then
    score=0
	   playing=true
	  end
	  sfx(0)
  end 
 end
end
function d_player(s)
 pal()
 local outline=1	 
 if(s.state=="blink" or s.state=="entering" or s.state=="dying")
 then
  if(anim2f>1)outline=7
 end
 if(s.state=="dying"and rnd()>.8)
 then 
  m_explosion(s.x-3+rnd(16)-8,s.y+rnd(16)-8,9,10)
 end
 if(s.state!="dead")then  
	 spro(34+(s.ax)*2,outline,s.x,s.y,2,2)
	 if(s.pnum==2)pal(7,14)pal(6,2)
		if(s.life<3)pal(9,8)pal(10,9)
		if(s.life<2)pal(2,0)pal(9,2)pal(10,8)
	 --pal(7,15)pal(6,14)
	 spr(34+(s.ax)*2,s.x,s.y,2,2)
	 pal()
		if(s.state=="blink")s.a=0
	 local c=((s.pnum==1)
	            and{7,12,7,13,7,12}
	             or{7,15,7,14,7})
	             
	 for i=0,#c do--propeller
	  circfill(s.x+5.5+cos(s.a+i/#c)*3.5,
	          -s.ay*1.5+s.y+13+sin(s.a+i/#c)*2,
	          1.5,c[i])
	 end
	 m_bubble(s.x+5.5,s.y+15,(rnd()-.5),rnd(),10,s.pnum==1 and{7,7,12,13}or{7,7,15,14},1,.1)
	 if(s.state=="dying")then
			if(anim2f2>1)spr(44+(s.ax)*2,s.x,s.y,2,2)
		end
	else --dead

	end
end
function powup(s,typ)
 
 if(typ==-1)then 
  powerup_bomb(s)
  sfx(5)
 elseif(typ==0)then s.life=3sfx(4) 
 elseif(typ>0)then s.bulltyp=typ
  sfx(4)
  if(typ==0)s.rate=22
  if(typ==1)s.rate=15
  if(typ==2)s.rate=19
  if(typ==3)s.rate=27
 end
end
function check_hit(s)--ret t/f
 for pu in all(powerups)do
  if(pu:col(s))then
   s:powup(pu.typ)
   pu:destroy()
   for i=0,32 do
    m_bubble(pu.x,pu.y,rnd(5)-2.5,rnd(5)-2.5+yspd,
             30,{7,2,8,7,1},3,-.2)
   end
   return false
  end
 end
 for e in all(enemies)do
  if(e:col(s))e:destroy()return true
 end
 for e in all(bullets)do
  if(e.pnum==0)then
   if(e:col(s))e:destroy()return true
  end
 end
 return false
end
function read_control_player(s)
 local ax,ay,p=0,0,s.pnum-1
 if(btn(❎,p) and s.ratet<1)then
  sfx(1)--shoot
  s.ratet=s.rate--wait this ticks 
  if(s.bulltyp==1)then
   m_bullet(s.x+s.w/2+2,s.y+s.h/2,s.pnum,s.bulltyp)   
  elseif(s.bulltyp==2)then
   m_bullet(s.x+s.w/2+2,s.y+s.h/2,s.pnum,s.bulltyp,.25)
   m_bullet(s.x+s.w/2-3,s.y+s.h/2,s.pnum,s.bulltyp,-.25)
  elseif(s.bulltyp==3)then
   m_bullet(s.x+s.w/2-1,s.y+s.h/2-4,s.pnum,s.bulltyp,0)
   m_bullet(s.x+s.w/2-3.5-1,s.y+s.h/2,s.pnum,s.bulltyp,-1)
   m_bullet(s.x+s.w/2+3.5-1,s.y+s.h/2,s.pnum,s.bulltyp,1)  
  else
   m_bullet(s.x+s.w/2,s.y+s.h/2,s.pnum,s.bulltyp)  
  end
  
 end
 if(btn(⬅️,p))then ax=-1
 elseif(btn(➡️,p))then ax=1
 end
 if(btn(⬆️,p))then ay=-1
 elseif(btn(⬇️,p))then ay=1
 end
 s.ax,s.ay=ax,ay
end
-->8
--enemies
enemies={}
function m_enemy(typ,x,y)
 s=m_obj(x,y)
 s.typ=typ or 1
 s.w,s.h,s.dx,s.dy=11,5,0,.25
 s.a=0
 s.life=2
 s.hit=false
 if(typ==1)s.w=10s.dy=.125s.dx=((1+rnd())*(rnd()-.5))s.w=8 s.h=8 s.life=1s.upd=u_e1 s.drw=d_e1
 if(typ==2)s.w=13s.dx=(rnd()-.5) s.upd=u_e2 s.drw=d_e2
 if(typ==3)s.dy=.025s.dx=((rnd())*(rnd()-.5))s.w=10s.h=10 s.upd=u_e3 s.drw=d_e3
 if(typ==4)s.dy=.0125s.dx=((rnd())*(rnd()-.5))s.w=12s.h=12 s.upd=u_e4 s.drw=d_e4
 if(typ==5)s.dy=-yspd*.5 s.dx=.05s.w=8s.h=8s.life=3s.upd=u_e5 s.drw=d_e5
 s.destroy=x_enemy
 s.delay=0
 add(enemies,s)return s
end
function x_enemy(s)
 if(not s.hit)then
  s.hit,s.delay=true,15
  if(not s.oob)sfx(3)
 end
 s.delay-=1
 if(s.delay<0)then
	 if(rnd()>.84)m_powerup(s.x,s.y)
	 del(enemies,s)
	 x_obj(s)
	end
end
function u_enemy(s)
 if(s.hit)then 
  s.life-=1
  if (s.life<1) then 
   s:destroy()
  else 
   sfx(2)
   s.hit=false
   s.dx+=(rnd()-.5)
  end--s.life
 else
  s.y+=yspd+s.dy
	 s.x+=s.dx--cambia
 end--s.hit
 u_obj(s)
end
function d_enemy(s)
end
function u_e1(s)
 u_enemy(s)
 s.a+=(s.dx<0)and.01or-.01
 s.y+=s.dy/4
 s.x+=s.dx
 if(s.x<0)s.dx*=-1 s.dy*=1.5
 if(s.x>127-s.w)s.dx*=-1 s.dy*=1.5
end
function d_e1(s)
--d_obj(s)
 pal()
 if(s.hit)pal(11,7)pal(3,6)
 circfill(s.x+4.5,s.y+3.5,3,3)
 for i=0,.5,.05 do
  for j=0,2 do
  line(s.x+3.5+1,s.y+3.5,
       s.x+3.5+cos(s.a+(i+j*.2)*2)*5+1,
       s.y+3.5+sin(s.a+(i+j*.2)*2)*5,11+j)
  end
 end
end
function u_e2(s)
 u_enemy(s)
 --rotar mas rapido por vidas
 s.y+=(s.life==1 and s.dy*3 or 0)
 s.a=(s.a-.05*(3-s.life))%1

end
function d_e2(s)

--d_obj(s)
 if(s.hit)then
	 if(t()*4%1>.66)then--blink
		 pal(11,3)
		 pal(3,7)
		 pal(7,11)
	 elseif(t()*4%1>.33)then
		 pal(11,7)
		 pal(3,11)
		 pal(7,3)
	 end
 else
  pal()
 end
 if (s.life>1) then
  printo("●",3+s.x+cos(s.a)*(2+anim2f),
             s.y+sin(s.a)*(2+anim2f),
             11,3)
 end 
 printo("◆",s.x+2.5,s.y,7,11) 
 printo("●",3+s.x+cos(s.a)*(-2-anim2f),
             s.y+sin(s.a)*(-2-anim2f),
             11,3)
end
function u_e3(s)
 u_enemy(s)
 s.a+=(s.dx<0)and.01or-.01
 if(s.life<2)s.a*=3-- s.dx*=2
 s.y+=s.dy/4
 s.x+=s.dx
 if(s.x<0)s.dx*=-1 s.dy*=1.5
 if(s.x>127-s.w)s.dx*=-1 s.dy*=1.5
 if(s.t%90==0 and s.life>1)m_bullet(s.x+4,s.y+8,0,0,0,2)
end
function d_e3(s)
pal()
 if(s.hit)pal(11,7)pal(3,6)
 circ(s.x+3.5,s.y+3.5,(anim2f>1)and 2 or 1.5,7)
 circ(s.x+4.5,s.y+4.5,3,3)
 if(s.life>1)circ(s.x+4.5,s.y+4.5,5,11)
 --circ(s.x+4.5,s.y+4.5,6,3)
 for i=0,.5,.1 do
  for j=0,2 do
  line(s.x+4.5,s.y+4.5,
       s.x+4.5+cos(s.a+(i+j*.2)*2)*5,
       s.y+4.5+sin(s.a+(i+j*.2)*2)*5,11)--+j
  end
 end
--d_hitbox(s)
end
function u_e4(s)
 u_enemy(s)
 s.a+=(s.dx<0)and.01or-.01
 if(s.life<2)then
  s.a+=(s.dx<0)and.01or-.01
	 s.y+=s.dy/4
	else
  --si baja mucho lo subimos
	 if(s.y>48)then 
	  s.dy=abs(s.dy)*-1
	 elseif(s.y<s.h)then	 
	  s.dy=abs(s.dy)
	 end
	 if(s.dy<0)s.y-=yspd*1.5
	 s.y+=s.dy*2
 end
 s.x+=s.dx
 if(s.x<0)s.dx*=-1 s.dy*=1.5
 if(s.x>127-s.w)s.dx*=-1 s.dy*=1.5
 if(s.t%90==0 and s.life>1)then
  m_bullet(s.x+4,s.y+8,0,3,.5,1.5)
  m_bullet(s.x+4,s.y+8,0,3,-.5,1.5)
 end
end
function d_e4(s)
 pal()
 if(s.hit)pal(10,7)pal(9,6)
 line()
 for j=3,6,1 do
	 for i=0,1,1/5 do
	  line(s.x+5.5+cos(s.a+i)*j,
	       s.y+5.5+sin(s.a+i)*j,
	       (j%2==0)and 9or 10)
	 end
 end
 if(s.life>1)then
  --circfill(s.x+5.5,s.y+5.5,1.5,10)
  circfill(s.x+5.5+cos(s.a)*5,
      s.y+5.5+sin(s.a)*5,2,10)
  circfill(s.x+5.5+cos(s.a)*5,
      s.y+5.5+sin(s.a)*5,1.5,7)
  --circfill(s.x+5.5,s.y+5.5,1,11)  
 end
end
function u_e5(s)--el 3.5=w/2-.5
 u_enemy(s)
 s.a+=(s.dx<0)and.01or-.01
 --s.y+=s.dy/4
 --s.x+=s.dx
 local x=player_closer_x(s)
 if(x) then
  if(x>s.x)then s.dx=abs(s.dx)
	 else s.dx=-abs(s.dx)end
 end

 if(s.y>50)s.dy=-yspd
 --if(s.x<0)s.dx*=-1--s.dy*=1.5
 --if(s.x>127-s.w)s.dx*=-1--s.dy*=1.5
 if(s.t%180==0 and s.life>2)then
  m_bullet(s.x+3.5,s.y+3.5,0,3,0,1.25)
  m_bullet(s.x+3.5,s.y+3.5,0,3,0,-1.25)
 end
end
function d_e5(s)
 pal()
 if(s.hit)pal(11,7)pal(3,6)
 --circfill(s.x+4.5,s.y+3.5,3,3)
 if(s.life>1)then
  circ(s.x+3.5+cos(s.a+.5)*4,s.y+3.5+sin(s.a)*4,2,2)
  circ(s.x+3.5+cos(s.a+.5)*4,s.y+3.5+sin(s.a)*4,1.5,7)
 
  spro(1+anim2f,2,s.x,s.y)
 end
 spr(1+anim2f,s.x,s.y)
 if(s.life>2)then
  circ(s.x+3.5+cos(s.a)*4,s.y+3.5+sin(s.a)*4,2,2)
  circ(s.x+3.5+cos(s.a)*4,s.y+3.5+sin(s.a)*4,1.5,7)
 end
end
function player_closer_x(s)
 --obtiene que jugador esta 
 --mas cerca en x
 if p1.state=="dead" and
    p2.state=="dead" then
  return nil
 elseif p1.state!="dead" and
    p2.state!="dead" then
  if(s.x-p1.x > s.x-p2.x)then
   return p2.x
  else
   return p1.x 
  end
  --todo:quien mas cerca
 elseif p1.state!="dead" then
  return p1.x
 elseif p2.state!="dead" then
  return p2.x
 end
end
-->8
--bullets
bullets={}
function m_bullet(x,y,pnum,typ,dx,dy)
 s=m_obj(x,y)
 s.pnum=pnum or 0
 s.dy=dy or -3
 s.dx=dx or 0
 if(typ==0)then
  s.w,s.h=4,4
 elseif(typ==1)then
  s.w,s.h=6,7
 elseif(typ==2)then
  s.w,s.h=3,5
 elseif(typ==3)then
  s.w,s.h=3,5
 elseif(typ==4)then
 end
 s.x=x-s.w/2+.5
 s.y=y-s.h/2+.5
 s.typ=typ or 0
 s.upd=u_bullet
 s.drw=d_bullet
 s.destroy=x_bullet
 add(bullets,s)return s
end
function u_bullet(s)
 s.y+=s.dy
 s.x+=s.dx
 for e in all(enemies) do
  if(s.pnum!=0 and s:col(e))then
   shake=5
   score+=1
   if(score>best)best=score dset(0,best)
   if(s.pnum==1)p1.score+=1
   if(s.pnum==2)p2.score+=1
   --choose_explodeplace(s.x-8,s.y-8)
   m_explosion(e.x,e.y,11,3)
   s:destroy()
   e:destroy()
  end
 end
 u_obj(s)--outoboud y s.t+=1
end
function d_bullet(s)
 local t=s.t
 pal()
 if(t%4>3)then
  --pal(3,7)pal(11,7)
 elseif(t%4>2)then
  pal(11,7)--pal(11,3)
 elseif(t%4>1)then
  pal(3,7)
 end
 if(s.typ==0)then
  circfill(s.x+s.w/2-.5,s.y+s.h/2,2,3)
  circfill(s.x+s.w/2-.5,s.y+s.h/2,1.5,11)
 elseif(s.typ==1)then
  printo("☉",s.x-s.w/2,s.y+1,3,11) 
 elseif(s.typ==2)then
  printo("!",s.x+s.w/2-1,s.y,3,11)
 elseif(s.typ==3)then  
  printo(":",s.x+s.w/2-1,s.y,3,11)
 elseif(s.typ==4)then
  printo("☉",s.x-s.w/2,s.y+1,3,11) 
 end
 pal()
end

function x_bullet(s)
 del(bullets,s)x_obj(s)
end
-->8
--powerups
powerups={}
function m_powerup(x,y,typ) 
 s=m_obj(x,y)
 s.w,s.h=8,8
 s.typ=typ or flr(rnd(5))-1
 s.upd=u_powerup
 s.drw=d_powerup
 s.destroy=x_powerup
 
 add(powerups,s)return s
end
--el -1 es bomba, 0 corazon
function powerup_bomb(s)
	for e in all(enemies) do
  e.hit=true
  e:destroy()
  m_explosion(e.x,e.y,1,2,0,0)

	end
	shake+=30
	for i=1,64 do 
 	m_bubble(s.x,s.y,
 	         rnd(2)-1,rnd(2)-1,
           16,
           {1,2,8,7,6,8},
           2.5,(rnd()-.5)/4)
	
	end
	
end
function x_powerup(s)
 x_obj(s)
 del(powerups,s)
end
function u_powerup(s)
 s.y+=yspd/4
 u_obj(s)
 if(s.t>60*5)s:destroy()
end
function d_powerup(s)
 local animf= s.t/12 %2
 if(s.t>120)animf=(s.t/8)%2
 if(s.t>240)animf=(s.t/4)%2
 
 spro2(17+s.typ,1,s.x,s.y)
 if(animf>1)spro(17+s.typ,7,s.x,s.y)
 spr(17+s.typ,s.x,s.y)

end
-->8
--objs
objs={}
function m_obj(x,y)
 s={x=x,y=y,w=8,h=8,x0=x,y0=y,
 dx=0,dy=0,t=0,
 hit=false,life=1,
 oob=false,
 upd=u_obj,drw=d_obj,
 col=col,destroy=x_obj,
 out_of_bounds=function(s)
  if(  s.y-s.h>127 or s.y+s.h*2<0
    or s.x-s.w>127 or s.x+s.w<0)
     then 
      s.oob=true--if oob no sfx
      s:destroy() return true
  end
  return false--inside screen
 end}
 add(objs,s) 
 return s
end
function x_obj(s)
 del(objs,s)
 return
end
function u_obj(s)
 s.t+=1
 s:out_of_bounds()
end
function d_obj(s)--hitbox
d_hitbox(s)
end
function d_hitbox(s)--hitbox
 rectfill(s.x,s.y,
          s.x+s.w-1,s.y+s.h-1,10)
end
function col(s,o)
  return s.x < o.x+o.w and
         o.x < s.x+s.w and
         s.y < o.y+o.h and
         o.y < s.y+s.h
end
-->8
--gui
--gui
function gui_life()
 printoc("-"..score.."-",7,7,2)
 if(p1.state!="dead")then 
  printo("p1 "..p1.score,18,1,7,2)
 else
		printo("❎+🅾️ to start",1,1,7,2)
 end
 if(p2.state!="dead")then 
  printo("p2 "..p2.score,96,1,7,2)
 else
		printo("❎+🅾️ to start",72,1,7,2)
 end
end


function gui_hud()
 printoc("wave "..wave,122,6,1)
 
 if(wave>8)printoc("("..waveleft..")",115,6,1)
 local l=""
 
 if(p1.state!="dead")then
  for i=1,p1.life do l..="♥"end
  printo("p1 "..l,1,122,2,1)
 end
 if(p2.state!="dead")then 
  l=""
  for i=1,p2.life do l..="♥"end
  printo("p2 "..l,93,122,2,1)
 end
 
 --printoc("#e "..#enemies,116,2,1)
end
function gui_score()
 printoc("-"..score.."-",1,6,2)
 if(p1.state!="dead")then 
  printo("p1 "..p1.score,18,1,6,2)
 else
  printo("❎ to start",1,1,6,2)
 end
 if(p2.state!="dead")then 
  printo("p2 "..p2.score,96,1,6,2)
 else
		printo("❎ to start",84,1,6,2)
 end	
end
_msgs={}
_msgsecs=0
function addmsg(txt)
 if(txt==nil)return
 add(_msgs,txt)
end
function showmsg()
 if(#_msgs<1)return
 _msg=_msgs[1]--el primer mensaje
 if(_msgsecs>0)then
  _msgsecs-=1
  printoc(_msg,48,7,1)
  if(_msgsecs < 1)then
   del(_msgs,_msg)
   _msgsecs=0
  end
 else
  _msgsecs=90
 end
  
end
-->8
--spawner
function ini_spawner()
 wait4wave=150--cuando es 0 empieza
 wave=1 waves={--how many of which enemy
		{16,2,0,0,0},
		{24,16,1},
		{16,20,4,1},
		{24,16,8,2,1},
		{16,24,16,4,3},
		{12,24,24,8,6},
		{12,24,24,16,8},
		{12,32,24,24,12}
	}
end
--regresa un int indicando la 
--siguiente ola
function enemy_spawner()
 --wave equivocada no hacer nada
 if(wave<1)return nil
 if(wave>#waves)then--killwave 9
  typ=flr(rnd(5))+1
  waveleft-=1  
  if(waveleft<1)return nil
  e=m_enemy(typ,flr(rnd(16))*6+8,-8)

  return typ
 end
 --cuantos tipos de enemigos
 local typleft={}
 --printh("wave "..wave.." check ")
 for t,v in ipairs(waves[wave])do
  --printh("typ "..t..": "..v)
  if(v>0)add(typleft,t)
 end

 if(#typleft<1)return nil--vacio
 
 local typ=rnd(typleft)--rnd table element
 waves[wave][typ]-=1
 m_enemy(typ,flr(rnd(16))*6+8,-8)
 --m_enemy(typ,flr(rnd(16))*6+8,-8)
 return typ--el type
end
function nextwave()
 wave+=1
 m_powerup(30,32,0)
 m_powerup(90,32,0)
 if(wave>8)then 
  if(wave>bestwave)bestwave=wave dset(1,wave)
  waveleft=90+wave
-- else
--  waveleft=0
--  for i=1,#waves[wave] do
--   waveleft+=#waves[wave][i]
--  end
 end
 return wave>8 and 0 or wave
end
-->8

-->8
--libs

--------------------------------
function init_stars()
 -- stars for space stuff
 -- you have to declare tables
 -- with ={} or their direct contents
 starsx={} -- x location of star
 starsy={} -- y location of star
 starsc={} -- color of star (darker = moves slower)
 numstars=40 -- decent number for not cluttery
 for i=1,numstars do
  starsx[i]=rnd(128) -- 0-127
  starsy[i]=rnd(128) -- 0-127
  --colors dark gray, light gray, white
  starsc[i]=5+flr(rnd((i%3)+.5)) -- 5, 6, 7 
  -- this with be 5, 6, or 7 without a fractional part
  -- i added +.5 to get more foreground stars
 end
 -- pick a direction! 0-3
 -- 0= up
 -- 1= upright
 -- 2= right
 -- 3= downright
 -- 4= down
 -- 5= downleft
 -- 6= left
 -- 7= upleft
 stars_direction=flr(rnd(8)) -- 0-7 integers
end

----------------------------
function move_stars(direction)
 for i=1,numstars do
  -- here we see what direction we are moving the stars
  -- for up, we subtract the movement in y direction
  -- for others, the same x and y, plus or minus
  -- for a final version, i'd have a "move table"
  -- containing the deltax and deltay, but this will
  -- be a lot clearer what we are doing
  move=(starsc[i]-4)/2 -- how far to move this star
  if (direction==0) then -- up
   starsy[i]=(starsy[i]-move)%128
  elseif (direction==1) then -- upright
   starsx[i]=(starsx[i]+move)%128
   starsy[i]=(starsy[i]-move)%128
  elseif (direction==2) then -- right
   starsx[i]=(starsx[i]+move)%128
  elseif (direction==3) then -- down right
   starsx[i]=(starsx[i]+move)%128
   starsy[i]=(starsy[i]+move)%128
  elseif (direction==4) then -- down
   starsy[i]=(starsy[i]+move)%128
  elseif (direction==5) then -- down left
   starsx[i]=(starsx[i]-move)%128
   starsy[i]=(starsy[i]+move)%128
  elseif (direction==6) then -- left
   starsx[i]=(starsx[i]+move)%128
  elseif (direction==7) then -- up left
   starsx[i]=(starsx[i]-move)%128
   starsy[i]=(starsy[i]-move)%128
  end
 --if (frame60==0 and game.state == gs_explodestars) stars_direction=flr(rnd(8))
 end
end
----------------------------
function draw_stars()
  -- draw stars color c at x,y
  for i=1,numstars do
   pset(starsx[i],starsy[i],starsc[i])
  end
end
function spro(sp,outline,x,y,a,b,h,v)
 a=a or 1
 b=b or 1
 h=h or false 
 v=v or false
 for i=0,15 do pal(i,outline) end
 for i=-1,1 do for j=-1,1 do
  spr(sp,x+i,y+j,a,b,w,h)
 end end 
 pal()
end
function spro2(sp,outline,x,y,a,b,h,v)
 a=a or 1
 b=b or 1
 h=h or false 
 v=v or false
 for i=0,15 do pal(i,outline) end
 for i=-2,2 do for j=-2,2 do
  spr(sp,x+i,y+j,a,b,w,h)
 end end 
 pal()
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
 for i=0,#str do
  if(sub(str,i,i)=="❎")xs+=1
 end
 local x=(128-(#str*4+xs*4)+2)/2

 printo(str,x,y,c0,c1)
end

function printc(str,y,c0)
 local xs=0
 for i=0,#str do
  if(sub(str,i,i)=="❎")xs+=1
 end
 local x=(128-(#str*4+xs*4)+2)/2

 print(str,x,y,c0)
end


-------------------------------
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
__gfx__
000000000770077000000000000000003003003000000000000000000000000000000000000000ffffffff0ffff0fffffff00ffffffff0fffffff00000000000
000000007ee66ee700777700020000200b0b0b0000000000000000000000000000000000000000fbbbfbbf0fbbf0fbbbbbbf0fbbbfbbf0fbbbbbf00000000000
000000006e7ee7e607eeee700cccccc000b7b30000000000000000000000000000000000000000fbbbfbbf0fbbf0fbbfbbbf0fbbbfbbf0fbbbbbf00000000000
0000000006effe6006e77e60cd7dd7dc3b7ab33300000000000000000000000000000000000000fbbbfbbf0fbbf0fbbbbbbf0fbbbfbbf0fbbbfff00000000000
0000000007effe7007e77e601cccccc1003b330000000000000000000000000000000000000000fbbbfbbf0fbbf0fbbbbff00fbbbfbbf0fbbbbbf00000000000
000000007e7ee7e607eeee60011111100b333b0000000000000000000000000000000000000000f333333f0f33f0f33333f00f333333f0fff333f00000000000
000000007ee66ee600666600000d10003003003000000000000000000000000000000000000000fbbbbbbf0fbbf0fbbbbbbf0fbbbbbbf0fbbbbbf00000000000
0000000006600660000000000000000000030000000000000000000000000000000000000000000f3333f00f33f0f333f33f00f3333f00f33333f00000000000
00100f00011011100000000011000110000100000011110000000000000000000000000000000000ffff000ffff0ffff0fff000ffff000fffffff00000000000
018118001f818821001110001f000f10011f11000178221000000000000000000000000000000000000000000000000000000000000000000000000000000000
011101001f88882101778100181018101f181f100288222100000000000000000000000000000000000000000000000000000000000000000000000000000000
0f8810001888882117888210181018101812181001111111000000000000000000000000ffff0fff0ffffffff0ffffffff0ffffffff0ffffff00fffffff00000
f88821000188821012888210021012000201020000111100000000000000000000000000fcccfccf0fcccfccf0fcccffcf0fccccccf0fcccccf0fccccccf0000
888821000012210001222100010001000100010001782210000000000000000000000000fcccfccf0fcccfccf0fccccfcf0fccccccf0fccfccf0fccfcccf0000
088210000001100000111000000000000000000002882221000000000000000000000000fccccccf0fcccfccf0fccccccf0fccccccf0fcccccf0fccccccf0000
011100000000000000000000000000000000000011111111000000000000000000000000fccccccf0fcccfccf0fccccccf0fffccfff0fccffff0fccccff00000
000007660000000000006660000000000006660000000000000000000000000000000000fddddddf0fddddddf0fddddddf000fddf000fddf0000fdddddf00000
000077776000000000067776000000000067777000000000000000000000000000000000fcccfccf0fccccccf0fccfcccf000fccf000fccffff0fccccccf0000
000777777600000000777777700000000677777700000000000000000000000000000000fdddfddf00fddddf00fddffddf000fddf000fdddddf0fdddfddf0000
000727626600000000277277200000000662672700000000000000000000000000000000ffff0fff000ffff000ffffffff000ffff000fffffff0ffff0fff0000
0007aaaaa6000000006aaaaa6000000006aaaaa70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000aa999aa00000000aa999aa00000000aa999aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000092999270000000099299000000007299929000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffff0000
00a92a2927a0000007a22722a7000000a7292a29a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0a927a299a900000aaa92a29aaa000009a992a729a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0a92aa299920000099992a299990000029992aa29a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000
09229999922000002229999922200000229999922900000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00002222200000002202222202200000002222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffff0000
0000000eeee00000e22222222222222e2222222222222222eeeeee00000eeeee0000ffff777ff000f7eeeeeeeeeeee7feeeeeeeeeeeeeeee777ff000000ff777
000000e2222e0000e22222222222222e2222222222222222222222e000e22222000ff777eee7ff00f7eeeeeeeeeeee7feeeeeeeeeeeeeeeeeee7ff0000ff7eee
0000ee222222e000e222e22222e2222e22e2222222fee8222222222e0e2222e20fff7eeeeeee7f00f7eefeeeeefeee7feefeeeeeeee77eeeeeee7ff00ff77efe
00ee22222222e000e22222222222222e222222222fee8e122222222e0e222222ff77eeeeeeee7ff0f7eeeeeeeeeeee7feeeeeeeeee7f87eeeeee77f00f77eeee
0e222e2222e22e00e22222222222222e222222222e8ee1122e22222e0e222222f7eeefeeeefee7fff7eeeeeeeeeeee7feeeeeeeee787767eefee77f00f7eeeee
e2222222222222e0e2222e22222e222e222222222ee118122222222e00e222227eeeeeeeeeeeee7ff7eeefeeeeefee7feeeeeeeee7f7687eeeee7f0000f7eeee
e2222222e22222e0e22222222222222e22222e2222181122222222e0000e22227eeeeeeefeeeee7ff7eeeeeeeeeeee7feeeeefeeee7867eeeee7f000000f7eee
e22e222e2222222ee22222222222222e2222222222222222eeeeee000000eeee7eefeeefeeeeee7ff7eeeeeeeeeeee7feeeeeeeeeeeeeeee777f00000000f777
e22222222222222e22222222eeeeeeee22222222222222220000000000000000f7eeeeeeeeeeeee7eeeeeeeeffffffffeeeeeeeeeeeeeeee0000000000000000
0e222e2222e2222e222222222222222222222e222222e2220000000000000000f7eeefeeeefeeee7eeeeeeee77777777eeeeefeeeeeefeee0000000000000000
00e222222222222e22222e222222222222222222222efe220000000000000000ff7eeeeeeeeeeee7eeeeefeeeeeeeeeeeeeeeeeeeeef6fee0000000000000000
000e222e222222ee22e2222222222222222222222222e22200000000000000000ff7eeefeeeeee7feefeeeeeeeeeeeeeeeeeeeeeeeeefeee0000000000000000
000e2222e22222e02222222222222e222222222222222222000000000000000000f77eeefeee77ffeeeeeeeeeeeeefeeeeeeeeeeeeeeeeee0000000000000000
0000e2222222ee002222222222e222222222222222222222000000000000000000ff7eeeeee7fff0eeeeeeeeeefeeeeeeeeeeeeeeeeeeeee0000000000000000
0000e2222eee0000222222222222222222222222222222220000000000000000000ff777777ff00077777777eeeeeeeeeeeeeeeeeeeeeeee0000000000000000
00000eeee0000000eeeeeeee22222222222222222222222200000000000000000000ffffffff0000ffffffffeeeeeeeeeeeeeeeeeeeeeeee0000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000000000000000900009999900a00000000000000000000000000000000000000000000000000000000000000000000000000000000000900009999900a0000
00000000000909aa009999aa09000a90000000000000000000000000000000000000000000000000000000000000000000000000000909aa009999aa09000a90
000000000000aaaa09a9aaaa000090000000000000000000000000000000000000000000000000000000000000000000000000000000aaaa09a9aaaa00009000
00000009090a9a9a099a9909a0000000000000000000000000000000000000000000000000000000000000000000000000000009090a9a9a099a9909a0000000
0000a09a00a9a9a999a997900090000000000000000000000000000000000000000000000000000000000000000000000000a09a00a9a9a999a9979000900000
0000099a09aa9a7799a970000a00000000000000000000000000000000000000000000000000000000000000000000000000099a09aa9a7799a970000a000000
000099a70aa9a7779aa09000090000000000000000000000000000000000000000000000000000000000000000000000000099a70aa9a7779aa0900009000000
0009aa779aaa97779aa900000000000000000000000000000000000000000000000000000000000000000000000000000009aa779aaa97779aa9000000000000
00041400000000000000000000000000000004140000741500000000000515000000000005252525252525150000041400000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00051500000074140000000000000000000444340000000000000000000000007464000000052515000000000000051500000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000004150000000000000000002444441400000000000000000000000000000000000000000414000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000005640000000000000000000544443464000000000000000000000000043514000414000515000435351400000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000746400000000000024444435140000000000000000000000244534000515000000044445441500000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000005252525150000000000000000000000245534000004140004444454340000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000004640000000000000000000000000000000000000000000074640000000000244534640005150024444545150000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000005140000746400000000000000000000000000000000000000000000000000245434000000000445445534140000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000004340000000000000000000000000000000000000000000000000000000000245555140000742445544434340000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000425150000000000000414000000000000000000000414000000000000000000054444551400002455444434150000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000514000000000000000515000000741400000000002444140414000000000000000545554414000545444445140000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00007415000000000000000000000000041500000000000525554454140000000000000455455534000024445544340000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000056400000000000000054555150000000000044455455415000005444555340000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000004140000000515000000000000245544551500000414052525150000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000007414000000000000000000000005150000000000000000000000052525150000000515000515000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000024140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000074351400000005150000000000000000000000000000000000000000000000000414000414000000000004140000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000051500000000000000000000000074640000000000000000000000000000000515002444140414000005150000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00041400000000000000000000000000000000000000000000000000000000000000000000000525554454140000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
74252564000000000000000000000000000000000000000414041400000000000000000004140000054555150000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000041400000000002455445414000000000000000005150000000515000414000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000414000000000000000000051500000000000525455515000000000000000000000004140000000515000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000002444140414000000000000000000000414000000051500000000000000000000000005150000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000525554454140000000000000000000515000000000000000000000000043535353514000000000004140000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000054555150000000000000000000000000000000000000000000004555444454434140000000425150000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000515000000000000000000000000000004140000000000000444541505544445340000741500000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000414000000000000000000000444340000000000000525150000054544150000000000046400000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000515000000000000000000000525340000000000000000000414000515041400000000051400000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000041404150000000004140000000515000000051500046400741500000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000414000000000000746400000000000000000004150515000000000005150000000000000000000004150000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000515000000000000000000000000000000000415000000000000000000000000041400746400000434000004140000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000564000000000000000000000074251500000000000515000005150000000000000000000000000000000000
__label__
822222228888222222222ffff2222222222222222222288888888888888888222222222222222222222f2222222ffff222222222888822222222222222222222
226666622888266622662fff2266266626662666266628888888888888888826662f222f22222222222226666622fff266622662888226626662666266626662
266262662888226226262fff26222262262626262262288888888888882222262622222222222222222266262662fff226226262888262222622626262622622
266626662888826226262eee26662262266626622262888888888888882666262626662222222222222266626662fff826226262888266622622666266222628
266262662888826226262efe22262262262626262262888888888888882222262622222f22222222222266262662f88826226262888222622622626262622628
226666622888826226622eee26622262262626262262888888888888888888266628fffff2222222222226666622888826226622888266222622626262622628
82222222888882222222eeee2222f222222222222222888888888888888888222228888fff222222222222222228888822222228888222282222222222222228
888888888888888888ffeeeeeeeffff88888888888888888888888888888888888888888ff222f2222f2222f8888888888888888888888888888888888888888
8888888888888888888ffeeefffff8888888888888888888888888888888888888888888fff222222222222f8888888888888888888888888888888888888888
88888888888888888888ffffffff888888888888888888888888888888888888888888888fff222f222222ff8888888888888888888888888888888888888888
88888888888888888888888888888888888888888888888888888888888888888888888888fff222f222ffff8888888888888888888888888888888888888888
88888888888888888888888888888888888888888888888888888888888888888888888888fff222222ffff88888888888888888888888888888888888888888
888888888888888888888888888888888888888888888888888888888888888888888888888ffffffffff8888888888888888888888888888888888888888888
8888888888888888888888888888888888888888888888888888888888888888888888888888ffffffff88888888888888888888888888888888888888888888
88888888888888888888888885888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888
88888888f88888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888
8888888f8f88888f888ffffffffff888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888
88888888f88888f8f8fff888888fff88888888888888888888888888888888888888888888888888888888888888888888888888888878888888888888888888
888888888888888f8ffff8f88888fff8888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888
8888f888888888888fff88888888fff8888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888
888f8f88888888888ff888888f88fff8888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888
8888f8888888888888ff88888888ff88888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888
8888888888888888888ff888888ff888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888
88888888888888888888ffffffff8888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888
88888888888888888888885888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888
88888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888
8888888888888888888888888888888888888888888888888888888888888888888ffffffffff888888888888888888888888888888888888888888888888888
888888888888888885888888888888888888888888888888888888888888888888fffeeeeeefff88888888888888888888888888888888888888888888888888
88888888888888888888888888888888888888888888888888888888888888888ffffefeeeeeff888888888888888888888888888888888888888888f8888588
88888888888888888888888888888888888888888888888868888888888888888fffeeeeeeeefff8888888888888888888888888888888888888888f8f888888
88888888888888888888fffffffffffffffffffffffffffffffffffffffff8888ffeeeeeeefeefff8888888888888888888888888888fffffffff888f8888888
8888888888888888888fffffffffffffffffffffffff000000000000000000000000000000000000000008888888888888888888888fffff222fff8888888888
88888888888888888ffff222222222222222222222220ffffffff0ffff0fffffff00ffffffff0fffffff088888888888888888888ffff2222222ff8888888888
8888888888888888ffff2222222222222222222222220fbbbfbbf0fbbf0fbbbbbbf0fbbbfbbf0fbbbbbf08888888888888888888ffff22222222fff888888888
8588888888858888ff222f2222222f2222222f2222220fbbbfbbf0fbbf0fbbfbbbf0fbbbfbbf0fbbbbbf08888888888888888888ff222f2222f22fff88888888
8888888888888888f222222222f2222222f2222222f20fbbbfbbf0fbbf0fbbbbbbf0fbbbfbbf0fbbbfff0f888888888888888888f2222222222222ff88888888
8888888888888888f2222222222222222222222222220fbbbfbbf0fbbf0fbbbbff00fbbbfbbf0fbbbbbf0f888888888888888888f2222222f22222ff88888888
8888888888888888f22f222f222222222222222222220f333333f0f33f0f33333f00f333333f0fff333f0ff88888888888888888f22f222f222222ff88888888
888888888888ffff22222222222222222222222222220fbbbbbbf0fbbf0fbbbbbbf0fbbbbbbf0fbbbbbf0fff888888888888ffff2f2222222222222f88888888
88888888888fffff2222f2222222222222222222222200f3333f00f33f0f333f33f00f3333f00f33333f0eff88888888888ffffff222222222f2222f88888888
8888fffffffff222222f6f22222ff22222f222222222200ffff000ffff0ffff0fff000ffff000fffffff0efffffff8888ffff22222222f222222222f88888888
888fffff888fff222222f22222ffef222222222222222200000020000000000000008000000e000000000eff888fff88ffff222222f22222222222ff88888888
8ffff8888888ff22222222222fefffffffffff000000000000000000000000000000000000000000000000000008ff88ff222f2222222222f222ffff88888888
ffff88888888fff2222222222ffffeeeffffff0ffff0fff0ffffffff0ffffffff0ffffffff0ffffff00fffffff00fff8f222222222222222222ffff888888888
ff888f8888f88fff222222222ffffefeeeeeee0fcccfccf0fcccfccf0fcccffcf0fccccccf0fcccccf0fccccccf08ffff2222222fffffffffffff88888888888
f8888888888888ff222222222fffeeeeeeeeee0fcccfccf0fcccfccf0fccccfcf0fccccccf0fccfccf0fccfcccf088fff22f222fffffffffffff888888888888
f8888888f88888ff222222222ffeeeeeeeeeef0fccccccf0fcccfccf0fccccccf0fccccccf0fcccccf0fccccccf088ff2222222f888888888888888888888888
f88f888f888888ff2222222222ffeeeeeefeee0fccccccf0fcccfccf0fccccccf0fffccfff0fccffff0fccccff0088ff22f2222f888888888888888888888888
ff8888888888888f222ff222222ffeeeeeeeee0fddddddf0fddddddf0fddddddf000fddf000fddf0000fdddddf008888fffff22f888888888888888888888888
ff888f8888f8888f22ffef222222ffffeeeeee0fcccfccf0fccccccf0fccfcccf080fccf080fccffff0fccccccf08888888fffff888888888888888888888888
fff888888888888f2feff6f2f222ffffffeeee0fdddfddf00fddddf00fddffddf080fddf080fdddddf0fdddfddf0f888f888ffff888888888888888888888888
ffff888f888888ff2fff6ef2222ffff8ffefef0ffff0fff000ffff000ffffffff0f0ffff080fffffff0ffff0fff0ef8f8f88fff8888888888888888888888888
f2fff888f888ffff22fe6f22fffff888fffefe000000000020000002000000000080000008000000000000000000f6f8f8f88fff888888888888888888888888
f2fff888888ffff222222222ffff88888fffeeefeeeeeeff2222222222fff8888888888888888888888888888fff6ef8888888ff888888888888888888888888
ff2ffffffffff2222222222f8888888888fffe0000000000000000000000000000000000000000000000000000006f88f88888ff888888888888fffffffff888
ff22ffffffff222222f2222f8888888888ff0000000000000fff0000000000000fff0000000000000000000000008888888888ff88888888888fffff222fff88
fff2222222222f222222222f88888888888f0fff0f0f0fff00000f0f0fff0fff00000f0f0fff0fff0f0f0fff0ff008888888888f888888888ffff2222222fff8
8fff222f22f22222222222ff88888888888f00f00f0f0f0002220f0f0f0f0f0f02220f0f00f000f00f0f00f00f0f088888f8888f88888888ffff22222222fff8
88fff2222222ffffffffffff888888888ffff0f00fff0ff022220f0f0fff0ff002220f0f00f080f00fff00f00f0f0f888888888f88888888ff222f222f22fff8
88fff222222fffffeeeffff888888888ffff80f00f0f0f0002220fff0f0f0f0f022f0fff00f000f00f0f00f00f0f0888888888ff88888888f22222222222ff88
888ffffffffffeeeeeeeff8888888888ff8880f00f0f0fff02220fff0f0f0f0f0fff0fff0fff00f00f0f0fff0f0f0888f888ffff88888888f2222222222ff888
8888ffffffffeeeeeeeefff888888888f88880000000000002220000000000000fff0000000000000000000000000888888ffff888888888f22f222fffff8888
88888888ffeeefeeeefeefff8888fffff888880000000000000000000000000000000000000000000000000000008888fffff88888888888ff222222fffff888
88888888feeeeeeeeeeeeeff888ffffff88f880ffffffffffffffffffffffffffffffffffffffffffffffffffff08888ffff888888888888ff222f22222fff88
88888888feeeeeeefeeeeeff8ffff222ff8888000000000000000000000000000000000000000000000000000000888f8888888888888888fff222222222ff88
88888888feefeeefeeeeeefffffffff2ff888f8888f8888f8fff222f222222ff8888888888888888ff888f8888f8888f88888888888888888fff222f2222fff8
888fffffeeeeeeeeeeeeeeeeffffff2ffff888888888888f88fff222f222ffff8888888888888888fff888888888888f888888888888888888fff22222f22fff
88fffeeeeeeeeeeeeeeeeeeeeeefff2f2fff888f888888ff88fff222222ffff888888888888888888fff888f888888ff888888888888888888fff222222222ff
8ffffefeeeeeefeeeeeeefeeeeeffffff2fff888f888ffff888ffffffffff888888888888888888888fff888f888ffff8888888888888888888ffffff22222ff
8fffeeeeeefeeeeeeefeeeeeeeeeffff22fff888888ffff88888ffffffff8888888888888888888868fff888888ffff888888888888888888888ffff222222ff
8ffffeeeeeeeeeeeeeeeeeeeefeefff2222ffffffffff88888888888888888888888888888888888888ffffffffffffffffff88888888888888fffff2222222f
8fffefeeeeeeeeeeeeeeeeeeeeeeff2222f2ffffffff8888888888888888888888888888888888888888ffffffffffff222fff888858888888fff22222f2222f
8f8fffeeffffffffffffffffeeeff2222222222f8888888888888888888888888888888888888888888888888ffff2222222fff8888888888ffff2f22222222f
8f88ffffffffffffffffffffffff222f222222ff888888888888888888888888888888888888888888888888ffff22222222fff8888888888fff2222222222ff
88fff888888888888888888888fff222f222ffff8888888888888888888fff88888888888888888888888888ff222f222f22fff8888888888ff22222f222ffff
88888888888888888888888888fff222222ffff8888888888888888888f888f8888888888888888888888888f22222222222ff888888888888ff2222222ffff8
888888888888888888888888888ffffffffff888888888888888888888f888f8888888888888888888888888f2222222222ff88888888888888ff222fffff888
8888888888888888888888888888ffffffff8888888888888888888888f888f8888888888888888888888888f22f222fffff8888888888888888ffffffff8888
88888888888888888888888888888888888888888888888888888888888fff8888888888888888888888ffff2222222f88888888888888888888888888888888
88888888888888888888888888888888888888888888888888888888888888888888888888888888888fffff22f2222f88888888888888888888888888888888
88888888888888888888888888888888888888888888888888888888888888888888fffffffff8888ffff2222222222f88888888888888888888888888888888
8888888888888888888888888888888888888888888888888888888888888888888fffff888fff88ffff2222222222ff88888888888888888888888888888888
88888888888888888888888888888888888888888888fffffffff888888888888ffff8888888ff88ff222f22f222ffff88888888888888888888888888888888
8888888888888888888888888888888888888888888fffffeeefff8888888888ffff88888888fff8f2222222222ffff888888888888888888888888888888888
88888888888888888888888888888888888888888ffffeeeeeeeff8888888888ff888f8888f88ffff2222222fffff88888888888888888888888888888888888
8888888888888888888888888888888888888888ffffeeeeeeeefff888888888f8888888888888fff22f222fffff888888888888888888888888888888888888
88888888888888888888fffffffff88888888888ffeeefeeeefeefff88888888f8888888f88888ff222222ff8888888888888888888888888888888888888888
8888888888888888888fffff222fff8888888888feeeeeeeeeeeeeff88888888f88f888f888888ff222222ff8888888888888888858888888888888888888888
88888888888888888ffff2222222ff8fff888888feeeeeeefeeeeeff8888ffff88888888888888ff22f222ff8888888888888888888888888888888888888888
888888888888888fffff22222222fff888f88888feefeeefeeeeeeff888fffff88888888888888ff222222ff8888888888888888888888888888888888888888
88888888888888f8fff22f2222f22fff88f88888ffeeeeeeeeeeeeeefffff88888f8fffffffff8ff222222ff8888888888888888888888888888888888888888
88888888888888f8f2f22222222222ff88f88888ffeeeeeeeefffeeeeeefff88888fffffeeefffff222f22ff8888888888888888888888888888888888888888
88888888888888f8f2f22222f22222ffff888888ffeefeeeeffeefeeeeeeff888ffffeeeeeeeffff222222ff8888888888888888888888888888888888888888
888888888888888fff2f222f222222ff88888888ffeeeeeeefeeefeeeeeefff8ffffeeeeeeeeffff222222ff8888888888888888888888888888888888888888
88888888888fffff222222222222222f88888888ffeeeeeeefeeefeeeefeefffffeeefeeeefeefff2222222f8888888888888888888888888888888888888888
8888888888fff2222222222222f2222f88888888ffeeefeeeefffeeeeeeeeefffeeeeeeeeeeeeeff22f222fff888888888888888888888888888888888888888
888888888ffff2f222222f222222222f88888888ffeeeeeeeeeeefeefeeeeefffeeeeeeefeeeeeff22222f2f8f88888888888888888888888888888888888888
888888888fff222222f22222222222ff88888888ffeeeeeeeeeeeeeeeeeeeefffeefeeefeeeeeeff22222fff8f88888888888888888888888888888888888888
888888888ff2222222222222f222ffff88888888ffeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeffffffff8f88888888888888888888888888888888888888
8888888888ff222222222222222ffff888888888ffeeefeeeeeeeeeeeeeefeeeeeeeeeeeeeeeeeeeeeeffffff888888888888888888888888888888888888888
88888888888ff222fffffffffffff88888888888fffeeeeeeeeeefeeeeef6feeeefeeeeeeeeffeeeeeeeff888888888888888888888888888888888888888888
888888888888ffffffffffffffff8888888888888fffeeefeefeeeeeeeeefeeeeeeeeeeeeeff8feeeeeefff88888888888888888888888888888888888588888
8888fffffffffffffffff8fff8888888888ffffffffffeeeeeeeeeeeeeeeeeeeeeeeeeeeef8ff6feeefeefff8888888888888888888888888888888888888888
888fffffffffffff222fff888f88888888fff222fffffeeeeeeeeeeeeeeeeeeeeeeeeeeeefff68feeeeeeeff8888888888888888888888888888888888888888
8ffff222222222222222fff88f8888888ffff2f2222fffffffffffffeeeeeeeeeeeeefeeeef86feefeeeeeff8888888888888888888888888888fffffffff888
ffff2222222222222222fff88f8888888fff22222222ffffffffffffeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeff888888888888888888888888888fffff888fff88
ff222f2222222f222f22fffff88888888ff2222222222f222ffff888ffeeeeeeeeeeeeeeeeeeeeeeeeeeeeef8888888888888888888888888ffff8888888ff88
f222222222f222222222ff888888885888ff222222f22222ffff8888ffeeefeeeeeeefeeeeeefeeeeefeeeef888888888888888888888888ffff88888888fff8
f222222222222222222ff88888888888888ff22222222222ff888f88fffeeeeeeeeeeeeeeeef6feeeeeeeeefff8888888888888888888888ff888f8888f88fff
f22f222f22222222ffff8888888888888888ffff22222222f88888888fffeeefeeeeeeeeeeeefeeeeeeeeeff88f888888888888888888888f8888888888888ff
ff222222222222fffffff8888888888888888888ff222222f8888888f8fffeeeeeeeeeeeeeeeeeeefeeefffffffff8888888888888888888f8888888f88888ff
ff222222222222ff222fff888888888888888888ff222f22f88f888f88fffeeeeeeeeeeeeeeeeeeeeeefffff222fff888888888888888888f88f888f888888ff
ff22f22222f222ff2222fff88888888888888888fff2ffff8888888fff8fffffeeeeeeeeeeeeeeeeffffff22222fff888888888888888888ff8888888888888f
ff222222222222ff2222fff888888888888888888fffffff88f8888fff88ffffeeeeeeeeeeeeeeeeffff22f222f2fff88888888888888888ff888f8888f8888f
ff222222222222ff2f22fff888888888888888fffffff8888888888ffff88888ffeeeeeeeeeeeeef22222f2ffff22fff8888888888888888fff888888888888f
ff222f22222f22ff2222ff888888888888888f88ffff8888888888ff2fff888fffeeefeeeefeeeef22f22222222222ff88888888888888888fff888f888888ff
ff222222222222ff222ff888888888888888f888fff88f88f888ffff22fff888fffeeeeeeeeeeeef22222222f22222ff888888888888888888fff888f888ffff
ff222222222222ffffff8888888888888888f888f8f88888888ffff222fff88f8fffeeefeeeeeeff22222222222222ff888888888888888888fff888888ffff8
ff2222222222222f88888888888888888888f888f8f88888fffff222222ffffffffffeeefeeeffff222222222222222f8888888888888888885ffffffffff888
ff22222222f2222f888888888888888888888f88ff8f888fffff2f222222fffffffffeeeeeeffff22222222222f2222f88888888888888888888ffffffff8888
ff22f2222222222f88888888888888888888fffff888888ffff22222222222f2222ffffffffff222222ff2222222222f88888888888888888888888888888888
ff222222222222ff8888888888888888888fffff88f8888f8fff222f2222222f222fffffffff222222ffef22222222ff88888888888888888888888888888888
ff222222f222ffff88888888888888888ffff8888888888f88fff22222222222fff22222222222222feff6f2f222fffffffff888888888888888888888888888
ff222f22222ffff88888888888888888ffff8888888888ff88fff2222222222222222222222222222fff6ef2222fffffeeefff88888888888888888888888888
ff222222fffff8888888888888888888ff888f88f888ffff888fffff22222222222222222222222222fe6f22fffffeeeeeeeff88888888888888888888888888
ff222222ffff88888888888888888888f8888888888ffff88888ffff22222222222222222222222222222222ffffeeeeeeeefff8888888888888888888888888
ff222222fffff8888888888888888888f8888888fffff88888888888ff22222222222222222222222222222fffeeefeeeefeefff8888fffffffff88888888888
ff222222222fff888888888888888888f88f888fffff888888888888ff222f22222222222222222222f2222ffeeeeeeeeeeeeeff888fffff222fff8878888888

__map__
0000000000000000000000000000000000000000000000004746000000004041405346004753535353410000000000000000000000000000000000000000000000000000005100000000000000000000000040410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000004741000000000000000000005051424346000050554554445341000000000000000000000000000000000000000000000000000000000000000000000000000050510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000050410000000000000000000000425100000000505455544551000000000000000000000000000000000000000000000000000000000000004053534100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000004746000000000000000000504100000000000000000000424100405353415052525100004041000000000000000000000000000000000000000000000000000000004244554300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000475100000040410000000000505140545454555341000000005051000000000000000000000000000000000000000000000000565700404445444453410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000004751504600000000000050525454545443000000404100000000000000000000000000000000000000000000000000666740554444545545430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000004746000000000000000000000000000000000000000000000000000047464041005054545451000047455446000000000000000000000000000000000000000000000000000050525252525252510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000000000000000000005051404150544340460000505100000000000000000000000000000000000000000000000000000000505251000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000004041000047410000000000000000000000405341004741425140545150414046000000000000000000000000000000000000000000000000004100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000005051000000504140410000004046000000505251004055534150510000505100000000000000000000000000000000000000000000000000005453410000000000000040535341000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000405545510000005041404600000000405150444546004041000040534100000000000040410000000000000000000000000000005454430000000000004044544451000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000505150410000000050510000000047510000505200405551000042445441000000000050510000000000000000000000000000005455000000000000404444454300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000504600000000000000000000004041000040455100000042544551000000000000000000000000000000000000000000004554430000000000424454545100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000004746000000000000000000000000000000000000000000000000005051000050510047414055545100000000000000000000000000000000000000000000004455430000000040544455434100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000404100000000000000000000000000000000000040410040515052510000000000000000000000004746000000000000000000005455554100004742544544434300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000505100000000000000404600004041000047460050510042414041404600000000000000000000000000000000000000000000005444445541000042554444435100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000040510000005051000047460000000050515051504100000000000000000000000000000000000000000000005554545544410050544444544100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000004051000000000000000000004041000000000000005041000000000000000000000000000000000000000000005454555455430000424455444300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000004241000000000000000000474551000040410000000050460000000000000000000000000000000000000000004544455445510000504454554300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000404100005051000000000000000000005046000050510000000000000000000000000000000040414141414141414141004455445551000000005052525100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000404100000000000000000000000000000047455100000000000000000000000000000000000000000000000000004041000000000000000050515151515151515151005552525100000000000050510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000505100000000004741000000000000000000504600000000000000000000000000000000000000000040410000005051000000000000000000000000000000000000005100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000004051000000000000000000000000000047410000000000000000004041000000404150510000000000000000000000000000000000000000000000000000000040410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000005046000000000000000000000000000040510000000000000000405353410000505100000000000000000000000000000000000000000000000000000000000042444140410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000000050460000000000000000504555434600000000000000000000000000000000000000000000000000000000000000000050525544454100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000404100000000000000000000004041000000000000000000000040410000005052510040410000000000000000000000000000000000000000000000000000000000000000005054555100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000505100000000000000000000405353410000000000000000000050510000000000000050510000004041000000000000000000000000000000000000000000000000000000000050510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000504555434600000000000000000000000000000000000000000000005051000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000005052510000404100000000000000000000000000405353410040410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000000505100000000000000000000000000424455430050510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000004746000000000000000000000000000000000000000000000000000000000040444544445341000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000000000000000000047410000000000404100000000004055444454554543460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__sfx__
000400001c3301c320213300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000500000f4101a6001c6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000300001323022210003000230018400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000300000f6500a640026201660024600056000860000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000300002c55007550000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00040000076500c650136401c6301f630206301e6401a6501c6500760000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000b000007550135501f5501f5401f5301f5100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0003000015550215501a6501c5501b650225502655019650166500e650075500565007550075400753007520075100a5000e50012500000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0010002003445034452871521720387301b0501a050170500344503445034452771020720357301705016050034450344503445287101d720327301805016050034450344503445297102072018050357203b730
011800201970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00100000131341313408620076201a6201313408620076201313413134086200762013134131340862007620131341613408620076201a6201313408620076201313412134086200762013134121340862007620
011000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
011800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__music__
07 0d0b4c44
02 0d0b0c44

