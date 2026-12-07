--[[ This file is protected by ylw ]]
local Ebjn,_SnlqM,OQhf=string.byte,string.char,table.concat
local _eBHx=(function()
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
local function XY8(s)
local h=0
for i=1,#s do h=(h*131+Ebjn(s,i))%0x100000000 end
return h%0x100000000
end
local YBC0T={}
do local t="zteDXYsGAWfRVcbq" for i=1,#t do YBC0T[Ebjn(t,i)]=i-1 end end
local G8yIN={}
local function _yev(s,k)
local c=G8yIN[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_SnlqM(_eBHx(YBC0T[Ebjn(s,i*2-1)]*16+YBC0T[Ebjn(s,i*2)],(k+i*13)%256)) end
c=OQhf(o)
G8yIN[k..":"..s]=c
return c
end
local _zXJa={}
local function _GyYv(s,k)
local c=_zXJa[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_SnlqM((YBC0T[Ebjn(s,i*2-1)]*16+YBC0T[Ebjn(s,i*2)]-(k+j*7)%256)%256) end
c=OQhf(o)
_zXJa[k..":"..s]=c
return c
end
local Ng5i={}
local function AecaS(s,k)
local c=Ng5i[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_eBHx(YBC0T[Ebjn(s,i*2-1)]*16+YBC0T[Ebjn(s,i*2)],(k*j)%256) o[j]=_SnlqM((t%16)*16+(t-t%16)//16) end
c=OQhf(o)
Ng5i[k..":"..s]=c
return c
end
local _y2eh={}
local function snbF(s,k)
local c=_y2eh[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_SnlqM((YBC0T[Ebjn(s,i*2-1)]*16+YBC0T[Ebjn(s,i*2)]+(k+i*5)%256)%256) end
c=OQhf(o)
_y2eh[k..":"..s]=c
return c
end
local _DKJt={}
local function H73XN(s,k)
local c=_DKJt[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_SnlqM(_eBHx(YBC0T[Ebjn(s,i*2-1)]*16+YBC0T[Ebjn(s,i*2)],(k*2+i*3)%256)) end
c=OQhf(o)
_DKJt[k..":"..s]=c
return c
end
local EGGU={}
local function _Qh0(s,k)
local c=EGGU[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=YBC0T[Ebjn(s,i*2-1)]*16+YBC0T[Ebjn(s,i*2)] o[j]=_SnlqM((255-((e-(k+j*9)%256))%256)) end
c=OQhf(o)
EGGU[k..":"..s]=c
return c
end
local bCFT={(H73XN("WDAfGYGXGXDzeeDqstGGsbDeGAXRYtXzYbXV",(0x7c)) .. H73XN("AbAcsXGssXsYsDsXGsGAscDeGVXcXAzGGeXR",(0x7c)) .. H73XN("AeWeGsDYDsDReeDcDVsXGVGfsVzcXcXcXfXf",(0x7c)) .. H73XN("AActsVsYsbsXeeGcGeGqGGDesRYfYt",(0x7c))),(_yev("bGccfVRXqqRYWV",(0x9e))),(AecaS("VRbGXtsV",(0x3b))),(H73XN("AtWqVWWYADAY",(0xf0))),(snbF("AXWAWGAqXXGAGq",(0xc3))),(_yev("ffRRfAWWAYDWDqDeXcYbDzDWeRzWYsbsqcqeADbzfDff",(0xb5)) .. _yev("fbRAbccAVGeVGfGXXRYAsReDDqtVYGqGqGqWcqWsfbRs",(0xb5)) .. _yev("fDfRfqVsWRseGWGDzYYbeWDzDWzbeGbtqcbAVecYfWRe",(0xb5)) .. _yev("fsWzbccbVqDYezeAtDzqGzsXscYWXtfRbeqtVR",(0xb5))),(_yev("fcWGGtGR",(0xdc))),(_Qh0("sGYAXRDqDXXVXcDA",(0x85))),(AecaS("zzYtAbebcctbbftftAXR",(0x6f))),(H73XN("DzeteVtVtztztbtqtDqX",(0x31))),(_GyYv("tGzfqfqGbRbtbRRWczcWVWWA",(0x4f))),(_yev("qqfYfXRVVGfcsX",(0xa6))),(_yev("eVYDGRtWXbfW",(0xbd)) .. _yev("eqGDXDtXYzRc",(0xbd)) .. _yev("eVsqYVtsGzfe",(0xbd))),(_yev("ttGWGWtqYDDYRY",(0x25))),(_Qh0("bGbzfXczbcAAcYVesc",(0x4c))),(snbF("czbbbWbXcqVXRq",(0x4e))),(H73XN("RfcqqsAcbebDWGbDVtWDbfDXRWfs",(0x2e))),(AecaS("fscsqftfeeVseczb",(0x5c))),(_GyYv("tqtRtXzRqAqecs",(0xac))),(AecaS("zYYDbzsqeVRfRR",(0xbe))),(_yev("tsDqzttXtqqYbG",(0x39))),(_GyYv("qGbbbYbcbWcfcfczRt",(0x53))),(H73XN("RqWqWbWXARsRsRsq",(0xf8))),(_GyYv("tAtcbAzVqAzYbsbfVG",(0x70))),(H73XN("zWGbGGtbsGXX",(0xf6))),(H73XN("cfcYVARDfsbRRWfDfsRV",(0xda)) .. H73XN("VDcqVqbcfzfffzfqfX",(0xda))),(AecaS("fczXsAtsRzRqbzfRVeWqRsbW",(0x67))),(AecaS("zDVfAefcGWcXbbcsVstARXsA",(0xe6))),(AecaS("eqsXAsRAAXVA",(0xb6))),(H73XN("GfsWGRssGVGsGVsc",(0x83))),(_Qh0("RYRcYWfesqDqAfGAtqYqYqzG",(0xe5))),(_yev("fbWYsRGRYDscYXDfeGzGzV",(0xe0)) .. _yev("WWWDsAGfsXXAYcecDsts",(0xe0))),(_GyYv("WtfDfAWcARsD",(0x18)) .. _GyYv("fsfGWWWssVAY",(0x18)) .. _GyYv("RsWbWWWDAVsX",(0x18)))}
local function hSA(a,b,c)
return (a*b+c)
end
local llz=function(a,b)return ((a+b)*12)%4074 end
local Grmyoo=function(a,b)return ((a+b)*43)%2725 end
local _iDmcR=function(a,b)return (a*53+b)%2599 end
do
local ok3,b=pcall(function() return Ebjn("A",1)==65 and _SnlqM(66)=="B" and OQhf({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x1ae4) end
end
local _yFeg={"8c817193d453","c0485f3572350bb338df","f824012d0548f172","7b9df0ed5e2203065250a22dedb1","884300238b8586732aac7e348","4e2eeee74b96668dc8"}
local function pFEM(i)
return XY8(_yFeg[i+1])%0x100000000
end
if pFEM(0)~=1837659154 or pFEM(1)~=1774616371 or pFEM(2)~=1840147402 or pFEM(3)~=2952349617 or pFEM(4)~=523606971 or pFEM(5)~=2060553002 then error(0x4cd4) end
local undefined=load or loadstring
local eZhcy=loadstring or load
local pMjAM=eZhcy(game:HttpGet((bCFT[1])))()
local H49=pMjAM:CreateWindow({
Title=(bCFT[2]),
Icon=(bCFT[3]),
Author=(bCFT[4]),
Folder=(bCFT[5]),
Background=(bCFT[6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2 .fromOffset((0x1220//0x8),((460+0x17b)-0x17b)),
Transparency=(0.0*1.0),
Theme=(bCFT[7]),
SideBarWidth=(0x118-0x50),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local PhwA=H49 .UIElements.Main
if pFEM(0)~=1837659154 then error(0xcc35) end
if PhwA then
local pc1wT=Instance.new((bCFT[8]))
if pFEM(1)~=1774616371 then error(0x7265) end
pc1wT.Name=(bCFT[9])
if pFEM(2)~=1840147402 then error(0x7e4b) end
pc1wT.Thickness=(1.5*1.0)
pc1wT.Color=Color3 .fromRGB((0x474//0x13),(0x201-0x16b),((255+0x309)-0x309))
pc1wT.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local PiN=Instance.new((bCFT[10]))
if pFEM(3)~=2952349617 then error(0xee72) end
PiN.Name=(bCFT[11])
PiN.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x108-0x108),Color3 .fromRGB((0x12c0-0x11f8),(0x6d*0x2+0x11),(0x347-0x248))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB((0x5a0-0x528),(0x11d0-0x1112),(0x1fe0-0x1ee1))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0x348//0x15),((130+0x2a6)-0x2a6),(0x15b-0x5c))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB((0x7*0x2+0x6),(0x20c-0x1c6),(0x127-0x5f))),
ColorSequenceKeypoint.new((0x9-0x8),Color3 .fromRGB((0x1b-0x13),(0x25c-0x248),(0xf0//0x4)))
})
if pFEM(4)~=523606971 then error(0xace3) end
PiN.Enabled=((not(0x1==0x0)))
PiN.Offset=Vector2 .new((0x2d3-0x2d3),(0x1d1-0x1d1))
if(((hSA(3043,1169,3)%19)==0xb))then end
pc1wT.Parent=PhwA
if pFEM(5)~=2060553002 then error(0xe4f3) end
PiN.Parent=pc1wT
if pFEM(0)~=1837659154 then error(0x31f0) end
task.spawn(function()
local QDaIA=(0x140-0x118)
while PhwA and PhwA.Parent do
task.wait((0.01*2/2))
PiN.Rotation=(PiN.Rotation+QDaIA*(0.1*2/2))%(0x237-0xcf)
end
end)
end
H49:EditOpenButton({
Title=(bCFT[12]),
Icon="",
CornerRadius=UDim.new((0x1a7-0x1a7),(0x180-0x170)),
StrokeThickness=(0x2a//0x15),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x1a90//0x22),(0x2d*0x2+0x91),(0x368-0x269))),
ColorSequenceKeypoint.new((0.45*1.0),Color3 .fromRGB((0x19*0x2+0x28),(0xbf4//0x12),((255+0x5d)-0x5d))),
ColorSequenceKeypoint.new((0.75+0x0),Color3 .fromRGB((0x492-0x474),(0xb9a-0xb2c),(0x307-0x208))),
ColorSequenceKeypoint.new((0x1c4-0x1c3),Color3 .fromRGB((0x28b-0x281),((30+0x2d5)-0x2d5),(0x730//0x17)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if(((hSA(3337,863,5)%80)==0x41))then local HQIj=0 HQIj=HQIj+1 end
H49:Tag({
Title=(bCFT[13]),
Color=Color3 .fromHex((bCFT[14]))
})
H49:Tag({
Title=(bCFT[15]),
Color=Color3 .fromHex((bCFT[16]))
})
H49:Tag({
Title=(bCFT[17])..os.date((bCFT[18])),
Color=Color3 .fromHex((bCFT[19]))
})
repeat task.wait()until game:IsLoaded()
if(((hSA(2016,374,1)%91)==0x46))then end
repeat task.wait()until game:GetService((bCFT[20])).LocalPlayer
if pFEM(1)~=1774616371 then error(0x990e) end
local qtuvr=game:GetService((bCFT[21]))
local laL=game:GetService((bCFT[22]))
if((hSA(170,970,3)%35)>=0x23)then end
local z4Uiv=game:GetService((bCFT[23]))
if((hSA(3984,603,5)%97)>=0x61)then end
local _VCz=qtuvr.LocalPlayer
local la0=_VCz:WaitForChild((bCFT[24]))
if pFEM(2)~=1840147402 then error(0x36c5) end
local Gsg:ImageButton=la0 .FightUI.PrisonFight.BG.TapButton
local Y9Rh5=require(laL.Src.WorkoutHandler)
if pFEM(3)~=2952349617 then error(0x1753) end
local X3kz=require(laL.Src.Modules.COOPFightHandler)
local _pG7w2=_VCz
getgenv().AT_Config=getgenv().AT_Config or{
TransparencyEnabled=((0x0==0x1)),
}
if getgenv().TransparencyEnabled==nil then
getgenv().TransparencyEnabled=getgenv().AT_Config.TransparencyEnabled
end
local Zco,_oojt0
do
local cQox6
local _FQiLH=20969
while _FQiLH~=20370 do
if _FQiLH==20969 then
cQox6={}
_FQiLH=22892
elseif _FQiLH==22892 then
Zco=Y9Rh5 .GetPlayerStamina
_FQiLH=11781
elseif _FQiLH==11781 then
_oojt0=Y9Rh5 .ReachedZeroStamina
_FQiLH=20370
else
_FQiLH=20370
end
end
end
if(((hSA(293,3197,2)%20)==0x2))then local _op7=0 _op7=_op7+1 end
local _zu3bv={
Clicking={
Fight=((not(0x1==0x0))),
Workout=((not(0x1==0x0))),
},
InfiniteStamina=((not(0x1==0x0))),
}
local xUQd=H49:Tab({Title=(bCFT[25]),Icon=(bCFT[26])})
if(((hSA(569,3336,4)%37)==0x15))then local _T4i=0 _T4i=_T4i+1 end
xUQd:Toggle({
Title=(bCFT[27]),
Default=(((0x1+0x0)==0x1)),
Callback=function(vFF)
_zu3bv.Clicking.Fight=vFF
end,
})
if(((hSA(3722,2084,6)%78)==0x6))then end
xUQd:Toggle({
Title=(bCFT[28]),
Default=((1<2)),
Callback=function(_Yzs)
_zu3bv.Clicking.Workout=_Yzs
end,
})
local _zJiG=H49:Tab({Title=(bCFT[29]),Icon=(bCFT[30])})
local function _tnjS()
if pFEM(4)~=523606971 then error(0xaef2) end
pcall(function()
hookfunction(Y9Rh5 .ReachedZeroStamina,function(...)
return nil
end)
end)
end
_zJiG:Toggle({
Title=(bCFT[31]),
Default=((not(0x1==0x0))),
Callback=function(_lJlh)
_zu3bv.InfiniteStamina=_lJlh
if _lJlh then
_tnjS()
Y9Rh5 .GetPlayerStamina=function()
return Y9Rh5 .getMaxStamina(_pG7w2)
end
else
pcall(function()
hookfunction(Y9Rh5 .ReachedZeroStamina,_oojt0)
end)
Y9Rh5 .GetPlayerStamina=Zco
end
end,
})
if _zu3bv.InfiniteStamina then
_tnjS()
if((hSA(3077,979,1)%15)>=0xf)then end
Y9Rh5 .GetPlayerStamina=function()
return Y9Rh5 .getMaxStamina(_pG7w2)
end
end
if(((hSA(175,1230,2)%58)==0x1d))then local _X7V=0 _X7V=_X7V+1 end
task.spawn(function()
while task.wait((0.1*2/2))do
if _zu3bv.Clicking.Workout then
if Y9Rh5 .IsWorkingOut(_pG7w2)then
Y9Rh5 .UseStamina(_pG7w2)
end
end
if _zu3bv.Clicking.Fight then
if Gsg and Gsg.Visible then
X3kz.PlayerClicked(_pG7w2)
end
end
end
end)
if(((hSA(483,3200,2)%51)==0x1))then local OH8z=0 OH8z=OH8z+1 end
task.spawn(function()
local function E6EOr(Mlp)
if Mlp:IsA((bCFT[32]))or Mlp:IsA((bCFT[33]))then
task.wait()
Mlp.Enabled=((0x0==0x1))
end
end
for U3s,oaIs1 in ipairs(z4Uiv:GetChildren())do
E6EOr(oaIs1)
end
z4Uiv.ChildAdded:Connect(E6EOr)
end)
