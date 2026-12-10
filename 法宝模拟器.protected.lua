--[[ This file is protected by ylw ]]
local _uK={}
_uK[1],_uK[2],_uK[3]=string.byte,string.char,table.concat
_uK[4]=(function()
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
_uK[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_uK[1](s,i))%0x100000000 end
return h%0x100000000
end
_uK[5]={}
do local t="YqAXRDfeVbtGWzsc" for i=1,#t do _uK[5][_uK[1](t,i)]=i-1 end end
_uK[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_uK[2](_uK[4](_uK[5][_uK[1](s,i*2-1)]*16+_uK[5][_uK[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_uK[2]((_uK[5][_uK[1](s,i*2-1)]*16+_uK[5][_uK[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_uK[4](_uK[5][_uK[1](s,i*2-1)]*16+_uK[5][_uK[1](s,i*2)],(k*j)%256) o[j]=_uK[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_uK[2]((_uK[5][_uK[1](s,i*2-1)]*16+_uK[5][_uK[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_uK[2](_uK[4](_uK[5][_uK[1](s,i*2-1)]*16+_uK[5][_uK[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_uK[5][_uK[1](s,i*2-1)]*16+_uK[5][_uK[1](s,i*2)] o[j]=_uK[2]((255-((e-(k+j*9)%256))%256)) end
end
return _uK[3](o)
end
_uK[8]={((_uK[7]("bAeXfYDqDzYqfeetqYYsYGtecqWtWRzDGcGDbqVAbGebeG",(0xed),1)) .. (_uK[7]("bDfbfYRRRYRcffXfYzYADXzYcXztzWWtcGsfzDzszXARft",(0xed),1)) .. (_uK[7]("bcfqfeYsRfDsAbXqqqRYqqsVccWzbczYtGGsVtzcVteXfW",(0xed),1))),((_uK[7]("bqVDVtVYWbGDVt",(0x6d),5))),((_uK[7]("YccGYAcz",(0x81),2))),((_uK[7]("RfXRXtztAWYs",(0xa5),2))),((_uK[7]("AYAXDXYRcVcXYX",(0x47),6))),((_uK[7]("bVbGWeVtfseADzDcDVVeesftAVAAqDYWYc",(0x6f),6)) .. (_uK[7]("bDWcVfVGeteYtAbeVsVDXfXVAAAzXYDqYt",(0x6f),6)) .. (_uK[7]("bsbzVVGzeYefeYfXDeVeXtXsXfAYDtYbqf",(0x6f),6)) .. (_uK[7]("tVbtbRezeefWDtDbDGDeRVXzXtADAYDqYb",(0x6f),6)) .. (_uK[7]("tYbYVDGstttVbsbXVGeseRfcfGDWDYRbRf",(0x6f),6))),((_uK[7]("qWYRYYqR",(0x4b),1))),((_uK[7]("XGXAzGsqzYWYzetW",(0x61),1))),((_uK[7]("ebARAYYeXWYVcGcbWVzD",(0x2e),1))),((_uK[7]("sssqzqWsWAGVWAbYVGbY",(0x34),2))),((_uK[7]("zAcecGsfWXsbzXzqzqWVWWWz",(0x6b),4))),((_uK[7]("XVRWRGRXcVAWXX",(0xf),4))),((_uK[7]("qceVfYst",(0x7b),5)) .. (_uK[7]("RbDsqttf",(0x7b),5)) .. (_uK[7]("DsqbDqGR",(0x7b),5)) .. (_uK[7]("qcRRResD",(0x7b),5)) .. (_uK[7]("eeDD",(0x7b),5))),((_uK[7]("cAbAsAbWsVtfzf",(0xe7),5))),((_uK[7]("sztGGYzebqzqGcWszAffYfYDRAAzfb",(0xfe),1))),((_uK[7]("DzAcbstWcAYYYY",(0x32),3))),((_uK[7]("zVtGeWWbfVfeGGfeVqtcDVeYcqzA",(0x8),4))),((_uK[7]("csAzcWscXAszsYqt",(0x22),4))),((_uK[7]("WtWsXRDXDVfceD",(0xdc),1))),((_uK[7]("sAzcsVsfsXAszV",(0xec),3))),((_uK[7]("DtebezeARWDDRY",(0x85),5)) .. (_uK[7]("RbfAeAeqefeARW",(0x85),5)) .. (_uK[7]("fsfAetfffz",(0x85),5))),((_uK[7]("WbWcetGeWADsbtVtRXVXfbAbeYRbYz",(0xeb),6))),((_uK[7]("WzGfGYbcbt",(0x5),6))),((_uK[7]("cscGXRGzbfbfYbWDGV",(0xc6),3)) .. (_uK[7]("WWWVXRzzeRfffbzRbV",(0xc6),3))),((_uK[7]("VGbYVReWVVDsfqDbRsDW",(0xa6),6))),((_uK[7]("WeAfbfRfGDYeVfGfqffD",(0x40),3))),((_uK[7]("YDzRXXzbWVqszbGRYVWfbWcf",(0x7),2))),((_uK[7]("GVfzRfGetbVtfARRtsDsVYeA",(0xfc),3)))}
do
local ok3,b=pcall(function() return _uK[1]("A",1)==65 and _uK[2](66)=="B" and _uK[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x9a4e) end
end
_uK[10]={"734d9c36b9b44ff59baa09e","6075bce04dbfa2b6a","9f53633ccb8f1abb","79938058aac974281a5","e25f1a7f4a68e2bdb60"}
if _uK[6](_uK[10][1])~=1129896824 or _uK[6](_uK[10][2])~=19402836 or _uK[6](_uK[10][3])~=3276877489 or _uK[6](_uK[10][4])~=3940020801 or _uK[6](_uK[10][5])~=2013681017 then error(0x9f05) end
_uK[11]=loadstring or load
local sHJC=(_uK[11])(game:HttpGet((_uK[8][1])))()
if _uK[6](_uK[10][1])~=1129896824 then error(0x533e) end
local _aj1hq=sHJC:CreateWindow({
Title=(_uK[8][2]),
Icon=(_uK[8][3]),
Author=(_uK[8][4]),
Folder=(_uK[8][5]),
Background=(_uK[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x5a*0x2+0x190),(0x1590-0x13c4)),
Transparency=(0.0+0x0),
Theme=(_uK[8][7]),
SideBarWidth=(0x25*0x5+0xf),
ScrollBarEnabled=(((2-1)==0x1)),
})
if(((1585*600+2)%18)==0x3)then end
local bkn=_aj1hq.UIElements.Main
if(((1266*472+4)%20)==0x8)then end
if bkn then
local Zm7=Instance.new((_uK[8][8]))
if(((655*817+2)%65)==0x15)then end
Zm7.Name=(_uK[8][9])
Zm7.Thickness=(1.5+0x0)
if _uK[6](_uK[10][2])~=19402836 then error(0x7978) end
Zm7.Color=Color3.fromRGB((0x3fc-0x3c0),(0x1356-0x12c0),((255+0x2f3)-0x2f3))
Zm7.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local szS=Instance.new((_uK[8][10]))
if(((2037*1112+2)%17)==0x5)then end
szS.Name=(_uK[8][11])
if(((3760*3888+1)%48)>=0x30)then end
szS.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1f8-0x1f8),Color3.fromRGB((0x19*0x8+0x0),((235+0x1d0)-0x1d0),(0x62*0x2+0x3b))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x4b0-0x438),(0x14*0x9+0xa),((255+0xe7)-0xe7))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x1fa-0x1d2),((130+0x102)-0x102),(0x23*0x7+0xa))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x4*0x5+0x0),(0x1a4-0x15e),(0xa*0x14+0x0))),
ColorSequenceKeypoint.new((0x67-0x66),Color3.fromRGB((0x4*0x2+0x0),((20+0x186)-0x186),(0x330-0x2f4)))
})
szS.Enabled=((1<2))
if _uK[6](_uK[10][3])~=3276877489 then error(0x97b8) end
szS.Offset=Vector2.new((0x96-0x96),(0x1a0-0x1a0))
Zm7.Parent=bkn
if(((2924*1625+2)%39)>=0x27)then end
szS.Parent=Zm7
task.spawn(function()
local _lWeD=(0x320-0x2f8)
while bkn and bkn.Parent do
task.wait((0.01*1.0))
szS.Rotation=(szS.Rotation+_lWeD*(0.1+0x0))%((360+0x353)-0x353)
end
end)
end
if(((1817*1492+5)%25)==0xc)then end
_aj1hq:EditOpenButton({
Title=(_uK[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x26b)-0x26b),(0x8e-0x7e)),
StrokeThickness=(0x2ef-0x2ed),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x74-0x74),Color3.fromRGB((0x1a1-0xd9),(0x24*0x2+0xa3),(0x2*0x7f+0x1))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB(((90+0x11a)-0x11a),(0x4*0x2a+0x2),(0xa*0x19+0x5))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x1d*0x1+0x1),(0x5*0x16+0x0),(0x4e*0x2+0x63))),
ColorSequenceKeypoint.new((0x7-0x6),Color3.fromRGB((0xfa-0xf0),(0x8*0x3+0x6),(0x1e0-0x190)))
}),
Draggable=((0x0==0x0)),
})
_aj1hq:Tag({
Title=(_uK[8][13]),
Color=Color3.fromHex((_uK[8][14]))
})
_aj1hq:Tag({
Title=(_uK[8][15]),
Color=Color3.fromHex((_uK[8][16]))
})
_aj1hq:Tag({
Title=(_uK[8][17])..os.date((_uK[8][18])),
Color=Color3.fromHex((_uK[8][19]))
})
_G.farmNearest=((not(0x0==0x0)))
if _uK[6](_uK[10][4])~=3940020801 then error(0xa681) end
_G.autoCollect=((not(0x0==0x0)))
local Y6tC=game.Players.LocalPlayer.Character.HumanoidRootPart
function getNear()
if(((932*2217+5)%84)>=0x54)then end
local _XLaX
if _uK[6](_uK[10][5])~=2013681017 then error(0x9dad) end
local keW=math.huge
for JfS,jOSd in pairs(workspace.Fight.ClientChests:GetChildren())do
local yyKq=(Y6tC.Position-jOSd.Root.Position).Magnitude
if yyKq<keW then
_XLaX=jOSd
if _uK[6](_uK[10][1])~=1129896824 then error(0xefd0) end
keW=yyKq
end
end
if _uK[6](_uK[10][2])~=19402836 then error(0x2e8a) end
return _XLaX
end
if(((930*1835+3)%93)>=0x5d)then end
local function n7ssa()
if(((1684*2104+2)%47)==0x15)then end
return game:GetService((_uK[8][20])):FindFirstChild((_uK[8][21]))
end
if _uK[6](_uK[10][3])~=3276877489 then error(0x57b5) end
local function N6W()
if _uK[6](_uK[10][4])~=3940020801 then error(0x791c) end
local ivCZ=n7ssa()
if ivCZ then
ivCZ.Enabled=not ivCZ.Enabled
end
end
if(((3788*1391+3)%83)==0x1c)then end
local neJ=_aj1hq:Tab({
Title=(_uK[8][22]),
Icon=(_uK[8][23]),
})
neJ:Keybind({
Title=(_uK[8][24]),
Desc=(_uK[8][25]),
Value=(_uK[8][26]),
Callback=function(i4GLr)
_aj1hq:Toggle()
end,
})
if _uK[6](_uK[10][5])~=2013681017 then error(0x77ee) end
neJ:Toggle({
Title=(_uK[8][27]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(Z6t)
_G.farmNearest=Z6t
spawn(function()
while task.wait()do
if not _G.farmNearest then break end
pcall(function()
local tnp=getNear()
if tnp and tnp.Root then
Y6tC.CFrame=tnp.Root.CFrame*CFrame.new((0x0-0x0),((0+0x1fb)-0x1fb),(0x1dd-0x1d3))
wait((0.2+0x1-0x1))
workspace.Fight.Events.FightAttack:InvokeServer((0x40-0x40),tnp.Name)
repeat
task.wait()
Y6tC.CFrame=tnp.Root.CFrame*CFrame.new(((0+0x10a)-0x10a),(0x0-0x0),(0x9*0x1+0x1))
until tnp.Root==nil or not _G.farmNearest
end
end)
end
end)
end
})
if _uK[6](_uK[10][1])~=1129896824 then error(0xfdf0) end
neJ:Toggle({
Title=(_uK[8][28]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_shyy)
_G.autoCollect=_shyy
spawn(function()
while task.wait()do
if not _G.autoCollect then break end
for G48OY,_GpD24 in pairs(workspace.Rewards:GetChildren())do
if _GpD24 then
_GpD24.CFrame=Y6tC.CFrame
end
end
end
end)
end
})
