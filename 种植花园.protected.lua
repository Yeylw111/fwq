--[[ This file is protected by ylw ]]
local Tn={}
Tn[1],Tn[2],Tn[3]=string.byte,string.char,table.concat
Tn[4]=(function()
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
Tn[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Tn[1](s,i))%0x100000000 end
return h%0x100000000
end
Tn[5]={}
do local t="zXRDYGcqbtVeAWsf" for i=1,#t do Tn[5][Tn[1](t,i)]=i-1 end end
Tn[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Tn[2](Tn[4](Tn[5][Tn[1](s,i*2-1)]*16+Tn[5][Tn[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Tn[2]((Tn[5][Tn[1](s,i*2-1)]*16+Tn[5][Tn[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Tn[4](Tn[5][Tn[1](s,i*2-1)]*16+Tn[5][Tn[1](s,i*2)],(k*j)%256) o[j]=Tn[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Tn[2]((Tn[5][Tn[1](s,i*2-1)]*16+Tn[5][Tn[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Tn[2](Tn[4](Tn[5][Tn[1](s,i*2-1)]*16+Tn[5][Tn[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Tn[5][Tn[1](s,i*2-1)]*16+Tn[5][Tn[1](s,i*2)] o[j]=Tn[2]((255-((e-(k+j*9)%256))%256)) end
end
return Tn[3](o)
end
Tn[8]={((Tn[7]("tXqRcqGzGszzcbqeXDzfzAVcfRAe",(0xec),1)) .. (Tn[7]("bWcsccYRGbYtRRRczRzXXGfAfzAA",(0xec),1)) .. (Tn[7]("bWRbqzYfYzXGXsDXXbzRzAetVYtD",(0xec),1)) .. (Tn[7]("WcReDAGRYbGADYqeztzeXVsAscbW",(0xec),1)) .. (Tn[7]("tYcqqVYszRGqRcDWzfYzzffzsX",(0xec),1))),((Tn[7]("tseReXVtGstRtt",(0xa9),4))),((Tn[7]("feeDWtVz",(0xf7),3))),((Tn[7]("sXsteWWDWeeD",(0x76),1))),((Tn[7]("GYGqbqDbRARqDq",(0x7b),6))),((Tn[7]("YYYeYcDWDefWsWsbXeXbXszWXGfWAYfYfefYeXWcWWsA",(0x1f),4)) .. (Tn[7]("YbYszDfsftfRRbRRXGXsWtXqzXXRAGzDfXsWfGVAszWb",(0x1f),4)) .. (Tn[7]("DWDeYGfADGRYRqRqsDXbXqzczqzzfGfGfefsfzstsqWY",(0x1f),4)) .. (Tn[7]("YzDczDzYzXftsssssWsqWsWVWDAWAfeffAfGst",(0x1f),4))),((Tn[7]("WDADAeWf",(0x1b),6))),((Tn[7]("VbttbAbzqGbWbsqt",(0xc6),6))),((Tn[7]("DesVscAGfsAseGeebVbe",(0x6c),1))),((Tn[7]("sbbtbYeYVbVbVceqeeVA",(0x5d),5))),((Tn[7]("eqeYeYVqVDtWbDVGqscGcGbc",(0xc0),6))),((Tn[7]("tVcWRcDcsVfsXz",(0xd4),3))),((Tn[7]("cecGXeGGDsfWDWYfsY",(0xc2),6)) .. (Tn[7]("ctqeXtDfDcffRcRGsG",(0xc2),6))),((Tn[7]("WGWfAqWXetADtt",(0x6f),2))),((Tn[7]("eqtssXVcqbAfcWqWebGbceVY",(0xb6),2))),((Tn[7]("VfeeVzeYebbAAc",(0xf4),3))),((Tn[7]("AzYbGfYYfbsYAXbfWRVezReAqGbt",(0xd7),3))),((Tn[7]("fbRsXWWYXDzRAWfb",(0x15),6))),((Tn[7]("sYszWtWzeWeqte",(0x71),2))),((Tn[7]("YWYGDXDsXfRDzz",(0xa9),2))),((Tn[7]("zcfffzWVWGWtsResVsAb",(0x12),6))),((Tn[7]("WVGWWAYsRfeXfDYDWRDGDGcY",(0x21),3))),((Tn[7]("DAXfzVzzDAXc",(0x33),5)) .. (Tn[7]("XtXtXeRXXzzV",(0x33),5)) .. (Tn[7]("XfzGzAXq",(0x33),5))),((Tn[7]("cXGzeRADzYGYzY",(0x61),3)) .. (Tn[7]("eXtRVRWDRYRYfG",(0x61),3)) .. (Tn[7]("ARWRGGWYbq",(0x61),3))),((Tn[7]("WczcbcfqfcqG",(0x50),3)) .. (Tn[7]("VqVGzcVcsqYc",(0x50),3)) .. (Tn[7]("AcDcscbqVc",(0x50),3))),((Tn[7]("WqWGWYAAebeWesbV",(0x3b),2))),((Tn[7]("sczszXfz",(0x5d),4)) .. (Tn[7]("zAzbfWfD",(0x5d),4)) .. (Tn[7]("fzzbzDzD",(0x5d),4)) .. (Tn[7]("ssfVzczD",(0x5d),4))),((Tn[7]("bYWqfzcADDRtGtDYqVDWqsGf",(0x56),1))),((Tn[7]("DqRRDbzf",(0x36),1))),((Tn[7]("AVAtcbVbVAYVbztqDzcXGXXY",(0xf4),6))),((Tn[7]("XDRVRbDGRVRzRc",(0xa0),5))),((Tn[7]("GGRRzfGYDzGsRzYWYRRtGfqe",(0xd8),5))),((Tn[7]("DYRcRsYz",(0x7e),6))),((Tn[7]("sWXXztfAfbzz",(0x54),4))),((Tn[7]("YVqWcWYGYGDzDzDzXf",(0xf6),1))),((Tn[7]("GRYRYYGA",(0x9),1))),((Tn[7]("XszVzAzsWf",(0x89),2))),((Tn[7]("bftWbYcVqsqVqAGcRbRYDe",(0xcf),1))),((Tn[7]("fqsGszWfsRsXAtVVeRefetVAtbtAqt",(0x22),2))),((Tn[7]("DADXRqRRXsfGXqzeftfcsefDsDWfec",(0x5f),2))),((Tn[7]("tqRRWXYAzt",(0xdd),3))),((Tn[7]("RqWDtsXtscqDAsYb",(0x6c),3))),((Tn[7]("VXtftqbDtA",(0xe1),6))),((Tn[7]("ARWAstWceAAbWYWX",(0x7b),4))),((Tn[7]("AtscWssRAsAWAYAVAVtAeteXVVVbVq",(0x82),4))),((Tn[7]("WcfDsDWfsX",(0x72),4))),((Tn[7]("eqttbbteGXcGqGqs",(0xf9),5))),((Tn[7]("sbzGfGfXfD",(0x60),4))),((Tn[7]("VAVGVWeG",(0xfd),6))),((Tn[7]("fcRDfYWXGzttcAzAGVcbfVXf",(0x41),3))),((Tn[7]("zVDtDDzsYGDeXfzfXfXzzY",(0xab),5))),((Tn[7]("VeYGcDttDtGRbVRqGGqeRGDV",(0x38),4))),((Tn[7]("GqqYqRYqXbXcRcDszRXWfG",(0xf7),1)))}
do
local ok3,b=pcall(function() return Tn[1]("A",1)==65 and Tn[2](66)=="B" and Tn[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x6a45) end
end
Tn[10]={"28484582094a86c0509dcd6033","89a86e9dc8a128","b70c437a3d0489d220613","97f71898fbc68","f61d79f0b6a68b9","bbe8164083a024d9e7b5"}
if Tn[6](Tn[10][1])~=3859305435 or Tn[6](Tn[10][2])~=1569913205 or Tn[6](Tn[10][3])~=35957741 or Tn[6](Tn[10][4])~=880829012 or Tn[6](Tn[10][5])~=701400707 or Tn[6](Tn[10][6])~=446551010 then error(0x56f9) end
Tn[11]=loadstring or load
local _ilQB=(Tn[11])(game:HttpGet((Tn[8][1])))()
if Tn[6](Tn[10][1])~=3859305435 then error(0x898f) end
local V1QP0=_ilQB:CreateWindow({
Title=(Tn[8][2]),
Icon=(Tn[8][3]),
Author=(Tn[8][4]),
Folder=(Tn[8][5]),
Background=(Tn[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x5618-0x53d4),(0x238-0x6c)),
Transparency=(0.0+0x0),
Theme=(Tn[8][7]),
SideBarWidth=((200+0x9e)-0x9e),
ScrollBarEnabled=((0x0==0x0)),
})
if(((3523*3186+3)%81)==0x34)then end
local Bef6=V1QP0.UIElements.Main
if Tn[6](Tn[10][2])~=1569913205 then error(0xfca1) end
if Bef6 then
local yaA=Instance.new((Tn[8][8]))
if Tn[6](Tn[10][3])~=35957741 then error(0x13ea) end
yaA.Name=(Tn[8][9])
if Tn[6](Tn[10][4])~=880829012 then error(0x465d) end
yaA.Thickness=(1.5*1.0)
if Tn[6](Tn[10][5])~=701400707 then error(0x83d2) end
yaA.Color=Color3.fromRGB((0x15*0x2+0x12),(0x122a-0x1194),(0x65*0x2+0x35))
if(((3609*3696+5)%31)==0xf)then end
yaA.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _NXY3=Instance.new((Tn[8][10]))
if(((1468*1781+2)%23)>=0x17)then end
_NXY3.Name=(Tn[8][11])
_NXY3.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x334-0x334),Color3.fromRGB((0x25*0x5+0xf),((235+0x1c0)-0x1c0),(0x2ca-0x1cb))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x708-0x690),(0x1d2-0x114),(0x3d8-0x2d9))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0xd*0x2+0xe),(0x69a-0x618),((255+0x23e)-0x23e))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x4*0x2+0xc),(0x118-0xd2),(0x1f40-0x1e78))),
ColorSequenceKeypoint.new(((1+0x11e)-0x11e),Color3.fromRGB((0x121-0x119),(0x5*0x2+0xa),(0x1a4-0x168)))
})
if Tn[6](Tn[10][6])~=446551010 then error(0x673b) end
_NXY3.Enabled=(((2-1)==0x1))
_NXY3.Offset=Vector2.new((0x15f-0x15f),(0x379-0x379))
if Tn[6](Tn[10][1])~=3859305435 then error(0x3d93) end
yaA.Parent=Bef6
_NXY3.Parent=yaA
if Tn[6](Tn[10][2])~=1569913205 then error(0x83f9) end
task.spawn(function()
local QXbA=((40+0x218)-0x218)
while Bef6 and Bef6.Parent do
task.wait((0.01*1.0))
_NXY3.Rotation=(_NXY3.Rotation+QXbA*(0.1+0x0))%((360+0xb0)-0xb0)
end
end)
end
if(((2040*2307+2)%60)==0x25)then end
V1QP0:EditOpenButton({
Title=(Tn[8][12]),
Icon="",
CornerRadius=UDim.new((0x26c-0x26c),(0xd0-0xc0)),
StrokeThickness=(0x49-0x47),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x24e-0x24e),Color3.fromRGB((0x39*0x2+0x56),(0x1d6-0xeb),(0x1f2-0xf3))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0xe10-0xdb6),(0x146-0x9c),(0x2de-0x1df))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB(((30+0xd9)-0xd9),(0x2e6-0x278),(0x3b3-0x2b4))),
ColorSequenceKeypoint.new(((1+0x232)-0x232),Color3.fromRGB((0xa*0x1+0x0),((30+0x76)-0x76),(0xbe0-0xb90)))
}),
Draggable=((1<2)),
})
V1QP0:Tag({
Title=(Tn[8][13]),
Color=Color3.fromHex((Tn[8][14]))
})
if Tn[6](Tn[10][3])~=35957741 then error(0x3197) end
V1QP0:Tag({
Title=(Tn[8][15]),
Color=Color3.fromHex((Tn[8][16]))
})
V1QP0:Tag({
Title=(Tn[8][17])..os.date((Tn[8][18])),
Color=Color3.fromHex((Tn[8][19]))
})
if(((1650*2909+4)%13)==0x0)then end
local _a4E=game:GetService((Tn[8][20]))
if Tn[6](Tn[10][4])~=880829012 then error(0x5d78) end
local pS2pM=game:GetService((Tn[8][21]))
local VeByE=game:GetService((Tn[8][22]))
local cmS=game:GetService((Tn[8][23]))
local pQVV=game:GetService((Tn[8][24]))
if(((69*78+1)%76)==0x6)then end
local PEp=game:GetService((Tn[8][25]))
if Tn[6](Tn[10][5])~=701400707 then error(0x57b0) end
local _vBcBt=_a4E.LocalPlayer
if Tn[6](Tn[10][6])~=446551010 then error(0x4386) end
local _MsG=workspace.CurrentCamera
if Tn[6](Tn[10][1])~=3859305435 then error(0x371f) end
local jSpi,_hgc,_sNmM
if(((4040*2397+3)%50)==0x22)then end
function updateCharacter()
jSpi=_vBcBt.Character or _vBcBt.CharacterAdded:Wait()
_hgc=jSpi:WaitForChild((Tn[8][26]))
_sNmM=jSpi:WaitForChild((Tn[8][27]))
end
if(((3937*2813+1)%63)>=0x3f)then end
function setupCharacter()
if Tn[6](Tn[10][2])~=1569913205 then error(0x7daf) end
updateCharacter()
if _hgc then
_hgc.Died:Connect(function()
_vBcBt.CharacterAdded:Wait()
setupCharacter()
end)
end
end
_vBcBt.CharacterAdded:Connect(function()
setupCharacter()
end)
if(((365*2181+1)%38)>=0x26)then end
setupCharacter()
if(((3938*125+6)%76)==0x2)then end
local _S8yM=V1QP0:Tab({
Title=(Tn[8][28]),
Icon=(Tn[8][29]),
})
_S8yM:Toggle({
Title=(Tn[8][30]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_OKL)
game:GetService((Tn[8][31])).LocalPlayer.PlayerGui.Seed_Shop.Enabled=_OKL
end
})
local _nuby=((2<1))
_S8yM:Toggle({
Title=(Tn[8][32]),
Desc="",
Value=((0x0==0x1)),
Callback=function(k3N3)
_nuby=k3N3
if k3N3 then
task.spawn(function()
while _nuby and task.wait((0.3+0x1-0x1))do
for QNcSn,_wSX in ipairs(workspace.Farm:GetChildren())do
if _wSX.Name==(Tn[8][33])and _wSX:IsA((Tn[8][34]))then
local _wGC=_wSX:FindFirstChild((Tn[8][35]))
if _wGC then
local _nEr=_wGC:FindFirstChild((Tn[8][36]))
if _nEr then
local fxX=_nEr:FindFirstChild((Tn[8][37]))
if fxX and fxX:IsA((Tn[8][38]))and fxX.Value==tostring(_vBcBt.Name)then
local wnQg=_wGC:FindFirstChild((Tn[8][39]))
if wnQg then
local function _K1goN(kX08)
kX08.HoldDuration=((0+0x2f)-0x2f)
kX08.RequiresLineOfSight=((not(0x0==0x0)))
kX08.MaxActivationDistance=(0x27c-0x25e)
fireproximityprompt(kX08)
end
for _l4T5E,tx4X in ipairs(wnQg:GetDescendants())do
if tx4X:IsA((Tn[8][40]))then
local Kmq4c=tx4X.Parent
if Kmq4c:IsA((Tn[8][41]))or Kmq4c:IsA((Tn[8][42]))then
local CjVC=Kmq4c:IsA((Tn[8][43]))and(Kmq4c.PrimaryPart or Kmq4c:FindFirstChildWhichIsA((Tn[8][44]))).Position or Kmq4c.Position
if CjVC and(CjVC-_sNmM.Position).Magnitude<=(0x8*0x2+0xe)then
_K1goN(tx4X)
end
end
end
end
wnQg.DescendantAdded:Connect(function(sIR)
if sIR:IsA((Tn[8][45]))and _nuby then
local FsEdq=sIR.Parent
if FsEdq:IsA((Tn[8][46]))or FsEdq:IsA((Tn[8][47]))then
local YCux=FsEdq:IsA((Tn[8][48]))and(FsEdq.PrimaryPart or FsEdq:FindFirstChildWhichIsA((Tn[8][49]))).Position or FsEdq.Position
if YCux and(YCux-_sNmM.Position).Magnitude<=(0x258-0x23a)then
_K1goN(sIR)
end
end
end
end)
end
end
end
end
end
end
end
end)
end
end
})
local Qtk=((0x0==0x1))
if(((612*2093+6)%33)>=0x21)then end
_S8yM:Toggle({
Title=(Tn[8][50]),
Desc="",
Value=((2<1)),
Callback=function(_kb02D)
Qtk=_kb02D
if _kb02D then
task.spawn(function()
while Qtk and task.wait()do
if not Qtk then break end
local _m7Ag=workspace.NPCS:FindFirstChild((Tn[8][51]))
if _sNmM and _m7Ag and _m7Ag.PrimaryPart then
local UnOH=(_sNmM.Position-_m7Ag.PrimaryPart.Position).Magnitude
if UnOH<=(0x2bc-0x2a8)then
PEp.GameEvents.Sell_Inventory:FireServer(((not(0x1==0x0))))
end
end
end
end)
end
end
})
local _Su2T=((not(0x0==0x0)))
_S8yM:Toggle({
Title=(Tn[8][52]),
Desc="",
Value=((0x0==0x1)),
Callback=function(Av6)
_Su2T=Av6
if Av6 then
task.spawn(function()
while _Su2T and task.wait((0x78-0x73))do
if not _Su2T then break end
local YyEHr=_sNmM.CFrame
if YyEHr then
_sNmM.CFrame=workspace.NPCS[(Tn[8][53])].PrimaryPart.CFrame
task.wait((0.5+0x1-0x1))
_sNmM.CFrame=YyEHr
end
end
end)
end
end
})
