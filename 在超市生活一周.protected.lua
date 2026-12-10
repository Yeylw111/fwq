--[[ This file is protected by ylw ]]
local yc={}
yc[1],yc[2],yc[3]=string.byte,string.char,table.concat
yc[4]=(function()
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
yc[6]=function(s)
local h=0
for i=1,#s do h=(h*131+yc[1](s,i))%0x100000000 end
return h%0x100000000
end
yc[5]={}
do local t="sVXqDYtAWGcRebzf" for i=1,#t do yc[5][yc[1](t,i)]=i-1 end end
yc[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=yc[2](yc[4](yc[5][yc[1](s,i*2-1)]*16+yc[5][yc[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=yc[2]((yc[5][yc[1](s,i*2-1)]*16+yc[5][yc[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=yc[4](yc[5][yc[1](s,i*2-1)]*16+yc[5][yc[1](s,i*2)],(k*j)%256) o[j]=yc[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=yc[2]((yc[5][yc[1](s,i*2-1)]*16+yc[5][yc[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=yc[2](yc[4](yc[5][yc[1](s,i*2-1)]*16+yc[5][yc[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=yc[5][yc[1](s,i*2-1)]*16+yc[5][yc[1](s,i*2)] o[j]=yc[2]((255-((e-(k+j*9)%256))%256)) end
end
return yc[3](o)
end
yc[8]={((yc[7]("YbqtqRXeVcDeceRfzfeReszcRtRA",(0x28),1)) .. (yc[7]("DVXcqcqzVesYztzXfzeYbGRsRDRs",(0x28),1)) .. (yc[7]("DVteXeqqsDYGbcfYzDetesfYzszf",(0x28),1)) .. (yc[7]("VctftsXzseVsfsRffYefbtcscXfV",(0x28),1)) .. (yc[7]("YWXqXtqXDtVRzXfGfqWDeqRecY",(0x28),1))),((yc[7]("XWVYbYVDVssYzY",(0x92),2))),((yc[7]("VzVAsDse",(0x52),4))),((yc[7]("RYcqfbGGWfGV",(0x6a),5))),((yc[7]("YzeYGcWtRzXtAe",(0xb8),3))),((yc[7]("GWqtYbAtzsARfsbfYWbqtWRtfsVcGDXctbqAbGsAbsXRqDGbYeWXseGtcDeceYRzGGVXYeXXWDRffYtfDGfqbe",(0x5a),3)) .. (yc[7]("RXWeVAYDefXVGRVbRAVGbqRYWfYVDRsbqAqfqtssDccDzzbGcXReYYVsGcWDzzDWAteeDttsecqsYfDWcXse",(0x5a),3))),((yc[7]("qbqbXYsV",(0xb6),2))),((yc[7]("RscVRWGcWqGRGeGf",(0x71),5))),((yc[7]("YqAWtXAfDzYDYVDGDXDG",(0x87),5))),((yc[7]("eWeYeYRWRDczGDRtcRGt",(0xe3),6))),((yc[7]("tXYYDYDXqtXeqtsDVRXDVDzq",(0x9a),2))),((yc[7]("cccbbbWzWXAbWb",(0xd1),6))),((yc[7]("cRbzfWGe",(0x40),1)) .. (yc[7]("fbfWWXbs",(0x40),1)) .. (yc[7]("zcRfeGeX",(0x40),1)) .. (yc[7]("cRzXbfGq",(0x40),1)) .. (yc[7]("eqfq",(0x40),1))),((yc[7]("cDeeRWbtctbsce",(0x42),5))),((yc[7]("YeXsVAXcAqDbXz",(0x5b),5)) .. (yc[7]("sVqzYWYtYcXzAf",(0x5b),5)) .. (yc[7]("sXYWsADXXsYGtq",(0x5b),5))),((yc[7]("cqGcARAXtGtsAc",(0x95),6))),((yc[7]("czWVYXGfqzqbGVqbYAWYXzDteAcW",(0x32),4))),((yc[7]("seDXqVzWXAVtzVse",(0x29),6))),((yc[7]("XAXGXGtWAbssVs",(0xf7),1))),((yc[7]("qtsXYWDszAVessecXqzGczzYzWGt",(0x73),6)) .. (yc[7]("DfqVfsXbXfbqVYsDRcsfezGezD",(0x73),6))),((yc[7]("RfWVGsWbWeGW",(0xed),5))),((yc[7]("RqXRGXWzeAqG",(0x47),3)) .. (yc[7]("GVqRDXbbDYVG",(0x47),3)) .. (yc[7]("GsGRDXceXDqG",(0x47),3))),((yc[7]("sYRqfzAbRRttqXqVDeDW",(0x6d),3))),((yc[7]("tbAXttYztcDsDqqRqsqz",(0x88),6))),((yc[7]("qXeezcXsesbG",(0xb1),4)) .. (yc[7]("qsbGftXDbVRA",(0xb1),4)) .. (yc[7]("qqzWbfXXRfbc",(0xb1),4))),((yc[7]("tfYRYXAX",(0xb0),6))),((yc[7]("ffDfAVfsRqDXzDVDWD",(0xa1),3)) .. (yc[7]("YzVVbssXAXcDAAzA",(0xa1),3))),((yc[7]("RtYfWGcXDAAeGVXbYfAGsf",(0xef),6)) .. (yc[7]("RtGXDfAWGsqDWAWsVcAV",(0xef),6))),((yc[7]("RcbReRbWeWeARfRWRDRR",(0x87),4))),((yc[7]("bceRRfRXRDRz",(0x8),6)) .. (yc[7]("eGzVeARbcYcf",(0x8),6)) .. (yc[7]("efeDeVcAcV",(0x8),6))),((yc[7]("YXDsAzsDtDYqzzWV",(0xad),1)) .. (yc[7]("seXzDftAstDDGGfq",(0xad),1)) .. (yc[7]("qXYfqXDeDWVzGVRb",(0xad),1))),((yc[7]("ccGVtbtRAz",(0xda),1))),((yc[7]("tGAAAbAD",(0xe4),4)) .. (yc[7]("WsAYtzAe",(0xe4),4)) .. (yc[7]("AeAttsAe",(0xe4),4)) .. (yc[7]("WtWDtztf",(0xe4),4)) .. (yc[7]("Ae",(0xe4),4))),((yc[7]("GGqqYVWAXADsAGXXqftbVcssYRszVY",(0x4a),4))),((yc[7]("eAfszD",(0x7b),4))),((yc[7]("VqXVqAXtXDqq",(0x1f),5)) .. (yc[7]("XsqsXXXzVzXD",(0x1f),5)) .. (yc[7]("XzqtXtXbXW",(0x1f),5))),((yc[7]("fqXXqAetYV",(0xdf),3)) .. (yc[7]("eYVAbDbsYY",(0xdf),3)) .. (yc[7]("cVcDVqbttt",(0xdf),3)) .. (yc[7]("WYWAWV",(0xdf),3))),((yc[7]("bAeAeDeDbfet",(0xce),5))),((yc[7]("zAbbeRbX",(0x59),5)) .. (yc[7]("bebRbcec",(0x59),5)) .. (yc[7]("bsbezWec",(0x59),5)) .. (yc[7]("bcecbcbG",(0x59),5)) .. (yc[7]("bs",(0x59),5))),((yc[7]("GbYAftAReDeW",(0xa6),3))),((yc[7]("YDDDqYqYqGqXXAXqsb",(0xa3),2))),((yc[7]("tRtAWGXXqGAAqssRYfVbfqDb",(0x5e),2))),((yc[7]("AeWDtctYtDtsYbDRqV",(0xd8),2)) .. (yc[7]("AYAstqtbtqtVqGDq",(0xd8),2))),((yc[7]("fsWccWbzAzGAefcVtseVADAR",(0xf3),4))),((yc[7]("GYcVRDWDctAttztWYc",(0xb4),1))),((yc[7]("RRRXcRAW",(0x30),2))),((yc[7]("tYYVYzqfDqXsqsqsXDXtVtze",(0x9f),2))),((yc[7]("ARbffXeAzctzYV",(0x54),3))),((yc[7]("XDXYVcfzsAsVsAfAeb",(0x80),2))),((yc[7]("VYqfXRqY",(0xa8),5)) .. (yc[7]("qbqVsGqs",(0xa8),5)) .. (yc[7]("qXXfqeXz",(0xa8),5)) .. (yc[7]("stXYqeXz",(0xa8),5)) .. (yc[7]("VcqX",(0xa8),5))),((yc[7]("tWYWDDYAYcYW",(0x92),5))),((yc[7]("WfczRs",(0xcd),1))),((yc[7]("RcbG",(0xf1),5))),((yc[7]("tzAAtzAWAXteDXtXtXYzDtDzqzqR",(0xe4),4))),((yc[7]("YXYqDRYt",(0xa2),6)) .. (yc[7]("YGYsqztW",(0xa2),6)) .. (yc[7]("YqteqfDY",(0xa2),6)) .. (yc[7]("YqYADqqR",(0xa2),6)) .. (yc[7]("YXYADcqt",(0xa2),6))),((yc[7]("cfbbefecRzeWcXRcRAcYGeGc",(0x8e),4))),((yc[7]("DbDGDAYqXRXfqRsfsYsRfRfXzssc",(0x44),6))),((yc[7]("qfqtXDDz",(0x88),6)) .. (yc[7]("DtYXXYXR",(0x88),6)) .. (yc[7]("qGXzqDXX",(0x88),6)) .. (yc[7]("qeqGXYXf",(0x88),6)) .. (yc[7]("XX",(0x88),6))),((yc[7]("szXtezeAbbYAtzctDzzAfe",(0xd8),3))),((yc[7]("zXsssDfXbRfXfqzAbW",(0x5f),4))),((yc[7]("RfcVcGRtWeGXWXAGtAGV",(0xcb),6))),((yc[7]("zVbsRRezeWRRRfcAcXcWGWte",(0x21),2))),((yc[7]("ReecbseA",(0x91),4)) .. (yc[7]("bqeWeVef",(0x91),4)) .. (yc[7]("efeGRqef",(0x91),4)) .. (yc[7]("bGbAeVeX",(0x91),4)) .. (yc[7]("ef",(0x91),4))),((yc[7]("YAAftqqeAqDbzGRWGzefWfzYcGeXeq",(0xa6),1))),((yc[7]("WDcRctcq",(0xb8),4))),((yc[7]("DqsGXqYeqzsW",(0xd4),5))),((yc[7]("cfcWGYGb",(0xc1),4))),((yc[7]("GtDXDtWcqY",(0x4b),4)) .. (yc[7]("DsWftqqDWV",(0x4b),4)) .. (yc[7]("qcDtWRqqXW",(0x4b),4)) .. (yc[7]("GGYsDRWcDV",(0x4b),4)) .. (yc[7]("tfGstsDA",(0x4b),4))),((yc[7]("tWqzqRYXYWYD",(0x80),1)) .. (yc[7]("tYVbsbYVDRtt",(0x80),1)) .. (yc[7]("tYXsVYYbDsAV",(0x80),1))),((yc[7]("WWARAbWA",(0xd1),6)) .. (yc[7]("WsWcAfAs",(0xd1),6)) .. (yc[7]("WsGWAzAD",(0xd1),6)) .. (yc[7]("WbWcAstc",(0xd1),6)) .. (yc[7]("AD",(0xd1),6))),((yc[7]("DWqYXbXWst",(0xb1),2))),((yc[7]("YGDeDzYW",(0xa2),6)) .. (yc[7]("YVYRYsDV",(0xa2),6)) .. (yc[7]("YVtGDfDY",(0xa2),6)) .. (yc[7]("YzYRDVqR",(0xa2),6)) .. (yc[7]("DY",(0xa2),6))),((yc[7]("fqcqRsWeWY",(0xb0),1)))}
do
local ok3,b=pcall(function() return yc[1]("A",1)==65 and yc[2](66)=="B" and yc[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xee55) end
end
yc[10]={"720bdb31d41cee9414e07","55d3942688afbee05352c3c8","9649d3db70599","c2e0e886dd246a9122","4477a27ba047e4d4d8e5aa931d7e"}
if yc[6](yc[10][1])~=896122423 or yc[6](yc[10][2])~=1971479041 or yc[6](yc[10][3])~=793040529 or yc[6](yc[10][4])~=3663178696 or yc[6](yc[10][5])~=698211868 then error(0x2341) end
yc[11]=loadstring or load
local _QXyu=(yc[11])(game:HttpGet((yc[8][1])))()
local _IXq=_QXyu:CreateWindow({
Title=(yc[8][2]),
Icon=(yc[8][3]),
Author=(yc[8][4]),
Folder=(yc[8][5]),
Background=(yc[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset(((580+0x2eb)-0x2eb),(0x3d2-0x206)),
Transparency=(0.0+0x1-0x1),
Theme=(yc[8][7]),
SideBarWidth=(0x14*0x2+0xa0),
ScrollBarEnabled=((not(0x1==0x0))),
})
local MpVEt=_IXq.UIElements.Main
if yc[6](yc[10][1])~=896122423 then error(0x6983) end
if MpVEt then
local g5Mc=Instance.new((yc[8][8]))
if(((2306*2813+2)%75)==0x3)then end
g5Mc.Name=(yc[8][9])
g5Mc.Thickness=(1.5*1.0)
if yc[6](yc[10][2])~=1971479041 then error(0xaa1c) end
g5Mc.Color=Color3.fromRGB((0x26*0x1+0x16),(0x2e5-0x24f),((255+0x1a4)-0x1a4))
g5Mc.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if yc[6](yc[10][3])~=793040529 then error(0xd5a2) end
local _a17H=Instance.new((yc[8][10]))
_a17H.Name=(yc[8][11])
_a17H.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2e3)-0x2e3),Color3.fromRGB((0x190-0xc8),((235+0x2c9)-0x2c9),(0x1ee1-0x1de2))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB(((120+0x133)-0x133),(0x25*0x2+0x74),((255+0x17b)-0x17b))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x618-0x5f0),(0xbae-0xb2c),(0x3b*0x2+0x89))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB(((20+0x11b)-0x11b),(0x460-0x41a),(0x40e-0x346))),
ColorSequenceKeypoint.new((0x25e-0x25d),Color3.fromRGB(((8+0x321)-0x321),(0x104-0xf0),(0x236-0x1fa)))
})
_a17H.Enabled=(((0x1+0x0)==0x1))
if(((2419*3313+1)%61)==0x2b)then end
_a17H.Offset=Vector2.new(((0+0x2fc)-0x2fc),(0x0-0x0))
if yc[6](yc[10][4])~=3663178696 then error(0xb7ff) end
g5Mc.Parent=MpVEt
_a17H.Parent=g5Mc
if yc[6](yc[10][5])~=698211868 then error(0x4712) end
task.spawn(function()
local _iSf1=(0x22*0x1+0x6)
while MpVEt and MpVEt.Parent do
task.wait((0.01+0x0))
_a17H.Rotation=(_a17H.Rotation+_iSf1*(0.1+0x1-0x1))%(0x208-0xa0)
end
end)
end
_IXq:EditOpenButton({
Title=(yc[8][12]),
Icon="",
CornerRadius=UDim.new((0xa6-0xa6),(0x7*0x2+0x2)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x30e-0x30e),Color3.fromRGB(((200+0x40)-0x40),((235+0x240)-0x240),(0x25da-0x24db))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x9d8-0x97e),(0x11*0xa+0x0),(0x76*0x2+0x13))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x322-0x304),(0x363-0x2f5),(0x43*0x2+0x79))),
ColorSequenceKeypoint.new((0x2ce-0x2cd),Color3.fromRGB((0xe6-0xdc),(0x5*0x2+0x14),(0x1f*0x2+0x12)))
}),
Draggable=((1<2)),
})
_IXq:Tag({
Title=(yc[8][13]),
Color=Color3.fromHex((yc[8][14]))
})
_IXq:Tag({
Title=(yc[8][15]),
Color=Color3.fromHex((yc[8][16]))
})
if yc[6](yc[10][1])~=896122423 then error(0x42a9) end
_IXq:Tag({
Title=(yc[8][17])..os.date((yc[8][18])),
Color=Color3.fromHex((yc[8][19]))
})
local vf5SI=_IXq:Tab({
Title=(yc[8][20]),
Icon=(yc[8][21]),
})
vf5SI:Keybind({
Title=(yc[8][22]),
Desc=(yc[8][23]),
Value=(yc[8][24]),
Callback=function(qdK)
_IXq:Toggle()
end,
})
vf5SI:Toggle({
Title=(yc[8][25]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_u8zh)
while _u8zh and task.wait()do
for OHj9,met in next,workspace.Map.Util.Items:GetChildren()do
if met.ToolStats.ItemType.Value==(yc[8][26])then
game:GetService((yc[8][27])).Remotes.RequestPickupItem:FireServer(met)
end
end
end
end
})
vf5SI:Toggle({
Title=(yc[8][28]),
Desc="",
Value=((0x0==0x1)),
Callback=function(M8X)
while M8X and task.wait()do
for _Bau9,ERdN1 in next,workspace.Map.Util.Items:GetChildren()do
if ERdN1.ToolStats.ItemType.Value==(yc[8][29])then
game:GetService((yc[8][30])).Remotes.RequestPickupItem:FireServer(ERdN1)
end
end
end
end
})
if(((3564*2139+6)%85)>=0x55)then end
vf5SI:Toggle({
Title=(yc[8][31]),
Desc="",
Value=((0x0==0x1)),
Callback=function(hRbj)
while hRbj and task.wait()do
for WW2Z,CHJ in next,workspace.Map.Util.Items:GetChildren()do
if CHJ.ToolStats.ItemType.Value==(yc[8][32])then
game:GetService((yc[8][33])).Remotes.RequestPickupItem:FireServer(CHJ)
end
end
end
end
})
if yc[6](yc[10][2])~=1971479041 then error(0xdbca) end
vf5SI:Toggle({
Title=(yc[8][34]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_psB8)
while _psB8 and task.wait()do
for fe9qc,MnFo in next,workspace.Map.Util.Items:GetChildren()do
if MnFo.ToolStats.ItemType.Value==(yc[8][35])then
game:GetService((yc[8][36])).Remotes.RequestPickupItem:FireServer(MnFo)
end
end
end
end
})
if yc[6](yc[10][3])~=793040529 then error(0xdc43) end
vf5SI:Toggle({
Title=(yc[8][37]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(srk)
while srk and task.wait()do
for _IKIX,fdN6g in next,workspace.Map.Util.Items:GetChildren()do
if fdN6g.ToolStats.ItemType.Value==(yc[8][38])then
game:GetService((yc[8][39])).Remotes.RequestPickupItem:FireServer(fdN6g)
end
end
end
end
})
local _cdcv=_IXq:Tab({
Title=(yc[8][40]),
Icon=(yc[8][41]),
})
_cdcv:Toggle({
Title=(yc[8][42]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_lTlH)
while _lTlH and task.wait()do
game:GetService((yc[8][43])).Remotes.Weapon.GunReloaded:FireServer(v,(0xf-0xe))
end
end
})
_cdcv:Toggle({
Title=(yc[8][44]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(Z21p)
while Z21p and task.wait()do
for w6B6R,ErNR in next,game.Players.LocalPlayer.Backpack:GetChildren()do
if ErNR:FindFirstChild((yc[8][45]))and ErNR.ToolStats:FindFirstChild((yc[8][46]))then
for oa7p,wxji in next,workspace.Enemies:GetChildren()do
if wxji.Humanoid.Health>((0+0x212)-0x212)then
local _gR0tZ=ErNR.ToolStats.BulletsPerShot.Value
local _uHk={}
for t1cP=(0x28-0x27),_gR0tZ do
table.insert(_uHk,Vector3.new(wxji.Head.Position.X,wxji.Head.Position.Y,wxji.Head.Position.Z).Unit)
end
local vP7qy={
[((1+0x367)-0x367)]={
[(yc[8][47])]=game:GetService((yc[8][48])).LocalPlayer,
[(yc[8][49])]=os.time,
[(yc[8][50])]=game.Players.LocalPlayer.UserId,
[(yc[8][51])]=Vector3.new(game.Players.LocalPlayer.Character:GetPivot().Position),
[(yc[8][52])]=game.Players.LocalPlayer.UserId..(yc[8][53]),
[(yc[8][54])]=ErNR,
[(yc[8][55])]={
[(yc[8][56])]=ErNR.ToolStats.BulletSpread.Value,
[(yc[8][57])]=ErNR.ToolStats.BulletsPerShot.Value,
[(yc[8][58])]=ErNR.ToolStats.BulletPenetration.Value,
[(yc[8][59])]=ErNR.ToolStats.BulletSpeed.Value,
[(yc[8][60])]=ErNR.ToolStats.FireSound.Value,
[(yc[8][61])]=ErNR.ToolStats.BulletSize.Value
},
[(yc[8][62])]=_uHk
}
}
game:GetService((yc[8][63])).Remotes.Weapon.GunFired:FireServer(unpack(vP7qy))
end
end
end
end
end
end
})
if yc[6](yc[10][4])~=3663178696 then error(0xb5fa) end
_cdcv:Toggle({
Title=(yc[8][64]),
Desc="",
Value=((2<1)),
Callback=function(RzgO5)
while RzgO5 and task.wait()do
for lA9c,hRl12 in next,game.Players.Backpack:GetChildren()do
if hRl12.ToolStats:FindFirstChild((yc[8][65]))then
hRl12.ToolStats.ReloadTime.Value=(0x0-0x0)
hRl12.ToolStats.FireDelay.Value=(0x7e-0x7e)
hRl12.ToolStats.Ammo.Value=math.huge
hRl12.ToolStats.Damage.Value=math.huge
end
end
end
end
})
local qxwb=_IXq:Tab({
Title=(yc[8][66]),
Icon=(yc[8][67]),
})
if yc[6](yc[10][5])~=698211868 then error(0xe330) end
qxwb:Toggle({
Title=(yc[8][68]),
Desc="",
Value=((2<1)),
Callback=function(BsgxB)
while BsgxB and task.wait()do
game.Players.LocalPlayer.Character.CharacterData.MaxStamina.Value=math.huge
game.Players.LocalPlayer.Character.CharacterData.MaxEnergy.Value=math.huge
game.Players.LocalPlayer.Character.CharacterData.Energy.Value=game.Players.LocalPlayer.Character.CharacterData.MaxEnergy.Value
game.Players.LocalPlayer.Character.CharacterData.Stamina.Value=game.Players.LocalPlayer.Character.CharacterData.MaxStamina.Value
end
end
})
qxwb:Toggle({
Title=(yc[8][69]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(KRIXW)
while KRIXW and task.wait()do
if game:GetService((yc[8][70])).GameInfo.TimeOfDay.Value==(yc[8][71])then
oldpos=game.Players.LocalPlayer.Character:GetPivot().Position
repeat task.wait()
game.Players.LocalPlayer.Character:PivotTo(CFrame.new((306.18927001953125*1.0),(36.67450714111328*1.0),-(519.2435913085938*1.0)))
game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored=((1<2))
until game:GetService((yc[8][72])).GameInfo.TimeOfDay.Value~=(yc[8][73])
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=oldpos
else
task.wait()
end
end
end
})
