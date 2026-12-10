--[[ This file is protected by ylw ]]
local _RW={}
_RW[1],_RW[2],_RW[3]=string.byte,string.char,table.concat
_RW[4]=(function()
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
_RW[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_RW[1](s,i))%0x100000000 end
return h%0x100000000
end
_RW[5]={}
do local t="GteAsRbfczVWDqYX" for i=1,#t do _RW[5][_RW[1](t,i)]=i-1 end end
_RW[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_RW[2](_RW[4](_RW[5][_RW[1](s,i*2-1)]*16+_RW[5][_RW[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_RW[2]((_RW[5][_RW[1](s,i*2-1)]*16+_RW[5][_RW[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_RW[4](_RW[5][_RW[1](s,i*2-1)]*16+_RW[5][_RW[1](s,i*2)],(k*j)%256) o[j]=_RW[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_RW[2]((_RW[5][_RW[1](s,i*2-1)]*16+_RW[5][_RW[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_RW[2](_RW[4](_RW[5][_RW[1](s,i*2-1)]*16+_RW[5][_RW[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_RW[5][_RW[1](s,i*2-1)]*16+_RW[5][_RW[1](s,i*2)] o[j]=_RW[2]((255-((e-(k+j*9)%256))%256)) end
end
return _RW[3](o)
end
_RW[8]={((_RW[7]("WtWcWAVVVcbVRVRRzAfqcYsGfsftffbbbYRbbsRqsVReAY",(0xb2),4)) .. (_RW[7]("WcWeWAzXVAVsRzczzGczsbbWfectbXfReVeReGtzteGXsq",(0xb2),4)) .. (_RW[7]("VYVVWebzzqzRcDcVzssWcsfAfbfbAebWRVRqRqtcRzRcsX",(0xb2),4))),((_RW[7]("DcqDqWqAccWDDA",(0x7f),4))),((_RW[7]("GeXWYcXG",(0x6e),4))),((_RW[7]("RVADfeebGGGY",(0x2b),1))),((_RW[7]("btRRRVRGtzbRRV",(0x15),5))),((_RW[7]("sqRssXsbssGbXbXteseteftbtYGbDqXqGs",(0x16),4)) .. (_RW[7]("ReGXAsAWsVAcAYXAYYYzYetcteGRGYDzGf",(0x16),4)) .. (_RW[7]("sbRfGVscAbAeAVXteRtqtstetDqAGDXWXY",(0x16),4)) .. (_RW[7]("RAGXsssAAeAAeDetetefeVtDtRtAGGXYXs",(0x16),4)) .. (_RW[7]("tbtftsGDGtGtGGXVXtYqYbYGYeqeGXGcXD",(0x16),4))),((_RW[7]("fXzfVAzf",(0xc0),4))),((_RW[7]("VDWRVDfbffbfbGbW",(0xfb),5))),((_RW[7]("XRYbqzDqDeqVWXVbVbDf",(0x1),6))),((_RW[7]("RAseAWbtsWszszsGsssR",(0xfd),4))),((_RW[7]("cRWczscWWDfVfssbsbRzefee",(0xba),1))),((_RW[7]("cbczWzbVRYRzbz",(0xad),6))),((_RW[7]("qfWGVcqecqYeVbYeYY",(0x97),5)) .. (_RW[7]("qszVctqDcRXcVsDcYG",(0x97),5))),((_RW[7]("tefeGefDGcGbfb",(0x17),5))),((_RW[7]("VWReetGYsbYVqcAb",(0x88),4)) .. (_RW[7]("esGYRGtXYYAXqVGc",(0x88),4))),((_RW[7]("AcRcbfbebttVtq",(0xc),5))),((_RW[7]("tGWXzDXzVGWWVRDfYWcAYGAGVWWY",(0xe8),1))),((_RW[7]("WVXRzsYAWYDqDczY",(0x92),1))),((_RW[7]("ftbRRDRRRcsYRV",(0x75),6))),((_RW[7]("cWDsAefYGRAtRcsGscGDfesA",(0x62),1))),((_RW[7]("WDDsVcVG",(0xb),6))),((_RW[7]("qRXXtfWW",(0x9a),6)) .. (_RW[7]("GtDXtVtY",(0x9a),6)) .. (_RW[7]("GVeXDbee",(0x9a),6)) .. (_RW[7]("qctqGtWW",(0x9a),6)) .. (_RW[7]("GctA",(0x9a),6))),((_RW[7]("fcRYeAAzeVActGYDXsYW",(0x1d),1))),((_RW[7]("zfWWWccscqRRfWszsWsY",(0xb8),1))),((_RW[7]("fDAqAAbVeXAsRDXVXfsYXY",(0x67),4)) .. (_RW[7]("tXfAsetebceeXfRcXDYV",(0x67),4))),((_RW[7]("eVGstGtbGX",(0x36),5)) .. (_RW[7]("eftAtWtDtf",(0x36),5)) .. (_RW[7]("GVGGAbtste",(0x36),5)) .. (_RW[7]("GVtDGt",(0x36),5))),((_RW[7]("fsRYRXezetGfeqtqYRXVqG",(0x14),1))),((_RW[7]("YYGcGYGz",(0x4f),4))),((_RW[7]("cRqWtDVXtXVbstVfRG",(0xe),3))),((_RW[7]("cXczzfbYbVbX",(0xce),1))),((_RW[7]("zDDzDzWcWGzD",(0x41),2))),((_RW[7]("ARbWVeVqVszD",(0xd9),3))),((_RW[7]("AVseAYsAAfGG",(0x15),4))),((_RW[7]("eAeceGteXqee",(0x61),6))),((_RW[7]("tVAbADtfAGtVtYtsGqtzGXGqGX",(0x29),4))),((_RW[7]("GAAfeWec",(0xa8),5))),((_RW[7]("GtXGXAqzXDXb",(0x31),6)))}
_RW[9]=function(qc7,Pz,...)
local _jq={}
local _n3e=0
local MN8={...}
local LWe=1
while LWe<=#qc7 do
local _mq=qc7[LWe]
if _mq==4 then LWe=LWe+1 _n3e=_n3e+1 _jq[_n3e]=Pz[qc7[LWe]]
elseif _mq==3 then LWe=LWe+1 _n3e=_n3e+1 _jq[_n3e]=MN8[qc7[LWe]]
elseif _mq==13 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e]+_jq[_n3e+1]
elseif _mq==8 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e]-_jq[_n3e+1]
elseif _mq==10 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e]*_jq[_n3e+1]
elseif _mq==19 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e]/_jq[_n3e+1]
elseif _mq==11 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e]%_jq[_n3e+1]
elseif _mq==6 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e]//_jq[_n3e+1]
elseif _mq==5 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e]^_jq[_n3e+1]
elseif _mq==14 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e].._jq[_n3e+1]
elseif _mq==9 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e]==_jq[_n3e+1]
elseif _mq==15 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e]~=_jq[_n3e+1]
elseif _mq==16 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e]<_jq[_n3e+1]
elseif _mq==12 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e]<=_jq[_n3e+1]
elseif _mq==1 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e]>_jq[_n3e+1]
elseif _mq==7 then _n3e=_n3e-1 _jq[_n3e]=_jq[_n3e]>=_jq[_n3e+1]
elseif _mq==18 then _jq[_n3e]=-_jq[_n3e]
elseif _mq==17 then _jq[_n3e]=not _jq[_n3e]
elseif _mq==2 then _jq[_n3e]=#_jq[_n3e]
end
LWe=LWe+1
end
return _jq[_n3e]
end
do
local ok3,b=pcall(function() return _RW[1]("A",1)==65 and _RW[2](66)=="B" and _RW[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xfdb6) end
end
_RW[10]={"aa8428dc5dc52","0e4049a473c80871d60ede38e618","9ad06c6f3586ea","704f2703656d3af3301b11eaa","629ec5e9c7f765","b16a8ad54ab8b5bbddd1256"}
if _RW[6](_RW[10][1])~=3151274548 or _RW[6](_RW[10][2])~=923156285 or _RW[6](_RW[10][3])~=2672118785 or _RW[6](_RW[10][4])~=2170979872 or _RW[6](_RW[10][5])~=1490754898 or _RW[6](_RW[10][6])~=3887643420 then error(0xfea5) end
_RW[11]=loadstring or load
local Q6UNm=(_RW[11])(game:HttpGet((_RW[8][1])))()
if _RW[6](_RW[10][1])~=3151274548 then error(0xf8eb) end
local DMOo=Q6UNm:CreateWindow({
Title=(_RW[8][2]),
Icon=(_RW[8][3]),
Author=(_RW[8][4]),
Folder=(_RW[8][5]),
Background=(_RW[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x1220-0xfdc),((460+0xcc)-0xcc)),
Transparency=(0.0+0x1-0x1),
Theme=(_RW[8][7]),
SideBarWidth=(0x23*0x5+0x19),
ScrollBarEnabled=(((2-1)==0x1)),
})
local _SKpIx=DMOo.UIElements.Main
if _RW[6](_RW[10][2])~=923156285 then error(0xb554) end
if _SKpIx then
local PUS=Instance.new((_RW[8][8]))
if(((370*252+5)%13)>=0xd)then end
PUS.Name=(_RW[8][9])
if _RW[6](_RW[10][3])~=2672118785 then error(0x8ecb) end
PUS.Thickness=(1.5+0x1-0x1)
if _RW[6](_RW[10][4])~=2170979872 then error(0xd77b) end
PUS.Color=Color3.fromRGB((0x163-0x127),((150+0x371)-0x371),(0x4fb-0x3fc))
PUS.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _RW[6](_RW[10][5])~=1490754898 then error(0x189b) end
local wt7=Instance.new((_RW[8][10]))
if _RW[6](_RW[10][6])~=3887643420 then error(0x34b8) end
wt7.Name=(_RW[8][11])
if _RW[6](_RW[10][1])~=3151274548 then error(0x8a4b) end
wt7.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x201-0x201),Color3.fromRGB((0x2c*0x2+0x70),(0x149-0x5e),(0xff0-0xef1))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x12c0-0x1248),(0x5f0-0x532),((255+0x1ee)-0x1ee))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x398-0x370),(0x32*0x2+0x1e),(0x1be4-0x1ae5))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0xe*0x1+0x6),(0x1a4-0x15e),((200+0x1ac)-0x1ac))),
ColorSequenceKeypoint.new((0x1c-0x1b),Color3.fromRGB((0x130-0x128),((20+0xfe)-0xfe),(0xd*0x4+0x8)))
})
wt7.Enabled=((not(0x1==0x0)))
if(((3029*2590+2)%25)==0x4)then end
wt7.Offset=Vector2.new(((0+0x19d)-0x19d),(0x91-0x91))
if(((1154*927+6)%49)>=0x31)then end
PUS.Parent=_SKpIx
if _RW[6](_RW[10][2])~=923156285 then error(0x1997) end
wt7.Parent=PUS
task.spawn(function()
local ToaB0=(0x2c1-0x299)
while _SKpIx and _SKpIx.Parent do
task.wait((0.01+0x0))
wt7.Rotation=(wt7.Rotation+ToaB0*(0.1*1.0))%(0x37*0x2+0xfa)
end
end)
end
DMOo:EditOpenButton({
Title=(_RW[8][12]),
Icon="",
CornerRadius=UDim.new((0x383-0x383),(0x6*0x2+0x4)),
StrokeThickness=(0x228-0x226),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1ad-0x1ad),Color3.fromRGB((0x39e-0x2d6),(0x3c*0x2+0x73),(0x61*0x2+0x3d))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x12*0x2+0x36),(0x1b*0x6+0x8),(0x283-0x184))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x474-0x456),(0x25*0x2+0x24),((255+0x2b5)-0x2b5))),
ColorSequenceKeypoint.new((0x302-0x301),Color3.fromRGB((0x4*0x2+0x2),(0xa*0x3+0x0),(0xfa-0xaa)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if(((2223*3232+2)%38)==0x8)then end
DMOo:Tag({
Title=(_RW[8][13]),
Color=Color3.fromHex((_RW[8][14]))
})
DMOo:Tag({
Title=(_RW[8][15]),
Color=Color3.fromHex((_RW[8][16]))
})
DMOo:Tag({
Title=(_RW[8][17])..os.date((_RW[8][18])),
Color=Color3.fromHex((_RW[8][19]))
})
if(((2418*508+2)%52)==0xc)then end
local zho5=DMOo:Tab({Title=(_RW[8][20]),Icon=(_RW[8][21])})
zho5:Keybind({
Title=(_RW[8][22]),
Desc=(_RW[8][23]),
Value=(_RW[8][24]),
Callback=function(beZ)
DMOo:Toggle()
end,
})
zho5:Toggle({
Title=(_RW[8][25]),
Default=(((1+1)==0x1)),
Callback=function(_HCt)
getgenv().HI=_HCt
local wHjEN
for UHIUE,_E8z in pairs(getnilinstances())do
if _E8z.Name==(_RW[8][26])then
wHjEN=_E8z
break
end
end
if getgenv().HI and wHjEN then
getgenv()._InvisibleBallsConn=coroutine.create(function()
while getgenv().HI do
wait((0.2*1.0))
for wsEk=(0x11f-0x11e),(0xf*0x1+0x0)do
pcall(function()
require(wHjEN):FireRemoteEvent((_RW[8][27]),{[wsEk..(_RW[8][28])]=CFrame.new((0x1a-0x19),(0xb-0xa),(0xfb-0xfa))})
end)
end
end
end)
coroutine.resume(getgenv()._InvisibleBallsConn)
elseif _HCt and not wHjEN then
end
end
})
if(((1881*2271+6)%59)==0x4)then end
local tHAlu
local _MkbDM={}
if _RW[6](_RW[10][3])~=2672118785 then error(0xf94e) end
zho5:Toggle({
Title=(_RW[8][29]),
Default=((2<1)),
Callback=function(Rij1w)
local UImXD=workspace:FindFirstChild((_RW[8][30]))and(workspace.Tables:FindFirstChild((_RW[8][31]))or workspace.Tables:FindFirstChild((_RW[8][32]))or workspace.Tables:FindFirstChild((_RW[8][33])))
if not UImXD then
return
end
local _zomy=UImXD:FindFirstChild((_RW[8][34]))
local cnPl=_zomy and _zomy:FindFirstChild((_RW[8][35]))
if not cnPl then
return
end
local eGPN=((5+0x23f)-0x23f)
local rOS=(0x12c-0x122)
local function d97n()
for Uvy,_S3D in pairs(_MkbDM)do
if _S3D and _S3D.Parent then
_S3D:Destroy()
end
end
_MkbDM={}
end
if tHAlu then
tHAlu:Disconnect()
tHAlu=nil
end
d97n()
if Rij1w then
local function _WpN()
d97n()
local jxYBx=cnPl.Position
local PZHV=cnPl.CFrame.LookVector.Unit
local oJJUi=jxYBx
for jKm=(0x152-0x151),eGPN do
local o1CE=(_RW[9])({3,1,3,2,3,3,10,13},{},oJJUi,PZHV,rOS)
local SjH=Instance.new((_RW[8][36]))
SjH.Size=Vector3.new((0.2+0x0),(0.2+0x0),rOS)
SjH.CFrame=CFrame.lookAt(oJJUi,o1CE)*CFrame.new((0x13f-0x13f),(0x1d8-0x1d8),-rOS/(0x2*0x1+0x0))
SjH.BrickColor=BrickColor.Green()
SjH.Anchored=(((2-1)==0x1))
SjH.CanCollide=((0x0==0x1))
SjH.Material=Enum.Material.Neon
SjH.Parent=workspace
table.insert(_MkbDM,SjH)
oJJUi=o1CE
end
end
tHAlu=cnPl:GetPropertyChangedSignal((_RW[8][37])):Connect(_WpN)
_WpN()
if not getgenv()._ExtendedLines then getgenv()._ExtendedLines={}end
getgenv()._ExtendedLines.Clear=d97n
else
if getgenv()._ExtendedLines and getgenv()._ExtendedLines.Clear then
getgenv()._ExtendedLines.Clear()
end
end
end
})
