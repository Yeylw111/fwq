--[[ This file is protected by ylw ]]
local _gBHqx,PTaM,w7w0I=string.byte,string.char,table.concat
local Yk7C=(function()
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
local function SsBD(s)
local h=0
for i=1,#s do h=(h*131+_gBHqx(s,i))%0x100000000 end
return h%0x100000000
end
local vhv={}
do local t="etXGDRcfqsVWzbAY" for i=1,#t do vhv[_gBHqx(t,i)]=i-1 end end
local lTADr={}
local function _pExcL(s,k)
local c=lTADr[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=PTaM(Yk7C(vhv[_gBHqx(s,i*2-1)]*16+vhv[_gBHqx(s,i*2)],(k+i*13)%256)) end
c=w7w0I(o)
lTADr[k..":"..s]=c
return c
end
local ebi5={}
local function BaZ26(s,k)
local c=ebi5[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=PTaM((vhv[_gBHqx(s,i*2-1)]*16+vhv[_gBHqx(s,i*2)]-(k+j*7)%256)%256) end
c=w7w0I(o)
ebi5[k..":"..s]=c
return c
end
local HUtg={}
local function _zI6Uq(s,k)
local c=HUtg[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=Yk7C(vhv[_gBHqx(s,i*2-1)]*16+vhv[_gBHqx(s,i*2)],(k*j)%256) o[j]=PTaM((t%16)*16+(t-t%16)//16) end
c=w7w0I(o)
HUtg[k..":"..s]=c
return c
end
local kaw3={}
local function Uw0(s,k)
local c=kaw3[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=PTaM((vhv[_gBHqx(s,i*2-1)]*16+vhv[_gBHqx(s,i*2)]+(k+i*5)%256)%256) end
c=w7w0I(o)
kaw3[k..":"..s]=c
return c
end
local uaqdv={}
local function _iNHk8(s,k)
local c=uaqdv[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=PTaM(Yk7C(vhv[_gBHqx(s,i*2-1)]*16+vhv[_gBHqx(s,i*2)],(k*2+i*3)%256)) end
c=w7w0I(o)
uaqdv[k..":"..s]=c
return c
end
local WK6={}
local function TN79(s,k)
local c=WK6[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=vhv[_gBHqx(s,i*2-1)]*16+vhv[_gBHqx(s,i*2)] o[j]=PTaM((255-((e-(k+j*9)%256))%256)) end
c=w7w0I(o)
WK6[k..":"..s]=c
return c
end
local _eqSc6={(BaZ26("zGzWWfWAWssYVWsfszqVqtDtqGccfeXctYXGRRDWDqDtXA",(0xbf)) .. BaZ26("bXqqfYfVfRcAcfVcsDsVfYczGWfXcbRVtARbReDeDqGWGR",(0xbf)) .. BaZ26("bDbtzcfsWXVcsfszRfqYqGfDfsGDftRWRtDADVeVDfGGXW",(0xbf))),(_zI6Uq("AWGfqReVzfcebY",(0x1b))),(_pExcL("sAqWcece",(0xde))),(_pExcL("ADAVqebDbcWe",(0x79))),(_iNHk8("ssWbWXWqztWbqX",(0x69))),(_iNHk8("btzqzWWXWcYXADAtWcWbVGWXVqqXzbqRqcqtzeVWseqt",(0x5b)) .. _iNHk8("bRzWqAYGYDAfVtVfWeWWYqVqWzsfzzsDqzqVszbbsbsb",(0x5b)) .. _iNHk8("bqbqzzAbVqVsVXVeYAWbWVWWWVqRWzqXqcsWqtsAsVss",(0x5b)) .. _iNHk8("bbAGqAYRYzYAYWYWAqAzAGAYAAbXbVzqssqXqq",(0x5b))),(_pExcL("qRVYVsqG",(0xb4))),(_iNHk8("YXAGYAzDztbsbXbs",(0x52))),(_zI6Uq("zDVWRAtDYsfzqXeqXzRt",(0x75))),(_pExcL("bzbYADzXbzVAWAqtsYqV",(0x7c))),(_zI6Uq("RWzstDzGXAcbVsbRAXsetzzs",(0xed))),(_zI6Uq("cqfssqXAceYXsc",(0x52))),(_pExcL("fVXbXsXWcefY",(0x8f)) .. _pExcL("fsebttXcfAcW",(0x8f)) .. _pExcL("fVtteAXDRAfD",(0x8f))),(_pExcL("YtssbsWYGGRRtR",(0xc5))),(TN79("eVeqWRYRbqsfYtAbfzzzWRcDqzsfDf",(0x26))),(Uw0("WXbezWzcztVcVt",(0x6c))),(_zI6Uq("qDqXYfXAczAcRtVbqcctzVtcttGW",(0x65))),(_zI6Uq("tAfYbeetYARGzGfs",(0x2b))),(_iNHk8("eXtztecscqfRft",(0xf))),(_pExcL("fteGeDRqRfRqezftfWAGVqWsbfVDAA",(0x89))),(BaZ26("cqfRRV",(0xee))),(_pExcL("RqDDRDXtGfXb",(0x11))),(_zI6Uq("tfVAqcDAVcszAXVbDRcz",(0x38))),(BaZ26("qVqYRVfeffRYccRXRRDADDtc",(0xcd))),(_iNHk8("RbDWDsDDDsDtReDcRG",(0x8e))),(_iNHk8("bsYRAWAXbRYbYbzfzs",(0x45))),(_iNHk8("zeAeYqYXYX",(0xc4))),(_iNHk8("sXWXWcqDqe",(0x6b))),(_pExcL("AszAVc",(0xa1))),(BaZ26("GfGfeX",(0xb4))),(_iNHk8("GRtGttAzAtAsAqYAAW",(0xba))),(TN79("bDWYADWAVfVYsqszqsqefVsq",(0xd2))),(_zI6Uq("YbbVRWGqRW",(0xef))),(Uw0("sqWcVzVDsA",(0xae))),(_iNHk8("YVWRVb",(0x5d))),(BaZ26("RGRGtA",(0xd0))),(Uw0("fDtcXzcGXfXVRqAVYDDqeXbz",(0x6e))),(Uw0("DReRYsGfbAeGXqWVzDtqbXVz",(0x9e))),(_pExcL("cGXRXARWRGReGXcADcAAWXsX",(0x7f))),(TN79("ccGzYXDXDqbcXWXDWAtWYRVG",(0x81))),(_iNHk8("GeRAcbeYRtDztsfbDRtRDtqs",(0xee))),(_zI6Uq("tGtVYXXYsqbDtYcfecsqscXq",(0xa6))),(Uw0("YDADAebfbszz",(0x7a))),(Uw0("eGzcVDYDzcWAAqqffsbcqfsW",(0xdd))),(BaZ26("DeGsXfXXtbtAeWttYWYD",(0x8e))),(_zI6Uq("fARRfqzYRGfqczRt",(0xc5))),(TN79("teeeXRAYAWAXAeAz",(0x37))),(TN79("bXbcWzWfWWzDVssVqbfbfzsq",(0xd9))),(TN79("cbsAGefefztqcscXYzRsGGAt",(0xbf))),(_zI6Uq("WGeXDDbDqc",(0xb1))),(Uw0("GeAXzeXtAGAztXWeVXeGWDsz",(0xb1))),(_iNHk8("RtcsfXDG",(0x8b)) .. _iNHk8("fffGfcDc",(0x8b)) .. _iNHk8("DWfGfeRc",(0x8b)) .. _iNHk8("DsfbcbRc",(0x8b))),(_pExcL("AGzbVqWG",(0x9e)) .. _pExcL("zRbfVzWc",(0x9e)) .. _pExcL("YsbfVVVc",(0x9e)) .. _pExcL("YWbsWfVc",(0x9e)))}
local function _LpehS(a,b,c)
return (a*b+c)
end
local _Oytjn=function(a,b)return (a*7+b)%1128 end
local Cgj0tw=function(a,b)return (a*80+b)%3749 end
local GJ7D=function(a,b)return (a*69+b)%3147 end
do
local ok3,b=pcall(function() return _gBHqx("A",1)==65 and PTaM(66)=="B" and w7w0I({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x3467) end
end
local wS8={"3f49088b403ff1b63e72","2f99da4807e6f5d4db","9a638ddb657ace4a464ac946","9ef943992725408b100db4","393a2363e9afa3ee"}
local function _DYG(i)
return SsBD(wS8[i+1])%0x100000000
end
if _DYG(0)~=591708821 or _DYG(1)~=2276591802 or _DYG(2)~=3690527422 or _DYG(3)~=1811020493 or _DYG(4)~=973833565 then error(0x780b) end
local undefined=load or loadstring
local Ssil=loadstring or load
local _dRZ=Ssil(game:HttpGet((_eqSc6[1])))()
if(((_LpehS(2177,1216,4)%76)==0x22))then end
local H3gMy=_dRZ:CreateWindow({
Title=(_eqSc6[2]),
Icon=(_eqSc6[3]),
Author=(_eqSc6[4]),
Folder=(_eqSc6[5]),
Background=(_eqSc6[6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2 .fromOffset((0xbd*0x2+0xca),(0x2eb8-0x2cec)),
Transparency=(0.0+0x0),
Theme=(_eqSc6[7]),
SideBarWidth=(0x3ca-0x302),
ScrollBarEnabled=(((2-1)==0x1)),
})
if(((_LpehS(1058,2333,5)%18)==0xe))then local Fmj=0 Fmj=Fmj+1 end
local IV7LX=H3gMy.UIElements.Main
if IV7LX then
local u0Q=Instance.new((_eqSc6[8]))
if(((_LpehS(3387,56,3)%59)==0x2c))then local DBTj=0 DBTj=DBTj+1 end
u0Q.Name=(_eqSc6[9])
u0Q.Thickness=(1.5+0x0)
if _DYG(0)~=591708821 then error(0x2d0a) end
u0Q.Color=Color3 .fromRGB((0x2d0//0xc),(0x1a8-0x112),((255+0x18)-0x18))
u0Q.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _DYG(1)~=2276591802 then error(0x1d49) end
local _ARGM=Instance.new((_eqSc6[10]))
_ARGM.Name=(_eqSc6[11])
if((_LpehS(1842,783,5)%50)>=0x32)then end
_ARGM.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xcd-0xcd),Color3 .fromRGB((0x3b*0x2+0x52),(0x18c9//0x1b),(0x1be4//0x1c))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB((0xac8//0x17),(0x33d-0x27f),((255+0x174)-0x174))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB(((40+0x206)-0x206),(0x35*0x2+0x18),(0x390-0x291))),
ColorSequenceKeypoint.new((0.8*1.0),Color3 .fromRGB((0x176-0x162),(0x1a*0x2+0x12),(0x340-0x278))),
ColorSequenceKeypoint.new((0x30-0x2f),Color3 .fromRGB((0x3*0x2+0x2),(0x216-0x202),(0x4*0x2+0x34)))
})
if _DYG(2)~=3690527422 then error(0x5278) end
_ARGM.Enabled=((1<2))
_ARGM.Offset=Vector2 .new((0x28c-0x28c),(0x46-0x46))
u0Q.Parent=IV7LX
_ARGM.Parent=u0Q
if _DYG(3)~=1811020493 then error(0xaad7) end
task.spawn(function()
local LW0=(0x396-0x36e)
while IV7LX and IV7LX.Parent do
task.wait((0.01+0x0))
_ARGM.Rotation=(_ARGM.Rotation+LW0*(0.1*1.0))%(0x289-0x121)
end
end)
end
if(((_LpehS(3617,2683,5)%15)==0x4))then local _cuF8=0 _cuF8=_cuF8+1 end
H3gMy:EditOpenButton({
Title=(_eqSc6[12]),
Icon="",
CornerRadius=UDim.new((0x1ca-0x1ca),((16+0x1aa)-0x1aa)),
StrokeThickness=(0x2f1-0x2ef),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x384-0x384),Color3 .fromRGB(((200+0x12d)-0x12d),(0x2c1//0x3),((255+0x260)-0x260))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x38a-0x330),(0x17e8//0x24),(0x19e6//0x1a))),
ColorSequenceKeypoint.new((0.75+0x0),Color3 .fromRGB(((30+0x24d)-0x24d),((110+0x382)-0x382),(0x26d9//0x27))),
ColorSequenceKeypoint.new((0x27-0x26),Color3 .fromRGB((0x30c-0x302),(0x41a-0x3fc),(0x1e*0x2+0x14)))
}),
Draggable=((not(0x1==0x0))),
})
if(((_LpehS(2318,3066,4)%37)==0x24))then end
H3gMy:Tag({
Title=(_eqSc6[13]),
Color=Color3 .fromHex((_eqSc6[14]))
})
if(((_LpehS(474,3018,6)%82)==0x25))then end
H3gMy:Tag({
Title=(_eqSc6[15]),
Color=Color3 .fromHex((_eqSc6[16]))
})
if((_LpehS(3513,2065,6)%29)>=0x1d)then end
H3gMy:Tag({
Title=(_eqSc6[17])..os.date((_eqSc6[18])),
Color=Color3 .fromHex((_eqSc6[19]))
})
local xEu,rcsxR
do
local tw8=18101
while tw8~=21270 do
if tw8==18101 then
getgenv().AllEsp=(((1+1)==0x1))
tw8=8337
elseif tw8==8337 then
getgenv().SheriffEsp=((0x0==0x1))
tw8=12781
elseif tw8==12781 then
getgenv().MurderEsp=((0x0==0x1))
tw8=11564
elseif tw8==11564 then
xEu=((not(0x0==0x0)))
tw8=19848
elseif tw8==19848 then
rcsxR=((not(0x0==0x0)))
tw8=21270
else
tw8=21270
end
end
end
local g4J=H3gMy:Tab({
Title=(_eqSc6[20]),
Icon=(_eqSc6[21]),
})
local rDz
do
local H0dW=18531
while H0dW~=23176 do
if H0dW==18531 then
rDz=Instance.new((_eqSc6[22]))
H0dW=20359
elseif H0dW==20359 then
rDz.Name=(_eqSc6[23])
H0dW=24099
elseif H0dW==24099 then
rDz.Parent=game.CoreGui
H0dW=23176
else
H0dW=23176
end
end
end
local function _eNT4(_FPJ0)
if(((_LpehS(865,1541,5)%41)==0x23))then local eSDc=0 eSDc=eSDc+1 end
local Cc8Y=Instance.new((_eqSc6[24]))
Cc8Y.Name=_FPJ0 .Name..(_eqSc6[25])
Cc8Y.AlwaysOnTop=((1<2))
if(((_LpehS(3872,2415,3)%60)==0x1d))then end
Cc8Y.Size=UDim2 .new((0x0-0x0),(0x64*0x2+0x0),(0x58-0x58),(0x15*0x2+0x8))
Cc8Y.ExtentsOffset=Vector3 .new((0x0-0x0),((3+0x4e)-0x4e),(0x347-0x347))
if _DYG(4)~=973833565 then error(0xb28d) end
Cc8Y.Enabled=((2<1))
Cc8Y.Parent=rDz
if(((_LpehS(3111,2951,2)%17)==0xe))then end
local kobIg=Instance.new((_eqSc6[26]))
if(((_LpehS(1545,2852,5)%15)==0x8))then end
kobIg.TextSize=((20+0x117)-0x117)
if _DYG(0)~=591708821 then error(0xf7f5) end
kobIg.Text=_FPJ0 .Name
if(((_LpehS(246,2185,3)%87)==0x38))then end
kobIg.Font=Enum.Font.FredokaOne
kobIg.BackgroundTransparency=(0x1f-0x1e)
kobIg.Size=UDim2 .new((0xd8-0xd7),(0x325-0x325),(0x59-0x58),(0x227-0x227))
if _DYG(1)~=2276591802 then error(0x7ff0) end
kobIg.TextStrokeTransparency=(0x204-0x204)
if _DYG(2)~=3690527422 then error(0x4324) end
kobIg.TextStrokeColor3=Color3 .new((0x1a9-0x1a9),((0+0x347)-0x347),(0x334-0x334))
kobIg.Parent=Cc8Y
if _DYG(3)~=1811020493 then error(0x8480) end
repeat
if(((_LpehS(4028,1121,3)%65)==0x13))then local _gNG=0 _gNG=_gNG+1 end
wait()
pcall(function()
Cc8Y.Adornee=_FPJ0 .Character.Head
if _FPJ0 .Character:FindFirstChild((_eqSc6[27]))or _FPJ0 .Backpack:FindFirstChild((_eqSc6[28]))then
kobIg.TextColor3=Color3 .new((0x77-0x76),(0x317-0x317),(0xe7-0xe7))
if getgenv().MurderEsp then
Cc8Y.Enabled=((0x0==0x0))
end
elseif _FPJ0 .Character:FindFirstChild((_eqSc6[29]))or _FPJ0 .Backpack:FindFirstChild((_eqSc6[30]))then
kobIg.TextColor3=Color3 .new(((0+0x285)-0x285),(0x0-0x0),(0x34-0x33))
if getgenv().SheriffEsp then
Cc8Y.Enabled=((0x0==0x0))
end
else
kobIg.TextColor3=Color3 .new((0x1fd-0x1fd),(0x310-0x30f),(0x1c5-0x1c5))
if getgenv().AllEsp then
Cc8Y.Enabled=((1<2))
end
end
end)
until not _FPJ0 .Parent
end
if _DYG(4)~=973833565 then error(0x4928) end
for PwmrG,_WtFBR in pairs(game.Players:GetPlayers())do
if _WtFBR~=game.Players.LocalPlayer then
coroutine.wrap(_eNT4)(_WtFBR)
end
end
if _DYG(0)~=591708821 then error(0x1aa5) end
game.Players.PlayerAdded:Connect(function(_XnQn)
if _XnQn~=game.Players.LocalPlayer then
coroutine.wrap(_eNT4)(_XnQn)
end
end)
if _DYG(1)~=2276591802 then error(0x4dfc) end
game.Players.PlayerRemoving:Connect(function(EBmG)
local Vi1oG=rDz:FindFirstChild(EBmG.Name..(_eqSc6[31]))
if Vi1oG then
Vi1oG:Destroy()
end
end)
local function _twlpT()
if _DYG(2)~=3690527422 then error(0x3ac6) end
for _eAqQg,uOEk8 in ipairs(rDz:GetChildren())do
if uOEk8:IsA((_eqSc6[32]))then
local WHY=uOEk8 .Name:sub(((1+0xd4)-0xd4),-((10+0x2a5)-0x2a5))
local _ZBC=game.Players:FindFirstChild(WHY)
if _ZBC and _ZBC.Character then
local vSIe=_ZBC.Character:FindFirstChild((_eqSc6[33]))or _ZBC.Backpack:FindFirstChild((_eqSc6[34]))
if _DYG(3)~=1811020493 then error(0xb46d) end
local cf3ps=_ZBC.Character:FindFirstChild((_eqSc6[35]))or _ZBC.Backpack:FindFirstChild((_eqSc6[36]))
if(((_LpehS(1499,2598,2)%83)==0x37))then local mLW=0 mLW=mLW+1 end
if vSIe then
uOEk8 .Enabled=getgenv().MurderEsp
elseif cf3ps then
uOEk8 .Enabled=getgenv().SheriffEsp
else
uOEk8 .Enabled=getgenv().AllEsp
end
end
end
end
end
g4J:Toggle({
Title=(_eqSc6[37]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_wzbQF)
getgenv().AllEsp=_wzbQF
_twlpT()
end
})
g4J:Toggle({
Title=(_eqSc6[38]),
Desc=(_eqSc6[39]),
Value=((2<1)),
Callback=function(_Fjei6)
getgenv().SheriffEsp=_Fjei6
_twlpT()
end
})
g4J:Toggle({
Title=(_eqSc6[40]),
Desc=(_eqSc6[41]),
Value=((not(0x0==0x0))),
Callback=function(hq4)
getgenv().MurderEsp=hq4
_twlpT()
end
})
if _DYG(4)~=973833565 then error(0x5ea3) end
local _gd69w=H3gMy:Tab({
Title=(_eqSc6[42]),
Icon=(_eqSc6[43]),
})
if _DYG(0)~=591708821 then error(0x231c) end
local _guO2x
_gd69w:Toggle({
Title=(_eqSc6[44]),
Desc="",
Value=((0x0==0x1)),
Callback=function(GH1)
xEu=GH1
if GH1 then
if not _guO2x then
_guO2x=hookmetamethod(game,(_eqSc6[45]),function(self,...)
local A8Gp=getnamecallmethod()
local ISmb={...}
if not checkcaller()then
if typeof(self)==(_eqSc6[46])and self.Name==(_eqSc6[47])and A8Gp==(_eqSc6[48])then
if xEu then
if murderer then
local GZLN=murderer.Character.PrimaryPart
local qydZ=GZLN.AssemblyLinearVelocity
local W49=GZLN.Position
+(
qydZ
*Vector3 .new(Options.Prediction.Value/(0x3d6-0x30e),((0+0x330)-0x330),Options.Prediction.Value/(0x390-0x2c8))
)
ISmb[(0x10-0xe)]=W49
end
end
end
end
return _guO2x(self,unpack(ISmb))
end)
end
else
end
end
})
if((_LpehS(1479,393,3)%20)>=0x14)then end
local _EsMI=H3gMy:Tab({
Title=(_eqSc6[49]),
Icon=(_eqSc6[50]),
})
_EsMI:Toggle({
Title=(_eqSc6[51]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(tH31)
rcsxR=tH31
end
})
task.spawn(function()
while(((2-1)==0x1))do
if rcsxR then
for iwN,hUJeF in pairs(game.Players:GetPlayers())do
if hUJeF~=game.Players.LocalPlayer then
local aCj=hUJeF.Character and hUJeF.Character:FindFirstChild((_eqSc6[52]))
local TszJ=game.Players.LocalPlayer.Character
local _f6La1=TszJ and TszJ:FindFirstChild((_eqSc6[53]))
if aCj and _f6La1 and hUJeF.Character.Humanoid.Health~=(0x0-0x0)then
_f6La1 .CFrame=aCj.CFrame
end
end
task.wait((0.2*2/2))
end
else
task.wait(((1+0x1cf)-0x1cf))
end
end
end)
