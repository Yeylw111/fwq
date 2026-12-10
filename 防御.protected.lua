--[[ This file is protected by ylw ]]
local _Go={}
_Go[1],_Go[2],_Go[3]=string.byte,string.char,table.concat
_Go[4]=(function()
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
_Go[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_Go[1](s,i))%0x100000000 end
return h%0x100000000
end
_Go[5]={}
do local t="bRXDGYfWcqtzAVes" for i=1,#t do _Go[5][_Go[1](t,i)]=i-1 end end
_Go[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_Go[2](_Go[4](_Go[5][_Go[1](s,i*2-1)]*16+_Go[5][_Go[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_Go[2]((_Go[5][_Go[1](s,i*2-1)]*16+_Go[5][_Go[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_Go[4](_Go[5][_Go[1](s,i*2-1)]*16+_Go[5][_Go[1](s,i*2)],(k*j)%256) o[j]=_Go[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_Go[2]((_Go[5][_Go[1](s,i*2-1)]*16+_Go[5][_Go[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_Go[2](_Go[4](_Go[5][_Go[1](s,i*2-1)]*16+_Go[5][_Go[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_Go[5][_Go[1](s,i*2-1)]*16+_Go[5][_Go[1](s,i*2)] o[j]=_Go[2]((255-((e-(k+j*9)%256))%256)) end
end
return _Go[3](o)
end
_Go[8]={((_Go[7]("qVWfWzfAYtbAfAWsXsbzbbttsfsW",(0xe8),1)) .. (_Go[7]("cRftWtWeYAGYXfXXDebYRqsbsGsb",(0xe8),1)) .. (_Go[7]("cRXAfAWDGGRqRtDYXGbfbbzYtbts",(0xe8),1)) .. (_Go[7]("VtXsXbfeGAYbDbWsDYbsRfebeXzR",(0xe8),1)) .. (_Go[7]("qcfDffWXbfYzXXDqDDGGbDsAeY",(0xe8),1))),((_Go[7]("DGebszsqcAebtD",(0x6b),1))),((_Go[7]("qXqqcccX",(0x72),5))),((_Go[7]("YqqWeDqYXVsz",(0xdd),3))),((_Go[7]("RsbAAAbzbWsAVA",(0x89),2))),((_Go[7]("VcAqzetWqWAzVRXGWsGAGfYWDqDzGcRbesebzYseVRzctXtAVqAGDDXbWfGbYWXAWsXsbzbbtzeDszAVAzetzt",(0xa3),1)) .. (_Go[7]("VYVAtetGAzqAqsfXWfbtYzYXXVDebDXAeGeXeVAqVctetszszWAGDYDfXtRqbDWtfcfqYsGGzftczbVzVftX",(0xa3),1))),((_Go[7]("WDYzGsXz",(0x1a),5))),((_Go[7]("VbAsAAAcADqzctcs",(0x33),2))),((_Go[7]("eqAXAGVReGAeAststctD",(0x54),5))),((_Go[7]("sYecVcVYAqzsAqqWqXqW",(0x3b),2))),((_Go[7]("tVqecbqVzAcAfbfbfefsfDfG",(0x76),5))),((_Go[7]("bWDVbARGYsVYsA",(0x3e),1))),((_Go[7]("YfYzXGYc",(0x36),3)) .. (_Go[7]("qXsAGfDV",(0x36),3)) .. (_Go[7]("zDGcDXGA",(0x36),3)) .. (_Go[7]("tfXqeWYc",(0x36),3)) .. (_Go[7]("sfVe",(0x36),3))),((_Go[7]("fRbqfqXsGDAYtY",(0x35),1))),((_Go[7]("cYqzzzcRfbtt",(0xba),2))),((_Go[7]("zGtVzAzYtetWWV",(0x53),2))),((_Go[7]("WcczseVtXYezAYbVtVtXsWqeAReX",(0xf6),2))),((_Go[7]("fYqGfDYfqqYGGWcR",(0xbb),4))),((_Go[7]("GWGDDADDXbRtse",(0xd4),2))),((_Go[7]("WDfzfsYXfRGVfb",(0xa8),6))),((_Go[7]("DDYRGYXYDXDtDqXWRARq",(0x1a),4))),((_Go[7]("sesXeYeWsR",(0x3b),6)) .. (_Go[7]("bDsqeRezeb",(0x3b),6)) .. (_Go[7]("bfeAefVcsb",(0x3b),6)) .. (_Go[7]("eWVA",(0x3b),6))),((_Go[7]("bAXAXGRVRGbcebbYbqsG",(0x3f),4))),((_Go[7]("zeXtAfVDfeAc",(0xfc),3))),((_Go[7]("efesbfeAcfReeWAstWsV",(0xf8),3))),((_Go[7]("ebVsAW",(0x5c),2))),((_Go[7]("eXszqtVzAVGGGq",(0xb4),1))),((_Go[7]("bebWezsWeXVcAR",(0x97),2))),((_Go[7]("fGYYGRGfDtXzDY",(0xbc),2))),((_Go[7]("cXcRfq",(0xfe),2))),((_Go[7]("WXWcqzYXfDcfRsGsWRGWDqYA",(0x75),2))),((_Go[7]("cstRcRqsctWc",(0xbd),1))),((_Go[7]("AAAYqeAAVAVeVeAAVYAq",(0x73),4))),((_Go[7]("WzWzfffAfbYXDfsARWRX",(0xc7),2))),((_Go[7]("XqRVbsbWbcRcDseeVqVcVtAVzYAV",(0x18),6))),((_Go[7]("GqWtff",(0xf),1))),((_Go[7]("qfqXqbccWWYWXbfcfffbXY",(0xdd),2))),((_Go[7]("XXbebWeAsD",(0x2d),4))),((_Go[7]("eAXeARbDWGqYDADtAVtecbzXcf",(0x52),3))),((_Go[7]("DeDeDXXYXXst",(0xaf),2))),((_Go[7]("qXAbtqtAtsqstRtR",(0xab),4)) .. (_Go[7]("WbqetezbzbqetWqz",(0xab),4))),((_Go[7]("XcteGVGz",(0x9f),3))),((_Go[7]("WXYtYeXqDqRfbWYAVtVzeG",(0x14),1))),((_Go[7]("DVGWGbGAGXGb",(0x14),4))),((_Go[7]("GszYfVRDWzGbAtDtDfqAsYRzcDWcsD",(0xc7),3))),((_Go[7]("ezsXcWebeV",(0x99),1))),((_Go[7]("cWeezGAtXcbbXzWXbADYcA",(0xb9),3))),((_Go[7]("VsVWVYtqtDqX",(0xdf),6))),((_Go[7]("cYzDtYtbqsqsqYGbfefDYc",(0xb8),4))),((_Go[7]("sscYsq",(0xa2),1))),((_Go[7]("WGfGfRYYfDcAXsDYXcRXRbXD",(0x6e),6))),((_Go[7]("fefcffDsGb",(0x79),6))),((_Go[7]("YAsttztcYz",(0x9f),3)) .. (_Go[7]("qVbtGzfcec",(0x9f),3)) .. (_Go[7]("cVqtecDAVc",(0x9f),3)) .. (_Go[7]("stfcqc",(0x9f),3))),((_Go[7]("qbWXfq",(0xb8),4))),((_Go[7]("qXDfWtVeYRtXGtzseXGfXteseR",(0xd4),3))),((_Go[7]("eDtbDzec",(0x3c),3))),((_Go[7]("WAYsXfXfbfRGYVVcseAXVVVz",(0x22),1))),((_Go[7]("eXDRXf",(0x32),3))),((_Go[7]("RAXbbAbtsAbeDcVfVbVAAseD",(0x23),6))),((_Go[7]("feccqGcsWVcWcX",(0xcf),4))),((_Go[7]("AWVsVfVG",(0x7c),4))),((_Go[7]("eesAAtbz",(0x4e),3))),((_Go[7]("WXWYfcWb",(0xbc),6))),((_Go[7]("bfAtzezR",(0xf4),3))),((_Go[7]("VAAqAfte",(0x53),2))),((_Go[7]("sRAXVtzRzbqbtWqYfeWeGsYqYtXXXD",(0x94),1))),((_Go[7]("qqzVzbzXzRcqcGceqV",(0x67),5))),((_Go[7]("DXRsRWRXbebDszsfAesRVVetAzAstA",(0x55),2))),((_Go[7]("zDRbfAzc",(0xbd),3))),((_Go[7]("sRDRteAszAfVftVtsqAz",(0xdf),3))),((_Go[7]("zfzDzDtXqeqtqDWWfeqc",(0xd1),6))),((_Go[7]("GsDADqbs",(0xc6),2))),((_Go[7]("ezseeWADVfVzAeVt",(0x4b),5)) .. (_Go[7]("sbsctYcVctqeqzqc",(0x4b),5)) .. (_Go[7]("tqtqtzqbqYqtqt",(0x4b),5))),((_Go[7]("cVcDqXfV",(0xcc),1))),((_Go[7]("tGzbtWte",(0xab),4))),((_Go[7]("fYWRfcfs",(0xea),4))),((_Go[7]("AYszAtVY",(0x84),1))),((_Go[7]("bWXsXXRRRqRYbtbb",(0x3c),4))),((_Go[7]("DRfRYqeWqDqebWRXfRtfeYeVqbbcXf",(0xcc),1))),((_Go[7]("RtzGVXbtzAqVsAzVAceAzVtq",(0xc9),4))),((_Go[7]("XAXbDtXzXcDfbbbVRY",(0x26),5))),((_Go[7]("bsbsbWecscsV",(0x50),1)) .. (_Go[7]("DAReRXebAXet",(0x50),1)) .. (_Go[7]("DXRcRfeDsG",(0x50),1))),((_Go[7]("VcVbzAAqtttecz",(0x34),2))),((_Go[7]("GefRYsYDYfGeDtDWDG",(0x4),4))),((_Go[7]("zYqRfAfRfsGVWbDGXtDXRV",(0xda),1))),((_Go[7]("cscWVs",(0xe8),3))),((_Go[7]("bWXXYXXDRAGbsRVGXcVVeWRG",(0x27),2))),((_Go[7]("tWGADcbR",(0x75),3))),((_Go[7]("AsebscAAVt",(0x75),1))),((_Go[7]("cqzRtGqDqzqWcAcX",(0xba),4))),((_Go[7]("eceRbGARtzsbzeqqVAcRfcAWWeYWzX",(0xc5),2))),((_Go[7]("qqqDcfqt",(0xda),6))),((_Go[7]("DXARfARq",(0x9d),3))),((_Go[7]("zGcRGWtGWcXAWAGGRDGsGVsD",(0xd4),6))),((_Go[7]("tbVesczcVWAWzAebVs",(0xa2),5)) .. (_Go[7]("tXAssezWsqARzAVDsA",(0xa2),5))),((_Go[7]("YsGtGfDeXXDAXqXRRAse",(0xa5),2))),((_Go[7]("fbWXfzfWfeGcYcYGGAYY",(0xed),4))),((_Go[7]("GsRtYGDGfXYXRbzcztsWqDcb",(0x9d),1))),((_Go[7]("cbfAbqXVReeAXDbYVR",(0xb1),6)) .. (_Go[7]("GVfRbfDbGfeeRebWVX",(0xb1),6))),((_Go[7]("AGWGbAYsYbfYsfXzVttVfDRD",(0x6d),3))),((_Go[7]("zRfDWXGG",(0xec),1))),((_Go[7]("YWbsbRGcbRVtDtsXAtXzsYAf",(0x89),4))),((_Go[7]("tzzebbzAqXeA",(0xfd),2))),((_Go[7]("AWqfcstseVsXqYAWXA",(0x15),1))),((_Go[7]("GbXzWeXtWeYVzXGeYc",(0x99),1))),((_Go[7]("AGcRYRtDqWDfzAztzt",(0xf8),6))),((_Go[7]("YVYqGG",(0xf8),2))),((_Go[7]("AVAqzG",(0x68),2))),((_Go[7]("qAWsWf",(0xec),1))),((_Go[7]("Rbbzbz",(0xa9),5)))}
_Go[9]=function(mVu,_Tn,...)
local kO={}
local b0V=0
local _aJ={...}
local cW=1
while cW<=#mVu do
local _Sgn=mVu[cW]
if _Sgn==12 then cW=cW+1 b0V=b0V+1 kO[b0V]=_Tn[mVu[cW]]
elseif _Sgn==16 then cW=cW+1 b0V=b0V+1 kO[b0V]=_aJ[mVu[cW]]
elseif _Sgn==13 then b0V=b0V-1 kO[b0V]=kO[b0V]+kO[b0V+1]
elseif _Sgn==6 then b0V=b0V-1 kO[b0V]=kO[b0V]-kO[b0V+1]
elseif _Sgn==19 then b0V=b0V-1 kO[b0V]=kO[b0V]*kO[b0V+1]
elseif _Sgn==7 then b0V=b0V-1 kO[b0V]=kO[b0V]/kO[b0V+1]
elseif _Sgn==17 then b0V=b0V-1 kO[b0V]=kO[b0V]%kO[b0V+1]
elseif _Sgn==11 then b0V=b0V-1 kO[b0V]=kO[b0V]//kO[b0V+1]
elseif _Sgn==15 then b0V=b0V-1 kO[b0V]=kO[b0V]^kO[b0V+1]
elseif _Sgn==18 then b0V=b0V-1 kO[b0V]=kO[b0V]..kO[b0V+1]
elseif _Sgn==1 then b0V=b0V-1 kO[b0V]=kO[b0V]==kO[b0V+1]
elseif _Sgn==4 then b0V=b0V-1 kO[b0V]=kO[b0V]~=kO[b0V+1]
elseif _Sgn==9 then b0V=b0V-1 kO[b0V]=kO[b0V]<kO[b0V+1]
elseif _Sgn==5 then b0V=b0V-1 kO[b0V]=kO[b0V]<=kO[b0V+1]
elseif _Sgn==10 then b0V=b0V-1 kO[b0V]=kO[b0V]>kO[b0V+1]
elseif _Sgn==14 then b0V=b0V-1 kO[b0V]=kO[b0V]>=kO[b0V+1]
elseif _Sgn==3 then kO[b0V]=-kO[b0V]
elseif _Sgn==8 then kO[b0V]=not kO[b0V]
elseif _Sgn==2 then kO[b0V]=#kO[b0V]
end
cW=cW+1
end
return kO[b0V]
end
do
local ok3,b=pcall(function() return _Go[1]("A",1)==65 and _Go[2](66)=="B" and _Go[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xa504) end
end
_Go[10]={"03aa6d50a133a61aeb7a63d","90ebad80271067226f","3e24127b9c8e424cdd62","8dbac8ee8db29"}
if _Go[6](_Go[10][1])~=2828610987 or _Go[6](_Go[10][2])~=2329440964 or _Go[6](_Go[10][3])~=957342216 or _Go[6](_Go[10][4])~=102991909 then error(0xc692) end
_Go[11]=loadstring or load
local xXz3=(_Go[11])(game:HttpGet((_Go[8][1])))()
local _UMSv=xXz3:CreateWindow({
Title=(_Go[8][2]),
Icon=(_Go[8][3]),
Author=(_Go[8][4]),
Folder=(_Go[8][5]),
Background=(_Go[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x1e*0x13+0xa),(0x25*0xc+0x10)),
Transparency=(0.0*1.0),
Theme=(_Go[8][7]),
SideBarWidth=(0x322-0x25a),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local wXb44=_UMSv.UIElements.Main
if wXb44 then
local vbx9S=Instance.new((_Go[8][8]))
if(((1742*4077+6)%42)>=0x2a)then end
vbx9S.Name=(_Go[8][9])
if(((2481*2140+2)%16)>=0x10)then end
vbx9S.Thickness=(1.5+0x0)
if(((952*1020+2)%19)>=0x13)then end
vbx9S.Color=Color3.fromRGB(((60+0x37b)-0x37b),(0x1a*0x2+0x62),(0x206-0x107))
vbx9S.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local bxX1s=Instance.new((_Go[8][10]))
bxX1s.Name=(_Go[8][11])
bxX1s.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x29f-0x29f),Color3.fromRGB((0xf4-0x2c),(0x257-0x16c),((255+0x226)-0x226))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x173-0xfb),(0xe1a-0xd5c),(0x1ee1-0x1de2))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x488-0x460),(0x40*0x2+0x2),(0x16e9-0x15ea))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x188-0x174),(0x7*0x2+0x38),(0x20*0x6+0x8))),
ColorSequenceKeypoint.new((0xf-0xe),Color3.fromRGB((0x3*0x2+0x2),(0x280-0x26c),(0x2*0x1e+0x0)))
})
if(((3521*2319+5)%28)>=0x1c)then end
bxX1s.Enabled=((not(0x1==0x0)))
bxX1s.Offset=Vector2.new((0x244-0x244),(0x323-0x323))
if _Go[6](_Go[10][1])~=2828610987 then error(0xa0de) end
vbx9S.Parent=wXb44
if(((657*2592+5)%32)==0x2)then end
bxX1s.Parent=vbx9S
task.spawn(function()
local UGY=(0x2c6-0x29e)
while wXb44 and wXb44.Parent do
task.wait((0.01*1.0))
bxX1s.Rotation=(bxX1s.Rotation+UGY*(0.1*1.0))%((360+0x302)-0x302)
end
end)
end
_UMSv:EditOpenButton({
Title=(_Go[8][12]),
Icon="",
CornerRadius=UDim.new((0x98-0x98),(0x6*0x2+0x4)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2af-0x2af),Color3.fromRGB((0x320-0x258),(0x23*0x6+0x19),(0x3ed-0x2ee))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0xa32-0x9d8),(0x12*0x2+0x86),(0x389-0x28a))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x14*0x1+0xa),(0x1054-0xfe6),(0x446-0x347))),
ColorSequenceKeypoint.new((0x19c-0x19b),Color3.fromRGB((0x184-0x17a),(0x8*0x2+0xe),(0x111-0xc1)))
}),
Draggable=((1<2)),
})
_UMSv:Tag({
Title=(_Go[8][13]),
Color=Color3.fromHex((_Go[8][14]))
})
_UMSv:Tag({
Title=(_Go[8][15]),
Color=Color3.fromHex((_Go[8][16]))
})
_UMSv:Tag({
Title=(_Go[8][17])..os.date((_Go[8][18])),
Color=Color3.fromHex((_Go[8][19]))
})
if _Go[6](_Go[10][2])~=2329440964 then error(0xee40) end
local _lDAJ=game:GetService((_Go[8][20]))
local GLi=game:GetService((_Go[8][21]))
local UoXp=game:GetService((_Go[8][22]))
local _GaV=_lDAJ.LocalPlayer
if(((75*427+5)%16)==0xf)then end
local _Y8Q=((1<2))
local _p0o=(0x78-0x75)
local _V8HJ=(_Go[8][23])
local _OhAr=((not(0x0==0x0)))
if(((3430*499+5)%48)>=0x30)then end
local _YT7iz=((150+0x33b)-0x33b)
if(((3760*1677+3)%66)==0x2a)then end
local _yy2wu=Drawing.new((_Go[8][24]))
_yy2wu.Transparency=(0x12-0x11)
if(((833*948+4)%61)>=0x3d)then end
_yy2wu.Thickness=(0x47-0x46)
_yy2wu.Color=Color3.fromRGB(((255+0xe5)-0xe5),(0x4fb-0x3fc),(0x7f8-0x6f9))
if _Go[6](_Go[10][3])~=957342216 then error(0x5218) end
_yy2wu.Filled=(((1+1)==0x1))
if _Go[6](_Go[10][4])~=102991909 then error(0xe073) end
_yy2wu.Visible=((2<1))
local tpiPE={
[(_Go[8][25])]={type=(_Go[8][26]),color1=Color3.fromHex((_Go[8][27])),color2=Color3.fromHex((_Go[8][28]))}
}
if _Go[6](_Go[10][1])~=2828610987 then error(0x9c51) end
local lzhUb={}
for u3YOu,_XvF in pairs(tpiPE)do
table.insert(lzhUb,u3YOu)
end
if _Go[6](_Go[10][2])~=2329440964 then error(0xbc5c) end
table.sort(lzhUb)
if _Go[6](_Go[10][3])~=957342216 then error(0xe5db) end
local function _t4wH2(_YdGQ,_jVn5S)
local _Im2=tpiPE[_YdGQ]
if _Im2.type==(_Go[8][29])then
local Lkc=(_Go[9])({16,1,12,1,19,12,2,17},{(0.5+0x0),(0x37c-0x37b)},_jVn5S)
return Color3.fromHSV(Lkc,(0x1a2-0x1a1),(0x12a-0x129))
elseif _Im2.type==(_Go[8][30])then
local i0rk=(math.sin(_jVn5S*(0xf5-0xf3))+(0x350-0x34f))/(0x1e1-0x1df)
return _Im2.color1:Lerp(_Im2.color2,i0rk)
end
return Color3.new((0x1a-0x19),(0x11-0x10),(0x37-0x36))
end
if _Go[6](_Go[10][4])~=102991909 then error(0x2b27) end
local yo8R=(_Go[8][31])
if(((3094*507+6)%39)==0x16)then end
local kPT=UoXp:WaitForChild((_Go[8][32])):WaitForChild(yo8R,(0xbe-0xb4))
if _Go[6](_Go[10][1])~=2828610987 then error(0x8db9) end
local wYOq={
{Name=(_Go[8][33]),WeaponName=(_Go[8][34]),Normal=Vector3.new((0.9340000152587891*1.0),-(0.289000004529953+0x0),-(0.20800000429153442+0x0)),hS=(2.4494898319244385+0x1-0x1),Arg3=(0x23e-0x23d),Arg4=(((0x1-0x1)==0x2))},
{Name=(_Go[8][35]),WeaponName=(_Go[8][36]),Normal=Vector3.new((0.871999979019165*1.0),(0.47099998593330383*1.0),-(0.1379999965429306*1.0)),hS=(2.4494898319244385+0x0),Arg3=((1+0x375)-0x375),Arg4=(((0x1-0x1)==0x2))},
{Name=(_Go[8][37]),WeaponName=(_Go[8][38]),Normal=Vector3.new((0.8489999771118164+0x0),(0.19699999690055847*1.0),(0.49000000953674316+0x0)),hS=(2.4494898319244385*1.0),Arg3=((1+0x8f)-0x8f),Arg4=(((0x1-0x1)==0x2))},
{Name=(_Go[8][39]),WeaponName=(_Go[8][40]),Normal=Vector3.new((0.8669999837875366+0x1-0x1),-(0.029999999329447746+0x0),(0.49799999594688416+0x1-0x1)),hS=(0x2*0x1+0x1),Arg3=(0x1fb-0x1fa),Arg4=((not(0x0==0x0)))},
{Name=(_Go[8][41]),WeaponName=(_Go[8][42]),Normal=Vector3.new(-(0.847000002861023+0x0),(0.10000000149011612+0x0),-(0.5220000147819519+0x1-0x1)),hS=(0x3*0x1+0x0),Arg3=(0x239-0x238),Arg4=((not(0x1==0x0)))},
{Name=(_Go[8][43]),WeaponName=(_Go[8][44]),Normal=Vector3.new(-(0.6850000023841858+0x1-0x1),-(0.13199999928474426+0x1-0x1),(0.7170000076293945*1.0)),hS=((3+0x2bd)-0x2bd),Arg3=(0x2e8-0x2e7),Arg4=((not(0x0==0x0)))},
{Name=(_Go[8][45]),WeaponName=(_Go[8][46]),Normal=Vector3.new((0.8970000147819519+0x1-0x1),(0.05400000140070915+0x1-0x1),-(0.4399999976158142+0x1-0x1)),hS=(2.4494898319244385+0x0),Arg3=(0x279-0x278),Arg4=(((1+1)==0x1))},
{Name=(_Go[8][47]),WeaponName=(_Go[8][48]),Normal=Vector3.new((0.4230000078678131+0x0),-(0.6269999742507935+0x0),-(0.6539999842643738*1.0)),hS=(2.4494898319244385+0x0),Arg3=((0x0==0x1)),Arg4=(((2-1)==0x1))},
{Name=(_Go[8][49]),WeaponName=(_Go[8][50]),Normal=Vector3.new((0.10499999672174454*1.0),-(0.11400000005960464*1.0),-(0.9879999756813049+0x0)),hS=(0xf-0xc),Arg3=((1+0x14b)-0x14b),Arg4=((not(0x0==0x0)))},
{Name=(_Go[8][51]),WeaponName=(_Go[8][52]),Normal=Vector3.new((0.8040000200271606*1.0),(0.5120000243186951+0x1-0x1),(0.30300000309944153+0x1-0x1)),hS=(0x2*0x1+0x1),Arg3=(0x2f6-0x2f5),Arg4=((2<1))},
{Name=(_Go[8][53]),WeaponName=(_Go[8][54]),Normal=Vector3.new(-(0.9660000205039978*1.0),-(0.2529999911785126+0x0),(0.061000000685453415+0x1-0x1)),hS=(2.4494898319244385*1.0),Arg3=(0x20-0x1f),Arg4=((0x0==0x0))},
{Name=(_Go[8][55]),WeaponName=(_Go[8][56]),Normal=Vector3.new((0.3529999852180481+0x0),-(0.1459999978542328*1.0),(0.9240000247955322+0x1-0x1)),hS=(0xb2-0xaf),Arg3=(0x20c-0x20b),Arg4=((not(0x0==0x0)))},
{Name=(_Go[8][57]),WeaponName=(_Go[8][58]),Normal=Vector3.new(-(0.5199999809265137+0x1-0x1),(0.007000000216066837+0x0),-(0.8539999723434448+0x0)),hS=(0xed-0xea),Arg3=((1+0x80)-0x80),Arg4=(((0x1-0x1)==0x2)),Noscope=((not(0x1==0x0)))},
{Name=(_Go[8][59]),WeaponName=(_Go[8][60]),Normal=Vector3.new(-(0.32100000977516174+0x1-0x1),-(0.009999999776482582+0x0),(0.9470000267028809+0x1-0x1)),hS=(0x1f4-0x1f1),Arg3=(0x2a8-0x2a7),Arg4=(((0x1-0x1)==0x2))}
}
if _Go[6](_Go[10][2])~=2329440964 then error(0x3032) end
local W9xvH={}
for kBj,Aem in ipairs(wYOq)do
table.insert(W9xvH,Aem.Name)
end
local ew7=wYOq[(0x25e-0x25d)]
if(((452*2951+2)%32)==0x8)then end
local w489T=(_Go[8][61])
local _KYT=((not(0x0==0x0)))
local RHff=((0x0==0x1))
local OiKDL=(((2-1)==0x1))
if(((3788*1649+6)%58)==0x1e)then end
local SK0p=(0.2+0x0)
local _gUxAe=(((1+1)==0x1))
if(((1446*22+3)%84)>=0x54)then end
local function Bp3(TKB)
if not RHff then return(((0x1-0x1)==0x2))end
if TKB==_GaV then return((1<2))end
local AjH=((not(0x0==0x0)))
pcall(function()if _GaV.Team and TKB.Team and _GaV.Team==TKB.Team then AjH=((not(0x1==0x0)))end end)
if(((1677*1009+3)%23)==0x6)then end
if not AjH then
pcall(function()if _GaV:GetAttribute((_Go[8][62]))and TKB:GetAttribute((_Go[8][63]))and _GaV:GetAttribute((_Go[8][64]))==TKB:GetAttribute((_Go[8][65]))then AjH=(((2-1)==0x1))end end)
end
return AjH
end
local function WN3q(Dsf6Q)
if _Go[6](_Go[10][3])~=957342216 then error(0xc612) end
_gUxAe=(_Go[9])({16,1,12,1,4},{nil},Dsf6Q)and Dsf6Q or _gUxAe
if(((3420*760+1)%38)==0x9)then end
for _YCVD,pLj6 in ipairs(_lDAJ:GetPlayers())do
if pLj6==_GaV or not pLj6.Character then continue end
local blMx=pLj6.Character:FindFirstChild((_Go[8][66]))
if(((1936*1328+5)%87)==0x12)then end
if _gUxAe and not Bp3(pLj6)then
if not blMx then
blMx=Instance.new((_Go[8][67]))
if(((416*1637+5)%32)==0xb)then end
blMx.Name=(_Go[8][68])
blMx.FillColor=Color3.fromRGB(((255+0x30f)-0x30f),(0x7*0x24+0x3),(0x24*0x7+0x3))
blMx.OutlineColor=Color3.fromRGB((0x62*0x2+0x3b),((255+0x25f)-0x25f),((255+0x57)-0x57))
if _Go[6](_Go[10][4])~=102991909 then error(0xb3a4) end
blMx.FillTransparency=(0.5+0x0)
blMx.Parent=pLj6.Character
end
blMx.Enabled=((0x0==0x0))
else
if blMx then blMx.Enabled=(((1+1)==0x1))end
end
end
end
local function _qUo(_Iazm,zRr)
if(((1146*861+5)%53)==0x16)then end
if not OiKDL then return end
local _w8kb=Instance.new((_Go[8][69]))
if(((625*1924+4)%63)==0x36)then end
_w8kb.Parent=workspace
_w8kb.Anchored=((not(0x1==0x0)))
_w8kb.CanCollide=((0x0==0x1))
_w8kb.Transparency=(0x1d2-0x1d1)
if _Go[6](_Go[10][1])~=2828610987 then error(0x3504) end
_w8kb.Size=Vector3.new((0.1*1.0),(0.1+0x0),(0.1+0x1-0x1))
if _Go[6](_Go[10][2])~=2329440964 then error(0xfeac) end
_w8kb.Position=_Iazm
if _Go[6](_Go[10][3])~=957342216 then error(0x9ac2) end
local BP1=Instance.new((_Go[8][70]),_w8kb)
local zW1y=Instance.new((_Go[8][71]),_w8kb)
zW1y.WorldPosition=zRr
local wb2F=Instance.new((_Go[8][72]),_w8kb)
if(((1868*992+5)%47)>=0x2f)then end
wb2F.Attachment0=BP1
if(((1979*3863+2)%47)>=0x2f)then end
wb2F.Attachment1=zW1y
wb2F.Texture=(_Go[8][73])
wb2F.Width0=(0.08+0x1-0x1)
if(((919*3870+6)%60)==0x37)then end
wb2F.Width1=(0.08+0x1-0x1)
wb2F.LightEmission=(0x8-0x7)
wb2F.FaceCamera=((not(0x1==0x0)))
wb2F.Color=ColorSequence.new(Color3.fromRGB(((255+0x195)-0x195),(0x11*0xf+0x0),(0x20df-0x1fe0)))
if(((3842*581+4)%21)==0x7)then end
wb2F.Transparency=NumberSequence.new((0.3+0x1-0x1))
task.delay(SK0p,function()
_w8kb:Destroy()
end)
end
local function kyH(_gHt)
local _AzO=workspace.CurrentCamera
if _Go[6](_Go[10][4])~=102991909 then error(0x2ead) end
local _jikiU=_AzO.CFrame.Position
local dYBC=_gHt.Position-_jikiU
if(((3699*1474+1)%49)==0x1e)then end
local uId7=RaycastParams.new()
uId7.FilterDescendantsInstances={_GaV.Character,workspace.CurrentCamera}
uId7.FilterType=Enum.RaycastFilterType.Exclude
if _Go[6](_Go[10][1])~=2828610987 then error(0x4b5f) end
local _I6eL=workspace:Raycast(_jikiU,dYBC,uId7)
if _I6eL then
return _I6eL.Instance:IsDescendantOf(_gHt.Parent)
end
if _Go[6](_Go[10][2])~=2329440964 then error(0x548c) end
return(((2-1)==0x1))
end
local _fnN53=((0x0==0x1))
local function _h7I()
local ahsD=nil
if _Go[6](_Go[10][3])~=957342216 then error(0x1862) end
local _XulM=math.huge
local RnU=_GaV.Character
if not RnU or not RnU.PrimaryPart then return nil end
local RQTgq=workspace.CurrentCamera
if _Go[6](_Go[10][4])~=102991909 then error(0xb035) end
for P8a2d,JuJJm in ipairs(_lDAJ:GetPlayers())do
if JuJJm~=_GaV and JuJJm.Character then
local _eWZc0=(((0x1-0x1)==0x2))
if RHff then
local _tTEX=((not(0x0==0x0)))
if(((3606*1918+2)%54)>=0x36)then end
pcall(function()if _GaV.Team and JuJJm.Team and _GaV.Team==JuJJm.Team then _tTEX=((not(0x1==0x0)))end end)
if not _tTEX then
pcall(function()if _GaV:GetAttribute((_Go[8][74]))and JuJJm:GetAttribute((_Go[8][75]))and _GaV:GetAttribute((_Go[8][76]))==JuJJm:GetAttribute((_Go[8][77]))then _tTEX=((not(0x1==0x0)))end end)
end
if(((3666*3318+6)%97)==0xd)then end
if _tTEX then _eWZc0=((0x0==0x0))end
end
if _eWZc0 then continue end
local ytMG=JuJJm.Character:FindFirstChildOfClass((_Go[8][78]))
if _Go[6](_Go[10][1])~=2828610987 then error(0x927b) end
local GfSs=JuJJm.Character:FindFirstChild(w489T)
if ytMG and ytMG.Health>(0x2be-0x2be)and GfSs then
if _fnN53 and not kyH(GfSs)then continue end
local _laK,D7TE=RQTgq:WorldToViewportPoint(GfSs.Position)
local _C1v=(Vector2.new(_laK.X,_laK.Y)-Vector2.new(RQTgq.ViewportSize.X/(0x2c-0x2a),RQTgq.ViewportSize.Y/(0x2*0x1+0x0))).Magnitude
if _Go[6](_Go[10][2])~=2329440964 then error(0x7025) end
if D7TE and(not _OhAr or _C1v<=_YT7iz)then
local MfwD=(GfSs.Position-RnU.PrimaryPart.Position).Magnitude
if MfwD<_XulM then
_XulM=MfwD
ahsD={Char=JuJJm.Character,Part=GfSs}
end
end
end
end
end
if _Go[6](_Go[10][3])~=957342216 then error(0x60aa) end
return ahsD
end
if _Go[6](_Go[10][4])~=102991909 then error(0xcc8f) end
local function _OMg()
end
if _Go[6](_Go[10][1])~=2828610987 then error(0xdb74) end
local Br3h=((2<1))
if(((3113*1732+5)%21)==0x5)then end
local bL7UD=(0.1+0x0)
GLi.RenderStepped:Connect(function()
if Br3h then
local oeNn=_h7I()
if oeNn and oeNn.Part then
local _Zib=workspace.CurrentCamera
local g5YX=oeNn.Part.Position
local _sIN=CFrame.lookAt(_Zib.CFrame.Position,g5YX)
_Zib.CFrame=_Zib.CFrame:Lerp(_sIN,bL7UD)
end
end
end)
if(((3882*3472+4)%87)>=0x57)then end
local L9LDF={
Main=_UMSv:Section({Title=(_Go[8][79]),Opened=(((2-1)==0x1))})
}
local _abX={
Aimbot=L9LDF.Main:Tab({Title=(_Go[8][80]),Icon=(_Go[8][81])})
}
local hJ2C=game:GetService((_Go[8][82]))
local Ogi=game:GetService((_Go[8][83]))
if _Go[6](_Go[10][2])~=2329440964 then error(0x46d6) end
local rCn=Ogi.LocalPlayer
local _na2M=game:GetService((_Go[8][84]))
local i1AG8
for qlw4,_tYZ in pairs(hJ2C.Events:GetChildren())do
if _tYZ:IsA((_Go[8][85]))and _tYZ.Name:sub((0x23-0x22),(0x54-0x51))==(_Go[8][86])then
i1AG8=_tYZ
if(((1590*1871+1)%31)==0x18)then end
break
end
end
if not i1AG8 then warn((_Go[8][87]))return end
local _Ne6=hJ2C.Weapons[(_Go[8][88])]
if(((2802*1354+4)%11)==0x4)then end
local function _qMJ(_RTJUq,Oigm)
local pSFsV=Oigm.Position-_RTJUq
local _jLxQ=pSFsV.Magnitude
local pDVqk=RaycastParams.new()
pDVqk.FilterType=Enum.RaycastFilterType.Exclude
pDVqk.FilterDescendantsInstances={rCn.Character}
local xV0,_LjuT=_RTJUq,_jLxQ
if _Go[6](_Go[10][3])~=957342216 then error(0xf130) end
while _LjuT>((0+0x11a)-0x11a)do
local q1MHn=_na2M:Raycast(xV0,pSFsV.Unit*_LjuT,pDVqk)
if not q1MHn then return((1<2))end
local PvKzO=q1MHn.Instance:FindFirstAncestorOfClass((_Go[8][89]))
if _Go[6](_Go[10][4])~=102991909 then error(0x9cb8) end
if PvKzO and PvKzO:FindFirstChild((_Go[8][90]))then return PvKzO~=rCn.Character end
if(((1400*3171+2)%51)>=0x33)then end
xV0=q1MHn.Position+pSFsV.Unit*(0.05+0x1-0x1)
_LjuT=_jLxQ-(xV0-_RTJUq).Magnitude
end
if _Go[6](_Go[10][1])~=2828610987 then error(0x233a) end
return((2<1))
end
local dE6=(((1+1)==0x1))
if _Go[6](_Go[10][2])~=2329440964 then error(0xda43) end
local NPd8p=nil
_abX.Aimbot:Toggle({
Title=(_Go[8][91]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(IsQD)
if IsQD then
if dE6 then return end
dE6=((not(0x1==0x0)))
NPd8p=task.spawn(function()
while dE6 do
local TxAL=rCn.Character
if TxAL then
local y9n=TxAL:FindFirstChild((_Go[8][92]))
if y9n then
for _cziX,_iYrkm in pairs(_na2M.Players:GetChildren())do
if _iYrkm==TxAL then continue end
local SF20=_iYrkm:FindFirstChild((_Go[8][93]))
if SF20 then
if _qMJ(y9n.Position,SF20)then
local MFm9=(SF20.Position-y9n.Position).Unit
i1AG8:FireServer({
Normal=MFm9,
Hit=_iYrkm,
Position=SF20.Position,
Endposition=SF20.Position+MFm9*(0.3*1.0),
hS=(2.45*1.0),
Endnormal=(_Go[9])({16,1,3},{},MFm9)
},_Ne6,nil,((0x0==0x1)),nil,nil,nil,nil)
task.wait((0.03*1.0))
end
end
end
end
end
task.wait()
end
end)
else
dE6=((not(0x0==0x0)))
if NPd8p then
task.cancel(NPd8p)
NPd8p=nil
end
end
end
})
_abX.Aimbot:Toggle({
Title=(_Go[8][94]),
Value=(((1+1)==0x1)),
Callback=function(HiOpE)
RHff=HiOpE
WN3q()
end
})
if(((3473*1758+6)%85)==0x2b)then end
_abX.Aimbot:Keybind({
Title=(_Go[8][95]),
Desc=(_Go[8][96]),
Value=(_Go[8][97]),
Callback=function(HwDz)
_UMSv:Toggle()
end,
})
if _Go[6](_Go[10][3])~=957342216 then error(0x18ab) end
_abX.Aimbot:Toggle({
Title=(_Go[8][98]),
Value=((not(0x1==0x0))),
Callback=function(_TX2)
OiKDL=_TX2
end
})
_abX.Aimbot:Slider({
Title=(_Go[8][99]),
Value={Min=(0.05+0x1-0x1),Max=(0xc-0xb),Default=(0.2+0x0)},
Callback=function(_HzQEB)
SK0p=_HzQEB
end
})
if _Go[6](_Go[10][4])~=102991909 then error(0x61df) end
_abX.Aimbot:Input({
Title=(_Go[8][100]),
Value=(_Go[8][101]),
Callback=function(_Z7kb6)
if _Z7kb6~=""then
w489T=_Z7kb6
end
end
})
if _Go[6](_Go[10][1])~=2828610987 then error(0x8e72) end
_abX.Aimbot:Toggle({
Title=(_Go[8][102]),
Value=(((0x1-0x1)==0x2)),
Callback=function(sjD)
_fnN53=sjD
end
})
_abX.Aimbot:Toggle({
Title=(_Go[8][103]),
Value=((not(0x0==0x0))),
Callback=function(Boq)
Br3h=Boq
end
})
_abX.Aimbot:Slider({
Title=(_Go[8][104]),
Value={Min=(0.01+0x0),Max=(0xa-0x9),Default=(0.1*1.0)},
Callback=function(tP6yo)
bL7UD=tP6yo
end
})
if _Go[6](_Go[10][2])~=2329440964 then error(0x5ddf) end
_abX.Aimbot:Toggle({
Title=(_Go[8][105]),
Value=((2<1)),
Callback=function(_NmNu5)
_OhAr=_NmNu5
_yy2wu.Visible=_NmNu5
end
})
_abX.Aimbot:Slider({
Title=(_Go[8][106]),
Value={Min=(0x267-0x235),Max=(0xa9*0x2+0xa2),Default=(0x1f6-0x160)},
Callback=function(KKj)
_YT7iz=KKj
_yy2wu.Radius=KKj
end
})
GLi.RenderStepped:Connect(function()
if _OhAr then
_yy2wu.Position=Vector2.new(workspace.CurrentCamera.ViewportSize.X/(0x2*0x1+0x0),workspace.CurrentCamera.ViewportSize.Y/((2+0x20a)-0x20a))
end
end)
local _VBFe=_UMSv:Section({Title=(_Go[8][107]),Opened=(((0x1+0x0)==0x1))})
local XG1=_VBFe:Tab({Title=(_Go[8][108]),Icon=(_Go[8][109])})
XG1:Toggle({
Title=(_Go[8][110]),
Value=(((0x1-0x1)==0x2)),
Callback=function(dBc)
WN3q(dBc)
end
})
_lDAJ.PlayerAdded:Connect(function(whFu)
whFu.CharacterAdded:Connect(function()task.wait((0x15-0x14));WN3q()end)
end)
task.spawn(function()
while(((0x1+0x0)==0x1))do
task.wait((0x46-0x44))
if _gUxAe then WN3q()end
end
end)
