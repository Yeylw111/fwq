--[[ This file is protected by ylw ]]
local QcG={}
QcG[1],QcG[2],QcG[3]=string.byte,string.char,table.concat
QcG[4]=(function()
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
QcG[6]=function(s)
local h=0
for i=1,#s do h=(h*131+QcG[1](s,i))%0x100000000 end
return h%0x100000000
end
QcG[5]={}
do local t="AsGWcYDzVfbtqXRe" for i=1,#t do QcG[5][QcG[1](t,i)]=i-1 end end
QcG[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=QcG[2](QcG[4](QcG[5][QcG[1](s,i*2-1)]*16+QcG[5][QcG[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=QcG[2]((QcG[5][QcG[1](s,i*2-1)]*16+QcG[5][QcG[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=QcG[4](QcG[5][QcG[1](s,i*2-1)]*16+QcG[5][QcG[1](s,i*2)],(k*j)%256) o[j]=QcG[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=QcG[2]((QcG[5][QcG[1](s,i*2-1)]*16+QcG[5][QcG[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=QcG[2](QcG[4](QcG[5][QcG[1](s,i*2-1)]*16+QcG[5][QcG[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=QcG[5][QcG[1](s,i*2-1)]*16+QcG[5][QcG[1](s,i*2)] o[j]=QcG[2]((255-((e-(k+j*9)%256))%256)) end
end
return QcG[3](o)
end
QcG[8]={((QcG[7]("YGYfYcctcfAteteDWcsRGeRssYsGsVAzAeezAYeRRteWXeRDRARsqXXsXGVztztRtzzcff",(0x11),4)) .. (QcG[7]("ceYRcqYGAzAGeXeDReRqGbsVscsqXWAzeeeDeceRtYRRXXRARAfqXYqcqzqzVGqWqGtf",(0x11),4))),((QcG[7]("VWtztqtRetVzVc",(0xe6),5))),((QcG[7]("AfAXeDRt",(0x58),6))),((QcG[7]("qAXDfqtAtbfc",(0x95),1))),((QcG[7]("XXttXWsGVsRqff",(0x5d),3))),((QcG[7]("teqDqstVtDzVDVDWfDfWffVVfAzVWeDezDDeGqYsYVDzYYYtsAAtADeeWY",(0xa4),4)) .. (QcG[7]("qAtWtqzztYfetADWbsVeVtfWcbzRzDDXDtzYGqDYYcYzYzsWcVczWDWzWA",(0xa4),4)) .. (QcG[7]("tDtDtqtetsbbbVfYfWVfYDYzYccqcscscAWbWsGXGDGAGGsGcecVWq",(0xa4),4))),((QcG[7]("YfcfYsDY",(0xa1),6))),((QcG[7]("cYcccsWXWVsAeeAc",(0xa8),2))),((QcG[7]("eebqtDbWfbtVtXtXtRtX",(0xdd),5))),((QcG[7]("sYAVeVeYRfXeRftztGtz",(0x5b),2))),((QcG[7]("YWzVzqDzccDbYcYGYGcfcXcR",(0xea),4))),((QcG[7]("DczVzzDeGcYVYe",(0xe3),4))),((QcG[7]("eqttetAXbG",(0x80),6)) .. (QcG[7]("qzeqeDbqRD",(0x80),6)) .. (QcG[7]("ecRttcXtXb",(0x80),6)) .. (QcG[7]("esAWbs",(0x80),6))),((QcG[7]("tARDfVeqeGfGXc",(0x86),1))),((QcG[7]("XsteAtbAfDeVtGVDRWbffsqb",(0xde),2))),((QcG[7]("cWDsYqYzYGWzWG",(0xdb),4))),((QcG[7]("RftqVXXbzfzVqqzVfGqADfVsAGRW",(0xf7),4))),((QcG[7]("WtDbWfGqDeGbsXYz",(0xe5),4))),((QcG[7]("XcWcVczcqWbWbG",(0x90),3))),((QcG[7]("YqsfAfGtcADGGGcRYGWWcWcY",(0x5b),5))),((QcG[7]("YVYfYccD",(0xd7),2))),((QcG[7]("sfstzssbAqYtGDeDcf",(0x5a),2)) .. (QcG[7]("cWszzcWbGGYteVAccz",(0x5a),2))),((QcG[7]("bqfbfAfXVVft",(0x76),5))),((QcG[7]("cVYAeYcqWAXXWbGVqGseXbbVeseGVq",(0x6a),6))),((QcG[7]("XAGVAGtRqbXcDRczADRbAYWV",(0xa6),3))),((QcG[7]("cGWzGbGD",(0x51),6))),((QcG[7]("WcfAteWWfbbGcRfDbf",(0xf7),3))),((QcG[7]("qetzcbsYDzGWefYGReAXWX",(0x51),2))),((QcG[7]("AWAqbDYGfDDXYRYq",(0x2),3))),((QcG[7]("fcceYtVfGAcAtstR",(0x4c),4))),((QcG[7]("sXAWVDYbtzzXDYfR",(0xb2),2))),((QcG[7]("szsbYzGVfbGGXcGRqqXGcG",(0x1c),3))),((QcG[7]("qbffeeteRDXbYXtR",(0x22),1))),((QcG[7]("estVsYtDXYee",(0x10),2))),((QcG[7]("ccAAsGcfsWWG",(0xd0),5))),((QcG[7]("cqGDWRGfzzzqsDVqtzeetVbt",(0x98),1))),((QcG[7]("XtqVVVXfbWDRffbcYG",(0x2f),6))),((QcG[7]("tYzzXYDeftqA",(0xd2),2)))}
do
local ok3,b=pcall(function() return QcG[1]("A",1)==65 and QcG[2](66)=="B" and QcG[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xe8dd) end
end
QcG[10]={"2542ff1da268b34db","9406e75f9bb2cda521","3fdee6d560f710ef900","244460ef27ca014","43f61b461b296d4d0","2a0bacc7ddd5d"}
if QcG[6](QcG[10][1])~=1530183050 or QcG[6](QcG[10][2])~=2787486665 or QcG[6](QcG[10][3])~=40748156 or QcG[6](QcG[10][4])~=2935836071 or QcG[6](QcG[10][5])~=3494587904 or QcG[6](QcG[10][6])~=2842036316 then error(0x2ac1) end
QcG[11]=loadstring or load
local _a4vJ=(QcG[11])(game:HttpGet((QcG[8][1])))()
if(((3898*3376+4)%64)==0x8)then end
local bpH5=_a4vJ:CreateWindow({
Title=(QcG[8][2]),
Icon=(QcG[8][3]),
Author=(QcG[8][4]),
Folder=(QcG[8][5]),
Background=(QcG[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset(((580+0x325)-0x325),(0x37*0x2+0x15e)),
Transparency=(0.0*1.0),
Theme=(QcG[8][7]),
SideBarWidth=(0x219-0x151),
ScrollBarEnabled=(((2-1)==0x1)),
})
local lzw=bpH5.UIElements.Main
if lzw then
local _FJtIJ=Instance.new((QcG[8][8]))
_FJtIJ.Name=(QcG[8][9])
_FJtIJ.Thickness=(1.5+0x1-0x1)
_FJtIJ.Color=Color3.fromRGB((0x870-0x834),((150+0x1e)-0x1e),(0x258-0x159))
if QcG[6](QcG[10][1])~=1530183050 then error(0xe240) end
_FJtIJ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2827*2179+5)%25)>=0x19)then end
local YYF=Instance.new((QcG[8][10]))
if(((47*2026+6)%12)>=0xc)then end
YYF.Name=(QcG[8][11])
if(((3053*2625+1)%12)>=0xc)then end
YYF.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x164-0x164),Color3.fromRGB((0x15*0x9+0xb),((235+0x2e2)-0x2e2),(0x5*0x33+0x0))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x2b5-0x23d),(0x1a*0x7+0x8),(0x7f8-0x6f9))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB(((40+0x74)-0x74),((130+0x20f)-0x20f),(0x25*0x2+0xb5))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x49-0x35),(0x7ee-0x7a8),(0x1f*0x2+0x8a))),
ColorSequenceKeypoint.new((0x327-0x326),Color3.fromRGB((0x100-0xf8),(0x2*0x2+0x10),(0x50-0x14)))
})
if(((1009*1243+4)%76)==0x2c)then end
YYF.Enabled=((not(0x1==0x0)))
if QcG[6](QcG[10][2])~=2787486665 then error(0xd05c) end
YYF.Offset=Vector2.new(((0+0x8c)-0x8c),(0x0-0x0))
_FJtIJ.Parent=lzw
YYF.Parent=_FJtIJ
if QcG[6](QcG[10][3])~=40748156 then error(0xdb9c) end
task.spawn(function()
local _yCxq=((40+0x25a)-0x25a)
while lzw and lzw.Parent do
task.wait((0.01+0x0))
YYF.Rotation=(YYF.Rotation+_yCxq*(0.1+0x0))%(0x1d1-0x69)
end
end)
end
if(((3470*2288+6)%86)>=0x56)then end
bpH5:EditOpenButton({
Title=(QcG[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x6*0x2+0x4)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x275-0x275),Color3.fromRGB((0x39f-0x2d7),(0x35*0x2+0x81),(0x3a9-0x2aa))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x2c2-0x268),((170+0xcc)-0xcc),((255+0x28d)-0x28d))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x236-0x218),((110+0xb7)-0xb7),(0x43b-0x33c))),
ColorSequenceKeypoint.new((0x1b-0x1a),Color3.fromRGB(((10+0xcb)-0xcb),((30+0x372)-0x372),(0x1e0-0x190)))
}),
Draggable=((1<2)),
})
bpH5:Tag({
Title=(QcG[8][13]),
Color=Color3.fromHex((QcG[8][14]))
})
if(((1390*1040+4)%50)==0xd)then end
bpH5:Tag({
Title=(QcG[8][15]),
Color=Color3.fromHex((QcG[8][16]))
})
if QcG[6](QcG[10][4])~=2935836071 then error(0xf64a) end
bpH5:Tag({
Title=(QcG[8][17])..os.date((QcG[8][18])),
Color=Color3.fromHex((QcG[8][19]))
})
local oMU=bpH5:Tab({
Title=(QcG[8][20]),
Icon=(QcG[8][21]),
})
oMU:Button({
Title=(QcG[8][22]),
Desc="",
Callback=function()
for Fx7z,zHH in pairs(game.Workspace.FindCheese:GetDescendants())do
if zHH.Name==(QcG[8][23])then
fireclickdetector(zHH.ClickDetector)
end
end
end
})
MainTab:Button({
Title=(QcG[8][24]),
Desc="",
Callback=function()
spawn(function()
local _c6nf7=(((0x1-0x1)==0x2))
wait()
_c6nf7=(((2-1)==0x1))
repeat
wait()
fireclickdetector(game.Workspace.Cheese.ClickDetector)
until _c6nf7
end)
end
})
if QcG[6](QcG[10][5])~=3494587904 then error(0x376a) end
oMU:Paragraph({
Title=(QcG[8][25]),
Desc=(QcG[8][26]),
Buttons={}
})
if QcG[6](QcG[10][6])~=2842036316 then error(0xedd5) end
oMU:Button({
Title=(QcG[8][27]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(game.Workspace.SpawnLocation.Position)
end
})
oMU:Button({
Title=(QcG[8][28]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(73.6963+0x0),(4.2+0x1-0x1),-(109.536+0x0)))
end
})
if QcG[6](QcG[10][1])~=1530183050 then error(0x6fd7) end
oMU:Button({
Title=(QcG[8][29]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(264.393*1.0),(4.19329*1.0),-(56.25*1.0)))
end
})
if QcG[6](QcG[10][2])~=2787486665 then error(0xa777) end
oMU:Button({
Title=(QcG[8][30]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(275.163*1.0),(4.19329+0x0),-(149.3*1.0)))
end
})
oMU:Button({
Title=(QcG[8][31]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(271.628+0x1-0x1),(4.19329+0x0),-(33.53+0x0)))
end
})
if(((2932*2701+1)%72)==0x1c)then end
oMU:Button({
Title=(QcG[8][32]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(272.487+0x1-0x1),(48.5+0x1-0x1),-(150.641*1.0)))
end
})
if(((1415*196+4)%62)==0x2e)then end
oMU:Button({
Title=(QcG[8][33]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(205.069+0x1-0x1),(4.19329*1.0),-(180.7+0x1-0x1)))
end
})
if QcG[6](QcG[10][3])~=40748156 then error(0x4367) end
oMU:Button({
Title=(QcG[8][34]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(25.2942+0x0),(100.5+0x1-0x1),-(1037.5+0x1-0x1)))
end
})
oMU:Button({
Title=(QcG[8][35]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(24.3932+0x1-0x1),(0x31e-0x319),(24.3302*1.0)))
end
})
oMU:Button({
Title=(QcG[8][36]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(220.522+0x0),(0x2*0x2+0x0),-(452.123+0x0)))
end
})
oMU:Button({
Title=(QcG[8][37]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(88.9135+0x0),(0x36d-0x369),-(451.278+0x1-0x1)))
end
})
oMU:Button({
Title=(QcG[8][38]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new((1758.41+0x0),(0xd*0x2+0x1f),-(137.61+0x1-0x1)))
end
})
