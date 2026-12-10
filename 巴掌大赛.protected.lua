--[[ This file is protected by ylw ]]
local zT={}
zT[1],zT[2],zT[3]=string.byte,string.char,table.concat
zT[4]=(function()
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
zT[6]=function(s)
local h=0
for i=1,#s do h=(h*131+zT[1](s,i))%0x100000000 end
return h%0x100000000
end
zT[5]={}
do local t="fVtRbXszWcYGDeAq" for i=1,#t do zT[5][zT[1](t,i)]=i-1 end end
zT[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=zT[2](zT[4](zT[5][zT[1](s,i*2-1)]*16+zT[5][zT[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=zT[2]((zT[5][zT[1](s,i*2-1)]*16+zT[5][zT[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=zT[4](zT[5][zT[1](s,i*2-1)]*16+zT[5][zT[1](s,i*2)],(k*j)%256) o[j]=zT[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=zT[2]((zT[5][zT[1](s,i*2-1)]*16+zT[5][zT[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=zT[2](zT[4](zT[5][zT[1](s,i*2-1)]*16+zT[5][zT[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=zT[5][zT[1](s,i*2-1)]*16+zT[5][zT[1](s,i*2)] o[j]=zT[2]((255-((e-(k+j*9)%256))%256)) end
end
return zT[3](o)
end
zT[8]={((zT[7]("czcqWGctWezRzqsGzfXAXXVXXzRYbbqYqRqztcVqVDVXft",(0x93),2)) .. (zT[7]("YsXDXRbAbcbtRGzYsWsAXRbffqbsbVtAqtRVtbVbVDfqfc",(0x93),2)) .. (zT[7]("YWYXcYbeWszYsGzftGsRXzbWbefWbXtqtXttVAeAVGfzqq",(0x93),2))),((zT[7]("sWXbXztezWRDVz",(0x17),1))),((zT[7]("bAbetbRs",(0x9c),5))),((zT[7]("cszWtAstbbbt",(0xe7),1))),((zT[7]("RsAtqeDzWAAtYe",(0x6d),1))),((zT[7]("sAszXbXebczezGbAfcVtqDqeezDectYYGcWAeqYbsqsA",(0xf9),1)) .. (zT[7]("sYsbVVVDfGsWRAfWfqVbYzAzDReWcRGGGRWXWRetstzt",(0xf9),1)) .. (zT[7]("szzzXRftXztsRefqbVVtAXqbDXDYARYeGccbcAcVsXzs",(0xf9),1)) .. (zT[7]("stbDVVVYfRzVsbXbXzbRGDYfcVceWXAzYsWecz",(0xf9),1))),((zT[7]("XYesAfGq",(0xfb),3))),((zT[7]("GWYzYDDWDVGcGfYX",(0x98),4))),((zT[7]("RfVRqcqDqXDzGtYtGVWt",(0x65),1))),((zT[7]("YbczWzWbzWsAzWbsbVbs",(0xea),2))),((zT[7]("sssRsRXsXtbDRtXbteVbVbRX",(0x6f),6))),((zT[7]("XfsbsRXGVfbbbG",(0xf7),4))),((zT[7]("XAWqRqVezW",(0x8b),2)) .. (zT[7]("cRbAbbzARb",(0x8b),2)) .. (zT[7]("ssXqWsbqbf",(0x8b),2)) .. (zT[7]("bctzzc",(0x8b),2))),((zT[7]("VRAbcRsbVRAbqt",(0xc0),3))),((zT[7]("VGGDYDDRGDGRYcqeDVcGRXVs",(0xf1),1))),((zT[7]("bGscsbXqXYRqRY",(0xd3),4))),((zT[7]("RAsRztfVsAszfGszbXVqsAbWDXtt",(0xec),5))),((zT[7]("ssAAWYttDtqAXeRs",(0x64),3))),((zT[7]("GDcbWAWXcsYXYq",(0x92),1))),((zT[7]("qWczczDfYzYfDYcscteAGRYs",(0x8d),5))),((zT[7]("WtsGsXXbbq",(0xba),6))),((zT[7]("sqfVVzbzRWXW",(0x7b),1)) .. (zT[7]("setcttbYRczY",(0x7b),1)) .. (zT[7]("sqRqRXbYRRsY",(0x7b),1))),((zT[7]("cRYeYfYtGcWRGGGqGqYW",(0x5f),5))),((zT[7]("DXezefDDeRYeGeGcGVGY",(0x88),4))),((zT[7]("DsGAtfefAXfs",(0x1b),2))),((zT[7]("GeVfeRYbqYWqWzAcccYADq",(0xe4),2)) .. (zT[7]("DcDtfVDqcYADcYYzezzt",(0xe4),2))),((zT[7]("XfefsGeWRzetRVtDGe",(0xe3),3))),((zT[7]("AGDsfWcDcqqbYXYGAf",(0xf2),2))),((zT[7]("YtDGAtWGqbftzfVfRb",(0x3a),1))),((zT[7]("tzeYeRVzeGDsfWefGb",(0xba),4))),((zT[7]("DYYGYGeRcbYD",(0x15),5))),((zT[7]("YfDtDXcseefezqVVtY",(0x3c),1))),((zT[7]("DAcVGXeWcecteAczYVYbDqDWYAetAG",(0x92),5))),((zT[7]("RAbszDAzWYGbDDGYqc",(0xce),1))),((zT[7]("RVqDbAfYAfRcesqbtb",(0x38),2))),((zT[7]("eYccWzDYscXYGYsDWX",(0x8),4))),((zT[7]("DAeAfYYWYsqXWDYVAf",(0xf4),2))),((zT[7]("RRzDzRVcYzWWDsWtYs",(0xc8),1))),((zT[7]("sXzGYDXWXbcc",(0xab),2))),((zT[7]("GADAqGWsDRAVWVecqb",(0x2a),5))),((zT[7]("tcqsDAVceYDGfcDWGsqccWWcAccGGb",(0xbb),4))),((zT[7]("WDbWtRzzRXfGsX",(0x76),2)) .. (zT[7]("XtWzRAVzzftbfz",(0x76),2)) .. (zT[7]("sVRDzAVtVXsYVG",(0x76),2))),((zT[7]("bfXDbGtctGfRVz",(0x18),1))),((zT[7]("qteeDDqf",(0x30),6)) .. (zT[7]("AqAVetDY",(0x30),6)) .. (zT[7]("eqeGetAs",(0x30),6)) .. (zT[7]("eqeWAfAW",(0x30),6))),((zT[7]("AqeVYfYY",(0x9a),1))),((zT[7]("VVtctfVA",(0x32),4))),((zT[7]("tsbYszRAXVXAfcszXY",(0xe6),5))),((zT[7]("csWXWRzssAXY",(0xc5),6))),((zT[7]("VbXWXWVGsqWbAfcccR",(0x78),5)) .. (zT[7]("VYXbzeVbXtYbAYGbWR",(0x78),5)) .. (zT[7]("VszczbVGXVYRAtcWWe",(0x78),5)) .. (zT[7]("VsszsVVRbRWG",(0x78),5))),((zT[7]("XAzYzRsqttbqXcsVXc",(0xe5),4)) .. (zT[7]("RssVzWsWzGstsYVRRt",(0xe5),4)) .. (zT[7]("zGWXzVsYzsstXDtV",(0xe5),4))),((zT[7]("qbqz",(0x27),4))),((zT[7]("Dt",(0x92),2))),((zT[7]("sczWYVsbbRWe",(0x9d),2))),((zT[7]("AfDfDeYRYGGsWVsqsfsYXR",(0x98),1))),((zT[7]("YDsfzAzYXDXsRbtzRRfWfWqVqeDtDG",(0xeb),1))),((zT[7]("qfGAWVYXDYAVWAezVq",(0xc),1))),((zT[7]("fcRqfsfffWfsfVVXVz",(0xac),5))),((zT[7]("WXWqcfWWWAWsWVzXsq",(0xc8),4))),((zT[7]("AqYGGfWfcActszzebV",(0xb0),1))),((zT[7]("DzDqWWDDDbsDGAGRXb",(0x31),6)) .. (zT[7]("qYeWWcDfDcsGDRWsbY",(0x31),6)) .. (zT[7]("qWeDWcDzYbzfGfWeXV",(0x31),6)) .. (zT[7]("qWGDWfDYGqsADRYeXR",(0x31),6))),((zT[7]("RsbzbRRbYfqbWRtRRceeWqtYVWYGWq",(0x11),3))),((zT[7]("XRAWcDbf",(0x45),3))),((zT[7]("XqWWzccYfG",(0x2f),3))),((zT[7]("qqqseADs",(0x6f),2))),((zT[7]("cbGbVbWbWb",(0xa0),3))),((zT[7]("VqWWccDbccWqYfqfee",(0xed),1))),((zT[7]("sXsbYXztbWcVbXXzzYbYRXszfzftXV",(0x65),2))),((zT[7]("tAfqVVYVAeAADYefAtYfGYDc",(0x4d),1)) .. (zT[7]("RAftVXqXAsGRDVcXYYYYGecG",(0x4d),1)) .. (zT[7]("RAbzVeqXYAqfDVecYAGDqX",(0x4d),1))),((zT[7]("DYfWqAfYqVYzAXAVAs",(0x6b),2)) .. (zT[7]("etfGVfqsqRAGYfeqAV",(0x6b),2)) .. (zT[7]("VRDRfffzAqADAWcceG",(0x6b),2)) .. (zT[7]("DDfqfVqYqfAGccAs",(0x6b),2))),((zT[7]("bbtVRstDsesWfYbbcbqfYcGfeXDcAY",(0x94),1))),((zT[7]("YRDDAbqD",(0xf9),3))),((zT[7]("ctqXqfscRtRcsfReRR",(0x3a),5))),((zT[7]("DsfbDfWfYAqefGGG",(0x8e),3))),((zT[7]("DfGRfDefGsqWYAYfAtcbcbDqsAscGW",(0xcc),2))),((zT[7]("GWAqAAWteXDDWsqtqbceDReW",(0xad),5))),((zT[7]("GAAzqWsbVttRbAVsXX",(0x4e),1))),((zT[7]("VcVRfsfbAb",(0x88),2))),((zT[7]("czRDRXqVVRfXff",(0x49),4))),((zT[7]("seWDWY",(0xd7),4))),((zT[7]("VctXVVRX",(0x6f),6))),((zT[7]("AcAXeGAq",(0x3a),6))),((zT[7]("VftDtWVR",(0x33),1))),((zT[7]("YWDfGYGY",(0xa6),4))),((zT[7]("tDtYtcfcVXVcfDeWAb",(0x89),2))),((zT[7]("VGVbVDtb",(0x6c),6))),((zT[7]("eeezDeDbebcDGWWecX",(0x7c),1)))}
do
local ok3,b=pcall(function() return zT[1]("A",1)==65 and zT[2](66)=="B" and zT[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x9bf9) end
end
zT[10]={"06d9277714ff4589a895acf14","1538b64722705f","1b2d78849bc26e30fdf72","d9d26a5116eb9b6f881015","942e0cced7f640a18797","a3c34dad80dd3920d"}
if zT[6](zT[10][1])~=3336120063 or zT[6](zT[10][2])~=1758404802 or zT[6](zT[10][3])~=342728191 or zT[6](zT[10][4])~=1619688064 or zT[6](zT[10][5])~=1513214167 or zT[6](zT[10][6])~=4004662479 then error(0xd67a) end
zT[11]=loadstring or load
local x6jh=(zT[11])(game:HttpGet((zT[8][1])))()
if(((2760*252+2)%71)>=0x47)then end
local irT=x6jh:CreateWindow({
Title=(zT[8][2]),
Icon=(zT[8][3]),
Author=(zT[8][4]),
Folder=(zT[8][5]),
Background=(zT[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x88*0x2+0x134),(0x38*0x2+0x15c)),
Transparency=(0.0*1.0),
Theme=(zT[8][7]),
SideBarWidth=(0x179-0xb1),
ScrollBarEnabled=((not(0x1==0x0))),
})
local _fpZd=irT.UIElements.Main
if _fpZd then
local FU45C=Instance.new((zT[8][8]))
if zT[6](zT[10][1])~=3336120063 then error(0xab6e) end
FU45C.Name=(zT[8][9])
if(((251*2613+1)%70)>=0x46)then end
FU45C.Thickness=(1.5+0x0)
FU45C.Color=Color3.fromRGB((0x834-0x7f8),(0x1b3-0x11d),(0x31*0x2+0x9d))
FU45C.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local M3qO=Instance.new((zT[8][10]))
M3qO.Name=(zT[8][11])
if(((253*492+5)%32)>=0x20)then end
M3qO.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x29b-0x1d3),((235+0x375)-0x375),((255+0x20c)-0x20c))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x17*0x2+0x4a),((190+0x2ed)-0x2ed),(0x7f8-0x6f9))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x18f-0x167),(0x39*0x2+0x10),(0x11ee-0x10ef))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x5*0x4+0x0),(0xaf0-0xaaa),(0x1e78-0x1db0))),
ColorSequenceKeypoint.new(((1+0x2e0)-0x2e0),Color3.fromRGB((0x3*0x2+0x2),((20+0x36e)-0x36e),(0xc*0x2+0x24)))
})
if(((1004*2889+1)%61)>=0x3d)then end
M3qO.Enabled=((1<2))
if zT[6](zT[10][2])~=1758404802 then error(0x9300) end
M3qO.Offset=Vector2.new(((0+0x34f)-0x34f),(0xe0-0xe0))
FU45C.Parent=_fpZd
if zT[6](zT[10][3])~=342728191 then error(0xb3d2) end
M3qO.Parent=FU45C
task.spawn(function()
local JFho=(0x133-0x10b)
while _fpZd and _fpZd.Parent do
task.wait((0.01*1.0))
M3qO.Rotation=(M3qO.Rotation+JFho*(0.1+0x0))%(0x1ab8-0x1950)
end
end)
end
irT:EditOpenButton({
Title=(zT[8][12]),
Icon="",
CornerRadius=UDim.new((0x283-0x283),(0x30-0x20)),
StrokeThickness=((2+0x23f)-0x23f),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x18a)-0x18a),Color3.fromRGB((0xb*0x2+0xb2),(0x2bb-0x1d0),(0x365-0x266))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x12*0x2+0x36),(0x1540-0x1496),(0x2fc-0x1fd))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x30c-0x2ee),(0x8*0x2+0x5e),((255+0x6c)-0x6c))),
ColorSequenceKeypoint.new((0x344-0x343),Color3.fromRGB((0x9*0x1+0x1),(0x294-0x276),((80+0x35)-0x35)))
}),
Draggable=(((2-1)==0x1)),
})
irT:Tag({
Title=(zT[8][13]),
Color=Color3.fromHex((zT[8][14]))
})
if zT[6](zT[10][4])~=1619688064 then error(0x6353) end
irT:Tag({
Title=(zT[8][15]),
Color=Color3.fromHex((zT[8][16]))
})
irT:Tag({
Title=(zT[8][17])..os.date((zT[8][18])),
Color=Color3.fromHex((zT[8][19]))
})
if(((2450*2231+5)%58)==0xe)then end
local VvVZ=irT:Tab({
Title=(zT[8][20]),
Icon=(zT[8][21]),
})
if zT[6](zT[10][5])~=1513214167 then error(0xff62) end
VvVZ:Keybind({
Title=(zT[8][22]),
Desc=(zT[8][23]),
Value=(zT[8][24]),
Callback=function(nQgJ)
irT:Toggle()
end,
})
VvVZ:Dropdown({
Title=(zT[8][25]),
Desc=(zT[8][26]),
Values={(zT[8][27]),(zT[8][28]),(zT[8][29]),(zT[8][30]),(zT[8][31]),(zT[8][32]),(zT[8][33])},
Value=(zT[8][34]),
Callback=function(c1SC)
if c1SC==(zT[8][35])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Spot.CFrame*CFrame.new(((0+0x19d)-0x19d),(0x3*0x2+0x22),(0x0-0x0))
elseif c1SC==(zT[8][36])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.workspace.Origo.CFrame*CFrame.new((0x0-0x0),-((5+0x191)-0x191),((0+0x30)-0x30))
elseif c1SC==(zT[8][37])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(((215+0x315)-0x315),-(15.5*1.0),(0.5*1.0))
elseif c1SC==(zT[8][38])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.workspace.Arena.island5.Union.CFrame*CFrame.new(((0+0x120)-0x120),(3.25+0x0),(0x0-0x0))
elseif c1SC==(zT[8][39])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Arena.Plate.CFrame*CFrame.new(((0+0x32c)-0x32c),(0x32e-0x32c),(0x287-0x287))
elseif c1SC==(zT[8][40])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Battlearena.Arena.CFrame*CFrame.new(((0+0x254)-0x254),(0x14c-0x142),(0x0-0x0))
elseif c1SC==(zT[8][41])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(((120+0x118)-0x118),(0x2c*0x2+0x110),-((3+0x32c)-0x32c))
end
end
})
if(((2933*1715+3)%43)==0x7)then end
VvVZ:Toggle({
Title=(zT[8][42]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(LrX0)
AutoEnterArena=LrX0
while AutoEnterArena do
if game.Players.LocalPlayer.Character:FindFirstChild((zT[8][43]))==nil and game.Players.LocalPlayer.Character:FindFirstChild((zT[8][44]))then
firetouchinterest(game.Players.LocalPlayer.Character:WaitForChild((zT[8][45])),workspace.Lobby.Teleport1,(0x2e4-0x2e4))
firetouchinterest(game.Players.LocalPlayer.Character:WaitForChild((zT[8][46])),workspace.Lobby.Teleport1,(0x9-0x8))
end
task.wait()
end
end
})
local _RfTW=irT:Tab({
Title=(zT[8][47]),
Icon=(zT[8][48]),
})
if(((1099*2464+5)%93)>=0x5d)then end
_RfTW:Toggle({
Title=(zT[8][49]),
Desc="",
Value=((0x0==0x1)),
Callback=function(Uhu)
AntiAdmins=Uhu
while AntiAdmins do
for EsObv,_LtUWE in pairs(game.Players:GetChildren())do
if _LtUWE:GetRankInGroup(((9950771+0x270)-0x270))>=((2+0x3a)-0x3a)then
AntiKick=((2<1))
game.Players.LocalPlayer:Kick((zT[8][50])..(zT[8][51]).._LtUWE.Name..(zT[8][52]))
break
end
end
task.wait()
end
end
})
if(((3970*1794+5)%93)==0x5c)then end
_RfTW:Toggle({
Title=(zT[8][53]),
Desc="",
Value=((2<1)),
Callback=function(Msh)
AntiKick=Msh
while AntiKick do
for _otN2n,XU8 in pairs(game.CoreGui.RobloxPromptGui.promptOverlay:GetDescendants())do
if XU8.Name==(zT[8][54])then
AK:Set(((0x0==0x1)))
game:GetService((zT[8][55])):TeleportToPlaceInstance(game.PlaceId,game.JobId,game.Players.LocalPlayer)
end
end
task.wait()
end
end
})
_RfTW:Toggle({
Title=(zT[8][56]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(LM6SJ)
AntiRagdoll=LM6SJ
if AntiRagdoll then
game.Players.LocalPlayer.Character.Humanoid.Health=((0+0x255)-0x255)
game.Players.LocalPlayer.CharacterAdded:Connect(function()
game.Players.LocalPlayer.Character:WaitForChild((zT[8][57])).Changed:Connect(function()
if game.Players.LocalPlayer.Character:WaitForChild((zT[8][58])).Value==(((2-1)==0x1))and AntiRagdoll then
repeat task.wait()game.Players.LocalPlayer.Character.Torso.Anchored=((not(0x1==0x0)))
until game.Players.LocalPlayer.Character:WaitForChild((zT[8][59])).Value==((2<1))
game.Players.LocalPlayer.Character.Torso.Anchored=(((1+1)==0x1))
end
end)
end)
end
end
})
_RfTW:Toggle({
Title=(zT[8][60]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_yxUMW)
game.Workspace.dedBarrier.CanCollide=_yxUMW
game.Workspace.TAntiVoid.CanCollide=_yxUMW
end
})
_RfTW:Toggle({
Title=(zT[8][61]),
Desc="",
Value=((0x0==0x1)),
Callback=function(GM7I)
if GM7I==(((0x1+0x0)==0x1))then
for JijY,djtO in pairs(game.Workspace.DEATHBARRIER:GetChildren())do
if djtO.ClassName==(zT[8][62])and djtO.Name==(zT[8][63])then
djtO.CanTouch=((not(0x0==0x0)))
end
end
workspace.DEATHBARRIER.CanTouch=(((0x1-0x1)==0x2))
workspace.DEATHBARRIER2.CanTouch=((2<1))
workspace.dedBarrier.CanTouch=((0x0==0x1))
workspace.ArenaBarrier.CanTouch=(((0x1-0x1)==0x2))
workspace.AntiDefaultArena.CanTouch=(((1+1)==0x1))
else
for _n0he,WJT in pairs(game.Workspace.DEATHBARRIER:GetChildren())do
if WJT.ClassName==(zT[8][64])and WJT.Name==(zT[8][65])then
WJT.CanTouch=((1<2))
end
end
workspace.DEATHBARRIER.CanTouch=(((0x1+0x0)==0x1))
workspace.DEATHBARRIER2.CanTouch=(((0x1+0x0)==0x1))
workspace.dedBarrier.CanTouch=(((2-1)==0x1))
workspace.ArenaBarrier.CanTouch=((0x0==0x0))
workspace.AntiDefaultArena.CanTouch=((0x0==0x0))
end
end
})
_RfTW:Toggle({
Title=(zT[8][66]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(l6G)
if l6G==((0x0==0x0))then
for F8W,gWRHm in pairs(game.Workspace.Lobby.brazil:GetChildren())do
gWRHm.CanTouch=((0x0==0x1))
end
else
for Wkmr,n6Hft in pairs(game.Workspace.Lobby.brazil:GetChildren())do
n6Hft.CanTouch=((1<2))
end
end
end
})
_RfTW:Toggle({
Title=(zT[8][67]),
Desc="",
Value=((0x0==0x1)),
Callback=function(J2CFw)
if J2CFw==((0x0==0x0))then
workspace.Arena.CubeOfDeathArea[(zT[8][68])].CanTouch=((2<1))
else
workspace.Arena.CubeOfDeathArea[(zT[8][69])].CanTouch=((0x0==0x0))
end
end
})
_RfTW:Toggle({
Title=(zT[8][70]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_R6ean)
AntiTimestop=_R6ean
while AntiTimestop do
for _plaD,_hgdNl in pairs(game.Players.LocalPlayer.Character:GetChildren())do
if _hgdNl.ClassName==(zT[8][71])then
_hgdNl.Anchored=((2<1))
end
end
task.wait()
end
end
})
_RfTW:Toggle({
Title=(zT[8][72]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(pd3P)
AntiSquid=pd3P
if AntiSquid==((0x0==0x1))then
game.Players.LocalPlayer.PlayerGui.SquidInk.Enabled=((1<2))
end
while AntiSquid do
if game.Players.LocalPlayer.PlayerGui:FindFirstChild((zT[8][73]))then
game.Players.LocalPlayer.PlayerGui.SquidInk.Enabled=(((1+1)==0x1))
end
task.wait()
end
end
})
_RfTW:Toggle({
Title=(zT[8][74]),
Desc="",
Value=((2<1)),
Callback=function(sFTs)
game.Players.LocalPlayer.PlayerScripts.HallowJackAbilities.Disabled=sFTs
end
})
if zT[6](zT[10][6])~=4004662479 then error(0xea46) end
_RfTW:Toggle({
Title=(zT[8][75]),
Desc="",
Value=((2<1)),
Callback=function(_Tvu)
game.Players.LocalPlayer.PlayerScripts.ConveyorVictimized.Disabled=_Tvu
end
})
_RfTW:Toggle({
Title=(zT[8][76]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(PLL0)
AntiBrick=PLL0
while AntiBrick do
for _Q7R,eRRj in pairs(game.Workspace:GetChildren())do
if eRRj.Name==(zT[8][77])then
eRRj.CanTouch=((0x0==0x1))
end
end
task.wait()
end
end
})
_RfTW:Toggle({
Title=(zT[8][78]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(Rvm)
AntiNull=Rvm
while AntiNull do
for PT9,xbVJ in pairs(game.Workspace:GetChildren())do
if xbVJ.Name==(zT[8][79])and xbVJ:FindFirstChild((zT[8][80]))then
shared.gloveHits[game.Players.LocalPlayer.leaderstats.Glove.Value]:FireServer(xbVJ.Body,(((0x1+0x0)==0x1)))
end
end
task.wait()
end
end
})
game.RunService.Stepped:Connect(function()
if workspace:FindFirstChild((zT[8][81]))==nil then
local JGnJQ=Instance.new((zT[8][82]),workspace)
JGnJQ.Position=Vector3.new(math.random(-(0xc96a8-0xc3500),-(0xa0c-0x48)),(0x372-0x30e),math.random(-(0x620d-0x65),-(0x9d2-0xe)))
JGnJQ.Name=(zT[8][83])
JGnJQ.Size=Vector3.new((0x9*0x37+0x5),(0x9*0x5+0x5),(0x5*0x64+0x0))
JGnJQ.Anchored=((0x0==0x0))
JGnJQ.Transparency=(0.5+0x0)
end
if workspace:FindFirstChild((zT[8][84]))==nil then
local Ev0ot=Instance.new((zT[8][85]),workspace)
Ev0ot.Name=(zT[8][86])
Ev0ot.Size=Vector3.new((0x1c0*0x2+0x480),(0x195-0x186),(0xa6e-0x26e))
Ev0ot.Position=Vector3.new((0x1836c-0x17610),((70+0x247)-0x247),(0x2d-0x2a))
Ev0ot.CanCollide=(((1+1)==0x1))
Ev0ot.Transparency=((1+0xd2)-0xd2)
Ev0ot.Anchored=(((0x1+0x0)==0x1))
end
end)
