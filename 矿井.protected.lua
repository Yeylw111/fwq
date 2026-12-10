--[[ This file is protected by ylw ]]
local Lm9={}
Lm9[1],Lm9[2],Lm9[3]=string.byte,string.char,table.concat
Lm9[4]=(function()
local ok,f=pcall(function() return bit32.bxor end)
if ok and type(f)=="function" then return f end
return function(a,b)
local r,q=0,1
for i=1,8 do
local x,y=a%2,b%2
if x~=y then r=r+q end
a,b,q=(a-x)//2,(b-y)//2,q*2
end
return r
end
end)()
Lm9[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Lm9[1](s,i))%0x100000000 end
return h%0x100000000
end
Lm9[5]={}
do local t="tfYcADWGqeXzRVsb" for i=1,#t do Lm9[5][Lm9[1](t,i)]=i-1 end end
Lm9[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Lm9[2](Lm9[4](Lm9[5][Lm9[1](s,i*2-1)]*16+Lm9[5][Lm9[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Lm9[2]((Lm9[5][Lm9[1](s,i*2-1)]*16+Lm9[5][Lm9[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Lm9[4](Lm9[5][Lm9[1](s,i*2-1)]*16+Lm9[5][Lm9[1](s,i*2)],(k*j)%256) o[j]=Lm9[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Lm9[2]((Lm9[5][Lm9[1](s,i*2-1)]*16+Lm9[5][Lm9[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Lm9[2](Lm9[4](Lm9[5][Lm9[1](s,i*2-1)]*16+Lm9[5][Lm9[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Lm9[5][Lm9[1](s,i*2-1)]*16+Lm9[5][Lm9[1](s,i*2)] o[j]=Lm9[2]((255-((e-(k+j*9)%256))%256)) end
end
return Lm9[3](o)
end
Lm9[8]={((Lm9[7]("WccYWeWADffDDAAGcGcbcYYRfeYftVfAtbbDtfsVbYstVGeGVezRRWGRGDGeXzXfeseGqA",(0x15),2)) .. (Lm9[7]("GGGAWefRDDAecXcbbXcYYWfGfRVGfAbsbAbfsVXVsXVWRsVAqXqfGRGGGtWeXqeWeRqf",(0x15),2))),((Lm9[7]("fAqfsAVsfRtXsX",(0x2e),3))),((Lm9[7]("YGYzfAte",(0x76),6))),((Lm9[7]("cfYcfcYfDDAG",(0x61),3))),((Lm9[7]("bftDtAbRzfsDsR",(0x56),4))),((Lm9[7]("RqqqRDzfXeXbWDXWqeecAeqYWVWsWqYWYffXfcDYAtAWYzfqsGfsfetWRXbGtcsbbAsYVeeXeceGRezbzRzDXY",(0x33),2)) .. (Lm9[7]("RtRtzzGYGWWqWYDVDDDYARAfcDcActYGfXAfcbcDcRcYYVYbYttstYtfbRsbbAseXqstVARDRXqDRYXRXYeb",(0x33),2))),((Lm9[7]("WAGRqqGR",(0xdb),4))),((Lm9[7]("GYWcGsAAAfDeDYDe",(0x12),5))),((Lm9[7]("eYqcGWWXDbGGDRAcAcWA",(0x9e),6))),((Lm9[7]("AqWcGtcWctcXtYfVszsW",(0x10),1))),((Lm9[7]("DDGXGsWeAWWRDWDADAAzAbDt",(0xe8),4))),((Lm9[7]("feYVYRYAVetVfA",(0x2e),4))),((Lm9[7]("WRWWfRDWcbbscsDtsD",(0xc3),6)) .. (Lm9[7]("WXGRfXAtcGttYGYWsW",(0xc3),6))),((Lm9[7]("YYtqftbWbssAbs",(0x19),6))),((Lm9[7]("ebDYWVqVDscA",(0x43),4))),((Lm9[7]("qRbAbcbsbVqsbf",(0xd6),5))),((Lm9[7]("DqcDzYRWWzeDXzDcXcesceqYAbfs",(0xfb),6))),((Lm9[7]("tsAVYAfzbWXeRGGz",(0x29),3))),((Lm9[7]("WbWzWADzAqAYYW",(0xfc),2))),((Lm9[7]("zWqqDDGfqqcG",(0x16),6))),((Lm9[7]("csAtcAcf",(0xbd),2))),((Lm9[7]("qfsGcDWDfscWDfGVAs",(0x59),1)) .. (Lm9[7]("qcbWccWXctctDfAsWV",(0x59),1))),((Lm9[7]("esqeqDGVWfGzWqWtDzcV",(0xe4),2))),((Lm9[7]("GAGeWVWDGfAGAXAYcGAD",(0x8f),6))),((Lm9[7]("AVcYcfDffcfVDqAXDqYbAsAc",(0x54),5))),((Lm9[7]("YqGRWttVAeYbbY",(0xd0),6)) .. (Lm9[7]("GbfbWDAWtDDXAY",(0xd0),6)) .. (Lm9[7]("qYAetVceAWbXAq",(0xd0),6)) .. (Lm9[7]("YqDWWAtVWAYAbA",(0xd0),6)) .. (Lm9[7]("GADstADqcR",(0xd0),6))),((Lm9[7]("DVDeDWAAYX",(0xd1),2)) .. (Lm9[7]("DqDYDXAtcz",(0xd1),2)) .. (Lm9[7]("DDDbDDDcYz",(0xd1),2)) .. (Lm9[7]("AAcb",(0xd1),2))),((Lm9[7]("RsYeRcbRcWtADXfAAbeqcYsV",(0xda),3)) .. (Lm9[7]("GbtqWtVRcWWtbXVAzRGRtYbV",(0xda),3)) .. (Lm9[7]("sReqeYqRYWctWqAWVsXeAYXV",(0xda),3)) .. (Lm9[7]("WeRcARqWefAqcAqsfqDYAR",(0xda),3))),((Lm9[7]("esezXeXzXtzDztzGzDzt",(0xdf),5))),((Lm9[7]("qzzceDefDYWzWeDsDtct",(0xc0),1))),((Lm9[7]("DbefXzAf",(0x21),6)) .. (Lm9[7]("ztDDqXeb",(0x21),6)) .. (Lm9[7]("zsXtAeGc",(0x21),6)) .. (Lm9[7]("DVGRecAY",(0x21),6)) .. (Lm9[7]("qeXt",(0x21),6))),((Lm9[7]("eqVqzeGszWRVWAXDGqAW",(0x26),6)) .. (Lm9[7]("bDefRcVVGcRAzeDzqcqD",(0x26),6)) .. (Lm9[7]("bbsVqGRsRRWVqzzDDfqW",(0x26),6)) .. (Lm9[7]("RVsAGVeRzcWYzGezAq",(0x26),6))),((Lm9[7]("qfzcXeztzWqf",(0x68),5)) .. (Lm9[7]("zYXYzRzqqReW",(0x68),5)) .. (Lm9[7]("zRXAzqzzzX",(0x68),5))),((Lm9[7]("qRWXWAGXWsWXcsGXGYWs",(0xfe),5)) .. (Lm9[7]("qqWVGGWcYAAcGqGXGsGA",(0xfe),5)) .. (Lm9[7]("eqARWtGRGRWfWcGbDGDV",(0xfe),5)) .. (Lm9[7]("ecWVWGWeWGAcGqGXGsGA",(0xfe),5)) .. (Lm9[7]("eqAGGcWVWDGXWY",(0xfe),5))),((Lm9[7]("fYfYzfVbbteWRXVbGzXVRGDV",(0x3d),6))),((Lm9[7]("bWetXssAqAeVVGeYXfRWWW",(0xed),4)) .. (Lm9[7]("zWssqRXbVbqXGWRbXtezRf",(0xed),4)) .. (Lm9[7]("zYqVseqWzAVXqAeeRsWAWq",(0xed),4)) .. (Lm9[7]("bceDqesWeezAVGGAqb",(0xed),4))),((Lm9[7]("bVVYXszYqq",(0xa3),1))),((Lm9[7]("eGXDXReb",(0xb2),4))),((Lm9[7]("ccfqtRfAfWtADeYqftsb",(0x32),5))),((Lm9[7]("zVRYRcqb",(0x40),2)) .. (Lm9[7]("RtzszVzD",(0x40),2)) .. (Lm9[7]("VtRAzVee",(0x40),2)) .. (Lm9[7]("VtRGXbeG",(0x40),2))),((Lm9[7]("fVYVcWcbtbtz",(0xa9),5)) .. (Lm9[7]("cRcRtecftsft",(0xa9),5)) .. (Lm9[7]("tDceYeYX",(0xa9),5))),((Lm9[7]("GtWcWDWb",(0xb9),6)) .. (Lm9[7]("WqGYWGDq",(0xb9),6)) .. (Lm9[7]("WqqtWWDR",(0xb9),6)) .. (Lm9[7]("GDGYDqDY",(0xb9),6)) .. (Lm9[7]("DR",(0xb9),6)))}
do
local ok3,b=pcall(function() return Lm9[1]("A",1)==65 and Lm9[2](66)=="B" and Lm9[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xf7eb) end
end
Lm9[10]={"6c48018519a69176b149543d0","58263caf103c31f28324af450","d1c4c7cc75aa3c9","7a92fb3802947efb9fd1b7eb","5a1933337171686b9c","6b339d3b3cd6a64788"}
if Lm9[6](Lm9[10][1])~=3324016893 or Lm9[6](Lm9[10][2])~=3426137532 or Lm9[6](Lm9[10][3])~=757269761 or Lm9[6](Lm9[10][4])~=1069262467 or Lm9[6](Lm9[10][5])~=2077355724 or Lm9[6](Lm9[10][6])~=1685277380 then error(0x88c5) end
Lm9[11]=loadstring or load
local rPety=(Lm9[11])(game:HttpGet((Lm9[8][1])))()
local x2gC=rPety:CreateWindow({
Title=(Lm9[8][2]),
Icon=(Lm9[8][3]),
Author=(Lm9[8][4]),
Folder=(Lm9[8][5]),
Background=(Lm9[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x4ff-0x2bb),((460+0xf1)-0xf1)),
Transparency=(0.0+0x0),
Theme=(Lm9[8][7]),
SideBarWidth=(0x15e0-0x1518),
ScrollBarEnabled=((not(0x1==0x0))),
})
local e9rl=x2gC.UIElements.Main
if Lm9[6](Lm9[10][1])~=3324016893 then error(0x628e) end
if e9rl then
local HZy=Instance.new((Lm9[8][8]))
HZy.Name=(Lm9[8][9])
HZy.Thickness=(1.5+0x0)
if Lm9[6](Lm9[10][2])~=3426137532 then error(0x33f8) end
HZy.Color=Color3.fromRGB((0x10*0x2+0x1c),(0x42*0x2+0x12),(0x474-0x375))
HZy.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _SHM=Instance.new((Lm9[8][10]))
_SHM.Name=(Lm9[8][11])
_SHM.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((200+0x145)-0x145),(0x2*0x2+0xe7),(0x28*0x6+0xf))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x960-0x8e8),(0x1c*0x6+0x16),(0x17*0xb+0x2))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x358-0x330),((130+0x211)-0x211),((255+0x5d)-0x5d))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x104-0xf0),(0xa64-0xa1e),(0x3e*0x2+0x4c))),
ColorSequenceKeypoint.new((0x65-0x64),Color3.fromRGB(((8+0x1b2)-0x1b2),(0x6*0x2+0x8),(0xf*0x2+0x1e)))
})
_SHM.Enabled=((1<2))
_SHM.Offset=Vector2.new((0x36a-0x36a),(0x209-0x209))
if Lm9[6](Lm9[10][3])~=757269761 then error(0x1da1) end
HZy.Parent=e9rl
if(((1338*3293+6)%29)==0xb)then end
_SHM.Parent=HZy
if(((3131*1648+5)%73)>=0x49)then end
task.spawn(function()
local Ep2=((40+0x2ef)-0x2ef)
while e9rl and e9rl.Parent do
task.wait((0.01+0x0))
_SHM.Rotation=(_SHM.Rotation+Ep2*(0.1+0x0))%(0x11*0x15+0x3)
end
end)
end
x2gC:EditOpenButton({
Title=(Lm9[8][12]),
Icon="",
CornerRadius=UDim.new((0x96-0x96),(0x90-0x80)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x8f-0x8f),Color3.fromRGB(((200+0x24a)-0x24a),(0x14*0xb+0xf),(0x27*0x6+0x15))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0xc*0x7+0x6),(0x4b*0x2+0x14),(0x38*0x2+0x8f))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0xe*0x2+0x2),(0x180-0x112),((255+0x30c)-0x30c))),
ColorSequenceKeypoint.new((0x66-0x65),Color3.fromRGB((0x5*0x2+0x0),(0xd*0x2+0x4),((80+0x12c)-0x12c)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if(((67*1743+5)%37)>=0x25)then end
x2gC:Tag({
Title=(Lm9[8][13]),
Color=Color3.fromHex((Lm9[8][14]))
})
if Lm9[6](Lm9[10][4])~=1069262467 then error(0xc83b) end
x2gC:Tag({
Title=(Lm9[8][15]),
Color=Color3.fromHex((Lm9[8][16]))
})
x2gC:Tag({
Title=(Lm9[8][17])..os.date((Lm9[8][18])),
Color=Color3.fromHex((Lm9[8][19]))
})
local YA7=x2gC:Tab({
Title=(Lm9[8][20]),
Icon=(Lm9[8][21]),
})
if(((941*826+3)%43)==0x3)then end
YA7:Keybind({
Title=(Lm9[8][22]),
Desc=(Lm9[8][23]),
Value=(Lm9[8][24]),
Callback=function(_Nv3L)
x2gC:Toggle()
end,
})
YA7:Button({
Title=(Lm9[8][25]),
Desc=(Lm9[8][26]),
Callback=function()
local _P9aKf
_P9aKf=hookmetamethod(game:GetService((Lm9[8][27]))[(Lm9[8][28])].Mine,(Lm9[8][29]),function(self,...)
local _E1T={...}
if getnamecallmethod()==(Lm9[8][30])then
_E1T[((2+0x20e)-0x20e)]=(0x3-0x2)
end
return _P9aKf(self,unpack(_E1T))
end)
end
})
local beuvm=(((0x1-0x1)==0x2))
if Lm9[6](Lm9[10][5])~=2077355724 then error(0x5948) end
YA7:Toggle({
Title=(Lm9[8][31]),
Desc=(Lm9[8][32]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_HGjn8)
beuvm=_HGjn8
while beuvm and task.wait()do
for yFBOr,_e4f6V in pairs(workspace.Items:GetChildren())do
if _e4f6V then
local xd2xU={_e4f6V.Name}
game:GetService((Lm9[8][33])):FindFirstChild((Lm9[8][34])).CollectItem:FireServer(unpack(xd2xU))
end
end
end
end
})
local kMd=(((1+1)==0x1))
if(((1645*3173+5)%62)==0x11)then end
YA7:Toggle({
Title=(Lm9[8][35]),
Desc=(Lm9[8][36]),
Value=(((1+1)==0x1)),
Callback=function(sa6yq)
kMd=sa6yq
while kMd and task.wait()do
for exG,Dpvek in pairs(workspace:GetChildren())do
if Dpvek:IsA((Lm9[8][37]))and Dpvek:GetAttribute((Lm9[8][38]))==(Lm9[8][39])then
game.Players.LocalPlayer.Character:FindFirstChild((Lm9[8][40])).CFrame=Dpvek:FindFirstChild((Lm9[8][41])).CFrame
game:GetService((Lm9[8][42])).Ml.SellInventory:FireServer()
break
end
end
end
end
})
