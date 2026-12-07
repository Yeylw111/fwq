--[[ This file is protected by ylw ]]
local JHuBs,vK9W,P1m=string.byte,string.char,table.concat
local kiA=(function()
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
local function _otY(s)
local h=0
for i=1,#s do h=(h*131+JHuBs(s,i))%0x100000000 end
return h%0x100000000
end
local WSy={}
do local t="WAtGReXsDqbczfYV" for i=1,#t do WSy[JHuBs(t,i)]=i-1 end end
local cBXGG={}
local function OP1n(s,k)
local c=cBXGG[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=vK9W(kiA(WSy[JHuBs(s,i*2-1)]*16+WSy[JHuBs(s,i*2)],(k+i*13)%256)) end
c=P1m(o)
cBXGG[k..":"..s]=c
return c
end
local Gt8={}
local function _jTuC(s,k)
local c=Gt8[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=vK9W((WSy[JHuBs(s,i*2-1)]*16+WSy[JHuBs(s,i*2)]-(k+j*7)%256)%256) end
c=P1m(o)
Gt8[k..":"..s]=c
return c
end
local SKdi={}
local function AQC(s,k)
local c=SKdi[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=kiA(WSy[JHuBs(s,i*2-1)]*16+WSy[JHuBs(s,i*2)],(k*j)%256) o[j]=vK9W((t%16)*16+(t-t%16)//16) end
c=P1m(o)
SKdi[k..":"..s]=c
return c
end
local qJs={}
local function HdBrQ(s,k)
local c=qJs[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=vK9W((WSy[JHuBs(s,i*2-1)]*16+WSy[JHuBs(s,i*2)]+(k+i*5)%256)%256) end
c=P1m(o)
qJs[k..":"..s]=c
return c
end
local wS4cK={}
local function PR7ik(s,k)
local c=wS4cK[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=vK9W(kiA(WSy[JHuBs(s,i*2-1)]*16+WSy[JHuBs(s,i*2)],(k*2+i*3)%256)) end
c=P1m(o)
wS4cK[k..":"..s]=c
return c
end
local s384={}
local function Gj8(s,k)
local c=s384[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=WSy[JHuBs(s,i*2-1)]*16+WSy[JHuBs(s,i*2)] o[j]=vK9W((255-((e-(k+j*9)%256))%256)) end
c=P1m(o)
s384[k..":"..s]=c
return c
end
local _waw={(_jTuC("VcVtctVRfsYAqsqWqRzXczcqctqV",(0x30)) .. _jTuC("WWVWVDYcYeftfbzXzfzDbYcbbXbc",(0x30)) .. _jTuC("zGczceVRYtYDzfcbDqzWccbDXzbc",(0x30)) .. _jTuC("zAVYYDfYfcfsqsfRzWcDcYsRXcXX",(0x30)) .. _jTuC("VVVzVAbRfffAztzsDtcbbYqVbR",(0x30))),(Gj8("DGDXcXXseceXXX",(0xaa))),(_jTuC("XARfeRRV",(0xd3))),(AQC("bGRWbVYDWcXD",(0x4e))),(PR7ik("sGtstztYXcAsGR",(0x9e))),(HdBrQ("efXReVeXeRAXWXWAGRGAGstXtYAXffWfAR",(0x6)) .. HdBrQ("XtAVRRRcebRDRYWGVYVqVttDttAeAYfqAs",(0x6)) .. HdBrQ("eXXsAbeDRXRtRbWAGetftRtttzYGAzWcWY",(0x6)) .. HdBrQ("XGAVeReGRtRGGzGAGAGsGbtztetGAWWYWR",(0x6)) .. HdBrQ("tXtstRAzAAAAAWWbWAVfVXVWVtYtAVADWz",(0x6))),(AQC("qbzXDWWV",(0x4b))),(Gj8("zDcqbzbWqebfbYqq",(0xe6))),(HdBrQ("XcqWqRsVXDDRsfseXzXA",(0xd2))),(AQC("RceDtXcRqtqWAVqYWDAc",(0x4e))),(AQC("WcVfcztVzYRAWADAqtzRbRAe",(0x31))),(_jTuC("fYzcDczbzXccqc",(0x48))),(HdBrQ("RbYGVqGfWW",(0x97)) .. HdBrQ("WXRRVYVzGe",(0x97)) .. HdBrQ("AtAeRWWfWD",(0x97)) .. HdBrQ("RcYfWG",(0x97))),(_jTuC("qcbeDfqssVDqeV",(0x35))),(AQC("stRGecfqqeGtRGtVzf",(0x93))),(AQC("cfYVsYtzAtzWYW",(0xd2))),(OP1n("eRWGeDGfXzsVAqqcbVzVbRVRsssb",(0xa4))),(PR7ik("eYtsbzbAYbbsbDVR",(0x3c))),(Gj8("tsAcAtWcWYWRAW",(0x2b))),(Gj8("XRezXWRGetGYeA",(0x99))),(HdBrQ("YXVVYzVR",(0x6a)) .. HdBrQ("fbVbVsVs",(0x6a)) .. HdBrQ("WefVYzVR",(0x6a)) .. HdBrQ("WsVeYbYs",(0x6a))),(AQC("etezRXeAcceReftDXGcV",(0x9a))),(PR7ik("sWReeVecRWRXeDeVeb",(0x12))),(_jTuC("DDDXDesfXqXYXVGc",(0xec))),(Gj8("GsXDVbGbRXYtGDWYzRARAbbD",(0x89))),(HdBrQ("ActbAA",(0x45))),(_jTuC("zscfYVqYbDfDstDzzXXXeWct",(0xc2))),(Gj8("bebAqDctDssfsXXfXtDe",(0xc0))),(OP1n("zRfRfWzqbecfDA",(0x8a))),(HdBrQ("bDzececAcG",(0xa0))),(Gj8("RDRARqeAGGAzteGc",(0x75))),(PR7ik("GVAGAbYDYVYVYYYRVc",(0x3a))),(Gj8("fVYWDtfccAXscscfRc",(0x2c)) .. Gj8("fRfsDRfefsXDcGbVRz",(0x2c))),(AQC("AAeGXXfbezcVRtXRfqqbzYbWAs",(0x33))),(PR7ik("WRtbGzAsWfWGWf",(0xaa))),(Gj8("DtDWsDXRsf",(0xc2))),(PR7ik("sGeeRReVXftAGAGt",(0x97))),(Gj8("RVetRbGVGGtYtXAcGG",(0x73))),(_jTuC("zDcAYcctqsfDsWDbzRXRRYcW",(0xc0))),(AQC("DGbtReXebR",(0x91))),(AQC("bbXYXtbsWbXVDA",(0xb4))),(HdBrQ("sDqeDeDADG",(0xd0))),(PR7ik("DsbqcDbcDAcebebY",(0x61))),(PR7ik("GqAfAWAtAAYqYRYYVf",(0x37))),(AQC("DbDcRfWVRzWDVYzAtsAtRAstResXbA",(0x3f))),(OP1n("RDsseeRtebGYAXARAX",(0xfe))),(_jTuC("fAzczfzVctcbqX",(0x3c))),(_jTuC("YsfqfAfebz",(0x58))),(OP1n("efRfRbtGWGWAAVWY",(0x12))),(AQC("AeqXcDAbDzDYcWAtzX",(0x42))),(HdBrQ("XXVDWteXAWYbRDYffXGsYbWetDfcYb",(0x7e))),(PR7ik("AttzWYWbtDADWD",(0x2c))),(OP1n("fsYAVVfzfXbWcX",(0x77))),(PR7ik("eYsqsfsqsG",(0x88))),(PR7ik("qqcVqtDAcsDcqVDR",(0x6c))),(HdBrQ("VRAWWqWeWRVzVeVAVD",(0x4f))),(PR7ik("tYRbRtGDsR",(0x62)) .. PR7ik("RAtGXRszGb",(0x62)) .. PR7ik("eRRqteRXsz",(0x62)) .. PR7ik("tAXYRWGseb",(0x62)) .. PR7ik("XY",(0x62))),(OP1n("fGVVYqzczGbcDActDbqXsA",(0x76))),(HdBrQ("YDWWYzVfYVYAfc",(0x66))),(AQC("XeRbfGVDeG",(0x87))),(_jTuC("eYeeGfteGGGbtAVc",(0xb2))),(_jTuC("WYVcVGYYYbfVfsftbb",(0x5b))),(HdBrQ("ccRfesbcXeGVqc",(0x29)) .. HdBrQ("sbRfbYeVRsqVGz",(0x29)) .. HdBrQ("XbcteWXzbGRzGe",(0x29))),(Gj8("GWtztGGfAcWeWfAG",(0x5d))),(OP1n("qVbqDsDRXYXDsY",(0xbf))),(HdBrQ("XzDqsqsess",(0xdc))),(_jTuC("XbXARqGAGVRXtfWs",(0xbe))),(AQC("AzqYbGWRDqDbcVAWzs",(0x43))),(_jTuC("sGsebAGsRYDYtXRWsbAbWRXX",(0x76))),(Gj8("DGsAXseqeAesRRRDRf",(0x98))),(_jTuC("fWzbzzzYcAcqqe",(0x3b))),(PR7ik("YRzGzcfsfq",(0xd3))),(PR7ik("XARsebRqsVeGRsRz",(0x10))),(Gj8("XXXqXAeXRbReGfGtRb",(0x8a))),(AQC("eqDWYGWbefXtRqsYbe",(0x3b))),(Gj8("YtYRzfVW",(0x2b))),(OP1n("sbRXtttsGGWVAG",(0x1c))),(HdBrQ("zqYXfXftfR",(0x7f))),(OP1n("bfqfsbsGsGeARVGY",(0xe2))),(HdBrQ("eYsbsGXVXYXXeVecXt",(0xe5))),(HdBrQ("GqzcfetqYGcfAbcbcAWcbzbzVDzsbe",(0xab))),(Gj8("RttYtGRfWfWcWtWXWWYtYVfezbYt",(0x2d))),(_jTuC("XsXAXGXeRDeWtz",(0xd2))),(AQC("cGqteeqRXe",(0xb1))),(AQC("AVDbARetVbGXRWDV",(0xab))),(HdBrQ("DbbXqVqcqbqtDcDsDY",(0xb9))),(HdBrQ("RXAeAGGcVRzbtqzqfqAfcGYD",(0x99))),(HdBrQ("eARbRARf",(0x11))),(PR7ik("zscqbszzbeqYfXcG",(0xf)) .. PR7ik("bDzGbqDezeczcWfG",(0xf)) .. PR7ik("cbqWzVqbbYfXbXDt",(0xf))),(_jTuC("sWRWtqez",(0x6d)) .. _jTuC("AfXDtqGA",(0x6d)) .. _jTuC("RRWqXWtV",(0x6d)) .. _jTuC("sWAVGtez",(0x6d)) .. _jTuC("GXAb",(0x6d))),(_jTuC("cDqWYtsfstzcDfXWcsRbXWbt",(0xb5))),(OP1n("ffzeYecqYGfYXe",(0x28)) .. OP1n("bAVqbbfcftqWAV",(0x28)) .. OP1n("cebbVWzfDYYzWs",(0x28)) .. OP1n("fGfszGcDfGzz",(0x28))),(PR7ik("bqqcsAXD",(0xfc)) .. PR7ik("qtqfXWsW",(0xfc)) .. PR7ik("qYqbetsW",(0xfc)) .. PR7ik("qRDzXWXG",(0xfc)) .. PR7ik("qY",(0xfc))),(HdBrQ("bqbfbeqbqf",(0xb5))),(_jTuC("fzcXWWqXczYfbRcAfeDDXtzR",(0xd4))),(Gj8("VGWDbRzefWDscsqVXzDzqGeW",(0x30)) .. Gj8("ARWRbtVGVsDqcVbtXYbczARV",(0x30))),(Gj8("ADVczsWRAbbDfqYVqAYfbDsX",(0x53))),(AQC("cYbbYqtY",(0x70)) .. AQC("zDzYXbGq",(0x70)) .. AQC("bbVccYDq",(0x70)) .. AQC("bYcbAcGY",(0x70)) .. AQC("scGq",(0x70))),(Gj8("GfRfVbeGRAfztbAtzGAGVsbs",(0x86))),(Gj8("bsfDzWDfbfcRsA",(0x51)) .. Gj8("YVqVfeYbDXcDft",(0x51)) .. Gj8("WcYzqXYGzcszzz",(0x51)) .. Gj8("bsYRzqDfzVftsG",(0x51)) .. Gj8("ztzYDRzebt",(0x51))),(HdBrQ("qXGWRYDRtRGfsstcAGXsAzWD",(0x4d))),(PR7ik("DcYAzGDqYefbqGYzzWqcWXGV",(0x30)) .. PR7ik("DeVbYqDRfWYGqtYtVVqDtAAe",(0x30))),(AQC("ctVfeesz",(0x39))),(HdBrQ("XbsDsYseXfXt",(0xe3)) .. HdBrQ("sqDssGXfessG",(0xe3)) .. HdBrQ("DsDeXVsWXq",(0xe3))),(OP1n("XDsRRzeAeR",(0xfe))),(HdBrQ("tRzezbAXzqYRWDftcGVDctzt",(0xbd))),(Gj8("eGWtRbRcYDAfGtzYWWAbcWYAzqqXcXcfsb",(0x5a)) .. Gj8("tYGbVWGAWYfRAAVXcbVzVVbWVqfbDRbG",(0x5a))),(OP1n("WqXqeAYfqVDbzqcWfVcAVzzV",(0xd4))),(HdBrQ("etYzWbRWYWVqGtfcVfttcVYYARze",(0x91)) .. HdBrQ("YbRfAVYzGfYcfWtYYAVzAVftYA",(0x91))),(OP1n("tYAzAY",(0x54))),(PR7ik("qcbqcVcY",(0x63)) .. PR7ik("bWbVbYbX",(0x63)) .. PR7ik("bzbDqzbX",(0x63)) .. PR7ik("bXcYbYce",(0x63)) .. PR7ik("bz",(0x63))),(PR7ik("fWfbfWfVfR",(0xd8))),(HdBrQ("tAzffAAezWctWAfebXVGqGqV",(0xc0))),(PR7ik("VfbADzzsbVcG",(0x8b)) .. PR7ik("VfbRqtzsbtbs",(0x8b)) .. PR7ik("VzqGqtzsDscX",(0x8b))),(HdBrQ("AztbGWtsAV",(0x31)) .. HdBrQ("tftXGRtWAb",(0x31)) .. HdBrQ("AfGqtVtfAs",(0x31)) .. HdBrQ("GAtb",(0x31)))}
local function QlO(a,b,c)
return (a*b+c)
end
local _atYt=function(a,b)return (a*9+b)%452 end
local Nqy=function(a,b)return (a*56+b)%3566 end
local _zyhu=function(a,b)return (a*47+b)%2436 end
do
local ok3,b=pcall(function() return JHuBs("A",1)==65 and vK9W(66)=="B" and P1m({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x37fe) end
end
local Tgg1w={"b67e92a7f888831ef3200a7dd80","2769df2d9b77a455494","c773f2e70d0efbcf3c421ad09c3","e6a17e60ec1852f","5b8c0ed3226e57a25400de9d5"}
local function LZj(i)
return _otY(Tgg1w[i+1])%0x100000000
end
if LZj(0)~=2184835377 or LZj(1)~=293195587 or LZj(2)~=3591713925 or LZj(3)~=329460695 or LZj(4)~=1465919740 then error(0xf0f8) end
local undefined=load or loadstring
local m1lKO=loadstring or load
local SjW9=m1lKO(game:HttpGet((_waw[1])))()
local zSKHV=SjW9:CreateWindow({
Title=(_waw[2]),
Icon=(_waw[3]),
Author=(_waw[4]),
Folder=(_waw[5]),
Background=(_waw[6]),
Transparent=((0x0==0x0)),
Size=UDim2 .fromOffset((0x31b-0xd7),(0x3fc-0x230)),
Transparency=(0.0+0x0),
Theme=(_waw[7]),
SideBarWidth=(0x422-0x35a),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local _Q6vi=zSKHV.UIElements.Main
if _Q6vi then
local t2Zl=Instance.new((_waw[8]))
if LZj(0)~=2184835377 then error(0x3eb4) end
t2Zl.Name=(_waw[9])
t2Zl.Thickness=(1.5*1.0)
t2Zl.Color=Color3 .fromRGB((0x924//0x27),(0x2d*0x2+0x3c),(0x37*0x2+0x91))
if LZj(1)~=293195587 then error(0xca1d) end
t2Zl.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _JOY=Instance.new((_waw[10]))
if LZj(2)~=3591713925 then error(0x65f2) end
_JOY.Name=(_waw[11])
if LZj(3)~=329460695 then error(0x6cbd) end
_JOY.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x640-0x578),(0x1ab-0xc0),(0x6f9//0x7))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0x780-0x708),(0x386-0x2c8),((255+0x217)-0x217))),
ColorSequenceKeypoint.new((0.6*1.0),Color3 .fromRGB(((40+0x2f2)-0x2f2),((130+0x18f)-0x18f),((255+0x10f)-0x10f))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB(((20+0x114)-0x114),(0x38e//0xd),(0xf2-0x2a))),
ColorSequenceKeypoint.new((0x359-0x358),Color3 .fromRGB((0x128-0x120),(0x2e4-0x2d0),(0x3a8-0x36c)))
})
if(((QlO(231,1483,6)%30)==0x7))then end
_JOY.Enabled=((1<2))
if LZj(4)~=1465919740 then error(0x2d30) end
_JOY.Offset=Vector2 .new((0x0-0x0),((0+0x169)-0x169))
if LZj(0)~=2184835377 then error(0x60f5) end
t2Zl.Parent=_Q6vi
_JOY.Parent=t2Zl
if(((QlO(4014,2651,5)%50)==0x28))then end
task.spawn(function()
local AkU5=(0x16b-0x143)
while _Q6vi and _Q6vi.Parent do
task.wait((0.01*2/2))
_JOY.Rotation=(_JOY.Rotation+AkU5*(0.1*1.0))%((360+0x1e0)-0x1e0)
end
end)
end
zSKHV:EditOpenButton({
Title=(_waw[12]),
Icon="",
CornerRadius=UDim.new((0x270-0x270),(0x337-0x327)),
StrokeThickness=(0x108-0x106),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x216)-0x216),Color3 .fromRGB((0x1838//0x1f),(0x18e-0xa3),(0x50*0x2+0x5f))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x268-0x20e),((170+0x15a)-0x15a),(0x44*0x2+0x77))),
ColorSequenceKeypoint.new((0.75+0x0),Color3 .fromRGB((0x2b-0xd),(0x385-0x317),(0x393-0x294))),
ColorSequenceKeypoint.new((0xbe-0xbd),Color3 .fromRGB((0x50//0x8),((30+0x163)-0x163),(0x18*0x2+0x20)))
}),
Draggable=(((2-1)==0x1)),
})
zSKHV:Tag({
Title=(_waw[13]),
Color=Color3 .fromHex((_waw[14]))
})
zSKHV:Tag({
Title=(_waw[15]),
Color=Color3 .fromHex((_waw[16]))
})
if(((QlO(2367,1829,6)%64)==0x1))then end
zSKHV:Tag({
Title=(_waw[17])..os.date((_waw[18])),
Color=Color3 .fromHex((_waw[19]))
})
if getgenv().AeroScriptLoaded then return end
local OEU,AheXP,KSp,_CgJY,_MGKbq,_IjqnT,SMW,_YCn
do
local AL1Ta,_jaZ2Z
local _BLKi=16523
while _BLKi~=21304 do
if _BLKi==16523 then
getgenv().AeroScriptLoaded=(((0x1+0x0)==0x1))
_BLKi=32671
elseif _BLKi==32671 then
AL1Ta=cloneref(game:GetService((_waw[20])))
_BLKi=28037
elseif _BLKi==28037 then
OEU=cloneref(AL1Ta.LocalPlayer)
_BLKi=13117
elseif _BLKi==13117 then
_jaZ2Z=cloneref(game:GetService((_waw[21])))
_BLKi=19109
elseif _BLKi==19109 then
AheXP=cloneref(game:GetService((_waw[22])))
_BLKi=17389
elseif _BLKi==17389 then
KSp=game:GetService((_waw[23]))
_BLKi=12827
elseif _BLKi==12827 then
_CgJY=KSp.CurrentCamera
_BLKi=24708
elseif _BLKi==24708 then
_MGKbq=(0x26-0x25)
_BLKi=15364
elseif _BLKi==15364 then
_IjqnT=nil
_BLKi=14819
elseif _BLKi==14819 then
SMW=OEU.Character or OEU.CharacterAdded:Wait()
_BLKi=24306
elseif _BLKi==24306 then
_YCn=SMW:WaitForChild((_waw[24]))
_BLKi=21304
else
_BLKi=21304
end
end
end
local _qmIo5={
TreeCuttingDistance=(0x96-0x64),
MiningDistance=(0x258-0x226),
KillAuraDistance=((50+0x2b3)-0x2b3),
AutoTreeCutting=((not(0x0==0x0))),
AutoMining=((0x0==0x1)),
KillAura=(((0x1-0x1)==0x2)),
AutoCollectFruits=((2<1)),
InfiniteStamina=((0x0==0x1)),
NoHungerThirst=((2<1))
}
local kgr={}
local O3Bx=nil
if(((QlO(1468,808,3)%11)==0x1))then end
local dkUp=zSKHV:Tab({
Title=(_waw[25]),
Icon=(_waw[26]),
})
dkUp:Toggle({
Title=(_waw[27]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_HvGe)
local _RkKp=(_waw[28])
if _HvGe then
local function _FntfD()
for _zFM,DFY in pairs(kgr)do
DFY:Destroy()
end
kgr={}
local BWTb=KSp:FindFirstChild((_waw[29]))
if BWTb then
for G2O,Lrlfl in ipairs(BWTb:GetChildren())do
if Lrlfl.Name==_RkKp then
if Lrlfl:IsA((_waw[30]))or Lrlfl:IsA((_waw[31]))then
local n7Qkx=Instance.new((_waw[32]))
n7Qkx.FillColor=Color3 .fromRGB((0x179-0x7a),(0x335-0x236),(0x37-0x37))
n7Qkx.OutlineColor=Color3 .fromRGB((0x33*0x2+0x99),(0x1ee1//0x1f),(0x0-0x0))
n7Qkx.Adornee=Lrlfl
n7Qkx.Parent=_CgJY
table.insert(kgr,n7Qkx)
end
end
end
end
end
O3Bx=AheXP.Heartbeat:Connect(_FntfD)
else
if O3Bx then
O3Bx:Disconnect()
O3Bx=nil
end
for tyak,_MuJ in pairs(kgr)do
_MuJ:Destroy()
end
kgr={}
end
end
})
if(((QlO(3970,257,6)%95)==0x1e))then end
dkUp:Toggle({
Title=(_waw[33]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_bdC)
local cKsZI=(_waw[34])
if _bdC then
local function ARB()
for UxbpR,lbxLA in pairs(kgr)do
lbxLA:Destroy()
end
kgr={}
local _tertc=KSp:FindFirstChild((_waw[35]))
if _tertc then
for _QxIis,_uYpXu in ipairs(_tertc:GetChildren())do
if _uYpXu.Name==cKsZI then
if _uYpXu:IsA((_waw[36]))or _uYpXu:IsA((_waw[37]))then
local _K42hu=Instance.new((_waw[38]))
_K42hu.FillColor=Color3 .fromRGB((0x21b-0x16d),((55+0x2ec)-0x2ec),(0x1fe0//0x28))
_K42hu.OutlineColor=Color3 .fromRGB((0x15c0//0x20),((55+0x1b9)-0x1b9),(0x39*0x2+0x5a))
_K42hu.Adornee=_uYpXu
_K42hu.Parent=_CgJY
table.insert(kgr,_K42hu)
end
end
end
end
end
O3Bx=AheXP.Heartbeat:Connect(ARB)
else
if O3Bx then
O3Bx:Disconnect()
O3Bx=nil
end
for s1gQ,p1r in pairs(kgr)do
p1r:Destroy()
end
kgr={}
end
end
})
if(((QlO(3061,891,5)%62)==0x3a))then local _UtDR=0 _UtDR=_UtDR+1 end
dkUp:Toggle({
Title=(_waw[39]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(Ym1v)
local r28tV=(_waw[40])
if Ym1v then
local function _goDk()
for _T8vHs,nzF8A in pairs(kgr)do
nzF8A:Destroy()
end
kgr={}
local _WMX=KSp:FindFirstChild((_waw[41]))
if _WMX then
for Tr0uj,dio in ipairs(_WMX:GetChildren())do
if dio.Name==r28tV then
if dio:IsA((_waw[42]))or dio:IsA((_waw[43]))then
local xAb=Instance.new((_waw[44]))
xAb.FillColor=Color3 .fromRGB((0xd6-0xca),(0x1c5-0x163),(0xd4-0x3))
xAb.OutlineColor=Color3 .fromRGB((0x150-0x144),((98+0xbe)-0xbe),(0x4a*0x2+0x3d))
xAb.Adornee=dio
xAb.Parent=_CgJY
table.insert(kgr,xAb)
end
end
end
end
end
O3Bx=AheXP.Heartbeat:Connect(_goDk)
else
if O3Bx then
O3Bx:Disconnect()
O3Bx=nil
end
for XOl,HiN in pairs(kgr)do
HiN:Destroy()
end
kgr={}
end
end
})
if LZj(1)~=293195587 then error(0xe988) end
dkUp:Toggle({
Title=(_waw[45]),
Desc="",
Value=((0x0==0x1)),
Callback=function(vl5i)
local MXS=(_waw[46])
if vl5i then
local function ryPeJ()
for _lTIX5,XUQAT in pairs(kgr)do
XUQAT:Destroy()
end
kgr={}
local KiZ=KSp:FindFirstChild((_waw[47]))
if KiZ then
for _RB9j,_VqQ8 in ipairs(KiZ:GetChildren())do
if _VqQ8 .Name==MXS then
if _VqQ8:IsA((_waw[48]))or _VqQ8:IsA((_waw[49]))then
local _ZrrWF=Instance.new((_waw[50]))
_ZrrWF.FillColor=Color3 .fromRGB((0x275-0x195),(0x108//0xb),(0x3a8-0x390))
_ZrrWF.OutlineColor=Color3 .fromRGB((0x540-0x460),((24+0x127)-0x127),(0x35b-0x343))
_ZrrWF.Adornee=_VqQ8
_ZrrWF.Parent=_CgJY
table.insert(kgr,_ZrrWF)
end
end
end
end
end
O3Bx=AheXP.Heartbeat:Connect(ryPeJ)
else
if O3Bx then
O3Bx:Disconnect()
O3Bx=nil
end
for _vDfcA,_tElQg in pairs(kgr)do
_tElQg:Destroy()
end
kgr={}
end
end
})
if LZj(2)~=3591713925 then error(0x70ff) end
dkUp:Toggle({
Title=(_waw[51]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(pyJ)
local tQfN=(_waw[52])
if pyJ then
local function _Q22kS()
for _HQ0Q7,_GAFPt in pairs(kgr)do
_GAFPt:Destroy()
end
kgr={}
local _VbLz=KSp:FindFirstChild((_waw[53]))
if _VbLz then
for _Sfz3w,uCJJP in ipairs(_VbLz:GetChildren())do
if uCJJP.Name==tQfN then
if uCJJP:IsA((_waw[54]))or uCJJP:IsA((_waw[55]))then
local idoz=Instance.new((_waw[56]))
idoz.FillColor=Color3 .fromRGB((0x1a-0x1a),(0x1ee1-0x1de2),((136+0x212)-0x212))
idoz.OutlineColor=Color3 .fromRGB((0x29a-0x29a),(0xdf2-0xcf3),(0x1dc-0x154))
idoz.Adornee=uCJJP
idoz.Parent=_CgJY
table.insert(kgr,idoz)
end
end
end
end
end
O3Bx=AheXP.Heartbeat:Connect(_Q22kS)
else
if O3Bx then
O3Bx:Disconnect()
O3Bx=nil
end
for dNIA,_Df0E8 in pairs(kgr)do
_Df0E8:Destroy()
end
kgr={}
end
end
})
dkUp:Toggle({
Title=(_waw[57]),
Desc="",
Value=((0x0==0x1)),
Callback=function(wmlO)
local OIe=(_waw[58])
if wmlO then
local function opC()
for Z4Ebv,_J8ceQ in pairs(kgr)do
_J8ceQ:Destroy()
end
kgr={}
local r5O=KSp:FindFirstChild((_waw[59]))
if r5O then
for _o0F,Lc2oa in ipairs(r5O:GetChildren())do
if Lc2oa.Name==OIe then
if Lc2oa:IsA((_waw[60]))or Lc2oa:IsA((_waw[61]))then
local _DKfcY=Instance.new((_waw[62]))
_DKfcY.FillColor=Color3 .fromRGB((0xa6-0x44),(0x72-0x72),(0x41f-0x320))
_DKfcY.OutlineColor=Color3 .fromRGB((0x24c//0x6),(0xf8-0xf8),(0x27d8//0x28))
_DKfcY.Adornee=Lc2oa
_DKfcY.Parent=_CgJY
table.insert(kgr,_DKfcY)
end
end
end
end
end
O3Bx=AheXP.Heartbeat:Connect(opC)
else
if O3Bx then
O3Bx:Disconnect()
O3Bx=nil
end
for lD0j,liaS in pairs(kgr)do
liaS:Destroy()
end
kgr={}
end
end
})
dkUp:Toggle({
Title=(_waw[63]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_uLCkA)
local uxuI=(_waw[64])
if _uLCkA then
local function _s5X6i()
for nh0S,aZpo in pairs(kgr)do
aZpo:Destroy()
end
kgr={}
local _l43w=KSp:FindFirstChild((_waw[65]))
if _l43w then
for _tuX1E,fm0L in ipairs(_l43w:GetChildren())do
if fm0L.Name==uxuI then
if fm0L:IsA((_waw[66]))or fm0L:IsA((_waw[67]))then
local SAMSm=Instance.new((_waw[68]))
SAMSm.FillColor=Color3 .fromRGB((0x2e-0x2e),(0x313-0x25c),(0x10*0x2+0xdf))
SAMSm.OutlineColor=Color3 .fromRGB(((0+0x149)-0x149),(0x1be1-0x1b2a),(0x5*0x2+0xf5))
SAMSm.Adornee=fm0L
SAMSm.Parent=_CgJY
table.insert(kgr,SAMSm)
end
end
end
end
end
O3Bx=AheXP.Heartbeat:Connect(_s5X6i)
else
if O3Bx then
O3Bx:Disconnect()
O3Bx=nil
end
for hL2Nq,_MvT in pairs(kgr)do
_MvT:Destroy()
end
kgr={}
end
end
})
if LZj(3)~=329460695 then error(0x4701) end
dkUp:Toggle({
Title=(_waw[69]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_UvO)
local lk3R=(_waw[70])
if _UvO then
local function ttV()
for UWlz,Leb in pairs(kgr)do
Leb:Destroy()
end
kgr={}
local aRw=KSp:FindFirstChild((_waw[71]))
if aRw then
for zl2,p27FJ in ipairs(aRw:GetChildren())do
if p27FJ.Name==lk3R then
if p27FJ:IsA((_waw[72]))or p27FJ:IsA((_waw[73]))then
local _gscm=Instance.new((_waw[74]))
_gscm.FillColor=Color3 .fromRGB((0xd*0x2+0xc),((0+0xfc)-0xfc),(0x40d-0x30e))
_gscm.OutlineColor=Color3 .fromRGB((0x2d2-0x2ac),(0x14f-0x14f),((255+0x172)-0x172))
_gscm.Adornee=p27FJ
_gscm.Parent=_CgJY
table.insert(kgr,_gscm)
end
end
end
end
end
O3Bx=AheXP.Heartbeat:Connect(ttV)
else
if O3Bx then
O3Bx:Disconnect()
O3Bx=nil
end
for zmYYq,CMPIl in pairs(kgr)do
CMPIl:Destroy()
end
kgr={}
end
end
})
if LZj(4)~=1465919740 then error(0x3abf) end
dkUp:Toggle({
Title=(_waw[75]),
Desc="",
Value=((2<1)),
Callback=function(jYy)
local _g2x=(_waw[76])
if jYy then
local function t3r10()
for _fIy,_SADh in pairs(kgr)do
_SADh:Destroy()
end
kgr={}
local H2Lxh=KSp:FindFirstChild((_waw[77]))
if H2Lxh then
for qQ3EI,_odyZ in ipairs(H2Lxh:GetChildren())do
if _odyZ.Name==_g2x then
if _odyZ:IsA((_waw[78]))or _odyZ:IsA((_waw[79]))then
local AkBSV=Instance.new((_waw[80]))
AkBSV.FillColor=Color3 .fromRGB((0x2e1-0x2e1),(0x165-0x99),(0x168-0x69))
AkBSV.OutlineColor=Color3 .fromRGB((0xe6-0xe6),(0x1188-0x10bc),(0x22dd-0x21de))
AkBSV.Adornee=_odyZ
AkBSV.Parent=_CgJY
table.insert(kgr,AkBSV)
end
end
end
end
end
O3Bx=AheXP.Heartbeat:Connect(t3r10)
else
if O3Bx then
O3Bx:Disconnect()
O3Bx=nil
end
for VnXmj,_A6nol in pairs(kgr)do
_A6nol:Destroy()
end
kgr={}
end
end
})
dkUp:Toggle({
Title=(_waw[81]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_ntgk)
local MYN4X=(_waw[82])
if _ntgk then
local function _mkb()
for ebjW,zzw in pairs(kgr)do
zzw:Destroy()
end
kgr={}
local _mENPm=KSp:FindFirstChild((_waw[83]))
if _mENPm then
for _cNHKy,IPagF in ipairs(_mENPm:GetChildren())do
if IPagF.Name==MYN4X then
if IPagF:IsA((_waw[84]))or IPagF:IsA((_waw[85]))then
local oLeMb=Instance.new((_waw[86]))
oLeMb.FillColor=Color3 .fromRGB((0xf8-0xf8),(0x19a0-0x18d3),(0x25da//0x26))
oLeMb.OutlineColor=Color3 .fromRGB(((0+0x14a)-0x14a),(0x36*0x2+0x61),(0x50*0x2+0x5f))
oLeMb.Adornee=IPagF
oLeMb.Parent=_CgJY
table.insert(kgr,oLeMb)
end
end
end
end
end
O3Bx=AheXP.Heartbeat:Connect(_mkb)
else
if O3Bx then
O3Bx:Disconnect()
O3Bx=nil
end
for x9Mg,_ZIcl in pairs(kgr)do
_ZIcl:Destroy()
end
kgr={}
end
end
})
local ehYuP=zSKHV:Tab({
Title=(_waw[87]),
Icon=(_waw[88]),
})
ehYuP:Slider({
Title=(_waw[89]),
Desc=(_waw[90]),
Value={
Min=(0x34b-0x33b),
Max=(0x3e8//0x5),
Default=((50+0x1e7)-0x1e7),
},
Callback=function(_cvDb)
_qmIo5 .KillAuraDistance=_cvDb
end
})
if(((QlO(3754,4026,1)%12)==0x4))then local _CGfp=0 _CGfp=_CGfp+1 end
ehYuP:Toggle({
Title=(_waw[91]),
Desc=(_waw[92]),
Value=((0x0==0x1)),
Callback=function(_HQV)
_qmIo5 .KillAura=_HQV
spawn(function()
while _qmIo5 .KillAura and wait()do
pcall(function()
local _RlEXm,jMR=nil,math.huge
local _b4npy=_qmIo5 .KillAuraDistance or(0x79e-0x76c)
for HXW2q,yqv in next,workspace.Enemies:GetChildren()do
if yqv then
local sHem=(OEU.Character.HumanoidRootPart.Position-yqv:GetPivot().Position).Magnitude
if sHem<=_b4npy and sHem<jMR then
_RlEXm=yqv
jMR=sHem
end
end
end
if _RlEXm then
game:GetService((_waw[93])).Network.Items.ToolAction:FireServer((_waw[94]),_RlEXm)
end
end)
end
end)
end
})
ehYuP:Slider({
Title=(_waw[95]),
Desc=(_waw[96]),
Value={
Min=(0x96-0x95),
Max=(0x4e20-0x4c2c),
Default=(0x150//0x15),
},
Callback=function(_nX0)
_MGKbq=_nX0
end
})
if LZj(0)~=2184835377 then error(0xa36a) end
ehYuP:Toggle({
Title=(_waw[97]),
Desc=(_waw[98]),
Value=(((0x1-0x1)==0x2)),
Callback=function(AMCJJ)
if AMCJJ then
_IjqnT=AheXP.Heartbeat:Connect(function()
if SMW and _YCn then
if _YCn.MoveDirection.Magnitude>(0x26d-0x26d)then
SMW:TranslateBy(_YCn.MoveDirection*_MGKbq/(0x2ab-0x297))
end
end
end)
elseif _IjqnT then
_IjqnT:Disconnect()
_IjqnT=nil
end
end
})
if LZj(1)~=293195587 then error(0xe127) end
ehYuP:Slider({
Title=(_waw[99]),
Desc=(_waw[100]),
Value={
Min=(0x120-0x110),
Max=(0x24a-0x182),
Default=((50+0x13d)-0x13d),
},
Callback=function(cvZts)
_qmIo5 .TreeCuttingDistance=cvZts
end
})
if LZj(2)~=3591713925 then error(0x5bd0) end
Tab1010:Toggle({
Title=(_waw[101]),
Desc=(_waw[102]),
Value=(((0x1-0x1)==0x2)),
Callback=function(Ud8W)
_qmIo5 .AutoTreeCutting=Ud8W
spawn(function()
while _qmIo5 .AutoTreeCutting and wait()do
pcall(function()
local _EbEsr,nHde=nil,math.huge
local zL9R=_qmIo5 .TreeCuttingDistance or(0x47e//0x17)
for _Diad,SpC in next,workspace.Spawned:GetChildren()do
if SpC and SpC.Name:find((_waw[103]))then
local x0Q=(OEU.Character.HumanoidRootPart.Position-SpC:GetPivot().Position).Magnitude
if x0Q<=zL9R and x0Q<nHde then
_EbEsr=SpC
nHde=x0Q
end
end
end
if _EbEsr then
game:GetService((_waw[104])).Network.Items.ToolAction:FireServer((_waw[105]),_EbEsr,(((0x1-0x1)==0x2)))
end
end)
end
end)
end
})
ehYuP:Slider({
Title=(_waw[106]),
Desc=(_waw[107]),
Value={
Min=(0x7*0x2+0x2),
Max=((200+0xd1)-0xd1),
Default=((50+0xdc)-0xdc),
},
Callback=function(_lb3V)
_qmIo5 .MiningDistance=_lb3V
end
})
if(((QlO(3591,1052,1)%84)==0x41))then end
ehYuP:Toggle({
Title=(_waw[108]),
Desc=(_waw[109]),
Value=(((0x1-0x1)==0x2)),
Callback=function(lYvI)
_qmIo5 .AutoMining=lYvI
spawn(function()
while _qmIo5 .AutoMining and wait()do
pcall(function()
local ICC,EaMc=nil,math.huge
local yU1=_qmIo5 .MiningDistance or(0x13a-0x108)
for _gjo,Z9j in next,workspace.Spawned:GetChildren()do
if Z9j and require(Z9j.Config).handlerModule==(_waw[110])then
local _at7=(OEU.Character.HumanoidRootPart.Position-Z9j:GetPivot().Position).Magnitude
if _at7<=yU1 and _at7<EaMc then
ICC=Z9j
EaMc=_at7
end
end
end
if ICC then
game:GetService((_waw[111])).Network.Items.ToolAction:FireServer((_waw[112]),ICC,(((0x1-0x1)==0x2)))
end
end)
end
end)
end
})
if LZj(3)~=329460695 then error(0xfef5) end
local a1iJz=((not(0x0==0x0)))
if LZj(4)~=1465919740 then error(0x45e1) end
ehYuP:Toggle({
Title=(_waw[113]),
Desc=(_waw[114]),
Value=((2<1)),
Callback=function(nwSVo)
a1iJz=nwSVo
while a1iJz and wait()do
game:GetService((_waw[115])).Network.Character.TakeStamina:FireServer(-math.huge)
end
end
})
