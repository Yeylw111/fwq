--[[ This file is protected by ylw ]]
local _OFE={}
_OFE[1],_OFE[2],_OFE[3]=string.byte,string.char,table.concat
_OFE[4]=(function()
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
_OFE[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_OFE[1](s,i))%0x100000000 end
return h%0x100000000
end
_OFE[5]={}
do local t="qAcXDebVsWtRzfGY" for i=1,#t do _OFE[5][_OFE[1](t,i)]=i-1 end end
_OFE[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_OFE[2](_OFE[4](_OFE[5][_OFE[1](s,i*2-1)]*16+_OFE[5][_OFE[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_OFE[2]((_OFE[5][_OFE[1](s,i*2-1)]*16+_OFE[5][_OFE[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_OFE[4](_OFE[5][_OFE[1](s,i*2-1)]*16+_OFE[5][_OFE[1](s,i*2)],(k*j)%256) o[j]=_OFE[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_OFE[2]((_OFE[5][_OFE[1](s,i*2-1)]*16+_OFE[5][_OFE[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_OFE[2](_OFE[4](_OFE[5][_OFE[1](s,i*2-1)]*16+_OFE[5][_OFE[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_OFE[5][_OFE[1](s,i*2-1)]*16+_OFE[5][_OFE[1](s,i*2)] o[j]=_OFE[2]((255-((e-(k+j*9)%256))%256)) end
end
return _OFE[3](o)
end
_OFE[8]={((_OFE[7]("qWAqAXAtAGDtezeWqRAfqstzGcGAYYGbGDYbGcGWYsfczq",(0xaf),5)) .. (_OFE[7]("qGqtAXqYqXqDefAeAbAAeqfRGqYAGVYWtqtetbReRqsYfA",(0xaf),5)) .. (_OFE[7]("qDqcADDeqeAeAcAcqteXAcGXGzGbtDGXYqYfYWRDGWfsfV",(0xaf),5))),((_OFE[7]("RcbGVADXAcbbcW",(0xf1),1))),((_OFE[7]("eVqcqYDR",(0x1c),3))),((_OFE[7]("qWYVYfWfGYfA",(0x68),2))),((_OFE[7]("VtsGsfseXtbGVe",(0xcd),4))),((_OFE[7]("AXYzGAfcfzsbGbYWsDWWsWbcbcDbAYefcDXeDtcRAtYeYefAscYAYzYesf",(0x6e),1)) .. (_OFE[7]("AcGWYtsfffffRGYWWAWeWRVWXsDzeDeYcYcRDtAYAGGeYVsWfttftzRfsc",(0x6e),1)) .. (_OFE[7]("cDGzYtfezAfqtbRVsVtYzzXfcGAcqAqRVcbqeADVDzRGtqsszXtGtt",(0x6e),1))),((_OFE[7]("esVqVzVq",(0xe7),4))),((_OFE[7]("sbtWRGsGVeVRDtDR",(0xc6),1))),((_OFE[7]("DWVDeqeVbzXscRqWAsGe",(0xfe),1))),((_OFE[7]("YfYzseRfRfsfWYbbVGbW",(0x9b),1))),((_OFE[7]("qbcRcYAtYVAfqVqeqeYzqqqA",(0x37),4))),((_OFE[7]("bVVRVtVccVeRbc",(0xe0),4))),((_OFE[7]("DGXAefcVbzDR",(0x9b),1)) .. (_OFE[7]("DfAAbectVceY",(0x9b),1)) .. (_OFE[7]("DGqfVtcsecDq",(0x9b),1))),((_OFE[7]("VfbXbReAeWXYeW",(0x74),6))),((_OFE[7]("seDGeqVeAXXbRsbAARAR",(0x5c),4))),((_OFE[7]("fzfeGDfffbzYte",(0x7b),2))),((_OFE[7]("tXVbDVWDXXXcsbXcDzVtcXXRRzWf",(0x3d),4))),((_OFE[7]("stDDDeVGcYXqeeAt",(0xee),2))),((_OFE[7]("zzztzcRRRGRRDX",(0x76),5))),((_OFE[7]("GXRzRqGRWWtDcqYYRWsW",(0x81),5))),((_OFE[7]("YqGYGXGV",(0x41),6))),((_OFE[7]("qVAfqzqDAcYGGqYsYsGt",(0x49),4))),((_OFE[7]("WtsbWbsW",(0xc9),1))),((_OFE[7]("DqeVbYbcbsVVqf",(0x8c),5))),((_OFE[7]("XVctXDXzAeAfAqqqcq",(0x5b),6))),((_OFE[7]("XeXczbfXGfYcWzcYDqbDAb",(0x61),1)) .. (_OFE[7]("YcfVbfccAqDWqDDzXYVteD",(0x61),1))),((_OFE[7]("qbeteYqq",(0x84),3)) .. (_OFE[7]("ebAtYGbc",(0x84),3)) .. (_OFE[7]("eVVtYGtA",(0x84),3)) .. (_OFE[7]("eVtRAGsA",(0x84),3))),((_OFE[7]("RAsYsWVz",(0xd4),1))),((_OFE[7]("YVGWGAGeRz",(0x68),2))),((_OFE[7]("YGesDcGf",(0xea),3))),((_OFE[7]("DXXbXAcA",(0x2f),4))),((_OFE[7]("eGeqcR",(0x25),1))),((_OFE[7]("eeVXbfes",(0xf8),1))),((_OFE[7]("XRXWXAAfXb",(0x7b),6))),((_OFE[7]("cWqGAbGYGDYtYcfGYqGbGX",(0xbb),5))),((_OFE[7]("qtqbqbYe",(0x4d),1))),((_OFE[7]("ssYtfRWAYqfeWbqcqtbqczqs",(0xb5),5))),((_OFE[7]("bGbzbGeWeDDbDt",(0xa3),6))),((_OFE[7]("sAYtYDDGVstqzYGescAtYDXGVsAcGG",(0xfa),3))),((_OFE[7]("ebczGcXcXszbYfADtfGAqcWX",(0x71),6))),((_OFE[7]("YRRstqGVRstVftsVtszzsDWeRzetDztfeGDbWGXX",(0xe9),4)) .. (_OFE[7]("RzYDWAtzGfResqfeVWVezebDbXRtbGDRttbteG",(0xe9),4))),((_OFE[7]("DtDDDscY",(0x9a),6))),((_OFE[7]("qsGAXsYDzXcc",(0x35),2))),((_OFE[7]("RVDzVAtWDbbA",(0x2a),4))),((_OFE[7]("XsARYefVzzYzYYttRzsDssss",(0x5e),1))),((_OFE[7]("VszcDADGYVAtGcDsGV",(0x99),3))),((_OFE[7]("eReeetXX",(0x9a),5))),((_OFE[7]("Xfczcb",(0x8a),6))),((_OFE[7]("YRzcfWfX",(0x89),1))),((_OFE[7]("bVbcezeADeeGczcsctAfAsqqqqYDqf",(0x55),6))),((_OFE[7]("GAVRWWzYbYsszDbsbDReVsVG",(0x2),4))),((_OFE[7]("ttfbbqRG",(0x9b),3)) .. (_OFE[7]("cRzVqqqf",(0x9b),3)) .. (_OFE[7]("cRGDVqzf",(0x9b),3)) .. (_OFE[7]("AtzVAAbf",(0x9b),3)) .. (_OFE[7]("zf",(0x9b),3))),((_OFE[7]("tztWWVVf",(0x24),2)) .. (_OFE[7]("RDWtWeWD",(0x24),2)) .. (_OFE[7]("RDszWbWq",(0x24),2)) .. (_OFE[7]("tVWttDWt",(0x24),2)) .. (_OFE[7]("Wq",(0x24),2))),((_OFE[7]("VzXWXXDAXVcWDDAXczeAXqAe",(0x4c),5))),((_OFE[7]("eXszscbqDRDDsYesscDf",(0x6a),3))),((_OFE[7]("fbfGfWfDzYztze",(0x48),4))),((_OFE[7]("qbAqqX",(0x60),6))),((_OFE[7]("XefWVtbYeAqe",(0x83),3))),((_OFE[7]("eGXWsfDRcAVR",(0x8c),2)) .. (_OFE[7]("XzDtWAeVcGVW",(0x8c),2)) .. (_OFE[7]("DYDesGXAXVVW",(0x8c),2))),((_OFE[7]("XXeRDGXf",(0x10),4)) .. (_OFE[7]("eWeeDtDq",(0x10),4)) .. (_OFE[7]("Xfeeeqeq",(0x10),4)) .. (_OFE[7]("XRDVeXeq",(0x10),4))),((_OFE[7]("sfbsbtDDDcDz",(0xf1),1))),((_OFE[7]("RVRXRYRftt",(0x68),5)) .. (_OFE[7]("RYtcWDRftR",(0x68),5)) .. (_OFE[7]("RbtDRqRfRX",(0x68),5)) .. (_OFE[7]("GcGb",(0x68),5))),((_OFE[7]("XAczcbARqYcsYbYcYDGVGcztztRGfV",(0x1f),6))),((_OFE[7]("DYDessAfAeVVcVXzef",(0x72),2)) .. (_OFE[7]("btczstXRcWVeDAqVeG",(0x72),2))),((_OFE[7]("cXXRqfqtGqGAYVsAftRA",(0x44),1))),((_OFE[7]("bXbRbbbAezeVec",(0xbb),4))),((_OFE[7]("XfcsAVXR",(0x7b),6)) .. (_OFE[7]("XtczAfAe",(0x7b),6)) .. (_OFE[7]("ctcbAfXA",(0x7b),6)) .. (_OFE[7]("ctcXcRXX",(0x7b),6))),((_OFE[7]("VtADXcbsqscAet",(0x69),4)) .. (_OFE[7]("cbDXVAAGqDeYYz",(0x69),4)) .. (_OFE[7]("ccVDqGccbXqzYe",(0x69),4))),((_OFE[7]("tRRqRAVf",(0x2e),2)) .. (_OFE[7]("tGtztRtX",(0x2e),2)) .. (_OFE[7]("RGRctRsV",(0x2e),2)) .. (_OFE[7]("RGReWfse",(0x2e),2))),((_OFE[7]("YDGsYDYXffGbGc",(0x6f),4))),((_OFE[7]("RGRVRqRc",(0xe8),5))),((_OFE[7]("DseVefDVceXDqYqVYWffGszsfWRARt",(0xb),1))),((_OFE[7]("eeDVbWcXDXbDcW",(0x5d),5)) .. (_OFE[7]("cWVbctefDYcReR",(0x5d),5)) .. (_OFE[7]("cccWVtVWcADGDb",(0x5d),5))),((_OFE[7]("stscbGVXVDDq",(0xf1),2)) .. (_OFE[7]("sYsXVzesbXbA",(0xf1),2)) .. (_OFE[7]("sAVsbqDs",(0xf1),2))),((_OFE[7]("DcDcDXcYXVcAAGct",(0x22),4))),((_OFE[7]("qDqqYRqX",(0x5b),4))),((_OFE[7]("zbWsbGqfRGRqRXRD",(0x72),3)) .. (_OFE[7]("zbeWDttzqtAAzXbD",(0x72),3)) .. (_OFE[7]("WRbzcGzqtXDe",(0x72),3))),((_OFE[7]("sbstVGVcVWcfbDez",(0xe1),4)) .. (_OFE[7]("VRsVsDXVbYbYVqez",(0xe1),4)) .. (_OFE[7]("sfsWVWVWbRVD",(0xe1),4))),((_OFE[7]("fWARDzGGRAAAqeeVAsftAzsYVqcXsV",(0x82),3))),((_OFE[7]("WVWqWssRVYRcbcbeeeDeDe",(0xa9),6)) .. (_OFE[7]("WsWfsRsVVXbRVqeseeeAse",(0xa9),6))),((_OFE[7]("fzWtVqzt",(0xdb),2)) .. (_OFE[7]("sRfbWAbz",(0xdb),2)) .. (_OFE[7]("VfsRfcWs",(0xdb),2)) .. (_OFE[7]("fYVeVezV",(0xdb),2)) .. (_OFE[7]("seVA",(0xdb),2))),((_OFE[7]("qeWbXYGWscRcczsGRbAqXt",(0xb4),3)) .. (_OFE[7]("GczAXzYGcezqqtssfDXbfz",(0xb4),3)) .. (_OFE[7]("VeYqftYscDbbzzVWbczXVf",(0xb4),3))),((_OFE[7]("ARcXXDXfXAqf",(0x28),5)) .. (_OFE[7]("XtXcqRXXXqAb",(0x28),5)) .. (_OFE[7]("qXXVcRcs",(0x28),5))),((_OFE[7]("tsWcWXsWsGVD",(0xb),2))),((_OFE[7]("sfVYsVWWRbbsefeteqDVXYeD",(0x8f),6))),((_OFE[7]("zfzeffzb",(0xd3),5))),((_OFE[7]("tfVsVsezeseXccczAzccqfGXYDfbzV",(0xf0),1))),((_OFE[7]("GetDqcRcWbGtWesffbsAbtzA",(0xd4),2))),((_OFE[7]("qtqtqWYWGefzfVzRfA",(0x2c),6))),((_OFE[7]("zRtGWWfqWRszftzVzztYzeGA",(0x95),5))),((_OFE[7]("fAfWRYRtRWReRctqsb",(0x2d),2)) .. (_OFE[7]("ztzeRszcRsRbsGWs",(0x2d),2))),((_OFE[7]("zzRGtYtVtRWbsetW",(0xe9),6)) .. (_OFE[7]("RzReRfzeWsWDsRWY",(0xe9),6))),((_OFE[7]("tcztRftz",(0xa1),4)) .. (_OFE[7]("zszDRWtY",(0xa1),4)) .. (_OFE[7]("tzzDRYRY",(0xa1),4)) .. (_OFE[7]("ttRbzcRY",(0xa1),4))),((_OFE[7]("XtsYYbXVWRetfXVVbGtfzcfc",(0x8c),3))),((_OFE[7]("bsbqbDDYXGbc",(0xa2),6)) .. (_OFE[7]("bXeYebbtDYDA",(0xa2),6)) .. (_OFE[7]("eADtecet",(0xa2),6))),((_OFE[7]("qtqWqeqcYqfb",(0x7d),2)) .. (_OFE[7]("ARYXYfYVYYGe",(0x7d),2)) .. (_OFE[7]("qeqqYXYfYX",(0x7d),2))),((_OFE[7]("cGcfYssVtcfAqfcW",(0xad),3)) .. (_OFE[7]("cYWzAsbDYXYAtzss",(0xad),3))),((_OFE[7]("tfsfstst",(0xf1),5))),((_OFE[7]("XeYYYtzefYfAtcRz",(0x70),1))),((_OFE[7]("eWDDXXeV",(0x97),6)) .. (_OFE[7]("ebDsXWXA",(0x97),6)) .. (_OFE[7]("DbDcXWDf",(0x97),6)) .. (_OFE[7]("DbXYDVDY",(0x97),6))),((_OFE[7]("AYAWqzcq",(0x60),6))),((_OFE[7]("qbqDqXYRGVGzGfRW",(0x6a),2))),((_OFE[7]("qVVRtXYXtWWs",(0xe2),1)) .. (_OFE[7]("qWVVRVYXtztb",(0xe2),1)) .. (_OFE[7]("qbeYWVYqRYst",(0xe2),1)) .. (_OFE[7]("qWecscYYsWss",(0xe2),1))),((_OFE[7]("GbYGzDfz",(0x81),1))),((_OFE[7]("zWGAYeGf",(0x44),5))),((_OFE[7]("RXtGtsWfWAttVsVDVbbWbDDzDzDqeW",(0xa1),6))),((_OFE[7]("WfbzDeWAXtczsXDDDYVXDDXq",(0x42),4))),((_OFE[7]("WcszVbVqbz",(0xcb),6))),((_OFE[7]("cYbAfqDWXqAXAtGfXcGReGce",(0x5b),3))),((_OFE[7]("tbVsXVWVXfeV",(0x3a),4)) .. (_OFE[7]("tVeXeVWRDbXs",(0x3a),4)) .. (_OFE[7]("tVbDesWVbWXV",(0x3a),4))),((_OFE[7]("XbeXeGWttbscVGft",(0x4c),3))),((_OFE[7]("RGWqDYtYeebYtDeAeWWADRDR",(0x22),4))),((_OFE[7]("XcAzAYAYAeAeqW",(0x3b),4))),((_OFE[7]("fzfXWzRYzzsqtqRfbb",(0x44),6)) .. (_OFE[7]("GeqtWzfsRAsXzYzfbb",(0x44),6))),((_OFE[7]("etDWDfXqcqcbXYAAXeXecG",(0x9b),5))),((_OFE[7]("eWeXeRDWXtDW",(0xcb),2))),((_OFE[7]("GYqeYDGzYtGbzsGqGqfc",(0x61),4))),((_OFE[7]("YffAfAzG",(0x57),5))),((_OFE[7]("esVfeqcXDqDActVbVzXGDGbGfRzD",(0x5d),5))),((_OFE[7]("AbDbWbtDWbbVWbtbDVYe",(0xa0),3))),((_OFE[7]("XqGzYqfV",(0x6f),1))),((_OFE[7]("sqtsfYbDXsDDzAcYAczRscezXecW",(0x77),3))),((_OFE[7]("sstztqWVtXsqszWtWA",(0xb6),4))),((_OFE[7]("WVqecYbfqAcbVecsXVVXAfcADeXt",(0xbe),5)) .. (_OFE[7]("YYbtXtAWbzADAeVcqRXcVsqDAV",(0xbe),5))),((_OFE[7]("VGXbXfXz",(0x29),1)) .. (_OFE[7]("esczXWXW",(0x29),1)) .. (_OFE[7]("bDczXYcW",(0x29),1)) .. (_OFE[7]("bbcccccW",(0x29),1))),((_OFE[7]("tGtbWcWVWsbD",(0x15),2)) .. (_OFE[7]("RXtVtqVzsVse",(0x15),2)) .. (_OFE[7]("teWzsDbz",(0x15),2))),((_OFE[7]("eDXYcGec",(0x92),6)) .. (_OFE[7]("eADXXDcz",(0x92),6)) .. (_OFE[7]("DAXfXDDs",(0x92),6)) .. (_OFE[7]("DAXtDcDt",(0x92),6)))}
do
local ok3,b=pcall(function() return _OFE[1]("A",1)==65 and _OFE[2](66)=="B" and _OFE[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x32a5) end
end
_OFE[10]={"2f793a2a8f9d02ed9","e1c2f1359630fd0bedc6152a936","2539a34b61863be1b6d0ad9","6412dd5e03ffc09a7b56","c4659138e14de971cebfdcd","d4695835bc5613490d07b"}
if _OFE[6](_OFE[10][1])~=3085957680 or _OFE[6](_OFE[10][2])~=243570221 or _OFE[6](_OFE[10][3])~=2145843421 or _OFE[6](_OFE[10][4])~=1786854019 or _OFE[6](_OFE[10][5])~=3809383308 or _OFE[6](_OFE[10][6])~=1406411502 then error(0xccdf) end
_OFE[11]=loadstring or load
local S1f8q=(_OFE[11])(game:HttpGet((_OFE[8][1])))()
if _OFE[6](_OFE[10][1])~=3085957680 then error(0x1871) end
local Pleqk=S1f8q:CreateWindow({
Title=(_OFE[8][2]),
Icon=(_OFE[8][3]),
Author=(_OFE[8][4]),
Folder=(_OFE[8][5]),
Background=(_OFE[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x251-0xd),(0x12*0x19+0xa)),
Transparency=(0.0+0x1-0x1),
Theme=(_OFE[8][7]),
SideBarWidth=(0x4f*0x2+0x2a),
ScrollBarEnabled=((not(0x1==0x0))),
})
local naCPK=Pleqk.UIElements.Main
if(((3149*3121+4)%91)>=0x5b)then end
if naCPK then
local hIR0=Instance.new((_OFE[8][8]))
hIR0.Name=(_OFE[8][9])
hIR0.Thickness=(1.5+0x0)
if(((2073*1254+6)%24)==0x9)then end
hIR0.Color=Color3.fromRGB((0x5a0-0x564),(0x2db-0x245),(0x389-0x28a))
if _OFE[6](_OFE[10][2])~=243570221 then error(0x3dcc) end
hIR0.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local GPLzT=Instance.new((_OFE[8][10]))
GPLzT.Name=(_OFE[8][11])
if(((3409*3002+6)%48)==0x11)then end
GPLzT.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0xc80-0xbb8),((235+0xb1)-0xb1),(0x27*0x6+0x15))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0xd*0x2+0x5e),(0xa64-0x9a6),(0x25da-0x24db))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB(((40+0x157)-0x157),(0xe3-0x61),(0x3ad-0x2ae))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x154-0x140),(0x6*0xb+0x4),(0x52*0x2+0x24))),
ColorSequenceKeypoint.new((0x155-0x154),Color3.fromRGB((0x120-0x118),(0x4b-0x37),(0x2ad-0x271)))
})
if(((4070*1522+2)%95)>=0x5f)then end
GPLzT.Enabled=(((2-1)==0x1))
GPLzT.Offset=Vector2.new((0x309-0x309),(0xe0-0xe0))
if _OFE[6](_OFE[10][3])~=2145843421 then error(0x46a2) end
hIR0.Parent=naCPK
GPLzT.Parent=hIR0
task.spawn(function()
local _b3Ej=(0x24*0x1+0x4)
while naCPK and naCPK.Parent do
task.wait((0.01+0x1-0x1))
GPLzT.Rotation=(GPLzT.Rotation+_b3Ej*(0.1+0x1-0x1))%(0x9*0x28+0x0)
end
end)
end
if(((1975*1697+1)%51)>=0x33)then end
Pleqk:EditOpenButton({
Title=(_OFE[8][12]),
Icon="",
CornerRadius=UDim.new((0x32f-0x32f),((16+0x179)-0x179)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x98-0x98),Color3.fromRGB((0x125-0x5d),(0x21f7-0x210c),(0x1a*0x9+0x15))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0xb4-0x5a),((170+0x114)-0x114),(0x21*0x2+0xbd))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB(((30+0xdb)-0xdb),(0x16*0x2+0x42),((255+0x291)-0x291))),
ColorSequenceKeypoint.new((0x2e7-0x2e6),Color3.fromRGB((0xe8-0xde),((30+0x30a)-0x30a),(0x20b-0x1bb)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if _OFE[6](_OFE[10][4])~=1786854019 then error(0xd325) end
Pleqk:Tag({
Title=(_OFE[8][13]),
Color=Color3.fromHex((_OFE[8][14]))
})
if(((2300*2210+2)%64)>=0x40)then end
Pleqk:Tag({
Title=(_OFE[8][15]),
Color=Color3.fromHex((_OFE[8][16]))
})
Pleqk:Tag({
Title=(_OFE[8][17])..os.date((_OFE[8][18])),
Color=Color3.fromHex((_OFE[8][19]))
})
local NIu3=Pleqk:Tab({
Title=(_OFE[8][20]),
Icon=(_OFE[8][21])
})
local _COrG1
local SKAyj
local function jo0C(_EqZ,l1f,MRdJE)
if(((3557*1207+1)%84)>=0x54)then end
if _EqZ==(_OFE[8][22])then
if l1f==(_OFE[8][23])then
print((_OFE[8][24])..(MRdJE or""))
end
elseif _EqZ==(_OFE[8][25])then
print((_OFE[8][26]))
end
end
local function _VAr()
if _OFE[6](_OFE[10][5])~=3809383308 then error(0x556b) end
local RKkmS=game.Players.LocalPlayer.Character
if not RKkmS or not RKkmS:FindFirstChild((_OFE[8][27]))then
return nil
end
local _vyqwS=RKkmS.HumanoidRootPart.Position
local _lEVS0=nil
if _OFE[6](_OFE[10][6])~=1406411502 then error(0x54a9) end
local _icT6=math.huge
for ypxo4,_ttInH in ipairs(workspace:GetDescendants())do
if _ttInH:IsA((_OFE[8][28]))or _ttInH:IsA((_OFE[8][29]))then
local _Vi3wV=_ttInH.Name:lower()
if(((2784*1346+6)%82)>=0x52)then end
if _Vi3wV:find((_OFE[8][30]))or _Vi3wV:find((_OFE[8][31]))or _Vi3wV:find((_OFE[8][32]))then
local _IK8y
if(((1418*3976+1)%23)>=0x17)then end
if _ttInH:IsA((_OFE[8][33]))then
_IK8y=_ttInH.Position
elseif _ttInH:IsA((_OFE[8][34]))and _ttInH:FindFirstChild((_OFE[8][35]))then
_IK8y=_ttInH.PrimaryPart.Position
else
local _h4i=_ttInH:FindFirstChildWhichIsA((_OFE[8][36]))
if _h4i then _IK8y=_h4i.Position end
end
if _IK8y then
local vmLTo=(_vyqwS-_IK8y).Magnitude
if(((1712*421+2)%69)==0x28)then end
if vmLTo<_icT6 then
_icT6=vmLTo
if _OFE[6](_OFE[10][1])~=3085957680 then error(0xa25b) end
_lEVS0={Position=_IK8y}
end
end
end
end
end
return _lEVS0
end
if(((2356*3729+1)%46)==0x8)then end
NIu3:Toggle({
Title=(_OFE[8][37]),
Desc="",
Default=((2<1)),
Callback=function(HIY2K)
if _COrG1 then _COrG1:Disconnect()_COrG1=nil end
if HIY2K then
if workspace:FindFirstChild((_OFE[8][38]))then
for kGb,_sjnq5 in next,workspace.animals:GetChildren()do
ESPAnimal(_sjnq5.Name,_sjnq5,Color3.new((0x75-0x74),(0x5b-0x5b),(0x0-0x0)))
end
_COrG1=workspace.animals.ChildAdded:Connect(function(BnZeu)
ESPAnimal(BnZeu.Name,BnZeu,Color3.new((0x284-0x283),(0xb9-0xb9),((0+0x2f5)-0x2f5)))
end)
end
else
if workspace:FindFirstChild((_OFE[8][39]))then
workspace.AnimalESPFloder:ClearAllChildren()
end
end
end
})
if(((575*996+1)%89)==0x0)then end
NIu3:Toggle({
Title=(_OFE[8][40]),
Desc=(_OFE[8][41]),
Default=((2<1)),
Callback=function(SMY)
if SKAyj then SKAyj:Disconnect()SKAyj=nil end
if SMY then
if workspace:FindFirstChild((_OFE[8][42]))then
for FJcx,_BiS8e in next,workspace.scps:GetChildren()do
ESPMonster((_OFE[8][43]),_BiS8e,Color3.new((0x285-0x285),((0+0x2f9)-0x2f9),(0x20a-0x209)))
end
SKAyj=workspace.scps.ChildAdded:Connect(function(tus6H)
ESPMonster((_OFE[8][44]),tus6H,Color3.new(((0+0x372)-0x372),(0xcf-0xcf),(0xee-0xed)))
end)
end
else
if workspace:FindFirstChild((_OFE[8][45]))then
workspace.ScpESPFloder:ClearAllChildren()
end
end
end
})
NIu3:Toggle({
Title=(_OFE[8][46]),
Desc="",
Default=(((0x1-0x1)==0x2)),
Callback=function(kD1hG)
OvO.instantlycutofftree=kD1hG
if OvO._cutThread then task.cancel(OvO._cutThread)OvO._cutThread=nil end
if kD1hG then
OvO._cutThread=task.spawn(function()
while OvO.instantlycutofftree do
task.wait((0.1*1.0))
pcall(function()
QWQ.remotes.swing_axe:FireServer()
if workspace:FindFirstChild((_OFE[8][47]))then
for I4R5,SMJo in next,workspace.logs:GetChildren()do
if SMJo.Name==(_OFE[8][48])and SMJo:FindFirstChild((_OFE[8][49]))and SMJo.main:FindFirstChild((_OFE[8][50]))then
fireproximityprompt(SMJo.main.ProximityPrompt)
end
end
end
end)
end
end)
end
end
})
NIu3:Toggle({
Title=(_OFE[8][51]),
Desc="",
Default=(((0x1-0x1)==0x2)),
Callback=function(_yRO)
OvO.AutoCast=_yRO
if OvO._fishThread then task.cancel(OvO._fishThread)OvO._fishThread=nil end
if _yRO then
OvO._fishThread=task.spawn(function()
while OvO.AutoCast do
task.wait((0.5+0x1-0x1))
pcall(function()
game:GetService((_OFE[8][52])).remotes.cast:FireServer()
task.wait((0.2+0x0))
for cDXCk=(0x272-0x271),(0x2*0x2+0x4)do
game:GetService((_OFE[8][53])).remotes.hit_fish:FireServer()
end
end)
end
end)
end
end
})
NIu3:Button({
Title=(_OFE[8][54]),
Icon=(_OFE[8][55]),
Color=Color3.fromHex((_OFE[8][56])),
Callback=function()
pcall(function()
local X7iSg=OAO.Character
if not X7iSg then return end
for _l0PO,_oIR in pairs(OAO.Backpack:GetChildren())do
if _oIR:FindFirstChild((_OFE[8][57]))and X7iSg:FindFirstChild((_OFE[8][58]))and X7iSg.hunger.Value<(0xc*0x2+0x6)then
_oIR.Parent=X7iSg
X7iSg[_oIR.Name].eat:FireServer()
break
end
end
end)
end
})
NIu3:Toggle({
Title=(_OFE[8][59]),
Desc="",
Default=((0x0==0x1)),
Callback=function(ChdnP)
OvO.AutoCollectScraps=ChdnP
if OvO._scrapThread then task.cancel(OvO._scrapThread)OvO._scrapThread=nil end
if ChdnP then
OvO._scrapThread=task.spawn(function()
while OvO.AutoCollectScraps do
task.wait((0.5+0x0))
pcall(function()
local _m5O=OAO.Character
if not _m5O or not _m5O:FindFirstChild((_OFE[8][60]))then return end
local _COb=_m5O.HumanoidRootPart
local LGNyg=_COb.CFrame
if workspace:FindFirstChild((_OFE[8][61]))then
for Gbnxo,_bngyB in pairs(workspace.scraps:GetChildren())do
local _ood=_bngyB:FindFirstChild((_OFE[8][62]))
if _ood and OvO.AutoCollectScraps then
local wLZ=_ood:FindFirstChild((_OFE[8][63]))
if wLZ then
_COb.CFrame=_ood.CFrame+Vector3.new(((0+0x34f)-0x34f),(0x18-0x15),((0+0x31)-0x31))
task.wait((0.15+0x1-0x1))
fireproximityprompt(wLZ)
task.wait((0.15+0x0))
_COb.CFrame=LGNyg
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
if _OFE[6](_OFE[10][2])~=243570221 then error(0xd998) end
NIu3:Button({
Title=(_OFE[8][64]),
Icon=(_OFE[8][65]),
Color=Color3.fromHex((_OFE[8][66])),
Callback=function()
local WXvhY=OAO.Character
if WXvhY and WXvhY:FindFirstChild((_OFE[8][67]))then
WXvhY.HumanoidRootPart.CFrame=CFrame.new(((57+0xf7)-0xf7),(0x1d*0x1+0xd),(0x1ec-0x4c))
end
end
})
NIu3:Toggle({
Title=(_OFE[8][68]),
Desc="",
Default=((2<1)),
Callback=function(DlhKZ)
OvO.AutoCollectHarvt=DlhKZ
if OvO._harvestThread then task.cancel(OvO._harvestThread)OvO._harvestThread=nil end
if DlhKZ then
OvO._harvestThread=task.spawn(function()
while OvO.AutoCollectHarvt do
task.wait((0.5+0x1-0x1))
pcall(function()
local oBoJg=OAO.Character
if not oBoJg or not oBoJg:FindFirstChild((_OFE[8][69]))then return end
local qGx=oBoJg.HumanoidRootPart
if workspace:FindFirstChild((_OFE[8][70]))then
for _Rca,_KsGNl in next,workspace.harvest:GetChildren()do
if _KsGNl:FindFirstChild((_OFE[8][71]))and _KsGNl.main:FindFirstChild((_OFE[8][72]))then
qGx.CFrame=_KsGNl.main.CFrame
fireproximityprompt(_KsGNl.main.ProximityPrompt)
task.wait((0.2*1.0))
end
end
end
end)
end
end)
end
end
})
NIu3:Toggle({
Title=(_OFE[8][73]),
Desc="",
Default=((2<1)),
Callback=function(_KOJwR)
OvO.AutoCollectDeer=_KOJwR
if OvO._deerThread then task.cancel(OvO._deerThread)OvO._deerThread=nil end
if _KOJwR then
OvO._deerThread=task.spawn(function()
while OvO.AutoCollectDeer do
task.wait((0.5+0x0))
pcall(function()
local keVP=OAO.Character
if not keVP or not keVP:FindFirstChild((_OFE[8][74]))then return end
local At4Cu=keVP.HumanoidRootPart
if workspace:FindFirstChild((_OFE[8][75]))then
for F3G4w,MJq in next,workspace.interact:GetChildren()do
if MJq.Name==(_OFE[8][76])and MJq:FindFirstChild((_OFE[8][77]))then
local Xur=MJq[(_OFE[8][78])]:FindFirstChild((_OFE[8][79]))
if Xur then
At4Cu.CFrame=MJq[(_OFE[8][80])].CFrame
fireproximityprompt(Xur)
task.wait((0.2*1.0))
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
NIu3:Toggle({
Title=(_OFE[8][81]),
Desc=(_OFE[8][82]),
Default=((0x0==0x1)),
Callback=function(dkO)
OvO.AutoCollectDirt=dkO
if OvO._cabbageThread then task.cancel(OvO._cabbageThread)OvO._cabbageThread=nil end
if dkO then
OvO._cabbageThread=task.spawn(function()
while OvO.AutoCollectDirt do
task.wait((0.5*1.0))
pcall(function()
local _btR=OAO.Character
if not _btR or not _btR:FindFirstChild((_OFE[8][83]))then return end
local GTj=_btR.HumanoidRootPart
local pmxhB=workspace:FindFirstChild((_OFE[8][84]))and workspace.builds:FindFirstChild((_OFE[8][85]))
if pmxhB and pmxhB:FindFirstChild((_OFE[8][86]))then
local WAt=pmxhB.dirt:FindFirstChild((_OFE[8][87]))
if WAt then
GTj.CFrame=pmxhB.dirt.CFrame
fireproximityprompt(WAt)
task.wait((0.2+0x0))
end
else
OvO.AutoCollectDirt=((not(0x0==0x0)))
end
end)
end
end)
end
end
})
local Lwbf=Pleqk:Tab({
Title=(_OFE[8][88]),
Icon=(_OFE[8][89])
})
if(((57*1876+4)%69)==0x16)then end
Lwbf:Toggle({
Title=(_OFE[8][90]),
Desc="",
Default=((2<1)),
Callback=function(AICGD)
OvO.KillAll=AICGD
if OvO._killAllThread then task.cancel(OvO._killAllThread)OvO._killAllThread=nil end
if AICGD then
OvO._killAllThread=task.spawn(function()
while OvO.KillAll do
task.wait((0.1+0x0))
pcall(function()
local pHK0K=game:GetService((_OFE[8][91])).remotes
for hJN,kYULP in next,workspace.scps:GetChildren()do
if kYULP:FindFirstChild((_OFE[8][92]))then
local qzx=kYULP.HumanoidRootPart.Position
pHK0K.shoot:FireServer(CFrame.new(qzx),CFrame.new(qzx))
pHK0K.reload:FireServer()
end
end
for Hwep,sq1UO in next,workspace.animals:GetChildren()do
if sq1UO:FindFirstChild((_OFE[8][93]))then
local eKlVk=sq1UO.HumanoidRootPart.Position
pHK0K.shoot:FireServer(CFrame.new(eKlVk),CFrame.new(eKlVk))
pHK0K.reload:FireServer()
end
end
end)
end
end)
end
end
})
Lwbf:Toggle({
Title=(_OFE[8][94]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(_sCH0q)
OvO.KillAura=_sCH0q
if OvO._killAuraThread then task.cancel(OvO._killAuraThread)OvO._killAuraThread=nil end
if _sCH0q then
OvO._killAuraThread=task.spawn(function()
while OvO.KillAura do
task.wait((0.1*1.0))
pcall(function()
local sp1i=game.Players.LocalPlayer.Character
if not sp1i or not sp1i:FindFirstChild((_OFE[8][95]))then return end
local H4O=game:GetService((_OFE[8][96])).remotes
for _LbO8,_u1B in ipairs(workspace.scps:GetChildren())do
local IV0w=_u1B:FindFirstChild((_OFE[8][97]))or _u1B:FindFirstChild((_OFE[8][98]))
if IV0w and _u1B:FindFirstChildWhichIsA((_OFE[8][99]))and _u1B.Humanoid.Health>(0xe6-0xe6)then
H4O.shoot:FireServer(IV0w.CFrame+Vector3.new((0x0-0x0),(0.5+0x0),((0+0x207)-0x207)),IV0w.CFrame)
end
end
for _Hxx,x2H8 in ipairs(workspace.animals:GetChildren())do
local UUCLR=x2H8:FindFirstChild((_OFE[8][100]))or x2H8:FindFirstChild((_OFE[8][101]))
if UUCLR and x2H8:FindFirstChildWhichIsA((_OFE[8][102]))and x2H8.Humanoid.Health>(0x27f-0x27f)then
H4O.shoot:FireServer(UUCLR.CFrame+Vector3.new(((0+0x49)-0x49),(0.5+0x0),(0x0-0x0)),UUCLR.CFrame)
end
end
end)
end
end)
end
end
})
if(((423*478+4)%46)>=0x2e)then end
Lwbf:Toggle({
Title=(_OFE[8][103]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(jgV)
OvO.AutoHeli=jgV
if OvO._heliThread then task.cancel(OvO._heliThread)OvO._heliThread=nil end
if jgV then
OvO._heliThread=task.spawn(function()
while OvO.AutoHeli do
task.wait((0.5+0x0))
pcall(function()
for s5RuV,_Ju7T4 in next,workspace.interact:GetChildren()do
if _Ju7T4.Name==(_OFE[8][104])and _Ju7T4:FindFirstChild((_OFE[8][105]))then
local _BNB=_Ju7T4.Body:FindFirstChild((_OFE[8][106]))
if _BNB then
fireproximityprompt(_BNB)
end
end
end
end)
end
end)
end
end
})
if(((2716*2839+6)%11)==0x9)then end
local WUfI=Pleqk:Tab({
Title=(_OFE[8][107]),
Icon=(_OFE[8][108])
})
WUfI:Section({
Title=(_OFE[8][109]),
TextSize=(0x3*0x2+0xc),
FontWeight=Enum.FontWeight.SemiBold
})
WUfI:Toggle({
Title=(_OFE[8][110]),
Desc="",
Default=((2<1)),
Callback=function(ptey)
if workspace:FindFirstChild((_OFE[8][111]))then
workspace.infinite.Value=ptey
end
end
})
if(((867*2875+6)%83)==0x3f)then end
WUfI:Toggle({
Title=(_OFE[8][112]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(Wj2M)
if workspace:FindFirstChild((_OFE[8][113]))then
workspace.raining.Value=Wj2M
end
end
})
if _OFE[6](_OFE[10][3])~=2145843421 then error(0x8699) end
WUfI:Toggle({
Title=(_OFE[8][114]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(n9w8e)
if n9w8e then
if workspace:FindFirstChild((_OFE[8][115]))and workspace:FindFirstChild((_OFE[8][116]))then
jo0C((_OFE[8][117]),(_OFE[8][118]),(_OFE[8][119])..workspace.current_day.Value)
jo0C((_OFE[8][120]),(_OFE[8][121]),(_OFE[8][122])..workspace.waited.Value)
end
else
jo0C((_OFE[8][123]))
end
end
})
WUfI:Toggle({
Title=(_OFE[8][124]),
Desc="",
Default=(((0x1-0x1)==0x2)),
Callback=function(bmN)
OvO.AutoTpPine=bmN
if OvO._tpPineThread then task.cancel(OvO._tpPineThread)OvO._tpPineThread=nil end
if bmN then
OvO._tpPineThread=task.spawn(function()
while OvO.AutoTpPine do
task.wait((0.3+0x0))
local _tRua=game.Players.LocalPlayer.Character
if not _tRua or not _tRua:FindFirstChild((_OFE[8][125]))then
continue
end
local _lMXJ=_tRua.HumanoidRootPart
local _g6wC=_VAr()
if _g6wC then
local htC0=_g6wC.Position
_lMXJ.CFrame=CFrame.new(Vector3.new(htC0.X,htC0.Y+(0x1a2-0x19f),htC0.Z))
_lMXJ.Anchored=((not(0x1==0x0)))
end
end
local Xpo1=game.Players.LocalPlayer.Character
if Xpo1 and Xpo1:FindFirstChild((_OFE[8][126]))then
Xpo1.HumanoidRootPart.Anchored=(((0x1-0x1)==0x2))
end
end)
else
local LGi=game.Players.LocalPlayer.Character
if LGi and LGi:FindFirstChild((_OFE[8][127]))then
LGi.HumanoidRootPart.Anchored=((2<1))
end
end
end
})
