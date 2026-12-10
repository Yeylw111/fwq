--[[ This file is protected by ylw ]]
local _b7g={}
_b7g[1],_b7g[2],_b7g[3]=string.byte,string.char,table.concat
_b7g[4]=(function()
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
_b7g[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_b7g[1](s,i))%0x100000000 end
return h%0x100000000
end
_b7g[5]={}
do local t="qeVcDGzRYfXWtAbs" for i=1,#t do _b7g[5][_b7g[1](t,i)]=i-1 end end
_b7g[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_b7g[2](_b7g[4](_b7g[5][_b7g[1](s,i*2-1)]*16+_b7g[5][_b7g[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_b7g[2]((_b7g[5][_b7g[1](s,i*2-1)]*16+_b7g[5][_b7g[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_b7g[4](_b7g[5][_b7g[1](s,i*2-1)]*16+_b7g[5][_b7g[1](s,i*2)],(k*j)%256) o[j]=_b7g[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_b7g[2]((_b7g[5][_b7g[1](s,i*2-1)]*16+_b7g[5][_b7g[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_b7g[2](_b7g[4](_b7g[5][_b7g[1](s,i*2-1)]*16+_b7g[5][_b7g[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_b7g[5][_b7g[1](s,i*2-1)]*16+_b7g[5][_b7g[1](s,i*2)] o[j]=_b7g[2]((255-((e-(k+j*9)%256))%256)) end
end
return _b7g[3](o)
end
_b7g[9]=function(b4v,Lh,...)
local _v1Y={}
local xMD=0
local R1={...}
local ReN=1
while ReN<=#b4v do
local S5W=b4v[ReN]
if S5W==12 then ReN=ReN+1 xMD=xMD+1 _v1Y[xMD]=Lh[b4v[ReN]]
elseif S5W==5 then ReN=ReN+1 xMD=xMD+1 _v1Y[xMD]=R1[b4v[ReN]]
elseif S5W==15 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD]+_v1Y[xMD+1]
elseif S5W==6 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD]-_v1Y[xMD+1]
elseif S5W==1 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD]*_v1Y[xMD+1]
elseif S5W==2 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD]/_v1Y[xMD+1]
elseif S5W==13 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD]%_v1Y[xMD+1]
elseif S5W==9 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD]//_v1Y[xMD+1]
elseif S5W==8 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD]^_v1Y[xMD+1]
elseif S5W==14 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD].._v1Y[xMD+1]
elseif S5W==19 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD]==_v1Y[xMD+1]
elseif S5W==17 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD]~=_v1Y[xMD+1]
elseif S5W==16 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD]<_v1Y[xMD+1]
elseif S5W==10 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD]<=_v1Y[xMD+1]
elseif S5W==4 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD]>_v1Y[xMD+1]
elseif S5W==11 then xMD=xMD-1 _v1Y[xMD]=_v1Y[xMD]>=_v1Y[xMD+1]
elseif S5W==7 then _v1Y[xMD]=-_v1Y[xMD]
elseif S5W==18 then _v1Y[xMD]=not _v1Y[xMD]
elseif S5W==3 then _v1Y[xMD]=#_v1Y[xMD]
end
ReN=ReN+1
end
return _v1Y[xMD]
end
do
local ok3,b=pcall(function() return _b7g[1]("A",1)==65 and _b7g[2](66)=="B" and _b7g[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x432a) end
end
_b7g[10]={"dc4528d0b455dc45323ae","eb708b57245135179ba","80f28b2fd34f1","752543958f0aa4491446a18a7","4ad19ebc5af98033bfcf2e3e5","6027c66e465015"}
if _b7g[6](_b7g[10][1])~=4109824116 or _b7g[6](_b7g[10][2])~=1018825720 or _b7g[6](_b7g[10][3])~=3603462610 or _b7g[6](_b7g[10][4])~=1445819070 or _b7g[6](_b7g[10][5])~=605487095 or _b7g[6](_b7g[10][6])~=4237209782 then error(0x93c7) end
_b7g[11]=loadstring or load
local TZin,uY4gf,_TtLC,dxA,oUpT,EpZDq,MUgdT,_ql0,_YNfoH,_yK5,_Or0g,_QJp7,_BqVC,Ho1
do
local VC4XE,VHS,_byI,_lKx,_Wpn,ogV,fKK,e5n4x,A9RBh,JPQBT,X3Tkm,_FZcr,sEAV4,yWm,_WbJ,g84,W0Ha0,Kknau,_dRh,tylV,_F6zY,DPoLA,HX7wW,yAW,_flMu,_s58,bI8Q,_sqe,hTqSg,dUg,Wm5Dx,EJ4e,J97,QYE,_vpZt,krhb,qaF,AcQ2,QV47O,t1Tm4,PRO0,eN2Z,_LUjv,qlT,xle,uDwI,wXv,_Et5,_VoLNB,fvv,Jzwlm,YbmpV,AnQH,YWFI,z0wG,_pQPR,_dm5,mKBs,da5IH,_jFgi,N0YS7,_XzVG2,Kqc,TpmyW,uSN0K,TbXrd,xPBpV,_mgeeR,MH3Lc
TZin=(_b7g[11])(game:HttpGet(((_b7g[7]("GVGfGDDWDfqWsWszcDebVsbeeGeV",(0x11),4)) .. (_b7g[7]("GbDAGGcADWDDcecfVGVtVzVReceR",(0x11),4)) .. (_b7g[7]("GbecDcDXDcqqVGVtcWVfVsbDAsAX",(0x11),4)) .. (_b7g[7]("efeVqsDAcWcRcsszVXVVefeRVeAY",(0x11),4)) .. (_b7g[7]("GRDzDfDfqGcbVAcqcqbWVtVWVV",(0x11),4)))))()
uY4gf=TZin:CreateWindow({
Title=((_b7g[7]("zWDsDDGzeczsGt",(0x12),5))),
Icon=((_b7g[7]("RcGszzze",(0xe5),2))),
Author=((_b7g[7]("cfDWbADeVscG",(0x24),4))),
Folder=((_b7g[7]("GYGWYWctcqVWcW",(0x7f),6))),
Background=((_b7g[7]("qfeqeceXebDXGtGfebeGqWbXsqbXXGbAsb",(0x2f),5)) .. (_b7g[7]("qtDWcbqseDetqDDRDYDAGqbYbtbfbDXebc",(0x2f),5)) .. (_b7g[7]("qqecDYeYqYezqqGfeeefebbzszXRbzbssY",(0x2f),5)) .. (_b7g[7]("qsDWqbqRqteRezVfeAecqYbtbfbRbXbXtb",(0x2f),5)) .. (_b7g[7]("GqGcGbGtGADGDXDbDADfDtWqWtXzsWbqsz",(0x2f),5))),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0xd*0x2c+0x8),((460+0x14e)-0x14e)),
Transparency=(0.0+0x0),
Theme=((_b7g[7]("sWecesec",(0x44),4))),
SideBarWidth=(0x7d0-0x708),
ScrollBarEnabled=(((2-1)==0x1)),
})
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x20df) end

VC4XE=uY4gf.UIElements.Main
if VC4XE then
local lH2=Instance.new(((_b7g[7]("fVfeYbYXYGGADtGe",(0xf5),2))))
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x4074) end
lH2.Name=((_b7g[7]("GRDbGXGfeXVVeeesezbs",(0x8),1)))
lH2.Thickness=(1.5+0x0)
lH2.Color=Color3.fromRGB((0x17b-0x13f),((150+0x22)-0x22),((255+0x19e)-0x19e))
lH2.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _Xfhi=Instance.new(((_b7g[7]("YcRzzzzcGRDAGRVGVqVG",(0xc9),2))))
_Xfhi.Name=((_b7g[7]("cXGszcDbVWGecWcfcfcqcDcG",(0x3),4)))
if(((2203*1530+1)%25)==0xf)then end
_Xfhi.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1e1-0x1e1),Color3.fromRGB((0x26*0x2+0x7c),((235+0x112)-0x112),(0x8*0x1f+0x7))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x1e3-0x16b),((190+0x210)-0x210),(0x480-0x381))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x85-0x5d),(0x7*0x12+0x4),(0x22*0x7+0x11))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x2*0x2+0x10),(0x23*0x2+0x0),(0x19c8-0x1900))),
ColorSequenceKeypoint.new((0x253-0x252),Color3.fromRGB(((8+0x1d8)-0x1d8),(0x1fd-0x1e9),(0x302-0x2c6)))
})
_Xfhi.Enabled=(((0x1+0x0)==0x1))
if _b7g[6](_b7g[10][3])~=3603462610 then error(0xfdb5) end
_Xfhi.Offset=Vector2.new(((0+0x23e)-0x23e),(0xf0-0xf0))
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x458f) end
lH2.Parent=VC4XE
if(((3951*2768+5)%22)>=0x16)then end
_Xfhi.Parent=lH2
if _b7g[6](_b7g[10][5])~=605487095 then error(0xa906) end
task.spawn(function()
local _p6Crb=(0x110-0xe8)
while VC4XE and VC4XE.Parent do
task.wait((0.01+0x0))
_Xfhi.Rotation=(_Xfhi.Rotation+_p6Crb*(0.1+0x1-0x1))%(0xa9*0x2+0x16)
end
end)
end
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x4280) end

uY4gf:EditOpenButton({
Title=((_b7g[7]("ctceAtRbtDAXqV",(0xc6),3))),
Icon="",
CornerRadius=UDim.new((0x334-0x334),(0x70-0x60)),
StrokeThickness=(0x36-0x34),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((200+0x2ba)-0x2ba),(0x268-0x17d),(0x1ce3-0x1be4))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB(((90+0x57)-0x57),((170+0x24a)-0x24a),(0x20df-0x1fe0))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x3c-0x1e),(0xabe-0xa50),((255+0x1ea)-0x1ea))),
ColorSequenceKeypoint.new((0x81-0x80),Color3.fromRGB((0x104-0xfa),(0x456-0x438),(0x15*0x3+0x11)))
}),
Draggable=(((2-1)==0x1)),
})
if _b7g[6](_b7g[10][1])~=4109824116 then error(0xf44a) end

uY4gf:Tag({
Title=((_b7g[7]("RGVDcVGV",(0x86),1)) .. (_b7g[7]("VcqVDYeb",(0x86),1)) .. (_b7g[7]("cDDGqcqt",(0x86),1)) .. (_b7g[7]("RGeYeGGA",(0x86),1)) .. (_b7g[7]("eAqf",(0x86),1))),
Color=Color3.fromHex(((_b7g[7]("sXbqbYtbAzWtAz",(0xf1),6))))
})
if(((3948*3481+2)%92)==0x40)then end

uY4gf:Tag({
Title=((_b7g[7]("qYDRYesqWAWeAWtVtsYebAtD",(0xe2),1))),
Color=Color3.fromHex(((_b7g[7]("XstAtYtcWbXcfb",(0x6f),4))))
})
uY4gf:Tag({
Title=((_b7g[7]("tzfWWXtfXzWsAcXsYAARAzsqRAzX",(0x10),5)))..os.date(((_b7g[7]("tqRXRWWDzGzzYWGq",(0x24),2)))),
Color=Color3.fromHex(((_b7g[7]("eGqfqqsfstsVsb",(0x19),6))))
})
if(((1553*816+4)%94)>=0x5e)then end

_TtLC=uY4gf:Tab({
Title=((_b7g[7]("beWqXbAzYszGtDzDRDWYDbYc",(0xfe),4))),
Icon=((_b7g[7]("AYtsXXXqWW",(0x9e),1))),
Locked=(((0x1-0x1)==0x2)),
})
_TtLC:Keybind({
Title=((_b7g[7]("sGYWffAe",(0x5),1)) .. (_b7g[7]("fzYbtfYG",(0x5),1)) .. (_b7g[7]("fVsXXfYX",(0x5),1)) .. (_b7g[7]("sGWGWWAt",(0x5),1)) .. (_b7g[7]("fAWt",(0x5),1))),
Desc=((_b7g[7]("AtsVtsAAWzftWDYqfqRR",(0x81),1))),
Value=((_b7g[7]("fsWfWDWbXAYsWRYWYcft",(0x65),5))),
Callback=function(_ReQR)
uY4gf:Toggle()
end,
})
_TtLC:Button({
Flag=((_b7g[7]("fD",(0x98),4))),
Title=((_b7g[7]("RqccVqzqqfVf",(0x72),4))),
Desc=((_b7g[7]("DtVqeYGcVAcbGWGRRGVcDfGGVYRbRfctzcGbqDze",(0x54),5)) .. (_b7g[7]("VcDWqAcDGVVXeVVYRtGsVARDzGcRGsDRccGAGt",(0x54),5))),
Callback=function()
(_b7g[11])(game:HttpGet(((_b7g[7]("tVtftDWWWfRWzWzzXDYbfsGeYGYVYYRRRszRRGzbGWzcDsGz",(0xa1),4)) .. (_b7g[7]("tYtfWGWfWXzsfsXzfsGtYtfGYcRXYeDzDecRcccDVGzzDbDb",(0xa1),4)) .. (_b7g[7]("YRtYWcWAXsWeWqzzXDfVYbfzDAYeRfRqzbRYVszYGRGXGXez",(0xa1),4)) .. (_b7g[7]("RsfXYzRqRbYczeRYzYGVzAGfDcGeDtcDDWDzVbzszbzG",(0xa1),4)))))()
end
})
VHS=((2<1))
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x9027) end

