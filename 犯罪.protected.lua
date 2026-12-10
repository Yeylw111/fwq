--[[ This file is protected by ylw ]]
local Owg={}
Owg[1],Owg[2],Owg[3]=string.byte,string.char,table.concat
Owg[4]=(function()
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
Owg[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Owg[1](s,i))%0x100000000 end
return h%0x100000000
end
Owg[5]={}
do local t="fWbDARYqzVtGesXc" for i=1,#t do Owg[5][Owg[1](t,i)]=i-1 end end
Owg[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Owg[2](Owg[4](Owg[5][Owg[1](s,i*2-1)]*16+Owg[5][Owg[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Owg[2]((Owg[5][Owg[1](s,i*2-1)]*16+Owg[5][Owg[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Owg[4](Owg[5][Owg[1](s,i*2-1)]*16+Owg[5][Owg[1](s,i*2)],(k*j)%256) o[j]=Owg[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Owg[2]((Owg[5][Owg[1](s,i*2-1)]*16+Owg[5][Owg[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Owg[2](Owg[4](Owg[5][Owg[1](s,i*2-1)]*16+Owg[5][Owg[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Owg[5][Owg[1](s,i*2-1)]*16+Owg[5][Owg[1](s,i*2)] o[j]=Owg[2]((255-((e-(k+j*9)%256))%256)) end
end
return Owg[3](o)
end
Owg[9]=function(QA,_mb,...)
local _Pb={}
local _aoP=0
local uy={...}
local _DO=1
while _DO<=#QA do
local _Io=QA[_DO]
if _Io==14 then _DO=_DO+1 _aoP=_aoP+1 _Pb[_aoP]=_mb[QA[_DO]]
elseif _Io==5 then _DO=_DO+1 _aoP=_aoP+1 _Pb[_aoP]=uy[QA[_DO]]
elseif _Io==19 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP]+_Pb[_aoP+1]
elseif _Io==4 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP]-_Pb[_aoP+1]
elseif _Io==16 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP]*_Pb[_aoP+1]
elseif _Io==12 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP]/_Pb[_aoP+1]
elseif _Io==2 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP]%_Pb[_aoP+1]
elseif _Io==15 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP]//_Pb[_aoP+1]
elseif _Io==7 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP]^_Pb[_aoP+1]
elseif _Io==9 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP].._Pb[_aoP+1]
elseif _Io==11 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP]==_Pb[_aoP+1]
elseif _Io==3 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP]~=_Pb[_aoP+1]
elseif _Io==18 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP]<_Pb[_aoP+1]
elseif _Io==8 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP]<=_Pb[_aoP+1]
elseif _Io==6 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP]>_Pb[_aoP+1]
elseif _Io==17 then _aoP=_aoP-1 _Pb[_aoP]=_Pb[_aoP]>=_Pb[_aoP+1]
elseif _Io==10 then _Pb[_aoP]=-_Pb[_aoP]
elseif _Io==13 then _Pb[_aoP]=not _Pb[_aoP]
elseif _Io==1 then _Pb[_aoP]=#_Pb[_aoP]
end
_DO=_DO+1
end
return _Pb[_aoP]
end
do
local ok3,b=pcall(function() return Owg[1]("A",1)==65 and Owg[2](66)=="B" and Owg[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xb335) end
end
Owg[10]={"1e8e753f309f06e43183c5a8","def7f3a3a549d7e2d34d1","3c9ad3ca893db1","e7e30f619f51"}
if Owg[6](Owg[10][1])~=4068462375 or Owg[6](Owg[10][2])~=1505783376 or Owg[6](Owg[10][3])~=2892604494 or Owg[6](Owg[10][4])~=586264234 then error(0x6379) end
Owg[11]=loadstring or load
local J5oD=(Owg[11])(game:HttpGet(((Owg[7]("bAfzfecqcVcbbbsfsseDcscAXfVXVzzGzbzR",(0xe5),6)) .. (Owg[7]("bWbAARcXcDcYbbsDsfsfGzGRtGtXVYVtzDqz",(0xe5),6)) .. (Owg[7]("bbWefcfDDDXYXtXbeefYcccAXVXfsqzzztqA",(0xe5),6)) .. (Owg[7]("cqXtXRbbsVsRsAGccAtetztqVbeqqt",(0xe5),6)))))()
if(((3464*2790+5)%86)>=0x56)then end
local _s2n=J5oD:CreateWindow({
Title=((Owg[7]("AGDzczDqDDbzfz",(0xb5),2))),
Icon=((Owg[7]("bGscDWsA",(0x83),3))),
Author=((Owg[7]("VeVXzzszqYzA",(0xde),6))),
Folder=((Owg[7]("tXbRYtAYAXeYze",(0x48),3))),
Background=((Owg[7]("beDqDtRGWAfVfeDzcGscXDeXsfeVczXcsGVVVDzYqszf",(0xe0),6)) .. (Owg[7]("AfDAYAWqWGWDcsDqXYcDsVWDetecGXGAXYsGsbeVqtqe",(0xe0),6)) .. (Owg[7]("AAbsbqWeftfVfGfqczXsXtsRsffWGVGRGAVcsAzqzszq",(0xe0),6)) .. (Owg[7]("bDWDfzAWbsbGbWWYfXfWcqcbXXscsDeeeVVbzA",(0xe0),6))),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x17*0x19+0x5),(0x42a-0x25e)),
Transparency=(0.0+0x0),
Theme=((Owg[7]("zcqczqVG",(0xd7),6))),
SideBarWidth=(0xe*0xe+0x4),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local _dKa=_s2n.UIElements.Main
if Owg[6](Owg[10][1])~=4068462375 then error(0x2d56) end
if _dKa then
local dag=Instance.new(((Owg[7]("bVWtfsfWcYfXfcct",(0x47),6))))
if Owg[6](Owg[10][2])~=1505783376 then error(0x3459) end
dag.Name=((Owg[7]("RRqtqXYVRbYXYqRcRYAG",(0xe8),4)))
dag.Thickness=(1.5+0x0)
dag.Color=Color3.fromRGB((0xa*0x6+0x0),(0x25*0x2+0x4c),(0x7b*0x2+0x9))
dag.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _LTTqY=Instance.new(((Owg[7]("tqGYAGYGAqRqbVbzDAWD",(0xe5),1))))
_LTTqY.Name=((Owg[7]("qbVqVGzYYDzVqDqWqWYzYeYs",(0xcb),4)))
_LTTqY.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x5c*0x2+0x10),(0x5d*0x2+0x31),(0x3c*0x2+0x87))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB(((120+0xdc)-0xdc),(0x1054-0xf96),(0x61*0x2+0x3d))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0xb*0x2+0x12),(0xb*0xb+0x9),(0x153-0x54))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x30c-0x2f8),(0xc*0x5+0xa),((200+0x183)-0x183))),
ColorSequenceKeypoint.new(((1+0x89)-0x89),Color3.fromRGB((0x3*0x2+0x2),(0x1e0-0x1cc),(0x12*0x3+0x6)))
})
_LTTqY.Enabled=(((0x1+0x0)==0x1))
if Owg[6](Owg[10][3])~=2892604494 then error(0xbeb7) end
_LTTqY.Offset=Vector2.new((0x20c-0x20c),(0x0-0x0))
if(((1969*92+2)%42)>=0x2a)then end
dag.Parent=_dKa
if(((1896*615+2)%93)>=0x5d)then end
_LTTqY.Parent=dag
if(((4059*3544+5)%77)>=0x4d)then end
task.spawn(function()
local _QOS=((40+0x3)-0x3)
while _dKa and _dKa.Parent do
task.wait((0.01+0x0))
_LTTqY.Rotation=(_LTTqY.Rotation+_QOS*(0.1+0x0))%(0x9d8-0x870)
end
end)
end
_s2n:EditOpenButton({
Title=((Owg[7]("bWcDRqbbtRqAsR",(0x11),3))),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x5*0x2+0x6)),
StrokeThickness=(0x180-0x17e),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1f8-0x1f8),Color3.fromRGB((0x22*0x2+0x84),((235+0xd8)-0xd8),(0x76*0x2+0x13))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x16*0x2+0x2e),(0x1694-0x15ea),((255+0x2f3)-0x2f3))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x1a*0x1+0x4),((110+0x87)-0x87),(0x4a*0x2+0x6b))),
ColorSequenceKeypoint.new((0xf-0xe),Color3.fromRGB((0x5*0x2+0x0),(0x6*0x2+0x12),(0xc30-0xbe0)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
_s2n:Tag({
Title=((Owg[7]("qGbADeAXWV",(0xcd),5)) .. (Owg[7]("DcARfqfWAe",(0xcd),5)) .. (Owg[7]("DDWYARWXWW",(0xcd),5)) .. (Owg[7]("qtbXft",(0xcd),5))),
Color=Color3.fromHex(((Owg[7]("GtXfzYzYczVesb",(0x8c),1))))
})
_s2n:Tag({
Title=((Owg[7]("DtbDWXDbVzXY",(0x98),3))),
Color=Color3.fromHex(((Owg[7]("AszctXYebbXfcf",(0xc2),3))))
})
if(((3078*2462+1)%96)==0x1d)then end
_s2n:Tag({
Title=((Owg[7]("AWWAXRDbsWsfbAsfXtWzeWsVRtDG",(0x9f),4)))..os.date(((Owg[7]("etcVezGGcXGVteXY",(0x56),4)))),
Color=Color3.fromHex(((Owg[7]("sADebYRsYXqsfq",(0xea),1))))
})
local dVGT=game:GetService(((Owg[7]("DeDAbfbsfXWbXc",(0x98),2))))
if Owg[6](Owg[10][4])~=586264234 then error(0xaa37) end
local jkXAR=dVGT.LocalPlayer
local _k59Uk=game:GetService(((Owg[7]("XbeVszGbzttzGVGV",(0xda),5)) .. (Owg[7]("eDXVszGbGRtctttV",(0xda),5))))
if(((2671*2796+1)%80)==0x1a)then end
local EcPH=game:GetService(((Owg[7]("eDXGeRXGtftftVzRVtYD",(0x84),1))))
local _xgM=workspace.CurrentCamera
local aKn=game:GetService(((Owg[7]("AYWbtXbGAqbbGsqtXYVbtctV",(0xec),3))))
if Owg[6](Owg[10][1])~=4068462375 then error(0xfa7f) end
local _WlAJ=game:GetService(((Owg[7]("WqfWWbXtcGcReqsW",(0x4e),1))))
local _YA5Ux=game:GetService(((Owg[7]("VYcGcXqW",(0x54),3)) .. (Owg[7]("WqXtVXeb",(0x54),3)) .. (Owg[7]("WqeVXXfb",(0x54),3)) .. (Owg[7]("bYXtzctb",(0x54),3)) .. (Owg[7]("fb",(0x54),3))))
local rQuwB={
Fullbright=(((1+1)==0x1)),
AutoOpenDoors=((2<1)),
NoBarriers=((not(0x0==0x0))),
NoGrinder=(((1+1)==0x1)),
FastPickup=((0x0==0x1)),
AutoPickupScraps=((2<1)),
AutoPickupTools=((2<1)),
AutopickupCrates=((not(0x0==0x0))),
AutoPickupMoney=((2<1)),
Infstamina=(((1+1)==0x1)),
Nofalldamage=((2<1)),
Noclip=((0x0==0x1)),
FakeDown=((not(0x0==0x0))),
Stopneckmove=((not(0x0==0x0))),
Unbreaklimbs=(((1+1)==0x1)),
SilentAim=((not(0x0==0x0))),
Instantreload=((0x0==0x1)),
Meleeaura=((not(0x0==0x0))),
RageBot=((0x0==0x1)),
TrigerBot=(((1+1)==0x1)),
RocketControl=((0x0==0x1)),
ESP=(((0x1-0x1)==0x2)),
ArmsChams=((2<1)),
ToolsChams=(((0x1-0x1)==0x2)),
}
local JtNc={
SilentAim={
Draw=((2<1)),
DrawSize=(0x10*0x2+0x12),
DrawColor=Color3.new((0x7-0x6),(0x6d-0x6c),(0x17e-0x17d)),
TargetParts={((Owg[7]("WcWRWbXX",(0x9f),2)))},
CheckDowned=((not(0x0==0x0))),
CheckWall=((2<1)),
CheckTeam=(((0x1-0x1)==0x2)),
CheckWhiteList=((not(0x0==0x0))),
},
Aimbot={
Draw=((0x0==0x1)),
DrawSize=((50+0x201)-0x201),
DrawColor=Color3.new((0x1bb-0x1ba),(0x6-0x5),(0x321-0x320)),
TargetParts={((Owg[7]("tVVcVeqz",(0x29),2)))},
CheckDowned=((2<1)),
CheckWall=(((0x1-0x1)==0x2)),
CheckTeam=(((0x1-0x1)==0x2)),
CheckWhiteList=((0x0==0x1)),
Velocity=((not(0x0==0x0))),
Smooth=((2<1)),
SmoothSize=(0.5*1.0)
},
MeleeAura={
ShowAnim=(((1+1)==0x1)),
TargetParts={((Owg[7]("tYGXbYGe",(0x38),3)))},
CheckDowned=(((0x1-0x1)==0x2)),
CheckTeam=(((0x1-0x1)==0x2)),
CheckWhiteList=(((0x1-0x1)==0x2)),
Distance=((15+0xa5)-0xa5),
},
RageBot={
CheckDowned=((not(0x0==0x0))),
CheckWhiteList=(((0x1-0x1)==0x2))
},
ESP={
Name=((not(0x0==0x0))),
Box=(((0x1-0x1)==0x2)),
Weapon=((not(0x0==0x0))),
Highlight=((not(0x0==0x0))),
}
}
local z9QAZ={
Fly=((Owg[7]("XVfXzbXzsszW",(0xa5),3))),
Infstamina=((Owg[7]("qbRsAcRVbb",(0x99),5)))
}
if(((1494*2979+4)%87)==0x1f)then end
local J7o6={
SilentAimCircle=nil,
SilentAim_body=nil,
ESPHighlight=nil,
AimBotCircle=nil,
aimbot_button=nil,
Aimbot_body=nil,
MeleeAura_body=nil,
}
local _cWCzq={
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
if Owg[6](Owg[10][2])~=1505783376 then error(0x8646) end
local _dRc={
Fullbright={
oldClockTime=nil,
oldBrightness=nil,
}
}
if(((3112*1430+1)%35)==0x3)then end
local OTzGo={}
function CharStats(L6r)
local VtIZe=_YA5Ux.CharStats[L6r.Name]
if(((3065*1375+3)%32)>=0x20)then end
return VtIZe
end
if Owg[6](Owg[10][3])~=2892604494 then error(0x530b) end
local function _p7B(XkwCO,LnY)
if Owg[6](Owg[10][4])~=586264234 then error(0xb09a) end
local _aaC=typeof(XkwCO)==((Owg[7]("GXtXVRVsYcYV",(0xc0),1)))and Instance.new(XkwCO)or XkwCO
if Owg[6](Owg[10][1])~=4068462375 then error(0x2b87) end
for _p8bzm,tSH in pairs(LnY)do
_aaC[_p8bzm]=tSH
end
return _aaC
end
local NUZb3=_s2n:Tab({Title=((Owg[7]("WcfsGbctecVtWzebtYqDtbGXRzsG",(0x2e),6))),Icon=((Owg[7]("VAqsqbYcYs",(0xcd),6)))})
if Owg[6](Owg[10][2])~=1505783376 then error(0xfbfa) end
NUZb3:Keybind({
Title=((Owg[7]("tDeRXGzDceWA",(0x37),1)) .. (Owg[7]("tWXssXzXcsDY",(0x37),1)) .. (Owg[7]("tDcGeVzXcqbY",(0x37),1))),
Desc=((Owg[7]("GReqefGeeDVststVtWtt",(0x98),4))),
Value=((Owg[7]("tVeReXzGcqDfttVqffYX",(0x4b),3))),
Callback=function(XbelI)
_s2n:Toggle()
end,
})
NUZb3:Toggle({
Title=((Owg[7]("bAsXsWWzsbte",(0xbc),4))),
Desc=((Owg[7]("fqcbGcfbfbtDeWsGzzGAGcYs",(0x4a),6))),
Value=rQuwB.Fullbright,
Callback=function(djT)
rQuwB.Fullbright=djT
local _gdbk3
if djT then
if#_WlAJ:GetChildren()~=((0+0x284)-0x284)then
_gdbk3=Instance.new(((Owg[7]("bDfqfqftWAfY",(0x31),5))))
_gdbk3.Parent=_YA5Ux
_gdbk3.Name=((Owg[7]("qzRtRDRcAR",(0x97),5)))
for _twT8,cS8 in pairs(_WlAJ:GetChildren())do
cS8.Parent=_gdbk3
end
end
_dRc.Fullbright.oldClockTime=_WlAJ.ClockTime
_WlAJ.ClockTime=((14+0x304)-0x304)
_dRc.Fullbright.oldBrightness=_WlAJ.Brightness
_WlAJ.Brightness=((4+0x309)-0x309)
_WlAJ.ExposureCompensation=(0.7+0x1-0x1)
else
_gdbk3=_YA5Ux:FindFirstChild(((Owg[7]("cYWYfqfDWW",(0x4e),4))))
if _gdbk3~=nil then
for _MFk,J4w40 in pairs(_gdbk3:GetChildren())do
J4w40.Parent=_WlAJ
end
_gdbk3:Destroy()
_gdbk3=nil
end
_WlAJ.ClockTime=_dRc.Fullbright.oldClockTime or(0x71-0x63)
_WlAJ.Brightness=_dRc.Fullbright.oldBrightness or(0x1c4-0x1c3)
_WlAJ.ExposureCompensation=((0+0x192)-0x192)
end
end
})
NUZb3:Toggle({
Title=((Owg[7]("zXcAbtYzWffcRWqsAXDbqcRs",(0x59),1))),
Desc=((Owg[7]("eDWVsAtcfDeWVqcW",(0x2),2)) .. (Owg[7]("bbGqeRfXVXsDcRVe",(0x2),2)) .. (Owg[7]("XbetWRtVGzcXtWez",(0x2),2))),
Value=rQuwB.AutoOpenDoors,
Callback=function(_hPcU)
rQuwB.AutoOpenDoors=_hPcU
if _hPcU then
_cWCzq.AutoOpenDoors=EcPH.RenderStepped:Connect(function()
local function Zr1()
local FI2=workspace:FindFirstChild(((Owg[7]("Xecbcs",(0x42),6))))
if not FI2 then return nil end
local Xht=FI2:FindFirstChild(((Owg[7]("GsGRtGtAqb",(0x27),2))))
if not Xht then return nil end
local k4Sz1,Cy4t=nil,(0xf*0x1+0x0)
for _qOd6,Yon in pairs(Xht:GetChildren())do
local _iylh=Yon:FindFirstChild(((Owg[7]("ADbeDRAGWbfefDbR",(0x61),6))))
if _iylh and jkXAR.Character and jkXAR.Character:FindFirstChild(((Owg[7]("RtARDARz",(0x98),6)) .. (Owg[7]("RqAVDtDb",(0x98),6)) .. (Owg[7]("AqADDtAX",(0x98),6)) .. (Owg[7]("AqAfAzRf",(0x98),6))))then
local WwF=(jkXAR.Character.HumanoidRootPart.Position-_iylh.Position).Magnitude
if WwF<Cy4t then
Cy4t=WwF
k4Sz1=Yon
end
end
end
return k4Sz1
end
local Ac53i=Zr1()
if Ac53i then
local EcqTp=Ac53i:FindFirstChild(((Owg[7]("WbDfDbWXWscY",(0x37),1))))
local _ym3VD=Ac53i:FindFirstChild(((Owg[7]("zbtbzAzfzcqG",(0xba),1))))
if EcqTp and _ym3VD then
local _VjcR=EcqTp:FindFirstChild(((Owg[7]("bcWcWXXWcbef",(0x56),1))))
local Igd=EcqTp:FindFirstChild(((Owg[7]("AzAzDAAe",(0x93),6))))
local tnT=_ym3VD:FindFirstChild(((Owg[7]("GcGcGDtetszG",(0x30),2))))
if _VjcR and Igd and tnT then
if _VjcR.Value==(((0x1+0x0)==0x1))then
tnT:FireServer(((Owg[7]("RGYcYzYYRRRz",(0xf5),4))),Ac53i.Lock)
elseif _VjcR.Value==((0x0==0x1))and Igd.Value==((2<1))then
local dKq=Ac53i:FindFirstChild(((Owg[7]("fVbWDDfGAq",(0x35),1))))
local dbU=Ac53i:FindFirstChild(((Owg[7]("fDbWWsfGsY",(0x43),4))))
if dKq and dbU then
local e7eu=(jkXAR.Character.HumanoidRootPart.Position-dKq.Position).Magnitude
local _zDyR=(jkXAR.Character.HumanoidRootPart.Position-dbU.Position).Magnitude
local ugm=(Owg[9])({5,1,5,2,18},{},e7eu,_zDyR)and dKq or dbU
tnT:FireServer(((Owg[7]("ARYWRWRR",(0x5),4))),ugm)
end
end
end
end
end
end)
else
if _cWCzq.AutoOpenDoors then
_cWCzq.AutoOpenDoors:Disconnect()
_cWCzq.AutoOpenDoors=nil
end
end
end
})
if(((403*1207+5)%62)==0x6)then end
NUZb3:Toggle({
Title=((Owg[7]("qcVVDAsezRAYVzqRXz",(0x86),3))),
Desc=((Owg[7]("cWcDVtGcetzW",(0x60),6)) .. (Owg[7]("sqcWVXetsRzD",(0x60),6)) .. (Owg[7]("cVcbVtXGefzD",(0x60),6))),
Value=rQuwB.NoBarriers,
Callback=function(H336)
rQuwB.NoBarriers=H336
for _Jqo,AZq4 in pairs(workspace.Filter.Parts[((Owg[7]("VbGXGXVtqtYWRW",(0xc7),1)))]:GetDescendants())do
if AZq4:IsA(((Owg[7]("YDDefAfe",(0x9),3))))or AZq4:IsA(((Owg[7]("YceAzzReVbczseVW",(0x45),3))))then
AZq4.CanTouch=not AZq4.CanTouch
end
end
end
})
NUZb3:Toggle({
Title=((Owg[7]("VAWzDWYWbVWzYzDWDsqXfqbA",(0x3d),5))),
Desc=((Owg[7]("RYRtzeRWDfqt",(0x8a),2)) .. (Owg[7]("ReRfzsDDDzqz",(0x8a),2)) .. (Owg[7]("RzYVztRVDAqq",(0x8a),2)) .. (Owg[7]("RbAYqY",(0x8a),2))),
Value=rQuwB.NoGrinder,
Callback=function(Ezt)
rQuwB.NoGrinder=Ezt
for C3nn,_xcvpN in pairs(workspace.Map.Parts.Grinders:GetDescendants())do
if _xcvpN:IsA(((Owg[7]("qzqWqVzW",(0xc9),6))))or _xcvpN:IsA(((Owg[7]("XDseXAXeeGGqGeeG",(0x10),6))))then
_xcvpN.CanTouch=not _xcvpN.CanTouch
end
end
for FhCcI,xlC4s in pairs(workspace.Map.Parts.M_Parts:GetDescendants())do
if xlC4s:IsA(((Owg[7]("ARRWRsRt",(0x6),4))))and xlC4s.Name==((Owg[7]("RbAzReRXWzDAWfWG",(0x7),1)))then
xlC4s.CanTouch=not xlC4s.CanTouch
end
end
end
})
if(((2856*4015+6)%68)==0xf)then end
NUZb3:Toggle({
Title=((Owg[7]("bbWAYDDRcGAcfWsGDsczfRbA",(0x38),2))),
Desc=((Owg[7]("ttsXXDVW",(0x70),6)) .. (Owg[7]("fztAesXW",(0x70),6)) .. (Owg[7]("cscGVeGt",(0x70),6)) .. (Owg[7]("tXXWczVW",(0x70),6)) .. (Owg[7]("ffXR",(0x70),6))),
Value=rQuwB.FastPickup,
Callback=function(m5ow)
rQuwB.FastPickup=m5ow
if m5ow then
game.DescendantAdded:Connect(function(_OoHMX)
if _OoHMX:IsA(((Owg[7]("sVWGAeXXGWWWfRRqWzstWezcqfbDzq",(0x82),3))))then
_OoHMX.HoldDuration=(0x0-0x0)
_OoHMX:GetPropertyChangedSignal(((Owg[7]("cGtctWGXtDzWqDYcYcAWRtbe",(0xa6),1)))):Connect(function()
if rQuwB.FastPickup then
_OoHMX.HoldDuration=(0x14e-0x14e)
end
end)
end
end)
end
end
})
if(((3941*252+2)%66)>=0x42)then end
NUZb3:Toggle({
Title=((Owg[7]("fXtzeYceVeGRXXzXGe",(0xd5),4)) .. (Owg[7]("fGGfGbceeeteXXVVVq",(0xd5),4))),
Desc=((Owg[7]("zARcGDqWAqtW",(0xb2),2)) .. (Owg[7]("qbYAGDzRAGVc",(0xb2),2)) .. (Owg[7]("YsVAGYAGRVtb",(0xb2),2)) .. (Owg[7]("qGzcGDAGRttf",(0xb2),2)) .. (Owg[7]("YfRYVc",(0xb2),2))),
Value=rQuwB.AutoPickupScraps,
Callback=function(nRI)
rQuwB.AutoPickupScraps=nRI
local _D8o=_YA5Ux.Events.PIC_PU
local ueio=workspace.Filter.SpawnedPiles
local s24=((0x0==0x0))
local _yBay3=tick()
if nRI then
_cWCzq.AutopickupScraps=EcPH.RenderStepped:Connect(function()
local function bw1T()
local L8ygU=(0x186-0x177)
local _QInEM=nil
for a0w4c,dOhD in pairs(ueio:GetChildren())do
if dOhD and(dOhD.Name==((Owg[7]("AYWG",(0x66),6)))or dOhD.Name==((Owg[7]("GbsY",(0x6f),5))))then
if jkXAR.Character and jkXAR.Character.HumanoidRootPart then
local bgK5A=(jkXAR.Character.HumanoidRootPart.Position-dOhD.MeshPart.Position).Magnitude
if bgK5A<L8ygU then
L8ygU=bgK5A
_QInEM=dOhD
end
end
end
end
return _QInEM
end
local uFw1B=bw1T()
if uFw1B then
if s24 then
_D8o:FireServer(string.reverse(uFw1B:GetAttribute(((Owg[7]("fcWbWX",(0x31),5))))))
s24=(((0x1-0x1)==0x2))
end
end
if s24==((2<1))and tick()-_yBay3>=(4.5+0x1-0x1)then
s24=((1<2))
_yBay3=tick()
end
end)
else
if _cWCzq.AutopickupScraps then
_cWCzq.AutopickupScraps:Disconnect()
_cWCzq.AutopickupScraps=nil
end
end
end
})
if(((2671*714+2)%92)==0x4b)then end
NUZb3:Toggle({
Title=((Owg[7]("ceebWYsWteffGXVAXX",(0xff),2)) .. (Owg[7]("cRGeWReXsVffttVeXG",(0xff),2))),
Desc=((Owg[7]("XDAWbsRWRfVzYfRDbztcDbqGAXWR",(0x9b),3)) .. (Owg[7]("tAWecqRAfzzYqRfGqVqRbtGzsD",(0x9b),3))),
Value=rQuwB.AutoPickupTools,
Callback=function(_Juc)
rQuwB.AutoPickupTools=_Juc
local l4h=_YA5Ux.Events.PIC_TLO
local EFW0A=workspace.Filter.SpawnedTools
local _Pj6s=((1<2))
local WA6h=tick()
if _Juc then
_cWCzq.AutopickupTools=EcPH.RenderStepped:Connect(function()
local function qVm()
local CId=(0x4*0x2+0x7)
local LyR=nil
for _DTg7,dsAvf in pairs(EFW0A:GetChildren())do
if dsAvf and jkXAR.Character and jkXAR.Character.HumanoidRootPart then
local _gsI8=dsAvf:FindFirstChild(((Owg[7]("beWfWfXccAef",(0x57),1))))or dsAvf:FindFirstChild(((Owg[7]("zAzAqRqzYAAAYDRsRqAWDXbV",(0xcb),2))))
if _gsI8 and(_gsI8:IsA(((Owg[7]("RzAcDqWc",(0xc8),2))))or _gsI8:IsA(((Owg[7]("cbtqGYtfVGtctDtf",(0xde),5)))))then
if jkXAR.Character and jkXAR.Character:FindFirstChild(((Owg[7]("fcWAWRXW",(0x92),2)) .. (Owg[7]("WbWffcfq",(0x92),2)) .. (Owg[7]("bbWYfcXG",(0x92),2)) .. (Owg[7]("bbWVfWXV",(0x92),2))))then
local lGhKk=(jkXAR.Character.HumanoidRootPart.Position-_gsI8.Position).Magnitude
if lGhKk<CId then
CId=lGhKk
LyR=dsAvf
end
end
end
end
end
return LyR
end
local aKT=qVm()
if aKT then
local _Vdp=aKT:FindFirstChild(((Owg[7]("VeWRVtfDczqD",(0xf7),3))))or aKT:FindFirstChild(((Owg[7]("tAVDVzzeVfYeAsYVYRYtqsqW",(0xf8),5))))
if _Vdp then
if _Pj6s then
l4h:FireServer(_Vdp)
_Pj6s=((2<1))
end
end
end
if _Pj6s==(((0x1-0x1)==0x2))and tick()-WA6h>=(1.5*1.0)then
_Pj6s=(((0x1+0x0)==0x1))
WA6h=tick()
end
end)
else
if _cWCzq.AutopickupTools then
_cWCzq.AutopickupTools:Disconnect()
_cWCzq.AutopickupTools=nil
end
end
end
})
NUZb3:Toggle({
Title=((Owg[7]("tWeGXRGqsc",(0x23),5)) .. (Owg[7]("XWtteAXeGf",(0x23),5)) .. (Owg[7]("eYsttYsReA",(0x23),5)) .. (Owg[7]("tfsXcX",(0x23),5))),
Desc=((Owg[7]("GRXtccVGesXqqs",(0x5d),6)) .. (Owg[7]("fbtVcDcWVbGfst",(0x5d),6)) .. (Owg[7]("WqcztbXcGzzYXW",(0x5d),6)) .. (Owg[7]("XWcqVqXYXqqe",(0x5d),6))),
Value=rQuwB.AutoPickupMoney,
Callback=function(V6o)
rQuwB.AutoPickupMoney=V6o
local _zPVJ=_YA5Ux.Events:FindFirstChild(((Owg[7]("efseessesReqeY",(0xc0),5))))
local _gGrB=workspace.Filter.SpawnedBread
local RlmZL=((not(0x1==0x0)))
local JQ7=tick()
if V6o then
_cWCzq.AutopickupMoney=EcPH.RenderStepped:Connect(function()
local function DXY()
local ixs7C=(0x10a-0xfb)
local _ksI=nil
for EaZ,_Vbk in pairs(_gGrB:GetChildren())do
if _Vbk and jkXAR.Character and jkXAR.Character.HumanoidRootPart then
local e3veC=(jkXAR.Character.HumanoidRootPart.Position-_Vbk.Position).Magnitude
if e3veC<ixs7C then
ixs7C=e3veC
_ksI=_Vbk
end
end
end
return _ksI
end
local hXy=DXY()
if hXy then
if RlmZL then
_zPVJ:FireServer(hXy)
RlmZL=(((1+1)==0x1))
end
end
if RlmZL==((not(0x0==0x0)))and tick()-JQ7>=(0x214-0x213)then
RlmZL=((not(0x1==0x0)))
JQ7=tick()
end
end)
else
if _cWCzq.AutopickupMoney then
_cWCzq.AutopickupMoney:Disconnect()
_cWCzq.AutopickupMoney=nil
end
end
end
})
local j2N=_s2n:Tab({Title=((Owg[7]("qeWXDAYGbcDb",(0x66),4))),Icon=((Owg[7]("tAVfVqVb",(0x16),2)))})
j2N:Slider({
Title=((Owg[7]("YsAADe",(0x58),3))),
Desc=((Owg[7]("fXGfGGRY",(0xd8),3)) .. (Owg[7]("sVcYcGzW",(0xd8),3)) .. (Owg[7]("eGAWsXRD",(0xd8),3)) .. (Owg[7]("cXXfetRY",(0xd8),3)) .. (Owg[7]("Rztf",(0xd8),3))),
Value={
Min=((70+0x279)-0x279),
Max=((120+0x2f7)-0x2f7),
Default=_xgM.FieldOfView
},
Callback=function(zFt)
if _cWCzq.cameraFOV then _cWCzq.cameraFOV:Disconnect()end
_cWCzq.cameraFOV=EcPH.RenderStepped:Connect(function()
_xgM.FieldOfView=zFt
end)
end
})
j2N:Slider({
Title=((Owg[7]("ccADqfbttDDDfVAXfbstzcYR",(0x1b),3))),
Desc=((Owg[7]("ztYAtXAAYtVG",(0xac),2)) .. (Owg[7]("VfYGtXqVRRVt",(0xac),2)) .. (Owg[7]("qsqDtsAWRYVV",(0xac),2)) .. (Owg[7]("VWqRtcRXqWVG",(0xac),2))),
Value={
Min=(0xb4-0xaa),
Max=((500+0x41)-0x41),
Default=jkXAR.CameraMaxZoomDistance
},
Callback=function(H5iS)
jkXAR.CameraMaxZoomDistance=H5iS
end
})
j2N:Slider({
Title=((Owg[7]("RYYDzqDDDcqYfVDYYfbAbWAG",(0x5c),2))),
Desc=((Owg[7]("AsWzbzAzbAff",(0xd1),5)) .. (Owg[7]("AsWcWzAYfYDq",(0xd1),5)) .. (Owg[7]("AefDDDAGfGWb",(0xd1),5))),
Value={
Min=(7.1+0x1-0x1),
Max=((25+0x31c)-0x31c),
Default=(7.1+0x1-0x1)
},
Callback=function(OQX)
if _cWCzq.JumpHeight then _cWCzq.JumpHeight:Disconnect()end
_cWCzq.JumpHeight=EcPH.RenderStepped:Connect(function()
if jkXAR.Character and jkXAR.Character:FindFirstChild(((Owg[7]("zVGWtttGtDGcGtGb",(0xdf),5))))then
jkXAR.Character.Humanoid.UseJumpPower=((2<1))
jkXAR.Character.Humanoid.JumpHeight=OQX
end
end)
end
})
if(((3013*251+3)%36)>=0x24)then end
j2N:Toggle({
Title=((Owg[7]("qfWebfYAfcfWRfbAcRAbXbXX",(0x71),4))),
Desc=((Owg[7]("YtDcfbqWfYDeAqbfbzAebsbs",(0x46),5))),
Value=rQuwB.Infstamina,
Callback=function(HhX)
rQuwB.Infstamina=HhX
if HhX then
task.spawn(function()
while rQuwB.Infstamina do
if z9QAZ.Infstamina==((Owg[7]("ReRVRcAVbA",(0xd6),2)))then
local h2MZ={}
local function _NYl()
for _UvPWd,UZ3Z in pairs(getgc((((0x1+0x0)==0x1))))do
if type(UZ3Z)==((Owg[7]("GztztVtWzR",(0xf1),6)))and rawget(UZ3Z,((Owg[7]("bs",(0x78),6))))then
table.insert(h2MZ,UZ3Z)
end
end
end
local rPdqg=pcall(_NYl)
if rPdqg then
for uli7,_n6R in pairs(h2MZ)do
_n6R.S=(0x17*0x4+0x8)
end
end
elseif z9QAZ.Infstamina==((Owg[7]("scXWsbeeGctXGzcAVAVDzs",(0xf1),6)))then
if jkXAR.Character then
local _BOIw=jkXAR.Character:FindFirstChild(((Owg[7]("RYqzDtAeVXGfWDtY",(0x22),3))))
if _BOIw and not _BOIw:GetAttribute(((Owg[7]("GRVttbVRzXzbqb",(0xc4),6))))then
_BOIw:SetAttribute(((Owg[7]("AbDYbXbGbbbXWq",(0x13),4))),((1<2)))
end
end
jkXAR.CharacterAdded:Connect(function(pQl4)
if rQuwB.Infstamina and pQl4 and pQl4:WaitForChild(((Owg[7]("eqXqczcVcRcWezef",(0xc6),5))))then
local QgVv=pQl4:FindFirstChild(((Owg[7]("fDDGDeDRDVDRDAfA",(0x24),5))))
if QgVv and not QgVv:GetAttribute(((Owg[7]("bGDYWXWGWbfXfX",(0xad),2))))then
QgVv:SetAttribute(((Owg[7]("bcsWsceXXqXVzX",(0x68),1))),(((0x1+0x0)==0x1)))
end
end
end)
end
EcPH.RenderStepped:Wait()
end
end)
else
if jkXAR.Character then
local _q3i=jkXAR.Character:FindFirstChild(((Owg[7]("zVGWtAVDVGVqzezb",(0xba),4))))
if _q3i then
_q3i:SetAttribute(((Owg[7]("WzcsfRczcWXRsR",(0x27),6))),nil)
end
end
end
end
})
if Owg[6](Owg[10][3])~=2892604494 then error(0xe625) end
j2N:Dropdown({
Title=((Owg[7]("VXWbDbqYDR",(0x6b),1)) .. (Owg[7]("XzYWbcfeAV",(0x6b),1)) .. (Owg[7]("cbWXqAfVWR",(0x6b),1)) .. (Owg[7]("VXDYfq",(0x6b),1))),
Desc=((Owg[7]("VtbcqbtD",(0x3d),3)) .. (Owg[7]("WXXVXfzR",(0x3d),3)) .. (Owg[7]("ccRcfAsA",(0x3d),3)) .. (Owg[7]("VtbeWDRD",(0x3d),3)) .. (Owg[7]("bDfY",(0x3d),3))),
Values={((Owg[7]("qXRVAGbRbY",(0x9b),5))),((Owg[7]("eeetesqWGWGcGbtVtqVetb",(0x9b),4)))},
Value=z9QAZ.Infstamina,
Multi=((0x0==0x1)),
AllowNone=((2<1)),
Callback=function(jk9)
z9QAZ.Infstamina=jk9
end
})
if(((2346*1604+6)%24)>=0x18)then end
j2N:Toggle({
Title=((Owg[7]("VsAVAszsAfDXzWbAAeYXAWbAYfbAbA",(0x44),4))),
Desc=((Owg[7]("cYcfVcsVeRzDtXGcYR",(0x46),6)) .. (Owg[7]("XDscVcsqGYzRtDeqYY",(0x46),6))),
Value=rQuwB.Nofalldamage,
Callback=function(_AkQ)
rQuwB.Nofalldamage=_AkQ
if _AkQ then
if jkXAR.Character then
local mXpHh=Instance.new(((Owg[7]("YAYRRqRAbtAbDVAWDqfq",(0xba),2))))
mXpHh.Parent=jkXAR.Character
mXpHh.Visible=((0x0==0x1))
end
jkXAR.CharacterAdded:Connect(function(HOC)
if rQuwB.Nofalldamage and HOC and HOC:WaitForChild(((Owg[7]("RtYtAWRz",(0x5),1)) .. (Owg[7]("qeqfARRs",(0x5),1)) .. (Owg[7]("AfqfADAs",(0x5),1)) .. (Owg[7]("AbqXRXAs",(0x5),1))))and HOC:WaitForChild(((Owg[7]("RYWzctYeWXRfRDfY",(0x82),3))))then
local qtrgD=Instance.new(((Owg[7]("XWXbsAsWtqGcGYGXGAzA",(0x37),2))))
qtrgD.Parent=HOC
qtrgD.Visible=((2<1))
end
end)
else
if jkXAR.Character then
for _VuaCF,_sFaRT in pairs(jkXAR.Character:GetChildren())do
if _sFaRT:IsA(((Owg[7]("XzfeftcYcDecXsXAXYsV",(0x59),4))))and _sFaRT.Visible==(((0x1-0x1)==0x2))then
_sFaRT:Destroy()
end
end
end
end
end
})
if Owg[6](Owg[10][4])~=586264234 then error(0xbd27) end
j2N:Toggle({
Title=((Owg[7]("czXYVtGqeAqs",(0x5c),6))),
Desc=((Owg[7]("zYccsbYXbefWRYWqqA",(0x56),1)) .. (Owg[7]("zGecctYcDRDsRAWsAt",(0x56),1))),
Value=rQuwB.Noclip,
Callback=function(GAy)
rQuwB.Noclip=GAy
if GAy then
_cWCzq.Noclip=EcPH.RenderStepped:Connect(function()
local _Zbe8=jkXAR.Character
if _Zbe8 then
for Jfup,iOzL3 in pairs(_Zbe8:GetDescendants())do
if iOzL3:IsA(((Owg[7]("cqRsRbfGzXVRqtWb",(0x36),3))))and iOzL3.CanCollide then
iOzL3.CanCollide=((0x0==0x1))
end
end
end
end)
else
if _cWCzq.Noclip then
_cWCzq.Noclip:Disconnect()
_cWCzq.Noclip=nil
end
end
end
})
j2N:Toggle({
Title=((Owg[7]("YWYeWtYAYsccRYbcXWWYcGet",(0xa6),6))),
Desc=((Owg[7]("eAVqzfGVYc",(0x1b),4)) .. (Owg[7]("YReWRXYWGW",(0x1b),4)) .. (Owg[7]("YfYsGGYsqe",(0x1b),4)) .. (Owg[7]("eqYRzeGqAe",(0x1b),4)) .. (Owg[7]("YW",(0x1b),4))),
Value=rQuwB.FakeDown,
Callback=function(mpz)
rQuwB.FakeDown=mpz
if mpz then
local _eQg=CharStats(jkXAR).Downed
_eQg.Value=((0x0==0x0))
_eQg:GetPropertyChangedSignal(((Owg[7]("GDzVzqVGVA",(0x71),5)))):Connect(function()
if rQuwB.FakeDown then
_eQg.Value=((not(0x1==0x0)))
end
end)
else
CharStats(jkXAR).Downed.Value=((0x0==0x1))
end
end
})
j2N:Toggle({
Title=((Owg[7]("AVztVebc",(0xc),6)) .. (Owg[7]("zsDsqGYq",(0xc),6)) .. (Owg[7]("zqtDDAze",(0xc),6)) .. (Owg[7]("AtYGqYbs",(0xc),6)) .. (Owg[7]("qRzt",(0xc),6))),
Desc=((Owg[7]("XcttVtctbc",(0x71),3)) .. (Owg[7]("GGXsbVYeRG",(0x71),3)) .. (Owg[7]("GsXXeseVXV",(0x71),3)) .. (Owg[7]("AcGtsVstXc",(0x71),3)) .. (Owg[7]("AXcGGeet",(0x71),3))),
Value=rQuwB.Stopneckmove,
Callback=function(oAga)
rQuwB.Stopneckmove=oAga
if oAga then
if jkXAR.Character then
jkXAR.Character:SetAttribute(((Owg[7]("XVXYXYsRsAGtGzsWtttVVXtezbVt",(0xe0),6))),(((2-1)==0x1)))
end
jkXAR.CharacterAdded:Connect(function(J3s)
if J3s and J3s:FindFirstChild(((Owg[7]("fcDcbfDWDsDVDfDz",(0xa2),5))))then
if rQuwB.Stopneckmove then
J3s:SetAttribute(((Owg[7]("teeztbGAtsGfzsttteVYVVzeVfVW",(0x9d),4))),(((2-1)==0x1)))
end
else
repeat task.wait()until J3s and J3s:FindFirstChild(((Owg[7]("sYfzRtResXffGDqY",(0xf2),3))))
if rQuwB.Stopneckmove then
J3s:SetAttribute(((Owg[7]("ccWGcRfqfffDXfcsccXVXescXDXA",(0x4a),4))),(((2-1)==0x1)))
end
end
end)
else
if jkXAR.Character then
jkXAR.Character:SetAttribute(((Owg[7]("bzAAWXDfbVbefVbYbzWbWRfzfefs",(0x21),4))),nil)
end
end
end
})
if Owg[6](Owg[10][1])~=4068462375 then error(0x42bd) end
j2N:Toggle({
Title=((Owg[7]("XbVRzYsRzDszGessccVzbXWq",(0xfd),1))),
Desc=((Owg[7]("XXeqbYsVssfcsAGDcs",(0xd),2)) .. (Owg[7]("eXXzbYXAeYfcGRszcz",(0xd),2))),
Value=rQuwB.Unbreaklimbs,
Callback=function(ZKsmS)
rQuwB.Unbreaklimbs=ZKsmS
local csINc=CharStats(jkXAR).HealthValues
local function MBf()
for oSsKz,_c2z1 in pairs(csINc:GetChildren())do
for KUSX,_MynA in pairs(_c2z1:GetChildren())do
if _MynA and _MynA.Name==((Owg[7]("XYsYGYqYbqtA",(0x80),3)))then
if rQuwB.Unbreaklimbs then
_MynA.Value=(((1+1)==0x1))
_MynA:GetPropertyChangedSignal(((Owg[7]("zqbDsWteDz",(0x5d),3)))):Connect(function()
if rQuwB.Unbreaklimbs then
_MynA.Value=(((1+1)==0x1))
end
end)
end
end
end
end
end
MBf()
csINc.ChildAdded:Connect(MBf)
end
})
local Y6hZ=_s2n:Tab({Title=((Owg[7]("WYfXRqfbXGAb",(0x55),2))),Icon=((Owg[7]("qcYXAVAWbA",(0xff),1)))})
Y6hZ:Toggle({
Title=((Owg[7]("AtbAVYVeqzYbsWcecXGRDDYt",(0xe4),3))),
Desc=((Owg[7]("DRXYeRbRXfcDWYGAsbfYsYeVcttbGW",(0xac),4))),
Value=rQuwB.Meleeaura,
Callback=function(BLyE)
rQuwB.Meleeaura=BLyE
if BLyE then
local Z6L=_YA5Ux.Events[((Owg[7]("GVtVtctbeDeb",(0xef),5)))]
local Hp8R=_YA5Ux.Events[((Owg[7]("GqGcGsGfeVsfDD",(0x76),5)))]
local _I0T9Q
local Xbu=nil
local _A5W=tick()
local sZmj=tick()
local Bu7a1=(0.1+0x0)
local OSu={
Fists=(0.05+0x1-0x1),Knuckledusters=(0.05+0x0),Nunchucks=(0.05*1.0),Shiv=(0.05+0x1-0x1),
Bat=(0x160-0x15f),[((Owg[7]("ffDRbqDqDRqWWsfDWW",(0xa5),5)))]=(0x259-0x258),Chainsaw=(2.5+0x1-0x1),Balisong=(0.05+0x1-0x1),
Rambo=(0.3+0x0),Shovel=(0x36-0x33),Sledgehammer=(0x2*0x1+0x0),Katana=(0.1+0x1-0x1),
Wrench=(0.1+0x0),FireAxe=(2.6+0x1-0x1)
}
local function cAoO(bSPn)
if not(bSPn and bSPn:FindFirstChild(((Owg[7]("AtYtqsAs",(0xf5),1)))))then return end
local QGjE=jkXAR.Character
if not QGjE then return end
local _ds2I=QGjE:FindFirstChildOfClass(((Owg[7]("GYzfVDYR",(0xd5),1))))
if not _ds2I then return end
local fPJd=_ds2I:FindFirstChild(((Owg[7]("VWGVtctXtcqstWVVzezzVf",(0xab),4))))
if not fPJd then return end
local jlv1m=fPJd:FindFirstChild(((Owg[7]("GAqAYfYVRRYR",(0xb0),6))))
if not jlv1m then return end
if tick()-sZmj>=Bu7a1 then
local _FCa0=Z6L:InvokeServer(((Owg[7]("sWqGYAqf",(0x1a),4))),tick(),_ds2I,((Owg[7]("tstRzsVbzsYRRc",(0x24),2))),((Owg[7]("YRAWADRVRYRY",(0x14),5))),tick(),((not(0x1==0x0))))
Bu7a1=OSu[_ds2I.Name]or(0.5+0x1-0x1)
if JtNc.MeleeAura.ShowAnim then
local J0JP=jkXAR.Character.Humanoid.Animator:LoadAnimation(jlv1m)
J0JP:Play()
J0JP:AdjustSpeed((1.3*1.0))
end
task.wait((0.3+0x1-0x1)+math.random()*(0.2*1.0))
if _ds2I then
local HiGM=_ds2I:FindFirstChild(((Owg[7]("cYbXqYVXsYzeGYYXXqDXbYes",(0xb8),3))))or _ds2I:FindFirstChild(((Owg[7]("qRbGDVffWsWG",(0x30),1))))or jkXAR.Character:FindFirstChild(((Owg[7]("WDbsbfbbDVqfWbbADA",(0x1f),5))))
local jpyBw={
((Owg[7]("AsRRDtXf",(0xc8),6))),tick(),_ds2I,((Owg[7]("RbqGctsbAzGqsztWXt",(0xc9),3))),_FCa0,((not(0x1==0x0))),HiGM,
bSPn:FindFirstChild(_I0T9Q),bSPn,
jkXAR.Character.HumanoidRootPart.Position,
bSPn:FindFirstChild(_I0T9Q).Position
}
if _ds2I.Name==((Owg[7]("bsWDXVceeesessGX",(0x61),1)))then
for ceT9=(0x131-0x130),(0x375-0x366)do Hp8R:FireServer(unpack(jpyBw))end
else
Hp8R:FireServer(unpack(jpyBw))
end
sZmj=tick()
end
end
end
task.spawn(function()
while rQuwB.Meleeaura do
local _D4pQe=jkXAR.Character or jkXAR.CharacterAdded:Wait()
if _D4pQe then
local eiRD=_D4pQe:FindFirstChild(((Owg[7]("qXDYDsDe",(0x29),1)) .. (Owg[7]("RzbeDVDV",(0x29),1)) .. (Owg[7]("YAbeDcbV",(0x29),1)) .. (Owg[7]("YYbbbbbV",(0x29),1))))
if eiRD then
for c2c,JwbL in pairs(dVGT:GetPlayers())do
if JwbL==jkXAR then continue end
local hHKu=JwbL.Character
if not hHKu then continue end
local ITW1r=hHKu:FindFirstChild(((Owg[7]("XssseYecscsGsXsX",(0x51),5)) .. (Owg[7]("cqeqeAstXWsReReX",(0x51),5))))
if not ITW1r then continue end
if(eiRD.Position-ITW1r.Position).Magnitude>=JtNc.MeleeAura.Distance then continue end
local IFLR=hHKu:FindFirstChildOfClass(((Owg[7]("bVWGfefAfzcDXbfY",(0x46),6))))
if not IFLR or IFLR.Health==(0x1fd-0x1fd)then continue end
if hHKu:FindFirstChildOfClass(((Owg[7]("VAGzGYtbVcqGVVVfVbzR",(0xad),4))))then continue end
if JtNc.MeleeAura.CheckWhiteList and table.find(OTzGo,JwbL)then continue end
if JtNc.MeleeAura.CheckTeam and JwbL.Team==jkXAR.Team then continue end
if JtNc.MeleeAura.CheckDowned and CharStats(JwbL).Downed.Value then continue end
local _upgn=#JtNc.MeleeAura.TargetParts
if _upgn==(0x0-0x0)then
_I0T9Q=((Owg[7]("cYcfXDcq",(0x37),6)))
elseif _upgn==(0xf4-0xf3)then
_I0T9Q=JtNc.MeleeAura.TargetParts[(0xd-0xc)]
else
if tick()-_A5W>=(0.2*1.0)then
Xbu=JtNc.MeleeAura.TargetParts[math.random((0x77-0x76),_upgn)]
_A5W=tick()
end
_I0T9Q=Xbu or JtNc.MeleeAura.TargetParts[(0x1c9-0x1c8)]
end
cAoO(hHKu)
end
end
end
EcPH.Heartbeat:Wait()
end
end)
end
end
})
if Owg[6](Owg[10][2])~=1505783376 then error(0x3973) end
Y6hZ:Toggle({
Title=((Owg[7]("WWXDbcXVeAWzXYeVfRsRtzXc",(0x2),2))),
Desc=((Owg[7]("GtYqzzte",(0x27),4)) .. (Owg[7]("qzzVGfRV",(0x27),4)) .. (Owg[7]("zcGARWzf",(0x27),4)) .. (Owg[7]("GVRVqbte",(0x27),4)) .. (Owg[7]("Yzzt",(0x27),4))),
Value=JtNc.MeleeAura.ShowAnim,
Callback=function(gxCz)
JtNc.MeleeAura.ShowAnim=gxCz
end
})
if Owg[6](Owg[10][3])~=2892604494 then error(0x2984) end
local _ehH=_s2n:Tab({Title=((Owg[7]("VXGqbtzDRtGq",(0x29),3))),Icon=((Owg[7]("YfYsRb",(0xe6),2)))})
_ehH:Toggle({
Title=((Owg[7]("qqzfqz",(0xc9),4))),
Desc=((Owg[7]("fbsXWDsVeY",(0xa8),3)) .. (Owg[7]("WYDtWfbXfD",(0xa8),3)) .. (Owg[7]("tbqGqYDGAb",(0xa8),3)) .. (Owg[7]("eWXGcY",(0xa8),3))),
Value=rQuwB.ESP,
Callback=function(_ddM)
rQuwB.ESP=_ddM
if _ddM then
_cWCzq.ESP=EcPH.Heartbeat:Connect(function()
if JtNc.ESP.Highlight then
for TrV6,Dmz in pairs(dVGT:GetPlayers())do
if Dmz~=jkXAR then
local GIr8=Dmz.Character
if GIr8 and not GIr8:FindFirstChild(((Owg[7]("tzDXcqsesRRtsDczGD",(0x37),3))))then
local EY6=Instance.new(((Owg[7]("scAYVXzYcXXYcXbYRe",(0xd8),3))))
EY6.Parent=GIr8
EY6.FillTransparency=(0x2f2-0x2f1)
end
end
end
dVGT.PlayerAdded:Connect(function(_x5E3)
if rQuwB.ESP then
local p4IX=_x5E3.Character or _x5E3.CharacterAdded:Wait()
if p4IX and JtNc.ESP.Highlight and not p4IX:FindFirstChild(((Owg[7]("VAVqzczAqzqDYGYfqz",(0xb8),6))))then
local HT4=Instance.new(((Owg[7]("tDtYbtfXWbVYDtWXAf",(0xc4),3))))
HT4.Parent=p4IX
HT4.FillTransparency=((1+0x11d)-0x11d)
end
end
end)
else
for _PZlGX,dHfY in pairs(dVGT:GetPlayers())do
if dHfY~=jkXAR then
local _QQDW=dHfY.Character
if _QQDW then
local _OqJ=_QQDW:FindFirstChild(((Owg[7]("GRsWeteYeRGsGYGbGV",(0x8e),4))))
if _OqJ then _OqJ:Destroy()end
end
end
end
end
end)
else
if _cWCzq.ESP then
_cWCzq.ESP:Disconnect()
_cWCzq.ESP=nil
end
for MXU,e80L in pairs(dVGT:GetPlayers())do
if e80L~=jkXAR then
local _GIK2=e80L.Character
if _GIK2 then
local _hNzT=_GIK2:FindFirstChild(((Owg[7]("escGczeAsRtcGAzzVV",(0x78),1))))
if _hNzT then _hNzT:Destroy()end
end
end
end
end
end
})
if Owg[6](Owg[10][4])~=586264234 then error(0x1101) end
_ehH:Toggle({
Title=((Owg[7]("XssffesetccYGqGesczeVzec",(0xdf),2))),
Desc=((Owg[7]("YcbeWARGbeWG",(0x75),4)) .. (Owg[7]("YeWVDtRXWYbq",(0x75),4)) .. (Owg[7]("YGfYDbRGbsfD",(0x75),4)) .. (Owg[7]("YsfcbRRebfbD",(0x75),4))),
Value=JtNc.ESP.Highlight,
Callback=function(Fdf2b)
JtNc.ESP.Highlight=Fdf2b
end
})
_ehH:Toggle({
Title=((Owg[7]("qzARbYXcDzGbsfResXeADfGt",(0xd4),3))),
Desc=((Owg[7]("WWfWRfWscWDe",(0x4f),2)) .. (Owg[7]("cGcVRDXcXYDe",(0x4f),2)) .. (Owg[7]("bWbYRDcActDe",(0x4f),2))),
Value=rQuwB.ArmsChams,
Callback=function(_uRi)
rQuwB.ArmsChams=_uRi
local _Soc=_xgM:WaitForChild(((Owg[7]("RWAcAqDDAeWVbbWRWc",(0x6d),6))))
if _uRi then
_Soc[((Owg[7]("eqGVXWcVVetWVVtV",(0xed),6)))].Material=Enum.Material.ForceField
_Soc[((Owg[7]("DVAGAAAfAqXXftDYbe",(0x14),4)))].Material=Enum.Material.ForceField
else
_Soc[((Owg[7]("DzDYcXsYbDfXfYXY",(0x93),2)))].Material=Enum.Material.Plastic
_Soc[((Owg[7]("WsDGDbDfbcqXbfWYft",(0x26),5)))].Material=Enum.Material.Plastic
end
jkXAR.CharacterAdded:Connect(function(_jafrZ)
repeat task.wait()until _jafrZ and _jafrZ.Parent
local _Ympp=_xgM:WaitForChild(((Owg[7]("WGDVDYbWWADDDGfqfV",(0xa5),5))))
if rQuwB.ArmsChams then
_Ympp[((Owg[7]("eeXfseXRzetzsAet",(0x7b),4)))].Material=Enum.Material.ForceField
_Ympp[((Owg[7]("WXDfbVbRbesDXcWGWW",(0x2f),4)))].Material=Enum.Material.ForceField
else
_Ympp[((Owg[7]("zfVAVfVVAfRezzqX",(0xc7),4)))].Material=Enum.Material.Plastic
_Ympp[((Owg[7]("WzWYsXGYfDcfXzXDeR",(0x6c),2)))].Material=Enum.Material.Plastic
end
end)
end
})
if(((1274*506+1)%31)>=0x1f)then end
local Fgz47={
Enabled=((not(0x1==0x0))),
TeamCheck=(((0x1+0x0)==0x1)),
MaxDistance=(0x1c*0x7+0x4),
FontSize=(0x4*0x2+0x3),
FadeOut={
OnDistance=((1<2)),
OnDeath=(((1+1)==0x1)),
OnLeave=((0x0==0x1)),
},
Options={
Teamcheck=((0x0==0x1)),TeamcheckRGB=Color3.fromRGB((0xec-0xec),((255+0x32c)-0x32c),(0x36e-0x36e)),
Friendcheck=((not(0x1==0x0))),FriendcheckRGB=Color3.fromRGB((0x0-0x0),((255+0x266)-0x266),(0x0-0x0)),
Highlight=(((0x1-0x1)==0x2)),HighlightRGB=Color3.fromRGB((0xef1-0xdf2),(0x18c-0x18c),(0xeb-0xeb)),
},
Drawing={
Chams={
Enabled=(((0x1+0x0)==0x1)),
Thermal=(((2-1)==0x1)),
FillRGB=Color3.fromRGB((0x8*0x1f+0x7),(0x14c8-0x143c),((0+0x249)-0x249)),
Fill_Transparency=(0x1a*0x3+0x16),
OutlineRGB=Color3.fromRGB((0x1c*0x9+0x3),(0x460-0x3d4),((0+0x220)-0x220)),
Outline_Transparency=(0x8fc-0x898),
VisibleCheck=(((2-1)==0x1)),
},
Names={
Enabled=((1<2)),
RGB=Color3.fromRGB((0x1ef-0xf0),(0x1e*0x8+0xf),(0x26a-0x16b)),
},
Flags={
Enabled=((1<2)),
},
Distances={
Enabled=((0x0==0x0)),
Position=((Owg[7]("fffAWYfc",(0x47),1))),
RGB=Color3.fromRGB((0x358-0x259),(0x1ae5-0x19e6),(0x15*0x2+0xd5)),
},
Weapons={
Enabled=(((2-1)==0x1)),WeaponTextRGB=Color3.fromRGB((0x1ce3-0x1be4),(0x10*0x8+0xc),((0+0x7a)-0x7a)),
Outlined=(((1+1)==0x1)),
Gradient=((not(0x0==0x0))),
GradientRGB1=Color3.fromRGB((0x2c8-0x1c9),(0x70*0x2+0x1f),(0x16e9-0x15ea)),GradientRGB2=Color3.fromRGB(((255+0x193)-0x193),(0x1e6-0x15a),((0+0x148)-0x148)),
},
Healthbar={
Enabled=((1<2)),
HealthText=((not(0x1==0x0))),Lerp=(((1+1)==0x1)),HealthTextRGB=Color3.fromRGB((0x5*0x2+0xf5),(0x1c1-0x135),((0+0x157)-0x157)),
Width=(2.5+0x1-0x1),
Gradient=((1<2)),GradientRGB1=Color3.fromRGB((0xbb8-0xaf0),(0x0-0x0),(0x0-0x0)),GradientRGB2=Color3.fromRGB(((60+0x2d7)-0x2d7),(0x438-0x3fc),(0x12*0x2+0x59)),GradientRGB3=Color3.fromRGB(((255+0xc9)-0xc9),(0x1e*0x4+0x14),((0+0x22f)-0x22f)),
},
Boxes={
Animate=(((2-1)==0x1)),
RotationSpeed=(0x463-0x337),
Gradient=(((0x1-0x1)==0x2)),GradientRGB1=Color3.fromRGB((0x1fe0-0x1ee1),((140+0x208)-0x208),(0x0-0x0)),GradientRGB2=Color3.fromRGB((0xac-0xac),(0x354-0x354),(0x1f3-0x1f3)),
GradientFill=(((2-1)==0x1)),GradientFillRGB1=Color3.fromRGB(((255+0x383)-0x383),((140+0x229)-0x229),(0x18a-0x18a)),GradientFillRGB2=Color3.fromRGB((0x320-0x320),(0x18b-0x18b),(0x249-0x249)),
Filled={
Enabled=((1<2)),
Transparency=(0.75*1.0),
RGB=Color3.fromRGB((0x1d2-0x1d2),(0x0-0x0),(0x17c-0x17c)),
},
Full={
Enabled=(((0x1+0x0)==0x1)),
RGB=Color3.fromRGB((0x1d*0x2+0xc5),((255+0x1e7)-0x1e7),((255+0x2ae)-0x2ae)),
},
Corner={
Enabled=(((2-1)==0x1)),
RGB=Color3.fromRGB((0x8*0x1f+0x7),(0x1d*0x2+0x52),((0+0x74)-0x74)),
},
},
},
}
if Owg[6](Owg[10][1])~=4068462375 then error(0x2eb7) end
local _te8Z={}
do
local _v4p,_PRL,_S2O0,Lcsi,tDOh=game:GetService(((Owg[7]("zGVXYRDVDXYbGzVeAf",(0x35),3)))),game:GetService(((Owg[7]("tReDGqVqtAtetGVVzXzG",(0xa8),4)))),game:GetService(((Owg[7]("bGAbDbARbeDADf",(0x20),4)))),game:GetService(((Owg[7]("fRbebtWzcRWXfs",(0x39),4)))),game:GetService(((Owg[7]("YXYXYbYYRDAGAYbb",(0xcf),2))))
if Owg[6](Owg[10][2])~=1505783376 then error(0xd78c) end
local VRD=_S2O0.LocalPlayer
local QV9=_v4p.CurrentCamera
local _ruo=_v4p.CurrentCamera
local mBVf=nil
local tTIC={}
if Owg[6](Owg[10][3])~=2892604494 then error(0xbb6b) end
local _hWII=(Owg[9])({14,1,10},{(0x2fd-0x2d0)})
if(((2924*3361+1)%52)>=0x34)then end
local kRvY=tick()
local function z1gOk(_Df7,I4V8)
if not _Df7 then return end
local hRsjP=math.max((0.1*1.0),(0xaa-0xa9)-(I4V8/Fgz47.MaxDistance))
if _Df7:IsA(((Owg[7]("YcRGDVDffGbGbcDRDc",(0x1c),5))))then
_Df7.TextTransparency=(Owg[9])({14,1,5,1,4},{(0x18-0x17)},hRsjP)
elseif _Df7:IsA(((Owg[7]("stszsbetsYGAtVtYVWte",(0xed),6))))then
_Df7.ImageTransparency=(Owg[9])({14,1,5,1,4},{(0x129-0x128)},hRsjP)
elseif _Df7:IsA(((Owg[7]("DsDeDVDRDffzcqce",(0xa0),2))))then
_Df7.Transparency=(Owg[9])({14,1,5,1,4},{((1+0x304)-0x304)},hRsjP)
elseif _Df7:IsA(((Owg[7]("RGqbbscRfs",(0x69),3))))then
_Df7.BackgroundTransparency=(Owg[9])({14,1,5,1,4},{((1+0xcc)-0xcc)},hRsjP)
elseif _Df7:IsA(((Owg[7]("zXzXDWWffDzbDRWAAR",(0xc1),3))))then
_Df7.FillTransparency=(Owg[9])({14,1,5,1,4},{(0x81-0x80)},hRsjP)
if Owg[6](Owg[10][4])~=586264234 then error(0xda54) end
_Df7.OutlineTransparency=(Owg[9])({14,1,5,1,4},{(0x320-0x31f)},hRsjP)
end
end
local function _Xmx(b4Bt)
if not mBVf then return end
if tTIC[b4Bt]then return end
local fBt9=_p7B(((Owg[7]("fRbbDefqWb",(0x36),1))),{Parent=mBVf,BackgroundColor3=Color3.fromRGB(((0+0x1ae)-0x1ae),(0x207-0x207),((0+0x2be)-0x2be)),BackgroundTransparency=(0.75*1.0),BorderSizePixel=(0x26e-0x26e)})
if Owg[6](Owg[10][1])~=4068462375 then error(0x640d) end
local aunHY=_p7B(((Owg[7]("qbYWRtzfYtYzYzRcYDYA",(0xde),4))),{Parent=fBt9,Enabled=Fgz47.Drawing.Boxes.GradientFill,Color=ColorSequence.new{ColorSequenceKeypoint.new(((0+0x15d)-0x15d),Fgz47.Drawing.Boxes.GradientFillRGB1),ColorSequenceKeypoint.new((0x1fd-0x1fc),Fgz47.Drawing.Boxes.GradientFillRGB2)}})
local lD7e=_p7B(((Owg[7]("AeDGAfReRRAsAADV",(0x4),4))),{Parent=fBt9,Enabled=Fgz47.Drawing.Boxes.Gradient,Transparency=((0+0x6d)-0x6d),Color=Color3.fromRGB(((255+0x2ae)-0x2ae),(0x33c-0x23d),(0x6d*0x2+0x25)),LineJoinMode=Enum.LineJoinMode.Miter})
if(((3195*2106+1)%21)==0x14)then end
local _JejT=_p7B(((Owg[7]("GDtYVYVDzqqszqRRRfRR",(0xf9),2))),{Parent=lD7e,Enabled=Fgz47.Drawing.Boxes.Gradient,Color=ColorSequence.new{ColorSequenceKeypoint.new(((0+0x73)-0x73),Fgz47.Drawing.Boxes.GradientRGB1),ColorSequenceKeypoint.new((0x2eb-0x2ea),Fgz47.Drawing.Boxes.GradientRGB2)}})
local _eel=_p7B(((Owg[7]("YtXYDbDcYz",(0xc),3))),{Parent=mBVf,BackgroundColor3=Color3.fromRGB((0x5b*0x2+0x49),(0x71*0x2+0x1d),(0x6e*0x2+0x23)),BackgroundTransparency=(0x221-0x221)})
if(((227*3551+5)%24)>=0x18)then end
local PA4s=_p7B(((Owg[7]("XAsDsYGesc",(0x1d),6))),{Parent=mBVf,ZIndex=(Owg[9])({14,1,10},{(0x2c5-0x2c4)}),BackgroundColor3=Color3.fromRGB((0x25b-0x25b),(0x9-0x9),(0x0-0x0)),BackgroundTransparency=(0x119-0x119)})
local RbkQ=_p7B(((Owg[7]("cGcbzctqzDzGVRYeqzRq",(0xa1),1))),{Parent=_eel,Enabled=Fgz47.Drawing.Healthbar.Gradient,Rotation=(Owg[9])({14,1,10},{((90+0x337)-0x337)}),Color=ColorSequence.new{ColorSequenceKeypoint.new((0x2a9-0x2a9),Fgz47.Drawing.Healthbar.GradientRGB1),ColorSequenceKeypoint.new((0.5*1.0),Fgz47.Drawing.Healthbar.GradientRGB2),ColorSequenceKeypoint.new((0xf1-0xf0),Fgz47.Drawing.Healthbar.GradientRGB3)}})
if(((4030*2105+3)%18)==0x8)then end
local dHNk=_p7B(((Owg[7]("stsssRetGXGVGWtYGX",(0xfe),6))),{Parent=mBVf,FillTransparency=((1+0x235)-0x235),OutlineTransparency=(0x231-0x231),OutlineColor=Color3.fromRGB((0x10ef-0xff0),((140+0x210)-0x210),(0x0-0x0)),DepthMode=((Owg[7]("zszRVqqAztRsAXRsDXAfYb",(0x9b),6)))})
local _xlsyS=_p7B(((Owg[7]("bRAeDYDsDf",(0x1c),4))),{Parent=mBVf,BackgroundColor3=Fgz47.Drawing.Boxes.Corner.RGB,Position=UDim2.new(((0+0x25d)-0x25d),(0x286-0x286),(0xb0-0xb0),((0+0x169)-0x169))})
if Owg[6](Owg[10][2])~=1505783376 then error(0x5d45) end
local Idu=_p7B(((Owg[7]("AfYqRWRzAG",(0x1),4))),{Parent=mBVf,BackgroundColor3=Fgz47.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x21c-0x21c),(0x229-0x229),(0x2a0-0x2a0),(0x143-0x143))})
local aMU=_p7B(((Owg[7]("szsVeYsfVs",(0x50),2))),{Parent=mBVf,BackgroundColor3=Fgz47.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x25b-0x25b),(0x7d-0x7d),(0x2e8-0x2e8),(0x181-0x181))})
local _UBSH=_p7B(((Owg[7]("VVVfzAzRzX",(0xee),5))),{Parent=mBVf,BackgroundColor3=Fgz47.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x173-0x173),(0x31b-0x31b),(0x46-0x46),(0x1a-0x1a))})
local _oVRj=_p7B(((Owg[7]("GbGDtfttqq",(0x2a),2))),{Parent=mBVf,BackgroundColor3=Fgz47.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x21a-0x21a),(0xd1-0xd1),((0+0x290)-0x290),(0x367-0x367))})
if Owg[6](Owg[10][3])~=2892604494 then error(0xb6b8) end
local _OFj=_p7B(((Owg[7]("WWfffDXVfe",(0x4a),6))),{Parent=mBVf,BackgroundColor3=Fgz47.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x115-0x115),(0x176-0x176),(0x120-0x120),((0+0x2f4)-0x2f4))})
if Owg[6](Owg[10][4])~=586264234 then error(0xa2dd) end
local i3Sb=_p7B(((Owg[7]("DqRXAzAcAb",(0xa),4))),{Parent=mBVf,BackgroundColor3=Fgz47.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x57-0x57),(0x171-0x171),(0x1ab-0x1ab),(0x31f-0x31f))})
local _NnL=_p7B(((Owg[7]("YGVbqezDqY",(0xd6),4))),{Parent=mBVf,BackgroundColor3=Fgz47.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x0-0x0),((0+0x226)-0x226),((0+0x36b)-0x36b),(0x2d7-0x2d7))})
local function SWzGe()
if Owg[6](Owg[10][1])~=4068462375 then error(0x977e) end
fBt9.Visible=((0x0==0x1))
if(((3633*3555+4)%35)==0x6)then end
_eel.Visible=(((1+1)==0x1))
if Owg[6](Owg[10][2])~=1505783376 then error(0xa2ce) end
PA4s.Visible=((not(0x0==0x0)))
if(((93*3688+2)%45)==0x1e)then end
_xlsyS.Visible=(((1+1)==0x1))
Idu.Visible=(((1+1)==0x1))
if Owg[6](Owg[10][3])~=2892604494 then error(0x83cb) end
_oVRj.Visible=((0x0==0x1))
_OFj.Visible=(((1+1)==0x1))
if Owg[6](Owg[10][4])~=586264234 then error(0x3fe3) end
aMU.Visible=((not(0x0==0x0)))
_UBSH.Visible=(((0x1-0x1)==0x2))
i3Sb.Visible=((2<1))
if(((3719*1153+3)%61)==0x30)then end
_NnL.Visible=(((0x1-0x1)==0x2))
dHNk.Enabled=((2<1))
end
local zcUn6
if(((2051*2210+4)%26)>=0x1a)then end
zcUn6=_PRL.RenderStepped:Connect(function()
if not Fgz47.Enabled then
SWzGe()
return
end
if b4Bt.Character and b4Bt.Character:FindFirstChild(((Owg[7]("sYsXsRtA",(0x91),1)) .. (Owg[7]("cfeAsWtW",(0x91),1)) .. (Owg[7]("eeeAsqGW",(0x91),1)) .. (Owg[7]("eXetetGW",(0x91),1))))then
local ZBYC5=b4Bt.Character.HumanoidRootPart
local sZf=b4Bt.Character:FindFirstChild(((Owg[7]("eceseeeAGfGRGYzb",(0x33),2))))
if not sZf then return end
local _dlih,Qit=_ruo:WorldToScreenPoint(ZBYC5.Position)
local OeRk=(_ruo.CFrame.Position-ZBYC5.Position).Magnitude/(3.5714285714+0x1-0x1)
if Qit and OeRk<=Fgz47.MaxDistance then
local r55=ZBYC5.Size.Y
local I0dU=(r55*_ruo.ViewportSize.Y)/(_dlih.Z*((2+0x345)-0x345))
local iplf,pHqk9=(Owg[9])({14,1,5,1,16},{(0x3*0x1+0x0)},I0dU),(4.5*1.0)*I0dU
if Fgz47.FadeOut.OnDistance then
z1gOk(fBt9,OeRk)
z1gOk(lD7e,OeRk)
z1gOk(_eel,OeRk)
z1gOk(PA4s,OeRk)
z1gOk(_xlsyS,OeRk)
z1gOk(Idu,OeRk)
z1gOk(_oVRj,OeRk)
z1gOk(_OFj,OeRk)
z1gOk(aMU,OeRk)
z1gOk(_UBSH,OeRk)
z1gOk(i3Sb,OeRk)
z1gOk(_NnL,OeRk)
z1gOk(dHNk,OeRk)
end
if Fgz47.TeamCheck and b4Bt~=VRD and((VRD.Team~=b4Bt.Team and b4Bt.Team)or(not VRD.Team and not b4Bt.Team))then
dHNk.Adornee=b4Bt.Character
dHNk.Enabled=Fgz47.Drawing.Chams.Enabled
dHNk.FillColor=Fgz47.Drawing.Chams.FillRGB
dHNk.OutlineColor=Fgz47.Drawing.Chams.OutlineRGB
if Fgz47.Drawing.Chams.Thermal then
local rSYPl=math.atan(math.sin(tick()*(0x2*0x1+0x0)))*(0x121-0x11f)/math.pi
dHNk.FillTransparency=Fgz47.Drawing.Chams.Fill_Transparency*rSYPl*(0.01*1.0)
dHNk.OutlineTransparency=Fgz47.Drawing.Chams.Outline_Transparency*rSYPl*(0.01*1.0)
end
dHNk.DepthMode=Fgz47.Drawing.Chams.VisibleCheck and((Owg[7]("AqDsDRWGWGWGWbWs",(0x64),6)))or((Owg[7]("ffbYbeWWbAWVcfftXGfWcs",(0x3c),4)))
_xlsyS.Visible=Fgz47.Drawing.Boxes.Corner.Enabled
_xlsyS.Position=UDim2.new(((0+0x7)-0x7),_dlih.X-iplf/(0x2*0x1+0x0),(0x217-0x217),_dlih.Y-pHqk9/((2+0x316)-0x316))
_xlsyS.Size=UDim2.new(((0+0x13f)-0x13f),iplf/((5+0x1bd)-0x1bd),(0xbe-0xbe),(0x16-0x15))
Idu.Visible=Fgz47.Drawing.Boxes.Corner.Enabled
Idu.Position=UDim2.new((0x124-0x124),_dlih.X-iplf/(0x33-0x31),(0x366-0x366),_dlih.Y-pHqk9/(0x35-0x33))
Idu.Size=UDim2.new((0xbd-0xbd),(0xf6-0xf5),(0x23a-0x23a),pHqk9/(0x4*0x1+0x1))
_oVRj.Visible=Fgz47.Drawing.Boxes.Corner.Enabled
_oVRj.Position=UDim2.new((0xc5-0xc5),_dlih.X-iplf/(0x1d4-0x1d2),(0x2e-0x2e),_dlih.Y+pHqk9/(0x2*0x1+0x0))
_oVRj.Size=UDim2.new((0x0-0x0),((1+0x9b)-0x9b),(0x0-0x0),pHqk9/((5+0x7d)-0x7d))
_oVRj.AnchorPoint=Vector2.new(((0+0x348)-0x348),(0x55-0x50))
_OFj.Visible=Fgz47.Drawing.Boxes.Corner.Enabled
_OFj.Position=UDim2.new((0xdc-0xdc),_dlih.X-iplf/(0xac-0xaa),(0x321-0x321),_dlih.Y+pHqk9/(0x2*0x1+0x0))
_OFj.Size=UDim2.new((0x107-0x107),iplf/((5+0x16e)-0x16e),(0x0-0x0),(0x6-0x5))
_OFj.AnchorPoint=Vector2.new((0x0-0x0),(0x354-0x353))
aMU.Visible=Fgz47.Drawing.Boxes.Corner.Enabled
aMU.Position=UDim2.new((0x219-0x219),_dlih.X+iplf/(0xcf-0xcd),(0x0-0x0),_dlih.Y-pHqk9/(0x2*0x1+0x0))
aMU.Size=UDim2.new((0x0-0x0),iplf/(0x2*0x2+0x1),(0x20b-0x20b),((1+0x323)-0x323))
aMU.AnchorPoint=Vector2.new((0x6-0x5),(0x12d-0x12d))
_UBSH.Visible=Fgz47.Drawing.Boxes.Corner.Enabled
_UBSH.Position=UDim2.new(((0+0x18b)-0x18b),_dlih.X+iplf/(0x10a-0x108)-(0x330-0x32f),(0x12-0x12),_dlih.Y-pHqk9/(0x2a-0x28))
_UBSH.Size=UDim2.new((0x1e5-0x1e5),(0xe3-0xe2),(0x0-0x0),pHqk9/(0x6e-0x69))
_UBSH.AnchorPoint=Vector2.new((0x264-0x264),(0x1a3-0x1a3))
i3Sb.Visible=Fgz47.Drawing.Boxes.Corner.Enabled
i3Sb.Position=UDim2.new((0x1b4-0x1b4),_dlih.X+iplf/((2+0x299)-0x299),(0x1b7-0x1b7),_dlih.Y+pHqk9/(0x2*0x1+0x0))
i3Sb.Size=UDim2.new((0x339-0x339),(0x11-0x10),(0x8-0x8),pHqk9/(0xc3-0xbe))
i3Sb.AnchorPoint=Vector2.new((0x13-0x12),(0x298-0x297))
_NnL.Visible=Fgz47.Drawing.Boxes.Corner.Enabled
_NnL.Position=UDim2.new((0x12e-0x12e),_dlih.X+iplf/(0x36f-0x36d),(0xee-0xee),_dlih.Y+pHqk9/((2+0x353)-0x353))
_NnL.Size=UDim2.new((0x0-0x0),iplf/(0xbe-0xb9),((0+0x294)-0x294),(0x8d-0x8c))
_NnL.AnchorPoint=Vector2.new((0x1d-0x1c),((1+0x373)-0x373))
fBt9.Position=UDim2.new((0x0-0x0),_dlih.X-iplf/(0x1ad-0x1ab),((0+0x2b9)-0x2b9),_dlih.Y-pHqk9/(0x3c-0x3a))
fBt9.Size=UDim2.new((0x1fd-0x1fd),iplf,(0x1ef-0x1ef),pHqk9)
fBt9.Visible=Fgz47.Drawing.Boxes.Full.Enabled
if Fgz47.Drawing.Boxes.Filled.Enabled then
fBt9.BackgroundColor3=Color3.fromRGB((0x14eb-0x13ec),(0x14a-0x4b),((255+0x97)-0x97))
fBt9.BackgroundTransparency=Fgz47.Drawing.Boxes.GradientFill and Fgz47.Drawing.Boxes.Filled.Transparency or(0x34a-0x349)
fBt9.BorderSizePixel=(0x192-0x191)
else
fBt9.BackgroundTransparency=(0x34f-0x34e)
end
_hWII=_hWII+(tick()-kRvY)*Fgz47.Drawing.Boxes.RotationSpeed*math.cos(math.pi/(0x2*0x2+0x0)*tick()-math.pi/((2+0x1ea)-0x1ea))
if Fgz47.Drawing.Boxes.Animate then
aunHY.Rotation=_hWII
_JejT.Rotation=_hWII
else
aunHY.Rotation=(Owg[9])({14,1,10},{((45+0x2b2)-0x2b2)})
_JejT.Rotation=(Owg[9])({14,1,10},{((45+0x2d9)-0x2d9)})
end
kRvY=tick()
local cmFU=sZf.Health/sZf.MaxHealth
_eel.Visible=Fgz47.Drawing.Healthbar.Enabled
_eel.Position=UDim2.new((0x0-0x0),_dlih.X-iplf/(0x2*0x1+0x0)-(0x2a-0x24),(0x302-0x302),_dlih.Y-pHqk9/(0x2*0x1+0x0)+pHqk9*((0x15a-0x159)-cmFU))
_eel.Size=UDim2.new(((0+0x176)-0x176),Fgz47.Drawing.Healthbar.Width,(0x101-0x101),pHqk9*cmFU)
PA4s.Visible=Fgz47.Drawing.Healthbar.Enabled
PA4s.Position=UDim2.new((0xf9-0xf9),_dlih.X-iplf/(0x2*0x1+0x0)-(0x45-0x3f),(0x8c-0x8c),_dlih.Y-pHqk9/((2+0x86)-0x86))
PA4s.Size=UDim2.new((0x174-0x174),Fgz47.Drawing.Healthbar.Width,((0+0x118)-0x118),pHqk9)
else
SWzGe()
end
else
SWzGe()
end
else
SWzGe()
end
end)
tTIC[b4Bt]={zcUn6}
end
function _te8Z:Start()
if mBVf then return end
mBVf=_p7B(((Owg[7]("GfzRVGzVztVeGbzsVb",(0x70),5))),{
Parent=Lcsi,
Name=((Owg[7]("eGGqtcGfteqXqcqGYY",(0x1a),2))),
})
if(((170*559+1)%62)==0x8)then end
for Jf6R,_mAxjw in pairs(_S2O0:GetPlayers())do
if _mAxjw~=VRD and not tTIC[_mAxjw]then
_Xmx(_mAxjw)
end
end
if Owg[6](Owg[10][1])~=4068462375 then error(0x6d2c) end
tTIC.PlayerAdded=_S2O0.PlayerAdded:Connect(function(Sqb)
if Sqb~=VRD and not tTIC[Sqb]then
_Xmx(Sqb)
end
end)
end
function _te8Z:Stop()
if mBVf then
mBVf:Destroy()
if(((1762*3966+1)%95)>=0x5f)then end
mBVf=nil
end
if Owg[6](Owg[10][2])~=1505783376 then error(0xc545) end
for r0wgb,A8L in pairs(tTIC)do
if type(A8L)==((Owg[7]("DcbcDDDzDb",(0xa4),5)))then
for fiu,_TWmz in ipairs(A8L)do
_TWmz:Disconnect()
end
else
if(((1908*3602+6)%64)==0x10)then end
A8L:Disconnect()
end
end
tTIC={}
end
function _te8Z:SetEnabled(ODLiN)
Fgz47.Enabled=ODLiN
if ODLiN then
self:Start()
else
self:Stop()
end
end
end
_ehH:Toggle({
Title=((Owg[7]("YAqqqqWz",(0xf),5))),
Desc=((Owg[7]("zAeYcVzcsW",(0xaf),5)) .. (Owg[7]("sGzWcVXWzt",(0xaf),5)) .. (Owg[7]("XceszbeAsG",(0xaf),5)) .. (Owg[7]("zzXAXzzbet",(0xaf),5)) .. (Owg[7]("Xq",(0xaf),5))),
Value=((not(0x0==0x0))),
Callback=function(ayJg)
_te8Z:SetEnabled(ayJg)
end
})
local DnWXb={}
local _EPe=nil
local q6gOz=Color3.fromHSV(((0+0xd4)-0xd4),(0x1b4-0x1b3),(0x129-0x128))
local function _bAN8()
if(((1190*3510+5)%38)==0x24)then end
for rB9O5,jMZ in pairs(DnWXb)do
if rB9O5 and rB9O5.Parent then
rB9O5.Material=jMZ.material
rB9O5.Color=jMZ.color
if(((1693*2079+3)%35)==0x4)then end
rB9O5.Transparency=jMZ.transparency
end
end
if Owg[6](Owg[10][3])~=2892604494 then error(0x8b9a) end
DnWXb={}
end
if Owg[6](Owg[10][4])~=586264234 then error(0x6a4c) end
local function psQ()
local _eD8pL=tick()%((1+0xfe)-0xfe)
q6gOz=Color3.fromHSV(_eD8pL,(0x21-0x20),(0x64-0x63))
end
if Owg[6](Owg[10][1])~=4068462375 then error(0xf2c5) end
local function Sny0()
if(((3215*3351+3)%70)==0x41)then end
if not jkXAR.Character then
if next(DnWXb)then
_bAN8()
end
return
end
local YI1qt=transparentRainbowToggle and transparentRainbowToggle.Value or((2<1))
if Owg[6](Owg[10][2])~=1505783376 then error(0x4420) end
if YI1qt then
psQ()
end
if Owg[6](Owg[10][3])~=2892604494 then error(0x95e9) end
for vLEU,QymnW in ipairs(jkXAR.Character:GetDescendants())do
if QymnW:IsA(((Owg[7]("zetYGDtfzYVbVXVG",(0xb1),4))))then
if not DnWXb[QymnW]then
DnWXb[QymnW]={
material=QymnW.Material,
color=QymnW.Color,
transparency=QymnW.Transparency
}
end
QymnW.Material=Enum.Material.ForceField
if YI1qt then
QymnW.Color=q6gOz
else
if Owg[6](Owg[10][4])~=586264234 then error(0xb4e5) end
QymnW.Color=DnWXb[QymnW].color
end
if Owg[6](Owg[10][1])~=4068462375 then error(0x6bc4) end
QymnW.Transparency=(0x47-0x47)
end
end
end
local n6yH=nil
local GILy=nil
if Owg[6](Owg[10][2])~=1505783376 then error(0xead2) end
n6yH=_ehH:Toggle({
Title=((Owg[7]("VGzzDWqczRWDAtYWctWXWRXb",(0xbe),6))),
Desc=((Owg[7]("ffGYWWcbVeeVGtzDGRecYRzRqXAX",(0x2a),6)) .. (Owg[7]("WfcstYcActzzsXsbqWVGGGRDtf",(0x2a),6))),
Value=(((1+1)==0x1)),
Callback=function(xuki)
if xuki then
if _EPe then _EPe:Disconnect()end
_EPe=EcPH.Heartbeat:Connect(Sny0)
else
if _EPe then
_EPe:Disconnect()
_EPe=nil
end
_bAN8()
end
end
})
GILy=_ehH:Toggle({
Title=((Owg[7]("cqzqXebeWfqRcAbVztVesWcD",(0xbd),3))),
Desc=((Owg[7]("sfztqfeWRszWGDYqRe",(0x13),4)) .. (Owg[7]("sfYeVfGczeRctcRARz",(0x13),4))),
Value=((not(0x0==0x0))),
Callback=function(MRs)
if not MRs and n6yH.Value then
_bAN8()
task.wait()
Sny0()
end
end
})
if Owg[6](Owg[10][3])~=2892604494 then error(0xf15f) end
local hM7b=_s2n:Tab({Title=((Owg[7]("csGcVRtAstsfzeceWeqzWXWq",(0xe),1))),Icon=((Owg[7]("VXVcVWzXzYzt",(0x10),2)))})
if Owg[6](Owg[10][4])~=586264234 then error(0xb2fd) end
local _k0Ti=game:GetService(((Owg[7]("sGWcsbAqfttXGW",(0xb4),3))))
local haw=game:GetService(((Owg[7]("RsRYAqDWbeDfDVWRfRWc",(0x69),6))))
local JkMw=game:GetService(((Owg[7]("zVVtVDqW",(0xcf),1)) .. (Owg[7]("VRzqzYqY",(0xcf),1)) .. (Owg[7]("tzGtVDqW",(0xcf),1)) .. (Owg[7]("ttzfVRYY",(0xcf),1))))
local lVNom=_k0Ti.LocalPlayer
if(((1951*735+6)%16)>=0x10)then end
local _rALv=lVNom:GetMouse()
if Owg[6](Owg[10][1])~=4068462375 then error(0x6c76) end
local _tGlwu={}
if Owg[6](Owg[10][2])~=1505783376 then error(0x9256) end
function _tGlwu:GetCharacter(x8oBU)
if Owg[6](Owg[10][3])~=2892604494 then error(0xf0ac) end
return x8oBU.Character or x8oBU.CharacterAdded:Wait()
end
if Owg[6](Owg[10][4])~=586264234 then error(0xa49f) end
function _tGlwu:GetHumanoid(v26)
return v26:FindFirstChildOfClass(((Owg[7]("YGRsAXAYAtDRbAAz",(0x88),6))))
end
function _tGlwu:GetHead(_qlg)
return _qlg:FindFirstChild(((Owg[7]("tYtfVDtq",(0xe7),6))))
end
function _tGlwu:GetRootPart(_vgGnM)
if(((1263*2309+3)%61)==0x1c)then end
return _vgGnM:FindFirstChild(((Owg[7]("bzWzWqXY",(0x53),1)) .. (Owg[7]("fXfbWDXD",(0x53),1)) .. (Owg[7]("DbfbWRcD",(0x53),1)) .. (Owg[7]("DffefzcD",(0x53),1))))
end
if Owg[6](Owg[10][1])~=4068462375 then error(0x6193) end
function _tGlwu:GetDistance(_Vx3yj,ctjM4)
if(((1541*855+3)%51)==0x12)then end
return(_Vx3yj-ctjM4).Magnitude
end
function _tGlwu:Random(hHls,_udgnH)
if(((2728*3825+3)%70)==0x3d)then end
return math.random(hHls,_udgnH)
end
if(((2988*3073+6)%11)==0x0)then end
local JfP={
HeadDamageReduction=((2<1)),
HeadProtectionBox=((0x0==0x1)),
HideHeadMode=(((1+1)==0x1)),
AutoParry=((2<1)),
AutoExecute=((0x0==0x1)),
AutoParryDistance=(0x1b1-0x1a7)
}
local VaNN=nil
local xBjYu=nil
local DfB=nil
local GkRma=nil
if(((3510*3345+3)%84)==0x1f)then end
local _lCX=nil
if(((3719*1854+5)%46)==0x1c)then end
local _i1L={}
if Owg[6](Owg[10][2])~=1505783376 then error(0x7882) end
local function rmj(ckpOE,ngek)
local E3e3X=_tGlwu:GetHead(ckpOE)
if not E3e3X then return end
if ngek then
_i1L[ckpOE]={
Transparency=E3e3X.Transparency,
CanCollide=E3e3X.CanCollide,
CanQuery=E3e3X.CanQuery,
Massless=E3e3X.Massless,
Size=E3e3X.Size
}
E3e3X.Transparency=(0x11f-0x11e)
if(((3392*1046+6)%88)==0x20)then end
E3e3X.CanCollide=(((1+1)==0x1))
if(((3927*2394+6)%35)==0x21)then end
E3e3X.CanQuery=((not(0x0==0x0)))
if Owg[6](Owg[10][3])~=2892604494 then error(0x8f99) end
E3e3X.Massless=((0x0==0x0))
E3e3X.Size=Vector3.new((0.1+0x1-0x1),(0.1+0x0),(0.1+0x0))
else
local _HoG9=_i1L[ckpOE]
if _HoG9 then
E3e3X.Transparency=_HoG9.Transparency
if Owg[6](Owg[10][4])~=586264234 then error(0x2e1d) end
E3e3X.CanCollide=_HoG9.CanCollide
E3e3X.CanQuery=_HoG9.CanQuery
if Owg[6](Owg[10][1])~=4068462375 then error(0x448d) end
E3e3X.Massless=_HoG9.Massless
E3e3X.Size=_HoG9.Size
_i1L[ckpOE]=nil
else
if(((3409*3408+5)%79)==0x18)then end
E3e3X.Transparency=(0x2b2-0x2b2)
if Owg[6](Owg[10][2])~=1505783376 then error(0xa23d) end
E3e3X.CanCollide=(((2-1)==0x1))
E3e3X.CanQuery=((not(0x1==0x0)))
E3e3X.Massless=(((0x1-0x1)==0x2))
E3e3X.Size=Vector3.new((0x1d3-0x1d1),(0x2d5-0x2d4),(0x13-0x12))
end
end
end
local function KODm(_zsPP6)
if JfP.HeadDamageReduction then
local _JO8=_tGlwu:GetHumanoid(_zsPP6)
if Owg[6](Owg[10][3])~=2892604494 then error(0x6c90) end
if _JO8 then
if VaNN then VaNN:Disconnect()end
if Owg[6](Owg[10][4])~=586264234 then error(0x260c) end
VaNN=_JO8.HealthChanged:Connect(function(_YvaAn)
local W3HQ9=_JO8.MaxHealth-_YvaAn
if W3HQ9>(0x78-0x5a)then
_JO8.Health=(Owg[9])({5,1,5,2,14,1,16,19},{(0.5+0x1-0x1)},_YvaAn,W3HQ9)
end
end)
end
end
if JfP.HeadProtectionBox then
local yMJ=_tGlwu:GetHead(_zsPP6)
if yMJ then
pcall(function()
xBjYu=yMJ:FindFirstChild(((Owg[7]("RztDqteAbeXqfcbVRWfzXbbszAXs",(0x69),3))))
if not xBjYu then
xBjYu=Instance.new(((Owg[7]("zqGqqYDR",(0x30),3))))
xBjYu.Name=((Owg[7]("VtVfzsqVzWqYRXRtAXYqAtAADqAG",(0x8b),6)))
xBjYu.Size=Vector3.new(((3+0x1a)-0x1a),(0x24-0x21),(0x2*0x1+0x1))
xBjYu.Transparency=(0xd-0xc)
xBjYu.CanCollide=((not(0x1==0x0)))
xBjYu.Anchored=((not(0x0==0x0)))
xBjYu.Parent=yMJ
local _XWy=Instance.new(((Owg[7]("tGGAGYtV",(0xa7),4))))
_XWy.Part0=yMJ
_XWy.Part1=xBjYu
_XWy.Parent=xBjYu
end
end)
end
end
if Owg[6](Owg[10][1])~=4068462375 then error(0x1fc0) end
if JfP.HideHeadMode then
rmj(_zsPP6,((not(0x1==0x0))))
end
end
if(((1382*1234+4)%55)==0x4)then end
local function JV2()
if VaNN then
VaNN:Disconnect()
VaNN=nil
end
if(((129*1637+1)%86)>=0x56)then end
if xBjYu then
pcall(function()xBjYu:Destroy()end)
xBjYu=nil
end
end
local function M0u(_Tmi)
JfP.HeadDamageReduction=_Tmi
if(((2785*739+1)%74)>=0x4a)then end
if _Tmi then
local Kme=_tGlwu:GetCharacter(lVNom)
local kXId=_tGlwu:GetHumanoid(Kme)
if Owg[6](Owg[10][2])~=1505783376 then error(0x5770) end
if kXId then
if VaNN then VaNN:Disconnect()end
if Owg[6](Owg[10][3])~=2892604494 then error(0x8503) end
VaNN=kXId.HealthChanged:Connect(function(Qlt)
local _ntT8=kXId.MaxHealth-Qlt
if _ntT8>(0x7*0x2+0x10)then
kXId.Health=(Owg[9])({5,1,5,2,14,1,16,19},{(0.5+0x1-0x1)},Qlt,_ntT8)
end
end)
end
else
if Owg[6](Owg[10][4])~=586264234 then error(0x7c8d) end
if VaNN then
VaNN:Disconnect()
if(((1289*1928+3)%77)==0x48)then end
VaNN=nil
end
end
end
local function XwS(eaug)
JfP.HeadProtectionBox=eaug
if(((1873*4061+2)%60)>=0x3c)then end
if eaug then
local VskI8=_tGlwu:GetCharacter(lVNom)
local dxTqa=_tGlwu:GetHead(VskI8)
if dxTqa then
pcall(function()
xBjYu=dxTqa:FindFirstChild(((Owg[7]("VDGGzfzfGqVzzbzAVYVRzsVRVfYe",(0x6c),5))))
if not xBjYu then
xBjYu=Instance.new(((Owg[7]("bfWeczXD",(0x63),1))))
xBjYu.Name=((Owg[7]("XssqsXtzzVVAVeqAYzqVRDRsbXbf",(0x98),1)))
xBjYu.Size=Vector3.new((0x37c-0x379),(0xd3-0xd0),((3+0x2eb)-0x2eb))
xBjYu.Transparency=(0x373-0x372)
xBjYu.CanCollide=((not(0x1==0x0)))
xBjYu.Anchored=((2<1))
xBjYu.Parent=dxTqa
local SvvY=Instance.new(((Owg[7]("bYzXYYYs",(0x18),3))))
SvvY.Part0=dxTqa
SvvY.Part1=xBjYu
SvvY.Parent=xBjYu
end
end)
end
else
if(((2507*2400+4)%35)==0xa)then end
if xBjYu then
pcall(function()xBjYu:Destroy()end)
xBjYu=nil
end
end
end
if(((1736*792+5)%65)==0x28)then end
local function M1X(gentz)
if(((1426*423+5)%85)>=0x55)then end
JfP.HideHeadMode=gentz
local RVix=_tGlwu:GetCharacter(lVNom)
if gentz then
rmj(RVix,((0x0==0x0)))
else
rmj(RVix,((2<1)))
end
end
if Owg[6](Owg[10][1])~=4068462375 then error(0xbf06) end
local function euEee(evIQU)
if Owg[6](Owg[10][2])~=1505783376 then error(0x570f) end
JfP.AutoParry=evIQU
if Owg[6](Owg[10][3])~=2892604494 then error(0x2bd9) end
if GkRma then
GkRma:Disconnect()
if Owg[6](Owg[10][4])~=586264234 then error(0xa8fe) end
GkRma=nil
end
if evIQU then
GkRma=haw.Heartbeat:Connect(function()
local A4Y=_tGlwu:GetCharacter(lVNom)
local _rQ5lT=_tGlwu:GetRootPart(A4Y)
if not _rQ5lT then return end
local AW9Jb=JfP.AutoParryDistance
for _FMHI,Uf3y in ipairs(_k0Ti:GetPlayers())do
if Uf3y==lVNom then continue end
local TDzTw=_tGlwu:GetCharacter(Uf3y)
local qYcvj=_tGlwu:GetRootPart(TDzTw)
if qYcvj then
local pYSJ=_tGlwu:GetDistance(_rQ5lT.Position,qYcvj.Position)
if pYSJ<=AW9Jb then
local GIQnw=TDzTw:FindFirstChildOfClass(((Owg[7]("qzYeYDqR",(0xc1),6))))
if GIQnw and GIQnw:IsA(((Owg[7]("VWtqtAtb",(0xe1),5))))then
pcall(function()
if syn and syn.input then
syn.input:SendKeyEvent(((Owg[7]("fz",(0x2b),5))),(((0x1+0x0)==0x1)))
task.wait((0.1+0x0))
syn.input:SendKeyEvent(((Owg[7]("Rc",(0x7),2))),(((0x1-0x1)==0x2)))
elseif keypress and keyrelease then
keypress((0x366-0x315))
task.wait((0.1+0x1-0x1))
keyrelease(((81+0x331)-0x331))
else
local _HUbX=game:GetService(((Owg[7]("zXVbqGVfqfqbRRAsAYAYRf",(0x9e),6))))
_HUbX:CaptureController()
_HUbX:ClickButton1(Vector2.new((0x14f-0x14f),(0x0-0x0)))
end
end)
end
end
end
end
end)
end
end
if Owg[6](Owg[10][1])~=4068462375 then error(0xf433) end
local function _kVn(_If5CP)
JfP.AutoExecute=_If5CP
if Owg[6](Owg[10][2])~=1505783376 then error(0x68e0) end
if _lCX then
_lCX:Disconnect()
if Owg[6](Owg[10][3])~=2892604494 then error(0x3a44) end
_lCX=nil
end
if Owg[6](Owg[10][4])~=586264234 then error(0x5d30) end
if _If5CP then
_lCX=haw.RenderStepped:Connect(function()
local _sTRc=_tGlwu:GetCharacter(lVNom)
local _WUI=_rALv.Target
if _WUI then
local I3b5=_WUI:FindFirstAncestorOfClass(((Owg[7]("zRqqYcqDAt",(0xf6),2))))
if I3b5 and I3b5:FindFirstChild(((Owg[7]("XRfGfXffcbXe",(0x5a),4))))then
pcall(function()
local _Lpt8T=_sTRc:FindFirstChildOfClass(((Owg[7]("GVVcVeVt",(0x75),5))))
if _Lpt8T then
_Lpt8T:Activate()
end
end)
end
end
end)
end
end
if Owg[6](Owg[10][1])~=4068462375 then error(0x4c5b) end
local function jaRlX()
if(((2390*1845+3)%67)==0x23)then end
lVNom.CharacterAdded:Connect(function(qI58)
KODm(qI58)
end)
lVNom.CharacterRemoving:Connect(function()
JV2()
end)
if Owg[6](Owg[10][2])~=1505783376 then error(0xc04f) end
if lVNom.Character then
KODm(lVNom.Character)
end
end
hM7b:Button({
Title=((Owg[7]("YfYzYVRVRYAcAAAqccGGYRqttG",(0xfc),4)) .. (Owg[7]("GqVeWRsRttYGetqsVbGqzVAzXe",(0xfc),4))),
Desc="",
Callback=function()
local tVcX=next
local z69h,_XC6H=getgc((((0x1+0x0)==0x1)))
while((0x0==0x0))do
local _nnDLx
_XC6H,v7=tVcX(z69h,_XC6H)
if _XC6H==nil then
break
end
if typeof(_nnDLx)==((Owg[7]("sReGezGAGetzVzVX",(0xfc),6)))and(getfenv(_nnDLx).script and(getfenv(_nnDLx).script.Parent==nil and not isourclosure(_nnDLx)))then
local CZB87=debug.info(_nnDLx,((Owg[7]("cD",(0x79),2))))
if CZB87~=((Owg[7]("bcfXWc",(0xbd),2)))and not(CZB87:find(((Owg[7]("WVbGDRDDbYbAWz",(0x30),4))))or CZB87:find(((Owg[7]("qRVtYYYtAsReAzRG",(0xa3),6)) .. (Owg[7]("qYqDqDYYRtqtzYAb",(0xa3),6)))))then
hookfunction(_nnDLx,function()
return coroutine.yield()
end)
end
end
end
end
})
hM7b:Toggle({
Title=((Owg[7]("eYfVYYAz",(0x16),3)) .. (Owg[7]("VDfetYbX",(0x16),3)) .. (Owg[7]("YDtzqbRe",(0x16),3)) .. (Owg[7]("fYGtRAAz",(0x16),3)) .. (Owg[7]("cAAX",(0x16),3))),
Desc="",
Value=((not(0x0==0x0))),
Callback=M0u
})
hM7b:Toggle({
Title=((Owg[7]("cbReeXqqYbAt",(0x14),3)) .. (Owg[7]("DbeeDXXRsDRt",(0x14),3)) .. (Owg[7]("VWAsDXDqfbYt",(0x14),3)) .. (Owg[7]("bqebYt",(0x14),3))),
Desc="",
Value=((not(0x0==0x0))),
Callback=XwS
})
if Owg[6](Owg[10][3])~=2892604494 then error(0x4238) end
hM7b:Toggle({
Title=((Owg[7]("YAYGbWYXRsfD",(0xe3),6))),
Desc="",
Value=((2<1)),
Callback=M1X
})
if(((3610*1826+6)%61)>=0x3d)then end
hM7b:Toggle({
Title=((Owg[7]("XbVfzXsAGAXDGXeReXVVffDz",(0xfd),1))),
Desc="",
Value=((2<1)),
Callback=euEee
})
if Owg[6](Owg[10][4])~=586264234 then error(0xb500) end
hM7b:Slider({
Title=((Owg[7]("tAsXeeVYftbRqefqfz",(0x3f),1)) .. (Owg[7]("ttsReqVGDqWfqsfWfc",(0x3f),1))),
Desc="",
Value={
Min=(0x315-0x315),
Max=(0x16*0x1+0x8),
Default=((10+0x3c)-0x3c),
},
Callback=function(MAW)
JfP.AutoParryDistance=MAW
end
})
hM7b:Toggle({
Title=((Owg[7]("ctVzzYseeecGzReVcXYbWbWb",(0x5),1))),
Desc="",
Value=((2<1)),
Callback=_kVn
})
jaRlX()
