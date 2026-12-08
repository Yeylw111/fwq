--[[ This file is protected by ylw ]]
local _Dz6={}
_Dz6[1],_Dz6[2],_Dz6[3]=string.byte,string.char,table.concat
_Dz6[4]=(function()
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
_Dz6[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_Dz6[1](s,i))%0x100000000 end
return h%0x100000000
end
_Dz6[5]={}
do local t="tAbVcezqWDsfRXGY" for i=1,#t do _Dz6[5][_Dz6[1](t,i)]=i-1 end end
_Dz6[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_Dz6[2](_Dz6[4](_Dz6[5][_Dz6[1](s,i*2-1)]*16+_Dz6[5][_Dz6[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_Dz6[2]((_Dz6[5][_Dz6[1](s,i*2-1)]*16+_Dz6[5][_Dz6[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_Dz6[4](_Dz6[5][_Dz6[1](s,i*2-1)]*16+_Dz6[5][_Dz6[1](s,i*2)],(k*j)%256) o[j]=_Dz6[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_Dz6[2]((_Dz6[5][_Dz6[1](s,i*2-1)]*16+_Dz6[5][_Dz6[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_Dz6[2](_Dz6[4](_Dz6[5][_Dz6[1](s,i*2-1)]*16+_Dz6[5][_Dz6[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_Dz6[5][_Dz6[1](s,i*2-1)]*16+_Dz6[5][_Dz6[1](s,i*2)] o[j]=_Dz6[2]((255-((e-(k+j*9)%256))%256)) end
end
return _Dz6[3](o)
end
_Dz6[8]={((_Dz6[7]("AAYDYXGzXfGeRDRXfWfsfVGVDADGWcfGfesAeYeDcRcVcz",(0xa6),6)) .. (_Dz6[7]("tbVRVebsAYAztXfGRtssfefWXDDbWqWsfzzqzczccRcDVY",(0xa6),6)) .. (_Dz6[7]("ttYVGGbfGbXGXXRWYXfefAftDfXtWVWDWVqzzsDscXeAcD",(0xa6),6))),((_Dz6[7]("tXbAbGbRzXtDVz",(0x1f),5))),((_Dz6[7]("AtAftGAR",(0x31),5))),((_Dz6[7]("tAAYcDAetVte",(0x30),5))),((_Dz6[7]("WcftWfWDXRetqV",(0xbb),1))),((_Dz6[7]("ttRtYXGDGAGqDXXGRARfWAfsseszsteGeDebcfWsqWqGzVetAYezeAVGtbbYVfbqbRAsAAXbRfRYtAYqYcGXXs",(0x6b),2)) .. (_Dz6[7]("YWYWYVsssGstDsDeWXWsWcqDzXzRzWeYebqDqqzXqczszezqeWczVsVDVcbqbRbAGtAWtRYXtbfXYsGcXsXq",(0x6b),2))),((_Dz6[7]("sbsbWszz",(0x1b),2))),((_Dz6[7]("fGXXAWezfVcbzGbW",(0x7d),3))),((_Dz6[7]("VVAbYGYXYzRzRXsVfbWV",(0x64),1))),((_Dz6[7]("RWGDGcXcRWRWRzXqXfRR",(0x4d),5))),((_Dz6[7]("eWcfVfVWbRbbbRYsAAAstsXD",(0x90),2))),((_Dz6[7]("VXAAAGAReXXDGz",(0xb7),5))),((_Dz6[7]("VYeWcttseecs",(0x6b),5)) .. (_Dz6[7]("VRqWqWtqcfeG",(0x6b),5)) .. (_Dz6[7]("VYzczqtezfcA",(0x6b),5))),((_Dz6[7]("GRebYGctRWqzff",(0x89),3))),((_Dz6[7]("tsDYRcYffXfqGsWYWRXfsA",(0xd8),4)) .. (_Dz6[7]("sqtcRAfeYeDescGeDcDG",(0xd8),4))),((_Dz6[7]("sYsWfqftsDsbqW",(0x4e),2))),((_Dz6[7]("bztVWtDcVDzVqDbAqAzRtqetAXGR",(0xc9),6))),((_Dz6[7]("VqcztAARbfqGcetD",(0x5),1))),((_Dz6[7]("GzXsXARsRXRVRY",(0xea),6))),((_Dz6[7]("sGqXqfsVeRVbDAVAcAWeAfet",(0x31),4))),((_Dz6[7]("ftfbsfDG",(0xb3),4))),((_Dz6[7]("beAXsfGfRzDefAfzqDfsDseG",(0x3b),6))),((_Dz6[7]("RsfDRV",(0x9e),4))),((_Dz6[7]("WseRVcqsVzAczDActtesbstb",(0x59),4))),((_Dz6[7]("fYtqeGczcsfztGWzVYzqqGVzGY",(0xd8),3))),((_Dz6[7]("RzfefWXYsYsA",(0x96),5))),((_Dz6[7]("sYqGcAsecfztDzbYVtWebXVV",(0x30),4))),((_Dz6[7]("WXYeXezDAVtGefqc",(0x58),1)) .. (_Dz6[7]("RWDzRzVRqRbYVGYb",(0x58),1)) .. (_Dz6[7]("eeDzRqbzqtbAVGbq",(0x58),1)) .. (_Dz6[7]("YAGXDWbAAtcAtDzq",(0x58),1))),((_Dz6[7]("fGszftseDzWsqXqYWD",(0xd3),6)) .. (_Dz6[7]("fesssqWXWqqDDAqq",(0xd3),6))),((_Dz6[7]("DAWbXDqWDVRVqVWXsXcYcGDs",(0xad),2))),((_Dz6[7]("AqtsARGXXXbzVARqtt",(0x5e),3)) .. (_Dz6[7]("XzbsGRRXDYtzRbRcRt",(0x5e),3)) .. (_Dz6[7]("YVfAGzReqsztAqbt",(0x5e),3))),((_Dz6[7]("btYfcYtXGVVX",(0x4e),2)) .. (_Dz6[7]("YGtReVADYtVf",(0x4e),2)) .. (_Dz6[7]("AAtqetGzGVVR",(0x4e),2))),((_Dz6[7]("VWAqDbqVDGqX",(0xf3),3)) .. (_Dz6[7]("VWYzfbbbVXfX",(0xf3),3)) .. (_Dz6[7]("zWVcWbzAqGDX",(0xf3),3)) .. (_Dz6[7]("WsRqfbDAcYWX",(0xf3),3)) .. (_Dz6[7]("DDWzebctWYDX",(0xf3),3))),((_Dz6[7]("ztqzqAzD",(0xef),4))),((_Dz6[7]("AtAzAeAAXDYcRfXGRG",(0x49),1))),((_Dz6[7]("sRRtYWfAYDGR",(0x24),5))),((_Dz6[7]("qRtqAsctAYbtcsVAAWeAAqAA",(0x4c),5))),((_Dz6[7]("qbWtWzqXqe",(0xdb),4)) .. (_Dz6[7]("WVqRWsqzqt",(0xdb),4)) .. (_Dz6[7]("qVWYWeWVzX",(0xdb),4)) .. (_Dz6[7]("WqWt",(0xdb),4))),((_Dz6[7]("zVcfczeWcDzbeReeebeDcf",(0x8f),5))),((_Dz6[7]("VscXcRGXWWfs",(0xd0),1)) .. (_Dz6[7]("VfzVqqGbWXDq",(0xd0),1)) .. (_Dz6[7]("VezsqbGAsffD",(0xd0),1)) .. (_Dz6[7]("VDeqqsGVDYfq",(0xd0),1)) .. (_Dz6[7]("VWcccA",(0xd0),1))),((_Dz6[7]("AqActbGW",(0x8f),2)) .. (_Dz6[7]("AYtettYY",(0x8f),2)) .. (_Dz6[7]("AYYqtAYf",(0x8f),2)) .. (_Dz6[7]("AbtetYte",(0x8f),2)) .. (_Dz6[7]("Yf",(0x8f),2))),((_Dz6[7]("sqVzXqVzRzGeDzRqqzfzAzte",(0x20),3))),((_Dz6[7]("AXbWXzbGtYfDGDYVDGXVGWWcXWXWzz",(0x47),6))),((_Dz6[7]("VzeDcWVDzYzzttzqeftfcVzY",(0xe8),5))),((_Dz6[7]("DGAYbGccAqbfbbzzqs",(0x6c),1))),((_Dz6[7]("XDfDqXXqDczADtWtcz",(0x24),6))),((_Dz6[7]("tDsRReYfsWssGffVDq",(0xd7),4))),((_Dz6[7]("cXVcVqczbXVzeYtetsbezXzXbRqGec",(0xd1),5))),((_Dz6[7]("ecteGRczGsXWVctettbqXARWAWfRXR",(0x8d),4))),((_Dz6[7]("XRGRAWXcXDtzRtDDYtDDDeXs",(0xed),2))),((_Dz6[7]("eWVWYRbeVtXYActbRzGWYtsDXXXsDt",(0x6d),6))),((_Dz6[7]("eWzWDccqVDWtVGtXzRVetzeeAYYXcc",(0x54),2))),((_Dz6[7]("XbDGDqsqGs",(0x1a),5)) .. (_Dz6[7]("WXXRWXYcse",(0x1a),5)) .. (_Dz6[7]("sGWRXWYtRR",(0x1a),5)) .. (_Dz6[7]("XYDffAszXf",(0x1a),5)) .. (_Dz6[7]("sWXYWYXf",(0x1a),5))),((_Dz6[7]("sARWGDWDGftfqVAqbDeseqcstzcbzz",(0x3a),1))),((_Dz6[7]("tzzAcYAtcReAGzDffcGYfYWf",(0x76),5))),((_Dz6[7]("scWccWWeWVbRWWcfAA",(0xef),6))),((_Dz6[7]("zqcqtfctbcGGceVzXe",(0xb2),6))),((_Dz6[7]("DYtcVDqWtbAc",(0x6b),1))),((_Dz6[7]("zWtzbqezYqGG",(0x7b),4))),((_Dz6[7]("efeWsfqtcVDDVsbfWbVeAWzR",(0x80),2))),((_Dz6[7]("zfzDfYqGcXsR",(0xbe),2))),((_Dz6[7]("cqbeARbYeGqVAqqRsAYbsRfb",(0x95),1))),((_Dz6[7]("qcAGctzVttbfeVYVGRccGYtV",(0x70),4))),((_Dz6[7]("AssDRGzsDftGAfAfDGfDqfYGWsXDcG",(0x20),3))),((_Dz6[7]("VcefefVV",(0xe7),5)) .. (_Dz6[7]("ezeDVGcb",(0xe7),5)) .. (_Dz6[7]("zGVVeGzV",(0xe7),5)) .. (_Dz6[7]("VqeYeGVR",(0xe7),5)) .. (_Dz6[7]("cqqf",(0xe7),5))),((_Dz6[7]("XzYWXRcXDYAzzARzRt",(0x9e),3))),((_Dz6[7]("cRtWtzeeARtbebtteW",(0xd3),5))),((_Dz6[7]("sAqVzRDbVcVDWVVXVXqzVVVYzDVDtY",(0x3f),4))),((_Dz6[7]("VcbqbDVV",(0x7d),6)) .. (_Dz6[7]("bRVzbfAR",(0x7d),6)) .. (_Dz6[7]("bRccbsbt",(0x7d),6)) .. (_Dz6[7]("VDVzARAz",(0x7d),6)) .. (_Dz6[7]("bt",(0x7d),6))),((_Dz6[7]("DeqYqGzYqcet",(0xf7),2))),((_Dz6[7]("eqcAcDbXcqcf",(0x5e),5))),((_Dz6[7]("efttYWetGDGs",(0x85),4))),((_Dz6[7]("DGbVbqbtXttbzeXzRA",(0x9f),3))),((_Dz6[7]("ceGDYeVzYDXqbqRfRVAsGsXbtfXRss",(0x9b),4))),((_Dz6[7]("WcRsXRzXtfbDcsVbcbVAeYeDAsfqWq",(0x54),1))),((_Dz6[7]("VscWeGGVWXsf",(0xd2),1)) .. (_Dz6[7]("VszbzzGVfGft",(0xd2),1)) .. (_Dz6[7]("VszbqbGAsYWD",(0xd2),1)) .. (_Dz6[7]("VWeAzD",(0xd2),1))),((_Dz6[7]("DYtsRcfXYqqzssqcYW",(0x86),3))),((_Dz6[7]("RceDqGfeqqqAsqVXcADeVqbf",(0x1e),4))),((_Dz6[7]("sqftcXzzVAcsDqAbbf",(0x75),3)) .. (_Dz6[7]("ceztzXqzqAesWetttf",(0x75),3))),((_Dz6[7]("qbcAstcWbGWRVVADqq",(0x88),2)) .. (_Dz6[7]("cRcRDGVGbGWRcsccqz",(0x88),2))),((_Dz6[7]("zRGGGzDbRcct",(0x1e),3)) .. (_Dz6[7]("XXsGYzVVtcDt",(0x1e),3)) .. (_Dz6[7]("zGqRtzGtbczt",(0x1e),3)) .. (_Dz6[7]("GReGbzDbtcDt",(0x1e),3))),((_Dz6[7]("WbXVXcWzYWRzDARsRD",(0xb1),5)) .. (_Dz6[7]("WVYAXXWzYbYWDbYzYW",(0xb1),5))),((_Dz6[7]("stYWsffRGb",(0xf4),2)) .. (_Dz6[7]("YXRcfDGWsX",(0xf4),2)) .. (_Dz6[7]("sVDVYAfWDc",(0xf4),2)) .. (_Dz6[7]("WGWGGt",(0xf4),2))),((_Dz6[7]("GcWsWYXeqA",(0xff),4)) .. (_Dz6[7]("sGXXsbsARG",(0xff),4)) .. (_Dz6[7]("DesXXsqtqc",(0xff),4)) .. (_Dz6[7]("GAWVqq",(0xff),4))),((_Dz6[7]("YcGAGsGzRtzG",(0x4b),3)) .. (_Dz6[7]("WecbzsfqXAeX",(0x4b),3)) .. (_Dz6[7]("bAesYqfAfX",(0x4b),3))),((_Dz6[7]("tsbcbAbcbcAttXAt",(0x33),4))),((_Dz6[7]("etcVebVWqXzAGRDeDWResbRtfsYVXY",(0xaa),1))),((_Dz6[7]("AcRDsftcsA",(0xcd),4)) .. (_Dz6[7]("fcAtsfsbtt",(0xcd),4)) .. (_Dz6[7]("RcRbtXszsA",(0xcd),4)) .. (_Dz6[7]("AqRcsstWsX",(0xcd),4)) .. (_Dz6[7]("Gt",(0xcd),4))),((_Dz6[7]("tAqReXAqqc",(0xf2),5)) .. (_Dz6[7]("zctRqfzDAs",(0xf2),5)) .. (_Dz6[7]("ztzXtczfqe",(0xf2),5)) .. (_Dz6[7]("tGqDeY",(0xf2),5))),((_Dz6[7]("VDqYcXGtDWfqRffGRefeYz",(0xd1),1)) .. (_Dz6[7]("cqtbqYWbYfWcssXtXeGA",(0xd1),1))),((_Dz6[7]("fGDRVeetVXbqsVRsscDVWf",(0xe5),3)) .. (_Dz6[7]("XDVcfzbfGqGqGRXqecqR",(0xe5),3))),((_Dz6[7]("eXbGbDcYARtecAGYtf",(0x82),4)) .. (_Dz6[7]("zAYqbReAGRGVcAGRGs",(0x82),4)) .. (_Dz6[7]("zbYfYzeVttGzctGYYD",(0x82),4))),((_Dz6[7]("YsDADGYfWtDXRVDqsfRffcfX",(0x8),5))),((_Dz6[7]("bcbGeGAcbecf",(0x5d),2)) .. (_Dz6[7]("tGtqzbbetscf",(0x5d),2)) .. (_Dz6[7]("tqVYeYVAtscf",(0x5d),2)) .. (_Dz6[7]("YfYtcD",(0x5d),2))),((_Dz6[7]("sbXbRbfR",(0x24),5)) .. (_Dz6[7]("XbYqfWXV",(0x24),5)) .. (_Dz6[7]("RRsDRGGf",(0x24),5)) .. (_Dz6[7]("sXYAXAfA",(0x24),5)) .. (_Dz6[7]("RGRq",(0x24),5))),((_Dz6[7]("WWXGbXqVtWAceXqW",(0x60),1)) .. (_Dz6[7]("XDDRAGbbcWbDVRbY",(0x60),1)) .. (_Dz6[7]("YbRezAbfbAcfVGcA",(0x60),1))),((_Dz6[7]("zzVYVWzbtcbb",(0x3f),5)) .. (_Dz6[7]("zqVcVVzRAcbz",(0x3f),5)) .. (_Dz6[7]("zqVftqzYtWAD",(0x3f),5))),((_Dz6[7]("zXVfAGeYYfAY",(0x75),4)) .. (_Dz6[7]("zRVAVteXtfbV",(0x75),4)) .. (_Dz6[7]("zRctYReRYqYz",(0x75),4))),((_Dz6[7]("secfetDzVbezWecscD",(0x3e),4)) .. (_Dz6[7]("sVeAzDDczWbcWcAYAG",(0x3e),4))),((_Dz6[7]("tXeYRVscXDRsRGXtzz",(0x43),3)) .. (_Dz6[7]("cGsVWczWYsWGfVte",(0x43),3))),((_Dz6[7]("VAbDbtbVbstWtzGXAV",(0x51),6)))}
do
local ok3,b=pcall(function() return _Dz6[1]("A",1)==65 and _Dz6[2](66)=="B" and _Dz6[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xcc3e) end
end
_Dz6[10]={"7ee146554627","937705aab7a6888e","e9428587243e5705182b841261","0073f42f2ffbf435a"}
if _Dz6[6](_Dz6[10][1])~=688613823 or _Dz6[6](_Dz6[10][2])~=2462701574 or _Dz6[6](_Dz6[10][3])~=2749280228 or _Dz6[6](_Dz6[10][4])~=1189864091 then error(0x394a) end
_Dz6[11]=loadstring or load
local l1mm=(_Dz6[11])(game:HttpGet((_Dz6[8][1])))()
local gVf=l1mm:CreateWindow({
Title=(_Dz6[8][2]),
Icon=(_Dz6[8][3]),
Author=(_Dz6[8][4]),
Folder=(_Dz6[8][5]),
Background=(_Dz6[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x1d*0x14+0x0),(0x13c4-0x11f8)),
Transparency=(0.0+0x0),
Theme=(_Dz6[8][7]),
SideBarWidth=((200+0x2ac)-0x2ac),
ScrollBarEnabled=((0x0==0x0)),
})
if _Dz6[6](_Dz6[10][1])~=688613823 then error(0xc221) end
local _QFw8=gVf.UIElements.Main
if _Dz6[6](_Dz6[10][2])~=2462701574 then error(0x7ef0) end
if _QFw8 then
local zhDa=Instance.new((_Dz6[8][8]))
if(((2994*2369+1)%62)==0x1f)then end
zhDa.Name=(_Dz6[8][9])
zhDa.Thickness=(1.5*1.0)
zhDa.Color=Color3.fromRGB((0x3fc-0x3c0),(0x7*0x15+0x3),(0x3fc-0x2fd))
zhDa.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _r25=Instance.new((_Dz6[8][10]))
_r25.Name=(_Dz6[8][11])
if(((3320*762+4)%16)>=0x10)then end
_r25.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x1f7)-0x1f7),Color3.fromRGB((0x6*0x21+0x2),(0x1f1-0x106),(0x22dd-0x21de))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0xac8-0xa50),((190+0x125)-0x125),((255+0x1e0)-0x1e0))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0xa0-0x78),(0x334-0x2b2),(0x385-0x286))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x140-0x12c),(0x33e-0x2f8),(0x13*0x2+0xa2))),
ColorSequenceKeypoint.new((0x2e0-0x2df),Color3.fromRGB(((8+0x2b)-0x2b),(0x7*0x2+0x6),(0x27b-0x23f)))
})
_r25.Enabled=(((0x1+0x0)==0x1))
_r25.Offset=Vector2.new((0x3-0x3),(0xd3-0xd3))
zhDa.Parent=_QFw8
if(((2622*470+1)%41)>=0x29)then end
_r25.Parent=zhDa
task.spawn(function()
local _cNZ9=(0xc*0x3+0x4)
while _QFw8 and _QFw8.Parent do
task.wait((0.01*1.0))
_r25.Rotation=(_r25.Rotation+_cNZ9*(0.1+0x1-0x1))%(0x78*0x2+0x78)
end
end)
end
gVf:EditOpenButton({
Title=(_Dz6[8][12]),
Icon="",
CornerRadius=UDim.new((0xa8-0xa8),(0x7*0x2+0x2)),
StrokeThickness=(0x2dc-0x2da),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x149-0x149),Color3.fromRGB((0x18*0x8+0x8),(0x4c*0x2+0x53),((255+0x10f)-0x10f))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB(((90+0x1f8)-0x1f8),(0x5*0x22+0x0),(0xcf3-0xbf4))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x1ba-0x19c),((110+0x34b)-0x34b),(0x7b*0x2+0x9))),
ColorSequenceKeypoint.new((0xd3-0xd2),Color3.fromRGB((0x5*0x2+0x0),(0x9*0x3+0x3),(0x299-0x249)))
}),
Draggable=((0x0==0x0)),
})
gVf:Tag({
Title=(_Dz6[8][13]),
Color=Color3.fromHex((_Dz6[8][14]))
})
gVf:Tag({
Title=(_Dz6[8][15]),
Color=Color3.fromHex((_Dz6[8][16]))
})
gVf:Tag({
Title=(_Dz6[8][17])..os.date((_Dz6[8][18])),
Color=Color3.fromHex((_Dz6[8][19]))
})
local _AIl=gVf:Tab({Title=(_Dz6[8][20]),Icon=(_Dz6[8][21])})
if _Dz6[6](_Dz6[10][3])~=2749280228 then error(0x4c9b) end
local _lQVu=gVf:Tab({Title=(_Dz6[8][22]),Icon=(_Dz6[8][23])})
if _Dz6[6](_Dz6[10][4])~=1189864091 then error(0x38ed) end
local nZcE=gVf:Tab({Title=(_Dz6[8][24]),Icon=(_Dz6[8][25])})
if(((2676*1163+3)%46)==0x18)then end
gVf:SelectTab((0x25c-0x25b))
local ADZ5=_AIl:Section({Title=(_Dz6[8][26]),Collapsible=((0x0==0x1))})
ADZ5:Button({
Title=(_Dz6[8][27]),
Desc=(_Dz6[8][28]),
Callback=function()
for _Bk3=(0xc8-0xc7),(0x17c-0x168)do
local gml={[(0xb9-0xb8)]=_Bk3}
game:GetService((_Dz6[8][29])).Promote:FireServer(unpack(gml))
end
l1mm:Notify({Title=(_Dz6[8][30]),Content=(_Dz6[8][31]),Duration=(0x21d-0x21a)})
end
})
if _Dz6[6](_Dz6[10][1])~=688613823 then error(0xcd26) end
getgenv().AutoScoop=((not(0x0==0x0)))
ADZ5:Toggle({
Title=(_Dz6[8][32]),
Desc=(_Dz6[8][33]),
Callback=function(_GhoP)
getgenv().AutoScoop=_GhoP
if _GhoP then
task.spawn(function()
while getgenv().AutoScoop do
local EDB1J=game.Players.LocalPlayer.Character
if EDB1J then
for hHrs,_i0oQ7 in pairs(EDB1J:GetChildren())do
if _i0oQ7:IsA((_Dz6[8][34]))and _i0oQ7.Name==(_Dz6[8][35])then
_i0oQ7:Activate()
end
end
end
task.wait()
end
end)
end
end
})
if(((1296*2781+5)%22)>=0x16)then end
local QpV=_AIl:Section({Title=(_Dz6[8][36]),Collapsible=((2<1))})
QpV:Button({
Title=(_Dz6[8][37]),
Callback=function()
game:GetService((_Dz6[8][38])):WaitForChild((_Dz6[8][39])):FireServer()
end
})
if _Dz6[6](_Dz6[10][2])~=2462701574 then error(0x178d) end
QpV:Button({
Title=(_Dz6[8][40]),
Callback=function()
game:GetService((_Dz6[8][41])):WaitForChild((_Dz6[8][42])):FireServer()
end
})
local alj2X=_lQVu:Section({Title=(_Dz6[8][43]),Collapsible=((0x0==0x1))})
alj2X:Button({Title=(_Dz6[8][44]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(123.15931701660156+0x0),(2.7371432781219482+0x1-0x1),(3.491959810256958*1.0))
end})
alj2X:Button({Title=(_Dz6[8][45]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(76.13252258300781+0x0),(170.55825805664062+0x1-0x1),-(60.4516716003418*1.0))
end})
if _Dz6[6](_Dz6[10][3])~=2749280228 then error(0x6e5f) end
alj2X:Button({Title=(_Dz6[8][46]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(66.51714324951172*1.0),(720.4866333007812*1.0),-(5.391753196716309+0x0))
end})
if _Dz6[6](_Dz6[10][4])~=1189864091 then error(0x6846) end
alj2X:Button({Title=(_Dz6[8][47]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(34.2462043762207*1.0),(1429.4990234375*1.0),(1.3739361763000488*1.0))
end})
if _Dz6[6](_Dz6[10][1])~=688613823 then error(0xe22e) end
alj2X:Button({Title=(_Dz6[8][48]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((6.5361199378967285+0x1-0x1),(3131.249267578125+0x0),-(29.759048461914062+0x0))
end})
if _Dz6[6](_Dz6[10][2])~=2462701574 then error(0xbb9c) end
alj2X:Button({Title=(_Dz6[8][49]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(7.212917804718018*1.0),(5016.341796875+0x1-0x1),-(19.815933227539062+0x0))
end})
alj2X:Button({Title=(_Dz6[8][50]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((68.43186950683594+0x1-0x1),(6851.94091796875+0x0),(7.890637397766113+0x1-0x1))
end})
if _Dz6[6](_Dz6[10][3])~=2749280228 then error(0x4af1) end
alj2X:Button({Title=(_Dz6[8][51]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((49.92888641357422+0x0),(8942.955078125*1.0),(8.674375534057617*1.0))
end})
if _Dz6[6](_Dz6[10][4])~=1189864091 then error(0x93bb) end
alj2X:Button({Title=(_Dz6[8][52]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((54.44503402709961+0x1-0x1),(11270.0927734375*1.0),-(1.273137092590332+0x0))
end})
alj2X:Button({Title=(_Dz6[8][53]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(11.579089164733887+0x1-0x1),(15295.6318359375*1.0),-(27.54974365234375*1.0))
end})
if _Dz6[6](_Dz6[10][1])~=688613823 then error(0x15b9) end
alj2X:Button({Title=(_Dz6[8][54]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(14.601255416870117+0x1-0x1),(18410.9609375*1.0),(0.9418511986732483+0x1-0x1))
end})
alj2X:Button({Title=(_Dz6[8][55]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(3.272758960723877+0x0),(22539.494140625*1.0),(63.283935546875+0x1-0x1))
end})
if(((218*552+1)%28)>=0x1c)then end
alj2X:Button({Title=(_Dz6[8][56]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(45.515689849853516+0x1-0x1),(27961.560546875+0x1-0x1),-(7.358333110809326+0x0))
end})
if(((160*3139+2)%31)>=0x1f)then end
alj2X:Button({Title=(_Dz6[8][57]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(2.7595248222351074+0x1-0x1),(33959.98828125+0x0),(53.93095397949219+0x0))
end})
local bSgh=nZcE:Section({Title=(_Dz6[8][58]),Collapsible=((0x0==0x0))})
local _ncXj={
{name=(_Dz6[8][59]),id=(0x22d-0x22c)},
{name=(_Dz6[8][60]),id=(0x2*0x1+0x0)},
{name=(_Dz6[8][61]),id=((3+0x379)-0x379)},
{name=(_Dz6[8][62]),id=(0x2*0x2+0x0)},
{name=(_Dz6[8][63]),id=(0x3c-0x37)},
{name=(_Dz6[8][64]),id=(0xa2-0x9c)},
{name=(_Dz6[8][65]),id=(0x3*0x2+0x1)},
{name=(_Dz6[8][66]),id=((8+0xe7)-0xe7)},
{name=(_Dz6[8][67]),id=((9+0x27a)-0x27a)},
{name=(_Dz6[8][68]),id=(0x3c-0x32)},
}
for e2j,_Z01 in ipairs(_ncXj)do
bSgh:Button({
Title=_Z01.name,
Callback=function()
game:GetService((_Dz6[8][69])).BuyRocket:InvokeServer((_Dz6[8][70]),_Z01.id)
end
})
end
if(((3594*956+3)%71)==0x20)then end
local lfQy=nZcE:Section({Title=(_Dz6[8][71]),Collapsible=((1<2))})
local _CFGo={
{name=(_Dz6[8][72]),id=(0x17a-0x179)},
{name=(_Dz6[8][73]),id=((2+0x16d)-0x16d)},
{name=(_Dz6[8][74]),id=(0x69-0x66)},
{name=(_Dz6[8][75]),id=((3+0x1e)-0x1e)},
{name=(_Dz6[8][76]),id=(0x20b-0x207)},
{name=(_Dz6[8][77]),id=(0x2*0x2+0x1)},
{name=(_Dz6[8][78]),id=(0xb4-0xae)},
{name=(_Dz6[8][79]),id=(0x3*0x2+0x1)},
{name=(_Dz6[8][80]),id=((8+0x218)-0x218)},
{name=(_Dz6[8][81]),id=(0x4*0x2+0x1)},
{name=(_Dz6[8][82]),id=(0x4*0x2+0x2)},
{name=(_Dz6[8][83]),id=(0x6*0x1+0x5)},
{name=(_Dz6[8][84]),id=(0x168-0x15c)},
}
if _Dz6[6](_Dz6[10][2])~=2462701574 then error(0x6320) end
for _QtkLq,wfCS in ipairs(_CFGo)do
lfQy:Button({
Title=wfCS.name,
Callback=function()
game:GetService((_Dz6[8][85])).BuyItem:InvokeServer((_Dz6[8][86]),wfCS.id)
end
})
end
local _GBff=nZcE:Section({Title=(_Dz6[8][87]),Collapsible=((0x0==0x0))})
local _QiQx0={
{name=(_Dz6[8][88]),id=(0x137-0x136)},
{name=(_Dz6[8][89]),id=(0x8-0x6)},
{name=(_Dz6[8][90]),id=((3+0x29c)-0x29c)},
{name=(_Dz6[8][91]),id=(0x4*0x1+0x0)},
{name=(_Dz6[8][92]),id=(0x5*0x1+0x0)},
{name=(_Dz6[8][93]),id=(0x3*0x2+0x0)},
{name=(_Dz6[8][94]),id=((7+0x2a8)-0x2a8)},
{name=(_Dz6[8][95]),id=((8+0x2d)-0x2d)},
{name=(_Dz6[8][96]),id=(0x3*0x3+0x0)},
{name=(_Dz6[8][97]),id=(0x8*0x1+0x2)},
{name=(_Dz6[8][98]),id=(0x1a2-0x197)},
{name=(_Dz6[8][99]),id=(0x1cc-0x1c0)},
}
if _Dz6[6](_Dz6[10][3])~=2749280228 then error(0xa527) end
for q9nwg,OlKWf in ipairs(_QiQx0)do
_GBff:Button({
Title=OlKWf.name,
Callback=function()
game:GetService((_Dz6[8][100])).BuyFuelScoop:InvokeServer((_Dz6[8][101]),OlKWf.id)
end
})
end
