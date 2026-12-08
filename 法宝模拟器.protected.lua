--[[ This file is protected by ylw ]]
local kh={}
kh[1],kh[2],kh[3]=string.byte,string.char,table.concat
kh[4]=(function()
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
kh[6]=function(s)
local h=0
for i=1,#s do h=(h*131+kh[1](s,i))%0x100000000 end
return h%0x100000000
end
kh[5]={}
do local t="ezWtXsVqDfAcbGYR" for i=1,#t do kh[5][kh[1](t,i)]=i-1 end end
kh[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=kh[2](kh[4](kh[5][kh[1](s,i*2-1)]*16+kh[5][kh[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=kh[2]((kh[5][kh[1](s,i*2-1)]*16+kh[5][kh[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=kh[4](kh[5][kh[1](s,i*2-1)]*16+kh[5][kh[1](s,i*2)],(k*j)%256) o[j]=kh[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=kh[2]((kh[5][kh[1](s,i*2-1)]*16+kh[5][kh[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=kh[2](kh[4](kh[5][kh[1](s,i*2-1)]*16+kh[5][kh[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=kh[5][kh[1](s,i*2-1)]*16+kh[5][kh[1](s,i*2)] o[j]=kh[2]((255-((e-(k+j*9)%256))%256)) end
end
return kh[3](o)
end
kh[8]={((kh[7]("bYGsGebqbsDqqqqWcefAAcsGfzDYfXDtDcqtDzqAVqVRscVWsbsGXfXGXYettttAttRezs",(0x95),4)) .. (kh[7]("bcGAbDbYDtqYqfqWVcVDAVfXfefDXRDtqcqWqeqAtzVAsfsbsbzDszXeXtXtRYtRtYts",(0x95),4))),((kh[7]("tVXAXfXzRVWAtz",(0x11),4))),((kh[7]("AqftfAfs",(0x19),2))),((kh[7]("GfsqYtssAGtc",(0x1d),3))),((kh[7]("AAAGGGDYDWqGDG",(0xd1),6))),((kh[7]("sqXXeDtsXzWGtWWezqGDGzGseqRGRARtYe",(0x71),2)) .. (kh[7]("sAzeXftXtsWRYGYDYzGAzfeqeGRWGRAYYs",(0x71),2)) .. (kh[7]("szXWXqeWtRWfzRzbzDGDzsezRfRRcsRVGf",(0x71),2)) .. (kh[7]("XqXstcXWtDtttsWVzXeDeqeWRsRAYRAYYV",(0x71),2)) .. (kh[7]("XRXRXAezesRqRzYbYXYzGcGebXbtcRcVAf",(0x71),2))),((kh[7]("VYsYVVqA",(0xb6),6))),((kh[7]("zYWfeeVAYtbYbVRb",(0xa9),3))),((kh[7]("GXbRbsGDffAtfVfYfsVY",(0x89),1))),((kh[7]("WcXDAVAXtWAeGRXYYDYc",(0xbe),3))),((kh[7]("ectAzVzstARDRVbeGDGcAsAb",(0x3c),1))),((kh[7]("zeAfteXYDDXWbY",(0xa),3))),((kh[7]("bsAWcVbX",(0x90),5)) .. (kh[7]("ftDXbbDD",(0x90),5)) .. (kh[7]("DXbtDqfA",(0x90),5)) .. (kh[7]("bsfYfzbc",(0x90),5)) .. (kh[7]("AGDR",(0x90),5))),((kh[7]("feAYfDAXDYfADX",(0x8e),4))),((kh[7]("RsAsDbRfczcRbtDeDAbDcAAcGWAtfs",(0x8),5))),((kh[7]("DfDWfzDADtqbsW",(0x28),2))),((kh[7]("fcqDRsefAYGDYYfVYVYzqbbsfWVz",(0x3e),6))),((kh[7]("cVVeAVVeAAYDYfYb",(0xbe),3))),((kh[7]("YzGGGVbGcAcXfD",(0x6e),2))),((kh[7]("GYYtAYbsbcbzDY",(0x44),2))),((kh[7]("bfbbWzGVXAsYfz",(0xe4),3)) .. (kh[7]("efcYDWYVcAYRAe",(0xe4),3)) .. (kh[7]("ttfqtAYRGW",(0xe4),3))),((kh[7]("GfXReqWsYqDbqRVWestqfcAAWYbzzt",(0x7d),3))),((kh[7]("VWVzsXsWtR",(0xc),4))),((kh[7]("GGqqfsbcVcDXcGscVeAYXtVD",(0x6),4))),((kh[7]("ebDDVeAeGzeccDsqfWttzYcG",(0x33),3)))}
do
local ok3,b=pcall(function() return kh[1]("A",1)==65 and kh[2](66)=="B" and kh[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x2fca) end
end
kh[10]={"aadceb8c06271c84c953ad1d4","371f0b621c50938e03","959e0d09a1b0d557e491f","1eba815417fc70755de962285"}
if kh[6](kh[10][1])~=1088409462 or kh[6](kh[10][2])~=3805331818 or kh[6](kh[10][3])~=804326861 or kh[6](kh[10][4])~=3060953247 then error(0x3fcc) end
kh[11]=loadstring or load
local ykNme=(kh[11])(game:HttpGet((kh[8][1])))()
if kh[6](kh[10][1])~=1088409462 then error(0xe891) end
local _USFtW=ykNme:CreateWindow({
Title=(kh[8][2]),
Icon=(kh[8][3]),
Author=(kh[8][4]),
Folder=(kh[8][5]),
Background=(kh[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x28c8-0x2684),((460+0x34a)-0x34a)),
Transparency=(0.0+0x1-0x1),
Theme=(kh[8][7]),
SideBarWidth=((200+0x7c)-0x7c),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if kh[6](kh[10][2])~=3805331818 then error(0xf2b3) end
local _A9H2=_USFtW.UIElements.Main
if _A9H2 then
local fyuL5=Instance.new((kh[8][8]))
if kh[6](kh[10][3])~=804326861 then error(0x7515) end
fyuL5.Name=(kh[8][9])
if(((892*1250+1)%34)>=0x22)then end
fyuL5.Thickness=(1.5*1.0)
if(((620*3451+5)%14)==0xb)then end
fyuL5.Color=Color3.fromRGB((0x221-0x1e5),(0x4*0x25+0x2),((255+0xdc)-0xdc))
fyuL5.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((3270*703+3)%92)==0x24)then end
local _mJvIt=Instance.new((kh[8][10]))
if(((1472*2589+3)%78)==0x23)then end
_mJvIt.Name=(kh[8][11])
if(((2532*2490+3)%95)>=0x5f)then end
_mJvIt.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x16*0x2+0x9c),((235+0x159)-0x159),(0x23*0x7+0xa))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x5*0x18+0x0),(0x36*0x2+0x52),(0x41*0x2+0x7d))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x9*0x2+0x16),((130+0x222)-0x222),(0x35*0x2+0x95))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x190-0x17c),(0x18*0x2+0x16),(0x1130-0x1068))),
ColorSequenceKeypoint.new((0x59-0x58),Color3.fromRGB((0x8*0x1+0x0),(0x2*0xa+0x0),((60+0x34d)-0x34d)))
})
if kh[6](kh[10][4])~=3060953247 then error(0x466f) end
_mJvIt.Enabled=((not(0x1==0x0)))
_mJvIt.Offset=Vector2.new((0x0-0x0),(0x0-0x0))
fyuL5.Parent=_A9H2
if kh[6](kh[10][1])~=1088409462 then error(0xa108) end
_mJvIt.Parent=fyuL5
if kh[6](kh[10][2])~=3805331818 then error(0x8ccf) end
task.spawn(function()
local koeN2=(0x3*0x2+0x22)
while _A9H2 and _A9H2.Parent do
task.wait((0.01+0x1-0x1))
_mJvIt.Rotation=(_mJvIt.Rotation+koeN2*(0.1*1.0))%((360+0xff)-0xff)
end
end)
end
_USFtW:EditOpenButton({
Title=(kh[8][12]),
Icon="",
CornerRadius=UDim.new((0x55-0x55),(0x8*0x2+0x0)),
StrokeThickness=((2+0x128)-0x128),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x126-0x126),Color3.fromRGB(((200+0x8e)-0x8e),(0x30*0x2+0x8b),(0x7b*0x2+0x9))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x28*0x2+0xa),(0xaa0-0x9f6),(0x25*0x6+0x21))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x15*0x1+0x9),(0x3aa-0x33c),(0x2d4-0x1d5))),
ColorSequenceKeypoint.new((0xd7-0xd6),Color3.fromRGB((0x266-0x25c),((30+0x199)-0x199),(0x260-0x210)))
}),
Draggable=((0x0==0x0)),
})
_USFtW:Tag({
Title=(kh[8][13]),
Color=Color3.fromHex((kh[8][14]))
})
_USFtW:Tag({
Title=(kh[8][15]),
Color=Color3.fromHex((kh[8][16]))
})
if(((3855*3242+5)%35)==0x9)then end
_USFtW:Tag({
Title=(kh[8][17])..os.date((kh[8][18])),
Color=Color3.fromHex((kh[8][19]))
})
_G.farmNearest=((0x0==0x1))
if kh[6](kh[10][3])~=804326861 then error(0x6603) end
_G.autoCollect=(((1+1)==0x1))
local tHYm=game.Players.LocalPlayer.Character.HumanoidRootPart
function getNear()
if kh[6](kh[10][4])~=3060953247 then error(0x6770) end
local ga8A
local _W7M=math.huge
for w5jxQ,_hK6I in pairs(workspace.Fight.ClientChests:GetChildren())do
local PpJKh=(tHYm.Position-_hK6I.Root.Position).Magnitude
if PpJKh<_W7M then
ga8A=_hK6I
_W7M=PpJKh
end
end
if(((2634*1761+3)%68)==0x1d)then end
return ga8A
end
local function L1IgD()
if kh[6](kh[10][1])~=1088409462 then error(0x110a) end
return game:GetService((kh[8][20])):FindFirstChild((kh[8][21]))
end
if(((2768*1396+2)%85)==0x19)then end
local function _ZIzEL()
if kh[6](kh[10][2])~=3805331818 then error(0xb220) end
local bK0Ol=L1IgD()
if(((3811*3564+6)%35)==0xe)then end
if bK0Ol then
bK0Ol.Enabled=not bK0Ol.Enabled
end
end
if(((3722*1773+3)%48)==0x17)then end
local _atkn=_USFtW:Tab({
Title=(kh[8][22]),
Icon=(kh[8][23]),
})
if(((2255*1950+4)%12)>=0xc)then end
_atkn:Toggle({
Title=(kh[8][24]),
Desc="",
Value=((2<1)),
Callback=function(_UMh)
_G.farmNearest=_UMh
spawn(function()
while task.wait()do
if not _G.farmNearest then break end
pcall(function()
local THoig=getNear()
if THoig and THoig.Root then
tHYm.CFrame=THoig.Root.CFrame*CFrame.new((0x0-0x0),(0x12f-0x12f),(0xc8-0xbe))
wait((0.2*1.0))
workspace.Fight.Events.FightAttack:InvokeServer(((0+0x45)-0x45),THoig.Name)
repeat
task.wait()
tHYm.CFrame=THoig.Root.CFrame*CFrame.new((0x2a9-0x2a9),(0x259-0x259),(0x67-0x5d))
until THoig.Root==nil or not _G.farmNearest
end
end)
end
end)
end
})
_atkn:Toggle({
Title=(kh[8][25]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_HPm)
_G.autoCollect=_HPm
spawn(function()
while task.wait()do
if not _G.autoCollect then break end
for Wm7,_ZylIG in pairs(workspace.Rewards:GetChildren())do
if _ZylIG then
_ZylIG.CFrame=tHYm.CFrame
end
end
end
end)
end
})
