--[[ This file is protected by ylw ]]
local zgY={}
zgY[1],zgY[2],zgY[3]=string.byte,string.char,table.concat
zgY[4]=(function()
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
zgY[6]=function(s)
local h=0
for i=1,#s do h=(h*131+zgY[1](s,i))%0x100000000 end
return h%0x100000000
end
zgY[5]={}
do local t="VezGWqcfbDstXYAR" for i=1,#t do zgY[5][zgY[1](t,i)]=i-1 end end
zgY[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=zgY[2](zgY[4](zgY[5][zgY[1](s,i*2-1)]*16+zgY[5][zgY[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=zgY[2]((zgY[5][zgY[1](s,i*2-1)]*16+zgY[5][zgY[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=zgY[4](zgY[5][zgY[1](s,i*2-1)]*16+zgY[5][zgY[1](s,i*2)],(k*j)%256) o[j]=zgY[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=zgY[2]((zgY[5][zgY[1](s,i*2-1)]*16+zgY[5][zgY[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=zgY[2](zgY[4](zgY[5][zgY[1](s,i*2-1)]*16+zgY[5][zgY[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=zgY[5][zgY[1](s,i*2-1)]*16+zgY[5][zgY[1](s,i*2)] o[j]=zgY[2]((255-((e-(k+j*9)%256))%256)) end
end
return zgY[3](o)
end
zgY[8]={((zgY[7]("VXWGYbbRtqzsceAcXYzzsbAsWqWsseWzzbsfeDqRXqAtqV",(0xd6),3)) .. (zgY[7]("eYDcqXWsReeRzqefWXzGbbDYXVbsfVbcGbWGXbVAXqWszV",(0xd6),3)) .. (zgY[7]("fYAGXDqsVWDszVtcfbqzWbeAAWsAteRcXXqzsbsstqXsbV",(0xd6),3))),((zgY[7]("GfDRteGsDGRbDG",(0x57),3))),((zgY[7]("eseGVVVb",(0x56),4))),((zgY[7]("GDzfzYXYeRVe",(0x98),2))),((zgY[7]("sYbebAbXXYsDDc",(0x6f),5))),((zgY[7]("WDqVqGqsqAVseXeDqAqqWtzsGVzscqzYGAGDfbVGGbeDVReeqbqYqAqYeR",(0x8f),5)) .. (zgY[7]("WbWqWbVqqRqeWWeDWtqDqDGecszVzAzRGqzffbGfGXVDVYWDVVVeVAeqeV",(0x8f),5)) .. (zgY[7]("fAWVWbqYWGqXqXqfqYcGVAfqfXfAftftcbcXcGcRcAqzqsWbeDVzVb",(0x8f),5))),((zgY[7]("eVVVeXeV",(0x47),1))),((zgY[7]("WAsGAWzbWtGXDzqc",(0x3),3))),((zgY[7]("feczqqWDGAqcGtzzzzWG",(0x7d),6))),((zgY[7]("eeVVRDeRVDVfVfRAVzVG",(0x3f),4))),((zgY[7]("DDDcDcbDbqfRcqbfcVWfWfcb",(0xa2),6))),((zgY[7]("tstYAYDADzbYDY",(0xe1),6))),((zgY[7]("GcGGDWbV",(0xee),3)) .. (zgY[7]("RzDWRcAq",(0xee),3)) .. (zgY[7]("YGzVbzDW",(0xee),3)) .. (zgY[7]("XcWeqfbV",(0xee),3)) .. (zgY[7]("WcVc",(0xee),3))),((zgY[7]("zWWXGbqczcqVzX",(0x82),5))),((zgY[7]("feqtAzeAtbsWcAecWcVDtczb",(0x76),3))),((zgY[7]("csceWzGDGVzfWe",(0x5c),6))),((zgY[7]("DYfsRfVttVYsRVDbAbAGfAXfDWcG",(0x40),6))),((zgY[7]("eeWVVRVzWqVVRGzY",(0xf),4))),((zgY[7]("GzzXzVqDqbcqce",(0x87),5))),((zgY[7]("zXcDfDGtqVfzGzqAczVGfGfq",(0x63),5))),((zgY[7]("VqRWADAf",(0x47),6))),((zgY[7]("fRbGecWVqbRX",(0xdb),6)) .. (zgY[7]("qYbzeDfqGVRA",(0xdb),6)) .. (zgY[7]("cYfbeDqAWzRX",(0xdb),6))),((zgY[7]("qRcWqbqVqXGzGqzYzzGV",(0x7a),6))),((zgY[7]("XRXDXWXAYYRRXfYtYGXX",(0xcd),5))),((zgY[7]("WbDbsAADtbqAttcbXA",(0x40),3)) .. (zgY[7]("AsqbqAAtesqAqbWDzA",(0x40),3))),((zgY[7]("zfeVeqVXVVeX",(0x57),6))),((zgY[7]("AXqqcXzVtfzsVzWbRbqWADtcDfAXqW",(0x3a),3))),((zgY[7]("etRGsGRtXDbstAXcctXssAqV",(0x31),6))),((zgY[7]("GRecVYRW",(0xc7),3))),((zgY[7]("YsXtAGbeAfeRcsebeA",(0x32),1))),((zgY[7]("RfttDeAbbGseYDftsWVqee",(0xe9),4))),((zgY[7]("qXeDVDztWVczAtRR",(0xdb),5))),((zgY[7]("YfAVWYcDRXzczAAq",(0xc2),6))),((zgY[7]("XqbbbXsAYeXtWAWb",(0x13),1))),((zgY[7]("qDeYRGWsAqVGGtYYVccffW",(0x87),4))),((zgY[7]("AGXAqzfXXAefRzbs",(0xd4),3))),((zgY[7]("YGbDYVsYXzRY",(0x9c),5))),((zgY[7]("XbDWbAYYbftA",(0x96),5))),((zgY[7]("RctcsWXYbqtWYWtbbYYRszYR",(0x8e),5))),((zgY[7]("zezWqWRGeDGAVGAbzs",(0x3e),2))),((zgY[7]("DGGsVcfXzsVX",(0x67),1)))}
do
local ok3,b=pcall(function() return zgY[1]("A",1)==65 and zgY[2](66)=="B" and zgY[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x5029) end
end
zgY[10]={"55b3203e5c575767fd1d5e947e6c","bf6cb84ada9156cf862057","2a2a3fe482d505065773dbad8713","3dc44e10c76352","b9427acb42b2f4a36d"}
if zgY[6](zgY[10][1])~=3354544871 or zgY[6](zgY[10][2])~=1225606235 or zgY[6](zgY[10][3])~=2300963582 or zgY[6](zgY[10][4])~=1210160812 or zgY[6](zgY[10][5])~=809473246 then error(0x2d43) end
zgY[11]=loadstring or load
local zG7Xw=(zgY[11])(game:HttpGet((zgY[8][1])))()
if zgY[6](zgY[10][1])~=3354544871 then error(0xa666) end
local _JPKI=zG7Xw:CreateWindow({
Title=(zgY[8][2]),
Icon=(zgY[8][3]),
Author=(zgY[8][4]),
Folder=(zgY[8][5]),
Background=(zgY[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset(((580+0x27e)-0x27e),((460+0x316)-0x316)),
Transparency=(0.0*1.0),
Theme=(zgY[8][7]),
SideBarWidth=(0x20*0x6+0x8),
ScrollBarEnabled=((1<2)),
})
local _cU9=_JPKI.UIElements.Main
if(((381*649+5)%74)==0x32)then end
if _cU9 then
local _dr1J2=Instance.new((zgY[8][8]))
if(((2628*875+4)%88)==0x49)then end
_dr1J2.Name=(zgY[8][9])
_dr1J2.Thickness=(1.5+0x0)
_dr1J2.Color=Color3.fromRGB((0x258-0x21c),(0x11*0x8+0xe),((255+0x1cd)-0x1cd))
_dr1J2.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((319*2087+4)%35)==0x5)then end
local _a8A=Instance.new((zgY[8][10]))
_a8A.Name=(zgY[8][11])
_a8A.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x9*0x16+0x2),(0x1c*0x2+0xb3),(0x9*0x1c+0x3))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x2ee-0x276),((190+0x224)-0x224),(0x255-0x156))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x366-0x33e),(0xcd-0x4b),(0x41*0x2+0x7d))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0xd*0x1+0x7),(0x12*0x3+0x10),(0x1388-0x12c0))),
ColorSequenceKeypoint.new((0x49-0x48),Color3.fromRGB((0x4*0x2+0x0),(0x6*0x2+0x8),(0x13*0x2+0x16)))
})
if(((3081*2373+2)%13)==0xa)then end
_a8A.Enabled=(((0x1+0x0)==0x1))
_a8A.Offset=Vector2.new((0x0-0x0),(0x20a-0x20a))
_dr1J2.Parent=_cU9
if zgY[6](zgY[10][2])~=1225606235 then error(0x7326) end
_a8A.Parent=_dr1J2
task.spawn(function()
local HkOm=((40+0x6b)-0x6b)
while _cU9 and _cU9.Parent do
task.wait((0.01+0x0))
_a8A.Rotation=(_a8A.Rotation+HkOm*(0.1+0x1-0x1))%(0x1ef0-0x1d88)
end
end)
end
if(((2804*3445+3)%45)>=0x2d)then end
_JPKI:EditOpenButton({
Title=(zgY[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x2*0x2+0xc)),
StrokeThickness=(0x8-0x6),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((200+0x27c)-0x27c),(0x72*0x2+0x7),(0x12ed-0x11ee))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0xe*0x2+0x3e),((170+0x1cf)-0x1cf),(0x30b-0x20c))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB(((30+0x17)-0x17),(0x32*0x2+0xa),(0x4a*0x2+0x6b))),
ColorSequenceKeypoint.new((0x1be-0x1bd),Color3.fromRGB((0x4*0x2+0x2),(0x269-0x24b),(0x341-0x2f1)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if zgY[6](zgY[10][3])~=2300963582 then error(0x5c3b) end
_JPKI:Tag({
Title=(zgY[8][13]),
Color=Color3.fromHex((zgY[8][14]))
})
_JPKI:Tag({
Title=(zgY[8][15]),
Color=Color3.fromHex((zgY[8][16]))
})
_JPKI:Tag({
Title=(zgY[8][17])..os.date((zgY[8][18])),
Color=Color3.fromHex((zgY[8][19]))
})
local cOz=_JPKI:Tab({
Title=(zgY[8][20]),
Icon=(zgY[8][21]),
})
cOz:Keybind({
Title=(zgY[8][22]),
Desc=(zgY[8][23]),
Value=(zgY[8][24]),
Callback=function(HjV)
_JPKI:Toggle()
end,
})
cOz:Button({
Title=(zgY[8][25]),
Desc="",
Callback=function()
for A6f,_kKHx2 in pairs(game.Workspace.FindCheese:GetDescendants())do
if _kKHx2.Name==(zgY[8][26])then
fireclickdetector(_kKHx2.ClickDetector)
end
end
end
})
MainTab:Button({
Title=(zgY[8][27]),
Desc="",
Callback=function()
spawn(function()
local Dyis=((0x0==0x1))
wait()
Dyis=((0x0==0x0))
repeat
wait()
fireclickdetector(game.Workspace.Cheese.ClickDetector)
until Dyis
end)
end
})
if(((1680*2905+2)%27)==0x2)then end
cOz:Paragraph({
Title=(zgY[8][28]),
Desc=(zgY[8][29]),
Buttons={}
})
cOz:Button({
Title=(zgY[8][30]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(game.Workspace.SpawnLocation.Position)
end
})
cOz:Button({
Title=(zgY[8][31]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(73.6963+0x1-0x1),(4.2+0x0),-(109.536+0x0)))
end
})
if(((1460*2763+4)%48)>=0x30)then end
cOz:Button({
Title=(zgY[8][32]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(264.393*1.0),(4.19329*1.0),-(56.25+0x0)))
end
})
cOz:Button({
Title=(zgY[8][33]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(275.163*1.0),(4.19329+0x1-0x1),-(149.3+0x0)))
end
})
if(((1945*1850+1)%33)>=0x21)then end
cOz:Button({
Title=(zgY[8][34]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(271.628+0x1-0x1),(4.19329+0x1-0x1),-(33.53+0x0)))
end
})
if zgY[6](zgY[10][4])~=1210160812 then error(0xf5b7) end
cOz:Button({
Title=(zgY[8][35]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(272.487+0x1-0x1),(48.5*1.0),-(150.641*1.0)))
end
})
if(((3112*3679+6)%43)==0x9)then end
cOz:Button({
Title=(zgY[8][36]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(205.069+0x1-0x1),(4.19329+0x0),-(180.7+0x0)))
end
})
if zgY[6](zgY[10][5])~=809473246 then error(0x3e1a) end
cOz:Button({
Title=(zgY[8][37]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(25.2942+0x1-0x1),(100.5+0x1-0x1),-(1037.5*1.0)))
end
})
cOz:Button({
Title=(zgY[8][38]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(24.3932*1.0),(0xb4-0xaf),(24.3302*1.0)))
end
})
cOz:Button({
Title=(zgY[8][39]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(220.522*1.0),(0x3*0x1+0x1),-(452.123*1.0)))
end
})
cOz:Button({
Title=(zgY[8][40]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-(88.9135*1.0),((4+0x23b)-0x23b),-(451.278+0x0)))
end
})
cOz:Button({
Title=(zgY[8][41]),
Callback=function()
game.Players.LocalPlayer.Character:MoveTo(Vector3.new((1758.41*1.0),(0x19*0x2+0x7),-(137.61+0x0)))
end
})
