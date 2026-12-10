--[[ This file is protected by ylw ]]
local _jn={}
_jn[1],_jn[2],_jn[3]=string.byte,string.char,table.concat
_jn[4]=(function()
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
_jn[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_jn[1](s,i))%0x100000000 end
return h%0x100000000
end
_jn[5]={}
do local t="tqzXsGYVcADfbWRe" for i=1,#t do _jn[5][_jn[1](t,i)]=i-1 end end
_jn[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_jn[2](_jn[4](_jn[5][_jn[1](s,i*2-1)]*16+_jn[5][_jn[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_jn[2]((_jn[5][_jn[1](s,i*2-1)]*16+_jn[5][_jn[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_jn[4](_jn[5][_jn[1](s,i*2-1)]*16+_jn[5][_jn[1](s,i*2)],(k*j)%256) o[j]=_jn[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_jn[2]((_jn[5][_jn[1](s,i*2-1)]*16+_jn[5][_jn[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_jn[2](_jn[4](_jn[5][_jn[1](s,i*2-1)]*16+_jn[5][_jn[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_jn[5][_jn[1](s,i*2-1)]*16+_jn[5][_jn[1](s,i*2)] o[j]=_jn[2]((255-((e-(k+j*9)%256))%256)) end
end
return _jn[3](o)
end
_jn[8]={((_jn[7]("VecfVVVbYDYqzqYXsYGttYeetXXGzfzczqtR",(0x9f),2)) .. (_jn[7]("czYeXRVGVtGWzqYtGXsXsfXRXczGzWqAztqf",(0x9f),2)) .. (_jn[7]("cqVVVsVtXtYWGAGqGVtWtseeeDeXRbzfqAqe",(0x9f),2)) .. (_jn[7]("VbVAYRzqGDsRXesseeXVzfqbzqWbqA",(0x9f),2))),((_jn[7]("WXbVbbbRcfeVWs",(0xce),5))),((_jn[7]("tceAezWY",(0x70),1))),((_jn[7]("AeDDYVVYYeGD",(0x7c),3))),((_jn[7]("VYzzXWtVsRzzRW",(0x2d),1))),((_jn[7]("zqzzqVtttRftfccfWYWVfeftAtAtWqYeVYsfqbqAzczX",(0x3c),1)) .. (_jn[7]("zGzqGzsqsbDGeWbWWtWqRsDDcscGWtVRVbststYezGXe",(0x3c),1)) .. (_jn[7]("zcXzqtGeqtRfeRbDARWVDYfAczAVDtYcVYGqGWzbzzXf",(0x3c),1)) .. (_jn[7]("zWtAGzsVssfbDVAqcccYeeRWWYbtbYzzYAscGs",(0x3c),1))),((_jn[7]("WRzADzqR",(0x5a),3))),((_jn[7]("WYbYAYVVtVtGfssG",(0x10),3))),((_jn[7]("bVRbetWfbsRtWAWqbcfW",(0x76),4))),((_jn[7]("cfDzfeVVVXVfsGGbzczV",(0xd1),1))),((_jn[7]("sAYzYsVqGtYcVbsssDsXsVGc",(0x84),5))),((_jn[7]("fWAqARAbWWGAYY",(0x77),5))),((_jn[7]("bsczftbRDW",(0xc3),3)) .. (_jn[7]("AqVYtXWcRA",(0xc3),3)) .. (_jn[7]("sscVzVRWzA",(0xc3),3)) .. (_jn[7]("WXYRfW",(0xc3),3))),((_jn[7]("sczcssXzszXbsc",(0x34),5))),((_jn[7]("DAbRebAXqqXbVAqXXbzqVGsz",(0x42),1))),((_jn[7]("fsRGVqztqVbYRX",(0xd1),3))),((_jn[7]("fscVGcDGsssXAVsXGWcfXssbbWDR",(0x2c),4))),((_jn[7]("YRzczAYzqXqsXAeR",(0xd2),2))),((_jn[7]("VbzsWbAsbfGXWD",(0xe8),3))),((_jn[7]("RftseqeAbfRfRcRc",(0x65),4)) .. (_jn[7]("tDRseqeAecRYWfWc",(0x65),4))),((_jn[7]("RWfVDfAfDRfbDVfWfsfe",(0x5e),5))),((_jn[7]("szeGVAqfeectDY",(0xa3),3))),((_jn[7]("GGseGszcXAXXtAqX",(0xc),1))),((_jn[7]("cbcVcVYAVbYbscGGzY",(0xce),1))),((_jn[7]("AWcRfRVfGADfsRVGAVzcXWct",(0x93),2))),((_jn[7]("eXebebeYRYeYetRzWVfeWVWVWzbc",(0x5b),4))),((_jn[7]("AsftDbAe",(0xb7),1))),((_jn[7]("WVbAbtfbWtfsDGAXcAAGcqVVVXVc",(0xc3),6))),((_jn[7]("sRRqAtRcDzzXcAcWfzRfqRtG",(0x7b),3))),((_jn[7]("WRWWWsbY",(0xd4),5))),((_jn[7]("AqsfzGczXb",(0x52),4)) .. (_jn[7]("XzccGVzcVD",(0x52),4)) .. (_jn[7]("YzGbcssVzW",(0x52),4)) .. (_jn[7]("Aqzszs",(0x52),4))),((_jn[7]("WffzfW",(0xb1),1))),((_jn[7]("qXAeceeDDtfWDVRcWXceRfXsVstGqG",(0xe8),1))),((_jn[7]("VGGeYYGbGWGz",(0xd8),2))),((_jn[7]("RbfzcDWY",(0xe8),2)) .. (_jn[7]("btRzcVVX",(0xe8),2)) .. (_jn[7]("fVczWfYe",(0xe8),2)) .. (_jn[7]("RAAsDtWY",(0xe8),2)) .. (_jn[7]("AAVR",(0xe8),2))),((_jn[7]("YWzfzzztXeqWXAXWXqzR",(0x9e),5))),((_jn[7]("YRctVAVGVbGYYYYzGDYX",(0xdf),4))),((_jn[7]("VDqXXfsRzftA",(0x4e),5))),((_jn[7]("YYWXqsAt",(0xe),3)) .. (_jn[7]("qfDcVYDG",(0xe),3)) .. (_jn[7]("YzAqGzGW",(0xe),3)) .. (_jn[7]("DDVzVsGt",(0xe),3))),((_jn[7]("scztqbGqzWqs",(0x55),5))),((_jn[7]("AzbXGGAGDqXW",(0x1a),6))),((_jn[7]("sGVGfbARVzqGqsVcDDVeXqzX",(0x7d),3))),((_jn[7]("XeYRtbRRRDfDsctf",(0x2f),3))),((_jn[7]("ccGWssVDqbsqYAXbqfGeeqRW",(0x58),4))),((_jn[7]("YbzAtzsYXbsc",(0x7b),1)) .. (_jn[7]("YWqWqzsftXGs",(0x7b),1)) .. (_jn[7]("YqtbtfsftsGs",(0x7b),1)) .. (_jn[7]("YetRXt",(0x7b),1))),((_jn[7]("tYtetqtV",(0x24),5))),((_jn[7]("zDqezYqAReqVtYqt",(0x18),4))),((_jn[7]("zzzVtftfzetXRbRqtV",(0x45),6))),((_jn[7]("tDqGqWRbReRAWqRGDXfWDc",(0x4d),1))),((_jn[7]("zssXWWXcXtfReRWADc",(0x84),6)) .. (_jn[7]("qDzeWbtsqbbttWtYDV",(0x84),6))),((_jn[7]("VcYVVqYe",(0xd0),4))),((_jn[7]("YVGbYXGYzbGssXsW",(0xdb),4))),((_jn[7]("sADbYRRzDsAcADXeftcV",(0xf3),3))),((_jn[7]("VVAscYcGVsctczGsYtYbYA",(0xd4),4))),((_jn[7]("qezAGVqeeVsXtGWYzbbqfAqfbfRttq",(0x16),2))),((_jn[7]("DYAtcDVeVWGVsf",(0xd7),1))),((_jn[7]("qVVXDGezcYfz",(0xe3),1))),((_jn[7]("AYcqsRcqAfXz",(0xf),6))),((_jn[7]("RGeeDcRsRYcW",(0x6e),6))),((_jn[7]("tbYcYstYGYVz",(0x71),5))),((_jn[7]("cVfGcRARYeVAVDszsX",(0xc2),1))),((_jn[7]("fbYcYAVXssGbzGzVzc",(0xe7),1))),((_jn[7]("YYXGzeGVqDttsfWRWR",(0x7a),4))),((_jn[7]("cRstqRVeqWqD",(0x53),4))),((_jn[7]("XDYWVsteVeGfqVYcsW",(0x6e),5))),((_jn[7]("VsYztWsRzDeGzVzRWGqcRWfe",(0x9b),6))),((_jn[7]("zzGYVWXGscYcXtsfVV",(0x62),5))),((_jn[7]("GzzqqfsXtYRbXVbDbDzGbGWGqADeRs",(0x8e),4))),((_jn[7]("WVAzVcbGAfcGfcYAcz",(0xb),4))),((_jn[7]("RsWsDe",(0x61),2))),((_jn[7]("sccRfzVfGRDG",(0xcb),3))),((_jn[7]("YAGesV",(0x15),5))),((_jn[7]("XDzYzcqbtWqAtbtYWX",(0x89),2))),((_jn[7]("DDAcRsVAYeWqcAYsfcVYsbDY",(0xb7),2))),((_jn[7]("AVtGzeYWtqzYVVXszf",(0xbe),5)) .. (_jn[7]("AAtRzsDcDXYcqAtbVz",(0xbe),5)) .. (_jn[7]("WbzAYWXzztYDzDzAfR",(0xbe),5))),((_jn[7]("DDVAsYVWGRzf",(0x7),6))),((_jn[7]("VbXAXXstqWtRsAtDzq",(0xcc),5))),((_jn[7]("RqfXcfWzAbVWbzVbcbftcqYYDqVzsG",(0x2),4))),((_jn[7]("fGYesADYYtsYAXYzXXcGsAqeVYqqze",(0x2e),4))),((_jn[7]("cDfYqYRbGs",(0x3a),3)) .. (_jn[7]("fbbXtGeDft",(0x3a),3)) .. (_jn[7]("fDtzetcezz",(0x3a),3)) .. (_jn[7]("RDfYzszbYs",(0x3a),3)) .. (_jn[7]("Aq",(0x3a),3))),((_jn[7]("AsAbAfYz",(0xcf),1)) .. (_jn[7]("fzcYAeYV",(0xcf),1)) .. (_jn[7]("cRcYAAVV",(0xcf),1)) .. (_jn[7]("cbcccsVV",(0xcf),1))),((_jn[7]("cWbtGzDYcWXXGcGWqfsYGVeW",(0xde),6))),((_jn[7]("teYWsVqG",(0x72),5)) .. (_jn[7]("YWsztfGR",(0x72),5)) .. (_jn[7]("YbtzsbVt",(0x72),5)) .. (_jn[7]("teGtGeqA",(0x72),5)) .. (_jn[7]("YYGG",(0x72),5))),((_jn[7]("zqGGYcXV",(0x62),5)) .. (_jn[7]("GfsqzfsW",(0x62),5)) .. (_jn[7]("sVzbssGf",(0x62),5)) .. (_jn[7]("zeYWsfXc",(0x62),5)) .. (_jn[7]("YtGc",(0x62),5))),((_jn[7]("WVWGWsbbfcfWfRcD",(0x3b),2))),((_jn[7]("scsXYGqVqsGtqeRsXftDWbzV",(0x3a),2))),((_jn[7]("AbfcfRDVDefXGYqYWtbRtVbWDV",(0xa7),4))),((_jn[7]("AWYefDcYGDDGYYVtcR",(0xa3),2)) .. (_jn[7]("AYVYfAGtGzDVVXXcce",(0xa3),2))),((_jn[7]("ftqzqzesffDbRbGRGYDzbGRt",(0x8e),3))),((_jn[7]("DtWqRXfYeXWqfeeseRcVWARV",(0xa2),5))),((_jn[7]("qfAbcXRRfYAWRcAbfbeWfGDc",(0x7d),5))),((_jn[7]("XezVqczGWtbecXsAszRWbYRA",(0x87),3))),((_jn[7]("cVecRVczWzRqAsecWtAAWqXs",(0xaf),5))),((_jn[7]("sGzDzRsAtqzcGzXYqzGfYeVzzzGDst",(0xd0),5))),((_jn[7]("AeVtstcWzcsXVRszqfVtqDXsYttYeR",(0x44),4))),((_jn[7]("sRqzXqGqzVqGGAVbYX",(0xd4),5)) .. (_jn[7]("szzRXtGzzDXDGAVDVA",(0xd4),5))),((_jn[7]("YttRzesAzzVcXVGesXqbAXDW",(0x78),1))),((_jn[7]("bDAbAGffGAcz",(0x16),4)) .. (_jn[7]("bDYcVffeYDVt",(0x16),4)) .. (_jn[7]("bfYAGffbYWGG",(0x16),4)) .. (_jn[7]("bbVDGefeYcVs",(0x16),4))),((_jn[7]("bRWqbWeA",(0x76),1))),((_jn[7]("VtVfVttGYXtftcqb",(0x9a),5))),((_jn[7]("DGcesczzDR",(0xea),3))),((_jn[7]("YtGqetXbXsWszDqDfcReWGAe",(0x7c),6))),((_jn[7]("qezDWsVzVDWYctYe",(0x4b),3))),((_jn[7]("qRqtWXbY",(0x42),3)) .. (_jn[7]("sRGtVzDs",(0x42),3)) .. (_jn[7]("seXtVzYV",(0x42),3)) .. (_jn[7]("seRqAzsV",(0x42),3))),((_jn[7]("sRGqVtDXqzqGWGbG",(0x41),3))),((_jn[7]("tVeWesRtesWXbAbfbb",(0x1b),6))),((_jn[7]("DGcGDRARYD",(0x21),2)) .. (_jn[7]("cGDzDzAXAY",(0x21),2)) .. (_jn[7]("fqDfDcARcb",(0x21),2)) .. (_jn[7]("DDAWcW",(0x21),2))),((_jn[7]("eXzRYWccDVVtftcbAA",(0xbd),3)) .. (_jn[7]("RztRVWfcGVWXbqXbDA",(0xbd),3))),((_jn[7]("XczbzXXG",(0x81),6))),((_jn[7]("WXGsADGtXcDcbGqAYYRYXWAs",(0xfa),3))),((_jn[7]("tbqqqzWR",(0x8f),2)) .. (_jn[7]("tetWtbts",(0x8f),2)) .. (_jn[7]("qeqXtbRc",(0x8f),2)) .. (_jn[7]("qeqYeRRY",(0x8f),2))),((_jn[7]("zDefsAcf",(0xf),3)) .. (_jn[7]("VDffRcRA",(0xf),3)) .. (_jn[7]("VfWfRczD",(0xf),3)) .. (_jn[7]("VftDtctD",(0xf),3))),((_jn[7]("zDzVXVbsWtet",(0x54),1))),((_jn[7]("sRXqfttXAzeGAGRG",(0x61),3))),((_jn[7]("VqYXGssbGtXfzDsR",(0x8e),6))),((_jn[7]("YtGfGGsDXRGVzGzqzXqYqqeAeARWtY",(0x4e),6))),((_jn[7]("fWAWbYfYcz",(0x39),2)) .. (_jn[7]("AWfDfDDfDR",(0x39),2)) .. (_jn[7]("bAbXbtfYDs",(0x39),2)) .. (_jn[7]("bzfGDG",(0x39),2)))}
do
local ok3,b=pcall(function() return _jn[1]("A",1)==65 and _jn[2](66)=="B" and _jn[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xd8db) end
end
_jn[10]={"15b0cf56c835","8fac83bacdffaa48cbf968d21cc","50895e24fc42db4b2ee2","87a7447bf0f8e83","11d795f379695fcc5","f34e794e80a74fb060a10"}
if _jn[6](_jn[10][1])~=2028775025 or _jn[6](_jn[10][2])~=2889627096 or _jn[6](_jn[10][3])~=1624954769 or _jn[6](_jn[10][4])~=991925220 or _jn[6](_jn[10][5])~=832116735 or _jn[6](_jn[10][6])~=199597671 then error(0x1230) end
_jn[11]=loadstring or load
local cMK=(_jn[11])(game:HttpGet((_jn[8][1])))()
if _jn[6](_jn[10][1])~=2028775025 then error(0x56ab) end
local _atC=cMK:CreateWindow({
Title=(_jn[8][2]),
Icon=(_jn[8][3]),
Author=(_jn[8][4]),
Folder=(_jn[8][5]),
Background=(_jn[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x597-0x353),(0x7*0x2+0x1be)),
Transparency=(0.0+0x1-0x1),
Theme=(_jn[8][7]),
SideBarWidth=(0x1ce8-0x1c20),
ScrollBarEnabled=((1<2)),
})
local I5b5Q=_atC.UIElements.Main
if I5b5Q then
local iGmU=Instance.new((_jn[8][8]))
iGmU.Name=(_jn[8][9])
if _jn[6](_jn[10][2])~=2889627096 then error(0xa13c) end
iGmU.Thickness=(1.5+0x1-0x1)
iGmU.Color=Color3.fromRGB((0x10*0x2+0x1c),((150+0x356)-0x356),(0x5*0x33+0x0))
if(((2629*734+1)%93)>=0x5d)then end
iGmU.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((288*2398+1)%18)==0xc)then end
local zONk=Instance.new((_jn[8][10]))
zONk.Name=(_jn[8][11])
if(((3951*630+2)%49)==0x14)then end
zONk.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xc0-0xc0),Color3.fromRGB((0x19*0x8+0x0),((235+0x32c)-0x32c),((255+0x358)-0x358))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB(((120+0x306)-0x306),((190+0x4a)-0x4a),(0x3ab-0x2ac))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x10*0x2+0x8),(0xc*0x2+0x6a),(0x25*0x6+0x21))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x8*0x2+0x4),(0xa64-0xa1e),(0x1130-0x1068))),
ColorSequenceKeypoint.new((0xbe-0xbd),Color3.fromRGB((0x15e-0x156),(0x10*0x1+0x4),((60+0x2a5)-0x2a5)))
})
zONk.Enabled=((not(0x1==0x0)))
if(((20*2418+3)%95)==0x51)then end
zONk.Offset=Vector2.new((0x18f-0x18f),(0x35b-0x35b))
if _jn[6](_jn[10][3])~=1624954769 then error(0xa1ca) end
iGmU.Parent=I5b5Q
zONk.Parent=iGmU
task.spawn(function()
local _CiZw=(0x208-0x1e0)
while I5b5Q and I5b5Q.Parent do
task.wait((0.01*1.0))
zONk.Rotation=(zONk.Rotation+_CiZw*(0.1+0x1-0x1))%((360+0xb5)-0xb5)
end
end)
end
_atC:EditOpenButton({
Title=(_jn[8][12]),
Icon="",
CornerRadius=UDim.new((0x146-0x146),((16+0xd0)-0xd0)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x199)-0x199),Color3.fromRGB((0x15*0x9+0xb),(0x19*0x9+0xa),(0x28d-0x18e))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x253-0x1f9),(0x5*0x22+0x0),(0xcf3-0xbf4))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB(((30+0x1a4)-0x1a4),(0x11*0x6+0x8),(0x7f8-0x6f9))),
ColorSequenceKeypoint.new((0x74-0x73),Color3.fromRGB(((10+0x23)-0x23),(0x228-0x20a),((80+0x14e)-0x14e)))
}),
Draggable=((0x0==0x0)),
})
if _jn[6](_jn[10][4])~=991925220 then error(0x57df) end
_atC:Tag({
Title=(_jn[8][13]),
Color=Color3.fromHex((_jn[8][14]))
})
if _jn[6](_jn[10][5])~=832116735 then error(0x756f) end
_atC:Tag({
Title=(_jn[8][15]),
Color=Color3.fromHex((_jn[8][16]))
})
_atC:Tag({
Title=(_jn[8][17])..os.date((_jn[8][18])),
Color=Color3.fromHex((_jn[8][19]))
})
if _jn[6](_jn[10][6])~=199597671 then error(0x54e9) end
local _fn1=game:GetService((_jn[8][20]))
if _jn[6](_jn[10][1])~=2028775025 then error(0xcfec) end
local ZZzbS=game:GetService((_jn[8][21]))
local dc6e=game:GetService((_jn[8][22]))
local JhSwN=game:GetService((_jn[8][23]))
local M2em=game:GetService((_jn[8][24]))
if(((1494*221+1)%17)>=0x11)then end
local _YCq=dc6e.LocalPlayer
if(((273*3673+5)%24)==0xb)then end
local _K33O=M2em.CurrentCamera
if _jn[6](_jn[10][2])~=2889627096 then error(0x874e) end
local NnK1=(0x66-0x57)
local FuKTD=((0x0==0x1))
local yYBwi=nil
local qf2=(((0x1-0x1)==0x2))
if _jn[6](_jn[10][3])~=1624954769 then error(0x54e7) end
local PuQL=(0x87-0x78)
if(((623*707+4)%84)==0x17)then end
local s1wD=(((0x1-0x1)==0x2))
local _Mr9=((2<1))
local QWxD=nil
if _jn[6](_jn[10][4])~=991925220 then error(0x938d) end
local FSkj={conn=nil,lastPos=nil,teleported=(((0x1-0x1)==0x2)),debounce=((0x0==0x1))}
if(((557*491+6)%46)==0x24)then end
local sDVIx=(0x21c-0x1fe)
local L66W=(((0x1-0x1)==0x2))
if _jn[6](_jn[10][5])~=832116735 then error(0xaea8) end
local KGSe,_wd4gy
local sQIC=(_jn[8][25])
if(((3596*1921+1)%61)>=0x3d)then end
local xCZ=""
local xnU=nil
local _uVDe={}
local _UHi={survivors={},killers={},generators={},fuseboxes={},doors={}}
local _hbr=(((2-1)==0x1))
if _jn[6](_jn[10][6])~=199597671 then error(0x3921) end
local _pijUO=nil
if(((3230*3955+5)%38)==0x3)then end
local _JA1=nil
local n6x=nil
local IaN=M2em:FindFirstChild((_jn[8][26]))
if(((1783*182+4)%48)==0xc)then end
if not IaN then
IaN=Instance.new((_jn[8][27]))
IaN.Name=(_jn[8][28]);IaN.Size=Vector3.new((0x24*0x1+0xe),((2+0x6c)-0x6c),((50+0x26d)-0x26d))
IaN.Position=Vector3.new((0x1c2-0x1c2),(0x52c-0x144),(0xed-0xed));IaN.Anchored=((0x0==0x0))
IaN.CanCollide=((0x0==0x0));IaN.Material=Enum.Material.ForceField;IaN.Parent=M2em
end
local LDFW9=_atC:Tab({Title=(_jn[8][29]),Icon=(_jn[8][30])})
if(((3634*521+2)%39)==0xd)then end
local _NjIo=_atC:Tab({Title=(_jn[8][31]),Icon=(_jn[8][32])})
local e3EQ8=_atC:Tab({Title=(_jn[8][33]),Icon=(_jn[8][34])})
_atC:SelectTab(((1+0xbd)-0xbd))
LDFW9:Keybind({
Title=(_jn[8][35]),
Desc=(_jn[8][36]),
Value=(_jn[8][37]),
Callback=function(_X5Mq5)
_atC:Toggle()
end,
})
if _jn[6](_jn[10][1])~=2028775025 then error(0x8557) end
LDFW9:Section({Title=(_jn[8][38])})
LDFW9:Slider({
Title=(_jn[8][39]),
Value={Min=(0x1ea-0x1ea),Max=(0x87-0x55),Default=(0x5*0x3+0x0)},
Callback=function(_uzgn)NnK1=_uzgn end
})
if(((2649*2872+2)%27)>=0x1b)then end
LDFW9:Toggle({
Title=(_jn[8][40]),
Callback=function(CELu7)FuKTD=CELu7 end
})
if(((729*2697+2)%51)==0xb)then end
LDFW9:Section({Title=(_jn[8][41])})
if(((964*296+6)%70)==0x22)then end
LDFW9:Toggle({
Title=(_jn[8][42]),
Callback=function(_G3NUX)
if _G3NUX then
yYBwi=ZZzbS.Stepped:Connect(function()
if _YCq.Character then
for _R7jS,meJJe in pairs(_YCq.Character:GetDescendants())do
if meJJe:IsA((_jn[8][43]))then meJJe.CanCollide=((not(0x0==0x0)))end
end
end
end)
elseif yYBwi then
yYBwi:Disconnect()
yYBwi=nil
end
end
})
LDFW9:Section({Title=(_jn[8][44])})
if(((2951*549+4)%17)==0x10)then end
LDFW9:Button({
Title=(_jn[8][45]),
Callback=function()
local qMwKl=M2em:FindFirstChild((_jn[8][46]))and M2em.MAPS[(_jn[8][47])]:FindFirstChild((_jn[8][48]))
if qMwKl and _YCq.Character then
local gzM=qMwKl:GetChildren()
if#gzM>(0x0-0x0)and gzM[((1+0xcf)-0xcf)]:FindFirstChild((_jn[8][49]))then
_YCq.Character:MoveTo(gzM[(0x25-0x24)].PrimaryPart.Position)
end
end
end
})
LDFW9:Button({
Title=(_jn[8][50]),
Callback=function()
local _wnOp=M2em:FindFirstChild((_jn[8][51]))and M2em.MAPS[(_jn[8][52])]:FindFirstChild((_jn[8][53]))
if _wnOp and _YCq.Character then
local nh3FZ=_wnOp:GetChildren()
if#nh3FZ>(0x3e-0x3e)and nh3FZ[((1+0x1ae)-0x1ae)]:FindFirstChild((_jn[8][54]))then
_YCq.Character:MoveTo(nh3FZ[(0x35a-0x359)].PrimaryPart.Position)
end
end
end
})
if(((616*1452+3)%95)==0x2b)then end
LDFW9:Button({
Title=(_jn[8][55]),
Callback=function()
for _RdKD,Qfo in pairs(M2em:GetDescendants())do
if Qfo.Name==(_jn[8][56])and _YCq.Character then
_YCq.Character:MoveTo(Qfo.Position)
break
end
end
end
})
if(((347*2461+5)%11)>=0xb)then end
_NjIo:Section({Title=(_jn[8][57])})
if _jn[6](_jn[10][2])~=2889627096 then error(0x1c3e) end
_NjIo:Toggle({
Title=(_jn[8][58]),
Callback=function(BgDRn)
if BgDRn then
_uVDe={
Brightness=JhSwN.Brightness,
FogEnd=JhSwN.FogEnd,
ClockTime=JhSwN.ClockTime,
Ambient=JhSwN.Ambient
}
JhSwN.Brightness=(0x36e-0x36b)
JhSwN.ClockTime=(0x4*0x2+0x6)
JhSwN.FogEnd=(0x2932e0-0x27ac40)
JhSwN.GlobalShadows=(((0x1-0x1)==0x2))
JhSwN.Ambient=Color3.new((0x162-0x161),(0x27a-0x279),(0x245-0x244))
elseif _uVDe.Brightness then
JhSwN.Brightness=_uVDe.Brightness
JhSwN.FogEnd=_uVDe.FogEnd
JhSwN.ClockTime=_uVDe.ClockTime
JhSwN.Ambient=_uVDe.Ambient
end
end
})
if(((723*3505+2)%41)==0xe)then end
_NjIo:Toggle({
Title=(_jn[8][59]),
Callback=function(_pioTk)_G.RemoveFog=_pioTk end
})
_NjIo:Section({Title=(_jn[8][60])})
if(((907*4072+4)%16)==0xb)then end
local function peRr(ytB,ejp,ZyKFY)
if not ytB then return end
if not ytB:FindFirstChild((_jn[8][61]))then
local m6a=Instance.new((_jn[8][62]),ytB)
m6a.FillColor=ejp
if(((3923*2341+6)%13)==0x0)then end
m6a.FillTransparency=(0.6+0x0)
m6a.OutlineTransparency=(0xd7-0xd7)
end
end
_NjIo:Toggle({
Title=(_jn[8][63]),
Callback=function(_QBBil)_G.ESPSurvivor=_QBBil end
})
_NjIo:Toggle({
Title=(_jn[8][64]),
Callback=function(eVva)_G.ESPKiller=eVva end
})
_NjIo:Toggle({
Title=(_jn[8][65]),
Callback=function(hAHn)_G.ESPGen=hAHn end
})
_NjIo:Toggle({
Title=(_jn[8][66]),
Callback=function(R2Cxd)_G.ESPFuse=R2Cxd end
})
if _jn[6](_jn[10][3])~=1624954769 then error(0x1bfb) end
_NjIo:Toggle({
Title=(_jn[8][67]),
Callback=function(NL2bc)_G.ESPDoor=NL2bc end
})
if(((220*2222+5)%76)>=0x4c)then end
_NjIo:Section({Title=(_jn[8][68])})
if(((3777*1136+6)%47)==0xc)then end
_NjIo:Toggle({
Title=(_jn[8][69]),
Callback=function(bzqFd)
if bzqFd then
_pijUO=ZZzbS.RenderStepped:Connect(function()
if _YCq.PlayerGui:FindFirstChild((_jn[8][70]))then
pcall(function()
_YCq.PlayerGui.Gen.GeneratorMain.Event:FireServer((((2-1)==0x1)))
end)
end
end)
elseif _pijUO then
_pijUO:Disconnect()
_pijUO=nil
end
end
})
_NjIo:Toggle({
Title=(_jn[8][71]),
Callback=function(u23)
if u23 then
_JA1=ZZzbS.RenderStepped:Connect(function()
local gfTd=_YCq.PlayerGui:FindFirstChild((_jn[8][72]))
if gfTd and gfTd:FindFirstChild((_jn[8][73]))then
gfTd.Container.Frame.Position=UDim2.new((0.5+0x0),(0x1e9-0x1e9),(0.5+0x1-0x1),(0x13c-0x13c))
end
end)
elseif _JA1 then
_JA1:Disconnect()
_JA1=nil
end
end
})
if(((2299*1851+5)%27)==0x11)then end
_NjIo:Toggle({
Title=(_jn[8][74]),
Callback=function(B8wvH)_G.AutoEscape=B8wvH end
})
if _jn[6](_jn[10][4])~=991925220 then error(0x1797) end
_NjIo:Toggle({
Title=(_jn[8][75]),
Callback=function(aRNV)_G.AutoParry=aRNV end
})
if(((2133*3204+2)%21)==0x0)then end
_NjIo:Section({Title=(_jn[8][76])})
if _jn[6](_jn[10][5])~=832116735 then error(0xb3a1) end
_NjIo:Toggle({
Title=(_jn[8][77]),
Callback=function(mM1q)s1wD=mM1q end
})
if _jn[6](_jn[10][6])~=199597671 then error(0xeaf2) end
_NjIo:Toggle({
Title=(_jn[8][78]),
Callback=function(tLO1)_Mr9=tLO1 end
})
if(((3704*235+2)%68)>=0x44)then end
_NjIo:Section({Title=(_jn[8][79])})
if(((1240*2624+4)%29)==0x7)then end
_NjIo:Toggle({
Title=(_jn[8][80]),
Callback=function(Xt3O)
local KDWwY=_YCq.Character and _YCq.Character:FindFirstChild((_jn[8][81]))
if not KDWwY then return end
if Xt3O then
QWxD=KDWwY.CFrame
KDWwY.CFrame=IaN.CFrame+Vector3.new(((0+0x10c)-0x10c),(0x5*0x1+0x0),(0xb-0xb))
elseif QWxD then
KDWwY.CFrame=QWxD
QWxD=nil
end
end
})
if(((685*3314+2)%95)==0x2a)then end
_NjIo:Slider({
Title=(_jn[8][82]),
Value={Min=(0x50-0x46),Max=(0x10*0x5+0x0),Default=((30+0x194)-0x194)},
Callback=function(bc1Y)sDVIx=bc1Y end
})
if(((3772*3545+5)%16)==0xa)then end
_NjIo:Toggle({
Title=(_jn[8][83]),
Callback=function(_CwQPe)_G.AntiDeath=_CwQPe end
})
_NjIo:Toggle({
Title=(_jn[8][84]),
Callback=function(YAE9z)
L66W=YAE9z
if not YAE9z and _YCq.Character then
_K33O.CameraSubject=_YCq.Character:FindFirstChildOfClass((_jn[8][85]))
end
end
})
if(((2146*733+4)%93)>=0x5d)then end
e3EQ8:Section({Title=(_jn[8][86])})
e3EQ8:Slider({
Title=(_jn[8][87]),
Value={Min=(0x2e-0x2d),Max=((30+0x125)-0x125),Default=(0x258-0x249)},
Callback=function(v1qH)PuQL=v1qH end
})
e3EQ8:Toggle({
Title=(_jn[8][88]),
Callback=function(dpqJ)qf2=dpqJ end
})
if _jn[6](_jn[10][1])~=2028775025 then error(0x8cbd) end
e3EQ8:Section({Title=(_jn[8][89])})
e3EQ8:Dropdown({
Title=(_jn[8][90]),
Values={(_jn[8][91]),(_jn[8][92])},
Value=(_jn[8][93]),
Callback=function(_KVv)sQIC=_KVv end
})
if(((860*47+5)%17)>=0x11)then end
e3EQ8:Input({
Title=(_jn[8][94]),
Placeholder=(_jn[8][95]),
Callback=function(KmVI3)xCZ=KmVI3 end
})
e3EQ8:Toggle({
Title=(_jn[8][96]),
Callback=function(XqD)_G.TeleportKill=XqD end
})
e3EQ8:Section({Title=(_jn[8][97])})
e3EQ8:Button({
Title=(_jn[8][98]),
Callback=function()
local VYmSG=M2em:FindFirstChild((_jn[8][99]))and M2em.MAPS[(_jn[8][100])]:FindFirstChild((_jn[8][101]))
if VYmSG then VYmSG:Destroy()end
end
})
if(((1303*910+2)%56)>=0x38)then end
e3EQ8:Button({
Title=(_jn[8][102]),
Callback=function()
for r1Ruv,FySi in pairs(M2em:GetDescendants())do
if FySi:IsA((_jn[8][103]))then FySi.CastShadow=((0x0==0x1))end
end
JhSwN.GlobalShadows=(((1+1)==0x1))
end
})
ZZzbS.Heartbeat:Connect(function()
local QGKvc=_YCq.Character
local H7AD=QGKvc and QGKvc:FindFirstChild((_jn[8][104]))
local E3xkf=QGKvc and QGKvc:FindFirstChildOfClass((_jn[8][105]))
if not QGKvc or not H7AD then return end
if FuKTD then
QGKvc:SetAttribute((_jn[8][106]),NnK1)
end
if _G.AutoParry and M2em:FindFirstChild((_jn[8][107]),(((0x1+0x0)==0x1)))then
local PXAW=M2em:FindFirstChild((_jn[8][108]),((0x0==0x0)))
if PXAW and(PXAW.CFrame.Position-H7AD.Position).Magnitude<=(0x13f-0x137)and _hbr then
_hbr=((0x0==0x1))
local w2kw=QGKvc:FindFirstChildOfClass((_jn[8][109]))
if w2kw then w2kw:Activate()end
task.delay((0.5+0x0),function()_hbr=((0x0==0x0))end)
end
end
if _G.AntiDeath and E3xkf and E3xkf.Health<sDVIx and not FSkj.teleported then
FSkj.teleported=(((2-1)==0x1))
FSkj.lastPos=H7AD.CFrame
H7AD.CFrame=IaN.CFrame+Vector3.new((0x0-0x0),(0x78-0x73),(0x0-0x0))
elseif _G.AntiDeath and E3xkf and E3xkf.Health>=(0x12*0x5+0xa)and FSkj.teleported then
H7AD.CFrame=FSkj.lastPos
FSkj.teleported=(((1+1)==0x1))
end
if _G.TeleportKill then
local gSAv=nil
if sQIC==(_jn[8][110])then
local _uH3g=math.huge
for _o7Iur,ILC in pairs(M2em.PLAYERS.ALIVE:GetChildren())do
if ILC~=QGKvc and ILC:FindFirstChild((_jn[8][111]))then
local _O03R=(H7AD.Position-ILC.HumanoidRootPart.Position).Magnitude
if _O03R<_uH3g then _uH3g=_O03R;gSAv=ILC end
end
end
else
gSAv=M2em.PLAYERS.ALIVE:FindFirstChild(xCZ)
end
if gSAv and gSAv:FindFirstChild((_jn[8][112]))then
H7AD.CFrame=gSAv.HumanoidRootPart.CFrame*CFrame.new((0x72-0x72),(0x0-0x0),(0x3*0x1+0x0))
end
end
if L66W then
local KkCC=M2em.PLAYERS:FindFirstChild((_jn[8][113]))
if KkCC and#KkCC:GetChildren()>(0x6-0x6)then
local _tYS=KkCC:GetChildren()[((1+0x30)-0x30)]
if _tYS:FindFirstChildOfClass((_jn[8][114]))then
_K33O.CameraSubject=_tYS:FindFirstChildOfClass((_jn[8][115]))
end
end
end
end)
M2em.DescendantAdded:Connect(function(wSWPq)
task.wait((0.1*1.0))
if wSWPq:IsA((_jn[8][116]))then
if s1wD then wSWPq.HoldDuration=((0+0x105)-0x105)end
if _Mr9 then wSWPq.MaxActivationDistance=((25+0x2a2)-0x2a2)end
end
if wSWPq:IsA((_jn[8][117]))and qf2 then
wSWPq.Size=Vector3.new(PuQL,PuQL,PuQL)
end
end)
