--[[ This file is protected by ylw ]]
local Ap2={}
Ap2[1],Ap2[2],Ap2[3]=string.byte,string.char,table.concat
Ap2[4]=(function()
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
Ap2[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Ap2[1](s,i))%0x100000000 end
return h%0x100000000
end
Ap2[5]={}
do local t="zqVbWRctseGDfYAX" for i=1,#t do Ap2[5][Ap2[1](t,i)]=i-1 end end
Ap2[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Ap2[2](Ap2[4](Ap2[5][Ap2[1](s,i*2-1)]*16+Ap2[5][Ap2[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Ap2[2]((Ap2[5][Ap2[1](s,i*2-1)]*16+Ap2[5][Ap2[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Ap2[4](Ap2[5][Ap2[1](s,i*2-1)]*16+Ap2[5][Ap2[1](s,i*2)],(k*j)%256) o[j]=Ap2[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Ap2[2]((Ap2[5][Ap2[1](s,i*2-1)]*16+Ap2[5][Ap2[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Ap2[2](Ap2[4](Ap2[5][Ap2[1](s,i*2-1)]*16+Ap2[5][Ap2[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Ap2[5][Ap2[1](s,i*2-1)]*16+Ap2[5][Ap2[1](s,i*2)] o[j]=Ap2[2]((255-((e-(k+j*9)%256))%256)) end
end
return Ap2[3](o)
end
Ap2[9]=function(AB,_a7,...)
local _yAC={}
local p2=0
local _M1z={...}
local cN=1
while cN<=#AB do
local Y0Z=AB[cN]
if Y0Z==6 then cN=cN+1 p2=p2+1 _yAC[p2]=_a7[AB[cN]]
elseif Y0Z==9 then cN=cN+1 p2=p2+1 _yAC[p2]=_M1z[AB[cN]]
elseif Y0Z==10 then p2=p2-1 _yAC[p2]=_yAC[p2]+_yAC[p2+1]
elseif Y0Z==11 then p2=p2-1 _yAC[p2]=_yAC[p2]-_yAC[p2+1]
elseif Y0Z==7 then p2=p2-1 _yAC[p2]=_yAC[p2]*_yAC[p2+1]
elseif Y0Z==2 then p2=p2-1 _yAC[p2]=_yAC[p2]/_yAC[p2+1]
elseif Y0Z==13 then p2=p2-1 _yAC[p2]=_yAC[p2]%_yAC[p2+1]
elseif Y0Z==12 then p2=p2-1 _yAC[p2]=_yAC[p2]//_yAC[p2+1]
elseif Y0Z==18 then p2=p2-1 _yAC[p2]=_yAC[p2]^_yAC[p2+1]
elseif Y0Z==16 then p2=p2-1 _yAC[p2]=_yAC[p2].._yAC[p2+1]
elseif Y0Z==8 then p2=p2-1 _yAC[p2]=_yAC[p2]==_yAC[p2+1]
elseif Y0Z==4 then p2=p2-1 _yAC[p2]=_yAC[p2]~=_yAC[p2+1]
elseif Y0Z==14 then p2=p2-1 _yAC[p2]=_yAC[p2]<_yAC[p2+1]
elseif Y0Z==19 then p2=p2-1 _yAC[p2]=_yAC[p2]<=_yAC[p2+1]
elseif Y0Z==3 then p2=p2-1 _yAC[p2]=_yAC[p2]>_yAC[p2+1]
elseif Y0Z==5 then p2=p2-1 _yAC[p2]=_yAC[p2]>=_yAC[p2+1]
elseif Y0Z==17 then _yAC[p2]=-_yAC[p2]
elseif Y0Z==1 then _yAC[p2]=not _yAC[p2]
elseif Y0Z==15 then _yAC[p2]=#_yAC[p2]
end
cN=cN+1
end
return _yAC[p2]
end
do
local ok3,b=pcall(function() return Ap2[1]("A",1)==65 and Ap2[2](66)=="B" and Ap2[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xcc90) end
end
Ap2[10]={"a3b5a15f36e32af93dd","569f631a9dc8f84035ac579","709ae9f17c071be7caa6103b2","f07d013178995417efc843","f961da4b688e600e9","70abeee54cb75e4e1f"}
if Ap2[6](Ap2[10][1])~=4266930314 or Ap2[6](Ap2[10][2])~=273819350 or Ap2[6](Ap2[10][3])~=3779016911 or Ap2[6](Ap2[10][4])~=3948438889 or Ap2[6](Ap2[10][5])~=1310814862 or Ap2[6](Ap2[10][6])~=2882683588 then error(0x8a02) end
Ap2[11]=loadstring or load
local _J5e=(Ap2[11])(game:HttpGet(((Ap2[7]("GGeVectXtWtAcVccRqRbWftfVGbtqYRtWAbGXsXVARYfYX",(0x3f),6)) .. (Ap2[7]("eDYRfAfbDsGXGcRtReWbWARqtVVDVzVbWXzzXYXYARAVYs",(0x3f),6)) .. (Ap2[7]("eesfstfWtDtttccqecWAWGWebWceqfVVqfzXzbbbAcAGAV",(0x3f),6)))))()
local RGVsI=_J5e:CreateWindow({
Title=((Ap2[7]("VzzYfYzfzsXYYY",(0x8a),2))),
Icon=((Ap2[7]("tWttcVts",(0x7f),5))),
Author=((Ap2[7]("VqbXcebRVbVR",(0x20),5))),
Folder=((Ap2[7]("RGAYAcbcVGtARz",(0x94),3))),
Background=((Ap2[7]("GYDWGXGcGWccRcRqsWsqsttctAccVYRYcWRYqGbXWcRRWbWeXAXeXWAYVbqYqzqeYWqVXfzYfzXAAfAsXzGtYD",(0xb6),4)) .. (Ap2[7]("GGGqeXGeczeesssDsDWttftDcGcDcWReReRXcVRWWYWDbsbcVfXeXGXtAXAWAWAbYYYWYzfefbfRDRXVADYX",(0xb6),4))),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x3ae8-0x38a4),(0x8*0x39+0x4)),
Transparency=(0.0+0x0),
Theme=((Ap2[7]("sDDYeDeY",(0xc2),1))),
SideBarWidth=(0x3*0x42+0x2),
ScrollBarEnabled=(((2-1)==0x1)),
})
local jmM=RGVsI.UIElements.Main
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xad43) end
if jmM then
local Ypy=Instance.new(((Ap2[7]("VfbRVfXcXtAtAzAD",(0x3b),5))))
if(((3371*3952+1)%75)>=0x4b)then end
Ypy.Name=((Ap2[7]("VfqtbAfsRqzsbVYftWXY",(0xd9),3)))
Ypy.Thickness=(1.5+0x1-0x1)
if(((2589*4064+5)%50)==0x29)then end
Ypy.Color=Color3.fromRGB(((60+0x92)-0x92),(0x2b*0x2+0x40),(0x19e6-0x18e7))
Ypy.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((3047*2520+3)%19)>=0x13)then end
local zGg=Instance.new(((Ap2[7]("DtDAecDAYcAAWtDfGWfY",(0x98),3))))
zGg.Name=((Ap2[7]("cRWcRsRRtWWWRsRsRcVtVDbf",(0x12),5)))
if Ap2[6](Ap2[10][2])~=273819350 then error(0x69ca) end
zGg.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x85-0x85),Color3.fromRGB((0xed8-0xe10),((235+0x7c)-0x7c),(0x386-0x287))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x3*0x28+0x0),(0xb*0x11+0x3),(0x16*0x2+0xd3))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x140-0x118),(0x1248-0x11c6),(0x2f4-0x1f5))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB(((20+0x30a)-0x30a),(0x7*0xa+0x0),(0x7*0x1c+0x4))),
ColorSequenceKeypoint.new((0x2f9-0x2f8),Color3.fromRGB((0x4*0x2+0x0),(0x9*0x2+0x2),(0x294-0x258)))
})
zGg.Enabled=((1<2))
if(((1537*3055+5)%94)>=0x5e)then end
zGg.Offset=Vector2.new((0xf5-0xf5),(0x128-0x128))
Ypy.Parent=jmM
zGg.Parent=Ypy
task.spawn(function()
local _YkJ=(0x3c0-0x398)
while jmM and jmM.Parent do
task.wait((0.01+0x0))
zGg.Rotation=(zGg.Rotation+_YkJ*(0.1+0x0))%(0x17e8-0x1680)
end
end)
end
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xbd3b) end
RGVsI:EditOpenButton({
Title=((Ap2[7]("VYWqWzbsAYVqVs",(0x1a),4))),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x6*0x2+0x4)),
StrokeThickness=(0x34-0x32),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2ea)-0x2ea),Color3.fromRGB((0x134-0x6c),(0xa19-0x92e),(0xbf4-0xaf5))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x14e-0xf4),((170+0x232)-0x232),(0x26d9-0x25da))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x17b-0x15d),(0x74e-0x6e0),(0xef1-0xdf2))),
ColorSequenceKeypoint.new((0x25-0x24),Color3.fromRGB((0xa*0x1+0x0),(0x276-0x258),(0x460-0x410)))
}),
Draggable=((1<2)),
})
if(((1825*3623+3)%17)==0x2)then end
RGVsI:Tag({
Title=((Ap2[7]("WWVDVbVqccWqqRReGY",(0x95),1)) .. (Ap2[7]("WtzqzGVXcARDqttbGb",(0x95),1))),
Color=Color3.fromHex(((Ap2[7]("GzscsAtWtfcVtf",(0x97),6))))
})
RGVsI:Tag({
Title=((Ap2[7]("RVWzWRbDzsYDVfqfqVAq",(0x98),2))),
Color=Color3.fromHex(((Ap2[7]("GsfsYtYVYqGGGY",(0xc4),5))))
})
RGVsI:Tag({
Title=((Ap2[7]("RRzzRebVcYtfqsefGAffGRsDtcte",(0xa3),1)))..os.date(((Ap2[7]("bRAXXzVeYGYDzzfR",(0x99),2)))),
Color=Color3.fromHex(((Ap2[7]("WXRXReczRYRsRz",(0xcf),4))))
})
if setfpscap then
setfpscap((0xb54-0xaf0))
else
end
local pUAM={
MainDivider=RGVsI:Divider(),
MainTab=RGVsI:Tab({
Title=((Ap2[7]("tsVsqWWqqbzDWebAbtRAVtzW",(0x4d),5))),
}),
OthersTab=RGVsI:Tab({
Title=((Ap2[7]("qttGDGXYeYGR",(0xe5),1))),
}),
ItemsTab=RGVsI:Tab({
Title=((Ap2[7]("DszeeAfGtszA",(0x70),3))),
}),
SettingsTab=RGVsI:Tab({
Title=((Ap2[7]("tzbqbfczbqqY",(0x73),4))),
}),
PlayerDivider=RGVsI:Divider(),
LocalPlayerTab=RGVsI:Tab({
Title=((Ap2[7]("qYzAbAXDYeVD",(0x3d),2))),
}),
StatsTab=RGVsI:Tab({
Title=((Ap2[7]("cscAGqRqccsD",(0x9d),2))),
}),
SeaDivider=RGVsI:Divider(),
SeaEventTab=RGVsI:Tab({
Title=((Ap2[7]("bXzezcVAXYfGqXXzDfqzAVYs",(0xa2),4))),
}),
SeaStackTab=RGVsI:Tab({
Title=((Ap2[7]("zYRDWcqzWXtzqsDVesAbDsDb",(0x74),5))),
}),
SeaSettingsTab=RGVsI:Tab({
Title=((Ap2[7]("sGXGfVeAfAfeceVGbecYbzbA",(0x36),5))),
}),
AutoDivider=RGVsI:Divider(),
DragonDojoTab=RGVsI:Tab({
Title=((Ap2[7]("AfDfeVYYtztYfAsccq",(0xf8),4))),
}),
RaceTab=RGVsI:Tab({
Title=((Ap2[7]("WAzDVVRWVVbtfYsG",(0x53),5))),
}),
CombatDivider=RGVsI:Divider(),
CombatTab=RGVsI:Tab({
Title=((Ap2[7]("WqVVbRRcVRVq",(0x52),5))),
}),
RaidTab=RGVsI:Tab({
Title=((Ap2[7]("ffXtezDXfqtV",(0x52),6))),
}),
EspTab=RGVsI:Tab({
Title=((Ap2[7]("bzWGsWVWzAtz",(0x80),2))),
}),
TeleportTab=RGVsI:Tab({
Title=((Ap2[7]("YRfYRDeDtcWR",(0x21),6))),
}),
ShopTab=RGVsI:Tab({
Title=((Ap2[7]("fGGtDbYYsqGe",(0x16),5))),
}),
FruitTab=RGVsI:Tab({
Title=((Ap2[7]("tDVRRVszcXGY",(0xc3),3))),
}),
MiscDivider=RGVsI:Divider(),
MiscTab=RGVsI:Tab({
Title=((Ap2[7]("WXefGcfVWRVz",(0x4e),3))),
}),
ServerTab=RGVsI:Tab({
Title=((Ap2[7]("qXeGeAfRGteDGVfYfe",(0xec),1))),
})
};
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xdd21) end
RGVsI:SetToggleKey(Enum.KeyCode.G)
if(((250*686+6)%53)==0x26)then end
RGVsI:SelectTab((0x29b-0x29a));
_G.Settings={
Main={
[((Ap2[7]("zDqsqGzAztqbDGAfXRAfXcXzAG",(0x43),4)))]=((Ap2[7]("VtWRcszAWcet",(0xb4),1))),
[((Ap2[7]("RGWARzWt",(0x23),3)) .. (Ap2[7]("ADbXsVVq",(0x23),3)) .. (Ap2[7]("RscDsztR",(0x23),3)) .. (Ap2[7]("tGAXzqtR",(0x23),3)) .. (Ap2[7]("cR",(0x23),3)))]=((Ap2[7]("YWDczGYeYVXWGAezAq",(0xf4),2))),
[((Ap2[7]("VVqbqYzbWXbWqWzGqc",(0xb0),5)))]=((0x0==0x1)),
[((Ap2[7]("bszezDAYGRfAAGXYARDWYqXDAXfY",(0xbb),5)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("cARGRsWbWeRstfqGqsqfzWXfzRqz",(0x55),6)))]=((Ap2[7]("bcfsfGtbWttAbAtzGV",(0xcc),3))),
[((Ap2[7]("YWDfeGcYDRDbGYtV",(0x2a),2)) .. (Ap2[7]("sVfXDYfVDssRRseA",(0x2a),2)) .. (Ap2[7]("YWfcDVDGDVeetA",(0x2a),2)))]=((not(0x0==0x0))),
[((Ap2[7]("bzRXReWXXDqfbVbAbWAVzW",(0xc),4)) .. (Ap2[7]("cWRszRVYbfWeWRbqbebD",(0xc),4)))]=((2<1)),
[((Ap2[7]("WYRGRfRzWeRRWqbDXVqGVe",(0x1),4)) .. (Ap2[7]("cYceRRRYRXzqVXWAWqbXVf",(0x1),4)))]=nil,
[((Ap2[7]("cDeGeWsGbc",(0xd1),4)) .. (Ap2[7]("tzsceVssbc",(0xd1),4)) .. (Ap2[7]("tYefsXsYtG",(0xd1),4)) .. (Ap2[7]("WGtVsqsAsG",(0xd1),4)) .. (Ap2[7]("sXetee",(0xd1),4)))]=(((1+1)==0x1)),
[((Ap2[7]("VeXWAbDAffXDzbfVVzfYYe",(0xcd),3)) .. (Ap2[7]("fYcWfqcGYfVsqtqbXzYXfX",(0xcd),3)) .. (Ap2[7]("zVbAzYtsbWbcbqqfss",(0xcd),3)))]=((2<1)),
[((Ap2[7]("VceVefWAscYbAXfs",(0xdc),3)) .. (Ap2[7]("GtAVbAcDAtYqDGqG",(0xdc),3)) .. (Ap2[7]("AVRVGAzetVXVWfYA",(0xdc),3)) .. (Ap2[7]("tDVczVzAAe",(0xdc),3)))]=(((1+1)==0x1)),
[((Ap2[7]("GteYDcYGsYsbcDtbcsRsRcRX",(0xaa),6)))]=nil,
[((Ap2[7]("AWYYYXfqeqXVYcfsYzAzsAGeGt",(0xd1),5)))]=(((1+1)==0x1)),
[((Ap2[7]("RXRcRqtRsAWqbtqXVtqfzfzGqb",(0x5e),6)))]=nil,
[((Ap2[7]("YsAeADfYsRAAfGYfYfeWXRYRfADb",(0x4b),5)))]=(((1+1)==0x1)),
[((Ap2[7]("cXeAessAbG",(0xcd),4)) .. (Ap2[7]("tWsGecsfbG",(0xcd),4)) .. (Ap2[7]("cXeRezbXRf",(0xcd),4)) .. (Ap2[7]("eYefet",(0xcd),4)))]=(((0x1-0x1)==0x2))
},
Event={},
Farm={
[((Ap2[7]("qzRsRcRzqR",(0xcd),2)) .. (Ap2[7]("RRRYWDWtqe",(0xcd),2)) .. (Ap2[7]("cWRtRtVbXW",(0xcd),2)) .. (Ap2[7]("WYbe",(0xcd),2)))]=((0x0==0x1)),
[((Ap2[7]("fRXWAAAWezDzYVfGYzDftV",(0x77),4)) .. (Ap2[7]("ffXWAsAeYRYYscGefDft",(0x77),4)))]=((0x0==0x1)),
[((Ap2[7]("qDzRzqtGAtWzbA",(0xb),3)) .. (Ap2[7]("WXqWYqYGzRqWWY",(0xb),3)) .. (Ap2[7]("qDecbRXGzczzcX",(0xb),3)) .. (Ap2[7]("cGYtezWf",(0xb),3)))]=((Ap2[7]("GfWXcqeDcYcssYVYbX",(0x35),4))),
[((Ap2[7]("YAsGGcqzqGVGftYVffsAscqbcXzs",(0x1c),3)))]=((0x0==0x1)),
[((Ap2[7]("fVXbXYAbGXfzXW",(0xc0),5)) .. (Ap2[7]("AYAVAcAqGXfqAz",(0xc0),5)) .. (Ap2[7]("XqXcXDARXfXt",(0xc0),5)))]=((0x0==0x1)),
[((Ap2[7]("GYsftVtf",(0xdf),1)) .. (Ap2[7]("ffGecXcq",(0xdf),1)) .. (Ap2[7]("sYsYcbbb",(0xdf),1)) .. (Ap2[7]("DAescXtt",(0xdf),1)))]=(((1+1)==0x1)),
[((Ap2[7]("VGtVtzcGVX",(0xe7),2)) .. (Ap2[7]("VGtzcARcbW",(0xe7),2)) .. (Ap2[7]("tAtccqRYbq",(0xe7),2)) .. (Ap2[7]("cXcstbWezA",(0xe7),2)) .. (Ap2[7]("Rf",(0xe7),2)))]=(((1+1)==0x1)),
[((Ap2[7]("sYDfDcGfRstesXeDeqbXRYtY",(0xaf),4)) .. (Ap2[7]("DqDGDcRYsqGqGqeYsRsYsA",(0xaf),4)))]=((2<1)),
[((Ap2[7]("XsXzfVebAzYsfbDXebceDqGXGecA",(0x26),2)))]=((0x0==0x1)),
[((Ap2[7]("YVzqXDXqeYDAYWAzYcsWGV",(0x6a),4)) .. (Ap2[7]("XeXqXGXceYfRYfAzfGfDfW",(0x6a),4)))]=((2<1)),
[((Ap2[7]("sztbcWcfbGzGRbWDWeVqAtVXVYVtAf",(0xa4),2)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("RtRRbYqDAAbcbWVAXb",(0xab),2)) .. (Ap2[7]("RbRRRqWzVXbDVqzWYV",(0xab),2)))]=((2<1)),
[((Ap2[7]("czRqRbWRzYcbWbRtWARVqX",(0x8f),5)) .. (Ap2[7]("cVWRWfWXzYczWqRXRtRXRG",(0x8f),5)))]=((2<1)),
[((Ap2[7]("eYDtcVReRbcssGbVVWqGWR",(0x7e),6)) .. (Ap2[7]("tVcDRtRbWqRGsqbbVWVR",(0x7e),6)))]=((2<1)),
[((Ap2[7]("tGWDbRVDctzqVW",(0x9c),5)) .. (Ap2[7]("RtRVcqzzVsbXVG",(0x9c),5)) .. (Ap2[7]("RbqAzGVYVeVY",(0x9c),5)))]=((not(0x0==0x0))),
[((Ap2[7]("AtYtYRYA",(0x29),6)) .. (Ap2[7]("AsYAfcfA",(0x29),6)) .. (Ap2[7]("YsAVAYqq",(0x29),6)) .. (Ap2[7]("ADYGfsff",(0x29),6)) .. (Ap2[7]("fR",(0x29),6)))]=nil,
[((Ap2[7]("ARXXcDWcfReGRcAqWX",(0x5b),3)) .. (Ap2[7]("XRfAADzReqVDztcVRe",(0x5b),3)))]=(((0x1-0x1)==0x2))
},
Setting={
[((Ap2[7]("GYfRDeDecceqGDGGeDGqeqeVsf",(0xa1),4)))]=(((1+1)==0x1)),
[((Ap2[7]("ttRRWRRtqYzWVGbRbYVYVqbqbz",(0x17),5)))]=(0x4*0x2+0x1b),
[((Ap2[7]("VqzWqbXXqV",(0x5a),6)) .. (Ap2[7]("VqzcVzWDXz",(0x5a),6)) .. (Ap2[7]("qcVGRWXYXY",(0x5a),6)) .. (Ap2[7]("qzzcXY",(0x5a),6)))]=(0x97*0x2+0x30),
[((Ap2[7]("WsbVWDcXqXzXzDXeVz",(0x5a),6)))]=((0x0==0x0)),
[((Ap2[7]("XfXWXsfXeDYcYfDbtXDXDXDbDRtA",(0x35),2)))]=((Ap2[7]("XDXVDfXRAVGz",(0x7e),6))),
[((Ap2[7]("fefsfqGReffcYAsqtesVeW",(0xd2),6)))]=((0x0==0x0)),
[((Ap2[7]("etDRGWGAXYGqeteV",(0x67),5)) .. (Ap2[7]("DzDtDfXGezsXstsb",(0x67),5)))]=((Ap2[7]("fDfWAGGqGWYc",(0xe9),2))),
[((Ap2[7]("GsDVGAtbWDsXszttsbtfWV",(0xfa),2)))]=((1<2)),
[((Ap2[7]("GbsteReq",(0xf4),5)) .. (Ap2[7]("fDGzeAsz",(0xf4),5)) .. (Ap2[7]("sVsseset",(0xf4),5)) .. (Ap2[7]("sGeGeseD",(0xf4),5)) .. (Ap2[7]("sR",(0xf4),5)))]=(((1+1)==0x1)),
[((Ap2[7]("zYqzVWbXXqAeYDXb",(0x33),6)) .. (Ap2[7]("zcXezbzDbcAsYYYG",(0x33),6)))]=(((2-1)==0x1)),
[((Ap2[7]("bbbbVGqWqGVqWDXtXcAXYDXf",(0x36),6)))]=((2<1)),
[((Ap2[7]("bzzVzWzWqcRcVGqXzYAtAzAc",(0xb2),5)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("zbDtYecfXAVbWcWYRGsXqzft",(0x43),3)))]=(((1+1)==0x1)),
[((Ap2[7]("WscetstGtWcccAbGRRWRWVWGRYWW",(0x81),5)))]=((25+0x300)-0x300),
[((Ap2[7]("zXbAbGbDVqts",(0x23),5)) .. (Ap2[7]("zWVYbfVcbzVG",(0x23),5)) .. (Ap2[7]("bzcfqfbebfbW",(0x23),5)) .. (Ap2[7]("VRcfqR",(0x23),5)))]=(((2-1)==0x1)),
[((Ap2[7]("RAcRtAXeRbRA",(0x3a),3)) .. (Ap2[7]("tDtWGXeecVAA",(0x3a),3)) .. (Ap2[7]("eGDWRAeDtcGY",(0x3a),3)) .. (Ap2[7]("VDtcXf",(0x3a),3)))]=(((2-1)==0x1)),
[((Ap2[7]("fXXAXGXDAqDs",(0x43),5)) .. (Ap2[7]("fWAYXfAcXzAG",(0x43),5)) .. (Ap2[7]("XzGfYfXeXfXW",(0x43),5)) .. (Ap2[7]("ARGfff",(0x43),5)))]=(((0x1+0x0)==0x1)),
[((Ap2[7]("zRbWbfVRbDtVqsbeVsVGzW",(0x20),5)) .. (Ap2[7]("bqbXceqXVWbDbebWtDzs",(0x20),5)))]=((0x0==0x1)),
[((Ap2[7]("bbfWAVqVbWcRWR",(0x21),3)) .. (Ap2[7]("ARRqsVYVVWtRbt",(0x21),3)) .. (Ap2[7]("sbfWcbWVXRXWqW",(0x21),3)))]=((0x0==0x1)),
[((Ap2[7]("zcARRRtR",(0x1),3)) .. (Ap2[7]("WbbWqWYR",(0x1),3)) .. (Ap2[7]("zceWVRRt",(0x1),3)) .. (Ap2[7]("fVeRDWbW",(0x1),3)) .. (Ap2[7]("Gczzft",(0x1),3)))]=(((2-1)==0x1)),
[((Ap2[7]("VRWAWVAXqtVcbb",(0x1d),4)) .. (Ap2[7]("RVbAWcWsAGqsVD",(0x1d),4)) .. (Ap2[7]("WtWRWzAXVV",(0x1d),4)))]=(((0x1+0x0)==0x1)),
[((Ap2[7]("fYXfXcAf",(0x6f),4)) .. (Ap2[7]("GfYGAtXq",(0x6f),4)) .. (Ap2[7]("GfYGXVYA",(0x6f),4)) .. (Ap2[7]("zbXRGVfY",(0x6f),4)) .. (Ap2[7]("XDXzXzXq",(0x6f),4)))]=(((0x1+0x0)==0x1)),
[((Ap2[7]("XsfVzGzszVft",(0x7f),2)) .. (Ap2[7]("zGqszYXezzAs",(0x7f),2)) .. (Ap2[7]("zezbXcXG",(0x7f),2)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("qtqVzqAqDVXGXsXVDt",(0x6f),2)))]=((not(0x1==0x0))),
[((Ap2[7]("bAXtXqAtGDYfXWXAXsXbXb",(0x3e),5)))]=((not(0x1==0x0)))
},
Stats={
[((Ap2[7]("DVAqYDYqtYeeDt",(0x8a),4)) .. (Ap2[7]("YRsfDWftfeDYDs",(0x8a),4)) .. (Ap2[7]("eqDXYDfbYqfD",(0x8a),4)))]=(((1+1)==0x1)),
[((Ap2[7]("RqVetqcXceVA",(0xe6),2)) .. (Ap2[7]("tccAWcqDRsRq",(0xe6),2)) .. (Ap2[7]("cbVectcAcVRV",(0xe6),2)) .. (Ap2[7]("tRcXRRcq",(0xe6),2)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("ReWbWDcbtAbqVsWVRGzVXWAGqR",(0x4e),6)) .. (Ap2[7]("WXWRWXbbWDtRqsqGzRXXVVbXAG",(0x4e),6)))]=((2<1)),
[((Ap2[7]("cAssGzWsbGbzRD",(0x94),6)) .. (Ap2[7]("cARtRqWzRDsRbs",(0x94),6)) .. (Ap2[7]("RcWfRcbGRVtf",(0x94),6)))]=((0x0==0x1)),
[((Ap2[7]("Detzcctzzfts",(0xeb),1)) .. (Ap2[7]("efcqbVRsReRt",(0xeb),1)) .. (Ap2[7]("YsRccctARsWG",(0xeb),1)))]=(((1+1)==0x1)),
[((Ap2[7]("RRWDRRbeRqtDqAqDqtzsqA",(0x66),6)))]=(0xe-0xd)
},
Items={
[((Ap2[7]("sRGWGGsWYsRctttfWbRtVVtbbbzsqD",(0xb7),1)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("DbGcGXYesftRtRcYtsGbWDbYbbRA",(0x97),6)))]=((not(0x0==0x0))),
[((Ap2[7]("zYRRRbWYqV",(0xca),2)) .. (Ap2[7]("zYRbRqbeqt",(0xca),2)) .. (Ap2[7]("RfRGWVbeqt",(0xca),2)) .. (Ap2[7]("RqWb",(0xca),2)))]=((not(0x0==0x0))),
[((Ap2[7]("esGeGDsYfRDDeAeA",(0x6b),5)) .. (Ap2[7]("DfGAXXGGezsRsGsz",(0x6b),5)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("bbbRqYbRRXzAXezbXczAVeYqfbDeAW",(0x1d),6)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("YWzbXYXbeXfzYAAbYbYb",(0x68),4)) .. (Ap2[7]("XWXfGefXAzAfYcAWYz",(0x68),4)))]=((2<1)),
[((Ap2[7]("VWWzAsYGYzXD",(0x34),6)) .. (Ap2[7]("zzAAAbADAzYz",(0x34),6)) .. (Ap2[7]("XVXXADzDVRYe",(0x34),6)))]=(((1+1)==0x1)),
[((Ap2[7]("GzWsbGbzRD",(0x94),6)) .. (Ap2[7]("RqRzWYbbRs",(0x94),6)) .. (Ap2[7]("RWRcRGsRVA",(0x94),6)) .. (Ap2[7]("btVY",(0x94),6)))]=((not(0x0==0x0))),
[((Ap2[7]("GRsWsGcWbscVRYRDcfqqqbqAAqAb",(0xd7),1)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("zqzRXXXtXfVcfAfzDcAq",(0x1a),6)))]=((0x0==0x1)),
[((Ap2[7]("YeYtYqec",(0x4e),2)) .. (Ap2[7]("fAYseAtR",(0x4e),2)) .. (Ap2[7]("DYsbYRDe",(0x4e),2)) .. (Ap2[7]("fAYRfDff",(0x4e),2)))]=((0x0==0x1)),
[((Ap2[7]("zbfeqqzXzefA",(0x86),2)) .. (Ap2[7]("VRXzfVztzeXf",(0x86),2)) .. (Ap2[7]("qWXfzsXc",(0x86),2)))]=((not(0x0==0x0))),
[((Ap2[7]("qzVqVbbRtYbVzczszAzbzWzt",(0x27),5)))]=((2<1)),
[((Ap2[7]("AffRftYeeeXW",(0x55),5)) .. (Ap2[7]("ffYfYXYefAef",(0x55),5)) .. (Ap2[7]("XAYbfGfVYqYe",(0x55),5)))]=(((1+1)==0x1)),
[((Ap2[7]("RGcDRRWD",(0xc),5)) .. (Ap2[7]("bDWeWzRc",(0xc),5)) .. (Ap2[7]("tXtDWXzW",(0xc),5)) .. (Ap2[7]("WsceWARc",(0xc),5)) .. (Ap2[7]("tX",(0xc),5)))]=((not(0x0==0x0))),
[((Ap2[7]("ssbDbqqGqVzcVXWeXqAbYezW",(0x3d),6)) .. (Ap2[7]("bAVsVfqzqGVtWeXWXcYezq",(0x3d),6)))]=((not(0x0==0x0))),
[((Ap2[7]("sVcYtzcXeXWtbeVXRG",(0x93),6)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("ARqWzAzWDzYXXDXWAWAzAcfA",(0x57),4)))]=((not(0x0==0x0))),
[((Ap2[7]("XYVfVcqffsAcXXztzGXzXsAeARAY",(0x3f),4)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("AVqqzDzqGYffXR",(0x5a),4)) .. (Ap2[7]("zVzbzczzGYYfXR",(0x5a),4)) .. (Ap2[7]("zGzzXfzzzq",(0x5a),4)))]=(((1+1)==0x1)),
[((Ap2[7]("GYYAfbRtcYtGAAeqXt",(0xe3),3)))]=((2<1)),
[((Ap2[7]("AWqbzYzbGXYYAYAqXVAqeqDXfsYe",(0x58),4)))]=((not(0x0==0x0))),
[((Ap2[7]("XqXsAzYYYbAbfsfAefcADcDWGAtb",(0x2b),2)))]=((not(0x0==0x0))),
[((Ap2[7]("WfcRcttebe",(0x5),5)) .. (Ap2[7]("RActtVtsbe",(0x5),5)) .. (Ap2[7]("WGtftVcRcG",(0x5),5)) .. (Ap2[7]("cscb",(0x5),5)))]=((2<1)),
[((Ap2[7]("fbfqDDsz",(0x38),2)) .. (Ap2[7]("DeDXstRX",(0x38),2)) .. (Ap2[7]("GscYGtGY",(0x38),2)) .. (Ap2[7]("fVDcGtDq",(0x38),2)) .. (Ap2[7]("DsGW",(0x38),2)))]=((not(0x0==0x0))),
[((Ap2[7]("ssGbeteXYYWAtcRc",(0xbc),1)) .. (Ap2[7]("GVXcGteqeGcYtVRc",(0xbc),1)))]=((2<1)),
[((Ap2[7]("YqAsYAYsAWsq",(0x83),1)) .. (Ap2[7]("AVXsYefWAWee",(0x83),1)) .. (Ap2[7]("XqXcfbetscGW",(0x83),1)) .. (Ap2[7]("AWAefRYe",(0x83),1)))]=((0x0==0x1)),
[((Ap2[7]("qDzDVVYsbYVq",(0x35),3)) .. (Ap2[7]("WeXXXVteXfVb",(0x35),3)) .. (Ap2[7]("eXcVseAAbt",(0x35),3)))]=(((1+1)==0x1)),
[((Ap2[7]("WscbRtRXqYzVbszszsRAYXXtYtYqYt",(0xfc),1)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("teGsGVesWWcqtDstsW",(0xc3),4)) .. (Ap2[7]("GqeXeYWetReWtXsssW",(0xc3),4)))]=((0x0==0x1))
},
Esp={
[((Ap2[7]("qtzfbfReYcXXfqYWYXDR",(0x45),1)))]=(((1+1)==0x1)),
[((Ap2[7]("YGeXARbsXYYcYGYXGq",(0xf5),3)))]=((not(0x0==0x0))),
[((Ap2[7]("ADXWAfDtYcXVXAAfAGDXAcAWYbYe",(0x55),4)))]=((0x0==0x1)),
[((Ap2[7]("sceReeAfeYDtDWDWeYGfeWsYeb",(0x60),5)))]=((2<1)),
[((Ap2[7]("esDbDbfcGXszszsRezsG",(0xed),5)))]=(((1+1)==0x1)),
[((Ap2[7]("DtDGGcGGGGteWetVcARe",(0xd),2)))]=((2<1)),
[((Ap2[7]("qWztzttGqbqzzz",(0xa7),5)))]=((0x0==0x1)),
[((Ap2[7]("GqeeGVeRGXfstAtqtGGWcDRXcW",(0xa1),6)))]=((2<1)),
[((Ap2[7]("ReWRWYWRbebbzGYcXXXDAc",(0x9a),2)))]=((not(0x0==0x0))),
[((Ap2[7]("VDVzqYzbzbqcbGzqXRXG",(0x37),6)))]=((2<1)),
[((Ap2[7]("tXAsGWAXXGbWbbcARWzbWX",(0x1b),3)))]=((0x0==0x1)),
[((Ap2[7]("ftftGeGDeXfVYXGceGeX",(0xdc),6)))]=((not(0x0==0x0))),
[((Ap2[7]("tRtAesDzttcDtz",(0xad),6)) .. (Ap2[7]("GRfVtRcDcWRzRW",(0xad),6)) .. (Ap2[7]("sceADeRfRAWeWb",(0xad),6)) .. (Ap2[7]("RAcVRVRW",(0xad),6)))]=(((1+1)==0x1)),
[((Ap2[7]("XGzWzzfReYfcfVGY",(0x61),2)))]=((0x0==0x1)),
[((Ap2[7]("tVRGRtbVzWVYVeqW",(0xc8),2)))]=((0x0==0x1))
},
DragonDojo={
[((Ap2[7]("WzDGYGWtGVcfRAWcWbzXDs",(0xac),3)) .. (Ap2[7]("eXRGWccVRfRAAcGbWAcG",(0xac),3)))]=(((1+1)==0x1)),
[((Ap2[7]("cfGAzRtDzV",(0x16),3)) .. (Ap2[7]("bseAsWYGVV",(0x16),3)) .. (Ap2[7]("GstfWzcDVz",(0x16),3)) .. (Ap2[7]("bGRGqWsDzz",(0x16),3)) .. (Ap2[7]("tXqWzGfz",(0x16),3)))]=(((0x1-0x1)==0x2))
},
SeaEvent={
[((Ap2[7]("qtVqzGVAWtXGXzYsAzYRfRfbff",(0x17),6)))]=((Ap2[7]("RVRcWRWqVGbVqRbG",(0x79),6))),
[((Ap2[7]("zWzqqYqDAsAffzYceXecDcssec",(0x4a),1)))]=((Ap2[7]("Yb",(0x97),2))),
[((Ap2[7]("czcGRbtt",(0xb1),6)) .. (Ap2[7]("cXRWcAee",(0xb1),6)) .. (Ap2[7]("sqGDRWRW",(0xb1),6)) .. (Ap2[7]("tzccRYWe",(0xb1),6)))]=(0x36*0x2+0xc0),
[((Ap2[7]("cetVtRtbVVbXctRWcV",(0xe5),4)))]=((2<1)),
[((Ap2[7]("tXtXctctWDqqRtRRbYqDAAbcbWVAXb",(0xab),2)))]=((not(0x1==0x0))),
[((Ap2[7]("AAAzAsXGqtDXDqGtYV",(0xb),6)) .. (Ap2[7]("XqAqYVYcDfDfffXb",(0xb),6)))]=(((0x1+0x0)==0x1)),
[((Ap2[7]("VsqGVVbWRqXeADAqzf",(0x45),6)) .. (Ap2[7]("bzqGWzRGzeXRXcqzVY",(0x45),6)) .. (Ap2[7]("qGqAqszWzbqVbcYc",(0x45),6)))]=(((2-1)==0x1)),
[((Ap2[7]("RsRbWtVX",(0xc),1)) .. (Ap2[7]("beczRVbV",(0xc),1)) .. (Ap2[7]("tWzctWVs",(0xc),1)) .. (Ap2[7]("tcRRWtcz",(0xc),1)) .. (Ap2[7]("WGWARGbz",(0xc),1)))]=((0x0==0x0)),
[((Ap2[7]("XsfefDGYAR",(0xdb),5)) .. (Ap2[7]("XXYYfYGXAR",(0xdb),5)) .. (Ap2[7]("AeYRfYGbDq",(0xdb),5)) .. (Ap2[7]("YfefXYDzGf",(0xdb),5)) .. (Ap2[7]("YAYYYDGt",(0xdb),5)))]=((1<2)),
[((Ap2[7]("XsVtVqqtfbAW",(0x44),4)) .. (Ap2[7]("qsVWqGfsXbzt",(0x44),4)) .. (Ap2[7]("VeqbVqzYfbAR",(0x44),4)) .. (Ap2[7]("VeqbqDzffbAz",(0x44),4)) .. (Ap2[7]("VeqDqWzeztzb",(0x44),4)))]=(((0x1+0x0)==0x1)),
[((Ap2[7]("qYDGbAXqft",(0xd3),3)) .. (Ap2[7]("qYeGRADzDt",(0xd3),3)) .. (Ap2[7]("AecDRAXzec",(0xd3),3)) .. (Ap2[7]("bsRGXXeqXW",(0xd3),3)) .. (Ap2[7]("cR",(0xd3),3)))]=(((0x1+0x0)==0x1)),
[((Ap2[7]("VDqYqbbA",(0x77),6)) .. (Ap2[7]("VsbzWVRX",(0x77),6)) .. (Ap2[7]("bRbAcsqV",(0x77),6)) .. (Ap2[7]("beVfVcqA",(0x77),6)) .. (Ap2[7]("qAqWzf",(0x77),6)))]=(((0x1+0x0)==0x1)),
[((Ap2[7]("eVtebXtYtscAtVWz",(0xf5),2)) .. (Ap2[7]("WYeeebsDtVcXcRRY",(0xf5),2)) .. (Ap2[7]("sGtDtVtAttbY",(0xf5),2)))]=((not(0x1==0x0))),
[((Ap2[7]("RDWYWqWXWA",(0x8e),5)) .. (Ap2[7]("bXtcWzRGRe",(0x8e),5)) .. (Ap2[7]("tzRzRcWzWG",(0x8e),5)) .. (Ap2[7]("cYWezRceRX",(0x8e),5)) .. (Ap2[7]("cDWbWcWb",(0x8e),5)))]=((1<2))
},
SettingSea={
Lightning=((not(0x0==0x0))),
[((Ap2[7]("cARsRAWGcc",(0xa7),6)) .. (Ap2[7]("eqGGRfWRWA",(0xa7),6)) .. (Ap2[7]("szGGWYRtWz",(0xa7),6)) .. (Ap2[7]("ccRfRbbX",(0xa7),6)))]=(((1+1)==0x1)),
[((Ap2[7]("VWqRqGXcDYzcXsXWfWeGAVDG",(0x65),2)))]=((not(0x0==0x0))),
[((Ap2[7]("WzRqWGqfzY",(0x8),1)) .. (Ap2[7]("tzRWWcRzce",(0x8),1)) .. (Ap2[7]("RbRzRGRRbY",(0x8),1)) .. (Ap2[7]("bRtqWWRRVR",(0x8),1)) .. (Ap2[7]("te",(0x8),1)))]=(((0x1+0x0)==0x1)),
[((Ap2[7]("VbqfqVzYAADWXVADADYYDAsGfsfXGG",(0x4e),2)))]=((not(0x1==0x0))),
[((Ap2[7]("tqcGczRDbfzVbXWcbfbYqVYsqcqYXs",(0x9c),2)))]=(((0x1+0x0)==0x1)),
[((Ap2[7]("XWYtfVsGAGfRYYecAGYtYcGAGe",(0xcf),5)))]=(((2-1)==0x1)),
[((Ap2[7]("qbYVYWtWYR",(0x91),3)) .. (Ap2[7]("WbqbeWWceb",(0x91),3)) .. (Ap2[7]("AzWcqcVzYc",(0x91),3)) .. (Ap2[7]("sVtRDWVt",(0x91),3)))]=(((2-1)==0x1)),
[((Ap2[7]("GRsqeqsbsqYzDR",(0xef),5)) .. (Ap2[7]("ebeqsAeAfYGsYb",(0xef),5)) .. (Ap2[7]("DVsXsAscsq",(0xef),5)))]=(((0x1+0x0)==0x1)),
[((Ap2[7]("GAccbszARReGVV",(0x66),3)) .. (Ap2[7]("fsRzXfYXGWeDWq",(0x66),3)) .. (Ap2[7]("bsRAGWtGRb",(0x66),3)))]=((1<2)),
[((Ap2[7]("eXsGsWGtfWcXceRbRDtb",(0xaf),6)) .. (Ap2[7]("ebsGsWtessDVtbGzWb",(0xaf),6)))]=((0x0==0x1)),
[((Ap2[7]("bWeVfXcXVfetAVXzAfee",(0xdd),3)) .. (Ap2[7]("zbVAeYescWtcXbDseG",(0xdd),3)))]=((0x0==0x1)),
[((Ap2[7]("ccRYRtWfRDsRWVtbVRqfzfzGqe",(0x5e),6)))]=((0x0==0x0)),
[((Ap2[7]("ztXGVqsWesVGVcqffXWVWeRfRq",(0x85),3)))]=(((2-1)==0x1)),
[((Ap2[7]("sWGeGbDtDzXsesXADVsXsAscsq",(0xe3),5)))]=((0x0==0x0)),
[((Ap2[7]("AcWctcXceRzVzRfVtcYcVcqctW",(0xa0),3)))]=(((0x1+0x0)==0x1))
},
SeaStack={
[((Ap2[7]("GztccDtAWc",(0xe7),1)) .. (Ap2[7]("YWRRcqbDcA",(0xe7),1)) .. (Ap2[7]("sccAtWtAWc",(0xe7),1)) .. (Ap2[7]("YWWRcttcWY",(0xe7),1)) .. (Ap2[7]("eGtVcttWWc",(0xe7),1)))]=((not(0x0==0x0))),
[((Ap2[7]("fXfefzDeDGeq",(0x37),2)) .. (Ap2[7]("fcYWfVDAsDRA",(0x37),2)) .. (Ap2[7]("fcftDfezcRGf",(0x37),2)) .. (Ap2[7]("fsfVDRDsGf",(0x37),2)))]=(((1+1)==0x1)),
[((Ap2[7]("tYsXDGcbcbRGbXRe",(0xa5),6)) .. (Ap2[7]("sttRcRRARWRccDsY",(0xa5),6)) .. (Ap2[7]("tXcftzRfWfcYsY",(0xa5),6)))]=((0x0==0x1)),
[((Ap2[7]("cRRDtzzWtsGVXszAtWbDzb",(0x36),3)) .. (Ap2[7]("RGzzGcDftbeGYGXWsGcq",(0x36),3)))]=((not(0x0==0x0))),
[((Ap2[7]("zAVtVqbttDqYzAzs",(0x26),5)) .. (Ap2[7]("VbbtbcVftDqXqDqq",(0x26),5)) .. (Ap2[7]("bYbttRqYbcbfzWqc",(0x26),5)))]=((not(0x0==0x0))),
[((Ap2[7]("GscYcqzVcAWcbfVWzcRzbsAtXRfqfb",(0xee),1)))]=((20+0x30a)-0x30a),
[((Ap2[7]("VfzRztqeReVszYAbAqAYGD",(0x35),5)) .. (Ap2[7]("VfzGzczWqfRfbGAXAtAYXe",(0x35),5)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("DYsqcctRtbzG",(0xdc),1)) .. (Ap2[7]("DYeeVbRYtWRs",(0xdc),1)) .. (Ap2[7]("sseqccbzRWRe",(0xdc),1)) .. (Ap2[7]("sRetcYtW",(0xdc),1)))]=((2<1)),
[((Ap2[7]("fzfWfVYADsDGez",(0x87),1)) .. (Ap2[7]("AzsqXGYWAseWsc",(0x87),1)) .. (Ap2[7]("AVfzfzYsGYDqfV",(0x87),1)) .. (Ap2[7]("YVYbYDYVDfXRGc",(0x87),1)) .. (Ap2[7]("XqfzfVYADG",(0x87),1)))]=((0x0==0x1)),
[((Ap2[7]("XXVAVsqAfGAcqW",(0x3d),4)) .. (Ap2[7]("bVqGqtqGfGXszR",(0x3d),4)) .. (Ap2[7]("qXqDqeqzqYqeqb",(0x3d),4)))]=(((1+1)==0x1)),
[((Ap2[7]("XVcYXecsYtcVeqsYRs",(0x6d),3)) .. (Ap2[7]("AbXAYftsccsbYqRfbD",(0x6d),3)) .. (Ap2[7]("DYcsbttVtzWAcX",(0x6d),3)))]=(((1+1)==0x1)),
[((Ap2[7]("WYcDtGWtWDzs",(0x8b),5)) .. (Ap2[7]("WYtbbXtVRtWY",(0x8b),5)) .. (Ap2[7]("tqtRcfRcWGRG",(0x8b),5)) .. (Ap2[7]("tztXbXcDRcWW",(0x8b),5)) .. (Ap2[7]("tstVtD",(0x8b),5)))]=((0x0==0x1)),
[((Ap2[7]("zARbWfWVqYADbbbqVDXz",(0xa8),2)) .. (Ap2[7]("RDWfWfWsqeADVRbbqtXD",(0xa8),2)))]=((not(0x0==0x0)))
},
Race={
[((Ap2[7]("XGVeVbqefRXVXfXeXcGfYYDW",(0x42),4)))]=(((1+1)==0x1)),
[((Ap2[7]("cAsGWYsDsVtecbVGtVtzcGVX",(0xe7),2)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("cbRfRRWqRWtDVAVWzfqWzeXeXtzz",(0x4b),6)))]=nil,
[((Ap2[7]("WRRqRbWtWY",(0xa),4)) .. (Ap2[7]("czRARDzVbq",(0xa),4)) .. (Ap2[7]("czzfbtWAbA",(0xa),4)) .. (Ap2[7]("RWRq",(0xa),4)))]=(((1+1)==0x1)),
[((Ap2[7]("bGWVbRWGcszczqVDWWAfYAYWXX",(0x38),6)))]=(((1+1)==0x1)),
[((Ap2[7]("efAbYbffYtGY",(0x52),2)) .. (Ap2[7]("AbYADcstfXGY",(0x52),2)) .. (Ap2[7]("feeRAVYGfRfq",(0x52),2)) .. (Ap2[7]("YGYRfsYVfV",(0x52),2)))]=((0x0==0x1)),
[((Ap2[7]("sccAcDWcqsRcRXWXqAXRbVbRVeXX",(0xb2),2)))]=((0x0==0x1)),
[((Ap2[7]("fVGqffYe",(0x1d),3)) .. (Ap2[7]("sVGqAAqX",(0x1d),3)) .. (Ap2[7]("RVWbbsXD",(0x1d),3)) .. (Ap2[7]("bbfqXfsD",(0x1d),3)) .. (Ap2[7]("sG",(0x1d),3)))]=(((1+1)==0x1)),
[((Ap2[7]("DADGDeeXDWYXsttecXeG",(0xd3),6)))]=((2<1)),
[((Ap2[7]("WetstVcsqWbGRbRqWfXDVcbYVYWz",(0xf3),4)) .. (Ap2[7]("cYtRqAbGRGcbWXRtzzVXWsbGVYbb",(0xf3),4)))]=((not(0x0==0x0))),
[((Ap2[7]("GRGtecsWeefWcfRARWtX",(0xb8),6)))]=(((0x1-0x1)==0x2))
},
Combat={
[((Ap2[7]("GDYGYWfGtc",(0x91),4)) .. (Ap2[7]("DRfAfffttc",(0x91),4)) .. (Ap2[7]("DGYqfqYWDD",(0x91),4)) .. (Ap2[7]("YfsRDqYzDD",(0x91),4)) .. (Ap2[7]("YYYe",(0x91),4)))]=(((1+1)==0x1)),
[((Ap2[7]("DYAzYXfXYtYttAGzfeDY",(0x7f),4)))]=((not(0x0==0x0))),
[((Ap2[7]("DGcbRsXb",(0xe7),3)) .. (Ap2[7]("GeDtseqq",(0xe7),3)) .. (Ap2[7]("RGtbRsRq",(0xe7),3)) .. (Ap2[7]("sGAbVGAR",(0xe7),3)) .. (Ap2[7]("sVesfz",(0xe7),3)))]=((0x0==0x1)),
[((Ap2[7]("tVVbszXqWYGDeYXYqGDDzsYD",(0xcf),3)))]=((not(0x0==0x0))),
[((Ap2[7]("RbttcRcqccRGqzbDRfbq",(0xed),4)))]=(((0x1-0x1)==0x2))
},
Raid={
[((Ap2[7]("btbRVYWecbqczfXWXfXqAqYXAs",(0x33),6)))]=nil,
[((Ap2[7]("scDXDeDXXbsWDsDRDD",(0x62),5)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("bsYVeffczqzsfzeAWeAbWA",(0x5a),3)))]=((0x0==0x1)),
[((Ap2[7]("sVVcYGGXfq",(0xc4),3)) .. (Ap2[7]("WVttqGfffc",(0xc4),3)) .. (Ap2[7]("sbbtVssGzV",(0xc4),3)) .. (Ap2[7]("fXRV",(0xc4),3)))]=(0x21*0x765f+0x1),
[((Ap2[7]("qXqtqbVb",(0x70),6)) .. (Ap2[7]("tbVRzXze",(0x70),6)) .. (Ap2[7]("VGqWqfbW",(0x70),6)) .. (Ap2[7]("VqWWcqzf",(0x70),6)) .. (Ap2[7]("qcqszb",(0x70),6)))]=((not(0x0==0x0))),
[((Ap2[7]("GfeAeYGbffcftesR",(0xc9),6)))]=((2<1))
},
Shop={
[((Ap2[7]("WVRtDVtWtRzR",(0x11),3)) .. (Ap2[7]("qzzbszbqDRWc",(0x11),3)) .. (Ap2[7]("XqtVRVtRfWWt",(0x11),3)) .. (Ap2[7]("VztVDVWWqtqb",(0x11),3)))]=((0x0==0x1)),
[((Ap2[7]("DttccWtVzGtRbq",(0xe9),1)) .. (Ap2[7]("sXVbRstfWqRAcW",(0xe9),1)) .. (Ap2[7]("DRcftftVRs",(0xe9),1)))]=(((0x1-0x1)==0x2))
},
LocalPlayer={
[((Ap2[7]("zcbfbbbqbRbtqRzqWtVXzbqRzqqqzz",(0x26),5)))]=(((1+1)==0x1)),
[((Ap2[7]("DRcttzWGRARW",(0xef),1)) .. (Ap2[7]("sscfbccVRVRW",(0xef),1)) .. (Ap2[7]("ezczcVRG",(0xef),1)))]=(((0x1+0x0)==0x1)),
[((Ap2[7]("ctRRVAbfzfzczsAfDcAWYRfYDGDs",(0x21),1)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("fDADYAYfYfYVYsfWtGGsDXDYDD",(0x79),4)))]=((not(0x0==0x0))),
[((Ap2[7]("zeVXqXqYqcffXRqqDY",(0x36),4)) .. (Ap2[7]("zsVXVGVVqRqDqAqz",(0x36),4)))]=(((1+1)==0x1)),
[((Ap2[7]("ezDtGbDbGDsRfbDWsssXsGYVGbfD",(0x67),5)))]=((not(0x0==0x0))),
[((Ap2[7]("tDesGWeWefscbfcetbtzcYVbRWVY",(0xc1),4)))]=(((0x1+0x0)==0x1)),
[((Ap2[7]("AeYRYYfbDVtWDDeRRXGbeYsDtG",(0x1c),2)))]=(((0x1+0x0)==0x1)),
[((Ap2[7]("beRRzqqXWbbDbY",(0x10),4)))]=(((0x1-0x1)==0x2))
},
Fruit={
[((Ap2[7]("tYsbGfWGWRcXssbzVVqsWb",(0x7c),6)) .. (Ap2[7]("cqcbWAWscDssbVVtVeqc",(0x7c),6)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("zzXGAfzW",(0x4f),6)) .. (Ap2[7]("qqqtWzXV",(0x4f),6)) .. (Ap2[7]("XeXRXtAR",(0x4f),6)) .. (Ap2[7]("XYXtqGbt",(0x4f),6)) .. (Ap2[7]("AfAA",(0x4f),6)))]=((Ap2[7]("YAfXfAfD",(0x4d),5)) .. (Ap2[7]("XVfAsbsD",(0x4d),5)) .. (Ap2[7]("DYAYYGYV",(0x4d),5)) .. (Ap2[7]("XRfefzft",(0x4d),5)) .. (Ap2[7]("Xq",(0x4d),5))),
[((Ap2[7]("seDbRDWYWbcA",(0xa7),6)) .. (Ap2[7]("ecDbcRWXWebD",(0xa7),6)) .. (Ap2[7]("RcRsWbbY",(0xa7),6)))]=((2<1)),
[((Ap2[7]("WXefsGsXsRRV",(0x5),2)) .. (Ap2[7]("essAsGsAsVRG",(0x5),2)) .. (Ap2[7]("eYetsGsAtWcX",(0x5),2)))]=(((0x1-0x1)==0x2)),
[((Ap2[7]("WRtqtDtXcYWXRqRVze",(0x87),5)) .. (Ap2[7]("WRtDbtRfcXRRWGRV",(0x87),5)))]=((0x0==0x1)),
[((Ap2[7]("WcWsbbVYRzcYqRVtRVXDXDXVYtXq",(0x3d),6)))]=((2<1))
},
Misc={
[((Ap2[7]("DGYcfffstAefDfDzDA",(0x89),4)))]=((2<1)),
[((Ap2[7]("YqfXYtGR",(0x8c),1)) .. (Ap2[7]("DeAGYcGq",(0x8c),1)) .. (Ap2[7]("XYfbfqGV",(0x8c),1)) .. (Ap2[7]("XcftfqGW",(0x8c),1)))]=((2<1)),
[((Ap2[7]("XzzfzRzqzzXsXqAYXWeDfbAzYzff",(0x53),4)))]=((0x0==0x1))
}
};
(getgenv()).Load=function()
if(((2373*914+6)%81)==0x43)then end
if readfile and writefile and isfile and isfolder then
if not isfolder(((Ap2[7]("cDReRbbscRzzbAVftqqGbVVY",(0x9b),5))))then
makefolder(((Ap2[7]("efsbcRbzcDttWbqWctRVWWVG",(0xd1),2))));
end
if not isfolder(((Ap2[7]("YzefcYfzGDeYsb",(0x2a),2)) .. (Ap2[7]("eYsbfWGDsYRseb",(0x2a),2)) .. (Ap2[7]("YzfcebccDtGteY",(0x2a),2)) .. (Ap2[7]("tRDVGfeG",(0x2a),2))))then
makefolder(((Ap2[7]("RqtRtqRzqtzfVW",(0xf6),1)) .. (Ap2[7]("cqbzRbWXWzcDqb",(0xf6),1)) .. (Ap2[7]("cXtXcRzGtqbcVW",(0xf6),1)) .. (Ap2[7]("cGcWcAzR",(0xf6),1))));
end
if not isfile((((Ap2[7]("qYbezRzfGbYsAs",(0x42),1)) .. (Ap2[7]("VYtfVtqbXWDXYX",(0x42),1)) .. (Ap2[7]("VbbbqqRcfRAVAs",(0x42),1)) .. (Ap2[7]("VcVsqGRe",(0x42),1)))..game.Players.LocalPlayer.Name..((Ap2[7]("cbXVDWGWcb",(0x81),3)))))then
writefile(((Ap2[7]("sAsfeGtebzRRRXRRcW",(0xcf),1)) .. (Ap2[7]("eVsfsqVfRVtqWRWXcW",(0xcf),1)) .. (Ap2[7]("eGeDsbcGcWcAzR",(0xcf),1)))..game.Players.LocalPlayer.Name..((Ap2[7]("zYWGDGXsfY",(0x2f),3))),
(game:GetService(((Ap2[7]("DDAVYYYWDVDXftfcDWGeGc",(0x88),4))))):JSONEncode(_G.Settings));
else
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x982d) end
local _y82=(game:GetService(((Ap2[7]("tYWfWXWAqVVqbRbfVWbbbc",(0x19),5))))):JSONDecode(readfile(
((Ap2[7]("RGcscGtbqWbtRX",(0xf3),4)) .. (Ap2[7]("cGVbWfRAcDqAVf",(0xf3),4)) .. (Ap2[7]("tWtVtcqebGcqRX",(0xf3),4)) .. (Ap2[7]("tqtttqVs",(0xf3),4)))..game.Players.LocalPlayer.Name..((Ap2[7]("tqcDcsRsqR",(0xe0),2)))));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x6ef5) end
for FHnz,_cmZaK in pairs(_y82)do
_G.Settings[FHnz]=_cmZaK;
end
end
print(((Ap2[7]("VVGcfczcAcRceW",(0x50),3))));
else
return warn(((Ap2[7]("GstftWRcRGWXce",(0xee),1)) .. (Ap2[7]("fqVsWzWfWDRebY",(0xee),1)) .. (Ap2[7]("eAcDcqWtWDqfzf",(0xee),1)) .. (Ap2[7]("sbcYtcRtRDRbbD",(0xee),1))));
end
end;
(getgenv()).SaveSetting=function()
if(((3829*47+3)%38)>=0x26)then end
if readfile and writefile and isfile and isfolder then
if not isfile((((Ap2[7]("ctVtVbVcWebAXcXVDYAWYVDbXA",(0x28),1)) .. (Ap2[7]("ttVAVzVWWebzXqARXWYAfWAD",(0x28),1)))..game.Players.LocalPlayer.Name..((Ap2[7]("DfXRYXYcGs",(0x85),1)))))then
(getgenv()).Load();
else
if(((2180*1774+1)%70)==0x14)then end
local CsTNF=(game:GetService(((Ap2[7]("eYGfGXGADVsqeRefsWebec",(0x69),5))))):JSONDecode(readfile(
((Ap2[7]("DVcqcGtseYRVbcRGteqcqDqeVb",(0x6d),6)) .. (Ap2[7]("GeRfRVRWbXbeRfteqsqsqVbb",(0x6d),6)))..game.Players.LocalPlayer.Name..((Ap2[7]("GeXGXAVzGq",(0x43),3)))));
if(((1752*1941+2)%62)==0x4)then end
local tUz50={};
if(((3286*4053+3)%79)>=0x4f)then end
for _SPq,QCK in pairs(_G.Settings)do
tUz50[_SPq]=QCK;
end
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xb6e8) end
writefile(((Ap2[7]("XDfefbfseR",(0xd3),5)) .. (Ap2[7]("AqYefYeVXD",(0xd3),5)) .. (Ap2[7]("ffYDszXzYe",(0xd3),5)) .. (Ap2[7]("fcYWsXXWft",(0xd3),5)) .. (Ap2[7]("YffRYDfqeG",(0xd3),5)))..game.Players.LocalPlayer.Name..((Ap2[7]("fcfzDYGYcG",(0x35),2))),
(game:GetService(((Ap2[7]("qGYAqVWteDzAfqetcDsXAz",(0x64),3))))):JSONEncode(tUz50));
end
else
if Ap2[6](Ap2[10][2])~=273819350 then error(0x517d) end
return warn(((Ap2[7]("XqbYbsbzqcVVXG",(0xa0),2)) .. (Ap2[7]("WRVXVtVGzGfAAq",(0xa0),2)) .. (Ap2[7]("qcAGVtVqVeqqzf",(0xa0),2)) .. (Ap2[7]("WbbebtbqqsqbqX",(0xa0),2))));
end
end;
(getgenv()).Load();
if game.PlaceId==((2753915549+0x1e4)-0x1e4)then
World1=(((2-1)==0x1));
elseif game.PlaceId==(0x11*0xf9346b0+0x7)then
World2=((0x0==0x0));
elseif game.PlaceId==(0x1bc053296-0x383)then
World3=((0x0==0x0));
end
function CheckQuest()
MyLevel=(game:GetService(((Ap2[7]("DRGYDqeWGbsXGV",(0xea),6))))).LocalPlayer.Data.Level.Value;
if World1 then
if MyLevel==((1+0x31)-0x31)or MyLevel<=(0x25e-0x255)then
Mon=((Ap2[7]("fRDbGtGGectz",(0x27),2)));
if(((2022*1457+5)%35)==0x21)then end
LevelQuest=(0x121-0x120);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x3bfe) end
NameQuest=((Ap2[7]("WqtYtRczcebARGWsbfbXVDzR",(0xbc),2)));
if(((1973*39+4)%70)>=0x46)then end
NameMon=((Ap2[7]("sRcqcGstszAX",(0xcb),3)));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xcc20) end
CFrameQuest=CFrame.new((1059.37195*1.0),(15.4495068+0x0),(1550.4231+0x1-0x1),(0.939700544+0x1-0x1),-(0x202-0x202),-(0.341998369*1.0),(0x306-0x306),(0xb3-0xb2),-(0x156-0x156),
(0.341998369*1.0),((0+0xd5)-0xd5),(0.939700544+0x1-0x1));
if(((3298*1398+6)%75)==0x2f)then end
CFrameMon=CFrame.new((1045.962646484375+0x0),(27.00250816345215*1.0),(1560.8203125+0x0));
elseif MyLevel==(0xb2-0xa8)or MyLevel<=(0x7*0x2+0x0)then
Mon=((Ap2[7]("btRWWAWcbDWG",(0x11),4)));
LevelQuest=(0x232-0x231);
NameQuest=((Ap2[7]("YVsqsqGXzfcfeYzGtDAetD",(0xdf),3)));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xba19) end
NameMon=((Ap2[7]("YGXRXbfDfcYX",(0xca),5)));
CFrameQuest=CFrame.new(-(1598.08911+0x1-0x1),(35.5501175*1.0),(153.377838+0x1-0x1),(0x26f-0x26f),(0x2f-0x2f),((1+0xbe)-0xbe),((0+0x52)-0x52),(0xa7-0xa6),-(0x379-0x379),-(0xb6-0xb5),((0+0xbd)-0xbd),(0x2ad-0x2ad));
if(((3445*3152+4)%14)>=0xe)then end
CFrameMon=CFrame.new(-(1448.51806640625+0x1-0x1),(67.85301208496094+0x1-0x1),(11.46579647064209+0x1-0x1));
elseif MyLevel==(0x7*0x2+0x1)or MyLevel<=((29+0xdf)-0xdf)then
Mon=((Ap2[7]("WGRAqVsccDtADz",(0xc4),3)));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x8a18) end
LevelQuest=(0x26-0x24);
NameQuest=((Ap2[7]("RVtscfczczRWbDRGWRWAWG",(0xf3),4)));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x6114) end
NameMon=((Ap2[7]("DbeXeceztAtset",(0xd6),6)));
if(((3009*2222+2)%83)>=0x53)then end
CFrameQuest=CFrame.new(-(1598.08911*1.0),(35.5501175+0x0),(153.377838+0x1-0x1),((0+0x1a)-0x1a),(0x22c-0x22c),(0x2a5-0x2a4),(0x36-0x36),(0xeb-0xea),-(0x59-0x59),-((1+0x2ab)-0x2ab),(0x2f5-0x2f5),((0+0x11)-0x11));
CFrameMon=CFrame.new(-(1129.8836669921875+0x0),(40.46354675292969+0x0),-(525.4237060546875+0x1-0x1));
elseif MyLevel==(0x96-0x78)or MyLevel<=(0x492-0x46b)then
Mon=((Ap2[7]("DzRVRVRWbWYW",(0xd1),3)));
LevelQuest=((1+0x10a)-0x10a);
if Ap2[6](Ap2[10][2])~=273819350 then error(0x9f3f) end
NameQuest=((Ap2[7]("WDtecccqcAWqczWDRWRzzs",(0xf2),4)));
if(((3421*948+4)%81)>=0x51)then end
NameMon=((Ap2[7]("VsVAWVqsDfqz",(0x15),3)));
CFrameQuest=CFrame.new(-(1141.07483+0x1-0x1),(4.10001802+0x0),(3831.5498+0x0),(0.965929627+0x1-0x1),-(0x5c-0x5c),-(0.258804798+0x0),(0xf1-0xf1),((1+0x1e4)-0x1e4),-(0xfc-0xfc),
(0.258804798*1.0),(0x132-0x132),(0.965929627*1.0));
if(((64*218+1)%22)>=0x16)then end
CFrameMon=CFrame.new(-(1103.513427734375+0x1-0x1),(13.752052307128906*1.0),(3896.091064453125+0x1-0x1));
elseif MyLevel==(0x375-0x34d)or MyLevel<=(0x28*0x1+0x13)then
Mon=((Ap2[7]("YGbtzbqXbs",(0x1c),3)));
LevelQuest=((2+0x2fe)-0x2fe);
if(((2545*1914+5)%29)==0xd)then end
NameQuest=((Ap2[7]("DcYqDzVAbAWXYfWGRDWeVD",(0xf),3)));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xf941) end
NameMon=((Ap2[7]("XGVRVbqYze",(0x43),4)));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x832c) end
CFrameQuest=CFrame.new(-(1141.07483+0x1-0x1),(4.10001802+0x1-0x1),(3831.5498+0x1-0x1),(0.965929627+0x1-0x1),-(0xb0-0xb0),-(0.258804798+0x0),(0x0-0x0),(0xa9-0xa8),-(0x0-0x0),
(0.258804798+0x1-0x1),(0x0-0x0),(0.965929627*1.0));
CFrameMon=CFrame.new(-(1140.083740234375+0x1-0x1),(14.809885025024414+0x0),(4322.92138671875+0x0));
elseif MyLevel==(0x15*0x2+0x12)or MyLevel<=(0x18*0x2+0x1a)then
Mon=((Ap2[7]("eeeDetsWsseADtRGRbRtWzWRRY",(0x99),6)));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x9330) end
LevelQuest=(0x7-0x6);
NameQuest=((Ap2[7]("XXXtAVADfzYfYbDXfcDqse",(0x3e),2)));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x542a) end
NameMon=((Ap2[7]("qWzVXcXeARDXecAbYGfcfYDsez",(0x45),2)));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x9486) end
CFrameQuest=CFrame.new((894.488647*1.0),(5.14000702+0x1-0x1),(4392.43359*1.0),(0.819155693+0x1-0x1),-((0+0x22f)-0x22f),-(0.573571265+0x1-0x1),(0xd0-0xd0),(0x16-0x15),-(0x0-0x0),
(0.573571265*1.0),(0x0-0x0),(0.819155693+0x0));
if Ap2[6](Ap2[10][2])~=273819350 then error(0x6614) end
CFrameMon=CFrame.new((924.7998046875+0x1-0x1),(6.44867467880249+0x0),(4481.5859375+0x0));
elseif MyLevel==(0x20*0x2+0xb)or MyLevel<=(0x20*0x2+0x19)then
Mon=((Ap2[7]("WscWcYRGcVRXzcbzWVbYbDbzVYbR",(0xf7),4)));
LevelQuest=(0xde-0xdc);
NameQuest=((Ap2[7]("qbAXzGDttqGXWDGcWbGAbs",(0x7c),3)));
NameMon=((Ap2[7]("zYbbqzqRzXXADtADYtYsGVDDszsz",(0x3c),1)));
CFrameQuest=CFrame.new((894.488647*1.0),(5.14000702+0x0),(4392.43359+0x1-0x1),(0.819155693+0x0),-(0x0-0x0),-(0.573571265+0x0),(0x20f-0x20f),(0x28a-0x289),-(0xda-0xda),
(0.573571265+0x0),(0x180-0x180),(0.819155693+0x1-0x1));
if(((2921*22+4)%78)>=0x4e)then end
CFrameMon=CFrame.new((1608.2822265625+0x0),(8.614224433898926+0x1-0x1),(4371.00732421875*1.0));
elseif MyLevel==((90+0xa4)-0xa4)or MyLevel<=(0x441-0x3de)then
Mon=((Ap2[7]("GYGXGDesefDVfDcDcGcVtW",(0xbf),6)));
LevelQuest=(0x287-0x286);
NameQuest=((Ap2[7]("sAGWGzGbtsetsVsDst",(0xc0),4)));
NameMon=((Ap2[7]("fcXcXWAesqAcfcfWfeYeft",(0x49),5)));
if(((3236*1563+6)%42)>=0x2a)then end
CFrameQuest=CFrame.new((1389.74451*1.0),(88.1519318+0x0),-(1298.90796*1.0),-(0.342042685+0x0),(0x12d-0x12d),(0.939684391*1.0),(0x1d0-0x1d0),(0x2-0x1),((0+0xc4)-0xc4),
-(0.939684391+0x0),(0x308-0x308),-(0.342042685+0x0));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xcd30) end
CFrameMon=CFrame.new((1354.347900390625+0x0),(87.27277374267578+0x1-0x1),-(1393.946533203125*1.0));
elseif MyLevel==((100+0x5)-0x5)or MyLevel<=(0x24*0x2+0x2f)then
Mon=((Ap2[7]("RztAtVRYRGVRbX",(0xf6),1)));
if(((2905*338+2)%35)==0x17)then end
LevelQuest=(0x2*0x1+0x0);
NameQuest=((Ap2[7]("DWsWsVstGVsbefsXsD",(0xf2),5)));
NameMon=((Ap2[7]("cGVsbfqtzzqDAe",(0x2c),1)));
CFrameQuest=CFrame.new((1389.74451+0x0),(88.1519318+0x1-0x1),-(1298.90796+0x1-0x1),-(0.342042685+0x1-0x1),((0+0x379)-0x379),(0.939684391*1.0),(0x33-0x33),(0x10e-0x10d),((0+0x1c7)-0x1c7),
-(0.939684391+0x0),(0x1af-0x1af),-(0.342042685*1.0));
if(((3375*132+4)%25)>=0x19)then end
CFrameMon=CFrame.new((1201.6412353515625+0x1-0x1),(144.57958984375*1.0),-(1550.0670166015625*1.0));
elseif MyLevel==(0x9d8-0x960)or MyLevel<=(0x11*0x8+0xd)then
Mon=((Ap2[7]("sfRReWsfsesqRR",(0xb),2)) .. (Ap2[7]("GVsWWAGzeWsYtt",(0xb),2)) .. (Ap2[7]("GzsfsbsVts",(0xb),2)));
LevelQuest=(0xb6-0xb5);
if(((3622*2031+6)%16)>=0x10)then end
NameQuest=((Ap2[7]("XADbGDDzetDVeRsbtXcYtRsz",(0xc5),6)));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xebac) end
NameMon=((Ap2[7]("zsVsVWqD",(0x36),4)) .. (Ap2[7]("VDAzzDqD",(0x36),4)) .. (Ap2[7]("bebWbWYc",(0x36),4)) .. (Ap2[7]("qWVcVqqX",(0x36),4)) .. (Ap2[7]("VsVRVY",(0x36),4)));
CFrameQuest=CFrame.new(-(5039.58643+0x1-0x1),(27.3500385+0x0),(4324.68018+0x0),((0+0xb7)-0xb7),(0x265-0x265),-(0x167-0x166),(0x2af-0x2af),((1+0x240)-0x240),(0x0-0x0),(0x1a-0x19),(0x260-0x260),(0x0-0x0));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x6ba4) end
CFrameMon=CFrame.new(-(4881.23095703125*1.0),(22.65204429626465+0x1-0x1),(4273.75244140625*1.0));
elseif MyLevel==(0x23d-0x1a7)or MyLevel<=(0x77a-0x6cc)then
Mon=((Ap2[7]("YcYsYWfqfRYDXWeVetGc",(0xf1),6)));
if(((3990*3656+2)%93)==0x55)then end
LevelQuest=(0xa4-0xa3);
if(((2704*567+2)%58)>=0x3a)then end
NameQuest=((Ap2[7]("WAWcbqbGzXbzqDXf",(0xa2),2)));
NameMon=((Ap2[7]("AcGeDcXfGDetcYtWtWRA",(0xa8),1)));
if(((3975*3113+2)%92)>=0x5c)then end
CFrameQuest=CFrame.new(-(4839.53027+0x0),(716.368591*1.0),-(2619.44165+0x1-0x1),(0.866007268+0x0),(0x307-0x307),(0.500031412+0x0),(0x29a-0x29a),(0x143-0x142),(0x74-0x74),
-(0.500031412+0x0),((0+0x2d4)-0x2d4),(0.866007268+0x1-0x1));
CFrameMon=CFrame.new(-(4953.20703125+0x1-0x1),(295.74420166015625+0x1-0x1),-(2899.22900390625+0x1-0x1));
elseif MyLevel==(0x2*0x57+0x1)or MyLevel<=((189+0x140)-0x140)then
Mon=((Ap2[7]("VsqWqfqWXDAzGfXzXzYsDW",(0x69),2)));
LevelQuest=(0x229-0x227);
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x5406) end
NameQuest=((Ap2[7]("stbXzcfXXRDXfcsY",(0xb8),3)));
if(((3663*135+1)%80)==0x47)then end
NameMon=((Ap2[7]("GYsYeYeeYRDReGsYtRcqtR",(0x73),5)));
if(((3568*3469+2)%47)>=0x2f)then end
CFrameQuest=CFrame.new(-(4839.53027*1.0),(716.368591*1.0),-(2619.44165*1.0),(0.866007268*1.0),(0x0-0x0),(0.500031412*1.0),((0+0x228)-0x228),(0x11-0x10),((0+0x346)-0x346),
-(0.500031412+0x1-0x1),(0x284-0x284),(0.866007268+0x1-0x1));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x58dd) end
CFrameMon=CFrame.new(-(5259.8447265625+0x1-0x1),(391.3976745605469+0x1-0x1),-(2229.035400390625+0x1-0x1));
elseif MyLevel==(0x1b76-0x1ab8)or MyLevel<=(0x10*0x2+0xb1)then
Mon=((Ap2[7]("ttXzqGGWeXcstbGX",(0xaa),3)));
LevelQuest=(0x19e-0x19d);
if(((3815*2210+3)%80)>=0x50)then end
NameQuest=((Ap2[7]("DzYbstAeDADXYbeWGetDGXzqqc",(0x13),3)));
if(((1515*1921+3)%49)==0x20)then end
NameMon=((Ap2[7]("fcDVDWGAGDeGeftb",(0x1c),2)));
if Ap2[6](Ap2[10][2])~=273819350 then error(0x2cc0) end
CFrameQuest=CFrame.new((5308.93115+0x1-0x1),(1.65517521+0x1-0x1),(475.120514+0x0),-(0.0894274712+0x0),-(5.00292918e-9+0x1-0x1),
-(0.995993316+0x1-0x1),(1.60817859e-9+0x1-0x1),(0x96-0x95),-(5.16744869e-9+0x1-0x1),(0.995993316+0x1-0x1),-(2.06384709e-9+0x0),
-(0.0894274712*1.0));
if(((1008*1127+1)%34)==0xf)then end
CFrameMon=CFrame.new((5098.9736328125*1.0),-(0.3204058110713959+0x0),(474.2373352050781*1.0));
elseif MyLevel==(0x43a-0x368)or MyLevel<=(0x2*0x7c+0x1)then
Mon=((Ap2[7]("VfVtqGqczVXYXYAefR",(0x7a),2)) .. (Ap2[7]("VDqtqeqbqzXXzqYsGq",(0x7a),2)));
if(((2955*3562+6)%40)==0x2)then end
LevelQuest=((2+0x36c)-0x36c);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x83be) end
NameQuest=((Ap2[7]("eGDtGeGAGReXeqeetbeVtYscsV",(0xb1),4)));
NameMon=((Ap2[7]("VWqeqczGzAzbXbXtzD",(0x47),6)) .. (Ap2[7]("VRVeqtzYzzzqAXzsVX",(0x47),6)));
CFrameQuest=CFrame.new((5308.93115*1.0),(1.65517521+0x0),(475.120514*1.0),-(0.0894274712+0x0),-(5.00292918e-9*1.0),
-(0.995993316+0x1-0x1),(1.60817859e-9+0x1-0x1),((1+0x346)-0x346),-(5.16744869e-9+0x1-0x1),(0.995993316*1.0),-(2.06384709e-9+0x1-0x1),
-(0.0894274712*1.0));
if(((2420*1227+5)%68)==0x2d)then end
CFrameMon=CFrame.new((5654.5634765625+0x0),(15.633401870727539*1.0),(866.2991943359375+0x0));
elseif MyLevel==(0x1c*0x8+0x1a)or MyLevel<=(0x1bd4-0x1ac2)then
Mon=((Ap2[7]("bzVGVtqRzfqWqRWbXeAGYeAD",(0x37),6)));
LevelQuest=(0x59-0x58);
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xba49) end
NameQuest=((Ap2[7]("qqVAsGfsttXbDXXYRezczVtqsfze",(0x3d),3)));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x3431) end
NameMon=((Ap2[7]("cAcscRRbWGRVRbsqbtVsqtVe",(0x75),6)));
CFrameQuest=CFrame.new(-(1580.04663+0x1-0x1),(6.35000277*1.0),-(2986.47534+0x1-0x1),-(0.515037298+0x1-0x1),(0x1f4-0x1f4),-(0.857167721+0x0),(0x2ee-0x2ee),(0x29c-0x29b),(0x0-0x0),
(0.857167721+0x0),((0+0x97)-0x97),-(0.515037298*1.0));
CFrameMon=CFrame.new(-(1820.21484375*1.0),(51.68385696411133+0x1-0x1),-(2740.6650390625*1.0));
elseif MyLevel==(0xdf7-0xce4)or MyLevel<=((299+0x329)-0x329)then
Mon=((Ap2[7]("sezctRcVVzDAVfDGfG",(0xbe),3)));
if(((2769*2433+3)%19)>=0x13)then end
LevelQuest=((2+0x11)-0x11);
NameQuest=((Ap2[7]("qDzGqAqzXXAGfbfcGYefGXsVsttR",(0x4b),1)));
NameMon=((Ap2[7]("YAXzXAfcfffeYXfqfb",(0xcb),5)));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xe907) end
CFrameQuest=CFrame.new(-(1580.04663+0x0),(6.35000277*1.0),-(2986.47534+0x0),-(0.515037298+0x1-0x1),(0x1e-0x1e),-(0.857167721+0x1-0x1),(0x0-0x0),(0x198-0x197),(0xe6-0xe6),
(0.857167721*1.0),((0+0x259)-0x259),-(0.515037298+0x1-0x1));
CFrameMon=CFrame.new(-(1292.838134765625+0x0),(56.380882263183594*1.0),-(3339.031494140625+0x0));
elseif MyLevel==(0x6d*0x2+0x52)or MyLevel<=(0x5f*0x2+0x86)then
Mon=((Ap2[7]("sqcRctRDRRcs",(0xad),6)) .. (Ap2[7]("tccGtYGtWRWb",(0xad),6)) .. (Ap2[7]("RAcVRRRq",(0xad),6)));
LevelQuest=(0x8e-0x8d);
if(((536*1873+5)%37)==0x20)then end
NameQuest=((Ap2[7]("tcRXVcVeVcqDbsbRVzVV",(0x9c),5)));
NameMon=((Ap2[7]("GAeeeqcb",(0xd6),1)) .. (Ap2[7]("eteqsXtb",(0xd6),1)) .. (Ap2[7]("fbGbeVcc",(0xd6),1)) .. (Ap2[7]("steeests",(0xd6),1)));
CFrameQuest=CFrame.new(-(5313.37012+0x0),(10.9500084+0x1-0x1),(8515.29395*1.0),-(0.499959469+0x1-0x1),(0x0-0x0),(0.866048813+0x1-0x1),(0x236-0x236),((1+0x94)-0x94),(0x24e-0x24e),
-(0.866048813+0x1-0x1),(0x0-0x0),-(0.499959469*1.0));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xd3f4) end
CFrameMon=CFrame.new(-(5411.16455078125+0x0),(11.081554412841797+0x1-0x1),(8454.29296875*1.0));
elseif MyLevel==((325+0x2b8)-0x2b8)or MyLevel<=(0x257-0xe1)then
Mon=((Ap2[7]("etWtDRfVetctecstecscqcqW",(0xc0),3)));
if Ap2[6](Ap2[10][2])~=273819350 then error(0xc51d) end
LevelQuest=(0x1c-0x1a);
NameQuest=((Ap2[7]("XYXRAzAeDAftffDXDVet",(0x43),2)));
NameMon=((Ap2[7]("YbYbAtqqGXGYDReeeDsXseef",(0xe1),6)));
CFrameQuest=CFrame.new(-(5313.37012+0x1-0x1),(10.9500084+0x0),(8515.29395+0x1-0x1),-(0.499959469*1.0),(0x24f-0x24f),(0.866048813*1.0),(0x383-0x383),(0x117-0x116),(0x2ac-0x2ac),
-(0.866048813+0x0),(0x0-0x0),-(0.499959469+0x1-0x1));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xb399) end
CFrameMon=CFrame.new(-(5802.8681640625*1.0),(86.26241302490234+0x1-0x1),(8828.859375+0x0));
elseif MyLevel==(0x86*0x2+0x6b)or MyLevel<=(0xf96-0xe07)then
Mon=((Ap2[7]("qszVzDAYXXXAfVeeeqDVeVeXebcscc",(0x51),1)));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xd56b) end
LevelQuest=(0x22-0x21);
NameQuest=((Ap2[7]("ADzWAfqcYYGefzsDcVRfcWqY",(0x79),3)));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x4979) end
NameMon=((Ap2[7]("zXVRbfbGbsbebRtAbczRqRqszWqXzq",(0xa3),5)));
CFrameQuest=CFrame.new((61122.65234375*1.0),(18.497442245483+0x0),(1569.3997802734+0x0));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xa3d6) end
CFrameMon=CFrame.new((60878.30078125+0x1-0x1),(18.482830047607422*1.0),(1543.7574462890625*1.0));
if(((555*2407+5)%74)==0x21)then end
if _G.Settings.Main[((Ap2[7]("AWqbzYzbGXYzAcXVAs",(0x58),4)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x28*0xfa+0x0)then
(game:GetService(((Ap2[7]("XfYADsDesD",(0xa1),1)) .. (Ap2[7]("fYYGDfDzsc",(0xa1),1)) .. (Ap2[7]("XYfXGtGtsb",(0xa1),1)) .. (Ap2[7]("feYA",(0xa1),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("ctWtRAWeVfVRqtbRqbXAARfRYXYYGA",(0x8),1))),Vector3.new(
(61163.8515625+0x1-0x1),(11.6796875+0x1-0x1),(1819.7841796875*1.0)));
end
elseif MyLevel==(0x36b0-0x3520)or MyLevel<=(0x31b-0x15a)then
Mon=((Ap2[7]("WAeRsqsctGtAcYWb",(0xf6),2)) .. (Ap2[7]("eYsDsAtGtXtstbWz",(0xf6),2)));
LevelQuest=(0x8-0x6);
if(((1875*4011+5)%40)>=0x28)then end
NameQuest=((Ap2[7]("GDGbsAetcfsVcAtbctcDRGbz",(0xe3),2)));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xa679) end
NameMon=((Ap2[7]("RYWqWcVG",(0xe),1)) .. (Ap2[7]("tcWeRDcV",(0xe),1)) .. (Ap2[7]("RsWtRsVX",(0xe),1)) .. (Ap2[7]("tGWcRqVY",(0xe),1)));
CFrameQuest=CFrame.new((61122.65234375*1.0),(18.497442245483*1.0),(1569.3997802734+0x0));
CFrameMon=CFrame.new((61922.6328125+0x1-0x1),(18.482830047607422+0x0),(1493.934326171875+0x1-0x1));
if(((1799*1825+3)%23)>=0x17)then end
if _G.Settings.Main[((Ap2[7]("zVXWXfzAVDYbfRDDAc",(0x1f),6)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>((10000+0x1cf)-0x1cf)then
(game:GetService(((Ap2[7]("bcVtqDzAqzqG",(0x64),6)) .. (Ap2[7]("VRbYVbqezqzD",(0x64),6)) .. (Ap2[7]("VDVzqYzbXY",(0x64),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zXXYzWzbAAXtXbDXAbAWYYftfXDXDf",(0x5e),4))),Vector3.new(
(61163.8515625*1.0),(11.6796875+0x1-0x1),(1819.7841796875*1.0)));
end
elseif MyLevel==(0x9d*0x2+0x88)or MyLevel<=((474+0xa3)-0xa3)then
Mon=((Ap2[7]("RfWRWYbzRRtbqtRGqWzzqX",(0x5e),6)));
if(((2185*1572+2)%63)==0x36)then end
LevelQuest=(0x14a-0x149);
if(((2300*765+6)%95)>=0x5f)then end
NameQuest=((Ap2[7]("XqfWfRsfGAebfqGftXtVRtWR",(0x95),1)));
if Ap2[6](Ap2[10][2])~=273819350 then error(0xf28e) end
NameMon=((Ap2[7]("AGYbYDDAAbzqGRAsGVsAGY",(0xec),6)));
if(((2426*4054+1)%65)>=0x41)then end
CFrameQuest=CFrame.new(-(4721.88867+0x0),(843.874695+0x0),-(1949.96643+0x0),(0.996191859*1.0),-(0xb3-0xb3),-(0.0871884301+0x0),(0x0-0x0),((1+0x1dd)-0x1dd),-((0+0x88)-0x88),
(0.0871884301+0x1-0x1),(0x149-0x149),(0.996191859+0x1-0x1));
if(((1001*2080+3)%86)==0x1e)then end
CFrameMon=CFrame.new(-(4710.04296875+0x0),(845.2769775390625+0x1-0x1),-(1927.3079833984375+0x1-0x1));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xf169) end
if _G.Settings.Main[((Ap2[7]("VGzYXqXYDXAGYsDWDA",(0x5e),1)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x493e0-0x46cd0)then
(game:GetService(((Ap2[7]("DVctWGGAWVYcWDYAAq",(0xc4),3)) .. (Ap2[7]("tcVGsAXbAczDDYsV",(0xc4),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("tetYRWWtRGbXVYVbqYXWXXXDfeYtGW",(0xfe),1))),Vector3.new(
-(4607.82275*1.0),(872.54248+0x1-0x1),-(1667.55688+0x1-0x1)));
end
elseif MyLevel==(0xf*0x1f+0xa)or MyLevel<=((524+0xaf)-0xaf)then
Mon=((Ap2[7]("XeAYYGYAfAYG",(0x25),6)));
LevelQuest=(0x5d-0x5b);
NameQuest=((Ap2[7]("WVbGVRVAzbYfqWqRYDzsXbYW",(0x7a),2)));
if(((488*3440+3)%67)==0x23)then end
NameMon=((Ap2[7]("AzGsGfDWsbeR",(0xa6),1)));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x2a49) end
CFrameQuest=CFrame.new(-(7859.09814+0x1-0x1),(5544.19043*1.0),-(381.476196+0x1-0x1),-(0.422592998+0x1-0x1),(0x14a-0x14a),(0.906319618+0x0),((0+0x172)-0x172),(0x1e4-0x1e3),(0x30-0x30),
-(0.906319618+0x1-0x1),(0x14c-0x14c),-(0.422592998*1.0));
CFrameMon=CFrame.new(-(7678.48974609375+0x0),(5566.40380859375*1.0),-(497.2156066894531+0x0));
if _G.Settings.Main[((Ap2[7]("zRXtXXqqVAYcfsDAAe",(0x22),6)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x3a980-0x38270)then
(game:GetService(((Ap2[7]("tVcXRYWb",(0xea),2)) .. (Ap2[7]("tGczRDRG",(0xea),2)) .. (Ap2[7]("tGRVRfRc",(0xea),2)) .. (Ap2[7]("cYczcGcz",(0xea),2)) .. (Ap2[7]("Rc",(0xea),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("efzVtsqARReDGzAWRYDbDszXYRtGDq",(0x96),3))),Vector3.new(
-(7894.6176757813*1.0),(5547.1416015625*1.0),-(380.29119873047*1.0)));
end
elseif MyLevel==((525+0x1d)-0x1d)or MyLevel<=(0x38c-0x167)then
Mon=((Ap2[7]("YGYWDtDVftXqefeAtYtAeV",(0xdc),6)));
if(((1152*871+3)%60)>=0x3c)then end
LevelQuest=(0xb-0xa);
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xb5a6) end
NameQuest=((Ap2[7]("RXtVRXtcbsbYcsbczqAWXYAX",(0xff),1)));
NameMon=((Ap2[7]("eeGqGsDRDDXGsAeqecstsY",(0x64),5)));
CFrameQuest=CFrame.new(-(7906.81592+0x1-0x1),(5634.6626+0x1-0x1),-(1411.99194+0x1-0x1),(0x27f-0x27f),(0x18b-0x18b),-(0x26b-0x26a),(0x317-0x317),(0x203-0x202),(0x14e-0x14e),(0xb-0xa),((0+0x82)-0x82),((0+0x19d)-0x19d));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xba5d) end
CFrameMon=CFrame.new(-(7624.25244140625*1.0),(5658.13330078125*1.0),-(1467.354248046875+0x1-0x1));
elseif MyLevel==(0x28*0xd+0x1e)or MyLevel<=(0xbc*0x2+0xf8)then
Mon=((Ap2[7]("XczAqbXcXfGDYeXzAsYDYDYVYG",(0x57),4)));
LevelQuest=(0x2*0x1+0x0);
NameQuest=((Ap2[7]("VbWcVsYfsYscDRbsesWARzfc",(0xf3),3)));
NameMon=((Ap2[7]("VGAGADXAfzeeeRDfsfseebcVcc",(0x6b),1)));
CFrameQuest=CFrame.new(-(7906.81592+0x1-0x1),(5634.6626*1.0),-(1411.99194+0x1-0x1),(0x301-0x301),(0x0-0x0),-(0x5-0x4),(0x9d-0x9d),(0x1e-0x1d),(0x129-0x129),(0x174-0x173),(0x0-0x0),(0x0-0x0));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x1e57) end
CFrameMon=CFrame.new(-(7836.75341796875*1.0),(5645.6640625+0x1-0x1),-(1790.6236572265625*1.0));
elseif MyLevel==(0xd0*0x2+0xd1)or MyLevel<=(0x3cd8-0x3a4f)then
Mon=((Ap2[7]("tcRXVtbWzzzDRXYfXzYWYVDWGs",(0x24),1)));
LevelQuest=((1+0x247)-0x247);
NameQuest=((Ap2[7]("XzqWqRzezGXVXRXRYbXVYYAcAV",(0x51),4)));
NameMon=((Ap2[7]("RzVXYfzDqsXRRzVbWzDAqfVGAG",(0x9e),3)));
if Ap2[6](Ap2[10][2])~=273819350 then error(0x3c5b) end
CFrameQuest=CFrame.new((5259.81982*1.0),(37.3500175*1.0),(4050.0293+0x1-0x1),(0.087131381+0x1-0x1),(0x0-0x0),(0.996196866*1.0),(0xbd-0xbd),(0x1e6-0x1e5),((0+0x311)-0x311),
-(0.996196866*1.0),(0x0-0x0),(0.087131381*1.0));
CFrameMon=CFrame.new((5551.02197265625+0x0),(78.90135192871094+0x0),(3930.412841796875+0x0));
elseif MyLevel>=(0x3c1-0x137)then
Mon=((Ap2[7]("VWVzqXzbXAzWqebbYqYffffbfRYc",(0x15),6)));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xd671) end
LevelQuest=(0x4f-0x4d);
NameQuest=((Ap2[7]("cVRGRXWccqbDbtbcqGqtztzWVW",(0x62),6)));
if(((665*3066+5)%80)==0x18)then end
NameMon=((Ap2[7]("XRYAGzDRsbsGVzWAtDRtWzVzVtbR",(0xa5),1)));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x7e7b) end
CFrameQuest=CFrame.new((5259.81982*1.0),(37.3500175+0x0),(4050.0293+0x0),(0.087131381+0x0),(0x0-0x0),(0.996196866+0x1-0x1),(0x0-0x0),(0x317-0x316),(0x1e2-0x1e2),
-(0.996196866+0x1-0x1),((0+0x18d)-0x18d),(0.087131381+0x0));
CFrameMon=CFrame.new((5441.95166015625+0x1-0x1),(42.50205993652344*1.0),(4950.09375*1.0));
end
elseif World2 then
if MyLevel==(0x153*0x2+0x16)or MyLevel<=(0x65d0-0x62fc)then
Mon=((Ap2[7]("AeYttVtqsfcs",(0x4d),3)));
LevelQuest=(0x31-0x30);
if(((2241*299+5)%31)==0x11)then end
NameQuest=((Ap2[7]("eDeReqczbXWGRYRzbqbD",(0xcd),1)));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x7beb) end
NameMon=((Ap2[7]("sYsbsfsfsAef",(0xee),5)));
CFrameQuest=CFrame.new(-(429.543518*1.0),(71.7699966*1.0),(1836.18188+0x0),-(0.22495985+0x0),((0+0x366)-0x366),-(0.974368095+0x0),(0x36f-0x36f),(0x288-0x287),(0x0-0x0),
(0.974368095*1.0),(0x0-0x0),-(0.22495985*1.0));
CFrameMon=CFrame.new(-(728.3267211914062*1.0),(52.779319763183594*1.0),(2345.7705078125+0x0));
elseif MyLevel==(0x35f-0x8a)or MyLevel<=(0x4f9-0x1f3)then
Mon=((Ap2[7]("RGtXcXWbWcWsWsRARc",(0xa),5)));
LevelQuest=(0x6-0x4);
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xb066) end
NameQuest=((Ap2[7]("AfqszcXYfsAbzVAYXcXV",(0x50),4)));
if(((241*2045+5)%34)==0x3)then end
NameMon=((Ap2[7]("WAtRcXWeRVVGbzVfqV",(0xf6),1)));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x3fd4) end
CFrameQuest=CFrame.new(-(429.543518*1.0),(71.7699966*1.0),(1836.18188*1.0),-(0.22495985+0x0),(0x75-0x75),-(0.974368095*1.0),(0x2dd-0x2dd),(0x12-0x11),(0x0-0x0),
(0.974368095+0x1-0x1),(0x2a-0x2a),-(0.22495985+0x1-0x1));
CFrameMon=CFrame.new(-(1004.3244018554688*1.0),(80.15886688232422+0x1-0x1),(1424.619384765625+0x0));
elseif MyLevel==((775+0x126)-0x126)or MyLevel<=(0x13f*0x2+0xa1)then
Mon=((Ap2[7]("XbYqeqRXXXRXWeYGbDcebG",(0xf),3)));
LevelQuest=((1+0x326)-0x326);
if(((1583*4022+1)%86)>=0x56)then end
NameQuest=((Ap2[7]("tftWRXcsbYqtbXbfWVzG",(0xc2),2)));
NameMon=((Ap2[7]("ftYcfXYRAssRsDeYeYtYtb",(0x87),1)));
if Ap2[6](Ap2[10][2])~=273819350 then error(0xf8a3) end
CFrameQuest=CFrame.new((638.43811+0x1-0x1),(71.769989*1.0),(918.282898*1.0),(0.139203906+0x1-0x1),(0xa2-0xa2),(0.99026376+0x1-0x1),(0x25a-0x25a),((1+0x308)-0x308),(0xa2-0xa2),-(0.99026376+0x0),
((0+0x5a)-0x5a),(0.139203906+0x0));
CFrameMon=CFrame.new((1068.664306640625+0x0),(137.61428833007812+0x1-0x1),(1322.1060791015625+0x1-0x1));
elseif MyLevel==(0x40*0x2+0x2a0)or MyLevel<=(0x15a*0x2+0xb6)then
Mon=((Ap2[7]("eVsDtXsDcbVetDcYcbcqWeWzqA",(0xd1),2)));
if(((3607*2354+2)%15)>=0xf)then end
NameQuest=((Ap2[7]("tGtVRYccbDqRbYbGWzzs",(0xc0),2)));
LevelQuest=(0xa-0x8);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x6730) end
NameMon=((Ap2[7]("DecbcctfcWtfcsbWWWcAtfWcWR",(0xfe),5)));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x98e9) end
CFrameQuest=CFrame.new((632.698608+0x0),(73.1055908+0x0),(918.666321+0x0),-(0.0319722369+0x1-0x1),(8.96074881e-10+0x1-0x1),
-(0.999488771*1.0),(1.36326533e-10+0x1-0x1),(0x2ac-0x2ab),(8.92172336e-10*1.0),(0.999488771+0x1-0x1),-(1.07732087e-10+0x0),
-(0.0319722369+0x0));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x54cd) end
CFrameMon=CFrame.new((73.07867431640625+0x1-0x1),(81.86344146728516+0x0),-(27.470672607421875+0x0));
elseif MyLevel==(0x3345-0x2fda)or MyLevel<=(0x17a*0x2+0x8f)then
Mon=((Ap2[7]("VsqcqVzzzsqb",(0x58),6)) .. (Ap2[7]("qezXqczeqYWz",(0x58),6)) .. (Ap2[7]("qzzYqqXDXD",(0x58),6)));
LevelQuest=((1+0x25d)-0x25d);
NameQuest=((Ap2[7]("RscttbcRcRRtbARYWsRqWYzt",(0xf0),4)));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xd553) end
NameMon=((Ap2[7]("zczsXfXAAcfD",(0x77),2)) .. (Ap2[7]("qRzXXsXRYqeA",(0x77),2)) .. (Ap2[7]("zAzqAYXbAb",(0x77),2)));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x1ed7) end
CFrameQuest=CFrame.new(-(2440.79639*1.0),(71.7140732*1.0),-(3216.06812*1.0),(0.866007268+0x1-0x1),(0x17e-0x17e),(0.500031412+0x1-0x1),(0x1b8-0x1b8),(0x1b-0x1a),(0x1cb-0x1cb),
-(0.500031412+0x1-0x1),(0x0-0x0),(0.866007268+0x1-0x1));
if(((3450*2338+1)%41)==0xd)then end
CFrameMon=CFrame.new(-(2821.372314453125+0x0),(75.89727783203125+0x1-0x1),-(3070.089111328125+0x1-0x1));
elseif MyLevel==(0x43*0x2+0x2fe)or MyLevel<=((949+0x32c)-0x32c)then
Mon=((Ap2[7]("VVqAqYzqXfzVqtbqAbYqfYDDfbfA",(0x13),6)));
if Ap2[6](Ap2[10][2])~=273819350 then error(0x98a6) end
LevelQuest=(0x2*0x1+0x0);
NameQuest=((Ap2[7]("stAVGqYqVXtfzfGYGGzGzsYD",(0xf),3)));
NameMon=((Ap2[7]("RzWWbRWqbcVzXDYqzXqqzRztAXYW",(0x80),2)));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xc097) end
CFrameQuest=CFrame.new(-(2440.79639+0x0),(71.7140732*1.0),-(3216.06812*1.0),(0.866007268+0x0),(0x253-0x253),(0.500031412*1.0),(0x0-0x0),(0x302-0x301),(0xc8-0xc8),
-(0.500031412*1.0),(0x289-0x289),(0.866007268*1.0));
CFrameMon=CFrame.new(-(1861.2310791015625+0x1-0x1),(80.17658233642578+0x0),-(3254.697509765625+0x0));
elseif MyLevel==(0x57e-0x1c8)or MyLevel<=((974+0x2c8)-0x2c8)then
Mon=((Ap2[7]("fzDbDqeYeVeA",(0xf0),6)));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x3e4d) end
LevelQuest=(0x1a-0x19);
NameQuest=((Ap2[7]("cctccXRXcqRsbXRAWeRVWA",(0xef),4)));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xa7a0) end
NameMon=((Ap2[7]("GcDcGXeXGqes",(0xaf),4)));
CFrameQuest=CFrame.new(-(5497.06152+0x1-0x1),(47.5923004+0x1-0x1),-(795.237061+0x1-0x1),-(0.29242146+0x1-0x1),((0+0x17a)-0x17a),-(0.95628953+0x0),(0x0-0x0),(0xae-0xad),(0x211-0x211),
(0.95628953*1.0),((0+0xb2)-0xb2),-(0.29242146+0x0));
CFrameMon=CFrame.new(-(5657.77685546875+0x1-0x1),(78.96973419189453+0x0),-(928.68701171875*1.0));
elseif MyLevel==(0x5c5-0x1f6)or MyLevel<=((999+0x313)-0x313)then
Mon=((Ap2[7]("cAVWbXVXzRzDAb",(0x2b),1)));
if(((1884*499+5)%81)==0x7)then end
LevelQuest=((2+0x1b8)-0x1b8);
NameQuest=((Ap2[7]("RbcXfGDtbqbAbGYcAVsAqe",(0xbc),3)));
NameMon=((Ap2[7]("ecefGbGqeReest",(0xbb),4)));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x3e49) end
CFrameQuest=CFrame.new(-(5497.06152+0x1-0x1),(47.5923004+0x1-0x1),-(795.237061*1.0),-(0.29242146+0x0),(0xc3-0xc3),-(0.95628953+0x1-0x1),(0x1fc-0x1fc),(0x341-0x340),(0x5-0x5),
(0.95628953*1.0),(0x2e4-0x2e4),-(0.29242146+0x1-0x1));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x8423) end
CFrameMon=CFrame.new(-(6037.66796875*1.0),(32.18463897705078+0x0),-(1340.6597900390625+0x0));
elseif MyLevel==(0x6c9-0x2e1)or MyLevel<=(0x1d4*0x2+0x71)then
Mon=((Ap2[7]("RzcccVcRzebsRqWeWWWzbzbs",(0xfe),4)));
LevelQuest=((1+0x342)-0x342);
NameQuest=((Ap2[7]("WbtbWRWzze",(0x3),1)) .. (Ap2[7]("tXcsWWWbVR",(0x3),1)) .. (Ap2[7]("tetbtDWVVq",(0x3),1)) .. (Ap2[7]("cbce",(0x3),1)));
if(((669*608+4)%94)==0x3e)then end
NameMon=((Ap2[7]("GttcftecXcstzRAVXtYcVcRR",(0x60),3)));
CFrameQuest=CFrame.new((609.858826*1.0),(400.119904+0x0),-(5372.25928+0x1-0x1),-(0.374604106+0x0),(0x2e7-0x2e7),(0.92718488+0x1-0x1),((0+0x1a6)-0x1a6),(0x33f-0x33e),(0x185-0x185),
-(0.92718488*1.0),(0x25a-0x25a),-(0.374604106*1.0));
if Ap2[6](Ap2[10][2])~=273819350 then error(0x4341) end
CFrameMon=CFrame.new((549.1473388671875+0x0),(427.3870544433594+0x1-0x1),-(5563.69873046875+0x1-0x1));
elseif MyLevel==(0x447-0x2d)or MyLevel<=(0x486-0x3b)then
Mon=((Ap2[7]("XGXWXqYXYcYAYXzYDVDceAeDetGz",(0xef),6)));
LevelQuest=(0x34-0x32);
NameQuest=((Ap2[7]("DzVtfGfAVq",(0x14),3)) .. (Ap2[7]("tVqtYGtXAV",(0x14),3)) .. (Ap2[7]("bVztVefAsV",(0x14),3)) .. (Ap2[7]("cXVb",(0x14),3)));
NameMon=((Ap2[7]("sRtDcAtzceRqWzzVWYbeWqbWVszX",(0xb1),2)));
if(((3399*3839+6)%88)==0x51)then end
CFrameQuest=CFrame.new((609.858826+0x1-0x1),(400.119904+0x0),-(5372.25928+0x1-0x1),-(0.374604106*1.0),((0+0x1d6)-0x1d6),(0.92718488*1.0),((0+0x25e)-0x25e),(0x26-0x25),(0x1d5-0x1d5),
-(0.92718488+0x1-0x1),(0x1c2-0x1c2),-(0.374604106+0x1-0x1));
if(((1178*2939+1)%61)==0x17)then end
CFrameMon=CFrame.new((1142.7451171875+0x1-0x1),(475.6398010253906+0x0),-(5199.41650390625+0x1-0x1));
elseif MyLevel==(0x17*0x2f+0x13)or MyLevel<=((1124+0x1e2)-0x1e2)then
Mon=((Ap2[7]("qtzeqtGVYfAefDYeDqDWDWsWectztW",(0x4e),1)));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xcc88) end
LevelQuest=((1+0x109)-0x109);
NameQuest=((Ap2[7]("qWVeVczXVzqcqVXeqszbzfzs",(0x30),4)));
if(((655*1299+3)%80)==0x3e)then end
NameMon=((Ap2[7]("WztsWWqbqbbsbszszcARAtXRfefqGt",(0xff),1)));
if(((1775*3127+3)%37)>=0x25)then end
CFrameQuest=CFrame.new(-(6064.06885+0x0),(15.2422857+0x0),-(4902.97852+0x1-0x1),(0.453972578+0x0),-(0x1b3-0x1b3),-(0.891015649*1.0),(0x1d3-0x1d3),(0x4-0x3),-((0+0x35d)-0x35d),
(0.891015649+0x0),((0+0x1dc)-0x1dc),(0.453972578+0x1-0x1));
CFrameMon=CFrame.new(-(5707.4716796875*1.0),(15.951709747314453*1.0),-(4513.39208984375+0x1-0x1));
elseif MyLevel==(0x27*0x1c+0x21)or MyLevel<=((1174+0x333)-0x333)then
Mon=((Ap2[7]("ctqcqcztAttctRGVzcDcccztbcAW",(0x60),3)));
LevelQuest=(0x34-0x32);
if(((1079*2433+4)%39)>=0x27)then end
NameQuest=((Ap2[7]("DAYbYzDefGfzDfGbfVGYDcDV",(0x86),4)));
NameMon=((Ap2[7]("AsfVfsGeDqsRfAGfcectRzWcRbbD",(0x93),1)));
CFrameQuest=CFrame.new(-(6064.06885+0x0),(15.2422857*1.0),-(4902.97852*1.0),(0.453972578+0x1-0x1),-(0x320-0x320),-(0.891015649*1.0),((0+0x14b)-0x14b),(0x309-0x308),-(0x1f3-0x1f3),
(0.891015649+0x1-0x1),(0x78-0x78),(0.453972578+0x0));
CFrameMon=CFrame.new(-(6341.36669921875+0x0),(15.951770782470703+0x0),-(5723.162109375+0x0));
elseif MyLevel==(0x6*0xc3+0x5)or MyLevel<=(0x546-0x97)then
Mon=((Ap2[7]("GfsXefcRtWzVcqRRVtbfzV",(0xd4),1)));
LevelQuest=(0x8-0x7);
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xd5bc) end
NameQuest=((Ap2[7]("GtDttcettRRcAcYcYRYcztRczW",(0x60),3)));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xda9e) end
NameMon=((Ap2[7]("bYWfWYWAbYXtVzbcbcVYqX",(0xb),4)));
if(((731*2340+2)%35)>=0x23)then end
CFrameQuest=CFrame.new(-(5428.03174*1.0),(15.0622921+0x0),-(5299.43457+0x1-0x1),-(0.882952213*1.0),(0x0-0x0),(0.469463557+0x1-0x1),(0x355-0x355),(0x1b-0x1a),((0+0x11b)-0x11b),
-(0.469463557+0x0),(0x2a-0x2a),-(0.882952213+0x0));
if(((2009*1796+3)%62)==0x15)then end
CFrameMon=CFrame.new(-(5449.6728515625*1.0),(76.65874481201172*1.0),-(5808.20068359375*1.0));
elseif MyLevel==(0x18a*0x2+0x19c)or MyLevel<=(0x3f6d-0x3a8c)then
Mon=((Ap2[7]("YbfbYbfesDXAYsfcYcfAYs",(0xce),5)));
LevelQuest=(0xe-0xc);
NameQuest=((Ap2[7]("VXVtqVqDXzXYXRXbYcAqAtYtGY",(0x60),2)));
NameMon=((Ap2[7]("DXfeVRXXADVtfRtGtcGzeX",(0x5b),3)));
CFrameQuest=CFrame.new(-(5428.03174+0x0),(15.0622921+0x0),-(5299.43457+0x1-0x1),-(0.882952213+0x0),((0+0xf4)-0xf4),(0.469463557+0x1-0x1),(0x9b-0x9b),(0x1c6-0x1c5),(0x27f-0x27f),
-(0.469463557*1.0),(0x233-0x233),-(0.882952213+0x0));
CFrameMon=CFrame.new(-(5213.33154296875*1.0),(49.73788070678711+0x1-0x1),-(4701.451171875*1.0));
elseif MyLevel==((1250+0x133)-0x133)or MyLevel<=(0x5994-0x549a)then
Mon=((Ap2[7]("sDsAtGtGtcctcVbGzXRsWGWVVc",(0xcc),2)));
LevelQuest=(0x212-0x211);
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x9a91) end
NameQuest=((Ap2[7]("RVzcXAzbAGzRYYYDYbYX",(0x2a),6)));
if(((4072*2300+4)%65)==0x37)then end
NameMon=((Ap2[7]("VeAXXYYqsAXXGYDcsesteYcttV",(0x6d),1)));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x482d) end
CFrameQuest=CFrame.new((1037.80127+0x0),(125.092171*1.0),(32911.6016+0x0));
if Ap2[6](Ap2[10][2])~=273819350 then error(0x7144) end
CFrameMon=CFrame.new((1212.0111083984375+0x0),(150.79205322265625*1.0),(33059.24609375*1.0));
if _G.Settings.Main[((Ap2[7]("YbzVXfXVeADXYRAqYt",(0x69),4)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x35b60-0x33450)then
(game:GetService(((Ap2[7]("YcfDYAcq",(0x44),3)) .. (Ap2[7]("RtYGDAYV",(0x44),3)) .. (Ap2[7]("RtXefAqV",(0x44),3)) .. (Ap2[7]("ccYGGXDV",(0x44),3)) .. (Ap2[7]("qV",(0x44),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("DYDcGVGcsfsqtAeAccRAcbWGWRWsbV",(0x9c),6))),Vector3.new(
(923.21252441406+0x0),(126.9760055542*1.0),(32852.83203125+0x0)));
end
elseif MyLevel==(0x20*0x27+0x1b)or MyLevel<=(0x16*0x3b+0x1)then
Mon=((Ap2[7]("DtDDDVGzefeRsRGRfqcsccRAcG",(0xb5),6)));
LevelQuest=(0x3e-0x3c);
NameQuest=((Ap2[7]("zbDtGXDWeDDcsAsfsWez",(0xdb),6)));
NameMon=((Ap2[7]("sVsctYcDctczRztzsfbbbqVebR",(0x80),6)));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x826e) end
CFrameQuest=CFrame.new((1037.80127+0x1-0x1),(125.092171*1.0),(32911.6016+0x0));
CFrameMon=CFrame.new((919.4786376953125+0x0),(43.54401397705078+0x0),(32779.96875+0x0));
if(((3259*2788+2)%51)>=0x33)then end
if _G.Settings.Main[((Ap2[7]("WsRtRWtzAWWAfYzDbG",(0x2e),3)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x11*0x24c+0x4)then
(game:GetService(((Ap2[7]("GbDqDtGAGc",(0xaa),4)) .. (Ap2[7]("DWGYDDGtGq",(0xaa),4)) .. (Ap2[7]("GWfzDcDWeA",(0xaa),4)) .. (Ap2[7]("DsDq",(0xaa),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("YqfGDcDGGzeReVDVtGtVttRAReRfWc",(0xb0),6))),Vector3.new(
(923.21252441406+0x0),(126.9760055542*1.0),(32852.83203125+0x0)));
end
elseif MyLevel==(0x87*0x2+0x406)or MyLevel<=(0x213*0x2+0x106)then
Mon=((Ap2[7]("fcWtRcRtRcGtXRGVstXcfcqR",(0x20),3)));
LevelQuest=((1+0x2c0)-0x2c0);
if(((3094*3497+2)%41)>=0x29)then end
NameQuest=((Ap2[7]("bWzVzWzzVVzbqfzXzDDz",(0xb2),5)));
NameMon=((Ap2[7]("tecVcGWDRWbfRWtAVRVbqDVt",(0x72),6)));
CFrameQuest=CFrame.new((968.80957+0x0),(125.092171+0x1-0x1),(33244.125*1.0));
CFrameMon=CFrame.new((919.4385375976562*1.0),(129.55599975585938+0x1-0x1),(33436.03515625+0x0));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xb69b) end
if _G.Settings.Main[((Ap2[7]("cWWtWDVbteVzqVXVAz",(0x18),1)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x24*0x115+0x1c)then
(game:GetService(((Ap2[7]("WetXWtRfqRRGDVesfV",(0xe7),3)) .. (Ap2[7]("cAVttfGWcGXVXDGq",(0xe7),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("bAVfbbbVqYVcVVAAqVqbzfXcXAAAAD",(0x2f),4))),Vector3.new(
(923.21252441406+0x1-0x1),(126.9760055542+0x0),(32852.83203125+0x1-0x1)));
end
elseif MyLevel==(0xa073-0x9b46)or MyLevel<=((1349+0xb0)-0xb0)then
Mon=((Ap2[7]("fGfAftDsDVGeDtYYsWsVtGsc",(0xd1),6)));
LevelQuest=(0x13d-0x13b);
NameQuest=((Ap2[7]("VGqWqcXVYWXYAAXYARGc",(0x3b),5)));
NameMon=((Ap2[7]("DtGbeGeesXsscGbWtYcXctWD",(0xf1),2)));
if(((208*3069+4)%41)==0x23)then end
CFrameQuest=CFrame.new((968.80957+0x0),(125.092171+0x1-0x1),(33244.125+0x0));
if(((324*2772+2)%12)>=0xc)then end
CFrameMon=CFrame.new((1036.0179443359375+0x0),(181.4390411376953+0x0),(33315.7265625*1.0));
if _G.Settings.Main[((Ap2[7]("fGftDVzfVAzcXbVXVs",(0x3c),3)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0xeb6*0x2+0x9a4)then
(game:GetService(((Ap2[7]("VWqszDzYqt",(0x61),6)) .. (Ap2[7]("VeqXztqqzc",(0x61),6)) .. (Ap2[7]("VfqVzfXAqc",(0x61),6)) .. (Ap2[7]("zYzV",(0x61),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("qAqRqezRzXzGXYfYXRAYYsAqYcfbfe",(0x50),2))),Vector3.new(
(923.21252441406+0x1-0x1),(126.9760055542+0x1-0x1),(32852.83203125+0x1-0x1)));
end
elseif MyLevel==(0x83d6-0x7e90)or MyLevel<=(0x5ba-0x5c)then
Mon=((Ap2[7]("WeWbWzVAVRVYVARfqzzqAYXRYYzR",(0x3e),6)));
if(((4069*2096+3)%24)>=0x18)then end
LevelQuest=(0x5-0x4);
NameQuest=((Ap2[7]("ARYYfsYqGcfVDGGXGDts",(0x2b),2)));
NameMon=((Ap2[7]("tqAXWGDsWRbbeYGeRsGtDbsqRYVe",(0x3d),3)));
CFrameQuest=CFrame.new((5667.6582+0x0),(26.7997818+0x0),-(6486.08984+0x1-0x1),-(0.933587909*1.0),(0x2cf-0x2cf),-(0.358349502*1.0),(0x31d-0x31d),(0x18-0x17),(0x244-0x244),
(0.358349502+0x0),((0+0x344)-0x344),-(0.933587909+0x0));
CFrameMon=CFrame.new((5966.24609375+0x1-0x1),(62.97002029418945+0x1-0x1),-(6179.3828125*1.0));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x57e0) end
if _G.Settings.Main[((Ap2[7]("zXGXVqsVetDVDWXRWR",(0x51),3)))]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>((10000+0x38)-0x38)then
(game:GetService(((Ap2[7]("cWWfRcWDbfbzVbVRVX",(0x79),6)) .. (Ap2[7]("RDRzWYbbVYqXbtqY",(0x79),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("VbqqqsqtzVzDztYbXtXsXqYDAbYbYz",(0x4a),4))),Vector3.new(
-(6508.5581054688+0x0),(5000.034996032715*1.0),-(132.83953857422*1.0)));
end
elseif MyLevel==(0x9105-0x8ba6)or MyLevel<=(0x26f0-0x2160)then
Mon=((Ap2[7]("WARVWbbbVtWtcGzGzezqqb",(0x5e),6)));
LevelQuest=((2+0x10e)-0x10e);
NameQuest=((Ap2[7]("AtVtYcGttRetttWcztXW",(0x90),3)));
NameMon=((Ap2[7]("GAfWfzfbctsADVGGeAebeD",(0xa0),4)));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xee05) end
CFrameQuest=CFrame.new((5667.6582+0x0),(26.7997818*1.0),-(6486.08984+0x1-0x1),-(0.933587909+0x0),(0x89-0x89),-(0.358349502+0x0),(0xa7-0xa7),(0x1f3-0x1f2),(0x190-0x190),
(0.358349502+0x0),(0x24-0x24),-(0.933587909*1.0));
if(((336*1021+6)%74)>=0x4a)then end
CFrameMon=CFrame.new((5407.07373046875+0x1-0x1),(69.19437408447266+0x1-0x1),-(6880.88037109375+0x0));
elseif MyLevel==((1425+0x35c)-0x35c)or MyLevel<=(0x27*0x25+0x6)then
Mon=((Ap2[7]("DsbWDbGAcYeszWXcGqVfzs",(0x3d),3)));
LevelQuest=((1+0x181)-0x181);
NameQuest=((Ap2[7]("WRcetDcDczcccqtYtRWXRWWqRWRA",(0x80),5)));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xe4a0) end
NameMon=((Ap2[7]("fsYRffscDWfDfbDcDcGYDR",(0x86),4)));
CFrameQuest=CFrame.new(-(3054.44458+0x0),(235.544281+0x1-0x1),-(10142.8193*1.0),(0.990270376*1.0),-(0x55-0x55),-(0.13915664+0x0),(0x0-0x0),((1+0x183)-0x183),-(0x0-0x0),
(0.13915664+0x0),(0x1be-0x1be),(0.990270376*1.0));
if Ap2[6](Ap2[10][2])~=273819350 then error(0x4a74) end
CFrameMon=CFrame.new(-(3028.2236328125+0x1-0x1),(64.67451477050781+0x0),-(9775.4267578125+0x0));
elseif MyLevel>=(0xc0*0x2+0x42a)then
Mon=((Ap2[7]("WctRcbtXcXzzcRWXWAWWRDRtWt",(0x87),5)));
if(((3690*1400+5)%16)==0xa)then end
LevelQuest=((2+0x61)-0x61);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xaa87) end
NameQuest=((Ap2[7]("fRAeAtYtYGYGYRfqfRGbfVGYDcDV",(0x7c),4)));
NameMon=((Ap2[7]("qtqfVGqcqAftAszcXXXDzVAAXc",(0x3b),4)));
CFrameQuest=CFrame.new(-(3054.44458+0x0),(235.544281+0x0),-(10142.8193+0x0),(0.990270376+0x0),-((0+0x251)-0x251),-(0.13915664*1.0),(0x149-0x149),(0x28c-0x28b),-(0x0-0x0),
(0.13915664*1.0),(0x14b-0x14b),(0.990270376+0x1-0x1));
if(((2116*872+1)%11)==0x4)then end
CFrameMon=CFrame.new(-(3352.9013671875*1.0),(285.01556396484375*1.0),-(10534.841796875+0x0));
end
elseif World3 then
if MyLevel==((1500+0xe3)-0xe3)or MyLevel<=(0x4770-0x417c)then
Mon=((Ap2[7]("XefRYYYbfq",(0xd3),5)) .. (Ap2[7]("ffsfAVYDYe",(0xd3),5)) .. (Ap2[7]("fRfRfzYfYW",(0xd3),5)) .. (Ap2[7]("fzYAfG",(0xd3),5)));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xe535) end
LevelQuest=(0x2b6-0x2b5);
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x1a1d) end
NameQuest=((Ap2[7]("tDzXcVctbecXzbYcqeWARbzcVDeAzq",(0x4),3)));
NameMon=((Ap2[7]("cbRXWDRY",(0x18),5)) .. (Ap2[7]("WtRbqetq",(0x18),5)) .. (Ap2[7]("RGRGRRRR",(0x18),5)) .. (Ap2[7]("RfRsRsRR",(0x18),5)) .. (Ap2[7]("WqRb",(0x18),5)));
CFrameQuest=CFrame.new(-(290.074677+0x1-0x1),(42.9034653+0x1-0x1),(5581.58984*1.0),(0.965929627*1.0),-((0+0x16c)-0x16c),-(0.258804798+0x0),(0x105-0x105),(0x37c-0x37b),-(0x1c2-0x1c2),
(0.258804798*1.0),(0x2bb-0x2bb),(0.965929627*1.0));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xe705) end
CFrameMon=CFrame.new(-(245.9963836669922*1.0),(47.30615234375*1.0),(5584.1005859375*1.0));
elseif MyLevel==(0x83*0x2+0x4ef)or MyLevel<=(0x8ef-0x2c9)then
Mon=((Ap2[7]("zzXAXcARfR",(0x6e),2)) .. (Ap2[7]("XYXbfRefAq",(0x6e),2)) .. (Ap2[7]("XVXsXVARAq",(0x6e),2)) .. (Ap2[7]("AsAAYA",(0x6e),2)));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xc3e3) end
LevelQuest=((2+0x29a)-0x29a);
if Ap2[6](Ap2[10][2])~=273819350 then error(0x9139) end
NameQuest=((Ap2[7]("AsXfzzAGXsAWfGAWAVYXDtYcfqfGfc",(0x63),4)));
NameMon=((Ap2[7]("VVqGqDVD",(0x73),6)) .. (Ap2[7]("RWcYqszf",(0x73),6)) .. (Ap2[7]("VYVqqsqV",(0x73),6)) .. (Ap2[7]("VYVfqczf",(0x73),6)) .. (Ap2[7]("qXze",(0x73),6)));
if(((679*845+2)%13)==0x6)then end
CFrameQuest=CFrame.new(-(290.074677*1.0),(42.9034653*1.0),(5581.58984+0x1-0x1),(0.965929627+0x1-0x1),-((0+0x2a0)-0x2a0),-(0.258804798*1.0),(0x1f9-0x1f9),(0x2c6-0x2c5),-(0x22f-0x22f),
(0.258804798+0x0),(0x142-0x142),(0.965929627*1.0));
CFrameMon=CFrame.new(-(187.3301544189453+0x1-0x1),(86.23987579345703+0x1-0x1),(6013.513671875+0x1-0x1));
elseif MyLevel==(0x103*0x2+0x421)or MyLevel<=(0xc2*0x2+0x4bb)then
Mon=((Ap2[7]("eYGbcYWbsGsWtRcstVbY",(0xf2),2)) .. (Ap2[7]("GbeesfsAstcXRAVztz",(0xf2),2)));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xccf8) end
LevelQuest=((1+0x20f)-0x20f);
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x2346) end
NameQuest=((Ap2[7]("fbDDfzGtfVefeVtAsAteef",(0xd5),6)));
if(((3304*2457+1)%97)>=0x61)then end
NameMon=((Ap2[7]("DcsYcYtAWe",(0xe5),1)) .. (Ap2[7]("efYXWXcDWb",(0xe5),1)) .. (Ap2[7]("sRYXRDtsRW",(0xe5),1)) .. (Ap2[7]("szeccbcD",(0xe5),1)));
CFrameQuest=CFrame.new((5832.83594+0x1-0x1),(51.6806107+0x1-0x1),-(1101.51563+0x1-0x1),(0.898790359+0x0),-((0+0x1b9)-0x1b9),-(0.438378751+0x1-0x1),(0x0-0x0),(0xdc-0xdb),-(0x2b0-0x2b0),
(0.438378751*1.0),((0+0xd1)-0xd1),(0.898790359+0x1-0x1));
CFrameMon=CFrame.new((6141.140625*1.0),(51.35136413574219+0x0),-(1340.738525390625+0x1-0x1));
elseif MyLevel==(0x15*0x4c+0x4)or MyLevel<=(0x2610-0x1fb8)then
Mon=((Ap2[7]("RftecsRtfVYqXYGe",(0xed),3)) .. (Ap2[7]("AAWYGeDRDcDzsffG",(0xed),3)) .. (Ap2[7]("cGeeAecRzqfRXYDD",(0xed),3)) .. (Ap2[7]("tWDtfWDeXA",(0xed),3)));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x27a8) end
NameQuest=((Ap2[7]("qDzGqRXDAqXRXefzGtDfGs",(0x4d),1)));
LevelQuest=((2+0x27c)-0x27c);
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x14eb) end
NameMon=((Ap2[7]("bGbzVXVfqVbt",(0x73),6)) .. (Ap2[7]("ssVsbqqDWqRD",(0x73),6)) .. (Ap2[7]("bcbGVAVGqVbG",(0x73),6)));
CFrameQuest=CFrame.new((5833.1147460938+0x1-0x1),(51.60498046875+0x0),-(1103.0693359375+0x1-0x1));
if(((1320*424+2)%23)==0xf)then end
CFrameMon=CFrame.new((6616.41748046875*1.0),(441.7670593261719*1.0),(446.0469970703125*1.0));
elseif MyLevel==(0x8c5-0x26c)or MyLevel<=(0x53bd-0x4d4c)then
Mon=((Ap2[7]("scsGsVcXtbRXWXtzezWVbVbWqXqAbW",(0x72),6)));
NameQuest=((Ap2[7]("WtXfXWXeAzXDYRfDDtftDVYR",(0xe),6)));
LevelQuest=(0x14d-0x14c);
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x7e60) end
NameMon=((Ap2[7]("XWszeXbGfeVWYVtfAeDsbtAVVqGfee",(0xfd),3)));
if(((371*140+2)%80)==0x40)then end
CFrameQuest=CFrame.new((5446.8793945313+0x0),(601.62945556641+0x1-0x1),(749.45672607422+0x1-0x1));
CFrameMon=CFrame.new((4685.25830078125+0x1-0x1),(735.8078002929688+0x0),(815.3425903320312*1.0));
elseif MyLevel==(0xae06-0xa794)or MyLevel<=(0xc*0x8d+0x7)then
Mon=((Ap2[7]("zczbztXczX",(0x4e),6)) .. (Ap2[7]("qezRXRqcbc",(0x4e),6)) .. (Ap2[7]("RGXXzbXDAs",(0x4e),6)) .. (Ap2[7]("RGWbXVqbXD",(0x4e),6)) .. (Ap2[7]("qYWqbbVeVR",(0x4e),6)));
if Ap2[6](Ap2[10][2])~=273819350 then error(0x8189) end
NameQuest=((Ap2[7]("qeWzVXWbbbVYzDVGqRqAqGYb",(0x23),4)));
if(((3295*2169+5)%37)==0xb)then end
LevelQuest=(0x1d5-0x1d3);
NameMon=((Ap2[7]("DAeReAcftqVsWVtYtYtRtetAtsRV",(0x7b),5)));
if(((1752*1020+2)%92)==0x45)then end
CFrameQuest=CFrame.new((5446.8793945313+0x0),(601.62945556641*1.0),(749.45672607422+0x1-0x1));
CFrameMon=CFrame.new((4729.09423828125+0x0),(590.436767578125+0x1-0x1),-(36.97627639770508+0x0));
elseif MyLevel==(0x92d-0x289)or MyLevel<=(0xaf18-0xa85c)then
Mon=((Ap2[7]("YRfWfzYc",(0x8b),1)) .. (Ap2[7]("XcfzeVXf",(0x8b),1)) .. (Ap2[7]("XtfsYXYz",(0x8b),1)) .. (Ap2[7]("XffGfzYG",(0x8b),1)));
if(((3984*3129+3)%65)==0x2d)then end
LevelQuest=((1+0x263)-0x263);
if(((2545*421+2)%71)==0x13)then end
NameQuest=((Ap2[7]("ffARXRAb",(0x3f),5)) .. (Ap2[7]("AXAqYbXs",(0x3f),5)) .. (Ap2[7]("AWAqfAXe",(0x3f),5)) .. (Ap2[7]("AYARAeAA",(0x3f),5)));
NameMon=((Ap2[7]("zcbeqtqDqqAeDeAR",(0x3e),1)) .. (Ap2[7]("VWbRzsqYqDAbADfb",(0x3e),1)));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x1511) end
CFrameQuest=CFrame.new((2180.54126+0x0),(27.8156815+0x1-0x1),-(6741.5498+0x1-0x1),-(0.965929747*1.0),(0x283-0x283),(0.258804798*1.0),(0xf7-0xf7),((1+0x59)-0x59),(0x370-0x370),
-(0.258804798+0x0),(0x289-0x289),-(0.965929747+0x1-0x1));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x9f31) end
CFrameMon=CFrame.new((2286.0078125+0x0),(73.13391876220703*1.0),-(7159.80908203125*1.0));
elseif MyLevel==(0xb*0x9c+0x9)or MyLevel<=((1774+0x10d)-0x10d)then
Mon=((Ap2[7]("WYbeRsztVVGzWfXe",(0x2d),3)) .. (Ap2[7]("XAAYWsXRDcGzWftD",(0x2d),3)) .. (Ap2[7]("sGRffGRWDcWqWfzG",(0x2d),3)) .. (Ap2[7]("YDDVetXWWeVX",(0x2d),3)));
if(((1614*1383+6)%89)>=0x59)then end
NameMon=((Ap2[7]("eGecsWsfet",(0xdc),6)) .. (Ap2[7]("GteGGWfYtX",(0xdc),6)) .. (Ap2[7]("eDeDDRfYtV",(0xdc),6)) .. (Ap2[7]("ebeRtDtD",(0xdc),6)));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x7ed8) end
NameQuest=((Ap2[7]("fWAYXYXD",(0xc3),5)) .. (Ap2[7]("AtAeYDAz",(0xc3),5)) .. (Ap2[7]("AfAefcAq",(0xc3),5)) .. (Ap2[7]("ARAYAqXc",(0xc3),5)));
if(((2073*1037+1)%64)>=0x40)then end
LevelQuest=(0x2*0x1+0x0);
CFrameQuest=CFrame.new((2179.98828125+0x1-0x1),(28.731239318848+0x1-0x1),-(6740.0551757813*1.0));
CFrameMon=CFrame.new((3656.773681640625+0x0),(160.52406311035156+0x0),-(7001.5986328125+0x1-0x1));
elseif MyLevel==((1775+0x16e)-0x16e)or MyLevel<=(0x1ea*0x2+0x333)then
Mon=((Ap2[7]("sYDqeceGeVcYttzccqVqVWbAzVzc",(0xbe),1)));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x50ce) end
LevelQuest=(0x7f-0x7e);
NameQuest=((Ap2[7]("sAtetXtRWRcsRcWXVt",(0xdc),2)) .. (Ap2[7]("WttqtWczcWcWbbRt",(0xdc),2)));
if(((1118*3003+1)%81)>=0x51)then end
NameMon=((Ap2[7]("ccsWsetetecstzqYWGRWRtWYWeRq",(0xdb),4)));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xbd0d) end
CFrameQuest=CFrame.new(-(10581.6563*1.0),(330.872955*1.0),-(8761.18652+0x1-0x1),-(0.882952213+0x1-0x1),(0x36d-0x36d),(0.469463557*1.0),(0x2f9-0x2f9),(0x229-0x228),(0x42-0x42),
-(0.469463557*1.0),(0x0-0x0),-(0.882952213+0x1-0x1));
if Ap2[6](Ap2[10][2])~=273819350 then error(0xa1df) end
CFrameMon=CFrame.new(-(10407.5263671875+0x1-0x1),(331.76263427734375*1.0),-(8368.5166015625+0x1-0x1));
elseif MyLevel==(0xa6b-0x363)or MyLevel<=(0xd5c0-0xcea0)then
Mon=((Ap2[7]("tbctRscWReWbqAXWbDVtVfVzVWqbAe",(0x9c),2)));
LevelQuest=(0xf5-0xf3);
if(((3425*1982+1)%43)>=0x2b)then end
NameQuest=((Ap2[7]("XeGcbRfVbVtXffAGeG",(0xde),3)) .. (Ap2[7]("fbRWYVWzDAGYVsee",(0xde),3)));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xe706) end
NameMon=((Ap2[7]("ARzbzsXsXsAtAXefDGYbYYYffWftft",(0x5c),4)));
CFrameQuest=CFrame.new(-(10581.6563*1.0),(330.872955*1.0),-(8761.18652*1.0),-(0.882952213+0x1-0x1),(0x2e4-0x2e4),(0.469463557*1.0),(0x1b6-0x1b6),(0x1b-0x1a),((0+0x21a)-0x21a),
-(0.469463557*1.0),(0x0-0x0),-(0.882952213+0x0));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xa497) end
CFrameMon=CFrame.new(-(10994.701171875*1.0),(352.38140869140625+0x0),-(9002.1103515625*1.0));
elseif MyLevel==(0x558c-0x4e6b)or MyLevel<=(0xc*0x9a+0x1)then
Mon=((Ap2[7]("bzqsVVzszsqsbXAVYGYXfefbAb",(0x21),6)));
LevelQuest=(0x9-0x8);
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x60a2) end
NameQuest=((Ap2[7]("ARzqXfzV",(0x5a),4)) .. (Ap2[7]("AtzDzeXt",(0x5a),4)) .. (Ap2[7]("qWqzAzzR",(0x5a),4)) .. (Ap2[7]("zYXYzRXc",(0x5a),4)));
if(((3615*1904+5)%93)==0x53)then end
NameMon=((Ap2[7]("eVsAefeAtDcqzVtXRRbDbtqtqR",(0xc7),1)));
CFrameQuest=CFrame.new(-(13234.04+0x1-0x1),(331.488495+0x0),-(7625.40137*1.0),(0.707134247*1.0),-(0x0-0x0),-(0.707079291+0x0),((0+0x190)-0x190),((1+0xa4)-0xa4),-(0x2cd-0x2cd),
(0.707079291+0x1-0x1),(0x16d-0x16d),(0.707134247*1.0));
CFrameMon=CFrame.new(-(13274.478515625*1.0),(332.3781433105469+0x1-0x1),-(7769.58056640625+0x0));
elseif MyLevel==(0xa2b-0x2f1)or MyLevel<=(0x9df-0x274)then
Mon=((Ap2[7]("sVcYRXsV",(0xc7),6)) .. (Ap2[7]("sbtVcfcz",(0xc7),6)) .. (Ap2[7]("tAsztRcc",(0xc7),6)) .. (Ap2[7]("tstsssGX",(0xc7),6)) .. (Ap2[7]("tfcWcA",(0xc7),6)));
LevelQuest=(0xcc-0xca);
if(((632*2040+4)%50)==0x27)then end
NameQuest=((Ap2[7]("ctWbWfRfceRYWtRY",(0x90),5)) .. (Ap2[7]("RzRVczRXWbRbRDRf",(0x90),5)));
if(((623*2316+5)%14)>=0xe)then end
NameMon=((Ap2[7]("WXbGVfWX",(0x94),6)) .. (Ap2[7]("RzbXbeVY",(0x94),6)) .. (Ap2[7]("WDWYWVbb",(0x94),6)) .. (Ap2[7]("WRWRRRtf",(0x94),6)) .. (Ap2[7]("WebqbD",(0x94),6)));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x23df) end
CFrameQuest=CFrame.new(-(13234.04+0x1-0x1),(331.488495+0x1-0x1),-(7625.40137+0x0),(0.707134247+0x0),-(0x0-0x0),-(0.707079291+0x0),(0x13-0x13),(0x1a1-0x1a0),-(0x354-0x354),
(0.707079291+0x0),((0+0x1b7)-0x1b7),(0.707134247+0x1-0x1));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x4824) end
CFrameMon=CFrame.new(-(13680.607421875*1.0),(501.08154296875*1.0),-(6991.189453125*1.0));
elseif MyLevel==(0xed80-0xe614)or MyLevel<=((1924+0x28d)-0x28d)then
Mon=((Ap2[7]("AXYYfRfeYYYqetAGYWDVGVDVGf",(0xd1),5)));
LevelQuest=(0x7-0x6);
NameQuest=((Ap2[7]("zzqfqtqYAA",(0x3f),4)) .. (Ap2[7]("VDVeqtVzqf",(0x3f),4)) .. (Ap2[7]("zRVGqAzAqc",(0x3f),4)) .. (Ap2[7]("VzAe",(0x3f),4)));
NameMon=((Ap2[7]("qGWzbWVsVsqfYVXYqqqRXXzYXe",(0x2b),4)));
if(((542*2491+3)%77)>=0x4d)then end
CFrameQuest=CFrame.new(-(12680.3818+0x0),(389.971039+0x1-0x1),-(9902.01953+0x0),-(0.0871315002+0x1-0x1),(0x246-0x246),(0.996196866+0x1-0x1),(0x199-0x199),(0x57-0x56),((0+0x146)-0x146),
-(0.996196866*1.0),(0x0-0x0),-(0.0871315002+0x0));
CFrameMon=CFrame.new(-(12256.16015625*1.0),(331.73828125*1.0),-(10485.8369140625+0x0));
elseif MyLevel==(0x2c7*0x2+0x1f7)or MyLevel<=(0x7b60-0x73aa)then
Mon=((Ap2[7]("qVqbzAYX",(0x8b),2)) .. (Ap2[7]("zfzRzYXt",(0x8b),2)) .. (Ap2[7]("qzXzDezW",(0x8b),2)) .. (Ap2[7]("zfqWXGzW",(0x8b),2)));
if(((2762*341+4)%23)==0x6)then end
LevelQuest=(0xd5-0xd3);
if(((652*2156+2)%68)==0xd)then end
NameQuest=((Ap2[7]("qqVYVsVAXXVb",(0x2e),4)) .. (Ap2[7]("bXVYbcbVzVVt",(0x2e),4)) .. (Ap2[7]("beVebqVVAD",(0x2e),4)));
NameMon=((Ap2[7]("sXDGGXsVebtt",(0xb5),1)) .. (Ap2[7]("GtGGGAfeGccG",(0xb5),1)) .. (Ap2[7]("DzGAGssf",(0xb5),1)));
CFrameQuest=CFrame.new(-(12680.3818+0x1-0x1),(389.971039+0x0),-(9902.01953*1.0),-(0.0871315002+0x0),(0x177-0x177),(0.996196866+0x0),(0x4a-0x4a),(0x253-0x252),(0x6e-0x6e),
-(0.996196866*1.0),(0x321-0x321),-(0.0871315002*1.0));
if(((1969*2777+1)%78)==0x1)then end
CFrameMon=CFrame.new(-(13457.904296875+0x1-0x1),(391.545654296875*1.0),-(9859.177734375+0x0));
elseif MyLevel==((1975+0x13c)-0x13c)or MyLevel<=(0x12*0x6f+0x1)then
Mon=((Ap2[7]("WebXbqbtVtVRqcVRWXXsADARAeYYAt",(0x31),6)));
if Ap2[6](Ap2[10][2])~=273819350 then error(0xa03d) end
LevelQuest=(0x13-0x12);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x289d) end
NameQuest=((Ap2[7]("XztbDVsztzcYsXWfVfRGRGWsVD",(0xaf),3)));
NameMon=((Ap2[7]("VXVeVtqqqqzbzVAbGeXzAYAbfXfDDq",(0x58),2)));
CFrameQuest=CFrame.new(-(9479.2168*1.0),(141.215088+0x1-0x1),(5566.09277*1.0),(0x0-0x0),(0x0-0x0),(0x78-0x77),(0x0-0x0),((1+0x14e)-0x14e),-(0x37b-0x37b),-(0x1a9-0x1a8),(0x111-0x111),(0x2d8-0x2d8));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x687a) end
CFrameMon=CFrame.new(-(8763.7236328125+0x0),(165.72299194335938+0x0),(6159.86181640625+0x0));
elseif MyLevel==(0xb22-0x352)or MyLevel<=(0x99c-0x1b4)then
Mon=((Ap2[7]("ARfRYeYDYDYXeDAWGAGeGRGbGs",(0xd3),5)));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x1861) end
LevelQuest=(0x2*0x1+0x0);
if(((2016*1895+1)%44)>=0x2c)then end
NameQuest=((Ap2[7]("sRDqGcDsGYDeDDDbezsYeseGfz",(0x65),5)));
NameMon=((Ap2[7]("ARAVYWYsYbDttcDcDcGGDzefts",(0x25),2)));
CFrameQuest=CFrame.new(-(9479.2168+0x0),(141.215088*1.0),(5566.09277+0x1-0x1),(0x164-0x164),(0x1ea-0x1ea),(0x1ba-0x1b9),((0+0x1ee)-0x1ee),(0x2a5-0x2a4),-(0x2a7-0x2a7),-(0x2a-0x29),(0x288-0x288),((0+0x30f)-0x30f));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x9d92) end
CFrameMon=CFrame.new(-(10144.1318359375+0x0),(138.62667846679688+0x0),(5838.0888671875+0x0));
elseif MyLevel==(0x1a3*0x2+0x4a3)or MyLevel<=(0xb1*0x2+0x69f)then
Mon=((Ap2[7]("zAXRsGcbbVbftVRscAGWqGcV",(0x26),3)));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xca98) end
LevelQuest=(0x18d-0x18c);
if(((3050*410+3)%19)==0x3)then end
NameQuest=((Ap2[7]("VVtDWzAWDGbYVRfseAXVqsefWq",(0xc5),3)));
if Ap2[6](Ap2[10][2])~=273819350 then error(0xe553) end
NameMon=((Ap2[7]("feDtDWftXqGRecsstAtttcsA",(0xca),6)));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xe64c) end
CFrameQuest=CFrame.new(-(9516.99316*1.0),(172.017181+0x0),(6078.46533+0x1-0x1),(0x0-0x0),((0+0x33f)-0x33f),-(0x52-0x51),(0x2b9-0x2b9),(0x298-0x297),(0x2a0-0x2a0),(0x264-0x263),(0x139-0x139),((0+0xc5)-0xc5));
CFrameMon=CFrame.new(-(9505.8720703125+0x0),(172.10482788085938+0x0),(6158.9931640625+0x1-0x1));
elseif MyLevel==((2050+0x310)-0x310)or MyLevel<=(0x1ee*0x2+0x43e)then
Mon=((Ap2[7]("qbszXAGYqsefbcqWVbYqAADYGGVD",(0x2e),3)));
LevelQuest=(0x2*0x1+0x0);
if(((3404*4030+4)%16)>=0x10)then end
NameQuest=((Ap2[7]("qeYXfqzVARzRVseGcYcADqRVVc",(0xa2),3)));
if(((3261*3307+1)%40)==0x1e)then end
NameMon=((Ap2[7]("WsWDWVbqRztWVtqYzcXYzVADAcXf",(0x44),6)));
if(((1995*1321+3)%44)==0x21)then end
CFrameQuest=CFrame.new(-(9516.99316+0x0),(172.017181+0x1-0x1),(6078.46533*1.0),(0x2d4-0x2d4),(0x0-0x0),-(0x1da-0x1d9),((0+0x2a6)-0x2a6),(0x33c-0x33b),((0+0x383)-0x383),((1+0x9a)-0x9a),((0+0x62)-0x62),((0+0x214)-0x214));
CFrameMon=CFrame.new(-(9582.0224609375+0x1-0x1),(6.251527309417725+0x0),(6205.478515625+0x1-0x1));
elseif MyLevel==(0x3e3*0x2+0x55)or MyLevel<=(0x12*0x74+0xb)then
Mon=((Ap2[7]("GGcVtRWXRDWXcszczqzzzeXY",(0xed),1)));
LevelQuest=(0x297-0x296);
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x3dd1) end
NameQuest=((Ap2[7]("tseGeWsARXsWtscstzcqWecsRbRfRs",(0xd1),4)));
NameMon=((Ap2[7]("AGAzYYAzAtqqDWGGGsGfeXGD",(0xf3),6)));
CFrameQuest=CFrame.new(-(2104.3908691406+0x0),(38.104167938232+0x0),-(10194.21875*1.0),(0x110-0x110),(0x64-0x64),-(0x17-0x16),(0x1c4-0x1c4),(0x1d-0x1c),((0+0x18b)-0x18b),(0x16-0x15),((0+0x342)-0x342),((0+0x121)-0x121));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xe96e) end
CFrameMon=CFrame.new(-(2143.241943359375+0x1-0x1),(47.72198486328125+0x1-0x1),-(10029.9951171875*1.0));
elseif MyLevel==(0x10680-0xfe4c)or MyLevel<=(0x50*0x2+0x7ac)then
Mon=((Ap2[7]("sRstsAeVtfcV",(0xc8),1)) .. (Ap2[7]("XRDVeYeetGtX",(0xc8),1)) .. (Ap2[7]("Dqstsqss",(0xc8),1)));
if(((2981*339+6)%69)>=0x45)then end
LevelQuest=(0x2*0x1+0x0);
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xb17d) end
NameQuest=((Ap2[7]("RDRtRDWXzzVRzXqqqbAAfcYqYWfYDX",(0x8),1)));
if(((1145*3713+4)%25)>=0x19)then end
NameMon=((Ap2[7]("AzYsGDDeeqsR",(0xa3),1)) .. (Ap2[7]("ezAYDsDVetes",(0xa3),1)) .. (Ap2[7]("YWYsGWGb",(0xa3),1)));
CFrameQuest=CFrame.new(-(2104.3908691406+0x0),(38.104167938232+0x1-0x1),-(10194.21875*1.0),(0x0-0x0),((0+0x1f6)-0x1f6),-((1+0x201)-0x201),(0x0-0x0),((1+0x11d)-0x11d),(0x322-0x322),(0x12e-0x12d),(0x241-0x241),(0x0-0x0));
if(((2265*3191+5)%39)>=0x27)then end
CFrameMon=CFrame.new(-(1859.35400390625+0x1-0x1),(38.10316848754883*1.0),-(10422.4296875+0x1-0x1));
elseif MyLevel==((2125+0x169)-0x169)or MyLevel<=(0x1f5*0x2+0x47b)then
Mon=((Ap2[7]("cGcVRAbVzsWAbDbsbAzsYAqfqbXV",(0xa2),2)));
LevelQuest=((1+0x1cc)-0x1cc);
NameQuest=((Ap2[7]("qVbYzWVtqR",(0x2c),5)) .. (Ap2[7]("bAbXzfVYqW",(0x2c),5)) .. (Ap2[7]("btbXzXzzbc",(0x2c),5)) .. (Ap2[7]("VAbDqVqz",(0x2c),5)));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xe150) end
NameMon=((Ap2[7]("cfVqcVcRDfXYsARbRRADWAAXqzzt",(0x93),3)));
CFrameQuest=CFrame.new(-(820.64825439453+0x0),(65.819526672363+0x1-0x1),-(10965.795898438*1.0),(0xbb-0xbb),(0x14-0x14),-(0x260-0x25f),(0xcc-0xcc),(0x9f-0x9e),(0x32c-0x32c),(0x19-0x18),(0x38-0x38),(0x37d-0x37d));
CFrameMon=CFrame.new(-(872.24658203125+0x0),(65.81957244873047+0x0),-(10919.95703125*1.0));
elseif MyLevel==(0x2db*0x2+0x2b0)or MyLevel<=(0x906-0x6f)then
Mon=((Ap2[7]("AYzVXXDRYbXYAD",(0x57),4)) .. (Ap2[7]("zRzfDGYsXXXsXb",(0x57),4)) .. (Ap2[7]("zRzYXAXGzV",(0x57),4)));
LevelQuest=(0xce-0xcc);
NameQuest=((Ap2[7]("zqbcztVfzA",(0x3b),1)) .. (Ap2[7]("VYbWzXVczX",(0x3b),1)) .. (Ap2[7]("VWbWzfzDVY",(0x3b),1)) .. (Ap2[7]("bYbzqqqD",(0x3b),1)));
NameMon=((Ap2[7]("fXzYzWAb",(0x93),2)) .. (Ap2[7]("qzzYqbYY",(0x93),2)) .. (Ap2[7]("qAADfqzt",(0x93),2)) .. (Ap2[7]("qYzezAzt",(0x93),2)) .. (Ap2[7]("qGzcXA",(0x93),2)));
CFrameQuest=CFrame.new(-(820.64825439453+0x0),(65.819526672363+0x0),-(10965.795898438+0x1-0x1),(0x204-0x204),(0x1c3-0x1c3),-(0x305-0x304),(0x6d-0x6d),(0x11-0x10),(0x26c-0x26c),((1+0x270)-0x270),(0x37e-0x37e),((0+0xbe)-0xbe));
if(((2160*1442+6)%39)==0x1f)then end
CFrameMon=CFrame.new(-(558.06103515625*1.0),(112.04895782470703*1.0),-(11290.7744140625+0x1-0x1));
elseif MyLevel==(0x1c*0x4e+0x10)or MyLevel<=(0x16c*0x2+0x5d8)then
Mon=((Ap2[7]("tAVRbszXqsqDGDYDYtYbYeDsDfeW",(0x30),1)));
LevelQuest=(0x377-0x376);
NameQuest=((Ap2[7]("YWXDXcfRXVYbffYXYDsb",(0x4a),5)));
if Ap2[6](Ap2[10][2])~=273819350 then error(0x5c16) end
NameMon=((Ap2[7]("sAtGsVcYcqcDbRzDWeWcWqbAbtzW",(0xba),2)));
CFrameQuest=CFrame.new(-(2021.32007+0x1-0x1),(37.7982254*1.0),-(12028.7295+0x1-0x1),(0.957576931+0x0),-(8.80302053e-8*1.0),
(0.288177818*1.0),(6.9301187e-8+0x1-0x1),(0x19-0x18),(7.51931211e-8*1.0),-(0.288177818*1.0),-(5.2032135e-8+0x0),(0.957576931+0x1-0x1));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xd7c9) end
CFrameMon=CFrame.new(-(2374.13671875+0x0),(37.79826354980469+0x1-0x1),-(12125.30859375+0x1-0x1));
elseif MyLevel==(0x7*0x13d+0x6)or MyLevel<=(0xa6eb-0x9e22)then
Mon=((Ap2[7]("cbtfsqtcVfWAttRAcGRt",(0xdb),4)));
if(((824*2385+6)%91)==0x1)then end
LevelQuest=(0x2df-0x2dd);
NameQuest=((Ap2[7]("btXYctDzVDztXAssfVRA",(0x6a),3)));
NameMon=((Ap2[7]("zAVtVfVqYtXeVVzeqRzV",(0x30),4)));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xaacb) end
CFrameQuest=CFrame.new(-(2021.32007+0x1-0x1),(37.7982254+0x0),-(12028.7295+0x1-0x1),(0.957576931*1.0),-(8.80302053e-8*1.0),
(0.288177818+0x0),(6.9301187e-8+0x0),(0x1f6-0x1f5),(7.51931211e-8+0x0),-(0.288177818+0x0),-(5.2032135e-8+0x1-0x1),(0.957576931+0x1-0x1));
if(((177*2834+2)%19)==0xf)then end
CFrameMon=CFrame.new(-(1598.3070068359375+0x0),(43.773197174072266+0x0),-(12244.5810546875+0x0));
elseif MyLevel==(0x20*0x46+0xa)or MyLevel<=(0x1c*0x51+0x6)then
Mon=((Ap2[7]("qfqRzeqRAYDbXbXbAtAVYqGD",(0x62),2)));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x1d01) end
LevelQuest=((1+0x2d2)-0x2d2);
NameQuest=((Ap2[7]("XtGfGWGeezGDsAtXszeR",(0xd0),6)));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xaf1f) end
NameMon=((Ap2[7]("zeVXbGbYbebYtYbbqtztzXzG",(0xa4),5)));
CFrameQuest=CFrame.new(-(1927.91602+0x1-0x1),(37.7981339+0x0),-(12842.5391+0x1-0x1),-(0.96804446+0x0),(4.22142143e-8+0x1-0x1),(0.250778586*1.0),
(4.74911062e-8*1.0),((1+0x2c3)-0x2c3),(1.49904711e-8+0x1-0x1),-(0.250778586*1.0),(2.64211941e-8+0x0),-(0.96804446+0x0));
CFrameMon=CFrame.new(-(1887.8099365234375+0x1-0x1),(77.6185073852539*1.0),-(12998.3505859375+0x1-0x1));
elseif MyLevel==(0xa7*0x2+0x795)or MyLevel<=(0x50d3-0x47d8)then
Mon=((Ap2[7]("RzcsRXRYqWbqWDRzWRWY",(0xf3),4)));
LevelQuest=(0x30-0x2e);
NameQuest=((Ap2[7]("XczXqWzeXzzXXGzbXXDs",(0x48),4)));
NameMon=((Ap2[7]("YRfqfzGXseczeYebezcf",(0x1d),2)));
if(((2423*1669+4)%14)>=0xe)then end
CFrameQuest=CFrame.new(-(1927.91602+0x0),(37.7981339+0x0),-(12842.5391+0x1-0x1),-(0.96804446+0x0),(4.22142143e-8+0x0),(0.250778586+0x0),
(4.74911062e-8+0x1-0x1),(0x1a-0x19),(1.49904711e-8*1.0),-(0.250778586+0x1-0x1),(2.64211941e-8+0x0),-(0.96804446+0x0));
CFrameMon=CFrame.new(-(2216.188232421875+0x0),(82.884521484375+0x0),-(12869.2939453125*1.0));
elseif MyLevel==(0x3c0*0x2+0x17c)or MyLevel<=((2324+0x10c)-0x10c)then
Mon=((Ap2[7]("bDcVRqRsWRXXbqbcWVbYVXbzVA",(0x3),4)));
LevelQuest=((1+0x1d1)-0x1d1);
if(((2272*1505+1)%73)==0x12)then end
NameQuest=((Ap2[7]("szDsDVseGctqtWcYRXze",(0xb6),1)));
NameMon=((Ap2[7]("qWzAzDXeXzXsXeVtYYfcfeDWYt",(0x12),6)));
if(((2350*3672+4)%20)==0xb)then end
CFrameQuest=CFrame.new((233.22836303710938+0x0),(29.876001358032227+0x0),-(12201.2333984375+0x0));
CFrameMon=CFrame.new(-(21.55328369140625*1.0),(80.57499694824219+0x1-0x1),-(12352.3876953125*1.0));
elseif MyLevel==(0x4*0x245+0x1)or MyLevel<=((2349+0x2af)-0x2af)then
Mon=((Ap2[7]("XWYVYVGbGfGGGs",(0xda),5)) .. (Ap2[7]("fbYXeYsVGVDWAe",(0xda),5)) .. (Ap2[7]("XRYDfeDWGXGbDD",(0xda),5)));
if(((3140*2216+6)%55)==0x0)then end
LevelQuest=(0x4c-0x4a);
NameQuest=((Ap2[7]("XeXADXzqtqAzXVcRAWzR",(0x31),3)));
if(((3915*2005+6)%90)==0x2)then end
NameMon=((Ap2[7]("cWsVecWtRcWcbcbcDczcXW",(0xc0),3)) .. (Ap2[7]("GtecfcztftYcVWWVGtYc",(0xc0),3)));
if(((2213*756+2)%13)>=0xd)then end
CFrameQuest=CFrame.new((233.22836303710938+0x1-0x1),(29.876001358032227*1.0),-(12201.2333984375+0x1-0x1));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x7f7e) end
CFrameMon=CFrame.new((582.590576171875+0x1-0x1),(77.18809509277344+0x0),-(12463.162109375+0x0));
elseif MyLevel==(0xa53c-0x9c0e)or MyLevel<=(0x56*0x2+0x89a)then
Mon=((Ap2[7]("DssXczttcDzfcYVAbGzRzD",(0xde),1)));
LevelQuest=(0x2d2-0x2d1);
NameQuest=((Ap2[7]("VGcRRYWsRqVcbqbcVsXf",(0xb2),2)));
if(((3399*922+4)%19)==0x11)then end
NameMon=((Ap2[7]("XffRYzYYfXeAeRGfGAGXGD",(0xd6),5)));
CFrameQuest=CFrame.new((150.5066375732422+0x0),(30.693693161010742+0x0),-(12774.5029296875*1.0));
CFrameMon=CFrame.new((165.1884765625+0x1-0x1),(76.05885314941406+0x1-0x1),-(12600.8369140625*1.0));
elseif MyLevel==((2375+0x59)-0x59)or MyLevel<=(0x4*0x257+0x3)then
Mon=((Ap2[7]("WGcbcDRfcfzAbDWeWqbXWq",(0xf4),4)));
LevelQuest=((2+0x283)-0x283);
NameQuest=((Ap2[7]("VDebetbGcXqqAccGAAzz",(0x34),3)));
if Ap2[6](Ap2[10][2])~=273819350 then error(0xdefd) end
NameMon=((Ap2[7]("DYtfXXYAqVAWzVzVqRDWcR",(0x51),3)));
CFrameQuest=CFrame.new((150.5066375732422+0x0),(30.693693161010742*1.0),-(12774.5029296875*1.0));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x6554) end
CFrameMon=CFrame.new((134.86563110351562+0x0),(77.2476806640625+0x1-0x1),-(12876.5478515625+0x1-0x1));
elseif MyLevel==(0x24*0x42+0x18)or MyLevel<=(0x1aa*0x2+0x624)then
Mon=((Ap2[7]("DYGRGXeReRGRffcGtccbcttf",(0xb7),6)));
if(((498*3678+2)%76)==0x39)then end
LevelQuest=((1+0x156)-0x156);
if(((4057*1640+2)%71)==0x1d)then end
NameQuest=((Ap2[7]("ztqXGDDctbtYbDDcYVcAss",(0xbc),3)));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x484f) end
NameMon=((Ap2[7]("bVbccsGfzAGzDzVssGbXXzft",(0xf3),3)));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x6889) end
CFrameQuest=CFrame.new(-(1150.0400390625+0x1-0x1),(20.378934860229492*1.0),-(14446.3349609375+0x0));
if(((2270*1958+4)%88)==0x9)then end
CFrameMon=CFrame.new(-(1310.5003662109375+0x0),(26.016523361206055+0x1-0x1),-(14562.404296875+0x1-0x1));
elseif MyLevel==(0xbd5-0x25c)or MyLevel<=(0xa53-0xc2)then
Mon=((Ap2[7]("fcYfYsYDtXeADGDYDGDW",(0x88),4)));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xa7e0) end
LevelQuest=(0x2fc-0x2fa);
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x158a) end
NameQuest=((Ap2[7]("AfVsVzzDqWAezGAAXqYYDs",(0x6e),2)));
if Ap2[6](Ap2[10][2])~=273819350 then error(0x98b2) end
NameMon=((Ap2[7]("GfcfcGtXVDWGtWtetstW",(0x7e),5)));
if(((1442*944+4)%31)==0x1d)then end
CFrameQuest=CFrame.new(-(1150.0400390625+0x0),(20.378934860229492+0x0),-(14446.3349609375+0x0));
if(((2600*1480+3)%47)==0x4)then end
CFrameMon=CFrame.new(-(880.2006225585938+0x1-0x1),(71.24776458740234+0x1-0x1),-(14538.609375+0x1-0x1));
elseif MyLevel==(0xad2-0x140)or MyLevel<=(0xc*0xce+0x2)then
Mon=((Ap2[7]("ccsDtXtbVeRbtWcAcqRqcV",(0xde),4)));
LevelQuest=((1+0x36b)-0x36b);
if(((508*1819+4)%22)==0x3)then end
NameQuest=((Ap2[7]("VqAGqXXRWesfsVbeeffz",(0x85),3)));
NameMon=((Ap2[7]("ffDfRXfXVzeVRtqVXRqRsR",(0x11),3)));
if(((959*135+1)%65)>=0x41)then end
CFrameQuest=CFrame.new(-(16547.748046875+0x1-0x1),(61.13533401489258+0x1-0x1),-(173.41360473632812+0x1-0x1));
if(((3434*3027+2)%82)==0x4d)then end
CFrameMon=CFrame.new(-(16442.814453125*1.0),(116.13899993896484+0x1-0x1),-(264.4637756347656+0x0));
elseif MyLevel==(0xb7*0x2+0x83d)or MyLevel<=(0x2d8*0x2+0x42c)then
Mon=((Ap2[7]("ttWcGWRVccqcYcRcRtGW",(0x30),3)));
if(((474*979+5)%67)==0x6)then end
LevelQuest=(0x241-0x23f);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x85e3) end
NameQuest=((Ap2[7]("sbebezsecfsDtctXtDbb",(0xcc),4)));
NameMon=((Ap2[7]("bYcXGftRVzDbRVXRqRsR",(0x11),3)));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xf650) end
CFrameQuest=CFrame.new(-(16547.748046875+0x0),(61.13533401489258+0x1-0x1),-(173.41360473632812+0x0));
if(((3795*1754+3)%90)==0x1c)then end
CFrameMon=CFrame.new(-(16901.26171875+0x0),(84.06756591796875+0x1-0x1),-(192.88906860351562+0x0));
elseif MyLevel==(0x22*0x4a+0x9)or MyLevel<=(0xb83-0x18e)then
Mon=((Ap2[7]("cWsetYtqVtWRcRReczRARVRbWY",(0xe0),4)));
if(((2004*586+1)%24)>=0x18)then end
LevelQuest=(0x2cf-0x2cd);
NameQuest=((Ap2[7]("qXXqztXftbsDsAVWeGfb",(0x86),3)));
if(((1368*2748+1)%61)==0x11)then end
NameMon=((Ap2[7]("AbYeYcfcfzfbDbfXAeeDsDtDef",(0xdd),6)));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xb3ca) end
CFrameQuest=CFrame.new(-(16539.078125*1.0),(55.68632888793945+0x1-0x1),(1051.5738525390625+0x0));
CFrameMon=CFrame.new(-(16641.6796875+0x0),(235.7825469970703+0x0),(1031.282958984375*1.0));
elseif MyLevel==(0xa11-0x1b)or MyLevel<=(0xa3c-0x2e)then
Mon=((Ap2[7]("zsbDqbqWzVzWqeRzbDzbqtzsqGXz",(0xac),5)));
LevelQuest=(0x2b7-0x2b6);
NameQuest=((Ap2[7]("ARqXqtzVzDAzXqAfAbft",(0x6c),2)));
if(((3569*3156+1)%17)>=0x11)then end
NameMon=((Ap2[7]("AsXRXYXcAcAGADeVDRYYYqYVDAfc",(0x66),4)));
CFrameQuest=CFrame.new(-(16661.890625*1.0),(105.2862319946289+0x0),(1576.69775390625+0x1-0x1));
if(((221*2333+4)%71)==0x2c)then end
CFrameMon=CFrame.new(-(16587.896484375+0x0),(154.21299743652344+0x0),(1533.40966796875*1.0));
elseif MyLevel==(0xfb77-0xf168)or MyLevel>=(0x27c*0x2+0x530)then
Mon=((Ap2[7]("czVDbsbczDRWYVAVXGYqYzDz",(0x26),1)));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x373d) end
LevelQuest=((2+0x6b)-0x6b);
NameQuest=((Ap2[7]("tqVtqXVWzDVczRXGXbXX",(0x4b),6)));
NameMon=((Ap2[7]("bAqDzcqGqRRfVfAAAWXqAAXf",(0xb5),5)));
if(((1079*2656+4)%89)>=0x59)then end
CFrameQuest=CFrame.new(-(16661.890625+0x0),(105.2862319946289+0x1-0x1),(1576.69775390625+0x0));
CFrameMon=CFrame.new(-(16885.203125+0x0),(114.12911224365234*1.0),(1627.949951171875*1.0));
elseif MyLevel==(0x1ea*0x2+0x654)or MyLevel>=(0x21*0x4f+0x11)then
Mon=((Ap2[7]("bsWDRzWVbYAfqGVAqAbqqsVz",(0x16),4)));
LevelQuest=((2+0x17d)-0x17d);
NameQuest=((Ap2[7]("tsDVGGeReAtbsWtXtcRG",(0xff),2)));
if(((1320*3368+4)%19)==0xe)then end
NameMon=((Ap2[7]("DAYqYcfsfbtVGzDWGWDteAGc",(0x90),4)));
if(((425*2876+6)%54)==0x29)then end
CFrameQuest=CFrame.new(-(16661.890625*1.0),(105.2862319946289*1.0),(1576.69775390625+0x1-0x1));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x7996) end
CFrameMon=CFrame.new(-(16885.203125*1.0),(114.12911224365234+0x1-0x1),(1627.949951171875+0x0));
elseif MyLevel==((2625+0x2e8)-0x2e8)or MyLevel>=((2649+0x109)-0x109)then
Mon=((Ap2[7]("tDceDRqbVAXAGfRtDVzzsfVs",(0x1d),3)));
if(((1151*1351+6)%14)==0x1)then end
LevelQuest=(0x2*0x1+0x0);
NameQuest=((Ap2[7]("tqeVRXGYYebWVVXqWfVs",(0x6d),3)));
if(((3506*3401+2)%84)>=0x54)then end
NameMon=((Ap2[7]("YDtqfRcDcAAcXfAXeVVsqfAz",(0xd5),3)));
if(((781*1399+2)%18)==0xf)then end
CFrameQuest=CFrame.new(-(16661.890625*1.0),(105.2862319946289+0x0),(1576.69775390625*1.0));
CFrameMon=CFrame.new(-(16885.203125+0x1-0x1),(114.12911224365234+0x0),(1627.949951171875+0x1-0x1));
elseif MyLevel==((2650+0x9b)-0x9b)or MyLevel>=(0xf*0xb7+0x5)then
Mon=((Ap2[7]("qtDGbXtVAcAeeGeVYceDbAtq",(0x44),3)));
if Ap2[6](Ap2[10][2])~=273819350 then error(0xeb4a) end
LevelQuest=((2+0x27)-0x27);
NameQuest=((Ap2[7]("XRzRzVXDYAXYAsXqAYGt",(0x5a),4)));
NameMon=((Ap2[7]("YRfqfAGXDbebReeAeteessce",(0xf),2)));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x97ef) end
CFrameQuest=CFrame.new(-(16661.890625+0x0),(105.2862319946289+0x0),(1576.69775390625*1.0));
CFrameMon=CFrame.new(-(16885.203125*1.0),(114.12911224365234+0x1-0x1),(1627.949951171875+0x0));
end
end
end
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x9270) end
function Hop()
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x4e03) end
local SBHL=((Ap2[11])(game:HttpGet(((Ap2[7]("zXqAqezzzzWfRcRbzYAbXVGcAfAtARXfAVXsAsYbfcYWfGfbfqfcYzYcfXezGVGDGGARDXDqGWXDGGDX",(0x32),5)) .. (Ap2[7]("qRzbqYzWzbqtzGzsqGAzAfAcGWfsYWDDXGXDXWfAsfXRffYAYeYtftAtXbYqDqeDeWGXDeGWDGDsDAGX",(0x32),5))))))();
SBHL:Teleport(game.PlaceId);
end
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xe78f) end
function isnil(aQatw)
return(Ap2[9])({9,1,6,1,8},{nil},aQatw);
end
if(((740*590+4)%27)==0x12)then end
local function y02(_ozA)
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x6076) end
return math.floor(tonumber(_ozA)+(0.5*1.0));
end
Number=math.random((0x2f8-0x2f7),(0x5*0x30d40+0x0));
spawn(function()
while wait((0x6c-0x6b))do
for lQe,mljw in pairs((game:GetService(((Ap2[7]("zYzWXDzbXXXzXzAcft",(0x69),2)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Ap2[7]("bRbsVWVsVsXtftXzAfYt",(0x8b),2)))]then
if mljw.Name~=((Ap2[7]("bAqXAc",(0x60),1)))then
if not mljw:FindFirstChild(((Ap2[7]("bAVcqAecGXtWVXWtAf",(0xb8),3))))then
local LLp=Instance.new(((Ap2[7]("eXfqDXDGGDDbGzGfeettGzsX",(0x9e),4))),mljw);
LLp.Name=((Ap2[7]("VYqGqAzGXGqDADYXzW",(0x41),6)));
LLp.ExtentsOffset=Vector3.new(((0+0x16d)-0x16d),((1+0xa2)-0xa2),(0x0-0x0));
LLp.Size=UDim2.new((0x0-0x0),(0x2a9-0x1e1),((0+0x22a)-0x22a),((30+0x27d)-0x27d));
LLp.Adornee=mljw;
LLp.AlwaysOnTop=((0x0==0x0));
local _CcPMy=Instance.new(((Ap2[7]("sVtcYGfAtzYtADqAcq",(0x24),3))),LLp);
_CcPMy.Font=Enum.Font.GothamMedium;
_CcPMy.TextSize=((14+0x2ad)-0x2ad);
_CcPMy.TextWrapped=((not(0x1==0x0)));
_CcPMy.Size=UDim2.new((0x1ac-0x1ab),(0x75-0x75),(0xf-0xe),(0x0-0x0));
_CcPMy.TextYAlignment=Enum.TextYAlignment.Top;
_CcPMy.BackgroundTransparency=((1+0x5)-0x5);
_CcPMy.TextColor3=Color3.fromRGB(((255+0xf7)-0xf7),(0x4fb-0x3fc),(0x7*0x24+0x3));
else
mljw.EspIsland.TextLabel.Text=mljw.Name..((Ap2[7]("fDfcfqGc",(0x50),4)))..
y02(
(((game:GetService(((Ap2[7]("qtVcVfVebcVWVG",(0xa2),5))))).LocalPlayer.Character.Head.Position-mljw.Position)).Magnitude/
(0x207-0x204))..((Ap2[7]("YcfYYqDYfefqDzsWRe",(0x32),2)));
end
end
elseif mljw:FindFirstChild(((Ap2[7]("zbVfVWXsqYqqzqzeXG",(0x3d),4))))then
(mljw:FindFirstChild(((Ap2[7]("YGzbXDfXXWAsYsAzYq",(0x66),4))))):Destroy();
end
end);
end
end
end);
if Ap2[6](Ap2[10][2])~=273819350 then error(0x451d) end
spawn(function()
while wait((0x181-0x180))do
for _cda,Zar in pairs((game:GetService(((Ap2[7]("szDqsDsAcqcbcY",(0xc3),1))))):GetChildren())do
pcall(function()
if not isnil(Zar.Character)then
if _G.Settings.Esp[((Ap2[7]("DWGYRDbstRRARAbRbfqW",(0xe4),1)))]then
if not Zar.Character.Head:FindFirstChild((((Ap2[7]("ceRRcVWbWtVWbYbezW",(0xb8),2)))..Number))then
local zjv=Instance.new(((Ap2[7]("VVXVAVfqRXtXGfcYXGADssVD",(0xf),3))),Zar.Character.Head);
zjv.Name=(Ap2[9])({6,1,9,1,16},{((Ap2[7]("XWAzAYfAYVGXfsfWsX",(0x43),2)))},Number);
zjv.ExtentsOffset=Vector3.new((0x234-0x234),(0x356-0x355),(0x11a-0x11a));
zjv.Size=UDim2.new((0x55-0x54),((200+0x164)-0x164),((1+0xc3)-0xc3),(0x12c-0x10e));
zjv.Adornee=Zar.Character.Head;
zjv.AlwaysOnTop=((not(0x1==0x0)));
local _PhQ5=Instance.new(((Ap2[7]("DcfVYzfteGGGGcGWGc",(0x99),4))),zjv);
_PhQ5.Font=Enum.Font.GothamSemibold;
_PhQ5.FontSize=((Ap2[7]("DeDbtcRsczcY",(0xb8),6)));
_PhQ5.TextWrapped=((1<2));
_PhQ5.Text=Zar.Name..((Ap2[7]("VGzD",(0x23),6)))..
y02(
(((game:GetService(((Ap2[7]("tssXtXeVtesqtY",(0xd3),4))))).LocalPlayer.Character.Head.Position-
Zar.Character.Head.Position)).Magnitude/(0x21d-0x21a))..((Ap2[7]("GYVAYbWWVsDDbXsVAq",(0xe3),3)));
_PhQ5.Size=UDim2.new((0x34c-0x34b),((0+0x16a)-0x16a),(0x16a-0x169),(0x1e5-0x1e5));
_PhQ5.TextYAlignment=((Ap2[7]("cXRqbq",(0x9c),5)));
_PhQ5.BackgroundTransparency=((1+0x31b)-0x31b);
_PhQ5.TextStrokeTransparency=(0.5+0x1-0x1);
if Zar.Team==game.Players.LocalPlayer.Team then
_PhQ5.TextColor3=Color3.fromRGB((0x4*0x2+0x2a),(0x27*0x2+0x7a),(0xf*0x2+0x14));
else
_PhQ5.TextColor3=Color3.fromRGB((0x21*0x6+0x2),(0xc*0x4+0x2),(0xd*0x3+0xb));
end
else
Zar.Character.Head[((Ap2[7]("fqAVAAXDYWGWGDDGeA",(0x77),1)))..Number].TextLabel.Text=Zar.Name..((Ap2[7]("XXRcXR",(0x1c),4)))..
y02(
(((game:GetService(((Ap2[7]("bsqeAbXcXeYDfR",(0x5b),1))))).LocalPlayer.Character.Head.Position-
Zar.Character.Head.Position)).Magnitude/(0x34b-0x348))..((Ap2[7]("tRVczczXXY",(0x48),1)) .. (Ap2[7]("bWzfzfqesb",(0x48),1)) .. (Ap2[7]("qYztzAqzXY",(0x48),1)) .. (Ap2[7]("bYWVRRRf",(0x48),1)))..
y02(
Zar.Character.Humanoid.Health*(0x7d0-0x76c)/Zar.Character.Humanoid.MaxHealth)..((Ap2[7]("Wb",(0xdd),4)));
end
elseif Zar.Character.Head:FindFirstChild(((Ap2[7]("YWAtAtfGXqfqYGfbYD",(0xc7),5)))..Number)then
(Zar.Character.Head:FindFirstChild(((Ap2[7]("tVbtVqzAztqeXfXtAY",(0x2a),1)))..Number)):Destroy();
end
end
end);
end
end
end);
spawn(function()
while wait((0x2d9-0x2d8))do
for _VJux,_NNwtC in pairs(game.Workspace.ChestModels:GetChildren())do
pcall(function()
if string.find(_NNwtC.Name,((Ap2[7]("eDstYVYAqs",(0x2c),3))))then
if _G.Settings.Esp[((Ap2[7]("ADAsesXRGqsteetGcV",(0xa1),1)))]then
if string.find(_NNwtC.Name,((Ap2[7]("tbebsDeWez",(0xcb),4))))then
if not _NNwtC:FindFirstChild((((Ap2[7]("AtYXfGfceGfzDfst",(0x3b),2)))..Number))then
local Uzjao=Instance.new(((Ap2[7]("YsfAYsGYGfDWsestccWsceWz",(0x8d),1))),_NNwtC);
Uzjao.Name=(Ap2[9])({6,1,9,1,16},{((Ap2[7]("bqRGRVVzWzbsWqbY",(0xf),4)))},Number);
Uzjao.ExtentsOffset=Vector3.new((0x0-0x0),(0x260-0x25f),(0x2b3-0x2b3));
Uzjao.Size=UDim2.new((0x1b-0x1a),(0x1a0-0xd8),((1+0x88)-0x88),(0x72-0x54));
Uzjao.Adornee=_NNwtC;
Uzjao.AlwaysOnTop=((not(0x1==0x0)));
local _kt2JA=Instance.new(((Ap2[7]("DGDccVDAfsbtRbcAYe",(0x9c),3))),Uzjao);
_kt2JA.Font=Enum.Font.Nunito;
_kt2JA.FontSize=((Ap2[7]("bqffqGqADzGc",(0x93),3)));
_kt2JA.TextWrapped=((1<2));
_kt2JA.Size=UDim2.new(((1+0x204)-0x204),(0x15a-0x15a),(0x1dc-0x1db),(0xec-0xec));
_kt2JA.TextYAlignment=((Ap2[7]("eVsGcs",(0xd),2)));
_kt2JA.BackgroundTransparency=(0x39-0x38);
_kt2JA.TextStrokeTransparency=(0.5*1.0);
if _NNwtC.Name==((Ap2[7]("fDRXqVGcfsXXAVXtGGYAqq",(0x24),3)))then
_kt2JA.TextColor3=Color3.fromRGB((0x12*0x2+0x49),(0x5*0x15+0x4),(0x2be-0x251));
_kt2JA.Text=((Ap2[7]("cGRRRbbWVzbGcDzYbebqVWVA",(0x1b),5)))..((Ap2[7]("eGqX",(0x1d),3)))..
y02(
(((game:GetService(((Ap2[7]("YYXfXVAXXfAAAf",(0xc5),5))))).LocalPlayer.Character.Head.Position-
_NNwtC.RootPart.Position)).Magnitude/(0xa-0x7))..((Ap2[7]("RDtGeGeXeDsbsDtDts",(0xc0),4)));
end
if _NNwtC.Name==((Ap2[7]("zcVqbtzfbcAGAGAXYY",(0x34),1)))then
_kt2JA.TextColor3=Color3.fromRGB((0x10*0xa+0xd),(0x16d-0xcf),(0x9*0x2+0x3));
_kt2JA.Text=((Ap2[7]("DsYDYbfctYeDDDDbDfDs",(0x8a),4)))..((Ap2[7]("DWfb",(0x9c),2)))..
y02(
(((game:GetService(((Ap2[7]("XbfGfsYRfGfzfc",(0x50),5))))).LocalPlayer.Character.Head.Position-
_NNwtC.RootPart.Position)).Magnitude/((3+0x6a)-0x6a))..((Ap2[7]("fGYcfVtAADftGVbfDA",(0xbc),3)));
end
if _NNwtC.Name==((Ap2[7]("AbYYGzGbDWsceqWqctteRGWV",(0x9a),1)))then
_kt2JA.TextColor3=Color3.fromRGB((0x50-0x3c),(0x1068-0xfa0),(0x3af-0x2e7));
_kt2JA.Text=((Ap2[7]("DzGsebsXcbbetctetbcGRtRsVf",(0xe1),2)))..((Ap2[7]("GWeD",(0x77),1)))..
y02(
(((game:GetService(((Ap2[7]("tVsetesftbtDtt",(0xd9),4))))).LocalPlayer.Character.Head.Position-
_NNwtC.RootPart.Position)).Magnitude/(0x2*0x1+0x1))..((Ap2[7]("XbYAfYtsXcfbGqbADX",(0xbd),3)));
end
else
_NNwtC[((Ap2[7]("zbVzqzVAqVAVAtYR",(0x39),1)))..Number].TextLabel.Text=_NNwtC.Name..((Ap2[7]("VebczbbG",(0xfc),1)))..
y02(
(((game:GetService(((Ap2[7]("RctXWqRWRXbRVt",(0xf9),1))))).LocalPlayer.Character.Head.Position-
_NNwtC.RootPart.Position)).Magnitude/(0x45-0x42))..((Ap2[7]("qfAcDzfGVRYXXsDzts",(0x7a),3)));
end
end
elseif _NNwtC:FindFirstChild(((Ap2[7]("AsfbfbXRYqYeffDc",(0xd5),5)))..Number)then
(_NNwtC:FindFirstChild(((Ap2[7]("RsRbRbcRWqWeRfWc",(0x8d),5)))..Number)):Destroy();
end
end
end);
end
end
end);
if(((2325*2287+6)%62)==0x31)then end
spawn(function()
while wait((0x17d-0x17c))do
for _lj5bF,RoYH in pairs(game.Workspace:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Ap2[7]("VcVXVtXVqqVYbeVtVRXGVqqXzAqW",(0x1a),4)))]then
if RoYH.Name and string.find(RoYH.Name,((Ap2[7]("YsYefYGfGc",(0x91),1))))then
if not RoYH.Handle:FindFirstChild((((Ap2[7]("DXfqGfGcfeeGeWtAsceAceRYsV",(0xbf),6)))..Number))then
local k5qTI=Instance.new(((Ap2[7]("DcYXsWqAAtbAccYAGczAGcDf",(0x98),3))),RoYH.Handle);
k5qTI.Name=(Ap2[9])({6,1,9,1,16},{((Ap2[7]("GeRAXRRDbVXcefsbAsYftRtDtV",(0x26),3)))},Number);
k5qTI.ExtentsOffset=Vector3.new((0xfd-0xfd),(0x1ec-0x1eb),(0x1bd-0x1bd));
k5qTI.Size=UDim2.new(((1+0x298)-0x298),(0x8*0x19+0x0),(0x1bb-0x1ba),(0x2*0x2+0x1a));
k5qTI.Adornee=RoYH.Handle;
k5qTI.AlwaysOnTop=((not(0x1==0x0)));
local Wa1Ao=Instance.new(((Ap2[7]("qszGzzXsYfXYXGAzfs",(0x6d),2))),k5qTI);
Wa1Ao.Font=Enum.Font.GothamSemibold;
Wa1Ao.FontSize=((Ap2[7]("fqDDtAczcstR",(0xc0),6)));
Wa1Ao.TextWrapped=((0x0==0x0));
Wa1Ao.Size=UDim2.new((0x1c8-0x1c7),((0+0x182)-0x182),(0x219-0x218),(0x354-0x354));
Wa1Ao.TextYAlignment=((Ap2[7]("AqGYDX",(0xa8),1)));
Wa1Ao.BackgroundTransparency=(0xb2-0xb1);
Wa1Ao.TextStrokeTransparency=(0.5+0x1-0x1);
Wa1Ao.TextColor3=Color3.fromRGB((0x2*0x7f+0x1),(0x1e*0x8+0xf),((255+0x1c5)-0x1c5));
Wa1Ao.Text=RoYH.Name..((Ap2[7]("qGXD",(0x13),6)))..
y02(
(((game:GetService(((Ap2[7]("GteXsDestetYRG",(0x3),2))))).LocalPlayer.Character.Head.Position-
RoYH.Handle.Position)).Magnitude/(0x2*0x1+0x1))..((Ap2[7]("AAAtYbYtDDDbDWYzAD",(0x3),6)));
local _b69=game:GetService(((Ap2[7]("DYeDsGeteDGDeAsfttcYcWcX",(0xf3),5))));
local m11Uf={Color3.fromRGB((0x26*0x6+0x1b),(0x295-0x295),(0x0-0x0)),Color3.fromRGB((0x25da-0x24db),((127+0x1ae)-0x1ae),(0x48-0x48)),
Color3.fromRGB((0x26d9-0x25da),(0x164-0x65),((0+0x185)-0x185)),Color3.fromRGB((0x114-0x114),(0x4e*0x2+0x63),(0x272-0x272)),
Color3.fromRGB((0x1f3-0x1f3),(0x0-0x0),(0x6c*0x2+0x27)),Color3.fromRGB((0x21a-0x1cf),(0x0-0x0),(0x1f0-0x16e)),
Color3.fromRGB((0xcb8-0xc24),(0x0-0x0),(0x1a4-0xd1))};
local SYMb=TweenInfo.new((0x1b3-0x1b2),Enum.EasingStyle.Linear,Enum.EasingDirection.InOut);
(coroutine.wrap(function()
while(((0x1+0x0)==0x1))do
for I5vt,v0My in ipairs(m11Uf)do
local KUz=_b69:Create(Wa1Ao,SYMb,{
TextColor3=v0My
});
KUz:Play();
KUz.Completed:Wait();
end
end
end))();
else
RoYH.Handle[((Ap2[7]("zfXGXXXRfVAqYtYYfReYfVDAse",(0x3d),2)))..Number].TextLabel.Text=RoYH.Name..((Ap2[7]("sVct",(0x99),4)))..
y02(
(((game:GetService(((Ap2[7]("DXeAeWsqeAsftV",(0xf6),5))))).LocalPlayer.Character.Head.Position-
RoYH.Handle.Position)).Magnitude/(0x131-0x12e))..((Ap2[7]("tccYtqRYcecqRzVWXe",(0xd2),2)));
end
end
elseif RoYH.Handle:FindFirstChild(((Ap2[7]("ssGeetDzcWtstVWWtbbzbGbRqY",(0xc0),1)))..Number)then
(RoYH.Handle:FindFirstChild(((Ap2[7]("DAsYtqWzcVtfcWtfRRcWcftRcD",(0xfc),5)))..Number)):Destroy();
end
end);
end
end
end);
spawn(function()
while wait((0x0-0x0))do
for fHMo,rtPSW in pairs(game.Workspace._WorldOrigin:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Ap2[7]("GtWcetetfWRcqcqtbcqWWVbRqRWW",(0x10),3)))]then
if string.find(rtPSW.Name,((Ap2[7]("RRcWcftRcD",(0x8),5))))then
if not rtPSW.Handle:FindFirstChild((((Ap2[7]("DcGWGeeXcfsDsqstcXWtcfcsbb",(0xe7),2)))..Number))then
local GugJ5=Instance.new(((Ap2[7]("fRAtARAzYqYefcYVDXeYfcDR",(0x78),4))),rtPSW.Handle);
GugJ5.Name=(Ap2[9])({6,1,9,1,16},{((Ap2[7]("zqXAYYsDGGbcsWRbzzbfeYsDsG",(0xde),3)))},Number);
GugJ5.ExtentsOffset=Vector3.new((0x0-0x0),(0x10f-0x10e),(0x298-0x298));
GugJ5.Size=UDim2.new((0x20-0x1f),((200+0xe8)-0xe8),(0x2-0x1),(0xb*0x2+0x8));
GugJ5.Adornee=rtPSW.Handle;
GugJ5.AlwaysOnTop=((not(0x1==0x0)));
local UDPx=Instance.new(((Ap2[7]("VGVsVVqGVcXRAsXVXG",(0x46),6))),GugJ5);
UDPx.Font=Enum.Font.GothamSemibold;
UDPx.FontSize=((Ap2[7]("VbqYAzfVfGYt",(0x22),6)));
UDPx.TextWrapped=(((2-1)==0x1));
UDPx.Size=UDim2.new(((1+0x205)-0x205),(0x2d8-0x2d8),((1+0x21f)-0x21f),((0+0xcf)-0xcf));
UDPx.TextYAlignment=((Ap2[7]("GbAAfe",(0x8c),3)));
UDPx.BackgroundTransparency=((1+0x2c2)-0x2c2);
UDPx.TextStrokeTransparency=(0.5+0x0);
UDPx.TextColor3=Color3.fromRGB((0x18*0x2+0xcf),(0xaf5-0x9f6),((255+0x1ba)-0x1ba));
UDPx.Text=rtPSW.Name..((Ap2[7]("sReeebeRettGsVtAWf",(0x1d),2)))..((Ap2[7]("DsGX",(0x8b),1)))..
y02(
(((game:GetService(((Ap2[7]("qRzYXezcAtADfs",(0x71),2))))).LocalPlayer.Character.Head.Position-
rtPSW.Handle.Position)).Magnitude/(0x66-0x63))..((Ap2[7]("GqesefsseWsftDWXVW",(0xfd),2)));
local eZgAH=game:GetService(((Ap2[7]("WfWbWVWsbYVeqzVWqWzYqsAA",(0x93),2))));
local ldigw={Color3.fromRGB((0x23dc-0x22dd),(0x316-0x316),(0x10a-0x10a)),Color3.fromRGB((0x12ed-0x11ee),(0x306-0x287),(0x0-0x0)),
Color3.fromRGB((0x25da-0x24db),(0x30d-0x20e),(0x154-0x154)),Color3.fromRGB(((0+0x19f)-0x19f),(0x66*0x2+0x33),(0x11d-0x11d)),
Color3.fromRGB(((0+0x1d3)-0x1d3),(0x0-0x0),(0x478-0x379)),Color3.fromRGB((0x960-0x915),(0x0-0x0),(0x22*0x2+0x3e)),
Color3.fromRGB(((148+0x23)-0x23),(0x0-0x0),(0x149b-0x13c8))};
local _HWoC=TweenInfo.new((0x204-0x203),Enum.EasingStyle.Linear,Enum.EasingDirection.InOut);
(coroutine.wrap(function()
while((not(0x1==0x0)))do
for _ymY,Mw6 in ipairs(ldigw)do
local _CjvY=eZgAH:Create(UDPx,_HWoC,{
TextColor3=Mw6
});
_CjvY:Play();
_CjvY.Completed:Wait();
end
end
end))();
else
rtPSW.Handle[((Ap2[7]("GAefGqetcWsbtetXctbXcWczVD",(0xdf),2)))..Number].TextLabel.Text=rtPSW.Name..((Ap2[7]("sYDG",(0xd5),5)))..
y02(
(((game:GetService(((Ap2[7]("fseqbDDbfYRWWf",(0x49),3))))).LocalPlayer.Character.Head.Position-
rtPSW.Handle.Position)).Magnitude/(0xb1-0xae))..((Ap2[7]("qWzRVtVsqfqWAfAfXe",(0x27),1)));
end
end
elseif rtPSW.Handle:FindFirstChild(((Ap2[7]("bWVVVtqYAGzeXXzRAYfRAGAcDq",(0x65),2)))..Number)then
(rtPSW.Handle:FindFirstChild(((Ap2[7]("RqRbbAbsRDVfVcqzqsbzXDAXqW",(0x51),6)))..Number)):Destroy();
end
end);
end
end
end);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x84bf) end
spawn(function()
while wait((0xd5-0xd4))do
for uzuAO,sq1zR in pairs(game.Workspace:GetChildren())do
pcall(function()
if sq1zR.Name==((Ap2[7]("AAcRAqRDRtYzAX",(0x8b),3)))or sq1zR.Name==((Ap2[7]("VYWAWfWXbsWzXG",(0x14),4)))then
if _G.Settings.Esp[((Ap2[7]("tttDczRXRetcebRGWARb",(0x90),6)))]then
if not sq1zR:FindFirstChild((((Ap2[7]("tcWRWetGRbVYbVVYbe",(0x18),5)))..Number))then
local _Nro=Instance.new(((Ap2[7]("GXeeeXeGeDebeAtzcqWXtAct",(0xf5),5))),sq1zR);
_Nro.Name=(Ap2[9])({6,1,9,1,16},{((Ap2[7]("GAeGGRecsfRXsVtAWe",(0xfd),2)))},Number);
_Nro.ExtentsOffset=Vector3.new((0x30a-0x30a),(0x33d-0x33c),(0x2ca-0x2ca));
_Nro.Size=UDim2.new((0x160-0x15f),(0x1ce8-0x1c20),(0x2bd-0x2bc),((30+0x1c5)-0x1c5));
_Nro.Adornee=sq1zR;
_Nro.AlwaysOnTop=((0x0==0x0));
local QYrG=Instance.new(((Ap2[7]("DseftActcfWfRsVVbs",(0xdf),1))),_Nro);
QYrG.Font=Enum.Font.GothamSemibold;
QYrG.FontSize=((Ap2[7]("GGGWctWeRqRA",(0xa9),6)));
QYrG.TextWrapped=(((2-1)==0x1));
QYrG.Size=UDim2.new((0x9c-0x9b),(0x64-0x64),(0x126-0x125),(0xb7-0xb7));
QYrG.TextYAlignment=((Ap2[7]("YeAXAD",(0x76),4)));
QYrG.BackgroundTransparency=(0xca-0xc9);
QYrG.TextStrokeTransparency=(0.5*1.0);
QYrG.TextColor3=Color3.fromRGB((0x131-0x32),((100+0x119)-0x119),(0x23c-0x1d8));
if sq1zR.Name==((Ap2[7]("RsseWtzbVqXfXe",(0x9d),3)))then
QYrG.Text=((Ap2[7]("teRVbWVqctzfVqbXVWbbVD",(0x1c),5)))..((Ap2[7]("Retc",(0x3b),5)))..
y02(
(((game:GetService(((Ap2[7]("eYDfDVGXDfGAGf",(0x65),5))))).LocalPlayer.Character.Head.Position-sq1zR.Position)).Magnitude/
(0x78-0x75))..((Ap2[7]("RXtAeAGbeXstsXtXtf",(0xbc),4)));
QYrG.TextColor3=Color3.fromRGB(((40+0x22)-0x22),((40+0x152)-0x152),(0x471-0x372));
end
if sq1zR.Name==((Ap2[7]("VbqAqzXDXfYWsq",(0x58),1)))then
QYrG.Text=((Ap2[7]("tztWReRsRVcXsfbXbRbX",(0x89),6)))..((Ap2[7]("bqqA",(0x7),5)))..
y02(
(((game:GetService(((Ap2[7]("AqYefRYVDbDteW",(0x3d),2))))).LocalPlayer.Character.Head.Position-sq1zR.Position)).Magnitude/
(0x51-0x4e))..((Ap2[7]("eRscGcGXeYetcYtbts",(0xa8),1)));
QYrG.TextColor3=Color3.fromRGB((0x56*0x2+0x53),(0x2bc-0x258),(0x76c-0x708));
end
else
sq1zR[((Ap2[7]("fefYDVDqGDfseRseGA",(0xeb),6)))..Number].TextLabel.Text=sq1zR.Name..((Ap2[7]("AYXzXbYf",(0x65),5)))..
y02(
(((game:GetService(((Ap2[7]("GqesecsbestVtz",(0xf7),5))))).LocalPlayer.Character.Head.Position-sq1zR.Position)).Magnitude/
(0x9e-0x9b))..((Ap2[7]("cYqWbGVRVYbYbqzqzz",(0xa5),5)));
end
elseif sq1zR:FindFirstChild(((Ap2[7]("zqAcWYbVssDfcRYDVV",(0x76),3)))..Number)then
(sq1zR:FindFirstChild(((Ap2[7]("WWzAbGDWXqWsVcVqRX",(0xb),3)))..Number)):Destroy();
end
end
end);
end
end
end);
spawn(function()
while wait((0x121-0x120))do
for _W5pJ,_IfYe in pairs(game.Workspace.AppleSpawner:GetChildren())do
if _IfYe:IsA(((Ap2[7]("DYeecftf",(0xdc),1))))then
if _G.Settings.Esp[((Ap2[7]("RAWYtqzWtRWXWfRftRWWWfRRWD",(0xc),5)))]then
if not _IfYe.Handle:FindFirstChild((((Ap2[7]("eRGAeGGRcqtztVcYWGbzbDVD",(0xc3),1)))..Number))then
local _ogc=Instance.new(((Ap2[7]("DDYYYDYcftfXDffsDRebDfGD",(0x82),4))),_IfYe.Handle);
_ogc.Name=(Ap2[9])({6,1,9,1,16},{((Ap2[7]("cAtzRDRRtsWeWDbAWsVqqRbG",(0x77),6)))},Number);
_ogc.ExtentsOffset=Vector3.new((0x0-0x0),((1+0x336)-0x336),(0x0-0x0));
_ogc.Size=UDim2.new((0x12-0x11),(0x218-0x150),(0x286-0x285),(0x160-0x142));
_ogc.Adornee=_IfYe.Handle;
_ogc.AlwaysOnTop=(((0x1+0x0)==0x1));
local oHwfY=Instance.new(((Ap2[7]("tqWYRbRGtYRRRRRXRq",(0x11),5))),_ogc);
oHwfY.Font=Enum.Font.GothamSemibold;
oHwfY.FontSize=((Ap2[7]("WXqeRAGqeVbt",(0x2),3)));
oHwfY.TextWrapped=(((2-1)==0x1));
oHwfY.Size=UDim2.new((0x1b-0x1a),(0x2d5-0x2d5),(0x6-0x5),(0x2ae-0x2ae));
oHwfY.TextYAlignment=((Ap2[7]("WcbARz",(0x9c),6)));
oHwfY.BackgroundTransparency=(0x2dd-0x2dc);
oHwfY.TextStrokeTransparency=(0.5+0x0);
oHwfY.TextColor3=Color3.fromRGB((0x428-0x360),(0x1b*0x2+0x10),(0x2df-0x299));
oHwfY.Text=_IfYe.Name..((Ap2[7]("DfeY",(0xb5),6)))..
y02(
(((game:GetService(((Ap2[7]("GYGReqeAtXsbcz",(0x9),2))))).LocalPlayer.Character.Head.Position-_IfYe.Handle.Position)).Magnitude/
(0x3*0x1+0x0))..((Ap2[7]("tAttcbctWDWbWWcztD",(0x93),6)));
else
_IfYe.Handle[((Ap2[7]("szsVcYctsGRDRYRzRGbbVtWf",(0x89),6)))..Number].TextLabel.Text=_IfYe.Name..((Ap2[7]("tX",(0x52),1)))..
y02(
(((game:GetService(((Ap2[7]("GfcRttRGRRWXbe",(0xef),1))))).LocalPlayer.Character.Head.Position-_IfYe.Handle.Position)).Magnitude/
(0x234-0x231))..((Ap2[7]("zftYVXVzqWzfqWAWXq",(0x1f),1)));
end
elseif _IfYe.Handle:FindFirstChild(((Ap2[7]("eAsfeqstRWtbcqRAWWRDRtVV",(0xd6),2)))..Number)then
(_IfYe.Handle:FindFirstChild(((Ap2[7]("czRDRDtfRWRRRDtfWXbRVGbV",(0x11),5)))..Number)):Destroy();
end
end
end
for gcjES,_nPp in pairs(game.Workspace.PineappleSpawner:GetChildren())do
if _nPp:IsA(((Ap2[7]("AAGscVsX",(0xca),3))))then
if _G.Settings.Esp[((Ap2[7]("GzDDDDfAGbeqececDDtVtccXtY",(0x71),5)))]then
if not _nPp.Handle:FindFirstChild((((Ap2[7]("AXXqYfYcXefGffDXfeGVecDD",(0xf8),6)))..Number))then
local eL6=Instance.new(((Ap2[7]("GqsfDqsDtWtfcRceRcWYWtcR",(0x9f),6))),_nPp.Handle);
eL6.Name=(Ap2[9])({6,1,9,1,16},{((Ap2[7]("bqbbqAqsbDzfzAzqzDAWYsXY",(0x3a),6)))},Number);
eL6.ExtentsOffset=Vector3.new((0x228-0x228),(0xe-0xd),(0x297-0x297));
eL6.Size=UDim2.new((0x24-0x23),((200+0x1b0)-0x1b0),(0x109-0x108),((30+0x5d)-0x5d));
eL6.Adornee=_nPp.Handle;
eL6.AlwaysOnTop=((not(0x1==0x0)));
local nGA2d=Instance.new(((Ap2[7]("stsRtXttsbRVWRWXRt",(0xa3),6))),eL6);
nGA2d.Font=Enum.Font.GothamSemibold;
nGA2d.FontSize=((Ap2[7]("DRGXtVRWRfce",(0xb4),6)));
nGA2d.TextWrapped=((0x0==0x0));
nGA2d.Size=UDim2.new((0x1ae-0x1ad),(0x177-0x177),(0x25f-0x25e),((0+0x136)-0x136));
nGA2d.TextYAlignment=((Ap2[7]("WsWzqA",(0xc3),2)));
nGA2d.BackgroundTransparency=((1+0x370)-0x370);
nGA2d.TextStrokeTransparency=(0.5+0x0);
nGA2d.TextColor3=Color3.fromRGB((0x14*0xc+0xf),((170+0x51)-0x51),((0+0x178)-0x178));
nGA2d.Text=_nPp.Name..((Ap2[7]("DzzG",(0x8),3)))..
y02(
(((game:GetService(((Ap2[7]("VsAeXbAcfefDDR",(0x6b),1))))).LocalPlayer.Character.Head.Position-_nPp.Handle.Position)).Magnitude/
(0x380-0x37d))..((Ap2[7]("RbWGWAbGWcbAVYzqYc",(0xaf),2)));
else
_nPp.Handle[((Ap2[7]("cDsRGYfcGfceszVDWqWfzRWY",(0x19),3)))..Number].TextLabel.Text=_nPp.Name..((Ap2[7]("tb",(0x28),5)))..
y02(
(((game:GetService(((Ap2[7]("YbXfXfYbYVDcGV",(0x76),1))))).LocalPlayer.Character.Head.Position-_nPp.Handle.Position)).Magnitude/
(0x33-0x30))..((Ap2[7]("YXYsfWfsGfGWGRfqYf",(0xf4),6)));
end
elseif _nPp.Handle:FindFirstChild(((Ap2[7]("WebtbfbVXXqAzfzeAXzczVfY",(0x81),2)))..Number)then
(_nPp.Handle:FindFirstChild(((Ap2[7]("eGsssYsbRzcXRYRGWzRtRbqA",(0xd2),2)))..Number)):Destroy();
end
end
end
for _I3eUj,_qdv in pairs(game.Workspace.BananaSpawner:GetChildren())do
if _qdv:IsA(((Ap2[7]("tqstsVtG",(0xde),4))))then
if _G.Settings.Esp[((Ap2[7]("GRGteVsfGXszsVtRtXGscXcbcs",(0xa5),6)))]then
if not _qdv.Handle:FindFirstChild((((Ap2[7]("XVfefYeVGcGtGRsGDYGtDfGf",(0xda),5)))..Number))then
local QMk=Instance.new(((Ap2[7]("zczDYcAfXbYDAVfAYqfGfzeV",(0x49),2))),_qdv.Handle);
QMk.Name=(Ap2[9])({6,1,9,1,16},{((Ap2[7]("WARzbDbRRsVeVDqAVszqXRqG",(0x57),6)))},Number);
QMk.ExtentsOffset=Vector3.new((0x33-0x33),(0x7-0x6),(0x202-0x202));
QMk.Size=UDim2.new(((1+0x34e)-0x34e),(0x19*0x2+0x96),((1+0x1d0)-0x1d0),(0x16*0x1+0x8));
QMk.Adornee=_qdv.Handle;
QMk.AlwaysOnTop=((not(0x1==0x0)));
local LWPS=Instance.new(((Ap2[7]("GDcttYtfWtcXtbtqtD",(0xfe),5))),QMk);
LWPS.Font=Enum.Font.GothamSemibold;
LWPS.FontSize=((Ap2[7]("GsettDcqbcbA",(0xfc),5)));
LWPS.TextWrapped=((0x0==0x0));
LWPS.Size=UDim2.new((0x69-0x68),(0x13-0x13),(0x23-0x22),(0x203-0x203));
LWPS.TextYAlignment=((Ap2[7]("GceADz",(0xfc),6)));
LWPS.BackgroundTransparency=(0x112-0x111);
LWPS.TextStrokeTransparency=(0.5+0x1-0x1);
LWPS.TextColor3=Color3.fromRGB((0x2*0x2+0xec),((255+0x24a)-0x24a),(0x118-0x10e));
LWPS.Text=_qdv.Name..((Ap2[7]("sVct",(0x99),4)))..
y02(
(((game:GetService(((Ap2[7]("sbtDtXcVtqRYtz",(0xb8),6))))).LocalPlayer.Character.Head.Position-_qdv.Handle.Position)).Magnitude/
(0x10d-0x10a))..((Ap2[7]("cGseGeGAGGeVeGsGst",(0xb1),4)));
else
_qdv.Handle[((Ap2[7]("bDXsAsXtYtYAGzeXeWsccete",(0x71),1)))..Number].TextLabel.Text=_qdv.Name..((Ap2[7]("RR",(0x39),5)))..
y02(
(((game:GetService(((Ap2[7]("YYXWAWXtYAAcAV",(0x6e),4))))).LocalPlayer.Character.Head.Position-_qdv.Handle.Position)).Magnitude/
(0x3*0x1+0x0))..((Ap2[7]("eWsRGtGsefeWcfcfte",(0xa7),1)));
end
elseif _qdv.Handle:FindFirstChild(((Ap2[7]("ebDDYqXsRfRtXfqRDeXVteXb",(0xa7),3)))..Number)then
(_qdv.Handle:FindFirstChild(((Ap2[7]("sXXWGDDqRWzftVGsDYbRXDbV",(0x66),3)))..Number)):Destroy();
end
end
end
end
end);
spawn(function()
while wait((0x1dc-0x1db))do
pcall(function()
if _G.Settings.Esp[((Ap2[7]("tfszcsczRfRVcDsXRcWGWX",(0x8c),6)))]then
for bPyt,_YRE in pairs((game:GetService(((Ap2[7]("btXAbeeqfGYVAffWAf",(0x99),3))))).Enemies:GetChildren())do
if _YRE:FindFirstChild(((Ap2[7]("DAAcYefsYzff",(0x85),4)) .. (Ap2[7]("YXYRDAYcYqYq",(0x85),4)) .. (Ap2[7]("fcYVYAYD",(0x85),4))))then
if not _YRE:FindFirstChild(((Ap2[7]("VVWDWbqDbsbVbVVAqGVV",(0x1e),4))))then
local fiY=Instance.new(((Ap2[7]("beVWWeVbzfqWXYzqAAARYXXY",(0x37),6))));
local rCJl=Instance.new(((Ap2[7]("DtfbYqfseDGDGtGRGt",(0x98),4))));
fiY.Parent=_YRE;
fiY.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
fiY.Active=((0x0==0x0));
fiY.Name=((Ap2[7]("fVXeXYYYXfXsAGAsXGYz",(0xc2),5)));
fiY.AlwaysOnTop=((1<2));
fiY.LightInfluence=((1+0x3f)-0x3f);
fiY.Size=UDim2.new((0x0-0x0),(0x2a*0x2+0x74),(0x161-0x161),(0x226-0x1f4));
fiY.StudsOffset=Vector3.new((0x31d-0x31d),(2.5*1.0),(0x26e-0x26e));
rCJl.Parent=fiY;
rCJl.BackgroundColor3=Color3.fromRGB(((255+0x1ab)-0x1ab),(0x12*0x2+0xdb),(0x19e6-0x18e7));
rCJl.BackgroundTransparency=(0x6-0x5);
rCJl.Size=UDim2.new((0x16-0x16),(0x1e78-0x1db0),(0x0-0x0),(0xb*0x2+0x1c));
rCJl.Font=Enum.Font.GothamBold;
rCJl.TextColor3=Color3.fromRGB((0x4b0-0x438),(0x39*0x2+0x10),(0x1bda-0x1af4));
rCJl.Text.Size=(0x5*0x2+0x19);
end
local _Pjv=math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
_YRE.HumanoidRootPart.Position).Magnitude);
_YRE.EspMonster.TextLabel.Text=_YRE.Name..((Ap2[7]("YbYefR",(0x9e),2))).._Pjv..((Ap2[7]("AbzVVVVtVbzDqbzbzz",(0x38),4)));
end
end
else
for XyKr,kpCf in pairs((game:GetService(((Ap2[7]("zqXsAXXtXbAWAWYGDD",(0x5d),2))))).Enemies:GetChildren())do
if kpCf:FindFirstChild(((Ap2[7]("ssGbGbeDDcDVGfecszeG",(0x65),5))))then
kpCf.EspMonster:Destroy();
end
end
end
end);
end
end);
spawn(function()
while wait((0x30c-0x30b))do
pcall(function()
if _G.Settings.Esp[((Ap2[7]("DWGfDRGsfVYDeqsWsYDttAtVtt",(0xb4),6)))]then
for F5yz,_XQVd in pairs((game:GetService(((Ap2[7]("sbeceWsssDsbcXcfce",(0xcf),4))))).SeaBeasts:GetChildren())do
if _XQVd:FindFirstChild(((Ap2[7]("WYbXbzVsVfqtzcVG",(0x6a),6)) .. (Ap2[7]("bYbcbAWcqeqRzfVz",(0x6a),6))))then
if not _XQVd:FindFirstChild(((Ap2[7]("fbDVfqAqGAYXAfGYfeXGfeGD",(0xff),3))))then
local Y8pYd=Instance.new(((Ap2[7]("VbVsXbzeqzXsXXADAAAtYYGX",(0x66),2))));
local IQxp3=Instance.new(((Ap2[7]("WbDAcYDsYRbbRzcfYs",(0x9d),3))));
Y8pYd.Parent=_XQVd;
Y8pYd.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
Y8pYd.Active=(((2-1)==0x1));
Y8pYd.Name=((Ap2[7]("YWAtAtfeXsfqfqfbfsYXYDfq",(0xc7),5)));
Y8pYd.AlwaysOnTop=(((0x1+0x0)==0x1));
Y8pYd.LightInfluence=(0xe-0xd);
Y8pYd.Size=UDim2.new((0x35d-0x35d),(0x1f3-0x12b),(0x0-0x0),(0x6*0x8+0x2));
Y8pYd.StudsOffset=Vector3.new((0x380-0x380),(2.5*1.0),(0x1f8-0x1f8));
IQxp3.Parent=Y8pYd;
IQxp3.BackgroundColor3=Color3.fromRGB((0x6c*0x2+0x27),((255+0x250)-0x250),((255+0x229)-0x229));
IQxp3.BackgroundTransparency=(0x2e3-0x2e2);
IQxp3.Size=UDim2.new(((0+0x272)-0x272),(0x1f*0x2+0x8a),((0+0x364)-0x364),(0x3b6-0x384));
IQxp3.Font=Enum.Font.Gotham;
IQxp3.TextColor3=Color3.fromRGB((0x9*0x2+0x2a),(0x1770-0x1680),(0x5a0-0x528));
IQxp3.Text.Size=(0x8c-0x69);
end
local _qzZEN=math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
_XQVd.HumanoidRootPart.Position).Magnitude);
_XQVd.EspSeabeasts.TextLabel.Text=_XQVd.Name..((Ap2[7]("XqtzRb",(0x51),3))).._qzZEN..((Ap2[7]("sAGYfYYVfADcDAGAGD",(0x8d),4)));
end
end
else
for _Cc3,_j4j in pairs((game:GetService(((Ap2[7]("DVsteesRsVsWeceees",(0x71),5))))).SeaBeasts:GetChildren())do
if _j4j:FindFirstChild(((Ap2[7]("DsAqYeDtfWDDDtDRGfDeDRGX",(0x88),4))))then
_j4j.EspSeabeasts:Destroy();
end
end
end
end);
end
end);
spawn(function()
while wait((0x230-0x22f))do
pcall(function()
if _G.Settings.Esp[((Ap2[7]("RftRcbczzbVGzW",(0xc),1)))]then
for Xmjl,_uwFP in pairs((game:GetService(((Ap2[7]("sYGzeAeVeRsYtetctb",(0xc5),4))))).NPCs:GetChildren())do
if _uwFP:FindFirstChild(((Ap2[7]("qcXcRcGcXtRW",(0xd0),3)) .. (Ap2[7]("GtAcDcRRAcWc",(0xd0),3)) .. (Ap2[7]("ztRtDcYR",(0xd0),3))))then
if not _uwFP:FindFirstChild(((Ap2[7]("ezbVVzRWYRVR",(0x71),3))))then
local dxs=Instance.new(((Ap2[7]("zGqstcXbWXzYbsGtXVVqzfce",(0x4d),3))));
local w8i=Instance.new(((Ap2[7]("VtqbzqzsbbAbAtAYAt",(0xb8),5))));
dxs.Parent=_uwFP;
dxs.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
dxs.Active=(((0x1+0x0)==0x1));
dxs.Name=((Ap2[7]("DqtVtARRRsRc",(0xe7),1)));
dxs.AlwaysOnTop=((1<2));
dxs.LightInfluence=((1+0x127)-0x127);
dxs.Size=UDim2.new((0x0-0x0),(0x1388-0x12c0),(0x264-0x264),((50+0x2a9)-0x2a9));
dxs.StudsOffset=Vector3.new((0x0-0x0),(2.5+0x0),(0xe4-0xe4));
w8i.Parent=dxs;
w8i.BackgroundColor3=Color3.fromRGB((0xc*0x15+0x3),(0x22dd-0x21de),(0x25da-0x24db));
w8i.BackgroundTransparency=(0x1a6-0x1a5);
w8i.Size=UDim2.new((0x102-0x102),(0x19*0x8+0x0),(0x0-0x0),(0xb*0x4+0x6));
w8i.Font=Enum.Font.Cartoon;
w8i.TextColor3=Color3.fromRGB((0x2f8-0x230),(0x7bc-0x780),(0x1b*0x4+0xc));
w8i.Text.Size=(0x7*0x6+0x3);
end
local _lE0er=math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
_uwFP.HumanoidRootPart.Position).Magnitude);
_uwFP.EspNpc.TextLabel.Text=_uwFP.Name..((Ap2[7]("WzWzRG",(0x53),1))).._lE0er..((Ap2[7]("YYXfqfVqqYzRzYXYXG",(0x3e),4)));
end
end
else
for Oy8,_ToLeD in pairs((game:GetService(((Ap2[7]("qXbAYqsqtVDVAWtWbW",(0x41),3))))).NPCs:GetChildren())do
if _ToLeD:FindFirstChild(((Ap2[7]("RAcYRqcGRtWe",(0x8c),5))))then
_ToLeD.EspNpc:Destroy();
end
end
end
end);
end
end);
spawn(function()
while wait((0x18-0x17))do
for KEHE,inPiO in pairs((game:GetService(((Ap2[7]("cDcVRecqRYWAWAWWVR",(0xc7),2)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Ap2[7]("sYscDVfXDqczcWWVRtRs",(0xbb),1)))]then
if inPiO.Name==((Ap2[7]("GReVecsVtVebDbcRRGRtbYbYRz",(0x95),6)))then
if not inPiO:FindFirstChild(((Ap2[7]("XteWVRbVsVAVcqsAGXRYGYVsDGWecD",(0x3f),3))))then
local _GNYK=Instance.new(((Ap2[7]("VDzRzbqAqtqtqGzfARfbXVAb",(0x33),5))),inPiO);
_GNYK.Name=((Ap2[7]("zVVtqqVbqVXGXWfRfGXRDGDGsVeAee",(0x3a),1)));
_GNYK.ExtentsOffset=Vector3.new((0x283-0x283),((1+0xc0)-0xc0),(0x34c-0x34c));
_GNYK.Size=UDim2.new((0x231-0x230),(0x20*0x6+0x8),(0x36b-0x36a),(0x6*0x2+0x12));
_GNYK.Adornee=inPiO;
_GNYK.AlwaysOnTop=((not(0x1==0x0)));
local WZWd=Instance.new(((Ap2[7]("teRRWDWVtRRYRYVtVe",(0x15),5))),_GNYK);
WZWd.Font=((Ap2[7]("GReYGqcA",(0x24),2)));
WZWd.FontSize=((Ap2[7]("tftVeXGYeRts",(0x1e),2)));
WZWd.TextWrapped=((not(0x1==0x0)));
WZWd.Size=UDim2.new((0x1e3-0x1e2),(0x0-0x0),(0x235-0x234),(0x0-0x0));
WZWd.TextYAlignment=((Ap2[7]("bWVfzG",(0xaf),2)));
WZWd.BackgroundTransparency=((1+0x2df)-0x2df);
WZWd.TextStrokeTransparency=(0.5+0x0);
WZWd.TextColor3=Color3.fromRGB((0x4*0x2+0x2a),(0x1f*0x5+0x19),(0xfa-0xc8));
else
inPiO.EspMirageIsland.TextLabel.Text=inPiO.Name..((Ap2[7]("GYDzDbef",(0xc5),5)))..
y02(
(((game:GetService(((Ap2[7]("qXbcVcbeVzVsVW",(0x2c),4))))).LocalPlayer.Character.Head.Position-inPiO.Position)).Magnitude/
(0x3f-0x3c))..((Ap2[7]("GAtG",(0x53),2)));
end
end
elseif inPiO:FindFirstChild(((Ap2[7]("cqRsWbVGDWsAAtbAfeRqeDtzbfARbY",(0x69),3))))then
(inPiO:FindFirstChild(((Ap2[7]("GYYcfAGcDYfqGDGfGRsWGeeYsYeRsc",(0x93),4))))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait(((1+0x6c)-0x6c))do
for clo,_zS6pL in pairs((game:GetService(((Ap2[7]("ztbVqsqfXtAqXXfsYY",(0x43),1)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Ap2[7]("GDDWGftteYDcDfDcDbGtee",(0x95),4)))]then
if _zS6pL.Name==((Ap2[7]("sWsYzVtDRqeDDGbtAfAWcDWVbsAb",(0x57),3)))then
if not _zS6pL:FindFirstChild(((Ap2[7]("ftXzAsDAYtYY",(0x79),4)) .. (Ap2[7]("XRXVAcYsDtYf",(0x79),4)) .. (Ap2[7]("AAYAAcYt",(0x79),4))))then
local ESlAW=Instance.new(((Ap2[7]("eDDRDbsAststsGefeRDbsVeb",(0x6b),5))),_zS6pL);
ESlAW.Name=((Ap2[7]("WDtWcfWVRDcq",(0xf5),4)) .. (Ap2[7]("tetccGRfbDcz",(0xf5),4)) .. (Ap2[7]("tVcVcGRD",(0xf5),4)));
ESlAW.ExtentsOffset=Vector3.new((0x374-0x374),(0x2e3-0x2e2),(0x6d-0x6d));
ESlAW.Size=UDim2.new((0x2e8-0x2e7),(0x5e*0x2+0xc),(0x15d-0x15c),((30+0xbb)-0xbb));
ESlAW.Adornee=_zS6pL;
ESlAW.AlwaysOnTop=(((0x1+0x0)==0x1));
local CWyaK=Instance.new(((Ap2[7]("fXfqDtGXebDWDqettX",(0x24),2))),ESlAW);
CWyaK.Font=((Ap2[7]("WzctRtRb",(0xfe),4)));
CWyaK.FontSize=((Ap2[7]("ctsYWAbReGDb",(0x86),3)));
CWyaK.TextWrapped=((1<2));
CWyaK.Size=UDim2.new(((1+0x1b4)-0x1b4),(0x263-0x263),(0x29b-0x29a),(0x0-0x0));
CWyaK.TextYAlignment=((Ap2[7]("qbVRbY",(0x22),5)));
CWyaK.BackgroundTransparency=(0x22-0x21);
CWyaK.TextStrokeTransparency=(0.5+0x0);
CWyaK.TextColor3=Color3.fromRGB((0xf0-0xc8),((40+0x289)-0x289),(0x438-0x384));
else
_zS6pL.EspKitsuneIsland.TextLabel.Text=_zS6pL.Name..((Ap2[7]("ctcGcYRG",(0x22),5)))..
y02(
(((game:GetService(((Ap2[7]("GXcAcWtqcAtfcV",(0xfe),5))))).LocalPlayer.Character.Head.Position-_zS6pL.Position)).Magnitude/
(0x39-0x36))..((Ap2[7]("qtbD",(0x53),6)));
end
end
elseif _zS6pL:FindFirstChild(((Ap2[7]("tteReqRf",(0x10),2)) .. (Ap2[7]("GqeseVsz",(0x10),2)) .. (Ap2[7]("eXcAsbsR",(0x10),2)) .. (Ap2[7]("ezebtXsb",(0x10),2))))then
(_zS6pL:FindFirstChild(((Ap2[7]("RzRqRXtt",(0x8),1)) .. (Ap2[7]("tfRcRfWe",(0x8),1)) .. (Ap2[7]("tDWtccWX",(0x8),1)) .. (Ap2[7]("teWbWqRs",(0x8),1))))):Destroy();
end
end);
end
end
end);
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xbd1e) end
spawn(function()
while wait(((1+0xdc)-0xdc))do
for _dksph,R0f in pairs((game:GetService(((Ap2[7]("VYVAGbRRYsbGzAbzqc",(0x63),3)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Ap2[7]("zRzRAtAeYYzzqYAWYsYY",(0x1a),6)))]then
if R0f.Name==((Ap2[7]("AbzGzVzs",(0x5e),4)) .. (Ap2[7]("zVzcDbYV",(0x5e),4)) .. (Ap2[7]("zczRXsXf",(0x5e),4)) .. (Ap2[7]("qzzqzVXf",(0x5e),4)))then
if not R0f:FindFirstChild(((Ap2[7]("GbebGqsXsDRstDttWV",(0xf6),2))))then
local MkV=Instance.new(((Ap2[7]("fzfRezGcGYeRefsssDsWtGWf",(0x3),2))),R0f);
MkV.Name=((Ap2[7]("ecGRGeeGGYsYeXsYsR",(0xe8),5)));
MkV.ExtentsOffset=Vector3.new((0x173-0x173),(0x26-0x25),((0+0x1b1)-0x1b1));
MkV.Size=UDim2.new((0x28-0x27),((200+0x2d5)-0x2d5),(0x189-0x188),(0x1a4-0x186));
MkV.Adornee=R0f;
MkV.AlwaysOnTop=((not(0x1==0x0)));
local DFdCb=Instance.new(((Ap2[7]("WqVAWXWfsXtDGGWsWG",(0xf),3))),MkV);
DFdCb.Font=((Ap2[7]("YAfRYbGq",(0x90),1)));
DFdCb.FontSize=((Ap2[7]("cXceVfzAqcVb",(0x6e),6)));
DFdCb.TextWrapped=(((2-1)==0x1));
DFdCb.Size=UDim2.new((0x326-0x325),(0x37a-0x37a),(0x247-0x246),((0+0x2bf)-0x2bf));
DFdCb.TextYAlignment=((Ap2[7]("AsAzDA",(0x63),2)));
DFdCb.BackgroundTransparency=(0x2a8-0x2a7);
DFdCb.TextStrokeTransparency=(0.5+0x0);
DFdCb.TextColor3=Color3.fromRGB((0x6*0x2+0x26),(0x2f*0x2+0x56),(0x59*0x2+0x4d));
else
R0f.EspFrozen.TextLabel.Text=R0f.Name..((Ap2[7]("WRRWWYWc",(0x1f),2)))..
y02(
(((game:GetService(((Ap2[7]("bRzWzGqtqWzczW",(0x31),5))))).LocalPlayer.Character.Head.Position-R0f.Position)).Magnitude/
(0x28a-0x287))..((Ap2[7]("tbbX",(0x18),2)));
end
end
elseif R0f:FindFirstChild(((Ap2[7]("qecAYcRffWtsRVDeeb",(0xc7),3))))then
(R0f:FindFirstChild(((Ap2[7]("DAecsXccYXzWfXztff",(0x98),3))))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait((0x24-0x23))do
for _V5M,UoPV in pairs((game:GetService(((Ap2[7]("AeGWGGsAsqsXcYtGWb",(0xb1),1)))))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Ap2[7]("cctRtezftXWzRzRzRVWYbRVDbRVbVA",(0x90),5)))]then
if UoPV.Name==((Ap2[7]("VDWsbcbWbz",(0x20),4)) .. (Ap2[7]("WAWGWzbAbz",(0x20),4)) .. (Ap2[7]("bAXcqGbXbb",(0x20),4)) .. (Ap2[7]("bfWWbR",(0x20),4)))then
if not UoPV:FindFirstChild(((Ap2[7]("WsWtWebXbYbRVWqfqVqsAXzszWfX",(0x83),2))))then
local cCdoP=Instance.new(((Ap2[7]("RWbXcWbAVtVXqsqfzezzXGqs",(0x52),6))),UoPV);
cCdoP.Name=((Ap2[7]("zGVqVRzsVebDzezYqWqAzVzVqGqR",(0x26),5)));
cCdoP.ExtentsOffset=Vector3.new((0x0-0x0),(0x31f-0x31e),(0x0-0x0));
cCdoP.Size=UDim2.new((0x150-0x14f),(0x16d-0xa5),(0x186-0x185),(0x3c-0x1e));
cCdoP.Adornee=UoPV;
cCdoP.AlwaysOnTop=((1<2));
local M8Zx0=Instance.new(((Ap2[7]("VYfAcbAWRDzDtAXzqc",(0x53),3))),cCdoP);
M8Zx0.Font=((Ap2[7]("RVzRtWXR",(0xc1),3)));
M8Zx0.FontSize=((Ap2[7]("WXczcfRVqeqt",(0xff),4)));
M8Zx0.TextWrapped=((not(0x1==0x0)));
M8Zx0.Size=UDim2.new((0x1b0-0x1af),((0+0x4e)-0x4e),(0x281-0x280),(0x93-0x93));
M8Zx0.TextYAlignment=((Ap2[7]("VzbcbV",(0x2f),4)));
M8Zx0.BackgroundTransparency=(0xb3-0xb2);
M8Zx0.TextStrokeTransparency=(0.5+0x1-0x1);
M8Zx0.TextColor3=Color3.fromRGB((0x20*0x6+0x8),(0x546-0x514),(0x2f8-0x2d0));
else
UoPV.EspPrehistoric.TextLabel.Text=UoPV.Name..((Ap2[7]("VzcVWVVV",(0x20),3)))..
y02(
(((game:GetService(((Ap2[7]("bezzzAzDqzzGzs",(0x33),5))))).LocalPlayer.Character.Head.Position-UoPV.Position)).Magnitude/
(0x12c-0x129))..((Ap2[7]("zbfX",(0xa8),2)));
end
end
elseif UoPV:FindFirstChild(((Ap2[7]("DGtqtRRstecDtetYcWcAtVRVWGWR",(0x7e),5))))then
(UoPV:FindFirstChild(((Ap2[7]("eWGtGtsGGXsRsDsXeGesszszefeD",(0xe7),5))))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait(((1+0x1ac)-0x1ac))do
for EIC8,_i15 in pairs((game:GetService(((Ap2[7]("zRXfXbXDXtAsAsYADX",(0x61),2))))).NPCs:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Ap2[7]("RRcYbWVsVY",(0x6a),6)) .. (Ap2[7]("bbqXVbzRzA",(0x6a),6)) .. (Ap2[7]("VWWtcWqtzY",(0x6a),6)) .. (Ap2[7]("RVcYqzqVXY",(0x6a),6)) .. (Ap2[7]("VWVsqsqGzY",(0x6a),6)))]then
if _i15.Name==((Ap2[7]("bYRDcsWARcWcWbbYXWqRbf",(0xff),4)) .. (Ap2[7]("tqczcczYVfWsbXWRbeWq",(0xff),4)))then
if not _i15:FindFirstChild(((Ap2[7]("VcVXWeqqzRVG",(0x67),6)) .. (Ap2[7]("VGWYVRqAzGzA",(0x67),6)) .. (Ap2[7]("bDVAWczYzXXG",(0x67),6)) .. (Ap2[7]("zXqbzb",(0x67),6))))then
local VbRUN=Instance.new(((Ap2[7]("YbXRXbAAYXAtYWAzfYGDYWfb",(0x6a),4))),_i15);
VbRUN.Name=((Ap2[7]("AVWWXDeXzz",(0x54),3)) .. (Ap2[7]("XVccqGDAbb",(0x54),3)) .. (Ap2[7]("AbfcGDsXbz",(0x54),3)) .. (Ap2[7]("XVecAGXAqz",(0x54),3)) .. (Ap2[7]("tb",(0x54),3)));
VbRUN.ExtentsOffset=Vector3.new((0x0-0x0),(0x26-0x25),(0xe-0xe));
VbRUN.Size=UDim2.new((0x43-0x42),(0x2*0x2+0xc4),(0xc-0xb),(0xfb-0xdd));
VbRUN.Adornee=_i15;
VbRUN.AlwaysOnTop=((not(0x1==0x0)));
local wLnYL=Instance.new(((Ap2[7]("bqqtztXsYRftYqGRGq",(0x58),1))),VbRUN);
wLnYL.Font=((Ap2[7]("VeRzWzbf",(0x15),4)));
wLnYL.FontSize=((Ap2[7]("qtzYbGWsbzqb",(0xb9),2)));
wLnYL.TextWrapped=((1<2));
wLnYL.Size=UDim2.new((0x141-0x140),(0x31c-0x31c),(0x356-0x355),((0+0x13d)-0x13d));
wLnYL.TextYAlignment=((Ap2[7]("AqYtfD",(0xd9),5)));
wLnYL.BackgroundTransparency=(0x209-0x208);
wLnYL.TextStrokeTransparency=(0.5+0x0);
wLnYL.TextColor3=Color3.fromRGB((0x188-0x8e),(0x19*0x2+0x0),(0x230-0x1fe));
else
_i15.EspAdvanceFruitDealer.TextLabel.Text=_i15.Name..((Ap2[7]("ttWWRqtW",(0x4a),1)))..
y02(
(((game:GetService(((Ap2[7]("bsbzbWqtVcqVVR",(0x6d),6))))).LocalPlayer.Character.Head.Position-_i15.Position)).Magnitude/
(0x3*0x1+0x0))..((Ap2[7]("XReR",(0x69),5)));
end
end
elseif _i15:FindFirstChild(((Ap2[7]("cDWfqfzqbbRc",(0x2),3)) .. (Ap2[7]("VDcARAbzAVqW",(0x2),3)) .. (Ap2[7]("qGRfWfWqeVRR",(0x2),3)) .. (Ap2[7]("VqRVfW",(0x2),3))))then
(_i15:FindFirstChild(((Ap2[7]("VsWfWRqDWV",(0x16),3)) .. (Ap2[7]("bscAGWbGtq",(0x16),3)) .. (Ap2[7]("VefAqRzDtV",(0x16),3)) .. (Ap2[7]("bseARWtGRV",(0x16),3)) .. (Ap2[7]("bq",(0x16),3))))):Destroy();
end
end);
end
end
end);
if(((201*2481+5)%47)==0xf)then end
spawn(function()
while wait((0x317-0x316))do
for ZrX,_dmlk in pairs((game:GetService(((Ap2[7]("XRcAqDfRWzeGfcczbA",(0x4b),3))))).NPCs:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Ap2[7]("qDVWqfAtzbbVVGqW",(0x25),4)))]then
if _dmlk.Name==((Ap2[7]("efsDAfsXAqXVVc",(0xf2),3)) .. (Ap2[7]("ssVGRfefYWsVzW",(0xf2),3)) .. (Ap2[7]("YeWGAfqAszYVqW",(0xf2),3)))then
if not _dmlk:FindFirstChild(((Ap2[7]("sWcGRAseRqWRcG",(0xa7),6))))then
local Y7AX=Instance.new(((Ap2[7]("DGcftAtbWARcVtVqzWVGzXAA",(0xeb),1))),_dmlk);
Y7AX.Name=((Ap2[7]("bqbDbtXfVWVzAD",(0x9f),2)));
Y7AX.ExtentsOffset=Vector3.new((0x21c-0x21c),(0x218-0x217),(0x0-0x0));
Y7AX.Size=UDim2.new((0x379-0x378),((200+0x26c)-0x26c),(0x228-0x227),((30+0xc)-0xc));
Y7AX.Adornee=_dmlk;
Y7AX.AlwaysOnTop=(((2-1)==0x1));
local o0zUP=Instance.new(((Ap2[7]("eAefecsAeGceRfcccA",(0xba),6))),Y7AX);
o0zUP.Font=((Ap2[7]("ttcXtbWz",(0xf6),2)));
o0zUP.FontSize=((Ap2[7]("YebsAGAGWsRG",(0x6f),3)));
o0zUP.TextWrapped=(((0x1+0x0)==0x1));
o0zUP.Size=UDim2.new((0x11-0x10),(0xfc-0xfc),((1+0x264)-0x264),(0x324-0x324));
o0zUP.TextYAlignment=((Ap2[7]("RXccsY",(0xc8),3)));
o0zUP.BackgroundTransparency=(0x283-0x282);
o0zUP.TextStrokeTransparency=(0.5+0x0);
o0zUP.TextColor3=Color3.fromRGB((0x898-0x7d0),(0x13*0x2+0x11),((255+0x2a5)-0x2a5));
else
_dmlk.EspAura.TextLabel.Text=_dmlk.Name..((Ap2[7]("GWeXeGtX",(0x77),4)))..
y02(
(((game:GetService(((Ap2[7]("GsYqqDbbAYeWGf",(0xa9),3))))).LocalPlayer.Character.Head.Position-_dmlk.Position)).Magnitude/
(0x3*0x1+0x0))..((Ap2[7]("cXet",(0xac),4)));
end
end
elseif _dmlk:FindFirstChild(((Ap2[7]("cttqcYbVRGRcVq",(0xd5),2))))then
(_dmlk:FindFirstChild(((Ap2[7]("feYbfXeWDfDssb",(0x37),2))))):Destroy();
end
end);
end
end
end);
if(((2091*2363+5)%34)>=0x22)then end
spawn(function()
while wait((0x45-0x44))do
if(game:GetService(((Ap2[7]("cRRzbAbVqRzbAqAAXX",(0x25),1))))).Map:FindFirstChild(((Ap2[7]("ceWsWYbXbqzcbDzfAzXsfsYt",(0x17),1))))then
for HfIcz,Py8rL in pairs((game:GetService(((Ap2[7]("VYVAGbRRYsbGzAbzqc",(0x63),3))))).Map.MysticIsland:GetChildren())do
pcall(function()
if _G.Settings.Esp[((Ap2[7]("WVVGVtzVYWXYXeAW",(0x98),2)))]then
if Py8rL.Name==((Ap2[7]("ffAqXWAVYYXqAqAV",(0x3f),5)))then
if not Py8rL:FindFirstChild(((Ap2[7]("qRAqYbYDAYDDGYGbfA",(0x7),6)) .. (Ap2[7]("ARAeAbfXAAfRGtDtGb",(0x7),6))))then
local jlj=Instance.new(((Ap2[7]("YeXtfYfsfRfRfffVYtXqffYR",(0x4c),5))),Py8rL);
jlj.Name=((Ap2[7]("sVDeDYetDcDtGD",(0xe2),5)));
jlj.ExtentsOffset=Vector3.new(((0+0x4b)-0x4b),(0x2eb-0x2ea),(0x1f9-0x1f9));
jlj.Size=UDim2.new((0x29-0x28),(0xb*0x12+0x2),(0x1b4-0x1b3),((30+0x2e6)-0x2e6));
jlj.Adornee=Py8rL;
jlj.AlwaysOnTop=(((2-1)==0x1));
local aY5Hb=Instance.new(((Ap2[7]("eYeDeRsYeecsRDcRcY",(0xb9),6))),jlj);
aY5Hb.Font=((Ap2[7]("zWXfzzfY",(0x83),2)));
aY5Hb.FontSize=((Ap2[7]("GzecfbYqDeef",(0x42),2)));
aY5Hb.TextWrapped=((not(0x1==0x0)));
aY5Hb.Size=UDim2.new((0x243-0x242),(0x211-0x211),(0x12-0x11),(0x79-0x79));
aY5Hb.TextYAlignment=((Ap2[7]("bfqGXV",(0x5b),1)));
aY5Hb.BackgroundTransparency=(0x10-0xf);
aY5Hb.TextStrokeTransparency=(0.5+0x1-0x1);
aY5Hb.TextColor3=Color3.fromRGB((0x8c0-0x870),(0x20*0x7+0x15),((245+0x2a8)-0x2a8));
else
Py8rL.EspGear.TextLabel.Text=Py8rL.Name..((Ap2[7]("eDtftbcG",(0x82),6)))..
y02(
(((game:GetService(((Ap2[7]("WDtVWzRYWVRsRA",(0x8c),5))))).LocalPlayer.Character.Head.Position-Py8rL.Position)).Magnitude/
(0x1b5-0x1b2))..((Ap2[7]("VXRX",(0x6),5)));
end
end
elseif Py8rL:FindFirstChild(((Ap2[7]("DeGqeAteeDetcV",(0x16),2))))then
(Py8rL:FindFirstChild(((Ap2[7]("DtsftfRAWbRVbV",(0xe5),1))))):Destroy();
end
end);
end
end
end
end);
if(((3940*2508+1)%81)==0xd)then end
function Click()
(game:GetService(((Ap2[7]("bDqezqzVzfqYqbYtXcAYXe",(0x35),5))))):CaptureController();
(game:GetService(((Ap2[7]("WXRbbfRqbqbbqczAztztqq",(0x5f),6))))):Button1Down(Vector2.new((0x6e1-0x1e1),(0x1e*0x16+0xc)));
end
if(((3843*1148+1)%93)>=0x5d)then end
function AutoHaki()
if(((2280*268+3)%66)>=0x42)then end
if not(game:GetService(((Ap2[7]("csVebbVczezDXR",(0x2b),1))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("zDXAXbqYAbAfXf",(0x3c),6))))then
(game:GetService(((Ap2[7]("bWqcXzAq",(0x59),1)) .. (Ap2[7]("zXqzAqXe",(0x59),1)) .. (Ap2[7]("zbqtYbXe",(0x59),1)) .. (Ap2[7]("zezqAqAG",(0x59),1)) .. (Ap2[7]("zb",(0x59),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zqVXVsqX",(0x3c),4))));
end
end
if(((512*2702+4)%71)==0x15)then end
function UnEquipWeapon(_S88IN)
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x9217) end
if game.Players.LocalPlayer.Character:FindFirstChild(_S88IN)then
(game.Players.LocalPlayer.Character:FindFirstChild(_S88IN)).Parent=game.Players.LocalPlayer.Backpack;
end
end
if(((2564*1612+4)%29)==0x13)then end
function EquipWeapon(_qebxy)
if not game.Players.LocalPlayer.Character:FindFirstChild(_qebxy)then
if game.Players.LocalPlayer.Backpack:FindFirstChild(_qebxy)then
Tool=game.Players.LocalPlayer.Backpack:FindFirstChild(_qebxy);
game.Players.LocalPlayer.Character.Humanoid:EquipTool(Tool);
end
end
end
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x2216) end
spawn(function()
for pUUE,e3K in pairs((game:GetService(((Ap2[7]("YsXYAtXbAsAAfzftfV",(0x46),5)))))._WorldOrigin:GetChildren())do
pcall(function()
if e3K.Name==((Ap2[7]("YVADYefAGzDcsYsRetcq",(0x84),1)))or e3K.Name==((Ap2[7]("eestRXtstfcbctWt",(0xed),2)))or e3K.Name==((Ap2[7]("RstetAcctbWetqWqRzWA",(0x84),5)))or e3K.Name==((Ap2[7]("DtDqDzDWetsbsftsss",(0xd3),6)))or
e3K.Name==((Ap2[7]("RXcRRVWVbXRV",(0x9d),6)))then
e3K:Destroy();
end
end);
end
end);
if(((480*669+3)%25)==0x11)then end
function GetDistance(K0r)
return math.floor((K0r.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude);
end
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x2fc0) end
function BTP(_EowbL)
if Ap2[6](Ap2[10][2])~=273819350 then error(0xcc50) end
pcall(function()
if(_EowbL.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=(0x55f0-0x4e20)and
game.Players.LocalPlayer.Character.Humanoid.Health>(0x0-0x0)then
repeat
wait();
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=_EowbL;
(game:GetService(((Ap2[7]("qcXAzsXYAAAVYRYtAq",(0x2b),6)) .. (Ap2[7]("zYzVXXARYXYqAefX",(0x2b),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("qYXAWzcVRtXcDeeGWYbYsqYVtt",(0x42),3))));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=_EowbL;
(game:GetService(((Ap2[7]("WzVsbVVtqszfXXzqzD",(0x55),6)) .. (Ap2[7]("btVfVezXzeXDqbXe",(0x55),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("ecsetYtfRccYcXRVRGbcRzbGVq",(0xc7),2))));
wait();
game.Players.LocalPlayer.Character.Head:Destroy();
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=_EowbL;
until(_EowbL.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x2*0x3e8+0x0)and
game.Players.LocalPlayer.Character.Humanoid.Health>(0x36-0x36);
end
end);
end
function InstantTp(_FfMN)
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=_FfMN;
end
function TweenBoat(_d4r)
local W4h=game:GetService(((Ap2[7]("ccqGDAWbztWGVYXVWcRGtXWq",(0x4),3))));
local _md6hs=workspace.Boats[_G.Settings.SeaEvent[((Ap2[7]("sbDssceVctcRtDWXqsztbYbAqs",(0xc3),1)))]];
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x8b32) end
if not _md6hs or(not _md6hs:FindFirstChild(((Ap2[7]("sbDYDbDtsVsssVDesseqst",(0x69),5)))))then
warn(((Ap2[7]("YYfbYsDVXbsqeeeDtVbWttWDRb",(0x92),1)) .. (Ap2[7]("XcfXYRGbszsRsfsAVtczWsWGRG",(0x92),1)) .. (Ap2[7]("XWsfYYGXGtsRszsXcftRWXzX",(0x92),1))));
if(((2840*2578+2)%14)>=0xe)then end
return{
Stop=function()
end
};
end
local K1whb=_d4r;
if(((1439*981+3)%88)>=0x58)then end
if typeof(_d4r)==((Ap2[7]("ReRzRWWzWfWWbszf",(0xbc),2)))and _d4r:IsA(((Ap2[7]("qYbtWWbqqtVbVXVf",(0x20),4))))then
K1whb=_d4r.CFrame;
elseif typeof(_d4r)~=((Ap2[7]("AGADYsAVGXGR",(0x5b),2)))then
warn(((Ap2[7]("tctfecRfXXeWXDAWbVVfbVVsfXWWADtV",(0x66),3)) .. (Ap2[7]("DcAfDbWGXfczAGeqctAYbVYseGzReDWq",(0x66),3)) .. (Ap2[7]("tVDYDbbsfYbWfDszqWfsbbAsYXVWfAbz",(0x66),3))));
return{
Stop=function()
end
};
end
local _NRp=_md6hs.VehicleSeat.Position;
local _ZaR=K1whb.Position;
local BvGp=(_NRp-_ZaR).Magnitude;
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x97d6) end
local FrZt=nil;
local r5SE=BvGp/(_G.Settings.SeaEvent[((Ap2[7]("cDWbWAWc",(0x13),5)) .. (Ap2[7]("zetsRsRt",(0x13),5)) .. (Ap2[7]("WfWVzXcq",(0x13),5)) .. (Ap2[7]("ReWeWGRc",(0x13),5)))]or(0x31*0x2+0x2));
local _l6a=TweenInfo.new(r5SE,Enum.EasingStyle.Linear);
if(((2155*2006+6)%30)==0x14)then end
FrZt=W4h:Create(_md6hs.VehicleSeat,_l6a,{
CFrame=K1whb
});
if BvGp>(0x3*0x2+0x13)then
FrZt:Play();
else
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xe4a3) end
warn(((Ap2[7]("bsbtVbVDYzqWzbzYXRYt",(0x86),2)) .. (Ap2[7]("XsbeqXVVqRzYfVqzzzAA",(0x86),2)) .. (Ap2[7]("VAVAVVYtqAzAztqVzsGY",(0x86),2)) .. (Ap2[7]("AfVRqqqWzAXfzsAA",(0x86),2))));
end
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x5591) end
local e5bO={};
function e5bO:Stop()
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xcfbb) end
if FrZt and FrZt.PlaybackState==Enum.PlaybackState.Playing then
FrZt:Cancel();
end
end
return e5bO;
end
function TweenPlayer(_yaS)
if Ap2[6](Ap2[10][2])~=273819350 then error(0x3d3a) end
task.spawn(function()
pcall(function()
if game.Players.LocalPlayer.Character.Humanoid.Sit==(((0x1+0x0)==0x1))then
game.Players.LocalPlayer.Character.Humanoid.Sit=(((2-1)==0x1));
end
local JYCc=(game:GetService(((Ap2[7]("VRAAAAARfffWDz",(0x68),1))))).LocalPlayer;
local x68f=JYCc.Character;
local IA7um=x68f.HumanoidRootPart;
if JYCc:DistanceFromCharacter(_yaS.Position)<=(0x14*0x2+0xa)then
IA7um.CFrame=_yaS;
if x68f:FindFirstChild(((Ap2[7]("AAAVYDDt",(0x5e),2))))then
x68f.Root:Destroy();
wait();
TweenPlayer(IA7um.CFrame);
wait();
end
if x68f:FindFirstChild(((Ap2[7]("DqeXeVtA",(0xd6),1))))then
x68f.Root:Remove();
end
elseif not x68f:FindFirstChild(((Ap2[7]("sDGXqzRc",(0x73),3))))then
local _V0zn=Instance.new(((Ap2[7]("zVXeAqfe",(0x72),2))),x68f);
_V0zn.Size=Vector3.new(((1+0x1af)-0x1af),(0.5*1.0),(0x174-0x173));
_V0zn.Name=((Ap2[7]("fYfYfGYf",(0xce),5)));
_V0zn.Anchored=(((0x1+0x0)==0x1));
_V0zn.Transparency=(0x2e-0x2d);
_V0zn.CanCollide=(((1+1)==0x1));
_V0zn.CFrame=IA7um.CFrame;
end
local JNa=(IA7um.Position-_yaS.Position).Magnitude;
local MdH=game:GetService(((Ap2[7]("ebsftYctcVcccXWDWDWVVtWq",(0x8d),6))));
local _jQhJ=TweenInfo.new(JNa/_G.Settings.Setting[((Ap2[7]("AeRtGbtqRffs",(0xcd),3)) .. (Ap2[7]("VsRtcVqzYXfX",(0xcd),3)) .. (Ap2[7]("ssRtcVczGXfX",(0xcd),3)))],
Enum.EasingStyle.Linear);
local dIeNB,XW4=pcall(function()
local _Zlp=MdH:Create(x68f.Root,_jQhJ,{
CFrame=_yaS
});
_Zlp:Play();
end);
if _G.StopTween==(((0x1+0x0)==0x1))then
tween:Cancel();
_G.Clip=((2<1));
end
if not dIeNB then
return XW4;
end
x68f.Root.CFrame=IA7um.CFrame;
if dIeNB and x68f:FindFirstChild(((Ap2[7]("cbRqVWVf",(0x24),1))))then
pcall(function()
local Tz8=(IA7um.Position-_yaS.Position).Magnitude;
if Tz8>=(0x2*0x2+0x2e)then
task.spawn(function()
pcall(function()
if(x68f.Root.Position-IA7um.Position).Magnitude>(0x1068-0xfa0)then
x68f.Root.CFrame=IA7um.CFrame;
else
IA7um.CFrame=x68f.Root.CFrame;
end
end);
end);
elseif Tz8>=(0x9*0x2+0x7)and Tz8<((40+0x119)-0x119)then
IA7um.CFrame=_yaS;
elseif Tz8<(0x349-0x330)then
IA7um.CFrame=_yaS;
end
end);
end
local GJMd={};
function GJMd:Stop()
tween:Cancel();
end
return GJMd;
end);
end);
end
task.spawn(function()
while task.wait()do
pcall(function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.Root.CFrame;
if(game.Players.LocalPlayer.Character.Root.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=(0x2bd-0x2bc)then
game.Players.LocalPlayer.Character.Root.CFrame=
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame;
end
end);
end
end);
spawn(function()
(game:GetService(((Ap2[7]("GAeGXctbAXVGzRzVfXce",(0x4c),3))))).RenderStepped:Connect(function()
pcall(function()
if setscriptable then
setscriptable(game.Players.LocalPlayer,((Ap2[7]("etzctcfR",(0xf0),3)) .. (Ap2[7]("RcetXcbc",(0xf0),3)) .. (Ap2[7]("YcXRzczc",(0xf0),3)) .. (Ap2[7]("XtsttcDc",(0xf0),3))),((1<2)));
end
if sethiddenproperty then
sethiddenproperty(game.Players.LocalPlayer,((Ap2[7]("qqqRqtzsXYAz",(0x86),2)) .. (Ap2[7]("qqXDqzzGXYzq",(0x86),2)) .. (Ap2[7]("qRqzXYXq",(0x86),2))),math.huge);
end
end);
end);
end);
(Ap2[11])(
game:HttpGet(((Ap2[7]("ReWzWbWGWAtGcfcebDVYbstfbVbqVXbcqWzcqVqezszVqzqe",(0x17),5)) .. (Ap2[7]("RXWzRVRWWecAVzVeVWcbzAbfbYzfVAbXzXVzqYzDzWRYbDzb",(0x17),5)) .. (Ap2[7]("RbqDtqRDWAbWzVbVbYVYVfbeqebtqttqqbzqzqqeWVqsqcqt",(0x17),5)) .. (Ap2[7]("RRWtqsRtRfVeVYcezXVYbfVcqWVfVXbXzVzXWezcqsqq",(0x17),5)))))()
function EquipWeaponSword()
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x6ba3) end
pcall(function()
for _c6Mwu,JN0n in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if JN0n.ToolTip==((Ap2[7]("bVqbzsqsze",(0x2f),5)))and JN0n:IsA(((Ap2[7]("WAqzDVAt",(0xa2),3))))then
local gWl5=game.Players.LocalPlayer.Backpack:FindFirstChild(JN0n.Name);
game.Players.LocalPlayer.Character.Humanoid:EquipTool(gWl5);
end
end
end);
end
spawn(function()
local DGWWS=(0x0-0x0);
while wait()do
if _G.Settings.Setting[((Ap2[7]("eGGcsGeAYYRGtsRtRsWGVVbtzD",(0xbc),1)))]then
local OzBd=(0x8*0x2+0x4);
local ETs=_G.Settings.Setting[((Ap2[7]("zsqAVGVzfAAYzYqVzAXcXAAAAD",(0x39),4)))];
local QHt56=math.rad(DGWWS);
local ELx=math.cos(QHt56)*OzBd;
local zakIR=math.sin(QHt56)*OzBd;
Pos=CFrame.new(ELx,ETs,zakIR);
DGWWS=(Ap2[9])({9,1,6,1,10,6,2,13},{(0x351-0x333),(0x3*0x78+0x0)},DGWWS);
else
Pos=CFrame.new(((0+0x219)-0x219),_G.Settings.Setting[((Ap2[7]("qDzDzRAeDqYGfVfDDqDbDqsXef",(0x50),1)))],((0+0xc1)-0xc1));
end
wait(((0+0x180)-0x180));
end
end);
spawn(function()
pcall(function()
while wait()do
if World1 then
if _G.Settings.Farm[((Ap2[7]("fYXfXcAf",(0x6f),4)) .. (Ap2[7]("GffYAbAX",(0x6f),4)) .. (Ap2[7]("XeGtfAAV",(0x6f),4)) .. (Ap2[7]("AYXDAGAV",(0x6f),4)) .. (Ap2[7]("XA",(0x6f),4)))]or _G.Settings.Farm[((Ap2[7]("ADfVDzDA",(0x9d),1)) .. (Ap2[7]("sGXqGRGb",(0x9d),1)) .. (Ap2[7]("ftetseDz",(0x9d),1)) .. (Ap2[7]("fYYGGRXq",(0x9d),1)) .. (Ap2[7]("ARfRGq",(0x9d),1)))]or
_G.Settings.Farm[((Ap2[7]("RDRVWzVAcAqYzeztAXGXfX",(0xd),1)) .. (Ap2[7]("teRRRRbqcAqczYzqAbAb",(0xd),1)))]or _G.Settings.Items[((Ap2[7]("AXcVscqGWYAcGcXDtXsz",(0x94),3)))]or
_G.Settings.Items[((Ap2[7]("setfsRGXcVWXWRWsbYWctzqszGzzVD",(0x64),6)))]or _G.Settings.Items[((Ap2[7]("cbbXeVffARfY",(0xd9),3)) .. (Ap2[7]("qWYDbVfYeRfX",(0xd9),3)) .. (Ap2[7]("tDWbtYfRAf",(0xd9),3)))]or
_G.Settings.Items[((Ap2[7]("cGRRGAGscVqYscbqVsGzqAceVbGA",(0xba),3)))]or _G.Settings.Items[((Ap2[7]("VAztzqqtRDVAAAAsAV",(0xb6),5)))]or
_G.Settings.Items[((Ap2[7]("zcVqqRzqRDYDXYfbYYYtAesRsVst",(0x3a),1)))]or _G.Settings.Farm[((Ap2[7]("VtDsetAXReDVRXqVVfGRcY",(0x79),3)) .. (Ap2[7]("sYbtVAYeGbRXVVbYsWeX",(0x79),3)))]then
if not(game:GetService(((Ap2[7]("RqWeWYbzbXVDbA",(0x86),6))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((Ap2[7]("cRWRWeWetzRGRzWf",(0x12),5))))then
local qKLU=Instance.new(((Ap2[7]("eAfcDcfceAGsGGGseteseAeA",(0x9f),4))));
qKLU.Name=((Ap2[7]("sbGqDXeqDccAcccf",(0xb4),1)));
qKLU.Parent=(game:GetService(((Ap2[7]("tbWGWsRRWGWzWc",(0x90),5))))).LocalPlayer.Character.HumanoidRootPart;
qKLU.MaxForce=Vector3.new((0x2ab980-0x2932e0),((100000+0x7c)-0x7c),(0x2932e0-0x27ac40));
qKLU.Velocity=Vector3.new(((0+0x1ab)-0x1ab),(0x0-0x0),(0x0-0x0));
end
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait()do
if World1 then
if _G.Settings.Items[((Ap2[7]("XVVqqDqqDYADXWXzAAXc",(0x4a),4)))]or _G.Settings.Items[((Ap2[7]("sYGfeVefVzRAtXWWRDVXVGtDbDqzAb",(0xbf),1)))]or
_G.Settings.Items[((Ap2[7]("RDYbsVRzAYWe",(0x5d),3)) .. (Ap2[7]("VfbtVVRqeYWD",(0x5d),3)) .. (Ap2[7]("etRbAqfYcs",(0x5d),3)))]or _G.Settings.Items[((Ap2[7]("YcDXftDGDWeWeXseGDfetqcbResW",(0xbd),6)))]or
_G.Settings.Items[((Ap2[7]("RtWtbDRqtsVzqVzsbb",(0x6c),6)))]or _G.Settings.Items[((Ap2[7]("GqsWcXbRtetecqcqWRzDRbRqWDqz",(0xc8),2)))]then
for _xnkC,_p4LLZ in pairs((game:GetService(((Ap2[7]("fsYXfXAVfeYqfY",(0x83),4))))).LocalPlayer.Character:GetDescendants())do
if _p4LLZ:IsA(((Ap2[7]("bbWYRGWtVYbeWRWV",(0xa),4))))then
_p4LLZ.CanCollide=((not(0x0==0x0)));
end
end
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait()do
if World2 then
if _G.Settings.Items[((Ap2[7]("cDeGeWsGbcRt",(0xd1),4)) .. (Ap2[7]("sDetsYbDRftV",(0xd1),4)) .. (Ap2[7]("sYeesXsYsX",(0xd1),4)))]or _G.Settings.Items[((Ap2[7]("YcAXAefX",(0x4a),5)) .. (Ap2[7]("DtfeAGfq",(0x4a),5)) .. (Ap2[7]("XeDGYGff",(0x4a),5)) .. (Ap2[7]("XcAeAAfR",(0x4a),5)) .. (Ap2[7]("AW",(0x4a),5)))]or
_G.Settings.Raid[((Ap2[7]("WcRceccRzVDtecsW",(0x40),3)))]or _G.Settings.Race[((Ap2[7]("RbRezGsVectGqYzcVcYDbXVz",(0x34),3)))]or
_G.Settings.Items[((Ap2[7]("GbYVfffVcAeDGeGYGqGWeDGz",(0x99),4)))]or _G.Settings.Items[((Ap2[7]("tftcccADeXXz",(0xe4),3)) .. (Ap2[7]("GADVzcADAXXV",(0xe4),3)) .. (Ap2[7]("qXWbfcXDYYAc",(0xe4),3)))]or
_G.Settings.Items[((Ap2[7]("XDAAXtVqYWDYDYDRfzADebsRtDGc",(0xdf),6)))]or _G.Settings.Items[((Ap2[7]("DeAsAVYs",(0x83),4)) .. (Ap2[7]("esDtAzfG",(0x83),4)) .. (Ap2[7]("YXAVYfse",(0x83),4)) .. (Ap2[7]("ffARYtfY",(0x83),4)) .. (Ap2[7]("YYAqAV",(0x83),4)))]or
_G.Settings.SeaStack[((Ap2[7]("zYVfqVqfGzffAA",(0x3f),1)) .. (Ap2[7]("bsbszRqsGzYAXX",(0x3f),1)) .. (Ap2[7]("VYbDzbqVXbXeAe",(0x3f),1)))]or _G.Settings.Raid[((Ap2[7]("tqcbcVcseqbeVDVqWf",(0x85),6)))]then
if not(game:GetService(((Ap2[7]("GteXGbsceRsqeW",(0xdc),6))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((Ap2[7]("WDtbcbtbbsRfRWRc",(0xf2),4))))then
local EQGd=Instance.new(((Ap2[7]("XeXRXtXWYXYeYtYYDqDYGefY",(0x7),6))));
EQGd.Name=((Ap2[7]("tbeDsDeDczsWtftA",(0xca),4)));
EQGd.Parent=(game:GetService(((Ap2[7]("eYzbfssXsWfGsb",(0x86),3))))).LocalPlayer.Character.HumanoidRootPart;
EQGd.MaxForce=Vector3.new((0x562c*0x2+0xda48),(0x18940-0x2a0),(0xa*0x2710+0x0));
EQGd.Velocity=Vector3.new((0x135-0x135),(0x0-0x0),((0+0x2e9)-0x2e9));
end
end
end
end
end);
end);
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xc166) end
spawn(function()
pcall(function()
while wait()do
if World2 then
if _G.Settings.Items[((Ap2[7]("sWqVDcbtXtfW",(0xd0),3)) .. (Ap2[7]("XctWWVGcstfc",(0xd0),3)) .. (Ap2[7]("stctscAtAc",(0xd0),3)))]or _G.Settings.Items[((Ap2[7]("GceXeeeX",(0x72),5)) .. (Ap2[7]("ftDeeGeq",(0x72),5)) .. (Ap2[7]("sefGGGef",(0x72),5)) .. (Ap2[7]("sceeeAeR",(0x72),5)) .. (Ap2[7]("eW",(0x72),5)))]or
_G.Settings.Raid[((Ap2[7]("DAfAYXsbDzDGDYDb",(0x89),4)))]or _G.Settings.Race[((Ap2[7]("WetstVcsqWWqWDWsWRXDVfzb",(0xf3),4)))]or
_G.Settings.Items[((Ap2[7]("VAztzqqtRDVfAWAGAzARAcAR",(0xb6),5)))]or _G.Settings.Items[((Ap2[7]("XADtDqGt",(0xde),5)) .. (Ap2[7]("eXszGWDG",(0xde),5)) .. (Ap2[7]("fDGDGeGt",(0xde),5)) .. (Ap2[7]("eXebDzGY",(0xde),5)) .. (Ap2[7]("ffDc",(0xde),5)))]or
_G.Settings.Items[((Ap2[7]("eYezeefbtcRXRXRtcVsYbRVtqYWs",(0x81),6)))]or _G.Settings.Items[((Ap2[7]("zVbqVDVqfYAfqRXXzzzb",(0x3a),4)) .. (Ap2[7]("VXYfzDVWqczfzszfzY",(0x3a),4)))]or
_G.Settings.SeaStack[((Ap2[7]("qVqRqeqRGt",(0x46),1)) .. (Ap2[7]("qVqWqeqDAW",(0x46),1)) .. (Ap2[7]("bsWzbAqXAc",(0x46),1)) .. (Ap2[7]("bqzRzfzeXb",(0x46),1)) .. (Ap2[7]("Vz",(0x46),1)))]or _G.Settings.Raid[((Ap2[7]("WqtzcGczzfbeWbWcbf",(0xfb),4)))]then
for uuEWF,ajpb in pairs((game:GetService(((Ap2[7]("YWffYzDbfVGAfq",(0x9),6))))).LocalPlayer.Character:GetDescendants())do
if ajpb:IsA(((Ap2[7]("tbcftWtfRAWtRzcc",(0xa0),6))))then
ajpb.CanCollide=((not(0x0==0x0)));
end
end
end
end
end
end);
end);
if(((3458*3427+5)%75)==0x4a)then end
spawn(function()
pcall(function()
while wait()do
if World3 then
if _G.Settings.Farm[((Ap2[7]("WztDcXWt",(0xf4),1)) .. (Ap2[7]("VqRAtVRG",(0xf4),1)) .. (Ap2[7]("cztGtAzs",(0xf4),1)) .. (Ap2[7]("RbcXtVWf",(0xf4),1)))]or _G.Settings.Race[((Ap2[7]("DAYGeYYDYVfeDbtGfVfzDGtX",(0x37),2)))]or
_G.Settings.Farm[((Ap2[7]("AWftfDGbXeGYeGcfcqbGcW",(0x98),1)) .. (Ap2[7]("fWYeYGAfseeWeGcAcAtX",(0x98),1)))]or _G.Settings.SeaStack[((Ap2[7]("tDWDVfbbzYRzVeARDtAXYsfG",(0x22),1)) .. (Ap2[7]("RfWeVtbbWbbezAAcXcfGYR",(0x22),1)))]or
_G.Settings.SeaStack[((Ap2[7]("AseAWVWeRffz",(0x85),3)) .. (Ap2[7]("qfcXRqsYWYGV",(0x85),3)) .. (Ap2[7]("XsfXDbteVYAq",(0x85),3)) .. (Ap2[7]("XsfXfVqeWAst",(0x85),3)) .. (Ap2[7]("XVteefDV",(0x85),3)))]or
_G.Settings.SeaStack[((Ap2[7]("DqeXeDcsbDsbcqVccDcqRVbY",(0xe3),2)) .. (Ap2[7]("GReXeVeRsetetGcXWbqsRXWX",(0xe3),2)))]or _G.Settings.SeaStack[((Ap2[7]("GYGGWDAeAG",(0xdf),3)) .. (Ap2[7]("GYRDXeDfbe",(0xdf),3)) .. (Ap2[7]("qXtAtDAsts",(0xdf),3)) .. (Ap2[7]("cfeGfDcsWe",(0xdf),3)) .. (Ap2[7]("tDWsWe",(0xdf),3)))]or
_G.Settings.SeaStack[((Ap2[7]("RctbcccqRARszRVDWWWGWW",(0xf8),4)) .. (Ap2[7]("tscfRAqWbsRYRqWqWebG",(0xf8),4)))]or _G.Settings.SeaStack[((Ap2[7]("czzezezzARXX",(0x4b),6)) .. (Ap2[7]("zAzAVqWRAYXX",(0x4b),6)) .. (Ap2[7]("zYVAWAzzXRXV",(0x4b),6)) .. (Ap2[7]("zGXtXDAt",(0x4b),6)))]or
_G.Settings.Race[((Ap2[7]("YcAXAefXsbXVYDfYfcYf",(0xca),5)))]or _G.Settings.Items[((Ap2[7]("bVcqRDRqXY",(0xa),4)) .. (Ap2[7]("WqRAWfRRRz",(0xa),4)) .. (Ap2[7]("qqbWWsWYWc",(0xa),4)) .. (Ap2[7]("qqVARfRcRq",(0xa),4)) .. (Ap2[7]("czRG",(0xa),4)))]or
_G.Settings.SeaEvent[((Ap2[7]("ettYsWRzVtcfcVRbbA",(0xe4),2)))]or _G.Settings.Items[((Ap2[7]("RtWebXcG",(0xa3),6)) .. (Ap2[7]("cqWDtbsD",(0xa3),6)) .. (Ap2[7]("tVeYRbbY",(0xa3),6)) .. (Ap2[7]("RsRWRbbe",(0xa3),6)) .. (Ap2[7]("WVWc",(0xa3),6)))]or
_G.Settings.Race[((Ap2[7]("ctqVzezbqsbGAVYWfGXR",(0x2e),6)) .. (Ap2[7]("qbqsbWWfXqXRYsAtYbAc",(0x2e),6)) .. (Ap2[7]("zezDXGAsXYVsfYYq",(0x2e),6)))]or _G.Settings.Race[((Ap2[7]("bXqeqWqqqeRGVeAX",(0xb4),5)) .. (Ap2[7]("WDVcqsqbqXqXzAXW",(0xb4),5)) .. (Ap2[7]("WDVbqszcqcqYqs",(0xb4),5)))]or
_G.Settings.Race[((Ap2[7]("GAsetYtezbcWWXVbbczs",(0xe2),1)))]or _G.Settings.Race[((Ap2[7]("qbqDzAVbWqXbYGYGXDqWftDWDzfG",(0x8),6)))]or
_G.Settings.Combat[((Ap2[7]("bGzDXRADGt",(0xbc),5)) .. (Ap2[7]("bzqtAYAsGt",(0xbc),5)) .. (Ap2[7]("VDqVAzXYAV",(0xbc),5)) .. (Ap2[7]("zeRAYzXqAV",(0xbc),5)) .. (Ap2[7]("zszG",(0xbc),5)))]or _G.Settings.Items[((Ap2[7]("eYARAbYYGV",(0x5a),2)) .. (Ap2[7]("AVAeAqYYGW",(0x5a),2)) .. (Ap2[7]("YAADDbssfR",(0x5a),2)) .. (Ap2[7]("XqYtDGssfY",(0x5a),2)) .. (Ap2[7]("YzYcfV",(0x5a),2)))]or
_G.Settings.Farm[((Ap2[7]("cDReWXtbsfbcVsbzWVRXztXeAXqG",(0x53),6)))]or _G.Settings.Farm[((Ap2[7]("AcfDRXez",(0x84),3)) .. (Ap2[7]("YcqGDfsc",(0x84),3)) .. (Ap2[7]("AcfszGWV",(0x84),3)) .. (Ap2[7]("qVzGtAYb",(0x84),3)) .. (Ap2[7]("cccGeAbz",(0x84),3)))]or
_G.Settings.Items[((Ap2[7]("zXbeAqYbfeXW",(0x2d),6)) .. (Ap2[7]("AYqVbzYDfefc",(0x2d),6)) .. (Ap2[7]("YAAcfGff",(0x2d),6)))]or _G.Settings.Items[((Ap2[7]("qGsfqffXbXezfbWtXVsWYRRR",(0x41),3)))]or
_G.Settings.Farm[((Ap2[7]("zfVsYzfVDsAb",(0x1c),6)) .. (Ap2[7]("zeVsYGfVfWDs",(0x1c),6)) .. (Ap2[7]("YcYGfVDXGX",(0x1c),6)))]or _G.AutoKillSelectedPlayer or
_G.Settings.Items[((Ap2[7]("VzqAAeVbVA",(0x3a),3)) .. (Ap2[7]("zWzAbscVqX",(0x3a),3)) .. (Ap2[7]("bWcfGfzbff",(0x3a),3)) .. (Ap2[7]("AVsf",(0x3a),3)))]or _G.Settings.Items[((Ap2[7]("WqtzcGcz",(0xfb),4)) .. (Ap2[7]("VzbXRtcb",(0xfb),4)) .. (Ap2[7]("cDqDbGRV",(0xfb),4)) .. (Ap2[7]("ctcVRDcb",(0xfb),4)))]or
_G.Settings.Farm[((Ap2[7]("cGRDWRRD",(0x14),5)) .. (Ap2[7]("zDcsRzWc",(0x14),5)) .. (Ap2[7]("WczAtWRt",(0x14),5)) .. (Ap2[7]("RXWqWqRs",(0x14),5)) .. (Ap2[7]("WGRYRf",(0x14),5)))]or _G.Settings.Farm[((Ap2[7]("RWRVWfqq",(0xc9),2)) .. (Ap2[7]("RsWzVcXz",(0xc9),2)) .. (Ap2[7]("WcRWWebR",(0xc9),2)) .. (Ap2[7]("RbWYWzWW",(0xc9),2)) .. (Ap2[7]("qzVYXz",(0xc9),2)))]or
_G.Settings.Farm[((Ap2[7]("WYbfbqRztWqfzAzWVX",(0x68),6)) .. (Ap2[7]("WWWARAtYVVVcqYzRzD",(0x68),6)))]or _G.Settings.Items[((Ap2[7]("VRqeVqqtXRDGzfXsXWfcetYXYYYtef",(0x54),2)))]or
_G.Settings.Items[((Ap2[7]("DzsqsbeRYY",(0xf7),5)) .. (Ap2[7]("DeeReDeceV",(0xf7),5)) .. (Ap2[7]("scYWGWeesW",(0xf7),5)) .. (Ap2[7]("sRefeV",(0xf7),5)))]or _G.Settings.Farm[((Ap2[7]("zbGDeYebDA",(0xf7),6)) .. (Ap2[7]("zbGYeXGtDe",(0xf7),6)) .. (Ap2[7]("DsDeeYGtDW",(0xf7),6)) .. (Ap2[7]("GsecsG",(0xf7),6)))]or
_G.Settings.Items[((Ap2[7]("zAVtVqbt",(0x26),5)) .. (Ap2[7]("cXqzVzbf",(0x26),5)) .. (Ap2[7]("VDVDtRzD",(0x26),5)) .. (Ap2[7]("bsbYVtbf",(0x26),5)))]or _G.Settings.Items[((Ap2[7]("sYeqsetctGRfRDRXtWsAbcVsqAWe",(0x82),6)))]or
_G.Settings.Raid[((Ap2[7]("qGqszeXbDGzVzzXGDX",(0x77),2)))]or _G.Settings.Main[((Ap2[7]("czRqRbWRzYcbWcRDRWRbRqcVqqbqbeVX",(0x8f),5)) .. (Ap2[7]("WXRzztcRWDqzctRARfqfcfVeVfVYbs",(0x8f),5)))]or
_G.Settings.Main[((Ap2[7]("VARzXsAGAzzD",(0x44),6)) .. (Ap2[7]("zzqfWtXVAeAb",(0x44),6)) .. (Ap2[7]("VGRzXbXzXWYG",(0x44),6)) .. (Ap2[7]("RezDXXzGbRAc",(0x44),6)) .. (Ap2[7]("XYzVXRAGXe",(0x44),6)))]then
if not(game:GetService(((Ap2[7]("qeVzVAVDbzVGVs",(0xa3),5))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((Ap2[7]("VARcWcRcqDbXbtbe",(0xf),4))))then
local JWwij=Instance.new(((Ap2[7]("RXcRAGAzfcWfDVRDzXDWDGsV",(0xa6),3))));
JWwij.Name=((Ap2[7]("sqtXtbebRWczWftz",(0xaa),6)));
JWwij.Parent=(game:GetService(((Ap2[7]("cAVtbeqfqtzYXX",(0x31),1))))).LocalPlayer.Character.HumanoidRootPart;
JWwij.MaxForce=Vector3.new((0x187e4-0x144),(0x9*0x2b67+0x1),(0xe*0x1be6+0xc));
JWwij.Velocity=Vector3.new(((0+0x249)-0x249),((0+0x2af)-0x2af),(0x48-0x48));
end
end
end
end
end);
end);
if(((2855*1133+1)%79)==0x48)then end
spawn(function()
pcall(function()
while wait()do
if World3 then
if _G.Settings.Farm[((Ap2[7]("GfYDYRfD",(0x90),4)) .. (Ap2[7]("sDDcfGfA",(0x90),4)) .. (Ap2[7]("ffYGfctf",(0x90),4)) .. (Ap2[7]("DYftfGfz",(0x90),4)))]or _G.Settings.Race[((Ap2[7]("DGYceeYtfAfRGXtcDADfDctD",(0x33),2)))]or
_G.Settings.Farm[((Ap2[7]("AeqsqVzsDW",(0x53),4)) .. (Ap2[7]("XbzfzGzRDW",(0x53),4)) .. (Ap2[7]("ADzWzeXADW",(0x53),4)) .. (Ap2[7]("XsqRztztXt",(0x53),4)) .. (Ap2[7]("zY",(0x53),4)))]or _G.Settings.SeaStack[((Ap2[7]("eDsecWbVtGRsqYcWRWWYRsVA",(0xd3),2)) .. (Ap2[7]("sWsttbttttWcqcRWRcRcWY",(0xd3),2)))]or
_G.Settings.SeaStack[((Ap2[7]("zcqVqWzszAzszczbGGYeAXeDDfAb",(0x49),4)) .. (Ap2[7]("VqVtzYqqDAYYXYXfAXXbXbAWARYX",(0x49),4)))]or
_G.Settings.SeaStack[((Ap2[7]("XtYzYtGtXs",(0x97),1)) .. (Ap2[7]("XzYAeAsYGG",(0x97),1)) .. (Ap2[7]("fDfDYDGRXs",(0x97),1)) .. (Ap2[7]("AzYsYbGADc",(0x97),1)) .. (Ap2[7]("YtYsYqGR",(0x97),1)))]or _G.Settings.SeaStack[((Ap2[7]("ARDcDYDzsReeVWRt",(0xa9),1)) .. (Ap2[7]("fWGfGGDssWYtWzts",(0xa9),1)) .. (Ap2[7]("YDGcDAGAsbescG",(0xa9),1)))]or
_G.Settings.SeaStack[((Ap2[7]("DfYeffftfWDA",(0x92),4)) .. (Ap2[7]("seGXfsfAfsfR",(0x92),4)) .. (Ap2[7]("YtfetXGbfsDf",(0x92),4)) .. (Ap2[7]("fGYVfb",(0x92),4)))]or _G.Settings.SeaStack[((Ap2[7]("fcAXVctsWAfWtDfb",(0x86),3)) .. (Ap2[7]("bVXfRVssbXzWYssW",(0x86),3)) .. (Ap2[7]("cVtszARWbDqV",(0x86),3)))]or
_G.Settings.Race[((Ap2[7]("zqbzVGVzffXDqWXAzqzq",(0x3b),4)))]or _G.Settings.Items[((Ap2[7]("qsWtWqbtAb",(0x24),4)) .. (Ap2[7]("VtWWbVbDbc",(0x24),4)) .. (Ap2[7]("XtqGVAbbVf",(0x24),4)) .. (Ap2[7]("XtqWWVbfbt",(0x24),4)) .. (Ap2[7]("WcWz",(0x24),4)))]or
_G.Settings.SeaEvent[((Ap2[7]("zYXbXGfceYAVYsfeDW",(0x5a),2)))]or _G.Settings.Items[((Ap2[7]("DRtWtGtWzstW",(0xe7),1)) .. (Ap2[7]("sccWcztGzscq",(0xe7),1)) .. (Ap2[7]("scczcttRWYWt",(0xe7),1)))]or
_G.Settings.Race[((Ap2[7]("XRVWqAqWfzAcXXXYXsGtYVAeYeAf",(0x47),4)) .. (Ap2[7]("qeVqfGAczczXXDzbGfYDXWAcYeYX",(0x47),4)))]or _G.Settings.Race[((Ap2[7]("DRGReAGetX",(0x24),2)) .. (Ap2[7]("sXczGsscWD",(0x24),2)) .. (Ap2[7]("DGGRGqeeeW",(0x24),2)) .. (Ap2[7]("DeGescRVeX",(0x24),2)) .. (Ap2[7]("eAeesf",(0x24),2)))]or
_G.Settings.Race[((Ap2[7]("GtYcYzfctVGqDGGfeXGR",(0x95),4)))]or _G.Settings.Race[((Ap2[7]("DReXetesYXWzcetYcAVARctqtccs",(0xf8),5)))]or
_G.Settings.Combat[((Ap2[7]("YbzVXfXVeAfWYYYDYcsRDz",(0x69),4)) .. (Ap2[7]("XAAAzqAsXzeefRAWfXYsYW",(0x69),4)))]or _G.Settings.Items[((Ap2[7]("qWWbbYbbYXXYVGVVqAzDzRDf",(0x28),4)) .. (Ap2[7]("qtWbVGbzYXzRqcVWzfqWzV",(0x28),4)))]or
_G.Settings.Farm[((Ap2[7]("WVtbtYcbVXRWtWcGtcbAcbWDWeWX",(0x80),5)))]or _G.Settings.Farm[((Ap2[7]("GVsRsecRbtcXRs",(0xd6),1)) .. (Ap2[7]("sXefYYWAtsRqRc",(0xd6),1)) .. (Ap2[7]("sDYzDccbteWb",(0xd6),1)))]or
_G.Settings.Items[((Ap2[7]("XDVRfYDXDRAz",(0x19),6)) .. (Ap2[7]("YeXAqfftDRDV",(0x19),6)) .. (Ap2[7]("fGYVDcDs",(0x19),6)))]or _G.Settings.Items[((Ap2[7]("zARqsVeWVtReWezsXAWqRbqc",(0x2),3)))]or
_G.Settings.Farm[((Ap2[7]("qbzqXYfXGbADAeAbGs",(0x60),2)) .. (Ap2[7]("zGXcXAXqXqDYsAff",(0x60),2)))]or _G.AutoKillSelectedPlayer or
_G.Settings.Items[((Ap2[7]("sAGeeYeeVbWV",(0xc2),1)) .. (Ap2[7]("GADRsteWcfct",(0xc2),1)) .. (Ap2[7]("AXeWsseYcG",(0xc2),1)))]or _G.Settings.Items[((Ap2[7]("tAResGYGAefD",(0xdf),3)) .. (Ap2[7]("VfqXtAVDeefe",(0xdf),3)) .. (Ap2[7]("RDfDfsGe",(0xdf),3)))]or
_G.Settings.Farm[((Ap2[7]("VGYcRXWtqf",(0x8),3)) .. (Ap2[7]("VGXcbXzccf",(0x8),3)) .. (Ap2[7]("VXYcRXVcRf",(0x8),3)) .. (Ap2[7]("XcVXzcfA",(0x8),3)))]or _G.Settings.Farm[((Ap2[7]("qWqtqDqbGe",(0x48),1)) .. (Ap2[7]("qGzzqfqeXD",(0x48),1)) .. (Ap2[7]("VbzbqDqRAc",(0x48),1)) .. (Ap2[7]("bDWVbeWA",(0x48),1)))]or
_G.Settings.Farm[((Ap2[7]("YqzzXGXz",(0x6b),4)) .. (Ap2[7]("DzYsXDXW",(0x6b),4)) .. (Ap2[7]("XDXzXGAc",(0x6b),4)) .. (Ap2[7]("XRXYGcfe",(0x6b),4)) .. (Ap2[7]("XqXX",(0x6b),4)))]or _G.Settings.Items[((Ap2[7]("YDYVfzGAAAebsteetDVXWsWcWWVzbs",(0x8d),1)))]or
_G.Settings.Items[((Ap2[7]("DftXcbWDqq",(0xf0),1)) .. (Ap2[7]("DRcDtDWsRA",(0xf0),1)) .. (Ap2[7]("sGVGWWWtWs",(0xf0),1)) .. (Ap2[7]("secVtV",(0xf0),1)))]or _G.Settings.Farm[((Ap2[7]("sGbVVWqGWR",(0x7e),6)) .. (Ap2[7]("sGbWVcVAWz",(0x7e),6)) .. (Ap2[7]("bXWzVWVAbD",(0x7e),6)) .. (Ap2[7]("VXqYqq",(0x7e),6)))]or
_G.Settings.Items[((Ap2[7]("fzXDAXft",(0x74),1)) .. (Ap2[7]("GqffAAff",(0x74),1)) .. (Ap2[7]("ARXtDDXD",(0x74),1)) .. (Ap2[7]("XcAqAeff",(0x74),1)))]or _G.Settings.Items[((Ap2[7]("qWqtqDqbGeYRfVYAfDGDDeszeWsf",(0x48),1)))]or
_G.Settings.Farm[((Ap2[7]("qfqRqtzeWeVGzAzzqs",(0xad),5)) .. (Ap2[7]("tYVfzcztqYzWzGzz",(0xad),5)))]or _G.Settings.Raid[((Ap2[7]("WctXtetXbbWWtstRtD",(0x82),5)))]or
_G.Settings.Main[((Ap2[7]("sqDzGGGzWftGetsGsRsVtfVeRstscfRc",(0xbb),4)) .. (Ap2[7]("GAGXRcszeVWttcsRtYbbcqtWcYcWcY",(0xbb),4)))]or
_G.Settings.Main[((Ap2[7]("scDXDeDXXbeY",(0xe2),5)) .. (Ap2[7]("GAGcGqXzstGX",(0xe2),5)) .. (Ap2[7]("DRGDGbGWXbee",(0xe2),5)) .. (Ap2[7]("GqAGeeDsDcXc",(0xe2),5)) .. (Ap2[7]("eWGqGWDRGz",(0xe2),5)))]then
for _Bd3,I5n in pairs((game:GetService(((Ap2[7]("ctRXWDRsbebYqG",(0xc3),2))))).LocalPlayer.Character:GetDescendants())do
if I5n:IsA(((Ap2[7]("sWtDcbWDReczWtVq",(0xd8),2))))then
I5n.CanCollide=((not(0x0==0x0)));
end
end
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait()do
if _G.Settings.Main[((Ap2[7]("zVXWXfzAVDYbfRDDAc",(0x1f),6)))]or _G.Settings.Farm[((Ap2[7]("eWctGXGYGtcf",(0x24),2)) .. (Ap2[7]("DcsGczGcGWsf",(0x24),2)) .. (Ap2[7]("fReDczGYGRez",(0x24),2)) .. (Ap2[7]("Gtetez",(0x24),2)))]or
_G.Settings.Items[((Ap2[7]("DGDAXqWt",(0x53),3)) .. (Ap2[7]("qGbXXVRq",(0x53),3)) .. (Ap2[7]("YGYAAqcR",(0x53),3)) .. (Ap2[7]("sGfYGWcR",(0x53),3)) .. (Ap2[7]("YqWR",(0x53),3)))]or _G.Settings.Main[((Ap2[7]("YXYAffGGXV",(0x91),1)) .. (Ap2[7]("YsfGfGGsXV",(0x91),1)) .. (Ap2[7]("YsYefYGfGc",(0x91),1)) .. (Ap2[7]("DAAcYeDcGc",(0x91),1)) .. (Ap2[7]("XDYefq",(0x91),1)))]or
_G.Settings.Main[((Ap2[7]("eYARAbYYGV",(0x5a),2)) .. (Ap2[7]("eYAbAqfeGt",(0x5a),2)) .. (Ap2[7]("fGecYYYYGs",(0x5a),2)) .. (Ap2[7]("AXYDAbYDfV",(0x5a),2)) .. (Ap2[7]("YG",(0x5a),2)))]or _G.TeleportIsland or _G.AutoKillSelectedPlayer or
_G.TeleportToPlayer or _G.Settings.Farm[((Ap2[7]("WctRcXcRqq",(0xf6),4)) .. (Ap2[7]("WDcqcYcbqq",(0xf6),4)) .. (Ap2[7]("RWcVcARDcb",(0xf6),4)) .. (Ap2[7]("tDcqcXRXcz",(0xf6),4)) .. (Ap2[7]("tb",(0xf6),4)))]or _G.Settings.Fruit[((Ap2[7]("eeDtGzeDeXWftDeqbYRAsRsbtVts",(0xb6),4)))]or
_G.TeleportNPC or _G.Settings.Main[((Ap2[7]("qtWcWzbcAVzbqeVRqDfeXqzAzs",(0x25),4)))]or _G.Settings.Main[((Ap2[7]("VsVzztARDsXAXfAWfVeRYYYDYReG",(0x52),2)))]or
_G.Settings.Main[((Ap2[7]("DcsXsecXVbWzcstAcV",(0x7a),5)) .. (Ap2[7]("YtDDeqcfVbWWcctXtf",(0x7a),5)))]or _G.Settings.Main[((Ap2[7]("RzWtWVcctXVeqDVbbRRVXGAfAVzY",(0x46),6)))]or
_G.Settings.Main[((Ap2[7]("RfRXWbVDtq",(0x10),1)) .. (Ap2[7]("RDWDWRVetq",(0x10),1)) .. (Ap2[7]("WARYRsbcbR",(0x10),1)) .. (Ap2[7]("bYctRcbtVR",(0x10),1)) .. (Ap2[7]("tsRsWA",(0x10),1)))]or _G.Settings.Farm[((Ap2[7]("XYDfGVsfYzDD",(0xaf),1)) .. (Ap2[7]("YYDDDDfbDYef",(0xaf),1)) .. (Ap2[7]("fsGfGWsGeqeq",(0xaf),1)))]then
if not(game:GetService(((Ap2[7]("eAXYRYGDtDRsfG",(0xcf),3))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((Ap2[7]("cbWqRXbqqczAzczf",(0x14),1))))then
local _iNXP=Instance.new(((Ap2[7]("DzGWeVsRsGsztVRftsRfczVf",(0xe3),2))));
_iNXP.Name=((Ap2[7]("YcfAfGfVsDDesDeX",(0x87),1)));
_iNXP.Parent=(game:GetService(((Ap2[7]("GbcfcfcbWVWcbV",(0xe6),1))))).LocalPlayer.Character.HumanoidRootPart;
_iNXP.MaxForce=Vector3.new((0x186e4-0x44),(0x5dbc*0x2+0xcb28),(0x30d40-0x186a0));
_iNXP.Velocity=Vector3.new((0xf8-0xf8),((0+0x372)-0x372),((0+0x1ce)-0x1ce));
end
end
end
end);
end);
if(((1460*1295+1)%73)==0xc)then end
spawn(function()
pcall(function()
(game:GetService(((Ap2[7]("YtAtXqXXYfDWGRsesAeX",(0x78),1))))).Stepped:Connect(function()
if _G.Settings.Main[((Ap2[7]("tVWbWYRbqXzWVWbGVc",(0x18),5)))]or _G.Settings.Farm[((Ap2[7]("WActcqttbDRs",(0x6),5)) .. (Ap2[7]("cAcztsbsRstc",(0x6),5)) .. (Ap2[7]("cGcqcqbsWXce",(0x6),5)) .. (Ap2[7]("cGtttD",(0x6),5)))]or
_G.Settings.Items[((Ap2[7]("WeczRcWz",(0xfb),1)) .. (Ap2[7]("VsRzWAWG",(0xfb),1)) .. (Ap2[7]("cDcqRzWc",(0xfb),1)) .. (Ap2[7]("cDbRcqWb",(0xfb),1)) .. (Ap2[7]("cecV",(0xfb),1)))]or _G.Settings.Main[((Ap2[7]("VRRWWAWWXzqqVtbbVeYtXsqX",(0x17),4)) .. (Ap2[7]("ReWsWAXRqYVfbebRVqVeVD",(0x17),4)))]or
_G.Settings.Main[((Ap2[7]("efeXsbcDbqRs",(0xd0),1)) .. (Ap2[7]("DfeseGVWRccD",(0xd0),1)) .. (Ap2[7]("DbfGDGcRcVcG",(0xd0),1)) .. (Ap2[7]("DsessA",(0xd0),1)))]or _G.TeleportIsland or _G.AutoKillSelectedPlayer or
_G.TeleportToPlayer or _G.Settings.Farm[((Ap2[7]("WVXtbVYWbRVR",(0x31),3)) .. (Ap2[7]("zzzqfcWRWRVt",(0x31),3)) .. (Ap2[7]("cqAbGbDWbWzc",(0x31),3)) .. (Ap2[7]("tReWGt",(0x31),3)))]or _G.Settings.Fruit[((Ap2[7]("tbzsRXRRDsWWWcRXsczszAeWRDYb",(0x96),3)))]or
_G.TeleportNPC or _G.Settings.Main[((Ap2[7]("RGsesbteVRWcRfcsRAzfbWRqWD",(0xe2),4)))]or _G.Settings.Main[((Ap2[7]("DDDbDffAADeRstsXGqDAccRsWAte",(0xb2),6)))]or
_G.Settings.Main[((Ap2[7]("zReGeccqsX",(0x9b),3)) .. (Ap2[7]("zRDGXcVzXX",(0x9b),3)) .. (Ap2[7]("VbcAqtXzsX",(0x9b),3)) .. (Ap2[7]("AczqcY",(0x9b),3)))]or _G.Settings.Main[((Ap2[7]("YbfGfRAezVGfeAGcDsYRtYcXcRez",(0xc9),6)))]or
_G.Settings.Main[((Ap2[7]("eXqtVAeqVGcVbeGb",(0xb7),3)) .. (Ap2[7]("DGWtcYcRGDqzcfcq",(0xb7),3)) .. (Ap2[7]("eccYfReDqVtscb",(0xb7),3)))]or _G.Settings.Farm[((Ap2[7]("fsDGDzYD",(0x14),6)) .. (Ap2[7]("fRfYYXXf",(0x14),6)) .. (Ap2[7]("YcAqzRGX",(0x14),6)) .. (Ap2[7]("fADffzGs",(0x14),6)) .. (Ap2[7]("DeDD",(0x14),6)))]then
for q1e5,S75y in pairs((game:GetService(((Ap2[7]("VbqGqszRqGXzXc",(0x38),5))))).LocalPlayer.Character:GetDescendants())do
if S75y:IsA(((Ap2[7]("ecDzDYGGezefGsGR",(0xa7),4))))then
S75y.CanCollide=((not(0x0==0x0)));
end
end
end
end);
end);
end);
function StopTween(_Y3X)
if(((2565*841+2)%52)==0x27)then end
if not _Y3X then
_G.StopTween=(((2-1)==0x1));
TweenPlayer((game:GetService(((Ap2[7]("AWYetXfbcecfYz",(0xd5),3))))).LocalPlayer.Character.HumanoidRootPart.CFrame);
if(((3609*1761+6)%18)==0x1)then end
if(game:GetService(((Ap2[7]("DfDWGzGYsAeVcX",(0x18),2))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((Ap2[7]("sAsztfWftDRXcbVX",(0xe6),2))))then
((game:GetService(((Ap2[7]("DWGfesGRscsGct",(0x10),2))))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild(((Ap2[7]("XYGYGqDqssGVDsGW",(0xde),5))))):Destroy();
end
_G.StopTween=((not(0x0==0x0)));
end
end
function RemoveAnimation(ID3)
ID3.Humanoid:ChangeState((0x18c-0x181));
if ID3.Humanoid:FindFirstChild(((Ap2[7]("XsVzqcqRzWqVzszc",(0x44),4))))then
ID3.Humanoid.Animator:Destroy();
end
end
spawn(function()
pcall(function()
while wait()do
for SPCii,Ajf in pairs((game:GetService(((Ap2[7]("GRDfGfDXGcGAGG",(0xa6),4))))).LocalPlayer.Backpack:GetChildren())do
if Ajf:IsA(((Ap2[7]("RYRqWsRG",(0xa6),6))))then
if Ajf:FindFirstChild(((Ap2[7]("cstctetc",(0xe5),4)) .. (Ap2[7]("sGtcRVtf",(0xe5),4)) .. (Ap2[7]("sWtWsztz",(0xe5),4)) .. (Ap2[7]("sRtXRXcX",(0xe5),4)) .. (Ap2[7]("sRszsz",(0xe5),4))))then
SelectWeaponGun=Ajf.Name;
end
end
end
end
end);
end);
if(((3494*2953+1)%44)==0xb)then end
GameTimeParagraph=pUAM.MainTab:Paragraph({
Title=((Ap2[7]("VXfsczVzAqsDfGXtGVeVAYYY",(0xb3),3))),
Desc=((Ap2[7]("tR",(0x38),1))),
Image=((Ap2[7]("WzVsVbbAqG",(0x27),1))),
ImageSize=(0x55-0x41)
});
if(((99*2197+6)%77)==0x3f)then end
spawn(function()
while task.wait()do
pcall(function()
local _sXf3Q=math.floor(workspace.DistributedGameTime+(0.5*1.0));
local Z25=math.floor(_sXf3Q/((60+0x100)-0x100)^(0x364-0x362))%(0x6*0x2+0xc);
local gHaw=math.floor(_sXf3Q/(0x8ac-0x870)^(0x1c-0x1b))%(0x11*0x3+0x9);
local _maMq=math.floor(_sXf3Q/(0x215-0x1d9)^(0x21d-0x21d))%(0x1d*0x2+0x2);
GameTimeParagraph:SetDesc(Z25..((Ap2[7]("GRcYbDzqttzbVqDG",(0xc1),5)))..gHaw..((Ap2[7]("fcscVWqYtDqXVtGb",(0x55),4))).._maMq..((Ap2[7]("cRsbYsRq",(0x53),3))));
end);
end
end);
FpsParagraph=pUAM.MainTab:Paragraph({
Title=((Ap2[7]("cDczcz",(0x95),5))),
Desc=((Ap2[7]("qz",(0x13),3))),
Image=((Ap2[7]("VfVeVbqeqXqRqb",(0x3c),4))),
ImageSize=(0x283-0x26f)
});
if(((3836*2924+5)%71)==0x11)then end
spawn(function()
while task.wait()do
pcall(function()
FpsParagraph:SetDesc(workspace:GetRealPhysicsFPS());
end);
end
end);
PingParagraph=pUAM.MainTab:Paragraph({
Title=((Ap2[7]("GGfbARGfGGfYtYeRDGRYsVGR",(0xb7),2))),
Desc=((Ap2[7]("bY",(0x65),6))),
Image=((Ap2[7]("AzXXXAXVXAfA",(0xc8),5))),
ImageSize=(0xa*0x2+0x0)
});
spawn(function()
while task.wait()do
pcall(function()
PingParagraph:SetDesc((game:GetService(((Ap2[7]("VXWDbbWqbD",(0x1f),4))))).Network.ServerStatsItem[((Ap2[7]("tGscVVzYRAGcWbWAAs",(0xac),3)))]:GetValueString());
end);
end
end);
LevelFarmSection=pUAM.MainTab:Section({
Title=((Ap2[7]("szAzYfsefDYb",(0x31),5))),
TextXAlignment=((Ap2[7]("AqYXGqGz",(0xa0),1)))
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xb92d) end
local LdM={((Ap2[7]("tssXDDsqRVGc",(0xb9),2))),((Ap2[7]("DDDGRR",(0x32),6))),((Ap2[7]("VfqbYbqbzsDt",(0x95),6)))};
ChooseWeaponDropdown=pUAM.MainTab:Dropdown({
Title=((Ap2[7]("AttetYYRtRsAfcsstfDccRcX",(0xfd),4))),
Values=LdM,
Value=_G.Settings.Main[((Ap2[7]("zDzqXtXYXzXRVbfcfAfbDbDqDG",(0x5),6)))],
Callback=function(_AzqC)
_G.Settings.Main[((Ap2[7]("DqeVtccsYYAYGtXRseeGqXDzfc",(0xf3),3)))]=_AzqC;
(getgenv()).SaveSetting();
end
});
if(((3316*2425+3)%61)==0x20)then end
task.spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if _G.Settings.Main[((Ap2[7]("eVGDDtsYectcVXWDWfRtbbbXbb",(0xb4),1)))]==((Ap2[7]("AtsXDWAfDAsR",(0xff),5)))then
for BHp,OqArR in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if OqArR.ToolTip==((Ap2[7]("GAfqfbDtDV",(0x9a),4)))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(OqArR.Name))then
_G.Settings.Main[((Ap2[7]("fWXXXqfRfzYVfffssXARYzYefDYqGX",(0xca),5)))]=OqArR.Name;
end
end
end
elseif _G.Settings.Main[((Ap2[7]("RDtzWAWGRXbYtcbWqRqfXGXsfG",(0xfb),1)))]==((Ap2[7]("esfAtR",(0x2b),3)))then
for EAA,_RGO in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _RGO.ToolTip==((Ap2[7]("sAetsfeWsY",(0x6d),5)))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(_RGO.Name))then
_G.Settings.Main[((Ap2[7]("GzeGeWtAtDccVscRRXctWXWGWGbfVb",(0xc9),2)))]=_RGO.Name;
end
end
end
elseif _G.Settings.Main[((Ap2[7]("bAqRqXqbqGzsRXYRAzAeXDAqXX",(0xb5),5)))]==((Ap2[7]("XbDfsR",(0x8),1)))then
for _D1Ud,sso5 in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if sso5.ToolTip==((Ap2[7]("VzzqAX",(0x5a),1)))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(sso5.Name))then
_G.Settings.Main[((Ap2[7]("ezGbGRGeGfGcDzDfXDsesWsRetsRsb",(0xe0),5)))]=sso5.Name;
end
end
end
elseif _G.Settings.Main[((Ap2[7]("qsVDbYbqbWVAtYbtzcztqezbzq",(0x24),5)))]==((Ap2[7]("AteGeDAXGbsA",(0xff),5)))then
for ggp2,k77g in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if k77g.ToolTip==((Ap2[7]("bDVeVAVWXqfWqRzRXDfG",(0x81),2)))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(k77g.Name))then
_G.Settings.Main[((Ap2[7]("XqAtYYAbYcYDzeDfDVeGGVetstsRsA",(0xd9),6)))]=k77g.Name;
end
end
end
end
end);
end
end);
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x9a44) end
local R3eW={((Ap2[7]("zYczRWqzWfWqqssGGV",(0xf4),5))),((Ap2[7]("tcVtVqRXWstczWRcWqAVeAsz",(0x85),1))),((Ap2[7]("WDXqYbqDGfVVWefXbR",(0xab),3)))};
if(((801*3298+6)%25)==0x17)then end
LevelFarmMethodDropdown=pUAM.MainTab:Dropdown({
Title=((Ap2[7]("YYzbeYYzARsqYRYRcb",(0x44),6)) .. (Ap2[7]("XXYseffzYGsqDteDcR",(0x44),6))),
Values=R3eW,
Value=_G.Settings.Main[((Ap2[7]("bzAVAVXzsG",(0x69),1)) .. (Ap2[7]("bGAcAcXsfc",(0x69),1)) .. (Ap2[7]("RcfAXRAefV",(0x69),1)) .. (Ap2[7]("qeAt",(0x69),1)))],
Callback=function(K3Ekc)
_G.Settings.Main[((Ap2[7]("RbRqbeqt",(0xca),2)) .. (Ap2[7]("RfWWVWXq",(0xca),2)) .. (Ap2[7]("bbXXWWbc",(0xca),2)) .. (Ap2[7]("RRWtWfbc",(0xca),2)) .. (Ap2[7]("bR",(0xca),2)))]=K3Ekc;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x1800) end
AutoLevelFarmToggle=pUAM.MainTab:Toggle({
Title=((Ap2[7]("DfRctWGGWGcbeDbecbsARfWW",(0x27),4))),
Desc=((Ap2[7]("XsYfGcXYAAsYfqYctVGWDARW",(0x34),6))),
Value=_G.Settings.Main[((Ap2[7]("DzGAectWWtsXsYstWf",(0x4),2)))],
Callback=function(hng51)
_G.Settings.Main[((Ap2[7]("ceWzbcVztfVXqtXqXY",(0x1b),1)))]=hng51;
StopTween(_G.Settings.Main[((Ap2[7]("tcGReXeRWqcVtssWtG",(0xc6),4)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Main[((Ap2[7]("VeqYXDXDsb",(0x62),1)) .. (Ap2[7]("VbqeXXXbfX",(0x62),1)) .. (Ap2[7]("WXbqAfAVfD",(0x62),1)) .. (Ap2[7]("zzqs",(0x62),1)))]==((Ap2[7]("VcRXAfYcebGYfWDqtGqtzqzD",(0x45),3)))and _G.Settings.Main[((Ap2[7]("WYcfRVRfczzDbDqRqe",(0xff),1)))]then
pcall(function()
CheckQuest();
if(game:GetService(((Ap2[7]("XsXqAGYVfcfRDRGXDA",(0xd),6))))).Enemies:FindFirstChild(Mon)then
for _QH4,Ubf3q in pairs((game:GetService(((Ap2[7]("qYbzVAVVVRqYzezczb",(0x35),4))))).Enemies:GetChildren())do
if Ubf3q:FindFirstChild(((Ap2[7]("sYDYGcGX",(0xe1),5)) .. (Ap2[7]("GDGtGVGG",(0xe1),5)) .. (Ap2[7]("etGtGWDG",(0xe1),5)) .. (Ap2[7]("eRGeDeDG",(0xe1),5))))and Ubf3q:FindFirstChild(((Ap2[7]("fAsqRzYbYVsRDRXR",(0x71),3))))and Ubf3q.Humanoid.Health>
(0x0-0x0)then
if Ubf3q.Name==Mon then
repeat
(game:GetService(((Ap2[7]("sYGDeXtXsfeWebsqtctb",(0xc0),4))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("cstRttcDcWtzRfRczYbXWsbXWeWbbY",(0xe6),4)))]);
AutoHaki();
PosMon=Ubf3q.HumanoidRootPart.CFrame;
MonFarm=Ubf3q.Name;
TweenPlayer(Ubf3q.HumanoidRootPart.CFrame*Pos);
Ubf3q.Humanoid.WalkSpeed=(0x13a-0x13a);
Ubf3q.HumanoidRootPart.Size=Vector3.new((0x88-0x87),(0x16b-0x16a),(0x6-0x5));
Attack();
until not _G.Settings.Main[((Ap2[7]("tecDtbsRGVWGbfbVRY",(0x96),6)))]or Ubf3q.Humanoid.Health<=(0x0-0x0)or(not Ubf3q.Parent)or
(game:GetService(((Ap2[7]("sqDsDcGbDseVez",(0xe7),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1));
end
end
end
else
TweenPlayer(CFrameMon);
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("tRcDcqctRGRXsYWzbcqAVcqDzDzeqV",(0x5d),6)))]);
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Main[((Ap2[7]("sWGAGAsWYcWX",(0xb5),1)) .. (Ap2[7]("GtDeDesRYcWA",(0xb5),1)) .. (Ap2[7]("GtDDDWsceV",(0xb5),1)))]==((Ap2[7]("YVAqVtfGXqqbGsDcXX",(0xf),2)))and _G.Settings.Main[((Ap2[7]("ebeqteRtVGtVtzcGVX",(0xe7),2)))]then
pcall(function()
for _fEMtn,_qwLCL in pairs(game.Workspace.Enemies:GetChildren())do
if _qwLCL:FindFirstChild(((Ap2[7]("YYYDYGYVDAfbfWez",(0x41),2))))and _qwLCL:FindFirstChild(((Ap2[7]("bRXRAAAt",(0x3d),5)) .. (Ap2[7]("qbAXAGAV",(0x3d),5)) .. (Ap2[7]("VXAXAfXV",(0x3d),5)) .. (Ap2[7]("VYAqXqXV",(0x3d),5))))and _qwLCL.Humanoid.Health>(0x29f-0x29f)then
if _qwLCL.Name then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(_qwLCL:FindFirstChild(((Ap2[7]("sYDYGcGX",(0xe1),5)) .. (Ap2[7]("GDGtGVGG",(0xe1),5)) .. (Ap2[7]("etGtGWDG",(0xe1),5)) .. (Ap2[7]("eRGeDeDG",(0xe1),5))))).Position).Magnitude<=((5000+0x13f)-0x13f)then
repeat
(game:GetService(((Ap2[7]("sztttctftqRYWWRsRsVA",(0xd5),2))))).Heartbeat:wait();
Attack();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("DYeztccGYqAteXAAARXeXXsVqeDffz",(0xf5),3)))]);
TweenPlayer(_qwLCL.HumanoidRootPart.CFrame*Pos);
_qwLCL.HumanoidRootPart.Size=Vector3.new((0xac-0xab),(0x142-0x141),(0x6-0x5));
_qwLCL.HumanoidRootPart.Transparency=((1+0x169)-0x169);
_qwLCL.Humanoid.JumpPower=(0xe7-0xe7);
_qwLCL.Humanoid.WalkSpeed=(0x162-0x162);
PosMon=_qwLCL.HumanoidRootPart.CFrame;
MonFarm=_qwLCL.Name;
until not _G.Settings.Main[((Ap2[7]("zWbbVYVbfXXzzcqVzs",(0x38),4)))]or(not _qwLCL.Parent)or _qwLCL.Humanoid.Health<=(0x2ae-0x2ae)or
(not game.Workspace.Enemies:FindFirstChild(_qwLCL.Name));
end
end
end
end
end);
end
end
end);
if(((4064*949+2)%41)==0x11)then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Main[((Ap2[7]("AYRGzAYzzt",(0x63),3)) .. (Ap2[7]("VeYGWAezGt",(0x63),3)) .. (Ap2[7]("cefDtXqVcq",(0x63),3)) .. (Ap2[7]("szeR",(0x63),3)))]==((Ap2[7]("XAAzbWzbXfqAYsDGzD",(0x1e),2)))and _G.Settings.Main[((Ap2[7]("sAGtGqDtXDesszecsG",(0xe6),5)))]then
pcall(function()
CheckQuest();
local Mnkz=(game:GetService(((Ap2[7]("AcGXDqGWsXsRtt",(0xa9),1))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text;
if not string.find(Mnkz,NameMon)then
(game:GetService(((Ap2[7]("RqWVbcVeVDbR",(0x7f),6)) .. (Ap2[7]("WzRsbAbWqfVc",(0x7f),6)) .. (Ap2[7]("WcbDbsqAqs",(0x7f),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("VXVtqVqDXzzczzAAXqYYYtGX",(0x67),2))));
end
if(game:GetService(((Ap2[7]("bzVqRbebqRfWzW",(0x1),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))then
(game:GetService(((Ap2[7]("zbsVXWXWtW",(0x51),3)) .. (Ap2[7]("YbqVDWDWct",(0x51),3)) .. (Ap2[7]("sbcbzRARcW",(0x51),3)) .. (Ap2[7]("XWVt",(0x51),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("GzsVessAsDRbtzcYtstG",(0x78),5))),NameQuest,
LevelQuest);
elseif(game:GetService(((Ap2[7]("sfsWtztYRAcVbX",(0xe8),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1+0x0)==0x1))then
if(game:GetService(((Ap2[7]("AAAtAzfsDfDDGDGRDW",(0x3),6))))).Enemies:FindFirstChild(Mon)then
for LKO,_Oqk in pairs((game:GetService(((Ap2[7]("qWVebDVtbfVVbWbDbA",(0x20),5))))).Enemies:GetChildren())do
if _Oqk:FindFirstChild(((Ap2[7]("WVcVWeRzRzVWbqzq",(0xfd),1)) .. (Ap2[7]("RstsWDWRcAVGVGqq",(0xfd),1))))and _Oqk:FindFirstChild(((Ap2[7]("YAzcXeAsXzAfAqYt",(0x65),4))))and
_Oqk.Humanoid.Health>(0x297-0x297)then
if _Oqk.Name==Mon then
if string.find((game:GetService(((Ap2[7]("ezsstWsqcVccWb",(0xec),2))))).LocalPlayer.PlayerGui.Main.Quest
.Container.QuestTitle.Title.Text,NameMon)then
repeat
(game:GetService(((Ap2[7]("cbWqReceRsbVbRVXVGVe",(0x97),5))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("eRGVGWeseqeYsesbbGcftRcftctzcG",(0xb9),4)))]);
AutoHaki();
PosMon=_Oqk.HumanoidRootPart.CFrame;
TweenPlayer(_Oqk.HumanoidRootPart.CFrame*Pos);
_Oqk.Humanoid.WalkSpeed=(0x1f5-0x1f5);
_Oqk.HumanoidRootPart.Size=Vector3.new((0x367-0x366),(0x1e-0x1d),(0xd2-0xd1));
MonFarm=_Oqk.Name;
Attack();
until not _G.Settings.Main[((Ap2[7]("sVGRGesRYtWVtzcfWc",(0xb6),1)))]or _Oqk.Humanoid.Health<=(0x230-0x230)or
(not _Oqk.Parent)or
(game:GetService(((Ap2[7]("fYfcYcDYDWGfes",(0x90),1))))).LocalPlayer.PlayerGui.Main.Quest.Visible==
(((1+1)==0x1));
end
end
end
end
else
TweenPlayer(CFrameMon);
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("eYDAsWezcqtDteWYqcqWbRbfqGqsAG",(0xc1),1)))]);
end
end
end);
end
end
end);
AutoFastFarmToggle=pUAM.MainTab:Toggle({
Title=((Ap2[7]("VAbGczXeXsWeXfYcbsXbzzqX",(0x33),2))),
Desc=((Ap2[7]("ReWctfzDtbWzAXsDsfYRscfDDAYzfR",(0xaf),1))),
Value=_G.Settings.Main[((Ap2[7]("GsYtYqfttbeWGGDtDbRGtDeqeYeb",(0x94),4)))],
Callback=function(gnh)
_G.Settings.Main[((Ap2[7]("ctRecqtbezbbVDbWWccbzDXYXbqA",(0x57),6)))]=gnh;
StopTween(_G.Settings.Main[((Ap2[7]("ftfRGYsDRAGDGbsGcsbDsbsqtDWz",(0xf8),2)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Main[((Ap2[7]("efeXsbcDbqRsWGWDbqtVqezYzDAD",(0xd0),1)))]and World1 then
if game.Players.LocalPlayer.Data.Level.Value>=(0x16d-0x163)then
_G.Settings.Main[((Ap2[7]("DetzcctzzftXVtVqzY",(0xeb),1)))]=((not(0x0==0x0)));
_G.Settings.Main[((Ap2[7]("qYWfWcbfAszeqXVfVsfXXzzcqVzs",(0x1f),4)))]=((1<2));
end
end
end
end);
end);
MasteryFarmSection=pUAM.MainTab:Section({
Title=((Ap2[7]("YfAYtDeYGzcVseGXWe",(0x26),6))),
TextXAlignment=((Ap2[7]("zbbtbbVf",(0xa6),5)))
});
if Ap2[6](Ap2[10][2])~=273819350 then error(0xa34f) end
if World3 then
MasteryMethodList={((Ap2[7]("VetzVbeetfVVWDRAbR",(0x5b),3))),((Ap2[7]("qDDWeWfzDYARGeAqYfeqzDVX",(0xf2),1))),((Ap2[7]("cbzAVzRezqRGbXtXtc",(0x7d),1))),((Ap2[7]("XqDYDsGtXAfXszXGzGcDbcbs",(0xc),1))),((Ap2[7]("WGzcXXbtXqXf",(0x9a),4)))};
elseif World2 or World1 then
MasteryMethodList={((Ap2[7]("ectsffeDeWDctzRVGb",(0xb6),2))),((Ap2[7]("stceDYsfsRGtcqWbeWbWRstY",(0x92),2))),((Ap2[7]("qfXYGtXWDYsDAcfscX",(0x50),6)))};
end
MasteryMethodDropdown=pUAM.MainTab:Dropdown({
Title=((Ap2[7]("eAbzbWsfVf",(0x46),4)) .. (Ap2[7]("RAeRbbRYss",(0x46),4)) .. (Ap2[7]("ctcAeWVcbD",(0x46),4)) .. (Ap2[7]("eDWccWsfRW",(0x46),4)) .. (Ap2[7]("WG",(0x46),4))),
Values=MasteryMethodList,
Value=_G.Settings.Main[((Ap2[7]("bWbsVGVXqeXGfcqszGXcXAXcYYfV",(0x6e),2)))],
Callback=function(qJo)
_G.Settings.Main[((Ap2[7]("RDRXRqRcWzVqAYbXbqqYVRqYzWAe",(0x95),2)))]=qJo;
(getgenv()).SaveSetting();
end
});
AutoFruitMasteryToggle=pUAM.MainTab:Toggle({
Title=((Ap2[7]("fecbsqDtRttz",(0x1a),4)) .. (Ap2[7]("fccWsADscDcW",(0x1a),4)) .. (Ap2[7]("fcsGtRDetXsc",(0x1a),4)) .. (Ap2[7]("fGRftq",(0x1a),4))),
Value=_G.Settings.Main[((Ap2[7]("GGzbfVVzfYYe",(0xcd),3)) .. (Ap2[7]("AecRbcDqDYYD",(0xcd),3)) .. (Ap2[7]("YsYRbcVzzfeG",(0xcd),3)) .. (Ap2[7]("ecqbbqYYXG",(0xcd),3)))],
Callback=function(gSihd)
_G.Settings.Main[((Ap2[7]("YsDAXqtbsc",(0x92),3)) .. (Ap2[7]("YseAeqbVXc",(0x92),3)) .. (Ap2[7]("eYYAAqzbXc",(0x92),3)) .. (Ap2[7]("eYtXGzXzez",(0x92),3)) .. (Ap2[7]("VqzbfW",(0x92),3)))]=gSihd;
StopTween(_G.Settings.Main[((Ap2[7]("tWGbeYebbX",(0xc8),4)) .. (Ap2[7]("tesXeDeqbX",(0xc8),4)) .. (Ap2[7]("teGzeAsYeb",(0xc8),4)) .. (Ap2[7]("RbtDsGeteb",(0xc8),4)) .. (Ap2[7]("esGzGV",(0xc8),4)))]);
(getgenv()).SaveSetting();
end
});
AutoGunMasteryToggle=pUAM.MainTab:Toggle({
Title=((Ap2[7]("XXGbeDYDfqXzsz",(0xa),1)) .. (Ap2[7]("eXebYtGzAqDAft",(0xa),1)) .. (Ap2[7]("GtfbsbszGVYsXX",(0xa),1))),
Value=_G.Settings.Main[((Ap2[7]("WsXAsqYbRc",(0x42),3)) .. (Ap2[7]("WsYAAqeVVc",(0x42),3)) .. (Ap2[7]("eAzGVzYbbc",(0x42),3)) .. (Ap2[7]("cYRAsqDbRW",(0x42),3)) .. (Ap2[7]("YR",(0x42),3)))],
Callback=function(anF)
_G.Settings.Main[((Ap2[7]("VDRGRWWGXcqtVY",(0x11),4)) .. (Ap2[7]("RfRVzzVVWDbXAf",(0x11),4)) .. (Ap2[7]("btWcRbWXbDWbWR",(0x11),4)))]=anF;
StopTween(_G.Settings.Main[((Ap2[7]("AeztDqGbGDDYYGsVtWcGeR",(0xce),6)) .. (Ap2[7]("GAGfDzesezeeGWfstqcq",(0xce),6)))]);
(getgenv()).SaveSetting();
end
});
local jXs={};
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xb1e8) end
local FIP5F=(game:GetService(((Ap2[7]("cYcGRsbA",(0xe5),2)) .. (Ap2[7]("tRRDRcRR",(0xe5),2)) .. (Ap2[7]("tRWYRtRq",(0xe5),2)) .. (Ap2[7]("csRDcRRD",(0xe5),2)) .. (Ap2[7]("Rq",(0xe5),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("VXVYVtqeqcqcXfXDqtAbAeYA",(0x3d),6))));
if(((258*1572+2)%97)==0x45)then end
for eQG,C97lK in pairs(FIP5F)do
if C97lK.Type==((Ap2[7]("tctYtbtWWe",(0xef),2)))then
table.insert(jXs,C97lK.Name);
end
end
ChooseSwordDropdown=pUAM.MainTab:Dropdown({
Title=((Ap2[7]("VbqWceVczqRRXqAqWb",(0x53),2))),
Values=jXs,
Value=_G.Settings.Main[((Ap2[7]("RbczcVRcWXRD",(0xfb),4)) .. (Ap2[7]("cRRXqcbAWYRG",(0xfb),4)) .. (Ap2[7]("tWczcscGzfbG",(0xfb),4)) .. (Ap2[7]("ttcGcsRR",(0xfb),4)))],
Callback=function(_bM4C)
_G.Settings.Main[((Ap2[7]("ezsRtRtbtf",(0xc7),6)) .. (Ap2[7]("GcfGtYtbRD",(0xc7),6)) .. (Ap2[7]("sqsRcYcRcA",(0xc7),6)) .. (Ap2[7]("sWtbsADsRc",(0xc7),6)) .. (Ap2[7]("tWRY",(0xc7),6)))]=_bM4C;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xf7e1) end
function getInfoSword(yWm)
if game.Players.LocalPlayer.Character:FindFirstChild(yWm)then
return((not(0x1==0x0)));
elseif game.Players.LocalPlayer.Backpack:FindFirstChild(yWm)then
return((0x0==0x0));
end
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x3097) end
return(((0x1-0x1)==0x2));
end
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x9978) end
spawn(function()
while wait()do
pcall(function()
if _G.Settings.Main[((Ap2[7]("GAstsqetYDDscztccGVGRAct",(0xf6),5)) .. (Ap2[7]("szszeqYsDceXtVtzcVtstW",(0xf6),5)))]then
if not getInfoSword(_G.Settings.Main[((Ap2[7]("GzGYGXGbefGseWsA",(0xae),4)) .. (Ap2[7]("cYeRGWDqGYeeGqGb",(0xae),4)) .. (Ap2[7]("cYeDDGGYGDes",(0xae),4)))])then
(game:GetService(((Ap2[7]("GVAtRGfAbVecXDXAtq",(0x54),3)) .. (Ap2[7]("XcbGAAsbGcDDeYqV",(0x54),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XVAbADDefYfbfGGz",(0x4d),2))),
_G.Settings.Main[((Ap2[7]("YzfGYVDGDRDRGtsA",(0x34),2)) .. (Ap2[7]("ARYtfbfDfbGGsXRD",(0x34),2)) .. (Ap2[7]("fVfeDXfzeRRD",(0x34),2)))]);
end
end
end);
end
end);
AutoSwordMasteryToggle=pUAM.MainTab:Toggle({
Title=((Ap2[7]("VsfWXcqzGc",(0x86),6)) .. (Ap2[7]("fYXVqsDVAc",(0x86),6)) .. (Ap2[7]("XWXtDezczR",(0x86),6)) .. (Ap2[7]("zcqtGR",(0x86),6))),
Value=_G.Settings.Main[((Ap2[7]("VqcectcqVc",(0xde),2)) .. (Ap2[7]("VqctcRWYVD",(0xde),2)) .. (Ap2[7]("cRcfcVcbbs",(0xde),2)) .. (Ap2[7]("tRcYRWbezR",(0xde),2)) .. (Ap2[7]("cfRAWG",(0xde),2)))],
Callback=function(_IvYv)
_G.Settings.Main[((Ap2[7]("cWRYRXWqqqtVRcWsRzczqzbq",(0x91),5)) .. (Ap2[7]("WGRGWXzAtfRRWWWARsbVbG",(0x91),5)))]=_IvYv;
StopTween(_G.Settings.Main[((Ap2[7]("zfVXqbqDGqfs",(0x40),1)) .. (Ap2[7]("VfVszGRWYVXe",(0x40),1)) .. (Ap2[7]("VVVszbRWffAX",(0x40),1)) .. (Ap2[7]("bAVAzVzcXs",(0x40),1)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x3e6b) end
spawn(function()
while task.wait((0.2*1.0))do
if _G.Settings.Main[((Ap2[7]("XXWtWRbXzW",(0xbc),2)) .. (Ap2[7]("XXWRWbVDze",(0xbc),2)) .. (Ap2[7]("WbWGWzWqqc",(0xbc),2)) .. (Ap2[7]("RbWDbVqtAb",(0xbc),2)) .. (Ap2[7]("WGbfVs",(0xbc),2)))]and _G.Settings.Main[((Ap2[7]("qXVAbDbtVbVDVYfXXtzGqWzbzRXR",(0x29),4)))]==((Ap2[7]("AqsWGsXWGsGYXfecDA",(0x2),5)))then
pcall(function()
CheckQuest();
if not string.find((game:GetService(((Ap2[7]("VRbfVfbXVcVAVG",(0x26),4))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((Ap2[7]("zYzcqcXYXWAfYs",(0x50),1))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))then
(game:GetService(((Ap2[7]("GWRefGWAYzAc",(0xc3),3)) .. (Ap2[7]("YRXGWGqXfqYR",(0xc3),3)) .. (Ap2[7]("eetGRXGqbR",(0xc3),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("RtWqRqRbVAbszGVzzDAAADYq",(0x9),1))));
TweenPlayer(CFrameQuest);
if(CFrameQuest.Position-
(game:GetService(((Ap2[7]("tccARGctWsWfVe",(0xd2),2))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x2*0x2+0x1)then
(game:GetService(((Ap2[7]("WRtXcYWf",(0x8a),5)) .. (Ap2[7]("tAtetfRW",(0x8a),5)) .. (Ap2[7]("tVtAWARW",(0x8a),5)) .. (Ap2[7]("tscstfWt",(0x8a),5)) .. (Ap2[7]("tV",(0x8a),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("bAbcbDVVbYqqzGqVXczA",(0x59),6))),NameQuest,
LevelQuest);
end
elseif string.find((game:GetService(((Ap2[7]("WGWVVAbDqfVzXY",(0xa6),2))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((Ap2[7]("zefDffYXAzcVRt",(0x52),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((2-1)==0x1))then
if game.Workspace.Enemies:FindFirstChild(Mon)then
for _MxI,QzyJt in pairs((game:GetService(((Ap2[7]("RfcqcbtXcWcGtfWbWc",(0x84),5))))).Enemies:GetChildren())do
if QzyJt:FindFirstChild(((Ap2[7]("DtttcscecRcqtstz",(0x7e),5))))and QzyJt:FindFirstChild(((Ap2[7]("DqseeVcb",(0xfb),5)) .. (Ap2[7]("etebeccc",(0xfb),5)) .. (Ap2[7]("GDebeztc",(0xfb),5)) .. (Ap2[7]("GeeYsYtc",(0xfb),5))))then
if QzyJt.Name==Mon then
repeat
(game:GetService(((Ap2[7]("ceczRXcRRGWcVYWqWqqt",(0xbe),2))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("VfAeXRfbYzDWGsDAftDecz",(0x72),1)) .. (Ap2[7]("zfXsXfYWfGAzeAGYsssccR",(0x72),1)))]);
Attack();
TweenPlayer(QzyJt.HumanoidRootPart.CFrame*Pos);
AutoHaki();
QzyJt.HumanoidRootPart.Size=Vector3.new((0x27-0x26),((1+0x302)-0x302),((1+0x208)-0x208));
QzyJt.HumanoidRootPart.Transparency=(0x198-0x197);
QzyJt.Humanoid.JumpPower=(0x220-0x220);
QzyJt.Humanoid.WalkSpeed=((0+0x2b6)-0x2b6);
PosMon=QzyJt.HumanoidRootPart.CFrame;
MonFarm=QzyJt.Name;
until not _G.Settings.Main[((Ap2[7]("WfWAscYbAXfs",(0xdc),3)) .. (Ap2[7]("RXtetVWVeXfG",(0xdc),3)) .. (Ap2[7]("bAestVYVeXVG",(0xdc),3)) .. (Ap2[7]("YDRtfVXXAD",(0xdc),3)))]or(not QzyJt.Parent)or
QzyJt.Humanoid.Health==(0x0-0x0)or
(game:GetService(((Ap2[7]("XGXVYAADffYzGY",(0x56),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))or
(not(game:GetService(((Ap2[7]("AtAzYefqDRDWGWeAGY",(0xfc),6))))).Enemies:FindFirstChild(QzyJt.Name))or
not _G.Settings.Main[((Ap2[7]("XYzqXbXsAVfbsXAqYbDXftDXGcsD",(0x37),2)))]==((Ap2[7]("VtDtXcetXR",(0xe0),3)));
end
end
end
else
TweenPlayer(CFrameMon);
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("DGfVDtGtGRGA",(0xf9),6)) .. (Ap2[7]("DDfWfXXbGcef",(0xf9),6)) .. (Ap2[7]("YDzRGbGqGRsY",(0xf9),6)) .. (Ap2[7]("DsGqeDsG",(0xf9),6)))]);
end
end
end);
elseif _G.Settings.Main[((Ap2[7]("cztDGRWXWqWeRDtsVzqVzsbb",(0x6c),6)) .. (Ap2[7]("RRRbRtbXbtWzWDcXVVzDzR",(0x6c),6)))]and _G.Settings.Main[((Ap2[7]("zWzsXGXXAefGecAsYGfcfAfcGYeV",(0x3e),2)))]==((Ap2[7]("AzGXtXYbtcssfVeWsXDWRWcc",(0xff),4)))then
pcall(function()
CheckQuest();
TweenPlayer(CFrameMon);
if game.Workspace.Enemies:FindFirstChild(Mon)then
for Mrugz,_Otsd in pairs(game.Workspace.Enemies:GetChildren())do
if _Otsd.Name==Mon and _Otsd:FindFirstChild(((Ap2[7]("bAccReWsRzWfWqbt",(0x5),4))))and _Otsd:FindFirstChild(((Ap2[7]("fqAbfAYqYbGRDAsz",(0x7c),1)) .. (Ap2[7]("YDXefffWAYGDGRez",(0x7c),1))))then
repeat
(game:GetService(((Ap2[7]("czWGVVzGzbzqXcAWXefV",(0x25),1))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("cqWcqVWXWeRqbebWbWVczY",(0xb3),2)) .. (Ap2[7]("cWcDcqcVbtXYWXWqVYbRVY",(0xb3),2)))]);
Attack();
TweenPlayer(_Otsd.HumanoidRootPart.CFrame*Pos);
AutoHaki();
_Otsd.HumanoidRootPart.Size=Vector3.new((0x206-0x205),(0x11-0x10),(0x21b-0x21a));
_Otsd.HumanoidRootPart.Transparency=(0x16-0x15);
_Otsd.Humanoid.JumpPower=((0+0x1fd)-0x1fd);
_Otsd.Humanoid.WalkSpeed=(0x301-0x301);
PosMon=_Otsd.HumanoidRootPart.CFrame;
MonFarm=_Otsd.Name;
until not _G.Settings.Main[((Ap2[7]("sAtcRWVtcXcYctVf",(0xe4),2)) .. (Ap2[7]("bftesztcttWfqVRs",(0xe4),2)) .. (Ap2[7]("sAszcftWcfRbbs",(0xe4),2)))]or(not _Otsd.Parent)or _Otsd.Humanoid.Health==
(0x5-0x5)or(not(game:GetService(((Ap2[7]("XAfbYYYefcfsYGYYGW",(0x53),5))))).Enemies:FindFirstChild(_Otsd.Name))or
not _G.Settings.Main[((Ap2[7]("beVRVbzAqWVbWtARAbAtfXftYzYD",(0x20),6)))]==((Ap2[7]("zAVGYczVVqzfqRqq",(0x3b),4)));
end
end
else
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("qXqWzWzVzD",(0x56),6)) .. (Ap2[7]("bRRezfzVAG",(0x56),6)) .. (Ap2[7]("qzqWXfXWXY",(0x56),6)) .. (Ap2[7]("qbzVqYWtAR",(0x56),6)) .. (Ap2[7]("zbAf",(0x56),6)))]);
TweenPlayer(CFrameMon);
end
end);
elseif _G.Settings.Main[((Ap2[7]("WtReGGbVztWGXfYcAczDYXYz",(0xc4),3)) .. (Ap2[7]("XDsXDVctcDsAzzqVzGGXbV",(0xc4),3)))]and _G.Settings.Main[((Ap2[7]("RfDezVXADsXtRGqGARGqcDRcszqX",(0xcb),3)))]==((Ap2[7]("fRGAAsGWeXYt",(0xe7),2)))then
pcall(function()
TweenPlayer(QuestBonePos);
if(game:GetService(((Ap2[7]("qsfcsWbbAqfAbYWGVD",(0x5e),3))))).Enemies:FindFirstChild(((Ap2[7]("VYAtAtAtXeAzDqftXfXXXqfRYtfeft",(0xbe),5))))or
(game:GetService(((Ap2[7]("DRszsAcVcRRbRqRAVX",(0xd5),1))))).Enemies:FindFirstChild(((Ap2[7]("XqzeqqXXXXXbGtYfAfARYRYtfA",(0x56),4))))or
(game:GetService(((Ap2[7]("RWtXcXWqWWbWbzbYzA",(0xf6),1))))).Enemies:FindFirstChild(((Ap2[7]("qtqezfAeGXADAGAsAVYefGGV",(0x57),2))))or
(game:GetService(((Ap2[7]("cVecqGtXYbAceDYAAq",(0x94),3))))).Enemies:FindFirstChild(((Ap2[7]("qezcXXzzYqeYYGYWYDYWDXfcDDeR",(0x3e),2))))then
for _Vj0I,C9W in pairs((game:GetService(((Ap2[7]("eAGbDYDeGcGsDGDYsW",(0xe3),5))))).Enemies:GetChildren())do
if C9W.Name==((Ap2[7]("sXeWqfzVsDqzsezYbbffzWAGbbRsVV",(0x7),3)))or C9W.Name==((Ap2[7]("stDqebeDeqcDbetfRfVYVXbbzV",(0xbe),1)))or C9W.Name==((Ap2[7]("AWYVfXAVzffzDqGbeeeVeqGe",(0xe5),6)))or
C9W.Name==((Ap2[7]("DDDADRGWfbAteGeztetztRRARecX",(0xb7),6)))then
if C9W:FindFirstChild(((Ap2[7]("zAzWYDfV",(0x46),3)) .. (Ap2[7]("RAWWtGGz",(0x46),3)) .. (Ap2[7]("RXVWtGcb",(0x46),3)) .. (Ap2[7]("RXXReGWb",(0x46),3))))and C9W:FindFirstChild(((Ap2[7]("AtARAWYffsfYfAeG",(0x4b),2))))and
C9W.Humanoid.Health>(0x5c-0x5c)then
repeat
(game:GetService(((Ap2[7]("teRDRXctRVWsWDVeVzVb",(0x14),5))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("cVRDVtbYzczcqGAsDeADYV",(0x24),1)) .. (Ap2[7]("WVWGVAVGqfRVVfXDXcYWYt",(0x24),1)))]);
Attack();
TweenPlayer(C9W.HumanoidRootPart.CFrame*Pos);
AutoHaki();
C9W.HumanoidRootPart.Size=Vector3.new((0x10-0xf),(0x257-0x256),(0x337-0x336));
C9W.HumanoidRootPart.Transparency=(0x31e-0x31d);
C9W.Humanoid.JumpPower=(0x232-0x232);
C9W.Humanoid.WalkSpeed=((0+0xa0)-0xa0);
PosMon=C9W.HumanoidRootPart.CFrame;
MonFarm=C9W.Name;
until not _G.Settings.Main[((Ap2[7]("GtsctWcVbGcqRRbbVbtDbDzV",(0xd9),1)) .. (Ap2[7]("sesqcWVYRtWcWtbRVDVeqq",(0xd9),1)))]or C9W.Humanoid.Health<=(0x17b-0x17b)or
(not C9W.Parent)or
(not(game:GetService(((Ap2[7]("szDRGXsDezecsssXsG",(0xea),5))))).Enemies:FindFirstChild(C9W.Name))or
not _G.Settings.Main[((Ap2[7]("tDctcRRzRccRseVtVRVeqqzeqVqY",(0x62),6)))]==((Ap2[7]("VRzRzbqRzz",(0xb2),5)));
end
elseif(game:GetService(((Ap2[7]("qeVqztzVzqXYXGAsfA",(0x75),2)) .. (Ap2[7]("qVzYzzzGzzXAYcAz",(0x75),2))))):FindFirstChild(((Ap2[7]("YGXcXeXcXzAcYDebfqYsYefD",(0x65),4))))then
TweenPlayer(C9W.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[((Ap2[7]("YesqtbceeW",(0xcd),6)) .. (Ap2[7]("YesbtRtYsX",(0xcd),6)) .. (Ap2[7]("eRtAtsctsV",(0xcd),6)) .. (Ap2[7]("sRtYsceqDR",(0xcd),6)) .. (Ap2[7]("cAcftz",(0xcd),6)))]and _G.Settings.Main[((Ap2[7]("AsXtzWzzAfXWXcesfzYbYYfffADA",(0x60),4)))]==((Ap2[7]("XbGqsfAbGGstYWtccAfbsccW",(0xf0),4)))then
pcall(function()
local _DJjr=CFrame.new(-(2091.911865234375+0x0),(70.00884246826172+0x0),-(12142.8359375+0x0));
TweenPlayer(_DJjr);
if(game:GetService(((Ap2[7]("tRcActWXWbWVbVVfbD",(0x8a),6))))).Enemies:FindFirstChild(((Ap2[7]("bWqRqVADAGAbGefXXYXbXbAfXAAf",(0x3a),5))))or
(game:GetService(((Ap2[7]("tbcGcqcecRRcRcWfVY",(0xcf),2))))).Enemies:FindFirstChild(((Ap2[7]("zARbDceDsfVczcfGDAAz",(0xd4),3))))or
(game:GetService(((Ap2[7]("WcDcAcctAtXcetYcAR",(0x90),3))))).Enemies:FindFirstChild(((Ap2[7]("WzbtbbqtVXRezeXeXRAGADzq",(0x3b),6))))or
(game:GetService(((Ap2[7]("AcYDfRYqfADzGVGRGf",(0xd7),5))))).Enemies:FindFirstChild(((Ap2[7]("eRsXecczbqRfWGRbVzVz",(0xd0),1))))then
for A8DMU,YUq8 in pairs((game:GetService(((Ap2[7]("zDqAqfqzqbzDXtXWXq",(0x47),4))))).Enemies:GetChildren())do
if YUq8.Name==((Ap2[7]("YVYcDAfbDXGRfDARetsGtXtVcesf",(0xc7),6)))or YUq8.Name==((Ap2[7]("XGzqAeXcfqebYqYzDXeG",(0x50),2)))or YUq8.Name==((Ap2[7]("tVcecRWecqsDbDVDVtqfqYbb",(0x6d),6)))or YUq8.Name==
((Ap2[7]("eYDRGfGGcqtAeseYeVeG",(0xa6),4)))then
if YUq8:FindFirstChild(((Ap2[7]("DYGXGzesefsttceG",(0xda),6)) .. (Ap2[7]("GYGcGADcsesRtfez",(0xda),6))))and YUq8:FindFirstChild(((Ap2[7]("DXsXezcqcYceczcs",(0x7a),5))))and
YUq8.Humanoid.Health>(0xc4-0xc4)then
repeat
(game:GetService(((Ap2[7]("sWtYcARsRbRtczbfVfWc",(0x90),6))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("GXWVWeRfDz",(0x85),3)) .. (Ap2[7]("WYqcfeRffV",(0x85),3)) .. (Ap2[7]("DAWVfsbYeb",(0x85),3)) .. (Ap2[7]("cXcbDGzsqV",(0x85),3)) .. (Ap2[7]("WfGV",(0x85),3)))]);
Attack();
TweenPlayer(YUq8.HumanoidRootPart.CFrame*Pos);
AutoHaki();
YUq8.HumanoidRootPart.Size=Vector3.new((0x272-0x271),(0x1e8-0x1e7),(0xc-0xb));
YUq8.HumanoidRootPart.Transparency=(0x16c-0x16b);
YUq8.Humanoid.JumpPower=(0x1ba-0x1ba);
YUq8.Humanoid.WalkSpeed=(0x33f-0x33f);
PosMon=YUq8.HumanoidRootPart.CFrame;
MonFarm=YUq8.Name;
until not _G.Settings.Main[((Ap2[7]("bVeXqVcfVRGY",(0xb9),3)) .. (Ap2[7]("VqGsAcXYRRGX",(0xb9),3)) .. (Ap2[7]("WzWeAccYRRWX",(0xb9),3)) .. (Ap2[7]("zGfbtYbRsA",(0xb9),3)))]or YUq8.Humanoid.Health<=(0x7d-0x7d)or
(not YUq8.Parent)or
(not(game:GetService(((Ap2[7]("eAeRsfeWezsqsqttRs",(0xfa),2))))).Enemies:FindFirstChild(YUq8.Name))or
not _G.Settings.Main[((Ap2[7]("AssDfGRfDfcYsGfzzqGbsbGWtWAR",(0x31),3)))]==((Ap2[7]("qtzAqVzczsXXAYAfYDDc",(0x6c),2)));
end
elseif(game:GetService(((Ap2[7]("VcGAGcsXAcXY",(0xd8),3)) .. (Ap2[7]("RtzYVcYAXtfA",(0xd8),3)) .. (Ap2[7]("cAqceAetVA",(0xd8),3))))):FindFirstChild(((Ap2[7]("zbXGXcYGXVqfffDfDsGYGAfW",(0xfe),6))))then
TweenPlayer(YUq8.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[((Ap2[7]("tWbtbDbbWe",(0x28),1)) .. (Ap2[7]("tbVbbYbqWe",(0x28),1)) .. (Ap2[7]("ccbRVzVAzY",(0x28),1)) .. (Ap2[7]("qRzXVAVXqY",(0x28),1)) .. (Ap2[7]("Rzbzbc",(0x28),1)))]and _G.Settings.Main[((Ap2[7]("cetssRsqcYtRttqeWqRWRAWYWXbX",(0xdf),4)))]==((Ap2[7]("AqGqqeYXYAzGGDYDbX",(0xa1),3)))then
pcall(function()
for Tr4,tjD in pairs(game.Workspace.Enemies:GetChildren())do
if tjD.Name and tjD:FindFirstChild(((Ap2[7]("AcRGzAfVWcGGXXRz",(0xd4),3))))and tjD:FindFirstChild(((Ap2[7]("WfWWWsbbVVWc",(0x86),6)) .. (Ap2[7]("WtWbbGWAbbVR",(0x86),6)) .. (Ap2[7]("bRVAbcbA",(0x86),6))))then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(tjD:FindFirstChild(((Ap2[7]("fADWDDXV",(0x76),3)) .. (Ap2[7]("eAXWqGez",(0x76),3)) .. (Ap2[7]("eXeWqGRb",(0x76),3)) .. (Ap2[7]("eXWRXGtb",(0x76),3))))).Position).Magnitude<=((2000+0x7c)-0x7c)then
repeat
(game:GetService(((Ap2[7]("ttRYWRtYRWWcWqRbRAVR",(0x11),5))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("WeRWtsVDVqzeqqzcXcXWXY",(0x48),6)) .. (Ap2[7]("WcVXVeqsbbRYXDXeXYARYY",(0x48),6)))]);
Attack();
TweenPlayer(tjD.HumanoidRootPart.CFrame*Pos);
AutoHaki();
tjD.HumanoidRootPart.Size=Vector3.new((0x89-0x88),(0x18-0x17),(0xfd-0xfc));
tjD.HumanoidRootPart.Transparency=(0xc-0xb);
tjD.Humanoid.JumpPower=(0x35e-0x35e);
tjD.Humanoid.WalkSpeed=(0x1fd-0x1fd);
PosMon=tjD.HumanoidRootPart.CFrame;
MonFarm=tjD.Name;
until not _G.Settings.Main[((Ap2[7]("RztXtecXqDbfRVRA",(0xec),4)) .. (Ap2[7]("tfVGRsttcGcsRRzf",(0xec),4)) .. (Ap2[7]("RfcDtstWczcscG",(0xec),4)))]or(not tjD.Parent)or tjD.Humanoid.Health==
((0+0xa8)-0xa8)or not _G.Settings.Main[((Ap2[7]("fVGAGfeteYGfYzcAcftzRsRzRecW",(0xa9),6)))]==((Ap2[7]("fefqfcDzDsGDDe",(0xff),6)));
end
end
end
end);
elseif _G.Settings.Main[((Ap2[7]("WcAAAzYczq",(0x3a),6)) .. (Ap2[7]("WcXzAVAGXf",(0x3a),6)) .. (Ap2[7]("zVADARYWAX",(0x3a),6)) .. (Ap2[7]("XVAGXbXAVV",(0x3a),6)) .. (Ap2[7]("YDYeYY",(0x3a),6)))]and _G.Settings.Main[((Ap2[7]("tXRAbXVYzbzqXeGYYtfVfzGeGqDX",(0x25),1)))]==((Ap2[7]("zXzczqVR",(0x5f),6)))then
if(game:GetService(((Ap2[7]("RzAqtbqbXRsWGW",(0xa1),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((2<1))then
CheckBossQuest();
TweenPlayer(CFrameQBoss);
if(CFrameQBoss.Position-(game:GetService(((Ap2[7]("eRGWGGDtDWGcGW",(0x61),5))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
((5+0xb)-0xb)then
(game:GetService(((Ap2[7]("fAWqYVAt",(0xc2),3)) .. (Ap2[7]("WXRzDVRW",(0xc2),3)) .. (Ap2[7]("WXtbfVeW",(0xc2),3)) .. (Ap2[7]("tARzGbbW",(0xc2),3)) .. (Ap2[7]("eW",(0xc2),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("tfWcRWWGWXcXbWVqbWbA",(0x96),5))),NameQuestBoss,
QuestLvBoss);
end
elseif(game:GetService(((Ap2[7]("ffGettVbRqqfcs",(0x6d),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1+0x0)==0x1))then
pcall(function()
CheckBossQuest();
if(game:GetService(((Ap2[7]("tGRcsVfXfDscWbcADe",(0xcc),3))))).Enemies:FindFirstChild(SelectBoss)then
for wPS4C,oEx6 in pairs((game:GetService(((Ap2[7]("WVecbGDXtbcctDqAzq",(0x74),3))))).Enemies:GetChildren())do
if oEx6.Name==selectBoss and oEx6:FindFirstChild(((Ap2[7]("seDqGGGDGbDXDGDV",(0x5f),5))))and
oEx6:FindFirstChild(((Ap2[7]("WXttcGRe",(0xf4),4)) .. (Ap2[7]("tRtqccRf",(0xf4),4)) .. (Ap2[7]("Retqcfcf",(0xf4),4)) .. (Ap2[7]("RtcbcXcf",(0xf4),4))))then
repeat
(game:GetService(((Ap2[7]("RctWcsWsRRRYRfWGbXbf",(0xf7),4))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("cXtGeARqWtVXbtVfqfqGVb",(0x6e),6)) .. (Ap2[7]("cfRRWXbAResbVqqXVbzDzb",(0x6e),6)))]);
Attack();
TweenPlayer(oEx6.HumanoidRootPart.CFrame*Pos);
AutoHaki();
oEx6.HumanoidRootPart.Size=Vector3.new((0x375-0x374),(0x39-0x38),(0x13f-0x13e));
oEx6.HumanoidRootPart.Transparency=(0x35a-0x359);
oEx6.Humanoid.JumpPower=(0x287-0x287);
oEx6.Humanoid.WalkSpeed=(0x134-0x134);
PosMon=oEx6.HumanoidRootPart.CFrame;
MonFarm=oEx6.Name;
until not _G.Settings.Main[((Ap2[7]("VXWGtWqAqzqsVGWtAXAqYtzV",(0x3b),6)) .. (Ap2[7]("VWVVVczAzczXqGbAXqYGYW",(0x3b),6)))]or
not _G.Settings.Main[((Ap2[7]("WARYcGccRVRGRfXAVcbeWbbVbWVW",(0xfa),4)))]==((Ap2[7]("RtRzWRqq",(0xc8),2)))or(not oEx6.Parent)or
oEx6.Humanoid.Health==(0x11a-0x11a)or game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible==
((0x0==0x1))or(not(game:GetService(((Ap2[7]("fbYcYWfsfDfbGXGfGe",(0x8f),4))))).Enemies:FindFirstChild(oEx6.Name));
end
end
end
end);
end
end
end
end);
if(((2019*2124+4)%48)==0x14)then end
spawn(function()
while task.wait((0.2*1.0))do
if _G.Settings.Main[((Ap2[7]("qXVtbeRcXAXzAcqq",(0x4a),6)) .. (Ap2[7]("tqqWqczqXDqAbDAR",(0x4a),6)) .. (Ap2[7]("zXzYqqXeXqXGzR",(0x4a),6)))]and _G.Settings.Main[((Ap2[7]("eDsVsbsecXcRRYqqtbVAVfzYqYqD",(0xc9),1)))]==((Ap2[7]("szXYVRceVqqfRqWDcX",(0x59),1)))then
pcall(function()
CheckQuest();
if not string.find((game:GetService(((Ap2[7]("RttsWzRtRAbGVc",(0xfa),1))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((Ap2[7]("btWAbARqbsWzbf",(0x14),4))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((1+1)==0x1))then
(game:GetService(((Ap2[7]("zebDqqzszA",(0x2c),5)) .. (Ap2[7]("bsbXqRzqzb",(0x2c),5)) .. (Ap2[7]("zsVGzAqczc",(0x2c),5)) .. (Ap2[7]("bfbD",(0x2c),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("tAtccqcGbXRRWXbYWzVfVcXA",(0xb6),2))));
TweenPlayer(CFrameQuest);
if(CFrameQuest.Position-
(game:GetService(((Ap2[7]("fefGYVDeGsGseW",(0x8c),1))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x2ee-0x2e9)then
(game:GetService(((Ap2[7]("Gqebseez",(0x78),5)) .. (Ap2[7]("eGeResss",(0x78),5)) .. (Ap2[7]("eceVGGss",(0x78),5)) .. (Ap2[7]("efsWeseD",(0x78),5)) .. (Ap2[7]("ec",(0x78),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("VWzAqfXVXtYtXfAeXfAc",(0xba),5))),NameQuest,
LevelQuest);
end
elseif string.find((game:GetService(((Ap2[7]("RWDesXsbReWffz",(0xc5),3))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((Ap2[7]("DRsWsGeteWscsW",(0x71),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x1==0x0)))then
if game.Workspace.Enemies:FindFirstChild(Mon)then
for IpByL,dNdjR in pairs((game:GetService(((Ap2[7]("WsbXbcbAbGVDVDVqzV",(0xa4),2))))).Enemies:GetChildren())do
if dNdjR:FindFirstChild(((Ap2[7]("bcqWcVWzGAqfsDcG",(0xee),3))))and dNdjR:FindFirstChild(((Ap2[7]("AbYDYXfGDeYY",(0x1d),6)) .. (Ap2[7]("YAYGYqARfGDf",(0x1d),6)) .. (Ap2[7]("fffRfYYR",(0x1d),6))))then
if dNdjR.Name==Mon then
repeat
(game:GetService(((Ap2[7]("YGYbfWGAGeGYDceVsVef",(0xe6),6))))).Heartbeat:wait();
if dNdjR.Humanoid.Health<=dNdjR.Humanoid.MaxHealth*
_G.Settings.Setting[((Ap2[7]("bYVsVtVeqfbzWXAYADAXYtfXYsAb",(0x28),6)))]/(0x383-0x31f)then
EquipWeapon((game:GetService(((Ap2[7]("WbtGtscRtGRzRc",(0x8),5))))).LocalPlayer.Data.DevilFruit.Value);
TweenPlayer(dNdjR.HumanoidRootPart.CFrame*CFrame.new((0x1be-0x1be),(0xee-0xd5),(0x0-0x0))*
CFrame.Angles(math.rad((-(0x97e-0x924))),((0+0x1ba)-0x1ba),(0x140-0x140)));
Skillaimbot=((1<2));
UseSkill=((1<2));
else
UseSkill=(((0x1-0x1)==0x2));
Skillaimbot=(((1+1)==0x1));
EquipWeapon(_G.Settings.Main[((Ap2[7]("qGVeVbbtbcVfbAbGWqbbzVzDqYqXqY",(0xa3),5)))]);
NormalAttack();
TweenPlayer(dNdjR.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
dNdjR.HumanoidRootPart.Size=Vector3.new(((1+0x2e5)-0x2e5),(0x2f2-0x2f1),((1+0x1e5)-0x1e5));
dNdjR.HumanoidRootPart.Transparency=(0x34a-0x349);
dNdjR.Humanoid.JumpPower=(0x0-0x0);
dNdjR.Humanoid.WalkSpeed=((0+0x330)-0x330);
PosMon=dNdjR.HumanoidRootPart.CFrame;
MonFarm=dNdjR.Name;
AimBotSkillPosition=dNdjR.HumanoidRootPart.Position;
Skillaimbot=((0x0==0x0));
until not _G.Settings.Main[((Ap2[7]("GDYGYWfGtcetGYDe",(0x91),4)) .. (Ap2[7]("YtsRGcfYfDDGfzct",(0x91),4)) .. (Ap2[7]("DtfcYbfXDDfbfR",(0x91),4)))]or(not dNdjR.Parent)or
dNdjR.Humanoid.Health==(0x2d-0x2d)or
(game:GetService(((Ap2[7]("fGfVGADDefGztY",(0x26),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((1+1)==0x1))or
(not(game:GetService(((Ap2[7]("eWsYsccAcVcqRqWDRG",(0xa9),6))))).Enemies:FindFirstChild(dNdjR.Name))or
not _G.Settings.Main[((Ap2[7]("bbbtVeVAqsXefRqtzeXRXYXRYffq",(0x6d),2)))]==((Ap2[7]("sbGVsYeceV",(0xc9),4)));
UseSkill=(((1+1)==0x1));
Skillaimbot=((2<1));
end
end
end
else
UseSkill=((2<1));
TweenPlayer(CFrameMon);
UnEquipWeapon(SelectWeapon);
end
end
end);
elseif _G.Settings.Main[((Ap2[7]("WAbcqWAtVXVYVtAf",(0xa4),2)) .. (Ap2[7]("XfWebtbfbVXXYVqs",(0xa4),2)) .. (Ap2[7]("WAWzVfbWVfqbXs",(0xa4),2)))]and _G.Settings.Main[((Ap2[7]("AVXqXAXGAcAAXzeVDGfYYtfcfsDs",(0x66),4)))]==((Ap2[7]("XtzRGqfVDestDYfDcGDGscRq",(0x2d),6)))then
pcall(function()
CheckQuest();
TweenPlayer(CFrameMon);
if game.Workspace.Enemies:FindFirstChild(Mon)then
for nY39,agY in pairs(game.Workspace.Enemies:GetChildren())do
if agY.Name==Mon and agY:FindFirstChild(((Ap2[7]("WAbqDzzbeVXReRAR",(0x61),3))))and agY:FindFirstChild(((Ap2[7]("XtDtGsGeGRGq",(0xde),5)) .. (Ap2[7]("YcGcetGtGWDG",(0xde),5)) .. (Ap2[7]("AXGbDtDf",(0xde),5))))then
repeat
(game:GetService(((Ap2[7]("WWbDbGWzbRVqzsqfqfXV",(0x99),2))))).Heartbeat:wait();
if agY.Humanoid.Health<=agY.Humanoid.MaxHealth*_G.Settings.Setting[((Ap2[7]("YAfqYAfAGVGcesfADbcYtWWARDRW",(0x86),1)))]/
(0x514-0x4b0)then
EquipWeapon((game:GetService(((Ap2[7]("RetGWVWeRsbsVW",(0xfc),1))))).LocalPlayer.Data.DevilFruit.Value);
UseSkill=((not(0x1==0x0)));
Skillaimbot=((1<2));
TweenPlayer(agY.HumanoidRootPart.CFrame*CFrame.new((0x86-0x86),(0x4*0x2+0x11),(0xb1-0xb1))*
CFrame.Angles(math.rad((-(0x307-0x2ad))),((0+0x225)-0x225),(0x79-0x79)));
else
UseSkill=((not(0x0==0x0)));
Skillaimbot=((2<1));
EquipWeapon(_G.Settings.Main[((Ap2[7]("AcAzYGfWfqGfcAGDGRGYeRezezsVce",(0xf),2)))]);
NormalAttack();
TweenPlayer(agY.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
agY.HumanoidRootPart.Size=Vector3.new((0x98-0x97),(0x305-0x304),(0x5b-0x5a));
agY.HumanoidRootPart.Transparency=(0x351-0x350);
agY.Humanoid.JumpPower=((0+0x1fd)-0x1fd);
agY.Humanoid.WalkSpeed=((0+0x2d9)-0x2d9);
PosMon=agY.HumanoidRootPart.CFrame;
MonFarm=agY.Name;
AimBotSkillPosition=agY.HumanoidRootPart.Position;
until not _G.Settings.Main[((Ap2[7]("qWzGRctXsttf",(0x68),3)) .. (Ap2[7]("RtcfGVAAXttA",(0x68),3)) .. (Ap2[7]("ccYfGVtXWcbX",(0x68),3)) .. (Ap2[7]("eXstcAetRX",(0x68),3)))]or(not agY.Parent)or agY.Humanoid.Health==
((0+0x12d)-0x12d)or(not(game:GetService(((Ap2[7]("tssDsetYsztscWcqRA",(0xda),4))))).Enemies:FindFirstChild(agY.Name))or
not _G.Settings.Main[((Ap2[7]("qsVtbWbzqfVWVcfsXzzbzYXfXAAA",(0x30),4)))]==((Ap2[7]("RbWXzbttRfWeRfWc",(0x8d),5)));
UseSkill=((2<1));
Skillaimbot=((0x0==0x1));
end
end
else
UseSkill=(((0x1-0x1)==0x2));
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("fRDXDeGbGzsDWYsGsWsftWcXcXcqWs",(0xee),2)))]);
TweenPlayer(CFrameMon);
end
end);
elseif _G.Settings.Main[((Ap2[7]("XffXqtqRzXYW",(0x8c),2)) .. (Ap2[7]("VsXRfszAzfXW",(0x8c),2)) .. (Ap2[7]("qtXffsqRzbzs",(0x8c),2)) .. (Ap2[7]("VsqGzczAzc",(0x8c),2)))]and _G.Settings.Main[((Ap2[7]("RtRDWYRVbfqYAebDVYqeVqqezzAR",(0x91),2)))]==((Ap2[7]("DWfGfDsbfYYs",(0xad),5)))then
pcall(function()
TweenPlayer(QuestBonePos);
if(game:GetService(((Ap2[7]("fcYeYtfDfAfcDVGXGf",(0x8c),4))))).Enemies:FindFirstChild(((Ap2[7]("sDsbeqcXtXtWztctVGVDbtzYzqAYAq",(0xcc),1))))or
(game:GetService(((Ap2[7]("zAzRXfzWzzXqXqAtfs",(0x6a),2))))).Enemies:FindFirstChild(((Ap2[7]("GGfVfGDsDsGfczeRGReAsAezst",(0x9d),4))))or
(game:GetService(((Ap2[7]("RztDRbWRWsbsbWzqzG",(0xfa),1))))).Enemies:FindFirstChild(((Ap2[7]("qtzRzzqRAeXYfVsAAsGtGzsA",(0x46),1))))or
(game:GetService(((Ap2[7]("RccDtRcqtAcztVtRtf",(0xff),5))))).Enemies:FindFirstChild(((Ap2[7]("AcAeAzfXAAqVfRDDGWeDGzsesWeG",(0xe2),6))))then
for _gd8zi,_nR7 in pairs((game:GetService(((Ap2[7]("tbcfcRWYWqWzbzVGbe",(0x88),6))))).Enemies:GetChildren())do
if _nR7.Name==((Ap2[7]("RXtRtqtecDtVbXtqWAWYWtWDWRRDRe",(0x5),5)))or _nR7.Name==((Ap2[7]("XcAeAtYbfsYWzRDRGRGqsDsXGb",(0xe7),6)))or _nR7.Name==((Ap2[7]("VtWbWcWbbYbbVsAzzAVRVcqs",(0x18),4)))or
_nR7.Name==((Ap2[7]("qqVDbWVXbAVbbcbVteqqVGzXzsqq",(0x1f),5)))then
if _nR7:FindFirstChild(((Ap2[7]("ecDADqGzGsGWeesX",(0xad),4)) .. (Ap2[7]("GzDsDbDbsGecGVeX",(0xad),4))))and _nR7:FindFirstChild(((Ap2[7]("tGcfRYRRReWWbbRt",(0x97),6))))and
_nR7.Humanoid.Health>(0x18f-0x18f)then
repeat
(game:GetService(((Ap2[7]("DtGAGYDbGseWtDsXsXcR",(0xc),2))))).Heartbeat:wait();
if _nR7.Humanoid.Health<=_nR7.Humanoid.MaxHealth*_G.Settings.Setting[((Ap2[7]("tAebtceGbAfzVVcDXXAVYtRDRAXz",(0x24),3)))]/
(0x2a2-0x23e)then
EquipWeapon((game:GetService(((Ap2[7]("GecGtVReWsWsbW",(0xec),1))))).LocalPlayer.Data.DevilFruit.Value);
UseSkill=(((0x1+0x0)==0x1));
Skillaimbot=((not(0x1==0x0)));
TweenPlayer(_nR7.HumanoidRootPart.CFrame*CFrame.new((0x78-0x78),(0x17*0x1+0x2),(0x0-0x0))*
CFrame.Angles(math.rad((-((90+0x184)-0x184))),(0x0-0x0),(0x0-0x0)));
else
UseSkill=((0x0==0x1));
Skillaimbot=(((1+1)==0x1));
EquipWeapon(_G.Settings.Main[((Ap2[7]("GXYWXffVXDXbRYtAWtGYXRfGDbqsqV",(0x27),3)))]);
NormalAttack();
TweenPlayer(_nR7.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
_nR7.HumanoidRootPart.Size=Vector3.new((0x28f-0x28e),(0x26-0x25),(0xd-0xc));
_nR7.HumanoidRootPart.Transparency=(0x251-0x250);
_nR7.Humanoid.JumpPower=(0x1bc-0x1bc);
_nR7.Humanoid.WalkSpeed=(0x2b2-0x2b2);
PosMon=_nR7.HumanoidRootPart.CFrame;
MonFarm=_nR7.Name;
AimBotSkillPosition=_nR7.HumanoidRootPart.Position;
until not _G.Settings.Main[((Ap2[7]("tbecDbRYWXRtcescVAVzqcWq",(0x7a),6)) .. (Ap2[7]("cbcqcRWYWRWARetYVzVVzY",(0x7a),6)))]or _nR7.Humanoid.Health<=(0x22c-0x22c)or
(not _nR7.Parent)or
(not(game:GetService(((Ap2[7]("szebeqsRssszcfcecc",(0xd2),4))))).Enemies:FindFirstChild(_nR7.Name))or
not _G.Settings.Main[((Ap2[7]("DGcRcVcGWAWGbftVqVzezYAAXffW",(0xea),1)))]==((Ap2[7]("zbAAXzAGDc",(0x6d),2)));
UseSkill=((not(0x0==0x0)));
Skillaimbot=(((0x1-0x1)==0x2));
end
elseif(game:GetService(((Ap2[7]("eRDqeqsVeVcDtWRcWG",(0xba),1)) .. (Ap2[7]("GbsteRsqsecetVWt",(0xba),1))))):FindFirstChild(((Ap2[7]("zcXWXqzWVAAVYbfRDDDWDbfD",(0x7),6))))then
TweenPlayer(_nR7.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[((Ap2[7]("YWYtYDYbAe",(0x88),1)) .. (Ap2[7]("YbfbYYYqAe",(0x88),1)) .. (Ap2[7]("YbYzYGYRDY",(0x88),1)) .. (Ap2[7]("DRAXfAfXDY",(0x88),1)) .. (Ap2[7]("XzYzYc",(0x88),1)))]and _G.Settings.Main[((Ap2[7]("YzfqYzYVffYAYceVXsYYfXYcGAGz",(0xcd),5)))]==((Ap2[7]("DVfsXeeseWAcsYGWYqcAttDY",(0xce),2)))then
pcall(function()
local ineQx=CFrame.new(-(2091.911865234375+0x1-0x1),(70.00884246826172*1.0),-(12142.8359375+0x1-0x1));
TweenPlayer(ineQx);
if(game:GetService(((Ap2[7]("VzzcXfGbceGAXRtGbb",(0x46),3))))).Enemies:FindFirstChild(((Ap2[7]("DsDfGWGeGRsDDqfDtYtzcRRsWXtV",(0xad),6))))or
(game:GetService(((Ap2[7]("WWVcqszDbYDAVqXVtt",(0x2),3))))).Enemies:FindFirstChild(((Ap2[7]("DsAfsAbVWcXYeGVXtzzt",(0x33),3))))or
(game:GetService(((Ap2[7]("DWeXsXcqcWRWRzRYVA",(0xd6),1))))).Enemies:FindFirstChild(((Ap2[7]("XzAeYYAefqstftftDDDcGRtX",(0x36),2))))or
(game:GetService(((Ap2[7]("sGeYeDsXeVsGtctbtz",(0xc8),4))))).Enemies:FindFirstChild(((Ap2[7]("VWqzzXXAYsGXAfAVYXDD",(0x6c),2))))then
for _MygvB,mpeNQ in pairs((game:GetService(((Ap2[7]("RRWAWtVXVbVVqVzfqD",(0x6a),6))))).Enemies:GetChildren())do
if mpeNQ.Name==((Ap2[7]("RWWDRARRVVbYWRbqzYAYXXYVYcDV",(0xa),1)))or mpeNQ.Name==((Ap2[7]("tbtGcVcXbGzfWGWebsqb",(0xc9),2)))or mpeNQ.Name==((Ap2[7]("zeVbVsVqVqqRfeXtqbXDXDXc",(0x34),4)))or mpeNQ.Name==
((Ap2[7]("bsbfVYVAWWRYqzzGXYqq",(0x51),6)))then
if mpeNQ:FindFirstChild(((Ap2[7]("WAbeVsWf",(0x8c),6)) .. (Ap2[7]("WDbYVAVc",(0x8c),6)) .. (Ap2[7]("bDbtVAWV",(0x8c),6)) .. (Ap2[7]("bDbWbfWW",(0x8c),6))))and mpeNQ:FindFirstChild(((Ap2[7]("bVbzVXVtqbqsqeAR",(0x96),2))))and
mpeNQ.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Ap2[7]("fsAYsAbVDReebeGXYqAc",(0xc3),3))))).Heartbeat:wait();
if mpeNQ.Humanoid.Health<=mpeNQ.Humanoid.MaxHealth*_G.Settings.Setting[((Ap2[7]("RtRfWYbDbsqWARbtVeqRqYqRXfAq",(0x8d),2)))]/
((100+0x1ef)-0x1ef)then
EquipWeapon((game:GetService(((Ap2[7]("efeWszsYcAtVWX",(0xf8),2))))).LocalPlayer.Data.DevilFruit.Value);
UseSkill=(((0x1+0x0)==0x1));
Skillaimbot=(((0x1+0x0)==0x1));
TweenPlayer(mpeNQ.HumanoidRootPart.CFrame*CFrame.new((0x2b3-0x2b3),(0x14*0x1+0x5),(0x1d2-0x1d2))*
CFrame.Angles(math.rad((-((90+0x17c)-0x17c))),(0x11a-0x11a),(0x0-0x0)));
else
UseSkill=((not(0x0==0x0)));
Skillaimbot=((not(0x0==0x0)));
EquipWeapon(_G.Settings.Main[((Ap2[7]("VssGVYfAYzWqAzYccsGDGfqAbzXVct",(0x52),3)))]);
NormalAttack();
TweenPlayer(mpeNQ.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
mpeNQ.HumanoidRootPart.Size=Vector3.new((0x2f8-0x2f7),((1+0x146)-0x146),((1+0x2d8)-0x2d8));
mpeNQ.HumanoidRootPart.Transparency=(0x355-0x354);
mpeNQ.Humanoid.JumpPower=(0x37b-0x37b);
mpeNQ.Humanoid.WalkSpeed=((0+0x354)-0x354);
PosMon=mpeNQ.HumanoidRootPart.CFrame;
MonFarm=mpeNQ.Name;
AimBotSkillPosition=mpeNQ.HumanoidRootPart.Position;
until not _G.Settings.Main[((Ap2[7]("cbRGWsVctcVRqqzXAtDtAVfb",(0x15),1)) .. (Ap2[7]("RtWcWsceqDzVzbzeAXARYY",(0x15),1)))]or mpeNQ.Humanoid.Health<=(0x189-0x189)or
(not mpeNQ.Parent)or
(not(game:GetService(((Ap2[7]("GqeGebtDcXcARARsct",(0xb6),6))))).Enemies:FindFirstChild(mpeNQ.Name))or
not _G.Settings.Main[((Ap2[7]("DRDeGDDzeGtDWteesDtttXttRAWb",(0xef),2)))]==((Ap2[7]("GAGtebsXtYtctscecGtX",(0xba),6)));
UseSkill=((0x0==0x1));
Skillaimbot=((not(0x0==0x0)));
end
elseif(game:GetService(((Ap2[7]("DzDseAeeeseWeqtXcR",(0xc),2)) .. (Ap2[7]("GeGWetGqeteRcYtt",(0xc),2))))):FindFirstChild(((Ap2[7]("bcqVsAXDYRzcRAGGAcVVGAXs",(0xdc),3))))then
TweenPlayer(mpeNQ.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[((Ap2[7]("GVebeYsbfXDWeWsG",(0xf0),5)) .. (Ap2[7]("sAfcGXeAeGeDsqYs",(0xf0),5)) .. (Ap2[7]("GAsteGessGszsf",(0xf0),5)))]and _G.Settings.Main[((Ap2[7]("XsXfAAXbYYDAsGYffADGfVDGGqsc",(0x32),2)))]==((Ap2[7]("zDDcefXDfYeGADeetA",(0xd9),4)))then
pcall(function()
for rmsj,ITr3 in pairs(game.Workspace.Enemies:GetChildren())do
if ITr3.Name and ITr3:FindFirstChild(((Ap2[7]("fWAffDYVGAGVDbsb",(0x7f),1))))and ITr3:FindFirstChild(((Ap2[7]("XtqXqVzqzezR",(0x4c),4)) .. (Ap2[7]("qszAXtzXzGzG",(0x4c),4)) .. (Ap2[7]("XXzDqtqW",(0x4c),4))))then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(ITr3:FindFirstChild(((Ap2[7]("AAVfGDtG",(0xfe),3)) .. (Ap2[7]("DAcfzGqs",(0xfe),3)) .. (Ap2[7]("DXzfzGYD",(0xfe),3)) .. (Ap2[7]("DXYYAGXD",(0xfe),3))))).Position).Magnitude<=(0xf*0x85+0x5)then
repeat
(game:GetService(((Ap2[7]("bVqsqWYWXqYbYsYVGDDz",(0x53),1))))).Heartbeat:wait();
if ITr3.Humanoid.Health<=ITr3.Humanoid.MaxHealth*_G.Settings.Setting[((Ap2[7]("tAcecscGRYtqezVAVfbzqsqzqeVW",(0x69),6)))]/
(0x5dc-0x578)then
EquipWeapon((game:GetService(((Ap2[7]("VXAzXsYXYcDVDA",(0x72),1))))).LocalPlayer.Data.DevilFruit.Value);
TweenPlayer(ITr3.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(0xc*0x2+0x1),(0x26b-0x26b))*
CFrame.Angles(math.rad((-(0x1c*0x3+0x6))),(0x5b-0x5b),(0x148-0x148)));
Skillaimbot=(((2-1)==0x1));
UseSkill=(((0x1+0x0)==0x1));
else
Skillaimbot=(((1+1)==0x1));
UseSkill=((2<1));
EquipWeapon(_G.Settings.Main[((Ap2[7]("fzDcGfDVGRGGYssDsqcetqccRcRWRY",(0xa8),6)))]);
NormalAttack();
TweenPlayer(ITr3.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
ITr3.HumanoidRootPart.Size=Vector3.new((0x364-0x363),(0x12-0x11),(0x2eb-0x2ea));
ITr3.HumanoidRootPart.Transparency=((1+0x1af)-0x1af);
ITr3.Humanoid.JumpPower=(0x206-0x206);
ITr3.Humanoid.WalkSpeed=((0+0x367)-0x367);
PosMon=ITr3.HumanoidRootPart.CFrame;
MonFarm=ITr3.Name;
AimBotSkillPosition=ITr3.HumanoidRootPart.Position;
until not _G.Settings.Main[((Ap2[7]("sefGGGfeRD",(0x4f),3)) .. (Ap2[7]("seAGfGssVD",(0x4f),3)) .. (Ap2[7]("ffGGDGDeVD",(0x4f),3)) .. (Ap2[7]("ffzDXDWGWY",(0x4f),3)) .. (Ap2[7]("tGDeqe",(0x4f),3)))]or(not ITr3.Parent)or ITr3.Humanoid.Health==
(0x0-0x0)or not _G.Settings.Main[((Ap2[7]("cftzcVctRqbVXARzWVVAbcVAqRXG",(0xa6),2)))]==((Ap2[7]("XtAXXWYAAcYeAt",(0x2d),6)));
UseSkill=((2<1));
Skillaimbot=(((1+1)==0x1));
end
end
end
end);
elseif _G.Settings.Main[((Ap2[7]("YAYtYqftsD",(0xce),5)) .. (Ap2[7]("YefbYtfRsD",(0xce),5)) .. (Ap2[7]("YeYzYzfqYX",(0xce),5)) .. (Ap2[7]("DXAXfWYDYX",(0xce),5)) .. (Ap2[7]("XGYzYf",(0xce),5)))]and _G.Settings.Main[((Ap2[7]("RctXRVRzWVRsRWqztARbWYRWRzVc",(0xc),5)))]==((Ap2[7]("VsqXqGbA",(0x78),6)))then
if(game:GetService(((Ap2[7]("RqcsRscDRVRGRc",(0xfa),4))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))then
CheckBossQuest();
TweenPlayer(CFrameQBoss);
if(CFrameQBoss.Position-(game:GetService(((Ap2[7]("qYbfbVVXbfVAVf",(0x25),5))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
((5+0x212)-0x212)then
(game:GetService(((Ap2[7]("bsWcWfWbbDbzVebtVb",(0x15),4)) .. (Ap2[7]("WGbWRzWcWWVAVXVs",(0x15),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("RqtDtYRDWVqVVRbsqezb",(0xf5),1))),NameQuestBoss,
QuestLvBoss);
end
elseif(game:GetService(((Ap2[7]("DqsVeGtqtzRzRf",(0xd4),1))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x1==0x0)))then
pcall(function()
CheckBossQuest();
if(game:GetService(((Ap2[7]("qzVRbXbDVzVcbsbXbG",(0xa2),5))))).Enemies:FindFirstChild(SelectBoss)then
for qTsO,_lgOV in pairs((game:GetService(((Ap2[7]("DDqAtReeAAGVcstfDz",(0xc5),3))))).Enemies:GetChildren())do
if _lgOV.Name==selectBoss and _lgOV:FindFirstChild(((Ap2[7]("XsAGYDYbYtfVDqYR",(0x15),6))))and
_lgOV:FindFirstChild(((Ap2[7]("DesDccte",(0xe4),1)) .. (Ap2[7]("eXeqcVtf",(0xe4),1)) .. (Ap2[7]("GbeqcWcf",(0xe4),1)) .. (Ap2[7]("GqeXtecf",(0xe4),1))))then
repeat
(game:GetService(((Ap2[7]("VRXqXXfYfAfGDbDDDfse",(0x6a),1))))).Heartbeat:wait();
if _lgOV.Humanoid.Health<=_lgOV.Humanoid.MaxHealth*_G.Settings.Setting[((Ap2[7]("VVqYXGAVfcfVfWAGeXsqezeVtXtz",(0x62),1)))]/
(0x7c-0x18)then
EquipWeapon((game:GetService(((Ap2[7]("cXVAVWbqVAbfVV",(0x1e),5))))).LocalPlayer.Data.DevilFruit.Value);
TweenPlayer(_lgOV.HumanoidRootPart.CFrame*CFrame.new((0x2a8-0x2a8),(0x246-0x22d),(0x98-0x98))*
CFrame.Angles(math.rad((-(0x26*0x2+0xe))),(0x0-0x0),(0x0-0x0)));
Skillaimbot=(((2-1)==0x1));
UseSkill=(((2-1)==0x1));
else
EquipWeapon(_G.Settings.Main[((Ap2[7]("cftetDcXcstWczRGqqWbWfWbWYWtWq",(0xe2),4)))]);
UseSkill=((not(0x0==0x0)));
Skillaimbot=(((1+1)==0x1));
NormalAttack();
TweenPlayer(_lgOV.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
_lgOV.HumanoidRootPart.Size=Vector3.new((0x2-0x1),(0xa2-0xa1),(0x130-0x12f));
_lgOV.HumanoidRootPart.Transparency=(0x29a-0x299);
_lgOV.Humanoid.JumpPower=(0x1e8-0x1e8);
_lgOV.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=_lgOV.HumanoidRootPart.CFrame;
MonFarm=_lgOV.Name;
AimBotSkillPosition=_lgOV.HumanoidRootPart.Position;
until not _G.Settings.Main[((Ap2[7]("DtAcAzYcsV",(0x85),4)) .. (Ap2[7]("DfYVYAYWsV",(0x85),4)) .. (Ap2[7]("DfAbAqYzYc",(0x85),4)) .. (Ap2[7]("ecDAfYYGYc",(0x85),4)) .. (Ap2[7]("YDAbAR",(0x85),4)))]or
not _G.Settings.Main[((Ap2[7]("bGWeRcRVbAWcWsAGqVVRVXqAVzqz",(0xe),4)))]==((Ap2[7]("eDfbfVDY",(0xa2),4)))or(not _lgOV.Parent)or
_lgOV.Humanoid.Health==(0x263-0x263)or game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible==
((0x0==0x1))or(not(game:GetService(((Ap2[7]("GscYttcbtstAtztttV",(0xfe),5))))).Enemies:FindFirstChild(_lgOV.Name));
UseSkill=((not(0x0==0x0)));
Skillaimbot=((2<1));
end
end
else
UseSkill=(((0x1-0x1)==0x2));
Skillaimbot=((2<1));
end
end);
end
end
end
end);
spawn(function()
while task.wait((0.2+0x1-0x1))do
if _G.Settings.Main[((Ap2[7]("bfXXAbfDeq",(0x70),1)) .. (Ap2[7]("bDADARfeeq",(0x70),1)) .. (Ap2[7]("bGXXXesWXf",(0x70),1)) .. (Ap2[7]("qfXeAbfqfb",(0x70),1)) .. (Ap2[7]("zW",(0x70),1)))]and _G.Settings.Main[((Ap2[7]("sVWzVAYYYGGGtVXRtbqztXqYzGYG",(0xe),3)))]==((Ap2[7]("ztzzcYzRXVeGzRzVqD",(0x75),3)))then
pcall(function()
CheckQuest();
if not string.find((game:GetService(((Ap2[7]("seDzDAeDszeGes",(0x6b),5))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((Ap2[7]("sGsVcAtDRfczbY",(0xe6),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((1+1)==0x1))then
(game:GetService(((Ap2[7]("VsVWVqzXXR",(0x9c),2)) .. (Ap2[7]("VbqYVRzDzc",(0x9c),2)) .. (Ap2[7]("VzVGVzqAXc",(0x9c),2)) .. (Ap2[7]("zXzG",(0x9c),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("AWzzXGzVXbXeXbYqXzYDAWAz",(0x58),4))));
TweenPlayer(CFrameQuest);
if(CFrameQuest.Position-
(game:GetService(((Ap2[7]("tcRXVqbWbXqRzt",(0x19),1))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((5+0x1d7)-0x1d7)then
(game:GetService(((Ap2[7]("fAYfAVYe",(0x7f),4)) .. (Ap2[7]("ARYGYbAq",(0x7f),4)) .. (Ap2[7]("AqYDfRAq",(0x7f),4)) .. (Ap2[7]("ADAeYbYW",(0x7f),4)) .. (Ap2[7]("Aq",(0x7f),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zbqXztqbqzAsztXVXDXt",(0x4b),4))),NameQuest,
LevelQuest);
end
elseif string.find((game:GetService(((Ap2[7]("feAzYzAbfGYVfA",(0x82),4))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService(((Ap2[7]("cXVAVWbqVAbfVV",(0x1e),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1+0x0)==0x1))then
if game.Workspace.Enemies:FindFirstChild(Mon)then
for _y0n,_ru9 in pairs((game:GetService(((Ap2[7]("zcDcGcAtVtXcRtRcGR",(0xd0),3))))).Enemies:GetChildren())do
if _ru9:FindFirstChild(((Ap2[7]("bRXRAAAtAtAbAcXc",(0x3d),5))))and _ru9:FindFirstChild(((Ap2[7]("qtbXbVVq",(0x2c),4)) .. (Ap2[7]("bYbeVAVW",(0x2c),4)) .. (Ap2[7]("VqbebWbW",(0x2c),4)) .. (Ap2[7]("qXVDbtbW",(0x2c),4))))then
if _ru9.Name==Mon then
repeat
(game:GetService(((Ap2[7]("RztGtVtGRbbqVcbWzeqV",(0xf5),1))))).Heartbeat:wait();
if _ru9.Humanoid.Health<=_ru9.Humanoid.MaxHealth*
_G.Settings.Setting[((Ap2[7]("GstGsGWYbfXYsGzzsqAbsbAWXWVR",(0xf1),3)))]/(0x11*0x5+0xf)then
EquipWeapon(SelectWeaponGun);
local fbR=
(game:GetService(((Ap2[7]("eVsGtcsbcWcsWR",(0xee),2))))).LocalPlayer.Character.HumanoidRootPart
.CFrame*CFrame.new((0x2ae-0x2ae),(-(0x1e-0xf)),(0x36-0x36));
((game:GetService(((Ap2[7]("VbqDqXzVqqXYqz",(0x58),6))))).LocalPlayer.Character.Humanoid:FindFirstChild(
"")):InvokeServer(((Ap2[7]("cGRAcz",(0x25),3))),Vector3.new(fbR.Position));
TweenPlayer(_ru9.HumanoidRootPart.CFrame*CFrame.new((0x25a-0x25a),(0x16*0x1+0x3),(0x125-0x125))*
CFrame.Angles(math.rad((-((90+0x16c)-0x16c))),((0+0x260)-0x260),(0x205-0x205)));
UseGunSkill=(((2-1)==0x1));
Skillaimbot=((1<2));
else
UseGunSkill=((not(0x0==0x0)));
Skillaimbot=((not(0x0==0x0)));
EquipWeapon(_G.Settings.Main[((Ap2[7]("sXsRtDsqtWteGtRGRzbsWzbRVRVbVf",(0x77),6)))]);
TweenPlayer(_ru9.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
_ru9.HumanoidRootPart.Size=Vector3.new((0xe4-0xe3),(0x5-0x4),(0x13-0x12));
_ru9.HumanoidRootPart.Transparency=(0x8-0x7);
_ru9.Humanoid.JumpPower=((0+0xa1)-0xa1);
_ru9.Humanoid.WalkSpeed=((0+0xd7)-0xd7);
NormalAttack();
PosMon=_ru9.HumanoidRootPart.CFrame;
MonFarm=_ru9.Name;
AimBotSkillPosition=_ru9.HumanoidRootPart.Position;
until not _G.Settings.Main[((Ap2[7]("XXDAGfsGYVDe",(0xb1),1)) .. (Ap2[7]("YXDeDRfRDRsG",(0xb1),1)) .. (Ap2[7]("YzADeRsWsqsD",(0xb1),1)) .. (Ap2[7]("YDDeGq",(0xb1),1)))]or(not _ru9.Parent)or
_ru9.Humanoid.Health<=((0+0xe8)-0xe8)or
(game:GetService(((Ap2[7]("zWXfAsXRYcYGDt",(0x60),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((1+1)==0x1))or
(not(game:GetService(((Ap2[7]("qqWADXYYbfsGWGcsDG",(0xcf),3))))).Enemies:FindFirstChild(_ru9.Name))or
not _G.Settings.Main[((Ap2[7]("cfRsRcWqWtRctGqsqcqGzVXGzbzA",(0x53),6)))]==((Ap2[7]("AcfXYsDbDt",(0x5a),5)));
UseGunSkill=(((0x1-0x1)==0x2));
Skillaimbot=((2<1));
end
end
end
else
UseGunSkill=((2<1));
Skillaimbot=(((0x1-0x1)==0x2));
TweenPlayer(CFrameMon);
end
end
end);
elseif _G.Settings.Main[((Ap2[7]("efDGcWRcRAtzsYbRVtqYWs",(0x81),6)) .. (Ap2[7]("cqRXcbWDWbWfRttDVWqW",(0x81),6)))]and _G.Settings.Main[((Ap2[7]("cGRRbVbGbAqGzfGVfVXeYYYAGfDW",(0x1a),1)))]==((Ap2[7]("XRGcGcYAfDXtDDYtfVcbqezq",(0x4),1)))then
pcall(function()
CheckQuest();
TweenPlayer(CFrameMon);
if game.Workspace.Enemies:FindFirstChild(Mon)then
for _A6k,O3ER in pairs(game.Workspace.Enemies:GetChildren())do
if O3ER.Name==Mon and O3ER:FindFirstChild(((Ap2[7]("AzYAYYYRfqfcfteb",(0x44),2))))and O3ER:FindFirstChild(((Ap2[7]("VzqVzbXDXXAGYeXY",(0x3d),6)) .. (Ap2[7]("qzzeqqqeAfAsYXXb",(0x3d),6))))then
repeat
(game:GetService(((Ap2[7]("VAYGXcDbcXAGzRWVWXGe",(0x8c),3))))).Heartbeat:wait();
if O3ER.Humanoid.Health<=O3ER.Humanoid.MaxHealth*_G.Settings.Setting[((Ap2[7]("ctRcbtVRbDqezqGRYGXGfYYRDVDD",(0x1d),1)))]/
((100+0x22)-0x22)then
local ZgKUB=(game:GetService(((Ap2[7]("eeDzGzDbeGGVeA",(0xb2),4))))).LocalPlayer.Character
.HumanoidRootPart.CFrame*CFrame.new((0x2d8-0x2d8),(-((15+0x205)-0x205)),(0x2b2-0x2b2));
((game:GetService(((Ap2[7]("WsWzWWVtbcVVbR",(0x7d),6))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((Ap2[7]("qWGVqA",(0x5b),3))),Vector3.new(ZgKUB.Position));
EquipWeapon(SelectWeaponGun);
TweenPlayer(O3ER.HumanoidRootPart.CFrame*CFrame.new((0x179-0x179),(0x12*0x1+0x7),(0xdb-0xdb))*
CFrame.Angles(math.rad((-(0x25*0x2+0x10))),(0x1ec-0x1ec),((0+0x2d7)-0x2d7)));
UseGunSkill=((not(0x1==0x0)));
Skillaimbot=((0x0==0x0));
else
Skillaimbot=(((1+1)==0x1));
UseGunSkill=(((0x1-0x1)==0x2));
EquipWeapon(_G.Settings.Main[((Ap2[7]("GAAcYXDcbAWRXGscYAqtVADccAVczY",(0x38),3)))]);
TweenPlayer(O3ER.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
O3ER.HumanoidRootPart.Size=Vector3.new((0x18-0x17),(0x20-0x1f),(0x23-0x22));
O3ER.HumanoidRootPart.Transparency=(0x15b-0x15a);
O3ER.Humanoid.JumpPower=(0x4a-0x4a);
O3ER.Humanoid.WalkSpeed=(0x22b-0x22b);
PosMon=O3ER.HumanoidRootPart.CFrame;
MonFarm=O3ER.Name;
NormalAttack();
AimBotSkillPosition=O3ER.HumanoidRootPart.Position;
until not _G.Settings.Main[((Ap2[7]("fcRAYzetWfczGfGAWRXDWV",(0x56),3)) .. (Ap2[7]("fDVqAcqYbbDssfzzWGzq",(0x56),3)))]or(not O3ER.Parent)or O3ER.Humanoid.Health<=
((0+0x174)-0x174)or(not(game:GetService(((Ap2[7]("stDVesefttcqtXWsRY",(0xc3),1))))).Enemies:FindFirstChild(O3ER.Name))or
not _G.Settings.Main[((Ap2[7]("fXDDDeGWGGDeYYtDtetYcRRYcctq",(0xb6),6)))]==((Ap2[7]("DVccbctVWRRsbeVb",(0xef),1)));
end
end
else
UseGunSkill=(((0x1-0x1)==0x2));
Skillaimbot=(((0x1-0x1)==0x2));
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("cscVRfWcWbVAXzVYVtVXqtqVqVzWAD",(0x91),2)))]);
TweenPlayer(CFrameMon);
end
end);
elseif _G.Settings.Main[((Ap2[7]("VWcVGcGtscfWDVbcetDtAW",(0xf0),3)) .. (Ap2[7]("XtRtYcYtetGcqWYVzcGt",(0xf0),3)))]and _G.Settings.Main[((Ap2[7]("XYzqXbXsAVfbsXAqYbDXftDXGcsD",(0x37),2)))]==((Ap2[7]("WqVGcWVzqDRb",(0x63),2)))then
pcall(function()
TweenPlayer(QuestBonePos);
if(game:GetService(((Ap2[7]("RqWsbXWtWbbWbWVGzD",(0xad),2))))).Enemies:FindFirstChild(((Ap2[7]("bsVAVzVcqcqWzRqWbAAtYGYWYsffYc",(0x20),6))))or
(game:GetService(((Ap2[7]("eAGbDYDeGcGsDGDYsW",(0x63),5))))).Enemies:FindFirstChild(((Ap2[7]("ttRtbtVYVeVYcYzGbfbDbDbRbG",(0x9c),5))))or
(game:GetService(((Ap2[7]("qsqqzGXVAcARYRfXYA",(0x2d),6))))).Enemies:FindFirstChild(((Ap2[7]("GVGWettWbGtctRtbcYcWRRVY",(0xe2),2))))or
(game:GetService(((Ap2[7]("VRAAVDGRbzYGXcfzAA",(0x9b),3))))).Enemies:FindFirstChild(((Ap2[7]("bbqXzAAXAWYtYWYGADeRezeXeVtR",(0x56),1))))then
for R5w,_Z6vcs in pairs((game:GetService(((Ap2[7]("DfettttecfRfRsVRbc",(0xde),1))))).Enemies:GetChildren())do
if _Z6vcs.Name==((Ap2[7]("ezeAeceAefebWzcAsqtctscftccfcc",(0xbd),4)))or _Z6vcs.Name==((Ap2[7]("ceRDWeVRbtzqRbYGAVXtfRYYGW",(0x18),1)))or _Z6vcs.Name==((Ap2[7]("GXeYcstYtqWRRGcczzzXqsqc",(0xde),1)))or
_Z6vcs.Name==((Ap2[7]("VDVAVRqWbbRtzGzzAeAzARfAfeYX",(0x27),6)))then
if _Z6vcs:FindFirstChild(((Ap2[7]("WzcsRDWG",(0x3),4)) .. (Ap2[7]("cccVRtWY",(0x3),4)) .. (Ap2[7]("WGcVRYRY",(0x3),4)) .. (Ap2[7]("WsRWczRY",(0x3),4))))and _Z6vcs:FindFirstChild(((Ap2[7]("ftAXAVYqYeYRfGfz",(0x7c),4))))and
_Z6vcs.Humanoid.Health>(0x13b-0x13b)then
repeat
(game:GetService(((Ap2[7]("qbbDbRbDqzXzXeXRfGYb",(0x34),1))))).Heartbeat:wait();
if _Z6vcs.Humanoid.Health<=_Z6vcs.Humanoid.MaxHealth*_G.Settings.Setting[((Ap2[7]("fqfcDtGRGVtAWXGqebtXsttXccWD",(0xf7),2)))]/
(0x13*0x5+0x5)then
EquipWeapon(SelectWeaponGun);
local _OkAYX=
(game:GetService(((Ap2[7]("zRbWbGVtzWqcqW",(0x29),5))))).LocalPlayer.Character.HumanoidRootPart.CFrame*
CFrame.new((0x0-0x0),(-(0x6*0x2+0x3)),(0x0-0x0));
((game:GetService(((Ap2[7]("DeszsAsDezsGss",(0x73),5))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((Ap2[7]("GbWRWq",(0xea),1))),Vector3.new(_OkAYX.Position));
UseGunSkill=((1<2));
Skillaimbot=(((0x1+0x0)==0x1));
TweenPlayer(_Z6vcs.HumanoidRootPart.CFrame*CFrame.new((0x1bb-0x1bb),(0x8*0x2+0x9),(0x0-0x0))*
CFrame.Angles(math.rad((-((90+0x1c0)-0x1c0))),(0x229-0x229),(0x14-0x14)));
else
UseGunSkill=((0x0==0x1));
Skillaimbot=((not(0x0==0x0)));
EquipWeapon(_G.Settings.Main[((Ap2[7]("ftDYDbDeGfDqYXeVsstztscYRYRDcW",(0xaf),6)))]);
TweenPlayer(_Z6vcs.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
NormalAttack();
_Z6vcs.HumanoidRootPart.Size=Vector3.new(((1+0x1f3)-0x1f3),(0x213-0x212),(0xf-0xe));
_Z6vcs.HumanoidRootPart.Transparency=((1+0xeb)-0xeb);
_Z6vcs.Humanoid.JumpPower=(0x2fd-0x2fd);
_Z6vcs.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=_Z6vcs.HumanoidRootPart.CFrame;
MonFarm=_Z6vcs.Name;
AimBotSkillPosition=_Z6vcs.HumanoidRootPart.Position;
until not _G.Settings.Main[((Ap2[7]("RccXceWXzb",(0x8a),5)) .. (Ap2[7]("RqtDcXWYzb",(0x8a),5)) .. (Ap2[7]("RzcXtbzzcA",(0x8a),5)) .. (Ap2[7]("tcceceWRRq",(0x8a),5)) .. (Ap2[7]("cA",(0x8a),5)))]or
not _G.Settings.Main[((Ap2[7]("eARVXctDRAzzGVXDqXRVetGDtAAz",(0x34),3)))]==((Ap2[7]("GsebeRsXRD",(0x12),2)))or _Z6vcs.Humanoid.Health<=(0x309-0x309)or
(not _Z6vcs.Parent);
UseGunSkill=(((0x1-0x1)==0x2));
Skillaimbot=((not(0x0==0x0)));
elseif(game:GetService(((Ap2[7]("RVWAWDbeqX",(0xc6),2)) .. (Ap2[7]("WYWtWXbRbz",(0xc6),2)) .. (Ap2[7]("WGRWWGWsVz",(0xc6),2)) .. (Ap2[7]("bebW",(0xc6),2))))):FindFirstChild(((Ap2[7]("XVzAqqzAzsXAXbGDYeXzXqAb",(0x4d),4))))then
TweenPlayer(_Z6vcs.HumanoidRootPart.CFrame*Pos);
end
end
end
end
end);
elseif _G.Settings.Main[((Ap2[7]("bAXeAYfeebscGf",(0x72),1)) .. (Ap2[7]("zYAqDeAqfcGAAY",(0x72),1)) .. (Ap2[7]("bVAYAGYVYcDVDW",(0x72),1)))]and _G.Settings.Main[((Ap2[7]("XeGzDYGXsYsttDVXRqWfWVVDbXbe",(0xa7),1)))]==((Ap2[7]("fReXRAGXGbWqsGcbVcteczzG",(0xea),6)))then
pcall(function()
local bcPF=CFrame.new(-(2091.911865234375+0x0),(70.00884246826172*1.0),-(12142.8359375+0x1-0x1));
TweenPlayer(bcPF);
if(game:GetService(((Ap2[7]("XesAYtfYAWcGfVqssV",(0xf7),3))))).Enemies:FindFirstChild(((Ap2[7]("AzYXYVGqDAsqYqDYteteWbWcRGbA",(0x96),1))))or
(game:GetService(((Ap2[7]("YAAbXYXeAcAsXGXYfW",(0x43),5))))).Enemies:FindFirstChild(((Ap2[7]("WzWtVXbfztYeqtqczRAz",(0x96),2))))or
(game:GetService(((Ap2[7]("cfcctztDGRqAeeVVeX",(0xea),3))))).Enemies:FindFirstChild(((Ap2[7]("WtbAbGqAbcczqzzzXfXqXVzs",(0x42),6))))or
(game:GetService(((Ap2[7]("sqtGtbRDWXWAbAbsWt",(0x96),6))))).Enemies:FindFirstChild(((Ap2[7]("zRbRbVbVteqAbAzezzqG",(0x25),5))))then
for vPehr,_EZqKo in pairs((game:GetService(((Ap2[7]("VtVzqezqXRXWAWYAAY",(0x3c),6))))).Enemies:GetChildren())do
if _EZqKo.Name==((Ap2[7]("AAYXYfYYYzYeeXsqDtGeGYDGDWGc",(0x55),5)))or _EZqKo.Name==((Ap2[7]("btVzVszDbzWAzzXqXVzt",(0x42),6)))or _EZqKo.Name==((Ap2[7]("tczVGAWDRRDctADGVcDVWAss",(0xac),3)))or _EZqKo.Name==
((Ap2[7]("AYzRXfXGDqfAAsAYAVAG",(0x56),4)))then
if _EZqKo:FindFirstChild(((Ap2[7]("fffGfefqGYDVDbtX",(0x30),2)) .. (Ap2[7]("YfYbDDGbfzDWGYse",(0x30),2))))and _EZqKo:FindFirstChild(((Ap2[7]("GRsReAetetebeccc",(0x75),5))))and
_EZqKo.Humanoid.Health>(0x359-0x359)then
repeat
(game:GetService(((Ap2[7]("cWRYWAbsbbbtWzqfzfVc",(0x70),6))))).Heartbeat:wait();
if _EZqKo.Humanoid.Health<=_EZqKo.Humanoid.MaxHealth*_G.Settings.Setting[((Ap2[7]("XWzbqzzfXszzzVGWftYXYcYfYXfA",(0x54),4)))]/
(0x19*0x2+0x32)then
EquipWeapon(SelectWeaponGun);
local IsIML=
(game:GetService(((Ap2[7]("sztscWtqRVRcbb",(0xdc),2))))).LocalPlayer.Character.HumanoidRootPart.CFrame*
CFrame.new((0x33a-0x33a),(-((15+0x2e7)-0x2e7)),(0x0-0x0));
((game:GetService(((Ap2[7]("ARYWYGftGWDcDW",(0x59),5))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((Ap2[7]("bbbeqY",(0x69),6))),Vector3.new(IsIML.Position));
UseGunSkill=((0x0==0x0));
Skillaimbot=((not(0x1==0x0)));
TweenPlayer(_EZqKo.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(0x359-0x340),(0x24d-0x24d))*
CFrame.Angles(math.rad((-(0x2d*0x2+0x0))),((0+0x20b)-0x20b),(0x0-0x0)));
else
UseGunSkill=((0x0==0x1));
Skillaimbot=((2<1));
EquipWeapon(_G.Settings.Main[((Ap2[7]("WWeVVqXAXfqeVfDcAWbbzzGAtfVGzD",(0x3e),3)))]);
TweenPlayer(_EZqKo.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
NormalAttack();
_EZqKo.HumanoidRootPart.Size=Vector3.new((0x12f-0x12e),(0xc9-0xc8),(0x1a-0x19));
_EZqKo.HumanoidRootPart.Transparency=(0x115-0x114);
_EZqKo.Humanoid.JumpPower=(0x218-0x218);
_EZqKo.Humanoid.WalkSpeed=(0x208-0x208);
PosMon=_EZqKo.HumanoidRootPart.CFrame;
MonFarm=_EZqKo.Name;
AimBotSkillPosition=_EZqKo.HumanoidRootPart.Position;
until not _G.Settings.Main[((Ap2[7]("tWbtbDbbWebzAV",(0x28),1)) .. (Ap2[7]("WtVXcXqDqfqsGb",(0x28),1)) .. (Ap2[7]("tsVbbfVszfzWXG",(0x28),1)))]or
not _G.Settings.Main[((Ap2[7]("bqWzWYWebRbYbXAqzeqfVcqRqtzt",(0x17),4)))]==((Ap2[7]("sAsttbcXRYRcRsWeWGRX",(0x9a),6)))or _EZqKo.Humanoid.Health<=(0x167-0x167)or
(not _EZqKo.Parent);
UseGunSkill=((not(0x0==0x0)));
Skillaimbot=(((0x1-0x1)==0x2));
elseif(game:GetService(((Ap2[7]("AeARAVYzDc",(0x5d),2)) .. (Ap2[7]("AWYAAcffft",(0x5d),2)) .. (Ap2[7]("AqADAqYXDt",(0x5d),2)) .. (Ap2[7]("YzfD",(0x5d),2))))):FindFirstChild(((Ap2[7]("VAcbbcGDGfDcfcYGRAqz",(0x24),3))))then
TweenPlayer(_EZqKo.HumanoidRootPart.CFrame*Pos);
end
end
end
end
end);
elseif _G.Settings.Main[((Ap2[7]("RGzDVVYsbYVq",(0x35),3)) .. (Ap2[7]("cetYYcWeWYVb",(0x35),3)) .. (Ap2[7]("tebAfVWDcsYb",(0x35),3)) .. (Ap2[7]("zsWYcb",(0x35),3)))]and _G.Settings.Main[((Ap2[7]("cWtbsztfcstztVqWbfWXReWsWGbG",(0xe4),4)))]==((Ap2[7]("YfGqDXYcXAYRGzYzfe",(0x99),5)))then
pcall(function()
for bmy1,q39l in pairs(game.Workspace.Enemies:GetChildren())do
if q39l.Name and q39l:FindFirstChild(((Ap2[7]("AAcRfscXfVfebYbq",(0xb5),3))))and q39l:FindFirstChild(((Ap2[7]("WVGeXYRq",(0xd5),3)) .. (Ap2[7]("qVAeRfbb",(0xd5),3)) .. (Ap2[7]("qbseRfXz",(0xd5),3)) .. (Ap2[7]("qbRsDfYz",(0xd5),3))))then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(q39l:FindFirstChild(((Ap2[7]("GWsfcDtVWAWVRbVb",(0xdf),1)) .. (Ap2[7]("DAeccecttzWfWsbb",(0xdf),1))))).Position).Magnitude<=((2000+0x2db)-0x2db)then
repeat
(game:GetService(((Ap2[7]("tqRbWttXWGWzWbRqRsRD",(0x10),5))))).Heartbeat:wait();
if q39l.Humanoid.Health<=q39l.Humanoid.MaxHealth*_G.Settings.Setting[((Ap2[7]("RsRYWAbfbeqRAcbsVGqcqAqcXYAV",(0x8e),2)))]/
((100+0xd8)-0xd8)then
EquipWeapon(SelectWeaponGun);
local _afXET=(game:GetService(((Ap2[7]("cfceqtGbbqYfzs",(0xd),3))))).LocalPlayer.Character
.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(-(0x3*0x2+0x9)),(0x243-0x243));
((game:GetService(((Ap2[7]("qGqVqcXezsXWzt",(0x4f),6))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((Ap2[7]("zYqYzX",(0x2b),5))),Vector3.new(_afXET.Position));
TweenPlayer(q39l.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),((25+0x1b5)-0x1b5),(0x27f-0x27f))*
CFrame.Angles(math.rad((-(0xae6-0xa8c))),(0x2f7-0x2f7),(0x0-0x0)));
UseGunSkill=(((0x1+0x0)==0x1));
Skillaimbot=((0x0==0x0));
else
UseGunSkill=(((1+1)==0x1));
Skillaimbot=((0x0==0x1));
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("zbqzqVzcXXzDXtXqGsYGAbYGAWYAYs",(0x4b),4)))]);
TweenPlayer(q39l.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
q39l.HumanoidRootPart.Size=Vector3.new((0x2f4-0x2f3),(0x2f6-0x2f5),((1+0x16b)-0x16b));
q39l.HumanoidRootPart.Transparency=(0x272-0x271);
q39l.Humanoid.JumpPower=(0x282-0x282);
q39l.Humanoid.WalkSpeed=((0+0x291)-0x291);
PosMon=q39l.HumanoidRootPart.CFrame;
MonFarm=q39l.Name;
NormalAttack();
AimBotSkillPosition=q39l.HumanoidRootPart.Position;
until not _G.Settings.Main[((Ap2[7]("fzXDAXfteRsW",(0x74),1)) .. (Ap2[7]("AzXfXcssXVDt",(0x74),1)) .. (Ap2[7]("AXGAYcfefcDc",(0x74),1)) .. (Ap2[7]("AWXfAV",(0x74),1)))]or(not q39l.Parent)or q39l.Humanoid.Health<=
((0+0x164)-0x164)or not _G.Settings.Main[((Ap2[7]("YfXXYsffGzGzGcffDWcbctWsWVRA",(0x84),1)))]==((Ap2[7]("eRDDszecsVeeee",(0xec),5)));
UseGunSkill=((2<1));
Skillaimbot=(((1+1)==0x1));
end
end
end
end);
elseif _G.Settings.Main[((Ap2[7]("WWqcRfRGWVVzXbbDbebbXs",(0xb0),2)) .. (Ap2[7]("cXcqWYRRWYbWqeARVfVf",(0xb0),2)))]and _G.Settings.Main[((Ap2[7]("fzRtbGezGWYeVGYWteVXYbesYfbq",(0xe5),3)))]==((Ap2[7]("YbefsWqY",(0x39),3)))then
if(game:GetService(((Ap2[7]("qYbfbVVXbfVAVf",(0x25),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))then
CheckBossQuest();
TweenPlayer(CFrameQBoss);
if(CFrameQBoss.Position-(game:GetService(((Ap2[7]("tbWGWsRRWGWzWc",(0x90),5))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
((5+0x363)-0x363)then
(game:GetService(((Ap2[7]("ststeXez",(0xc8),1)) .. (Ap2[7]("DfsqsAss",(0xc8),1)) .. (Ap2[7]("DzscDfss",(0xc8),1)) .. (Ap2[7]("DGezsAeD",(0xc8),1)) .. (Ap2[7]("Dz",(0xc8),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("AAAcYqYGGXfDfVGGDcsA",(0x34),2))),NameQuestBoss,
QuestLvBoss);
end
elseif(game:GetService(((Ap2[7]("etGcGfGeDcGWGG",(0x62),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x1==0x0)))then
pcall(function()
CheckBossQuest();
if(game:GetService(((Ap2[7]("sfsbtGsVtAcXcXcRWc",(0xe8),2))))).Enemies:FindFirstChild(SelectBoss)then
for eRe1j,J2KBu in pairs((game:GetService(((Ap2[7]("YDYVfeYqfYDADADWeR",(0x37),2))))).Enemies:GetChildren())do
if J2KBu.Name==selectBoss and J2KBu:FindFirstChild(((Ap2[7]("VzWsbDVGbVVAVbqe",(0x23),4))))and
J2KBu:FindFirstChild(((Ap2[7]("RVRVReVzVzbWzqqq",(0xd),1)) .. (Ap2[7]("WsWsRDbRqAbGqGzq",(0xd),1))))then
repeat
(game:GetService(((Ap2[7]("VfetRAssbqcDRqcYARXf",(0xd9),3))))).Heartbeat:wait();
if J2KBu.Humanoid.Health<=J2KBu.Humanoid.MaxHealth*_G.Settings.Setting[((Ap2[7]("VbVsqeztzWAzDqzbXRAqAeAqfsGY",(0x59),2)))]/
(0x2f*0x2+0x6)then
EquipWeapon(SelectWeaponGun);
local _hh97E=
(game:GetService(((Ap2[7]("tVWbRYbzbbqqzb",(0x15),1))))).LocalPlayer.Character.HumanoidRootPart.CFrame*
CFrame.new(((0+0x2da)-0x2da),(-(0x12c-0x11d)),((0+0x14e)-0x14e));
((game:GetService(((Ap2[7]("WcRYWYczWtWXWD",(0x5),4))))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
((Ap2[7]("Vcqzqf",(0xc1),2))),Vector3.new(_hh97E.Position));
TweenPlayer(J2KBu.HumanoidRootPart.CFrame*CFrame.new((0xa5-0xa5),(0xb*0x2+0x3),(0x1b1-0x1b1))*
CFrame.Angles(math.rad((-(0x1ce-0x174))),(0x0-0x0),(0x317-0x317)));
UseGunSkill=((1<2));
Skillaimbot=((0x0==0x0));
else
UseGunSkill=(((0x1-0x1)==0x2));
Skillaimbot=((0x0==0x1));
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("bzzbzRzezfzcqzqfRDVeAWARXtARAb",(0x30),5)))]);
TweenPlayer(J2KBu.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
J2KBu.HumanoidRootPart.Size=Vector3.new((0x14-0x13),(0xe-0xd),(0x31a-0x319));
J2KBu.HumanoidRootPart.Transparency=(0x366-0x365);
J2KBu.Humanoid.JumpPower=(0x59-0x59);
J2KBu.Humanoid.WalkSpeed=(0x172-0x172);
PosMon=J2KBu.HumanoidRootPart.CFrame;
MonFarm=J2KBu.Name;
NormalAttack();
AimBotSkillPosition=J2KBu.HumanoidRootPart.Position;
until not _G.Settings.Main[((Ap2[7]("fWXYXXAqDqYV",(0xc1),5)) .. (Ap2[7]("AWXGAcGAYcAq",(0xc1),5)) .. (Ap2[7]("ADGsfcAXAVAz",(0xc1),5)) .. (Ap2[7]("AzXGXV",(0xc1),5)))]or
not _G.Settings.Main[((Ap2[7]("szsWtctDcRWcqVcWRcWVWGWVVezA",(0xba),2)))]==((Ap2[7]("etezsRRq",(0x8),2)))or(not J2KBu.Parent)or
J2KBu.Humanoid.Health<=(0x0-0x0)or game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible==
((not(0x0==0x0)))or(not(game:GetService(((Ap2[7]("eXDGezsWsXtettWzRR",(0xbb),1))))).Enemies:FindFirstChild(J2KBu.Name));
Skillaimbot=((0x0==0x1));
end
end
else
UseGunSkill=(((1+1)==0x1));
Skillaimbot=(((0x1-0x1)==0x2));
TweenPlayer(((game:GetService(((Ap2[7]("WqWzbfbeVtzY",(0xb4),2)) .. (Ap2[7]("RVVGbWVAbcqf",(0xb4),2)) .. (Ap2[7]("bfbtVGbWVG",(0xb4),2))))):FindFirstChild(SelectBoss)).HumanoidRootPart
.CFrame*Pos);
end
end);
end
end
end
end);
TyrantOfTheSkiesSection=pUAM.MainTab:Section({
Title=((Ap2[7]("WqetRbVAsVWzqctz",(0x81),2)) .. (Ap2[7]("eXcfRWsDWcbGtWbX",(0x81),2)) .. (Ap2[7]("tqeDVtbXVYtDWbVV",(0x81),2)) .. (Ap2[7]("ceWseqVzVsVWtcVt",(0x81),2)) .. (Ap2[7]("VRqAqbXXqGVecX",(0x81),2))),
TextXAlignment=((Ap2[7]("ceRWWfVf",(0xd9),2)))
});
if(((30*3216+5)%89)==0x4)then end
AutoSummonTyrantOfTheSkiesToggle=pUAM.MainTab:Toggle({
Title=((Ap2[7]("qqGDfeXXeXDsXzeRGY",(0xd2),4)) .. (Ap2[7]("zADsfbzbfYGXXVeWsf",(0xd2),4))),
Desc=((Ap2[7]("AYsXGqADeDDfXV",(0x1),5)) .. (Ap2[7]("sYDXAYsADDXqsR",(0x1),5)) .. (Ap2[7]("seAYsWGVXWszDb",(0x1),5)) .. (Ap2[7]("AfDzeWAeeXeX",(0x1),5))),
Default=((2<1)),
Callback=function(x34Wf)
_G.Settings.Main[((Ap2[7]("RccXceWXzbtRRf",(0x8a),5)) .. (Ap2[7]("tGtttVWAzbtVRz",(0x8a),5)) .. (Ap2[7]("cRtDtbRWzbceWX",(0x8a),5)) .. (Ap2[7]("btWAtRWRzbtRWV",(0x8a),5)) .. (Ap2[7]("tAtXcA",(0x8a),5)))]=x34Wf;
StopTween(_G.Settings.Main[((Ap2[7]("YsAeADfYsRXDYA",(0xcb),5)) .. (Ap2[7]("XWXqXzffsRXfYV",(0xcb),5)) .. (Ap2[7]("ADXYXqYcsRAtfY",(0xcb),5)) .. (Ap2[7]("DefsXtftsRXDfz",(0xcb),5)) .. (Ap2[7]("XzXeAf",(0xcb),5)))]);
end
});
if(((92*1360+3)%85)==0x11)then end
function checkEagleEye()
if Ap2[6](Ap2[10][2])~=273819350 then error(0x97c0) end
local Gzz=(game:GetService(((Ap2[7]("fsfqDGGVeceRsRtXsA",(0xdd),6))))).Map.TikiOutpost.IslandModel;
local ylv={
Eye1=((0x0==0x1)),
Eye2=((2<1)),
Eye3=(((0x1-0x1)==0x2)),
Eye4=(((1+1)==0x1))
};
if(((1220*783+5)%72)==0x45)then end
for _Sn7k,qfvZ in ipairs(Gzz:GetChildren())do
if string.match(qfvZ.Name,((Ap2[7]("befsXbAVRzsAzs",(0xed),3))))and ylv[qfvZ.Name]~=nil then
if tonumber(qfvZ.Transparency)==(0x0-0x0)then
ylv[qfvZ.Name]=((0x0==0x0));
end
end
end
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x1f3d) end
for VgjTg,_ySs in pairs(ylv)do
if not _ySs then
return(((0x1-0x1)==0x2));
end
end
return((0x0==0x0));
end
function AttackGucci()
if(((3413*1502+1)%33)==0x6)then end
for LEdj,IfXt in pairs((game:GetService(((Ap2[7]("VDbAbfbzbbVDqtqWqq",(0x27),4))))).Map.TikiOutpost.IslandModel:GetChildren())do
if IfXt:FindFirstChild(((Ap2[7]("tctcecYtbWctDtWcfWWcsczcDcsW",(0xd0),3))))then
for _NffR,tJh1E in pairs(IfXt.EagleBossArena:GetChildren())do
if tJh1E.Name==((Ap2[7]("YVtRARVW",(0x61),3)))then
TweenPlayer(CFrame.new(tJh1E.WorldPivot.Position));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x2a77) end
useAllSkill();
end
end
end
end
end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Main[((Ap2[7]("WeczRcWzqfqGVb",(0xfb),1)) .. (Ap2[7]("cRtsWYWqqfqYVX",(0xfb),1)) .. (Ap2[7]("tGtWWfRDqfzcbz",(0xfb),1)) .. (Ap2[7]("VsWqWGWGqfqGbY",(0xfb),1)) .. (Ap2[7]("cqtzRq",(0xfb),1)))]then
pcall(function()
if not(game:GetService(((Ap2[7]("sYVAWbeRXsDGcAtzDc",(0xc3),3))))).Enemies:FindFirstChild(((Ap2[7]("DDYDfXDefq",(0x94),4)) .. (Ap2[7]("YDsVffDAtb",(0x94),4)) .. (Ap2[7]("YDfGfVtsGc",(0x94),4)) .. (Ap2[7]("YVfDfVfD",(0x94),4))))then
if not checkEagleEye()then
for _CC7,tsRG in pairs((game:GetService(((Ap2[7]("tzctRAcccVRbRbWeVG",(0xcc),2))))).Enemies:GetChildren())do
if tsRG.Name==((Ap2[7]("DtWAAtfAAtDffVzXbczAAtWXGcWY",(0x78),3)))or tsRG.Name==((Ap2[7]("btWGWXWqbfADqeVYqYbzqtqX",(0x17),4)))or tsRG.Name==((Ap2[7]("fYAVXVfAesscDGDAsqsecXtfWA",(0x77),1)))or
tsRG.Name==((Ap2[7]("qXRWzGXGqb",(0x5e),6)) .. (Ap2[7]("VcqfzRXfXY",(0x5e),6)) .. (Ap2[7]("qszXqtqsWc",(0x5e),6)) .. (Ap2[7]("zczzXY",(0x5e),6)))then
if tsRG.Humanoid and tsRG.Humanoid.Health>(0x98-0x98)then
repeat
wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("ffzVDeeAzWceAWXcVfzbbssAcWbGzb",(0x36),3)))]);
TweenPlayer(tsRG.HumanoidRootPart.CFrame*Pos);
Attack();
AutoHaki();
tsRG.Humanoid.JumpPower=(0x4e-0x4e);
tsRG.Humanoid.WalkSpeed=(0x17c-0x17c);
PosMon=tsRG.HumanoidRootPart.CFrame;
MonFarm=tsRG.Name;
until not tsRG.Parent or tsRG.Humanoid.Health<=((0+0x283)-0x283)or checkEagleEye()or
(not _G.Settings.Main[((Ap2[7]("AqYzAeqbDDGYGbfA",(0x7),6)) .. (Ap2[7]("AYYbfbYXzGDbGeGV",(0x7),6)) .. (Ap2[7]("AcXqqffYYDzqGWGq",(0x7),6)) .. (Ap2[7]("YVYtfGDXfAXsGG",(0x7),6)))]);
end
end
end
else
repeat
wait()
AttackGucci();
until(game:GetService(((Ap2[7]("AGAqYsAzYffYfYfbGW",(0x46),2))))).Enemies:FindFirstChild(((Ap2[7]("cVstfcecftYtAR",(0xa0),3)) .. (Ap2[7]("cVecGcftAVVcRc",(0xa0),3)) .. (Ap2[7]("qtYctcXceR",(0xa0),3))))or
(not _G.Settings.Main[((Ap2[7]("eWeteDebVeWRRcRY",(0xc8),1)) .. (Ap2[7]("DssYsqYfRYcXRqRq",(0xc8),1)) .. (Ap2[7]("DDecfXDbcXbcttRs",(0xc8),1)) .. (Ap2[7]("DzfVDfetcztbRz",(0xc8),1)))]);
end
end
end);
end
end
end);
AutoKillTyrantOfTheSkiesToggle=pUAM.MainTab:Toggle({
Title=((Ap2[7]("WqVDzRRtbXqzRYVb",(0xd3),5)) .. (Ap2[7]("VeWGzVzeRzqfqVRe",(0xd3),5)) .. (Ap2[7]("zzqcWeVszqRYVDVR",(0xd3),5))),
Desc=((Ap2[7]("RtAqtXczcDfVYXbcGe",(0x27),3)) .. (Ap2[7]("AtYzcXqbWszVfAeWWe",(0x27),3))),
Default=((0x0==0x1)),
Callback=function(pKs)
_G.Settings.Main[((Ap2[7]("fGXDARXDDtYqXWfffXsc",(0xc4),5)) .. (Ap2[7]("YXXtAbXRXeAADYAXfRsc",(0xc4),5)) .. (Ap2[7]("YXAcXWDWfWXqXWfRYz",(0xc4),5)))]=pKs;
StopTween(_G.Settings.Main[((Ap2[7]("scGqeRsqYDWbtfWA",(0xba),1)) .. (Ap2[7]("GDXWDRetsecetDRc",(0xba),1)) .. (Ap2[7]("AteDstfAGXcztzzV",(0xba),1)) .. (Ap2[7]("eWDXsssDss",(0xba),1)))]);
end
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x366b) end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Main[((Ap2[7]("GGfftWccRfst",(0xc0),6)) .. (Ap2[7]("tfesfbcAcRRX",(0xc0),6)) .. (Ap2[7]("GcffcXcftzRc",(0xc0),6)) .. (Ap2[7]("YRsttDscDqcV",(0xc0),6)) .. (Ap2[7]("tetAtqcctR",(0xc0),6)))]then
pcall(function()
if(game:GetService(((Ap2[7]("DqGGGbsDtXtAcAcstt",(0xc6),6))))).Enemies:FindFirstChild(((Ap2[7]("bWRWWsbV",(0x1b),4)) .. (Ap2[7]("WAWXXcWz",(0x1b),4)) .. (Ap2[7]("WcXDWGbe",(0x1b),4)) .. (Ap2[7]("WRXDVebf",(0x1b),4)) .. (Ap2[7]("WeWzWe",(0x1b),4))))then
for _X7pG,CLj in pairs((game:GetService(((Ap2[7]("sVsYeYettGccWVRbRs",(0xc8),1))))).Enemies:GetChildren())do
if CLj.Name==((Ap2[7]("RXGfeXsDeReRce",(0xe),2)) .. (Ap2[7]("RXeYeeeAWbsVsW",(0xe),2)) .. (Ap2[7]("GWsXsfstcs",(0xe),2)))then
repeat
wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("zYzAqWAzXqADfeYYAcsWsRsfsGcstG",(0x51),1)))]);
TweenPlayer(CLj.HumanoidRootPart.CFrame*Pos);
Attack();
AutoHaki();
CLj.Humanoid.JumpPower=(0xe9-0xe9);
CLj.Humanoid.WalkSpeed=(0xb-0xb);
until not CLj.parent or
(not(game:GetService(((Ap2[7]("RsRqWGbVVcVRqRzXqA",(0x6d),6))))).Enemies:FindFirstChild(((Ap2[7]("zDYYfYGGcGWeVG",(0x6f),3)) .. (Ap2[7]("zDffGYXDWXDsee",(0x6f),3)) .. (Ap2[7]("qfAGYDcsRG",(0x6f),3)))))or
(not _G.Settings.Main[((Ap2[7]("fAfWeXcYDRDbGYtV",(0x2a),2)) .. (Ap2[7]("YcfeDRDXDXebRseY",(0x2a),2)) .. (Ap2[7]("sVfzDfGqccGRstRq",(0x2a),2)) .. (Ap2[7]("fzGDGsGbsW",(0x2a),2)))]);
end
end
end
end);
end
end
end);
MonFarmSection=pUAM.MainTab:Section({
Title=((Ap2[7]("RzbzzfRsWqcA",(0xd9),5))),
TextXAlignment=((Ap2[7]("efDssfsb",(0xc3),1)))
});
if World1 then
tableMon={((Ap2[7]("tXeeGqeVeVes",(0xbe),4))),((Ap2[7]("ebeAsXsbteeV",(0xd7),6))),((Ap2[7]("XYzqXGXzXVAsDe",(0x6b),2))),((Ap2[7]("fbXXADXYADft",(0x48),5))),((Ap2[7]("zRAYAbYYzW",(0x3e),6))),((Ap2[7]("YeYDYtfWfsYAXteGebetszsReY",(0xd9),6))),((Ap2[7]("tqVtbfbeqDzVGbYXXDffYAGtDWGf",(0x28),1))),((Ap2[7]("DXetcecWzzcXRDVebzzsqG",(0xdf),1))),
((Ap2[7]("bDXWbqeDztqzfA",(0xfb),3))),((Ap2[7]("YceXYAYcYbfDeX",(0x55),2)) .. (Ap2[7]("AffAesAGYAYtfq",(0x55),2)) .. (Ap2[7]("AGYcfYfffV",(0x55),2))),((Ap2[7]("DeYYYAzbVWRDfAsAYzsc",(0xb3),3))),((Ap2[7]("AzAWfffWfYYsXfGsesGzDW",(0xf0),6))),((Ap2[7]("YYYtYWfVDefqfVXzGcetsces",(0xe4),6))),((Ap2[7]("scGsGcGAGWDqGtDeGD",(0xdf),5))),
((Ap2[7]("DtfAfffW",(0x91),4)) .. (Ap2[7]("YAfcYVYW",(0x91),4)) .. (Ap2[7]("sGDsfXft",(0x91),4)) .. (Ap2[7]("fAfAfRfY",(0x91),4))),((Ap2[7]("qXqXbbRYXDXezqARAtYDYRAs",(0x2d),6))),((Ap2[7]("sAGfDqGqGqezesWRtttfsssbtRtctW",(0xb3),4))),((Ap2[7]("RGWcWtcq",(0x9f),6)) .. (Ap2[7]("GVWDWXbG",(0x9f),6)) .. (Ap2[7]("RRWfWqcW",(0x9f),6)) .. (Ap2[7]("RbRRWVWc",(0x9f),6))),((Ap2[7]("eDsWsfcXeWDVRceeRbbXRA",(0x9d),6))),((Ap2[7]("GXcqttWYRWRf",(0xef),1))),
((Ap2[7]("RecqcstRtDbGWARqRcWtWY",(0x84),5))),((Ap2[7]("qXVbqcqVzqXRzsbVYYYXDADXYb",(0x1d),6))),((Ap2[7]("DfeXcYcscVtbVYWztGcWtscstG",(0x7c),5))),((Ap2[7]("YbAsAAAeYYAfsAGffRfXfADcDeDe",(0x6f),4)))};
elseif World2 then
tableMon={((Ap2[7]("DGeWcDcDteRD",(0xdb),1))),((Ap2[7]("DtcVccWVWDRRVeVtqD",(0xed),1))),((Ap2[7]("qRVWzqzbRGYtXYYbfXfXGY",(0x39),1))),((Ap2[7]("XVAeARfeAqzDGeGtGqebeDeWGc",(0xe4),6))),((Ap2[7]("qezzqfqVAcXzsVAbYR",(0x47),1)) .. (Ap2[7]("bqqWqGqAAcXWffYD",(0x47),1))),((Ap2[7]("qfzeRVGAseVRAftXtWVqXGbcGzsX",(0x5b),3))),((Ap2[7]("XWYWGRDtsDsG",(0xa1),1))),
((Ap2[7]("AGtXcVetXGYAzq",(0x64),3))),((Ap2[7]("WVtGtscYbYtWRqWeWcRfWGWz",(0x7),5))),((Ap2[7]("DsGAGqGbefsWtbbRszcftWctRDWV",(0xe4),2))),((Ap2[7]("DqcDtRzWcVWDVebtqtqcqcAVXsYVYc",(0xf0),1))),((Ap2[7]("cYGqXVRcReeYAYGtXWAeVGXAqztt",(0xf3),3))),((Ap2[7]("XDGVDtDzsDYtWGtstzWqRe",(0xa9),1))),
((Ap2[7]("YVfGfAGWXVsXsRsDctctWR",(0x91),1))),((Ap2[7]("fffWYzDcXbGWsseecftfWzWzRX",(0x92),1))),((Ap2[7]("YXfDfWfcDGDqDqsqRReAezsscf",(0x12),2))),((Ap2[7]("zsbczsqWWtbeqeqRzWqtzDqs",(0x2c),5))),((Ap2[7]("AtVcqcWcAcRcqWeVWtccVccR",(0x50),3))),((Ap2[7]("VGqfqVzzqAqeRYYtAVXWXDARAzAz",(0x34),5))),
((Ap2[7]("bRfGezetcYzzWfGXeWzGWb",(0x76),3))),((Ap2[7]("GfcetszcczVXVqbAzAqqXb",(0xf2),1))),((Ap2[7]("GzGRDbeXGtRztqsXsssWsDtttX",(0xb2),4)))};
elseif World3 then
tableMon={((Ap2[7]("VAWYzGfD",(0xce),3)) .. (Ap2[7]("AfcsfGse",(0xce),3)) .. (Ap2[7]("GAGfRGRs",(0xce),3)) .. (Ap2[7]("GAtftGbs",(0xce),3)) .. (Ap2[7]("fGAe",(0xce),3))),((Ap2[7]("qGqtXYVV",(0x5e),6)) .. (Ap2[7]("bARszqXt",(0x5e),6)) .. (Ap2[7]("cqzqzGXW",(0x5e),6)) .. (Ap2[7]("zXzczAzX",(0x5e),6)) .. (Ap2[7]("zczzXY",(0x5e),6))),((Ap2[7]("ftAVXffYYs",(0x76),1)) .. (Ap2[7]("AYDzYAYsYV",(0x76),1)) .. (Ap2[7]("XWDzYfYsYW",(0x76),1)) .. (Ap2[7]("ADXRAX",(0x76),1))),((Ap2[7]("YRXbXWXYXbftsRAqYsfVYzYGYbYXfX",(0x48),5))),((Ap2[7]("bRbebqqAVVzAXAqXbXAVYXAbYVAD",(0x2a),6))),
((Ap2[7]("ctRcbcbs",(0x1d),1)) .. (Ap2[7]("WWRVcWqV",(0x1d),1)) .. (Ap2[7]("WRRGVebA",(0x1d),1)) .. (Ap2[7]("WARsbcbW",(0x1d),1))),((Ap2[7]("RcXcVRcVecfcqcftRctW",(0xa0),3)) .. (Ap2[7]("ccqcWtRcXcfcXWWVst",(0xa0),3))),((Ap2[7]("zsVcVDqDqDzGqVDXAfXcXeAXADXb",(0x39),4))),((Ap2[7]("qAzfzqqtAqXsfsebsbGfGGebeRcscz",(0x4b),1))),((Ap2[7]("XcYAAsfAfAYAzRGsGzGRsXseGe",(0xe7),6))),
((Ap2[7]("WzbqVGqeqbztzRXzAVzR",(0x4a),6)) .. (Ap2[7]("bRqYVtzYzYqYWWAXXq",(0x4a),6))),((Ap2[7]("fzcXGfcDWstRzzfVAzfAGfsDfG",(0x6e),3))),((Ap2[7]("eReceqcV",(0xe),2)) .. (Ap2[7]("sXsseztG",(0xe),2)) .. (Ap2[7]("ebtbbfst",(0xe),2)) .. (Ap2[7]("sXettYst",(0xe),2))),((Ap2[7]("eAscVXbceAzcXAtRbGYczXYcbAWcVY",(0x8),3))),((Ap2[7]("ztbqqbqDqqADDeXfYfGYGXDbsV",(0x3e),1))),
((Ap2[7]("WzVAVDbAcsqfzYXXXRAAAYzR",(0x41),6))),((Ap2[7]("fbXeAGXeAfYqfzffsDAbfWYeYGfb",(0xc8),5))),((Ap2[7]("DXReYVzfcRcWbDfRWAGssVAX",(0xea),3))),((Ap2[7]("fWDGDsDfGXDD",(0x3),6)) .. (Ap2[7]("fXDffqGDfWAD",(0x3),6)) .. (Ap2[7]("DVGXGXGt",(0x3),6))),((Ap2[7]("RARcRVVcXfWVVXVfbVXfYVqzztAc",(0x96),2))),
((Ap2[7]("teDqfecceYzWzY",(0x99),3)) .. (Ap2[7]("XeWzzDRzfeAWsX",(0x99),3)) .. (Ap2[7]("YGbVsYYWsX",(0x99),3))),((Ap2[7]("VtYcWtAcqcGtbWsVRcqcDctcXcDW",(0x80),3))),((Ap2[7]("AAWbbcsDAfRcWctGeAtz",(0x44),3))),((Ap2[7]("fsAVAtAzAzYWssDcYVDGDGDR",(0x75),4))),((Ap2[7]("bWWfWbWqXsqRVXbWVebq",(0xf),4))),((Ap2[7]("zVVDVWVRVftzzWbtVDVAbczYqt",(0x9f),5))),
((Ap2[7]("XWYVYVGbGfGGGs",(0x5a),5)) .. (Ap2[7]("fbYXeYsVGVDWAe",(0x5a),5)) .. (Ap2[7]("XRYDfeDWGXGbDD",(0x5a),5))),((Ap2[7]("fsAefWfqYbsGXeYsYGYbYX",(0x4c),5))),((Ap2[7]("DXDqGtGbseRzGVscsetRRz",(0x6),2))),((Ap2[7]("RVtXWRRfbftVzXzRzDAtAtfR",(0x4),1))),((Ap2[7]("zcWcRczccWXVDtccsczR",(0x30),3))),((Ap2[7]("cVWRWeWGWWqtAqqXqXqXAA",(0x9e),2))),
((Ap2[7]("sDezeWXszVcsfAAWRDVV",(0xb6),3))),((Ap2[7]("tXWfVstAzD",(0x1f),1)) .. (Ap2[7]("WRWGbRbczW",(0x1f),1)) .. (Ap2[7]("zfcAVtVqqV",(0x1f),1)) .. (Ap2[7]("WRRcbW",(0x1f),1))),((Ap2[7]("WGWWbtbtVYqGqGAAfWzVzVzVYq",(0x81),2)))};
end
ChooseMonDropdown=pUAM.MainTab:Dropdown({
Title=((Ap2[7]("WRqWtbVXzGRAXGAGWf",(0x5c),2))),
Values=tableMon,
Value=_G.Settings.Main[((Ap2[7]("XAYRYXYbYGfsYGGcARsRGWGz",(0x55),5)))],
Callback=function(AH7N)
_G.Settings.Main[((Ap2[7]("GceYeteDcVtzcVcAVYRYtfts",(0x79),5)))]=AH7N;
(getgenv()).SaveSetting();
end
});
AutoMonFarmToggle=pUAM.MainTab:Toggle({
Title=((Ap2[7]("bWfAAfVVfVYDqbDqYDzReGDX",(0xaf),4))),
Value=_G.Settings.Main[((Ap2[7]("AAAWXYVqfDDYfRYtXWefsAsWGX",(0xe8),6)))],
Callback=function(_QPsA)
_G.Settings.Main[((Ap2[7]("XzqXqezXDDYfXVXAXWGVfGAtAq",(0x4c),4)))]=_QPsA;
StopTween(_G.Settings.Main[((Ap2[7]("AbYGsttsttAXXetVbXeVffARfY",(0xd9),3)))]);
(getgenv()).SaveSetting();
end
});
if(((1797*3447+4)%95)>=0x5f)then end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Main[((Ap2[7]("bVcqRDRqXYqAbWWzbcAWzfVeVb",(0xa),4)))]then
pcall(function()
if(game:GetService(((Ap2[7]("ecsYsWsfsstetecXRz",(0xf2),2))))).Enemies:FindFirstChild(_G.Settings.Main[((Ap2[7]("bDWsWGbAbtWbVXVeAzzsVRqX",(0x13),4)))])then
for EYD,_ZZn in pairs((game:GetService(((Ap2[7]("qAbeqqqDzAXGXcftYW",(0x3c),1))))).Enemies:GetChildren())do
if _ZZn.Name==_G.Settings.Main[((Ap2[7]("btqWqVAAXDYqYtYDAfeWseeY",(0x57),1)))]then
if _ZZn:FindFirstChild(((Ap2[7]("ARYtfsfzfWGXeAfV",(0x2),6))))and _ZZn:FindFirstChild(((Ap2[7]("etetsssesRsq",(0xee),5)) .. (Ap2[7]("DcscDtstsWeG",(0xee),5)) .. (Ap2[7]("sXsbetef",(0xee),5))))and
_ZZn.Humanoid.Health>(0x279-0x279)then
repeat
(game:GetService(((Ap2[7]("zeVtqDXDzsqzzXXYXVAX",(0x44),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("bscGRYzAszAqRzRcesfDtfRAzzYVtt",(0x42),3)))]);
_ZZn.Humanoid.WalkSpeed=(0xb8-0xb8);
PosMon=_ZZn.HumanoidRootPart.CFrame;
MonFarm=_ZZn.Name;
_ZZn.HumanoidRootPart.Size=Vector3.new(((1+0x29d)-0x29d),(0x21-0x20),(0x289-0x288));
TweenPlayer(_ZZn.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Main[((Ap2[7]("ssDeDDDYXReADGGfsffWGGsRsb",(0x63),5)))]or(not _ZZn.Parent)or _ZZn.Humanoid.Health<=(0x98-0x98);
end
end
end
end
end);
end
end
end);
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xf268) end
BossSection=pUAM.MainTab:Section({
Title=((Ap2[7]("YYYWfXYbtReDbR",(0x12),6))),
TextXAlignment=((Ap2[7]("zsbWbsqX",(0x37),1)))
});
if(((2773*3357+5)%92)==0x20)then end
BossStatusParagraph=pUAM.MainTab:Paragraph({
Title=((Ap2[7]("qAqcGtfAXqsDXcAYAszf",(0x46),6))),
Desc=((Ap2[7]("AtfAAc",(0x91),2)))
});
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if(game:GetService(((Ap2[7]("WbbtVGVfbc",(0x80),6)) .. (Ap2[7]("WsbAVcbzVR",(0x80),6)) .. (Ap2[7]("WDbqVDqYbR",(0x80),6)) .. (Ap2[7]("VfVq",(0x80),6))))):FindFirstChild(_G.Settings.Main[((Ap2[7]("XbfsYcGVDteRsDeXVsRtWYRfWX",(0x93),1)))])or
(game:GetService(((Ap2[7]("GAfqDXDbDcGAeGeteW",(0xa4),4))))).Enemies:FindFirstChild(_G.Settings.Main[((Ap2[7]("cebXWWtszWXczfWbeszAfWXGcb",(0x56),3)))])then
BossStatusParagraph:SetDesc(((Ap2[7]("zDcYeeXRGsDYYAXYYV",(0xdf),1))));
else
BossStatusParagraph:SetDesc(((Ap2[7]("ARGVDffYGbYDDtYcXD",(0xf6),1))));
end
end);
end
end);
if(((3698*1785+4)%42)==0x15)then end
if World1 then
tableBoss={((Ap2[7]("AqYzYAeA",(0x59),5)) .. (Ap2[7]("XVYtfeYt",(0x59),5)) .. (Ap2[7]("YeYWYGeA",(0x59),5)) .. (Ap2[7]("XAYqYRYe",(0x59),5))),((Ap2[7]("sRGRGXDVGG",(0x62),5))),((Ap2[7]("zfqzXGAt",(0x87),2))),((Ap2[7]("AqYcGWXbGfsseDcbtqRb",(0x9f),1))),((Ap2[7]("zqzXzWzqDtYbXqXRAfXzYGAz",(0x50),4))),((Ap2[7]("eeDGeGeqctcq",(0xc1),1))),((Ap2[7]("GcWcGcetecVRVVececzcAczW",(0x30),3))),((Ap2[7]("fXYbDWfX",(0x1a),6))),
((Ap2[7]("VDqeVbqbqzzzYcGAAsAYAzYbDs",(0x64),2))),((Ap2[7]("eWtYtteqDWRYcqWfWsbWbRWX",(0x8d),6))),((Ap2[7]("VXzGDtbbfXYe",(0xac),3))),((Ap2[7]("GceVDqfXtWtstzRYWYRqRf",(0xa8),6))),((Ap2[7]("WqtctAWcWWVW",(0xf5),1))),((Ap2[7]("fzfefRfbfDtWeWfVDRGRGYGG",(0x8e),4)))};
elseif World2 then
tableBoss={((Ap2[7]("qcbcVebzVYVtqs",(0x29),4))),((Ap2[7]("ecGfDWGVGRGf",(0xaf),4))),((Ap2[7]("RcGtqcscYczW",(0x60),3))),((Ap2[7]("qqbtbqYAzfVDqzqs",(0x2e),4))),((Ap2[7]("YDYGRfDfzXfAVbAWfbXVzRtWcW",(0x51),3))),((Ap2[7]("teGceAeGstsqbsRccXtetsczcbcb",(0xc5),4))),((Ap2[7]("DDsXWRGssXAVYsDfqq",(0x55),3))),((Ap2[7]("cGRcWARRVD",(0xd5),2))),
((Ap2[7]("cXGzsRsGtXsbtR",(0xcd),4)) .. (Ap2[7]("eVWecYsVtXbRRq",(0xcd),4)) .. (Ap2[7]("eVecsYeqtDsq",(0xcd),4))),((Ap2[7]("DtGbGteRsAcYbDtetqcXRb",(0xf8),2)))};
elseif World3 then
tableBoss={((Ap2[7]("GeVGcXVqzc",(0x33),3))),((Ap2[7]("etWtqcbtAtccYWRVccqcYcRcRtGW",(0x30),3))),((Ap2[7]("XAzsVbtfzcXzssszeAssGVGA",(0x1a),3))),((Ap2[7]("sYGcDzGX",(0xb1),4)) .. (Ap2[7]("GDGAGARD",(0xb1),4)) .. (Ap2[7]("sXDqGRGD",(0xb1),4)) .. (Ap2[7]("DVGcGAGX",(0xb1),4))),((Ap2[7]("XzzAzRqW",(0x4d),4)) .. (Ap2[7]("VVqVzGqW",(0x4d),4)) .. (Ap2[7]("qGfeXWzs",(0x4d),4)) .. (Ap2[7]("VzzGqszW",(0x4d),4))),
((Ap2[7]("RXRqRbbYWVWVbb",(0xe),4)) .. (Ap2[7]("RXWezbbVWDWebW",(0xe),4)) .. (Ap2[7]("zYVARVRzWc",(0xe),4))),((Ap2[7]("YfAqYWYWfAGW",(0x51),2))),((Ap2[7]("YzAWcGbADRDDRDYVestftz",(0x45),3))),((Ap2[7]("XWYDYcGRAbetDfGeGGDf",(0xda),5)))};
end
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xedee) end
ChooseBossDropdown=pUAM.MainTab:Dropdown({
Title=((Ap2[7]("DzWVWceAbARtzDqbqVzY",(0x34),4))),
Values=tableBoss,
Value=_G.Settings.Main[((Ap2[7]("WAWtbfzsYXqfqcqAzczqzqXbYG",(0x80),2)))],
Callback=function(a6i4)
_G.Settings.Main[((Ap2[7]("cGVbbXzRzAzAAVXzsqAfYWDDGc",(0x2c),1)))]=a6i4;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][2])~=273819350 then error(0x74fb) end
AutoFarmBossToggle=pUAM.MainTab:Toggle({
Title=((Ap2[7]("eAzWbGtsVzqXVqReceseettccq",(0x69),1))),
Desc=((Ap2[7]("btVffAqGqeDVXzXVeczqXsXbXt",(0x51),6)) .. (Ap2[7]("zqzcfWVqXDGeYAXbsXfqYDtq",(0x51),6))),
Value=_G.Settings.Main[((Ap2[7]("XtqttcfWWVtcVttcGWVVtcGtqtDW",(0xa0),3)))],
Callback=function(zPmU)
_G.Settings.Main[((Ap2[7]("stsztRWqqsRARfWWVVXRbYbDbRXG",(0xb2),2)))]=zPmU;
StopTween(_G.Settings.Main[((Ap2[7]("zDbGbWVGYcXtzYqezXDYYGzVzqXf",(0x31),4)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Main[((Ap2[7]("ztbXqcefeVDActzAeWfGRcbXztbf",(0x28),3)))]then
pcall(function()
if(game:GetService(((Ap2[7]("YGAYADYXAVYGfcfbfz",(0x78),4))))).Enemies:FindFirstChild(_G.Settings.Main[((Ap2[7]("zAqDqYqqzGqczVXfDbYzXsXtXV",(0x40),4)))])then
for NJtU,dgb in pairs((game:GetService(((Ap2[7]("ebDAGfszsDtRtbtfWe",(0xb7),1))))).Enemies:GetChildren())do
if dgb.Name==_G.Settings.Main[((Ap2[7]("zzzYzXzbXfzsXWAAGRfVAGAeAW",(0x4e),4)))]then
if dgb:FindFirstChild(((Ap2[7]("bzVVqbzDzXXGAezY",(0x4d),6))))and dgb:FindFirstChild(((Ap2[7]("ezsssfttccsG",(0xca),6)) .. (Ap2[7]("sDsttAeVttce",(0xca),6)) .. (Ap2[7]("tetVtGsV",(0xca),6))))and
dgb.Humanoid.Health>(0x1e3-0x1e3)then
repeat
(game:GetService(((Ap2[7]("WGWbbWqAqeqYVczVXVzf",(0x56),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("GecVtsWWWYWXVYbqWVbsqeAsAcffYA",(0xed),1)))]);
dgb.Humanoid.WalkSpeed=((0+0x88)-0x88);
dgb.HumanoidRootPart.Size=Vector3.new((0x1ce-0x1cd),(0x2de-0x2dd),((1+0x270)-0x270));
TweenPlayer(dgb.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Main[((Ap2[7]("czRtRVtcsXbeVDbbWRcVzGXfXVqY",(0x56),6)))]or(not dgb.Parent)or dgb.Humanoid.Health<=(0xe0-0xe0);
end
end
end
elseif(game:GetService(((Ap2[7]("bAAceXWcGY",(0x88),3)) .. (Ap2[7]("AAtcYXzcDA",(0x88),3)) .. (Ap2[7]("DAztcARtDY",(0x88),3)) .. (Ap2[7]("WcXA",(0x88),3))))):FindFirstChild(_G.Settings.Main[((Ap2[7]("WcbYbsRftRVsqAzczAzbXbXqXG",(0x45),6)))])then
TweenPlayer(
((game:GetService(((Ap2[7]("YAYGYtfRGD",(0x52),2)) .. (Ap2[7]("YeYbYDfqDf",(0x52),2)) .. (Ap2[7]("YcAzYcYWGf",(0x52),2)) .. (Ap2[7]("fRfz",(0x52),2))))):FindFirstChild(_G.Settings.Main[((Ap2[7]("VAARAXAbAGXsAGXcDRYGXWAYYV",(0xbd),5)))])).HumanoidRootPart
.CFrame*CFrame.new((0x3*0x1+0x2),(0xa*0x1+0x0),(0x31d-0x31b)));
end
end);
end
end
end);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xd55b) end
AutoFarmAllBossToggle=pUAM.MainTab:Toggle({
Title=((Ap2[7]("XqGqeeGRftXVsqAezqcsbc",(0xc),1)) .. (Ap2[7]("GVfzDGfzGDfcAAqcAAXYAs",(0xc),1))),
Value=_G.Settings.Main[((Ap2[7]("tcGReXeRWq",(0xc6),4)) .. (Ap2[7]("tDeqeYebWq",(0xc6),4)) .. (Ap2[7]("tcefetWccb",(0xc6),4)) .. (Ap2[7]("GWGbeA",(0xc6),4)))],
Callback=function(LvO)
_G.Settings.Main[((Ap2[7]("AcqRRGzcsqtX",(0x6b),3)) .. (Ap2[7]("WWzbGAetXqtY",(0x6b),3)) .. (Ap2[7]("DRVzRGcRYWGY",(0x6b),3)))]=LvO;
StopTween(_G.Settings.Main[((Ap2[7]("YcAXAefX",(0xca),5)) .. (Ap2[7]("DtYfXfYV",(0xca),5)) .. (Ap2[7]("XGDGYfff",(0xca),5)) .. (Ap2[7]("XDDGYXfX",(0xca),5)) .. (Ap2[7]("AWAe",(0xca),5)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Main[((Ap2[7]("sqtbceeW",(0xcd),6)) .. (Ap2[7]("tAscesDR",(0xcd),6)) .. (Ap2[7]("sWGcDAcs",(0xcd),6)) .. (Ap2[7]("sqGRDAce",(0xcd),6)) .. (Ap2[7]("cDcV",(0xcd),6)))]then
pcall(function()
for k2taK,OffQ in pairs(tableBoss)do
if(game:GetService(((Ap2[7]("WWtecDttcfRVWWWDWA",(0x8),5))))).Enemies:FindFirstChild(OffQ)then
for yPO,ZHOd in pairs((game:GetService(((Ap2[7]("YesAXtzYzWAGGVRsGV",(0xd7),3))))).Enemies:GetChildren())do
if ZHOd.Name==OffQ then
if ZHOd:FindFirstChild(((Ap2[7]("cRcbcVRGWcWDWfqs",(0xc9),2))))and ZHOd:FindFirstChild(((Ap2[7]("GeeqsGsD",(0xef),5)) .. (Ap2[7]("sXsDsAsA",(0xef),5)) .. (Ap2[7]("DbsDsseA",(0xef),5)) .. (Ap2[7]("DqsReReA",(0xef),5))))and
ZHOd.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Ap2[7]("fGezVcYYAbesAYzWDDYb",(0xf6),3))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("zeqcqszfzRqqXYXtGAAzAeAzAGAWYA",(0x45),4)))]);
ZHOd.Humanoid.WalkSpeed=(0x0-0x0);
ZHOd.HumanoidRootPart.Size=Vector3.new((0x49-0x48),(0x13-0x12),(0x2c3-0x2c2));
TweenPlayer(ZHOd.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Main[((Ap2[7]("VVzRzeARDtAVYzffGc",(0x56),1)) .. (Ap2[7]("WbbqqqAcDtAcYAfYDs",(0x56),1)))]or(not ZHOd.Parent)or
ZHOd.Humanoid.Health<=(0x12e-0x12e);
end
end
end
elseif(game:GetService(((Ap2[7]("ztztqXqz",(0x48),1)) .. (Ap2[7]("bfzqzAzs",(0x48),1)) .. (Ap2[7]("bzzcbfzs",(0x48),1)) .. (Ap2[7]("bGqzzAqD",(0x48),1)) .. (Ap2[7]("bz",(0x48),1))))):FindFirstChild(OffQ)then
TweenPlayer(((game:GetService(((Ap2[7]("VRqXzYAfAGARAsXsAG",(0x3a),5)) .. (Ap2[7]("qbVezeAXXqAtAAAe",(0x3a),5))))):FindFirstChild(OffQ)).HumanoidRootPart
.CFrame*CFrame.new((0x91-0x8c),(0xa*0x1+0x0),(0x33c-0x33a)));
end
end
end);
end
end
end);
EliteHunterSection=pUAM.OthersTab:Section({
Title=((Ap2[7]("GYfARXsDGsWVcbccVs",(0x7),6))),
TextXAlignment=((Ap2[7]("fbfsfzYz",(0x14),6)))
});
if(((2090*4026+3)%94)==0x25)then end
EliteHunterParagraph=pUAM.OthersTab:Paragraph({
Title=((Ap2[7]("tDqDzsVDRDcfzfttGAXRGqsGYAfWXY",(0x8f),1))),
Desc=((Ap2[7]("ectVtX",(0xb3),4)))
});
if(((808*3698+4)%35)>=0x23)then end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if(game:GetService(((Ap2[7]("qzzYXDAq",(0x88),2)) .. (Ap2[7]("qsXAXeXs",(0x88),2)) .. (Ap2[7]("qsXzXGXW",(0x88),2)) .. (Ap2[7]("zDXAzsXA",(0x88),2)) .. (Ap2[7]("XW",(0x88),2))))):FindFirstChild(((Ap2[7]("DDDRDcGAeYDe",(0xf5),6))))or
(game:GetService(((Ap2[7]("DbsDsDcWtfWq",(0xd4),1)) .. (Ap2[7]("szeGeAcfWcRc",(0xd4),1)) .. (Ap2[7]("sAefeGcXtz",(0xd4),1))))):FindFirstChild(((Ap2[7]("WbWebWbtVbVzXs",(0xad),2))))or
(game:GetService(((Ap2[7]("qRVXbYbfbG",(0xa2),5)) .. (Ap2[7]("VWVDbebRbt",(0xa2),5)) .. (Ap2[7]("qWbAVVVVbV",(0xa2),5)) .. (Ap2[7]("VzVX",(0xa2),5))))):FindFirstChild(((Ap2[7]("GDfbGAGsDz",(0xa5),4))))or
(game:GetService(((Ap2[7]("qebWqGqAXqXXXYfGYb",(0x41),1))))).Enemies:FindFirstChild(((Ap2[7]("YVYsbAzWeGWV",(0x6),3))))or
(game:GetService(((Ap2[7]("YVqcGGRXfbVczDbAqq",(0x64),3))))).Enemies:FindFirstChild(((Ap2[7]("qcGtscAcRcYcsW",(0xc0),3))))or
(game:GetService(((Ap2[7]("YbfffRGYGqGzezsGee",(0xe8),6))))).Enemies:FindFirstChild(((Ap2[7]("eXsVseAYDz",(0xe5),3))))then
EliteHunterParagraph:SetDesc(((Ap2[7]("sXYbWtebGbYVDWetqq",(0x6f),3))));
else
EliteHunterParagraph:SetDesc(((Ap2[7]("VWqRcfqAzfRszDqRWV",(0x55),2))));
end
end);
end
end);
EliteHunterProgressParagraph=pUAM.OthersTab:Paragraph({
Title=((Ap2[7]("bzbYcqqzVYWXzGYebsXffXVRXWAqzX",(0x21),2))),
Desc=((Ap2[7]("cqqbzs",(0x22),1)))
});
spawn(function()
while wait()do
pcall(function()
if World1 or World2 then
EliteHunterProgressParagraph:SetDesc(((Ap2[7]("eXzsbAWeVYzcVYWeWGzDWWszXzecst",(0x6d),1))));
elseif World3 then
EliteHunterProgressParagraph:SetDesc((game:GetService(((Ap2[7]("qGzVzfzqXVAcYeYDAR",(0x2f),6)) .. (Ap2[7]("qqzczbAeAbYRAYYb",(0x2f),6))))).Remotes.CommF_:InvokeServer(
((Ap2[7]("qAVVzGztXtqDXRYYYXYbXq",(0x2e),6))),((Ap2[7]("XeXzXRYXAqYzfWYY",(0x25),6)))));
end
end);
end
end);
if(((2326*1504+2)%43)>=0x2b)then end
AutoEliteHunterToggle=pUAM.OthersTab:Toggle({
Title=((Ap2[7]("VYRRtRzetbGA",(0xb8),1)) .. (Ap2[7]("VzRGcszDWDDs",(0xb8),1)) .. (Ap2[7]("VYRecAzGteGf",(0xb8),1))),
Desc=((Ap2[7]("zqfXfzRzceDVefXeqWDXWcqcqsbWDs",(0xe6),3))),
Value=_G.Settings.Farm[((Ap2[7]("RtDVtWtRzR",(0x11),3)) .. (Ap2[7]("zbzbGRAWWR",(0x11),3)) .. (Ap2[7]("qVGVcWGcqb",(0x11),3)) .. (Ap2[7]("zRWt",(0x11),3)))],
Callback=function(_SR11p)
_G.Settings.Farm[((Ap2[7]("GDYGYWfGtc",(0x91),4)) .. (Ap2[7]("GXYqfefXDD",(0x91),4)) .. (Ap2[7]("sGGYYRfefG",(0x91),4)) .. (Ap2[7]("fXYt",(0x91),4)))]=_SR11p;
StopTween(_G.Settings.Farm[((Ap2[7]("XtDcGWDV",(0xa9),1)) .. (Ap2[7]("ecscDfDW",(0xa9),1)) .. (Ap2[7]("fVGcXzeR",(0xa9),1)) .. (Ap2[7]("fbGYGWDs",(0xa9),1)) .. (Ap2[7]("fW",(0xa9),1)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x6d1c) end
AutoEliteHunterHopToggle=pUAM.OthersTab:Toggle({
Title=((Ap2[7]("ARfYtGGWetRYeWGeWRtteqVt",(0x7),6)) .. (Ap2[7]("fsAetGGcfbRYtAsqWbcGezVG",(0x7),6))),
Desc=((Ap2[7]("ARsVDzfXDtXfGDftfzeqbGzctGqfzq",(0xf3),1))),
Value=_G.Settings.Farm[((Ap2[7]("XzfVecYAYfYceD",(0x53),2)) .. (Ap2[7]("XVXVDAsXfYYRfb",(0x53),2)) .. (Ap2[7]("XWAfDAsXYGfcfA",(0x53),2)))],
Callback=function(ORpg2)
_G.Settings.Farm[((Ap2[7]("WbtVcfcVzAVA",(0xf9),4)) .. (Ap2[7]("cAcccfRszAbq",(0xf9),4)) .. (Ap2[7]("ttcDcfRsczze",(0xf9),4)) .. (Ap2[7]("WGcfcs",(0xf9),4)))]=ORpg2;
StopTween(_G.Settings.Farm[((Ap2[7]("eYefsVcfbzRs",(0xcf),1)) .. (Ap2[7]("DzszsVccbzRR",(0xcf),1)) .. (Ap2[7]("GestsVcccVbY",(0xcf),1)) .. (Ap2[7]("eWscsc",(0xcf),1)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x1825) end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[((Ap2[7]("cbbttXtYttbf",(0xf4),2)) .. (Ap2[7]("ccbttRtYcDct",(0xf4),2)) .. (Ap2[7]("setRtYtztz",(0xf4),2)))]and World3 then
pcall(function()
local TMIlU=(game:GetService(((Ap2[7]("GtDAGAfqGsDzGf",(0xa4),4))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text;
if(game:GetService(((Ap2[7]("tftRcARcWGWebebbWV",(0x91),6))))).Enemies:FindFirstChild(((Ap2[7]("AtAqAVYGfeAR",(0x21),6))))or
(game:GetService(((Ap2[7]("RAteRqRDWAbGbcztqW",(0xfc),1))))).Enemies:FindFirstChild(((Ap2[7]("beARAVAsAYXAAG",(0xbd),5))))or
(game:GetService(((Ap2[7]("AcYXYsfzDWDbGbeYGf",(0xfb),6))))).Enemies:FindFirstChild(((Ap2[7]("VeWqVfVcVA",(0x27),4))))then
if(game:GetService(((Ap2[7]("WzbsbfqXVAqGVY",(0x75),6))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((2<1))then
TweenPlayer(CFrame.new(-(5418.892578125+0x1-0x1),(313.74130249023*1.0),-(2826.2260742188+0x1-0x1)));
if(Vector3.new((-(5418.892578125+0x0)),(313.74130249023+0x0),(-(2826.2260742188+0x1-0x1)))-
(game:GetService(((Ap2[7]("GDeVcztYcVtstA",(0x7c),5))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x3*0x1+0x0)then
(game:GetService(((Ap2[7]("AAGfGcsX",(0xaf),1)) .. (Ap2[7]("YRGGDtet",(0xaf),1)) .. (Ap2[7]("YeGYsRet",(0xaf),1)) .. (Ap2[7]("YbDDDtsW",(0xaf),1)) .. (Ap2[7]("Ye",(0xaf),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("cfWzWcWcRztzWARzbRVqbR",(0x13),5))));
end
elseif(game:GetService(((Ap2[7]("RGGRfqbDYtqzAA",(0xeb),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((2-1)==0x1))then
if string.find(TMIlU,((Ap2[7]("VGVWVRqYzfVs",(0x64),6))))or string.find(TMIlU,((Ap2[7]("WYAeftYVXqffze",(0x4d),3))))or
string.find(TMIlU,((Ap2[7]("VcVGVzztqD",(0x68),6))))then
if(game:GetService(((Ap2[7]("cYsztAtVtRcYReRcRb",(0xe5),4))))).Enemies:FindFirstChild(((Ap2[7]("YRXtfGYGGeDY",(0x84),1))))or
(game:GetService(((Ap2[7]("YtfAfRfYfeDGDGDzeq",(0x33),2))))).Enemies:FindFirstChild(((Ap2[7]("AXRYtYqGGDVstD",(0x3f),3))))or
(game:GetService(((Ap2[7]("DWftfRDeDfDWGzeYeG",(0x9e),4))))).Enemies:FindFirstChild(((Ap2[7]("YtfbDYfcGV",(0x46),2))))then
for TM3,_mUEH in pairs((game:GetService(((Ap2[7]("RcWXWsbzVWVbqbzYqf",(0x6b),6))))).Enemies:GetChildren())do
if _mUEH.Name==((Ap2[7]("WqcqRWRzRRRb",(0xfe),4)))or _mUEH.Name==((Ap2[7]("RWtzctcXczceRt",(0xeb),4)))or _mUEH.Name==((Ap2[7]("eVDsGXDqDY",(0xe2),5)))then
if _mUEH:FindFirstChild(((Ap2[7]("qbqYqsAbAqXbfzYV",(0x4e),1))))and _mUEH:FindFirstChild(((Ap2[7]("cDRbWWWY",(0x90),5)) .. (Ap2[7]("WYWeWzWs",(0x90),5)) .. (Ap2[7]("tqWeWcRs",(0x90),5)) .. (Ap2[7]("tbWtRDRs",(0x90),5))))and
_mUEH.Humanoid.Health>(0x1a8-0x1a8)then
repeat
(game:GetService(((Ap2[7]("zbXfAYYtYVYcYXDDGDfR",(0xf),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("YDAsAGYAYtAbfXfeszDVDDDVDfDcDz",(0x73),4)))]);
_mUEH.Humanoid.WalkSpeed=((0+0x34a)-0x34a);
_mUEH.HumanoidRootPart.Size=Vector3.new((0x1e4-0x1e3),(0x6a-0x69),(0x12e-0x12d));
TweenPlayer(_mUEH.HumanoidRootPart.CFrame*Pos);
Attack();
until _G.Settings.Farm[((Ap2[7]("RbcGRsRcccqc",(0x5),1)) .. (Ap2[7]("tAtcRsRfccqD",(0x5),1)) .. (Ap2[7]("cttqRsRfbW",(0x5),1)))]==(((0x1-0x1)==0x2))or _mUEH.Humanoid.Health<=
(0x277-0x277)or(not _mUEH.Parent);
end
end
end
end
end
end
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Farm[((Ap2[7]("cbRGWsVctc",(0x15),1)) .. (Ap2[7]("ctWbRRbYbb",(0x15),1)) .. (Ap2[7]("zVctWeVtVV",(0x15),1)) .. (Ap2[7]("WtRYqfzqbe",(0x15),1)) .. (Ap2[7]("RV",(0x15),1)))]and World3 then
pcall(function()
if _G.Settings.Farm[((Ap2[7]("bzzDXXXt",(0x64),1)) .. (Ap2[7]("RqbDAtXq",(0x64),1)) .. (Ap2[7]("zRqDGDYz",(0x64),1)) .. (Ap2[7]("zWqzXXXY",(0x64),1)) .. (Ap2[7]("zb",(0x64),1)))]then
if not(game:GetService(((Ap2[7]("cVRtWeRRbVbWVcVeVs",(0x19),5))))).Enemies:FindFirstChild(((Ap2[7]("bWVAVXVtqcbV",(0x6e),6))))and
(not(game:GetService(((Ap2[7]("DYYzfAfVfRDYGeGcGb",(0x95),4))))).Enemies:FindFirstChild(((Ap2[7]("RzWWWXRRVfVtzt",(0x7),1)))))and
(not(game:GetService(((Ap2[7]("RfRbWGRVWAbXbXbRqc",(0xb8),2))))).Enemies:FindFirstChild(((Ap2[7]("RfczRcbYRq",(0x9e),6)))))then
Hop();
end
end
end);
end
end
end);
if(((3891*354+4)%82)==0x41)then end
BoneFarmSection=pUAM.OthersTab:Section({
Title=((Ap2[7]("YGfbXYDeDWAfDbtYYb",(0xe7),2))),
TextXAlignment=((Ap2[7]("ADGtszVX",(0xeb),3)))
});
if(((2309*3847+6)%65)==0x12)then end
local _ODJoc={((Ap2[7]("bVAszcfDbbAAAVbssc",(0xe8),3))),((Ap2[7]("RYbXebcVRDtYbtqecGzGVARb",(0x68),2)))};
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x9bf4) end
BoneFarmMethodDropdown=pUAM.OthersTab:Dropdown({
Title=((Ap2[7]("RbXzesYzebYszXWVbeqAqR",(0x8b),3)) .. (Ap2[7]("btYsbcRcVDYectADWszq",(0x8b),3))),
Values=_ODJoc,
Value=_G.Settings.Farm[((Ap2[7]("qWVXVqbRbzVVbfbstXVzzGzczA",(0xa2),5)) .. (Ap2[7]("ctzfVfVVbAtcqWbeVDzGzGzf",(0xa2),5)))],
Callback=function(SXHj)
_G.Settings.Farm[((Ap2[7]("GYcAtWWzRqWDVe",(0xf1),1)) .. (Ap2[7]("eGVDRGWGRfRGcf",(0xf1),1)) .. (Ap2[7]("DscGcGWsqVtVVe",(0xf1),1)) .. (Ap2[7]("sGcbttWq",(0xf1),1)))]=SXHj;
(getgenv()).SaveSetting();
end
});
BoneCountParagraph=pUAM.OthersTab:Paragraph({
Title=((Ap2[7]("sAVAWbtXbzqs",(0x53),4)) .. (Ap2[7]("eqWYWctAbsWb",(0x53),4)) .. (Ap2[7]("sAbsWAsVqDqA",(0x53),4))),
Desc=((Ap2[7]("VcbAsV",(0x66),3)))
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x16c6) end
spawn(function()
while wait()do
pcall(function()
local EMpoh=GetCountMaterials(((Ap2[7]("cVsGsWtctX",(0xdb),4))));
BoneCountParagraph:SetDesc(tostring(EMpoh));
end);
end
end);
AutoFarmBoneToggle=pUAM.OthersTab:Toggle({
Title=((Ap2[7]("zcVzYeVAcDWzszezcDYsftYVzbDAcY",(0xe3),3))),
Desc=((Ap2[7]("sWDRDbRWbzAWqbWqVeDYcYfGeeYGWX",(0x11),3))),
Value=_G.Settings.Farm[((Ap2[7]("VYzfXVXfszADYDDRDefqGfeWcctz",(0x5f),1)))],
Callback=function(ILRb)
_G.Settings.Farm[((Ap2[7]("tWWYWXRqcqzVVcbsVztzqqbebtbe",(0x99),5)))]=ILRb;
StopTween(_G.Settings.Farm[((Ap2[7]("qczWXGqAbtAqYbYDAYzGDVGWeGfR",(0xfe),6)))]);
(getgenv()).SaveSetting();
end
});
BonePos=CFrame.new(-(9506.234375+0x1-0x1),(172.130615234375+0x1-0x1),(6117.0771484375+0x1-0x1));
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[((Ap2[7]("sDtecXebGfRXRRbYWRbGVGVsbq",(0x7c),6)) .. (Ap2[7]("sbcXcYRsRAcYeqbDVYbRWtcW",(0x7c),6)))]==((Ap2[7]("qAbqtztsAbGbYsXXfVeeRYVR",(0x6b),3)))and _G.Settings.Farm[((Ap2[7]("bGbWfADGzcDfXtVzXszzeAsecbsA",(0x9a),3)))]and World3 then
pcall(function()
if(game:GetService(((Ap2[7]("WzbtVAbcbVVbVbqeXG",(0x9c),2))))).Enemies:FindFirstChild(((Ap2[7]("XqADAeYbYbfRfWGRcDDVGXGReqsYtb",(0x1a),2))))or
(game:GetService(((Ap2[7]("zGzXqqzYqGqfzAqqqz",(0x2d),5))))).Enemies:FindFirstChild(((Ap2[7]("GGfVfGDsDsGfczeRGReAsAezst",(0x9d),4))))or
(game:GetService(((Ap2[7]("sAsRtfsWsztqtqctWs",(0xea),2))))).Enemies:FindFirstChild(((Ap2[7]("RbcXtVcXceRXRWzfbGRqRVWW",(0xec),4))))or
(game:GetService(((Ap2[7]("GYGceXsttDtGcGcWtb",(0xc2),6))))).Enemies:FindFirstChild(((Ap2[7]("VRqVzDzfYYGeAcAzAtAzfDYVftGq",(0x4a),2))))then
for c78Wy,_UEeVb in pairs((game:GetService(((Ap2[7]("AfXXXYXqXWAfYsYRYV",(0x66),4))))).Enemies:GetChildren())do
if _UEeVb.Name==((Ap2[7]("bsqVAcXAAffResecDeDGszeftVtfWA",(0x5d),1)))or _UEeVb.Name==((Ap2[7]("GfsWsfcAtGWczAcqVtbszzzcqe",(0xd3),1)))or _UEeVb.Name==((Ap2[7]("YGYffXGftVGAGYGDGRefsYcR",(0x1a),2)))or
_UEeVb.Name==((Ap2[7]("RGtsRtRWWYbsbYzqRVbVXeXWfDfG",(0xfd),1)))then
if _UEeVb:FindFirstChild(((Ap2[7]("ssDsDtsceGcActtX",(0xb3),1))))and _UEeVb:FindFirstChild(((Ap2[7]("tGWGVqbszsqf",(0x25),1)) .. (Ap2[7]("RDRDqAbczezt",(0x25),1)) .. (Ap2[7]("cVRAbAVY",(0x25),1))))and
_UEeVb.Humanoid.Health>(0x171-0x171)then
repeat
(game:GetService(((Ap2[7]("etDYGReYDWGcGqDbDAsR",(0xe1),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("cGtttecYcctVRARszXWqWGWqWDWRbX",(0xe4),4)))]);
_UEeVb.Humanoid.WalkSpeed=(0x278-0x278);
PosMon=_UEeVb.HumanoidRootPart.CFrame;
MonFarm=_UEeVb.Name;
TweenPlayer(_UEeVb.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Farm[((Ap2[7]("qAcGVcbzRGWGftbVzfGAzctbVXGs",(0xbc),3)))]or(not _UEeVb.Parent)or _UEeVb.Humanoid.Health<=(0x27f-0x27f);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("zRXXXeAbAzfDsYfGfWffDWGXGXGqss",(0x2e),2)))]);
TweenPlayer(CFrame.new(-(9506.234375+0x0),(172.130615234375+0x0),(6117.0771484375+0x1-0x1)));
end
end);
end
end
end);
if(((2776*984+4)%15)>=0xf)then end
BoneQuestPos=CFrame.new(-(9516.99316+0x1-0x1),(172.017181*1.0),(6078.46533*1.0),(0x49-0x49),(0x0-0x0),-(0x5b-0x5a),((0+0x2a7)-0x2a7),((1+0x307)-0x307),(0x344-0x344),((1+0x6c)-0x6c),(0xcf-0xcf),(0x4c-0x4c));
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[((Ap2[7]("eqeAGzeWsY",(0xbd),4)) .. (Ap2[7]("DVeAesWXcf",(0xbd),4)) .. (Ap2[7]("GYGteeWXtz",(0xbd),4)) .. (Ap2[7]("eXGDGqWXtt",(0xbd),4)) .. (Ap2[7]("GbGYefeAsA",(0xbd),4)))]==((Ap2[7]("sGVYbXteWDWccDzDqY",(0x57),4)))and _G.Settings.Farm[((Ap2[7]("zGbDVRbDttqfbfqVzAWcVDzbzqqt",(0x24),5)))]and World3 then
pcall(function()
local fVzQy=(game:GetService(((Ap2[7]("GDeVcztYcVtstA",(0xfc),5))))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text;
if not string.find(fVzQy,((Ap2[7]("DYeeeVcYcDcqcsVAWVtDcVtc",(0x7b),5))))then
(game:GetService(((Ap2[7]("AVYffWcf",(0x49),3)) .. (Ap2[7]("cbfYGWYX",(0x49),3)) .. (Ap2[7]("cbAAYWqX",(0x49),3)) .. (Ap2[7]("RVfYDRDX",(0x49),3)) .. (Ap2[7]("qX",(0x49),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zebtzbzqqsAcXsXVfRYsDeGb",(0x3b),1))));
end
if(game:GetService(((Ap2[7]("fAfcDVDXGzGWsq",(0x2a),2))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x0==0x0)))then
TweenPlayer(BoneQuestPos);
if(BoneQuestPos.Position-
(game:GetService(((Ap2[7]("XAYtGeGfsteYsX",(0xa1),1))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((3+0x2b5)-0x2b5)then
(game:GetService(((Ap2[7]("DXfYYbfGfVDt",(0x8e),4)) .. (Ap2[7]("fAYffsfVGffs",(0x8e),4)) .. (Ap2[7]("YfYGfWfRDA",(0x8e),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("AbYDfcfXGWfzDteXGDsb",(0x29),2))),
((Ap2[7]("DtcfcWceRzcDWXWRVYVGqGVRbR",(0x75),6))),(0x228-0x227));
end
elseif(game:GetService(((Ap2[7]("DDRXbVftVGAAqq",(0x14),3))))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x1==0x0)))then
if(game:GetService(((Ap2[7]("AsWcbWYbDqsAfYcGbD",(0x4e),3))))).Enemies:FindFirstChild(((Ap2[7]("tbWqWRWRRXRAqbcRRVReRbVtbqVtVR",(0x8f),5))))or
(game:GetService(((Ap2[7]("GVecRGXXebAcYDRAVq",(0x54),3))))).Enemies:FindFirstChild(((Ap2[7]("sXsftAsVtYcqVzczczRWRGWcVV",(0xcf),2))))or
(game:GetService(((Ap2[7]("YzscffzbqeAAGRRGGb",(0xd6),3))))).Enemies:FindFirstChild(((Ap2[7]("sVsWttRWqGRcRRRbWYWWbRzY",(0xc2),2))))or
(game:GetService(((Ap2[7]("zYzcXXAtYDYGfGfWYb",(0x22),6))))).Enemies:FindFirstChild(((Ap2[7]("qDYWGADeDzYsqcezzDsRtAGeAVsX",(0x8a),3))))then
for bNlV,_zK4a in pairs((game:GetService(((Ap2[7]("AtAzYefqDRDWGWeAGY",(0xfc),6))))).Enemies:GetChildren())do
if _zK4a:FindFirstChild(((Ap2[7]("eqsbtWcftzRDWGcA",(0xae),6)) .. (Ap2[7]("sqtGsVsGRYReRzcW",(0xae),6))))and _zK4a:FindFirstChild(((Ap2[7]("YcYWYbfDDtDfDYse",(0x3a),2))))and
_zK4a.Humanoid.Health>((0+0x36f)-0x36f)then
if _zK4a.Name==((Ap2[7]("XzfGYAGcGWsYYzGAcqtVWsRWWGVWbc",(0x95),1)))or _zK4a.Name==((Ap2[7]("tVVVVAzfqfqsGffbfeYAGVGWDX",(0x31),1)))or _zK4a.Name==((Ap2[7]("stGbGWGbGqDDDcXsssDqeWss",(0x60),5)))or
_zK4a.Name==((Ap2[7]("YYXXAzXbAGAXXGfcsRARYAfbYffY",(0x45),5)))then
if string.find((game:GetService(((Ap2[7]("AYGcDceYeWsfts",(0xb0),1))))).LocalPlayer.PlayerGui.Main.Quest
.Container.QuestTitle.Title.Text,((Ap2[7]("RbtXtzWXWYWXWGzftfRYWzRW",(0x8a),5))))then
repeat
(game:GetService(((Ap2[7]("sGsbtWRAReRYccWVbVWf",(0x96),6))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("qqGsfVbGfRsXcbsAteYqfDbVzYcWGf",(0x99),3)))]);
AutoHaki();
PosMon=_zK4a.HumanoidRootPart.CFrame;
MonFarm=_zK4a.Name;
TweenPlayer(_zK4a.HumanoidRootPart.CFrame*Pos);
_zK4a.Humanoid.WalkSpeed=(0xbb-0xbb);
Attack();
until not _G.Settings.Farm[((Ap2[7]("cbeVsfsVVAWXcRtqctqRbVRGRWWc",(0xd9),4)))]or _zK4a.Humanoid.Health<=(0x0-0x0)or
(not _zK4a.Parent)or
(game:GetService(((Ap2[7]("XXYAYWfqYAffDV",(0x56),5))))).LocalPlayer.PlayerGui.Main.Quest.Visible==
(((1+1)==0x1));
end
end
end
end
end
end
end);
end
end
end);
AutoRandomSurpriseToggle=pUAM.OthersTab:Toggle({
Title=((Ap2[7]("bsYVXzVcfcYX",(0xab),4)) .. (Ap2[7]("beARYRVtYsXq",(0xab),4)) .. (Ap2[7]("bcfAYzVcYVYb",(0xab),4))),
Desc=((Ap2[7]("WRbAzWRsVzADqAVqfXAAqXDqAcXsee",(0x76),6))),
Value=_G.Settings.Farm[((Ap2[7]("XtARAsYWDAsRfYfDfRsG",(0x42),2)) .. (Ap2[7]("AYXWAbARYfYtYbGGtzDc",(0x42),2)))],
Callback=function(Gg4uX)
_G.Settings.Farm[((Ap2[7]("GteesXDG",(0xf3),6)) .. (Ap2[7]("GsGfDVYD",(0xf3),6)) .. (Ap2[7]("XcGzeRet",(0xf3),6)) .. (Ap2[7]("GceDsXGs",(0xf3),6)) .. (Ap2[7]("DqeGeDse",(0xf3),6)))]=Gg4uX;
StopTween(_G.Settings.Farm[((Ap2[7]("XfWXAAqqVbztXVWWRRqR",(0x1),3)) .. (Ap2[7]("RfbAeAVzzqVVRbbczzYt",(0x1),3)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[((Ap2[7]("zbWDWeWbzs",(0xc0),2)) .. (Ap2[7]("RVWzWbVXqe",(0xc0),2)) .. (Ap2[7]("RRRqVsAAbW",(0xc0),2)) .. (Ap2[7]("WsWXbAWzbt",(0xc0),2)))]then
(game:GetService(((Ap2[7]("GXcRtbcGcz",(0x7d),5)) .. (Ap2[7]("eAcqttcbcY",(0x7d),5)) .. (Ap2[7]("GAtWcftWcs",(0x7d),5)) .. (Ap2[7]("eGcR",(0x7d),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("YbXDXeXXAA",(0x47),5))),((Ap2[7]("RsWYqb",(0xca),2))),(0x2a2-0x2a1),((1+0x210)-0x210));
end
end
end);
end);
if Ap2[6](Ap2[10][2])~=273819350 then error(0xf456) end
PirateRaidSection=pUAM.OthersTab:Section({
Title=((Ap2[7]("XYfVqeYGfsztGXGfXqDGDqYD",(0xee),2))),
TextXAlignment=((Ap2[7]("fDDcGAsA",(0x3b),2)))
});
AutoPirateRaidToggle=pUAM.OthersTab:Toggle({
Title=((Ap2[7]("XeebDqAt",(0xea),4)) .. (Ap2[7]("eDDWAYDt",(0xea),4)) .. (Ap2[7]("fsXbGVee",(0xea),4)) .. (Ap2[7]("XeGADWAt",(0xea),4)) .. (Ap2[7]("esft",(0xea),4))),
Desc=((Ap2[7]("tAzqfqefYVAzseeqXbYecXVVGDGAXR",(0xab),3))),
Value=_G.Settings.Farm[((Ap2[7]("DVtRtetRztcW",(0xe6),1)) .. (Ap2[7]("eGtVcfcAWVqW",(0xe6),1)) .. (Ap2[7]("GqcqcWtA",(0xe6),1)))],
Callback=function(_hCa)
_G.Settings.Farm[((Ap2[7]("szDDGXstYRRV",(0xb4),1)) .. (Ap2[7]("GsDfDGefezVV",(0xb4),1)) .. (Ap2[7]("ebGXDVsf",(0xb4),1)))]=_hCa;
StopTween(_G.Settings.Farm[((Ap2[7]("fDsbfVGzfYRe",(0x4d),3)) .. (Ap2[7]("ffYttbXqDYYD",(0x4d),3)) .. (Ap2[7]("tVtqsfcs",(0x4d),3)))]);
(getgenv()).SaveSetting();
end
});
if(((2988*3557+2)%56)>=0x38)then end
function getPirateRaidEnemies()
local q6K=CFrame.new(-(5515.08301*1.0),(343.112762*1.0),-(3013.25171+0x0),(0.0679906458+0x1-0x1),(1.21971047e-8+0x0),
-(0.997685969+0x0),-(6.40159001e-8+0x1-0x1),(0x9-0x8),(7.86281706e-9*1.0),(0.997685969+0x1-0x1),(6.3333168e-8*1.0),(0.0679906458+0x0));
if(((2483*1826+5)%73)==0x3)then end
for V6u,NMX in pairs(game.Workspace.Enemies:GetChildren())do
if NMX:FindFirstChild(((Ap2[7]("XtDeDWsteYcXcWtA",(0xb2),1))))and NMX:FindFirstChild(((Ap2[7]("AAfcGYGf",(0x99),1)) .. (Ap2[7]("fsYfGeGe",(0x99),1)) .. (Ap2[7]("XWYfGXDe",(0x99),1)) .. (Ap2[7]("XcYVDVDe",(0x99),1))))and NMX.Humanoid.Health>(0x171-0x171)then
local upM=NMX.HumanoidRootPart.Position;
if(((1311*2766+6)%74)==0x45)then end
if(q6K.Position-upM).Magnitude<=((2000+0x384)-0x384)then
if NMX then
return NMX;
else
return((not(0x0==0x0)));
end
end
end
end
end
spawn(function()
while wait()do
if _G.Settings.Farm[((Ap2[7]("zDXDYDGWAfAGAWGe",(0x61),2)) .. (Ap2[7]("XYXDAfYceYYDAbfe",(0x61),2)))]then
pcall(function()
for Js49,trleQ in pairs(game.Workspace.Enemies:GetChildren())do
if trleQ:FindFirstChild(((Ap2[7]("YfYWfbYGGcDGsDsD",(0x87),1))))and trleQ:FindFirstChild(((Ap2[7]("qWzfXsXYXAfG",(0x7b),2)) .. (Ap2[7]("qezYzcAVAYAD",(0x7b),2)) .. (Ap2[7]("zDzVAGYV",(0x7b),2))))and trleQ.Humanoid.Health>(0x27-0x27)then
if trleQ.Name then
if getPirateRaidEnemies()then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(trleQ:FindFirstChild(((Ap2[7]("WtbVVqWR",(0x85),6)) .. (Ap2[7]("WWbcVtqX",(0x85),6)) .. (Ap2[7]("bWbzVtbD",(0x85),6)) .. (Ap2[7]("bWVYbRbY",(0x85),6))))).Position).Magnitude<=(0x1f40-0x1770)then
repeat
(game:GetService(((Ap2[7]("RttRceWeRcRARYWDWzbY",(0xf6),4))))).Heartbeat:wait();
Attack();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("sVXAGDWcGVAYbAGcYVcXXGVcYVAAce",(0x5c),3)))]);
TweenPlayer(trleQ.HumanoidRootPart.CFrame*Pos);
trleQ.HumanoidRootPart.Size=Vector3.new((0x10-0xf),((1+0x36f)-0x36f),(0x1d4-0x1d3));
trleQ.HumanoidRootPart.Transparency=(0x16-0x15);
trleQ.Humanoid.JumpPower=(0xa4-0xa4);
trleQ.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=trleQ.HumanoidRootPart.CFrame;
MonFarm=trleQ.Name;
until not _G.Settings.Main[((Ap2[7]("cYcDcRVG",(0xe2),2)) .. (Ap2[7]("tzczWzze",(0xe2),2)) .. (Ap2[7]("qARfcWWG",(0xe2),2)) .. (Ap2[7]("cVczRqbD",(0xe2),2)))]or(not trleQ.Parent)or
trleQ.Humanoid.Health<=(0x0-0x0)or(not game.Workspace.Enemies:FindFirstChild(trleQ.Name));
end
else
TweenPlayer(CFrame.new(-(5515.08301+0x1-0x1),(343.112762+0x0),-(3013.25171+0x1-0x1),(0.0679906458+0x0),
(1.21971047e-8*1.0),-(0.997685969+0x0),-(6.40159001e-8+0x1-0x1),(0x23-0x22),(7.86281706e-9+0x0),
(0.997685969+0x1-0x1),(6.3333168e-8*1.0),(0.0679906458+0x0)));
end
end
end
end
end);
end
end
end);
ChestFarmSection=pUAM.OthersTab:Section({
Title=((Ap2[7]("etsGWGYqbcAAeAszWV",(0x2c),3))),
TextXAlignment=((Ap2[7]("AGYcGcDe",(0x99),1)))
});
if(((2073*3353+3)%74)==0x2f)then end
AutoFarmChestTweenToggle=pUAM.OthersTab:Toggle({
Title=((Ap2[7]("YYtteRfDcDsWDfRGsWGYtqRDGzcVcz",(0x6),4))),
Desc=((Ap2[7]("tzccesWtRqsqWRqccfzqXeRDzDVzWq",(0x56),2))),
Value=_G.Settings.Farm[((Ap2[7]("fbXGAsfcecsR",(0x75),1)) .. (Ap2[7]("AbXYXqseXRGD",(0x75),1)) .. (Ap2[7]("AtXfAsseAVDW",(0x75),1)) .. (Ap2[7]("AtAGXV",(0x75),1)))],
Callback=function(geGgC)
_G.Settings.Farm[((Ap2[7]("cGWsqDcbcqRDVz",(0xd8),2)) .. (Ap2[7]("tfctcbbtzYRbRq",(0xd8),2)) .. (Ap2[7]("ttctczcDWqzcRb",(0xd8),2)))]=geGgC;
StopTween(_G.Settings.Farm[((Ap2[7]("WVcRceWRqtzV",(0xf6),1)) .. (Ap2[7]("cVcVtzzGtWVf",(0xf6),1)) .. (Ap2[7]("cccbcezGcbbb",(0xf6),1)) .. (Ap2[7]("cctRtb",(0xf6),1)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x952b) end
AutoFarmChestInstantToggle=pUAM.OthersTab:Toggle({
Title=((Ap2[7]("RVWstGVebbcbVAXsWAqcXVbYXeAWVc",(0x38),2))),
Desc=((Ap2[7]("sqbbbftWqYbR",(0x61),4)) .. (Ap2[7]("tXqYWztbWWbX",(0x61),4)) .. (Ap2[7]("tXWbVYtVbWbV",(0x61),4))),
Value=_G.Settings.Farm[((Ap2[7]("fXXAXsAAeGDDYqYY",(0x6d),4)) .. (Ap2[7]("XDGeftAtYXAsAWsD",(0x6d),4)) .. (Ap2[7]("YtXtXtXbYDAbAW",(0x6d),4)))],
Callback=function(NCl2)
_G.Settings.Farm[((Ap2[7]("RcRqWRRqcD",(0xa),1)) .. (Ap2[7]("RqWRWbRbcD",(0xa),1)) .. (Ap2[7]("RWWfRWWYbX",(0xa),1)) .. (Ap2[7]("btcYRXWYbX",(0xa),1)) .. (Ap2[7]("tcWGWR",(0xa),1)))]=NCl2;
StopTween(_G.Settings.Farm[((Ap2[7]("qfAXbtbRVXXW",(0xac),2)) .. (Ap2[7]("bAqVAsVAVfqW",(0xac),2)) .. (Ap2[7]("WWqsAsbRVYqs",(0xac),2)) .. (Ap2[7]("WbbcVVVAVc",(0xac),2)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x654e) end
AutoStopItemsToggle=pUAM.OthersTab:Toggle({
Title=((Ap2[7]("bGVcAWVRbtfGXAqbGXAqXDeq",(0x71),6))),
Desc=((Ap2[7]("VzAVfezDfqDbXReVeAAqeetsff",(0xdf),2)) .. (Ap2[7]("XbqtfbDXzWGsfDXVsttDYfsbcA",(0xdf),2)) .. (Ap2[7]("YfAzqVfqeXXffcGzAsGAtXYbtq",(0xdf),2))),
Value=_G.Settings.Farm[((Ap2[7]("bVcqRDRqXYVDWtbYbeAWzsVAqGqYqA",(0xa),4)))],
Callback=function(hBAq)
_G.Settings.Farm[((Ap2[7]("eVeReeeRVtWtRRWqWDcsqfqczGqqXG",(0xc6),1)))]=hBAq;
StopTween(_G.Settings.Farm[((Ap2[7]("ecGXGesXfbDReYsbeXYVDfsfeAebtV",(0xea),5)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait()do
pcall(function()
if _G.Settings.Farm[((Ap2[7]("zAVtVqbttDzYqRzDqtWGVWzWqcqDzG",(0xa6),5)))]then
if(game:GetService(((Ap2[7]("cXctcDWARYWeRf",(0xa4),6))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("zGbXbttqVGtfqfzGzWzWzVzYqW",(0xa5),5))))or
(game:GetService(((Ap2[7]("sfGbebGcsYeReq",(0xbf),4))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("GGGbeWsssGtGecDzRWetRqbYRf",(0x9b),6))))or
(game:GetService(((Ap2[7]("ebGGeGGYeWefes",(0xb8),4))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("zXfqbVbc",(0x52),3)) .. (Ap2[7]("WGezRVRz",(0x52),3)) .. (Ap2[7]("XAYqDVqc",(0x52),3)) .. (Ap2[7]("tXfqXVDW",(0x52),3))))or
(game:GetService(((Ap2[7]("AfzbXbzcAYXRXq",(0x5f),4))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("bfAAAtYRsAYWGAXR",(0x6d),1)) .. (Ap2[7]("bAAcAcfGfzYADDGc",(0x6d),1))))then
AutoFarmChestInstantToggle:SetValue((((0x1-0x1)==0x2)));
AutoFarmChestTweenToggle:SetValue(((2<1)));
TweenPlayer((game:GetService(((Ap2[7]("eGeVectesstWst",(0xcf),6))))).LocalPlayer.Character.HumanoidRootPart.CFrame);
end
end
end);
end
end);
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if _G.Settings.Farm[((Ap2[7]("AtfcDWGVXGGq",(0x99),1)) .. (Ap2[7]("ftfqGYAYeesX",(0x99),1)) .. (Ap2[7]("fbfzDWAYsAez",(0x99),1)) .. (Ap2[7]("fbYcGA",(0x99),1)))]then
for fTZzW,WBN9s in pairs((game:GetService(((Ap2[7]("qqzsXXztzbXWXWAGfD",(0x6d),2))))).ChestModels:GetChildren())do
if WBN9s.Name:find(((Ap2[7]("fzAAAfXXXD",(0x40),5))))then
repeat
wait();
TweenPlayer(WBN9s.RootPart.CFrame);
until _G.Settings.Farm[((Ap2[7]("WVcRceWRqtzVbzVfzcRsfc",(0xf6),1)) .. (Ap2[7]("cDtRcARAqtqzVcbDzAqc",(0xf6),1)))]==((not(0x0==0x0)))or(not WBN9s.Parent);
TweenPlayer((game:GetService(((Ap2[7]("YWDezXsbYeWfWz",(0x45),3))))).LocalPlayer.Character.HumanoidRootPart.CFrame);
end
end
end
end);
end
end);
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xc801) end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Farm[((Ap2[7]("ttXzqsqzRAtesbtA",(0x6a),3)) .. (Ap2[7]("RVGqWDWWVAzGYcDf",(0x6a),3)) .. (Ap2[7]("GqeGzWAXzebVXA",(0x6a),3)))]then
for uXVsy,_pFVp in pairs((game:GetService(((Ap2[7]("cWRDRVRGRcWtWtbYqA",(0xc0),2))))).ChestModels:GetChildren())do
if _pFVp.Name:find(((Ap2[7]("sVtGtXtbsX",(0xca),6))))then
repeat
wait();
if _pFVp.Name==((Ap2[7]("sGDVseescYcqtscGRAVcVbVe",(0xc1),1)))then
InstantTp(_pFVp.RootPart.CFrame);
elseif _pFVp.Name==((Ap2[7]("zfGXDbDWWDsGYXezft",(0xb3),3)))then
InstantTp(_pFVp.RootPart.CFrame);
elseif _pFVp.Name==((Ap2[7]("DXVttAfccfRtYAfttAWcYY",(0xe8),3)))then
InstantTp(_pFVp.RootPart.CFrame);
end
until not _G.Settings.Farm[((Ap2[7]("AXXetVbXeVffARfY",(0xd9),3)) .. (Ap2[7]("fGGsVqcDAVDXDzzX",(0xd9),3)) .. (Ap2[7]("GsXzVDVbDfRWWY",(0xd9),3)))]or(not _pFVp.Parent);
end
end
end
end);
end
end);
CakePrinceSection=pUAM.OthersTab:Section({
Title=((Ap2[7]("bRVYAfYRfzeYftcVcGttbbfD",(0x45),3))),
TextXAlignment=((Ap2[7]("sXtGtVRV",(0xff),2)))
});
if(((2133*3894+6)%15)>=0xf)then end
CakePrinceStatusParagraph=pUAM.OthersTab:Paragraph({
Title=((Ap2[7]("GAWDRWeG",(0xab),2)) .. (Ap2[7]("RRGtWAcR",(0xab),2)) .. (Ap2[7]("RtcYeAbY",(0xab),2)) .. (Ap2[7]("GYcqtsec",(0xab),2)) .. (Ap2[7]("csbb",(0xab),2))),
Desc=((Ap2[7]("RffVXf",(0x18),3)))
});
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x7efa) end
spawn(function()
while task.wait((0x2*0x2+0x1))do
pcall(function()
if World3 then
if string.len((game:GetService(((Ap2[7]("tsscsfsb",(0xd5),4)) .. (Ap2[7]("sXsWtYsD",(0xd5),4)) .. (Ap2[7]("sDsRcXsD",(0xd5),4)) .. (Ap2[7]("eRebtYtA",(0xd5),4)) .. (Ap2[7]("sD",(0xd5),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("YqWsXVWYWWeY",(0xa9),3)) .. (Ap2[7]("XqtsXVfYDWbX",(0xa9),3)) .. (Ap2[7]("cGXVqYVRDX",(0xa9),3)))))==
(0x32a-0x2d2)then
CakePrinceStatusParagraph:SetDesc(string.sub(
(game:GetService(((Ap2[7]("RYRfRsRRWbVe",(0xd0),2)) .. (Ap2[7]("cAWcRzWGRVbs",(0xd0),2)) .. (Ap2[7]("RsRbWcRzWc",(0xd0),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("bDWeWsbtqV",(0xc8),2)) .. (Ap2[7]("RzWtWDbXWq",(0xc8),2)) .. (Ap2[7]("ReRDbAWcVV",(0xc8),2)) .. (Ap2[7]("WsbW",(0xc8),2)))),(0xf1-0xca),(0x24*0x1+0x5))..
((Ap2[7]("AWsbDDsceecftftcWVRA",(0xb7),1))));
elseif string.len(
(game:GetService(((Ap2[7]("qAbfqcqXAeAA",(0x3f),1)) .. (Ap2[7]("VYVYzbqtYbXe",(0x3f),1)) .. (Ap2[7]("VbVDztqWAR",(0x3f),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("ctbAWfWDbGqR",(0xcb),2)) .. (Ap2[7]("cRWqWfWbWtbD",(0xcb),2)) .. (Ap2[7]("czWfWARzbb",(0xcb),2)))))==(0x24*0x2+0xf)then
CakePrinceStatusParagraph:SetDesc(string.sub(
(game:GetService(((Ap2[7]("zAqVqcqDbAeq",(0xb4),3)) .. (Ap2[7]("tXDqecWGVXGV",(0xb4),3)) .. (Ap2[7]("YVGczGWXWV",(0xb4),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("tAetefeq",(0xc0),4)) .. (Ap2[7]("sDGseGeG",(0xc0),4)) .. (Ap2[7]("eAeDsWef",(0xc0),4)) .. (Ap2[7]("efGYeXeq",(0xc0),4)) .. (Ap2[7]("GY",(0xc0),4)))),(0x81-0x5a),(0x2b1-0x289))..
((Ap2[7]("DWGWGzeVsAsYtsttsqGG",(0xc2),6))));
elseif string.len(
(game:GetService(((Ap2[7]("bDzeqXqAqf",(0xb3),5)) .. (Ap2[7]("zGzYqDqtqq",(0xb3),5)) .. (Ap2[7]("bGqszzzzqW",(0xb3),5)) .. (Ap2[7]("zAze",(0xb3),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("RVcDWYbAbXRW",(0x8f),6)) .. (Ap2[7]("RWcsWYWcbVVA",(0x8f),6)) .. (Ap2[7]("WeWYbDVebc",(0x8f),6)))))==(0x1f*0x2+0x18)then
CakePrinceStatusParagraph:SetDesc(string.sub(
(game:GetService(((Ap2[7]("fcstRcGR",(0x80),3)) .. (Ap2[7]("Wtecbcqc",(0x80),3)) .. (Ap2[7]("WtDRWcYc",(0x80),3)) .. (Ap2[7]("tcecVttc",(0x80),3)) .. (Ap2[7]("Yc",(0x80),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("GssXeGeqGt",(0x74),5)) .. (Ap2[7]("eesteXeteV",(0x74),5)) .. (Ap2[7]("DseAezsbee",(0x74),5)) .. (Ap2[7]("sAef",(0x74),5)))),(0x16*0x1+0x11),(0xd*0x2+0xd))..
((Ap2[7]("WceARcAAfcsAbctARRDG",(0xb8),3))));
else
CakePrinceStatusParagraph:SetDesc(((Ap2[7]("zzVtVVVecXzVVtbqbRbYzWWWbWqA",(0xa0),5)) .. (Ap2[7]("VVbVbfbXtRtVzcVsbGVezXzqzbWD",(0xa0),5))));
end
else
CakePrinceStatusParagraph:SetDesc(((Ap2[7]("fbcstADtWYsVGRRtRAeRcWbzssRVWX",(0x1d),4))));
end
end);
end
end);
AutoKatakuriToggle=pUAM.OthersTab:Toggle({
Title=((Ap2[7]("DfRssGGWbG",(0x1a),6)) .. (Ap2[7]("cqefGtWctG",(0x1a),6)) .. (Ap2[7]("DbsbWXetsq",(0x1a),6)) .. (Ap2[7]("GsGWbe",(0x1a),6))),
Desc=((Ap2[7]("WbVeqDRqbYqVRsWstWVzWeccVG",(0x54),5)) .. (Ap2[7]("beVVRWbDqDRXVecWVDRYWVVDtf",(0x54),5)) .. (Ap2[7]("bAWebXbXRVqtVYeDVcWecbVWWf",(0x54),5)) .. (Ap2[7]("qcWDVYqfRbzVbWVctctqeW",(0x54),5))),
Value=_G.Settings.Farm[((Ap2[7]("fWfAAYWDeG",(0x8e),3)) .. (Ap2[7]("fWAAsYzGAG",(0x8e),3)) .. (Ap2[7]("tzVAAYzGbG",(0x8e),3)) .. (Ap2[7]("bfbDYe",(0x8e),3)))],
Callback=function(_inuo)
_G.Settings.Farm[((Ap2[7]("VqfeDDDqYf",(0x15),6)) .. (Ap2[7]("VqfDDYfRYt",(0x15),6)) .. (Ap2[7]("YcYtDDfRYV",(0x15),6)) .. (Ap2[7]("fcDWGs",(0x15),6)))]=_inuo;
StopTween(_G.Settings.Farm[((Ap2[7]("GAzctbVXGs",(0xbc),3)) .. (Ap2[7]("GAVcqbcAYs",(0xbc),3)) .. (Ap2[7]("qGActbcAzs",(0xbc),3)) .. (Ap2[7]("GVRXAD",(0xbc),3)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xcaa6) end
AutoSpawnCakePrinceToggle=pUAM.OthersTab:Toggle({
Title=((Ap2[7]("etzDbbWbbecsVsRR",(0x72),1)) .. (Ap2[7]("YbcezYzVRDRDWcbY",(0x72),1)) .. (Ap2[7]("ffqetAVsbsVRczWG",(0x72),1))),
Desc=((Ap2[7]("ebsfRVGccAbecfcXqYbfcYXXbWWcAt",(0xc4),6))),
Value=_G.Settings.Farm[((Ap2[7]("RtRcWWRVcGzWqWqzzeARDs",(0x9),1)) .. (Ap2[7]("RRWVRDRscGztqcqsqzAsXY",(0x9),1)))],
Callback=function(hSMdT)
_G.Settings.Farm[((Ap2[7]("zYRWRcbeWqqYAbVDVeVbAs",(0xa0),2)) .. (Ap2[7]("RVWeWYWqWbqGAbVqVzzXAG",(0xa0),2)))]=hSMdT;
StopTween(_G.Settings.Farm[((Ap2[7]("zVVfYWfcDfAt",(0x20),6)) .. (Ap2[7]("qVVfYRfbYzDs",(0x20),6)) .. (Ap2[7]("AbXfVbYRfcft",(0x20),6)) .. (Ap2[7]("YAYtfbDX",(0x20),6)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Farm[((Ap2[7]("RVcbcYtbbXtqRRWeRfWzqq",(0x8),5)) .. (Ap2[7]("RztttVtebXtVRtWqWRWYRW",(0x8),5)))]and World3 then
wait(((2+0x46)-0x46));
(game:GetService(((Ap2[7]("WfRGczRt",(0x1),4)) .. (Ap2[7]("cbRsRqRX",(0x1),4)) .. (Ap2[7]("RXReWbRX",(0x1),4)) .. (Ap2[7]("cectRqRV",(0x1),4)) .. (Ap2[7]("RX",(0x1),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("RzqVsRbWVR",(0x11),3)) .. (Ap2[7]("zbtVYRDWbc",(0x11),3)) .. (Ap2[7]("DbbbVRVRVW",(0x11),3)) .. (Ap2[7]("zRWt",(0x11),3))),(((0x1+0x0)==0x1)));
end
end
end);
if Ap2[6](Ap2[10][2])~=273819350 then error(0x91f9) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[((Ap2[7]("zGbDVRbD",(0xa4),5)) .. (Ap2[7]("cDzsbzVc",(0xa4),5)) .. (Ap2[7]("VccAqGbR",(0xa4),5)) .. (Ap2[7]("bXVXbGVq",(0xa4),5)) .. (Ap2[7]("beVt",(0xa4),5)))]and World3 then
pcall(function()
if game.ReplicatedStorage:FindFirstChild(((Ap2[7]("RqGWXDbAqWDDWDsVAeXfWq",(0x75),3))))or
(game:GetService(((Ap2[7]("zezzXtXXXDAfAfAVfb",(0x65),2))))).Enemies:FindFirstChild(((Ap2[7]("eYecsVtAcfsRGfRAWXRzcR",(0xa0),6))))then
if(game:GetService(((Ap2[7]("YXXVXzAWAtYXfDfsfR",(0x73),4))))).Enemies:FindFirstChild(((Ap2[7]("qeqzqWzszGAqGGAsAtYcDq",(0x67),2))))then
for _yX6XM,VXqsc in pairs((game:GetService(((Ap2[7]("VAVtVzzsXfXDADARXW",(0x43),6))))).Enemies:GetChildren())do
if VXqsc.Name==((Ap2[7]("RVWAzGXcXbWYDAccqVzADs",(0x8c),3)))then
if VXqsc:FindFirstChild(((Ap2[7]("ActGfAcVfcfGbXbz",(0xb4),3))))and VXqsc:FindFirstChild(((Ap2[7]("sVteeYcq",(0xe5),3)) .. (Ap2[7]("YVbebfzb",(0xe5),3)) .. (Ap2[7]("YbRebffz",(0xe5),3)) .. (Ap2[7]("YbssYfAz",(0xe5),3))))and
VXqsc.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Ap2[7]("ftAYXRfYfWYcYqfbfAYR",(0xc9),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("RARWWGRzWbWstcVeqXztzXzWXWXVXD",(0x46),6)))]);
VXqsc.Humanoid.WalkSpeed=((0+0x18d)-0x18d);
VXqsc.HumanoidRootPart.Size=Vector3.new((0x7-0x6),(0x18d-0x18c),(0x2a1-0x2a0));
TweenPlayer(VXqsc.HumanoidRootPart.CFrame*Pos);
RemoveAnimation(VXqsc);
Attack();
until not _G.Settings.Farm[((Ap2[7]("cWbttXtYttbf",(0xf4),2)) .. (Ap2[7]("tXcVbztctWRf",(0xf4),2)) .. (Ap2[7]("stsesRtWcbcX",(0xf4),2)))]or(not VXqsc.Parent)or
VXqsc.Humanoid.Health<=(0xc6-0xc6);
end
end
end
elseif(game:GetService(((Ap2[7]("sADbGYseecessGsYeW",(0xeb),5))))).Map.CakeLoaf.BigMirror.Other.Transparency==(0x0-0x0)and
((CFrame.new((-(1990.672607421875+0x1-0x1)),(4532.99951171875*1.0),(-(14973.6748046875+0x0)))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=(0x1f*0x40+0x10)then
TweenPlayer(CFrame.new(-(2151.82153*1.0),(149.315704+0x0),-(12404.9053+0x0)));
end
elseif(game:GetService(((Ap2[7]("GfGReAsctGtececbtV",(0xc1),6))))).Enemies:FindFirstChild(((Ap2[7]("YtYDfbfsfWGGYzAGefsXsWttcAeq",(0xcc),6))))or
(game:GetService(((Ap2[7]("YcAeAtYDYAYcfVDXDf",(0x7c),4))))).Enemies:FindFirstChild(((Ap2[7]("WscqccRDqqbbRfWbWXbf",(0xf6),4))))or
(game:GetService(((Ap2[7]("XbYAffGzGDeRebefce",(0x97),1))))).Enemies:FindFirstChild(((Ap2[7]("RARRRqbRWYttVtqtqbzszeqX",(0x59),6))))or
(game:GetService(((Ap2[7]("zezVXDAbYtYcfcfzfX",(0x1e),6))))).Enemies:FindFirstChild(((Ap2[7]("ffAWYDYeezGYftfffqfe",(0x77),4))))then
for CdF,_xjyEN in pairs((game:GetService(((Ap2[7]("GAcecqWDRAWGVcbtzW",(0xec),1))))).Enemies:GetChildren())do
if _xjyEN.Name==((Ap2[7]("DbeVcRtfWYRWqAzsVGzWqWzDAeAD",(0xe3),1)))or _xjyEN.Name==((Ap2[7]("DtczcRtAzstVbtVAVAzY",(0xe7),1)))or _xjyEN.Name==((Ap2[7]("tXVqVsVXVtVDcXzqVqbebYbs",(0x9d),5)))or _xjyEN.Name==
((Ap2[7]("RbWYRWVccXqAzsqYAcAV",(0xe),1)))then
if _xjyEN:FindFirstChild(((Ap2[7]("eqsXsAsctVtttsWW",(0xf5),2))))and _xjyEN:FindFirstChild(((Ap2[7]("YcVsqGXfRAGzXbRc",(0xd2),3)) .. (Ap2[7]("YteeXGqXzXszRVXt",(0xd2),3))))and
_xjyEN.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Ap2[7]("AczARcVXXtzAYRsAGtRY",(0x78),3))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("scDYDtDDsVezsVsAfYGtecetseebeq",(0xe9),5)))]);
_xjyEN.Humanoid.WalkSpeed=(0x5f-0x5f);
_xjyEN.HumanoidRootPart.Size=Vector3.new((0x24-0x23),(0x2b6-0x2b5),(0x33-0x32));
PosMon=_xjyEN.HumanoidRootPart.CFrame;
MonFarm=_xjyEN.Name;
TweenPlayer(_xjyEN.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Farm[((Ap2[7]("DYAfAcYfssGeDXfDfq",(0x7f),4)) .. (Ap2[7]("effVYbAqfefAYbfDDY",(0x7f),4)))]or(not _xjyEN.Parent)or _xjyEN.Humanoid.Health<=
((0+0x1b9)-0x1b9)or(game:GetService(((Ap2[7]("fXAVAzYWYtfXDDDsDR",(0x83),4))))).Map.CakeLoaf.BigMirror.Other.Transparency==((0+0x287)-0x287)or
(game:GetService(((Ap2[7]("Wqtbcetz",(0x8),5)) .. (Ap2[7]("tGtRtscs",(0x8),5)) .. (Ap2[7]("tctVWGcs",(0x8),5)) .. (Ap2[7]("tfcWtstD",(0x8),5)) .. (Ap2[7]("tc",(0x8),5))))):FindFirstChild(
((Ap2[7]("DDGWRbtWRfsAWzbeVRVqzXVsWXzqXVXbzs",(0x43),6)) .. (Ap2[7]("tARXRcRqtRsAWqbbbVbsVcRsqVbcVYVqqe",(0x43),6))))or
(game:GetService(((Ap2[7]("tqcsRXctcbRWRWWGVD",(0xcd),2))))).Enemies:FindFirstChild(
((Ap2[7]("eXsseYccbzWYRsRAVGbVbDWD",(0xcf),1)) .. (Ap2[7]("stGRszVYbzVXqezttWzftAbz",(0xcf),1)) .. (Ap2[7]("sAsseXctbzRXWRWWbtzf",(0xcf),1))));
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("cYtGtftzcetRcqRDqVWWWYWWWAWsWV",(0xe1),4)))]);
TweenPlayer(CFrame.new(-(2091.911865234375*1.0),(70.00884246826172*1.0),-(12142.8359375+0x1-0x1)));
end
end);
end
end
end);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xc3ff) end
AutoKillCakePrinceToggle=pUAM.OthersTab:Toggle({
Title=((Ap2[7]("DbWYcDGqWqRG",(0x30),4)) .. (Ap2[7]("DqcbWqGVcWcY",(0x30),4)) .. (Ap2[7]("DbcqWfGbcGWt",(0x30),4)) .. (Ap2[7]("DVRWWfGqcWWV",(0x30),4))),
Desc=((Ap2[7]("GtGzccDGsVWYszsbbqRzsqqbWsRGXD",(0xd8),6))),
Value=_G.Settings.Farm[((Ap2[7]("ctzXzqXtVV",(0x5b),6)) .. (Ap2[7]("ctqVzezbqs",(0x5b),6)) .. (Ap2[7]("ctqezGzDVz",(0x5b),6)) .. (Ap2[7]("VWqzzfXGqb",(0x5b),6)) .. (Ap2[7]("XA",(0x5b),6)))],
Callback=function(_zWi)
_G.Settings.Farm[((Ap2[7]("sbbzcDAAbRGGeDAVfsRYeq",(0x85),3)) .. (Ap2[7]("cWeDfAbRbeefqcYeDfeb",(0x85),3)))]=_zWi;
StopTween(_G.Settings.Farm[((Ap2[7]("fXqtqRzXYW",(0x8c),2)) .. (Ap2[7]("fXqWzYzbYA",(0x8c),2)) .. (Ap2[7]("fXzYzfXDYc",(0x8c),2)) .. (Ap2[7]("qVqczGzfAb",(0x8c),2)) .. (Ap2[7]("Xs",(0x8c),2)))]);
(getgenv()).SaveSetting();
end
});
AutoKillDoughKingToggle=pUAM.OthersTab:Toggle({
Title=((Ap2[7]("RRAftYDqbRfWAecGsYcVsb",(0xd),3)) .. (Ap2[7]("bGeYqctqXtqXqAXAsWDc",(0xd),3))),
Desc=((Ap2[7]("YDfWXVsYXqfVcezRzARttsWWbfRVWb",(0x31),1))),
Value=_G.Settings.Farm[((Ap2[7]("cGeeebsebRRDtWtVcYqf",(0xd2),4)) .. (Ap2[7]("cYebeWsqtYbzRccXcXcb",(0xd2),4)))],
Callback=function(NC5BP)
_G.Settings.Farm[((Ap2[7]("fWXbAYAbsXDRfAfffttc",(0x78),4)) .. (Ap2[7]("ftAYAAYDYtsGDzfefeDY",(0x78),4)))]=NC5BP;
StopTween(_G.Settings.Farm[((Ap2[7]("VAARbDVV",(0x36),3)) .. (Ap2[7]("qAbWYsbW",(0x36),3)) .. (Ap2[7]("VAAccAXz",(0x36),3)) .. (Ap2[7]("YGVWqGcq",(0x36),3)) .. (Ap2[7]("GAWWXGsV",(0x36),3)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xf00f) end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[((Ap2[7]("DcsXsecXVbWY",(0xfa),5)) .. (Ap2[7]("eAeceqVzWzct",(0xfa),5)) .. (Ap2[7]("efeXYYRztqcX",(0xfa),5)) .. (Ap2[7]("eeeees",(0xfa),5)))]and World3 then
pcall(function()
if(game:GetService(((Ap2[7]("tWstsRtetftWczRYRG",(0xde),4))))).Enemies:FindFirstChild(((Ap2[7]("RtcsRYsARVYtVYYGRXRzet",(0xa3),3))))then
for lwq,_CrM in pairs((game:GetService(((Ap2[7]("YAYRffYWYzfqfqDtes",(0x3a),2))))).Enemies:GetChildren())do
if _CrM.Name==((Ap2[7]("fqDsDfDzDVseRVezsXtARe",(0xf),2)))then
if _CrM:FindFirstChild(((Ap2[7]("zAGefzfDbVfYWRsY",(0x9),3))))and _CrM:FindFirstChild(((Ap2[7]("tARsAbRA",(0xda),3)) .. (Ap2[7]("VAqsWVbf",(0xda),3)) .. (Ap2[7]("VXtsWVXX",(0xda),3)) .. (Ap2[7]("VXGeGVYX",(0xda),3))))and
_CrM.Humanoid.Health>(0xd7-0xd7)then
repeat
(game:GetService(((Ap2[7]("csYYzAVVYRfeteqXXqtc",(0x53),3))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("ctcqRDWRWVVYAXVfVcVAqcqqqqzbAG",(0x90),2)))]);
_CrM.Humanoid.WalkSpeed=(0x1a9-0x1a9);
_CrM.HumanoidRootPart.Size=Vector3.new((0x1c1-0x1c0),(0x368-0x367),(0x124-0x123));
TweenPlayer(_CrM.HumanoidRootPart.CFrame*Pos);
RemoveAnimation(_CrM);
Attack();
if _CrM.Humanoid:FindFirstChild(((Ap2[7]("eRDYDbDVGqGXGRGb",(0xa7),4))))then
_CrM.Humanoid.Animator:Destroy();
end
until not _G.Settings.Farm[((Ap2[7]("DbYRtYcXcRez",(0xc9),6)) .. (Ap2[7]("eYDVffttcAcs",(0xc9),6)) .. (Ap2[7]("eRsbeffbtRcc",(0xc9),6)) .. (Ap2[7]("tAttcb",(0xc9),6)))]or(not _CrM.Parent)or
_CrM.Humanoid.Health<=(0x1f1-0x1f1);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("XsfDYYYqYWfAYsGWAbeqGfGYDXDYDD",(0x54),5)))]);
end
end);
end
end
end);
if(((1572*2901+6)%16)==0x8)then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[((Ap2[7]("sAWWfGRcbXztbf",(0x28),3)) .. (Ap2[7]("cAGtbAAWtGecAA",(0x28),3)) .. (Ap2[7]("scVAbcffRVGA",(0x28),3)))]and World3 then
pcall(function()
if(game:GetService(((Ap2[7]("bcbcDcWtYtbcztbcqR",(0x60),3))))).Enemies:FindFirstChild(((Ap2[7]("VVRWscYGfAGfXADqDVAc",(0xa2),3))))then
for xs5f,WVYVe in pairs((game:GetService(((Ap2[7]("sfDqebsXeWeGsfebec",(0xec),5))))).Enemies:GetChildren())do
if WVYVe.Name==((Ap2[7]("bcRfRYWGWcXeqXbsbsVf",(0x9),4)))then
if WVYVe:FindFirstChild(((Ap2[7]("fWAfYXfAYcYVftDY",(0x7f),4))))and WVYVe:FindFirstChild(((Ap2[7]("AcGVGXXs",(0x7c),3)) .. (Ap2[7]("DcAVzAeG",(0x7c),3)) .. (Ap2[7]("DtsVzARe",(0x7c),3)) .. (Ap2[7]("DtRbAAte",(0x7c),3))))and
WVYVe.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Ap2[7]("cbWDVRzDzzzzzeARXGfb",(0x24),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("sfeeeDsXsseWsztGbqcbcfcbcYctcq",(0xc2),4)))]);
WVYVe.Humanoid.WalkSpeed=(0x242-0x242);
WVYVe.HumanoidRootPart.Size=Vector3.new((0x360-0x35f),(0xa0-0x9f),(0x1c-0x1b));
TweenPlayer(WVYVe.HumanoidRootPart.CFrame*Pos);
RemoveAnimation(WVYVe);
Attack();
if WVYVe.Humanoid:FindFirstChild(((Ap2[7]("AXARAbfefAfbfqsY",(0x45),2))))then
WVYVe.Humanoid.Animator:Destroy();
end
until not _G.Settings.Farm[((Ap2[7]("VGqfqVbY",(0x76),6)) .. (Ap2[7]("VYVtbfRA",(0x76),6)) .. (Ap2[7]("VGWfctqV",(0x76),6)) .. (Ap2[7]("teVsVzze",(0x76),6)) .. (Ap2[7]("bVVVqAbb",(0x76),6)))]or(not WVYVe.Parent)or
WVYVe.Humanoid.Health<=(0x383-0x383);
end
end
end
end
end);
end
end
end);
MaterialsSection=pUAM.OthersTab:Section({
Title=((Ap2[7]("XtsestXfsDDe",(0x7),5))),
TextXAlignment=((Ap2[7]("fbXtXbAf",(0xc6),5)))
});
if World1 then
MaterialList={((Ap2[7]("eRsWeReVcYbeceWqVR",(0xcb),1))),((Ap2[7]("bzqGqzqXqqGzYWAXAtADXf",(0x37),5))),((Ap2[7]("sttbcXtWRGRtbt",(0xe4),2))),((Ap2[7]("tARbWqRtWeqftVVtbqVeVt",(0x95),5)))};
elseif World2 then
MaterialList={((Ap2[7]("AWfGfADGfVDDGWGqeYeteY",(0xe7),6))),((Ap2[7]("sDDVGtGbebssWzRXsssztftbcttq",(0xbd),4))),((Ap2[7]("tGszRcVzRGRXRVWRVG",(0xd6),2))),((Ap2[7]("VGqcqVqtXYXGYG",(0x87),2))),((Ap2[7]("GcsReYsbeXeAeWsDec",(0xf0),5))),((Ap2[7]("DAfzGWGGDeYYsWsGtztctY",(0xc8),6)))};
elseif World3 then
MaterialList={((Ap2[7]("GYDqGRezeGsYeY",(0xe1),6))),((Ap2[7]("eXsYeesbcWbztecbcYRtWz",(0xe6),2))),((Ap2[7]("YWYDfsfYeGtzGYGtGYGeeteWsARD",(0x11),2))),((Ap2[7]("cGtqVWeDqYGqXscXcVeeVYfq",(0x85),3))),((Ap2[7]("fbAWXzYDYtDVDcDGeA",(0x77),1))),((Ap2[7]("VXeAbqzbctzVeWRWsR",(0xe1),3))),((Ap2[7]("AXYAYbADqcfWDcDVfR",(0xa),6)))};
end
function getConfigMaterial(_kru)
if _kru==((Ap2[7]("VWzGzAXGzVXDAWAqYYYtYY",(0x27),6)))and World2 then
MaterialMon={((Ap2[7]("GqeRcVtGtWRGWfcVqfVszsqzAR",(0xda),1)))};
MaterialPos=CFrame.new(-(507.7895202636719+0x1-0x1),(72.99479675292969+0x0),-(126.45632934570312+0x1-0x1));
elseif _kru==((Ap2[7]("cARXRGRsWcRqqRtfWeRqbqVsVVbA",(0x90),5)))and World2 then
MaterialMon={((Ap2[7]("XeRAtRYGXzVcDAzczezAfRDGGb",(0xd6),3)))};
MaterialPos=CFrame.new(-(3352.9013671875+0x1-0x1),(285.01556396484375+0x1-0x1),-(10534.841796875*1.0));
elseif _kru==((Ap2[7]("YzYcGftcDzDRGseDsz",(0x2c),2)))and World1 then
MaterialMon={((Ap2[7]("VWzRzbqDzqqezeztGqYtXtXb",(0x33),5)))};
MaterialPos=CFrame.new(-(5850.2802734375+0x1-0x1),(77.28675079345703+0x0),(8848.6748046875+0x0));
elseif _kru==((Ap2[7]("bbbezXYeqbqszDXAAb",(0x8f),2)))and World2 then
MaterialMon={((Ap2[7]("fsXzAsfGeseRDDGYsYsYcb",(0x77),1)))};
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xe542) end
MaterialPos=CFrame.new(-(5234.60595703125+0x1-0x1),(51.953372955322266*1.0),-(4732.27880859375+0x1-0x1));
elseif _kru==((Ap2[7]("WqVAVAVVzefDqzzVXYXYfe",(0x81),2)))and World1 then
MaterialMon={((Ap2[7]("tzsssYtztcVRRbcGcVRRRRWfRW",(0xdd),4)))};
MaterialPos=CFrame.new(-(7827.15625*1.0),(5606.912109375+0x0),-(1705.5833740234375+0x1-0x1));
elseif _kru==((Ap2[7]("qDbXbfqWzDzbqD",(0xaa),5)))and World1 then
MaterialMon={((Ap2[7]("RDtqRtRbWDVe",(0xfe),1)))};
MaterialPos=CFrame.new(-(1211.8792724609375*1.0),(4.787090301513672+0x1-0x1),(3916.83056640625+0x0));
elseif _kru==((Ap2[7]("VqzYzezAXWXqYq",(0x7e),2)))and World2 then
MaterialMon={((Ap2[7]("bbAGAGffYfYGAfeGstsbtWcftbWe",(0x71),1)))};
MaterialPos=CFrame.new(-(2010.5059814453125+0x0),(73.00115966796875*1.0),-(3326.620849609375*1.0));
elseif _kru==((Ap2[7]("XGDWcqGDAtGzbX",(0xfb),3)))and World3 then
MaterialMon={((Ap2[7]("bAVcbzqcqcVcWYXXAXADYDfDAY",(0x2f),6)))};
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x78d3) end
MaterialPos=CFrame.new(-(11975.78515625*1.0),(331.7734069824219+0x0),-(10620.0302734375+0x0));
elseif _kru==((Ap2[7]("ffcteztGXRYAqeGVeA",(0xca),3)))and World2 then
MaterialMon={((Ap2[7]("eseDststsbtWcXWtqfcRRtWXbb",(0xd9),2))),((Ap2[7]("VqqtARAescXcGAGGDbseeqcWtf",(0x65),1))),((Ap2[7]("GVeccVcszRcqWDVeVAztzqAW",(0xe4),1))),((Ap2[7]("fVGAGRGWeGebtRbXsstGtVRc",(0xfc),2)))};
MaterialPos=CFrame.new((911.35827636719*1.0),(125.95812988281+0x0),(33159.5390625*1.0));
elseif _kru==((Ap2[7]("beDWzVDARXVfYccVbzsfcs",(0x5d),3)))and World1 then
MaterialMon={((Ap2[7]("qfWXeqGbcc",(0x42),3)))};
MaterialPos=CFrame.new(-(1132.4202880859375*1.0),(14.844913482666016+0x0),(4293.30517578125*1.0));
elseif _kru==((Ap2[7]("bAqbzqqtzeRfbVAtXqAeAt",(0xb5),5)))and World2 then
MaterialMon={((Ap2[7]("bAqbzDqXqGAfAWXGXV",(0x38),5)))};
MaterialPos=CFrame.new(-(972.307373046875+0x1-0x1),(73.04473876953125*1.0),(1419.2901611328125+0x0));
elseif _kru==((Ap2[7]("qqVfVAzszcGbYYXsYAYcGs",(0x35),1)))and World3 then
MaterialMon={((Ap2[7]("sbDXGDDYGDst",(0x68),5)) .. (Ap2[7]("XbeDDzDzDbsD",(0x68),5)) .. (Ap2[7]("DfDsDsDRGYst",(0x68),5)))};
if(((1370*2297+3)%78)>=0x4e)then end
MaterialPos=CFrame.new(-(289.6311950683594+0x0),(43.8282470703125*1.0),(5583.66357421875+0x1-0x1));
elseif _kru==((Ap2[7]("sDDGsfsRsetDtbWtqztAVRbWzDqz",(0xbb),1)))and World3 then
MaterialMon={((Ap2[7]("GXeqcetzWXWq",(0xdf),1)) .. (Ap2[7]("sYsYcbbbcVWf",(0xdf),1)) .. (Ap2[7]("eAYeWWtVRWRe",(0xdf),1)) .. (Ap2[7]("szeftW",(0xdf),1)))};
if(((2695*3688+5)%92)==0x48)then end
MaterialPos=CFrame.new((744.7930908203125*1.0),(24.76934242248535+0x0),-(12637.7255859375+0x1-0x1));
elseif _kru==((Ap2[7]("AbAbYqffDRtDfVDfGYGzGGtR",(0x2a),2)))and World3 then
MaterialMon={((Ap2[7]("RYcAtAWRWG",(0x8b),5)) .. (Ap2[7]("ttbfRfRzWz",(0x8b),5)) .. (Ap2[7]("cAbfWsWbRt",(0x8b),5)) .. (Ap2[7]("cDtRtzRz",(0x8b),5)))};
MaterialPos=CFrame.new((5824.06982421875+0x1-0x1),(51.38640213012695+0x0),-(1106.694580078125+0x1-0x1));
elseif _kru==((Ap2[7]("ecsVtGsctttqcscsbb",(0xe5),2)))and World3 then
MaterialMon={((Ap2[7]("bcqGXbXeXR",(0x59),1)) .. (Ap2[7]("zGRbfVAWXc",(0x59),1)) .. (Ap2[7]("zGqGAXAbXD",(0x59),1)) .. (Ap2[7]("zXzqAR",(0x59),1)))};
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x807a) end
MaterialPos=CFrame.new(-(379.6134338378906*1.0),(73.84449768066406+0x1-0x1),(5928.5263671875+0x0));
elseif _kru==((Ap2[7]("DVcstYtbzscqVbVcbz",(0xe7),1)))and World3 then
MaterialMon={((Ap2[7]("VDqezzqAqWqYqqGVfcAeXDXGXzXYXe",(0x35),5)))};
MaterialPos=CFrame.new(-(10961.0126953125*1.0),(331.7977600097656*1.0),-(8914.29296875+0x0));
elseif _kru==((Ap2[7]("YGfeDAYczqGXGqeYDz",(0xf5),6)))and World3 then
MaterialMon={((Ap2[7]("essbsRes",(0xdd),6)) .. (Ap2[7]("eesssVtc",(0xdd),6)) .. (Ap2[7]("eWecsDtf",(0xdd),6)) .. (Ap2[7]("sAsAeAfR",(0xdd),6)) .. (Ap2[7]("eVtGsW",(0xdd),6)))};
if Ap2[6](Ap2[10][2])~=273819350 then error(0xf2c1) end
MaterialPos=CFrame.new(-(13516.0458984375+0x1-0x1),(469.8182373046875+0x0),-(6899.16064453125*1.0));
end
end
MaterialDropdown=pUAM.OthersTab:Dropdown({
Title=((Ap2[7]("eDVYbqseVeWVtGVfqGcDqcqW",(0x49),4))),
Values=MaterialList,
Value=_G.Settings.Farm[((Ap2[7]("AAAbYbYqYG",(0x25),6)) .. (Ap2[7]("zWVsYDYqDe",(0x25),6)) .. (Ap2[7]("AsYcYGfVff",(0x25),6)) .. (Ap2[7]("fGff",(0x25),6)))],
Callback=function(ZtEFL)
_G.Settings.Farm[((Ap2[7]("VXWVfeRfbz",(0x5),3)) .. (Ap2[7]("fYqcWeRfWV",(0x5),3)) .. (Ap2[7]("sXbbReWYqb",(0x5),3)) .. (Ap2[7]("ffqb",(0x5),3)))]=ZtEFL;
end
});
if(((3877*231+1)%51)>=0x33)then end
AutoFarmMaterialToggle=pUAM.OthersTab:Toggle({
Title=((Ap2[7]("WcAzXAbWYWAYVRfbAYqtfeDtzsDbDq",(0x9d),4))),
Value=_G.Settings.Farm[((Ap2[7]("GWeYeXsqYq",(0xf1),5)) .. (Ap2[7]("GbseeesbYq",(0xf1),5)) .. (Ap2[7]("GsseeXsDsb",(0xf1),5)) .. (Ap2[7]("sfsest",(0xf1),5)))],
Callback=function(_IBvu)
_G.Settings.Farm[((Ap2[7]("tRqYzXzRbz",(0x69),6)) .. (Ap2[7]("tRqXqqqeVD",(0x69),6)) .. (Ap2[7]("VbVtzXqeVW",(0x69),6)) .. (Ap2[7]("qtqezs",(0x69),6)))]=_IBvu;
StopTween(_G.Settings.Farm[((Ap2[7]("RzcqcbtRbY",(0x7),5)) .. (Ap2[7]("RttRcRttbY",(0x7),5)) .. (Ap2[7]("RftRcbtXcX",(0x7),5)) .. (Ap2[7]("tstRtD",(0x7),5)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[((Ap2[7]("RqcsRARscWqt",(0x3),1)) .. (Ap2[7]("tqcXWtqtzebz",(0x3),1)) .. (Ap2[7]("cWtsRsRAVRbY",(0x3),1)))]then
pcall(function()
getConfigMaterial(_G.Settings.Farm[((Ap2[7]("ccRYRtRDVVbz",(0x19),5)) .. (Ap2[7]("RzRfqDtbVzbz",(0x19),5)) .. (Ap2[7]("RzWGRVRXVY",(0x19),5)))]);
for Ca3,k96qO in pairs(MaterialMon)do
if(game:GetService(((Ap2[7]("fcXDARXqAAYzfVfRff",(0xc7),5))))).Enemies:FindFirstChild(k96qO)then
for _wP5,ypC in pairs((game:GetService(((Ap2[7]("YAYRffYWYzfqfqDtes",(0x3a),2))))).Enemies:GetChildren())do
if ypC.Name==k96qO then
if ypC:FindFirstChild(((Ap2[7]("qcDzzGbWDAGszbGA",(0x2a),3))))and ypC:FindFirstChild(((Ap2[7]("AeqqzWXb",(0x5a),4)) .. (Ap2[7]("zXzDzzXc",(0x5a),4)) .. (Ap2[7]("XbzDzczc",(0x5a),4)) .. (Ap2[7]("XqXYzezc",(0x5a),4))))and
ypC.Humanoid.Health>(0x383-0x383)then
repeat
(game:GetService(((Ap2[7]("bAbRbWbGVXqDzVqcqcAf",(0x93),2))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("YtsWDWAVcbzbDRDAcXbYsYGGXDVssG",(0xbf),3)))]);
PosMon=ypC.HumanoidRootPart.CFrame;
MonFarm=ypC.Name;
TweenPlayer(ypC.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Farm[((Ap2[7]("qGqYzqAYGXYGfsfWGA",(0x4e),1)) .. (Ap2[7]("tDVRqWXcAGAAfzYtGX",(0x4e),1)))]or(not ypC.Parent)or
ypC.Humanoid.Health<=(0x2a2-0x2a2);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("fXfefbGYGGeRRteWsAectAtetecDRV",(0xf8),2)))]);
local x6MA=(Vector3.new(MaterialPos)-
(game:GetService(((Ap2[7]("DfDWGzGYsAeVcX",(0x18),2))))).LocalPlayer.Character.HumanoidRootPart
.Position).Magnitude;
if x6MA>(0x1400*0x2+0x1e50)and _G.Settings.Farm[((Ap2[7]("eeGcGsefeRGqsYstbA",(0xb5),4)) .. (Ap2[7]("ebGVDzefGWecsesX",(0xb5),4)))]==((Ap2[7]("GcGRsfezsYsRsbcDWc",(0xfa),2)))then
(game:GetService(((Ap2[7]("DAffYVfefqDcGXDYGe",(0x8f),4)) .. (Ap2[7]("YzDGYcfffGDWDRGA",(0x8f),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zqARXfAXfVftDRsDDRefstcbcqtXWf",(0x66),1))),
Vector3.new((923.21252441406*1.0),(126.9760055542+0x0),(32852.83203125+0x1-0x1)));
end
TweenPlayer(MaterialPos);
end
end
end);
end
end
end);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x9c6a) end
SettingsSection=pUAM.SettingsTab:Section({
Title=((Ap2[7]("cGqDtAGDcGWA",(0xc0),3))),
TextXAlignment=((Ap2[7]("tXsffGsG",(0x4e),3)))
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x2bdc) end
SpinPositionToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("VVzsYWVsqbDD",(0x99),6))),
Desc=((Ap2[7]("zDctGzXYeY",(0xe1),1)) .. (Ap2[7]("tAqbGeeefW",(0xe1),1)) .. (Ap2[7]("teWYAAsVGe",(0xe1),1)) .. (Ap2[7]("zcWcGW",(0xe1),1))),
Value=_G.Settings.Setting[((Ap2[7]("YYYtfGfADfDXDWsARteAeVeVcA",(0x14),2)))],
Callback=function(_knbje)
_G.Settings.Setting[((Ap2[7]("sWefezezbYcssVsqtVtscscecb",(0xca),4)))]=_knbje;
(getgenv()).SaveSetting();
end
});
FarmDistanceSlider=pUAM.SettingsTab:Slider({
Title=((Ap2[7]("qYYAAezYYAfGzzDYGRAYDYGW",(0xc6),4))),
Step=((1+0x2d6)-0x2d6),
Value={
Min=((10+0x21f)-0x21f),
Max=((50+0x3d)-0x3d),
Default=_G.Settings.Setting[((Ap2[7]("fDAqAYAbeqDzYzYRYqDefqDqGA",(0x76),4)))]
},
Callback=function(_mofCm)
_G.Settings.Setting[((Ap2[7]("eDbGGYefsAbXYqfVftYVcWeWGR",(0xc1),3)))]=_mofCm;
end
});
if(((1298*1627+6)%59)>=0x3b)then end
PlayerTweenSpeedSlider=pUAM.SettingsTab:Slider({
Title=((Ap2[7]("ebfcYYcezbztczzfqzttVXbA",(0xba),5))),
Step=(0x1c-0x1b),
Value={
Min=(0x2*0x5+0x0),
Max=(0x2a9-0x14b),
Default=_G.Settings.Setting[((Ap2[7]("VbVtzGqezRqs",(0x60),6)) .. (Ap2[7]("VtVtqAzbqYWs",(0x60),6)) .. (Ap2[7]("bqVtqAzGqAWs",(0x60),6)))]
},
Callback=function(rD4u)
_G.Settings.Setting[((Ap2[7]("ztYYGVAYYeAcftfDGs",(0x51),2)) .. (Ap2[7]("XWAAAtADftsYYWfWDY",(0x51),2)))]=rD4u;
end
});
BringMobToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("RcRGfcRtWfVW",(0xaa),3))),
Value=(((2-1)==0x1)),
Callback=function(_SnT)
_G.Settings.Setting[((Ap2[7]("qDRAfttfeXDVVezYDq",(0x95),3)))]=_SnT;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x3df0) end
spawn(function()
while task.wait()do
if _G.Settings.Setting[((Ap2[7]("VbqczAzWzGRzbAqeqD",(0x2f),5)))]then
pcall(function()
for _xe3GK,OCa in pairs(game.Workspace.Enemies:GetChildren())do
if not string.find(OCa.Name,((Ap2[7]("DeeqtVtt",(0x7c),5))))and OCa.Name==MonFarm and
(OCa.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
BringMobDistance then
OCa.HumanoidRootPart.CFrame=PosMon;
OCa.HumanoidRootPart.Size=Vector3.new((0x1f6-0x1f5),(0x1f-0x1e),(0x1f-0x1e));
end
end
end);
end
end
end);
local _XEr={((Ap2[7]("VVtGWV",(0xe2),5))),((Ap2[7]("YDAYAzGbXqXW",(0x9d),5))),((Ap2[7]("fbDeXb",(0x7),2)))};
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x19ed) end
BringMobDropdown=pUAM.SettingsTab:Dropdown({
Title=((Ap2[7]("eXGtfGeGsbDctqWzeXWfVfsf",(0x9d),2))),
Value=_G.Settings.Setting[((Ap2[7]("VsVzzfVRWeXAAszqVRYRfRfqGXYc",(0x10),6)))],
Values=_XEr,
Callback=function(_VCM)
_G.Settings.Setting[((Ap2[7]("DfDWGzDeYYeVtfeRDeceReRRWbcG",(0xa4),6)))]=_VCM;
end
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x20d6) end
local Kvo6S={((Ap2[7]("sYADYb",(0x34),5))),((Ap2[7]("fbsRssfDsesf",(0x11),5))),((Ap2[7]("AWDDGf",(0x7f),5))),((Ap2[7]("szsYGfWRcXeG",(0xab),2)))};
if(((1693*439+1)%37)>=0x25)then end
FastAttackMethodDropdown=pUAM.SettingsTab:Dropdown({
Title=((Ap2[7]("bYWcWcYsqtVs",(0x76),3)) .. (Ap2[7]("tXbcscYeGRqs",(0x76),3)) .. (Ap2[7]("eYtRDcXesRqs",(0x76),3))),
Value=_G.Settings.Setting[((Ap2[7]("AGYsDRGtfzGf",(0x9f),1)) .. (Ap2[7]("YsfYGtDzsDfY",(0x9f),1)) .. (Ap2[7]("AqYcGVDc",(0x9f),1)))],
Values=Kvo6S,
Callback=function(dxUn)
_G.Settings.Setting[((Ap2[7]("AYYeDcGc",(0x9e),1)) .. (Ap2[7]("sDXeDqGc",(0x9e),1)) .. (Ap2[7]("fGYDGAXV",(0x9e),1)) .. (Ap2[7]("AcYtGqDt",(0x9e),1)))]=dxUn;
end
});
spawn(function()
while wait()do
if _G.Settings.Setting[((Ap2[7]("YqXDAAYWsbAt",(0x4a),5)) .. (Ap2[7]("AbAAXffbfssc",(0x4a),5)) .. (Ap2[7]("YGXRXefR",(0x4a),5)))]==((Ap2[7]("YbDYee",(0x99),5)))then
_G.Settings.Setting[((Ap2[7]("AqYRDVDGXDGesqtccA",(0x9a),1)) .. (Ap2[7]("fWYXAqsGDAsWeWtD",(0x9a),1)))]=(0.32+0x1-0x1);
elseif _G.Settings.Setting[((Ap2[7]("steYGGGc",(0xba),4)) .. (Ap2[7]("cqtYGDGc",(0xba),4)) .. (Ap2[7]("GVeXGVRV",(0xba),4)) .. (Ap2[7]("sAGDeDet",(0xba),4)))]==((Ap2[7]("tccXeRWfWXsq",(0x94),2)))then
_G.Settings.Setting[((Ap2[7]("bcfRVDVcGzbX",(0x5b),3)) .. (Ap2[7]("VztqRGztXqqf",(0x5b),3)) .. (Ap2[7]("RztGYtAzqX",(0x5b),3)))]=(0.22+0x1-0x1);
elseif _G.Settings.Setting[((Ap2[7]("sDsbsfeA",(0xdc),6)) .. (Ap2[7]("sDsVGffW",(0xdc),6)) .. (Ap2[7]("YXsDsGsb",(0xdc),6)) .. (Ap2[7]("eGeVtAet",(0xdc),6)))]==((Ap2[7]("VfzqAs",(0xb4),4)))then
_G.Settings.Setting[((Ap2[7]("AAfcqbzDXVYz",(0x83),2)) .. (Ap2[7]("fYqqzVXezRXA",(0x83),2)) .. (Ap2[7]("qXzzzWXcfA",(0x83),2)))]=(0.17+0x1-0x1);
elseif _G.Settings.Setting[((Ap2[7]("fqXRYVYG",(0x7a),1)) .. (Ap2[7]("GtYRYRYG",(0x7a),1)) .. (Ap2[7]("AcXtfGsA",(0x7a),1)) .. (Ap2[7]("fGXDfRfD",(0x7a),1)))]==((Ap2[7]("DffeAssqGDYc",(0xe7),2)))then
_G.Settings.Setting[((Ap2[7]("ccWfWebbtWVzqGzXAe",(0x13),1)) .. (Ap2[7]("WbWcqGzbbqzYzXzV",(0x13),1)))]=(0.12+0x1-0x1);
end
end
end);
if Ap2[6](Ap2[10][2])~=273819350 then error(0x2324) end
spawn(function()
while wait()do
if _G.Settings.Setting[((Ap2[7]("GqeWszsVssYVDsetee",(0x70),5)))]then
pcall(function()
if _G.Settings.Setting[((Ap2[7]("VRqszWqAqWRcbWqbqYGVfsAtAXAD",(0xb2),5)))]==((Ap2[7]("sAfszG",(0x5e),1)))then
BringMobDistance=(0x1f*0x2+0x58);
elseif _G.Settings.Setting[((Ap2[7]("ssfbYGzttsztbADDqWfDsVeYeRtY",(0x59),3)))]==((Ap2[7]("sDzDRADGYGAA",(0x80),3)))then
BringMobDistance=(0x1b2-0xb8);
elseif _G.Settings.Setting[((Ap2[7]("fGfVGAftADGzsGGbftttctcbRqts",(0xb2),6)))]==((Ap2[7]("XVGfGG",(0xee),4)))then
BringMobDistance=((800+0x2b1)-0x2b1);
end
end);
end
end
end);
AttackAuraToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("GWYVYfsXXAVYtRqsVbRzWGtA",(0x35),1))),
Desc=((Ap2[7]("XRsVGVXees",(0x88),5)) .. (Ap2[7]("GsXzsRefXt",(0x88),5)) .. (Ap2[7]("GfstXAsceD",(0x88),5)) .. (Ap2[7]("XRsbeRXsGR",(0x88),5)) .. (Ap2[7]("Ge",(0x88),5))),
Value=_G.Settings.Items[((Ap2[7]("VszVXtXqXAfqetsRGWGfsG",(0x5c),1)))],
Callback=function(_xJh2)
_G.Settings.Items[((Ap2[7]("GXfetWWfsXtWfqbGVcYqYX",(0xcb),3)))]=_xJh2;
(getgenv()).SaveSetting();
end
});
spawn(function()
(game:GetService(((Ap2[7]("WtbAbYWbbsVWzDqXqXXR",(0x9c),2))))).RenderStepped:Connect(function()
if _G.Settings.Setting[((Ap2[7]("qAqcqqzezszRRqbRzVzsqf",(0xae),5)))]and(not _G.Settings.Main[((Ap2[7]("AczbGDeYebDA",(0xf7),6)) .. (Ap2[7]("DGYYXGGWeceA",(0xf7),6)) .. (Ap2[7]("fDYcXGeYeXsG",(0xf7),6)) .. (Ap2[7]("GGGsGfeWsf",(0xf7),6)))])and
(not _G.Settings.Main[((Ap2[7]("zfVRVtbeteqG",(0xa5),5)) .. (Ap2[7]("VfVVbAtcqAVe",(0xa5),5)) .. (Ap2[7]("VbtzqAbtVGVs",(0xa5),5)) .. (Ap2[7]("VsVVVG",(0xa5),5)))])then
pcall(function()
Attack();
end);
end
end);
end);
GraphicSettingSection=pUAM.SettingsTab:Section({
Title=((Ap2[7]("GqseRctctYbGttRbVVWzRGzt",(0xe4),6))),
TextXAlignment=((Ap2[7]("zbYRtWRR",(0x91),3)))
});
HideNotificationToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("cYczGqWYVfsAVYVAtsqeqfcW",(0x74),2))),
Value=_G.Settings.Setting[((Ap2[7]("ssfcDADfeW",(0x45),2)) .. (Ap2[7]("fAfGfAfVeG",(0x45),2)) .. (Ap2[7]("YqYRDDDcDR",(0x45),2)) .. (Ap2[7]("fqDD",(0x45),2)))],
Callback=function(_RSyDh)
_G.Settings.Setting[((Ap2[7]("qRzYzDAb",(0x94),2)) .. (Ap2[7]("VWqsXzDD",(0x94),2)) .. (Ap2[7]("qbqVzszW",(0x94),2)) .. (Ap2[7]("qXqVqcXf",(0x94),2)) .. (Ap2[7]("ze",(0x94),2)))]=_RSyDh;
StopTween(_G.Settings.Setting[((Ap2[7]("esDWsAeV",(0xc3),1)) .. (Ap2[7]("XzebsRsb",(0xc3),1)) .. (Ap2[7]("DeDDsbeW",(0xc3),1)) .. (Ap2[7]("DqGesbes",(0xc3),1)) .. (Ap2[7]("DA",(0xc3),1)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Setting[((Ap2[7]("sfGseAeGRzte",(0xb7),4)) .. (Ap2[7]("DbDbGbeDeesA",(0xb7),4)) .. (Ap2[7]("GRDbGbGWeA",(0xb7),4)))]then
game.Players.LocalPlayer.PlayerGui.Notifications.Enabled=((not(0x0==0x0)));
else
game.Players.LocalPlayer.PlayerGui.Notifications.Enabled=((1<2));
end
end
end);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xa025) end
HideDamageTextToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("VWYzfqqWDADq",(0xc0),4)) .. (Ap2[7]("qXXVYRqqYRYR",(0xc0),4)) .. (Ap2[7]("VqffDsqVfbfA",(0xc0),4))),
Value=_G.Settings.Setting[((Ap2[7]("GqeesDGb",(0xe3),6)) .. (Ap2[7]("eeefDzfD",(0xe3),6)) .. (Ap2[7]("AcessYsG",(0xe3),6)) .. (Ap2[7]("eVsRsXet",(0xe3),6)))],
Callback=function(_x4vHX)
_G.Settings.Setting[((Ap2[7]("fffWDcfA",(0xe),6)) .. (Ap2[7]("fWftYDXc",(0xe),6)) .. (Ap2[7]("qqfbDsDR",(0xe),6)) .. (Ap2[7]("DYDzDGfV",(0xe),6)))]=_x4vHX;
StopTween(_G.Settings.Setting[((Ap2[7]("GGscescf",(0xd5),1)) .. (Ap2[7]("fVGDeYcW",(0xd5),1)) .. (Ap2[7]("sbsseeVe",(0xd5),1)) .. (Ap2[7]("DcsGsWtY",(0xd5),1)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xf770) end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Setting[((Ap2[7]("tsWYsDsbsqRe",(0xa),2)) .. (Ap2[7]("RWeVsYszsRtV",(0xa),2)) .. (Ap2[7]("eGettYcR",(0xa),2)))]then
(game:GetService(((Ap2[7]("sXsRebsG",(0x6d),5)) .. (Ap2[7]("DWsbsVeV",(0x6d),5)) .. (Ap2[7]("DssWDzeV",(0x6d),5)) .. (Ap2[7]("DVeVsVsq",(0x6d),5)) .. (Ap2[7]("Ds",(0x6d),5))))).Assets.GUI.DamageCounter.Enabled=((2<1));
else
(game:GetService(((Ap2[7]("VAsVYczDRAVq",(0x4),3)) .. (Ap2[7]("RXVqRcRGWXqV",(0x4),3)) .. (Ap2[7]("WVccqGVXXV",(0x4),3))))).Assets.GUI.DamageCounter.Enabled=((0x0==0x0));
end
end
end);
BlackScreenToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("DsARXGeYbWqY",(0x44),1))),
Value=_G.Settings.Setting[((Ap2[7]("AfYtGeDcsefXGXcGcWWcRRRb",(0xa1),1)))],
Callback=function(_qKXl6)
_G.Settings.Setting[((Ap2[7]("cWRXVqVAbqWtVtAVXfXAfYYD",(0x19),1)))]=_qKXl6;
StopTween(_G.Settings.Setting[((Ap2[7]("VYqYqcqfzcAXDRXeAGAqARDW",(0x6b),2)))]);
(getgenv()).SaveSetting();
end
});
if(((2863*2727+2)%54)==0x31)then end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Setting[((Ap2[7]("AbfsfcfefcezAzYRfDYeYGGf",(0xcf),5)))]then
(game:GetService(((Ap2[7]("XXXtXDYAAYYeAf",(0x34),6))))).LocalPlayer.PlayerGui.Main.Blackscreen.Size=UDim2.new((0x84*0x2+0xec),((0+0x22f)-0x22f),(0x63*0x2+0x12e),(0x535-0x341));
else
(game:GetService(((Ap2[7]("WDWbVXbfqYVqXA",(0xa7),2))))).LocalPlayer.PlayerGui.Main.Blackscreen.Size=UDim2.new(((1+0x384)-0x384),((0+0x24)-0x24),(0x348-0x154),(0x396-0x1a2));
end
end
end);
if(((2074*3982+2)%31)>=0x1f)then end
WhiteScreenToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("eVbXRAsqWsVq",(0x50),4))),
Value=_G.Settings.Setting[((Ap2[7]("GYDeDRDDGtRYsDecGzsAsesY",(0xa5),4)))],
Callback=function(hUEWH)
_G.Settings.Setting[((Ap2[7]("cGtYefWAbAeVWWDbfbDRWWqW",(0x61),3)))]=hUEWH;
StopTween(_G.Settings.Setting[((Ap2[7]("ARYtGRGYsbYbRbcAcsWVRqVX",(0xa5),1)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Setting[((Ap2[7]("GqcDteceWXqtqtbVVfzAqYAD",(0xe9),1)))]then
(game:GetService(((Ap2[7]("eXeceReDeztfcbttttWY",(0xf4),2))))):Set3dRenderingEnabled(((0x0==0x1)));
else
(game:GetService(((Ap2[7]("VqzbqtVXqGXzXbAqAsAD",(0xb8),5))))):Set3dRenderingEnabled((((0x1+0x0)==0x1)));
end
end
end);
MasterySettingsSection=pUAM.SettingsTab:Section({
Title=((Ap2[7]("RWtVtbbbctcAAeGzGRfXssAf",(0xa6),1))),
TextXAlignment=((Ap2[7]("tWVzbWVD",(0x2b),1)))
});
MasteryHealthSlider=pUAM.SettingsTab:Slider({
Title=((Ap2[7]("tzzXVGczbWzDRRzeAbWtAzAbcXcX",(0x70),4))),
Step=(0x22e-0x22d),
Value={
Min=((1+0x2cf)-0x2cf),
Max=(0xfa0-0xf3c),
Default=_G.Settings.Setting[((Ap2[7]("tDVVVbVezXzRXYDqYcfAYeGeGcDt",(0x29),1)))]
},
Callback=function(uDWSk)
_G.Settings.Setting[((Ap2[7]("XXzWXRAbAzDfsYYXYqDYfRDYGWse",(0x35),2)))]=uDWSk;
end
});
if(((1087*3189+1)%44)>=0x2c)then end
DevilFruitParagraph=pUAM.SettingsTab:Paragraph({
Title=((Ap2[7]("DbbVVVWcRsXfYYbfVcYbRRbz",(0x5e),3)))
});
if(((759*3608+6)%89)==0x1c)then end
MasteryFruitSkillZToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("ADGGWzXXRYAAXqWc",(0x59),2))),
Value=(((0x1+0x0)==0x1)),
Callback=function(nyjL)
_G.Settings.Setting[((Ap2[7]("tXWDesscsDsqWA",(0x1),2)) .. (Ap2[7]("RVGWecsVsGsVce",(0x1),2)) .. (Ap2[7]("sfWDezsetXtGRD",(0x1),2)))]=nyjL;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x6aef) end
MasteryFruitSkillXToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("tYqWVqWfVWqtsYAs",(0xcc),5))),
Value=(((2-1)==0x1)),
Callback=function(_zVz)
_G.Settings.Setting[((Ap2[7]("WWcszDzYXsXVqR",(0x53),6)) .. (Ap2[7]("tqzXzYqqXeXqXG",(0x53),6)) .. (Ap2[7]("becsqbzGzWXezs",(0x53),6)))]=_zVz;
(getgenv()).SaveSetting();
end
});
if(((832*879+3)%88)==0x1)then end
MasteryFruitSkillCToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("ttqWVDRzWccXXXGX",(0x84),1))),
Value=(((2-1)==0x1)),
Callback=function(b3FF)
_G.Settings.Setting[((Ap2[7]("qRfseWWGDVfeeb",(0xf7),3)) .. (Ap2[7]("fbRYXWsGGVYeAq",(0xf7),3)) .. (Ap2[7]("XRfsqRqGtbRsfV",(0xf7),3)))]=b3FF;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xd0b3) end
MasteryFruitSkillVToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("bAYYfAbqftXfRGsD",(0xa3),4))),
Value=_G.Settings.Setting[((Ap2[7]("VWWsADAYYsYVXR",(0x33),6)) .. (Ap2[7]("RqAXAYXqYeYqYG",(0x33),6)) .. (Ap2[7]("qDWsXbAGAWYeAs",(0x33),6)))],
Callback=function(_WIO)
_G.Settings.Setting[((Ap2[7]("tsGbGYWcYVDAbRDAseDbVA",(0x4a),3)) .. (Ap2[7]("sqesecfzVGfWqYYfzbcY",(0x4a),3)))]=_WIO;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x193f) end
MasteryFruitSkillFToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("WYVWbqRfbWzteYsc",(0xd4),5))),
Value=_G.Settings.Setting[((Ap2[7]("XWfYDeDzeVYb",(0xa5),1)) .. (Ap2[7]("XXYADXGYsbsq",(0xa5),1)) .. (Ap2[7]("fDeXeXDVsXeX",(0xa5),1)) .. (Ap2[7]("YAeXsG",(0xa5),1)))],
Callback=function(_nA4IN)
_G.Settings.Setting[((Ap2[7]("GceXsXcAcz",(0xd3),1)) .. (Ap2[7]("fzGzeDtWcz",(0xd3),1)) .. (Ap2[7]("sReXsbVtWt",(0xd3),1)) .. (Ap2[7]("sDsWeccDbW",(0xd3),1)) .. (Ap2[7]("Gc",(0xd3),1)))]=_nA4IN;
(getgenv()).SaveSetting();
end
});
GunSkillParagraph=pUAM.SettingsTab:Paragraph({
Title=((Ap2[7]("tGGDbYefseVWRqRczebfbXAA",(0xcc),6)))
});
MasteryGunSkillZToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("etWsDXWcqcDGcWss",(0xe6),3))),
Value=((1<2)),
Callback=function(gS8)
_G.Settings.Setting[((Ap2[7]("zRVAVVfXXtzcqb",(0x3d),4)) .. (Ap2[7]("bVqAVcVsfGXszD",(0x3d),4)) .. (Ap2[7]("VtVRVzfXzW",(0x3d),4)))]=gS8;
(getgenv()).SaveSetting();
end
});
MasteryGunSkillXToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("XVebVeAsWcYtYGVX",(0x42),2))),
Value=(((2-1)==0x1)),
Callback=function(V53u)
_G.Settings.Setting[((Ap2[7]("stXcfWWVecXtGW",(0xd0),3)) .. (Ap2[7]("zcYRqVYtRtXcet",(0xd0),3)) .. (Ap2[7]("eRWVDcccWc",(0xd0),3)))]=V53u;
(getgenv()).SaveSetting();
end
});
if(((943*3602+6)%16)==0xc)then end
OthersSettingsSection=pUAM.SettingsTab:Section({
Title=((Ap2[7]("VVzGYtXtXADDzWYcGWfeXqss",(0x65),6))),
TextXAlignment=((Ap2[7]("DzfWfzfe",(0x97),4)))
});
if Ap2[6](Ap2[10][2])~=273819350 then error(0x48ae) end
AutoSetSpawnPointToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("DYYXXqDDADff",(0x29),5)) .. (Ap2[7]("DYXcARDeYffG",(0x29),5)) .. (Ap2[7]("DzYXAqDeXRXD",(0x29),5)) .. (Ap2[7]("DVYGAV",(0x29),5))),
Value=_G.Settings.Setting[((Ap2[7]("YzADYXYtARsqDG",(0x84),1)) .. (Ap2[7]("ARDAXsfsGWGRDq",(0x84),1)) .. (Ap2[7]("DqfAfWYqGDGc",(0x84),1)))],
Callback=function(_DLU)
_G.Settings.Setting[((Ap2[7]("WGfGzebD",(0x2f),3)) .. (Ap2[7]("XDYDcDVY",(0x2f),3)) .. (Ap2[7]("GGsGcDVY",(0x2f),3)) .. (Ap2[7]("DesXDsRs",(0x2f),3)) .. (Ap2[7]("XDcDfsYe",(0x2f),3)))]=_DLU;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait()do
if _G.Settings.Setting[((Ap2[7]("VsqeqDqYRR",(0xb3),5)) .. (Ap2[7]("bGzeqDRVVc",(0xb3),5)) .. (Ap2[7]("qezYqsqfRR",(0xb3),5)) .. (Ap2[7]("bezbzcqfzq",(0xb3),5)))]then
pcall(function()
(game:GetService(((Ap2[7]("AceXWcGY",(0x88),3)) .. (Ap2[7]("ctsAVcqA",(0x88),3)) .. (Ap2[7]("ctGYRcYA",(0x88),3)) .. (Ap2[7]("RcsAbttA",(0x88),3)) .. (Ap2[7]("YA",(0x88),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("WYDAbzzVWttcGebGtYXYRqbVst",(0xb2),3))));
end);
end
end
end);
if(((2923*4006+2)%30)==0x1)then end
AutoObservationToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("WecezqVRWzARWWqRfDzVqtDbARXXeR",(0x75),6))),
Value=_G.Settings.Setting[((Ap2[7]("RzcqcbtRbYcX",(0x87),5)) .. (Ap2[7]("tbcttVcscDWq",(0x87),5)) .. (Ap2[7]("cRtYtstW",(0x87),5)))],
Callback=function(fGr13)
_G.Settings.Setting[((Ap2[7]("tVWbWYRb",(0x18),5)) .. (Ap2[7]("qbteRDWX",(0x18),5)) .. (Ap2[7]("RcWWWXRY",(0x18),5)) .. (Ap2[7]("WtRXRcRV",(0x18),5)))]=fGr13;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Setting[((Ap2[7]("DVsbsYeb",(0xf8),5)) .. (Ap2[7]("YbDeeDsX",(0xf8),5)) .. (Ap2[7]("ecsWsXeY",(0xf8),5)) .. (Ap2[7]("steXeceV",(0xf8),5)))]then
if not(game:GetService(((Ap2[7]("VVqbAYAzfbfqDb",(0x65),1))))).LocalPlayer.PlayerGui.ScreenGui:FindFirstChild(((Ap2[7]("eDDGGeGGGbsReReqsXeq",(0xa9),4))))then
(game:GetService(((Ap2[7]("YGYAftYfDfDAGqeeeVeVef",(0xea),6))))):CaptureController();
(game:GetService(((Ap2[7]("qcVWVsVRVqzszAXVzDXszz",(0x3b),4))))):SetKeyDown(((Ap2[7]("tYtbVsct",(0x8f),6))));
wait();
(game:GetService(((Ap2[7]("efGzseeAtAszcbRDRWRWRA",(0xac),6))))):SetKeyUp(((Ap2[7]("bYbbAsVt",(0x4f),6))));
end
end
end
end);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x77fa) end
AutoHakiToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("zDVDfbqYXcGsAqYqsXfWYetRGtfqRt",(0x37),6))),
Value=_G.Settings.Setting[((Ap2[7]("qGqYzqAYGXYWfsYYGG",(0x4e),1)))],
Callback=function(_JNUfN)
_G.Settings.Setting[((Ap2[7]("GYGAAbRcGYtGVAqqbt",(0x23),3)))]=_JNUfN;
(getgenv()).SaveSetting();
end
});
AutoRejoinToggle=pUAM.SettingsTab:Toggle({
Title=((Ap2[7]("qsbRRtXRAsWbXDYcVGAsDAqs",(0x29),2))),
Value=_G.Settings.Setting[((Ap2[7]("DfDzGXGbettYWWsfsGsWWe",(0x1),2)))],
Callback=function(wbdx)
_G.Settings.Setting[((Ap2[7]("tzWDbXbtWRVzqGAcXcfXYY",(0x24),1)))]=wbdx;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Setting[((Ap2[7]("WYWebGbcbVbfcRzYXXXRVz",(0x59),6)))]then
game.CoreGui.RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(PQ1K)
if PQ1K.Name==((Ap2[7]("bRzXXsXsYcAqffGWDReRsc",(0x63),1)))and PQ1K:FindFirstChild(((Ap2[7]("fqDWeAfceesAsDtzctcftD",(0xc0),6))))and
PQ1K.MessageArea:FindFirstChild(((Ap2[7]("tAtXcftcWbcsRARGRbqX",(0xd3),2))))then
(game:GetService(((Ap2[7]("RtVWDRRbcVzzRVbXGAcfGfAGzDssGG",(0xef),3))))):Teleport(game.PlaceId);
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Setting[((Ap2[7]("DbGsGeDeYssztVcseb",(0xcc),6)))]then
if not game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("zesqbGzzAfsWfY",(0x49),3))))then
(game:GetService(((Ap2[7]("qAqGqtzRAD",(0x92),2)) .. (Ap2[7]("qeqbqDzqXf",(0x92),2)) .. (Ap2[7]("qcVzqcqWAf",(0x92),2)) .. (Ap2[7]("zRzz",(0x92),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("eYezsRGX",(0xe9),6))));
end
end
end
end);
if(((2324*3748+1)%64)>=0x40)then end
GunSwordSection=pUAM.ItemsTab:Section({
Title=((Ap2[7]("XbAqscfAGbcA",(0x4a),6))),
TextXAlignment=((Ap2[7]("GceVcVcR",(0xdd),1)))
});
if(((3745*1876+2)%56)>=0x38)then end
AutoSecondSeaToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("stXDVbtbVeqsRetzRDzVWWWe",(0x62),1))),
Desc=((Ap2[7]("XDRDAAzszDWAzGfeYAYDDssAVGXsYA",(0x80),3))),
Value=_G.Settings.Items[((Ap2[7]("bbbzqtYYqGqYqtzWXXAcGfXWXVAfDq",(0x69),2)))],
Callback=function(_rSPia)
_G.Settings.Items[((Ap2[7]("bqzsXAXssWAVYDGsDtsDecYXRXtfWt",(0x63),1)))]=_rSPia;
StopTween(_G.Settings.Items[((Ap2[7]("eVsXtcbftetftccbRAWRzDRbRqWDqz",(0xc8),2)))]);
(getgenv()).SaveSetting();
end
});
AutoThirdSeaToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("cYqRbRWebbcAbtRscWqfDVGb",(0x78),1))),
Desc=((Ap2[7]("VWWDcYVVWAcYbcWGtqbscRcAzbRYRf",(0x5f),5))),
Value=_G.Settings.Items[((Ap2[7]("YVYRYeYRAtszsestsecfbRtqWGRY",(0x86),1)))],
Callback=function(mG6rv)
_G.Settings.Items[((Ap2[7]("AbqVzfzVGAYYAfAsAfYeezDAfDfV",(0x59),4)))]=mG6rv;
StopTween(_G.Settings.Items[((Ap2[7]("tzWDbXbtWRVcqtARADfVebebGsDD",(0x24),1)))]);
(getgenv()).SaveSetting();
end
});
if(((1075*2083+5)%61)==0x31)then end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Ap2[7]("XGWWzYRffVsYWctzReWzeAfeAbfA",(0xda),3)))]then
pcall(function()
if(game:GetService(((Ap2[7]("sXsAsWeqsAefsV",(0xee),5))))).LocalPlayer.Data.Level.Value>=(0x8c8-0x2ec)and World2 then
if(game:GetService(((Ap2[7]("DDDtDWGVss",(0x2f),2)) .. (Ap2[7]("DcDzDseAee",(0x2f),2)) .. (Ap2[7]("DbDYDbDqse",(0x2f),2)) .. (Ap2[7]("GVeY",(0x2f),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("fRXbYzfYYsYGAqfcYsYYfXGRDzDR",(0xce),5))),((Ap2[7]("fcAqAeAXXXXqXX",(0x3f),5))))==
(0xd6-0xd6)then
TweenPlayer(CFrame.new(-(1926.3221435547*1.0),(12.819851875305*1.0),(1738.3092041016*1.0)));
if((CFrame.new((-(1926.3221435547+0x1-0x1)),(12.819851875305+0x0),(1738.3092041016+0x1-0x1))).Position-
(game:GetService(((Ap2[7]("DtGXDbecGReqGW",(0xec),6))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x6*0x1+0x4)then
wait((1.5+0x1-0x1));
(game:GetService(((Ap2[7]("bGVDqXqVqWqA",(0x68),6)) .. (Ap2[7]("VeWqVtqYzRzX",(0x68),6)) .. (Ap2[7]("VXVWVqztzq",(0x68),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("qDqVqtzqzbXVAcXXYVfGfXDcYqDX",(0x11),6))),((Ap2[7]("YVzceGqAsz",(0xa4),3))));
end
wait((1.8+0x1-0x1));
if(game:GetService(((Ap2[7]("WctDcRtqcARzWVWRWf",(0x7),5))))).Enemies:FindFirstChild(((Ap2[7]("WeRbbAWqbRVWVAVzVV",(0xa9),2))))then
for hrb,t0i9e in pairs((game:GetService(((Ap2[7]("zbqcqWzszDzbAXAfAe",(0x4f),4))))).Enemies:GetChildren())do
if t0i9e.Name==((Ap2[7]("cXWeRbteWzWVWDWzRW",(0xd),5)))then
OldCFrameThird=t0i9e.HumanoidRootPart.CFrame;
repeat
(game:GetService(((Ap2[7]("VVqeqsqAqbXXAcXGXGYz",(0x77),2))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("DWsXsqeRezsVefesYXRRczcetDcqtX",(0xf2),5)))]);
TweenPlayer(t0i9e.HumanoidRootPart.CFrame*Pos);
t0i9e.HumanoidRootPart.CFrame=OldCFrameThird;
t0i9e.HumanoidRootPart.Size=Vector3.new((0x1d-0x1c),(0x21b-0x21a),(0xa1-0xa0));
t0i9e.Humanoid.WalkSpeed=((0+0x2c0)-0x2c0);
Attack();
(game:GetService(((Ap2[7]("VVqsXGXD",(0x63),1)) .. (Ap2[7]("qeqAADAb",(0x63),1)) .. (Ap2[7]("qRqeYeAb",(0x63),1)) .. (Ap2[7]("qXzXADXz",(0x63),1)) .. (Ap2[7]("qR",(0x63),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zYVAbAqWzzzWbqzqzW",(0x2b),5))));
until _G.Settings.Items[((Ap2[7]("AGAtfAeWYqYsfsfzGRcGDVDzGGcX",(0x27),2)))]==((0x0==0x1))or t0i9e.Humanoid.Health<=(0x11c-0x11c)or
(not t0i9e.Parent);
end
end
elseif not(game:GetService(((Ap2[7]("zDzVXezqXYAAAAAWfR",(0x67),2))))).Enemies:FindFirstChild(((Ap2[7]("YXYefbAeYzYVYDDzGW",(0x55),5))))and
((CFrame.new((-(26880.93359375+0x0)),(22.848554611206+0x0),(473.18951416016+0x1-0x1))).Position-
(game:GetService(((Ap2[7]("AqYsYcfbYsDVDz",(0xd7),5))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x9c40-0x9858)then
TweenPlayer(CFrame.new(-(26880.93359375+0x0),(22.848554611206+0x0),(473.18951416016+0x0)));
end
end
end
end);
end
end
end);
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x82f7) end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((Ap2[7]("VqqWqYWtXGAtYYAzYRYAzsDzGVesfb",(0xfc),6)))]and World1 then
pcall(function()
local ye0=(game:GetService(((Ap2[7]("GqesecsbestVtz",(0xf7),5))))).LocalPlayer.Data.Level.Value;
if ye0>=(0x36*0x2+0x250)and World1 then
if(game:GetService(((Ap2[7]("XbzczWXsXDXbYXYfYe",(0x5f),4))))).Map.Ice.Door.CanCollide==((2<1))and
(game:GetService(((Ap2[7]("tzWRRXRDWzWcRsRXRG",(0x12),5))))).Map.Ice.Door.Transparency==((1+0x6c)-0x6c)then
local _PTE=CFrame.new((4849.29883+0x1-0x1),(5.65138149*1.0),(719.611877*1.0));
repeat
TweenPlayer(_PTE);
wait();
until(_PTE.Position-
(game:GetService(((Ap2[7]("ezsstWsqcVccWb",(0xec),2))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((3+0x2a3)-0x2a3)or
_G.Settings.Items[((Ap2[7]("YVzqXDXqeYfDYsYqYsYVfbtGGsDRGf",(0x6a),4)))]==(((1+1)==0x1));
wait((1.1*1.0));
(game:GetService(((Ap2[7]("RXRARGRtWRVD",(0xd2),2)) .. (Ap2[7]("tzWsRVWfRWbG",(0xd2),2)) .. (Ap2[7]("RGRRWsRVWs",(0xd2),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("sztecWcGbR",(0xea),2)) .. (Ap2[7]("RActtVctcb",(0xea),2)) .. (Ap2[7]("RYtGtVRYcc",(0xea),2)) .. (Ap2[7]("tVtsccctcb",(0xea),2)) .. (Ap2[7]("cDcW",(0xea),2))),
((Ap2[7]("VDqqqRzqzeXAAcAfzW",(0x40),6))));
wait((0.5+0x1-0x1));
EquipWeapon(((Ap2[7]("sGeRGc",(0xe9),6))));
repeat
TweenPlayer(CFrame.new((1347.7124+0x0),(37.3751602+0x1-0x1),-(1325.6488+0x0)));
wait();
until(Vector3.new((1347.7124+0x1-0x1),(37.3751602*1.0),(-(1325.6488*1.0)))-
(game:GetService(((Ap2[7]("cDsVtVsRcftWtz",(0xe0),4))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x5d-0x5a)or
_G.Settings.Items[((Ap2[7]("eqsAtRbDtstDtRcVRYWWzGRVRzWGzX",(0xc7),2)))]==(((0x1-0x1)==0x2));
wait((0.5+0x1-0x1));
elseif(game:GetService(((Ap2[7]("RzcRtXtDczcctstXtG",(0x82),5))))).Map.Ice.Door.CanCollide==((2<1))and
(game:GetService(((Ap2[7]("zAzRXfzWzzXqXqAtfs",(0x6a),2))))).Map.Ice.Door.Transparency==(0x1d0-0x1cf)then
if(game:GetService(((Ap2[7]("WqWfWVRcbeVtzRqVqD",(0x9),1))))).Enemies:FindFirstChild(((Ap2[7]("qWzbzcWcVszszVqDztqeqt",(0x2d),5))))then
for jvODF,NZP in pairs((game:GetService(((Ap2[7]("VsAbADfYfzDzGfDesV",(0x72),1))))).Enemies:GetChildren())do
if NZP.Name==((Ap2[7]("AVYDGzXVeAsseWcXcqWqWq",(0x9e),1)))then
if not NZP.Humanoid.Health<=((0+0x2ea)-0x2ea)then
if NZP:FindFirstChild(((Ap2[7]("fGfsftDXGDDzDqtY",(0x2e),2))))and NZP:FindFirstChild(((Ap2[7]("zqXeARAGADDt",(0x68),2)) .. (Ap2[7]("zcXGXbfXYGYs",(0x68),2)) .. (Ap2[7]("XsAXYtDX",(0x68),2))))and
NZP.Humanoid.Health>(0x240-0x240)then
OldCFrameSecond=NZP.HumanoidRootPart.CFrame;
repeat
(game:GetService(((Ap2[7]("tRebstcttWtftDceRARD",(0xd8),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("fsfGWYWAbzzqszYcfsADsfeAqzDVft",(0xf2),3)))]);
NZP.Humanoid.WalkSpeed=(0x24f-0x24f);
NZP.HumanoidRootPart.Size=Vector3.new(((1+0x14d)-0x14d),(0x9d-0x9c),((1+0x2a2)-0x2a2));
NZP.HumanoidRootPart.CFrame=OldCFrameSecond;
TweenPlayer(NZP.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Ap2[7]("bWzYzXqqGqYtAVAeAVXAXtDcfGXeXA",(0x39),5)))]or(not NZP.Parent)or
NZP.Humanoid.Health<=(0x0-0x0);
end
else
(game:GetService(((Ap2[7]("RGcscAcRRY",(0xf3),4)) .. (Ap2[7]("cDcWtVRARs",(0xf3),4)) .. (Ap2[7]("RDttcYcDRR",(0xf3),4)) .. (Ap2[7]("cXcs",(0xf3),4))))).Remotes.CommF_:InvokeServer(
((Ap2[7]("csbDbtqRqRqqfAARfqfVfYDeDteceb",(0x2f),1))));
end
end
end
elseif(game:GetService(((Ap2[7]("AbAzfADW",(0x5b),2)) .. (Ap2[7]("ADYqfffD",(0x5b),2)) .. (Ap2[7]("ADfbfYft",(0x5b),2)) .. (Ap2[7]("YAYqYDYq",(0x5b),2)) .. (Ap2[7]("ft",(0x5b),2))))):FindFirstChild(((Ap2[7]("szDRscYzDfcAtGWYWbRXVt",(0xbc),1))))then
TweenPlayer(
((game:GetService(((Ap2[7]("AWGcGzDqsbeW",(0xa9),1)) .. (Ap2[7]("YtDtDRDeDesb",(0xa9),1)) .. (Ap2[7]("YeDqDqDGsX",(0xa9),1))))):FindFirstChild(((Ap2[7]("czcVWsWsbDbDRRcYqXqsVe",(0x6a),6))))).HumanoidRootPart
.CFrame*CFrame.new(((5+0x97)-0x97),(0x4*0x2+0x2),(0x4d-0x46)));
end
end
end
end);
end
end
end);
GunSwordSection=pUAM.ItemsTab:Section({
Title=((Ap2[7]("sscRGWWRRbeVbebqtGVRzAcR",(0x78),2))),
TextXAlignment=((Ap2[7]("cXDsfVsA",(0x4a),3)))
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x343b) end
AutoSuperHumanToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("GWecYbAttzVWGqAbeeVfeYeGXeeGXX",(0x71),3))),
Value=_G.Settings.Items[((Ap2[7]("YAYtYqftsDXY",(0x4e),5)) .. (Ap2[7]("AGYVfzYGsDAc",(0x4e),5)) .. (Ap2[7]("AGfXfWfc",(0x4e),5)))],
Callback=function(_AN6f)
_G.Settings.Items[((Ap2[7]("fVXqADAq",(0x7a),4)) .. (Ap2[7]("GqfXAfAV",(0x7a),4)) .. (Ap2[7]("AcAAetDG",(0x7a),4)) .. (Ap2[7]("XcAeYsAz",(0x7a),4)))]=_AN6f;
StopTween(_G.Settings.Items[((Ap2[7]("fsXeXDXYDRfDAAAA",(0xc3),5)) .. (Ap2[7]("AfXAGXYGAzXRXGXz",(0xc3),5)))]);
(getgenv()).SaveSetting();
end
});
AutoDeathStepToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("fGcWsVDsRstqGYtGWDeYbWWRqfYb",(0x19),4))),
Value=_G.Settings.Items[((Ap2[7]("bWcbRYRbXXqAbGbqbXVAAqzXVDqtqY",(0x8),4)))],
Callback=function(_ZPL2K)
_G.Settings.Items[((Ap2[7]("zAqzXsqzbGAeYWYAYqAezWGfeAeWDX",(0xf8),6)))]=_ZPL2K;
StopTween(_G.Settings.Items[((Ap2[7]("XYDfGVsfYzDecXtcRzReqAqsVfzzzV",(0xaf),1)))]);
(getgenv()).SaveSetting();
end
});
if(((3292*3463+3)%85)>=0x55)then end
AutoSharkmanKarateToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("feGeeqGY",(0x14),1)) .. (Ap2[7]("GDscYVXe",(0x14),1)) .. (Ap2[7]("eYfGsqXV",(0x14),1)) .. (Ap2[7]("ftGRssbA",(0x14),1)) .. (Ap2[7]("qb",(0x14),1))),
Value=_G.Settings.Items[((Ap2[7]("XfDRDtGeAe",(0x5d),5)) .. (Ap2[7]("XDGeDzGAGW",(0x5d),5)) .. (Ap2[7]("YfGAAbsYGs",(0x5d),5)) .. (Ap2[7]("fXGqDtGb",(0x5d),5)))],
Callback=function(_rB7f)
_G.Settings.Items[((Ap2[7]("tXGAGseAWG",(0xbd),4)) .. (Ap2[7]("sWGVGtetet",(0xbd),4)) .. (Ap2[7]("eXGtRWtGsD",(0xbd),4)) .. (Ap2[7]("DzeGGseW",(0xbd),4)))]=_rB7f;
StopTween(_G.Settings.Items[((Ap2[7]("XXDAGfsG",(0xb1),1)) .. (Ap2[7]("eAsYDqec",(0xb1),1)) .. (Ap2[7]("YcGcDesD",(0xb1),1)) .. (Ap2[7]("eAszDeet",(0xb1),1)) .. (Ap2[7]("YXDXDY",(0xb1),1)))]);
(getgenv()).SaveSetting();
end
});
AutoElectricClawToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("XYcVqtADqWXGsqeqefeRbGVqfGRt",(0xd9),3))),
Value=_G.Settings.Items[((Ap2[7]("YzAqAbXRDYAR",(0xc7),5)) .. (Ap2[7]("XYXqXWAAAXfe",(0xc7),5)) .. (Ap2[7]("XVDWYWXcXfYt",(0xc7),5)))],
Callback=function(_pw0)
_G.Settings.Items[((Ap2[7]("sRGWGGsWYs",(0xb7),1)) .. (Ap2[7]("sqDYDDsssf",(0xb7),1)) .. (Ap2[7]("DcDsDYfDDD",(0xb7),1)) .. (Ap2[7]("GsDzGe",(0xb7),1)))]=_pw0;
StopTween(_G.Settings.Items[((Ap2[7]("YsDAXqtbsc",(0x92),3)) .. (Ap2[7]("eYtAAzAVfc",(0x92),3)) .. (Ap2[7]("AAWGszDVDR",(0x92),3)) .. (Ap2[7]("fqbVRW",(0x92),3)))]);
(getgenv()).SaveSetting();
end
});
if(((1605*3395+6)%81)>=0x51)then end
AutoDragonTalonToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("DVWfcGGzWzReeRcRbDsbVbWczWDD",(0x31),4))),
Value=_G.Settings.Items[((Ap2[7]("YXYAffGGXVeD",(0x91),1)) .. (Ap2[7]("AffGYXGGDfXX",(0x91),1)) .. (Ap2[7]("fGfGYWGGDf",(0x91),1)))],
Callback=function(YOs)
_G.Settings.Items[((Ap2[7]("VWqYqXzq",(0x31),5)) .. (Ap2[7]("WRVfqezX",(0x31),5)) .. (Ap2[7]("zVztzRWA",(0x31),5)) .. (Ap2[7]("bqzeztzq",(0x31),5)) .. (Ap2[7]("zD",(0x31),5)))]=YOs;
StopTween(_G.Settings.Items[((Ap2[7]("fReGAVAzYGeX",(0x57),2)) .. (Ap2[7]("GqAsAVYbfcYz",(0x57),2)) .. (Ap2[7]("AsAVYsfcDV",(0x57),2)))]);
(getgenv()).SaveSetting();
end
});
if(((3351*849+4)%42)==0x0)then end
AutoGodHumanToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("bRzcRGVtVzWbXcXcbqADfcqGYsGAzs",(0x19),2))),
Value=_G.Settings.Items[((Ap2[7]("fRXWAAAWezDVYRfRtfeXftDGGeDq",(0x77),4)))],
Callback=function(XHg)
_G.Settings.Items[((Ap2[7]("bbqXVWVRXqfVXXzbYWGcAAAfAcGD",(0x63),2)))]=XHg;
StopTween(_G.Settings.Items[((Ap2[7]("bczXzeAXGbfqAcAsGXYGAzXRXGXz",(0x3a),5)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xaff2) end
spawn(function()
while task.wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Ap2[7]("AefzDcGzXfGAeectbzRRRXRGVRbX",(0x9b),1)))]then
pcall(function()
if(game:GetService(((Ap2[7]("tARtVeVfztqYzX",(0x21),1))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("eztfsqsVcAtqRYcqRXbc",(0xdc),2))))or
(game:GetService(((Ap2[7]("bcVAbVqRVWqzVb",(0x6b),6))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("eVDDGDsYstcGtGtqWsRs",(0xb4),1))))or
(game:GetService(((Ap2[7]("GXcAcWtqcAtfcV",(0xfe),5))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("bfAtXefcYeeXszDfsq",(0x71),1))))or
(game:GetService(((Ap2[7]("VesDcfRXWzVVtt",(0x72),3))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("XqYGYsYXYWAVseGYGf",(0xd8),5))))or
(game:GetService(((Ap2[7]("YAYcfVfXDzDWeq",(0x3a),2))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("sYDbsVsWeRVGWWRzRWWA",(0xbc),1))))or
(game:GetService(((Ap2[7]("ftDXfbGcDRGqDW",(0xfc),6))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("AfzsXXzYXfGXYYXeARAD",(0x53),4))))or
(game:GetService(((Ap2[7]("XqAeAYYzYXfDYA",(0x26),6))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("DceWtetXWeRzRzcDqbzWzzqAXsXf",(0xe3),1))))or
(game:GetService(((Ap2[7]("fbDDGtDWeReetc",(0x1f),2))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("GbeDsfcWtWWtRYczzcbDqRqRXRAD",(0xd8),1))))or
(game:GetService(((Ap2[7]("qXDtGAXtYAXceY",(0x98),3))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("cYVbbeqtqeqVAYXtscXsGqDXDDebeq",(0x31),1))))or
(game:GetService(((Ap2[7]("AqXsAsXDAVAGAc",(0x6a),4))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("RfcWWGRWbfqXAYbWVzVRqfqfzWzWAs",(0x8e),2))))or
(game:GetService(((Ap2[7]("bDzVqzzYqVzszA",(0x34),5))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("XWXzADYbfAfAGz",(0x54),2))))or
(game:GetService(((Ap2[7]("AVYGYAfqYzDffX",(0x17),6))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("sqDYDDsssftttY",(0xb7),1))))or
(game:GetService(((Ap2[7]("csVebbVczezDXR",(0x2b),1))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("VAzVqWqtzbzsqWAbGbfRARAYXs",(0x34),5))))or
(game:GetService(((Ap2[7]("fAfcDVDXGzGWsq",(0x2a),2))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("bXADXqfVYGfeGqDcfVGfezcscq",(0x6d),1))))or
(game:GetService(((Ap2[7]("WAcRRRcsWXRtRb",(0xfd),4))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("VDYAXVeWzAeAqVVcGGzXYz",(0x94),3))))or
(game:GetService(((Ap2[7]("btVXqDVszezYAG",(0x93),2))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("RqcGtGteWAWGztceWqRqWW",(0x89),5))))or
(game:GetService(((Ap2[7]("cDRVVzbYVVbsbA",(0x1c),5))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("VqqGzGzeqAqGRtVAqfAfAfAs",(0xb1),5))))or
(game:GetService(((Ap2[7]("WseqDDDbWYRWff",(0xc9),3))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("zVVttsDYYYsteWGebGVXzqRt",(0x13),3))))or
(game:GetService(((Ap2[7]("YAYcfVfXDzDWeq",(0x3a),2))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("tWetstscsAsqtzts",(0xce),4))))or
(game:GetService(((Ap2[7]("tbsXRGAtfVXAee",(0x9c),3))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("fVARYRYWYffXDAfc",(0x80),4))))then
if(game:GetService(((Ap2[7]("WDWbWbVfVW",(0xc),1)) .. (Ap2[7]("tGWtWtVRVe",(0xc),1)) .. (Ap2[7]("WGRVRfbVVf",(0xc),1)) .. (Ap2[7]("tAWb",(0xc),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("ccWWWtqsVYqRqtzYAWAffDYVGA",(0x17),1))),((0x0==0x0)))==(0x37f-0x37e)then
if(game:GetService(((Ap2[7]("sseXsXGVseeqsY",(0xc3),4))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("WXcfcVRVRGWDRbWcbRbY",(0xff),4))))and
((game:GetService(((Ap2[7]("qDVVbzVYbVVsVA",(0x24),5))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("VcqVqtqszWztXbXtXRff",(0x72),2))))).Level.Value>=
(0x6*0x42+0x4)or(game:GetService(((Ap2[7]("WfWWbzbYqAVVXX",(0xa8),2))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("cGcAReWsWfbebYVeqDbW",(0x7f),6))))and
((game:GetService(((Ap2[7]("RYtftVcXtfcAcf",(0x5),5))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("RGtetXttcttzcAtbWzWG",(0x3),5))))).Level
.Value>=(0x960-0x7d0)then
(game:GetService(((Ap2[7]("ecWtRcDcRcfcWtYcAR",(0xc0),3)) .. (Ap2[7]("RcbcecAtXcztDRsc",(0xc0),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("VXVfsDVDXcsRzVbzXfeYzDsG",(0xae),3))));
end
else
_J5e:Notify({
Title=((Ap2[7]("GDsteXsteteYeWeDsececfcs",(0xf1),5))),
Content=((Ap2[7]("VVzcAcDtzWXsYz",(0x7b),2)) .. (Ap2[7]("qAzGzAzfAbGeAt",(0x7b),2)) .. (Ap2[7]("zfXsXYXAAG",(0x7b),2))),
Icon=((Ap2[7]("zbXfAAAW",(0x7b),2))),
Duration=(0x107-0x102)
});
end
if(game:GetService(((Ap2[7]("szsAeWsDsb",(0xcd),4)) .. (Ap2[7]("eqsGessWtA",(0xcd),4)) .. (Ap2[7]("sqeYebeqtD",(0xcd),4)) .. (Ap2[7]("eRsA",(0xcd),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("cRctWXctWebWbAbqWezDzcbz",(0x6a),6))),(((2-1)==0x1)))==(0x2e7-0x2e6)then
if(game:GetService(((Ap2[7]("eRDADAeReftWcz",(0xb8),1))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("tXbGVtcqWGDGttbVWAWs",(0xc),3))))and
((game:GetService(((Ap2[7]("YtAtXcqttcscVR",(0x20),3))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("fbqfetcbYAAWGXtsGVbA",(0x7a),3))))).Level.Value>=
(0xb1*0x2+0x2e)or(game:GetService(((Ap2[7]("DqfsDsfDDVDGDc",(0x9a),4))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("GRqbGXDAVfRtbbzqAfqe",(0x5d),3))))and
((game:GetService(((Ap2[7]("WRRfWfRXWcWAWG",(0x6),4))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("zRVqVcbAVRtzzzVVbfVf",(0x1f),5))))).Level
.Value>=(0x3520-0x3390)then
(game:GetService(((Ap2[7]("GeeDtqcscAcecfcWtc",(0xfc),5)) .. (Ap2[7]("eXGYtRcDtRcDcGtR",(0xfc),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("AcfWftesDzsWszeWcq",(0x97),1)) .. (Ap2[7]("fRYXXRGGGGsWsceG",(0x97),1))));
end
else
_J5e:Notify({
Title=((Ap2[7]("zXVDbbVbVDbebzbtVYbRbzzf",(0x1f),5))),
Content=((Ap2[7]("zDVtbXcAqebRVqbXtYVW",(0xa1),5)) .. (Ap2[7]("VzVebXVctqztVbbXVY",(0xa1),5))),
Icon=((Ap2[7]("qfAAXWfe",(0x71),1))),
Duration=(0x2*0x2+0x1)
});
end
if(game:GetService(((Ap2[7]("DbeDGReGsDtXtVtWtA",(0xc8),6)) .. (Ap2[7]("GGeXefsVtfcAsccf",(0xc8),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("WstctRWG",(0xf5),4)) .. (Ap2[7]("cAcVcAcV",(0xf5),4)) .. (Ap2[7]("tbcVcGWV",(0xf5),4)) .. (Ap2[7]("cttbRYcD",(0xf5),4)) .. (Ap2[7]("cD",(0xf5),4))),((0x0==0x0)))==
(0x2d6-0x2d5)then
if(game:GetService(((Ap2[7]("cRRWRGWtVWbcbW",(0x99),5))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("AXXXXbXXXbXzYXAteWDGfDYtfqfXDD",(0x5f),4))))and
((game:GetService(((Ap2[7]("RXRtRDbAWYbeWf",(0x94),6))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("eefeRDVDYYbAWDAAYqRzXbVbYRzWtW",(0x41),3))))).Level
.Value>=(0x4d0-0x340)or
(game:GetService(((Ap2[7]("DYeccccYWWRfWs",(0xe0),1))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("RDGYYqsbetAGbeXAAbzWqeGDtXfzqc",(0x23),3))))and
((game:GetService(((Ap2[7]("VGVVVczeqszWqt",(0x5f),6))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("sWDVDfeVsssDsssVfXDeeWsGeGsGcW",(0x6a),5))))).Level
.Value>=(0x4e0-0x350)then
(game:GetService(((Ap2[7]("bbqDVRqGzDXXXVXWXA",(0x48),6)) .. (Ap2[7]("VGqXqfzVXfAAzcAf",(0x48),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XzYbYtGtfzDXfqDfGWeXeXtqeAebRe",(0x10),2))));
end
else
_J5e:Notify({
Title=((Ap2[7]("sVtstRcqcDczRqWDbXVDVtbX",(0x85),6))),
Content=((Ap2[7]("GWfzfzctsGeA",(0xa5),4)) .. (Ap2[7]("ffDccfeGGGeA",(0xa5),4)) .. (Ap2[7]("fsDfDeGsDzRY",(0xa5),4)) .. (Ap2[7]("GqDVDAGsDcGV",(0xa5),4))),
Icon=((Ap2[7]("eceWeceq",(0xc7),4))),
Duration=(0x2*0x2+0x1)
});
end
if(game:GetService(((Ap2[7]("bXWYRbWGWVbt",(0xe),4)) .. (Ap2[7]("WARfWsWVVfWs",(0xe),4)) .. (Ap2[7]("RfRGWWWRbA",(0xe),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zXXVXcfcYXYAAzYDfbDADAezDYDVts",(0x2f),2))),((0x0==0x0)))==(0x1c6-0x1c5)then
if(game:GetService(((Ap2[7]("tbsXRGAtfVXAee",(0x9c),3))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("sqDAefbsDfWcDWXbfqzADfRGqG",(0x4e),3))))and
((game:GetService(((Ap2[7]("zAzczGAYXfAsXD",(0x43),6))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("sffVcDDVRYzAstfYsWGGVbsstb",(0x27),3))))).Level
.Value>=((400+0x214)-0x214)or
(game:GetService(((Ap2[7]("sqDVsGsqczczcf",(0xc4),1))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("DfezeGcqtqtGcVcYbqRttDtDcG",(0xfb),5))))and
((game:GetService(((Ap2[7]("sbDGDsGRDGezec",(0x68),5))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("zcVsqfqRVqqGzfzqDeYtXDADXf",(0x3a),4))))).Level
.Value>=(0x99*0x2+0x5e)then
(game:GetService(((Ap2[7]("fcfADWGXGAGGGteRtD",(0x22),2)) .. (Ap2[7]("DXDGGYDtGYGDsbsY",(0x22),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("cYcbRYRXcbWzbcbRbVqsbYXXXGVW",(0x5e),6))));
end
else
_J5e:Notify({
Title=((Ap2[7]("zebDqRztqYAqXcfbYDYRGcDs",(0x3a),1))),
Content=((Ap2[7]("RctVtVqebfRzczWGzzVzWV",(0xf3),4)) .. (Ap2[7]("cYcctVcDRYRVzGVsWfbfWY",(0xf3),4))),
Icon=((Ap2[7]("YVYsGcDD",(0xa3),1))),
Duration=(0x2*0x2+0x1)
});
end
if(game:GetService(((Ap2[7]("eeDYeReAeccX",(0xbe),1)) .. (Ap2[7]("GGGfszecGfts",(0xbe),1)) .. (Ap2[7]("GWGGsWeReG",(0xbe),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("fbDYDbGqsYGzeGsDtAssRbsqtcbf",(0xf3),2))),((not(0x1==0x0))))==(0x26-0x25)then
if(game:GetService(((Ap2[7]("fbXGXsARXGYzYc",(0x48),5))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("ztVVbfzYqsAGDqfGfGYWGGDf",(0x36),1))))and
((game:GetService(((Ap2[7]("ARYYAqfWYbDXYV",(0x1a),6))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("ctRWWsWDWzRfqRcfRGRVVAVG",(0x90),5))))).Level
.Value>=(0x3200-0x3070)or
(game:GetService(((Ap2[7]("zezqzRAsXtAbXc",(0x3e),6))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("RtWYWtWeWYtsVqqtqcqbXeqA",(0x5a),6))))and
((game:GetService(((Ap2[7]("AzYqGDGAsqsbsY",(0xa3),1))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("sAXfcGRsDRezYVVzzAzfeDqG",(0x5e),3))))).Level
.Value>=(0x320-0x190)then
if string.find((game:GetService(((Ap2[7]("cDtetXtccAcb",(0xe2),4)) .. (Ap2[7]("tGsstWcARstW",(0xe2),4)) .. (Ap2[7]("sssctztqcG",(0xe2),4))))).Remotes.CommF_:InvokeServer(
((Ap2[7]("YbAqAAYYXVfWfDYbfWfYfq",(0x47),5))),((1<2))),((Ap2[7]("WttVcWcWRs",(0xf6),4))))then
_J5e:Notify({
Title=((Ap2[7]("cAcsRDRXWRWzbXbRbqbRVezq",(0xac),2))),
Content=((Ap2[7]("tXRqbXtsVYqbzeAeDeAbYYGX",(0x24),1)) .. (Ap2[7]("WWReVbtsVsqbzDAeADfXYVGf",(0x24),1))),
Icon=((Ap2[7]("cYcDcYcs",(0xf0),4))),
Duration=(0x2*0x2+0x1)
});
else
(game:GetService(((Ap2[7]("DbGcGsDV",(0xfc),6)) .. (Ap2[7]("GDDRGGeD",(0xfc),6)) .. (Ap2[7]("GDfbGeeX",(0xfc),6)) .. (Ap2[7]("DsDReDeR",(0xfc),6)) .. (Ap2[7]("eX",(0xfc),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zDXtXfXYAeYAAVDbYAYbee",(0x50),2))));
end
end
else
_J5e:Notify({
Title=((Ap2[7]("tAtWtqRYctRfWYWtbDVtVbbD",(0x81),6))),
Content=((Ap2[7]("RRbeqeAGbtVDzb",(0xae),2)) .. (Ap2[7]("WAbXbVbfztYfqG",(0xae),2)) .. (Ap2[7]("WYWtbYVDqtYfVb",(0xae),2))),
Icon=((Ap2[7]("bXbcbWVA",(0x88),6))),
Duration=(0x2*0x2+0x1)
});
end
else
(game:GetService(((Ap2[7]("DztAWYsGWD",(0x6e),3)) .. (Ap2[7]("czAAzYfGRs",(0x6e),3)) .. (Ap2[7]("bzeXDfeDRD",(0x6e),3)) .. (Ap2[7]("sGqs",(0x6e),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("sqDbDzeXDGGVDzGGDbGDsfsRse",(0xe0),5))));
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((Ap2[7]("tYesWzbVVsRb",(0x8c),6)) .. (Ap2[7]("GqWGWzbXbfVV",(0x8c),6)) .. (Ap2[7]("WGWzbGbfWz",(0x8c),6)))]then
if(game:GetService(((Ap2[7]("AeYzYADDGzDGDs",(0xdb),5))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("qRVcbcbYbVzAWbVRzRzYqs",(0x27),5))))or
(game:GetService(((Ap2[7]("tYRcVcVYzWqfzs",(0x20),1))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("bAVqVRXRfDqVzfXYXzXGfR",(0x7a),2))))or
(game:GetService(((Ap2[7]("tXXtzAtttAbctY",(0x78),3))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("YWXYAtAsADAReVfqfefXfYft",(0x6b),4))))or
(game:GetService(((Ap2[7]("RYtftVcXtfcAcf",(0x85),5))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("AVzDXRXcXeXbGzfXYtYYYDYR",(0x5d),4))))then
if(game:GetService(((Ap2[7]("DcGAeGGtsssfce",(0x12),2))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("RqcGtGteWAWGztceWqRqWW",(0x89),5))))and
((game:GetService(((Ap2[7]("qXDtGAXtYAXceY",(0x98),3))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("VAbDVtWtcqzGzzXXXfAVzt",(0x43),6))))).Level.Value>=(0x464-0x2d4)then
(game:GetService(((Ap2[7]("VtqYzDqVAsAt",(0xb9),5)) .. (Ap2[7]("qWzfqAqGYVXz",(0xb9),5)) .. (Ap2[7]("qGzGqGqeAW",(0xb9),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("DWGAGWeVtAeqsDtfcXteWWtVctVY",(0xe4),2))));
_G.Settings.Main[((Ap2[7]("YcXtXbfeYGDVDcsWfYGYcVtRRqWqRR",(0x78),1)))]=((Ap2[7]("XVfDGzeeXYAbAffRVGebseeb",(0xd7),3)));
end
if(game:GetService(((Ap2[7]("qGbqVqbWqDVbqX",(0x31),4))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("cXRfRzRbRsRWqYzbVXVtbA",(0x94),5))))and
((game:GetService(((Ap2[7]("tzstttsGtqtetR",(0xdb),4))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("DftttbtsWbRtccqzzfzfzY",(0xeb),1))))).Level.Value>=
(0x379-0x1e9)then
(game:GetService(((Ap2[7]("VDVtVWqVXs",(0x9f),2)) .. (Ap2[7]("VcVzVszAze",(0x9f),2)) .. (Ap2[7]("VbVYVbVqXe",(0x9f),2)) .. (Ap2[7]("qVzY",(0x9f),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("feXDAsYzARXDXGfXfYXVfsfzfzYf",(0x44),5))));
_G.Settings.Main[((Ap2[7]("qAbRbXbbbGVsbGzcWRbXzAzXzqqDqe",(0xa5),5)))]=((Ap2[7]("VWqAqWzVAADbXGXWARYsAVGY",(0x62),2)));
end
if(game:GetService(((Ap2[7]("cttAcAsqcstzcf",(0xe4),4))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("AzfbftetcYDWGAeXeVefct",(0x1c),2))))and
((game:GetService(((Ap2[7]("fAfcDVDXGzGWsq",(0x2a),2))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("bfqXVbXbfeqzzGXDAAXsfb",(0x78),2))))).Level.Value<=((399+0x2e7)-0x2e7)then
_G.Settings.Main[((Ap2[7]("zcbYbtbDzVqzzVzAWYVtqcqtzeqbqq",(0x29),5)))]=((Ap2[7]("bcfsDYVfDtDWqeXGbXAqVt",(0x63),3)));
end
else
(game:GetService(((Ap2[7]("VYAtXRAWAVAYXzAzXV",(0x3e),5)) .. (Ap2[7]("qDYqXqAtXeAXXcXq",(0x3e),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("GDeGcVtb",(0xdc),1)) .. (Ap2[7]("sVeWcctq",(0xdc),1)) .. (Ap2[7]("eDeVRqtR",(0xdc),1)) .. (Ap2[7]("eAettqtW",(0xdc),1))),((Ap2[7]("WWVtVDXDqXqezGXYztYV",(0x87),2))),((Ap2[7]("WA",(0x6f),1))));
end
end
end
end);
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Ap2[7]("AYbRbbVYXV",(0xaa),2)) .. (Ap2[7]("bGVAbVVqXt",(0xaa),2)) .. (Ap2[7]("VAqqYXVcqV",(0xaa),2)) .. (Ap2[7]("VDbbqeVb",(0xaa),2)))]then
(game:GetService(((Ap2[7]("eGDzeVsbeRcGttRtRR",(0xbb),1)) .. (Ap2[7]("GfscecszsAcstqWc",(0xbb),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XzqAqYAR",(0x4d),4)) .. (Ap2[7]("qtqfzfzf",(0x4d),4)) .. (Ap2[7]("zXqtAXzz",(0x4d),4)) .. (Ap2[7]("VzzGqszW",(0x4d),4))));
if string.find((game:GetService(((Ap2[7]("fbXqAtXc",(0xc7),5)) .. (Ap2[7]("XsXtXcAA",(0xc7),5)) .. (Ap2[7]("XWXzfWAA",(0xc7),5)) .. (Ap2[7]("XAAcXcXY",(0xc7),5)) .. (Ap2[7]("XW",(0xc7),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("DGYctbRADGzRDbWXVs",(0xc),3)) .. (Ap2[7]("bcqbRAqDVcezXAqG",(0xc),3)))),
((Ap2[7]("WRbcWqbV",(0x95),6))))then
if(game:GetService(((Ap2[7]("cRRYcqWWRbbXRV",(0x9a),6))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("VVqezXqDXbGWffAXXW",(0x39),5))))or
(game:GetService(((Ap2[7]("GDfVDVfRGfDWDz",(0xa0),4))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("fXecefeVYXbcsXVcAY",(0x98),3))))then
TweenPlayer(CFrame.new(-(2604.6958*1.0),(239.432526+0x0),-(10315.1982*1.0),(0.0425701365+0x0),((0+0x318)-0x318),-(0.999093413*1.0),((0+0x210)-0x210),(0x8e-0x8d),
(0x22e-0x22e),(0.999093413+0x0),((0+0x75)-0x75),(0.0425701365*1.0)));
(game:GetService(((Ap2[7]("sWeVessX",(0xc9),4)) .. (Ap2[7]("eDezseet",(0xc9),4)) .. (Ap2[7]("eteqtDet",(0xc9),4)) .. (Ap2[7]("GqeXsesG",(0xc9),4)) .. (Ap2[7]("et",(0xc9),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("eYeeszRRtD",(0xd2),1)) .. (Ap2[7]("DAeAeVcDtV",(0xd2),1)) .. (Ap2[7]("DqGtestWtV",(0xd2),1)) .. (Ap2[7]("GDse",(0xd2),1))));
elseif(game:GetService(((Ap2[7]("GRcAcAcRWfWWbz",(0xe8),1))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("YDAbfeYbDDeAcfDbeXGWesefsDcq",(0x14),2))))and
((game:GetService(((Ap2[7]("bzVsVfzXqAzGqY",(0x65),6))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("YefDYcfzfcfXYXeWXfYDfXGqDtGb",(0x4e),5))))).Level
.Value>=(0x1a90-0x1900)then
else
Ms=((Ap2[7]("tssstAtGbzRccDcccfRfcW",(0xd7),4)));
if(game:GetService(((Ap2[7]("GsDDDeGYDzGseWeqsA",(0xaa),4))))).Enemies:FindFirstChild(Ms)then
for _En2a,_wIuDU in pairs((game:GetService(((Ap2[7]("cfcctztDGRqAeeVVeX",(0xea),3))))).Enemies:GetChildren())do
if _wIuDU.Name==Ms then
OldCFrameShark=_wIuDU.HumanoidRootPart.CFrame;
repeat
(game:GetService(((Ap2[7]("eeGYsDGqeGtAcXWXRzVR",(0xbe),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("GAcRcXcbcGtscGtcbRWXtAtXRqWDWe",(0x7d),5)))]);
_wIuDU.Humanoid.WalkSpeed=((0+0x2bc)-0x2bc);
_wIuDU.HumanoidRootPart.Size=Vector3.new((0x26-0x25),(0x7-0x6),((1+0x310)-0x310));
_wIuDU.HumanoidRootPart.CFrame=OldCFrameShark;
TweenPlayer(_wIuDU.HumanoidRootPart.CFrame*CFrame.new(((2+0x53)-0x53),(0x1b8-0x1a4),(0xe9-0xe7)));
Attack();
until not _wIuDU.Parent or _wIuDU.Humanoid.Health<=(0x0-0x0)or
_G.Settings.Items[((Ap2[7]("XcXVYAYXXeqcDADzGcYq",(0xa),6)) .. (Ap2[7]("XRYYAtfYYRAVzWGYDq",(0xa),6)))]==(((0x1-0x1)==0x2))or
(game:GetService(((Ap2[7]("tetqtRRsctRbcc",(0xae),6))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("VAqYzDAtXtGsfzADAs",(0x3b),5))))or
(game:GetService(((Ap2[7]("eXDADWGqDAGfeV",(0xe6),5))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("YsAAeRssYWzGsVbsAV",(0x97),3))));
end
end
else
TweenPlayer(CFrame.new(-(3570.18652+0x1-0x1),(123.328949*1.0),-(11555.9072+0x1-0x1),(0.465199202+0x0),
-(1.3857326e-8+0x0),(0.885206044+0x1-0x1),(4.0332897e-9+0x0),((1+0xe)-0xe),(1.35347511e-8*1.0),
-(0.885206044+0x1-0x1),-(2.72606271e-9+0x1-0x1),(0.465199202*1.0)));
wait((0x45-0x42));
end
end
else
(game:GetService(((Ap2[7]("bAbVVRVtbq",(0x7b),6)) .. (Ap2[7]("WbbeVqVDVz",(0x7b),6)) .. (Ap2[7]("WcVfVcqsbz",(0x7b),6)) .. (Ap2[7]("Vtqf",(0x7b),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XVqqzcff",(0x83),2)) .. (Ap2[7]("zGzGXVXV",(0x83),2)) .. (Ap2[7]("AGzcXVXt",(0x83),2)) .. (Ap2[7]("qbXezbAD",(0x83),2)) .. (Ap2[7]("AX",(0x83),2))));
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Ap2[7]("fGXeXbAe",(0x72),4)) .. (Ap2[7]("GefeADYX",(0x72),4)) .. (Ap2[7]("AfXsXqAb",(0x72),4)) .. (Ap2[7]("AfGWfVAc",(0x72),4)) .. (Ap2[7]("AGXD",(0x72),4)))]then
if(game:GetService(((Ap2[7]("bXbtVbbzqqqRXV",(0x9b),2))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("WtcbteWGWVbqbX",(0xf5),1))))or
(game:GetService(((Ap2[7]("WYWfWVRXWfRARf",(0xd),5))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("GGeAezeDsXsfcA",(0xf6),5))))or
(game:GetService(((Ap2[7]("XAXcXGYYAfYsAD",(0x33),6))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("RftztGWqRqRGWVWYqqttRDRDWG",(0xb),5))))or
(game:GetService(((Ap2[7]("WetztARDWzRGRs",(0x8b),5))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("WeeAqWVscWsccfcbfeAAtWGGAV",(0xb6),3))))then
if(game:GetService(((Ap2[7]("zXztzDAAXYAeXf",(0x44),6))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("GeGRGzsssbsbRR",(0x9),2))))and
((game:GetService(((Ap2[7]("bARRWRRsbXWtWb",(0xd),4))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("bqRbWtWzWfWRbY",(0xf),4))))).Level.Value>=(0x2d6-0x146)then
(game:GetService(((Ap2[7]("zsXDXYzt",(0x51),6)) .. (Ap2[7]("zzzGXXXz",(0x51),6)) .. (Ap2[7]("zzqsXAXW",(0x51),6)) .. (Ap2[7]("zYzGXzAG",(0x51),6)) .. (Ap2[7]("XW",(0x51),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("tWRtRDVDWWWbWRWzVsVbVbXRVVqtYY",(0x94),2))));
_G.Settings.Main[((Ap2[7]("eWGXGqDRDzGVDfDsXXDRszseeDsqeX",(0xe2),5)))]=((Ap2[7]("zeVDqXqsVWqYzXzWDfYGXAAAXX",(0x37),4)));
end
if(game:GetService(((Ap2[7]("bYRWWWRtbAWcWV",(0xe),4))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("VbqXqGzVXYXYfX",(0x83),2))))and
((game:GetService(((Ap2[7]("bGbVbcqeVsqWVt",(0x6f),6))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("AGYzGfDRetsVeV",(0xa2),1))))).Level.Value>=
(0x237-0xa7)then
(game:GetService(((Ap2[7]("GGeAeqebeY",(0xe7),6)) .. (Ap2[7]("GXGRsYetsf",(0xe7),6)) .. (Ap2[7]("DVeseVsWef",(0xe7),6)) .. (Ap2[7]("ebss",(0xe7),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("WAtftDWVcWRsRqRYRcWsbYqsbfVfbY",(0xef),4))));
_G.Settings.Main[((Ap2[7]("YfAVAeYAXWzeRWtcRfGbssfADWqGqb",(0x26),3)))]=((Ap2[7]("GcsGsfsXeDszefeDYDDYcYcRtz",(0xf0),5)));
end
if(game:GetService(((Ap2[7]("fDXVfzYYfVYsYA",(0xcc),5))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("XbAXAGYVfYfYeX",(0x53),2))))and
((game:GetService(((Ap2[7]("DReAeAtRtfRWWz",(0xd8),1))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("VYWXWbbfWsWqbe",(0x13),4))))).Level.Value<=(0x472-0x2e3)then
_G.Settings.Main[((Ap2[7]("AtAqYDfRfVGYcXGfGcGAeceqeqsbcG",(0x10),2)))]=((Ap2[7]("VbqXqGzVXYXYfX",(0x83),2)));
end
else
(game:GetService(((Ap2[7]("ReRcWWVG",(0xd1),2)) .. (Ap2[7]("cqWtWVWq",(0xd1),2)) .. (Ap2[7]("cqbeWbbY",(0xd1),2)) .. (Ap2[7]("RWWtRqWt",(0xd1),2)) .. (Ap2[7]("bY",(0xd1),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("WqbRVGbVVtqtbRXsXbqY",(0x57),6))));
end
end
if _G.Settings.Items[((Ap2[7]("sWGzWsbGbzRD",(0x94),6)) .. (Ap2[7]("czWAWbWDWzbz",(0x94),6)) .. (Ap2[7]("RVRXWDcDsRbe",(0x94),6)))]then
if(game:GetService(((Ap2[7]("GcDYGYfzGtGXGD",(0xa5),4))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("YADtDXRceAXcff",(0x98),3))))or
(game:GetService(((Ap2[7]("zebzbAqDzzqGqs",(0x2b),5))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("AcYfYsGeGbeceA",(0x96),1))))then
if(game:GetService(((Ap2[7]("bYRWWWRtbAWcWV",(0xe),4))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("YVXcXsfbYtYWfc",(0xca),5))))or
(game:GetService(((Ap2[7]("cGsqtqsWcDtbcX",(0xe1),4))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("RVtWcscqcYccRA",(0xee),4))))and
((game:GetService(((Ap2[7]("DYeccccYWWRfWs",(0xe0),1))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("VAVVqtqXqWzWVV",(0x5f),6))))).Level.Value>=(0x1df-0x4f)or
((game:GetService(((Ap2[7]("RWWfRzbbWVVAWq",(0x89),6))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("bWbbVqsARfeGXG",(0xae),3))))).Level.Value>=
(0x1770-0x15e0)then
if _G.Settings.Main[((Ap2[7]("VWztzDAbDeAzYVDVGz",(0x58),1)))]==((0x0==0x1))then
repeat
(game:GetService(((Ap2[7]("teWYVDzqbGqAzXAXXzfR",(0x1e),1))))).Heartbeat:wait();
TweenPlayer(CFrame.new(-(10371.4717*1.0),(330.764496+0x0),-(10131.4199*1.0)));
until not _G.Settings.Items[((Ap2[7]("ssGWWfbAbWRX",(0x98),6)) .. (Ap2[7]("cWRVWtWXWWbW",(0x98),6)) .. (Ap2[7]("RccbWXcXsebY",(0x98),6)))]or
((game:GetService(((Ap2[7]("bbWGbGWYbWbfbs",(0x18),4))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717*1.0)),(330.764496*1.0),(-(10131.4199*1.0)))).Position).Magnitude<=(0x4*0x2+0x2);
(game:GetService(((Ap2[7]("WetDRqWs",(0x8c),5)) .. (Ap2[7]("tVtYWzRz",(0x8c),5)) .. (Ap2[7]("tAtGtVRz",(0x8c),5)) .. (Ap2[7]("tWcfWzWb",(0x8c),5)) .. (Ap2[7]("tA",(0x8c),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("AWWzYXAsGeXWzVGXeYbsXtGzVzVYqe",(0x3d),3))),
((Ap2[7]("cYbXbeqtzc",(0x31),1))));
wait((0x2*0x1+0x0));
repeat
task.wait();
TweenPlayer(CFrame.new(-(12550.532226563+0x0),(336.22631835938+0x1-0x1),-(7510.4233398438+0x0)));
until not _G.Settings.Items[((Ap2[7]("efeRetsefeGesbetec",(0xed),5)) .. (Ap2[7]("GeeVsGsRfeGXsbebsV",(0xed),5)))]or
((game:GetService(((Ap2[7]("GVebcYczWbWqbb",(0xe5),1))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(12550.532226563*1.0)),(336.22631835938+0x0),(-(7510.4233398438+0x0)))).Position).Magnitude<=
(0x3*0x3+0x1);
wait((0xe1-0xe0));
repeat
task.wait();
TweenPlayer(CFrame.new(-(10371.4717+0x0),(330.764496+0x0),-(10131.4199+0x1-0x1)));
until not _G.Settings.Items[((Ap2[7]("sWDYDXGqXq",(0xe1),5)) .. (Ap2[7]("szGWGAGYGR",(0xe1),5)) .. (Ap2[7]("DtGqGsAAeV",(0xe1),5)) .. (Ap2[7]("GeGeDf",(0xe1),5)))]or
((game:GetService(((Ap2[7]("zWXfzzAbXVYAXq",(0x39),6))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717*1.0)),(330.764496*1.0),(-(10131.4199+0x1-0x1)))).Position).Magnitude<=(0x5*0x2+0x0);
wait((0x14-0x13));
(game:GetService(((Ap2[7]("eztssVttcsRfWXRqRD",(0xa5),6)) .. (Ap2[7]("sttfteRXReWDcbWe",(0xa5),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XqfbfzXeYbGtGcDfDeGtDVetDDDDGG",(0xd8),5))));
elseif _G.Settings.Main[((Ap2[7]("scGqeRsqYDWAtWRzWV",(0xba),1)))]==((not(0x1==0x0)))then
_G.Settings.Main[((Ap2[7]("qYqDzbAqDWXfXGXWDe",(0x71),2)))]=(((0x1-0x1)==0x2));
wait((0x8-0x7));
repeat
task.wait();
TweenPlayer(CFrame.new(-(10371.4717+0x0),(330.764496+0x0),-(10131.4199+0x0)));
until not _G.Settings.Items[((Ap2[7]("ttcfRftGecbAbzVcRq",(0x8a),6)) .. (Ap2[7]("cbtzRftfecWGbDVeqA",(0x8a),6)))]or
((game:GetService(((Ap2[7]("WGWVWcVebsVWbt",(0x7f),6))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717+0x0)),(330.764496+0x0),(-(10131.4199+0x0)))).Position).Magnitude<=(0x2*0x2+0x6);
(game:GetService(((Ap2[7]("zDbeVXzAzf",(0x2b),5)) .. (Ap2[7]("bGbYVDztzq",(0x2b),5)) .. (Ap2[7]("zGVsbzqzzW",(0x2b),5)) .. (Ap2[7]("bAbe",(0x2b),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("VbzczGYGXbXVXWAXYtYVYVGWYqfcsf",(0x43),2))),
((Ap2[7]("ttAtWcGtWR",(0x70),3))));
wait((0x140-0x13e));
repeat
task.wait();
TweenPlayer(CFrame.new(-(12550.532226563*1.0),(336.22631835938+0x0),-(7510.4233398438+0x1-0x1)));
until not _G.Settings.Items[((Ap2[7]("AffXDbDDfqGD",(0xa0),1)) .. (Ap2[7]("fqYXGWGzebst",(0xa0),1)) .. (Ap2[7]("fAeGsWDsszee",(0xa0),1)))]or
((game:GetService(((Ap2[7]("sqessseDsVsGsc",(0xca),4))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(12550.532226563+0x0)),(336.22631835938*1.0),(-(7510.4233398438+0x1-0x1)))).Position).Magnitude<=
(0x260-0x256);
wait((0x7d-0x7c));
repeat
task.wait();
TweenPlayer(CFrame.new(-(10371.4717*1.0),(330.764496*1.0),-(10131.4199*1.0)));
until not _G.Settings.Items[((Ap2[7]("bbcVRfRVXA",(0x9),4)) .. (Ap2[7]("btReWYWcRV",(0x9),4)) .. (Ap2[7]("cWRcWDzbVq",(0x9),4)) .. (Ap2[7]("RAWARX",(0x9),4)))]or
((game:GetService(((Ap2[7]("fqYsfsYDfVfGfc",(0x8a),4))))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717+0x0)),(330.764496+0x0),(-(10131.4199+0x0)))).Position).Magnitude<=(0x26-0x1c);
wait((0x274-0x273));
(game:GetService(((Ap2[7]("qeqczWAG",(0x91),2)) .. (Ap2[7]("VqztzVzq",(0x91),2)) .. (Ap2[7]("VqXezbXY",(0x91),2)) .. (Ap2[7]("qWztqqzt",(0x91),2)) .. (Ap2[7]("XY",(0x91),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("VVRzWXqcbsVfVRbqVGqfqqAfqzzzqq",(0x1b),4))));
_G.Settings.Main[((Ap2[7]("AAXDXYXqAGXcAVYfebfRfAfRfXfefb",(0x60),4)))]=((Ap2[7]("qzXbXtfteYYeYsYGYRDYDsDssG",(0x3e),2)));
wait((0.1+0x0));
_G.Settings.Main[((Ap2[7]("bqRXqXXAVeWGzGsetD",(0x6f),3)))]=(((0x1+0x0)==0x1));
end
end
end
end
end
end);
end);
if(((3071*1801+5)%11)==0x6)then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((Ap2[7]("fWDVDGeVRseeeAsWsqReVAtctWcAbb",(0xeb),2)))]then
if(game:GetService(((Ap2[7]("YsXefbYcYeDDGR",(0x7b),1))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("VWqDXDfszfXYXWXsft",(0x7e),2))))or
(game:GetService(((Ap2[7]("XDqVzVqRXfzWzz",(0x50),4))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("WDczcAtqtAbsRttDWc",(0x3),5))))or
(game:GetService(((Ap2[7]("WfWWWsVDbGVcbe",(0x81),6))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("YbAXAcXWAbecfWAzffYV",(0x6c),4))))or
(game:GetService(((Ap2[7]("VAWRbRWsVXbtbb",(0x1d),4))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("YbfqfeGqctGsGYebezcs",(0x1d),2))))then
if(game:GetService(((Ap2[7]("XsXzYfAefGfAGD",(0x54),2))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("RfsqtqcAtqVqWsRfRe",(0xe1),4))))and
((game:GetService(((Ap2[7]("VRAAAAARfffWDz",(0x68),1))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("zWWccGWARfDAbzzVWc",(0x62),3))))).Level.Value>=(0x19*0x12+0x0)then
(game:GetService(((Ap2[7]("sWscszeqcbtW",(0xc9),1)) .. (Ap2[7]("DteteReeRecb",(0xc9),1)) .. (Ap2[7]("DeeqeqeGcX",(0xc9),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("RDGeARtzcAffbsstbzszAYte",(0x5d),3))));
_G.Settings.Main[((Ap2[7]("DXDWVfzVGDebfYXAXtfYWRzGsbtsVV",(0x17),3)))]=((Ap2[7]("cXsDsVeztXbVcztfcscA",(0xd0),4)));
end
if(game:GetService(((Ap2[7]("XRzfXfzXXcXAXG",(0x56),4))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("AcYYYXGsDbfRDAeGcD",(0x97),1))))and
((game:GetService(((Ap2[7]("fzDsGWDqeVectb",(0x1c),2))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("YcXDADAsADeDfVYcYb",(0x67),4))))).Level.Value>=(0x227-0x65)then
(game:GetService(((Ap2[7]("fcYWYGYq",(0x87),4)) .. (Ap2[7]("YYYVfDYe",(0x87),4)) .. (Ap2[7]("YeYbDYYe",(0x87),4)) .. (Ap2[7]("AbAqfDff",(0x87),4)) .. (Ap2[7]("Ye",(0x87),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XtVRVWAGzcXYzDXGAzXfAsAA",(0x46),4))));
_G.Settings.Main[((Ap2[7]("GqetsYebscsDDecfcVWGRVWtbtbRbA",(0x89),6)))]=((Ap2[7]("WDzsbtDtecVzXXYfsGGG",(0xee),3)));
end
if(game:GetService(((Ap2[7]("ezcqDbqbbRzWcW",(0x61),3))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("bAbtWtcGqcqRzAXGqD",(0x55),6))))and
((game:GetService(((Ap2[7]("teWzWAWDRzWGWs",(0x13),5))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("DDDVeVRXGbeWsDsXRA",(0x15),2))))).Level.Value<=((449+0x3c)-0x3c)then
_G.Settings.Main[((Ap2[7]("bAfcsXXccAARAGzcfADttAXcbAzceY",(0xa8),3)))]=((Ap2[7]("bsVXzXYfVzqqzszfYD",(0x92),2)));
end
else
(game:GetService(((Ap2[7]("ccReRDcR",(0xaf),6)) .. (Ap2[7]("RAcsRYWA",(0xaf),6)) .. (Ap2[7]("RAtcRfRV",(0xaf),6)) .. (Ap2[7]("cDcsWAWs",(0xaf),6)) .. (Ap2[7]("RV",(0xaf),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XYXczcYAYYYcfVAbGbeAfs",(0x2),6))));
end
end
end
end);
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Ap2[7]("YezszVXs",(0x63),4)) .. (Ap2[7]("DsAczbXe",(0x63),4)) .. (Ap2[7]("XYzRGAYq",(0x63),4)) .. (Ap2[7]("zYzzAXXt",(0x63),4)))]then
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("VtzYztzDzcYb",(0x89),2))))or
game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("WRcfcRRRWXRY",(0xf9),4))))and
(game:GetService(((Ap2[7]("AAzRXRzsAXXtXb",(0x5d),4))))).LocalPlayer.Data.Beli.Value>=(0x5*0x7530+0x0)then
UnEquipWeapon(((Ap2[7]("zAXWAAXVAYDG",(0x70),2))));
wait((0.1+0x0));
(game:GetService(((Ap2[7]("qtzsXfAXXqXD",(0x45),6)) .. (Ap2[7]("zcqAzWXGAVAf",(0x45),6)) .. (Ap2[7]("zfzqXAAWYA",(0x45),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("DWGYDYeReWsYteeGRGRRtX",(0xb9),6))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("GcsYsDeDtbcftVctcftA",(0xf9),5))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("YGXeXXXtAtXzAAXbfzfG",(0xc3),5))))then
_G.Settings.Main[((Ap2[7]("WtRWRcWGWbWXbDbRAfqAVtqAVsVVqf",(0x7),4)))]=((Ap2[7]("VGzsGceReVWqAAzYzDeD",(0xae),3)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("ftXAXAfXYVAceXsRsG",(0x78),1))))or
game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("DGYXfXfffXtXGcDGDt",(0x83),4))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("WtbDbzbsVYqYbD",(0x78),6))))or
game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("VWVzqDzbXAXAYz",(0x84),2))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("XXGXGzssszeDcebWcGWXWeVeVqzt",(0xac),1))))or
game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("AGXVYsAVfGGYtDfVGADbGtGDeGtz",(0x23),2))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("XzsWRDefDqRsbXGVfefYDq",(0xf5),3))))or
game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("eDezsWsXsWszYqDteDeDsG",(0x6e),5))))then
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("YGbcYzfGfGzcXVRAcs",(0x4c),3))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("GDGVsVWXebsWtDtXWA",(0x5),2))))).Level.Value<=(0x28*0x7+0x13)then
_G.Settings.Main[((Ap2[7]("WsbAbWbGVYbVczqbzeXqXeAAYAYfAR",(0x30),6)))]=((Ap2[7]("DWYefefcfeteGzDWDq",(0x89),4)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("WqbYbsVzqDqDAY",(0xa1),2))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("ftzYcWVGWbfsRb",(0x7),3))))).Level.Value<=((299+0xe5)-0xe5)then
_G.Settings.Main[((Ap2[7]("tVWDRtVYbcqczGqsGefqfcYqfYGRDe",(0x14),1)))]=((Ap2[7]("DXbYGfsGYDestD",(0x2f),3)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("cfbsYVVARsVtYGXDtWtqcGzcAzYX",(0xbb),3))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("bqqeVbzeqqqAWzAeAYYsYWfzfqYD",(0x19),6))))).Level.Value<=(0x6*0x2+0x11f)then
_G.Settings.Main[((Ap2[7]("zAqDqYqqzGqczVXfDbARAAARAXAeAb",(0x40),4)))]=((Ap2[7]("qWXfzcAfXWzqVbffYzDDDtGbGWDA",(0xfc),6)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("XcqXzezGzYztDWYVXcAcXt",(0x49),4))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("zsVDztqWAXAbDGAWYsGzDe",(0x3f),1))))).Level.Value<=(0x34b-0x220)then
_G.Settings.Main[((Ap2[7]("fqWsRVXGYRcXDbzAsebqbDXVXYsWRf",(0x69),3)))]=((Ap2[7]("YtzzAGADAAAseRDbYtftYs",(0x68),4)));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("eYfAsqXzVetGAXcztt",(0x53),3))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("tzeRsRsVsRbRRftzcY",(0xcd),4))))).Level.Value>=(0x1c20-0x1af4)and
(game:GetService(((Ap2[7]("YzAqXDYAYqDbDY",(0x73),1))))).LocalPlayer.Data.Beli.Value>=(0x36ee80-0x325aa0)then
UnEquipWeapon(((Ap2[7]("tWVXbqbAzqRtfsXWXe",(0x29),1))));
wait((0.1+0x1-0x1));
(game:GetService(((Ap2[7]("zAqfVVqe",(0x3f),4)) .. (Ap2[7]("VRqGqbVq",(0x3f),4)) .. (Ap2[7]("VqqDzRVq",(0x3f),4)) .. (Ap2[7]("VDVeqbqW",(0x3f),4)) .. (Ap2[7]("Vq",(0x3f),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("DeGYGVGGeXsXGYtzcDeR",(0xcf),6))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("WYtAtWtDtzbAcYWqWz",(0x86),5))))and
(game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("WtcWcGcYtGbWRDtXtG",(0x1),5))))).Level.Value>=(0x1d1-0xa5)and
(game:GetService(((Ap2[7]("zbqGzGqYzWzfzs",(0x48),4))))).LocalPlayer.Data.Beli.Value>=((300000+0x256)-0x256)then
UnEquipWeapon(((Ap2[7]("YYzVXVAXXVGVfeYYYG",(0x60),4))));
wait((0.1+0x0));
(game:GetService(((Ap2[7]("GbeDtDtW",(0xe4),1)) .. (Ap2[7]("eseYcGcf",(0xe4),1)) .. (Ap2[7]("eWeGRscf",(0xe4),1)) .. (Ap2[7]("eAsfcGtX",(0xe4),1)) .. (Ap2[7]("eW",(0xe4),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("RbcqcARXtqWRWzRVRDWb",(0x7),5))));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("fVDADeGqefefcA",(0x22),2))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("fGfcfqGeGWGWtc",(0x2a),2))))).Level.Value>=(0x24*0x2+0xe4)and
(game:GetService(((Ap2[7]("fqbDqWXXestVYX",(0xda),3))))).LocalPlayer.Data.Beli.Value>=(0x139fb*0x2+0x8fdba)then
UnEquipWeapon(((Ap2[7]("qbzXqRqAXAARfD",(0x49),1))));
wait((0.1+0x1-0x1));
(game:GetService(((Ap2[7]("czRYWDbq",(0xd8),2)) .. (Ap2[7]("csWAWeWs",(0xd8),2)) .. (Ap2[7]("csWzWGWW",(0xd8),2)) .. (Ap2[7]("RDWARsWA",(0xd8),2)) .. (Ap2[7]("WW",(0xd8),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("VcqRADqtzfYV",(0x89),2)) .. (Ap2[7]("qWXtqbXXzWXs",(0x89),2)) .. (Ap2[7]("zGqVXszV",(0x89),2))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("YsXGAAAtXbAfAW",(0x68),4))))and
(game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("qVzcXDzbXsAszc",(0x43),6))))).Level.Value>=(0x264-0x138)and
(game:GetService(((Ap2[7]("zAzczGAYXfAsXD",(0x43),6))))).LocalPlayer.Data.Beli.Value>=(0x17*0x7f60+0x10)then
UnEquipWeapon(((Ap2[7]("WfAbseAADWVGGV",(0xf6),3))));
wait((0.1+0x0));
(game:GetService(((Ap2[7]("zeXqXDXzAqYRfsfGYW",(0x1e),6)) .. (Ap2[7]("zzXRXVYsYVfWYffV",(0x1e),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("DWAzYReD",(0x52),2)) .. (Ap2[7]("YDfXYbfV",(0x52),2)) .. (Ap2[7]("fXDVfADG",(0x52),2)) .. (Ap2[7]("YbYDfqfD",(0x52),2))));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("AqfbYAYsYAYtYtefXWGbDtGeDXGD",(0xd2),5))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("fXAYXVAVAVYqYescGfDYfeDbfqGY",(0x72),4))))).Level.Value>=(0x70*0x2+0x4c)and
(game:GetService(((Ap2[7]("WXWzRsbXbcqVqA",(0x12),1))))).Localplayer.Data.Fragments.Value>=(0xb5a4-0xafc8)then
UnEquipWeapon(((Ap2[7]("bqqbzAAsAAAtAtGffWXbAtXeAXXD",(0x3a),5))));
wait((0.1+0x0));
(game:GetService(((Ap2[7]("GfeWeAebsWtscDcYtt",(0xc1),6)) .. (Ap2[7]("GbeseRtDtRcttXcR",(0xc1),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("AszYXYXGXYAX",(0x55),4)) .. (Ap2[7]("zDzVzAXDAWXV",(0x55),4)) .. (Ap2[7]("qYzVzAXD",(0x55),4))),
((Ap2[7]("qqVGbGbezAzGVWzczfzt",(0xa9),5))),((Ap2[7]("DR",(0x77),4))));
(game:GetService(((Ap2[7]("XtXXARAzYXYDYsfcGf",(0x53),2)) .. (Ap2[7]("XzADYAAsYAYfDWDA",(0x53),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("bAGVVcqGfAVz",(0x4),3)) .. (Ap2[7]("WAbqRcVDqARV",(0x4),3)) .. (Ap2[7]("RcVDqAtb",(0x4),3))),
((Ap2[7]("sbRWRcAGfGsfDAzzWbXc",(0xb2),3))),((Ap2[7]("AY",(0xee),5))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("tttXcRcXRtbGzsWXbDWzbWbsVtXY",(0xb0),2))))and
(game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("WWcWVVcVWzYbtGcXsftYbGXGWssD",(0xef),3))))).Level.Value>=(0x238-0x10c)and
(game:GetService(((Ap2[7]("DeVDYfeXezfVst",(0x82),3))))).Localplayer.Data.Fragments.Value>=(0x78d-0x1b1)then
UnEquipWeapon(((Ap2[7]("bDVbVYqbqDVsWGXbXtAVYAfGfDAR",(0x23),6))));
wait((0.1+0x1-0x1));
(game:GetService(((Ap2[7]("zzzsAAAeAsAWAqfXDR",(0x5c),2)) .. (Ap2[7]("XeXWAtXqAtARDYft",(0x5c),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("beAWXWfq",(0x6e),1)) .. (Ap2[7]("qzAGXzfb",(0x6e),1)) .. (Ap2[7]("zeAfftft",(0x6e),1)) .. (Ap2[7]("zfAeAtfc",(0x6e),1))),
((Ap2[7]("GesfezczsWtAcXcVcfbt",(0xec),2))),((Ap2[7]("AX",(0xd1),1))));
(game:GetService(((Ap2[7]("YsYWYqDXGR",(0x4c),2)) .. (Ap2[7]("YbfYYRDDDc",(0x4c),2)) .. (Ap2[7]("YzYGYzfAGc",(0x4c),2)) .. (Ap2[7]("DXDG",(0x4c),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("fVVqDfee",(0xbd),3)) .. (Ap2[7]("AVcqRfzD",(0xbd),3)) .. (Ap2[7]("GVqVbfeG",(0xbd),3)) .. (Ap2[7]("DVqzcffG",(0xbd),3))),
((Ap2[7]("WbVcVGXGqAqszeXfzcYq",(0x86),2))),((Ap2[7]("tb",(0xba),4))));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("fXXfXzXbXsXWDYAbfXftYA",(0xc4),5))))and
(game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("GRDVeADAYssqtttctbRetA",(0xba),6))))).Level.Value>=((300+0x9d)-0x9d)and
(game:GetService(((Ap2[7]("zzXsAWXqYVYcDb",(0x5c),2))))).LocalPlayer.Data.Beli.Value>=((3000000+0x333)-0x333)then
UnEquipWeapon(((Ap2[7]("sDDWeAeXGVefWectsDtDsf",(0xb4),4))));
wait((0.1*1.0));
(game:GetService(((Ap2[7]("qRVbVeVzqs",(0x38),4)) .. (Ap2[7]("VcqXVYqeqb",(0x38),4)) .. (Ap2[7]("qcbVVsVcqz",(0x38),4)) .. (Ap2[7]("VGVb",(0x38),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("ADYeYcAqfzfsYAffGeDqGGGDGb",(0x53),5))));
end
if game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("tVRRReVeXXWcWzbqVWVAXe",(0xae),2))))and
(game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("zGAYXqfqetYAYsfeDffceq",(0x46),2))))).Level.Value>=(0x246-0x11a)and
(game:GetService(((Ap2[7]("VXVtqbVzzqzRAV",(0x8b),2))))).LocalPlayer.Data.Beli.Value>=((3000000+0x30a)-0x30a)then
UnEquipWeapon(((Ap2[7]("VAqqqRARDDzVXfAYAzAGDR",(0x6a),2))));
wait((0.1+0x0));
(game:GetService(((Ap2[7]("WzbfbeVtzY",(0xb4),2)) .. (Ap2[7]("bDbRbYVbqA",(0xb4),2)) .. (Ap2[7]("bsWVbsbczA",(0xb4),2)) .. (Ap2[7]("VtVV",(0xb4),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zqVRVWbezVXWXWAffbfYGsDbDq",(0x36),1))));
end
end
end
end
end);
end);
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x5e4c) end
GunSwordSection=pUAM.ItemsTab:Section({
Title=((Ap2[7]("YbWsssqWfDDcWWqYeW",(0xfa),3))),
TextXAlignment=((Ap2[7]("fbXtXbAf",(0xc6),5)))
});
if Ap2[6](Ap2[10][2])~=273819350 then error(0x32c9) end
AutoGetSaberToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("qDtqRbqetRGG",(0x78),5)) .. (Ap2[7]("qDtsWAqeWqeR",(0x78),5)) .. (Ap2[7]("GzeteDeesY",(0x78),5))),
Desc=((Ap2[7]("DzGtYqcWeRDGttcWGcttbceWWXVYtf",(0x90),2))),
Value=_G.Settings.Items[((Ap2[7]("bbcVRfRVXAVfbRbqVXbt",(0x9),4)))],
Callback=function(_Guk)
_G.Settings.Items[((Ap2[7]("qzVDqXqtGRfqXAfAYfDW",(0x44),1)))]=_Guk;
StopTween(_G.Settings.Items[((Ap2[7]("XbYXYRfYDstAfcfWDAsb",(0x3b),2)))]);
(getgenv()).SaveSetting();
end
});
if(((621*3902+5)%71)>=0x47)then end
spawn(function()
while task.wait((0.2+0x0))do
if _G.Settings.Items[((Ap2[7]("AbAtAqYeYAzsDzGVesfb",(0xfc),6)))]and World1 and game.Players.LocalPlayer.Data.Level.Value>=(0x2bc-0x1f4)then
pcall(function()
if(game:GetService(((Ap2[7]("ftXVYsYfDtGqDXsseY",(0x83),1))))).Map.Jungle.Final.Part.Transparency==(0x70-0x70)then
if(game:GetService(((Ap2[7]("GYVAVbRRRsbGsAbzec",(0xe3),3))))).Map.Jungle.QuestPlates.Door.Transparency==(0x36f-0x36f)then
if((CFrame.new((-(1612.55884+0x1-0x1)),(36.9774132*1.0),(148.719543+0x0),(0.37091279*1.0),(3.0717151e-9*1.0),
(-(0.928667724*1.0)),(3.97099491e-8+0x0),(0x3f-0x3e),(1.91679348e-8*1.0),(0.928667724+0x0),
(-(4.39869794e-8+0x0)),(0.37091279+0x0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0xaf0-0xa8c)then
TweenPlayer((game:GetService(((Ap2[7]("RGtDWRWsRDbeVD",(0xfd),1))))).LocalPlayer.Character.HumanoidRootPart.CFrame);
wait((0x35a-0x359));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((Ap2[7]("WzzcRfcbWeVAeRbGeb",(0xe6),3))))).Map.Jungle.QuestPlates.Plate1.Button.CFrame;
wait(((1+0x381)-0x381));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((Ap2[7]("czVDVbbRqszsAWXqXG",(0x2a),1))))).Map.Jungle.QuestPlates.Plate2.Button.CFrame;
wait((0x272-0x271));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((Ap2[7]("tzctRAcccVRbRbWeVG",(0xcc),2))))).Map.Jungle.QuestPlates.Plate3.Button.CFrame;
wait((0x11d-0x11c));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((Ap2[7]("bYbWVDbbVXVzVzqcXt",(0x99),2))))).Map.Jungle.QuestPlates.Plate4.Button.CFrame;
wait(((1+0x36f)-0x36f));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService(((Ap2[7]("YRfAftGXGbGVeVsfeD",(0xea),6))))).Map.Jungle.QuestPlates.Plate5.Button.CFrame;
wait(((1+0xa5)-0xa5));
else
TweenPlayer(CFrame.new(-(1612.55884*1.0),(36.9774132+0x1-0x1),(148.719543+0x1-0x1),(0.37091279*1.0),(3.0717151e-9*1.0),
-(0.928667724+0x0),(3.97099491e-8+0x0),(0x20-0x1f),(1.91679348e-8*1.0),(0.928667724+0x1-0x1),
-(4.39869794e-8*1.0),(0.37091279+0x0)));
end
elseif(game:GetService(((Ap2[7]("sseDeesYezsstWtqcA",(0xca),4))))).Map.Desert.Burn.Part.Transparency==((0+0x1c4)-0x1c4)then
if(game:GetService(((Ap2[7]("tfRRVtVGzRqXze",(0x1f),1))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("fcDGfVDsec",(0x3b),2))))or
game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("AXADYbfYYX",(0x2b),6))))then
EquipWeapon(((Ap2[7]("AYYbfYGqGY",(0xdb),5))));
TweenPlayer(CFrame.new((1114.61475+0x0),(5.04679728+0x1-0x1),(4350.22803+0x0),-(0.648466587+0x0),
-(1.28799094e-9+0x0),(0.761243105+0x1-0x1),-(5.70652914e-10+0x0),(0x1e-0x1d),(1.20584542e-9*1.0),
-(0.761243105+0x1-0x1),(3.47544882e-10+0x0),-(0.648466587+0x1-0x1)));
else
TweenPlayer(CFrame.new(-(1610.00757+0x1-0x1),(11.5049858+0x1-0x1),(164.001587+0x1-0x1),(0.984807551+0x0),-(0.167722285*1.0),
-(0.0449818149+0x0),(0.17364943+0x0),(0.951244235+0x0),(0.254912198+0x0),(0.0000342372805+0x0),-(0.258850515+0x0),
(0.965917408+0x0)));
end
elseif(game:GetService(((Ap2[7]("WbtDRDRWVf",(0x4),1)) .. (Ap2[7]("tVtXRXRYVq",(0x4),1)) .. (Ap2[7]("WVcGWWWGVW",(0x4),1)) .. (Ap2[7]("tctD",(0x4),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("qqbcVsqD",(0x1f),5)) .. (Ap2[7]("bWVqbWbA",(0x1f),5)) .. (Ap2[7]("qqbcVsVY",(0x1f),5)) .. (Ap2[7]("bbVqbWbe",(0x1f),5))),
((Ap2[7]("sXszeRcsRYtfWW",(0xcf),1))))~=(0x0-0x0)then
(game:GetService(((Ap2[7]("stsWtVRs",(0xff),2)) .. (Ap2[7]("sXtRtzcX",(0xff),2)) .. (Ap2[7]("sXcttqcD",(0xff),2)) .. (Ap2[7]("sVtRtXtR",(0xff),2)) .. (Ap2[7]("cD",(0xff),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("AefAYzeb",(0x5b),5)) .. (Ap2[7]("ffYeffDc",(0x5b),5)) .. (Ap2[7]("AefAYzGR",(0x5b),5)) .. (Ap2[7]("fDYeffDq",(0x5b),5))),((Ap2[7]("qsbqbDzRbVVs",(0x2a),4))));
wait((0.5+0x0));
EquipWeapon(((Ap2[7]("fsYYtq",(0x45),3))));
wait((0.5*1.0));
(game:GetService(((Ap2[7]("bRzXqYqfqGqR",(0x32),5)) .. (Ap2[7]("zcqAzsqWVzzV",(0x32),5)) .. (Ap2[7]("zsqszfqtqc",(0x32),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XeXqYfARDGYqfYGW",(0x4d),2)) .. (Ap2[7]("XsXqYfAVYzYqfYGW",(0x4d),2))),
((Ap2[7]("ztzRffAAAtYYDb",(0x66),2))),(game:GetService(((Ap2[7]("ADAbfXYfDYfqeA",(0x47),2))))).LocalPlayer.Character.Cup);
wait((0x0-0x0));
(game:GetService(((Ap2[7]("XYXfXsXRAbfe",(0x70),2)) .. (Ap2[7]("zAAcXzAGXVYs",(0x70),2)) .. (Ap2[7]("XsXbAcXzAc",(0x70),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("sGeReDRztDtA",(0xcd),1)) .. (Ap2[7]("GeebGWtbcqtf",(0xcd),1)) .. (Ap2[7]("GssVsttV",(0xcd),1))),((Ap2[7]("YDDWYbYGAtGzGA",(0x9b),3))));
elseif(game:GetService(((Ap2[7]("eYDtGRDWDVDYszezsV",(0xe6),5)) .. (Ap2[7]("GDsqGqDtGeDXscsq",(0xe6),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("tRWAWVRD",(0xa3),6)) .. (Ap2[7]("RVWGWXbc",(0xa3),6)) .. (Ap2[7]("RXWAWVRD",(0xa3),6)) .. (Ap2[7]("RbWGWXbe",(0xa3),6))),
((Ap2[7]("RDcYcVcVWsRXRe",(0xf2),4))))==nil then
(game:GetService(((Ap2[7]("fDfbfbGfGW",(0x8c),1)) .. (Ap2[7]("XGftftGRGe",(0x8c),1)) .. (Ap2[7]("fGYVYfDVGf",(0x8c),1)) .. (Ap2[7]("XAfb",(0x8c),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("sfGeGqtAeYss",(0xbf),4)) .. (Ap2[7]("GXGDsVeXetsG",(0xbf),4)) .. (Ap2[7]("GAefGRGz",(0xbf),4))),((Ap2[7]("ttWqWsWccVRDRe",(0x91),5))));
elseif(game:GetService(((Ap2[7]("qAYGDcebAAXe",(0xdc),3)) .. (Ap2[7]("cXtebcfVXXfG",(0xdc),3)) .. (Ap2[7]("qGzcsVeXVG",(0xdc),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("YzXXXRXcfqGWDYGX",(0x73),1)) .. (Ap2[7]("YzXXXRfzfcGWDYGs",(0x73),1))),
((Ap2[7]("GeVzcscVRYcWRf",(0x79),3))))==(0xb7-0xb7)then
if(game:GetService(((Ap2[7]("WGWqbsWzbfVYVYVbzW",(0xa6),2))))).Enemies:FindFirstChild(((Ap2[7]("zsbYbYWfbRAbXVfWfsfs",(0x38),1))))or
(game:GetService(((Ap2[7]("XsDtVWWVVzbAbYVGeD",(0xbe),3)) .. (Ap2[7]("GcWWcVeqzAtYWeXs",(0xbe),3))))):FindFirstChild(((Ap2[7]("bsqtqeRAfYAqAcAAAsAV",(0x39),5))))then
TweenPlayer(CFrame.new(-(2967.59521+0x0),-(4.91089821*1.0),(5328.70703+0x0),(0.342208564+0x1-0x1),-(0.0227849055+0x0),
(0.939347804+0x1-0x1),(0.0251603816*1.0),(0.999569714+0x0),(0.0150796166+0x0),-(0.939287126+0x1-0x1),(0.0184739735+0x0),
(0.342634559+0x0)));
for Cgb,zlGu in pairs((game:GetService(((Ap2[7]("AcYqDeDbecsVeAcXtf",(0xa4),1))))).Enemies:GetChildren())do
if zlGu.Name==((Ap2[7]("YAXDAeGVfeYYYWYVfAYc",(0x6a),4)))then
if(game:GetService(((Ap2[7]("VsqXqcqAqGzDzDzqAV",(0x84),2))))).Enemies:FindFirstChild(
((Ap2[7]("ssGtGeAAeYDqDcDADs",(0x61),5)) .. (Ap2[7]("DtAsezsVGtXGXtADAX",(0x61),5)) .. (Ap2[7]("XReRADeRebDDGWGesz",(0x61),5))))then
if zlGu:FindFirstChild(((Ap2[7]("czWzVXVAbVzcqXAt",(0x1b),1))))and zlGu:FindFirstChild(((Ap2[7]("XYzVzbfX",(0x80),2)) .. (Ap2[7]("zzXAXYXR",(0x80),2)) .. (Ap2[7]("qzzWXYYe",(0x80),2)) .. (Ap2[7]("qzztAXYt",(0x80),2))))and
zlGu.Humanoid.Health>(0x15d-0x15d)then
repeat
(game:GetService(((Ap2[7]("WWcVRcbcWbWDWGbsVYVG",(0x9),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("qYqbzezXzVztbRAsYAfcfAfbDbDqDG",(0x5),6)))]);
zlGu.Humanoid.WalkSpeed=((0+0xbb)-0xbb);
zlGu.HumanoidRootPart.Size=Vector3.new((0xd5-0xd4),(0x19-0x18),(0x1bb-0x1ba));
TweenPlayer(zlGu.HumanoidRootPart.CFrame*Pos);
Attack();
until zlGu.Humanoid.Health<=((0+0x19d)-0x19d)or(not _G.Settings.Items[((Ap2[7]("XcDqGRDqfDGDcWtztGRA",(0xaa),1)))]);
end
end
if(game:GetService(((Ap2[7]("qYYXXbzWAezGqAbzec",(0xb3),3)) .. (Ap2[7]("fAebVWRsbGRARbXR",(0xb3),3))))):FindFirstChild(((Ap2[7]("fVXYXtDsYtXDfzfzfVYs",(0xc6),5))))then
TweenPlayer(
((game:GetService(((Ap2[7]("bRzXqYqf",(0x32),5)) .. (Ap2[7]("zAzezfzW",(0x32),5)) .. (Ap2[7]("zVzAbAzW",(0x32),5)) .. (Ap2[7]("zsqszfqt",(0x32),5)) .. (Ap2[7]("zV",(0x32),5))))):FindFirstChild(((Ap2[7]("zYzXfAGqDzYqWcRRRWzR",(0xd1),3))))).HumanoidRootPart
.CFrame*Pos);
end
end
end
end
elseif(game:GetService(((Ap2[7]("VAGczXActY",(0x58),3)) .. (Ap2[7]("XAbcWXGccA",(0x58),3)) .. (Ap2[7]("GAWtXAXtcY",(0x58),3)) .. (Ap2[7]("AcVA",(0x58),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("YVbeWYDWzDqb",(0x16),3)) .. (Ap2[7]("XVestXWtcDVq",(0x16),3)) .. (Ap2[7]("cXtRtGbq",(0x16),3))),
((Ap2[7]("bbcWtGsGXXqzcc",(0x43),3))))==(0x269-0x268)then
(game:GetService(((Ap2[7]("ctzXWeWzqDcVDfsWff",(0xe9),3)) .. (Ap2[7]("qAVeczGGRVXfAtGX",(0xe9),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("WzRYRRbV",(0xb),4)) .. (Ap2[7]("cRRzReRR",(0xb),4)) .. (Ap2[7]("WzRYRRWs",(0xb),4)) .. (Ap2[7]("cVRzReRW",(0xb),4))),((Ap2[7]("eqGXGGGWefDYDD",(0xe0),5))));
wait((0.5*1.0));
EquipWeapon(((Ap2[7]("ctcccVRWbG",(0xe1),2))));
wait((0.5*1.0));
TweenPlayer(CFrame.new(-(1404.91504+0x1-0x1),(29.9773273*1.0),(3.80598116*1.0),(0.876514494+0x1-0x1),(5.66906877e-9+0x1-0x1),
(0.481375456+0x0),(2.53851997e-8+0x1-0x1),(0x11-0x10),-(5.79995607e-8+0x0),-(0.481375456+0x1-0x1),(6.30572643e-8+0x1-0x1),
(0.876514494+0x0)));
end
elseif(game:GetService(((Ap2[7]("sYsssccGtYcDWeRcVt",(0xcd),1))))).Enemies:FindFirstChild(((Ap2[7]("YbbGXzVsbXqRfstWsGWbXsWV",(0x77),3))))or
(game:GetService(((Ap2[7]("XWYcDzGqDbsWeRtRcD",(0x99),1)) .. (Ap2[7]("fVAzDWGVGsscebcW",(0x99),1))))):FindFirstChild(((Ap2[7]("stYttcRtztAWAVbtqcRcDcAR",(0xd0),3))))then
for MVOEs,_mPV in pairs((game:GetService(((Ap2[7]("sGeYeDsXeVsGtctbtz",(0xc8),4))))).Enemies:GetChildren())do
if _mPV:FindFirstChild(((Ap2[7]("WWWVWqbeVRVGVDXt",(0xa8),2))))and _mPV:FindFirstChild(((Ap2[7]("YcXAXqAzAsAWYefX",(0x6d),4)) .. (Ap2[7]("AzXsXbXbfGYcAVYX",(0x6d),4))))and _mPV.Humanoid.Health>
(0x11f-0x11f)then
if _mPV.Name==((Ap2[7]("cVRRRRRXWXczzcbAbeVebYVc",(0x97),5)))then
repeat
(game:GetService(((Ap2[7]("RqcRtbteRVbcVtbtzsqY",(0xf6),1))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("qcqcYtYcAcYReVfcVcVtccqcXctcVR",(0x10),3)))]);
TweenPlayer(_mPV.HumanoidRootPart.CFrame*Pos);
_mPV.HumanoidRootPart.Size=Vector3.new((0x1c-0x1b),(0x5-0x4),(0x25f-0x25e));
_mPV.HumanoidRootPart.Transparency=(0x10f-0x10e);
_mPV.Humanoid.JumpPower=(0x2d9-0x2d9);
_mPV.Humanoid.WalkSpeed=(0x18b-0x18b);
PosMon=_mPV.HumanoidRootPart.CFrame;
MonFarm=_mPV.Name;
Attack();
until _mPV.Humanoid.Health<=(0x130-0x130)or(not _G.Settings.Items[((Ap2[7]("GXeDeqsetWbGsVsztGbX",(0xf7),2)))]);
if _mPV.Humanoid.Health<=(0xea-0xea)then
(game:GetService(((Ap2[7]("qYzAzVXRXtzq",(0x4b),6)) .. (Ap2[7]("zfVWzGzzAsXV",(0x4b),6)) .. (Ap2[7]("qVztzWAGAW",(0x4b),6))))).Remotes.CommF_:InvokeServer(
((Ap2[7]("VWXYXqzG",(0x52),6)) .. (Ap2[7]("zqXeXAAR",(0x52),6)) .. (Ap2[7]("zAXYXqzG",(0x52),6)) .. (Ap2[7]("zVXeXAAs",(0x52),6))),((Ap2[7]("eAeYeesDtqtYtWcDcXWf",(0xf5),2))));
end
end
end
end
end
end);
end
end
end);
if(((2883*524+1)%22)>=0x16)then end
AutoBuddySwordToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("sAVsWctfqfbR",(0x55),4)) .. (Ap2[7]("sAVXRbtfRzVW",(0x55),4)) .. (Ap2[7]("AsqczzXDzDGY",(0x55),4)) .. (Ap2[7]("XeqszDzeXc",(0x55),4))),
Desc=((Ap2[7]("fWbRtbRWXzcWRbWqcebYGYfGReRGzX",(0x51),3))),
Value=_G.Settings.Items[((Ap2[7]("ADfVDzDAXAGesYcq",(0x9d),1)) .. (Ap2[7]("fAfAAWsVGesWsGcq",(0x9d),1)))],
Callback=function(Ncf)
_G.Settings.Items[((Ap2[7]("GRYWfAfW",(0x97),4)) .. (Ap2[7]("sWGqfXDe",(0x97),4)) .. (Ap2[7]("fsYstGGs",(0x97),4)) .. (Ap2[7]("YDfAffDe",(0x97),4)))]=Ncf;
StopTween(_G.Settings.Items[((Ap2[7]("GVDsXYWq",(0x55),3)) .. (Ap2[7]("qVGssARt",(0x55),3)) .. (Ap2[7]("cqXYbYqb",(0x55),3)) .. (Ap2[7]("qVYsRfVV",(0x55),3)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x4e08) end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Ap2[7]("AAqYqtzY",(0x4e),4)) .. (Ap2[7]("fYAGqszV",(0x4e),4)) .. (Ap2[7]("qqVqfbXq",(0x4e),4)) .. (Ap2[7]("VWqtqRzV",(0x4e),4)))]and World3 then
pcall(function()
if(game:GetService(((Ap2[7]("efebsGeVsAtXtXtRRc",(0xf8),2))))).Enemies:FindFirstChild(((Ap2[7]("WtWtbAVRWzcsqGzDzfVq",(0x5c),6))))then
for _bI2wN,_m3D in pairs((game:GetService(((Ap2[7]("DAYqfXfbfcDAGGGtGW",(0x94),4))))).Enemies:GetChildren())do
if _m3D.Name==((Ap2[7]("eYsGebczbVWAReRfVbbY",(0xd1),1)))then
if _m3D:FindFirstChild(((Ap2[7]("VtztqsqeqRqqAsAz",(0xb6),5))))and _m3D:FindFirstChild(((Ap2[7]("eRsYtetAtXWD",(0xfc),2)) .. (Ap2[7]("eGsAstcbcAcf",(0xfc),2)) .. (Ap2[7]("sfsbcDRb",(0xfc),2))))and
_m3D.Humanoid.Health>(0x22e-0x22e)then
repeat
(game:GetService(((Ap2[7]("WGRzVceYcbYsAYfWbDeb",(0xb6),3))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("qsVRVtqDqWVzzfzcDYAXXsAXXeXbAY",(0x36),4)))]);
_m3D.Humanoid.WalkSpeed=((0+0x24a)-0x24a);
_m3D.HumanoidRootPart.Size=Vector3.new(((1+0x198)-0x198),(0x98-0x97),(0x223-0x222));
TweenPlayer(_m3D.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Ap2[7]("RWcYqRztXYVs",(0x61),6)) .. (Ap2[7]("WbcYzDqtzAXW",(0x61),6)) .. (Ap2[7]("VzzezbXV",(0x61),6)))]or(not _m3D.Parent)or _m3D.Humanoid.Health<=
((0+0xa3)-0xa3);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("ebsetXsRtstYGDRARWbfWWbeVeVtbz",(0x7b),6)))]);
TweenPlayer(CFrame.new(-(731.2034301757812+0x1-0x1),(381.5658874511719*1.0),-(11198.4951171875*1.0)));
end
end);
end
end
end);
function CheckItemCount(ynI2D,_rKan)
for LCE,_ouyWD in next,game.ReplicatedStorage.Remotes.CommF_:InvokeServer(((Ap2[7]("bebVbfzfVfVXqeqYqAqWqVqW",(0x29),4))))do
if _ouyWD.Name==ynI2D and _ouyWD.Count>=_rKan then
return((not(0x1==0x0)));
end
end
if(((1176*3744+6)%85)==0x6)then end
return(((0x1-0x1)==0x2));
end
function DetectChest()
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xed9f) end
local SXbn=math.huge;
local XullC;
for ZCVF3,USeMQ in pairs(game.Workspace:GetChildren())do
if string.match(USeMQ.Name,((Ap2[7]("qczAqbztVb",(0x5e),6))))then
local AmZs=(USeMQ.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude;
if AmZs<SXbn then
SXbn=AmZs;
if(((59*496+3)%88)>=0x58)then end
XullC=USeMQ;
end
end
end
if not XullC then
for _JX9,gQXoz in next,(game:GetService(((Ap2[7]("tVqczGqXVbGcVDXAtq",(0x4),3))))).Map:GetDescendants()do
if gQXoz:IsA(((Ap2[7]("XGXqYefq",(0x6a),2))))and string.find(gQXoz.Name,((Ap2[7]("ADzDzbzfzs",(0x53),4))))then
local IgI=(gQXoz.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude;
if IgI<SXbn then
SXbn=IgI;
XullC=gQXoz;
end
end
end
end
return XullC;
end
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xe4a6) end
local bMTVm={};
function DetectPartSpawnMob(_VjDe)
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x1d8d) end
local gqHz;
if string.find(_VjDe,((Ap2[7]("tbbWcD",(0x9e),5))))then
gqHz=_VjDe:gsub(((Ap2[7]("WqWqqtVcqDRARbRbqYRtRGXV",(0xaf),5))),"");
end
for i07a,_e75J in pairs((game:GetService(((Ap2[7]("tsRbbDbYqzzzqfAeXV",(0x22),1)))))._WorldOrigin.EnemySpawns:GetChildren())do
local NeOX;
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xc020) end
if string.find(_e75J.Name,((Ap2[7]("GeRste",(0xbd),6))))then
NeOX=_e75J.Name:gsub(((Ap2[7]("fDceqsRXYGXRsWDVszDWtzeb",(0x91),3))),"");
end
if _e75J:IsA(((Ap2[7]("zzXezqze",(0x51),6))))and(NeOX and NeOX==_VjDe or _VjDe==_e75J.Name or gqHz and _e75J.Name==gqHz)then
return _e75J;
end
end
for ksrIO,_jAgX5 in pairs(getnilinstances())do
local xoy2;
if(((3524*2017+4)%94)==0x2c)then end
if string.find(_jAgX5.Name,((Ap2[7]("ccGttc",(0x23),2))))then
xoy2=_jAgX5.Name:gsub(((Ap2[7]("WbsRtcbWcGccWXXAqXXVbWbz",(0x48),6))),"");
end
if Ap2[6](Ap2[10][2])~=273819350 then error(0x9ffe) end
if _jAgX5:IsA(((Ap2[7]("GqeXtecf",(0xe4),1))))and(xoy2 and xoy2==_VjDe or _VjDe==_jAgX5.Name or gqHz and _jAgX5.Name==gqHz)then
return _jAgX5;
end
end
end
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x9661) end
function TeleportSpawnMob(dp7,_cDeh)
if(((1698*29+4)%51)==0x15)then end
if typeof(dp7)==((Ap2[7]("steteDezeG",(0xf8),5)))then
if#bMTVm>=(0x3*0x1+0x1)then
bMTVm={};
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x3709) end
return;
end
local _cFnt;
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xb301) end
for N5Vgv,fgc in next,dp7 do
if not table.find(bMTVm,fgc)then
_cFnt=DetectPartSpawnMob(fgc);
if(((3191*1162+2)%68)==0xc)then end
repeat
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x4883) end
task.wait();
TweenPlayer(_cFnt.CFrame*CFrame.new((0x0-0x0),(0x1c6-0x18a),(0x30e-0x30e)));
until(_cFnt.Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(0x2a*0x2+0x10)or DetectMob(dp7)or
(not _cDeh);
end
end
else
if(((3670*1487+5)%78)>=0x4e)then end
GetPart=DetectPartSpawnMob(dp7);
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xa8ce) end
TweenPlayer(GetPart.CFrame*CFrame.new(((0+0x2a8)-0x2a8),(0x2*0x2+0x38),(0x37f-0x37f)));
end
end
function DetectMob(io7Ia)
if(((1192*764+5)%72)==0xe)then end
local yYg=math.huge;
local _JRkNq;
if Ap2[6](Ap2[10][2])~=273819350 then error(0xce0f) end
for _ClEO,ykV2H in pairs(game.Workspace.Enemies:GetChildren())do
local MvheN=ykV2H.Name:gsub(((Ap2[7]("bctsceVtRYReWVXqqVARVtVb",(0x3b),6))),"");
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xffe3) end
if(typeof(io7Ia)==((Ap2[7]("bVqGqcqDzX",(0x3d),4)))and(table.find(io7Ia,ykV2H.Name)or table.find(io7Ia,MvheN))or
(ykV2H.Name==io7Ia or io7Ia==MvheN))and ykV2H:IsA(((Ap2[7]("qDzfqWqsAc",(0x49),1))))and ykV2H:FindFirstChild(((Ap2[7]("fzAzfXfAYVGcDXst",(0x7b),1))))and ykV2H.Humanoid.Health>
(0x0-0x0)and ykV2H:FindFirstChild(((Ap2[7]("sXDXGzDqDYDeDzDs",(0x62),5)) .. (Ap2[7]("eRGRGVGWsbDtGDGs",(0x62),5))))then
local Ydq=(ykV2H.HumanoidRootPart.Position-
(game:GetService(((Ap2[7]("zYzcqcXYXWAfYs",(0x50),1))))).LocalPlayer.Character.HumanoidRootPart.Position).magnitude;
if Ydq<yYg then
yYg=Ydq;
if(((3110*1217+1)%12)>=0xc)then end
_JRkNq=ykV2H;
end
end
end
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xf9d3) end
return _JRkNq;
end
function DetectRequestSoulGuitar()
local RfgiF={};
if(((1306*2433+3)%83)==0x37)then end
local sta;
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xa897) end
local _nIxn;
if not CheckItemCount(((Ap2[7]("DDqXXRRsRAAVssDfqq",(0x45),3))),(0x29f-0x1a5))then
RfgiF={((Ap2[7]("sAsssGecfe",(0x6d),5)) .. (Ap2[7]("eesRszsYsq",(0x6d),5)) .. (Ap2[7]("DfsAstfcDV",(0x6d),5)) .. (Ap2[7]("eqecfYfcYs",(0x6d),5)) .. (Ap2[7]("AXYRYbDD",(0x6d),5))),((Ap2[7]("VbWYXWXVAGXc",(0x41),6)) .. (Ap2[7]("qVXDzbAWAYYR",(0x41),6)) .. (Ap2[7]("RcbXAAzXXtVe",(0x41),6)) .. (Ap2[7]("qzbWVDqXqs",(0x41),6))),((Ap2[7]("XceYeDebeX",(0xea),6)) .. (Ap2[7]("DbGWeAeRGb",(0xea),6)) .. (Ap2[7]("fGDVAWsesY",(0xea),6)) .. (Ap2[7]("AbYfAWfYtf",(0xea),6)) .. (Ap2[7]("Gtfcfz",(0xea),6))),
((Ap2[7]("tssssWscbq",(0xd6),4)) .. (Ap2[7]("cGsAsVtXtX",(0xd6),4)) .. (Ap2[7]("sGsRsYbccf",(0xd6),4)) .. (Ap2[7]("tqecWebcWV",(0xd6),4)) .. (Ap2[7]("RtRtRztb",(0xd6),4)))};
sta=(0x17b6d74*0x2+0x105d0d6cf);
_nIxn=((Ap2[7]("sVRXfGbtYbsXYGWttzfAsGYteVtXce",(0x2c),3)));
elseif not CheckItemCount(((Ap2[7]("GRezeVsfRs",(0xf),2))),(0x36b0-0x34bc))then
RfgiF={((Ap2[7]("fAqRqVzsXWXzYc",(0x7d),2)) .. (Ap2[7]("qYqDzRzRXtXcYt",(0x7d),2)) .. (Ap2[7]("fAYRqcARAYGDXV",(0x7d),2)) .. (Ap2[7]("XYfAfefWDR",(0x7d),2))),((Ap2[7]("XAzzXbYzecYVYqfXfefzDqse",(0x3e),2)) .. (Ap2[7]("AsDeGXGcGqsssXYzeXGtcR",(0x3e),2))),((Ap2[7]("VDqYXtAtXR",(0x5a),1)) .. (Ap2[7]("zzRWYDAqXc",(0x5a),1)) .. (Ap2[7]("zRqYAWGAfz",(0x5a),1)) .. (Ap2[7]("VDzVGXGAGe",(0x5a),1)) .. (Ap2[7]("RtWWDqYb",(0x5a),1))),
((Ap2[7]("DbeXsAcXcWRtRWRGcD",(0xd6),1)) .. (Ap2[7]("GAsRezctcAzWcGtVbY",(0xd6),1)) .. (Ap2[7]("fYYzfXbGVVqWcf",(0xd6),1)))};
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x8954) end
sta=(0x2*0x2+0x1bc052f0f);
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x45d8) end
_nIxn=((Ap2[7]("YGAefefbGtGbscscsb",(0x81),1)));
end
return RfgiF,sta,_nIxn;
end
if Ap2[6](Ap2[10][2])~=273819350 then error(0x6a7a) end
local qVB=(game:GetService(((Ap2[7]("sssVsWcY",(0xcd),1)) .. (Ap2[7]("DbsWeRtR",(0xcd),1)) .. (Ap2[7]("DXsbGttR",(0xcd),1)) .. (Ap2[7]("DReReRcc",(0xcd),1)) .. (Ap2[7]("DX",(0xcd),1))))).Remotes.CommF_;
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xfe94) end
function GuitarPuzzleProgress()
if not qVB:InvokeServer(((Ap2[7]("ztbzqXVRzYqeXV",(0x3b),4)) .. (Ap2[7]("bRbRbzqYqqXtqW",(0x3b),4)) .. (Ap2[7]("VXVVVsqcqXqG",(0x3b),4))),((Ap2[7]("cbcVRtWDct",(0xa2),6))))then
if game.Lighting.Sky.MoonTextureId==((Ap2[7]("btqcqqqsRqWqRAzbzz",(0xae),5)) .. (Ap2[7]("VsWfqtztzezVqAzfRe",(0xae),5)) .. (Ap2[7]("bfzYzsWtzGqYzVqqzb",(0xae),5)) .. (Ap2[7]("tzRYzfzfRcRtWcWWWA",(0xae),5)) .. (Ap2[7]("cARcRfRfRsRX",(0xae),5)))and
(game.Lighting.ClockTime>(0x321-0x311)or game.Lighting.ClockTime<((5+0x1ab)-0x1ab))then
if(game:GetService(((Ap2[7]("VcqAVVzRqWzzqb",(0x5b),6))))).LocalPlayer:DistanceFromCharacter(Vector3.new(-(8654.314453125+0x1-0x1),
(140.9499053955078+0x0),(6167.5283203125+0x0)))>((50+0x31c)-0x31c)then
TweenPlayer(CFrame.new(-(8654.314453125*1.0),(140.9499053955078+0x0),(6167.5283203125+0x0)));
end
qVB:InvokeServer(((Ap2[7]("bAVAbAqWzzqDqXzqqXqqbVzfqsAAXt",(0xab),5))),((2+0x21c)-0x21c));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x760a) end
qVB:InvokeServer(((Ap2[7]("RVWGRGWsVWbtbbVRVbbRqcVzbfbVVD",(0x99),5))),(0x2*0x1+0x0),((not(0x1==0x0))));
task.wait(((1+0x36e)-0x36e));
else
_J5e:Notify({
Title=((Ap2[7]("DAeVtAtAWVRsRYVGVfzfqYqq",(0xe3),1))),
Content=((Ap2[7]("fqAbYXsGGDYRftfVtqeeDcDqGD",(0x82),4))),
Icon=((Ap2[7]("qfAAXWfe",(0x71),1))),
Duration=(0x40-0x3b)
});
Hop();
end
else
if(game:GetService(((Ap2[7]("cctYcYszctcXcD",(0xe5),4))))).LocalPlayer.PlayerGui.Main.Dialogue.Visible then
game.VirtualUser:Button1Down(Vector2.new((0x0-0x0),(0x0-0x0)));
if(((3390*2378+4)%60)>=0x3c)then end
game.VirtualUser:Button1Down(Vector2.new((0x98-0x98),(0xeb-0xeb)));
end
if not(qVB:InvokeServer(((Ap2[7]("WezDGXtqct",(0x13),3)) .. (Ap2[7]("XsADcAVbbW",(0x13),3)) .. (Ap2[7]("GecDbftzYR",(0x13),3)) .. (Ap2[7]("cstDcXzqcR",(0x13),3))),((Ap2[7]("GYGfGqeRDq",(0xec),6))))).Swamp then
if((CFrame.new((-(10171.7607421875+0x0)),(138.62667846679688+0x1-0x1),(6008.0654296875*1.0))).Position-
(game:GetService(((Ap2[7]("bRqAqAXRXfYWfz",(0x58),1))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x18*0x4+0x4)then
toTarget((game:GetService(((Ap2[7]("sRsAsAsRcfcWRz",(0xc8),1))))).LocalPlayer.Character.HumanoidRootPart.Position,
(CFrame.new(-(10171.7607421875*1.0),(138.62667846679688*1.0),(6008.0654296875+0x0))).Position,
CFrame.new(-(10171.7607421875*1.0),(138.62667846679688+0x1-0x1)+(0x183-0x16f),(6008.0654296875+0x1-0x1)));
elseif CountZombie()==(0x2*0x2+0x2)then
for b3KQH,_Mpr in pairs(game.workspace.Enemies:GetChildren())do
if _Mpr.Name==((Ap2[7]("csRsWsVVbczV",(0x17),1)) .. (Ap2[7]("zWcDRqVcbGzf",(0x17),1)) .. (Ap2[7]("WqqqcRztVAWD",(0x17),1)) .. (Ap2[7]("zWzbzAtDcsbs",(0x17),1)))and _Mpr:FindFirstChild(((Ap2[7]("GRsReAet",(0xf5),5)) .. (Ap2[7]("sbeXeGeV",(0xf5),5)) .. (Ap2[7]("DXeXefsV",(0xf5),5)) .. (Ap2[7]("DYeqsqsV",(0xf5),5))))and
_Mpr:FindFirstChild(((Ap2[7]("DXAtYGfeYqfYfVDs",(0x84),4))))and _Mpr.Humanoid.Health>(0x30-0x30)then
repeat
if(((1099*2876+2)%51)>=0x33)then end
task.wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("cfVtVeVYVsbGbWbzttzYbszqqbzezt",(0x9e),5)))]);
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x9bcc) end
AutoHaki();
_Mpr.HumanoidRootPart.Size=Vector3.new((0x22e-0x22d),(0x243-0x242),(0x2d7-0x2d6));
PosMon=_Mpr.HumanoidRootPart.CFrame;
MonFarm=_Mpr.Name;
if(((100*502+4)%75)==0x27)then end
TweenPlayer(_Mpr.HumanoidRootPart.CFrame*Pos);
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xc1cf) end
Attack();
until _Mpr.Humanoid.Health<=(0x359-0x359)or(not _Mpr.Parent);
end
end
end
if(((2407*3357+3)%49)>=0x31)then end
return;
elseif not(qVB:InvokeServer(((Ap2[7]("fDfVDAYGGXDteDeYssGY",(0xec),6)) .. (Ap2[7]("YVfefADsDGGeeYDcesss",(0xec),6))),((Ap2[7]("qYzbqYAcXe",(0x51),1))))).Gravestones then
if(game:GetService(((Ap2[7]("tAbYDYVDeDesVG",(0x2f),3))))).LocalPlayer:DistanceFromCharacter(Vector3.new(-(8761.4765625*1.0),
(142.10487365722656+0x1-0x1),(6086.07861328125+0x1-0x1)))>(0x252-0x220)then
TweenPlayer(CFrame.new(-(8761.4765625+0x1-0x1),(142.10487365722656+0x0),(6086.07861328125+0x1-0x1)));
else
local Oep3={game.workspace.Map[((Ap2[7]("eAsGetcbfAcsAVVVDAVDqcVbAAXs",(0x7c),3)))].Placard1.Right.ClickDetector,
game.workspace.Map[((Ap2[7]("YYXqzzXWXRAqYDeVDzfeYcYVfRDe",(0x66),4)))].Placard2.Right.ClickDetector,
game.workspace.Map[((Ap2[7]("zfbzVDzRzfAzXcDXAXYsDRGtsfss",(0x37),1)))].Placard3.Left.ClickDetector,
game.workspace.Map[((Ap2[7]("zezezGzVAefWeGYtYqYeffffDqeq",(0x42),2)))].Placard4.Right.ClickDetector,
game.workspace.Map[((Ap2[7]("AYfeYAfzfRYqYbeGXAGqDzDVGRGe",(0xd1),5)))].Placard5.Left.ClickDetector,
game.workspace.Map[((Ap2[7]("bRADAVfGfRYDGXXsGcebsftstRWb",(0x70),1)))].Placard6.Left.ClickDetector,
game.workspace.Map[((Ap2[7]("zzbWqtzqzsAfXVsbXbYfDeGbsseW",(0x3b),1)))].Placard7.Left.ClickDetector};
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x2e99) end
for gIzE,_EsaG in pairs(Oep3)do
fireclickdetector(_EsaG);
end
end
elseif not(qVB:InvokeServer(((Ap2[7]("cbsYWRtY",(0x9),3)) .. (Ap2[7]("tbqAbRqX",(0x9),3)) .. (Ap2[7]("tVYYDRGA",(0x9),3)) .. (Ap2[7]("RVAYbRzf",(0x9),3)) .. (Ap2[7]("qbVfWWVA",(0x9),3))),((Ap2[7]("sVGVeGebec",(0xbc),4))))).Ghost then
if(game:GetService(((Ap2[7]("fYcbYsWXbWGGDb",(0xb6),3))))).LocalPlayer:DistanceFromCharacter(Vector3.new(-(9755.6591796875*1.0),
(271.0661315917969+0x1-0x1),(6290.61474609375+0x0)))>(0x4*0xc+0x2)then
TweenPlayer(CFrame.new(-(9755.6591796875+0x0),(271.0661315917969*1.0),(6290.61474609375+0x0)));
end
if(((1847*2260+4)%29)==0x10)then end
qVB:InvokeServer(((Ap2[7]("zbqAzcqVzzzRYz",(0x82),2)) .. (Ap2[7]("VRXfzGzGqqzGXA",(0x82),2)) .. (Ap2[7]("qXqszbzeXtXs",(0x82),2))),((Ap2[7]("YRXqXbXVAA",(0x6d),4))));
task.wait((0x48-0x45));
elseif not(qVB:InvokeServer(((Ap2[7]("GXszcDtDtYRDccbcVGVt",(0xdb),1)) .. (Ap2[7]("sWezRVtYtbWAWWVcVbVA",(0xdb),1))),((Ap2[7]("VftAGzVVcc",(0x52),3))))).Trophies then
if(game:GetService(((Ap2[7]("bYRWWWRtbAWcWV",(0xe),4))))).LocalPlayer:DistanceFromCharacter(Vector3.new(-(9530.0126953125+0x1-0x1),
(6.104853630065918+0x1-0x1),(6054.83349609375+0x1-0x1)))>(0x26a-0x238)then
TweenPlayer(CFrame.new(-(9530.0126953125+0x1-0x1),(6.104853630065918*1.0),(6054.83349609375*1.0)));
end
local aS4n=game.workspace.Map[((Ap2[7]("tVzzVXbYDGtGXVYWcVeqeAWYGGYG",(0x5e),3)))].Tablet;
for ZltW0,_RYh in pairs(BlankTablets)do
local HIEd=aS4n[_RYh];
if Ap2[6](Ap2[10][2])~=273819350 then error(0xd0d8) end
if HIEd.Line.Position.X~=((0+0x2ab)-0x2ab)then
repeat
if(((2732*3265+4)%46)>=0x2e)then end
task.wait();
fireclickdetector(HIEd.ClickDetector);
until HIEd.Line.Position.X==(0x0-0x0);
end
end
for _w57,Sm4jP in pairs(Trophy)do
local _AJiA=game.workspace.Map[((Ap2[7]("GReDtVtGRRWDRXcsqczbqfzsARXb",(0xe0),1)))].Trophies.Quest[Sm4jP].Handle.CFrame;
_AJiA=tostring(_AJiA);
if(((1359*1990+1)%25)==0xa)then end
_AJiA=(_AJiA:split(((Ap2[7]("WqVf",(0x50),6)))))[(0x42-0x3e)];
if(((387*689+2)%26)>=0x1a)then end
local E7y=((Ap2[7]("bWVGVX",(0xf8),1)));
if _AJiA==((Ap2[7]("qs",(0x13),5)))or _AJiA==((Ap2[7]("VVqt",(0xe3),2)))then
E7y=((Ap2[7]("AYAX",(0xaf),2)));
end
if(((165*2565+1)%81)>=0x51)then end
if not string.find(tostring(aS4n[_w57].Line.Rotation.Z),E7y)then
repeat
if(((3427*1447+6)%79)>=0x4f)then end
task.wait();
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x6c73) end
fireclickdetector(aS4n[_w57].ClickDetector);
until string.find(tostring(aS4n[_w57].Line.Rotation.Z),E7y);
print(_w57,E7y);
end
end
elseif not(qVB:InvokeServer(((Ap2[7]("WARGWsWYqs",(0xca),2)) .. (Ap2[7]("ctczRWVsWb",(0xca),2)) .. (Ap2[7]("RfRsVXbYbY",(0xca),2)) .. (Ap2[7]("czReWWWGbs",(0xca),2))),((Ap2[7]("XcYzYAYYGG",(0xd9),5))))).Pipes then
for _t4I,F0y0 in pairs(Pipes)do
local ryt3=game.workspace.Map[((Ap2[7]("tAcARYRRRAtbsYWzbcqAqDzDqcVc",(0x66),6)))][((Ap2[7]("YsfzffeDesGzeseRezcf",(0x87),1)))].ColorFloor.Model[_t4I];
if ryt3.BrickColor.Name~=F0y0 then
repeat
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x8a03) end
task.wait();
fireclickdetector(ryt3.ClickDetector);
until ryt3.BrickColor.Name==F0y0;
end
end
end
end
end
function AutoSoulGuitar()
if(game:GetService(((Ap2[7]("zcYtDcYR",(0xf0),3)) .. (Ap2[7]("stfcYccc",(0xf0),3)) .. (Ap2[7]("stARGcGc",(0xf0),3)) .. (Ap2[7]("Dcfcftzc",(0xf0),3)) .. (Ap2[7]("Gc",(0xf0),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("YWYDDWGVefeYeftccAcAcDWbbG",(0x9a),1))),(((0x1+0x0)==0x1)))==
((Ap2[7]("GVGRezttVRce",(0xfb),5)) .. (Ap2[7]("eRsAeGcbcqtq",(0xfb),5)) .. (Ap2[7]("YeebsscfVRtf",(0xfb),5)) .. (Ap2[7]("eqeRsfVVcftf",(0xfb),5)) .. (Ap2[7]("efeqYqRX",(0xfb),5)))then
_J5e:Notify({
Title=((Ap2[7]("AAsGetXtsfDb",(0x2),5))),
Content=((Ap2[7]("GefAeVezDtcDsqGq",(0xb6),2)) .. (Ap2[7]("YWtztfDXttRcGGWf",(0xb6),2)) .. (Ap2[7]("cXtGfRsVRDDVcscG",(0xb6),2))),
Icon=((Ap2[7]("eGcztAtb",(0xeb),1))),
Duration=(0x2*0x2+0x1)
});
task.wait((0x2*0x2+0x1));
return;
end
if game.Players.LocalPlayer.Data.Fragments.Value<((5000+0x19)-0x19)then
task.wait((0x308-0x306));
_J5e:Notify({
Title=((Ap2[7]("tcsbDcDXcfVf",(0xb2),3))),
Content=((Ap2[7]("GqDVGRYtqq",(0x8f),3)) .. (Ap2[7]("fsbXGAWYet",(0x8f),3)) .. (Ap2[7]("AqWVzteRfq",(0x8f),3)) .. (Ap2[7]("WWbRczct",(0x8f),3))),
Icon=((Ap2[7]("bAzfqGAX",(0x4f),1))),
Duration=(0x3*0x1+0x2)
});
return;
end
if not CheckItemCount(((Ap2[7]("sXDXGqVzqVDVbWeWsR",(0xd1),3))),(0x20a-0x110))then
task.wait(((2+0x26e)-0x26e));
_J5e:Notify({
Title=((Ap2[7]("sAsDbGtAsXqY",(0xfe),6))),
Content=((Ap2[7]("XYbWqzWcqAGYVf",(0xb2),3)) .. (Ap2[7]("AstsYzWbRsctAq",(0xb2),3)) .. (Ap2[7]("zsqDcfzAqqeVXR",(0xb2),3))),
Icon=((Ap2[7]("cWtcWfWq",(0xf9),1))),
Duration=(0x226-0x221)
});
if(((388*2937+6)%21)==0x11)then end
return;
end
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x999b) end
if CheckItemCount(((Ap2[7]("cbecAGYAVVDcfDRfscccbDtAXz",(0xb4),3))),(0x16-0x15))and CheckItemCount(((Ap2[7]("bcqRzYqbzXAAAWXDAc",(0x38),5))),(0x128e-0x1194))and CheckItemCount(((Ap2[7]("YeXqfXfqYW",(0x4c),5))),((500+0x241)-0x241))then
(game:GetService(((Ap2[7]("YAXfYcYX",(0x7f),1)) .. (Ap2[7]("ARXGftft",(0x7f),1)) .. (Ap2[7]("AeXYXRft",(0x7f),1)) .. (Ap2[7]("AbADftYW",(0x7f),1)) .. (Ap2[7]("Ae",(0x7f),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("ceWsWqVYzeVAzqzqAbXYYAYffX",(0xd),1))),(((0x1+0x0)==0x1)));
(game:GetService(((Ap2[7]("XVecbDtAbq",(0x14),3)) .. (Ap2[7]("VVzctDbAVV",(0x14),3)) .. (Ap2[7]("tVttfGcXVq",(0x14),3)) .. (Ap2[7]("tAcV",(0x14),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("ARAXYGcbefetszzDYcVAtesVsY",(0xba),3))));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xc3f6) end
if World3 then
GuitarPuzzleProgress();
else
(game:GetService(((Ap2[7]("ARYcfGDYDXfe",(0x13),6)) .. (Ap2[7]("YWAfYVfsDzDG",(0x13),6)) .. (Ap2[7]("YGfXffDVGf",(0x13),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zXVsqVVVzfzAXtztzs",(0x40),4))));
end
return;
end
if not CheckItemCount(((Ap2[7]("cWYVqbszqqcAGAXAGezGAGfsGD",(0xef),3))),(0x1f-0x1e))then
if World2 then
if CheckNameBoss(((Ap2[7]("AXGfYYWGYGAsDD",(0xff),3)) .. (Ap2[7]("qDeYbXWeXXDsYs",(0xff),3)) .. (Ap2[7]("XDVXXsXXXAAYXY",(0xff),3)) .. (Ap2[7]("YYXsDYcGADYDWG",(0xff),3)) .. (Ap2[7]("VefGfeze",(0xff),3))))then
local sHoq=CheckNameBoss(((Ap2[7]("XqGbDYDtsDebcVcVtezGcf",(0xa8),1)) .. (Ap2[7]("XeDWAqXfYsfcbbVzWzzGcf",(0xa8),1)) .. (Ap2[7]("AtGbGcDsfeDWcfcbcAtt",(0xa8),1))));
repeat
task.wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("VRqDqqqtzGzXbYXzAcfAYcfDDDDefV",(0xd),6)))]);
sHoq.Humanoid.WalkSpeed=(0x11f-0x11f);
if(((1309*2449+4)%62)>=0x3e)then end
sHoq.HumanoidRootPart.Size=Vector3.new((0xb8-0xb7),(0x267-0x266),(0x12-0x11));
TweenPlayer(sHoq.HumanoidRootPart.CFrame*Pos);
Attack();
until sHoq.Humanoid.Health<=(0x27e-0x27e)or(not sHoq.Parent);
elseif game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("GAXWetsXezGG",(0xe8),6)) .. (Ap2[7]("DVGVGGDAYesG",(0xe8),6)) .. (Ap2[7]("essXeWsV",(0xe8),6))))or
game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("tDRGzsGD",(0xcf),3)) .. (Ap2[7]("bAzDcsfY",(0xcf),3)) .. (Ap2[7]("sGWGsssD",(0xcf),3)) .. (Ap2[7]("zDRGfsVe",(0xcf),3))))then
if((game:GetService(((Ap2[7]("GXDAzqGqzVtVtWqWzW",(0x71),3))))).Map.DarkbeardArena.Summoner.Detection.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x41-0x3c)then
EquipWeapon(((Ap2[7]("YXYtfcef",(0x4f),2)) .. (Ap2[7]("sDfGfftc",(0x4f),2)) .. (Ap2[7]("YcYcDAeG",(0x4f),2)) .. (Ap2[7]("YAYtfVfW",(0x4f),2))));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xe9a3) end
firetouchinterest(game.Players.LocalPlayer.Character[((Ap2[7]("XRYXfGfseXGY",(0x58),5)) .. (Ap2[7]("YRecXYYYfYGe",(0x58),5)) .. (Ap2[7]("YYYbfGfX",(0x58),5)))].Handle,
(game:GetService(((Ap2[7]("tesfsGtAsqtecRcVRX",(0xd9),4))))).Map.DarkbeardArena.Summoner.Detection,(0x0-0x0));
firetouchinterest(game.Players.LocalPlayer.Character[((Ap2[7]("qfqWzbYe",(0x8c),2)) .. (Ap2[7]("fsztzeDb",(0x8c),2)) .. (Ap2[7]("qbqbXDYt",(0x8c),2)) .. (Ap2[7]("qDqWXXzq",(0x8c),2)))].Handle,
(game:GetService(((Ap2[7]("fVYRYbftfGfVGAGDGs",(0x90),4))))).Map.DarkbeardArena.Summoner.Detection,(0x202-0x201));
if Ap2[6](Ap2[10][2])~=273819350 then error(0x1503) end
firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart,
(game:GetService(((Ap2[7]("WsWqbGVVqcqRzRXXzA",(0x5d),6))))).Map.DarkbeardArena.Summoner.Detection,(0x110-0x110));
firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart,
(game:GetService(((Ap2[7]("DfDRGAecsGsetetbsV",(0xd1),6))))).Map.DarkbeardArena.Summoner.Detection,(0x3-0x2));
else
TweenPlayer((game:GetService(((Ap2[7]("tcWqWeVbVcqVzAqXAf",(0x14),1))))).Map.DarkbeardArena.Summoner.Detection.CFrame);
end
else
if(((79*1885+1)%91)==0x22)then end
local _yl6=DetectChest();
if(((530*3995+3)%49)>=0x31)then end
repeat
task.wait();
if(((856*3481+3)%87)>=0x57)then end
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-_yl6.Position).Magnitude<=(0x2ce-0x2cc)then
firetouchinterest(_yl6,game.Players.LocalPlayer.Character.HumanoidRootPart,(0x206-0x206));
firetouchinterest(_yl6,game.Players.LocalPlayer.Character.HumanoidRootPart,((1+0xab)-0xab));
end
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xc31f) end
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-_yl6.Position).Magnitude<=(0x199-0x194)then
(game:service(((Ap2[7]("cRRXWDWs",(0x18),5)) .. (Ap2[7]("WcRtRRtR",(0x18),5)) .. (Ap2[7]("RYWcWfWs",(0x18),5)) .. (Ap2[7]("tARtRtRY",(0x18),5)) .. (Ap2[7]("RWRbWD",(0x18),5))))):SendKeyEvent(((1<2)),((Ap2[7]("Xs",(0x8d),3))),((2<1)),game);
if(((2872*896+4)%79)==0x4b)then end
task.wait();
(game:service(((Ap2[7]("eYWXcqqVGt",(0xc2),3)) .. (Ap2[7]("fYAAYVWVYW",(0xc2),3)) .. (Ap2[7]("VfqAeVfbeR",(0xc2),3)) .. (Ap2[7]("VXqzXVYW",(0xc2),3))))):SendKeyEvent((((0x1-0x1)==0x2)),((Ap2[7]("eW",(0x60),5))),(((0x1-0x1)==0x2)),game);
end
InstantTp(_yl6.CFrame*CFrame.new((0x4c-0x4c),((1+0x174)-0x174),((0+0x317)-0x317)));
until not _yl6 or(not _yl6.Parent)or(not _G.Settings.Items[((Ap2[7]("RtGRqGtcVqGX",(0xbb),3)) .. (Ap2[7]("bRYbAAXtVqWY",(0xbb),3)) .. (Ap2[7]("fDVtbqVY",(0xbb),3)))]);
end
else
(game:GetService(((Ap2[7]("GYRXVbcWXeWGGAezfc",(0xe3),3)) .. (Ap2[7]("WAWbWWWstGAAXbGR",(0xe3),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("tcRDRcWGWzbtbfVcWDqGqsXAzGXzzR",(0x51),6))));
end
else
if(((2812*2979+3)%17)>=0x11)then end
local _fxTXF,YTh,_A7VGB=DetectRequestSoulGuitar();
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xd829) end
if game.PlaceId==YTh then
if not DetectMob(_fxTXF)then
TeleportSpawnMob(_fxTXF,_G.Settings.Items[((Ap2[7]("VVesDYAq",(0xf5),3)) .. (Ap2[7]("sbVeYXXt",(0xf5),3)) .. (Ap2[7]("sbGDAsbb",(0xf5),3)) .. (Ap2[7]("XbfeGYcb",(0xf5),3)))]);
else
local A4pB=DetectMob(_fxTXF);
repeat
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xf69c) end
task.wait();
if(((2781*2655+4)%43)==0x4)then end
EquipWeapon(_G.Settings.Main[((Ap2[7]("YsGGtYsAAzGqXzRctszDRfYAczeVYt",(0xe2),3)))]);
if(((3912*1739+6)%57)==0x5)then end
AutoHaki();
A4pB.HumanoidRootPart.Size=Vector3.new((0x37c-0x37b),(0x370-0x36f),(0x213-0x212));
PosMon=A4pB.HumanoidRootPart.CFrame;
MonFarm=A4pB.Name;
TweenPlayer(A4pB.HumanoidRootPart.CFrame*Pos);
Attack();
until not A4pB or(not A4pB.Parent)or A4pB.Humanoid.Health==(0x304-0x304)or(not _G.Settings.Items[((Ap2[7]("YtzczzXc",(0x65),4)) .. (Ap2[7]("DcAWXDXf",(0x65),4)) .. (Ap2[7]("zVDqYbXf",(0x65),4)) .. (Ap2[7]("XXzRAYXe",(0x65),4)))]);
end
else
(game:GetService(((Ap2[7]("qqqXVRqfqW",(0x3c),4)) .. (Ap2[7]("VVqDVeqRzX",(0x3c),4)) .. (Ap2[7]("qVVAVWVVzf",(0x3c),4)) .. (Ap2[7]("VcqX",(0x3c),4))))).Remotes.CommF_:InvokeServer(_A7VGB);
end
end
end
AutoSoulGuitarToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("WzczszWDqDcAVtzVRcqWAGWW",(0x55),2)) .. (Ap2[7]("qWXfzsXcXDfcesYYYXYVGX",(0x55),2))),
Desc=((Ap2[7]("RAfqcqqftVVzceeqebeesXGVzDAAYR",(0x8b),3))),
Value=_G.Settings.Items[((Ap2[7]("tGWDbRVD",(0x9c),5)) .. (Ap2[7]("qDcYVAbq",(0x9c),5)) .. (Ap2[7]("RtqAzcbq",(0x9c),5)) .. (Ap2[7]("RVWGVzbc",(0x9c),5)))],
Callback=function(_wkzA)
_G.Settings.Items[((Ap2[7]("RsRcRzqR",(0xcd),2)) .. (Ap2[7]("RARqVAXW",(0xcd),2)) .. (Ap2[7]("RAVeXDWz",(0xcd),2)) .. (Ap2[7]("RDWbWXbY",(0xcd),2)))]=_wkzA;
StopTween(_G.Settings.Items[((Ap2[7]("ezGDeXet",(0xc4),1)) .. (Ap2[7]("XqsYsWsY",(0xc4),1)) .. (Ap2[7]("DYXAGfsY",(0xc4),1)) .. (Ap2[7]("DsGGsGsG",(0xc4),1)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Items[((Ap2[7]("YVYRYeYRAtst",(0x86),1)) .. (Ap2[7]("XfYRfqeGszGq",(0x86),1)) .. (Ap2[7]("XGYWfffs",(0x86),1)))]then
AutoSoulGuitar();
end
end);
end
end);
AutoRengokuToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("cezRbtRqAt",(0xc7),6)) .. (Ap2[7]("zAbbRbXzVt",(0xc7),6)) .. (Ap2[7]("sRsRsXWqqq",(0xc7),6)) .. (Ap2[7]("tRtccecs",(0xc7),6))),
Desc=((Ap2[7]("sqtsGVWqcssDWsbRttWsztcRVzXAWY",(0x61),2))),
Value=_G.Settings.Items[((Ap2[7]("WXRzWbWVbVbVbfcRzYXXXRVz",(0x59),6)))],
Callback=function(_Sh4t)
_G.Settings.Items[((Ap2[7]("AVqqzDzqGYYGAsAfAzAbYGYX",(0x5a),4)))]=_Sh4t;
StopTween(_G.Settings.Items[((Ap2[7]("ctRcRbWWWWbWqGAqVeVtVqAc",(0x9e),2)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((Ap2[7]("eAsYsGtDtDcDRqqsczRARsqY",(0xd5),2)))]and World2 then
if(game:GetService(((Ap2[7]("AYGfGVDXGfDADf",(0x5d),5))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("cfttssGGRbRbWDWVbWWf",(0x8c),6))))or
(game:GetService(((Ap2[7]("eeDGsVseestscW",(0xbc),1))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("YAXGXzADAtADesDAYbAV",(0x65),4))))then
EquipWeapon(((Ap2[7]("ftqAXWbGYctAccRAscsf",(0x8),3))));
TweenPlayer(CFrame.new((6571.1201171875+0x0),(299.23028564453*1.0),-(6967.841796875+0x0)));
elseif(game:GetService(((Ap2[7]("zVqRqbztzGzVAAADAs",(0x50),4))))).Enemies:FindFirstChild(((Ap2[7]("ADYtYcYcYVGVcXDXDzGssc",(0x2c),2))))or
(game:GetService(((Ap2[7]("WztRcXWDRzRcWsWXWG",(0xa),5))))).Enemies:FindFirstChild(((Ap2[7]("tzWcRWWARWVbcbqqVsbAbYbDbGVG",(0x97),5))))then
for ijP,iIP in pairs((game:GetService(((Ap2[7]("cDVcVWzszbzYADXWfq",(0x2f),1))))).Enemies:GetChildren())do
if(iIP.Name==((Ap2[7]("DcfffsfDcXecDGDVGceDGb",(0x98),4)))or iIP.Name==((Ap2[7]("tYYeeVXAseeRVYVXbWWqADDttqbX",(0x2b),3))))and iIP.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Ap2[7]("AszcXGYGAtAXAAYfYqfA",(0x65),4))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("GGeeebctcctfcAcGbqWbtVtDcYWXWY",(0xfb),5)))]);
AutoHaki();
iIP.HumanoidRootPart.Size=Vector3.new((0x37e-0x37d),(0x10-0xf),(0x249-0x248));
PosMon=iIP.HumanoidRootPart.CFrame;
MonFarm=iIP.Name;
TweenPlayer(iIP.HumanoidRootPart.CFrame*Pos);
Attack();
until(game:GetService(((Ap2[7]("fAARYRAsfXYtYb",(0x7d),4))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("cbqWVWYffGVfsARzXVbc",(0xb2),3))))or
_G.Settings.Items[((Ap2[7]("btcAGcDAGcAAqRGGYcYXWtef",(0x88),3)))]==((2<1))or(not iIP.Parent)or iIP.Humanoid.Health<=(0xaf-0xaf);
end
end
else
TweenPlayer(CFrame.new((5439.716796875+0x1-0x1),(84.420944213867+0x0),-(6715.1635742188+0x0)));
end
end
end
end);
end);
AutoHallowScytheToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("ztGqDXXReRGAAesGGA",(0xdc),4)) .. (Ap2[7]("zWYsGfRscftVcYcDcA",(0xdc),4)) .. (Ap2[7]("bXcYtssetXcAcc",(0xdc),4))),
Desc=((Ap2[7]("WbbfcGVRReRGqqeYGcXXezDfGWXGAD",(0x99),1))),
Value=_G.Settings.Items[((Ap2[7]("WGXVAWYGzR",(0x3e),6)) .. (Ap2[7]("XDXRAfAAXA",(0x3e),6)) .. (Ap2[7]("XqXAzRVXfX",(0x3e),6)) .. (Ap2[7]("XbAtYV",(0x3e),6)))],
Callback=function(dXu)
_G.Settings.Items[((Ap2[7]("ccGDqXDz",(0xa4),3)) .. (Ap2[7]("RcXGffGc",(0xa4),3)) .. (Ap2[7]("eVeDDAcV",(0xa4),3)) .. (Ap2[7]("YttDtAeq",(0xa4),3)) .. (Ap2[7]("qAVV",(0xa4),3)))]=dXu;
StopTween(_G.Settings.Items[((Ap2[7]("XYXDXRDG",(0x72),2)) .. (Ap2[7]("XGAsfsee",(0x72),2)) .. (Ap2[7]("GAXAAXAR",(0x72),2)) .. (Ap2[7]("zVzzAbff",(0x72),2)) .. (Ap2[7]("ARAq",(0x72),2)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x6e7b) end
AutoWardenSwordToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("RXXeqtWYAYzcWqAVzcVXzbYt",(0x84),4)) .. (Ap2[7]("fAYbYXfffsffteGtfcDeDtGW",(0x84),4))),
Desc=((Ap2[7]("VYVcAfWezsYbzczeDtYczteefAAzsq",(0x5e),6))),
Value=_G.Settings.Items[((Ap2[7]("AWsftAtWeX",(0xd8),6)) .. (Ap2[7]("eXetszssse",(0xd8),6)) .. (Ap2[7]("eRsWeXfetV",(0xd8),6)) .. (Ap2[7]("sRcA",(0xd8),6)))],
Callback=function(_P57zi)
_G.Settings.Items[((Ap2[7]("zcbRVXVRYqzbzsqWzq",(0x36),4)) .. (Ap2[7]("VGVAYDzeVsqDqezc",(0x36),4)))]=_P57zi;
StopTween(_G.Settings.Items[((Ap2[7]("fDzXYRVDXDcVcseYtq",(0x65),3)) .. (Ap2[7]("cAAWGssAGqVYVfbb",(0x65),3)))]);
(getgenv()).SaveSetting();
end
});
AutoGetYamaToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("VWbeYRztVqDt",(0x97),6)) .. (Ap2[7]("bRzRYRXGqGDt",(0x97),6)) .. (Ap2[7]("ReWWWtWc",(0x97),6))),
Desc=((Ap2[7]("ARVzGbGVGRzsefzfzfbczVeRbz",(0xae),3)) .. (Ap2[7]("tfVzqWYtGcXAVebXqsqVXVzVGY",(0xae),3))),
Value=_G.Settings.Items[((Ap2[7]("efGqsAtXbXstsRtXWW",(0xfc),2)))],
Callback=function(IYy)
_G.Settings.Items[((Ap2[7]("XGDcfVYYDAfcAbWXes",(0x8c),3)))]=IYy;
StopTween(_G.Settings.Items[((Ap2[7]("tzWqWbRRqYqeVVVDVs",(0x17),5)))]);
(getgenv()).SaveSetting();
end
});
AutoGetYamaHopToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("WbYYXDbqYqAGVRAXAcqWfR",(0xa0),4)) .. (Ap2[7]("AsbAYXzbVfzzYWeqeWeDsG",(0xa0),4))),
Desc=((Ap2[7]("VfYeqRXDDA",(0x9c),6)) .. (Ap2[7]("AzzqzWfcqD",(0x9c),6)) .. (Ap2[7]("qAbXYzXfqe",(0x9c),6)) .. (Ap2[7]("qqYtqYVRDX",(0x9c),6)) .. (Ap2[7]("bVqGftXq",(0x9c),6))),
Value=_G.Settings.Items[((Ap2[7]("tqRARAzAVsGcDWWqzWfAVYfDYG",(0xce),3)))],
Callback=function(mYcd)
_G.Settings.Items[((Ap2[7]("DbGDtYWAsssYtGcDVDtbtqcDbz",(0xe8),2)))]=mYcd;
StopTween(_G.Settings.Items[((Ap2[7]("DWAbYYYbtXDbDcDYGfccseGDGt",(0x88),4)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xbb26) end
AutoGetTushitaToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("zesfVYRGVetGzX",(0x81),3)) .. (Ap2[7]("YzWbXfAXYYtece",(0x81),3)) .. (Ap2[7]("ebWbqRsWDc",(0x81),3))),
Value=_G.Settings.Items[((Ap2[7]("RGRftfbXDXzzcbXtbVYWbRVR",(0x31),3)))],
Callback=function(UPRB)
_G.Settings.Items[((Ap2[7]("AYqfqczfDsAtzbXfAfAsAAYc",(0x4f),4)))]=UPRB;
StopTween(_G.Settings.Items[((Ap2[7]("qDqVzzAAGAfXYYfcGGGcGsss",(0x4d),1)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][2])~=273819350 then error(0x7e96) end
AutoDragonTridentToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("GtzscGcVWWGARAsztV",(0xfc),3)) .. (Ap2[7]("bGqceVXAfDDWsYqbGV",(0xfc),3)) .. (Ap2[7]("GtzVDAGGccYbDYXA",(0xfc),3))),
Desc=((Ap2[7]("ftDAAsstGAYqsAtDDYsAWYGDccWWeb",(0xa7),2))),
Value=_G.Settings.Items[((Ap2[7]("tWWYWXRq",(0x19),5)) .. (Ap2[7]("qRtfWeRX",(0x19),5)) .. (Ap2[7]("RVRtRRqA",(0x19),5)) .. (Ap2[7]("cqWGRVRG",(0x19),5)) .. (Ap2[7]("RzRcWX",(0x19),5)))],
Callback=function(rGS3)
_G.Settings.Items[((Ap2[7]("VtRcRzWcXVqqbGVWVRVs",(0x15),4)) .. (Ap2[7]("RWzqbzWebDbqVYbqbV",(0x15),4)))]=rGS3;
StopTween(_G.Settings.Items[((Ap2[7]("WGcYRqRY",(0xfe),1)) .. (Ap2[7]("VDRfRtRb",(0xfe),1)) .. (Ap2[7]("cfttWDqV",(0xfe),1)) .. (Ap2[7]("RXcGWfRc",(0xfe),1)) .. (Ap2[7]("cAtcRq",(0xfe),1)))]);
(getgenv()).SaveSetting();
end
});
AutoDragonTridentToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("eAtefYsDcqDD",(0xcc),2)) .. (Ap2[7]("sYGYfYescsDD",(0xcc),2)) .. (Ap2[7]("RDRqcqWcWfqG",(0xcc),2)) .. (Ap2[7]("WRWfbW",(0xcc),2))),
Desc=((Ap2[7]("zADbfezVesfYXzGVGeAzGXtVYbeYeG",(0xd2),4))),
Value=_G.Settings.Items[((Ap2[7]("effDfRDDctseGXeYGfezsAsReqtA",(0xa0),4)))],
Callback=function(_mt7)
_G.Settings.Items[((Ap2[7]("RcRYWRWVbsWsVYbbzqYbqDqeqbYs",(0x90),2)))]=_mt7;
StopTween(_G.Settings.Items[((Ap2[7]("VWtfWVqDczGscAqcRAVqAGRVReqb",(0x7),3)))]);
(getgenv()).SaveSetting();
end
});
AutoSharkSawToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("fsYYteGDfRRD",(0x3b),6)) .. (Ap2[7]("YeGeteeADARD",(0x3b),6)) .. (Ap2[7]("RzXfAfXWAWXz",(0x3b),6)) .. (Ap2[7]("YAADXz",(0x3b),6))),
Desc=((Ap2[7]("GzeeRXDftDWctetfVGWetGzfWqRbXW",(0xd1),6))),
Value=_G.Settings.Items[((Ap2[7]("RscecDWYzRtDWbWXWbRXqtceRfbt",(0xb),5)))],
Callback=function(br1j)
_G.Settings.Items[((Ap2[7]("sDcAReqXcbcbWDWDVXXRbYbDbRXG",(0xb2),2)))]=br1j;
StopTween(_G.Settings.Items[((Ap2[7]("zXXVYYGbAtAtfXfXDbtefqDXDetA",(0x36),2)))]);
(getgenv()).SaveSetting();
end
});
if(((2717*1012+5)%46)>=0x2e)then end
AutoPoleToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("bXRYttzRceWAzXtqceqtRscs",(0x6a),5))),
Desc=((Ap2[7]("bqcXtzzzteeVWftefWRXRcYcAsYWWs",(0x16),3))),
Value=_G.Settings.Items[((Ap2[7]("YsbcGWDqqWsAeYcDsG",(0x9e),3)))],
Callback=function(noPd2)
_G.Settings.Items[((Ap2[7]("ceeseVssbWRXtetqcR",(0xd3),4)))]=noPd2;
StopTween(_G.Settings.Items[((Ap2[7]("zGXGAAzWVDYbfRDDAc",(0x1f),6)))]);
(getgenv()).SaveSetting();
end
});
if(((2387*1303+2)%59)==0x35)then end
AutoDarkDaggerToggle=pUAM.ItemsTab:Toggle({
Title=((Ap2[7]("VRDXYYqbDb",(0xbe),4)) .. (Ap2[7]("ARVqAADXzX",(0xbe),4)) .. (Ap2[7]("YtfXqsDGDA",(0xbe),4)) .. (Ap2[7]("VcYAfe",(0xbe),4))),
Desc=((Ap2[7]("WfGfDcGVYRqz",(0x8e),3)) .. (Ap2[7]("qAsXccczAWYz",(0x8e),3)) .. (Ap2[7]("DVRVbGGYsGGD",(0x8e),3)) .. (Ap2[7]("DfbDfs",(0x8e),3))),
Value=_G.Settings.Items[((Ap2[7]("XDqcDADzGcYq",(0xa),6)) .. (Ap2[7]("YAXVzYDeGeDq",(0xa),6)) .. (Ap2[7]("DDDXDWGD",(0xa),6)))],
Callback=function(tW8)
_G.Settings.Items[((Ap2[7]("VVRqWDWqAYzfVWbz",(0x1a),4)) .. (Ap2[7]("WfXfqDbbbWVXVsbz",(0x1a),4)))]=tW8;
StopTween(_G.Settings.Items[((Ap2[7]("cGbVqebb",(0x27),3)) .. (Ap2[7]("DDcbzGVR",(0x27),3)) .. (Ap2[7]("sGbqWfeq",(0x27),3)) .. (Ap2[7]("DDVbbsRq",(0x27),3)))]);
(getgenv()).SaveSetting();
end
});
if(((3436*2494+2)%14)==0x1)then end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Ap2[7]("bVXRXeXRstXz",(0x66),1)) .. (Ap2[7]("qVXVAcDGAbYR",(0x66),1)) .. (Ap2[7]("qWAtAsAs",(0x66),1)))]and World3 then
if(game:GetService(((Ap2[7]("zDeAARbeDAcVbseffz",(0xb5),3))))).Enemies:FindFirstChild(((Ap2[7]("YfYVDssG",(0xa1),1)) .. (Ap2[7]("ftYRGfGt",(0xa1),1)) .. (Ap2[7]("fXeDefGt",(0xa1),1)) .. (Ap2[7]("YDYAAseb",(0xa1),1)) .. (Ap2[7]("fqfeGR",(0xa1),1))))or
(game:GetService(((Ap2[7]("zYzWXDzbXXXzXzAcft",(0x69),2))))).Enemies:FindFirstChild(((Ap2[7]("fqDbDReXGWGWeReAss",(0xac),4))))then
for iI7,_x0CYE in pairs((game:GetService(((Ap2[7]("WfWtWtVebfVfzsqRAc",(0xe),1))))).Enemies:GetChildren())do
if _x0CYE.Name==(((Ap2[7]("ftDeDDGRGGGGeD",(0xa6),4)) .. (Ap2[7]("ftDqcDeGDbDqef",(0xa6),4)) .. (Ap2[7]("tRecDGDsGA",(0xa6),4)))or _x0CYE.Name==((Ap2[7]("YsfGffDcDDDDGfDReX",(0x95),4))))and _x0CYE.Humanoid.Health>(0x86-0x86)and
_x0CYE:IsA(((Ap2[7]("XfYDYbYXYq",(0x57),5))))and _x0CYE:FindFirstChild(((Ap2[7]("XAVcqezsqzzfzqXt",(0x45),4))))and _x0CYE:FindFirstChild(((Ap2[7]("bbXYXsfb",(0x6e),1)) .. (Ap2[7]("qRAtXffc",(0x6e),1)) .. (Ap2[7]("VeAtXGYc",(0x6e),1)) .. (Ap2[7]("VDAeAtYc",(0x6e),1))))then
repeat
(game:GetService(((Ap2[7]("sXeRsYDRsfeAeeeDeceY",(0x6d),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("cbReWXRRWsWYtDVAVWzfqWzeXeXtzz",(0x4b),6)))]);
_x0CYE.HumanoidRootPart.Size=Vector3.new((0x98-0x97),(0x1b9-0x1b8),(0x17e-0x17d));
TweenPlayer(_x0CYE.HumanoidRootPart.CFrame*Pos);
Attack();
until _G.Settings.Items[((Ap2[7]("AffRftYeeeXsYADz",(0x55),5)) .. (Ap2[7]("fcezXtYtYAYDYGDz",(0x55),5)))]==(((0x1-0x1)==0x2))or _x0CYE.Humanoid.Health<=(0x0-0x0);
end
end
else
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("ezeYeXebsfessWtAbRcttzcttqcDcR",(0xbe),4)))]);
TweenPlayer(CFrame.new(-(5344.822265625+0x1-0x1),(423.98541259766*1.0),-(2725.0930175781+0x0)));
end
end
end
end);
end);
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Ap2[7]("XsfefDGYAResGWGVDW",(0x5b),5)))]and World1 then
pcall(function()
if(game:GetService(((Ap2[7]("AAAtAzfsDfDDGDGRDW",(0x3),6))))).Enemies:FindFirstChild(((Ap2[7]("cVWAcYsDbzbWVfqezezYqs",(0x64),6))))then
for _ut8o,_KE1Fr in pairs((game:GetService(((Ap2[7]("szebeqsRssszcfcecc",(0xd2),4))))).Enemies:GetChildren())do
if _KE1Fr.Name==((Ap2[7]("AfYsXtqRDGDADcGbebetGV",(0xee),6)))then
if _KE1Fr:FindFirstChild(((Ap2[7]("btVeqGqVqczqXzqW",(0x54),6))))and _KE1Fr:FindFirstChild(((Ap2[7]("bYzYqcqX",(0x39),5)) .. (Ap2[7]("qDqtqVqG",(0x39),5)) .. (Ap2[7]("VtqtqWzG",(0x39),5)) .. (Ap2[7]("VRqezezG",(0x39),5))))and
_KE1Fr.Humanoid.Health>(0x14f-0x14f)then
repeat
(game:GetService(((Ap2[7]("XVWffcWqYDsWeYeszbzX",(0x2a),3))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("qzzcXfzVXRXGVsYDYqDefqDcGcGWGY",(0xf8),6)))]);
_KE1Fr.Humanoid.WalkSpeed=(0x33f-0x33f);
_KE1Fr.HumanoidRootPart.Size=Vector3.new(((1+0x25d)-0x25d),(0x28f-0x28e),(0x1a-0x19));
TweenPlayer(_KE1Fr.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Ap2[7]("AXAXADfRsAYcYWfAeb",(0x4b),2)))]or(not _KE1Fr.Parent)or _KE1Fr.Humanoid.Health<=(0x0-0x0);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("qfcVVeYAbWseeWtcefVbfsfAXWeGRb",(0x66),3)))]);
TweenPlayer(CFrame.new(-(7748.0185546875*1.0),(5606.80615234375+0x1-0x1),-(2305.898681640625+0x0)));
end
end);
end
end
end);
if(((1630*236+6)%31)>=0x1f)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Ap2[7]("qXzVAYDbXtXtYXYXfbseYqfXfesA",(0x46),2)))]and World1 then
pcall(function()
if(game:GetService(((Ap2[7]("VDVWqYzRXeXsAsAVXq",(0x40),6))))).Enemies:FindFirstChild(((Ap2[7]("VtbcVAAWqVqDVf",(0x28),4))))then
for ADk,CHEZM in pairs((game:GetService(((Ap2[7]("qYqWzDqbzXzzzzXcYt",(0x79),2))))).Enemies:GetChildren())do
if CHEZM.Name==((Ap2[7]("qebsbctczGbYVs",(0x25),5)))then
if CHEZM:FindFirstChild(((Ap2[7]("cWRcWtbXWbVAqYWq",(0x81),6))))and CHEZM:FindFirstChild(((Ap2[7]("AcDGWAGVfcsGDXXz",(0x74),3)) .. (Ap2[7]("AtzDGAWqetGGqARq",(0x74),3))))and
CHEZM.Humanoid.Health>(0x1e0-0x1e0)then
repeat
(game:GetService(((Ap2[7]("bRzqAXYYXAYGfbGDGfDe",(0x5a),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("cqcAtzcWRYceRRWXzcbsWqbsWVbfbc",(0xed),4)))]);
CHEZM.Humanoid.WalkSpeed=(0x0-0x0);
CHEZM.HumanoidRootPart.Size=Vector3.new(((1+0x2ca)-0x2ca),(0x82-0x81),((1+0x2a4)-0x2a4));
TweenPlayer(CHEZM.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Ap2[7]("bcWbWstVqAzAqczcqVbfAWYcffXt",(0x30),6)))]or(not CHEZM.Parent)or CHEZM.Humanoid.Health<=
(0x0-0x0);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("tfReVRbbzzzWqsAADtXbYWYXDDDtsD",(0x22),1)))]);
TweenPlayer(CFrame.new(-(690.33081054688+0x1-0x1),(15.09425163269+0x0),(1582.2380371094*1.0)));
end
end);
end
end
end);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x141b) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Ap2[7]("fGVRcADsWVWYzcAqWsDzYAYeWbeA",(0x8a),3)))]and World1 then
pcall(function()
if(game:GetService(((Ap2[7]("tRcAeDfRfzeGWcczDA",(0xcb),3))))).Enemies:FindFirstChild(((Ap2[7]("sDGDsbsGcVcstDRRRz",(0xbf),1))))then
for SDVm,Su4Q in pairs((game:GetService(((Ap2[7]("XVzRzbXtXGXVYAYDYs",(0x60),4))))).Enemies:GetChildren())do
if Su4Q.Name==((Ap2[7]("RVcGtActWbWqWcRsWe",(0x89),5)))then
if Su4Q:FindFirstChild(((Ap2[7]("eDGbDWDYDqsYsfsf",(0xe8),5))))and Su4Q:FindFirstChild(((Ap2[7]("zczAzcGADcVAztVf",(0xa8),3)) .. (Ap2[7]("ztDXAcWYAtzAGcsY",(0xa8),3))))and
Su4Q.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Ap2[7]("AcYXYzDGDRDefVeAsAGs",(0xf2),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("bXWfWAWVbDWtbbVYAWqcqXqcVzqGqW",(0xf),4)))]);
Su4Q.Humanoid.WalkSpeed=((0+0x303)-0x303);
Su4Q.HumanoidRootPart.Size=Vector3.new((0x108-0x107),((1+0x2a9)-0x2a9),((1+0x336)-0x336));
TweenPlayer(Su4Q.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Ap2[7]("VzqqqbzRWYbtzqqbzzqAqGAbXtAf",(0x2f),5)))]or(not Su4Q.Parent)or Su4Q.Humanoid.Health<=
((0+0x59)-0x59);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("AtGWGVDAsDsqctcDbftARbVVVzbVzW",(0xa7),1)))]);
TweenPlayer(CFrame.new(-(5023.38330078125*1.0),(28.65203285217285+0x1-0x1),(4332.3818359375+0x1-0x1)));
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Ap2[7]("YAYtYqftsDAGfb",(0xce),5)) .. (Ap2[7]("XAfRfGfcsDXGfb",(0xce),5)) .. (Ap2[7]("XcfcfzfcYX",(0xce),5)))]and World2 then
pcall(function()
if(game:GetService(((Ap2[7]("qAtcVAbtqXecbXActY",(0x8),3))))).Enemies:FindFirstChild(((Ap2[7]("zWqWzGzcDfAVXtXVXsAsXz",(0x4b),4))))then
for SsX,_M9Oz in pairs((game:GetService(((Ap2[7]("ReRzWtWXWDbfbfbVqb",(0xb5),2))))).Enemies:GetChildren())do
if _M9Oz.Name==((Ap2[7]("GecectcbVeWtcGttcRtYce",(0xfd),5)))then
if _M9Oz:FindFirstChild(((Ap2[7]("GtsteseeeReqcscz",(0x76),5))))and _M9Oz:FindFirstChild(((Ap2[7]("WsbbVVWc",(0x86),6)) .. (Ap2[7]("WRbtVsVz",(0x86),6)) .. (Ap2[7]("bRbqVsbf",(0x86),6)) .. (Ap2[7]("bRVAbcbA",(0x86),6))))and
_M9Oz.Humanoid.Health>((0+0x1eb)-0x1eb)then
repeat
(game:GetService(((Ap2[7]("VXWYWqVqVAbcbRVbqsqR",(0x1e),4))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("zqXtAYXbAcADqefffVGGDVGteteReA",(0xe9),6)))]);
_M9Oz.Humanoid.WalkSpeed=((0+0x2b0)-0x2b0);
_M9Oz.HumanoidRootPart.Size=Vector3.new((0x2fb-0x2fa),(0x41-0x40),(0x9-0x8));
TweenPlayer(_M9Oz.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Ap2[7]("AXeWYGqcGXGtAf",(0xf8),3)) .. (Ap2[7]("AXeRYGzcqAscAA",(0xf8),3)) .. (Ap2[7]("eXzcDADccA",(0xf8),3)))]or(not _M9Oz.Parent)or
_M9Oz.Humanoid.Health<=((0+0x2b8)-0x2b8);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("WbcfsseVVXqDcqqAqDzRzqtGAtWzbA",(0xb),3)))]);
TweenPlayer(CFrame.new(-(3914.830322265625+0x1-0x1),(123.29389190673828*1.0),-(11516.8642578125+0x1-0x1)));
end
end);
end
end
end);
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x7a6c) end
function CheckTorch()
local Mwm;
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xa290) end
if not(game:GetService(((Ap2[7]("DqeftVccceRtRRVVVD",(0xd9),1))))).Map.Turtle.QuestTorches.Torch1.Particles.Main.Enabled then
Mwm=((Ap2[7]("VG",(0x39),3)));
elseif not(game:GetService(((Ap2[7]("AWYYYcDADVDqGqeDGG",(0xf9),6))))).Map.Turtle.QuestTorches.Torch2.Particles.Main.Enabled then
Mwm=((Ap2[7]("AD",(0x42),4)));
elseif not(game:GetService(((Ap2[7]("YbAcAWYsYDYbDXDfDe",(0x7f),4))))).Map.Turtle.QuestTorches.Torch3.Particles.Main.Enabled then
Mwm=((Ap2[7]("cW",(0xca),4)));
elseif not(game:GetService(((Ap2[7]("DbeAsfczcDRRRbRfVe",(0xd7),1))))).Map.Turtle.QuestTorches.Torch4.Particles.Main.Enabled then
Mwm=((Ap2[7]("Gb",(0x4a),5)));
elseif not(game:GetService(((Ap2[7]("DeDzGtGXGDefefeVtb",(0x15),2))))).Map.Turtle.QuestTorches.Torch5.Particles.Main.Enabled then
Mwm=((Ap2[7]("tV",(0xbe),4)));
end
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x7c88) end
for gfAD0,kekRZ in next,(game:GetService(((Ap2[7]("GYGceXsttDtGcGcWtb",(0xc2),6))))).Map.Turtle.QuestTorches:GetChildren()do
if kekRZ:IsA(((Ap2[7]("sYGsGesXGWcztfcX",(0xb3),1))))and string.find(kekRZ.Name,Mwm)and(not kekRZ.Particles.Main.Enabled)then
return kekRZ;
end
end
end
if(((1872*3358+3)%76)==0xb)then end
function CheckNameBoss(lDb)
for _IWe95,Toxnt in next,game.ReplicatedStorage:GetChildren()do
if Toxnt:IsA(((Ap2[7]("cXWzRsVfbG",(0x15),1))))and(typeof(lDb)==((Ap2[7]("GtsqsXeccV",(0xc6),1)))and table.find(lDb,Toxnt.Name)or Toxnt.Name==lDb)and
Toxnt:FindFirstChild(((Ap2[7]("RbcDWfWRWeWRWWRW",(0xc),5))))and Toxnt.Humanoid.Health>(0x0-0x0)then
return Toxnt;
end
end
for XPl6,uPTj in next,game.Workspace.Enemies:GetChildren()do
if uPTj:IsA(((Ap2[7]("bsfAtWbGDV",(0x66),3))))and(typeof(lDb)==((Ap2[7]("WeVqVqVGVf",(0x9d),5)))and table.find(lDb,uPTj.Name)or uPTj.Name==lDb)and
uPTj:FindFirstChild(((Ap2[7]("VRVbVVqGzczDzfYs",(0x89),2))))and uPTj.Humanoid.Health>(0x267-0x267)then
return uPTj;
end
end
end
if(((853*633+4)%85)==0x40)then end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Items[((Ap2[7]("tqWsbAbsWWVRzDXsXzfffcYA",(0x23),1)))]and World3 then
pcall(function()
if not(game:GetService(((Ap2[7]("tAWbRYReWcWsRGRYVW",(0x13),5))))).Map.Turtle:FindFirstChild(((Ap2[7]("YeARAzXAXzAsXAARfWYffA",(0xc5),5))))then
if CheckNameBoss(((Ap2[7]("XRGeDYstszeDVtWX",(0xac),1)) .. (Ap2[7]("XRDzXYfzYXfGbtVW",(0xac),1)) .. (Ap2[7]("AWAcssGVsVsetWWe",(0xac),1))))then
local _HSXCH=CheckNameBoss(((Ap2[7]("csAAeWDGAV",(0x26),3)) .. (Ap2[7]("YeRfftWAbz",(0x26),3)) .. (Ap2[7]("DYeDRqWAfW",(0x26),3)) .. (Ap2[7]("eGVYtzeeVR",(0x26),3)) .. (Ap2[7]("WYWRtDYz",(0x26),3))));
repeat
task.wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("cDcqRtRYRzRRsbbcVfqWqfqqzqXXzs",(0x53),6)))]);
_HSXCH.Humanoid.WalkSpeed=(0x18d-0x18d);
_HSXCH.HumanoidRootPart.Size=Vector3.new((0x16d-0x16c),(0x383-0x382),(0x11-0x10));
TweenPlayer(_HSXCH.HumanoidRootPart.CFrame*Pos);
Attack();
until not _HSXCH or(not _HSXCH.Parent)or _HSXCH.Humanoid.Health==(0x27b-0x27b);
end
elseif CheckNameBoss(((Ap2[7]("sWcGczWVWbReVzVbbXWDVf",(0xe9),1)) .. (Ap2[7]("sWtctRbYcfRsbcbftAbzbW",(0xe9),1)) .. (Ap2[7]("szVYbzVsqGzttWzftAbzVG",(0xe9),1)) .. (Ap2[7]("etcGtWbYcsRsbtVVzb",(0xe9),1))))then
if not game.Players.LocalPlayer.Character:FindFirstChild(((Ap2[7]("XtADXbAeftsfYAfGfces",(0x49),2))))and
(not game.Players.LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("RXtRtqRezbtVWcRAWfRG",(0xa),5)))))then
TweenPlayer((game:GetService(((Ap2[7]("XszDzeXYzzXsAWAqYA",(0x5a),4))))).Map.Waterfall.SecretRoom.Room.Door.Door.Hitbox.CFrame);
else
EquipWeapon(((Ap2[7]("RetqWtWqcRzcbzqAqGAA",(0x4),1))));
if CheckTorch()then
TweenPlayer((CheckTorch()).CFrame);
end
end
else
_J5e:Notify({
Title=((Ap2[7]("VYzeqYzRzeqDqcqezXqtAAAG",(0x30),5))),
Content=((Ap2[7]("GzeGscGGbeWVWX",(0x6a),3)) .. (Ap2[7]("AWbDAWWfbffVWY",(0x6a),3)) .. (Ap2[7]("XWYXVsYbRX",(0x6a),3))),
Icon=((Ap2[7]("fzDAfzDD",(0x9d),4))),
Duration=(0x33f-0x33a)
});
task.wait((0x2*0x1+0x1));
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((Ap2[7]("VRqYAXfzXGXXAfYYeYARAbYYGV",(0x5a),2)))]and World3 then
pcall(function()
if(game:GetService(((Ap2[7]("DYGAGVeRetGq",(0xeb),6)) .. (Ap2[7]("GffWGGGzsseV",(0xeb),6)) .. (Ap2[7]("DVGtGWsGsW",(0xeb),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XWYVGVGfszDGsGcVcYWbWq",(0xa4),1))),((Ap2[7]("AtfsYVGtDqGbDGDX",(0x5a),5))))<(0x6*0x2+0x12)then
if _G.Settings.Items[((Ap2[7]("GVsRsecRbttYRzRbVG",(0xd6),1)))]then
if not(game:GetService(((Ap2[7]("AfYqDbGXDWDGGfDbDc",(0xdc),5))))).Enemies:FindFirstChild(((Ap2[7]("eAeseeeqszef",(0xd8),6))))or
(not(game:GetService(((Ap2[7]("ccRqbebbqczVqAAXXf",(0x24),1))))).Enemies:FindFirstChild(((Ap2[7]("qWXAzbXzXWAtXX",(0x3b),6)))))or
(not(game:GetService(((Ap2[7]("tqRfbVVcVeqtqRAVAD",(0x19),1))))).Enemies:FindFirstChild(((Ap2[7]("WcRAWeWbWD",(0xa),4)))))then
Hop();
end
end
end
end);
end
end
end);
if(((473*3545+4)%22)==0xd)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Ap2[7]("RYWAXbGttYbGRAbqGt",(0xb3),3)))]and World3 then
if(game:GetService(((Ap2[7]("XbXzYAfW",(0x6b),2)) .. (Ap2[7]("XDAqYfYD",(0x6b),2)) .. (Ap2[7]("XDYbYYYt",(0x6b),2)) .. (Ap2[7]("AAAqADAq",(0x6b),2)) .. (Ap2[7]("Yt",(0x6b),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("bqRbWDRqbYqDWbbtbsVWVf",(0xf),4))),((Ap2[7]("fAftDVDsGcGtGbtG",(0x23),2))))>=(0x19*0x1+0x5)then
repeat
wait((0.1+0x0));
fireclickdetector((game:GetService(((Ap2[7]("eRsAstcXcbcVRVWfRD",(0xaa),6))))).Map.Waterfall.SealedKatana.Handle.ClickDetector);
until(game:GetService(((Ap2[7]("RGtqcqtWRDcbRX",(0xf1),4))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("WYRzRtWc",(0x7),4))))or
(not _G.Settings.Items[((Ap2[7]("szDqDbGRAYseDVDDDs",(0xdf),5)))]);
elseif string.find(QuestTitle,((Ap2[7]("DzGceRsYsAcV",(0x17),2))))or string.find(QuestTitle,((Ap2[7]("GseVetsWsstDeb",(0xcf),6))))or
string.find(QuestTitle,((Ap2[7]("RWtccRcDcb",(0x7f),5))))then
if(game:GetService(((Ap2[7]("AzGDGbDRessscWtqtG",(0xaa),1))))).Enemies:FindFirstChild(((Ap2[7]("qRbYbcbsbqzX",(0xa7),5))))or
(game:GetService(((Ap2[7]("fVDDDWefezsXtXtess",(0xd7),6))))).Enemies:FindFirstChild(((Ap2[7]("RttbcGtVcbcfRG",(0xe8),4))))or
(game:GetService(((Ap2[7]("VDAcAWfsfbfYGDDWsq",(0x6f),1))))).Enemies:FindFirstChild(((Ap2[7]("GWDfGtGqGe",(0xac),4))))then
for NHrNS,WorpW in pairs((game:GetService(((Ap2[7]("XGYXfqYYfGffYAGqGz",(0xd5),5))))).Enemies:GetChildren())do
if WorpW.Name==((Ap2[7]("YcXcAeARAGAs",(0x69),4)))or WorpW.Name==((Ap2[7]("VXzDqzqGqbzsqs",(0x34),5)))or WorpW.Name==((Ap2[7]("AqXeAWYAAc",(0x6f),4)))then
if WorpW:FindFirstChild(((Ap2[7]("YYAYXcXXfXfDfAfA",(0xc9),5))))and WorpW:FindFirstChild(((Ap2[7]("XfVWqtzc",(0x47),4)) .. (Ap2[7]("VVqAqbze",(0x47),4)) .. (Ap2[7]("zcqAqeqe",(0x47),4)) .. (Ap2[7]("zWqzqfqe",(0x47),4))))and
WorpW.Humanoid.Health>(0x308-0x308)then
repeat
(game:GetService(((Ap2[7]("WtcYtRWYWWRcRqWbWARR",(0x89),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("AfGtGeGYGsDGDWDzXtsYDssqebsest",(0xde),5)))]);
WorpW.Humanoid.WalkSpeed=(0x268-0x268);
WorpW.HumanoidRootPart.Size=Vector3.new((0x29-0x28),(0x1c1-0x1c0),(0x179-0x178));
TweenPlayer(WorpW.HumanoidRootPart.CFrame*Pos);
Attack();
until _G.Settings.Farm[((Ap2[7]("cXRAsqbbDtbVeWDRAR",(0xf1),3)))]==(((1+1)==0x1))or WorpW.Humanoid.Health<=(0x0-0x0)or(not WorpW.Parent);
end
end
end
end
else
(game:GetService(((Ap2[7]("VXVVVWVA",(0x78),6)) .. (Ap2[7]("VtbqVcqt",(0x78),6)) .. (Ap2[7]("VtbXVRqD",(0x78),6)) .. (Ap2[7]("bWbqqtqq",(0x78),6)) .. (Ap2[7]("qD",(0x78),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("fWAcYAAWYzGAYcfGfDDtDX",(0x7c),4))));
end
end
end
end);
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x1ba5) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[((Ap2[7]("WefGcGWeqD",(0xf),3)) .. (Ap2[7]("qYtGzGzstG",(0xf),3)) .. (Ap2[7]("DYWDqsqfAe",(0xf),3)) .. (Ap2[7]("RsVs",(0xf),3)))]and World1 then
pcall(function()
if(game:GetService(((Ap2[7]("DVGeGzGsGWeReRsDcf",(0xe),2))))).Enemies:FindFirstChild(((Ap2[7]("tAVVbAzqqtRAYfXeYtYcYGGV",(0x30),1))))then
for _UF8,Qmuz in pairs((game:GetService(((Ap2[7]("DeeWtGtARqRXRYVGbb",(0xe1),1))))).Enemies:GetChildren())do
if Qmuz.Name==((Ap2[7]("esDsDWGDGtRfsAebeXsfsssf",(0xa6),4)))then
if Qmuz:FindFirstChild(((Ap2[7]("XWDfDDsVeAeVcbtb",(0xaf),1))))and Qmuz:FindFirstChild(((Ap2[7]("bszsAtXc",(0x63),1)) .. (Ap2[7]("qAqVAbXb",(0x63),1)) .. (Ap2[7]("VVqVARAb",(0x63),1)) .. (Ap2[7]("VzqfXsAb",(0x63),1))))and
Qmuz.Humanoid.Health>(0x220-0x220)then
repeat
(game:GetService(((Ap2[7]("WbbGbebXbWVzztqDqDXq",(0x98),2))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("GbeesXeRsssYDDcAcWWfRWWebebtWz",(0x8b),6)))]);
Qmuz.Humanoid.WalkSpeed=(0x1f2-0x1f2);
Qmuz.HumanoidRootPart.Size=Vector3.new((0x298-0x297),(0x28f-0x28e),((1+0x37a)-0x37a));
TweenPlayer(Qmuz.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[((Ap2[7]("RzcqcbtRbYtt",(0x7),5)) .. (Ap2[7]("tzcctbtXtbzz",(0x7),5)) .. (Ap2[7]("WVcbtscste",(0x7),5)))]or(not Qmuz.Parent)or Qmuz.Humanoid.Health<=
(0xd2-0xd2);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("zzbbbRbebfqczzzfWDbeqWqRztqRqb",(0xa8),5)))]);
TweenPlayer(CFrame.new((5186.14697265625+0x1-0x1),(24.86684226989746+0x0),(832.1885375976562*1.0)));
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[((Ap2[7]("ARYtfYXs",(0x31),6)) .. (Ap2[7]("AsAGXGqe",(0x31),6)) .. (Ap2[7]("bWYWYbfY",(0x31),6)) .. (Ap2[7]("AzYVYXAc",(0x31),6)) .. (Ap2[7]("YYYq",(0x31),6)))]then
pcall(function()
if(game:GetService(((Ap2[7]("sYGzeAeVeRsYtetctb",(0xc5),4))))).Enemies:FindFirstChild(((Ap2[7]("AfGYDzGWADefDWDRGtDXGX",(0x5e),5))))then
for tSjp8,_UK0 in pairs((game:GetService(((Ap2[7]("DsGXGcGAGGeDeDeqtV",(0x14),2))))).Enemies:GetChildren())do
if string.find(_UK0.Name,((Ap2[7]("DRGqGRsXsftVbetAsztbRz",(0xf6),2))))then
repeat
(game:GetService(((Ap2[7]("eVXfWcDqXDDWYYzsGbYX",(0xfa),3))))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("fVDsGADWGtGfYGsYsbcDtbcsRsRcRX",(0xaa),6)))]);
AutoHaki();
_UK0.HumanoidRootPart.Size=Vector3.new((0x1b-0x1a),((1+0x288)-0x288),(0xf8-0xf7));
TweenPlayer(_UK0.HumanoidRootPart.CFrame*Pos);
Attack();
_UK0.HumanoidRootPart.Transparency=(0xf6-0xf5);
until _UK0.Humanoid.Health<=(0x121-0x121)or _G.Settings.Items[((Ap2[7]("DctqcRtqzDtz",(0xea),1)) .. (Ap2[7]("eccstYtqRfqs",(0xea),1)) .. (Ap2[7]("GWctcscGWbRY",(0xea),1)))]==(((1+1)==0x1));
end
end
elseif(game:GetService(((Ap2[7]("bbzXqGAtsVtAYe",(0xdc),3))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("VzXXXGbeXRVVbfDeteettVfqWfVe",(0xad),3))))or
(game:GetService(((Ap2[7]("tqqDcWDXzsYVzX",(0xa),3))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("AbYGYAfAYRfAeecYDYGAGWeYsDcD",(0x1c),2))))then
repeat
TweenPlayer(CFrame.new(-(8932.322265625+0x1-0x1),(146.83154296875+0x0),(6062.55078125+0x1-0x1)));
wait();
until((CFrame.new((-(8932.322265625+0x0)),(146.83154296875+0x0),(6062.55078125+0x1-0x1))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((8+0x2f2)-0x2f2);
EquipWeapon(((Ap2[7]("qtzbzezWzWqeRqbqzWzeqsAAAzAb",(0x2e),5))));
elseif(game:GetService(((Ap2[7]("tzXtVfXVYsqAcRDGRb",(0x76),3)) .. (Ap2[7]("AcWfYVceVAVRYebz",(0x76),3))))):FindFirstChild(((Ap2[7]("zYVWVRqtfcXbzqXszVXVXG",(0x41),4))))then
TweenPlayer(((game:GetService(((Ap2[7]("GYcttRcWcVcYtzcztV",(0x7e),5)) .. (Ap2[7]("eDRqtqcttecXtctq",(0x7e),5))))):FindFirstChild(((Ap2[7]("VAAXXcAGGeYAAGXbARXYAe",(0xbd),5))))).HumanoidRootPart
.CFrame*CFrame.new((0xef-0xed),(0xc8-0xb4),(0x2f-0x2d)));
end
end);
end
end
end);
if(((2253*2918+2)%89)==0x55)then end
StatsSection=pUAM.StatsTab:Section({
Title=((Ap2[7]("RDbesbWXqqcX",(0x81),2))),
TextXAlignment=((Ap2[7]("zfVzqfVR",(0x3b),4)))
});
StatsPointParagraph=pUAM.StatsTab:Paragraph({
Title=((Ap2[7]("eRsztGYWGVDD",(0xc5),3))),
Desc=((Ap2[7]("AY",(0xee),3)))
});
if Ap2[6](Ap2[10][2])~=273819350 then error(0xcad6) end
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
StatsPointParagraph:SetDesc(tostring((game:GetService(((Ap2[7]("YAtYeYGDDDYssG",(0x8f),3))))).LocalPlayer.Data.Points.Value));
end);
end
end);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x7db1) end
AutoAddMeleeStats=pUAM.StatsTab:Toggle({
Title=((Ap2[7]("tXqebtcYzYVcRAXAzX",(0x64),4)) .. (Ap2[7]("tAqWWccAzAbqRXVtzW",(0x64),4))),
Value=_G.Settings.Stats[((Ap2[7]("WDebeqsDRz",(0x8),2)) .. (Ap2[7]("tsWWsqtGRz",(0x8),2)) .. (Ap2[7]("WDsesVsVtW",(0x8),2)) .. (Ap2[7]("eAestAsGcV",(0x8),2)))],
Callback=function(PooDp)
_G.Settings.Stats[((Ap2[7]("DDGYGbfA",(0x7),6)) .. (Ap2[7]("fcDYYtAX",(0x7),6)) .. (Ap2[7]("DADffDAX",(0x7),6)) .. (Ap2[7]("YtzqDbGG",(0x7),6)) .. (Ap2[7]("DtGYDteD",(0x7),6)))]=PooDp;
end
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x332f) end
AutoAddDefenseStats=pUAM.StatsTab:Toggle({
Title=((Ap2[7]("fbDXAXDtYR",(0x1e),1)) .. (Ap2[7]("sbYYfXXVDs",(0x1e),1)) .. (Ap2[7]("GesqGVfcfz",(0x1e),1)) .. (Ap2[7]("fAGeXs",(0x1e),1))),
Value=_G.Settings.Stats[((Ap2[7]("teGsGVesWWcztAtebzWXcD",(0xc3),4)) .. (Ap2[7]("eAesefefsebXcYsetqtXte",(0xc3),4)))],
Callback=function(xnHe)
_G.Settings.Stats[((Ap2[7]("eYefsVcfbzRfWARb",(0xcf),1)) .. (Ap2[7]("XfGYebcRtRtbReRV",(0xcf),1)) .. (Ap2[7]("XfDGsVcVcWcA",(0xcf),1)))]=xnHe;
end
});
AutoAddSwordStats=pUAM.StatsTab:Toggle({
Title=((Ap2[7]("AYsXGqADeDDfXVezDYftGqeXffGRDA",(0x81),5))),
Value=_G.Settings.Stats[((Ap2[7]("RzcqcbtRbYcqWtWVzetX",(0x7),5)) .. (Ap2[7]("cctDcRtAbYtbRtWtRYRX",(0x7),5)))],
Callback=function(fIl)
_G.Settings.Stats[((Ap2[7]("VDXqVAVtXYYRqYqDqRYG",(0x92),2)) .. (Ap2[7]("WDWRVDbtzXYRqVqezXqz",(0x92),2)))]=fIl;
end
});
if(((3364*2595+2)%54)==0x10)then end
AutoAddGunStats=pUAM.StatsTab:Toggle({
Title=((Ap2[7]("RbWXtXztcRRWAfefsbYtDXXbDqXGYD",(0xae),1))),
Value=_G.Settings.Stats[((Ap2[7]("DAecYAYfYceD",(0x53),2)) .. (Ap2[7]("ADADDcssfRDA",(0x53),2)) .. (Ap2[7]("XzAGYzYfDWtG",(0x53),2)))],
Callback=function(MmOD)
_G.Settings.Stats[((Ap2[7]("eWfVXcztYtYW",(0xc0),3)) .. (Ap2[7]("ccettWWVfcsc",(0xc0),3)) .. (Ap2[7]("DtstqcztDRfV",(0xc0),3)))]=MmOD;
end
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x6978) end
AutoAddDevilFruitStats=pUAM.StatsTab:Toggle({
Title=((Ap2[7]("ztGbYRAXsR",(0x65),6)) .. (Ap2[7]("GGAsXReqfR",(0x65),6)) .. (Ap2[7]("XRAGeeDYAD",(0x65),6)) .. (Ap2[7]("Aqfsss",(0x65),6))),
Value=_G.Settings.Stats[((Ap2[7]("WVtqcDcqzYVe",(0xfa),4)) .. (Ap2[7]("cRczqtbcRVRA",(0xfa),4)) .. (Ap2[7]("cGcsqtbsRXRY",(0xfa),4)) .. (Ap2[7]("cGtzqtWRcqWe",(0xfa),4)) .. (Ap2[7]("tRcX",(0xfa),4)))],
Callback=function(_c9HiE)
_G.Settings.Stats[((Ap2[7]("qDWGWWbGAczVVzqDYV",(0x21),4)) .. (Ap2[7]("qAbGWcbWbVAqzVVeVt",(0x21),4)) .. (Ap2[7]("WbWeXzqAbGVVbzVG",(0x21),4)))]=_c9HiE;
end
});
PointStats=(0x18-0x17);
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x6bd6) end
StatsPointToAddSlider=pUAM.StatsTab:Slider({
Title=((Ap2[7]("VfWfcsbVWVcG",(0xe4),5))),
Step=((1+0x126)-0x126),
Value={
Min=(0x327-0x326),
Max=(0xa28-0x9c4),
Default=PointStats
},
Callback=function(mfl)
PointStats=mfl;
end
});
spawn(function()
while wait((0.2*1.0))do
if game.Players.localPlayer.Data.Points.Value>=PointStats then
if _G.Settings.Stats[((Ap2[7]("DcARYXYR",(0x86),4)) .. (Ap2[7]("eRDqfXfG",(0x86),4)) .. (Ap2[7]("eRDYYzYV",(0x86),4)) .. (Ap2[7]("YGYRsDDe",(0x86),4)) .. (Ap2[7]("AeYqYXYe",(0x86),4)))]then
local rIQ={
[(0x98-0x97)]=((Ap2[7]("qtAzVGsWVYesYVRA",(0x4a),3))),
[(0x19c-0x19a)]=((Ap2[7]("sbecessfst",(0xc5),4))),
[(0x6c-0x69)]=PointStats
};
(game:GetService(((Ap2[7]("fzXGYfYRGXDzsqeeeX",(0x85),1)) .. (Ap2[7]("XcffYsYcDWDVstss",(0x85),1))))).Remotes.CommF_:InvokeServer(unpack(rIQ));
end
if _G.Settings.Stats[((Ap2[7]("DcXAXfXcDD",(0x73),2)) .. (Ap2[7]("YGGXAfARDD",(0x73),2)) .. (Ap2[7]("zeXYAYAtYX",(0x73),2)) .. (Ap2[7]("XtzbYDGqYX",(0x73),2)) .. (Ap2[7]("XWAA",(0x73),2)))]then
local Z1dK={
[(0x2a5-0x2a4)]=((Ap2[7]("RzWbbtbcqzqYqcAf",(0xa4),2))),
[((2+0x46)-0x46)]=((Ap2[7]("sftRtqtqctRXtt",(0xb3),6))),
[(0x2*0x1+0x1)]=PointStats
};
(game:GetService(((Ap2[7]("cVRsbGbDzYqVqXXXXY",(0x23),1)) .. (Ap2[7]("RWcAbAbsqcqzqeAA",(0x23),1))))).Remotes.CommF_:InvokeServer(unpack(Z1dK));
end
if _G.Settings.Stats[((Ap2[7]("tXGAGseAWG",(0xbd),4)) .. (Ap2[7]("tXeYesWXtY",(0xbd),4)) .. (Ap2[7]("DRGsGcebWG",(0xbd),4)) .. (Ap2[7]("eqGYeRGbeY",(0xbd),4)))]then
local aJA={
[(0x63-0x62)]=((Ap2[7]("AeYqGceXDbszestt",(0x9b),1))),
[(0xe-0xc)]=((Ap2[7]("AczRXsXcAb",(0x68),4))),
[((3+0xef)-0xef)]=PointStats
};
(game:GetService(((Ap2[7]("zqbbVebzbc",(0x28),5)) .. (Ap2[7]("bzbtVYbebD",(0x28),5)) .. (Ap2[7]("zzVVbcVAbA",(0x28),5)) .. (Ap2[7]("bWbb",(0x28),5))))).Remotes.CommF_:InvokeServer(unpack(aJA));
end
if _G.Settings.Stats[((Ap2[7]("qfqGqWYe",(0x91),2)) .. (Ap2[7]("qqzGAzDs",(0x91),2)) .. (Ap2[7]("qDqDAcDs",(0x91),2)) .. (Ap2[7]("zAqGXVDs",(0x91),2)) .. (Ap2[7]("qVzf",(0x91),2)))]then
local hFel={
[(0x221-0x220)]=((Ap2[7]("VtqGzAzYAtXWAYfb",(0x7b),2))),
[(0x2*0x1+0x0)]=((Ap2[7]("VeYYbq",(0x45),3))),
[((3+0x322)-0x322)]=PointStats
};
(game:GetService(((Ap2[7]("zfqGVzqt",(0x41),4)) .. (Ap2[7]("VbqsqqqX",(0x41),4)) .. (Ap2[7]("qXqezbqX",(0x41),4)) .. (Ap2[7]("VeVtqqqV",(0x41),4)) .. (Ap2[7]("qX",(0x41),4))))).Remotes.CommF_:InvokeServer(unpack(hFel));
end
if _G.Settings.Stats[((Ap2[7]("AzqYqcAffWzfzGzWfe",(0x81),2)) .. (Ap2[7]("bRVDXsfDqzzczfXWff",(0x81),2)) .. (Ap2[7]("VfVczfqsXzDczbXq",(0x81),2)))]then
local _qwOko={
[(0xf-0xe)]=((Ap2[7]("tXtttfDReeDbzsDb",(0xa7),3))),
[((2+0x2a5)-0x2a5)]=((Ap2[7]("RYtetVWYWDzscYRfWWRYWb",(0xb),5))),
[(0x6f-0x6c)]=PointStats
};
(game:GetService(((Ap2[7]("GRDbDeDzGseY",(0xa8),4)) .. (Ap2[7]("DWfVGAGseVGA",(0xa8),4)) .. (Ap2[7]("fVfzGGGDGW",(0xa8),4))))).Remotes.CommF_:InvokeServer(unpack(_qwOko));
end
end
end
end);
RaidSection=pUAM.RaidTab:Section({
Title=((Ap2[7]("DsAbtfGDGYRA",(0x3e),6))),
TextXAlignment=((Ap2[7]("bbWtWbWf",(0x14),4)))
});
TimeRaidParagraph=pUAM.RaidTab:Paragraph({
Title=((Ap2[7]("AXGsGzXReWGYXXsDGefDDVef",(0x82),5))),
Desc=((Ap2[7]("tecDqz",(0x2a),1)))
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x7d0d) end
IslandRaidParagraph=pUAM.RaidTab:Paragraph({
Title=((Ap2[7]("XDfbGtAfDbDf",(0xe5),4))),
Desc=((Ap2[7]("zGtAqX",(0x37),1)))
});
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if(game:GetService(((Ap2[7]("cYVfVVbXVfbAbf",(0x1d),5))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==((1<2))then
TimeRaidParagraph:SetDesc((game:GetService(((Ap2[7]("VDAWXWYDfGfADG",(0x6e),1))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer
.Text);
else
TimeRaidParagraph:SetDesc(((Ap2[7]("bYRVseqYRVtWzYbXRXXfqeWf",(0x5e),2))));
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if game.Workspace.Map.RaidMap:FindFirstChild(((Ap2[7]("bVXGAtADYtftAsfWDcDRDD",(0x5),6))))then
IslandRaidParagraph:SetDesc(((Ap2[7]("bbecbbAtcAYYDbeV",(0xcc),3))));
elseif game.Workspace.Map.RaidMap:FindFirstChild(((Ap2[7]("YtAeAVAGYsAtXDXDXbfWet",(0xc1),5))))then
IslandRaidParagraph:SetDesc(((Ap2[7]("XDfbGtAfDbDfqsVt",(0xe5),4))));
elseif game.Workspace.Map.RaidMap:FindFirstChild(((Ap2[7]("zbVYbzqfVzVzAXzbzqXVYf",(0x83),2))))then
IslandRaidParagraph:SetDesc(((Ap2[7]("sXtRzYXsVRYWAWqz",(0x24),2))));
elseif game.Workspace.Map.RaidMap:FindFirstChild(((Ap2[7]("XefXYsYzXAfeYqGqGYGVXD",(0x54),5))))then
IslandRaidParagraph:SetDesc(((Ap2[7]("GeezVsqbWzAXXXVD",(0x3f),2))));
elseif game.Workspace.Map.RaidMap:FindFirstChild(((Ap2[7]("AqGReVecsVtVebcXcqczcc",(0xb0),6))))then
IslandRaidParagraph:SetDesc(((Ap2[7]("zDbtGetWYVqzAYDY",(0xe3),3))));
else
IslandRaidParagraph:SetDesc(((Ap2[7]("fRDGsbfeebDVYzGseW",(0x10),5))));
end
end
end);
end);
if(((304*1200+2)%20)==0x5)then end
function NextRaidIsland()
local _Fgu=CFrame.new((0x243-0x243),(0x17c-0x159),(0x0-0x0));
if(game:GetService(((Ap2[7]("VAWRbRWsVXbtbb",(0x1d),4))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==(((2-1)==0x1))then
if(game:GetService(((Ap2[7]("bDqAXReecAGVAstfbz",(0x45),3)))))._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("zRAeVcVeqRqeqeAs",(0x98),2))))then
TweenPlayer(((game:GetService(((Ap2[7]("bqWAeXeYefzGAGVseG",(0xef),3)))))._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("ARzGXAAAXcAteAGA",(0x5f),4))))).CFrame*
_Fgu);
elseif(game:GetService(((Ap2[7]("efGqGbDXGWGGDfsbsc",(0xe4),5)))))._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("AczDXXAXXtAseXGA",(0x5e),4))))then
TweenPlayer(((game:GetService(((Ap2[7]("cVReRzRsRWWRWRbDqf",(0xbe),2)))))._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("cDAqYsDXzVzeDYYq",(0x45),3))))).CFrame*
_Fgu);
elseif(game:GetService(((Ap2[7]("tbcGcqcecRRcRcWfVY",(0xcf),2)))))._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("DDqRAzYbYVeRYRAR",(0x71),3))))then
TweenPlayer(((game:GetService(((Ap2[7]("sstXtctAtGcDcDcqWV",(0xe4),2)))))._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("RscVqRzVzcXVAVzb",(0x44),6))))).CFrame*
_Fgu);
elseif(game:GetService(((Ap2[7]("tYtWcDtbcXczczRcbt",(0xd9),2)))))._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("sRGGeAsAecstbAWD",(0xbf),4))))then
TweenPlayer(((game:GetService(((Ap2[7]("bsqYztqbzszAAzAtAV",(0xb6),5)))))._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("sftbDzDbeXGbGbtV",(0x22),2))))).CFrame*
_Fgu);
elseif(game:GetService(((Ap2[7]("YVAtXeARAVAWXcXeXs",(0xc1),5)))))._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("zGVbbqzDqeAzDqGX",(0x36),1))))then
TweenPlayer(((game:GetService(((Ap2[7]("VqAfAVXcYeftGRDVDD",(0x69),1)))))._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("YAfczbzcXVXcXcfR",(0x75),2))))).CFrame*
_Fgu);
end
end
end
if(((1404*1947+1)%79)==0x4c)then end
function CheckMonRaids()
for Vfzp,_YIau5 in pairs((game:GetService(((Ap2[7]("GRDsDcGGGYGReqsAsD",(0xad),4))))).Enemies:GetChildren())do
if(_YIau5.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x48b-0x35f)then
return(((0x1+0x0)==0x1));
else
if Ap2[6](Ap2[10][2])~=273819350 then error(0xcf21) end
return(((1+1)==0x1));
end
end
end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Raid[((Ap2[7]("czVcVfAqWfVAVRDDcV",(0x76),3)))]and(World2 or World3)then
if(game:GetService(((Ap2[7]("GDGbsXeftYsqRA",(0x7),2))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==(((2-1)==0x1))then
if CheckMonRaids()then
for CXOuU,_sowBP in pairs((game:GetService(((Ap2[7]("eYGAtbbRfstGDAezWc",(0x33),3))))).Enemies:GetChildren())do
if _sowBP:FindFirstChild(((Ap2[7]("XcffXVWsWAYWXDYV",(0x56),3))))and _sowBP:FindFirstChild(((Ap2[7]("AYYYfcfX",(0x51),5)) .. (Ap2[7]("fDftfVfG",(0x51),5)) .. (Ap2[7]("XtftfWYG",(0x51),5)) .. (Ap2[7]("XRfeYeYG",(0x51),5))))and
_sowBP.Humanoid.Health>(0xe4-0xe4)then
if(_sowBP.HumanoidRootPart.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x3*0xa6+0x2)then
pcall(function()
repeat
wait();
Attack();
EquipWeapon(_G.Settings.Main[((Ap2[7]("VzqbqRqeqfXcAzAfGDYeXWXRAtXRXb",(0x38),5)))]);
TweenPlayer(_sowBP.HumanoidRootPart.CFrame*Pos);
AutoHaki();
_sowBP.Humanoid.WalkSpeed=(0x176-0x176);
_sowBP.HumanoidRootPart.Size=Vector3.new((0x17-0x16),(0xa1-0xa0),(0x2be-0x2bd));
until not _G.Settings.Raid[((Ap2[7]("eVGbGYDbXXDzsWsqsX",(0x68),5)))]or(not _sowBP.Parent)or _sowBP.Humanoid.Health<=
(0x31-0x31);
end);
end
end
end
else
NextRaidIsland();
end
end
end
end
end);
end);
if(((3076*1396+4)%31)==0x1b)then end
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if _G.Settings.Raid[((Ap2[7]("RzGcRfWqtfcAXReDXV",(0xe6),3)))]and(World2 or World3)then
if(game:GetService(((Ap2[7]("RXtAtWcqtAcfRV",(0x6),5))))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==(((1+1)==0x1))then
if not game.Workspace.Map.RaidMap:FindFirstChild(((Ap2[7]("tqtDtAtWRWtecYRYcRRcqA",(0xdc),4))))and
(game:GetService(((Ap2[7]("AqXDDWtXXsbVXX",(0xfa),3))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("WGDWYAXstbzX",(0x3a),3)) .. (Ap2[7]("tDqWtAtGtcXf",(0x3a),3)) .. (Ap2[7]("VRtAVsWVff",(0x3a),3))))or
(game:GetService(((Ap2[7]("DRDbXzVXYfqGAD",(0xee),3))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("zzVcbfbXbczbzeWsVc",(0x28),5)) .. (Ap2[7]("bGbRVDbbbfzGzfqs",(0x28),5))))then
if World2 then
fireclickdetector((game:GetService(((Ap2[7]("VbAAXfXzYDfRGbGfDe",(0x67),1))))).Map.CircleIsland.RaidSummon2.Button.Main
.ClickDetector);
elseif World3 then
(game:GetService(((Ap2[7]("AAGfGcsXee",(0xaf),1)) .. (Ap2[7]("YXGsGVsceW",(0xaf),1)) .. (Ap2[7]("AXDYDeeqeq",(0xaf),1)) .. (Ap2[7]("YDGf",(0xaf),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("YYYWYsfWfAfeDfsfDWGfetGzeRsVss",(0xf),2))),
Vector3.new(-(5083.26025390625+0x1-0x1),(314.6056823730469+0x0),-(3175.673095703125+0x1-0x1)));
fireclickdetector((game:GetService(((Ap2[7]("DDfAfffzfbDDGtGWGq",(0x97),4))))).Map[((Ap2[7]("bzDVfRGtssesDssXfzqVYc",(0xf2),3)))].RaidSummon2.Button.Main
.ClickDetector);
end
end
end
end
end);
end
end);
Raidslist={};
RaidsModule=require(game.ReplicatedStorage.Raids);
for _FvPF,_c0z3 in pairs(RaidsModule.raids)do
table.insert(Raidslist,_c0z3);
end
for UFzm,_u7b in pairs(RaidsModule.advancedRaids)do
table.insert(Raidslist,_u7b);
end
ChooseChipRaidDropdown=pUAM.RaidTab:Dropdown({
Title=((Ap2[7]("GcYfAzezzsbetGzXqX",(0x42),1))),
Values=Raidslist,
Value=_G.Settings.Raid[((Ap2[7]("WWVVGbGVzRbADXqYXYcGcDWsDG",(0x8f),3)))],
Callback=function(yFR)
_G.Settings.Raid[((Ap2[7]("qYVGVfVzqeVRqqzDfVAzzzXfXA",(0x31),4)))]=yFR;
end
});
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Raid[((Ap2[7]("YqfbfVfsXqeesDsqGf",(0xe5),6)))]and(World2 or World3)then
if not(game:GetService(((Ap2[7]("YtAAYAXqYsAzYf",(0x74),4))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("AGDcXDAeAGYYYsYfDs",(0x5e),2)) .. (Ap2[7]("zcXsXzAWAeARfXfA",(0x5e),2))))or
(not(game:GetService(((Ap2[7]("teWzWAWDRzWGWs",(0x13),5))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("AVseAYfz",(0xf5),3)) .. (Ap2[7]("YcqeXfcb",(0xf5),3)) .. (Ap2[7]("XbAetfVq",(0xf5),3)) .. (Ap2[7]("WVReYfzb",(0xf5),3)) .. (Ap2[7]("XV",(0xf5),3)))))then
if not(game:GetService(((Ap2[7]("cztbtqcRcsczWfWeWc",(0xf2),4)))))._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("cqWescsetRteteWs",(0xf8),2))))then
(game:GetService(((Ap2[7]("zDzbzbAfAWXe",(0x4c),1)) .. (Ap2[7]("bsqVqcAWYAAA",(0x4c),1)) .. (Ap2[7]("bcqWqVAtAs",(0x4c),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("eXGRtfeGsWsVtbRY",(0x4),2))),((Ap2[7]("XAYRYXYbYGfs",(0xd5),5))),
_G.Settings.Raid[((Ap2[7]("XYzGzfzzXezRXqADGVfzAzYfYA",(0x51),4)))]);
end
end
end
end
end);
end);
AutoRaidToggle=pUAM.RaidTab:Toggle({
Title=((Ap2[7]("tbbssXRzbAtYbcqqcRVbXeRb",(0x64),2))),
Value=_G.Settings.Raid[((Ap2[7]("XfAAAYXbqffWDcGfYt",(0x10),6)))],
Callback=function(fHY)
_G.Settings.Raid[((Ap2[7]("AqqzzGzzGfYeAbAcYf",(0x5b),4)))]=fHY;
StopTween(_G.Settings.Raid[((Ap2[7]("YAYzfXYRXAGcessADe",(0xf2),6)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xd48a) end
AutoAwakeningToggle=pUAM.RaidTab:Toggle({
Title=((Ap2[7]("VRqVcAztqARsqqAfWzXAYWVA",(0x3f),2))),
Value=_G.Settings.Raid[((Ap2[7]("tcWXWeVXcbztbAVYVWbtbD",(0x9a),5)))],
Callback=function(ZwU5)
_G.Settings.Raid[((Ap2[7]("zGVYqqqYRXfYAAftYsGRGb",(0x3e),1)))]=ZwU5;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xa848) end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Raid[((Ap2[7]("qGYAGVDcRDGfWcVcqDDXcz",(0x74),3)))]then
pcall(function()
(game:GetService(((Ap2[7]("eteXsRsztXtDtsccWf",(0xf3),2)) .. (Ap2[7]("ezsDtAsstAtfRWRA",(0xf3),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zDXtXeAeAsYtAcGe",(0x61),2))),((Ap2[7]("AWsqqGetVqbX",(0x2b),3))));
end);
end
end
end);
PriceDevilFruitToUnstoreSlider=pUAM.RaidTab:Slider({
Title=((Ap2[7]("fqYWsRGDeAcfGeezRzezsRbW",(0x12),6))),
Value={
Min=((1+0x201)-0x201),
Max=(0x2621c*0x2+0x93d248),
Default=_G.Settings.Raid[((Ap2[7]("RXcztftDtA",(0x6),5)) .. (Ap2[7]("VXRctzcAtV",(0x6),5)) .. (Ap2[7]("cbbVRbcGcA",(0x6),5)) .. (Ap2[7]("cccc",(0x6),5)))]
},
Callback=function(_K8bF)
_G.Settings.Raid[((Ap2[7]("GefcDsGYGGcztXeDGt",(0xa2),4)) .. (Ap2[7]("fVfzcXezDtDRGWGG",(0xa2),4)))]=_K8bF;
(getgenv()).SaveSetting();
end
});
if(((283*1122+1)%12)==0x3)then end
AutoUnstoreDevilFruitToggle=pUAM.RaidTab:Toggle({
Title=((Ap2[7]("YffcAWDAAVYY",(0x27),1)) .. (Ap2[7]("YqfAYsDAAXfX",(0x27),1)) .. (Ap2[7]("YVYXYVDAfcAD",(0x27),1))),
Value=_G.Settings.Raid[((Ap2[7]("sAVttXYcWY",(0x18),3)) .. (Ap2[7]("VAVWWGccbX",(0x18),3)) .. (Ap2[7]("qfcVsAGctX",(0x18),3)) .. (Ap2[7]("VtYActbX",(0x18),3)))],
Callback=function(_Wdzp)
_G.Settings.Raid[((Ap2[7]("RsbtYGcDsRXqVDAcYzfA",(0x9b),3)) .. (Ap2[7]("bWWAcGsRcbcAqtGzXf",(0x9b),3)))]=_Wdzp;
(getgenv()).SaveSetting();
end
});
function GetFruitsInfo()
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xc21a) end
for eTWs,VzN in pairs((game:GetService(((Ap2[7]("XeYGGVGeDsessW",(0x9c),1))))).LocalPlayer.Backpack:GetChildren())do
if string.find(VzN.Name,((Ap2[7]("sRGVGssbsb",(0xb6),1))))then
return((0x0==0x0));
end
end
for Sbp,_awGAK in pairs((game:GetService(((Ap2[7]("sfsWsscDtGccte",(0xc1),6))))).LocalPlayer.Character:GetChildren())do
if string.find(_awGAK.Name,((Ap2[7]("qsbXbYVfbV",(0x29),4))))then
return((1<2));
end
end
if(((1287*2114+6)%63)==0x2f)then end
return((not(0x0==0x0)));
end
if(((836*713+3)%16)==0xd)then end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Raid[((Ap2[7]("bzqfzfXs",(0x58),1)) .. (Ap2[7]("zGzzqGGf",(0x58),1)) .. (Ap2[7]("VqqtzeAR",(0x58),1)) .. (Ap2[7]("zeRVbeXA",(0x58),1)) .. (Ap2[7]("qzqDzD",(0x58),1)))]then
fruit=(game:GetService(((Ap2[7]("ARYefffAYs",(0x22),6)) .. (Ap2[7]("AGAzfsYVft",(0x22),6)) .. (Ap2[7]("AYYbfYDXYt",(0x22),6)) .. (Ap2[7]("fAfb",(0x22),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("AqGbezsWYWbt",(0x41),3)) .. (Ap2[7]("qqcVXVsWcWqt",(0x41),3)) .. (Ap2[7]("DqzVeVeWGRVR",(0x41),3))));
for EGOc3,_LvwtT in pairs(fruit)do
if _LvwtT.Price<_G.Settings.Raid[((Ap2[7]("eeDcGseY",(0xb2),4)) .. (Ap2[7]("GAcWsbeX",(0xb2),4)) .. (Ap2[7]("DXGYGDRG",(0xb2),4)) .. (Ap2[7]("sXDcDWGb",(0xb2),4)) .. (Ap2[7]("DY",(0xb2),4)))]then
if not GetFruitsInfo()then
(game:GetService(((Ap2[7]("bDVbVYVVqbztXGXfzc",(0x50),6)) .. (Ap2[7]("bVVtVWzGzWXczAXW",(0x50),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zcXWXeAXDfYbfeYzGc",(0x53),2))),_LvwtT.Name);
end
end
end
end
end);
end
end);
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x6f59) end
TeleportTolabButton=pUAM.RaidTab:Button({
Title=((Ap2[7]("XcVzzYAcGqfGXRcqqD",(0x55),3)) .. (Ap2[7]("DtWVzYbczbfGqcWzzD",(0x55),3))),
Callback=function()
if World2 then
TweenPlayer(CFrame.new(-(6438.73535+0x1-0x1),(250.645355+0x0),-(4501.50684+0x0)));
elseif World3 then
TweenPlayer(CFrame.new(-(5017.40869+0x1-0x1),(314.844055*1.0),-(2823.0127+0x0),-(0.925743818+0x1-0x1),(4.48217499e-8*1.0),-(0.378151238+0x0),
(4.55503146e-9*1.0),(0x2ce-0x2cd),(1.07377559e-7+0x1-0x1),(0.378151238*1.0),(9.7681621e-8*1.0),-(0.925743818+0x0)));
end
end
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x3479) end
LawRaidSection=pUAM.RaidTab:Section({
Title=((Ap2[7]("qRAcDDztDffVXReVfq",(0xcd),4))),
TextXAlignment=((Ap2[7]("WWWeWqRq",(0x95),6)))
});
AutoLawRaidToggle=pUAM.RaidTab:Toggle({
Title=((Ap2[7]("tGAGbYAAVXRsYAGbbtezWbAVVtVcGq",(0x2f),3))),
Value=_G.Settings.Raid[((Ap2[7]("qfzAzYqbbfYfAeXR",(0x39),6)))],
Callback=function(c3gB8)
_G.Settings.Raid[((Ap2[7]("zVqVVbftXWXAzqXt",(0x45),4)))]=value;
StopTween(_G.Settings.Raid[((Ap2[7]("bceWsVzbDGbYfGGG",(0x6e),3)))]);
(getgenv()).SaveSetting();
end
});
if(((905*3469+2)%35)==0x14)then end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Raid[((Ap2[7]("ebGbDWRssRsXeVss",(0xb4),4)))]then
if not(game:GetService(((Ap2[7]("WfGeXtVbYqqfAs",(0xed),3))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("scRAseczcDfbqYAWcY",(0xb9),3))))and
(not(game:GetService(((Ap2[7]("AXGAGWDqGADfGV",(0xde),5))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("GDfVDtfqDeGsGsGWGc",(0x9d),4)))))and
(not(game:GetService(((Ap2[7]("ccDcfcVtWttcbtecfR",(0xb0),3))))).Enemies:FindFirstChild(((Ap2[7]("eVecsAtteq",(0xd8),6)))))and
(not(game:GetService(((Ap2[7]("tXstcYcsctcbczWAbW",(0xdb),2)) .. (Ap2[7]("tstbcctzcccWbfWc",(0xdb),2))))):FindFirstChild(((Ap2[7]("qYeAqzfbsc",(0x72),3)))))then
wait((0.3+0x1-0x1));
(game:GetService(((Ap2[7]("WtRRRDRVWGbXbsWcbV",(0x6),4)) .. (Ap2[7]("ReWbRXRRRbbYbAbt",(0x6),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("DsDGGDGVGctR",(0x2c),2)) .. (Ap2[7]("DDGqGfDbeDes",(0x2c),2)) .. (Ap2[7]("GfDbeDGG",(0x2c),2))),((Ap2[7]("ccRqVcVzbzzXqqAXAb",(0x1e),1))),
((Ap2[7]("We",(0x6b),1))));
(game:GetService(((Ap2[7]("qbVqVtqAqczD",(0x3a),4)) .. (Ap2[7]("VVbzqfqczzqf",(0x3a),4)) .. (Ap2[7]("bzVAqsqeqV",(0x3a),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("WfbXbeVtVcqXzDVf",(0x66),6)) .. (Ap2[7]("WebVbGqDVWVAqbXf",(0x66),6))),((Ap2[7]("XsYqYsffGAGtGXGbDY",(0x59),5))),
((Ap2[7]("GR",(0x88),4))));
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Raid[((Ap2[7]("XAbtefRcRAbVbsYb",(0x17),3)))]then
if not(game:GetService(((Ap2[7]("cfRqbbVXbWbGVfbbbc",(0x9c),5))))).Enemies:FindFirstChild(((Ap2[7]("szGAsYebtq",(0xc2),1))))and
(not(game:GetService(((Ap2[7]("GsWXYVWsYfAz",(0xc5),3)) .. (Ap2[7]("YeAfRVqefYYb",(0xc5),3)) .. (Ap2[7]("sXcVReGYbb",(0xc5),3))))):FindFirstChild(((Ap2[7]("WbcqWAWGRV",(0x7),4)))))then
if(game:GetService(((Ap2[7]("VqbsVsbDVVVGVc",(0x2a),4))))).LocalPlayer.Character:FindFirstChild(((Ap2[7]("AsXXXWXAXcARARAqAb",(0x60),4))))or
(game:GetService(((Ap2[7]("zbVXsGVteVeAVe",(0x2c),3))))).LocalPlayer.Backpack:FindFirstChild(((Ap2[7]("XzAAAcAVfYfqftDsfD",(0x10),6))))then
fireclickdetector((game:GetService(((Ap2[7]("WGWXRqWYRGRfWARqRz",(0x8d),5))))).Map.CircleIsland.RaidSummon.Button.Main
.ClickDetector);
end
end
if(game:GetService(((Ap2[7]("VGAzAVXb",(0x6b),1)) .. (Ap2[7]("qqAcXbAD",(0x6b),1)) .. (Ap2[7]("qYAqfqAD",(0x6b),1)) .. (Ap2[7]("qtXtXbXs",(0x6b),1)) .. (Ap2[7]("qY",(0x6b),1))))):FindFirstChild(((Ap2[7]("XDDbGGDAeG",(0xa7),1))))or
(game:GetService(((Ap2[7]("sVDtGeDReVeWscsess",(0x69),5))))).Enemies:FindFirstChild(((Ap2[7]("WbWtbXVsWV",(0x89),6))))then
if(game:GetService(((Ap2[7]("fzfDfbYRDsGssWeqeG",(0x8a),1))))).Enemies:FindFirstChild(((Ap2[7]("fYADYsYWYf",(0x7d),4))))then
for _sFpXx,buAJ in pairs((game:GetService(((Ap2[7]("VsqXqcqAqGzDzDzqAV",(0x84),2))))).Enemies:GetChildren())do
if buAJ.Name==((Ap2[7]("XtXDXbYfXc",(0x3d),6)))then
repeat
(game:GetService(((Ap2[7]("eGDsGfsfeeGqGzsAsbsz",(0xb3),4))))).Heartbeat:wait();
Attack();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("GDDsDGGAGtDbeXeeRzsVsDsVsfscsz",(0xa3),4)))]);
TweenPlayer(buAJ.HumanoidRootPart.CFrame*Pos);
buAJ.HumanoidRootPart.Size=Vector3.new((0x1c5-0x1c4),(0xd2-0xd1),(0x139-0x138));
Attack();
until not buAJ.Parent or buAJ.Humanoid.Health<=(0x1f2-0x1f2)or _G.Settings.Raid[((Ap2[7]("fWYWARseDcfzfbDe",(0x83),4)))]==(((1+1)==0x1));
end
end
elseif(game:GetService(((Ap2[7]("RYYXbbsWGezGRADzRc",(0x73),3)) .. (Ap2[7]("fARbGWqsbGqAYbbR",(0x73),3))))):FindFirstChild(((Ap2[7]("cGsstRtqte",(0xe0),4))))then
TweenPlayer(CFrame.new(-(6217.2021484375+0x0),(28.047645568848*1.0),-(5053.1357421875+0x0)));
end
end
end
end
end);
end);
RaceTabSection=pUAM.RaceTab:Section({
Title=((Ap2[7]("GVAXfcGsfcYD",(0xa1),5))),
TextXAlignment=((Ap2[7]("zbbtbbVf",(0xa6),5)))
});
if Ap2[6](Ap2[10][2])~=273819350 then error(0xb5b9) end
local SIP5={((Ap2[7]("fsAXqWYXfbzWGRGYAfGcefYc",(0xea),2))),((Ap2[7]("sfbsRVszVeWqcXVsqfRXVVVA",(0x55),4))),((Ap2[7]("VczcDWzsXYee",(0x77),6))),((Ap2[7]("RDtGqDttbczqbeqsAcqYVefG",(0xa7),6)))};
SelectedPlaceDropdown=pUAM.RaceTab:Dropdown({
Title=((Ap2[7]("feDqtAfXecccesGYWeeYeYVD",(0xc),6))),
Values=SIP5,
Value=_G.Settings.Race[((Ap2[7]("tYRAVWbzzqqDqeAYDcXbYfYfGeDV",(0x21),1)))],
Callback=function(bAxf8)
_G.Settings.Race[((Ap2[7]("ffbeeVbXcDAqqAeDzRsqtGctWzDA",(0x8b),3)))]=bAxf8;
(getgenv()).SaveSetting();
end
});
if(((3077*852+3)%68)>=0x44)then end
TeleportToPlaceToggle=pUAM.RaceTab:Toggle({
Title=((Ap2[7]("tXRVbqtRztzbcRXXVcRVVcXqWcqtzb",(0x60),4))),
Value=_G.Settings.Race[((Ap2[7]("AfXsXGAAXW",(0x63),4)) .. (Ap2[7]("ztzRzVGeYs",(0x63),4)) .. (Ap2[7]("ztDbYAXRAR",(0x63),4)) .. (Ap2[7]("XDXs",(0x63),4)))],
Callback=function(_nJ9)
_G.Settings.Race[((Ap2[7]("ffYsYGfAYWfAfffetz",(0x83),4)) .. (Ap2[7]("ffAVsADeYzfzDYDG",(0x83),4)))]=_nJ9;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x896b) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Race[((Ap2[7]("etDRDqsX",(0xb6),1)) .. (Ap2[7]("DbDXGXeA",(0xb6),1)) .. (Ap2[7]("AbsWDVfG",(0xb6),1)) .. (Ap2[7]("ebDfDfse",(0xb6),1)) .. (Ap2[7]("Gc",(0xb6),1)))]then
pcall(function()
if _G.Settings.Race[((Ap2[7]("GWeXeqcRcztVcfcsVXWVtetetstD",(0xfa),5)))]==((Ap2[7]("bVtAtGzcWbttzzWYReqcWYtV",(0xea),5)))then
TweenPlayer(CFrame.new((2947.556884765625+0x0),(2281.630615234375+0x0),-(7213.54931640625*1.0)));
elseif _G.Settings.Race[((Ap2[7]("zYqGqfqzzeqRzqXDDVYYXWAWAqYA",(0x41),4)))]==((Ap2[7]("DAfcsRfWDWceebGtWftcsfbW",(0x12),6)))then
(game:GetService(((Ap2[7]("XszXXXqVXezqXY",(0x53),4))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(
(28286.35546875+0x0),(14895.3017578125+0x0),(102.62469482421875*1.0));
elseif _G.Settings.Race[((Ap2[7]("WRRVRWWsWqWYbebbAGqRVfqfqeqc",(0x9),4)))]==((Ap2[7]("GzVRRAXfVzGV",(0xcc),3)))then
local ao8sb=CFrame.new((28575.181640625*1.0),(14936.6279296875+0x0),(72.31636810302734+0x0));
if(ao8sb.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=
(0x4a38-0x4650)then
(game:GetService(((Ap2[7]("WYWRbqbAqXVbzz",(0xa9),2))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(
(28286.35546875+0x1-0x1),(14895.3017578125*1.0),(102.62469482421875+0x0));
else
TweenPlayer(ao8sb);
end
elseif _G.Settings.Race[((Ap2[7]("GqGADzGWeYGeeRsXWctqsststRtV",(0xad),4)))]==((Ap2[7]("zWcDWbzARcRbqtWAteqetzDR",(0x6f),5)))then
TweenPlayer(CFrame.new((28981.552734375+0x1-0x1),(14888.4267578125+0x1-0x1),-(120.245849609375+0x0)));
end
end);
end
end
end);
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x7414) end
AutoBuyGearToggle=pUAM.RaceTab:Toggle({
Title=((Ap2[7]("tqqDbRWtVX",(0xcb),5)) .. (Ap2[7]("bqtWVDzXWq",(0xcb),5)) .. (Ap2[7]("VzVftcqXqG",(0xcb),5)) .. (Ap2[7]("tqVqbq",(0xcb),5))),
Value=_G.Settings.Race[((Ap2[7]("DRVAssXzVsWtVqbsfzeAWeAbWA",(0x5a),3)))],
Callback=function(n5GEd)
_G.Settings.Race[((Ap2[7]("eVeReeeRVtRcRWRtqDzXbzzbqY",(0xc6),1)))]=n5GEd;
(getgenv()).SaveSetting();
end
});
if(((1034*109+6)%69)==0x3c)then end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Race[((Ap2[7]("AzYqYbfRsYXVfcfXeeXDYGGbDt",(0x4f),5)))]then
local _mSiZ={
[(0x1a3-0x1a2)]=((0x0==0x0))
};
local _mSiZ={
[(0xc3-0xc2)]=((Ap2[7]("csbGbzqcqzqGAAfGfWYqYG",(0x30),1))),
[(0x44-0x42)]=((Ap2[7]("cXWXbA",(0x20),1)))
};
(((game:GetService(((Ap2[7]("AWXVXsAXAtYfYRAbfX",(0x69),4)) .. (Ap2[7]("XcAzXfXVXzYGYDYW",(0x69),4))))):WaitForChild(((Ap2[7]("cqsGVRqADsGVRX",(0x7a),3))))):WaitForChild(((Ap2[7]("VfRbWfWtqDVX",(0x12),4))))):InvokeServer(
unpack(_mSiZ));
end
end
end);
end);
if(((463*224+1)%38)==0x3)then end
TweenToMirageIslandToggle=pUAM.RaceTab:Toggle({
Title=((Ap2[7]("ARDVDDfqDR",(0xf4),1)) .. (Ap2[7]("szAcefeDYz",(0xf4),1)) .. (Ap2[7]("DsDRXAeRsW",(0xf4),1)) .. (Ap2[7]("AWDfsz",(0xf4),1))),
Desc=((Ap2[7]("etsXXqGqDcYt",(0xec),2)) .. (Ap2[7]("ecGDAAsqsVYs",(0xec),2)) .. (Ap2[7]("fXeqAXeeGRYf",(0xec),2))),
Value=_G.Settings.Race[((Ap2[7]("bzzcqDAAXcsR",(0x57),1)) .. (Ap2[7]("bzqARAfbXqfV",(0x57),1)) .. (Ap2[7]("zfqWzYXXDsAs",(0x57),1)) .. (Ap2[7]("zYzbqXAfXY",(0x57),1)))],
Callback=function(_lfDB)
_G.Settings.Race[((Ap2[7]("Gtsqefeeeq",(0xf8),5)) .. (Ap2[7]("YbGVecYfDt",(0xf8),5)) .. (Ap2[7]("eGeqeqeesf",(0xf8),5)) .. (Ap2[7]("stYcDWeRsY",(0xf8),5)) .. (Ap2[7]("eVeqef",(0xf8),5)))]=_lfDB;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xc705) end
FindBlueGearToggle=pUAM.RaceTab:Toggle({
Title=((Ap2[7]("qtcVbVXfYY",(0x83),3)) .. (Ap2[7]("zqYRDzsscs",(0x83),3)) .. (Ap2[7]("tWYtqtVYqD",(0x83),3)) .. (Ap2[7]("cbYYzY",(0x83),3))),
Value=_G.Settings.Race[((Ap2[7]("GcfWfWDRcfseGADVeYRbtRsAsReq",(0x9b),4)))],
Callback=function(L2nQ)
_G.Settings.Race[((Ap2[7]("RXzVAcbsAGYVtttGtfXcYcfGRAzz",(0x64),3)))]=L2nQ;
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Race[((Ap2[7]("AXfRfqYceRXGYtfDGWAWszGXGfGV",(0x53),5)))]then
if(game:GetService(((Ap2[7]("bqqfXVAcAeYtYRGVGD",(0x59),1))))).Map:FindFirstChild(((Ap2[7]("XAfXfGfsYcGqsfDDGtGXDXDz",(0x58),5))))then
for Zmx,_yxY5h in pairs((game:GetService(((Ap2[7]("bsqbXDXYYzfzYfGeDV",(0x62),1))))).Map.MysticIsland:GetChildren())do
if _yxY5h:IsA(((Ap2[7]("ffYXAsYsDDftYbYz",(0x7c),4))))then
if _yxY5h.Material==Enum.Material.Neon then
TweenPlayer(_yxY5h.CFrame);
end
end
end
end
end
end
end);
end);
LookMoonAbilityToggle=pUAM.RaceTab:Toggle({
Title=((Ap2[7]("bcAcYzVcYtDAqRAc",(0xac),4)) .. (Ap2[7]("XYVXXAXcqXXbXzqb",(0xac),4)) .. (Ap2[7]("AbXVVfAtfsqffsDD",(0xac),4))),
Value=_G.Settings.Race[((Ap2[7]("eWsGeYeW",(0xcb),1)) .. (Ap2[7]("XsGseYez",(0xcb),1)) .. (Ap2[7]("DcfRDbeY",(0xcb),1)) .. (Ap2[7]("DqseeDsD",(0xcb),1)) .. (Ap2[7]("Gq",(0xcb),1)))],
Callback=function(Q49W)
_G.Settings.Race[((Ap2[7]("YAbqAGtbRsqb",(0xd7),3)) .. (Ap2[7]("VfVtRAcbRsVq",(0xd7),3)) .. (Ap2[7]("GWqDqbcsWq",(0xd7),3)))]=Q49W;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x3bb5) end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Race[((Ap2[7]("DXYYYsfXtX",(0x88),4)) .. (Ap2[7]("fzYYYsYVtX",(0x88),4)) .. (Ap2[7]("DWYzYVYzfs",(0x88),4)) .. (Ap2[7]("AtAt",(0x88),4)))]then
wait();
local pH4dU=game.Lighting:GetMoonDirection();
local TYgZL=game.Workspace.CurrentCamera.CFrame.p+pH4dU*((100+0x304)-0x304);
game.Workspace.CurrentCamera.CFrame=CFrame.lookAt(game.Workspace.CurrentCamera.CFrame.p,TYgZL);
end
end);
end
end);
AutoTrainToggle=pUAM.RaceTab:Toggle({
Title=((Ap2[7]("DDAtfteXzYbfWezzqcVXcAcq",(0x46),1))),
Value=_G.Settings.Race[((Ap2[7]("GesztcczbftYWWVVbebb",(0xdb),1)))],
Callback=function(SYu)
_G.Settings.Race[((Ap2[7]("cXWAbfbGWVbDzAAsXXfY",(0x21),1)))]=SYu;
StopTween(_G.Settings.Race[((Ap2[7]("sRGWGGsWYsRqcztAWRRt",(0xb7),1)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Race[((Ap2[7]("WRtWcAcWqzbXRsWVWRWR",(0xf7),4)))]then
if game.Players.LocalPlayer.Character.RaceTransformed.Value==(((2-1)==0x1))then
StartFarmTrain=(((0x1-0x1)==0x2));
TweenPlayer(CFrame.new((216.211181640625+0x0),(126.9352035522461*1.0),-(12599.0732421875+0x1-0x1)));
end
end
end
end);
end);
if(((3720*1970+1)%40)>=0x28)then end
spawn(function()
while wait((0.2*1.0))do
if StartFarmTrain and World3 then
pcall(function()
if(game:GetService(((Ap2[7]("fWfXYXYqDWGWszsYeA",(0x86),1))))).Enemies:FindFirstChild(((Ap2[7]("RDWGRqRzVYtebqqVXVXXXbfsfc",(0xb),1))))or
(game:GetService(((Ap2[7]("WttVRsRfbtVqbXzsqY",(0x3),1))))).Enemies:FindFirstChild(((Ap2[7]("DDcYtYtfWbRRVt",(0xeb),1)) .. (Ap2[7]("sfczbVRYWYWDcc",(0xeb),1)) .. (Ap2[7]("DGcWcccDWzRfbW",(0xeb),1))))or
(game:GetService(((Ap2[7]("WbRcRWWsWDWbVXVfVe",(0xf),4))))).Enemies:FindFirstChild(((Ap2[7]("YAfcXAfcRYXVsXXcVAVtqY",(0x28),3))))or
(game:GetService(((Ap2[7]("AeXfXGAAXqAeYRYVfX",(0x69),4))))).Enemies:FindFirstChild(((Ap2[7]("XqAbYeYRDDsVYWDsDDGtsV",(0x38),2))))then
for X7XN,lgEo in pairs((game:GetService(((Ap2[7]("VVqtzeqRXVXWAcAeAs",(0x39),5))))).Enemies:GetChildren())do
if lgEo.Name==((Ap2[7]("tfVYVcVtVGcAzcbRVRVsbWzXqq",(0x1e),5)))or lgEo.Name==((Ap2[7]("eeDVcWWfRcWVbcbeVWVVbA",(0x79),6)) .. (Ap2[7]("czcWRWWbbGWWRGtbqsVz",(0x79),6)))or lgEo.Name==((Ap2[7]("cbszbqXAzfqsGfAGYDVeqG",(0x2f),3)))or
lgEo.Name==((Ap2[7]("GRetsYsecXbcsscfcXRDbc",(0xec),2)))then
if lgEo:FindFirstChild(((Ap2[7]("RYRDRGRVbAWbWWqz",(0xc1),2))))and lgEo:FindFirstChild(((Ap2[7]("qXVXbzzq",(0x2a),5)) .. (Ap2[7]("bebRbWzW",(0x2a),5)) .. (Ap2[7]("zRbRbVqW",(0x2a),5)) .. (Ap2[7]("ztbDVXqW",(0x2a),5))))and
lgEo.Humanoid.Health>(0x25f-0x25f)then
repeat
(game:GetService(((Ap2[7]("ARDqDXsYsAsGtbtDtfWe",(0xaa),1))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("RXReRbbYbGVRAtVWqAVczAzezeXDAV",(0x88),2)))]);
lgEo.Humanoid.WalkSpeed=(0x36f-0x36f);
PosMon=lgEo.HumanoidRootPart.CFrame;
MonFarm=lgEo.Name;
TweenPlayer(lgEo.HumanoidRootPart.CFrame*Pos);
Attack();
until not StartFarmTrain or(not lgEo.Parent)or lgEo.Humanoid.Health<=(0x2b1-0x2b1);
end
end
end
else
TweenPlayer(CFrame.new((216.211181640625+0x0),(126.9352035522461+0x0),-(12599.0732421875*1.0)));
end
end);
end
end
end);
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Race[((Ap2[7]("AcYGfDYRDztRDYDDDRtG",(0x32),2)))]then
if game.Players.LocalPlayer.Character.RaceTransformed.Value==((0x0==0x1))then
StartFarmTrain=(((0x1+0x0)==0x1));
end
end
end
end);
end);
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x2ccc) end
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if _G.Settings.Race[((Ap2[7]("tWcsRecbbAzbWDWeWbzs",(0xc0),2)))]then
if tonumber(((game:GetService(((Ap2[7]("ezGtetGGeqeeeR",(0xbb),4))))).LocalPlayer.Character:WaitForChild(((Ap2[7]("AbYRYWYXXsGAGcDWGADR",(0xd7),5))))).Value)==(0x31e-0x31d)then
if(game:GetService(((Ap2[7]("AAAcAGfYYffsYD",(0x23),6))))).LocalPlayer.Character.RaceTransformed.Value==((not(0x0==0x0)))then
(game:GetService(((Ap2[7]("qbVqVRVVqAzRzDAbzbzz",(0x3e),4)) .. (Ap2[7]("bVVfzzzXqtzRzcXXzt",(0x3e),4))))):SendKeyEvent(((1<2)),((Ap2[7]("XG",(0x9a),2))),((not(0x0==0x0))),game);
wait((0.1*1.0));
(game:GetService(((Ap2[7]("sVtDtDsR",(0xd3),6)) .. (Ap2[7]("GYsqsbcc",(0xd3),6)) .. (Ap2[7]("sVtstWcY",(0xd3),6)) .. (Ap2[7]("eRtXsbsA",(0xd3),6)) .. (Ap2[7]("tDtXtW",(0xd3),6))))):SendKeyEvent(((2<1)),((Ap2[7]("zD",(0xab),2))),(((0x1-0x1)==0x2)),game);
end
end
end
end);
end
end);
TeleportToRaceDoorButton=pUAM.RaceTab:Button({
Title=((Ap2[7]("ADWYXYqVbb",(0x48),2)) .. (Ap2[7]("RVqtAWbAYz",(0x48),2)) .. (Ap2[7]("XGXDWbAbXc",(0x48),2)) .. (Ap2[7]("XqWYAcXYbt",(0x48),2)) .. (Ap2[7]("zfXWbXAq",(0x48),2))),
Callback=function()
(game:GetService(((Ap2[7]("AYARAeffYDftYG",(0x22),6))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875+0x0),
(14895.3017578125+0x1-0x1),(102.62469482421875+0x1-0x1));
wait((0.1+0x0));
(game:GetService(((Ap2[7]("btqsAzXtXAYGfc",(0x5a),1))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875*1.0),
(14895.3017578125*1.0),(102.62469482421875+0x1-0x1));
wait((0.1+0x1-0x1));
(game:GetService(((Ap2[7]("bRVYbqqWVbzXVV",(0x6a),6))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875*1.0),
(14895.3017578125*1.0),(102.62469482421875+0x1-0x1));
wait((0.1+0x1-0x1));
(game:GetService(((Ap2[7]("zfVbqbVczYqRqq",(0x3f),4))))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875+0x0),
(14895.3017578125*1.0),(102.62469482421875+0x0));
wait((0.5*1.0));
if(game:GetService(((Ap2[7]("YGYVDAfDGfDzsY",(0x36),2))))).LocalPlayer.Data.Race.Value==((Ap2[7]("zVWccGtXqz",(0x94),3)))then
TweenPlayer(CFrame.new((29221.822265625+0x0),(14890.9755859375+0x1-0x1),-(205.99114990234375*1.0)));
elseif(game:GetService(((Ap2[7]("tWRYRXbVbYqtzq",(0x17),1))))).LocalPlayer.Data.Race.Value==((Ap2[7]("WcbeVfqfzGzXqA",(0x69),6)))then
TweenPlayer(CFrame.new((28960.158203125+0x1-0x1),(14919.6240234375*1.0),(235.03948974609375*1.0)));
elseif(game:GetService(((Ap2[7]("zRRbAzcXVfDGDD",(0xbe),3))))).LocalPlayer.Data.Race.Value==((Ap2[7]("ReRYWsWWbzbqWD",(0x89),6)))then
TweenPlayer(CFrame.new((28231.17578125+0x0),(14890.9755859375+0x1-0x1),-(211.64173889160156*1.0)));
elseif(game:GetService(((Ap2[7]("zVXGAcXbYWYsDR",(0x5e),2))))).LocalPlayer.Data.Race.Value==((Ap2[7]("qVVYbRbRVXzt",(0x27),5)))then
TweenPlayer(CFrame.new((28502.681640625+0x1-0x1),(14895.9755859375+0x0),-(423.7279357910156*1.0)));
elseif(game:GetService(((Ap2[7]("AcWYRRzDVbzscV",(0x67),3))))).LocalPlayer.Data.Race.Value==((Ap2[7]("YDYYYzfVeG",(0x4c),2)))then
TweenPlayer(CFrame.new((28674.244140625+0x1-0x1),(14890.6767578125*1.0),(445.4310607910156*1.0)));
elseif(game:GetService(((Ap2[7]("GfGWGssDeGscee",(0xe1),6))))).LocalPlayer.Data.Race.Value==((Ap2[7]("AAzRzRXY",(0x5a),4)))then
TweenPlayer(CFrame.new((29012.341796875*1.0),(14890.9755859375+0x1-0x1),-(380.1492614746094+0x0)));
end
end
});
BuyAcientQuestButton=pUAM.RaceTab:Button({
Title=((Ap2[7]("DXfqARGtGtYW",(0xe5),2)) .. (Ap2[7]("GqsAAGsbeGYW",(0xe5),2)) .. (Ap2[7]("DzeVAcDRGAYz",(0xe5),2))),
Callback=function()
(game:GetService(((Ap2[7]("cXVRbbVGVzVX",(0x1d),5)) .. (Ap2[7]("RfbWVcVVqGbs",(0x1d),5)) .. (Ap2[7]("RVbVVVVqVf",(0x1d),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("bAbRVfqcVVqGqzqGzszGAs",(0x8c),2))),((Ap2[7]("tGGsGt",(0xc3),4))));
end
});
if(((3344*2161+4)%64)==0x25)then end
AutoTrialToggle=pUAM.RaceTab:Toggle({
Title=((Ap2[7]("AAeWsGfsDzAXDffAXDefzGVe",(0xf9),1))),
Value=_G.Settings.Race[((Ap2[7]("GWbbtAsfVDbbzVXzVYVe",(0x3d),3)))],
Callback=function(w4cX)
_G.Settings.Race[((Ap2[7]("AcWcqcetGRqVDcbtXtfW",(0xd0),3)))]=w4cX;
StopTween(_G.Settings.Race[((Ap2[7]("WsWGbeVtbfctzXzqXtVV",(0x5b),6)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Race[((Ap2[7]("tRcbcWccWqzcWAWfWczD",(0xc3),2)))]then
if(game:GetService(((Ap2[7]("RDtVcVtRRfcWcz",(0xf0),4))))).LocalPlayer.Data.Race.Value==((Ap2[7]("YqYbYAGqGb",(0x8c),1)))then
for CTb,KPUEu in pairs(game.Workspace.Enemies:GetDescendants())do
if KPUEu:FindFirstChild(((Ap2[7]("bcbWbbVDqtqfqYAe",(0x9a),2))))and KPUEu:FindFirstChild(((Ap2[7]("XtDtGsGe",(0x5e),5)) .. (Ap2[7]("YqGYGfGf",(0x5e),5)) .. (Ap2[7]("AYGYGGDf",(0x5e),5)) .. (Ap2[7]("AXGbDtDf",(0x5e),5))))and KPUEu.Humanoid.Health>
(0x11e-0x11e)then
pcall(function()
repeat
wait((0.1*1.0));
KPUEu.Humanoid.Health=(0x156-0x156);
until not _G.Settings.Race[((Ap2[7]("stsetscctDGcWAWzbccq",(0x9a),6)))]or(not KPUEu.Parent)or KPUEu.Humanoid.Health<=(0x55-0x55);
end);
end
end
elseif(game:GetService(((Ap2[7]("ssseebsccecDRR",(0xcb),1))))).LocalPlayer.Data.Race.Value==((Ap2[7]("GYczcqRRRDRGVY",(0xf1),1)))then
for SWZ,_NHmQ3 in pairs((game:GetService(((Ap2[7]("RscDceRYczRsWWWqbA",(0xfa),4))))).Map.SkyTrial.Model:GetDescendants())do
if _NHmQ3.Name==((Ap2[7]("DADWsssbcstY",(0xc0),1)) .. (Ap2[7]("GqDDseezRAWY",(0xc0),1)) .. (Ap2[7]("DWDcsAeGcRcD",(0xc0),1)) .. (Ap2[7]("DXXWYtffbz",(0xc0),1)))then
TweenPlayer(_NHmQ3.CFrame*CFrame.new((0x0-0x0),(0x294-0x294),(0x323-0x323)));
end
end
elseif(game:GetService(((Ap2[7]("YeXzAzXbYGAVYA",(0x72),4))))).LocalPlayer.Data.Race.Value==((Ap2[7]("ezsGsbeRcttcWG",(0xc9),1)))then
for _r8OXy,g1PX in pairs((game:GetService(((Ap2[7]("DzGeGVsGtAtYcYcttc",(0xc5),6))))).SeaBeasts.SeaBeast1:GetDescendants())do
if g1PX.Name==((Ap2[7]("WeWqWRbzqXWb",(0x83),6)) .. (Ap2[7]("WWWzbtWDbzVV",(0x83),6)) .. (Ap2[7]("bVVDbbbD",(0x83),6)))then
repeat
wait();
TweenPlayer(g1PX.CFrame*CFrame.new(((0+0x314)-0x314),(0xef-0x27),(0x2c6-0x2c6)));
useAllSkill();
until not _G.Settings.Race[((Ap2[7]("XsXGAeYtAfqtDXDqGtYV",(0xb),6)))]or(not g1PX.Parent)or g1PX.Humanoid.Health<=(0x0-0x0)or
(not g1PX:FindFirstChild(((Ap2[7]("sbGDeAsYeReqsctf",(0xc0),4)) .. (Ap2[7]("sYGRGzGzttsbsXsf",(0xc0),4)))));
end
end
elseif(game:GetService(((Ap2[7]("YDAVXzAYXVAsAA",(0x44),5))))).LocalPlayer.Data.Race.Value==((Ap2[7]("RsRfRVbAWAqq",(0xc7),2)))then
TweenPlayer(CFrame.new(((28654+0x149)-0x149),(14898.7832+0x0),-(0x3c-0x1e),(0x19-0x18),(0x0-0x0),((0+0x306)-0x306),(0x317-0x317),(0x194-0x193),(0xeb-0xeb),(0x0-0x0),((0+0x2b6)-0x2b6),(0xc-0xb)));
elseif(game:GetService(((Ap2[7]("WsWzVfbeqGqAXD",(0xa4),2))))).LocalPlayer.Data.Race.Value==((Ap2[7]("WAcWczctte",(0x83),5)))then
for hr1GE,T3pL in pairs(game.Workspace.Enemies:GetDescendants())do
if T3pL:FindFirstChild(((Ap2[7]("qqzXzAzcXVXtXsfW",(0x75),2))))and T3pL:FindFirstChild(((Ap2[7]("XzDzDXDA",(0xab),1)) .. (Ap2[7]("YcGGDDDD",(0xab),1)) .. (Ap2[7]("AGGGDYGD",(0xab),1)) .. (Ap2[7]("AsGWGzGD",(0xab),1))))and T3pL.Humanoid.Health>
(0x1a6-0x1a6)then
pcall(function()
repeat
wait((0.1+0x1-0x1));
T3pL.Humanoid.Health=(0x98-0x98);
until not _G.Settings.Race[((Ap2[7]("bGzDXRADGtYAXXXeXVXG",(0xbc),5)))]or(not T3pL.Parent)or T3pL.Humanoid.Health<=(0xe0-0xe0);
end);
end
end
elseif(game:GetService(((Ap2[7]("YeADXfqXtzsVVt",(0x22),3))))).LocalPlayer.Data.Race.Value==((Ap2[7]("AqYzGsDs",(0x9f),1)))then
for _mHJ,gB4D in pairs((game:GetService(((Ap2[7]("tccYcWcfcsReReWXbz",(0xd2),2))))):GetDescendants())do
if gB4D.Name==((Ap2[7]("bRVsqfqDXRqVzeXqXYYR",(0x7b),2)))then
TweenPlayer(gB4D.CFrame*CFrame.new((0x2d4-0x2d4),(0x5*0x2+0x0),(0x2e3-0x2e3)));
end
end
end
end
end
end);
end);
AutoKillPlayerAfterTrialToggle=pUAM.RaceTab:Toggle({
Title=((Ap2[7]("XRsRGVGbYbAVsbXX",(0x10),1)) .. (Ap2[7]("DtfXDYAfDtfbADeA",(0x10),1)) .. (Ap2[7]("DzeqYzfGXsDDfRfA",(0x10),1))),
Value=_G.Settings.Race[((Ap2[7]("DccWRcAsYsRsDAtqtbzc",(0x12),3)) .. (Ap2[7]("XbfWsWtfWDzfYXVzAVqt",(0x12),3)) .. (Ap2[7]("RccsXGtYzYbWzbWW",(0x12),3)))],
Callback=function(HkC2k)
_G.Settings.Race[((Ap2[7]("bDDcRRRGWczqDX",(0xab),3)) .. (Ap2[7]("bGqWeqGezbezcY",(0xab),3)) .. (Ap2[7]("XDWRbqDszbtqXY",(0xab),3)) .. (Ap2[7]("cDqWfqsDWWRWsf",(0xab),3)))]=HkC2k;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Race[((Ap2[7]("eDeVszcAVARzWqReVAcX",(0xcd),1)) .. (Ap2[7]("sGsDeRtscDcezstWVWbD",(0xcd),1)) .. (Ap2[7]("DXeRYWRRtftVWeRe",(0xcd),1)))]then
if(game:GetService(((Ap2[7]("etsXebtcsRtqsW",(0xcc),6))))).LocalPlayer.PlayerGui.Main.TopHUDList.Timer.Visible==(((0x1+0x0)==0x1))then
for cO64,dIUf in pairs((game:GetService(((Ap2[7]("tWcfRscRWcWGVt",(0xd0),2))))):GetPlayers())do
if dIUf~=game.Players.LocalPlayer and dIUf.Character and dIUf.Character:FindFirstChild(((Ap2[7]("tGWGVqbszsqfAeAe",(0x25),1)) .. (Ap2[7]("czRzVbVYbcqVXVXe",(0x25),1))))then
if(dIUf.Character.HumanoidRootPart.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x3ca-0x1d6)then
if dIUf.Character:FindFirstChild(((Ap2[7]("tftGtetqRYcVcbVX",(0xe0),2))))and dIUf.Character.Humanoid.Health>(0x204-0x204)then
repeat
(game:GetService(((Ap2[7]("VezDAXYtAVXsXDXeXzXb",(0x3c),5))))).Heartbeat:Wait();
EquipWeapon(_G.Settings.Main[((Ap2[7]("zezbXYAtAWfXeqfAfsYzDsDbDbGRsf",(0x32),2)))]);
AutoHaki();
TweenPlayer(dIUf.Character.HumanoidRootPart.CFrame*CFrame.new(((0+0x1a)-0x1a),(0x133-0x133),(0x1b8-0x190)));
Attack();
until not _G.Settings.Race[((Ap2[7]("XzfDDXDtfRDeeccztRzccbVfVfVb",(0xa4),1)) .. (Ap2[7]("YWffADeesbsceGtAbetVWqVeVfbc",(0xa4),1)))]or(not dIUf.Character)or
dIUf.Character.Humanoid.Health<=(0x346-0x346);
end
end
end
end
end
end
end
end);
if(((3718*3653+4)%49)==0x17)then end
TeleportSection=pUAM.TeleportTab:Section({
Title=((Ap2[7]("WsqDXGbAYzff",(0x97),4))),
TextXAlignment=((Ap2[7]("bXRbWXRs",(0x8),4)))
});
TeleportIslandSection=pUAM.TeleportTab:Section({
Title=((Ap2[7]("RXcWVtcsWszf",(0xe9),6))),
TextXAlignment=((Ap2[7]("GYsqsqeA",(0xef),5)))
});
ShopSection=pUAM.ShopTab:Section({
Title=((Ap2[7]("VXWVcVqWWWef",(0xbd),1))),
TextXAlignment=((Ap2[7]("qRzbqRXW",(0x4c),1)))
});
if(((2003*2265+4)%31)>=0x1f)then end
AutoBuyLegendarySwordToggle=pUAM.ShopTab:Toggle({
Title=((Ap2[7]("eeXbYYeXXtVs",(0x37),5)) .. (Ap2[7]("eefzYGeAfWbz",(0x37),5)) .. (Ap2[7]("eRfsYteXYszt",(0x37),5)) .. (Ap2[7]("eWXYAc",(0x37),5))),
Value=_G.Settings.Shop[((Ap2[7]("bXXAAffGeVXYDeGz",(0x71),1)) .. (Ap2[7]("RAftXYfVYtYqGsDs",(0x71),1)) .. (Ap2[7]("zfXVDsXcfRYzDADY",(0x71),1)))],
Callback=function(VeG8y)
_G.Settings.Shop[((Ap2[7]("fRefAWAVYfGq",(0x59),2)) .. (Ap2[7]("AGAqfqsAAzYR",(0x59),2)) .. (Ap2[7]("XfAAYcYVYRfR",(0x59),2)) .. (Ap2[7]("AtAAAWARDGsz",(0x59),2)))]=VeG8y;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Shop[((Ap2[7]("fWYYsRttcYes",(0xd1),6)) .. (Ap2[7]("eXesGsfDcecW",(0xd1),6)) .. (Ap2[7]("sYsDebsttWtW",(0xd1),6)) .. (Ap2[7]("GVsDsRtWsXDe",(0xd1),6)))]then
pcall(function()
(game:GetService(((Ap2[7]("GVsGeWsetGcAcqcbcY",(0xb7),6)) .. (Ap2[7]("eesAsDtqcDRYtRRD",(0xb7),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("tGsAsDsWss",(0xcd),4)) .. (Ap2[7]("eVsGecescY",(0xcd),4)) .. (Ap2[7]("GResecsbRA",(0xcd),4)) .. (Ap2[7]("ebsGezsWsf",(0xcd),4))),((Ap2[7]("tD",(0x3d),1))));
(game:GetService(((Ap2[7]("cbtqttcA",(0xea),4)) .. (Ap2[7]("tGcXcstc",(0xea),4)) .. (Ap2[7]("tctzRGtc",(0xea),4)) .. (Ap2[7]("sztAcsce",(0xea),4)) .. (Ap2[7]("tc",(0xea),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("bebWVDzD",(0xb8),2)) .. (Ap2[7]("WcVAVGVY",(0xb8),2)) .. (Ap2[7]("WbWWqebs",(0xb8),2)) .. (Ap2[7]("beqqVGbq",(0xb8),2)) .. (Ap2[7]("WcbVbVVz",(0xb8),2))),((Ap2[7]("bD",(0x65),6))));
(game:GetService(((Ap2[7]("GRDbDeDzGs",(0xa8),4)) .. (Ap2[7]("DcGXDYGeGb",(0xa8),4)) .. (Ap2[7]("GcfVDsDcGz",(0xa8),4)) .. (Ap2[7]("DGDb",(0xa8),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("fYAqYAYt",(0x7a),4)) .. (Ap2[7]("AXAzYsAW",(0x7a),4)) .. (Ap2[7]("XGfXAAAq",(0x7a),4)) .. (Ap2[7]("XbAzDDYt",(0x7a),4)) .. (Ap2[7]("AVAsYfAW",(0x7a),4))),((Ap2[7]("AV",(0xd),6))));
end);
end
end
end);
AutoBuyHakiColorToggle=pUAM.ShopTab:Toggle({
Title=((Ap2[7]("zftcRWAAeVsYYG",(0xd7),1)) .. (Ap2[7]("RzRfqGDVGsfbeX",(0xd7),1)) .. (Ap2[7]("WVqeRYsAXzGfsz",(0xd7),1))),
Value=_G.Settings.Shop[((Ap2[7]("YRzWXAXWGz",(0x67),4)) .. (Ap2[7]("YczWzbGRfs",(0x67),4)) .. (Ap2[7]("XRXGXbGRfb",(0x67),4)) .. (Ap2[7]("zbXDXeXt",(0x67),4)))],
Callback=function(uLi4)
_G.Settings.Shop[((Ap2[7]("qXqAzfAG",(0x51),1)) .. (Ap2[7]("tAVezYXf",(0x51),1)) .. (Ap2[7]("tAVbqeAA",(0x51),1)) .. (Ap2[7]("btWDbDAG",(0x51),1)) .. (Ap2[7]("bVzWzG",(0x51),1)))]=uLi4;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Shop[((Ap2[7]("zGbDVRbDtt",(0xa4),5)) .. (Ap2[7]("zebDVstWqX",(0xa4),5)) .. (Ap2[7]("VGVRbstWqW",(0xa4),5)) .. (Ap2[7]("VWVVbAVc",(0xa4),5)))]then
(game:GetService(((Ap2[7]("XsAfYXAqAD",(0x35),6)) .. (Ap2[7]("XYXbYDARYG",(0x35),6)) .. (Ap2[7]("zzAcAzYVAG",(0x35),6)) .. (Ap2[7]("AqYc",(0x35),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("tbRDzzcecADReYWWAGqbtstb",(0x47),3))),((Ap2[7]("VX",(0x8d),5))));
end
end
end);
if Ap2[6](Ap2[10][2])~=273819350 then error(0xb980) end
AbilitiesShopSection=pUAM.ShopTab:Section({
Title=((Ap2[7]("qDVXbVsGzAeR",(0x1b),3))),
TextXAlignment=((Ap2[7]("GXeReDtA",(0xd6),1)))
});
BuyGeppoButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("GtcAcVeWcWRcseRDbRtGWWbD",(0x3c),4))),
Desc=((Ap2[7]("eAetezsRsVtfcs",(0x3d),2))),
Callback=function()
(game:GetService(((Ap2[7]("DYetsReWeVeYcztzcV",(0xf6),5)) .. (Ap2[7]("sDGqsqetseeXcccq",(0xf6),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("YGWADVYWcDXXtz",(0x54),3))),((Ap2[7]("AYzczfztzq",(0x55),4))));
end
});
if(((1165*2827+1)%90)==0x2)then end
BuyBusoHaki=pUAM.ShopTab:Button({
Title=((Ap2[7]("cebGbcWfzftVVetqWXqAGzeRXRGbsR",(0x74),1))),
Desc=((Ap2[7]("cbfbVbWVDbcbAV",(0xa0),3))),
Callback=function()
(game:GetService(((Ap2[7]("cWRsWDWYRt",(0xa1),6)) .. (Ap2[7]("ceRXWtRqWc",(0xa1),6)) .. (Ap2[7]("cfRVWfbARc",(0xa1),6)) .. (Ap2[7]("WYWV",(0xa1),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("GbeAsYcYetsfRV",(0x9),2))),((Ap2[7]("AsARAzGc",(0x5d),2))));
end
});
BuySoruButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("cecGefbsVYscWWVGtRbRbtRDqYqYWG",(0x5b),2))),
Desc=((Ap2[7]("fXYffWYsftfGfY",(0x74),5))),
Callback=function()
(game:GetService(((Ap2[7]("qsDtsWzVWzDAqYAGtD",(0x5e),3)) .. (Ap2[7]("GcAWVVXqsARYseqs",(0x5e),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("YYYefzsADVsDsW",(0x92),1))),((Ap2[7]("eWGRDXGR",(0xe2),5))));
end
});
BuyObservationHakiButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("tcbYbqcbbbVRRsqVAtWGXbqVbGYcXG",(0x6d),4))),
Desc=((Ap2[7]("XDzezVXsAXAAAeAW",(0x24),4))),
Callback=function()
(game:GetService(((Ap2[7]("XeAYAzAVAf",(0x36),6)) .. (Ap2[7]("XAXWYfAcYD",(0x36),6)) .. (Ap2[7]("zqAtAqYbAD",(0x36),6)) .. (Ap2[7]("AVYt",(0x36),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("tqcDReWRRsWsVt",(0xd5),2))),((Ap2[7]("qzzYze",(0x2d),3))));
end
});
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x6c84) end
FightingStyleShopSection=pUAM.ShopTab:Section({
Title=((Ap2[7]("GzYDXssDAfqztYzVVzRYcsce",(0x39),1))),
TextXAlignment=((Ap2[7]("cqRRRRWV",(0x15),5)))
});
if(((3011*1592+1)%58)==0x8)then end
BuyBlackLegButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("GetzcWecccRssfReVGtfqWWe",(0x3a),4))),
Desc=((Ap2[7]("sReReVeGsqszsbsc",(0x4f),5))),
Callback=function()
(game:GetService(((Ap2[7]("sceWeGeqsetA",(0xc7),4)) .. (Ap2[7]("eRGbsXsetbsX",(0xc7),4)) .. (Ap2[7]("GbGqsDsfsR",(0xc7),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("sXGXeADccYcXtsWbteVtVs",(0xc0),1))));
end
});
BuyElectroButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("RDzVqWRszctVVVRftAVsRGct",(0x58),5))),
Desc=((Ap2[7]("DbeqsWsAAtAsYRfV",(0x8a),1))),
Callback=function()
(game:GetService(((Ap2[7]("WYWeWeVG",(0x12),1)) .. (Ap2[7]("tcWXRsbV",(0x12),1)) .. (Ap2[7]("tGWscGbV",(0x12),1)) .. (Ap2[7]("tzRARsVq",(0x12),1)) .. (Ap2[7]("tG",(0x12),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("VVRRRtesqGVfYfDqebWc",(0x62),3))));
end
});
BuyFishmanKarateButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("scfXVRtqqDqXRRtscGztWGWtAfefet",(0x61),1))),
Desc=((Ap2[7]("ebXbAWAAftfsbRVV",(0xaa),1))),
Callback=function()
(game:GetService(((Ap2[7]("YGYVYscV",(0x47),3)) .. (Ap2[7]("RDfbDsYq",(0x47),3)) .. (Ap2[7]("RDAzfsqq",(0x47),3)) .. (Ap2[7]("cGfbGeDq",(0x47),3)) .. (Ap2[7]("qq",(0x47),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("VqzRzWffXAYt",(0x56),1)) .. (Ap2[7]("zDqYqfAWYffR",(0x56),1)) .. (Ap2[7]("qqqqzeAX",(0x56),1))));
end
});
BuyDragonClawButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("YWeDsXfqeqsbDtstRYGRWRcs",(0xf),4))),
Desc=((Ap2[7]("fWtDtGqsesGRARDzVD",(0x4f),3))),
Callback=function()
(game:GetService(((Ap2[7]("cVRsbGbD",(0x23),1)) .. (Ap2[7]("ReRAVDVb",(0x23),1)) .. (Ap2[7]("RRReqeVb",(0x23),1)) .. (Ap2[7]("RXWXVDbz",(0x23),1)) .. (Ap2[7]("RR",(0x23),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("qqzszfYD",(0x92),2)) .. (Ap2[7]("zXzfzVzW",(0x92),2)) .. (Ap2[7]("qbXezWzD",(0x92),2)) .. (Ap2[7]("qVqezqqz",(0x92),2))),((Ap2[7]("GfstcbcstbWttRVXbqVG",(0xdb),1))),((Ap2[7]("cA",(0xbe),4))));
(game:GetService(((Ap2[7]("teWDWqRsRARe",(0x14),5)) .. (Ap2[7]("WGRGRWRzcWWA",(0x14),5)) .. (Ap2[7]("WWRfRzRbRV",(0x14),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("tDcecscqWYcA",(0xa8),6)) .. (Ap2[7]("tssVctRzRsWD",(0xa8),6)) .. (Ap2[7]("ctRzRsbe",(0xa8),6))),((Ap2[7]("RfbXWbqbbtbqVVqRqXAG",(0x9f),2))),((Ap2[7]("YV",(0x5b),4))));
end
});
BuySuperhumanButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("AzDqzRYVfDAAssDVYYeAGzfWscscDb",(0xc4),2))),
Desc=((Ap2[7]("GceXessYsGsbtftqtqRD",(0x30),2))),
Callback=function()
(game:GetService(((Ap2[7]("XAAcYXfccY",(0x48),3)) .. (Ap2[7]("VAtceXsctA",(0x48),3)) .. (Ap2[7]("tAztVAYttY",(0x48),3)) .. (Ap2[7]("fcbA",(0x48),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("fzXGARXGfbDbDRGXsVsVcetztz",(0x75),1))));
end
});
if(((2973*880+4)%69)>=0x45)then end
BuyDeathStepButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("zqWVGAXWGWeGYAXXfzDcAAftXbGz",(0xdc),1))),
Desc=((Ap2[7]("tqzWqWGebf",(0x7a),6)) .. (Ap2[7]("sccYcWRDRc",(0x7a),6)) .. (Ap2[7]("tccYcsRcRA",(0x7a),6)) .. (Ap2[7]("tccYcWRXRV",(0x7a),6))),
Callback=function()
(game:GetService(((Ap2[7]("YDAeXXXAXfXD",(0x43),5)) .. (Ap2[7]("AsXsAGXcfcAf",(0x43),5)) .. (Ap2[7]("AcXAAAXRXz",(0x43),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("GGGfeWGfsAtesbtcsARzWDtR",(0xaf),6))));
end
});
BuySharkmanKarateButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("YbfqsYDDGDcA",(0x4e),6)) .. (Ap2[7]("fefzsYGfGAcY",(0x4e),6)) .. (Ap2[7]("WsXDDRYWtz",(0x4e),6))),
Desc=((Ap2[7]("DARRAAzV",(0x83),4)) .. (Ap2[7]("GYeXeAee",(0x83),4)) .. (Ap2[7]("GsebeVeD",(0x83),4)) .. (Ap2[7]("GWGseAee",(0x83),4)) .. (Ap2[7]("GWGbeAee",(0x83),4))),
Callback=function()
(game:GetService(((Ap2[7]("fGYsYAYR",(0x83),4)) .. (Ap2[7]("AqYcfXYY",(0x83),4)) .. (Ap2[7]("YYYtfqYY",(0x83),4)) .. (Ap2[7]("AtARfXYz",(0x83),4)) .. (Ap2[7]("YY",(0x83),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("DGYefAeW",(0x4b),2)) .. (Ap2[7]("YVYVDGDG",(0x4b),2)) .. (Ap2[7]("DVfADGDX",(0x4b),2)) .. (Ap2[7]("YDfqfDDb",(0x4b),2)) .. (Ap2[7]("Dt",(0x4b),2))),((0x0==0x0)));
(game:GetService(((Ap2[7]("ffDWDADbGWessDsYet",(0xe1),6)) .. (Ap2[7]("fbDsDReDeRsteXsR",(0xe1),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("bectccbDWDbX",(0x4),4)) .. (Ap2[7]("ceRYRGWeRqVe",(0x4),4)) .. (Ap2[7]("RscWWARfWs",(0x4),4))));
end
});
if(((240*1643+2)%58)>=0x3a)then end
BuyElectricClawButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("YAYYWsWfDqGtDqzzbVsttReq",(0x1f),3))),
Desc=((Ap2[7]("GRzWcetRYG",(0xf0),5)) .. (Ap2[7]("fXYcYeYffX",(0xf0),5)) .. (Ap2[7]("ftYRfRYfYX",(0xf0),5)) .. (Ap2[7]("YbfGYeYfYX",(0xf0),5))),
Callback=function()
(game:GetService(((Ap2[7]("ADYAAzAG",(0x34),6)) .. (Ap2[7]("AbAYAVYb",(0x34),6)) .. (Ap2[7]("AbXDAqYt",(0x34),6)) .. (Ap2[7]("XzAYYbfY",(0x34),6)) .. (Ap2[7]("Yt",(0x34),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("ffbzRtfsRqWWqGAXVRVsVXzzVstYDq",(0x95),3))));
end
});
BuyDragonTalonButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("sqfVVAtWVWqGRAtGWsbsczWDtbVz",(0x5c),1))),
Desc=((Ap2[7]("GeqztRcqfAYVbqbWbtVG",(0x76),5)) .. (Ap2[7]("fDfqYefsfDfAVYbWbtbG",(0x76),5))),
Callback=function()
(game:GetService(((Ap2[7]("GDcbcbWfWWRe",(0xec),1)) .. (Ap2[7]("estVtcWWtAWA",(0xec),1)) .. (Ap2[7]("ectWtVWtWs",(0xec),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("eqGbGzesGYsbsVstsRDGezeseseW",(0xe8),5))));
end
});
if(((3504*517+1)%38)>=0x26)then end
BuyGodHumanButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("cYbfVccGVs",(0xc1),5)) .. (Ap2[7]("bRcXVAqztR",(0xc1),5)) .. (Ap2[7]("bXbVcYzRVV",(0xc1),5)) .. (Ap2[7]("cbbDqA",(0xc1),5))),
Desc=((Ap2[7]("tDqVGDDX",(0xc6),4)) .. (Ap2[7]("cGRfRDRc",(0xc6),4)) .. (Ap2[7]("cRRzWXRD",(0xc6),4)) .. (Ap2[7]("cqczRDRc",(0xc6),4)) .. (Ap2[7]("cqczRDRc",(0xc6),4))),
Callback=function()
(game:GetService(((Ap2[7]("qtXVAzffcs",(0x4d),3)) .. (Ap2[7]("ftcVGzsftD",(0x4d),3)) .. (Ap2[7]("etqbqqYYts",(0x4d),3)) .. (Ap2[7]("ffbD",(0x4d),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("YYfefAfXDDDzDWsRDzGRcD",(0x22),2))));
end
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x1f22) end
BuySanguineArtButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("GRfWczDYebWbtVczVfRGWGzY",(0xed),6))),
Desc=((Ap2[7]("VXsfcfftVW",(0xd7),2)) .. (Ap2[7]("qGVbqfqRzG",(0xd7),2)) .. (Ap2[7]("VGVbqsqGzV",(0xd7),2)) .. (Ap2[7]("VGVbqfqqzA",(0xd7),2))),
Callback=function()
(game:GetService(((Ap2[7]("tRceRfRAcs",(0xb2),6)) .. (Ap2[7]("tGtzRscVRt",(0xb2),6)) .. (Ap2[7]("tYcbRYWXct",(0xb2),6)) .. (Ap2[7]("RARb",(0xb2),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zebDVsztbcbWbGqRzGzszfVYqYzc",(0xa4),5))),((1<2)));
(game:GetService(((Ap2[7]("WYWeWeVGbGzbzfzAAV",(0x12),1)) .. (Ap2[7]("tDtXWYVeVqzqzGqX",(0x12),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("WetDcsWttctWtGRRWGWsWfcYRYWc",(0x4),5))));
end
});
SwordShopSection=pUAM.ShopTab:Section({
Title=((Ap2[7]("YsfeYV",(0x1d),5))),
TextXAlignment=((Ap2[7]("eXWWbGtV",(0xb6),3)))
});
if(((217*1428+2)%60)==0x33)then end
BuyCutlassButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("ADDVGcYsGseGVsRRWXWVbVbXbG",(0xf8),4))),
Desc=((Ap2[7]("zeqqztzczqXf",(0x16),4))),
Callback=function()
(game:GetService(((Ap2[7]("bGbebRbVVzzc",(0xad),2)) .. (Ap2[7]("WDVbVYVtVXqR",(0xad),2)) .. (Ap2[7]("bRbzVbVYVb",(0xad),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("DftAcqcfWcRGVq",(0xf1),1))),((Ap2[7]("qGbRfqcGfczqqX",(0x2b),3))));
end
});
BuyKatanaButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("fsDVDceGGWDqWbbqXYVDqDYA",(0xbe),6))),
Desc=((Ap2[7]("YXfXVYbWbtbG",(0x7c),5))),
Callback=function()
(game:GetService(((Ap2[7]("AVXzXcAYAR",(0x6b),4)) .. (Ap2[7]("XbAfXGAcAz",(0x6b),4)) .. (Ap2[7]("AbXXXRXbYY",(0x6b),4)) .. (Ap2[7]("XtXz",(0x6b),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zqtzbVRzsWbReR",(0xb1),3))),((Ap2[7]("DqDtGbGXeRts",(0x26),2))));
end
});
BuyIronMaceButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("ssYeYtcbVYqqAtfeGtDDfVGVeYcGtb",(0x53),1))),
Desc=((Ap2[7]("DsfqDXDqDzGDGc",(0x67),4))),
Callback=function()
(game:GetService(((Ap2[7]("AbXqXtAAAcYD",(0x6a),4)) .. (Ap2[7]("XVzzAfAcYzAf",(0x6a),4)) .. (Ap2[7]("zzXAAsAeAV",(0x6a),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("qtqcXAVzAtAVzf",(0x46),6))),((Ap2[7]("GzsWcftAbYctRcVtbW",(0xdc),1))));
end
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x29a9) end
BuyDualKatanaButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("zqRsWVqcWf",(0x73),5)) .. (Ap2[7]("ReGseGebee",(0x73),5)) .. (Ap2[7]("feGtsAsceW",(0x73),5)) .. (Ap2[7]("stsY",(0x73),5))),
Desc=((Ap2[7]("qDqVzezWXRAYXq",(0xd),6))),
Callback=function()
(game:GetService(((Ap2[7]("ecVczcYtDcYR",(0xf0),3)) .. (Ap2[7]("AtsRscscGtAc",(0xf0),3)) .. (Ap2[7]("AcDcfcftzc",(0xf0),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("zbbqbzXDVqzYqz",(0x3a),4))),((Ap2[7]("DbtqtztVzDtbVWVcbAzVqs",(0xea),1))));
end
});
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x71c6) end
BuyTripleKatanaButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("sYYffcsGfsfWVbzsqWXz",(0xb1),5)) .. (Ap2[7]("zezYWDVRqzzzqcqWqf",(0xb1),5))),
Desc=((Ap2[7]("YAbqVWzYqAzDts",(0xed),1))),
Callback=function()
(game:GetService(((Ap2[7]("bzqbfVsWRWGW",(0x81),3)) .. (Ap2[7]("WqDzWVYRWRet",(0x81),3)) .. (Ap2[7]("YbtVeRVRtt",(0x81),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("bVVbVDXeVVqtYY",(0x94),2))),((Ap2[7]("RfcVWARGWzVbXqVXVXVfqAVzXD",(0xa0),2))));
end
});
if(((2884*3892+6)%27)==0x3)then end
BuyPipeButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("cWRzWARAXRAbGXYYfYez",(0x70),6))),
Desc=((Ap2[7]("DADRGfGteGeqstsD",(0xa7),6))),
Callback=function()
(game:GetService(((Ap2[7]("VAVqVbVY",(0x77),6)) .. (Ap2[7]("VcbzVRqc",(0x77),6)) .. (Ap2[7]("VcbAVWqG",(0x77),6)) .. (Ap2[7]("bbbzqcqz",(0x77),6)) .. (Ap2[7]("qG",(0x77),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("cAcYRRttbAbecb",(0x9d),6))),((Ap2[7]("AVXcXsAs",(0x69),4))));
end
});
if(((280*2299+5)%52)==0x13)then end
BuyDualHeadedBladeButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("ssYeYtcbVYqq",(0x53),1)) .. (Ap2[7]("VWqsqDADDWAe",(0x53),1)) .. (Ap2[7]("zRzfqAAVXzsq",(0x53),1)) .. (Ap2[7]("VVzqqDAbXq",(0x53),1))),
Desc=((Ap2[7]("ebYYVXDsfDqRVtXz",(0xb2),3))),
Callback=function()
(game:GetService(((Ap2[7]("efDAeseecDcftYRYRb",(0xc1),1)) .. (Ap2[7]("GGssefeGtzcAtDWf",(0xc1),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("bWzVsqGfbYWDGG",(0x8e),3))),((Ap2[7]("VbWXbcbfXs",(0x1c),4)) .. (Ap2[7]("VtbXbcbWbz",(0x1c),4)) .. (Ap2[7]("WbXGqtbfVf",(0x1c),4)) .. (Ap2[7]("WbbX",(0x1c),4))));
end
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xd12d) end
BuyBisentoButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("eqbVbAWWqWzGsRDYeVsDeRtftG",(0x6c),1))),
Desc=((Ap2[7]("YeYzftfVDRGfGqeAezeW",(0xb0),6))),
Callback=function()
(game:GetService(((Ap2[7]("DRYGqVRsVV",(0x7),3)) .. (Ap2[7]("cRWGRVqsbq",(0x7),3)) .. (Ap2[7]("bRbDAbWebV",(0x7),3)) .. (Ap2[7]("Rstq",(0x7),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XAXYARztfAfeXb",(0x2d),6))),((Ap2[7]("XGGfGqDGsVsYce",(0xab),1))));
end
});
if(((1992*1817+5)%67)==0x27)then end
BuySoulCaneButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("tWtccVbYqbRsRGWYVGszsVGccscseR",(0xa6),2))),
Desc=((Ap2[7]("sXetsYsfstsV",(0x90),4))),
Callback=function()
(game:GetService(((Ap2[7]("VYAeAefGYGGbGfGAsV",(0x72),1)) .. (Ap2[7]("qDYXAYfefqGqGGDX",(0x72),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("eceRtYeXcccqsD",(0xc5),6))),((Ap2[7]("fDAVAbYRsWGVDDfbDR",(0x83),4))));
end
});
GunShopSection=pUAM.ShopTab:Section({
Title=((Ap2[7]("VcAqAG",(0x84),3))),
TextXAlignment=((Ap2[7]("cAReRqbq",(0xde),2)))
});
BuySlingshotButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("tAtGtscWctRtRbWtRtXqYXGDYefesf",(0x6c),6))),
Desc=((Ap2[7]("RGccRsRtRVWY",(0xc5),4))),
Callback=function()
(game:GetService(((Ap2[7]("RRWcbGVYVXbe",(0x83),6)) .. (Ap2[7]("WWRfWVbsVzVG",(0x83),6)) .. (Ap2[7]("WGbXbfVVqf",(0x83),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("VsqeVqAXqszYYb",(0x8a),2))),((Ap2[7]("ADAtARYqYWfWfzDWfW",(0xf),6))));
end
});
if Ap2[6](Ap2[10][2])~=273819350 then error(0xbf6a) end
BuyMusketButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("WszXzbbRzRXtsXDVGDeAebeY",(0x9b),4))),
Desc=((Ap2[7]("VeGzqXRtsYfR",(0x87),3))),
Callback=function()
(game:GetService(((Ap2[7]("beqYXRXAXcfX",(0x5e),1)) .. (Ap2[7]("zGzfAzXcffYs",(0x5e),1)) .. (Ap2[7]("zWzGAWXRXG",(0x5e),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("VbRqRzqDWqVYbz",(0x1a),4))),((Ap2[7]("XtDAeccXftqf",(0xc8),3))));
end
});
BuyFintlockButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("etbcVscfbVbAYtXsXAXWAefffffRfV",(0x3e),5))),
Desc=((Ap2[7]("tRcAcfRfReRbbX",(0x14),2))),
Callback=function()
(game:GetService(((Ap2[7]("XtfYYDfVYsYt",(0x51),5)) .. (Ap2[7]("fWYffAfGAVfz",(0x51),5)) .. (Ap2[7]("fGYGfGfeYW",(0x51),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("AcqWqbYAzWXzXb",(0x57),4))),((Ap2[7]("fYAAAcAcAtYGYsftfG",(0x74),4))));
end
});
BuyRefinedFintlockButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("RfWGqcWWbWXt",(0xd7),6)) .. (Ap2[7]("GteReqsDsbsY",(0xd7),6)) .. (Ap2[7]("eseReqGDfstD",(0xd7),6)) .. (Ap2[7]("sXsAtetb",(0xd7),6))),
Desc=((Ap2[7]("GsGqeGsXsfsDtV",(0x47),2))),
Callback=function()
(game:GetService(((Ap2[7]("seeteYeWsfsqtGsstW",(0xc4),4)) .. (Ap2[7]("eDsRGqeteRtXszte",(0xc4),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("ztbfWWzsGVeeWb",(0x67),3))),((Ap2[7]("qAqWzfXV",(0x99),2)) .. (Ap2[7]("YRqVzfzA",(0x99),2)) .. (Ap2[7]("VeqfqzAc",(0x99),2)) .. (Ap2[7]("Vzqqqczf",(0x99),2))));
end
});
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x8670) end
BuyCanonButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("tGbeAWYbtAGXfReGtGDYYqWb",(0xcd),3))),
Desc=((Ap2[7]("WDtfDRVXVtRssqsD",(0xc9),3))),
Callback=function()
(game:GetService(((Ap2[7]("AqAefXfGfefRfVDzec",(0x3d),2)) .. (Ap2[7]("YGYRfsYVfsfceAGs",(0x3d),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("bbVWVfXGVbqsYA",(0x95),2))),((Ap2[7]("GzebcVWRYWYR",(0xe1),3))));
end
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xd796) end
BuyKabuchaButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("csbebtWbzYtqsRDGsGszcqcttY",(0x73),1))),
Desc=((Ap2[7]("sDVVDDfXcVRsRfRVWY",(0xb6),4))),
Callback=function()
(game:GetService(((Ap2[7]("AAYcAzYRfcDGGYGXDe",(0x3),6)) .. (Ap2[7]("ARYGYtDYDtGefqGt",(0x3),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("ARfcffYbYsYW",(0x52),5)) .. (Ap2[7]("fVfDYXYWAqYb",(0x52),5)) .. (Ap2[7]("YzfDYXYW",(0x52),5))),((Ap2[7]("WAWGWsbWbtVtVbqtVt",(0x72),6))),((Ap2[7]("be",(0xfb),1))));
(game:GetService(((Ap2[7]("bVzszGADXY",(0x53),1)) .. (Ap2[7]("zbzfzAAVXz",(0x53),1)) .. (Ap2[7]("bbqeqRXRXR",(0x53),1)) .. (Ap2[7]("ztzs",(0x53),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("tbRVVGbDzAqzqGAY",(0x24),1)) .. (Ap2[7]("WbRGqebYqVqbzYAs",(0x24),1))),((Ap2[7]("fVXsXAXWXGYbfDfeYY",(0x47),5))),((Ap2[7]("Yq",(0xfb),6))));
end
});
if(((1085*1681+2)%26)>=0x1a)then end
StatsShopSection=pUAM.ShopTab:Section({
Title=((Ap2[7]("VWReRGAffbVb",(0x4d),3))),
TextXAlignment=((Ap2[7]("GVGteXGX",(0xf3),6)))
});
if(((3350*744+4)%22)>=0x16)then end
ResetStatsShopButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("ebcXDGAebsYzGcbqXcXADfXf",(0x62),3))),
Desc=((Ap2[7]("tRcfRARAWXYXAXsWqt",(0x55),6))),
Callback=function()
(game:GetService(((Ap2[7]("tctAcWRXRARGRtWRVD",(0xd2),2)) .. (Ap2[7]("cXcGRYctRYRDbbbY",(0xd2),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("WzcRRRRVRRWt",(0xfd),4)) .. (Ap2[7]("cbRGccRbbfWG",(0xfd),4)) .. (Ap2[7]("tRRGccRb",(0xfd),4))),((Ap2[7]("cDcAcARsRzbc",(0xdd),2))),((Ap2[7]("cz",(0x73),3))));
(game:GetService(((Ap2[7]("ttsRsDsV",(0xd6),4)) .. (Ap2[7]("sAsbtfsG",(0xd6),4)) .. (Ap2[7]("sGsWcAsG",(0xd6),4)) .. (Ap2[7]("eWeVtftY",(0xd6),4)) .. (Ap2[7]("sG",(0xd6),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("RXWfWVWRWVWAWGRb",(0xd),5)) .. (Ap2[7]("cXWWtqWbRAWYRYRc",(0xd),5))),((Ap2[7]("ARAsAsYVfGDz",(0x57),2))),((Ap2[7]("Aq",(0x68),5))));
end
});
RandomRaceShopButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("qVqbRDXDzAWtqbAAbqYbYtqX",(0x2f),2))),
Desc=((Ap2[7]("VXeWzbzeGAscstXWAq",(0x5c),1))),
Callback=function()
(game:GetService(((Ap2[7]("bqVAqfzV",(0xa9),2)) .. (Ap2[7]("beqXqGqe",(0xa9),2)) .. (Ap2[7]("beqqqDqR",(0xa9),2)) .. (Ap2[7]("VfqXVeqX",(0xa9),2)) .. (Ap2[7]("qR",(0xa9),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XVqtztzW",(0x4b),4)) .. (Ap2[7]("qDzYzDzV",(0x4b),4)) .. (Ap2[7]("VVzXXszc",(0x4b),4)) .. (Ap2[7]("VtzfqszR",(0x4b),4))),((Ap2[7]("GReXsXcXcXcG",(0x7a),5))),((Ap2[7]("Vb",(0x4c),6))));
(game:GetService(((Ap2[7]("tGttcRWD",(0xf2),2)) .. (Ap2[7]("sVcscbcV",(0xf2),2)) .. (Ap2[7]("sVRGcWRA",(0xf2),2)) .. (Ap2[7]("tRcstVcs",(0xf2),2)) .. (Ap2[7]("RA",(0xf2),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("YefWYWGqGWDA",(0x8e),1)) .. (Ap2[7]("XAfeftGceYDe",(0x8e),1)) .. (Ap2[7]("AffeftGc",(0x8e),1))),((Ap2[7]("bsVXVbqtqDVR",(0x6f),6))),((Ap2[7]("tt",(0x38),1))));
end
});
AccessoriesShopSection=pUAM.ShopTab:Section({
Title=((Ap2[7]("sXWcWftfVRzA",(0x55),4))),
TextXAlignment=((Ap2[7]("eDsqetsG",(0xca),1)))
});
if(((2763*2165+5)%80)==0x49)then end
BuyBlackCapeButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("DXfqARGtGtYW",(0xe5),2)) .. (Ap2[7]("VXtbcWRDRXVA",(0xe5),2)) .. (Ap2[7]("cccGRWVX",(0xe5),2))),
Desc=((Ap2[7]("DXGDeqsseteGeY",(0x4c),5))),
Callback=function()
(game:GetService(((Ap2[7]("eRDqeqsVeVcD",(0xba),1)) .. (Ap2[7]("GcGzsWsGGstf",(0xba),1)) .. (Ap2[7]("GsGcszseeA",(0xba),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("VRzqXsftAXfYYs",(0x5a),1))),((Ap2[7]("WttAtAWXRVccqzzqqYqX",(0xf8),1))));
end
});
if(((2197*3949+2)%72)==0x4)then end
BuySwordsmanHatButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("XzqAzAYq",(0xb1),6)) .. (Ap2[7]("RYtsqVzz",(0xb1),6)) .. (Ap2[7]("cqctRzWG",(0xb1),6)) .. (Ap2[7]("DWRYcqWf",(0xb1),6)) .. (Ap2[7]("Rtcqtq",(0xb1),6))),
Desc=((Ap2[7]("zfzWtttXtzReWcDb",(0x1b),1))),
Callback=function()
(game:GetService(((Ap2[7]("RtcRcDcVRGWXWsRcWV",(0xf6),4)) .. (Ap2[7]("ceRbcXcRcbWYWAWt",(0xf6),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XWXbYDXYfWDXAe",(0x23),6))),((Ap2[7]("qtYcDWGVXcecVcRtecctWcRtGR",(0x90),3))));
end
});
BuyTomoeRingButton=pUAM.ShopTab:Button({
Title=((Ap2[7]("WXqczGbf",(0x94),4)) .. (Ap2[7]("VzqVDqft",(0x94),4)) .. (Ap2[7]("YWYqfVts",(0x94),4)) .. (Ap2[7]("DefDfDDX",(0x94),4))),
Desc=((Ap2[7]("XDDGteXeXXDAVYtY",(0x3f),3))),
Callback=function()
(game:GetService(((Ap2[7]("ADYefXGAGfGDGGDGDW",(0xdb),5)) .. (Ap2[7]("YYAXfDGYDtGeGfGD",(0xdb),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("tcGWGbcAeWszsb",(0xc7),4))),((Ap2[7]("RDtbWWReVctzzXzbqeAb",(0x2),1))));
end
});
CombatTabSection=pUAM.CombatTab:Section({
Title=((Ap2[7]("cttztGscsVcD",(0x5),3))),
TextXAlignment=((Ap2[7]("tDsXsDeW",(0xcc),4)))
});
PlayerInServerTotalParagraph=pUAM.CombatTab:Paragraph({
Title=((Ap2[7]("DAfqcXeReWRWsteebt",(0x16),6)) .. (Ap2[7]("DAfWcXGGDsRWGbsDbs",(0x16),6))),
Desc=((Ap2[7]("sG",(0x53),2)))
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xe155) end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
for x8y,sGO in pairs((game:GetService(((Ap2[7]("RYtftVcXtfcAcf",(0x5),5))))):GetPlayers())do
if x8y==(0x366-0x35a)then
PlayerInServerTotalParagraph:SetDesc(x8y..((Ap2[7]("cXcffY",(0xcf),3)))..((Ap2[7]("esez",(0x58),2)))..((Ap2[7]("bctAczWRqe",(0xea),2))));
elseif x8y==(0x373-0x372)then
PlayerInServerTotalParagraph:SetDesc(x8y..((Ap2[7]("YXAeYR",(0x3c),4)))..((Ap2[7]("GsGz",(0xc9),6))));
else
PlayerInServerTotalParagraph:SetDesc(x8y..((Ap2[7]("qYVRzX",(0xe8),2)))..((Ap2[7]("sfXV",(0xdd),5))));
end
end
end);
end
end);
if(((3811*126+5)%16)==0x5)then end
local PL5={};
for tbHN,hMzk in pairs((game:GetService(((Ap2[7]("sYsfsVeXsfeAef",(0xed),5))))):GetChildren())do
table.insert(PL5,hMzk.Name);
end
if(((3649*71+1)%35)==0xf)then end
SelectedPlayerDropdown=pUAM.CombatTab:Dropdown({
Title=((Ap2[7]("tttcbccetDqeWAcbXXRbRbAq",(0xc2),6))),
Values=PL5,
Value=tostring(PL5[(0x23-0x22)]),
Callback=function(fLGoK)
_G.SelectedPlayer=fLGoK;
end
});
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xff80) end
RefreshPlayerButton=pUAM.CombatTab:Button({
Title=((Ap2[7]("eszVVzWV",(0x70),1)) .. (Ap2[7]("ADbGtzVG",(0x70),1)) .. (Ap2[7]("YWcXbeqV",(0x70),1)) .. (Ap2[7]("eszVzzWf",(0x70),1)) .. (Ap2[7]("YfVV",(0x70),1))),
Callback=function()
PL5={};
for c0c,DjB in pairs((game:GetService(((Ap2[7]("DtscsfseecsWsG",(0x72),5))))):GetChildren())do
table.insert(PL5,DjB.Name);
end
SelectedPlayerDropdown:Refresh(PL5);
end
});
if(((1409*3077+3)%44)>=0x2c)then end
SpectatePlayerToggle=pUAM.CombatTab:Toggle({
Title=((Ap2[7]("RYqXbeRDcARDVzWWcWbRtYcz",(0x59),5))),
Value=((0x0==0x1)),
Callback=function(_Spxs)
SpectatePlys=_Spxs;
repeat
wait((0.1*1.0));
(game:GetService(((Ap2[7]("eRsAstcXcbcVRVWfRD",(0xaa),6))))).Camera.CameraSubject=
((game:GetService(((Ap2[7]("YDAVXzAYXVAsAA",(0xc4),5))))):FindFirstChild(_G.SelectedPlayer)).Character.Humanoid;
until SpectatePlys==((not(0x0==0x0)))or(not(game:GetService(((Ap2[7]("DADcDGeYGfesGD",(0xf3),6))))):FindFirstChild(_G.SelectedPlayer));
(game:GetService(((Ap2[7]("AqYGYbDDGXGAeAesGt",(0xf6),6))))).Camera.CameraSubject=
(game:GetService(((Ap2[7]("DRGYeeGcstsDcs",(0x11),2))))).LocalPlayer.Character.Humanoid;
end
});
TeleportToPlayerToggle=pUAM.CombatTab:Toggle({
Title=((Ap2[7]("sWRtbctGzfzscGzWVDRGXfqVWezYqz",(0x5b),4))),
Value=((0x0==0x1)),
Callback=function(_l06z)
_G.TeleportToPlayer=value;
pcall(function()
if _G.TeleportToPlayer then
repeat
TweenPlayer((game:GetService(((Ap2[7]("esDqVDXbRYXWqf",(0x19),3)))))[_G.SelectedPlayer].Character.HumanoidRootPart.CFrame);
wait();
until _G.TeleportToPlayer==(((1+1)==0x1))or
(not(game:GetService(((Ap2[7]("WfcbRbccWYRRRq",(0xff),4))))):FindFirstChild(_G.SelectedPlayer));
end
StopTween(_G.TeleportToPlayer);
end);
end
});
local UJtm={};
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xf1c3) end
if World1 then
UJtm={((Ap2[7]("sRtAtWRqcqcWRsbX",(0xe1),2))),((Ap2[7]("DWeYsYcDcDcY",(0x7b),5))),((Ap2[7]("DVfeDXDGDYDqctecGfGXGq",(0x96),4))),((Ap2[7]("GAYWfsDfDfDz",(0x97),4))),((Ap2[7]("zfYeqVeXcseRbYGXRWqzDGVcfzGA",(0xab),3))),((Ap2[7]("eGebetszsReY",(0xd9),6))),((Ap2[7]("WRRDRtRGXAVVWtbDVDbbVW",(0x9),4))),
((Ap2[7]("WVWebXzXVtVeqYqXztAf",(0x98),2))),((Ap2[7]("bcqtqtqqXVXtAVXXAz",(0x39),5))),((Ap2[7]("zDYWYVDWzczsDDYAzGRqbVtt",(0x42),3))),((Ap2[7]("qXbVqXRbfeXAXcfcYGGRAAAe",(0x3f),1))),((Ap2[7]("ttRYeGeYsesYsYRfVftAceWG",(0xf0),2))),((Ap2[7]("tcsARtYAqtqY",(0x18),3))),((Ap2[7]("ebGVGbGWebWYtAsfsGsRtRtccX",(0xb5),4))),
((Ap2[7]("zWbGbbbX",(0x27),5)) .. (Ap2[7]("VbtWzzbD",(0x27),5)) .. (Ap2[7]("VRbqVRtG",(0x27),5)) .. (Ap2[7]("qsVtbDbD",(0x27),5)) .. (Ap2[7]("bXbz",(0x27),5))),((Ap2[7]("WRtXcsWWWbVRbsbzWDbDAfAcAc",(0xf6),1))),((Ap2[7]("sVDfDcDWDcfzDqsescsq",(0x67),5))),((Ap2[7]("fAXVDcAGsXYzYVtGqAGz",(0x74),3)))};
elseif World2 then
UJtm={((Ap2[7]("GWeRcXbtctRzRsVA",(0xe3),1))),((Ap2[7]("efezsGccVftetqczcVVX",(0xe2),2))),((Ap2[7]("DceAtAtVzctVbVVsbD",(0xe5),1))),((Ap2[7]("VqqsAzAb",(0x5a),1)) .. (Ap2[7]("zAqGAcAq",(0x5a),1)) .. (Ap2[7]("WtbeAzAz",(0x5a),1)) .. (Ap2[7]("qWqYAAAz",(0x5a),1))),((Ap2[7]("AbzWXWXDXVXVAcAeeRfVYGYRfA",(0x5e),4))),((Ap2[7]("YcGcXccRsVGcRcecGtbW",(0x40),3))),((Ap2[7]("YYWbssYXsWYGsV",(0xe6),3))),
((Ap2[7]("zRVfVWVVVqqfqezszt",(0x39),4))),((Ap2[7]("VYXVGDGzbsVfcbRfVRtGYbRsXV",(0x57),3))),((Ap2[7]("GYtqtfzz",(0xec),1)) .. (Ap2[7]("GGcstfRt",(0xec),1)) .. (Ap2[7]("YeWDtfRR",(0xec),1)) .. (Ap2[7]("ettVtVWe",(0xec),1)) .. (Ap2[7]("et",(0xec),1))),((Ap2[7]("RztzcWRfzfVXWbRtbeWRbV",(0xfb),4))),((Ap2[7]("GsYRfYfeDcDzcteRGRGqGb",(0x96),4))),((Ap2[7]("tVtVtbcDRVVYzbWqbsqt",(0xc7),2))),
((Ap2[7]("ARzeztXt",(0x5c),4)) .. (Ap2[7]("zAzAzeXR",(0x5c),4)) .. (Ap2[7]("zYDGYAzb",(0x5c),4)) .. (Ap2[7]("zDXDzbXW",(0x5c),4))),((Ap2[7]("GVDtGsAYGXeqtzYsDGsAqqfc",(0x93),3))),((Ap2[7]("cbtfqeWVfAXGAqfXtDttDRDGWtszRX",(0x8b),3)))};
elseif World3 then
UJtm={((Ap2[7]("RstetRcYWsWDWe",(0x89),5))),((Ap2[7]("qRVtbebGtqzzbsVYbb",(0x21),5))),((Ap2[7]("qDqWqGXRDGztAYAGXzDA",(0x70),2))),((Ap2[7]("DzDqGeezcD",(0x21),2)) .. (Ap2[7]("cWGDsRWXsY",(0x21),2)) .. (Ap2[7]("etRYeDettf",(0x21),2)) .. (Ap2[7]("ezsY",(0x21),2))),((Ap2[7]("AzXtXtAYYVARAA",(0x68),4))),((Ap2[7]("YtYDfqYGfGsAXsftYDYDYbGW",(0x4e),5))),
((Ap2[7]("scGtGReVGzezezsWbsctsbtDtscDRX",(0xbb),4))),((Ap2[7]("beqXXAXcYqYtYDAfeGstsztWcqtX",(0x64),1))),((Ap2[7]("scsbseRbVectRAbY",(0xed),2)) .. (Ap2[7]("sesftstftfWDqDcq",(0xed),2))),((Ap2[7]("ftfGDcDGDGseReGcGzeVtAtDRX",(0x8),2))),((Ap2[7]("sAtDtXcDRDtfefWAbXWzRR",(0x90),6))),
((Ap2[7]("RctttstqWzzWcAReWqRqRYRV",(0x9),5))),((Ap2[7]("qAzqzYzVqzWfVczqqeqeqRqG",(0xad),5))),((Ap2[7]("bbVDVcqfzXzRVVWsXcADAWXz",(0x3c),6))),((Ap2[7]("GqeGsGseeAeGYtDAeVcGcf",(0xf1),5)))};
end
if(((1949*3248+5)%68)==0x2a)then end
SelectedTeleportIslandDropdown=pUAM.TeleportTab:Dropdown({
Title=((Ap2[7]("qDcbWAqqcDscAGDzfAGzYsXc",(0x68),3))),
Values=UJtm,
Value=UJtm[(0x32e-0x32d)],
Callback=function(Z2m)
_G.SelectIsland=Z2m;
end
});
if(((3811*231+2)%24)>=0x18)then end
AutoTeleportToIslandToggle=pUAM.TeleportTab:Toggle({
Title=((Ap2[7]("VqVcAeVGzGfAXtqGDzzAzceWYWGXtA",(0x5a),6))),
Value=((2<1)),
Callback=function(UVZ)
_G.TeleportIsland=UVZ;
if _G.TeleportIsland then
repeat
wait();
if _G.SelectIsland==((Ap2[7]("XsYRGtDVGAeeeqcc",(0xa2),1)))then
TweenPlayer(CFrame.new((979.79895019531*1.0),(16.516613006592+0x1-0x1),(1429.0466308594+0x0)));
elseif _G.SelectIsland==((Ap2[7]("sfGXGesqeDct",(0xb4),1)))then
TweenPlayer(CFrame.new(-(2566.4296875+0x1-0x1),(6.8556680679321+0x0),(2045.2561035156*1.0)));
elseif _G.SelectIsland==((Ap2[7]("VVqzzXVqWfXAAAAYAWYcAe",(0x2e),6)))then
TweenPlayer(CFrame.new(-(690.33081054688+0x1-0x1),(15.09425163269+0x0),(1582.2380371094+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("ADYqfefYfqYR",(0xcf),5)))then
TweenPlayer(CFrame.new(-(1612.7957763672+0x0),(36.852081298828+0x1-0x1),(149.12843322754+0x0)));
elseif _G.SelectIsland==((Ap2[7]("eGqWAAWsAVVfbRAWVGRRDAqeWVcX",(0x6a),3)))then
TweenPlayer(CFrame.new(-(1181.3093261719+0x1-0x1),(4.7514905929565*1.0),(3803.5456542969*1.0)));
elseif _G.SelectIsland==((Ap2[7]("RXbbWcbDRAWz",(0x4),3)))then
TweenPlayer(CFrame.new((944.15789794922+0x1-0x1),(20.919729232788+0x1-0x1),(4373.3002929688+0x0)));
elseif _G.SelectIsland==((Ap2[7]("fffXDDDXDXsARAGAeXettR",(0x1b),2)))then
TweenPlayer(CFrame.new((1347.8067626953+0x1-0x1),(104.66806030273*1.0),-(1319.7370605469*1.0)));
elseif _G.SelectIsland==((Ap2[7]("RcRYRbVbbDbYbqbbqDzz",(0xac),2)))then
TweenPlayer(CFrame.new(-(4914.8212890625+0x1-0x1),(50.963626861572+0x1-0x1),(4281.0278320313+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("qczRzfXRAfAtAqYRXs",(0x33),6)))then
TweenPlayer(CFrame.new(-(1427.6203613281*1.0),(7.2881078720093+0x1-0x1),-(2792.7722167969+0x0)));
elseif _G.SelectIsland==((Ap2[7]("cGRtWccVzfbDVtVXbXbzttcD",(0x9b),5)))then
TweenPlayer(CFrame.new(-(4869.1025390625*1.0),(733.46051025391*1.0),-(2667.0180664063*1.0)));
elseif _G.SelectIsland==((Ap2[7]("GssXfffXDDDXDXsARADzeDtf",(0x22),2)))then
(game:GetService(((Ap2[7]("sARVqcYDDAYq",(0xf4),3)) .. (Ap2[7]("XXXqecsGGXAV",(0xf4),3)) .. (Ap2[7]("eVGcfGfXzV",(0xf4),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("bWVYqeqYzbXsXRqRYYYRYGfqDfDXGe",(0x13),6))),Vector3.new(
-(4607.82275*1.0),(872.54248+0x0),-(1667.55688*1.0)));
elseif _G.SelectIsland==((Ap2[7]("YffVXXzVAAXVXVfqeqAbfAGX",(0x55),2)))then
(game:GetService(((Ap2[7]("tYRebebGzG",(0x22),1)) .. (Ap2[7]("WfRYbYbbzt",(0x22),1)) .. (Ap2[7]("tfWsVcVWzV",(0x22),1)) .. (Ap2[7]("WsRe",(0x22),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("ceWYWWbtVGVXqYbbAYAWAXfDYeGtDW",(0xe),1))),Vector3.new(
-(7894.6176757813+0x0),(5547.1416015625+0x0),-(380.29119873047+0x0)));
elseif _G.SelectIsland==((Ap2[7]("XYfVYGfRYcYV",(0xd5),5)))then
TweenPlayer(CFrame.new((4875.330078125+0x0),(5.6519818305969+0x1-0x1),(734.85021972656+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("WDWcbebYbcVfqVYRzXqWztXGYX",(0x8b),2)))then
TweenPlayer(CFrame.new(-(5247.7163085938+0x0),(12.883934020996*1.0),(8504.96875+0x0)));
elseif _G.SelectIsland==((Ap2[7]("VAYbYtfXDfff",(0x19),6)) .. (Ap2[7]("VAYbYtDXfefG",(0x19),6)) .. (Ap2[7]("AGYtYDftDtYs",(0x19),6)))then
(game:GetService(((Ap2[7]("cVDfsWff",(0xe9),3)) .. (Ap2[7]("AbGYAWtX",(0xe9),3)) .. (Ap2[7]("AbsAeWDX",(0xe9),3)) .. (Ap2[7]("YVGYXRqX",(0xe9),3)) .. (Ap2[7]("DX",(0xe9),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XRAXXfARXcARAYYeXqYcYtfefRfYYW",(0x42),5))),Vector3.new(
(61163.8515625+0x0),(11.6796875+0x0),(1819.7841796875*1.0)));
elseif _G.SelectIsland==((Ap2[7]("btqDzVqWzeAqAGAsGefXAcAcAf",(0x37),5)))then
TweenPlayer(CFrame.new((5127.1284179688*1.0),(59.501365661621+0x1-0x1),(4105.4458007813*1.0)));
elseif _G.SelectIsland==((Ap2[7]("WfstDAbGXWtDWVcYYWqf",(0x29),3)))then
TweenPlayer(CFrame.new(-(1442.16553*1.0),(29.8788261+0x0),-(28.3547478*1.0)));
elseif _G.SelectIsland==((Ap2[7]("bGVtVDqtztVsWsXYAtzz",(0x45),6)))then
TweenPlayer(CFrame.new(-(2850.20068+0x0),(7.39224768+0x0),(5354.99268*1.0)));
elseif _G.SelectIsland==((Ap2[7]("YRfDftYfXcGsefGt",(0xf3),6)))then
TweenPlayer(CFrame.new(-(380.47927856445+0x1-0x1),(77.220390319824+0x0),(255.82550048828+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("qXVAbcqqqqWsbsqAqAzz",(0xab),5)))then
TweenPlayer(CFrame.new(-(11.311455726624+0x0),(29.276733398438*1.0),(2771.5224609375+0x0)));
elseif _G.SelectIsland==((Ap2[7]("cWRtWqcesqVYqYVRbe",(0x75),6)))then
TweenPlayer(CFrame.new((3780.0302734375+0x0),(22.652164459229+0x1-0x1),-(3498.5859375*1.0)));
elseif _G.SelectIsland==((Ap2[7]("ReWAWWWRWVWz",(0x8e),5)) .. (Ap2[7]("tsWYzRcRWGWz",(0x8e),5)) .. (Ap2[7]("cfWDWGWc",(0x8e),5)))then
TweenPlayer(CFrame.new(-(483.73370361328+0x0),(332.0383605957+0x1-0x1),(595.32708740234*1.0)));
elseif _G.SelectIsland==((Ap2[7]("AbYsfXAbzfDWDbGbeXeVeRsqeA",(0xdc),6)))then
TweenPlayer(CFrame.new((2284.4140625+0x0),(15.152037620544*1.0),(875.72534179688+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("AWzGXsXbXtGWYeAeAbYR",(0x5e),4)))then
TweenPlayer(CFrame.new(-(2448.5300292969*1.0),(73.016105651855+0x0),-(3210.6306152344+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("ccsYeRRDAbesVb",(0x47),3)))then
TweenPlayer(CFrame.new((424.12698364258+0x0),(211.16171264648+0x0),-(427.54049682617+0x0)));
elseif _G.SelectIsland==((Ap2[7]("eVDeDqGXGAGeGceReW",(0xac),4)))then
TweenPlayer(CFrame.new(-(1503.6224365234*1.0),(219.7956237793*1.0),(1369.3101806641+0x0)));
elseif _G.SelectIsland==((Ap2[7]("WfRfRRWRWtbAXWqsbYbqVqVeqG",(0x9),4)))then
TweenPlayer(CFrame.new(-(5622.033203125*1.0),(492.19604492188+0x1-0x1),-(781.78552246094+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("bXRYRzXfVG",(0x10),4)) .. (Ap2[7]("ReRRRsXfVW",(0x10),4)) .. (Ap2[7]("RGRDWXRzbs",(0x10),4)) .. (Ap2[7]("RWRW",(0x10),4)))then
TweenPlayer(CFrame.new((753.14288330078+0x1-0x1),(408.23559570313+0x0),-(5274.6147460938+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("fqAqXeXqDYAsfVYffsYAfD",(0x47),5)))then
TweenPlayer(CFrame.new(-(6127.654296875+0x1-0x1),(15.951762199402+0x1-0x1),-(5040.2861328125*1.0)));
elseif _G.SelectIsland==((Ap2[7]("RfsesqtYcGcWqDWeReRRRt",(0xe2),4)))then
TweenPlayer(CFrame.new((923.40197753906*1.0),(125.05712890625+0x0),(32885.875+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("bAAtXWDAAsYeDcGcDbse",(0x6a),1)))then
TweenPlayer(CFrame.new((6148.4116210938*1.0),(294.38687133789*1.0),-(6741.1166992188+0x0)));
elseif _G.SelectIsland==((Ap2[7]("YtXDARXY",(0x47),5)) .. (Ap2[7]("XAAzAbXX",(0x47),5)) .. (Ap2[7]("XXDWYAAe",(0x47),5)) .. (Ap2[7]("XYXRXeXA",(0x47),5)))then
TweenPlayer(CFrame.new(-(3032.7641601563+0x1-0x1),(317.89672851563+0x1-0x1),-(10075.373046875*1.0)));
elseif _G.SelectIsland==((Ap2[7]("bWbtVbVtVtXcfczXztzWXYYs",(0x7c),2)))then
TweenPlayer(CFrame.new((4816.8618164063+0x0),(8.4599885940552+0x1-0x1),(2863.8195800781*1.0)));
elseif _G.SelectIsland==((Ap2[7]("bXVfbzqfzfVYWYADXzXXVeYtfefRYs",(0x1d),6)))then
TweenPlayer(CFrame.new(-(288.74060058594*1.0),(49326.31640625+0x1-0x1),-(35248.59375+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("zYzczfAtGfXeYXYfAVDz",(0x62),2)))then
TweenPlayer(CFrame.new((2681.2736816406*1.0),(1682.8092041016+0x0),-(7190.9853515625*1.0)));
elseif _G.SelectIsland==((Ap2[7]("esDXeVezsDsX",(0x6c),5)) .. (Ap2[7]("XDeqsXfWDbsV",(0x6c),5)) .. (Ap2[7]("DAXADVsqsc",(0x6c),5)))then
(game:GetService(((Ap2[7]("RsDtfWsVzzDARYcGbD",(0x1e),3)) .. (Ap2[7]("GcGWGVDqsAqYzeRs",(0x1e),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("YsYVDRGWDDessfWztfcDRARsVsbzzR",(0x9d),1))),Vector3.new(
-(5083.26025390625+0x1-0x1),(314.6056823730469+0x1-0x1),-(3175.673095703125*1.0)));
elseif _G.SelectIsland==((Ap2[7]("efGqDzeqsbtXeV",(0xd7),6)))then
TweenPlayer(CFrame.new(-(260.65557861328+0x1-0x1),(49325.8046875+0x0),-(35253.5703125+0x0)));
elseif _G.SelectIsland==((Ap2[7]("RqbXbARztDqAqtqqVt",(0x6f),6)))then
TweenPlayer(CFrame.new(-(290.7376708984375+0x0),(6.729952812194824+0x1-0x1),(5343.5537109375+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("GVsAczcbtXzDtqbcbAbAzVqY",(0xdd),1)))then
TweenPlayer(CFrame.new((5291.24951*1.0),(1005.4433*1.0),(393.762421*1.0),(0.994222522+0x0),(9.45717726e-9+0x1-0x1),
-(0.10733854+0x0),-(7.08227299e-9+0x1-0x1),(0x1eb-0x1ea),(2.25065655e-8*1.0),(0.10733854+0x0),-(2.16163336e-8+0x0),
(0.994222522+0x0)));
elseif _G.SelectIsland==((Ap2[7]("GeezccttRtReRbVYttbzzWzfXXXWfz",(0xe2),1)))then
TweenPlayer(CFrame.new(-(13274.528320313*1.0),(531.82073974609+0x0),-(7579.22265625+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("qDqRzszDXXADYz",(0x7c),2)))then
(game:GetService(((Ap2[7]("YAYVfRftYq",(0x1b),6)) .. (Ap2[7]("AbYefqfDfz",(0x1b),6)) .. (Ap2[7]("AcfffcDsYz",(0x1b),6)) .. (Ap2[7]("ftDf",(0x1b),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("sGczcbcGWeWGbVqczAqezsAcXGfVfD",(0xeb),1))),Vector3.new(
-(12471.169921875+0x1-0x1),(374.94024658203+0x1-0x1),-(7551.677734375*1.0)));
elseif _G.SelectIsland==((Ap2[7]("czczcqReWzqDXqVAVsbzVbVbzsAs",(0x99),2)))then
TweenPlayer(CFrame.new(-(9515.3720703125+0x0),(164.00624084473+0x1-0x1),(5786.0610351562*1.0)));
elseif _G.SelectIsland==((Ap2[7]("eqDtYqsbtfsY",(0xce),6)) .. (Ap2[7]("ezDqYqtDtAtq",(0xce),6)) .. (Ap2[7]("sYtGtAcG",(0xce),6)))then
TweenPlayer(CFrame.new(-(902.56817626953+0x1-0x1),(79.93204498291*1.0),-(10988.84765625+0x0)));
elseif _G.SelectIsland==((Ap2[7]("ftfqYzYzDAGffRDDsfcztsWsRt",(0x8a),1)))then
TweenPlayer(CFrame.new(-(2062.7475585938*1.0),(50.473892211914+0x1-0x1),-(10232.568359375+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("cVWXRzVYtRVDqfqzAsXsft",(0x14),1)))then
TweenPlayer(CFrame.new(-(1884.7747802734375+0x1-0x1),(19.327526092529297+0x0),-(11666.8974609375*1.0)));
elseif _G.SelectIsland==((Ap2[7]("ctcGRcRGRGVeXebbbGVtVfXe",(0xaf),2)))then
TweenPlayer(CFrame.new((87.94276428222656+0x1-0x1),(73.55451202392578*1.0),-(12319.46484375+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("XzYtYtYsfcAVsfDDGtGXDXDz",(0x58),5)))then
TweenPlayer(CFrame.new(-(1014.4241943359375+0x1-0x1),(149.11068725585938+0x0),-(14555.962890625+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("cDcbRsRVWXWeqfAcVsVbqGXA",(0xa3),2)))then
TweenPlayer(CFrame.new(-(16218.6826+0x1-0x1),(9.08636189+0x0),(445.618408*1.0),-(0.0610186495+0x1-0x1),(1.10512588e-9*1.0),
-(0.99813664+0x0),-(1.83458475e-8+0x1-0x1),(0x364-0x363),(2.22871765e-9*1.0),(0.99813664*1.0),(1.84476558e-8*1.0),
-(0.0610186495+0x1-0x1)));
elseif _G.SelectIsland==((Ap2[7]("sADtGqGVGReXWfcDeqstst",(0xb1),4)))then
TweenPlayer(CFrame.new((5743.31934+0x0),(1206.90991+0x0),(936.011047+0x0),(0.475779682+0x1-0x1),-(3.66404773e-9+0x1-0x1),
-(0.879564524*1.0),(2.54969592e-8*1.0),(0x10-0xf),(9.62622693e-9*1.0),(0.879564524+0x1-0x1),-(2.7006184e-8+0x1-0x1),
(0.475779682+0x1-0x1)));
end
until not _G.TeleportIsland;
end
StopTween(_G.TeleportIsland);
end
});
if(((1588*3069+2)%83)==0x1c)then end
TeleportNpcSection=pUAM.TeleportTab:Section({
Title=((Ap2[7]("tqbVVc",(0x1e),5))),
TextXAlignment=((Ap2[7]("VtzDqtzz",(0xb4),5)))
});
if Ap2[6](Ap2[10][2])~=273819350 then error(0x1012) end
local _ysjgC={};
if World1 then
_ysjgC={((Ap2[7]("zcXWXtAbfY",(0x74),2)) .. (Ap2[7]("zYXRfYGVAs",(0x74),2)) .. (Ap2[7]("zeYcGeAAAW",(0x74),2)) .. (Ap2[7]("XYADXz",(0x74),2))),((Ap2[7]("VRqsAAXcDDAAftDtGc",(0x5a),1)) .. (Ap2[7]("qbztGqfGXAfeYeGtDY",(0x5a),1))),((Ap2[7]("qeVDbfbDVq",(0xa4),5)) .. (Ap2[7]("VAcAqRbqVq",(0xa4),5)) .. (Ap2[7]("VVVVtqqVVR",(0xa4),5)) .. (Ap2[7]("bAVtVR",(0xa4),5))),((Ap2[7]("AfYsYWfsDXDfGWceDDGXeYeesXsqRe",(0x11),2))),((Ap2[7]("ReVcfRGqGWzAAYfGGG",(0xee),3))),
((Ap2[7]("qXqbzsqzzRXRqb",(0x50),6))),((Ap2[7]("tqsXeWsWsWtbtDVsWARXcDRRcbWX",(0xd0),4)))};
elseif World2 then
_ysjgC={((Ap2[7]("zzADXRYDYXXeqVDDDqDzefGWDs",(0xf4),6))),((Ap2[7]("VtWeWbbXVDbbVRVcVtVzfsXzXXzt",(0x21),4))),((Ap2[7]("VAqXqGqszGzzqf",(0xb0),5)) .. (Ap2[7]("zfqbqGWfbfqqqf",(0xb0),5)) .. (Ap2[7]("zczsqYzRqfzc",(0xb0),5))),((Ap2[7]("sYtfsDWA",(0x6),2)) .. (Ap2[7]("ezsWsVtV",(0x6),2)) .. (Ap2[7]("eGczbWtW",(0x6),2)) .. (Ap2[7]("ecsYtetY",(0x6),2))),((Ap2[7]("GRsDsbez",(0xf4),5))),((Ap2[7]("qADsYRWAADYWGbVAfcszcX",(0x4b),3))),
((Ap2[7]("cYRARGWzqD",(0x96),5)) .. (Ap2[7]("ceWzWzRqWX",(0x96),5)) .. (Ap2[7]("RfqVtqRYRG",(0x96),5)) .. (Ap2[7]("WbRtWt",(0x96),5))),((Ap2[7]("bezsAVAVfAYf",(0x60),1))),((Ap2[7]("DRGWGbefsssftfcYsY",(0xca),6)) .. (Ap2[7]("GsGVeWeceVGsfWctcW",(0xca),6))),((Ap2[7]("cetYsqcDtecR",(0xe2),4)) .. (Ap2[7]("becctWcYtttR",(0xe2),4)) .. (Ap2[7]("sVsstWtf",(0xe2),4))),((Ap2[7]("VVtGYAzfVYGGsGzsRD",(0x8f),3)) .. (Ap2[7]("RXDXqYRYcDsGVsYe",(0x8f),3))),((Ap2[7]("GReDcRcztbRWWz",(0xd9),1))),
((Ap2[7]("YRfqDDDXeXff",(0x7),6))),((Ap2[7]("bGRcRsReWDXGVVbqbYbq",(0x8),4))),((Ap2[7]("ARYGYYDGDAsGeRez",(0x95),1))),((Ap2[7]("ecYWfVGzGfsseGtG",(0x2e),3))),((Ap2[7]("VczGWebAzzqcqGqWqYqq",(0x30),5))),((Ap2[7]("qDzzXXXbqD",(0x54),6)))};
elseif World3 then
_ysjgC={((Ap2[7]("cczRzRXXVz",(0x5a),6)) .. (Ap2[7]("qVqWXXXeqf",(0x5a),6)) .. (Ap2[7]("VRqsbzWDAX",(0x5a),6)) .. (Ap2[7]("zVzcXc",(0x5a),6))),((Ap2[7]("DXDsDtfq",(0xb),6)) .. (Ap2[7]("AGzRDteY",(0xb),6)) .. (Ap2[7]("fVDfGcGA",(0xb),6)) .. (Ap2[7]("DeDbYcXb",(0xb),6)) .. (Ap2[7]("GsGG",(0xb),6))),((Ap2[7]("sYGXGYGWecezWtcXtAsc",(0xb6),4))),((Ap2[7]("tbttsVGcWWWXWWbWVWWs",(0x88),6))),((Ap2[7]("AfAsYWDzsqfYfsDDGADWefGVte",(0x22),2))),((Ap2[7]("ztzDXDAGAzzG",(0x44),6))),
((Ap2[7]("eWDsGfGsGGeWes",(0xb3),4))),((Ap2[7]("zeqVzcqzzcqA",(0x2d),5))),((Ap2[7]("ADzYzRzDXtGYYzXsAfAYYeAq",(0x55),4))),((Ap2[7]("eXsDebscscRVVbcARGctWsWfVe",(0xd2),2))),((Ap2[7]("XzYVfWYGYe",(0xd1),5)))};
end
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xaea8) end
SelectedNpcTeleport=pUAM.TeleportTab:Dropdown({
Title=((Ap2[7]("XsXAXRWeVWtsqWzWcc",(0x76),2))),
Values=_ysjgC,
Value=_ysjgC[(0x103-0x102)],
Callback=function(ycz)
_G.SelectNPC=ycz;
end
});
TeleportToNpcToggle=pUAM.TeleportTab:Toggle({
Title=((Ap2[7]("tVWRVWcsXGXcRsXVqeGXGfeG",(0x6d),4))),
Value=((0x0==0x1)),
Callback=function(YU16)
_G.TeleportNPC=YU16;
if _G.TeleportNPC then
repeat
wait();
if _G.SelectNPC==((Ap2[7]("ebDDGXstsfssfeGAsGszeWsfeb",(0xea),5)))then
TweenPlayer(CFrame.new((703.372986+0x1-0x1),(186.985519+0x1-0x1),(654.522034+0x0),(0xb-0xa),(0x360-0x360),(0x2c8-0x2c8),(0x0-0x0),(0x21-0x20),((0+0x27e)-0x27e),((0+0x27f)-0x27f),(0xb8-0xb8),((1+0x22e)-0x22e)));
elseif _G.SelectNPC==((Ap2[7]("tDtXsGGARVWtWWWqVXbbqDqbzeVt",(0x6c),6)))then
TweenPlayer(CFrame.new(-(2574.43335+0x1-0x1),(1627.92371+0x1-0x1),-(3739.35767*1.0),(0.378697902+0x1-0x1),-(9.06400288e-9+0x0),
(0.92552036+0x1-0x1),-(8.95582009e-9+0x0),(0x37-0x36),(1.34578926e-8+0x0),-(0.92552036*1.0),-(1.33852689e-8*1.0),
(0.378697902+0x0)));
elseif _G.SelectNPC==((Ap2[7]("bDVbqDzfVX",(0x74),6)) .. (Ap2[7]("VYVVqXqfzG",(0x74),6)) .. (Ap2[7]("bDVAVDbVRf",(0x74),6)) .. (Ap2[7]("VfVWVRqqzA",(0x74),6)))then
TweenPlayer(CFrame.new(-(6437.87793*1.0),(250.645355*1.0),-(4498.92773+0x1-0x1),(0.502376854+0x0),-(1.01223634e-8+0x0),
-(0.864648759+0x1-0x1),(2.34106086e-8+0x1-0x1),(0x2e3-0x2e2),(1.89508653e-9+0x1-0x1),(0.864648759+0x1-0x1),-(2.11940012e-8+0x0),
(0.502376854+0x0)));
elseif _G.SelectNPC==((Ap2[7]("GcGcetesteGc",(0xdf),6)) .. (Ap2[7]("effcAVeVsVtA",(0xdf),6)) .. (Ap2[7]("sAstsDtt",(0xdf),6)))then
TweenPlayer(CFrame.new(-(408.098846+0x1-0x1),(16.0459061+0x0),(247.432846*1.0),(0.028394036*1.0),(6.17599138e-10*1.0),
(0.999596894*1.0),-(5.57905944e-9+0x1-0x1),(0x272-0x271),-(4.59372484e-10*1.0),-(0.999596894+0x1-0x1),-(5.56376767e-9+0x1-0x1),
(0.028394036+0x1-0x1)));
elseif _G.SelectNPC==((Ap2[7]("fAAzAsYR",(0x7b),4)))then
TweenPlayer(CFrame.new(-(401.783722*1.0),(73.0859299+0x1-0x1),(262.306702+0x0),(0x1be-0x1bd),(0x338-0x338),(0x6a-0x6a),(0x1b6-0x1b6),(0x2d2-0x2d1),(0x269-0x269),(0xd4-0xd4),((0+0x1b7)-0x1b7),(0xc5-0xc4)));
elseif _G.SelectNPC==((Ap2[7]("bDAtAqszAzYDGeDRscsDse",(0x6c),1)))then
TweenPlayer(CFrame.new(-(385.84726+0x0),(73.0458984+0x0),(316.088806*1.0),(0x1d-0x1c),(0x220-0x220),(0x135-0x135),(0x0-0x0),(0x24-0x23),(0x0-0x0),(0x76-0x76),((0+0x1d5)-0x1d5),(0x2ee-0x2ed)));
elseif _G.SelectNPC==((Ap2[7]("AtfWfWYceqXV",(0xd1),5)) .. (Ap2[7]("YtYYfVYGfVeW",(0xd1),5)) .. (Ap2[7]("AqfYfGfVYWfc",(0xd1),5)))then
TweenPlayer(CFrame.new(-(450.725464*1.0),(73.0458984*1.0),(355.636902+0x1-0x1),-(0.780352175+0x0),-(2.7266168e-8+0x0),
(0.625340283*1.0),(9.78516468e-9+0x1-0x1),(0x15-0x14),(5.58128797e-8+0x0),-(0.625340283+0x0),(4.96727601e-8+0x1-0x1),
-(0.780352175+0x1-0x1)));
elseif _G.SelectNPC==((Ap2[7]("XRzAXfzsXfXG",(0x5a),4)))then
TweenPlayer(CFrame.new(-(341.498322+0x0),(331.886444+0x1-0x1),(643.024963+0x0),(0x2ab-0x2aa),(0x2b3-0x2b3),(0x299-0x299),(0x37b-0x37b),(0x1e-0x1d),((0+0x2a5)-0x2a5),(0x21d-0x21d),(0x1d2-0x1d2),(0xea-0xe9)));
elseif _G.SelectNPC==((Ap2[7]("AcYVYGYVfbfzDceb",(0x3c),2)))then
TweenPlayer(CFrame.new(-(1885.16016+0x0),(88.3838196+0x1-0x1),-(1912.28723+0x1-0x1),-(0.513468027+0x0),(0x1e6-0x1e6),(0.858108759+0x0),((0+0x23c)-0x23c),(0xdc-0xdb),((0+0x220)-0x220),
-(0.858108759+0x1-0x1),(0x0-0x0),-(0.513468027*1.0)));
elseif _G.SelectNPC==((Ap2[7]("DXcetfWzWz",(0xed),1)) .. (Ap2[7]("eecVteWWWz",(0xed),1)) .. (Ap2[7]("sAVtRqWRWt",(0xed),1)) .. (Ap2[7]("sAcscc",(0xed),1)))then
TweenPlayer(CFrame.new(-(346.820221+0x1-0x1),(72.9856339+0x0),(1194.36218*1.0),(0x31b-0x31a),(0x7a-0x7a),(0x1f4-0x1f4),(0x2bb-0x2bb),((1+0x34e)-0x34e),(0x1cb-0x1cb),(0x61-0x61),((0+0x21e)-0x21e),(0x2f8-0x2f7)));
elseif _G.SelectNPC==((Ap2[7]("Dqstsece",(0xd4),1)) .. (Ap2[7]("eRsDYDRG",(0xd4),1)) .. (Ap2[7]("sWsYsetY",(0xd4),1)) .. (Ap2[7]("sseGeAtG",(0xd4),1)))then
TweenPlayer(CFrame.new(-(428.072998+0x1-0x1),(72.9495239+0x0),(1445.32422+0x0),(0x10b-0x10a),(0x35a-0x35a),(0x2c6-0x2c6),((0+0xe)-0xe),(0x83-0x82),(0x138-0x138),(0x21d-0x21d),(0x329-0x329),(0x7-0x6)));
elseif _G.SelectNPC==((Ap2[7]("fGADXXXeXYXb",(0xc2),5)) .. (Ap2[7]("XWGGYXXRXzAW",(0xc2),5)) .. (Ap2[7]("XVAbXeXRAq",(0xc2),5)))then
TweenPlayer(CFrame.new(-(1349.77295+0x0),(72.9853363+0x1-0x1),-(1045.12964+0x1-0x1),(0.866493046*1.0),(0xa6-0xa6),-(0.499189168*1.0),(0x0-0x0),(0x1a-0x19),(0x171-0x171),
(0.499189168+0x0),(0x2f9-0x2f9),(0.866493046+0x0)));
elseif _G.SelectNPC==((Ap2[7]("YcfAfXfVfqDRYq",(0xc),6)))then
TweenPlayer(CFrame.new(-(2777.45288+0x0),(72.9919434+0x0),-(3572.25732*1.0),(0x298-0x297),(0x350-0x350),(0xd8-0xd8),(0x93-0x93),((1+0x2e1)-0x2e1),(0xe9-0xe9),(0x2a0-0x2a0),(0x5b-0x5b),(0x20-0x1f)));
elseif _G.SelectNPC==((Ap2[7]("qWzszVzXADDWAffXfeGb",(0x46),1)))then
TweenPlayer(CFrame.new((635.172546+0x1-0x1),(125.976357+0x1-0x1),(33219.832*1.0),((1+0x37d)-0x37d),(0x247-0x247),(0x34d-0x34d),(0x228-0x228),(0x380-0x37f),(0xbe-0xbe),(0x0-0x0),(0x18-0x18),((1+0x2f9)-0x2f9)));
elseif _G.SelectNPC==((Ap2[7]("eDffDzDsDcGc",(0xa3),4)))then
TweenPlayer(CFrame.new((629.146851+0x1-0x1),(312.307373+0x1-0x1),-(531.624146+0x0),((1+0x2bb)-0x2bb),(0x2a9-0x2a9),((0+0x145)-0x145),(0x11e-0x11e),(0x33c-0x33b),(0x1c-0x1c),(0x0-0x0),(0x85-0x85),(0x148-0x147)));
elseif _G.SelectNPC==((Ap2[7]("sYDceYGGeGecsYez",(0xb5),4)))then
TweenPlayer(CFrame.new((937.953003*1.0),(181.083359*1.0),(33277.9297+0x0),(0x2aa-0x2a9),-(8.60126406e-8+0x1-0x1),
(3.81773896e-17*1.0),(8.60126406e-8+0x0),((1+0x352)-0x352),-(1.89969598e-16*1.0),
-(3.8177373e-17*1.0),(1.89969598e-16+0x0),(0xfe-0xfd)));
elseif _G.SelectNPC==((Ap2[7]("zsbcWtbRARAbXVfc",(0x40),1)))then
TweenPlayer(CFrame.new((1322.80835+0x0),(126.345039*1.0),(33135.8789+0x0),(0.988783717*1.0),-(8.69797603e-8+0x0),
-(0.149354503+0x0),(8.62223786e-8+0x0),(0x2e5-0x2e4),-(1.15461916e-8+0x1-0x1),(0.149354503*1.0),-(1.46101409e-9*1.0),
(0.988783717+0x0)));
elseif _G.SelectNPC==((Ap2[7]("WsfYRAtbbWGecebDAzWt",(0x13),3)))then
TweenPlayer(CFrame.new((941.228699+0x0),(40.4686775*1.0),(32778.9922*1.0),-(0.818029106+0x0),-(1.19524382e-8+0x1-0x1),
(0.575176775+0x0),-(1.28741648e-8*1.0),((1+0x73)-0x73),(2.47053866e-9*1.0),-(0.575176775*1.0),-(5.38394795e-9+0x0),
-(0.818029106+0x0)));
elseif _G.SelectNPC==((Ap2[7]("sDebqYYRAY",(0xf9),3)))then
TweenPlayer(CFrame.new(-(1994.51038*1.0),(125.519142+0x1-0x1),-(72.2622986+0x1-0x1),-(0.16715166*1.0),-(6.55417338e-8+0x1-0x1),
-(0.985931218+0x1-0x1),-(7.13315558e-8+0x1-0x1),(0x21c-0x21b),-(5.43836585e-8+0x1-0x1),(0.985931218*1.0),(6.12376851e-8*1.0),
-(0.16715166+0x0)));
elseif _G.SelectNPC==((Ap2[7]("WDWYbGbAWW",(0x8e),6)) .. (Ap2[7]("WWWfcWtXVe",(0x8e),6)) .. (Ap2[7]("WscDssbbVY",(0x8e),6)) .. (Ap2[7]("bWbcVq",(0x8e),6)))then
TweenPlayer(CFrame.new(-(1436.19727+0x1-0x1),(61.8777695+0x1-0x1),(4.75247526+0x0),-(0.557794094+0x1-0x1),(2.74216543e-8+0x0),
(0.829979479+0x1-0x1),(5.83273234e-8+0x0),((1+0x111)-0x111),(6.16037932e-9+0x0),-(0.829979479+0x0),(5.18467118e-8*1.0),
-(0.557794094+0x1-0x1)));
elseif _G.SelectNPC==((Ap2[7]("zDRbceGfqq",(0x35),3)) .. (Ap2[7]("WAWVfsWYRq",(0x35),3)) .. (Ap2[7]("qXsVYDcszV",(0x35),3)) .. (Ap2[7]("DsbfXb",(0x35),3)))then
TweenPlayer(CFrame.new(-(923.255066+0x1-0x1),(7.67800522+0x0),(1608.61011+0x1-0x1),((1+0x2be)-0x2be),(0x2bd-0x2bd),(0xf6-0xf6),(0x26c-0x26c),(0x219-0x218),(0x231-0x231),(0x299-0x299),(0x361-0x361),(0xa9-0xa8)));
elseif _G.SelectNPC==((Ap2[7]("qbADfzXAzsXGXqAVfs",(0x6f),2)) .. (Ap2[7]("VVqzqRzDYsGDXzAcAf",(0x6f),2)))then
TweenPlayer(CFrame.new((5664.80469+0x0),(64.677681*1.0),(867.85907+0x0),(0x2dc-0x2db),((0+0x19b)-0x19b),(0x290-0x290),(0x173-0x173),(0x35c-0x35b),(0x1f-0x1f),(0x2de-0x2de),((0+0xae)-0xae),((1+0x237)-0x237)));
elseif _G.SelectNPC==((Ap2[7]("AfYVYGYGYzfsfcAVeqGYGGGYDeDqGR",(0x55),5)))then
TweenPlayer(CFrame.new(-(1057.67822+0x0),(9.65220833+0x0),(1799.49146*1.0),-(0.865874112+0x0),-(9.26330159e-8+0x0),
(0.500262439+0x1-0x1),-(7.33759435e-8+0x0),(0x17-0x16),(5.816689e-8*1.0),-(0.500262439*1.0),(1.36579752e-8*1.0),
-(0.865874112*1.0)));
elseif _G.SelectNPC==((Ap2[7]("fWzAGGDtqRqGccfzVX",(0x6b),3)))then
TweenPlayer(CFrame.new(-(987.873047+0x0),(13.7778397*1.0),(3989.4978*1.0),((1+0x265)-0x265),(0x0-0x0),(0x29a-0x29a),((0+0x1ea)-0x1ea),(0x14-0x13),(0x2d7-0x2d7),(0x1a4-0x1a4),(0x1e0-0x1e0),(0x21b-0x21a)));
elseif _G.SelectNPC==((Ap2[7]("XXDYcfsGqDqsbD",(0x6f),3)))then
TweenPlayer(CFrame.new(-(5389.49561+0x0),(13.283*1.0),-(2149.80151*1.0),(0x19-0x18),(0x208-0x208),(0x82-0x82),(0x1a1-0x1a1),(0x186-0x185),(0x35c-0x35c),(0x2bd-0x2bd),(0x96-0x96),(0x273-0x272)));
elseif _G.SelectNPC==((Ap2[7]("teVRVGzAqAAqAbDGAfYRDbGXGXsY",(0x32),1)))then
TweenPlayer(CFrame.new((61581.8047+0x0),(18.8965912+0x0),(987.832703*1.0),(0x13-0x12),(0x92-0x92),(0xcc-0xcc),(0x1a3-0x1a3),(0x11-0x10),(0x134-0x134),(0x20f-0x20f),(0x2f2-0x2f2),(0x153-0x152)));
elseif _G.SelectNPC==((Ap2[7]("XsXDAtYq",(0x78),2)) .. (Ap2[7]("YsGYXbAA",(0x78),2)) .. (Ap2[7]("zzXcXfAW",(0x78),2)) .. (Ap2[7]("zeXXffeX",(0x78),2)) .. (Ap2[7]("XGAs",(0x78),2)))then
TweenPlayer(CFrame.new(-(0x43172-0x400a7),(0x490-0x33f),-((7449+0x2c)-0x2c)));
elseif _G.SelectNPC==((Ap2[7]("XteXzsXVXXAbbYXWDY",(0x99),3)) .. (Ap2[7]("WceAAeszGDVzfezRYA",(0x99),3)))then
TweenPlayer(CFrame.new(-((12511+0x2da)-0x2da),(0x438-0x2e7),-(0x1d6*0x2+0x196c)));
elseif _G.SelectNPC==((Ap2[7]("fRfXfqDsGesX",(0x36),2)) .. (Ap2[7]("fffVfsDzssRY",(0x36),2)) .. (Ap2[7]("YWfVftDYsGRY",(0x36),2)))then
TweenPlayer(CFrame.new(-(0x8f6*0x2+0x3d7),(0x13*0x39+0x6),-(0xd41-0x2dc)));
elseif _G.SelectNPC==((Ap2[7]("cbRtbtbfbGzsRefDXVfA",(0x1e),1)))then
TweenPlayer(CFrame.new(-((11890+0xc9)-0xc9),(0x45d-0xba),-(0x12*0x1e6+0xc)));
elseif _G.SelectNPC==((Ap2[7]("sXDXGbDtDcGXXeeqDAsf",(0x62),5)))then
TweenPlayer(CFrame.new(-(0x2b85-0xde),(0x44*0x2+0x1e8),-(0xf*0x2ac+0x8)));
elseif _G.SelectNPC==((Ap2[7]("ARDzGGGGszeetccbbYcVRVbcbA",(0xa8),1)))then
TweenPlayer(CFrame.new(-(0x18*0x1b0+0x0),(0x530-0x3e4),-(0x13*0x215+0x1)));
elseif _G.SelectNPC==((Ap2[7]("ezeWsWtbceeb",(0xcd),6)))then
TweenPlayer(CFrame.new(-(0x14ee-0xe9),(0x3024-0x2ee8),-(0x3a9*0x2+0x4e8)));
elseif _G.SelectNPC==((Ap2[7]("DWGWGAGzesescs",(0x15),2)))then
TweenPlayer(CFrame.new(-(0x21baf-0x207b2),((316+0x20b)-0x20b),-((3093+0x66)-0x66)));
elseif _G.SelectNPC==((Ap2[7]("qWbsbAVAbsWzVDqbztqszGzz",(0x27),5)))then
TweenPlayer(CFrame.new(-(0x1e6f4-0x1d1c8),(0x2d62-0x2c28),-(0x24*0x4e+0x14)));
elseif _G.SelectNPC==((Ap2[7]("DWeYeXtVtYRtqVttbebtqVqcXV",(0xd7),1)))then
TweenPlayer(CFrame.new(-((5559+0x7a)-0x7a),((314+0x1b9)-0x1b9),-(0x26*0x4a+0x1c)));
elseif _G.SelectNPC==((Ap2[7]("VXqbzezYzz",(0x55),3)))then
TweenPlayer(CFrame.new(-((9785+0x13d)-0x13d),(0x21*0x19+0x1b),((6667+0x113)-0x113)));
end
until not _G.TeleportNPC;
end
StopTween(_G.TeleportNPC);
end
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x183d) end
EspSection=pUAM.EspTab:Section({
Title=((Ap2[7]("zGcccczWWstW",(0xf0),5))),
TextXAlignment=((Ap2[7]("VGqRzYAY",(0x9a),2)))
});
EspPlayerToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("etWYzfctWzVYecYbYGztGVfD",(0x55),3))),
Value=_G.Settings.Esp[((Ap2[7]("XtAbXzYqYRDVtDGWGzsD",(0x3f),2)))],
Callback=function(LQP5)
_G.Settings.Esp[((Ap2[7]("VsVeYtDWXqfVYGDqDzez",(0x60),1)))]=LQP5;
end
});
EspChestToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("WWbzbfRAqAbGRGcfRsVXcRtX",(0xd5),5))),
Value=_G.Settings.Esp[((Ap2[7]("sAsctqcYWqqtWzbfVt",(0xdb),2)))],
Callback=function(G7Yv)
_G.Settings.Esp[((Ap2[7]("WGWqWRbsRstcWWRtRb",(0x86),5)))]=G7Yv;
end
});
EspDevilFruitToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("RRRAsAbAbetGqbVYctztXqRb",(0x63),2))),
Value=_G.Settings.Esp[((Ap2[7]("GAefGqetcWsbtetXctbXqWbYbeVW",(0xd8),2)))],
Callback=function(B538)
_G.Settings.Esp[((Ap2[7]("bfWRbYzsVtWbWXbYbDqzbtbRVWVG",(0x4),4)))]=B538;
end
});
if(((3617*1674+4)%40)>=0x28)then end
EspRealFruitToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("DfWARsGfccWzeDWAWtsDWXbG",(0x28),4))),
Value=_G.Settings.Esp[((Ap2[7]("fAYYfqDWfRXXXfffARYWYffRYD",(0xc4),5)))],
Callback=function(BgCvD)
_G.Settings.Esp[((Ap2[7]("zVDGWWYYsRzADefzRsccWAztWY",(0x19),3)))]=BgCvD;
end
});
EspFlowerToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("AqeRGYfteDfXDAAefq",(0xfb),1))),
Value=_G.Settings.Esp[((Ap2[7]("qWztzttGqDzfzfqqzfqA",(0xa7),5)))],
Callback=function(NBv9g)
_G.Settings.Esp[((Ap2[7]("YRfqffDYDbscResVtAce",(0x1d),2)))]=NBv9g;
end
});
EspIslandToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("RVRtqGRDbDXXRRVDAqbqbtfR",(0xa6),6))),
Value=_G.Settings.Esp[((Ap2[7]("cscDRtRDRDVGXGVbqXzG",(0xbe),2)))],
Callback=function(Mnub)
_G.Settings.Esp[((Ap2[7]("cAtYcqqWtAWeRqVqVYVV",(0x94),5)))]=Mnub;
end
});
EspNpcToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("GffRzftsWVAAtzDsWc",(0xd8),3))),
Value=_G.Settings.Esp[((Ap2[7]("GsGDRAfGYbYqGc",(0xf2),3)))],
Callback=function(Dkek)
_G.Settings.Esp[((Ap2[7]("VYVcYVGXYVYeYR",(0x5b),1)))]=Dkek;
end
});
EspSeaBeastToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("zXGqGDXXDeebAADsDRYAteGf",(0xd5),4))),
Value=_G.Settings.Esp[((Ap2[7]("fAfDXReVAfGeDsfcDqcRcfceRb",(0x7e),1)))],
Callback=function(oOe)
_G.Settings.Esp[((Ap2[7]("bqbGbVXYVDbsVXAezcVWqDVsVW",(0xf),4)))]=oOe;
end
});
EspMonsterToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("scXVXGezYfXsctzWVYcYzWbe",(0x36),5))),
Value=_G.Settings.Esp[((Ap2[7]("WWWYWRqzbsRRWXWXWDbtbX",(0xfc),4)))],
Callback=function(_YrAQn)
_G.Settings.Esp[((Ap2[7]("zAqtzXYGzVqXqeqeqRzqze",(0x32),4)))]=_YrAQn;
end
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x286b) end
EspMirageIslandToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("scecfVstsfGYtftbesbVWfscVcqztV",(0x82),2))),
Value=_G.Settings.Esp[((Ap2[7]("AzVqAADAGfzXtAqssDzD",(0x5f),3)))],
Callback=function(_Lg1)
_G.Settings.Esp[((Ap2[7]("WWWYWRqzbsWXRbbYbAbt",(0xfc),4)))]=_Lg1;
end
});
EspKitsuneIslandToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("RfbfzzVWWsAbbqVYfsVzXcGfXfzVez",(0x71),6))),
Value=_G.Settings.Esp[((Ap2[7]("XVXDXbDAAWXYzbXYXGAAAz",(0x4e),4)))],
Callback=function(l2qVd)
_G.Settings.Esp[((Ap2[7]("YcfRfeDfYWfDYqYDYAfzYW",(0x48),5)))]=l2qVd;
end
});
EspFrozenDimensionToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("GRbtWqeRWXVesbqXWWtWbfVz",(0x3f),4))),
Value=_G.Settings.Esp[((Ap2[7]("sWXbWXYYWeYRXcbVWXAe",(0xbd),3)))],
Callback=function(dy2V)
_G.Settings.Esp[((Ap2[7]("DWVDzXVRYeWYRctGeXsq",(0xd5),3)))]=dy2V;
end
});
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x97e8) end
EspPrehistoricIslandToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("GsfAYWszYVzWcsqYzVRbtVcq",(0x34),1))),
Value=_G.Settings.Esp[((Ap2[7]("ecsRseXfsXezszszsVeYsReDsRebeA",(0x68),5)))],
Callback=function(_scIn4)
_G.Settings.Esp[((Ap2[7]("VsVbVbRcVezAqGAGAfXDXXAqAbXYXW",(0xb5),5)))]=_scIn4;
end
});
EspGearToggle=pUAM.EspTab:Toggle({
Title=((Ap2[7]("bVqGAczcXXfGVWXGDzzzzceW",(0x75),6))),
Value=_G.Settings.Esp[((Ap2[7]("ffYRfYesDGYbfGYc",(0x74),4)))],
Callback=function(_xI31)
_G.Settings.Esp[((Ap2[7]("bXAbsWYDsAcftbtt",(0x23),3)))]=_xI31;
end
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x9b85) end
DragonDojoSection=pUAM.DragonDojoTab:Section({
Title=((Ap2[7]("WsqGbAWbVfVbRGqzbX",(0x4f),5))),
TextXAlignment=((Ap2[7]("fXDGDVeV",(0x3f),2)))
});
AutoFarmBlazeEmberToggle=pUAM.DragonDojoTab:Toggle({
Title=((Ap2[7]("bGRsWcqfsfDDfRGRsYGzYtAeseXXbs",(0xc5),1))),
Desc=((Ap2[7]("bYcRWRqesbDAfRDA",(0xc8),1)) .. (Ap2[7]("tzzcRWWtAfefsVYR",(0xc8),1)) .. (Ap2[7]("WtcAzttDGbXbGees",(0xc8),1)) .. (Ap2[7]("bbtcReqReVezfWDb",(0xc8),1)) .. (Ap2[7]("RYzRcDWf",(0xc8),1))),
Value=_G.Settings.DragonDojo[((Ap2[7]("csWbbtbXtYVfqcXcXfDAAe",(0x1c),1)) .. (Ap2[7]("WRRtbebRtYVXqGAcXWAf",(0x1c),1)))],
Callback=function(ZB7W)
_G.Settings.DragonDojo[((Ap2[7]("eGcYDRDbGYtV",(0x2a),2)) .. (Ap2[7]("fzsXccGfGGeV",(0x2a),2)) .. (Ap2[7]("fqeVccGWDVeV",(0x2a),2)) .. (Ap2[7]("DqeYeb",(0x2a),2)))]=ZB7W;
StopTween(_G.Settings.DragonDojo[((Ap2[7]("RWcYcXtqzqcVWc",(0x9),5)) .. (Ap2[7]("cttRbDRfWYWRRY",(0x9),5)) .. (Ap2[7]("tzbsRAtbWbWqRR",(0x9),5)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][2])~=273819350 then error(0xbef0) end
function getBlazeEmberQuest()
local wXX=
((((game:GetService(((Ap2[7]("tbWDWDVWbfzq",(0x14),1)) .. (Ap2[7]("WzRGRAVfzcqc",(0x14),1)) .. (Ap2[7]("WARfRGVXbz",(0x14),1))))):WaitForChild(((Ap2[7]("eseYsYtDsbcXss",(0xcd),6))))):WaitForChild(((Ap2[7]("WAcscA",(0xf3),1))))):WaitForChild(
((Ap2[7]("ReWsbARzcRtDtGWXWYcARfWVRDRtWt",(0x84),5))))):InvokeServer({
Context=((Ap2[7]("zRbDzRzAqq",(0x39),1)))
});
if wXX then
for _Mjk,suSA in pairs(wXX)do
if _Mjk==((Ap2[7]("tXWDWeWz",(0x14),5)))then
return suSA;
end
end
end
end
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x7b51) end
function getRequestQuest()
local MGtv=((((game:GetService(((Ap2[7]("cGctRRbD",(0xe2),2)) .. (Ap2[7]("tVRsRbRV",(0xe2),2)) .. (Ap2[7]("tVWGRWWA",(0xe2),2)) .. (Ap2[7]("cRRscVRs",(0xe2),2)) .. (Ap2[7]("WA",(0xe2),2))))):WaitForChild(((Ap2[7]("tqRfRfRAWcWGVq",(0xcd),2))))):WaitForChild(((Ap2[7]("RfWcVs",(0xd3),2))))):WaitForChild(
((Ap2[7]("qqzzcczsbYbbbVbtbRqcqWzGqbzXqX",(0xa0),5))))):InvokeServer({
Context=((Ap2[7]("tqceRWRYbVWAWcbqbGVXqfzV",(0xa9),2)))
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xd2e8) end
return MGtv;
end
function getIsOnQuest()
local aS3mp=
((((game:GetService(((Ap2[7]("ftftYXYzGz",(0x88),1)) .. (Ap2[7]("XcfbYDYeGY",(0x88),1)) .. (Ap2[7]("fcYcfzfAGs",(0x88),1)) .. (Ap2[7]("XVft",(0x88),1))))):WaitForChild(((Ap2[7]("ecDbGbGXGqeReA",(0xb2),4))))):WaitForChild(((Ap2[7]("zXVDVX",(0x34),1))))):WaitForChild(
((Ap2[7]("RqbYWRbsbszWVbqYzAzqzDYcDGfGfX",(0x76),2))))):InvokeServer({
Context=((Ap2[7]("qAbAbcVXbV",(0x20),4)))
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x144e) end
if aS3mp then
for _A7dx,vwf in pairs(aS3mp)do
if _A7dx==((Ap2[7]("zzXYAbfD",(0x70),2)))then
if string.find(vwf,((Ap2[7]("esbfbqVAVtqfqWqWqG",(0x68),6)) .. (Ap2[7]("WWWqWRbqVDVGzXzcVX",(0x68),6))))or string.find(vwf,((Ap2[7]("ceRYWbRsWfqztcRsRXRbWYVqVzbG",(0x8f),5))))or
string.find(vwf,((Ap2[7]("zYVebfVcVtbt",(0xa3),5)) .. (Ap2[7]("bzcftAcVtRVf",(0xa3),5)) .. (Ap2[7]("bDVeVGVq",(0xa3),5))))then
return(((0x1+0x0)==0x1));
end
end
end
end
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x4f69) end
return((2<1));
end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.DragonDojo[((Ap2[7]("YqzzXGXzef",(0x6b),4)) .. (Ap2[7]("YcAfXsAAef",(0x6b),4)) .. (Ap2[7]("YVXtAtXDAq",(0x6b),4)) .. (Ap2[7]("DzYzXbAbAq",(0x6b),4)) .. (Ap2[7]("zV",(0x6b),4)))]then
pcall(function()
if not _G.OnBlzeQuest and(not getIsOnQuest())then
local P6XP=CFrame.new((5864.86377*1.0),(1209.55066+0x0),(812.775024+0x0),(0.879059196*1.0),
(3.81980803e-9*1.0),(0.476712614*1.0),-(1.31110456e-8+0x0),(0x21-0x20),(1.61639893e-8*1.0),-(0.476712614+0x0),
-(2.04593036e-8*1.0),(0.879059196*1.0));
TweenPlayer(P6XP);
((((game:GetService(((Ap2[7]("qRzcXGAYAXXe",(0x43),6)) .. (Ap2[7]("zWqfzVXsAzAG",(0x43),6)) .. (Ap2[7]("zGXXXfAVYf",(0x43),6))))):WaitForChild(((Ap2[7]("czWDWDWYbRbeqz",(0xbc),2))))):WaitForChild(((Ap2[7]("YGfWGc",(0x51),2))))):WaitForChild(
((Ap2[7]("RsRqzDtRWfVGbXzGqfbtXeXtYVYcDV",(0xfd),1))))):InvokeServer({
Context=((Ap2[7]("VfVWzXqsAYzezqAfXRAGYtDY",(0x64),2)))
});
end
SaveBlazeEmberQuest();
_G.OnBlzeQuest=((1<2));
end);
end
end
end);
function SaveBlazeEmberQuest()
if(((1981*4055+1)%57)>=0x39)then end
if string.find(getBlazeEmberQuest(),((Ap2[7]("DGRARbRzWebAbcbcbf",(0x8a),6)) .. (Ap2[7]("cccbctRbWYWfbqVsRq",(0x8a),6))))then
_G.BlazeEmberQuest=((Ap2[7]("fXftDtGq",(0x44),2)) .. (Ap2[7]("YbfAfqDs",(0x44),2)) .. (Ap2[7]("YbffebcD",(0x44),2)) .. (Ap2[7]("fqfRDDGf",(0x44),2)) .. (Ap2[7]("fcDe",(0x44),2)));
elseif string.find(getBlazeEmberQuest(),((Ap2[7]("fXXDAqAGYWsAGAYVfRfeftDbDzDs",(0x74),4))))then
_G.BlazeEmberQuest=((Ap2[7]("qeVYbbVsbfWzVczszXzbqYqqqzzG",(0x27),5)));
elseif string.find(getBlazeEmberQuest(),((Ap2[7]("sAsVttcXtWsf",(0xc8),6)) .. (Ap2[7]("seYWDDDqDeRt",(0xc8),6)) .. (Ap2[7]("tstYtWRA",(0xc8),6))))then
_G.BlazeEmberQuest=((Ap2[7]("AYYbDzGW",(0x9c),1)) .. (Ap2[7]("YDYeDGXz",(0x9c),1)) .. (Ap2[7]("esscAbGW",(0x9c),1)) .. (Ap2[7]("YDYbGcGb",(0x9c),1)));
end
end
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x6fa2) end
_G.OnBlzeQuest=((not(0x0==0x0)));
spawn(function()
while wait((0.2*1.0))do
if isQuestCompleated()then
_G.OnBlzeQuest=((0x0==0x1));
end
end
end);
if(((2029*3169+5)%97)>=0x61)then end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.DragonDojo[((Ap2[7]("zcAWDtXXXYXtDf",(0x74),2)) .. (Ap2[7]("qXXXzbYVGeAXAY",(0x74),2)) .. (Ap2[7]("qtzbXeXYfAGVAz",(0x74),2)))]then
pcall(function()
if _G.BlazeEmberQuest==((Ap2[7]("GbeYeReqcfcDtVteVY",(0x79),5)) .. (Ap2[7]("DWsDsseXcscscccWte",(0x79),5)))and _G.OnBlzeQuest then
autoKillVenemousAssailant();
elseif _G.BlazeEmberQuest==((Ap2[7]("qRzRWVDVWzDqqAWYbsWYRDYDVeRD",(0xdf),3)))and _G.OnBlzeQuest then
autoKillHydraEnforcer();
elseif _G.BlazeEmberQuest==((Ap2[7]("tDqGWsWD",(0xf),3)) .. (Ap2[7]("bADGAsVs",(0xf),3)) .. (Ap2[7]("tDVXqYqf",(0xf),3)) .. (Ap2[7]("zDtDWsVs",(0xf),3)))and _G.OnBlzeQuest then
autoDestroyHydraTrees();
end
end);
end
end
end);
function isQuestCompleated()
for _fPA,_JqNO in pairs((game:GetService(((Ap2[7]("ecGYeYDzeteXeD",(0xb5),4))))).LocalPlayer.PlayerGui.Notifications:GetChildren())do
for Tqs,CKIJm in pairs(_JqNO:GetChildren())do
if string.find(CKIJm.Text,((Ap2[7]("ceVDVWzXRqqYAWXRYRYAYGDsDfsVYV",(0x30),1))))or string.find(CKIJm.Text,((Ap2[7]("YtAVscDcfczctVsczcbcbW",(0xb0),3)) .. (Ap2[7]("qcectceWVVVcWcRtcVWc",(0xb0),3))))then
return((1<2));
end
end
end
return((2<1));
end
if Ap2[6](Ap2[10][2])~=273819350 then error(0x5e38) end
function CollectBlazeEmber()
if(((2424*2806+4)%22)==0x9)then end
InstantTp((((game:GetService(((Ap2[7]("bXRVRzWWWtbXVDVsVR",(0x13),4))))):WaitForChild(((Ap2[7]("YtDXfeDRGsGVGqGesVscszcfsD",(0xc8),6))))):FindFirstChild(((Ap2[7]("XAXtXXzt",(0x4f),6))))).CFrame);
end
function autoKillVenemousAssailant()
if not(game:GetService(((Ap2[7]("XcbctcftqtbcftDcYR",(0xa0),3))))).Enemies:FindFirstChild(((Ap2[7]("VDARAYAe",(0xbd),5)) .. (Ap2[7]("qzAXXcXR",(0xbd),5)) .. (Ap2[7]("RYfqXzXR",(0xbd),5)) .. (Ap2[7]("qfAeAXAt",(0xbd),5)) .. (Ap2[7]("qbXW",(0xbd),5))))then
TweenPlayer(CFrame.new((4789.29639+0x0),(1078.59082*1.0),(962.764099+0x0),-(0.381989956+0x0),(1.98627319e-8*1.0),(0.924166501+0x0),
(1.26859874e-8*1.0),(0xb7-0xb6),-(1.62490341e-8+0x1-0x1),-(0.924166501+0x1-0x1),(5.51699708e-9+0x0),-(0.381989956*1.0)));
else
for _qZ0,fN3e in pairs((game:GetService(((Ap2[7]("DqGseXGtGbeWeWsGcD",(0xd),2))))).Enemies:GetChildren())do
if fN3e.Name==((Ap2[7]("DXsesqeYeset",(0xf3),5)) .. (Ap2[7]("efeXfXDbscsD",(0xf3),5)) .. (Ap2[7]("sssRsbebeDsf",(0xf3),5)))then
if fN3e:FindFirstChild(((Ap2[7]("czRVWbbDbXVGqebY",(0x7d),6))))and fN3e:FindFirstChild(((Ap2[7]("sDDbGWGY",(0x60),5)) .. (Ap2[7]("GYGeGzGs",(0x60),5)) .. (Ap2[7]("eqGeGcDs",(0x60),5)) .. (Ap2[7]("ebGtDDDs",(0x60),5))))and fN3e.Humanoid.Health>(0x280-0x280)then
repeat
(game:GetService(((Ap2[7]("WAWRWWWGbXVDqVVcVcXf",(0xa3),2))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("RscDtYtqtWcAtsWWzbtqWfWYRXRYRD",(0x84),5)))]);
if(((3372*449+6)%80)==0x26)then end
fN3e.Humanoid.WalkSpeed=(0x0-0x0);
fN3e.HumanoidRootPart.Size=Vector3.new((0xd8-0xd7),(0x26-0x25),((1+0x1a8)-0x1a8));
if(((1102*3369+6)%62)==0x9)then end
PosMon=fN3e.HumanoidRootPart.CFrame;
MonFarm=fN3e.Name;
TweenPlayer(fN3e.HumanoidRootPart.CFrame*Pos);
Attack();
until not fN3e.Parent or fN3e.Humanoid.Health<=(0x252-0x252)or
(not _G.Settings.DragonDojo[((Ap2[7]("beqtAGbVbzVGAX",(0xa7),2)) .. (Ap2[7]("RVbVbczRYfVVVz",(0xa7),2)) .. (Ap2[7]("WGbcVfbzzqYRqb",(0xa7),2)))])or(not _G.OnBlzeQuest);
end
end
end
end
end
if(((689*2715+5)%92)>=0x5c)then end
function autoKillHydraEnforcer()
if not(game:GetService(((Ap2[7]("eYGAtbbRfstGDAezWc",(0x33),3))))).Enemies:FindFirstChild(((Ap2[7]("sAeVsDtbcYcYRftfesWAbWbeqDWb",(0x83),6))))then
TweenPlayer(CFrame.new((4789.29639*1.0),(1078.59082*1.0),(962.764099+0x1-0x1),-(0.381989956*1.0),(1.98627319e-8+0x0),(0.924166501*1.0),
(1.26859874e-8*1.0),(0x292-0x291),-(1.62490341e-8+0x1-0x1),-(0.924166501+0x0),(5.51699708e-9+0x1-0x1),-(0.381989956+0x1-0x1)));
else
for unn,_uAri3 in pairs((game:GetService(((Ap2[7]("esDYGtDbGsGAszstsV",(0xe6),5))))).Enemies:GetChildren())do
if _uAri3.Name==((Ap2[7]("XXXVWcqDXADVWcbsbGqVXtYGXXDz",(0x34),3)))then
if _uAri3:FindFirstChild(((Ap2[7]("cXcYcfcWRzRRRcVV",(0xd3),2))))and _uAri3:FindFirstChild(((Ap2[7]("qDqbqtzVXqqR",(0x55),6)) .. (Ap2[7]("qcqVzeqYzVXW",(0x55),6)) .. (Ap2[7]("zWXYzRzY",(0x55),6))))and _uAri3.Humanoid.Health>((0+0x1b1)-0x1b1)then
repeat
(game:GetService(((Ap2[7]("fffRDcGzeDeXGssWtWsA",(0xd8),6))))).Heartbeat:wait();
AutoHaki();
if(((1840*498+4)%73)==0x43)then end
EquipWeapon(_G.Settings.Main[((Ap2[7]("VYAAXWfzYqfDGeDYfcGWcRcfcGWsRG",(0x71),1)))]);
_uAri3.Humanoid.WalkSpeed=((0+0x301)-0x301);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xffcd) end
_uAri3.HumanoidRootPart.Size=Vector3.new((0x2a1-0x2a0),(0xa5-0xa4),(0x8a-0x89));
if(((194*976+2)%31)>=0x1f)then end
PosMon=_uAri3.HumanoidRootPart.CFrame;
MonFarm=_uAri3.Name;
TweenPlayer(_uAri3.HumanoidRootPart.CFrame*Pos);
Attack();
until not _uAri3.Parent or _uAri3.Humanoid.Health<=(0x33f-0x33f)or
(not _G.Settings.DragonDojo[((Ap2[7]("ccWqbRVqtD",(0x1a),1)) .. (Ap2[7]("cqRRbbVbtD",(0x1a),1)) .. (Ap2[7]("cRRsVzbWbA",(0x1a),1)) .. (Ap2[7]("zttqVfVfbA",(0x1a),1)) .. (Ap2[7]("RR",(0x1a),1)))])or(not _G.OnBlzeQuest);
end
end
end
end
end
if(((2896*3605+5)%12)==0x0)then end
function autoDestroyHydraTrees()
local dLoxD=CFrame.new((5260.28223+0x0),(1004.24329+0x0),(347.062622+0x1-0x1),(0.923247099+0x1-0x1),-(3.70291953e-9+0x0),(0.384206682*1.0),
-(6.71108058e-10+0x0),((1+0xf6)-0xf6),(1.12505019e-8*1.0),-(0.384206682+0x0),-(1.06448379e-8+0x1-0x1),(0.923247099*1.0));
local _lnzz=CFrame.new((5237.94775+0x0),(1004.24329*1.0),(429.596344+0x0),(0.371416599+0x0),(2.07420636e-9*1.0),(0.92846632+0x0),
(4.76562345e-9*1.0),((1+0x151)-0x151),-(4.14041734e-9*1.0),-(0.92846632*1.0),(5.96254068e-9+0x1-0x1),(0.371416599*1.0));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xae34) end
local _dj1=CFrame.new((5320.87793+0x0),(1004.24329+0x0),(439.152954*1.0),(0.136340275*1.0),-(9.95428806e-8*1.0),-(0.990662038+0x0),
(6.10136723e-8+0x1-0x1),(0x1b7-0x1b6),-(9.20841288e-8+0x0),(0.990662038*1.0),-(4.78891593e-8+0x1-0x1),(0.136340275+0x1-0x1));
local _ygzkH=CFrame.new((5346.70752+0x1-0x1),(1004.24329+0x1-0x1),(359.389008+0x0),(0.296962529+0x1-0x1),(6.42768185e-8+0x0),-(0.954889119+0x1-0x1),
-(7.37323518e-8+0x0),(0x1ab-0x1aa),(4.43832349e-8+0x0),(0.954889119+0x0),(5.72260639e-8+0x1-0x1),(0.296962529+0x1-0x1));
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xea59) end
local _Qa3B2=(game:GetService(((Ap2[7]("zzfqfbYbARcWRW",(0x51),3))))).LocalPlayer.Character.HumanoidRootPart.CFrame;
if(_Qa3B2.Position-dLoxD.Position).Magnitude<=(0x2*0x1+0x1)then
useAllSkill();
else
if(((1311*2776+2)%65)>=0x41)then end
TweenPlayer(dLoxD);
end
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x6896) end
if(_Qa3B2.Position-_lnzz.Position).Magnitude<=(0x14c-0x149)then
useAllSkill();
else
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xb358) end
TweenPlayer(_lnzz);
end
if(_Qa3B2.Position-_dj1.Position).Magnitude<=(0xdc-0xd9)then
useAllSkill();
else
TweenPlayer(_dj1);
end
if(_Qa3B2.Position-_ygzkH.Position).Magnitude<=(0x3d-0x3a)then
useAllSkill();
else
TweenPlayer(_ygzkH);
end
end
DoneSkillGun=(((1+1)==0x1));
DoneSkillSword=((0x0==0x1));
DoneSkillFruit=(((0x1-0x1)==0x2));
if(((3773*674+5)%39)>=0x27)then end
DoneSkillMelee=((not(0x0==0x0)));
function useAllSkill()
if DoneSkillFruit==((not(0x0==0x0)))then
for E6Z,gbk in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if gbk:IsA(((Ap2[7]("AzYfYRDb",(0x58),2))))then
if gbk.ToolTip==((Ap2[7]("XbbWftRezsRsfXfzAVbc",(0x12),3)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(gbk);
end
end
end
(game:service(((Ap2[7]("AWYcDAGYebeVcf",(0xa5),1)) .. (Ap2[7]("XDYqDfGfeVDAcq",(0xa5),1)) .. (Ap2[7]("YfYAGDDfeW",(0xa5),1))))):SendKeyEvent(((1<2)),((Ap2[7]("cW",(0xb6),6))),((2<1)),game);
wait((0x4a-0x4a));
(game:service(((Ap2[7]("VYqtXbXzXVADAq",(0xbc),5)) .. (Ap2[7]("bVqzXqXqXbftAf",(0xbc),5)) .. (Ap2[7]("qRqXAcAqXR",(0xbc),5))))):SendKeyEvent(((2<1)),((Ap2[7]("qb",(0x42),4))),((0x0==0x1)),game);
(game:service(((Ap2[7]("XYftfbfz",(0xd4),5)) .. (Ap2[7]("YAfXYYXY",(0xd4),5)) .. (Ap2[7]("fRYAfWfz",(0xd4),5)) .. (Ap2[7]("AcfXYXYR",(0xd4),5)) .. (Ap2[7]("fffDfb",(0xd4),5))))):SendKeyEvent((((0x1+0x0)==0x1)),((Ap2[7]("Ae",(0x6a),4))),((0x0==0x1)),game);
wait((0x0-0x0));
(game:service(((Ap2[7]("YWfYfYYt",(0x25),6)) .. (Ap2[7]("XXYbYRDs",(0x25),6)) .. (Ap2[7]("YWfGfcDX",(0x25),6)) .. (Ap2[7]("AtYqYRAz",(0x25),6)) .. (Ap2[7]("fYYqfc",(0x25),6))))):SendKeyEvent(((0x0==0x1)),((Ap2[7]("cD",(0xee),3))),(((0x1-0x1)==0x2)),game);
(game:service(((Ap2[7]("DtsYeReAes",(0x6f),5)) .. (Ap2[7]("szssGAsWeY",(0x6f),5)) .. (Ap2[7]("eWezGGsDsb",(0x6f),5)) .. (Ap2[7]("szsbsVes",(0x6f),5))))):SendKeyEvent(((1<2)),((Ap2[7]("eG",(0xa4),4))),((0x0==0x1)),game);
if Ap2[6](Ap2[10][2])~=273819350 then error(0x2f62) end
wait((0x7a-0x7a));
(game:service(((Ap2[7]("zAzcXYAYYb",(0x76),2)) .. (Ap2[7]("zezzYWXzYA",(0x76),2)) .. (Ap2[7]("ztXbYsXsXV",(0x76),2)) .. (Ap2[7]("zWXzADYA",(0x76),2))))):SendKeyEvent(((2<1)),((Ap2[7]("qG",(0x4c),1))),((not(0x0==0x0))),game);
(game:service(((Ap2[7]("fVfsYffX",(0x87),1)) .. (Ap2[7]("AqfzfVXV",(0x87),1)) .. (Ap2[7]("XGYqYDfX",(0x87),1)) .. (Ap2[7]("YefzfzYG",(0x87),1)) .. (Ap2[7]("XbfWYf",(0x87),1))))):SendKeyEvent(((0x0==0x0)),((Ap2[7]("Yt",(0x3f),5))),((0x0==0x1)),game);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x6e94) end
wait(((0+0x288)-0x288));
(game:service(((Ap2[7]("RqtYRbRGWA",(0xfa),1)) .. (Ap2[7]("cctscsWzWD",(0xfa),1)) .. (Ap2[7]("tVczcfWXRR",(0xfa),1)) .. (Ap2[7]("cctbWWRf",(0xfa),1))))):SendKeyEvent((((0x1-0x1)==0x2)),((Ap2[7]("DA",(0xc),6))),((not(0x0==0x0))),game);
(game:service(((Ap2[7]("bfVGbtVXVcqcXf",(0x9f),2)) .. (Ap2[7]("bqqcbcbzVWqDAX",(0x9f),2)) .. (Ap2[7]("bWVzqDzAqW",(0x9f),2))))):SendKeyEvent(((not(0x1==0x0))),((Ap2[7]("RD",(0x3f),3))),(((1+1)==0x1)),game);
if(((3431*1250+5)%13)>=0xd)then end
wait(((0+0x30a)-0x30a));
(game:service(((Ap2[7]("bYztzbzzzVqDqq",(0x34),5)) .. (Ap2[7]("VVzzzqzqzbbtqf",(0x34),5)) .. (Ap2[7]("zRzXqcqqzR",(0x34),5))))):SendKeyEvent((((1+1)==0x1)),((Ap2[7]("DR",(0xf3),6))),((2<1)),game);
DoneSkillFruit=((1<2));
end
if(((938*2857+5)%94)>=0x5e)then end
if DoneSkillMelee==((2<1))then
for ppHTx,vAn in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if vAn:IsA(((Ap2[7]("WctzWbRR",(0x5),1))))then
if vAn.ToolTip==((Ap2[7]("qzzRzXzbzf",(0xad),5)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(vAn);
end
end
end
(game:service(((Ap2[7]("RXRtRzRzRG",(0xa8),6)) .. (Ap2[7]("cWRYteWYWX",(0xa8),6)) .. (Ap2[7]("cccGtRWRbD",(0xa8),6)) .. (Ap2[7]("ReRYRVWX",(0xa8),6))))):SendKeyEvent(((not(0x1==0x0))),((Ap2[7]("Yz",(0x7d),1))),((2<1)),game);
if(((595*519+3)%22)>=0x16)then end
wait((0x142-0x142));
(game:service(((Ap2[7]("XRYefXDAGV",(0x96),1)) .. (Ap2[7]("fVYfXWGWGt",(0x96),1)) .. (Ap2[7]("YcfWXzGDDe",(0x96),1)) .. (Ap2[7]("fVYtYsDs",(0x96),1))))):SendKeyEvent(((0x0==0x1)),((Ap2[7]("RV",(0xa4),6))),((2<1)),game);
(game:service(((Ap2[7]("RetRRDWV",(0x2),1)) .. (Ap2[7]("tGtYWRtX",(0x2),1)) .. (Ap2[7]("cqcfRfWV",(0x2),1)) .. (Ap2[7]("WVtYWtRt",(0x2),1)) .. (Ap2[7]("csteRD",(0x2),1))))):SendKeyEvent(((not(0x1==0x0))),((Ap2[7]("WX",(0x9f),6))),((not(0x0==0x0))),game);
wait(((0+0x1fb)-0x1fb));
(game:service(((Ap2[7]("AbXqXRXVAA",(0x6e),4)) .. (Ap2[7]("AAXWffAfAe",(0x6e),4)) .. (Ap2[7]("zVXfYzYXAt",(0x6e),4)) .. (Ap2[7]("AAAXAsXz",(0x6e),4))))):SendKeyEvent((((0x1-0x1)==0x2)),((Ap2[7]("sf",(0x9),3))),((2<1)),game);
(game:service(((Ap2[7]("tecttWcfcbRbbe",(0xdc),2)) .. (Ap2[7]("cARbtbcYcqRsVf",(0xdc),2)) .. (Ap2[7]("tqRYRsWDRq",(0xdc),2))))):SendKeyEvent(((0x0==0x0)),((Ap2[7]("AA",(0xa0),1))),((not(0x0==0x0))),game);
wait((0x2fd-0x2fd));
(game:service(((Ap2[7]("besYzfzbAWWszDRAbzDc",(0xd3),3)) .. (Ap2[7]("WffADbAWXeRGGYAqsW",(0xd3),3))))):SendKeyEvent(((2<1)),((Ap2[7]("XA",(0xca),3))),(((1+1)==0x1)),game);
(game:service(((Ap2[7]("XcfWfsDbGqszsVDVcccR",(0x93),1)) .. (Ap2[7]("YRYeXtGcDGszseeAtG",(0x93),1))))):SendKeyEvent(((0x0==0x0)),((Ap2[7]("tR",(0x16),1))),((0x0==0x1)),game);
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x877e) end
wait((0x0-0x0));
(game:service(((Ap2[7]("zXzsVWXsXGYYYRfAfAYs",(0x26),6)) .. (Ap2[7]("zWzsXYXGAWAsXbfbDe",(0x26),6))))):SendKeyEvent((((1+1)==0x1)),((Ap2[7]("Ve",(0x3e),5))),(((1+1)==0x1)),game);
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x3fa3) end
DoneSkillMelee=((1<2));
end
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xbc41) end
if DoneSkillSword==(((1+1)==0x1))then
for haU,_rH4 in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _rH4:IsA(((Ap2[7]("bRzqqWAW",(0x54),1))))then
if _rH4.ToolTip==((Ap2[7]("AeGDeXbqqc",(0x23),3)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_rH4);
end
end
end
(game:service(((Ap2[7]("XqXXzbzzXfAbAefqAqYA",(0x60),4)) .. (Ap2[7]("qzzGYAAYXRAbAWYYAR",(0x60),4))))):SendKeyEvent((((0x1+0x0)==0x1)),((Ap2[7]("eV",(0xbb),1))),((not(0x0==0x0))),game);
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xac11) end
wait(((0+0x291)-0x291));
(game:service(((Ap2[7]("bDbVVVzs",(0xab),2)) .. (Ap2[7]("qzVfqGVt",(0xab),2)) .. (Ap2[7]("bDbRVeVz",(0xab),2)) .. (Ap2[7]("VsVAqGXX",(0xab),2)) .. (Ap2[7]("bVqAqe",(0xab),2))))):SendKeyEvent(((0x0==0x1)),((Ap2[7]("cb",(0x1b),5))),(((0x1-0x1)==0x2)),game);
(game:service(((Ap2[7]("GGczcWRtWR",(0xef),1)) .. (Ap2[7]("eYcRRXWYWz",(0xef),1)) .. (Ap2[7]("setYRDWVRA",(0xef),1)) .. (Ap2[7]("eYcAtbRq",(0xef),1))))):SendKeyEvent(((0x0==0x0)),((Ap2[7]("Re",(0xfa),2))),((not(0x0==0x0))),game);
if Ap2[6](Ap2[10][2])~=273819350 then error(0xee9f) end
wait((0x23c-0x23c));
(game:service(((Ap2[7]("RYctcbczcVtDtq",(0x84),5)) .. (Ap2[7]("WVczcqcqcbRttf",(0x84),5)) .. (Ap2[7]("cRcXtctqcR",(0x84),5))))):SendKeyEvent(((0x0==0x1)),((Ap2[7]("Vs",(0x2b),4))),((0x0==0x1)),game);
DoneSkillSword=((1<2));
end
if DoneSkillGun==((2<1))then
for JteT,CODm in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if CODm:IsA(((Ap2[7]("RYtbcAcc",(0xf2),4))))then
if CODm.ToolTip==((Ap2[7]("AsftYD",(0xd6),5)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(CODm);
end
end
end
(game:service(((Ap2[7]("WVWsRfWXbYbWzAVcqVXe",(0x7),1)) .. (Ap2[7]("cqRRcbRGVcbWzRzGzA",(0x7),1))))):SendKeyEvent((((2-1)==0x1)),((Ap2[7]("zY",(0xa8),3))),(((1+1)==0x1)),game);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x86ad) end
wait((0.1*1.0));
(game:service(((Ap2[7]("DeeDstsf",(0xf6),5)) .. (Ap2[7]("eGebeeDq",(0xf6),5)) .. (Ap2[7]("sqsVszsf",(0xf6),5)) .. (Ap2[7]("GVebeDee",(0xf6),5)) .. (Ap2[7]("ssetst",(0xf6),5))))):SendKeyEvent(((0x0==0x1)),((Ap2[7]("et",(0xbe),4))),(((1+1)==0x1)),game);
(game:service(((Ap2[7]("ztbYVRVAVszqzX",(0x27),5)) .. (Ap2[7]("qsbGVtVXVeVYzV",(0x27),5)) .. (Ap2[7]("bXbRbzbXVX",(0x27),5))))):SendKeyEvent(((1<2)),((Ap2[7]("ct",(0xb7),6))),((0x0==0x1)),game);
wait((0.1+0x0));
(game:service(((Ap2[7]("YzXGYVYefX",(0x79),1)) .. (Ap2[7]("AtXXAefbfG",(0x79),1)) .. (Ap2[7]("XbAtAYffYW",(0x79),1)) .. (Ap2[7]("AtXWfRYX",(0x79),1))))):SendKeyEvent(((not(0x0==0x0))),((Ap2[7]("bq",(0x22),4))),(((0x1-0x1)==0x2)),game);
DoneSkillGun=(((0x1+0x0)==0x1));
end
DoneSkillGun=(((0x1-0x1)==0x2));
DoneSkillSword=(((0x1-0x1)==0x2));
DoneSkillFruit=((not(0x0==0x0)));
if(((1556*3164+4)%36)>=0x24)then end
DoneSkillMelee=(((0x1-0x1)==0x2));
end
if(((992*1975+3)%85)>=0x55)then end
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.DragonDojo[((Ap2[7]("VWztzDAbDeAzYVDVGzXGGR",(0x58),1)) .. (Ap2[7]("zeqbzRAeDeAbYAGVGsGs",(0x58),1)))]then
pcall(function()
if((game:GetService(((Ap2[7]("tqRfbVVcVeqtqRAVAD",(0x19),1))))):WaitForChild(((Ap2[7]("RDWDqYffzAYARqWbVVRVVRYWRR",(0x1),3))))):FindFirstChild(((Ap2[7]("fffsfWDt",(0x8f),1))))then
CollectBlazeEmber();
end
end);
end
end
end);
CraftVolcanicMagnetButton=pUAM.DragonDojoTab:Button({
Title=((Ap2[7]("GWWVcDeWcsWVssqYWV",(0x3c),4)) .. (Ap2[7]("GWcDccetWAVtsGVXqs",(0x3c),4))),
Callback=function()
(((game:GetService(((Ap2[7]("RVctVGcAAVRcGDeAfq",(0xe4),3)) .. (Ap2[7]("tcWGWARbccADXYGV",(0xe4),3))))):WaitForChild(((Ap2[7]("YAzfsffGtDWsGG",(0x8f),3))))):WaitForChild(((Ap2[7]("YzXtXzADDXYb",(0x6e),4))))):InvokeServer(
((Ap2[7]("AcqzXGXGzbYbXeARAs",(0x58),4))),((Ap2[7]("VfzzqWqAzX",(0xb6),5))),((Ap2[7]("eAGWeVezsYesDftzcqRbRtWfbGVAbA",(0x8c),6))));
end
});
if(((1278*2189+6)%77)>=0x4d)then end
local ZRNn=pUAM.SeaEventTab:Section({
Title=((Ap2[7]("bXcecszcRYcVzXRWtGqzWfWf",(0x6b),5))),
TextXAlignment=((Ap2[7]("WtVcYczW",(0xc0),3)))
});
local _wpX={((Ap2[7]("fzXXAfAVXtXXXsXV",(0x42),5))),((Ap2[7]("setRtYtztzbfzYRGRVbebczf",(0xc3),2))),((Ap2[7]("qWtzbGzcszzA",(0xb),3)) .. (Ap2[7]("cctqfGbtbqtX",(0xb),3)) .. (Ap2[7]("qWtqbGRtszVf",(0xb),3))),((Ap2[7]("zYbXcqWWAeeGVAqzYt",(0x3),3)) .. (Ap2[7]("WYRAzbcWeeVDVYWzAR",(0x3),3))),((Ap2[7]("cetYsqcDtecRbYcsRGRbWsWcWV",(0xe2),4))),
((Ap2[7]("RstecettWXWqcRRsWWRtRVRVRf",(0x9),5))),((Ap2[7]("XtzDzXXeztXbYfXzAAAeAR",(0x54),4))),((Ap2[7]("WGDzfeXAzWtffRsGbVqsYb",(0x7),3)))};
local _yL89={((Ap2[7]("WV",(0xea),4))),((Ap2[7]("sG",(0xb4),6))),((Ap2[7]("Rs",(0x5e),1))),((Ap2[7]("Wc",(0xe9),4))),((Ap2[7]("tY",(0x2e),3))),((Ap2[7]("Yq",(0x72),5))),((Ap2[7]("qDetGbAXezef",(0x7d),5)))};
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xfd37) end
ChooseBoatDropdown=pUAM.SeaEventTab:Dropdown({
Title=((Ap2[7]("qRVtfsADqbGGAzXReqARARtb",(0x54),6))),
Values=_wpX,
Value=_G.Settings.SeaEvent[((Ap2[7]("XfzcAXqbVfYXYRDYfRDGGGGsDq",(0xfc),6)))],
Callback=function(gN63)
_G.Settings.SeaEvent[((Ap2[7]("WfRcbXcbtfVXVRzYqRzGXGXszq",(0x4c),6)))]=gN63;
(getgenv()).SaveSetting();
end
});
ChooseZoneDropdown=pUAM.SeaEventTab:Dropdown({
Title=((Ap2[7]("ftDAcXeWsYRbstefbssfsfqG",(0xfb),6))),
Values=_yL89,
Value=_G.Settings.SeaEvent[((Ap2[7]("VsqDAYAqAWXAAsXWDbffXcXVXG",(0x3c),5)))],
Callback=function(_LwFxo)
_G.Settings.SeaEvent[((Ap2[7]("zRXbAeXRVcYefXDtDXDWGWGVGD",(0xf6),6)))]=_LwFxo;
(getgenv()).SaveSetting();
end
});
BoatTweenSpeedSlider=pUAM.SeaEventTab:Slider({
Title=((Ap2[7]("AGsRDqYfcAss",(0xf9),4))),
Step=(0x12d-0x12c),
Value={
Min=((1+0x200)-0x200),
Max=(0x11*0x2+0x13c),
Default=_G.Settings.SeaEvent[((Ap2[7]("AWAAYtXD",(0x35),6)) .. (Ap2[7]("XbYsXVqY",(0x35),6)) .. (Ap2[7]("zRVXYsYs",(0x35),6)) .. (Ap2[7]("XWAGAqfY",(0x35),6)))]
},
Callback=function(zWr)
_G.Settings.SeaEvent[((Ap2[7]("GDsbsAsc",(0x73),5)) .. (Ap2[7]("feDseset",(0x73),5)) .. (Ap2[7]("sfsVfXGq",(0x73),5)) .. (Ap2[7]("eesesGec",(0x73),5)))]=zWr;
end
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xee48) end
AutoSailBoatToggle=pUAM.SeaEventTab:Toggle({
Title=((Ap2[7]("AYqRGfYRYeezDVDAtR",(0x56),6))),
Desc=((Ap2[7]("GbYXfXetXRVWtfqGbbVsWRcbzVWY",(0x3e),1)) .. (Ap2[7]("XYDAYbXGeszYbWWzVcWfVeczRY",(0x3e),1))),
Value=_G.Settings.SeaEvent[((Ap2[7]("YqYDfWAszqGfGcGRGG",(0xf5),6)))],
Callback=function(_is3U)
_G.Settings.SeaEvent[((Ap2[7]("esGVsDGXfstbcYcftq",(0xbc),6)))]=_is3U;
StopTween(_G.Settings.SeaEvent[((Ap2[7]("eeccXWDzVWtAYffGRD",(0x6e),3)))]);
(getgenv()).SaveSetting();
if not _G.Settings.SeaEvent[((Ap2[7]("AfYVYeGRtffqDtGseb",(0x39),2)))]then
_G.SeaSkill=((0x0==0x1));
Skillaimbot=((0x0==0x1));
end
end
});
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x88f4) end
local _D3r;
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.SeaEvent[((Ap2[7]("VAAXXDfqYVfGGADffRGsezcVtf",(0x70),1)))]==((Ap2[7]("GG",(0x72),2)))then
_D3r=CFrame.new(-(21998.375*1.0),(30.0006084+0x1-0x1),-(682.309143+0x0),(0.120013528*1.0),(0.00690158736+0x1-0x1),
(0.99274826+0x1-0x1),-(0.0574118942+0x0),(0.998350561+0x1-0x1),-(2.36509201e-10+0x0),-(0.991110802*1.0),-(0.0569955558+0x0),
(0.120211802+0x0));
elseif _G.Settings.SeaEvent[((Ap2[7]("XWXcXzYWebYzfGYVDGDRDRGtsA",(0x34),2)))]==((Ap2[7]("sq",(0x58),5)))then
_D3r=CFrame.new(-(26779.5215*1.0),(30.0005474+0x1-0x1),-(822.858032+0x0),(0.307457417+0x0),(0.019647358+0x1-0x1),
(0.951358974+0x1-0x1),-(0.0637726262+0x0),(0.997964442*1.0),-(4.15334017e-10+0x1-0x1),-(0.949422479*1.0),-(0.0606706589+0x0),
(0.308084518*1.0));
elseif _G.Settings.SeaEvent[((Ap2[7]("tAsDsYsqtGsctVcfVbRscscVRW",(0xd0),4)))]==((Ap2[7]("Rf",(0xd2),4)))then
_D3r=CFrame.new(-(31171.957+0x1-0x1),(30.0001011+0x1-0x1),-(2256.93774+0x0),(0.37637493+0x0),(0.0150483791+0x0),
(0.926345229+0x0),-(0.0399504974+0x0),(0.999201655+0x0),(2.70896673e-11*1.0),-(0.925605655+0x0),-(0.0370079502+0x1-0x1),
(0.376675636*1.0));
elseif _G.Settings.SeaEvent[((Ap2[7]("sDszeAeGcXcYWbRtczqtbRzeqq",(0xcb),1)))]==((Ap2[7]("cX",(0x2c),5)))then
_D3r=CFrame.new(-(34054.6875*1.0),(30.2187767+0x1-0x1),-(2560.12012+0x0),(0.0935864747+0x1-0x1),-(0.00122954219+0x1-0x1),
(0.995610416+0x0),(0.0624034069*1.0),(0.998040259+0x1-0x1),-(0.00463332096+0x1-0x1),-(0.993653536+0x0),(0.062563099+0x0),(0.0934797972+0x1-0x1));
elseif _G.Settings.SeaEvent[((Ap2[7]("GbsGqRXXYbzAAetqeDtVRYWWDf",(0x89),3)))]==((Ap2[7]("tY",(0xb3),4)))then
_D3r=CFrame.new(-(38887.5547*1.0),(30.0004578+0x1-0x1),-(2162.99023*1.0),-(0.188895494*1.0),-(0.00704088295+0x1-0x1),
(0.981971979+0x0),-(0.0372481011*1.0),(0.999306023+0x1-0x1),-(1.39882339e-9*1.0),-(0.981290519+0x1-0x1),-(0.0365765914*1.0),
-(0.189026669+0x1-0x1));
elseif _G.Settings.SeaEvent[((Ap2[7]("qcVbVRqeqVqAzGzWDDXzzzXGAf",(0x38),4)))]==((Ap2[7]("sR",(0x58),5)))then
_D3r=CFrame.new(-(44541.7617+0x1-0x1),(30.0003204+0x0),-(1244.8584*1.0),-(0.0844199061*1.0),-(0.00553312758*1.0),
(0.9964149+0x1-0x1),-(0.0654025897+0x0),(0.997858942+0x1-0x1),(2.02319411e-10+0x1-0x1),-(0.99428153+0x0),-(0.0651681125*1.0),
-(0.0846010372*1.0));
elseif _G.Settings.SeaEvent[((Ap2[7]("AAXzAGfAsYfGfWffDWGXGXGqss",(0x2e),2)))]==((Ap2[7]("GGGfXRGReRYY",(0xf0),2)))then
_D3r=CFrame.new(-(148073.359+0x0),(8.99999523+0x1-0x1),(7721.05078+0x0),-(0.0825930536*1.0),-(0.00000154416148+0x0),
(0.996583343*1.0),-(0.000018696026+0x0),(0x1c-0x1b),-(3.91858095e-13+0x1-0x1),-(0.996583343*1.0),-(0.0000186321486+0x0),
-(0.0825930536+0x1-0x1));
end
end
end);
end);
function CheckBoat()
for GnNp,q2B5s in pairs((game:GetService(((Ap2[7]("zGzXqqzYqGqfzAqqqz",(0xad),5))))).Boats:GetChildren())do
if q2B5s.Name==_G.Settings.SeaEvent[((Ap2[7]("qtXYzWYzGtAWYAAcfAfefeDDGV",(0x48),2)))]then
for _fSfc,pNb in pairs(q2B5s:GetChildren())do
if pNb.Name==((Ap2[7]("eWDDtXGteWGVcAetsX",(0xb4),4)))then
return q2B5s;
end
end
end
end
return(((1+1)==0x1));
end
if(((2658*1260+5)%44)==0x2a)then end
function CheckEnemiesBoat()
if(game:GetService(((Ap2[7]("fXfsfqGeeYefsfsceR",(0xe4),6))))).Enemies:FindFirstChild(((Ap2[7]("tztGcbstRsWWWRRX",(0x9d),6))))or
(game:GetService(((Ap2[7]("GscbcDWYWzbzVfbezV",(0xf2),1))))).Enemies:FindFirstChild(((Ap2[7]("YRfYfbfVDYDXssGWGfeVefsfcf",(0x15),2))))or
(game:GetService(((Ap2[7]("AqYsfXYtYbfWfWDGeD",(0x3d),2))))).Enemies:FindFirstChild(((Ap2[7]("feYbfbGb",(0x4c),2)) .. (Ap2[7]("YGGsDXft",(0x4c),2)) .. (Ap2[7]("GGfRfsDW",(0x4c),2)) .. (Ap2[7]("fefsfbfR",(0x4c),2)) .. (Ap2[7]("DXDt",(0x4c),2))))then
return((not(0x1==0x0)));
end
return(((1+1)==0x1));
end
function CheckShark()
if(((1400*3473+4)%70)==0x3e)then end
for _BRhLN,_gbBg in pairs((game:GetService(((Ap2[7]("GtDGDsGfGXGtebezsY",(0xab),4))))).Enemies:GetChildren())do
if _gbBg.Name==((Ap2[7]("GVeccGcGWA",(0xe4),1)))and _gbBg:FindFirstChild(((Ap2[7]("WqceRfWDRbWXWWbG",(0x2),4))))and _gbBg:FindFirstChild(((Ap2[7]("sccADccAstcf",(0xe8),3)) .. (Ap2[7]("bttARceYectA",(0xe8),3)) .. (Ap2[7]("AteXfcAY",(0xe8),3))))and
_gbBg.Humanoid.Health>((0+0x149)-0x149)then
if(game:GetService(((Ap2[7]("fXfcDYfRfqDVDVGsse",(0x2b),2))))).Enemies:FindFirstChild(((Ap2[7]("WWWWVfVfqz",(0xb6),2))))then
if(_gbBg.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x10*0x2+0xa8)then
return(((0x1+0x0)==0x1));
end
end
end
end
return((2<1));
end
function CheckPiranha()
for _pbDp,_VVhG in pairs((game:GetService(((Ap2[7]("cARbWYVebcbsVGVYbW",(0x1b),5))))).Enemies:GetChildren())do
if _VVhG.Name==((Ap2[7]("zebRVYzbzDzzzG",(0xab),5)))and _VVhG:FindFirstChild(((Ap2[7]("cWcVcqReWRWGWDqt",(0xc8),2))))and _VVhG:FindFirstChild(((Ap2[7]("WYcttVWYRtVe",(0xf8),1)) .. (Ap2[7]("cftcWYWbRcbV",(0xf8),1)) .. (Ap2[7]("RRtbcYRs",(0xf8),1))))and
_VVhG.Humanoid.Health>(0xd0-0xd0)then
if(game:GetService(((Ap2[7]("XRfzfAGVGRebeqeAcX",(0x95),1))))).Enemies:FindFirstChild(((Ap2[7]("RWWWbRbeqXqXVX",(0x77),6))))then
if(_VVhG.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
((200+0x3b)-0x3b)then
return(((0x1+0x0)==0x1));
end
end
end
end
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xc183) end
return(((1+1)==0x1));
end
if Ap2[6](Ap2[10][2])~=273819350 then error(0xe5e2) end
function AddEsp(NWSlJ,CjXi)
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xc675) end
local _cSxv=Instance.new(((Ap2[7]("qVbWbVVYqAVcqbqXzfAGqbzV",(0x2b),4))));
if(((855*4026+3)%23)>=0x17)then end
local _qlv01=Instance.new(((Ap2[7]("WqVAWXWfsXtDGGWsWG",(0xf),3))));
_cSxv.Parent=CjXi;
if(((2054*2293+2)%73)==0x48)then end
_cSxv.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
_cSxv.Active=((0x0==0x0));
if(((3934*224+2)%41)==0x13)then end
_cSxv.Name=NWSlJ;
_cSxv.AlwaysOnTop=((1<2));
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x71e6) end
_cSxv.LightInfluence=(0x25-0x24);
_cSxv.Size=UDim2.new((0xc-0xc),((200+0xf6)-0xf6),(0x118-0x118),(0xb*0x2+0x1c));
if(((2557*1607+6)%63)==0x5)then end
_cSxv.StudsOffset=Vector3.new((0x5-0x5),(2.5+0x1-0x1),(0x33a-0x33a));
_qlv01.Parent=_cSxv;
_qlv01.BackgroundColor3=Color3.fromRGB((0x11*0x2+0xdd),(0x10e-0xf),(0x9f6-0x8f7));
_qlv01.BackgroundTransparency=(0x189-0x188);
_qlv01.Size=UDim2.new((0xf4-0xf3),(0x277-0x277),(0x1ed-0x1ec),(0x80-0x80));
if(((2061*2439+2)%28)==0x14)then end
_qlv01.Font=Enum.Font.GothamBold;
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x13ab) end
_qlv01.TextColor3=Color3.fromRGB((0x1c*0x9+0x3),(0x20*0x7+0x1f),(0x55*0x2+0x55));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x1f64) end
_qlv01.TextSize=(0x1b3-0x1a4);
if(((3782*2087+4)%55)>=0x37)then end
_qlv01.Text="";
end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.SeaEvent[((Ap2[7]("RccecVcVbqRctstDce",(0x1),5)))]then
if not CheckBoat()then
local JP9=CFrame.new(-(16927.451171875+0x1-0x1),(9.0863618850708+0x0),(433.8642883300781*1.0));
if(JP9.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
((2000+0x132)-0x132)then
BTP(JP9);
else
BuyBoat=TweenPlayer(JP9);
end
if((CFrame.new((-(16927.451171875*1.0)),(9.0863618850708+0x0),(433.8642883300781*1.0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x37b-0x371)then
if BuyBoat then
BuyBoat:Stop();
end
(game:GetService(((Ap2[7]("qYbtVRbWbV",(0x26),5)) .. (Ap2[7]("VfbbVqbYbX",(0x26),5)) .. (Ap2[7]("qfVcbGVGbG",(0x26),5)) .. (Ap2[7]("Vsbt",(0x26),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XeXGAfcfAqXbXc",(0xd2),3))),_G.Settings
.SeaEvent[((Ap2[7]("eeDVsseWeYtXtYWqqVtYVbbsqV",(0xbd),1)))]);
for T4rkf,qjLlD in pairs((game:GetService(((Ap2[7]("WYVAzbqRbsDGVAXztc",(0x3),3))))).Boats:GetChildren())do
if qjLlD.Name==_G.Settings.SeaEvent[((Ap2[7]("cctbtRcecVcARGRWzDVsRzbYWD",(0xe8),4)))]then
if(qjLlD.VehicleSeat.CFrame.Position-
(game:GetService(((Ap2[7]("YVAeYeAfYbYDYt",(0x79),4))))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0xe10-0xdac)then
AddEsp(((Ap2[7]("cWRstYWRWXbsRfqfbX",(0x84),6))),qjLlD);
end
end
end
wait((0x28d-0x28c));
end
elseif CheckBoat()then
for jhTk,_mG8E in pairs((game:GetService(((Ap2[7]("VVqtzeqRXVXWAcAeAs",(0xb9),5))))).Boats:GetChildren())do
if _mG8E.Name==_G.Settings.SeaEvent[((Ap2[7]("VzVYVXVbqfVsqWzAfRAVzGXtzR",(0x2e),4)))]then
if _mG8E:FindFirstChild(((Ap2[7]("WcttRbtDtccARsRbRb",(0x84),5))))then
if(game.Players.LocalPlayer.Character:WaitForChild(((Ap2[7]("YXYYYfYWfzfRfceV",(0x43),2))))).Sit==(((0x1-0x1)==0x2))then
if CheckShark()and _G.Settings.SeaEvent[((Ap2[7]("DGGGDVGVGAYssVtWtfsAGDRbWRbDcc",(0x9f),6)))]or
(game:GetService(((Ap2[7]("DqGGGbsDtXtAcAcstt",(0xc6),6))))).Enemies:FindFirstChild(((Ap2[7]("ctRbWDWARzbzbcVzVGbfbG",(0x98),5))))and
_G.Settings.SeaEvent[((Ap2[7]("sfAzcfGAzRtDzV",(0x16),3)) .. (Ap2[7]("DYGbbsqYWzXGbq",(0x16),3)) .. (Ap2[7]("VfGbtsYAtRzDAz",(0x16),3)))]or CheckPiranha()and
_G.Settings.SeaEvent[((Ap2[7]("GsRttWbzWWfAcYWDqG",(0xe),3)) .. (Ap2[7]("ccAWDVRzqXDfqezf",(0xe),3)))]or
(game:GetService(((Ap2[7]("cVtRtbctcGcVWAWDWs",(0xf0),4))))).Enemies:FindFirstChild(((Ap2[7]("ctsqbzqfqYbt",(0x75),6)) .. (Ap2[7]("WRRWtsqsVqzD",(0x75),6)) .. (Ap2[7]("VcVGVWqz",(0x75),6))))and
_G.Settings.SeaEvent[((Ap2[7]("sYDfDcGfRstesXeDeq",(0xaf),4)) .. (Ap2[7]("cfsYGDDzGzRbtqeDse",(0xaf),4)) .. (Ap2[7]("fbctsXGVGReRebeD",(0xaf),4)))]or
(game:GetService(((Ap2[7]("tXbAXqfqeVbVWWDWRW",(0x21),3))))).Enemies:FindFirstChild(((Ap2[7]("qfzAztAeffXWfefq",(0x4d),1))))and
_G.Settings.SeaEvent[((Ap2[7]("zfbDbRVDYtXszAqGqzDA",(0x30),4)) .. (Ap2[7]("qVVAbzVXVDYVzzqzzfzA",(0x30),4)))]or
(game:GetService(((Ap2[7]("ezDDebsRsststWWqWG",(0xba),1))))).Enemies:FindFirstChild(((Ap2[7]("RftzRWRVbWVsqsqRqYAcAXXXfY",(0xff),1))))and
_G.Settings.SeaEvent[((Ap2[7]("YcGeXqAXAeGA",(0x66),2)) .. (Ap2[7]("XeYeGVAsAcfA",(0x66),2)) .. (Ap2[7]("YVGeAtAXYRYX",(0x66),2)) .. (Ap2[7]("XRAYAbAVYYYX",(0x66),2)))]or
(game:GetService(((Ap2[7]("tXRGbzVWVXqeqtAzXR",(0x1b),1))))).Enemies:FindFirstChild(((Ap2[7]("XeYXDqDqGe",(0x9c),1)) .. (Ap2[7]("ffXqDqDqDb",(0x9c),1)) .. (Ap2[7]("fYXWDqDeDG",(0x9c),1)) .. (Ap2[7]("fsYVGc",(0x9c),1))))and
_G.Settings.SeaEvent[((Ap2[7]("qVXActWAqWsGRcXXstXf",(0xe8),3)) .. (Ap2[7]("zczXbWRGVcfXDceXWcAY",(0xe8),3)) .. (Ap2[7]("WccARcVAAcGXsWDGeczA",(0xe8),3)))]or CheckSeaBeast()and
_G.Settings.SeaEvent[((Ap2[7]("WWAAAzAsXGqtDXDqGtYV",(0xb),6)) .. (Ap2[7]("AsYAYcYXYVfffWDtfz",(0xb),6)))]then
if stoppos then
stoppos:Stop();
end
else
stoppos=TweenPlayer(_mG8E.VehicleSeat.CFrame*CFrame.new((0x19e-0x19e),(0x1b3-0x1b2),(0x23f-0x23f)));
end
else
repeat
wait();
StopTweenBoat=TweenBoat(_D3r);
until CheckShark()and _G.Settings.SeaEvent[((Ap2[7]("cqRqReWeRRtXVeqDVbbRRVXGAfAVzY",(0x46),6)))]or
(game:GetService(((Ap2[7]("AGGXDqGYDGDfGADqDz",(0xdd),5))))).Enemies:FindFirstChild(((Ap2[7]("XDYeDDGWsfsVsAcVtcRcRG",(0xa2),1))))and
_G.Settings.SeaEvent[((Ap2[7]("DGecWXAtWf",(0x58),3)) .. (Ap2[7]("DGDcVXGcbf",(0x58),3)) .. (Ap2[7]("WAWtVXAcqY",(0x58),3)) .. (Ap2[7]("eXtcsAsttX",(0x58),3)) .. (Ap2[7]("AA",(0x58),3)))]or CheckPiranha()and
_G.Settings.SeaEvent[((Ap2[7]("zYXGWARqqt",(0x3),3)) .. (Ap2[7]("zYYGVAqzct",(0x3),3)) .. (Ap2[7]("AeqGVAezzc",(0x3),3)) .. (Ap2[7]("qzsR",(0x3),3)))]or
(game:GetService(((Ap2[7]("XDXWAYYRfefsDsDVfq",(0x10),6))))).Enemies:FindFirstChild(((Ap2[7]("ftAqeztftYet",(0xd5),6)) .. (Ap2[7]("GRDWYstssqcD",(0xd5),6)) .. (Ap2[7]("scsGsWtz",(0xd5),6))))and
_G.Settings.SeaEvent[((Ap2[7]("WscbRtRXqYzfbc",(0xfc),1)) .. (Ap2[7]("tDtDzbtcRWbebX",(0xfc),1)) .. (Ap2[7]("VeRRRqRRWGcGqG",(0xfc),1)) .. (Ap2[7]("cftDWqRRWX",(0xfc),1)))]or
(game:GetService(((Ap2[7]("sqtscXtttbcWcWRGbD",(0xdd),2))))).Enemies:FindFirstChild(((Ap2[7]("RtXsbGsAzARqYVWc",(0x22),3))))and
_G.Settings.SeaEvent[((Ap2[7]("eGYcAqfX",(0xdb),3)) .. (Ap2[7]("WDstYVYe",(0xdb),3)) .. (Ap2[7]("AGARDWzY",(0xdb),3)) .. (Ap2[7]("cAYcsqVY",(0xdb),3)) .. (Ap2[7]("cDztbzAA",(0xdb),3)))]or
(game:GetService(((Ap2[7]("scDDGRDqGAezsVsRsf",(0x67),5))))).Enemies:FindFirstChild(((Ap2[7]("RzcWcsRVczWfVWWXWqbGVXVYVe",(0xfb),4))))and
_G.Settings.SeaEvent[((Ap2[7]("fcYcXYGteeGqDbYztscGczsD",(0xc4),6)) .. (Ap2[7]("fGfVDfGYGVezDtYzsVcGtWRG",(0xc4),6)))]or
(game:GetService(((Ap2[7]("tWWeRDWtRfWVRWRDRA",(0x90),5))))).Enemies:FindFirstChild(((Ap2[7]("zWVseGsARzAc",(0xe3),3)) .. (Ap2[7]("tcVecGDXAqet",(0xe3),3)) .. (Ap2[7]("zWVeeGYXRzfW",(0xe3),3))))and
_G.Settings.SeaEvent[((Ap2[7]("YtzczzXcGVfbYeARYDse",(0x65),4)) .. (Ap2[7]("AcXGXAAsXcAVesDGAzfG",(0x65),4)) .. (Ap2[7]("zWXRGffeXWAcYXYWYVfA",(0x65),4)))]or CheckSeaBeast()and
_G.Settings.SeaEvent[((Ap2[7]("DRtGeDAVfsRYeq",(0x85),3)) .. (Ap2[7]("sRzsfXVqsYYfGV",(0x85),3)) .. (Ap2[7]("GARbDsqfYb",(0x85),3)))]or
(game.Players.LocalPlayer.Character:WaitForChild(((Ap2[7]("XbqDzAXYzRzqXcAf",(0x50),4))))).Sit==(((0x1-0x1)==0x2))or
_G.Settings.SeaEvent[((Ap2[7]("bfVVVeXRffqqztXsAb",(0x89),2)))]==((0x0==0x1));
if StopTweenBoat then
StopTweenBoat:Stop();
end
(game:GetService(((Ap2[7]("qczAzRXRYD",(0x7e),2)) .. (Ap2[7]("qqzsYfXsAc",(0x7e),2)) .. (Ap2[7]("zXXDAzzzXG",(0x7e),2)) .. (Ap2[7]("zfXsXbAc",(0x7e),2))))):SendKeyEvent(((not(0x1==0x0))),((32+0xab)-0xab),((0x0==0x1)),game);
wait((0.1+0x1-0x1));
(game:GetService(((Ap2[7]("cVReWeVX",(0xd2),2)) .. (Ap2[7]("btRbWqWA",(0xd2),2)) .. (Ap2[7]("cVRfRzWt",(0xd2),2)) .. (Ap2[7]("WXRRWqVc",(0xd2),2)) .. (Ap2[7]("ReWRWz",(0xd2),2))))):SendKeyEvent(((0x0==0x1)),(0x4a0-0x480),((2<1)),game);
end
end
end
end
end
end
end);
end
end);
if(((400*3863+1)%66)>=0x42)then end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.SeaEvent[((Ap2[7]("sqGccfGzcfeAYWbGVb",(0x16),3)))]then
if CheckShark()and _G.Settings.SeaEvent[((Ap2[7]("ztRRVRtVsztWAqYXGXqAbezGXGVeVD",(0x3f),3)))]or
(game:GetService(((Ap2[7]("VcqXqszzXWXbAbYYAf",(0x3b),6))))).Enemies:FindFirstChild(((Ap2[7]("qtbesYeAGVbRteVDGARzfc",(0x83),3))))and
_G.Settings.SeaEvent[((Ap2[7]("XGfDDRGDAt",(0x5c),5)) .. (Ap2[7]("XYYXDbGeAt",(0x5c),5)) .. (Ap2[7]("AXYDDbDcGs",(0x5c),5)) .. (Ap2[7]("fefYGeGRDR",(0x5c),5)) .. (Ap2[7]("Yz",(0x5c),5)))]or CheckPiranha()and
_G.Settings.SeaEvent[((Ap2[7]("GstDfbfqDDsz",(0x38),2)) .. (Ap2[7]("fDGDtWDGDsGz",(0x38),2)) .. (Ap2[7]("DfDfDDGtDq",(0x38),2)))]or
(game:GetService(((Ap2[7]("tzcecVWGbAbYVYVtbc",(0x85),6))))).Enemies:FindFirstChild(((Ap2[7]("fRAbAsYssDGeYbfq",(0x7c),4)) .. (Ap2[7]("XceGfVYRYsfsfcfA",(0x7c),4))))and
_G.Settings.SeaEvent[((Ap2[7]("RDWGVzXbbebtqXXYYzqsqcqzYR",(0x8d),2)) .. (Ap2[7]("RGWcbfWzbqqVYAVAqRqDARDDXf",(0x8d),2)))]or
(game:GetService(((Ap2[7]("sttAGebqeGeVDfAWXf",(0x89),3))))).Enemies:FindFirstChild(((Ap2[7]("qXbRVfzGVtztzGqG",(0xab),5))))and
_G.Settings.SeaEvent[((Ap2[7]("zXzqXtVV",(0x5b),6)) .. (Ap2[7]("zfqWVcWb",(0x5b),6)) .. (Ap2[7]("qcVAWfXc",(0x5b),6)) .. (Ap2[7]("RAzqXeXW",(0x5b),6)) .. (Ap2[7]("zAzfzWqz",(0x5b),6)))]or
(game:GetService(((Ap2[7]("RfAcszRDqRRAsesVWX",(0x3a),3))))).Enemies:FindFirstChild(((Ap2[7]("qYbeVqbtVYbeqYqzzfzXzGzGqW",(0x25),5))))and
_G.Settings.SeaEvent[((Ap2[7]("XcRYRVeActVARWVGYcRXWtqf",(0x8),3)) .. (Ap2[7]("bcqAWcbAYcqXqWVGtcRXzcVX",(0x8),3)))]or
(game:GetService(((Ap2[7]("cAcRRfcWczRqRqWtVs",(0xca),2))))).Enemies:FindFirstChild(((Ap2[7]("eXDDGtDeGXDD",(0xe6),5)) .. (Ap2[7]("ssGzDWDcDXef",(0xe6),5)) .. (Ap2[7]("DYDDDVDeDXDD",(0xe6),5))))and
_G.Settings.SeaEvent[((Ap2[7]("WfeVeztsRcVetqcXceVA",(0xe6),2)) .. (Ap2[7]("sYetcRbttRtYcbcYRYbY",(0xe6),2)) .. (Ap2[7]("eqsetXtAtetDWWqDRsRD",(0xe6),2)))]or CheckSeaBeast()and
_G.Settings.SeaEvent[((Ap2[7]("sYtXtRGz",(0xd9),6)) .. (Ap2[7]("sGeVGWfq",(0xd9),6)) .. (Ap2[7]("etGzfGtW",(0xd9),6)) .. (Ap2[7]("eDsAsssz",(0xd9),6)) .. (Ap2[7]("sztccA",(0xd9),6)))]then
if game.Players.LocalPlayer.Character.Humanoid.Sit==((1<2))then
(game:GetService(((Ap2[7]("RXtGtWAVtAXDDtqbAAYe",(0xbc),3)) .. (Ap2[7]("DDDcRVtAWGAcAzbXAD",(0xbc),3))))):SendKeyEvent(((1<2)),(0x19c-0x17c),((0x0==0x1)),game);
wait((0.1*1.0));
(game:GetService(((Ap2[7]("GVezeYeRsftfcV",(0x5),2)) .. (Ap2[7]("ettfefecsGsqRR",(0x5),2)) .. (Ap2[7]("eGscsqtWtG",(0x5),2))))):SendKeyEvent((((1+1)==0x1)),((32+0x1ae)-0x1ae),((not(0x0==0x0))),game);
end
end
end
end
end);
end);
if(((495*150+2)%52)>=0x34)then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.SeaEvent[((Ap2[7]("WqWDbWRstqqfqcqRqG",(0x65),6)))]then
pcall(function()
if _G.Settings.SeaEvent[((Ap2[7]("tWtYsztAVYWGtVRXcY",(0xda),4)))]and
(game:GetService(((Ap2[7]("YqXfYVfcfeDtDRsVsD",(0x79),1))))).Enemies:FindFirstChild(((Ap2[7]("YcXWYeYX",(0x83),1)) .. (Ap2[7]("DzYAYsYV",(0x83),1)) .. (Ap2[7]("AtDYAtYV",(0x83),1)) .. (Ap2[7]("XYXXfXfR",(0x83),1))))and
_G.Settings.SeaEvent[((Ap2[7]("cVsteGqfccGctDtXzz",(0x14),3)) .. (Ap2[7]("AVstDstGAVctGGWfqc",(0x14),3)) .. (Ap2[7]("stYGRADVzcAsVGcb",(0x14),3)))]then
for Hrj,VcxHc in pairs((game:GetService(((Ap2[7]("bVztqezRzVzWqcqeqs",(0x31),5))))).Enemies:GetChildren())do
if(game:GetService(((Ap2[7]("sWeteRsesfsWtzcYcG",(0xce),4))))).Enemies:FindFirstChild(((Ap2[7]("fRAbAsYssDGe",(0x7c),4)) .. (Ap2[7]("XqYXAfezDsfD",(0x7c),4)) .. (Ap2[7]("AfYfYGAV",(0x7c),4))))then
if VcxHc.Name==((Ap2[7]("YffAftGeAAeseGez",(0x8d),1)) .. (Ap2[7]("AYstXeGWGbDesYst",(0x8d),1)))then
if VcxHc:FindFirstChild(((Ap2[7]("eYfRDsGtGXGDGzec",(0xa6),4))))and VcxHc:FindFirstChild(((Ap2[7]("RbRsReVR",(0xd6),2)) .. (Ap2[7]("RcRWRbWD",(0xd6),2)) .. (Ap2[7]("ccRGRbVX",(0xd6),2)) .. (Ap2[7]("ccRYWRVY",(0xd6),2))))and
VcxHc.Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService(((Ap2[7]("YWfYDAGsGbGtDzsftfec",(0xe0),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("cbRYRtWqbAVeADVsVVVGqVzYzYXXAc",(0x8c),2)))]);
TweenPlayer(VcxHc.HumanoidRootPart.CFrame*Pos);
Attack();
_G.SeaSkill=((2<1));
until not _G.Settings.SeaEvent[((Ap2[7]("YzAVXXGteesXDG",(0xf3),6)) .. (Ap2[7]("feDRDcYzAYetse",(0xf3),6)) .. (Ap2[7]("AWzsGsDqeDfqYD",(0xf3),6)) .. (Ap2[7]("GYDqGDetec",(0xf3),6)))]or(not VcxHc.Parent)or
VcxHc.Humanoid.Health<=(0x0-0x0);
end
end
end
end
elseif _G.Settings.SeaEvent[((Ap2[7]("ssDXssssftGssVeqst",(0x6c),5)))]and
(game:GetService(((Ap2[7]("AsAqYGfVDcDRGReXGA",(0xfd),6))))).Enemies:FindFirstChild(((Ap2[7]("ccWfRbqXbAWVbqzt",(0xba),2))))and
_G.Settings.SeaEvent[((Ap2[7]("tbDDDeDbts",(0x30),2)) .. (Ap2[7]("tbDeDteXtY",(0x30),2)) .. (Ap2[7]("ftDXDWGctA",(0x30),2)) .. (Ap2[7]("fbDRGYeqRt",(0x30),2)))]then
for Xhph,Eun in pairs((game:GetService(((Ap2[7]("qXqsqqXeAYAfYfYcAR",(0x34),6))))).Enemies:GetChildren())do
if(game:GetService(((Ap2[7]("cXccRYcRcqRVRVWsVe",(0xcb),2))))).Enemies:FindFirstChild(((Ap2[7]("GtbVeAsstczbAAYs",(0xbc),3))))then
repeat
(game:GetService(((Ap2[7]("eseqsVcfctcDtWRzWzRG",(0xa4),6))))).Heartbeat:wait();
local BoatCFrame=Eun.Engine.CFrame;
if(BoatCFrame.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0xb*0x4+0x6)then
_G.SeaSkill=(((0x1+0x0)==0x1));
else
_G.SeaSkill=(((1+1)==0x1));
end
TweenPlayer(BoatCFrame);
AutoHaki();
Skillaimbot=((not(0x1==0x0)));
AimSkill=Eun.Engine.CFrame*CFrame.new((0x138-0x138),(-(0x9*0x1+0x6)),(0x19-0x19));
AimBotSkillPosition=AimSkill.Position;
until not Eun.Parent or Eun.Health<(0xda-0xda)or
(not(game:GetService(((Ap2[7]("DXDcGYDRDqGVGVeste",(0x1b),2))))).Enemies:FindFirstChild(((Ap2[7]("fRGDDVtAeYGqezcc",(0x19),2)))))or
(not Eun:FindFirstChild(((Ap2[7]("VssXfVWeffWq",(0x15),3)))))or(not _G.Settings.SeaEvent[((Ap2[7]("bzVAVsAY",(0xa5),2)) .. (Ap2[7]("bbqDXeff",(0xa5),2)) .. (Ap2[7]("VezqYbqe",(0xa5),2)) .. (Ap2[7]("AqVAVcqD",(0xa5),2)) .. (Ap2[7]("bqVbqDXX",(0xa5),2)))]);
Skillaimbot=((0x0==0x1));
_G.SeaSkill=((not(0x0==0x0)));
end
end
elseif _G.Settings.SeaEvent[((Ap2[7]("WeAcVWezeWDAffVGVD",(0x1e),3)))]and
(game:GetService(((Ap2[7]("YGXXAqXYAGAfXAfqfz",(0x45),5))))).Enemies:FindFirstChild(((Ap2[7]("WzRWRsWV",(0xb),4)) .. (Ap2[7]("cWRzVYRb",(0xb),4)) .. (Ap2[7]("RqReWGVb",(0xb),4)) .. (Ap2[7]("cVRWWYWV",(0xb),4)) .. (Ap2[7]("RWRz",(0xb),4))))and
_G.Settings.SeaEvent[((Ap2[7]("RWDqRXeXXAGeWGsGseXD",(0xef),3)) .. (Ap2[7]("WzWzzfsDffAfGGAGWsAG",(0xef),3)) .. (Ap2[7]("zzVqcAXXzfsfesfXesze",(0xef),3)))]then
for dz0h,_VSz in pairs((game:GetService(((Ap2[7]("VcqDzRqqzAXzAVARAf",(0x37),5))))).Enemies:GetChildren())do
if(game:GetService(((Ap2[7]("qXbVbzVWVtqXzDzszR",(0x33),4))))).Enemies:FindFirstChild(((Ap2[7]("WzVcWsVqzeqbXeXeze",(0x51),6)) .. (Ap2[7]("bfbWVAqXqWzVVeXAAD",(0x51),6))))then
repeat
(game:GetService(((Ap2[7]("tqsXsbcbtztsttcRRGRt",(0xdc),4))))).Heartbeat:wait();
local BoatCFrame=_VSz.Engine.CFrame;
AutoHaki();
if(BoatCFrame.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
((50+0x34d)-0x34d)then
_G.SeaSkill=(((2-1)==0x1));
else
_G.SeaSkill=(((1+1)==0x1));
end
TweenPlayer(BoatCFrame);
Skillaimbot=(((0x1+0x0)==0x1));
AimSkill=_VSz.Engine.CFrame*CFrame.new((0x0-0x0),(-(0xe*0x1+0x1)),(0x16a-0x16a));
AimBotSkillPosition=AimSkill.Position;
until not _VSz.Parent or _VSz.Health.Value<(0x8f-0x8f)or
(not(game:GetService(((Ap2[7]("DtfGfsDfDXDtGbGzeY",(0x9b),4))))).Enemies:FindFirstChild(((Ap2[7]("RtcqVXWcWAbWbAVAzA",(0xb7),2)) .. (Ap2[7]("RDRbWeWsWbWRzAVeVf",(0xb7),2)))))or
(not _VSz:FindFirstChild(((Ap2[7]("eDeYeqssssRs",(0xc),2)))))or
(not _G.Settings.SeaEvent[((Ap2[7]("ezcbGDGeGbcs",(0x20),2)) .. (Ap2[7]("DbebRfGVGzss",(0x20),2)) .. (Ap2[7]("eqcbGqGesXee",(0x20),2)) .. (Ap2[7]("sfcbGzGbsXee",(0x20),2)) .. (Ap2[7]("GXGteYefetee",(0x20),2)))]);
Skillaimbot=((2<1));
_G.SeaSkill=((not(0x0==0x0)));
end
end
elseif _G.Settings.SeaEvent[((Ap2[7]("YeAbffXzzeDWGAGYDV",(0xfd),6)))]and
(game:GetService(((Ap2[7]("qDqAqRYesAVVWsDfRz",(0x25),3))))).Enemies:FindFirstChild(((Ap2[7]("DVGGGzeXeGefcRsqsecXteceWe",(0xf2),2))))and
_G.Settings.SeaEvent[((Ap2[7]("ctsAeWWGRcDXztDf",(0xa8),3)) .. (Ap2[7]("qcYXAccXbcXYRVtA",(0xa8),3)) .. (Ap2[7]("qcYAAcbAbcYXtWGG",(0xa8),3)))]then
for ERf,JvDv2 in pairs((game:GetService(((Ap2[7]("RztDRbWRWsbsbWzqzG",(0xfa),1))))).Enemies:GetChildren())do
if(game:GetService(((Ap2[7]("sfDqebsXeWeGsfebec",(0xec),5))))).Enemies:FindFirstChild(((Ap2[7]("YeAYXqYDAeYRGYYsfGfbDsDcDV",(0x72),4))))then
repeat
(game:GetService(((Ap2[7]("GRtqtXWYWAWGbbbDbfze",(0xea),1))))).Heartbeat:wait();
local BoatCFrame=JvDv2.Engine.CFrame;
if(BoatCFrame.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
((50+0x278)-0x278)then
_G.SeaSkill=(((2-1)==0x1));
else
_G.SeaSkill=(((1+1)==0x1));
end
TweenPlayer(BoatCFrame);
Skillaimbot=((0x0==0x0));
AutoHaki();
AimSkill=JvDv2.Engine.CFrame*CFrame.new((0x7c-0x7c),(-(0x12c-0x11d)),(0x188-0x188));
AimBotSkillPosition=AimSkill.Position;
until not JvDv2.Parent or JvDv2.Health.Value<(0xf3-0xf3)or
(not(game:GetService(((Ap2[7]("GRAAGDGRDzYGtcfzcA",(0x1b),3))))).Enemies:FindFirstChild(((Ap2[7]("bVWcWGbWWVVAzcbqVbqfqqzXzD",(0x19),4)))))or
(not JvDv2:FindFirstChild(((Ap2[7]("sqsbttcAcAbA",(0xf2),2)))))or
(not _G.Settings.SeaEvent[((Ap2[7]("YbtDcYcbsA",(0xc7),6)) .. (Ap2[7]("YbtYcXttse",(0xc7),6)) .. (Ap2[7]("tXsecXcXtX",(0xc7),6)) .. (Ap2[7]("sGtseXDscG",(0xc7),6)) .. (Ap2[7]("sRtYttcs",(0xc7),6)))]);
Skillaimbot=((2<1));
_G.SeaSkill=((2<1));
end
end
elseif _G.Settings.SeaEvent[((Ap2[7]("ttRzRtVttsVtqYqAXs",(0x17),1)))]and CheckSeaBeast()and
_G.Settings.SeaEvent[((Ap2[7]("GXYVYfWReY",(0x89),3)) .. (Ap2[7]("GXXVDfzWAY",(0x89),3)) .. (Ap2[7]("XDzVsYWWDf",(0x89),3)) .. (Ap2[7]("qbYfVReX",(0x89),3)))]then
if(game:GetService(((Ap2[7]("bsqYztqbzszAAzAtAV",(0x36),5))))):FindFirstChild(((Ap2[7]("fefbDDGVeXtRsYsGtq",(0x17),2))))then
for _vIjAI,TxTL1 in pairs((game:GetService(((Ap2[7]("XGXqAsXzAfYYYYYbDW",(0x56),2))))).SeaBeasts:GetChildren())do
if CheckSeaBeast()then
repeat
(game:GetService(((Ap2[7]("RfRbRVRsWYbeVzbWbWzG",(0xb1),2))))).Heartbeat:wait();
CFrameSeaBeast=TxTL1.HumanoidRootPart.CFrame*CFrame.new((0xf6-0xf6),(0x1450-0x12c0),(0x156-0x156));
if(CFrameSeaBeast.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Position).Magnitude<=
(0x327-0x197)then
_G.SeaSkill=(((0x1+0x0)==0x1));
else
_G.SeaSkill=((0x0==0x1));
end
AutoHaki();
Skillaimbot=((0x0==0x0));
AimBotSkillPosition=TxTL1.HumanoidRootPart.CFrame.Position;
if DodgeSeabeasts()then
TweenPlayer(TxTL1.HumanoidRootPart.CFrame*
CFrame.new(math.random((-((200+0x186)-0x186)),(0x8*0x25+0x4)),((400+0x313)-0x313),
math.random((-(0x32*0x2+0x64)),((300+0x285)-0x285))));
else
TweenPlayer(TxTL1.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(0x291-0x101),(0x190-0x190)));
end
until not _G.Settings.SeaEvent[((Ap2[7]("RVsqtDtqqY",(0xea),4)) .. (Ap2[7]("RtcYtecXqY",(0xea),4)) .. (Ap2[7]("cWtqcscWcV",(0xea),4)) .. (Ap2[7]("tVtXtDtR",(0xea),4)))]or CheckSeaBeast()==(((0x1-0x1)==0x2))or
(not TxTL1:FindFirstChild(((Ap2[7]("fcfWfbDDGtGfGYte",(0x2a),2)))))or(not TxTL1:FindFirstChild(((Ap2[7]("qYVYbcbX",(0xa9),5)) .. (Ap2[7]("bDbtbVbG",(0xa9),5)) .. (Ap2[7]("ztbtbWVG",(0xa9),5)) .. (Ap2[7]("zRbeVeVG",(0xa9),5)))))or
TxTL1.Humanoid.Health<=(0x0-0x0)or(not TxTL1.Parent);
Skillaimbot=((0x0==0x1));
_G.SeaSkill=(((1+1)==0x1));
else
Skillaimbot=(((1+1)==0x1));
_G.SeaSkill=((not(0x0==0x0)));
end
end
end
elseif _G.Settings.SeaEvent[((Ap2[7]("GWcRtstVzDtGVGbbVD",(0xea),1)))]and
(game:GetService(((Ap2[7]("WttAceDqYGeVtfcWDf",(0xc9),3))))).Enemies:FindFirstChild(((Ap2[7]("ADYDAbYbDXDtDqGRefGzGs",(0xf4),6))))and
_G.Settings.SeaEvent[((Ap2[7]("AzYDfXGtXRGWsAsAcWbctt",(0x94),1)) .. (Ap2[7]("fWYffeGtGteqsteYtDtY",(0x94),1)))]then
for lFX,_Lnx in pairs((game:GetService(((Ap2[7]("VfqqXbAXXWXGAfXbXc",(0xbc),5))))).Enemies:GetChildren())do
if(game:GetService(((Ap2[7]("ssWcqWebqqzAcYVGqD",(0x6e),3))))).Enemies:FindFirstChild(((Ap2[7]("eRGDGeeGeGtztftWWsWWVs",(0xb4),1))))then
if _Lnx.Name==((Ap2[7]("zbbXVXqVzfqWqGzWzAzzqA",(0xaa),5)))then
if _Lnx:FindFirstChild(((Ap2[7]("DWDVDqGeeReGeDct",(0x18),2))))and _Lnx:FindFirstChild(((Ap2[7]("cVsGtYcf",(0xe1),4)) .. (Ap2[7]("sssWtecX",(0xe1),4)) .. (Ap2[7]("cfsWtXtX",(0xe1),4)) .. (Ap2[7]("cGtcsVtX",(0xe1),4))))and
_Lnx.Humanoid.Health>(0x18e-0x18e)then
repeat
(game:GetService(((Ap2[7]("cbWqReceRsbVbRVXVGVe",(0x17),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("tfReVRbbzzzWqsAADtXbYWYXDDDtsD",(0x22),1)))]);
Attack();
_G.SeaSkill=((not(0x0==0x0)));
TweenPlayer(_Lnx.HumanoidRootPart.CFrame*CFrame.new((0x295-0x295),(0xd*0x2+0x18),(0x1d5-0x1d5)));
until not _G.Settings.SeaEvent[((Ap2[7]("YRAVAcGtfcWWtVbcRtbtGW",(0xb0),3)) .. (Ap2[7]("RcqtecRcqtRtbcbtWtAc",(0xb0),3)))]or(not _Lnx.Parent)or
_Lnx.Humanoid.Health<=(0x0-0x0);
end
end
end
end
elseif _G.Settings.SeaEvent[((Ap2[7]("GsGAttcAqqqGbbtszV",(0x37),3)))]and CheckPiranha()and
_G.Settings.SeaEvent[((Ap2[7]("fzAXAeYXsDGffVfAfW",(0x7c),4)) .. (Ap2[7]("eXfGYAAVffYWfeDY",(0x7c),4)))]then
for IbOX,_fLi in pairs((game:GetService(((Ap2[7]("VsbDbeVYbzVsqWqqzA",(0x2a),4))))).Enemies:GetChildren())do
if(game:GetService(((Ap2[7]("XqAsYXAtAbYWYWfGGD",(0x4d),2))))).Enemies:FindFirstChild(((Ap2[7]("XAqVqczzzsXYXq",(0x4d),4))))then
if _fLi.Name==((Ap2[7]("feXRAYfbfDfzfG",(0x4b),5)))then
if _fLi:FindFirstChild(((Ap2[7]("ecGzcGAWtAqscbqA",(0x9a),3))))and _fLi:FindFirstChild(((Ap2[7]("XfDWGbDGsceG",(0xa7),1)) .. (Ap2[7]("YYGRefDWstsq",(0xa7),1)) .. (Ap2[7]("AWGzDfGX",(0xa7),1))))and
_fLi.Humanoid.Health>(0x123-0x123)then
repeat
(game:GetService(((Ap2[7]("zYzWzbzeXAAGYqARARDD",(0x62),2))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("GeeXeReDsAebfqtWcGRVRGWXbXbYWc",(0x91),6)))]);
TweenPlayer(_fLi.HumanoidRootPart.CFrame*Pos);
Attack();
_G.SeaSkill=((0x0==0x1));
until not _G.Settings.SeaEvent[((Ap2[7]("WVWzzYDe",(0xad),3)) .. (Ap2[7]("ebqqbAGX",(0xad),3)) .. (Ap2[7]("VVzVRstD",(0xad),3)) .. (Ap2[7]("bVAqWfsG",(0xad),3)) .. (Ap2[7]("DD",(0xad),3)))]or(not _fLi.Parent)or
_fLi.Humanoid.Health<=((0+0x103)-0x103);
end
end
end
end
elseif _G.Settings.SeaEvent[((Ap2[7]("AXXeAVzcqXfGfWfbfs",(0x13),6)))]and CheckShark()and _G.Settings.SeaEvent[((Ap2[7]("WbqYceWVbfWfWRXXzDzcGRqGtcVqGX",(0xbb),3)))]then
for ihp,_EUu in pairs((game:GetService(((Ap2[7]("GGGbefsWtsttctcqtz",(0xbf),6))))).Enemies:GetChildren())do
if(game:GetService(((Ap2[7]("RcWYWWWfWsbebeVXqz",(0xb2),2))))).Enemies:FindFirstChild(((Ap2[7]("fDYDfXYDfX",(0x83),4))))then
if _EUu.Name==((Ap2[7]("zAzVqcXcXG",(0x50),1)))then
if _EUu:FindFirstChild(((Ap2[7]("AWAVAqYefRfGfDet",(0x48),2))))and _EUu:FindFirstChild(((Ap2[7]("bcXAXRfW",(0x71),1)) .. (Ap2[7]("qzAWXqfq",(0x71),1)) .. (Ap2[7]("VfAWXtYq",(0x71),1)) .. (Ap2[7]("VAAGAGYq",(0x71),1))))and
_EUu.Humanoid.Health>(0x179-0x179)then
repeat
(game:GetService(((Ap2[7]("DXsReYGRefsAsecDcccY",(0x75),5))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[((Ap2[7]("RbczcVRcWXRDWtWqXsVGbbVGbWVAVs",(0xfb),4)))]);
TweenPlayer(_EUu.HumanoidRootPart.CFrame*Pos);
Attack();
_G.SeaSkill=(((1+1)==0x1));
until not _G.Settings.SeaEvent[((Ap2[7]("VAztzqqtRDbsAzXcAGGGYAXsXVAWXV",(0xb6),5)))]or(not _EUu.Parent)or
_EUu.Humanoid.Health<=(0x10e-0x10e);
end
end
end
end
else
Skillaimbot=(((0x1-0x1)==0x2));
_G.SeaSkill=(((1+1)==0x1));
UnEquipWeapon(_G.Settings.Main[((Ap2[7]("feDscGeGXYDXADWAtqzqRbYVcReWYW",(0xe1),3)))]);
end
end);
end
end
end);
function DodgeSeabeasts()
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x477a) end
local vy1I=(game:GetService(((Ap2[7]("qXbVbzVWVtqXzDzszR",(0x33),4))))).SeaBeasts;
if Ap2[6](Ap2[10][2])~=273819350 then error(0x1f15) end
for _rvIU,V3tO in pairs(vy1I:GetChildren())do
if V3tO:FindFirstChild(((Ap2[7]("GYsteVcYttWeRGVW",(0xd8),1))))and V3tO:FindFirstChild(((Ap2[7]("VsqsAGXYAA",(0x5c),1))))then
local lm75j=V3tO.Humanoid;
local phxgy=lm75j:FindFirstChildOfClass(((Ap2[7]("ftRVVXbGVcVVeAVs",(0x3c),3))))or lm75j;
for fLf4x,CfMf in pairs(V3tO.Anims:GetChildren())do
if CfMf:IsA(((Ap2[7]("VVWGWzbXVAbfVfVYVt",(0x1a),4))))then
if CfMf.AnimationId==((Ap2[7]("bXVcbcqeVV",(0xa9),2)) .. (Ap2[7]("bzVAbVqfVb",(0xa9),2)) .. (Ap2[7]("zbXYAYAcAG",(0xa9),2)) .. (Ap2[7]("XYXtXzAXAz",(0xa9),2)) .. (Ap2[7]("XzXzAt",(0xa9),2)))or CfMf.AnimationId==((Ap2[7]("YefffeYRfWfeYsDWGGGVXbAb",(0xd4),5)) .. (Ap2[7]("sWecscsWsXsssXXVXcXbXX",(0xd4),5)))or
CfMf.AnimationId==((Ap2[7]("VAqeVGzAqDqczbzYXYXbfWDW",(0x3f),4)) .. (Ap2[7]("ADAXAeYYAzYRYzfffGfzfb",(0x3f),4)))or CfMf.AnimationId==((Ap2[7]("zzqYXWXsYRfzGRDe",(0x65),1)) .. (Ap2[7]("qDqDDcDcsesDXtXY",(0x65),1)) .. (Ap2[7]("WGWYDAGfezsRXs",(0x65),1)))then
for ogUQ,f1qF9 in pairs(phxgy:GetPlayingAnimationTracks())do
if f1qF9.Animation.AnimationId==CfMf.AnimationId then
if f1qF9.IsPlaying then
return(((0x1+0x0)==0x1));
else
if(((1248*2560+5)%36)==0x2)then end
return((not(0x0==0x0)));
end
end
end
end
end
end
end
end
end
if(((116*1336+6)%65)>=0x41)then end
SeaEventEnemiesSection=pUAM.SeaEventTab:Section({
Title=((Ap2[7]("ccqsqcWbzAtD",(0x73),1))),
TextXAlignment=((Ap2[7]("DeeYeYsG",(0xf9),5)))
});
AutoFarmSharkToggle=pUAM.SeaEventTab:Toggle({
Title=((Ap2[7]("tVWDAAfR",(0x4b),3)) .. (Ap2[7]("XRsXqfAb",(0x4b),3)) .. (Ap2[7]("etbDXsWb",(0x4b),3)) .. (Ap2[7]("DVcDDYYR",(0x4b),3)) .. (Ap2[7]("RYRz",(0x4b),3))),
Value=_G.Settings.SeaEvent[((Ap2[7]("XYDfGVsfYzDDcDcRWeqqcYVbbeqtqe",(0xaf),1)))],
Callback=function(exm78)
_G.Settings.SeaEvent[((Ap2[7]("DDAGAWYGscGtDYfeDXcYeDGDeXGDeX",(0x81),4)))]=exm78;
StopTween(_G.Settings.SeaEvent[((Ap2[7]("tWGbeYebbXcztcsVtsVcRWcWRscWRs",(0xc8),4)))]);
(getgenv()).SaveSetting();
end
});
AutoFarmPiranhaToggle=pUAM.SeaEventTab:Toggle({
Title=((Ap2[7]("tzGRDGRcssGVbs",(0x18),6)) .. (Ap2[7]("DbcWsesAWfGesb",(0x18),6)) .. (Ap2[7]("eGefRDsqtsWRsq",(0x18),6)) .. (Ap2[7]("eGefRDsceAWVXq",(0x18),6))),
Value=_G.Settings.SeaEvent[((Ap2[7]("cfRARWtX",(0xb8),6)) .. (Ap2[7]("cetqsbGz",(0xb8),6)) .. (Ap2[7]("tVsVGeRb",(0xb8),6)) .. (Ap2[7]("tbcWcsWA",(0xb8),6)) .. (Ap2[7]("RX",(0xb8),6)))],
Callback=function(_z4Nj)
_G.Settings.SeaEvent[((Ap2[7]("tsWeWDVYcRzAVGbfbf",(0x1b),5)) .. (Ap2[7]("qecfRcbzVWVcVbVX",(0x1b),5)))]=_z4Nj;
StopTween(_G.Settings.SeaEvent[((Ap2[7]("WXWqWeRDtsVzqVzsbb",(0x6c),6)) .. (Ap2[7]("RVWVbbbtqYqYVYRW",(0x6c),6)))]);
(getgenv()).SaveSetting();
end
});
AutoFarmFishCrewMemberToggle=pUAM.SeaEventTab:Toggle({
Title=((Ap2[7]("eRtzfWsVRsDV",(0xc3),2)) .. (Ap2[7]("GsebfRRscADz",(0xc3),2)) .. (Ap2[7]("GsetfceWsVDb",(0xc3),2)) .. (Ap2[7]("GccAftcAReDz",(0xc3),2)) .. (Ap2[7]("ebsVDq",(0xc3),2))),
Value=_G.Settings.SeaEvent[((Ap2[7]("VzqqqbzRWYbc",(0xaf),5)) .. (Ap2[7]("zzqczGWGVDqe",(0xaf),5)) .. (Ap2[7]("qVzfWtVeqXqR",(0xaf),5)) .. (Ap2[7]("qcWWVGzXzzqV",(0xaf),5)) .. (Ap2[7]("zWqc",(0xaf),5)))],
Callback=function(MaT0E)
_G.Settings.SeaEvent[((Ap2[7]("GzWfVAVRDDcV",(0x76),3)) .. (Ap2[7]("RVVGYGDWfDcz",(0x76),3)) .. (Ap2[7]("eVceAfczcGWq",(0x76),3)) .. (Ap2[7]("AVessADcAAzq",(0x76),3)) .. (Ap2[7]("fDVz",(0x76),3)))]=MaT0E;
StopTween(_G.Settings.SeaEvent[((Ap2[7]("VeRsRVWsXWqRVD",(0x13),4)) .. (Ap2[7]("RGRzXAqXbYWVbV",(0x13),4)) .. (Ap2[7]("zsVcRzbAWDAXqt",(0x13),4)) .. (Ap2[7]("WYRzWzbAWc",(0x13),4)))]);
(getgenv()).SaveSetting();
end
});
if(((838*3670+6)%68)==0x43)then end
SeaEventBoatSection=pUAM.SeaEventTab:Section({
Title=((Ap2[7]("RAXeVR",(0x85),4))),
TextXAlignment=((Ap2[7]("ttfVWAWs",(0x8c),3)))
});
if(((1456*1904+1)%32)==0x0)then end
AutoFarmGhostShipToggle=pUAM.SeaEventTab:Toggle({
Title=((Ap2[7]("WcqGRzbAcVWsqc",(0x98),3)) .. (Ap2[7]("DbfAWbDGGcbsWq",(0x98),3)) .. (Ap2[7]("DbqstcbDYzWAWb",(0x98),3))),
Value=_G.Settings.SeaEvent[((Ap2[7]("fRzDzeXqfXGVAGAsAVGt",(0x5f),2)) .. (Ap2[7]("qRztXXAbGeXcAAAbYRGY",(0x5f),2)))],
Callback=function(_u4I1X)
_G.Settings.SeaEvent[((Ap2[7]("cGeeebsebRRccf",(0xd2),4)) .. (Ap2[7]("eDeqbXcqtYtXtA",(0xd2),4)) .. (Ap2[7]("eYWWtVsVtAsz",(0xd2),4)))]=_u4I1X;
StopTween(_G.Settings.SeaEvent[((Ap2[7]("AWftfDGbXeGzeV",(0x98),1)) .. (Ap2[7]("YtYXeXsDDqsesz",(0x98),1)) .. (Ap2[7]("YqeVAfGWDzec",(0x98),1)))]);
(getgenv()).SaveSetting();
end
});
AutoFarmPirateBrigadeToggle=pUAM.SeaEventTab:Toggle({
Title=((Ap2[7]("zbWRzzYDVXAYfbqY",(0x2e),2)) .. (Ap2[7]("WYqczYbtzRXzVVDR",(0x2e),2)) .. (Ap2[7]("zRXtWqzGYVVDYbYz",(0x2e),2))),
Value=_G.Settings.SeaEvent[((Ap2[7]("sXetGefccAczRcsq",(0xba),6)) .. (Ap2[7]("efsWsAtWtWsWGDRR",(0xba),6)) .. (Ap2[7]("efeWsAtXtWcVseGV",(0xba),6)))],
Callback=function(xfC)
_G.Settings.SeaEvent[((Ap2[7]("WftDtRcDqt",(0xf0),4)) .. (Ap2[7]("Rqcttbceqt",(0xf0),4)) .. (Ap2[7]("RDcXtbRYcD",(0xf0),4)) .. (Ap2[7]("tzVcWbcAcz",(0xf0),4)) .. (Ap2[7]("tVctcRcq",(0xf0),4)))]=xfC;
StopTween(_G.Settings.SeaEvent[((Ap2[7]("sftWRVVRcYcDcRVG",(0xe2),2)) .. (Ap2[7]("tXstcYttctWtqzRc",(0xe2),2)) .. (Ap2[7]("tXttcYcfctcebVze",(0xe2),2)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xdeec) end
AutoFarmPirateGrandBrigadeToggle=pUAM.SeaEventTab:Toggle({
Title=((Ap2[7]("qXsbDDXDGqezGbfXYX",(0xea),1)) .. (Ap2[7]("qqGeGGXDsXeXGVfsYD",(0xea),1)) .. (Ap2[7]("qqDqGcXeDzGXGYYGAc",(0xea),1))),
Value=_G.Settings.SeaEvent[((Ap2[7]("tfbRbtVecezGVAVz",(0x9d),5)) .. (Ap2[7]("RzczqbVXbDVYbDbt",(0x9d),5)) .. (Ap2[7]("qYztbqVtVtVscXqz",(0x9d),5)) .. (Ap2[7]("WXVeVWVtVYVe",(0x9d),5)))],
Callback=function(UDF)
_G.Settings.SeaEvent[((Ap2[7]("VWDeeXqtVAeqVGcVbeGb",(0xb7),3)) .. (Ap2[7]("bzWsffzbqfYWfGzVXsDV",(0xb7),3)) .. (Ap2[7]("tzVeGAttYfDWXsVtVsRq",(0xb7),3)))]=UDF;
StopTween(_G.Settings.SeaEvent[((Ap2[7]("DAfcYsXReYsXsRDz",(0xe9),6)) .. (Ap2[7]("fDDbDYGbGbDbYGsW",(0xe9),6)) .. (Ap2[7]("AAztDGGtGDeqDbYq",(0xe9),6)) .. (Ap2[7]("DeDqGDefeqtX",(0xe9),6)))]);
(getgenv()).SaveSetting();
end
});
SeaEventBossSection=pUAM.SeaEventTab:Section({
Title=((Ap2[7]("qbbDVWVe",(0x27),5))),
TextXAlignment=((Ap2[7]("zRXzAsfs",(0x75),2)))
});
if(((1632*4031+2)%97)==0x1f)then end
AutoFarmTerrorsharkToggle=pUAM.SeaEventTab:Toggle({
Title=((Ap2[7]("eqDqXfGRXGeqGGAt",(0x69),3)) .. (Ap2[7]("VcYccAcbqXAqDfcq",(0x69),3)) .. (Ap2[7]("sbfWAsstsXGRDDcq",(0x69),3))),
Value=_G.Settings.SeaEvent[((Ap2[7]("WscbRtRXqYzf",(0xfc),1)) .. (Ap2[7]("cscWWAqzceVX",(0xfc),1)) .. (Ap2[7]("tDcWWfWVWAVV",(0xfc),1)) .. (Ap2[7]("cscWWs",(0xfc),1)))],
Callback=function(AZu)
_G.Settings.SeaEvent[((Ap2[7]("WfttVqqbqDVYWGXVAWYGzR",(0x3e),6)) .. (Ap2[7]("VfqfVWqWzzXsXVAcYYAq",(0x3e),6)))]=AZu;
StopTween(_G.Settings.SeaEvent[((Ap2[7]("RAsebbVRVYbXRfzWXcAfqt",(0x50),6)) .. (Ap2[7]("bAVAbcVcqVzGzWXsAXXb",(0x50),6)))]);
(getgenv()).SaveSetting();
end
});
AutoFarmSeabeastsToggle=pUAM.SeaEventTab:Toggle({
Title=((Ap2[7]("zecbWYzX",(0xef),5)) .. (Ap2[7]("cDWfzqtt",(0xef),5)) .. (Ap2[7]("cqzVWGRq",(0xef),5)) .. (Ap2[7]("ztRqRzzX",(0xef),5)) .. (Ap2[7]("cWRe",(0xef),5))),
Value=_G.Settings.SeaEvent[((Ap2[7]("sGDDGRDDXtefDf",(0x64),5)) .. (Ap2[7]("DeGbXqstDVDDDX",(0x64),5)) .. (Ap2[7]("GAGXGVGzGW",(0x64),5)))],
Callback=function(Vlt)
_G.Settings.SeaEvent[((Ap2[7]("GXXtXRAXDW",(0x6c),2)) .. (Ap2[7]("GXXRXbYDDe",(0x6c),2)) .. (Ap2[7]("XWAGAVYXfc",(0x6c),2)) .. (Ap2[7]("XDXRAYYW",(0x6c),2)))]=Vlt;
StopTween(_G.Settings.SeaEvent[((Ap2[7]("YfzDzRXD",(0x60),4)) .. (Ap2[7]("DDYfXVXA",(0x60),4)) .. (Ap2[7]("zsDcAWXq",(0x60),4)) .. (Ap2[7]("XfXsXcAY",(0x60),4)) .. (Ap2[7]("zAzGzW",(0x60),4)))]);
(getgenv()).SaveSetting();
end
});
SeaStackSection=pUAM.SeaStackTab:Section({
Title=((Ap2[7]("tVRYsGbeWetRqbbGRXVDVVWf",(0x5f),2))),
TextXAlignment=((Ap2[7]("ebXebfXq",(0x35),3)))
});
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("eDsGsVefcYtVzWtsWYVtbezDqc",(0xc9),1))))then
MirageStatusSeaStackParagraph:SetDesc(((Ap2[7]("GYfAYztsDAAtYG",(0xa6),5)) .. (Ap2[7]("GGAXAWDYAefRsc",(0xa6),5)) .. (Ap2[7]("YDfYDbYzfD",(0xa6),5))));
else
MirageStatusSeaStackParagraph:SetDesc(((Ap2[7]("XXDReXVAAADYDGYX",(0xde),4)) .. (Ap2[7]("YGfeXsfzGWAGeDGW",(0xde),4)) .. (Ap2[7]("zWGfDVXWeqeW",(0xde),4))));
end
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("qWzqzRXqAqzVVVYWfVDVGDGqGbDs",(0xfb),6))))then
KitsuneStatusSeaStackParagraph:SetDesc(((Ap2[7]("tfWseYbXbbssDGqsVsct",(0x7e),2)) .. (Ap2[7]("WYbAeRWtbRsqVAbAcG",(0x7e),2))));
else
KitsuneStatusSeaStackParagraph:SetDesc(((Ap2[7]("zcbtYcetbbRD",(0x75),3)) .. (Ap2[7]("eRqtRXAteWtf",(0x75),3)) .. (Ap2[7]("XtbttAecsWff",(0x75),3)) .. (Ap2[7]("YYYtsWsf",(0x75),3))));
end
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("fWRVfcGcctccWtRW",(0x30),3)) .. (Ap2[7]("ccGcDcftVcfcDcGc",(0x30),3))))then
FrozenStatusSeaStackParagraph:SetDesc(((Ap2[7]("beWVcWfWzVcfRYqR",(0xec),5)) .. (Ap2[7]("ceWRzctztszfcRcz",(0xec),5))));
else
FrozenStatusSeaStackParagraph:SetDesc(((Ap2[7]("fbDeGDzGfsDcsb",(0x8f),5)) .. (Ap2[7]("fWecDfffDqeGYW",(0x8f),5)) .. (Ap2[7]("DRDDfqGVDY",(0x8f),5))));
end
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("VezXeVYeVYsz",(0x85),3)) .. (Ap2[7]("qfGXsVGsXffV",(0x85),3)) .. (Ap2[7]("RstXzVWebYqq",(0x85),3))))then
PrehistoricStatusSeaStackParagraph:SetDesc(((Ap2[7]("XbsVGAqsGVYbXWse",(0x4),1)) .. (Ap2[7]("GzGXffGfYGDWYtXf",(0x4),1))));
else
PrehistoricStatusSeaStackParagraph:SetDesc(((Ap2[7]("zDcDsXbzXGGDefGqAzAX",(0xdc),1)) .. (Ap2[7]("zXcGGeXtseDRYqfffq",(0xdc),1))));
end
end
end);
end);
PrehistoricStatusSeaStackParagraph=pUAM.SeaStackTab:Paragraph({
Title=((Ap2[7]("qDDzYRzGYqffXYeDfVAYsVtA",(0xc7),4))),
Desc=((Ap2[7]("RYWWRf",(0x7),2)))
});
AutoSummonPrehistoricIslandToggle=pUAM.SeaStackTab:Toggle({
Title=((Ap2[7]("VfWbcbbtWqtfbfRXWGzqRcRD",(0xe3),5))),
Desc=((Ap2[7]("sceqAztqsffeRftGDRWcRDGq",(0xb1),2))),
Value=_G.Settings.SeaStack[((Ap2[7]("tsRDRfReRsRWqY",(0x94),5)) .. (Ap2[7]("tDRfRWRfRAWeWe",(0x94),5)) .. (Ap2[7]("WWRfRsRtqttbWA",(0x94),5)) .. (Ap2[7]("WtWXRXRz",(0x94),5)))],
Callback=function(vKDz)
_G.Settings.SeaStack[((Ap2[7]("YffDfbDeDXecRXGcGzetezeqcs",(0xe),2)) .. (Ap2[7]("fcfeDRDeDessRseWebeRsDse",(0xe),2)))]=vKDz;
StopTween(_G.Settings.SeaStack[((Ap2[7]("bttAtscXcsceWz",(0xe6),2)) .. (Ap2[7]("sDsbtVcGczccbY",(0xe6),2)) .. (Ap2[7]("sGReVecRcWccRf",(0xe6),2)) .. (Ap2[7]("ccceRRRe",(0xe6),2)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.SeaStack[((Ap2[7]("etesezsGtWsYDWRYRbWfWbbVWD",(0x96),6)) .. (Ap2[7]("eYsGsAtGcGsDGDRXRzbAbsVG",(0x96),6)))]and World3 then
if not(game:GetService(((Ap2[7]("fWfXYXYqDWGWszsYeA",(0x86),1))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((Ap2[7]("VczfqbYXDcXbAYXRYYYsYsfGDq",(0x57),2)))])then
local _TlfLU=CFrame.new(-(16927.451171875*1.0),(9.0863618850708+0x0),(433.8642883300781*1.0));
if(_TlfLU.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
((2000+0x37b)-0x37b)then
BTP(_TlfLU);
else
BuyBoat=TweenPlayer(_TlfLU);
end
if((CFrame.new((-(16927.451171875+0x0)),(9.0863618850708+0x1-0x1),(433.8642883300781+0x1-0x1))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x3*0x2+0x4)then
if BuyBoat then
BuyBoat:Stop();
end
(game:GetService(((Ap2[7]("zeqtqYqWzfzqXGzsXW",(0x44),4)) .. (Ap2[7]("qDzRVqqtqRXXzzXe",(0x44),4))))).Remotes.CommF_:InvokeServer(((Ap2[7]("ADYeYcXzYGYefX",(0xd3),5))),_G.Settings
.SeaEvent[((Ap2[7]("fXffYGGcDbGesXebVWRbtqWGWf",(0x8f),1)))]);
wait((0x29c-0x29b));
end
elseif(game:GetService(((Ap2[7]("cbtctWcscDcbWXWfWe",(0xef),4))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((Ap2[7]("ecAGYqtctXAAsRDeqXzVDeXfAz",(0xd5),3)))])then
repeat
wait();
if(game.Players.LocalPlayer.Character:WaitForChild(((Ap2[7]("GcfAfqDzDsDWGeeX",(0x9d),4))))).Sit==(((1+1)==0x1))then
if TweenBoatPrehistoric then
TweenBoatPrehistoric:Stop();
end
local _rpI=TweenPlayer(((game:GetService(((Ap2[7]("RbYAYYGeGcfVtzffcs",(0x1d),3))))).Boats:FindFirstChild(_G.Settings
.SeaEvent[((Ap2[7]("AXXeAVzcqXYVfsDzDsGYeYeDGW",(0xef),6)))])).VehicleSeat
.CFrame*CFrame.new(((0+0x1c4)-0x1c4),(0x15-0x14),(0x150-0x150)));
elseif(game.Players.LocalPlayer.Character:WaitForChild(((Ap2[7]("cXRXWzRqRYReRzRs",(0x12),5))))).Sit==(((0x1+0x0)==0x1))then
TweenBoatPrehistoric=TweenBoat(
CFrame.new(-(148073.359+0x1-0x1),(8.99999523+0x1-0x1),(7721.05078*1.0),-(0.0825930536+0x1-0x1),-(0.00000154416148+0x0),
(0.996583343+0x1-0x1),-(0.000018696026+0x0),(0x31a-0x319),-(3.91858095e-13+0x1-0x1),-(0.996583343+0x1-0x1),
-(0.0000186321486+0x0),-(0.0825930536+0x1-0x1)));
end
until not _G.Settings.SeaStack[((Ap2[7]("WVcqtGtttVWAzbtcRDWeWtRDWc",(0x7),5)) .. (Ap2[7]("cRtDcRtbtAzzcGRRWRWYWqRc",(0x7),5)))]or
game.Workspace._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("tDGVzYDRff",(0xc9),3)) .. (Ap2[7]("tDzbGYYRXA",(0xc9),3)) .. (Ap2[7]("VDqbfXezXX",(0xc9),3)) .. (Ap2[7]("qYtWYX",(0xc9),3))));
if TweenBoatPrehistoric then
TweenBoatPrehistoric:Stop();
end
end
end
end);
end
end);
TweenToPrehistoricIslandToggle=pUAM.SeaStackTab:Toggle({
Title=((Ap2[7]("tqVWbDttVqVRWXVYqARtbVqYRfzYzA",(0xc9),5))),
Desc=((Ap2[7]("VARcWYbstRRtbAWsWzzWcYts",(0x62),5))),
Value=_G.Settings.SeaStack[((Ap2[7]("VWWVVDVcVGYtzcqffsXbqzXAXfXs",(0x2b),4)) .. (Ap2[7]("WbbXbRbbVRqGYVXcqDzXXXztXs",(0x2b),4)))],
Callback=function(Y2ME)
_G.Settings.SeaStack[((Ap2[7]("fcXqeGeGeqtcez",(0xdc),6)) .. (Ap2[7]("DqGeGbsYGcfYtR",(0xdc),6)) .. (Ap2[7]("XGGAeXsYsttetq",(0xdc),6)) .. (Ap2[7]("GYeGeAsGtGeD",(0xdc),6)))]=Y2ME;
StopTween(_G.Settings.SeaStack[((Ap2[7]("seeYeVcqtXbA",(0xd0),1)) .. (Ap2[7]("sesRYtRWcbtD",(0xd0),1)) .. (Ap2[7]("DRsbsWtztAcf",(0xd0),1)) .. (Ap2[7]("DWseYtWYcVtV",(0xd0),1)) .. (Ap2[7]("DfsWeb",(0xd0),1)))]);
(getgenv()).SaveSetting();
end
});
if(((3418*2217+5)%95)>=0x5f)then end
spawn(function()
while wait()do
if _G.Settings.SeaStack[((Ap2[7]("fWWbYVbRbRcW",(0x21),3)) .. (Ap2[7]("ezsVsqcqDWcW",(0x21),3)) .. (Ap2[7]("AqRbfbRWYWGt",(0x21),3)) .. (Ap2[7]("zzeVqzcqtWDt",(0x21),3)) .. (Ap2[7]("VRGWbt",(0x21),3)))]then
pcall(function()
if(game:GetService(((Ap2[7]("YXYcfYYRYqfVfVDsee",(0x3b),2)))))._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("RVcXRYRD",(0xf9),4)) .. (Ap2[7]("cDtzcfcV",(0xf9),4)) .. (Ap2[7]("tWccRDqb",(0xf9),4)) .. (Ap2[7]("WDtzcWRW",(0xf9),4)) .. (Ap2[7]("tzcq",(0xf9),4))))then
TweenPlayer(((game:GetService(((Ap2[7]("ccRYRWRfRsWeWebXVz",(0xc2),2)))))._WorldOrigin.Locations:FindFirstChild(
((Ap2[7]("sesGsVtfcctX",(0xc7),6)) .. (Ap2[7]("YfezsqcXceRD",(0xc7),6)) .. (Ap2[7]("essRsetRcRsc",(0xc7),6))))).CFrame);
end
end);
end
end
end);
if(((2003*2028+4)%82)==0x1e)then end
AutoKillLavaGolemToggle=pUAM.SeaStackTab:Toggle({
Title=((Ap2[7]("VVcWqXXGWAzfAVbf",(0x4d),2)) .. (Ap2[7]("cGVeXsRtVWzXWqYW",(0x4d),2)) .. (Ap2[7]("VAztRAqGAeWszfzR",(0x4d),2))),
Value=_G.Settings.SeaStack[((Ap2[7]("eGeYsqcYVXRtWzRGVXtz",(0xce),1)) .. (Ap2[7]("etsesbcbVXRDWcRGVcbY",(0xce),1)))],
Callback=function(N01)
_G.Settings.SeaStack[((Ap2[7]("WWqXAYbRbbVYXV",(0xaa),2)) .. (Ap2[7]("bfWGVAqVYXVWqY",(0xaa),2)) .. (Ap2[7]("WqbVbVVAXXYq",(0xaa),2)))]=N01;
StopTween(_G.Settings.SeaStack[((Ap2[7]("sVDbDYGbAX",(0xe0),5)) .. (Ap2[7]("ssGXGRGzAX",(0xe0),5)) .. (Ap2[7]("sXGtDXGYAX",(0xe0),5)) .. (Ap2[7]("sWGeGRGeGV",(0xe0),5)))]);
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x9ed1) end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.DragonDojo[((Ap2[7]("ADbzVeqXXGfsqzzAzsfY",(0x85),2)) .. (Ap2[7]("bsVeVeVRXcfszVqzXWYs",(0x85),2)))]and World3 then
pcall(function()
if(game:GetService(((Ap2[7]("cfcRRAWcbGbeVeVbbV",(0x81),6))))).Enemies:FindFirstChild(((Ap2[7]("cAcYRYRqtzsAWWVcbVbA",(0x82),6))))then
for _aN5R,_pkwh in pairs((game:GetService(((Ap2[7]("GceXessztWtbcbRYcf",(0xbb),6))))).Enemies:GetChildren())do
if _pkwh.Name==((Ap2[7]("AYfRYqfDsYXtYfYGYfYq",(0x4f),5)))then
if _pkwh:FindFirstChild(((Ap2[7]("DfAWYtfcfAfGDXDR",(0x87),4))))and _pkwh:FindFirstChild(((Ap2[7]("cGcXtzbf",(0xed),2)) .. (Ap2[7]("cYcDcGcV",(0xed),2)) .. (Ap2[7]("tYtqcGWc",(0xed),2)) .. (Ap2[7]("tYtWRfWW",(0xed),2))))and
_pkwh.Humanoid.Health>(0x268-0x268)then
repeat
(game:GetService(((Ap2[7]("VbqfzYXtXVXcXXYDfDAR",(0x2f),6))))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.SeaStack[((Ap2[7]("RYYzecAGbqGtbXAAWRbeYXzVtetfGz",(0x95),3)))]);
_pkwh.Humanoid.WalkSpeed=(0x0-0x0);
_pkwh.HumanoidRootPart.Size=Vector3.new(((1+0x31a)-0x31a),(0x26-0x25),(0xb-0xa));
PosMon=_pkwh.HumanoidRootPart.CFrame;
MonFarm=_pkwh.Name;
TweenPlayer(_pkwh.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.DragonDojo[((Ap2[7]("DcDtXtWW",(0x50),3)) .. (Ap2[7]("scccqWRV",(0x50),3)) .. (Ap2[7]("RcbWGVec",(0x50),3)) .. (Ap2[7]("bWXVDcbt",(0x50),3)) .. (Ap2[7]("ecGcccGc",(0x50),3)))]or(not _pkwh.Parent)or
_pkwh.Humanoid.Health<=(0x1f4-0x1f4);
end
end
end
end
end);
end
end
end);
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x3766) end
FrozenStatusSeaStackParagraph=pUAM.SeaStackTab:Paragraph({
Title=((Ap2[7]("DsAcYbsbYDXtsDfYYWeAXGYq",(0xad),5))),
Desc=((Ap2[7]("XXAcXA",(0xa9),2)))
});
if(((2816*2609+1)%68)==0x32)then end
AutoSummonFrozenDimensionToggle=pUAM.SeaStackTab:Toggle({
Title=((Ap2[7]("WzVtztWDVRqzRVbfzYVRtqRY",(0x51),5))),
Value=_G.Settings.SeaStack[((Ap2[7]("VszDAfAeAsAWGYYc",(0xbc),5)) .. (Ap2[7]("zeqqXDAqAeGGfeXe",(0xbc),5)) .. (Ap2[7]("qcqDAXXtAAARAb",(0xbc),5)))],
Callback=function(unSb)
_G.Settings.SeaStack[((Ap2[7]("VceDXAXbfWcAYAXVzcWGbXzq",(0x34),3)) .. (Ap2[7]("YGXAWVetsGcAYVWcYscGYV",(0x34),3)))]=unSb;
StopTween(_G.Settings.SeaStack[((Ap2[7]("AXAsYXfAAt",(0x32),6)) .. (Ap2[7]("AXAbzcVbff",(0x32),6)) .. (Ap2[7]("qGbRYAYAfz",(0x32),6)) .. (Ap2[7]("ADAtAtYcYq",(0x32),6)) .. (Ap2[7]("YAYWYq",(0x32),6)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.SeaStack[((Ap2[7]("XsYDYfYeYsYW",(0xd4),5)) .. (Ap2[7]("sDAsfbYDfYYX",(0xd4),5)) .. (Ap2[7]("fRsAXRYYYGYX",(0xd4),5)) .. (Ap2[7]("fRYYYsYDYe",(0xd4),5)))]and World3 then
if not(game:GetService(((Ap2[7]("bbYAtYAeWcWVRzzfzs",(0x7d),3))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((Ap2[7]("XbYeAzGfsbfzDGfVGGGRGRettA",(0x24),2)))])then
local Ry7=CFrame.new(-(16927.451171875*1.0),(9.0863618850708+0x0),(433.8642883300781+0x0));
if(Ry7.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
(0x89c-0xcc)then
BTP(Ry7);
else
BuyBoat=TweenPlayer(Ry7);
end
if((CFrame.new((-(16927.451171875*1.0)),(9.0863618850708*1.0),(433.8642883300781+0x0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x172-0x168)then
if BuyBoat then
BuyBoat:Stop();
end
(game:GetService(((Ap2[7]("qAztVAzcDAAcqXWcVY",(0x8),3)) .. (Ap2[7]("qcWAVczXYcRXVRWA",(0x8),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("qqqRqWbsAsXRYR",(0x46),1))),_G.Settings
.SeaEvent[((Ap2[7]("AcGGVqYczXcAqRqeWXfVceefYz",(0xe5),3)))]);
wait((0x2e-0x2d));
end
elseif(game:GetService(((Ap2[7]("DfDbGGDVGAeXeXeRtc",(0x18),2))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((Ap2[7]("VDWcfVbfXAGceVAXDGVceVcAVe",(0x1c),3)))])then
repeat
wait();
if(game.Players.LocalPlayer.Character:WaitForChild(((Ap2[7]("qcXzsGtWDAcssbcA",(0xea),3))))).Sit==((not(0x0==0x0)))then
if TweenBoatFrozen then
TweenBoatFrozen:Stop();
end
local DVlWu=TweenPlayer(((game:GetService(((Ap2[7]("eYGAtbbRfstGDAezWc",(0x33),3))))).Boats:FindFirstChild(_G.Settings
.SeaEvent[((Ap2[7]("VGqeqbAtAcXfAAAGDqYcXsXDAe",(0x3b),5)))])).VehicleSeat
.CFrame*CFrame.new(((0+0x378)-0x378),((1+0x10a)-0x10a),(0x1e0-0x1e0)));
elseif(game.Players.LocalPlayer.Character:WaitForChild(((Ap2[7]("DtttcscecRcqtstz",(0x7e),5))))).Sit==(((2-1)==0x1))then
TweenBoatFrozen=TweenBoat(CFrame.new(-(148073.359+0x0),(8.99999523+0x1-0x1),(7721.05078+0x1-0x1),-(0.0825930536*1.0),
-(0.00000154416148+0x1-0x1),(0.996583343*1.0),-(0.000018696026*1.0),(0x36a-0x369),-(3.91858095e-13*1.0),
-(0.996583343*1.0),-(0.0000186321486*1.0),-(0.0825930536*1.0)));
end
until not _G.Settings.SeaStack[((Ap2[7]("WARRWAWDWcWVzXtW",(0x8d),5)) .. (Ap2[7]("cXWXReWbWtzfcDRD",(0x8d),5)) .. (Ap2[7]("tzWRWYRRWzWbWq",(0x8d),5)))]or
game.Workspace._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("WActWYRRReVt",(0xfb),1)) .. (Ap2[7]("VsRqWDWVReVt",(0xfb),1)) .. (Ap2[7]("tDtfWYWq",(0xfb),1))));
if TweenBoatFrozen then
TweenBoatFrozen:Stop();
end
end
end
end);
end
end);
TweenToFrozenDimensionToggle=pUAM.SeaStackTab:Toggle({
Title=((Ap2[7]("zXRVRqqYtttDqRstDzAbsXDfAGGzsA",(0x74),5))),
Value=_G.Settings.SeaStack[((Ap2[7]("WsccWXWGWAXDVGWzAfzYbWVfbV",(0x7),4)) .. (Ap2[7]("ReRYzGVeWeWsbDbXbXbzbqVD",(0x7),4)))],
Callback=function(l2I6)
_G.Settings.SeaStack[((Ap2[7]("tWXAAsGbGX",(0xea),3)) .. (Ap2[7]("XcGGWseqAs",(0xea),3)) .. (Ap2[7]("tWXAqeVVfY",(0xea),3)) .. (Ap2[7]("fWtAVsezAs",(0xea),3)) .. (Ap2[7]("tWRAVsAbzf",(0xea),3)))]=l2I6;
StopTween(_G.Settings.SeaStack[((Ap2[7]("YDYDYVDtYq",(0x1d),6)) .. (Ap2[7]("zbVzfsYGzR",(0x1d),6)) .. (Ap2[7]("YDYDDYDXDb",(0x1d),6)) .. (Ap2[7]("AWYbfAAGzR",(0x1d),6)) .. (Ap2[7]("YDYqfADDDt",(0x1d),6)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.SeaStack[((Ap2[7]("qDVRbzbYbRtAbRzDWtVfqXqXze",(0x26),5)) .. (Ap2[7]("VGbftRqfbVbbzWzGqWzbzVqA",(0x26),5)))]then
pcall(function()
repeat
wait();
TweenPlayer(
((game:GetService(((Ap2[7]("qVzezzzszWXRXRADff",(0x6e),2)))))._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("sqDsGVGG",(0xe2),5)) .. (Ap2[7]("GVGWAYeW",(0xe2),5)) .. (Ap2[7]("GAGtGsDA",(0xe2),5)) .. (Ap2[7]("DWGbGVDA",(0xe2),5))))).CFrame);
until not _G.Settings.SeaStack[((Ap2[7]("GDtRczcYcR",(0x7e),5)) .. (Ap2[7]("YXRccGVsWY",(0x7e),5)) .. (Ap2[7]("sYcYtXcYcR",(0x7e),5)) .. (Ap2[7]("YXWccfcRcA",(0x7e),5)) .. (Ap2[7]("eqtqcfctcR",(0x7e),5)))];
end);
end
end
end);
BribeLeviathanStatusParagraph=pUAM.SeaStackTab:Paragraph({
Title=((Ap2[7]("qWGWAWWVYYDGGsWezzctWqDczfAfcf",(0x32),3))),
Desc=((Ap2[7]("cG",(0x33),2)))
});
BribeLeviathanButton=pUAM.SeaStackTab:Button({
Title=((Ap2[7]("bAzRzDVXXtDXqYDDYtqzYXYbXXDVDc",(0xa5),4))),
Callback=function()
local biI=(game:GetService(((Ap2[7]("RcRAWWbXbAbGbtVRzD",(0xb2),2)) .. (Ap2[7]("WXWGbYWtbYbDqbqY",(0xb2),2))))).Remotes.CommF_:InvokeServer(((Ap2[7]("DXfbDbeAGsetsqseeecYcYRfts",(0xb9),6))),((Ap2[7]("YV",(0xf1),3))));
BribeLeviathanStatusParagraph:SetDesc(biI);
end
});
KitsuneStatusSeaStackParagraph=pUAM.SeaStackTab:Paragraph({
Title=((Ap2[7]("qGsDebAqsVDWAGGzsAXAsAGAftGese",(0xfd),5))),
Desc=((Ap2[7]("fWqVqW",(0xf0),3)))
});
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xf605) end
AutoSummonKitsuneIslandToggle=pUAM.SeaStackTab:Toggle({
Title=((Ap2[7]("RGYYRtetetbfRfYzzRfWAsAGzYVVDb",(0xed),3))),
Value=_G.Settings.SeaStack[((Ap2[7]("RDtscDcccb",(0xf3),4)) .. (Ap2[7]("tcVbWecVcs",(0xf3),4)) .. (Ap2[7]("tDtscfRAqW",(0xf3),4)) .. (Ap2[7]("RqtccGRGcV",(0xf3),4)) .. (Ap2[7]("cf",(0xf3),4)))],
Callback=function(HxR)
_G.Settings.SeaStack[((Ap2[7]("zVXsXqAsYtXz",(0x3b),6)) .. (Ap2[7]("XDXWAGAfzqVb",(0x3b),6)) .. (Ap2[7]("zWXWqRbRAtYR",(0x3b),6)) .. (Ap2[7]("XqYAAV",(0x3b),6)))]=HxR;
StopTween(_G.Settings.SeaStack[((Ap2[7]("DzsRezcttsWGqq",(0xd6),1)) .. (Ap2[7]("GseesetecVWGRW",(0xd6),1)) .. (Ap2[7]("fbDesAcctcWGRR",(0xd6),1)))]);
(getgenv()).SaveSetting();
end
});
TweenToKitsuneIslandToggle=pUAM.SeaStackTab:Toggle({
Title=((Ap2[7]("RGtttszftVtAAWeAeR",(0xb1),1)) .. (Ap2[7]("ReWzWszVteWtAeGDDY",(0xb1),1))),
Value=_G.Settings.SeaStack[((Ap2[7]("VVXWXRXsfWetezDAXAGzeqtq",(0x69),1)) .. (Ap2[7]("zRXcXAXssGXADtDYDXsRef",(0x69),1)))],
Callback=function(fTcEo)
_G.Settings.SeaStack[((Ap2[7]("fVAzfefWfs",(0x8d),4)) .. (Ap2[7]("sADYYbtXGR",(0x8d),4)) .. (Ap2[7]("YtYYYtYWfs",(0x8d),4)) .. (Ap2[7]("YbseGYYVfc",(0x8d),4)) .. (Ap2[7]("fXYtfs",(0x8d),4)))]=fTcEo;
StopTween(_G.Settings.SeaStack[((Ap2[7]("YDARXzXYXRDA",(0xc6),5)) .. (Ap2[7]("YDXYDRYbXVAG",(0xc6),5)) .. (Ap2[7]("XfAtXDXYDDYt",(0xc6),5)) .. (Ap2[7]("XfXAXWXcXX",(0xc6),5)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.SeaStack[((Ap2[7]("RXcXWzRtRqcf",(0xfe),1)) .. (Ap2[7]("RXttzRteRcbs",(0xfe),1)) .. (Ap2[7]("tscYWDRtqXzR",(0xfe),1)) .. (Ap2[7]("tstWWWRfRD",(0xfe),1)))]and World3 then
if(game:GetService(((Ap2[7]("btXAbeeqfGYVAffWAf",(0x99),3))))).Map:FindFirstChild(((Ap2[7]("sqsWtztWtWWbRsRGRGRqWDbeqW",(0xc2),2))))then
TweenPlayer(game.Workspace.Map.KitsuneIsland.ShrineActive.NeonShrinePart.CFrame*CFrame.new(((0+0x292)-0x292),(0x380-0x380),((10+0x25d)-0x25d)));
end
end
end
end);
if(((1361*2064+5)%35)==0x2)then end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.SeaStack[((Ap2[7]("szGbDWDqDzsffRGbsVeGsV",(0xe8),5)) .. (Ap2[7]("GcDsDfXfeceqsesesRsG",(0xe8),5)))]and World3 then
if not(game:GetService(((Ap2[7]("bDqcXWXsYbYYYDGWDq",(0x5f),1))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((Ap2[7]("WVVsVXXDYVzXzeqqXeXWXWAcfY",(0x73),2)))])then
local vY9=CFrame.new(-(16927.451171875+0x0),(9.0863618850708+0x1-0x1),(433.8642883300781+0x0));
if(vY9.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
(0x10d*0x2+0x5b6)then
BTP(vY9);
else
BuyBoatKitsune=TweenPlayer(vY9);
end
if((CFrame.new((-(16927.451171875+0x0)),(9.0863618850708+0x0),(433.8642883300781+0x1-0x1))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x8*0x1+0x2)then
if BuyBoatKitsune then
BuyBoatKitsune:Stop();
end
(game:GetService(((Ap2[7]("YGfDDXDVDWDA",(0x8),6)) .. (Ap2[7]("feAqftDYGRGX",(0x8),6)) .. (Ap2[7]("fXfWfqGtGq",(0x8),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("bRzXzWfVAfAtXY",(0xba),5))),_G.Settings
.SeaEvent[((Ap2[7]("WbVebzXfYbqzzGqVXGXRXRAtfA",(0x74),2)))]);
wait((0x80-0x7f));
end
elseif(game:GetService(((Ap2[7]("VcqDzRqqzAXzAVARAf",(0x37),5))))).Boats:FindFirstChild(_G.Settings.SeaEvent[((Ap2[7]("RbbeWzzfAbVzqGVVzGzRzRXtYA",(0x84),2)))])then
repeat
wait();
if(game.Players.LocalPlayer.Character:WaitForChild(((Ap2[7]("bWbVbqVeqRqGqDAt",(0x98),2))))).Sit==((2<1))then
if TweenBoatKitsune then
TweenBoatKitsune:Stop();
end
local dF32D=TweenPlayer(((game:GetService(((Ap2[7]("fWXeADXtAfYVfWfDfA",(0xc8),5))))).Boats:FindFirstChild(_G.Settings
.SeaEvent[((Ap2[7]("DfeteeeYessGcWczVtWscVtqct",(0x76),5)))])).VehicleSeat
.CFrame*CFrame.new((0xd7-0xd7),(0x37b-0x37a),(0x9c-0x9c)));
elseif(game.Players.LocalPlayer.Character:WaitForChild(((Ap2[7]("eAfcDeGsDzGfGqet",(0xa5),4))))).Sit==((1<2))then
TweenBoatKitsune=TweenBoat(CFrame.new(-(44541.7617*1.0),(30.0003204*1.0),-(1244.8584*1.0),-(0.0844199061+0x0),
-(0.00553312758+0x1-0x1),(0.9964149+0x1-0x1),-(0.0654025897*1.0),(0.997858942*1.0),(2.02319411e-10*1.0),
-(0.99428153+0x0),-(0.0651681125+0x0),-(0.0846010372*1.0)));
end
until not _G.Settings.SeaStack[((Ap2[7]("zRXAXRAWXY",(0x48),6)) .. (Ap2[7]("zzzVqtbeAV",(0x48),6)) .. (Ap2[7]("RWzcXWAWYY",(0x48),6)) .. (Ap2[7]("zczGXcAczt",(0x48),6)) .. (Ap2[7]("Af",(0x48),6)))]or
game.Workspace._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("WAcqtXtYcWtGtVbGRWRbWXWtWtWs",(0x81),5))));
if TweenBoatKitsune then
TweenBoatKitsune:Stop();
end
end
end
end);
end
end);
if(((1386*1978+4)%54)>=0x36)then end
AutoCollectAzureEmberToggle=pUAM.SeaStackTab:Toggle({
Title=((Ap2[7]("ssVVWztcqcVX",(0x5b),4)) .. (Ap2[7]("scVXWftGVtzY",(0x5b),4)) .. (Ap2[7]("stqfWqtsqzbt",(0x5b),4))),
Value=_G.Settings.SeaStack[((Ap2[7]("qzRAtesbtA",(0x6a),3)) .. (Ap2[7]("WWcAXsVVRA",(0x6a),3)) .. (Ap2[7]("DRDfbfebRf",(0x6a),3)) .. (Ap2[7]("WcGGcsXbbY",(0x6a),3)) .. (Ap2[7]("sXcsXVDf",(0x6a),3)))],
Callback=function(WT0)
_G.Settings.SeaStack[((Ap2[7]("tWWYWXRqcqztVsVc",(0x19),5)) .. (Ap2[7]("ReRYRsWGcqzRbYbX",(0x19),5)) .. (Ap2[7]("WtRYqDtDVfVcVVbs",(0x19),5)))]=WT0;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.SeaStack[((Ap2[7]("WARcWDbDbVVcWecbzDXYXbqA",(0x57),6)) .. (Ap2[7]("RzRWWAbGRetRVtqqzRXtVtbX",(0x57),6)))]and World3 then
pcall(function()
if(game:GetService(((Ap2[7]("XffqfbYXfWfGYfGbGc",(0x54),5))))):FindFirstChild(((Ap2[7]("GtfbDYDeGYGWDzGecX",(0x27),2)) .. (Ap2[7]("YsfWDGDAsXGsGAGGGs",(0x27),2))))then
TweenPlayer(
(((game:GetService(((Ap2[7]("DtXADeeqWGYVcffWcf",(0x19),3))))):WaitForChild(((Ap2[7]("AActeAbcRXqctAYRYXbcAAAcff",(0x98),3))))):FindFirstChild(((Ap2[7]("XYYqfqfV",(0x55),5))))).CFrame);
end
end);
end
end
end);
if(((1840*1096+3)%32)==0xd)then end
SetAzureEmberSlider=pUAM.SeaStackTab:Slider({
Title=((Ap2[7]("fqsVeqYRssecYfDXAG",(0x93),5)) .. (Ap2[7]("fAGseXYWGzssYVDefA",(0x93),5))),
Step=(0x20-0x1f),
Value={
Min=(0x22b-0x22a),
Max=(0x245-0x22c),
Default=_G.Settings.SeaStack[((Ap2[7]("YbAzAGeqGYAqYtfXDYtbebDcGcGWGf",(0x7b),4)))]
},
Callback=function(QkdB)
_G.Settings.SeaStack[((Ap2[7]("VXAfAVsbXqftDXGRsqYqDDcctGWzWz",(0x6f),1)))]=QkdB;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xcc9e) end
AutoTradeAzureEmberToggle=pUAM.SeaStackTab:Toggle({
Title=((Ap2[7]("zqeYfXAetX",(0x5f),6)) .. (Ap2[7]("GRYADXsfDX",(0x5f),6)) .. (Ap2[7]("AzzqeVYYfX",(0x5f),6)) .. (Ap2[7]("feAfsz",(0x5f),6))),
Value=_G.Settings.SeaStack[((Ap2[7]("GzWsbGbzRD",(0x94),6)) .. (Ap2[7]("RDRbWYbbWs",(0x94),6)) .. (Ap2[7]("WAWVbWcWtf",(0x94),6)) .. (Ap2[7]("RAWGcesRbt",(0x94),6)) .. (Ap2[7]("bbbt",(0x94),6)))],
Callback=function(HVAtX)
_G.Settings.SeaStack[((Ap2[7]("VszbXtXXDYXAfRGR",(0x5c),1)) .. (Ap2[7]("zYqbGbYqAtYXfRGq",(0x5c),1)) .. (Ap2[7]("WebbAAXVXsYs",(0x5c),1)))]=HVAtX;
(getgenv()).SaveSetting();
end
});
if(((283*569+4)%81)==0xe)then end
function GetCountMaterials(CmS)
if(((340*3968+5)%84)>=0x54)then end
local ZbKi=(game:GetService(((Ap2[7]("XbfqYtfcfWYb",(0xcf),5)) .. (Ap2[7]("fzYzfVfAXAfW",(0xcf),5)) .. (Ap2[7]("fAYcfcfYfs",(0xcf),5))))).Remotes.CommF_:InvokeServer(((Ap2[7]("WbfGXzRsYAztzYcRzsXVeseq",(0xe7),3))));
if Ap2[6](Ap2[10][2])~=273819350 then error(0x1c11) end
for QDK,eLcm in pairs(ZbKi)do
if eLcm.Name==CmS then
return eLcm.Count;
end
end
end
if(((932*2413+3)%45)==0x28)then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.SeaStack[((Ap2[7]("zqbzVGVzff",(0x3b),4)) .. (Ap2[7]("qWVYqtqRqq",(0x3b),4)) .. (Ap2[7]("AzXfbzVcqA",(0x3b),4)) .. (Ap2[7]("VRYDXDqAzA",(0x3b),4)) .. (Ap2[7]("VRVY",(0x3b),4)))]and World3 then
pcall(function()
local kAweP=GetCountMaterials(((Ap2[7]("tzGWGDXAetRfGXDbtscYtq",(0x65),3))));
if kAweP>=_G.Settings.SeaStack[((Ap2[7]("XGztqqDsYWzsXAXcAWeGDGYYfYfDYb",(0x54),4)))]then
((game:GetService(((Ap2[7]("AbYXYffGDz",(0x57),2)) .. (Ap2[7]("YAYsAzfcfq",(0x57),2)) .. (Ap2[7]("YDARYDYeDq",(0x57),2)) .. (Ap2[7]("fGfR",(0x57),2))))).Modules.Net:FindFirstChild(((Ap2[7]("DczYsRcsRtzGqV",(0x37),3)) .. (Ap2[7]("fcRfRWAeXbsscz",(0x37),3)) .. (Ap2[7]("YYzRXDGzbscz",(0x37),3))))):InvokeServer();
(game:GetService(((Ap2[7]("XqYRfYGcDAst",(0x96),1)) .. (Ap2[7]("fVfWYsGAsWez",(0x96),1)) .. (Ap2[7]("fffVYfGYDV",(0x96),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("XsYXfYfX",(0x58),5)) .. (Ap2[7]("fcYsYfAX",(0x58),5)) .. (Ap2[7]("ftYtfYfe",(0x58),5)) .. (Ap2[7]("YcAcfDYY",(0x58),5)) .. (Ap2[7]("fG",(0x58),5))));
end
end);
end
end
end);
if(((1064*414+1)%38)>=0x26)then end
MirageStatusSeaStackParagraph=pUAM.SeaStackTab:Paragraph({
Title=((Ap2[7]("cGbebcRDVAqYWfqWXsbfqVAXVXfRAA",(0x76),4))),
Desc=((Ap2[7]("fVfDGb",(0xe9),6)))
});
TweenToMirageIslandToggle=pUAM.SeaStackTab:Toggle({
Title=((Ap2[7]("eVRXDeWDWbGRRRcGsD",(0xa0),2)) .. (Ap2[7]("tGsGDctDszGqtzctsf",(0xa0),2))),
Value=_G.Settings.SeaStack[((Ap2[7]("stGqDfDeDq",(0x68),5)) .. (Ap2[7]("XbsVDcXfeV",(0x68),5)) .. (Ap2[7]("DGGWDsDDDG",(0x68),5)) .. (Ap2[7]("XbeXGGDzDA",(0x68),5)) .. (Ap2[7]("DYDV",(0x68),5)))],
Callback=function(dPWl7)
_G.Settings.SeaStack[((Ap2[7]("scAtYcAzcAbfADsD",(0xce),3)) .. (Ap2[7]("tVXWGVqzqXXfWsff",(0xce),3)) .. (Ap2[7]("eVAzVAGfGDRG",(0xce),3)))]=dPWl7;
StopTween(_G.Settings.SeaStack[((Ap2[7]("VAzfYqqszszqzfAV",(0x87),2)) .. (Ap2[7]("YXqYqszDqRzRAVGA",(0x87),2)) .. (Ap2[7]("qRqszWzszsYt",(0x87),2)))]);
(getgenv()).SaveSetting();
end
});
function GetHighestPoint()
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x1484) end
for _gk3,hIgna in pairs((game:GetService(((Ap2[7]("RbtAcfWzWDbRbbbfze",(0xf7),1))))).Map.MysticIsland:GetDescendants())do
if hIgna:IsA(((Ap2[7]("qtqzqsVzXXADXzXX",(0x44),6))))then
if hIgna.MeshId==((Ap2[7]("XtGftbDefAGRWGeq",(0xb6),3)) .. (Ap2[7]("XbseVttfVGsqVGVz",(0xb6),3)) .. (Ap2[7]("eeYtXYGDqqcXAR",(0xb6),3)))then
return hIgna;
end
end
end
end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Race[((Ap2[7]("ssGcsXsGsAbDcGsz",(0xc7),4)) .. (Ap2[7]("RWttebsfssszsesR",(0xc7),4)) .. (Ap2[7]("RWtfebetsqsVtD",(0xc7),4)))]then
if(game:GetService(((Ap2[7]("eVGRGbeteGeVtAtDts",(0xc0),4))))).Map:FindFirstChild(((Ap2[7]("VWVtqbqtqtAcXeXsXfXWXbfz",(0x6c),2))))then
TweenPlayer((GetHighestPoint()).CFrame*CFrame.new(((0+0x143)-0x143),(211.88+0x0),(0x325-0x325)));
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Race[((Ap2[7]("zVsfqAqcAqcGfGGcAVzXte",(0x3c),3)) .. (Ap2[7]("YVDAzGVcebXfVAGcfVcAqD",(0x3c),3)))]then
if(game:GetService(((Ap2[7]("XcfDYRfqYAfzYVYRYf",(0xcf),5))))).Map:FindFirstChild(((Ap2[7]("RbWzWWbzVzWqqAzXXDXbAWzt",(0x4c),6))))then
TweenPlayer((GetHighestPoint()).CFrame*CFrame.new((0x1b5-0x1b5),(211.88*1.0),(0x2a-0x2a)));
end
end
end
end);
end);
if(((745*2120+1)%41)==0x13)then end
SeaBeastSeaStackSection=pUAM.SeaStackTab:Section({
Title=((Ap2[7]("fXeeesYtDzsR",(0x13),5))),
TextXAlignment=((Ap2[7]("Xbztzbzf",(0x54),4)))
});
AutoAttackSeaBeastsToggle=pUAM.SeaStackTab:Toggle({
Title=((Ap2[7]("ReXbqqWtAt",(0x8a),4)) .. (Ap2[7]("qeRVXDqYWV",(0x8a),4)) .. (Ap2[7]("XsVtWYqtqW",(0x8a),4)) .. (Ap2[7]("RcXqVW",(0x8a),4))),
Value=_G.Settings.SeaStack[((Ap2[7]("qXWAWsbAAGzcbW",(0x1d),4)) .. (Ap2[7]("RVbGbtbGAGqsVR",(0x1d),4)) .. (Ap2[7]("bXbDbebzbYbebb",(0x1d),4)))],
Callback=function(PBk)
_G.Settings.SeaStack[((Ap2[7]("eWcfDWDVGftq",(0x29),2)) .. (Ap2[7]("tbDtGseXGDGW",(0x29),2)) .. (Ap2[7]("DWDqGteXefsb",(0x29),2)) .. (Ap2[7]("DqGDGb",(0x29),2)))]=PBk;
StopTween(_G.Settings.SeaStack[((Ap2[7]("YVzqXDXqeYDeAt",(0x6a),4)) .. (Ap2[7]("zRAYAGAYeYfDYs",(0x6a),4)) .. (Ap2[7]("XVAAAfAbXzAfAc",(0x6a),4)))]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait()do
if _G.Settings.SeaStack[((Ap2[7]("tXtzcttbcfbVzGRVRzWGzX",(0xc7),2)) .. (Ap2[7]("sztGtVReRcWfWWWqVsAA",(0xc7),2)))]and(World2 or World3)then
if(game:GetService(((Ap2[7]("DtXADeeqWGYVcffWcf",(0x19),3))))):FindFirstChild(((Ap2[7]("bDbqVebVVRbXqtzGqb",(0x5e),6))))then
for qHJn,iHmN in pairs((game:GetService(((Ap2[7]("YWfYfcGAGVGqeqsDeG",(0xe9),6))))).SeaBeasts:GetChildren())do
if CheckSeaBeast()then
repeat
(game:GetService(((Ap2[7]("sDGeDqDqszeGeYsteVeq",(0xeb),5))))).Heartbeat:wait();
CFrameSeaBeast=iHmN.HumanoidRootPart.CFrame*CFrame.new((0x11f-0x11f),(0x24*0x2+0x80),((0+0x226)-0x226));
if(CFrameSeaBeast.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Position).Magnitude<=
(0x2b*0x2+0x13a)then
_G.SeaSkill=((1<2));
else
_G.SeaSkill=(((1+1)==0x1));
end
AutoHaki();
Skillaimbot=((0x0==0x0));
AimBotSkillPosition=iHmN.HumanoidRootPart.CFrame.Position;
if SBAttacking then
TweenPlayer(CFrameSeaBeast*
CFrame.new(math.random((0xa28-0x9c4),((300+0x262)-0x262)),(0x44c-0x3e8),math.random((0x76c-0x708),(0xf*0x14+0x0))));
else
TweenPlayer(CFrameSeaBeast*CFrame.new((0x2b8-0x2b8),(0x3c5-0x361),(0x0-0x0)));
end
until not _G.Settings.SeaEvent[((Ap2[7]("AzzXzeXXGDftXR",(0x5c),4)) .. (Ap2[7]("qbXDXsXDGDYeAc",(0x5c),4)) .. (Ap2[7]("zzXfXGXqXAXGXW",(0x5c),4)))]or CheckSeaBeast()==((0x0==0x1))or
(not iHmN:FindFirstChild(((Ap2[7]("RYRDRGRVbAWbWWqz",(0xc1),2)))))or(not iHmN:FindFirstChild(((Ap2[7]("VYbVbbXX",(0xb0),2)) .. (Ap2[7]("bzVAVYVR",(0xb0),2)) .. (Ap2[7]("WzbWVYze",(0xb0),2)) .. (Ap2[7]("WzbtqXzt",(0xb0),2)))))or
iHmN.Humanoid.Health<(0x32a-0x32a)or(not iHmN.Parent);
Skillaimbot=((2<1));
_G.SeaSkill=(((0x1-0x1)==0x2));
else
Skillaimbot=(((0x1-0x1)==0x2));
_G.SeaSkill=((0x0==0x1));
end
end
end
end
end
end);
end);
SettingSeaSection=pUAM.SeaSettingsTab:Section({
Title=((Ap2[7]("RDWbqzbzbtXWWeqVYYzqXGfz",(0x9e),6))),
TextXAlignment=((Ap2[7]("zDqXqDVW",(0x3c),4)))
});
if(((848*1721+5)%65)>=0x41)then end
LightningToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("sVXeYDebAbfX",(0xb4),5))),
Value=_G.Settings.SettingSea.Lightning,
Callback=function(bW0RL)
_G.Settings.SettingSea.Lightning=bW0RL;
end
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xa7bd) end
local qgPE=game:GetService(((Ap2[7]("zRVbqtXtzWzfzDXeAAAD",(0x48),4))));
qgPE.Heartbeat:Connect(function()
local d168=game:GetService(((Ap2[7]("XYYtGfDzeqeDeqcD",(0xa4),1))));
if _G.Settings.SettingSea.Lightning then
d168.ClockTime=((12+0x13d)-0x13d);
end
end);
IncreaseSpeedBoatToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("DWXcfeDXYtfzsDAAYzsRAXAY",(0xa7),5))),
Value=_G.Settings.SettingSea[((Ap2[7]("fGXAXAYsYVGRGV",(0x76),1)) .. (Ap2[7]("AcDzfAYGYVGqDR",(0x76),1)) .. (Ap2[7]("GbYVXVfDfb",(0x76),1)))],
Callback=function(cQp)
_G.Settings.SettingSea[((Ap2[7]("bXVeVYzq",(0xb1),2)) .. (Ap2[7]("bVbeVzqY",(0xb1),2)) .. (Ap2[7]("bVbcqVYs",(0xb1),2)) .. (Ap2[7]("zXAcVbqY",(0xb1),2)) .. (Ap2[7]("bGVzVt",(0xb1),2)))]=cQp;
end
});
if(((966*958+6)%54)>=0x36)then end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
local _B8p={};
for kVr,tt5Yu in pairs(game.Workspace.Boats:GetDescendants())do
if tt5Yu:IsA(((Ap2[7]("cfYfbXbYXqszYbqVGReWzW",(0x61),3))))then
table.insert(_B8p,tt5Yu);
end
end
if _G.Settings.SettingSea[((Ap2[7]("eWeGscGV",(0xe3),6)) .. (Ap2[7]("GqsGebsc",(0xe3),6)) .. (Ap2[7]("GRsADVfD",(0xe3),6)) .. (Ap2[7]("ecGGYWtt",(0xe3),6)) .. (Ap2[7]("eesXsc",(0xe3),6)))]then
for KYc,JkJu5 in pairs(_B8p)do
JkJu5.MaxSpeed=(0x23*0xa+0x0);
end
else
for jBycq,Jj1K in pairs(_B8p)do
Jj1K.MaxSpeed=(0x418-0x382);
end
end
end);
end
end);
NoClipRockToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("WRWfzVVDbcAR",(0xc4),6)) .. (Ap2[7]("tzRWzqbYVbAc",(0xc4),6)) .. (Ap2[7]("RDRAzqVAbbAR",(0xc4),6))),
Value=_G.Settings.SettingSea[((Ap2[7]("bYbfVtbDcWzDzeXYqYbtYXXt",(0x3d),6)))],
Callback=function(YFEVi)
_G.Settings.SettingSea[((Ap2[7]("DYcXVYReWDRYbqcAzeztqcAe",(0xe6),1)))]=YFEVi;
end
});
if(((145*3077+4)%92)==0x22)then end
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
for R5Z,E7Dvg in pairs((game:GetService(((Ap2[7]("fVXtAeXRYVYWfcfefs",(0xc9),5))))).Boats:GetChildren())do
for _ML6O,_jqNFu in pairs((game:GetService(((Ap2[7]("YqfsDXftfbDWDWGGsD",(0x2d),2))))).Boats[E7Dvg.Name]:GetDescendants())do
if _jqNFu:IsA(((Ap2[7]("WGtWRqWGcfVsVWqt",(0xfb),1))))then
if _G.Settings.SettingSea[((Ap2[7]("VbqXRbbRqRqRzXGVYtAtAsAR",(0xb5),5)))]or _G.Settings.SeaEvent[((Ap2[7]("cYRbRGVcXYWVbsVeqW",(0xba),2)))]then
_jqNFu.CanCollide=((not(0x0==0x0)));
else
_jqNFu.CanCollide=(((0x1+0x0)==0x1));
end
end
end
end
end);
end
end);
SettingSeaSection=pUAM.SeaSettingsTab:Section({
Title=((Ap2[7]("GAstWctsYccs",(0x6),3))),
TextXAlignment=((Ap2[7]("bzqDqbXb",(0xa0),2)))
});
if(((1575*3587+1)%16)==0x7)then end
UseDevilFruitSkillToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("ctbsVXWX",(0x64),2)) .. (Ap2[7]("qARXqGXX",(0x64),2)) .. (Ap2[7]("qAVtRtzt",(0x64),2)) .. (Ap2[7]("csXeXfRq",(0x64),2)) .. (Ap2[7]("VXAA",(0x64),2))),
Value=(((2-1)==0x1)),
Callback=function(CJv)
_G.Settings.SettingSea[((Ap2[7]("RXtscRqDbG",(0xf1),4)) .. (Ap2[7]("cXtDcectqc",(0xf1),4)) .. (Ap2[7]("RztttRcWcG",(0xf1),4)) .. (Ap2[7]("VGRscDcWcV",(0xf1),4)) .. (Ap2[7]("tc",(0xf1),4)))]=CJv;
(getgenv()).SaveSetting();
end
});
UseMeleeSkillToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("fXebsAYbGb",(0x94),5)) .. (Ap2[7]("sbfsDGstYq",(0x94),5)) .. (Ap2[7]("esDDYtDADt",(0x94),5)) .. (Ap2[7]("fbGYsf",(0x94),5))),
Value=((not(0x1==0x0))),
Callback=function(ltTX)
_G.Settings.SettingSea[((Ap2[7]("WVRDWsXAVcbebDVXVGAzzAVqqGqsqb",(0xe),4)))]=ltTX;
(getgenv()).SaveSetting();
end
});
UseSwordSkillToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("bbctcVztttWAzfcRtAqWtXtsqbtYDf",(0x6a),5))),
Value=(((2-1)==0x1)),
Callback=function(fwmh)
_G.Settings.SettingSea[((Ap2[7]("csbbVcccqGbDVzVzbqtszsbRzszszD",(0x9d),5)))]=fwmh;
(getgenv()).SaveSetting();
end
});
if(((627*2184+6)%56)>=0x38)then end
UseGunSkillToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("YGfzzeVt",(0x69),3)) .. (Ap2[7]("WYRRRsVz",(0x69),3)) .. (Ap2[7]("GXqqDffb",(0x69),3)) .. (Ap2[7]("VGbbtGzt",(0x69),3)) .. (Ap2[7]("zeRq",(0x69),3))),
Value=(((2-1)==0x1)),
Callback=function(XTT49)
_G.Settings.SettingSea[((Ap2[7]("bAbRVXVWbbRYzcXcqDbeADYWAe",(0x36),6)))]=XTT49;
(getgenv()).SaveSetting();
end
});
DevilFruitSkillSection=pUAM.SeaSettingsTab:Section({
Title=((Ap2[7]("RszDzWWszfXtbGYefGVYfbXs",(0x89),4))),
TextXAlignment=((Ap2[7]("VXAsAVqA",(0xda),3)))
});
DevilFruitZSkillToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("cGRXzqczGDXzcbVDeYtVVstXVR",(0x4b),3))),
Value=((not(0x1==0x0))),
Callback=function(_vHi)
_G.Settings.SettingSea[((Ap2[7]("bYRecRRbRq",(0x2),4)) .. (Ap2[7]("qebGcqRXWA",(0x2),4)) .. (Ap2[7]("cYqWWezGbs",(0x2),4)) .. (Ap2[7]("cWRYRDRc",(0x2),4)))]=_vHi;
(getgenv()).SaveSetting();
end
});
if(((2298*2060+1)%81)==0x10)then end
DevilFruitXSkillToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("bDRbcGeVAAqsqWGYAWsccDsRRs",(0x36),3))),
Value=(((2-1)==0x1)),
Callback=function(_LNmmH)
_G.Settings.SettingSea[((Ap2[7]("AYzeqRzbzqDzYq",(0x52),4)) .. (Ap2[7]("qDqezszADRAsGD",(0x52),4)) .. (Ap2[7]("XfzXzszczq",(0x52),4)))]=_LNmmH;
(getgenv()).SaveSetting();
end
});
DevilFruitCSkillToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("YXYsfXsRfbAWcqqAVqWcbstRec",(0x2c),1))),
Value=(((2-1)==0x1)),
Callback=function(cVZs)
_G.Settings.SettingSea[((Ap2[7]("YzAfXsAcAWebDW",(0x6f),4)) .. (Ap2[7]("XAXfADXqesDcsA",(0x6f),4)) .. (Ap2[7]("YXXVADAeAW",(0x6f),4)))]=cVZs;
(getgenv()).SaveSetting();
end
});
if(((2892*2747+4)%62)>=0x3e)then end
DevilFruitVSkillToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("AVsXsVfAecYDDWYRAfeqzRVAXc",(0xf7),1))),
Value=_G.Settings.SettingSea[((Ap2[7]("AXfVqsXfeq",(0xd5),3)) .. (Ap2[7]("DXzbRsfAYt",(0xd5),3)) .. (Ap2[7]("qfRcqGGseV",(0xd5),3)) .. (Ap2[7]("eVDebfcb",(0xd5),3)))],
Callback=function(suh)
_G.Settings.SettingSea[((Ap2[7]("DzcWtstVWWqRzW",(0xe7),1)) .. (Ap2[7]("sctWctcXzscbcV",(0xe7),1)) .. (Ap2[7]("GtcGctttWW",(0xe7),1)))]=suh;
(getgenv()).SaveSetting();
end
});
DevilFruitFSkillToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("fcVbtcVGXVXsfsqRDsXcbtDYfW",(0xaa),3))),
Value=_G.Settings.SettingSea[((Ap2[7]("qVzczcqW",(0x49),1)) .. (Ap2[7]("bGWbbczX",(0x49),1)) .. (Ap2[7]("VbzGzWRY",(0x49),1)) .. (Ap2[7]("qzWbVbqc",(0x49),1)) .. (Ap2[7]("bXzXqf",(0x49),1)))],
Callback=function(_yqApd)
_G.Settings.SettingSea[((Ap2[7]("DDcttbcqct",(0x7e),5)) .. (Ap2[7]("YXWWtttYcV",(0x7e),5)) .. (Ap2[7]("sDVVWbVsRs",(0x7e),5)) .. (Ap2[7]("eWcDcecW",(0x7e),5)))]=_yqApd;
(getgenv()).SaveSetting();
end
});
MeleeSkillSection=pUAM.SeaSettingsTab:Section({
Title=((Ap2[7]("bXtzzVcqWAAebqzGfAXsqtDb",(0x91),6))),
TextXAlignment=((Ap2[7]("XcAqYeDe",(0x66),2)))
});
MeleeZSkillToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("fbGbesfssVGqYqDzDYGsfzXDqb",(0x91),5))),
Value=((not(0x1==0x0))),
Callback=function(iEqbr)
_G.Settings.SettingSea[((Ap2[7]("XzcAsfbGfDtVWtRcezcAcfWGRG",(0x8e),3)))]=iEqbr;
(getgenv()).SaveSetting();
end
});
MeleeXSkillToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("cRzYbGcGbfzttbqVqDtcVVqeXX",(0xc0),5))),
Value=(((0x1+0x0)==0x1)),
Callback=function(_d5bWN)
_G.Settings.SettingSea[((Ap2[7]("fDYAAzYWfXsRDstDGeDfDRDbGA",(0x7d),4)))]=_d5bWN;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xc138) end
MeleeCSkillToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("GWWWcteRRYbGscVRqctezXWWfR",(0x3d),4))),
Value=(((0x1+0x0)==0x1)),
Callback=function(_d9i)
_G.Settings.SettingSea[((Ap2[7]("tscXceRAcYetcDsRbtVAqAqfVD",(0x70),6)))]=_d9i;
(getgenv()).SaveSetting();
end
});
MeleeVSkillToggle=pUAM.SeaSettingsTab:Toggle({
Title=((Ap2[7]("DzAsfbeDbezVWVbDbAVbRDRsGW",(0x49),1))),
Value=(((0x1+0x0)==0x1)),
Callback=function(_T67j9)
_G.Settings.SettingSea[((Ap2[7]("qczcVcqcGRsVqRcVzcqcXctcfW",(0x10),3)))]=_T67j9;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x597b) end
DoneSkillGun=(((0x1-0x1)==0x2));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xaa07) end
DoneSkillSword=(((0x1-0x1)==0x2));
DoneSkillFruit=((2<1));
if Ap2[6](Ap2[10][2])~=273819350 then error(0x6c73) end
DoneSkillMelee=(((0x1-0x1)==0x2));
spawn(function()
while wait()do
pcall(function()
if _G.SeaSkill then
if _G.Settings.SettingSea[((Ap2[7]("sbezeRYYWAtVRV",(0xc9),1)) .. (Ap2[7]("DXsXYzDDtscVWY",(0xc9),1)) .. (Ap2[7]("GVfbGbeccbtDWs",(0xc9),1)))]and DoneSkillFruit==((0x0==0x1))then
for XcY,nsX in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if nsX:IsA(((Ap2[7]("DAYWfXft",(0x91),4))))then
if nsX.ToolTip==((Ap2[7]("XtqfqGqAfqAVzeztXcXf",(0x46),4)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(nsX);
end
end
end
if _G.Settings.SettingSea[((Ap2[7]("beRczqXDARAYzR",(0x41),6)) .. (Ap2[7]("RXqfWYXzXVYYYt",(0x41),6)) .. (Ap2[7]("zqXsXVAtXc",(0x41),6)))]then
(game:service(((Ap2[7]("VVVWztXXXsXszV",(0x50),6)) .. (Ap2[7]("VYbszsXAXGXbzX",(0x50),6)) .. (Ap2[7]("zGzAzbzzAG",(0x50),6))))):SendKeyEvent(((0x0==0x0)),((Ap2[7]("qf",(0x6e),6))),((2<1)),game);
wait();
(game:service(((Ap2[7]("ctRYWRWAWs",(0x97),5)) .. (Ap2[7]("RzRstARWWY",(0x97),5)) .. (Ap2[7]("WWWztGRDRb",(0x97),5)) .. (Ap2[7]("RzRbRVWs",(0x97),5))))):SendKeyEvent(((0x0==0x1)),((Ap2[7]("ff",(0x69),3))),((2<1)),game);
end
if _G.Settings.SettingSea[((Ap2[7]("VfqzXWAcXzseXzDqGRDW",(0x5b),1)) .. (Ap2[7]("qfRRYGGXfXfVYXGXDf",(0x5b),1)))]then
(game:service(((Ap2[7]("sWtVtXttcARAWW",(0xe7),2)) .. (Ap2[7]("teRAtAtscfcbbt",(0xe7),2)) .. (Ap2[7]("tfcscbRcRf",(0xe7),2))))):SendKeyEvent((((2-1)==0x1)),((Ap2[7]("qA",(0x39),1))),((0x0==0x1)),game);
wait();
(game:service(((Ap2[7]("ecGWGsebsqczcVRVWcWR",(0xb3),1)) .. (Ap2[7]("DRDeetsceGczcetARG",(0xb3),1))))):SendKeyEvent(((0x0==0x1)),((Ap2[7]("RW",(0xff),4))),(((0x1-0x1)==0x2)),game);
end
if _G.Settings.SettingSea[((Ap2[7]("WtcbtXcRcb",(0x80),5)) .. (Ap2[7]("VbWztDtecc",(0x80),5)) .. (Ap2[7]("ttVcWGVfRf",(0x80),5)) .. (Ap2[7]("cscXcRcz",(0x80),5)))]then
(game:service(((Ap2[7]("tRcfRfWV",(0xe5),2)) .. (Ap2[7]("WGccRWcq",(0xe5),2)) .. (Ap2[7]("tRcXcbRG",(0xe5),2)) .. (Ap2[7]("cVcsRWbe",(0xe5),2)) .. (Ap2[7]("cfRsRb",(0xe5),2))))):SendKeyEvent((((2-1)==0x1)),((Ap2[7]("qe",(0x25),4))),((0x0==0x1)),game);
wait();
(game:service(((Ap2[7]("AtAefffWDYDYft",(0x15),6)) .. (Ap2[7]("XVXYfYfbDXDsYW",(0x15),6)) .. (Ap2[7]("fXYbfsfRGX",(0x15),6))))):SendKeyEvent((((1+1)==0x1)),((Ap2[7]("YY",(0xe9),3))),((0x0==0x1)),game);
end
if _G.Settings.SettingSea[((Ap2[7]("ttRbWXRRRbcVzbbGbAVt",(0x98),5)) .. (Ap2[7]("WtqccXqfcfVeVfVWVt",(0x98),5)))]then
(game:service(((Ap2[7]("eWsfsbtbRe",(0xfc),2)) .. (Ap2[7]("sXscRGtccW",(0xfc),2)) .. (Ap2[7]("sYteRAtAts",(0xfc),2)) .. (Ap2[7]("sGtctqcW",(0xfc),2))))):SendKeyEvent(((not(0x1==0x0))),((Ap2[7]("qX",(0xa3),5))),((0x0==0x1)),game);
wait();
(game:service(((Ap2[7]("sztstqtqtD",(0xc9),6)) .. (Ap2[7]("sRtAeGcAtz",(0xc9),6)) .. (Ap2[7]("stsDecccRf",(0xc9),6)) .. (Ap2[7]("tGtAtbtz",(0xc9),6))))):SendKeyEvent(((2<1)),((Ap2[7]("XR",(0x98),2))),((not(0x0==0x0))),game);
end
if _G.Settings.SettingSea[((Ap2[7]("eRDDeYeqce",(0xc4),1)) .. (Ap2[7]("XqeseesYcf",(0xc4),1)) .. (Ap2[7]("GRXAGYYsRc",(0xc4),1)) .. (Ap2[7]("DGDtsteW",(0xc4),1)))]then
(game:service(((Ap2[7]("AeADfAfcDXDXfe",(0x17),6)) .. (Ap2[7]("XWXXfXfRfqDGYc",(0x17),6)) .. (Ap2[7]("YqYRfGftDq",(0x17),6))))):SendKeyEvent(((1<2)),((Ap2[7]("AA",(0x53),4))),((2<1)),game);
wait();
(game:service(((Ap2[7]("YRAXXDXsXGXbXeYqXRAA",(0x40),5)) .. (Ap2[7]("XcXVfWAYAqXbXVXYAe",(0x40),5))))):SendKeyEvent(((not(0x0==0x0))),((Ap2[7]("be",(0x3e),5))),((2<1)),game);
end
DoneSkillFruit=(((0x1+0x0)==0x1));
end
if _G.Settings.SettingSea[((Ap2[7]("bqWGbtAYqRVsVGqAqefXXYqzzeztzV",(0x1f),4)))]and DoneSkillMelee==(((0x1-0x1)==0x2))then
for WpSwb,_zqPQ in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _zqPQ:IsA(((Ap2[7]("bWWGWRbY",(0x1b),4))))then
if _zqPQ.ToolTip==((Ap2[7]("WRtzWAWGRe",(0xfb),1)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_zqPQ);
end
end
end
if _G.Settings.SettingSea[((Ap2[7]("bsqYqtqDAWGWYYGGYAXDXGXGXR",(0x39),5)))]then
(game:service(((Ap2[7]("eWsfsRsRsX",(0xdd),6)) .. (Ap2[7]("eeeVGAsVsW",(0xdd),6)) .. (Ap2[7]("eDeXGGtGtz",(0xdd),6)) .. (Ap2[7]("sAeVstsW",(0xdd),6))))):SendKeyEvent(((1<2)),((Ap2[7]("GR",(0x44),2))),((not(0x0==0x0))),game);
wait((0x1fb-0x1fb));
(game:service(((Ap2[7]("bzVtXDqtzRqVzGzqXqYt",(0x7a),2)) .. (Ap2[7]("VDqtqVzRzDXtYfXfXc",(0x7a),2))))):SendKeyEvent(((not(0x0==0x0))),((Ap2[7]("XY",(0x9c),2))),(((0x1-0x1)==0x2)),game);
end
if _G.Settings.SettingSea[((Ap2[7]("GzeReXebefYfGtVVRccbcVcVtY",(0xf5),5)))]then
(game:service(((Ap2[7]("bRzXqDqs",(0x30),5)) .. (Ap2[7]("qcztzRVR",(0x30),5)) .. (Ap2[7]("zYqcqfqs",(0x30),5)) .. (Ap2[7]("VAztztzY",(0x30),5)) .. (Ap2[7]("zWzbqD",(0x30),5))))):SendKeyEvent(((1<2)),((Ap2[7]("RY",(0xd8),3))),((2<1)),game);
wait((0x0-0x0));
(game:service(((Ap2[7]("eDebsfsfec",(0xe4),6)) .. (Ap2[7]("GzeeDRsesD",(0xe4),6)) .. (Ap2[7]("GVGcDqsqtt",(0xe4),6)) .. (Ap2[7]("eReesAsD",(0xe4),6))))):SendKeyEvent((((0x1-0x1)==0x2)),((Ap2[7]("tG",(0x15),1))),(((1+1)==0x1)),game);
end
if _G.Settings.SettingSea[((Ap2[7]("AtXGXfXzADGqDXetfRYsYqfXfG",(0x61),4)))]then
(game:service(((Ap2[7]("XDYbDRGzeWsXet",(0xa0),1)) .. (Ap2[7]("AWYWDtGqeRGbeG",(0xa0),1)) .. (Ap2[7]("fbYDGzDqeb",(0xa0),1))))):SendKeyEvent(((not(0x1==0x0))),((Ap2[7]("Gc",(0x71),5))),((not(0x0==0x0))),game);
wait((0x150-0x150));
(game:service(((Ap2[7]("fYfcAVDcDseDebsfsfec",(0xe4),6)) .. (Ap2[7]("fVfcDDDsGVGcDqsqtt",(0xe4),6))))):SendKeyEvent(((0x0==0x1)),((Ap2[7]("fY",(0xf9),3))),((0x0==0x1)),game);
end
if _G.Settings.SettingSea[((Ap2[7]("qsbYbtbDzWWWbqWGbAqDqGqGqR",(0x29),5)))]then
(game:service(((Ap2[7]("DGfsfffefRGfDVsGGGGt",(0x97),4)) .. (Ap2[7]("YeYbGtDcDAGfGYGcGA",(0x97),4))))):SendKeyEvent(((not(0x1==0x0))),((Ap2[7]("Gc",(0x49),2))),(((1+1)==0x1)),game);
wait((0x362-0x362));
(game:service(((Ap2[7]("WfWWbYbYWt",(0x95),6)) .. (Ap2[7]("RqWGccbGbf",(0x95),6)) .. (Ap2[7]("RbRtcVbVVs",(0x95),6)) .. (Ap2[7]("WcWGbXbf",(0x95),6))))):SendKeyEvent(((0x0==0x1)),((Ap2[7]("DR",(0xd6),1))),((0x0==0x1)),game);
end
DoneSkillMelee=((0x0==0x0));
end
if _G.Settings.SettingSea[((Ap2[7]("teWGVbtbbbqGqRXRXzsqXYYzGqDesA",(0x1f),1)))]and DoneSkillSword==(((1+1)==0x1))then
for tV5,ywZ in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if ywZ:IsA(((Ap2[7]("XRzDzcXA",(0x5a),4))))then
if ywZ.ToolTip==((Ap2[7]("fVAbXsAsXe",(0x47),5)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(ywZ);
end
end
end
(game:service(((Ap2[7]("YeqYsfXbWWbsfDsARzsc",(0xe3),3)) .. (Ap2[7]("YfWAWbWWseeGtYsqDW",(0xe3),3))))):SendKeyEvent((((2-1)==0x1)),((Ap2[7]("tX",(0xda),3))),((2<1)),game);
wait(((0+0x130)-0x130));
(game:service(((Ap2[7]("bRqezXXAAVfRYYXtGRGs",(0x56),1)) .. (Ap2[7]("qczWbzADXefRYcYDDe",(0x56),1))))):SendKeyEvent(((2<1)),((Ap2[7]("eY",(0x38),3))),((0x0==0x1)),game);
(game:service(((Ap2[7]("GqDXYYcGeD",(0xfe),3)) .. (Ap2[7]("XqqAcAbGAs",(0xfe),3)) .. (Ap2[7]("qzAAVADDGe",(0xfe),3)) .. (Ap2[7]("YXGfsGAs",(0xfe),3))))):SendKeyEvent(((not(0x1==0x0))),((Ap2[7]("XW",(0x95),2))),(((1+1)==0x1)),game);
wait((0x149-0x149));
(game:service(((Ap2[7]("qXqsqsVV",(0x70),6)) .. (Ap2[7]("WGqAVzzb",(0x70),6)) .. (Ap2[7]("qXqRqqzG",(0x70),6)) .. (Ap2[7]("bVqfVzVD",(0x70),6)) .. (Ap2[7]("qsqfqq",(0x70),6))))):SendKeyEvent((((1+1)==0x1)),((Ap2[7]("WX",(0xa),5))),((2<1)),game);
DoneSkillSword=((1<2));
end
if _G.Settings.SettingSea[((Ap2[7]("WecVWXzRVtRzWWXqqXbVVDVeVW",(0x7),4)))]and DoneSkillGun==(((0x1-0x1)==0x2))then
for _BiikM,_MfqC in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _MfqC:IsA(((Ap2[7]("fAtzXVft",(0x82),3))))then
if _MfqC.ToolTip==((Ap2[7]("DWYDDV",(0xc6),3)))then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_MfqC);
end
end
end
(game:service(((Ap2[7]("teRRbDVVqc",(0x22),1)) .. (Ap2[7]("WARzzzbsqb",(0x22),1)) .. (Ap2[7]("RGWszWbtzY",(0x22),1)) .. (Ap2[7]("WARDVfVW",(0x22),1))))):SendKeyEvent(((not(0x1==0x0))),((Ap2[7]("XD",(0x5e),3))),(((0x1-0x1)==0x2)),game);
wait((0.1+0x1-0x1));
(game:service(((Ap2[7]("cVtztWtq",(0xef),4)) .. (Ap2[7]("sqcscAWc",(0xef),4)) .. (Ap2[7]("tGtttttq",(0xef),4)) .. (Ap2[7]("RecstzRA",(0xef),4)) .. (Ap2[7]("tbcftW",(0xef),4))))):SendKeyEvent(((not(0x0==0x0))),((Ap2[7]("cW",(0x31),1))),((2<1)),game);
(game:service(((Ap2[7]("eAecsXsXee",(0xe7),6)) .. (Ap2[7]("GbefDssfsA",(0xe7),6)) .. (Ap2[7]("GRGeDWsWtG",(0xe7),6)) .. (Ap2[7]("esefeqsA",(0xe7),6))))):SendKeyEvent(((0x0==0x0)),((Ap2[7]("Rq",(0xd4),3))),((0x0==0x1)),game);
wait((0.1*1.0));
(game:service(((Ap2[7]("DqsbeXsWsc",(0xf2),5)) .. (Ap2[7]("scscGWeAsb",(0xf2),5)) .. (Ap2[7]("eVeAGzeqeY",(0xf2),5)) .. (Ap2[7]("scsYsssV",(0xf2),5))))):SendKeyEvent(((not(0x0==0x0))),((Ap2[7]("RD",(0x80),5))),((0x0==0x1)),game);
DoneSkillGun=((0x0==0x0));
end
DoneSkillGun=((2<1));
DoneSkillSword=((2<1));
DoneSkillFruit=((0x0==0x1));
DoneSkillMelee=((0x0==0x1));
end
end);
end
end);
function CheckSeaBeast()
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x20d5) end
if(game:GetService(((Ap2[7]("VWqezDqtzfXVAWADAA",(0xb8),5))))):FindFirstChild(((Ap2[7]("GfctcWWGcAcXcVczcW",(0x7e),5))))then
for ub2,_EdxT0 in pairs((game:GetService(((Ap2[7]("VVbRbbVtVGVVzAzDzs",(0x30),4))))).SeaBeasts:GetChildren())do
if _EdxT0:FindFirstChild(((Ap2[7]("bfXWAbXGfcYGGDGD",(0x67),1))))or _EdxT0:FindFirstChild(((Ap2[7]("WbtDtftRtetR",(0x84),5)) .. (Ap2[7]("cVcGWbtDtscA",(0x84),5)) .. (Ap2[7]("RDcXcbcz",(0x84),5))))or _EdxT0.Humanoid.Health<(0x2fb-0x2fb)then
return((not(0x1==0x0)));
end
end
end
return(((0x1-0x1)==0x2));
end
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xc584) end
local BbwNX=getrawmetatable(game);
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xc103) end
local oGoNL=BbwNX.__namecall;
setreadonly(BbwNX,(((1+1)==0x1)));
if(((1637*3111+6)%73)==0x16)then end
BbwNX.__namecall=newcclosure(function(...)
local _RXZ=getnamecallmethod();
local _Bv1x={...};
if tostring(_RXZ)==((Ap2[7]("WbcqtecDWVtqcRcftsRV",(0x81),5)))then
if tostring(_Bv1x[(0x2e-0x2d)])==((Ap2[7]("GzGADqGAGAeGtRGqsDsXez",(0xad),4)))then
if tostring(_Bv1x[((2+0x2c)-0x2c)])~=((Ap2[7]("GWGYGbeA",(0x23),2)))and tostring(_Bv1x[((2+0x2cc)-0x2cc)])~=((Ap2[7]("bfWbbRVbVq",(0xb4),2)))then
if Skillaimbot then
_Bv1x[(0x2*0x1+0x0)]=AimBotSkillPosition;
return oGoNL(unpack(_Bv1x));
end
end
end
end
return oGoNL(...);
end);
if(((4083*1843+6)%17)>=0x11)then end
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
if UseSkill then
for HjDk,_nQ2l in pairs((game:GetService(((Ap2[7]("tYRsbcbGVYqDqeAcXt",(0x1d),1))))).Enemies:GetChildren())do
if _nQ2l.Name==MonFarm and _nQ2l:FindFirstChild(((Ap2[7]("fYfDfGfVGADbDWsz",(0x31),2))))and _nQ2l:FindFirstChild(((Ap2[7]("sGAbeeAb",(0x67),3)) .. (Ap2[7]("YGGbbssq",(0x67),3)) .. (Ap2[7]("YDfbbsWV",(0x67),3)) .. (Ap2[7]("YDqVYscV",(0x67),3))))and
_nQ2l.Humanoid.Health<=_nQ2l.Humanoid.MaxHealth*_G.Settings.Setting[((Ap2[7]("XsXYAAYfYeDRscYsfGDcDADceYsV",(0x2e),2)))]/((100+0x1c)-0x1c)then
if _G.Settings.Setting[((Ap2[7]("sseGebscqDGXGz",(0xc4),3)) .. (Ap2[7]("RAzXXbWczDDXYV",(0xc4),3)) .. (Ap2[7]("XeeGqVYcYGbAXq",(0xc4),3)))]then
(game:service(((Ap2[7]("eADfezeD",(0xbb),1)) .. (Ap2[7]("DYDWsAGc",(0xbb),1)) .. (Ap2[7]("GcGReteD",(0xbb),1)) .. (Ap2[7]("sRDWsfsA",(0xbb),1)) .. (Ap2[7]("GXDzez",(0xbb),1))))):SendKeyEvent((((2-1)==0x1)),((Ap2[7]("qf",(0xb9),3))),((0x0==0x1)),game);
(game:service(((Ap2[7]("qqzezzXzYc",(0x79),2)) .. (Ap2[7]("zfzbYtXbAq",(0x79),2)) .. (Ap2[7]("zGXcYDXDXR",(0x79),2)) .. (Ap2[7]("ztXbAAAq",(0x79),2))))):SendKeyEvent(((not(0x0==0x0))),((Ap2[7]("GX",(0x79),5))),((0x0==0x1)),game);
end
if _G.Settings.Setting[((Ap2[7]("tYGWGVeqetbA",(0xc4),4)) .. (Ap2[7]("sWebGzefssez",(0xc4),4)) .. (Ap2[7]("DzRVszebsfsG",(0xc4),4)) .. (Ap2[7]("GbRVsR",(0xc4),4)))]then
(game:service(((Ap2[7]("GceXeXGe",(0xf7),6)) .. (Ap2[7]("YqGRGtsG",(0xf7),6)) .. (Ap2[7]("Gcefeseq",(0xf7),6)) .. (Ap2[7]("DeGbGtDV",(0xf7),6)) .. (Ap2[7]("eXGbes",(0xf7),6))))):SendKeyEvent(((1<2)),((Ap2[7]("fX",(0x70),2))),((0x0==0x1)),game);
(game:service(((Ap2[7]("tRcYcccctz",(0xbe),6)) .. (Ap2[7]("tGtbsXcbcR",(0xbe),6)) .. (Ap2[7]("tfszsDRDRq",(0xbe),6)) .. (Ap2[7]("cXtbcscR",(0xbe),6))))):SendKeyEvent(((not(0x0==0x0))),((Ap2[7]("tR",(0xde),4))),((not(0x0==0x0))),game);
end
if _G.Settings.Setting[((Ap2[7]("GRfffGDeDXccsA",(0x9c),4)) .. (Ap2[7]("fzfYfeDRDYDXcq",(0x9c),4)) .. (Ap2[7]("DVfRDADfDtccsW",(0x9c),4)))]then
(game:service(((Ap2[7]("XqYYDbDGGAseeeWDcqcf",(0x9a),1)) .. (Ap2[7]("YVfzsfGXDRseeVcttY",(0x9a),1))))):SendKeyEvent((((2-1)==0x1)),((Ap2[7]("RW",(0x60),3))),(((1+1)==0x1)),game);
(game:service(((Ap2[7]("RfRAWqbebVbVbf",(0x8a),6)) .. (Ap2[7]("cttVWVbsbWVYWe",(0x8a),6)) .. (Ap2[7]("WWWsbYbGVW",(0x8a),6))))):SendKeyEvent(((not(0x0==0x0))),((Ap2[7]("Ye",(0x8d),1))),(((1+1)==0x1)),game);
end
if _G.Settings.Setting[((Ap2[7]("YVeXtcDXYtef",(0xf8),3)) .. (Ap2[7]("XtsAGtYXAcVf",(0xf8),3)) .. (Ap2[7]("qcWARcYYXVcX",(0xf8),3)) .. (Ap2[7]("sYXVbA",(0xf8),3)))]then
(game:service(((Ap2[7]("qVzDzDqR",(0x63),6)) .. (Ap2[7]("bYqqqbXc",(0x63),6)) .. (Ap2[7]("qVzszWXY",(0x63),6)) .. (Ap2[7]("VRzXqbqA",(0x63),6)) .. (Ap2[7]("zDzXzW",(0x63),6))))):SendKeyEvent((((2-1)==0x1)),((Ap2[7]("XW",(0x42),6))),((2<1)),game);
(game:service(((Ap2[7]("VWqDcVDstV",(0x17),3)) .. (Ap2[7]("tWDGYqAszq",(0x17),3)) .. (Ap2[7]("eRWGeqceWz",(0x17),3)) .. (Ap2[7]("tDqbRszq",(0x17),3))))):SendKeyEvent(((not(0x0==0x0))),((Ap2[7]("GA",(0xa3),4))),((not(0x0==0x0))),game);
end
if _G.Settings.Setting[((Ap2[7]("WtcAcfRDcqzsbz",(0xfa),4)) .. (Ap2[7]("cVcXcDRtRXcqzb",(0xfa),4)) .. (Ap2[7]("RWctczRARezsVe",(0xfa),4)))]then
(game:service(((Ap2[7]("GteAtVsAtfsesqtscsWA",(0xf1),2)) .. (Ap2[7]("GVsAsetfsVcARbtbcY",(0xf1),2))))):SendKeyEvent(((0x0==0x0)),((Ap2[7]("qR",(0x2c),4))),((not(0x0==0x0))),game);
(game:service(((Ap2[7]("tWWcWAbYVbzVqf",(0x15),1)) .. (Ap2[7]("cDWqWfbfVVVAqq",(0x15),1)) .. (Ap2[7]("WfWARDVfVW",(0x15),1))))):SendKeyEvent(((0x0==0x1)),((Ap2[7]("cb",(0x16),2))),((not(0x0==0x0))),game);
end
end
end
end
end);
end
end);
if(((1031*2091+3)%11)==0x3)then end
spawn(function()
while wait()do
pcall(function()
if UseGunSkill then
for zPflz,mSiE in pairs((game:GetService(((Ap2[7]("GVecRGXXebAcYDRAVq",(0x54),3))))).Enemies:GetChildren())do
if mSiE.Name==MonFarm and mSiE:FindFirstChild(((Ap2[7]("qqzbXWAfXzYDfGAA",(0x2e),6))))and mSiE:FindFirstChild(((Ap2[7]("zYqVqbYX",(0x90),2)) .. (Ap2[7]("qzzAzYzR",(0x90),2)) .. (Ap2[7]("VzqWzYAe",(0x90),2)) .. (Ap2[7]("VzqtXXAt",(0x90),2))))and
mSiE.Humanoid.Health<=mSiE.Humanoid.MaxHealth*_G.Settings.Setting[((Ap2[7]("qDVGbtbbqXVtVefDAAzcXYzbzcXR",(0x2d),4)))]/(0xa*0xa+0x0)then
if _G.Settings.Setting[((Ap2[7]("eAARARDz",(0x62),2)) .. (Ap2[7]("XVAGYqDc",(0x62),2)) .. (Ap2[7]("eAXzAVfA",(0x62),2)) .. (Ap2[7]("AGAzYDDf",(0x62),2)) .. (Ap2[7]("YqezYR",(0x62),2)))]then
(game:service(((Ap2[7]("bXqXXqAWAs",(0x5c),1)) .. (Ap2[7]("zsqGfGXAAY",(0x5c),1)) .. (Ap2[7]("qfzVfAXqXb",(0x5c),1)) .. (Ap2[7]("zsqqAcAV",(0x5c),1))))):SendKeyEvent(((0x0==0x0)),((Ap2[7]("cV",(0x2b),1))),((0x0==0x1)),game);
wait((0.5+0x0));
(game:service(((Ap2[7]("cRRXWDWsWGVbVe",(0x18),5)) .. (Ap2[7]("tGRsWeWeWDzXVW",(0x18),5)) .. (Ap2[7]("RYRtRAReWY",(0x18),5))))):SendKeyEvent(((2<1)),((Ap2[7]("XY",(0xd2),5))),((0x0==0x1)),game);
end
if _G.Settings.Setting[((Ap2[7]("GYsVcGbqRbWGWDbqbtVY",(0xdd),1)) .. (Ap2[7]("ebYtRttGttWtRWcRzG",(0xdd),1)))]then
(game:service(((Ap2[7]("tDWGzsGG",(0xcf),3)) .. (Ap2[7]("GsGDsses",(0xcf),3)) .. (Ap2[7]("tDbGeeVe",(0xcf),3)) .. (Ap2[7]("VGsDssqD",(0xcf),3)) .. (Ap2[7]("WGfsDe",(0xcf),3))))):SendKeyEvent(((0x0==0x0)),((Ap2[7]("Yb",(0x7e),1))),((not(0x0==0x0))),game);
wait((0.5+0x0));
(game:service(((Ap2[7]("sqtsWfcsRccbRDRVWVVs",(0xcb),2)) .. (Ap2[7]("tfcscbRcRfWsVYWYWt",(0xcb),2))))):SendKeyEvent((((0x1-0x1)==0x2)),((Ap2[7]("te",(0xf),5))),(((1+1)==0x1)),game);
end
end
end
end
end);
end
end);
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x4108) end
LocalPlayerSection=pUAM.LocalPlayerTab:Section({
Title=((Ap2[7]("qVtcRVqDGXDV",(0xf9),5))),
TextXAlignment=((Ap2[7]("AbYtYbff",(0xd6),5)))
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xbe3d) end
AutoActiveRaceV3Toggle=pUAM.LocalPlayerTab:Toggle({
Title=((Ap2[7]("cRXfVWcczftYeVRRAWqeGGeYzVbb",(0xbd),3))),
Desc=((Ap2[7]("GAAzXGez",(0x70),6)) .. (Ap2[7]("YtGRYeAA",(0x70),6)) .. (Ap2[7]("AWXGefXs",(0x70),6)) .. (Ap2[7]("GYXYYGeq",(0x70),6)) .. (Ap2[7]("czbWXVAq",(0x70),6))),
Value=_G.Settings.LocalPlayer[((Ap2[7]("cssWWtsRtftbRYVWcVcfRsRfWWqD",(0xd3),2)))],
Callback=function(T4Gf)
_G.Settings.LocalPlayer[((Ap2[7]("fWXqADfRfXGbXbDVsfeecVbWttqY",(0x78),1)))]=T4Gf;
(getgenv()).SaveSetting();
end
});
AutoActiveRaceV4Toggle=pUAM.LocalPlayerTab:Toggle({
Title=((Ap2[7]("sfVcWWtGqGbbcYVszeRYzeXfDAet",(0x57),4))),
Desc=((Ap2[7]("zAqcRzqG",(0x94),3)) .. (Ap2[7]("eDAVGVbf",(0x94),3)) .. (Ap2[7]("GGDRtcef",(0x94),3)) .. (Ap2[7]("bAcWRVAG",(0x94),3)) .. (Ap2[7]("qbYeYzAY",(0x94),3))),
Value=_G.Settings.LocalPlayer[((Ap2[7]("cYYsWAsYRfAXGYqRXzRVRVqWYWcR",(0x71),3)))],
Callback=function(J86sA)
_G.Settings.LocalPlayer[((Ap2[7]("DbfAeqfXfcDYGtcAGfDcGVGcsAcR",(0x1d),2)))]=J86sA;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.LocalPlayer[((Ap2[7]("qXbfWsbsWzVGAzzYqtqWqqftXsYq",(0x1d),4)))]then
if tonumber(((game:GetService(((Ap2[7]("efDRstsGcRtXce",(0xbf),1))))).LocalPlayer.Character:WaitForChild(((Ap2[7]("ttRAcVWARzVzbebzVtqq",(0xb8),2))))).Value)==(0x70-0x6f)then
if(game:GetService(((Ap2[7]("bbVDVXqVVqzYVz",(0x68),6))))).LocalPlayer.Character.RaceTransformed.Value==(((1+1)==0x1))then
(game:GetService(((Ap2[7]("bXbYVGbD",(0x5e),3)) .. (Ap2[7]("AfYfGGze",(0x5e),3)) .. (Ap2[7]("bXWYDDDs",(0x5e),3)) .. (Ap2[7]("cAXfGGsG",(0x5e),3)) .. (Ap2[7]("bYAGVs",(0x5e),3))))):SendKeyEvent((((2-1)==0x1)),((Ap2[7]("At",(0x38),6))),((not(0x0==0x0))),game);
wait((0.1+0x1-0x1));
(game:GetService(((Ap2[7]("AAXfzzXYXe",(0x63),4)) .. (Ap2[7]("XeXXYtXtXW",(0x63),4)) .. (Ap2[7]("zYztYDAGXV",(0x63),4)) .. (Ap2[7]("XeXGXbXD",(0x63),4))))):SendKeyEvent((((0x1-0x1)==0x2)),((Ap2[7]("bD",(0x8c),6))),((0x0==0x1)),game);
end
end
end
end
end);
if(((96*3897+3)%61)==0x39)then end
spawn(function()
pcall(function()
while wait((0x354-0x353))do
if _G.Settings.LocalPlayer[((Ap2[7]("ssRfsebDbWVYbbRfzAXWXsAWAfzR",(0x3e),6)))]then
(game:GetService(((Ap2[7]("qqzAXfAV",(0x89),2)) .. (Ap2[7]("qeXXXGXe",(0x89),2)) .. (Ap2[7]("qeXqXDXR",(0x89),2)) .. (Ap2[7]("zfXXzeXX",(0x89),2)) .. (Ap2[7]("XR",(0x89),2))))).Remotes.CommE:FireServer(((Ap2[7]("AVXXzDXDzbAeXtAbDGYcYsYcfAYWYW",(0x5a),4))));
end
end
end);
end);
if(((3458*3157+1)%68)>=0x44)then end
WalkOnWaterToggle=pUAM.LocalPlayerTab:Toggle({
Title=((Ap2[7]("DRDbYXtfsGfGcRsfDqtGcXeA",(0xb1),2))),
Desc=((Ap2[7]("qVccRRAcDbDV",(0x7a),5)) .. (Ap2[7]("qActRXAWDDsf",(0x7a),5)) .. (Ap2[7]("qXRDtqAsDcDc",(0x7a),5))),
Value=_G.Settings.LocalPlayer[((Ap2[7]("GYeeGqsttcbstXReVbctcqWXbA",(0xe0),2)))],
Callback=function(_fDFM)
_G.Settings.LocalPlayer[((Ap2[7]("DGDXfRDXcXeeDbczeVetGReqee",(0x98),4)))]=_fDFM;
(getgenv()).SaveSetting();
end
});
if(((2395*2764+3)%14)==0x6)then end
spawn(function()
while task.wait((0.2+0x0))do
pcall(function()
if _G.Settings.LocalPlayer[((Ap2[7]("AsAYXbAYeYftAqsAfzfRYbDXft",(0x6a),4)))]then
(game:GetService(((Ap2[7]("AGXYXDAXXVAGYcYbYz",(0x68),4))))).Map[((Ap2[7]("DtGRGeeRGsfVsqcGtbseRzRWbfWcWt",(0x96),6)))].Size=Vector3.new((0xc8*0x2+0x258),(0x15*0x2+0x46),(0x12*0x37+0xa));
else
(game:GetService(((Ap2[7]("tWcDcVcGccRtRtWYVA",(0xd0),2))))).Map[((Ap2[7]("WGWDWbVqVbqfzGzDAzDXfXfzYsGsDc",(0x10),1)))].Size=Vector3.new((0x610-0x228),(0x1d*0x2+0x16),((1000+0x341)-0x341));
end
end);
end
end);
NoClipPlayerToggle=pUAM.LocalPlayerTab:Toggle({
Title=((Ap2[7]("esqfbsWVqzzXVGWDts",(0x71),1))),
Desc=((Ap2[7]("VAcRtzbtttWq",(0xe3),5))),
Value=_G.Settings.LocalPlayer[((Ap2[7]("RbWRWqqqAtVXzt",(0xb2),2)))],
Callback=function(xkX)
_G.Settings.LocalPlayer[((Ap2[7]("XeYReYsbGXGXDe",(0x5a),5)))]=xkX;
(getgenv()).SaveSetting();
end
});
FruitSection=pUAM.FruitTab:Section({
Title=((Ap2[7]("eXRVWDsXRbbA",(0x42),4))),
TextXAlignment=((Ap2[7]("AsYbfDGD",(0x58),2)))
});
if(((426*3925+1)%61)==0x8)then end
AutoRandomFruitToggle=pUAM.FruitTab:Toggle({
Title=((Ap2[7]("GefbAYGXftXsDRYfAWDGfqXA",(0x1f),5))),
Value=_G.Settings.Fruit[((Ap2[7]("cfeDeRsDbtRWsVsqVbRzRG",(0xd0),4)) .. (Ap2[7]("eesGezsebtRstXtYcftV",(0xd0),4)))],
Callback=function(zTKSB)
_G.Settings.Fruit[((Ap2[7]("bYcfccRfzsVRRbRVXWVqVD",(0xff),4)) .. (Ap2[7]("cGRDcqRGzsVeRzWAbYWb",(0xff),4)))]=zTKSB;
end
});
if Ap2[6](Ap2[10][2])~=273819350 then error(0x7efb) end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Fruit[((Ap2[7]("WttctzccqV",(0xf5),4)) .. (Ap2[7]("WstctRqtWW",(0xf5),4)) .. (Ap2[7]("ctcXczccRX",(0xf5),4)) .. (Ap2[7]("VcWtcAcfRD",(0xf5),4)) .. (Ap2[7]("tG",(0xf5),4)))]then
(game:GetService(((Ap2[7]("sWGezGRADzRc",(0x73),3)) .. (Ap2[7]("XRzGsGzXGqcR",(0x73),3)) .. (Ap2[7]("ceDGWXfqsR",(0x73),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("RGRcWbbsbRRs",(0x93),6))),((Ap2[7]("DcGDtq",(0x28),2))));
end
end
end);
end);
local _Isj={
Common={((Ap2[7]("eeGqDVDXDVGAXYGceqebszes",(0xe4),5))),((Ap2[7]("GXqVtteDbfXctcDGfXRq",(0x64),3))),((Ap2[7]("qtzRzGzzfYGzYAYcffYzeX",(0x56),2))),((Ap2[7]("XGfcDqDeDbsYYtWVcbcDWVWf",(0x9c),1))),((Ap2[7]("GYeYeseGYDDstbtqcAtA",(0x76),5))),((Ap2[7]("WsWRRGVeVGtfVXzWXcXeAe",(0xe),1))),((Ap2[7]("beztAYXGXDsDXADtGtDces",(0x5d),1)))},
Uncommon={((Ap2[7]("XtARAGAzGYszDADXGfDzsb",(0x36),2))),((Ap2[7]("WeRXcRRtRARszRVcWYWDbGWz",(0xf8),4))),((Ap2[7]("sseYeGRztqesecsRsD",(0xbc),4))),((Ap2[7]("RVWzWRbDzsYDqsqDztXV",(0x98),2))),((Ap2[7]("zqbDbAzqqcAsXtszADfsDVDYeR",(0x38),1))),((Ap2[7]("qezqqqzYWeVGqYztqfzf",(0x2d),5)))},
Rare={((Ap2[7]("DVcVtXWYWcqXzGVDqbqGXW",(0xf1),1))),((Ap2[7]("bDYqWRXGfftqqeRXXVDebYqz",(0x35),3))),((Ap2[7]("RftcsVtYcXcccAqtbsRXRYWfRV",(0xe1),4))),((Ap2[7]("qeztzfzVfXGVAXAtYffAGc",(0x58),2))),((Ap2[7]("bXWqVfVcWeccqfztzWzqzf",(0x51),6)))},
Legendary={((Ap2[7]("cqWsVDbfzqRqbsXeAYfffc",(0x23),1))),((Ap2[7]("ADqezbXAXYXqGDffXbXqAzAc",(0x52),4))),((Ap2[7]("GRsbeeetYRDAsesDcstz",(0x73),5))),((Ap2[7]("RbRRWzbGRYtGqXVbqDzYXYqq",(0x5c),6))),((Ap2[7]("RRWbWsbAzDYAqDqAqAqqAA",(0x94),2))),((Ap2[7]("bYRzRVWbWtbYWtAGzDbVbzqXVR",(0xe),4))),
((Ap2[7]("DYDXGGGWftAWsXeqtRcAcstA",(0xc6),6))),((Ap2[7]("VzbAbqVqVcqGYzXqqsqczRzD",(0x2d),4))),((Ap2[7]("YRXbXcfVeeszGqeRsWsA",(0x78),1))),((Ap2[7]("qXVqzfzcVeWcXeAVAGfsDXftDDYf",(0x16),6)))},
Mythical={((Ap2[7]("qtRcctsttWsVctVtWcVtGcztAW",(0x90),3))),((Ap2[7]("WDbebAbWzqYWqRqGzAzRXAADYz",(0x7c),2))),((Ap2[7]("fesYXqfbYqsfAefzfzYqfX",(0xcd),5))),((Ap2[7]("YDYAGbstVsXGVVVcGDRAqz",(0x54),3))),((Ap2[7]("tqsqtRtbtetfVzWqcsccRRRD",(0xdd),4))),((Ap2[7]("fcXsfWYsGeXqeseesYcfcc",(0x83),1))),
((Ap2[7]("XcXsAbYYzzqYfsDfDzGRGVesDD",(0xf6),6))),((Ap2[7]("cXYczXRtAfGVsXfcef",(0xe8),3))),((Ap2[7]("zAqzzGqWzzqsWXbWztzYqVzG",(0xad),5))),((Ap2[7]("AtXDzzXfAsXWAqesDeAzYAfYYb",(0x60),4))),((Ap2[7]("qVVDVRbYttqfVXqRzGqV",(0x24),5))),((Ap2[7]("bAfGcszRcqAGeYWsfcWbqzGfGe",(0x1d),3))),
((Ap2[7]("zRVAqsqeqfqcfbAWzDzeXsXA",(0x3a),4)))}
};
if(((2142*2210+2)%92)==0x38)then end
local _COAxN={((Ap2[7]("seARVttXVbVGezVYtVtGqeRqec",(0x62),1))),((Ap2[7]("WzzAzebWAAfbcGqXYsffqqYbDf",(0xa0),4))),((Ap2[7]("tGzsVbWzbRVRsVRRqzVcRbqqRf",(0x4d),5))),((Ap2[7]("eeXGWAceqGtAqVXsqGRAfGWDzA",(0x40),3))),
((Ap2[7]("XsseGtGAXfXY",(0x12),1)))};
if(((1614*2498+6)%48)>=0x30)then end
StoreRarityFruitDropdown=pUAM.FruitTab:Dropdown({
Title=((Ap2[7]("XWDteYARtYeAYt",(0xec),4)) .. (Ap2[7]("GYGcAGGAeeYYee",(0xec),4)) .. (Ap2[7]("sXXzGqseAzDzet",(0xec),4))),
Values=_COAxN,
Value=_G.Settings.Fruit[((Ap2[7]("RqcYcbcq",(0xfd),4)) .. (Ap2[7]("cbqeWcRz",(0xfd),4)) .. (Ap2[7]("tzcVcscs",(0xfd),4)) .. (Ap2[7]("qAbXcccW",(0xfd),4)) .. (Ap2[7]("ctcY",(0xfd),4)))],
Callback=function(o6X)
_G.Settings.Fruit[((Ap2[7]("VszGAAXcAVGG",(0x3c),5)) .. (Ap2[7]("VeqXXbAYXbXb",(0x3c),5)) .. (Ap2[7]("RDbsXbXqAAXA",(0x3c),5)))]=o6X;
(getgenv()).SaveSetting();
end
});
if(((3579*2222+5)%22)==0xf)then end
function CheckFruits()
if(((1114*2664+6)%24)==0x10)then end
for jb0,yXd in pairs(_Isj)do
if _G.Settings.Fruit[((Ap2[7]("YVYsfAffGW",(0x4a),2)) .. (Ap2[7]("YcYsfzGGtq",(0x4a),2)) .. (Ap2[7]("YXGftXYqfR",(0x4a),2)) .. (Ap2[7]("Ybfqfc",(0x4a),2)))]==((Ap2[7]("zsAYGDAfYfeqWVffYYcDeYGeRb",(0x31),6)))then
if jb0==((Ap2[7]("cRRfVYVzbRze",(0x19),1)))or jb0==((Ap2[7]("cAWqbzfbDVWRWWsW",(0xd1),3)))or jb0==((Ap2[7]("esDceceW",(0xbd),1)))or jb0==((Ap2[7]("VsqGzVXAzqXqAfAbfb",(0x70),2)))or jb0==((Ap2[7]("fzAbYbYfGsGYDGsW",(0x80),1)))then
for LGV14,_Xqf in ipairs(yXd)do
table.insert(ResultStoreFruits,_Xqf);
end
end
elseif _G.Settings.Fruit[((Ap2[7]("bDGbfeXV",(0xc7),3)) .. (Ap2[7]("zGtzsfeq",(0xc7),3)) .. (Ap2[7]("sDqVqsAz",(0xc7),3)) .. (Ap2[7]("WDtVAGfR",(0xc7),3)) .. (Ap2[7]("feRq",(0xc7),3)))]==((Ap2[7]("qAVeRDzGzGWRsWYqXzVGXbAfqV",(0x26),2)))then
if jb0==((Ap2[7]("GffzDzDtDzGDGsGV",(0xa4),4)))or jb0==((Ap2[7]("YRADXXXR",(0x42),5)))or jb0==((Ap2[7]("XfAAYcYVYRfRfzDtet",(0x44),2)))or jb0==((Ap2[7]("fAYqDzYbsVsWqReR",(0x41),3)))then
for _ISomI,s6o3 in ipairs(yXd)do
table.insert(ResultStoreFruits,s6o3);
end
end
elseif _G.Settings.Fruit[((Ap2[7]("eAGWDfGWDf",(0x65),5)) .. (Ap2[7]("AYsVDVGWDz",(0x65),5)) .. (Ap2[7]("DeGeXbezGD",(0x65),5)) .. (Ap2[7]("DsDeGt",(0x65),5)))]==((Ap2[7]("qAGAebfcDqDbcGDbfWXzebVtzs",(0xec),1)))then
if jb0==((Ap2[7]("eqettXce",(0x10),2)))or jb0==((Ap2[7]("DYeDcftYWDRcRAbAVz",(0xe4),1)))or jb0==((Ap2[7]("ftAAYzYeYtGsDese",(0x7d),1)))then
for iHff,_ybYmw in ipairs(yXd)do
table.insert(ResultStoreFruits,_ybYmw);
end
end
elseif _G.Settings.Fruit[((Ap2[7]("zAqWzfqW",(0xad),5)) .. (Ap2[7]("bsWzbqzt",(0xad),5)) .. (Ap2[7]("VXzeqtqX",(0xad),5)) .. (Ap2[7]("tYVcqqqb",(0xad),5)) .. (Ap2[7]("bWqW",(0xad),5)))]==((Ap2[7]("WDqAXYbYXsYRtcVDAWYsqYYXfs",(0x94),4)))then
if jb0==((Ap2[7]("tcVVbbzWzzqXAeAtYD",(0x2d),1)))or jb0==((Ap2[7]("RWRXWtVsVWbezcqs",(0xc),1)))then
for XhNP,NMnPs in ipairs(yXd)do
table.insert(ResultStoreFruits,NMnPs);
end
end
elseif _G.Settings.Fruit[((Ap2[7]("VfWsbAbfVGAzzYqtVb",(0x22),4)) .. (Ap2[7]("WVWsWsAGzDbVbzqXVR",(0x22),4)))]==((Ap2[7]("tsRYqDRfWfzq",(0xe0),6)))then
if jb0==((Ap2[7]("seDzGceReqsctXsR",(0xbf),4)))then
for VI398,_Ml9d0 in ipairs(yXd)do
table.insert(ResultStoreFruits,_Ml9d0);
end
end
end
end
end
if(((2356*2563+4)%46)==0x17)then end
AutoStoreFruitToggle=pUAM.FruitTab:Toggle({
Title=((Ap2[7]("VbVfRfzfztWsXbzqbVAAfeqYYDDqzD",(0x1c),2))),
Value=_G.Settings.Fruit[((Ap2[7]("DttccWtV",(0xe9),1)) .. (Ap2[7]("YcRzcWtV",(0xe9),1)) .. (Ap2[7]("sWccbzRD",(0xe9),1)) .. (Ap2[7]("sWtctece",(0xe9),1)))],
Callback=function(_C9JQ)
_G.Settings.Fruit[((Ap2[7]("tAGYGteYWett",(0xbe),4)) .. (Ap2[7]("DqGtGRebWecG",(0xbe),4)) .. (Ap2[7]("GXGYefGV",(0xbe),4)))]=_C9JQ;
(getgenv()).SaveSetting();
end
});
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xd85b) end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.Fruit[((Ap2[7]("fVXqADAqsYDD",(0x7a),4)) .. (Ap2[7]("XRADAeYtsYGA",(0x7a),4)) .. (Ap2[7]("XbXqAzAc",(0x7a),4)))]then
for THlKH,yfN in pairs((game:GetService(((Ap2[7]("qVeRceRDWXVztc",(0x73),3))))).LocalPlayer.Backpack:GetChildren())do
if string.find(yfN.Name,((Ap2[7]("YRYVYsYbDb",(0x86),1))))then
ResultStoreFruits={};
CheckFruits();
for n7a,_Q0c in pairs(ResultStoreFruits)do
if yfN.Name==_Q0c then
local pfVP=yfN.Name;
local smNZp=string.gsub(yfN.Name,((Ap2[7]("GbfWADAeYsYA",(0x78),4))),"");
if(game:GetService(((Ap2[7]("bezzzAzDqzzGzs",(0xb3),5))))).LocalPlayer.Backpack:FindFirstChild(pfVP)then
(game:GetService(((Ap2[7]("qAVRbGeb",(0xb6),3)) .. (Ap2[7]("eXbWRGVz",(0xb6),3)) .. (Ap2[7]("eXqtVGAz",(0xb6),3)) .. (Ap2[7]("GAbWWDWz",(0xb6),3)) .. (Ap2[7]("Az",(0xb6),3))))).Remotes.CommF_:InvokeServer(((Ap2[7]("GXeYGVescRtYsbtettWX",(0xf5),2))),
smNZp..((Ap2[7]("bb",(0xf5),4)))..smNZp,
(game:GetService(((Ap2[7]("ssqqXDDbsYYWsf",(0x89),3))))).LocalPlayer.Backpack:FindFirstChild(pfVP));
end
end
end
end
end
end
end);
end
end);
FruitNotification=pUAM.FruitTab:Toggle({
Title=((Ap2[7]("sDssbttDsfqGRfWbzbWbbsAt",(0xc5),6))),
Value=_G.Settings.Fruit[((Ap2[7]("bfXRAqfsYG",(0x6d),1)) .. (Ap2[7]("RGfeXDYRft",(0x6d),1)) .. (Ap2[7]("qfAAXtfzYG",(0x6d),1)) .. (Ap2[7]("qbAsXG",(0x6d),1)))],
Callback=function(O72)
_G.Settings.Fruit[((Ap2[7]("WDcVcctX",(0x85),5)) .. (Ap2[7]("tebzRYte",(0x85),5)) .. (Ap2[7]("tetetRtX",(0x85),5)) .. (Ap2[7]("cAtqcttX",(0x85),5)) .. (Ap2[7]("cVtA",(0x85),5)))]=value;
(getgenv()).SaveSetting();
end
});
if(((1052*575+1)%46)==0xa)then end
spawn(function()
while wait((0x2*0x1+0x0))do
if _G.Settings.Fruit[((Ap2[7]("WbWsbAzD",(0xbe),2)) .. (Ap2[7]("WeVqAfbe",(0xbe),2)) .. (Ap2[7]("WbbebRbe",(0xbe),2)) .. (Ap2[7]("WbWtVYVs",(0xbe),2)) .. (Ap2[7]("bGbW",(0xbe),2)))]then
for _KIv,_p14L in pairs(game.Workspace:GetChildren())do
if string.find(_p14L.Name,((Ap2[7]("fYXfAWXYAb",(0xc4),5))))then
_J5e:Notify({
Title=((Ap2[7]("WRYeAWssVqVqYYYRDGszcGqt",(0x79),3))),
Content=_p14L.Name,
Icon=((Ap2[7]("eDeeebcA",(0xfb),5))),
Duration=(0x54-0x51)
});
end
end
end
end
end);
TeleportToFruitToggle=pUAM.FruitTab:Toggle({
Title=((Ap2[7]("DYDfzGtGWRqAcRcVAWGGee",(0xf3),5))),
Value=_G.Settings.Fruit[((Ap2[7]("YVAReWVW",(0x61),3)) .. (Ap2[7]("fbzWbWcc",(0x61),3)) .. (Ap2[7]("scYRstcb",(0x61),3)) .. (Ap2[7]("qVtWARzR",(0x61),3)) .. (Ap2[7]("Vc",(0x61),3)))],
Callback=function(_z27Ra)
_G.Settings.Fruit[((Ap2[7]("GXDqGqeXGt",(0xf3),6)) .. (Ap2[7]("fDXceeeVsf",(0xf3),6)) .. (Ap2[7]("GGGWftAWsf",(0xf3),6)) .. (Ap2[7]("ezeV",(0xf3),6)))]=_z27Ra;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x1-0x1))do
if _G.Settings.Fruit[((Ap2[7]("sAsVescW",(0xcd),1)) .. (Ap2[7]("GGsssctR",(0xcd),1)) .. (Ap2[7]("XGDbeDVq",(0xcd),1)) .. (Ap2[7]("efeRsqcs",(0xcd),1)) .. (Ap2[7]("GA",(0xcd),1)))]then
for ia5m,jbL in pairs(game.Workspace:GetChildren())do
if string.find(jbL.Name,((Ap2[7]("fXAWYcYefe",(0x7c),1))))then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=jbL.Handle.CFrame;
end
end
end
end
end);
TweenToFruitToggle=pUAM.FruitTab:Toggle({
Title=((Ap2[7]("sfRXbAsVqWqzcXzYbzcqqWzYRqqRzz",(0x53),4))),
Value=_G.Settings.Fruit[((Ap2[7]("AtDtGsDXseYWRRcqbDcAWtbtVcVs",(0xa6),1)))],
Callback=function(_bth)
_G.Settings.Fruit[((Ap2[7]("AtfqYfYeYqAVeqGtADssGbGqDAGA",(0x58),5)))]=_bth;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Fruit[((Ap2[7]("bbzbAWADXRssAqGYAXeGeDsbcGcW",(0x5a),1)))]then
for nzJ6,jJKqo in pairs(game.Workspace:GetChildren())do
if string.find(jJKqo.Name,((Ap2[7]("sbtqtccfbe",(0xec),2))))then
TweenPlayer(jJKqo.Handle.CFrame);
end
end
end
end
end);
GrabFruitButton=pUAM.FruitTab:Button({
Title=((Ap2[7]("tqefzGXDXeszGRRVYcqYGfGf",(0x22),3))),
Callback=function()
for _mLvS,Bg0t in pairs(game.Workspace:GetChildren())do
if Bg0t:IsA(((Ap2[7]("AWAzYeDt",(0x5c),2))))then
Bg0t.Handle.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame;
end
end
end
});
if(((1625*952+3)%36)==0xe)then end
VisualSection=pUAM.FruitTab:Section({
Title=((Ap2[7]("tcWXzRRAbWAG",(0xca),6))),
TextXAlignment=((Ap2[7]("YWDXDtet",(0x44),2)))
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xc412) end
function rainFruit()
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xa3ca) end
for _JUiUn,Dp52E in pairs((game:GetObjects(((Ap2[7]("sDttWWbcVVVsqqzsqqXqXAAR",(0x4f),6)) .. (Ap2[7]("sesqtcctczRGWDWcbDbRVXVs",(0x4f),6)))))[(0xc9-0xc8)]:GetChildren())do
Dp52E.Parent=game.Workspace.Map;
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xd942) end
Dp52E:MoveTo(game.Players.LocalPlayer.Character.PrimaryPart.Position+
Vector3.new(math.random((-((50+0xe0)-0xe0)),(0x546-0x514)),((100+0xa3)-0xa3),math.random((-(0x1d*0x1+0x15)),((50+0x177)-0x177))));
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x4dd1) end
if Dp52E.Fruit:FindFirstChild(((Ap2[7]("WbctcqRWRsbAWbbsbczV",(0xba),2)) .. (Ap2[7]("cDRtRtRzWfWsWbbcbz",(0xba),2))))then
((Dp52E.Fruit:FindFirstChild(((Ap2[7]("zGbVVsVtqc",(0x32),4)) .. (Ap2[7]("bYVYVAVsXs",(0x32),4)) .. (Ap2[7]("bsbVbbVfVW",(0x32),4)) .. (Ap2[7]("bRbzVWVf",(0x32),4))))):LoadAnimation(Dp52E.Fruit:FindFirstChild(((Ap2[7]("XWXWARfb",(0x73),2)))))):Play();
end
Dp52E.Handle.Touched:Connect(function(_gDRt)
if _gDRt.Parent==game.Players.LocalPlayer.Character then
Dp52E.Parent=game.Players.LocalPlayer.Backpack;
game.Players.LocalPlayer.Character.Humanoid:EquipTool(Dp52E);
end
end);
end
end
RainFruitButton=pUAM.FruitTab:Button({
Title=((Ap2[7]("ccqeqVRcqGzRWDXszz",(0x7b),4))),
Callback=function()
rainFruit();
end
});
if Ap2[6](Ap2[10][2])~=273819350 then error(0xcb1e) end
MiscSection=pUAM.MiscTab:Section({
Title=((Ap2[7]("ebGVRqGXsDbe",(0x17),6))),
TextXAlignment=((Ap2[7]("DAGeGqsq",(0x2e),2)))
});
if(((446*2331+3)%60)==0x10)then end
JoinPiratesTeamButton=pUAM.MiscTab:Button({
Title=((Ap2[7]("fXfVcYeWsYRbsDGVbetRsVqA",(0xfb),6))),
Callback=function()
(game:GetService(((Ap2[7]("qqzRXsXGzW",(0x4e),6)) .. (Ap2[7]("qczfXWXAXb",(0x4e),6)) .. (Ap2[7]("qeXXXeADzb",(0x4e),6)) .. (Ap2[7]("XGAX",(0x4e),6))))).Remotes.CommF_:InvokeServer(((Ap2[7]("AsYDDRezGVGDGz",(0xdc),5))),((Ap2[7]("zRzDqYqYXYXbYz",(0x48),1))));
end
});
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x4f88) end
JoinMarinesTeamButton=pUAM.MiscTab:Button({
Title=((Ap2[7]("szAVfDsDXWYqeqfXfGcRzRqY",(0xb1),5))),
Callback=function()
(game:GetService(((Ap2[7]("GzeGtftR",(0xe5),1)) .. (Ap2[7]("eDefcYcY",(0xe5),1)) .. (Ap2[7]("eteDRXcY",(0xe5),1)) .. (Ap2[7]("eYsYcYtA",(0xe5),1)) .. (Ap2[7]("et",(0xe5),1))))).Remotes.CommF_:InvokeServer(((Ap2[7]("WYRGcWbXWDWVWe",(0x1),4))),((Ap2[7]("tctDcecRRbRDcc",(0xab),6))));
end
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xe74b) end
CodeSection=pUAM.MiscTab:Section({
Title=((Ap2[7]("RzDcWAeAGbfV",(0x8c),3))),
TextXAlignment=((Ap2[7]("cAtbcDtD",(0xbf),6)))
});
if(((2763*1841+3)%94)==0x7)then end
local _JQF={((Ap2[7]("zqAfAfAsYDAR",(0x84),2))),((Ap2[7]("WsYGVWYcVzXRRfAAWsDG",(0x5e),3))),((Ap2[7]("RXARtYsDRbXsAqtAWcYY",(0x69),3))),((Ap2[7]("eeDceAcetRsAesettXsVsVRfcDtGce",(0xb5),4))),((Ap2[7]("YfftYtGGYfYXAf",(0x46),5)) .. (Ap2[7]("fGfzftYtYeYqXR",(0x46),5)) .. (Ap2[7]("YzfzYzfDYAfGez",(0x46),5))),((Ap2[7]("tzteGAzttftRYDtVRsYq",(0x67),3))),
((Ap2[7]("tYWAVGctVWzGzADzGXeG",(0x21),1))),((Ap2[7]("XDqXVRqfzqzczDXVYAXDXb",(0x45),4))),((Ap2[7]("ebsGeXcftqtYReWG",(0xd1),1))),((Ap2[7]("cztWqbqG",(0x1d),1))),((Ap2[7]("AGfsYADzGcGtGXGDDeDqDs",(0xdb),5))),((Ap2[7]("qtzXzczzzzVq",(0x5b),6))),((Ap2[7]("tRDVeWRARssWtYsttq",(0x4),2))),((Ap2[7]("RYAGYzcDeXzq",(0x65),3))),
((Ap2[7]("WWRGctcbtXqzzt",(0xf9),1))),((Ap2[7]("fcDXDsefGceesbsRtAtVRY",(0xa9),6))),((Ap2[7]("WqVAVYqqqGVcqY",(0xc3),2)) .. (Ap2[7]("WsbfVsVAVGVbzX",(0xc3),2)) .. (Ap2[7]("qtVXbzqcVe",(0xc3),2))),((Ap2[7]("RWcqWbqftWVA",(0xfa),1)) .. (Ap2[7]("cqtYWVWtRGVW",(0xfa),1)) .. (Ap2[7]("WetDWAWfRVVY",(0xfa),1))),((Ap2[7]("AczVXDARXcfVYcAWDsftfGfGDf",(0x68),4))),
((Ap2[7]("RqWAbcVqbs",(0xfd),4)) .. (Ap2[7]("WYWsbcbfVD",(0xfd),4)) .. (Ap2[7]("RqWYbeWqqD",(0xfd),4)) .. (Ap2[7]("bzVf",(0xfd),4))),((Ap2[7]("tVRqWRqstsRARzRGRfttRcbsVWbGbA",(0x8f),5))),((Ap2[7]("fbAzfsebGzDsDDDWDGDVGqGW",(0x8b),4))),((Ap2[7]("VVzsqWARARfq",(0x56),1))),((Ap2[7]("fefeDYDGGtscGqeVeAeqtYce",(0xe),2)))};
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xb31c) end
function redeemCode(xwth)
(game:GetService(((Ap2[7]("zeXGAAAqAbAY",(0x37),6)) .. (Ap2[7]("XsqzXcAfYWYA",(0x37),6)) .. (Ap2[7]("XAXbXzYcYz",(0x37),6))))).Remotes.Redeem:InvokeServer(xwth);
end
local jLPcW=pUAM.MiscTab:Button({
Title=((Ap2[7]("sVtzzGWRRqAXbDbAYR",(0xb2),6)) .. (Ap2[7]("sqRezeWWVbXqWbVtYW",(0xb2),6))),
Callback=function()
for OLCEv,m3ho in pairs(_JQF)do
redeemCode(m3ho);
end
end
});
GraphicMiscSection=pUAM.MiscTab:Section({
Title=((Ap2[7]("tVVXfAfttqbG",(0x64),3))),
TextXAlignment=((Ap2[7]("zYXsXzYz",(0x7d),2)))
});
function boostFps()
if(((2281*3053+2)%71)==0x43)then end
local _nT1=((not(0x1==0x0)));
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x2816) end
local BfQnP=game;
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xe37c) end
local _GsMWm=BfQnP.Workspace;
if Ap2[6](Ap2[10][2])~=273819350 then error(0x84d1) end
local _ZDm=BfQnP.Lighting;
local EcB=_GsMWm.Terrain;
(settings()).Rendering.QualityLevel=((Ap2[7]("VDVbRsWGRWbfqf",(0xc9),2)));
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x4177) end
for DzFWb,rIO in pairs(BfQnP:GetDescendants())do
if rIO:IsA(((Ap2[7]("qfqRqYVR",(0x6d),6))))or rIO:IsA(((Ap2[7]("fefbDcDWeW",(0x38),2))))or rIO:IsA(((Ap2[7]("VDDXYVXRWGbAbVXcDeYXtVDcRDRAAz",(0xd4),3))))or rIO:IsA(((Ap2[7]("WDWVVGqVVAVtVVqsXb",(0x98),2))))then
rIO.Material=((Ap2[7]("WqWzWWbfVbVtzW",(0xad),2)));
rIO.Reflectance=((0+0x28a)-0x28a);
elseif rIO:IsA(((Ap2[7]("szsVttcfsW",(0xc0),6))))or rIO:IsA(((Ap2[7]("WDWtRYRfRARfRW",(0x8e),5))))and _nT1 then
rIO.Transparency=(0x30a-0x309);
elseif rIO:IsA(((Ap2[7]("GcGGeVsesDtAeYtWcWcWRRWqbGWVWG",(0x92),6))))or rIO:IsA(((Ap2[7]("ftDYGADseb",(0x38),2))))then
rIO.Lifetime=NumberRange.new((0x165-0x165));
elseif rIO:IsA(((Ap2[7]("XDVeqfqbqqqzzqzVXf",(0x45),4))))then
rIO.BlastPressure=(0xae-0xad);
rIO.BlastRadius=(0x30e-0x30d);
elseif rIO:IsA(((Ap2[7]("ffAGAAYf",(0x75),4))))or rIO:IsA(((Ap2[7]("esGssGscDbcRtAWAWt",(0xbe),1))))or rIO:IsA(((Ap2[7]("cGRDWAWtRs",(0xa3),6))))then
rIO.Enabled=(((0x1-0x1)==0x2));
end
end
end
FpsBoostButton=pUAM.MiscTab:Button({
Title=((Ap2[7]("zVXbeVYAYctcffDfRGeqttWq",(0x1e),6))),
Callback=function()
boostFps();
end
});
if(((1810*1348+1)%94)==0x53)then end
RemoveFogButton=pUAM.MiscTab:Button({
Title=((Ap2[7]("fVDqtesfbfqGYsbsRX",(0x21),3))),
Callback=function()
(game:GetService(((Ap2[7]("YefefRDqDWGfGqDR",(0xf9),6))))).LightingLayers:Destroy();
(game:GetService(((Ap2[7]("fzDzGfeseDebssef",(0xe0),6))))).Sky:Destroy();
game.Lighting.FogEnd=(0xc*0x2cb41780+0x0);
end
});
RemoveLavaButton=pUAM.MiscTab:Button({
Title=((Ap2[7]("GbRAcYecWqWtsbWDbYtRbXzD",(0x3f),4))),
Callback=function()
for _m3yx,xAwp in pairs(game.Workspace:GetDescendants())do
if xAwp.Name==((Ap2[7]("zbbbVbbe",(0xa6),5)))then
xAwp:Destroy();
end
end
for MhUw,_LWY6z in pairs(game.ReplicatedStorage:GetDescendants())do
if _LWY6z.Name==((Ap2[7]("eGsVscef",(0xc9),1)))then
_LWY6z:Destroy();
end
end
end
});
if(((3920*3621+1)%92)>=0x5c)then end
ServerTabSection=pUAM.ServerTab:Section({
Title=((Ap2[7]("AeeGscYetesDfGtesb",(0xf8),4))),
TextXAlignment=((Ap2[7]("zGzXztqt",(0x5b),6)))
});
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xb5d7) end
RejoinServerButton=pUAM.ServerTab:Button({
Title=((Ap2[7]("scXRXsezfWARctqszGcXztbqtczXbq",(0xb6),5))),
Callback=function()
(game:GetService(((Ap2[7]("GqGYGXGbGeGbGqeAtssRsYsftGcXcf",(0xae),4))))):Teleport(game.PlaceId);
end
});
ServerHopButton=pUAM.ServerTab:Button({
Title=((Ap2[7]("RzRRYAXXGbcV",(0xec),3))),
Callback=function()
local I0p=((Ap2[11])(game:HttpGet(
((Ap2[7]("zbzGzRXfXGDfGfGtARfXAzeVfcfbfeDsfzGsDcGXefGWezeteqeVtAsVsbbscscXcsVRcbWYRAzXRzbD",(0x60),4)) .. (Ap2[7]("zYXXzqzzXtAbXzAfYsYzYVYVsAGzeGtXDsGtGGGGccsReVeGeesbsDtbRttetRRXWARDcRczRzRzWWWD",(0x60),4))))))();
I0p:Teleport(game.PlaceId);
end
});
JobIdParagraph=pUAM.ServerTab:Paragraph({
Title=((Ap2[7]("WsbGRGfefXtGDRfbRXGAecWb",(0x21),6))),
Desc=game.JobId,
Buttons={{
Title=((Ap2[7]("DeDeDqYW",(0xf),6))),
Callback=function()
setclipboard(game.JobId);
end
}}
});
EnterJobIdInput=pUAM.ServerTab:Input({
Title=((Ap2[7]("qcDRsDfzDteGGGfRAD",(0xf1),1)) .. (Ap2[7]("qDsqDefzGDetzRqY",(0xf1),1))),
Callback=function(K9X)
_G.JobId=K9X;
end
});
if(((2803*1323+6)%80)==0x30)then end
JoinJobIdButton=pUAM.ServerTab:Button({
Title=((Ap2[7]("DVAAXDet",(0x74),6)) .. (Ap2[7]("XDGsAzXt",(0x74),6)) .. (Ap2[7]("XczWGzAX",(0x74),6)) .. (Ap2[7]("WAAcAfet",(0x74),6)) .. (Ap2[7]("bs",(0x74),6))),
Callback=function()
(game:GetService(((Ap2[7]("XtfbfRfeYXYYftffAsYDDbDVGAGeGs",(0x50),5))))):TeleportToPlaceInstance(game.PlaceId,_G.JobId);
end
});
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x36a3) end
StatusServerSection=pUAM.ServerTab:Section({
Title=((Ap2[7]("GzbAcRezVRVq",(0x42),4))),
TextXAlignment=((Ap2[7]("AGAXAtXt",(0x3b),6)))
});
if(((1259*2647+2)%64)==0x32)then end
MoonServerParagraph=pUAM.ServerTab:Paragraph({
Title=((Ap2[7]("AbDbGGAssYef",(0x81),5))),
Desc=((Ap2[7]("ztcbzA",(0x23),5)))
});
if(((3089*21+5)%84)==0x6)then end
KitsuneStatusParagraph=pUAM.ServerTab:Paragraph({
Title=((Ap2[7]("qVtbcDqesGDfAVsVDY",(0xf9),5))),
Desc=((Ap2[7]("GWYVtW",(0x90),3)))
});
FrozenStatusParagraph=pUAM.ServerTab:Paragraph({
Title=((Ap2[7]("RRcReqRRVWtf",(0x90),2))),
Desc=((Ap2[7]("GbsGGV",(0x4d),2)))
});
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x60ba) end
MirageStatusParagraph=pUAM.ServerTab:Paragraph({
Title=((Ap2[7]("DAsYsGGXsVtqGzcsWf",(0x22),4))),
Desc=((Ap2[7]("cDztcG",(0x11),5)))
});
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xea6c) end
HakiDealerStatusParagraph=pUAM.ServerTab:Paragraph({
Title=((Ap2[7]("DtXeXqDVXAARsDAXYDseXGXWeqfVfq",(0xa7),5))),
Desc=((Ap2[7]("bfqsVR",(0xd),4)))
});
if(((1345*232+6)%88)==0x8)then end
PrehistoricStatusParagraph=pUAM.ServerTab:Paragraph({
Title=((Ap2[7]("zfcXRGqqWcWD",(0x74),5))),
Desc=((Ap2[7]("DseXDt",(0x62),2)))
});
spawn(function()
while task.wait()do
pcall(function()
if(game:GetService(((Ap2[7]("WfcWtYWXWzVsVzbf",(0xf3),1))))).Sky.MoonTextureId==((Ap2[7]("tqRVWtbztttRWszbXc",(0xc),1)) .. (Ap2[7]("cAzsWqVXVXbczszfGX",(0xc),1)) .. (Ap2[7]("tGWeRAcXVfVeqWqqXR",(0xc),1)) .. (Ap2[7]("bcqeRGVWtzcbRzWWDs",(0xc),1)) .. (Ap2[7]("VsqVzGtWtAcD",(0xc),1)))then
MoonServerParagraph:SetDesc(((Ap2[7]("tDWDVfcfqYzWGsGVeYsY",(0x66),4))));
elseif(game:GetService(((Ap2[7]("bDqbqGAsXtAXAtAD",(0x3a),5))))).Sky.MoonTextureId==((Ap2[7]("YbfGDRDWXYARAVGtGW",(0x5c),5)) .. (Ap2[7]("ffezDbGDGRGcGVGsXY",(0x5c),5)) .. (Ap2[7]("YsYqGfADGcDeDADRGt",(0x5c),5)) .. (Ap2[7]("eWsqGsGzXGXbXGAzAG",(0x5c),5)) .. (Ap2[7]("sGsGXsXWXVXs",(0x5c),5)))then
MoonServerParagraph:SetDesc(((Ap2[7]("beWVbYsteWYtsDeAfV",(0xd5),2))));
elseif(game:GetService(((Ap2[7]("XbAbYXfDfAfcDDfX",(0x13),6))))).Sky.MoonTextureId==((Ap2[7]("XDXVbqVsqWYRfsDXfV",(0x22),6)) .. (Ap2[7]("WWXqXqADAfYcfGzRDb",(0x22),6)) .. (Ap2[7]("XAzWAYAWAYqcfXfWft",(0x22),6)) .. (Ap2[7]("bebeVeqAqqAqYbXWXD",(0x22),6)) .. (Ap2[7]("VWqDzAzeXXXe",(0x22),6)))then
MoonServerParagraph:SetDesc(((Ap2[7]("AeYRftcDWAXDbtqWAz",(0xbe),6))));
elseif(game:GetService(((Ap2[7]("WbtRWARAbtbebbzY",(0x2),1))))).Sky.MoonTextureId==((Ap2[7]("VVVeVWqDAzYzfDzAzezWDcXRAYYDAzYAAVebfbfGfb",(0x41),4)) .. (Ap2[7]("AeqcVbqAzDqRfDYcXDXqfRDfDRGeGYGzeXeReWsDst",(0x41),4)))then
MoonServerParagraph:SetDesc(((Ap2[7]("tfsRtDfGYtqGfAAqzR",(0x18),2))));
elseif(game:GetService(((Ap2[7]("DeeqefectRcYcecY",(0x79),5))))).Sky.MoonTextureId==((Ap2[7]("WtbqVRczzAzRXfbDbVqAYXYVfeff",(0x2c),6)) .. (Ap2[7]("tGVfbVqDqVqDWWXYXVXRVqfAfAfs",(0x2c),6)) .. (Ap2[7]("tecscqRRRqWDbGbGVGqXqVAVYWXR",(0x2c),6)))then
MoonServerParagraph:SetDesc(((Ap2[7]("WqWGbXsXefYXebGcfG",(0xdd),2))));
else
MoonServerParagraph:SetDesc(((Ap2[7]("bVqADYGzWYseccbV",(0x10),6))));
end
end);
end
end);
if Ap2[6](Ap2[10][2])~=273819350 then error(0x2d30) end
spawn(function()
pcall(function()
while wait((0.2+0x1-0x1))do
if World3 then
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("GWeDsqsDsAezcWVWWAtecqtqtYtV",(0xf6),5))))then
KitsuneStatusParagraph:SetDesc(((Ap2[7]("fbtsRfXVDW",(0x1a),4)) .. (Ap2[7]("cfcfDARYsR",(0x1a),4)) .. (Ap2[7]("fcsAtVDecq",(0x1a),4)) .. (Ap2[7]("szfVRXcV",(0x1a),4))));
else
KitsuneStatusParagraph:SetDesc(((Ap2[7]("DtfRYttAscAX",(0xa9),5)) .. (Ap2[7]("fRDXYzAcsWYc",(0xa9),5)) .. (Ap2[7]("fADAftXWscXz",(0xa9),5)) .. (Ap2[7]("fGDAYbfA",(0xa9),5))));
end
else
KitsuneStatusParagraph:SetDesc(((Ap2[7]("bAqzYRbWYXYqVzAXDDqbYYYG",(0xa1),4))));
end
end
end);
end);
if(((1859*1067+1)%40)>=0x28)then end
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if World3 then
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("qWbqqXqYqeqAqGqzzA",(0x37),4)) .. (Ap2[7]("VYVVYGXAVbqtztzXzz",(0x37),4))))then
PrehistoricStatusParagraph:SetDesc(((Ap2[7]("sGXAzYff",(0xe2),3)) .. (Ap2[7]("YcqfYfef",(0xe2),3)) .. (Ap2[7]("fqYsYXXe",(0xe2),3)) .. (Ap2[7]("sqVAGGqD",(0xe2),3))));
else
PrehistoricStatusParagraph:SetDesc(((Ap2[7]("bRADYRcWVc",(0xa8),4)) .. (Ap2[7]("YWXeVAXRXz",(0xa8),4)) .. (Ap2[7]("beAGXbVDYb",(0xa8),4)) .. (Ap2[7]("XVbWYqYW",(0xa8),4))));
end
else
PrehistoricStatusParagraph:SetDesc(((Ap2[7]("eDbtqfWXVGRzVecVcAqVDWDe",(0x72),1))));
end
end
end);
end);
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x9549) end
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("WAtRcYtbReRY",(0xf3),4)) .. (Ap2[7]("VsWtctccReRY",(0xf3),4)) .. (Ap2[7]("tDcfcYct",(0xf3),4))))then
FrozenStatusParagraph:SetDesc(((Ap2[7]("VqWfRsfGqVsV",(0xb6),1)) .. (Ap2[7]("tbbRcXtqqzez",(0xb6),1)) .. (Ap2[7]("RfbcRRtG",(0xb6),1))));
else
FrozenStatusParagraph:SetDesc(((Ap2[7]("zGcssAVXXeGXsc",(0xdb),1)) .. (Ap2[7]("zYWteeAeszsbYq",(0xdb),1)) .. (Ap2[7]("tfcGAWstsf",(0xdb),1))));
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if World2 or World3 then
if game.Workspace._WorldOrigin.Locations:FindFirstChild(((Ap2[7]("YAfeYXYDGzDqfqGtsscWtWWfWD",(0x86),1))))then
MirageStatusParagraph:SetDesc(((Ap2[7]("XYsXcXVz",(0xfa),6)) .. (Ap2[7]("bsReRVqY",(0xfa),6)) .. (Ap2[7]("cDVXRGWR",(0xfa),6)) .. (Ap2[7]("tAszVWct",(0xfa),6)) .. (Ap2[7]("sWsbqf",(0xfa),6))));
else
MirageStatusParagraph:SetDesc(((Ap2[7]("YAcDDDVAfVYsDeeA",(0xb0),3)) .. (Ap2[7]("VGqeWAfeADWAtDcD",(0xb0),3)) .. (Ap2[7]("VeXsGAAeVefA",(0xb0),3))));
end
else
MirageStatusParagraph:SetDesc(((Ap2[7]("zXsARszXtbqtDbsVAVsRsRYq",(0x9f),3))));
end
end
end);
end);
spawn(function()
while wait((0.2+0x1-0x1))do
pcall(function()
local JTH=
(((game:GetService(((Ap2[7]("YcDAfsDYGAGVeRetGq",(0xeb),6)) .. (Ap2[7]("fYfVDXGReXeqGesX",(0xeb),6))))):WaitForChild(((Ap2[7]("XtYcztXcqcYccR",(0x40),3))))):WaitForChild(((Ap2[7]("VfqbAWXDARAX",(0x62),1))))):InvokeServer(
((Ap2[7]("fqfRDRDtGGfVsGsVtftccGsY",(0xc8),6))),((Ap2[7]("WY",(0x76),6))));
if JTH then
HakiDealerStatusParagraph:SetDesc(((Ap2[7]("zYXYDDtszGAGeD",(0x75),6)) .. (Ap2[7]("fAXsqsDzzGAbeR",(0x75),6)) .. (Ap2[7]("qXfbAtYAGDzzAs",(0x75),6)) .. (Ap2[7]("zsztGzYA",(0x75),6))));
else
HakiDealerStatusParagraph:SetDesc(((Ap2[7]("WeVRWeXVbeWqRX",(0x9e),1)) .. (Ap2[7]("WbqDWzbGRcRAqf",(0x9e),1)) .. (Ap2[7]("bAbAVqcscRzGcR",(0x9e),1)) .. (Ap2[7]("zqRXRqWYbecWce",(0x9e),1))));
end
end);
end
end);
local jjs=game:GetService(((Ap2[7]("XAXcAVAXYzYWDq",(0x5a),2))))
if(((1304*708+6)%85)>=0x55)then end
local qgPE=game:GetService(((Ap2[7]("qcqcecstAtXcDRscqtzR",(0x20),3))))
local SL12R=game:GetService(((Ap2[7]("bWVzVtzV",(0xa6),2)) .. (Ap2[7]("btVDVVXc",(0xa6),2)) .. (Ap2[7]("bWVzztVq",(0xa6),2)) .. (Ap2[7]("VtqAqYVb",(0xa6),2))))
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xac78) end
local _W4KMK=jjs.LocalPlayer
local OAv=Instance.new(((Ap2[7]("sbssRAeWtGGV",(0xc6),3))))
if(((1304*3205+4)%67)>=0x43)then end
OAv.Name=((Ap2[7]("AsAzYDDb",(0x64),2)) .. (Ap2[7]("AsAzYDYt",(0x64),2)) .. (Ap2[7]("AXDXYqYX",(0x64),2)) .. (Ap2[7]("XVYAYcYt",(0x64),2)))
OAv.Parent=game.CoreGui
local function Nt4p(_fo7)
if(((2015*2514+6)%96)==0x20)then end
local ree=Instance.new(((Ap2[7]("tqtWcfcqRRRzWsbYRR",(0x95),6))))
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x1a41) end
ree.Name=_fo7.Name
if(((2308*4031+4)%12)==0x7)then end
ree.FillColor=Color3.fromRGB(((255+0x53)-0x53),(0x7*0x24+0x3),(0x5*0x33+0x0))
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x9853) end
ree.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
ree.FillTransparency=(0.7*1.0)
ree.OutlineColor=Color3.fromRGB((0xff0-0xef1),(0x2b4-0x1b5),(0x12*0xe+0x3))
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x7c87) end
ree.Parent=OAv
if _fo7.Character then
ree.Adornee=_fo7.Character
end
if Ap2[6](Ap2[10][2])~=273819350 then error(0x9ce3) end
_fo7.CharacterAdded:Connect(function(_R7Rj4)
ree.Adornee=_R7Rj4
end)
end
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x64af) end
Nt4p(_W4KMK)
SL12R.WindowFocused:Connect(function()
qgPE:Set3dRenderingEnabled((((0x1+0x0)==0x1)))
end)
if(((3145*3286+3)%38)>=0x26)then end
SL12R.WindowFocusReleased:Connect(function()
qgPE:Set3dRenderingEnabled((((0x1-0x1)==0x2)))
end)
local jjs=game:GetService(((Ap2[7]("tRRARAbRbfqWzz",(0x18),1))))
local PKo=game:GetService(((Ap2[7]("cDRzqeYXfcRfzcRDfVAeRb",(0xd7),3))))
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x2d12) end
local AYKWa=game:GetService(((Ap2[7]("XcAYAfXVAtYbDGYWfDfqDDGeGeeDsb",(0x28),2))))
local UvG=jjs.LocalPlayer
if Ap2[6](Ap2[10][5])~=1310814862 then error(0xdec3) end
local guBfQ=game:GetService(((Ap2[7]("AWDbRAee",(0xbc),3)) .. (Ap2[7]("ctXVcARG",(0xbc),3)) .. (Ap2[7]("ftzVAAXD",(0xbc),3)) .. (Ap2[7]("etqbVAse",(0xbc),3)) .. (Ap2[7]("cVWAVG",(0xbc),3)))):GetClientId()
local SKGpC=identifyexecutor()
local g6o=game.PlaceId
local vSEGh=game.JobId
_G.FastAttack=(((2-1)==0x1))
if(((153*777+5)%23)==0x7)then end
if _G.FastAttack then
local _ENV=(getgenv or getrenv or getfenv)()
if(((193*2968+1)%74)==0x5)then end
local function _hEG70(z8U,dA5)
if(((3163*1518+5)%16)==0xa)then end
local _GqRsJ,_W3avX=pcall(function()
return z8U:WaitForChild(dA5)
end)
if not _GqRsJ or not _W3avX then
warn(((Ap2[7]("DzfbXqAGAbYfYRfAfc",(0x51),2)))..dA5)
end
if Ap2[6](Ap2[10][6])~=2882683588 then error(0x611d) end
return _W3avX
end
local function jUHz(zOw,...)
local P7L=zOw
for iAKQ,HIC4i in{...}do
P7L=P7L:FindFirstChild(HIC4i)or _hEG70(P7L,HIC4i)
if not P7L then
break
end
end
return P7L
end
local _NZh=game:GetService(((Ap2[7]("DRsXeDeseG",(0x70),5)) .. (Ap2[7]("sVsGGzsVeX",(0x70),5)) .. (Ap2[7]("eceVGWsYsq",(0x70),5)) .. (Ap2[7]("sVsqsfeA",(0x70),5))))
if(((3366*4012+6)%31)==0xd)then end
local CKwQ=game:GetService(((Ap2[7]("sXDcsGeXcR",(0xbf),1)) .. (Ap2[7]("GXGYsXefcA",(0xbf),1)) .. (Ap2[7]("eXDfeWsRce",(0xbf),1)) .. (Ap2[7]("GXDf",(0xbf),1))))
if Ap2[6](Ap2[10][1])~=4266930314 then error(0xc005) end
local _ooY=game:GetService(((Ap2[7]("eAGfDVGe",(0xaf),4)) .. (Ap2[7]("DRGGGbDq",(0xaf),4)) .. (Ap2[7]("DqGDeRDq",(0xaf),4)) .. (Ap2[7]("DDDeGbGW",(0xaf),4)) .. (Ap2[7]("Dq",(0xaf),4))))
local kUc6D=game:GetService(((Ap2[7]("fDfWDReXeGeAGttYtctzcccsRsRcRA",(0xaa),6))))
if(((2796*1106+5)%59)>=0x3b)then end
local _S01L=game:GetService(((Ap2[7]("RbtqcRWRRVRGReWtbfbe",(0xfa),4))))
if Ap2[6](Ap2[10][2])~=273819350 then error(0xa9b7) end
local tF6vd=game:GetService(((Ap2[7]("bzVqRbebqRfWzW",(0x1),3))))
if(((3669*2643+1)%92)>=0x5c)then end
local c1DMd=tF6vd.LocalPlayer
if not c1DMd then
warn(((Ap2[7]("YsRsRYzVWsszezbGYXqXqXRAcczWAz",(0x8e),2)) .. (Ap2[7]("RXRbzeWDtssXGAtcsRqXqXfGqfWqWX",(0x8e),2)) .. (Ap2[7]("VRseGWfbbYXWbzcDtGeeqWfGzfbYRD",(0x8e),2))))
return
end
local hwp=_hEG70(_ooY,((Ap2[7]("VDbzqsqWzYzfqc",(0x60),6))))
if(((1448*3642+6)%64)==0xd)then end
if not hwp then
return
end
local _p8nTm=_hEG70(hwp,((Ap2[7]("YescGRWVszGAcfzGAD",(0x8e),3))))
local _EzTtH=_hEG70(hwp,((Ap2[7]("DecsteWfcscW",(0xed),1))))
if Ap2[6](Ap2[10][3])~=3779016911 then error(0xc1fe) end
local _mgDM=_hEG70(hwp,((Ap2[7]("DfsDsVtteG",(0xd5),6))))
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x7640) end
local _BAp2=_hEG70(workspace,((Ap2[7]("bRRRWYRcRVVcWbbbVXbqbb",(0x9),4))))
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x236e) end
local yhT=_hEG70(workspace,((Ap2[7]("ztXGzYzDzzXbYeXtAeAVYXYX",(0x53),4))))
local _exw8=_hEG70(workspace,((Ap2[7]("VWqfzsqzXsAXXeAqAqDR",(0x6b),2))))
local vaX=_hEG70(workspace,((Ap2[7]("DVeYeGetsssGRG",(0xe),2))))
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xca71) end
local _J4G=_hEG70(workspace,((Ap2[7]("DeDXfG",(0xf),6))))
local YYlQ5=_hEG70(yhT,((Ap2[7]("DztWAGDADWsDRAzVsezfGq",(0xf5),3))))
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x67cf) end
local PVXk=_hEG70(yhT,((Ap2[7]("tDscsVqAYDGcXVVAVs",(0xec),3))))
local Roh=_S01L.RenderStepped
if Ap2[6](Ap2[10][2])~=273819350 then error(0xe42e) end
local Oueij=_S01L.Heartbeat
local _sJC=_S01L.Stepped
local _WLP7p=_hEG70(_ooY,((Ap2[7]("qeqAzAXfzWXzze",(0x4e),6))))
local _vHL=_hEG70(_WLP7p,((Ap2[7]("tReGsV",(0x66),3))))
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x13f8) end
local MoN=sethiddenproperty or function(...)
return...
end
local xwOi=setupvalue or(debug and debug.setupvalue)
if Ap2[6](Ap2[10][4])~=3948438889 then error(0xaecf) end
local _ErPsF=getupvalue or(debug and debug.getupvalue)
local x5sr={
AutoClick=((not(0x1==0x0))),
ClickDelay=((0+0x28d)-0x28d)
}
local _idlG={}
if Ap2[6](Ap2[10][5])~=1310814862 then error(0x3e5a) end
_idlG.FastAttack=(function()
if _ENV.rz_FastAttack then
return _ENV.rz_FastAttack
end
local _TQc1d={
Distance=(0x5*0x14+0x0),
attackMobs=((not(0x1==0x0))),
attackPlayers=((1<2)),
Equipped=nil
}
local FeNE=_hEG70(_vHL,((Ap2[7]("YeftGffGYsYR",(0x74),4)) .. (Ap2[7]("XzXRXqYYARGX",(0x74),4)) .. (Ap2[7]("XDXcYAYDYA",(0x74),4))))
local _nU6=_hEG70(_vHL,((Ap2[7]("qbqRVYXGXAAcYAYXYsYqYDXRYcfz",(0xa),6))))
local function _Yv5(km4)
return km4 and km4:FindFirstChild(((Ap2[7]("VqWebfVDbbVXVWqG",(0x22),4))))and km4.Humanoid.Health>(0x1aa-0x1aa)
end
local function JYj(pts,K5Eq)
local XQxea=nil
for _IhGB,NJGQ in K5Eq:GetChildren()do
local vB8=NJGQ:FindFirstChild(((Ap2[7]("DADsGDDX",(0xff),6))))
if vB8 and _Yv5(NJGQ)and c1DMd:DistanceFromCharacter(vB8.Position)<_TQc1d.Distance then
if NJGQ~=c1DMd.Character then
table.insert(pts,{NJGQ,vB8})
XQxea=vB8
end
end
end
return XQxea
end
function _TQc1d:Attack(oar,ryD)
if not oar or#ryD==(0x1c7-0x1c7)then
return
end
FeNE:FireServer(x5sr.ClickDelay or(0xd7-0xd7))
_nU6:FireServer(oar,ryD)
end
function _TQc1d:AttackNearest()
local Hkn={}
local nXr=JYj(Hkn,vaX)
local sxWg=JYj(Hkn,_exw8)
local lrmc=c1DMd.Character
if not lrmc then
return
end
local LKs=lrmc:FindFirstChildOfClass(((Ap2[7]("RRRqWGVs",(0xcd),2))))
if LKs and LKs:FindFirstChild(((Ap2[7]("DbDDGXGcettYsXsztXtDWDtRczRsbs",(0xe5),2))))then
for _QVlXS,_hgc in ipairs(Hkn)do
local EKLew=_hgc[(0x311-0x310)]
local xgH=(EKLew.HumanoidRootPart.Position-lrmc:GetPivot().Position).Unit
pcall(function()
LKs.LeftClickRemote:FireServer(xgH,(0x50-0x4f))
end)
end
elseif#Hkn>(0x1ac-0x1ac)then
self:Attack(nXr or sxWg,Hkn)
else
task.wait((0x2ed-0x2ed))
end
end
function _TQc1d:BladeHits()
local _LZYU=_Yv5(c1DMd.Character)and c1DMd.Character:FindFirstChildOfClass(((Ap2[7]("ARYeYzAV",(0x2e),6))))
if _LZYU and _LZYU.ToolTip~=((Ap2[7]("XeDADc",(0xb1),1)))then
self:AttackNearest()
else
task.wait((0x0-0x0))
end
end
task.spawn(function()
while task.wait(x5sr.ClickDelay)do
if x5sr.AutoClick then
_TQc1d:BladeHits()
end
end
end)
_ENV.rz_FastAttack=_TQc1d
return _TQc1d
end)()
end
if(((3877*2876+3)%33)==0xd)then end
local _lq2h,_sJH
for _OW1,_Q8R in next,({game.ReplicatedStorage.Util,game.ReplicatedStorage.Common,game.ReplicatedStorage.Remotes,
game.ReplicatedStorage.Assets,game.ReplicatedStorage.FX})do
for _eoo,RcyM in next,_Q8R:GetChildren()do
if RcyM:IsA(((Ap2[7]("tXRXVGbDqRzDbAXAXzffYD",(0x20),1))))and RcyM:GetAttribute(((Ap2[7]("sVcz",(0x10),2))))then
_lq2h,_sJH=RcyM,RcyM:GetAttribute(((Ap2[7]("qzVV",(0x63),6))))
end
end
_Q8R.ChildAdded:Connect(function(PCzHU)
if PCzHU:IsA(((Ap2[7]("ttcGRGcWVfWRWYWqbsVezX",(0xb6),2))))and PCzHU:GetAttribute(((Ap2[7]("Asfb",(0x57),3))))then
_lq2h,_sJH=PCzHU,PCzHU:GetAttribute(((Ap2[7]("zcqs",(0x59),6))))
end
end)
end
if Ap2[6](Ap2[10][6])~=2882683588 then error(0xbc56) end
task.spawn(function()
while task.wait((0.05+0x0))do
local cAb=game.Players.LocalPlayer.Character
local iDuO=cAb and cAb:FindFirstChild(((Ap2[7]("AGqVzRXW",(0x59),4)) .. (Ap2[7]("qzzfzqXt",(0x59),4)) .. (Ap2[7]("XWzfztzt",(0x59),4)) .. (Ap2[7]("XVXAzGzt",(0x59),4))))
local XGaDb={}
for _u0f,_d0Vi in ipairs({workspace.Enemies,workspace.Characters})do
for xvnLe,_QEKE in ipairs(_d0Vi and _d0Vi:GetChildren()or{})do
local vCL=_QEKE:FindFirstChild(((Ap2[7]("VXqXzzqq",(0xb2),5)) .. (Ap2[7]("zezRzWqW",(0xb2),5)) .. (Ap2[7]("bRzRzVzW",(0xb2),5)) .. (Ap2[7]("btzDqXzW",(0xb2),5))))
local fZ8w=_QEKE:FindFirstChild(((Ap2[7]("VXRtWGbeWqbYbVVs",(0x14),4))))
if _QEKE~=cAb and vCL and fZ8w and fZ8w.Health>(0xa-0xa)and(vCL.Position-iDuO.Position).Magnitude<=(0x23*0x1+0x19)then
for dgF1D,OaH in ipairs(_QEKE:GetChildren())do
if OaH:IsA(((Ap2[7]("cXAWWsXffVqsYfWq",(0x65),3))))and(vCL.Position-iDuO.Position).Magnitude<=(0x690-0x654)then
XGaDb[#XGaDb+(0x2-0x1)]={_QEKE,OaH}
end
end
end
end
end
local _ecG=cAb:FindFirstChildOfClass(((Ap2[7]("eVDfsXsq",(0xb9),1))))
if#XGaDb>(0x2eb-0x2eb)and _ecG and
(_ecG:GetAttribute(((Ap2[7]("bYWcbYWtWqbDqfbfVAqA",(0x15),4))))==((Ap2[7]("GAeReqcXtV",(0xd6),1)))or _ecG:GetAttribute(((Ap2[7]("eXGseXGeGbeYtAeAezsz",(0xb3),4))))==((Ap2[7]("ezGtDVeseb",(0xb6),1))))then
pcall(function()
require(game.ReplicatedStorage.Modules.Net):RemoteEvent(((Ap2[7]("VsqcAAqqXYzRXYAfAbYGfz",(0x67),2))),((not(0x1==0x0))))
game.ReplicatedStorage.Modules.Net[((Ap2[7]("XeAtffAG",(0x54),4)) .. (Ap2[7]("zfzezczD",(0x54),4)) .. (Ap2[7]("qDztzXYe",(0x54),4)) .. (Ap2[7]("qDqcXAXD",(0x54),4)) .. (Ap2[7]("qV",(0x54),4)))]:FireServer()
local _W2F=XGaDb[((1+0x168)-0x168)][(0x302-0x301)]:FindFirstChild(((Ap2[7]("eqsDtAeV",(0xd2),6))))
if not _W2F then
return
end
game.ReplicatedStorage.Modules.Net[((Ap2[7]("esscRAsqcYtRcYRfRbWGbzzcqRqD",(0xc2),2)))]:FireServer(_W2F,XGaDb,{},tostring(
game.Players.LocalPlayer.UserId):sub((0x2*0x1+0x0),(0x2*0x2+0x0))..tostring(coroutine.running()):sub((0x4*0x2+0x3),(0x5*0x3+0x0)))
cloneref(_lq2h):FireServer(string.gsub(((Ap2[7]("DtGYfWDfeWebeAsesecRtqWAczts",(0xf1),5))),((Ap2[7]("WG",(0xdf),4))),function(_jwO)
return string.char(
bit32.bxor(string.byte(_jwO),math.floor(workspace:GetServerTimeNow()/(0x50-0x46)%(0x7*0x1+0x3))+(0x367-0x366)))
end),bit32.bxor(_sJH+(0xde022-0x100),game.ReplicatedStorage.Modules.Net.seed:InvokeServer()*(0x2*0x1+0x0)),_W2F,
XGaDb)
end)
end
end
end)
local K8N=game:GetService(((Ap2[7]("YeYYfcYDDDDYGzeseqeqeD",(0xe9),6))))
if Ap2[6](Ap2[10][1])~=4266930314 then error(0x984f) end
local jjs=game:GetService(((Ap2[7]("tstzRfceWGWAVD",(0xd4),2))))
local qgPE=game:GetService(((Ap2[7]("WYWcbtVqqfVzVezRXRzX",(0x59),6))))
local yb7F=jjs.LocalPlayer
if(((3253*3178+5)%57)>=0x39)then end
if not yb7F then
warn(((Ap2[7]("zRbRbfAebzVAfXXWqWDqXDYWesYRYRtY",(0x5b),6)) .. (Ap2[7]("WAXDbAWDYAbfXsDfAfADGDYAXzsADfft",(0x5b),6)) .. (Ap2[7]("RAWzXzbXztYRqVXADfXYzXGVXsfRstDt",(0x5b),6))))
return
end
local iJ2bI=(0x12-0x11)
local _pwuL=Vector2.new((0x372-0x371),(0x2fa-0x2f9))
if(((2098*534+1)%70)>=0x46)then end
local function TGH()
local pdT3=workspace.CurrentCamera
if not pdT3 then
warn(((Ap2[7]("eecfbYsGVeVstfVsVfcAqYbR",(0x47),4)) .. (Ap2[7]("eGWDcWsGWXRWtAWVVYtcbAze",(0x47),4)) .. (Ap2[7]("efccRYsYRXVVtfVYbscYVAqA",(0x47),4)) .. (Ap2[7]("eGRtWDsDVDbGtfVWqecDbXqe",(0x47),4))))
return
end
if Ap2[6](Ap2[10][2])~=273819350 then error(0x3deb) end
K8N:Button2Down(_pwuL,pdT3.CFrame)
task.wait(iJ2bI)
K8N:Button2Up(_pwuL,pdT3.CFrame)
print(((Ap2[7]("YRsVfRYVcRsGeXWfGteWbqRfcYqbes",(0xeb),6)) .. (Ap2[7]("ftAqttfRDARXeRsDWqcAczVeAReXWt",(0xeb),6)) .. (Ap2[7]("DVAttcfGeqRReXtRWRebsWVsRYtVzA",(0xeb),6)) .. (Ap2[7]("YtDGtGDVfRRXsqecWbeAsDVststtzA",(0xeb),6))))
end
local IJNuA=yb7F.Idled:Connect(function()
local jssQ,_wsN=pcall(TGH)
if not jssQ then
warn(((Ap2[7]("AzVqWYRzzetzsDXzDXsG",(0xae),1)) .. (Ap2[7]("RbWfWXzWtbRzRWbcfRes",(0xae),1)) .. (Ap2[7]("qGVARAtYzecXsWXVeAGf",(0xae),1)) .. (Ap2[7]("RAcfcWzGRDReAcGGDe",(0xae),1))),_wsN)
end
end)
if(((704*253+3)%54)>=0x36)then end
local function gNJHu()
if(((392*1809+6)%73)==0x23)then end
if IJNuA then
IJNuA:Disconnect()
if Ap2[6](Ap2[10][3])~=3779016911 then error(0x6d21) end
print(((Ap2[7]("bGtYVGzYcGbRqzRbAsADbAzbAVVfet",(0x35),2)) .. (Ap2[7]("zGXDYezebAczVqzbWfqqzXbccGGzAs",(0x35),2)) .. (Ap2[7]("bfqAcXVzbGRfVbVqWbAbzDVAGtGq",(0x35),2))))
end
end
if Ap2[6](Ap2[10][4])~=3948438889 then error(0x2af6) end
yb7F.AncestryChanged:Connect(function(m8gVy,_r45NP)
if not _r45NP then
gNJHu()
end
end)
print(((Ap2[7]("tzefWAVetYWzqGcsVAVfRbstDYzRAAbqYAfqqAAefWztefeXXVDtecAzWD",(0xe9),2)) .. (Ap2[7]("WtRWsWbfqecXbYqsRDXzXbWcXDXXbqXcYRqXYtDVzcfWeGXWsDGAYftf",(0xe9),2))))