_byI=((not(0x0==0x0)))
_TtLC:Toggle({
Flag=((_b7g[7]("eD",(0x19),1))),
Title=((_b7g[7]("zqfeVczczsqWcXDRbtefcbAGYfszqRXAqzqcfz",(0x73),6)) .. (_b7g[7]("cYRcDAeADRGYsbcAVfbzDcqVtAesecWqsssDfz",(0x73),6)) .. (_b7g[7]("bWGfzXeqzfzzsfDAezAAVDVVtcsqqRXYAebb",(0x73),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(omZpe)
if omZpe then AddToArrayList(((_b7g[7]("XGWzGtWGWVDG",(0x22),6))))else RemoveFromArrayList(((_b7g[7]("qXRcRVeezcDt",(0xf6),5))))end
VHS=omZpe
local jQfU=game:GetService(((_b7g[7]("qXeYebeGqAqVsWqfsG",(0x43),4)) .. (_b7g[7]("etqzVVeYezqqqesX",(0x43),4))))
local RHO=jQfU:WaitForChild(((_b7g[7]("bDbfAetAtztGts",(0x19),6)))):WaitForChild(((_b7g[7]("DqRsRqDYGzcq",(0xf6),1)))):WaitForChild(((_b7g[7]("tfWXWsWGYD",(0x3b),2))))
local ETK=game:GetService(((_b7g[7]("tVsctAtqXcXefc",(0x85),1))))
local k1M=ETK.LocalPlayer
local gL7=k1M.Character or k1M.CharacterAdded:Wait()
local function _uExra()
pcall(function()
RHO:FireServer(((0x0==0x0)))
end)
end
if VHS then
_uExra()
end
if not _byI then
_byI=((1<2))
task.spawn(function()
while(((2-1)==0x1))do
task.wait((0.01+0x1-0x1))
if VHS then
local _v2zHw,uLU=pcall(function()
return gL7:GetAttribute(((_b7g[7]("zWzWGsGXDWGqDzeGcsqb",(0xbe),2))))
end)
if _v2zHw and not uLU then
_uExra()
end
end
end
end)
end
end
})
if(((4030*1861+6)%30)>=0x1e)then end

_lKx=game:GetService(((_b7g[7]("RRDAGWDVGYGR",(0x91),5)) .. (_b7g[7]("DDGtDbDXzVDq",(0x91),5)) .. (_b7g[7]("DXGXDXDfGD",(0x91),5)))).Settings.Cooldowns.Dash.Value
if(((1102*1629+3)%40)==0x5)then end

_TtLC:Toggle({
Flag=((_b7g[7]("qY",(0x2e),1))),
Title=((_b7g[7]("zfcbVVGsqYezDAsfsAcAAfqGVbAesc",(0x76),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(p4Z)
if p4Z then AddToArrayList(((_b7g[7]("XbttzWfqWYGqYtYtcDzRReezDsVsqq",(0xdc),6))))else RemoveFromArrayList(((_b7g[7]("YfXRDzzWfcVWzRzRqsDVDtseVXqXAW",(0xb7),6))))end
local V2R=game:GetService(((_b7g[7]("XzYsbzsA",(0xd8),3)) .. (_b7g[7]("VRfbYzDb",(0xd8),3)) .. (_b7g[7]("VRWAszYb",(0xd8),3)) .. (_b7g[7]("ezfbfRVb",(0xd8),3)) .. (_b7g[7]("Yb",(0xd8),3)))).Settings.Cooldowns.Dash
if p4Z then
V2R.Value=(0x2c5-0x2c4)
else
V2R.Value=_lKx
end
end
})
if(((3288*2864+3)%65)>=0x41)then end

_Wpn=game:GetService(((_b7g[7]("XtWARXDXYYDX",(0x6f),3)) .. (_b7g[7]("AAebsXeWffRf",(0x6f),3)) .. (_b7g[7]("RAtXGWsfff",(0x6f),3)))).Settings.Cooldowns.Melee.Value
if(((1964*3208+2)%29)==0x1)then end

_TtLC:Toggle({
Flag=((_b7g[7]("Yq",(0xac),6))),
Title=((_b7g[7]("WtYbGWXWDYGcftDYDtYtVYGDRAVqDV",(0x27),4))),
Value=(((1+1)==0x1)),
Callback=function(iFtrg)
if iFtrg then AddToArrayList(((_b7g[7]("sAeWWXAsqRfsAWAWYctYtszYWDRADW",(0x2b),6))))else RemoveFromArrayList(((_b7g[7]("XqRVtcYbGzXbzVGVfXDGVbYGVfGqRV",(0x83),2))))end
local LshV=game:GetService(((_b7g[7]("VtsARXqXqYYX",(0xaf),3)) .. (_b7g[7]("GAGbsXGWefWf",(0xaf),3)) .. (_b7g[7]("cAtXeWRfGf",(0xaf),3)))).Settings.Cooldowns.Melee
if iFtrg then
LshV.Value=(0x2ed-0x2ec)
else
LshV.Value=_Wpn
end
end
})
ogV=game:GetService(((_b7g[7]("GeGszGGt",(0xfc),4)) .. (_b7g[7]("zYGAGzzD",(0xfc),4)) .. (_b7g[7]("zDGbDYzD",(0xfc),4)) .. (_b7g[7]("zbztGzGR",(0xfc),4)) .. (_b7g[7]("zD",(0xfc),4))))
fKK=ogV.Settings
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x339e) end

e5n4x=fKK.Cooldowns.Ability.Value
if(((3001*210+5)%13)==0x6)then end

_TtLC:Toggle({
Flag=((_b7g[7]("Xq",(0x64),2))),
Title=((_b7g[7]("YWGWeXRYqfqtze",(0x74),2)) .. (_b7g[7]("cVYcDbezzbVVeV",(0x74),2)) .. (_b7g[7]("GcYcetDWzAXXVs",(0x74),2)) .. (_b7g[7]("cRDGRscfqWzRcX",(0x74),2)) .. (_b7g[7]("WfcWqWzc",(0x74),2))),
Value=(((1+1)==0x1)),
Callback=function(_TOeRt)
if _TOeRt then AddToArrayList(((_b7g[7]("DccYcsVDGXGWeGfRXAssXeYcXDtcbs",(0x98),1))))else RemoveFromArrayList(((_b7g[7]("qtAbVssXtVeXtbWbqzAzfGscYDYRAt",(0xef),2))))end
fKK.Cooldowns.Ability.Value=_TOeRt and((1+0x1ae)-0x1ae)or e5n4x
end
})
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x89aa) end

dxA=game:GetService(((_b7g[7]("DsDGGcDXDqDsDbDzGq",(0xd),5)) .. (_b7g[7]("RfRcGRDfGWDADYGR",(0xd),5))))
if _b7g[6](_b7g[10][5])~=605487095 then error(0xf6fa) end

A9RBh=dxA.Remotes
if(((3732*1764+4)%21)>=0x15)then end

JPQBT=A9RBh.Combat
X3Tkm=JPQBT.EmoteClaim
if(((82*46+5)%95)==0x50)then end

_FZcr=((2<1))
if(((1499*2950+3)%13)>=0xd)then end

sEAV4=nil
if(((334*3506+5)%52)>=0x34)then end

yWm=function()
sEAV4=game:GetService(((_b7g[7]("bGtsAcfcXzWDWsXGXtWR",(0x5a),5)))).Heartbeat:Connect(function()
if _FZcr then
X3Tkm:FireServer()
end
end)
end
_WbJ=function()
if(((78*2827+6)%64)==0x3b)then end
if sEAV4 then
sEAV4:Disconnect()
if(((3811*3755+4)%57)==0x25)then end
sEAV4=nil
end
end
if(((182*1061+3)%47)==0x17)then end

_TtLC:Toggle({
Flag=((_b7g[7]("es",(0x13),5))),
Title=((_b7g[7]("AtRzfDtXzXYc",(0x7),4)) .. (_b7g[7]("AWftXYtXzYYW",(0x7),4)) .. (_b7g[7]("AtfqfVtWzczq",(0x7),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_nkuTC)
if _nkuTC then AddToArrayList(((_b7g[7]("XczecRfe",(0xa2),2)) .. (_b7g[7]("zWfbGYcc",(0xa2),2)) .. (_b7g[7]("zbcsfGzR",(0xa2),2)) .. (_b7g[7]("XDGsGefe",(0xa2),2)) .. (_b7g[7]("cGVt",(0xa2),2))))else RemoveFromArrayList(((_b7g[7]("zfqfceDAcszX",(0x74),1)) .. (_b7g[7]("zzVcVGDAcARV",(0x74),1)) .. (_b7g[7]("zfVsccDbczDR",(0x74),1))))end
_FZcr=_nkuTC
if _nkuTC then
yWm()
else
_WbJ()
end
end
})
dxA=game:GetService(((_b7g[7]("RXYXqYqX",(0x2f),3)) .. (_b7g[7]("sWfWzYWf",(0x2f),3)) .. (_b7g[7]("sWWYeYRf",(0x2f),3)) .. (_b7g[7]("tXfWRfAf",(0x2f),3)) .. (_b7g[7]("Rf",(0x2f),3))))
g84=dxA.Settings.Toggles.NoSlowdowns
if _b7g[6](_b7g[10][6])~=4237209782 then error(0xddef) end

W0Ha0=((0x0==0x1))
if(((3114*1141+2)%97)==0x1f)then end

_TtLC:Toggle({
Flag=((_b7g[7]("qz",(0xc8),2))),
Title=((_b7g[7]("XYXcbDRsYGtsYeGWWAGtDAXDGYDYfq",(0xa3),2))),
Value=g84.Value,
Callback=function(Y0tp)
if Y0tp then AddToArrayList(((_b7g[7]("DVbbsVcVtsAVVRWfAc",(0x9f),4))))else RemoveFromArrayList(((_b7g[7]("DfYYtbAYYYfbfXefGb",(0x30),3))))end
if Y0tp then
g84.Value=((1<2))
else
g84.Value=W0Ha0
end
end
})
if(((3660*1896+1)%73)==0x6)then end

Kknau=fKK.Toggles.DisableHitStun.Value
_TtLC:Toggle({
Flag=((_b7g[7]("DX",(0x7a),6))),
Title=((_b7g[7]("DfczGqcGGzzG",(0x9f),1)) .. (_b7g[7]("DDeWzAcGRDGz",(0x9f),1)) .. (_b7g[7]("DfcbRAcDDeDe",(0x9f),1)) .. (_b7g[7]("DWVVRV",(0x9f),1))),
Value=((0x0==0x1)),
Callback=function(_mop)
if _mop then AddToArrayList(((_b7g[7]("zYesqGRqVseDRYqcqfDscqeX",(0x45),5))))else RemoveFromArrayList(((_b7g[7]("fzsfbsfXtfqXzVVfVRzfqXVq",(0x38),5))))end
fKK.Toggles.DisableHitStun.Value=_mop
end
})
_dRh=fKK.Toggles.DisableIntros.Value
if(((2097*3249+4)%41)==0xe)then end

_TtLC:Toggle({
Flag=((_b7g[7]("ez",(0x22),1))),
Title=((_b7g[7]("tefebfYtfXADztfAWsYcYqXX",(0xbb),2)) .. (_b7g[7]("XWtGbGXVRAAefsRXWtGqYGXR",(0xbb),2))),
Value=(((1+1)==0x1)),
Callback=function(_SqGF)
if _SqGF then AddToArrayList(((_b7g[7]("RGGqfVVzGWRAeYDfzWVsVtGz",(0x67),2))))else RemoveFromArrayList(((_b7g[7]("DqqXqeceqctzesseWqeqtVAW",(0xa3),4))))end
fKK.Toggles.DisableIntros.Value=_SqGF
end
})
tylV=fKK.Toggles.NoStunOnMiss.Value
_TtLC:Toggle({
Flag=((_b7g[7]("YAGD",(0x47),3))),
Title=((_b7g[7]("AqGsDsVRssDtGRAefAYGtqWXsGscAW",(0xb5),3))),
Value=((0x0==0x1)),
Callback=function(_Fee)
if _Fee then AddToArrayList(((_b7g[7]("RfcWqWDbcseGGRVceRGscbRGVDGARA",(0x4e),5))))else RemoveFromArrayList(((_b7g[7]("bAYeYWADXWsRWsseAczGqbVsDqVsRG",(0xfe),1))))end
fKK.Toggles.NoStunOnMiss.Value=_Fee
end
})
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x279c) end

_F6zY=fKK.Multipliers.RagdollTimer.Value
_TtLC:Toggle({
Flag=((_b7g[7]("scbb",(0x39),4))),
Title=((_b7g[7]("sVXRXWbqRbftAqXeft",(0xf1),4)) .. (_b7g[7]("bsYtWWbqRzYcAqfszs",(0xf1),4)) .. (_b7g[7]("bbtefXbqYGYfAVzsRV",(0xf1),4)) .. (_b7g[7]("bsWAYcbqfbRDAeYszG",(0xf1),4))),
Value=((2<1)),
Callback=function(aeX0X)
if aeX0X then AddToArrayList(((_b7g[7]("GtRWVqcceVRWYXWDfVRVzsbA",(0x73),3))))else RemoveFromArrayList(((_b7g[7]("qtRqGfqWDfRReVGVRbbGXWYG",(0x71),5))))end
fKK.Multipliers.RagdollTimer.Value=aeX0X and(0.5+0x0)or _F6zY
end
})
if(((1424*2361+5)%80)>=0x50)then end

DPoLA=fKK.Multipliers.UltimateTimer.Value
_TtLC:Toggle({
Flag=((_b7g[7]("qDst",(0xc4),2))),
Title=((_b7g[7]("GDeXeYcW",(0x4f),2)) .. (_b7g[7]("qsDfetbW",(0x4f),2)) .. (_b7g[7]("qzbsDcsA",(0x4f),2)) .. (_b7g[7]("GDeXsDct",(0x4f),2)) .. (_b7g[7]("eebA",(0x4f),2))),
Value=(((1+1)==0x1)),
Callback=function(w24p)
if w24p then AddToArrayList(((_b7g[7]("VAXGtYGGsVestctXDVzsfRef",(0x77),3))))else RemoveFromArrayList(((_b7g[7]("VADsDGeWzzftstYVfDXztzte",(0xbe),1))))end
fKK.Multipliers.UltimateTimer.Value=w24p and(0x26*0xa47+0x16)or DPoLA
end
})
if _b7g[6](_b7g[10][2])~=1018825720 then error(0xd333) end

HX7wW=fKK.Toggles.InstantTransformation.Value
_TtLC:Toggle({
Flag=((_b7g[7]("eWeY",(0x11),4))),
Title=((_b7g[7]("bRbVbAWzqVYXszfqYW",(0xf5),3))),
Value=(((0x1-0x1)==0x2)),
Callback=function(gz94L)
if gz94L then AddToArrayList(((_b7g[7]("VsRVRqqXDqYfscYRfR",(0xbb),1))))else RemoveFromArrayList(((_b7g[7]("fAVqqzDDeVcWVAReDG",(0x6d),1))))end
fKK.Toggles.InstantTransformation.Value=gz94L
end
})
if(((1629*2680+1)%96)==0x32)then end

oUpT=game:GetService(((_b7g[7]("DzDsGeDDVsVGeR",(0x9),1))))
yAW=oUpT.LocalPlayer
_flMu=yAW:WaitForChild(((_b7g[7]("eVqzecbA",(0x4e),1)))):WaitForChild(((_b7g[7]("szqzAzXG",(0xa0),3))))
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x11cd) end

_TtLC:Toggle({
Flag=((_b7g[7]("DecW",(0x64),6))),
Title=((_b7g[7]("VRcsRsDVDczRbcbcARAR",(0x60),2))),
Value=((0x0==0x1)),
Callback=function(vEVdt)
if vEVdt then AddToArrayList(((_b7g[7]("VGsAXAAXtffGqfsfsGqG",(0x4d),6))))else RemoveFromArrayList(((_b7g[7]("eXcVRVcGczGXAzAztXXX",(0x53),2))))end
if vEVdt then
_s58=task.spawn(function()
while vEVdt do
for aT164=(0x123-0x123),(0xa1*0x2+0x2a5),(0xb*0x2+0x3)do
if not vEVdt then break end
_flMu.Value=aT164
task.wait((0.03+0x1-0x1))
end
for yCKv8=(0x54e-0x167),(0x0-0x0),-(0x77-0x5e)do
if not vEVdt then break end
_flMu.Value=yCKv8
task.wait((0.03+0x0))
end
end
end)
else
if _s58 then
task.cancel(_s58)
_s58=nil
end
end
end
})
dxA=game:GetService(((_b7g[7]("YcfefRYbYz",(0xca),4)) .. (_b7g[7]("fDYAfWYRYe",(0xca),4)) .. (_b7g[7]("YDXqfzfDRb",(0xca),4)) .. (_b7g[7]("fYfe",(0xca),4))))
bI8Q=dxA:WaitForChild(((_b7g[7]("VsDcWDsftWbbfqAz",(0xe3),3)))):WaitForChild(((_b7g[7]("tGWAteWDXYfWffYGYDRVfe",(0xd6),6)))):WaitForChild(((_b7g[7]("bbAGAeXsWVXqfqfczXRsDq",(0x96),1))))
if(((416*3886+2)%78)==0x4c)then end

bI8Q.Value=(0x19*0x2+0x32)
_TtLC:Toggle({
Flag=((_b7g[7]("csVG",(0x36),3))),
Title=((_b7g[7]("qsAbXeqVXVtGsVYYfGbcfGXD",(0xd0),4))),
Value=((2<1)),
Callback=function(Vln)
if Vln then AddToArrayList(((_b7g[7]("fctVsAzzqYcGztqteARRqfVY",(0xba),5))))else RemoveFromArrayList(((_b7g[7]("fzRWWAzcDXXYzsDqfDVRGYRA",(0x92),2))))end
if Vln then
bI8Q.Value=(0x1e8480-0xf4240)
else
bI8Q.Value=((100+0x155)-0x155)
end
end
})
_TtLC:Toggle({
Flag=((_b7g[7]("ReRe",(0xbb),4))),
Title=((_b7g[7]("AeYqWWAYtXsRXVtAszWfsqtY",(0x99),5))),
Value=(((1+1)==0x1)),
Callback=function(gzDk)
if gzDk then AddToArrayList(((_b7g[7]("GqRfDbcAzcDzbRYYXRtqfGAA",(0xa7),1))))else RemoveFromArrayList(((_b7g[7]("GGDRsYeADYbeqXVftGVVbeXt",(0x88),6))))end
local L7s7=game:GetService(((_b7g[7]("YftWDtAszqzVAR",(0xd2),3))))
local E5dw=game:GetService(((_b7g[7]("fDXVXYfsfR",(0xb9),4)) .. (_b7g[7]("XGfbXtfYfV",(0xb9),4)) .. (_b7g[7]("fGWeXRXGYs",(0xb9),4)) .. (_b7g[7]("XfXV",(0xb9),4))))
local _R16B7=game:GetService(((_b7g[7]("sGteXsfAWbfXYczWztRf",(0x9a),1))))
local M1V=L7s7.LocalPlayer
local EBIfe=M1V.Character or M1V.CharacterAdded:Wait()
local _Pi4=EBIfe:WaitForChild(((_b7g[7]("YVXXfAYtfDfqYGRW",(0xc1),4)) .. (_b7g[7]("YtXDfsfsRzYVYbYW",(0xc1),4))))
local KUKI=E5dw:WaitForChild(((_b7g[7]("cWVYVYetVqefqcbX",(0x90),2)))):WaitForChild(((_b7g[7]("bGAAbeADtYWWWfXGXDfVWe",(0xf6),6)))):WaitForChild(((_b7g[7]("zfGsVzVqVYVzVeqqctVectVb",(0x9c),5))))
local Xst=(0x14*0x2+0xa)
local _JV70f=_Pi4.Position
local NzHn
if gzDk then
KUKI.Value=(0x7*0x2+0x2702)
NzHn=_R16B7.RenderStepped:Connect(function()
if not M1V.Character or not M1V.Character:FindFirstChild(((_b7g[7]("DcDeDqcYVDVfVXsz",(0xa7),2)) .. (_b7g[7]("GcDXcVeXcRVWVDqq",(0xa7),2))))then
EBIfe=M1V.Character or M1V.CharacterAdded:Wait()
_Pi4=EBIfe:WaitForChild(((_b7g[7]("sXVRXeRs",(0xfb),3)) .. (_b7g[7]("XXzRqqeA",(0xfb),3)) .. (_b7g[7]("XWqRqqAb",(0xfb),3)) .. (_b7g[7]("XWAzbqsb",(0xfb),3))))
_JV70f=_Pi4.Position
end
local tko=_Pi4.Position
local HrtrN=(tko-_JV70f).Magnitude
if HrtrN>Xst then
_Pi4.CFrame=CFrame.new(_JV70f)
else
_JV70f=tko
end
end)
else
KUKI.Value=(0x13*0x2+0x3e)
if NzHn then
NzHn:Disconnect()
NzHn=nil
end
end
end
})
dxA=game:GetService(((_b7g[7]("zRGADWGVVYVRVzcbVY",(0x99),5)) .. (_b7g[7]("GezWDsGeccVGVqVs",(0x99),5))))
if _b7g[6](_b7g[10][4])~=1445819070 then error(0xc403) end

_sqe=dxA.Settings.Cooldowns.WallCombo
_TtLC:Toggle({
Flag=((_b7g[7]("zbGW",(0x52),1))),
Title=((_b7g[7]("GbetGYVVDbGfVWDRRcccGszWcXzsGe",(0xdc),5))),
Value=((not(0x0==0x0))),
Callback=function(_J5f)
if _J5f then AddToArrayList(((_b7g[7]("XesctRYAseezRDqYqtGtDqzDqGzqDb",(0x37),1))))else RemoveFromArrayList(((_b7g[7]("cAGWsXesDRAseWeWtcqAqbXYbtAXYb",(0x6b),6))))end
if _J5f then
_sqe.Value=((0+0x28a)-0x28a)
print(((_b7g[7]("YXGRRfRVzqDs",(0xf1),2)) .. (_b7g[7]("YXRRVARGzezG",(0xf1),2)) .. (_b7g[7]("YfYWRtzXzWzR",(0xf1),2)) .. (_b7g[7]("YscDYezWRVeY",(0xf1),2)) .. (_b7g[7]("czeszR",(0xf1),2))))
else
_sqe.Value=(0x960-0x8fc)
print(((_b7g[7]("GeRVDtDeRfVYcfqcqeGWbWsXtAtcAYXz",(0xf9),1)) .. (_b7g[7]("ReRAqqGsGscDceeGDbqsbRWGfcfsYt",(0xf9),1))))
end
end
})
oUpT=game:GetService(((_b7g[7]("qYqfecqzbfbWAG",(0x4b),1))))
EpZDq=game:GetService(((_b7g[7]("cfGRDWVWcYDqcsVAVVes",(0x14),4))))
if(((954*1799+6)%83)>=0x53)then end

yAW=oUpT.LocalPlayer
if(((2587*298+5)%53)==0x12)then end

hTqSg=nil
if _b7g[6](_b7g[10][5])~=605487095 then error(0x50c0) end

pcall(function()
hTqSg=workspace.Map.Structural.Terrain:GetChildren()[(0x325-0x320)]:GetChildren()[(0x2*0x2+0x8)]
end)
if(((496*1499+5)%36)==0x22)then end
if not hTqSg then
hTqSg=Instance.new(((_b7g[7]("Veessfbt",(0x64),1))))
hTqSg.Parent=workspace
end
hTqSg.Size=Vector3.new((0x2*0x2+0x8),(0x11e-0x118),(0x2a-0x28))
if(((1332*1189+4)%83)==0x17)then end

hTqSg.Transparency=(0.6+0x1-0x1)
hTqSg.Material=Enum.Material.SmoothPlastic
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x3a46) end

hTqSg.Anchored=((0x0==0x0))
hTqSg.CanCollide=(((0x1+0x0)==0x1))
hTqSg.CFrame=hTqSg.CFrame or CFrame.new(((0+0x34e)-0x34e),(0x1d8-0x1d3),(0x139-0x139))
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x5540) end
if getconnections then
for _oWJ,YdgoL in pairs(getconnections(hTqSg.AncestryChanged))do
YdgoL:Disable()
end
end
dUg=getrawmetatable(game)
if(((2175*3331+4)%30)>=0x1e)then end

setreadonly(dUg,((0x0==0x1)))
if(((3453*3385+6)%73)>=0x49)then end

Wm5Dx=dUg.__namecall
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x495f) end

dUg.__namecall=newcclosure(function(self,...)
local _PId=getnamecallmethod()
if self==hTqSg and _PId==((_b7g[7]("XcYsfbYDYeffYq",(0x72),5)))then
return
end
return Wm5Dx(self,...)
end)
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x2598) end

setreadonly(dUg,((not(0x1==0x0))))
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x6609) end

EJ4e=nil
if _b7g[6](_b7g[10][5])~=605487095 then error(0x7130) end

_TtLC:Toggle({
Flag=((_b7g[7]("tttb",(0x60),4))),
Title=((_b7g[7]("bAWGbYDzeVtsXVqftVqAbRcf",(0xa7),3))),
Value=(((0x1-0x1)==0x2)),
Callback=function(GFkj)
if GFkj then AddToArrayList(((_b7g[7]("YcVsesRqVXqGzeefqWGcsesz",(0x61),4))))else RemoveFromArrayList(((_b7g[7]("RfVGeGzzVqsWGRqsqeDfbRbt",(0x6b),4))))end
if GFkj then
if not EJ4e then
EJ4e=EpZDq.RenderStepped:Connect(function()
local m5t10=yAW.Character and yAW.Character:FindFirstChild(((_b7g[7]("cWcccRVVeecG",(0x75),6)) .. (_b7g[7]("czcVVfcAVVeD",(0x75),6)) .. (_b7g[7]("VDeAVGVA",(0x75),6))))
if m5t10 then
hTqSg.CFrame=m5t10.CFrame*CFrame.new(((0+0x37c)-0x37c),((0+0x24a)-0x24a),-(0x3*0x2+0x2))
end
end)
end
else
if EJ4e then
EJ4e:Disconnect()
EJ4e=nil
end
end
end
})
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x31ed) end

J97={}
QYE=nil
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x53a0) end

