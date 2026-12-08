--[[ This file is protected by ylw ]]
local Re={}
Re[1],Re[2],Re[3]=string.byte,string.char,table.concat
Re[4]=(function()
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
Re[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Re[1](s,i))%0x100000000 end
return h%0x100000000
end
Re[5]={}
do local t="tAesXWYVGRzbfDqc" for i=1,#t do Re[5][Re[1](t,i)]=i-1 end end
Re[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Re[2](Re[4](Re[5][Re[1](s,i*2-1)]*16+Re[5][Re[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Re[2]((Re[5][Re[1](s,i*2-1)]*16+Re[5][Re[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Re[4](Re[5][Re[1](s,i*2-1)]*16+Re[5][Re[1](s,i*2)],(k*j)%256) o[j]=Re[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Re[2]((Re[5][Re[1](s,i*2-1)]*16+Re[5][Re[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Re[2](Re[4](Re[5][Re[1](s,i*2-1)]*16+Re[5][Re[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Re[5][Re[1](s,i*2-1)]*16+Re[5][Re[1](s,i*2)] o[j]=Re[2]((255-((e-(k+j*9)%256))%256)) end
end
return Re[3](o)
end
Re[9]=function(Ykl,ts,...)
local _xJ7={}
local _Or=0
local _en={...}
local _kcb=1
while _kcb<=#Ykl do
local Ahh=Ykl[_kcb]
if Ahh==5 then _kcb=_kcb+1 _Or=_Or+1 _xJ7[_Or]=ts[Ykl[_kcb]]
elseif Ahh==15 then _kcb=_kcb+1 _Or=_Or+1 _xJ7[_Or]=_en[Ykl[_kcb]]
elseif Ahh==13 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or]+_xJ7[_Or+1]
elseif Ahh==2 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or]-_xJ7[_Or+1]
elseif Ahh==19 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or]*_xJ7[_Or+1]
elseif Ahh==3 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or]/_xJ7[_Or+1]
elseif Ahh==4 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or]%_xJ7[_Or+1]
elseif Ahh==12 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or]//_xJ7[_Or+1]
elseif Ahh==9 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or]^_xJ7[_Or+1]
elseif Ahh==17 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or].._xJ7[_Or+1]
elseif Ahh==7 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or]==_xJ7[_Or+1]
elseif Ahh==18 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or]~=_xJ7[_Or+1]
elseif Ahh==1 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or]<_xJ7[_Or+1]
elseif Ahh==11 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or]<=_xJ7[_Or+1]
elseif Ahh==14 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or]>_xJ7[_Or+1]
elseif Ahh==10 then _Or=_Or-1 _xJ7[_Or]=_xJ7[_Or]>=_xJ7[_Or+1]
elseif Ahh==8 then _xJ7[_Or]=-_xJ7[_Or]
elseif Ahh==6 then _xJ7[_Or]=not _xJ7[_Or]
elseif Ahh==16 then _xJ7[_Or]=#_xJ7[_Or]
end
_kcb=_kcb+1
end
return _xJ7[_Or]
end
do
local ok3,b=pcall(function() return Re[1]("A",1)==65 and Re[2](66)=="B" and Re[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x883b) end
end
Re[10]={"5f0e74278176b5acdac7715c19a","33d90e386839c2732d","aaa46f2d0bbd","1ae38a9d4e0b"}
if Re[6](Re[10][1])~=182416779 or Re[6](Re[10][2])~=2365535776 or Re[6](Re[10][3])~=2898107337 or Re[6](Re[10][4])~=1709260689 then error(0x6b11) end
Re[11]=loadstring or load
local _Knv,_ZnlP,muu,nmnU,jkU,_q8Kp,_WXr,_jmqV,_w9mPc,wvALo,_IclUz,l0Hr,_tIsP8,nQasJ
do
local H58z,fID,Zzc2,YeH,QirPa,_EDv,uyR,eMGlF,swt,_bkS,G1JX,_OOGrO,J1QX9,kZQ,TPk,_CTYK,jUdOY,Sb55,dJpw5,YZb,XUZ,G05e,lR0,uwAZ,rHIwI,abhX7,mJD,_wVXL,_MTde,_H3t,F434X,sHO,J4GUV,_iCdT,_quevb,vQtj,qF6,Mz0sM,_rykO,_Ibc,ytC,OEg,_AsNp,fNWW,XlSZ,_IQmy,BwvNr,_GFu,_M2q,NNOAp,_HbLU9,xdK9Z,yk6D,wcUS,_jUxY,oJ7q,S0mX,gxm,lhsEZ,_h6p,J97RH,_UZl,sxh2,NP7,_qc6y,AqIN,fXWFk,tsr,_fTqeQ
_Knv=(Re[11])(game:HttpGet(((Re[7]("cRDDqAfffqfVcVzWbeRGDefRbWVsYDYtWVWz",(0xba),6)) .. (Re[7]("cYcRAzDsfGfbcVzGzWzWGDGzGtGsYbYcWGXD",(0xba),6)) .. (Re[7]("cVcAqXDGtGbbbcbVzADbDXfRbqbWzfWDWcXR",(0xba),6)) .. (Re[7]("ffbcbzcVzqzzzRRXfRGAVDVfYVRfXc",(0xba),6)))))()
if Re[6](Re[10][1])~=182416779 then error(0x767b) end

_ZnlP=_Knv:CreateWindow({
Title=((Re[7]("WXYGYVWcAXXGXc",(0xf3),4))),
Icon=((Re[7]("AVsezcRb",(0xcc),3))),
Author=((Re[7]("RbVcssWRXAXD",(0xec),1))),
Folder=((Re[7]("VsGVGYVqssYVYq",(0xd4),4))),
Background=((Re[7]("VqGRGfzDYYWbWqGzXDsAsWeteeAbXzXAeDqbqWDGfcDe",(0x32),6)) .. (Re[7]("ReGYbYYRYDYWXcGRsGXWebYWAfeAAttYsGeDeXAbfffq",(0x32),6)) .. (Re[7]("RYVcVRYqWfWbWDWRXzscsfeVeeWstbtVtYcAeYDRDcDR",(0x32),6)) .. (Re[7]("VWYWWzRsVcVDVsYGYtWsXRXXXtsAeWAqAbqXDY",(0x32),6))),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x536-0x2f2),((460+0x272)-0x272)),
Transparency=(0.0+0x0),
Theme=((Re[7]("fXbXbfDt",(0xc),6))),
SideBarWidth=(0x12c0-0x11f8),
ScrollBarEnabled=((not(0x1==0x0))),
})
H58z=_ZnlP.UIElements.Main
if(((2264*2115+5)%43)>=0x2b)then end
if H58z then
local MvaxI=Instance.new(((Re[7]("fRbzzDzARYzqzcRz",(0xe7),6))))
MvaxI.Name=((Re[7]("sbszsVsseqtYAAAztzDR",(0x90),2)))
MvaxI.Thickness=(1.5+0x0)
MvaxI.Color=Color3.fromRGB((0x2*0x1e+0x0),(0xc*0x2+0x7e),(0x53*0x2+0x59))
if Re[6](Re[10][2])~=2365535776 then error(0xeeb6) end
MvaxI.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local euhpU=Instance.new(((Re[7]("VeYWWWWeXYsfXYAXtcAX",(0xb8),2))))
if Re[6](Re[10][3])~=2898107337 then error(0xd0c0) end
euhpU.Name=((Re[7]("scqfcYqsfqcqqqcYcfcDcWqz",(0x3d),5)))
euhpU.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x249-0x249),Color3.fromRGB(((200+0x2f4)-0x2f4),((235+0x60)-0x60),((255+0xdd)-0xdd))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0xd20-0xca8),((190+0x2f9)-0x2f9),(0x19*0x2+0xcd))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0xb*0x2+0x12),(0x2e0-0x25e),(0x16*0x2+0xd3))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x1b5-0x1a1),(0x3*0x2+0x40),(0x38*0x2+0x58))),
ColorSequenceKeypoint.new((0x217-0x216),Color3.fromRGB((0x2*0x4+0x0),(0x26c-0x258),(0xf*0x4+0x0)))
})
if(((887*927+2)%38)==0xd)then end
euhpU.Enabled=((1<2))
if(((2503*2354+3)%11)==0x6)then end
euhpU.Offset=Vector2.new((0x0-0x0),(0x0-0x0))
if Re[6](Re[10][4])~=1709260689 then error(0xb7e6) end
MvaxI.Parent=H58z
euhpU.Parent=MvaxI
task.spawn(function()
local _BerK=(0x24*0x1+0x4)
while H58z and H58z.Parent do
task.wait((0.01*1.0))
euhpU.Rotation=(euhpU.Rotation+_BerK*(0.1+0x0))%(0x2fd0-0x2e68)
end
end)
end
if Re[6](Re[10][1])~=182416779 then error(0xacd2) end

_ZnlP:EditOpenButton({
Title=((Re[7]("DGfXfVDDqGGfGV",(0x87),1))),
Icon="",
CornerRadius=UDim.new((0x24b-0x24b),(0x4*0x2+0x8)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2cc-0x2cc),Color3.fromRGB((0x24*0x5+0x14),(0x11*0xd+0xe),(0x14eb-0x13ec))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x20*0x2+0x1a),((170+0x53)-0x53),(0x154-0x55))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0xb4-0x96),(0x596-0x528),(0x50*0x2+0x5f))),
ColorSequenceKeypoint.new((0x43-0x42),Color3.fromRGB(((10+0x52)-0x52),(0x9*0x2+0xc),((80+0x51)-0x51)))
}),
Draggable=(((2-1)==0x1)),
})
if Re[6](Re[10][2])~=2365535776 then error(0x43c7) end

_ZnlP:Tag({
Title=((Re[7]("eeWWXAtsXGzVcVbbGb",(0xb7),1)) .. (Re[7]("eAVcYGtDXtbDcWRAGW",(0xb7),1))),
Color=Color3.fromHex(((Re[7]("WeWfXXXqsYXtAY",(0xec),2))))
})
_ZnlP:Tag({
Title=((Re[7]("ztcAfWbYfDDVbcDXfVGVcRDe",(0xa2),5))),
Color=Color3.fromHex(((Re[7]("zsRzVbVeYRYtVz",(0x95),6))))
})
_ZnlP:Tag({
Title=((Re[7]("RAzXAVcssqtXDqeYfYbbAtbVDzcb",(0xf),2)))..os.date(((Re[7]("RqYcVtDAsqtszsfR",(0x9b),3)))),
Color=Color3.fromHex(((Re[7]("YfVfVYVDVzVWYD",(0xb2),4))))
})
if Re[6](Re[10][3])~=2898107337 then error(0xd029) end

muu=_ZnlP:Tab({
Title=((Re[7]("XYAVtVeAVtYeAWVVRWcczVGf",(0x95),1))),
Icon=((Re[7]("tztRcfczqV",(0x64),4))),
Locked=((not(0x0==0x0))),
})
if(((271*2122+3)%31)==0x1c)then end

muu:Button({
Flag=((Re[7]("fV",(0xf0),6))),
Title=((Re[7]("beVWYezeXbYb",(0x30),4))),
Desc=((Re[7]("GRsXAXVesfAYWqcWtXXztWqssW",(0x47),2)) .. (Re[7]("seGtAXXRYbtVcDWYqzAbXttAcz",(0x47),2)) .. (Re[7]("WcAqVfefAtYXeeeRXqcfAbsDcD",(0x47),2))),
Callback=function()
(Re[11])(game:HttpGet(((Re[7]("fefsbtzAzDDADVezYtVqWbAVeAszAXtWtcqWqA",(0x9d),1)) .. (Re[7]("DRDebYbebAGWGfYtVfYbteWzeRsqXctRtGqecW",(0x9d),1)) .. (Re[7]("fVGtcsqsqDDeDVVtVtVGtAXzeWeAtRADtqzGqY",(0x9d),1)) .. (Re[7]("fcDAbVcqbYGqRRYAYAstXAWGecsDXcXGscbAbA",(0x9d),1)) .. (Re[7]("RecWqARtqGfqbDsssVeVAXAftVAeXqARtecs",(0x9d),1)))))()
end
})
if(((143*1270+6)%24)==0x16)then end

