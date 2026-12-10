--[[ This file is protected by ylw ]]
local vn={}
vn[1],vn[2],vn[3]=string.byte,string.char,table.concat
vn[4]=(function()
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
vn[6]=function(s)
local h=0
for i=1,#s do h=(h*131+vn[1](s,i))%0x100000000 end
return h%0x100000000
end
vn[5]={}
do local t="qVYXzWeRDtAcbfsG" for i=1,#t do vn[5][vn[1](t,i)]=i-1 end end
vn[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=vn[2](vn[4](vn[5][vn[1](s,i*2-1)]*16+vn[5][vn[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=vn[2]((vn[5][vn[1](s,i*2-1)]*16+vn[5][vn[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=vn[4](vn[5][vn[1](s,i*2-1)]*16+vn[5][vn[1](s,i*2)],(k*j)%256) o[j]=vn[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=vn[2]((vn[5][vn[1](s,i*2-1)]*16+vn[5][vn[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=vn[2](vn[4](vn[5][vn[1](s,i*2-1)]*16+vn[5][vn[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=vn[5][vn[1](s,i*2-1)]*16+vn[5][vn[1](s,i*2)] o[j]=vn[2]((255-((e-(k+j*9)%256))%256)) end
end
return vn[3](o)
end
vn[8]={((vn[7]("sXsbfVbYbbGeGebtDVeVRAXzzqWfXWYeYsqAqqGVsAssbAftAfAzcDDzDXYARYRVzeVRVb",(0x7e),1)) .. (vn[7]("sssVbtbWDsGfsDbtfsYGRGRGzVzResYeXsqtVVGVAqGVbDfGAfGGcqDctseAXGeAWXzb",(0x7e),1))),((vn[7]("XbVDsXGVDzsDfc",(0x63),1))),((vn[7]("bGbDcWcf",(0xa1),4))),((vn[7]("GbGssDXDfesz",(0x3e),6))),((vn[7]("cXetRqzqVXVtYD",(0xf2),1))),((vn[7]("YGXeXVYDYesDfDfXqeqXqtGDqqsDAGfGsefGtbbVbDfR",(0x34),4)) .. (vn[7]("XXXtssstszffVXqfqqqtbzqYsbGfcqssfbfDsqtRbcbX",(0x34),4)) .. (vn[7]("YDYeXqsRYqqGVYVYbsqXqYGVGYscsqsqsestfcfzfYcG",(0x34),4)) .. (vn[7]("YcYVsssGsbszftftfDfYbtbWcscDcAAAsRsqfz",(0x34),4))),((vn[7]("bcGXsRGX",(0xc6),5))),((vn[7]("zYWXzsWzWVztzYzt",(0x8a),5))),((vn[7]("bfGssqGfbDsAfXbcbbbG",(0xc6),5))),((vn[7]("YRtefeqeseAesRAzRzAW",(0xf0),3))),((vn[7]("WsWVzVXsXYYDXYqqVRYqVqfG",(0x96),2))),((vn[7]("AeGWfYYeYeReWz",(0x90),3))),((vn[7]("RcVzYAesXVVs",(0x66),4)) .. (vn[7]("RAXzXYecYGXY",(0x66),4)) .. (vn[7]("RczDzXefqGYW",(0x66),4))),((vn[7]("DDAetqtbDetYRb",(0x96),4))),((vn[7]("sYAGctGetAtcGbcDcDbetGDq",(0x2),5))),((vn[7]("zeYsYfYDXRzzzR",(0x31),5))),((vn[7]("bDAWYYXefcqWVcbXVXqsAtGYcGDs",(0x6b),6))),((vn[7]("qGXsqfqqzXGsGVYc",(0x11),4))),((vn[7]("qGqcqzGcsDsYbe",(0x9c),2))),((vn[7]("RYXVDGXGYXRR",(0x8b),2))),((vn[7]("zRzfXeXqVGVA",(0x85),6))),((vn[7]("fbDzAqbseWefcbDszf",(0x6),4)) .. (vn[7]("fARWtsbfDcRXcbeVRq",(0x6),4))),((vn[7]("tcAWADcAAVDccXcRDRtq",(0xe3),5))),((vn[7]("XfVWssGsfRsXfWAXcVtq",(0x62),1))),((vn[7]("tttVRfDAeceGzb",(0xf5),2))),((vn[7]("WRWqzVYcYeYAXXqGGGVt",(0x63),6))),((vn[7]("fsGtfVfcbscAceDRtz",(0x7c),1))),((vn[7]("YXVVqtqAGzsWscfGGsGWsV",(0x39),5))),((vn[7]("eeecebXD",(0xe9),2)) .. (vn[7]("eteReeWs",(0xe9),2)) .. (vn[7]("RtefeezY",(0xe9),2)) .. (vn[7]("RtRqWDzq",(0xe9),2))),((vn[7]("bYsYbtfqfqAzcVDV",(0x7d),1)) .. (vn[7]("fDGDbcbWssAAAAtV",(0x7d),1))),((vn[7]("AbReeqeW",(0x7e),5))),((vn[7]("zXqbDeeqVAczRsqtRXqs",(0x1a),3))),((vn[7]("DAtWtcRteRRezVzVXcVGYsqeVcGXsz",(0xcd),1))),((vn[7]("VeVVqcqqGzqffcfRftbbbRAGAGAXcb",(0x4),6))),((vn[7]("tVAqAA",(0xb7),4))),((vn[7]("ecDDRDRzReRD",(0xdd),4))),((vn[7]("czfqcbcG",(0x9a),4))),((vn[7]("RVeDWqXDzezfXzqs",(0xc5),2))),((vn[7]("tqAbtDtc",(0xbe),4))),((vn[7]("WWRceszWRXzRWcWD",(0xa),5))),((vn[7]("VDqeqRszfsGAfAbV",(0x4d),1))),((vn[7]("RAzYYeXf",(0x1c),1))),((vn[7]("qRGVfe",(0x82),2))),((vn[7]("VzXGXGqeqRGzGbGsfc",(0x33),1))),((vn[7]("qAGRGcqRfVfGfesq",(0x27),6))),((vn[7]("eVYRYXXtVtVtGVszGDfDbz",(0x28),1))),((vn[7]("cffcfcfVfebe",(0x84),4))),((vn[7]("fRbs",(0xf7),6))),((vn[7]("cDcf",(0xc3),5))),((vn[7]("YRDt",(0x9a),3))),((vn[7]("VVqeGbGRGXbAsbsqbsbcbqbDcDczDc",(0x34),2))),((vn[7]("sqctqXVAYzVGAeqGbtAqVcYXzfGWsb",(0xe9),3))),((vn[7]("tetVDcDqRzDfWcWRWtzbzRYGYGYXXb",(0x84),6))),((vn[7]("VVqVVsVGfRGWfXfA",(0x46),1))),((vn[7]("YcbWsXVtctfYqsARAYGstccf",(0xb8),4))),((vn[7]("RXqfYceVqVVAWesGsAzesX",(0x70),4)) .. (vn[7]("XbecXDYsWbYssfzfGXqf",(0x70),4))),((vn[7]("tDGAYqRYYsVt",(0x63),1)) .. (vn[7]("ttGAqfRGYsqq",(0x63),1)) .. (vn[7]("tWbAXDRYYVqY",(0x63),1)) .. (vn[7]("ttsAYR",(0x63),1))),((vn[7]("WcXtRsbcqDqsAAWDtsXAVDcs",(0x30),3))),((vn[7]("GVbcVXcYAGGf",(0x11),2)) .. (vn[7]("bVbGVefbcXGs",(0x11),2)) .. (vn[7]("bAbcVWbXbfGf",(0x11),2)))}
do
local ok3,b=pcall(function() return vn[1]("A",1)==65 and vn[2](66)=="B" and vn[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc984) end
end
vn[10]={"bac19036fbef902da2f9","fc86fd536a532c6bd","508b2c77e4fcb9892e0649","dc4a96fd9c0871e","dcb3c440be35f1df3e","a10dffe9f587815434"}
if vn[6](vn[10][1])~=3885083209 or vn[6](vn[10][2])~=886499251 or vn[6](vn[10][3])~=1181247756 or vn[6](vn[10][4])~=1917863978 or vn[6](vn[10][5])~=1214888085 or vn[6](vn[10][6])~=1331809047 then error(0xe89c) end
vn[11]=loadstring or load
local XFO7=(vn[11])(game:HttpGet((vn[8][1])))()
local sB4R=XFO7:CreateWindow({
Title=(vn[8][2]),
Icon=(vn[8][3]),
Author=(vn[8][4]),
Folder=(vn[8][5]),
Background=(vn[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x15*0x1b+0xd),(0x5e*0x2+0x110)),
Transparency=(0.0*1.0),
Theme=(vn[8][7]),
SideBarWidth=(0x164-0x9c),
ScrollBarEnabled=((not(0x1==0x0))),
})
local _suVr=sB4R.UIElements.Main
if vn[6](vn[10][1])~=3885083209 then error(0x26b2) end
if _suVr then
local _Sz4Ii=Instance.new((vn[8][8]))
_Sz4Ii.Name=(vn[8][9])
_Sz4Ii.Thickness=(1.5+0x0)
if vn[6](vn[10][2])~=886499251 then error(0xf555) end
_Sz4Ii.Color=Color3.fromRGB((0x12*0x2+0x18),(0x37*0x2+0x28),(0x25da-0x24db))
_Sz4Ii.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if vn[6](vn[10][3])~=1181247756 then error(0x95e7) end
local ya74c=Instance.new((vn[8][10]))
ya74c.Name=(vn[8][11])
if vn[6](vn[10][4])~=1917863978 then error(0xe8d9) end
ya74c.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1f9-0x1f9),Color3.fromRGB((0x21c-0x154),(0x1347-0x125c),(0x112-0x13))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x14*0x2+0x50),(0x3b8-0x2fa),(0x1d*0x8+0x17))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x398-0x370),((130+0xad)-0xad),(0x209-0x10a))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB(((20+0x10d)-0x10d),((70+0x232)-0x232),(0x12c0-0x11f8))),
ColorSequenceKeypoint.new((0x41-0x40),Color3.fromRGB((0x4*0x2+0x0),(0x28a-0x276),(0x15*0x2+0x12)))
})
ya74c.Enabled=(((2-1)==0x1))
if vn[6](vn[10][5])~=1214888085 then error(0x3d0d) end
ya74c.Offset=Vector2.new((0xc0-0xc0),(0x13a-0x13a))
_Sz4Ii.Parent=_suVr
if(((988*2428+4)%20)==0xd)then end
ya74c.Parent=_Sz4Ii
if(((2707*3330+5)%75)>=0x4b)then end
task.spawn(function()
local _S41K=(0x10*0x2+0x8)
while _suVr and _suVr.Parent do
task.wait((0.01+0x1-0x1))
ya74c.Rotation=(ya74c.Rotation+_S41K*(0.1+0x1-0x1))%(0xaf*0x2+0xa)
end
end)
end
sB4R:EditOpenButton({
Title=(vn[8][12]),
Icon="",
CornerRadius=UDim.new((0xf6-0xf6),(0xe*0x1+0x2)),
StrokeThickness=(0x8b-0x89),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x32e-0x32e),Color3.fromRGB((0x221-0x159),(0x2bc-0x1d1),(0xaf5-0x9f6))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x2dc-0x282),(0x25*0x4+0x16),(0x37*0x2+0x91))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB(((30+0x326)-0x326),(0xabe-0xa50),(0x69*0x2+0x2d))),
ColorSequenceKeypoint.new((0x11-0x10),Color3.fromRGB((0x2*0x2+0x6),(0x3c-0x1e),((80+0x22)-0x22)))
}),
Draggable=((1<2)),
})
if vn[6](vn[10][6])~=1331809047 then error(0xc1c9) end
sB4R:Tag({
Title=(vn[8][13]),
Color=Color3.fromHex((vn[8][14]))
})
sB4R:Tag({
Title=(vn[8][15]),
Color=Color3.fromHex((vn[8][16]))
})
if(((1756*1225+1)%64)==0x17)then end
sB4R:Tag({
Title=(vn[8][17])..os.date((vn[8][18])),
Color=Color3.fromHex((vn[8][19]))
})
local WBA=sB4R:Tab({Title=(vn[8][20]),Icon=(vn[8][21])})
WBA:Keybind({
Title=(vn[8][22]),
Desc=(vn[8][23]),
Value=(vn[8][24]),
Callback=function(_wTKU)
sB4R:Toggle()
end,
})
local _uei8=game:GetService((vn[8][25]))
local px8KC=_uei8.LocalPlayer
local sQAz=game:GetService((vn[8][26]))
local DDVl=px8KC
if(((520*3110+4)%67)>=0x43)then end
local MXc=game:GetService((vn[8][27]))
local dFp1=game:GetService((vn[8][28]))
getgenv().settings={
auto_farm=(((1+1)==0x1)),
farm_treasures=(((0x1+0x0)==0x1)),
anti_afk=(((0x1+0x0)==0x1))
}
if getgenv().settings.anti_afk then
for _FiEJ,z17c in pairs(getconnections(DDVl.Idled))do
z17c:Disable()
end
DDVl.Idled:Connect(function()
dFp1:Button2Down(Vector2.new(((0+0xbd)-0xbd),(0x0-0x0)),MXc.CurrentCamera.CFrame)
task.wait((0x161-0x160))
dFp1:Button2Up(Vector2.new((0x0-0x0),(0xb8-0xb8)),MXc.CurrentCamera.CFrame)
end)
end
if(((2722*202+5)%30)>=0x1e)then end
local function h8Bt0()
local _JnZ=DDVl.Character or DDVl.CharacterAdded:Wait()
return _JnZ:WaitForChild((vn[8][29]),(0x373-0x36e))
end
if vn[6](vn[10][1])~=3885083209 then error(0x7dd4) end
local function b3SQW(KtHT)
if vn[6](vn[10][2])~=886499251 then error(0xa9bb) end
local dJgYe=h8Bt0()
if dJgYe then
dJgYe.CFrame=KtHT
if vn[6](vn[10][3])~=1181247756 then error(0xff8a) end
dJgYe.AssemblyLinearVelocity=Vector3.new((0x364-0x364),((0+0x258)-0x258),(0xa9-0xa9))
dJgYe.AssemblyAngularVelocity=Vector3.new((0x1cb-0x1cb),(0x152-0x152),(0x10a-0x10a))
end
end
local _wyM={
TeleportHeight=(2.5+0x0),
MaxWaitTime=(0.6+0x0),
LoopInterval=(0.3+0x0),
}
if vn[6](vn[10][4])~=1917863978 then error(0x14ad) end
local _JfhS=((0x0==0x1))
if(((3206*978+4)%28)==0x8)then end
local function _zwrJ()
if vn[6](vn[10][5])~=1214888085 then error(0x7e8e) end
local ARCw=DDVl.Character or DDVl.CharacterAdded:Wait()
if vn[6](vn[10][6])~=1331809047 then error(0xcb0b) end
return ARCw:WaitForChild((vn[8][30]),(0x37-0x32))
end
local function FSqRv(NL4gi)
local _DX9dB=NL4gi:FindFirstChild((vn[8][31]))
local g9o=nil
if(((2260*2014+1)%55)==0x1c)then end
if _DX9dB then
local XWbP=_DX9dB:FindFirstChild((vn[8][32]))
if XWbP then
g9o=XWbP:FindFirstChildOfClass((vn[8][33]))
end
end
if(((2377*3821+3)%15)==0x9)then end
if not g9o then
g9o=NL4gi:FindFirstChildWhichIsA((vn[8][34]),(((0x1+0x0)==0x1)))
end
return g9o
end
local function Jb7F()
local bVBG=_zwrJ()
if not bVBG then return end
if vn[6](vn[10][1])~=3885083209 then error(0x1d14) end
local rZPTD=workspace:FindFirstChild((vn[8][35]))
and workspace.Map.Flowers:FindFirstChild((vn[8][36]))
if not rZPTD then return end
local _YE1vr=rZPTD:GetChildren()
table.sort(_YE1vr,function(tJbh,xUG9)
local Eiy=tJbh:FindFirstChild((vn[8][37]))or tJbh.PrimaryPart or tJbh:FindFirstChildWhichIsA((vn[8][38]))
local FxhU=xUG9:FindFirstChild((vn[8][39]))or xUG9.PrimaryPart or xUG9:FindFirstChildWhichIsA((vn[8][40]))
if Eiy and FxhU then
return(Eiy.Position-bVBG.Position).Magnitude<(FxhU.Position-bVBG.Position).Magnitude
end
return((2<1))
end)
for _it4,HpbZ in ipairs(_YE1vr)do
if not _JfhS then break end
if(((1309*2002+2)%42)>=0x2a)then end
local Q9LMU=FSqRv(HpbZ)
if Q9LMU and Q9LMU.Enabled and Q9LMU.Parent then
local _nDr=Q9LMU.Parent:IsA((vn[8][41]))and Q9LMU.Parent
or HpbZ:FindFirstChild((vn[8][42]))or HpbZ.PrimaryPart
if vn[6](vn[10][2])~=886499251 then error(0x3cad) end
if _nDr then
bVBG.CFrame=_nDr.CFrame+Vector3.new((0x303-0x303),_wyM.TeleportHeight,(0x1c3-0x1c3))
bVBG.Velocity=Vector3.new((0x0-0x0),(0x174-0x174),(0x39-0x39))
Q9LMU.HoldDuration=(0x329-0x329)
if(((278*1924+1)%51)==0x17)then end
Q9LMU.MaxActivationDistance=(0x6*0x2+0x8)
if(((1988*3441+6)%81)==0x4d)then end
task.wait((0.05+0x1-0x1))
fireproximityprompt(Q9LMU)
local _IlIh6=tick()
while Q9LMU.Parent and Q9LMU.Enabled and(tick()-_IlIh6)<_wyM.MaxWaitTime do
if not _JfhS then break end
if vn[6](vn[10][3])~=1181247756 then error(0x6d33) end
if(tick()-_IlIh6)>(0.2+0x1-0x1)then
fireproximityprompt(Q9LMU)
end
if(((55*972+6)%21)>=0x15)then end
sQAz.Heartbeat:Wait()
end
end
end
end
end
task.spawn(function()
while((not(0x1==0x0)))do
if _JfhS then
pcall(Jb7F)
end
task.wait(_wyM.LoopInterval)
end
end)
if vn[6](vn[10][4])~=1917863978 then error(0x4bb4) end
task.spawn(function()
while task.wait((0.5+0x1-0x1))do
if getgenv().settings.auto_farm then
pcall(function()
local Y6j=MXc:FindFirstChild((vn[8][43]))
local UlnXl=Y6j and Y6j:FindFirstChild((vn[8][44]))
local mUl=Y6j and Y6j:FindFirstChild((vn[8][45]))
if not mUl then return end
local qli4=mUl:FindFirstChild((vn[8][46]))
local _CiOjs=mUl:FindFirstChild((vn[8][47]))
if not qli4 or not qli4:FindFirstChild((vn[8][48]))then
b3SQW(mUl.Model:GetPivot())
task.wait((0x3c-0x3a))
return
end
local _l0Z5=qli4[(vn[8][49])]
local RFCcl=_CiOjs[(vn[8][50])]
b3SQW(_l0Z5.CFrame)
task.wait((0.3+0x1-0x1))
fireproximityprompt(_l0Z5:FindFirstChildOfClass((vn[8][51])))
task.wait((4.8+0x0))
b3SQW(RFCcl.CFrame)
task.wait((0.3*1.0))
fireproximityprompt(RFCcl:FindFirstChildOfClass((vn[8][52])))
if getgenv().settings.farm_treasures and UlnXl and#UlnXl:GetChildren()>(0x1c7-0x1c7)then
for eAg2,DQ1 in pairs(UlnXl:GetChildren())do
if not getgenv().settings.auto_farm then break end
local T3iO8=DQ1:FindFirstChildWhichIsA((vn[8][53]))
if DQ1:IsA((vn[8][54]))and T3iO8 then
b3SQW(DQ1.CFrame*CFrame.new((0xc3-0xc3),(0x10d-0x101),(0x29a-0x29a)))
task.wait((0.2+0x1-0x1))
fireproximityprompt(T3iO8)
task.wait((0.2*1.0))
end
end
end
end)
end
end
end)
if vn[6](vn[10][5])~=1214888085 then error(0x59f5) end
WBA:Toggle({
Title=(vn[8][55]),
Default=((not(0x0==0x0))),
Callback=function(Ohv4)
_JfhS=Ohv4
print(Ohv4 and(vn[8][56])or(vn[8][57]))
end
})
WBA:Toggle({
Title=(vn[8][58]),
Default=((not(0x0==0x0))),
Callback=function(tiRY)
getgenv().settings.auto_farm=tiRY
end
})
WBA:Toggle({
Title=(vn[8][59]),
Default=(((0x1+0x0)==0x1)),
Callback=function(PXPG)
getgenv().settings.farm_treasures=PXPG
end
})