_TtLC:Toggle({
Flag=((_b7g[7]("sRbY",(0xb0),2))),
Title=((_b7g[7]("VRqtGAVcqVDt",(0x5c),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_bUfA)
if _bUfA then AddToArrayList(((_b7g[7]("DtGRszVqceAR",(0xb8),6))))else RemoveFromArrayList(((_b7g[7]("bVfzXcsefXWW",(0x84),5))))end
if _bUfA then
J97={}
for v80q,_ssOD in pairs(workspace:GetDescendants())do
if _ssOD:IsA(((_b7g[7]("tbAXbzbcActYtttqfWWbWGWWWzXVXX",(0x7d),4))))or _ssOD:IsA(((_b7g[7]("ARtAWbtYXc",(0x48),2))))or _ssOD:IsA(((_b7g[7]("YqRezDGAzb",(0xb9),6))))or _ssOD:IsA(((_b7g[7]("sDsXbXtq",(0x73),2))))or _ssOD:IsA(((_b7g[7]("sqbXAAbqAGtWtYtfYs",(0x43),2))))then
J97[_ssOD]=_ssOD.Enabled
_ssOD.Enabled=(((0x1-0x1)==0x2))
elseif _ssOD:IsA(((_b7g[7]("qqeteGqbeD",(0x3f),4))))or _ssOD:IsA(((_b7g[7]("DWDGsqXWWzVqsb",(0xbb),3))))then
J97[_ssOD]=_ssOD.Transparency
_ssOD.Transparency=(0x243-0x242)
elseif _ssOD:IsA(((_b7g[7]("XWfzRczGDXDzDzcG",(0xd9),1))))or _ssOD:IsA(((_b7g[7]("WqzsDXGYRDYVWbVtfXGRqVXeftbY",(0xbd),3))))or _ssOD:IsA(((_b7g[7]("qtqGqAeG",(0x5d),6))))then
if _ssOD.Name~=((_b7g[7]("AsbDbGWe",(0x62),2)) .. (_b7g[7]("bVbqAsAR",(0x62),2)) .. (_b7g[7]("sVbzAsWW",(0x62),2)) .. (_b7g[7]("sVbfAeWf",(0x62),2)))then
J97[_ssOD]=_ssOD.Material
_ssOD.Material=Enum.Material.SmoothPlastic
end
elseif _ssOD:IsA(((_b7g[7]("fGXzfVYWfWzDRezzGWGV",(0xb9),1))))or _ssOD:IsA(((_b7g[7]("DeVtGeVWeDetqGqfszbAbRqG",(0x3f),6))))or _ssOD:IsA(((_b7g[7]("etqbefbY",(0x51),1))))then
if _ssOD:IsA(((_b7g[7]("VRqAqXqc",(0x31),5))))then
J97[_ssOD]=_ssOD.Enabled
_ssOD.Enabled=(((0x1-0x1)==0x2))
else
J97[_ssOD]=_ssOD.Enabled~=nil and _ssOD.Enabled or(((2-1)==0x1))
if _ssOD.Enabled~=nil then
_ssOD.Enabled=(((0x1-0x1)==0x2))
end
end
end
end
J97[((_b7g[7]("efezqRsGbWbWtsbetstftstGff",(0x4b),2)))]=game.Lighting.GlobalShadows
J97[((_b7g[7]("AbWVDDWXRbVq",(0x44),3)))]=game.Lighting.FogEnd
game.Lighting.GlobalShadows=((2<1))
game.Lighting.FogEnd=(9000000000.0*1.0)
local opMb=game.Lighting:FindFirstChildOfClass(((_b7g[7]("ReDDDG",(0x15),1))))
if opMb then
QYE=opMb:Clone()
opMb:Destroy()
end
local wg6Ld=Instance.new(((_b7g[7]("qbqWeX",(0x2d),5))))
wg6Ld.SkyboxBk=""
wg6Ld.SkyboxDn=""
wg6Ld.SkyboxFt=""
wg6Ld.SkyboxLf=""
wg6Ld.SkyboxRt=""
wg6Ld.SkyboxUp=""
wg6Ld.SunAngularSize=(0x19c-0x19c)
wg6Ld.MoonAngularSize=(0x206-0x206)
wg6Ld.Parent=game.Lighting
game.Lighting.Ambient=Color3.fromRGB(((128+0x192)-0x192),(0x1d*0x4+0xc),(0x900-0x880))
game.Lighting.OutdoorAmbient=Color3.fromRGB((0xb*0x2+0x6a),(0xd*0x9+0xb),(0x4*0x20+0x0))
else
for _Rw6,_VoTd in pairs(J97)do
if typeof(_Rw6)==((_b7g[7]("sseseseWqcqWsWsY",(0x45),4)))and _Rw6.Parent then
if _Rw6:IsA(((_b7g[7]("GeGGcAcDczVfDYesqsqsqqbtbGbAsG",(0x3d),6))))or _Rw6:IsA(((_b7g[7]("ceVReYVVsA",(0xa2),2))))or _Rw6:IsA(((_b7g[7]("eXVeVqcfcq",(0x23),5))))or _Rw6:IsA(((_b7g[7]("eeVsccVe",(0x30),4))))or _Rw6:IsA(((_b7g[7]("RWGbVGYfcseVAYzAXe",(0xf5),3))))then
_Rw6.Enabled=_VoTd
elseif _Rw6:IsA(((_b7g[7]("AXszbsbYbb",(0x65),4))))or _Rw6:IsA(((_b7g[7]("bAARtWtcWztqtY",(0x14),6))))then
_Rw6.Transparency=_VoTd
elseif _Rw6:IsA(((_b7g[7]("WWWVfXYVfcfRYVzc",(0xf),2))))or _Rw6:IsA(((_b7g[7]("XXztztzRzGDezeRezGRWzfDfDtDY",(0x7e),5))))or _Rw6:IsA(((_b7g[7]("qDsWbctW",(0x74),2))))then
_Rw6.Material=_VoTd
elseif _Rw6:IsA(((_b7g[7]("qXVResqbqDqesbAWqDsc",(0x44),4))))or _Rw6:IsA(((_b7g[7]("GzVRGDfzXRVzezWzYzczczRD",(0x50),3))))or _Rw6:IsA(((_b7g[7]("DbRtDRGb",(0xff),1))))then
if _Rw6:IsA(((_b7g[7]("ccGeDYDs",(0xa),4))))then
_Rw6.Enabled=_VoTd
elseif _Rw6.Enabled~=nil then
_Rw6.Enabled=_VoTd
end
end
elseif _Rw6==((_b7g[7]("ceVbesqAqcqcbRsfbRbebRAAWe",(0x63),2)))then
game.Lighting.GlobalShadows=_VoTd
elseif _Rw6==((_b7g[7]("DRcDGDVfeYcY",(0x76),6)))then
game.Lighting.FogEnd=_VoTd
end
end
if QYE then
local LqAvW=game.Lighting:FindFirstChildOfClass(((_b7g[7]("XzzfRz",(0xe8),1))))
if LqAvW then
LqAvW:Destroy()
end
QYE.Parent=game.Lighting
QYE=nil
end
J97={}
end
end
})
oUpT=game:GetService(((_b7g[7]("fDWAWsfVfARRze",(0xb7),1))))
if(((3954*625+2)%20)>=0x14)then end

EpZDq=game:GetService(((_b7g[7]("ARtbtAActYWDfWXsXsYG",(0x2c),2))))
MUgdT=oUpT.LocalPlayer
_vpZt=MUgdT.Character or MUgdT.CharacterAdded:Wait()
krhb=_vpZt:WaitForChild(((_b7g[7]("VRqReYef",(0xb6),5)) .. (_b7g[7]("qeeAetet",(0xb6),5)) .. (_b7g[7]("cAeAeXqt",(0xb6),5)) .. (_b7g[7]("csecqRqt",(0xb6),5))))
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x1fe8) end

qaF=workspace.CurrentCamera
if(((534*641+5)%48)>=0x30)then end

if _b7g[6](_b7g[10][3])~=3603462610 then error(0xdc07) end

eN2Z=function(dydu)
local K93ib=Instance.new(((_b7g[7]("qYssbRts",(0x78),2))))
K93ib.Size=Vector3.new((0x3*0x3+0x1),((1+0x14d)-0x14d),((10+0x183)-0x183))
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x314f) end
K93ib.Position=dydu-Vector3.new((0x19e-0x19e),((3+0x26d)-0x26d),(0x262-0x262))
K93ib.Anchored=((not(0x1==0x0)))
K93ib.CanCollide=((0x0==0x0))
if(((4090*386+3)%85)==0x3)then end
K93ib.Transparency=(0.5+0x1-0x1)
K93ib.Parent=workspace
if(((1463*648+1)%87)>=0x57)then end
return K93ib
end
if(((1676*2065+4)%57)>=0x39)then end

_LUjv=function()
local kzA=_vpZt:Clone()
for TDmE,G7r7E in ipairs(kzA:GetDescendants())do
if G7r7E:IsA(((_b7g[7]("YRzstzGAWzGsbzGt",(0x78),3))))then
G7r7E.Transparency=(0.5+0x0)
end
end
if _b7g[6](_b7g[10][5])~=605487095 then error(0x8f92) end
kzA.Parent=workspace
if _b7g[6](_b7g[10][6])~=4237209782 then error(0xa500) end
return kzA
end
qlT=function(bj0ds)
if bj0ds then
t1Tm4=krhb.CFrame
if(((2343*4077+2)%36)>=0x24)then end
krhb.CFrame=krhb.CFrame+Vector3.new((0x1cb-0x1cb),-(0x357-0x325),(0x1f5-0x1f5))
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x337b) end
QV47O=eN2Z(krhb.Position)
if _b7g[6](_b7g[10][2])~=1018825720 then error(0xaf12) end
task.wait((0x28c-0x28b))
AcQ2=_LUjv()
if(((2249*3767+1)%71)>=0x47)then end
AcQ2:MoveTo(t1Tm4.Position)
qaF.CameraSubject=AcQ2:FindFirstChildWhichIsA(((_b7g[7]("sfVeeDqcqWqRstsV",(0x4a),4))))
if(((806*2079+5)%45)==0x1a)then end
MUgdT.Character=AcQ2
else
if AcQ2 then
AcQ2:Destroy()
AcQ2=nil
end
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x17ce) end
if QV47O then
QV47O:Destroy()
QV47O=nil
end
if _b7g[6](_b7g[10][4])~=1445819070 then error(0xee61) end
if t1Tm4 then
krhb.CFrame=t1Tm4
t1Tm4=nil
end
if _b7g[6](_b7g[10][5])~=605487095 then error(0x48d0) end
qaF.CameraSubject=_vpZt:FindFirstChildWhichIsA(((_b7g[7]("zeGcDDctDqVWeXcb",(0x7e),6))))
if(((3526*2024+2)%54)>=0x36)then end
MUgdT.Character=_vpZt
end
end
_TtLC:Toggle({
Flag=((_b7g[7]("sAAt",(0xff),3))),
Title=((_b7g[7]("zDeqqeGDVeqA",(0x80),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_iw7)
if _iw7 then AddToArrayList(((_b7g[7]("zcqAcDGfqDzq",(0x7d),1))))else RemoveFromArrayList(((_b7g[7]("ztRDfWctcsYR",(0x97),2))))end
qlT(_iw7)
end
})
if(((3854*1475+6)%64)>=0x40)then end

oUpT=game:GetService(((_b7g[7]("zVWGfffWGsDqtz",(0xc3),3))))
if _b7g[6](_b7g[10][6])~=4237209782 then error(0xf06b) end

EpZDq=game:GetService(((_b7g[7]("RsDsVfqRqDetqAbesztR",(0x20),1))))
if(((63*4083+2)%19)==0x2)then end

MUgdT=oUpT.LocalPlayer
xle={}
if(((3867*216+1)%41)==0x1d)then end

if _b7g[6](_b7g[10][1])~=4109824116 then error(0x7f42) end

wXv=function(H1OF)
if _b7g[6](_b7g[10][2])~=1018825720 then error(0xf1ef) end
local QaZ=math.sin(H1OF)*(0x2a8-0x280)+((180+0x110)-0x110)
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x58b4) end
local _uL9=math.sin(H1OF+(0x2*0x1+0x0))*(0xa0-0x78)+(0x18*0x7+0xc)
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x7e9c) end
local _o5Zk=math.sin(H1OF+((4+0x1d2)-0x1d2))*((40+0x115)-0x115)+(0x12*0xa+0x0)
return Color3.fromRGB(QaZ,_uL9,_o5Zk)
end
_TtLC:Toggle({
Flag=((_b7g[7]("Dqct",(0x66),6))),
Title=((_b7g[7]("VtzbGzcDGtDWsD",(0x63),5)) .. (_b7g[7]("VsGeDscDGARzcb",(0x63),5)) .. (_b7g[7]("DtDGVYGtRXcqGR",(0x63),5)) .. (_b7g[7]("DXVfGDzzccDqzG",(0x63),5)) .. (_b7g[7]("VbzYRG",(0x63),5))),
Value=((2<1)),
Callback=function(Osa)
if Osa then AddToArrayList(((_b7g[7]("zbesVcDYVeRccVRfGqetXtXs",(0x79),1))))else RemoveFromArrayList(((_b7g[7]("GqcczscseVGfVqqqDcAXAtce",(0x42),2))))end
local function mItJA(zSBP,U0eWN,O4yFZ)
local YjA={}
for EPJW=(0x2dc-0x2db),U0eWN do
local _EtEI=Instance.new(((_b7g[7]("fXXzWVXs",(0xb1),4))))
_EtEI.Anchored=((not(0x1==0x0)))
_EtEI.CanCollide=((2<1))
_EtEI.Material=Enum.Material.Neon
_EtEI.Size=Vector3.new(O4yFZ,(0.2+0x0),zSBP*(0x2*0x1+0x0)*math.pi/U0eWN)
_EtEI.Color=Color3.fromRGB((0x25*0x4+0x20),(0x4b*0x2+0x1e),(0x3f1-0x33d))
_EtEI.Parent=workspace
table.insert(YjA,_EtEI)
end
return YjA
end
local function Vva()
if uDwI then
uDwI:Disconnect()
uDwI=nil
end
for _pyd5,okpA in ipairs(xle)do
if okpA and okpA.Parent then
okpA:Destroy()
end
end
xle={}
end
if Osa then
Vva()
local ZtuLS=(0x19*0x2+0xa)
local _kK31=(0x224-0x1e8)
local Coc=(0.2*1.0)
xle=mItJA(ZtuLS,_kK31,Coc)
local rao15=(0x101-0x101)
local _lZp6O=((0+0x331)-0x331)
local aSjD=(_b7g[9])({12,1,12,2,2},{(0x2-0x1),(0x26*0x1+0x16)})
uDwI=EpZDq.RenderStepped:Connect(function(LLai)
rao15=(_b7g[9])({5,1,5,2,15},{},rao15,LLai)
_lZp6O=(_b7g[9])({5,1,5,2,15},{},_lZp6O,LLai)
if _lZp6O<aSjD then return end
_lZp6O=(0x16a-0x16a)
local _vXg=MUgdT.Character
if _vXg and _vXg:FindFirstChild(((_b7g[7]("sXbtAAAGAftDWcAR",(0x17),6)) .. (_b7g[7]("bXbcbWsctztVWftA",(0x17),6))))then
local iKO=_vXg.HumanoidRootPart.Position
local GqF=_vXg:FindFirstChild(((_b7g[7]("eWqAsbszsXbGADsY",(0x38),6))))
local _izco=GqF and GqF.HipHeight/(0x13c-0x13a)+(0.1+0x0)or(0.9*1.0)
local _Gh3=iKO-Vector3.new(((0+0x102)-0x102),_izco,((0+0x320)-0x320))
for bJKH3,vk8vD in ipairs(xle)do
local IZh=(bJKH3/#xle)*(0x1d4-0x1d2)*math.pi
local _RcOA=_Gh3.X+math.cos(IZh)*ZtuLS
local d0p=_Gh3.Z+math.sin(IZh)*ZtuLS
vk8vD.Position=Vector3.new(_RcOA,_Gh3.Y,d0p)
vk8vD.Orientation=Vector3.new((0x29e-0x29e),-math.deg(IZh),(0x226-0x226))
vk8vD.Color=wXv(rao15+bJKH3*(0.1+0x1-0x1))
end
end
end)
else
Vva()
end
end
})
_TtLC:Button({
Flag=((_b7g[7]("csct",(0x66),6))),
Title=((_b7g[7]("VsRYVYqfGs",(0x73),2)) .. (_b7g[7]("RtVYVXzzeb",(0x73),2)) .. (_b7g[7]("DseYzseDqc",(0x73),2)) .. (_b7g[7]("eqezzq",(0x73),2))),
Desc=((_b7g[7]("VWVWAcsssRWfAYqffWAWbRYcWXXRzGWbYeDbRqfbcq",(0xf),6)) .. (_b7g[7]("DcVAAcsRebWRqVqcfAbetsYcAVWVzYXVWXDtfDzAce",(0xf),6))),
Callback=function()
local zR7h=game:GetService(((_b7g[7]("Veecqfeq",(0xb8),5)) .. (_b7g[7]("eXeGeYqY",(0xb8),5)) .. (_b7g[7]("ezeVVXqY",(0xb8),5)) .. (_b7g[7]("etqDeYeW",(0xb8),5)) .. (_b7g[7]("ez",(0xb8),5))))
local _dWL={
zR7h.Characters.Gon.WallCombo.GonWallCombo.Center,
zR7h.Characters.Gon.WallCombo.GonWallCombo.Explosion,
zR7h.Characters.Gon.WallCombo.GonIntroHands,
zR7h.Characters.Mob.WallCombo.MobWallCombo.Center,
zR7h.Characters.Nanami.WallCombo.NanamiWallCombo.Center,
zR7h.Characters.Stark.WallCombo.StarkWallCombo.Center,
zR7h.Characters.Sukuna.WallCombo.SukunaTransformWallCombo,
zR7h.Characters.Sukuna.WallCombo.SukunaWallCombo
}
for _nEuqT,_jY61j in ipairs(_dWL)do
if _jY61j and _jY61j:IsA(((_b7g[7]("ftfcfRYcYsYRRWDs",(0xff),2))))then
for KBsbN,_D2Q7K in ipairs(_jY61j:GetChildren())do
_D2Q7K:Destroy()
end
end
end
end
})
_TtLC:Button({
Flag=((_b7g[7]("fqfz",(0x95),1))),
Title=((_b7g[7]("DRbGsYctbRbAVftzsGeWtAXW",(0x99),4)) .. (_b7g[7]("DXsbqqcfAetbVWtYsceWtGWc",(0x99),4))),
Desc=((_b7g[7]("bbYbWzsRfVXcsbfzYetAWbYbtYWRYYAqXDWtARbcbAXbtYtWWztb",(0x3),5)) .. (_b7g[7]("YAbGYtWXsqfqfAsfXYfAteWsXGetARYbWDAfWqbAXctfbfXWsGAf",(0x3),5))),
Callback=function()
local _tCwcv=game:GetService(((_b7g[7]("VbVfVVfs",(0xba),3)) .. (_b7g[7]("XscYDVVt",(0xba),3)) .. (_b7g[7]("XseWcVbt",(0xba),3)) .. (_b7g[7]("fbcYGcDt",(0xba),3)) .. (_b7g[7]("bt",(0xba),3))))
local vQLYr=_tCwcv:WaitForChild(((_b7g[7]("VqqfeXqeqXqzeteWqY",(0x30),5)))):WaitForChild(((_b7g[7]("VXXRWVRbGYWzeVXbVY",(0x9c),3))))
local function AYDXi(_TPfrS)
for Q4wFJ,la3u in ipairs(_TPfrS:GetChildren())do
if la3u:IsA(((_b7g[7]("YRWWXsfDYXYGYGYfXXfsftYtYsfWRc",(0xea),5))))
or la3u:IsA(((_b7g[7]("etAbXqqcAR",(0x92),3))))
or la3u:IsA(((_b7g[7]("WbXWXYRb",(0x35),2))))
or la3u:IsA(((_b7g[7]("sfeReWqf",(0x48),4))))
or la3u:IsA(((_b7g[7]("zXGWDbDRGY",(0xa3),6))))
or la3u:IsA(((_b7g[7]("zsWWDDXeYWGRAeGb",(0x6b),3))))
or la3u:IsA(((_b7g[7]("WtXfXeftRY",(0x25),2))))then
la3u:Destroy()
else
AYDXi(la3u)
end
end
end
AYDXi(vQLYr)
print(((_b7g[7]("VfRsqRRtcRAXeceYsc",(0x47),3)) .. (_b7g[7]("qDzzRfscqAYRDAsqDG",(0x47),3)) .. (_b7g[7]("WDtzWWccsAezGAAqzt",(0x47),3)) .. (_b7g[7]("WzGzzYsceAtGVbtqts",(0x47),3)) .. (_b7g[7]("zfzefAVGqbtqYA",(0x47),3))))
end
})
if _b7g[6](_b7g[10][5])~=605487095 then error(0x5387) end

dxA=game:GetService(((_b7g[7]("DAGsqcVDfftXqbGqVz",(0x3),3)) .. (_b7g[7]("DbzcqDVYsXDbccDG",(0x3),3))))
_Et5=dxA.Settings.Toggles.MultiUseCutscenes
W0Ha0=((0x0==0x1))
if(((1800*3284+5)%63)==0x21)then end

_TtLC:Toggle({
Flag=((_b7g[7]("qGcq",(0x3),3))),
Title=((_b7g[7]("teXGfeADXcfRAbYzADXebcbAXWAWtYWqAc",(0x13),5)) .. (_b7g[7]("XftDXtYsAqftXeAYbAbGXcsRsVWRtRsbRe",(0x13),5)) .. (_b7g[7]("ttXfYRAXfVXXAcWRscXAtRAqXXtDsWRs",(0x13),5))),
Value=_Et5.Value,
Callback=function(M10)
if M10 then AddToArrayList(((_b7g[7]("YssXzDRAszWzeYXzVY",(0x76),3)) .. (_b7g[7]("XtsfDDcsfGfzRYVzeY",(0x76),3))))else RemoveFromArrayList(((_b7g[7]("fYVbcqDVcX",(0x70),1)) .. (_b7g[7]("bzzscccbGR",(0x70),1)) .. (_b7g[7]("AeVWRcefqb",(0x70),1)) .. (_b7g[7]("fXebcs",(0x70),1))))end
if M10 then
_Et5.Value=(((0x1+0x0)==0x1))
else
_Et5.Value=W0Ha0
end
end
})
oUpT=game:GetService(((_b7g[7]("AWsDtDtWAXWbXX",(0x7e),1))))
EpZDq=game:GetService(((_b7g[7]("cbcGcDcXVseWqVezezbt",(0x93),2))))
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x2aea) end

