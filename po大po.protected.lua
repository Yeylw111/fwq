--[[ This file is protected by ylw ]]
local lB={}
lB[1],lB[2],lB[3]=string.byte,string.char,table.concat
lB[4]=(function()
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
lB[6]=function(s)
local h=0
for i=1,#s do h=(h*131+lB[1](s,i))%0x100000000 end
return h%0x100000000
end
lB[5]={}
do local t="GebDzXRqcfWtVYAs" for i=1,#t do lB[5][lB[1](t,i)]=i-1 end end
lB[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=lB[2](lB[4](lB[5][lB[1](s,i*2-1)]*16+lB[5][lB[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=lB[2]((lB[5][lB[1](s,i*2-1)]*16+lB[5][lB[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=lB[4](lB[5][lB[1](s,i*2-1)]*16+lB[5][lB[1](s,i*2)],(k*j)%256) o[j]=lB[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=lB[2]((lB[5][lB[1](s,i*2-1)]*16+lB[5][lB[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=lB[2](lB[4](lB[5][lB[1](s,i*2-1)]*16+lB[5][lB[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=lB[5][lB[1](s,i*2-1)]*16+lB[5][lB[1](s,i*2)] o[j]=lB[2]((255-((e-(k+j*9)%256))%256)) end
end
return lB[3](o)
end
lB[8]={((lB[7]("WVWDRDWXccfbzczezXqqRYRWRDXG",(0xe1),2)) .. (lB[7]("teWeWffVfRcDctqqqAqfXsRtXqXV",(0xe1),2)) .. (lB[7]("qzRYRRWXfDffqARtDWqeRVXfeYXV",(0xe1),2)) .. (lB[7]("qbWsffcscVcczccXqeRfRsbXeVeq",(0xe1),2)) .. (lB[7]("tGWYWbXXcAcbqDqcDDRtXsXGXX",(0xe1),2))),((lB[7]("VcszsqVYfcfVtq",(0x77),1))),((lB[7]("eAeYezGR",(0x34),5))),((lB[7]("WRtcXWWAfVWb",(0xb7),4))),((lB[7]("YAsWVXYsARcWcX",(0x85),1))),((lB[7]("cDqGDzReRYXfXAzVzDGzsYGeDDbfbResGV",(0x9d),2)) .. (lB[7]("cRDVqXRGReXtefezGYGRzXDDDfeAGtYWee",(0x9d),2)) .. (lB[7]("qYRAqDbARtXXztzczzGzzebYbXbtAebbGX",(0x9d),2)) .. (lB[7]("qDqeRqRARzXsReXbzGDzDDbAbebRetYWeb",(0x9d),2)) .. (lB[7]("qtqtqRbYDebDeYeceGGYGqsVsGAsAtAbYX",(0x9d),2))),((lB[7]("tWRAfGcq",(0xc3),3))),((lB[7]("RRDVebefYsVqYcsD",(0xa6),3))),((lB[7]("VYsbsRAeVWARYsYqVAVD",(0x70),4))),((lB[7]("fzcqfVfWfzRRRRqfzqzb",(0xb4),1))),((lB[7]("fqsbGAGWWRDbzsYcWRRDtAfc",(0xbc),3))),((lB[7]("tXGtXtqbXfYVce",(0x45),3))),((lB[7]("GeDbAbVGet",(0x2e),2)) .. (lB[7]("DRseAqbeYq",(0x2e),2)) .. (lB[7]("GfGbbfsbAD",(0x2e),2)) .. (lB[7]("AVVWeV",(0x2e),2))),((lB[7]("fWqADcYcXADWfY",(0xaf),3))),((lB[7]("RYzsVRcbcAXVzG",(0xd),5))),((lB[7]("zfRqRbXYXcDYDc",(0xd5),4))),((lB[7]("qAXtYcAVfettYeqfVfVzXsWcqXzz",(0x21),6))),((lB[7]("ecYbYDGVtYtAADWc",(0x7c),2))),((lB[7]("WtGbzfYGYcseGt",(0x39),3))),((lB[7]("AGYRfRfGzRtDWf",(0x11),6))),((lB[7]("ztzqbYDcDb",(0x1b),1))),((lB[7]("DqzfXsescGcG",(0xc3),1)) .. (lB[7]("DXReRWebceWb",(0xc3),1)) .. (lB[7]("DqqqqYebcttb",(0xc3),1))),((lB[7]("XqXVXGzcXzbWbYbXeWbc",(0x72),6))),((lB[7]("XRqcqfzDzVeRDWDRGWGY",(0xf7),1))),((lB[7]("DqbWbVDR",(0x80),6)) .. (lB[7]("bsDfbAes",(0x80),6)) .. (lB[7]("bszqbYbD",(0x80),6)) .. (lB[7]("DVDfesef",(0x80),6)) .. (lB[7]("bD",(0x80),6))),((lB[7]("RsGfbqXYsYeRzAscGYDsAbAR",(0x74),4))),((lB[7]("tWtcWAXWfcVAVfYcDAzWccYAzWDcbA",(0xa0),3))),((lB[7]("eqDqbsbcbteYbXbf",(0x27),4))),((lB[7]("WcWG",(0x56),4))),((lB[7]("XzGDRRXVXVfV",(0xc2),3))),((lB[7]("qYtWDcGtRXbDsRXGstsADcYzGDbDVGttGs",(0x22),2)) .. (lB[7]("zebRqbzeGGXAefsqzReeAbDeAssRettGAe",(0x22),2)) .. (lB[7]("ttGVbWRzsqeszYsteRDqAYsebztqAcGY",(0x22),2))),((lB[7]("XRzWzWXsbbDzGVGc",(0x8),1))),((lB[7]("tVtqtbWY",(0x3f),4))),((lB[7]("tXAYYYReetDRzYDDzVDqRARb",(0x50),1))),((lB[7]("VDAGqRWcVXXtteWRzb",(0x20),6))),((lB[7]("ezGVezeYAGsWVWVW",(0x4a),1))),((lB[7]("DRDebVbq",(0xc5),4)))}
do
local ok3,b=pcall(function() return lB[1]("A",1)==65 and lB[2](66)=="B" and lB[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x3882) end
end
lB[10]={"3ab722a2daf0c1a09e4","c5c56803adec8","dd3414464fe1788","971fa7fa1bafc2b2ed982","66fd82a03dcb085300c0"}
if lB[6](lB[10][1])~=3284986316 or lB[6](lB[10][2])~=2545610278 or lB[6](lB[10][3])~=823288959 or lB[6](lB[10][4])~=3527292743 or lB[6](lB[10][5])~=1512648926 then error(0xaaa5) end
lB[11]=loadstring or load
local D5m=(lB[11])(game:HttpGet((lB[8][1])))()
local WTz=D5m:CreateWindow({
Title=(lB[8][2]),
Icon=(lB[8][3]),
Author=(lB[8][4]),
Folder=(lB[8][5]),
Background=(lB[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x39a-0x156),((460+0xc)-0xc)),
Transparency=(0.0+0x0),
Theme=(lB[8][7]),
SideBarWidth=((200+0x8f)-0x8f),
ScrollBarEnabled=((1<2)),
})
local wqDL=WTz.UIElements.Main
if lB[6](lB[10][1])~=3284986316 then error(0xcef1) end
if wqDL then
local FmQ=Instance.new((lB[8][8]))
FmQ.Name=(lB[8][9])
FmQ.Thickness=(1.5+0x1-0x1)
FmQ.Color=Color3.fromRGB((0x8*0x7+0x4),(0x31*0x2+0x34),(0x75*0x2+0x15))
FmQ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((446*1560+1)%39)>=0x27)then end
local xS82p=Instance.new((lB[8][10]))
if lB[6](lB[10][2])~=2545610278 then error(0x86e2) end
xS82p.Name=(lB[8][11])
if(((469*880+5)%79)==0x2e)then end
xS82p.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x1900-0x1838),(0x1171-0x1086),(0x22d-0x12e))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB(((120+0x301)-0x301),(0x325-0x267),(0x4fb-0x3fc))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0xd*0x3+0x1),(0x6*0x15+0x4),(0x6f9-0x5fa))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB(((20+0x1b6)-0x1b6),(0x1b*0x2+0x10),((200+0x22a)-0x22a))),
ColorSequenceKeypoint.new((0x1f7-0x1f6),Color3.fromRGB((0x16a-0x162),(0x5*0x2+0xa),(0xb*0x2+0x26)))
})
xS82p.Enabled=(((0x1+0x0)==0x1))
xS82p.Offset=Vector2.new((0x20a-0x20a),(0x0-0x0))
if lB[6](lB[10][3])~=823288959 then error(0x138b) end
FmQ.Parent=wqDL
xS82p.Parent=FmQ
if lB[6](lB[10][4])~=3527292743 then error(0x413c) end
task.spawn(function()
local fStD=(0xc8-0xa0)
while wqDL and wqDL.Parent do
task.wait((0.01+0x0))
xS82p.Rotation=(xS82p.Rotation+fStD*(0.1*1.0))%((360+0x46)-0x46)
end
end)
end
if lB[6](lB[10][5])~=1512648926 then error(0xa2eb) end
WTz:EditOpenButton({
Title=(lB[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x1a0-0x190)),
StrokeThickness=(0x4e-0x4c),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x19d-0x19d),Color3.fromRGB((0x173-0xab),(0x151d-0x1432),(0x55*0x2+0x55))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB(((90+0x2c2)-0x2c2),(0x17e8-0x173e),(0x11ee-0x10ef))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0xc*0x2+0x6),(0xb9a-0xb2c),(0x7*0x24+0x3))),
ColorSequenceKeypoint.new(((1+0x17c)-0x17c),Color3.fromRGB((0x46-0x3c),(0xf*0x2+0x0),(0xa*0x2+0x3c)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
WTz:Tag({
Title=(lB[8][13]),
Color=Color3.fromHex((lB[8][14]))
})
WTz:Tag({
Title=(lB[8][15]),
Color=Color3.fromHex((lB[8][16]))
})
WTz:Tag({
Title=(lB[8][17])..os.date((lB[8][18])),
Color=Color3.fromHex((lB[8][19]))
})
if(((1545*1299+3)%88)==0x3c)then end
local y48MQ=WTz:Tab({
Title=(lB[8][20]),
Icon=(lB[8][21]),
})
y48MQ:Keybind({
Title=(lB[8][22]),
Desc=(lB[8][23]),
Value=(lB[8][24]),
Callback=function(xTjZl)
WTz:Toggle()
end,
})
local SL0d7=game:GetService((lB[8][25]))
local _ySSmd=SL0d7.Packets.Packet.RemoteEvent
local lRp3=((0x0==0x1))
if(((757*3814+4)%89)>=0x59)then end
y48MQ:Toggle({
Title=(lB[8][26]),
Desc=(lB[8][27]),
Type=(lB[8][28]),
Default=(((1+1)==0x1)),
Callback=function(qHi)
lRp3=qHi
if qHi then
task.spawn(function()
while lRp3 do
_ySSmd:FireServer(buffer.fromstring((lB[8][29])))
task.wait((0.0001+0x0))
end
end)
end
end
})
if(((3472*2107+6)%71)==0x9)then end
local _VzW=(((1+1)==0x1))
if(((3149*3056+4)%23)>=0x17)then end
y48MQ:Toggle({
Title=(lB[8][30]),
Desc=(lB[8][31]),
Type=(lB[8][32]),
Default=(((0x1-0x1)==0x2)),
Callback=function(_mTGo)
_VzW=_mTGo
if _mTGo then
task.spawn(function()
while _VzW do
_ySSmd:FireServer(buffer.fromstring((lB[8][33])))
task.wait((1e-15+0x1-0x1))
end
end)
end
end
})
local _ftH=(((0x1-0x1)==0x2))
y48MQ:Toggle({
Title=(lB[8][34]),
Desc=(lB[8][35]),
Type=(lB[8][36]),
Default=((2<1)),
Callback=function(_pTQ)
_ftH=_pTQ
if _pTQ then
task.spawn(function()
while _ftH do
_ySSmd:FireServer(buffer.fromstring((lB[8][37])))
task.wait((0.5*1.0))
end
end)
end
end
})
