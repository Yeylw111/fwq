--[[ This file is protected by ylw ]]
local ABm={}
ABm[1],ABm[2],ABm[3]=string.byte,string.char,table.concat
ABm[4]=(function()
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
ABm[6]=function(s)
local h=0
for i=1,#s do h=(h*131+ABm[1](s,i))%0x100000000 end
return h%0x100000000
end
ABm[5]={}
do local t="ztYWsDfeXqRGAVbc" for i=1,#t do ABm[5][ABm[1](t,i)]=i-1 end end
ABm[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=ABm[2](ABm[4](ABm[5][ABm[1](s,i*2-1)]*16+ABm[5][ABm[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=ABm[2]((ABm[5][ABm[1](s,i*2-1)]*16+ABm[5][ABm[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=ABm[4](ABm[5][ABm[1](s,i*2-1)]*16+ABm[5][ABm[1](s,i*2)],(k*j)%256) o[j]=ABm[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=ABm[2]((ABm[5][ABm[1](s,i*2-1)]*16+ABm[5][ABm[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=ABm[2](ABm[4](ABm[5][ABm[1](s,i*2-1)]*16+ABm[5][ABm[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=ABm[5][ABm[1](s,i*2-1)]*16+ABm[5][ABm[1](s,i*2)] o[j]=ABm[2]((255-((e-(k+j*9)%256))%256)) end
end
return ABm[3](o)
end
ABm[8]={((ABm[7]("WDWAWeYbYAbbVbVqtezttYAscXcDcGbRcYVRbXbtAbVfAY",(0x2e),4)) .. (ABm[7]("WAWfWeYWYeYXVVzVtszVARbccfzDcWcqRbRqRsqVqfqWVt",(0x2e),4)) .. (ABm[7]("WYYbWfbVYttqtzzbtXAczXcecRcRGfbcVbbtbtqAVVVAVW",(0x2e),4))),((ABm[7]("eRYfWqWGsRYbbt",(0x29),1))),((ABm[7]("VGbGsqfX",(0x3f),3))),((ABm[7]("sssRfzWsWftz",(0x19),1))),((ABm[7]("GtfDfRfzYqDDfR",(0xfd),5))),((ABm[7]("cfcVcXbcbVRcqcqRAVARVzGcAeRcefRfRVRffWXXXcqbXAqYsesYWVWffAffDqfYtVDGsDDfzqseWDWtWqczYs",(0x6d),4)) .. (ABm[7]("cWbRbXcYRqbYVtVsVsqzADAsGWGsRVRYRYRXRGqVqfqsXteceDsYsWszWXYVYVYAYftVtqtYzAzbcbWGWsYX",(0x6d),4))),((ABm[7]("DDsDsVft",(0x9d),6))),((ABm[7]("zYtWzbtsttzqzYzq",(0xaa),5))),((ABm[7]("eWDYWbWVWfzfzVbWcYAW",(0x24),1))),((ABm[7]("XsqVqzRXGAXsXRXWXeqX",(0xe7),5))),((ABm[7]("szWWYWYztszRtsbYcqzYcYAt",(0x78),2))),((ABm[7]("YeWcbteRAWVXzW",(0xc7),3))),((ABm[7]("fGzstRDbYtzbsAzfzs",(0x76),4)) .. (ABm[7]("fRYbWtDAYqYssbczzf",(0x76),4))),((ABm[7]("tsbYqffztzbfcW",(0xc1),3))),((ABm[7]("DtGAzRzRXGYzzfzWVfGcfVAA",(0xa2),3))),((ABm[7]("eXetXzeqeYfGst",(0x17),2))),((ABm[7]("fRqcDGqVYfbetqDRVzssbbGVXWeY",(0x2c),3))),((ABm[7]("zWWqYXVctbzVVXzW",(0x20),6))),((ABm[7]("DVRbYcAXzbeVsV",(0x7f),3))),((ABm[7]("eXqtebXf",(0xd8),4)) .. (ABm[7]("fAXAXqXq",(0xd8),4)) .. (ABm[7]("qeetebXf",(0xd8),4)) .. (ABm[7]("qqXeeAeq",(0xd8),4))),((ABm[7]("btGDRWXqXYXfeefeeXsV",(0xa6),1))),((ABm[7]("RtqXqfXWqXeYez",(0x77),5))),((ABm[7]("GRVYAGAeAbGbGbGY",(0x8d),4))),((ABm[7]("eesYsXYAYettzctXbV",(0x13),1))),((ABm[7]("YfYDbDtXYRAXtDVbRAzGbfqW",(0x71),6))),((ABm[7]("VzAbAeGGqeRWRYRsqbXYXfXzesDc",(0x5),2))),((ABm[7]("fcGqzYXc",(0x8a),3))),((ABm[7]("fXDWXRGDtbfstbtqszAXeYGVXseA",(0x49),3))),((ABm[7]("XsDcGWXYfeRzfXDqXqsfYsef",(0x88),2))),((ABm[7]("zWzeczbD",(0x52),6))),((ABm[7]("sczqbWszcR",(0x94),4)) .. (ABm[7]("czsftDbfWX",(0x94),4)) .. (ABm[7]("YztRsYzDbG",(0x94),4)) .. (ABm[7]("scbYbY",(0x94),4))),((ABm[7]("czbtcb",(0x49),5))),((ABm[7]("XXDbRtfDsRXAYbDteftfzVfWcfzAsb",(0x61),2))),((ABm[7]("esfWsbDADcWG",(0xfa),1))),((ABm[7]("DDfWRVYeAtDRssYWAG",(0xb5),3)) .. (ABm[7]("feDzRVseYWRRYsWYbG",(0xb5),3))),((ABm[7]("DqfeefeAfWsqeDsqsDDY",(0x4),5))),((ABm[7]("qWqXXAXsqzfffqftDffs",(0xae),6))),((ABm[7]("VVRsXAAcfsXf",(0x3),4))),((ABm[7]("ecYWYcDXezetAAAW",(0x89),1)) .. (ABm[7]("RWsezGtXYcDtftVX",(0x89),1))),((ABm[7]("WqssbXteYVAc",(0xac),6))),((ABm[7]("VDeDXDAqDcqs",(0xb),4))),((ABm[7]("qYAfcVfDtWYqfbYDWzeeWezt",(0x3a),5))),((ABm[7]("zscGbWAGVqbzAeRt",(0x58),2))),((ABm[7]("tqbbVDzGRVVYcRAVRAczXYeb",(0xc7),4))),((ABm[7]("fGXYVcsDzq",(0x47),3)) .. (ABm[7]("YVteDVVzDc",(0x47),3)) .. (ABm[7]("cqXDsGDeGA",(0x47),3)) .. (ABm[7]("VRfYzAzDzq",(0x47),3)) .. (ABm[7]("fb",(0x47),3))),((ABm[7]("fGfDfGDf",(0x9b),6))),((ABm[7]("RbRWRRqVeWqGXRqs",(0x94),4))),((ABm[7]("zqYeYfWVtqWttqztts",(0xa6),5))),((ABm[7]("RRYtzqWVAfsVqDsRYWbqbY",(0xe7),3))),((ABm[7]("AqXAqWVcGqGVVRARcD",(0x95),5)) .. (ABm[7]("AXGcRYVtRVXqVqVbcc",(0x95),5))),((ABm[7]("YsYVWcYt",(0xb3),5))),((ABm[7]("tscbzWAcbVbbVGVR",(0x8c),2))),((ABm[7]("zGzWcVbccqVcbWVtVtbf",(0x25),6))),((ABm[7]("RWXsqzqtqbezeADXfReAfD",(0xf8),5))),((ABm[7]("sbWscftbWfVRzXYeAttAtsRYbYGVXA",(0x68),6))),((ABm[7]("XtecXWfGfYfAXY",(0xbc),6))),((ABm[7]("AcetXVGbefDY",(0x13),4))),((ABm[7]("seWYccWYsAbW",(0xc0),6))),((ABm[7]("VRcsqVVqVGXY",(0x63),6))),((ABm[7]("YbqczRVGARcc",(0x61),3))),((ABm[7]("VccGcsczbcbebzVAbW",(0x64),4))),((ABm[7]("XXXGXWeXfAfeDcDsfA",(0xac),6))),((ABm[7]("XYDtsGeWWftAfecRcR",(0x5e),4))),((ABm[7]("GzfYszRtWcWA",(0x31),4))),((ABm[7]("RAAWVbGDAtbVGVAYVG",(0xa3),5))),((ABm[7]("ccRtGAAVGbXWAqXXRbVtRYRb",(0xc),5))),((ABm[7]("YtbttGqqbftYWYbcsV",(0x13),3))),((ABm[7]("tfbDVczeARGzcGXbXbbqXqqqVVeWRX",(0xca),4))),((ABm[7]("AqVbXGGRRzeYGGqVDs",(0x33),6))),((ABm[7]("tDWRzY",(0x45),1))),((ABm[7]("zWbGWfbeAGtb",(0x31),2))),((ABm[7]("VeVWcD",(0x31),6))),((ABm[7]("DbscsVDYsXsDstDese",(0x8d),5))),((ABm[7]("ftecRRsRtXWzAfsYVfXAGAbA",(0x62),3))),((ABm[7]("fAsqXXsWtbeYWzzffz",(0x71),2)) .. (ABm[7]("qDstYRXtGARVYezGDb",(0x71),2)) .. (ABm[7]("VqffDVecWcsefbYRtG",(0x71),2))),((ABm[7]("zDDtXfVAAceA",(0x32),3))),((ABm[7]("ccGRRzbVGbRWVbRcXY",(0xe3),4))),((ABm[7]("zYVsRAcWGVqbbWqVRVVtRYXeAYqWff",(0xe1),4))),((ABm[7]("WbcXVYYcbqActAbGGAzbVYRXccqRGX",(0xa5),4))),((ABm[7]("GcDGRARDWc",(0x1d),6)) .. (ABm[7]("fzXbeVsfeV",(0x1d),6)) .. (ABm[7]("AzqYDYfcRs",(0x1d),6)) .. (ABm[7]("GVDGXcRqsz",(0x1d),6)) .. (ABm[7]("fG",(0x1d),6))),((ABm[7]("WGzWtstV",(0x38),5)) .. (ABm[7]("tVtqtztX",(0x38),5)) .. (ABm[7]("YttqtfzX",(0x38),5)) .. (ABm[7]("YWtezGzX",(0x38),5))),((ABm[7]("AzcWXDVqAzffXGqzsbeqXRWz",(0x11),6))),((ABm[7]("tRGsVYzXRXAt",(0xc9),4)) .. (ABm[7]("tXVGGWzGGcqq",(0xc9),4)) .. (ABm[7]("tRbeVRzAqcVX",(0xc9),4))),((ABm[7]("XAszstebYbtX",(0x55),4)) .. (ABm[7]("XAWbtAeVtGtX",(0x55),4)) .. (ABm[7]("XbsXYYecWqtc",(0x55),4))),((ABm[7]("fWsVYXWWWtzWtzbY",(0x1e),1))),((ABm[7]("tqqfGbbVXAGDcsGfXqccRtqR",(0xfe),5))),((ABm[7]("zcbcXcAsbtAfXecDRqfRebGzqe",(0x13),3))),((ABm[7]("tebVVezRGWVW",(0xc8),4)) .. (ABm[7]("tqAYbszqRfVD",(0xc8),4)) .. (ABm[7]("tGGRRAzqGRAb",(0xc8),4))),((ABm[7]("GXYzYbWYzGzffXAzXbfzYqtf",(0x78),3))),((ABm[7]("AccDteAAAAzWqVRcbbRcqDVR",(0xec),2))),((ABm[7]("WGeAfWzbDfeVzXeADAtVDDsX",(0x6d),5))),((ABm[7]("eRfGqGDXWfXXWsstetzAzRDV",(0x70),2))),((ABm[7]("RtVfAVGXbAAeGbVYcfXeAGVb",(0x22),5))),((ABm[7]("zsfWeGbAGXGqVeGWbWGYARAeqGtGtD",(0xd5),1))),((ABm[7]("DqzRYsDcWXfDYffXsDYRDRffWzsXDf",(0xd7),5))),((ABm[7]("tAszecbe",(0xfb),5)) .. (ABm[7]("fqDWtGGb",(0xfb),5)) .. (ABm[7]("DqtDecXW",(0xfb),5)) .. (ABm[7]("tcftecbf",(0xfb),5)) .. (ABm[7]("sWsf",(0xfb),5))),((ABm[7]("fsXzYDDsWRzAYqsWcztAYeVD",(0xb2),6))),((ABm[7]("fADRRWDWWsXRDstceDsWWbfz",(0x74),2)) .. (ABm[7]("ezDXRWWesfXAYeWWefzqzGft",(0x74),2))),((ABm[7]("YGWYVzVb",(0x59),1))),((ABm[7]("GsGRRDAqqGXRXVeb",(0xbd),6))),((ABm[7]("qAXRqVXVec",(0xcb),1))),((ABm[7]("qXffDzXGYVYteGtctGfGzbzW",(0x48),4))),((ABm[7]("bctsRXsAXYfXcADt",(0x75),3))),((ABm[7]("tDWVWztcYeYW",(0x2e),4)) .. (ABm[7]("WfYAtDYVYXYX",(0x2e),4)) .. (ABm[7]("tVYqWDWY",(0x2e),4))),((ABm[7]("ztcccbcfbYbebXGs",(0x65),2))),((ABm[7]("WzYftVzqtVcAcYcscD",(0x44),6))),((ABm[7]("czVAGAbDVDRt",(0x58),2)) .. (ABm[7]("ctVcGDVYVYAW",(0x58),2)) .. (ABm[7]("cfbqVqVRVsVt",(0x58),2))),((ABm[7]("tAYzWzcecetG",(0x55),6)) .. (ABm[7]("tGtVWezRcRcq",(0x55),6)) .. (ABm[7]("tftWtWzYcXbG",(0x55),6))),((ABm[7]("GcGWRRGA",(0x8),6))),((ABm[7]("RWAXYYsAVXcscVADtfcRXDAX",(0xa6),3))),((ABm[7]("czbYVWAGAcGRRqAV",(0xd),6)) .. (ABm[7]("bzVqbtbqGAGXRcAW",(0xd),6))),((ABm[7]("VVVeAYVV",(0x88),1)) .. (ABm[7]("cGAVAfVX",(0x88),1)) .. (ABm[7]("AeAVAzAX",(0x88),1)) .. (ABm[7]("ADAWVVAX",(0x88),1))),((ABm[7]("bVctbtVXVYAe",(0xa),6))),((ABm[7]("AqctbRbGbWcccRcY",(0x3f),5))),((ABm[7]("VeVeAXAqADAtVXVz",(0x4e),5))),((ABm[7]("XcRARsRXqsqWXRqzqzfYeceeezfbfV",(0xbc),4))),((ABm[7]("XqRtRqqA",(0x64),5)) .. (ABm[7]("RRRzGDGX",(0x64),5)) .. (ABm[7]("RbXcGDGG",(0x64),5)) .. (ABm[7]("GqRzGAGt",(0x64),5)) .. (ABm[7]("RDGR",(0x64),5)))}
do
local ok3,b=pcall(function() return ABm[1]("A",1)==65 and ABm[2](66)=="B" and ABm[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x68a2) end
end
ABm[10]={"710bc44b073ea4610e5","13a6d74d3b47a3d38","7029303486da2e","66e08263efe6fe6669f377e","204c8e87a5dc304aa99"}
if ABm[6](ABm[10][1])~=3005020578 or ABm[6](ABm[10][2])~=3154739879 or ABm[6](ABm[10][3])~=2278004744 or ABm[6](ABm[10][4])~=268480614 or ABm[6](ABm[10][5])~=1185609911 then error(0xb720) end
ABm[11]=loadstring or load
local Tkh=(ABm[11])(game:HttpGet((ABm[8][1])))()
if(((3301*1977+1)%28)==0x19)then end
local _XWCHw=Tkh:CreateWindow({
Title=(ABm[8][2]),
Icon=(ABm[8][3]),
Author=(ABm[8][4]),
Folder=(ABm[8][5]),
Background=(ABm[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x26*0xf+0xa),(0x1b*0x11+0x1)),
Transparency=(0.0+0x0),
Theme=(ABm[8][7]),
SideBarWidth=(0x26*0x5+0xa),
ScrollBarEnabled=((0x0==0x0)),
})
local w1GtC=_XWCHw.UIElements.Main
if(((1548*2283+5)%72)>=0x48)then end
if w1GtC then
local _CR2nw=Instance.new((ABm[8][8]))
if ABm[6](ABm[10][1])~=3005020578 then error(0x9088) end
_CR2nw.Name=(ABm[8][9])
_CR2nw.Thickness=(1.5+0x0)
if ABm[6](ABm[10][2])~=3154739879 then error(0x50f4) end
_CR2nw.Color=Color3.fromRGB((0x8*0x7+0x4),(0x38a-0x2f4),(0x15ea-0x14eb))
_CR2nw.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if ABm[6](ABm[10][3])~=2278004744 then error(0xbbd2) end
local XZaYg=Instance.new((ABm[8][10]))
if(((593*911+6)%23)==0x7)then end
XZaYg.Name=(ABm[8][11])
if ABm[6](ABm[10][4])~=268480614 then error(0x6eb8) end
XZaYg.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x273-0x273),Color3.fromRGB(((200+0x2a9)-0x2a9),(0x426-0x33b),(0x31*0x2+0x9d))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x160-0xe8),(0x38*0x2+0x4e),(0xa*0x2+0xeb))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB(((40+0x24)-0x24),(0x12*0x7+0x4),(0x18e7-0x17e8))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x5*0x2+0xa),(0x11*0x4+0x2),(0x279-0x1b1))),
ColorSequenceKeypoint.new((0xb-0xa),Color3.fromRGB((0x18-0x10),(0x6*0x3+0x2),(0x142-0x106)))
})
XZaYg.Enabled=((1<2))
XZaYg.Offset=Vector2.new((0x218-0x218),(0x0-0x0))
if ABm[6](ABm[10][5])~=1185609911 then error(0x179e) end
_CR2nw.Parent=w1GtC
if(((116*2716+1)%17)>=0x11)then end
XZaYg.Parent=_CR2nw
if ABm[6](ABm[10][1])~=3005020578 then error(0x77ab) end
task.spawn(function()
local gf6rw=(0x23*0x1+0x5)
while w1GtC and w1GtC.Parent do
task.wait((0.01+0x1-0x1))
XZaYg.Rotation=(XZaYg.Rotation+gf6rw*(0.1+0x0))%(0x28d-0x125)
end
end)
end
if(((520*2798+5)%53)>=0x35)then end
_XWCHw:EditOpenButton({
Title=(ABm[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x196)-0x196),(0x17e-0x16e)),
StrokeThickness=(0x29b-0x299),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x50)-0x50),Color3.fromRGB((0xa28-0x960),(0x1608-0x151d),(0x20*0x2+0xbf))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x2b*0x2+0x4),(0x368-0x2be),(0x69*0x2+0x2d))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x11*0x1+0xd),(0x44c-0x3de),(0x30*0x2+0x9f))),
ColorSequenceKeypoint.new((0xff-0xfe),Color3.fromRGB((0x3*0x2+0x4),(0x1d*0x1+0x1),(0x1c*0x2+0x18)))
}),
Draggable=((0x0==0x0)),
})
_XWCHw:Tag({
Title=(ABm[8][13]),
Color=Color3.fromHex((ABm[8][14]))
})
_XWCHw:Tag({
Title=(ABm[8][15]),
Color=Color3.fromHex((ABm[8][16]))
})
_XWCHw:Tag({
Title=(ABm[8][17])..os.date((ABm[8][18])),
Color=Color3.fromHex((ABm[8][19]))
})
local UFdd=game:GetService((ABm[8][20]))
if ABm[6](ABm[10][2])~=3154739879 then error(0x7d19) end
local jxygX=game:GetService((ABm[8][21]))
if(((3482*1092+1)%63)==0x9)then end
local m0pCc=game:GetService((ABm[8][22]))
if ABm[6](ABm[10][3])~=2278004744 then error(0x263c) end
local _Gi3Nw=game:GetService((ABm[8][23]))
local H302T=game:GetService((ABm[8][24]))
local _Q7t=m0pCc.LocalPlayer
local RoB=H302T.CurrentCamera
if(((413*2554+6)%52)>=0x34)then end
local _E2T0=(0x6*0x2+0x3)
local FVTy=((0x0==0x1))
local Inip=nil
local sF5Y=((0x0==0x1))
if ABm[6](ABm[10][4])~=268480614 then error(0x424a) end
local B3d=((15+0x27)-0x27)
local Cp2YF=(((0x1-0x1)==0x2))
local tDv=((not(0x0==0x0)))
local _jtWqC=nil
if ABm[6](ABm[10][5])~=1185609911 then error(0xff88) end
local sRho={conn=nil,lastPos=nil,teleported=((0x0==0x1)),debounce=(((1+1)==0x1))}
local _vInUW=(0x9*0x2+0xc)
if ABm[6](ABm[10][1])~=3005020578 then error(0x771c) end
local HTO=((2<1))
if ABm[6](ABm[10][2])~=3154739879 then error(0x1724) end
local _vYTKh,_zuuB
if(((2854*935+2)%81)==0x8)then end
local VC68=(ABm[8][25])
if ABm[6](ABm[10][3])~=2278004744 then error(0x40c8) end
local w0mA=""
local _vNvxh=nil
if(((4007*1446+1)%12)==0x4)then end
local Y05={}
local _fuJr3={survivors={},killers={},generators={},fuseboxes={},doors={}}
local KSJ=((1<2))
local d0e=nil
if(((4024*3863+4)%60)==0x4)then end
local _ElAif=nil
local _lSHe=nil
local _v1a4V=H302T:FindFirstChild((ABm[8][26]))
if not _v1a4V then
_v1a4V=Instance.new((ABm[8][27]))
if ABm[6](ABm[10][4])~=268480614 then error(0xbd35) end
_v1a4V.Name=(ABm[8][28]);_v1a4V.Size=Vector3.new(((50+0x32)-0x32),(0x44-0x42),(0x672-0x640))
if(((1332*1559+1)%67)==0x31)then end
_v1a4V.Position=Vector3.new((0x166-0x166),(0x62d-0x245),(0x0-0x0));_v1a4V.Anchored=((0x0==0x0))
_v1a4V.CanCollide=((0x0==0x0));_v1a4V.Material=Enum.Material.ForceField;_v1a4V.Parent=H302T
end
local rds7=_XWCHw:Tab({Title=(ABm[8][29]),Icon=(ABm[8][30])})
if(((1635*3897+5)%50)==0x1f)then end
local NlfW=_XWCHw:Tab({Title=(ABm[8][31]),Icon=(ABm[8][32])})
if(((967*1123+6)%56)==0x18)then end
local _THq=_XWCHw:Tab({Title=(ABm[8][33]),Icon=(ABm[8][34])})
if(((54*1791+3)%96)==0x55)then end
_XWCHw:SelectTab((0x24-0x23))
if(((1008*2817+3)%23)==0x0)then end
rds7:Keybind({
Title=(ABm[8][35]),
Desc=(ABm[8][36]),
Value=(ABm[8][37]),
Callback=function(DlI96)
_XWCHw:Toggle()
end,
})
if(((1845*2738+3)%31)>=0x1f)then end
rds7:Section({Title=(ABm[8][38])})
if ABm[6](ABm[10][5])~=1185609911 then error(0x8fa2) end
rds7:Slider({
Title=(ABm[8][39]),
Value={Min=(0x0-0x0),Max=(0x180-0x14e),Default=(0x3*0x2+0x9)},
Callback=function(_boq)_E2T0=_boq end
})
if(((2981*1914+6)%94)==0xf)then end
rds7:Toggle({
Title=(ABm[8][40]),
Callback=function(sWTpn)FVTy=sWTpn end
})
if(((3475*3611+6)%41)>=0x29)then end
rds7:Section({Title=(ABm[8][41])})
if(((4007*3985+6)%48)==0x24)then end
rds7:Toggle({
Title=(ABm[8][42]),
Callback=function(_I4aHv)
if _I4aHv then
Inip=jxygX.Stepped:Connect(function()
if _Q7t.Character then
for YCr,o2tC in pairs(_Q7t.Character:GetDescendants())do
if o2tC:IsA((ABm[8][43]))then o2tC.CanCollide=((0x0==0x1))end
end
end
end)
elseif Inip then
Inip:Disconnect()
Inip=nil
end
end
})
if(((2024*2946+4)%90)==0x6)then end
rds7:Section({Title=(ABm[8][44])})
if ABm[6](ABm[10][1])~=3005020578 then error(0xa918) end
rds7:Button({
Title=(ABm[8][45]),
Callback=function()
local _ftpR=H302T:FindFirstChild((ABm[8][46]))and H302T.MAPS[(ABm[8][47])]:FindFirstChild((ABm[8][48]))
if _ftpR and _Q7t.Character then
local _twV=_ftpR:GetChildren()
if#_twV>(0x0-0x0)and _twV[(0x2e4-0x2e3)]:FindFirstChild((ABm[8][49]))then
_Q7t.Character:MoveTo(_twV[(0x2a1-0x2a0)].PrimaryPart.Position)
end
end
end
})
rds7:Button({
Title=(ABm[8][50]),
Callback=function()
local _mLi=H302T:FindFirstChild((ABm[8][51]))and H302T.MAPS[(ABm[8][52])]:FindFirstChild((ABm[8][53]))
if _mLi and _Q7t.Character then
local lv9ha=_mLi:GetChildren()
if#lv9ha>(0x0-0x0)and lv9ha[(0x24f-0x24e)]:FindFirstChild((ABm[8][54]))then
_Q7t.Character:MoveTo(lv9ha[(0x36d-0x36c)].PrimaryPart.Position)
end
end
end
})
if ABm[6](ABm[10][2])~=3154739879 then error(0x80bd) end
rds7:Button({
Title=(ABm[8][55]),
Callback=function()
for PbrQ,X4AYa in pairs(H302T:GetDescendants())do
if X4AYa.Name==(ABm[8][56])and _Q7t.Character then
_Q7t.Character:MoveTo(X4AYa.Position)
break
end
end
end
})
NlfW:Section({Title=(ABm[8][57])})
if ABm[6](ABm[10][3])~=2278004744 then error(0xa687) end
NlfW:Toggle({
Title=(ABm[8][58]),
Callback=function(Glv)
if Glv then
Y05={
Brightness=_Gi3Nw.Brightness,
FogEnd=_Gi3Nw.FogEnd,
ClockTime=_Gi3Nw.ClockTime,
Ambient=_Gi3Nw.Ambient
}
_Gi3Nw.Brightness=(0x1e-0x1b)
_Gi3Nw.ClockTime=(0xb*0x1+0x3)
_Gi3Nw.FogEnd=(0x13*0x148f+0x3)
_Gi3Nw.GlobalShadows=((not(0x0==0x0)))
_Gi3Nw.Ambient=Color3.new((0x172-0x171),(0x241-0x240),(0xd8-0xd7))
elseif Y05.Brightness then
_Gi3Nw.Brightness=Y05.Brightness
_Gi3Nw.FogEnd=Y05.FogEnd
_Gi3Nw.ClockTime=Y05.ClockTime
_Gi3Nw.Ambient=Y05.Ambient
end
end
})
if(((3455*344+1)%49)==0x1)then end
NlfW:Toggle({
Title=(ABm[8][59]),
Callback=function(CGOD)_G.RemoveFog=CGOD end
})
if(((3815*20+5)%45)==0x29)then end
NlfW:Section({Title=(ABm[8][60])})
if ABm[6](ABm[10][4])~=268480614 then error(0x3e2d) end
local function aPZV(Vci,Xv8l,_IUNY)
if not Vci then return end
if not Vci:FindFirstChild((ABm[8][61]))then
local bWaS=Instance.new((ABm[8][62]),Vci)
if ABm[6](ABm[10][5])~=1185609911 then error(0xd20d) end
bWaS.FillColor=Xv8l
bWaS.FillTransparency=(0.6*1.0)
bWaS.OutlineTransparency=(0x0-0x0)
end
end
if ABm[6](ABm[10][1])~=3005020578 then error(0x4272) end
NlfW:Toggle({
Title=(ABm[8][63]),
Callback=function(bufM)_G.ESPSurvivor=bufM end
})
NlfW:Toggle({
Title=(ABm[8][64]),
Callback=function(tcD)_G.ESPKiller=tcD end
})
if(((1427*2055+1)%36)==0x1b)then end
NlfW:Toggle({
Title=(ABm[8][65]),
Callback=function(gOA)_G.ESPGen=gOA end
})
NlfW:Toggle({
Title=(ABm[8][66]),
Callback=function(_RPRf9)_G.ESPFuse=_RPRf9 end
})
NlfW:Toggle({
Title=(ABm[8][67]),
Callback=function(_tqKwh)_G.ESPDoor=_tqKwh end
})
NlfW:Section({Title=(ABm[8][68])})
NlfW:Toggle({
Title=(ABm[8][69]),
Callback=function(Zquj2)
if Zquj2 then
d0e=jxygX.RenderStepped:Connect(function()
if _Q7t.PlayerGui:FindFirstChild((ABm[8][70]))then
pcall(function()
_Q7t.PlayerGui.Gen.GeneratorMain.Event:FireServer(((0x0==0x0)))
end)
end
end)
elseif d0e then
d0e:Disconnect()
d0e=nil
end
end
})
NlfW:Toggle({
Title=(ABm[8][71]),
Callback=function(_qJsFr)
if _qJsFr then
_ElAif=jxygX.RenderStepped:Connect(function()
local _jzUlG=_Q7t.PlayerGui:FindFirstChild((ABm[8][72]))
if _jzUlG and _jzUlG:FindFirstChild((ABm[8][73]))then
_jzUlG.Container.Frame.Position=UDim2.new((0.5+0x0),((0+0x300)-0x300),(0.5*1.0),((0+0x7c)-0x7c))
end
end)
elseif _ElAif then
_ElAif:Disconnect()
_ElAif=nil
end
end
})
NlfW:Toggle({
Title=(ABm[8][74]),
Callback=function(n5Ex2)_G.AutoEscape=n5Ex2 end
})
if ABm[6](ABm[10][2])~=3154739879 then error(0xe4be) end
NlfW:Toggle({
Title=(ABm[8][75]),
Callback=function(_nm2)_G.AutoParry=_nm2 end
})
NlfW:Section({Title=(ABm[8][76])})
if ABm[6](ABm[10][3])~=2278004744 then error(0x7b1d) end
NlfW:Toggle({
Title=(ABm[8][77]),
Callback=function(HUi)Cp2YF=HUi end
})
if ABm[6](ABm[10][4])~=268480614 then error(0x542e) end
NlfW:Toggle({
Title=(ABm[8][78]),
Callback=function(v4Gq)tDv=v4Gq end
})
if ABm[6](ABm[10][5])~=1185609911 then error(0x256e) end
NlfW:Section({Title=(ABm[8][79])})
NlfW:Toggle({
Title=(ABm[8][80]),
Callback=function(axsxP)
local _rwk=_Q7t.Character and _Q7t.Character:FindFirstChild((ABm[8][81]))
if not _rwk then return end
if axsxP then
_jtWqC=_rwk.CFrame
_rwk.CFrame=_v1a4V.CFrame+Vector3.new((0x14-0x14),(0xaf-0xaa),(0x0-0x0))
elseif _jtWqC then
_rwk.CFrame=_jtWqC
_jtWqC=nil
end
end
})
if ABm[6](ABm[10][1])~=3005020578 then error(0xec9f) end
NlfW:Slider({
Title=(ABm[8][82]),
Value={Min=(0x2*0x5+0x0),Max=(0x26*0x2+0x4),Default=(0x8*0x2+0xe)},
Callback=function(HNN)_vInUW=HNN end
})
if ABm[6](ABm[10][2])~=3154739879 then error(0xde71) end
NlfW:Toggle({
Title=(ABm[8][83]),
Callback=function(_Lxm5)_G.AntiDeath=_Lxm5 end
})
if(((59*1682+2)%52)>=0x34)then end
NlfW:Toggle({
Title=(ABm[8][84]),
Callback=function(vOEyQ)
HTO=vOEyQ
if not vOEyQ and _Q7t.Character then
RoB.CameraSubject=_Q7t.Character:FindFirstChildOfClass((ABm[8][85]))
end
end
})
_THq:Section({Title=(ABm[8][86])})
_THq:Slider({
Title=(ABm[8][87]),
Value={Min=(0x1af-0x1ae),Max=(0x4*0x2+0x16),Default=(0x10e-0xff)},
Callback=function(En7pQ)B3d=En7pQ end
})
_THq:Toggle({
Title=(ABm[8][88]),
Callback=function(wnz)sF5Y=wnz end
})
if ABm[6](ABm[10][3])~=2278004744 then error(0x42bc) end
_THq:Section({Title=(ABm[8][89])})
if(((2970*694+1)%28)==0x13)then end
_THq:Dropdown({
Title=(ABm[8][90]),
Values={(ABm[8][91]),(ABm[8][92])},
Value=(ABm[8][93]),
Callback=function(DpLI9)VC68=DpLI9 end
})
if(((2107*323+4)%27)==0xa)then end
_THq:Input({
Title=(ABm[8][94]),
Placeholder=(ABm[8][95]),
Callback=function(t3Lu)w0mA=t3Lu end
})
if ABm[6](ABm[10][4])~=268480614 then error(0xdd3a) end
_THq:Toggle({
Title=(ABm[8][96]),
Callback=function(_cVs)_G.TeleportKill=_cVs end
})
if ABm[6](ABm[10][5])~=1185609911 then error(0xd9c2) end
_THq:Section({Title=(ABm[8][97])})
_THq:Button({
Title=(ABm[8][98]),
Callback=function()
local LMaL=H302T:FindFirstChild((ABm[8][99]))and H302T.MAPS[(ABm[8][100])]:FindFirstChild((ABm[8][101]))
if LMaL then LMaL:Destroy()end
end
})
_THq:Button({
Title=(ABm[8][102]),
Callback=function()
for R31,BGmDM in pairs(H302T:GetDescendants())do
if BGmDM:IsA((ABm[8][103]))then BGmDM.CastShadow=((not(0x0==0x0)))end
end
_Gi3Nw.GlobalShadows=(((1+1)==0x1))
end
})
if ABm[6](ABm[10][1])~=3005020578 then error(0x80e6) end
jxygX.Heartbeat:Connect(function()
local VSE=_Q7t.Character
local _bYt=VSE and VSE:FindFirstChild((ABm[8][104]))
local Thgt=VSE and VSE:FindFirstChildOfClass((ABm[8][105]))
if not VSE or not _bYt then return end
if FVTy then
VSE:SetAttribute((ABm[8][106]),_E2T0)
end
if _G.AutoParry and H302T:FindFirstChild((ABm[8][107]),((0x0==0x0)))then
local CdlBO=H302T:FindFirstChild((ABm[8][108]),((1<2)))
if CdlBO and(CdlBO.CFrame.Position-_bYt.Position).Magnitude<=(0x15d-0x155)and KSJ then
KSJ=((0x0==0x1))
local _ja4c=VSE:FindFirstChildOfClass((ABm[8][109]))
if _ja4c then _ja4c:Activate()end
task.delay((0.5+0x0),function()KSJ=((1<2))end)
end
end
if _G.AntiDeath and Thgt and Thgt.Health<_vInUW and not sRho.teleported then
sRho.teleported=(((0x1+0x0)==0x1))
sRho.lastPos=_bYt.CFrame
_bYt.CFrame=_v1a4V.CFrame+Vector3.new((0x0-0x0),(0x4*0x1+0x1),(0x0-0x0))
elseif _G.AntiDeath and Thgt and Thgt.Health>=((100+0x3b)-0x3b)and sRho.teleported then
_bYt.CFrame=sRho.lastPos
sRho.teleported=(((0x1-0x1)==0x2))
end
if _G.TeleportKill then
local oVKvY=nil
if VC68==(ABm[8][110])then
local _BfSL=math.huge
for rmEeN,aV1A in pairs(H302T.PLAYERS.ALIVE:GetChildren())do
if aV1A~=VSE and aV1A:FindFirstChild((ABm[8][111]))then
local _qA0T=(_bYt.Position-aV1A.HumanoidRootPart.Position).Magnitude
if _qA0T<_BfSL then _BfSL=_qA0T;oVKvY=aV1A end
end
end
else
oVKvY=H302T.PLAYERS.ALIVE:FindFirstChild(w0mA)
end
if oVKvY and oVKvY:FindFirstChild((ABm[8][112]))then
_bYt.CFrame=oVKvY.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(0x4-0x4),(0x71-0x6e))
end
end
if HTO then
local _BH4o=H302T.PLAYERS:FindFirstChild((ABm[8][113]))
if _BH4o and#_BH4o:GetChildren()>(0x30c-0x30c)then
local VJrG=_BH4o:GetChildren()[(0xc9-0xc8)]
if VJrG:FindFirstChildOfClass((ABm[8][114]))then
RoB.CameraSubject=VJrG:FindFirstChildOfClass((ABm[8][115]))
end
end
end
end)
H302T.DescendantAdded:Connect(function(_PBS)
task.wait((0.1*1.0))
if _PBS:IsA((ABm[8][116]))then
if Cp2YF then _PBS.HoldDuration=((0+0x156)-0x156)end
if tDv then _PBS.MaxActivationDistance=(0x7*0x2+0xb)end
end
if _PBS:IsA((ABm[8][117]))and sF5Y then
_PBS.Size=Vector3.new(B3d,B3d,B3d)
end
end)