fID=((not(0x0==0x0)))
Zzc2=((2<1))
muu:Toggle({
Flag=((Re[7]("fW",(0x8c),2))),
Title=((Re[7]("zGYVfWVWWRzDYqWARfWcezGsbcXeeAYbtecWWe",(0x66),2)) .. (Re[7]("DtGWRbbbGAYtzzWbWcReeWWYVbARAWYGtRtXWe",(0x66),2)) .. (Re[7]("tDGcYqbGXcXeRcsbYeGbsXeYVWsGAAYteVcz",(0x66),2))),
Value=(((1+1)==0x1)),
Callback=function(qUFGv)
if qUFGv then AddToArrayList(((Re[7]("ARGGRAfzzGGc",(0xef),1))))else RemoveFromArrayList(((Re[7]("fqYWYYfsYDGe",(0x12),4))))end
fID=qUFGv
local _xMdA=game:GetService(((Re[7]("VsXAWVXYXXWsWeXeWf",(0x8f),5)) .. (Re[7]("XWVVWsXWWcWAWXWs",(0x8f),5))))
local _wUn=_xMdA:WaitForChild(((Re[7]("RAbWbtGWGsYAYe",(0xb6),1)))):WaitForChild(((Re[7]("DWDRezRcVtcV",(0xc3),3)))):WaitForChild(((Re[7]("WXWssqsGWR",(0x93),6))))
local abD8=game:GetService(((Re[7]("esqcezzVceWqXR",(0x4c),3))))
local _MWk=abD8.LocalPlayer
local WvM=_MWk.Character or _MWk.CharacterAdded:Wait()
local function DlAe()
pcall(function()
_wUn:FireServer(((0x0==0x0)))
end)
end
if fID then
DlAe()
end
if not Zzc2 then
Zzc2=((not(0x1==0x0)))
task.spawn(function()
while((1<2))do
task.wait((0.01+0x0))
if fID then
local IkWV,_oG1TS=pcall(function()
return WvM:GetAttribute(((Re[7]("GzGzVqVRYzYcYWsXWqeD",(0xdd),2))))
end)
if IkWV and not _oG1TS then
DlAe()
end
end
end
end)
end
end
})
YeH=game:GetService(((Re[7]("szXGXqXWsDseebsReW",(0x13),4)) .. (Re[7]("XfsYWeXGXYstsAez",(0x13),4)))).Settings.Cooldowns.Dash.Value
muu:Toggle({
Flag=((Re[7]("AV",(0x17),1))),
Title=((Re[7]("VRRVsYWbGsAbWVWVccsesfqAAzczfb",(0xa7),6))),
Value=((not(0x0==0x0))),
Callback=function(ptF)
if ptF then AddToArrayList(((Re[7]("RXYYbVGeXzzeWYXYGqXbsAVfssXsYe",(0x77),2))))else RemoveFromArrayList(((Re[7]("WAtYAfWVWYYqeAWDYDsWWWYAsfWAYb",(0xd9),5))))end
local _RaHo8=game:GetService(((Re[7]("eAAWtGtzAX",(0x5e),6)) .. (Re[7]("eYAftXtqts",(0x5e),6)) .. (Re[7]("eRtctRcbAs",(0x5e),6)) .. (Re[7]("tzcc",(0x5e),6)))).Settings.Cooldowns.Dash
if ptF then
_RaHo8.Value=(0x31f-0x31e)
else
_RaHo8.Value=YeH
end
end
})
QirPa=game:GetService(((Re[7]("VVXDWbXeWGWVWYXqWG",(0x11),5)) .. (Re[7]("XAVbWcXAXsWWWtWc",(0x11),5)))).Settings.Cooldowns.Melee.Value
muu:Toggle({
Flag=((Re[7]("cV",(0xbc),2))),
Title=((Re[7]("csfWAYqAzRtAbWzWqDRGGADGVfzsfW",(0xd6),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(guU)
if guU then AddToArrayList(((Re[7]("bzqtcDRctqtbXYszAzeeWeWYtbVYbf",(0x45),1))))else RemoveFromArrayList(((Re[7]("ccVtfeqbqfeYYYARszfAbXWqsDqsGe",(0xc),3))))end
local _mi46=game:GetService(((Re[7]("VWGsGRGt",(0xd8),4)) .. (Re[7]("GfGAVzGG",(0xd8),4)) .. (Re[7]("GGGeYfGG",(0xd8),4)) .. (Re[7]("ReRtVzVb",(0xd8),4)) .. (Re[7]("GG",(0xd8),4)))).Settings.Cooldowns.Melee
if guU then
_mi46.Value=(0x27-0x26)
else
_mi46.Value=QirPa
end
end
})
if(((2082*2173+4)%32)==0x18)then end

_EDv=game:GetService(((Re[7]("GAGRYcYzYRYWYeWtsY",(0xdd),2)) .. (Re[7]("VzVWYGVeYGYYsqXG",(0xdd),2))))
if Re[6](Re[10][4])~=1709260689 then error(0x6415) end

uyR=_EDv.Settings
eMGlF=uyR.Cooldowns.Ability.Value
if(((3331*3832+6)%27)==0x6)then end

muu:Toggle({
Flag=((Re[7]("AW",(0x42),6))),
Title=((Re[7]("AAbtzAtXRzfccs",(0xd0),4)) .. (Re[7]("fefYtYzefqcVRz",(0xd0),4)) .. (Re[7]("DcXqtWDVRfcVbb",(0xd0),4)) .. (Re[7]("qztbzsfWccbRRc",(0xd0),4)) .. (Re[7]("AszcDsXW",(0xd0),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_ozJZ)
if _ozJZ then AddToArrayList(((Re[7]("qDGfVDqtVYzbfcVbVcbcWbGVbtWsVW",(0xf4),4))))else RemoveFromArrayList(((Re[7]("WVVWAXsRYAcRsWsWDDcDeqftActfzV",(0x85),6))))end
uyR.Cooldowns.Ability.Value=_ozJZ and(0xd-0xc)or eMGlF
end
})
if(((1163*525+3)%66)>=0x42)then end

nmnU=game:GetService(((Re[7]("zqGRqecc",(0xda),3)) .. (Re[7]("ecRGGeXf",(0xda),3)) .. (Re[7]("ecbbceGf",(0xda),3)) .. (Re[7]("AqRGRsef",(0xda),3)) .. (Re[7]("Gf",(0xda),3))))
swt=nmnU.Remotes
_bkS=swt.Combat
if(((981*2045+5)%70)>=0x46)then end

G1JX=_bkS.EmoteClaim
if(((205*3469+3)%85)>=0x55)then end

_OOGrO=(((0x1-0x1)==0x2))
if(((2568*200+1)%67)==0x24)then end

J1QX9=nil
if(((3977*2813+5)%17)>=0x11)then end

kZQ=function()
J1QX9=game:GetService(((Re[7]("sGeceqsXeRAWcfAtAtqY",(0x8d),2)))).Heartbeat:Connect(function()
if _OOGrO then
G1JX:FireServer()
end
end)
end
if Re[6](Re[10][1])~=182416779 then error(0x4f18) end

TPk=function()
if J1QX9 then
J1QX9:Disconnect()
J1QX9=nil
end
end
if(((912*1021+1)%94)==0x35)then end

muu:Toggle({
Flag=((Re[7]("cz",(0xbd),2))),
Title=((Re[7]("fVGWWbbW",(0xc6),2)) .. (Re[7]("GcfeVfWV",(0xc6),2)) .. (Re[7]("ReYsbRGb",(0xc6),2)) .. (Re[7]("fGGsVWbW",(0xc6),2)) .. (Re[7]("WRWt",(0xc6),2))),
Value=((2<1)),
Callback=function(BMOZa)
if BMOZa then AddToArrayList(((Re[7]("ttWXAeqGXe",(0x53),2)) .. (Re[7]("WbeDAWXGte",(0x53),2)) .. (Re[7]("AqAtWtAAqe",(0x53),2)) .. (Re[7]("qDqXXt",(0x53),2))))else RemoveFromArrayList(((Re[7]("GRqsfDGcqVDGRXDbfV",(0x2f),5)) .. (Re[7]("GXqfDVGeffDGRWcWcf",(0x2f),5))))end
_OOGrO=BMOZa
if BMOZa then
kZQ()
else
TPk()
end
end
})
if(((196*1975+5)%26)==0x6)then end

nmnU=game:GetService(((Re[7]("tAYzfYGtfq",(0xeb),3)) .. (Re[7]("DAczGYftDD",(0xeb),3)) .. (Re[7]("GAGbsVRADq",(0xeb),3)) .. (Re[7]("GtRD",(0xeb),3))))
if Re[6](Re[10][2])~=2365535776 then error(0xc71c) end

_CTYK=nmnU.Settings.Toggles.NoSlowdowns
jUdOY=((2<1))
muu:Toggle({
Flag=((Re[7]("fc",(0xeb),1))),
Title=((Re[7]("zeRDDqVRVcfRVbWWbVWYXVRqWeXeGz",(0x9d),2))),
Value=_CTYK.Value,
Callback=function(_haBb)
if _haBb then AddToArrayList(((Re[7]("DccWGsDXDsYfzGzGWt",(0x2e),6))))else RemoveFromArrayList(((Re[7]("GRqWDWRDcfcAYGtXAG",(0x36),5))))end
if _haBb then
_CTYK.Value=((0x0==0x0))
else
_CTYK.Value=jUdOY
end
end
})
Sb55=uyR.Toggles.DisableHitStun.Value
muu:Toggle({
Flag=((Re[7]("qc",(0x1f),6))),
Title=((Re[7]("zADqfGGDfq",(0x37),1)) .. (Re[7]("ffbRcfftRq",(0x37),1)) .. (Re[7]("Dtqzbbqffs",(0x37),1)) .. (Re[7]("zsctceGfqs",(0x37),1)) .. (Re[7]("ct",(0x37),1))),
Value=((2<1)),
Callback=function(_jQos)
if _jQos then AddToArrayList(((Re[7]("eYsYqAAsAWfYAfqWzfcscARe",(0x6f),6))))else RemoveFromArrayList(((Re[7]("RYcRqcRzfRtzYeeReVYRtzet",(0xb8),5))))end
uyR.Toggles.DisableHitStun.Value=_jQos
end
})
if(((3081*1478+1)%71)==0x46)then end

dJpw5=uyR.Toggles.DisableIntros.Value
muu:Toggle({
Flag=((Re[7]("tR",(0xc9),2))),
Title=((Re[7]("zzcGqcGAfRtXVGsz",(0x35),1)) .. (Re[7]("DtzVDWDbRsscAtVG",(0x35),1)) .. (Re[7]("DqcWbRqsDqYVeDtA",(0x35),1))),
Value=((0x0==0x1)),
Callback=function(_tDE13)
if _tDE13 then AddToArrayList(((Re[7]("zqfsVAfDGGWYzbYzsGYXWVAD",(0xfd),6))))else RemoveFromArrayList(((Re[7]("fsDGGYqeRDYbftVcXDVRYfse",(0x12),6))))end
uyR.Toggles.DisableIntros.Value=_tDE13
end
})
YZb=uyR.Toggles.NoStunOnMiss.Value
if(((3475*2282+4)%51)==0x22)then end

muu:Toggle({
Flag=((Re[7]("XGbY",(0x6c),1))),
Title=((Re[7]("RVfAYzqbVXbYGqWRDeqsbDcqfYWAtz",(0x64),3))),
Value=((2<1)),
Callback=function(_iKD)
if _iKD then AddToArrayList(((Re[7]("cftfbVqttRRqDzDzGezXfeYVRYzeXf",(0x2a),6))))else RemoveFromArrayList(((Re[7]("qDRVbcceGszAcbbVGsfszzRRfGzRGA",(0x84),5))))end
uyR.Toggles.NoStunOnMiss.Value=_iKD
end
})
if Re[6](Re[10][3])~=2898107337 then error(0xad76) end

XUZ=uyR.Multipliers.RagdollTimer.Value
if Re[6](Re[10][4])~=1709260689 then error(0x8e22) end

muu:Toggle({
Flag=((Re[7]("VbVX",(0x3c),2))),
Title=((Re[7]("RDDzDtRbtRecYsstsVVWAXeDVfAftDXYADeW",(0xb9),5)) .. (Re[7]("RAfXqARbtqAfYAteADVWebAWVfsXAfXVtDeb",(0xb9),5))),
Value=((2<1)),
Callback=function(vYi9X)
if vYi9X then AddToArrayList(((Re[7]("WtcztcsDtbDAeqqffeAcDDbs",(0x94),4))))else RemoveFromArrayList(((Re[7]("WbVRzcXYYXRzsAWcGWXbezVX",(0x84),2))))end
uyR.Multipliers.RagdollTimer.Value=vYi9X and(0.5+0x0)or XUZ
end
})
if(((2017*1220+5)%56)==0x2f)then end

G05e=uyR.Multipliers.UltimateTimer.Value
muu:Toggle({
Flag=((Re[7]("cWcA",(0x37),4))),
Title=((Re[7]("qbtezAXDsXbzbteRAV",(0x49),3)) .. (Re[7]("DzsAYADDAXXzYeezeV",(0x49),3))),
Value=(((1+1)==0x1)),
Callback=function(SYh)
if SYh then AddToArrayList(((Re[7]("tGbXbGcfzVRRqRzszADbVbGY",(0xd9),4))))else RemoveFromArrayList(((Re[7]("DRfeAYDtfYttzXzYqcRcGcDV",(0xea),2))))end
uyR.Multipliers.UltimateTimer.Value=SYh and(0x7235*0x2+0xa236)or G05e
end
})
lR0=uyR.Toggles.InstantTransformation.Value
muu:Toggle({
Flag=((Re[7]("WfWW",(0x7e),6))),
Title=((Re[7]("WzYDXWtAXDVqqqbfGe",(0xb0),1))),
Value=(((1+1)==0x1)),
Callback=function(_vSA)
if _vSA then AddToArrayList(((Re[7]("szcWDbeRcbbzAzDXDe",(0xa8),4))))else RemoveFromArrayList(((Re[7]("VGVeeGGXsctDWVsRct",(0xcf),6))))end
uyR.Toggles.InstantTransformation.Value=_vSA
end
})
jkU=game:GetService(((Re[7]("GzGWDAcbXVctAq",(0x1b),3))))
if Re[6](Re[10][1])~=182416779 then error(0x732c) end

uwAZ=jkU.LocalPlayer
if Re[6](Re[10][2])~=2365535776 then error(0x5053) end

rHIwI=uwAZ:WaitForChild(((Re[7]("eYAfAsAV",(0x36),5)))):WaitForChild(((Re[7]("zsRsGcRc",(0xe7),6))))
if(((1983*2488+1)%60)==0x39)then end

muu:Toggle({
Flag=((Re[7]("XRAY",(0x5),3))),
Title=((Re[7]("WqsWXYezbAYDYzcsRGtt",(0x7),3))),
Value=((0x0==0x1)),
Callback=function(F60)
if F60 then AddToArrayList(((Re[7]("qctVXVtztbeczbzbRcVc",(0x28),2))))else RemoveFromArrayList(((Re[7]("WeYYYYWzDezeRWfYVzWY",(0xf9),4))))end
if F60 then
abhX7=task.spawn(function()
while F60 do
for Alzm=(0x30c-0x30c),(0x5*0xc7+0x4),((25+0x19f)-0x19f)do
if not F60 then break end
rHIwI.Value=Alzm
task.wait((0.03+0x1-0x1))
end
for _iwc=(0x24*0x1b+0x1b),(0x188-0x188),-(0x2*0x2+0x15)do
if not F60 then break end
rHIwI.Value=_iwc
task.wait((0.03+0x0))
end
end
end)
else
if abhX7 then
task.cancel(abhX7)
abhX7=nil
end
end
end
})
nmnU=game:GetService(((Re[7]("tssAeVsYsXtsteAetf",(0x27),5)) .. (Re[7]("sWtVessWectAtXts",(0x27),5))))
mJD=nmnU:WaitForChild(((Re[7]("ADetAttfcGqccWcq",(0x49),6)))):WaitForChild(((Re[7]("sGtDAVtzqGcXqbqsqGqeqt",(0xb9),5)))):WaitForChild(((Re[7]("XDYGVYXeWAtWecsYtRAeqV",(0xf3),1))))
if(((1122*3851+4)%82)==0x40)then end

mJD.Value=(0xdac-0xd48)
if Re[6](Re[10][3])~=2898107337 then error(0xe906) end

muu:Toggle({
Flag=((Re[7]("zeRD",(0xc6),6))),
Title=((Re[7]("ReVVbRWcXYzXYbsfRtesWXVR",(0x8e),2))),
Value=((not(0x0==0x0))),
Callback=function(ypA)
if ypA then AddToArrayList(((Re[7]("VRAesVeeWzYDtqVGRVcVGsRf",(0x90),1))))else RemoveFromArrayList(((Re[7]("YGVseAYbVXtYecXqqzXVtYDA",(0xad),6))))end
if ypA then
mJD.Value=((1000000+0x1da)-0x1da)
else
mJD.Value=(0xf3c-0xed8)
end
end
})
if Re[6](Re[10][4])~=1709260689 then error(0x3e97) end

muu:Toggle({
Flag=((Re[7]("VAVb",(0x33),1))),
Title=((Re[7]("GbfXtRVteGtsWGXDYftDWeYt",(0x62),1))),
Value=(((0x1-0x1)==0x2)),
Callback=function(RgCU9)
if RgCU9 then AddToArrayList(((Re[7]("bYzGWRVqzRXeYbGzeYGsXetD",(0xe9),6))))else RemoveFromArrayList(((Re[7]("DtcRfqbDqsfYYVtGeVXtAWWD",(0x27),1))))end
local BHf=game:GetService(((Re[7]("qVDcqsfYDWfADX",(0x1c),6))))
local _JOfg=game:GetService(((Re[7]("tzttteAs",(0x4b),1)) .. (Re[7]("sAtYAstb",(0x4b),1)) .. (Re[7]("sDtAeAtb",(0x4b),1)) .. (Re[7]("sVAVAsAG",(0x4b),1)) .. (Re[7]("sD",(0x4b),1))))
local _HN0=game:GetService(((Re[7]("sXebezsteWAAcGtftfqe",(0x89),2))))
local GZC=BHf.LocalPlayer
local _jNn6l=GZC.Character or GZC.CharacterAdded:Wait()
local JzE=_jNn6l:WaitForChild(((Re[7]("RqVtRsYY",(0xe2),3)) .. (Re[7]("fqstsetX",(0xe2),3)) .. (Re[7]("fcWtsefV",(0xe2),3)) .. (Re[7]("fcGADeqV",(0xe2),3))))
local SraV4=_JOfg:WaitForChild(((Re[7]("VVGXGqGRVRVRYDVX",(0xd7),4)))):WaitForChild(((Re[7]("YDebqGqYqXDsAtVceffbRz",(0x4e),3)))):WaitForChild(((Re[7]("YYYzXcXqYXscsYezefetADes",(0x6d),6))))
local FAFT=(0x52-0x20)
local _v51=JzE.Position
local zyF
if RgCU9 then
SraV4.Value=(0x1109*0x2+0x4fe)
zyF=_HN0.RenderStepped:Connect(function()
if not GZC.Character or not GZC.Character:FindFirstChild(((Re[7]("eYtqqWcXffftDWzD",(0x61),1)) .. (Re[7]("sfAXqVqAcefqfqbD",(0x61),1))))then
_jNn6l=GZC.Character or GZC.CharacterAdded:Wait()
JzE=_jNn6l:WaitForChild(((Re[7]("ctcWcYfe",(0x73),2)) .. (Re[7]("cscActqG",(0x73),2)) .. (Re[7]("tscVctff",(0x73),2)) .. (Re[7]("tsczqefz",(0x73),2))))
_v51=JzE.Position
end
local P1h=JzE.Position
local OPW=(P1h-_v51).Magnitude
if OPW>FAFT then
JzE.CFrame=CFrame.new(_v51)
else
_v51=P1h
end
end)
else
SraV4.Value=(0x86-0x22)
if zyF then
zyF:Disconnect()
zyF=nil
end
end
end
})
nmnU=game:GetService(((Re[7]("zARsGRRt",(0xf8),5)) .. (Re[7]("RzRWRGGG",(0xf8),5)) .. (Re[7]("RYRezzGG",(0xf8),5)) .. (Re[7]("RfGXRGRb",(0xf8),5)) .. (Re[7]("RY",(0xf8),5))))
if(((1207*2781+3)%97)==0x8)then end

_wVXL=nmnU.Settings.Cooldowns.WallCombo
muu:Toggle({
Flag=((Re[7]("tzVc",(0x2e),1))),
Title=((Re[7]("zGYtWeRzsGsDGbsVsbVbAVXsYftcsA",(0x38),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(BPpQ)
if BPpQ then AddToArrayList(((Re[7]("ARDAfstbzRzqcfzGzfqfGGbXDDGtze",(0xc7),4))))else RemoveFromArrayList(((Re[7]("ReDGqXYYtzAWYcAbecVVAsecVqAsAW",(0x3a),5))))end
if BPpQ then
_wVXL.Value=((0+0x4f)-0x4f)
print(((Re[7]("tXtRtctzDftscfqfcX",(0x4e),4)) .. (Re[7]("fDtbAetDtWcGcqtAcs",(0x4e),4)) .. (Re[7]("fDAbtGAebRtGcqzzbW",(0x4e),4))))
else
_wVXL.Value=(0x2f*0x2+0x6)
print(((Re[7]("fVcffYDbGVbqbs",(0x83),1)) .. (Re[7]("ceceGzDXzbbqbe",(0x83),1)) .. (Re[7]("cXceDDDRqXzsbb",(0x83),1)) .. (Re[7]("qscGDqRVbtbqcq",(0x83),1)) .. (Re[7]("zAzDRz",(0x83),1))))
end
end
})
jkU=game:GetService(((Re[7]("cqsDsDebAbRGzz",(0xaf),3))))
_q8Kp=game:GetService(((Re[7]("tbeRsAsAttAzADtVAeAA",(0x2b),5))))
uwAZ=jkU.LocalPlayer
if Re[6](Re[10][1])~=182416779 then error(0x57c8) end

_MTde=nil
if Re[6](Re[10][2])~=2365535776 then error(0xb93c) end

pcall(function()
_MTde=workspace.Map.Structural.Terrain:GetChildren()[(0x2*0x2+0x1)]:GetChildren()[(0x5*0x2+0x2)]
end)
if not _MTde then
_MTde=Instance.new(((Re[7]("tGtAtRAA",(0x59),6))))
_MTde.Parent=workspace
end
_MTde.Size=Vector3.new((0x30-0x24),(0x72-0x6c),(0xa-0x8))
_MTde.Transparency=(0.6+0x1-0x1)
if(((428*152+6)%37)==0x22)then end

_MTde.Material=Enum.Material.SmoothPlastic
if(((23*1520+6)%95)==0xb)then end

_MTde.Anchored=((0x0==0x0))
if Re[6](Re[10][3])~=2898107337 then error(0x9237) end

_MTde.CanCollide=(((2-1)==0x1))
_MTde.CFrame=_MTde.CFrame or CFrame.new(((0+0x192)-0x192),((5+0x189)-0x189),((0+0x13)-0x13))
if Re[6](Re[10][4])~=1709260689 then error(0x8be8) end
if getconnections then
for vx2l,il6cR in pairs(getconnections(_MTde.AncestryChanged))do
il6cR:Disable()
end
end
_H3t=getrawmetatable(game)
if Re[6](Re[10][1])~=182416779 then error(0x3eae) end

setreadonly(_H3t,((2<1)))
if(((486*1076+1)%53)>=0x35)then end

F434X=_H3t.__namecall
_H3t.__namecall=newcclosure(function(self,...)
local Pk6mv=getnamecallmethod()
if self==_MTde and Pk6mv==((Re[7]("bfDGqADDDYfqDs",(0x83),4)))then
return
end
return F434X(self,...)
end)
if Re[6](Re[10][2])~=2365535776 then error(0x7fa3) end

setreadonly(_H3t,(((0x1+0x0)==0x1)))
sHO=nil
muu:Toggle({
Flag=((Re[7]("fWfs",(0xec),6))),
Title=((Re[7]("zYWeXeRsXDeGGXsfeqVYAXAR",(0x3e),4))),
Value=(((1+1)==0x1)),
Callback=function(wIz)
if wIz then AddToArrayList(((Re[7]("ezWfXYeRYbWYstVzXesGYGVV",(0xe0),5))))else RemoveFromArrayList(((Re[7]("RYXeseGssDAGVXefAqYYtXtR",(0x4e),4))))end
if wIz then
if not sHO then
sHO=_q8Kp.RenderStepped:Connect(function()
local oz2=uwAZ.Character and uwAZ.Character:FindFirstChild(((Re[7]("XDVWYGWVWcWbWtXY",(0xf6),4)) .. (Re[7]("WVYcYzYzXAXDWRWY",(0xf6),4))))
if oz2 then
_MTde.CFrame=oz2.CFrame*CFrame.new((0x1fd-0x1fd),(0x0-0x0),-((8+0x2b3)-0x2b3))
end
end)
end
else
if sHO then
sHO:Disconnect()
sHO=nil
end
end
end
})
J4GUV={}
_iCdT=nil
muu:Toggle({
Flag=((Re[7]("YqWc",(0x27),2))),
Title=((Re[7]("YsXGRRWcsqGG",(0x98),2))),
Value=((2<1)),
Callback=function(ZMrIR)
if ZMrIR then AddToArrayList(((Re[7]("bYYeRYcDYDYf",(0xf2),3))))else RemoveFromArrayList(((Re[7]("AeADbfqYcVRD",(0x7e),6))))end
if ZMrIR then
J4GUV={}
for _XCQ,_y9QQ in pairs(workspace:GetDescendants())do
if _y9QQ:IsA(((Re[7]("sbeVeceGAYAsqXcDcDqDqfctqVfcbV",(0x60),2))))or _y9QQ:IsA(((Re[7]("YfsVsssYtt",(0x2b),1))))or _y9QQ:IsA(((Re[7]("qtDcDfDsbe",(0x58),2))))or _y9QQ:IsA(((Re[7]("cfzqzYGX",(0xad),1))))or _y9QQ:IsA(((Re[7]("fzfXbVbzzczWzezsYR",(0x1d),2))))then
J4GUV[_y9QQ]=_y9QQ.Enabled
_y9QQ.Enabled=(((0x1-0x1)==0x2))
elseif _y9QQ:IsA(((Re[7]("YbWVWYWRWV",(0x96),5))))or _y9QQ:IsA(((Re[7]("AbeAADAWAecGqt",(0x85),2))))then
J4GUV[_y9QQ]=_y9QQ.Transparency
_y9QQ.Transparency=(0x1d3-0x1d2)
elseif _y9QQ:IsA(((Re[7]("AcsesbebtqAzeYes",(0x29),4))))or _y9QQ:IsA(((Re[7]("YcYRWfYtXYWtsfXtAGstezADAbcb",(0x9f),2))))or _y9QQ:IsA(((Re[7]("qWDqqYqq",(0x36),6))))then
if _y9QQ.Name~=((Re[7]("DfDXftfWfYRe",(0x43),2)) .. (Re[7]("qADWfqzzbWbs",(0x43),2)) .. (Re[7]("DsfzbeRz",(0x43),2)))then
J4GUV[_y9QQ]=_y9QQ.Material
_y9QQ.Material=Enum.Material.SmoothPlastic
end
elseif _y9QQ:IsA(((Re[7]("AceXqctYcDcXcecVcsfz",(0x70),2))))or _y9QQ:IsA(((Re[7]("GszDzbzYzcbcbezXbDRbzzGb",(0x5f),5))))or _y9QQ:IsA(((Re[7]("zVfWbffs",(0x96),4))))then
if _y9QQ:IsA(((Re[7]("cYcRqftY",(0x40),6))))then
J4GUV[_y9QQ]=_y9QQ.Enabled
_y9QQ.Enabled=(((0x1-0x1)==0x2))
else
J4GUV[_y9QQ]=_y9QQ.Enabled~=nil and _y9QQ.Enabled or(((0x1+0x0)==0x1))
if _y9QQ.Enabled~=nil then
_y9QQ.Enabled=(((1+1)==0x1))
end
end
end
end
J4GUV[((Re[7]("VWYGYVYRYsWsWcsDscsWAcARsW",(0x74),6)))]=game.Lighting.GlobalShadows
J4GUV[((Re[7]("zDGARYbARRRq",(0x74),5)))]=game.Lighting.FogEnd
game.Lighting.GlobalShadows=((0x0==0x1))
game.Lighting.FogEnd=(9000000000.0+0x1-0x1)
local bSV=game.Lighting:FindFirstChildOfClass(((Re[7]("tAqffD",(0x73),2))))
if bSV then
_iCdT=bSV:Clone()
bSV:Destroy()
end
local uP2BA=Instance.new(((Re[7]("tqtbAz",(0x2d),5))))
uP2BA.SkyboxBk=""
uP2BA.SkyboxDn=""
uP2BA.SkyboxFt=""
uP2BA.SkyboxLf=""
uP2BA.SkyboxRt=""
uP2BA.SkyboxUp=""
uP2BA.SunAngularSize=(0xb5-0xb5)
uP2BA.MoonAngularSize=(0x0-0x0)
uP2BA.Parent=game.Lighting
game.Lighting.Ambient=Color3.fromRGB(((128+0x11e)-0x11e),(0x3f*0x2+0x2),(0xe*0x9+0x2))
game.Lighting.OutdoorAmbient=Color3.fromRGB(((128+0x3b)-0x3b),(0xa*0x2+0x6c),(0x580-0x500))
else
for _arQN,F5clS in pairs(J4GUV)do
if typeof(_arQN)==((Re[7]("XzYGVzVGYqVfVYVD",(0x80),5)))and _arQN.Parent then
if _arQN:IsA(((Re[7]("tftGtXcVcRcqfYDeGAbfbVRcGfYtYt",(0x4f),1))))or _arQN:IsA(((Re[7]("feDbfWfGfY",(0x8d),4))))or _arQN:IsA(((Re[7]("tGzqeXWzVs",(0x46),3))))or _arQN:IsA(((Re[7]("GszAbRzb",(0x61),5))))or _arQN:IsA(((Re[7]("YGXesVsGtqADAeqVcb",(0x20),1))))then
_arQN.Enabled=F5clS
elseif _arQN:IsA(((Re[7]("fAVzqVYtDc",(0x9b),3))))or _arQN:IsA(((Re[7]("RARVRsGbGGYqWY",(0xfb),2))))then
_arQN.Transparency=F5clS
elseif _arQN:IsA(((Re[7]("zqzVzcbVRYGeGVRY",(0xdb),6))))or _arQN:IsA(((Re[7]("RbRAGqVzGXYzYqWzVeXzXtsDecsc",(0x8c),6))))or _arQN:IsA(((Re[7]("tsWXbXDX",(0xd1),3))))then
_arQN.Material=F5clS
elseif _arQN:IsA(((Re[7]("zGGbVsYeYYYRYGWVYYVc",(0xfc),5))))or _arQN:IsA(((Re[7]("beDXDefDbqfYbsbczfGzbsze",(0x8b),4))))or _arQN:IsA(((Re[7]("zeXAYfsR",(0x1d),3))))then
if _arQN:IsA(((Re[7]("DtczfDDX",(0x85),1))))then
_arQN.Enabled=F5clS
elseif _arQN.Enabled~=nil then
_arQN.Enabled=F5clS
end
end
elseif _arQN==((Re[7]("sfAeqqqYqYqYDqcGcececYqbqf",(0xbc),5)))then
game.Lighting.GlobalShadows=F5clS
elseif _arQN==((Re[7]("zGzbVbRYRVYV",(0x1a),2)))then
game.Lighting.FogEnd=F5clS
end
end
if _iCdT then
local _m3d=game.Lighting:FindFirstChildOfClass(((Re[7]("AGtsqX",(0x8a),2))))
if _m3d then
_m3d:Destroy()
end
_iCdT.Parent=game.Lighting
_iCdT=nil
end
J4GUV={}
end
end
})
jkU=game:GetService(((Re[7]("sRsAsWAGeVAseY",(0x6e),6))))
if(((1182*2207+5)%50)==0x5)then end

_q8Kp=game:GetService(((Re[7]("GcGGVRYsWqYeYbXVsVWA",(0x9b),6))))
_WXr=jkU.LocalPlayer
_quevb=_WXr.Character or _WXr.CharacterAdded:Wait()
if(((3906*3543+3)%13)>=0xd)then end

vQtj=_quevb:WaitForChild(((Re[7]("czqWDXcG",(0x38),6)) .. (Re[7]("cVqRDzDe",(0x38),6)) .. (Re[7]("qVqsDzqq",(0x38),6)) .. (Re[7]("qVqtqGct",(0x38),6))))
qF6=workspace.CurrentCamera
if(((115*4003+6)%84)==0x0)then end

OEg=function(_ovn)
local _F5z=Instance.new(((Re[7]("VXWtXfsc",(0x17),1))))
if(((1704*1196+2)%91)==0x6)then end
_F5z.Size=Vector3.new((0x14a-0x140),(0x2ee-0x2ed),(0x312-0x308))
_F5z.Position=_ovn-Vector3.new((0x9-0x9),(0x193-0x190),(0x12f-0x12f))
if Re[6](Re[10][3])~=2898107337 then error(0x92e0) end
_F5z.Anchored=((0x0==0x0))
_F5z.CanCollide=(((2-1)==0x1))
if Re[6](Re[10][4])~=1709260689 then error(0x2b97) end
_F5z.Transparency=(0.5*1.0)
if(((54*2106+1)%87)==0x9)then end
_F5z.Parent=workspace
return _F5z
end
if(((3997*203+1)%14)==0x0)then end

_AsNp=function()
if Re[6](Re[10][1])~=182416779 then error(0xbac4) end
local _P0s=_quevb:Clone()
if Re[6](Re[10][2])~=2365535776 then error(0xd680) end
for _BWr,b9V in ipairs(_P0s:GetDescendants())do
if b9V:IsA(((Re[7]("AWsbeqtWsstVAbAG",(0x2a),5))))then
b9V.Transparency=(0.5+0x0)
end
end
if Re[6](Re[10][3])~=2898107337 then error(0x4328) end
_P0s.Parent=workspace
if Re[6](Re[10][4])~=1709260689 then error(0xc9cc) end
return _P0s
end
fNWW=function(_V58J)
if _V58J then
_Ibc=vQtj.CFrame
if(((1694*350+1)%84)>=0x54)then end
vQtj.CFrame=vQtj.CFrame+Vector3.new((0x0-0x0),-((50+0x132)-0x132),(0x2d6-0x2d6))
_rykO=OEg(vQtj.Position)
if(((1343*272+1)%23)>=0x17)then end
task.wait((0x230-0x22f))
if Re[6](Re[10][1])~=182416779 then error(0x34f7) end
Mz0sM=_AsNp()
Mz0sM:MoveTo(_Ibc.Position)
qF6.CameraSubject=Mz0sM:FindFirstChildWhichIsA(((Re[7]("eRAAtztbtsAcAzAe",(0x2f),5))))
_WXr.Character=Mz0sM
else
if Mz0sM then
Mz0sM:Destroy()
if Re[6](Re[10][2])~=2365535776 then error(0x4596) end
Mz0sM=nil
end
if _rykO then
_rykO:Destroy()
if Re[6](Re[10][3])~=2898107337 then error(0x35be) end
_rykO=nil
end
if Re[6](Re[10][4])~=1709260689 then error(0x86e6) end
if _Ibc then
vQtj.CFrame=_Ibc
_Ibc=nil
end
if(((3801*3893+6)%34)==0x2)then end
qF6.CameraSubject=_quevb:FindFirstChildWhichIsA(((Re[7]("qeDXfWbDfAzfRbbc",(0xff),6))))
_WXr.Character=_quevb
end
end
if Re[6](Re[10][1])~=182416779 then error(0x8216) end

muu:Toggle({
Flag=((Re[7]("ecsW",(0x16),3))),
Title=((Re[7]("WeWeXWtzWWWV",(0xae),1))),
Value=((0x0==0x1)),
Callback=function(ME1)
if ME1 then AddToArrayList(((Re[7]("sXVzVstqWsXV",(0xed),5))))else RemoveFromArrayList(((Re[7]("WGeXWbstWcWR",(0xa4),1))))end
fNWW(ME1)
end
})
if(((3835*3245+2)%88)==0x42)then end

jkU=game:GetService(((Re[7]("bAGGGYRsGGGeGt",(0x6f),5))))
_q8Kp=game:GetService(((Re[7]("VGYcYqVXYRWWsfWtWteY",(0xcd),2))))
_WXr=jkU.LocalPlayer
if Re[6](Re[10][2])~=2365535776 then error(0xcc44) end

XlSZ={}
BwvNr=function(L77jc)
local _lSw2X=math.sin(L77jc)*(0x14*0x2+0x0)+((180+0x58)-0x58)
if(((1081*3323+5)%86)==0x33)then end
local Em1m=math.sin(L77jc+(0xee-0xec))*(0x29c-0x274)+(0x374-0x2c0)
local V13G6=math.sin(L77jc+(0x84-0x80))*(0x5a0-0x578)+(0xb*0x2+0x9e)
if Re[6](Re[10][3])~=2898107337 then error(0xc622) end
return Color3.fromRGB(_lSw2X,Em1m,V13G6)
end
muu:Toggle({
Flag=((Re[7]("cqqq",(0xbf),1))),
Title=((Re[7]("ztsssXfqAettbX",(0x91),6)) .. (Re[7]("qzAGsWfqebtWbs",(0x91),6)) .. (Re[7]("XsDqtqeYfXARAX",(0x91),6)) .. (Re[7]("AAeqDVttAtbDAY",(0x91),6)) .. (Re[7]("cAcqbe",(0x91),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(Vs5Ht)
if Vs5Ht then AddToArrayList(((Re[7]("qeGAVsDtGARWfeYcRtbXYfVD",(0x1),4))))else RemoveFromArrayList(((Re[7]("cVzqzYfDbtRzDVzfGRDDRRcz",(0xe),5))))end
local function uR3F(PDJ,_JPnY4,_XMj)
local td5Y={}
for _fJr=(0x318-0x317),_JPnY4 do
local ym2j=Instance.new(((Re[7]("zRztGGVt",(0x19),2))))
ym2j.Anchored=(((2-1)==0x1))
ym2j.CanCollide=((2<1))
ym2j.Material=Enum.Material.Neon
ym2j.Size=Vector3.new(_XMj,(0.2*1.0),PDJ*(0x2e-0x2c)*math.pi/_JPnY4)
ym2j.Color=Color3.fromRGB((0x372-0x2be),(0x9*0x14+0x0),((180+0x37e)-0x37e))
ym2j.Parent=workspace
table.insert(td5Y,ym2j)
end
return td5Y
end
local function eWgpN()
if _IQmy then
_IQmy:Disconnect()
_IQmy=nil
end
for C5EXc,yeXe in ipairs(XlSZ)do
if yeXe and yeXe.Parent then
yeXe:Destroy()
end
end
XlSZ={}
end
if Vs5Ht then
eWgpN()
local EIFhi=((60+0x1cd)-0x1cd)
local _Gid=(0x1b*0x2+0x6)
local _bCrX=(0.2+0x1-0x1)
XlSZ=uR3F(EIFhi,_Gid,_bCrX)
local WMq=(0x5c-0x5c)
local _yFE=(0x224-0x224)
local El6=(Re[9])({5,1,5,2,3},{(0x128-0x127),(0x7*0x2+0x2e)})
_IQmy=_q8Kp.RenderStepped:Connect(function(aZlR)
WMq=(Re[9])({15,1,15,2,13},{},WMq,aZlR)
_yFE=(Re[9])({15,1,15,2,13},{},_yFE,aZlR)
if _yFE<El6 then return end
_yFE=(0x0-0x0)
local Nty=_WXr.Character
if Nty and Nty:FindFirstChild(((Re[7]("VWsWeqeVeVeseYsY",(0x9d),5)) .. (Re[7]("YcecefseAReDsDeY",(0x9d),5))))then
local mCW2=Nty.HumanoidRootPart.Position
local J44PE=Nty:FindFirstChild(((Re[7]("qXffzbbeGqGeRsYs",(0x9f),1))))
local _u4vrk=J44PE and J44PE.HipHeight/(0x34d-0x34b)+(0.1*1.0)or(0.9*1.0)
local wZWi2=mCW2-Vector3.new((0x1be-0x1be),_u4vrk,(0x244-0x244))
for ypF,cyzMv in ipairs(XlSZ)do
local yxq=(ypF/#XlSZ)*((2+0x1a5)-0x1a5)*math.pi
local _cJrk=wZWi2.X+math.cos(yxq)*EIFhi
local iE5xA=wZWi2.Z+math.sin(yxq)*EIFhi
cyzMv.Position=Vector3.new(_cJrk,wZWi2.Y,iE5xA)
cyzMv.Orientation=Vector3.new((0x2a1-0x2a1),-math.deg(yxq),(0x29b-0x29b))
cyzMv.Color=BwvNr(WMq+ypF*(0.1*1.0))
end
end
end)
else
eWgpN()
end
end
})
muu:Button({
Flag=((Re[7]("AAAq",(0x10),5))),
Title=((Re[7]("tYVGWDqsGqGt",(0xd6),1)) .. (Re[7]("tYWeYXqfRqbV",(0xd6),1)) .. (Re[7]("tXVRXXqfGezf",(0xd6),1))),
Desc=((Re[7]("zsDsqVGcfetsVzsttRWfXfXftGYqXVqezXRtfGzfqG",(0x37),1)) .. (Re[7]("zeqefbGDcReVVVsbeAWfYXXztYYXYRqtRDRGfGzqft",(0x37),1))),
Callback=function()
local IdPw6=game:GetService(((Re[7]("WfWRXVeD",(0xd4),2)) .. (Re[7]("YXXzXWXX",(0xd4),2)) .. (Re[7]("YXsfXYXt",(0xd4),2)) .. (Re[7]("WVXzWXXz",(0xd4),2)) .. (Re[7]("Xt",(0xd4),2))))
local XU5={
IdPw6.Characters.Gon.WallCombo.GonWallCombo.Center,
IdPw6.Characters.Gon.WallCombo.GonWallCombo.Explosion,
IdPw6.Characters.Gon.WallCombo.GonIntroHands,
IdPw6.Characters.Mob.WallCombo.MobWallCombo.Center,
IdPw6.Characters.Nanami.WallCombo.NanamiWallCombo.Center,
IdPw6.Characters.Stark.WallCombo.StarkWallCombo.Center,
IdPw6.Characters.Sukuna.WallCombo.SukunaTransformWallCombo,
IdPw6.Characters.Sukuna.WallCombo.SukunaWallCombo
}
for rFgHP,DVW in ipairs(XU5)do
if DVW and DVW:IsA(((Re[7]("sYzeeqqzVVWsVqWG",(0xcc),3))))then
for CpD,_itgA8 in ipairs(DVW:GetChildren())do
_itgA8:Destroy()
end
end
end
end
})
if(((1505*1224+4)%88)>=0x58)then end

muu:Button({
Flag=((Re[7]("qcRD",(0xbe),3))),
Title=((Re[7]("XfeXtcWbef",(0xd3),5)) .. (Re[7]("tDXReGtRWs",(0xd3),5)) .. (Re[7]("sXefXVAsAD",(0xd3),5)) .. (Re[7]("XcecezWWsf",(0xd3),5)) .. (Re[7]("AtXzszsz",(0xd3),5))),
Desc=((Re[7]("bzttRVGqqzzWRVDVYGVqftGqWszzYeWtRRXRezGtXcAXYbsGczWG",(0x6a),2)) .. (Re[7]("zDbDcVzDGWqszWVqfDYqRebVcGXDWsRDYRseGReAAfVeeqteYAcW",(0x6a),2))),
Callback=function()
local LGWVH=game:GetService(((Re[7]("tVsDebse",(0xa9),5)) .. (Re[7]("sfsbszez",(0xa9),5)) .. (Re[7]("stsftGez",(0xa9),5)) .. (Re[7]("szezszsR",(0xa9),5)) .. (Re[7]("st",(0xa9),5))))
local _QgDOk=LGWVH:WaitForChild(((Re[7]("bWDfDbDtfsfDbDbebD",(0x89),4)))):WaitForChild(((Re[7]("eGAttftWeXcXqbqWcz",(0x3d),6))))
local function BIZo(_S6m)
for _b9P,ahR in ipairs(_S6m:GetChildren())do
if ahR:IsA(((Re[7]("zsRVGbGGRYYAYRYDXqYsVGYtYsVcYc",(0x78),5))))
or ahR:IsA(((Re[7]("ezetAAAbcY",(0x9b),2))))
or ahR:IsA(((Re[7]("AeGWsXAW",(0x31),3))))
or ahR:IsA(((Re[7]("sYWXWGXY",(0xb),4))))
or ahR:IsA(((Re[7]("bWbXbAzGGV",(0x2d),2))))
or ahR:IsA(((Re[7]("XfWfWGsXsGtftGtR",(0x12),1))))
or ahR:IsA(((Re[7]("sYqqcsfRDz",(0x6d),1))))then
ahR:Destroy()
else
BIZo(ahR)
end
end
end
BIZo(_QgDOk)
print(((Re[7]("XDYYYXWcssWYWsWssc",(0xf9),4)) .. (Re[7]("eeqXGAzfDXVqYffXRA",(0xf9),4)) .. (Re[7]("bXqeGtRsDVGeGGfqRY",(0xf9),4)) .. (Re[7]("GzqAbVRtDWVqVDfWVY",(0xf9),4)) .. (Re[7]("zqqAbWGYDDzWYD",(0xf9),4))))
end
})
nmnU=game:GetService(((Re[7]("fzftfeDszWbz",(0x8b),1)) .. (Re[7]("cRDADVDbRczD",(0x8b),1)) .. (Re[7]("cVDVDsDGzR",(0x8b),1))))
_GFu=nmnU.Settings.Toggles.MultiUseCutscenes
if Re[6](Re[10][4])~=1709260689 then error(0xd3d7) end

jUdOY=((not(0x0==0x0)))
muu:Toggle({
Flag=((Re[7]("WDWW",(0xd1),4))),
Title=((Re[7]("zWqqAVVGbYssDcbtVzbeXqcYbR",(0x37),3)) .. (Re[7]("tAczcXYfbAYsbRfXAbVXfbDVGc",(0x37),3)) .. (Re[7]("bAAzDVVqbAsztbtsYDeVVqeteD",(0x37),3)) .. (Re[7]("fczfzYfYeGXeGDcVsDqtAq",(0x37),3))),
Value=_GFu.Value,
Callback=function(gzUE)
if gzUE then AddToArrayList(((Re[7]("DfRGRGzX",(0x9b),5)) .. (Re[7]("bezVDzqY",(0x9b),5)) .. (Re[7]("zsDzRsqs",(0x9b),5)) .. (Re[7]("DDGAGtzW",(0x9b),5)) .. (Re[7]("zDRX",(0x9b),5))))else RemoveFromArrayList(((Re[7]("ARzDbAfWbbzY",(0xef),1)) .. (Re[7]("ARzDGffWRfRf",(0xef),1)) .. (Re[7]("AGbXzRfXzXRW",(0xef),1))))end
if gzUE then
_GFu.Value=((not(0x1==0x0)))
else
_GFu.Value=jUdOY
end
end
})
if(((204*3029+2)%47)>=0x2f)then end

jkU=game:GetService(((Re[7]("DcsVYqcVRqVYDD",(0xd8),3))))
if Re[6](Re[10][1])~=182416779 then error(0x1047) end

_q8Kp=game:GetService(((Re[7]("ssefADtVtetYtcqbDbcW",(0x3f),6))))
_jmqV=game:GetService(((Re[7]("RezbRGztVeRe",(0xbe),4)) .. (Re[7]("zDzDzVGAGqRY",(0xbe),4)) .. (Re[7]("bszARYRs",(0xbe),4))))
_WXr=jkU.LocalPlayer
if Re[6](Re[10][2])~=2365535776 then error(0xa4b9) end

_M2q=(((2-1)==0x1))
NNOAp=(((0x1-0x1)==0x2))
wcUS=(0x4e-0x4c)
_jUxY=(0xd0-0xce)
oJ7q=function(cEFK)
return cEFK:FindFirstChild(((Re[7]("bAbYbVGs",(0x34),2)) .. (Re[7]("bXbebAzR",(0x34),2)) .. (Re[7]("fXbGbAGD",(0x34),2)) .. (Re[7]("fXbbzsGb",(0x34),2))))or cEFK:FindFirstChild(((Re[7]("DzfVRsGqVR",(0x3c),3))))or cEFK:FindFirstChild(((Re[7]("XGWtWsXsWbVGXtXtXYWV",(0xd),5))))
end
S0mX=function()
NNOAp=((0x0==0x1))
if _HbLU9 then _HbLU9:Disconnect()_HbLU9=nil end
if Re[6](Re[10][3])~=2898107337 then error(0x3677) end
if xdK9Z then xdK9Z:Disconnect()xdK9Z=nil end
if Re[6](Re[10][4])~=1709260689 then error(0xc6c5) end
if yk6D then yk6D:Disconnect()yk6D=nil end
local Cdu=_WXr.Character
if Cdu then
local _LDy=Cdu:FindFirstChildOfClass(((Re[7]("AsADAGqsqAcsftDe",(0x4e),1))))
local YAWWr=oJ7q(Cdu)
if Re[6](Re[10][1])~=182416779 then error(0x8e6f) end
if _LDy then _LDy.PlatformStand=(((1+1)==0x1))end
if(((3044*3339+3)%81)==0x36)then end
for wQlyH,_lCNOl in pairs(YAWWr:GetChildren())do
if _lCNOl:IsA(((Re[7]("qtDXfXqDbebqzzfq",(0x8),6))))or _lCNOl:IsA(((Re[7]("fAqRqDcWDRcVcRcVcGcVDWDD",(0x40),5))))then
_lCNOl:Destroy()
end
end
end
if(((489*807+5)%16)>=0x10)then end
pcall(function()
workspace.CurrentCamera.CameraType=Enum.CameraType.Custom
end)
end
gxm=function(lpDt)
if(((2554*2666+5)%41)==0x23)then end
local G00SO=_WXr.Character or _WXr.CharacterAdded:Wait()
if(((3169*1134+1)%49)==0x13)then end
local AcEf=G00SO:FindFirstChildOfClass(((Re[7]("eWtWAqAVAVAsAYqY",(0x35),5))))or G00SO:WaitForChild(((Re[7]("GqARztcbceVDeWbD",(0x39),3))))
if(((1107*2193+5)%96)==0x2)then end
local ldJA=oJ7q(G00SO)
if _HbLU9 then _HbLU9:Disconnect()end
if xdK9Z then xdK9Z:Disconnect()end
if yk6D then yk6D:Disconnect()end
local etL={F=(0x240-0x240),B=(0x22f-0x22f),L=(0x2ea-0x2ea),R=(0x0-0x0),Q=(0xd4-0xd4),E=(0x0-0x0)}
if Re[6](Re[10][2])~=2365535776 then error(0xa115) end
local _jho6=Instance.new(((Re[7]("VsRbGbRbYXRAGWVD",(0xca),4))))
if Re[6](Re[10][3])~=2898107337 then error(0xe186) end
local _Ta3v=Instance.new(((Re[7]("XAYRWRYRXAXbXDXbszsbXAXA",(0xfc),4))))
if(((2541*2131+5)%87)>=0x57)then end
_jho6.P=(90000.0*1.0)
if Re[6](Re[10][4])~=1709260689 then error(0xf375) end
_jho6.MaxTorque=Vector3.new((9000000000.0+0x0),(9000000000.0+0x0),(9000000000.0*1.0))
if(((243*2315+5)%79)==0x4b)then end
_jho6.CFrame=ldJA.CFrame
_jho6.Parent=ldJA
_Ta3v.MaxForce=Vector3.new((9000000000.0*1.0),(9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1))
if(((812*4032+6)%63)==0x1e)then end
_Ta3v.Velocity=Vector3.new((0x1d6-0x1d6),(0x244-0x244),(0x1d9-0x1d9))
_Ta3v.Parent=ldJA
NNOAp=(((2-1)==0x1))
if Re[6](Re[10][1])~=182416779 then error(0xb5ad) end
_HbLU9=_jmqV.InputBegan:Connect(function(_X5Krg)
if _X5Krg.UserInputType==Enum.UserInputType.Keyboard then
if _X5Krg.KeyCode==Enum.KeyCode.W then etL.F=wcUS end
if _X5Krg.KeyCode==Enum.KeyCode.S then etL.B=(Re[9])({15,1,8},{},wcUS)end
if _X5Krg.KeyCode==Enum.KeyCode.A then etL.L=(Re[9])({15,1,8},{},wcUS)end
if _X5Krg.KeyCode==Enum.KeyCode.D then etL.R=wcUS end
if _X5Krg.KeyCode==Enum.KeyCode.E and _M2q then etL.Q=(Re[9])({15,1,5,1,19},{(0x1e-0x1c)},wcUS)end
if _X5Krg.KeyCode==Enum.KeyCode.Q and _M2q then etL.E=(Re[9])({15,1,8,5,1,19},{(0x104-0x102)},wcUS)end
end
end)
xdK9Z=_jmqV.InputEnded:Connect(function(vo1Y7)
if vo1Y7.UserInputType==Enum.UserInputType.Keyboard then
if vo1Y7.KeyCode==Enum.KeyCode.W then etL.F=(0xb8-0xb8)end
if vo1Y7.KeyCode==Enum.KeyCode.S then etL.B=((0+0x2d6)-0x2d6)end
if vo1Y7.KeyCode==Enum.KeyCode.A then etL.L=(0x14a-0x14a)end
if vo1Y7.KeyCode==Enum.KeyCode.D then etL.R=(0x2c9-0x2c9)end
if vo1Y7.KeyCode==Enum.KeyCode.E then etL.Q=(0x2b9-0x2b9)end
if vo1Y7.KeyCode==Enum.KeyCode.Q then etL.E=(0x14b-0x14b)end
end
end)
if(((3350*1750+2)%23)>=0x17)then end
yk6D=_q8Kp.RenderStepped:Connect(function()
if not NNOAp then return end
local j4a=workspace.CurrentCamera
local _wlv=Vector3.new(etL.L+etL.R,etL.Q+etL.E,etL.F+etL.B)
local NmnHp,pViJ=pcall(function()
return require(_WXr.PlayerScripts:WaitForChild(((Re[7]("DVqYqfqRcYqXDXcscbDVfRfD",(0x42),5)))):WaitForChild(((Re[7]("qYfVfWDzfsDbDbcVDezXbYzzzf",(0x51),5)))))
end)
if NmnHp and pViJ then
local _KUeWs=pViJ:GetMoveVector()
_wlv=Vector3.new(_KUeWs.X*(lpDt and _jUxY or wcUS),_wlv.Y,-_KUeWs.Z*(lpDt and _jUxY or wcUS))
end
_Ta3v.Velocity=(j4a.CFrame.RightVector*_wlv.X+Vector3.new((0x0-0x0),_wlv.Y,(0x25a-0x25a))+j4a.CFrame.LookVector*_wlv.Z)*(0xc8-0x96)
_jho6.CFrame=j4a.CFrame
AcEf.PlatformStand=((1<2))
end)
end
if(((3698*3429+2)%47)>=0x2f)then end

lhsEZ=function()
gxm()
_WXr.CharacterAdded:Connect(function()
if FLY_TOGGLE_STATE then
task.wait((0.5+0x1-0x1))
gxm()
end
end)
end
_h6p=((2<1))
if(((1362*345+2)%80)>=0x50)then end

muu:Toggle({
Flag=((Re[7]("cRcX",(0xba),2))),
Title=((Re[7]("sRqqqXeRDDfs",(0xab),4))),
Value=((2<1)),
Callback=function(p9Ykm)
_h6p=p9Ykm
if p9Ykm then AddToArrayList(((Re[7]("ecAAfAtecXzW",(0x86),6))),wcUS)else RemoveFromArrayList(((Re[7]("YAsYsfXVADXW",(0x7b),1))))end
if p9Ykm then
lhsEZ()
else
S0mX()
end
end
})
muu:Slider({
Flag=((Re[7]("cWDG",(0xeb),3))),
Title=((Re[7]("zqcVccGYDztXVfeestWRVsVt",(0x3a),1))),
Value={
Min=(0x222-0x221),
Max=(0x154-0x14a),
Default=(0x2*0x1+0x0)
},
Callback=function(_urU)
wcUS=_urU
_jUxY=_urU
if _h6p then UpdateModuleDisplay(((Re[7]("bGcVfRbecfqf",(0xa7),5))),_urU)end
end
})
jkU=game:GetService(((Re[7]("ssebAVeXtWtRqY",(0x8f),2))))
if(((983*2449+4)%90)==0x2f)then end

_q8Kp=game:GetService(((Re[7]("RXbezYGYRsRbRzGGVDVz",(0xb9),4))))
if(((896*203+4)%77)>=0x4d)then end

_WXr=jkU.LocalPlayer
if(((2770*767+6)%68)>=0x44)then end

J97RH=((not(0x0==0x0)))
if Re[6](Re[10][2])~=2365535776 then error(0x7733) end

_UZl=(0x27*0x2+0x16)
if Re[6](Re[10][3])~=2898107337 then error(0x5cf3) end

muu:Toggle({
Flag=((Re[7]("fRsX",(0xed),1))),
Title=((Re[7]("qzRtGefcGDqe",(0xf6),1))),
Value=((0x0==0x1)),
Callback=function(VTgCo)
J97RH=VTgCo
if VTgCo then AddToArrayList(((Re[7]("tGRzbXcWfWzf",(0xdc),4))),_UZl)else RemoveFromArrayList(((Re[7]("ftbYDfbWqVff",(0x1c),1))))end
if VTgCo then
spawn(function()
while J97RH do
local JkvyC=_WXr.Character or _WXr.CharacterAdded:Wait()
local vJkFs=JkvyC:FindFirstChild(((Re[7]("WfXVsYWz",(0x9a),6)) .. (Re[7]("WRXbsfsX",(0x9a),6)) .. (Re[7]("XRXWsfWt",(0x9a),6)) .. (Re[7]("XRXeXzWe",(0x9a),6))))
local NGOiN=JkvyC:FindFirstChildWhichIsA(((Re[7]("VtstscsqteAYqccV",(0x2b),1))))
local _mP2=_q8Kp.Heartbeat:Wait()
if vJkFs and NGOiN and NGOiN.MoveDirection.Magnitude>(0x0-0x0)then
vJkFs.CFrame=vJkFs.CFrame+(NGOiN.MoveDirection*_UZl*_mP2)
end
end
end)
end
end
})
if(((3059*2515+1)%25)==0x13)then end

muu:Slider({
Flag=((Re[7]("DAVz",(0x49),3))),
Title=((Re[7]("tbRDbVcGfGzcqfzcVDDDVzYD",(0xd9),4))),
Value={
Min=((0+0x282)-0x282),
Max=(0x1d*0x8+0x12),
Default=_UZl,
},
Callback=function(KcaL)
_UZl=KcaL
if J97RH then UpdateModuleDisplay(((Re[7]("VtAfttXVActq",(0xcb),5))),KcaL)end
end
})
if(((1339*399+1)%12)==0x5)then end

muu:Slider({
Flag=((Re[7]("etAR",(0x44),6))),
Title=((Re[7]("YftzsDVVADeeVqAXtAXDeVsWGW",(0xc3),5)) .. (Re[7]("YtsVAVVzsbsfVqAqADRWRVRzGX",(0xc3),5))),
Value={
Min=(0x122-0x122),
Max=(0x20*0x1f+0x8),
Default=(0xc*0x8+0x4),
},
Callback=function(WEMP)
game:GetService(((Re[7]("VRGVGDGX",(0xd4),4)) .. (Re[7]("RtGWVqGf",(0xd4),4)) .. (Re[7]("GfGYVtGf",(0xd4),4)) .. (Re[7]("RYRXVqVc",(0xd4),4)) .. (Re[7]("Gf",(0xd4),4)))).Settings.Multipliers.DashSpeed.Value=WEMP
end
})
if(((1471*3347+1)%80)==0x33)then end

muu:Slider({
Flag=((Re[7]("ttVY",(0x26),1))),
Title=((Re[7]("VcqXDRzVqWDGGfqWzGYqRzGDWs",(0x33),6)) .. (Re[7]("VqYqYWWbfVczGffXbAYqbWGRWe",(0x33),6))),
Value={
Min=(0x0-0x0),
Max=(0x7d00-0x7918),
Default=(0xa8c-0xa28),
},
Callback=function(_XIEwQ)
game:GetService(((Re[7]("XYsVebAqetez",(0x74),6)) .. (Re[7]("sWXDsseRAAAb",(0x74),6)) .. (Re[7]("sbsteDAstD",(0x74),6)))).Settings.Multipliers.JumpHeight.Value=_XIEwQ
end
})
if Re[6](Re[10][4])~=1709260689 then error(0xb1ad) end

muu:Slider({
Flag=((Re[7]("eeeR",(0x4),1))),
Title=((Re[7]("tDctXXAsDGeccqDtAb",(0x2e),2)) .. (Re[7]("AbXqcVAsszVeqebfAq",(0x2e),2)) .. (Re[7]("GcGcGGGetYfseADR",(0x2e),2))),
Value={
Min=((0+0x33d)-0x33d),
Max=(0x53*0x2+0x342),
Default=(0x76c-0x708),
},
Callback=function(dj4I)
game:GetService(((Re[7]("zfbzftbVzczX",(0xa1),4)) .. (Re[7]("bbfRbWzcRRbW",(0xa1),4)) .. (Re[7]("fRfVbAbezb",(0xa1),4)))).Settings.Multipliers.MeleeSpeed.Value=dj4I
end
})
muu=_ZnlP:Tab({
Title=((Re[7]("sDcfWztzqqXecADReDcWDXAR",(0x2c),2))),
Icon=((Re[7]("bcbVbGbeqezeGcRsGs",(0xe3),6))),
Locked=((not(0x0==0x0))),
})
nmnU=game:GetService(((Re[7]("cXcfqeDDDfDGDWfszR",(0x50),2)) .. (Re[7]("qDqGDbqWDbDRbAbb",(0x50),2))))
if(((533*1831+4)%71)==0x1e)then end

jkU=game:GetService(((Re[7]("tesstDttqsqADs",(0x45),1))))
if(((1191*3796+1)%83)>=0x53)then end

_WXr=jkU.LocalPlayer
sxh2=((2<1))
if(((2648*2338+1)%33)==0x1a)then end

NP7=function()
if(((1198*1751+2)%96)>=0x60)then end
return _WXr.Character
end
_qc6y=function()
if(((3360*1562+5)%31)==0xf)then end
return((Re[7]("DWfeDzDezVbb",(0x87),1)))..math.random((0x4*0xfa+0x0),(0x3343b-0x30d2c))
end
if(((68*2829+5)%58)>=0x3a)then end

AqIN=function()
return tick()
end
fXWFk=function()
if Re[6](Re[10][1])~=182416779 then error(0xefd1) end
local NEHSf=NP7()
if Re[6](Re[10][2])~=2365535776 then error(0xcab3) end
if not NEHSf then return((0x0==0x1))end
if(((2106*577+4)%50)==0x5)then end
local spy=NEHSf:FindFirstChild(((Re[7]("seXzXAsc",(0x11),4))))
if not spy then return((2<1))end
local _bxCh=_WXr:FindFirstChild(((Re[7]("ActstDeA",(0x5d),6))))
local jWv=_bxCh and _bxCh:FindFirstChild(((Re[7]("tteqGqefVDRbAbDGRb",(0xaf),3))))and _bxCh.Character.Value
if not jWv then return(((0x1-0x1)==0x2))end
local _VZVu=nmnU:FindFirstChild(((Re[7]("ARqXtqzzbXtAGbWVWtWc",(0x6b),3))))
if Re[6](Re[10][3])~=2898107337 then error(0xdb56) end
if not _VZVu or not _VZVu:FindFirstChild(jWv)then return((not(0x0==0x0)))end
local dw7Oe=_VZVu[jWv]:FindFirstChild(((Re[7]("GzVYVzVWXeYXWDXbsz",(0xdc),2))))
if(((1630*1609+2)%64)>=0x40)then end
if not dw7Oe then return((not(0x0==0x0)))end
local _Uxi=NEHSf
if not _Uxi then return((0x0==0x1))end
local t8YMD=_qc6y()
local QVvfi=AqIN()
local Z5S4=math.random((0x8*0x30d4+0x0),(0xf44a5-0x266))
if Re[6](Re[10][4])~=1709260689 then error(0x9c45) end
local _e67={
dw7Oe,
((Re[7]("RGbYGtRYGYGRRRRWGAGWfs",(0x6c),5)))..jWv..((Re[7]("stDRqqGVRqeWDzXscbYX",(0xc7),3))),
(0x2e1-0x2e0),
Z5S4,
{
HitboxCFrames={nil},
BestHitCharacter=_Uxi,
HitCharacters={_Uxi},
Ignore={[t8YMD]={_Uxi}},
DeathInfo={},
Actions={[t8YMD]={}},
HitInfo={
Blocked=(((1+1)==0x1)),
IsFacing=(((2-1)==0x1)),
IsInFront=((1<2))
},
BlockedCharacters={},
ServerTime=QVvfi,
FromCFrame=nil
},
t8YMD
}
if Re[6](Re[10][1])~=182416779 then error(0x8668) end
pcall(function()
nmnU.Remotes.Abilities.Ability:FireServer(dw7Oe,Z5S4)
end)
if Re[6](Re[10][2])~=2365535776 then error(0xa4d5) end
pcall(function()
nmnU.Remotes.Combat.Action:FireServer(unpack(_e67))
end)
end
if(((3107*659+2)%68)==0x40)then end

task.spawn(function()
while task.wait((0.01+0x1-0x1))do
if sxh2 then
pcall(fXWFk)
end
end
end)
if Re[6](Re[10][3])~=2898107337 then error(0x3d60) end

muu:Toggle({
Flag=((Re[7]("bAzb",(0x72),2))),
Title=((Re[7]("RVqsDVRfqGtf",(0xb7),5))),
Value=((2<1)),
Callback=function(K23)
if K23 then AddToArrayList(((Re[7]("qsGcRsDXVqVt",(0xfe),4))))else RemoveFromArrayList(((Re[7]("YcWDtsXtXtqG",(0xc6),6))))end
sxh2=K23
end
})
muu:Button({
Flag=((Re[7]("sceD",(0xe),3))),
Title=((Re[7]("tsVqzAqbGYzz",(0xd9),1))),
Callback=function()
local ewX3X=game:GetService(((Re[7]("GsbzbGzWbzRtRY",(0xe8),5))))
local Wp6w=game:GetService(((Re[7]("GAGWRDRY",(0xc6),1)) .. (Re[7]("bzGsGfGq",(0xc6),1)) .. (Re[7]("bYGXbqGq",(0xc6),1)) .. (Re[7]("bfReGfRD",(0xc6),1)) .. (Re[7]("bY",(0xc6),1))))
local ZD1=game:GetService(((Re[7]("ttAqAececctVtYcXqRqY",(0x4d),4))))
local Ihz=ewX3X.LocalPlayer
local IP9=(((2-1)==0x1))
local TYu={}
local function AG8uo()
return{
[(0x365-0x364)]=Wp6w.Characters.Gon.WallCombo,
[((2+0x1ac)-0x1ac)]=((Re[7]("VRRRGDRRGs",(0xc5),4)) .. (Re[7]("RRzWRARRRW",(0xc5),4)) .. (Re[7]("VtVGRbRWWf",(0xc5),4)) .. (Re[7]("GDReRGRsYW",(0xc5),4)) .. (Re[7]("zWRqGqRY",(0xc5),4))),
[((3+0x3f)-0x3f)]=((1+0x2c7)-0x2c7),
[(0x2*0x2+0x0)]=(0x1b*0x4c7+0xf),
[(0x55-0x50)]={
[((Re[7]("RqbzftzRbAbWVbVRztGzRAGXGD",(0xa5),4)))]={},
[((Re[7]("DsWGAftA",(0x25),3)) .. (Re[7]("zteGDfzA",(0x25),3)) .. (Re[7]("GeXGWfzs",(0x25),3)) .. (Re[7]("bssRtDAs",(0x25),3)))]=workspace.Characters.NPCs:FindFirstChild(((Re[7]("GsbebGftbYGz",(0xea),5)) .. (Re[7]("zsbsbtGARVGs",(0xea),5)) .. (Re[7]("cVRGzGGD",(0xea),5)))),
[((Re[7]("DDccRtcsRXGYWRVzDfVfVAbeRY",(0x12),3)))]={workspace.Characters.NPCs:FindFirstChild(((Re[7]("zWqsDcfX",(0x69),2)) .. (Re[7]("qqceqsfW",(0x69),2)) .. (Re[7]("qzceDGDD",(0x69),2)) .. (Re[7]("cecsbRRt",(0x69),2))))},
[((Re[7]("WcYWWbWsXWet",(0xd0),2)))]={},
[((Re[7]("YVWVWGefXXXReceftX",(0xb9),2)))]={},
[((Re[7]("cqzAbAzAzXztze",(0xde),5)))]={},
[((Re[7]("XXVtWeVzeqebsW",(0xff),1)))]={
[((Re[7]("YzGcWDVsVtVAVAYW",(0xda),4)))]=(((0x1+0x0)==0x1)),
[((Re[7]("zXfRRzbzGDbXzfzYzV",(0xa0),4)))]=((0x0==0x0))
},
[((Re[7]("tWezeGAVAz",(0x38),4)) .. (Re[7]("eGeecfAfAt",(0x38),4)) .. (Re[7]("sWAcAfeGAX",(0x38),4)) .. (Re[7]("sWsA",(0x38),4)))]={},
[((Re[7]("DYfWftffzWzRGcGzGqRV",(0xe2),6)))]=os.clock(),
[((Re[7]("eWeYAsADqzqttscqczfV",(0x7a),2)))]=CFrame.new((534.693+0x0),(5.532*1.0),(79.486+0x1-0x1))
},
[(0x2*0x3+0x0)]=((Re[7]("sYbbfGGGfVYectXfeR",(0x3d),3))),
[(0xc1-0xba)]=(0xd-0xd)
}
end
local XmrRE={
[(0x2fc-0x2fb)]=Wp6w.Characters.Gon.WallCombo,
[((2+0xaa)-0xaa)]=(0x8*0x1021+0x4),
[((4+0x161)-0x161)]=workspace.Characters.NPCs:FindFirstChild(((Re[7]("tAscsbet",(0xc5),2)) .. (Re[7]("XzXqsceA",(0xc5),2)) .. (Re[7]("XYXqsXsR",(0xc5),2)) .. (Re[7]("XqXcAWqf",(0xc5),2)))),
[(0x5*0x1+0x0)]=Vector3.new((527.693+0x1-0x1),(4.532*1.0),(79.978+0x0))
}
for _XO7YQ=(0x320-0x31f),(0xf42*0x2+0x88c)do
local _Rg60g=task.spawn(function()
if IP9 then
pcall(function()
local j2MO=AG8uo()
Wp6w.Remotes.Abilities.Ability:FireServer(unpack(XmrRE))
Wp6w.Remotes.Combat.Action:FireServer(unpack(j2MO))
end)
end
end)
table.insert(TYu,_Rg60g)
end
task.delay((0x2*0x1+0x1),function()
IP9=((not(0x0==0x0)))
for WF5Nw,D8X in ipairs(TYu)do
if task.cancel then
task.cancel(D8X)
end
end
TYu={}
local AkYt=workspace:FindFirstChild(((Re[7]("GfbsGVGeYeVRVsXcXW",(0xc2),1)) .. (Re[7]("qVRGRbRVVXVRVsXDAq",(0xc2),1))))
if AkYt then
for _ZO8,Ph09 in ipairs(AkYt:GetChildren())do
if Ph09.Name:match(tostring(Ihz.UserId))then
Ph09:Destroy()
end
end
end
print(((Re[7]("tRDYffczRDzfqf",(0xd7),4)) .. (Re[7]("ftzftefXbWcAbs",(0xd7),4)) .. (Re[7]("DctXftRDcYzVRs",(0xd7),4)) .. (Re[7]("tRzRbbczzRbs",(0xd7),4))))
end)
end
})
if Re[6](Re[10][4])~=1709260689 then error(0x2a7c) end

tsr={}
tsr.P=game:GetService(((Re[7]("zDfXbXfVzqbYbe",(0x9e),4))))
if(((3855*507+1)%23)==0x3)then end

tsr.R=game:GetService(((Re[7]("feqXGYeRzbRfsDztDsqV",(0xc2),3))))
tsr.RS=game:GetService(((Re[7]("WWYcVDVfVz",(0x82),5)) .. (Re[7]("YXYbVRVWVV",(0x82),5)) .. (Re[7]("WXVqYeYeVe",(0x82),5)) .. (Re[7]("YtYc",(0x82),5))))
if Re[6](Re[10][1])~=182416779 then error(0x29d5) end

tsr.W=game:GetService(((Re[7]("VfXAXsWcXXXzWfeseY",(0x94),5))))
tsr.L=tsr.P.LocalPlayer
if(((1318*758+4)%67)==0x1c)then end

tsr.Cfg={
Enabled=(((0x1-0x1)==0x2)),
Range=(67.5+0x1-0x1),
Friends=((not(0x1==0x0))),
Target=((Re[7]("AqXeXtscefsWsA",(0x20),4)))
}
tsr.Data={
List={},
Idx=(0x2a9-0x2a8),
FCon=nil,
KCon=nil,
OSub=nil,
OType=nil,
SCFrame=nil,
SCCFrame=nil,
SCType=nil
}
tsr.Dash=function()
local ki2h=tsr.L.Character or tsr.L.CharacterAdded:Wait()
if(((3029*226+5)%76)==0x3d)then end
local _KGu=ki2h:FindFirstChild(((Re[7]("bYzXGeWtqqqfebsz",(0xbe),3)) .. (Re[7]("bVAWYebsbcffGzRb",(0xbe),3))))
if _KGu then
require(tsr.RS:WaitForChild(((Re[7]("cXczctbD",(0x73),2))))).Library(((Re[7]("GVGcGsVzYbWA",(0xf8),2)))).Send(((Re[7]("AGtXtDeA",(0x5d),6))),_KGu.CFrame,((Re[7]("zD",(0x69),3))),((1+0x14c)-0x14c))
end
end
tsr.HRP=function()
local BqAj=tsr.L.Character
if BqAj and BqAj:FindFirstChild(((Re[7]("YcYDYfYXWtWWWYee",(0xd3),2))))and BqAj.Humanoid.RootPart then
return BqAj.Humanoid.RootPart
end
return nil
end
tsr.IsF=function(_xuxW0)
if(((3134*2374+5)%33)==0x2)then end
if not _xuxW0 or _xuxW0==tsr.L then return((not(0x0==0x0)))end
if Re[6](Re[10][2])~=2365535776 then error(0xcbfe) end
return tsr.L:IsFriendsWith(_xuxW0.UserId)
end
if(((3767*1747+1)%42)==0x7)then end

tsr.GetT=function()
local QHV={}
if Re[6](Re[10][3])~=2898107337 then error(0x58ce) end
local _lb4=tsr.HRP()
if Re[6](Re[10][4])~=1709260689 then error(0xc4fa) end
if not _lb4 then return QHV end
if(((542*3210+2)%19)==0x6)then end
local qtsmR=_lb4.Position
if(((2712*2384+3)%17)>=0x11)then end
for _KV9lV,_gFt7 in ipairs(tsr.P:GetPlayers())do
local _MnM9=_gFt7.Character
if _MnM9 and _gFt7~=tsr.L and _MnM9:FindFirstChild(((Re[7]("Xb",(0x34),5))))==nil then
if tsr.Cfg.Friends and tsr.IsF(_gFt7)then continue end
if Re[6](Re[10][1])~=182416779 then error(0xbcd5) end
local d19r=_MnM9:FindFirstChild(((Re[7]("YzReGWVXVfVGYDYs",(0xd9),4))))
if Re[6](Re[10][2])~=2365535776 then error(0xb400) end
local hmFcN=_MnM9:FindFirstChild(((Re[7]("bDVVYeVDXVWRezsX",(0xe8),1)) .. (Re[7]("zVYDYtYGVRWVsAeX",(0xe8),1))))
if Re[6](Re[10][3])~=2898107337 then error(0x8c3d) end
if d19r and hmFcN then
local JhsU=(hmFcN.Position-qtsmR).Magnitude
if(((1690*1438+1)%40)==0x7)then end
if JhsU<tsr.Cfg.Range then
local hPmVK=tsr.L.Character
if(((628*439+2)%88)==0xe)then end
if hPmVK then
local SzJV=hPmVK.Name
local _CAX=_MnM9:GetAttribute(((Re[7]("ezWVWAXbsYsssVeR",(0x14),4))))
local mDi0c=(Re[9])({15,1,6},{},_CAX)or _CAX==hPmVK:GetAttribute(((Re[7]("feqcqRqsfqfbfcfA",(0x7c),4))))
if hmFcN and not _MnM9:GetAttribute(((Re[7]("qfDWDAzszbGs",(0x98),1))))and mDi0c and
((not _MnM9:GetAttribute(((Re[7]("RzRXGzGsVbGWWs",(0x5),2))))or _MnM9:GetAttribute(((Re[7]("VtfzeXXqDGAsqq",(0x9a),3))))==SzJV)and
(not _MnM9:GetAttribute(((Re[7]("YtezsseRtsAz",(0x29),1))))or _MnM9:GetAttribute(((Re[7]("WzWWXAXRszXX",(0x92),6))))==SzJV))and
not _MnM9:GetAttribute(((Re[7]("ezAzAbtbtGcXctDzDRcW",(0x36),6))))and not _MnM9:GetAttribute(((Re[7]("RVzcGbRWYYVGVtXf",(0xc3),1))))then
table.insert(QHV,{c=_MnM9,d=JhsU,h=d19r:GetAttribute(((Re[7]("zYRqYRVRWYXV",(0xe1),1))))or d19r.Health or(0x0-0x0)})
end
end
end
end
end
end
if(((2150*2186+4)%33)==0x19)then end
if tsr.Cfg.Target==((Re[7]("qGtftztRcYcccb",(0x56),4)))and#QHV>(0x0-0x0)then
table.sort(QHV,function(ddmRL,_mDu)return ddmRL.d<_mDu.d end)
return{QHV[(0x124-0x123)]}
end
if(((2627*844+1)%36)>=0x24)then end
return QHV
end
if(((1970*2113+4)%55)==0xa)then end

tsr.Aura=function(yJ2tf)
local _kx9=tsr.HRP()
if Re[6](Re[10][4])~=1709260689 then error(0xa215) end
if not _kx9 then return end
if Re[6](Re[10][1])~=182416779 then error(0xdb81) end
local e5uJx=tsr.GetT()
if Re[6](Re[10][2])~=2365535776 then error(0x486f) end
for xv9jM,Y07Y in ipairs(e5uJx)do
if Y07Y.c then
for kQrzv=(0x21d-0x21c),yJ2tf do
tsr.Data.List[tsr.Data.Idx]=Y07Y.c
if(((1264*627+6)%43)==0x1a)then end
tsr.Data.Idx=tsr.Data.Idx+((1+0x9a)-0x9a)
end
end
end
if tsr.Data.Idx>((1+0x1ef)-0x1ef)then
local _q1gw4=tsr.L.Data.Character.Value
local MycMq=tsr.RS.Characters[_q1gw4].WallCombo
tsr.RS.Remotes.Abilities.Ability:FireServer(MycMq,((69+0x96)-0x96))
tsr.RS.Remotes.Combat.Action:FireServer(MycMq,"",((4+0x340)-0x340),(0x3*0x2+0x3f),{BestHitCharacter=nil,HitCharacters=tsr.Data.List,Ignore={},Actions={}})
if Re[6](Re[10][3])~=2898107337 then error(0xf08f) end
for aSZ7 in pairs(tsr.Data.List)do tsr.Data.List[aSZ7]=nil end
if Re[6](Re[10][4])~=1709260689 then error(0xe339) end
tsr.Data.Idx=(0x1f-0x1e)
end
end
if Re[6](Re[10][1])~=182416779 then error(0x97be) end

tsr.GetR=function()
local _f16h={}
if Re[6](Re[10][2])~=2365535776 then error(0x80b3) end
for w7ymu,_jJe in ipairs(tsr.P:GetPlayers())do
if _jJe~=tsr.L and _jJe.Character then
local xaZ=_jJe.Character:FindFirstChild(((Re[7]("zbzRzGztGfRAReWq",(0xf),2))))
if Re[6](Re[10][3])~=2898107337 then error(0xa02d) end
local _E7FQ=_jJe.Character:FindFirstChild(((Re[7]("qqfYzDzfbXGG",(0x99),1)) .. (Re[7]("fcDVRezebWRs",(0x99),1)) .. (Re[7]("cYDebebR",(0x99),1))))
if Re[6](Re[10][4])~=1709260689 then error(0xaa8c) end
if xaZ and _E7FQ and(xaZ:GetAttribute(((Re[7]("GDReGsVAYqXz",(0xfb),2))))or(0x169-0x169))>(0x0-0x0)and not xaZ:GetAttribute(((Re[7]("seezAYtctccbAz",(0x59),6))))then
table.insert(_f16h,_jJe)
end
end
end
return(Re[9])({15,1,16,5,1,14},{((0+0x193)-0x193)},_f16h)and _f16h[math.random((0x1e3-0x1e2),#_f16h)]or nil
end
tsr.TP=function(Gkrvf)
if not Gkrvf or not Gkrvf.Character then return((not(0x0==0x0)))end
if Re[6](Re[10][1])~=182416779 then error(0x5e93) end
local _PMS=Gkrvf.Character:FindFirstChild(((Re[7]("fWqDqtfc",(0x7e),4)) .. (Re[7]("qbqVDfDe",(0x7e),4)) .. (Re[7]("fcqVqeqe",(0x7e),4)) .. (Re[7]("fDDRqWqe",(0x7e),4))))
if not _PMS then return((0x0==0x1))end
pcall(function()
require(tsr.L.PlayerScripts.Character.FullCustomReplication).Override(tsr.L.Character,CFrame.new(_PMS.Position-Vector3.new((0x230-0x230),(0x15*0x1+0x9),(0x274-0x274))))
end)
return(((2-1)==0x1))
end
if(((1840*2954+3)%32)==0x1b)then end

tsr.Spec=function(_AIBH)
if(((1359*1406+3)%76)==0x4)then end
local _zYb=tsr.W.CurrentCamera
if _zYb and _AIBH and _AIBH.Character then
local eJo=_AIBH.Character:FindFirstChildOfClass(((Re[7]("AVAVtGtRtWtAAGAt",(0x2e),5))))
if(((2335*1120+4)%64)==0xf)then end
if eJo then _zYb.CameraType=Enum.CameraType.Custom _zYb.CameraSubject=eJo end
end
end
tsr.Loop=function()
if(((2968*2177+4)%29)==0xe)then end
local HVV=tsr.L.Character
if not HVV or not HVV.Parent then return end
if(((3970*1574+4)%30)==0x1a)then end
local hQr=tsr.GetR()
if hQr then
tsr.TP(hQr)
if Re[6](Re[10][2])~=2365535776 then error(0x6169) end
tsr.Spec(hQr)
if(((927*2873+2)%96)==0xe)then end
task.wait((0.5+0x1-0x1))
end
end
tsr.Grav=function(de8)
if Re[6](Re[10][3])~=2898107337 then error(0x90e1) end
local mjh=tsr.L.Character
if(((3828*2649+4)%37)==0x1)then end
if not mjh then return end
for tR5W,R3D in ipairs(mjh:GetDescendants())do
if R3D:IsA(((Re[7]("cfAYesAtcYtetqtb",(0x41),4))))then
R3D.Anchored=(Re[9])({15,1,6},{},de8)
if not de8 then R3D.Velocity=Vector3.new((0x1c8-0x1c8),(0x1e1-0x1e1),(0x2e0-0x2e0))end
end
end
end
tsr.Save=function()
local _ucKl=tsr.L.Character
if(((4012*643+2)%64)==0x10)then end
local pEy=_ucKl and _ucKl:FindFirstChild(((Re[7]("sWWDWtscXVXs",(0xe),4)) .. (Re[7]("WYXfsWXDXGXG",(0xe),4)) .. (Re[7]("sDXRWWWe",(0xe),4))))
if not pEy then return((0x0==0x1))end
if(((1623*3412+3)%31)==0x6)then end
tsr.Data.SCFrame=pEy.CFrame
if(((908*2357+2)%63)>=0x3f)then end
local JRmG=tsr.W.CurrentCamera
if JRmG then
tsr.Data.SCCFrame=JRmG.CFrame
if Re[6](Re[10][4])~=1709260689 then error(0x495b) end
tsr.Data.SCType=JRmG.CameraType
end
return(((0x1+0x0)==0x1))
end
if(((1030*1511+6)%57)==0x11)then end

tsr.Rest=function()
if(((2269*2619+1)%17)==0x1)then end
if not tsr.Data.SCFrame or not tsr.L.Character then return end
if Re[6](Re[10][1])~=182416779 then error(0xc66f) end
pcall(function()require(tsr.L.PlayerScripts.Character.FullCustomReplication).Override(tsr.L.Character,tsr.Data.SCFrame)end)
if Re[6](Re[10][2])~=2365535776 then error(0xee31) end
task.delay((0.1*1.0),function()
local _QjOlZ=tsr.W.CurrentCamera
if _QjOlZ and tsr.Data.SCCFrame then
_QjOlZ.CameraType=tsr.Data.SCType
_QjOlZ.CFrame=tsr.Data.SCCFrame
end
end)
end
tsr.Start=function()
if(((116*2402+2)%31)==0xc)then end
if not tsr.Save()then return end
if Re[6](Re[10][3])~=2898107337 then error(0x4fee) end
tsr.Grav(((2<1)))
local Prl=tsr.W.CurrentCamera
if Prl then
tsr.Data.OSub=Prl.CameraSubject
tsr.Data.OType=Prl.CameraType
end
tsr.Data.FCon=tsr.R.Heartbeat:Connect(tsr.Loop)
tsr.Data.KCon=tsr.R.Heartbeat:Connect(function()
tsr.Dash()
local wtep0=tsr.L.Data.Character.Value
tsr.Aura(wtep0==((Re[7]("DVDAze",(0x54),2)))and(0x1cc-0x1b8)or((50+0x327)-0x327))
end)
end
if Re[6](Re[10][4])~=1709260689 then error(0x788b) end

tsr.Stop=function()
if(((1095*4036+4)%47)>=0x2f)then end
if tsr.Data.FCon then tsr.Data.FCon:Disconnect()tsr.Data.FCon=nil end
if(((3172*4029+3)%61)>=0x3d)then end
if tsr.Data.KCon then tsr.Data.KCon:Disconnect()tsr.Data.KCon=nil end
tsr.Rest()
tsr.Grav((((2-1)==0x1)))
local dD0F=tsr.W.CurrentCamera
if Re[6](Re[10][1])~=182416779 then error(0xad07) end
if dD0F and tsr.Data.OSub then
dD0F.CameraSubject=tsr.Data.OSub
dD0F.CameraType=tsr.Data.OType
end
end
if(((2220*1192+4)%72)==0x3b)then end

muu:Toggle({
Title=((Re[7]("seWcVWtWVGWGtqXbVDAXYGVG",(0xea),5))),
Value=(((0x1-0x1)==0x2)),
Callback=function(UQhQ)
tsr.Cfg.Enabled=UQhQ
if tsr.Cfg.Enabled then
tsr.Start()
else
tsr.Stop()
end
end
})
if Re[6](Re[10][2])~=2365535776 then error(0x72f1) end

tsr.L.CharacterAdded:Connect(function()
if tsr.Cfg.Enabled then
tsr.Stop()
tsr.Cfg.Enabled=((0x0==0x1))
end
end)
if Re[6](Re[10][3])~=2898107337 then error(0xe576) end

jkU=game:GetService(((Re[7]("eXWRbcfszRqfRt",(0x95),3))))
if(((3778*1534+2)%85)==0x13)then end

_q8Kp=game:GetService(((Re[7]("AetRtGtqtsqcDYqzqzft",(0x67),2))))
if Re[6](Re[10][4])~=1709260689 then error(0xca49) end

nmnU=game:GetService(((Re[7]("qqqeDWDVqA",(0x2b),6)) .. (Re[7]("csqRDADbDt",(0x2b),6)) .. (Re[7]("cYDfDYfGqt",(0x2b),6)) .. (Re[7]("DVff",(0x2b),6))))
_jmqV=game:GetService(((Re[7]("GRzeGcRV",(0xc7),4)) .. (Re[7]("VDRDRzRz",(0xc7),4)) .. (Re[7]("zGGeGcRV",(0xc7),4)) .. (Re[7]("zzRGGDGz",(0xc7),4))))
if Re[6](Re[10][1])~=182416779 then error(0x707b) end

_w9mPc=require(nmnU:WaitForChild(((Re[7]("DcqWDbzG",(0x5e),2)))))
_WXr=jkU.LocalPlayer
wvALo=_WXr:WaitForChild(((Re[7]("WcVcWWXW",(0x8c),5)))):WaitForChild(((Re[7]("tteqeGsqeqsAeAsDeR",(0x20),5)))).Value
if(((2250*2562+2)%50)==0x2a)then end

_IclUz=nmnU:WaitForChild(((Re[7]("VVYcVsWbYsWfXeXzszWY",(0x91),6))))
if Re[6](Re[10][2])~=2365535776 then error(0xff0d) end

l0Hr=_IclUz:WaitForChild(wvALo):WaitForChild(((Re[7]("XXVVVWVtWfXDXGXzXX",(0x8),5))))
if(((4064*3555+5)%18)>=0x12)then end

_fTqeQ=l0Hr:GetAttribute(((Re[7]("ccczqfqYDDqAfRfYqe",(0x23),6))))
if(((3255*1877+2)%29)==0x1c)then end

_tIsP8=(0.05+0x0)
nQasJ=(0x254-0x254)
end
do
local o9rc,_AgFKZ,X74,_vqzba,bloy,I3yYc,gIJtv,PM7,Phg,yQl,_TkYjJ,nPGt,Jkk,jkU,_q8Kp,nmnU,_w9mPc,_WXr,_V6J,_aYeAh,_a5U,qe17,_BAl,En0tJ,wvALo,Rd2M,l0Hr,dxI3I,a0La8,YMEX,hEk,Ls5,u0W04,H1Ns,wfigD,_LNuw,_YGs0,_AQL1e,nulS,_mc11,_haL5,_Zq9S,CYP,muu,_CNA0,Qas,U3D0a,_vmG,ilR3,U5o,_tbRka,K3Rb,_nK0B,zs8s0
o9rc=Enum.KeyCode.E
if Re[6](Re[10][3])~=2898107337 then error(0xf156) end

_AgFKZ=(0x157-0x157)
if(((2362*3043+3)%66)==0x5)then end

X74=((not(0x0==0x0)))
_vqzba=(((0x1-0x1)==0x2))
if Re[6](Re[10][4])~=1709260689 then error(0x33f0) end

bloy=nil
if Re[6](Re[10][1])~=182416779 then error(0x57ef) end

I3yYc=nil
if(((1434*3341+3)%72)==0x0)then end

gIJtv=function(QMQKA)
local _axgDT,eNgS=pcall(function()return _WXr:IsFriendsWith(QMQKA.UserId)end)
if Re[6](Re[10][2])~=2365535776 then error(0x8459) end
return _axgDT and eNgS
end
if Re[6](Re[10][3])~=2898107337 then error(0xcb72) end

PM7=function(yX8h)
if(((2480*1977+2)%75)==0x9)then end
if not yX8h then return((0x0==0x1))end
if _vqzba then
for WLxV,xIcH in ipairs(jkU:GetPlayers())do
if xIcH~=_WXr and xIcH.Character==yX8h then
if gIJtv(xIcH)then
return((0x0==0x0))
end
end
end
end
return((2<1))
end
Phg=function()
local vHw2=_WXr.Character
if not vHw2 then return nil end
return vHw2:FindFirstChild(((Re[7]("ffcXccfc",(0x77),1))))
end
yQl=function(tbNU)
local _FCI=Phg()
if Re[6](Re[10][4])~=1709260689 then error(0xf06b) end
if not _FCI then return((2<1))end
local Ufui=_FCI.Position
if Re[6](Re[10][1])~=182416779 then error(0x648e) end
for _cWx,NMFO5 in ipairs(jkU:GetPlayers())do
if NMFO5~=_WXr and NMFO5.Character and NMFO5.Character:FindFirstChild(((Re[7]("RfRXGsRz",(0xc7),1)) .. (Re[7]("bzGqGVRc",(0xc7),1)) .. (Re[7]("GYGqGAGc",(0xc7),1)) .. (Re[7]("GXGtRfGc",(0xc7),1))))then
if not PM7(NMFO5.Character)then
local CQFct=(NMFO5.Character.HumanoidRootPart.Position-Ufui).Magnitude
if CQFct<=tbNU then return(((0x1+0x0)==0x1))end
end
end
end
return((2<1))
end
_TkYjJ=function()
if(((1097*947+5)%92)>=0x5c)then end
local tOBiN=Phg()
if Re[6](Re[10][2])~=2365535776 then error(0x8e0d) end
if not tOBiN then return end
if(((3815*2068+5)%95)==0x12)then end
local Qa2J=tick()
if Qa2J-nQasJ<_tIsP8 then return end
if(((1196*434+3)%63)>=0x3f)then end
if not yQl((0x7*0xe+0x2))then return end
nQasJ=Qa2J
if Re[6](Re[10][3])~=2898107337 then error(0xb26e) end
local _aEh
if(((1487*2705+2)%15)==0x4)then end
local I7m=pcall(function()
_aEh=_w9mPc.Get(((Re[7]("fbDfeqRtVecY",(0xc2),3))),((Re[7]("WGWzVe",(0xb2),6)))).Box(nil,_WXr.Character,{Size=Vector3.new(((100+0xcf)-0xcf),(0xeb-0x87),(0x3e8-0x384))})
end)
if Re[6](Re[10][4])~=1709260689 then error(0x2445) end
if not I7m or not _aEh then return end
if(((3039*2982+6)%80)>=0x50)then end
pcall(function()
_w9mPc.Get(((Re[7]("YWYcYWWAXYYR",(0xa4),6))),((Re[7]("zRRVYbYsVWWDXc",(0xdb),1)))).Activate(_IclUz[wvALo].WallCombo,_aEh,tOBiN.Position+Vector3.new((0x132-0x132),(0x0-0x0),(2.5+0x1-0x1)))
end)
end
nPGt=function()
if(((3774*2198+2)%28)==0x15)then end
local PkOK=_WXr.Character and _WXr.Character:FindFirstChild(((Re[7]("AeAVAGqX",(0x95),2)) .. (Re[7]("AWAsAetz",(0x95),2)) .. (Re[7]("eWARAeqq",(0x95),2)) .. (Re[7]("eWAftXqf",(0x95),2))))
if not PkOK then return end
if(((3548*460+5)%27)==0x18)then end
local _Lg4=tick()
if _Lg4-_AgFKZ<(0.1*1.0)then return end
_AgFKZ=_Lg4
if Re[6](Re[10][1])~=182416779 then error(0x981e) end
local _dduS={
[((1+0x36d)-0x36d)]=PkOK.CFrame,
[(0x2b8-0x2b6)]=((Re[7]("Wb",(0x3f),3))),
[(0x27-0x24)]=PkOK.CFrame.LookVector,
[(0x179-0x174)]=_Lg4
}
if Re[6](Re[10][2])~=2365535776 then error(0x41ae) end
if nmnU:FindFirstChild(((Re[7]("ceDDqWDRDtfAzV",(0x4e),2))))and nmnU.Remotes:FindFirstChild(((Re[7]("sRqccWDsfcDGbfbtRt",(0x6d),1))))and nmnU.Remotes.Character:FindFirstChild(((Re[7]("qWfWDXfe",(0xcf),5))))then
nmnU.Remotes.Character.Dash:FireServer(unpack(_dduS))
else
if(((4044*2267+3)%13)>=0xd)then end
pcall(function()
nmnU.Remotes.Character.Dash:FireServer(unpack(_dduS))
end)
end
end
if Re[6](Re[10][3])~=2898107337 then error(0x2a4c) end

Jkk=function(_cRo)
if(((2130*211+1)%76)==0x5)then end
X74=_cRo
if bloy then bloy:Disconnect();bloy=nil end
if I3yYc then I3yYc:Disconnect();I3yYc=nil end
if X74 then
bloy=_q8Kp.Heartbeat:Connect(function()
_TkYjJ()
end)
I3yYc=_q8Kp.Heartbeat:Connect(function()
nPGt()
end)
end
end
_jmqV.InputBegan:Connect(function(YKBTw,_SmOFl)
if _SmOFl then return end
if YKBTw.KeyCode==o9rc then
_TkYjJ()
end
end)
if(((27*489+1)%61)==0x1e)then end

jkU=game:GetService(((Re[7]("YAWRXWWesssVAX",(0xbd),2))))
if Re[6](Re[10][4])~=1709260689 then error(0x2fc2) end

_q8Kp=game:GetService(((Re[7]("WGfWXqDzGWDAWRbVYAsq",(0x1b),3))))
if Re[6](Re[10][1])~=182416779 then error(0x1fa4) end

nmnU=game:GetService(((Re[7]("XteGseeVAGtfcctAtb",(0x55),6)) .. (Re[7]("sVefeRtctRcbAscR",(0x55),6))))
_w9mPc=require(nmnU:WaitForChild(((Re[7]("VzfYYtVc",(0x4b),3)))))
if Re[6](Re[10][2])~=2365535776 then error(0xe556) end

_WXr=jkU.LocalPlayer
_V6J={
IgnoreFriends=((not(0x0==0x0))),
MaxDistance=(0x3cb-0x367),
Damage=((9999+0x216)-0x216),
HealthLimit=(0xd7-0xd7),
DashInterval=(0.7+0x0),
AttackInterval=(0.001*1.0)
}
if(((1466*348+5)%80)>=0x50)then end

_aYeAh=((2<1))
if(((2512*481+4)%94)==0x3e)then end

qe17=(0x0-0x0)
_BAl=(0x1d1-0x1d1)
En0tJ=_WXr:WaitForChild(((Re[7]("eAsRXVec",(0x1e),4))))
wvALo=En0tJ:WaitForChild(((Re[7]("eqAGAetXAGActbqVcV",(0xb5),5))))
Rd2M=wvALo.Value
l0Hr=nmnU:WaitForChild(((Re[7]("qVzcAYbcGYVqtVfqAYVf",(0x48),3)))):WaitForChild(Rd2M):WaitForChild(((Re[7]("fsfVbszGfbRRRtReRs",(0xe2),6))))
dxI3I=nmnU:WaitForChild(((Re[7]("AWAztecqcVcYtt",(0x4a),6)))):WaitForChild(((Re[7]("YGYqGVzDWWWzqsYGss",(0x27),3)))):WaitForChild(((Re[7]("tqsqttAzqzqXqX",(0x42),1))))
a0La8=nmnU:WaitForChild(((Re[7]("zYzbRsGcGGGVRA",(0xdb),6)))):WaitForChild(((Re[7]("YDbWszXscGbs",(0x87),3)))):WaitForChild(((Re[7]("YfWsXVWcWYWe",(0x95),5))))
YMEX=function()
local _L5gf=_WXr.Character
return _L5gf and _L5gf:FindFirstChild(((Re[7]("bsbGbRGW",(0x36),2)) .. (Re[7]("bYbXbszb",(0x36),2)) .. (Re[7]("fYbzbsGc",(0x36),2)) .. (Re[7]("fYbDzWGD",(0x36),2))))
end
if Re[6](Re[10][3])~=2898107337 then error(0xcb62) end

hEk=function()
if(((3497*108+4)%55)>=0x37)then end
if tick()-qe17<_V6J.DashInterval then return end
qe17=tick()
local FoRc=YMEX()
if Re[6](Re[10][4])~=1709260689 then error(0x941c) end
if not FoRc then return end
local _kmUsM=nmnU.Remotes.Character:FindFirstChild(((Re[7]("fGffbsGc",(0x44),2))))
if _kmUsM then
pcall(function()
_kmUsM:FireServer(FoRc.CFrame,((Re[7]("VX",(0xb8),6))),FoRc.CFrame.LookVector,nil,tick())
end)
end
end
Ls5=function()
if tick()-_BAl<_V6J.AttackInterval then return end
if Re[6](Re[10][1])~=182416779 then error(0xc374) end
_BAl=tick()
local _alm=YMEX()
if Re[6](Re[10][2])~=2365535776 then error(0xfbc9) end
if not _alm then return end
hEk()
if Re[6](Re[10][3])~=2898107337 then error(0x9b37) end
local _sEd0=_V6J.MaxDistance*_V6J.MaxDistance
for IS2,_ZLx in ipairs(jkU:GetPlayers())do
if _ZLx~=_WXr then
local caUM=_ZLx.Character
if caUM then
local Ci7g=caUM:FindFirstChild(((Re[7]("YDXVWeeDsVtR",(0x18),1)) .. (Re[7]("XfWYYDessYAe",(0x18),1)) .. (Re[7]("VWWsXDsG",(0x18),1))))
local pQhoX=caUM:FindFirstChild(((Re[7]("WAYRVeXsXbXVXeXz",(0xb),5))))
if Ci7g and pQhoX and pQhoX.Health>_V6J.HealthLimit then
if not(_V6J.IgnoreFriends and _WXr:IsFriendsWith(_ZLx.UserId))then
local UuZ=_alm.Position-Ci7g.Position
if Re[6](Re[10][4])~=1709260689 then error(0x3a98) end
if UuZ.Magnitude*UuZ.Magnitude<=_sEd0 then
pcall(function()
dxI3I:FireServer(l0Hr,_V6J.Damage,{},Ci7g.Position)
end)
if Re[6](Re[10][1])~=182416779 then error(0x5447) end
pcall(function()
a0La8:FireServer(
l0Hr,
Rd2M..((Re[7]("RbGVGbGYWsVWYqWfXbeV",(0xe6),2))),
(0x1ad-0x1ab),
_V6J.Damage,
{
HitboxCFrames={Ci7g.CFrame,Ci7g.CFrame},
BestHitCharacter=caUM,
HitCharacters={caUM},
Ignore={},
DeathInfo={},
BlockedCharacters={},
HitInfo={IsFacing=((not(0x0==0x0))),IsInFront=(((0x1+0x0)==0x1))},
ServerTime=os.time(),
Actions={
ActionNumber1={
[_ZLx.Name]={
StartCFrameStr=tostring(_alm.CFrame),
Local=((0x0==0x0)),
Collision=(((1+1)==0x1)),
Animation=((Re[7]("zqRqzsWWqsbeXWRWqX",(0xe1),3))),
Preset=((Re[7]("sGttqfqfcX",(0x5b),1))),
Velocity=Vector3.zero,
FromPosition=Ci7g.Position,
Seed=math.random((0x256-0x255),((999999+0x239)-0x239))
}
}
},
FromCFrame=Ci7g.CFrame
},
((Re[7]("ebAsXbRYVqsYccqYcf",(0xe8),3))),
(0xcc-0xcc)
)
end)
end
end
end
end
end
end
end
u0W04=function()
if _a5U then _a5U:Disconnect()_a5U=nil end
_a5U=_q8Kp.Heartbeat:Connect(function()
if _aYeAh then
Ls5()
end
end)
end
H1Ns=function()
if(((2490*2770+2)%29)==0x6)then end
if _a5U then _a5U:Disconnect()_a5U=nil end
end
if Re[6](Re[10][2])~=2365535776 then error(0x82fc) end

muu:Toggle({
Flag=((Re[7]("sbss",(0xfa),2))),
Title=((Re[7]("teRRYcbW",(0xdb),3)) .. (Re[7]("sXfcWfWs",(0xdb),3)) .. (Re[7]("RYVRfGXs",(0xdb),3)) .. (Re[7]("teAszWbf",(0xdb),3)) .. (Re[7]("tsRfGs",(0xdb),3))),
Value=((0x0==0x1)),
Callback=function(zDy)
if zDy then AddToArrayList(((Re[7]("esWWXbeGWRVzseWcWXtVYDXR",(0xe1),5))))else RemoveFromArrayList(((Re[7]("GzRXcYtfcGceWeXfbqDXsARz",(0xf4),3))))end
_aYeAh=zDy
if _aYeAh then
u0W04()
else
H1Ns()
end
end
})
if(((1565*357+1)%17)>=0x11)then end

jkU=game:GetService(((Re[7]("bzqWzAbbVVWtfq",(0xcb),3))))
_q8Kp=game:GetService(((Re[7]("XGzDGqcesWDRsRYcWAzY",(0x83),3))))
nmnU=game:GetService(((Re[7]("fVbGzfRczAzb",(0xf5),6)) .. (Re[7]("bYfqbXzzReRf",(0xf5),6)) .. (Re[7]("bfbAzqRXGq",(0xf5),6))))
if Re[6](Re[10][3])~=2898107337 then error(0xbe8a) end

_WXr=jkU.LocalPlayer
if Re[6](Re[10][4])~=1709260689 then error(0x668e) end

wfigD=(((1+1)==0x1))
if(((3362*1862+5)%52)>=0x34)then end

if(((1152*2178+3)%32)==0xe)then end

_LNuw={}
_YGs0=(0x30e-0x30d)
_AQL1e=(0x1a*0x2+0x12)
if Re[6](Re[10][1])~=182416779 then error(0x7875) end

nulS=(0.25+0x0)
qe17=(0x0-0x0)
if Re[6](Re[10][2])~=2365535776 then error(0x83ff) end

_mc11=function()
return _WXr.Character
end
if(((329*610+4)%70)>=0x46)then end

_haL5=function()
if Re[6](Re[10][3])~=2898107337 then error(0x145a) end
if _mc11()and _mc11():FindFirstChild(((Re[7]("zczAReGzGqVRYGGf",(0xcc),6))))then
return _mc11().Humanoid.RootPart
end
end
if Re[6](Re[10][4])~=1709260689 then error(0xa060) end

gIJtv=function(nT01G)
return _WXr:IsFriendsWith(nT01G.UserId)
end
hEk=function()
local mZjcF=tick()
if(((873*2112+3)%11)>=0xb)then end
if mZjcF-qe17<nulS then return end
qe17=mZjcF
if Re[6](Re[10][1])~=182416779 then error(0xc71c) end
local _CgTD=_haL5()
if Re[6](Re[10][2])~=2365535776 then error(0x600a) end
if not _CgTD then return end
local dpWY2=nmnU.Remotes.Character:FindFirstChild(((Re[7]("VfeXeAsV",(0x2b),1))))
if dpWY2 then
pcall(function()
dpWY2:FireServer(
_CgTD.CFrame,
((Re[7]("Yt",(0xa4),3))),
_CgTD.CFrame.LookVector,
nil,
mZjcF
)
end)
end
end
if Re[6](Re[10][3])~=2898107337 then error(0x5a6b) end

_Zq9S=function()
if(((3412*3022+3)%79)==0x49)then end
local _wRi={}
local AQl=_haL5()
if Re[6](Re[10][4])~=1709260689 then error(0x945b) end
if not AQl then return _wRi end
for _ZsGG,_V69f in ipairs(jkU:GetPlayers())do
if _V69f~=_WXr and _V69f.Character then
if gIJtv(_V69f)then continue end
local Wpu=_V69f.Character:FindFirstChild(((Re[7]("fffzfRfAzDbebsVc",(0x30),2))))
local rrq=_V69f.Character:FindFirstChild(((Re[7]("qWfWDqDVDVDsDYzY",(0xd5),5)) .. (Re[7]("ccDcDffeqRDDfDbY",(0xd5),5))))
if Wpu and rrq and Wpu.Health>(0x36c-0x36c)then
if(rrq.Position-AQl.Position).Magnitude<=_AQL1e then
if not _V69f.Character:GetAttribute(((Re[7]("fzqGccqWqAcAcfczcVcb",(0xc0),5))))then
table.insert(_wRi,_V69f.Character)
end
end
end
end
end
return _wRi
end
CYP=function(ER6Ea)
hEk()
local WXMw=_Zq9S()
if Re[6](Re[10][1])~=182416779 then error(0xaa91) end
for _T2p,PiW in ipairs(WXMw)do
for _zFm6=(0x326-0x325),ER6Ea do
_LNuw[_YGs0]=PiW
_YGs0+=(0x233-0x232)
end
end
if(((3489*395+1)%80)>=0x50)then end
if _YGs0>(0x9-0x8)then
local ahGR=nmnU.Characters[_WXr.Data.Character.Value].WallCombo
if Re[6](Re[10][2])~=2365535776 then error(0x6134) end
nmnU.Remotes.Abilities.Ability:FireServer(ahGR,((69+0x104)-0x104))
if Re[6](Re[10][3])~=2898107337 then error(0x1f33) end
nmnU.Remotes.Combat.Action:FireServer(
ahGR,
"",
(0x2*0x2+0x0),
(0xb4-0x6f),
{
BestHitCharacter=nil,
HitCharacters=_LNuw,
Ignore={},
Actions={}
}
)
if Re[6](Re[10][4])~=1709260689 then error(0x5acf) end
table.clear(_LNuw)
if(((810*1333+5)%56)>=0x38)then end
_YGs0=(0x1e0-0x1df)
end
end
if Re[6](Re[10][1])~=182416779 then error(0x67cc) end

muu:Toggle({
Flag=((Re[7]("qXDYDXff",(0x93),2))),
Title=((Re[7]("tYYssDqb",(0xc9),6)) .. (Re[7]("YVcqefXR",(0xc9),6)) .. (Re[7]("sDWWcsXG",(0xc9),6)) .. (Re[7]("tVbbzGWb",(0xc9),6)) .. (Re[7]("bzecAe",(0xc9),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_VN6f)
wfigD=_VN6f
if wfigD then
_a5U=_q8Kp.Heartbeat:Connect(function()
local _yN57U=(_WXr.Data.Character.Value==((Re[7]("qqDRzD",(0x9c),1))))and(0x12*0x1+0x2)or(0x2bc-0x28a)
CYP(_yN57U)
end)
else
if _a5U then
_a5U:Disconnect()
_a5U=nil
end
end
end
})
if(((694*466+5)%97)>=0x61)then end

muu:Toggle({
Flag=((Re[7]("ADAX",(0xdb),2))),
Title=((Re[7]("VAtVADXYebtGXfeR",(0x4a),5)) .. (Re[7]("AqVDAstcXYARAXXb",(0x4a),5)) .. (Re[7]("tescVGtWAqXseYeV",(0x4a),5))),
Value=((0x0==0x1)),
Callback=function(Wikzd)
_V6J.IgnoreFriends=Wikzd
end
})
muu:Toggle({
Flag=((Re[7]("tVcD",(0xc4),2))),
Title=((Re[7]("AYctRqqRfbGefDfqYGzfRzXq",(0x2b),6))),
Value=((0x0==0x1)),
Callback=function(RDYij)
if RDYij then AddToArrayList(((Re[7]("fWRcXDRGVzsAVfVDAVWbXRcD",(0xda),6))))else RemoveFromArrayList(((Re[7]("VDWVtWWtseqRsXsWfcAstAbW",(0x92),6))))end
Jkk(RDYij)
end
})
muu:Toggle({
Flag=((Re[7]("GVcX",(0xa8),1))),
Title=((Re[7]("VGqqbRqzsq",(0x60),3)) .. (Re[7]("GqzRWzbqWR",(0x60),3)) .. (Re[7]("sbVbVqfGbR",(0x60),3)) .. (Re[7]("bzDqVzRRAq",(0x60),3)) .. (Re[7]("sGDGRqbb",(0x60),3))),
Value=((not(0x0==0x0))),
Callback=function(R7PEa)
_vqzba=R7PEa
end
})
if(((2986*2853+1)%64)==0x3a)then end

muu=_ZnlP:Tab({
Title=((Re[7]("zqzezeGzbfWYWVGztzYAbWDqfcceRe",(0xec),3))),
Icon=((Re[7]("RDRDzA",(0xfb),6))),
Locked=((2<1)),
})
if(((2624*106+6)%67)==0x2f)then end

pcall(function()
setthreadidentity((0x90-0x88))
end)
_CNA0={
Players=game:GetService(((Re[7]("GDqsRGXccXezcs",(0xf6),3)))),
RunService=game:GetService(((Re[7]("YDsVebAbeqsfeVsDsXsc",(0x9e),5)))),
ReplicatedStorage=game:GetService(((Re[7]("fXfAzcRW",(0x3c),2)) .. (Re[7]("ffbezDzf",(0x3c),2)) .. (Re[7]("ffzXzqzG",(0x3c),2)) .. (Re[7]("bcbebfbe",(0x3c),2)) .. (Re[7]("zG",(0x3c),2)))),
Cfg={
Hitbox=((2<1)),
X=(0x153-0xbd),
Y=(0x1d1-0x13b),
Z=(0x35f-0x2c9),
Enhancer=(((1+1)==0x1)),
Multi=(0x2*0x1+0x1)
},
Cache={},
Conn=nil,
DashT=((0+0x155)-0x155)
}
if Re[6](Re[10][2])~=2365535776 then error(0xd676) end

Qas=_CNA0.Players.LocalPlayer
getgenv().HitboxEnabled=((2<1))
function _CNA0:HRP()
local _j2P=Qas.Character
return _j2P and _j2P:FindFirstChild(((Re[7]("RzRcztYf",(0x1d),2)) .. (Re[7]("RDRbRzRe",(0x1d),2)) .. (Re[7]("zDzARzVY",(0x1d),2)) .. (Re[7]("zDzXGfVX",(0x1d),2))))
end
function _CNA0:GetCore()
if self.Cache.Core then
return self.Cache.Core
end
local UfRoU,Qoy=pcall(function()
return require(self.ReplicatedStorage:WaitForChild(((Re[7]("WqqAVeVY",(0x42),3))),(0x2*0x2+0x6)))
end)
if(((706*1801+5)%76)==0xa)then end
if UfRoU then
self.Cache.Core=Qoy
if Re[6](Re[10][3])~=2898107337 then error(0xfdb6) end
return Qoy
end
end
function _CNA0:ToggleHitbox(f6R)
self.Cfg.Hitbox=f6R
getgenv().HitboxEnabled=f6R
if(((75*1342+3)%80)==0x1d)then end
local EBlgU=self:GetCore()
if not EBlgU or not EBlgU.Get then return end
local iMR5=EBlgU.Get(((Re[7]("GbsfzqstbeRY",(0xa2),3))),((Re[7]("sDAAtc",(0x39),5))))
if not iMR5 or not iMR5.Box then return end
if Re[6](Re[10][4])~=1709260689 then error(0x43e7) end
if f6R then
if not self.Cache.OrigBox then
self.Cache.OrigBox=iMR5.Box
end
iMR5.Box=function(_Iue,Rs0,fJUj)
if Re[6](Re[10][1])~=182416779 then error(0x7fed) end
fJUj=fJUj or{}
fJUj.Size=Vector3.new(self.Cfg.X,self.Cfg.Y,self.Cfg.Z)
return self.Cache.OrigBox(nil,Rs0,fJUj)
end
else
if self.Cache.OrigBox then
iMR5.Box=self.Cache.OrigBox
end
end
end
if Re[6](Re[10][2])~=2365535776 then error(0xac7d) end
function _CNA0:Dash()
if tick()-self.DashT<(0.18+0x0)then return end
self.DashT=tick()
if Re[6](Re[10][3])~=2898107337 then error(0x57c5) end
local F1mX=self:HRP()
if Re[6](Re[10][4])~=1709260689 then error(0xc753) end
if not F1mX then return end
pcall(function()
self:GetCore()
.Library(((Re[7]("GWbcbtGcRVGs",(0xea),5))))
.Send(((Re[7]("GcVbGXRG",(0xd4),6))),F1mX.CFrame,((Re[7]("qc",(0x96),1))),(0xce-0xcd))
end)
end
function _CNA0:EnableEnhancer()
if self.Cache.HitProc then return end
local _FI4Xq,lK8M=pcall(function()
return require(Qas.PlayerScripts:WaitForChild(((Re[7]("RDfXbDzDzVbW",(0xa1),4)))):WaitForChild(((Re[7]("XzsGAt",(0xc1),2)))))
end)
if not _FI4Xq or not lK8M.Process then return end
if(((2914*2348+6)%36)==0x16)then end
self.Cache.HitProc=lK8M.Process
lK8M.Process=function(...)
local bHUYd,_T9DI,_JkgzR=self.Cache.HitProc(...)
if not _T9DI or#_T9DI==(0x92-0x92)then
return bHUYd,_T9DI,_JkgzR
end
if Re[6](Re[10][1])~=182416779 then error(0xd352) end
self:Dash()
if Re[6](Re[10][2])~=2365535776 then error(0x4dcf) end
local _rosA=self.ReplicatedStorage.Remotes.Combat.Action
if(((3541*3687+3)%23)==0x15)then end
for R92Np=(0x5e-0x5d),self.Cfg.Multi do
pcall(function()
_rosA:FireServer(
nil,"",(0x3*0x1+0x1),((69+0x1fd)-0x1fd),
{BestHitCharacter=nil,HitCharacters=_T9DI,Ignore={},Actions={}}
)
end)
end
if(((2158*1740+2)%21)>=0x15)then end
return bHUYd,_T9DI,_JkgzR
end
end
if Re[6](Re[10][3])~=2898107337 then error(0xb664) end
function _CNA0:DisableEnhancer()
if not self.Cache.HitProc then return end
if Re[6](Re[10][4])~=1709260689 then error(0x8501) end
local IdJr,_fpcwI=pcall(function()
return require(Qas.PlayerScripts.Combat.Hit)
end)
if Re[6](Re[10][1])~=182416779 then error(0x7d81) end
if IdJr then
_fpcwI.Process=self.Cache.HitProc
end
if Re[6](Re[10][2])~=2365535776 then error(0xe585) end
self.Cache.HitProc=nil
end
function _CNA0:StartDashLoop()
if Re[6](Re[10][3])~=2898107337 then error(0xea0c) end
if self.Conn then return end
self.Conn=self.RunService.Heartbeat:Connect(function()
self:Dash()
end)
end
if Re[6](Re[10][4])~=1709260689 then error(0x1d68) end
function _CNA0:StopDashLoop()
if self.Conn then
self.Conn:Disconnect()
if Re[6](Re[10][1])~=182416779 then error(0xeb25) end
self.Conn=nil
end
end
if(((1548*387+6)%83)==0x4e)then end

muu:Toggle({
Title=((Re[7]("zXqXcRzzDDffbecYqzbGqGfDGefqfz",(0x20),5))),
Desc=((Re[7]("AAeAffcRcAbsqcfRRRDRbAVqftRAWcGqztXYzAGbefGWXctqWseGcVXWAADfAVcAfAttcWzXccDeGz",(0x67),6)) .. (Re[7]("sctefcAqttbtDqDYRGbVqGVzbzfYYeRVRAXVVzRAebWVWAtcXcWecWeeeVDRtGAqftAfDVzWDfqzGR",(0x67),6))),
Value=(((1+1)==0x1)),
Callback=function(WXeA)
if WXeA then
_CNA0:ToggleHitbox(((1<2)))
_CNA0:EnableEnhancer()
_CNA0:StartDashLoop()
else
_CNA0:ToggleHitbox((((1+1)==0x1)))
_CNA0:DisableEnhancer()
_CNA0:StopDashLoop()
end
end
})
muu:Input({
Title=((Re[7]("eqYqVcsXXVXYsfVtWtbftcWVWR",(0xe3),5))),
Value=tostring(_CNA0.Cfg.X),
Callback=function(_ORPm)
_ORPm=tonumber(_ORPm)
if _ORPm then
_CNA0.Cfg.X=math.clamp(_ORPm,(0xc8-0xbe),(0xe10-0xd7a))
end
end
})
if(((246*3644+4)%67)>=0x43)then end

muu:Input({
Title=((Re[7]("RqDqfcYXAVAYYfetetfDVceVeR",(0x3b),5))),
Value=tostring(_CNA0.Cfg.Y),
Callback=function(DQi)
DQi=tonumber(DQi)
if DQi then
_CNA0.Cfg.Y=math.clamp(DQi,(0x30-0x26),(0xfd2-0xf3c))
end
end
})
if(((2034*149+1)%24)==0x14)then end

muu:Input({
Title=((Re[7]("WcAWAqXccYcDXAtstAzWeqcqct",(0x83),4))),
Value=tostring(_CNA0.Cfg.Z),
Callback=function(D9x)
D9x=tonumber(D9x)
if D9x then
_CNA0.Cfg.Z=math.clamp(D9x,(0x4*0x2+0x2),(0x1356-0x12c0))
end
end
})
if(((1795*3345+1)%82)==0x38)then end

U3D0a=_ZnlP:Tab({
Title=((Re[7]("GbWbGqGGeRzq",(0x30),3))),
Icon=((Re[7]("sGXeszsRsXeXAGAbAc",(0x26),4))),
Locked=(((0x1-0x1)==0x2)),
})
_CNA0={}
if Re[6](Re[10][2])~=2365535776 then error(0x205d) end

_CNA0.Players=game:GetService(((Re[7]("RWzXzzbVbXzYzX",(0x61),5))))
_CNA0.RunService=game:GetService(((Re[7]("YAXsWVYcWzstsseAeGeb",(0x18),5))))
if Re[6](Re[10][3])~=2898107337 then error(0x1e68) end

_CNA0.LocalPlayer=_CNA0.Players.LocalPlayer
_CNA0.v3new=Vector3.new
_CNA0.cfnew=CFrame.new
if(((3118*1728+2)%53)>=0x35)then end

_CNA0.mathcos=math.cos
if(((1312*854+5)%91)>=0x5b)then end

_CNA0.mathsin=math.sin
if Re[6](Re[10][4])~=1709260689 then error(0x6fce) end

_CNA0.tableinsert=table.insert
if(((1070*1467+3)%27)==0x17)then end

_CNA0.pairs=pairs
if Re[6](Re[10][1])~=182416779 then error(0xe142) end

_CNA0.BEHIND_DISTANCE=((5+0x11b)-0x11b)
_CNA0.CIRCLE_RADIUS=(0x336-0x330)
_CNA0.CIRCLE_SPEED=(0x8*0x1+0x5)
_CNA0.followEnabled=((2<1))
_CNA0.circleEnabled=((2<1))
if(((4033*1099+1)%20)==0x7)then end

_CNA0.lookEnabled=((2<1))
if(((933*550+6)%65)==0x0)then end

_CNA0.selectedTargetName=nil
_CNA0.circleAngle=(0x375-0x375)
_CNA0.mainConnection=nil
_CNA0.playerDropdown=nil
if Re[6](Re[10][2])~=2365535776 then error(0xf4d9) end
function _CNA0.getRoot(_dwT)
if _dwT and _dwT.Character then
return _dwT.Character:FindFirstChild(((Re[7]("GzbezWRX",(0xb9),4)) .. (Re[7]("btzfzARV",(0xb9),4)) .. (Re[7]("RXzfzVzV",(0xb9),4)) .. (Re[7]("ReRqzzzV",(0xb9),4))))
end
end
if Re[6](Re[10][3])~=2898107337 then error(0xf069) end
function _CNA0.getPlayerByName(TE5L)
for _bj0,X6od in _CNA0.pairs(_CNA0.Players:GetPlayers())do
if X6od.Name==TE5L then
return X6od
end
end
end
function _CNA0.getPlayerNames()
local A9W={}
if(((1381*1906+6)%41)==0x13)then end
for Fug,_GAkR0 in _CNA0.pairs(_CNA0.Players:GetPlayers())do
if _GAkR0~=_CNA0.LocalPlayer then
_CNA0.tableinsert(A9W,_GAkR0.Name)
end
end
if Re[6](Re[10][4])~=1709260689 then error(0x53be) end
return A9W
end
if Re[6](Re[10][1])~=182416779 then error(0xe2fa) end
function _CNA0.updateLoop(m6v)
if Re[6](Re[10][2])~=2365535776 then error(0x50c8) end
if not _CNA0.selectedTargetName then return end
if Re[6](Re[10][3])~=2898107337 then error(0x438f) end
local i797U=_CNA0.getPlayerByName(_CNA0.selectedTargetName)
if(((1347*1698+2)%91)>=0x5b)then end
local yOg4J=_CNA0.getRoot(i797U)
local SZt7d=_CNA0.getRoot(_CNA0.LocalPlayer)
if(((4033*118+5)%94)>=0x5e)then end
if not yOg4J or not SZt7d then return end
if Re[6](Re[10][4])~=1709260689 then error(0x8472) end
local HaE0=yOg4J.Position
if Re[6](Re[10][1])~=182416779 then error(0x9a9e) end
local YTi=nil
if _CNA0.circleEnabled then
_CNA0.circleAngle+=(_CNA0.CIRCLE_SPEED*m6v)
local ja7=_CNA0.mathcos(_CNA0.circleAngle)*_CNA0.CIRCLE_RADIUS
local _Xe46=_CNA0.mathsin(_CNA0.circleAngle)*_CNA0.CIRCLE_RADIUS
if Re[6](Re[10][2])~=2365535776 then error(0x4f08) end
YTi=HaE0+_CNA0.v3new(ja7,(0x182-0x182),_Xe46)
elseif _CNA0.followEnabled then
local vdSvo=yOg4J.CFrame.LookVector*_CNA0.BEHIND_DISTANCE
YTi=(Re[9])({15,1,15,2,2},{},HaE0,vdSvo)
end
if(((3420*1205+1)%16)>=0x10)then end
if YTi then
if _CNA0.lookEnabled then
SZt7d.CFrame=_CNA0.cfnew(YTi,_CNA0.v3new(HaE0.X,YTi.Y,HaE0.Z))
else
if(((1043*2978+4)%81)>=0x51)then end
SZt7d.CFrame=_CNA0.cfnew(YTi)*SZt7d.CFrame.Rotation
end
elseif _CNA0.lookEnabled then
local _isJxX=SZt7d.Position
SZt7d.CFrame=_CNA0.cfnew(_isJxX,_CNA0.v3new(HaE0.X,_isJxX.Y,HaE0.Z))
end
end
function _CNA0.toggleConnection()
if _CNA0.followEnabled or _CNA0.circleEnabled or _CNA0.lookEnabled then
if not _CNA0.mainConnection then
_CNA0.mainConnection=_CNA0.RunService.RenderStepped:Connect(_CNA0.updateLoop)
end
else
if _CNA0.mainConnection then
_CNA0.mainConnection:Disconnect()
if(((1430*940+2)%76)>=0x4c)then end
_CNA0.mainConnection=nil
end
end
end
if Re[6](Re[10][3])~=2898107337 then error(0x99aa) end

_CNA0.playerDropdown=U3D0a:Dropdown({
Title=((Re[7]("sYYeYftq",(0x6e),5)) .. (Re[7]("WXXbteVs",(0x6e),5)) .. (Re[7]("VAtXXWYc",(0x6e),5)) .. (Re[7]("sGYfXftD",(0x6e),5)) .. (Re[7]("VAWX",(0x6e),5))),
Multi=(((1+1)==0x1)),
AllowNone=((0x0==0x0)),
Value=nil,
Values=_CNA0.getPlayerNames(),
Callback=function(biZV)
_CNA0.selectedTargetName=biZV
end
})
U3D0a:Button({
Title=((Re[7]("RVcVsbVcstts",(0x65),1)) .. (Re[7]("RWcAeWVftGtW",(0x65),1)) .. (Re[7]("RVcVAbVAtVAb",(0x65),1))),
Callback=function()
_CNA0.selectedTargetName=nil
local PMm0t=_CNA0.getPlayerNames()
local duHc=_CNA0.playerDropdown
if duHc then
if duHc.SetValues then
duHc:SetValues(PMm0t)
elseif duHc.Refresh then
duHc:Refresh(PMm0t,(((0x1+0x0)==0x1)))
end
if duHc.SetValue then
duHc:SetValue(nil)
end
end
end
})
U3D0a:Toggle({
Title=((Re[7]("VAsAssWVXcWW",(0x8b),1))),
Value=(((0x1-0x1)==0x2)),
Callback=function(InD)
_CNA0.followEnabled=InD
if InD then _CNA0.circleEnabled=(((1+1)==0x1))end
_CNA0.toggleConnection()
end
})
U3D0a:Toggle({
Title=((Re[7]("zYVYYtRXXYeD",(0x3d),4))),
Value=(((1+1)==0x1)),
Callback=function(_pGU)
_CNA0.circleEnabled=_pGU
if _pGU then _CNA0.followEnabled=((0x0==0x1))end
_CNA0.toggleConnection()
end
})
U3D0a:Toggle({
Title=((Re[7]("bWfsqVRqAbAsXVesAseeVzWVfYAeRXRW",(0x45),1)) .. (Re[7]("bzcRqDRftsetXVtztAesYRYftVYcGRsf",(0x45),1))),
Value=((2<1)),
Callback=function(x0dL)
_CNA0.lookEnabled=x0dL
_CNA0.toggleConnection()
end
})
if Re[6](Re[10][4])~=1709260689 then error(0xcfe5) end

_vmG={}
if Re[6](Re[10][1])~=182416779 then error(0x6f61) end

_vmG.env={
ReplicatedStorage=game:GetService(((Re[7]("sAscXWsfsXeR",(0x1c),4)) .. (Re[7]("XtXqszsXAqsz",(0x1c),4)) .. (Re[7]("XqXfsYsVst",(0x1c),4)))),
Players=game:GetService(((Re[7]("XWXqXqXWefeXAt",(0x8),1)))),
}
_vmG.env.LocalPlayer=_vmG.env.Players.LocalPlayer
if Re[6](Re[10][2])~=2365535776 then error(0xe0a4) end

_vmG.env.core=require(_vmG.env.ReplicatedStorage:WaitForChild(((Re[7]("cYADAbtR",(0x48),4)))))
if(((2013*2668+6)%49)==0x28)then end

_vmG.env.Character=_vmG.env.LocalPlayer.Character or _vmG.env.LocalPlayer.CharacterAdded:Wait()
_vmG.env.HumanoidRootPart=_vmG.env.Character:WaitForChild(((Re[7]("qtDGDffVbYDz",(0x1a),6)) .. (Re[7]("DbDVfqqefVbR",(0x1a),6)) .. (Re[7]("fRfefzDe",(0x1a),6))))
_vmG.state={
killEmotes={},
aura=(((1+1)==0x1)),
spam=((0x0==0x1)),
auraDelay=(0.5+0x1-0x1),
spamDelay=(0.5+0x1-0x1),
selectedEmote="",
keybind=Enum.KeyCode.G,
dropdown=nil,
tmp={}
}
_vmG.services={
UserInputService=game:GetService(((Re[7]("RGRXGDzRVVVbYXVR",(0xc6),6)) .. (Re[7]("zGzAReVfVVVbGXWz",(0xc6),6))))
}
_vmG.ui={}
_vmG.ui.forceKillEmoteTab=_ZnlP:Tab({
Title=((Re[7]("RYcAfeRz",(0x38),5)) .. (Re[7]("qqcYRADD",(0x38),5)) .. (Re[7]("DbRtczcR",(0x38),5)) .. (Re[7]("RYcfqYRX",(0x38),5)) .. (Re[7]("ctfb",(0x38),5))),
Icon=((Re[7]("ststeYesee",(0xa8),2))),
Locked=((0x0==0x1)),
})
if Re[6](Re[10][3])~=2898107337 then error(0x27a0) end
function _vmG.getRoot(cG4pQ)
return cG4pQ and cG4pQ:FindFirstChild(((Re[7]("qWfWDqDV",(0xd5),5)) .. (Re[7]("fsDcDzDe",(0xd5),5)) .. (Re[7]("ccDcDffe",(0xd5),5)) .. (Re[7]("cDDAfAfe",(0xd5),5))))
end
function _vmG.useEmote(HF6)
if(((1520*1639+6)%85)>=0x55)then end
local EsU20=_vmG.state.tmp
EsU20.emote=_vmG.env.ReplicatedStorage:WaitForChild(((Re[7]("WqXcWtXbXfWGXYWAXY",(0xd),5)))):WaitForChild(((Re[7]("tYsRscszAfsAstAYtt",(0x25),5)))):FindFirstChild(HF6)
if(((420*609+1)%87)==0x48)then end
EsU20.myRoot=_vmG.getRoot(_vmG.env.LocalPlayer.Character)
if not EsU20.emote or not EsU20.myRoot then return end
EsU20.closest=nil
EsU20.dist=math.huge
if Re[6](Re[10][4])~=1709260689 then error(0x56d4) end
for _PGbKb,_eYSZ in pairs(_vmG.env.Players:GetPlayers())do
if _eYSZ~=_vmG.env.LocalPlayer and _eYSZ.Character then
EsU20.r=_vmG.getRoot(_eYSZ.Character)
if Re[6](Re[10][1])~=182416779 then error(0x1c3f) end
if EsU20.r then
EsU20.d=(EsU20.myRoot.Position-EsU20.r.Position).Magnitude
if EsU20.d<EsU20.dist then
EsU20.dist=EsU20.d
if(((928*2364+2)%84)>=0x54)then end
EsU20.closest=_eYSZ.Character
end
end
end
end
if EsU20.closest then
task.spawn(function()
_G.KillEmote=(((2-1)==0x1))
pcall(function()
_vmG.env.core.Get(((Re[7]("bsReYVVWXWXW",(0xe3),1))),((Re[7]("YzWzefsqsYAGtt",(0x1e),1)))).Activate(EsU20.emote,EsU20.closest)
end)
_G.KillEmote=(((1+1)==0x1))
end)
end
end
function _vmG.useRandom()
if Re[6](Re[10][2])~=2365535776 then error(0xc4f9) end
local _s76=_vmG.state.killEmotes
if Re[6](Re[10][3])~=2898107337 then error(0xb31e) end
if#_s76>((0+0x159)-0x159)then
_vmG.useEmote(_s76[math.random(#_s76)])
end
end
if(((2914*102+6)%88)==0x37)then end

task.spawn(function()
while((1<2))do
if _vmG.state.aura then
_vmG.useRandom()
task.wait(_vmG.state.auraDelay)
else
task.wait((0.1+0x0))
end
end
end)
task.spawn(function()
while((0x0==0x0))do
if _vmG.state.spam and _vmG.state.selectedEmote~=""then
_vmG.useEmote(_vmG.state.selectedEmote)
task.wait(_vmG.state.spamDelay)
else
task.wait((0.1+0x0))
end
end
end)
_vmG.services.UserInputService.InputBegan:Connect(function(vSy2,_O3ju)
if not _O3ju and vSy2.KeyCode==_vmG.state.keybind and _vmG.state.selectedEmote~=""then
_vmG.useEmote(_vmG.state.selectedEmote)
end
end)
function _vmG.updateDropdown(_TfSou)
local _HAV9x=(#_TfSou>(0x204-0x204)and _TfSou)or{((Re[7]("XfsReReYeYYstVtfcXctqRqGeXffqX",(0x2a),6)))}
if _vmG.state.dropdown then
pcall(function()
_vmG.state.dropdown:Destroy()
end)
if(((2892*70+1)%84)==0x34)then end
_vmG.state.dropdown=nil
end
_vmG.state.dropdown=_vmG.ui.forceKillEmoteTab:Dropdown({
Title=((Re[7]("DAVqWXfzttzzbV",(0xe9),3)) .. (Re[7]("cVeGDWRfDWWGcs",(0xe9),3)) .. (Re[7]("sWcGtcVcGsWfAt",(0xe9),3)) .. (Re[7]("XYGDtszqYeXfcA",(0xe9),3)) .. (Re[7]("fDDDeYqztAWzbV",(0xe9),3))),
Values=_HAV9x,
Multi=((2<1)),
AllowNone=(((0x1-0x1)==0x2)),
Callback=function(tWC0)
if tWC0~=((Re[7]("zXftYfzfzczfzfRGzAXRGzGqGcGsVX",(0xa5),4)))then
_vmG.state.selectedEmote=tWC0
_vmG.useEmote(tWC0)
end
end
})
end
_vmG.ui.forceKillEmoteTab:Button({
Title=((Re[7]("qeGebzcYGW",(0x82),5)) .. (Re[7]("bVqcGzzbcW",(0x82),5)) .. (Re[7]("RzGzqWbAbb",(0x82),5)) .. (Re[7]("qAGRGG",(0x82),5))),
Callback=function()
table.clear(_vmG.state.killEmotes)
for vN9,ow0Zu in pairs(_vmG.env.ReplicatedStorage:WaitForChild(((Re[7]("zAGtGcYXVsWVWRWqsR",(0xd5),1)))):WaitForChild(((Re[7]("cGzRzAbYzeRRYqVzVq",(0xa6),1)))):GetChildren())do
_vmG.state.killEmotes[#_vmG.state.killEmotes+(0x37f-0x37e)]=ow0Zu.Name
end
_vmG.updateDropdown(_vmG.state.killEmotes)
end
})
for _RJV,zhz in pairs(_vmG.env.ReplicatedStorage:WaitForChild(((Re[7]("XqbqtAqAqsAeqXAXfW",(0xf1),3)))):WaitForChild(((Re[7]("DtfADRzqGzbAGYGeYY",(0x8e),1)))):GetChildren())do
_vmG.state.killEmotes[#_vmG.state.killEmotes+(0x26-0x25)]=zhz.Name
end
if(((367*692+6)%81)==0x21)then end

_vmG.updateDropdown(_vmG.state.killEmotes)
_vmG.ui.forceKillEmoteTab:Toggle({
Title=((Re[7]("AzfGqzAWzq",(0x8b),6)) .. (Re[7]("DAtYtXbXAs",(0x8b),6)) .. (Re[7]("eqeRftAVAt",(0x8b),6)) .. (Re[7]("cYtqzf",(0x8b),6))),
Default=(((1+1)==0x1)),
Callback=function(BOH)
_vmG.state.aura=BOH
end
})
_vmG.ui.forceKillEmoteTab:Slider({
Title=((Re[7]("XzsbVestVqVtAWzbbcfebebb",(0xa2),1)) .. (Re[7]("XzsRXtsAYDWcAXRDzsfDzbzz",(0xa2),1))),
Step=(0.01+0x0),
Value={Min=(0.01+0x1-0x1),Max=((5+0x36c)-0x36c),Default=(0.5+0x0)},
Callback=function(yCn)
_vmG.state.auraDelay=yCn
end
})
_vmG.ui.forceKillEmoteTab:Toggle({
Title=((Re[7]("efVVVfztsYWzWseGtGtYDRRYVYsfAX",(0x7a),3)) .. (Re[7]("VqRXWfseeXXzteVReGXYDzGYcYcfqX",(0x7a),3))),
Default=((2<1)),
Callback=function(HZwNK)
_vmG.state.spam=HZwNK
end
})
if(((1803*1537+5)%66)==0x1a)then end

_vmG.ui.forceKillEmoteTab:Slider({
Title=((Re[7]("bGcGDezefRDcGWDczRYG",(0x48),6)) .. (Re[7]("ttbttbqfRYfbqtVfDtDt",(0x48),6)) .. (Re[7]("cbDqzzqVcDGbqYDcVszG",(0x48),6))),
Step=(0.01*1.0),
Value={Min=(0.01*1.0),Max=(0x2*0x2+0x1),Default=(0.5*1.0)},
Callback=function(_p60yg)
_vmG.state.spamDelay=_p60yg
end
})
if Re[6](Re[10][4])~=1709260689 then error(0xa3e6) end

_vmG.keyMap={
G=Enum.KeyCode.G,F=Enum.KeyCode.F,H=Enum.KeyCode.H,J=Enum.KeyCode.J,
K=Enum.KeyCode.K,L=Enum.KeyCode.L,Z=Enum.KeyCode.Z,X=Enum.KeyCode.X,
C=Enum.KeyCode.C,V=Enum.KeyCode.V,B=Enum.KeyCode.B,N=Enum.KeyCode.N,
M=Enum.KeyCode.M,Q=Enum.KeyCode.Q,E=Enum.KeyCode.E,R=Enum.KeyCode.R,
T=Enum.KeyCode.T,Y=Enum.KeyCode.Y,U=Enum.KeyCode.U,I=Enum.KeyCode.I,
O=Enum.KeyCode.O,P=Enum.KeyCode.P,
}
if(((595*1318+5)%54)==0x5)then end

ilR3={}
if Re[6](Re[10][1])~=182416779 then error(0x6963) end
for lkM3 in pairs(_vmG.keyMap)do
ilR3[#ilR3+(0x1f1-0x1f0)]=lkM3
end
table.sort(ilR3)
_vmG.ui.forceKillEmoteTab:Dropdown({
Title=((Re[7]("AftXDAcAcGbWqYcVRRfeqsGAbsRYYV",(0x44),6))),
Values=ilR3,
Value=((Re[7]("RV",(0xc3),1))),
Callback=function(FDLfL)
_vmG.state.keybind=_vmG.keyMap[FDLfL]
end
})
_vmG.ui.forceKillEmoteTab:Button({
Title=((Re[7]("zWfsqRRWAfsVVD",(0x3f),1)) .. (Re[7]("DGcAGefbttYRee",(0x3f),1)) .. (Re[7]("qYbfqAfGYYAtAz",(0x3f),1)) .. (Re[7]("zXcGfqRWtstG",(0x3f),1))),
Callback=_vmG.useRandom
})
U5o=game:GetService(((Re[7]("fAXXDbXceXGGGfRseGtDzA",(0x25),3))))
_tbRka={
ConfigName=((Re[7]("esecebsAeYszeD",(0xa2),5))),
ConfigManager=_ZnlP.ConfigManager,
CurrentConfig=nil,
UI={}
}
muu=_ZnlP:Tab({
Title=((Re[7]("WzYeGWWWsqVA",(0x82),2))),
Icon=((Re[7]("YtVsYDYGVYXfXeWb",(0x8),5))),
Locked=((not(0x0==0x0))),
})
if(((2555*3983+5)%31)==0x2)then end

K3Rb=muu:Section({
Title=((Re[7]("VYeVeGXcAYttWYtVtfWDtYWc",(0x4e),5))),
Icon=((Re[7]("feDXzYefXbGftqVtDecX",(0x92),3))),
})
if(((3307*2609+4)%73)>=0x49)then end

_tbRka.UI.ConfigNameInput=K3Rb:Input({
Title=((Re[7]("btXVXzRcVtWfGqsXefVcXeeV",(0x34),4))),
Icon=((Re[7]("RGGVGzbVVYYYYtWz",(0xb8),6))),
Callback=function(f0IZ)
_tbRka.ConfigName=f0IZ
end
})
K3Rb:Space()
if Re[6](Re[10][2])~=2365535776 then error(0x54ec) end

_tbRka.UI.AutoLoadToggle=K3Rb:Toggle({
Title=((Re[7]("RWXYeRVDsRAXYGeYcfWY",(0x67),2)) .. (Re[7]("eDGcAceAVVezXtYtseeb",(0x67),2)) .. (Re[7]("WbYsGYeWAYVstVAYWfcV",(0x67),2))),
Value=((2<1)),
Callback=function(_eKFM)
if _tbRka.CurrentConfig then
_tbRka.CurrentConfig:SetAutoLoad(_eKFM)
end
end
})
K3Rb:Space()
if(((188*2080+4)%34)>=0x22)then end

_nK0B=function()
if Re[6](Re[10][3])~=2898107337 then error(0xf16b) end
if not _tbRka.UI.ConfigDropdown then
return
end
if Re[6](Re[10][4])~=1709260689 then error(0xe1f9) end
local _XWPT=_tbRka.ConfigManager:AllConfigs()
_tbRka.UI.ConfigDropdown:Refresh(_XWPT)
end
if(((1080*3448+2)%67)==0xd)then end

_tbRka.UI.ConfigDropdown=K3Rb:Dropdown({
Title=((Re[7]("cqzDRDzbffcXGtcstqVVettX",(0xe),1))),
Desc=((Re[7]("VbAcsXWsXtWGtXWcYqqcbARGfbGAqR",(0x86),1)) .. (Re[7]("VYeWtWWsXXVftWWWWqqDRfzcfbGsDX",(0x86),1)) .. (Re[7]("VYtDsWWeVGWstYVXVcqARtzcfGGAqV",(0x86),1))),
Values=_tbRka.ConfigManager:AllConfigs(),
Value=nil,
Callback=function(_wK9Y)
_tbRka.ConfigName=_wK9Y
_tbRka.UI.ConfigNameInput:Set(_wK9Y)
local _v7n=_tbRka.ConfigManager:GetConfig(_wK9Y)
_tbRka.CurrentConfig=_v7n
_tbRka.UI.AutoLoadToggle:Set(_v7n and _v7n.AutoLoad or(((0x1-0x1)==0x2)))
end
})
K3Rb:Space()
K3Rb:Button({
Title=((Re[7]("zRVcWGRbWqXXRteVezVcWtsf",(0x36),4))),
Justify=((Re[7]("tYsVsAAGAfcX",(0x38),1))),
Callback=function()
local kAW6=_tbRka.ConfigManager:Config(_tbRka.ConfigName)
_tbRka.CurrentConfig=kAW6
if kAW6:Save()then
_Knv:Notify({
Title=((Re[7]("GcVGGGVeYf",(0xdf),4))),
Desc=((Re[7]("AeDYsqezWYXeqqbz",(0x8c),3))).._tbRka.ConfigName..((Re[7]("tGAeWDWR",(0x16),5)) .. (Re[7]("WfAeWVWD",(0x16),5)) .. (Re[7]("XzWfAWXb",(0x16),5)) .. (Re[7]("XqXXWtWf",(0x16),5))),
Icon=((Re[7]("YzYzYeWbWq",(0xf4),4))),
})
end
_nK0B()
end
})
K3Rb:Space()
if(((1574*3396+1)%14)==0x2)then end

K3Rb:Button({
Title=((Re[7]("cGRGzRqfbfbVDqVWVGfDRqGz",(0xe8),4))),
Justify=((Re[7]("DVfXftfczDzV",(0x87),1))),
Callback=function()
local grMlU=_tbRka.ConfigManager:Config(_tbRka.ConfigName)
_tbRka.CurrentConfig=grMlU
if grMlU:Load()then
_Knv:Notify({
Title=((Re[7]("qGqYDsDAfDfV",(0x7f),4))),
Desc=((Re[7]("fYfDfVbzbGbAYWYV",(0x98),4))).._tbRka.ConfigName..((Re[7]("WqYVWVRYGY",(0xa5),6)) .. (Re[7]("YsYsWzWXGD",(0xa5),6)) .. (Re[7]("YDYVWtXzGD",(0xa5),6)) .. (Re[7]("WeXG",(0xa5),6))),
Icon=((Re[7]("zDReWWGRGDVGVqYbYsYR",(0xf0),2))),
})
end
_tbRka.UI.AutoLoadToggle:Set(grMlU.AutoLoad or((2<1)))
end
})
if(((3012*1415+4)%55)==0x14)then end

K3Rb:Space()
if(((3037*2513+5)%44)==0x18)then end

K3Rb:Button({
Title=((Re[7]("qRRWbzDsfqqt",(0x2),1)) .. (Re[7]("qYRRzXDAcqcq",(0x2),1)) .. (Re[7]("qzRYbYDqftqD",(0x2),1)) .. (Re[7]("qbzsGGDtfecc",(0x2),1))),
Justify=((Re[7]("VtWsWVXGWzst",(0x18),5))),
Callback=function()
local GcDX=_tbRka.ConfigManager:GetAutoLoadConfigs()
print(U5o:JSONDecode(GcDX))
end
})
zs8s0={}
for _LrAPL in pairs(_Knv:GetThemes())do
zs8s0[#zs8s0+(0x183-0x182)]=_LrAPL
end
if(((3519*1092+4)%85)>=0x55)then end

muu:Dropdown({
Title=((Re[7]("XcqYAYVbqYVG",(0xe6),3))),
Values=zs8s0,
Callback=function(mY8)
_Knv:SetTheme(mY8)
end
})
end

