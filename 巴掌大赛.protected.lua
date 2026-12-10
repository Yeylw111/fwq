--[[ This file is protected by ylw ]]
local _ou={}
_ou[1],_ou[2],_ou[3]=string.byte,string.char,table.concat
_ou[4]=(function()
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
_ou[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_ou[1](s,i))%0x100000000 end
return h%0x100000000
end
_ou[5]={}
do local t="csbtfeAGDVYXRzWq" for i=1,#t do _ou[5][_ou[1](t,i)]=i-1 end end
_ou[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_ou[2](_ou[4](_ou[5][_ou[1](s,i*2-1)]*16+_ou[5][_ou[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_ou[2]((_ou[5][_ou[1](s,i*2-1)]*16+_ou[5][_ou[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_ou[4](_ou[5][_ou[1](s,i*2-1)]*16+_ou[5][_ou[1](s,i*2)],(k*j)%256) o[j]=_ou[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_ou[2]((_ou[5][_ou[1](s,i*2-1)]*16+_ou[5][_ou[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_ou[2](_ou[4](_ou[5][_ou[1](s,i*2-1)]*16+_ou[5][_ou[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_ou[5][_ou[1](s,i*2-1)]*16+_ou[5][_ou[1](s,i*2)] o[j]=_ou[2]((255-((e-(k+j*9)%256))%256)) end
end
return _ou[3](o)
end
_ou[8]={((_ou[7]("YfVXeXVzDcDYfctVtzAqAeAbeXfD",(0xd9),2)) .. (_ou[7]("YVVVYsVfDWGXDtAqGAGseGAtfqef",(0xd9),2)) .. (_ou[7]("ARAeeWVzDXVsGAAttbAVAfesseef",(0xd9),2)) .. (_ou[7]("AYYGVsDGDfDcfcGzAVAsAGszsfcq",(0xd9),2)) .. (_ou[7]("YDYeVYfzDAGYAXGcbXAteGfDfz",(0xd9),2))),((_ou[7]("ezGsGcADszeseD",(0xea),4))),((_ou[7]("WeWWRqRe",(0x83),1))),((_ou[7]("zYzRRAsAXfRb",(0x1c),6))),((_ou[7]("qfWsYsWczRzsXs",(0x5e),2))),((_ou[7]("ActYzVzqzzYGsfftDcfzbDcYbDzAccRbXsAWYzGYVDcbcceGRsqqXzXXGD",(0xfe),3)) .. (_ou[7]("VcXWzRsYeDbbtffbRccWbDWXVDqAXfAbsfzqDRXYRVcbDeWbzscYcRWYAD",(0xfe),3)) .. (_ou[7]("XRbYRVtbfsqGWeDXVVeqfzXtWsDGGeVXqVsVYDWAcftbscDqcRXYcX",(0xfe),3))),((_ou[7]("AcGDDfGD",(0xdf),4))),((_ou[7]("sXsbtXcsqcWcqGRR",(0x41),1))),((_ou[7]("AWAzAYAAAstVfffztzcR",(0xc3),2))),((_ou[7]("qDqeqeWDWfzWRfWAzXRA",(0x13),6))),((_ou[7]("fsAYGRAVfDAcGfGRGbGXfqec",(0x80),5))),((_ou[7]("fqYqeVsYcXWDsX",(0xdf),3))),((_ou[7]("XYXcWYYcYGzDDDAARs",(0xd4),2)) .. (_ou[7]("XRVYWRXAYqzAVqVcRc",(0xd4),2))),((_ou[7]("DXYVVtVqDVVeGq",(0x93),4))),((_ou[7]("WeXbYYzGGYGtRGDsGqXXDtAf",(0xfb),4))),((_ou[7]("tDAWGtcfcVAReV",(0xe),1))),((_ou[7]("cDsXDWAYXeGXeeVztztbDGbWesGb",(0x86),2))),((_ou[7]("RbqDWGVWzzRRVGRb",(0xdf),6))),((_ou[7]("bAtAtctGtfbqbG",(0xf8),4))),((_ou[7]("zVqWWbDeqWqsAqttcteGtAet",(0x2f),1))),((_ou[7]("DWGGARGfAz",(0xfd),5))),((_ou[7]("VqttcGYtetqbDAGGWs",(0x9f),3)) .. (_ou[7]("YzcccGRtXscbWAAARs",(0x9f),3))),((_ou[7]("zfWAzqzXWbXRRRRDRcRV",(0x79),4))),((_ou[7]("fVVefWtXVGRcWYbGYctW",(0x1b),3))),((_ou[7]("RWRAbDzDWzcW",(0x23),2))),((_ou[7]("qcqWWtRDRAWDfctWqbVXWA",(0xa8),3)) .. (_ou[7]("AVsssWtttDsAcVsbcWzc",(0xa8),3))),((_ou[7]("qXbcXWqbcRYtqARDDD",(0x65),6))),((_ou[7]("fqsWeRbVeAAVstVqYY",(0x9b),1))),((_ou[7]("fsbsWetGbVRYbtqWYq",(0x8c),6))),((_ou[7]("GWtXbWeYAbfGctfsVX",(0x8b),1))),((_ou[7]("fXWzGbYDYqGe",(0xb),3))),((_ou[7]("tbRtbXRYXeYbXtYqAz",(0xf3),3))),((_ou[7]("bfAsGqsRYqYYqRDtYXYfRezRDRWYtV",(0xc0),1))),((_ou[7]("eAbsGtbqceeWqXsVfV",(0x5d),2))),((_ou[7]("YbRceVDRezeYVXWDeq",(0x1),3))),((_ou[7]("qXfVWWWDXDbWVVsYYW",(0xd0),3))),((_ou[7]("AWGWYYfDfAVebRfsDc",(0x94),2))),((_ou[7]("ccAzVRWDXfXVzsqtze",(0xd9),1))),((_ou[7]("eGAzVWfYfADX",(0x9d),2))),((_ou[7]("DtWtbbGGtWbRecGcfV",(0x5d),1))),((_ou[7]("XqzfDbzWRXAAYeDqfYDfGsbWGefVsb",(0xf3),6))),((_ou[7]("bqRXqzsGYz",(0x8d),6)) .. (_ou[7]("zfscszXVWz",(0x8d),6)) .. (_ou[7]("sXceRcqVsc",(0x8d),6)) .. (_ou[7]("szRXbGsfYq",(0x8d),6)) .. (_ou[7]("zX",(0x8d),6))),((_ou[7]("XeYXVeVVDsGWGW",(0xdb),6))),((_ou[7]("qszRRXWq",(0x2f),6)) .. (_ou[7]("WWWczsRV",(0x2f),6)) .. (_ou[7]("zWzYzsWe",(0x2f),6)) .. (_ou[7]("zWzGzqWG",(0x2f),6))),((_ou[7]("sfcWcsse",(0x55),6))),((_ou[7]("cfsRstss",(0x3f),4))),((_ou[7]("DzcDDfWRsAqAeVReXD",(0x26),3))),((_ou[7]("cfqfqcWGWVzR",(0x6a),4))),((_ou[7]("GRtWbRAzsscbeRctceesceWbfscsqetVcs",(0x66),4)) .. (_ou[7]("szGesYstADbYsDeVqzWWfDWqqsftcXzt",(0x66),4))),((_ou[7]("zXRVRYzbWGDADcDcVc",(0x86),1)) .. (_ou[7]("XtqcRszXXWXsVtRWXq",(0x86),1)) .. (_ou[7]("qAzfRDzVXtXsDeRc",(0x86),1))),((_ou[7]("YYsA",(0x14),3))),((_ou[7]("fc",(0xb3),5))),((_ou[7]("zDYAqVXczzzc",(0x24),1))),((_ou[7]("zzDXYDDAfeesAsRWcztXeY",(0xe),3))),((_ou[7]("fWfbeDbftWtfsYcszsWYWWzqzqYcXe",(0xd),1))),((_ou[7]("fqfzDReGsRGttVsDAb",(0x72),2))),((_ou[7]("DecWbXffWsWYtGRcfW",(0x6b),3))),((_ou[7]("DVDtDtGRGDAAAbeetq",(0xe6),2))),((_ou[7]("DcGYGYGtAqezeVfRtA",(0xdd),2))),((_ou[7]("XbVztGRcVYsGGbsX",(0x45),3)) .. (_ou[7]("fADVzGRGVRcfGfWW",(0x45),3)) .. (_ou[7]("zsGDzcWcfqfsqbfq",(0x45),3)) .. (_ou[7]("RsDzsAccGYeGftbX",(0x45),3)) .. (_ou[7]("DRcfGfDR",(0x45),3))),((_ou[7]("XYXqbGYfWfqReqftReVecXsYtRttRt",(0x5d),3))),((_ou[7]("fqbssbcG",(0x2),3))),((_ou[7]("tzRWRYRXRc",(0xbe),5))),((_ou[7]("eGbXsWcs",(0x4),3))),((_ou[7]("tAtebcsYsX",(0x55),6))),((_ou[7]("RezADYXeYVGbRsXAeG",(0x34),6))),((_ou[7]("RtRbctzcYAWqYtXezDYDVtReAeAcYq",(0xc3),2))),((_ou[7]("DzGRGfbYADGeezeXsseXfzcbfstztffbtsWR",(0xe2),4)) .. (_ou[7]("DbtfGGAqAAGbeqsAeYAccGfzfAfftqfsqb",(0xe2),4))),((_ou[7]("RfGAGcefezVGfVtzbD",(0x94),6)) .. (_ou[7]("XRGteWADeXetDWtqbz",(0x94),6)) .. (_ou[7]("GXXXAWeGeqebfADett",(0x94),6)) .. (_ou[7]("XbeqezeffWftDebD",(0x94),6))),((_ou[7]("YeRbzGDtRRcXAXbtteetfDfqtfAYfX",(0x33),1))),((_ou[7]("RtXRRfRR",(0x14),6))),((_ou[7]("DcqzqbAebDsVeYGsGs",(0x58),1))),((_ou[7]("eWeYbWfbfcfetYse",(0xbb),2))),((_ou[7]("WezbWVWqRDecesesVXsXfetbYseWDz",(0xd3),3))),((_ou[7]("cVGADXqGVRDzztRGzeDfzAzz",(0xdf),1))),((_ou[7]("sbseeebAqztqzqzYbV",(0x3d),2))),((_ou[7]("XDYWYXVzYz",(0xfa),6))),((_ou[7]("ftWDWsVzXqXsYR",(0x9d),4))),((_ou[7]("YfsfGe",(0xe1),3))),((_ou[7]("tDWDqczD",(0x6d),1))),((_ou[7]("GfffbWtY",(0x1a),1))),((_ou[7]("YGYcYDXc",(0xf8),6))),((_ou[7]("ttbqbetV",(0x84),6))),((_ou[7]("bDRDqDzGzVWXYeXWDc",(0x6f),1))),((_ou[7]("GqczcYcX",(0xe),3))),((_ou[7]("XeVzReRAXAVWXbYGVz",(0x9a),4)))}
do
local ok3,b=pcall(function() return _ou[1]("A",1)==65 and _ou[2](66)=="B" and _ou[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x2791) end
end
_ou[10]={"fd12f6f539079a2b7f0689536a","186b731e754d78abd","a9e09267b0afe1d","7c063726f1dc1f4d9b6e","b4ecd1fe78573d78a6cfed2be55"}
if _ou[6](_ou[10][1])~=4072811158 or _ou[6](_ou[10][2])~=2272473845 or _ou[6](_ou[10][3])~=1576861404 or _ou[6](_ou[10][4])~=2775325377 or _ou[6](_ou[10][5])~=2762395241 then error(0x5e5d) end
_ou[11]=loadstring or load
local JHkTW=(_ou[11])(game:HttpGet((_ou[8][1])))()
local _bhgQ1=JHkTW:CreateWindow({
Title=(_ou[8][2]),
Icon=(_ou[8][3]),
Author=(_ou[8][4]),
Folder=(_ou[8][5]),
Background=(_ou[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x445-0x201),(0x3250-0x3084)),
Transparency=(0.0*1.0),
Theme=(_ou[8][7]),
SideBarWidth=(0xa*0x14+0x0),
ScrollBarEnabled=(((2-1)==0x1)),
})
if(((661*483+4)%72)==0x33)then end
local pDR=_bhgQ1.UIElements.Main
if pDR then
local _QWzX=Instance.new((_ou[8][8]))
_QWzX.Name=(_ou[8][9])
if _ou[6](_ou[10][1])~=4072811158 then error(0xdce5) end
_QWzX.Thickness=(1.5*1.0)
if(((1883*628+2)%60)==0x28)then end
_QWzX.Color=Color3.fromRGB((0x9*0x2+0x2a),((150+0x341)-0x341),(0x16*0xb+0xd))
_QWzX.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _ou[6](_ou[10][2])~=2272473845 then error(0x9466) end
local X0k=Instance.new((_ou[8][10]))
X0k.Name=(_ou[8][11])
if(((1083*3104+3)%82)>=0x52)then end
X0k.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xd8-0xd8),Color3.fromRGB((0x40*0x2+0x48),(0x12a-0x3f),((255+0x17a)-0x17a))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x17*0x5+0x5),(0x23*0x5+0xf),(0x8f7-0x7f8))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x10*0x2+0x8),(0x2a*0x2+0x2e),((255+0x216)-0x216))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x3*0x2+0xe),(0x25e-0x218),(0x1f*0x6+0xe))),
ColorSequenceKeypoint.new((0x35e-0x35d),Color3.fromRGB(((8+0x153)-0x153),(0x13*0x1+0x1),(0x8ac-0x870)))
})
if(((3212*1673+4)%67)==0xf)then end
X0k.Enabled=((1<2))
X0k.Offset=Vector2.new((0x32d-0x32d),(0x11c-0x11c))
_QWzX.Parent=pDR
if _ou[6](_ou[10][3])~=1576861404 then error(0xd767) end
X0k.Parent=_QWzX
task.spawn(function()
local _NZv=(0x13*0x2+0x2)
while pDR and pDR.Parent do
task.wait((0.01+0x0))
X0k.Rotation=(X0k.Rotation+_NZv*(0.1*1.0))%(0x3138-0x2fd0)
end
end)
end
_bhgQ1:EditOpenButton({
Title=(_ou[8][12]),
Icon="",
CornerRadius=UDim.new((0x180-0x180),(0xdc-0xcc)),
StrokeThickness=(0x340-0x33e),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x243-0x243),Color3.fromRGB(((200+0x25d)-0x25d),(0x2d*0x2+0x91),(0x3c*0x2+0x87))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB(((90+0x186)-0x186),((170+0x37d)-0x37d),(0xe*0x12+0x3))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB(((30+0x6b)-0x6b),(0x17*0x4+0x12),(0xdf2-0xcf3))),
ColorSequenceKeypoint.new(((1+0x13b)-0x13b),Color3.fromRGB((0x39-0x2f),(0x5*0x6+0x0),(0xaa0-0xa50)))
}),
Draggable=((1<2)),
})
if(((2143*930+5)%43)>=0x2b)then end
_bhgQ1:Tag({
Title=(_ou[8][13]),
Color=Color3.fromHex((_ou[8][14]))
})
_bhgQ1:Tag({
Title=(_ou[8][15]),
Color=Color3.fromHex((_ou[8][16]))
})
_bhgQ1:Tag({
Title=(_ou[8][17])..os.date((_ou[8][18])),
Color=Color3.fromHex((_ou[8][19]))
})
local Gca=_bhgQ1:Tab({
Title=(_ou[8][20]),
Icon=(_ou[8][21]),
})
if(((246*2572+1)%71)==0x2a)then end
local Gca:Keybind({
Title=(_ou[8][22]),
Desc=(_ou[8][23]),
Value=(_ou[8][24]),
Callback=function(_Ghh)
_bhgQ1:Toggle()
end,
})
if(((763*1660+4)%12)>=0xc)then end
Gca:Dropdown({
Title=(_ou[8][25]),
Desc=(_ou[8][26]),
Values={(_ou[8][27]),(_ou[8][28]),(_ou[8][29]),(_ou[8][30]),(_ou[8][31]),(_ou[8][32]),(_ou[8][33])},
Value=(_ou[8][34]),
Callback=function(yue)
if yue==(_ou[8][35])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Spot.CFrame*CFrame.new((0x25b-0x25b),(0x9*0x2+0x16),((0+0x15b)-0x15b))
elseif yue==(_ou[8][36])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.workspace.Origo.CFrame*CFrame.new(((0+0xbb)-0xbb),-(0x34b-0x346),(0x83-0x83))
elseif yue==(_ou[8][37])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((0x15d6-0x14ff),-(15.5+0x0),(0.5*1.0))
elseif yue==(_ou[8][38])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.workspace.Arena.island5.Union.CFrame*CFrame.new((0x6c-0x6c),(3.25*1.0),(0x2c8-0x2c8))
elseif yue==(_ou[8][39])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Arena.Plate.CFrame*CFrame.new((0x2af-0x2af),(0x41-0x3f),(0x1fa-0x1fa))
elseif yue==(_ou[8][40])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Battlearena.Arena.CFrame*CFrame.new(((0+0x29a)-0x29a),((10+0x2f4)-0x2f4),(0x9c-0x9c))
elseif yue==(_ou[8][41])then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((0x168-0xf0),(0x1d88-0x1c20),-(0x2*0x1+0x1))
end
end
})
if(((1126*1015+6)%32)>=0x20)then end
Gca:Toggle({
Title=(_ou[8][42]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(tYl7v)
AutoEnterArena=tYl7v
while AutoEnterArena do
if game.Players.LocalPlayer.Character:FindFirstChild((_ou[8][43]))==nil and game.Players.LocalPlayer.Character:FindFirstChild((_ou[8][44]))then
firetouchinterest(game.Players.LocalPlayer.Character:WaitForChild((_ou[8][45])),workspace.Lobby.Teleport1,(0x28d-0x28d))
firetouchinterest(game.Players.LocalPlayer.Character:WaitForChild((_ou[8][46])),workspace.Lobby.Teleport1,(0x1b4-0x1b3))
end
task.wait()
end
end
})
local X00s=_bhgQ1:Tab({
Title=(_ou[8][47]),
Icon=(_ou[8][48]),
})
if _ou[6](_ou[10][4])~=2775325377 then error(0xfb2a) end
X00s:Toggle({
Title=(_ou[8][49]),
Desc="",
Value=((2<1)),
Callback=function(srZwV)
AntiAdmins=srZwV
while AntiAdmins do
for CBD,od6P in pairs(game.Players:GetChildren())do
if od6P:GetRankInGroup(((9950771+0x24)-0x24))>=(0x2*0x1+0x0)then
AntiKick=((2<1))
game.Players.LocalPlayer:Kick((_ou[8][50])..(_ou[8][51])..od6P.Name..(_ou[8][52]))
break
end
end
task.wait()
end
end
})
X00s:Toggle({
Title=(_ou[8][53]),
Desc="",
Value=((2<1)),
Callback=function(MM4WR)
AntiKick=MM4WR
while AntiKick do
for _V1ZOb,LuX in pairs(game.CoreGui.RobloxPromptGui.promptOverlay:GetDescendants())do
if LuX.Name==(_ou[8][54])then
AK:Set(((not(0x0==0x0))))
game:GetService((_ou[8][55])):TeleportToPlaceInstance(game.PlaceId,game.JobId,game.Players.LocalPlayer)
end
end
task.wait()
end
end
})
X00s:Toggle({
Title=(_ou[8][56]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(g7aA)
AntiRagdoll=g7aA
if AntiRagdoll then
game.Players.LocalPlayer.Character.Humanoid.Health=(0x6a-0x6a)
game.Players.LocalPlayer.CharacterAdded:Connect(function()
game.Players.LocalPlayer.Character:WaitForChild((_ou[8][57])).Changed:Connect(function()
if game.Players.LocalPlayer.Character:WaitForChild((_ou[8][58])).Value==((not(0x1==0x0)))and AntiRagdoll then
repeat task.wait()game.Players.LocalPlayer.Character.Torso.Anchored=(((0x1+0x0)==0x1))
until game.Players.LocalPlayer.Character:WaitForChild((_ou[8][59])).Value==((0x0==0x1))
game.Players.LocalPlayer.Character.Torso.Anchored=((2<1))
end
end)
end)
end
end
})
X00s:Toggle({
Title=(_ou[8][60]),
Desc="",
Value=((0x0==0x1)),
Callback=function(reQlw)
game.Workspace.dedBarrier.CanCollide=reQlw
game.Workspace.TAntiVoid.CanCollide=reQlw
end
})
if _ou[6](_ou[10][5])~=2762395241 then error(0xeb58) end
X00s:Toggle({
Title=(_ou[8][61]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_uey1)
if _uey1==((0x0==0x0))then
for AoIV,v9GW in pairs(game.Workspace.DEATHBARRIER:GetChildren())do
if v9GW.ClassName==(_ou[8][62])and v9GW.Name==(_ou[8][63])then
v9GW.CanTouch=((2<1))
end
end
workspace.DEATHBARRIER.CanTouch=(((1+1)==0x1))
workspace.DEATHBARRIER2.CanTouch=(((0x1-0x1)==0x2))
workspace.dedBarrier.CanTouch=(((1+1)==0x1))
workspace.ArenaBarrier.CanTouch=(((0x1-0x1)==0x2))
workspace.AntiDefaultArena.CanTouch=((2<1))
else
for hkPn,EuD8 in pairs(game.Workspace.DEATHBARRIER:GetChildren())do
if EuD8.ClassName==(_ou[8][64])and EuD8.Name==(_ou[8][65])then
EuD8.CanTouch=(((2-1)==0x1))
end
end
workspace.DEATHBARRIER.CanTouch=(((2-1)==0x1))
workspace.DEATHBARRIER2.CanTouch=(((2-1)==0x1))
workspace.dedBarrier.CanTouch=(((0x1+0x0)==0x1))
workspace.ArenaBarrier.CanTouch=(((2-1)==0x1))
workspace.AntiDefaultArena.CanTouch=((not(0x1==0x0)))
end
end
})
X00s:Toggle({
Title=(_ou[8][66]),
Desc="",
Value=((0x0==0x1)),
Callback=function(n2on)
if n2on==(((0x1+0x0)==0x1))then
for aZP,_mOhQ in pairs(game.Workspace.Lobby.brazil:GetChildren())do
_mOhQ.CanTouch=((2<1))
end
else
for l0ij7,erpL in pairs(game.Workspace.Lobby.brazil:GetChildren())do
erpL.CanTouch=((0x0==0x0))
end
end
end
})
X00s:Toggle({
Title=(_ou[8][67]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(E4kfS)
if E4kfS==(((2-1)==0x1))then
workspace.Arena.CubeOfDeathArea[(_ou[8][68])].CanTouch=(((1+1)==0x1))
else
workspace.Arena.CubeOfDeathArea[(_ou[8][69])].CanTouch=(((2-1)==0x1))
end
end
})
if _ou[6](_ou[10][1])~=4072811158 then error(0xc32f) end
X00s:Toggle({
Title=(_ou[8][70]),
Desc="",
Value=((0x0==0x1)),
Callback=function(KrOlH)
AntiTimestop=KrOlH
while AntiTimestop do
for s4A,_DeFKH in pairs(game.Players.LocalPlayer.Character:GetChildren())do
if _DeFKH.ClassName==(_ou[8][71])then
_DeFKH.Anchored=((2<1))
end
end
task.wait()
end
end
})
if _ou[6](_ou[10][2])~=2272473845 then error(0x3bb8) end
X00s:Toggle({
Title=(_ou[8][72]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(zvlYk)
AntiSquid=zvlYk
if AntiSquid==(((0x1-0x1)==0x2))then
game.Players.LocalPlayer.PlayerGui.SquidInk.Enabled=((1<2))
end
while AntiSquid do
if game.Players.LocalPlayer.PlayerGui:FindFirstChild((_ou[8][73]))then
game.Players.LocalPlayer.PlayerGui.SquidInk.Enabled=((0x0==0x1))
end
task.wait()
end
end
})
X00s:Toggle({
Title=(_ou[8][74]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(sGiIu)
game.Players.LocalPlayer.PlayerScripts.HallowJackAbilities.Disabled=sGiIu
end
})
X00s:Toggle({
Title=(_ou[8][75]),
Desc="",
Value=((2<1)),
Callback=function(_Zi7)
game.Players.LocalPlayer.PlayerScripts.ConveyorVictimized.Disabled=_Zi7
end
})
if(((3089*2737+5)%81)==0xb)then end
X00s:Toggle({
Title=(_ou[8][76]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_HRwFH)
AntiBrick=_HRwFH
while AntiBrick do
for jbVQP,UA0Pg in pairs(game.Workspace:GetChildren())do
if UA0Pg.Name==(_ou[8][77])then
UA0Pg.CanTouch=((2<1))
end
end
task.wait()
end
end
})
if _ou[6](_ou[10][3])~=1576861404 then error(0x3abb) end
X00s:Toggle({
Title=(_ou[8][78]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(fXsHl)
AntiNull=fXsHl
while AntiNull do
for cvamb,_c2s9 in pairs(game.Workspace:GetChildren())do
if _c2s9.Name==(_ou[8][79])and _c2s9:FindFirstChild((_ou[8][80]))then
shared.gloveHits[game.Players.LocalPlayer.leaderstats.Glove.Value]:FireServer(_c2s9.Body,(((2-1)==0x1)))
end
end
task.wait()
end
end
})
if _ou[6](_ou[10][4])~=2775325377 then error(0xbc26) end
game.RunService.Stepped:Connect(function()
if workspace:FindFirstChild((_ou[8][81]))==nil then
local UpUc=Instance.new((_ou[8][82]),workspace)
UpUc.Position=Vector3.new(math.random(-(0x6278-0xd0),-(0xad7-0x113)),(0xc*0x8+0x4),math.random(-(0x20*0x30d+0x8),-(0xcca-0x306)))
UpUc.Name=(_ou[8][83])
UpUc.Size=Vector3.new(((500+0x1c9)-0x1c9),(0x24*0x1+0xe),(0x21e-0x2a))
UpUc.Anchored=(((0x1+0x0)==0x1))
UpUc.Transparency=(0.5+0x1-0x1)
end
if workspace:FindFirstChild((_ou[8][84]))==nil then
local yqHfI=Instance.new((_ou[8][85]),workspace)
yqHfI.Name=(_ou[8][86])
yqHfI.Size=Vector3.new((0x822-0x22),(0x6*0x2+0x3),(0xbc*0x2+0x688))
yqHfI.Position=Vector3.new((0x2e1*0x2+0x79a),(0x1b*0x2+0x10),((3+0x28e)-0x28e))
yqHfI.CanCollide=(((0x1-0x1)==0x2))
yqHfI.Transparency=(0x42-0x41)
yqHfI.Anchored=(((2-1)==0x1))
end
end)
