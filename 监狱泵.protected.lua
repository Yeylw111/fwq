--[[ This file is protected by ylw ]]
local _RgQ={}
_RgQ[1],_RgQ[2],_RgQ[3]=string.byte,string.char,table.concat
_RgQ[4]=(function()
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
_RgQ[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_RgQ[1](s,i))%0x100000000 end
return h%0x100000000
end
_RgQ[5]={}
do local t="qszWRXfbDGtecVYA" for i=1,#t do _RgQ[5][_RgQ[1](t,i)]=i-1 end end
_RgQ[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_RgQ[2](_RgQ[4](_RgQ[5][_RgQ[1](s,i*2-1)]*16+_RgQ[5][_RgQ[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_RgQ[2]((_RgQ[5][_RgQ[1](s,i*2-1)]*16+_RgQ[5][_RgQ[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_RgQ[4](_RgQ[5][_RgQ[1](s,i*2-1)]*16+_RgQ[5][_RgQ[1](s,i*2)],(k*j)%256) o[j]=_RgQ[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_RgQ[2]((_RgQ[5][_RgQ[1](s,i*2-1)]*16+_RgQ[5][_RgQ[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_RgQ[2](_RgQ[4](_RgQ[5][_RgQ[1](s,i*2-1)]*16+_RgQ[5][_RgQ[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_RgQ[5][_RgQ[1](s,i*2-1)]*16+_RgQ[5][_RgQ[1](s,i*2)] o[j]=_RgQ[2]((255-((e-(k+j*9)%256))%256)) end
end
return _RgQ[3](o)
end
_RgQ[8]={((_RgQ[7]("DXXRDeDfbWWbbffGXGfsXRRYWeRWzAWfWssbzWqAsRqzAGeGAeVYYDGYGbGecVcWcqeGtf",(0x37),2)) .. (_RgQ[7]("GGGfDeWYbbfeXcfsscXRRDWGWYAGWfzqsfsWqAcAqcADAqAftctWGYGGGzDecteDeYtW",(0x37),2))),((_RgQ[7]("qDqeWeYcYqVeYe",(0x2f),6))),((_RgQ[7]("VqVecYVc",(0x51),5))),((_RgQ[7]("eYtcezXztRDf",(0x1d),2))),((_RgQ[7]("tGtcVcDVDsbcDc",(0xd0),6))),((_RgQ[7]("bDbAbtbsfAWszsscRARcXzRsRGWsADzDzA",(0xeb),4)) .. (_RgQ[7]("bVWtXAffbXfWfGsYsGsRqVRWWVWqWGARWz",(0xeb),4)) .. (_RgQ[7]("bsDzWXbWfsXVfXscXqRDWAWVRbAYWbzfzG",(0xeb),4)) .. (_RgQ[7]("bYWtfAfYXVXYXbRcRcXzXXRbRqWYzezGsA",(0xeb),4)) .. (_RgQ[7]("RsRzWAWbzczczezXscsDssqeqVAVWtWWzb",(0xeb),4))),((_RgQ[7]("RcWcRRXD",(0x94),6))),((_RgQ[7]("WczVzqsRqGzszzqV",(0x5a),6))),((_RgQ[7]("tAGcDfGWttDDDVfVfYfV",(0x75),5))),((_RgQ[7]("qWfcDfDqsteRcAXtYqYA",(0xba),3))),((_RgQ[7]("YbVtctcbeeeseeDGtqtGGGfD",(0x1f),2))),((_RgQ[7]("XXbGbfRRqXbsRY",(0x8b),5))),((_RgQ[7]("zezsXesssDRGAGVbWz",(0x45),2)) .. (_RgQ[7]("zVqeXVzbzqRbsqqsWs",(0x45),2))),((_RgQ[7]("AeqXYVAbVAYGeA",(0x95),2))),((_RgQ[7]("qqfAGqYGGqGGVWAsAt",(0xda),1))),((_RgQ[7]("tWRWDRYRRRtRXz",(0x60),3))),((_RgQ[7]("fWRqeVVsbftqefXYtYtGRRDVXtzG",(0x6),6))),((_RgQ[7]("sDRbsfqGRcqbAtWR",(0x8),4))),((_RgQ[7]("tetbtqGbDRbYfz",(0x38),2))),((_RgQ[7]("ebDfDcDGGfDRDt",(0x72),5))),((_RgQ[7]("WqzDzcqAsYqtsV",(0x65),6))),((_RgQ[7]("tzGfXtAAGWYfVeXYzs",(0x54),3))),((_RgQ[7]("YWVeVzVqcAVbtAtW",(0xd6),5))),((_RgQ[7]("sszAsVbVsVteWeVDqt",(0xf),3))),((_RgQ[7]("tGGYczzGGYcX",(0xab),3))),((_RgQ[7]("XVXzRARD",(0xad),6)) .. (_RgQ[7]("fsXbGsXq",(0xad),6)) .. (_RgQ[7]("feXWXqRc",(0xad),6)) .. (_RgQ[7]("fRfRGsRW",(0xad),6)) .. (_RgQ[7]("XcXeRc",(0xad),6))),((_RgQ[7]("WsRWDGWAWVRtRDzecA",(0xb1),3)) .. (_RgQ[7]("qWbqDGXAVAetzDWtYA",(0xb1),3))),((_RgQ[7]("WGqbsfscqWzGsXYGYXAz",(0xb4),5))),((_RgQ[7]("DebDYfRRzszsWYbcctDe",(0xae),3))),((_RgQ[7]("YtYzzeVfeAsfVstcqqeYGRYY",(0xff),2))),((_RgQ[7]("bbeAqcAffsGVXRssctcXWzte",(0x25),3))),((_RgQ[7]("AfAXeXYDAtGD",(0x77),6))),((_RgQ[7]("VbezRYstWbsWfYze",(0x1c),3))),((_RgQ[7]("tWteRbGqXVzVbDffqVRVRVAX",(0xd3),6))),((_RgQ[7]("fWRzXfzDzf",(0x13),1)) .. (_RgQ[7]("fWRzRDWXWs",(0x13),1)) .. (_RgQ[7]("RWXGXWzDWt",(0x13),1)) .. (_RgQ[7]("fXReXczzWb",(0x13),1)) .. (_RgQ[7]("XR",(0x13),1))),((_RgQ[7]("zVqGsAqf",(0xb3),5)) .. (_RgQ[7]("qszWqGWR",(0xb3),5)) .. (_RgQ[7]("qqqGqWsf",(0xb3),5)) .. (_RgQ[7]("zcqtqGsb",(0xb3),5)) .. (_RgQ[7]("qtsD",(0xb3),5)))}
do
local ok3,b=pcall(function() return _RgQ[1]("A",1)==65 and _RgQ[2](66)=="B" and _RgQ[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x5ec3) end
end
_RgQ[10]={"91e0457ee7da8b94900f61f02d","bb24397d691bd59","39d9af2d1902fdac0","7f12d61ce37f439"}
if _RgQ[6](_RgQ[10][1])~=2951550330 or _RgQ[6](_RgQ[10][2])~=2078684115 or _RgQ[6](_RgQ[10][3])~=1847098756 or _RgQ[6](_RgQ[10][4])~=1061282053 then error(0x6447) end
_RgQ[11]=loadstring or load
local nAS5=(_RgQ[11])(game:HttpGet((_RgQ[8][1])))()
local _xNJ=nAS5:CreateWindow({
Title=(_RgQ[8][2]),
Icon=(_RgQ[8][3]),
Author=(_RgQ[8][4]),
Folder=(_RgQ[8][5]),
Background=(_RgQ[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x25*0xf+0x19),((460+0x3b)-0x3b)),
Transparency=(0.0+0x1-0x1),
Theme=(_RgQ[8][7]),
SideBarWidth=(0x10f-0x47),
ScrollBarEnabled=((1<2)),
})
if(((3762*244+1)%43)==0x11)then end
local _bGdek=_xNJ.UIElements.Main
if _RgQ[6](_RgQ[10][1])~=2951550330 then error(0xd750) end
if _bGdek then
local wexqn=Instance.new((_RgQ[8][8]))
if(((57*354+3)%44)==0x11)then end
wexqn.Name=(_RgQ[8][9])
wexqn.Thickness=(1.5+0x1-0x1)
if _RgQ[6](_RgQ[10][2])~=2078684115 then error(0xe0bf) end
wexqn.Color=Color3.fromRGB((0x25*0x1+0x17),(0xf4-0x5e),(0x24*0x7+0x3))
if _RgQ[6](_RgQ[10][3])~=1847098756 then error(0x6580) end
wexqn.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local ues=Instance.new((_RgQ[8][10]))
if(((436*3022+5)%44)==0x1c)then end
ues.Name=(_RgQ[8][11])
if _RgQ[6](_RgQ[10][4])~=1061282053 then error(0x48c6) end
ues.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x337-0x337),Color3.fromRGB((0xb*0x12+0x2),(0x2e*0x2+0x8f),(0x29*0x2+0xad))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0xb40-0xac8),(0x1a*0x7+0x8),(0x75*0x2+0x15))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x2bd-0x295),((130+0x37a)-0x37a),(0x12ed-0x11ee))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x4*0x2+0xc),(0x5*0x2+0x3c),(0x1770-0x16a8))),
ColorSequenceKeypoint.new((0x293-0x292),Color3.fromRGB((0x8*0x1+0x0),((20+0x1cc)-0x1cc),((60+0x109)-0x109)))
})
ues.Enabled=(((0x1+0x0)==0x1))
if _RgQ[6](_RgQ[10][1])~=2951550330 then error(0x3e25) end
ues.Offset=Vector2.new((0x266-0x266),(0x242-0x242))
wexqn.Parent=_bGdek
ues.Parent=wexqn
task.spawn(function()
local yUzK5=((40+0x315)-0x315)
while _bGdek and _bGdek.Parent do
task.wait((0.01+0x0))
ues.Rotation=(ues.Rotation+yUzK5*(0.1+0x0))%(0x2328-0x21c0)
end
end)
end
_xNJ:EditOpenButton({
Title=(_RgQ[8][12]),
Icon="",
CornerRadius=UDim.new((0x36d-0x36d),(0x4*0x2+0x8)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x1b2)-0x1b2),Color3.fromRGB((0xa*0x14+0x0),(0x19b4-0x18c9),(0x41e-0x31f))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x16*0x2+0x2e),((170+0x238)-0x238),(0x3*0x55+0x0))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x1fe-0x1e0),(0x8a-0x1c),(0x1ce3-0x1be4))),
ColorSequenceKeypoint.new((0x14-0x13),Color3.fromRGB((0x15e-0x154),(0x2bd-0x29f),((80+0x1a2)-0x1a2)))
}),
Draggable=(((2-1)==0x1)),
})
if _RgQ[6](_RgQ[10][2])~=2078684115 then error(0x8108) end
_xNJ:Tag({
Title=(_RgQ[8][13]),
Color=Color3.fromHex((_RgQ[8][14]))
})
_xNJ:Tag({
Title=(_RgQ[8][15]),
Color=Color3.fromHex((_RgQ[8][16]))
})
if _RgQ[6](_RgQ[10][3])~=1847098756 then error(0xdc13) end
_xNJ:Tag({
Title=(_RgQ[8][17])..os.date((_RgQ[8][18])),
Color=Color3.fromHex((_RgQ[8][19]))
})
repeat task.wait()until game:IsLoaded()
repeat task.wait()until game:GetService((_RgQ[8][20])).LocalPlayer
local TJDYJ=game:GetService((_RgQ[8][21]))
local nOzki=game:GetService((_RgQ[8][22]))
if(((1775*3567+6)%77)==0x14)then end
local a19hw=game:GetService((_RgQ[8][23]))
local Ilh=TJDYJ.LocalPlayer
if _RgQ[6](_RgQ[10][4])~=1061282053 then error(0xcbf6) end
local _IqIp=Ilh:WaitForChild((_RgQ[8][24]))
if _RgQ[6](_RgQ[10][1])~=2951550330 then error(0xfead) end
local _JcN1:ImageButton=_IqIp.FightUI.PrisonFight.BG.TapButton
local _Lqdj=require(nOzki.Src.WorkoutHandler)
if(((475*650+2)%46)>=0x2e)then end
local MvU=require(nOzki.Src.Modules.COOPFightHandler)
local CL3T0=Ilh
getgenv().AT_Config=getgenv().AT_Config or{
TransparencyEnabled=(((0x1-0x1)==0x2)),
}
if(((1864*1918+5)%69)>=0x45)then end
if getgenv().TransparencyEnabled==nil then
getgenv().TransparencyEnabled=getgenv().AT_Config.TransparencyEnabled
end
local _eH3Tt={}
if _RgQ[6](_RgQ[10][2])~=2078684115 then error(0x3706) end
local gbM=_Lqdj.GetPlayerStamina
local AldDo=_Lqdj.ReachedZeroStamina
if _RgQ[6](_RgQ[10][3])~=1847098756 then error(0x5f40) end
local DHs={
Clicking={
Fight=((1<2)),
Workout=(((0x1+0x0)==0x1)),
},
InfiniteStamina=(((0x1+0x0)==0x1)),
}
if(((3620*1976+6)%21)>=0x15)then end
local WrYh=_xNJ:Tab({Title=(_RgQ[8][25]),Icon=(_RgQ[8][26])})
WrYh:Keybind({
Title=(_RgQ[8][27]),
Desc=(_RgQ[8][28]),
Value=(_RgQ[8][29]),
Callback=function(mSR)
_xNJ:Toggle()
end,
})
WrYh:Toggle({
Title=(_RgQ[8][30]),
Default=((0x0==0x0)),
Callback=function(XJhbV)
DHs.Clicking.Fight=XJhbV
end,
})
WrYh:Toggle({
Title=(_RgQ[8][31]),
Default=((not(0x1==0x0))),
Callback=function(_RaeEa)
DHs.Clicking.Workout=_RaeEa
end,
})
local gGZSO=_xNJ:Tab({Title=(_RgQ[8][32]),Icon=(_RgQ[8][33])})
local function esCFl()
if _RgQ[6](_RgQ[10][4])~=1061282053 then error(0x5f2a) end
pcall(function()
hookfunction(_Lqdj.ReachedZeroStamina,function(...)
return nil
end)
end)
end
if(((146*1648+6)%64)>=0x40)then end
gGZSO:Toggle({
Title=(_RgQ[8][34]),
Default=((not(0x1==0x0))),
Callback=function(B4uPG)
DHs.InfiniteStamina=B4uPG
if B4uPG then
esCFl()
_Lqdj.GetPlayerStamina=function()
return _Lqdj.getMaxStamina(CL3T0)
end
else
pcall(function()
hookfunction(_Lqdj.ReachedZeroStamina,AldDo)
end)
_Lqdj.GetPlayerStamina=gbM
end
end,
})
if DHs.InfiniteStamina then
esCFl()
_Lqdj.GetPlayerStamina=function()
if(((201*742+4)%89)==0x3d)then end
return _Lqdj.getMaxStamina(CL3T0)
end
end
if _RgQ[6](_RgQ[10][1])~=2951550330 then error(0xe434) end
task.spawn(function()
while task.wait((0.1+0x1-0x1))do
if DHs.Clicking.Workout then
if _Lqdj.IsWorkingOut(CL3T0)then
_Lqdj.UseStamina(CL3T0)
end
end
if DHs.Clicking.Fight then
if _JcN1 and _JcN1.Visible then
MvU.PlayerClicked(CL3T0)
end
end
end
end)
task.spawn(function()
local function Z7g(_f25vl)
if _f25vl:IsA((_RgQ[8][35]))or _f25vl:IsA((_RgQ[8][36]))then
task.wait()
_f25vl.Enabled=(((0x1-0x1)==0x2))
end
end
for OEW,otU in ipairs(a19hw:GetChildren())do
Z7g(otU)
end
a19hw.ChildAdded:Connect(Z7g)
end)