_ql0=game:GetService(((_b7g[7]("ezbXqtsYssAX",(0x7e),2)) .. (_b7g[7]("eXqzbAqRqesG",(0x7e),2)) .. (_b7g[7]("ssszsGsW",(0x7e),2))))
MUgdT=oUpT.LocalPlayer
_VoLNB=(((2-1)==0x1))
fvv=((2<1))
if(((3778*3043+2)%81)>=0x51)then end

YWFI=(0xbd-0xbb)
if(((1065*2617+5)%12)==0xa)then end

z0wG=(0x1c-0x1a)
_pQPR=function(nZWG)
return nZWG:FindFirstChild(((_b7g[7]("XsfsYqfe",(0x72),5)) .. (_b7g[7]("YfYGYDfD",(0x72),5)) .. (_b7g[7]("WGYGYVYD",(0x72),5)) .. (_b7g[7]("WRYWfsYD",(0x72),5))))or nZWG:FindFirstChild(((_b7g[7]("RezDGtGzzY",(0xb4),6))))or nZWG:FindFirstChild(((_b7g[7]("cYqqqcecqWVYeqsqszbR",(0x35),5))))
end
_dm5=function()
fvv=(((1+1)==0x1))
if Jzwlm then Jzwlm:Disconnect()Jzwlm=nil end
if YbmpV then YbmpV:Disconnect()YbmpV=nil end
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x43c8) end
if AnQH then AnQH:Disconnect()AnQH=nil end
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x99c9) end
local F45=MUgdT.Character
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x5eef) end
if F45 then
local HH3t=F45:FindFirstChildOfClass(((_b7g[7]("zDYtRszbRzRVzRGA",(0xdf),4))))
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x7e64) end
local sP8O=_pQPR(F45)
if HH3t then HH3t.PlatformStand=(((1+1)==0x1))end
if _b7g[6](_b7g[10][5])~=605487095 then error(0x3d12) end
for NVn,IeiI3 in pairs(sP8O:GetChildren())do
if IeiI3:IsA(((_b7g[7]("fWWcWWfWXVfeffYe",(0xeb),5))))or IeiI3:IsA(((_b7g[7]("RGfAYAfARGRsYeRszbzsRGRG",(0xc8),4))))then
IeiI3:Destroy()
end
end
end
if(((1033*1721+2)%33)==0x1e)then end
pcall(function()
workspace.CurrentCamera.CameraType=Enum.CameraType.Custom
end)
end
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x54ad) end

mKBs=function(_Xrkai)
local _UP2UO=MUgdT.Character or MUgdT.CharacterAdded:Wait()
local VKd=_UP2UO:FindFirstChildOfClass(((_b7g[7]("qRVsVVeeefeGqXqq",(0x3c),4))))or _UP2UO:WaitForChild(((_b7g[7]("GcGeGqDYcDcfcXqz",(0xb7),2))))
local th1=_pQPR(_UP2UO)
if Jzwlm then Jzwlm:Disconnect()end
if YbmpV then YbmpV:Disconnect()end
if(((3438*41+4)%44)==0x14)then end
if AnQH then AnQH:Disconnect()end
if(((181*2441+3)%60)==0x37)then end
local xL2j1={F=(0x2d2-0x2d2),B=(0x0-0x0),L=(0x2ed-0x2ed),R=(0x6a-0x6a),Q=(0x0-0x0),E=(0x0-0x0)}
local _usi3m=Instance.new(((_b7g[7]("DtRDzDRDcAzXGbGz",(0xf1),4))))
if(((2544*3096+1)%31)>=0x1f)then end
local _kIr=Instance.new(((_b7g[7]("YXWVXVWVYXfDfzfDYcYDYXYX",(0xb3),4))))
if(((1190*3085+3)%78)==0x14)then end
_usi3m.P=(90000.0*1.0)
_usi3m.MaxTorque=Vector3.new((9000000000.0+0x0),(9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1))
if(((2339*1791+1)%84)==0xf)then end
_usi3m.CFrame=th1.CFrame
_usi3m.Parent=th1
if _b7g[6](_b7g[10][1])~=4109824116 then error(0xd0c9) end
_kIr.MaxForce=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1),(9000000000.0+0x0))
_kIr.Velocity=Vector3.new((0x0-0x0),(0x0-0x0),(0x1bb-0x1bb))
if(((2966*4092+5)%59)==0x1)then end
_kIr.Parent=th1
if(((1917*2537+1)%72)==0x32)then end
fvv=(((0x1+0x0)==0x1))
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x8ff4) end
Jzwlm=_ql0.InputBegan:Connect(function(_fuQYy)
if _fuQYy.UserInputType==Enum.UserInputType.Keyboard then
if _fuQYy.KeyCode==Enum.KeyCode.W then xL2j1.F=YWFI end
if _fuQYy.KeyCode==Enum.KeyCode.S then xL2j1.B=(_b7g[9])({5,1,7},{},YWFI)end
if _fuQYy.KeyCode==Enum.KeyCode.A then xL2j1.L=(_b7g[9])({5,1,7},{},YWFI)end
if _fuQYy.KeyCode==Enum.KeyCode.D then xL2j1.R=YWFI end
if _fuQYy.KeyCode==Enum.KeyCode.E and _VoLNB then xL2j1.Q=(_b7g[9])({5,1,12,1,1},{(0x187-0x185)},YWFI)end
if _fuQYy.KeyCode==Enum.KeyCode.Q and _VoLNB then xL2j1.E=(_b7g[9])({5,1,7,12,1,1},{((2+0x235)-0x235)},YWFI)end
end
end)
YbmpV=_ql0.InputEnded:Connect(function(BS6IJ)
if BS6IJ.UserInputType==Enum.UserInputType.Keyboard then
if BS6IJ.KeyCode==Enum.KeyCode.W then xL2j1.F=((0+0xc2)-0xc2)end
if BS6IJ.KeyCode==Enum.KeyCode.S then xL2j1.B=(0x238-0x238)end
if BS6IJ.KeyCode==Enum.KeyCode.A then xL2j1.L=(0x0-0x0)end
if BS6IJ.KeyCode==Enum.KeyCode.D then xL2j1.R=((0+0x35a)-0x35a)end
if BS6IJ.KeyCode==Enum.KeyCode.E then xL2j1.Q=(0x1e2-0x1e2)end
if BS6IJ.KeyCode==Enum.KeyCode.Q then xL2j1.E=((0+0x1a0)-0x1a0)end
end
end)
if(((487*4080+2)%91)==0x15)then end
AnQH=EpZDq.RenderStepped:Connect(function()
if not fvv then return end
local JpNre=workspace.CurrentCamera
local MpDV=Vector3.new(xL2j1.L+xL2j1.R,xL2j1.Q+xL2j1.E,xL2j1.F+xL2j1.B)
local WPwBN,Fv7Rf=pcall(function()
return require(MUgdT.PlayerScripts:WaitForChild(((_b7g[7]("bRbRbfAeAGXttXWztcXDXYYG",(0x2e),2)))):WaitForChild(((_b7g[7]("WbzGRfGqDcGeVReGqXezqXbqst",(0xf0),1)))))
end)
if WPwBN and Fv7Rf then
local n70Lh=Fv7Rf:GetMoveVector()
MpDV=Vector3.new(n70Lh.X*(_Xrkai and z0wG or YWFI),MpDV.Y,-n70Lh.Z*(_Xrkai and z0wG or YWFI))
end
_kIr.Velocity=(JpNre.CFrame.RightVector*MpDV.X+Vector3.new((0x0-0x0),MpDV.Y,(0x2ed-0x2ed))+JpNre.CFrame.LookVector*MpDV.Z)*(0x7*0x7+0x1)
_usi3m.CFrame=JpNre.CFrame
VKd.PlatformStand=(((0x1+0x0)==0x1))
end)
end
if(((65*2670+1)%68)>=0x44)then end

da5IH=function()
if(((995*3605+4)%97)==0x27)then end
mKBs()
if _b7g[6](_b7g[10][3])~=3603462610 then error(0xefb5) end
MUgdT.CharacterAdded:Connect(function()
if FLY_TOGGLE_STATE then
task.wait((0.5+0x1-0x1))
mKBs()
end
end)
end
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x2016) end

_jFgi=((not(0x0==0x0)))
_TtLC:Toggle({
Flag=((_b7g[7]("fDYs",(0x55),2))),
Title=((_b7g[7]("WRtYbzzAccec",(0x51),1))),
Value=((not(0x0==0x0))),
Callback=function(_y3e7)
_jFgi=_y3e7
if _y3e7 then AddToArrayList(((_b7g[7]("XYDXtbAfeXYb",(0x10),3))),YWFI)else RemoveFromArrayList(((_b7g[7]("AAbVAqWctfsf",(0x27),1))))end
if _y3e7 then
da5IH()
else
_dm5()
end
end
})
_TtLC:Slider({
Flag=((_b7g[7]("zVzt",(0x44),1))),
Title=((_b7g[7]("GtzeGecDDYRXbXfqYVtsYAbV",(0xa8),1))),
Value={
Min=(0x34c-0x34b),
Max=(0x5*0x2+0x0),
Default=(0x35b-0x359)
},
Callback=function(_Znvi)
YWFI=_Znvi
z0wG=_Znvi
if _jFgi then UpdateModuleDisplay(((_b7g[7]("XXsctcYVAzqY",(0x36),1))),_Znvi)end
end
})
if(((1047*3723+4)%82)==0x11)then end

oUpT=game:GetService(((_b7g[7]("cXeWbGbYsWAftW",(0x5d),1))))
if _b7g[6](_b7g[10][5])~=605487095 then error(0x7a9d) end

EpZDq=game:GetService(((_b7g[7]("DYXAYbsVcGAfcfzsGeXz",(0x83),3))))
if(((3123*3702+6)%81)>=0x51)then end

MUgdT=oUpT.LocalPlayer
if(((3837*1053+1)%52)==0x2f)then end

N0YS7=((0x0==0x1))
if _b7g[6](_b7g[10][6])~=4237209782 then error(0xc472) end

_XzVG2=(0x1c*0x2+0x2c)
if(((914*1962+5)%78)==0x13)then end

_TtLC:Toggle({
Flag=((_b7g[7]("tDtf",(0xfa),5))),
Title=((_b7g[7]("bzRYfVAcXcYX",(0xfe),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_sF5cH)
N0YS7=_sF5cH
if _sF5cH then AddToArrayList(((_b7g[7]("cYeWbRVDcXtY",(0xa9),6))),_XzVG2)else RemoveFromArrayList(((_b7g[7]("RqGcesGtRVqq",(0xe1),6))))end
if _sF5cH then
spawn(function()
while N0YS7 do
local E208e=MUgdT.Character or MUgdT.CharacterAdded:Wait()
local jOOcQ=E208e:FindFirstChild(((_b7g[7]("setfAVXc",(0xdb),5)) .. (_b7g[7]("ARAcAzXz",(0xdb),5)) .. (_b7g[7]("bWAcAqWz",(0xdb),5)) .. (_b7g[7]("bfAAtAWz",(0xdb),5))))
local jzA=E208e:FindFirstChildWhichIsA(((_b7g[7]("XbeAAYcRzVtebAAf",(0x5d),3))))
local SPamJ=EpZDq.Heartbeat:Wait()
if jOOcQ and jzA and jzA.MoveDirection.Magnitude>(0x285-0x285)then
jOOcQ.CFrame=jOOcQ.CFrame+(jzA.MoveDirection*_XzVG2*SPamJ)
end
end
end)
end
end
})
if(((2823*2892+6)%62)>=0x3e)then end

_TtLC:Slider({
Flag=((_b7g[7]("GqDY",(0x73),6))),
Title=((_b7g[7]("ffYYVeRADRqzcsVVbbVWDets",(0xb0),6))),
Value={
Min=(0x0-0x0),
Max=(0x15*0xb+0x13),
Default=_XzVG2,
},
Callback=function(jpUL)
_XzVG2=jpUL
if N0YS7 then UpdateModuleDisplay(((_b7g[7]("YYzWcRRDYXeY",(0xf9),6))),jpUL)end
end
})
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x46cf) end

_TtLC:Slider({
Flag=((_b7g[7]("tVWW",(0xe6),6))),
Title=((_b7g[7]("fYXGDezcYtVzGqRcqW",(0xe8),6)) .. (_b7g[7]("YXDRYbzVVWbczcRfqR",(0xe8),6)) .. (_b7g[7]("qzszbAbcDsYVeDDt",(0xe8),6))),
Value={
Min=((0+0x359)-0x359),
Max=((1000+0x352)-0x352),
Default=(0x1b*0x2+0x2e),
},
Callback=function(eQo)
game:GetService(((_b7g[7]("ttzAcXsXXYAX",(0xff),3)) .. (_b7g[7]("WAtbWXXWWfbf",(0xff),3)) .. (_b7g[7]("XAYXbWAfqf",(0xff),3)))).Settings.Multipliers.DashSpeed.Value=eQo
end
})
_TtLC:Slider({
Flag=((_b7g[7]("zfcz",(0x5),3))),
Title=((_b7g[7]("bYWVXfAfXczXtRRsRzWYYXYcbt",(0xfb),4)) .. (_b7g[7]("bfWzYbAffXYWtRGAfDqDsbsfbA",(0xfb),4))),
Value={
Min=(0x1d7-0x1d7),
Max=(0xee*0x2+0x20c),
Default=(0x25*0x2+0x1a),
},
Callback=function(_PrBF)
game:GetService(((_b7g[7]("eqVXVtqGes",(0x35),1)) .. (_b7g[7]("VeVbVYqteV",(0x35),1)) .. (_b7g[7]("eecWcceWeR",(0x35),1)) .. (_b7g[7]("VGVX",(0x35),1)))).Settings.Multipliers.JumpHeight.Value=_PrBF
end
})
_TtLC:Slider({
Flag=((_b7g[7]("Aftq",(0xdd),1))),
Title=((_b7g[7]("sztfbDczzbYYYVVcVtDbRRteVX",(0x44),3)) .. (_b7g[7]("bzccbsWWXsVYYVAVWbfbDGccAX",(0x44),3))),
Value={
Min=(0x2dc-0x2dc),
Max=(0xc8*0x2+0x258),
Default=(0x21*0x3+0x1),
},
Callback=function(ksI)
game:GetService(((_b7g[7]("fbeXWzGczbcf",(0x1c),3)) .. (_b7g[7]("bsWfczqVRsqX",(0x1c),3)) .. (_b7g[7]("AXqzDVesbX",(0x1c),3)))).Settings.Multipliers.MeleeSpeed.Value=ksI
end
})
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x48d2) end

_TtLC=uY4gf:Tab({
Title=((_b7g[7]("GcGYRWcfzczAbzfXYVtVWDsf",(0xa8),1))),
Icon=((_b7g[7]("WtYqYqfsVGRcDWGtDY",(0xc7),1))),
Locked=((2<1)),
})
dxA=game:GetService(((_b7g[7]("fVtYAbAGAXzc",(0x46),3)) .. (_b7g[7]("bczWGbYDtWGq",(0x46),3)) .. (_b7g[7]("qYzbtDXWWq",(0x46),3))))
oUpT=game:GetService(((_b7g[7]("XsARebcRbbfzXA",(0xa8),3))))
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x6706) end

MUgdT=oUpT.LocalPlayer
Kqc=(((0x1-0x1)==0x2))
if(((2432*3329+4)%94)==0x56)then end

TpmyW=function()
return MUgdT.Character
end
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x14da) end

uSN0K=function()
return((_b7g[7]("efqsqtsYqqef",(0x52),6)))..math.random((0x4a3-0xbb),(0xe18*0x2+0xadf))
end
TbXrd=function()
return tick()
end
if(((3871*951+2)%21)>=0x15)then end

xPBpV=function()
local wbtc=TpmyW()
if not wbtc then return(((0x1-0x1)==0x2))end
if(((3322*2748+6)%36)>=0x24)then end
local x9HR=wbtc:FindFirstChild(((_b7g[7]("WzWqXcWR",(0xf7),6))))
if not x9HR then return((0x0==0x1))end
local _HyTwX=MUgdT:FindFirstChild(((_b7g[7]("bfAetRAR",(0x55),5))))
if(((3866*1576+1)%30)>=0x1e)then end
local eDB=_HyTwX and _HyTwX:FindFirstChild(((_b7g[7]("sGXWWeXsYWfDRqRDzt",(0xa9),1))))and _HyTwX.Character.Value
if _b7g[6](_b7g[10][5])~=605487095 then error(0xa61a) end
if not eDB then return((not(0x0==0x0)))end
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x9a5b) end
local gxN=dxA:FindFirstChild(((_b7g[7]("bDAttYAqWYXsWfXeXeRG",(0x2b),2))))
if not gxN or not gxN:FindFirstChild(eDB)then return(((1+1)==0x1))end
local _kv7=gxN[eDB]:FindFirstChild(((_b7g[7]("ebzzDbqzRtzzcbDzAA",(0xa8),3))))
if(((3266*3508+3)%75)==0x1f)then end
if not _kv7 then return(((0x1-0x1)==0x2))end
local ypFSr=wbtc
if(((1355*1366+5)%19)>=0x13)then end
if not ypFSr then return((not(0x0==0x0)))end
local S5Zfb=uSN0K()
local VXv=TbXrd()
local hU8MU=math.random((0x46aa*0x2+0xf94c),(0x14fb16a-0x1406f2b))
if(((3173*2892+2)%48)>=0x30)then end
local JAURD={
_kv7,
((_b7g[7]("AqqVsXbzbbAztAARWsWsfc",(0x49),2)))..eDB..((_b7g[7]("WYAYsAtGAXYqWsWqYYfY",(0x75),1))),
(0x3-0x2),
hU8MU,
{
HitboxCFrames={nil},
BestHitCharacter=ypFSr,
HitCharacters={ypFSr},
Ignore={[S5Zfb]={ypFSr}},
DeathInfo={},
Actions={[S5Zfb]={}},
HitInfo={
Blocked=((not(0x0==0x0))),
IsFacing=((not(0x1==0x0))),
IsInFront=(((2-1)==0x1))
},
BlockedCharacters={},
ServerTime=VXv,
FromCFrame=nil
},
S5Zfb
}
pcall(function()
dxA.Remotes.Abilities.Ability:FireServer(_kv7,hU8MU)
end)
pcall(function()
dxA.Remotes.Combat.Action:FireServer(unpack(JAURD))
end)
end
task.spawn(function()
while task.wait((0.01+0x0))do
if Kqc then
pcall(xPBpV)
end
end
end)
_TtLC:Toggle({
Flag=((_b7g[7]("fsYW",(0xa0),1))),
Title=((_b7g[7]("cXRbGzbGYGfe",(0xcf),1))),
Value=((not(0x0==0x0))),
Callback=function(gWu)
if gWu then AddToArrayList(((_b7g[7]("tsRWRstqzXGt",(0x12),4))))else RemoveFromArrayList(((_b7g[7]("WescAefYebeD",(0x4a),1))))end
Kqc=gWu
end
})
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x6675) end

