--[[ This file is protected by ylw ]]
local Cg={}
Cg[1],Cg[2],Cg[3]=string.byte,string.char,table.concat
Cg[4]=(function()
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
Cg[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Cg[1](s,i))%0x100000000 end
return h%0x100000000
end
Cg[5]={}
do local t="fDtqGYXzVceRbsWA" for i=1,#t do Cg[5][Cg[1](t,i)]=i-1 end end
Cg[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Cg[2](Cg[4](Cg[5][Cg[1](s,i*2-1)]*16+Cg[5][Cg[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Cg[2]((Cg[5][Cg[1](s,i*2-1)]*16+Cg[5][Cg[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Cg[4](Cg[5][Cg[1](s,i*2-1)]*16+Cg[5][Cg[1](s,i*2)],(k*j)%256) o[j]=Cg[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Cg[2]((Cg[5][Cg[1](s,i*2-1)]*16+Cg[5][Cg[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Cg[2](Cg[4](Cg[5][Cg[1](s,i*2-1)]*16+Cg[5][Cg[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Cg[5][Cg[1](s,i*2-1)]*16+Cg[5][Cg[1](s,i*2)] o[j]=Cg[2]((255-((e-(k+j*9)%256))%256)) end
end
return Cg[3](o)
end
Cg[8]={((Cg[7]("zqYzYRGXGVGDzDDAtbDtGbGqtAWsWzsesDsG",(0x34),6)) .. (Cg[7]("zfzqcGGsGtGYzDttDADAfzfGAeAsWYWcstbz",(0x34),6)) .. (Cg[7]("zDXRYWYtVtqYqcqDDRYYGWGqqVtAtXszscbq",(0x34),6)) .. (Cg[7]("GXqcqGzDtVtGtqfWGqARAzAXWDDXbc",(0x34),6))),((Cg[7]("YbzDRbAWWGDeWt",(0x26),3))),((Cg[7]("qcqstXDR",(0x88),6))),((Cg[7]("GtGGtWzWDbte",(0x84),6))),((Cg[7]("fGtDDGDWGbXeYe",(0x9e),3))),((Cg[7]("WzWXWDWVWVeGVWVRbfbqscsVbXsGczsAsfeAWecDeWRzRseqWXWRWbbAVcVAVVVqbfVfcGVAsGVbXGXtzGtYXY",(0x46),5)) .. (Cg[7]("WeAqADWRRGAqbfbsbcVYbGssstsDsbWqsResRteXezeDRfRfVVWRWescsYsXsbsYszbXbfbRbcbztAzGXcXs",(0x46),5))),((Cg[7]("cWzcVtVW",(0xca),3))),((Cg[7]("VzcXRAVszGzbGRGV",(0xc5),1))),((Cg[7]("szAbffWRsGAfWcWDsVbs",(0x66),4))),((Cg[7]("YqGXqXqqtzDstzAYAfAY",(0x99),2))),((Cg[7]("szAGWWARWXsXbXbWbGsYssbt",(0x49),5))),((Cg[7]("GcGbzbtstDDbtb",(0x70),6))),((Cg[7]("WzWWDAbAesfV",(0x1b),2)) .. (Cg[7]("ARWbDbszbsfz",(0x1b),2)) .. (Cg[7]("WWbbDWWVWDfV",(0x1b),2))),((Cg[7]("etbWqfzVVXWezY",(0x47),3))),((Cg[7]("qVzbGRfWYAXc",(0xed),5)) .. (Cg[7]("qVYVXDfDzszq",(0xed),5)) .. (Cg[7]("qRYGYVftYDXb",(0xed),5)) .. (Cg[7]("qVzDGR",(0xed),5))),((Cg[7]("WAqRWfRGzVfbVX",(0xb4),3))),((Cg[7]("zDGGDYXtfDffYGffDeGVADfcVeXR",(0x6f),4))),((Cg[7]("RGWqRteYWVeqcXsf",(0x6c),4))),((Cg[7]("qGttteXqXXXqXR",(0x8a),5))),((Cg[7]("DXAebGDsWqeVsAWtcf",(0x6d),6)) .. (Cg[7]("qXAYbqfRsAeRfDWccf",(0x6d),6)) .. (Cg[7]("tYfzbXfqfYecWRsecf",(0x6d),6))),((Cg[7]("eqeYRGeDeVeG",(0x5f),5))),((Cg[7]("ezftztVADs",(0x63),3)) .. (Cg[7]("RDVGWtcVze",(0x63),3)) .. (Cg[7]("cXtXYzAsqR",(0x63),3)) .. (Cg[7]("DqqWqs",(0x63),3))),((Cg[7]("cXcRVAVzcqXcXbXGYcXz",(0xb1),6))),((Cg[7]("GXYVYDGsYGtWqWqeqtqR",(0x7),4))),((Cg[7]("szzDVAbY",(0xc),4)) .. (Cg[7]("zcctbRzG",(0xc),4)) .. (Cg[7]("eYsqVfXX",(0xc),4)) .. (Cg[7]("sVVsVGbz",(0xc),4)) .. (Cg[7]("zVcq",(0xc),4))),((Cg[7]("WefWfcAc",(0x57),4))),((Cg[7]("sYWqWcWfsV",(0x78),4)) .. (Cg[7]("WXsAWsscsq",(0x78),4)) .. (Cg[7]("sXAtWVWXsf",(0x78),4)) .. (Cg[7]("WeWq",(0x78),4))),((Cg[7]("sVztcfbXXXzA",(0xb),4)) .. (Cg[7]("sXzAcbbezzYs",(0xb),4)) .. (Cg[7]("sXzGzDbVzfVb",(0xb),4)) .. (Cg[7]("szcVzV",(0xb),4))),((Cg[7]("RYsXbXsqbqbtReRqeARX",(0x8c),4))),((Cg[7]("bRttXbeGYb",(0x79),3)) .. (Cg[7]("DRRttbWGGA",(0x79),3)) .. (Cg[7]("GRbqcsRYGb",(0x79),3)) .. (Cg[7]("eGfA",(0x79),3))),((Cg[7]("XXGVADDRqGscfWtqRAADfReD",(0x81),6)) .. (Cg[7]("GGGeAYtRDRscDWtYRWfesqeD",(0x81),6))),((Cg[7]("ssAVbXsteD",(0x83),1))),((Cg[7]("qeRetVDe",(0x3f),3)) .. (Cg[7]("RReRGVec",(0x3f),3)) .. (Cg[7]("RRVVqVXc",(0x3f),3)) .. (Cg[7]("VeeRYcbc",(0x3f),3)) .. (Cg[7]("Xc",(0x3f),3))),((Cg[7]("qGXWYbWXceRYbbeqAtRVbYWscWDRqV",(0xcf),1))),((Cg[7]("DGDYfq",(0x46),1))),((Cg[7]("VRWAXYfVcADtcVqbDf",(0x35),3)) .. (Cg[7]("AWfYtVtWttsVYAzq",(0x35),3))),((Cg[7]("DczqYsDAzz",(0xf7),5)) .. (Cg[7]("YcDtXqGbDG",(0xf7),5)) .. (Cg[7]("XeztDAzzYt",(0xf7),5)) .. (Cg[7]("DGXzzX",(0xf7),5))),((Cg[7]("qsYYGbYtYYGG",(0x6),4))),((Cg[7]("eDcYVVVecG",(0xde),6)) .. (Cg[7]("eXcbVGVWVq",(0xde),6)) .. (Cg[7]("ecVAVczRcq",(0xde),6)) .. (Cg[7]("VezA",(0xde),6))),((Cg[7]("DzzbXADbXRcz",(0xf7),5))),((Cg[7]("YqYsYYYGGAqAqqqXqe",(0xb),4))),((Cg[7]("bqRzVYsbRYXzcWRqGAVDcRqD",(0x11),6))),((Cg[7]("bXsGsesDbcRW",(0x87),4)) .. (Cg[7]("sYWqbAbcRqbA",(0x87),4)) .. (Cg[7]("WqWDbRbbbY",(0x87),4))),((Cg[7]("GzqRXqqqXcYVDVRXczbteAcG",(0xa2),1))),((Cg[7]("RYszVVWRVAfWtfDtRz",(0xf2),3))),((Cg[7]("zqcecYct",(0xc9),4))),((Cg[7]("efceztXGzGGfXGtstAttfsfz",(0xd9),1))),((Cg[7]("VtzezWXDzfYbXA",(0xb7),6))),((Cg[7]("beWVWbsesGRAbAbWbD",(0x77),4))),((Cg[7]("GsGAqADY",(0xc8),2)) .. (Cg[7]("Yftsqsqs",(0xc8),2)) .. (Cg[7]("YXGtGAqf",(0xc8),2)) .. (Cg[7]("YXGtGctG",(0xc8),2)) .. (Cg[7]("qeDV",(0xc8),2))),((Cg[7]("ffVqqtWYVYtY",(0xd1),3))),((Cg[7]("YtGqGc",(0x82),5))),((Cg[7]("GszG",(0xe),2))),((Cg[7]("eYcWVeVWztXeXXVtYGGeGfGXqcqW",(0x8d),6))),((Cg[7]("XftXtzDAte",(0x76),6)) .. (Cg[7]("tWqGtGDRfc",(0x76),6)) .. (Cg[7]("qstctDDYtW",(0x76),6)) .. (Cg[7]("tAqGtzDqfb",(0x76),6))),((Cg[7]("GtGAAVtGYAcVGYfDXebzfDVA",(0xab),3))),((Cg[7]("XAXqYYqcYDqstDqsqztDtDDeDbWt",(0x99),2))),((Cg[7]("AqqWRWGcqzztbDfsVc",(0xad),3)) .. (Cg[7]("VWGscVtXettfDsAR",(0xad),3))),((Cg[7]("eXVGctXzzsYDXDGAtcqbft",(0xd7),1))),((Cg[7]("GGXXXWGbXYtbtYqqfW",(0xf5),1))),((Cg[7]("AAWDWcAXbbstbtRcezsD",(0xb),6))),((Cg[7]("AzsAbRscsbRXebezeYceRqRV",(0x58),5))),((Cg[7]("AtcXqRzWqD",(0x14),3)) .. (Cg[7]("ttfXzRqWtt",(0x14),3)) .. (Cg[7]("ztzzbeXAtD",(0x14),3)) .. (Cg[7]("zWXt",(0x14),3))),((Cg[7]("VDXWeAXczYcRqtYbVzYDtYzfqDqRYc",(0x6e),2))),((Cg[7]("sXAsAVAY",(0x66),4))),((Cg[7]("fRGDzRfGXXGf",(0x70),5))),((Cg[7]("ctzWVYVf",(0x4),2))),((Cg[7]("YAfGzetDfRsz",(0xb9),3)) .. (Cg[7]("WAqYReDtecAz",(0xb9),3)) .. (Cg[7]("fbbzzeWqYRWz",(0xb9),3)) .. (Cg[7]("qbqXResftVtz",(0xb9),3))),((Cg[7]("eAXcYbeDGAGRcGtWGb",(0x31),4)) .. (Cg[7]("eAGAXVeqzfXqcYtVXD",(0x31),4))),((Cg[7]("qcteDWDDDqDs",(0x67),6)) .. (Cg[7]("tVGftXDbfGfW",(0x67),6)) .. (Cg[7]("tWtqtffXff",(0x67),6))),((Cg[7]("cRVRVVcGzs",(0xc8),1))),((Cg[7]("feAWADAqAs",(0x47),6)) .. (Cg[7]("fAfYWsAzWb",(0x47),6)) .. (Cg[7]("DtAVAtWGAb",(0x47),6)) .. (Cg[7]("AqWV",(0x47),6))),((Cg[7]("GAXsXfXtzc",(0xff),5)))}
do
local ok3,b=pcall(function() return Cg[1]("A",1)==65 and Cg[2](66)=="B" and Cg[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x5f19) end
end
Cg[10]={"966cdc5e285a","783589379f0180cf","0b6447ce045a4993150b","2103dd0c2bf3d850f34138c78c","2d34da81d184","995a6b733f5fe0d737"}
if Cg[6](Cg[10][1])~=4149515751 or Cg[6](Cg[10][2])~=2770765789 or Cg[6](Cg[10][3])~=1351943658 or Cg[6](Cg[10][4])~=2794481315 or Cg[6](Cg[10][5])~=57388486 or Cg[6](Cg[10][6])~=2334365878 then error(0xaf15) end
Cg[11]=loadstring or load
local BSd9U=(Cg[11])(game:HttpGet((Cg[8][1])))()
local bYE9=BSd9U:CreateWindow({
Title=(Cg[8][2]),
Icon=(Cg[8][3]),
Author=(Cg[8][4]),
Folder=(Cg[8][5]),
Background=(Cg[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x4f4c-0x4d08),(0x4a*0x2+0x138)),
Transparency=(0.0*1.0),
Theme=(Cg[8][7]),
SideBarWidth=(0x22*0x2+0x84),
ScrollBarEnabled=((1<2)),
})
local SrH2=bYE9.UIElements.Main
if Cg[6](Cg[10][1])~=4149515751 then error(0x6ef1) end
if SrH2 then
local JanDm=Instance.new((Cg[8][8]))
if(((2611*3939+6)%68)==0x4)then end
JanDm.Name=(Cg[8][9])
JanDm.Thickness=(1.5+0x1-0x1)
JanDm.Color=Color3.fromRGB((0x1a*0x2+0x8),(0x6*0x2+0x8a),(0x11*0x2+0xdd))
JanDm.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _IJK=Instance.new((Cg[8][10]))
_IJK.Name=(Cg[8][11])
if(((3953*2010+2)%94)==0x25)then end
_IJK.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1d5-0x1d5),Color3.fromRGB((0x1f40-0x1e78),((235+0x213)-0x213),(0x2a7-0x1a8))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0xe88-0xe10),(0x278-0x1ba),(0x1c*0x2+0xc7))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x6*0x2+0x1c),((130+0x18)-0x18),((255+0x1b1)-0x1b1))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0xc8-0xb4),(0x7ee-0x7a8),(0x1130-0x1068))),
ColorSequenceKeypoint.new(((1+0xe7)-0xe7),Color3.fromRGB((0x4*0x2+0x0),((20+0x17f)-0x17f),(0x11*0x3+0x9)))
})
_IJK.Enabled=((1<2))
_IJK.Offset=Vector2.new(((0+0x2c)-0x2c),(0x238-0x238))
JanDm.Parent=SrH2
_IJK.Parent=JanDm
task.spawn(function()
local SDdxn=(0x11*0x2+0x6)
while SrH2 and SrH2.Parent do
task.wait((0.01*1.0))
_IJK.Rotation=(_IJK.Rotation+SDdxn*(0.1+0x0))%(0x2d0-0x168)
end
end)
end
bYE9:EditOpenButton({
Title=(Cg[8][12]),
Icon="",
CornerRadius=UDim.new((0x1f1-0x1f1),(0x240-0x230)),
StrokeThickness=(0x15b-0x159),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1f8-0x1f8),Color3.fromRGB((0x9*0x16+0x2),(0x13*0xc+0x7),(0x9*0x1c+0x3))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0xd02-0xca8),(0x164-0xba),(0x129-0x2a))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x2b2-0x294),(0x22*0x3+0x8),(0x7*0x2+0xf1))),
ColorSequenceKeypoint.new((0x1d-0x1c),Color3.fromRGB((0x2*0x5+0x0),(0x15*0x1+0x9),(0x21*0x2+0xe)))
}),
Draggable=((not(0x1==0x0))),
})
if(((3167*529+5)%21)==0xd)then end
bYE9:Tag({
Title=(Cg[8][13]),
Color=Color3.fromHex((Cg[8][14]))
})
bYE9:Tag({
Title=(Cg[8][15]),
Color=Color3.fromHex((Cg[8][16]))
})
bYE9:Tag({
Title=(Cg[8][17])..os.date((Cg[8][18])),
Color=Color3.fromHex((Cg[8][19]))
})
local DlhT=bYE9:Tab({
Title=(Cg[8][20]),
Icon=(Cg[8][21]),
})
if Cg[6](Cg[10][2])~=2770765789 then error(0x497d) end
DlhT:Keybind({
Title=(Cg[8][22]),
Desc=(Cg[8][23]),
Value=(Cg[8][24]),
Callback=function(_Vnx4)
bYE9:Toggle()
end,
})
DlhT:Toggle({
Title=(Cg[8][25]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_UGhNa)
while _UGhNa and task.wait()do
for Con4d,B8VPh in next,workspace.Map.Util.Items:GetChildren()do
if B8VPh.ToolStats.ItemType.Value==(Cg[8][26])then
game:GetService((Cg[8][27])).Remotes.RequestPickupItem:FireServer(B8VPh)
end
end
end
end
})
if(((1836*2631+4)%71)==0x3)then end
DlhT:Toggle({
Title=(Cg[8][28]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(xx8)
while xx8 and task.wait()do
for kwhaL,JdF in next,workspace.Map.Util.Items:GetChildren()do
if JdF.ToolStats.ItemType.Value==(Cg[8][29])then
game:GetService((Cg[8][30])).Remotes.RequestPickupItem:FireServer(JdF)
end
end
end
end
})
DlhT:Toggle({
Title=(Cg[8][31]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(CJKBO)
while CJKBO and task.wait()do
for _rnQJW,yOG in next,workspace.Map.Util.Items:GetChildren()do
if yOG.ToolStats.ItemType.Value==(Cg[8][32])then
game:GetService((Cg[8][33])).Remotes.RequestPickupItem:FireServer(yOG)
end
end
end
end
})
DlhT:Toggle({
Title=(Cg[8][34]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(Ilq)
while Ilq and task.wait()do
for aKv,cM58 in next,workspace.Map.Util.Items:GetChildren()do
if cM58.ToolStats.ItemType.Value==(Cg[8][35])then
game:GetService((Cg[8][36])).Remotes.RequestPickupItem:FireServer(cM58)
end
end
end
end
})
DlhT:Toggle({
Title=(Cg[8][37]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_dxssB)
while _dxssB and task.wait()do
for _PYX,_l8Vvd in next,workspace.Map.Util.Items:GetChildren()do
if _l8Vvd.ToolStats.ItemType.Value==(Cg[8][38])then
game:GetService((Cg[8][39])).Remotes.RequestPickupItem:FireServer(_l8Vvd)
end
end
end
end
})
if Cg[6](Cg[10][3])~=1351943658 then error(0xa4b9) end
local _MC4=bYE9:Tab({
Title=(Cg[8][40]),
Icon=(Cg[8][41]),
})
_MC4:Toggle({
Title=(Cg[8][42]),
Desc="",
Value=((2<1)),
Callback=function(_MLoQz)
while _MLoQz and task.wait()do
game:GetService((Cg[8][43])).Remotes.Weapon.GunReloaded:FireServer(v,(0x7e-0x7d))
end
end
})
if(((3298*3532+1)%25)==0x4)then end
_MC4:Toggle({
Title=(Cg[8][44]),
Desc="",
Value=((0x0==0x1)),
Callback=function(gZBBz)
while gZBBz and task.wait()do
for FrdsL,NEXnQ in next,game.Players.LocalPlayer.Backpack:GetChildren()do
if NEXnQ:FindFirstChild((Cg[8][45]))and NEXnQ.ToolStats:FindFirstChild((Cg[8][46]))then
for A3jR,KaxS in next,workspace.Enemies:GetChildren()do
if KaxS.Humanoid.Health>(0x133-0x133)then
local _r8JY=NEXnQ.ToolStats.BulletsPerShot.Value
local zIFkw={}
for _vZT=(0x22-0x21),_r8JY do
table.insert(zIFkw,Vector3.new(KaxS.Head.Position.X,KaxS.Head.Position.Y,KaxS.Head.Position.Z).Unit)
end
local _FsQQ={
[(0x1c6-0x1c5)]={
[(Cg[8][47])]=game:GetService((Cg[8][48])).LocalPlayer,
[(Cg[8][49])]=os.time,
[(Cg[8][50])]=game.Players.LocalPlayer.UserId,
[(Cg[8][51])]=Vector3.new(game.Players.LocalPlayer.Character:GetPivot().Position),
[(Cg[8][52])]=game.Players.LocalPlayer.UserId..(Cg[8][53]),
[(Cg[8][54])]=NEXnQ,
[(Cg[8][55])]={
[(Cg[8][56])]=NEXnQ.ToolStats.BulletSpread.Value,
[(Cg[8][57])]=NEXnQ.ToolStats.BulletsPerShot.Value,
[(Cg[8][58])]=NEXnQ.ToolStats.BulletPenetration.Value,
[(Cg[8][59])]=NEXnQ.ToolStats.BulletSpeed.Value,
[(Cg[8][60])]=NEXnQ.ToolStats.FireSound.Value,
[(Cg[8][61])]=NEXnQ.ToolStats.BulletSize.Value
},
[(Cg[8][62])]=zIFkw
}
}
game:GetService((Cg[8][63])).Remotes.Weapon.GunFired:FireServer(unpack(_FsQQ))
end
end
end
end
end
end
})
_MC4:Toggle({
Title=(Cg[8][64]),
Desc="",
Value=((2<1)),
Callback=function(dW0t3)
while dW0t3 and task.wait()do
for eTfoC,olnjQ in next,game.Players.Backpack:GetChildren()do
if olnjQ.ToolStats:FindFirstChild((Cg[8][65]))then
olnjQ.ToolStats.ReloadTime.Value=((0+0x6c)-0x6c)
olnjQ.ToolStats.FireDelay.Value=(0x2ef-0x2ef)
olnjQ.ToolStats.Ammo.Value=math.huge
olnjQ.ToolStats.Damage.Value=math.huge
end
end
end
end
})
if(((2331*2408+4)%58)==0x1e)then end
local _DmZz=bYE9:Tab({
Title=(Cg[8][66]),
Icon=(Cg[8][67]),
})
if Cg[6](Cg[10][4])~=2794481315 then error(0x3f55) end
_DmZz:Toggle({
Title=(Cg[8][68]),
Desc="",
Value=((0x0==0x1)),
Callback=function(QpZ)
while QpZ and task.wait()do
game.Players.LocalPlayer.Character.CharacterData.MaxStamina.Value=math.huge
game.Players.LocalPlayer.Character.CharacterData.MaxEnergy.Value=math.huge
game.Players.LocalPlayer.Character.CharacterData.Energy.Value=game.Players.LocalPlayer.Character.CharacterData.MaxEnergy.Value
game.Players.LocalPlayer.Character.CharacterData.Stamina.Value=game.Players.LocalPlayer.Character.CharacterData.MaxStamina.Value
end
end
})
if Cg[6](Cg[10][5])~=57388486 then error(0xade8) end
_DmZz:Toggle({
Title=(Cg[8][69]),
Desc="",
Value=((2<1)),
Callback=function(e3Cbl)
while e3Cbl and task.wait()do
if game:GetService((Cg[8][70])).GameInfo.TimeOfDay.Value==(Cg[8][71])then
oldpos=game.Players.LocalPlayer.Character:GetPivot().Position
repeat task.wait()
game.Players.LocalPlayer.Character:PivotTo(CFrame.new((306.18927001953125*1.0),(36.67450714111328+0x0),-(519.2435913085938+0x1-0x1)))
game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored=(((2-1)==0x1))
until game:GetService((Cg[8][72])).GameInfo.TimeOfDay.Value~=(Cg[8][73])
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=oldpos
else
task.wait()
end
end
end
})
