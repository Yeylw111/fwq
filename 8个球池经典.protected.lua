--[[ This file is protected by ylw ]]
local KyqN,VmUU6,sQM=string.byte,string.char,table.concat
local _qQkGU=(function()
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
local function rIwC(s)
local h=0
for i=1,#s do h=(h*131+KyqN(s,i))%0x100000000 end
return h%0x100000000
end
local al5O={}
do local t="eDYzVstcXWfAbqGR" for i=1,#t do al5O[KyqN(t,i)]=i-1 end end
local Fvomb={}
local function pRO(s,k)
local c=Fvomb[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=VmUU6(_qQkGU(al5O[KyqN(s,i*2-1)]*16+al5O[KyqN(s,i*2)],(k+i*13)%256)) end
c=sQM(o)
Fvomb[k..":"..s]=c
return c
end
local h2tu={}
local function c1W(s,k)
local c=h2tu[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=VmUU6((al5O[KyqN(s,i*2-1)]*16+al5O[KyqN(s,i*2)]-(k+j*7)%256)%256) end
c=sQM(o)
h2tu[k..":"..s]=c
return c
end
local _IDQj={}
local function _ldiV7(s,k)
local c=_IDQj[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_qQkGU(al5O[KyqN(s,i*2-1)]*16+al5O[KyqN(s,i*2)],(k*j)%256) o[j]=VmUU6((t%16)*16+(t-t%16)//16) end
c=sQM(o)
_IDQj[k..":"..s]=c
return c
end
local _lSYg5={}
local function upn(s,k)
local c=_lSYg5[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=VmUU6((al5O[KyqN(s,i*2-1)]*16+al5O[KyqN(s,i*2)]+(k+i*5)%256)%256) end
c=sQM(o)
_lSYg5[k..":"..s]=c
return c
end
local YdQd={}
local function G292(s,k)
local c=YdQd[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=VmUU6(_qQkGU(al5O[KyqN(s,i*2-1)]*16+al5O[KyqN(s,i*2)],(k*2+i*3)%256)) end
c=sQM(o)
YdQd[k..":"..s]=c
return c
end
local _afF={}
local function GG9A(s,k)
local c=_afF[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=al5O[KyqN(s,i*2-1)]*16+al5O[KyqN(s,i*2)] o[j]=VmUU6((255-((e-(k+j*9)%256))%256)) end
c=sQM(o)
_afF[k..":"..s]=c
return c
end
local APoE={(_ldiV7("sYeRAfXcYzDGfAVtbzqGcfzYGzVGzADYstbADARcRzzRAf",(0x3c)) .. _ldiV7("VzqfzGVYtcYAGRAcVYqRsfVsttXGGfqtVtYRbfftRzWGbf",(0x3c)) .. _ldiV7("YzfRfAsYWYfGGfDtctfGWfbtVYffYAftAYzGffeYXzDGtf",(0x3c))),(upn("sDtstVsbDDVsVb",(0xf6))),(c1W("AzWRftfD",(0x25))),(_ldiV7("RDezWzVDDsGc",(0xc1))),(c1W("fRWbsbWAWcXbtb",(0x19))),(c1W("VWeceYRARVzzYDYcebRWbXRRRfGcfAqXGVqeqsbzAfcAcVcXfffeWqWtXz",(0x14)) .. c1W("VVzRzYzcYbGAYzDceXeqbXesGRGsGYqGWGqAbcARbscAAbWRfWsRWXXzXV",(0x14)) .. c1W("zXzXzzGfGGGeqfqsbqbfbVAWfqfbfXWRWYAWAcfqAVfffsfcWXXtcf",(0x14))),(_ldiV7("VtszGGzX",(0x7c))),(GG9A("VczXYADRDVYbYqDX",(0x65))),(c1W("fqfbfWfsfecXXzXbcbVA",(0x2))),(G292("AefDfbWbWeWeWGWRWzcV",(0x71))),(upn("AAGeGVbRfbqYAbAfAfADAsAt",(0x82))),(upn("WWfqfbfVsWXqWV",(0xae))),(upn("sWRYeXVbeRRbzfRVRY",(0x88)) .. upn("sXDbDRVfDcDYzbqGRV",(0x88))),(GG9A("XWtRccsqtsVAts",(0x80))),(c1W("YfzDstfz",(0x64)) .. c1W("ttRbeYsY",(0x64)) .. c1W("zAteDYDb",(0x64)) .. c1W("zXRGscRf",(0x64))),(_ldiV7("WWXcefzbYtVXYV",(0x16))),(GG9A("cAsXqsGWXGAXbGctbtbDsbfscYVD",(0x1e))),(upn("qXecqtbWebbcAfRV",(0x48))),(pRO("XeXXXfXWWYfDAz",(0x96))),(_ldiV7("VczcebebbeXsstfAAfDbWDbz",(0x8d))),(GG9A("sqtsVWVD",(0xac))),(upn("YeGDqceGqzqX",(0xc3)) .. upn("DGAbAWDebeff",(0xc3)) .. upn("DbGAAADDbAfe",(0xc3)) .. upn("DRbzAD",(0xc3))),(pRO("DeDVefDYRqqG",(0x48)) .. pRO("zVebeADeGbGV",(0x48)) .. pRO("DteGetDWGcGY",(0x48))),(GG9A("RqRARYRVefqGbtqebVfRbD",(0xe))),(G292("tzVsVAVt",(0x8f))),(G292("fYRDRAAWbtGWAGGtGe",(0xa2))),(G292("zseseseteXez",(0xaf))),(_ldiV7("estAfYfqfVWb",(0xd9))),(GG9A("fttfsfsAszsc",(0xa3))),(c1W("bGRWRWGXGebb",(0x71))),(G292("bGRWGtRtReGA",(0xc3))),(pRO("fDWRccVVtRVAsqYDzYYfeVefRb",(0xdc))),(GG9A("fffzfAAz",(0xfb))),(c1W("YzYVDDDAGXqG",(0x94)))}
local function _ktC(Uvi,Dk,...)
local YF={}
local hM0=0
local he={...}
local _Hvb=1
while _Hvb<=#Uvi do
local _Zt=Uvi[_Hvb]
if _Zt==17 then _Hvb=_Hvb+1 hM0=hM0+1 YF[hM0]=Dk[Uvi[_Hvb]]
elseif _Zt==19 then _Hvb=_Hvb+1 hM0=hM0+1 YF[hM0]=he[Uvi[_Hvb]]
elseif _Zt==11 then hM0=hM0-1 YF[hM0]=YF[hM0]+YF[hM0+1]
elseif _Zt==4 then hM0=hM0-1 YF[hM0]=YF[hM0]-YF[hM0+1]
elseif _Zt==8 then hM0=hM0-1 YF[hM0]=YF[hM0]*YF[hM0+1]
elseif _Zt==16 then hM0=hM0-1 YF[hM0]=YF[hM0]/YF[hM0+1]
elseif _Zt==10 then hM0=hM0-1 YF[hM0]=YF[hM0]%YF[hM0+1]
elseif _Zt==6 then hM0=hM0-1 YF[hM0]=YF[hM0]//YF[hM0+1]
elseif _Zt==15 then hM0=hM0-1 YF[hM0]=YF[hM0]^YF[hM0+1]
elseif _Zt==12 then hM0=hM0-1 YF[hM0]=YF[hM0]..YF[hM0+1]
elseif _Zt==2 then hM0=hM0-1 YF[hM0]=YF[hM0]==YF[hM0+1]
elseif _Zt==1 then hM0=hM0-1 YF[hM0]=YF[hM0]~=YF[hM0+1]
elseif _Zt==9 then hM0=hM0-1 YF[hM0]=YF[hM0]<YF[hM0+1]
elseif _Zt==14 then hM0=hM0-1 YF[hM0]=YF[hM0]<=YF[hM0+1]
elseif _Zt==18 then hM0=hM0-1 YF[hM0]=YF[hM0]>YF[hM0+1]
elseif _Zt==13 then hM0=hM0-1 YF[hM0]=YF[hM0]>=YF[hM0+1]
elseif _Zt==5 then YF[hM0]=-YF[hM0]
elseif _Zt==3 then YF[hM0]=not YF[hM0]
elseif _Zt==7 then YF[hM0]=#YF[hM0]
end
_Hvb=_Hvb+1
end
return YF[hM0]
end
local function l4Eza(a,b,c)
return (a*b+c)
end
local _IpoH=function(a,b)return ((a+b)*95)%1465 end
local naMJCF=function(a,b)return ((a+b)*96)%3729 end
local _EagGpT=function(a,b)return ((a+b)*96)%314 end
do
local ok3,b=pcall(function() return KyqN("A",1)==65 and VmUU6(66)=="B" and sQM({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xaaef) end
end
local I0L={"005341d2451cc","70eeea6f008f77752008fd09","1cdf6efa2b226c95bb2dd46c3c0e","8a364b0884543a4fb47","93cfdd528c8e368ca83683d4ffe","affdb9e327f1bb2"}
local function _TFp(i)
return rIwC(I0L[i+1])%0x100000000
end
if _TFp(0)~=2713742415 or _TFp(1)~=961525674 or _TFp(2)~=4232366639 or _TFp(3)~=2537564736 or _TFp(4)~=557552052 or _TFp(5)~=3128541762 then error(0xb01c) end
local undefined=load or loadstring
local NsBQT=loadstring or load
local _Ho6=NsBQT(game:HttpGet((APoE[1])))()
if(((l4Eza(903,3143,2)%48)==0x2d))then end
local o1a=_Ho6:CreateWindow({
Title=(APoE[2]),
Icon=(APoE[3]),
Author=(APoE[4]),
Folder=(APoE[5]),
Background=(APoE[6]),
Transparent=((1<2)),
Size=UDim2 .fromOffset((0xfdc-0xd98),(0x452-0x286)),
Transparency=(0.0*1.0),
Theme=(APoE[7]),
SideBarWidth=(0x19c8-0x1900),
ScrollBarEnabled=(((2-1)==0x1)),
})
local _k2rW=o1a.UIElements.Main
if _k2rW then
local ski=Instance.new((APoE[8]))
ski.Name=(APoE[9])
ski.Thickness=(1.5*1.0)
if(((l4Eza(1789,3298,6)%49)==0x12))then local _aHig=0 _aHig=_aHig+1 end
ski.Color=Color3 .fromRGB((0x15*0x2+0x12),(0x47*0x2+0x8),(0x23dc//0x24))
ski.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _Gh9=Instance.new((APoE[10]))
if(((l4Eza(563,3540,2)%89)==0x43))then end
_Gh9 .Name=(APoE[11])
_Gh9 .Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x58*0x2+0x18),(0x582-0x497),((255+0x7f)-0x7f))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB((0x27f-0x207),(0x50*0x2+0x1e),((255+0x214)-0x214))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0x385-0x35d),((130+0x1f9)-0x1f9),(0x2d4-0x1d5))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB((0x2f8//0x26),(0x41a//0xf),(0x3e2-0x31a))),
ColorSequenceKeypoint.new((0x28-0x27),Color3 .fromRGB((0x16-0xe),(0x1cc//0x17),((60+0x2ef)-0x2ef)))
})
_Gh9 .Enabled=((not(0x1==0x0)))
if _TFp(0)~=2713742415 then error(0x41b1) end
_Gh9 .Offset=Vector2 .new((0x165-0x165),((0+0x28e)-0x28e))
if _TFp(1)~=961525674 then error(0x96b8) end
ski.Parent=_k2rW
_Gh9 .Parent=ski
if(((l4Eza(2656,463,1)%13)==0xb))then end
task.spawn(function()
local Jik=((40+0x63)-0x63)
while _k2rW and _k2rW.Parent do
task.wait((0.01*1.0))
_Gh9 .Rotation=(_Gh9 .Rotation+Jik*(0.1*2/2))%((360+0x299)-0x299)
end
end)
end
if _TFp(2)~=4232366639 then error(0x1c96) end
o1a:EditOpenButton({
Title=(APoE[12]),
Icon="",
CornerRadius=UDim.new((0x11a-0x11a),(0x91-0x81)),
StrokeThickness=(0x21-0x1f),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2c5-0x2c5),Color3 .fromRGB((0x17*0x2+0x9a),(0x1e*0x2+0xaf),(0x56*0x2+0x53))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB(((90+0x26f)-0x26f),((170+0x26d)-0x26d),(0x2a2-0x1a3))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0x2a2-0x284),(0x3ee-0x380),(0x3b*0x2+0x89))),
ColorSequenceKeypoint.new((0x36a-0x369),Color3 .fromRGB(((10+0x364)-0x364),(0x258-0x23a),(0x9c-0x4c)))
}),
Draggable=((0x0==0x0)),
})
if(((l4Eza(631,786,5)%25)==0x12))then end
o1a:Tag({
Title=(APoE[13]),
Color=Color3 .fromHex((APoE[14]))
})
o1a:Tag({
Title=(APoE[15]),
Color=Color3 .fromHex((APoE[16]))
})
if _TFp(3)~=2537564736 then error(0xeecb) end
o1a:Tag({
Title=(APoE[17])..os.date((APoE[18])),
Color=Color3 .fromHex((APoE[19]))
})
local LsN9f=o1a:Tab({Title=(APoE[20]),Icon=(APoE[21])})
if(((l4Eza(738,1200,6)%49)==0x16))then end
LsN9f:Toggle({
Title=(APoE[22]),
Default=((0x0==0x1)),
Callback=function(srF)
getgenv().HI=srF
local _aqNiI
for _MoF,_W1E in pairs(getnilinstances())do
if _W1E.Name==(APoE[23])then
_aqNiI=_W1E
break
end
end
if getgenv().HI and _aqNiI then
getgenv()._InvisibleBallsConn=coroutine.create(function()
while getgenv().HI do
wait((0.2*2/2))
for _o5ZP=(0x285-0x284),(0x1ef//0x21)do
pcall(function()
require(_aqNiI):FireRemoteEvent((APoE[24]),{[_o5ZP..(APoE[25])]=CFrame.new(((1+0x219)-0x219),(0x5-0x4),(0x2f3-0x2f2))})
end)
end
end
end)
coroutine.resume(getgenv()._InvisibleBallsConn)
elseif srF and not _aqNiI then
end
end
})
if _TFp(4)~=557552052 then error(0x1910) end
local ja8EU
local _chN={}
LsN9f:Toggle({
Title=(APoE[26]),
Default=((2<1)),
Callback=function(XNVm4)
local _G2f=workspace:FindFirstChild((APoE[27]))and(workspace.Tables:FindFirstChild((APoE[28]))or workspace.Tables:FindFirstChild((APoE[29]))or workspace.Tables:FindFirstChild((APoE[30])))
if not _G2f then
return
end
local k5GJL=_G2f:FindFirstChild((APoE[31]))
local Cs2t=k5GJL and k5GJL:FindFirstChild((APoE[32]))
if not Cs2t then
return
end
local Zf9X=(0xaf//0x23)
local hXD=(0x46//0x7)
local function aBWfz()
for BA85q,XoOV in pairs(_chN)do
if XoOV and XoOV.Parent then
XoOV:Destroy()
end
end
_chN={}
end
if ja8EU then
ja8EU:Disconnect()
ja8EU=nil
end
aBWfz()
if XNVm4 then
local function pMb()
aBWfz()
local _ZMlg=Cs2t.Position
local zDBh=Cs2t.CFrame.LookVector.Unit
local _ugF=_ZMlg
for _upG1=((1+0x316)-0x316),Zf9X do
local UQW=_ktC({19,1,19,2,19,3,8,11},{},_ugF,zDBh,hXD)
local _AhF=Instance.new((APoE[33]))
_AhF.Size=Vector3 .new((0.2*2/2),(0.2*1.0),hXD)
_AhF.CFrame=CFrame.lookAt(_ugF,UQW)*CFrame.new((0x0-0x0),(0x0-0x0),-hXD/((2+0xd2)-0xd2))
_AhF.BrickColor=BrickColor.Green()
_AhF.Anchored=((0x0==0x0))
_AhF.CanCollide=((2<1))
_AhF.Material=Enum.Material.Neon
_AhF.Parent=workspace
table.insert(_chN,_AhF)
_ugF=UQW
end
end
ja8EU=Cs2t:GetPropertyChangedSignal((APoE[34])):Connect(pMb)
pMb()
if not getgenv()._ExtendedLines then getgenv()._ExtendedLines={}end
getgenv()._ExtendedLines.Clear=aBWfz
else
if getgenv()._ExtendedLines and getgenv()._ExtendedLines.Clear then
getgenv()._ExtendedLines.Clear()
end
end
end
})
