--[[ This file is protected by ylw ]]
local _bpJh,_rmRiX,OPT=string.byte,string.char,table.concat
local _rta=(function()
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
local function R6sd(s)
local h=0
for i=1,#s do h=(h*131+_bpJh(s,i))%0x100000000 end
return h%0x100000000
end
local QY4={}
do local t="GDAfcRWtVXYsezqb" for i=1,#t do QY4[_bpJh(t,i)]=i-1 end end
local GzFE={}
local function sVMa(s,k)
local c=GzFE[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_rmRiX(_rta(QY4[_bpJh(s,i*2-1)]*16+QY4[_bpJh(s,i*2)],(k+i*13)%256)) end
c=OPT(o)
GzFE[k..":"..s]=c
return c
end
local B25={}
local function RJIqv(s,k)
local c=B25[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_rmRiX((QY4[_bpJh(s,i*2-1)]*16+QY4[_bpJh(s,i*2)]-(k+j*7)%256)%256) end
c=OPT(o)
B25[k..":"..s]=c
return c
end
local IOQH={}
local function cwAv(s,k)
local c=IOQH[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_rta(QY4[_bpJh(s,i*2-1)]*16+QY4[_bpJh(s,i*2)],(k*j)%256) o[j]=_rmRiX((t%16)*16+(t-t%16)//16) end
c=OPT(o)
IOQH[k..":"..s]=c
return c
end
local bwu={}
local function ApAqg(s,k)
local c=bwu[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_rmRiX((QY4[_bpJh(s,i*2-1)]*16+QY4[_bpJh(s,i*2)]+(k+i*5)%256)%256) end
c=OPT(o)
bwu[k..":"..s]=c
return c
end
local _tqc={}
local function yoE3(s,k)
local c=_tqc[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_rmRiX(_rta(QY4[_bpJh(s,i*2-1)]*16+QY4[_bpJh(s,i*2)],(k*2+i*3)%256)) end
c=OPT(o)
_tqc[k..":"..s]=c
return c
end
local L6qxZ={}
local function _RdPrG(s,k)
local c=L6qxZ[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=QY4[_bpJh(s,i*2-1)]*16+QY4[_bpJh(s,i*2)] o[j]=_rmRiX((255-((e-(k+j*9)%256))%256)) end
c=OPT(o)
L6qxZ[k..":"..s]=c
return c
end
local qVUB={(_RdPrG("zVbXsAYtYYzWVtVcVcWeWXRbWAcYcqftAefWDYDqGXGsGcfcqAqbzRGbGWbAsGYYXzXcXt",(0xf7)) .. _RdPrG("scYtYAzbXWXAXDtesDWXWRWccbVcftfzftAYDqcqGDGRbzqtADDYGbGcbsbAYfYRVbXY",(0xf7))),(_RdPrG("WztGYGRDcRcGRG",(0x94))),(sVMa("sAYtVcXe",(0xba))),(_RdPrG("RcRWcGXGAqfe",(0x96))),(cwAv("eqWRcYeWWqGWWe",(0xa8))),(ApAqg("cAcXccfsfXbsqsqWDXDWDeGsDfbseAbAbXbAYbzczsqYzVzqXfVqVXVAsV",(0x21)) .. ApAqg("cffWfbbYfVAAffqWAcDAGqDWezGDbXbGqqbVYbqVztzYzYXWeseYsXsYsf",(0x21)) .. ApAqg("fXfXfbcAfcAzAsDVDWGezXzYztebececefszscsGYXYfYRXRzAessb",(0x21))),(sVMa("AcGeGVqe",(0x53))),(ApAqg("eVstsezVzDeXeGsR",(0x88))),(ApAqg("GRAYAqDXGADqDtGbGWbs",(0x38))),(yoE3("cqRtWWRWcWcqccRRRzcA",(0x8c))),(ApAqg("bfDVDeGtqcGYbcbAbAqXqzqq",(0x4a))),(sVMa("bXYtYWsYeXYbWW",(0xa8))),(sVMa("VcqsqfWDAWGD",(0x55)) .. sVMa("VteszsWefVDR",(0x55)) .. sVMa("VcztecWqDVGY",(0x55))),(yoE3("XeVcbGVqbqVVqc",(0xde))),(_RdPrG("tzfsWqVbAG",(0xff)) .. _RdPrG("cWXDVYAsRY",(0xff)) .. _RdPrG("VYtYffVeRt",(0xff)) .. _RdPrG("XAfztYVRAD",(0xff)) .. _RdPrG("Rb",(0xff))),(yoE3("XYbYbXVcVfbVbs",(0xdb))),(cwAv("fqWXDfXbqYWXqXtGtcYAXWWbfbAe",(0x72))),(sVMa("VqqDqVbtsAeDzeWA",(0x9e))),(_RdPrG("ADDRGeGRGVbqGY",(0x25))),(RJIqv("XXRVsWWWcYXqffRDVeRVcqtf",(0x88))),(_RdPrG("DYGXbqbe",(0x5c))),(RJIqv("XAVYqeXesDzAYWXDsqWztzYX",(0xbd))),(_RdPrG("tYVGWs",(0xd0))),(cwAv("tRYGRcWDRDRXsqVbtYeYbXVb",(0x1))),(ApAqg("VqtqVGtettWsWsRbAGRDcYRWRf",(0xe0))),(sVMa("GqtfVeqXVbst",(0xda))),(sVMa("qRsWXseDYDqeYWzsqcXDDtGb",(0xf4))),(yoE3("YseDqfYXeRbYszqebWsYzV",(0x20)) .. yoE3("bfYfeGeDtzWAsDqGbDstqW",(0x20)) .. yoE3("eqYDzzzfYVbbzesbqDbX",(0x20))),(yoE3("VzVtXRVcVAVz",(0x6e)) .. yoE3("sqXWVGVesVXY",(0x6e)) .. yoE3("sGXGVcVbVq",(0x6e))),(ApAqg("bzYRXYqeeGXYzqYAtszGWztG",(0xe4))),(cwAv("tzWeDzVVXqVAYtGfVGWAeWqRDD",(0x4f)) .. cwAv("GGXtstGReRGAVAYcDfqWXfWtGW",(0x4f))),(_RdPrG("ReVqYVfq",(0x1e)) .. _RdPrG("YzRAVtXe",(0x1e)) .. _RdPrG("ssXzcWtG",(0x1e)) .. _RdPrG("RssRYVfb",(0x1e)) .. _RdPrG("XWXG",(0x1e))),(cwAv("XWtbbsbAzAReeqVWsGqY",(0x64)) .. cwAv("cDbYbYftDWceGVcAcAAz",(0x64)) .. cwAv("efszsqARfDXYYVRcsWAe",(0x64))),(ApAqg("sReseWsq",(0x9a))),(sVMa("XsXbXAWVcAtzccRtfR",(0xd0))),(ApAqg("tcDWAeWfAtAY",(0x6e))),(_RdPrG("cGfWbcAtcVzXAzbWeDqDbYYf",(0x82))),(RJIqv("XeXXVtWz",(0x14)) .. RJIqv("YcVYVRVc",(0x14)) .. RJIqv("YcteVWVG",(0x14)) .. RJIqv("XtVYXcVY",(0x14)) .. RJIqv("VG",(0x14))),(RJIqv("YYXcXfVcVXWRtGttRbWWfA",(0xe9))),(yoE3("fYctRVGbtGcVGXtstRDqWtttqXVc",(0xed)) .. yoE3("RVGRRXcDGzRDWADRtsRDDqRGst",(0xed))),(cwAv("bWAfcqAX",(0xc)) .. cwAv("ttfAAqXY",(0xc)) .. cwAv("ttDDRqRY",(0xc)) .. cwAv("cWfAfbbY",(0xc)) .. cwAv("RY",(0xc))),(_RdPrG("ADARGVDtGfDWbVzqzezRzczq",(0x28))),(RJIqv("WVczVbAtfWtefeAAWtAAbzRDqzzzfb",(0x4f))),(ApAqg("XRfYftVWceDsttDefVWVfGDc",(0x4b))),(sVMa("RbReWbfsRWWVqfYDss",(0xab))),(sVMa("GVcqYWbfXqYzzXbsez",(0xe1))),(RJIqv("bfGfAbqAzcDszXscGR",(0x19))),(RJIqv("AWfWWAADDzczDVDXfseqqDAWzfeeDD",(0x22))),(ApAqg("zVVXtGeYWqResVVXVcYsRRceXecGWG",(0x9))),(_RdPrG("cqAqbAAWDDzcGYADsYGDbRYG",(0x7e))),(sVMa("qRYXsGeGXzbsYsqXeDXADzfetXDsAz",(0xf3))),(yoE3("AqRDtsfRReWDfqRztcGctzttGqReWY",(0xe2))),(RJIqv("GWfRGAqYADzzzGGY",(0x1e)) .. RJIqv("fqzqbVAWbGeeDAzX",(0x1e)) .. RJIqv("bDGDAzqGzADXsVeW",(0x1e))),(cwAv("qftbDGVDYsRARqWsccDeDtWWXYeRWV",(0x6))),(_RdPrG("YWVWcYtftqAzRecsDDfWRcbR",(0xd6))),(yoE3("fRWfRVfYcttzGGRYtG",(0x68))),(RJIqv("tfVfYbWYtWXefRfcVR",(0x99))),(_RdPrG("btqzYszqbbXG",(0x6f))),(RJIqv("ADDqtDfWGXRb",(0x70))),(yoE3("sqzceDVAqbbYVRbseAXfbAbs",(0x2c))),(sVMa("YYzseeXDGXGz",(0x40))),(yoE3("DAtGRzqWVsXWqqVzYcbtXzXs",(0xfa))),(cwAv("cYWRGWReXVDAcfYeqqDteDfY",(0xa4))),(RJIqv("GbqbfVbXGfADqXqGGbsVztbYsYXqqc",(0xf7))),(yoE3("AVRbRbfbRqRD",(0xe5)) .. yoE3("AccVWefDRGWR",(0xe5)) .. yoE3("AsRsRYfGcbtf",(0xe5))),(ApAqg("YcWXtGXWcfcRVXDeDe",(0x3c))),(yoE3("GWcAcGGscWcVDecWWA",(0xf0))),(_RdPrG("DWqVsczYqAXszGeeVAeVeXWtVXtqce",(0x29))),(ApAqg("fVcWcecffs",(0x15)) .. ApAqg("cXcARGfefW",(0x15)) .. ApAqg("fXRRcscXff",(0x15)) .. ApAqg("czcW",(0x15))),(RJIqv("qfezeeszeAXq",(0x45))),(_RdPrG("GbbbXzqzqztb",(0x5f))),(yoE3("bqXDYzezYGYt",(0xc))),(ApAqg("sYRqRWYztzWRXqWbfz",(0x26))),(RJIqv("zcbYDzzVqcGVYRYDbDXRYszeVbttet",(0xdb))),(ApAqg("GbeXetGGscXebDXRVzqcscXezRYWtc",(0xd1))),(ApAqg("fbbXbtfGqcee",(0xa1)) .. ApAqg("fbqfqbfGbfzD",(0xa1)) .. ApAqg("fbqfzsfAGAqY",(0xa1)) .. ApAqg("cDDAqG",(0xa1))),(yoE3("XqbsbeWcDfDDWzAzGf",(0x3b))),(ApAqg("zbtcXXzGXAVeeARVResGRAcW",(0x3))),(sVMa("AfReWeGctz",(0xb9)) .. sVMa("csfcWDcWDz",(0xb9)) .. sVMa("WVtqGVWqtW",(0xb9)) .. sVMa("AfRbWR",(0xb9))),(ApAqg("AqeczADbsRefGbYceX",(0xb5)) .. ApAqg("AzqbqXDbsRsXGzYbYf",(0xb5))),(cwAv("RXRcAWVzDVzAcGYeVqVctGXY",(0xc4)) .. cwAv("WVYcbWAeDVzAcAfqWqbWXGsY",(0xc4))),(ApAqg("zDYGXbef",(0x11)) .. ApAqg("tfXteWVs",(0x11)) .. ApAqg("XqestXXD",(0x11)) .. ApAqg("zAWVWeeG",(0x11)) .. ApAqg("tWWY",(0x11))),(cwAv("eAXfVzqz",(0x93)) .. cwAv("ctztGzGs",(0x93)) .. cwAv("AtAGcVzV",(0x93)) .. cwAv("DAtDDqDz",(0x93)) .. cwAv("tqRs",(0x93))),(RJIqv("WfffVsfXAVtW",(0x87)) .. RJIqv("WtcfVXRGcRtc",(0x87)) .. RJIqv("fWfWVVAVDVtW",(0x87))),(cwAv("cAzWcszqqD",(0xc4)) .. cwAv("XAcWGsXqbA",(0xc4)) .. cwAv("eAftsYebbD",(0xc4)) .. cwAv("zqsA",(0xc4))),(sVMa("fYqcbDbczezVYRsV",(0x6b))),(_RdPrG("DqfczRAbDDsYDfGYXbqWqGVtqDzcWs",(0x4a))),(ApAqg("esVGWAssRVRA",(0x16)) .. ApAqg("eeWtRqseWtWR",(0x16)) .. ApAqg("eqWtWAsbWeRA",(0x16)) .. ApAqg("eqtfVz",(0x16))),(_RdPrG("ccfqqRfbfAeXbtGVYb",(0x8d)) .. _RdPrG("AscDqAfeDqetAGDtYe",(0x8d))),(ApAqg("XcfeRVVfAffetWDDGVWWDD",(0x4e)) .. ApAqg("cWXDAYARVAAbDRtfDVfA",(0x4e))),(cwAv("RfAAWWGVbeqzteqWeDVRVG",(0xee)) .. cwAv("WtWtqqqYAzfVeGsAcAtt",(0xee))),(yoE3("bDYAYDbsXWVDeDsfXt",(0x89)) .. yoE3("bzXsYWbXYWYteDsesc",(0x89)) .. yoE3("beXbXebtsYYAeAsfVR",(0x89))),(cwAv("YcAbqeqRzfGzWRAGWYftbARs",(0xc5))),(_RdPrG("tzsqYcWcXqtzct",(0x26)) .. _RdPrG("eRtceseARtVcVb",(0x26)) .. _RdPrG("zszWWzeXVDRDWb",(0x26))),(cwAv("ebVGYtqDAAtAGcstAD",(0xbf)) .. cwAv("AbYGWttAcGXAeWVteD",(0xbf))),(sVMa("zbqfbqVWeteD",(0x2d)) .. sVMa("zebtqGVtbtez",(0x2d)) .. sVMa("zfeGzfVWbDec",(0x2d)) .. sVMa("zebVzcVcqsbA",(0x2d))),(RJIqv("eAstqWYstszfYfXVsz",(0xcf)) .. RJIqv("XtVeqRtXsDzDXYtWse",(0xcf))),(yoE3("GVcVRtDGtA",(0x76)) .. yoE3("RzDccRceDz",(0x76)) .. yoE3("tWccDfctts",(0x76)) .. yoE3("GYttte",(0x76))),(RJIqv("sVWWRRYf",(0xb4)) .. RJIqv("VGYbtccc",(0xb4)) .. RJIqv("VWWAYVWb",(0xb4)) .. RJIqv("sRcXVDYD",(0xb4)) .. RJIqv("cscG",(0xb4))),(RJIqv("ReRsRtRccAAV",(0xcf)) .. RJIqv("WzcRcbcXRDft",(0xcf)) .. RJIqv("RtRAcRcbcR",(0xcf))),(yoE3("sXttWGWcRVWztqtsWt",(0xfe)))}
local function xvDL(a,b,c)
return (a*b+c)
end
local aFh=function(a,b)return ((a+b)*22)%475 end
local _pivG0=function(a,b)return (a*52+b)%3440 end
local A0VHLp=function(a,b)return ((a+b)*7)%1848 end
do
local ok3,b=pcall(function() return _bpJh("A",1)==65 and _rmRiX(66)=="B" and OPT({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc778) end
end
local QkxH={"a5d40deb4ed0dc5ac3c1f929b3","59f4317337a83b22d35d7","e8a5d5b066eb89b380182c3264","515e7132d7982","62ab2d2944a06","892b3e9c32222363"}
local function hf7J(i)
return R6sd(QkxH[i+1])%0x100000000
end
if hf7J(0)~=1634988994 or hf7J(1)~=273647735 or hf7J(2)~=2988377782 or hf7J(3)~=3817325995 or hf7J(4)~=551970213 or hf7J(5)~=4158392846 then error(0x3c6d) end
local undefined=load or loadstring
local BqOh=loadstring or load
local Vxww=BqOh(game:HttpGet((qVUB[1])))()
local VBd=Vxww:CreateWindow({
Title=(qVUB[2]),
Icon=(qVUB[3]),
Author=(qVUB[4]),
Folder=(qVUB[5]),
Background=(qVUB[6]),
Transparent=((not(0x1==0x0))),
Size=UDim2 .fromOffset(((580+0x19e)-0x19e),(0xa7*0x2+0x7e)),
Transparency=(0.0+0x0),
Theme=(qVUB[7]),
SideBarWidth=(0x16*0x2+0x9c),
ScrollBarEnabled=((not(0x1==0x0))),
})
local MoxiZ=VBd.UIElements.Main
if MoxiZ then
local Hk3=Instance.new((qVUB[8]))
if(((xvDL(2385,2863,2)%89)==0x53))then end
Hk3 .Name=(qVUB[9])
if((xvDL(3983,1282,2)%84)>=0x54)then end
Hk3 .Thickness=(1.5+0x0)
if(((xvDL(1872,2228,6)%18)==0x9))then end
Hk3 .Color=Color3 .fromRGB((0x870-0x834),(0x136-0xa0),(0x21*0x2+0xbd))
if hf7J(0)~=1634988994 then error(0xe101) end
Hk3 .ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((xvDL(1539,1108,5)%49)==0x10))then end
local _PVs=Instance.new((qVUB[10]))
_PVs.Name=(qVUB[11])
_PVs.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x121-0x121),Color3 .fromRGB(((200+0xfd)-0xfd),(0x3*0x2+0xe5),(0x2be-0x1bf))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB((0xaa-0x32),((190+0x223)-0x223),(0x65*0x2+0x35))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0x13*0x2+0x2),(0xc6-0x44),(0x45e-0x35f))),
ColorSequenceKeypoint.new((0.8*1.0),Color3 .fromRGB((0x2bc//0x23),(0x28b-0x245),(0x226-0x15e))),
ColorSequenceKeypoint.new(((1+0x8c)-0x8c),Color3 .fromRGB((0xa0-0x98),(0x244//0x1d),(0x744//0x1f)))
})
if(((xvDL(500,3053,2)%17)==0xf))then end
_PVs.Enabled=(((0x1+0x0)==0x1))
_PVs.Offset=Vector2 .new((0x2d0-0x2d0),(0x0-0x0))
Hk3 .Parent=MoxiZ
_PVs.Parent=Hk3
task.spawn(function()
local FVOF=(0x118-0xf0)
while MoxiZ and MoxiZ.Parent do
task.wait((0.01*2/2))
_PVs.Rotation=(_PVs.Rotation+FVOF*(0.1*1.0))%((360+0x22f)-0x22f)
end
end)
end
VBd:EditOpenButton({
Title=(qVUB[12]),
Icon="",
CornerRadius=UDim.new((0x117-0x117),(0x1c0-0x1b0)),
StrokeThickness=(0x2b4-0x2b2),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xfa-0xfa),Color3 .fromRGB((0x2f*0x2+0x6a),((235+0x16e)-0x16e),(0x429-0x32a))),
ColorSequenceKeypoint.new((0.45*2/2),Color3 .fromRGB((0x305-0x2ab),(0x2a8//0x4),(0x3f8-0x2f9))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0xb4//0x6),(0x10*0x2+0x4e),(0x11a-0x1b))),
ColorSequenceKeypoint.new((0x303-0x302),Color3 .fromRGB((0x1f4-0x1ea),(0xc*0x2+0x6),(0x26*0x2+0x4)))
}),
Draggable=(((2-1)==0x1)),
})
VBd:Tag({
Title=(qVUB[13]),
Color=Color3 .fromHex((qVUB[14]))
})
VBd:Tag({
Title=(qVUB[15]),
Color=Color3 .fromHex((qVUB[16]))
})
if(((xvDL(3946,865,3)%24)==0x17))then end
VBd:Tag({
Title=(qVUB[17])..os.date((qVUB[18])),
Color=Color3 .fromHex((qVUB[19]))
})
local EUD,uTDh,xSq,nW8
do
local fn1rv=15270
while fn1rv~=16849 do
if fn1rv==15270 then
EUD=VBd:Tab({Title=(qVUB[20]),Icon=(qVUB[21])})
fn1rv=13372
elseif fn1rv==13372 then
uTDh=VBd:Tab({Title=(qVUB[22]),Icon=(qVUB[23])})
fn1rv=8604
elseif fn1rv==8604 then
xSq=VBd:Tab({Title=(qVUB[24]),Icon=(qVUB[25])})
fn1rv=18066
elseif fn1rv==18066 then
VBd:SelectTab((0x288-0x287))
fn1rv=14425
elseif fn1rv==14425 then
nW8=EUD:Section({Title=(qVUB[26]),Collapsible=((not(0x0==0x0)))})
fn1rv=16849
else
fn1rv=16849
end
end
end
if((xvDL(1216,1988,4)%82)>=0x52)then end
nW8:Button({
Title=(qVUB[27]),
Desc=(qVUB[28]),
Callback=function()
for Eng=(0x332-0x331),(0x17c-0x168)do
local _pRId={[(0x339-0x338)]=Eng}
game:GetService((qVUB[29])).Promote:FireServer(unpack(_pRId))
end
Vxww:Notify({Title=(qVUB[30]),Content=(qVUB[31]),Duration=(0xd3-0xd0)})
end
})
getgenv().AutoScoop=((0x0==0x1))
if(((xvDL(883,3206,5)%43)==0xc))then local dpJ=0 dpJ=dpJ+1 end
nW8:Toggle({
Title=(qVUB[32]),
Desc=(qVUB[33]),
Callback=function(_stO5)
getgenv().AutoScoop=_stO5
if _stO5 then
task.spawn(function()
while getgenv().AutoScoop do
local qVOQ=game.Players.LocalPlayer.Character
if qVOQ then
for _gNEs,t1T1 in pairs(qVOQ:GetChildren())do
if t1T1:IsA((qVUB[34]))and t1T1 .Name==(qVUB[35])then
t1T1:Activate()
end
end
end
task.wait()
end
end)
end
end
})
local nvb=EUD:Section({Title=(qVUB[36]),Collapsible=(((0x1-0x1)==0x2))})
nvb:Button({
Title=(qVUB[37]),
Callback=function()
game:GetService((qVUB[38])):WaitForChild((qVUB[39])):FireServer()
end
})
if(((xvDL(86,3292,4)%42)==0x1))then local a48v=0 a48v=a48v+1 end
nvb:Button({
Title=(qVUB[40]),
Callback=function()
game:GetService((qVUB[41])):WaitForChild((qVUB[42])):FireServer()
end
})
local Wxnr=uTDh:Section({Title=(qVUB[43]),Collapsible=((0x0==0x1))})
Wxnr:Button({Title=(qVUB[44]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(123.15931701660156*1.0),(2.7371432781219482+0x0),(3.491959810256958+0x0))
end})
Wxnr:Button({Title=(qVUB[45]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(76.13252258300781*2/2),(170.55825805664062*2/2),-(60.4516716003418*1.0))
end})
if(((xvDL(2151,1555,3)%83)==0x2d))then end
Wxnr:Button({Title=(qVUB[46]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(66.51714324951172+0x0),(720.4866333007812+0x0),-(5.391753196716309*2/2))
end})
if(((xvDL(4089,509,2)%89)==0x1b))then end
Wxnr:Button({Title=(qVUB[47]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(34.2462043762207+0x0),(1429.4990234375*2/2),(1.3739361763000488*2/2))
end})
if hf7J(1)~=273647735 then error(0x70c5) end
Wxnr:Button({Title=(qVUB[48]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((6.5361199378967285*2/2),(3131.249267578125*2/2),-(29.759048461914062+0x0))
end})
Wxnr:Button({Title=(qVUB[49]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(7.212917804718018*1.0),(5016.341796875*1.0),-(19.815933227539062*2/2))
end})
if hf7J(2)~=2988377782 then error(0x4a27) end
Wxnr:Button({Title=(qVUB[50]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((68.43186950683594*2/2),(6851.94091796875*1.0),(7.890637397766113+0x0))
end})
if((xvDL(2064,2908,6)%21)>=0x15)then end
Wxnr:Button({Title=(qVUB[51]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((49.92888641357422+0x0),(8942.955078125*2/2),(8.674375534057617*2/2))
end})
if(((xvDL(2794,3975,1)%56)==0x2b))then local D69=0 D69=D69+1 end
Wxnr:Button({Title=(qVUB[52]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((54.44503402709961+0x0),(11270.0927734375*1.0),-(1.273137092590332+0x0))
end})
Wxnr:Button({Title=(qVUB[53]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(11.579089164733887+0x0),(15295.6318359375+0x0),-(27.54974365234375*1.0))
end})
Wxnr:Button({Title=(qVUB[54]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(14.601255416870117*1.0),(18410.9609375*2/2),(0.9418511986732483*2/2))
end})
Wxnr:Button({Title=(qVUB[55]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(3.272758960723877*1.0),(22539.494140625*2/2),(63.283935546875+0x0))
end})
Wxnr:Button({Title=(qVUB[56]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(45.515689849853516*2/2),(27961.560546875*1.0),-(7.358333110809326+0x0))
end})
if(((xvDL(595,624,1)%58)==0x8))then end
Wxnr:Button({Title=(qVUB[57]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(2.7595248222351074*2/2),(33959.98828125*2/2),(53.93095397949219*2/2))
end})
if((xvDL(3514,2947,5)%15)>=0xf)then end
local _hQOkS=xSq:Section({Title=(qVUB[58]),Collapsible=(((2-1)==0x1))})
local _GikS={
{name=(qVUB[59]),id=(0x160-0x15f)},
{name=(qVUB[60]),id=(0x1e//0xf)},
{name=(qVUB[61]),id=(0x1a-0x17)},
{name=(qVUB[62]),id=(0xcb-0xc7)},
{name=(qVUB[63]),id=(0x5f//0x13)},
{name=(qVUB[64]),id=(0x33a-0x334)},
{name=(qVUB[65]),id=(0x259-0x252)},
{name=(qVUB[66]),id=(0x58-0x50)},
{name=(qVUB[67]),id=(0x27e-0x275)},
{name=(qVUB[68]),id=(0xc8//0x14)},
}
if(((xvDL(2875,453,4)%45)==0x13))then end
for _HqrF,LdtlG in ipairs(_GikS)do
_hQOkS:Button({
Title=LdtlG.name,
Callback=function()
game:GetService((qVUB[69])).BuyRocket:InvokeServer((qVUB[70]),LdtlG.id)
end
})
end
local _nr6=xSq:Section({Title=(qVUB[71]),Collapsible=((not(0x1==0x0)))})
if(((xvDL(905,4055,3)%77)==0x45))then end
local mI8={
{name=(qVUB[72]),id=(0xb5-0xb4)},
{name=(qVUB[73]),id=(0x12//0x9)},
{name=(qVUB[74]),id=(0x9//0x3)},
{name=(qVUB[75]),id=(0x3f//0x15)},
{name=(qVUB[76]),id=(0x40-0x3c)},
{name=(qVUB[77]),id=(0x3c-0x37)},
{name=(qVUB[78]),id=(0x340-0x33a)},
{name=(qVUB[79]),id=((7+0x32b)-0x32b)},
{name=(qVUB[80]),id=((8+0x12a)-0x12a)},
{name=(qVUB[81]),id=(0xa2-0x99)},
{name=(qVUB[82]),id=(0x5*0x2+0x0)},
{name=(qVUB[83]),id=(0x255-0x24a)},
{name=(qVUB[84]),id=(0x1e3-0x1d7)},
}
for g77,dmaP8 in ipairs(mI8)do
_nr6:Button({
Title=dmaP8 .name,
Callback=function()
game:GetService((qVUB[85])).BuyItem:InvokeServer((qVUB[86]),dmaP8 .id)
end
})
end
if(((xvDL(1638,924,5)%52)==0x13))then local iIa=0 iIa=iIa+1 end
local aGY7=xSq:Section({Title=(qVUB[87]),Collapsible=((0x0==0x0))})
local _pxVC={
{name=(qVUB[88]),id=(0x14-0x13)},
{name=(qVUB[89]),id=((2+0x2f2)-0x2f2)},
{name=(qVUB[90]),id=(0x2da-0x2d7)},
{name=(qVUB[91]),id=(0x376-0x372)},
{name=(qVUB[92]),id=(0x1e4-0x1df)},
{name=(qVUB[93]),id=((6+0x169)-0x169)},
{name=(qVUB[94]),id=(0x118-0x111)},
{name=(qVUB[95]),id=((8+0x2fb)-0x2fb)},
{name=(qVUB[96]),id=(0x3*0x2+0x3)},
{name=(qVUB[97]),id=(0x10e-0x104)},
{name=(qVUB[98]),id=((11+0x171)-0x171)},
{name=(qVUB[99]),id=(0xf0-0xe4)},
}
if(((xvDL(3083,2428,5)%13)==0x8))then local gYU=0 gYU=gYU+1 end
for _RxP,aTVhC in ipairs(_pxVC)do
aGY7:Button({
Title=aTVhC.name,
Callback=function()
game:GetService((qVUB[100])).BuyFuelScoop:InvokeServer((qVUB[101]),aTVhC.id)
end
})
end
