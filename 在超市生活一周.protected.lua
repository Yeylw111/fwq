--[[ This file is protected by ylw ]]
local cU4={}
cU4[1],cU4[2],cU4[3]=string.byte,string.char,table.concat
cU4[4]=(function()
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
cU4[6]=function(s)
local h=0
for i=1,#s do h=(h*131+cU4[1](s,i))%0x100000000 end
return h%0x100000000
end
cU4[5]={}
do local t="zfWctbeAYsXDqVRG" for i=1,#t do cU4[5][cU4[1](t,i)]=i-1 end end
cU4[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=cU4[2](cU4[4](cU4[5][cU4[1](s,i*2-1)]*16+cU4[5][cU4[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=cU4[2]((cU4[5][cU4[1](s,i*2-1)]*16+cU4[5][cU4[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=cU4[4](cU4[5][cU4[1](s,i*2-1)]*16+cU4[5][cU4[1](s,i*2)],(k*j)%256) o[j]=cU4[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=cU4[2]((cU4[5][cU4[1](s,i*2-1)]*16+cU4[5][cU4[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=cU4[2](cU4[4](cU4[5][cU4[1](s,i*2-1)]*16+cU4[5][cU4[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=cU4[5][cU4[1](s,i*2-1)]*16+cU4[5][cU4[1](s,i*2)] o[j]=cU4[2]((255-((e-(k+j*9)%256))%256)) end
end
return cU4[3](o)
end
cU4[8]={((cU4[7]("zXffzqzczfqcDcXRRqVeRAssqVqXVzDGqAXGDVDeXcXDsA",(0x59),4)) .. (cU4[7]("ffzDzqGYGqGVDWRWRsRWsGqtqDVXqYqRYcARAsAWeDeYXe",(0x59),4)) .. (cU4[7]("zAzczDqWGeRRRbRcRVXtVVqqqGqGYDqtDcDeDeAfDWDfXY",(0x59),4))),((cU4[7]("zRfftfGWReRfGf",(0x35),6))),((cU4[7]("RYVcqeVt",(0x4d),5))),((cU4[7]("zVzDbbzffAzs",(0x36),5))),((cU4[7]("YqsfWqcRftGXfW",(0xd6),3))),((cU4[7]("cVWqWGWRfWbRtYtbzXfszAfRzqfRbfRfRXRbXtVAGtRVGDRVXqsfsWYsqc",(0xa9),5)) .. (cU4[7]("cqcsctAffczbfztbfGfbfbzbbeftfXRcRfGDXtRcGzGVGsDbGtqVqWqfqq",(0xa9),5)) .. (cU4[7]("zXcqctWszGzYzYzDzsWGtWtftztXtGDADqDzDGDDXWXeXRDtRVqRqt",(0xa9),5))),((cU4[7]("zAcfWGzf",(0x36),1))),((cU4[7]("WXqbqXVWqfXGXeDG",(0x72),1))),((cU4[7]("scDYXWDGYRstsfYsYWYs",(0xe7),5))),((cU4[7]("ecezezbctGtsWGbftecf",(0x7e),6))),((cU4[7]("XessYsYeAXAzAXtYbGeYbYWA",(0xde),2))),((cU4[7]("DcDeResAYDYese",(0xda),6))),((cU4[7]("qqebADDGYW",(0x15),4)) .. (cU4[7]("YYqeYzARDA",(0x15),4)) .. (cU4[7]("stsAqWYGYX",(0x15),4)) .. (cU4[7]("qVeGYb",(0x15),4))),((cU4[7]("eetqbtcXtWWYtW",(0x5d),6))),((cU4[7]("cetXAfcteseAzz",(0xe8),5)) .. (cU4[7]("eDbtcRtYtzztbf",(0xe8),5)) .. (cU4[7]("eYcWefbqcXActV",(0xe8),5))),((cU4[7]("eXeftWcsczWAtf",(0x5c),6))),((cU4[7]("zcRzbVAffetzbeGRtRtsRtWVGXqs",(0xa6),6))),((cU4[7]("WtbXtszzcGWRGsWt",(0x41),6))),((cU4[7]("zXfYcRDqVbtAVz",(0xe2),3))),((cU4[7]("qzYetDYWYbcc",(0x10),6)) .. (cU4[7]("DGXAtRYceAcf",(0x10),6)) .. (cU4[7]("DRAVtDsceAcc",(0x10),6)) .. (cU4[7]("XeXYtqYRAVcc",(0x10),6)) .. (cU4[7]("sWAtcc",(0x10),6))),((cU4[7]("fDWffWzfzXzz",(0x5a),6))),((cU4[7]("qsXcYVqGXAsYVbXWYG",(0xf),5)) .. (cU4[7]("qYDGXfqcYRXGVtDGsz",(0xf),5))),((cU4[7]("AsWVWXWq",(0x9e),5))),((cU4[7]("csGGfAAqzbfXWWcYsW",(0xb7),3)) .. (cU4[7]("RRAAbqDtWXeWbDGf",(0xb7),3))),((cU4[7]("VRXeVzYtGz",(0x7e),3)) .. (cU4[7]("RYscccsWGt",(0x7e),3)) .. (cU4[7]("qRezftstqA",(0x7e),3)) .. (cU4[7]("XqYeWfDbzz",(0x7e),3)) .. (cU4[7]("bA",(0x7e),3))),((cU4[7]("XzqfDfDRXRXVXbsRsXXf",(0xa1),4))),((cU4[7]("AVbscscX",(0x22),1)) .. (cU4[7]("tebGWYWW",(0x22),1)) .. (cU4[7]("tXbYfXWW",(0x22),1)) .. (cU4[7]("tztRWYcf",(0x22),1)) .. (cU4[7]("tX",(0x22),1))),((cU4[7]("YGGcWDeDff",(0x5a),1)) .. (cU4[7]("qGsWfbcYAW",(0x5a),1)) .. (cU4[7]("GqGWescfzX",(0x5a),1)) .. (cU4[7]("YfGqfseYce",(0x5a),1)) .. (cU4[7]("qfsffYWe",(0x5a),1))),((cU4[7]("AzWbWGWcWq",(0x1d),5))),((cU4[7]("cqfRGYGsqD",(0x61),1)) .. (cU4[7]("zVfXGqGzqe",(0x61),1)) .. (cU4[7]("cVzGRARAqc",(0x61),1)) .. (cU4[7]("zsfR",(0x61),1))),((cU4[7]("VGqcGDDDRfVzeczeWstbWWtzcbARtA",(0x2a),1))),((cU4[7]("qYRsqA",(0x82),1))),((cU4[7]("ftWWWYfGfA",(0x39),4)) .. (cU4[7]("WbfRWqfYfW",(0x39),4)) .. (cU4[7]("fbcfWAWbzG",(0x39),4)) .. (cU4[7]("WsWW",(0x39),4))),((cU4[7]("VAWDRsDGfs",(0x2a),2)) .. (cU4[7]("ceGqVcfRVs",(0x2a),2)) .. (cU4[7]("GqVcWADRqq",(0x2a),2)) .. (cU4[7]("qzqDfe",(0x2a),2))),((cU4[7]("GDXbXqDescsq",(0xa6),1))),((cU4[7]("stsfAGeb",(0xc),2)) .. (cU4[7]("sqYWAVAq",(0xc),2)) .. (cU4[7]("sqAtARAY",(0xc),2)) .. (cU4[7]("YGYWYqYW",(0xc),2)) .. (cU4[7]("AY",(0xc),2))),((cU4[7]("WAtetczRecsb",(0xb4),1))),((cU4[7]("YzRRbGsqVqYDADAsfs",(0x2f),3))),((cU4[7]("sfGDVbeAzGWzecWVftAfWDWc",(0x3b),5))),((cU4[7]("WbfYfXWt",(0x6e),6)) .. (cU4[7]("fVWAfqzV",(0x6e),6)) .. (cU4[7]("fVcbfDff",(0x6e),6)) .. (cU4[7]("WXWAzVzA",(0x6e),6)) .. (cU4[7]("ff",(0x6e),6))),((cU4[7]("tDcAfAWGbVtqfttWYDGRDDsY",(0x96),1))),((cU4[7]("zDzbRDGAqGRfVVVeDt",(0x59),2))),((cU4[7]("tVAteGeq",(0xef),4))),((cU4[7]("DseDAAefebestfAYAeecAYbW",(0x7e),5))),((cU4[7]("qRqAVsDqDAXVsG",(0x91),1))),((cU4[7]("qGRbGVGAGfqqGWGcqt",(0xc3),5))),((cU4[7]("bsbbtctcbV",(0x9b),6)) .. (cU4[7]("tRbVtsbqcq",(0x9b),6)) .. (cU4[7]("eWtDezcXcR",(0x9b),6)) .. (cU4[7]("bfeccf",(0x9b),6))),((cU4[7]("AttqWYWcWRWt",(0x9c),5))),((cU4[7]("fRfzGD",(0x48),6))),((cU4[7]("cfGR",(0x29),4))),((cU4[7]("eYWAWtcYWtWzfYcXWtWRcqzRzzzc",(0x1e),5))),((cU4[7]("GezbzfzeVz",(0x59),4)) .. (cU4[7]("fAzsztGYzW",(0x59),4)) .. (cU4[7]("GWzGzAzcGc",(0x59),4)) .. (cU4[7]("ftffzfGYzf",(0x59),4))),((cU4[7]("tesebeXAzADbtAVeqetebAXt",(0x80),3))),((cU4[7]("ebbGtfbqbetWtXeqbXczfeWzWtcX",(0x92),5))),((cU4[7]("zbzbGRzzqe",(0x7d),2)) .. (cU4[7]("zbzAGAVDGY",(0x7d),2)) .. (cU4[7]("zszVGcGVGY",(0x7d),2)) .. (cU4[7]("GsGc",(0x7d),2))),((cU4[7]("GfetGDWGsebsqGVWtsbVXf",(0x85),3))),((cU4[7]("bRWecGReYVceWGWecq",(0x58),3))),((cU4[7]("AqbReeActstGcGceWttR",(0x88),6))),((cU4[7]("YqADeeAsAceeeXbWtVbctcfA",(0xcc),2))),((cU4[7]("VfGbRVqeVRXADzXXYR",(0x76),1)) .. (cU4[7]("RAqcRsqbqbXbDeDD",(0x76),1))),((cU4[7]("RGXAYDVtXDGbDfVzGeeAcAcVtfWXeD",(0xfe),1))),((cU4[7]("tYADtRbG",(0xfc),1))),((cU4[7]("ccYqsRWbAWYX",(0x4),3))),((cU4[7]("qzDsXeXR",(0xb0),4))),((cU4[7]("ssXfcVYebcWceRbqzctctcRD",(0xc9),6)) .. (cU4[7]("YRAfcVbXeDfRbsbzzcbAtYRq",(0xc9),6))),((cU4[7]("YYVRfDAWcYct",(0x60),1)) .. (cU4[7]("YbGVWVAfWDze",(0x60),1)) .. (cU4[7]("YbqzcbAVWzff",(0x60),1))),((cU4[7]("sGXVDcXXXWsA",(0xae),4)) .. (cU4[7]("XRDqXYXWYqXY",(0xae),4)) .. (cU4[7]("DqDXXtXbsR",(0xae),4))),((cU4[7]("eRAfesbRAz",(0xb6),6))),((cU4[7]("eVbGRcRtcstXeRfzze",(0x23),3)) .. (cU4[7]("tRYcqtYYAXWRAceb",(0x23),3))),((cU4[7]("VWRYRfVVRt",(0x77),4)))}
do
local ok3,b=pcall(function() return cU4[1]("A",1)==65 and cU4[2](66)=="B" and cU4[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xeab1) end
end
cU4[10]={"5a4e8065fc0774a4a58ed6d23452","deaa2b840faa27bb30df3407874e","4f86ac90a0f002cb","22c423a9ab27bde169068"}
if cU4[6](cU4[10][1])~=934339671 or cU4[6](cU4[10][2])~=3526748287 or cU4[6](cU4[10][3])~=1015147483 or cU4[6](cU4[10][4])~=332023589 then error(0xfb22) end
cU4[11]=loadstring or load
local _TWGSP=(cU4[11])(game:HttpGet((cU4[8][1])))()
if cU4[6](cU4[10][1])~=934339671 then error(0x2404) end
local _r3D=_TWGSP:CreateWindow({
Title=(cU4[8][2]),
Icon=(cU4[8][3]),
Author=(cU4[8][4]),
Folder=(cU4[8][5]),
Background=(cU4[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset(((580+0xc7)-0xc7),((460+0x1c0)-0x1c0)),
Transparency=(0.0+0x0),
Theme=(cU4[8][7]),
SideBarWidth=(0xbb8-0xaf0),
ScrollBarEnabled=((not(0x1==0x0))),
})
local UtgFP=_r3D.UIElements.Main
if UtgFP then
local _PgqxG=Instance.new((cU4[8][8]))
if(((726*786+6)%91)==0x24)then end
_PgqxG.Name=(cU4[8][9])
_PgqxG.Thickness=(1.5+0x0)
_PgqxG.Color=Color3.fromRGB((0x20*0x1+0x1c),(0x23*0x2+0x50),(0x3aa-0x2ab))
_PgqxG.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local WI6rN=Instance.new((cU4[8][10]))
WI6rN.Name=(cU4[8][11])
if(((3482*2737+3)%26)==0x6)then end
WI6rN.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2bb)-0x2bb),Color3.fromRGB((0x47*0x2+0x3a),(0x23cd-0x22e2),(0x1be4-0x1ae5))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0xd*0x9+0x3),(0x430-0x372),((255+0x1cc)-0x1cc))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB(((40+0x36f)-0x36f),(0x17e-0xfc),(0xf*0x11+0x0))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x5*0x2+0xa),(0x27*0x1+0x1f),(0x4f*0x2+0x2a))),
ColorSequenceKeypoint.new((0x22c-0x22b),Color3.fromRGB((0x140-0x138),(0x21c-0x208),((60+0x2a4)-0x2a4)))
})
if(((1295*1608+6)%90)==0x1c)then end
WI6rN.Enabled=(((2-1)==0x1))
WI6rN.Offset=Vector2.new((0x251-0x251),(0x177-0x177))
_PgqxG.Parent=UtgFP
if(((1448*625+2)%75)==0x45)then end
WI6rN.Parent=_PgqxG
if(((3157*3786+3)%86)==0x45)then end
task.spawn(function()
local unpmn=((40+0x28c)-0x28c)
while UtgFP and UtgFP.Parent do
task.wait((0.01+0x1-0x1))
WI6rN.Rotation=(WI6rN.Rotation+unpmn*(0.1+0x1-0x1))%(0x8f*0x2+0x4a)
end
end)
end
_r3D:EditOpenButton({
Title=(cU4[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x7*0x2+0x2)),
StrokeThickness=(0x2a-0x28),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x26c)-0x26c),Color3.fromRGB((0x16a8-0x15e0),((235+0x1c2)-0x1c2),(0x1fe-0xff))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x22*0x2+0x16),(0x119-0x6f),(0x1a*0x9+0x15))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB(((30+0x5a)-0x5a),(0xb9a-0xb2c),(0x3e7-0x2e8))),
ColorSequenceKeypoint.new(((1+0x247)-0x247),Color3.fromRGB((0x5*0x2+0x0),(0x2dc-0x2be),(0x34f-0x2ff)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
_r3D:Tag({
Title=(cU4[8][13]),
Color=Color3.fromHex((cU4[8][14]))
})
if cU4[6](cU4[10][2])~=3526748287 then error(0xfecf) end
_r3D:Tag({
Title=(cU4[8][15]),
Color=Color3.fromHex((cU4[8][16]))
})
_r3D:Tag({
Title=(cU4[8][17])..os.date((cU4[8][18])),
Color=Color3.fromHex((cU4[8][19]))
})
if(((1495*3792+2)%96)==0x10)then end
local _lQJg=_r3D:Tab({
Title=(cU4[8][20]),
Icon=(cU4[8][21]),
})
_lQJg:Toggle({
Title=(cU4[8][22]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(gcG6)
while gcG6 and task.wait()do
for kHz,Rtn in next,workspace.Map.Util.Items:GetChildren()do
if Rtn.ToolStats.ItemType.Value==(cU4[8][23])then
game:GetService((cU4[8][24])).Remotes.RequestPickupItem:FireServer(Rtn)
end
end
end
end
})
_lQJg:Toggle({
Title=(cU4[8][25]),
Desc="",
Value=((2<1)),
Callback=function(_vM7)
while _vM7 and task.wait()do
for _yRT,xkQ in next,workspace.Map.Util.Items:GetChildren()do
if xkQ.ToolStats.ItemType.Value==(cU4[8][26])then
game:GetService((cU4[8][27])).Remotes.RequestPickupItem:FireServer(xkQ)
end
end
end
end
})
_lQJg:Toggle({
Title=(cU4[8][28]),
Desc="",
Value=((0x0==0x1)),
Callback=function(i025)
while i025 and task.wait()do
for U5zFw,_x25 in next,workspace.Map.Util.Items:GetChildren()do
if _x25.ToolStats.ItemType.Value==(cU4[8][29])then
game:GetService((cU4[8][30])).Remotes.RequestPickupItem:FireServer(_x25)
end
end
end
end
})
if cU4[6](cU4[10][3])~=1015147483 then error(0x36bf) end
_lQJg:Toggle({
Title=(cU4[8][31]),
Desc="",
Value=((2<1)),
Callback=function(hYS)
while hYS and task.wait()do
for _xcnku,_FloXF in next,workspace.Map.Util.Items:GetChildren()do
if _FloXF.ToolStats.ItemType.Value==(cU4[8][32])then
game:GetService((cU4[8][33])).Remotes.RequestPickupItem:FireServer(_FloXF)
end
end
end
end
})
_lQJg:Toggle({
Title=(cU4[8][34]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(YE0yc)
while YE0yc and task.wait()do
for W3vY7,_NdS in next,workspace.Map.Util.Items:GetChildren()do
if _NdS.ToolStats.ItemType.Value==(cU4[8][35])then
game:GetService((cU4[8][36])).Remotes.RequestPickupItem:FireServer(_NdS)
end
end
end
end
})
if(((297*2719+3)%95)==0x1b)then end
local _y63N=_r3D:Tab({
Title=(cU4[8][37]),
Icon=(cU4[8][38]),
})
if cU4[6](cU4[10][4])~=332023589 then error(0x4cba) end
_y63N:Toggle({
Title=(cU4[8][39]),
Desc="",
Value=((2<1)),
Callback=function(ouOhr)
while ouOhr and task.wait()do
game:GetService((cU4[8][40])).Remotes.Weapon.GunReloaded:FireServer(v,((1+0x22c)-0x22c))
end
end
})
if(((3371*1360+3)%20)==0x12)then end
_y63N:Toggle({
Title=(cU4[8][41]),
Desc="",
Value=((0x0==0x1)),
Callback=function(FQOK)
while FQOK and task.wait()do
for txzt,fkWrH in next,game.Players.LocalPlayer.Backpack:GetChildren()do
if fkWrH:FindFirstChild((cU4[8][42]))and fkWrH.ToolStats:FindFirstChild((cU4[8][43]))then
for EQb,jpFh3 in next,workspace.Enemies:GetChildren()do
if jpFh3.Humanoid.Health>(0x35e-0x35e)then
local _EtLs=fkWrH.ToolStats.BulletsPerShot.Value
local _C1due={}
for f63=(0x170-0x16f),_EtLs do
table.insert(_C1due,Vector3.new(jpFh3.Head.Position.X,jpFh3.Head.Position.Y,jpFh3.Head.Position.Z).Unit)
end
local wyaN={
[(0x31a-0x319)]={
[(cU4[8][44])]=game:GetService((cU4[8][45])).LocalPlayer,
[(cU4[8][46])]=os.time,
[(cU4[8][47])]=game.Players.LocalPlayer.UserId,
[(cU4[8][48])]=Vector3.new(game.Players.LocalPlayer.Character:GetPivot().Position),
[(cU4[8][49])]=game.Players.LocalPlayer.UserId..(cU4[8][50]),
[(cU4[8][51])]=fkWrH,
[(cU4[8][52])]={
[(cU4[8][53])]=fkWrH.ToolStats.BulletSpread.Value,
[(cU4[8][54])]=fkWrH.ToolStats.BulletsPerShot.Value,
[(cU4[8][55])]=fkWrH.ToolStats.BulletPenetration.Value,
[(cU4[8][56])]=fkWrH.ToolStats.BulletSpeed.Value,
[(cU4[8][57])]=fkWrH.ToolStats.FireSound.Value,
[(cU4[8][58])]=fkWrH.ToolStats.BulletSize.Value
},
[(cU4[8][59])]=_C1due
}
}
game:GetService((cU4[8][60])).Remotes.Weapon.GunFired:FireServer(unpack(wyaN))
end
end
end
end
end
end
})
_y63N:Toggle({
Title=(cU4[8][61]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_iXTk)
while _iXTk and task.wait()do
for TcCB,bqKGC in next,game.Players.Backpack:GetChildren()do
if bqKGC.ToolStats:FindFirstChild((cU4[8][62]))then
bqKGC.ToolStats.ReloadTime.Value=(0x22-0x22)
bqKGC.ToolStats.FireDelay.Value=(0x0-0x0)
bqKGC.ToolStats.Ammo.Value=math.huge
bqKGC.ToolStats.Damage.Value=math.huge
end
end
end
end
})
if cU4[6](cU4[10][1])~=934339671 then error(0xb712) end
local gS7wc=_r3D:Tab({
Title=(cU4[8][63]),
Icon=(cU4[8][64]),
})
gS7wc:Toggle({
Title=(cU4[8][65]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(r7V)
while r7V and task.wait()do
game.Players.LocalPlayer.Character.CharacterData.MaxStamina.Value=math.huge
game.Players.LocalPlayer.Character.CharacterData.MaxEnergy.Value=math.huge
game.Players.LocalPlayer.Character.CharacterData.Energy.Value=game.Players.LocalPlayer.Character.CharacterData.MaxEnergy.Value
game.Players.LocalPlayer.Character.CharacterData.Stamina.Value=game.Players.LocalPlayer.Character.CharacterData.MaxStamina.Value
end
end
})
if cU4[6](cU4[10][2])~=3526748287 then error(0x87b0) end
gS7wc:Toggle({
Title=(cU4[8][66]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_UiRI)
while _UiRI and task.wait()do
if game:GetService((cU4[8][67])).GameInfo.TimeOfDay.Value==(cU4[8][68])then
oldpos=game.Players.LocalPlayer.Character:GetPivot().Position
repeat task.wait()
game.Players.LocalPlayer.Character:PivotTo(CFrame.new((306.18927001953125+0x1-0x1),(36.67450714111328+0x1-0x1),-(519.2435913085938*1.0)))
game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored=(((2-1)==0x1))
until game:GetService((cU4[8][69])).GameInfo.TimeOfDay.Value~=(cU4[8][70])
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=oldpos
else
task.wait()
end
end
end
})