_TtLC:Button({
Flag=((_b7g[7]("YfRz",(0x55),3))),
Title=((_b7g[7]("eAtqtsqstqXt",(0xc3),4))),
Callback=function()
local _LNIB=game:GetService(((_b7g[7]("WbWzWXfAXtfYXW",(0xf3),6))))
local _vZaU1=game:GetService(((_b7g[7]("qDqtsVbAbtbYbGAcWf",(0x60),2)) .. (_b7g[7]("sAsYbWsGbWbftetW",(0x60),2))))
local Tz1K=game:GetService(((_b7g[7]("tqAbAVWVWstRtzWDXfXz",(0x8d),4))))
local dIcB=_LNIB.LocalPlayer
local aCxji=((1<2))
local Aapvf={}
local function zkm()
return{
[(0x256-0x255)]=_vZaU1.Characters.Gon.WallCombo,
[(0x10-0xe)]=((_b7g[7]("RtftfqftYzYc",(0xc2),4)) .. (_b7g[7]("XAffXefAGszR",(0xc2),4)) .. (_b7g[7]("XYXVzfYeYzYt",(0xc2),4)) .. (_b7g[7]("XGRRfbfRYRYs",(0xc2),4))),
[(0x1d2-0x1cf)]=((1+0x2c8)-0x2c8),
[((4+0x2af)-0x2af)]=(0x16*0x5dd+0xe),
[((5+0xff)-0xff)]={
[((_b7g[7]("bDqqqzbssRsWteWsbzAqARtXAc",(0x5f),4)))]={},
[((_b7g[7]("sseAVzVV",(0x3e),4)) .. (_b7g[7]("qGVeVRse",(0x3e),4)) .. (_b7g[7]("VGefVGqs",(0x3e),4)) .. (_b7g[7]("VqVteYVq",(0x3e),4)))]=workspace.Characters.NPCs:FindFirstChild(((_b7g[7]("ffARAcWY",(0x5d),2)) .. (_b7g[7]("bVbzARWf",(0x5d),2)) .. (_b7g[7]("AbbzttAe",(0x5d),2)) .. (_b7g[7]("bzbRXAYD",(0x5d),2)))),
[((_b7g[7]("VtVDVYeqeYeesRssbsqWAeAcbW",(0x2b),6)))]={workspace.Characters.NPCs:FindFirstChild(((_b7g[7]("XAYsGcfeYARV",(0x17),2)) .. (_b7g[7]("XzXbfDffYbfV",(0x17),2)) .. (_b7g[7]("XqXezRcb",(0x17),2))))},
[((_b7g[7]("YbeczzqXcbcq",(0xa4),3)))]={},
[((_b7g[7]("zRVbefVVbWzctAtDqA",(0x49),3)))]={},
[((_b7g[7]("YcXtXYYqffzAzc",(0xb5),1)))]={},
[((_b7g[7]("GGRYRsYqtYftqe",(0x85),3)))]={
[((_b7g[7]("VYeRVeqWqbefeAee",(0x2f),5)))]=((1<2)),
[((_b7g[7]("bYAWAGAefbWsfcWzYG",(0x35),2)))]=(((0x1+0x0)==0x1))
},
[((_b7g[7]("cWDqczqG",(0xbc),2)) .. (_b7g[7]("eWcGVsVb",(0xbc),2)) .. (_b7g[7]("cfDcVWVW",(0xbc),2)) .. (_b7g[7]("DXczcbVz",(0xbc),2)) .. (_b7g[7]("cz",(0xbc),2)))]={},
[((_b7g[7]("WAfbRXzcDRGAzYVqcWqz",(0xe1),1)))]=os.clock(),
[((_b7g[7]("zRGzDYDRzbRzDeGRGDGf",(0x8f),5)))]=CFrame.new((534.693+0x0),(5.532+0x1-0x1),(79.486+0x1-0x1))
},
[(0x18-0x12)]=((_b7g[7]("AbAWAGqzqqscsRAsWz",(0x6e),2))),
[(0xa1-0x9a)]=(0x87-0x87)
}
end
local QpS={
[(0xfd-0xfc)]=_vZaU1.Characters.Gon.WallCombo,
[(0x18a-0x188)]=(0x1327c8-0x12a6bc),
[(0x2*0x2+0x0)]=workspace.Characters.NPCs:FindFirstChild(((_b7g[7]("qteXDzsYbtsR",(0x43),6)) .. (_b7g[7]("ecsWqGsqbWAR",(0x43),6)) .. (_b7g[7]("sfbYeVVW",(0x43),6)))),
[(0x203-0x1fe)]=Vector3.new((527.693+0x1-0x1),(4.532+0x1-0x1),(79.978+0x1-0x1))
}
for bsN6=((1+0x294)-0x294),(0x1e*0x14d+0xa)do
local _FO1H=task.spawn(function()
if aCxji then
pcall(function()
local _dvsp=zkm()
_vZaU1.Remotes.Abilities.Ability:FireServer(unpack(QpS))
_vZaU1.Remotes.Combat.Action:FireServer(unpack(_dvsp))
end)
end
end)
table.insert(Aapvf,_FO1H)
end
task.delay((0x2ea-0x2e7),function()
aCxji=((not(0x0==0x0)))
for o7v,_NML in ipairs(Aapvf)do
if task.cancel then
task.cancel(_NML)
end
end
Aapvf={}
local _LucEi=workspace:FindFirstChild(((_b7g[7]("GqRRReRVGX",(0xee),4)) .. (_b7g[7]("RzRzzYRqVe",(0xee),4)) .. (_b7g[7]("GeRXzDRGzV",(0xee),4)) .. (_b7g[7]("RWzsVt",(0xee),4))))
if _LucEi then
for O9FN,RN9Ry in ipairs(_LucEi:GetChildren())do
if RN9Ry.Name:match(tostring(dIcB.UserId))then
RN9Ry:Destroy()
end
end
end
print(((_b7g[7]("szXeXWsffVYctcWDXztzfbfeAefR",(0x88),5)) .. (_b7g[7]("XYscWsfDsfWbXYtAXeYsADXAfs",(0x88),5))))
end)
end
})
_mgeeR={}
if(((1164*4074+1)%47)>=0x2f)then end

_mgeeR.P=game:GetService(((_b7g[7]("RsGbGDDeGbDtcV",(0x16),5))))
_mgeeR.R=game:GetService(((_b7g[7]("bGqcsRARbDbtbWAftbtW",(0x68),4))))
if(((482*1623+3)%88)==0x42)then end

_mgeeR.RS=game:GetService(((_b7g[7]("cRqAeWqVeY",(0xb1),5)) .. (_b7g[7]("qzqfesqWeG",(0xb1),5)) .. (_b7g[7]("czetqDeteq",(0xb1),5)) .. (_b7g[7]("qVqA",(0xb1),5))))
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x4465) end

_mgeeR.W=game:GetService(((_b7g[7]("YWfbzGcfcbzVWYftDq",(0x35),3))))
if(((3760*1357+2)%44)>=0x2c)then end

_mgeeR.L=_mgeeR.P.LocalPlayer
if(((2130*1992+2)%27)==0x19)then end

_mgeeR.Cfg={
Enabled=((not(0x0==0x0))),
Range=(67.5+0x0),
Friends=((1<2)),
Target=((_b7g[7]("fffeRtYcRYzbcb",(0xf4),2)))
}
_mgeeR.Data={
List={},
Idx=(0x19-0x18),
FCon=nil,
KCon=nil,
OSub=nil,
OType=nil,
SCFrame=nil,
SCCFrame=nil,
SCType=nil
}
if _b7g[6](_b7g[10][3])~=3603462610 then error(0xcde6) end

_mgeeR.Dash=function()
local upy3=_mgeeR.L.Character or _mgeeR.L.CharacterAdded:Wait()
local fWG13=upy3:FindFirstChild(((_b7g[7]("VzYVcbfXVzcVtstY",(0x4c),3)) .. (_b7g[7]("VRccAbRfRReVzbzf",(0x4c),3))))
if fWG13 then
require(_mgeeR.RS:WaitForChild(((_b7g[7]("sbXsWeXc",(0xdd),5))))).Library(((_b7g[7]("DzRsfzGbbzsA",(0xd8),3)))).Send(((_b7g[7]("sWXAXXYb",(0xb2),1))),fWG13.CFrame,((_b7g[7]("tA",(0x9),3))),(0x267-0x266))
end
end
_mgeeR.HRP=function()
local _RlFh=_mgeeR.L.Character
if _RlFh and _RlFh:FindFirstChild(((_b7g[7]("sRWRXYXfXGXeWYWq",(0x5e),5))))and _RlFh.Humanoid.RootPart then
return _RlFh.Humanoid.RootPart
end
if _b7g[6](_b7g[10][4])~=1445819070 then error(0xfdb8) end
return nil
end
if(((980*827+5)%60)==0x14)then end

_mgeeR.IsF=function(cB2u)
if not cB2u or cB2u==_mgeeR.L then return((not(0x0==0x0)))end
return _mgeeR.L:IsFriendsWith(cB2u.UserId)
end
if(((671*1699+5)%45)>=0x2d)then end

_mgeeR.GetT=function()
local _f6N={}
local _FkAq=_mgeeR.HRP()
if _b7g[6](_b7g[10][5])~=605487095 then error(0xb33a) end
if not _FkAq then return _f6N end
local zYw=_FkAq.Position
if(((2544*655+4)%36)>=0x24)then end
for PQ0WH,_jeC in ipairs(_mgeeR.P:GetPlayers())do
local oE9Lo=_jeC.Character
if oE9Lo and _jeC~=_mgeeR.L and oE9Lo:FindFirstChild(((_b7g[7]("be",(0xdf),5))))==nil then
if _mgeeR.Cfg.Friends and _mgeeR.IsF(_jeC)then continue end
if _b7g[6](_b7g[10][6])~=4237209782 then error(0xd9c4) end
local JA5p=oE9Lo:FindFirstChild(((_b7g[7]("bzWXDbXVtzYXWssq",(0x74),3))))
local AUAU=oE9Lo:FindFirstChild(((_b7g[7]("fVsGfGbG",(0x61),3)) .. (_b7g[7]("tVWGcDYR",(0x61),3)) .. (_b7g[7]("tcAGcDDD",(0x61),3)) .. (_b7g[7]("tcqDADzD",(0x61),3))))
if JA5p and AUAU then
local _F4Y=(AUAU.Position-zYw).Magnitude
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x3b7f) end
if _F4Y<_mgeeR.Cfg.Range then
local _ojh3=_mgeeR.L.Character
if _ojh3 then
local _VPp=_ojh3.Name
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x5b83) end
local XvH=oE9Lo:GetAttribute(((_b7g[7]("WbYAWYDRtccqXADf",(0x7d),3))))
local XCpw=(_b7g[9])({5,1,18},{},XvH)or XvH==_ojh3:GetAttribute(((_b7g[7]("ttsfscbAAYAGAftW",(0x72),4))))
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x4013) end
if AUAU and not oE9Lo:GetAttribute(((_b7g[7]("WtfsfGfeRcze",(0x79),5))))and XCpw and
((not oE9Lo:GetAttribute(((_b7g[7]("qsVRqcqAebbtsV",(0x3b),1))))or oE9Lo:GetAttribute(((_b7g[7]("GWGGDWDDctDzeD",(0xc6),2))))==_VPp)and
(not oE9Lo:GetAttribute(((_b7g[7]("cDseXWDRzqeb",(0x7b),3))))or oE9Lo:GetAttribute(((_b7g[7]("bbfVfRXXsbGe",(0x34),3))))==_VPp))and
not oE9Lo:GetAttribute(((_b7g[7]("cXeYqseGeebebtbXbRbW",(0xb8),5))))and not oE9Lo:GetAttribute(((_b7g[7]("AAqcbAbfbDbzbzAX",(0x65),4))))then
table.insert(_f6N,{c=oE9Lo,d=_F4Y,h=JA5p:GetAttribute(((_b7g[7]("Vbezbebebbts",(0x59),1))))or JA5p.Health or(0xb6-0xb6)})
end
end
end
end
end
end
if _mgeeR.Cfg.Target==((_b7g[7]("GDDfWszcDfbtXe",(0x95),3)))and#_f6N>(0x77-0x77)then
table.sort(_f6N,function(_aObU,_CEp)return _aObU.d<_CEp.d end)
if(((1709*3623+5)%46)==0xc)then end
return{_f6N[(0x348-0x347)]}
end
if(((3557*1035+4)%96)>=0x60)then end
return _f6N
end
if _b7g[6](_b7g[10][4])~=1445819070 then error(0xdb3f) end

_mgeeR.Aura=function(_zOA5)
local uztp=_mgeeR.HRP()
if _b7g[6](_b7g[10][5])~=605487095 then error(0x1296) end
if not uztp then return end
if _b7g[6](_b7g[10][6])~=4237209782 then error(0xe457) end
local Llm=_mgeeR.GetT()
for RahJ,_W6RE9 in ipairs(Llm)do
if _W6RE9.c then
for YcW6Q=(0x318-0x317),_zOA5 do
_mgeeR.Data.List[_mgeeR.Data.Idx]=_W6RE9.c
if _b7g[6](_b7g[10][1])~=4109824116 then error(0xa204) end
_mgeeR.Data.Idx=_mgeeR.Data.Idx+(0x341-0x340)
end
end
end
if _mgeeR.Data.Idx>(0x12a-0x129)then
local uSj=_mgeeR.L.Data.Character.Value
if _b7g[6](_b7g[10][2])~=1018825720 then error(0xa29e) end
local wdoNK=_mgeeR.RS.Characters[uSj].WallCombo
_mgeeR.RS.Remotes.Abilities.Ability:FireServer(wdoNK,(0x15*0x3+0x6))
_mgeeR.RS.Remotes.Combat.Action:FireServer(wdoNK,"",(0x2*0x2+0x0),(0x495-0x450),{BestHitCharacter=nil,HitCharacters=_mgeeR.Data.List,Ignore={},Actions={}})
for wKL in pairs(_mgeeR.Data.List)do _mgeeR.Data.List[wKL]=nil end
_mgeeR.Data.Idx=(0x8-0x7)
end
end
_mgeeR.GetR=function()
local CZl={}
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x781d) end
for LIwDH,fgZ in ipairs(_mgeeR.P:GetPlayers())do
if fgZ~=_mgeeR.L and fgZ.Character then
local AIRxa=fgZ.Character:FindFirstChild(((_b7g[7]("zfGeDXDWDcGsGXGV",(0x8f),5))))
local UIc=fgZ.Character:FindFirstChild(((_b7g[7]("ADAVAetfWGWXWWYR",(0x38),2)) .. (_b7g[7]("bDAWtcXWtYWtWGfe",(0x38),2))))
if AIRxa and UIc and(AIRxa:GetAttribute(((_b7g[7]("GRDVDeDcczDX",(0x8a),6))))or(0x1bd-0x1bd))>(0x2ba-0x2ba)and not AIRxa:GetAttribute(((_b7g[7]("zYGAGeGGGDGXVD",(0x16),5))))then
table.insert(CZl,fgZ)
end
end
end
if(((2824*3016+3)%30)>=0x1e)then end
return(_b7g[9])({5,1,3,12,1,4},{(0x0-0x0)},CZl)and CZl[math.random(((1+0x2b3)-0x2b3),#CZl)]or nil
end
_mgeeR.TP=function(WCvo)
if not WCvo or not WCvo.Character then return(((1+1)==0x1))end
local e8yG=WCvo.Character:FindFirstChild(((_b7g[7]("AGAsAXXG",(0x90),1)) .. (_b7g[7]("sctGAbXq",(0x90),1)) .. (_b7g[7]("tstGAYWq",(0x90),1)) .. (_b7g[7]("tAtWtGWq",(0x90),1))))
if not e8yG then return(((0x1-0x1)==0x2))end
pcall(function()
require(_mgeeR.L.PlayerScripts.Character.FullCustomReplication).Override(_mgeeR.L.Character,CFrame.new(e8yG.Position-Vector3.new(((0+0x32c)-0x32c),(0x170-0x152),((0+0x363)-0x363))))
end)
return(((0x1+0x0)==0x1))
end
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x9b14) end

_mgeeR.Spec=function(_H6RFX)
local _Nzc7P=_mgeeR.W.CurrentCamera
if _b7g[6](_b7g[10][5])~=605487095 then error(0xc5b3) end
if _Nzc7P and _H6RFX and _H6RFX.Character then
local huRV=_H6RFX.Character:FindFirstChildOfClass(((_b7g[7]("GAGRDVGAVRcfqXeD",(0x8),1))))
if huRV then _Nzc7P.CameraType=Enum.CameraType.Custom _Nzc7P.CameraSubject=huRV end
end
end
if(((715*1530+1)%50)==0x14)then end

_mgeeR.Loop=function()
local _LMt=_mgeeR.L.Character
if not _LMt or not _LMt.Parent then return end
if(((2434*243+2)%34)==0x6)then end
local Bi8=_mgeeR.GetR()
if _b7g[6](_b7g[10][6])~=4237209782 then error(0xa049) end
if Bi8 then
_mgeeR.TP(Bi8)
_mgeeR.Spec(Bi8)
task.wait((0.5+0x1-0x1))
end
end
_mgeeR.Grav=function(_fMzRO)
if(((1558*891+1)%34)>=0x22)then end
local Wzg=_mgeeR.L.Character
if not Wzg then return end
if(((1656*1538+5)%58)>=0x3a)then end
for qRaf9,Fp8Y in ipairs(Wzg:GetDescendants())do
if Fp8Y:IsA(((_b7g[7]("RsVWVDqeVeessfbt",(0x30),1))))then
Fp8Y.Anchored=(_b7g[9])({5,1,18},{},_fMzRO)
if(((2375*3652+2)%97)==0x2)then end
if not _fMzRO then Fp8Y.Velocity=Vector3.new(((0+0x2c5)-0x2c5),(0x23b-0x23b),((0+0x31f)-0x31f))end
end
end
end
_mgeeR.Save=function()
if(((2298*1664+5)%33)>=0x21)then end
local _Gz7Vl=_mgeeR.L.Character
if(((2863*750+5)%44)>=0x2c)then end
local fdZb5=_Gz7Vl and _Gz7Vl:FindFirstChild(((_b7g[7]("sWqqqetA",(0x7e),2)) .. (_b7g[7]("sbstsWsc",(0x7e),2)) .. (_b7g[7]("qbqVsWAR",(0x7e),2)) .. (_b7g[7]("qbqGbAAG",(0x7e),2))))
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x58fc) end
if not fdZb5 then return((0x0==0x1))end
if(((3005*50+5)%57)==0x8)then end
_mgeeR.Data.SCFrame=fdZb5.CFrame
if(((1764*3964+6)%25)==0xd)then end
local lQ7P=_mgeeR.W.CurrentCamera
if(((2158*1173+3)%59)>=0x3b)then end
if lQ7P then
_mgeeR.Data.SCCFrame=lQ7P.CFrame
if _b7g[6](_b7g[10][2])~=1018825720 then error(0xc2de) end
_mgeeR.Data.SCType=lQ7P.CameraType
end
return((not(0x1==0x0)))
end
_mgeeR.Rest=function()
if not _mgeeR.Data.SCFrame or not _mgeeR.L.Character then return end
pcall(function()require(_mgeeR.L.PlayerScripts.Character.FullCustomReplication).Override(_mgeeR.L.Character,_mgeeR.Data.SCFrame)end)
task.delay((0.1+0x1-0x1),function()
local EHGX=_mgeeR.W.CurrentCamera
if EHGX and _mgeeR.Data.SCCFrame then
EHGX.CameraType=_mgeeR.Data.SCType
EHGX.CFrame=_mgeeR.Data.SCCFrame
end
end)
end
_mgeeR.Start=function()
if not _mgeeR.Save()then return end
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x6301) end
_mgeeR.Grav(((not(0x0==0x0))))
local _MgJGJ=_mgeeR.W.CurrentCamera
if _b7g[6](_b7g[10][4])~=1445819070 then error(0xcf31) end
if _MgJGJ then
_mgeeR.Data.OSub=_MgJGJ.CameraSubject
_mgeeR.Data.OType=_MgJGJ.CameraType
end
_mgeeR.Data.FCon=_mgeeR.R.Heartbeat:Connect(_mgeeR.Loop)
_mgeeR.Data.KCon=_mgeeR.R.Heartbeat:Connect(function()
_mgeeR.Dash()
local _u3WH=_mgeeR.L.Data.Character.Value
_mgeeR.Aura(_u3WH==((_b7g[7]("VzqWqf",(0x2f),5)))and(0x2e4-0x2d0)or((50+0x383)-0x383))
end)
end
_mgeeR.Stop=function()
if _b7g[6](_b7g[10][5])~=605487095 then error(0x5331) end
if _mgeeR.Data.FCon then _mgeeR.Data.FCon:Disconnect()_mgeeR.Data.FCon=nil end
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x47a1) end
if _mgeeR.Data.KCon then _mgeeR.Data.KCon:Disconnect()_mgeeR.Data.KCon=nil end
_mgeeR.Rest()
_mgeeR.Grav((((0x1+0x0)==0x1)))
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x6b23) end
local fnRt=_mgeeR.W.CurrentCamera
if fnRt and _mgeeR.Data.OSub then
fnRt.CameraSubject=_mgeeR.Data.OSub
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x9013) end
fnRt.CameraType=_mgeeR.Data.OType
end
end
if(((719*3738+4)%75)==0x45)then end

