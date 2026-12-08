--[[ This file is protected by ylw ]]
local _oKE={}
_oKE[1],_oKE[2],_oKE[3]=string.byte,string.char,table.concat
_oKE[4]=(function()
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
_oKE[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_oKE[1](s,i))%0x100000000 end
return h%0x100000000
end
_oKE[5]={}
do local t="tbseWGVqDXfcRzAY" for i=1,#t do _oKE[5][_oKE[1](t,i)]=i-1 end end
_oKE[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_oKE[2](_oKE[4](_oKE[5][_oKE[1](s,i*2-1)]*16+_oKE[5][_oKE[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_oKE[2]((_oKE[5][_oKE[1](s,i*2-1)]*16+_oKE[5][_oKE[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_oKE[4](_oKE[5][_oKE[1](s,i*2-1)]*16+_oKE[5][_oKE[1](s,i*2)],(k*j)%256) o[j]=_oKE[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_oKE[2]((_oKE[5][_oKE[1](s,i*2-1)]*16+_oKE[5][_oKE[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_oKE[2](_oKE[4](_oKE[5][_oKE[1](s,i*2-1)]*16+_oKE[5][_oKE[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_oKE[5][_oKE[1](s,i*2-1)]*16+_oKE[5][_oKE[1](s,i*2)] o[j]=_oKE[2]((255-((e-(k+j*9)%256))%256)) end
end
return _oKE[3](o)
end
_oKE[8]={((_oKE[7]("XAzfcsDeDAbcbsqVDcYcqqGeYYzf",(0x5c),3)) .. (_oKE[7]("AAYfbqbsVAtfRqzsbYXcGVWeeAbc",(0x5c),3)) .. (_oKE[7]("bccYWeDeGAfccVbbzfbfDVssGfbc",(0x5c),3)) .. (_oKE[7]("YfXcbVAsRAcfbsceWAXfGqAVVffA",(0x5c),3)) .. (_oKE[7]("AczqceqfzfqVXsYAeAXVDsfADf",(0x5c),3))),((_oKE[7]("YttWteYcctAWAc",(0x57),4))),((_oKE[7]("sWsDbbtV",(0x73),6))),((_oKE[7]("tfYDYAXAYtzs",(0x69),2))),((_oKE[7]("XYDRWRDcDqqRGR",(0x9),2))),((_oKE[7]("scsWsXbftWcAcAcbRRzbcbcfffDAzqVGqRWztsVesssztzbXWfcXfWDzRG",(0x36),1)) .. (_oKE[7]("sfebesWGtGAGAVcbzXzzfefbYtDWXRVqqqGetsGqsVeztYWbbsAGYWRGRf",(0x36),1)) .. (_oKE[7]("bReWesbzbXADYAYYRYAqYWAGAVzfRXeesfbDbXtYqWVVGDWttcAVYs",(0x36),1))),((_oKE[7]("cfffcsRV",(0x2),6))),((_oKE[7]("csfeXVDfqYXqXDDe",(0xd0),6))),((_oKE[7]("tztRtXtGttzDAeARzRfc",(0x62),2))),((_oKE[7]("zzztRtczcbfqcbqYqfqY",(0x23),2))),((_oKE[7]("YtbGbXtWAbtqYbAYAYAVAfAc",(0x4d),4))),((_oKE[7]("tGbXbDbtRGYXtt",(0x42),4))),((_oKE[7]("bbqAVsADcefW",(0xfa),5)) .. (_oKE[7]("bsGAGfAGfzct",(0xfa),5)) .. (_oKE[7]("bbWsWGAqDzfY",(0xfa),5))),((_oKE[7]("DYYYYeXGzGfcRY",(0x9f),1))),((_oKE[7]("GDWzGWstGqWzsXVVVqeAGGqRtDqzWA",(0x5d),5))),((_oKE[7]("AfAbRscXctfqRb",(0xdc),6))),((_oKE[7]("XtRGADXctDtXVbbzecqXtWssfecR",(0xb9),5))),((_oKE[7]("WcssfGctRYDsXXfz",(0x61),1))),((_oKE[7]("scbYbVtYbstDbW",(0x2f),6))),((_oKE[7]("YXttfqAGYtDYcffYqWztffGXXYfteY",(0x1c),6))),((_oKE[7]("qqqYGDWbGGGX",(0xc),5))),((_oKE[7]("fsDAXDDzqXVtVcqbVbeq",(0xea),2))),((_oKE[7]("DzcXDXXA",(0xbe),1))),((_oKE[7]("RsYsRzRRzzfs",(0x79),1))),((_oKE[7]("teYRYtbW",(0x54),6))),((_oKE[7]("VctfWqWqAYbzeezGebARcf",(0x97),6)) .. (_oKE[7]("ezeXYXebbtzYYzsbRtbV",(0x97),6))),((_oKE[7]("ecVeGVWGWzWXeAeW",(0x8),4))),((_oKE[7]("RDctAqczAbYb",(0x20),1))),((_oKE[7]("qeWzfYGYWsXVGXeeDbbGWfVR",(0x80),2))),((_oKE[7]("ectebWbzbbAzARAR",(0x38),5))),((_oKE[7]("YcYezYAWAGcb",(0x62),2)) .. (_oKE[7]("ttYWAzRXzWzs",(0x62),2)) .. (_oKE[7]("YsAXzbcX",(0x62),2))),((_oKE[7]("zRDtcYfqzGAqfzzXYbczRARfcGzqzt",(0x9b),5))),((_oKE[7]("tVsAtGbWARAtYGRz",(0x41),1))),((_oKE[7]("VqVqGcGcGbGsst",(0xcf),2)))}
do
local ok3,b=pcall(function() return _oKE[1]("A",1)==65 and _oKE[2](66)=="B" and _oKE[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x46fc) end
end
_oKE[10]={"24b51d0426cf44edd601b0","f9410361a769c","7e920abdd348e4b9","a41e59aa022d1d187ce5","dc9e00376ba0bad67b1","c75ea5bada84"}
if _oKE[6](_oKE[10][1])~=3810124599 or _oKE[6](_oKE[10][2])~=4162282572 or _oKE[6](_oKE[10][3])~=3433035167 or _oKE[6](_oKE[10][4])~=709811381 or _oKE[6](_oKE[10][5])~=1358138155 or _oKE[6](_oKE[10][6])~=3789335172 then error(0x7247) end
_oKE[11]=loadstring or load
local skmK=(_oKE[11])(game:HttpGet((_oKE[8][1])))()
if(((1591*762+1)%75)==0x47)then end
local _I6w=skmK:CreateWindow({
Title=(_oKE[8][2]),
Icon=(_oKE[8][3]),
Author=(_oKE[8][4]),
Folder=(_oKE[8][5]),
Background=(_oKE[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x2*0x122+0x0),(0x27e-0xb2)),
Transparency=(0.0+0x1-0x1),
Theme=(_oKE[8][7]),
SideBarWidth=(0x55*0x2+0x1e),
ScrollBarEnabled=((1<2)),
})
if _oKE[6](_oKE[10][1])~=3810124599 then error(0x6d0c) end
local crqb=_I6w.UIElements.Main
if crqb then
local zyxjA=Instance.new((_oKE[8][8]))
zyxjA.Name=(_oKE[8][9])
if(((1249*2564+3)%64)==0x1f)then end
zyxjA.Thickness=(1.5+0x1-0x1)
zyxjA.Color=Color3.fromRGB((0x78-0x3c),(0x9*0x2+0x84),(0x2f0-0x1f1))
zyxjA.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2330*3649+6)%60)>=0x3c)then end
local vy73V=Instance.new((_oKE[8][10]))
if(((781*3125+5)%15)==0xe)then end
vy73V.Name=(_oKE[8][11])
if _oKE[6](_oKE[10][2])~=4162282572 then error(0x959e) end
vy73V.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x8e-0x8e),Color3.fromRGB((0x4c*0x2+0x30),(0x19b4-0x18c9),(0x8*0x2+0xef))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x21d-0x1a5),(0x23a-0x17c),(0x15*0xc+0x3))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x10*0x2+0x8),((130+0x30c)-0x30c),(0x42*0x2+0x7b))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((20+0x181)-0x181),(0xe*0x5+0x0),(0x2f9-0x231))),
ColorSequenceKeypoint.new((0x2c6-0x2c5),Color3.fromRGB((0x23b-0x233),(0x30c-0x2f8),(0x10*0x3+0xc)))
})
if(((602*1650+5)%29)==0x2)then end
vy73V.Enabled=(((2-1)==0x1))
vy73V.Offset=Vector2.new((0x20a-0x20a),(0x0-0x0))
zyxjA.Parent=crqb
if(((2293*1463+2)%23)==0x10)then end
vy73V.Parent=zyxjA
if _oKE[6](_oKE[10][3])~=3433035167 then error(0x106f) end
task.spawn(function()
local Hny=(0x3c0-0x398)
while crqb and crqb.Parent do
task.wait((0.01+0x0))
vy73V.Rotation=(vy73V.Rotation+Hny*(0.1*1.0))%((360+0x36b)-0x36b)
end
end)
end
_I6w:EditOpenButton({
Title=(_oKE[8][12]),
Icon="",
CornerRadius=UDim.new((0x35-0x35),(0xe*0x1+0x2)),
StrokeThickness=((2+0x2b7)-0x2b7),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x7-0x7),Color3.fromRGB((0x708-0x640),(0x18*0x9+0x13),(0x19*0xa+0x5))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x28*0x2+0xa),(0x13*0x2+0x84),(0x1be4-0x1ae5))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB(((30+0x120)-0x120),(0x284-0x216),(0x352-0x253))),
ColorSequenceKeypoint.new((0x18-0x17),Color3.fromRGB((0x2*0x2+0x6),(0x13b-0x11d),((80+0xe1)-0xe1)))
}),
Draggable=((not(0x1==0x0))),
})
_I6w:Tag({
Title=(_oKE[8][13]),
Color=Color3.fromHex((_oKE[8][14]))
})
if _oKE[6](_oKE[10][4])~=709811381 then error(0x229c) end
_I6w:Tag({
Title=(_oKE[8][15]),
Color=Color3.fromHex((_oKE[8][16]))
})
if(((2480*564+4)%53)==0x3)then end
_I6w:Tag({
Title=(_oKE[8][17])..os.date((_oKE[8][18])),
Color=Color3.fromHex((_oKE[8][19]))
})
local x6iy=_I6w:Tab({
Title=(_oKE[8][20]),
Icon=(_oKE[8][21])
})
getgenv().AntiFallEnabled=((0x0==0x1))
if _oKE[6](_oKE[10][5])~=1358138155 then error(0x305a) end
local function _Nlv()
if _oKE[6](_oKE[10][6])~=3789335172 then error(0xd69f) end
if getgenv().FallDamageHookLoaded then return end
if(((3371*1897+2)%87)>=0x57)then end
pcall(function()
local pkM=getrawmetatable(game)
local DSt=pkM.__namecall
setreadonly(pkM,(((0x1-0x1)==0x2)))
pkM.__namecall=newcclosure(function(self,...)
local GUZnR=getnamecallmethod()
if getgenv().AntiFallEnabled and GUZnR==(_oKE[8][22])then
local _XdO=tostring(self)
if _XdO:find((_oKE[8][23]))or _XdO:find((_oKE[8][24]))or _XdO:find((_oKE[8][25]))then
return nil
end
end
return DSt(self,...)
end)
setreadonly(pkM,(((0x1+0x0)==0x1)))
end)
getgenv().FallDamageHookLoaded=((1<2))
end
if(((498*3243+4)%81)==0x3)then end
task.spawn(_Nlv)
x6iy:Toggle({
Title=(_oKE[8][26]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(HuLB)
getgenv().AntiFallEnabled=HuLB
if HuLB then
task.spawn(function()
while getgenv().AntiFallEnabled do
local PTzxB=LocalPlayer.Character
local _Zbac5=PTzxB and PTzxB:FindFirstChildOfClass((_oKE[8][27]))
if _Zbac5 then
_Zbac5:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((0x0==0x1)))
_Zbac5:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((2<1)))
end
task.wait((0x211-0x210))
end
end)
end
end
})
if _oKE[6](_oKE[10][1])~=3810124599 then error(0x87aa) end
local jrs3,kqZn9=(0x9*0x1+0x7),(((0x1-0x1)==0x2))
x6iy:Slider({
Title=(_oKE[8][28]),
Desc="",
Value={
Min=(0x260-0x250),
Max=(0x578-0x4b0),
Default=(0x5*0x2+0x6),
},
Callback=function(_B9a4)
jrs3=tonumber(_B9a4)or(0x367-0x357)
end
})
if _oKE[6](_oKE[10][2])~=4162282572 then error(0x5896) end
x6iy:Toggle({
Title=(_oKE[8][29]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(BmX)
kqZn9=BmX
if BmX then
task.spawn(function()
while kqZn9 do
local _QlegY=LocalPlayer.Character
local _KHz=_QlegY and _QlegY:FindFirstChildOfClass((_oKE[8][30]))
local S4Mo2=_QlegY and _QlegY:FindFirstChild((_oKE[8][31]))
if _KHz and S4Mo2 and _KHz.MoveDirection.Magnitude>(0x2c6-0x2c6)then
pcall(function()
S4Mo2.CFrame=S4Mo2.CFrame+(_KHz.MoveDirection*(jrs3-((16+0x114)-0x114))*(0.05*1.0))
end)
end
RunService.RenderStepped:Wait()
end
end)
end
end
})
local _zrL=nil
x6iy:Toggle({
Title=(_oKE[8][32]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_tNdz)
getgenv().Jump=_tNdz
if _zrL then _zrL:Disconnect();jump_Ys=nil end
if getgenv().Jump then
_zrL=UserInputService.JumpRequest:Connect(function()
local DZny=LocalPlayer.Character
if DZny and DZny:FindFirstChild((_oKE[8][33]))then
DZny.Humanoid:ChangeState((_oKE[8][34]))
end
end)
end
end
})
