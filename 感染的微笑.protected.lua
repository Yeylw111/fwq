--[[ This file is protected by ylw ]]
local RR={}
RR[1],RR[2],RR[3]=string.byte,string.char,table.concat
RR[4]=(function()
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
RR[6]=function(s)
local h=0
for i=1,#s do h=(h*131+RR[1](s,i))%0x100000000 end
return h%0x100000000
end
RR[5]={}
do local t="AeWfVczDqsRbYXGt" for i=1,#t do RR[5][RR[1](t,i)]=i-1 end end
RR[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=RR[2](RR[4](RR[5][RR[1](s,i*2-1)]*16+RR[5][RR[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=RR[2]((RR[5][RR[1](s,i*2-1)]*16+RR[5][RR[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=RR[4](RR[5][RR[1](s,i*2-1)]*16+RR[5][RR[1](s,i*2)],(k*j)%256) o[j]=RR[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=RR[2]((RR[5][RR[1](s,i*2-1)]*16+RR[5][RR[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=RR[2](RR[4](RR[5][RR[1](s,i*2-1)]*16+RR[5][RR[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=RR[5][RR[1](s,i*2-1)]*16+RR[5][RR[1](s,i*2)] o[j]=RR[2]((255-((e-(k+j*9)%256))%256)) end
end
return RR[3](o)
end
RR[8]={((RR[7]("ezeXeqAtAXYtbtbRtqGWtfRcXsXzXYYbXfbb",(0x4d),4)) .. (RR[7]("WfeYAseetXAVtGttGbGttARcXcXYXcsWbDbG",(0x4d),4)) .. (RR[7]("WDecebXAYbYzbtbqbctfGeXXGcsYXAYqbtbX",(0x4d),4)) .. (RR[7]("WeXqeeAAAfAfbttqGDGRGRRcGzGcXY",(0x4d),4))),((RR[7]("bXsbzWDGAczbcR",(0xe4),1))),((RR[7]("VRfeWAfR",(0x9e),5))),((RR[7]("YRYYGWbzbAsG",(0x9b),1))),((RR[7]("qzsRssseVzDRqe",(0xc1),4))),((RR[7]("fzfWGfffVftDDzDDVzXcqWDzWzfzXWVzYDVzbDbzWzDWVWVfWDVDfDGDcz",(0xd0),3)) .. (RR[7]("YzbzGztzYzDWczDzAzszqWsDszezzzGzzWtDszDzDDDWYDtzfDbWqzbzVz",(0xd0),3)) .. (RR[7]("qzYzcDzWWfYfWfefffWfVfcfffAfAfbfGfXcezszVzWztzfDqzGzWc",(0xd0),3))),((RR[7]("RWsWDWzz",(0xd9),1))),((RR[7]("tqtsGAYWYbXfXVRD",(0x55),5))),((RR[7]("YcGztqtcYAGWGbtftVYD",(0xc2),5))),((RR[7]("DzzscsczVRVAVReqefeq",(0xbc),2))),((RR[7]("VDfRWRWDebeeebGsAAAstsYq",(0x7f),2))),((RR[7]("ccDsDzVVAcDeVG",(0xb),5))),((RR[7]("bfDWbWYVcs",(0x37),6)) .. (RR[7]("DGbfRXzfsX",(0x37),6)) .. (RR[7]("RbRWzbsWse",(0x37),6)) .. (RR[7]("RqbRcq",(0x37),6))),((RR[7]("eDfcetWbecWeAb",(0x7),4))),((RR[7]("AcDVzWGYqqbDXzRVYtbXXbXYsqWAAq",(0xd6),1))),((RR[7]("tcGYYXYVbbbWYY",(0xe7),6))),((RR[7]("XqbcfWVzGbecWbXfWfeGbsAWYtsG",(0x7b),6))),((RR[7]("WAczVctYfbWRtcWA",(0x3d),6))),((RR[7]("bXsfqtqzsDsRRG",(0x91),1))),((RR[7]("qfVsWezX",(0x7f),2)) .. (RR[7]("cDDseGAR",(0x7f),2)) .. (RR[7]("VGesDWAz",(0x7f),2)) .. (RR[7]("qAWbfDzX",(0x7f),2)) .. (RR[7]("fAec",(0x7f),2))),((RR[7]("seVeGGVtWtWYfRDbYqqR",(0xaf),3))),((RR[7]("sXqqqVDYzADRzDctcRfY",(0xe3),2))),((RR[7]("fRcXVGAezbDeeDcDDRetcAsA",(0x6e),5))),((RR[7]("qAseGGWGfXbXqszbAsAR",(0x2f),3))),((RR[7]("qtbbsf",(0xc0),1))),((RR[7]("bDbsRRsqssscqGcb",(0x11),2))),((RR[7]("qszfWWVqzWAcVVcRGqeXAAXe",(0xae),6))),((RR[7]("AYAfAWAqtXGsXAGVGVbR",(0x61),2))),((RR[7]("stqtDGDcDesc",(0xcf),6))),((RR[7]("WzDtRzXGWzXGqzqY",(0xb8),3))),((RR[7]("WszzVXeRqAsWtYqRsWRVGXtAqXtYef",(0xbf),1))),((RR[7]("qXRbstDtqYsVsfqeDzDf",(0xc0),4))),((RR[7]("RqWtYWsqtYVe",(0xf5),3))),((RR[7]("cWVAftVefAWVebfG",(0x79),6))),((RR[7]("fzAbtWWbbXXDeqbzRtARbfYs",(0xaa),4))),((RR[7]("DWcqcVeVfeefeqeWGbtA",(0x13),1))),((RR[7]("VXzGVqcqWAfq",(0x2),1))),((RR[7]("GbGXXGYYYXYsYWqt",(0x45),2))),((RR[7]("qqtzsczXXV",(0xaa),3)) .. (RR[7]("fYzAXDARRf",(0xaa),3)) .. (RR[7]("qbVesAVXRA",(0xaa),3)) .. (RR[7]("GbtzYzsYWV",(0xaa),3)) .. (RR[7]("Ge",(0xaa),3))),((RR[7]("DzqsfRtDXcGcVezYAcWzVVGseGffYtAeebbe",(0x91),6)) .. (RR[7]("DqztfYqbDsetDfcDAVzeVtGsVWWfYXWzeYbV",(0x91),6))),((RR[7]("ctfDGGtDeGDzcX",(0x58),3))),((RR[7]("bGbcbVbRRtsbqWszszzY",(0x13),2))),((RR[7]("tsRbeYstXAVWVD",(0x42),3))),((RR[7]("zWqRDXzYDVDAzccb",(0xe1),4))),((RR[7]("zzVGWcfV",(0x21),1)) .. (RR[7]("VAcVWefe",(0x21),1)) .. (RR[7]("DYcVWDWe",(0x21),1)) .. (RR[7]("DGcRfRWe",(0x21),1))),((RR[7]("YbYXYRYV",(0x4e),5))),((RR[7]("qfbsqbszsfzs",(0xbe),1))),((RR[7]("cDcAcqzAVWWbfVVR",(0x84),6))),((RR[7]("qWtzYfsWXRXqsbAVeYzAezet",(0xb4),5))),((RR[7]("WfVefcecWWWRWseDAYAs",(0x2a),4))),((RR[7]("sXqtqqsGzbzeVXcX",(0xc7),1))),((RR[7]("sDfcVqqYfDfXDX",(0x49),4)) .. (RR[7]("zXfesefRVzYeDs",(0x49),4)) .. (RR[7]("DAcbqtVtWtYW",(0x49),4))),((RR[7]("effbfcfbeAtAtstcYRXf",(0x34),1))),((RR[7]("tWXqYXXcGYRtRYRVRGbY",(0x58),5))),((RR[7]("bqGtGGqWXVtAqRYGtt",(0x2d),5)))}
do
local ok3,b=pcall(function() return RR[1]("A",1)==65 and RR[2](66)=="B" and RR[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x6b9b) end
end
RR[10]={"cdafe43e650d7","daf31c7cd0e33097de53","e0d7c21ff253687fcac77ab87c","044cdc47060796c386cdc3ac16f0"}
if RR[6](RR[10][1])~=2119545173 or RR[6](RR[10][2])~=2793923796 or RR[6](RR[10][3])~=3185260735 or RR[6](RR[10][4])~=3887686911 then error(0x4ff0) end
RR[11]=loadstring or load
local dW5=(RR[11])(game:HttpGet((RR[8][1])))()
if RR[6](RR[10][1])~=2119545173 then error(0x19ea) end
local npfh7=dW5:CreateWindow({
Title=(RR[8][2]),
Icon=(RR[8][3]),
Author=(RR[8][4]),
Folder=(RR[8][5]),
Background=(RR[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x1b*0x15+0xd),(0xbb*0x2+0x56)),
Transparency=(0.0+0x1-0x1),
Theme=(RR[8][7]),
SideBarWidth=(0x14*0xa+0x0),
ScrollBarEnabled=((0x0==0x0)),
})
local MXsA=npfh7.UIElements.Main
if MXsA then
local _UYj=Instance.new((RR[8][8]))
_UYj.Name=(RR[8][9])
_UYj.Thickness=(1.5*1.0)
if(((2815*2685+6)%52)==0xd)then end
_UYj.Color=Color3.fromRGB((0x9*0x2+0x2a),(0xb22-0xa8c),((255+0x11a)-0x11a))
if RR[6](RR[10][2])~=2793923796 then error(0x54fe) end
_UYj.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if RR[6](RR[10][3])~=3185260735 then error(0x6fae) end
local _zlUx=Instance.new((RR[8][10]))
_zlUx.Name=(RR[8][11])
_zlUx.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x5f)-0x5f),Color3.fromRGB((0x15*0x2+0x9e),(0x21*0x7+0x4),((255+0x2fd)-0x2fd))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x20*0x3+0x18),(0xb22-0xa64),(0x1da-0xdb))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x2b9-0x291),(0x25b-0x1d9),(0x10ef-0xff0))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x10*0x1+0x4),(0x12*0x3+0x10),(0x1518-0x1450))),
ColorSequenceKeypoint.new((0xc2-0xc1),Color3.fromRGB((0x3*0x2+0x2),(0x4*0x2+0xc),(0x3fc-0x3c0)))
})
_zlUx.Enabled=((1<2))
_zlUx.Offset=Vector2.new((0x0-0x0),(0x30f-0x30f))
if RR[6](RR[10][4])~=3887686911 then error(0xb916) end
_UYj.Parent=MXsA
_zlUx.Parent=_UYj
task.spawn(function()
local zWg=(0x32e-0x306)
while MXsA and MXsA.Parent do
task.wait((0.01+0x0))
_zlUx.Rotation=(_zlUx.Rotation+zWg*(0.1+0x0))%(0x3840-0x36d8)
end
end)
end
npfh7:EditOpenButton({
Title=(RR[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x1fc)-0x1fc),(0x3*0x2+0xa)),
StrokeThickness=(0x1bc-0x1ba),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2f3-0x2f3),Color3.fromRGB((0x247-0x17f),(0x378-0x28d),(0x4*0x2+0xf7))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x9*0x2+0x48),(0x1a*0x6+0xe),(0x3e2-0x2e3))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x96-0x78),(0x23*0x3+0x5),((255+0x210)-0x210))),
ColorSequenceKeypoint.new((0x162-0x161),Color3.fromRGB(((10+0x2ee)-0x2ee),(0x2fb-0x2dd),(0x550-0x500)))
}),
Draggable=((not(0x1==0x0))),
})
if(((2706*3099+2)%65)==0xf)then end
npfh7:Tag({
Title=(RR[8][13]),
Color=Color3.fromHex((RR[8][14]))
})
npfh7:Tag({
Title=(RR[8][15]),
Color=Color3.fromHex((RR[8][16]))
})
npfh7:Tag({
Title=(RR[8][17])..os.date((RR[8][18])),
Color=Color3.fromHex((RR[8][19]))
})
if(((712*1536+1)%16)==0xd)then end
Tab100:Keybind({
Title=(RR[8][20]),
Desc=(RR[8][21]),
Value=(RR[8][22]),
Callback=function(Kft)
npfh7:Toggle()
end,
})
local Ze7u={}
Tab100:Toggle({
Title=(RR[8][23]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(cRO2Q)
if cRO2Q then
local RNkJ
RNkJ=game:GetService((RR[8][24])).RenderStepped:Connect(function()
local nvs=game.Players.LocalPlayer
if nvs and nvs.Character then
local i442=nvs.Character:FindFirstChild((RR[8][25]))
if i442 and i442:FindFirstChild((RR[8][26]))then
i442.Cooldown.Value=(0x10d-0x10d)
end
end
end)
Ze7u[(0x112-0x111)]=RNkJ
else
if Ze7u[(0x14-0x13)]then
Ze7u[(0x30b-0x30a)]:Disconnect()
Ze7u[(0x5-0x4)]=nil
end
end
end
})
local _RF9r={}
Tab100:Toggle({
Title=(RR[8][27]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(AdpV)
if AdpV then
local _XzPn
_XzPn=game:GetService((RR[8][28])).RenderStepped:Connect(function()
local dKr=game.Players.LocalPlayer
if dKr and dKr.Character then
local _b2a=dKr.Character:FindFirstChild((RR[8][29]))
if _b2a and _b2a:FindFirstChild((RR[8][30]))then
_b2a.Cooldown.Value=(0x0-0x0)
end
end
end)
_RF9r[(0x1a3-0x1a2)]=_XzPn
else
if _RF9r[(0x22-0x21)]then
_RF9r[(0x24-0x23)]:Disconnect()
_RF9r[(0x12d-0x12c)]=nil
end
end
end
})
local RZN={}
Tab100:Toggle({
Title=(RR[8][31]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_rRJ)
if _rRJ then
local bqoyL
bqoyL=game:GetService((RR[8][32])).RenderStepped:Connect(function()
local _I3I33=game.Players.LocalPlayer
if _I3I33 and _I3I33.Character then
local _tqt=_I3I33.Character:FindFirstChild((RR[8][33]))
if _tqt and _tqt:FindFirstChild((RR[8][34]))then
_tqt.Cooldown.Value=(0xa5-0xa5)
end
end
end)
RZN[(0x5-0x4)]=bqoyL
else
if RZN[(0x27-0x26)]then
RZN[((1+0x157)-0x157)]:Disconnect()
RZN[(0xf0-0xef)]=nil
end
end
end
})
local fxjVm={}
Tab100:Toggle({
Title=(RR[8][35]),
Desc="",
Value=((0x0==0x1)),
Callback=function(SQU3K)
if SQU3K then
local PwqKk
PwqKk=game:GetService((RR[8][36])).RenderStepped:Connect(function()
local _jwiiR=game.Players.LocalPlayer
if _jwiiR and _jwiiR.Character then
local BKUk=_jwiiR.Character:FindFirstChild((RR[8][37]))
if BKUk and BKUk:FindFirstChild((RR[8][38]))then
BKUk.Cooldown.Value=((0+0x209)-0x209)
end
end
end)
fxjVm[(0x33e-0x33d)]=PwqKk
else
if fxjVm[(0xb-0xa)]then
fxjVm[(0x18-0x17)]:Disconnect()
fxjVm[(0x7-0x6)]=nil
end
end
end
})
if RR[6](RR[10][1])~=2119545173 then error(0xb3dd) end
local rIZ=nil
Tab100:Toggle({
Title=(RR[8][39]),
Desc=(RR[8][40]),
Value=((not(0x0==0x0))),
Callback=function(PAa)
if PAa then
local xP4=game:GetService((RR[8][41])).LocalPlayer
local _FaD=(0x3*0x2+0x3)
rIZ=game:GetService((RR[8][42])).RenderStepped:Connect(function()
local DFGHx=game:GetService((RR[8][43])):GetPlayers()
for _KB8y=((2+0x28b)-0x28b),#DFGHx do
local JP4p=DFGHx[_KB8y].Character
if JP4p and JP4p:FindFirstChild((RR[8][44]))and JP4p.Humanoid.Health>(0x0-0x0)
and JP4p:FindFirstChild((RR[8][45]))
and xP4:DistanceFromCharacter(JP4p.HumanoidRootPart.Position)<=_FaD then
local c3R=xP4.Character and xP4.Character:FindFirstChildOfClass((RR[8][46]))
if c3R and c3R:FindFirstChild((RR[8][47]))then
c3R:Activate()
for va8,_O0762 in next,JP4p:GetChildren()do
if _O0762:IsA((RR[8][48]))then
firetouchinterest(c3R.Handle,_O0762,(0x300-0x300))
firetouchinterest(c3R.Handle,_O0762,(0xe-0xd))
end
end
end
end
end
end)
else
if rIZ then
rIZ:Disconnect()
rIZ=nil
end
end
end
})
local Gvr=nil
Tab100:Toggle({
Title=(RR[8][49]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_SSPJ)
if _SSPJ then
Gvr=game:GetService((RR[8][50])).RenderStepped:Connect(function()
for _C9C,NWw2u in pairs(game.workspace:GetDescendants())do
if string.find(NWw2u.Name,(RR[8][51]))then
NWw2u:Destroy()
end
end
end)
else
if Gvr then
Gvr:Disconnect()
Gvr=nil
end
end
end
})
if RR[6](RR[10][2])~=2793923796 then error(0x6f0b) end
local _lnkZ8=nil
Tab100:Toggle({
Title=(RR[8][52]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(EOh)
if EOh then
_lnkZ8=game:GetService((RR[8][53])).RenderStepped:Connect(function()
for smA,_a7H1 in pairs(game.workspace:GetDescendants())do
if string.find(_a7H1.Name,(RR[8][54]))then
_a7H1:Destroy()
end
end
end)
else
if _lnkZ8 then
_lnkZ8:Disconnect()
_lnkZ8=nil
end
end
end
})
if RR[6](RR[10][3])~=3185260735 then error(0x22ea) end
Tab100:Button({
Title=(RR[8][55]),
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