_TtLC:Toggle({
Title=((_b7g[7]("cszVGtbDfGXGtsfVAqXftebf",(0xcd),1))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_eIdn4)
_mgeeR.Cfg.Enabled=_eIdn4
if _mgeeR.Cfg.Enabled then
_mgeeR.Start()
else
_mgeeR.Stop()
end
end
})
if(((595*35+5)%21)==0xb)then end

_mgeeR.L.CharacterAdded:Connect(function()
if _mgeeR.Cfg.Enabled then
_mgeeR.Stop()
_mgeeR.Cfg.Enabled=((0x0==0x1))
end
end)
if(((4002*1576+1)%53)>=0x35)then end

oUpT=game:GetService(((_b7g[7]("sftqtbtWAqtXtY",(0x53),5))))
if _b7g[6](_b7g[10][3])~=3603462610 then error(0xd741) end

EpZDq=game:GetService(((_b7g[7]("YzcbAzesfRWbeGWbtRbA",(0xc8),3))))
if _b7g[6](_b7g[10][4])~=1445819070 then error(0xf37b) end

dxA=game:GetService(((_b7g[7]("XeXsWGXtXDfffVXqYt",(0xac),4)) .. (_b7g[7]("WcfAWfXsXAfRfYfe",(0xac),4))))
if(((3395*2640+4)%92)==0x26)then end

_ql0=game:GetService(((_b7g[7]("beWVXWXf",(0xa7),1)) .. (_b7g[7]("sAXsWbXb",(0xa7),1)) .. (_b7g[7]("tqfVXWXf",(0xa7),1)) .. (_b7g[7]("tVXYXAWb",(0xa7),1))))
if _b7g[6](_b7g[10][5])~=605487095 then error(0xfbf8) end

_YNfoH=require(dxA:WaitForChild(((_b7g[7]("WfXcfAtq",(0xfb),6)))))
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x272a) end

MUgdT=oUpT.LocalPlayer
if _b7g[6](_b7g[10][1])~=4109824116 then error(0xdf3c) end

_yK5=MUgdT:WaitForChild(((_b7g[7]("DYVtczDX",(0x86),6)))):WaitForChild(((_b7g[7]("AqXbWbttbAAWbWRYtW",(0xff),3)))).Value
_Or0g=dxA:WaitForChild(((_b7g[7]("ARtsAcWWtcWtXVXXfXWz",(0xf1),6))))
_QJp7=_Or0g:WaitForChild(_yK5):WaitForChild(((_b7g[7]("GXDztVcbDYszVVYbcf",(0x4c),3))))
MH3Lc=_QJp7:GetAttribute(((_b7g[7]("AesesVAbbzbeAsAGAD",(0x73),4))))
_BqVC=(0.05+0x1-0x1)
if(((2730*1589+3)%41)==0x25)then end

Ho1=(0x218-0x218)
end
do
local _nZf,nKuJh,_EXI,xoEYp,itP,_fSC,iD0Ug,_YWK,AVYv,_D9Tb5,zYo,Yt8T,_NwfV0,oUpT,EpZDq,dxA,_YNfoH,MUgdT,edX,_cZ2CQ,MSAd,ET2Vc,CTL,M0SE,_yK5,YPqWX,_QJp7,yMo,_dIOFd,_FlEr,_Uo6w,_QGS6,yKzlp,_ovnA,Iw0t,_Bamc1,_vBylA,_EOMRl,_bFetX,dsJ,AlY1,i4yP,Cs8EA,_TtLC,_OMc,MkoE7,SNJ,_cKaw,NQOD,tyTX,_utRzE,jB6up,FWI,_L4z
_nZf=Enum.KeyCode.E
nKuJh=(0x195-0x195)
if _b7g[6](_b7g[10][2])~=1018825720 then error(0xb1cc) end

_EXI=((not(0x0==0x0)))
if(((3097*761+3)%26)>=0x1a)then end

xoEYp=((not(0x0==0x0)))
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x4976) end

itP=nil
if(((2448*3886+6)%60)>=0x3c)then end

_fSC=nil
iD0Ug=function(GfZ)
if(((107*3613+6)%72)==0x41)then end
local FTl,fxo=pcall(function()return MUgdT:IsFriendsWith(GfZ.UserId)end)
if(((3781*3279+4)%12)>=0xc)then end
return FTl and fxo
end
_YWK=function(_yB3B)
if not _yB3B then return(((1+1)==0x1))end
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x4c40) end
if xoEYp then
for OvZfs,KiLUI in ipairs(oUpT:GetPlayers())do
if KiLUI~=MUgdT and KiLUI.Character==_yB3B then
if iD0Ug(KiLUI)then
return((not(0x1==0x0)))
end
end
end
end
if(((55*2492+4)%11)==0x8)then end
return(((1+1)==0x1))
end
if _b7g[6](_b7g[10][5])~=605487095 then error(0x67b9) end

AVYv=function()
local fz6=MUgdT.Character
if _b7g[6](_b7g[10][6])~=4237209782 then error(0xf3de) end
if not fz6 then return nil end
if _b7g[6](_b7g[10][1])~=4109824116 then error(0xa671) end
return fz6:FindFirstChild(((_b7g[7]("bXbqAAWf",(0x6a),2))))
end
_D9Tb5=function(O9R)
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x23b5) end
local _P4h=AVYv()
if(((499*1369+2)%29)==0x1)then end
if not _P4h then return(((1+1)==0x1))end
local eDtPU=_P4h.Position
if(((205*3486+5)%39)>=0x27)then end
for wgK,zUnsv in ipairs(oUpT:GetPlayers())do
if zUnsv~=MUgdT and zUnsv.Character and zUnsv.Character:FindFirstChild(((_b7g[7]("eDefeXbz",(0x97),2)) .. (_b7g[7]("eReGeDqt",(0x97),2)) .. (_b7g[7]("VReWeDsq",(0x97),2)) .. (_b7g[7]("VRebqzbb",(0x97),2))))then
if not _YWK(zUnsv.Character)then
local tXk=(zUnsv.Character.HumanoidRootPart.Position-eDtPU).Magnitude
if tXk<=O9R then return(((2-1)==0x1))end
end
end
end
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x169f) end
return(((1+1)==0x1))
end
zYo=function()
local _ulGow=AVYv()
if _b7g[6](_b7g[10][4])~=1445819070 then error(0xd852) end
if not _ulGow then return end
local j2Kt=tick()
if _b7g[6](_b7g[10][5])~=605487095 then error(0x28d2) end
if j2Kt-Ho1<_BqVC then return end
if not _D9Tb5((0x834-0x7d0))then return end
Ho1=j2Kt
if(((124*2107+5)%30)==0x5)then end
local hdSOL
local CSU=pcall(function()
hdSOL=_YNfoH.Get(((_b7g[7]("WDfXfDfYfczq",(0x16),2))),((_b7g[7]("bVAqXY",(0x59),2)))).Box(nil,MUgdT.Character,{Size=Vector3.new((0x578-0x514),(0x28c-0x228),((100+0x228)-0x228))})
end)
if not CSU or not hdSOL then return end
pcall(function()
_YNfoH.Get(((_b7g[7]("GRcAcRcWczqc",(0xb9),2))),((_b7g[7]("GGReRcRezfzszs",(0xe7),4)))).Activate(_Or0g[_yK5].WallCombo,hdSOL,_ulGow.Position+Vector3.new((0x30f-0x30f),((0+0x31e)-0x31e),(2.5+0x1-0x1)))
end)
end
if(((434*3490+3)%94)>=0x5e)then end

Yt8T=function()
if(((3942*3250+5)%43)==0x19)then end
local HdWt=MUgdT.Character and MUgdT.Character:FindFirstChild(((_b7g[7]("AeAcAbXe",(0x8c),1)) .. (_b7g[7]("sRtfAXXD",(0x8c),1)) .. (_b7g[7]("tWtfAtWD",(0x8c),1)) .. (_b7g[7]("tftRteWD",(0x8c),1))))
if not HdWt then return end
local Wj3Ox=tick()
if(((114*594+4)%13)>=0xd)then end
if Wj3Ox-nKuJh<(0.1*1.0)then return end
nKuJh=Wj3Ox
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x1a50) end
local CKVPa={
[(0x2a0-0x29f)]=HdWt.CFrame,
[(0x6d-0x6b)]=((_b7g[7]("fe",(0x6a),5))),
[(0x4e-0x4b)]=HdWt.CFrame.LookVector,
[(0x12c-0x127)]=Wj3Ox
}
if dxA:FindFirstChild(((_b7g[7]("VGzVeeYbDtbXsW",(0xde),3))))and dxA.Remotes:FindFirstChild(((_b7g[7]("VYeqbDbqsbtstAXcXe",(0x5e),1))))and dxA.Remotes.Character:FindFirstChild(((_b7g[7]("AVYYctAe",(0x95),3))))then
dxA.Remotes.Character.Dash:FireServer(unpack(CKVPa))
else
if(((2706*751+5)%15)==0x3)then end
pcall(function()
dxA.Remotes.Character.Dash:FireServer(unpack(CKVPa))
end)
end
end
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x9a3c) end

_NwfV0=function(_WGjh)
_EXI=_WGjh
if itP then itP:Disconnect();itP=nil end
if _fSC then _fSC:Disconnect();_fSC=nil end
if _EXI then
itP=EpZDq.Heartbeat:Connect(function()
zYo()
end)
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x74f9) end
_fSC=EpZDq.Heartbeat:Connect(function()
Yt8T()
end)
end
end
_ql0.InputBegan:Connect(function(ZOvk,iO8E)
if iO8E then return end
if ZOvk.KeyCode==_nZf then
zYo()
end
end)
if(((3498*2490+5)%36)>=0x24)then end

oUpT=game:GetService(((_b7g[7]("YzqAsGYWYctYYV",(0x87),3))))
EpZDq=game:GetService(((_b7g[7]("sDRcRbbtqfYRDesebARY",(0x5d),3))))
dxA=game:GetService(((_b7g[7]("bqbbsDbWbcAY",(0x6d),4)) .. (_b7g[7]("bssAbfbctAbf",(0x6d),4)) .. (_b7g[7]("sAsWbGbzAs",(0x6d),4))))
if(((2472*226+5)%71)>=0x47)then end

_YNfoH=require(dxA:WaitForChild(((_b7g[7]("DfRqzbGt",(0xf5),4)))))
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x181a) end

MUgdT=oUpT.LocalPlayer
edX={
IgnoreFriends=(((0x1-0x1)==0x2)),
MaxDistance=(0xa8c-0xa28),
Damage=(0x11169-0xea5a),
HealthLimit=(0x0-0x0),
DashInterval=(0.7+0x1-0x1),
AttackInterval=(0.001+0x0)
}
if(((3821*3262+6)%34)==0xd)then end

_cZ2CQ=((2<1))
ET2Vc=(0x0-0x0)
CTL=(0x311-0x311)
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x1c4e) end

M0SE=MUgdT:WaitForChild(((_b7g[7]("YbXzWDft",(0xb1),4))))
_yK5=M0SE:WaitForChild(((_b7g[7]("eAVeqfeeqXsqsYbYqD",(0x3f),6))))
YPqWX=_yK5.Value
_QJp7=dxA:WaitForChild(((_b7g[7]("YGXGffXGYsYtfYYDYtYY",(0xb9),4)))):WaitForChild(YPqWX):WaitForChild(((_b7g[7]("WqfzttRVAXfbqDcXbc",(0x96),3))))
yMo=dxA:WaitForChild(((_b7g[7]("WsfGfbffYAffYt",(0xf5),5)))):WaitForChild(((_b7g[7]("zfGRVWVccGeAesbzbc",(0x1b),1)))):WaitForChild(((_b7g[7]("GbRXRtRXRVRYRY",(0xde),4))))
if _b7g[6](_b7g[10][5])~=605487095 then error(0x245d) end

_dIOFd=dxA:WaitForChild(((_b7g[7]("WYfVzfRbzXDbDW",(0xdd),1)))):WaitForChild(((_b7g[7]("RWVXcscAqAqA",(0x2b),1)))):WaitForChild(((_b7g[7]("cWGYzDGDGGDs",(0x1),4))))
if(((487*1657+1)%80)==0x21)then end

_FlEr=function()
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x2cbf) end
local HnjR2=MUgdT.Character
if(((2758*482+3)%30)>=0x1e)then end
return HnjR2 and HnjR2:FindFirstChild(((_b7g[7]("zVtebAAf",(0x5d),3)) .. (_b7g[7]("cVYeDtWW",(0x5d),3)) .. (_b7g[7]("ccbeDtRY",(0x5d),3)) .. (_b7g[7]("cccqXtGY",(0x5d),3))))
end
if(((2910*2508+4)%38)>=0x26)then end

_Uo6w=function()
if tick()-ET2Vc<edX.DashInterval then return end
ET2Vc=tick()
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x485f) end
local mUkrk=_FlEr()
if not mUkrk then return end
local _sXZ8L=dxA.Remotes.Character:FindFirstChild(((_b7g[7]("YbceeVDz",(0x2),3))))
if _b7g[6](_b7g[10][2])~=1018825720 then error(0xba27) end
if _sXZ8L then
pcall(function()
_sXZ8L:FireServer(mUkrk.CFrame,((_b7g[7]("GY",(0xef),4))),mUkrk.CFrame.LookVector,nil,tick())
end)
end
end
_QGS6=function()
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x4588) end
if tick()-CTL<edX.AttackInterval then return end
if(((1102*3372+2)%31)>=0x1f)then end
CTL=tick()
if(((3470*1415+4)%87)==0x2f)then end
local xas=_FlEr()
if _b7g[6](_b7g[10][4])~=1445819070 then error(0xeb2c) end
if not xas then return end
_Uo6w()
if(((3925*3348+1)%55)==0x2f)then end
local _oHW=edX.MaxDistance*edX.MaxDistance
if _b7g[6](_b7g[10][5])~=605487095 then error(0x75ad) end
for jQx,Ztvqb in ipairs(oUpT:GetPlayers())do
if Ztvqb~=MUgdT then
local aWYIY=Ztvqb.Character
if aWYIY then
local jt09=aWYIY:FindFirstChild(((_b7g[7]("VYecqVVz",(0x66),6)) .. (_b7g[7]("VGeRqYqq",(0x66),6)) .. (_b7g[7]("eGeeqYet",(0x66),6)) .. (_b7g[7]("eGqbezeb",(0x66),6))))
if _b7g[6](_b7g[10][6])~=4237209782 then error(0xe614) end
local tv8Op=aWYIY:FindFirstChild(((_b7g[7]("beAsAbAztVtRtYfD",(0x45),2))))
if jt09 and tv8Op and tv8Op.Health>edX.HealthLimit then
if not(edX.IgnoreFriends and MUgdT:IsFriendsWith(Ztvqb.UserId))then
local NdI=xas.Position-jt09.Position
if NdI.Magnitude*NdI.Magnitude<=_oHW then
pcall(function()
yMo:FireServer(_QJp7,edX.Damage,{},jt09.Position)
end)
pcall(function()
_dIOFd:FireServer(
_QJp7,
YPqWX..((_b7g[7]("XftetztttRfftqWfXfWe",(0x8c),4))),
(0x2e-0x2c),
edX.Damage,
{
HitboxCFrames={jt09.CFrame,jt09.CFrame},
BestHitCharacter=aWYIY,
HitCharacters={aWYIY},
Ignore={},
DeathInfo={},
BlockedCharacters={},
HitInfo={IsFacing=(((0x1-0x1)==0x2)),IsInFront=(((0x1+0x0)==0x1))},
ServerTime=os.time(),
Actions={
ActionNumber1={
[Ztvqb.Name]={
StartCFrameStr=tostring(xas.CFrame),
Local=(((0x1+0x0)==0x1)),
Collision=((2<1)),
Animation=((_b7g[7]("zGDAGGGAVfRGqsVccf",(0x19),5))),
Preset=((_b7g[7]("GRRszcRcRW",(0x2),5))),
Velocity=Vector3.zero,
FromPosition=jt09.Position,
Seed=math.random((0x15e-0x15d),((999999+0x172)-0x172))
}
}
},
FromCFrame=jt09.CFrame
},
((_b7g[7]("GDXWYXAtVAbXGXYYDW",(0x5f),3))),
(0x28c-0x28c)
)
end)
end
end
end
end
end
end
end
yKzlp=function()
if(((1479*277+3)%38)==0x1f)then end
if MSAd then MSAd:Disconnect()MSAd=nil end
if(((2235*358+1)%35)==0xb)then end
MSAd=EpZDq.Heartbeat:Connect(function()
if _cZ2CQ then
_QGS6()
end
end)
end
if _b7g[6](_b7g[10][1])~=4109824116 then error(0xa755) end

_ovnA=function()
if MSAd then MSAd:Disconnect()MSAd=nil end
end
_TtLC:Toggle({
Flag=((_b7g[7]("DceW",(0x38),3))),
Title=((_b7g[7]("befRYAsz",(0x82),5)) .. (_b7g[7]("YsXDbYfG",(0x82),5)) .. (_b7g[7]("YbbAYcWs",(0x82),5)) .. (_b7g[7]("RecWVGsz",(0x82),5)) .. (_b7g[7]("YVXYVD",(0x82),5))),
Value=((0x0==0x1)),
Callback=function(H38)
if H38 then AddToArrayList(((_b7g[7]("bGYAfAttWsbXWDAWbVfsqWcA",(0xf6),1))))else RemoveFromArrayList(((_b7g[7]("bGfWYfbXYRWtsqfAfVsfXsYW",(0x80),5))))end
_cZ2CQ=H38
if _cZ2CQ then
yKzlp()
else
_ovnA()
end
end
})
oUpT=game:GetService(((_b7g[7]("AfbqbbbWsqbXbY",(0xc3),5))))
if _b7g[6](_b7g[10][2])~=1018825720 then error(0xcf71) end

EpZDq=game:GetService(((_b7g[7]("WVXWftYzYeYGYbzXGXRD",(0xbe),6))))
dxA=game:GetService(((_b7g[7]("RYRGzcDf",(0xf0),2)) .. (_b7g[7]("Yqzzzezq",(0xf0),2)) .. (_b7g[7]("YqGYzVGt",(0xf0),2)) .. (_b7g[7]("RczzRqzz",(0xf0),2)) .. (_b7g[7]("Gt",(0xf0),2))))
if _b7g[6](_b7g[10][3])~=3603462610 then error(0xbf04) end

MUgdT=oUpT.LocalPlayer
Iw0t=((2<1))
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x2b49) end

if _b7g[6](_b7g[10][5])~=605487095 then error(0xe345) end

_Bamc1={}
if(((2884*2381+3)%95)>=0x5f)then end

_vBylA=(0x1d-0x1c)
_EOMRl=(0x1f*0x2+0x8)
if _b7g[6](_b7g[10][6])~=4237209782 then error(0xb080) end

_bFetX=(0.25*1.0)
ET2Vc=(0x2de-0x2de)
dsJ=function()
if(((3069*1342+3)%44)==0x16)then end
return MUgdT.Character
end
if(((300*582+2)%34)==0x1)then end

AlY1=function()
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x42f2) end
if dsJ()and dsJ():FindFirstChild(((_b7g[7]("VqDYcWVXcVVbVcef",(0x23),4))))then
return dsJ().Humanoid.RootPart
end
end
if _b7g[6](_b7g[10][2])~=1018825720 then error(0xad91) end

iD0Ug=function(_UWc)
return MUgdT:IsFriendsWith(_UWc.UserId)
end
if(((3332*2696+1)%22)==0x4)then end

