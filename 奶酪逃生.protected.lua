--[[ This file is protected by ylw ]]
local Oq={}
Oq[1],Oq[2],Oq[3]=string.byte,string.char,table.concat
Oq[4]=(function()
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
Oq[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Oq[1](s,i))%0x100000000 end
return h%0x100000000
end
Oq[5]={}
do local t="sDGcRAbqtXWzVeYf" for i=1,#t do Oq[5][Oq[1](t,i)]=i-1 end end
Oq[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Oq[2](Oq[4](Oq[5][Oq[1](s,i*2-1)]*16+Oq[5][Oq[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Oq[2]((Oq[5][Oq[1](s,i*2-1)]*16+Oq[5][Oq[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Oq[4](Oq[5][Oq[1](s,i*2-1)]*16+Oq[5][Oq[1](s,i*2)],(k*j)%256) o[j]=Oq[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Oq[2]((Oq[5][Oq[1](s,i*2-1)]*16+Oq[5][Oq[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Oq[2](Oq[4](Oq[5][Oq[1](s,i*2-1)]*16+Oq[5][Oq[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Oq[5][Oq[1](s,i*2-1)]*16+Oq[5][Oq[1](s,i*2)] o[j]=Oq[2]((255-((e-(k+j*9)%256))%256)) end
end
return Oq[3](o)
end
Oq[8]={((Oq[7]("DDfGYqeseYtsYtfzXctftVGbqGRzAzARcVcRDbscDtftfR",(0x6c),1)) .. (Oq[7]("DbYtYqVAVcVYYXzqtYtceRADqsAzRcRzqtbqAGAfAsWAYA",(0x6c),1)) .. (Oq[7]("DVYsYstfVAefWbzsXGVDXbbXqVRVssADGtcfseAYsXfGYc",(0x6c),1))),((Oq[7]("tzzDttttezADqs",(0xba),1))),((Oq[7]("DXsAsVsq",(0x8b),2))),((Oq[7]("bGAsAbfbRtGW",(0xc1),2))),((Oq[7]("VGfYVDecYGXbzX",(0x81),1))),((Oq[7]("zfVWVeYYWqXVXfVztYqGqbbDbcAVtztGbYGVGbDXDsDc",(0x73),6)) .. (Oq[7]("ecVqfqWWWYWbXsVWqXtbbVWbAebGADRqqXbYbAAVsesf",(0x73),6)) .. (Oq[7]("eqVszWWfXeXVXYXWtztsqebtbcXRRVRtRqcGbqDWGsDW",(0x73),6)) .. (Oq[7]("zbWbXzeRVszYzRWXWDXRtWtAtDqGbbAfAVGADq",(0x73),6))),((Oq[7]("fqeqVzeq",(0x58),5))),((Oq[7]("DVszDsGVGADeDRsX",(0x34),4))),((Oq[7]("eYVfVGzbWzVcWttftfzs",(0xea),6))),((Oq[7]("tVXAXtXstRtVtGtzXfts",(0x6b),5))),((Oq[7]("VYVzVzzYzWzRXWzVXAqVqVXe",(0xd7),6))),((Oq[7]("AVqtRcADbRstcz",(0x3),1))),((Oq[7]("XfXXRftXqGcDqDtcDt",(0xf6),6)) .. (Oq[7]("XeWfReqcbWccAWAXDX",(0xf6),6))),((Oq[7]("DXsDbDGqAzceze",(0x2d),1))),((Oq[7]("bYqsDRbfbXfqGeRXeVsbsYVA",(0xa2),6))),((Oq[7]("XzfcGVVRXVcRXW",(0xa8),3))),((Oq[7]("RYbDeRzsfzVDXzYctcqtVeqRXqzt",(0xcc),2))),((Oq[7]("XzVWXXtVVftWqezq",(0x85),4))),((Oq[7]("eVesVqVsVczXVA",(0xe0),6))),((Oq[7]("ceRsRRDbtXzcVfzcVcWWVYft",(0xcb),1))),((Oq[7]("cqsestse",(0xae),5))),((Oq[7]("WtsYqztXDY",(0x60),3)) .. (Oq[7]("zYttYzXYqX",(0x60),3)) .. (Oq[7]("XXGWAYfzct",(0x60),3)) .. (Oq[7]("DWctcY",(0x60),3))),((Oq[7]("DtscfffqezfAYGeWeAzq",(0x5e),2))),((Oq[7]("XAXWtYtbXGbtbzbcAtbb",(0xb0),6))),((Oq[7]("XRsqGDRbcf",(0x6f),1)) .. (Oq[7]("YWbfDfGcAb",(0x6f),1)) .. (Oq[7]("Ysssqcsbsb",(0x6f),1)) .. (Oq[7]("XAsVcV",(0x6f),1))),((Oq[7]("zVqRVWWcVtXc",(0xa7),3))),((Oq[7]("sDbcqYDARfqbDfqAqfYRXXtDYGXXzX",(0x72),5))),((Oq[7]("fqsfRfYqsXctfReVGqztVRDG",(0x22),2))),((Oq[7]("eqeqVYVq",(0x57),4))),((Oq[7]("qVWWcVqzqeGDRAbfst",(0xe5),6))),((Oq[7]("AtbYRWGcRVbRGWAYbfftYW",(0xdd),5))),((Oq[7]("VqtWtWWsecVXAsRV",(0x15),1))),((Oq[7]("DAeseVsWWDVDcGcf",(0xcb),4))),((Oq[7]("GWYAfDDfzbebRqAA",(0xb6),4))),((Oq[7]("cDXYteqtbRRYDbtbfWsbGt",(0x76),3))),((Oq[7]("szeeeVAAcWAsttcq",(0x69),3))),((Oq[7]("YqAWfbeqRfDR",(0x9a),3))),((Oq[7]("VbtGXVVfXDzs",(0xf),5))),((Oq[7]("WWVReVtfeXDYqRDGDDAeAWRe",(0x36),1))),((Oq[7]("qGAfDfqscWsAcsczYX",(0xc6),6))),((Oq[7]("eWstXWfszRqf",(0x5e),6)))}
do
local ok3,b=pcall(function() return Oq[1]("A",1)==65 and Oq[2](66)=="B" and Oq[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xb493) end
end
Oq[10]={"a7cfc8a17f63","4e773b345d57292e4f1184a30af","ee6c07fade73243f09d5","9beae7d00c054843d7442398e913","50a678f2c4be76f5fb3","70f0a581484ebbb"}
if Oq[6](Oq[10][1])~=2394179550 or Oq[6](Oq[10][2])~=4106480057 or Oq[6](Oq[10][3])~=1498303575 or Oq[6](Oq[10][4])~=2619350439 or Oq[6](Oq[10][5])~=526410416 or Oq[6](Oq[10][6])~=2521433681 then error(0xfe6c) end
Oq[11]=loadstring or load
local JkL=(Oq[11])(game:HttpGet((Oq[8][1])))()
if(((1573*1914+2)%64)==0x10)then end
local _v6R=JkL:CreateWindow({
Title=(Oq[8][2]),
Icon=(Oq[8][3]),
Author=(Oq[8][4]),
Folder=(Oq[8][5]),
Background=(Oq[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x282-0x3e),(0x37a-0x1ae)),
Transparency=(0.0+0x1-0x1),
Theme=(Oq[8][7]),
SideBarWidth=((200+0x167)-0x167),
ScrollBarEnabled=(((2-1)==0x1)),
})
local DyH=_v6R.UIElements.Main
if(((1758*3857+4)%39)==0x0)then end
if DyH then
local _KB34=Instance.new((Oq[8][8]))
if Oq[6](Oq[10][1])~=2394179550 then error(0xbd8e) end
_KB34.Name=(Oq[8][9])
if Oq[6](Oq[10][2])~=4106480057 then error(0xb9fe) end
_KB34.Thickness=(1.5+0x1-0x1)
if(((2188*513+6)%29)==0x12)then end
_KB34.Color=Color3.fromRGB((0x27*0x1+0x15),((150+0x27)-0x27),(0x21*0x7+0x18))
_KB34.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local k0n=Instance.new((Oq[8][10]))
k0n.Name=(Oq[8][11])
k0n.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1ca-0x1ca),Color3.fromRGB((0x355-0x28d),(0xf*0xf+0xa),(0x33e-0x23f))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0xb*0x2+0x62),((190+0xd0)-0xd0),(0xd*0x2+0xe5))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0xe*0x2+0xc),(0x16b-0xe9),(0x11*0xf+0x0))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x17c-0x168),(0x23*0x2+0x0),(0x16*0x9+0x2))),
ColorSequenceKeypoint.new(((1+0xc9)-0xc9),Color3.fromRGB((0xf8-0xf0),(0x182-0x16e),(0x1d9-0x19d)))
})
if(((2031*2392+4)%37)==0xa)then end
k0n.Enabled=(((2-1)==0x1))
k0n.Offset=Vector2.new((0x0-0x0),((0+0xaa)-0xaa))
if(((3838*2205+4)%37)==0x9)then end
_KB34.Parent=DyH
if Oq[6](Oq[10][3])~=1498303575 then error(0xa89f) end
k0n.Parent=_KB34
task.spawn(function()
local _oGOjU=(0x13*0x2+0x2)
while DyH and DyH.Parent do
task.wait((0.01+0x1-0x1))
k0n.Rotation=(k0n.Rotation+_oGOjU*(0.1+0x1-0x1))%((360+0x2dd)-0x2dd)
end
end)
end
if Oq[6](Oq[10][4])~=2619350439 then error(0x8682) end
_v6R:EditOpenButton({
Title=(Oq[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x32b)-0x32b),(0xe0-0xd0)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((200+0x1a6)-0x1a6),((235+0x57)-0x57),((255+0x300)-0x300))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x10e-0xb4),(0xe9c-0xdf2),(0x14eb-0x13ec))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB(((30+0x44)-0x44),(0x3*0x24+0x2),(0x167-0x68))),
ColorSequenceKeypoint.new((0x2bd-0x2bc),Color3.fromRGB((0x3*0x2+0x4),(0x1b9-0x19b),(0x5*0x10+0x0)))
}),
Draggable=(((2-1)==0x1)),
})
if Oq[6](Oq[10][5])~=526410416 then error(0x7ed0) end
_v6R:Tag({
Title=(Oq[8][13]),
Color=Color3.fromHex((Oq[8][14]))
})
if(((1480*911+1)%46)==0x19)then end
_v6R:Tag({
Title=(Oq[8][15]),
Color=Color3.fromHex((Oq[8][16]))
})
_v6R:Tag({
Title=(Oq[8][17])..os.date((Oq[8][18])),
Color=Color3.fromHex((Oq[8][19]))
})
if Oq[6](Oq[10][6])~=2521433681 then error(0x3da5) end
local HrW=_v6R:Tab({
Title=(Oq[8][20]),
Icon=(Oq[8][21]),
})
HrW:Keybind({
Title=(Oq[8][22]),
Desc=(Oq[8][23]),
Value=(Oq[8][24]),
Callback=function(SAHx)
_v6R:Toggle()
end,
})
if Oq[6](Oq[10][1])~=2394179550 then error(0x4052) end
HrW:Button({
Title=(Oq[8][25]),
Desc="",
Callback=function()
for _BEW8,MQX in pairs(game.Workspace.FindCheese:GetDescendants())do
if MQX.Name==(Oq[8][26])then
fireclickdetector(MQX.ClickDetector)
end
end
end
})
MainTab:Button({
Title=(Oq[8][27]),
Desc="",
Callback=function()
spawn(function()
local yhJ=((2<1))
wait()
yhJ=(((0x1+0x0)==0x1))
repeat
wait()
fireclickdetector(game.Workspace.Cheese.ClickDetector)
until yhJ
end)
end
})
HrW:Paragraph({
Title=(Oq[8][28]),
Desc=(Oq[8][29]),
Buttons={}
})
if(((3215*3842+2)%41)>=0x29)then end
HrW:Button({
Title=(Oq[8][30]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(game.Workspace.SpawnLocation.Position)
end
})
HrW:Button({
Title=(Oq[8][31]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(73.6963+0x0),(4.2+0x0),-(109.536+0x1-0x1)))
end
})
HrW:Button({
Title=(Oq[8][32]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(264.393*1.0),(4.19329*1.0),-(56.25+0x0)))
end
})
if Oq[6](Oq[10][2])~=4106480057 then error(0x8143) end
HrW:Button({
Title=(Oq[8][33]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(275.163*1.0),(4.19329*1.0),-(149.3+0x1-0x1)))
end
})
HrW:Button({
Title=(Oq[8][34]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(271.628+0x0),(4.19329+0x1-0x1),-(33.53+0x0)))
end
})
HrW:Button({
Title=(Oq[8][35]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(272.487+0x0),(48.5+0x1-0x1),-(150.641+0x1-0x1)))
end
})
HrW:Button({
Title=(Oq[8][36]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(205.069+0x1-0x1),(4.19329+0x1-0x1),-(180.7+0x1-0x1)))
end
})
HrW:Button({
Title=(Oq[8][37]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(25.2942*1.0),(100.5+0x1-0x1),-(1037.5+0x1-0x1)))
end
})
HrW:Button({
Title=(Oq[8][38]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(24.3932+0x1-0x1),(0x29d-0x298),(24.3302*1.0)))
end
})
if Oq[6](Oq[10][3])~=1498303575 then error(0x7919) end
HrW:Button({
Title=(Oq[8][39]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(220.522*1.0),(0x88-0x84),-(452.123*1.0)))
end
})
HrW:Button({
Title=(Oq[8][40]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(88.9135*1.0),(0x2*0x2+0x0),-(451.278*1.0)))
end
})
if Oq[6](Oq[10][4])~=2619350439 then error(0xb86f) end
HrW:Button({
Title=(Oq[8][41]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new((1758.41+0x1-0x1),(0x15f-0x126),-(137.61+0x0)))
end
})
