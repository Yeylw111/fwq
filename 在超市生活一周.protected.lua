--[[ This file is protected by ylw ]]
local ELBX,ASfCM,WKBW=string.byte,string.char,table.concat
local rCe=(function()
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
local function _zh4f(s)
local h=0
for i=1,#s do h=(h*131+ELBX(s,i))%0x100000000 end
return h%0x100000000
end
local _M6Dr={}
do local t="DYARcbXqGzseVWtf" for i=1,#t do _M6Dr[ELBX(t,i)]=i-1 end end
local e3RD={}
local function rxBj3(s,k)
local c=e3RD[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=ASfCM(rCe(_M6Dr[ELBX(s,i*2-1)]*16+_M6Dr[ELBX(s,i*2)],(k+i*13)%256)) end
c=WKBW(o)
e3RD[k..":"..s]=c
return c
end
local KkND={}
local function _BNGVj(s,k)
local c=KkND[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=ASfCM((_M6Dr[ELBX(s,i*2-1)]*16+_M6Dr[ELBX(s,i*2)]-(k+j*7)%256)%256) end
c=WKBW(o)
KkND[k..":"..s]=c
return c
end
local kTVV={}
local function z2k8(s,k)
local c=kTVV[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=rCe(_M6Dr[ELBX(s,i*2-1)]*16+_M6Dr[ELBX(s,i*2)],(k*j)%256) o[j]=ASfCM((t%16)*16+(t-t%16)//16) end
c=WKBW(o)
kTVV[k..":"..s]=c
return c
end
local ojd={}
local function oAcFH(s,k)
local c=ojd[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=ASfCM((_M6Dr[ELBX(s,i*2-1)]*16+_M6Dr[ELBX(s,i*2)]+(k+i*5)%256)%256) end
c=WKBW(o)
ojd[k..":"..s]=c
return c
end
local OKc={}
local function G7Yv(s,k)
local c=OKc[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=ASfCM(rCe(_M6Dr[ELBX(s,i*2-1)]*16+_M6Dr[ELBX(s,i*2)],(k*2+i*3)%256)) end
c=WKBW(o)
OKc[k..":"..s]=c
return c
end
local dbsLs={}
local function cA6(s,k)
local c=dbsLs[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_M6Dr[ELBX(s,i*2-1)]*16+_M6Dr[ELBX(s,i*2)] o[j]=ASfCM((255-((e-(k+j*9)%256))%256)) end
c=WKBW(o)
dbsLs[k..":"..s]=c
return c
end
local _VXXU={(rxBj3("YcfWtAWRVRGqtbfGzXzDGzAbqfcV",(0x6f)) .. rxBj3("DGtYtRVYVbVtsfsbGqztzDqfqWce",(0x6f)) .. rxBj3("DGsqfbVVWWzAzReAzWzWGzRsAzYc",(0x6f)) .. rxBj3("bRscezWYWbWeezfGGVzczfXfXeDs",(0x6f)) .. rxBj3("YYtGffVWzfWDseetGsWfGsqRXV",(0x6f))),(_BNGVj("YAffefftfstfVf",(0x7c))),(rxBj3("tbttVfVb",(0x83))),(cA6("cXcGRAGAADAt",(0x88))),(rxBj3("VRfzVDWDtRGzeG",(0x82))),(oAcFH("cqctczcDRtDDfDteYtYeAYYDYGDDVqfqftfqecWztDtfWWtRzGzRGtGqeWeqsseRXtsVzXsqbszGGXGAGscYqb",(0x1c)) .. oAcFH("ccReRzcRfsRRAAAbAbtYYXYbDcDbftfRfRfzfVtttqtbWAWDVXzRzczYGzqtqtqWqqXtXsXRbWbfcfGVGbqz",(0x1c))),(G7Yv("DYAzRzAb",(0xa1))),(z2k8("WXAXbXzqGqtbqcsb",(0xf0))),(G7Yv("eezDGsXqbXqVqzXYqsqY",(0x7b))),(_BNGVj("cDRRARADYcDsYctAWWtA",(0x86))),(_BNGVj("ztzYGYqtqAXGqAcDbqXDbDYf",(0xd6))),(z2k8("ccsYbcYtDVtsYs",(0xde))),(rxBj3("GbfctAXAAqDX",(0x56)) .. rxBj3("GXWcWsXfRzYA",(0x56)) .. rxBj3("GbVGVbXWYzDW",(0x56))),(z2k8("GXfXYVXGzstAqY",(0x43))),(_BNGVj("tVGbsfWszRGDVA",(0xd6)) .. _BNGVj("eetXzGGXWAXXzb",(0xd6)) .. _BNGVj("sfzYWtqAsRVGzG",(0xd6))),(_BNGVj("tXWftttqtDWzsf",(0x85))),(G7Yv("zXVetszzfXDfXRYfRWXqDXADsWes",(0x38))),(G7Yv("GGtzztzRWczYzssX",(0x55))),(cA6("ceRfRXAfRAAGRc",(0x4f))),(z2k8("eqcADDRAGqzqfY",(0xaf)) .. z2k8("XAccDRtbbRAcDc",(0xaf)) .. z2k8("DDbDRbVcfXWDWX",(0xaf)) .. z2k8("zReYtAfcYqWY",(0xaf))),(G7Yv("zezWGVXzXDqV",(0x7b))),(G7Yv("bRRzXeAY",(0x5c)) .. G7Yv("RYYXAqbD",(0x5c)) .. G7Yv("DWbqbscA",(0x5c)) .. G7Yv("bAYWbtAR",(0x5c)) .. G7Yv("RAYq",(0x5c))),(rxBj3("YfDzYVtc",(0x4c))),(cA6("eRsqzszVsX",(0xf0)) .. cA6("eGstzXsDzb",(0xf0)) .. cA6("eesYzeGWsb",(0xf0)) .. cA6("zVzY",(0xf0))),(z2k8("GAfcttstADAA",(0xac)) .. z2k8("XDtbAtXfYYVA",(0xac)) .. z2k8("bRYbVteVVDVA",(0xac)) .. z2k8("AWGAWA",(0xac))),(rxBj3("RcYRtWtsVtWfszsseAzR",(0x65))),(_BNGVj("fbfYttWVVA",(0x69)) .. _BNGVj("fDtsfAWGWR",(0x69)) .. _BNGVj("tWfqtWteVR",(0x69)) .. _BNGVj("WVWq",(0x69))),(z2k8("ftztsXYDDceD",(0x3e)) .. z2k8("YVGfXXWYRbbD",(0x3e)) .. z2k8("fWetzXsRGqeD",(0x3e)) .. z2k8("ftsfsXWDsXbD",(0x3e))),(oAcFH("zXszsezfzs",(0xb2))),(oAcFH("YtAVRAAz",(0x2f)) .. oAcFH("RbAsARRY",(0x2f)) .. oAcFH("RYAeYbRY",(0x2f)) .. oAcFH("ReRzARAc",(0x2f)) .. oAcFH("RY",(0x2f))),(z2k8("sbtqXRXceAzcXAcYXzGVsWbsszqsGf",(0x1))),(_BNGVj("DeDeWX",(0x88))),(z2k8("GXqttXbfVXtW",(0xc8)) .. z2k8("fqWWXXDtWqWt",(0xc8)) .. z2k8("etbXcteqRt",(0xc8))),(_BNGVj("GXbWsGXRRtzAbDAXGD",(0x91)) .. _BNGVj("bYbVsqXscYzbAVRsGY",(0x91))),(G7Yv("GesRsGsDeees",(0xe0))),(rxBj3("RqYqDftDfDVb",(0x58)) .. rxBj3("DcDXYstGVsWA",(0x58)) .. rxBj3("DsDDYttefV",(0x58))),(cA6("XeXRDscfbXtf",(0xcd))),(G7Yv("RsAtRDYYYXDDDsDqDR",(0x2b))),(rxBj3("VDeAtGssWXVYztADYbqGYXDt",(0x1b))),(cA6("YsDtDYDRDW",(0x57)) .. cA6("YfYbfWDqfV",(0x57)) .. cA6("AADGDAfcDV",(0x57)) .. cA6("DRfG",(0x57))),(z2k8("bAXqcseAzeeGfXesfXzcsVtc",(0x6a))),(rxBj3("qAbVAfAYDzYRYbfbfW",(0x19))),(z2k8("AAczeVAY",(0x35))),(cA6("VGVVsfetsseWzWGWGzqqqqzY",(0xcf))),(z2k8("sfWqYtRqttzXsW",(0xa8))),(rxBj3("bbczbfbfARDDDGDRYt",(0x6))),(G7Yv("VqtWfbtR",(0xbf)) .. G7Yv("tftRWqtX",(0xbf)) .. G7Yv("tDfWtAfG",(0xbf)) .. G7Yv("WcfqtAfG",(0xbf)) .. G7Yv("VGtD",(0xbf))),(G7Yv("csqsXAXzqGqs",(0x81))),(cA6("VbeqsA",(0xef))),(cA6("cWYX",(0x6d))),(rxBj3("sXzeXsXGcsbVqXAAAsYAYAttttff",(0xe4))),(_BNGVj("qVqtccXtbWbbRs",(0xdf)) .. _BNGVj("GDqGqcceXGbAbA",(0xdf)) .. _BNGVj("qVXqXcXGbfce",(0xdf))),(G7Yv("YRAYReRXRGYcRDYXYeDzDtYX",(0x27))),(G7Yv("ffebsfsssVeGeVGAeDssGGeXGtzD",(0xdd))),(_BNGVj("zzzAzcbs",(0x11)) .. _BNGVj("zAqXzRqW",(0x11)) .. _BNGVj("zfzsGcGX",(0x11)) .. _BNGVj("zVGfzRqz",(0x11)) .. _BNGVj("GX",(0x11))),(G7Yv("cfXbqfqsqVXGcVbAcDcWcf",(0x85))),(z2k8("sGYXsbDAVRstWWXszs",(0xfe))),(rxBj3("eDGsXDqbcRcqYRAcADDA",(0xe5))),(G7Yv("GfsqsReYecstecGfGWeAGeGD",(0x64))),(oAcFH("DDDtYcDeDR",(0x4d)) .. oAcFH("YYDsYGDcft",(0x4d)) .. oAcFH("DYYWYRYYfe",(0x4d)) .. oAcFH("YbDt",(0x4d))),(_BNGVj("cWRsqeRbcYXqftAGbRYWfYRVfWDqAb",(0x3a))),(_BNGVj("GcqeqccY",(0xf9))),(rxBj3("fqGesestWsWA",(0x12))),(z2k8("zRbYXWfs",(0xad))),(G7Yv("RWczcYDWqtqs",(0xec)) .. G7Yv("RfXRqADYXWqY",(0xec)) .. G7Yv("RtcVXWDWcAcf",(0xec)) .. G7Yv("RAqebtDYbWcV",(0xec))),(G7Yv("fsGXezVt",(0x8e)) .. G7Yv("GXeGVWsf",(0x8e)) .. G7Yv("ebVqsfGD",(0x8e)) .. G7Yv("fqzGzqVY",(0x8e)) .. G7Yv("ztzW",(0x8e))),(z2k8("eAzXqeftfY",(0xd4)) .. z2k8("XADXReettA",(0xd4)) .. z2k8("RAqqGstftY",(0xd4)) .. z2k8("ftsA",(0xd4))),(cA6("cRcXRtRRcb",(0x8b))),(G7Yv("YzAeAYRG",(0x24)) .. G7Yv("AAAWRDAD",(0x24)) .. G7Yv("AtAsDAAD",(0x24)) .. G7Yv("AcRVRDRR",(0x24)) .. G7Yv("At",(0x24))),(cA6("bqbsbAcqbz",(0x9f)))}
local function _APpmq(a,b,c)
return (a*b+c)
end
local _tsrI4=function(a,b)return ((a+b)*64)%1498 end
local laNu2=function(a,b)return ((a+b)*30)%3818 end
local Pp1=function(a,b)return ((a+b)*9)%1114 end
do
local ok3,b=pcall(function() return ELBX("A",1)==65 and ASfCM(66)=="B" and WKBW({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x1cb1) end
end
local w62G={"4ad26e05b6e3f5606678a1c5de3","3fef556c4c0b790f","1f51889c21ef154577","c4f396ecc0878d9e7e791817706"}
local function yYk(i)
return _zh4f(w62G[i+1])%0x100000000
end
if yYk(0)~=769427701 or yYk(1)~=2975342434 or yYk(2)~=2237003160 or yYk(3)~=2706390071 then error(0xaa6b) end
local undefined=load or loadstring
local _feVd=loadstring or load
local yW9=_feVd(game:HttpGet((_VXXU[1])))()
local _PMKVG=yW9:CreateWindow({
Title=(_VXXU[2]),
Icon=(_VXXU[3]),
Author=(_VXXU[4]),
Folder=(_VXXU[5]),
Background=(_VXXU[6]),
Transparent=((not(0x1==0x0))),
Size=UDim2 .fromOffset((0x366-0x122),(0x1928-0x175c)),
Transparency=(0.0+0x0),
Theme=(_VXXU[7]),
SideBarWidth=(0x1a90-0x19c8),
ScrollBarEnabled=((0x0==0x0)),
})
if yYk(0)~=769427701 then error(0x49e0) end
local hSPFh=_PMKVG.UIElements.Main
if hSPFh then
local tZK=Instance.new((_VXXU[8]))
tZK.Name=(_VXXU[9])
if yYk(1)~=2975342434 then error(0xcf15) end
tZK.Thickness=(1.5+0x0)
tZK.Color=Color3 .fromRGB((0x834//0x23),(0x1770//0x28),(0xff0//0x10))
if(((_APpmq(2528,446,3)%50)==0x25))then end
tZK.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((_APpmq(267,507,2)%15)==0x8))then end
local sPK=Instance.new((_VXXU[10]))
sPK.Name=(_VXXU[11])
sPK.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x263-0x263),Color3 .fromRGB((0x708-0x640),(0x253-0x168),(0x144-0x45))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB((0x10e0//0x24),(0x3f*0x2+0x40),(0x401-0x302))),
ColorSequenceKeypoint.new((0.6*1.0),Color3 .fromRGB((0x94-0x6c),(0x13*0x2+0x5c),(0x19*0x2+0xcd))),
ColorSequenceKeypoint.new((0.8*1.0),Color3 .fromRGB((0x6*0x2+0x8),(0x578//0x14),((200+0x1a0)-0x1a0))),
ColorSequenceKeypoint.new((0x37d-0x37c),Color3 .fromRGB(((8+0x2cb)-0x2cb),(0x92-0x7e),(0x1a1-0x165)))
})
if(((_APpmq(671,1670,5)%80)==0x42))then end
sPK.Enabled=(((2-1)==0x1))
sPK.Offset=Vector2 .new((0x34e-0x34e),(0x1a4-0x1a4))
if(((_APpmq(1709,1217,4)%97)==0x47))then local ebU3=0 ebU3=ebU3+1 end
tZK.Parent=hSPFh
if(((_APpmq(108,2130,5)%79)==0x12))then end
sPK.Parent=tZK
task.spawn(function()
local _jX2C=(0x550//0x22)
while hSPFh and hSPFh.Parent do
task.wait((0.01+0x0))
sPK.Rotation=(sPK.Rotation+_jX2C*(0.1*2/2))%(0x214-0xac)
end
end)
end
if(((_APpmq(861,2444,4)%46)==0x11))then end
_PMKVG:EditOpenButton({
Title=(_VXXU[12]),
Icon="",
CornerRadius=UDim.new(((0+0xa6)-0xa6),(0x3b-0x2b)),
StrokeThickness=((2+0x3b)-0x3b),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x7c-0x7c),Color3 .fromRGB((0x1e9-0x121),(0x108-0x1d),(0x4fb//0x5))),
ColorSequenceKeypoint.new((0.45*2/2),Color3 .fromRGB(((90+0x166)-0x166),(0x5fa-0x550),(0x479-0x37a))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0x62-0x44),(0x302-0x294),((255+0x90)-0x90))),
ColorSequenceKeypoint.new((0xd4-0xd3),Color3 .fromRGB((0x28//0x4),(0xc*0x2+0x6),(0x3c0//0xc)))
}),
Draggable=((0x0==0x0)),
})
_PMKVG:Tag({
Title=(_VXXU[13]),
Color=Color3 .fromHex((_VXXU[14]))
})
if yYk(2)~=2237003160 then error(0x918d) end
_PMKVG:Tag({
Title=(_VXXU[15]),
Color=Color3 .fromHex((_VXXU[16]))
})
_PMKVG:Tag({
Title=(_VXXU[17])..os.date((_VXXU[18])),
Color=Color3 .fromHex((_VXXU[19]))
})
local Y8N=_PMKVG:Tab({
Title=(_VXXU[20]),
Icon=(_VXXU[21]),
})
if yYk(3)~=2706390071 then error(0x9244) end
Y8N:Toggle({
Title=(_VXXU[22]),
Desc="",
Value=((0x0==0x1)),
Callback=function(LaO)
while LaO and task.wait()do
for HJv5y,C87 in next,workspace.Map.Util.Items:GetChildren()do
if C87 .ToolStats.ItemType.Value==(_VXXU[23])then
game:GetService((_VXXU[24])).Remotes.RequestPickupItem:FireServer(C87)
end
end
end
end
})
Y8N:Toggle({
Title=(_VXXU[25]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_NQRD)
while _NQRD and task.wait()do
for _QvR,fT7zO in next,workspace.Map.Util.Items:GetChildren()do
if fT7zO.ToolStats.ItemType.Value==(_VXXU[26])then
game:GetService((_VXXU[27])).Remotes.RequestPickupItem:FireServer(fT7zO)
end
end
end
end
})
Y8N:Toggle({
Title=(_VXXU[28]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(eVfy)
while eVfy and task.wait()do
for _WA1,MgBRc in next,workspace.Map.Util.Items:GetChildren()do
if MgBRc.ToolStats.ItemType.Value==(_VXXU[29])then
game:GetService((_VXXU[30])).Remotes.RequestPickupItem:FireServer(MgBRc)
end
end
end
end
})
Y8N:Toggle({
Title=(_VXXU[31]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_FY8f)
while _FY8f and task.wait()do
for pnZ,bTjx2 in next,workspace.Map.Util.Items:GetChildren()do
if bTjx2 .ToolStats.ItemType.Value==(_VXXU[32])then
game:GetService((_VXXU[33])).Remotes.RequestPickupItem:FireServer(bTjx2)
end
end
end
end
})
Y8N:Toggle({
Title=(_VXXU[34]),
Desc="",
Value=((2<1)),
Callback=function(D8f)
while D8f and task.wait()do
for bo2,Ku7e in next,workspace.Map.Util.Items:GetChildren()do
if Ku7e.ToolStats.ItemType.Value==(_VXXU[35])then
game:GetService((_VXXU[36])).Remotes.RequestPickupItem:FireServer(Ku7e)
end
end
end
end
})
if(((_APpmq(3326,4076,6)%55)==0x19))then end
local wfaG3=_PMKVG:Tab({
Title=(_VXXU[37]),
Icon=(_VXXU[38]),
})
if(((_APpmq(1828,3476,1)%73)==0x27))then end
wfaG3:Toggle({
Title=(_VXXU[39]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(BonAq)
while BonAq and task.wait()do
game:GetService((_VXXU[40])).Remotes.Weapon.GunReloaded:FireServer(v,((1+0x2e5)-0x2e5))
end
end
})
if yYk(0)~=769427701 then error(0x5b0b) end
wfaG3:Toggle({
Title=(_VXXU[41]),
Desc="",
Value=((0x0==0x1)),
Callback=function(pIJt)
while pIJt and task.wait()do
for _Inv,_fso in next,game.Players.LocalPlayer.Backpack:GetChildren()do
if _fso:FindFirstChild((_VXXU[42]))and _fso.ToolStats:FindFirstChild((_VXXU[43]))then
for _Wut9R,l8S in next,workspace.Enemies:GetChildren()do
if l8S.Humanoid.Health>(0x179-0x179)then
local _EIb=_fso.ToolStats.BulletsPerShot.Value
local KDM8X={}
for Uehwk=(0x83-0x82),_EIb do
table.insert(KDM8X,Vector3 .new(l8S.Head.Position.X,l8S.Head.Position.Y,l8S.Head.Position.Z).Unit)
end
local FHnVb={
[(0x1fc-0x1fb)]={
[(_VXXU[44])]=game:GetService((_VXXU[45])).LocalPlayer,
[(_VXXU[46])]=os.time,
[(_VXXU[47])]=game.Players.LocalPlayer.UserId,
[(_VXXU[48])]=Vector3 .new(game.Players.LocalPlayer.Character:GetPivot().Position),
[(_VXXU[49])]=game.Players.LocalPlayer.UserId..(_VXXU[50]),
[(_VXXU[51])]=_fso,
[(_VXXU[52])]={
[(_VXXU[53])]=_fso.ToolStats.BulletSpread.Value,
[(_VXXU[54])]=_fso.ToolStats.BulletsPerShot.Value,
[(_VXXU[55])]=_fso.ToolStats.BulletPenetration.Value,
[(_VXXU[56])]=_fso.ToolStats.BulletSpeed.Value,
[(_VXXU[57])]=_fso.ToolStats.FireSound.Value,
[(_VXXU[58])]=_fso.ToolStats.BulletSize.Value
},
[(_VXXU[59])]=KDM8X
}
}
game:GetService((_VXXU[60])).Remotes.Weapon.GunFired:FireServer(unpack(FHnVb))
end
end
end
end
end
end
})
if((_APpmq(560,1704,3)%52)>=0x34)then end
wfaG3:Toggle({
Title=(_VXXU[61]),
Desc="",
Value=((2<1)),
Callback=function(uxFa)
while uxFa and task.wait()do
for HLxkf,VKMv in next,game.Players.Backpack:GetChildren()do
if VKMv.ToolStats:FindFirstChild((_VXXU[62]))then
VKMv.ToolStats.ReloadTime.Value=(0x1cf-0x1cf)
VKMv.ToolStats.FireDelay.Value=(0x239-0x239)
VKMv.ToolStats.Ammo.Value=math.huge
VKMv.ToolStats.Damage.Value=math.huge
end
end
end
end
})
if(((_APpmq(3313,2827,2)%60)==0x2a))then local _AM34=0 _AM34=_AM34+1 end
local _Ztw=_PMKVG:Tab({
Title=(_VXXU[63]),
Icon=(_VXXU[64]),
})
if(((_APpmq(1661,3964,6)%13)==0x1))then end
_Ztw:Toggle({
Title=(_VXXU[65]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(Bese)
while Bese and task.wait()do
game.Players.LocalPlayer.Character.CharacterData.MaxStamina.Value=math.huge
game.Players.LocalPlayer.Character.CharacterData.MaxEnergy.Value=math.huge
game.Players.LocalPlayer.Character.CharacterData.Energy.Value=game.Players.LocalPlayer.Character.CharacterData.MaxEnergy.Value
game.Players.LocalPlayer.Character.CharacterData.Stamina.Value=game.Players.LocalPlayer.Character.CharacterData.MaxStamina.Value
end
end
})
_Ztw:Toggle({
Title=(_VXXU[66]),
Desc="",
Value=((2<1)),
Callback=function(H4e)
while H4e and task.wait()do
if game:GetService((_VXXU[67])).GameInfo.TimeOfDay.Value==(_VXXU[68])then
oldpos=game.Players.LocalPlayer.Character:GetPivot().Position
repeat task.wait()
game.Players.LocalPlayer.Character:PivotTo(CFrame.new((306.18927001953125*1.0),(36.67450714111328*2/2),-(519.2435913085938*1.0)))
game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored=((1<2))
until game:GetService((_VXXU[69])).GameInfo.TimeOfDay.Value~=(_VXXU[70])
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=oldpos
else
task.wait()
end
end
end
})