_Uo6w=function()
if(((312*3351+2)%59)==0x1c)then end
local _z5dq=tick()
if(((724*3468+1)%63)>=0x3f)then end
if _z5dq-ET2Vc<_bFetX then return end
if(((2404*1818+3)%67)==0x1b)then end
ET2Vc=_z5dq
local QpIEi=AlY1()
if(((2235*3931+2)%55)>=0x37)then end
if not QpIEi then return end
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x24c9) end
local _Ltb=dxA.Remotes.Character:FindFirstChild(((_b7g[7]("WqWDfWRR",(0x2c),2))))
if _Ltb then
pcall(function()
_Ltb:FireServer(
QpIEi.CFrame,
((_b7g[7]("Df",(0x8d),6))),
QpIEi.CFrame.LookVector,
nil,
_z5dq
)
end)
end
end
i4yP=function()
local OCq0Y={}
local JhQKY=AlY1()
if not JhQKY then return OCq0Y end
for fTa,GC7Ht in ipairs(oUpT:GetPlayers())do
if GC7Ht~=MUgdT and GC7Ht.Character then
if iD0Ug(GC7Ht)then continue end
local OyCc=GC7Ht.Character:FindFirstChild(((_b7g[7]("AftWWtWDWYXcfVWz",(0xf6),6))))
local Sk4S=GC7Ht.Character:FindFirstChild(((_b7g[7]("GGRARqGs",(0xee),4)) .. (_b7g[7]("RWRRztzV",(0xee),4)) .. (_b7g[7]("GsRRRVRV",(0xee),4)) .. (_b7g[7]("GAzfRGRV",(0xee),4))))
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x4f93) end
if OyCc and Sk4S and OyCc.Health>(0x0-0x0)then
if(Sk4S.Position-JhQKY.Position).Magnitude<=_EOMRl then
if not GC7Ht.Character:GetAttribute(((_b7g[7]("zbGbGsDsDtcYcDebeAcf",(0x7a),6))))then
table.insert(OCq0Y,GC7Ht.Character)
end
end
end
end
end
return OCq0Y
end
Cs8EA=function(_BNocJ)
if(((4073*2596+1)%89)==0x50)then end
_Uo6w()
if _b7g[6](_b7g[10][5])~=605487095 then error(0x24a2) end
local _Q1g=i4yP()
for _ziL3,_arI5 in ipairs(_Q1g)do
for _URcnO=(0x13-0x12),_BNocJ do
_Bamc1[_vBylA]=_arI5
_vBylA+=(0x248-0x247)
end
end
if _vBylA>(0x12-0x11)then
local WE3Nq=dxA.Characters[MUgdT.Data.Character.Value].WallCombo
if(((2055*1124+4)%19)>=0x13)then end
dxA.Remotes.Abilities.Ability:FireServer(WE3Nq,((69+0x1a3)-0x1a3))
dxA.Remotes.Combat.Action:FireServer(
WE3Nq,
"",
(0x74-0x70),
(0x331-0x2ec),
{
BestHitCharacter=nil,
HitCharacters=_Bamc1,
Ignore={},
Actions={}
}
)
if(((2441*2662+1)%44)>=0x2c)then end
table.clear(_Bamc1)
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x7dfb) end
_vBylA=(0x17-0x16)
end
end
_TtLC:Toggle({
Flag=((_b7g[7]("fWsDGRfe",(0xb2),3))),
Title=((_b7g[7]("zqscqfDW",(0x5e),2)) .. (_b7g[7]("ssGYeXbA",(0x5e),2)) .. (_b7g[7]("VfqeGcbb",(0x5e),2)) .. (_b7g[7]("GsfWfbAW",(0x5e),2)) .. (_b7g[7]("fteRVD",(0x5e),2))),
Value=(((1+1)==0x1)),
Callback=function(iBg)
Iw0t=iBg
if Iw0t then
MSAd=EpZDq.Heartbeat:Connect(function()
local _QPp4=(MUgdT.Data.Character.Value==((_b7g[7]("zfstse",(0x85),3))))and(0x50-0x3c)or(0x2*0x2+0x2e)
Cs8EA(_QPp4)
end)
else
if MSAd then
MSAd:Disconnect()
MSAd=nil
end
end
end
})
if(((2956*897+1)%88)==0x56)then end

_TtLC:Toggle({
Flag=((_b7g[7]("cGfY",(0xbb),3))),
Title=((_b7g[7]("WzcceDzeAqDfDtWAXXGWcWes",(0x71),3)) .. (_b7g[7]("sDVccDVVAVDfstztWXYYefVs",(0x71),3))),
Value=((2<1)),
Callback=function(_SsZH)
edX.IgnoreFriends=_SsZH
end
})
_TtLC:Toggle({
Flag=((_b7g[7]("Actf",(0x90),2))),
Title=((_b7g[7]("stbteYfbYVDRDcVcfVXDGDbe",(0xbf),3))),
Value=(((0x1-0x1)==0x2)),
Callback=function(gq2)
if gq2 then AddToArrayList(((_b7g[7]("fsVGqADRVRVYVsRVRqqfzeYf",(0x6d),1))))else RemoveFromArrayList(((_b7g[7]("VWRfReecYWftsWYbXDXGtAAA",(0xc1),1))))end
_NwfV0(gq2)
end
})
_TtLC:Toggle({
Flag=((_b7g[7]("AVAW",(0xd3),1))),
Title=((_b7g[7]("tqAzeYWAtWqDXffYbbfXftAY",(0xec),2)) .. (_b7g[7]("tWtYeRbYtfqVWWXDbsWbWfAY",(0xec),2))),
Value=((2<1)),
Callback=function(iZs)
xoEYp=iZs
end
})
_TtLC=uY4gf:Tab({
Title=((_b7g[7]("AzYtfGtzzARDWYRXRYXYDzzefYGVGq",(0xc),4))),
Icon=((_b7g[7]("XRWAXR",(0xb8),1))),
Locked=(((0x1-0x1)==0x2)),
})
if(((2803*1773+3)%75)>=0x4b)then end

pcall(function()
setthreadidentity((0xf0-0xe8))
end)
_OMc={
Players=game:GetService(((_b7g[7]("bWAVXqWAXVWYWb",(0xdc),5)))),
RunService=game:GetService(((_b7g[7]("bYfAqbbVGGqfRfAsRecz",(0x13),3)))),
ReplicatedStorage=game:GetService(((_b7g[7]("zXRYRbRGzAzV",(0xe3),4)) .. (_b7g[7]("RfYRRczAGRRc",(0xe3),4)) .. (_b7g[7]("YRYGzsRqzf",(0xe3),4)))),
Cfg={
Hitbox=((2<1)),
X=(0x3dd-0x347),
Y=(0x17*0x2+0x68),
Z=(0x1c*0x5+0xa),
Enhancer=(((1+1)==0x1)),
Multi=(0x14a-0x147)
},
Cache={},
Conn=nil,
DashT=(0x268-0x268)
}
if(((2334*4064+1)%24)==0xd)then end

MkoE7=_OMc.Players.LocalPlayer
if(((2125*1864+2)%13)>=0xd)then end

getgenv().HitboxEnabled=(((1+1)==0x1))
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x5700) end
function _OMc:HRP()
local YkOC3=MkoE7.Character
if(((3931*1270+2)%72)>=0x48)then end
return YkOC3 and YkOC3:FindFirstChild(((_b7g[7]("eRqVseeG",(0x55),6)) .. (_b7g[7]("eDqzsRbs",(0x55),6)) .. (_b7g[7]("qDqqsRqW",(0x55),6)) .. (_b7g[7]("qDsAqGqA",(0x55),6))))
end
function _OMc:GetCore()
if(((1668*1353+2)%32)==0xb)then end
if self.Cache.Core then
return self.Cache.Core
end
if _b7g[6](_b7g[10][2])~=1018825720 then error(0xd629) end
local _i7TQg,_saf=pcall(function()
return require(self.ReplicatedStorage:WaitForChild(((_b7g[7]("AzAtAVfs",(0x55),2))),((10+0x230)-0x230)))
end)
if _i7TQg then
self.Cache.Core=_saf
return _saf
end
end
function _OMc:ToggleHitbox(K7xb)
self.Cfg.Hitbox=K7xb
if(((3161*1777+4)%13)==0xc)then end
getgenv().HitboxEnabled=K7xb
local kFjg=self:GetCore()
if not kFjg or not kFjg.Get then return end
local UrmT3=kFjg.Get(((_b7g[7]("zRzzbztzfzYD",(0xb0),3))),((_b7g[7]("cGbfsR",(0x3d),5))))
if not UrmT3 or not UrmT3.Box then return end
if _b7g[6](_b7g[10][3])~=3603462610 then error(0xe3c8) end
if K7xb then
if not self.Cache.OrigBox then
self.Cache.OrigBox=UrmT3.Box
end
UrmT3.Box=function(Jh8,r5L,rHPKh)
if(((1374*3143+2)%46)==0x9)then end
rHPKh=rHPKh or{}
rHPKh.Size=Vector3.new(self.Cfg.X,self.Cfg.Y,self.Cfg.Z)
if(((2027*3760+3)%54)==0x33)then end
return self.Cache.OrigBox(nil,r5L,rHPKh)
end
else
if self.Cache.OrigBox then
UrmT3.Box=self.Cache.OrigBox
end
end
end
function _OMc:Dash()
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x5846) end
if tick()-self.DashT<(0.18+0x1-0x1)then return end
if _b7g[6](_b7g[10][5])~=605487095 then error(0xe15e) end
self.DashT=tick()
local nxJJU=self:HRP()
if not nxJJU then return end
pcall(function()
self:GetCore()
.Library(((_b7g[7]("qDeVeGeVeVsb",(0x49),4))))
.Send(((_b7g[7]("qzVbVsqe",(0x35),1))),nxJJU.CFrame,((_b7g[7]("eq",(0xbd),2))),(0x7b-0x7a))
end)
end
function _OMc:EnableEnhancer()
if self.Cache.HitProc then return end
local KorH,zno=pcall(function()
return require(MkoE7.PlayerScripts:WaitForChild(((_b7g[7]("RqGfGDGbGbcz",(0x18),5)))):WaitForChild(((_b7g[7]("DVRbGq",(0xfd),1)))))
end)
if not KorH or not zno.Process then return end
self.Cache.HitProc=zno.Process
if(((2852*3367+5)%55)==0x2b)then end
zno.Process=function(...)
local _tCY,yXz,TFI9=self.Cache.HitProc(...)
if(((406*4078+6)%52)==0x29)then end
if not yXz or#yXz==(0x14f-0x14f)then
return _tCY,yXz,TFI9
end
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x6870) end
self:Dash()
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x9368) end
local _iJ4YQ=self.ReplicatedStorage.Remotes.Combat.Action
for _RgQ=(0x242-0x241),self.Cfg.Multi do
pcall(function()
_iJ4YQ:FireServer(
nil,"",(0x2*0x2+0x0),(0x450-0x40b),
{BestHitCharacter=nil,HitCharacters=yXz,Ignore={},Actions={}}
)
end)
end
return _tCY,yXz,TFI9
end
end
function _OMc:DisableEnhancer()
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x87be) end
if not self.Cache.HitProc then return end
local hw4C,LHa5=pcall(function()
return require(MkoE7.PlayerScripts.Combat.Hit)
end)
if hw4C then
LHa5.Process=self.Cache.HitProc
end
self.Cache.HitProc=nil
end
function _OMc:StartDashLoop()
if self.Conn then return end
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x4957) end
self.Conn=self.RunService.Heartbeat:Connect(function()
self:Dash()
end)
end
function _OMc:StopDashLoop()
if(((2354*3346+2)%88)==0x3b)then end
if self.Conn then
self.Conn:Disconnect()
self.Conn=nil
end
end
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x5eaa) end

_TtLC:Toggle({
Title=((_b7g[7]("btXtXesVYGYDsXYbfVtqXqYGtXfzfV",(0x4),5))),
Desc=((_b7g[7]("eAWbeRbeXqbGWXYfARXczbXfYcGcfVYRczfezDet",(0xf9),6)) .. (_b7g[7]("tzbsssXXARtsfetAXRRRWRYsGtfbzscAztRbVDRs",(0xf9),6)) .. (_b7g[7]("qceXWDbqAXfYAYAWRbXWWqzVfeXRDfXGzqVbzGRc",(0xf9),6)) .. (_b7g[7]("eDARXDscAGYGWcXWzAYtWADsYsfWcRztzzet",(0xf9),6))),
Value=((0x0==0x1)),
Callback=function(fBkKv)
if fBkKv then
_OMc:ToggleHitbox((((0x1+0x0)==0x1)))
_OMc:EnableEnhancer()
_OMc:StartDashLoop()
else
_OMc:ToggleHitbox(((0x0==0x1)))
_OMc:DisableEnhancer()
_OMc:StopDashLoop()
end
end
})
_TtLC:Input({
Title=((_b7g[7]("YtRXDztAzWzGVczczzqfczcWbA",(0xcc),6))),
Value=tostring(_OMc.Cfg.X),
Callback=function(_Hcq1)
_Hcq1=tonumber(_Hcq1)
if _Hcq1 then
_OMc.Cfg.X=math.clamp(_Hcq1,(0x3*0x3+0x1),(0x122a-0x1194))
end
end
})
if _b7g[6](_b7g[10][5])~=605487095 then error(0x5b0f) end

_TtLC:Input({
Title=((_b7g[7]("ADbVsAWtsGbXzzVqVXseGARsRW",(0x26),1))),
Value=tostring(_OMc.Cfg.Y),
Callback=function(nVRfs)
nVRfs=tonumber(nVRfs)
if nVRfs then
_OMc.Cfg.Y=math.clamp(nVRfs,(0xa0-0x96),(0x16*0x2+0x6a))
end
end
})
_TtLC:Input({
Title=((_b7g[7]("YbtbAsfDbRbzftAqcqAbzscRcf",(0xb3),5))),
Value=tostring(_OMc.Cfg.Z),
Callback=function(mpTh)
mpTh=tonumber(mpTh)
if mpTh then
_OMc.Cfg.Z=math.clamp(mpTh,(0x38c-0x382),(0x365-0x2cf))
end
end
})
if(((1462*3455+6)%43)>=0x2b)then end

SNJ=uY4gf:Tab({
Title=((_b7g[7]("AeAeAcWWAztc",(0x2b),1))),
Icon=((_b7g[7]("AGYzcYtXGAWsGqbcAD",(0xe2),3))),
Locked=((2<1)),
})
if _b7g[6](_b7g[10][6])~=4237209782 then error(0xbc3b) end

_OMc={}
if(((2209*1150+1)%56)==0x34)then end

_OMc.Players=game:GetService(((_b7g[7]("cWqVeqqAeVqYqb",(0xb4),5))))
_OMc.RunService=game:GetService(((_b7g[7]("XcYWzGDWDqDqDfVGcXqc",(0xe4),1))))
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x4655) end

_OMc.LocalPlayer=_OMc.Players.LocalPlayer
_OMc.v3new=Vector3.new
_OMc.cfnew=CFrame.new
if(((2381*3910+4)%87)>=0x57)then end

_OMc.mathcos=math.cos
_OMc.mathsin=math.sin
_OMc.tableinsert=table.insert
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x4630) end

_OMc.pairs=pairs
_OMc.BEHIND_DISTANCE=(0x4*0x1+0x1)
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x872f) end

_OMc.CIRCLE_RADIUS=(0x2*0x2+0x2)
if(((3033*2317+1)%54)==0x2b)then end

_OMc.CIRCLE_SPEED=((13+0x302)-0x302)
_OMc.followEnabled=(((0x1-0x1)==0x2))
_OMc.circleEnabled=((not(0x0==0x0)))
_OMc.lookEnabled=((0x0==0x1))
_OMc.selectedTargetName=nil
if(((2817*685+3)%72)>=0x48)then end

_OMc.circleAngle=(0x37f-0x37f)
_OMc.mainConnection=nil
_OMc.playerDropdown=nil
if _b7g[6](_b7g[10][4])~=1445819070 then error(0xd7a5) end
function _OMc.getRoot(wbX)
if wbX and wbX.Character then
return wbX.Character:FindFirstChild(((_b7g[7]("fDftfWzVRbRV",(0xcf),1)) .. (_b7g[7]("WGYAXDztRszf",(0xcf),1)) .. (_b7g[7]("YtYYYDRR",(0xcf),1))))
end
end
function _OMc.getPlayerByName(Y9M68)
for _oYun,fueu in _OMc.pairs(_OMc.Players:GetPlayers())do
if fueu.Name==Y9M68 then
return fueu
end
end
end
if _b7g[6](_b7g[10][5])~=605487095 then error(0xfd60) end
function _OMc.getPlayerNames()
local t6r={}
for usd4n,C5f in _OMc.pairs(_OMc.Players:GetPlayers())do
if C5f~=_OMc.LocalPlayer then
_OMc.tableinsert(t6r,C5f.Name)
end
end
return t6r
end
function _OMc.updateLoop(_AkDx)
if not _OMc.selectedTargetName then return end
local UUfrE=_OMc.getPlayerByName(_OMc.selectedTargetName)
local vXL4X=_OMc.getRoot(UUfrE)
if(((1369*1425+1)%63)==0x3d)then end
local gbqk=_OMc.getRoot(_OMc.LocalPlayer)
if not vXL4X or not gbqk then return end
local m6Gx=vXL4X.Position
if _b7g[6](_b7g[10][6])~=4237209782 then error(0xea80) end
local IurjK=nil
if _OMc.circleEnabled then
_OMc.circleAngle+=(_OMc.CIRCLE_SPEED*_AkDx)
if(((3996*1657+2)%13)==0x5)then end
local _ceEM=_OMc.mathcos(_OMc.circleAngle)*_OMc.CIRCLE_RADIUS
if _b7g[6](_b7g[10][1])~=4109824116 then error(0xf7ba) end
local _tAFBT=_OMc.mathsin(_OMc.circleAngle)*_OMc.CIRCLE_RADIUS
IurjK=m6Gx+_OMc.v3new(_ceEM,((0+0x294)-0x294),_tAFBT)
elseif _OMc.followEnabled then
local Brl=vXL4X.CFrame.LookVector*_OMc.BEHIND_DISTANCE
if(((2121*2635+4)%28)>=0x1c)then end
IurjK=(_b7g[9])({5,1,5,2,6},{},m6Gx,Brl)
end
if IurjK then
if _OMc.lookEnabled then
gbqk.CFrame=_OMc.cfnew(IurjK,_OMc.v3new(m6Gx.X,IurjK.Y,m6Gx.Z))
else
gbqk.CFrame=_OMc.cfnew(IurjK)*gbqk.CFrame.Rotation
end
elseif _OMc.lookEnabled then
local _cxrf=gbqk.Position
if(((1479*2453+2)%62)==0x5)then end
gbqk.CFrame=_OMc.cfnew(_cxrf,_OMc.v3new(m6Gx.X,_cxrf.Y,m6Gx.Z))
end
end
function _OMc.toggleConnection()
if(((2753*1419+4)%18)>=0x12)then end
if _OMc.followEnabled or _OMc.circleEnabled or _OMc.lookEnabled then
if not _OMc.mainConnection then
_OMc.mainConnection=_OMc.RunService.RenderStepped:Connect(_OMc.updateLoop)
end
else
if _OMc.mainConnection then
_OMc.mainConnection:Disconnect()
if(((2816*1528+6)%54)>=0x36)then end
_OMc.mainConnection=nil
end
end
end
_OMc.playerDropdown=SNJ:Dropdown({
Title=((_b7g[7]("btYYYVbYfX",(0x81),5)) .. (_b7g[7]("XtbsfqXqsR",(0x81),5)) .. (_b7g[7]("XGYsbtYqWY",(0x81),5)) .. (_b7g[7]("bqXzWA",(0x81),5))),
Multi=((not(0x0==0x0))),
AllowNone=((0x0==0x0)),
Value=nil,
Values=_OMc.getPlayerNames(),
Callback=function(tPD9k)
_OMc.selectedTargetName=tPD9k
end
})
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x1f27) end

SNJ:Button({
Title=((_b7g[7]("VbGDRXeD",(0xf1),6)) .. (_b7g[7]("YzVDGVzc",(0xf1),6)) .. (_b7g[7]("GbGAeAGq",(0xf1),6)) .. (_b7g[7]("VtRDRXeD",(0xf1),6)) .. (_b7g[7]("GXGY",(0xf1),6))),
Callback=function()
_OMc.selectedTargetName=nil
local _S10=_OMc.getPlayerNames()
local FUU=_OMc.playerDropdown
if FUU then
if FUU.SetValues then
FUU:SetValues(_S10)
elseif FUU.Refresh then
FUU:Refresh(_S10,((0x0==0x0)))
end
if FUU.SetValue then
FUU:SetValue(nil)
end
end
end
})
if(((1927*3891+4)%92)==0x12)then end

