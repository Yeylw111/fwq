--[[ This file is protected by ylw ]]
local HqE={}
HqE[1],HqE[2],HqE[3]=string.byte,string.char,table.concat
HqE[4]=(function()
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
HqE[6]=function(s)
local h=0
for i=1,#s do h=(h*131+HqE[1](s,i))%0x100000000 end
return h%0x100000000
end
HqE[5]={}
do local t="WVGqXbetsfRYczAD" for i=1,#t do HqE[5][HqE[1](t,i)]=i-1 end end
HqE[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=HqE[2](HqE[4](HqE[5][HqE[1](s,i*2-1)]*16+HqE[5][HqE[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=HqE[2]((HqE[5][HqE[1](s,i*2-1)]*16+HqE[5][HqE[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=HqE[4](HqE[5][HqE[1](s,i*2-1)]*16+HqE[5][HqE[1](s,i*2)],(k*j)%256) o[j]=HqE[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=HqE[2]((HqE[5][HqE[1](s,i*2-1)]*16+HqE[5][HqE[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=HqE[2](HqE[4](HqE[5][HqE[1](s,i*2-1)]*16+HqE[5][HqE[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=HqE[5][HqE[1](s,i*2-1)]*16+HqE[5][HqE[1](s,i*2)] o[j]=HqE[2]((255-((e-(k+j*9)%256))%256)) end
end
return HqE[3](o)
end
HqE[8]={((HqE[7]("cbczYfcWYYRVRzfffAscsqXqsbestGGsGVGbbtXzXRXqqW",(0xc1),2)) .. (HqE[7]("zXsRsVtctttWefRsfefcsVeAqztXeDbcGWbDbGXGXRqzqt",(0xc1),2)) .. (HqE[7]("zezqcstYYXRsfffAbffVsbtetYqetqbzbqbWXcWcXfqbGz",(0xc1),2))),((HqE[7]("sbRfReYXDbsVYA",(0x63),5))),((HqE[7]("YDGXtYtV",(0x26),3))),((HqE[7]("GYeXtDGcAqfc",(0xba),3))),((HqE[7]("eYXDXXbeVqeDbc",(0x92),5))),((HqE[7]("qzzzDfYDDsDfceqqfXcXDGVGRWeVWRGYVfRctYVRtfff",(0x1f),3)) .. (HqE[7]("DcWzfAtRXsbfztGqcbsbbqRtcWWVeAtDXssseDXAXfzf",(0x1f),3)) .. (HqE[7]("YctzRRRYbfDfYeGXAXAbeGsqRWAbVAXDRcXzsAeRtsWf",(0x1f),3)) .. (HqE[7]("qYcsWsVGXGfVRWGtVeYbsXRYzRzfWsWDXAcYbf",(0x1f),3))),((HqE[7]("qzqzGbWV",(0xb6),2))),((HqE[7]("bcbYbsbXXDGtVeVY",(0xbf),2))),((HqE[7]("cVARDcAfzcAeAtDtDWDY",(0x40),5))),((HqE[7]("eGbVXRtWbRbsbsXDbqbX",(0xee),4))),((HqE[7]("VcWtWzAWzbAzczzzRDYesAff",(0x51),1))),((HqE[7]("tfbzbGbseVVzGG",(0x99),5))),((HqE[7]("AAtVDsYe",(0xd8),3)) .. (HqE[7]("GRzefRzq",(0xd8),3)) .. (HqE[7]("WYeGAARG",(0xd8),3)) .. (HqE[7]("VAWqqYYe",(0xd8),3)) .. (HqE[7]("GRqW",(0xd8),3))),((HqE[7]("eeWAtAWseXVGeG",(0xa1),5))),((HqE[7]("zfcfDeRzccDbYtDcDeYczeDDseDDcV",(0x1e),5))),((HqE[7]("XfeteGbzbsqzqs",(0xd5),4))),((HqE[7]("qRbDteWzeGeqVteqXVVqeRYXqfGe",(0xee),5))),((HqE[7]("qXeRbfVWXDqAWfqX",(0x51),6))),((HqE[7]("eXbsXDXsXYXVXz",(0x68),6))),((HqE[7]("DsfzcszVWGGGcXDRecGDbAAetVeXWW",(0x6e),3))),((HqE[7]("RtfesYsf",(0xe9),6))),((HqE[7]("cVRtDbRb",(0x19),1)) .. (HqE[7]("RGRGRbDV",(0x19),1)) .. (HqE[7]("RezecbDA",(0x19),1)) .. (HqE[7]("cVffztRs",(0x19),1)) .. (HqE[7]("RffW",(0x19),1))),((HqE[7]("YscRcqYDceRWYWRcRXRz",(0x95),4))),((HqE[7]("cfDtcecczqDfcbzfzbcG",(0xcc),5))),((HqE[7]("YYqszADYYsGAWResbAARDsXA",(0xc0),3))),((HqE[7]("tA",(0x1),1))),((HqE[7]("fXVVRRbeeWqA",(0x1b),3)) .. (HqE[7]("AbYGGRWttVWz",(0x1b),3)) .. (HqE[7]("zVVRXtVVAz",(0x1b),3))),((HqE[7]("qYqVGAGAVXqc",(0x79),6))),((HqE[7]("zfzADXbYeWzefAYGcssARXbReG",(0x26),3)) .. (HqE[7]("RfGADXVYWGseqctGtsRcfXYstW",(0x26),3))),((HqE[7]("qRRVcRzt",(0x59),3)) .. (HqE[7]("XAfbqsDV",(0x59),3)) .. (HqE[7]("WzDqAcqV",(0x59),3)) .. (HqE[7]("VRcWDsGt",(0x59),3)) .. (HqE[7]("GscV",(0x59),3))),((HqE[7]("GX",(0xb6),2))),((HqE[7]("GXVtVfGq",(0x6d),6)) .. (HqE[7]("VcGeVYWc",(0x6d),6)) .. (HqE[7]("VcqXVRVW",(0x6d),6)) .. (HqE[7]("GfGeWcWe",(0x6d),6)) .. (HqE[7]("VW",(0x6d),6))),((HqE[7]("cRcWYzYzRqcY",(0x8),6))),((HqE[7]("eDbqXGqzGfVYGRVeGf",(0x71),6)) .. (HqE[7]("eWbXqDbVqfGGGRWYVX",(0x71),6)) .. (HqE[7]("qYqsqsVAXeVzWb",(0x71),6))),((HqE[7]("RzcDAVRY",(0x21),5)) .. (HqE[7]("cDAWRGAc",(0x21),5)) .. (HqE[7]("cqRzcXzs",(0x21),5)) .. (HqE[7]("RVDqDWRY",(0x21),5)) .. (HqE[7]("cDAf",(0x21),5))),((HqE[7]("tGtGbqXe",(0xf9),1))),((HqE[7]("zRVGbsGG",(0x7),3)) .. (HqE[7]("bYWqqsfV",(0x7),3)) .. (HqE[7]("bYGWXsbV",(0x7),3)) .. (HqE[7]("eRWqGfDV",(0x7),3)) .. (HqE[7]("bV",(0x7),3))),((HqE[7]("WXqGGGGXqfGq",(0x1f),5))),((HqE[7]("sDscsctGfReGbRbDXeeV",(0xaa),6))),((HqE[7]("zeDXDRDtcc",(0x49),5))),((HqE[7]("qcGzccVAAtYGAbDRfecsAGts",(0x58),6))),((HqE[7]("eYtXbY",(0xf3),2))),((HqE[7]("GeeDRebz",(0x78),3)) .. (HqE[7]("RttAceAA",(0x78),3)) .. (HqE[7]("RtbzYeGA",(0x78),3)) .. (HqE[7]("fetAztsA",(0x78),3)) .. (HqE[7]("GA",(0x78),3))),((HqE[7]("bqqftAAXRYYG",(0xe6),3))),((HqE[7]("AVzXcXcAfeRAYVRVfsRVes",(0x20),2))),((HqE[7]("YccXDzcAfXAfRXtDzqfVetcV",(0xd2),2))),((HqE[7]("qRYqefsW",(0xb7),3))),((HqE[7]("YGsssReYtz",(0xd3),1)) .. (HqE[7]("sqscsAeGtW",(0xd3),1)) .. (HqE[7]("Yqfffbtbtb",(0xd3),1)) .. (HqE[7]("stss",(0xd3),1))),((HqE[7]("AfcDRqYzfXfA",(0x9f),1))),((HqE[7]("zfXqDRzXAAWtfAffbWRsWGtzDbcc",(0xf9),3))),((HqE[7]("fXsssseX",(0xa),2))),((HqE[7]("ztAbAYAGzRcD",(0x76),4)) .. (HqE[7]("AeDXAWzRcXAW",(0x76),4)) .. (HqE[7]("DXDGzczzze",(0x76),4))),((HqE[7]("zWcecqcqRfzV",(0xe),6))),((HqE[7]("WzqVqGfeGRczcAtqqXXRGRcDAVXe",(0x73),3))),((HqE[7]("zVDDDbctDbRcYzRzsefGtWtX",(0x75),1))),((HqE[7]("sbYYcXffeGWVtcAbDRbVGRGt",(0xa9),3)) .. (HqE[7]("GbtYVXsRRWVVezWeGRGqWRDt",(0xa9),3))),((HqE[7]("RtDsqRXzfAWWcqVX",(0x72),3))),((HqE[7]("XGqqGtVRVcGe",(0x70),6)) .. (HqE[7]("qVXfGDGbWzVt",(0x70),6)) .. (HqE[7]("qtGcGfWDWf",(0x70),6))),((HqE[7]("tfqDqqWzWXWA",(0x2f),1))),((HqE[7]("GYsXqAcYcqtcVeqWRRstYAtsbqzA",(0xba),3)))}
do
local ok3,b=pcall(function() return HqE[1]("A",1)==65 and HqE[2](66)=="B" and HqE[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x8a37) end
end
HqE[10]={"477f9a2835fa78c3e2","698f31e3b080b021","7511417c594d1089","4010b974a6635b9c16081cb19e04"}
if HqE[6](HqE[10][1])~=3325587907 or HqE[6](HqE[10][2])~=3786318008 or HqE[6](HqE[10][3])~=971737407 or HqE[6](HqE[10][4])~=442526262 then error(0x91bb) end
HqE[11]=loadstring or load
local sq0=(HqE[11])(game:HttpGet((HqE[8][1])))()
if(((649*1639+1)%51)>=0x33)then end
local _rLE=sq0:CreateWindow({
Title=(HqE[8][2]),
Icon=(HqE[8][3]),
Author=(HqE[8][4]),
Folder=(HqE[8][5]),
Background=(HqE[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0xfd*0x2+0x4a),(0x21*0xd+0x1f)),
Transparency=(0.0*1.0),
Theme=(HqE[8][7]),
SideBarWidth=(0x1450-0x1388),
ScrollBarEnabled=((1<2)),
})
if HqE[6](HqE[10][1])~=3325587907 then error(0x905c) end
local LfMTC=_rLE.UIElements.Main
if(((215*786+5)%87)==0x13)then end
if LfMTC then
local _IGaiH=Instance.new((HqE[8][8]))
_IGaiH.Name=(HqE[8][9])
if HqE[6](HqE[10][2])~=3786318008 then error(0x8858) end
_IGaiH.Thickness=(1.5+0x1-0x1)
if(((1933*1593+3)%13)>=0xd)then end
_IGaiH.Color=Color3.fromRGB((0x564-0x528),(0x7*0x15+0x3),(0x46*0x2+0x73))
_IGaiH.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _ayZ=Instance.new((HqE[8][10]))
if(((2615*1414+2)%93)>=0x5d)then end
_ayZ.Name=(HqE[8][11])
_ayZ.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x229)-0x229),Color3.fromRGB((0x2f*0x2+0x6a),(0x1d6-0xeb),(0x4*0x3f+0x3))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x39e-0x326),((190+0x15d)-0x15d),(0x301-0x202))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x8*0x2+0x18),(0x4*0x20+0x2),((255+0x134)-0x134))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x1cc-0x1b8),(0x1d*0x2+0xc),(0x9*0x16+0x2))),
ColorSequenceKeypoint.new((0x12b-0x12a),Color3.fromRGB(((8+0x36)-0x36),(0x368-0x354),(0x1e0-0x1a4)))
})
_ayZ.Enabled=(((0x1+0x0)==0x1))
if HqE[6](HqE[10][3])~=971737407 then error(0x5f29) end
_ayZ.Offset=Vector2.new((0x0-0x0),((0+0x2f3)-0x2f3))
if(((1438*2381+5)%39)==0xc)then end
_IGaiH.Parent=LfMTC
_ayZ.Parent=_IGaiH
if(((79*1197+1)%74)==0x7)then end
task.spawn(function()
local _s2k=(0xb*0x3+0x7)
while LfMTC and LfMTC.Parent do
task.wait((0.01+0x1-0x1))
_ayZ.Rotation=(_ayZ.Rotation+_s2k*(0.1+0x1-0x1))%(0x93*0x2+0x42)
end
end)
end
if HqE[6](HqE[10][4])~=442526262 then error(0xa340) end
_rLE:EditOpenButton({
Title=(HqE[8][12]),
Icon="",
CornerRadius=UDim.new((0x382-0x382),(0xb0-0xa0)),
StrokeThickness=(0x251-0x24f),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1d3-0x1d3),Color3.fromRGB((0xc*0x10+0x8),(0x23cd-0x22e2),(0xaf5-0x9f6))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB(((90+0x2de)-0x2de),(0x6*0x1c+0x2),(0x6*0x2a+0x3))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0xe*0x2+0x2),(0x30*0x2+0xe),(0x1de2-0x1ce3))),
ColorSequenceKeypoint.new((0x2d0-0x2cf),Color3.fromRGB((0x2*0x2+0x6),(0x7*0x2+0x10),((80+0x149)-0x149)))
}),
Draggable=(((2-1)==0x1)),
})
_rLE:Tag({
Title=(HqE[8][13]),
Color=Color3.fromHex((HqE[8][14]))
})
if HqE[6](HqE[10][1])~=3325587907 then error(0x9475) end
_rLE:Tag({
Title=(HqE[8][15]),
Color=Color3.fromHex((HqE[8][16]))
})
if HqE[6](HqE[10][2])~=3786318008 then error(0xff01) end
_rLE:Tag({
Title=(HqE[8][17])..os.date((HqE[8][18])),
Color=Color3.fromHex((HqE[8][19]))
})
if HqE[6](HqE[10][3])~=971737407 then error(0x918d) end
local _HWyR7=_rLE:Tab({
Title=(HqE[8][20]),
Icon=(HqE[8][21]),
})
_HWyR7:Keybind({
Title=(HqE[8][22]),
Desc=(HqE[8][23]),
Value=(HqE[8][24]),
Callback=function(_FcC)
_rLE:Toggle()
end,
})
if HqE[6](HqE[10][4])~=442526262 then error(0xe4dd) end
local function _YZIib(_q87,uw9wv)
task.spawn(function()
while _G[_q87]do
uw9wv()
task.wait()
end
end)
end
_HWyR7:Toggle({
Title=(HqE[8][25]),
Desc="",
Value=((0x0==0x1)),
Callback=function(H4u)
_G.p=H4u
if H4u then
_YZIib((HqE[8][26]),function()
game:GetService((HqE[8][27]))[(HqE[8][28])][(HqE[8][29])]:FireServer()
end)
end
end
})
if HqE[6](HqE[10][1])~=3325587907 then error(0x6174) end
_HWyR7:Toggle({
Title=(HqE[8][30]),
Desc="",
Value=((2<1)),
Callback=function(aHJ)
_G.g=aHJ
if aHJ then
_YZIib((HqE[8][31]),function()
for _uLht=(0x39-0x38),(0x2*0x6+0x0)do
game:GetService((HqE[8][32]))[(HqE[8][33])][(HqE[8][34])]:FireServer(_uLht)
end
end)
end
end
})
_HWyR7:Toggle({
Title=(HqE[8][35]),
Desc="",
Value=((2<1)),
Callback=function(ScoLW)
_G.task=ScoLW
if ScoLW then
_YZIib((HqE[8][36]),function()
game:GetService((HqE[8][37]))[(HqE[8][38])][(HqE[8][39])]:InvokeServer((HqE[8][40]))
end)
end
end
})
if(((2937*432+3)%37)==0x0)then end
_HWyR7:Toggle({
Title=(HqE[8][41]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(uENt)
_G.asc=uENt
if uENt then
_YZIib((HqE[8][42]),function()
game:GetService((HqE[8][43]))[(HqE[8][44])][(HqE[8][45])]:FireServer((((0x1+0x0)==0x1)))
end)
end
end
})
_HWyR7:Toggle({
Title=(HqE[8][46]),
Desc="",
Value=((0x0==0x1)),
Callback=function(Z0BBj)
_G.spin=Z0BBj
if Z0BBj then
_YZIib((HqE[8][47]),function()
game:GetService((HqE[8][48]))[(HqE[8][49])][(HqE[8][50])]:FireServer((HqE[8][51]))
game:GetService((HqE[8][52]))[(HqE[8][53])][(HqE[8][54])]:FireServer((HqE[8][55]))
end)
end
end
})
_HWyR7:Toggle({
Title=(HqE[8][56]),
Desc="",
Value=((2<1)),
Callback=function(_rCql)
_G.freewins=_rCql
if _rCql then
_YZIib((HqE[8][57]),function()
game:GetService((HqE[8][58]))[(HqE[8][59])][(HqE[8][60])]:FireServer()
end)
end
end
})
