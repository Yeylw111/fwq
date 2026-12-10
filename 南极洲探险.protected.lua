--[[ This file is protected by ylw ]]
local _Nel={}
_Nel[1],_Nel[2],_Nel[3]=string.byte,string.char,table.concat
_Nel[4]=(function()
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
_Nel[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_Nel[1](s,i))%0x100000000 end
return h%0x100000000
end
_Nel[5]={}
do local t="bWVqRcGztsAeYfXD" for i=1,#t do _Nel[5][_Nel[1](t,i)]=i-1 end end
_Nel[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_Nel[2](_Nel[4](_Nel[5][_Nel[1](s,i*2-1)]*16+_Nel[5][_Nel[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_Nel[2]((_Nel[5][_Nel[1](s,i*2-1)]*16+_Nel[5][_Nel[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_Nel[4](_Nel[5][_Nel[1](s,i*2-1)]*16+_Nel[5][_Nel[1](s,i*2)],(k*j)%256) o[j]=_Nel[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_Nel[2]((_Nel[5][_Nel[1](s,i*2-1)]*16+_Nel[5][_Nel[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_Nel[2](_Nel[4](_Nel[5][_Nel[1](s,i*2-1)]*16+_Nel[5][_Nel[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_Nel[5][_Nel[1](s,i*2-1)]*16+_Nel[5][_Nel[1](s,i*2)] o[j]=_Nel[2]((255-((e-(k+j*9)%256))%256)) end
end
return _Nel[3](o)
end
_Nel[8]={((_Nel[7]("XqXYfWYVYYDGDGYstWGWzAqRRbcfqcVGVXbAbbDWXAXXYA",(0x7e),1)) .. (_Nel[7]("XRDGfWfzfWetDztcsYGfVVRqRVRfVfqsGAcsRRAfAVeqfe",(0x7e),1)) .. (_Nel[7]("XXDXfGsffzAsettVtbVDGbzeRXcAGXVqqAbWWeAYDeXRff",(0x7e),1))),((_Nel[7]("zqtztGzXqqGzGX",(0xd4),4))),((_Nel[7]("fzGVRDXe",(0xbc),3))),((_Nel[7]("bDbscqbDWcbe",(0xb5),5))),((_Nel[7]("RAcXcfccbAqXRc",(0xfd),4))),((_Nel[7]("zVcqRbqWqfGWRzcAXcXGXtYWYqAWDXeXtcsAVeRtzecVcRqVGqGXcfcGXYDAYWYVscececsGYWtsGfzqcWbbcR",(0xd),1)) .. (_Nel[7]("zDRGcbqVGWqGbsWYXYAbDcYRfzARectVtXstzqzDzVRRcsVWbfGXceRbebAqscsRtVDqXWfVfYYVVGGcRYRt",(0xd),1))),((_Nel[7]("XGfeeXWb",(0x54),3))),((_Nel[7]("zbcDGRtbzszWGtcf",(0xe0),4))),((_Nel[7]("XbGWbXqXzfGXVAYAztDe",(0xdf),3))),((_Nel[7]("zbzeztqXqtbVWAXcXqXX",(0x18),1))),((_Nel[7]("XqYtfVYDXAYVfVfVfbfsfWeG",(0x4f),5))),((_Nel[7]("ecsssGGRVccWGX",(0x7b),5))),((_Nel[7]("bfGAGXWYRzct",(0x74),5)) .. (_Nel[7]("bXRAcGWWcsRY",(0x74),5)) .. (_Nel[7]("bfcGRsWqzscq",(0x74),5))),((_Nel[7]("zGsRzXtAzRtbGA",(0xa8),4))),((_Nel[7]("bYWqeADtbqAVYfYVtzXqefGYeVeqcV",(0x2f),6))),((_Nel[7]("XqYqYRXRbRVRWV",(0x20),3))),((_Nel[7]("tcfbXsGVWfVYRtVYzXqYzcceYGVs",(0x53),1))),((_Nel[7]("DtesYXYqtRYWYAsG",(0xed),5))),((_Nel[7]("bGtbfVbYssWDzY",(0x4e),3))),((_Nel[7]("sRGczRDVVXfAtsfeWbzReqVGRDDYRY",(0x12),3))),((_Nel[7]("sWtszctVGqGz",(0xf4),2))),((_Nel[7]("AtYGXbebfD",(0xa6),5)) .. (_Nel[7]("fXezXsfteX",(0xa6),5)) .. (_Nel[7]("YAXWeVDVYY",(0xa6),5)) .. (_Nel[7]("AAffDG",(0xa6),5))),((_Nel[7]("ezqXcGAXAceDXGeXAGef",(0x98),3))),((_Nel[7]("zzGVcXcGqAcRRWqsqRWG",(0xbd),2))),((_Nel[7]("cbcRqAqcqsRVVzWWWWVe",(0x69),6))),((_Nel[7]("VqWAWYVX",(0x6c),6))),((_Nel[7]("cVRzRRVDqVRG",(0x82),6))),((_Nel[7]("eDtDtDzR",(0xfa),5))),((_Nel[7]("XVeGtfDctqes",(0x2),5)) .. (_Nel[7]("XWsfAfDGsfsD",(0x2),5)) .. (_Nel[7]("XDsAebDRADeV",(0x2),5)) .. (_Nel[7]("XVAReX",(0x2),5))),((_Nel[7]("YAYtYzeDAeebeWzf",(0x2e),2))),((_Nel[7]("fzXfzeeeYtGR",(0x41),6))),((_Nel[7]("YcsDbWeWsRXtAetcfqGzsYeX",(0xd2),2))),((_Nel[7]("DYDADsDWffXVXqAD",(0x60),2))),((_Nel[7]("WsWWDfbVbqYD",(0x80),2)) .. (_Nel[7]("WXWVbeXzDVDb",(0x80),2)) .. (_Nel[7]("WbbzXDfz",(0x80),2))),((_Nel[7]("cRbtqzcDVfGDVccWGsVccGRVqfGDGt",(0x57),5))),((_Nel[7]("XcbfbbXDDzDqXtfX",(0x5e),4))),((_Nel[7]("YteteRARsXtfAD",(0xf1),6)))}
do
local ok3,b=pcall(function() return _Nel[1]("A",1)==65 and _Nel[2](66)=="B" and _Nel[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x2dee) end
end
_Nel[10]={"73de5bc67278029cd8cd86b78cc","d87684965ba09","418bf3b7f86e6094","564d140c2bb56d18547b035c","809ab5a2b0ad140eb","7390922d2cb0dbc340ead8eb59dc"}
if _Nel[6](_Nel[10][1])~=2210987399 or _Nel[6](_Nel[10][2])~=2026169745 or _Nel[6](_Nel[10][3])~=455475787 or _Nel[6](_Nel[10][4])~=634279858 or _Nel[6](_Nel[10][5])~=1972822105 or _Nel[6](_Nel[10][6])~=1408895323 then error(0x2c5a) end
_Nel[11]=loadstring or load
local _NW7P=(_Nel[11])(game:HttpGet((_Nel[8][1])))()
local BQNf=_NW7P:CreateWindow({
Title=(_Nel[8][2]),
Icon=(_Nel[8][3]),
Author=(_Nel[8][4]),
Folder=(_Nel[8][5]),
Background=(_Nel[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x2684-0x2440),(0x19*0x12+0xa)),
Transparency=(0.0+0x0),
Theme=(_Nel[8][7]),
SideBarWidth=((200+0x154)-0x154),
ScrollBarEnabled=((1<2)),
})
local _fzl0=BQNf.UIElements.Main
if _Nel[6](_Nel[10][1])~=2210987399 then error(0xf1ee) end
if _fzl0 then
local HWL3G=Instance.new((_Nel[8][8]))
if _Nel[6](_Nel[10][2])~=2026169745 then error(0x818e) end
HWL3G.Name=(_Nel[8][9])
if(((3703*1917+3)%91)>=0x5b)then end
HWL3G.Thickness=(1.5+0x0)
HWL3G.Color=Color3.fromRGB((0x1e*0x2+0x0),(0x2c*0x2+0x3e),(0x27*0x6+0x15))
if(((2556*3187+6)%43)>=0x2b)then end
HWL3G.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _pR90Y=Instance.new((_Nel[8][10]))
if(((2248*69+4)%58)==0xd)then end
_pR90Y.Name=(_Nel[8][11])
if _Nel[6](_Nel[10][3])~=455475787 then error(0xdcf6) end
_pR90Y.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x52-0x52),Color3.fromRGB((0x1e*0x6+0x14),(0xdc5-0xcda),(0x369-0x26a))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB(((120+0x1a9)-0x1a9),((190+0xeb)-0xeb),(0x4d*0x2+0x65))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x250-0x228),(0x924-0x8a2),(0x437-0x338))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x15b-0x147),(0x348-0x302),(0x1c20-0x1b58))),
ColorSequenceKeypoint.new((0x2d8-0x2d7),Color3.fromRGB((0xf-0x7),(0xf*0x1+0x5),((60+0x1ce)-0x1ce)))
})
if(((2209*1621+2)%45)>=0x2d)then end
_pR90Y.Enabled=((1<2))
if _Nel[6](_Nel[10][4])~=634279858 then error(0x1085) end
_pR90Y.Offset=Vector2.new((0x357-0x357),(0x377-0x377))
HWL3G.Parent=_fzl0
_pR90Y.Parent=HWL3G
task.spawn(function()
local _nv2=(0x369-0x341)
while _fzl0 and _fzl0.Parent do
task.wait((0.01*1.0))
_pR90Y.Rotation=(_pR90Y.Rotation+_nv2*(0.1+0x0))%(0x4d1-0x369)
end
end)
end
BQNf:EditOpenButton({
Title=(_Nel[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x1cc)-0x1cc),((16+0x7d)-0x7d)),
StrokeThickness=(0x286-0x284),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2db)-0x2db),Color3.fromRGB((0x1130-0x1068),(0x21f-0x134),((255+0x30a)-0x30a))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x18*0x3+0x12),((170+0x1f7)-0x1f7),(0x28*0x6+0xf))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x18*0x1+0x6),(0x3*0x24+0x2),((255+0xa)-0xa))),
ColorSequenceKeypoint.new(((1+0x61)-0x61),Color3.fromRGB((0xaa-0xa0),((30+0x133)-0x133),((80+0xbf)-0xbf)))
}),
Draggable=((1<2)),
})
BQNf:Tag({
Title=(_Nel[8][13]),
Color=Color3.fromHex((_Nel[8][14]))
})
if(((1464*1796+1)%66)>=0x42)then end
BQNf:Tag({
Title=(_Nel[8][15]),
Color=Color3.fromHex((_Nel[8][16]))
})
BQNf:Tag({
Title=(_Nel[8][17])..os.date((_Nel[8][18])),
Color=Color3.fromHex((_Nel[8][19]))
})
local Vgjs5=BQNf:Tab({
Title=(_Nel[8][20]),
Icon=(_Nel[8][21])
})
Vgjs5:Keybind({
Title=(_Nel[8][22]),
Desc=(_Nel[8][23]),
Value=(_Nel[8][24]),
Callback=function(VWc67)
BQNf:Toggle()
end,
})
if _Nel[6](_Nel[10][5])~=1972822105 then error(0xe7e0) end
getgenv().AntiFallEnabled=((not(0x0==0x0)))
local function D5u9R()
if _Nel[6](_Nel[10][6])~=1408895323 then error(0x1512) end
if getgenv().FallDamageHookLoaded then return end
if(((3346*1807+1)%79)>=0x4f)then end
pcall(function()
local mNl=getrawmetatable(game)
local sr642=mNl.__namecall
setreadonly(mNl,(((0x1-0x1)==0x2)))
mNl.__namecall=newcclosure(function(self,...)
local MuxP=getnamecallmethod()
if getgenv().AntiFallEnabled and MuxP==(_Nel[8][25])then
local _devA=tostring(self)
if _devA:find((_Nel[8][26]))or _devA:find((_Nel[8][27]))or _devA:find((_Nel[8][28]))then
return nil
end
end
return sr642(self,...)
end)
setreadonly(mNl,(((0x1+0x0)==0x1)))
end)
if _Nel[6](_Nel[10][1])~=2210987399 then error(0x529a) end
getgenv().FallDamageHookLoaded=(((2-1)==0x1))
end
task.spawn(D5u9R)
Vgjs5:Toggle({
Title=(_Nel[8][29]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_cQX)
getgenv().AntiFallEnabled=_cQX
if _cQX then
task.spawn(function()
while getgenv().AntiFallEnabled do
local oI44=LocalPlayer.Character
local _nIIh=oI44 and oI44:FindFirstChildOfClass((_Nel[8][30]))
if _nIIh then
_nIIh:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((2<1)))
_nIIh:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((0x1-0x1)==0x2)))
end
task.wait((0x26-0x25))
end
end)
end
end
})
local l7K,tgX=(0xf*0x1+0x1),(((0x1-0x1)==0x2))
if _Nel[6](_Nel[10][2])~=2026169745 then error(0x1f55) end
Vgjs5:Slider({
Title=(_Nel[8][31]),
Desc="",
Value={
Min=(0x5*0x2+0x6),
Max=(0x151-0x89),
Default=(0xd*0x1+0x3),
},
Callback=function(fsD)
l7K=tonumber(fsD)or(0x5*0x2+0x6)
end
})
Vgjs5:Toggle({
Title=(_Nel[8][32]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(UPtMa)
tgX=UPtMa
if UPtMa then
task.spawn(function()
while tgX do
local QXGi=LocalPlayer.Character
local GmT=QXGi and QXGi:FindFirstChildOfClass((_Nel[8][33]))
local CxGA=QXGi and QXGi:FindFirstChild((_Nel[8][34]))
if GmT and CxGA and GmT.MoveDirection.Magnitude>(0x11b-0x11b)then
pcall(function()
CxGA.CFrame=CxGA.CFrame+(GmT.MoveDirection*(l7K-(0x8*0x2+0x0))*(0.05+0x1-0x1))
end)
end
RunService.RenderStepped:Wait()
end
end)
end
end
})
local yzv1=nil
Vgjs5:Toggle({
Title=(_Nel[8][35]),
Desc="",
Value=((2<1)),
Callback=function(Q969)
getgenv().Jump=Q969
if yzv1 then yzv1:Disconnect();jump_Ys=nil end
if getgenv().Jump then
yzv1=UserInputService.JumpRequest:Connect(function()
local _RZx=LocalPlayer.Character
if _RZx and _RZx:FindFirstChild((_Nel[8][36]))then
_RZx.Humanoid:ChangeState((_Nel[8][37]))
end
end)
end
end
})
