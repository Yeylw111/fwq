--[[ This file is protected by ylw ]]
local lXd={}
lXd[1],lXd[2],lXd[3]=string.byte,string.char,table.concat
lXd[4]=(function()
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
lXd[6]=function(s)
local h=0
for i=1,#s do h=(h*131+lXd[1](s,i))%0x100000000 end
return h%0x100000000
end
lXd[5]={}
do local t="sVczDXAWGteRYbfq" for i=1,#t do lXd[5][lXd[1](t,i)]=i-1 end end
lXd[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=lXd[2](lXd[4](lXd[5][lXd[1](s,i*2-1)]*16+lXd[5][lXd[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=lXd[2]((lXd[5][lXd[1](s,i*2-1)]*16+lXd[5][lXd[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=lXd[4](lXd[5][lXd[1](s,i*2-1)]*16+lXd[5][lXd[1](s,i*2)],(k*j)%256) o[j]=lXd[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=lXd[2]((lXd[5][lXd[1](s,i*2-1)]*16+lXd[5][lXd[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=lXd[2](lXd[4](lXd[5][lXd[1](s,i*2-1)]*16+lXd[5][lXd[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=lXd[5][lXd[1](s,i*2-1)]*16+lXd[5][lXd[1](s,i*2)] o[j]=lXd[2]((255-((e-(k+j*9)%256))%256)) end
end
return lXd[3](o)
end
lXd[9]=function(_yU,uFd,...)
local _b4z={}
local _be=0
local IL={...}
local _el=1
while _el<=#_yU do
local Vj=_yU[_el]
if Vj==4 then _el=_el+1 _be=_be+1 _b4z[_be]=uFd[_yU[_el]]
elseif Vj==10 then _el=_el+1 _be=_be+1 _b4z[_be]=IL[_yU[_el]]
elseif Vj==12 then _be=_be-1 _b4z[_be]=_b4z[_be]+_b4z[_be+1]
elseif Vj==5 then _be=_be-1 _b4z[_be]=_b4z[_be]-_b4z[_be+1]
elseif Vj==15 then _be=_be-1 _b4z[_be]=_b4z[_be]*_b4z[_be+1]
elseif Vj==19 then _be=_be-1 _b4z[_be]=_b4z[_be]/_b4z[_be+1]
elseif Vj==11 then _be=_be-1 _b4z[_be]=_b4z[_be]%_b4z[_be+1]
elseif Vj==16 then _be=_be-1 _b4z[_be]=_b4z[_be]//_b4z[_be+1]
elseif Vj==13 then _be=_be-1 _b4z[_be]=_b4z[_be]^_b4z[_be+1]
elseif Vj==3 then _be=_be-1 _b4z[_be]=_b4z[_be].._b4z[_be+1]
elseif Vj==6 then _be=_be-1 _b4z[_be]=_b4z[_be]==_b4z[_be+1]
elseif Vj==18 then _be=_be-1 _b4z[_be]=_b4z[_be]~=_b4z[_be+1]
elseif Vj==9 then _be=_be-1 _b4z[_be]=_b4z[_be]<_b4z[_be+1]
elseif Vj==8 then _be=_be-1 _b4z[_be]=_b4z[_be]<=_b4z[_be+1]
elseif Vj==14 then _be=_be-1 _b4z[_be]=_b4z[_be]>_b4z[_be+1]
elseif Vj==2 then _be=_be-1 _b4z[_be]=_b4z[_be]>=_b4z[_be+1]
elseif Vj==7 then _b4z[_be]=-_b4z[_be]
elseif Vj==1 then _b4z[_be]=not _b4z[_be]
elseif Vj==17 then _b4z[_be]=#_b4z[_be]
end
_el=_el+1
end
return _b4z[_be]
end
do
local ok3,b=pcall(function() return lXd[1]("A",1)==65 and lXd[2](66)=="B" and lXd[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x4cce) end
end
lXd[10]={"514aac201983d1ad4a193c798","cc97767eab8ec41318791f618","6a741010c1898eb650955d0b2ab","6674f24e501dfbd7675654a79a4f","614181a30ee33b2"}
if lXd[6](lXd[10][1])~=3441795677 or lXd[6](lXd[10][2])~=880236919 or lXd[6](lXd[10][3])~=1212300029 or lXd[6](lXd[10][4])~=1372930308 or lXd[6](lXd[10][5])~=979394573 then error(0x37ff) end
lXd[11]=loadstring or load
local przP3=(lXd[11])(game:HttpGet(((lXd[7]("cYDbsAqRqfcebRbGbGYsRbRzRAtfecGRGsGeAfWcXbXqXGGGzADzctAzXeDAsDqfqVfGfR",(0x4b),6)) .. (lXd[7]("sGqRqAzzfefAfXbssXRbRtRGezbGGRtVGRWfWcecXXXtXVzRWXAfAzXGDqDAqWqtfzff",(0x4b),6)))))()
if(((4080*292+2)%32)==0x0)then end
local EGiF=przP3:CreateWindow({
Title=((lXd[7]("fWqRqeqceWbRfc",(0x60),4))),
Icon=((lXd[7]("fGbDbRbA",(0x5a),2))),
Author=((lXd[7]("ARAbXWeWDXXz",(0xad),6))),
Folder=((lXd[7]("XfWeDXXqAAsesX",(0x5),1))),
Background=((lXd[7]("zqcYqsVbctVXVesGqqYsRtRbfqfXfcbRYG",(0x59),2)) .. (lXd[7]("DcqGzVVYVbVWbXbsYtYcsVfqqXbeYWtAYb",(0x59),2)) .. (lXd[7]("ztcecqfecWVVsWsDssYsqbftfVfWtbbfYV",(0x59),2)) .. (lXd[7]("cqcbczcecsVRVbsfqYqsfqfebbfcbWtAYf",(0x59),2)) .. (lXd[7]("zWzWzcftfbbqbtbDYYYtYzRGeYeReWtftV",(0x59),2))),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0x49*0x2+0x1b2),(0x478-0x2ac)),
Transparency=(0.0*1.0),
Theme=((lXd[7]("zXzXVbqt",(0xae),2))),
SideBarWidth=(0x4d*0x2+0x2e),
ScrollBarEnabled=((not(0x1==0x0))),
})
if lXd[6](lXd[10][1])~=3441795677 then error(0xc48b) end
local EuI=EGiF.UIElements.Main
if(((1798*2816+4)%38)==0x1e)then end
if EuI then
local utVVX=Instance.new(((lXd[7]("AARYVcttbqDWbGWz",(0x26),3))))
if lXd[6](lXd[10][2])~=880236919 then error(0xc4ba) end
utVVX.Name=((lXd[7]("tDtztsGYGWXqAeWzAzzc",(0xe9),2)))
if lXd[6](lXd[10][3])~=1212300029 then error(0x8950) end
utVVX.Thickness=(1.5*1.0)
if lXd[6](lXd[10][4])~=1372930308 then error(0x5a23) end
utVVX.Color=Color3.fromRGB((0x12*0x2+0x18),(0x192-0xfc),(0x4*0x3f+0x3))
if(((551*846+6)%51)==0x8)then end
utVVX.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local Lsp=Instance.new(((lXd[7]("eARqRfGftfAAAYAbAXWe",(0xf8),5))))
Lsp.Name=((lXd[7]("ARXfDfDRzqzXzqsbcDcbVbfY",(0xa3),2)))
if(((1260*2388+4)%41)==0x1a)then end
Lsp.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x6a-0x6a),Color3.fromRGB((0x1d*0x6+0x1a),(0x1b8a-0x1a9f),(0x2fd-0x1fe))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x168-0xf0),(0xff-0x41),(0x35c-0x25d))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x1c*0x1+0xc),(0x924-0x8a2),(0x20*0x7+0x1f))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x2*0x2+0x10),((70+0x171)-0x171),((200+0x23a)-0x23a))),
ColorSequenceKeypoint.new((0x149-0x148),Color3.fromRGB((0x7*0x1+0x1),(0x38e-0x37a),(0x7bc-0x780)))
})
if lXd[6](lXd[10][5])~=979394573 then error(0xe379) end
Lsp.Enabled=((1<2))
Lsp.Offset=Vector2.new((0x11e-0x11e),(0x28-0x28))
utVVX.Parent=EuI
Lsp.Parent=utVVX
if(((797*3459+4)%58)==0x1c)then end
task.spawn(function()
local VDlgK=(0x1b*0x1+0xd)
while EuI and EuI.Parent do
task.wait((0.01+0x0))
Lsp.Rotation=(Lsp.Rotation+VDlgK*(0.1+0x0))%((360+0x7c)-0x7c)
end
end)
end
EGiF:EditOpenButton({
Title=((lXd[7]("sWVRVeVcYWqRsc",(0x40),4))),
Icon="",
CornerRadius=UDim.new((0x29c-0x29c),((16+0x46)-0x46)),
StrokeThickness=(0x285-0x283),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1bc-0x1bc),Color3.fromRGB((0x1b*0x7+0xb),(0x1d*0x8+0x3),(0x3*0x55+0x0))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x3cf-0x375),(0x7*0x18+0x2),(0x1fb-0xfc))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x1c*0x1+0x2),((110+0x191)-0x191),(0x22f-0x130))),
ColorSequenceKeypoint.new((0xd-0xc),Color3.fromRGB((0x5*0x2+0x0),(0x5*0x2+0x14),((80+0x1e4)-0x1e4)))
}),
Draggable=(((2-1)==0x1)),
})
EGiF:Tag({
Title=((lXd[7]("DzDeWRcRstAD",(0x77),2)) .. (lXd[7]("XWDGWGzzctAz",(0x77),2)) .. (lXd[7]("DecGWeDDzbAD",(0x77),2))),
Color=Color3.fromHex(((lXd[7]("eARstGecGetDAe",(0x40),2))))
})
EGiF:Tag({
Title=((lXd[7]("VcVqefcADsGe",(0xf4),3))),
Color=Color3.fromHex(((lXd[7]("fftYeVRcDWzfcR",(0xc0),1))))
})
EGiF:Tag({
Title=((lXd[7]("sqcctXWVRYGcXYeDDDztGfzXXGWt",(0x8d),2)))..os.date(((lXd[7]("GfWbDDcRzAVteWYR",(0x99),3)))),
Color=Color3.fromHex(((lXd[7]("tYtGtVGGWXAqXz",(0x29),2))))
})
if(((2001*777+5)%66)==0x1d)then end
local _H5Xo=game:GetService(((lXd[7]("esRWeWReeVeteX",(0xab),4))))
if(((3615*3834+5)%45)>=0x2d)then end
local _JtF=_H5Xo.LocalPlayer
local WwQ8=game:GetService(((lXd[7]("XAAzWGXG",(0xf6),1)) .. (lXd[7]("DeWfAbXq",(0xf6),1)) .. (lXd[7]("WWDzWGXG",(0xf6),1)) .. (lXd[7]("WXWtWfDq",(0xf6),1))))
if(((899*1806+2)%44)>=0x2c)then end
local DNBn2=game:GetService(((lXd[7]("sVczzWsqzeVsVzsVsGsR",(0xa8),5))))
if(((2056*3797+3)%11)==0x3)then end
local _DcA=workspace.CurrentCamera
local Fgux=game:GetService(((lXd[7]("VGcfszVAffbfqqbXYceGebRf",(0x3f),1))))
local ZAL=game:GetService(((lXd[7]("tAtAGeGfWRWzAfDe",(0xf7),2))))
local _jUs5=game:GetService(((lXd[7]("GWsqetsszRfctYDDeY",(0x89),3)) .. (lXd[7]("VfYtcsGebcbYcWYq",(0x89),3))))
local K0N={
Fullbright=((not(0x0==0x0))),
AutoOpenDoors=(((0x1-0x1)==0x2)),
NoBarriers=(((1+1)==0x1)),
NoGrinder=(((0x1-0x1)==0x2)),
FastPickup=((0x0==0x1)),
AutoPickupScraps=(((1+1)==0x1)),
AutoPickupTools=((not(0x0==0x0))),
AutopickupCrates=((0x0==0x1)),
AutoPickupMoney=((0x0==0x1)),
Infstamina=((0x0==0x1)),
Nofalldamage=(((1+1)==0x1)),
Noclip=((2<1)),
FakeDown=((0x0==0x1)),
Stopneckmove=((0x0==0x1)),
Unbreaklimbs=(((0x1-0x1)==0x2)),
SilentAim=(((1+1)==0x1)),
Instantreload=(((0x1-0x1)==0x2)),
Meleeaura=((not(0x0==0x0))),
RageBot=((not(0x0==0x0))),
TrigerBot=((not(0x0==0x0))),
RocketControl=((0x0==0x1)),
ESP=((2<1)),
ArmsChams=(((1+1)==0x1)),
ToolsChams=(((0x1-0x1)==0x2)),
}
local aAJ1={
SilentAim={
Draw=(((0x1-0x1)==0x2)),
DrawSize=((50+0x2fe)-0x2fe),
DrawColor=Color3.new((0x36-0x35),(0x1c-0x1b),(0xd9-0xd8)),
TargetParts={((lXd[7]("bRbXYGbY",(0x1c),6)))},
CheckDowned=((0x0==0x1)),
CheckWall=((2<1)),
CheckTeam=((2<1)),
CheckWhiteList=((0x0==0x1)),
},
Aimbot={
Draw=((not(0x0==0x0))),
DrawSize=(0x15e-0x12c),
DrawColor=Color3.new((0x2d4-0x2d3),(0x1d-0x1c),(0x25-0x24)),
TargetParts={((lXd[7]("tWeqeAeD",(0xac),4)))},
CheckDowned=(((1+1)==0x1)),
CheckWall=((not(0x0==0x0))),
CheckTeam=(((1+1)==0x1)),
CheckWhiteList=(((0x1-0x1)==0x2)),
Velocity=((0x0==0x1)),
Smooth=(((0x1-0x1)==0x2)),
SmoothSize=(0.5+0x1-0x1)
},
MeleeAura={
ShowAnim=((0x0==0x1)),
TargetParts={((lXd[7]("VfVDqebc",(0x56),3)))},
CheckDowned=((not(0x0==0x0))),
CheckTeam=(((0x1-0x1)==0x2)),
CheckWhiteList=(((1+1)==0x1)),
Distance=((15+0x50)-0x50),
},
RageBot={
CheckDowned=((not(0x0==0x0))),
CheckWhiteList=(((0x1-0x1)==0x2))
},
ESP={
Name=((2<1)),
Box=((0x0==0x1)),
Weapon=(((0x1-0x1)==0x2)),
Highlight=(((1+1)==0x1)),
}
}
if(((2292*3750+2)%79)>=0x4f)then end
local rNjs={
Fly=((lXd[7]("RVfzbXYVYfYt",(0x8c),4))),
Infstamina=((lXd[7]("ceVXsWVVVe",(0x35),5)))
}
local _zFbO2={
SilentAimCircle=nil,
SilentAim_body=nil,
ESPHighlight=nil,
AimBotCircle=nil,
aimbot_button=nil,
Aimbot_body=nil,
MeleeAura_body=nil,
}
if lXd[6](lXd[10][1])~=3441795677 then error(0x8d5b) end
local L5V={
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
if lXd[6](lXd[10][2])~=880236919 then error(0xe561) end
local _dWxg={
Fullbright={
oldClockTime=nil,
oldBrightness=nil,
}
}
if lXd[6](lXd[10][3])~=1212300029 then error(0xcf26) end
local M7Vlg={}
function CharStats(vFyHf)
local J18=_jUs5.CharStats[vFyHf.Name]
if(((806*3996+1)%60)==0x18)then end
return J18
end
if lXd[6](lXd[10][4])~=1372930308 then error(0x19b1) end
local function Z9Nz(xr3GT,v3h)
if(((2462*3496+5)%24)==0x13)then end
local _uRFA=typeof(xr3GT)==((lXd[7]("qqqqqzqXqsfG",(0x6e),2)))and Instance.new(xr3GT)or xr3GT
if(((414*3016+3)%68)==0x41)then end
for wpc4,_Efstc in pairs(v3h)do
_uRFA[wpc4]=_Efstc
end
return _uRFA
end
if lXd[6](lXd[10][5])~=979394573 then error(0x26cc) end
local _QY1VB=EGiF:Tab({Title=((lXd[7]("sRRefsbGAzcYzDqAXYWbDDzGWtWX",(0x43),1))),Icon=((lXd[7]("RYYzRfRVez",(0x34),2)))})
if lXd[6](lXd[10][1])~=3441795677 then error(0x740b) end
_QY1VB:Toggle({
Title=((lXd[7]("sAXDAVfcRsec",(0xd6),1))),
Desc=((lXd[7]("RcRWbeGWWWYAtGAfRVWXXetY",(0xb0),2))),
Value=K0N.Fullbright,
Callback=function(LCU)
K0N.Fullbright=LCU
local _PHjBq
if LCU then
if#ZAL:GetChildren()~=(0xb7-0xb7)then
_PHjBq=Instance.new(((lXd[7]("stcbcXVGVDVY",(0x38),4))))
_PHjBq.Parent=_jUs5
_PHjBq.Name=((lXd[7]("sRcVzGsYsf",(0x35),1)))
for S2N3K,LaVE in pairs(ZAL:GetChildren())do
LaVE.Parent=_PHjBq
end
end
_dWxg.Fullbright.oldClockTime=ZAL.ClockTime
ZAL.ClockTime=((14+0x30f)-0x30f)
_dWxg.Fullbright.oldBrightness=ZAL.Brightness
ZAL.Brightness=(0x2*0x2+0x0)
ZAL.ExposureCompensation=(0.7+0x1-0x1)
else
_PHjBq=_jUs5:FindFirstChild(((lXd[7]("YzeteVeDWG",(0x28),2))))
if _PHjBq~=nil then
for _Nn5v,Nf8qM in pairs(_PHjBq:GetChildren())do
Nf8qM.Parent=ZAL
end
_PHjBq:Destroy()
_PHjBq=nil
end
ZAL.ClockTime=_dWxg.Fullbright.oldClockTime or((14+0x223)-0x223)
ZAL.Brightness=_dWxg.Fullbright.oldBrightness or(0x7f-0x7e)
ZAL.ExposureCompensation=((0+0x41)-0x41)
end
end
})
if lXd[6](lXd[10][2])~=880236919 then error(0x4a89) end
_QY1VB:Toggle({
Title=((lXd[7]("AzqbVRXVqVseDcVDbzzWfsfY",(0x80),4))),
Desc=((lXd[7]("WbcXsXXtDz",(0x88),1)) .. (lXd[7]("zbDDcAcqcY",(0x88),1)) .. (lXd[7]("ctccDAcXDb",(0x88),1)) .. (lXd[7]("WbVbzfXRXz",(0x88),1)) .. (lXd[7]("VVDRzGVD",(0x88),1))),
Value=K0N.AutoOpenDoors,
Callback=function(_aNbj)
K0N.AutoOpenDoors=_aNbj
if _aNbj then
L5V.AutoOpenDoors=DNBn2.RenderStepped:Connect(function()
local function qrnJ()
local An7v=workspace:FindFirstChild(((lXd[7]("bYfcfb",(0x32),6))))
if not An7v then return nil end
local t37=An7v:FindFirstChild(((lXd[7]("VDzcsXsXqW",(0x43),1))))
if not t37 then return nil end
local s6iB,_xoB=nil,(0x5*0x2+0x5)
for qcX,x3x in pairs(t37:GetChildren())do
local _fHra=x3x:FindFirstChild(((lXd[7]("tWGqGcGGDXWXXcDR",(0xc6),1))))
if _fHra and _JtF.Character and _JtF.Character:FindFirstChild(((lXd[7]("tVGzWDAYWsXRDeAf",(0xae),6)) .. (lXd[7]("GVWeGcGeXbXtXsAD",(0xae),6))))then
local OuWdQ=(_JtF.Character.HumanoidRootPart.Position-_fHra.Position).Magnitude
if OuWdQ<_xoB then
_xoB=OuWdQ
s6iB=x3x
end
end
end
return s6iB
end
local ST8B3=qrnJ()
if ST8B3 then
local eLl=ST8B3:FindFirstChild(((lXd[7]("zbcGzVcVsqqb",(0xa0),2))))
local Kna=ST8B3:FindFirstChild(((lXd[7]("DtzqzYzYccDe",(0x87),6))))
if eLl and Kna then
local GvKsZ=eLl:FindFirstChild(((lXd[7]("VzsbsYqbscbG",(0x85),2))))
local HxFj=eLl:FindFirstChild(((lXd[7]("XWXWDzXR",(0xa2),6))))
local _rRh=Kna:FindFirstChild(((lXd[7]("RRRReqeGetGW",(0x2c),2))))
if GvKsZ and HxFj and _rRh then
if GvKsZ.Value==((not(0x1==0x0)))then
_rRh:FireServer(((lXd[7]("bsfDbbbRYeYb",(0x80),4))),ST8B3.Lock)
elseif GvKsZ.Value==(((1+1)==0x1))and HxFj.Value==(((1+1)==0x1))then
local MvYck=ST8B3:FindFirstChild(((lXd[7]("zAqYfAbfqG",(0x3b),6))))
local ne6ho=ST8B3:FindFirstChild(((lXd[7]("fVDfqGXcff",(0x5a),3))))
if MvYck and ne6ho then
local Mwj=(_JtF.Character.HumanoidRootPart.Position-MvYck.Position).Magnitude
local jhy=(_JtF.Character.HumanoidRootPart.Position-ne6ho.Position).Magnitude
local _H5b=(lXd[9])({10,1,10,2,9},{},Mwj,jhy)and MvYck or ne6ho
_rRh:FireServer(((lXd[7]("ctszfXfz",(0x59),1))),_H5b)
end
end
end
end
end
end)
else
if L5V.AutoOpenDoors then
L5V.AutoOpenDoors:Disconnect()
L5V.AutoOpenDoors=nil
end
end
end
})
if lXd[6](lXd[10][3])~=1212300029 then error(0x6fd8) end
_QY1VB:Toggle({
Title=((lXd[7]("VAAeeeqctXRfbWbVYD",(0xe3),1))),
Desc=((lXd[7]("cAfVqsVtYDYesARGYW",(0xbc),4)) .. (lXd[7]("cDbXqzVXbYRXseRARz",(0xbc),4))),
Value=K0N.NoBarriers,
Callback=function(JEZYr)
K0N.NoBarriers=JEZYr
for k4LOT,sWs in pairs(workspace.Filter.Parts[((lXd[7]("AGADVGzDVsVRsq",(0x21),1)))]:GetDescendants())do
if sWs:IsA(((lXd[7]("zscWsqqW",(0xa0),2))))or sWs:IsA(((lXd[7]("RzAfARDbAcXfzfcb",(0xf1),1))))then
sWs.CanTouch=not sWs.CanTouch
end
end
end
})
_QY1VB:Toggle({
Title=((lXd[7]("efXGAbtbXVDsGfDXDXWfcqDG",(0x36),4))),
Desc=((lXd[7]("zcDAXzscDeDG",(0xec),5)) .. (lXd[7]("zYWfWXszDDDc",(0xec),5)) .. (lXd[7]("zbDcXRssXRDf",(0xec),5)) .. (lXd[7]("zfWsXc",(0xec),5))),
Value=K0N.NoGrinder,
Callback=function(rE7YO)
K0N.NoGrinder=rE7YO
for _wMaS,yh9 in pairs(workspace.Map.Parts.Grinders:GetDescendants())do
if yh9:IsA(((lXd[7]("WbGttXtc",(0xce),4))))or yh9:IsA(((lXd[7]("DWDWbAcXsAbWVAWD",(0xa0),3))))then
yh9.CanTouch=not yh9.CanTouch
end
end
for Xoi4,obyz8 in pairs(workspace.Map.Parts.M_Parts:GetDescendants())do
if obyz8:IsA(((lXd[7]("WXXzDbzG",(0x18),1))))and obyz8.Name==((lXd[7]("GVezRqRXGzRWeReG",(0xe2),5)))then
obyz8.CanTouch=not obyz8.CanTouch
end
end
end
})
_QY1VB:Toggle({
Title=((lXd[7]("XGWXWYsbWVAVfbtztRbWRsbe",(0xb0),1))),
Desc=((lXd[7]("fctWbWAV",(0x1f),3)) .. (lXd[7]("YDzzWXAA",(0x1f),3)) .. (lXd[7]("VXeXAsqD",(0x1f),3)) .. (lXd[7]("ccYWeAAV",(0x1f),3)) .. (lXd[7]("cAcA",(0x1f),3))),
Value=K0N.FastPickup,
Callback=function(_rw19)
K0N.FastPickup=_rw19
if _rw19 then
game.DescendantAdded:Connect(function(Asl17)
if Asl17:IsA(((lXd[7]("RzcqGeAAfzqbRRcWscVfAeRWtcRqYt",(0xcc),3))))then
Asl17.HoldDuration=(0x2b6-0x2b6)
Asl17:GetPropertyChangedSignal(((lXd[7]("zWfbftfYYqqRfzqXfzqzqcYf",(0xbe),5)))):Connect(function()
if K0N.FastPickup then
Asl17.HoldDuration=(0x0-0x0)
end
end)
end
end)
end
end
})
_QY1VB:Toggle({
Title=((lXd[7]("DfzDAecGXs",(0x99),1)) .. (lXd[7]("sfXXDRWzzq",(0x99),1)) .. (lXd[7]("ctcXcXWWDX",(0x99),1)) .. (lXd[7]("DscXXt",(0x99),1))),
Desc=((lXd[7]("YbscVWRzfXqqtX",(0x75),6)) .. (lXd[7]("VeYVsRsteeYGqc",(0x75),6)) .. (lXd[7]("cqVsResWbstfqt",(0x75),6)) .. (lXd[7]("VVsRRcqsYYtG",(0x75),6))),
Value=K0N.AutoPickupScraps,
Callback=function(YKAyZ)
K0N.AutoPickupScraps=YKAyZ
local _Kad=_jUs5.Events.PIC_PU
local TE2g4=workspace.Filter.SpawnedPiles
local GPb=((not(0x1==0x0)))
local _iKFB=tick()
if YKAyZ then
L5V.AutopickupScraps=DNBn2.RenderStepped:Connect(function()
local function zNK()
local Zlk=(0x7*0x2+0x1)
local _mRi0H=nil
for OQDr0,_E4Are in pairs(TE2g4:GetChildren())do
if _E4Are and(_E4Are.Name==((lXd[7]("AqDD",(0x8f),6)))or _E4Are.Name==((lXd[7]("XqsR",(0x3e),3))))then
if _JtF.Character and _JtF.Character.HumanoidRootPart then
local ce7F9=(_JtF.Character.HumanoidRootPart.Position-_E4Are.MeshPart.Position).Magnitude
if ce7F9<Zlk then
Zlk=ce7F9
_mRi0H=_E4Are
end
end
end
end
return _mRi0H
end
local _dXc=zNK()
if _dXc then
if GPb then
_Kad:FireServer(string.reverse(_dXc:GetAttribute(((lXd[7]("YXYGYs",(0x56),5))))))
GPb=((2<1))
end
end
if GPb==((2<1))and tick()-_iKFB>=(4.5+0x1-0x1)then
GPb=((1<2))
_iKFB=tick()
end
end)
else
if L5V.AutopickupScraps then
L5V.AutopickupScraps:Disconnect()
L5V.AutopickupScraps=nil
end
end
end
})
if lXd[6](lXd[10][4])~=1372930308 then error(0xe677) end
_QY1VB:Toggle({
Title=((lXd[7]("WYcAsDXf",(0x87),1)) .. (lXd[7]("VfstDGzs",(0x87),1)) .. (lXd[7]("ceDDcVcb",(0x87),1)) .. (lXd[7]("WVVAsRXf",(0x87),1)) .. (lXd[7]("VVVA",(0x87),1))),
Desc=((lXd[7]("zbGGfDAftAYAXGzDcG",(0xa6),3)) .. (lXd[7]("YqYRsDeYeWsAtRRDqG",(0xa6),3)) .. (lXd[7]("ebAGbDRfDXYARefXbG",(0xa6),3))),
Value=K0N.AutoPickupTools,
Callback=function(_qgf7)
K0N.AutoPickupTools=_qgf7
local l9T=_jUs5.Events.PIC_TLO
local _EgbZL=workspace.Filter.SpawnedTools
local _g6Of=((0x0==0x0))
local _AGdD0=tick()
if _qgf7 then
L5V.AutopickupTools=DNBn2.RenderStepped:Connect(function()
local function _Mlmnu()
local _Uwla=(0x4b-0x3c)
local _MVYne=nil
for eCN,Sxcie in pairs(_EgbZL:GetChildren())do
if Sxcie and _JtF.Character and _JtF.Character.HumanoidRootPart then
local JijmV=Sxcie:FindFirstChild(((lXd[7]("fWqRszqDqWfR",(0x5c),4))))or Sxcie:FindFirstChild(((lXd[7]("VqcGVqctczVbqcsAsfqqscqA",(0x33),4))))
if JijmV and(JijmV:IsA(((lXd[7]("RRbefGqe",(0xff),3))))or JijmV:IsA(((lXd[7]("ReYbbAYAetRXYVRf",(0x8e),4)))))then
if _JtF.Character and _JtF.Character:FindFirstChild(((lXd[7]("sfDcDAceqqbs",(0x54),3)) .. (lXd[7]("RqXceAbtffYc",(0x54),3)) .. (lXd[7]("VWbRRfXV",(0x54),3))))then
local gGz=(_JtF.Character.HumanoidRootPart.Position-JijmV.Position).Magnitude
if gGz<_Uwla then
_Uwla=gGz
_MVYne=Sxcie
end
end
end
end
end
return _MVYne
end
local sXZ=_Mlmnu()
if sXZ then
local _GKAA=sXZ:FindFirstChild(((lXd[7]("WcAcAVDfXcAc",(0xa2),6))))or sXZ:FindFirstChild(((lXd[7]("VfctcfcczezAVzzqsqsssRsq",(0x23),5))))
if _GKAA then
if _g6Of then
l9T:FireServer(_GKAA)
_g6Of=(((0x1-0x1)==0x2))
end
end
end
if _g6Of==(((0x1-0x1)==0x2))and tick()-_AGdD0>=(1.5+0x1-0x1)then
_g6Of=((not(0x1==0x0)))
_AGdD0=tick()
end
end)
else
if L5V.AutopickupTools then
L5V.AutopickupTools:Disconnect()
L5V.AutopickupTools=nil
end
end
end
})
if(((747*825+4)%70)==0x2e)then end
_QY1VB:Toggle({
Title=((lXd[7]("ARsXczXtqtVcDRfRVt",(0x78),4)) .. (lXd[7]("AGsbsqXbqAqRDfqcsY",(0x78),4))),
Desc=((lXd[7]("DbtDRVDeeXWcGR",(0x5),3)) .. (lXd[7]("ReGsWsfYXVfVRb",(0x5),3)) .. (lXd[7]("ARRWAWsbqDGDDb",(0x5),3)) .. (lXd[7]("sXzsGeVAWctR",(0x5),3))),
Value=K0N.AutoPickupMoney,
Callback=function(sbRJq)
K0N.AutoPickupMoney=sbRJq
local gQJv=_jUs5.Events:FindFirstChild(((lXd[7]("GAWRAbAfWVXcAs",(0x9b),6))))
local Kuu2=workspace.Filter.SpawnedBread
local yLmS=((not(0x1==0x0)))
local Vd54i=tick()
if sbRJq then
L5V.AutopickupMoney=DNBn2.RenderStepped:Connect(function()
local function _m6UO()
local cT37=((15+0x3e)-0x3e)
local qYRTc=nil
for o388,_LJ9TG in pairs(Kuu2:GetChildren())do
if _LJ9TG and _JtF.Character and _JtF.Character.HumanoidRootPart then
local nw3=(_JtF.Character.HumanoidRootPart.Position-_LJ9TG.Position).Magnitude
if nw3<cT37 then
cT37=nw3
qYRTc=_LJ9TG
end
end
end
return qYRTc
end
local bjy=_m6UO()
if bjy then
if yLmS then
gQJv:FireServer(bjy)
yLmS=(((0x1-0x1)==0x2))
end
end
if yLmS==((not(0x0==0x0)))and tick()-Vd54i>=(0x2d1-0x2d0)then
yLmS=((1<2))
Vd54i=tick()
end
end)
else
if L5V.AutopickupMoney then
L5V.AutopickupMoney:Disconnect()
L5V.AutopickupMoney=nil
end
end
end
})
local VxZS=EGiF:Tab({Title=((lXd[7]("qGeYGYYbGXtG",(0x8e),5))),Icon=((lXd[7]("fqbDbVRz",(0x8d),1)))})
VxZS:Slider({
Title=((lXd[7]("YsteXz",(0x37),3))),
Desc=((lXd[7]("ftRftGYf",(0xf4),1)) .. (lXd[7]("tDReqYRz",(0xf4),1)) .. (lXd[7]("RtfGGWtc",(0xf4),1)) .. (lXd[7]("ftettbYV",(0xf4),1)) .. (lXd[7]("GAGs",(0xf4),1))),
Value={
Min=(0x27*0x1+0x1f),
Max=(0x2e*0x2+0x1c),
Default=_DcA.FieldOfView
},
Callback=function(undk)
if L5V.cameraFOV then L5V.cameraFOV:Disconnect()end
L5V.cameraFOV=DNBn2.RenderStepped:Connect(function()
_DcA.FieldOfView=undk
end)
end
})
VxZS:Slider({
Title=((lXd[7]("tqGRfsGcAzXRztGAAcDczqzb",(0x43),3))),
Desc=((lXd[7]("VVsbWXXsReeWAVRR",(0x35),3)) .. (lXd[7]("qAWRqWAWWqXAsDRf",(0x35),3)) .. (lXd[7]("VzVtDsbseqVVVsWq",(0x35),3))),
Value={
Min=(0x2a2-0x298),
Max=(0xa2*0x2+0xb0),
Default=_JtF.CameraMaxZoomDistance
},
Callback=function(K4z8a)
_JtF.CameraMaxZoomDistance=K4z8a
end
})
if lXd[6](lXd[10][5])~=979394573 then error(0x49f0) end
VxZS:Slider({
Title=((lXd[7]("fWRVeGbGecAtYeGWAqRWGWAf",(0xfc),4))),
Desc=((lXd[7]("fWeeWGbAGs",(0xfc),4)) .. (lXd[7]("RzfceYezbz",(0xfc),4)) .. (lXd[7]("RAWbbftRGz",(0xfc),4)) .. (lXd[7]("fDRDtR",(0xfc),4))),
Value={
Min=(7.1+0x1-0x1),
Max=((25+0xe6)-0xe6),
Default=(7.1+0x1-0x1)
},
Callback=function(kNu)
if L5V.JumpHeight then L5V.JumpHeight:Disconnect()end
L5V.JumpHeight=DNBn2.RenderStepped:Connect(function()
if _JtF.Character and _JtF.Character:FindFirstChild(((lXd[7]("WtDVXeXRXzcqcecc",(0x17),5))))then
_JtF.Character.Humanoid.UseJumpPower=((0x0==0x1))
_JtF.Character.Humanoid.JumpHeight=kNu
end
end)
end
})
VxZS:Toggle({
Title=((lXd[7]("eftAfetVRDbDWtWRYDWDADeY",(0xbf),2))),
Desc=((lXd[7]("AAcRVfAXVczsWzVYVDWGcVzt",(0x40),5))),
Value=K0N.Infstamina,
Callback=function(Q86Ea)
K0N.Infstamina=Q86Ea
if Q86Ea then
task.spawn(function()
while K0N.Infstamina do
if rNjs.Infstamina==((lXd[7]("zGeffXzeDc",(0x36),3)))then
local _WKzG={}
local function ZkUv()
for _R5B7c,_MoqH in pairs(getgc(((1<2))))do
if type(_MoqH)==((lXd[7]("bfYfYqYWeR",(0x17),6)))and rawget(_MoqH,((lXd[7]("zA",(0x18),4))))then
table.insert(_WKzG,_MoqH)
end
end
end
local _hp2kg=pcall(ZkUv)
if _hp2kg then
for _trgCq,NG93 in pairs(_WKzG)do
NG93.S=(0xa8c-0xa28)
end
end
elseif rNjs.Infstamina==((lXd[7]("WcWDAXXqXcDVDRGWcWcAcs",(0x84),6)))then
if _JtF.Character then
local FHp7=_JtF.Character:FindFirstChild(((lXd[7]("cRctcGcssYVVVcbf",(0x8f),2))))
if FHp7 and not FHp7:GetAttribute(((lXd[7]("GcctGAYbARYVbq",(0x7a),3))))then
FHp7:SetAttribute(((lXd[7]("eGtYtDtVGGtDWb",(0xad),4))),((not(0x1==0x0))))
end
end
_JtF.CharacterAdded:Connect(function(_lyy)
if K0N.Infstamina and _lyy and _lyy:WaitForChild(((lXd[7]("eAeDeztRGWGYGbXt",(0xa),2))))then
local NtWmm=_lyy:FindFirstChild(((lXd[7]("eAqcVfGefAeceqqG",(0x7c),3))))
if NtWmm and not NtWmm:GetAttribute(((lXd[7]("DttWYzYtRDDztf",(0x3b),3))))then
NtWmm:SetAttribute(((lXd[7]("cDVGVssbsDVsqt",(0x31),4))),(((2-1)==0x1)))
end
end
end)
end
DNBn2.RenderStepped:Wait()
end
end)
else
if _JtF.Character then
local qbR=_JtF.Character:FindFirstChild(((lXd[7]("YXYzYcReeAeReYWG",(0x29),2))))
if qbR then
qbR:SetAttribute(((lXd[7]("tsGDRDezRsXDXX",(0xbd),1))),nil)
end
end
end
end
})
if lXd[6](lXd[10][1])~=3441795677 then error(0xead1) end
VxZS:Dropdown({
Title=((lXd[7]("WcVfccAA",(0x6f),4)) .. (lXd[7]("cXVWAAze",(0x6f),4)) .. (lXd[7]("VqAYsYVG",(0x6f),4)) .. (lXd[7]("WcVbzRAz",(0x6f),4)) .. (lXd[7]("zqVY",(0x6f),4))),
Desc=((lXd[7]("RVDzDWtqzqXGGqXzzf",(0x33),4)) .. (lXd[7]("eqXVAftqDeAGtsXGzX",(0x33),4))),
Values={((lXd[7]("AzzcWDWDAX",(0x11),3))),((lXd[7]("qDcYzWsfYGXVGRfAtYsDzq",(0xf9),3)))},
Value=rNjs.Infstamina,
Multi=(((0x1-0x1)==0x2)),
AllowNone=((not(0x0==0x0))),
Callback=function(_NA8m)
rNjs.Infstamina=_NA8m
end
})
VxZS:Toggle({
Title=((lXd[7]("AtsXzXWbsAzfDtzDVeDfVVVDXAVGse",(0xc6),5))),
Desc=((lXd[7]("DbXVGzDGcWWV",(0x81),2)) .. (lXd[7]("AGzDGXzAcYAb",(0x81),2)) .. (lXd[7]("XfXcGczeDRAY",(0x81),2))),
Value=K0N.Nofalldamage,
Callback=function(yk9)
K0N.Nofalldamage=yk9
if yk9 then
if _JtF.Character then
local t1GAC=Instance.new(((lXd[7]("DqXsDczqVXcbcDcYccqc",(0xa5),2))))
t1GAC.Parent=_JtF.Character
t1GAC.Visible=(((0x1-0x1)==0x2))
end
_JtF.CharacterAdded:Connect(function(ih4Lk)
if K0N.Nofalldamage and ih4Lk and ih4Lk:WaitForChild(((lXd[7]("sqzqcszVzbztzszG",(0xa2),5)) .. (lXd[7]("VXcXcccDszzWcRcG",(0xa2),5))))and ih4Lk:WaitForChild(((lXd[7]("RtfVbDYzYRYWRYRc",(0x8a),4))))then
local RRE=Instance.new(((lXd[7]("XbWVXzDWDcAYDDXXXqXc",(0xc),5))))
RRE.Parent=ih4Lk
RRE.Visible=((not(0x0==0x0)))
end
end)
else
if _JtF.Character then
for kNYM,br1HU in pairs(_JtF.Character:GetChildren())do
if br1HU:IsA(((lXd[7]("zbAVXqDRDGcDDcztzRcf",(0x4),4))))and br1HU.Visible==((not(0x0==0x0)))then
br1HU:Destroy()
end
end
end
end
end
})
if lXd[6](lXd[10][2])~=880236919 then error(0x7b3c) end
VxZS:Toggle({
Title=((lXd[7]("ceWtAYzzWRDX",(0x65),5))),
Desc=((lXd[7]("bGYqfYec",(0x9d),5)) .. (lXd[7]("GAfXeDfq",(0x9d),5)) .. (lXd[7]("GceGqYYV",(0x9d),5)) .. (lXd[7]("bGfcbeez",(0x9d),5)) .. (lXd[7]("tfYV",(0x9d),5))),
Value=K0N.Noclip,
Callback=function(SV3)
K0N.Noclip=SV3
if SV3 then
L5V.Noclip=DNBn2.RenderStepped:Connect(function()
local _l7jd=_JtF.Character
if _l7jd then
for iaLu,rnW in pairs(_l7jd:GetDescendants())do
if rnW:IsA(((lXd[7]("WVGRtGGXARWWGzGs",(0xcc),4))))and rnW.CanCollide then
rnW.CanCollide=((not(0x0==0x0)))
end
end
end
end)
else
if L5V.Noclip then
L5V.Noclip:Disconnect()
L5V.Noclip=nil
end
end
end
})
if(((2179*2893+5)%14)==0x3)then end
VxZS:Toggle({
Title=((lXd[7]("qcbWVtRqeAsDtbRDqcebRGbt",(0xee),2))),
Desc=((lXd[7]("YsWceWGYXR",(0x37),6)) .. (lXd[7]("WfYeYtAcRe",(0x37),6)) .. (lXd[7]("RzRfAYRARq",(0x37),6)) .. (lXd[7]("fzWDtRRfXG",(0x37),6)) .. (lXd[7]("Rf",(0x37),6))),
Value=K0N.FakeDown,
Callback=function(_Ot8w)
K0N.FakeDown=_Ot8w
if _Ot8w then
local H3k=CharStats(_JtF).Downed
H3k.Value=((1<2))
H3k:GetPropertyChangedSignal(((lXd[7]("eRARWRXVXD",(0xf0),1)))):Connect(function()
if K0N.FakeDown then
H3k.Value=(((0x1+0x0)==0x1))
end
end)
else
CharStats(_JtF).Downed.Value=((0x0==0x1))
end
end
})
if lXd[6](lXd[10][3])~=1212300029 then error(0xe357) end
VxZS:Toggle({
Title=((lXd[7]("eYAeeRRbXs",(0x2d),6)) .. (lXd[7]("WsYGeXXXtz",(0x2d),6)) .. (lXd[7]("tfetAstARc",(0x2d),6)) .. (lXd[7]("tqRDXs",(0x2d),6))),
Desc=((lXd[7]("bztAeeVzcefGXADGYAWWYYRD",(0xea),3)) .. (lXd[7]("WceAWeGVceVGqAeezAzAqfWD",(0xea),3))),
Value=K0N.Stopneckmove,
Callback=function(_GnrD)
K0N.Stopneckmove=_GnrD
if _GnrD then
if _JtF.Character then
_JtF.Character:SetAttribute(((lXd[7]("ssVYqAsGsVsDfVqfssfefbfsfDfX",(0x49),4))),((1<2)))
end
_JtF.CharacterAdded:Connect(function(a1K)
if a1K and a1K:FindFirstChild(((lXd[7]("DXAXWfWWWWWzWADA",(0x85),5))))then
if K0N.Stopneckmove then
a1K:SetAttribute(((lXd[7]("GWGDGDWzWcXGXAAqDGDWzYDecszG",(0x7e),6))),((not(0x1==0x0))))
end
else
repeat task.wait()until a1K and a1K:FindFirstChild(((lXd[7]("bzYXRAefRctbGYRs",(0xf0),6))))
if K0N.Stopneckmove then
a1K:SetAttribute(((lXd[7]("qzsqftqRqDqWbDqVqzbbfsbzbWbG",(0x56),4))),((1<2)))
end
end
end)
else
if _JtF.Character then
_JtF.Character:SetAttribute(((lXd[7]("fffRfRbebtRqRbbAeqefezRVGWtq",(0xe5),6))),nil)
end
end
end
})
VxZS:Toggle({
Title=((lXd[7]("XtzYffzqsRbAVffRRRqDsRtY",(0x7c),6))),
Desc=((lXd[7]("bWGVtAYXGWWW",(0xd),4)) .. (lXd[7]("bAARGAYztWAG",(0xd),4)) .. (lXd[7]("bDWqtVYWWbXW",(0xd),4))),
Value=K0N.Unbreaklimbs,
Callback=function(_VrpB)
K0N.Unbreaklimbs=_VrpB
local _Ri5=CharStats(_JtF).HealthValues
local function P5Vue()
for _iFOb,A6Ab in pairs(_Ri5:GetChildren())do
for _WYf,_x84 in pairs(A6Ab:GetChildren())do
if _x84 and _x84.Name==((lXd[7]("YRqAfffXbebf",(0x72),4)))then
if K0N.Unbreaklimbs then
_x84.Value=((0x0==0x1))
_x84:GetPropertyChangedSignal(((lXd[7]("tRRVRqezRY",(0xe5),5)))):Connect(function()
if K0N.Unbreaklimbs then
_x84.Value=((not(0x0==0x0)))
end
end)
end
end
end
end
end
P5Vue()
_Ri5.ChildAdded:Connect(P5Vue)
end
})
if lXd[6](lXd[10][4])~=1372930308 then error(0x5a79) end
local GPWk=EGiF:Tab({Title=((lXd[7]("VceqReszefee",(0xcf),4))),Icon=((lXd[7]("YcqWfeVqGz",(0xb4),3)))})
GPWk:Toggle({
Title=((lXd[7]("scVeRGsbsGtqfzfeGzYqtGAA",(0x46),6))),
Desc=((lXd[7]("XzcDzRXRADWtccDcAAzDAeAWzfDGWW",(0xd9),5))),
Value=K0N.Meleeaura,
Callback=function(nTX)
K0N.Meleeaura=nTX
if nTX then
local ewAaO=_jUs5.Events[((lXd[7]("sbRzqsVzAfXG",(0xdd),3)))]
local omdZ=_jUs5.Events[((lXd[7]("sRVRVVVDAbDYXW",(0x28),5)))]
local _DEY
local _N0oEw=nil
local _JATa=tick()
local VSI=tick()
local PTP=(0.1+0x1-0x1)
local _Weu={
Fists=(0.05+0x0),Knuckledusters=(0.05*1.0),Nunchucks=(0.05+0x1-0x1),Shiv=(0.05+0x1-0x1),
Bat=((1+0xfe)-0xfe),[((lXd[7]("tXtqRXYVWtWRXqAXWD",(0xb9),6)))]=((1+0x273)-0x273),Chainsaw=(2.5*1.0),Balisong=(0.05*1.0),
Rambo=(0.3+0x1-0x1),Shovel=(0x83-0x80),Sledgehammer=(0x190-0x18e),Katana=(0.1*1.0),
Wrench=(0.1+0x1-0x1),FireAxe=(2.6+0x0)
}
local function CZm(_ptx)
if not(_ptx and _ptx:FindFirstChild(((lXd[7]("VWsbsefA",(0x97),2)))))then return end
local SEzg=_JtF.Character
if not SEzg then return end
local _nbs=SEzg:FindFirstChildOfClass(((lXd[7]("XRXWXscf",(0xd3),2))))
if not _nbs then return end
local zB1Q=_nbs:FindFirstChild(((lXd[7]("fGYcYAbqYAqfbDbceXeVRX",(0xd3),5))))
if not zB1Q then return end
local PcZ=zB1Q:FindFirstChild(((lXd[7]("esRDeDRVeVAX",(0xae),4))))
if not PcZ then return end
if tick()-VSI>=PTP then
local uoZ=ewAaO:InvokeServer(((lXd[7]("VAYsetRX",(0xd5),4))),tick(),_nbs,((lXd[7]("qcfsRDRqRYXsDY",(0xb9),1))),((lXd[7]("RteWeYeeesWG",(0x23),2))),tick(),((0x0==0x0)))
PTP=_Weu[_nbs.Name]or(0.5+0x1-0x1)
if aAJ1.MeleeAura.ShowAnim then
local czGD=_JtF.Character.Humanoid.Animator:LoadAnimation(PcZ)
czGD:Play()
czGD:AdjustSpeed((1.3*1.0))
end
task.wait((0.3*1.0)+math.random()*(0.2+0x1-0x1))
if _nbs then
local _tp072=_nbs:FindFirstChild(((lXd[7]("tztYtztbtWtVAAWeGcWzWAAe",(0xbf),4))))or _nbs:FindFirstChild(((lXd[7]("bqqRqzYDYqYz",(0x4a),5))))or _JtF.Character:FindFirstChild(((lXd[7]("tsectRtWtfDXAVGbGz",(0xbd),4))))
local _FYBxl={
((lXd[7]("WbsqVfsG",(0x45),5))),tick(),_nbs,((lXd[7]("ssqGVAqbsefcbeYfYA",(0x8d),2))),uoZ,(((0x1+0x0)==0x1)),_tp072,
_ptx:FindFirstChild(_DEY),_ptx,
_JtF.Character.HumanoidRootPart.Position,
_ptx:FindFirstChild(_DEY).Position
}
if _nbs.Name==((lXd[7]("YDfcfYqtqbfXqGfR",(0xc2),5)))then
for _Xlq=(0xe8-0xe7),(0x12c-0x11d)do omdZ:FireServer(unpack(_FYBxl))end
else
omdZ:FireServer(unpack(_FYBxl))
end
VSI=tick()
end
end
end
task.spawn(function()
while K0N.Meleeaura do
local _aDp7=_JtF.Character or _JtF.CharacterAdded:Wait()
if _aDp7 then
local _dsY6l=_aDp7:FindFirstChild(((lXd[7]("tqeqRsGV",(0xea),5)) .. (lXd[7]("RtRXRDGD",(0xea),5)) .. (lXd[7]("GXRXRctD",(0xea),5)) .. (lXd[7]("GWRReqtD",(0xea),5))))
if _dsY6l then
for _Utn5H,arD in pairs(_H5Xo:GetPlayers())do
if arD==_JtF then continue end
local _D0a=arD.Character
if not _D0a then continue end
local sJTBG=_D0a:FindFirstChild(((lXd[7]("VGVsVDqqffVc",(0x52),6)) .. (lXd[7]("VzsqsAVeqqqV",(0x52),6)) .. (lXd[7]("sVqescse",(0x52),6))))
if not sJTBG then continue end
if(_dsY6l.Position-sJTBG.Position).Magnitude>=aAJ1.MeleeAura.Distance then continue end
local _FKeFx=_D0a:FindFirstChildOfClass(((lXd[7]("zVstVcfzfRfWfcfe",(0xbb),5))))
if not _FKeFx or _FKeFx.Health==(0x194-0x194)then continue end
if _D0a:FindFirstChildOfClass(((lXd[7]("WDAzAVXDAfDAzqcWcVDV",(0x7f),6))))then continue end
if aAJ1.MeleeAura.CheckWhiteList and table.find(M7Vlg,arD)then continue end
if aAJ1.MeleeAura.CheckTeam and arD.Team==_JtF.Team then continue end
if aAJ1.MeleeAura.CheckDowned and CharStats(arD).Downed.Value then continue end
local RQzy9=#aAJ1.MeleeAura.TargetParts
if RQzy9==(0x381-0x381)then
_DEY=((lXd[7]("YfzstcfA",(0x62),3)))
elseif RQzy9==(0x23a-0x239)then
_DEY=aAJ1.MeleeAura.TargetParts[(0x11f-0x11e)]
else
if tick()-_JATa>=(0.2*1.0)then
_N0oEw=aAJ1.MeleeAura.TargetParts[math.random((0x372-0x371),RQzy9)]
_JATa=tick()
end
_DEY=_N0oEw or aAJ1.MeleeAura.TargetParts[(0x2d0-0x2cf)]
end
CZm(_D0a)
end
end
end
DNBn2.Heartbeat:Wait()
end
end)
end
end
})
GPWk:Toggle({
Title=((lXd[7]("bWeYGtbbttqeeAYYfVeRbRft",(0x97),5))),
Desc=((lXd[7]("GtfctfYWDt",(0x27),3)) .. (lXd[7]("tbcWzYcsGY",(0x27),3)) .. (lXd[7]("DtzDcRqXXq",(0x27),3)) .. (lXd[7]("YfsWXt",(0x27),3))),
Value=aAJ1.MeleeAura.ShowAnim,
Callback=function(_acUHd)
aAJ1.MeleeAura.ShowAnim=_acUHd
end
})
local aC0w=EGiF:Tab({Title=((lXd[7]("fqYXWRYRbVXq",(0x40),6))),Icon=((lXd[7]("fzXtRV",(0xe7),3)))})
if(((3287*1208+1)%67)==0x2e)then end
aC0w:Toggle({
Title=((lXd[7]("qsfYbW",(0x8b),2))),
Desc=((lXd[7]("DVffsqzzfRqYcDYAbY",(0xa0),4)) .. (lXd[7]("DssDsWzDsDqsccqzYA",(0xa0),4))),
Value=K0N.ESP,
Callback=function(_ypPH)
K0N.ESP=_ypPH
if _ypPH then
L5V.ESP=DNBn2.Heartbeat:Connect(function()
if aAJ1.ESP.Highlight then
for _l0C,H0Dw in pairs(_H5Xo:GetPlayers())do
if H0Dw~=_JtF then
local MOIJ5=H0Dw.Character
if MOIJ5 and not MOIJ5:FindFirstChild(((lXd[7]("RWeDtYtWtzGGGsWRXz",(0x4),2))))then
local _Wr1Rf=Instance.new(((lXd[7]("qXfcbebXbVYARfRttV",(0x42),2))))
_Wr1Rf.Parent=MOIJ5
_Wr1Rf.FillTransparency=(0x2dc-0x2db)
end
end
end
_H5Xo.PlayerAdded:Connect(function(sfFLn)
if K0N.ESP then
local qEZ=sfFLn.Character or sfFLn.CharacterAdded:Wait()
if qEZ and aAJ1.ESP.Highlight and not qEZ:FindFirstChild(((lXd[7]("YVqqYDbGbVezRsGYGX",(0x7c),1))))then
local Vgx3=Instance.new(((lXd[7]("sqcRcDcsVqVWVssYVz",(0x34),4))))
Vgx3.Parent=qEZ
Vgx3.FillTransparency=(0xc-0xb)
end
end
end)
else
for PaDz,_hyB in pairs(_H5Xo:GetPlayers())do
if _hyB~=_JtF then
local eV2=_hyB.Character
if eV2 then
local okk=eV2:FindFirstChild(((lXd[7]("tzRWGAGYGRGzGetGGW",(0xec),5))))
if okk then okk:Destroy()end
end
end
end
end
end)
else
if L5V.ESP then
L5V.ESP:Disconnect()
L5V.ESP=nil
end
for s0A,gUga in pairs(_H5Xo:GetPlayers())do
if gUga~=_JtF then
local WLKW=gUga.Character
if WLKW then
local _NCQW=WLKW:FindFirstChild(((lXd[7]("DYWGWtDzXDcYzXzWVG",(0xf7),1))))
if _NCQW then _NCQW:Destroy()end
end
end
end
end
end
})
if lXd[6](lXd[10][5])~=979394573 then error(0x3d6e) end
aC0w:Toggle({
Title=((lXd[7]("XzAYDYsXXDXXffGbtYYGtGqz",(0xad),1))),
Desc=((lXd[7]("esfWbWRAfqqARbYA",(0x23),5)) .. (lXd[7]("qWeRfRfGRsbbfbRe",(0x23),5)) .. (lXd[7]("qcbeeGbYqYRbqXfG",(0x23),5))),
Value=aAJ1.ESP.Highlight,
Callback=function(_sop)
aAJ1.ESP.Highlight=_sop
end
})
aC0w:Toggle({
Title=((lXd[7]("DVczcAXGzDzDXfzXsAcDXsDs",(0x52),5))),
Desc=((lXd[7]("zcbRqRccYW",(0xaf),4)) .. (lXd[7]("fDcbYRYGcs",(0xaf),4)) .. (lXd[7]("bzYtcGbeYG",(0xaf),4)) .. (lXd[7]("zDqRfe",(0xaf),4))),
Value=K0N.ArmsChams,
Callback=function(hpQH)
K0N.ArmsChams=hpQH
local aLx=_DcA:WaitForChild(((lXd[7]("qsAAAYbcYeAqDDteAz",(0x6),3))))
if hpQH then
aLx[((lXd[7]("qtbbbbYefVGXRXeW",(0xd9),5)))].Material=Enum.Material.ForceField
aLx[((lXd[7]("qRqtYVttfAbzYRYAeG",(0x4f),2)))].Material=Enum.Material.ForceField
else
aLx[((lXd[7]("zVfXfXqcetYbqbqq",(0xbd),5)))].Material=Enum.Material.Plastic
aLx[((lXd[7]("eGeAAfDAtzGsWGWzXX",(0xfc),2)))].Material=Enum.Material.Plastic
end
_JtF.CharacterAdded:Connect(function(t69G)
repeat task.wait()until t69G and t69G.Parent
local kDzi=_DcA:WaitForChild(((lXd[7]("fqbXbeRXGGeWeqeRRb",(0xdb),5))))
if K0N.ArmsChams then
kDzi[((lXd[7]("AqGzWqGGcqDRWWAb",(0xd8),4)))].Material=Enum.Material.ForceField
kDzi[((lXd[7]("sVzqzfzDcRDccDVesA",(0xa8),5)))].Material=Enum.Material.ForceField
else
kDzi[((lXd[7]("VVcXcVcebVfbVtsq",(0x36),4)))].Material=Enum.Material.Plastic
kDzi[((lXd[7]("VVczVYVGVqYAfcsfsD",(0x3c),4)))].Material=Enum.Material.Plastic
end
end)
end
})
if lXd[6](lXd[10][1])~=3441795677 then error(0xc13a) end
local _Ovty={
Enabled=((not(0x1==0x0))),
TeamCheck=(((2-1)==0x1)),
MaxDistance=(0x11f8-0x1130),
FontSize=(0x3*0x2+0x5),
FadeOut={
OnDistance=((not(0x1==0x0))),
OnDeath=(((1+1)==0x1)),
OnLeave=(((1+1)==0x1)),
},
Options={
Teamcheck=((not(0x0==0x0))),TeamcheckRGB=Color3.fromRGB((0x26a-0x26a),(0x1b*0x2+0xc9),((0+0x217)-0x217)),
Friendcheck=(((2-1)==0x1)),FriendcheckRGB=Color3.fromRGB((0x1b-0x1b),(0x73*0x2+0x19),(0x65-0x65)),
Highlight=((not(0x0==0x0))),HighlightRGB=Color3.fromRGB((0x9f6-0x8f7),(0xa0-0xa0),((0+0x325)-0x325)),
},
Drawing={
Chams={
Enabled=((0x0==0x0)),
Thermal=(((2-1)==0x1)),
FillRGB=Color3.fromRGB((0x24*0x7+0x3),(0xd*0xa+0xa),(0x19-0x19)),
Fill_Transparency=(0x89-0x25),
OutlineRGB=Color3.fromRGB((0x23*0x7+0xa),(0x2af-0x223),(0x35f-0x35f)),
Outline_Transparency=(0x12*0x5+0xa),
VisibleCheck=(((2-1)==0x1)),
},
Names={
Enabled=((0x0==0x0)),
RGB=Color3.fromRGB((0x25da-0x24db),(0x22dd-0x21de),(0x16*0xb+0xd)),
},
Flags={
Enabled=((not(0x1==0x0))),
},
Distances={
Enabled=((0x0==0x0)),
Position=((lXd[7]("tztGzYqs",(0xb5),3))),
RGB=Color3.fromRGB((0x2cc-0x1cd),(0x42c-0x32d),(0x20*0x2+0xbf)),
},
Weapons={
Enabled=(((0x1+0x0)==0x1)),WeaponTextRGB=Color3.fromRGB((0x2fd-0x1fe),(0x3d4-0x348),((0+0x39)-0x39)),
Outlined=((not(0x0==0x0))),
Gradient=((not(0x0==0x0))),
GradientRGB1=Color3.fromRGB((0x20df-0x1fe0),(0x3*0x55+0x0),(0x36a-0x26b)),GradientRGB2=Color3.fromRGB((0x78*0x2+0xf),(0x1180-0x10f4),(0x7-0x7)),
},
Healthbar={
Enabled=((not(0x1==0x0))),
HealthText=((not(0x1==0x0))),Lerp=(((1+1)==0x1)),HealthTextRGB=Color3.fromRGB((0x3fc-0x2fd),(0x8*0x11+0x4),(0x192-0x192)),
Width=(2.5+0x1-0x1),
Gradient=(((0x1+0x0)==0x1)),GradientRGB1=Color3.fromRGB((0x23*0x5+0x19),((0+0x40)-0x40),((0+0x372)-0x372)),GradientRGB2=Color3.fromRGB(((60+0x25b)-0x25b),(0x1b*0x2+0x6),(0x27*0x3+0x8)),GradientRGB3=Color3.fromRGB((0x18*0xa+0xf),(0xec4-0xe38),(0x37d-0x37d)),
},
Boxes={
Animate=((0x0==0x0)),
RotationSpeed=(0x5e*0x2+0x70),
Gradient=(((0x1-0x1)==0x2)),GradientRGB1=Color3.fromRGB((0x19*0x2+0xcd),((140+0x27a)-0x27a),(0x310-0x310)),GradientRGB2=Color3.fromRGB((0x0-0x0),(0x0-0x0),(0x22e-0x22e)),
GradientFill=((0x0==0x0)),GradientFillRGB1=Color3.fromRGB(((255+0x1ba)-0x1ba),(0x25*0x3+0x1d),((0+0x239)-0x239)),GradientFillRGB2=Color3.fromRGB((0x1a5-0x1a5),(0x0-0x0),(0x54-0x54)),
Filled={
Enabled=(((2-1)==0x1)),
Transparency=(0.75+0x1-0x1),
RGB=Color3.fromRGB((0x0-0x0),(0x0-0x0),(0x2df-0x2df)),
},
Full={
Enabled=((0x0==0x0)),
RGB=Color3.fromRGB((0x19e6-0x18e7),((255+0x1ea)-0x1ea),(0x1fe0-0x1ee1)),
},
Corner={
Enabled=(((2-1)==0x1)),
RGB=Color3.fromRGB((0x18e7-0x17e8),(0x128-0x9c),(0x13c-0x13c)),
},
},
},
}
local b0rS={}
do
local WQIK,YQzfD,wsRx,_VkYb,EVVPb=game:GetService(((lXd[7]("XtWDXeXfzVzqzbseVz",(0x1),1)))),game:GetService(((lXd[7]("DGAAXezeDWDqDfzYzVcf",(0x5),4)))),game:GetService(((lXd[7]("XcVXetXRGqeszA",(0x33),3)))),game:GetService(((lXd[7]("bfsXszqVYfqWfA",(0x60),4)))),game:GetService(((lXd[7]("VfbbtGeAzcqVYYft",(0x2d),3))))
if lXd[6](lXd[10][2])~=880236919 then error(0x34eb) end
local _eg8k=wsRx.LocalPlayer
if lXd[6](lXd[10][3])~=1212300029 then error(0x1c4a) end
local _I5vOp=WQIK.CurrentCamera
local _QNv=WQIK.CurrentCamera
if(((3787*126+4)%93)==0x4f)then end
local nNFYl=nil
if(((1810*2148+3)%60)==0x33)then end
local _fti7={}
local ET3L=(lXd[9])({4,1,7},{(0x1f*0x1+0xe)})
local _paY4=tick()
local function _M18(t86k,ISGm)
if lXd[6](lXd[10][4])~=1372930308 then error(0xcbe5) end
if not t86k then return end
local tZo=math.max((0.1+0x1-0x1),((1+0x294)-0x294)-(ISGm/_Ovty.MaxDistance))
if lXd[6](lXd[10][5])~=979394573 then error(0x2f77) end
if t86k:IsA(((lXd[7]("tfRctYGXRcAeWeDsXf",(0xbd),1))))then
t86k.TextTransparency=(lXd[9])({4,1,10,1,5},{(0x275-0x274)},tZo)
elseif t86k:IsA(((lXd[7]("VcsDqeqcbAfGfzbAbRRs",(0x60),2))))then
t86k.ImageTransparency=(lXd[9])({4,1,10,1,5},{(0x20-0x1f)},tZo)
elseif t86k:IsA(((lXd[7]("ecDbDcAeXtXWcfzW",(0xea),1))))then
t86k.Transparency=(lXd[9])({4,1,10,1,5},{(0x179-0x178)},tZo)
elseif t86k:IsA(((lXd[7]("bYYRYfRDbW",(0x15),6))))then
t86k.BackgroundTransparency=(lXd[9])({4,1,10,1,5},{((1+0x75)-0x75)},tZo)
elseif t86k:IsA(((lXd[7]("bfYRYzRfReeqeWecWe",(0x2b),2))))then
t86k.FillTransparency=(lXd[9])({4,1,10,1,5},{(0x1c6-0x1c5)},tZo)
if lXd[6](lXd[10][1])~=3441795677 then error(0xfbf2) end
t86k.OutlineTransparency=(lXd[9])({4,1,10,1,5},{(0x272-0x271)},tZo)
end
end
local function uxJK4(cz9vK)
if not nNFYl then return end
if lXd[6](lXd[10][2])~=880236919 then error(0x9e78) end
if _fti7[cz9vK]then return end
if lXd[6](lXd[10][3])~=1212300029 then error(0x47e6) end
local xzC=Z9Nz(((lXd[7]("YDYXRcRYGt",(0x3c),2))),{Parent=nNFYl,BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x108-0x108),(0x294-0x294)),BackgroundTransparency=(0.75*1.0),BorderSizePixel=(0x0-0x0)})
local o72m=Z9Nz(((lXd[7]("qeqXGfeDGctDtDAqWtXs",(0xa2),1))),{Parent=xzC,Enabled=_Ovty.Drawing.Boxes.GradientFill,Color=ColorSequence.new{ColorSequenceKeypoint.new((0x0-0x0),_Ovty.Drawing.Boxes.GradientFillRGB1),ColorSequenceKeypoint.new((0xe-0xd),_Ovty.Drawing.Boxes.GradientFillRGB2)}})
if lXd[6](lXd[10][4])~=1372930308 then error(0x864f) end
local _NyIKA=Z9Nz(((lXd[7]("YsRqRYRGRzGRWeWq",(0x23),2))),{Parent=xzC,Enabled=_Ovty.Drawing.Boxes.Gradient,Transparency=(0x13c-0x13c),Color=Color3.fromRGB((0xcf3-0xbf4),(0x3f6-0x2f7),((255+0x163)-0x163)),LineJoinMode=Enum.LineJoinMode.Miter})
if(((3056*3700+2)%62)==0x8)then end
local JJ0o=Z9Nz(((lXd[7]("cXDzRfRbcGeWbzDzfffG",(0xbd),3))),{Parent=_NyIKA,Enabled=_Ovty.Drawing.Boxes.Gradient,Color=ColorSequence.new{ColorSequenceKeypoint.new((0x15b-0x15b),_Ovty.Drawing.Boxes.GradientRGB1),ColorSequenceKeypoint.new((0x192-0x191),_Ovty.Drawing.Boxes.GradientRGB2)}})
if(((3815*2182+4)%20)==0xc)then end
local w3U=Z9Nz(((lXd[7]("ARtcWYGzWA",(0xd6),4))),{Parent=nNFYl,BackgroundColor3=Color3.fromRGB((0x20*0x2+0xbf),(0x443-0x344),(0x22dd-0x21de)),BackgroundTransparency=(0xa3-0xa3)})
if(((3371*1730+1)%37)>=0x25)then end
local L3rwT=Z9Nz(((lXd[7]("sGqWqefssz",(0x41),6))),{Parent=nNFYl,ZIndex=(lXd[9])({4,1,7},{(0x1d-0x1c)}),BackgroundColor3=Color3.fromRGB((0x182-0x182),(0x0-0x0),(0xbb-0xbb)),BackgroundTransparency=(0x303-0x303)})
if(((3323*3886+5)%51)==0x2f)then end
local J6t5H=Z9Nz(((lXd[7]("YRfcqqRWRzRRGXtYAGAW",(0x91),1))),{Parent=w3U,Enabled=_Ovty.Drawing.Healthbar.Gradient,Rotation=(lXd[9])({4,1,7},{(0x3d1-0x377)}),Color=ColorSequence.new{ColorSequenceKeypoint.new((0x1d8-0x1d8),_Ovty.Drawing.Healthbar.GradientRGB1),ColorSequenceKeypoint.new((0.5*1.0),_Ovty.Drawing.Healthbar.GradientRGB2),ColorSequenceKeypoint.new((0xc3-0xc2),_Ovty.Drawing.Healthbar.GradientRGB3)}})
local rYSO=Z9Nz(((lXd[7]("YtRAefeteXtetcGbAX",(0x16),2))),{Parent=nNFYl,FillTransparency=(0x77-0x76),OutlineTransparency=(0xc-0xc),OutlineColor=Color3.fromRGB((0x64*0x2+0x37),(0xaf0-0xa64),((0+0x80)-0x80)),DepthMode=((lXd[7]("VDsYeDcfXReVfeWczYqDsb",(0x19),3)))})
if lXd[6](lXd[10][5])~=979394573 then error(0x7072) end
local _QZTj=Z9Nz(((lXd[7]("qqffqVbWqe",(0x38),6))),{Parent=nNFYl,BackgroundColor3=_Ovty.Drawing.Boxes.Corner.RGB,Position=UDim2.new(((0+0x2cb)-0x2cb),(0x23b-0x23b),(0x0-0x0),((0+0x2da)-0x2da))})
local _frUl=Z9Nz(((lXd[7]("eVGAAsAzWf",(0xda),1))),{Parent=nNFYl,BackgroundColor3=_Ovty.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x143-0x143),(0x0-0x0),(0x104-0x104),(0x0-0x0))})
if(((2786*3670+4)%88)==0x3)then end
local FIDev=Z9Nz(((lXd[7]("zfcbzsVAzt",(0x77),6))),{Parent=nNFYl,BackgroundColor3=_Ovty.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x0-0x0),(0x5e-0x5e),(0x0-0x0),((0+0x1cb)-0x1cb))})
if(((562*3243+3)%79)==0xa)then end
local zGYwA=Z9Nz(((lXd[7]("tDRReXeYtq",(0xad),4))),{Parent=nNFYl,BackgroundColor3=_Ovty.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x1b0-0x1b0),(0x301-0x301),((0+0x11b)-0x11b),(0x1d4-0x1d4))})
local M3eVM=Z9Nz(((lXd[7]("cAVAsADWbD",(0xb0),3))),{Parent=nNFYl,BackgroundColor3=_Ovty.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x0-0x0),(0x295-0x295),((0+0x173)-0x173),(0x19c-0x19c))})
local Z7aH=Z9Nz(((lXd[7]("zRqcYbRXcb",(0x49),3))),{Parent=nNFYl,BackgroundColor3=_Ovty.Drawing.Boxes.Corner.RGB,Position=UDim2.new(((0+0x339)-0x339),(0x28c-0x28c),(0x210-0x210),(0x0-0x0))})
local _aMx=Z9Nz(((lXd[7]("RRfcYYbzYA",(0x86),4))),{Parent=nNFYl,BackgroundColor3=_Ovty.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0x0-0x0),(0x0-0x0),(0x0-0x0),(0x25-0x25))})
if lXd[6](lXd[10][1])~=3441795677 then error(0xe7e6) end
local _oxR=Z9Nz(((lXd[7]("eeeRtGecAq",(0x22),2))),{Parent=nNFYl,BackgroundColor3=_Ovty.Drawing.Boxes.Corner.RGB,Position=UDim2.new((0xb2-0xb2),(0x2d5-0x2d5),(0x2ee-0x2ee),(0x98-0x98))})
local function CcE3m()
xzC.Visible=((0x0==0x1))
w3U.Visible=((0x0==0x1))
if(((3331*1212+3)%45)==0x21)then end
L3rwT.Visible=(((0x1-0x1)==0x2))
if lXd[6](lXd[10][2])~=880236919 then error(0xc28f) end
_QZTj.Visible=((0x0==0x1))
_frUl.Visible=((2<1))
M3eVM.Visible=(((1+1)==0x1))
Z7aH.Visible=((0x0==0x1))
FIDev.Visible=((2<1))
if(((3786*436+3)%60)==0x17)then end
zGYwA.Visible=((2<1))
_aMx.Visible=(((0x1-0x1)==0x2))
if lXd[6](lXd[10][3])~=1212300029 then error(0x58c3) end
_oxR.Visible=((2<1))
rYSO.Enabled=((0x0==0x1))
end
local _PX930
if(((3466*387+6)%93)==0x33)then end
_PX930=YQzfD.RenderStepped:Connect(function()
if not _Ovty.Enabled then
CcE3m()
return
end
if cz9vK.Character and cz9vK.Character:FindFirstChild(((lXd[7]("WAVfAWVY",(0x98),3)) .. (lXd[7]("cAXfYAWf",(0x98),3)) .. (lXd[7]("cWzfYARb",(0x98),3)) .. (lXd[7]("cWfqcAtb",(0x98),3))))then
local qBZ=cz9vK.Character.HumanoidRootPart
local ud5O=cz9vK.Character:FindFirstChild(((lXd[7]("cAccqfReeAbcsqcG",(0xac),3))))
if not ud5O then return end
local MnZ,doVqp=_QNv:WorldToScreenPoint(qBZ.Position)
local hCTK=(_QNv.CFrame.Position-qBZ.Position).Magnitude/(3.5714285714+0x0)
if doVqp and hCTK<=_Ovty.MaxDistance then
local Ds1c=qBZ.Size.Y
local TyHAP=(Ds1c*_QNv.ViewportSize.Y)/(MnZ.Z*(0x2*0x1+0x0))
local diVy,JMCp=(lXd[9])({4,1,10,1,15},{((3+0xaf)-0xaf)},TyHAP),(4.5*1.0)*TyHAP
if _Ovty.FadeOut.OnDistance then
_M18(xzC,hCTK)
_M18(_NyIKA,hCTK)
_M18(w3U,hCTK)
_M18(L3rwT,hCTK)
_M18(_QZTj,hCTK)
_M18(_frUl,hCTK)
_M18(M3eVM,hCTK)
_M18(Z7aH,hCTK)
_M18(FIDev,hCTK)
_M18(zGYwA,hCTK)
_M18(_aMx,hCTK)
_M18(_oxR,hCTK)
_M18(rYSO,hCTK)
end
if _Ovty.TeamCheck and cz9vK~=_eg8k and((_eg8k.Team~=cz9vK.Team and cz9vK.Team)or(not _eg8k.Team and not cz9vK.Team))then
rYSO.Adornee=cz9vK.Character
rYSO.Enabled=_Ovty.Drawing.Chams.Enabled
rYSO.FillColor=_Ovty.Drawing.Chams.FillRGB
rYSO.OutlineColor=_Ovty.Drawing.Chams.OutlineRGB
if _Ovty.Drawing.Chams.Thermal then
local _SGCY=math.atan(math.sin(tick()*(0x2d0-0x2ce)))*(0x3c-0x3a)/math.pi
rYSO.FillTransparency=_Ovty.Drawing.Chams.Fill_Transparency*_SGCY*(0.01+0x0)
rYSO.OutlineTransparency=_Ovty.Drawing.Chams.Outline_Transparency*_SGCY*(0.01+0x1-0x1)
end
rYSO.DepthMode=_Ovty.Drawing.Chams.VisibleCheck and((lXd[7]("GfXtVsYeccVbDDDb",(0xb9),3)))or((lXd[7]("VWsqcVqfVDfWbGfWYGYefY",(0x25),6)))
_QZTj.Visible=_Ovty.Drawing.Boxes.Corner.Enabled
_QZTj.Position=UDim2.new((0x0-0x0),MnZ.X-diVy/((2+0x1f1)-0x1f1),(0x1fb-0x1fb),MnZ.Y-JMCp/(0x1e6-0x1e4))
_QZTj.Size=UDim2.new((0x1d3-0x1d3),diVy/(0x73-0x6e),((0+0x83)-0x83),(0x262-0x261))
_frUl.Visible=_Ovty.Drawing.Boxes.Corner.Enabled
_frUl.Position=UDim2.new((0x325-0x325),MnZ.X-diVy/(0xff-0xfd),(0x2e0-0x2e0),MnZ.Y-JMCp/(0x31e-0x31c))
_frUl.Size=UDim2.new((0x0-0x0),(0x30-0x2f),((0+0x100)-0x100),JMCp/(0x2*0x2+0x1))
M3eVM.Visible=_Ovty.Drawing.Boxes.Corner.Enabled
M3eVM.Position=UDim2.new((0x2ca-0x2ca),MnZ.X-diVy/(0x2*0x1+0x0),(0xec-0xec),MnZ.Y+JMCp/(0x22d-0x22b))
M3eVM.Size=UDim2.new((0x0-0x0),(0xc-0xb),(0x4-0x4),JMCp/(0x2*0x2+0x1))
M3eVM.AnchorPoint=Vector2.new((0x7b-0x7b),(0x4*0x1+0x1))
Z7aH.Visible=_Ovty.Drawing.Boxes.Corner.Enabled
Z7aH.Position=UDim2.new((0x31a-0x31a),MnZ.X-diVy/(0x4c-0x4a),(0x317-0x317),MnZ.Y+JMCp/(0x2c3-0x2c1))
Z7aH.Size=UDim2.new((0x366-0x366),diVy/(0x96-0x91),(0x2c3-0x2c3),(0x282-0x281))
Z7aH.AnchorPoint=Vector2.new((0x0-0x0),(0x143-0x142))
FIDev.Visible=_Ovty.Drawing.Boxes.Corner.Enabled
FIDev.Position=UDim2.new((0x17-0x17),MnZ.X+diVy/(0xe-0xc),(0x2ac-0x2ac),MnZ.Y-JMCp/(0x36-0x34))
FIDev.Size=UDim2.new((0x150-0x150),diVy/(0x348-0x343),(0x2d-0x2d),((1+0x161)-0x161))
FIDev.AnchorPoint=Vector2.new((0x1f3-0x1f2),(0xef-0xef))
zGYwA.Visible=_Ovty.Drawing.Boxes.Corner.Enabled
zGYwA.Position=UDim2.new((0x270-0x270),MnZ.X+diVy/(0x119-0x117)-(0x2-0x1),((0+0x114)-0x114),MnZ.Y-JMCp/(0x19e-0x19c))
zGYwA.Size=UDim2.new((0x0-0x0),(0x11c-0x11b),(0x231-0x231),JMCp/(0x176-0x171))
zGYwA.AnchorPoint=Vector2.new(((0+0x327)-0x327),(0x0-0x0))
_aMx.Visible=_Ovty.Drawing.Boxes.Corner.Enabled
_aMx.Position=UDim2.new((0x2b1-0x2b1),MnZ.X+diVy/(0x1e-0x1c),(0x9c-0x9c),MnZ.Y+JMCp/(0x44-0x42))
_aMx.Size=UDim2.new((0x14-0x14),(0x16a-0x169),(0x0-0x0),JMCp/((5+0x13a)-0x13a))
_aMx.AnchorPoint=Vector2.new(((1+0x13b)-0x13b),(0x4-0x3))
_oxR.Visible=_Ovty.Drawing.Boxes.Corner.Enabled
_oxR.Position=UDim2.new(((0+0x2a)-0x2a),MnZ.X+diVy/(0x4a-0x48),((0+0x33a)-0x33a),MnZ.Y+JMCp/(0xcb-0xc9))
_oxR.Size=UDim2.new((0x0-0x0),diVy/(0xaf-0xaa),(0x0-0x0),(0xa-0x9))
_oxR.AnchorPoint=Vector2.new((0x9c-0x9b),(0x1e-0x1d))
xzC.Position=UDim2.new((0x0-0x0),MnZ.X-diVy/(0x2*0x1+0x0),(0x0-0x0),MnZ.Y-JMCp/(0x301-0x2ff))
xzC.Size=UDim2.new((0x314-0x314),diVy,(0x25c-0x25c),JMCp)
xzC.Visible=_Ovty.Drawing.Boxes.Full.Enabled
if _Ovty.Drawing.Boxes.Filled.Enabled then
xzC.BackgroundColor3=Color3.fromRGB(((255+0xa7)-0xa7),(0x37*0x2+0x91),(0xe*0x12+0x3))
xzC.BackgroundTransparency=_Ovty.Drawing.Boxes.GradientFill and _Ovty.Drawing.Boxes.Filled.Transparency or(0x228-0x227)
xzC.BorderSizePixel=(0x2d4-0x2d3)
else
xzC.BackgroundTransparency=(0x1a-0x19)
end
ET3L=ET3L+(tick()-_paY4)*_Ovty.Drawing.Boxes.RotationSpeed*math.cos(math.pi/(0x1a1-0x19d)*tick()-math.pi/(0x44-0x42))
if _Ovty.Drawing.Boxes.Animate then
o72m.Rotation=ET3L
JJ0o.Rotation=ET3L
else
o72m.Rotation=(lXd[9])({4,1,7},{(0x10e-0xe1)})
JJ0o.Rotation=(lXd[9])({4,1,7},{(0x654-0x627)})
end
_paY4=tick()
local kRxiF=ud5O.Health/ud5O.MaxHealth
w3U.Visible=_Ovty.Drawing.Healthbar.Enabled
w3U.Position=UDim2.new((0xcc-0xcc),MnZ.X-diVy/(0x6f-0x6d)-((6+0x26c)-0x26c),(0x0-0x0),MnZ.Y-JMCp/(0x2*0x1+0x0)+JMCp*((0x1c3-0x1c2)-kRxiF))
w3U.Size=UDim2.new((0x0-0x0),_Ovty.Drawing.Healthbar.Width,(0x359-0x359),JMCp*kRxiF)
L3rwT.Visible=_Ovty.Drawing.Healthbar.Enabled
L3rwT.Position=UDim2.new(((0+0xe5)-0xe5),MnZ.X-diVy/(0x2*0x1+0x0)-(0x2*0x2+0x2),(0x0-0x0),MnZ.Y-JMCp/(0x4c-0x4a))
L3rwT.Size=UDim2.new((0x0-0x0),_Ovty.Drawing.Healthbar.Width,(0x45-0x45),JMCp)
else
CcE3m()
end
else
CcE3m()
end
else
CcE3m()
end
end)
_fti7[cz9vK]={_PX930}
end
function b0rS:Start()
if(((2183*637+4)%38)==0x15)then end
if nNFYl then return end
nNFYl=Z9Nz(((lXd[7]("qqbeRDRAGXGzRbWcWb",(0x9f),1))),{
Parent=_VkYb,
Name=((lXd[7]("WGVzVzsfcAcscRzWcW",(0x1d),5))),
})
for bcql,_Asr in pairs(wsRx:GetPlayers())do
if _Asr~=_eg8k and not _fti7[_Asr]then
uxJK4(_Asr)
end
end
if lXd[6](lXd[10][4])~=1372930308 then error(0x78a4) end
_fti7.PlayerAdded=wsRx.PlayerAdded:Connect(function(LF1)
if LF1~=_eg8k and not _fti7[LF1]then
uxJK4(LF1)
end
end)
end
function b0rS:Stop()
if(((3900*2115+3)%28)==0x19)then end
if nNFYl then
nNFYl:Destroy()
nNFYl=nil
end
for _OgB,BD2b in pairs(_fti7)do
if type(BD2b)==((lXd[7]("AtDRXXcGzD",(0x10),1)))then
for _r4rhk,hAQSY in ipairs(BD2b)do
hAQSY:Disconnect()
end
else
BD2b:Disconnect()
end
end
if lXd[6](lXd[10][5])~=979394573 then error(0x1ed6) end
_fti7={}
end
function b0rS:SetEnabled(_CM43Q)
if(((488*962+1)%13)==0x2)then end
_Ovty.Enabled=_CM43Q
if(((2714*563+3)%85)==0x21)then end
if _CM43Q then
self:Start()
else
if lXd[6](lXd[10][1])~=3441795677 then error(0x269a) end
self:Stop()
end
end
end
aC0w:Toggle({
Title=((lXd[7]("sWVfVesX",(0xb9),2))),
Desc=((lXd[7]("VqfbcRVfbc",(0xaf),6)) .. (lXd[7]("qDDWcRbRqb",(0xaf),6)) .. (lXd[7]("cXcDfDVWct",(0xaf),6)) .. (lXd[7]("zDfezeDsYf",(0xaf),6)) .. (lXd[7]("zV",(0xaf),6))),
Value=((0x0==0x1)),
Callback=function(wy64)
b0rS:SetEnabled(wy64)
end
})
if(((3040*3934+3)%95)>=0x5f)then end
local hnCh8={}
local L1z=nil
local Yx3cJ=Color3.fromHSV((0x0-0x0),(0x27-0x26),(0x226-0x225))
if(((2885*928+3)%20)>=0x14)then end
local function _fOxx()
if(((3619*2617+1)%59)==0x19)then end
for hso,xnBh8 in pairs(hnCh8)do
if hso and hso.Parent then
hso.Material=xnBh8.material
if(((2407*1694+3)%65)==0x1a)then end
hso.Color=xnBh8.color
hso.Transparency=xnBh8.transparency
end
end
if lXd[6](lXd[10][2])~=880236919 then error(0xc643) end
hnCh8={}
end
local function Qfa9h()
local g63F=tick()%(0x2c5-0x2c4)
Yx3cJ=Color3.fromHSV(g63F,(0x173-0x172),(0x2f5-0x2f4))
end
if lXd[6](lXd[10][3])~=1212300029 then error(0xb8fc) end
local function Qof()
if not _JtF.Character then
if next(hnCh8)then
_fOxx()
end
return
end
local lqN=transparentRainbowToggle and transparentRainbowToggle.Value or((0x0==0x1))
if lqN then
Qfa9h()
end
if(((1230*1385+3)%18)>=0x12)then end
for _nQud3,Qaj in ipairs(_JtF.Character:GetDescendants())do
if Qaj:IsA(((lXd[7]("AeXDzVcesYsGsDqW",(0x1b),1))))then
if not hnCh8[Qaj]then
hnCh8[Qaj]={
material=Qaj.Material,
color=Qaj.Color,
transparency=Qaj.Transparency
}
end
Qaj.Material=Enum.Material.ForceField
if lqN then
Qaj.Color=Yx3cJ
else
if lXd[6](lXd[10][4])~=1372930308 then error(0xfb17) end
Qaj.Color=hnCh8[Qaj].color
end
Qaj.Transparency=(0xed-0xed)
end
end
end
local _Jd8Io=nil
if(((1694*2873+4)%25)>=0x19)then end
local mJaFQ=nil
if lXd[6](lXd[10][5])~=979394573 then error(0xd04c) end
_Jd8Io=aC0w:Toggle({
Title=((lXd[7]("GzbsbWtWqebqtsqYqsADVbsA",(0x32),5))),
Desc=((lXd[7]("DeVfVRzqbtqWcb",(0x95),4)) .. (lXd[7]("VbVcDzqVbAzXfq",(0x95),4)) .. (lXd[7]("qGDtfXstzWbebc",(0x95),4)) .. (lXd[7]("DqfVfRzbfebR",(0x95),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(XjrP)
if XjrP then
if L1z then L1z:Disconnect()end
L1z=DNBn2.Heartbeat:Connect(Qof)
else
if L1z then
L1z:Disconnect()
L1z=nil
end
_fOxx()
end
end
})
if(((256*3035+5)%72)==0x3d)then end
mJaFQ=aC0w:Toggle({
Title=((lXd[7]("qetVGcecbRqAGtqAVfWRctVq",(0x11),1))),
Desc=((lXd[7]("ftezGtbe",(0xfa),4)) .. (lXd[7]("GeeffstD",(0xfa),4)) .. (lXd[7]("tbfDGseD",(0xfa),4)) .. (lXd[7]("fWRDGWbW",(0xfa),4)) .. (lXd[7]("tstD",(0xfa),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_iA2U)
if not _iA2U and _Jd8Io.Value then
_fOxx()
task.wait()
Qof()
end
end
})
local ITXeV=EGiF:Tab({Title=((lXd[7]("RYWRbtGtAbYVAVAzebAsXstG",(0xab),2))),Icon=((lXd[7]("qRqYfffRfzfW",(0x6d),2)))})
if(((365*1831+3)%95)==0x14)then end
local obB=game:GetService(((lXd[7]("XDARXRAfXXXbXt",(0xf7),4))))
local SqdP=game:GetService(((lXd[7]("etYWRRtReGRseqtbtcGq",(0xa4),4))))
if(((3607*963+6)%43)==0x5)then end
local ZVyew=game:GetService(((lXd[7]("cbcVVGfYsfqesVbY",(0x80),2)) .. (lXd[7]("VbVDVzVtsfqefVqR",(0x80),2))))
if lXd[6](lXd[10][1])~=3441795677 then error(0x5681) end
local _j7M=obB.LocalPlayer
local WaZ8=_j7M:GetMouse()
if(((1718*3270+2)%81)==0x4e)then end
local yOVMd={}
function yOVMd:GetCharacter(_BEOeU)
return _BEOeU.Character or _BEOeU.CharacterAdded:Wait()
end
function yOVMd:GetHumanoid(mw1O)
if lXd[6](lXd[10][2])~=880236919 then error(0x79e6) end
return mw1O:FindFirstChildOfClass(((lXd[7]("WffWXYsXseGzbtDz",(0xc7),3))))
end
function yOVMd:GetHead(_H8gz)
if lXd[6](lXd[10][3])~=1212300029 then error(0xe91b) end
return _H8gz:FindFirstChild(((lXd[7]("tfWDReqc",(0x76),3))))
end
if(((1949*4047+3)%63)==0x33)then end
function yOVMd:GetRootPart(rk5K)
if(((2121*3711+3)%96)==0x19)then end
return rk5K:FindFirstChild(((lXd[7]("AXGbGsAqWWWz",(0xde),4)) .. (lXd[7]("GAWYAXWbWGWG",(0xde),4)) .. (lXd[7]("AbWtGXGc",(0xde),4))))
end
function yOVMd:GetDistance(Huldi,nKU6)
return(Huldi-nKU6).Magnitude
end
if(((26*459+1)%62)>=0x3e)then end
function yOVMd:Random(b3A,_WVo)
return math.random(b3A,_WVo)
end
if(((1609*4062+2)%66)==0x31)then end
local fCd={
HeadDamageReduction=((0x0==0x1)),
HeadProtectionBox=(((0x1-0x1)==0x2)),
HideHeadMode=(((0x1-0x1)==0x2)),
AutoParry=((not(0x0==0x0))),
AutoExecute=((2<1)),
AutoParryDistance=(0x28-0x1e)
}
if(((1745*2114+2)%27)>=0x1b)then end
local GBedO=nil
if(((2679*684+1)%58)>=0x3a)then end
local _n7vw=nil
if lXd[6](lXd[10][4])~=1372930308 then error(0x75f0) end
local _EBO=nil
local _DGk2=nil
local BSO=nil
if(((1369*3502+4)%49)==0x2f)then end
local JiFKQ={}
if lXd[6](lXd[10][5])~=979394573 then error(0x8dfd) end
local function LElv(rbE,LFuc)
if lXd[6](lXd[10][1])~=3441795677 then error(0xf7f7) end
local J8f=yOVMd:GetHead(rbE)
if not J8f then return end
if lXd[6](lXd[10][2])~=880236919 then error(0x55d2) end
if LFuc then
JiFKQ[rbE]={
Transparency=J8f.Transparency,
CanCollide=J8f.CanCollide,
CanQuery=J8f.CanQuery,
Massless=J8f.Massless,
Size=J8f.Size
}
J8f.Transparency=(0x257-0x256)
if(((3173*303+4)%75)==0x27)then end
J8f.CanCollide=(((1+1)==0x1))
J8f.CanQuery=((2<1))
J8f.Massless=(((0x1+0x0)==0x1))
J8f.Size=Vector3.new((0.1+0x0),(0.1+0x0),(0.1+0x1-0x1))
else
if lXd[6](lXd[10][3])~=1212300029 then error(0x67f8) end
local _wV8=JiFKQ[rbE]
if _wV8 then
J8f.Transparency=_wV8.Transparency
J8f.CanCollide=_wV8.CanCollide
if(((2138*388+4)%72)>=0x48)then end
J8f.CanQuery=_wV8.CanQuery
J8f.Massless=_wV8.Massless
J8f.Size=_wV8.Size
JiFKQ[rbE]=nil
else
J8f.Transparency=(0x12f-0x12f)
if(((3680*913+6)%32)==0x1b)then end
J8f.CanCollide=(((2-1)==0x1))
J8f.CanQuery=((not(0x1==0x0)))
if(((578*3745+4)%54)>=0x36)then end
J8f.Massless=((2<1))
J8f.Size=Vector3.new((0x18-0x16),(0x2-0x1),((1+0x11)-0x11))
end
end
end
if lXd[6](lXd[10][4])~=1372930308 then error(0x80c9) end
local function _jzY(Ubv)
if fCd.HeadDamageReduction then
local Q8r=yOVMd:GetHumanoid(Ubv)
if lXd[6](lXd[10][5])~=979394573 then error(0xd342) end
if Q8r then
if GBedO then GBedO:Disconnect()end
if lXd[6](lXd[10][1])~=3441795677 then error(0xb4ab) end
GBedO=Q8r.HealthChanged:Connect(function(_LBdQ)
local _xd2Zx=Q8r.MaxHealth-_LBdQ
if _xd2Zx>(0x283-0x265)then
Q8r.Health=(lXd[9])({10,1,10,2,4,1,15,12},{(0.5*1.0)},_LBdQ,_xd2Zx)
end
end)
end
end
if lXd[6](lXd[10][2])~=880236919 then error(0x42ed) end
if fCd.HeadProtectionBox then
local _rMmM=yOVMd:GetHead(Ubv)
if _rMmM then
pcall(function()
_n7vw=_rMmM:FindFirstChild(((lXd[7]("bGfzWeGDeYcWsqftbVYGfcAbsDeb",(0x29),3))))
if not _n7vw then
_n7vw=Instance.new(((lXd[7]("WqWGGsGG",(0xd0),6))))
_n7vw.Name=((lXd[7]("WVARXfAcDeDXDbDVzbVDcVVWVDqs",(0xa1),2)))
_n7vw.Size=Vector3.new((0x15c-0x159),(0x28f-0x28c),(0x2f2-0x2ef))
_n7vw.Transparency=(0x1e-0x1d)
_n7vw.CanCollide=(((0x1+0x0)==0x1))
_n7vw.Anchored=(((0x1-0x1)==0x2))
_n7vw.Parent=_rMmM
local Jrin4=Instance.new(((lXd[7]("VeGzWGAc",(0x17),3))))
Jrin4.Part0=_rMmM
Jrin4.Part1=_n7vw
Jrin4.Parent=_n7vw
end
end)
end
end
if fCd.HideHeadMode then
LElv(Ubv,((not(0x1==0x0))))
end
end
local function AFcZp()
if(((662*2182+1)%47)==0x0)then end
if GBedO then
GBedO:Disconnect()
if lXd[6](lXd[10][3])~=1212300029 then error(0x943c) end
GBedO=nil
end
if lXd[6](lXd[10][4])~=1372930308 then error(0xe731) end
if _n7vw then
pcall(function()_n7vw:Destroy()end)
if(((1799*648+1)%43)==0x13)then end
_n7vw=nil
end
end
if lXd[6](lXd[10][5])~=979394573 then error(0x229b) end
local function hNGB(IIi)
fCd.HeadDamageReduction=IIi
if IIi then
local XisD=yOVMd:GetCharacter(_j7M)
local TIe=yOVMd:GetHumanoid(XisD)
if(((88*4035+2)%85)==0x4c)then end
if TIe then
if GBedO then GBedO:Disconnect()end
if(((158*3341+2)%79)==0x35)then end
GBedO=TIe.HealthChanged:Connect(function(dfgOp)
local yadT=TIe.MaxHealth-dfgOp
if yadT>(0x173-0x155)then
TIe.Health=(lXd[9])({10,1,10,2,4,1,15,12},{(0.5+0x0)},dfgOp,yadT)
end
end)
end
else
if(((4091*113+2)%61)>=0x3d)then end
if GBedO then
GBedO:Disconnect()
GBedO=nil
end
end
end
if lXd[6](lXd[10][1])~=3441795677 then error(0x2a46) end
local function Z3O(_Ny78u)
fCd.HeadProtectionBox=_Ny78u
if _Ny78u then
local qKv=yOVMd:GetCharacter(_j7M)
if lXd[6](lXd[10][2])~=880236919 then error(0xf857) end
local lCp=yOVMd:GetHead(qKv)
if lXd[6](lXd[10][3])~=1212300029 then error(0x9d7d) end
if lCp then
pcall(function()
_n7vw=lCp:FindFirstChild(((lXd[7]("RRRVefteectWWqWRAqGGARAXXGAY",(0xac),6))))
if not _n7vw then
_n7vw=Instance.new(((lXd[7]("VbVDqYfD",(0x8d),2))))
_n7vw.Name=((lXd[7]("bfDceAfRVfqcAWAezqtVXAteXfss",(0x84),3)))
_n7vw.Size=Vector3.new((0x1af-0x1ac),(0x48-0x45),((3+0xc4)-0xc4))
_n7vw.Transparency=(0xef-0xee)
_n7vw.CanCollide=((0x0==0x0))
_n7vw.Anchored=(((1+1)==0x1))
_n7vw.Parent=lCp
local iTuH=Instance.new(((lXd[7]("YGYtbXec",(0x92),1))))
iTuH.Part0=lCp
iTuH.Part1=_n7vw
iTuH.Parent=_n7vw
end
end)
end
else
if _n7vw then
pcall(function()_n7vw:Destroy()end)
if(((2942*209+1)%52)==0x20)then end
_n7vw=nil
end
end
end
if lXd[6](lXd[10][4])~=1372930308 then error(0x117e) end
local function sfuE8(Arw)
if lXd[6](lXd[10][5])~=979394573 then error(0x1bf5) end
fCd.HideHeadMode=Arw
if lXd[6](lXd[10][1])~=3441795677 then error(0x44b8) end
local eZEw=yOVMd:GetCharacter(_j7M)
if(((3174*1350+2)%36)>=0x24)then end
if Arw then
LElv(eZEw,(((2-1)==0x1)))
else
if(((3247*1764+4)%51)==0x31)then end
LElv(eZEw,((not(0x0==0x0))))
end
end
if(((2004*3865+4)%11)>=0xb)then end
local function _kqq2C(gNLju)
fCd.AutoParry=gNLju
if(((3255*2641+3)%29)==0x1)then end
if _DGk2 then
_DGk2:Disconnect()
_DGk2=nil
end
if(((3249*2340+4)%25)>=0x19)then end
if gNLju then
_DGk2=SqdP.Heartbeat:Connect(function()
local _dqit=yOVMd:GetCharacter(_j7M)
local uPB=yOVMd:GetRootPart(_dqit)
if not uPB then return end
local JVUj=fCd.AutoParryDistance
for eWpC,_k6u2S in ipairs(obB:GetPlayers())do
if _k6u2S==_j7M then continue end
local LSFw=yOVMd:GetCharacter(_k6u2S)
local _uxm=yOVMd:GetRootPart(LSFw)
if _uxm then
local _KiV=yOVMd:GetDistance(uPB.Position,_uxm.Position)
if _KiV<=JVUj then
local M1XZ=LSFw:FindFirstChildOfClass(((lXd[7]("qXYRYGYA",(0xcf),5))))
if M1XZ and M1XZ:IsA(((lXd[7]("sYccVbVX",(0x43),4))))then
pcall(function()
if syn and syn.input then
syn.input:SendKeyEvent(((lXd[7]("RX",(0xa0),3))),(((2-1)==0x1)))
task.wait((0.1*1.0))
syn.input:SendKeyEvent(((lXd[7]("tY",(0xc0),1))),((not(0x0==0x0))))
elseif keypress and keyrelease then
keypress(((81+0x1f0)-0x1f0))
task.wait((0.1+0x0))
keyrelease((0x11*0x2+0x2f))
else
local ONesc=game:GetService(((lXd[7]("sXcefVAXDYqcAtbqbXbeYz",(0xa6),3))))
ONesc:CaptureController()
ONesc:ClickButton1(Vector2.new(((0+0xa8)-0xa8),((0+0x208)-0x208)))
end
end)
end
end
end
end
end)
end
end
local function lTTV(_oQf4)
if(((2919*253+1)%15)==0xc)then end
fCd.AutoExecute=_oQf4
if lXd[6](lXd[10][2])~=880236919 then error(0x5056) end
if BSO then
BSO:Disconnect()
if(((769*1126+2)%94)==0x5c)then end
BSO=nil
end
if _oQf4 then
BSO=SqdP.RenderStepped:Connect(function()
local Ln4No=yOVMd:GetCharacter(_j7M)
local _aO9I=WaZ8.Target
if _aO9I then
local iVF=_aO9I:FindFirstAncestorOfClass(((lXd[7]("XeXGXszYXX",(0x9a),6))))
if iVF and iVF:FindFirstChild(((lXd[7]("zeDDDfDtcccf",(0x6a),3))))then
pcall(function()
local VWFY=Ln4No:FindFirstChildOfClass(((lXd[7]("WYtcGbGX",(0xd3),4))))
if VWFY then
VWFY:Activate()
end
end)
end
end
end)
end
end
if lXd[6](lXd[10][3])~=1212300029 then error(0xbc86) end
local function fznW8()
if lXd[6](lXd[10][4])~=1372930308 then error(0xd4ba) end
_j7M.CharacterAdded:Connect(function(nhtw)
_jzY(nhtw)
end)
if(((262*812+6)%63)==0x25)then end
_j7M.CharacterRemoving:Connect(function()
AFcZp()
end)
if(((1587*1273+6)%51)==0x1)then end
if _j7M.Character then
_jzY(_j7M.Character)
end
end
ITXeV:Button({
Title=((lXd[7]("cccecRVRVGVV",(0x3a),4)) .. (lXd[7]("cDcWbqtRDXXe",(0x3a),4)) .. (lXd[7]("etWDXtbctcAW",(0x3a),4)) .. (lXd[7]("DAeXXGAbtcAD",(0x3a),4)) .. (lXd[7]("DVfX",(0x3a),4))),
Desc="",
Callback=function()
local zJs=next
local _w1M,_Vkrw=getgc(((1<2)))
while(((2-1)==0x1))do
local _vZ1
_Vkrw,v7=zJs(_w1M,_Vkrw)
if _Vkrw==nil then
break
end
if typeof(_vZ1)==((lXd[7]("ccVGVXsVstqXfXfR",(0x49),6)))and(getfenv(_vZ1).script and(getfenv(_vZ1).script.Parent==nil and not isourclosure(_vZ1)))then
local _yO5=debug.info(_vZ1,((lXd[7]("fG",(0x53),6))))
if _yO5~=((lXd[7]("qqVsfq",(0x42),6)))and not(_yO5:find(((lXd[7]("GWsbbXARXcXGfz",(0x7),3))))or _yO5:find(((lXd[7]("fqWXAbYXDRzzeGRc",(0xb7),3)) .. (lXd[7]("qqfWVYsXVeVVGYcV",(0xb7),3)))))then
hookfunction(_vZ1,function()
return coroutine.yield()
end)
end
end
end
end
})
ITXeV:Toggle({
Title=((lXd[7]("DffRWcbcDYsffWGcRe",(0xe4),3)) .. (lXd[7]("bYWGAcessYYftWccRe",(0xe4),3))),
Desc="",
Value=(((1+1)==0x1)),
Callback=hNGB
})
ITXeV:Toggle({
Title=((lXd[7]("WbzesfAbzVVeXD",(0x68),2)) .. (lXd[7]("zRWtcqsfAzVzcf",(0x68),2)) .. (lXd[7]("DeDsWcccsqXYVq",(0x68),2))),
Desc="",
Value=(((1+1)==0x1)),
Callback=Z3O
})
ITXeV:Toggle({
Title=((lXd[7]("cfVWXVqDqXzq",(0x50),2))),
Desc="",
Value=((0x0==0x1)),
Callback=sfuE8
})
ITXeV:Toggle({
Title=((lXd[7]("tecGcfARsesfDeGGbfDezGcf",(0xa0),3))),
Desc="",
Value=((2<1)),
Callback=_kqq2C
})
if(((1027*3040+1)%53)==0x14)then end
ITXeV:Slider({
Title=((lXd[7]("fRYcXqzAct",(0xa7),3)) .. (lXd[7]("cbXWqqcscb",(0xa7),3)) .. (lXd[7]("tefWWRXDAq",(0xa7),3)) .. (lXd[7]("DfcDbt",(0xa7),3))),
Desc="",
Value={
Min=(0xe4-0xe4),
Max=(0x1a8-0x18a),
Default=(0x140-0x136),
},
Callback=function(QsUN)
fCd.AutoParryDistance=QsUN
end
})
ITXeV:Toggle({
Title=((lXd[7]("eXzqXbtzzzDYGDzfVtWXVVzt",(0x3e),4))),
Desc="",
Value=((2<1)),
Callback=lTTV
})
fznW8()
