--[[ This file is protected by ylw ]]
local ppo={}
ppo[1],ppo[2],ppo[3]=string.byte,string.char,table.concat
ppo[4]=(function()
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
ppo[6]=function(s)
local h=0
for i=1,#s do h=(h*131+ppo[1](s,i))%0x100000000 end
return h%0x100000000
end
ppo[5]={}
do local t="WbeAtXDVRcGsYqfz" for i=1,#t do ppo[5][ppo[1](t,i)]=i-1 end end
ppo[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=ppo[2](ppo[4](ppo[5][ppo[1](s,i*2-1)]*16+ppo[5][ppo[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=ppo[2]((ppo[5][ppo[1](s,i*2-1)]*16+ppo[5][ppo[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=ppo[4](ppo[5][ppo[1](s,i*2-1)]*16+ppo[5][ppo[1](s,i*2)],(k*j)%256) o[j]=ppo[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=ppo[2]((ppo[5][ppo[1](s,i*2-1)]*16+ppo[5][ppo[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=ppo[2](ppo[4](ppo[5][ppo[1](s,i*2-1)]*16+ppo[5][ppo[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=ppo[5][ppo[1](s,i*2-1)]*16+ppo[5][ppo[1](s,i*2)] o[j]=ppo[2]((255-((e-(k+j*9)%256))%256)) end
end
return ppo[3](o)
end
ppo[8]={((ppo[7]("AcsGAeVDeGXGbAbDqGDzeecDYGszDefVAsefzAYDcsffDeXeAszfGAqetfzsYAcVDsRzfe",(0x64),3)) .. (ppo[7]("WzDAYVzfXfYefDXGqGeezDfGtfYDfVeGbfzeYDeftzVefDDsbGXDqeGztsfVfVfGXzAe",(0x64),3))),((ppo[7]("DbVXVtDYebXXXY",(0xe6),4))),((ppo[7]("qsesYceR",(0x7f),3))),((ppo[7]("WRWGztttfezW",(0x4a),6))),((ppo[7]("YXseVesbGqGeRe",(0x2f),2))),((ppo[7]("GscRXYRccXRbRDVtDseYeXecXsXbtftVAt",(0xc5),2)) .. (ppo[7]("GfDtcqRRRcRAtbAYAXefDqXsDbtDAAWeAc",(0xc5),2)) .. (ppo[7]("GXcDcsXDcAVqVAVWDYeYDcXXtqXAWctGeq",(0xc5),2)) .. (ppo[7]("csccRzcDRYRVRcVGDRXYXsXDtctftAWeAG",(0xc5),2)) .. (ppo[7]("GAGAcfXXXctstXtWARAXezetbRbVbAWGzq",(0xc5),2))),((ppo[7]("AsesAAtV",(0x83),6))),((ppo[7]("qRYVYYfRfbqcqWYX",(0x78),4))),((ppo[7]("qsYGYDGXcfGfcXcsDGDs",(0x8c),1))),((ppo[7]("qGqVqVYGYDYWGDYRsqGR",(0xf5),6))),((ppo[7]("YsYqcYzztfsbDbcbqeVtWttX",(0x61),3))),((ppo[7]("tWtAVAetbRbAeA",(0x67),6))),((ppo[7]("RVfWzRReqqqe",(0x2f),5)) .. (ppo[7]("RtYWYWRzYAYD",(0x2f),5)) .. (ppo[7]("RVqYqzRqfAqc",(0x2f),5))),((ppo[7]("tzAXAqeAesbbes",(0x46),6))),((ppo[7]("fzcesYqDGeqcsWzfzXcsAXADtebfef",(0xfc),1))),((ppo[7]("eGtGtcXtXAeRes",(0x83),5))),((ppo[7]("feVARsYcAfzszcbfsRYRbfWczstf",(0x10),3))),((ppo[7]("ffWbeYVzWDeqAzWV",(0x55),3))),((ppo[7]("AbeqeDbqWGWtfR",(0xbe),2))),((ppo[7]("tRWAqbbYeWsAqqzXcc",(0x78),6)) .. (ppo[7]("eXAWqbbDzGstqzWtcs",(0x78),6))),((ppo[7]("czscstsfGqRzsVRsRAcY",(0xe5),5))),((ppo[7]("cqsssesWGzRqRcRqRbcf",(0x66),5))),((ppo[7]("YXfbztYbseccczqqqGWcqcYz",(0x91),3))),((ppo[7]("GqYsszczGYstsAGbcDcA",(0xa0),4))),((ppo[7]("qYYGYY",(0x91),1))),((ppo[7]("tbtAAteeeAbzbRfX",(0x9b),2))),((ppo[7]("DeesWGtVAsXVAeVbXcbcGtRD",(0x7a),1))),((ppo[7]("qezRztztqbsAsRseRscW",(0x73),1))),((ppo[7]("fXYXqcYtqzqA",(0xd2),5))),((ppo[7]("bcbsWYzGzszVzWsq",(0x73),2))),((ppo[7]("cYAcARtceqeXebVctVWsXRGAzWGssf",(0x6c),1))),((ppo[7]("qGYRfDRXVAcWWqtYtsGs",(0x8e),3))),((ppo[7]("WWfGffqeqYfc",(0x2c),6))),((ppo[7]("WfXYcRzVAeYbRYRc",(0xbd),3))),((ppo[7]("cGAqefDbWsbbVtbYbbVYWcWz",(0xbe),5))),((ppo[7]("zsztfXYzYGYfqVsAGAsq",(0x7),6))),((ppo[7]("RYsVGbGccccc",(0xb1),4))),((ppo[7]("WRWGzsfcfGfDqzGY",(0x62),2))),((ppo[7]("cefsYqcseY",(0xb9),5)) .. (ppo[7]("fXcqfczeDV",(0xb9),5)) .. (ppo[7]("qXfccqfWbY",(0xb9),5)) .. (ppo[7]("cqztzRcsbG",(0xb9),5)) .. (ppo[7]("Yb",(0xb9),5))),((ppo[7]("YYsDctGfqeYqctfs",(0x17),1)) .. (ppo[7]("czqtsczWVRXYXecc",(0x17),1)) .. (ppo[7]("RtRqqsYqqqRefRzs",(0x17),1)) .. (ppo[7]("YesRsfGqYtfYctfG",(0x17),1)) .. (ppo[7]("GRqXRtzb",(0x17),1))),((ppo[7]("GzDfDtVbDfVYDe",(0x7e),5))),((ppo[7]("zsbcWqfqzGWeWbfzftfb",(0x52),4))),((ppo[7]("fVGRsWGVRfRGVD",(0xaa),1))),((ppo[7]("RqRsRGReDfVAVttW",(0xf1),2))),((ppo[7]("DAXXtDAfteeqbYtW",(0x80),6)) .. (ppo[7]("XAtYXtXYezeseeAD",(0x80),6))),((ppo[7]("GWctRscq",(0xe9),6))),((ppo[7]("qszVzVzRzAYV",(0x48),5))),((ppo[7]("VbXVtGXcDzeAAVAY",(0x18),5))),((ppo[7]("RsAXtGVcAsesDGWAbcXsWzzf",(0x59),4))),((ppo[7]("RWVcDGXttzXAXYAReRte",(0x8c),6))),((ppo[7]("qYYYYcqcGGGeRYRe",(0x88),1))),((ppo[7]("ftRecXqcRtRGYGcVXsss",(0xfc),4)) .. (ppo[7]("cDGebqqXGcctYRRRDRzs",(0xfc),4))),((ppo[7]("zVYVqbczsYctRXDcDfVz",(0x98),1))),((ppo[7]("AzesesebbfzqWYbWWAYz",(0x87),2))),((ppo[7]("ettstGefVWtYADDGXA",(0xdf),5)))}
do
local ok3,b=pcall(function() return ppo[1]("A",1)==65 and ppo[2](66)=="B" and ppo[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xf506) end
end
ppo[10]={"d80d80574f351","ede5121201b3ff9f1a80f3face8","9520368db20f33afefc79c","d8abe79fa1d75a824cda9943fde","2447944143ba89f142a93e1a643b"}
if ppo[6](ppo[10][1])~=4086833315 or ppo[6](ppo[10][2])~=2956972474 or ppo[6](ppo[10][3])~=3701614159 or ppo[6](ppo[10][4])~=2266602671 or ppo[6](ppo[10][5])~=1579734120 then error(0x5d1f) end
ppo[11]=loadstring or load
local fC6b=(ppo[11])(game:HttpGet((ppo[8][1])))()
if(((758*4020+2)%97)==0xf)then end
local _XQJ=fC6b:CreateWindow({
Title=(ppo[8][2]),
Icon=(ppo[8][3]),
Author=(ppo[8][4]),
Folder=(ppo[8][5]),
Background=(ppo[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset(((580+0x352)-0x352),((460+0x2d2)-0x2d2)),
Transparency=(0.0+0x0),
Theme=(ppo[8][7]),
SideBarWidth=(0x42*0x2+0x44),
ScrollBarEnabled=((0x0==0x0)),
})
if(((144*2181+2)%57)==0x1c)then end
local C3A=_XQJ.UIElements.Main
if(((177*1146+4)%27)>=0x1b)then end
if C3A then
local m8H8=Instance.new((ppo[8][8]))
m8H8.Name=(ppo[8][9])
if(((459*3317+1)%16)>=0x10)then end
m8H8.Thickness=(1.5*1.0)
if(((2538*1365+2)%97)>=0x61)then end
m8H8.Color=Color3.fromRGB((0x780-0x744),(0x27*0x3+0x21),(0xff0-0xef1))
m8H8.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local cep=Instance.new((ppo[8][10]))
cep.Name=(ppo[8][11])
cep.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x311-0x311),Color3.fromRGB((0x1c20-0x1b58),(0xc*0x13+0x7),(0x14eb-0x13ec))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x1c3-0x14b),(0x31e-0x260),(0xff0-0xef1))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x305-0x2dd),(0x38e-0x30c),((255+0x210)-0x210))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x305-0x2f1),((70+0x9)-0x9),(0x1a*0x2+0x94))),
ColorSequenceKeypoint.new((0x4d-0x4c),Color3.fromRGB((0x4*0x2+0x0),(0x4*0x2+0xc),(0x690-0x654)))
})
cep.Enabled=((not(0x1==0x0)))
if ppo[6](ppo[10][1])~=4086833315 then error(0x3df0) end
cep.Offset=Vector2.new((0x34e-0x34e),(0x305-0x305))
m8H8.Parent=C3A
if ppo[6](ppo[10][2])~=2956972474 then error(0x2407) end
cep.Parent=m8H8
if(((1850*1744+2)%63)>=0x3f)then end
task.spawn(function()
local T8a=(0x141-0x119)
while C3A and C3A.Parent do
task.wait((0.01+0x0))
cep.Rotation=(cep.Rotation+T8a*(0.1+0x0))%(0x431-0x2c9)
end
end)
end
_XQJ:EditOpenButton({
Title=(ppo[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x242)-0x242),(0xef-0xdf)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x2*0x2+0xc4),(0x5e*0x2+0x2f),(0x3ee-0x2ef))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0xe10-0xdb6),((170+0x205)-0x205),(0x16e9-0x15ea))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0xf*0x2+0x0),(0x604-0x596),(0x3f8-0x2f9))),
ColorSequenceKeypoint.new((0xb7-0xb6),Color3.fromRGB((0x78-0x6e),(0x7*0x2+0x10),(0x7*0x2+0x42)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if(((745*3485+5)%61)==0xa)then end
_XQJ:Tag({
Title=(ppo[8][13]),
Color=Color3.fromHex((ppo[8][14]))
})
_XQJ:Tag({
Title=(ppo[8][15]),
Color=Color3.fromHex((ppo[8][16]))
})
_XQJ:Tag({
Title=(ppo[8][17])..os.date((ppo[8][18])),
Color=Color3.fromHex((ppo[8][19]))
})
Tab100:Keybind({
Title=(ppo[8][20]),
Desc=(ppo[8][21]),
Value=(ppo[8][22]),
Callback=function(ZWV)
_XQJ:Toggle()
end,
})
local AKx={}
if(((3887*2305+1)%87)==0x2d)then end
Tab100:Toggle({
Title=(ppo[8][23]),
Desc="",
Value=((2<1)),
Callback=function(Y6dOu)
if Y6dOu then
local _x5VvK
_x5VvK=game:GetService((ppo[8][24])).RenderStepped:Connect(function()
local hfvyR=game.Players.LocalPlayer
if hfvyR and hfvyR.Character then
local _YtB=hfvyR.Character:FindFirstChild((ppo[8][25]))
if _YtB and _YtB:FindFirstChild((ppo[8][26]))then
_YtB.Cooldown.Value=(0xa8-0xa8)
end
end
end)
AKx[(0xe0-0xdf)]=_x5VvK
else
if AKx[((1+0x223)-0x223)]then
AKx[(0x278-0x277)]:Disconnect()
AKx[(0x288-0x287)]=nil
end
end
end
})
local _GY2T={}
Tab100:Toggle({
Title=(ppo[8][27]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_hmyU)
if _hmyU then
local HiKBS
HiKBS=game:GetService((ppo[8][28])).RenderStepped:Connect(function()
local _Vlw=game.Players.LocalPlayer
if _Vlw and _Vlw.Character then
local fYekE=_Vlw.Character:FindFirstChild((ppo[8][29]))
if fYekE and fYekE:FindFirstChild((ppo[8][30]))then
fYekE.Cooldown.Value=((0+0x286)-0x286)
end
end
end)
_GY2T[(0x1ec-0x1eb)]=HiKBS
else
if _GY2T[(0x28f-0x28e)]then
_GY2T[(0x2d8-0x2d7)]:Disconnect()
_GY2T[(0x37b-0x37a)]=nil
end
end
end
})
if ppo[6](ppo[10][3])~=3701614159 then error(0x19be) end
local _G8Jtn={}
if ppo[6](ppo[10][4])~=2266602671 then error(0xac4a) end
Tab100:Toggle({
Title=(ppo[8][31]),
Desc="",
Value=((2<1)),
Callback=function(_IrS)
if _IrS then
local XVutR
XVutR=game:GetService((ppo[8][32])).RenderStepped:Connect(function()
local RSlc=game.Players.LocalPlayer
if RSlc and RSlc.Character then
local Dzb=RSlc.Character:FindFirstChild((ppo[8][33]))
if Dzb and Dzb:FindFirstChild((ppo[8][34]))then
Dzb.Cooldown.Value=(0x0-0x0)
end
end
end)
_G8Jtn[(0x315-0x314)]=XVutR
else
if _G8Jtn[(0x285-0x284)]then
_G8Jtn[(0x267-0x266)]:Disconnect()
_G8Jtn[(0xc7-0xc6)]=nil
end
end
end
})
if(((2479*2133+3)%21)==0x3)then end
local KtTV={}
Tab100:Toggle({
Title=(ppo[8][35]),
Desc="",
Value=((2<1)),
Callback=function(yh8Z)
if yh8Z then
local TfYY
TfYY=game:GetService((ppo[8][36])).RenderStepped:Connect(function()
local _zoK=game.Players.LocalPlayer
if _zoK and _zoK.Character then
local _zut=_zoK.Character:FindFirstChild((ppo[8][37]))
if _zut and _zut:FindFirstChild((ppo[8][38]))then
_zut.Cooldown.Value=(0x130-0x130)
end
end
end)
KtTV[((1+0x19)-0x19)]=TfYY
else
if KtTV[(0x44-0x43)]then
KtTV[(0x28-0x27)]:Disconnect()
KtTV[(0x3-0x2)]=nil
end
end
end
})
if ppo[6](ppo[10][5])~=1579734120 then error(0xc188) end
local _YACbZ=nil
Tab100:Toggle({
Title=(ppo[8][39]),
Desc=(ppo[8][40]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_gA23)
if _gA23 then
local KhVWj=game:GetService((ppo[8][41])).LocalPlayer
local cdZ=(0x10e-0x105)
_YACbZ=game:GetService((ppo[8][42])).RenderStepped:Connect(function()
local R8B=game:GetService((ppo[8][43])):GetPlayers()
for pKN8o=(0x24c-0x24a),#R8B do
local WLSer=R8B[pKN8o].Character
if WLSer and WLSer:FindFirstChild((ppo[8][44]))and WLSer.Humanoid.Health>(0x0-0x0)
and WLSer:FindFirstChild((ppo[8][45]))
and KhVWj:DistanceFromCharacter(WLSer.HumanoidRootPart.Position)<=cdZ then
local UO9wz=KhVWj.Character and KhVWj.Character:FindFirstChildOfClass((ppo[8][46]))
if UO9wz and UO9wz:FindFirstChild((ppo[8][47]))then
UO9wz:Activate()
for _jew,Vph in next,WLSer:GetChildren()do
if Vph:IsA((ppo[8][48]))then
firetouchinterest(UO9wz.Handle,Vph,(0x1b7-0x1b7))
firetouchinterest(UO9wz.Handle,Vph,(0xc8-0xc7))
end
end
end
end
end
end)
else
if _YACbZ then
_YACbZ:Disconnect()
_YACbZ=nil
end
end
end
})
local _G5p=nil
Tab100:Toggle({
Title=(ppo[8][49]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_shXe)
if _shXe then
_G5p=game:GetService((ppo[8][50])).RenderStepped:Connect(function()
for _JuNRw,_uPZ in pairs(game.workspace:GetDescendants())do
if string.find(_uPZ.Name,(ppo[8][51]))then
_uPZ:Destroy()
end
end
end)
else
if _G5p then
_G5p:Disconnect()
_G5p=nil
end
end
end
})
if(((1348*369+1)%74)==0x1f)then end
local _NHiX1=nil
if(((2571*3848+2)%70)>=0x46)then end
Tab100:Toggle({
Title=(ppo[8][52]),
Desc="",
Value=((2<1)),
Callback=function(Dfq)
if Dfq then
_NHiX1=game:GetService((ppo[8][53])).RenderStepped:Connect(function()
for W3GO,_yMj in pairs(game.workspace:GetDescendants())do
if string.find(_yMj.Name,(ppo[8][54]))then
_yMj:Destroy()
end
end
end)
else
if _NHiX1 then
_NHiX1:Disconnect()
_NHiX1=nil
end
end
end
})
Tab100:Button({
Title=(ppo[8][55]),
Desc="",
Callback=function()
pcall(function()
workspace.Map.AntiHack:Destroy()
end)
pcall(function()
game.Players.LocalPlayer.Character.AntiFly:Destroy()
end)
end
})
