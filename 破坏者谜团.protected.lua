--[[ This file is protected by ylw ]]
local Dq={}
Dq[1],Dq[2],Dq[3]=string.byte,string.char,table.concat
Dq[4]=(function()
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
Dq[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Dq[1](s,i))%0x100000000 end
return h%0x100000000
end
Dq[5]={}
do local t="zYWbtVeAsDXfcqGR" for i=1,#t do Dq[5][Dq[1](t,i)]=i-1 end end
Dq[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Dq[2](Dq[4](Dq[5][Dq[1](s,i*2-1)]*16+Dq[5][Dq[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Dq[2]((Dq[5][Dq[1](s,i*2-1)]*16+Dq[5][Dq[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Dq[4](Dq[5][Dq[1](s,i*2-1)]*16+Dq[5][Dq[1](s,i*2)],(k*j)%256) o[j]=Dq[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Dq[2]((Dq[5][Dq[1](s,i*2-1)]*16+Dq[5][Dq[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Dq[2](Dq[4](Dq[5][Dq[1](s,i*2-1)]*16+Dq[5][Dq[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Dq[5][Dq[1](s,i*2-1)]*16+Dq[5][Dq[1](s,i*2)] o[j]=Dq[2]((255-((e-(k+j*9)%256))%256)) end
end
return Dq[3](o)
end
Dq[8]={((Dq[7]("sVscsAAGAcbGWGWDeAVYeWYttstV",(0xde),4)) .. (Dq[7]("DYszssAzAGAAetecVsVRVDVXtetX",(0xde),4)) .. (Dq[7]("DYteAeAqAebbVsVReGVceWYAYWzq",(0xde),4)) .. (Dq[7]("tctVtWszeGeXAWWDVqVVtctXVtzf",(0xde),4)) .. (Dq[7]("sXADAcAcbsAYezebebYGVRVGVV",(0xde),4))),((Dq[7]("YezWYqGAXGcWcq",(0x4d),1))),((Dq[7]("RWRDGsGW",(0xc2),5))),((Dq[7]("zqzfVVzYYAzD",(0xb6),5))),((Dq[7]("qRcVctqcGAsqst",(0x86),1))),((Dq[7]("cqcecffcXXqcqcWReXAbVbVcbtWcAVzfYXGRXzcVcccRXRXAGcqfceWfAfAAtXVAeXWzbGYfVeRtReceqGDVXR",(0x98),1)) .. (Dq[7]("czqbqffRResfDWeDebbVtGVDWzWDbGbAYYGqRsRWcVqDXWftsWqfczbqWAWGYGzYAqeeeXVRtffRfqqzcbqq",(0x98),1))),((Dq[7]("DeDeAGVX",(0xf),2))),((Dq[7]("YYYzzqzDztqccfqz",(0x74),2))),((Dq[7]("GzqYctfsXqcVXXDYDYfW",(0xec),6))),((Dq[7]("WqYcYVbfWVWbWbYXYGYR",(0x23),4))),((Dq[7]("DffzXXsAXWDXsXsXDsDYDDsG",(0xeb),5))),((Dq[7]("tbVAVetGzbbAbG",(0x4),4))),((Dq[7]("RzsDDRGbXeDbqYsfsD",(0xf1),4)) .. (Dq[7]("GRfbfeGYXGXDqbAVsf",(0xf1),4))),((Dq[7]("WctXbttzWXbeWz",(0xf2),4))),((Dq[7]("stceqqsDRWRqDqRsRGDebYYseWYYWR",(0xb0),5))),((Dq[7]("cbfXDfDWsDszDX",(0xb5),6))),((Dq[7]("RYcGtfVRztWGttGcbcbAqWYfGsfA",(0x94),6))),((Dq[7]("zWbsWAqGYqzcqAzW",(0x1f),6))),((Dq[7]("seAXAYeXeqebeR",(0x8a),6))),((Dq[7]("AcbGYVtYbXWVtVbzbeVGzDWzVXVDeA",(0x4c),5))),((Dq[7]("tXWqbs",(0x95),6))),((Dq[7]("RqDzfXqWAe",(0x55),6)) .. (Dq[7]("DcRsfbsYcc",(0x55),6)) .. (Dq[7]("GXcGssfbqs",(0x55),6)) .. (Dq[7]("ccqAAs",(0x55),6))),((Dq[7]("btYXGAGVGGRtqcXsXsXR",(0x59),1))),((Dq[7]("eAfeYefeqVqAcesebeAV",(0x50),3))),((Dq[7]("zfWcsGqzDWqe",(0xb2),3))),((Dq[7]("XWXeDGsqsYDRfGsVADAG",(0xbb),6))),((Dq[7]("sesfVeecAbVfeWtGVYtXtzYW",(0xc9),2))),((Dq[7]("ecRAezGXGtXGcsWWAG",(0x5a),3))),((Dq[7]("tXtstWbXteYVzsYWYX",(0x66),6))),((Dq[7]("RzzGztRcRe",(0x56),4))),((Dq[7]("AGVeVWVsWt",(0x19),5))),((Dq[7]("GAqARc",(0x3b),6))),((Dq[7]("YWzWWA",(0x66),6))),((Dq[7]("AzDWDzsfAcstAYAqeX",(0xcd),4))),((Dq[7]("RXbtWGYAeRWDczzfGWqqstWq",(0x9),3))),((Dq[7]("XDDRDbsVDR",(0xe2),6))),((Dq[7]("VAAVefebVq",(0xef),4))),((Dq[7]("cYtqAD",(0xd),3))),((Dq[7]("Yfzfbz",(0x6f),6))),((Dq[7]("DfzAbRteYGzfWbVAefYDVDsq",(0x6f),1))),((Dq[7]("bYtfVVGDDsXVcGftcGXeRcGG",(0xcc),1))),((Dq[7]("GsfesVRsszsfRYDVXqcqDDXY",(0x82),5))),((Dq[7]("AzWWzzeYRRRcVVGARYtVRRqD",(0x71),4))),((Dq[7]("tGAXXeeWbWsXbqtGAtzGbfeA",(0x71),2))),((Dq[7]("sffctGsGDXbeVbAtYAVYtYRq",(0xdd),6))),((Dq[7]("tWVcVGVRVYWt",(0x17),5))),((Dq[7]("DzqVGfDfbqbqeRzezGAVzsWW",(0xb9),5))),((Dq[7]("AXAYAbesVqtctRbDbRbe",(0x8d),6))),((Dq[7]("RtXtXtDzDzDzesAq",(0xb0),1))),((Dq[7]("YWWcWsWVbDYAWebs",(0x9f),5))),((Dq[7]("cWGzGARfRcRRcGcVqYqzccqG",(0x44),5))),((Dq[7]("sfccYecVtsqXDzVtYGYceYbW",(0x5c),3))),((Dq[7]("ztYYzsGcGR",(0x3a),5))),((Dq[7]("XVsDbeDbsYYfbqtWzzVqbAGV",(0xc3),6))),((Dq[7]("tXAXAYtsVsWc",(0xf5),1)) .. (Dq[7]("efeftGteVDbA",(0xf5),1)) .. (Dq[7]("VWeGeGVq",(0xf5),1))),((Dq[7]("WbtfbGWq",(0x20),4)) .. (Dq[7]("tDtVbXbz",(0x20),4)) .. (Dq[7]("WqtVtztz",(0x20),4)) .. (Dq[7]("WfbAtbtz",(0x20),4)))}
do
local ok3,b=pcall(function() return Dq[1]("A",1)==65 and Dq[2](66)=="B" and Dq[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x6312) end
end
Dq[10]={"acb7dc4f4f59","3fdae1175666b7fd9af7b1d6","dc4d8e128ba4359","7d4434c79126eaa3f","cf15a72a41d4d2182fa74","6ac2c1a8d33a57211"}
if Dq[6](Dq[10][1])~=173020854 or Dq[6](Dq[10][2])~=1751286916 or Dq[6](Dq[10][3])~=4113098025 or Dq[6](Dq[10][4])~=1823218946 or Dq[6](Dq[10][5])~=1430175248 or Dq[6](Dq[10][6])~=3146840108 then error(0x4bdc) end
Dq[11]=loadstring or load
local _dSd5a=(Dq[11])(game:HttpGet((Dq[8][1])))()
if(((1435*984+2)%70)==0xe)then end
local _i6L0G=_dSd5a:CreateWindow({
Title=(Dq[8][2]),
Icon=(Dq[8][3]),
Author=(Dq[8][4]),
Folder=(Dq[8][5]),
Background=(Dq[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x1d74-0x1b30),((460+0x1de)-0x1de)),
Transparency=(0.0+0x1-0x1),
Theme=(Dq[8][7]),
SideBarWidth=(0x6*0x21+0x2),
ScrollBarEnabled=((1<2)),
})
local vCA=_i6L0G.UIElements.Main
if vCA then
local _MQNg=Instance.new((Dq[8][8]))
if Dq[6](Dq[10][1])~=173020854 then error(0xfdd6) end
_MQNg.Name=(Dq[8][9])
_MQNg.Thickness=(1.5+0x0)
if(((1074*496+4)%57)>=0x39)then end
_MQNg.Color=Color3.fromRGB((0x24*0x1+0x18),((150+0x1c9)-0x1c9),((255+0x182)-0x182))
if(((823*1287+5)%27)>=0x1b)then end
_MQNg.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local px1=Instance.new((Dq[8][10]))
if Dq[6](Dq[10][2])~=1751286916 then error(0x6ade) end
px1.Name=(Dq[8][11])
if(((1582*931+1)%97)==0x5e)then end
px1.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x43-0x43),Color3.fromRGB((0x36e-0x2a6),(0x27*0x6+0x1),(0x3c*0x2+0x87))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x249-0x1d1),(0x19fa-0x193c),((255+0x46)-0x46))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB(((40+0x336)-0x336),(0xeba-0xe38),(0x21de-0x20df))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((20+0x16a)-0x16a),(0x4ec-0x4a6),(0x3e9-0x321))),
ColorSequenceKeypoint.new(((1+0x2bb)-0x2bb),Color3.fromRGB((0x2*0x2+0x4),((20+0x281)-0x281),((60+0xd)-0xd)))
})
if Dq[6](Dq[10][3])~=4113098025 then error(0xe015) end
px1.Enabled=((1<2))
if Dq[6](Dq[10][4])~=1823218946 then error(0xc9a1) end
px1.Offset=Vector2.new((0x8d-0x8d),(0x37a-0x37a))
_MQNg.Parent=vCA
px1.Parent=_MQNg
task.spawn(function()
local _v8i=(0x1f*0x1+0x9)
while vCA and vCA.Parent do
task.wait((0.01+0x1-0x1))
px1.Rotation=(px1.Rotation+_v8i*(0.1*1.0))%((360+0x32b)-0x32b)
end
end)
end
_i6L0G:EditOpenButton({
Title=(Dq[8][12]),
Icon="",
CornerRadius=UDim.new((0xb8-0xb8),(0x28e-0x27e)),
StrokeThickness=(0x42-0x40),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1b0-0x1b0),Color3.fromRGB((0x17*0x8+0x10),(0x184-0x99),(0x308-0x209))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x27*0x2+0xc),(0xc2-0x18),((255+0xe4)-0xe4))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB(((30+0x121)-0x121),((110+0x141)-0x141),(0x23*0x7+0xa))),
ColorSequenceKeypoint.new(((1+0x1fe)-0x1fe),Color3.fromRGB((0x14-0xa),(0x17*0x1+0x7),(0x6*0x2+0x44)))
}),
Draggable=((0x0==0x0)),
})
_i6L0G:Tag({
Title=(Dq[8][13]),
Color=Color3.fromHex((Dq[8][14]))
})
if Dq[6](Dq[10][5])~=1430175248 then error(0x7bbd) end
_i6L0G:Tag({
Title=(Dq[8][15]),
Color=Color3.fromHex((Dq[8][16]))
})
_i6L0G:Tag({
Title=(Dq[8][17])..os.date((Dq[8][18])),
Color=Color3.fromHex((Dq[8][19]))
})
if Dq[6](Dq[10][6])~=3146840108 then error(0xc42b) end
getgenv().AllEsp=(((0x1-0x1)==0x2))
getgenv().SheriffEsp=(((1+1)==0x1))
getgenv().MurderEsp=((not(0x0==0x0)))
local _Ws7u4=((0x0==0x1))
if Dq[6](Dq[10][1])~=173020854 then error(0x5c9c) end
local _VsPT=((not(0x0==0x0)))
local nWGV=_i6L0G:Tab({
Title=(Dq[8][20]),
Icon=(Dq[8][21]),
})
nWGV:Keybind({
Title=(Dq[8][22]),
Desc=(Dq[8][23]),
Value=(Dq[8][24]),
Callback=function(OlPsh)
_i6L0G:Toggle()
end,
})
local pGZk=Instance.new((Dq[8][25]))
if Dq[6](Dq[10][2])~=1751286916 then error(0xe1b7) end
pGZk.Name=(Dq[8][26])
pGZk.Parent=game.CoreGui
local function _phO(pg1yw)
if(((3380*3197+2)%25)==0xd)then end
local JWe=Instance.new((Dq[8][27]))
if Dq[6](Dq[10][3])~=4113098025 then error(0x28d0) end
JWe.Name=pg1yw.Name..(Dq[8][28])
if Dq[6](Dq[10][4])~=1823218946 then error(0x7e3b) end
JWe.AlwaysOnTop=((1<2))
if Dq[6](Dq[10][5])~=1430175248 then error(0x656e) end
JWe.Size=UDim2.new((0x221-0x221),((200+0x94)-0x94),(0x2b5-0x2b5),(0x59-0x27))
if(((3900*1200+2)%16)==0xf)then end
JWe.ExtentsOffset=Vector3.new(((0+0x288)-0x288),(0x78-0x75),((0+0x2f2)-0x2f2))
JWe.Enabled=(((1+1)==0x1))
if Dq[6](Dq[10][6])~=3146840108 then error(0x8c47) end
JWe.Parent=pGZk
local USj=Instance.new((Dq[8][29]))
if(((1144*3469+4)%59)==0x2f)then end
USj.TextSize=(0x2*0x2+0x10)
if Dq[6](Dq[10][1])~=173020854 then error(0x3915) end
USj.Text=pg1yw.Name
if Dq[6](Dq[10][2])~=1751286916 then error(0xc5d7) end
USj.Font=Enum.Font.FredokaOne
USj.BackgroundTransparency=(0x1a2-0x1a1)
USj.Size=UDim2.new((0x1a-0x19),(0x0-0x0),((1+0x2d9)-0x2d9),(0x0-0x0))
USj.TextStrokeTransparency=(0x0-0x0)
if(((3621*2357+6)%55)==0x35)then end
USj.TextStrokeColor3=Color3.new((0x63-0x63),(0x4a-0x4a),((0+0x1d7)-0x1d7))
USj.Parent=JWe
if Dq[6](Dq[10][3])~=4113098025 then error(0x898a) end
repeat
wait()
if(((1448*750+3)%37)>=0x25)then end
pcall(function()
JWe.Adornee=pg1yw.Character.Head
if pg1yw.Character:FindFirstChild((Dq[8][30]))or pg1yw.Backpack:FindFirstChild((Dq[8][31]))then
USj.TextColor3=Color3.new(((1+0x6b)-0x6b),((0+0x155)-0x155),(0x2bd-0x2bd))
if getgenv().MurderEsp then
JWe.Enabled=(((0x1+0x0)==0x1))
end
elseif pg1yw.Character:FindFirstChild((Dq[8][32]))or pg1yw.Backpack:FindFirstChild((Dq[8][33]))then
USj.TextColor3=Color3.new(((0+0x375)-0x375),(0x0-0x0),((1+0x189)-0x189))
if getgenv().SheriffEsp then
JWe.Enabled=((not(0x1==0x0)))
end
else
USj.TextColor3=Color3.new((0x0-0x0),(0x1c3-0x1c2),(0x0-0x0))
if getgenv().AllEsp then
JWe.Enabled=((not(0x1==0x0)))
end
end
end)
until not pg1yw.Parent
end
if(((558*2536+4)%50)>=0x32)then end
for aEpp,hoNEm in pairs(game.Players:GetPlayers())do
if hoNEm~=game.Players.LocalPlayer then
coroutine.wrap(_phO)(hoNEm)
end
end
game.Players.PlayerAdded:Connect(function(UfBA)
if UfBA~=game.Players.LocalPlayer then
coroutine.wrap(_phO)(UfBA)
end
end)
if Dq[6](Dq[10][4])~=1823218946 then error(0xb88f) end
game.Players.PlayerRemoving:Connect(function(tFU2)
local _hFwF=pGZk:FindFirstChild(tFU2.Name..(Dq[8][34]))
if _hFwF then
_hFwF:Destroy()
end
end)
local function HVxc()
for EXa,_mKXp in ipairs(pGZk:GetChildren())do
if _mKXp:IsA((Dq[8][35]))then
local gMQG=_mKXp.Name:sub((0x48-0x47),-((10+0xcc)-0xcc))
local a15lv=game.Players:FindFirstChild(gMQG)
if a15lv and a15lv.Character then
local _U6jr=a15lv.Character:FindFirstChild((Dq[8][36]))or a15lv.Backpack:FindFirstChild((Dq[8][37]))
local _NzHWM=a15lv.Character:FindFirstChild((Dq[8][38]))or a15lv.Backpack:FindFirstChild((Dq[8][39]))
if _U6jr then
_mKXp.Enabled=getgenv().MurderEsp
elseif _NzHWM then
_mKXp.Enabled=getgenv().SheriffEsp
else
_mKXp.Enabled=getgenv().AllEsp
end
end
end
end
end
nWGV:Toggle({
Title=(Dq[8][40]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_zVJ)
getgenv().AllEsp=_zVJ
HVxc()
end
})
if Dq[6](Dq[10][5])~=1430175248 then error(0x99e7) end
nWGV:Toggle({
Title=(Dq[8][41]),
Desc=(Dq[8][42]),
Value=(((0x1-0x1)==0x2)),
Callback=function(iIV)
getgenv().SheriffEsp=iIV
HVxc()
end
})
if(((3606*3668+4)%87)==0x53)then end
nWGV:Toggle({
Title=(Dq[8][43]),
Desc=(Dq[8][44]),
Value=(((1+1)==0x1)),
Callback=function(fvJD)
getgenv().MurderEsp=fvJD
HVxc()
end
})
local YO1J=_i6L0G:Tab({
Title=(Dq[8][45]),
Icon=(Dq[8][46]),
})
if(((3753*792+3)%21)==0xa)then end
local _xWqeE
if(((3203*1521+4)%17)==0x3)then end
YO1J:Toggle({
Title=(Dq[8][47]),
Desc="",
Value=((2<1)),
Callback=function(OpqD)
_Ws7u4=OpqD
if OpqD then
if not _xWqeE then
_xWqeE=hookmetamethod(game,(Dq[8][48]),function(self,...)
local NFv=getnamecallmethod()
local _VQywh={...}
if not checkcaller()then
if typeof(self)==(Dq[8][49])and self.Name==(Dq[8][50])and NFv==(Dq[8][51])then
if _Ws7u4 then
if murderer then
local _nli=murderer.Character.PrimaryPart
local V82=_nli.AssemblyLinearVelocity
local uEf=_nli.Position
+(
V82
*Vector3.new(Options.Prediction.Value/(0x46*0x2+0x3c),(0x1a3-0x1a3),Options.Prediction.Value/(0x960-0x898))
)
_VQywh[(0x366-0x364)]=uEf
end
end
end
end
return _xWqeE(self,unpack(_VQywh))
end)
end
else
end
end
})
local dRfJl=_i6L0G:Tab({
Title=(Dq[8][52]),
Icon=(Dq[8][53]),
})
if(((3014*2547+3)%74)>=0x4a)then end
dRfJl:Toggle({
Title=(Dq[8][54]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_o2po)
_VsPT=_o2po
end
})
task.spawn(function()
while((1<2))do
if _VsPT then
for _MWSm,X8m in pairs(game.Players:GetPlayers())do
if X8m~=game.Players.LocalPlayer then
local a4cEG=X8m.Character and X8m.Character:FindFirstChild((Dq[8][55]))
local Xqr=game.Players.LocalPlayer.Character
local k0Dx=Xqr and Xqr:FindFirstChild((Dq[8][56]))
if a4cEG and k0Dx and X8m.Character.Humanoid.Health~=(0xee-0xee)then
k0Dx.CFrame=a4cEG.CFrame
end
end
task.wait((0.2+0x1-0x1))
end
else
task.wait(((1+0x1b3)-0x1b3))
end
end
end)