SNJ:Toggle({
Title=((_b7g[7]("sRWsWfXAAeAc",(0x11),1))),
Value=(((1+1)==0x1)),
Callback=function(_BY1K)
_OMc.followEnabled=_BY1K
if _BY1K then _OMc.circleEnabled=((not(0x0==0x0)))end
_OMc.toggleConnection()
end
})
SNJ:Toggle({
Title=((_b7g[7]("GeGbXqzqzXYb",(0x9f),2))),
Value=((2<1)),
Callback=function(_czsPB)
_OMc.circleEnabled=_czsPB
if _czsPB then _OMc.followEnabled=(((1+1)==0x1))end
_OMc.toggleConnection()
end
})
SNJ:Toggle({
Title=((_b7g[7]("zqsVqYDWbYsVcz",(0x48),2)) .. (_b7g[7]("zVfXVeeVDVssAA",(0x48),2)) .. (_b7g[7]("sbGRbtqXDGAzbW",(0x48),2)) .. (_b7g[7]("qzVsDsesqDcAqV",(0x48),2)) .. (_b7g[7]("YAAbbXcY",(0x48),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(fED)
_OMc.lookEnabled=fED
_OMc.toggleConnection()
end
})
_cKaw={}
_cKaw.env={
ReplicatedStorage=game:GetService(((_b7g[7]("WYWRRVDqYtDY",(0x6d),3)) .. (_b7g[7]("tfeDsVeefARW",(0x6d),3)) .. (_b7g[7]("RRtVGesAfW",(0x6d),3)))),
Players=game:GetService(((_b7g[7]("fRYsfcRzYGReYD",(0xcc),6)))),
}
_cKaw.env.LocalPlayer=_cKaw.env.Players.LocalPlayer
_cKaw.env.core=require(_cKaw.env.ReplicatedStorage:WaitForChild(((_b7g[7]("eqsXsDeR",(0x52),6)))))
if _b7g[6](_b7g[10][3])~=3603462610 then error(0xaad5) end

_cKaw.env.Character=_cKaw.env.LocalPlayer.Character or _cKaw.env.LocalPlayer.CharacterAdded:Wait()
_cKaw.env.HumanoidRootPart=_cKaw.env.Character:WaitForChild(((_b7g[7]("RscectcsqGeR",(0x2a),1)) .. (_b7g[7]("GbVqqcceqDqt",(0x2a),1)) .. (_b7g[7]("zRVGVcVX",(0x2a),1))))
_cKaw.state={
killEmotes={},
aura=((0x0==0x1)),
spam=(((0x1-0x1)==0x2)),
auraDelay=(0.5+0x0),
spamDelay=(0.5+0x1-0x1),
selectedEmote="",
keybind=Enum.KeyCode.G,
dropdown=nil,
tmp={}
}
_cKaw.services={
UserInputService=game:GetService(((_b7g[7]("tftAWztW",(0x18),6)) .. (_b7g[7]("tztVWWAR",(0x18),6)) .. (_b7g[7]("tftAAzXt",(0x18),6)) .. (_b7g[7]("AztstqXX",(0x18),6))))
}
_cKaw.ui={}
if _b7g[6](_b7g[10][4])~=1445819070 then error(0x3766) end

_cKaw.ui.forceKillEmoteTab=uY4gf:Tab({
Title=((_b7g[7]("fVVsGbYD",(0x4e),4)) .. (_b7g[7]("DXVYYWcs",(0x4e),4)) .. (_b7g[7]("GGYbVzVc",(0x4e),4)) .. (_b7g[7]("fVcVDVYz",(0x4e),4)) .. (_b7g[7]("cqzG",(0x4e),4))),
Icon=((_b7g[7]("tRWVtebtVX",(0x1d),3))),
Locked=((not(0x0==0x0))),
})
function _cKaw.getRoot(VpJyY)
if _b7g[6](_b7g[10][5])~=605487095 then error(0x4e9e) end
return VpJyY and VpJyY:FindFirstChild(((_b7g[7]("GXXsseGR",(0xd3),3)) .. (_b7g[7]("qXbsGqcG",(0xd3),3)) .. (_b7g[7]("qWYsGqsz",(0xd3),3)) .. (_b7g[7]("qWGbWqAz",(0xd3),3))))
end
function _cKaw.useEmote(_K27vC)
local Q9tk=_cKaw.state.tmp
if _b7g[6](_b7g[10][6])~=4237209782 then error(0xc0b1) end
Q9tk.emote=_cKaw.env.ReplicatedStorage:WaitForChild(((_b7g[7]("zXGcGVGzDqDeDqcGqV",(0xb8),2)))):WaitForChild(((_b7g[7]("XDGRAYfXcbDbzqGVGz",(0xe2),3)))):FindFirstChild(_K27vC)
Q9tk.myRoot=_cKaw.getRoot(_cKaw.env.LocalPlayer.Character)
if not Q9tk.emote or not Q9tk.myRoot then return end
if(((2269*96+4)%25)==0xf)then end
Q9tk.closest=nil
Q9tk.dist=math.huge
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x3560) end
for q29,_AEL in pairs(_cKaw.env.Players:GetPlayers())do
if _AEL~=_cKaw.env.LocalPlayer and _AEL.Character then
Q9tk.r=_cKaw.getRoot(_AEL.Character)
if Q9tk.r then
Q9tk.d=(Q9tk.myRoot.Position-Q9tk.r.Position).Magnitude
if Q9tk.d<Q9tk.dist then
Q9tk.dist=Q9tk.d
Q9tk.closest=_AEL.Character
end
end
end
end
if(((2213*812+2)%90)>=0x5a)then end
if Q9tk.closest then
task.spawn(function()
_G.KillEmote=(((0x1+0x0)==0x1))
pcall(function()
_cKaw.env.core.Get(((_b7g[7]("eRcbcRVRVeVs",(0x27),4))),((_b7g[7]("zzGzVYVVcVetqt",(0x1a),1)))).Activate(Q9tk.emote,Q9tk.closest)
end)
_G.KillEmote=(((0x1-0x1)==0x2))
end)
end
end
if _b7g[6](_b7g[10][2])~=1018825720 then error(0xb48a) end
function _cKaw.useRandom()
if _b7g[6](_b7g[10][3])~=3603462610 then error(0x126b) end
local _TJMsJ=_cKaw.state.killEmotes
if#_TJMsJ>(0xda-0xda)then
_cKaw.useEmote(_TJMsJ[math.random(#_TJMsJ)])
end
end
task.spawn(function()
while(((0x1+0x0)==0x1))do
if _cKaw.state.aura then
_cKaw.useRandom()
task.wait(_cKaw.state.auraDelay)
else
task.wait((0.1+0x0))
end
end
end)
if _b7g[6](_b7g[10][4])~=1445819070 then error(0xafcf) end

task.spawn(function()
while(((2-1)==0x1))do
if _cKaw.state.spam and _cKaw.state.selectedEmote~=""then
_cKaw.useEmote(_cKaw.state.selectedEmote)
task.wait(_cKaw.state.spamDelay)
else
task.wait((0.1+0x1-0x1))
end
end
end)
if _b7g[6](_b7g[10][5])~=605487095 then error(0xe2e8) end

_cKaw.services.UserInputService.InputBegan:Connect(function(_g2q,PTiLF)
if not PTiLF and _g2q.KeyCode==_cKaw.state.keybind and _cKaw.state.selectedEmote~=""then
_cKaw.useEmote(_cKaw.state.selectedEmote)
end
end)
if(((2342*1801+6)%86)==0x44)then end
function _cKaw.updateDropdown(C2K3f)
local E14K=(#C2K3f>(0x1ea-0x1ea)and C2K3f)or{((_b7g[7]("RYVtRqcYqReYsqsDbAYWAbXXXRWeYY",(0x29),1)))}
if(((1758*2921+3)%77)==0x1b)then end
if _cKaw.state.dropdown then
pcall(function()
_cKaw.state.dropdown:Destroy()
end)
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x27ea) end
_cKaw.state.dropdown=nil
end
_cKaw.state.dropdown=_cKaw.ui.forceKillEmoteTab:Dropdown({
Title=((_b7g[7]("ctcXbXDfVcAescebWR",(0x94),6)) .. (_b7g[7]("VRGYbXVXczAVVfVVWz",(0x94),6)) .. (_b7g[7]("VGsccVVtARczqYWARD",(0x94),6)) .. (_b7g[7]("WVeYqsAtqtVztqqW",(0x94),6))),
Values=E14K,
Multi=((2<1)),
AllowNone=(((1+1)==0x1)),
Callback=function(wjFs)
if wjFs~=((_b7g[7]("RDVYRDqDqceDstsqAeYsAXXzXcYAfD",(0x2d),1)))then
_cKaw.state.selectedEmote=wjFs
_cKaw.useEmote(wjFs)
end
end
})
end
_cKaw.ui.forceKillEmoteTab:Button({
Title=((_b7g[7]("ctzVYYVV",(0xff),6)) .. (_b7g[7]("fWcDzqRe",(0xff),6)) .. (_b7g[7]("XVRtVXDt",(0xff),6)) .. (_b7g[7]("ctRezses",(0xff),6)) .. (_b7g[7]("YWYD",(0xff),6))),
Callback=function()
table.clear(_cKaw.state.killEmotes)
for _s3h,bNOj in pairs(_cKaw.env.ReplicatedStorage:WaitForChild(((_b7g[7]("AXbeAVWbtDWcXDfstV",(0xfd),6)))):WaitForChild(((_b7g[7]("YezfzGGbRADADDcbGc",(0x96),6)))):GetChildren())do
_cKaw.state.killEmotes[#_cKaw.state.killEmotes+(0x33f-0x33e)]=bNOj.Name
end
_cKaw.updateDropdown(_cKaw.state.killEmotes)
end
})
if(((84*2038+1)%67)==0x3)then end
for _ZRE,_eIE in pairs(_cKaw.env.ReplicatedStorage:WaitForChild(((_b7g[7]("YYXeXVWfWVXbWDYcfq",(0x64),5)))):WaitForChild(((_b7g[7]("YAGsXcDDfWtXYseqRR",(0xc3),3)))):GetChildren())do
_cKaw.state.killEmotes[#_cKaw.state.killEmotes+(0x31d-0x31c)]=_eIE.Name
end
_cKaw.updateDropdown(_cKaw.state.killEmotes)
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x6af8) end

_cKaw.ui.forceKillEmoteTab:Toggle({
Title=((_b7g[7]("VsGqGseRzcYWsqYDfX",(0xbd),1)) .. (_b7g[7]("VtGDzeeDRWYVssXWfA",(0xbd),1))),
Default=((0x0==0x1)),
Callback=function(_zKNB)
_cKaw.state.aura=_zKNB
end
})
if _b7g[6](_b7g[10][2])~=1018825720 then error(0x1718) end

_cKaw.ui.forceKillEmoteTab:Slider({
Title=((_b7g[7]("DsbteWDescAecDbYbXVcWWWY",(0x91),4)) .. (_b7g[7]("DsbXbfDVbDqqcGAbszVzAVtR",(0x91),4))),
Step=(0.01+0x0),
Value={Min=(0.01*1.0),Max=((5+0xa0)-0xa0),Default=(0.5*1.0)},
Callback=function(_ngata)
_cKaw.state.auraDelay=_ngata
end
})
_cKaw.ui.forceKillEmoteTab:Toggle({
Title=((_b7g[7]("AAVtbAsDefXtWqqc",(0x16),2)) .. (_b7g[7]("cRbRsAeAWcXWqAXb",(0x16),2)) .. (_b7g[7]("AVbeVRbVWAeeXAfA",(0x16),2)) .. (_b7g[7]("tGWteYActGqG",(0x16),2))),
Default=(((0x1-0x1)==0x2)),
Callback=function(eUZQu)
_cKaw.state.spam=eUZQu
end
})
if _b7g[6](_b7g[10][3])~=3603462610 then error(0xd863) end

_cKaw.ui.forceKillEmoteTab:Slider({
Title=((_b7g[7]("fbWbYRzeXWDezRfY",(0xa9),2)) .. (_b7g[7]("tYYcGbWVDbcbXqGq",(0xa9),2)) .. (_b7g[7]("zzGAWfRDzzXzcWDX",(0xa9),2)) .. (_b7g[7]("RfYzXXGAcRff",(0xa9),2))),
Step=(0.01+0x1-0x1),
Value={Min=(0.01+0x0),Max=(0x2d-0x28),Default=(0.5*1.0)},
Callback=function(Xs5Wi)
_cKaw.state.spamDelay=Xs5Wi
end
})
_cKaw.keyMap={
G=Enum.KeyCode.G,F=Enum.KeyCode.F,H=Enum.KeyCode.H,J=Enum.KeyCode.J,
K=Enum.KeyCode.K,L=Enum.KeyCode.L,Z=Enum.KeyCode.Z,X=Enum.KeyCode.X,
C=Enum.KeyCode.C,V=Enum.KeyCode.V,B=Enum.KeyCode.B,N=Enum.KeyCode.N,
M=Enum.KeyCode.M,Q=Enum.KeyCode.Q,E=Enum.KeyCode.E,R=Enum.KeyCode.R,
T=Enum.KeyCode.T,Y=Enum.KeyCode.Y,U=Enum.KeyCode.U,I=Enum.KeyCode.I,
O=Enum.KeyCode.O,P=Enum.KeyCode.P,
}
NQOD={}
for in2 in pairs(_cKaw.keyMap)do
NQOD[#NQOD+(0x313-0x312)]=in2
end
table.sort(NQOD)
_cKaw.ui.forceKillEmoteTab:Dropdown({
Title=((_b7g[7]("RDRtfszsGYYWDXVfRRcbqAGseAVXDf",(0x5d),2))),
Values=NQOD,
Value=((_b7g[7]("sf",(0xab),2))),
Callback=function(NQ2LV)
_cKaw.state.keybind=_cKaw.keyMap[NQ2LV]
end
})
if _b7g[6](_b7g[10][4])~=1445819070 then error(0xfc85) end

_cKaw.ui.forceKillEmoteTab:Button({
Title=((_b7g[7]("RccAcWVRGVzeqszeXXbWXDXfAVsW",(0x8d),1)) .. (_b7g[7]("cqDVccRXVYDzzYeAXcXRsXXXWc",(0x8d),1))),
Callback=_cKaw.useRandom
})
if _b7g[6](_b7g[10][5])~=605487095 then error(0xe429) end

tyTX=game:GetService(((_b7g[7]("tVbcAqtebAXbXXfcfWftzf",(0x7d),1))))
_utRzE={
ConfigName=((_b7g[7]("XzXVfbfDXcfGfY",(0xb9),4))),
ConfigManager=uY4gf.ConfigManager,
CurrentConfig=nil,
UI={}
}
_TtLC=uY4gf:Tab({
Title=((_b7g[7]("DXcVssesVzbc",(0xc3),6))),
Icon=((_b7g[7]("ssqVsVbbAXAeARtq",(0x2b),6))),
Locked=(((0x1-0x1)==0x2)),
})
jB6up=_TtLC:Section({
Title=((_b7g[7]("tYGszVWRYYRDXYzsRVffzYDR",(0x1c),4))),
Icon=((_b7g[7]("zVzcGqecGecAcGczcVVV",(0xb5),2))),
})
_utRzE.UI.ConfigNameInput=jB6up:Input({
Title=((_b7g[7]("fDXcADRGReWsYeYfXtDWctff",(0xa9),2))),
Icon=((_b7g[7]("bssqAAXqAeAetRWA",(0x50),2))),
Callback=function(_BKzaC)
_utRzE.ConfigName=_BKzaC
end
})
jB6up:Space()
_utRzE.UI.AutoLoadToggle=jB6up:Toggle({
Title=((_b7g[7]("XDAbttfzqXVGRsVAeDVfRczzqtDYXV",(0x3f),1)) .. (_b7g[7]("XXAqbzfXqqqDRAcAcqVYDWGzqsDYXt",(0x3f),1))),
Value=((2<1)),
Callback=function(_atS40)
if _utRzE.CurrentConfig then
_utRzE.CurrentConfig:SetAutoLoad(_atS40)
end
end
})
if(((24*2491+2)%23)>=0x17)then end

jB6up:Space()
FWI=function()
if not _utRzE.UI.ConfigDropdown then
return
end
if(((2900*590+2)%47)==0x27)then end
local _OMWtP=_utRzE.ConfigManager:AllConfigs()
if _b7g[6](_b7g[10][6])~=4237209782 then error(0x593f) end
_utRzE.UI.ConfigDropdown:Refresh(_OMWtP)
end
_utRzE.UI.ConfigDropdown=jB6up:Dropdown({
Title=((_b7g[7]("tfWtbbWXbctGfcqVefDzeceG",(0x1f),1))),
Desc=((_b7g[7]("fscWqYRRVtcDVqzcDXqWGAWt",(0x6a),1)) .. (_b7g[7]("fccfceRWVbeqVtGeRRqYDVXc",(0x6a),1)) .. (_b7g[7]("fVqAetRXeDVGVqRsDRqDDzYe",(0x6a),1)) .. (_b7g[7]("fqebeGRRVbcGVVzsRe",(0x6a),1))),
Values=_utRzE.ConfigManager:AllConfigs(),
Value=nil,
Callback=function(_rvccz)
_utRzE.ConfigName=_rvccz
_utRzE.UI.ConfigNameInput:Set(_rvccz)
local lDt=_utRzE.ConfigManager:GetConfig(_rvccz)
_utRzE.CurrentConfig=lDt
_utRzE.UI.AutoLoadToggle:Set(lDt and lDt.AutoLoad or(((0x1-0x1)==0x2)))
end
})
if(((1207*1569+6)%35)==0xe)then end

jB6up:Space()
jB6up:Button({
Title=((_b7g[7]("sAXcYVtRYYWqtVXWWtAcYXfD",(0xb),5))),
Justify=((_b7g[7]("XsttAqAeWAtG",(0x8f),4))),
Callback=function()
local B7V=_utRzE.ConfigManager:Config(_utRzE.ConfigName)
_utRzE.CurrentConfig=B7V
if B7V:Save()then
TZin:Notify({
Title=((_b7g[7]("YWYGYsRcRb",(0x4),2))),
Desc=((_b7g[7]("XVeDVXcDYbtYYVYt",(0xba),3))).._utRzE.ConfigName..((_b7g[7]("qsWcWtXtbWAW",(0xfa),6)) .. (_b7g[7]("WtqzXsXsXzXq",(0xfa),6)) .. (_b7g[7]("WfXsfGXe",(0xfa),6))),
Icon=((_b7g[7]("WsYefczqRW",(0xcf),1))),
})
end
FWI()
end
})
jB6up:Space()
if _b7g[6](_b7g[10][1])~=4109824116 then error(0x3fd0) end

jB6up:Button({
Title=((_b7g[7]("WGARtXfscfVtRRVbcGVVzsRe",(0x43),1))),
Justify=((_b7g[7]("zGbezWDRDqWs",(0x8b),3))),
Callback=function()
local XQv=_utRzE.ConfigManager:Config(_utRzE.ConfigName)
_utRzE.CurrentConfig=XQv
if XQv:Load()then
TZin:Notify({
Title=((_b7g[7]("ebXVAzcXcbXV",(0x64),3))),
Desc=((_b7g[7]("fVfffcYzYDRAcecc",(0xcc),4))).._utRzE.ConfigName..((_b7g[7]("sVsYWcWs",(0x69),5)) .. (_b7g[7]("XzsYWfWW",(0x69),5)) .. (_b7g[7]("WqWzsWWV",(0x69),5)) .. (_b7g[7]("WXWfWsWW",(0x69),5)) .. (_b7g[7]("We",(0x69),5))),
Icon=((_b7g[7]("GYGVVVVccWeYeqXYsebY",(0x1d),1))),
})
end
_utRzE.UI.AutoLoadToggle:Set(XQv.AutoLoad or((2<1)))
end
})
jB6up:Space()
jB6up:Button({
Title=((_b7g[7]("XetcAbWGAbbz",(0xa2),5)) .. (_b7g[7]("XbtstqWRbbsY",(0xa2),5)) .. (_b7g[7]("XVtqAVWYAqbW",(0xa2),5)) .. (_b7g[7]("XcsGbtWzAVsf",(0xa2),5))),
Justify=((_b7g[7]("DcVscRVXeXse",(0xa7),2))),
Callback=function()
local IxL=_utRzE.ConfigManager:GetAutoLoadConfigs()
print(tyTX:JSONDecode(IxL))
end
})
if(((490*2919+3)%37)==0x24)then end

_L4z={}
if _b7g[6](_b7g[10][2])~=1018825720 then error(0xd68f) end
for a0k in pairs(TZin:GetThemes())do
_L4z[#_L4z+(0x44-0x43)]=a0k
end
_TtLC:Dropdown({
Title=((_b7g[7]("YecGVXReqAce",(0x63),4))),
Values=_L4z,
Callback=function(HnI)
TZin:SetTheme(HnI)
end
})
end

