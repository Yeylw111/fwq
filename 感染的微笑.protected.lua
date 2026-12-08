--[[ This file is protected by ylw ]]
local bH={}
bH[1],bH[2],bH[3]=string.byte,string.char,table.concat
bH[4]=(function()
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
bH[6]=function(s)
local h=0
for i=1,#s do h=(h*131+bH[1](s,i))%0x100000000 end
return h%0x100000000
end
bH[5]={}
do local t="zYbDeGtqVfcXARWs" for i=1,#t do bH[5][bH[1](t,i)]=i-1 end end
bH[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=bH[2](bH[4](bH[5][bH[1](s,i*2-1)]*16+bH[5][bH[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=bH[2]((bH[5][bH[1](s,i*2-1)]*16+bH[5][bH[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=bH[4](bH[5][bH[1](s,i*2-1)]*16+bH[5][bH[1](s,i*2)],(k*j)%256) o[j]=bH[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=bH[2]((bH[5][bH[1](s,i*2-1)]*16+bH[5][bH[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=bH[2](bH[4](bH[5][bH[1](s,i*2-1)]*16+bH[5][bH[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=bH[5][bH[1](s,i*2-1)]*16+bH[5][bH[1](s,i*2)] o[j]=bH[2]((255-((e-(k+j*9)%256))%256)) end
end
return bH[3](o)
end
bH[8]={((bH[7]("YXsszDWWszWfYfAqReXcseWXRqfGVsVbqfqA",(0xdc),6)) .. (bH[7]("YVYXDAsGWcWRYfAcAqAqcscAcbcGVRfYqcts",(0xdc),6)) .. (bH[7]("YfYDztscbcRRWYRfADsRstWXWzRqAWqsVYtX",(0xdc),6)) .. (bH[7]("WWWYRAYfRzAAAXXtWXcDfsfWVfXWqY",(0xdc),6))),((bH[7]("XtGGcbWtstYtWe",(0x20),3))),((bH[7]("zVsfsbRt",(0x70),1))),((bH[7]("tstfDDtsqGtX",(0x5),5))),((bH[7]("GzbfqzeWeVAbVW",(0x4a),3))),((bH[7]("RGXWcDfeVbAebeDqebGXeXbebAzeGRWDWbsqVVWRceXq",(0xb0),1)) .. (bH[7]("RYXRWtRGAzRYtYqYeeGRYzDWDVYYGAsbWVsARefXcfcX",(0xb0),1)) .. (bH[7]("RAcWceAXfAfstbqtzcGXGbbRDWzDbAWeWbWRAfRVcWcs",(0xb0),1)) .. (bH[7]("RffGWtRDAVAVDXbRYAzczXqftcGeeccWsRseAz",(0xb0),1))),((bH[7]("WXRDAqRD",(0x56),5))),((bH[7]("qcqfqtqbtReGDeDf",(0xdd),2))),((bH[7]("RcAXXWXbcqXsceVXVXcA",(0xe6),6))),((bH[7]("eseAeADsDXDGYXDRDbYR",(0x6a),6))),((bH[7]("RVAXAYceVfcfVffYtXtcqbGR",(0x8d),1))),((bH[7]("XffRfbfVbYGRtb",(0x79),5))),((bH[7]("bqAzRtYc",(0xba),4)) .. (bH[7]("sYRWYARt",(0xba),4)) .. (bH[7]("WVbYWGWV",(0xba),4)) .. (bH[7]("bqseWsYf",(0xba),4)) .. (bH[7]("AsWG",(0xba),4))),((bH[7]("YezbteYVGWDWXz",(0x2a),1))),((bH[7]("bGXWReYtAcXfzVXtfXsqAXXtWcccVc",(0xbc),4))),((bH[7]("cYAfRcWsszsDWz",(0x75),1))),((bH[7]("fbtsWAzzcGAsWGVRRRRVqDXAVfGV",(0x35),6))),((bH[7]("DXtcDfbAtsbcYRGq",(0xe5),4))),((bH[7]("eGeYDcDYYWYVsA",(0xd2),2))),((bH[7]("zVesGVYsqftDYfcYVVWRctfW",(0xf5),5))),((bH[7]("sssVWfRDAWRbRXXqcqAY",(0xb),6))),((bH[7]("ztDzbc",(0x37),1))),((bH[7]("seWbWYWDRbAtXRWz",(0x1b),6))),((bH[7]("ffcsWzccVzARqWGVXcqGVbcY",(0xb5),2))),((bH[7]("zGbsDDDDztYeYszGzAYq",(0xaa),5))),((bH[7]("scscsXseWVXe",(0x6b),2))),((bH[7]("cfcXfAVcVXVqVzeR",(0x3),2))),((bH[7]("GVbRYeeRRssfDXsRsYbXWeWqYAXXXW",(0x88),4))),((bH[7]("XWVAtVezeGGseAbWDqze",(0xdf),1))),((bH[7]("zeDDbYDfDGDs",(0xa6),5))),((bH[7]("zXsfsVscWfRRResq",(0x32),6))),((bH[7]("WccDVbRsADAsXVWbsYtbzGDY",(0x2),1))),((bH[7]("WWWGWeWcRsAXXbAtAtfA",(0x43),2))),((bH[7]("DAcRfceXYfDX",(0x1f),3))),((bH[7]("sAsWWsRRRWRcRDcz",(0x56),2))),((bH[7]("RRfAAbRAqs",(0x5e),6)) .. (bH[7]("cesGWtVcRt",(0x5e),6)) .. (bH[7]("WRWDfbRWAt",(0x5e),6)) .. (bH[7]("WsfAsGWDqW",(0x5e),6)) .. (bH[7]("Xb",(0x5e),6))),((bH[7]("sffeAWbtVtVVYeDV",(0xb6),3)) .. (bH[7]("RWsVRqVAtDGcDbzR",(0xb6),3)) .. (bH[7]("sVGDDcRtXzqAcqXA",(0xb6),3)) .. (bH[7]("WffeRAeqXtbcseRV",(0xb6),3)) .. (bH[7]("qDVfbbqW",(0xb6),3))),((bH[7]("VXXbVzfRVbfVfW",(0x6c),5))),((bH[7]("zWbAbzzzzRYGYezbsqse",(0x3f),4))),((bH[7]("cttsqYteeseGDq",(0xe9),1))),((bH[7]("YbYbYfWzWzseAYRY",(0x4d),1))),((bH[7]("GAGeeDGc",(0x7),1)) .. (bH[7]("qceWeqGs",(0x7),1)) .. (bH[7]("eteWeYes",(0x7),1)) .. (bH[7]("eeezGAes",(0x7),1))),((bH[7]("XffsfAfc",(0x75),5))),((bH[7]("VDVDqeqqtDeD",(0xf4),2))),((bH[7]("XqffVVfXGYtGqGqW",(0xf9),5))),((bH[7]("tsYfbWGRYszseWWqsRDssDWb",(0x75),4))),((bH[7]("tsDsDfDqYezAsRsYAtRq",(0x30),1))),((bH[7]("stszWbWcRsRGAeWz",(0x21),6))),((bH[7]("WeVbfGRfVeVcAc",(0xfc),4)) .. (bH[7]("XcqWRWVqfDzWAt",(0xfc),4)) .. (bH[7]("XRcVRAfAqAzs",(0xfc),4))),((bH[7]("qXeDbRzDDVYVzYWRsbsX",(0x1c),1))),((bH[7]("XeftVsfqGbtftWtttVtb",(0x79),5))),((bH[7]("YcXsXVzcRWXVsAAWfq",(0xc6),4)))}
do
local ok3,b=pcall(function() return bH[1]("A",1)==65 and bH[2](66)=="B" and bH[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x9c6f) end
end
bH[10]={"c5dc51bbf5243b2f5","cbec355815f4deafd03ead4","47293e812898e0a2a","fb16f8074eb7ce00"}
if bH[6](bH[10][1])~=119363324 or bH[6](bH[10][2])~=2406754069 or bH[6](bH[10][3])~=463958011 or bH[6](bH[10][4])~=2338843474 then error(0xb805) end
bH[11]=loadstring or load
local U7D=(bH[11])(game:HttpGet((bH[8][1])))()
if(((714*3971+4)%96)>=0x60)then end
local _D8vF3=U7D:CreateWindow({
Title=(bH[8][2]),
Icon=(bH[8][3]),
Author=(bH[8][4]),
Folder=(bH[8][5]),
Background=(bH[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x284-0x40),((460+0x14c)-0x14c)),
Transparency=(0.0+0x1-0x1),
Theme=(bH[8][7]),
SideBarWidth=(0x3ab-0x2e3),
ScrollBarEnabled=((not(0x1==0x0))),
})
local SchB=_D8vF3.UIElements.Main
if SchB then
local yh0nx=Instance.new((bH[8][8]))
if(((2436*1438+1)%30)==0x5)then end
yh0nx.Name=(bH[8][9])
yh0nx.Thickness=(1.5*1.0)
yh0nx.Color=Color3.fromRGB((0x8e8-0x8ac),(0x45*0x2+0xc),((255+0x34a)-0x34a))
yh0nx.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _aTGw=Instance.new((bH[8][10]))
if bH[6](bH[10][1])~=119363324 then error(0xc667) end
_aTGw.Name=(bH[8][11])
_aTGw.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x254-0x254),Color3.fromRGB((0x45*0x2+0x3e),(0xe*0x2+0xcf),((255+0x2d8)-0x2d8))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x19*0x2+0x46),(0xf*0x2+0xa0),(0x3f*0x2+0x81))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x118-0xf0),(0x11*0x7+0xb),(0xa*0x2+0xeb))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB(((20+0x16a)-0x16a),(0x20*0x2+0x6),((200+0x14f)-0x14f))),
ColorSequenceKeypoint.new((0x30f-0x30e),Color3.fromRGB(((8+0xa6)-0xa6),(0x14*0x1+0x0),(0x10*0x3+0xc)))
})
_aTGw.Enabled=(((2-1)==0x1))
_aTGw.Offset=Vector2.new((0x23e-0x23e),(0x0-0x0))
if(((1916*2275+6)%18)==0x9)then end
yh0nx.Parent=SchB
_aTGw.Parent=yh0nx
if(((490*2088+1)%34)==0xf)then end
task.spawn(function()
local e6Atr=(0x18e-0x166)
while SchB and SchB.Parent do
task.wait((0.01*1.0))
_aTGw.Rotation=(_aTGw.Rotation+e6Atr*(0.1+0x0))%((360+0xe9)-0xe9)
end
end)
end
if bH[6](bH[10][2])~=2406754069 then error(0x69c7) end
_D8vF3:EditOpenButton({
Title=(bH[8][12]),
Icon="",
CornerRadius=UDim.new((0x2f6-0x2f6),(0x2*0x8+0x0)),
StrokeThickness=(0xc-0xa),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x17-0x17),Color3.fromRGB(((200+0x115)-0x115),(0x843-0x758),(0x24*0x2+0xb7))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x1b*0x2+0x24),(0x4d*0x2+0x10),(0x374-0x275))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0xc*0x2+0x6),(0x7*0xf+0x5),(0x407-0x308))),
ColorSequenceKeypoint.new(((1+0xf5)-0xf5),Color3.fromRGB((0xbc-0xb2),(0x1a*0x1+0x4),(0x24*0x2+0x8)))
}),
Draggable=((0x0==0x0)),
})
if(((3885*3459+5)%48)>=0x30)then end
_D8vF3:Tag({
Title=(bH[8][13]),
Color=Color3.fromHex((bH[8][14]))
})
_D8vF3:Tag({
Title=(bH[8][15]),
Color=Color3.fromHex((bH[8][16]))
})
if(((983*2249+6)%60)==0x27)then end
_D8vF3:Tag({
Title=(bH[8][17])..os.date((bH[8][18])),
Color=Color3.fromHex((bH[8][19]))
})
local Ub1Ql={}
if(((3438*2224+6)%23)>=0x17)then end
Tab100:Toggle({
Title=(bH[8][20]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(jSi)
if jSi then
local vpcMI
vpcMI=game:GetService((bH[8][21])).RenderStepped:Connect(function()
local BPJq=game.Players.LocalPlayer
if BPJq and BPJq.Character then
local Qr1=BPJq.Character:FindFirstChild((bH[8][22]))
if Qr1 and Qr1:FindFirstChild((bH[8][23]))then
Qr1.Cooldown.Value=(0x17c-0x17c)
end
end
end)
Ub1Ql[(0x219-0x218)]=vpcMI
else
if Ub1Ql[(0x9e-0x9d)]then
Ub1Ql[(0x250-0x24f)]:Disconnect()
Ub1Ql[(0xb3-0xb2)]=nil
end
end
end
})
local rLj={}
Tab100:Toggle({
Title=(bH[8][24]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_K0io)
if _K0io then
local Pvm47
Pvm47=game:GetService((bH[8][25])).RenderStepped:Connect(function()
local _ZL6S8=game.Players.LocalPlayer
if _ZL6S8 and _ZL6S8.Character then
local zDK=_ZL6S8.Character:FindFirstChild((bH[8][26]))
if zDK and zDK:FindFirstChild((bH[8][27]))then
zDK.Cooldown.Value=(0x55-0x55)
end
end
end)
rLj[(0x223-0x222)]=Pvm47
else
if rLj[(0x176-0x175)]then
rLj[((1+0x2d7)-0x2d7)]:Disconnect()
rLj[(0x1ff-0x1fe)]=nil
end
end
end
})
if(((439*689+2)%23)==0x8)then end
local Q13Bg={}
Tab100:Toggle({
Title=(bH[8][28]),
Desc="",
Value=((2<1)),
Callback=function(uPxU)
if uPxU then
local _ayJWq
_ayJWq=game:GetService((bH[8][29])).RenderStepped:Connect(function()
local cdbF7=game.Players.LocalPlayer
if cdbF7 and cdbF7.Character then
local jK8x9=cdbF7.Character:FindFirstChild((bH[8][30]))
if jK8x9 and jK8x9:FindFirstChild((bH[8][31]))then
jK8x9.Cooldown.Value=(0x0-0x0)
end
end
end)
Q13Bg[(0x12-0x11)]=_ayJWq
else
if Q13Bg[(0x34f-0x34e)]then
Q13Bg[(0x13a-0x139)]:Disconnect()
Q13Bg[(0x1ed-0x1ec)]=nil
end
end
end
})
if bH[6](bH[10][3])~=463958011 then error(0xe98b) end
local _ob7={}
Tab100:Toggle({
Title=(bH[8][32]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(Zl5)
if Zl5 then
local _Qxi7U
_Qxi7U=game:GetService((bH[8][33])).RenderStepped:Connect(function()
local DKL=game.Players.LocalPlayer
if DKL and DKL.Character then
local OT7N7=DKL.Character:FindFirstChild((bH[8][34]))
if OT7N7 and OT7N7:FindFirstChild((bH[8][35]))then
OT7N7.Cooldown.Value=((0+0x29)-0x29)
end
end
end)
_ob7[(0x5b-0x5a)]=_Qxi7U
else
if _ob7[((1+0x161)-0x161)]then
_ob7[(0x341-0x340)]:Disconnect()
_ob7[(0x1fb-0x1fa)]=nil
end
end
end
})
if(((324*3327+3)%94)==0x3e)then end
local pydl=nil
if(((2944*2325+4)%14)==0x7)then end
Tab100:Toggle({
Title=(bH[8][36]),
Desc=(bH[8][37]),
Value=((2<1)),
Callback=function(u4K)
if u4K then
local _JcHE8=game:GetService((bH[8][38])).LocalPlayer
local _uyO3=((9+0x1d1)-0x1d1)
pydl=game:GetService((bH[8][39])).RenderStepped:Connect(function()
local M7k=game:GetService((bH[8][40])):GetPlayers()
for sLur=((2+0xca)-0xca),#M7k do
local TAt=M7k[sLur].Character
if TAt and TAt:FindFirstChild((bH[8][41]))and TAt.Humanoid.Health>(0x366-0x366)
and TAt:FindFirstChild((bH[8][42]))
and _JcHE8:DistanceFromCharacter(TAt.HumanoidRootPart.Position)<=_uyO3 then
local Ev4=_JcHE8.Character and _JcHE8.Character:FindFirstChildOfClass((bH[8][43]))
if Ev4 and Ev4:FindFirstChild((bH[8][44]))then
Ev4:Activate()
for _RzmDC,hxrHK in next,TAt:GetChildren()do
if hxrHK:IsA((bH[8][45]))then
firetouchinterest(Ev4.Handle,hxrHK,(0x0-0x0))
firetouchinterest(Ev4.Handle,hxrHK,(0x1eb-0x1ea))
end
end
end
end
end
end)
else
if pydl then
pydl:Disconnect()
pydl=nil
end
end
end
})
if bH[6](bH[10][4])~=2338843474 then error(0x394c) end
local _srk=nil
if bH[6](bH[10][1])~=119363324 then error(0x82c4) end
Tab100:Toggle({
Title=(bH[8][46]),
Desc="",
Value=((2<1)),
Callback=function(Vp71)
if Vp71 then
_srk=game:GetService((bH[8][47])).RenderStepped:Connect(function()
for Knm,kwD in pairs(game.workspace:GetDescendants())do
if string.find(kwD.Name,(bH[8][48]))then
kwD:Destroy()
end
end
end)
else
if _srk then
_srk:Disconnect()
_srk=nil
end
end
end
})
local NBtv=nil
Tab100:Toggle({
Title=(bH[8][49]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(Qh0uD)
if Qh0uD then
NBtv=game:GetService((bH[8][50])).RenderStepped:Connect(function()
for szJc,xD5 in pairs(game.workspace:GetDescendants())do
if string.find(xD5.Name,(bH[8][51]))then
xD5:Destroy()
end
end
end)
else
if NBtv then
NBtv:Disconnect()
NBtv=nil
end
end
end
})
Tab100:Button({
Title=(bH[8][52]),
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
