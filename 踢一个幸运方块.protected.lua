--[[ This file is protected by ylw ]]
local uq0Mt,kKOcG,GEILk=string.byte,string.char,table.concat
local HHHV=(function()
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
local function _f6EQI(s)
local h=0
for i=1,#s do h=(h*131+uq0Mt(s,i))%0x100000000 end
return h%0x100000000
end
local uTV={}
do local t="tfDWRzqVbYseAXGc" for i=1,#t do uTV[uq0Mt(t,i)]=i-1 end end
local EWDZM={}
local function Wvpd(s,k)
local c=EWDZM[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=kKOcG(HHHV(uTV[uq0Mt(s,i*2-1)]*16+uTV[uq0Mt(s,i*2)],(k+i*13)%256)) end
c=GEILk(o)
EWDZM[k..":"..s]=c
return c
end
local ZZK={}
local function lApD(s,k)
local c=ZZK[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=kKOcG((uTV[uq0Mt(s,i*2-1)]*16+uTV[uq0Mt(s,i*2)]-(k+j*7)%256)%256) end
c=GEILk(o)
ZZK[k..":"..s]=c
return c
end
local _e7nQ={}
local function xNo7(s,k)
local c=_e7nQ[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=HHHV(uTV[uq0Mt(s,i*2-1)]*16+uTV[uq0Mt(s,i*2)],(k*j)%256) o[j]=kKOcG((t%16)*16+(t-t%16)//16) end
c=GEILk(o)
_e7nQ[k..":"..s]=c
return c
end
local _DI9={}
local function _tsS(s,k)
local c=_DI9[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=kKOcG((uTV[uq0Mt(s,i*2-1)]*16+uTV[uq0Mt(s,i*2)]+(k+i*5)%256)%256) end
c=GEILk(o)
_DI9[k..":"..s]=c
return c
end
local wwaUN={}
local function MGpx(s,k)
local c=wwaUN[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=kKOcG(HHHV(uTV[uq0Mt(s,i*2-1)]*16+uTV[uq0Mt(s,i*2)],(k*2+i*3)%256)) end
c=GEILk(o)
wwaUN[k..":"..s]=c
return c
end
local PEbU={}
local function _Txgdq(s,k)
local c=PEbU[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=uTV[uq0Mt(s,i*2-1)]*16+uTV[uq0Mt(s,i*2)] o[j]=kKOcG((255-((e-(k+j*9)%256))%256)) end
c=GEILk(o)
PEbU[k..":"..s]=c
return c
end
local VDbeh={(xNo7("YDbccsbVGWYGGeRqbWzGesWDsWAGcefDfqReXecVeWecVs",(0xfc)) .. xNo7("bWzsVGRDsVsesceVtDzcYsRzDqtGDsXqtqsctssqeWfGts",(0xfc)) .. xNo7("GWDcGezDzDDGssfqWqDGzsAqtDDsGesqcDeGqstDAWYGss",(0xfc))),(Wvpd("YAebbWYfDRRbVe",(0xc3))),(Wvpd("tWctczGc",(0x69))),(lApD("WeDYDcAcDftW",(0x9a))),(_tsS("qbVAVeVWDbzAqW",(0xdf))),(_tsS("fYDtfefDftXDADeXctGXcWGDGsXDYYAYXtAYbqseeDAfscezqsqzqtzYbcbYVAbzRtVGqbVYDAqszbzRzAfWRV",(0x4a)) .. _tsS("fqtXtefzAAtzcRcVcVeWGbGVXqXVXtAzAzAeAGAteYeVsRsDYbqzqqqWzeztztRcRYRtWAWzDcWfDfzGzVRe",(0x4a))),(xNo7("bGbXtsAs",(0x8e))),(Wvpd("zXzAVfzeRGDqWXtq",(0xfb))),(_tsS("XctRtbcWXAcbcfGYGtXz",(0x5e))),(Wvpd("bDsXeqbAqsVARAzVzfWb",(0xca))),(Wvpd("cXstsAbWeRVDqAVGRGzfDcWs",(0xb2))),(Wvpd("eWqYVtRtfWfYDb",(0xf2))),(MGpx("ccYbbtAsYz",(0x8b)) .. MGpx("eecYeebzAt",(0x8b)) .. MGpx("eVsscYYsYX",(0x8b)) .. MGpx("cGYDeq",(0x8b))),(_Txgdq("bGVRVAqDqsztqs",(0x85))),(_Txgdq("DDGXfctbXWDGGXebcfXDYY",(0x79)) .. _Txgdq("WeDAXecGfbectAXRsDAY",(0x79))),(_Txgdq("cqGXAGAzeAeWAX",(0xe8))),(MGpx("VDDVtGRzDsDeRcWefYzeDDtAbfYG",(0xca))),(_tsS("RtqcWGWfVRDcDDzA",(0xe0))),(_tsS("VYbYbWbsbVbDVs",(0xa5))),(_tsS("sYAtetAWsseDsG",(0xa2))),(_Txgdq("qzzGRcWYWRWbRffXtXDV",(0x71))),(_tsS("tGfADtfXfYtttqXGcGce",(0x43)) .. _tsS("DXDVcetsfDtttfcstD",(0x43))),(lApD("DbDzfWcY",(0xa0)) .. lApD("Wtfqffft",(0xa0)) .. lApD("WttbfDtA",(0xa0)) .. lApD("DWfqDtfq",(0xa0)) .. lApD("tA",(0xa0))),(MGpx("stYfbfYX",(0xf5)) .. MGpx("bbbRbWYs",(0xf5)) .. MGpx("bAYWYqsz",(0xf5)) .. MGpx("bbbDbzYc",(0xf5)) .. MGpx("bGYz",(0xf5))),(Wvpd("RWzWzRzeDztetttttYGzcsAW",(0xa))),(_tsS("zGVDqsqbqRqVzY",(0xf2))),(_Txgdq("eRssYRYAbAYb",(0xe3))),(lApD("esszstYWYqbVVGqq",(0xf))),(_Txgdq("AceceYsbsDsbeq",(0xfc))),(lApD("qsqcWszGRszVWbWAfY",(0xc2))),(MGpx("DRfefqfWDGtGGqcqGqGGGbGW",(0xb6))),(MGpx("zqqeVfRVzV",(0x8b))),(Wvpd("XGXAetbAsebRYYqAzfzVRezzWA",(0x9f))),(_tsS("XtGsGVXeAYXtAV",(0x7f))),(_tsS("RDzcRcReRX",(0x6))),(xNo7("RGcqcGDqWA",(0xe8))),(xNo7("GVYcAqGX",(0xe8))),(_tsS("zYVbqVqbqfWYqVqfzAzDRA",(0xeb))),(_tsS("qGYqYtYDbe",(0xcf))),(xNo7("WWXRVGtXztsD",(0xfc))),(_Txgdq("fsceADcYtGssXAcqbA",(0x6c))),(_Txgdq("sqbcbYVbVW",(0xde))),(_Txgdq("qtYfDWqWqcteDAzVctDsteXD",(0xb2))),(_tsS("tfAAefGcbAeeGtbtYtXRqsYc",(0xe2))),(MGpx("RbRYDGWqDW",(0x1c))),(_tsS("tftXtYtcce",(0x51))),(_tsS("RXGbtqWGXGGsWDcXGDDteXGA",(0x93))),(MGpx("qWVXqc",(0x8b))),(_tsS("ccYYeVGXbXsqGfsAYfAcqAYe",(0xe4))),(lApD("VezqsAqVRDYqzRDsbR",(0x95)) .. lApD("bczRseqfVtYYWqRRbR",(0x95))),(_Txgdq("DsDbAYfccsssGDcVYWAzXcVz",(0x55)) .. _Txgdq("tcDXAYtccVsGcecsbcGDXcVR",(0x55))),(Wvpd("RqWAqDWtqbRVfzse",(0xa1)) .. Wvpd("DbzGRVRWteqbVfGt",(0xa1)) .. Wvpd("DYWRDXVtVRtsVqeb",(0xa1))),(lApD("zcqWbXRbztVV",(0x8b))),(MGpx("zszfRzzWRs",(0x95))),(lApD("GVGefzXtXbcc",(0x13))),(Wvpd("XXcDcseYXYXWqcfWDWRsfAVA",(0x2b))),(_Txgdq("eqeesfsXbG",(0xfd))),(MGpx("YRsGstebss",(0xe0))),(lApD("cYRXGAGWWY",(0x4c)) .. lApD("zqGeGfRWce",(0x4c)) .. lApD("fVfcRqfzcY",(0x4c)) .. lApD("tetcWY",(0x4c))),(xNo7("qsRVtttX",(0x8b))),(Wvpd("DAcqGVcfAXXRsc",(0x6b))),(xNo7("fGzsXbXG",(0x50)) .. xNo7("RbqGDscb",(0x50)) .. xNo7("ceYsXGqb",(0x50)) .. xNo7("DGVsXetG",(0x50)) .. xNo7("tste",(0x50))),(xNo7("AAsbXDVDtAtGzqXtXs",(0x54)) .. xNo7("zGceDDVDXctGRVADDs",(0x54))),(Wvpd("RzDbtADWqcVVteVfYVcXsfYD",(0x93))),(xNo7("ccXYVtGeDWtAqRDG",(0x19))),(MGpx("cWbzYYcVbtYXADsteDXbetbe",(0x9))),(_Txgdq("ebGYVeeeAVqWsYVeRYqGYqDX",(0xa))),(xNo7("GVqtesWRscqYDDbX",(0xba))),(_tsS("fqDDfGDRft",(0x3c))),(xNo7("qXfRzbDzqWtcAteebDtcfqeY",(0x37))),(_Txgdq("DWeccftesf",(0x81)) .. _Txgdq("AzcXfDsAGf",(0x81)) .. _Txgdq("tfGVeWtqGb",(0x81)) .. _Txgdq("cAcGsD",(0x81))),(Wvpd("zXzYWctYWffz",(0x22)) .. Wvpd("RXzzWeDDteDD",(0x22)) .. Wvpd("RsRXWAWWfttR",(0x22))),(MGpx("GbezsGcXYfeqARsGbVAWsXsc",(0x86))),(xNo7("XbDDWWYsWcVDGYGGzz",(0xb)) .. xNo7("tYcWfWeeWceDseeGzz",(0xb))),(MGpx("eYGeGGbXGf",(0x2e)) .. MGpx("cVbeAVGGbG",(0x2e)) .. MGpx("XtcRbAGccs",(0x2e)) .. MGpx("esXsGR",(0x2e))),(xNo7("RResXWXbDf",(0x17))),(_tsS("cXYVezGe",(0xe6)) .. _tsS("YcebcRsb",(0xe6)) .. _tsS("YeczYsYA",(0xe6)) .. _tsS("cGYVYAGe",(0xe6)) .. _tsS("AXYf",(0xe6))),(Wvpd("WXqzRzfYbWeG",(0xc8)) .. Wvpd("WARtqYfYbqbt",(0xc8)) .. Wvpd("WAqzVGfYefYV",(0xc8)))}
local function Nwkk(a,b,c)
return (a*b+c)
end
local Bwr=function(a,b)return ((a+b)*66)%1480 end
local _RsIIm=function(a,b)return (a*6+b)%3581 end
local jMZ=function(a,b)return (a*96+b)%1114 end
do
local ok3,b=pcall(function() return uq0Mt("A",1)==65 and kKOcG(66)=="B" and GEILk({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xcf24) end
end
local _uip={"ec060be8feba7649a","ce5a1a21f7dca7c37475dd72617","a2eefa03b083eb4e9791bf420","d8726e2817d9d133720"}
local function qemX(i)
return _f6EQI(_uip[i+1])%0x100000000
end
if qemX(0)~=1024819694 or qemX(1)~=156734011 or qemX(2)~=3259465878 or qemX(3)~=3434679229 then error(0xf165) end
local undefined=load or loadstring
local _pa7J=loadstring or load
local ew7s=_pa7J(game:HttpGet((VDbeh[1])))()
local _Eyy=ew7s:CreateWindow({
Title=(VDbeh[2]),
Icon=(VDbeh[3]),
Author=(VDbeh[4]),
Folder=(VDbeh[5]),
Background=(VDbeh[6]),
Transparent=((0x0==0x0)),
Size=UDim2 .fromOffset((0x44*0x2+0x1bc),(0xb7*0x2+0x5e)),
Transparency=(0.0+0x0),
Theme=(VDbeh[7]),
SideBarWidth=(0x2d0-0x208),
ScrollBarEnabled=((0x0==0x0)),
})
if(((Nwkk(1837,3247,2)%57)==0x18))then local _rjl4=0 _rjl4=_rjl4+1 end
local CFkOp=_Eyy.UIElements.Main
if qemX(0)~=1024819694 then error(0x2e40) end
if CFkOp then
local _wDJaB=Instance.new((VDbeh[8]))
if qemX(1)~=156734011 then error(0xa1af) end
_wDJaB.Name=(VDbeh[9])
if qemX(2)~=3259465878 then error(0x95ea) end
_wDJaB.Thickness=(1.5*1.0)
_wDJaB.Color=Color3 .fromRGB((0x367-0x32b),(0xea6-0xe10),(0x35b-0x25c))
_wDJaB.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((Nwkk(2545,534,4)%79)==0xe))then local _VKi=0 _VKi=_VKi+1 end
local JSu=Instance.new((VDbeh[10]))
JSu.Name=(VDbeh[11])
if qemX(3)~=3434679229 then error(0x9ea4) end
JSu.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x19a-0x19a),Color3 .fromRGB((0x52*0x2+0x24),((235+0xa5)-0xa5),(0x24db//0x25))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB((0x12c0-0x1248),(0x21a-0x15c),(0x286-0x187))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0x280-0x258),(0x15*0x2+0x58),(0x2d*0x2+0xa5))),
ColorSequenceKeypoint.new((0.8*1.0),Color3 .fromRGB((0xee-0xda),(0x3d4-0x38e),(0x16a8-0x15e0))),
ColorSequenceKeypoint.new(((1+0x2f7)-0x2f7),Color3 .fromRGB((0x2*0x2+0x4),(0x2d0//0x24),(0x1a4//0x7)))
})
if(((Nwkk(566,2692,4)%69)==0x39))then local P1Z=0 P1Z=P1Z+1 end
JSu.Enabled=((0x0==0x0))
if qemX(0)~=1024819694 then error(0x4066) end
JSu.Offset=Vector2 .new(((0+0xd6)-0xd6),((0+0xa5)-0xa5))
_wDJaB.Parent=CFkOp
JSu.Parent=_wDJaB
if qemX(1)~=156734011 then error(0xdd66) end
task.spawn(function()
local _UTXl=(0x6a-0x42)
while CFkOp and CFkOp.Parent do
task.wait((0.01*2/2))
JSu.Rotation=(JSu.Rotation+_UTXl*(0.1*1.0))%(0xca8-0xb40)
end
end)
end
if((Nwkk(2995,2805,4)%77)>=0x4d)then end
_Eyy:EditOpenButton({
Title=(VDbeh[12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),((16+0x383)-0x383)),
StrokeThickness=(0x34//0x1a),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x27a-0x1b2),((235+0x323)-0x323),(0x43a-0x33b))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x7bc-0x762),(0x2dc-0x232),((255+0x356)-0x356))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0x2ef-0x2d1),(0x4ba-0x44c),(0x77*0x2+0x11))),
ColorSequenceKeypoint.new((0x266-0x265),Color3 .fromRGB(((10+0x1ac)-0x1ac),(0x2*0x2+0x1a),(0x730//0x17)))
}),
Draggable=(((2-1)==0x1)),
})
_Eyy:Tag({
Title=(VDbeh[13]),
Color=Color3 .fromHex((VDbeh[14]))
})
if((Nwkk(4012,3587,1)%22)>=0x16)then end
_Eyy:Tag({
Title=(VDbeh[15]),
Color=Color3 .fromHex((VDbeh[16]))
})
if(((Nwkk(2300,967,3)%23)==0x8))then local UG8=0 UG8=UG8+1 end
_Eyy:Tag({
Title=(VDbeh[17])..os.date((VDbeh[18])),
Color=Color3 .fromHex((VDbeh[19]))
})
if((Nwkk(773,2402,3)%73)>=0x49)then end
local WO53k=cloneref or function(BZXBy)return BZXBy end
local _V9L1R,_RZkEO,lu5nt,VSZ
do
local _ZtI,fGK,kA0
local Ahk=11535
while Ahk~=28434 do
if Ahk==11535 then
_ZtI=WO53k(game:GetService((VDbeh[20])))
Ahk=23121
elseif Ahk==23121 then
_V9L1R=_ZtI.LocalPlayer
Ahk=22633
elseif Ahk==22633 then
_RZkEO=WO53k(game:GetService((VDbeh[21])))
Ahk=9541
elseif Ahk==9541 then
lu5nt=WO53k(game:GetService((VDbeh[22])))
Ahk=11687
elseif Ahk==11687 then
VSZ=WO53k(game:GetService((VDbeh[23])))
Ahk=26950
elseif Ahk==26950 then
fGK=WO53k(game:GetService((VDbeh[24])))
Ahk=30101
elseif Ahk==30101 then
kA0=WO53k(game:GetService((VDbeh[25])))
Ahk=28434
else
Ahk=28434
end
end
end
local ZRNdA={Status=(VDbeh[26]),InGame=((not(0x0==0x0))),StatusChanged={Connect=function()end}}
local mNM,lRJ,Irj,_s16m,JoB
do
local oqzJ=15026
while oqzJ~=32589 do
if oqzJ==15026 then
mNM={}
oqzJ=26140
elseif oqzJ==26140 then
lRJ=nil
oqzJ=24947
elseif oqzJ==24947 then
Irj=nil
oqzJ=12420
elseif oqzJ==12420 then
_s16m=nil
oqzJ=20946
elseif oqzJ==20946 then
JoB=nil
oqzJ=32589
else
oqzJ=32589
end
end
end
if qemX(2)~=3259465878 then error(0x82c4) end
pcall(function()ZRNdA=require(VSZ.Modules.HandlerLoader.GameHandler)end)
if qemX(3)~=3434679229 then error(0xb1f4) end
pcall(function()mNM=VSZ[(VDbeh[27])][(VDbeh[28])][(VDbeh[29])]end)
pcall(function()lRJ=workspace.Areas.KickReady end)
if(((Nwkk(94,1111,3)%95)==0x45))then end
pcall(function()Irj=workspace.Waves end)
pcall(function()
local _eWk=_V9L1R:WaitForChild((VDbeh[30]))
_s16m=_eWk:WaitForChild((VDbeh[31]))
end)
pcall(function()
for L4VZ,dvj in ipairs(workspace.Plots:GetChildren())do
if dvj:GetAttribute((VDbeh[32]))==_V9L1R.Name then
JoB=dvj;break
end
end
end)
local function Icq(_fr6)
if qemX(0)~=1024819694 then error(0x6b77) end
pcall(function()mNM[(VDbeh[33])]:FireServer(_fr6 or(0x36f-0x36e))end)
end
local _RuXv
if qemX(1)~=156734011 then error(0x7cef) end
local function _cyz()
if(((Nwkk(762,399,3)%70)==0x18))then end
if _RuXv then pcall(function()_RuXv:Disconnect()end)end
if(((Nwkk(599,1947,2)%18)==0x1))then end
local DVZs3=_V9L1R.Character and _V9L1R.Character.HumanoidRootPart
if not DVZs3 then return end
_RuXv=_RZkEO.RenderStepped:Connect(function()
pcall(function()
if ZRNdA.Status~=(VDbeh[34])then
_RuXv:Disconnect();_RuXv=nil
return
end
local lLzk=Irj and Irj:FindFirstChildWhichIsA((VDbeh[35]))and Irj:FindFirstChildWhichIsA((VDbeh[36])):FindFirstChildWhichIsA((VDbeh[37]))
if not lLzk then return end
DVZs3 .CFrame=CFrame.new(lLzk.Position+Vector3 .new(((80+0x1ad)-0x1ad),(0xc0-0xc0),((0+0xfc)-0xfc)),lLzk.Position)
end)
end)
end
if qemX(2)~=3259465878 then error(0x393e) end
local function sdiL()
if(((Nwkk(3868,1772,1)%55)==0x9))then local u6t=0 u6t=u6t+1 end
if not _s16m then return end
pcall(function()
for bpeJ4,_Kalh5 in ipairs(_s16m:GetChildren())do
if _Kalh5:IsA((VDbeh[38]))and _Kalh5 .Name==(VDbeh[39])and _Kalh5 .Visible then
local xzrqe=_Kalh5 .AbsolutePosition+(_Kalh5 .AbsoluteSize/(0xa3-0xa1))
lu5nt:SendMouseButtonEvent(xzrqe.X,xzrqe.Y,((0+0x368)-0x368),(((2-1)==0x1)),game,(0x29a-0x29a))
lu5nt:SendMouseButtonEvent(xzrqe.X,xzrqe.Y,(0xc6-0xc6),((2<1)),game,(0x284-0x284))
break
end
end
end)
end
if((Nwkk(1035,927,4)%28)>=0x1c)then end
local function gjOIu()
if not JoB then return end
if(((Nwkk(260,1930,3)%38)==0x1d))then local _quj6=0 _quj6=_quj6+1 end
pcall(function()
local QyH=_V9L1R.Character and _V9L1R.Character.HumanoidRootPart
if not QyH then return end
for OtvY,m7a in ipairs(JoB.Buttons:GetChildren())do
firetouchinterest(QyH,m7a,(((2-1)==0x1)))
firetouchinterest(QyH,m7a,((2<1)))
end
end)
end
local _cPjK9=_Eyy:Section({Title=(VDbeh[40]),Opened=(((0x1+0x0)==0x1))})
local _Ux1i=_cPjK9:Tab({Title=(VDbeh[41]),Icon=(VDbeh[42])})
_Ux1i:Paragraph({
Title=(VDbeh[43]),
Desc=(VDbeh[44]),
Image=(VDbeh[45]),
ImageSize=(0x280//0x20),
Color=(VDbeh[46])
})
if(((Nwkk(635,2343,5)%26)==0x12))then local qrcF=0 qrcF=qrcF+1 end
_Ux1i:Divider()
_Ux1i:Button({
Title=(VDbeh[47]),
Icon=(VDbeh[48]),
Callback=function()Icq()end
})
local mbr=((2<1))
_Ux1i:Toggle({
Title=(VDbeh[49]),
Desc=(VDbeh[50]),
Value=((not(0x0==0x0))),
Callback=function(VTl7)
mbr=VTl7
if not VTl7 then return end
task.spawn(function()
while task.wait((0.4*1.0))and mbr do
pcall(function()
if ZRNdA.InGame then return end
local aSiug=_V9L1R.Character and _V9L1R.Character.HumanoidRootPart
if aSiug and lRJ then aSiug.CFrame=lRJ.CFrame end
Icq((0xf-0xe))
end)
end
end)
end
})
_Ux1i:Divider()
local wAM=nil
_Ux1i:Toggle({
Title=(VDbeh[51]),
Desc=(VDbeh[52]),
Value=(((0x1-0x1)==0x2)),
Callback=function(sLQq3)
if sLQq3 then
if not wAM and _s16m then
wAM=_s16m.DescendantAdded:Connect(sdiL)
end
sdiL()
else
if wAM then pcall(function()wAM:Disconnect()end);WeightBonus=nil end
end
end
})
local N0iO=_cPjK9:Tab({Title=(VDbeh[53]),Icon=(VDbeh[54])})
N0iO:Paragraph({
Title=(VDbeh[55]),
Desc=(VDbeh[56]),
Image=(VDbeh[57]),
ImageSize=(0xa*0x2+0x0),
Color=(VDbeh[58])
})
N0iO:Divider()
N0iO:Button({
Title=(VDbeh[59]),
Icon=(VDbeh[60]),
Callback=function()_cyz()end
})
if((Nwkk(365,2003,6)%22)>=0x16)then end
local CYOTX=(((1+1)==0x1))
pcall(function()
ZRNdA.StatusChanged:Connect(function()
if ZRNdA.Status==(VDbeh[61])and CYOTX then _cyz()end
end)
end)
N0iO:Toggle({
Title=(VDbeh[62]),
Desc=(VDbeh[63]),
Value=(((0x1-0x1)==0x2)),
Callback=function(kiY8K)
CYOTX=kiY8K
if not kiY8K and _RuXv then pcall(function()_RuXv:Disconnect()end);following=nil end
end
})
local uS3PT=_cPjK9:Tab({Title=(VDbeh[64]),Icon=(VDbeh[65])})
uS3PT:Paragraph({
Title=(VDbeh[66]),
Desc=(VDbeh[67]),
Image=(VDbeh[68]),
ImageSize=(0x1b8-0x1a4),
Color=(VDbeh[69])
})
if(((Nwkk(1802,3978,6)%94)==0x15))then local Mf2I=0 Mf2I=Mf2I+1 end
uS3PT:Divider()
if(((Nwkk(735,2197,4)%27)==0x16))then end
uS3PT:Toggle({
Title=(VDbeh[70]),
Desc=(VDbeh[71]),
Value=((not(0x0==0x0))),
Callback=function(_d3hE)
task.spawn(function()
while task.wait((0x2b7-0x2b1))do
if not _d3hE then break end
pcall(function()mNM[(VDbeh[72])]:FireServer()end)
end
end)
end
})
if qemX(3)~=3434679229 then error(0xe91a) end
uS3PT:Toggle({
Title=(VDbeh[73]),
Desc=(VDbeh[74]),
Value=(((1+1)==0x1)),
Callback=function(_zIXU)
pcall(function()
local _iUC2o=_V9L1R.Character and _V9L1R.Character.Humanoid
if _iUC2o then
local CLa=(0xb0-0xa0)
_iUC2o.WalkSpeed=_zIXU and(CLa*((2+0x173)-0x173))or CLa
end
end)
end
})
if qemX(0)~=1024819694 then error(0x9486) end
uS3PT:Divider()
uS3PT:Button({
Title=(VDbeh[75]),
Icon=(VDbeh[76]),
Callback=gjOIu
})
uS3PT:Toggle({
Title=(VDbeh[77]),
Desc=(VDbeh[78]),
Value=((not(0x0==0x0))),
Callback=function(s70Y)
task.spawn(function()
while task.wait((0xc6-0xc0))do
if not s70Y then break end
gjOIu()
end
end)
end
})
