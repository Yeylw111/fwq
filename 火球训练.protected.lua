--[[ This file is protected by ylw ]]
local _kM={}
_kM[1],_kM[2],_kM[3]=string.byte,string.char,table.concat
_kM[4]=(function()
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
_kM[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_kM[1](s,i))%0x100000000 end
return h%0x100000000
end
_kM[5]={}
do local t="DeXRAtsWzfcqbYVG" for i=1,#t do _kM[5][_kM[1](t,i)]=i-1 end end
_kM[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_kM[2](_kM[4](_kM[5][_kM[1](s,i*2-1)]*16+_kM[5][_kM[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_kM[2]((_kM[5][_kM[1](s,i*2-1)]*16+_kM[5][_kM[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_kM[4](_kM[5][_kM[1](s,i*2-1)]*16+_kM[5][_kM[1](s,i*2)],(k*j)%256) o[j]=_kM[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_kM[2]((_kM[5][_kM[1](s,i*2-1)]*16+_kM[5][_kM[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_kM[2](_kM[4](_kM[5][_kM[1](s,i*2-1)]*16+_kM[5][_kM[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_kM[5][_kM[1](s,i*2-1)]*16+_kM[5][_kM[1](s,i*2)] o[j]=_kM[2]((255-((e-(k+j*9)%256))%256)) end
end
return _kM[3](o)
end
_kM[8]={((_kM[7]("cRccctfbfctbAbAWztsGzDRXsssRsftzsDAztsAGRbAARD",(0xc0),4)) .. (_kM[7]("cccActfeftfsAqWqzXWqRztYsAWRsesWebeWeXDqDADeRG",(0xc0),4)) .. (_kM[7]("cDfbcAtqzGzWWVWbzsRYWsstszszXAtYAbAGAGDcAqAcAe",(0xc0),4))),((_kM[7]("qtbfbzbDWtcfqD",(0x92),4))),((_kM[7]("VRbtttss",(0x31),3))),((_kM[7]("bcYbWVYXbDbs",(0x93),4))),((_kM[7]("fbqzzRfeXAAzWq",(0xc3),1))),((_kM[7]("eAAAGWGqGRYYeWbsYRqfGRcccGfVfAbsqqqXcftctbAstetAWtXVXRXstXetGfGYVzVcVReXDfGtqRcYcDfWfc",(0xfa),6)) .. (_kM[7]("DbGbGeXceseADcGGGWVcVDYqYWbzqbqtqXWqsYsWtDAcRGXYXbXVXceqeDDYGzGRXAYbYzYWbXGWccqDccfY",(0xfa),6))),((_kM[7]("RcAVtDsW",(0x23),3))),((_kM[7]("fcfffsfXzYsttAtf",(0xfd),2))),((_kM[7]("VWbAYVbqVXbDbtYtYsct",(0xd1),5))),((_kM[7]("fGfVcRzRfGsGWeADtbAq",(0xbd),1))),((_kM[7]("WtXzXARqXbDcVAGsGsbfYWqX",(0x2a),1))),((_kM[7]("AftYtbtADfRYAA",(0xfe),4))),((_kM[7]("YADtqtfRVV",(0x1),2)) .. (_kM[7]("DfbAqcGAcc",(0x1),2)) .. (_kM[7]("YbYtGbbtqs",(0x1),2)) .. (_kM[7]("qGfYVG",(0x1),2))),((_kM[7]("DfXWeeeYDWeRGY",(0x15),4))),((_kM[7]("XcVfqAVtYqfzGAYVWVqeYXsR",(0x42),6))),((_kM[7]("zWXqczeAWDYbsV",(0x5c),3))),((_kM[7]("XzDAsGYzzDGDseGqbceWtXqDYYYY",(0x83),3))),((_kM[7]("tcfDWGRsWtsAXGtc",(0x77),6))),((_kM[7]("GADAGVDtDXGYGt",(0x2a),4))),((_kM[7]("cXfRsYsDARAeRR",(0xe5),1))),((_kM[7]("GeDGDRVRGDGzGWVtYcYW",(0x5c),4))),((_kM[7]("fGfbzcWD",(0x17),2)) .. (_kM[7]("cWzYzzzW",(0x17),2)) .. (_kM[7]("cWWGzfzR",(0x17),2)) .. (_kM[7]("fczYfWzY",(0x17),2)) .. (_kM[7]("zR",(0x17),2))),((_kM[7]("qGfGWesAszAqtqeeXXRqef",(0xdc),1))),((_kM[7]("zcfzfqfzfzzAzY",(0xc3),4))),((_kM[7]("ARRWRGXfXDRc",(0x73),6)) .. (_kM[7]("RcRsXsRcezes",(0x73),6)) .. (_kM[7]("RcXeXeXRXt",(0x73),6))),((_kM[7]("zcqczXfffDtzWXtRtDAbXG",(0xbc),1))),((_kM[7]("YcYGGRzsscYVVe",(0xc4),3))),((_kM[7]("YtcWfcbWWAfXqsAqWDcWAqRf",(0xe),4))),((_kM[7]("zzcbfG",(0xb9),4))),((_kM[7]("DWsbcXGDcWcsYqbzGYzAVDGV",(0xe1),1))),((_kM[7]("sGsGsRsWtAAbAWXR",(0xd0),2))),((_kM[7]("VqYtWtczbftczzcqRGWXfRXA",(0x3),6))),((_kM[7]("WRtYtYWW",(0xb5),6))),((_kM[7]("stDqXcAVXztYXftcAReXfXzb",(0x73),1))),((_kM[7]("GzAXcV",(0x3a),3))),((_kM[7]("czYtVbzGVeRWszeYDXtetRtR",(0x34),1))),((_kM[7]("qeDcsADVGfGXWG",(0x3a),3))),((_kM[7]("DDVczcqYYVsGqffWtXWbczRc",(0x18),6))),((_kM[7]("sfttAttGtt",(0x15),5))),((_kM[7]("qXqzDzbtfAGRqbzqYbzfcWbq",(0xdb),2))),((_kM[7]("WDWXsbtsAfARtt",(0xa1),6))),((_kM[7]("RVXzbzGqebcYVeYVfAbqcbWc",(0x56),6))),((_kM[7]("qeWtssWVtctDXRXR",(0xe7),1))),((_kM[7]("AAAcfctWXsztAXeeWDeVeWtY",(0x6d),2))),((_kM[7]("sfeGcWAbsAXqVRXfsR",(0x7),3))),((_kM[7]("fGeDXsWqezDAXRtDWtDbszzs",(0x69),1))),((_kM[7]("qsftfqfqztWf",(0x77),5))),((_kM[7]("YRzYqcYzYfYqcDbqVsqWbRYt",(0x99),5))),((_kM[7]("fWeVWseGbseb",(0xc8),3))),((_kM[7]("qqGXVzsDXqDGAbRfsVRtAGsG",(0x50),1))),((_kM[7]("RqVWVYVfbtYW",(0x68),1))),((_kM[7]("qVYebVsWRXXYAVRWszRWAYsf",(0x4e),1))),((_kM[7]("AqAsAARWXRXRDA",(0xad),2))),((_kM[7]("YbVXRXGzVYeb",(0x2f),2))),((_kM[7]("DzDYeqDWDG",(0x4a),4))),((_kM[7]("zGtsRzzDteRDWXDWXbsRDWGt",(0x52),4))),((_kM[7]("DtfDWcfsADbG",(0x8b),3))),((_kM[7]("qqsbtRcYteRGfVRRtzzGRRXe",(0x26),4))),((_kM[7]("RYtVfDGRes",(0xd2),3))),((_kM[7]("VcGDADGYbbXqYWqsezYsqcDD",(0x13),2))),((_kM[7]("DAeXDb",(0x49),4))),((_kM[7]("btbqeqYzcWDsbcbWGDftcqYq",(0xee),2))),((_kM[7]("YbVsVcVsYG",(0x75),4))),((_kM[7]("eAtcDAeqYDfeWYcADcbDqfqW",(0xd9),3))),((_kM[7]("zszzsbsAtttRWf",(0xb4),6))),((_kM[7]("WztfeVbcfzVVzfAccVccWzcV",(0xf0),3))),((_kM[7]("AzsXtWtbtRAY",(0x3),4))),((_kM[7]("VAzYfAbGzeVXczYYbXfeeReR",(0xf4),1))),((_kM[7]("DqGXGbbAXb",(0x29),3))),((_kM[7]("zeGDGcffbzVWfVGYYAstetDq",(0x32),5))),((_kM[7]("RXAAtAst",(0x21),3))),((_kM[7]("WAWcbczWtsqttWsYfVsYtezqXsARWs",(0x88),2))),((_kM[7]("sbVYbqcqqzRc",(0x3f),3))),((_kM[7]("XzsYbsqsWzbcVDssXVDGcDGX",(0xac),3))),((_kM[7]("zGqGqGcXqcqtqzqXqc",(0x62),5))),((_kM[7]("cDGsGtztVeRtWAXeDstYtWtW",(0x38),1))),((_kM[7]("zYzYsA",(0xa),2))),((_kM[7]("VeqGqcGscWfYGVfYqAbtqtcq",(0x82),5))),((_kM[7]("bDGeGDGfGtGWbX",(0xc6),5))),((_kM[7]("fDAXtezRXXARWADfXVstDfGW",(0x50),4))),((_kM[7]("WcsAsAtVAGAsAAtz",(0x98),6))),((_kM[7]("tttqcqszRWfsAftWzDRbAzsq",(0x7e),2))),((_kM[7]("AWXYRtXbXXDX",(0xa5),2))),((_kM[7]("AbtbAzcYVDcWGXfDXXtAYtfe",(0x1f),3))),((_kM[7]("qDfVzssXWq",(0xd7),1))),((_kM[7]("zVfAVAceWDbGzfzVqqWtAVctAVAczG",(0xa2),2))),((_kM[7]("tVActXAqReesVXXsXsDVVc",(0x9f),2))),((_kM[7]("GeGWAWDAYRRXYsbGeqqAYWDf",(0x1a),2))),((_kM[7]("VzbWARWDsYXf",(0x1d),3))),((_kM[7]("ffYGDqWVeRDDtzAYWXDesRzR",(0x64),1))),((_kM[7]("tsAYAetAXb",(0x7),1))),((_kM[7]("sGXzebtVeDeXteVsDqAXVsYA",(0x73),4))),((_kM[7]("cXbAqbbA",(0xa1),4))),((_kM[7]("sReeXetWVfGVAWDzDXRWDsbf",(0x7e),4))),((_kM[7]("VXqeqeqAzA",(0xa9),1))),((_kM[7]("YAfcqDYGfRYfcWGGbXcfbsbR",(0x17),5))),((_kM[7]("zXcqqAcWcAqRGRztcVqRcYzs",(0x5f),5))),((_kM[7]("VefAYctVXsGbAGDXsfsbAe",(0x55),3))),((_kM[7]("WAAetAeDsAtfAqtDtq",(0x92),5))),((_kM[7]("tYXbfVWVXXXAcRGXztstDA",(0x31),3))),((_kM[7]("VcYfbcbAYRDecsccfXzqfRWWzG",(0xda),6))),((_kM[7]("cbfqzbzsftbRszsbsAtese",(0xae),6))),((_kM[7]("qYcWAWWcfqXbAbssDGRzXWGt",(0xd5),6))),((_kM[7]("tDDGYcDqDeqVDReAcXYAVDzc",(0x68),6))),((_kM[7]("fRfYfzsRseWRADtX",(0xce),1))),((_kM[7]("WYsztWWq",(0xbb),6)) .. (_kM[7]("WcsbtYtt",(0xbb),6)) .. (_kM[7]("scsstYWe",(0xbb),6)) .. (_kM[7]("scsRsqWR",(0xbb),6))),((_kM[7]("DsDbYXAfsVtAGctX",(0x76),3))),((_kM[7]("VtVXVXbzGD",(0x2d),6))),((_kM[7]("DYcXbWGVcXfDGDqecq",(0xd5),4)) .. (_kM[7]("DYYbfGGbfbcbGDzsqq",(0xd5),4))),((_kM[7]("bGYfbq",(0xd9),5))),((_kM[7]("XAXbAGeGDzRqbGDDXtVAYVee",(0x22),2))),((_kM[7]("cAzfXVseWzeesbXqGsXWeYYc",(0xba),6))),((_kM[7]("GtzGqWGtfGqzbYzszsbfzcqW",(0x88),5))),((_kM[7]("efeztVRzfqbVffsctVGzVcYV",(0x80),3))),((_kM[7]("GVqbfbYsbbbRzVYYXYscXeXA",(0xb),1))),((_kM[7]("RftRWYRGtW",(0xe7),5)) .. (_kM[7]("WfRRttsRRz",(0xe7),5)) .. (_kM[7]("tssGRGWAWD",(0xe7),5)) .. (_kM[7]("RssGtA",(0xe7),5))),((_kM[7]("sbADXsRVXf",(0x1c),1))),((_kM[7]("DAVbqfYfVDfYGfVRzRqsYWsz",(0x47),6))),((_kM[7]("ftDfeGAtRq",(0x6f),1)) .. (_kM[7]("YtsVeWDztW",(0x6f),1)) .. (_kM[7]("VbDcWeeXDq",(0x6f),1)) .. (_kM[7]("ffeWeY",(0x6f),1))),((_kM[7]("etqtcDbYcczDcbYfbVftVGDG",(0xf0),1))),((_kM[7]("zReYRqWeee",(0x60),4)) .. (_kM[7]("ARWqXDeYsb",(0x60),4)) .. (_kM[7]("AqecWzDYRX",(0x60),4)) .. (_kM[7]("zXXseA",(0x60),4))),((_kM[7]("seRAXqsWeeet",(0xc1),5))),((_kM[7]("AXRVXVszebXXDY",(0x72),6))),((_kM[7]("bAqbeVbVVRDAqzqeGDqVzfYq",(0xef),2))),((_kM[7]("GXVDVXWXeARYsRezeR",(0x5f),4))),((_kM[7]("VeGRYGeXzAfbGqcWzXcDbYbD",(0xc3),1))),((_kM[7]("RYRARsVeWWWGYXWAfYbRWzWR",(0xf0),4))),((_kM[7]("RWVcfbcAYRbGVcqzGtVz",(0xf5),1))),((_kM[7]("AVbqGRzRsqADAeebYeDffs",(0x85),3))),((_kM[7]("YttqccDGbRsR",(0xd),3))),((_kM[7]("WssYWGWcWzWcWDsf",(0x81),5))),((_kM[7]("XGtVbcAzfcRG",(0x61),3))),((_kM[7]("XWezWReVDstcXtVGAt",(0x59),2))),((_kM[7]("sbWDtttAsc",(0xb2),6))),((_kM[7]("XWtbsXRYtAAz",(0xe6),5)) .. (_kM[7]("GsVqRRWAWcRz",(0xe6),5)) .. (_kM[7]("tztfRYstWW",(0xe6),5))),((_kM[7]("bcVbGsbbYs",(0xcb),5))),((_kM[7]("fVtYqqsqAGcRAetVzGtqXAWq",(0x8d),2))),((_kM[7]("VXDzXcYGYGesqtqWDeqAcAVb",(0xff),2))),((_kM[7]("DVeADXeAeYDfeYtXXXeWDfeXVt",(0xad),5))),((_kM[7]("zftcttWYecRtsbDbeYseGRDY",(0x56),4))),((_kM[7]("bzqtbcqXVYVbfYeAXG",(0x20),1)))}
do
local ok3,b=pcall(function() return _kM[1]("A",1)==65 and _kM[2](66)=="B" and _kM[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x703d) end
end
_kM[10]={"dcbbb0d7865b378f","74961decf41e0e054","9ee9cb42eeb63","035671508aa8743a4","08763bc054703f2244c37e7f","236bf1dec80258dc"}
if _kM[6](_kM[10][1])~=3836110725 or _kM[6](_kM[10][2])~=3949017837 or _kM[6](_kM[10][3])~=4223084110 or _kM[6](_kM[10][4])~=3964099512 or _kM[6](_kM[10][5])~=1983155055 or _kM[6](_kM[10][6])~=2043332362 then error(0xd214) end
_kM[11]=loadstring or load
local p31F=(_kM[11])(game:HttpGet((_kM[8][1])))()
if _kM[6](_kM[10][1])~=3836110725 then error(0x3b30) end
local wgfbO=p31F:CreateWindow({
Title=(_kM[8][2]),
Icon=(_kM[8][3]),
Author=(_kM[8][4]),
Folder=(_kM[8][5]),
Background=(_kM[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset(((580+0x1b7)-0x1b7),(0x28*0xb+0x14)),
Transparency=(0.0+0x1-0x1),
Theme=(_kM[8][7]),
SideBarWidth=((200+0x7c)-0x7c),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if(((3017*2524+2)%22)==0x13)then end
local _heM=wgfbO.UIElements.Main
if _heM then
local _Ha8O=Instance.new((_kM[8][8]))
if _kM[6](_kM[10][2])~=3949017837 then error(0xf302) end
_Ha8O.Name=(_kM[8][9])
if _kM[6](_kM[10][3])~=4223084110 then error(0x566d) end
_Ha8O.Thickness=(1.5+0x0)
if _kM[6](_kM[10][4])~=3964099512 then error(0x7d55) end
_Ha8O.Color=Color3.fromRGB((0x1a*0x2+0x8),(0x5*0x1e+0x0),(0x6b*0x2+0x29))
_Ha8O.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _h8oeW=Instance.new((_kM[8][10]))
_h8oeW.Name=(_kM[8][11])
_h8oeW.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2dc)-0x2dc),Color3.fromRGB((0x1b*0x2+0x92),(0x16f3-0x1608),(0x6b*0x2+0x29))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0xb*0x2+0x62),(0x1586-0x14c8),(0xb*0x2+0xe9))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x12*0x2+0x4),((130+0xf6)-0xf6),(0x6*0x2a+0x3))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x4*0x2+0xc),(0xf*0x4+0xa),(0x1518-0x1450))),
ColorSequenceKeypoint.new((0x354-0x353),Color3.fromRGB((0xc3-0xbb),(0x4*0x5+0x0),(0x12c-0xf0)))
})
_h8oeW.Enabled=((0x0==0x0))
_h8oeW.Offset=Vector2.new((0x35e-0x35e),(0x166-0x166))
if _kM[6](_kM[10][5])~=1983155055 then error(0x4f6c) end
_Ha8O.Parent=_heM
_h8oeW.Parent=_Ha8O
if(((563*3409+6)%32)==0x12)then end
task.spawn(function()
local VrBr=(0x9*0x2+0x16)
while _heM and _heM.Parent do
task.wait((0.01+0x1-0x1))
_h8oeW.Rotation=(_h8oeW.Rotation+VrBr*(0.1+0x0))%(0x90*0x2+0x48)
end
end)
end
wgfbO:EditOpenButton({
Title=(_kM[8][12]),
Icon="",
CornerRadius=UDim.new((0x151-0x151),(0x7*0x2+0x2)),
StrokeThickness=(0x7d-0x7b),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2a7)-0x2a7),Color3.fromRGB(((200+0xcc)-0xcc),(0x27*0x6+0x1),((255+0x1c3)-0x1c3))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x9d8-0x97e),((170+0x11c)-0x11c),(0x10ef-0xff0))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB(((30+0x22e)-0x22e),(0x1f*0x3+0x11),(0xa*0x19+0x5))),
ColorSequenceKeypoint.new((0x2c2-0x2c1),Color3.fromRGB(((10+0x30d)-0x30d),(0x294-0x276),(0xf6-0xa6)))
}),
Draggable=((not(0x1==0x0))),
})
wgfbO:Tag({
Title=(_kM[8][13]),
Color=Color3.fromHex((_kM[8][14]))
})
wgfbO:Tag({
Title=(_kM[8][15]),
Color=Color3.fromHex((_kM[8][16]))
})
wgfbO:Tag({
Title=(_kM[8][17])..os.date((_kM[8][18])),
Color=Color3.fromHex((_kM[8][19]))
})
if _kM[6](_kM[10][6])~=2043332362 then error(0x6a23) end
local g7gxH=game:GetService((_kM[8][20]))
local Vi0y=g7gxH.LocalPlayer
if(((3803*2942+3)%80)==0x47)then end
local UoN9O=game:GetService((_kM[8][21]))
if _kM[6](_kM[10][1])~=3836110725 then error(0x3477) end
local _KYSU8=game:GetService((_kM[8][22]))
local RAQcn=game:GetService((_kM[8][23]))
local _Dc0z=_KYSU8:WaitForChild((_kM[8][24]))
local pMxDt=_Dc0z:WaitForChild((_kM[8][25]))
local _IahgM=_Dc0z:WaitForChild((_kM[8][26]))
local SFD8=_Dc0z:WaitForChild((_kM[8][27]))
if(((2265*3658+3)%97)>=0x61)then end
local MB2={
[(_kM[8][28])]=(_kM[8][29]),[(_kM[8][30])]=(_kM[8][31]),[(_kM[8][32])]=(_kM[8][33]),[(_kM[8][34])]=(_kM[8][35]),
[(_kM[8][36])]=(_kM[8][37]),[(_kM[8][38])]=(_kM[8][39]),[(_kM[8][40])]=(_kM[8][41]),[(_kM[8][42])]=(_kM[8][43]),
[(_kM[8][44])]=(_kM[8][45]),[(_kM[8][46])]=(_kM[8][47]),[(_kM[8][48])]=(_kM[8][49]),[(_kM[8][50])]=(_kM[8][51]),
[(_kM[8][52])]=(_kM[8][53]),[(_kM[8][54])]=(_kM[8][55]),[(_kM[8][56])]=(_kM[8][57]),[(_kM[8][58])]=(_kM[8][59]),
[(_kM[8][60])]=(_kM[8][61]),[(_kM[8][62])]=(_kM[8][63]),[(_kM[8][64])]=(_kM[8][65]),[(_kM[8][66])]=(_kM[8][67]),
[(_kM[8][68])]=(_kM[8][69]),[(_kM[8][70])]=(_kM[8][71]),[(_kM[8][72])]=(_kM[8][73]),[(_kM[8][74])]=(_kM[8][75]),
[(_kM[8][76])]=(_kM[8][77]),[(_kM[8][78])]=(_kM[8][79]),[(_kM[8][80])]=(_kM[8][81]),[(_kM[8][82])]=(_kM[8][83]),
[(_kM[8][84])]=(_kM[8][85]),[(_kM[8][86])]=(_kM[8][87]),[(_kM[8][88])]=(_kM[8][89]),[(_kM[8][90])]=(_kM[8][91]),[(_kM[8][92])]=(_kM[8][93]),
}
local gZ1w={}
if(((3175*1225+1)%87)>=0x57)then end
for FWGB,MoXO in pairs(MB2)do gZ1w[MoXO]=FWGB end
if(((917*3496+2)%35)==0x1)then end
local fM3z={}
for LdY,hSp in pairs(MB2)do table.insert(fM3z,LdY)end
table.sort(fM3z)
if(((3710*4080+3)%36)==0xb)then end
local XgS={[(_kM[8][94])]=(_kM[8][95]),[(_kM[8][96])]=(_kM[8][97])}
if(((2123*1472+2)%91)==0x15)then end
local D4f={(_kM[8][98]),(_kM[8][99]),(_kM[8][100]),(_kM[8][101]),(_kM[8][102])}
local LRtt3=(_kM[8][103])
if _kM[6](_kM[10][2])~=3949017837 then error(0xf414) end
local _Vcd=(_kM[8][104])
local _T6Z,ACK6Z,_OsVW,WqTAa,nKo,_ARaZ,weXjn=((0x0==0x1)),((2<1)),(((0x1-0x1)==0x2)),(((0x1-0x1)==0x2)),((not(0x0==0x0))),(((0x1-0x1)==0x2)),(((0x1-0x1)==0x2))
if(((395*3524+5)%95)>=0x5f)then end
local SGyw,LnET=(((0x1-0x1)==0x2)),(((1+1)==0x1))
if(((1032*2988+4)%38)==0xe)then end
local IhMf=(0x1ba-0x1ba)
local gIWR1,cEScN,lkEfK,e9u9B,_Gp3C,FrI,rpl,boF,Ani
if _kM[6](_kM[10][3])~=4223084110 then error(0x74ec) end
local function _WVd()return Vi0y.Character or Vi0y.CharacterAdded:Wait()end
local function jjnp()local LXFu=_WVd()return LXFu and LXFu:FindFirstChildOfClass((_kM[8][105]))end
if(((3391*311+1)%31)==0x0)then end
local function _T2u()local kJ32=_WVd()return kJ32 and kJ32:FindFirstChild((_kM[8][106]))end
local function hWrOt(JYV)
if _kM[6](_kM[10][4])~=3964099512 then error(0xab5e) end
local yFK=Vi0y:FindFirstChild((_kM[8][107]))
local _pXhK=_WVd()
if not yFK or not _pXhK then return((0x0==0x1))end
if(((3476*2374+4)%13)>=0xd)then end
local vmk=yFK:FindFirstChild(JYV)
if vmk then
jjnp():EquipTool(vmk)
return(((2-1)==0x1))
end
if(((1541*3897+4)%71)==0x36)then end
return _pXhK:FindFirstChild(JYV)~=nil
end
local function _FDZQ()
if not SGyw then return end
local _YTuaG=MB2[LRtt3]
if _kM[6](_kM[10][5])~=1983155055 then error(0x7a2f) end
if not LnET then hWrOt(_YTuaG)LnET=((0x0==0x0))end
local _DKiZ=_WVd():FindFirstChild(_YTuaG)
if _DKiZ and _DKiZ:FindFirstChild((_kM[8][108]))then
for _pyw=(0x0-0x0),(0x22*0x2+0x3)do
local _Gn2f=math.rad(_pyw*(0x4*0x1+0x1))
if(((849*290+3)%61)==0x24)then end
local uwX=Vector3.new(-(0x1a5*0x2+0x1fb)+(0x4b0-0x384)*math.cos(_Gn2f),((1702+0x1f7)-0x1f7),-((199+0x251)-0x251)+(0x1194-0x1068)*math.sin(_Gn2f))
_DKiZ.Event:FireServer(uwX)
end
end
end
local o9wM=wgfbO:Tab({
Title=(_kM[8][109]),
Icon=(_kM[8][110]),
})
if(((2743*197+3)%27)==0xc)then end
local _R8Vr=o9wM:Section({
Title=(_kM[8][111]),
Box=((not(0x1==0x0))),
Opened=((0x0==0x0)),
})
if(((2585*3957+2)%89)==0x53)then end
_R8Vr:Dropdown({
Title=(_kM[8][112]),
Values={(_kM[8][113]),(_kM[8][114])},
Value=(_kM[8][115]),
Callback=function(_xoc)_Vcd=_xoc end
})
if(((856*582+4)%81)==0x2c)then end
_R8Vr:Toggle({
Title=(_kM[8][116]),
Value=((2<1)),
Callback=function(_IMoO)
_T6Z=_IMoO
if gIWR1 then gIWR1:Disconnect()end
if _IMoO then
gIWR1=UoN9O.Heartbeat:Connect(function()
local _T4OQn=XgS[_Vcd]
if hWrOt(_T4OQn)then
local _KXmQ=_WVd():FindFirstChild(_T4OQn)
if _KXmQ and _KXmQ:FindFirstChild((_kM[8][117]))then _KXmQ.Event:FireServer()end
end
task.wait((0.1+0x0))
end)
end
end
})
local xDHL=o9wM:Section({
Title=(_kM[8][118]),
Box=(((2-1)==0x1)),
Opened=(((0x1+0x0)==0x1)),
})
xDHL:Dropdown({
Title=(_kM[8][119]),
Values=fM3z,
Value=(_kM[8][120]),
Callback=function(hjMwS)LRtt3=hjMwS end
})
if(((610*3845+6)%35)==0x1d)then end
xDHL:Toggle({
Title=(_kM[8][121]),
Value=((2<1)),
Callback=function(_DJu18)
ACK6Z=_DJu18
if cEScN then cEScN:Disconnect()end
if _DJu18 then
SGyw=(((0x1+0x0)==0x1))
cEScN=UoN9O.Heartbeat:Connect(function()
_FDZQ()
task.wait((0.2*1.0))
end)
end
end
})
if(((1315*3667+1)%63)==0x2a)then end
local kwL=wgfbO:Tab({
Title=(_kM[8][122]),
Icon=(_kM[8][123]),
})
if _kM[6](_kM[10][6])~=2043332362 then error(0x3e3d) end
local FgO6i=kwL:Section({
Title=(_kM[8][124]),
Box=(((2-1)==0x1)),
Opened=((0x0==0x0)),
})
local AyNL={
{(_kM[8][125]),Vector3.new(-(0x26e*0x2+0x16e),(0x13*0x59+0x1),-(0xdd*0x2+0x66))},
{(_kM[8][126]),Vector3.new(-(0x191*0x2+0x277),(0x980-0x2e0),-(0x5c1-0x316))},
{(_kM[8][127]),Vector3.new(-((1588+0x23c)-0x23c),((1700+0x1e3)-0x1e3),-(0xa6c-0x7d1))},
{(_kM[8][128]),Vector3.new(-(0x5c9-0xfc),(0xfa1e-0xf389),-(0x25ae-0x22fd))},
{(_kM[8][129]),Vector3.new(-(0x33dd-0x2f26),(0x28f*0x2+0x18a),-(0x43*0x2+0x7b))},
}
if _kM[6](_kM[10][1])~=3836110725 then error(0x82ea) end
for _SP8,FxjO in pairs(AyNL)do
FgO6i:Button({
Title=FxjO[(0xc-0xb)],
Callback=function()_T2u().CFrame=CFrame.new(FxjO[(0x30d-0x30b)])end
})
end
if _kM[6](_kM[10][2])~=3949017837 then error(0xd287) end
local Jvviw=wgfbO:Tab({
Title=(_kM[8][130]),
Icon=(_kM[8][131]),
})
local _DbtVv=Jvviw:Section({
Title=(_kM[8][132]),
Box=((1<2)),
Opened=(((0x1+0x0)==0x1)),
})
_DbtVv:Toggle({
Title=(_kM[8][133]),
Value=((2<1)),
Callback=function(vE3)
_ARaZ=vE3
if boF then boF:Disconnect()end
if vE3 then
boF=UoN9O.Heartbeat:Connect(function()
pMxDt:FireServer((_kM[8][134]),(0x1a3185c4fee-0x18bcfe567ef))
task.wait((0.1+0x1-0x1))
end)
end
end
})
_DbtVv:Button({
Title=(_kM[8][135]),
Callback=function()pMxDt:FireServer((_kM[8][136]),((99+0x2e2)-0x2e2))end
})
local _E76EY=Jvviw:Section({
Title=(_kM[8][137]),
Box=((0x0==0x0)),
Opened=(((0x1+0x0)==0x1)),
})
_E76EY:Toggle({
Title=(_kM[8][138]),
Value=((2<1)),
Callback=function(_rvJw)
weXjn=_rvJw
if Ani then Ani:Disconnect()end
if _rvJw then
Ani=UoN9O.Heartbeat:Connect(function()
pcall(function()
local _wxV=_T2u()
local _KLqI=workspace.IgnoreParts.SafeZones[(_kM[8][139])].Safe
_KLqI.CFrame=_wxV.CFrame
end)
end)
end
end
})
_E76EY:Toggle({
Title=(_kM[8][140]),
Value=(((1+1)==0x1)),
Callback=function(_axyD)
_OsVW=_axyD
if lkEfK then lkEfK:Disconnect()end
if _axyD then
lkEfK=UoN9O.Heartbeat:Connect(function()
local _Duii=jjnp()
if _Duii then _Duii.WalkSpeed=(0xc*0x2+0x38)_Duii.JumpPower=(0x1a*0x5+0x14)end
end)
else
local EQS=jjnp()
if EQS then EQS.WalkSpeed=(0x1ba-0x1aa)EQS.JumpPower=((50+0x1ba)-0x1ba)end
end
end
})
_E76EY:Toggle({
Title=(_kM[8][141]),
Value=((2<1)),
Callback=function(CgpA)
nKo=CgpA
if CgpA then
Vi0y.Idled:Connect(function()
RAQcn:Button2Down(Vector2.new((0x30e-0x30e),((0+0x1f)-0x1f)),workspace.CurrentCamera.CFrame)
task.wait((0x10e-0x10d))
RAQcn:Button2Up(Vector2.new((0xb3-0xb3),((0+0x36a)-0x36a)),workspace.CurrentCamera.CFrame)
end)
end
end
})
if _kM[6](_kM[10][3])~=4223084110 then error(0x3fae) end
wgfbO:OnClose(function()
if gIWR1 then gIWR1:Disconnect()end
if cEScN then cEScN:Disconnect()end
if lkEfK then lkEfK:Disconnect()end
if boF then boF:Disconnect()end
if Ani then Ani:Disconnect()end
end)
