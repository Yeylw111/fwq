--[[ This file is protected by ylw ]]
local _s3J={}
_s3J[1],_s3J[2],_s3J[3]=string.byte,string.char,table.concat
_s3J[4]=(function()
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
_s3J[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_s3J[1](s,i))%0x100000000 end
return h%0x100000000
end
_s3J[5]={}
do local t="sGDqztfeXAcVWRbY" for i=1,#t do _s3J[5][_s3J[1](t,i)]=i-1 end end
_s3J[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_s3J[2](_s3J[4](_s3J[5][_s3J[1](s,i*2-1)]*16+_s3J[5][_s3J[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_s3J[2]((_s3J[5][_s3J[1](s,i*2-1)]*16+_s3J[5][_s3J[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_s3J[4](_s3J[5][_s3J[1](s,i*2-1)]*16+_s3J[5][_s3J[1](s,i*2)],(k*j)%256) o[j]=_s3J[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_s3J[2]((_s3J[5][_s3J[1](s,i*2-1)]*16+_s3J[5][_s3J[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_s3J[2](_s3J[4](_s3J[5][_s3J[1](s,i*2-1)]*16+_s3J[5][_s3J[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_s3J[5][_s3J[1](s,i*2-1)]*16+_s3J[5][_s3J[1](s,i*2)] o[j]=_s3J[2]((255-((e-(k+j*9)%256))%256)) end
end
return _s3J[3](o)
end
_s3J[8]={((_s3J[7]("RGWXWVVDVfYDbzbGcqVtcsYzVcXAAeXbAWXbAcXGAsXcAXAGfYesfDfzeAqbeseAezqqzf",(0x5b),5)) .. (_s3J[7]("RWWtRqVtYzYAYcbGYWYVctVYVVAqWWXbXWXRXVXGRcAtAcAefYDVfcfVfzebqRfDfGfX",(0x5b),5))),((_s3J[7]("DcGeReGfGDsebe",(0x94),2))),((_s3J[7]("sVVecGGW",(0x4b),3))),((_s3J[7]("qczWbbzDqsqf",(0x23),4))),((_s3J[7]("sVDYDzqfeqsYqW",(0xa2),5))),((_s3J[7]("GWzWYYsqYVbtGYWbRVWGYVVDVecfAWWbWqVcVGfDfzzbtAtWeRqfDVDbtcGRsGstYsYDbVGcGGYRVVVtcXAYcD",(0x2),6)) .. (_s3J[7]("GzszYAqDGbGWGDseYYYDbXbqRYRsWzVRVcXqetfYtXtDzeqtqzqfqDDqGXGtssYVDWbzbsRYWcYYVDVXVDct",(0x2),6))),((_s3J[7]("YcbcYDsf",(0x42),6))),((_s3J[7]("WfVeccAbAqcVcWAe",(0xe4),6))),((_s3J[7]("fbecAfRqWYDAbfGqGbzX",(0x6c),3))),((_s3J[7]("XXcAczAzXXXXXfAeAVXW",(0xed),5))),((_s3J[7]("fDXeXVeftqeAfqfGfGtXtWtR",(0xdb),4))),((_s3J[7]("fsfqAqzzqXqqzq",(0x87),6))),((_s3J[7]("GsYDDzefYG",(0x9f),3)) .. (_s3J[7]("ztsfAefsVt",(0x9f),3)) .. (_s3J[7]("AsYeVqttet",(0x9f),3)) .. (_s3J[7]("zeRfbG",(0x9f),3))),((_s3J[7]("GADqsVGtYRseRR",(0xb3),2))),((_s3J[7]("ReWtzXGzGzWfRf",(0x52),5))),((_s3J[7]("qcqGGDsAssYeGG",(0x2c),6))),((_s3J[7]("AYeDzqAsDYDbXDDbzXefGYqeVXAA",(0x41),4))),((_s3J[7]("VWefeeVsfGfDXezW",(0x20),2))),((_s3J[7]("XeXqeWeqfstcqb",(0x14),2))),((_s3J[7]("qRqYVfYDYbDWqs",(0xa5),5))),((_s3J[7]("ezRYzXYqRW",(0xea),3))),((_s3J[7]("DtDAVWbfYbcD",(0x81),6)) .. (_s3J[7]("sqDXVYGVRfcz",(0x81),6)) .. (_s3J[7]("GqGbVYszbXcD",(0x81),6))),((_s3J[7]("WeRARDWbRtcYVYVVVqVW",(0x86),4))),((_s3J[7]("ARVtXbAbeezqetzqtGqs",(0xc2),1))),((_s3J[7]("XseRfVtG",(0xf8),2)) .. (_s3J[7]("XXfbfAfX",(0xf8),2)) .. (_s3J[7]("XXfsfcfz",(0xf8),2)) .. (_s3J[7]("eVfbeXfb",(0xf8),2)) .. (_s3J[7]("fz",(0xf8),2))),((_s3J[7]("YtbtqfYXReDGRRVXsWWccsYc",(0xb),2))),((_s3J[7]("sGAVVAbYXYcXbsXqXeRzfbXYWttYXs",(0xe2),4))),((_s3J[7]("WzbDbXYqYXYzYfbz",(0xc2),5))),((_s3J[7]("Vfcc",(0xa5),6))),((_s3J[7]("WecDARcYWcbb",(0x15),1))),((_s3J[7]("tbsAsWzfbDGGqGWbWAGR",(0x30),2)) .. (_s3J[7]("tcbYDsztXDssRqDRbVVb",(0x30),2)) .. (_s3J[7]("YAteGDYsqYscRVDcbXbY",(0x30),2)) .. (_s3J[7]("GeGVzbbGGDqeYzRADtYz",(0x30),2)) .. (_s3J[7]("AYYssbzXRVsqqGRYYcGV",(0x30),2))),((_s3J[7]("XcVbXfAqAffXeXtW",(0xbc),1))),((_s3J[7]("GWttXbWe",(0xc7),3))),((_s3J[7]("zeqtGYtRqGGfDezYzbDYeWtb",(0x56),5))),((_s3J[7]("cGzGqcAzDbzYXtGYzs",(0x40),4))),((_s3J[7]("YtGtsRsfsAYVsqse",(0x49),4))),((_s3J[7]("bRYsYqYf",(0xf5),5)))}
do
local ok3,b=pcall(function() return _s3J[1]("A",1)==65 and _s3J[2](66)=="B" and _s3J[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xf0e9) end
end
_s3J[10]={"3817b2b5908c08006a48ae863","70d12c1cdd692","9acae81caddc","38bc6998faec3dd7","403ccebdd4928","78f186e324644c7a51cadb"}
if _s3J[6](_s3J[10][1])~=636715142 or _s3J[6](_s3J[10][2])~=888412406 or _s3J[6](_s3J[10][3])~=1513251241 or _s3J[6](_s3J[10][4])~=1615863085 or _s3J[6](_s3J[10][5])~=1788980095 or _s3J[6](_s3J[10][6])~=3616146357 then error(0xe01f) end
_s3J[11]=loadstring or load
local Q2BAd=(_s3J[11])(game:HttpGet((_s3J[8][1])))()
if _s3J[6](_s3J[10][1])~=636715142 then error(0xba9a) end
local _ewR=Q2BAd:CreateWindow({
Title=(_s3J[8][2]),
Icon=(_s3J[8][3]),
Author=(_s3J[8][4]),
Folder=(_s3J[8][5]),
Background=(_s3J[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x409-0x1c5),((460+0x2b)-0x2b)),
Transparency=(0.0+0x0),
Theme=(_s3J[8][7]),
SideBarWidth=(0x4b0-0x3e8),
ScrollBarEnabled=((0x0==0x0)),
})
local feNu=_ewR.UIElements.Main
if feNu then
local qmsMP=Instance.new((_s3J[8][8]))
qmsMP.Name=(_s3J[8][9])
qmsMP.Thickness=(1.5+0x1-0x1)
if _s3J[6](_s3J[10][2])~=888412406 then error(0x1d9d) end
qmsMP.Color=Color3.fromRGB((0x16*0x2+0x10),(0x2a9-0x213),(0x78*0x2+0xf))
if(((3060*839+5)%93)==0x22)then end
qmsMP.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _s3J[6](_s3J[10][3])~=1513251241 then error(0x1bad) end
local _YEfWW=Instance.new((_s3J[8][10]))
_YEfWW.Name=(_s3J[8][11])
if(((3981*530+5)%90)>=0x5a)then end
_YEfWW.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x317-0x317),Color3.fromRGB(((200+0x30c)-0x30c),(0x34*0x2+0x83),(0xff0-0xef1))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB(((120+0x31f)-0x31f),(0x23*0x5+0xf),((255+0x11b)-0x11b))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x19*0x1+0xf),(0xd*0x2+0x68),(0x1c*0x9+0x3))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x78-0x64),(0x1fb-0x1b5),(0x190-0xc8))),
ColorSequenceKeypoint.new((0xeb-0xea),Color3.fromRGB((0x14e-0x146),(0x27a-0x266),(0x13*0x2+0x16)))
})
_YEfWW.Enabled=((1<2))
_YEfWW.Offset=Vector2.new(((0+0x2cd)-0x2cd),(0x17a-0x17a))
if _s3J[6](_s3J[10][4])~=1615863085 then error(0xd965) end
qmsMP.Parent=feNu
if(((2622*1306+6)%18)==0xd)then end
_YEfWW.Parent=qmsMP
if(((3421*196+6)%48)==0x1b)then end
task.spawn(function()
local Jxyf=(0x12*0x2+0x4)
while feNu and feNu.Parent do
task.wait((0.01*1.0))
_YEfWW.Rotation=(_YEfWW.Rotation+Jxyf*(0.1+0x0))%(0x3ab-0x243)
end
end)
end
_ewR:EditOpenButton({
Title=(_s3J[8][12]),
Icon="",
CornerRadius=UDim.new((0x6e-0x6e),(0x4*0x2+0x8)),
StrokeThickness=(0x1bf-0x1bd),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xb5-0xb5),Color3.fromRGB((0x1f7-0x12f),((235+0x1bf)-0x1bf),((255+0x37c)-0x37c))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x22*0x2+0x16),(0x54*0x2+0x2),(0x4e*0x2+0x63))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x5*0x2+0x14),(0x604-0x596),(0x28*0x6+0xf))),
ColorSequenceKeypoint.new((0x224-0x223),Color3.fromRGB((0x2*0x2+0x6),(0xf*0x2+0x0),(0x280-0x230)))
}),
Draggable=((1<2)),
})
_ewR:Tag({
Title=(_s3J[8][13]),
Color=Color3.fromHex((_s3J[8][14]))
})
_ewR:Tag({
Title=(_s3J[8][15]),
Color=Color3.fromHex((_s3J[8][16]))
})
_ewR:Tag({
Title=(_s3J[8][17])..os.date((_s3J[8][18])),
Color=Color3.fromHex((_s3J[8][19]))
})
if _s3J[6](_s3J[10][5])~=1788980095 then error(0x629b) end
local DLgX=_ewR:Tab({
Title=(_s3J[8][20]),
Icon=(_s3J[8][21]),
})
if(((2524*2868+1)%74)==0x31)then end
DLgX:Keybind({
Title=(_s3J[8][22]),
Desc=(_s3J[8][23]),
Value=(_s3J[8][24]),
Callback=function(_nea)
_ewR:Toggle()
end,
})
local NJT2=game:GetService((_s3J[8][25]))
local _bkI=NJT2.Packets.Packet.RemoteEvent
local H12=((not(0x0==0x0)))
DLgX:Toggle({
Title=(_s3J[8][26]),
Desc=(_s3J[8][27]),
Type=(_s3J[8][28]),
Default=(((1+1)==0x1)),
Callback=function(_s2Y)
H12=_s2Y
if _s2Y then
task.spawn(function()
while H12 do
_bkI:FireServer(buffer.fromstring((_s3J[8][29])))
task.wait((0.0001+0x1-0x1))
end
end)
end
end
})
local PWT=((2<1))
DLgX:Toggle({
Title=(_s3J[8][30]),
Desc=(_s3J[8][31]),
Type=(_s3J[8][32]),
Default=((not(0x0==0x0))),
Callback=function(S3a)
PWT=S3a
if S3a then
task.spawn(function()
while PWT do
_bkI:FireServer(buffer.fromstring((_s3J[8][33])))
task.wait((1e-15*1.0))
end
end)
end
end
})
local b1G=((2<1))
if _s3J[6](_s3J[10][6])~=3616146357 then error(0x31dc) end
DLgX:Toggle({
Title=(_s3J[8][34]),
Desc=(_s3J[8][35]),
Type=(_s3J[8][36]),
Default=(((0x1-0x1)==0x2)),
Callback=function(kIq)
b1G=kIq
if kIq then
task.spawn(function()
while b1G do
_bkI:FireServer(buffer.fromstring((_s3J[8][37])))
task.wait((0.5+0x1-0x1))
end
end)
end
end
})
