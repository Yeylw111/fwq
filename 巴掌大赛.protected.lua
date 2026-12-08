--[[ This file is protected by ylw ]]
local hv={}
hv[1],hv[2],hv[3]=string.byte,string.char,table.concat
hv[4]=(function()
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
hv[6]=function(s)
local h=0
for i=1,#s do h=(h*131+hv[1](s,i))%0x100000000 end
return h%0x100000000
end
hv[5]={}
do local t="bescqYzGfRADVtWX" for i=1,#t do hv[5][hv[1](t,i)]=i-1 end end
hv[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=hv[2](hv[4](hv[5][hv[1](s,i*2-1)]*16+hv[5][hv[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=hv[2]((hv[5][hv[1](s,i*2-1)]*16+hv[5][hv[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=hv[4](hv[5][hv[1](s,i*2-1)]*16+hv[5][hv[1](s,i*2)],(k*j)%256) o[j]=hv[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=hv[2]((hv[5][hv[1](s,i*2-1)]*16+hv[5][hv[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=hv[2](hv[4](hv[5][hv[1](s,i*2-1)]*16+hv[5][hv[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=hv[5][hv[1](s,i*2-1)]*16+hv[5][hv[1](s,i*2)] o[j]=hv[2]((255-((e-(k+j*9)%256))%256)) end
end
return hv[3](o)
end
hv[8]={((hv[7]("fYfqfGfzfAVztbstGGzRGVsbGzGtzcGszfqsYzYYqVYWqV",(0x75),5)) .. (hv[7]("fsRWfGRcRGfftezezAzYsqYGGqztGDztsVeeesbRbqbcYt",(0x75),5)) .. (hv[7]("ffRzfbtRReRRRWzzGzsGzzzXGfGAcfGGGVqRqtbfYtYqYD",(0x75),5))),((hv[7]("qeqqGqsYeReqsq",(0x68),6))),((hv[7]("WcVYYYzz",(0x31),3))),((hv[7]("AGRYRDcDftzX",(0x6),2))),((hv[7]("tGVttVAqWXfYfV",(0x8e),1))),((hv[7]("tfDzetGzAbXDcbtXRfYcAfDzcbRAYqsAAtDGRRbGRbADGqRteVbsqVRzzqqAbYDWYRRsRVssqqcXDYzXbRGcRV",(0x1a),3)) .. (hv[7]("csVVeGeqqXWeRDttcGtRtcGYbXReqDVtDGGXczqbVAWqWWRRssXVYYtbeAqqWWffXzbVqzAbqAGbYXbfssqV",(0x1a),3))),((hv[7]("GDRcRXRc",(0xc4),4))),((hv[7]("bbsDcVbfXDXRVftY",(0x48),1))),((hv[7]("RVftfbGqzRfezzqtqtzW",(0xa8),6))),((hv[7]("bWeGszezbzbWbqeYetbs",(0xac),5))),((hv[7]("sebAeVbRsfbbeqeVeseDWXXb",(0xb0),5))),((hv[7]("ffDqDGfttfYVGG",(0xb7),1))),((hv[7]("zXbfeWzssYes",(0x72),4)) .. (hv[7]("zWsfszYXscsz",(0x72),4)) .. (hv[7]("zXcVcGzebceR",(0x72),4))),((hv[7]("RDAYftRGGXfRYX",(0x35),2))),((hv[7]("WDXWsAWstfesDsAtXWVYVeWf",(0xfc),2))),((hv[7]("cWcGqzcXcfcebG",(0xdd),2))),((hv[7]("WYDbfRVsDtVVAfVVtWRVeYcDAzfR",(0xf3),1))),((hv[7]("qqGAzRsbYXqWeRqq",(0x61),6))),((hv[7]("VqtqVWtYtsVtVY",(0x5a),4))),((hv[7]("ReGAtefDfeDDYDYzAGzWzARe",(0xa5),2))),((hv[7]("AfARfWRzfc",(0x6c),5))),((hv[7]("ebbfRztzDefb",(0x5c),6))),((hv[7]("seGqzDsGYe",(0x61),5)) .. (hv[7]("qqstqcGWcG",(0x61),5)) .. (hv[7]("qRqXsWzbqD",(0x61),5)) .. (hv[7]("sbqqGesDqW",(0x61),5)) .. (hv[7]("YA",(0x61),5))),((hv[7]("AttsGbAqDWYYAfGAcA",(0x17),6))),((hv[7]("VGARbAqbRqYWVtAsGs",(0xc),3))),((hv[7]("YDzDRGcYccfseRsWzt",(0x81),2))),((hv[7]("tcAzAGtDWXtAAsXftz",(0x99),5))),((hv[7]("sbczzGecbXYq",(0x66),2))),((hv[7]("fGzqsffbYWbXqzqXXe",(0xd2),6))),((hv[7]("csbDDYeVRYbfzzbsRXqbtRtsbVeYqR",(0xd7),3))),((hv[7]("fVYGARzYcDRqceqXGX",(0x93),2))),((hv[7]("DRVGXXzzeYcYqXcDGW",(0x4f),1))),((hv[7]("VeRVtWGsGYVAGDfeDz",(0xc8),2))),((hv[7]("qfXttVcRtWtqsAXstz",(0x98),4))),((hv[7]("VRAVARttRYAbAqXztV",(0x16),5))),((hv[7]("cbGXzReDAzff",(0xca),1))),((hv[7]("sbXtVeeRXGAftXWffA",(0x6b),6))),((hv[7]("DDWRzWqfXfbWRRcAWWWAYAqWYRYDzW",(0xf0),3))),((hv[7]("cDYeGccRYYqA",(0xe8),5)) .. (hv[7]("czYVGRcRYAqG",(0xe8),5)) .. (hv[7]("cqGtqGcAYYzs",(0xe8),5)) .. (hv[7]("czqAzc",(0xe8),5))),((hv[7]("zVGscRqWYYWAYb",(0x6),3))),((hv[7]("XqDVDDfs",(0xaf),1)) .. (hv[7]("tsAzDXfG",(0xaf),1)) .. (hv[7]("WWAzDRRG",(0xaf),1)) .. (hv[7]("WVAfAqRG",(0xaf),1))),((hv[7]("ttXYWVWA",(0x66),4))),((hv[7]("RADAftRt",(0xc5),1))),((hv[7]("WWfVRcVfDeVfDtWets",(0xfa),1))),((hv[7]("WRtftzVRVeAt",(0x18),6))),((hv[7]("sfGVGqcXqDYfbqGYGXbcqX",(0x66),5)) .. (hv[7]("qDcAGfGWcqzszRbezfzGbA",(0x66),5)) .. (hv[7]("zeGccsqfYtcDGbGVbfYzzq",(0x66),5))),((hv[7]("bVcYWqtVteWR",(0x29),6)) .. (hv[7]("XsbYsVtfVVtb",(0x29),6)) .. (hv[7]("eAcYtAtWVetb",(0x29),6)) .. (hv[7]("XRWeWRtWVzVV",(0x29),6)) .. (hv[7]("bVVt",(0x29),6))),((hv[7]("bfqG",(0x45),3))),((hv[7]("bA",(0x98),3))),((hv[7]("bVGbYRbzqRYz",(0x71),5))),((hv[7]("YXYqqAqYqeefccsRsYeWWA",(0x9e),2))),((hv[7]("bRbYbXbceRbcetbzszetbRbfWfWGWs",(0x2d),5))),((hv[7]("fRccqfGzecqszDsbez",(0x5b),4))),((hv[7]("cfqsqccDqecRcqsfss",(0x15),4))),((hv[7]("cGsteteqbfbAXWXDbe",(0x4b),6))),((hv[7]("AzzbzRGXqGYRsWsAcf",(0xe7),1))),((hv[7]("zRsszzYWbzYfqtWW",(0xcb),6)) .. (hv[7]("sVzczVbWzzsRWteR",(0xcb),6)) .. (hv[7]("GcYbeVYVcRXtYYcc",(0xcb),6)) .. (hv[7]("GqscGfzsbfYVqbWt",(0xcb),6)) .. (hv[7]("zYsRWtcG",(0xcb),6))),((hv[7]("VRVbbfAGVsWXAqDztRARRqVzfDzADq",(0xc4),2))),((hv[7]("eebfXbtf",(0x81),2))),((hv[7]("cesssGetbV",(0xc3),2))),((hv[7]("VqDDAcfD",(0x34),2))),((hv[7]("ctVWVAVDVb",(0x3e),5))),((hv[7]("DWRttRRWRAVezsYtAV",(0xc0),2))),((hv[7]("ssqYqbczGWztctzzGWbqGcYebWGczz",(0xe2),5))),((hv[7]("VRDfDbzzAqDeRRRGqtRGfRcWGtGRGbGWztsf",(0xa6),4)) .. (hv[7]("DWGbDcADAsAWRDYsRzRVqcfRfsfbGDGtsW",(0xa6),4))),((hv[7]("tRtftzRztAVRttAGWYAGAtWWDYDeDzAWDYVf",(0xd5),5)) .. (hv[7]("VqRbtDtctfVWtDWsAVDVWDAYDfDfDDARXq",(0xd5),5))),((hv[7]("ecfVRtXRRsDtAeWRVcftXsbYGAeVee",(0xe9),1))),((hv[7]("tWtYDtAY",(0x4e),2))),((hv[7]("XfAYDAAtWbWefsVRcR",(0x10),1))),((hv[7]("YWVtXAXGzszbztff",(0xbd),3))),((hv[7]("bVXXYfeVbsqqXAWVsWWbWbeDDADYbq",(0x18),2))),((hv[7]("cGYbzeetDADcVRAtDDAsWVVG",(0xc5),1))),((hv[7]("AcAzWzDGfWtbGbzDDA",(0xce),2))),((hv[7]("zGGDGeGszV",(0xe9),4))),((hv[7]("VbDtDsbssVbAeX",(0x18),1))),((hv[7]("qDqYzb",(0xa1),6))),((hv[7]("zDqXYceX",(0xd6),2))),((hv[7]("AAGzGVYq",(0xec),1))),((hv[7]("AsRWGWzt",(0xe5),1))),((hv[7]("RRAGfDfY",(0xbd),1))),((hv[7]("YeqRzYGAGfqsGfGcGR",(0x81),5))),((hv[7]("DDeAzfDA",(0xbf),3))),((hv[7]("btbDbAWAXzXAWtDRVY",(0x6a),2)))}
do
local ok3,b=pcall(function() return hv[1]("A",1)==65 and hv[2](66)=="B" and hv[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xa293) end
end
hv[10]={"3908b66701a10d714f5e","89a182d67e45057b1c57ff735","3396659d2952289","df6f22a46e0e68dc"}
if hv[6](hv[10][1])~=2010533708 or hv[6](hv[10][2])~=166302481 or hv[6](hv[10][3])~=487246388 or hv[6](hv[10][4])~=849326710 then error(0x29e9) end
hv[11]=loadstring or load
local _ljy=(hv[11])(game:HttpGet((hv[8][1])))()
local _aZG=_ljy:CreateWindow({
Title=(hv[8][2]),
Icon=(hv[8][3]),
Author=(hv[8][4]),
Folder=(hv[8][5]),
Background=(hv[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset(((580+0x1b5)-0x1b5),(0x102c-0xe60)),
Transparency=(0.0*1.0),
Theme=(hv[8][7]),
SideBarWidth=(0xe*0xe+0x4),
ScrollBarEnabled=((1<2)),
})
local gSPb=_aZG.UIElements.Main
if(((831*2279+4)%68)==0x11)then end
if gSPb then
local IuGV=Instance.new((hv[8][8]))
IuGV.Name=(hv[8][9])
IuGV.Thickness=(1.5+0x0)
if hv[6](hv[10][1])~=2010533708 then error(0x71a6) end
IuGV.Color=Color3.fromRGB(((60+0x283)-0x283),(0x20*0x4+0x16),((255+0x2ca)-0x2ca))
if(((2705*2361+1)%87)==0x15)then end
IuGV.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _C0Sm=Instance.new((hv[8][10]))
_C0Sm.Name=(hv[8][11])
_C0Sm.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((200+0x2d7)-0x2d7),(0x10*0x2+0xcb),(0x1de2-0x1ce3))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0xd20-0xca8),(0xd*0xe+0x8),(0x40a-0x30b))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0xe*0x2+0xc),(0xb*0x2+0x6c),(0x8*0x1f+0x7))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x14*0x1+0x0),((70+0x13d)-0x13d),(0x2e*0x2+0x6c))),
ColorSequenceKeypoint.new((0x16-0x15),Color3.fromRGB((0x128-0x120),(0x10*0x1+0x4),(0x30c-0x2d0)))
})
if(((837*2690+1)%23)>=0x17)then end
_C0Sm.Enabled=(((2-1)==0x1))
_C0Sm.Offset=Vector2.new((0x37a-0x37a),((0+0x31f)-0x31f))
if hv[6](hv[10][2])~=166302481 then error(0x694a) end
IuGV.Parent=gSPb
if(((310*2034+6)%66)>=0x42)then end
_C0Sm.Parent=IuGV
task.spawn(function()
local _DNy=(0x3*0x2+0x22)
while gSPb and gSPb.Parent do
task.wait((0.01*1.0))
_C0Sm.Rotation=(_C0Sm.Rotation+_DNy*(0.1+0x0))%(0x20*0xb+0x8)
end
end)
end
if hv[6](hv[10][3])~=487246388 then error(0xdeb7) end
_aZG:EditOpenButton({
Title=(hv[8][12]),
Icon="",
CornerRadius=UDim.new((0xfb-0xfb),(0x5*0x2+0x6)),
StrokeThickness=(0x94-0x92),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x1c20-0x1b58),(0x3ac-0x2c1),((255+0x335)-0x335))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x1d*0x2+0x20),(0x19*0x6+0x14),(0x39b-0x29c))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x276-0x258),(0xb9a-0xb2c),(0x24*0x7+0x3))),
ColorSequenceKeypoint.new((0x4e-0x4d),Color3.fromRGB(((10+0x36b)-0x36b),(0x1c2-0x1a4),(0x166-0x116)))
}),
Draggable=(((2-1)==0x1)),
})
if hv[6](hv[10][4])~=849326710 then error(0xe342) end
_aZG:Tag({
Title=(hv[8][13]),
Color=Color3.fromHex((hv[8][14]))
})
_aZG:Tag({
Title=(hv[8][15]),
Color=Color3.fromHex((hv[8][16]))
})
if(((47*1586+4)%79)==0x1d)then end
_aZG:Tag({
Title=(hv[8][17])..os.date((hv[8][18])),
Color=Color3.fromHex((hv[8][19]))
})
local _gJ6=_aZG:Tab({
Title=(hv[8][20]),
Icon=(hv[8][21]),
})
if hv[6](hv[10][1])~=2010533708 then error(0xadc9) end
_gJ6:Dropdown({
Title=(hv[8][22]),
Desc=(hv[8][23]),
Values={(hv[8][24]),(hv[8][25]),(hv[8][26]),(hv[8][27]),(hv[8][28]),(hv[8][29]),(hv[8][30])},
Value=(hv[8][31]),
Callback=function(kr90)
if kr90==(hv[8][32])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Spot.CFrame*CFrame.new((0x1d-0x1d),((40+0x27b)-0x27b),(0xcf-0xcf))
elseif kr90==(hv[8][33])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.workspace.Origo.CFrame*CFrame.new((0xfa-0xfa),-(0x2e3-0x2de),(0x0-0x0))
elseif kr90==(hv[8][34])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((0x321-0x24a),-(15.5+0x0),(0.5*1.0))
elseif kr90==(hv[8][35])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.workspace.Arena.island5.Union.CFrame*CFrame.new(((0+0x29a)-0x29a),(3.25*1.0),(0x0-0x0))
elseif kr90==(hv[8][36])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Arena.Plate.CFrame*CFrame.new(((0+0x170)-0x170),((2+0x295)-0x295),(0x54-0x54))
elseif kr90==(hv[8][37])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Battlearena.Arena.CFrame*CFrame.new(((0+0x1d0)-0x1d0),(0x96-0x8c),(0x358-0x358))
elseif kr90==(hv[8][38])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((0x1e0-0x168),(0xf78-0xe10),-((3+0x30b)-0x30b))
end
end
})
_gJ6:Toggle({
Title=(hv[8][39]),
Desc="",
Value=((2<1)),
Callback=function(Gsd)
AutoEnterArena=Gsd
while AutoEnterArena do
if game.Players.LocalPlayer.Character:FindFirstChild((hv[8][40]))==nil and game.Players.LocalPlayer.Character:FindFirstChild((hv[8][41]))then
firetouchinterest(game.Players.LocalPlayer.Character:WaitForChild((hv[8][42])),workspace.Lobby.Teleport1,(0xc0-0xc0))
firetouchinterest(game.Players.LocalPlayer.Character:WaitForChild((hv[8][43])),workspace.Lobby.Teleport1,(0x90-0x8f))
end
task.wait()
end
end
})
if hv[6](hv[10][2])~=166302481 then error(0xc0c7) end
local kXdwj=_aZG:Tab({
Title=(hv[8][44]),
Icon=(hv[8][45]),
})
kXdwj:Toggle({
Title=(hv[8][46]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(x6l)
AntiAdmins=x6l
while AntiAdmins do
for APX8D,xiKE in pairs(game.Players:GetChildren())do
if xiKE:GetRankInGroup((0x4*0x25f58c+0x3))>=(0xbc-0xba)then
AntiKick=((not(0x0==0x0)))
game.Players.LocalPlayer:Kick((hv[8][47])..(hv[8][48])..xiKE.Name..(hv[8][49]))
break
end
end
task.wait()
end
end
})
kXdwj:Toggle({
Title=(hv[8][50]),
Desc="",
Value=((2<1)),
Callback=function(CfmDf)
AntiKick=CfmDf
while AntiKick do
for a9X,_fGC in pairs(game.CoreGui.RobloxPromptGui.promptOverlay:GetDescendants())do
if _fGC.Name==(hv[8][51])then
AK:Set(((2<1)))
game:GetService((hv[8][52])):TeleportToPlaceInstance(game.PlaceId,game.JobId,game.Players.LocalPlayer)
end
end
task.wait()
end
end
})
if hv[6](hv[10][3])~=487246388 then error(0x9a05) end
kXdwj:Toggle({
Title=(hv[8][53]),
Desc="",
Value=((0x0==0x1)),
Callback=function(ZaSg)
AntiRagdoll=ZaSg
if AntiRagdoll then
game.Players.LocalPlayer.Character.Humanoid.Health=(0x1ac-0x1ac)
game.Players.LocalPlayer.CharacterAdded:Connect(function()
game.Players.LocalPlayer.Character:WaitForChild((hv[8][54])).Changed:Connect(function()
if game.Players.LocalPlayer.Character:WaitForChild((hv[8][55])).Value==(((2-1)==0x1))and AntiRagdoll then
repeat task.wait()game.Players.LocalPlayer.Character.Torso.Anchored=((not(0x1==0x0)))
until game.Players.LocalPlayer.Character:WaitForChild((hv[8][56])).Value==((2<1))
game.Players.LocalPlayer.Character.Torso.Anchored=((0x0==0x1))
end
end)
end)
end
end
})
kXdwj:Toggle({
Title=(hv[8][57]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(Pmj)
game.Workspace.dedBarrier.CanCollide=Pmj
game.Workspace.TAntiVoid.CanCollide=Pmj
end
})
if hv[6](hv[10][4])~=849326710 then error(0x8a67) end
kXdwj:Toggle({
Title=(hv[8][58]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(adHK)
if adHK==((not(0x1==0x0)))then
for ax43B,bc35 in pairs(game.Workspace.DEATHBARRIER:GetChildren())do
if bc35.ClassName==(hv[8][59])and bc35.Name==(hv[8][60])then
bc35.CanTouch=((not(0x0==0x0)))
end
end
workspace.DEATHBARRIER.CanTouch=(((1+1)==0x1))
workspace.DEATHBARRIER2.CanTouch=((not(0x0==0x0)))
workspace.dedBarrier.CanTouch=(((0x1-0x1)==0x2))
workspace.ArenaBarrier.CanTouch=((2<1))
workspace.AntiDefaultArena.CanTouch=(((0x1-0x1)==0x2))
else
for Fr3s,FeI8j in pairs(game.Workspace.DEATHBARRIER:GetChildren())do
if FeI8j.ClassName==(hv[8][61])and FeI8j.Name==(hv[8][62])then
FeI8j.CanTouch=(((0x1+0x0)==0x1))
end
end
workspace.DEATHBARRIER.CanTouch=((0x0==0x0))
workspace.DEATHBARRIER2.CanTouch=((not(0x1==0x0)))
workspace.dedBarrier.CanTouch=(((0x1+0x0)==0x1))
workspace.ArenaBarrier.CanTouch=((1<2))
workspace.AntiDefaultArena.CanTouch=((1<2))
end
end
})
kXdwj:Toggle({
Title=(hv[8][63]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_PW4hD)
if _PW4hD==((not(0x1==0x0)))then
for td1M,_qOf in pairs(game.Workspace.Lobby.brazil:GetChildren())do
_qOf.CanTouch=(((1+1)==0x1))
end
else
for _K5qjk,aPYK in pairs(game.Workspace.Lobby.brazil:GetChildren())do
aPYK.CanTouch=(((0x1+0x0)==0x1))
end
end
end
})
if(((3156*1479+2)%48)==0x20)then end
kXdwj:Toggle({
Title=(hv[8][64]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(BxPH8)
if BxPH8==((not(0x1==0x0)))then
workspace.Arena.CubeOfDeathArea[(hv[8][65])].CanTouch=(((0x1-0x1)==0x2))
else
workspace.Arena.CubeOfDeathArea[(hv[8][66])].CanTouch=((1<2))
end
end
})
kXdwj:Toggle({
Title=(hv[8][67]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(zPnA)
AntiTimestop=zPnA
while AntiTimestop do
for Eyms,_Hqz in pairs(game.Players.LocalPlayer.Character:GetChildren())do
if _Hqz.ClassName==(hv[8][68])then
_Hqz.Anchored=((0x0==0x1))
end
end
task.wait()
end
end
})
kXdwj:Toggle({
Title=(hv[8][69]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_P9oK)
AntiSquid=_P9oK
if AntiSquid==(((0x1-0x1)==0x2))then
game.Players.LocalPlayer.PlayerGui.SquidInk.Enabled=((not(0x1==0x0)))
end
while AntiSquid do
if game.Players.LocalPlayer.PlayerGui:FindFirstChild((hv[8][70]))then
game.Players.LocalPlayer.PlayerGui.SquidInk.Enabled=(((1+1)==0x1))
end
task.wait()
end
end
})
kXdwj:Toggle({
Title=(hv[8][71]),
Desc="",
Value=((0x0==0x1)),
Callback=function(YHlKI)
game.Players.LocalPlayer.PlayerScripts.HallowJackAbilities.Disabled=YHlKI
end
})
if(((1350*1372+3)%29)==0xc)then end
kXdwj:Toggle({
Title=(hv[8][72]),
Desc="",
Value=((2<1)),
Callback=function(_diZR)
game.Players.LocalPlayer.PlayerScripts.ConveyorVictimized.Disabled=_diZR
end
})
if hv[6](hv[10][1])~=2010533708 then error(0x8db9) end
kXdwj:Toggle({
Title=(hv[8][73]),
Desc="",
Value=((0x0==0x1)),
Callback=function(Co6)
AntiBrick=Co6
while AntiBrick do
for _ULYh,fUwTJ in pairs(game.Workspace:GetChildren())do
if fUwTJ.Name==(hv[8][74])then
fUwTJ.CanTouch=((2<1))
end
end
task.wait()
end
end
})
kXdwj:Toggle({
Title=(hv[8][75]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_D0Di)
AntiNull=_D0Di
while AntiNull do
for _N9C,xBdE in pairs(game.Workspace:GetChildren())do
if xBdE.Name==(hv[8][76])and xBdE:FindFirstChild((hv[8][77]))then
shared.gloveHits[game.Players.LocalPlayer.leaderstats.Glove.Value]:FireServer(xBdE.Body,((1<2)))
end
end
task.wait()
end
end
})
game.RunService.Stepped:Connect(function()
if workspace:FindFirstChild((hv[8][78]))==nil then
local ewZ=Instance.new((hv[8][79]),workspace)
ewZ.Position=Vector3.new(math.random(-(0xaae60-0xa4cb8),-((2500+0x3a)-0x3a)),(0x5dc-0x578),math.random(-(0x6427-0x27f),-((2500+0x2fc)-0x2fc)))
ewZ.Name=(hv[8][80])
ewZ.Size=Vector3.new((0x26*0x2+0x1a8),(0x15e-0x12c),(0xdac-0xbb8))
ewZ.Anchored=((0x0==0x0))
ewZ.Transparency=(0.5+0x1-0x1)
end
if workspace:FindFirstChild((hv[8][81]))==nil then
local _DEaK1=Instance.new((hv[8][82]),workspace)
_DEaK1.Name=(hv[8][83])
_DEaK1.Size=Vector3.new((0x28*0x33+0x8),(0x129-0x11a),(0x12*0x71+0xe))
_DEaK1.Position=Vector3.new((0x10b30-0xfdd4),(0x19*0x2+0x14),(0x18-0x15))
_DEaK1.CanCollide=(((0x1-0x1)==0x2))
_DEaK1.Transparency=(0x6-0x5)
_DEaK1.Anchored=(((0x1+0x0)==0x1))
end
end)
