d=0o={}x=9y=9p=0v=0z=rnd c=circ
for i=1,555 do add(o,{x=z()*166,y=z()*28+96,t="ˇ",s=6})end
add(o,{x=90,y=78,t="█\n██\n███",s=5})
for i=1,9 do e=z(12)add(o,{x=z(128),y=e*4,t=":░",s=e/16})end
::⌂::cls()b=t()%1
foreach(o,function(s)
?s.t,s.x,s.y
s.x-=(s.s and s.s or 3)
if(s.x<-12)s.x=128+z(64)p+=(s.y==78 and 1 or 0)
end)
rect(0,96,128,98)d=0
if(pget(x,y+9)==0)d=3
if(btn(⬆️) )d-=9 v=t()
y+=d
if(pget(x+4,y+6)!=0)cls() p-=1
?"score "..p,49,20
?"⬅️",x-3,y-4
circ(x,y+4,4)line(x-4+b*2,y-7,x-2,y-4)pset(x+sin(b*2%1)*1.5,y+5+cos(b*2%1)*1.5)flip()goto ⌂