--[[ This file is protected by ylw ]]
local _C7X={}
_C7X[1],_C7X[2],_C7X[3]=string.byte,string.char,table.concat
_C7X[4]=(function()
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
_C7X[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_C7X[1](s,i))%0x100000000 end
return h%0x100000000
end
_C7X[5]={}
do local t="cAYGfqXsDtbezRWV" for i=1,#t do _C7X[5][_C7X[1](t,i)]=i-1 end end
_C7X[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_C7X[2](_C7X[4](_C7X[5][_C7X[1](s,i*2-1)]*16+_C7X[5][_C7X[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_C7X[2]((_C7X[5][_C7X[1](s,i*2-1)]*16+_C7X[5][_C7X[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_C7X[4](_C7X[5][_C7X[1](s,i*2-1)]*16+_C7X[5][_C7X[1](s,i*2)],(k*j)%256) o[j]=_C7X[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_C7X[2]((_C7X[5][_C7X[1](s,i*2-1)]*16+_C7X[5][_C7X[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_C7X[2](_C7X[4](_C7X[5][_C7X[1](s,i*2-1)]*16+_C7X[5][_C7X[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_C7X[5][_C7X[1](s,i*2-1)]*16+_C7X[5][_C7X[1](s,i*2)] o[j]=_C7X[2]((255-((e-(k+j*9)%256))%256)) end
end
return _C7X[3](o)
end
_C7X[8]={((_C7X[7]("XWXsqfqRftsRsefWAzAbVVeezqzX",(0xf9),1)) .. (_C7X[7]("sYseqqfVfVGfGAAGcRAfWXWAzszA",(0xf9),1)) .. (_C7X[7]("sYGRfGfYqsXDcRcfAsAsVVbftGtW",(0xf9),1)) .. (_C7X[7]("YtGWcVqVqVYAYsfWcXAWWtVARADc",(0xf9),1)) .. (_C7X[7]("XesYftfGAqYbGqcDccqqVzWRRX",(0xf9),1))),((_C7X[7]("qYGVVVGWGbYVcV",(0xbc),2))),((_C7X[7]("DWDRXfsX",(0xfc),5))),((_C7X[7]("VcRWWfDfRXeD",(0x4f),2))),((_C7X[7]("sqDeAesYttqzzA",(0x5),3))),((_C7X[7]("GRYzYVYWAYqWfDfqcbAtcsAWczAWqAWAWb",(0x29),5)) .. (_C7X[7]("GDsscYGeADcDAcqeqzfAqzAzAcARAcbRVs",(0x29),5)) .. (_C7X[7]("GfYVsfYzcfcYAffqcqAqAYAYcbqGAYWGWz",(0x29),5)) .. (_C7X[7]("GessGYGGcccGcYGqctAVcfADAqAGAWWXRb",(0x29),5)) .. (_C7X[7]("XfXVXYXDqAqAqWqYqtfqfcfffcqYcVWzWY",(0x29),5))),((_C7X[7]("WXWXzWbb",(0x5f),2))),((_C7X[7]("DWXeAfzcbezfXYbW",(0xfb),3))),((_C7X[7]("YzYeYDYfAVVscYceVezb",(0x81),2))),((_C7X[7]("GzYVAVAzAccXAcRWRtRW",(0x82),2))),((_C7X[7]("YGAsYDtRRWGGtqfetbcWYcqs",(0x73),3))),((_C7X[7]("bctzXVsqccsfqV",(0xdf),1))),((_C7X[7]("tVVDWcXbGqYb",(0x3b),5)) .. (_C7X[7]("tzRDRDXsYeGW",(0x3b),5)) .. (_C7X[7]("tVzfzsXqceYA",(0x3b),5))),((_C7X[7]("RRfRYRXGcsstst",(0xf1),1))),((_C7X[7]("ecsbXettXYYtDf",(0x98),2)) .. (_C7X[7]("sfbtqGXAtYfqGG",(0x98),2)) .. (_C7X[7]("DGqWbcGfGsDzGR",(0x98),2))),((_C7X[7]("bYzceeeXeAtXtA",(0x7c),4))),((_C7X[7]("WRccsGfVtbXcGbDYYYAsXzAGGXqs",(0x6b),2))),((_C7X[7]("GzfqGYcsfDcqcWfb",(0xb),5))),((_C7X[7]("RbzfzDfAfcfRft",(0xfb),5))),((_C7X[7]("XVDRDAXAXWsXsqXGqDqq",(0xde),4))),((_C7X[7]("AtAXcfWb",(0x91),2)) .. (_C7X[7]("YAcscYcA",(0x91),2)) .. (_C7X[7]("YAVtcGVR",(0x91),2)) .. (_C7X[7]("AfcsAAcs",(0x91),2)) .. (_C7X[7]("VR",(0x91),2))),((_C7X[7]("RGRDzcezeqefeWbYtbtfsbszXbsz",(0xc9),6))),((_C7X[7]("fDGDGfAzAcYz",(0x74),6)) .. (_C7X[7]("GRGVGYfXYcct",(0x74),6)) .. (_C7X[7]("GsGtYsGtARcD",(0x74),6)) .. (_C7X[7]("YtYAAe",(0x74),6))),((_C7X[7]("GtcGVAVGVqze",(0x5c),1)) .. (_C7X[7]("AbAGRfVqVzRb",(0x5c),1)) .. (_C7X[7]("cXADRXWcVbRD",(0x5c),1)) .. (_C7X[7]("cDAYWX",(0x5c),1))),((_C7X[7]("fbsGXsfXqfqsqfqffcft",(0xf8),4))),((_C7X[7]("RAVbWWzGRVWq",(0x71),4))),((_C7X[7]("GGAWYXAbAAcYWDVfVWWYRA",(0x73),2))),((_C7X[7]("tWXDXctDXGqRDfbz",(0x99),3))),((_C7X[7]("fVGRGDGRAGAVYzAsAfcXcbcqWt",(0x88),2))),((_C7X[7]("VbVDVcRzVq",(0x3a),6))),((_C7X[7]("zWzAeVbebcbz",(0xfe),6))),((_C7X[7]("AsAtAfWs",(0x52),1)) .. (_C7X[7]("GAcGAcWY",(0x52),1)) .. (_C7X[7]("cRcGAXVY",(0x52),1)) .. (_C7X[7]("cVcRceVY",(0x52),1))),((_C7X[7]("fsstfDqY",(0x2),1))),((_C7X[7]("WDWDeWzzRRYq",(0xb3),1))),((_C7X[7]("qWstsRstsG",(0x8),5))),((_C7X[7]("tbsGqDtY",(0xd7),3))),((_C7X[7]("GGfsfzfDGWGX",(0x18),4))),((_C7X[7]("YVAtYccDcDWzVXVfVGRG",(0x76),2))),((_C7X[7]("XqqzffYzGbfAYDcY",(0xb9),2))),((_C7X[7]("czYeYGYVYA",(0x9f),5))),((_C7X[7]("YVAVccAAARAtAcAD",(0x32),5))),((_C7X[7]("GfGtGbcX",(0xb7),2)) .. (_C7X[7]("GsGqGfYz",(0xb7),2)) .. (_C7X[7]("fsGeGfAc",(0xb7),2)) .. (_C7X[7]("fsGWYXcW",(0xb7),2))),((_C7X[7]("RYRYRtbcbcefDAtA",(0x8d),1))),((_C7X[7]("eXDzGRXAsGYf",(0x1),6))),((_C7X[7]("GzYtYtARYAAbcfce",(0x91),2))),((_C7X[7]("WGDGtfRDXbDfzsDYtAeXqXXV",(0xfd),4))),((_C7X[7]("zqGfcDXbXVqAtG",(0xcd),3)) .. (_C7X[7]("cGfcYDfWWtsYzf",(0xcd),3)) .. (_C7X[7]("AAXXqVDVARWfWX",(0xcd),3)) .. (_C7X[7]("zqbfbbXbtWtYqG",(0xcd),3)) .. (_C7X[7]("eezVGttcXq",(0xcd),3))),((_C7X[7]("bWDXXRXzsffDqRYq",(0xd9),1))),((_C7X[7]("VVczGcWGeRAVRVRRctbXefVf",(0x5),2))),((_C7X[7]("ffXADGGtXzeRAbAbAbeV",(0xd1),3)) .. (_C7X[7]("YYzscYAVeDbWGWcRWtDD",(0xd1),3)) .. (_C7X[7]("RfGbteGVYRWeYWRDVzYD",(0xd1),3)) .. (_C7X[7]("AcszADAXAsXcfecb",(0xd1),3))),((_C7X[7]("bXbfbGteDsDzDRqt",(0xa),2))),((_C7X[7]("YDRVcXDXXbfbVADXbWzVWYzY",(0xbc),3))),((_C7X[7]("eAbbeYebtzDqDWbf",(0xde),6))),((_C7X[7]("DsbteDbeDAeqbqbW",(0xe1),5))),((_C7X[7]("qYGAcYqXfDsX",(0x59),5))),((_C7X[7]("ebbfeX",(0x35),2))),((_C7X[7]("sbsYqWXGXfGc",(0xe1),2)) .. (_C7X[7]("sVsGXzfDqGqA",(0xe1),2)) .. (_C7X[7]("sAXDqcGD",(0xe1),2))),((_C7X[7]("fbXcqWscAtXXeeYAeWbYYDWX",(0xb8),3))),((_C7X[7]("bbRqWstfGeYc",(0x3f),1)) .. (_C7X[7]("bbzRRRtXcsGX",(0x3f),1)) .. (_C7X[7]("bbRcWXtqAzcf",(0x3f),1)) .. (_C7X[7]("btRbRGtXGcGq",(0x3f),1))),((_C7X[7]("XecqYGqt",(0x78),4)) .. (_C7X[7]("cRYXXAYD",(0x78),4)) .. (_C7X[7]("GcXYGYYf",(0x78),4)) .. (_C7X[7]("XbAYADqt",(0x78),4)) .. (_C7X[7]("AfGe",(0x78),4))),((_C7X[7]("DAqAXVtYGqsYsfAD",(0xf7),6)) .. (_C7X[7]("bsfVVzVcDzqsYfsA",(0xf7),6)) .. (_C7X[7]("qXDRbYGWscDbYcft",(0xf7),6)) .. (_C7X[7]("sGXAYRqefe",(0xf7),6))),((_C7X[7]("eqsqXWXsXsXGXXsX",(0x7d),5))),((_C7X[7]("bWRfzbDDVcYV",(0x39),1)) .. (_C7X[7]("bGRWWsDbzcYc",(0x39),1)) .. (_C7X[7]("bcVWzXDDWGYV",(0x39),1))),((_C7X[7]("cGGRVV",(0x1d),4))),((_C7X[7]("XfstAqfsXAVs",(0xd7),6))),((_C7X[7]("YzYzAz",(0x42),1))),((_C7X[7]("RReVtARezeWzbVVRVW",(0x19),5)) .. (_C7X[7]("RRDsezReRbRbbYRbzq",(0x19),5))),((_C7X[7]("GeqAsGGtqq",(0x68),5)) .. (_C7X[7]("seGcqYXYGb",(0x68),5)) .. (_C7X[7]("qzfcGVXzXe",(0x68),5)) .. (_C7X[7]("GqfVXV",(0x68),5))),((_C7X[7]("YYcYWtVcVczfRAbA",(0x5d),1)) .. (_C7X[7]("GDADWeWqzWzbzbeA",(0x5d),1))),((_C7X[7]("tfDesGqeXtscqsGA",(0xe8),2)))}
do
local ok3,b=pcall(function() return _C7X[1]("A",1)==65 and _C7X[2](66)=="B" and _C7X[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc3d6) end
end
_C7X[10]={"e845b90c530a490b3","daccbbc1507e4282","dceeacd1c25e072604b702b90cf","6890854bbabe0c5"}
if _C7X[6](_C7X[10][1])~=2714860343 or _C7X[6](_C7X[10][2])~=3367182220 or _C7X[6](_C7X[10][3])~=1627791077 or _C7X[6](_C7X[10][4])~=1843358244 then error(0x11e5) end
_C7X[11]=loadstring or load
local _vYxJk=(_C7X[11])(game:HttpGet((_C7X[8][1])))()
local b2Ah=_vYxJk:CreateWindow({
Title=(_C7X[8][2]),
Icon=(_C7X[8][3]),
Author=(_C7X[8][4]),
Folder=(_C7X[8][5]),
Background=(_C7X[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x87*0x2+0x136),(0x2058-0x1e8c)),
Transparency=(0.0+0x0),
Theme=(_C7X[8][7]),
SideBarWidth=(0x1b*0x2+0x92),
ScrollBarEnabled=((not(0x1==0x0))),
})
if(((1164*2938+2)%94)==0x4e)then end
local _kRtE=b2Ah.UIElements.Main
if _kRtE then
local Nohl=Instance.new((_C7X[8][8]))
Nohl.Name=(_C7X[8][9])
Nohl.Thickness=(1.5+0x0)
if _C7X[6](_C7X[10][1])~=2714860343 then error(0xd4ed) end
Nohl.Color=Color3.fromRGB(((60+0x14d)-0x14d),(0x258-0x1c2),(0x14*0xc+0xf))
if _C7X[6](_C7X[10][2])~=3367182220 then error(0xcf4e) end
Nohl.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((245*3887+6)%77)==0x3a)then end
local W8IY=Instance.new((_C7X[8][10]))
if _C7X[6](_C7X[10][3])~=1627791077 then error(0x2752) end
W8IY.Name=(_C7X[8][11])
W8IY.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xd7-0xd7),Color3.fromRGB((0x21*0x6+0x2),(0x6b*0x2+0x15),(0x6c*0x2+0x27))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB(((120+0x94)-0x94),(0xe1a-0xd5c),(0x1b4-0xb5))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x78-0x50),((130+0xa8)-0xa8),(0x1ce3-0x1be4))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x10*0x1+0x4),(0xa6-0x60),(0xe*0xe+0x4))),
ColorSequenceKeypoint.new((0x22-0x21),Color3.fromRGB((0x138-0x130),(0x320-0x30c),(0x4d-0x11)))
})
W8IY.Enabled=((1<2))
if _C7X[6](_C7X[10][4])~=1843358244 then error(0x1070) end
W8IY.Offset=Vector2.new((0xf-0xf),(0x0-0x0))
Nohl.Parent=_kRtE
if(((1757*2201+4)%11)>=0xb)then end
W8IY.Parent=Nohl
if _C7X[6](_C7X[10][1])~=2714860343 then error(0x94e2) end
task.spawn(function()
local UR4oQ=(0x1d*0x1+0xb)
while _kRtE and _kRtE.Parent do
task.wait((0.01*1.0))
W8IY.Rotation=(W8IY.Rotation+UR4oQ*(0.1*1.0))%(0x21*0xa+0x1e)
end
end)
end
b2Ah:EditOpenButton({
Title=(_C7X[8][12]),
Icon="",
CornerRadius=UDim.new((0x249-0x249),(0x4*0x4+0x0)),
StrokeThickness=(0x3b-0x39),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x384-0x384),Color3.fromRGB((0x708-0x640),(0x16*0xa+0xf),(0x2d2-0x1d3))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x2d0-0x276),(0x323-0x279),(0x2f0-0x1f1))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x2ee-0x2d0),((110+0x342)-0x342),(0x64*0x2+0x37))),
ColorSequenceKeypoint.new(((1+0x34e)-0x34e),Color3.fromRGB(((10+0x2a4)-0x2a4),(0x12*0x1+0xc),(0x266-0x216)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if(((1353*3829+3)%92)==0x4b)then end
b2Ah:Tag({
Title=(_C7X[8][13]),
Color=Color3.fromHex((_C7X[8][14]))
})
b2Ah:Tag({
Title=(_C7X[8][15]),
Color=Color3.fromHex((_C7X[8][16]))
})
b2Ah:Tag({
Title=(_C7X[8][17])..os.date((_C7X[8][18])),
Color=Color3.fromHex((_C7X[8][19]))
})
local _LEiL=game.Players.LocalPlayer
local _NOMP=game:GetService((_C7X[8][20]))
if _C7X[6](_C7X[10][2])~=3367182220 then error(0xe777) end
local eDO=game:GetService((_C7X[8][21]))
local _tvM,OGWU,tVnoo,TXAMk
pcall(function()
local h8Z=eDO:WaitForChild((_C7X[8][22]))
_tvM=h8Z:WaitForChild((_C7X[8][23]))
OGWU=h8Z:WaitForChild((_C7X[8][24]))
tVnoo=eDO:WaitForChild((_C7X[8][25])):WaitForChild((_C7X[8][26]))
TXAMk=eDO:WaitForChild((_C7X[8][27])):WaitForChild((_C7X[8][28]))
end)
if _C7X[6](_C7X[10][3])~=1627791077 then error(0x26d1) end
local function onTHY()
if(((1407*2751+3)%83)==0x36)then end
local CpNg={}
local KHcY=workspace:FindFirstChild((_C7X[8][29]))
if(((2050*2227+4)%94)==0x2b)then end
if not KHcY then return CpNg end
if _C7X[6](_C7X[10][4])~=1843358244 then error(0xbf6d) end
for Ufy,surJ in ipairs(KHcY:GetChildren())do
if surJ:IsA((_C7X[8][30]))and string.find(surJ.Name,(_C7X[8][31]))then
local fhDY=surJ:FindFirstChild((_C7X[8][32]))or surJ:FindFirstChild((_C7X[8][33]))or surJ.PrimaryPart
if(((923*3328+2)%51)>=0x33)then end
if fhDY then
local Ny7=string.match(surJ.Name,(_C7X[8][34]))
if(((2656*3755+4)%68)>=0x44)then end
table.insert(CpNg,{
position=fhDY.Position,
id=Ny7 and tonumber(Ny7)or(0x1e8-0x1e8)
})
end
end
end
if _C7X[6](_C7X[10][1])~=2714860343 then error(0xf40d) end
return CpNg
end
if(((763*814+2)%61)>=0x3d)then end
local function h7KCm()
local dJEJ=workspace:FindFirstChild(_LEiL.Name)
if dJEJ then
for _nayH,_U8URG in ipairs(dJEJ:GetChildren())do
if _U8URG:IsA((_C7X[8][35]))or _U8URG:IsA((_C7X[8][36]))then return _U8URG.Name end
end
end
return(_C7X[8][37])
end
if _C7X[6](_C7X[10][2])~=3367182220 then error(0xd22d) end
local function _Cz4(bii)
if(((1109*2117+5)%19)==0x5)then end
local _gF7=workspace:FindFirstChild((_C7X[8][38]))
if not _gF7 then return nil end
if _C7X[6](_C7X[10][3])~=1627791077 then error(0x1ca7) end
local aYfmb,T3G4F=nil,math.huge
for dN4lf,jPpd in ipairs(_gF7:GetChildren())do
local _F6t=(jPpd:IsA((_C7X[8][39]))and jPpd.Position)or(jPpd:IsA((_C7X[8][40]))and jPpd:GetPivot().Position)
if _C7X[6](_C7X[10][4])~=1843358244 then error(0x30ac) end
if _F6t then
local ESPwL=(_F6t-bii).Magnitude
if _C7X[6](_C7X[10][1])~=2714860343 then error(0x2b50) end
if ESPwL<T3G4F then
T3G4F=ESPwL
aYfmb=jPpd
end
end
end
if _C7X[6](_C7X[10][2])~=3367182220 then error(0x9378) end
return aYfmb
end
local UOTe=nil
local function c1o(_Mdnq)
if UOTe then UOTe:Disconnect()end
if(((2445*1193+3)%39)==0xf)then end
local _Xk09a=_LEiL.Character
if(((3582*255+4)%35)==0x4)then end
if not _Xk09a then return end
local _hQQ5F=_Xk09a:FindFirstChildOfClass((_C7X[8][41]))
if _hQQ5F then
_hQQ5F.PlatformStand=((not(0x1==0x0)))
_hQQ5F.AutoRotate=(((1+1)==0x1))
end
UOTe=_NOMP.Heartbeat:Connect(function()
local oUW=_Xk09a:FindFirstChild((_C7X[8][42]))
if oUW then oUW.CFrame=_Mdnq end
if _hQQ5F then
_hQQ5F.WalkSpeed=((0+0x2f0)-0x2f0)
_hQQ5F.JumpPower=(0x339-0x339)
end
end)
end
if(((803*3824+3)%16)>=0x10)then end
local function _C6ku()
if UOTe then UOTe:Disconnect();UOTe=nil end
if(((1741*2216+1)%21)>=0x15)then end
local j73=_LEiL.Character
if j73 then
local _sQu8k=j73:FindFirstChildOfClass((_C7X[8][43]))
if(((1203*3757+3)%74)>=0x4a)then end
if _sQu8k then
_sQu8k.PlatformStand=((0x0==0x1))
_sQu8k.AutoRotate=(((2-1)==0x1))
if _C7X[6](_C7X[10][3])~=1627791077 then error(0xf723) end
_sQu8k.WalkSpeed=speedEnabled and currentSpeed or(0x1f9-0x1e9)
if _C7X[6](_C7X[10][4])~=1843358244 then error(0xec7a) end
_sQu8k.JumpPower=(0x27a-0x248)
end
end
end
local pzc5u=b2Ah:Tab({
Title=(_C7X[8][44]),
Icon=(_C7X[8][45]),
})
local _v7xMt=(((1+1)==0x1))
local XigUd=(0x4*0x2+0x8)
pzc5u:Toggle({
Title=(_C7X[8][46]),
Desc=(_C7X[8][47]),
Value=((0x0==0x1)),
Callback=function(_DrWs)
_v7xMt=_DrWs
local _f3P=_LEiL.Character and _LEiL.Character:FindFirstChild((_C7X[8][48]))
if _f3P then _f3P.WalkSpeed=_DrWs and XigUd or(0x270-0x260)end
end
})
pzc5u:Slider({
Title=(_C7X[8][49]),
Desc=(_C7X[8][50]),
Step=(0x11-0x10),
Value={
Min=((16+0x225)-0x225),
Max=(0x18*0x6+0x6),
Default=(0xb*0x4+0x6),
},
Callback=function(_Mw63u)
XigUd=_Mw63u
local uOv=_LEiL.Character and _LEiL.Character:FindFirstChild((_C7X[8][51]))
if _v7xMt and uOv then uOv.WalkSpeed=_Mw63u end
end
})
if _C7X[6](_C7X[10][1])~=2714860343 then error(0xe3ac) end
local _vmYf=((not(0x0==0x0)))
local _DJ0y=nil
pzc5u:Toggle({
Title=(_C7X[8][52]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_LiDr)
_vmYf=_LiDr
if _DJ0y then task.cancel(_DJ0y)end
if _LiDr then
_DJ0y=task.spawn(function()
while _vmYf do
if _LEiL.Character then
for og6,_g6me in ipairs(_LEiL.Character:GetDescendants())do
if _g6me:IsA((_C7X[8][53]))then _g6me.CanCollide=((not(0x0==0x0)))end
end
end
task.wait()
end
end)
else
if _LEiL.Character then
for _d2K,_HNFKm in ipairs(_LEiL.Character:GetDescendants())do
if _HNFKm:IsA((_C7X[8][54]))then _HNFKm.CanCollide=((0x0==0x0))end
end
end
end
end
})
if(((1427*217+3)%37)==0xa)then end
local yrjVX=b2Ah:Tab({
Title=(_C7X[8][55]),
Icon=(_C7X[8][56]),
})
local YYW=(((0x1-0x1)==0x2))
if(((2019*3162+5)%12)>=0xc)then end
local HNs=nil
if(((3025*756+4)%27)==0x8)then end
local function dEtK()
while YYW do
local _bFBkN=_LEiL.Character
if _C7X[6](_C7X[10][2])~=3367182220 then error(0xc715) end
local KJF3=_bFBkN and _bFBkN:FindFirstChild((_C7X[8][57]))
if _C7X[6](_C7X[10][3])~=1627791077 then error(0x251c) end
if KJF3 then
local imW=onTHY()
local _sUZxm=h7KCm()
for _lV11e,_q1Xcv in ipairs(imW)do
if not YYW then break end
if _C7X[6](_C7X[10][4])~=1843358244 then error(0x48a2) end
pcall(function()tVnoo:FireServer(_sUZxm,_q1Xcv.id,_q1Xcv.position)end)
task.wait((0.02*1.0))
end
end
task.wait((0.05+0x1-0x1))
end
end
if _C7X[6](_C7X[10][1])~=2714860343 then error(0x5ce9) end
yrjVX:Toggle({
Title=(_C7X[8][58]),
Desc=(_C7X[8][59]),
Value=((0x0==0x1)),
Callback=function(sqwb)
YYW=sqwb
if HNs then task.cancel(HNs)end
if sqwb then HNs=task.spawn(dEtK)end
end
})
local hK2sY=((0x0==0x1))
if _C7X[6](_C7X[10][2])~=3367182220 then error(0x9770) end
local _Lvi=nil
if(((3479*4034+5)%88)>=0x58)then end
local nLOM3=(0x2b3-0x2b3)
if(((1825*2818+2)%64)==0x3b)then end
yrjVX:Toggle({
Title=(_C7X[8][60]),
Desc=(_C7X[8][61]),
Value=((not(0x0==0x0))),
Callback=function(ezx)
hK2sY=ezx
if _Lvi then task.cancel(_Lvi)end
if ezx then
_Lvi=task.spawn(function()
while hK2sY do
local wPiF3=_LEiL.Character and _LEiL.Character:FindFirstChild((_C7X[8][62]))
if wPiF3 and wPiF3.Health<(0x3*0xa+0x0)and tick()-nLOM3>=(0x3e-0x3c)then
nLOM3=tick()
if _tvM then pcall(function()_tvM:FireServer()end)end
end
task.wait((0.5+0x0))
end
end)
end
end
})
if(((3324*713+4)%27)>=0x1b)then end
local _XwVa=(((0x1-0x1)==0x2))
local Gt3R=nil
local tBFu={(((0x1-0x1)==0x2)),((0x0==0x1)),((2<1))}
if(((2958*2677+6)%86)==0x29)then end
local _WQ3={(0x27*0x3+0x21),((750+0x1e3)-0x1e3),(0xf424-0xea60)}
if(((4067*3191+6)%83)==0x42)then end
yrjVX:Toggle({
Title=(_C7X[8][63]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(rtX5)
_XwVa=rtX5
if rtX5 then
tBFu={((0x0==0x1)),((not(0x0==0x0))),((not(0x0==0x0)))}
Gt3R=task.spawn(function()
while _XwVa do
local gkrLF,Nwk23=pcall(function()return _LEiL.PlayerGui.MainGui.ControlPanel2.NextUpgrade.TextLabel.Text end)
if gkrLF and Nwk23 then
local Kj3K6=tonumber(Nwk23:match((_C7X[8][64])))or((0+0x1b)-0x1b)
for _m4Lf,IN6J5 in ipairs(_WQ3)do
if not tBFu[_m4Lf]and Kj3K6>IN6J5 then
if OGWU then pcall(function()OGWU:FireServer()end)end
tBFu[_m4Lf]=((1<2))
end
end
end
task.wait((0x2a8-0x2a7))
end
end)
elseif Gt3R then
task.cancel(Gt3R)
end
end
})
local HeJ=b2Ah:Tab({
Title=(_C7X[8][65]),
Icon=(_C7X[8][66]),
})
if _C7X[6](_C7X[10][3])~=1627791077 then error(0x332a) end
local JtT3A=((0x0==0x1))
if _C7X[6](_C7X[10][4])~=1843358244 then error(0x8f46) end
local mLQA=nil
if(((2062*2236+5)%37)==0x6)then end
HeJ:Toggle({
Title=(_C7X[8][67]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(dcffH)
JtT3A=dcffH
if mLQA then task.cancel(mLQA)end
if dcffH then
mLQA=task.spawn(function()
while JtT3A do
if TXAMk then pcall(function()TXAMk:FireServer(((0x0==0x0)))end)end
task.wait((0x4*0x1+0x1))
end
end)
end
end
})
if _C7X[6](_C7X[10][1])~=2714860343 then error(0x1c59) end
local pGm=((0x0==0x1))
if _C7X[6](_C7X[10][2])~=3367182220 then error(0x49af) end
local ruL=nil
HeJ:Toggle({
Title=(_C7X[8][68]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_YuDaq)
pGm=_YuDaq
if ruL then task.cancel(ruL)end
if _YuDaq then
ruL=task.spawn(function()
while pGm do
task.wait((0x223-0x222))
local _d3d0z=_LEiL.Character and _LEiL.Character:FindFirstChild((_C7X[8][69]))
if _d3d0z then
local SHf=_Cz4(_d3d0z.Position)
if SHf then
local _tfQ=SHf:IsA((_C7X[8][70]))and SHf.Position or SHf:GetPivot().Position
local exSAx=_d3d0z.CFrame
_d3d0z.CFrame=CFrame.new(_tfQ)+Vector3.new((0x137-0x137),((3+0x86)-0x86),(0x4c-0x4c))
task.wait((0.3+0x1-0x1))
_d3d0z.CFrame=exSAx
task.wait((0x343-0x341))
end
end
end
end)
end
end
})
