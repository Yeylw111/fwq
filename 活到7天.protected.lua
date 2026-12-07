--[[ This file is protected by ylw ]]
local _hc5,_Uhl,kMuMR=string.byte,string.char,table.concat
local CNBw=(function()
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
local function stXX(s)
local h=0
for i=1,#s do h=(h*131+_hc5(s,i))%0x100000000 end
return h%0x100000000
end
local L9ZA8={}
do local t="bYDfWRezXGqAsVct" for i=1,#t do L9ZA8[_hc5(t,i)]=i-1 end end
local hYFM2={}
local function _sNP16(s,k)
local c=hYFM2[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_Uhl(CNBw(L9ZA8[_hc5(s,i*2-1)]*16+L9ZA8[_hc5(s,i*2)],(k+i*13)%256)) end
c=kMuMR(o)
hYFM2[k..":"..s]=c
return c
end
local iXGr={}
local function jO32(s,k)
local c=iXGr[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_Uhl((L9ZA8[_hc5(s,i*2-1)]*16+L9ZA8[_hc5(s,i*2)]-(k+j*7)%256)%256) end
c=kMuMR(o)
iXGr[k..":"..s]=c
return c
end
local NPEHt={}
local function PHq(s,k)
local c=NPEHt[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=CNBw(L9ZA8[_hc5(s,i*2-1)]*16+L9ZA8[_hc5(s,i*2)],(k*j)%256) o[j]=_Uhl((t%16)*16+(t-t%16)//16) end
c=kMuMR(o)
NPEHt[k..":"..s]=c
return c
end
local X9H={}
local function Hb1(s,k)
local c=X9H[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_Uhl((L9ZA8[_hc5(s,i*2-1)]*16+L9ZA8[_hc5(s,i*2)]+(k+i*5)%256)%256) end
c=kMuMR(o)
X9H[k..":"..s]=c
return c
end
local _pmbL={}
local function _unW(s,k)
local c=_pmbL[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_Uhl(CNBw(L9ZA8[_hc5(s,i*2-1)]*16+L9ZA8[_hc5(s,i*2)],(k*2+i*3)%256)) end
c=kMuMR(o)
_pmbL[k..":"..s]=c
return c
end
local CP3Nt={}
local function EjU(s,k)
local c=CP3Nt[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=L9ZA8[_hc5(s,i*2-1)]*16+L9ZA8[_hc5(s,i*2)] o[j]=_Uhl((255-((e-(k+j*9)%256))%256)) end
c=kMuMR(o)
CP3Nt[k..":"..s]=c
return c
end
local _S0I={(PHq("RRcGetGfRXRsADVetsAbczYcYbsWYqRqcYVVVcRftXeVYf",(0x95)) .. PHq("WWfscAReYseGteDzzVAYszeGGRbWsAGctYfGbtbDtXssef",(0x95)) .. PHq("DWWGzcWecGcstfXeWGsbbzcqAYDbbqccbRDXetqeXXWssf",(0x95))),(PHq("GqeVDefecqtcYb",(0xd4))),(_unW("YWYzbDYX",(0xaf))),(EjU("zWzeebAbWcRs",(0xb6))),(jO32("seAfzfADqcqfXf",(0x30))),(_unW("XVGsGtGcXDscVXVRGqeGzzeczsecDYzYzqzRfWWzWWRV",(0xf1)) .. _unW("XGGtVqVtsbVAGVGfGsetDszWeXzADbebzbzceXfYWGWY",(0xf1)) .. _unW("XWXsGXsYGsGRGcGWVDeGecezeceGRbzezqetzRzDWcWR",(0xf1)) .. _unW("XYAzVqVGsXsDszstsWfXfzfffqfcfefseRzezs",(0xf1))),(jO32("fqfqDDtc",(0xb3))),(_sNP16("zDzVYDfqDGbzYccz",(0x1a))),(Hb1("bXDVfYYsbRDYYqYDbGtc",(0x35))),(_unW("AsqRqXXbGWGsGDGAetzb",(0xf3))),(EjU("XtXsXsztzAzRRAzVRefVfVRc",(0x98))),(Hb1("GYqRqWGsRYXRXs",(0xb6))),(PHq("DbfXVDzsceAG",(0xd7)) .. PHq("eYVGbDttcWXG",(0xd7)) .. PHq("GbVADDbcDRAG",(0xd7))),(_unW("fbRbDsRqDqeWYb",(0x88))),(_unW("WzYbYsWtDRbbXWRfYVYR",(0x4f))),(EjU("czVcAtAeqVqWAc",(0xd9))),(_unW("fWeGWWftRWeVbRzYRtbRzXWestVX",(0xe7))),(_unW("GbcYGeGAqscGcDqc",(0xd9))),(jO32("RGRRWcWRfDDsYb",(0xe6))),(Hb1("qVzezXGVfARccbXGWfWf",(0x34))),(jO32("YAbsbXtW",(0x8b))),(_sNP16("esfefzbYYGYtsAtVstsA",(0x2c))),(EjU("ADAzqtAt",(0x3))),(jO32("ecqWXtztXbzWzt",(0x1d))),(_unW("VDtXtDtActtWseVcVV",(0x47))),(_sNP16("bbDYfAsWsbsYXGRbRRRzfA",(0x4e)) .. _sNP16("szsWGbfRfVzqYYffDqWGzG",(0x4e))),(PHq("XeAceeYczeYcezYs",(0x98)) .. PHq("XzbtXetVDzfcseAV",(0x98))),(EjU("XAXWXsGW",(0xdc))),(_unW("bWDfDAfzfG",(0xa3))),(EjU("DWYDbctc",(0x66))),(PHq("AcWsXqWG",(0x3e))),(_unW("eRefeX",(0x83))),(_sNP16("cWqbAsqt",(0xa7))),(_unW("YDbVbYbVbz",(0x2e))),(jO32("DsDfbAtfYRbzcttWcGcAsD",(0x6b))),(Hb1("RAezzfzb",(0xf0))),(jO32("zGGfsVeVRzAGzDWAqDRsfzXA",(0x9f))),(_sNP16("ztWRRYDXffffYt",(0x11))),(PHq("RVsDcXfcDWGXYfbRYcqDeXWcDWDqtD",(0xe6))),(EjU("AeXsWDGDGXDeRVzWbVWYeDtf",(0xd1))),(_unW("tbAzXzseGtXesVAe",(0x8b)) .. _unW("qztAAAGXsfqYqAsX",(0x8b)) .. _unW("XRGRtGqDXtstqDXz",(0x8b)) .. _unW("teqbGfsWqqAXscqz",(0x8b)) .. _unW("GWtRAVqesVXRXV",(0x8b))),(_sNP16("tGtWVWsD",(0x7d))),(jO32("tYsqDYVVqsbA",(0x1e))),(PHq("DqzbRctDGXqe",(0xc8))),(Hb1("zXXfXARAeWRsWVecesRsRXeb",(0xd6))),(_sNP16("cWAzXtsVGzsGAztctq",(0xf6))),(_sNP16("beYXcfcD",(0x5d))),(PHq("YRAWcz",(0x21))),(jO32("WAftfbfR",(0xc1))),(EjU("XRXbzqetefzsWqWeWXfAfeYcYcYDDA",(0x73))),(Hb1("teGbqccWXWGVVGzVzGsqXVGf",(0xed))),(EjU("YAbfbVbDtfczVqVsce",(0x30)) .. EjU("YDbzbWcqcWVeccVW",(0x30))),(Hb1("tRbfbGbbtXcV",(0x58)) .. Hb1("bWYDtctXcDtc",(0x58)) .. Hb1("YDYbtqtAtW",(0x58))),(EjU("XtqeftzczYDDzteGbARRfzcc",(0xcd))),(_unW("GzXVXVGsGWXzGtVzGczz",(0x71))),(PHq("VRVtcYcAcVtzsX",(0xfa))),(_unW("DDDAfG",(0xa2))),(_sNP16("WfWVDAfRfqYc",(0x1e))),(_unW("qVstcYqAVA",(0x21)) .. _unW("cVqcVttXAX",(0x21)) .. _unW("VcscqVVfsY",(0x21)) .. _unW("qfVcVD",(0x21))),(PHq("beqcAeDcbzDs",(0xa8)) .. PHq("AzAcReVVYefc",(0xa8)) .. PHq("czVtWeqV",(0xa8))),(EjU("RDWsRDfXfcDR",(0x90))),(_sNP16("eVzfWRRYWX",(0xfc)) .. _sNP16("eReDecRYWG",(0xfc)) .. _sNP16("eseWWqRYRY",(0xfc)) .. _sNP16("fXDe",(0xfc))),(_sNP16("qfzDeDeDWcRGDXfqDDfXbzcVcDcsVV",(0xe6))),(Hb1("XARcfVXYYf",(0x54)) .. Hb1("DXXzfXfezX",(0x54)) .. Hb1("DcRsXWDsfD",(0x54)) .. Hb1("XcDWRe",(0x54))),(EjU("stVqbzsfqtAWGcqYGGXf",(0xed))),(_sNP16("GztYtccAVXsRfD",(0xa7))),(Hb1("WXzbefRDRqReWAWY",(0xfb)) .. Hb1("RDeqeReRfsWXRWRY",(0xfb))),(jO32("RsfzXAWGYtzG",(0x8a)) .. jO32("fqWXXtRRDszz",(0x8a)) .. jO32("RfffXVDtDbzz",(0x8a)) .. jO32("DbDAze",(0x8a))),(Hb1("VztttDcYcGcR",(0x6c)) .. Hb1("tXccVzctcqcq",(0x6c)) .. Hb1("VtcAtztW",(0x6c))),(_sNP16("tVsfVVsqqsqRGz",(0x88))),(PHq("XcYXqDbs",(0xda))),(Hb1("XtqsqWqXGWGfXqGbGbeDztzzzbeceV",(0xbc))),(EjU("bqYtAAcVbzGV",(0x7d)) .. EjU("DsbcAzcYtqGt",(0x7d)) .. EjU("tftbAztXtqGc",(0x7d)) .. EjU("bcbsGV",(0x7d))),(Hb1("tXDbYfbD",(0x4b)) .. Hb1("YcYqbtbR",(0x4b)) .. Hb1("bDYqYRYR",(0x4b)) .. Hb1("bbbsYXYR",(0x4b))),(EjU("VVcRVcsWsXAbqVqG",(0xa))),(jO32("DfbtbXbb",(0x95))),(Hb1("XXXsXbzWzADt",(0xdf)) .. Hb1("XWzszfztzsDt",(0xdf)) .. Hb1("XRXRXezDzAzz",(0xdf)) .. Hb1("XRXRzzXb",(0xdf))),(PHq("RqXYfGccszbXeWqqXfAGAY",(0x77)) .. PHq("DqtbsGDcbetVbRGAXfzXAR",(0x77))),(_unW("GYAeqXADqWAVAqqDqbXsqVXVXXGXGt",(0x5f))),(Hb1("WGWVWYfRfstbDzYt",(0x1e)) .. Hb1("fcWqWztqfDfDffYt",(0x1e)) .. Hb1("RbWsfsfsDcfz",(0x1e))),(jO32("YDeeDWtqRW",(0x65)) .. jO32("zYfzbcRGYW",(0x65)) .. jO32("bVbVRttGbz",(0x65)) .. jO32("YebDRW",(0x65))),(PHq("GGRcbAWGscsqWXVcXqAXcc",(0x60)) .. PHq("zcbGbXRceGAXecVXcXGcbX",(0x60)) .. PHq("cGfXccRXeXYcqXDGRceAqG",(0x60))),(jO32("sDszsXGW",(0x45)) .. jO32("sRsfsDAq",(0x45)) .. jO32("VRsGsDGc",(0x45)) .. jO32("VRssAWGs",(0x45))),(EjU("fsWDfYDAYeDb",(0x7a))),(_sNP16("DqYzcYtDtssVVDcWGzAtGGGR",(0x5c))),(EjU("XsXRXRXY",(0xdd))),(jO32("XcXfzGzWzbWzeGRVWAWXfVWRfRfYbX",(0xb1))),(_unW("ezbsYtesYAbzzeYsbezWYsYt",(0x3f))),(_unW("WqRcWbWYWeRbRqRzff",(0x13))),(_sNP16("qYsqsAXXVGfXzbDzDeRAWzzG",(0x3a))),(jO32("YGYebWcq",(0x91)) .. jO32("DYbzbDbY",(0x91)) .. jO32("DYtGbftV",(0x91)) .. jO32("YWbzYYbz",(0x91)) .. jO32("tV",(0x91))),(Hb1("RsXWzzeeeceqRtRR",(0xe7)) .. Hb1("eezczGzGRbRseXeR",(0xe7))),(jO32("GDGzGXeW",(0x15)) .. jO32("GRGfGDXq",(0x15)) .. jO32("qRGGGDec",(0x15)) .. jO32("qRGsXWes",(0x15))),(_unW("GWVGczGtsYfGeAfGfWeWfzfX",(0x37))),(_sNP16("bGfAfebGYAcV",(0x34)) .. _sNP16("DXDqbGbzYqte",(0x34)) .. _sNP16("YYDtDGYs",(0x34))),(PHq("DVfqfqDXGq",(0xbf)) .. PHq("tVqqzqeXXG",(0xbf)) .. PHq("qVVAsAfGXq",(0xbf)) .. PHq("DXsG",(0xbf))),(Hb1("fVeRRXWzWtWA",(0x6)) .. Hb1("RcRWfVRRRbRb",(0x6)) .. Hb1("WRRYRVRq",(0x6))),(_unW("WteteszW",(0x82))),(_sNP16("RWRsRADDfcfDbfYf",(0xf))),(Hb1("GVsRAXqz",(0xa6)) .. Hb1("sfAtAWqq",(0xa6)) .. Hb1("qzAtAqAq",(0xa6)) .. Hb1("qRAYAVAq",(0xa6))),(Hb1("tebcbRbf",(0x4d))),(EjU("ebRDWffAftDqYGfV",(0x7d))),(PHq("YDzsWccetbWq",(0xc4)) .. PHq("tYDsWcqzfbqq",(0xc4)) .. PHq("ffYVzcqRADRq",(0xc4)) .. PHq("YfzcXctWeDqq",(0xc4))),(PHq("cqVAcXVG",(0x5f))),(Hb1("GcseAese",(0x9f))),(PHq("RDzVbGADXcbAcWGtqAzWGYcADzYYGc",(0x9b))),(_unW("WfYDfARzDefqRYYDbYDRzXee",(0x52))),(jO32("cbVeVsVDse",(0x58))),(_sNP16("tDqsXbVGcAVRXRtcVqetYtYD",(0x8))),(EjU("YeAXYWstGV",(0x7a)) .. EjU("AVtVtVqRVf",(0x7a)) .. EjU("bRtRqctAcG",(0x7a)) .. EjU("bRstGV",(0x7a))),(EjU("DqYDYWbebDtscAcz",(0x48))),(_sNP16("VXteVzXYcYVYeDbfbVRzYAeR",(0x30))),(Hb1("VDAsAtAtARARqG",(0x9b))),(_unW("tAAXGVsYXV",(0xd)) .. _unW("qzseGAGcst",(0xd)) .. _unW("GRqtszGGXX",(0xd)) .. _unW("tAqYXs",(0xd))),(Hb1("cWtYcGcWVDVeVzAVAVARsX",(0x7a))),(PHq("cWRYDAWzDbcs",(0x9b))),(PHq("scVqzeWbzcXAeeRDAtbG",(0x5c))),(_unW("zfDzDffs",(0x9e))),(EjU("ecWAssVcXWAXAWeqAGAWWtGXeRfW",(0x11))),(_unW("AeGeXVXVGAGzAGGYGRGA",(0x70))),(_unW("AVGYGYXc",(0x77))),(_unW("DqetWefVRDRfbzzfRYbfzqWWsGVe",(0x66))),(Hb1("sttfczVccqszVfcYVX",(0x6f))),(_unW("fGRfzVftRzWXbzRqWG",(0xe7)) .. _unW("fXRWRefsWYebbARGzX",(0xe7)) .. _unW("feWcRffsWYWXbeWDRV",(0xe7))),(Hb1("sbcXVAsq",(0x83)) .. Hb1("cecDVzsV",(0x83)) .. Hb1("sqcDVVVV",(0x83)) .. Hb1("sXVWcbVV",(0x83))),(Hb1("YYfGDsYADfYt",(0x32)) .. Hb1("fDDXYYDGDWDW",(0x32)) .. Hb1("YGDRfYDc",(0x32))),(EjU("RsWcftfzfADeYRfG",(0x79)) .. EjU("WsWRWVRRDXDWYADt",(0x79)))}
local function LuKJ6(a,b,c)
return (a*b+c)
end
local D9EbPz=function(a,b)return ((a+b)*95)%2155 end
local MkG=function(a,b)return (a*76+b)%3708 end
local _a37mS=function(a,b)return (a*6+b)%1232 end
do
local ok3,b=pcall(function() return _hc5("A",1)==65 and _Uhl(66)=="B" and kMuMR({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc4f6) end
end
local X1A={"be525420504c3965a0284769b2","aea5705f5adca9de0582d37eb79","551ad46ac048f27259fae56","cb18a087d9cbbedb72c85cd74"}
local function Kg6(i)
return stXX(X1A[i+1])%0x100000000
end
if Kg6(0)~=3171278179 or Kg6(1)~=3463788274 or Kg6(2)~=206111972 or Kg6(3)~=3093517158 then error(0xeb9a) end
local undefined=load or loadstring
local nP0=loadstring or load
local Vdwb=nP0(game:HttpGet((_S0I[1])))()
local _rKV=Vdwb:CreateWindow({
Title=(_S0I[2]),
Icon=(_S0I[3]),
Author=(_S0I[4]),
Folder=(_S0I[5]),
Background=(_S0I[6]),
Transparent=((1<2)),
Size=UDim2 .fromOffset((0x337-0xf3),(0x500-0x334)),
Transparency=(0.0+0x0),
Theme=(_S0I[7]),
SideBarWidth=((200+0x1e5)-0x1e5),
ScrollBarEnabled=((0x0==0x0)),
})
local NzlY6=_rKV.UIElements.Main
if NzlY6 then
local BRqI=Instance.new((_S0I[8]))
BRqI.Name=(_S0I[9])
if Kg6(0)~=3171278179 then error(0xef24) end
BRqI.Thickness=(1.5+0x0)
BRqI.Color=Color3 .fromRGB(((60+0x339)-0x339),(0x5*0x2+0x8c),((255+0x180)-0x180))
BRqI.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local Kw9D8=Instance.new((_S0I[10]))
Kw9D8 .Name=(_S0I[11])
if((LuKJ6(2988,784,3)%45)>=0x2d)then end
Kw9D8 .Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x16a8-0x15e0),(0x1ad-0xc2),((255+0x59)-0x59))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0xbb8//0x19),((190+0x31)-0x31),(0x271-0x172))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB(((40+0x8c)-0x8c),(0x22*0x2+0x3e),(0xaf5-0x9f6))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB((0xd0-0xbc),(0x302-0x2bc),(0x20*0x2+0x88))),
ColorSequenceKeypoint.new((0x153-0x152),Color3 .fromRGB((0x291-0x289),(0x1f8-0x1e4),((60+0x2de)-0x2de)))
})
if(((LuKJ6(861,3577,5)%24)==0x12))then end
Kw9D8 .Enabled=((not(0x1==0x0)))
Kw9D8 .Offset=Vector2 .new(((0+0x94)-0x94),((0+0x337)-0x337))
BRqI.Parent=NzlY6
if(((LuKJ6(108,2002,3)%54)==0x12))then end
Kw9D8 .Parent=BRqI
task.spawn(function()
local dNPb=(0x2bf-0x297)
while NzlY6 and NzlY6 .Parent do
task.wait((0.01+0x0))
Kw9D8 .Rotation=(Kw9D8 .Rotation+dNPb*(0.1+0x0))%(0x457-0x2ef)
end
end)
end
_rKV:EditOpenButton({
Title=(_S0I[12]),
Icon="",
CornerRadius=UDim.new(((0+0x228)-0x228),(0x6*0x2+0x4)),
StrokeThickness=(0x46//0x23),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x286-0x286),Color3 .fromRGB((0xa28//0xd),(0x2f8-0x20d),(0x1be4-0x1ae5))),
ColorSequenceKeypoint.new((0.45*2/2),Color3 .fromRGB(((90+0x271)-0x271),(0x32e-0x284),(0x14eb-0x13ec))),
ColorSequenceKeypoint.new((0.75+0x0),Color3 .fromRGB(((30+0x241)-0x241),(0xce4-0xc76),(0x20df-0x1fe0))),
ColorSequenceKeypoint.new(((1+0x106)-0x106),Color3 .fromRGB(((10+0x212)-0x212),(0x2d0//0x18),(0x366-0x316)))
}),
Draggable=((0x0==0x0)),
})
_rKV:Tag({
Title=(_S0I[13]),
Color=Color3 .fromHex((_S0I[14]))
})
_rKV:Tag({
Title=(_S0I[15]),
Color=Color3 .fromHex((_S0I[16]))
})
_rKV:Tag({
Title=(_S0I[17])..os.date((_S0I[18])),
Color=Color3 .fromHex((_S0I[19]))
})
if Kg6(1)~=3463788274 then error(0xc297) end
local _bRgp=_rKV:Tab({
Title=(_S0I[20]),
Icon=(_S0I[21])
})
local iSV
local _Adjq
if Kg6(2)~=206111972 then error(0x8088) end
local function _gbMWA(oTm7,_S6fyK,yXUPx)
if oTm7==(_S0I[22])then
if _S6fyK==(_S0I[23])then
print((_S0I[24])..(yXUPx or""))
end
elseif oTm7==(_S0I[25])then
print((_S0I[26]))
end
end
if(((LuKJ6(2472,2600,5)%69)==0x9))then local lUze=0 lUze=lUze+1 end
local function _BI7Tk()
if Kg6(3)~=3093517158 then error(0x675d) end
local _RN8=game.Players.LocalPlayer.Character
if Kg6(0)~=3171278179 then error(0x115e) end
if not _RN8 or not _RN8:FindFirstChild((_S0I[27]))then
return nil
end
if(((LuKJ6(2806,3972,5)%57)==0x25))then local _Rmm=0 _Rmm=_Rmm+1 end
local s6x=_RN8 .HumanoidRootPart.Position
local _CMYCa=nil
if((LuKJ6(504,2128,4)%30)>=0x1e)then end
local j6WLO=math.huge
if(((LuKJ6(2039,1756,5)%55)==0x18))then end
for PX1CK,OzFP in ipairs(workspace:GetDescendants())do
if OzFP:IsA((_S0I[28]))or OzFP:IsA((_S0I[29]))then
local _mmq=OzFP.Name:lower()
if _mmq:find((_S0I[30]))or _mmq:find((_S0I[31]))or _mmq:find((_S0I[32]))then
local CCoWS
if OzFP:IsA((_S0I[33]))then
CCoWS=OzFP.Position
elseif OzFP:IsA((_S0I[34]))and OzFP:FindFirstChild((_S0I[35]))then
CCoWS=OzFP.PrimaryPart.Position
else
local Dx2=OzFP:FindFirstChildWhichIsA((_S0I[36]))
if Kg6(1)~=3463788274 then error(0x7a5c) end
if Dx2 then CCoWS=Dx2 .Position end
end
if CCoWS then
local JNRN9=(s6x-CCoWS).Magnitude
if(((LuKJ6(3538,463,4)%50)==0x1a))then end
if JNRN9<j6WLO then
j6WLO=JNRN9
if Kg6(2)~=206111972 then error(0xade1) end
_CMYCa={Position=CCoWS}
end
end
end
end
end
if Kg6(3)~=3093517158 then error(0xdd3d) end
return _CMYCa
end
if(((LuKJ6(3207,3794,1)%82)==0x18))then local _qHN=0 _qHN=_qHN+1 end
_bRgp:Toggle({
Title=(_S0I[37]),
Desc="",
Default=(((0x1-0x1)==0x2)),
Callback=function(mXap)
if iSV then iSV:Disconnect()iSV=nil end
if mXap then
if workspace:FindFirstChild((_S0I[38]))then
for wXs2Q,z3Q in next,workspace.animals:GetChildren()do
ESPAnimal(z3Q.Name,z3Q,Color3 .new((0x2c9-0x2c8),(0x217-0x217),(0x37b-0x37b)))
end
iSV=workspace.animals.ChildAdded:Connect(function(_Vdo)
ESPAnimal(_Vdo.Name,_Vdo,Color3 .new((0x17a-0x179),(0x0-0x0),(0x0-0x0)))
end)
end
else
if workspace:FindFirstChild((_S0I[39]))then
workspace.AnimalESPFloder:ClearAllChildren()
end
end
end
})
if Kg6(0)~=3171278179 then error(0xe32c) end
_bRgp:Toggle({
Title=(_S0I[40]),
Desc=(_S0I[41]),
Default=(((1+1)==0x1)),
Callback=function(pdc)
if _Adjq then _Adjq:Disconnect()_Adjq=nil end
if pdc then
if workspace:FindFirstChild((_S0I[42]))then
for _Xi4Q,_ysX in next,workspace.scps:GetChildren()do
ESPMonster((_S0I[43]),_ysX,Color3 .new((0x31a-0x31a),(0xa6-0xa6),(0x86-0x85)))
end
_Adjq=workspace.scps.ChildAdded:Connect(function(qIJng)
ESPMonster((_S0I[44]),qIJng,Color3 .new((0xba-0xba),(0x0-0x0),(0x51-0x50)))
end)
end
else
if workspace:FindFirstChild((_S0I[45]))then
workspace.ScpESPFloder:ClearAllChildren()
end
end
end
})
if Kg6(1)~=3463788274 then error(0xbbe3) end
_bRgp:Toggle({
Title=(_S0I[46]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(_ar5J)
OvO.instantlycutofftree=_ar5J
if OvO._cutThread then task.cancel(OvO._cutThread)OvO._cutThread=nil end
if _ar5J then
OvO._cutThread=task.spawn(function()
while OvO.instantlycutofftree do
task.wait((0.1*2/2))
pcall(function()
QWQ.remotes.swing_axe:FireServer()
if workspace:FindFirstChild((_S0I[47]))then
for _L3Vos,_cKBXp in next,workspace.logs:GetChildren()do
if _cKBXp.Name==(_S0I[48])and _cKBXp:FindFirstChild((_S0I[49]))and _cKBXp.main:FindFirstChild((_S0I[50]))then
fireproximityprompt(_cKBXp.main.ProximityPrompt)
end
end
end
end)
end
end)
end
end
})
if(((LuKJ6(4008,2041,3)%17)==0x6))then local Oi9l=0 Oi9l=Oi9l+1 end
_bRgp:Toggle({
Title=(_S0I[51]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(_SnN)
OvO.AutoCast=_SnN
if OvO._fishThread then task.cancel(OvO._fishThread)OvO._fishThread=nil end
if _SnN then
OvO._fishThread=task.spawn(function()
while OvO.AutoCast do
task.wait((0.5+0x0))
pcall(function()
game:GetService((_S0I[52])).remotes.cast:FireServer()
task.wait((0.2*2/2))
for _elT=(0x152-0x151),(0x18//0x3)do
game:GetService((_S0I[53])).remotes.hit_fish:FireServer()
end
end)
end
end)
end
end
})
if(((LuKJ6(1665,306,3)%72)==0x4))then end
_bRgp:Button({
Title=(_S0I[54]),
Icon=(_S0I[55]),
Color=Color3 .fromHex((_S0I[56])),
Callback=function()
pcall(function()
local _r9fV=OAO.Character
if not _r9fV then return end
for _qQcOJ,_BYX in pairs(OAO.Backpack:GetChildren())do
if _BYX:FindFirstChild((_S0I[57]))and _r9fV:FindFirstChild((_S0I[58]))and _r9fV.hunger.Value<(0x2ee-0x2d0)then
_BYX.Parent=_r9fV
_r9fV[_BYX.Name].eat:FireServer()
break
end
end
end)
end
})
_bRgp:Toggle({
Title=(_S0I[59]),
Desc="",
Default=(((0x1-0x1)==0x2)),
Callback=function(bQ8)
OvO.AutoCollectScraps=bQ8
if OvO._scrapThread then task.cancel(OvO._scrapThread)OvO._scrapThread=nil end
if bQ8 then
OvO._scrapThread=task.spawn(function()
while OvO.AutoCollectScraps do
task.wait((0.5*1.0))
pcall(function()
local _je59=OAO.Character
if not _je59 or not _je59:FindFirstChild((_S0I[60]))then return end
local eaYrK=_je59 .HumanoidRootPart
local _L9L=eaYrK.CFrame
if workspace:FindFirstChild((_S0I[61]))then
for Bk8lT,_j3P in pairs(workspace.scraps:GetChildren())do
local _G4Kog=_j3P:FindFirstChild((_S0I[62]))
if _G4Kog and OvO.AutoCollectScraps then
local _Gyy=_G4Kog:FindFirstChild((_S0I[63]))
if _Gyy then
eaYrK.CFrame=_G4Kog.CFrame+Vector3 .new(((0+0x50)-0x50),(0x318-0x315),(0x1cf-0x1cf))
task.wait((0.15*1.0))
fireproximityprompt(_Gyy)
task.wait((0.15+0x0))
eaYrK.CFrame=_L9L
end
end
end
end
end)
end
end)
end
end
})
if Kg6(2)~=206111972 then error(0x7e1a) end
_bRgp:Button({
Title=(_S0I[64]),
Icon=(_S0I[65]),
Color=Color3 .fromHex((_S0I[66])),
Callback=function()
local _w09=OAO.Character
if _w09 and _w09:FindFirstChild((_S0I[67]))then
_w09 .HumanoidRootPart.CFrame=CFrame.new((0x83d-0x804),(0x362-0x338),((416+0x34b)-0x34b))
end
end
})
_bRgp:Toggle({
Title=(_S0I[68]),
Desc="",
Default=(((0x1-0x1)==0x2)),
Callback=function(sgxX4)
OvO.AutoCollectHarvt=sgxX4
if OvO._harvestThread then task.cancel(OvO._harvestThread)OvO._harvestThread=nil end
if sgxX4 then
OvO._harvestThread=task.spawn(function()
while OvO.AutoCollectHarvt do
task.wait((0.5*2/2))
pcall(function()
local xZ5bd=OAO.Character
if not xZ5bd or not xZ5bd:FindFirstChild((_S0I[69]))then return end
local RDp=xZ5bd.HumanoidRootPart
if workspace:FindFirstChild((_S0I[70]))then
for _hCC,_LVOB in next,workspace.harvest:GetChildren()do
if _LVOB:FindFirstChild((_S0I[71]))and _LVOB.main:FindFirstChild((_S0I[72]))then
RDp.CFrame=_LVOB.main.CFrame
fireproximityprompt(_LVOB.main.ProximityPrompt)
task.wait((0.2+0x0))
end
end
end
end)
end
end)
end
end
})
_bRgp:Toggle({
Title=(_S0I[73]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(YAW9h)
OvO.AutoCollectDeer=YAW9h
if OvO._deerThread then task.cancel(OvO._deerThread)OvO._deerThread=nil end
if YAW9h then
OvO._deerThread=task.spawn(function()
while OvO.AutoCollectDeer do
task.wait((0.5*2/2))
pcall(function()
local _AeKE=OAO.Character
if not _AeKE or not _AeKE:FindFirstChild((_S0I[74]))then return end
local fREN=_AeKE.HumanoidRootPart
if workspace:FindFirstChild((_S0I[75]))then
for _PNVYc,_JQuEu in next,workspace.interact:GetChildren()do
if _JQuEu.Name==(_S0I[76])and _JQuEu:FindFirstChild((_S0I[77]))then
local jBiG=_JQuEu[(_S0I[78])]:FindFirstChild((_S0I[79]))
if jBiG then
fREN.CFrame=_JQuEu[(_S0I[80])].CFrame
fireproximityprompt(jBiG)
task.wait((0.2+0x0))
end
end
end
end
end)
end
end)
end
end
})
if Kg6(3)~=3093517158 then error(0x4212) end
_bRgp:Toggle({
Title=(_S0I[81]),
Desc=(_S0I[82]),
Default=(((1+1)==0x1)),
Callback=function(QxI)
OvO.AutoCollectDirt=QxI
if OvO._cabbageThread then task.cancel(OvO._cabbageThread)OvO._cabbageThread=nil end
if QxI then
OvO._cabbageThread=task.spawn(function()
while OvO.AutoCollectDirt do
task.wait((0.5+0x0))
pcall(function()
local fOBN=OAO.Character
if not fOBN or not fOBN:FindFirstChild((_S0I[83]))then return end
local uVQ=fOBN.HumanoidRootPart
local _HCHsk=workspace:FindFirstChild((_S0I[84]))and workspace.builds:FindFirstChild((_S0I[85]))
if _HCHsk and _HCHsk:FindFirstChild((_S0I[86]))then
local aF9Y=_HCHsk.dirt:FindFirstChild((_S0I[87]))
if aF9Y then
uVQ.CFrame=_HCHsk.dirt.CFrame
fireproximityprompt(aF9Y)
task.wait((0.2+0x0))
end
else
OvO.AutoCollectDirt=((0x0==0x1))
end
end)
end
end)
end
end
})
local gnrF=_rKV:Tab({
Title=(_S0I[88]),
Icon=(_S0I[89])
})
if(((LuKJ6(3162,1431,5)%91)==0x3e))then end
gnrF:Toggle({
Title=(_S0I[90]),
Desc="",
Default=(((0x1-0x1)==0x2)),
Callback=function(RIL)
OvO.KillAll=RIL
if OvO._killAllThread then task.cancel(OvO._killAllThread)OvO._killAllThread=nil end
if RIL then
OvO._killAllThread=task.spawn(function()
while OvO.KillAll do
task.wait((0.1*1.0))
pcall(function()
local jow2m=game:GetService((_S0I[91])).remotes
for cGA,vk8 in next,workspace.scps:GetChildren()do
if vk8:FindFirstChild((_S0I[92]))then
local ioxXH=vk8 .HumanoidRootPart.Position
jow2m.shoot:FireServer(CFrame.new(ioxXH),CFrame.new(ioxXH))
jow2m.reload:FireServer()
end
end
for hDgFQ,MpL in next,workspace.animals:GetChildren()do
if MpL:FindFirstChild((_S0I[93]))then
local dwiy=MpL.HumanoidRootPart.Position
jow2m.shoot:FireServer(CFrame.new(dwiy),CFrame.new(dwiy))
jow2m.reload:FireServer()
end
end
end)
end
end)
end
end
})
if((LuKJ6(2335,1716,4)%14)>=0xe)then end
gnrF:Toggle({
Title=(_S0I[94]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(SzH)
OvO.KillAura=SzH
if OvO._killAuraThread then task.cancel(OvO._killAuraThread)OvO._killAuraThread=nil end
if SzH then
OvO._killAuraThread=task.spawn(function()
while OvO.KillAura do
task.wait((0.1*2/2))
pcall(function()
local nLGtm=game.Players.LocalPlayer.Character
if not nLGtm or not nLGtm:FindFirstChild((_S0I[95]))then return end
local rKYod=game:GetService((_S0I[96])).remotes
for QDZN,_lDz in ipairs(workspace.scps:GetChildren())do
local iNAuO=_lDz:FindFirstChild((_S0I[97]))or _lDz:FindFirstChild((_S0I[98]))
if iNAuO and _lDz:FindFirstChildWhichIsA((_S0I[99]))and _lDz.Humanoid.Health>((0+0x264)-0x264)then
rKYod.shoot:FireServer(iNAuO.CFrame+Vector3 .new((0x1ac-0x1ac),(0.5*1.0),((0+0x134)-0x134)),iNAuO.CFrame)
end
end
for _Sgp,osL in ipairs(workspace.animals:GetChildren())do
local XT0X=osL:FindFirstChild((_S0I[100]))or osL:FindFirstChild((_S0I[101]))
if XT0X and osL:FindFirstChildWhichIsA((_S0I[102]))and osL.Humanoid.Health>(0x336-0x336)then
rKYod.shoot:FireServer(XT0X.CFrame+Vector3 .new((0x96-0x96),(0.5*2/2),(0x1b5-0x1b5)),XT0X.CFrame)
end
end
end)
end
end)
end
end
})
if Kg6(0)~=3171278179 then error(0xf0fe) end
gnrF:Toggle({
Title=(_S0I[103]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(_ITc5L)
OvO.AutoHeli=_ITc5L
if OvO._heliThread then task.cancel(OvO._heliThread)OvO._heliThread=nil end
if _ITc5L then
OvO._heliThread=task.spawn(function()
while OvO.AutoHeli do
task.wait((0.5*1.0))
pcall(function()
for _ClA,J7iOt in next,workspace.interact:GetChildren()do
if J7iOt.Name==(_S0I[104])and J7iOt:FindFirstChild((_S0I[105]))then
local _Xk8=J7iOt.Body:FindFirstChild((_S0I[106]))
if _Xk8 then
fireproximityprompt(_Xk8)
end
end
end
end)
end
end)
end
end
})
local ncV=_rKV:Tab({
Title=(_S0I[107]),
Icon=(_S0I[108])
})
ncV:Section({
Title=(_S0I[109]),
TextSize=(0xb2-0xa0),
FontWeight=Enum.FontWeight.SemiBold
})
ncV:Toggle({
Title=(_S0I[110]),
Desc="",
Default=((0x0==0x1)),
Callback=function(DbIz)
if workspace:FindFirstChild((_S0I[111]))then
workspace.infinite.Value=DbIz
end
end
})
ncV:Toggle({
Title=(_S0I[112]),
Desc="",
Default=((0x0==0x1)),
Callback=function(uqfZ)
if workspace:FindFirstChild((_S0I[113]))then
workspace.raining.Value=uqfZ
end
end
})
ncV:Toggle({
Title=(_S0I[114]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(_y8XRA)
if _y8XRA then
if workspace:FindFirstChild((_S0I[115]))and workspace:FindFirstChild((_S0I[116]))then
_gbMWA((_S0I[117]),(_S0I[118]),(_S0I[119])..workspace.current_day.Value)
_gbMWA((_S0I[120]),(_S0I[121]),(_S0I[122])..workspace.waited.Value)
end
else
_gbMWA((_S0I[123]))
end
end
})
ncV:Toggle({
Title=(_S0I[124]),
Desc="",
Default=((2<1)),
Callback=function(_KzTOK)
OvO.AutoTpPine=_KzTOK
if OvO._tpPineThread then task.cancel(OvO._tpPineThread)OvO._tpPineThread=nil end
if _KzTOK then
OvO._tpPineThread=task.spawn(function()
while OvO.AutoTpPine do
task.wait((0.3*1.0))
local _zy1=game.Players.LocalPlayer.Character
if not _zy1 or not _zy1:FindFirstChild((_S0I[125]))then
continue
end
local UKIF7=_zy1 .HumanoidRootPart
local _of7SR=_BI7Tk()
if _of7SR then
local H9V=_of7SR.Position
UKIF7 .CFrame=CFrame.new(Vector3 .new(H9V.X,H9V.Y+((3+0x372)-0x372),H9V.Z))
UKIF7 .Anchored=((0x0==0x0))
end
end
local OqYGY=game.Players.LocalPlayer.Character
if OqYGY and OqYGY:FindFirstChild((_S0I[126]))then
OqYGY.HumanoidRootPart.Anchored=(((1+1)==0x1))
end
end)
else
local _ZA1B=game.Players.LocalPlayer.Character
if _ZA1B and _ZA1B:FindFirstChild((_S0I[127]))then
_ZA1B.HumanoidRootPart.Anchored=(((1+1)==0x1))
end
end
end
})
