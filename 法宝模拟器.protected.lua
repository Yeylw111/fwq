--[[ This file is protected by ylw ]]
local _RP={}
_RP[1],_RP[2],_RP[3]=string.byte,string.char,table.concat
_RP[4]=(function()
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
_RP[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_RP[1](s,i))%0x100000000 end
return h%0x100000000
end
_RP[5]={}
do local t="etqRzfXVWbcAYsDG" for i=1,#t do _RP[5][_RP[1](t,i)]=i-1 end end
_RP[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_RP[2](_RP[4](_RP[5][_RP[1](s,i*2-1)]*16+_RP[5][_RP[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_RP[2]((_RP[5][_RP[1](s,i*2-1)]*16+_RP[5][_RP[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_RP[4](_RP[5][_RP[1](s,i*2-1)]*16+_RP[5][_RP[1](s,i*2)],(k*j)%256) o[j]=_RP[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_RP[2]((_RP[5][_RP[1](s,i*2-1)]*16+_RP[5][_RP[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_RP[2](_RP[4](_RP[5][_RP[1](s,i*2-1)]*16+_RP[5][_RP[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_RP[5][_RP[1](s,i*2-1)]*16+_RP[5][_RP[1](s,i*2)] o[j]=_RP[2]((255-((e-(k+j*9)%256))%256)) end
end
return _RP[3](o)
end
_RP[8]={((_RP[7]("cGcWsWWXbRVbARccbXfzzDztRWRA",(0x9b),6)) .. (_RP[7]("ccccbqWGWfWWVeVzfsfqfYzezzqG",(0x9b),6)) .. (_RP[7]("DVsDsfWXWWVqVsWectfczGfqVDqG",(0x9b),6)) .. (_RP[7]("DbbYcqbYWGWRARXXXcXqzYWXVGVz",(0x9b),6)) .. (_RP[7]("bAWDWbYXVsVbVWXRbWfezYzARX",(0x9b),6))),((_RP[7]("RcqVDVqXqqtVGV",(0xa4),2))),((_RP[7]("qVqeestf",(0x49),4))),((_RP[7]("fVzfzADARstG",(0xb6),2))),((_RP[7]("XcVDVsVfqcfDXf",(0xdd),4))),((_RP[7]("AWYRYXDVcebfbWYzWVXAXGfcfYffWzVAXVqftGtqebeY",(0x6c),6)) .. (_RP[7]("YYYeGecRcVbGWbYRVqVGXfbGfXfAzczeVqXVfDffeXeW",(0x6c),6)) .. (_RP[7]("seAbARcWbXbfbVbRWzVbVXXtfYWszfztzeqAXetRtbtR",(0x6c),6)) .. (_RP[7]("cGbGbzYsAbAVcscqbcWsWRVDVcXAfGfWfftDte",(0x6c),6))),((_RP[7]("qXqXeDDc",(0x9f),2))),((_RP[7]("XbeeeftVeqtqDtGq",(0x2f),1))),((_RP[7]("bbAqbzWtAzbDbGbGbWbR",(0xec),5))),((_RP[7]("tAtqqGeVDRDAGfYYsWAV",(0x41),1))),((_RP[7]("WYWbWbVYVWVqfWVcfRRcRcfA",(0x95),6))),((_RP[7]("YzctsztDWYDcbc",(0x5e),3))),((_RP[7]("ttVDXqDW",(0x7a),5)) .. (_RP[7]("zVfWtWcz",(0x7a),5)) .. (_RP[7]("fetGfRAX",(0x7a),5)) .. (_RP[7]("ttzqzfDV",(0x7a),5)) .. (_RP[7]("VbfR",(0x7a),5))),((_RP[7]("bYWzGeWDGDWWDz",(0xde),5))),((_RP[7]("VfVVWRRfeRYzWReqtbAGAGtcXctbVG",(0x11),3))),((_RP[7]("eDYttRzWWfGqVb",(0x4b),3))),((_RP[7]("qtGDVAWGRzfDVztYXYXVeqzAtWDV",(0xc4),6))),((_RP[7]("AXVeVtccfAfYWtzX",(0x1a),2))),((_RP[7]("bAcAcfcYcbczbY",(0x83),4))),((_RP[7]("VGesAGXcWcDWAA",(0x8f),3))),((_RP[7]("VDWYecAA",(0xce),3)) .. (_RP[7]("VYbGeWbA",(0xce),3)) .. (_RP[7]("YDtYWcDb",(0xce),3)) .. (_RP[7]("tGfYcbqW",(0xce),3)) .. (_RP[7]("qsbAfW",(0xce),3))),((_RP[7]("ttzbXWDfcsbADGczcDGzbDWVGDWVWb",(0x7a),5))),((_RP[7]("ztzAqVztcY",(0x9b),3))),((_RP[7]("bAtsqRzA",(0x6f),1)) .. (_RP[7]("GWtWVRtG",(0x6f),1)) .. (_RP[7]("GYXYtRte",(0x6f),1)) .. (_RP[7]("bAqRetzX",(0x6f),1)) .. (_RP[7]("GRqc",(0x6f),1))),((_RP[7]("ttqGqDqzRAetRsRtRsqc",(0xa0),5))),((_RP[7]("VqWzVsVbWefcXcXXfDXV",(0xdb),4))),((_RP[7]("qqbcGqbGqWszzDXXWXzWbzVW",(0xf6),3))),((_RP[7]("sbARbssGAVDWcfsqGGcfszsz",(0x97),5)))}
do
local ok3,b=pcall(function() return _RP[1]("A",1)==65 and _RP[2](66)=="B" and _RP[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x1749) end
end
_RP[10]={"050dc80ae03049dff66a","715521b131789cf81","28d986b3ef4b5e18","ee22a1b9506511d525123","9d6f7d73cb3f0","7fc6f389d3f383da07d3"}
if _RP[6](_RP[10][1])~=3421404901 or _RP[6](_RP[10][2])~=3474863310 or _RP[6](_RP[10][3])~=3922290964 or _RP[6](_RP[10][4])~=578457825 or _RP[6](_RP[10][5])~=1317179662 or _RP[6](_RP[10][6])~=2135546026 then error(0xb986) end
_RP[11]=loadstring or load
local DvZh8=(_RP[11])(game:HttpGet((_RP[8][1])))()
if _RP[6](_RP[10][1])~=3421404901 then error(0x5f3a) end
local _pF3k=DvZh8:CreateWindow({
Title=(_RP[8][2]),
Icon=(_RP[8][3]),
Author=(_RP[8][4]),
Folder=(_RP[8][5]),
Background=(_RP[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x6*0x60+0x4),(0xb*0x2+0x1b6)),
Transparency=(0.0+0x1-0x1),
Theme=(_RP[8][7]),
SideBarWidth=(0x22*0x5+0x1e),
ScrollBarEnabled=((1<2)),
})
local oYH=_pF3k.UIElements.Main
if oYH then
local _jzZu=Instance.new((_RP[8][8]))
_jzZu.Name=(_RP[8][9])
_jzZu.Thickness=(1.5*1.0)
if _RP[6](_RP[10][2])~=3474863310 then error(0x5db7) end
_jzZu.Color=Color3.fromRGB(((60+0x1ff)-0x1ff),(0xb22-0xa8c),(0x1b*0x9+0xc))
_jzZu.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _RP[6](_RP[10][3])~=3922290964 then error(0x2863) end
local SDSA6=Instance.new((_RP[8][10]))
SDSA6.Name=(_RP[8][11])
SDSA6.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xc6-0xc6),Color3.fromRGB(((200+0x100)-0x100),(0x23a-0x14f),(0x49*0x2+0x6d))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x10*0x2+0x58),(0x2*0x2+0xba),(0x1e*0x8+0xf))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x528-0x500),(0x3c1-0x33f),(0x13*0xd+0x8))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x13c-0x128),(0x2d3-0x28d),(0x1d*0x2+0x8e))),
ColorSequenceKeypoint.new((0xb2-0xb1),Color3.fromRGB((0x247-0x23f),(0x341-0x32d),(0x8*0x2+0x2c)))
})
if _RP[6](_RP[10][4])~=578457825 then error(0xda84) end
SDSA6.Enabled=((not(0x1==0x0)))
SDSA6.Offset=Vector2.new(((0+0x358)-0x358),(0x1de-0x1de))
if _RP[6](_RP[10][5])~=1317179662 then error(0x2100) end
_jzZu.Parent=oYH
if(((2237*482+2)%42)==0x1)then end
SDSA6.Parent=_jzZu
task.spawn(function()
local _zzjr=(0x62-0x3a)
while oYH and oYH.Parent do
task.wait((0.01*1.0))
SDSA6.Rotation=(SDSA6.Rotation+_zzjr*(0.1+0x0))%(0x438-0x2d0)
end
end)
end
_pF3k:EditOpenButton({
Title=(_RP[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0xd2-0xc2)),
StrokeThickness=((2+0x1a1)-0x1a1),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2e9)-0x2e9),Color3.fromRGB((0x63*0x2+0x2),((235+0xd5)-0xd5),((255+0x110)-0x110))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x15*0x2+0x30),(0x6a4-0x5fa),(0x25da-0x24db))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB(((30+0x4a)-0x4a),(0x269-0x1fb),(0xbf4-0xaf5))),
ColorSequenceKeypoint.new(((1+0x243)-0x243),Color3.fromRGB(((10+0x238)-0x238),(0x168-0x14a),(0x28c-0x23c)))
}),
Draggable=(((2-1)==0x1)),
})
if(((1885*2137+5)%28)==0x5)then end
_pF3k:Tag({
Title=(_RP[8][13]),
Color=Color3.fromHex((_RP[8][14]))
})
_pF3k:Tag({
Title=(_RP[8][15]),
Color=Color3.fromHex((_RP[8][16]))
})
_pF3k:Tag({
Title=(_RP[8][17])..os.date((_RP[8][18])),
Color=Color3.fromHex((_RP[8][19]))
})
if(((1490*3017+1)%14)==0xd)then end
_G.farmNearest=(((1+1)==0x1))
_G.autoCollect=((0x0==0x1))
local _PDW1L=game.Players.LocalPlayer.Character.HumanoidRootPart
if _RP[6](_RP[10][6])~=2135546026 then error(0xef2e) end
function getNear()
if _RP[6](_RP[10][1])~=3421404901 then error(0x9a20) end
local BR1A
if(((1455*2888+2)%63)>=0x3f)then end
local ITp=math.huge
for uyb4,_qXM in pairs(workspace.Fight.ClientChests:GetChildren())do
local KQ2YU=(_PDW1L.Position-_qXM.Root.Position).Magnitude
if _RP[6](_RP[10][2])~=3474863310 then error(0xc43d) end
if KQ2YU<ITp then
BR1A=_qXM
if _RP[6](_RP[10][3])~=3922290964 then error(0xb48f) end
ITp=KQ2YU
end
end
return BR1A
end
local function _yAf8t()
return game:GetService((_RP[8][20])):FindFirstChild((_RP[8][21]))
end
local function _JPxW()
local Aomks=_yAf8t()
if Aomks then
Aomks.Enabled=not Aomks.Enabled
end
end
if(((3029*1897+3)%69)>=0x45)then end
local _N6b=_pF3k:Tab({
Title=(_RP[8][22]),
Icon=(_RP[8][23]),
})
_N6b:Keybind({
Title=(_RP[8][24]),
Desc=(_RP[8][25]),
Value=(_RP[8][26]),
Callback=function(Sd5KU)
_pF3k:Toggle()
end,
})
if(((2815*94+5)%58)==0x7)then end
_N6b:Toggle({
Title=(_RP[8][27]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_n2t)
_G.farmNearest=_n2t
spawn(function()
while task.wait()do
if not _G.farmNearest then break end
pcall(function()
local _ykXA=getNear()
if _ykXA and _ykXA.Root then
_PDW1L.CFrame=_ykXA.Root.CFrame*CFrame.new((0x159-0x159),((0+0xae)-0xae),((10+0x42)-0x42))
wait((0.2+0x1-0x1))
workspace.Fight.Events.FightAttack:InvokeServer((0x1d7-0x1d7),_ykXA.Name)
repeat
task.wait()
_PDW1L.CFrame=_ykXA.Root.CFrame*CFrame.new((0x0-0x0),(0x0-0x0),(0x2*0x2+0x6))
until _ykXA.Root==nil or not _G.farmNearest
end
end)
end
end)
end
})
if _RP[6](_RP[10][4])~=578457825 then error(0xf131) end
_N6b:Toggle({
Title=(_RP[8][28]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(K0JDz)
_G.autoCollect=K0JDz
spawn(function()
while task.wait()do
if not _G.autoCollect then break end
for AXU,Sru7 in pairs(workspace.Rewards:GetChildren())do
if Sru7 then
Sru7.CFrame=_PDW1L.CFrame
end
end
end
end)
end
})
