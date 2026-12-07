--[[ This file is protected by ylw ]]
local ZhyI6,ak0OE,Y0k=string.byte,string.char,table.concat
local _Rhep=(function()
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
local function lTjaU(s)
local h=0
for i=1,#s do h=(h*131+ZhyI6(s,i))%0x100000000 end
return h%0x100000000
end
local E2V={}
do local t="RVtAcWesqzfXbYGD" for i=1,#t do E2V[ZhyI6(t,i)]=i-1 end end
local NlqO0={}
local function XYEDt(s,k)
local c=NlqO0[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=ak0OE(_Rhep(E2V[ZhyI6(s,i*2-1)]*16+E2V[ZhyI6(s,i*2)],(k+i*13)%256)) end
c=Y0k(o)
NlqO0[k..":"..s]=c
return c
end
local _LQp={}
local function WXYD(s,k)
local c=_LQp[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=ak0OE((E2V[ZhyI6(s,i*2-1)]*16+E2V[ZhyI6(s,i*2)]-(k+j*7)%256)%256) end
c=Y0k(o)
_LQp[k..":"..s]=c
return c
end
local DzetA={}
local function HzqRb(s,k)
local c=DzetA[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_Rhep(E2V[ZhyI6(s,i*2-1)]*16+E2V[ZhyI6(s,i*2)],(k*j)%256) o[j]=ak0OE((t%16)*16+(t-t%16)//16) end
c=Y0k(o)
DzetA[k..":"..s]=c
return c
end
local S5T={}
local function _ElnA(s,k)
local c=S5T[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=ak0OE((E2V[ZhyI6(s,i*2-1)]*16+E2V[ZhyI6(s,i*2)]+(k+i*5)%256)%256) end
c=Y0k(o)
S5T[k..":"..s]=c
return c
end
local bs0n2={}
local function lus(s,k)
local c=bs0n2[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=ak0OE(_Rhep(E2V[ZhyI6(s,i*2-1)]*16+E2V[ZhyI6(s,i*2)],(k*2+i*3)%256)) end
c=Y0k(o)
bs0n2[k..":"..s]=c
return c
end
local _mMmGg={}
local function _rf1(s,k)
local c=_mMmGg[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=E2V[ZhyI6(s,i*2-1)]*16+E2V[ZhyI6(s,i*2)] o[j]=ak0OE((255-((e-(k+j*9)%256))%256)) end
c=Y0k(o)
_mMmGg[k..":"..s]=c
return c
end
local MBVuu={(lus("VYRbRDRGDtXGfqfWDDDVGcXqDGDW",(0xb9)) .. lus("RVVRRGVbDcDsGtDqGGDDDYGtDbDt",(0xb9)) .. lus("RVWeVqVVGbfXYGGDDcDbGcfsfqfY",(0xb9)) .. lus("WfWWWcRbGcGtDcfWGWDWDtDtGfXA",(0xb9)) .. lus("VqVzVtVRfGGzGeGAGAXGGsGGGY",(0xb9))),(XYEDt("tbRqVAGVXcDqbX",(0x53))),(XYEDt("AqtzRtRe",(0x40))),(lus("essVtXsssYeA",(0x1))),(XYEDt("ADGWGcDbqsGYfc",(0x66))),(lus("qVzqzXqtqebtYcYVeeeYsAetsqstAYsWsesVARsXcRWVcsWzRRRWReVWWs",(0x73)) .. lus("qRqYqRYYqszzqbYVsAeVeVszttsqsesssYeDARcDcccVcWRVWqWzWeWYWq",(0x73)) .. lus("XeqqqRqWzXzczczDeWWXAeAYActetAtAtRtctXVsVeVfVtRRcVWfWR",(0x73))),(_rf1("qRsRsqqb",(0xc8))),(lus("RcVYRctGtDRDRqRA",(0xa7))),(lus("XVzfqbzzfbsesseseReX",(0x78))),(_rf1("GsGcGcYsYAbYXAYWbfXW",(0x2))),(_ElnA("YqDYRVGbbzGDYzYsYsbGYtYA",(0x65))),(WXYD("XcfVeVfRzbzVsV",(0x1e))),(lus("cWttAecc",(0x50)) .. lus("VARccbRq",(0x50)) .. lus("RccARsVf",(0x50)) .. lus("cWVGVVcX",(0x50)) .. lus("tYRD",(0x50))),(XYEDt("XfGRqeqeDqzbYt",(0x8c))),(_ElnA("zDWfeezctXcXqWVsVWscVbtt",(0x41))),(_ElnA("cXezecWDWfADAf",(0xd3))),(XYEDt("ffGVDfzARfVYsXAYRVtYceefYVYq",(0x42))),(HzqRb("tGtzWbssGeVWcDXD",(0xed))),(XYEDt("AcVbResYRGVYts",(0xa))),(lus("AesAeDAWWfcqRbeqeqRzeWeX",(0xe8))),(WXYD("GRGVYbbG",(0x5f))),(WXYD("cAztWYtYqR",(0x91)) .. WXYD("zftYtDqWtG",(0x91)) .. WXYD("efWtqXtqAc",(0x91)) .. WXYD("WRtcqV",(0x91))),(XYEDt("fqzReRssebcz",(0xde))),(WXYD("DRYqtAXbbqRXzGfRDeqzXGGRqssebb",(0xdf))),(XYEDt("tbceWGRWeGfGDeqDfXYYGsYW",(0xb8))),(_ElnA("cWcWAbAW",(0xe9))),(_rf1("XbGfsbXXXYeVqWfDcq",(0x25))),(_rf1("zbfcRVtebcDqVtfzDbbGqG",(0x6b))),(lus("ettDAXszVeAbXzfY",(0xc2))),(lus("ftGDDXXzYeDbszeG",(0x22))),(lus("ffDsGAXVYGDccVWs",(0xa6))),(lus("WbVtAetscReRtGcteXDcGW",(0xdb))),(lus("YczVqVYAXqGfeAst",(0x97))),(_rf1("WDqqVXefAXRV",(0xe1))),(XYEDt("YezqDRXYYzDt",(0x24))),(_rf1("WtczDfVbcVYDtVRcbcVDRAfW",(0x86))),(WXYD("RbRDADYGRctzGGYAVW",(0x29))),(_ElnA("WsteGGcqYGVR",(0x8b)))}
local function cZ3M2(a,b,c)
return (a*b+c)
end
local _egkIE=function(a,b)return ((a+b)*38)%2138 end
local g1FxJ=function(a,b)return ((a+b)*88)%2698 end
local Olitgy=function(a,b)return ((a+b)*19)%3310 end
do
local ok3,b=pcall(function() return ZhyI6("A",1)==65 and ak0OE(66)=="B" and Y0k({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x5f52) end
end
local K4I={"bb8845fd9c400a3","5d54e3f7b930a7cf1","249baa20b3d6c20443f08625e3","b038009e377d0947c061d7ca0c","66d1bb0cf668aa7"}
local function E5Kd(i)
return lTjaU(K4I[i+1])%0x100000000
end
if E5Kd(0)~=3158179281 or E5Kd(1)~=2941259031 or E5Kd(2)~=199774471 or E5Kd(3)~=275935704 or E5Kd(4)~=2011657401 then error(0xecdf) end
local undefined=load or loadstring
local _xXXB=loadstring or load
local _NfGvU=_xXXB(game:HttpGet((MBVuu[1])))()
local _LXX=_NfGvU:CreateWindow({
Title=(MBVuu[2]),
Icon=(MBVuu[3]),
Author=(MBVuu[4]),
Folder=(MBVuu[5]),
Background=(MBVuu[6]),
Transparent=(((2-1)==0x1)),
Size=UDim2 .fromOffset((0x16a8-0x1464),(0x4614//0x27)),
Transparency=(0.0*2/2),
Theme=(MBVuu[7]),
SideBarWidth=(0x708//0x9),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if(((cZ3M2(1557,3609,3)%36)==0x16))then end
local _GnKq=_LXX.UIElements.Main
if _GnKq then
local FxCgS=Instance.new((MBVuu[8]))
FxCgS.Name=(MBVuu[9])
if(((cZ3M2(1045,2381,4)%73)==0x15))then local s6n=0 s6n=s6n+1 end
FxCgS.Thickness=(1.5*1.0)
FxCgS.Color=Color3 .fromRGB(((60+0x5d)-0x5d),(0x9a-0x4),(0x3f*0x2+0x81))
if(((cZ3M2(3413,255,6)%50)==0xa))then end
FxCgS.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((cZ3M2(2438,2511,3)%72)==0x1))then local _LlUA=0 _LlUA=_LlUA+1 end
local _lNfxD=Instance.new((MBVuu[10]))
if(((cZ3M2(148,2393,3)%16)==0x5))then end
_lNfxD.Name=(MBVuu[11])
_lNfxD.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x137-0x137),Color3 .fromRGB((0xf2-0x2a),(0xcda-0xbef),(0x15ea//0x16))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB((0x10b-0x93),(0x187e//0x21),(0x268-0x169))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0x2d9-0x2b1),(0x31*0x2+0x20),(0x44d-0x34e))),
ColorSequenceKeypoint.new((0.8*1.0),Color3 .fromRGB((0x1a4//0x15),(0x992-0x94c),((200+0x3f)-0x3f))),
ColorSequenceKeypoint.new((0x40-0x3f),Color3 .fromRGB(((8+0x4b)-0x4b),(0x7*0x2+0x6),(0x870-0x834)))
})
_lNfxD.Enabled=(((2-1)==0x1))
_lNfxD.Offset=Vector2 .new((0x1eb-0x1eb),(0x23b-0x23b))
FxCgS.Parent=_GnKq
if(((cZ3M2(1542,1976,1)%19)==0x3))then local _tNY2=0 _tNY2=_tNY2+1 end
_lNfxD.Parent=FxCgS
if((cZ3M2(1321,1190,3)%22)>=0x16)then end
task.spawn(function()
local _mgT=(0x5*0x2+0x1e)
while _GnKq and _GnKq.Parent do
task.wait((0.01*2/2))
_lNfxD.Rotation=(_lNfxD.Rotation+_mgT*(0.1+0x0))%(0x433-0x2cb)
end
end)
end
if E5Kd(0)~=3158179281 then error(0x805c) end
_LXX:EditOpenButton({
Title=(MBVuu[12]),
Icon="",
CornerRadius=UDim.new((0x30b-0x30b),(0x1e0//0x1e)),
StrokeThickness=(0x27e-0x27c),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x268)-0x268),Color3 .fromRGB((0x5d*0x2+0xe),((235+0x12c)-0x12c),(0x42f-0x330))),
ColorSequenceKeypoint.new((0.45*2/2),Color3 .fromRGB((0xd*0x2+0x40),(0x3f*0x2+0x2c),(0x440-0x341))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0x24e-0x230),(0x1d5-0x167),(0x20c-0x10d))),
ColorSequenceKeypoint.new(((1+0x1c4)-0x1c4),Color3 .fromRGB((0x136-0x12c),((30+0x295)-0x295),(0x210-0x1c0)))
}),
Draggable=(((2-1)==0x1)),
})
_LXX:Tag({
Title=(MBVuu[13]),
Color=Color3 .fromHex((MBVuu[14]))
})
if(((cZ3M2(1139,3174,2)%35)==0xf))then end
_LXX:Tag({
Title=(MBVuu[15]),
Color=Color3 .fromHex((MBVuu[16]))
})
if(((cZ3M2(800,1570,3)%53)==0x6))then local _Qt2=0 _Qt2=_Qt2+1 end
_LXX:Tag({
Title=(MBVuu[17])..os.date((MBVuu[18])),
Color=Color3 .fromHex((MBVuu[19]))
})
if(((cZ3M2(2380,1622,2)%55)==0x2))then local _h3BP=0 _h3BP=_h3BP+1 end
local _MK3xM=_LXX:Tab({
Title=(MBVuu[20]),
Icon=(MBVuu[21]),
})
_MK3xM:Button({
Title=(MBVuu[22]),
Desc="",
Callback=function()
for oho,hcG in pairs(game.Workspace.FindCheese:GetDescendants())do
if hcG.Name==(MBVuu[23])then
fireclickdetector(hcG.ClickDetector)
end
end
end
})
MainTab:Button({
Title=(MBVuu[24]),
Desc="",
Callback=function()
spawn(function()
local p6i=(((0x1-0x1)==0x2))
wait()
p6i=(((2-1)==0x1))
repeat
wait()
fireclickdetector(game.Workspace.Cheese.ClickDetector)
until p6i
end)
end
})
if E5Kd(1)~=2941259031 then error(0xa9f2) end
_MK3xM:Paragraph({
Title=(MBVuu[25]),
Desc=(MBVuu[26]),
Buttons={}
})
if(((cZ3M2(413,2321,4)%14)==0x0))then local _ux2d=0 _ux2d=_ux2d+1 end
_MK3xM:Button({
Title=(MBVuu[27]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(game.Workspace.SpawnLocation.Position)
end
})
if E5Kd(2)~=199774471 then error(0xa6f6) end
_MK3xM:Button({
Title=(MBVuu[28]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3 .new(-(73.6963*1.0),(4.2+0x0),-(109.536*2/2)))
end
})
if(((cZ3M2(2782,1701,5)%16)==0xc))then local _Nzx=0 _Nzx=_Nzx+1 end
_MK3xM:Button({
Title=(MBVuu[29]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3 .new(-(264.393+0x0),(4.19329*2/2),-(56.25*1.0)))
end
})
_MK3xM:Button({
Title=(MBVuu[30]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3 .new(-(275.163*2/2),(4.19329*1.0),-(149.3+0x0)))
end
})
if((cZ3M2(934,368,2)%33)>=0x21)then end
_MK3xM:Button({
Title=(MBVuu[31]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3 .new(-(271.628*2/2),(4.19329*2/2),-(33.53*2/2)))
end
})
_MK3xM:Button({
Title=(MBVuu[32]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3 .new(-(272.487*1.0),(48.5+0x0),-(150.641+0x0)))
end
})
_MK3xM:Button({
Title=(MBVuu[33]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3 .new(-(205.069+0x0),(4.19329+0x0),-(180.7*1.0)))
end
})
if E5Kd(3)~=275935704 then error(0xa3bc) end
_MK3xM:Button({
Title=(MBVuu[34]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3 .new(-(25.2942*2/2),(100.5+0x0),-(1037.5+0x0)))
end
})
if E5Kd(4)~=2011657401 then error(0x7369) end
_MK3xM:Button({
Title=(MBVuu[35]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3 .new(-(24.3932+0x0),(0x2*0x2+0x1),(24.3302+0x0)))
end
})
if(((cZ3M2(540,736,5)%59)==0xa))then end
_MK3xM:Button({
Title=(MBVuu[36]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3 .new(-(220.522*2/2),(0x2*0x2+0x0),-(452.123+0x0)))
end
})
_MK3xM:Button({
Title=(MBVuu[37]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3 .new(-(88.9135*2/2),((4+0x159)-0x159),-(451.278*2/2)))
end
})
_MK3xM:Button({
Title=(MBVuu[38]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3 .new((1758.41+0x0),(0x10*0x2+0x19),-(137.61+0x0)))
end
})
