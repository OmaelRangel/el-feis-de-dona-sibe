pico-8 cartridge // http://www.pico-8.com
version 42
__lua__
poke(0x5f2c,3)
rx,ry=2,2
function _init()
 x,y,r,⧗,zxs,zys=31,31,rx+ry*10,
 																	0,{},{}
 srand(rnd()) 
	for i=1,15 do
	 zxs[i],zys[i]=rnd(64)\1,rnd(64)\1
	end
end
function _draw() ⧗+=1
 local xx,yy=x,y   
 if gg then
  cls(8)
  gg-=1
  if gg<-1then cls(8)
  else cls(2)
   ?sub("wRONG ⌂",1,20-gg),16,22,6
  end
  if(gg==-1)then --⌂
   local xx,yy=x,y+1
   gg=nil srand(⧗)_init()x,y=xx,yy
  elseif gg==-9 then --😐
   gg=nil srand(⧗)_init()
  end
  return
 end
 if(btnp(0))xx-=1 ai=1
 if(btnp(1))xx+=1 ai=1
 if(btnp(2))yy-=1 ai=1
 if(btnp(3))yy+=1 ai=1
 -- oob => NEW ROOM
  if (xx<0)srand(⧗)rx=rx-1_init()x,y=63,yy return
  if (xx>63)srand(⧗)rx=rx+1_init()x,y=0,yy return
  if (yy<0)srand(⧗)ry=ry-1_init()x,y=xx,63 return
  if (yy>63)srand(⧗)ry=ry+1_init()x,y=xx,0 return
 local pgetxy=pget(xx,yy)
 if pgetxy<3 then--no black/blue
  if pget(xx,yy-1)==5 and--eog⌂
     pget(xx+1,yy)==5 and 
     pget(xx-1,yy)==5 then
     gg=20
  end
  x,y=xx,yy
 end
	cls(1)
	pset(x,y,7)--웃
	if(rx<1)line(0,0,0,63,5)
	if(rx>9)line(63,0,63,63,5)
	if(ry<1)line(0,0,63,0,7)
	if(ry>9)line(0,63,63,63,6)

	srand(r)
	for i=1,5do-- ■ ⁘ ⌂ ■
	 ?rnd(i)>.5and(rnd()>.5and"■"or"⁘")or"⌂",rnd(61),rnd(61),5
	end
	srand(⧗)
 for i=1,#zxs do
  local zx,zy=zxs[i],zys[i]
  if ai and rnd()>.71 then
   zx+=zxs[i]<x and 1 or -1 
   zy+=zys[i]<y and 1 or -1 
  end
  local pgetxy=pget(zx,zy)
  if pgetxy==1or pgetxy==0 then
   zxs[i],zys[i]=zx,zy
  elseif pgetxy==7 then
  	gg=-2 --ded
  end
  pset(zx,zy,3)--😐
 end
 ai=nil
end
__gfx__
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
