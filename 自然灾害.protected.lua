--[[ This file is protected by ylw ]]
local r1B={}
r1B[1],r1B[2],r1B[3]=string.byte,string.char,table.concat
r1B[4]=(function()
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
r1B[6]=function(s)
local h=0
for i=1,#s do h=(h*131+r1B[1](s,i))%0x100000000 end
return h%0x100000000
end
r1B[5]={}
do local t="GeqWXRtczfAsVbYD" for i=1,#t do r1B[5][r1B[1](t,i)]=i-1 end end
r1B[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=r1B[2](r1B[4](r1B[5][r1B[1](s,i*2-1)]*16+r1B[5][r1B[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=r1B[2]((r1B[5][r1B[1](s,i*2-1)]*16+r1B[5][r1B[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=r1B[4](r1B[5][r1B[1](s,i*2-1)]*16+r1B[5][r1B[1](s,i*2)],(k*j)%256) o[j]=r1B[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=r1B[2]((r1B[5][r1B[1](s,i*2-1)]*16+r1B[5][r1B[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=r1B[2](r1B[4](r1B[5][r1B[1](s,i*2-1)]*16+r1B[5][r1B[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=r1B[5][r1B[1](s,i*2-1)]*16+r1B[5][r1B[1](s,i*2)] o[j]=r1B[2]((255-((e-(k+j*9)%256))%256)) end
end
return r1B[3](o)
end
r1B[8]={((r1B[7]("feqAcActtqVAssWtDqWDAAbtVqYDVAXceWWYssXtbWDYXADqfWAYAsfqVtAsYsscVWeDAA",(0x2c),3)) .. (r1B[7]("fDqsVcstVYtAVtcqzAAAstYqeYtYXcGqGYsAXtttRDRAXtVWXARYfqqcesVDVcXqVDcA",(0x2c),3))),((r1B[7]("RzXXXcRbtzGVGc",(0x7),1))),((r1B[7]("zXzbtYtA",(0xe4),1))),((r1B[7]("VqbXctVAszsY",(0x9b),4))),((r1B[7]("WXqeYeqGeVeeDe",(0x9e),2))),((r1B[7]("VcDfYYYRbVzbzDcfzXzcAzteRtRfzRXzqVWGesebetXRWVqzYtYGbWVAVb",(0x2d),6)) .. (r1B[7]("VVVesYAfAXbRzbzfzzcWAzRsteRsXYXqcqqRqfqeGsXRDXGeYcqebzbbVV",(0x2d),6)) .. (r1B[7]("szAzfbbtVqVGstAsAWftzVzczWcXtzteRYqcefeWDVDtYsbfbzbAbt",(0x2d),6))),((r1B[7]("XcRDtsRD",(0xf8),4))),((r1B[7]("zcctcsfcfGzzcDcX",(0xc9),4))),((r1B[7]("bcVzssADAXsVAezzzzAf",(0xe3),6))),((r1B[7]("YsAzAtGXcqVGRDtYqzGs",(0x5e),3))),((r1B[7]("DcbXVYbsztstAtAYAXsRsbAq",(0x59),5))),((r1B[7]("eWqcqteYbWGcGY",(0x34),4))),((r1B[7]("YccYGbsGfq",(0xfc),3)) .. (r1B[7]("sqzAsYAtbt",(0xfc),3)) .. (r1B[7]("tccsfAfWet",(0xfc),3)) .. (r1B[7]("tYeGzq",(0xfc),3))),((r1B[7]("XWqsXDVeAeYcfs",(0x53),1))),((r1B[7]("DWGzAqDbqzWXGDWtYtezsXtz",(0xe6),3))),((r1B[7]("seccRqfVbYezGV",(0x3e),3))),((r1B[7]("eDWqARzeVVfqtVsXRXXffYXRtzzf",(0x9d),2))),((r1B[7]("WXtARfeGXDWYGfWX",(0x51),6))),((r1B[7]("cVRARqqsqYqsWW",(0xae),5))),((r1B[7]("RcXscWGeccstYAfsffbeYDDb",(0xb2),1))),((r1B[7]("cztDbRRARG",(0xd6),3))),((r1B[7]("AzXqtGftWtXDzARqWA",(0x3b),4))),((r1B[7]("RRXbbsesDtVR",(0xa1),6)) .. (r1B[7]("XbeDbDGsqAVX",(0xa1),6)) .. (r1B[7]("XfeGYGeWqbVX",(0xa1),6)) .. (r1B[7]("GbDRVq",(0xa1),6))),((r1B[7]("GXGfGAbt",(0x87),2)) .. (r1B[7]("GcGRGXDV",(0x87),2)) .. (r1B[7]("ecGsGXYG",(0x87),2)) .. (r1B[7]("ecGYDtbY",(0x87),2))),((r1B[7]("sqYsDsfVqbWbXcWWGVqVXbRb",(0x47),1))),((r1B[7]("bDzRbXVetfsWszRecXzeWRRRcqes",(0xf9),6)) .. (r1B[7]("VsVccqVtsXRfzDzfWYzczfqXcq",(0xf9),6))),((r1B[7]("bDXbfDRAesXzDs",(0x2f),3))),((r1B[7]("GVGeDYGtYzbGVVbVsfsDVA",(0xf),6))),((r1B[7]("RARYtbqYcscAWRtVRbWqcVtVGsRWRf",(0xde),5))),((r1B[7]("zXtGGAWcYeXs",(0x15),3)) .. (r1B[7]("WRtqWAbcqWXs",(0x15),3)) .. (r1B[7]("zXfeGAeRDWzs",(0x15),3)) .. (r1B[7]("VtbWqAAtfGts",(0x15),3))),((r1B[7]("qbqseeefqfDADYYtDGDe",(0x40),6))),((r1B[7]("zbbYzDzRVtcYtVsRtRXtfV",(0xb0),2)) .. (r1B[7]("ztfqbRXWfXzzszcGzeAqcX",(0xb0),2)) .. (r1B[7]("RWfbAcVRtWzGsWqVWWef",(0xb0),2))),((r1B[7]("fzqRWYteeqqA",(0xbe),5)) .. (r1B[7]("ffeWeetGesWW",(0xbe),5)) .. (r1B[7]("fsWYqetbqRWb",(0xbe),5)) .. (r1B[7]("fcGteDtYecqq",(0xbe),5))),((r1B[7]("RGXfWceR",(0xc8),2)) .. (r1B[7]("XRXAWceW",(0xc8),2)) .. (r1B[7]("XcWGWsWt",(0xc8),2)) .. (r1B[7]("RzXbWDXe",(0xc8),2))),((r1B[7]("VGsAfDARVGVqfReA",(0x18),1)) .. (r1B[7]("febsfVVqsGDbbftt",(0x18),1)) .. (r1B[7]("fcAsbADVVezGYfWX",(0x18),1))),((r1B[7]("eWVYbbGtsescDW",(0xcf),4)) .. (r1B[7]("bGbGGzVbAVDAfc",(0xcf),4)) .. (r1B[7]("YRGbscARRDtzRc",(0xcf),4))),((r1B[7]("zDstzYzYcstDtfXVcqWcqt",(0xc0),1))),((r1B[7]("qGGsWGGeDWYbbDDcbbVAVYbW",(0x1e),6))),((r1B[7]("DDsYeVVVsGGXfffeDWAWszbf",(0xee),2))),((r1B[7]("DXDebRbAbqAtsqfe",(0x7a),1))),((r1B[7]("VbfGzDbssRsfbYstDeAebsDAAzVsYb",(0x13),5))),((r1B[7]("zcYRbbtsAsztRR",(0x31),6)) .. (r1B[7]("bXzeAbszttzDsq",(0x31),6)) .. (r1B[7]("VeVqczAcfWRYcs",(0x31),6))),((r1B[7]("cYRzYWRY",(0xda),3)) .. (r1B[7]("qYezXqWV",(0xda),3)) .. (r1B[7]("qDczXqDD",(0xda),3)) .. (r1B[7]("qDAfAqbD",(0xda),3))),((r1B[7]("sAfARYAsAfXqtcRYqc",(0x5),6))),((r1B[7]("qqtDXGGXcAzt",(0xb9),1)) .. (r1B[7]("qYRXRWGsXqsD",(0xb9),1)) .. (r1B[7]("qGRstDGzXzfV",(0xb9),1))),((r1B[7]("ztcYYtbYctRYYcRV",(0xd8),3)) .. (r1B[7]("zcVDGtWbqccYXtDb",(0xd8),3))),((r1B[7]("cXXRqbttGfqVRcGYDV",(0x6b),4))),((r1B[7]("zGYqfqAcVz",(0xdd),2)) .. (r1B[7]("YXAVcfbWtR",(0xdd),2)) .. (r1B[7]("sRztbcfqfY",(0xdd),2)) .. (r1B[7]("ztzVVf",(0xdd),2))),((r1B[7]("qYWWWXGG",(0xb1),2)) .. (r1B[7]("WeqDqYqt",(0xb1),2)) .. (r1B[7]("XeWRqYGA",(0xb1),2)) .. (r1B[7]("XeWzqGGz",(0xb1),2)))}
do
local ok3,b=pcall(function() return r1B[1]("A",1)==65 and r1B[2](66)=="B" and r1B[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xf6c1) end
end
r1B[10]={"afce4c9e09caa4491b6aae","982d54e74302c21de768267aa7","5fbb5b1142077d691c1565","71867be4932f0b3127ae2ef9ecc3","667ce4a1f296b97e64a897cef0","7e97459ca96db8f214dff7f6e"}
if r1B[6](r1B[10][1])~=390108581 or r1B[6](r1B[10][2])~=4031531917 or r1B[6](r1B[10][3])~=449914576 or r1B[6](r1B[10][4])~=1621068149 or r1B[6](r1B[10][5])~=2122432264 or r1B[6](r1B[10][6])~=2233194744 then error(0x3cc2) end
r1B[11]=loadstring or load
local YXT14=(r1B[11])(game:HttpGet((r1B[8][1])))()
local YId=YXT14:CreateWindow({
Title=(r1B[8][2]),
Icon=(r1B[8][3]),
Author=(r1B[8][4]),
Folder=(r1B[8][5]),
Background=(r1B[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x9*0x2+0x232),(0x564-0x398)),
Transparency=(0.0+0x1-0x1),
Theme=(r1B[8][7]),
SideBarWidth=((200+0x2b7)-0x2b7),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local iSPO=YId.UIElements.Main
if iSPO then
local _Yqp=Instance.new((r1B[8][8]))
if r1B[6](r1B[10][1])~=390108581 then error(0x516e) end
_Yqp.Name=(r1B[8][9])
_Yqp.Thickness=(1.5*1.0)
if(((2274*615+2)%97)==0x19)then end
_Yqp.Color=Color3.fromRGB(((60+0x42)-0x42),(0x708-0x672),((255+0x221)-0x221))
_Yqp.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if r1B[6](r1B[10][2])~=4031531917 then error(0x5e09) end
local t6cq6=Instance.new((r1B[8][10]))
t6cq6.Name=(r1B[8][11])
t6cq6.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xfa-0xfa),Color3.fromRGB(((200+0x34d)-0x34d),(0x1347-0x125c),(0x14*0xc+0xf))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x366-0x2ee),(0xd8-0x1a),(0x408-0x309))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x258-0x230),(0x134c-0x12ca),(0x23*0x7+0xa))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x9*0x2+0x2),(0x9*0x2+0x34),(0xb*0x2+0xb2))),
ColorSequenceKeypoint.new((0x242-0x241),Color3.fromRGB((0x5*0x1+0x3),(0x29-0x15),(0x3*0x14+0x0)))
})
t6cq6.Enabled=((1<2))
if r1B[6](r1B[10][3])~=449914576 then error(0x3214) end
t6cq6.Offset=Vector2.new(((0+0x322)-0x322),(0x369-0x369))
_Yqp.Parent=iSPO
if(((3547*2017+1)%39)>=0x27)then end
t6cq6.Parent=_Yqp
if r1B[6](r1B[10][4])~=1621068149 then error(0x56e5) end
task.spawn(function()
local _zkqx=((40+0x2bd)-0x2bd)
while iSPO and iSPO.Parent do
task.wait((0.01*1.0))
t6cq6.Rotation=(t6cq6.Rotation+_zkqx*(0.1*1.0))%(0x14*0x2+0x140)
end
end)
end
YId:EditOpenButton({
Title=(r1B[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0xb9)-0xb9),((16+0x21b)-0x21b)),
StrokeThickness=(0x22b-0x229),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x22f-0x22f),Color3.fromRGB((0x9*0x2+0xb6),(0x8*0x1d+0x3),(0x1ce3-0x1be4))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB(((90+0xa0)-0xa0),((170+0x11f)-0x11f),(0x8f7-0x7f8))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x1ca-0x1ac),(0x31*0x2+0xc),(0x19e6-0x18e7))),
ColorSequenceKeypoint.new((0x158-0x157),Color3.fromRGB(((10+0x210)-0x210),(0x142-0x124),(0x16*0x3+0xe)))
}),
Draggable=((0x0==0x0)),
})
if(((1847*2669+6)%21)>=0x15)then end
YId:Tag({
Title=(r1B[8][13]),
Color=Color3.fromHex((r1B[8][14]))
})
YId:Tag({
Title=(r1B[8][15]),
Color=Color3.fromHex((r1B[8][16]))
})
YId:Tag({
Title=(r1B[8][17])..os.date((r1B[8][18])),
Color=Color3.fromHex((r1B[8][19]))
})
local JZmt=YId:Tab({
Title=(r1B[8][20]),
Icon=(r1B[8][21]),
})
if r1B[6](r1B[10][5])~=2122432264 then error(0x9af5) end
JZmt:Toggle({
Title=(r1B[8][22]),
Desc=(r1B[8][23]),
Value=(((0x1-0x1)==0x2)),
Callback=function(slx4)
_G.autowinfarm=slx4
spawn(function()
while _G.autowinfarm do
task.wait((0.1*1.0))
local mCHp=game.Players.LocalPlayer.Character
if mCHp and mCHp:FindFirstChild((r1B[8][24]))then
mCHp.HumanoidRootPart.CFrame=CFrame.new(-(0xa24-0x938),(0x256-0x1a2),(0xb*0x2+0x152))
end
end
end)
end
})
if(((3589*53+6)%59)==0xc)then end
JZmt:Toggle({
Title=(r1B[8][25]),
Desc=(r1B[8][26]),
Value=((2<1)),
Callback=function(TgT)
local _qFNV=game.Players.LocalPlayer.PlayerGui:FindFirstChild((r1B[8][27]))
if _qFNV and _qFNV:FindFirstChild((r1B[8][28]))then
_qFNV.MapVotePage.Visible=TgT
end
end
})
if r1B[6](r1B[10][6])~=2233194744 then error(0xbfc1) end
JZmt:Toggle({
Title=(r1B[8][29]),
Desc=(r1B[8][30]),
Value=((0x0==0x1)),
Callback=function(G1SXF)
local YCuBf=game.Workspace:FindFirstChild((r1B[8][31]))
if YCuBf then
YCuBf.CanCollide=G1SXF
YCuBf.Size=G1SXF and Vector3.new((0x7*0x2ca+0x2),(0x1e-0x1d),(0x69a*0x2+0x654))or Vector3.new(((10+0x35)-0x35),(0x30c-0x30b),(0x3*0x2+0x4))
end
end
})
if r1B[6](r1B[10][1])~=390108581 then error(0xb744) end
JZmt:Toggle({
Title=(r1B[8][32]),
Desc=(r1B[8][33]),
Value=((2<1)),
Callback=function(TAEc6)
_G.NoFallDamage=TAEc6
spawn(function()
while _G.NoFallDamage do
task.wait((0.5+0x0))
local foln=game.Players.LocalPlayer.Character
if foln then
local E8Ysj=foln:FindFirstChild((r1B[8][34]))
if E8Ysj then E8Ysj:Destroy()end
end
end
end)
end
})
if(((1904*1227+5)%48)==0x19)then end
JZmt:Button({
Title=(r1B[8][35]),
Desc=(r1B[8][36]),
Callback=function()
local CQgEA=game.Players.LocalPlayer
local _FUr=CQgEA.PlayerGui
local GUTOl=_FUr:FindFirstChild((r1B[8][37]))
local l5HlD=_FUr:FindFirstChild((r1B[8][38]))
if GUTOl then GUTOl:Destroy()end
if l5HlD then l5HlD:Destroy()end
end
})
if r1B[6](r1B[10][2])~=4031531917 then error(0xc7f3) end
local Od9Le=YId:Tab({
Title=(r1B[8][39]),
Icon=(r1B[8][40]),
})
Od9Le:Button({
Title=(r1B[8][41]),
Desc=(r1B[8][42]),
Callback=function()
local _GbWPQ=game.Players.LocalPlayer.Character
if _GbWPQ and _GbWPQ:FindFirstChild((r1B[8][43]))then
_GbWPQ.HumanoidRootPart.CFrame=CFrame.new(-(115.828506*1.0),(65.4863434*1.0),(18.8461514*1.0))
end
end
})
Od9Le:Button({
Title=(r1B[8][44]),
Desc=(r1B[8][45]),
Callback=function()
local czhl0=game.Players.LocalPlayer.Character
if czhl0 and czhl0:FindFirstChild((r1B[8][46]))then
czhl0.HumanoidRootPart.CFrame=CFrame.new(-(83.5+0x1-0x1),(38.5+0x0),-(27.5+0x1-0x1))
end
end
})
if r1B[6](r1B[10][3])~=449914576 then error(0x7580) end
Od9Le:Button({
Title=(r1B[8][47]),
Desc=(r1B[8][48]),
Callback=function()
local rExOG=game.Players.LocalPlayer.Character
if rExOG and rExOG:FindFirstChild((r1B[8][49]))then
rExOG.HumanoidRootPart.CFrame=CFrame.new(-(0x11*0x10+0x8),(0x42*0x2+0x26),(0x25f-0x10a))
end
end
})
