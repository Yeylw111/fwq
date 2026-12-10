--[[ This file is protected by ylw ]]
local GN4={}
GN4[1],GN4[2],GN4[3]=string.byte,string.char,table.concat
GN4[4]=(function()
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
GN4[6]=function(s)
local h=0
for i=1,#s do h=(h*131+GN4[1](s,i))%0x100000000 end
return h%0x100000000
end
GN4[5]={}
do local t="DeftYbWsGqVAXRcz" for i=1,#t do GN4[5][GN4[1](t,i)]=i-1 end end
GN4[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=GN4[2](GN4[4](GN4[5][GN4[1](s,i*2-1)]*16+GN4[5][GN4[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=GN4[2]((GN4[5][GN4[1](s,i*2-1)]*16+GN4[5][GN4[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=GN4[4](GN4[5][GN4[1](s,i*2-1)]*16+GN4[5][GN4[1](s,i*2)],(k*j)%256) o[j]=GN4[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=GN4[2]((GN4[5][GN4[1](s,i*2-1)]*16+GN4[5][GN4[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=GN4[2](GN4[4](GN4[5][GN4[1](s,i*2-1)]*16+GN4[5][GN4[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=GN4[5][GN4[1](s,i*2-1)]*16+GN4[5][GN4[1](s,i*2)] o[j]=GN4[2]((255-((e-(k+j*9)%256))%256)) end
end
return GN4[3](o)
end
GN4[9]=function(mi,iQ,...)
local x4W={}
local IjX=0
local CN={...}
local KQ=1
while KQ<=#mi do
local _Sl=mi[KQ]
if _Sl==11 then KQ=KQ+1 IjX=IjX+1 x4W[IjX]=iQ[mi[KQ]]
elseif _Sl==2 then KQ=KQ+1 IjX=IjX+1 x4W[IjX]=CN[mi[KQ]]
elseif _Sl==17 then IjX=IjX-1 x4W[IjX]=x4W[IjX]+x4W[IjX+1]
elseif _Sl==19 then IjX=IjX-1 x4W[IjX]=x4W[IjX]-x4W[IjX+1]
elseif _Sl==12 then IjX=IjX-1 x4W[IjX]=x4W[IjX]*x4W[IjX+1]
elseif _Sl==18 then IjX=IjX-1 x4W[IjX]=x4W[IjX]/x4W[IjX+1]
elseif _Sl==5 then IjX=IjX-1 x4W[IjX]=x4W[IjX]%x4W[IjX+1]
elseif _Sl==14 then IjX=IjX-1 x4W[IjX]=x4W[IjX]//x4W[IjX+1]
elseif _Sl==13 then IjX=IjX-1 x4W[IjX]=x4W[IjX]^x4W[IjX+1]
elseif _Sl==16 then IjX=IjX-1 x4W[IjX]=x4W[IjX]..x4W[IjX+1]
elseif _Sl==6 then IjX=IjX-1 x4W[IjX]=x4W[IjX]==x4W[IjX+1]
elseif _Sl==3 then IjX=IjX-1 x4W[IjX]=x4W[IjX]~=x4W[IjX+1]
elseif _Sl==15 then IjX=IjX-1 x4W[IjX]=x4W[IjX]<x4W[IjX+1]
elseif _Sl==4 then IjX=IjX-1 x4W[IjX]=x4W[IjX]<=x4W[IjX+1]
elseif _Sl==9 then IjX=IjX-1 x4W[IjX]=x4W[IjX]>x4W[IjX+1]
elseif _Sl==10 then IjX=IjX-1 x4W[IjX]=x4W[IjX]>=x4W[IjX+1]
elseif _Sl==8 then x4W[IjX]=-x4W[IjX]
elseif _Sl==1 then x4W[IjX]=not x4W[IjX]
elseif _Sl==7 then x4W[IjX]=#x4W[IjX]
end
KQ=KQ+1
end
return x4W[IjX]
end
do
local ok3,b=pcall(function() return GN4[1]("A",1)==65 and GN4[2](66)=="B" and GN4[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x47e2) end
end
GN4[10]={"bb0e105f0f672ba868ec7fb70c","1550ec898e74be12d97","fb7162bc1d17f2217ac4f782d","5e128bcfcae81dcb074"}
if GN4[6](GN4[10][1])~=596109558 or GN4[6](GN4[10][2])~=331667014 or GN4[6](GN4[10][3])~=306808959 or GN4[6](GN4[10][4])~=3586384968 then error(0x131f) end
GN4[11]=loadstring or load
local _ZrxHp=(GN4[11])(game:HttpGet(((GN4[7]("tsDWtRtGfbcqfGeADAetDWDDcRzbcecGctXqRbXeXWAYVAWAVRqDqVbDYqYRszsbsfWAbG",(0xe9),2)) .. (GN4[7]("YAYGtRzDfqeRDcetXcDWzVcAzDVAcGRfXGXbXeGeAcVVVfVGbcbbbDYAYYtRsXWVsDbb",(0xe9),2)))))()
local JEA=_ZrxHp:CreateWindow({
Title=((GN4[7]("XXAqsqAGAYVqGq",(0x36),2))),
Icon=((GN4[7]("etDDcbzz",(0x59),1))),
Author=((GN4[7]("WGsVeXsDbcWY",(0xf5),4))),
Folder=((GN4[7]("GVsstssWsfWsYs",(0xf4),2))),
Background=((GN4[7]("fRfWfAeXDVAXAXGzXVRtAtAXqYGXRbWAsVYzDDWbfXfzDzDsYXAAVWGARA",(0x38),1)) .. (GN4[7]("fXtttDYtDAcscYGzRzRzVeVsXcGWqcWqsebeDDbefGtzDRbzeYcszWXtRY",(0x38),1)) .. (GN4[7]("eVtWtDeAescVzXXeXqcbzWctRGRGXAtRfXeVeADqsVWYbVbcDRcYzD",(0x38),1))),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset(((580+0x19a)-0x19a),((460+0x28b)-0x28b)),
Transparency=(0.0+0x0),
Theme=((GN4[7]("DezezqDR",(0x49),6))),
SideBarWidth=(0x64*0x2+0x0),
ScrollBarEnabled=((not(0x1==0x0))),
})
local _TBz6=JEA.UIElements.Main
if(((2248*933+4)%68)==0x29)then end
if _TBz6 then
local _tKR=Instance.new(((GN4[7]("RtXYAsVAVDAGAqVY",(0xf1),6))))
_tKR.Name=((GN4[7]("cRRcXDRRcGXVAtVAVXVz",(0x56),5)))
_tKR.Thickness=(1.5+0x0)
_tKR.Color=Color3.fromRGB(((60+0x101)-0x101),((150+0x60)-0x60),((255+0x203)-0x203))
_tKR.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if GN4[6](GN4[10][1])~=596109558 then error(0xfe6e) end
local Wzk=Instance.new(((GN4[7]("XbXfXfAbAeVAqeAtVGqt",(0xe0),6))))
Wzk.Name=((GN4[7]("cqXfXYRezDXGRXVYVVVtVsAG",(0x54),5)))
Wzk.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x2c7-0x1ff),(0x10*0x2+0xcb),((255+0x173)-0x173))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x184-0x10c),(0x1f*0x2+0x80),(0x27d8-0x26d9))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x6*0x2+0x1c),(0xa28-0x9a6),(0x73*0x2+0x19))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB(((20+0x10a)-0x10a),(0x394-0x34e),(0x25*0x5+0xf))),
ColorSequenceKeypoint.new((0xa-0x9),Color3.fromRGB((0x8*0x1+0x0),(0xc8-0xb4),(0x224-0x1e8)))
})
Wzk.Enabled=((0x0==0x0))
if GN4[6](GN4[10][2])~=331667014 then error(0xe3b0) end
Wzk.Offset=Vector2.new((0xb1-0xb1),(0x0-0x0))
_tKR.Parent=_TBz6
Wzk.Parent=_tKR
if GN4[6](GN4[10][3])~=306808959 then error(0xd1ee) end
task.spawn(function()
local _YDYYR=(0x249-0x221)
while _TBz6 and _TBz6.Parent do
task.wait((0.01*1.0))
Wzk.Rotation=(Wzk.Rotation+_YDYYR*(0.1+0x1-0x1))%(0x40a-0x2a2)
end
end)
end
JEA:EditOpenButton({
Title=((GN4[7]("zWRbcfcWAWqWVY",(0x60),3))),
Icon="",
CornerRadius=UDim.new(((0+0x19e)-0x19e),(0x120-0x110)),
StrokeThickness=((2+0xd9)-0xd9),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x185)-0x185),Color3.fromRGB((0x8*0x19+0x0),(0x2c*0x2+0x93),((255+0x1a4)-0x1a4))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB(((90+0x244)-0x244),((170+0xd4)-0xd4),(0xb*0x17+0x2))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0xd*0x2+0x4),(0x2c*0x2+0x16),(0x25da-0x24db))),
ColorSequenceKeypoint.new((0x14-0x13),Color3.fromRGB(((10+0x240)-0x240),(0x3*0x2+0x18),((80+0xca)-0xca)))
}),
Draggable=((1<2)),
})
if GN4[6](GN4[10][4])~=3586384968 then error(0x9386) end
JEA:Tag({
Title=((GN4[7]("cqqGAWRcztzf",(0x2),1)) .. (GN4[7]("cVAGGcRtcRcW",(0x2),1)) .. (GN4[7]("cqVYqeReXRzq",(0x2),1))),
Color=Color3.fromHex(((GN4[7]("VbGAqtsqGeWsGe",(0x9c),6))))
})
JEA:Tag({
Title=((GN4[7]("bWGqRWDYzXRY",(0xaa),3))),
Color=Color3.fromHex(((GN4[7]("eVtqtzeGzqRVcR",(0xdf),3))))
})
JEA:Tag({
Title=((GN4[7]("eXAAGDXbVYAsVeXtRsGscXtXVzGf",(0xec),1)))..os.date(((GN4[7]("YVsqYGtAsctqfXWW",(0xd6),4)))),
Color=Color3.fromHex(((GN4[7]("DXDVDfsAscsADt",(0x16),5))))
})
local ajc=game:GetService(((GN4[7]("tsfztteWfbeefY",(0x6c),6))))
if GN4[6](GN4[10][1])~=596109558 then error(0xae49) end
local _XxU=ajc.LocalPlayer
if(((1749*4066+3)%75)==0x40)then end
local tpRX=game:GetService(((GN4[7]("feDReYcz",(0x93),2)) .. (GN4[7]("fYeGDzct",(0x93),2)) .. (GN4[7]("feDRzYDc",(0x93),2)) .. (GN4[7]("eYDADVeD",(0x93),2))))
if GN4[6](GN4[10][2])~=331667014 then error(0x6b4c) end
local XaAJ4=game:GetService(((GN4[7]("VXVbqWGDsAszGGWYbYWc",(0xb8),6))))
local _WpuWb=workspace.CurrentCamera
if GN4[6](GN4[10][3])~=306808959 then error(0xb628) end
local TE9=game:GetService(((GN4[7]("sqYsbWbtbsWzbVtDttfefGfA",(0x95),5))))
local J9Nd=game:GetService(((GN4[7]("AcYqDDtVcftRVYRR",(0x19),3))))
if(((2898*1449+2)%44)==0x19)then end
local _XS92=game:GetService(((GN4[7]("ffbWWAecDe",(0x24),3)) .. (GN4[7]("zfXWfAbcef",(0x24),3)) .. (GN4[7]("VfAsqVDzee",(0x24),3)) .. (GN4[7]("ecbf",(0x24),3))))
local mXx14={
Fullbright=((2<1)),
AutoOpenDoors=(((0x1-0x1)==0x2)),
NoBarriers=(((0x1-0x1)==0x2)),
NoGrinder=((2<1)),
FastPickup=((2<1)),
AutoPickupScraps=(((1+1)==0x1)),
AutoPickupTools=(((1+1)==0x1)),
AutopickupCrates=((0x0==0x1)),
AutoPickupMoney=(((0x1-0x1)==0x2)),
Infstamina=((2<1)),
Nofalldamage=((0x0==0x1)),
Noclip=(((0x1-0x1)==0x2)),
FakeDown=((0x0==0x1)),
Stopneckmove=(((0x1-0x1)==0x2)),
Unbreaklimbs=((2<1)),
SilentAim=((0x0==0x1)),
Instantreload=((not(0x0==0x0))),
Meleeaura=((not(0x0==0x0))),
RageBot=((not(0x0==0x0))),
TrigerBot=((2<1)),
RocketControl=((not(0x0==0x0))),
ESP=((not(0x0==0x0))),
ArmsChams=(((1+1)==0x1)),
ToolsChams=((not(0x0==0x0))),
}
if(((570*1017+3)%73)==0xe)then end
local ORWC={
SilentAim={
Draw=((2<1)),
DrawSize=(0xc8-0x96),
DrawColor=Color3.new((0x5-0x4),((1+0x281)-0x281),(0x374-0x373)),
TargetParts={((GN4[7]("DcfDsfqW",(0x12),3)))},
CheckDowned=((0x0==0x1)),
CheckWall=((2<1)),
CheckTeam=(((0x1-0x1)==0x2)),
CheckWhiteList=((2<1)),
},
Aimbot={
Draw=((0x0==0x1)),
DrawSize=((50+0x2b6)-0x2b6),
DrawColor=Color3.new((0x2ec-0x2eb),((1+0x185)-0x185),(0x227-0x226)),
TargetParts={((GN4[7]("bqseWGWW",(0xea),4)))},
CheckDowned=(((0x1-0x1)==0x2)),
CheckWall=((2<1)),
CheckTeam=((not(0x0==0x0))),
CheckWhiteList=((2<1)),
Velocity=(((0x1-0x1)==0x2)),
Smooth=(((1+1)==0x1)),
SmoothSize=(0.5*1.0)
},
MeleeAura={
ShowAnim=((2<1)),
TargetParts={((GN4[7]("fzDzDXeY",(0xb2),5)))},
CheckDowned=((2<1)),
CheckTeam=(((1+1)==0x1)),
CheckWhiteList=(((1+1)==0x1)),
Distance=(0x3*0x2+0x9),
},
RageBot={
CheckDowned=(((1+1)==0x1)),
CheckWhiteList=((0x0==0x1))
},
ESP={
Name=(((1+1)==0x1)),
Box=(((0x1-0x1)==0x2)),
Weapon=((not(0x0==0x0))),
Highlight=((2<1)),
}
}
if GN4[6](GN4[10][4])~=3586384968 then error(0xe0a7) end
local OWUEV={
Fly=((GN4[7]("fADzztzeccRq",(0x5c),1))),
Infstamina=((GN4[7]("qqqWqXGWWe",(0x13),2)))
}
local _yMkn={
SilentAimCircle=nil,
SilentAim_body=nil,
ESPHighlight=nil,
AimBotCircle=nil,
aimbot_button=nil,
Aimbot_body=nil,
MeleeAura_body=nil,
}
if(((3968*713+5)%27)>=0x1b)then end
local _KDnr={
cameraFOV=nil,
JumpHeight=nil,
AutoOpenDoors=nil,
AutopickupScraps=nil,
AutopickupTools=nil,
AutopickupCrates=nil,
AutopickupMoney=nil,
Infstamina=nil,
Fly=nil,
Noclip=nil,
Meleeaura=nil,
ESP=nil,
}
if GN4[6](GN4[10][1])~=596109558 then error(0xb940) end
local Sweod={
Fullbright={
oldClockTime=nil,
oldBrightness=nil,
}
}
if(((464*4044+4)%87)==0x38)then end
local _MH3={}
function CharStats(GLbB)
if GN4[6](GN4[10][2])~=331667014 then error(0x80ec) end
local jzvSb=_XS92.CharStats[GLbB.Name]
if(((634*3937+1)%52)==0xf)then end
return jzvSb
end
local function _Ug5(pe3e,eboU5)
if GN4[6](GN4[10][3])~=306808959 then error(0x69d1) end
local JkI=typeof(pe3e)==((GN4[7]("tVffeeeqetcR",(0x3c),1)))and Instance.new(pe3e)or pe3e
for YBcr3,Ga0 in pairs(eboU5)do
JkI[YBcr3]=Ga0
end
if GN4[6](GN4[10][4])~=3586384968 then error(0x7a8d) end
return JkI
end
local UiTD=JEA:Tab({Title=((GN4[7]("VqqstXGYbqfYVfYXtDzRfXYGcfWb",(0xb8),6))),Icon=((GN4[7]("VbAzVWVbAX",(0xe5),5)))})
if GN4[6](GN4[10][1])~=596109558 then error(0x789a) end
UiTD:Keybind({
Title=((GN4[7]("qXReztqGGYceVsszXA",(0xdd),2)) .. (GN4[7]("AzVYztqcVVcDVbsDXq",(0xdd),2))),
Desc=((GN4[7]("qRzsRcsqGtfVVfVRDYWX",(0x49),3))),
Value=((GN4[7]("GtqbGcGVqeWAsAssWzsG",(0xca),4))),
Callback=function(_Md6b)
JEA:Toggle()
end,
})
if(((2089*1983+1)%92)==0x57)then end
UiTD:Toggle({
Title=((GN4[7]("WWqAtVYceDst",(0x2d),3))),
Desc=((GN4[7]("ftDcRAececAzRRzsVYRDRAGq",(0x66),6))),
Value=mXx14.Fullbright,
Callback=function(_Tj2)
mXx14.Fullbright=_Tj2
local TRXfE
if _Tj2 then
if#J9Nd:GetChildren()~=(0x0-0x0)then
TRXfE=Instance.new(((GN4[7]("AYqDWDsRYtYe",(0xe5),1))))
TRXfE.Parent=_XS92
TRXfE.Name=((GN4[7]("ebezesDYfD",(0x61),6)))
for NIQI,vDUgO in pairs(J9Nd:GetChildren())do
vDUgO.Parent=TRXfE
end
end
Sweod.Fullbright.oldClockTime=J9Nd.ClockTime
J9Nd.ClockTime=(0x19d-0x18f)
Sweod.Fullbright.oldBrightness=J9Nd.Brightness
J9Nd.Brightness=(0x44-0x40)
J9Nd.ExposureCompensation=(0.7+0x1-0x1)
else
TRXfE=_XS92:FindFirstChild(((GN4[7]("qDsWWcseYb",(0xf5),2))))
if TRXfE~=nil then
for v7cju,NWk0N in pairs(TRXfE:GetChildren())do
NWk0N.Parent=J9Nd
end
TRXfE:Destroy()
TRXfE=nil
end
J9Nd.ClockTime=Sweod.Fullbright.oldClockTime or(0x4*0x2+0x6)
J9Nd.Brightness=Sweod.Fullbright.oldBrightness or(0x27c-0x27b)
J9Nd.ExposureCompensation=((0+0x1f1)-0x1f1)
end
end
})
UiTD:Toggle({
Title=((GN4[7]("AfWsqVcfeAcGeWfVtWcYYXqY",(0x1a),3))),
Desc=((GN4[7]("sDYAqzbRttGR",(0x9e),2)) .. (GN4[7]("YGsRqzYWtbGA",(0x9e),2)) .. (GN4[7]("bqGDVftsYbGc",(0x9e),2)) .. (GN4[7]("sDbGVttsYWGX",(0x9e),2))),
Value=mXx14.AutoOpenDoors,
Callback=function(VPdK)
mXx14.AutoOpenDoors=VPdK
if VPdK then
_KDnr.AutoOpenDoors=XaAJ4.RenderStepped:Connect(function()
local function WMu()
local MOlQE=workspace:FindFirstChild(((GN4[7]("zYRRXz",(0xdb),5))))
if not MOlQE then return nil end
local UFbP=MOlQE:FindFirstChild(((GN4[7]("zbcRcsRcDD",(0x3c),6))))
if not UFbP then return nil end
local _UIH,_yTiXw=nil,(0xf*0x1+0x0)
for Srh,_QnxH in pairs(UFbP:GetChildren())do
local _ixeK=_QnxH:FindFirstChild(((GN4[7]("YXtbtcbYeAebDXfc",(0x6a),6))))
if _ixeK and _XxU.Character and _XxU.Character:FindFirstChild(((GN4[7]("efbbbbDb",(0x81),3)) .. (GN4[7]("YfebzYWs",(0x81),3)) .. (GN4[7]("YtsbzYVY",(0x81),3)) .. (GN4[7]("YtVYeYGY",(0x81),3))))then
local VUS7c=(_XxU.Character.HumanoidRootPart.Position-_ixeK.Position).Magnitude
if VUS7c<_yTiXw then
_yTiXw=VUS7c
_UIH=_QnxH
end
end
end
return _UIH
end
local tpV0=WMu()
if tpV0 then
local yXfpX=tpV0:FindFirstChild(((GN4[7]("cXRscDRDAcVX",(0x4f),2))))
local _N7GGm=tpV0:FindFirstChild(((GN4[7]("RGXcXAXAAeRq",(0x16),6))))
if yXfpX and _N7GGm then
local Mts=yXfpX:FindFirstChild(((GN4[7]("sRstWYWtYcWG",(0xac),6))))
local _y8Jl=yXfpX:FindFirstChild(((GN4[7]("WfscWcsf",(0xe8),4))))
local _OrUDB=_N7GGm:FindFirstChild(((GN4[7]("GRGqqYWsWesz",(0xcc),1))))
if Mts and _y8Jl and _OrUDB then
if Mts.Value==((not(0x1==0x0)))then
_OrUDB:FireServer(((GN4[7]("DtDfcRcsRXcX",(0x39),6))),tpV0.Lock)
elseif Mts.Value==((2<1))and _y8Jl.Value==(((1+1)==0x1))then
local _T2Lq0=tpV0:FindFirstChild(((GN4[7]("VeDcWGzftc",(0x8a),3))))
local oL3=tpV0:FindFirstChild(((GN4[7]("WeYcsGbfWc",(0xda),3))))
if _T2Lq0 and oL3 then
local Wbu=(_XxU.Character.HumanoidRootPart.Position-_T2Lq0.Position).Magnitude
local cOk3l=(_XxU.Character.HumanoidRootPart.Position-oL3.Position).Magnitude
local _wi27=(GN4[9])({2,1,2,2,15},{},Wbu,cOk3l)and _T2Lq0 or oL3
_OrUDB:FireServer(((GN4[7]("zGzGcYzX",(0x43),6))),_wi27)
end
end
end
end
end
end)
else
if _KDnr.AutoOpenDoors then
_KDnr.AutoOpenDoors:Disconnect()
_KDnr.AutoOpenDoors=nil
end
end
end
})
UiTD:Toggle({
Title=((GN4[7]("RcRfzfAVRRzWWzDqtX",(0x2b),1))),
Desc=((GN4[7]("fGsbWcte",(0xe6),5)) .. (GN4[7]("bWsWtDYY",(0xe6),5)) .. (GN4[7]("sztsYcWW",(0xe6),5)) .. (GN4[7]("fVWtbVte",(0xe6),5)) .. (GN4[7]("bbYc",(0xe6),5))),
Value=mXx14.NoBarriers,
Callback=function(_pG1T)
mXx14.NoBarriers=_pG1T
for _RMEI,iP2ab in pairs(workspace.Filter.Parts[((GN4[7]("fYecebzRcbcRXR",(0x80),2)))]:GetDescendants())do
if iP2ab:IsA(((GN4[7]("GYqDqXqq",(0xc7),4))))or iP2ab:IsA(((GN4[7]("bGWAsYWYYsbtbzbX",(0xf0),4))))then
iP2ab.CanTouch=not iP2ab.CanTouch
end
end
end
})
if GN4[6](GN4[10][2])~=331667014 then error(0x5b7a) end
UiTD:Toggle({
Title=((GN4[7]("sqGctAsDWXezWqbYDYtDYecs",(0xc8),6))),
Desc=((GN4[7]("sqfttGWsfqeqbqDRzXYVDe",(0x6b),4)) .. (GN4[7]("tGsefftAWDtteWbfeWeW",(0x6b),4))),
Value=mXx14.NoGrinder,
Callback=function(O9Z)
mXx14.NoGrinder=O9Z
for _OBhI,oppeJ in pairs(workspace.Map.Parts.Grinders:GetDescendants())do
if oppeJ:IsA(((GN4[7]("DcDbcRRb",(0x7e),2))))or oppeJ:IsA(((GN4[7]("YfbbbcYctetRYqYW",(0x6),4))))then
oppeJ.CanTouch=not oppeJ.CanTouch
end
end
for _vVS,_tIoGk in pairs(workspace.Map.Parts.M_Parts:GetDescendants())do
if _tIoGk:IsA(((GN4[7]("VVAWXfAz",(0xa1),4))))and _tIoGk.Name==((GN4[7]("bqYbYAftDtDeezDc",(0x12),1)))then
_tIoGk.CanTouch=not _tIoGk.CanTouch
end
end
end
})
UiTD:Toggle({
Title=((GN4[7]("tRfzscbDeWWVeXzWbGetfDtz",(0x53),2))),
Desc=((GN4[7]("cDGVGRXsVXzXAtcqRe",(0xfa),1)) .. (GN4[7]("cfqAAsXqAfceADzecc",(0xfa),1))),
Value=mXx14.FastPickup,
Callback=function(cZRUc)
mXx14.FastPickup=cZRUc
if cZRUc then
game.DescendantAdded:Connect(function(mQL5Z)
if mQL5Z:IsA(((GN4[7]("GWGesAsDWYsRYAYsYqtXtsezezetfX",(0x74),6))))then
mQL5Z.HoldDuration=(0x163-0x163)
mQL5Z:GetPropertyChangedSignal(((GN4[7]("GfsGsbWeWAbeYbWRYYttfsYb",(0x85),6)))):Connect(function()
if mXx14.FastPickup then
mQL5Z.HoldDuration=(0x279-0x279)
end
end)
end
end)
end
end
})
UiTD:Toggle({
Title=((GN4[7]("GRczXeGAzARX",(0x31),5)) .. (GN4[7]("GtctRbGAzccf",(0x31),5)) .. (GN4[7]("GDRfzYGGcscR",(0x31),5))),
Desc=((GN4[7]("XbYGRXzcqcVWeDDYAD",(0x3e),3)) .. (GN4[7]("tsDAtXtXVzWWRtGYWD",(0x3e),3)) .. (GN4[7]("AsqqRXGRqRVWzfRbYD",(0x3e),3))),
Value=mXx14.AutoPickupScraps,
Callback=function(x81UB)
mXx14.AutoPickupScraps=x81UB
local _cUFuI=_XS92.Events.PIC_PU
local MqAb=workspace.Filter.SpawnedPiles
local kTndp=((0x0==0x0))
local eCLE8=tick()
if x81UB then
_KDnr.AutopickupScraps=XaAJ4.RenderStepped:Connect(function()
local function pu4()
local sL2=(0x3*0x5+0x0)
local _rZ4=nil
for yM6E,OVzK in pairs(MqAb:GetChildren())do
if OVzK and(OVzK.Name==((GN4[7]("zWGt",(0x98),1)))or OVzK.Name==((GN4[7]("bGfc",(0x79),6))))then
if _XxU.Character and _XxU.Character.HumanoidRootPart then
local RRN=(_XxU.Character.HumanoidRootPart.Position-OVzK.MeshPart.Position).Magnitude
if RRN<sL2 then
sL2=RRN
_rZ4=OVzK
end
end
end
end
return _rZ4
end
local LYK8x=pu4()
if LYK8x then
if kTndp then
_cUFuI:FireServer(string.reverse(LYK8x:GetAttribute(((GN4[7]("esebzc",(0x8d),2))))))
kTndp=((2<1))
end
end
if kTndp==((2<1))and tick()-eCLE8>=(4.5*1.0)then
kTndp=((0x0==0x0))
eCLE8=tick()
end
end)
else
if _KDnr.AutopickupScraps then
_KDnr.AutopickupScraps:Disconnect()
_KDnr.AutopickupScraps=nil
end
end
end
})
UiTD:Toggle({
Title=((GN4[7]("eYADcfzXqf",(0x72),6)) .. (GN4[7]("AqRsDeqRRf",(0x72),6)) .. (GN4[7]("zqRcVscRcA",(0x72),6)) .. (GN4[7]("Rbzcqb",(0x72),6))),
Desc=((GN4[7]("bRtzeebAYAWXfe",(0xd9),5)) .. (GN4[7]("tcDWbctebsfRbc",(0xd9),5)) .. (GN4[7]("tebDDYfzfWbcYt",(0xd9),5)) .. (GN4[7]("bDDzecbAYYst",(0xd9),5))),
Value=mXx14.AutoPickupTools,
Callback=function(eVtEZ)
mXx14.AutoPickupTools=eVtEZ
local Tchv=_XS92.Events.PIC_TLO
local ZQf6=workspace.Filter.SpawnedTools
local N0fQZ=((1<2))
local qpF=tick()
if eVtEZ then
_KDnr.AutopickupTools=XaAJ4.RenderStepped:Connect(function()
local function TpdDr()
local Tlqze=(0x4*0x2+0x7)
local _tAa=nil
for hpQ,agl in pairs(ZQf6:GetChildren())do
if agl and _XxU.Character and _XxU.Character.HumanoidRootPart then
local QkS=agl:FindFirstChild(((GN4[7]("RVzcXfRRVVAW",(0x85),1))))or agl:FindFirstChild(((GN4[7]("GGsGssWYWGsGYqtztbtAfctt",(0x82),6))))
if QkS and(QkS:IsA(((GN4[7]("stYsbAbG",(0x10),5))))or QkS:IsA(((GN4[7]("qDGbqDGcAqGRqRGW",(0xed),5)))))then
if _XxU.Character and _XxU.Character:FindFirstChild(((GN4[7]("eVfVDeeG",(0x45),1)) .. (GN4[7]("tXtDDbeR",(0x45),1)) .. (GN4[7]("DDtDDtDR",(0x45),1)) .. (GN4[7]("DftcecDR",(0x45),1))))then
local mVpeM=(_XxU.Character.HumanoidRootPart.Position-QkS.Position).Magnitude
if mVpeM<Tlqze then
Tlqze=mVpeM
_tAa=agl
end
end
end
end
end
return _tAa
end
local QBW=TpdDr()
if QBW then
local _XdkO=QBW:FindFirstChild(((GN4[7]("ebfqtefffbeq",(0x2e),4))))or QBW:FindFirstChild(((GN4[7]("tYebeXzVzGXVzqRzVbAXGqqs",(0x56),1))))
if _XdkO then
if N0fQZ then
Tchv:FireServer(_XdkO)
N0fQZ=(((0x1-0x1)==0x2))
end
end
end
if N0fQZ==((not(0x0==0x0)))and tick()-qpF>=(1.5+0x1-0x1)then
N0fQZ=((not(0x1==0x0)))
qpF=tick()
end
end)
else
if _KDnr.AutopickupTools then
_KDnr.AutopickupTools:Disconnect()
_KDnr.AutopickupTools=nil
end
end
end
})
UiTD:Toggle({
Title=((GN4[7]("bWYXsfDDsG",(0xb1),1)) .. (GN4[7]("eWfRbtbAes",(0xb1),1)) .. (GN4[7]("tebRteWfWt",(0xb1),1)) .. (GN4[7]("bsbqWq",(0xb1),1))),
Desc=((GN4[7]("DVVYXfzGqGAe",(0xd9),4)) .. (GN4[7]("DGVGRWzGqRqz",(0xd9),4)) .. (GN4[7]("DAAWqXzAXRqV",(0xd9),4)) .. (GN4[7]("DqAsqXzXqbqV",(0xd9),4)) .. (GN4[7]("DAVzXq",(0xd9),4))),
Value=mXx14.AutoPickupMoney,
Callback=function(buv)
mXx14.AutoPickupMoney=buv
local Z70T8=_XS92.Events:FindFirstChild(((GN4[7]("RRRfXYXbXGVqAs",(0xf2),6))))
local _tyFu=workspace.Filter.SpawnedBread
local LvhY=((0x0==0x0))
local kbM=tick()
if buv then
_KDnr.AutopickupMoney=XaAJ4.RenderStepped:Connect(function()
local function DQCkG()
local OPVD=(0x2*0x2+0xb)
local zGLNP=nil
for eE43,lZ1pt in pairs(_tyFu:GetChildren())do
if lZ1pt and _XxU.Character and _XxU.Character.HumanoidRootPart then
local EbKc0=(_XxU.Character.HumanoidRootPart.Position-lZ1pt.Position).Magnitude
if EbKc0<OPVD then
OPVD=EbKc0
zGLNP=lZ1pt
end
end
end
return zGLNP
end
local Hv5J=DQCkG()
if Hv5J then
if LvhY then
Z70T8:FireServer(Hv5J)
LvhY=(((1+1)==0x1))
end
end
if LvhY==(((0x1-0x1)==0x2))and tick()-kbM>=(0x32-0x31)then
LvhY=((1<2))
kbM=tick()
end
end)
else
if _KDnr.AutopickupMoney then
_KDnr.AutopickupMoney:Disconnect()
_KDnr.AutopickupMoney=nil
end
end
end
})
if(((3411*1014+2)%50)>=0x32)then end
local _XTgVC=JEA:Tab({Title=((GN4[7]("AeADsDVtAbbt",(0x32),6))),Icon=((GN4[7]("YYYRfcfV",(0x24),1)))})
if GN4[6](GN4[10][3])~=306808959 then error(0x9382) end
_XTgVC:Slider({
Title=((GN4[7]("qsqAGe",(0xe7),5))),
Desc=((GN4[7]("tzWVbcDW",(0x6a),5)) .. (GN4[7]("YfWctVsA",(0x6a),5)) .. (GN4[7]("WztXYebV",(0x6a),5)) .. (GN4[7]("tzsRbADq",(0x6a),5)) .. (GN4[7]("bDbY",(0x6a),5))),
Value={
Min=(0x992-0x94c),
Max=(0x4*0x1e+0x0),
Default=_WpuWb.FieldOfView
},
Callback=function(xd2n)
if _KDnr.cameraFOV then _KDnr.cameraFOV:Disconnect()end
_KDnr.cameraFOV=XaAJ4.RenderStepped:Connect(function()
_WpuWb.FieldOfView=xd2n
end)
end
})
if(((3144*2761+3)%79)>=0x4f)then end
_XTgVC:Slider({
Title=((GN4[7]("AAcVscbqsADcVAYqWcDAAqzc",(0x80),3))),
Desc=((GN4[7]("YXzsfetsRRtsDeXD",(0xa0),6)) .. (GN4[7]("DfbctqcWDqecXAzD",(0xa0),6)) .. (GN4[7]("fXtGccfzDXRfDVDY",(0xa0),6))),
Value={
Min=((10+0x24a)-0x24a),
Max=((500+0x229)-0x229),
Default=_XxU.CameraMaxZoomDistance
},
Callback=function(RtvK)
_XxU.CameraMaxZoomDistance=RtvK
end
})
_XTgVC:Slider({
Title=((GN4[7]("RqGtGYRfGVXtVVcRReVqzbzY",(0x17),5))),
Desc=((GN4[7]("AYssYbVtYRWs",(0x2f),4)) .. (GN4[7]("AYscsbVbWztW",(0x2f),4)) .. (GN4[7]("AbsfbVVfsfbq",(0x2f),4))),
Value={
Min=(7.1+0x0),
Max=((25+0x362)-0x362),
Default=(7.1*1.0)
},
Callback=function(_fYzE)
if _KDnr.JumpHeight then _KDnr.JumpHeight:Disconnect()end
_KDnr.JumpHeight=XaAJ4.RenderStepped:Connect(function()
if _XxU.Character and _XxU.Character:FindFirstChild(((GN4[7]("YbYtYftVfWfAfXzG",(0xa9),2))))then
_XxU.Character.Humanoid.UseJumpPower=(((1+1)==0x1))
_XxU.Character.Humanoid.JumpHeight=_fYzE
end
end)
end
})
_XTgVC:Toggle({
Title=((GN4[7]("YAzszAtzcVRXfAzzRDeRARXq",(0x96),4))),
Desc=((GN4[7]("zsAfAARDRAzeGWcqzbWeeYtX",(0x5),1))),
Value=mXx14.Infstamina,
Callback=function(_SRp)
mXx14.Infstamina=_SRp
if _SRp then
task.spawn(function()
while mXx14.Infstamina do
if OWUEV.Infstamina==((GN4[7]("WfYRbzYqbf",(0x11),5)))then
local Fg2={}
local function _BtD()
for _R6i9V,_pCfB in pairs(getgc((((0x1+0x0)==0x1))))do
if type(_pCfB)==((GN4[7]("GzGzscsWGf",(0x7),2)))and rawget(_pCfB,((GN4[7]("Gs",(0xc7),4))))then
table.insert(Fg2,_pCfB)
end
end
end
local _x3Lf=pcall(_BtD)
if _x3Lf then
for Z2r2f,_gKuPp in pairs(Fg2)do
_gKuPp.S=(0x8*0x2+0x54)
end
end
elseif OWUEV.Infstamina==((GN4[7]("AGGcqqRAWRWRbfYtbtfDff",(0xc7),1)))then
if _XxU.Character then
local _naFjZ=_XxU.Character:FindFirstChild(((GN4[7]("DWXcGWWcAWWcGsWX",(0xe8),3))))
if _naFjZ and not _naFjZ:GetAttribute(((GN4[7]("VbbzYqsYsRezDD",(0xf2),1))))then
_naFjZ:SetAttribute(((GN4[7]("RGGRDDsbAqeRte",(0x94),3))),((1<2)))
end
end
_XxU.CharacterAdded:Connect(function(oi7Y)
if mXx14.Infstamina and oi7Y and oi7Y:WaitForChild(((GN4[7]("fqeeDVDADtezeVef",(0xaf),5))))then
local Zs4Ry=oi7Y:FindFirstChild(((GN4[7]("AXsYWtsVYWbVfAfA",(0xe7),1))))
if Zs4Ry and not Zs4Ry:GetAttribute(((GN4[7]("bfYWsfsRsfeWeA",(0xfb),1))))then
Zs4Ry:SetAttribute(((GN4[7]("sDWYeYDteDtYtb",(0x1d),1))),(((0x1+0x0)==0x1)))
end
end
end)
end
XaAJ4.RenderStepped:Wait()
end
end)
else
if _XxU.Character then
local _DER=_XxU.Character:FindFirstChild(((GN4[7]("cqRARWVqAAGRGWqG",(0x94),1))))
if _DER then
_DER:SetAttribute(((GN4[7]("RGRXXXzAzGqXqR",(0x75),1))),nil)
end
end
end
end
})
_XTgVC:Dropdown({
Title=((GN4[7]("DbRfVfcRRAGfXfXfWV",(0x48),6)) .. (GN4[7]("DtRXVDXYRcGbXsXzWA",(0x48),6))),
Desc=((GN4[7]("tAzffRXWsq",(0xe7),3)) .. (GN4[7]("zRsbbzqDsR",(0xe7),3)) .. (GN4[7]("eGzbRAXbDz",(0xe7),3)) .. (GN4[7]("cXzbGq",(0xe7),3))),
Values={((GN4[7]("GAVYVcqXqt",(0xb7),4))),((GN4[7]("tqtAfXfWeqDGefYccccRcs",(0x4b),6)))},
Value=OWUEV.Infstamina,
Multi=((2<1)),
AllowNone=(((1+1)==0x1)),
Callback=function(kbdh)
OWUEV.Infstamina=kbdh
end
})
_XTgVC:Toggle({
Title=((GN4[7]("sRseVebqWVGAbRfqsVfAfeWfeWDWYc",(0x61),2))),
Desc=((GN4[7]("csVXGARb",(0xe5),2)) .. (GN4[7]("qcRzqbqq",(0xe5),2)) .. (GN4[7]("AcGVRAGX",(0xe5),2)) .. (GN4[7]("cWqcVzRD",(0xe5),2)) .. (GN4[7]("VWqV",(0xe5),2))),
Value=mXx14.Nofalldamage,
Callback=function(_hFPt)
mXx14.Nofalldamage=_hFPt
if _hFPt then
if _XxU.Character then
local i4IJr=Instance.new(((GN4[7]("XWDWbWRWcYqWtWWssWVY",(0xc0),3))))
i4IJr.Parent=_XxU.Character
i4IJr.Visible=((not(0x0==0x0)))
end
_XxU.CharacterAdded:Connect(function(U1AL0)
if mXx14.Nofalldamage and U1AL0 and U1AL0:WaitForChild(((GN4[7]("bVGfsbWY",(0xe9),4)) .. (GN4[7]("GDsXseWs",(0xe9),4)) .. (GN4[7]("WYsXssss",(0xe9),4)) .. (GN4[7]("WfWcsVss",(0xe9),4))))and U1AL0:WaitForChild(((GN4[7]("fWGftcqVfWtfXzXG",(0x4c),3))))then
local H5AlJ=Instance.new(((GN4[7]("AbqqGAqzqVYYWXWRWsWV",(0xf8),5))))
H5AlJ.Parent=U1AL0
H5AlJ.Visible=(((1+1)==0x1))
end
end)
else
if _XxU.Character then
for _Pfw0t,_PW8 in pairs(_XxU.Character:GetChildren())do
if _PW8:IsA(((GN4[7]("RqzRzAcscYXDRcRbRsXV",(0x68),4))))and _PW8.Visible==((2<1))then
_PW8:Destroy()
end
end
end
end
end
})
if GN4[6](GN4[10][4])~=3586384968 then error(0xfdf9) end
_XTgVC:Toggle({
Title=((GN4[7]("fsebXqcWztVX",(0x8b),6))),
Desc=((GN4[7]("zzVGqAVbzbzcGzRXtR",(0xd),1)) .. (GN4[7]("zfqGAtVYcXXfGRRWDt",(0xd),1))),
Value=mXx14.Noclip,
Callback=function(OcfNZ)
mXx14.Noclip=OcfNZ
if OcfNZ then
_KDnr.Noclip=XaAJ4.RenderStepped:Connect(function()
local P8E0u=_XxU.Character
if P8E0u then
for qHXh3,JRh2 in pairs(P8E0u:GetDescendants())do
if JRh2:IsA(((GN4[7]("WXGWqtGDWWsfscsA",(0xd1),4))))and JRh2.CanCollide then
JRh2.CanCollide=((not(0x0==0x0)))
end
end
end
end)
else
if _KDnr.Noclip then
_KDnr.Noclip:Disconnect()
_KDnr.Noclip=nil
end
end
end
})
_XTgVC:Toggle({
Title=((GN4[7]("WzfYDzbVeXYqtXWWWecbqeVV",(0x7e),1))),
Desc=((GN4[7]("XRszAYqqWG",(0x44),6)) .. (GN4[7]("GARsRWWzXs",(0x44),6)) .. (GN4[7]("XDXAsqXtXX",(0x44),6)) .. (GN4[7]("zDGeVGXAWb",(0x44),6)) .. (GN4[7]("XA",(0x44),6))),
Value=mXx14.FakeDown,
Callback=function(_xo7g6)
mXx14.FakeDown=_xo7g6
if _xo7g6 then
local _yy7=CharStats(_XxU).Downed
_yy7.Value=((not(0x1==0x0)))
_yy7:GetPropertyChangedSignal(((GN4[7]("VGWVsYbDbs",(0xf1),1)))):Connect(function()
if mXx14.FakeDown then
_yy7.Value=((0x0==0x0))
end
end)
else
CharStats(_XxU).Downed.Value=((2<1))
end
end
})
_XTgVC:Toggle({
Title=((GN4[7]("zstGYVRR",(0xba),6)) .. (GN4[7]("tAcAfqeb",(0xba),6)) .. (GN4[7]("tbbecftV",(0xba),6)) .. (GN4[7]("zGeqfYRA",(0xba),6)) .. (GN4[7]("fttG",(0xba),6))),
Desc=((GN4[7]("VAqVAccfft",(0x7d),3)) .. (GN4[7]("zzRRDRsYbs",(0x7d),3)) .. (GN4[7]("zqRccqRecb",(0x7d),3)) .. (GN4[7]("DAGVzRXfct",(0x7d),3)) .. (GN4[7]("scRzVYXW",(0x7d),3))),
Value=mXx14.Stopneckmove,
Callback=function(_XSGrN)
mXx14.Stopneckmove=_XSGrN
if _XSGrN then
if _XxU.Character then
_XxU.Character:SetAttribute(((GN4[7]("DXDqDqzGzsRRRAzYXRXXXeXzVbAR",(0x3),6))),((0x0==0x0)))
end
_XxU.CharacterAdded:Connect(function(_BQNJ)
if _BQNJ and _BQNJ:FindFirstChild(((GN4[7]("besqWXbAWtbzbYYV",(0xf2),4))))then
if mXx14.Stopneckmove then
_BQNJ:SetAttribute(((GN4[7]("tbtftffefDDWDYeRzWzbcVzGXccW",(0x2c),6))),(((2-1)==0x1)))
end
else
repeat task.wait()until _BQNJ and _BQNJ:FindFirstChild(((GN4[7]("szseWfbVbcYqtGbX",(0x9c),6))))
if mXx14.Stopneckmove then
_BQNJ:SetAttribute(((GN4[7]("qVGRsRscWzsqWAYfbqYVYbfsYeeq",(0xc4),2))),(((2-1)==0x1)))
end
end
end)
else
if _XxU.Character then
_XxU.Character:SetAttribute(((GN4[7]("fcfeeeefDtDRzzRWcRRcRqAARbVR",(0x58),2))),nil)
end
end
end
})
if GN4[6](GN4[10][1])~=596109558 then error(0xa848) end
_XTgVC:Toggle({
Title=((GN4[7]("GVqsRbsYqGARWbGGVGbztGqs",(0xa8),2))),
Desc=((GN4[7]("sztADfbAWssbDXstbX",(0x89),1)) .. (GN4[7]("sfecftbAbXsVDXbfsX",(0x89),1))),
Value=mXx14.Unbreaklimbs,
Callback=function(ErqT)
mXx14.Unbreaklimbs=ErqT
local SbCb=CharStats(_XxU).HealthValues
local function c0EH7()
for _e50Y,_VGsie in pairs(SbCb:GetChildren())do
for _htIc,_rlrEF in pairs(_VGsie:GetChildren())do
if _rlrEF and _rlrEF.Name==((GN4[7]("YtsWWGWeWGsc",(0xff),5)))then
if mXx14.Unbreaklimbs then
_rlrEF.Value=((not(0x0==0x0)))
_rlrEF:GetPropertyChangedSignal(((GN4[7]("WzsbsAszWV",(0xe2),4)))):Connect(function()
if mXx14.Unbreaklimbs then
_rlrEF.Value=(((0x1-0x1)==0x2))
end
end)
end
end
end
end
end
c0EH7()
SbCb.ChildAdded:Connect(c0EH7)
end
})
if GN4[6](GN4[10][2])~=331667014 then error(0xc4d8) end
local _FNjGM=JEA:Tab({Title=((GN4[7]("RszGeVRcAfst",(0x1d),3))),Icon=((GN4[7]("zXcbRzXcXq",(0x34),6)))})
_FNjGM:Toggle({
Title=((GN4[7]("besqYfDWWbWfcfqeVGXqAbcs",(0xac),1))),
Desc=((GN4[7]("GccqDfWVtqeYbtYAsAtqbtYWctGbAW",(0x5b),1))),
Value=mXx14.Meleeaura,
Callback=function(_iNSr)
mXx14.Meleeaura=_iNSr
if _iNSr then
local wem6s=_XS92.Events[((GN4[7]("XqRqRzRfAtqf",(0xc7),5)))]
local _m4ts=_XS92.Events[((GN4[7]("YetefsffDszczR",(0x12),4)))]
local WqJYZ
local X8KVM=nil
local f16=tick()
local dpXAx=tick()
local _BcXq=(0.1+0x0)
local dbC3={
Fists=(0.05+0x1-0x1),Knuckledusters=(0.05*1.0),Nunchucks=(0.05*1.0),Shiv=(0.05+0x1-0x1),
Bat=(0x273-0x272),[((GN4[7]("sfbGtfeWYctXYGtfet",(0xbf),2)))]=(0x3a-0x39),Chainsaw=(2.5*1.0),Balisong=(0.05+0x0),
Rambo=(0.3+0x1-0x1),Shovel=(0x23c-0x239),Sledgehammer=((2+0x245)-0x245),Katana=(0.1+0x1-0x1),
Wrench=(0.1+0x1-0x1),FireAxe=(2.6*1.0)
}
local function SyH2(O8nN)
if not(O8nN and O8nN:FindFirstChild(((GN4[7]("bRsbWXWV",(0xe6),4)))))then return end
local DsyUh=_XxU.Character
if not DsyUh then return end
local _FpQ=DsyUh:FindFirstChildOfClass(((GN4[7]("tsYRYGYD",(0x18),4))))
if not _FpQ then return end
local _XWLo=_FpQ:FindFirstChild(((GN4[7]("tVfWecezeAcAeeDYzqzsXt",(0x7b),2))))
if not _XWLo then return end
local v5lsp=_XWLo:FindFirstChild(((GN4[7]("RGcfzDcszzVA",(0xc4),5))))
if not v5lsp then return end
if tick()-dpXAx>=_BcXq then
local _TncF=wem6s:InvokeServer(((GN4[7]("eecfGbAe",(0xbe),3))),tick(),_FpQ,((GN4[7]("GsceYfqRDzczfR",(0x6e),3))),((GN4[7]("eVDGDRDADeRq",(0x84),2))),tick(),((0x0==0x0)))
_BcXq=dbC3[_FpQ.Name]or(0.5+0x1-0x1)
if ORWC.MeleeAura.ShowAnim then
local oqF=_XxU.Character.Humanoid.Animator:LoadAnimation(v5lsp)
oqF:Play()
oqF:AdjustSpeed((1.3*1.0))
end
task.wait((0.3+0x0)+math.random()*(0.2*1.0))
if _FpQ then
local Ievs=_FpQ:FindFirstChild(((GN4[7]("sbsbWWWqbbtbbYYcYGtffzeV",(0xbc),2))))or _FpQ:FindFirstChild(((GN4[7]("XRcqcbcVzRze",(0xc1),5))))or _XxU.Character:FindFirstChild(((GN4[7]("qYGWVcXWWqWXWYbqWs",(0xb1),6))))
local _o1J={
((GN4[7]("VDYVtttz",(0x4b),4))),tick(),_FpQ,((GN4[7]("eeDqfsDceAztcARzRs",(0x9e),2))),_TncF,((not(0x1==0x0))),Ievs,
O8nN:FindFirstChild(WqJYZ),O8nN,
_XxU.Character.HumanoidRootPart.Position,
O8nN:FindFirstChild(WqJYZ).Position
}
if _FpQ.Name==((GN4[7]("qsGqGzqfWWWWYtbG",(0xc7),1)))then
for _WbWN=(0x279-0x278),((15+0x55)-0x55)do _m4ts:FireServer(unpack(_o1J))end
else
_m4ts:FireServer(unpack(_o1J))
end
dpXAx=tick()
end
end
end
task.spawn(function()
while mXx14.Meleeaura do
local _jeM1=_XxU.Character or _XxU.CharacterAdded:Wait()
if _jeM1 then
local DevE=_jeM1:FindFirstChild(((GN4[7]("sfeRWbeR",(0x99),3)) .. (GN4[7]("ffbRXYsz",(0x99),3)) .. (GN4[7]("fttRXYAX",(0x99),3)) .. (GN4[7]("ftcXfYqX",(0x99),3))))
if DevE then
for DEUto,ZdhFg in pairs(ajc:GetPlayers())do
if ZdhFg==_XxU then continue end
local tt8d=ZdhFg.Character
if not tt8d then continue end
local tn6Xz=tt8d:FindFirstChild(((GN4[7]("XectXcReRtVbAcGD",(0x7c),1)) .. (GN4[7]("RAzqXXXYcRVAVbqD",(0x7c),1))))
if not tn6Xz then continue end
if(DevE.Position-tn6Xz.Position).Magnitude>=ORWC.MeleeAura.Distance then continue end
local _I8z=tt8d:FindFirstChildOfClass(((GN4[7]("XezqcfztzAzszfzV",(0x43),5))))
if not _I8z or _I8z.Health==(0x87-0x87)then continue end
if tt8d:FindFirstChildOfClass(((GN4[7]("zVeceXDGDbcezzzWzGcA",(0x47),4))))then continue end
if ORWC.MeleeAura.CheckWhiteList and table.find(_MH3,ZdhFg)then continue end
if ORWC.MeleeAura.CheckTeam and ZdhFg.Team==_XxU.Team then continue end
if ORWC.MeleeAura.CheckDowned and CharStats(ZdhFg).Downed.Value then continue end
local Rxpa=#ORWC.MeleeAura.TargetParts
if Rxpa==(0x82-0x82)then
WqJYZ=((GN4[7]("eYDXescs",(0x4f),1)))
elseif Rxpa==(0x33d-0x33c)then
WqJYZ=ORWC.MeleeAura.TargetParts[(0x12b-0x12a)]
else
if tick()-f16>=(0.2+0x1-0x1)then
X8KVM=ORWC.MeleeAura.TargetParts[math.random(((1+0x22c)-0x22c),Rxpa)]
f16=tick()
end
WqJYZ=X8KVM or ORWC.MeleeAura.TargetParts[(0x20-0x1f)]
end
SyH2(tt8d)
end
end
end
XaAJ4.Heartbeat:Wait()
end
end)
end
end
})
if GN4[6](GN4[10][3])~=306808959 then error(0x7cad) end
_FNjGM:Toggle({
Title=((GN4[7]("qecfXtWsfstXWXDWfssbDeft",(0x3a),5))),
Desc=((GN4[7]("zYVeXfcWqcVz",(0xed),4)) .. (GN4[7]("zYqRAzcYGeAD",(0xed),4)) .. (GN4[7]("ztqtVXcWGcAD",(0xed),4))),
Value=ORWC.MeleeAura.ShowAnim,
Callback=function(UjxpF)
ORWC.MeleeAura.ShowAnim=UjxpF
end
})
local _mVl=JEA:Tab({Title=((GN4[7]("AWYteVesYftA",(0xa5),3))),Icon=((GN4[7]("RcfsGc",(0xd8),3)))})
if GN4[6](GN4[10][4])~=3586384968 then error(0x6b19) end
_mVl:Toggle({
Title=((GN4[7]("VDAAAA",(0xf1),5))),
Desc=((GN4[7]("tbYcWstAsAbGDfWWYf",(0x68),5)) .. (GN4[7]("tWsGWztYWfYXDDbtsG",(0x68),5))),
Value=mXx14.ESP,
Callback=function(_cdec)
mXx14.ESP=_cdec
if _cdec then
_KDnr.ESP=XaAJ4.Heartbeat:Connect(function()
if ORWC.ESP.Highlight then
for MzElO,SZi9 in pairs(ajc:GetPlayers())do
if SZi9~=_XxU then
local _shME=SZi9.Character
if _shME and not _shME:FindFirstChild(((GN4[7]("AbWtsDYXbRbsfXtDee",(0xf0),1))))then
local niX=Instance.new(((GN4[7]("YGYAYttGfXfsezeYfX",(0x6c),6))))
niX.Parent=_shME
niX.FillTransparency=(0x256-0x255)
end
end
end
ajc.PlayerAdded:Connect(function(djsZ)
if mXx14.ESP then
local iMWp=djsZ.Character or djsZ.CharacterAdded:Wait()
if iMWp and ORWC.ESP.Highlight and not iMWp:FindFirstChild(((GN4[7]("fVYWtztAtVtffAfsfc",(0x19),4))))then
local _V3QF=Instance.new(((GN4[7]("cDzXzbzezDcGceRRcY",(0x63),4))))
_V3QF.Parent=iMWp
_V3QF.FillTransparency=(0x23-0x22)
end
end
end)
else
for _deT,_S0Qa in pairs(ajc:GetPlayers())do
if _S0Qa~=_XxU then
local WU1=_S0Qa.Character
if WU1 then
local llkmU=WU1:FindFirstChild(((GN4[7]("XbztXDRXVRVsAXGDGe",(0x80),1))))
if llkmU then llkmU:Destroy()end
end
end
end
end
end)
else
if _KDnr.ESP then
_KDnr.ESP:Disconnect()
_KDnr.ESP=nil
end
for _hDFXY,NgGj7 in pairs(ajc:GetPlayers())do
if NgGj7~=_XxU then
local zdClX=NgGj7.Character
if zdClX then
local Maxd=zdClX:FindFirstChild(((GN4[7]("qDscWzVXqRzVcAfGbA",(0xdf),3))))
if Maxd then Maxd:Destroy()end
end
end
end
end
end
})
_mVl:Toggle({
Title=((GN4[7]("tGzbRRfYzbcYesXYcbDqXeRf",(0xac),4))),
Desc=((GN4[7]("RzcYDsAYXDzs",(0x7),2)) .. (GN4[7]("cAXcDVRVVRzY",(0x7),2)) .. (GN4[7]("XscbDsRfqVzt",(0x7),2)) .. (GN4[7]("csRGDGXbVtzb",(0x7),2))),
Value=ORWC.ESP.Highlight,
Callback=function(KsV9)
ORWC.ESP.Highlight=KsV9
end
})
if GN4[6](GN4[10][1])~=596109558 then error(0x11da) end
_mVl:Toggle({
Title=((GN4[7]("eDWzAVcqGGRDWYqfDWqcbXDX",(0x62),3))),
Desc=((GN4[7]("fRzVXceq",(0x2c),2)) .. (GN4[7]("RefsRfXf",(0x2c),2)) .. (GN4[7]("XVXGffAc",(0x2c),2)) .. (GN4[7]("tDReRseq",(0x2c),2)) .. (GN4[7]("cfcs",(0x2c),2))),
Value=mXx14.ArmsChams,
Callback=function(BO315)
mXx14.ArmsChams=BO315
local abY=_WpuWb:WaitForChild(((GN4[7]("tVfXfYfGzzffDqDWcX",(0x8f),2))))
if BO315 then
abY[((GN4[7]("bcsDtfzsGtzbtYzb",(0x31),3)))].Material=Enum.Material.ForceField
abY[((GN4[7]("btYbWRGbfGfAfteGfW",(0x70),6)))].Material=Enum.Material.ForceField
else
abY[((GN4[7]("zscqeefqXXReXqRq",(0x1d),6)))].Material=Enum.Material.Plastic
abY[((GN4[7]("czVzXtfYtfYfWbzYqY",(0xb1),3)))].Material=Enum.Material.Plastic
end
_XxU.CharacterAdded:Connect(function(GWNh6)
repeat task.wait()until GWNh6 and GWNh6.Parent
local _nwAI=_WpuWb:WaitForChild(((GN4[7]("tfYDtsYYebtfffecfD",(0x1f),4))))
if mXx14.ArmsChams then
_nwAI[((GN4[7]("YtssstWXtAbzbtYq",(0x86),5)))].Material=Enum.Material.ForceField
_nwAI[((GN4[7]("bAYRsbGRtDttfAfDfc",(0x78),6)))].Material=Enum.Material.ForceField
else
_nwAI[((GN4[7]("RfXcRcAezfqcqcqY",(0x91),1)))].Material=Enum.Material.Plastic
_nwAI[((GN4[7]("RtcRcDcfzqADRfcYzY",(0xbf),5)))].Material=Enum.Material.Plastic
end
end)
end
})
if(((619*2713+1)%37)==0x19)then end
local moA={
Enabled=((not(0x1==0x0))),
TeamCheck=(((0x1+0x0)==0x1)),
MaxDistance=((200+0x2d4)-0x2d4),
FontSize=((11+0x20f)-0x20f),
FadeOut={
OnDistance=(((2-1)==0x1)),
OnDeath=(((1+1)==0x1)),
OnLeave=((0x0==0x1)),
},
Options={
Teamcheck=((2<1)),TeamcheckRGB=Color3.fromRGB((0x249-0x249),(0x1ee1-0x1de2),(0x0-0x0)),
Friendcheck=((0x0==0x0)),FriendcheckRGB=Color3.fromRGB((0x0-0x0),((255+0x29e)-0x29e),((0+0x30e)-0x30e)),
Highlight=((not(0x0==0x0))),HighlightRGB=Color3.fromRGB((0x13*0xd+0x8),(0x2d4-0x2d4),(0xff-0xff)),
},
Drawing={
Chams={
Enabled=((1<2)),
Thermal=(((2-1)==0x1)),
FillRGB=Color3.fromRGB((0x18*0xa+0xf),((140+0x292)-0x292),(0x0-0x0)),
Fill_Transparency=(0xe10-0xdac),
OutlineRGB=Color3.fromRGB((0x1d*0x2+0xc5),((140+0x14d)-0x14d),(0x0-0x0)),
Outline_Transparency=(0x3ba-0x356),
VisibleCheck=(((0x1+0x0)==0x1)),
},
Names={
Enabled=((not(0x1==0x0))),
RGB=Color3.fromRGB((0xff0-0xef1),(0x1ce3-0x1be4),(0x2*0x7f+0x1)),
},
Flags={
Enabled=(((2-1)==0x1)),
},
Distances={
Enabled=(((2-1)==0x1)),
Position=((GN4[7]("RDXRAtqA",(0x40),2))),
RGB=Color3.fromRGB((0x1f*0x8+0x7),(0x2af-0x1b0),(0x29*0x2+0xad)),
},
Weapons={
Enabled=(((2-1)==0x1)),WeaponTextRGB=Color3.fromRGB((0x5d*0x2+0x45),(0x27*0x2+0x3e),(0x34c-0x34c)),
Outlined=((0x0==0x1)),
Gradient=(((0x1-0x1)==0x2)),
GradientRGB1=Color3.fromRGB((0x23*0x2+0xb9),((255+0x37d)-0x37d),(0x11c-0x1d)),GradientRGB2=Color3.fromRGB((0x22*0x2+0xbb),(0x28a-0x1fe),(0xc4-0xc4)),
},
Healthbar={
Enabled=((not(0x1==0x0))),
HealthText=((1<2)),Lerp=((not(0x0==0x0))),HealthTextRGB=Color3.fromRGB(((255+0x26b)-0x26b),(0x1180-0x10f4),(0x2ec-0x2ec)),
Width=(2.5+0x1-0x1),
Gradient=(((0x1+0x0)==0x1)),GradientRGB1=Color3.fromRGB((0xb*0x12+0x2),(0x0-0x0),(0x135-0x135)),GradientRGB2=Color3.fromRGB((0x348-0x30c),(0x20d-0x1d1),((125+0x26c)-0x26c)),GradientRGB3=Color3.fromRGB(((255+0x20)-0x20),(0xaf0-0xa64),(0x138-0x138)),
},
Boxes={
Animate=((0x0==0x0)),
RotationSpeed=((300+0x329)-0x329),
Gradient=((0x0==0x1)),GradientRGB1=Color3.fromRGB(((255+0x7a)-0x7a),((140+0x1b6)-0x1b6),((0+0x2a6)-0x2a6)),GradientRGB2=Color3.fromRGB((0x20f-0x20f),(0x36-0x36),(0xde-0xde)),
GradientFill=((1<2)),GradientFillRGB1=Color3.fromRGB((0x30c-0x20d),(0x21*0x2+0x4a),((0+0xd9)-0xd9)),GradientFillRGB2=Color3.fromRGB(((0+0x81)-0x81),((0+0x24b)-0x24b),(0x0-0x0)),
Filled={
Enabled=((not(0x1==0x0))),
Transparency=(0.75+0x0),
RGB=Color3.fromRGB(((0+0x31)-0x31),(0x12f-0x12f),((0+0x378)-0x378)),
},
Full={
Enabled=((not(0x1==0x0))),
RGB=Color3.fromRGB((0xf*0x11+0x0),(0x168-0x69),(0x9*0x1c+0x3)),
},
Corner={
Enabled=(((2-1)==0x1)),
RGB=Color3.fromRGB((0xcf3-0xbf4),(0x25*0x2+0x42),(0x0-0x0)),
},
},
},
}
if GN4[6](GN4[10][2])~=331667014 then error(0x9d29) end
local GQAZ={}
do
local _VVs4S,kY6L,D2LzR,sujF,vYdMd=game:GetService(((GN4[7]("GtqWqYGGGAGtWzWXWq",(0xcf),4)))),game:GetService(((GN4[7]("VGzRDcDfebVqzqszteeW",(0x33),3)))),game:GetService(((GN4[7]("WcWWWVYRbXYGbA",(0xa3),6)))),game:GetService(((GN4[7]("sDbqYAbqsGtsfX",(0x18),5)))),game:GetService(((GN4[7]("eVeVDcefzzzszfXc",(0x7b),2))))
local kz3=D2LzR.LocalPlayer
if GN4[6](GN4[10][3])~=306808959 then error(0x169a) end
local PeZ=_VVs4S.CurrentCamera
if(((3185*1030+4)%52)==0x24)then end
local xIV=_VVs4S.CurrentCamera
local mTR=nil
if GN4[6](GN4[10][4])~=3586384968 then error(0x51cb) end
local w6h26={}
if(((842*2432+2)%82)==0x48)then end
local _j6S=(GN4[9])({11,1,8},{((45+0x7)-0x7)})
local _usi=tick()
if(((1185*3607+3)%33)==0x17)then end
local function _WQSD(_jfxo,_n8mc)
if not _jfxo then return end
if(((1145*3351+2)%28)>=0x1c)then end
local l4a=math.max((0.1*1.0),(0x1de-0x1dd)-(_n8mc/moA.MaxDistance))
if _jfxo:IsA(((GN4[7]("tXDWGDcVqWczsqDfcz",(0xaa),3))))then
_jfxo.TextTransparency=(GN4[9])({11,1,2,1,19},{(0x22-0x21)},l4a)
elseif _jfxo:IsA(((GN4[7]("WAGVsqsVstbbWbWebzWe",(0xd9),4))))then
_jfxo.ImageTransparency=(GN4[9])({11,1,2,1,19},{(0x238-0x237)},l4a)
elseif _jfxo:IsA(((GN4[7]("YcWtWYWGYAzXefeW",(0x43),3))))then
_jfxo.Transparency=(GN4[9])({11,1,2,1,19},{(0x28-0x27)},l4a)
elseif _jfxo:IsA(((GN4[7]("etDfDbcADc",(0x4c),6))))then
_jfxo.BackgroundTransparency=(GN4[9])({11,1,2,1,19},{(0x2dd-0x2dc)},l4a)
elseif _jfxo:IsA(((GN4[7]("zRcVcfRRRqXcXWXeqq",(0x4a),2))))then
_jfxo.FillTransparency=(GN4[9])({11,1,2,1,19},{(0x69-0x68)},l4a)
_jfxo.OutlineTransparency=(GN4[9])({11,1,2,1,19},{((1+0x16d)-0x16d)},l4a)
end
end
if GN4[6](GN4[10][1])~=596109558 then error(0xbb0f) end
local function sbG(V4L9)
if not mTR then return end
if(((83*3378+2)%96)==0x41)then end
if w6h26[V4L9]then return end
if GN4[6](GN4[10][2])~=331667014 then error(0xbb5c) end
local _KLziC=_Ug5(((GN4[7]("VeGWWDWtsc",(0xda),1))),{Parent=mTR,BackgroundColor3=Color3.fromRGB((0x291-0x291),(0x2b8-0x2b8),(0x2fc-0x2fc)),BackgroundTransparency=(0.75*1.0),BorderSizePixel=(0x6e-0x6e)})
if GN4[6](GN4[10][3])~=306808959 then error(0x84d7) end
local xaCrD=_Ug5(((GN4[7]("GYstWXqfsXsVsVsesbsW",(0xcc),4))),{Parent=_KLziC,Enabled=moA.Drawing.Boxes.GradientFill,Color=ColorSequence.new{ColorSequenceKeypoint.new((0x5c-0x5c),moA.Drawing.Boxes.GradientFillRGB1),ColorSequenceKeypoint.new((0x13e-0x13d),moA.Drawing.Boxes.GradientFillRGB2)}})
local _sv0E=_Ug5(((GN4[7]("RzRczsXbXXVYAtGD",(0x7d),1))),{Parent=_KLziC,Enabled=moA.Drawing.Boxes.Gradient,Transparency=(0x0-0x0),Color=Color3.fromRGB((0xff0-0xef1),(0x4a*0x2+0x6b),(0x22c-0x12d)),LineJoinMode=Enum.LineJoinMode.Miter})
local GetpD=_Ug5(((GN4[7]("DzefzWRVAcAfssGGtXDe",(0x54),3))),{Parent=_sv0E,Enabled=moA.Drawing.Boxes.Gradient,Color=ColorSequence.new{ColorSequenceKeypoint.new(((0+0x77)-0x77),moA.Drawing.Boxes.GradientRGB1),ColorSequenceKeypoint.new((0x37-0x36),moA.Drawing.Boxes.GradientRGB2)}})
if(((222*846+4)%13)>=0xd)then end
local pwiGq=_Ug5(((GN4[7]("RXXAXcAYRs",(0x15),6))),{Parent=mTR,BackgroundColor3=Color3.fromRGB((0x2f*0x2+0xa1),(0xf*0x11+0x0),(0x7f8-0x6f9)),BackgroundTransparency=(0x72-0x72)})
local _UkTnL=_Ug5(((GN4[7]("AGRzXqRDXt",(0x89),4))),{Parent=mTR,ZIndex=(GN4[9])({11,1,8},{((1+0x2f5)-0x2f5)}),BackgroundColor3=Color3.fromRGB((0x229-0x229),(0x0-0x0),((0+0x1e3)-0x1e3)),BackgroundTransparency=(0x360-0x360)})
if GN4[6](GN4[10][4])~=3586384968 then error(0x5fc5) end
local KTz=_Ug5(((GN4[7]("eADczczAczcbczARAGAR",(0x61),2))),{Parent=pwiGq,Enabled=moA.Drawing.Healthbar.Gradient,Rotation=(GN4[9])({11,1,8},{(0x6*0xf+0x0)}),Color=ColorSequence.new{ColorSequenceKeypoint.new((0x320-0x320),moA.Drawing.Healthbar.GradientRGB1),ColorSequenceKeypoint.new((0.5+0x0),moA.Drawing.Healthbar.GradientRGB2),ColorSequenceKeypoint.new((0x34d-0x34c),moA.Drawing.Healthbar.GradientRGB3)}})
if GN4[6](GN4[10][1])~=596109558 then error(0x1c58) end
local aZCU=_Ug5(((GN4[7]("YYtefqfYfDebDRDGcD",(0x91),2))),{Parent=mTR,FillTransparency=(0xe8-0xe7),OutlineTransparency=((0+0x2c5)-0x2c5),OutlineColor=Color3.fromRGB((0x14eb-0x13ec),(0x1c*0x5+0x0),(0x260-0x260)),DepthMode=((GN4[7]("XtctcAXGXzADqzAtAcqGsY",(0x75),1)))})
local IkZC=_Ug5(((GN4[7]("RbRfXXRsVf",(0x86),1))),{Parent=mTR,BackgroundColor3=moA.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x0-0x0),(0x10-0x10),(0x181-0x181),(0x212-0x212))})
local _QrbU=_Ug5(((GN4[7]("YVYAtGYfDz",(0xc2),2))),{Parent=mTR,BackgroundColor3=moA.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x0-0x0),(0x9b-0x9b),((0+0x299)-0x299),(0x2c6-0x2c6))})
if(((192*42+3)%35)==0xa)then end
local _JxB=_Ug5(((GN4[7]("sVVeGAqfGb",(0xc7),4))),{Parent=mTR,BackgroundColor3=moA.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x296-0x296),(0x265-0x265),(0x121-0x121),(0x1ca-0x1ca))})
if(((3240*1242+2)%23)==0x16)then end
local _C8rR8=_Ug5(((GN4[7]("AqbVtzceDs",(0x63),3))),{Parent=mTR,BackgroundColor3=moA.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x23-0x23),(0x0-0x0),(0x25c-0x25c),(0xa5-0xa5))})
if(((3026*544+1)%44)==0x8)then end
local pMcve=_Ug5(((GN4[7]("qAXfVXAtVW",(0xa6),4))),{Parent=mTR,BackgroundColor3=moA.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x13c-0x13c),(0x1b1-0x1b1),(0x2f7-0x2f7),(0x0-0x0))})
if(((2187*411+4)%84)==0x44)then end
local _seI=_Ug5(((GN4[7]("qRVXGDGqGf",(0xec),5))),{Parent=mTR,BackgroundColor3=moA.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x239-0x239),(0x131-0x131),(0x1c9-0x1c9),((0+0x2fd)-0x2fd))})
if GN4[6](GN4[10][2])~=331667014 then error(0x8720) end
local Txmst=_Ug5(((GN4[7]("YVYAtGYfDz",(0xc2),2))),{Parent=mTR,BackgroundColor3=moA.Drawing.Boxes.Corner.RGB,Position=UDim2.new(((0+0x1c5)-0x1c5),(0x0-0x0),(0xff-0xff),(0x0-0x0))})
local xtj=_Ug5(((GN4[7]("RWRWqWfscY",(0x80),3))),{Parent=mTR,BackgroundColor3=moA.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x16b-0x16b),(0x17f-0x17f),(0x1d4-0x1d4),(0x1b7-0x1b7))})
local function veM()
_KLziC.Visible=((not(0x0==0x0)))
pwiGq.Visible=(((1+1)==0x1))
_UkTnL.Visible=((0x0==0x1))
if GN4[6](GN4[10][3])~=306808959 then error(0x2477) end
IkZC.Visible=(((0x1-0x1)==0x2))
if GN4[6](GN4[10][4])~=3586384968 then error(0xe2db) end
_QrbU.Visible=((not(0x0==0x0)))
if(((2109*332+3)%49)==0x4)then end
pMcve.Visible=((not(0x0==0x0)))
if(((251*1641+1)%24)==0x6)then end
_seI.Visible=(((1+1)==0x1))
if(((3109*3742+5)%20)==0x4)then end
_JxB.Visible=((2<1))
if GN4[6](GN4[10][1])~=596109558 then error(0xa9a1) end
_C8rR8.Visible=(((1+1)==0x1))
Txmst.Visible=((not(0x0==0x0)))
xtj.Visible=(((0x1-0x1)==0x2))
aZCU.Enabled=((2<1))
end
local _WWdD6
if(((3644*2203+4)%49)==0x14)then end
_WWdD6=kY6L.RenderStepped:Connect(function()
if not moA.Enabled then
veM()
return
end
if V4L9.Character and V4L9.Character:FindFirstChild(((GN4[7]("XWXYXtAAVsVXVRsq",(0x2a),2)) .. (GN4[7]("RWXRAbqRAVVcVsGt",(0x2a),2))))then
local _nFnS=V4L9.Character.HumanoidRootPart
local _oX7W6=V4L9.Character:FindFirstChild(((GN4[7]("cXRcXzXsXAAWVbXq",(0x9),6))))
if not _oX7W6 then return end
local coaKl,_Ld8=xIV:WorldToScreenPoint(_nFnS.Position)
local kzufL=(xIV.CFrame.Position-_nFnS.Position).Magnitude/(3.5714285714+0x0)
if _Ld8 and kzufL<=moA.MaxDistance then
local plH=_nFnS.Size.Y
local xbrFx=(plH*xIV.ViewportSize.Y)/(coaKl.Z*(0x1c0-0x1be))
local _KgNuB,Frhr=(GN4[9])({11,1,2,1,12},{(0x144-0x141)},xbrFx),(4.5+0x1-0x1)*xbrFx
if moA.FadeOut.OnDistance then
_WQSD(_KLziC,kzufL)
_WQSD(_sv0E,kzufL)
_WQSD(pwiGq,kzufL)
_WQSD(_UkTnL,kzufL)
_WQSD(IkZC,kzufL)
_WQSD(_QrbU,kzufL)
_WQSD(pMcve,kzufL)
_WQSD(_seI,kzufL)
_WQSD(_JxB,kzufL)
_WQSD(_C8rR8,kzufL)
_WQSD(Txmst,kzufL)
_WQSD(xtj,kzufL)
_WQSD(aZCU,kzufL)
end
if moA.TeamCheck and V4L9~=kz3 and((kz3.Team~=V4L9.Team and V4L9.Team)or(not kz3.Team and not V4L9.Team))then
aZCU.Adornee=V4L9.Character
aZCU.Enabled=moA.Drawing.Chams.Enabled
aZCU.FillColor=moA.Drawing.Chams.FillRGB
aZCU.OutlineColor=moA.Drawing.Chams.OutlineRGB
if moA.Drawing.Chams.Thermal then
local _eJ9=math.atan(math.sin(tick()*(0x244-0x242)))*((2+0xe2)-0xe2)/math.pi
aZCU.FillTransparency=moA.Drawing.Chams.Fill_Transparency*_eJ9*(0.01+0x1-0x1)
aZCU.OutlineTransparency=moA.Drawing.Chams.Outline_Transparency*_eJ9*(0.01*1.0)
end
aZCU.DepthMode=moA.Drawing.Chams.VisibleCheck and((GN4[7]("GfAtADAVVXAGAVGW",(0xe5),5)))or((GN4[7]("XVXfRYAeXsqVGAqVsAsRqz",(0xd8),6)))
IkZC.Visible=moA.Drawing.Boxes.Corner.Enabled
IkZC.Position=UDim2.new((0x0-0x0),coaKl.X-_KgNuB/(0x16-0x14),(0x2af-0x2af),coaKl.Y-Frhr/((2+0x202)-0x202))
IkZC.Size=UDim2.new((0x0-0x0),_KgNuB/(0x8a-0x85),(0xfd-0xfd),(0x325-0x324))
_QrbU.Visible=moA.Drawing.Boxes.Corner.Enabled
_QrbU.Position=UDim2.new((0x0-0x0),coaKl.X-_KgNuB/(0x2*0x1+0x0),(0x285-0x285),coaKl.Y-Frhr/((2+0x13b)-0x13b))
_QrbU.Size=UDim2.new(((0+0x163)-0x163),(0x333-0x332),(0xc2-0xc2),Frhr/(0x2*0x2+0x1))
pMcve.Visible=moA.Drawing.Boxes.Corner.Enabled
pMcve.Position=UDim2.new((0x1c-0x1c),coaKl.X-_KgNuB/((2+0x10b)-0x10b),(0x0-0x0),coaKl.Y+Frhr/(0x45-0x43))
pMcve.Size=UDim2.new(((0+0x186)-0x186),(0x21d-0x21c),((0+0x1fb)-0x1fb),Frhr/(0x19-0x14))
pMcve.AnchorPoint=Vector2.new((0xd5-0xd5),(0xa-0x5))
_seI.Visible=moA.Drawing.Boxes.Corner.Enabled
_seI.Position=UDim2.new((0x316-0x316),coaKl.X-_KgNuB/(0xa-0x8),(0x67-0x67),coaKl.Y+Frhr/((2+0x314)-0x314))
_seI.Size=UDim2.new((0x19-0x19),_KgNuB/(0x5*0x1+0x0),(0x7d-0x7d),((1+0x2e8)-0x2e8))
_seI.AnchorPoint=Vector2.new(((0+0x2c)-0x2c),((1+0x348)-0x348))
_JxB.Visible=moA.Drawing.Boxes.Corner.Enabled
_JxB.Position=UDim2.new(((0+0x374)-0x374),coaKl.X+_KgNuB/(0x11f-0x11d),(0x1f3-0x1f3),coaKl.Y-Frhr/(0x2*0x1+0x0))
_JxB.Size=UDim2.new((0x0-0x0),_KgNuB/(0xfa-0xf5),(0xf4-0xf4),((1+0x350)-0x350))
_JxB.AnchorPoint=Vector2.new((0x8a-0x89),(0x72-0x72))
_C8rR8.Visible=moA.Drawing.Boxes.Corner.Enabled
_C8rR8.Position=UDim2.new((0x168-0x168),coaKl.X+_KgNuB/(0x2b-0x29)-(0x1b-0x1a),((0+0x2c)-0x2c),coaKl.Y-Frhr/(0x4-0x2))
_C8rR8.Size=UDim2.new((0x0-0x0),((1+0x32e)-0x32e),(0x29e-0x29e),Frhr/(0x4*0x1+0x1))
_C8rR8.AnchorPoint=Vector2.new((0x68-0x68),(0x10-0x10))
Txmst.Visible=moA.Drawing.Boxes.Corner.Enabled
Txmst.Position=UDim2.new((0x2b6-0x2b6),coaKl.X+_KgNuB/((2+0x34e)-0x34e),(0x0-0x0),coaKl.Y+Frhr/(0x2*0x1+0x0))
Txmst.Size=UDim2.new(((0+0x32e)-0x32e),(0x10d-0x10c),(0x35-0x35),Frhr/(0xb2-0xad))
Txmst.AnchorPoint=Vector2.new((0x227-0x226),(0xfc-0xfb))
xtj.Visible=moA.Drawing.Boxes.Corner.Enabled
xtj.Position=UDim2.new((0x0-0x0),coaKl.X+_KgNuB/(0xfb-0xf9),((0+0x276)-0x276),coaKl.Y+Frhr/((2+0x1b6)-0x1b6))
xtj.Size=UDim2.new((0x49-0x49),_KgNuB/(0x2*0x2+0x1),(0x313-0x313),((1+0xdd)-0xdd))
xtj.AnchorPoint=Vector2.new((0x49-0x48),(0x51-0x50))
_KLziC.Position=UDim2.new((0x0-0x0),coaKl.X-_KgNuB/((2+0x21d)-0x21d),(0x260-0x260),coaKl.Y-Frhr/(0x2*0x1+0x0))
_KLziC.Size=UDim2.new((0x7b-0x7b),_KgNuB,(0xe2-0xe2),Frhr)
_KLziC.Visible=moA.Drawing.Boxes.Full.Enabled
if moA.Drawing.Boxes.Filled.Enabled then
_KLziC.BackgroundColor3=Color3.fromRGB((0x15ea-0x14eb),(0x12ed-0x11ee),(0x22*0x7+0x11))
_KLziC.BackgroundTransparency=moA.Drawing.Boxes.GradientFill and moA.Drawing.Boxes.Filled.Transparency or(0x34a-0x349)
_KLziC.BorderSizePixel=(0x2c-0x2b)
else
_KLziC.BackgroundTransparency=(0x15-0x14)
end
_j6S=_j6S+(tick()-_usi)*moA.Drawing.Boxes.RotationSpeed*math.cos(math.pi/(0x34f-0x34b)*tick()-math.pi/(0x48-0x46))
if moA.Drawing.Boxes.Animate then
xaCrD.Rotation=_j6S
GetpD.Rotation=_j6S
else
xaCrD.Rotation=(GN4[9])({11,1,8},{((45+0x252)-0x252)})
GetpD.Rotation=(GN4[9])({11,1,8},{(0x12*0x2+0x9)})
end
_usi=tick()
local NFHL=_oX7W6.Health/_oX7W6.MaxHealth
pwiGq.Visible=moA.Drawing.Healthbar.Enabled
pwiGq.Position=UDim2.new((0xcd-0xcd),coaKl.X-_KgNuB/((2+0x187)-0x187)-(0x2*0x2+0x2),(0x0-0x0),coaKl.Y-Frhr/(0x61-0x5f)+Frhr*((0x31f-0x31e)-NFHL))
pwiGq.Size=UDim2.new((0xe6-0xe6),moA.Drawing.Healthbar.Width,(0x16a-0x16a),Frhr*NFHL)
_UkTnL.Visible=moA.Drawing.Healthbar.Enabled
_UkTnL.Position=UDim2.new((0x186-0x186),coaKl.X-_KgNuB/(0x2*0x1+0x0)-(0xb4-0xae),((0+0x2e7)-0x2e7),coaKl.Y-Frhr/((2+0x1f1)-0x1f1))
_UkTnL.Size=UDim2.new((0x12d-0x12d),moA.Drawing.Healthbar.Width,(0x26c-0x26c),Frhr)
else
veM()
end
else
veM()
end
else
veM()
end
end)
if(((3815*627+1)%56)==0x6)then end
w6h26[V4L9]={_WWdD6}
end
if GN4[6](GN4[10][2])~=331667014 then error(0xdc35) end
function GQAZ:Start()
if(((198*3277+4)%90)==0x1c)then end
if mTR then return end
mTR=_Ug5(((GN4[7]("cYVsVtAAGcqWYfWssW",(0xaa),1))),{
Parent=sujF,
Name=((GN4[7]("bqWfbVYRWzWsbVbWbc",(0xe7),4))),
})
if GN4[6](GN4[10][3])~=306808959 then error(0x31d7) end
for RLL,_VFjf in pairs(D2LzR:GetPlayers())do
if _VFjf~=kz3 and not w6h26[_VFjf]then
sbG(_VFjf)
end
end
if GN4[6](GN4[10][4])~=3586384968 then error(0xc2ff) end
w6h26.PlayerAdded=D2LzR.PlayerAdded:Connect(function(onYRF)
if onYRF~=kz3 and not w6h26[onYRF]then
sbG(onYRF)
end
end)
end
if(((1042*989+2)%39)==0x23)then end
function GQAZ:Stop()
if GN4[6](GN4[10][1])~=596109558 then error(0x9b0b) end
if mTR then
mTR:Destroy()
mTR=nil
end
for _v3pr,anC in pairs(w6h26)do
if type(anC)==((GN4[7]("fWtcDcebct",(0x45),1)))then
for _EWmBM,mgKnx in ipairs(anC)do
mgKnx:Disconnect()
end
else
if GN4[6](GN4[10][2])~=331667014 then error(0x97e8) end
anC:Disconnect()
end
end
w6h26={}
end
if GN4[6](GN4[10][3])~=306808959 then error(0xda46) end
function GQAZ:SetEnabled(_PCK)
if GN4[6](GN4[10][4])~=3586384968 then error(0x8b63) end
moA.Enabled=_PCK
if _PCK then
self:Start()
else
if GN4[6](GN4[10][1])~=596109558 then error(0xecac) end
self:Stop()
end
end
end
_mVl:Toggle({
Title=((GN4[7]("zfqsGecX",(0xaa),1))),
Desc=((GN4[7]("YVYbWseqeWbf",(0x66),2)) .. (GN4[7]("tqesWqDWefbf",(0x66),2)) .. (GN4[7]("ezDqWAteffbf",(0x66),2)) .. (GN4[7]("DeeAbb",(0x66),2))),
Value=((0x0==0x1)),
Callback=function(_FXVy)
GQAZ:SetEnabled(_FXVy)
end
})
local _Hbv={}
local C5w=nil
local _KR8Mp=Color3.fromHSV((0x207-0x207),(0x2e7-0x2e6),(0x15-0x14))
if(((669*788+1)%57)==0x4)then end
local function XtBD()
if GN4[6](GN4[10][2])~=331667014 then error(0x3ac3) end
for kB7dq,_US7 in pairs(_Hbv)do
if kB7dq and kB7dq.Parent then
kB7dq.Material=_US7.material
if(((3258*203+6)%68)==0x31)then end
kB7dq.Color=_US7.color
if(((1755*3193+5)%58)==0x1a)then end
kB7dq.Transparency=_US7.transparency
end
end
if GN4[6](GN4[10][3])~=306808959 then error(0xbadf) end
_Hbv={}
end
local function HMC()
if(((1276*1479+4)%39)==0x24)then end
local _ICm=tick()%(0x28-0x27)
_KR8Mp=Color3.fromHSV(_ICm,(0x28a-0x289),(0x2-0x1))
end
if(((3545*1942+2)%80)>=0x50)then end
local function BB7()
if not _XxU.Character then
if next(_Hbv)then
XtBD()
end
return
end
local H7tLy=transparentRainbowToggle and transparentRainbowToggle.Value or((2<1))
if H7tLy then
HMC()
end
for a4wR,_zDbm in ipairs(_XxU.Character:GetDescendants())do
if _zDbm:IsA(((GN4[7]("VbAzXXAqqzVAAsAY",(0x98),4))))then
if not _Hbv[_zDbm]then
_Hbv[_zDbm]={
material=_zDbm.Material,
color=_zDbm.Color,
transparency=_zDbm.Transparency
}
end
if(((2885*2303+6)%69)>=0x45)then end
_zDbm.Material=Enum.Material.ForceField
if H7tLy then
_zDbm.Color=_KR8Mp
else
if(((2820*1754+6)%36)==0x1f)then end
_zDbm.Color=_Hbv[_zDbm].color
end
_zDbm.Transparency=(0x66-0x66)
end
end
end
local _uozEh=nil
if(((3056*2230+5)%63)>=0x3f)then end
local ZBx5=nil
if GN4[6](GN4[10][4])~=3586384968 then error(0x3654) end
_uozEh=_mVl:Toggle({
Title=((GN4[7]("tYDbDDfGXbcDeAVRAsDqAWVs",(0xab),4))),
Desc=((GN4[7]("sWXXtDDsqVDefARGeWGVVWVbYzGY",(0xca),3)) .. (GN4[7]("VVzeXDeXefXcfcWYVXDtXWeVct",(0xca),3))),
Value=((0x0==0x1)),
Callback=function(nzdA)
if nzdA then
if C5w then C5w:Disconnect()end
C5w=XaAJ4.Heartbeat:Connect(BB7)
else
if C5w then
C5w:Disconnect()
C5w=nil
end
XtBD()
end
end
})
ZBx5=_mVl:Toggle({
Title=((GN4[7]("DzbYYAetscbteGGzqAccGDAc",(0xf4),5))),
Desc=((GN4[7]("sAtbeAWXDG",(0x68),4)) .. (GN4[7]("YbssfAfDWs",(0x68),4)) .. (GN4[7]("eXYDWztXDz",(0x68),4)) .. (GN4[7]("sGeRfe",(0x68),4))),
Value=((2<1)),
Callback=function(_RVxxa)
if not _RVxxa and _uozEh.Value then
XtBD()
task.wait()
BB7()
end
end
})
local Xak=JEA:Tab({Title=((GN4[7]("eRXqXRDcAGVVzcqcVczfGGAR",(0xc4),4))),Icon=((GN4[7]("VeVfqYqeGqGR",(0x13),2)))})
local uMaGd=game:GetService(((GN4[7]("zXetDteWzRDbDe",(0x4f),4))))
local rJSW=game:GetService(((GN4[7]("RRRYRtRqXcAVVeAbAbGA",(0x32),2))))
local fGg4i=game:GetService(((GN4[7]("DcfRDYeW",(0x2c),5)) .. (GN4[7]("eftDeeee",(0x2c),5)) .. (GN4[7]("fzDRDYeW",(0x2c),5)) .. (GN4[7]("fRtsDfDe",(0x2c),5))))
local ULb=uMaGd.LocalPlayer
if GN4[6](GN4[10][1])~=596109558 then error(0xa961) end
local NtR=ULb:GetMouse()
local DLwb={}
function DLwb:GetCharacter(_Ulr1)
if(((3650*2742+5)%70)==0x36)then end
return _Ulr1.Character or _Ulr1.CharacterAdded:Wait()
end
function DLwb:GetHumanoid(_RWeau)
return _RWeau:FindFirstChildOfClass(((GN4[7]("scDseXVbGVfteqft",(0xa7),3))))
end
function DLwb:GetHead(vLMdS)
return vLMdS:FindFirstChild(((GN4[7]("WDbVYRWe",(0xa1),6))))
end
function DLwb:GetRootPart(k0O)
if(((3713*2832+3)%77)>=0x4d)then end
return k0O:FindFirstChild(((GN4[7]("qDqbqWWf",(0x13),2)) .. (GN4[7]("qtqeqDGG",(0x13),2)) .. (GN4[7]("VtqsqDWX",(0x13),2)) .. (GN4[7]("VtqVGfWV",(0x13),2))))
end
function DLwb:GetDistance(DKPL,pm7Oz)
return(DKPL-pm7Oz).Magnitude
end
function DLwb:Random(Psi,ASb)
if(((3728*3362+1)%35)==0xa)then end
return math.random(Psi,ASb)
end
local _E23US={
HeadDamageReduction=(((0x1-0x1)==0x2)),
HeadProtectionBox=((0x0==0x1)),
HideHeadMode=(((0x1-0x1)==0x2)),
AutoParry=((not(0x0==0x0))),
AutoExecute=(((0x1-0x1)==0x2)),
AutoParryDistance=(0x30-0x26)
}
local L8Qd=nil
local _mIz=nil
if(((716*85+5)%62)>=0x3e)then end
local _KVM0=nil
local _As9o=nil
if GN4[6](GN4[10][2])~=331667014 then error(0x233e) end
local bciA=nil
local bi5m={}
if GN4[6](GN4[10][3])~=306808959 then error(0xd391) end
local function _QOVwi(ditB,oVGWs)
if GN4[6](GN4[10][4])~=3586384968 then error(0x44e7) end
local _IYsh=DLwb:GetHead(ditB)
if not _IYsh then return end
if oVGWs then
bi5m[ditB]={
Transparency=_IYsh.Transparency,
CanCollide=_IYsh.CanCollide,
CanQuery=_IYsh.CanQuery,
Massless=_IYsh.Massless,
Size=_IYsh.Size
}
if GN4[6](GN4[10][1])~=596109558 then error(0xb1d4) end
_IYsh.Transparency=((1+0x232)-0x232)
_IYsh.CanCollide=(((1+1)==0x1))
if GN4[6](GN4[10][2])~=331667014 then error(0x89f0) end
_IYsh.CanQuery=((not(0x0==0x0)))
_IYsh.Massless=(((0x1+0x0)==0x1))
_IYsh.Size=Vector3.new((0.1*1.0),(0.1+0x0),(0.1+0x1-0x1))
else
local zpqd=bi5m[ditB]
if GN4[6](GN4[10][3])~=306808959 then error(0x432d) end
if zpqd then
_IYsh.Transparency=zpqd.Transparency
_IYsh.CanCollide=zpqd.CanCollide
_IYsh.CanQuery=zpqd.CanQuery
_IYsh.Massless=zpqd.Massless
_IYsh.Size=zpqd.Size
if(((824*3428+3)%22)==0x9)then end
bi5m[ditB]=nil
else
if(((1925*2618+2)%57)==0x23)then end
_IYsh.Transparency=(0x0-0x0)
_IYsh.CanCollide=((not(0x1==0x0)))
if(((904*3053+3)%87)==0x40)then end
_IYsh.CanQuery=((not(0x1==0x0)))
_IYsh.Massless=((2<1))
if(((3110*1924+4)%17)==0xb)then end
_IYsh.Size=Vector3.new((0x32e-0x32c),(0x345-0x344),((1+0x209)-0x209))
end
end
end
local function _gpM3Q(Z0KJC)
if(((2941*870+3)%71)==0x36)then end
if _E23US.HeadDamageReduction then
local Vzj=DLwb:GetHumanoid(Z0KJC)
if(((342*2746+5)%47)==0x1)then end
if Vzj then
if L8Qd then L8Qd:Disconnect()end
if(((2187*1592+2)%17)==0xc)then end
L8Qd=Vzj.HealthChanged:Connect(function(_ooRQ)
local Kz7G1=Vzj.MaxHealth-_ooRQ
if Kz7G1>(0x8*0x2+0xe)then
Vzj.Health=(GN4[9])({2,1,2,2,11,1,12,17},{(0.5+0x1-0x1)},_ooRQ,Kz7G1)
end
end)
end
end
if _E23US.HeadProtectionBox then
local ZUUE=DLwb:GetHead(Z0KJC)
if ZUUE then
pcall(function()
_mIz=ZUUE:FindFirstChild(((GN4[7]("fYeRGfsVbDRqzzesfRtWeVqtzGbt",(0xd7),3))))
if not _mIz then
_mIz=Instance.new(((GN4[7]("ebfqtqtV",(0xa1),5))))
_mIz.Name=((GN4[7]("stWqWWbfbVYztsttfsYDfteReDfY",(0x64),6)))
_mIz.Size=Vector3.new((0x2fc-0x2f9),(0x310-0x30d),((3+0xc2)-0xc2))
_mIz.Transparency=((1+0x5d)-0x5d)
_mIz.CanCollide=(((2-1)==0x1))
_mIz.Anchored=((not(0x0==0x0)))
_mIz.Parent=ZUUE
local IgM=Instance.new(((GN4[7]("bWWeWAWc",(0x7f),5))))
IgM.Part0=ZUUE
IgM.Part1=_mIz
IgM.Parent=_mIz
end
end)
end
end
if(((1521*3993+5)%57)>=0x39)then end
if _E23US.HideHeadMode then
_QOVwi(Z0KJC,((0x0==0x0)))
end
end
if(((1000*2414+1)%45)>=0x2d)then end
local function L2KWU()
if L8Qd then
L8Qd:Disconnect()
L8Qd=nil
end
if(((211*1792+6)%20)>=0x14)then end
if _mIz then
pcall(function()_mIz:Destroy()end)
if GN4[6](GN4[10][4])~=3586384968 then error(0xb97e) end
_mIz=nil
end
end
if(((3525*1122+1)%37)>=0x25)then end
local function AhUy(_m2Dya)
if(((3516*750+6)%14)==0x1)then end
_E23US.HeadDamageReduction=_m2Dya
if GN4[6](GN4[10][1])~=596109558 then error(0xf4b5) end
if _m2Dya then
local _fey=DLwb:GetCharacter(ULb)
local afb5=DLwb:GetHumanoid(_fey)
if afb5 then
if L8Qd then L8Qd:Disconnect()end
L8Qd=afb5.HealthChanged:Connect(function(PhiTa)
local _Uo8kX=afb5.MaxHealth-PhiTa
if _Uo8kX>(0x1fe-0x1e0)then
afb5.Health=(GN4[9])({2,1,2,2,11,1,12,17},{(0.5+0x1-0x1)},PhiTa,_Uo8kX)
end
end)
end
else
if L8Qd then
L8Qd:Disconnect()
L8Qd=nil
end
end
end
if(((4059*1600+4)%77)==0x13)then end
local function OR2(Wstpk)
_E23US.HeadProtectionBox=Wstpk
if Wstpk then
local _s0Jvx=DLwb:GetCharacter(ULb)
local l3kE=DLwb:GetHead(_s0Jvx)
if l3kE then
pcall(function()
_mIz=l3kE:FindFirstChild(((GN4[7]("eetqtcDWtbeVDYeVeYesDtetefcc",(0xab),5))))
if not _mIz then
_mIz=Instance.new(((GN4[7]("zAXzXtXD",(0x54),5))))
_mIz.Name=((GN4[7]("YqWeWWWcbRWfsXWfsXszWAYAYVYW",(0xff),5)))
_mIz.Size=Vector3.new((0x2*0x1+0x1),(0x231-0x22e),(0x3*0x1+0x0))
_mIz.Transparency=(0x20-0x1f)
_mIz.CanCollide=(((0x1+0x0)==0x1))
_mIz.Anchored=(((0x1-0x1)==0x2))
_mIz.Parent=l3kE
local ZIQy=Instance.new(((GN4[7]("AVVqVsVX",(0xfb),6))))
ZIQy.Part0=l3kE
ZIQy.Part1=_mIz
ZIQy.Parent=_mIz
end
end)
end
else
if _mIz then
pcall(function()_mIz:Destroy()end)
_mIz=nil
end
end
end
local function niH7(_ld9)
_E23US.HideHeadMode=_ld9
if(((3605*1476+6)%30)==0xb)then end
local Muw=DLwb:GetCharacter(ULb)
if GN4[6](GN4[10][2])~=331667014 then error(0x2cd5) end
if _ld9 then
_QOVwi(Muw,(((2-1)==0x1)))
else
_QOVwi(Muw,((2<1)))
end
end
if(((2585*439+3)%53)>=0x35)then end
local function hRgaR(_rFAY)
if GN4[6](GN4[10][3])~=306808959 then error(0xe26d) end
_E23US.AutoParry=_rFAY
if GN4[6](GN4[10][4])~=3586384968 then error(0x5731) end
if _As9o then
_As9o:Disconnect()
_As9o=nil
end
if(((2383*153+1)%19)>=0x13)then end
if _rFAY then
_As9o=rJSW.Heartbeat:Connect(function()
local wEj=DLwb:GetCharacter(ULb)
local _Qvg=DLwb:GetRootPart(wEj)
if not _Qvg then return end
local Zlv=_E23US.AutoParryDistance
for NM1OQ,hWdz in ipairs(uMaGd:GetPlayers())do
if hWdz==ULb then continue end
local _ErU=DLwb:GetCharacter(hWdz)
local qdTk=DLwb:GetRootPart(_ErU)
if qdTk then
local _wcaY=DLwb:GetDistance(_Qvg.Position,qdTk.Position)
if _wcaY<=Zlv then
local uG2bG=_ErU:FindFirstChildOfClass(((GN4[7]("WRbtbDfc",(0x9b),5))))
if uG2bG and uG2bG:IsA(((GN4[7]("AqVRVYAW",(0x2),6))))then
pcall(function()
if syn and syn.input then
syn.input:SendKeyEvent(((GN4[7]("Vq",(0xa3),4))),(((0x1+0x0)==0x1)))
task.wait((0.1*1.0))
syn.input:SendKeyEvent(((GN4[7]("bq",(0xf3),4))),((not(0x0==0x0))))
elseif keypress and keyrelease then
keypress((0x1b2-0x161))
task.wait((0.1+0x1-0x1))
keyrelease((0x510-0x4bf))
else
local iyAQJ=game:GetService(((GN4[7]("zRXsXtXDXfRAReqbADVtAA",(0x54),5))))
iyAQJ:CaptureController()
iyAQJ:ClickButton1(Vector2.new((0x1d-0x1d),(0x38-0x38)))
end
end)
end
end
end
end
end)
end
end
local function nRlN(_OGC)
_E23US.AutoExecute=_OGC
if GN4[6](GN4[10][1])~=596109558 then error(0x201d) end
if bciA then
bciA:Disconnect()
if(((3249*3198+5)%27)==0x3)then end
bciA=nil
end
if(((1106*3289+3)%86)==0x6)then end
if _OGC then
bciA=rJSW.RenderStepped:Connect(function()
local cvbq=DLwb:GetCharacter(ULb)
local MpTY=NtR.Target
if MpTY then
local z581=MpTY:FindFirstAncestorOfClass(((GN4[7]("zDVbAtGeqR",(0xb0),1))))
if z581 and z581:FindFirstChild(((GN4[7]("fDecDqcbzRXe",(0x57),1))))then
pcall(function()
local j6Bo=cvbq:FindFirstChildOfClass(((GN4[7]("YVtctbYs",(0x93),6))))
if j6Bo then
j6Bo:Activate()
end
end)
end
end
end)
end
end
if GN4[6](GN4[10][2])~=331667014 then error(0xe8ee) end
local function _tnAVi()
ULb.CharacterAdded:Connect(function(H3xFj)
_gpM3Q(H3xFj)
end)
ULb.CharacterRemoving:Connect(function()
L2KWU()
end)
if ULb.Character then
_gpM3Q(ULb.Character)
end
end
if(((1954*697+3)%19)==0x3)then end
Xak:Button({
Title=((GN4[7]("eVcWceXAXYRbVVARXAeqWbAGzz",(0x6e),1)) .. (GN4[7]("XtfVAbYseDtqfDssbGebYeGVtc",(0x6e),1))),
Desc="",
Callback=function()
local XfPQA=next
local _zMm,S7FnZ=getgc((((0x1+0x0)==0x1)))
while((0x0==0x0))do
local _XbPL
S7FnZ,v7=XfPQA(_zMm,S7FnZ)
if S7FnZ==nil then
break
end
if typeof(_XbPL)==((GN4[7]("XctbXGAcVfXqqRDt",(0x65),3)))and(getfenv(_XbPL).script and(getfenv(_XbPL).script.Parent==nil and not isourclosure(_XbPL)))then
local _Oh0yn=debug.info(_XbPL,((GN4[7]("eX",(0x36),5))))
if _Oh0yn~=((GN4[7]("VfGbqV",(0xb4),4)))and not(_Oh0yn:find(((GN4[7]("XezsceczzYcXXV",(0xc6),5))))or _Oh0yn:find(((GN4[7]("cscAXcRRXqRX",(0x24),6)) .. (GN4[7]("cRDReqRbXDcb",(0x24),6)) .. (GN4[7]("RtRDRDXt",(0x24),6)))))then
hookfunction(_XbPL,function()
return coroutine.yield()
end)
end
end
end
end
})
Xak:Toggle({
Title=((GN4[7]("RXqGGAVA",(0x9b),5)) .. (GN4[7]("AVqYRAzc",(0x9b),5)) .. (GN4[7]("qRRqqeze",(0x9b),5)) .. (GN4[7]("RXAAADVs",(0x9b),5)) .. (GN4[7]("AXAe",(0x9b),5))),
Desc="",
Value=((not(0x0==0x0))),
Callback=AhUy
})
if GN4[6](GN4[10][3])~=306808959 then error(0x86ab) end
Xak:Toggle({
Title=((GN4[7]("tYcczqfqAcRceb",(0xac),4)) .. (GN4[7]("DccsfAXVRzeRRt",(0xac),4)) .. (GN4[7]("zztDRsRcffcYcf",(0xac),4))),
Desc="",
Value=((2<1)),
Callback=OR2
})
Xak:Toggle({
Title=((GN4[7]("cGczVbzfceGs",(0x67),6))),
Desc="",
Value=((2<1)),
Callback=niH7
})
Xak:Toggle({
Title=((GN4[7]("ccGGVWRXsXqbXcGtqVAzWDsD",(0xf5),4))),
Desc="",
Value=(((1+1)==0x1)),
Callback=hRgaR
})
if GN4[6](GN4[10][4])~=3586384968 then error(0x416e) end
Xak:Slider({
Title=((GN4[7]("YqctDetsRszDfqRczb",(0x9a),4)) .. (GN4[7]("YscGzGtVDYcbfVcYzY",(0x9a),4))),
Desc="",
Value={
Min=(0x4e-0x4e),
Max=(0x16*0x1+0x8),
Default=((10+0x272)-0x272),
},
Callback=function(fTs)
_E23US.AutoParryDistance=fTs
end
})
Xak:Toggle({
Title=((GN4[7]("GqctXRGzcsRGqWRfzRqqzqte",(0x2f),5))),
Desc="",
Value=((2<1)),
Callback=nRlN
})
_tnAVi()
