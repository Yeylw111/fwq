--[[ This file is protected by ylw ]]
local GEPR,_malI,CDmhI=string.byte,string.char,table.concat
local t4jjU=(function()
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
local function krFAZ(s)
local h=0
for i=1,#s do h=(h*131+GEPR(s,i))%0x100000000 end
return h%0x100000000
end
local uQ6={}
do local t="secWXAbtqfGYVDzR" for i=1,#t do uQ6[GEPR(t,i)]=i-1 end end
local _joy2z={}
local function _HUC8n(s,k)
local c=_joy2z[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_malI(t4jjU(uQ6[GEPR(s,i*2-1)]*16+uQ6[GEPR(s,i*2)],(k+i*13)%256)) end
c=CDmhI(o)
_joy2z[k..":"..s]=c
return c
end
local MtEpG={}
local function _q0sX(s,k)
local c=MtEpG[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_malI((uQ6[GEPR(s,i*2-1)]*16+uQ6[GEPR(s,i*2)]-(k+j*7)%256)%256) end
c=CDmhI(o)
MtEpG[k..":"..s]=c
return c
end
local _zgR={}
local function _ONFI7(s,k)
local c=_zgR[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=t4jjU(uQ6[GEPR(s,i*2-1)]*16+uQ6[GEPR(s,i*2)],(k*j)%256) o[j]=_malI((t%16)*16+(t-t%16)//16) end
c=CDmhI(o)
_zgR[k..":"..s]=c
return c
end
local _uyf2={}
local function _jqwq6(s,k)
local c=_uyf2[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_malI((uQ6[GEPR(s,i*2-1)]*16+uQ6[GEPR(s,i*2)]+(k+i*5)%256)%256) end
c=CDmhI(o)
_uyf2[k..":"..s]=c
return c
end
local HLao={}
local function _AnsZ6(s,k)
local c=HLao[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_malI(t4jjU(uQ6[GEPR(s,i*2-1)]*16+uQ6[GEPR(s,i*2)],(k*2+i*3)%256)) end
c=CDmhI(o)
HLao[k..":"..s]=c
return c
end
local _h29={}
local function _sVr(s,k)
local c=_h29[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=uQ6[GEPR(s,i*2-1)]*16+uQ6[GEPR(s,i*2)] o[j]=_malI((255-((e-(k+j*9)%256))%256)) end
c=CDmhI(o)
_h29[k..":"..s]=c
return c
end
local F8J3q={(_ONFI7("DXADRbqGRszqXGAWcfXXAYscbffe",(0x17)) .. _ONFI7("GXtDAWeYesRffRRtYDcXtGecGqAs",(0x17)) .. _ONFI7("AeWqstqGcsAqzzWXtqGAGGtWVVAs",(0x17)) .. _ONFI7("YseVAczYYsXfXGfbzVcAtYYtRVzA",(0x17)) .. _ONFI7("bVfWYGsXcfczYtAVqeYGDWWqVe",(0x17))),(_AnsZ6("bRXWXsXGsRbYAs",(0x10))),(_AnsZ6("GbGAYVGz",(0x68))),(_jqwq6("teqWcAtfbtbD",(0xec))),(_q0sX("sYRqYqRtRWzqVq",(0x75))),(_AnsZ6("XtXbXeXqXqsXbzbYcscWWfWqcbWXttWRWssRXGWeszeteDsWXbXYXVGRzf",(0x16)) .. _AnsZ6("XbAWAGetXfARWbbYWAcRcYcWtVWzWVWDWYeeXGsAsGsteRAYezeteVztzb",(0x16)) .. _AnsZ6("tsAbAGXRAAAcczcAcWeAtVbtbGbsbfbfbbAGAeADAqAVXqAGsteXeG",(0x16))),(_sVr("YzGzYbVG",(0x6))),(_sVr("WGcYezecsteRcssY",(0x58))),(_q0sX("VzVDVGVbVeffGXGDfDbV",(0x23))),(_HUC8n("XXAtbVXGcXWbWbsfetRc",(0x4))),(_HUC8n("YRbbbcXetbXVcGWVsVeteeRq",(0xf0))),(_jqwq6("WfXDXVXXRfcDWX",(0xe))),(_q0sX("DDDWsDVWVGRYGYqfzX",(0xf7)) .. _q0sX("DRYDsRDfDcRfVcYWzW",(0xf7))),(_HUC8n("AfVeGeztfYRDRD",(0x6d))),(_jqwq6("XtsczWWtRsDXcGVtzfeqVfDb",(0x9b))),(_jqwq6("DYRfRXzRzGVRVG",(0x43))),(_q0sX("WbXfYVfqzWGfqWVYbYbsYAAVtRGs",(0xb4))),(_q0sX("RbYsYezGfYfVVeqb",(0x5a))),(_HUC8n("XWAAXDVXDezXzV",(0x53))),(_HUC8n("ARtsXqXRcbcccz",(0x2))),(_ONFI7("ecYVXbtetYRXDDVqcWfR",(0xba))),(_AnsZ6("qYfAqsqDqAYDfXqbqefWfzbA",(0xee))),(_jqwq6("XfbcXRAtcfXfXbXb",(0x7)) .. _jqwq6("bqXcXRAtAbXXWfWb",(0x7))),(_sVr("RVRARARR",(0x4d)) .. _sVr("ctRYRDzs",(0x4d)) .. _sVr("RVRczzzt",(0x4d)) .. _sVr("sRRfRDsq",(0x4d)) .. _sVr("RARfzz",(0x4d))),(_HUC8n("qbqXfzftbetbXWAYAf",(0xc7)) .. _HUC8n("YsYcfGfXtGtXXAXG",(0xc7))),(_HUC8n("zcVcGfYsYsqXfebe",(0x9d))),(_ONFI7("VzzefsYWAczAtAfA",(0x11)) .. _ONFI7("VRAstsAssWVADXWX",(0x11))),(_HUC8n("XceAWccGtDbYeYqGYVRRYVff",(0x98))),(_q0sX("tGtWtftX",(0xf9))),(_ONFI7("zffXYbXDDqWcVcbVzzRbqWzG",(0x64))),(_jqwq6("sfcsescWsGecsz",(0x42))),(_sVr("GDVAbWYqYWXGqGqzcVAAbzeW",(0xf1))),(_sVr("qYtDqAft",(0xd5))),(_ONFI7("XDAADGRWWqsW",(0x67))),(_HUC8n("tVcRWRWWeYsczcRzzf",(0x28))),(_AnsZ6("DARAzWRY",(0x47))),(_sVr("XAXfWtcAXX",(0x8b))),(_HUC8n("fcYGGfqefYbAAftDXAXWcb",(0xb4))),(_q0sX("WDcYcbcAcqctsRRsRqsARRRcDzzcYR",(0x68))),(_ONFI7("GGGDYeDcVbfYVVARXWXXDfqYWRGeXb",(0x43))),(_q0sX("bAAtXRAWcG",(0xd6))),(_AnsZ6("qtGfYqGYqeYAGAGz",(0xe1))),(_AnsZ6("WqeteReYzD",(0x39))),(_AnsZ6("XtbftqbYXetAbAbz",(0x81))),(_jqwq6("ttfXqVfstVtYtctqtqXGbtARAqAbAA",(0xd4))),(_AnsZ6("XqbtbRbYtD",(0x1))),(_q0sX("WzWAeDsAeWeGseDY",(0x92))),(_q0sX("sbRqRsRXVY",(0x77))),(_jqwq6("VsVVDqDA",(0x8b))),(_ONFI7("XcDbYGDcqqsqWbcYYbVAqVcX",(0x7a))),(_sVr("tstbbWbtXYbWqDWqcRcDWb",(0x81))),(_q0sX("btXbfsAzcXtYWtecbbcXRGAX",(0x65))),(_HUC8n("XtXXXcAtbqsbebszeczDzA",(0x7)))}
local function Y6xbW(a,b,c)
return (a*b+c)
end
local WOs=function(a,b)return (a*60+b)%2195 end
local kidIla=function(a,b)return (a*3+b)%1629 end
local cunRA=function(a,b)return ((a+b)*93)%3625 end
do
local ok3,b=pcall(function() return GEPR("A",1)==65 and _malI(66)=="B" and CDmhI({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xb0fa) end
end
local mayJV={"8ae285c1fcd2091e408f7110f7","4a097e1e2f87072","278749aa37f2f91426aa1","426ecb90d37e44e554095b","f4f1f8cdda343f25","48c1e59fa6c5"}
local function ZUMCq(i)
return krFAZ(mayJV[i+1])%0x100000000
end
if ZUMCq(0)~=3326115089 or ZUMCq(1)~=3755669344 or ZUMCq(2)~=2551257450 or ZUMCq(3)~=4148581357 or ZUMCq(4)~=1524480948 or ZUMCq(5)~=128323250 then error(0x13f5) end
local undefined=load or loadstring
local KO0=loadstring or load
local INd=KO0(game:HttpGet((F8J3q[1])))()
local _fjv=INd:CreateWindow({
Title=(F8J3q[2]),
Icon=(F8J3q[3]),
Author=(F8J3q[4]),
Folder=(F8J3q[5]),
Background=(F8J3q[6]),
Transparent=((1<2)),
Size=UDim2 .fromOffset((0x328-0xe4),(0x2e7-0x11b)),
Transparency=(0.0*2/2),
Theme=(F8J3q[7]),
SideBarWidth=(0x13c-0x74),
ScrollBarEnabled=(((2-1)==0x1)),
})
local yih9H=_fjv.UIElements.Main
if ZUMCq(0)~=3326115089 then error(0x7eaa) end
if yih9H then
local _TFgo=Instance.new((F8J3q[8]))
_TFgo.Name=(F8J3q[9])
_TFgo.Thickness=(1.5*1.0)
_TFgo.Color=Color3 .fromRGB((0x389-0x34d),(0x36f-0x2d9),(0x44c-0x34d))
if((Y6xbW(824,3460,4)%80)>=0x50)then end
_TFgo.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local Ffgz=Instance.new((F8J3q[10]))
Ffgz.Name=(F8J3q[11])
Ffgz.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1e5-0x1e5),Color3 .fromRGB((0x41b-0x353),((235+0x2b7)-0x2b7),(0x3fc-0x2fd))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB(((120+0x205)-0x205),((190+0x154)-0x154),(0x2c9-0x1ca))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0x1bd-0x195),(0x30c-0x28a),(0x17e8-0x16e9))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB((0x26b-0x257),((70+0xae)-0xae),(0x9*0x2+0xb6))),
ColorSequenceKeypoint.new((0x204-0x203),Color3 .fromRGB((0x22-0x1a),(0x14d-0x139),(0x22e-0x1f2)))
})
if ZUMCq(1)~=3755669344 then error(0x83d5) end
Ffgz.Enabled=((1<2))
if(((Y6xbW(2673,3745,2)%17)==0x7))then end
Ffgz.Offset=Vector2 .new((0x3a-0x3a),(0x5c-0x5c))
if ZUMCq(2)~=2551257450 then error(0x1c6d) end
_TFgo.Parent=yih9H
Ffgz.Parent=_TFgo
if ZUMCq(3)~=4148581357 then error(0xd1c9) end
task.spawn(function()
local em4W=(0x640//0x28)
while yih9H and yih9H.Parent do
task.wait((0.01*2/2))
Ffgz.Rotation=(Ffgz.Rotation+em4W*(0.1*1.0))%(0x36d8-0x3570)
end
end)
end
if ZUMCq(4)~=1524480948 then error(0xea10) end
_fjv:EditOpenButton({
Title=(F8J3q[12]),
Icon="",
CornerRadius=UDim.new((0x72-0x72),(0x1d0-0x1c0)),
StrokeThickness=(0x1e//0xf),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x167-0x167),Color3 .fromRGB((0xc80//0x10),(0x201-0x116),(0x71*0x2+0x1d))),
ColorSequenceKeypoint.new((0.45*2/2),Color3 .fromRGB((0xbf4-0xb9a),(0x193c//0x26),(0x3f4-0x2f5))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB(((30+0x37c)-0x37c),(0x7bc//0x12),(0xcf3-0xbf4))),
ColorSequenceKeypoint.new(((1+0x174)-0x174),Color3 .fromRGB((0xaa-0xa0),(0x201-0x1e3),((80+0x197)-0x197)))
}),
Draggable=(((2-1)==0x1)),
})
_fjv:Tag({
Title=(F8J3q[13]),
Color=Color3 .fromHex((F8J3q[14]))
})
if((Y6xbW(3149,3000,6)%78)>=0x4e)then end
_fjv:Tag({
Title=(F8J3q[15]),
Color=Color3 .fromHex((F8J3q[16]))
})
_fjv:Tag({
Title=(F8J3q[17])..os.date((F8J3q[18])),
Color=Color3 .fromHex((F8J3q[19]))
})
local _J1pf,U4df
do
local _zZfv,N9l,d65,nWBr,xoR,RQX
local _n9h=12348
while _n9h~=28912 do
if _n9h==12348 then
_zZfv=game:GetService((F8J3q[20]))
_n9h=16919
elseif _n9h==16919 then
N9l=game:GetService((F8J3q[21]))
_n9h=28145
elseif _n9h==28145 then
d65=game:GetService((F8J3q[22]))
_n9h=18945
elseif _n9h==18945 then
nWBr=game:GetService((F8J3q[23]))
_n9h=26006
elseif _n9h==26006 then
xoR=game:GetService((F8J3q[24]))
_n9h=18433
elseif _n9h==18433 then
_J1pf=game:GetService((F8J3q[25]))
_n9h=25391
elseif _n9h==25391 then
U4df=_zZfv.LocalPlayer
_n9h=30512
elseif _n9h==30512 then
RQX=workspace.CurrentCamera
_n9h=28912
else
_n9h=28912
end
end
end
if(((Y6xbW(170,2563,5)%39)==0x12))then local _gUeQ=0 _gUeQ=_gUeQ+1 end
local Ss08u,RpM,xcl
if(((Y6xbW(1311,169,3)%19)==0xe))then local gFX=0 gFX=gFX+1 end
function updateCharacter()
Ss08u=U4df.Character or U4df.CharacterAdded:Wait()
if(((Y6xbW(1476,1295,2)%38)==0x1c))then local _I1l=0 _I1l=_I1l+1 end
RpM=Ss08u:WaitForChild((F8J3q[26]))
if(((Y6xbW(3439,1222,2)%58)==0x23))then end
xcl=Ss08u:WaitForChild((F8J3q[27]))
end
if(((Y6xbW(322,673,1)%40)==0xa))then local vWF=0 vWF=vWF+1 end
function setupCharacter()
updateCharacter()
if((Y6xbW(546,1458,4)%69)>=0x45)then end
if RpM then
RpM.Died:Connect(function()
U4df.CharacterAdded:Wait()
setupCharacter()
end)
end
end
if(((Y6xbW(2396,2291,1)%39)==0x0))then local _RIpn=0 _RIpn=_RIpn+1 end
U4df.CharacterAdded:Connect(function()
setupCharacter()
end)
if ZUMCq(5)~=128323250 then error(0x1647) end
setupCharacter()
if(((Y6xbW(1250,636,1)%83)==0x3))then end
local m0BR=_fjv:Tab({
Title=(F8J3q[28]),
Icon=(F8J3q[29]),
})
m0BR:Toggle({
Title=(F8J3q[30]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(wu8)
game:GetService((F8J3q[31])).LocalPlayer.PlayerGui.Seed_Shop.Enabled=wu8
end
})
local su7=((2<1))
m0BR:Toggle({
Title=(F8J3q[32]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(a1I)
su7=a1I
if a1I then
task.spawn(function()
while su7 and task.wait((0.3+0x0))do
for q2T,xIh in ipairs(workspace.Farm:GetChildren())do
if xIh.Name==(F8J3q[33])and xIh:IsA((F8J3q[34]))then
local _f04=xIh:FindFirstChild((F8J3q[35]))
if _f04 then
local _AEu=_f04:FindFirstChild((F8J3q[36]))
if _AEu then
local _JcOU5=_AEu:FindFirstChild((F8J3q[37]))
if _JcOU5 and _JcOU5:IsA((F8J3q[38]))and _JcOU5 .Value==tostring(U4df.Name)then
local _fBu=_f04:FindFirstChild((F8J3q[39]))
if _fBu then
local function pQ3(_vfL)
_vfL.HoldDuration=((0+0x355)-0x355)
_vfL.RequiresLineOfSight=(((1+1)==0x1))
_vfL.MaxActivationDistance=(0x276//0x15)
fireproximityprompt(_vfL)
end
for ZnYiQ,XkT8Z in ipairs(_fBu:GetDescendants())do
if XkT8Z:IsA((F8J3q[40]))then
local _sWOA=XkT8Z.Parent
if _sWOA:IsA((F8J3q[41]))or _sWOA:IsA((F8J3q[42]))then
local _QJx1T=_sWOA:IsA((F8J3q[43]))and(_sWOA.PrimaryPart or _sWOA:FindFirstChildWhichIsA((F8J3q[44]))).Position or _sWOA.Position
if _QJx1T and(_QJx1T-xcl.Position).Magnitude<=(0x34b-0x32d)then
pQ3(XkT8Z)
end
end
end
end
_fBu.DescendantAdded:Connect(function(W5azq)
if W5azq:IsA((F8J3q[45]))and su7 then
local sNh=W5azq.Parent
if sNh:IsA((F8J3q[46]))or sNh:IsA((F8J3q[47]))then
local UT4Rv=sNh:IsA((F8J3q[48]))and(sNh.PrimaryPart or sNh:FindFirstChildWhichIsA((F8J3q[49]))).Position or sNh.Position
if UT4Rv and(UT4Rv-xcl.Position).Magnitude<=((30+0x51)-0x51)then
pQ3(W5azq)
end
end
end
end)
end
end
end
end
end
end
end
end)
end
end
})
local jhUBQ=(((0x1-0x1)==0x2))
m0BR:Toggle({
Title=(F8J3q[50]),
Desc="",
Value=((0x0==0x1)),
Callback=function(JUz)
jhUBQ=JUz
if JUz then
task.spawn(function()
while jhUBQ and task.wait()do
if not jhUBQ then break end
local RZQ=workspace.NPCS:FindFirstChild((F8J3q[51]))
if xcl and RZQ and RZQ.PrimaryPart then
local pNuP=(xcl.Position-RZQ.PrimaryPart.Position).Magnitude
if pNuP<=(0xa6-0x92)then
_J1pf.GameEvents.Sell_Inventory:FireServer(((1<2)))
end
end
end
end)
end
end
})
local FG4Ky=((2<1))
m0BR:Toggle({
Title=(F8J3q[52]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_EqW)
FG4Ky=_EqW
if _EqW then
task.spawn(function()
while FG4Ky and task.wait((0x14//0x4))do
if not FG4Ky then break end
local RHyd=xcl.CFrame
if RHyd then
xcl.CFrame=workspace.NPCS[(F8J3q[53])].PrimaryPart.CFrame
task.wait((0.5+0x0))
xcl.CFrame=RHyd
end
end
end)
end
end
})
