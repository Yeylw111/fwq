--[[ This file is protected by ylw ]]
local _Jvx={}
_Jvx[1],_Jvx[2],_Jvx[3]=string.byte,string.char,table.concat
_Jvx[4]=(function()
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
_Jvx[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_Jvx[1](s,i))%0x100000000 end
return h%0x100000000
end
_Jvx[5]={}
do local t="zWfbGtqcADXsYVRe" for i=1,#t do _Jvx[5][_Jvx[1](t,i)]=i-1 end end
_Jvx[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_Jvx[2](_Jvx[4](_Jvx[5][_Jvx[1](s,i*2-1)]*16+_Jvx[5][_Jvx[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_Jvx[2]((_Jvx[5][_Jvx[1](s,i*2-1)]*16+_Jvx[5][_Jvx[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_Jvx[4](_Jvx[5][_Jvx[1](s,i*2-1)]*16+_Jvx[5][_Jvx[1](s,i*2)],(k*j)%256) o[j]=_Jvx[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_Jvx[2]((_Jvx[5][_Jvx[1](s,i*2-1)]*16+_Jvx[5][_Jvx[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_Jvx[2](_Jvx[4](_Jvx[5][_Jvx[1](s,i*2-1)]*16+_Jvx[5][_Jvx[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_Jvx[5][_Jvx[1](s,i*2-1)]*16+_Jvx[5][_Jvx[1](s,i*2)] o[j]=_Jvx[2]((255-((e-(k+j*9)%256))%256)) end
end
return _Jvx[3](o)
end
_Jvx[8]={((_Jvx[7]("tRbcfGfVWDGVXssRRYYXYeRsstsqDADWcbcW",(0x29),1)) .. (_Jvx[7]("GbbzbtfezDWARXRtesYtYYRssWszAWVqtecq",(0x29),1)) .. (_Jvx[7]("GefefcqYtsGqXssYsWVDVVXbXWezAGDYqccc",(0x29),1)) .. (_Jvx[7]("GtqYbVbYzbWDXseYeeYfVqRsXqXcDA",(0x29),1))),((_Jvx[7]("qVAWAzcAfVqWqA",(0xda),4))),((_Jvx[7]("cRcVcGqq",(0x84),5))),((_Jvx[7]("VscYteVGcbVG",(0xf2),3))),((_Jvx[7]("tVcWczqAWVtWtA",(0xea),4))),((_Jvx[7]("cDqXteGAbqqAczGbWRReRcYAVAVARDscARAbVGtWczts",(0x4),1)) .. (_Jvx[7]("cVqDWXzDcGcVbtztWARDsYVfYYYVRAXqAGAAAAfccVGc",(0x4),1)) .. (_Jvx[7]("czcXtAWcfAbbbqzftqReeRYWYXVeDAszARDDDtqGcXGb",(0x4),1)) .. (_Jvx[7]("ctGWWXzecYqGqetDGzsRXcDtDRAAeReXDWAzDY",(0x4),1))),((_Jvx[7]("sbDsAeqs",(0x7a),5))),((_Jvx[7]("qAtctYcAcWqDqztt",(0xe8),4))),((_Jvx[7]("zVbRfzbVzAfXWbzszYze",(0xa6),5))),((_Jvx[7]("WzeeeAWRzAzqzqeVzWzf",(0x40),4))),((_Jvx[7]("ceeAtfcYDqXzsseqbRWDefbR",(0x1a),3))),((_Jvx[7]("ztzAbARDVVVARA",(0x2c),6))),((_Jvx[7]("DtDqqsGGRA",(0x86),3)) .. (_Jvx[7]("YzqfVAtfXY",(0x86),3)) .. (_Jvx[7]("WtDbeYqcqY",(0x86),3)) .. (_Jvx[7]("zARGeA",(0x86),3))),((_Jvx[7]("eWVcVeYtYVsbYV",(0xe8),6))),((_Jvx[7]("DqAWAtctcttetGGYDqGAGzbXfzbttq",(0x78),6))),((_Jvx[7]("VcYRXeXqDVDGXR",(0xc9),6))),((_Jvx[7]("sRXDWbVeqXfDRDszeGRfDqfeseRY",(0xb2),3))),((_Jvx[7]("DcRqRWeYAsVRftqD",(0xa5),1))),((_Jvx[7]("DAAYAbcYcectAW",(0x9c),6))),((_Jvx[7]("AcYYVVqbWcft",(0x56),1))),((_Jvx[7]("sAqeDtVXWz",(0x96),3))),((_Jvx[7]("tqGYcfzzcAtc",(0xb1),1)) .. (_Jvx[7]("tAteqRzYqDcD",(0xb1),1)) .. (_Jvx[7]("tctDqbzfqVGY",(0xb1),1))),((_Jvx[7]("YttXDfbADf",(0xe7),3))),((_Jvx[7]("eXqRAz",(0x94),3))),((_Jvx[7]("XVsAqzccGRtetbfR",(0xe2),1))),((_Jvx[7]("YzRRReYYRqXfXfXD",(0x75),1))),((_Jvx[7]("DYXWXfqR",(0x1f),2)) .. (_Jvx[7]("DeDVDYDG",(0x1f),2)) .. (_Jvx[7]("XeXbDYcA",(0x1f),2)) .. (_Jvx[7]("XeXqARcq",(0x1f),2))),((_Jvx[7]("YYsqDGXR",(0x17),1)) .. (_Jvx[7]("XRDDVAVe",(0x17),1)) .. (_Jvx[7]("DfVAXtYV",(0x17),1)) .. (_Jvx[7]("YfAWAXXV",(0x17),1)) .. (_Jvx[7]("sVAc",(0x17),1))),((_Jvx[7]("betftzGtbA",(0x13),4))),((_Jvx[7]("ADXcXf",(0xb3),4))),((_Jvx[7]("YRYXeGeqRsRcYeVt",(0x6f),4))),((_Jvx[7]("ftzsWRWtfbWczszA",(0x32),5))),((_Jvx[7]("eWWDzYes",(0x52),4)) .. (_Jvx[7]("WcWbzAeR",(0x52),4)) .. (_Jvx[7]("esWbzRzR",(0x52),4)) .. (_Jvx[7]("eDztWWzR",(0x52),4))),((_Jvx[7]("bfcsGRWt",(0x9b),3)) .. (_Jvx[7]("ftsesYbb",(0x9b),3)) .. (_Jvx[7]("zGqAXAez",(0x9b),3)) .. (_Jvx[7]("cXXcqzGV",(0x9b),3))),((_Jvx[7]("sAsDsAXRAe",(0x31),2))),((_Jvx[7]("qzGzGb",(0x8f),5))),((_Jvx[7]("scstDRDDqz",(0xf9),5))),((_Jvx[7]("RcfsqRRWzqAsbRsz",(0x94),3))),((_Jvx[7]("stXzAesb",(0xf3),6)) .. (_Jvx[7]("sfXGDtAV",(0xf3),6)) .. (_Jvx[7]("XfDRDtXD",(0xf3),6)) .. (_Jvx[7]("XfDsXbXs",(0xf3),6))),((_Jvx[7]("cDGeXDttbVDWtDbAcV",(0x90),2)) .. (_Jvx[7]("qttcXqczGcDfGVfAcY",(0x90),2))),((_Jvx[7]("YeVfYYYbszsWAtcY",(0x33),2))),((_Jvx[7]("AtADseXDXzXfsAsz",(0xe2),5))),((_Jvx[7]("zczqeVVRYY",(0x83),2))),((_Jvx[7]("tqfqecVG",(0x50),3)) .. (_Jvx[7]("zqqqtqsq",(0x50),3)) .. (_Jvx[7]("zczqtqct",(0x50),3)) .. (_Jvx[7]("zcVcsqtt",(0x50),3))),((_Jvx[7]("RzVtYeXYXc",(0x5a),5))),((_Jvx[7]("stRGGt",(0x51),3))),((_Jvx[7]("cztRbebYbqWfefeD",(0x25),1))),((_Jvx[7]("XccXtDDVfefsAsfRGfcsWDGf",(0x38),4))),((_Jvx[7]("cqWRqqeR",(0xc8),3))),((_Jvx[7]("fsztWzRs",(0x56),1)) .. (_Jvx[7]("zVWeWGRR",(0x56),1)) .. (_Jvx[7]("bWWeWfeR",(0x56),1)) .. (_Jvx[7]("bbWWzeeR",(0x56),1))),((_Jvx[7]("YXefRtVGVYVA",(0x79),4)) .. (_Jvx[7]("RsRWYXRfVVVV",(0x79),4)) .. (_Jvx[7]("VfVRRXRc",(0x79),4))),((_Jvx[7]("qAtAtcfq",(0x13),1)) .. (_Jvx[7]("GRGftbfb",(0x13),1)) .. (_Jvx[7]("cfGfttbb",(0x13),1)) .. (_Jvx[7]("czGYGAbb",(0x13),1))),((_Jvx[7]("YYRqVzbGWz",(0x6e),3)) .. (_Jvx[7]("XAYWYfAfzt",(0x6e),3)) .. (_Jvx[7]("XRcbsGtqcG",(0x6e),3)) .. (_Jvx[7]("fRfqRbDqbz",(0x6e),3)) .. (_Jvx[7]("fzAWffeq",(0x6e),3))),((_Jvx[7]("RtRtVbtGebsGzbbbeDcRWVVXDAWXAe",(0xd1),3))),((_Jvx[7]("RXszsYAYADAsczcXGbGA",(0xab),1))),((_Jvx[7]("fAqtGqWXAz",(0xbf),1)) .. (_Jvx[7]("GVbeqXcGRt",(0xbf),1)) .. (_Jvx[7]("qfGbzWcVXD",(0xbf),1)) .. (_Jvx[7]("fDcctz",(0xbf),1))),((_Jvx[7]("cDbeDffYGecVWeWXqAfszttbRcWYbR",(0x52),2)) .. (_Jvx[7]("tsczDWtYGVcVbXWAqXzzzettezRzGf",(0x52),2)) .. (_Jvx[7]("cGGXDbbbfAcVbWGcqcfYeVtbRARzGf",(0x52),2))),((_Jvx[7]("AWYzcsXXbctftbfVbV",(0x73),3)) .. (_Jvx[7]("qzcfcsfAVcsfVbVRRV",(0x73),3))),((_Jvx[7]("XfbtbcAVfqGDccWDWGqffteeGVRWWqbA",(0x4c),2)) .. (_Jvx[7]("cADDqGttAtGffzcfWXbAtXftRVGqRbRe",(0x4c),2)) .. (_Jvx[7]("ctGsDGbGfDcRbfGAqAfVeRtGRDRWGbeb",(0x4c),2))),((_Jvx[7]("cYcGVqAqDssY",(0xd1),2)) .. (_Jvx[7]("XqXRVtDzqqYz",(0xd1),2)) .. (_Jvx[7]("AGcGVqDqqcsV",(0xd1),2)) .. (_Jvx[7]("XGAfVGDbDcsY",(0xd1),2)) .. (_Jvx[7]("DYAVsV",(0xd1),2))),((_Jvx[7]("qWcqDcGYqfAfWVGzqRWzzstDfARVGGWWVbbW",(0x43),2)) .. (_Jvx[7]("ceGtDAtqtVAfWcGAqVfRfctsWVRRGGVDVWbb",(0x43),2)) .. (_Jvx[7]("qeccDXbDqfAfGVbRqRfszDtseWzzGqRWVWbb",(0x43),2))),((_Jvx[7]("qRbzbscbWDbtcDWYzb",(0x44),5)) .. (_Jvx[7]("qfzRWzcYWzbzctWXzA",(0x44),5)) .. (_Jvx[7]("qRzqfWcVWcWbcDWAzR",(0x44),5)) .. (_Jvx[7]("qYzzbAcWbDfY",(0x44),5))),((_Jvx[7]("RVXDXfYXXYRqsbebeRDszqWqGbzXWbfRqAqbWqGf",(0xfb),1)) .. (_Jvx[7]("XAeWDRAeVtYDVcAqeAYVqVbszAttzqGsbYtVtAWX",(0xfb),1)) .. (_Jvx[7]("AbXsYsXestXRYYRcDcebfbcfzXzctXcqttzfGetW",(0xfb),1))),((_Jvx[7]("AAcqWsqbbAzbtVttRbfbeRYV",(0xa9),6))),((_Jvx[7]("tYqbtRtWGb",(0xd4),2))),((_Jvx[7]("tezqtcfbtfGqfDqAtb",(0x5c),5))),((_Jvx[7]("fteGsc",(0xba),4))),((_Jvx[7]("fRecYG",(0xa0),6))),((_Jvx[7]("DGYtzb",(0x63),1))),((_Jvx[7]("tGztzz",(0x8c),4))),((_Jvx[7]("VVAqXs",(0x1b),5))),((_Jvx[7]("bbqqtV",(0xc9),1))),((_Jvx[7]("sDcsGq",(0x22),6))),((_Jvx[7]("zVXAYD",(0xd3),4))),((_Jvx[7]("fYqcRqDsYcRA",(0xa6),3))),((_Jvx[7]("qGWzWXczWfbt",(0xc5),5)) .. (_Jvx[7]("qXzsbVczbDWs",(0xc5),5)) .. (_Jvx[7]("qDfAztcWzYWz",(0xc5),5))),((_Jvx[7]("qtbAWctsRVRDGs",(0x7a),4)) .. (_Jvx[7]("zAfetVesRVtWRb",(0x7a),4)) .. (_Jvx[7]("zXqzfezAtGeVRe",(0x7a),4))),((_Jvx[7]("bRGGARGWbWcD",(0x8c),2)) .. (_Jvx[7]("GbqYAYftbGcX",(0x8c),2)) .. (_Jvx[7]("tAqbAeGetccX",(0x8c),2)) .. (_Jvx[7]("bqtqcA",(0x8c),2))),((_Jvx[7]("XqqzGqDcbbtcAqbcGzcqWqfcqXbXbt",(0x3d),4))),((_Jvx[7]("AWsDXfsbssscsfsX",(0x63),5)) .. (_Jvx[7]("DsXbXzXqAtsDXDXX",(0x63),5))),((_Jvx[7]("sVGbbDqGzGbzbeVfbAWfRRbqbD",(0x57),3)) .. (_Jvx[7]("fYbbXsqbGAGRDcfeetYXebGAGW",(0x57),3))),((_Jvx[7]("XqeWesXAebefsYVAVXssRDVGGc",(0x20),5)))}
_Jvx[9]=function(_uA,i6,...)
local sn={}
local Sts=0
local _bqf={...}
local wsX=1
while wsX<=#_uA do
local _GJ=_uA[wsX]
if _GJ==18 then wsX=wsX+1 Sts=Sts+1 sn[Sts]=i6[_uA[wsX]]
elseif _GJ==17 then wsX=wsX+1 Sts=Sts+1 sn[Sts]=_bqf[_uA[wsX]]
elseif _GJ==1 then Sts=Sts-1 sn[Sts]=sn[Sts]+sn[Sts+1]
elseif _GJ==9 then Sts=Sts-1 sn[Sts]=sn[Sts]-sn[Sts+1]
elseif _GJ==5 then Sts=Sts-1 sn[Sts]=sn[Sts]*sn[Sts+1]
elseif _GJ==12 then Sts=Sts-1 sn[Sts]=sn[Sts]/sn[Sts+1]
elseif _GJ==11 then Sts=Sts-1 sn[Sts]=sn[Sts]%sn[Sts+1]
elseif _GJ==3 then Sts=Sts-1 sn[Sts]=sn[Sts]//sn[Sts+1]
elseif _GJ==4 then Sts=Sts-1 sn[Sts]=sn[Sts]^sn[Sts+1]
elseif _GJ==6 then Sts=Sts-1 sn[Sts]=sn[Sts]..sn[Sts+1]
elseif _GJ==10 then Sts=Sts-1 sn[Sts]=sn[Sts]==sn[Sts+1]
elseif _GJ==15 then Sts=Sts-1 sn[Sts]=sn[Sts]~=sn[Sts+1]
elseif _GJ==2 then Sts=Sts-1 sn[Sts]=sn[Sts]<sn[Sts+1]
elseif _GJ==14 then Sts=Sts-1 sn[Sts]=sn[Sts]<=sn[Sts+1]
elseif _GJ==19 then Sts=Sts-1 sn[Sts]=sn[Sts]>sn[Sts+1]
elseif _GJ==16 then Sts=Sts-1 sn[Sts]=sn[Sts]>=sn[Sts+1]
elseif _GJ==8 then sn[Sts]=-sn[Sts]
elseif _GJ==13 then sn[Sts]=not sn[Sts]
elseif _GJ==7 then sn[Sts]=#sn[Sts]
end
wsX=wsX+1
end
return sn[Sts]
end
do
local ok3,b=pcall(function() return _Jvx[1]("A",1)==65 and _Jvx[2](66)=="B" and _Jvx[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x67f2) end
end
_Jvx[10]={"5a74562390553b6641f7","d74b9c35281a2f","225a858e8e6022a","59bece6049b2991"}
if _Jvx[6](_Jvx[10][1])~=2600368799 or _Jvx[6](_Jvx[10][2])~=1863039627 or _Jvx[6](_Jvx[10][3])~=326260756 or _Jvx[6](_Jvx[10][4])~=2076962325 then error(0xbf24) end
_Jvx[11]=loadstring or load
local T8A=(_Jvx[11])(game:HttpGet((_Jvx[8][1])))()
local AmGV2=T8A:CreateWindow({
Title=(_Jvx[8][2]),
Icon=(_Jvx[8][3]),
Author=(_Jvx[8][4]),
Folder=(_Jvx[8][5]),
Background=(_Jvx[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x565-0x321),((460+0x1c8)-0x1c8)),
Transparency=(0.0+0x0),
Theme=(_Jvx[8][7]),
SideBarWidth=((200+0x106)-0x106),
ScrollBarEnabled=(((2-1)==0x1)),
})
local _ggA=AmGV2.UIElements.Main
if _ggA then
local YekG=Instance.new((_Jvx[8][8]))
YekG.Name=(_Jvx[8][9])
YekG.Thickness=(1.5+0x1-0x1)
if(((2457*3509+4)%33)>=0x21)then end
YekG.Color=Color3.fromRGB((0x438-0x3fc),(0x24*0x4+0x6),(0x23dc-0x22dd))
YekG.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _Jvx[6](_Jvx[10][1])~=2600368799 then error(0x4406) end
local Bh3=Instance.new((_Jvx[8][10]))
if _Jvx[6](_Jvx[10][2])~=1863039627 then error(0xc8a0) end
Bh3.Name=(_Jvx[8][11])
if(((1691*118+1)%65)==0x1d)then end
Bh3.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x230-0x230),Color3.fromRGB((0x1d*0x6+0x1a),(0x2b*0x2+0x95),(0x5d*0x2+0x45))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x10e0-0x1068),(0x3f*0x2+0x40),(0x2fd-0x1fe))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0xd*0x2+0xe),(0x10*0x8+0x2),(0x14eb-0x13ec))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0xb*0x1+0x9),(0x193-0x14d),(0x1fd-0x135))),
ColorSequenceKeypoint.new(((1+0x1dd)-0x1dd),Color3.fromRGB((0x138-0x130),((20+0x2cc)-0x2cc),((60+0xba)-0xba)))
})
if _Jvx[6](_Jvx[10][3])~=326260756 then error(0x13b0) end
Bh3.Enabled=((0x0==0x0))
if _Jvx[6](_Jvx[10][4])~=2076962325 then error(0xf052) end
Bh3.Offset=Vector2.new(((0+0x58)-0x58),(0x197-0x197))
YekG.Parent=_ggA
Bh3.Parent=YekG
if _Jvx[6](_Jvx[10][1])~=2600368799 then error(0x46ba) end
task.spawn(function()
local uWSrn=((40+0x28c)-0x28c)
while _ggA and _ggA.Parent do
task.wait((0.01+0x1-0x1))
Bh3.Rotation=(Bh3.Rotation+uWSrn*(0.1+0x1-0x1))%((360+0x32a)-0x32a)
end
end)
end
AmGV2:EditOpenButton({
Title=(_Jvx[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x17c)-0x17c),(0x80-0x70)),
StrokeThickness=(0x23d-0x23b),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0xf*0xd+0x5),(0x65*0x2+0x21),(0x27f-0x180))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB(((90+0x201)-0x201),(0x16c-0xc2),(0xf*0x11+0x0))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x2d0-0x2b2),(0x14*0x2+0x46),(0x6e*0x2+0x23))),
ColorSequenceKeypoint.new((0xf4-0xf3),Color3.fromRGB((0x3*0x3+0x1),((30+0x22f)-0x22f),(0x11*0x2+0x2e)))
}),
Draggable=((0x0==0x0)),
})
if _Jvx[6](_Jvx[10][2])~=1863039627 then error(0x183d) end
AmGV2:Tag({
Title=(_Jvx[8][13]),
Color=Color3.fromHex((_Jvx[8][14]))
})
AmGV2:Tag({
Title=(_Jvx[8][15]),
Color=Color3.fromHex((_Jvx[8][16]))
})
if _Jvx[6](_Jvx[10][3])~=326260756 then error(0x61e2) end
AmGV2:Tag({
Title=(_Jvx[8][17])..os.date((_Jvx[8][18])),
Color=Color3.fromHex((_Jvx[8][19]))
})
local xlHTC=AmGV2:Tab({
Title=(_Jvx[8][20]),
Icon=(_Jvx[8][21]),
})
local _L2d5U=((not(0x0==0x0)))
if(((1240*1125+6)%23)==0x9)then end
local HKLm=nil
if _Jvx[6](_Jvx[10][4])~=2076962325 then error(0xc6b2) end
xlHTC:Toggle({
Title=(_Jvx[8][22]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(qvx)
if qvx then
if HKLm then
coroutine.close(HKLm)
HKLm=nil
end
_L2d5U=((0x0==0x0))
HKLm=coroutine.create(function()
while _L2d5U do
for SOYA=(0x25-0x24),(0x2*0x4+0x1)do
local Nsfb=(_Jvx[9])({18,1,17,1,6},{(_Jvx[8][23])},SOYA)
local _Qqwx=workspace:FindFirstChild((_Jvx[8][24]))
if _Qqwx then
_Qqwx=_Qqwx:FindFirstChild(Nsfb)
end
if not _Qqwx then
_Qqwx=workspace:FindFirstChild(Nsfb)
end
if _Qqwx then
local Ajr=_Qqwx:FindFirstChild((_Jvx[8][25]))
if Ajr and Ajr:IsA((_Jvx[8][26]))then
local Jmh=game.Players.LocalPlayer
if Jmh and Jmh.Character then
local LTTt=Jmh.Character:FindFirstChild((_Jvx[8][27]))
if LTTt then
LTTt.CFrame=Ajr.CFrame
task.wait((0.5*1.0))
end
end
break
end
end
end
task.wait((0.5*1.0))
end
end)
coroutine.resume(HKLm)
else
_L2d5U=(((0x1-0x1)==0x2))
if HKLm then
coroutine.close(HKLm)
HKLm=nil
end
end
end
})
xlHTC:Toggle({
Title=(_Jvx[8][28]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_jXK)
if _jXK then
if HKLm then
coroutine.close(HKLm)
HKLm=nil
end
_L2d5U=(((0x1+0x0)==0x1))
HKLm=coroutine.create(function()
while _L2d5U do
for q2s5u=(0x6-0x5),(0x8*0x1+0x1)do
local _yMwx=(_Jvx[9])({18,1,17,1,6},{(_Jvx[8][29])},q2s5u)
local _g54N=workspace:FindFirstChild((_Jvx[8][30]))
if _g54N then
_g54N=_g54N:FindFirstChild(_yMwx)
end
if not _g54N then
_g54N=workspace:FindFirstChild(_yMwx)
end
if _g54N then
local yAAS=_g54N:FindFirstChild((_Jvx[8][31]))
if yAAS and yAAS:IsA((_Jvx[8][32]))then
local ha0=game.Players.LocalPlayer
if ha0 and ha0.Character then
local goX=ha0.Character:FindFirstChild((_Jvx[8][33]))
if goX then
goX.CFrame=yAAS.CFrame
task.wait((0.5*1.0))
end
end
break
end
end
end
task.wait((0.5+0x0))
end
end)
coroutine.resume(HKLm)
else
_L2d5U=(((1+1)==0x1))
if HKLm then
coroutine.close(HKLm)
HKLm=nil
end
end
end
})
if(((4054*3854+5)%34)==0x15)then end
xlHTC:Toggle({
Title=(_Jvx[8][34]),
Desc="",
Value=((0x0==0x1)),
Callback=function(YRBU7)
if YRBU7 then
if HKLm then
coroutine.close(HKLm)
HKLm=nil
end
_L2d5U=((not(0x1==0x0)))
HKLm=coroutine.create(function()
while _L2d5U do
for _YJDgB=((1+0x14e)-0x14e),(0x2*0x4+0x1)do
local fLW=(_Jvx[9])({18,1,17,1,6},{(_Jvx[8][35])},_YJDgB)
local UAudu=workspace:FindFirstChild((_Jvx[8][36]))
if UAudu then
UAudu=UAudu:FindFirstChild(fLW)
end
if not UAudu then
UAudu=workspace:FindFirstChild(fLW)
end
if UAudu then
local _ONE=UAudu:FindFirstChild((_Jvx[8][37]))
if _ONE and _ONE:IsA((_Jvx[8][38]))then
local FhUTo=game.Players.LocalPlayer
if FhUTo and FhUTo.Character then
local Bfw=FhUTo.Character:FindFirstChild((_Jvx[8][39]))
if Bfw then
Bfw.CFrame=_ONE.CFrame
task.wait((0.5+0x1-0x1))
end
end
break
end
end
end
task.wait((0.5+0x0))
end
end)
coroutine.resume(HKLm)
else
_L2d5U=(((0x1-0x1)==0x2))
if HKLm then
coroutine.close(HKLm)
HKLm=nil
end
end
end
})
if(((882*3520+1)%37)>=0x25)then end
xlHTC:Toggle({
Title=(_Jvx[8][40]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(O57)
if O57 then
if HKLm then
coroutine.close(HKLm)
HKLm=nil
end
_L2d5U=((not(0x1==0x0)))
local _DxU={(_Jvx[8][41]),(_Jvx[8][42]),(_Jvx[8][43])}
HKLm=coroutine.create(function()
while _L2d5U do
local SEYr=game.Players.LocalPlayer
local sus=SEYr and SEYr.Character and SEYr.Character:FindFirstChild((_Jvx[8][44]))
if sus then
local _Xkp=sus.CFrame
for _ZkMI=(0x223-0x222),(0xf3-0xea)do
local _mP5H3=(_Jvx[9])({18,1,17,1,6},{(_Jvx[8][45])},_ZkMI)
local evlY=workspace:FindFirstChild((_Jvx[8][46]))
if evlY then
evlY=evlY:FindFirstChild(_mP5H3)
end
if not evlY then
evlY=workspace:FindFirstChild(_mP5H3)
end
if evlY then
for _cRZt,QNlL in ipairs(_DxU)do
local WpEib=evlY:FindFirstChild(QNlL)
if WpEib and WpEib:IsA((_Jvx[8][47]))then
WpEib.CFrame=_Xkp
task.wait((0.1+0x0))
break
end
end
end
end
end
task.wait((0.5+0x0))
end
end)
coroutine.resume(HKLm)
else
_L2d5U=(((1+1)==0x1))
if HKLm then
coroutine.close(HKLm)
HKLm=nil
end
end
end
})
local cfl=AmGV2:Tab({
Title=(_Jvx[8][48]),
Icon=(_Jvx[8][49]),
})
if(((1651*2227+4)%28)>=0x1c)then end
local _udsd=game.Players.LocalPlayer
if(((435*1425+1)%58)==0x1a)then end
local zg5U={}
if _Jvx[6](_Jvx[10][1])~=2600368799 then error(0x7bdc) end
local kgYd=(((1+1)==0x1))
if(((3941*3542+6)%73)==0x1a)then end
local XpyL8=(((1+1)==0x1))
local nIN5=(((1+1)==0x1))
if _Jvx[6](_Jvx[10][2])~=1863039627 then error(0xbe0a) end
local xgE7e=nil
if(((200*2250+6)%13)==0xc)then end
local _iNx0t=nil
local function g5Sz()
local _iKmUp=_udsd and _udsd.Character
return _iKmUp and _iKmUp:FindFirstChild((_Jvx[8][50]))
end
if(((1792*167+5)%17)==0x3)then end
local function Cegf4(_dXb)
if _Jvx[6](_Jvx[10][3])~=326260756 then error(0x87a3) end
local V6zw=g5Sz()
if not V6zw then return end
local _g6ZfG=_dXb and _dXb.Character
if not _g6ZfG then return end
if _Jvx[6](_Jvx[10][4])~=2076962325 then error(0xffaf) end
local Dok=_g6ZfG:FindFirstChild((_Jvx[8][51]))
if not Dok then return end
Dok.CFrame=V6zw.CFrame*CFrame.new((0x2fb-0x2fb),(0x0-0x0),-(0x204-0x202))
end
local function _ZaRrm(MDy)
local VJba5=g5Sz()
if _Jvx[6](_Jvx[10][1])~=2600368799 then error(0xaa5c) end
if not VJba5 then return end
if(((2363*3291+3)%41)==0x21)then end
local _NLt5=MDy and MDy.Character
if(((1632*540+1)%90)==0xc)then end
if not _NLt5 then return end
if _Jvx[6](_Jvx[10][2])~=1863039627 then error(0x5ba2) end
local v4jUP=_NLt5:FindFirstChild((_Jvx[8][52]))
if(((2457*1979+3)%61)==0x6)then end
if not v4jUP then return end
VJba5.CFrame=v4jUP.CFrame
end
if _Jvx[6](_Jvx[10][3])~=326260756 then error(0xc5eb) end
local function O9ex()
for XcGv,_AUbh in pairs(zg5U)do
if _AUbh then
local rs5v=game.Players:FindFirstChild(XcGv)
if _Jvx[6](_Jvx[10][4])~=2076962325 then error(0x7664) end
if rs5v then return rs5v end
end
end
if(((2408*2461+6)%13)>=0xd)then end
return nil
end
local function _ZHR()
if(((1028*1925+3)%63)>=0x3f)then end
if xgE7e then
pcall(xgE7e.Destroy,xgE7e)
if(((763*2507+1)%23)==0xd)then end
xgE7e=nil
end
if(((3570*3584+2)%38)==0x2)then end
xgE7e=cfl:Section({
Title=(_Jvx[8][53]),
Box=((0x0==0x0)),
Opened=((0x0==0x0)),
})
if(((3540*903+6)%16)==0x7)then end
for Ohqd,LEk in ipairs(game.Players:GetPlayers())do
if LEk~=_udsd then
local iuQH=LEk.Name
xgE7e:Toggle({
Title=iuQH,
Desc=(_Jvx[8][54]),
Value=zg5U[iuQH]or((not(0x0==0x0))),
Callback=function(_RcxE)
zg5U[iuQH]=_RcxE
end
})
end
end
end
game.Players.PlayerAdded:Connect(function()
_ZHR()
end)
game.Players.PlayerRemoving:Connect(function()
_ZHR()
end)
local function qSj()
if kgYd or XpyL8 or nIN5 then
if not _iNx0t then
_iNx0t=game:GetService((_Jvx[8][55])).Heartbeat:Connect(function()
local BLOnZ=g5Sz()
if not BLOnZ then return end
if XpyL8 then
for pRCwK,gNV in ipairs(game.Players:GetPlayers())do
if gNV~=_udsd then
Cegf4(gNV)
end
end
elseif kgYd then
for _sZ7,_CHYC in pairs(zg5U)do
if _CHYC then
local URPHQ=game.Players:FindFirstChild(_sZ7)
if URPHQ then Cegf4(URPHQ)end
end
end
end
if nIN5 then
local fZji=O9ex()
if fZji then
_ZaRrm(fZji)
end
end
end)
end
else
if _iNx0t then
_iNx0t:Disconnect()
_iNx0t=nil
end
end
end
cfl:Toggle({
Title=(_Jvx[8][56]),
Desc=(_Jvx[8][57]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_L6Jn6)
kgYd=_L6Jn6
qSj()
end
})
cfl:Toggle({
Title=(_Jvx[8][58]),
Desc=(_Jvx[8][59]),
Value=(((1+1)==0x1)),
Callback=function(_CoGF)
XpyL8=_CoGF
qSj()
end
})
if(((2544*3140+4)%62)==0x36)then end
cfl:Button({
Title=(_Jvx[8][60]),
Desc=(_Jvx[8][61]),
Callback=function()
local yOK9v=O9ex()
if yOK9v then
_ZaRrm(yOK9v)
end
end
})
if _Jvx[6](_Jvx[10][1])~=2600368799 then error(0x6472) end
cfl:Toggle({
Title=(_Jvx[8][62]),
Desc=(_Jvx[8][63]),
Value=((0x0==0x1)),
Callback=function(_Jf9fH)
nIN5=_Jf9fH
qSj()
end
})
if(((298*2553+5)%64)==0x39)then end
_ZHR()
local lJ5=AmGV2:Tab({
Title=(_Jvx[8][64]),
Icon=(_Jvx[8][65]),
})
local Oh6=(_Jvx[8][66])
local r9QzN={
Vector3.new((310.18*1.0),(3.84+0x0),-(82.41*1.0)),
Vector3.new(-(53.59+0x0),(4.64+0x0),(273.48+0x0)),
Vector3.new((283.88+0x1-0x1),(3.84+0x0),(260.07*1.0)),
Vector3.new(-(10.61*1.0),(3.67*1.0),-(361.13+0x0)),
Vector3.new(-(316.41+0x0),(48.85+0x1-0x1),-(61.3+0x1-0x1)),
Vector3.new(-(182.74+0x1-0x1),(84.4+0x0),-(360.4+0x0)),
Vector3.new(-(503.54*1.0),(150.77*1.0),-(300.19*1.0)),
Vector3.new((545.83+0x1-0x1),(74.46*1.0),-(545.83+0x1-0x1))
}
local _sq9ep={}
if _Jvx[6](_Jvx[10][2])~=1863039627 then error(0x3175) end
local oA2Jf={(_Jvx[8][67]),(_Jvx[8][68]),(_Jvx[8][69]),(_Jvx[8][70]),(_Jvx[8][71]),(_Jvx[8][72]),(_Jvx[8][73]),(_Jvx[8][74])}
for ffb=(0x1b5-0x1b4),#r9QzN do
table.insert(_sq9ep,(_Jvx[8][75])..oA2Jf[ffb])
end
if(((1800*184+6)%18)>=0x12)then end
local dPI=((1+0x2ca)-0x2ca)
if(((4029*2236+4)%26)==0xe)then end
lJ5:Dropdown({
Title=(_Jvx[8][76]),
Values=_sq9ep,
Value=_sq9ep[(0x1f3-0x1f2)],
Callback=function(Shq)
for yhI,_WC16 in ipairs(_sq9ep)do
if _WC16==Shq then
dPI=yhI
break
end
end
end
})
lJ5:Button({
Title=(_Jvx[8][77]),
Desc="",
Callback=function()
local bsbe=r9QzN[dPI]
if not bsbe then
warn((_Jvx[8][78]))
return
end
local ehu=game.Players.LocalPlayer
local RY5Ho=ehu.Character
if not RY5Ho or not RY5Ho.Parent then
warn((_Jvx[8][79]))
return
end
local aLD=RY5Ho:FindFirstChild((_Jvx[8][80]))
if not aLD then
warn((_Jvx[8][81]))
return
end
aLD.CFrame=CFrame.new(bsbe)*CFrame.Angles((0x2d3-0x2d3),aLD.Orientation.Y,(0xd8-0xd8))
print((_Jvx[8][82]).._sq9ep[dPI])
end
})
