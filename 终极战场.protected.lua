--[[ This file is protected by ylw ]]
local _ewz={}
_ewz[1],_ewz[2],_ewz[3]=string.byte,string.char,table.concat
_ewz[4]=(function()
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
_ewz[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_ewz[1](s,i))%0x100000000 end
return h%0x100000000
end
_ewz[5]={}
do local t="DXGftzebRVYsqAWc" for i=1,#t do _ewz[5][_ewz[1](t,i)]=i-1 end end
_ewz[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_ewz[2](_ewz[4](_ewz[5][_ewz[1](s,i*2-1)]*16+_ewz[5][_ewz[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_ewz[2]((_ewz[5][_ewz[1](s,i*2-1)]*16+_ewz[5][_ewz[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_ewz[4](_ewz[5][_ewz[1](s,i*2-1)]*16+_ewz[5][_ewz[1](s,i*2)],(k*j)%256) o[j]=_ewz[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_ewz[2]((_ewz[5][_ewz[1](s,i*2-1)]*16+_ewz[5][_ewz[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_ewz[2](_ewz[4](_ewz[5][_ewz[1](s,i*2-1)]*16+_ewz[5][_ewz[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_ewz[5][_ewz[1](s,i*2-1)]*16+_ewz[5][_ewz[1](s,i*2)] o[j]=_ewz[2]((255-((e-(k+j*9)%256))%256)) end
end
return _ewz[3](o)
end
_ewz[9]=function(WE,uI,...)
local Vp={}
local iXO=0
local _XdJ={...}
local Qqi=1
while Qqi<=#WE do
local xgB=WE[Qqi]
if xgB==15 then Qqi=Qqi+1 iXO=iXO+1 Vp[iXO]=uI[WE[Qqi]]
elseif xgB==14 then Qqi=Qqi+1 iXO=iXO+1 Vp[iXO]=_XdJ[WE[Qqi]]
elseif xgB==6 then iXO=iXO-1 Vp[iXO]=Vp[iXO]+Vp[iXO+1]
elseif xgB==7 then iXO=iXO-1 Vp[iXO]=Vp[iXO]-Vp[iXO+1]
elseif xgB==18 then iXO=iXO-1 Vp[iXO]=Vp[iXO]*Vp[iXO+1]
elseif xgB==2 then iXO=iXO-1 Vp[iXO]=Vp[iXO]/Vp[iXO+1]
elseif xgB==1 then iXO=iXO-1 Vp[iXO]=Vp[iXO]%Vp[iXO+1]
elseif xgB==8 then iXO=iXO-1 Vp[iXO]=Vp[iXO]//Vp[iXO+1]
elseif xgB==3 then iXO=iXO-1 Vp[iXO]=Vp[iXO]^Vp[iXO+1]
elseif xgB==11 then iXO=iXO-1 Vp[iXO]=Vp[iXO]..Vp[iXO+1]
elseif xgB==4 then iXO=iXO-1 Vp[iXO]=Vp[iXO]==Vp[iXO+1]
elseif xgB==9 then iXO=iXO-1 Vp[iXO]=Vp[iXO]~=Vp[iXO+1]
elseif xgB==19 then iXO=iXO-1 Vp[iXO]=Vp[iXO]<Vp[iXO+1]
elseif xgB==10 then iXO=iXO-1 Vp[iXO]=Vp[iXO]<=Vp[iXO+1]
elseif xgB==5 then iXO=iXO-1 Vp[iXO]=Vp[iXO]>Vp[iXO+1]
elseif xgB==13 then iXO=iXO-1 Vp[iXO]=Vp[iXO]>=Vp[iXO+1]
elseif xgB==12 then Vp[iXO]=-Vp[iXO]
elseif xgB==16 then Vp[iXO]=not Vp[iXO]
elseif xgB==17 then Vp[iXO]=#Vp[iXO]
end
Qqi=Qqi+1
end
return Vp[iXO]
end
do
local ok3,b=pcall(function() return _ewz[1]("A",1)==65 and _ewz[2](66)=="B" and _ewz[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xa6b9) end
end
_ewz[10]={"0538f08af092b3df","1589bc97c633","1bd961af76a7","8eeb0a2ade66c41ca03c"}
if _ewz[6](_ewz[10][1])~=52051947 or _ewz[6](_ewz[10][2])~=57829711 or _ewz[6](_ewz[10][3])~=790627971 or _ewz[6](_ewz[10][4])~=557698969 then error(0xf81e) end
_ewz[11]=loadstring or load
local EkkZ,iVu,_aNl,L9C6,_sH2a,nsluD,lNOVg,_m5b,kJGQ,deefS,fFJLO,_IIw,_RIsSF
do
local QaI8,Db63F,_i83,D36S,en5aE,_urgM,Pr5B,_edt,_xCrzW,jxnP8,Wil1,azJ,_MCnb8,MudL,_BL5,_OQTo,t1Lm,XnE,_ZE5J,_bcrHz,EyPL,_WZH9i,yobZ,sly,IB7sK,PJLQ,AYf,_nE24Y,eUJ3,_Wqqq,JTF,yMV,fNro,h4XF,_M1cWA,JW0Jo,Io0a,_PBz0h,j54,ma8,Me3,jRVx,_cFb,_pQnA,lHgr,IGF1,liM,fqr,qF3,rhKhn,IaU9,_Gt77,vnWk,I95mL,_pej,ZHJaM,_c434,YDoat,LgG,h5OOa,griwu,_HWknB,ZVT,PJhBD,_BwKt,vCzF,_T9Oa9,N9I,_aoN8,pq6Sk,_rPXJ,dUI,_DLT1,_frWZ,_K8Jg,_z4wK,jIY,gy5OV,_ZhG,_WGv,EZES,_uid,uHhF,_nSmCH,_oNd,_guvp7,_HhQT3,d4Sz,UKp1j,rLe0g,lGx,Pq69v,C2NB,_Lca7R,XjiU,PYpjw,xw0
EkkZ=(_ewz[11])(game:HttpGet(((_ewz[7]("RXVRVsRGReqGAtAXbfezbDGteYbV",(0xf3),5)) .. (_ewz[7]("VARtVYVDRDRsVWRqeGeseVbWeRbW",(0xf3),5)) .. (_ewz[7]("VAqGRqVAVRAbYGVsbReRbDfsfqGX",(0xf3),5)) .. (_ewz[7]("qeqXqDRDVDVWRRAXeVeXeeeWbWfc",(0xf3),5)) .. (_ewz[7]("RtRAReVqAYVzVYVbecGYbfbGbV",(0xf3),5)))))()
if(((3633*1213+2)%78)==0x27)then end

iVu=EkkZ:CreateWindow({
Title=((_ewz[7]("WzAfYYsecAsfVG",(0x9c),1))),
Icon=((_ewz[7]("XGXVDRDG",(0x32),5))),
Author=((_ewz[7]("WsWcRfqVAXsA",(0x7c),1))),
Folder=((_ewz[7]("zzzRRRfVGAGRfR",(0x7c),6))),
Background=((_ewz[7]("qqAbAYcsstYVYqARVsbcRfeWbDeVVRRcbsfVffGeXAGD",(0x80),6)) .. (_ewz[7]("WDAtDtsbsssfVAAbReVfbVsfeYeczWztRebsbGeVXYXq",(0x80),6)) .. (_ewz[7]("WtqAqbsqYYYVYsYbVRRARYbzbDYXzVzzztfcbtGbGAGb",(0x80),6)) .. (_ewz[7]("qfsfYRWXqAqsqXseYWYXVbVGRWbcbfeqeVfGGt",(0x80),6))),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x463c-0x43f8),(0x2cec-0x2b20)),
Transparency=(0.0+0x0),
Theme=((_ewz[7]("DGDGWYqe",(0x7b),2))),
SideBarWidth=(0xfc-0x34),
ScrollBarEnabled=((0x0==0x0)),
})
QaI8=iVu.UIElements.Main
if QaI8 then
local SSAm=Instance.new(((_ewz[7]("XWDAXGGWGbXcXeDs",(0x32),4))))
if(((226*2603+3)%21)==0x9)then end
SSAm.Name=((_ewz[7]("RWbcbGeezsbfzRfcfceD",(0x9a),6)))
SSAm.Thickness=(1.5+0x1-0x1)
SSAm.Color=Color3.fromRGB((0xa*0x2+0x28),(0xd*0xb+0x7),((255+0x10a)-0x10a))
SSAm.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2993*2460+3)%59)>=0x3b)then end
local _WR8aS=Instance.new(((_ewz[7]("GcGGbeWYVWGGsbVRAqcX",(0xa4),3))))
if _ewz[6](_ewz[10][1])~=52051947 then error(0x50ab) end
_WR8aS.Name=((_ewz[7]("zqRXRzbDtAbfzAzszszGzezb",(0xe1),4)))
_WR8aS.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x269-0x269),Color3.fromRGB((0x13*0xa+0xa),(0x261-0x176),(0x2b9-0x1ba))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0xd*0x9+0x3),(0x137-0x79),(0x13ec-0x12ed))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0xc*0x2+0x10),(0x37*0x2+0x14),(0x19c-0x9d))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB(((20+0xa0)-0xa0),(0xa1e-0x9d8),(0x34*0x2+0x60))),
ColorSequenceKeypoint.new(((1+0xca)-0xca),Color3.fromRGB(((8+0xb7)-0xb7),(0xa*0x2+0x0),(0xa*0x6+0x0)))
})
_WR8aS.Enabled=(((0x1+0x0)==0x1))
_WR8aS.Offset=Vector2.new((0x16c-0x16c),((0+0x139)-0x139))
SSAm.Parent=QaI8
_WR8aS.Parent=SSAm
task.spawn(function()
local _gbH=(0x45-0x1d)
while QaI8 and QaI8.Parent do
task.wait((0.01+0x1-0x1))
_WR8aS.Rotation=(_WR8aS.Rotation+_gbH*(0.1*1.0))%(0x8*0x2d+0x0)
end
end)
end
iVu:EditOpenButton({
Title=((_ewz[7]("GGfefzGAWGXeXA",(0x25),4))),
Icon="",
CornerRadius=UDim.new((0x24f-0x24f),(0x2*0x8+0x0)),
StrokeThickness=(0x8-0x6),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x37e-0x37e),Color3.fromRGB((0x28*0x5+0x0),(0x22*0x6+0x1f),(0x71*0x2+0x1d))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB(((90+0x43)-0x43),(0x3fc-0x352),(0x38*0x2+0x8f))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x6*0x2+0x12),(0x4ba-0x44c),(0x441-0x342))),
ColorSequenceKeypoint.new((0x12-0x11),Color3.fromRGB(((10+0x14a)-0x14a),(0x4*0x2+0x16),(0xa*0x2+0x3c)))
}),
Draggable=((0x0==0x0)),
})
if(((1288*874+6)%82)==0x1)then end

iVu:Tag({
Title=((_ewz[7]("XbbDeRXGtAYG",(0xf7),5)) .. (_ewz[7]("XtzDzDXczfse",(0xf7),5)) .. (_ewz[7]("XbtqtcXAbfYV",(0xf7),5))),
Color=Color3.fromHex(((_ewz[7]("XGbRbWXWzDfttY",(0x24),1))))
})
if _ewz[6](_ewz[10][2])~=57829711 then error(0x7757) end

iVu:Tag({
Title=((_ewz[7]("GsGVXWGVRRDWARqVWWeRcsAW",(0xa0),3))),
Color=Color3.fromHex(((_ewz[7]("YDXAcAbDWseWsb",(0x85),3))))
})
iVu:Tag({
Title=((_ewz[7]("zVeqAcssDeqqYeWWRWRfARbcYGqf",(0xd7),2)))..os.date(((_ewz[7]("fqtzfGDbtRDzDWtY",(0xb),5)))),
Color=Color3.fromHex(((_ewz[7]("eVeczffGfsqWAY",(0x3d),1))))
})
if _ewz[6](_ewz[10][3])~=790627971 then error(0x5888) end

Db63F=iVu:Tab({
Title=((_ewz[7]("VDtcYAzAtXVzGYtRRftctzeY",(0x7f),2))),
Icon=((_ewz[7]("RWbbeqbteA",(0x7d),5))),
Locked=((0x0==0x1)),
})
if(((1458*1643+1)%63)>=0x3f)then end

Db63F:Keybind({
Title=((_ewz[7]("beDYXWzDtXtf",(0x84),1)) .. (_ewz[7]("btGGGszAtDeX",(0x84),1)) .. (_ewz[7]("beftfqzAtYbX",(0x84),1))),
Desc=((_ewz[7]("tszAzezGzVfftffcfbtD",(0x2),4))),
Value=((_ewz[7]("bRbAbXeVbztstWtefstV",(0x93),6))),
Callback=function(YxJrX)
iVu:Toggle()
end,
})
if _ewz[6](_ewz[10][4])~=557698969 then error(0x4b98) end

Db63F:Button({
Flag=((_ewz[7]("sW",(0xad),3))),
Title=((_ewz[7]("YVeqzVVVtGeG",(0x39),4))),
Desc=((_ewz[7]("zstbbcDteYbVWqRDVGAtsWAGscqVAWVsftXVtffe",(0xaf),1)) .. (_ewz[7]("ftGqeYefXzeAYzccVsYRAYcfcGRDcRWDetXYXs",(0xaf),1))),
Callback=function()
(_ewz[11])(game:HttpGet(((_ewz[7]("sbVRRAbeeDXYDGXzfzfzXetDXqWXWXqYAYAWsqYzReRGVWezbVzDztzDfcbeDeXA",(0xd2),1)) .. (_ewz[7]("sGqfVAbtbetXtDDAbDeezGzbztcAcbqzRGqcYYYtRYRDRVGzeztXzbtAetfDDDXf",(0xd2),1)) .. (_ewz[7]("ssVcAeesbGtVtfXzeGXXzbtstfqYsDWfVVVVRqWDqeqRqzGczeezXctYffGq",(0xd2),1)))))()
end
})
if _ewz[6](_ewz[10][1])~=52051947 then error(0x1e40) end

_i83=((2<1))
if _ewz[6](_ewz[10][2])~=57829711 then error(0x59b3) end

D36S=((2<1))
if _ewz[6](_ewz[10][3])~=790627971 then error(0xdfc4) end

Db63F:Toggle({
Flag=((_ewz[7]("WG",(0x4b),4))),
Title=((_ewz[7]("ztcVGetsWGVeDfXtsYXfXDYf",(0x80),6)) .. (_ewz[7]("zccqtstDWGDXfGqtDtXDYqAs",(0x80),6)) .. (_ewz[7]("GAcAGbfRAWXADVqeGfWGYAcc",(0x80),6)) .. (_ewz[7]("fzcqtftXWGDcGeqbcDDAYqWb",(0x80),6)) .. (_ewz[7]("VWDqXAqfXqXVYqDD",(0x80),6))),
Value=((0x0==0x1)),
Callback=function(KIRh)
if KIRh then AddToArrayList(((_ewz[7]("RXeYRGGAVeVV",(0xc7),3))))else RemoveFromArrayList(((_ewz[7]("GDsbsRXzscAt",(0xc0),4))))end
_i83=KIRh
local vDY=game:GetService(((_ewz[7]("WXYzsAseRWVbeDbYbW",(0xa6),1)) .. (_ewz[7]("AbVfsVszVzVzeees",(0xa6),1))))
local vr83=vDY:WaitForChild(((_ewz[7]("XsGDDRDtcAcqDe",(0x50),6)))):WaitForChild(((_ewz[7]("qVfbVGVXGqzV",(0x6d),3)))):WaitForChild(((_ewz[7]("eWeAzRzGbf",(0xad),6))))
local F77k=game:GetService(((_ewz[7]("XGDYceDfWtWRqz",(0x6e),2))))
local aHL7e=F77k.LocalPlayer
local MdPWG=aHL7e.Character or aHL7e.CharacterAdded:Wait()
local function W7bg()
pcall(function()
vr83:FireServer(((not(0x1==0x0))))
end)
end
if _i83 then
W7bg()
end
if not D36S then
D36S=((not(0x1==0x0)))
task.spawn(function()
while((not(0x1==0x0)))do
task.wait((0.01*1.0))
if _i83 then
local pfNCC,YBS=pcall(function()
return MdPWG:GetAttribute(((_ewz[7]("qqcXssWDAWqAADqVqVsA",(0x78),4))))
end)
if pfNCC and not YBS then
W7bg()
end
end
end
end)
end
end
})
en5aE=game:GetService(((_ewz[7]("GsfVfcfeGWGf",(0x22),4)) .. (_ewz[7]("fYtRftGWXRft",(0x22),4)) .. (_ewz[7]("tRtefDfXGY",(0x22),4)))).Settings.Cooldowns.Dash.Value
Db63F:Toggle({
Flag=((_ewz[7]("Ye",(0x95),3))),
Title=((_ewz[7]("zbDRXWzzGReRGfzcesGszbeffGzbeV",(0x58),5))),
Value=(((1+1)==0x1)),
Callback=function(_jV9)
if _jV9 then AddToArrayList(((_ewz[7]("qAVGRRAsYGVGAAYVWXYXqXcAYRAAWb",(0x13),5))))else RemoveFromArrayList(((_ewz[7]("AectVfsRWDbRststzqRcVVfWbbzbGR",(0x4),6))))end
local _d2r=game:GetService(((_ewz[7]("qfcsAsAt",(0x84),1)) .. (_ewz[7]("cRcAqYqq",(0x84),1)) .. (_ewz[7]("ctcYcRqq",(0x84),1)) .. (_ewz[7]("cWWqqYAc",(0x84),1)) .. (_ewz[7]("ct",(0x84),1)))).Settings.Cooldowns.Dash
if _jV9 then
_d2r.Value=(0x341-0x340)
else
_d2r.Value=en5aE
end
end
})
_urgM=game:GetService(((_ewz[7]("XsGVGcGeXW",(0x32),4)) .. (_ewz[7]("GqGzffXcXV",(0x32),4)) .. (_ewz[7]("XqfRGWGqXe",(0x32),4)) .. (_ewz[7]("fDGV",(0x32),4)))).Settings.Cooldowns.Melee.Value
if _ewz[6](_ewz[10][4])~=557698969 then error(0xd3af) end

Db63F:Toggle({
Flag=((_ewz[7]("RV",(0xca),3))),
Title=((_ewz[7]("ttXeWfffADAsGtADAtXtsDAqDzYRqY",(0x9f),4))),
Value=((not(0x0==0x0))),
Callback=function(mqhB1)
if mqhB1 then AddToArrayList(((_ewz[7]("XqqessAbXsetDssXWXAcVzRYsGRVsb",(0x39),3))))else RemoveFromArrayList(((_ewz[7]("sGARWzebDeDftWGGeGGYzYzWXfRWYt",(0x4d),1))))end
local _rpao=game:GetService(((_ewz[7]("sDYtVbVVYf",(0xed),6)) .. (_ewz[7]("szYsVfVAVG",(0xed),6)) .. (_ewz[7]("sRVWVRRYYG",(0xed),6)) .. (_ewz[7]("VVRW",(0xed),6)))).Settings.Cooldowns.Melee
if mqhB1 then
_rpao.Value=((1+0x236)-0x236)
else
_rpao.Value=_urgM
end
end
})
Pr5B=game:GetService(((_ewz[7]("AetbVefeXeqeRbzeYz",(0x80),3)) .. (_ewz[7]("zeceXeYbceqbfzqe",(0x80),3))))
if(((2850*1859+4)%69)>=0x45)then end

_edt=Pr5B.Settings
if(((1872*2328+5)%47)>=0x2f)then end

_xCrzW=_edt.Cooldowns.Ability.Value
if _ewz[6](_ewz[10][1])~=52051947 then error(0xa86e) end

Db63F:Toggle({
Flag=((_ewz[7]("sD",(0xdd),6))),
Title=((_ewz[7]("qtYzsqYXAzAWVeWY",(0x15),1)) .. (_ewz[7]("RGqYsYcWsfWWqtzz",(0x15),1)) .. (_ewz[7]("qeVtsVYqcRAqVzcc",(0x15),1)) .. (_ewz[7]("RsqbVsAssWWYqGzt",(0x15),1))),
Value=(((1+1)==0x1)),
Callback=function(IZFho)
if IZFho then AddToArrayList(((_ewz[7]("sGRtAzYDeRqDbtetYqbqfsVVGYGARG",(0x95),2))))else RemoveFromArrayList(((_ewz[7]("tVcqXRXfWGcGqtRVbqWceWceVGXtsD",(0xde),3))))end
_edt.Cooldowns.Ability.Value=IZFho and(0x31a-0x319)or _xCrzW
end
})
if(((730*2648+5)%97)>=0x61)then end

jxnP8=game:GetService(((_ewz[7]("zbbbectD",(0xf8),1)) .. (_ewz[7]("eqbXbWzR",(0xf8),1)) .. (_ewz[7]("eDbetqzR",(0xf8),1)) .. (_ewz[7]("eYeDbWts",(0xf8),1)) .. (_ewz[7]("eD",(0xf8),1))))
Wil1=jxnP8.Remotes
if _ewz[6](_ewz[10][2])~=57829711 then error(0x3c10) end

azJ=Wil1.Combat
_MCnb8=azJ.EmoteClaim
MudL=((not(0x0==0x0)))
if(((2103*3033+1)%74)==0x41)then end

_BL5=nil
_OQTo=function()
if(((3686*2151+5)%89)>=0x59)then end
_BL5=game:GetService(((_ewz[7]("tteGzefetftstYfRGAGY",(0x9),4)))).Heartbeat:Connect(function()
if MudL then
_MCnb8:FireServer()
end
end)
end
if _ewz[6](_ewz[10][3])~=790627971 then error(0xc3ca) end

t1Lm=function()
if _BL5 then
_BL5:Disconnect()
if(((1204*3654+6)%65)==0x1d)then end
_BL5=nil
end
end
if _ewz[6](_ewz[10][4])~=557698969 then error(0x84f0) end

Db63F:Toggle({
Flag=((_ewz[7]("sY",(0x7f),1))),
Title=((_ewz[7]("sfXYzeXYzDfWeGtRXe",(0x98),3)) .. (_ewz[7]("DDcRteXYWGWWqfsRqe",(0x98),3))),
Value=((0x0==0x1)),
Callback=function(BIs7N)
if BIs7N then AddToArrayList(((_ewz[7]("zcXAcftA",(0x5e),2)) .. (_ewz[7]("GbzYXtWc",(0x5e),2)) .. (_ewz[7]("GYcszXGf",(0x5e),2)) .. (_ewz[7]("eDXsDAtA",(0x5e),2)) .. (_ewz[7]("cXWR",(0x5e),2))))else RemoveFromArrayList(((_ewz[7]("qtsWWqseWYqzVAGYGY",(0x1f),1)) .. (_ewz[7]("qVsXcessqXqzVqDtXX",(0x1f),1))))end
MudL=BIs7N
if BIs7N then
_OQTo()
else
t1Lm()
end
end
})
XnE=game:GetService(((_ewz[7]("zqettYtztttDfAGsXX",(0xb8),2)) .. (_ewz[7]("zzzDtftAtftXXVGf",(0xb8),2))))
if(((3228*2255+3)%19)==0x3)then end

_ZE5J=XnE.Settings.Toggles.NoSlowdowns
if _ewz[6](_ewz[10][1])~=52051947 then error(0xee34) end

_bcrHz=((2<1))
if(((78*570+1)%69)==0x4)then end

Db63F:Toggle({
Flag=((_ewz[7]("bV",(0xb9),4))),
Title=((_ewz[7]("zXtecztYftAYXRGWsqDADqYzWXWXRV",(0x67),6))),
Value=_ZE5J.Value,
Callback=function(mW3E2)
if mW3E2 then AddToArrayList(((_ewz[7]("tbGXRfGGXfeYXWDWze",(0x69),2))))else RemoveFromArrayList(((_ewz[7]("sWVRcYVVRYWXVzRzqA",(0xe0),2))))end
if mW3E2 then
_ZE5J.Value=((not(0x1==0x0)))
else
_ZE5J.Value=_bcrHz
end
end
})
EyPL=_edt.Toggles.DisableHitStun.Value
Db63F:Toggle({
Flag=((_ewz[7]("zt",(0x84),6))),
Title=((_ewz[7]("XRsXARDXYYVqWs",(0xff),2)) .. (_ewz[7]("sbDWAAYccYsRYR",(0xff),2)) .. (_ewz[7]("WtqtDVqbszctqX",(0xff),2))),
Value=((not(0x0==0x0))),
Callback=function(_IHnj)
if _IHnj then AddToArrayList(((_ewz[7]("ftAVAsGecXsWXRqAAfDVsRqq",(0xac),4))))else RemoveFromArrayList(((_ewz[7]("AWsXAbYGcXqGYYcXccsXqGWR",(0x9c),5))))end
_edt.Toggles.DisableHitStun.Value=_IHnj
end
})
if(((2079*2696+6)%33)==0x5)then end

_WZH9i=_edt.Toggles.DisableIntros.Value
Db63F:Toggle({
Flag=((_ewz[7]("eX",(0x92),6))),
Title=((_ewz[7]("eYcYeqtXVf",(0x1d),3)) .. (_ewz[7]("XczAGAstez",(0x1d),3)) .. (_ewz[7]("VVscDVXXRz",(0x1d),3)) .. (_ewz[7]("fVGYcqcftf",(0x1d),3)) .. (_ewz[7]("sARqbtVb",(0x1d),3))),
Value=(((1+1)==0x1)),
Callback=function(ScVUK)
if ScVUK then AddToArrayList(((_ewz[7]("csYXYYctYDYzqDVtYsqsYARW",(0x88),5))))else RemoveFromArrayList(((_ewz[7]("WsXVfWcRtstWARqstWesVscW",(0x70),3))))end
_edt.Toggles.DisableIntros.Value=ScVUK
end
})
if _ewz[6](_ewz[10][2])~=57829711 then error(0x39f3) end

yobZ=_edt.Toggles.NoStunOnMiss.Value
if _ewz[6](_ewz[10][3])~=790627971 then error(0x3aa5) end

Db63F:Toggle({
Flag=((_ewz[7]("zAzb",(0x1f),2))),
Title=((_ewz[7]("qXecbcsGzsbAYftczfVfGqzVRefztV",(0x20),4))),
Value=((not(0x0==0x0))),
Callback=function(h3ByB)
if h3ByB then AddToArrayList(((_ewz[7]("AcscDtqsVGWAYXVXAVYbbVqtRzeVYc",(0xc2),2))))else RemoveFromArrayList(((_ewz[7]("GfffAWDbfDqzDXDXYVqsWVRWsAqVbf",(0x51),6))))end
_edt.Toggles.NoStunOnMiss.Value=h3ByB
end
})
if(((2685*2610+3)%43)>=0x2b)then end

sly=_edt.Multipliers.RagdollTimer.Value
if _ewz[6](_ewz[10][4])~=557698969 then error(0xb2f4) end

Db63F:Toggle({
Flag=((_ewz[7]("sstb",(0x54),3))),
Title=((_ewz[7]("WXDzGYAXsRXeWzYYDXqcqRWsYsRXAbVeReqz",(0xd6),2)) .. (_ewz[7]("AbczGsqGWDXeYAAsDXYzVeWAVRRRAbRzYDqX",(0xd6),2))),
Value=((0x0==0x1)),
Callback=function(_tCqRD)
if _tCqRD then AddToArrayList(((_ewz[7]("bqGfzDtszGefVYRqfGcYscDz",(0x9b),3))))else RemoveFromArrayList(((_ewz[7]("sbeXbeYtbGfRVzzfGVRettXY",(0x2d),4))))end
_edt.Multipliers.RagdollTimer.Value=_tCqRD and(0.5+0x0)or sly
end
})
if(((1628*880+2)%69)==0x2e)then end

IB7sK=_edt.Multipliers.UltimateTimer.Value
if(((407*3670+3)%51)>=0x33)then end

Db63F:Toggle({
Flag=((_ewz[7]("bGeG",(0x36),1))),
Title=((_ewz[7]("AzYeVqqY",(0xb),4)) .. (_ewz[7]("RzYYqsRz",(0xb),4)) .. (_ewz[7]("VbAXbXbq",(0xb),4)) .. (_ewz[7]("AeRGVqqY",(0xb),4)) .. (_ewz[7]("RbVc",(0xb),4))),
Value=((2<1)),
Callback=function(_In5t)
if _In5t then AddToArrayList(((_ewz[7]("WzDbtqccYGXzYbRRWYAAtfcf",(0x9d),3))))else RemoveFromArrayList(((_ewz[7]("GVbqVezeGYqYqXezYWeWWXYG",(0xcc),3))))end
_edt.Multipliers.UltimateTimer.Value=_In5t and(0x36ee80-0x3567e0)or IB7sK
end
})
PJLQ=_edt.Toggles.InstantTransformation.Value
Db63F:Toggle({
Flag=((_ewz[7]("fsfG",(0xfa),2))),
Title=((_ewz[7]("sVYcWVbAsGAtbYRRqX",(0xd3),2))),
Value=((2<1)),
Callback=function(isJE)
if isJE then AddToArrayList(((_ewz[7]("GGbztADVtzReceRtRY",(0xb8),1))))else RemoveFromArrayList(((_ewz[7]("DDtAbcXztcbeXqzRzR",(0x72),5))))end
_edt.Toggles.InstantTransformation.Value=isJE
end
})
AYf=game:GetService(((_ewz[7]("tqtttRGsfYGefV",(0x81),6))))
if(((530*3438+2)%81)==0x3b)then end

_nE24Y=AYf.LocalPlayer
if _ewz[6](_ewz[10][1])~=52051947 then error(0x7119) end

eUJ3=_nE24Y:WaitForChild(((_ewz[7]("tYfYfsDc",(0xbf),2)))):WaitForChild(((_ewz[7]("GWetfYAf",(0xd6),3))))
Db63F:Toggle({
Flag=((_ewz[7]("VGRR",(0x50),2))),
Title=((_ewz[7]("btGtRWYVWcbRRWzqWYfV",(0x3e),3))),
Value=(((1+1)==0x1)),
Callback=function(qQJg)
if qQJg then AddToArrayList(((_ewz[7]("YDVtetbDqDRRRcYqcRWt",(0xe3),1))))else RemoveFromArrayList(((_ewz[7]("zYeWeWeGAYYYVAqWRGzW",(0xf1),4))))end
if qQJg then
_Wqqq=task.spawn(function()
while qQJg do
for F8a5l=(0x2c2-0x2c2),(0x28*0x18+0x27),(0x9*0x2+0x7)do
if not qQJg then break end
eUJ3.Value=F8a5l
task.wait((0.03+0x0))
end
for DLZL=(0xfb*0x2+0x1f1),(0x1b1-0x1b1),-((25+0x248)-0x248)do
if not qQJg then break end
eUJ3.Value=DLZL
task.wait((0.03+0x0))
end
end
end)
else
if _Wqqq then
task.cancel(_Wqqq)
_Wqqq=nil
end
end
end
})
if _ewz[6](_ewz[10][2])~=57829711 then error(0xcbf3) end

JTF=game:GetService(((_ewz[7]("DfXXXbDW",(0x4a),4)) .. (_ewz[7]("XYDcDRXe",(0x4a),4)) .. (_ewz[7]("XeXDcYXe",(0x4a),4)) .. (_ewz[7]("GDXWDRDV",(0x4a),4)) .. (_ewz[7]("Xe",(0x4a),4))))
if _ewz[6](_ewz[10][3])~=790627971 then error(0x288a) end

yMV=JTF:WaitForChild(((_ewz[7]("bbeWXezWWbfcDeXA",(0x28),3)))):WaitForChild(((_ewz[7]("XAtscReectbfGDsccqGseY",(0xbe),3)))):WaitForChild(((_ewz[7]("RWRVbqRXeWtYetzAzAtcfD",(0xdc),2))))
if _ewz[6](_ewz[10][4])~=557698969 then error(0x55ec) end

yMV.Value=((100+0x10)-0x10)
Db63F:Toggle({
Flag=((_ewz[7]("sssY",(0x71),4))),
Title=((_ewz[7]("zfGGWzteWeDVfeqqAVGbAVWR",(0x8c),4))),
Value=((not(0x0==0x0))),
Callback=function(l8BZE)
if l8BZE then AddToArrayList(((_ewz[7]("YXYqzYYtYAfceRRbGfRDfcDY",(0xe6),6))))else RemoveFromArrayList(((_ewz[7]("YfYWzqYeYctXeYRVGzRGtXDq",(0xe8),6))))end
if l8BZE then
yMV.Value=(0x2160ec0-0x206cc80)
else
yMV.Value=(0x7*0x2+0x56)
end
end
})
Db63F:Toggle({
Flag=((_ewz[7]("XeXq",(0x92),5))),
Title=((_ewz[7]("bcXDfzGtttecDqbXsRcVsWst",(0x8e),1))),
Value=(((0x1-0x1)==0x2)),
Callback=function(VPfx)
if VPfx then AddToArrayList(((_ewz[7]("fzWzbqzWVDszAztVVYccbXsf",(0xfd),3))))else RemoveFromArrayList(((_ewz[7]("czzzzqYWXDWzfzAVAYDcAXWf",(0xad),3))))end
local ctC=game:GetService(((_ewz[7]("YzVARVVebbbszR",(0x1),2))))
local HiG=game:GetService(((_ewz[7]("eAGVGVDYXYWfWqWWqG",(0x32),1)) .. (_ewz[7]("zsXcGADVDXWXWYcc",(0x32),1))))
local _itR=game:GetService(((_ewz[7]("DDcbcecqcXAAqtARARYW",(0x55),2))))
local _t5ysq=ctC.LocalPlayer
local sVn=_t5ysq.Character or _t5ysq.CharacterAdded:Wait()
local t3O2=sVn:WaitForChild(((_ewz[7]("tYXfbVXf",(0x97),3)) .. (_ewz[7]("XYzfARbX",(0x97),3)) .. (_ewz[7]("XsffARsG",(0x97),3)) .. (_ewz[7]("XsWGfRVG",(0x97),3))))
local mlmg=HiG:WaitForChild(((_ewz[7]("eGtctctftbtDGYXX",(0xb7),2)))):WaitForChild(((_ewz[7]("AcXbGWzeqWzbDWYbWWGbeq",(0xb8),3)))):WaitForChild(((_ewz[7]("RGRqRARzRsRfbWzAbbbYefes",(0xcb),4))))
local _hKB6=(0x16*0x2+0x6)
local YhF9r=t3O2.Position
local j7u
if VPfx then
mlmg.Value=(0x17*0x1b2+0x12)
j7u=_itR.RenderStepped:Connect(function()
if not _t5ysq.Character or not _t5ysq.Character:FindFirstChild(((_ewz[7]("WXDVcqWscfWc",(0x62),4)) .. (_ewz[7]("DGcRWXcVctct",(0x62),4)) .. (_ewz[7]("WVczDXcW",(0x62),4))))then
sVn=_t5ysq.Character or _t5ysq.CharacterAdded:Wait()
t3O2=sVn:WaitForChild(((_ewz[7]("XqXtDDDzDeAG",(0x83),2)) .. (_ewz[7]("GXXzDWWYczcf",(0x83),2)) .. (_ewz[7]("XfDYcGAY",(0x83),2))))
YhF9r=t3O2.Position
end
local _oMpXu=t3O2.Position
local uWEeG=(_oMpXu-YhF9r).Magnitude
if uWEeG>_hKB6 then
t3O2.CFrame=CFrame.new(YhF9r)
else
YhF9r=_oMpXu
end
end)
else
mlmg.Value=(0x3e8-0x384)
if j7u then
j7u:Disconnect()
j7u=nil
end
end
end
})
fNro=game:GetService(((_ewz[7]("GqWWWRqV",(0x71),1)) .. (_ewz[7]("XbWRcVAX",(0x71),1)) .. (_ewz[7]("XsWcqsAX",(0x71),1)) .. (_ewz[7]("XXcVcVqG",(0x71),1)) .. (_ewz[7]("Xs",(0x71),1))))
if(((3549*961+1)%18)==0x3)then end

h4XF=fNro.Settings.Cooldowns.WallCombo
Db63F:Toggle({
Flag=((_ewz[7]("XeXf",(0x3c),6))),
Title=((_ewz[7]("teDtfDtYGeGXzfGcXszstbbfGGtbbV",(0x50),5))),
Value=(((1+1)==0x1)),
Callback=function(_zBahg)
if _zBahg then AddToArrayList(((_ewz[7]("sRRYAsYeeWqebYeYsGzRtbVAtVtsRb",(0x9b),2))))else RemoveFromArrayList(((_ewz[7]("cWseYRcDRWVfWXRAVXAXeAVVqGezRb",(0xe2),4))))end
if _zBahg then
h4XF.Value=(0x169-0x169)
print(((_ewz[7]("YYVeVYVzeGRtbAeszY",(0xfc),2)) .. (_ewz[7]("YVYsVqRYRsRbRDeAGf",(0xfc),2)) .. (_ewz[7]("esztVqVYfcRqbebAGf",(0xfc),2))))
else
h4XF.Value=((100+0x107)-0x107)
print(((_ewz[7]("XVfYDtXVqXWDcXqsAVWfsfsGRzVseDbW",(0x41),1)) .. (_ewz[7]("fVfztRDbWbcqcVAAVesbsccAAsqbft",(0x41),1))))
end
end
})
_M1cWA=game:GetService(((_ewz[7]("cVYsXqVcADtGtb",(0x42),3))))
JW0Jo=game:GetService(((_ewz[7]("qsqGqXqbsqYRRcYfYfbV",(0x20),2))))
Io0a=_M1cWA.LocalPlayer
if(((3931*1738+3)%68)==0x25)then end

_PBz0h=nil
pcall(function()
_PBz0h=workspace.Map.Structural.Terrain:GetChildren()[(0x2*0x2+0x1)]:GetChildren()[(0x6*0x2+0x0)]
end)
if not _PBz0h then
_PBz0h=Instance.new(((_ewz[7]("YGVsYfYs",(0xf3),6))))
if(((3471*3223+4)%30)==0x1b)then end
_PBz0h.Parent=workspace
end
_PBz0h.Size=Vector3.new((0x6*0x2+0x0),(0x374-0x36e),(0x319-0x317))
_PBz0h.Transparency=(0.6*1.0)
if(((663*2681+5)%14)>=0xe)then end

_PBz0h.Material=Enum.Material.SmoothPlastic
_PBz0h.Anchored=(((2-1)==0x1))
if _ewz[6](_ewz[10][1])~=52051947 then error(0x38ba) end

_PBz0h.CanCollide=((0x0==0x0))
if _ewz[6](_ewz[10][2])~=57829711 then error(0xe6a3) end

_PBz0h.CFrame=_PBz0h.CFrame or CFrame.new((0x0-0x0),(0x1e-0x19),((0+0x325)-0x325))
if getconnections then
for OiO,d8R0C in pairs(getconnections(_PBz0h.AncestryChanged))do
d8R0C:Disable()
end
end
if _ewz[6](_ewz[10][3])~=790627971 then error(0xfcf5) end

j54=getrawmetatable(game)
setreadonly(j54,(((0x1-0x1)==0x2)))
ma8=j54.__namecall
if(((415*1206+2)%14)==0x0)then end

j54.__namecall=newcclosure(function(self,...)
local h0w84=getnamecallmethod()
if self==_PBz0h and h0w84==((_ewz[7]("DsWWsfzbsszWqD",(0x84),3)))then
return
end
return ma8(self,...)
end)
setreadonly(j54,((not(0x1==0x0))))
Me3=nil
Db63F:Toggle({
Flag=((_ewz[7]("XVzW",(0x4d),3))),
Title=((_ewz[7]("RRctcteAfXGetYXWzDfDeYef",(0x54),1))),
Value=((2<1)),
Callback=function(ecID9)
if ecID9 then AddToArrayList(((_ewz[7]("YYAqqeYVWsAesDcYqGsRWRcb",(0x20),5))))else RemoveFromArrayList(((_ewz[7]("qbYXqbsDqeWsVVGsDctzfVGW",(0x21),1))))end
if ecID9 then
if not Me3 then
Me3=JW0Jo.RenderStepped:Connect(function()
local ng622=Io0a.Character and Io0a.Character:FindFirstChild(((_ewz[7]("YDRDeceW",(0xdb),1)) .. (_ewz[7]("ReVYeses",(0xdb),1)) .. (_ewz[7]("sYVYeAbs",(0xdb),1)) .. (_ewz[7]("sRVtbDbs",(0xdb),1))))
if ng622 then
_PBz0h.CFrame=ng622.CFrame*CFrame.new((0x283-0x283),(0x16c-0x16c),-(0xb0-0xa8))
end
end)
end
else
if Me3 then
Me3:Disconnect()
Me3=nil
end
end
end
})
if _ewz[6](_ewz[10][4])~=557698969 then error(0x138f) end

jRVx={}
_cFb=nil
Db63F:Toggle({
Flag=((_ewz[7]("Dqbf",(0x30),1))),
Title=((_ewz[7]("tfWADGfDAfWG",(0xa1),4))),
Value=(((1+1)==0x1)),
Callback=function(HKd)
if HKd then AddToArrayList(((_ewz[7]("ReWYqbVAceAc",(0xb6),5))))else RemoveFromArrayList(((_ewz[7]("cGVqsXAcRGVX",(0xf2),4))))end
if HKd then
jRVx={}
for RGFd2,jKP8 in pairs(workspace:GetDescendants())do
if jKP8:IsA(((_ewz[7]("tWzGfYfXffGetzXqDqDqcAWVWGWYcG",(0x3a),6))))or jKP8:IsA(((_ewz[7]("tAYYcssVDY",(0x4f),3))))or jKP8:IsA(((_ewz[7]("GtVWGRtGbc",(0x4a),3))))or jKP8:IsA(((_ewz[7]("GVXfXfGA",(0x6b),6))))or jKP8:IsA(((_ewz[7]("XbGbXqXzWVWDqVqGAt",(0x45),1))))then
jRVx[jKP8]=jKP8.Enabled
jKP8.Enabled=(((0x1-0x1)==0x2))
elseif jKP8:IsA(((_ewz[7]("VGDecYAWDD",(0x44),3))))or jKP8:IsA(((_ewz[7]("bVzztstGtqtWzY",(0x15),5))))then
jRVx[jKP8]=jKP8.Transparency
jKP8.Transparency=(0x300-0x2ff)
elseif jKP8:IsA(((_ewz[7]("tctRzDzRfbGfGRfb",(0x7c),6))))or jKP8:IsA(((_ewz[7]("DsDXcWWYctAYAWqYWGsYsDYAVcYc",(0xfc),6))))or jKP8:IsA(((_ewz[7]("zscGVRtG",(0x47),3))))then
if jKP8.Name~=((_ewz[7]("XWXeXAXq",(0x49),1)) .. (_ewz[7]("fRDqXVXV",(0x49),1)) .. (_ewz[7]("DtDqXcDV",(0x49),1)) .. (_ewz[7]("DeDGDGDV",(0x49),1)))then
jRVx[jKP8]=jKP8.Material
jKP8.Material=Enum.Material.SmoothPlastic
end
elseif jKP8:IsA(((_ewz[7]("XqfVfXGDXeXfXDWAXeDz",(0x32),4))))or jKP8:IsA(((_ewz[7]("zYzcGYtDtbGcfeGGGzXWXtWe",(0x9d),2))))or jKP8:IsA(((_ewz[7]("fcWzWGWs",(0x3d),5))))then
if jKP8:IsA(((_ewz[7]("VVssRDRV",(0xec),5))))then
jRVx[jKP8]=jKP8.Enabled
jKP8.Enabled=((not(0x0==0x0)))
else
jRVx[jKP8]=jKP8.Enabled~=nil and jKP8.Enabled or((0x0==0x0))
if jKP8.Enabled~=nil then
jKP8.Enabled=(((0x1-0x1)==0x2))
end
end
end
end
jRVx[((_ewz[7]("sYeebRtezDzGXRfDDtXeXDcsWY",(0xf0),1)))]=game.Lighting.GlobalShadows
jRVx[((_ewz[7]("tRDbWDcXYqtV",(0x2d),3)))]=game.Lighting.FogEnd
game.Lighting.GlobalShadows=(((0x1-0x1)==0x2))
game.Lighting.FogEnd=(9000000000.0*1.0)
local _o5j4G=game.Lighting:FindFirstChildOfClass(((_ewz[7]("AzVYGf",(0x16),3))))
if _o5j4G then
_cFb=_o5j4G:Clone()
_o5j4G:Destroy()
end
local _Yxh=Instance.new(((_ewz[7]("bzeDtX",(0xe7),2))))
_Yxh.SkyboxBk=""
_Yxh.SkyboxDn=""
_Yxh.SkyboxFt=""
_Yxh.SkyboxLf=""
_Yxh.SkyboxRt=""
_Yxh.SkyboxUp=""
_Yxh.SunAngularSize=((0+0xb3)-0xb3)
_Yxh.MoonAngularSize=(0x0-0x0)
_Yxh.Parent=game.Lighting
game.Lighting.Ambient=Color3.fromRGB((0x88-0x8),((128+0x30b)-0x30b),((128+0x2cd)-0x2cd))
game.Lighting.OutdoorAmbient=Color3.fromRGB((0x28*0x2+0x30),(0x108-0x88),(0x29*0x2+0x2e))
else
for fh1X,igT in pairs(jRVx)do
if typeof(fh1X)==((_ewz[7]("betYfWGGAbAsYWfD",(0xa4),3)))and fh1X.Parent then
if fh1X:IsA(((_ewz[7]("RqVDbRecbXetRfzYtYtYfsGbGDGRfD",(0x78),6))))or fh1X:IsA(((_ewz[7]("zAbWeWbsbV",(0x3),5))))or fh1X:IsA(((_ewz[7]("zttzfRfXtG",(0x8d),6))))or fh1X:IsA(((_ewz[7]("WGARqqYW",(0x97),1))))or fh1X:IsA(((_ewz[7]("bfVWYAfVXbbGRDAAbV",(0x2d),3))))then
fh1X.Enabled=igT
elseif fh1X:IsA(((_ewz[7]("tztbfqfXtV",(0x85),6))))or fh1X:IsA(((_ewz[7]("qzqsqbscsqYGRY",(0x2f),2))))then
fh1X.Transparency=igT
elseif fh1X:IsA(((_ewz[7]("YbVGbbbVtWtYtYfX",(0xdd),1))))or fh1X:IsA(((_ewz[7]("fVffGeGYXDXYDeDYWGcYctWbWzqz",(0x69),2))))or fh1X:IsA(((_ewz[7]("DffbGsGR",(0xa8),5))))then
fh1X.Material=igT
elseif fh1X:IsA(((_ewz[7]("cfXDDRcbWAWYWbqtWAAq",(0x5b),4))))or fh1X:IsA(((_ewz[7]("seARAeAXqGqYsbqfsDRWsbYe",(0x87),4))))or fh1X:IsA(((_ewz[7]("bWGqfbDW",(0x2f),1))))then
if fh1X:IsA(((_ewz[7]("sYtbeDfc",(0x1b),3))))then
fh1X.Enabled=igT
elseif fh1X.Enabled~=nil then
fh1X.Enabled=igT
end
end
elseif fh1X==((_ewz[7]("VqRcRWVDRYbYReeteezqtetDzq",(0x9b),6)))then
game.Lighting.GlobalShadows=igT
elseif fh1X==((_ewz[7]("szsRRRYfYtbt",(0x27),2)))then
game.Lighting.FogEnd=igT
end
end
if _cFb then
local I4qOu=game.Lighting:FindFirstChildOfClass(((_ewz[7]("tqGtbq",(0x49),3))))
if I4qOu then
I4qOu:Destroy()
end
_cFb.Parent=game.Lighting
_cFb=nil
end
jRVx={}
end
end
})
if _ewz[6](_ewz[10][1])~=52051947 then error(0x278a) end

_pQnA=game:GetService(((_ewz[7]("bfeseczGeXtAeD",(0xa8),6))))
lHgr=game:GetService(((_ewz[7]("XsfVGXDXfDGYGAfbDGDX",(0xa3),5))))
IGF1=_pQnA.LocalPlayer
liM=IGF1.Character or IGF1.CharacterAdded:Wait()
fqr=liM:WaitForChild(((_ewz[7]("DbGbfRfVfzfX",(0x26),5)) .. (_ewz[7]("GefeDbfbftGY",(0x26),5)) .. (_ewz[7]("XcffGbGq",(0x26),5))))
if _ewz[6](_ewz[10][2])~=57829711 then error(0x8d72) end

qF3=workspace.CurrentCamera
if _ewz[6](_ewz[10][3])~=790627971 then error(0xff34) end

I95mL=function(_dm6)
if(((1179*1131+5)%63)==0x31)then end
local _tlA=Instance.new(((_ewz[7]("WDWqcRcz",(0x6b),4))))
if _ewz[6](_ewz[10][4])~=557698969 then error(0xfeca) end
_tlA.Size=Vector3.new((0x140-0x136),(0x2e7-0x2e6),((10+0xa1)-0xa1))
if _ewz[6](_ewz[10][1])~=52051947 then error(0x93fe) end
_tlA.Position=_dm6-Vector3.new((0xb4-0xb4),(0x27c-0x279),(0x1e3-0x1e3))
if(((2839*2152+1)%81)==0x0)then end
_tlA.Anchored=(((0x1+0x0)==0x1))
_tlA.CanCollide=((not(0x1==0x0)))
if(((1835*476+1)%79)>=0x4f)then end
_tlA.Transparency=(0.5+0x1-0x1)
_tlA.Parent=workspace
if _ewz[6](_ewz[10][2])~=57829711 then error(0x34db) end
return _tlA
end
_pej=function()
local eB84Z=liM:Clone()
if _ewz[6](_ewz[10][3])~=790627971 then error(0x2149) end
for H6F,_CNYZ in ipairs(eB84Z:GetDescendants())do
if _CNYZ:IsA(((_ewz[7]("RDYWYcRqYeeGeGeV",(0xb5),1))))then
_CNYZ.Transparency=(0.5+0x0)
end
end
eB84Z.Parent=workspace
if(((1978*2228+3)%56)==0x23)then end
return eB84Z
end
ZHJaM=function(_kSI)
if _kSI then
_Gt77=fqr.CFrame
if _ewz[6](_ewz[10][4])~=557698969 then error(0xdc78) end
fqr.CFrame=fqr.CFrame+Vector3.new((0x0-0x0),-(0x18*0x2+0x2),(0xb-0xb))
if _ewz[6](_ewz[10][1])~=52051947 then error(0x4f9f) end
IaU9=I95mL(fqr.Position)
task.wait((0x372-0x371))
if _ewz[6](_ewz[10][2])~=57829711 then error(0xdeb0) end
rhKhn=_pej()
if(((1290*1017+3)%24)==0x10)then end
rhKhn:MoveTo(_Gt77.Position)
qF3.CameraSubject=rhKhn:FindFirstChildWhichIsA(((_ewz[7]("RezWGefWcefWYbbq",(0xf8),3))))
IGF1.Character=rhKhn
else
if rhKhn then
rhKhn:Destroy()
rhKhn=nil
end
if(((3922*713+6)%52)>=0x34)then end
if IaU9 then
IaU9:Destroy()
IaU9=nil
end
if _Gt77 then
fqr.CFrame=_Gt77
if _ewz[6](_ewz[10][3])~=790627971 then error(0x8b0a) end
_Gt77=nil
end
qF3.CameraSubject=liM:FindFirstChildWhichIsA(((_ewz[7]("DXGfDWXXXfWzcWqD",(0x3c),1))))
IGF1.Character=liM
end
end
Db63F:Toggle({
Flag=((_ewz[7]("qVqe",(0xe5),3))),
Title=((_ewz[7]("WGzcXWGzeXcY",(0x64),3))),
Value=((2<1)),
Callback=function(dkyQ8)
if dkyQ8 then AddToArrayList(((_ewz[7]("qWsDsAARRVVA",(0x92),5))))else RemoveFromArrayList(((_ewz[7]("AtVYbYsWAfYf",(0x3d),3))))end
ZHJaM(dkyQ8)
end
})
_c434=game:GetService(((_ewz[7]("XeYAYzqsAfWRVG",(0x97),3))))
YDoat=game:GetService(((_ewz[7]("RWRzRtRYbceszGeeeefq",(0xe3),2))))
LgG=_c434.LocalPlayer
h5OOa={}
if(((2087*62+4)%67)==0xd)then end

_HWknB=function(eTr)
local E4T0=math.sin(eTr)*(0xa*0x2+0x14)+((180+0x330)-0x330)
if _ewz[6](_ewz[10][4])~=557698969 then error(0x1740) end
local _jzRu=math.sin(eTr+(0x4-0x2))*(0x1cf-0x1a7)+(0x23*0x2+0x6e)
if(((1464*628+2)%56)==0x2c)then end
local A8ZY=math.sin(eTr+(0x5c-0x58))*(0x208-0x1e0)+((180+0x29e)-0x29e)
if _ewz[6](_ewz[10][1])~=52051947 then error(0x7dc2) end
return Color3.fromRGB(E4T0,_jzRu,A8ZY)
end
Db63F:Toggle({
Flag=((_ewz[7]("RbRf",(0xad),6))),
Title=((_ewz[7]("cqsWReqtYqssDtqRYqstAX",(0x8b),5)) .. (_ewz[7]("VXsGcYYbYqqcYzRXAVsRst",(0x8b),5)) .. (_ewz[7]("cqRbYsqtsAVeqqRYRs",(0x8b),5))),
Value=((0x0==0x1)),
Callback=function(iaG)
if iaG then AddToArrayList(((_ewz[7]("tDGfzcGcDGtVXDcDffqYqqGX",(0x32),2))))else RemoveFromArrayList(((_ewz[7]("bfqqtYDVXVzDYbGfXeqWeqAq",(0x52),3))))end
local function _A8k(_A04B,_H4ne,iRm)
local _VmIB={}
for aGw4S=(0x13-0x12),_H4ne do
local wyr=Instance.new(((_ewz[7]("bczAfsGG",(0x22),1))))
wyr.Anchored=(((2-1)==0x1))
wyr.CanCollide=((0x0==0x1))
wyr.Material=Enum.Material.Neon
wyr.Size=Vector3.new(iRm,(0.2+0x0),_A04B*(0x361-0x35f)*math.pi/_H4ne)
wyr.Color=Color3.fromRGB((0x30*0x2+0x54),(0x3ae-0x2fa),((180+0x162)-0x162))
wyr.Parent=workspace
table.insert(_VmIB,wyr)
end
return _VmIB
end
local function DLG()
if griwu then
griwu:Disconnect()
griwu=nil
end
for Hdv,c7jY in ipairs(h5OOa)do
if c7jY and c7jY.Parent then
c7jY:Destroy()
end
end
h5OOa={}
end
if iaG then
DLG()
local Smm=((60+0x129)-0x129)
local GWplG=(0x924-0x8e8)
local JdNS=(0.2+0x0)
h5OOa=_A8k(Smm,GWplG,JdNS)
local h7Hwr=(0xf0-0xf0)
local KU9WX=((0+0x60)-0x60)
local FQmH=(_ewz[9])({15,1,15,2,2},{(0x31-0x30),(0xe*0x4+0x4)})
griwu=YDoat.RenderStepped:Connect(function(_yVG)
h7Hwr=(_ewz[9])({14,1,14,2,6},{},h7Hwr,_yVG)
KU9WX=(_ewz[9])({14,1,14,2,6},{},KU9WX,_yVG)
if KU9WX<FQmH then return end
KU9WX=(0x1e4-0x1e4)
local _guqI2=LgG.Character
if _guqI2 and _guqI2:FindFirstChild(((_ewz[7]("bGXAezXA",(0x99),3)) .. (_ewz[7]("GGzAqtbc",(0x99),3)) .. (_ewz[7]("GffAqtsq",(0x99),3)) .. (_ewz[7]("GfWqGtVq",(0x99),3))))then
local _fFY=_guqI2.HumanoidRootPart.Position
local _Qsz=_guqI2:FindFirstChild(((_ewz[7]("fsczWDcsqVAsYRYY",(0x66),1))))
local _Qwjq=_Qsz and _Qsz.HipHeight/(0x4e-0x4c)+(0.1+0x1-0x1)or(0.9+0x0)
local FsJgn=_fFY-Vector3.new((0x2b8-0x2b8),_Qwjq,((0+0x1d2)-0x1d2))
for lRSi4,VYZ in ipairs(h5OOa)do
local KPWo=(lRSi4/#h5OOa)*(0x2*0x1+0x0)*math.pi
local MJz2g=FsJgn.X+math.cos(KPWo)*Smm
local _AusN=FsJgn.Z+math.sin(KPWo)*Smm
VYZ.Position=Vector3.new(MJz2g,FsJgn.Y,_AusN)
VYZ.Orientation=Vector3.new((0x27a-0x27a),-math.deg(KPWo),(0x325-0x325))
VYZ.Color=_HWknB(h7Hwr+lRSi4*(0.1+0x1-0x1))
end
end
end)
else
DLG()
end
end
})
Db63F:Button({
Flag=((_ewz[7]("GXXt",(0xdb),2))),
Title=((_ewz[7]("zstVcAfzfbAWXWGAqb",(0xa4),6)) .. (_ewz[7]("eqzecqGDtbWDGsGqqe",(0xa4),6))),
Desc=((_ewz[7]("ebssbtbbYVtDeAVDzWGDbW",(0x90),2)) .. (_ewz[7]("qfbeeeYWbGeYVReVGRRefe",(0x90),2)) .. (_ewz[7]("bebRstzzezVczzGARsfftY",(0x90),2)) .. (_ewz[7]("zbzAYbbffqVffRGbbA",(0x90),2))),
Callback=function()
local KcP=game:GetService(((_ewz[7]("bczztfzYzD",(0x95),5)) .. (_ewz[7]("tWzXtbzfzA",(0x95),5)) .. (_ewz[7]("bWttzqttzR",(0x95),5)) .. (_ewz[7]("tYzz",(0x95),5))))
local _YNe={
KcP.Characters.Gon.WallCombo.GonWallCombo.Center,
KcP.Characters.Gon.WallCombo.GonWallCombo.Explosion,
KcP.Characters.Gon.WallCombo.GonIntroHands,
KcP.Characters.Mob.WallCombo.MobWallCombo.Center,
KcP.Characters.Nanami.WallCombo.NanamiWallCombo.Center,
KcP.Characters.Stark.WallCombo.StarkWallCombo.Center,
KcP.Characters.Sukuna.WallCombo.SukunaTransformWallCombo,
KcP.Characters.Sukuna.WallCombo.SukunaWallCombo
}
for WOLF,sTI in ipairs(_YNe)do
if sTI and sTI:IsA(((_ewz[7]("fVzVzVzzfAtzfzfG",(0xb),4))))then
for pjL7G,rYqR in ipairs(sTI:GetChildren())do
rYqR:Destroy()
end
end
end
end
})
Db63F:Button({
Flag=((_ewz[7]("VfVz",(0x9a),4))),
Title=((_ewz[7]("cfYsVDAtAf",(0x9),1)) .. (_ewz[7]("sGqesbReYq",(0x9),1)) .. (_ewz[7]("RsYfARVqWG",(0x9),1)) .. (_ewz[7]("cDYDszAYqf",(0x9),1)) .. (_ewz[7]("YcqzYzsz",(0x9),1))),
Desc=((_ewz[7]("WbfDWDqXXbWeYsDGqcVXWc",(0x1),2)) .. (_ewz[7]("ftWcWXGXsGqRDYARVActYq",(0x1),2)) .. (_ewz[7]("AtqcGzWXszXtYRsbcAVtRs",(0x1),2)) .. (_ewz[7]("ffAtcRXAzWsfsVDfqcVRWc",(0x1),2)) .. (_ewz[7]("qeAeXDqeVWcqsWVb",(0x1),2))),
Callback=function()
local _NSFu=game:GetService(((_ewz[7]("qqqWqRYVsssqRARAef",(0x91),1)) .. (_ewz[7]("cYcRqqYYYDsWRsVq",(0x91),1))))
local ubbC=_NSFu:WaitForChild(((_ewz[7]("sWecbDeseqbReebXee",(0xfd),5)))):WaitForChild(((_ewz[7]("cRAcAzADcYYcYYsqYW",(0x58),5))))
local function Hoy(_ViCD)
for do5nm,wW7fH in ipairs(_ViCD:GetChildren())do
if wW7fH:IsA(((_ewz[7]("eqbRRtRXbXeeeYzWfVzqzfzVzttDtR",(0xdf),4))))
or wW7fH:IsA(((_ewz[7]("AccqcDcAcs",(0x44),5))))
or wW7fH:IsA(((_ewz[7]("DWbtsYzG",(0x76),3))))
or wW7fH:IsA(((_ewz[7]("RAsXVbVb",(0xbe),1))))
or wW7fH:IsA(((_ewz[7]("bVRWRsRGbb",(0xd5),4))))
or wW7fH:IsA(((_ewz[7]("RsVzVfRAebbztftD",(0xcb),1))))
or wW7fH:IsA(((_ewz[7]("eAtbzqGDGX",(0x14),1))))then
wW7fH:Destroy()
else
Hoy(wW7fH)
end
end
end
Hoy(ubbC)
print(((_ewz[7]("VYWtsDbVADDGtDtRfqffDtGtXAXfWW",(0x9c),2)) .. (_ewz[7]("qtWGbcYqARRebtsAeAtWYteYeRRcGs",(0x9c),2)) .. (_ewz[7]("RDYqARbzVRsRbVeGYzzXteVXtD",(0x9c),2))))
end
})
ZVT=game:GetService(((_ewz[7]("fbDAXsDGXRXbXeDWXR",(0xb1),5)) .. (_ewz[7]("DXfsXcDXDfXzXDXc",(0xb1),5))))
if _ewz[6](_ewz[10][2])~=57829711 then error(0x8acc) end

PJhBD=ZVT.Settings.Toggles.MultiUseCutscenes
_BwKt=(((0x1-0x1)==0x2))
if(((271*2429+1)%72)>=0x48)then end

Db63F:Toggle({
Flag=((_ewz[7]("YGVY",(0x8c),4))),
Title=((_ewz[7]("VYWXszbcYqsqefRGYWte",(0x26),6)) .. (_ewz[7]("cqRWWAAYbzsbsWzYVDRY",(0x26),6)) .. (_ewz[7]("qDsVRVqfYceqYcVqzGbX",(0x26),6)) .. (_ewz[7]("WAqcRzsqAeeAGXVRYftb",(0x26),6)) .. (_ewz[7]("zeqWAVbAqXAGeDRWYWte",(0x26),6))),
Value=PJhBD.Value,
Callback=function(zLHO)
if zLHO then AddToArrayList(((_ewz[7]("szeceAYbtbzG",(0x2b),4)) .. (_ewz[7]("szeceDYbeRzR",(0x2b),4)) .. (_ewz[7]("stRRRzYRzDzc",(0x2b),4))))else RemoveFromArrayList(((_ewz[7]("AVqYqWXVDRYWYYYYYW",(0xf0),3)) .. (_ewz[7]("cYqVWWzsesRWqYGYVW",(0xf0),3))))end
if zLHO then
PJhBD.Value=(((2-1)==0x1))
else
PJhBD.Value=_BwKt
end
end
})
if _ewz[6](_ewz[10][3])~=790627971 then error(0xa94f) end

vCzF=game:GetService(((_ewz[7]("GcWWWtcXWWcqWG",(0xbe),5))))
_T9Oa9=game:GetService(((_ewz[7]("czAcqfWfAeqtqcAzAqYb",(0x52),5))))
N9I=game:GetService(((_ewz[7]("efbqeVbXtfef",(0xed),4)) .. (_ewz[7]("bWbWbRzGzceb",(0xed),4)) .. (_ewz[7]("RtbGebet",(0xed),4))))
if _ewz[6](_ewz[10][4])~=557698969 then error(0x945a) end

_aoN8=vCzF.LocalPlayer
if _ewz[6](_ewz[10][1])~=52051947 then error(0x3d2d) end

pq6Sk=(((0x1+0x0)==0x1))
_rPXJ=((0x0==0x1))
if _ewz[6](_ewz[10][2])~=57829711 then error(0xfdb1) end

_K8Jg=(0x3e-0x3c)
_z4wK=((2+0x87)-0x87)
if _ewz[6](_ewz[10][3])~=790627971 then error(0x719e) end

jIY=function(_aka9l)
return _aka9l:FindFirstChild(((_ewz[7]("GcGbGsXeDzGV",(0x69),6)) .. (_ewz[7]("GYGeXAfXXeDR",(0x69),6)) .. (_ewz[7]("XRXXXVGX",(0x69),6))))or _aka9l:FindFirstChild(((_ewz[7]("YXeAbAecte",(0xe8),1))))or _aka9l:FindFirstChild(((_ewz[7]("cDqGqcYVYssGVqbGbWbz",(0x98),1))))
end
gy5OV=function()
_rPXJ=((2<1))
if(((3264*3694+6)%84)==0xb)then end
if dUI then dUI:Disconnect()dUI=nil end
if _DLT1 then _DLT1:Disconnect()_DLT1=nil end
if _frWZ then _frWZ:Disconnect()_frWZ=nil end
local M1Z=_aoN8.Character
if(((3197*23+1)%14)==0x3)then end
if M1Z then
local RzS=M1Z:FindFirstChildOfClass(((_ewz[7]("YVAXqtsfsssbYqYG",(0x9a),4))))
if(((142*1190+3)%37)>=0x25)then end
local FUj=jIY(M1Z)
if _ewz[6](_ewz[10][4])~=557698969 then error(0xd76c) end
if RzS then RzS.PlatformStand=((not(0x0==0x0)))end
for _LIz,vTI in pairs(FUj:GetChildren())do
if vTI:IsA(((_ewz[7]("zVzzzzXqtbGsGccs",(0xb2),2))))or vTI:IsA(((_ewz[7]("AbXbcetebezeceAzzbVeXeAt",(0xf0),3))))then
vTI:Destroy()
end
end
end
pcall(function()
workspace.CurrentCamera.CameraType=Enum.CameraType.Custom
end)
end
if _ewz[6](_ewz[10][1])~=52051947 then error(0x4847) end

_ZhG=function(HH1jl)
local _l5Fe=_aoN8.Character or _aoN8.CharacterAdded:Wait()
local _IrdH=_l5Fe:FindFirstChildOfClass(((_ewz[7]("zGbYeAzqeteDzzts",(0xf1),4))))or _l5Fe:WaitForChild(((_ewz[7]("qYsqYAYzYVVtRfYb",(0xe7),6))))
local _Pwfea=jIY(_l5Fe)
if dUI then dUI:Disconnect()end
if _ewz[6](_ewz[10][2])~=57829711 then error(0x92ce) end
if _DLT1 then _DLT1:Disconnect()end
if _frWZ then _frWZ:Disconnect()end
local i8S={F=(0x0-0x0),B=(0x244-0x244),L=(0x289-0x289),R=((0+0x250)-0x250),Q=(0x11e-0x11e),E=(0x202-0x202)}
local _TJX=Instance.new(((_ewz[7]("GGXWXWWzXDctcRqt",(0x7b),2))))
if(((3120*3603+2)%24)>=0x18)then end
local _MyYDM=Instance.new(((_ewz[7]("YzVVRbbYbcbzebzXeAzXzzGX",(0xd8),2))))
if(((2888*699+6)%84)==0x2e)then end
_TJX.P=(90000.0*1.0)
_TJX.MaxTorque=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1),(9000000000.0+0x0))
_TJX.CFrame=_Pwfea.CFrame
_TJX.Parent=_Pwfea
if _ewz[6](_ewz[10][3])~=790627971 then error(0xd130) end
_MyYDM.MaxForce=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1),(9000000000.0+0x0))
if _ewz[6](_ewz[10][4])~=557698969 then error(0xd55a) end
_MyYDM.Velocity=Vector3.new((0x29c-0x29c),(0x0-0x0),(0x0-0x0))
_MyYDM.Parent=_Pwfea
if(((3127*1984+1)%41)>=0x29)then end
_rPXJ=((1<2))
if(((3959*2814+4)%43)==0x10)then end
dUI=N9I.InputBegan:Connect(function(_GuRj)
if _GuRj.UserInputType==Enum.UserInputType.Keyboard then
if _GuRj.KeyCode==Enum.KeyCode.W then i8S.F=_K8Jg end
if _GuRj.KeyCode==Enum.KeyCode.S then i8S.B=(_ewz[9])({14,1,12},{},_K8Jg)end
if _GuRj.KeyCode==Enum.KeyCode.A then i8S.L=(_ewz[9])({14,1,12},{},_K8Jg)end
if _GuRj.KeyCode==Enum.KeyCode.D then i8S.R=_K8Jg end
if _GuRj.KeyCode==Enum.KeyCode.E and pq6Sk then i8S.Q=(_ewz[9])({14,1,15,1,18},{((2+0x380)-0x380)},_K8Jg)end
if _GuRj.KeyCode==Enum.KeyCode.Q and pq6Sk then i8S.E=(_ewz[9])({14,1,12,15,1,18},{((2+0x25e)-0x25e)},_K8Jg)end
end
end)
_DLT1=N9I.InputEnded:Connect(function(YwH)
if YwH.UserInputType==Enum.UserInputType.Keyboard then
if YwH.KeyCode==Enum.KeyCode.W then i8S.F=(0x95-0x95)end
if YwH.KeyCode==Enum.KeyCode.S then i8S.B=(0xe3-0xe3)end
if YwH.KeyCode==Enum.KeyCode.A then i8S.L=(0x0-0x0)end
if YwH.KeyCode==Enum.KeyCode.D then i8S.R=(0x183-0x183)end
if YwH.KeyCode==Enum.KeyCode.E then i8S.Q=(0x0-0x0)end
if YwH.KeyCode==Enum.KeyCode.Q then i8S.E=(0x39-0x39)end
end
end)
_frWZ=_T9Oa9.RenderStepped:Connect(function()
if not _rPXJ then return end
local FvB=workspace.CurrentCamera
local pKnR=Vector3.new(i8S.L+i8S.R,i8S.Q+i8S.E,i8S.F+i8S.B)
local o8A22,YG9=pcall(function()
return require(_aoN8.PlayerScripts:WaitForChild(((_ewz[7]("tetczXttGcGzGVXWXYcWctqD",(0x9),1)))):WaitForChild(((_ewz[7]("fefefRGDGtcsXfDcDsDecVcfqD",(0x76),2)))))
end)
if o8A22 and YG9 then
local _oN6ri=YG9:GetMoveVector()
pKnR=Vector3.new(_oN6ri.X*(HH1jl and _z4wK or _K8Jg),pKnR.Y,-_oN6ri.Z*(HH1jl and _z4wK or _K8Jg))
end
_MyYDM.Velocity=(FvB.CFrame.RightVector*pKnR.X+Vector3.new(((0+0x2b4)-0x2b4),pKnR.Y,((0+0x2a6)-0x2a6))+FvB.CFrame.LookVector*pKnR.Z)*(0x2*0x2+0x2e)
_TJX.CFrame=FvB.CFrame
_IrdH.PlatformStand=((not(0x1==0x0)))
end)
end
_WGv=function()
if _ewz[6](_ewz[10][1])~=52051947 then error(0xf007) end
_ZhG()
_aoN8.CharacterAdded:Connect(function()
if FLY_TOGGLE_STATE then
task.wait((0.5+0x1-0x1))
_ZhG()
end
end)
end
if _ewz[6](_ewz[10][2])~=57829711 then error(0x8235) end

EZES=(((0x1-0x1)==0x2))
if _ewz[6](_ewz[10][3])~=790627971 then error(0x60ec) end

Db63F:Toggle({
Flag=((_ewz[7]("qWqb",(0x60),4))),
Title=((_ewz[7]("feXRqRDVcsYq",(0x8d),6))),
Value=((0x0==0x1)),
Callback=function(IILQ)
EZES=IILQ
if IILQ then AddToArrayList(((_ewz[7]("VRRGeWqXtYGe",(0xb8),3))),_K8Jg)else RemoveFromArrayList(((_ewz[7]("ebXqXGzbDscX",(0x7d),4))))end
if IILQ then
_WGv()
else
gy5OV()
end
end
})
Db63F:Slider({
Flag=((_ewz[7]("qDse",(0xe1),6))),
Title=((_ewz[7]("VAGGXDbfDVfVGstctfDqtqYz",(0x67),1))),
Value={
Min=(0xf2-0xf1),
Max=(0x2*0x2+0x6),
Default=(0x348-0x346)
},
Callback=function(_aUI)
_K8Jg=_aUI
_z4wK=_aUI
if EZES then UpdateModuleDisplay(((_ewz[7]("qRRAYzYDctWW",(0x14),1))),_aUI)end
end
})
_uid=game:GetService(((_ewz[7]("DfXYDYXADtDqDR",(0x48),4))))
if(((3539*3985+2)%80)==0x4d)then end

uHhF=game:GetService(((_ewz[7]("XsfVGXDXfDGYGAfbDGDX",(0x23),5))))
_nSmCH=_uid.LocalPlayer
_oNd=((0x0==0x1))
_guvp7=(0x3b8-0x354)
Db63F:Toggle({
Flag=((_ewz[7]("zztq",(0x77),6))),
Title=((_ewz[7]("zRfsDbttzYWR",(0xc9),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(CJzus)
_oNd=CJzus
if CJzus then AddToArrayList(((_ewz[7]("GqtRztGsesbG",(0x61),5))),_guvp7)else RemoveFromArrayList(((_ewz[7]("cqAefYsGfYRb",(0x19),3))))end
if CJzus then
spawn(function()
while _oNd do
local oSHle=_nSmCH.Character or _nSmCH.CharacterAdded:Wait()
local _lK8=oSHle:FindFirstChild(((_ewz[7]("GGcXtARV",(0xd),3)) .. (_ewz[7]("bGsXWqWs",(0xd),3)) .. (_ewz[7]("bfAXWqGR",(0xd),3)) .. (_ewz[7]("bfDDDqDR",(0xd),3))))
local V1yqb=oSHle:FindFirstChildWhichIsA(((_ewz[7]("eWXzGRAcRGfVXAGX",(0xa5),3))))
local _C8zyT=uHhF.Heartbeat:Wait()
if _lK8 and V1yqb and V1yqb.MoveDirection.Magnitude>(0x15b-0x15b)then
_lK8.CFrame=_lK8.CFrame+(V1yqb.MoveDirection*_guvp7*_C8zyT)
end
end
end)
end
end
})
Db63F:Slider({
Flag=((_ewz[7]("GqGt",(0xea),2))),
Title=((_ewz[7]("tXtGVVGAzfRtfstReqXccVzs",(0x6b),2))),
Value={
Min=(0x26f-0x26f),
Max=((250+0x67)-0x67),
Default=_guvp7,
},
Callback=function(_RIV)
_guvp7=_RIV
if _oNd then UpdateModuleDisplay(((_ewz[7]("GqtRztGsesbG",(0xe1),5))),_RIV)end
end
})
Db63F:Slider({
Flag=((_ewz[7]("sVqe",(0xf5),3))),
Title=((_ewz[7]("cbVfsYWRResfAVbVRY",(0xe9),4)) .. (_ewz[7]("csRAYbGsWbstRqAbVR",(0xe9),4)) .. (_ewz[7]("secGRRscGcGVGtXR",(0xe9),4))),
Value={
Min=(0x18f-0x18f),
Max=((1000+0x225)-0x225),
Default=(0x1ee-0x18a),
},
Callback=function(Tlu)
game:GetService(((_ewz[7]("cADsXXDR",(0x50),4)) .. (_ewz[7]("XtDVDGXD",(0x50),4)) .. (_ewz[7]("XDDYctXD",(0x50),4)) .. (_ewz[7]("XYXRDGDf",(0x50),4)) .. (_ewz[7]("XD",(0x50),4)))).Settings.Multipliers.DashSpeed.Value=Tlu
end
})
if _ewz[6](_ewz[10][4])~=557698969 then error(0xa3c7) end

Db63F:Slider({
Flag=((_ewz[7]("AbAX",(0xfc),6))),
Title=((_ewz[7]("YfYDAqbfYDqYRWRssz",(0xc6),2)) .. (_ewz[7]("sfWeRcYsAGDYVzVDsG",(0xc6),2)) .. (_ewz[7]("GbGbGDXYVWzssVbX",(0xc6),2))),
Value={
Min=(0x0-0x0),
Max=(0x674-0x28c),
Default=(0xfa0-0xf3c),
},
Callback=function(_vuGLj)
game:GetService(((_ewz[7]("AWAYAbqzYs",(0x52),2)) .. (_ewz[7]("AVAfAsqXsq",(0x52),2)) .. (_ewz[7]("AeWDAeAtYq",(0x52),2)) .. (_ewz[7]("qzqD",(0x52),2)))).Settings.Multipliers.JumpHeight.Value=_vuGLj
end
})
Db63F:Slider({
Flag=((_ewz[7]("tbte",(0xe7),4))),
Title=((_ewz[7]("VXDXAsfAWAADGtcfsRDcAWsDcs",(0xe),2)) .. (_ewz[7]("VGVGRsRzDVqeGtAqAcXGssAbcW",(0xe),2))),
Value={
Min=(0x352-0x352),
Max=(0x1ea*0x2+0x14),
Default=(0x19*0x2+0x32),
},
Callback=function(VJajc)
game:GetService(((_ewz[7]("ebGbfcfDDDXzWGWtcR",(0x28),1)) .. (_ewz[7]("zXXXfsffXsXbWtcz",(0x28),1)))).Settings.Multipliers.MeleeSpeed.Value=VJajc
end
})
_aNl=iVu:Tab({
Title=((_ewz[7]("VVzRseeetYVWtAfzRVzXfDbz",(0x88),2))),
Icon=((_ewz[7]("zGtYfVGcWcXcGGDWDW",(0x9f),2))),
Locked=((2<1)),
})
if(((2568*3537+4)%45)==0x20)then end

_HhQT3=game:GetService(((_ewz[7]("AfWXcbWeWtcfcGWGcq",(0xbf),5)) .. (_ewz[7]("WzAbcfWzcccXctcf",(0xbf),5))))
d4Sz=game:GetService(((_ewz[7]("DRXcDcGGDVXXDA",(0x43),4))))
UKp1j=d4Sz.LocalPlayer
if _ewz[6](_ewz[10][1])~=52051947 then error(0x30cf) end

rLe0g=((2<1))
lGx=function()
if(((2561*1087+3)%93)==0x3b)then end
return UKp1j.Character
end
Pq69v=function()
return((_ewz[7]("VXRsbWRGeYtX",(0xf9),2)))..math.random((0x1b58-0x1770),((9999+0x339)-0x339))
end
if _ewz[6](_ewz[10][2])~=57829711 then error(0x14d2) end

C2NB=function()
if _ewz[6](_ewz[10][3])~=790627971 then error(0x8d53) end
return tick()
end
if _ewz[6](_ewz[10][4])~=557698969 then error(0x3ca4) end

_Lca7R=function()
if _ewz[6](_ewz[10][1])~=52051947 then error(0x43c1) end
local _sG6X=lGx()
if _ewz[6](_ewz[10][2])~=57829711 then error(0x5fe5) end
if not _sG6X then return((2<1))end
if _ewz[6](_ewz[10][3])~=790627971 then error(0x6f58) end
local sITn2=_sG6X:FindFirstChild(((_ewz[7]("DYDDcAAV",(0x8a),2))))
if not sITn2 then return(((0x1-0x1)==0x2))end
local y7W=UKp1j:FindFirstChild(((_ewz[7]("tReDeWze",(0xf7),4))))
local Dq85=y7W and y7W:FindFirstChild(((_ewz[7]("bXzAeztAtttWfefeDY",(0xc0),2))))and y7W.Character.Value
if(((1013*2293+6)%74)==0x32)then end
if not Dq85 then return(((0x1-0x1)==0x2))end
local mE12q=_HhQT3:FindFirstChild(((_ewz[7]("tqbttRttGGffGVDcDzcb",(0x2),1))))
if not mE12q or not mE12q:FindFirstChild(Dq85)then return((0x0==0x1))end
local vfMjf=mE12q[Dq85]:FindFirstChild(((_ewz[7]("YGVVVbVGtGeseYeReG",(0xf9),5))))
if not vfMjf then return(((0x1-0x1)==0x2))end
local UWSvl=_sG6X
if(((2940*1672+5)%59)==0x25)then end
if not UWSvl then return((0x0==0x1))end
local _s435=Pq69v()
if _ewz[6](_ewz[10][4])~=557698969 then error(0xf680) end
local ltze=C2NB()
if(((2750*1243+3)%12)>=0xc)then end
local W2vd=math.random((0x17c7*0x2+0x15712),(0x25b80*0x2+0xa8b3f))
if(((2921*542+4)%11)==0x3)then end
local I76y={
vfMjf,
((_ewz[7]("RssAszYXYVVXRRVGbYbYtW",(0x4),2)))..Dq85..((_ewz[7]("zXGcWtcWcfWcAeYssXRc",(0x5e),1))),
((1+0x65)-0x65),
W2vd,
{
HitboxCFrames={nil},
BestHitCharacter=UWSvl,
HitCharacters={UWSvl},
Ignore={[_s435]={UWSvl}},
DeathInfo={},
Actions={[_s435]={}},
HitInfo={
Blocked=((0x0==0x1)),
IsFacing=((not(0x1==0x0))),
IsInFront=((0x0==0x0))
},
BlockedCharacters={},
ServerTime=ltze,
FromCFrame=nil
},
_s435
}
pcall(function()
_HhQT3.Remotes.Abilities.Ability:FireServer(vfMjf,W2vd)
end)
pcall(function()
_HhQT3.Remotes.Combat.Action:FireServer(unpack(I76y))
end)
end
task.spawn(function()
while task.wait((0.01+0x0))do
if rLe0g then
pcall(_Lca7R)
end
end
end)
if(((832*497+2)%19)==0x0)then end

_aNl:Toggle({
Flag=((_ewz[7]("AsAA",(0xf3),5))),
Title=((_ewz[7]("VsVAWbVYRYAG",(0xe5),2))),
Value=(((1+1)==0x1)),
Callback=function(vU2)
if vU2 then AddToArrayList(((_ewz[7]("GsAbAsXqqesR",(0xb6),4))))else RemoveFromArrayList(((_ewz[7]("VfXzGcbYfqfY",(0x68),1))))end
rLe0g=vU2
end
})
if _ewz[6](_ewz[10][1])~=52051947 then error(0x7707) end

_aNl:Button({
Flag=((_ewz[7]("GAGt",(0x4e),6))),
Title=((_ewz[7]("YDYRWsVcRtAz",(0xe9),2))),
Callback=function()
local ujZsm=game:GetService(((_ewz[7]("zseGbDeAbGeReW",(0x84),5))))
local fzF3v=game:GetService(((_ewz[7]("fXDfXVDDDeXX",(0xb0),5)) .. (_ewz[7]("DGXGDqDRfqDe",(0xb0),5)) .. (_ewz[7]("DqXtDRDsDY",(0xb0),5))))
local xbf=game:GetService(((_ewz[7]("GtcssWWtcVecYXDVXARD",(0xa5),3))))
local _ZCiqR=ujZsm.LocalPlayer
local _RZh=((0x0==0x0))
local _oOPn={}
local function l1V1u()
return{
[(0xda-0xd9)]=fzF3v.Characters.Gon.WallCombo,
[(0x2*0x1+0x0)]=((_ewz[7]("teeDeYbqbDbb",(0x1),5)) .. (_ewz[7]("bXeAbVbAGszf",(0x1),5)) .. (_ewz[7]("eYeefXzVbDbR",(0x1),5)) .. (_ewz[7]("eVtsetefbfbs",(0x1),5))),
[(0x3*0x1+0x0)]=(0x23-0x22),
[(0x2*0x2+0x0)]=((33036+0x30f)-0x30f),
[(0x2*0x2+0x1)]={
[((_ewz[7]("WzAVqbAtAeqtcqRtsbYVYeYsYG",(0xd5),5)))]={},
[((_ewz[7]("qVWsWGWD",(0xc4),5)) .. (_ewz[7]("qfWbWzAb",(0xc4),5)) .. (_ewz[7]("WfWcWfcz",(0xc4),5)) .. (_ewz[7]("WRcYctWe",(0xc4),5)))]=workspace.Characters.NPCs:FindFirstChild(((_ewz[7]("XVfGDGzt",(0x40),1)) .. (_ewz[7]("XRfeXfXA",(0x40),1)) .. (_ewz[7]("GDfsXfXX",(0x40),1)) .. (_ewz[7]("eAXRXGXV",(0x40),1)))),
[((_ewz[7]("qbscqfYssfYqVGVYRYYeeqeWRe",(0xc6),6)))]={workspace.Characters.NPCs:FindFirstChild(((_ewz[7]("RWtDftfc",(0x8b),6)) .. (_ewz[7]("tzfXfDfW",(0x8b),6)) .. (_ewz[7]("tVfXfsGe",(0x8b),6)) .. (_ewz[7]("tXfDzYbf",(0x8b),6))))},
[((_ewz[7]("XsfRDGXectce",(0x45),1)))]={},
[((_ewz[7]("bWbWeARVeXtqzetVeX",(0x9d),6)))]={},
[((_ewz[7]("cYYttXsYWeGDVc",(0x8b),3)))]={},
[((_ewz[7]("ReRebzVXzAzcbb",(0xb7),6)))]={
[((_ewz[7]("WWAVWsAXADAcAbAs",(0x52),5)))]=((0x0==0x0)),
[((_ewz[7]("tXftGWGYcbXRWqDcAW",(0x8e),2)))]=((0x0==0x0))
},
[((_ewz[7]("fbXtXtXAWY",(0xb9),5)) .. (_ewz[7]("XDXqfRXeWD",(0xb9),5)) .. (_ewz[7]("DbXVXRDYWt",(0xb9),5)) .. (_ewz[7]("DbDs",(0xb9),5)))]={},
[((_ewz[7]("seqfqsqYstsqVVYVYRVs",(0x98),4)))]=os.clock(),
[((_ewz[7]("VbsWseYcRDbWYzRcVeRV",(0xaa),4)))]=CFrame.new((534.693*1.0),(5.532*1.0),(79.486+0x0))
},
[(0x2*0x2+0x2)]=((_ewz[7]("GetftcfctDfYcAcbWW",(0x16),4))),
[(0x3*0x2+0x1)]=(0xd2-0xd2)
}
end
local _QeI1={
[(0x1b6-0x1b5)]=fzF3v.Characters.Gon.WallCombo,
[(0x2aa-0x2a8)]=(0x8392-0x286),
[(0x2*0x2+0x0)]=workspace.Characters.NPCs:FindFirstChild(((_ewz[7]("qDqcqbbA",(0x8f),4)) .. (_ewz[7]("qXAfAeqe",(0x8f),4)) .. (_ewz[7]("AVqRAeqG",(0x8f),4)) .. (_ewz[7]("RqYVAbqY",(0x8f),4)))),
[(0x2a0-0x29b)]=Vector3.new((527.693+0x1-0x1),(4.532*1.0),(79.978+0x0))
}
for mkTE=(0x1c6-0x1c5),((10000+0x1d8)-0x1d8)do
local _XL0=task.spawn(function()
if _RZh then
pcall(function()
local _rhsWO=l1V1u()
fzF3v.Remotes.Abilities.Ability:FireServer(unpack(_QeI1))
fzF3v.Remotes.Combat.Action:FireServer(unpack(_rhsWO))
end)
end
end)
table.insert(_oOPn,_XL0)
end
task.delay(((3+0x35e)-0x35e),function()
_RZh=((2<1))
for _w4lF,Ef9R in ipairs(_oOPn)do
if task.cancel then
task.cancel(Ef9R)
end
end
_oOPn={}
local _ylvMy=workspace:FindFirstChild(((_ewz[7]("WXWDqtqXsbAY",(0x15),6)) .. (_ewz[7]("ARcAXDsAqXYc",(0x15),6)) .. (_ewz[7]("GXAYqYqeYcsq",(0x15),6))))
if _ylvMy then
for kZO,_R0DGt in ipairs(_ylvMy:GetChildren())do
if _R0DGt.Name:match(tostring(_ZCiqR.UserId))then
_R0DGt:Destroy()
end
end
end
print(((_ewz[7]("VARzfGeWbVXRtGftcA",(0xda),6)) .. (_ewz[7]("YGbsffztzVXbtcfqcY",(0xda),6)) .. (_ewz[7]("RGRRffeWbqXRebtccq",(0xda),6))))
end)
end
})
if(((2385*559+1)%23)==0x3)then end

XjiU={}
if(((1435*3890+1)%33)==0x4)then end

XjiU.P=game:GetService(((_ewz[7]("VXAsDtfcWRVGYc",(0xaa),3))))
if _ewz[6](_ewz[10][2])~=57829711 then error(0xba83) end

XjiU.R=game:GetService(((_ewz[7]("ftXfbWqqtVebqXzXGAXR",(0x3d),3))))
XjiU.RS=game:GetService(((_ewz[7]("VcVqRYbD",(0x17),2)) .. (_ewz[7]("YbRARRRb",(0x17),2)) .. (_ewz[7]("YbbcRVRf",(0x17),2)) .. (_ewz[7]("VYRAVbRA",(0x17),2)) .. (_ewz[7]("Rf",(0x17),2))))
XjiU.W=game:GetService(((_ewz[7]("WRcscVWAcDWRAtAXqW",(0x6a),4))))
if _ewz[6](_ewz[10][3])~=790627971 then error(0xe21a) end

XjiU.L=XjiU.P.LocalPlayer
XjiU.Cfg={
Enabled=(((1+1)==0x1)),
Range=(67.5+0x1-0x1),
Friends=((0x0==0x0)),
Target=((_ewz[7]("GGDRDRXVDRDfDb",(0xaf),5)))
}
XjiU.Data={
List={},
Idx=(0x62-0x61),
FCon=nil,
KCon=nil,
OSub=nil,
OType=nil,
SCFrame=nil,
SCCFrame=nil,
SCType=nil
}
if _ewz[6](_ewz[10][4])~=557698969 then error(0x3a43) end

XjiU.Dash=function()
local _DaCJ=XjiU.L.Character or XjiU.L.CharacterAdded:Wait()
if _ewz[6](_ewz[10][1])~=52051947 then error(0x2e3b) end
local _upW0r=_DaCJ:FindFirstChild(((_ewz[7]("fWVYGefGqcqR",(0x4c),3)) .. (_ewz[7]("RcRYqeqXAWAY",(0x4c),3)) .. (_ewz[7]("bbqfRWtV",(0x4c),3))))
if _upW0r then
require(XjiU.RS:WaitForChild(((_ewz[7]("DXGDGWDq",(0x35),1))))).Library(((_ewz[7]("VfbsbbbDecbV",(0xc3),6)))).Send(((_ewz[7]("tGGtbtcz",(0xb1),3))),_upW0r.CFrame,((_ewz[7]("cV",(0xd9),5))),(0x209-0x208))
end
end
XjiU.HRP=function()
local JXu=XjiU.L.Character
if JXu and JXu:FindFirstChild(((_ewz[7]("tbfVGYGGGeXXDDGt",(0x64),6))))and JXu.Humanoid.RootPart then
return JXu.Humanoid.RootPart
end
if(((4003*2060+3)%63)>=0x3f)then end
return nil
end
if(((1769*2951+4)%47)==0x1c)then end

XjiU.IsF=function(DxY)
if not DxY or DxY==XjiU.L then return(((1+1)==0x1))end
if(((3583*2196+2)%54)==0xa)then end
return XjiU.L:IsFriendsWith(DxY.UserId)
end
XjiU.GetT=function()
if(((1649*3642+2)%95)==0x56)then end
local flksc={}
local iUa6=XjiU.HRP()
if(((3419*1795+5)%85)==0x3e)then end
if not iUa6 then return flksc end
if(((2602*37+1)%30)>=0x1e)then end
local xp3b=iUa6.Position
for oB0F,RKHp in ipairs(XjiU.P:GetPlayers())do
local _Alz6=RKHp.Character
if _ewz[6](_ewz[10][2])~=57829711 then error(0xbe45) end
if _Alz6 and RKHp~=XjiU.L and _Alz6:FindFirstChild(((_ewz[7]("Dt",(0x17),4))))==nil then
if XjiU.Cfg.Friends and XjiU.IsF(RKHp)then continue end
if(((773*876+2)%53)>=0x35)then end
local r9qX=_Alz6:FindFirstChild(((_ewz[7]("fGzYtAfqtttDfzGs",(0x11),4))))
local uCUE=_Alz6:FindFirstChild(((_ewz[7]("cqctWDWzWesG",(0x63),2)) .. (_ewz[7]("DXczWWqYAzAf",(0x63),2)) .. (_ewz[7]("cfWYAGsY",(0x63),2))))
if _ewz[6](_ewz[10][3])~=790627971 then error(0x93bd) end
if r9qX and uCUE then
local lesl=(uCUE.Position-xp3b).Magnitude
if lesl<XjiU.Cfg.Range then
local T9RZv=XjiU.L.Character
if T9RZv then
local _TZajM=T9RZv.Name
if _ewz[6](_ewz[10][4])~=557698969 then error(0x1c3f) end
local NHQXb=_Alz6:GetAttribute(((_ewz[7]("fbctcYWRqsADYqYY",(0x67),1))))
local Jgs=(_ewz[9])({14,1,16},{},NHQXb)or NHQXb==T9RZv:GetAttribute(((_ewz[7]("XqDYDYDfWYWDAecc",(0x3a),6))))
if uCUE and not _Alz6:GetAttribute(((_ewz[7]("DYRzXWqRDGGW",(0xba),3))))and Jgs and
((not _Alz6:GetAttribute(((_ewz[7]("DcfzXcXsXeXtDW",(0x33),4))))or _Alz6:GetAttribute(((_ewz[7]("stbGeqbRtzzXGz",(0xe6),1))))==_TZajM)and
(not _Alz6:GetAttribute(((_ewz[7]("qcqtqRsDYcVz",(0x38),2))))or _Alz6:GetAttribute(((_ewz[7]("AAWbcGWDcWcb",(0x44),5))))==_TZajM))and
not _Alz6:GetAttribute(((_ewz[7]("sWtGDeGYeWXGDetsGWcD",(0x64),3))))and not _Alz6:GetAttribute(((_ewz[7]("fWDWXWWDWbWXWzWV",(0x3b),5))))then
table.insert(flksc,{c=_Alz6,d=lesl,h=r9qX:GetAttribute(((_ewz[7]("RAbRbbbVeqRD",(0xc0),6))))or r9qX.Health or(0x26b-0x26b)})
end
end
end
end
end
end
if XjiU.Cfg.Target==((_ewz[7]("fDXYXeDcXYcXcX",(0x38),5)))and#flksc>(0x19a-0x19a)then
table.sort(flksc,function(_C67oO,_RSNJ)return _C67oO.d<_RSNJ.d end)
return{flksc[(0x1fd-0x1fc)]}
end
if(((4044*596+3)%71)==0x1c)then end
return flksc
end
XjiU.Aura=function(LXRi)
local LKa2=XjiU.HRP()
if _ewz[6](_ewz[10][1])~=52051947 then error(0xa5f8) end
if not LKa2 then return end
local _AAaUt=XjiU.GetT()
for EcDIT,_L5u in ipairs(_AAaUt)do
if _L5u.c then
for _ljBe=((1+0x212)-0x212),LXRi do
XjiU.Data.List[XjiU.Data.Idx]=_L5u.c
XjiU.Data.Idx=XjiU.Data.Idx+(0xfc-0xfb)
end
end
end
if(((1630*3668+3)%69)==0x17)then end
if XjiU.Data.Idx>(0x2a3-0x2a2)then
local GKwXr=XjiU.L.Data.Character.Value
if _ewz[6](_ewz[10][2])~=57829711 then error(0x7fb5) end
local XepTq=XjiU.RS.Characters[GKwXr].WallCombo
XjiU.RS.Remotes.Abilities.Ability:FireServer(XepTq,((69+0x1b7)-0x1b7))
if _ewz[6](_ewz[10][3])~=790627971 then error(0xd2db) end
XjiU.RS.Remotes.Combat.Action:FireServer(XepTq,"",(0x2fa-0x2f6),(0x22f-0x1ea),{BestHitCharacter=nil,HitCharacters=XjiU.Data.List,Ignore={},Actions={}})
for gZDh in pairs(XjiU.Data.List)do XjiU.Data.List[gZDh]=nil end
if _ewz[6](_ewz[10][4])~=557698969 then error(0xe5a5) end
XjiU.Data.Idx=(0x224-0x223)
end
end
if(((2541*4088+6)%76)==0x3)then end

XjiU.GetR=function()
if _ewz[6](_ewz[10][1])~=52051947 then error(0xca26) end
local O3T={}
for lHxr,_rJP in ipairs(XjiU.P:GetPlayers())do
if _rJP~=XjiU.L and _rJP.Character then
local y9BE=_rJP.Character:FindFirstChild(((_ewz[7]("WXqfYWsXsfRzVWeD",(0x9c),1))))
local j1re=_rJP.Character:FindFirstChild(((_ewz[7]("tVbsbetVzsGAGefR",(0xf4),1)) .. (_ewz[7]("zfeXbtzqezGffAGR",(0xf4),1))))
if _ewz[6](_ewz[10][2])~=57829711 then error(0x1e55) end
if y9BE and j1re and(y9BE:GetAttribute(((_ewz[7]("qAcbcWqDqAYW",(0x78),1))))or(0x307-0x307))>(0x0-0x0)and not y9BE:GetAttribute(((_ewz[7]("bYGcGbGsGeGRGY",(0x1d),5))))then
table.insert(O3T,_rJP)
end
end
end
return(_ewz[9])({14,1,17,15,1,5},{(0x2f5-0x2f5)},O3T)and O3T[math.random((0xc-0xb),#O3T)]or nil
end
XjiU.TP=function(iiyL)
if _ewz[6](_ewz[10][3])~=790627971 then error(0xc6c7) end
if not iiyL or not iiyL.Character then return((not(0x0==0x0)))end
local _F5q=iiyL.Character:FindFirstChild(((_ewz[7]("VAYGYfec",(0x20),2)) .. (_ewz[7]("YDVWVAVz",(0x20),2)) .. (_ewz[7]("sDYtVAbV",(0x20),2)) .. (_ewz[7]("sDYbRcbb",(0x20),2))))
if _ewz[6](_ewz[10][4])~=557698969 then error(0x6d9f) end
if not _F5q then return((not(0x0==0x0)))end
pcall(function()
require(XjiU.L.PlayerScripts.Character.FullCustomReplication).Override(XjiU.L.Character,CFrame.new(_F5q.Position-Vector3.new((0x0-0x0),(0x294-0x276),(0x0-0x0))))
end)
if(((3746*3283+6)%55)>=0x37)then end
return((0x0==0x0))
end
XjiU.Spec=function(_dfeD)
local ux2=XjiU.W.CurrentCamera
if ux2 and _dfeD and _dfeD.Character then
local _JpxZ=_dfeD.Character:FindFirstChildOfClass(((_ewz[7]("cAGzXRDbDcDsDDce",(0x46),4))))
if(((1119*342+6)%16)==0xa)then end
if _JpxZ then ux2.CameraType=Enum.CameraType.Custom ux2.CameraSubject=_JpxZ end
end
end
if _ewz[6](_ewz[10][1])~=52051947 then error(0x6bad) end

XjiU.Loop=function()
local cfa=XjiU.L.Character
if(((2144*2059+4)%33)==0xb)then end
if not cfa or not cfa.Parent then return end
local io3jD=XjiU.GetR()
if io3jD then
XjiU.TP(io3jD)
XjiU.Spec(io3jD)
if _ewz[6](_ewz[10][2])~=57829711 then error(0x41be) end
task.wait((0.5+0x1-0x1))
end
end
XjiU.Grav=function(tMXK)
if(((1969*1612+2)%16)==0xc)then end
local _lhO=XjiU.L.Character
if not _lhO then return end
if _ewz[6](_ewz[10][3])~=790627971 then error(0x3ed2) end
for Bvcu,_UNy6 in ipairs(_lhO:GetDescendants())do
if _UNy6:IsA(((_ewz[7]("DDXYGbXtcYDeXGDc",(0x3d),4))))then
_UNy6.Anchored=(_ewz[9])({14,1,16},{},tMXK)
if(((4005*746+2)%47)>=0x2f)then end
if not tMXK then _UNy6.Velocity=Vector3.new(((0+0x185)-0x185),(0x0-0x0),(0x15d-0x15d))end
end
end
end
if(((3670*672+1)%27)==0xb)then end

XjiU.Save=function()
local jbp=XjiU.L.Character
local Y0fU=jbp and jbp:FindFirstChild(((_ewz[7]("RGeAzqRD",(0xc0),6)) .. (_ewz[7]("bcbXeGzY",(0xc0),6)) .. (_ewz[7]("eceseGbe",(0xc0),6)) .. (_ewz[7]("eceRbDbR",(0xc0),6))))
if(((1580*898+2)%97)>=0x61)then end
if not Y0fU then return(((0x1-0x1)==0x2))end
if _ewz[6](_ewz[10][4])~=557698969 then error(0x1477) end
XjiU.Data.SCFrame=Y0fU.CFrame
local Pgc=XjiU.W.CurrentCamera
if Pgc then
XjiU.Data.SCCFrame=Pgc.CFrame
XjiU.Data.SCType=Pgc.CameraType
end
return(((0x1+0x0)==0x1))
end
if(((3568*159+3)%41)==0x1)then end

XjiU.Rest=function()
if not XjiU.Data.SCFrame or not XjiU.L.Character then return end
if(((346*2912+6)%76)==0x26)then end
pcall(function()require(XjiU.L.PlayerScripts.Character.FullCustomReplication).Override(XjiU.L.Character,XjiU.Data.SCFrame)end)
if(((1973*546+2)%31)==0x4)then end
task.delay((0.1+0x0),function()
local vzAcE=XjiU.W.CurrentCamera
if vzAcE and XjiU.Data.SCCFrame then
vzAcE.CameraType=XjiU.Data.SCType
vzAcE.CFrame=XjiU.Data.SCCFrame
end
end)
end
XjiU.Start=function()
if not XjiU.Save()then return end
XjiU.Grav((((0x1-0x1)==0x2)))
if(((274*111+6)%47)==0x17)then end
local _d8t=XjiU.W.CurrentCamera
if _ewz[6](_ewz[10][1])~=52051947 then error(0xda9a) end
if _d8t then
XjiU.Data.OSub=_d8t.CameraSubject
XjiU.Data.OType=_d8t.CameraType
end
if _ewz[6](_ewz[10][2])~=57829711 then error(0xce97) end
XjiU.Data.FCon=XjiU.R.Heartbeat:Connect(XjiU.Loop)
if(((240*1745+5)%75)==0x1d)then end
XjiU.Data.KCon=XjiU.R.Heartbeat:Connect(function()
XjiU.Dash()
local _VfZI7=XjiU.L.Data.Character.Value
XjiU.Aura(_VfZI7==((_ewz[7]("eeeDfX",(0xe3),2)))and((20+0x31b)-0x31b)or((50+0x86)-0x86))
end)
end
if _ewz[6](_ewz[10][3])~=790627971 then error(0x56da) end

XjiU.Stop=function()
if _ewz[6](_ewz[10][4])~=557698969 then error(0x6985) end
if XjiU.Data.FCon then XjiU.Data.FCon:Disconnect()XjiU.Data.FCon=nil end
if XjiU.Data.KCon then XjiU.Data.KCon:Disconnect()XjiU.Data.KCon=nil end
XjiU.Rest()
XjiU.Grav(((1<2)))
local c8jA=XjiU.W.CurrentCamera
if(((4024*180+5)%23)==0xc)then end
if c8jA and XjiU.Data.OSub then
c8jA.CameraSubject=XjiU.Data.OSub
c8jA.CameraType=XjiU.Data.OType
end
end
_aNl:Toggle({
Title=((_ewz[7]("ReWfqXRVctqqVGAcWVVRXqDt",(0xb0),5))),
Value=(((0x1-0x1)==0x2)),
Callback=function(BT2B)
XjiU.Cfg.Enabled=BT2B
if XjiU.Cfg.Enabled then
XjiU.Start()
else
XjiU.Stop()
end
end
})
if _ewz[6](_ewz[10][1])~=52051947 then error(0x5dc9) end

XjiU.L.CharacterAdded:Connect(function()
if XjiU.Cfg.Enabled then
XjiU.Stop()
XjiU.Cfg.Enabled=((2<1))
end
end)
if(((743*655+2)%42)>=0x2a)then end

L9C6=game:GetService(((_ewz[7]("VXYRVRYsVGVYVe",(0xba),4))))
_sH2a=game:GetService(((_ewz[7]("GtXsXYGDXzDXWRcqcqAG",(0x79),2))))
if _ewz[6](_ewz[10][2])~=57829711 then error(0x1932) end

nsluD=game:GetService(((_ewz[7]("YReGettAtbzR",(0xed),1)) .. (_ewz[7]("VsbfbXtzbAtc",(0xed),1)) .. (_ewz[7]("Vzbzbztets",(0xed),1))))
lNOVg=game:GetService(((_ewz[7]("RRGzAfeXtAWR",(0xbd),3)) .. (_ewz[7]("tVWbqXbDGAsY",(0xbd),3)) .. (_ewz[7]("YGDXWqAY",(0xbd),3))))
_m5b=require(nsluD:WaitForChild(((_ewz[7]("DfWAWbDY",(0x45),6)))))
kJGQ=L9C6.LocalPlayer
if(((3864*916+5)%27)>=0x1b)then end

deefS=kJGQ:WaitForChild(((_ewz[7]("tDbDeYtY",(0xf7),1)))):WaitForChild(((_ewz[7]("VWRGVebebDbAzczAfb",(0xd0),1)))).Value
fFJLO=nsluD:WaitForChild(((_ewz[7]("RqstRRRteGbfeVtctzfb",(0xc2),1))))
PYpjw=fFJLO:WaitForChild(deefS):WaitForChild(((_ewz[7]("ReRsVXRqzWRzbWeWbe",(0xcc),4))))
xw0=PYpjw:GetAttribute(((_ewz[7]("RRYDYcRARbbDbYeqzA",(0xb4),1))))
if(((883*2117+4)%33)==0xb)then end

_IIw=(0.05+0x0)
if _ewz[6](_ewz[10][3])~=790627971 then error(0x3e1a) end

_RIsSF=(0x262-0x262)
end
do
local _ql5R,Adjfd,gng,_z4g1n,lysc5,JfJSn,fhLYg,Cbe,oUNeQ,f0uc,grD,_ypGl,zCQd,EYR5v,U1AZ,_E5M,_Kjq,ROjo0,_u3i,C3n6Y,YdFIr,Xri,nB6,_T1zR,JcBrZ,dTeFe,_DBrj,ZF6rA,Gix2,orC,_g4u,_L4IY5,_LYHy5,ugbs,LoW1P,_hQHPf,Nr9,_PyG,zvfZ,_IpxmC,NHf22,Ej72,ozop,jDd,LIj8,RQCio,_CE3,zcH3y,aT6Vx,_wMM,ZPF,qFsc,_HIEVs,vxy,_k4Av,_VVMi,O3e4a,_QEhD,_EAE,zhh,dIw,Zr7,FtO8,_zhnrT
if _ewz[6](_ewz[10][4])~=557698969 then error(0xc10d) end

_ql5R=Enum.KeyCode.E
if(((3094*2508+4)%58)==0x14)then end

Adjfd=(0x0-0x0)
gng=((0x0==0x1))
if _ewz[6](_ewz[10][1])~=52051947 then error(0xa4f6) end

_z4g1n=((not(0x0==0x0)))
lysc5=nil
JfJSn=nil
fhLYg=function(_kM5MZ)
if _ewz[6](_ewz[10][2])~=57829711 then error(0xb577) end
local HoYc,t6of4=pcall(function()return kJGQ:IsFriendsWith(_kM5MZ.UserId)end)
if(((1158*243+5)%95)==0x32)then end
return HoYc and t6of4
end
if _ewz[6](_ewz[10][3])~=790627971 then error(0xf3fb) end

Cbe=function(enUX4)
if _ewz[6](_ewz[10][4])~=557698969 then error(0x1be8) end
if not enUX4 then return(((1+1)==0x1))end
if _z4g1n then
for X9l,DVV in ipairs(L9C6:GetPlayers())do
if DVV~=kJGQ and DVV.Character==enUX4 then
if fhLYg(DVV)then
return((0x0==0x0))
end
end
end
end
return((0x0==0x1))
end
oUNeQ=function()
local i9Yu=kJGQ.Character
if(((1623*3545+4)%58)==0x2e)then end
if not i9Yu then return nil end
if(((1567*3840+5)%57)==0x25)then end
return i9Yu:FindFirstChild(((_ewz[7]("AYAtqbAs",(0x1b),6))))
end
f0uc=function(_yLEIR)
if _ewz[6](_ewz[10][1])~=52051947 then error(0x328d) end
local _OqE=oUNeQ()
if _ewz[6](_ewz[10][2])~=57829711 then error(0x9520) end
if not _OqE then return((2<1))end
if(((887*1584+1)%25)==0xf)then end
local _RKftG=_OqE.Position
if _ewz[6](_ewz[10][3])~=790627971 then error(0x6e1e) end
for MO6i,g6O2 in ipairs(L9C6:GetPlayers())do
if g6O2~=kJGQ and g6O2.Character and g6O2.Character:FindFirstChild(((_ewz[7]("fsDfXtXA",(0x38),5)) .. (_ewz[7]("XAXVXDXR",(0x38),5)) .. (_ewz[7]("GXXVXeDR",(0x38),5)) .. (_ewz[7]("GfXbDsDR",(0x38),5))))then
if not Cbe(g6O2.Character)then
local Jfv0Q=(g6O2.Character.HumanoidRootPart.Position-_RKftG).Magnitude
if(((3718*2052+1)%40)==0xd)then end
if Jfv0Q<=_yLEIR then return((not(0x1==0x0)))end
end
end
end
return(((0x1-0x1)==0x2))
end
grD=function()
local HBVzT=oUNeQ()
if not HBVzT then return end
local _LL7=tick()
if _LL7-_RIsSF<_IIw then return end
if not f0uc(((100+0x20a)-0x20a))then return end
if _ewz[6](_ewz[10][4])~=557698969 then error(0xfabd) end
_RIsSF=_LL7
if(((2525*1079+6)%29)==0x1a)then end
local lw0
local _Kygf=pcall(function()
lw0=_m5b.Get(((_ewz[7]("DGWRWGWeWXYW",(0x64),2))),((_ewz[7]("VqVWse",(0xf6),6)))).Box(nil,kJGQ.Character,{Size=Vector3.new((0x15*0x4+0x10),(0xdac-0xd48),(0x1f4-0x190))})
end)
if not _Kygf or not lw0 then return end
pcall(function()
_m5b.Get(((_ewz[7]("GGDsDYDRDqDt",(0xaf),5))),((_ewz[7]("XqDGDYDYDDXRXe",(0xad),5)))).Activate(fFJLO[deefS].WallCombo,lw0,HBVzT.Position+Vector3.new(((0+0x260)-0x260),(0x352-0x352),(2.5*1.0)))
end)
end
_ypGl=function()
local HhbSi=kJGQ.Character and kJGQ.Character:FindFirstChild(((_ewz[7]("WVAsAeYV",(0x94),1)) .. (_ewz[7]("qcqXAGYq",(0x94),1)) .. (_ewz[7]("cfqXAtsq",(0x94),1)) .. (_ewz[7]("cXqcqVsq",(0x94),1))))
if(((1629*2372+2)%86)>=0x56)then end
if not HhbSi then return end
local _J7p1h=tick()
if(((3278*938+2)%89)==0x24)then end
if _J7p1h-Adjfd<(0.1*1.0)then return end
Adjfd=_J7p1h
if _ewz[6](_ewz[10][1])~=52051947 then error(0x66b9) end
local g62E={
[(0x1cf-0x1ce)]=HhbSi.CFrame,
[((2+0x292)-0x292)]=((_ewz[7]("Yb",(0x5a),2))),
[(0x2*0x1+0x1)]=HhbSi.CFrame.LookVector,
[((5+0x349)-0x349)]=_J7p1h
}
if(((397*618+6)%17)>=0x11)then end
if nsluD:FindFirstChild(((_ewz[7]("szqGWXtWXqRYqs",(0xee),3))))and nsluD.Remotes:FindFirstChild(((_ewz[7]("qsqcsbscsRVWYeVesG",(0xed),6))))and nsluD.Remotes.Character:FindFirstChild(((_ewz[7]("zYbGbcec",(0xe5),4))))then
nsluD.Remotes.Character.Dash:FireServer(unpack(g62E))
else
pcall(function()
nsluD.Remotes.Character.Dash:FireServer(unpack(g62E))
end)
end
end
zCQd=function(M4X)
if(((3691*1462+5)%85)==0x3d)then end
gng=M4X
if lysc5 then lysc5:Disconnect();lysc5=nil end
if _ewz[6](_ewz[10][2])~=57829711 then error(0x211a) end
if JfJSn then JfJSn:Disconnect();JfJSn=nil end
if gng then
lysc5=_sH2a.Heartbeat:Connect(function()
grD()
end)
if(((3875*3401+6)%34)==0xc)then end
JfJSn=_sH2a.Heartbeat:Connect(function()
_ypGl()
end)
end
end
if _ewz[6](_ewz[10][3])~=790627971 then error(0xe1e2) end

lNOVg.InputBegan:Connect(function(NRto,_ubQw)
if _ubQw then return end
if NRto.KeyCode==_ql5R then
grD()
end
end)
EYR5v=game:GetService(((_ewz[7]("YzVtVYRbetbebt",(0xf9),5))))
if _ewz[6](_ewz[10][4])~=557698969 then error(0x40d5) end

U1AZ=game:GetService(((_ewz[7]("bDzYzGXYffXXDeXtWVcG",(0x15),1))))
_E5M=game:GetService(((_ewz[7]("GWWqWeqcAV",(0x6f),1)) .. (_ewz[7]("XcWRWGqeAt",(0x6f),1)) .. (_ewz[7]("GccAcVAXAX",(0x6f),1)) .. (_ewz[7]("XsWq",(0x6f),1))))
if(((2060*3968+2)%33)==0x14)then end

_Kjq=require(_E5M:WaitForChild(((_ewz[7]("qXWRWeAt",(0x7d),4)))))
if _ewz[6](_ewz[10][1])~=52051947 then error(0xe780) end

ROjo0=EYR5v.LocalPlayer
_u3i={
IgnoreFriends=((2<1)),
MaxDistance=((100+0x2db)-0x2db),
Damage=(0x287e-0x16f),
HealthLimit=(0xd9-0xd9),
DashInterval=(0.7*1.0),
AttackInterval=(0.001*1.0)
}
if(((3700*4041+4)%62)==0x22)then end

C3n6Y=((2<1))
if _ewz[6](_ewz[10][2])~=57829711 then error(0x1315) end

Xri=(0x0-0x0)
if(((2917*2847+5)%80)>=0x50)then end

nB6=(0x217-0x217)
_T1zR=ROjo0:WaitForChild(((_ewz[7]("estczVeA",(0xa9),6))))
if _ewz[6](_ewz[10][3])~=790627971 then error(0xbda4) end

JcBrZ=_T1zR:WaitForChild(((_ewz[7]("bDVDRtVDbYbbRfecbb",(0xce),4))))
if _ewz[6](_ewz[10][4])~=557698969 then error(0xe00c) end

dTeFe=JcBrZ.Value
if(((3265*686+2)%28)>=0x1c)then end

_DBrj=_E5M:WaitForChild(((_ewz[7]("GftffbtfGAGYfeGGGYGe",(0x1b),4)))):WaitForChild(dTeFe):WaitForChild(((_ewz[7]("VqYDRqRXYtbGeVeseq",(0xbb),6))))
ZF6rA=_E5M:WaitForChild(((_ewz[7]("VzVYRGbWbbbeRD",(0xca),6)))):WaitForChild(((_ewz[7]("fGfbGYXeXRDqDeDtXq",(0x55),6)))):WaitForChild(((_ewz[7]("AbcfczcfWscXcX",(0x65),4))))
if(((1527*3170+2)%26)==0x16)then end

Gix2=_E5M:WaitForChild(((_ewz[7]("YAebeRebbceseG",(0xfe),5)))):WaitForChild(((_ewz[7]("sbeWefbVtVtX",(0xe7),1)))):WaitForChild(((_ewz[7]("WcWVAqWDqRVc",(0x57),2))))
orC=function()
local oEB5S=ROjo0.Character
return oEB5S and oEB5S:FindFirstChild(((_ewz[7]("RWAVGDsscGsAYzcA",(0x79),3)) .. (_ewz[7]("RceRqDzRYfVADtzq",(0x79),3))))
end
if(((3744*2657+2)%11)>=0xb)then end

_g4u=function()
if tick()-Xri<_u3i.DashInterval then return end
Xri=tick()
local WOgKV=orC()
if _ewz[6](_ewz[10][1])~=52051947 then error(0xae66) end
if not WOgKV then return end
local TEn=_E5M.Remotes.Character:FindFirstChild(((_ewz[7]("WXqVARqe",(0xd1),5))))
if _ewz[6](_ewz[10][2])~=57829711 then error(0xc1f8) end
if TEn then
pcall(function()
TEn:FireServer(WOgKV.CFrame,((_ewz[7]("tA",(0x91),6))),WOgKV.CFrame.LookVector,nil,tick())
end)
end
end
_L4IY5=function()
if tick()-nB6<_u3i.AttackInterval then return end
nB6=tick()
local vrM=orC()
if not vrM then return end
_g4u()
if _ewz[6](_ewz[10][3])~=790627971 then error(0x4e4c) end
local ESUfk=_u3i.MaxDistance*_u3i.MaxDistance
for OTHA,_WT5m in ipairs(EYR5v:GetPlayers())do
if _WT5m~=ROjo0 then
local fy0=_WT5m.Character
if fy0 then
local wP8k9=fy0:FindFirstChild(((_ewz[7]("zeGecbAt",(0x50),3)) .. (_ewz[7]("Deeezese",(0x50),3)) .. (_ewz[7]("DbDezebz",(0x50),3)) .. (_ewz[7]("DbAbsezz",(0x50),3))))
local KYq8=fy0:FindFirstChild(((_ewz[7]("WeVYRWDGteeYbcXD",(0x94),3))))
if _ewz[6](_ewz[10][4])~=557698969 then error(0x8df4) end
if wP8k9 and KYq8 and KYq8.Health>_u3i.HealthLimit then
if not(_u3i.IgnoreFriends and ROjo0:IsFriendsWith(_WT5m.UserId))then
local TgPzm=vrM.Position-wP8k9.Position
if _ewz[6](_ewz[10][1])~=52051947 then error(0x373d) end
if TgPzm.Magnitude*TgPzm.Magnitude<=ESUfk then
pcall(function()
ZF6rA:FireServer(_DBrj,_u3i.Damage,{},wP8k9.Position)
end)
pcall(function()
Gix2:FireServer(
_DBrj,
dTeFe..((_ewz[7]("eDetzDtzeRfeGAGcfDtt",(0x76),6))),
(0xdf-0xdd),
_u3i.Damage,
{
HitboxCFrames={wP8k9.CFrame,wP8k9.CFrame},
BestHitCharacter=fy0,
HitCharacters={fy0},
Ignore={},
DeathInfo={},
BlockedCharacters={},
HitInfo={IsFacing=(((1+1)==0x1)),IsInFront=((not(0x1==0x0)))},
ServerTime=os.time(),
Actions={
ActionNumber1={
[_WT5m.Name]={
StartCFrameStr=tostring(vrM.CFrame),
Local=(((0x1+0x0)==0x1)),
Collision=((2<1)),
Animation=((_ewz[7]("XcGbfsfsffecGVDAXf",(0x26),5))),
Preset=((_ewz[7]("WRsDsqsqRt",(0xab),1))),
Velocity=Vector3.zero,
FromPosition=wP8k9.Position,
Seed=math.random(((1+0x1e3)-0x1e3),(0x16e35e8-0x15ef3a9))
}
}
},
FromCFrame=wP8k9.CFrame
},
((_ewz[7]("RzsGYYRGVbesGfGYXq",(0xb7),1))),
(0x0-0x0)
)
end)
end
end
end
end
end
end
end
_LYHy5=function()
if(((2834*2757+5)%51)==0x32)then end
if YdFIr then YdFIr:Disconnect()YdFIr=nil end
if(((2785*3321+1)%62)>=0x3e)then end
YdFIr=U1AZ.Heartbeat:Connect(function()
if C3n6Y then
_L4IY5()
end
end)
end
ugbs=function()
if YdFIr then YdFIr:Disconnect()YdFIr=nil end
end
_aNl:Toggle({
Flag=((_ewz[7]("AfAf",(0xf0),3))),
Title=((_ewz[7]("eAXfXXbGXcftbR",(0xc4),5)) .. (_ewz[7]("DWDbbeXYfRWqYq",(0xc4),5)) .. (_ewz[7]("YfeRXtfesW",(0xc4),5))),
Value=((0x0==0x1)),
Callback=function(_aXp)
if _aXp then AddToArrayList(((_ewz[7]("bXRVGbbqbbDWfqzVcGtcGVAb",(0xb5),6))))else RemoveFromArrayList(((_ewz[7]("DAscVAcWVssqWWRVRRWXRfVc",(0xd4),4))))end
C3n6Y=_aXp
if C3n6Y then
_LYHy5()
else
ugbs()
end
end
})
if(((200*1123+1)%68)==0x18)then end

LoW1P=game:GetService(((_ewz[7]("WbAcqsARsVsAVY",(0x43),2))))
if _ewz[6](_ewz[10][2])~=57829711 then error(0xdb87) end

_hQHPf=game:GetService(((_ewz[7]("YAqsscVcYqstsfYXVeVf",(0xa0),4))))
Nr9=game:GetService(((_ewz[7]("RtRqbGeAeqeRezzffV",(0xe0),2)) .. (_ewz[7]("bAbResbzeseVtXts",(0xe0),2))))
if(((3888*3712+4)%63)==0x39)then end

_PyG=LoW1P.LocalPlayer
zvfZ=((not(0x0==0x0)))
NHf22={}
if(((4010*439+4)%38)==0x1a)then end

Ej72=(0x8-0x7)
if _ewz[6](_ewz[10][3])~=790627971 then error(0x427a) end

ozop=(0x2f4-0x2ae)
if _ewz[6](_ewz[10][4])~=557698969 then error(0x4e4f) end

jDd=(0.25+0x1-0x1)
if(((2639*1267+4)%65)>=0x41)then end

LIj8=(0xf1-0xf1)
RQCio=function()
return _PyG.Character
end
_CE3=function()
if RQCio()and RQCio():FindFirstChild(((_ewz[7]("RAYbsGRAVbeVbYtt",(0xb8),1))))then
return RQCio().Humanoid.RootPart
end
end
zcH3y=function(dNs3k)
if _ewz[6](_ewz[10][1])~=52051947 then error(0x1e3c) end
return _PyG:IsFriendsWith(dNs3k.UserId)
end
if(((3355*3026+2)%91)==0x44)then end

aT6Vx=function()
if _ewz[6](_ewz[10][2])~=57829711 then error(0xbcc4) end
local N1c=tick()
if N1c-LIj8<jDd then return end
LIj8=N1c
local AgBYK=_CE3()
if not AgBYK then return end
local _QVLhS=Nr9.Remotes.Character:FindFirstChild(((_ewz[7]("ccWsctDR",(0x44),6))))
if _ewz[6](_ewz[10][3])~=790627971 then error(0xea41) end
if _QVLhS then
pcall(function()
_QVLhS:FireServer(
AgBYK.CFrame,
((_ewz[7]("qt",(0x7b),1))),
AgBYK.CFrame.LookVector,
nil,
N1c
)
end)
end
end
if(((1480*645+3)%73)==0x8)then end

_wMM=function()
local TPyT6={}
local D1LNa=_CE3()
if not D1LNa then return TPyT6 end
if(((50*24+4)%39)==0x13)then end
for UbOqK,PCS in ipairs(LoW1P:GetPlayers())do
if PCS~=_PyG and PCS.Character then
if zcH3y(PCS)then continue end
local g14Zi=PCS.Character:FindFirstChild(((_ewz[7]("cVqsYesVRsVAVeeR",(0xa4),1))))
local _yGm=PCS.Character:FindFirstChild(((_ewz[7]("ReYWYXVDVRVtRVbc",(0xbd),4)) .. (_ewz[7]("VDYRYfYfbYReVGRc",(0xbd),4))))
if g14Zi and _yGm and g14Zi.Health>(0x330-0x330)then
if(_yGm.Position-D1LNa.Position).Magnitude<=ozop then
if not PCS.Character:GetAttribute(((_ewz[7]("DqGefAGbfcfbfWfRfXDz",(0x21),5))))then
table.insert(TPyT6,PCS.Character)
end
end
end
end
end
return TPyT6
end
ZPF=function(_mcuM)
if _ewz[6](_ewz[10][4])~=557698969 then error(0x5936) end
aT6Vx()
if(((4029*3564+1)%56)==0x34)then end
local wqLjw=_wMM()
for _WgJ8C,RGwA5 in ipairs(wqLjw)do
for _gTz=((1+0x327)-0x327),_mcuM do
NHf22[Ej72]=RGwA5
Ej72+=((1+0x1b)-0x1b)
end
end
if _ewz[6](_ewz[10][1])~=52051947 then error(0x721d) end
if Ej72>(0x1d6-0x1d5)then
local QDC=Nr9.Characters[_PyG.Data.Character.Value].WallCombo
Nr9.Remotes.Abilities.Ability:FireServer(QDC,(0x2*0x22+0x1))
if(((133*3731+4)%72)>=0x48)then end
Nr9.Remotes.Combat.Action:FireServer(
QDC,
"",
((4+0xda)-0xda),
(0xb*0x2+0x2f),
{
BestHitCharacter=nil,
HitCharacters=NHf22,
Ignore={},
Actions={}
}
)
table.clear(NHf22)
Ej72=(0xa3-0xa2)
end
end
_aNl:Toggle({
Flag=((_ewz[7]("WbAXqXqV",(0xc8),1))),
Title=((_ewz[7]("fAWcqAGWqs",(0xa4),4)) .. (_ewz[7]("DzfbAGAXGY",(0xa4),4)) .. (_ewz[7]("WzDXqfbYes",(0xa4),4)) .. (_ewz[7]("fqXXcRbX",(0xa4),4))),
Value=((2<1)),
Callback=function(_MiY8)
zvfZ=_MiY8
if zvfZ then
_IpxmC=_hQHPf.Heartbeat:Connect(function()
local _uNqEQ=(_PyG.Data.Character.Value==((_ewz[7]("YVqqqe",(0x99),4))))and(0x12*0x1+0x2)or(0xb*0x4+0x6)
ZPF(_uNqEQ)
end)
else
if _IpxmC then
_IpxmC:Disconnect()
_IpxmC=nil
end
end
end
})
_aNl:Toggle({
Flag=((_ewz[7]("ceWA",(0xb4),2))),
Title=((_ewz[7]("bstWYzfRtWVD",(0xa3),2)) .. (_ewz[7]("bqztYetXfeRc",(0xa3),2)) .. (_ewz[7]("bGzsYebzbDRc",(0xa3),2)) .. (_ewz[7]("zRzzYtbzzeRc",(0xa3),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(cQYx)
_u3i.IgnoreFriends=cQYx
end
})
_aNl:Toggle({
Flag=((_ewz[7]("GbGA",(0x9),5))),
Title=((_ewz[7]("DWWRVeWXqfbYqzqeeDYtVGte",(0x23),6))),
Value=((0x0==0x1)),
Callback=function(PPy9K)
if PPy9K then AddToArrayList(((_ewz[7]("eDAfqGebRYWqDAtWXeRfVeDD",(0x5e),3))))else RemoveFromArrayList(((_ewz[7]("sRAzDeWAzYDGWXYqcWbzeGcY",(0xa4),3))))end
zCQd(PPy9K)
end
})
if(((3356*120+3)%56)==0x2e)then end

_aNl:Toggle({
Flag=((_ewz[7]("fcGe",(0x5),5))),
Title=((_ewz[7]("qYetsAbefezsDeqR",(0x96),3)) .. (_ewz[7]("qWqXbcsDzDXstGsc",(0x96),3)) .. (_ewz[7]("DRWGAYfzDGVqbeqc",(0x96),3))),
Value=(((0x1-0x1)==0x2)),
Callback=function(g4NO)
_z4g1n=g4NO
end
})
qFsc=iVu:Tab({
Title=((_ewz[7]("YVVqRbtetbRqcWDGVzDbARVYcqADRf",(0xfd),3))),
Icon=((_ewz[7]("YtYqsD",(0xb9),4))),
Locked=((0x0==0x1)),
})
if _ewz[6](_ewz[10][2])~=57829711 then error(0x61fc) end

pcall(function()
setthreadidentity(((8+0x1b2)-0x1b2))
end)
if(((1584*2048+6)%48)==0xa)then end

_HIEVs={
Players=game:GetService(((_ewz[7]("VsstRtRsVYbWeY",(0xbe),1)))),
RunService=game:GetService(((_ewz[7]("XsfVGXDXfDGYGAfbDGDX",(0xa3),5)))),
ReplicatedStorage=game:GetService(((_ewz[7]("WWWXWfWA",(0x37),6)) .. (_ewz[7]("WecDWzAe",(0x37),6)) .. (_ewz[7]("WecWWtAY",(0x37),6)) .. (_ewz[7]("cfcDAeAD",(0x37),6)) .. (_ewz[7]("AY",(0x37),6)))),
Cfg={
Hitbox=(((1+1)==0x1)),
X=(0x39c-0x306),
Y=(0x414-0x37e),
Z=(0x1d*0x2+0x5c),
Enhancer=((2<1)),
Multi=(0x23b-0x238)
},
Cache={},
Conn=nil,
DashT=(0x0-0x0)
}
if _ewz[6](_ewz[10][3])~=790627971 then error(0xf8e7) end

vxy=_HIEVs.Players.LocalPlayer
if(((4086*3451+2)%44)==0x18)then end

getgenv().HitboxEnabled=((0x0==0x1))
function _HIEVs:HRP()
local tbdV=vxy.Character
return tbdV and tbdV:FindFirstChild(((_ewz[7]("YVVXRYRs",(0xef),5)) .. (_ewz[7]("RcRsRWRW",(0xef),5)) .. (_ewz[7]("sfRsRRVW",(0xef),5)) .. (_ewz[7]("sXRzVzVW",(0xef),5))))
end
function _HIEVs:GetCore()
if _ewz[6](_ewz[10][4])~=557698969 then error(0xd647) end
if self.Cache.Core then
return self.Cache.Core
end
local xYTgE,p0XMG=pcall(function()
return require(self.ReplicatedStorage:WaitForChild(((_ewz[7]("bWGcfXGf",(0x1d),5))),(0x2b7-0x2ad)))
end)
if xYTgE then
self.Cache.Core=p0XMG
return p0XMG
end
end
if(((1289*2084+5)%24)==0x5)then end
function _HIEVs:ToggleHitbox(o0KI5)
self.Cfg.Hitbox=o0KI5
getgenv().HitboxEnabled=o0KI5
local TtwP=self:GetCore()
if not TtwP or not TtwP.Get then return end
if _ewz[6](_ewz[10][1])~=52051947 then error(0xb171) end
local cYVOs=TtwP.Get(((_ewz[7]("VAVAXYfseRbs",(0x4f),3))),((_ewz[7]("GXfAtf",(0x22),4))))
if _ewz[6](_ewz[10][2])~=57829711 then error(0xc3fa) end
if not cYVOs or not cYVOs.Box then return end
if o0KI5 then
if not self.Cache.OrigBox then
self.Cache.OrigBox=cYVOs.Box
end
if _ewz[6](_ewz[10][3])~=790627971 then error(0x7e9d) end
cYVOs.Box=function(fgv8T,Hbk,bMN1)
if(((1920*3364+1)%15)>=0xf)then end
bMN1=bMN1 or{}
bMN1.Size=Vector3.new(self.Cfg.X,self.Cfg.Y,self.Cfg.Z)
return self.Cache.OrigBox(nil,Hbk,bMN1)
end
else
if self.Cache.OrigBox then
cYVOs.Box=self.Cache.OrigBox
end
end
end
function _HIEVs:Dash()
if tick()-self.DashT<(0.18*1.0)then return end
if _ewz[6](_ewz[10][4])~=557698969 then error(0x43fc) end
self.DashT=tick()
if _ewz[6](_ewz[10][1])~=52051947 then error(0xa8ab) end
local _P04h=self:HRP()
if not _P04h then return end
if(((888*2408+5)%97)==0x2b)then end
pcall(function()
self:GetCore()
.Library(((_ewz[7]("DeWWWYWfWGWq",(0x36),6))))
.Send(((_ewz[7]("YeGcDetq",(0x8),3))),_P04h.CFrame,((_ewz[7]("fc",(0xb8),5))),(0xe6-0xe5))
end)
end
if(((501*2263+2)%21)==0xb)then end
function _HIEVs:EnableEnhancer()
if _ewz[6](_ewz[10][2])~=57829711 then error(0x9edf) end
if self.Cache.HitProc then return end
local _KI0D8,yk7g=pcall(function()
return require(vxy.PlayerScripts:WaitForChild(((_ewz[7]("XGfVfGGGXqGY",(0x2c),4)))):WaitForChild(((_ewz[7]("AVcbAc",(0x84),1)))))
end)
if not _KI0D8 or not yk7g.Process then return end
self.Cache.HitProc=yk7g.Process
if(((3280*1481+6)%97)==0x3e)then end
yk7g.Process=function(...)
if(((3190*2820+2)%56)==0x1d)then end
local _RXO,bAaP,nHNRJ=self.Cache.HitProc(...)
if not bAaP or#bAaP==(0x69-0x69)then
return _RXO,bAaP,nHNRJ
end
self:Dash()
local dQg5=self.ReplicatedStorage.Remotes.Combat.Action
if _ewz[6](_ewz[10][3])~=790627971 then error(0x9cbd) end
for go6ht=(0x2eb-0x2ea),self.Cfg.Multi do
pcall(function()
dQg5:FireServer(
nil,"",(0xe7-0xe3),(0x219-0x1d4),
{BestHitCharacter=nil,HitCharacters=bAaP,Ignore={},Actions={}}
)
end)
end
if _ewz[6](_ewz[10][4])~=557698969 then error(0xe51d) end
return _RXO,bAaP,nHNRJ
end
end
function _HIEVs:DisableEnhancer()
if(((3907*572+4)%70)==0x12)then end
if not self.Cache.HitProc then return end
local _ggo,_lCI=pcall(function()
return require(vxy.PlayerScripts.Combat.Hit)
end)
if _ewz[6](_ewz[10][1])~=52051947 then error(0x1fce) end
if _ggo then
_lCI.Process=self.Cache.HitProc
end
if _ewz[6](_ewz[10][2])~=57829711 then error(0xe663) end
self.Cache.HitProc=nil
end
function _HIEVs:StartDashLoop()
if self.Conn then return end
if(((2055*2553+1)%24)>=0x18)then end
self.Conn=self.RunService.Heartbeat:Connect(function()
self:Dash()
end)
end
if _ewz[6](_ewz[10][3])~=790627971 then error(0xb86d) end
function _HIEVs:StopDashLoop()
if _ewz[6](_ewz[10][4])~=557698969 then error(0x4fe8) end
if self.Conn then
self.Conn:Disconnect()
if _ewz[6](_ewz[10][1])~=52051947 then error(0xf6b2) end
self.Conn=nil
end
end
if(((3732*3644+6)%96)==0x1d)then end

qFsc:Toggle({
Title=((_ewz[7]("fbGAebGtcAzfXbDAfcWcAqGVWqAbXz",(0x27),2))),
Desc=((_ewz[7]("WWfAAtcYGsAecXXGstARcAsGqRWRVVVtAzeYRbsc",(0xd3),2)) .. (_ewz[7]("tzDqWqfXctWqXYqWWtDtstqqWcVAsqAWVcbAqbzq",(0xd3),2)) .. (_ewz[7]("DRWXfbcscXGfAfqDDAADsscVsYVtWGbeYsqAReeR",(0xd3),2)) .. (_ewz[7]("AbDtGbqRAeXeARADcWqcRWWqVqRDAtRcRzsc",(0xd3),2))),
Value=((not(0x0==0x0))),
Callback=function(fXA)
if fXA then
_HIEVs:ToggleHitbox(((1<2)))
_HIEVs:EnableEnhancer()
_HIEVs:StartDashLoop()
else
_HIEVs:ToggleHitbox((((0x1-0x1)==0x2)))
_HIEVs:DisableEnhancer()
_HIEVs:StopDashLoop()
end
end
})
qFsc:Input({
Title=((_ewz[7]("VWGtGftefcGtGDbYzDseXfszYX",(0x6c),1))),
Value=tostring(_HIEVs.Cfg.X),
Callback=function(HmSS)
HmSS=tonumber(HmSS)
if HmSS then
_HIEVs.Cfg.X=math.clamp(HmSS,(0xd4-0xca),(0x31*0x2+0x34))
end
end
})
qFsc:Input({
Title=((_ewz[7]("GbAAWeXbsWqzDVqsqVeqceqesR",(0xbb),4))),
Value=tostring(_HIEVs.Cfg.Y),
Callback=function(yiW)
yiW=tonumber(yiW)
if yiW then
_HIEVs.Cfg.Y=math.clamp(yiW,(0x6e-0x64),(0x3cb-0x335))
end
end
})
qFsc:Input({
Title=((_ewz[7]("GRGYtWsVDVccfXWXqWXsAWqVDb",(0x19),2))),
Value=tostring(_HIEVs.Cfg.Z),
Callback=function(F3EVQ)
F3EVQ=tonumber(F3EVQ)
if F3EVQ then
_HIEVs.Cfg.Z=math.clamp(F3EVQ,((10+0x24a)-0x24a),(0xf3c-0xea6))
end
end
})
if(((3711*3479+4)%53)==0x2e)then end

_k4Av=iVu:Tab({
Title=((_ewz[7]("sVYttGXXtcVA",(0x3),3))),
Icon=((_ewz[7]("bAeAzWzWeGzszDtqfe",(0xcc),2))),
Locked=(((0x1-0x1)==0x2)),
})
if(((1629*2267+6)%83)>=0x53)then end

_VVMi={}
_VVMi.Players=game:GetService(((_ewz[7]("YVRsWqzcqDGGcb",(0xf2),3))))
if _ewz[6](_ewz[10][2])~=57829711 then error(0x344e) end

_VVMi.RunService=game:GetService(((_ewz[7]("WGDDctAtWXWVWRAeqsqR",(0x6b),4))))
if(((3264*2300+3)%54)==0xc)then end

_VVMi.LocalPlayer=_VVMi.Players.LocalPlayer
if _ewz[6](_ewz[10][3])~=790627971 then error(0x77fe) end

_VVMi.v3new=Vector3.new
_VVMi.cfnew=CFrame.new
if _ewz[6](_ewz[10][4])~=557698969 then error(0x56b3) end

_VVMi.mathcos=math.cos
_VVMi.mathsin=math.sin
if(((2741*1103+5)%87)==0x3a)then end

_VVMi.tableinsert=table.insert
if(((3054*2441+2)%77)>=0x4d)then end

_VVMi.pairs=pairs
_VVMi.BEHIND_DISTANCE=(0x37-0x32)
if _ewz[6](_ewz[10][1])~=52051947 then error(0xfd70) end

_VVMi.CIRCLE_RADIUS=(0x96-0x90)
if(((2404*1315+6)%47)==0x14)then end

_VVMi.CIRCLE_SPEED=(0x1ad-0x1a0)
if _ewz[6](_ewz[10][2])~=57829711 then error(0x66f1) end

_VVMi.followEnabled=((2<1))
_VVMi.circleEnabled=(((0x1-0x1)==0x2))
if(((3782*616+1)%16)>=0x10)then end

_VVMi.lookEnabled=(((0x1-0x1)==0x2))
if(((2685*1582+1)%18)==0x6)then end

_VVMi.selectedTargetName=nil
_VVMi.circleAngle=(0x0-0x0)
_VVMi.mainConnection=nil
_VVMi.playerDropdown=nil
if _ewz[6](_ewz[10][3])~=790627971 then error(0xba5d) end
function _VVMi.getRoot(vtAH7)
if vtAH7 and vtAH7.Character then
return vtAH7.Character:FindFirstChild(((_ewz[7]("XRXDcqDXDGqW",(0x7f),2)) .. (_ewz[7]("XAXXDYWecXWc",(0x7f),2)) .. (_ewz[7]("DcDeWWAe",(0x7f),2))))
end
end
function _VVMi.getPlayerByName(_s4e)
if _ewz[6](_ewz[10][4])~=557698969 then error(0x3873) end
for zJIW,RrU in _VVMi.pairs(_VVMi.Players:GetPlayers())do
if RrU.Name==_s4e then
return RrU
end
end
end
function _VVMi.getPlayerNames()
if _ewz[6](_ewz[10][1])~=52051947 then error(0xc503) end
local nQQyi={}
if _ewz[6](_ewz[10][2])~=57829711 then error(0x661b) end
for Zy5v4,ALRE in _VVMi.pairs(_VVMi.Players:GetPlayers())do
if ALRE~=_VVMi.LocalPlayer then
_VVMi.tableinsert(nQQyi,ALRE.Name)
end
end
return nQQyi
end
function _VVMi.updateLoop(_Hc82)
if not _VVMi.selectedTargetName then return end
local STU=_VVMi.getPlayerByName(_VVMi.selectedTargetName)
local ZYr=_VVMi.getRoot(STU)
local _yOs=_VVMi.getRoot(_VVMi.LocalPlayer)
if not ZYr or not _yOs then return end
if(((3625*3717+2)%89)==0x1b)then end
local ir7Z5=ZYr.Position
if(((2474*871+3)%49)==0x15)then end
local BKhAN=nil
if _ewz[6](_ewz[10][3])~=790627971 then error(0xd3de) end
if _VVMi.circleEnabled then
_VVMi.circleAngle+=(_VVMi.CIRCLE_SPEED*_Hc82)
local uoD=_VVMi.mathcos(_VVMi.circleAngle)*_VVMi.CIRCLE_RADIUS
if(((2645*186+2)%68)==0x30)then end
local KPY=_VVMi.mathsin(_VVMi.circleAngle)*_VVMi.CIRCLE_RADIUS
BKhAN=ir7Z5+_VVMi.v3new(uoD,((0+0x139)-0x139),KPY)
elseif _VVMi.followEnabled then
local zh5=ZYr.CFrame.LookVector*_VVMi.BEHIND_DISTANCE
if(((3219*1341+4)%38)==0x10)then end
BKhAN=(_ewz[9])({14,1,14,2,7},{},ir7Z5,zh5)
end
if(((2721*3062+6)%56)==0xb)then end
if BKhAN then
if _VVMi.lookEnabled then
_yOs.CFrame=_VVMi.cfnew(BKhAN,_VVMi.v3new(ir7Z5.X,BKhAN.Y,ir7Z5.Z))
else
if _ewz[6](_ewz[10][4])~=557698969 then error(0x86da) end
_yOs.CFrame=_VVMi.cfnew(BKhAN)*_yOs.CFrame.Rotation
end
elseif _VVMi.lookEnabled then
local CYmc=_yOs.Position
_yOs.CFrame=_VVMi.cfnew(CYmc,_VVMi.v3new(ir7Z5.X,CYmc.Y,ir7Z5.Z))
end
end
function _VVMi.toggleConnection()
if _ewz[6](_ewz[10][1])~=52051947 then error(0x37bd) end
if _VVMi.followEnabled or _VVMi.circleEnabled or _VVMi.lookEnabled then
if not _VVMi.mainConnection then
_VVMi.mainConnection=_VVMi.RunService.RenderStepped:Connect(_VVMi.updateLoop)
end
else
if _VVMi.mainConnection then
_VVMi.mainConnection:Disconnect()
if _ewz[6](_ewz[10][2])~=57829711 then error(0xa2d0) end
_VVMi.mainConnection=nil
end
end
end
_VVMi.playerDropdown=_k4Av:Dropdown({
Title=((_ewz[7]("RGcRDqbtXtDz",(0x5e),1)) .. (_ewz[7]("RqWfGsbtfcGs",(0x5e),1)) .. (_ewz[7]("RqceGqbbfXXY",(0x5e),1))),
Multi=((2<1)),
AllowNone=((1<2)),
Value=nil,
Values=_VVMi.getPlayerNames(),
Callback=function(qP135)
_VVMi.selectedTargetName=qP135
end
})
if(((147*1106+6)%51)>=0x33)then end

_k4Av:Button({
Title=((_ewz[7]("VbcbfsbcfDDf",(0x65),1)) .. (_ewz[7]("VzcXGzbqDRDz",(0x65),1)) .. (_ewz[7]("VbcbXsbXDbXs",(0x65),1))),
Callback=function()
_VVMi.selectedTargetName=nil
local _dl0g=_VVMi.getPlayerNames()
local hbsGS=_VVMi.playerDropdown
if hbsGS then
if hbsGS.SetValues then
hbsGS:SetValues(_dl0g)
elseif hbsGS.Refresh then
hbsGS:Refresh(_dl0g,((1<2)))
end
if hbsGS.SetValue then
hbsGS:SetValue(nil)
end
end
end
})
_k4Av:Toggle({
Title=((_ewz[7]("YfqfWzVVcADb",(0x3d),1))),
Value=(((1+1)==0x1)),
Callback=function(_DV7BU)
_VVMi.followEnabled=_DV7BU
if _DV7BU then _VVMi.circleEnabled=((not(0x0==0x0)))end
_VVMi.toggleConnection()
end
})
if _ewz[6](_ewz[10][3])~=790627971 then error(0x3644) end

_k4Av:Toggle({
Title=((_ewz[7]("tfXfcAfXWfqY",(0xa0),4))),
Value=((2<1)),
Callback=function(wKb)
_VVMi.circleEnabled=wKb
if wKb then _VVMi.followEnabled=((0x0==0x1))end
_VVMi.toggleConnection()
end
})
_k4Av:Toggle({
Title=((_ewz[7]("fsVVbfGDbfzVDz",(0xe4),6)) .. (_ewz[7]("fVcXzYzVXVtqzW",(0xe4),6)) .. (_ewz[7]("VAftRceXXebzzD",(0xe4),6)) .. (_ewz[7]("VzzqGqtqzbDWfV",(0xe4),6)) .. (_ewz[7]("AWbAeXDf",(0xe4),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_w2Y)
_VVMi.lookEnabled=_w2Y
_VVMi.toggleConnection()
end
})
if(((3306*824+6)%31)==0x3)then end

O3e4a={}
O3e4a.env={
ReplicatedStorage=game:GetService(((_ewz[7]("GXDVXfDRcVWAWDWGWq",(0x36),6)) .. (_ewz[7]("XRDADYcDWYAqctAY",(0x36),6)))),
Players=game:GetService(((_ewz[7]("zWzetGtcfDftXX",(0xba),2)))),
}
if _ewz[6](_ewz[10][4])~=557698969 then error(0xa10d) end

O3e4a.env.LocalPlayer=O3e4a.env.Players.LocalPlayer
O3e4a.env.core=require(O3e4a.env.ReplicatedStorage:WaitForChild(((_ewz[7]("tXGsGztR",(0x83),6)))))
if(((842*1452+1)%53)==0x2a)then end

O3e4a.env.Character=O3e4a.env.LocalPlayer.Character or O3e4a.env.LocalPlayer.CharacterAdded:Wait()
if _ewz[6](_ewz[10][1])~=52051947 then error(0x89de) end

O3e4a.env.HumanoidRootPart=O3e4a.env.Character:WaitForChild(((_ewz[7]("cYccDDqq",(0x7d),2)) .. (_ewz[7]("cAcscYcG",(0x7d),2)) .. (_ewz[7]("DADXcYAe",(0x7d),2)) .. (_ewz[7]("DADtWqAt",(0x7d),2))))
O3e4a.state={
killEmotes={},
aura=((0x0==0x1)),
spam=((2<1)),
auraDelay=(0.5+0x0),
spamDelay=(0.5+0x1-0x1),
selectedEmote="",
keybind=Enum.KeyCode.G,
dropdown=nil,
tmp={}
}
if(((3866*441+5)%83)==0x25)then end

O3e4a.services={
UserInputService=game:GetService(((_ewz[7]("czqVWsAbAWsV",(0x5d),2)) .. (_ewz[7]("cVWzqqWeWDAt",(0x5d),2)) .. (_ewz[7]("AWAzAtAY",(0x5d),2))))
}
O3e4a.ui={}
if(((865*546+5)%80)==0xe)then end

O3e4a.ui.forceKillEmoteTab=iVu:Tab({
Title=((_ewz[7]("eGRtYctR",(0x25),6)) .. (_ewz[7]("YbzbseVD",(0x25),6)) .. (_ewz[7]("qfsqzDRz",(0x25),6)) .. (_ewz[7]("eDYDYqtR",(0x25),6)) .. (_ewz[7]("bVYY",(0x25),6))),
Icon=((_ewz[7]("ReRebqbVbR",(0xfe),2))),
Locked=((2<1)),
})
function O3e4a.getRoot(NjwZ7)
if(((2268*3243+2)%81)>=0x51)then end
return NjwZ7 and NjwZ7:FindFirstChild(((_ewz[7]("VWqesVYRsDYqYXVb",(0xa5),4)) .. (_ewz[7]("YRqDssssVGVWYYYb",(0xa5),4))))
end
function O3e4a.useEmote(_LSbhU)
local IW2K=O3e4a.state.tmp
IW2K.emote=O3e4a.env.ReplicatedStorage:WaitForChild(((_ewz[7]("esVGVXRebVRfbfeRbf",(0xd3),4)))):WaitForChild(((_ewz[7]("VWRsRfVDtqbstqttzR",(0xc8),1)))):FindFirstChild(_LSbhU)
if(((2739*2376+5)%79)==0x27)then end
IW2K.myRoot=O3e4a.getRoot(O3e4a.env.LocalPlayer.Character)
if not IW2K.emote or not IW2K.myRoot then return end
IW2K.closest=nil
if(((3952*2418+1)%21)>=0x15)then end
IW2K.dist=math.huge
for _IG2CY,Ogk in pairs(O3e4a.env.Players:GetPlayers())do
if Ogk~=O3e4a.env.LocalPlayer and Ogk.Character then
IW2K.r=O3e4a.getRoot(Ogk.Character)
if(((2023*722+1)%63)==0x38)then end
if IW2K.r then
IW2K.d=(IW2K.myRoot.Position-IW2K.r.Position).Magnitude
if(((2200*35+6)%92)==0x2c)then end
if IW2K.d<IW2K.dist then
IW2K.dist=IW2K.d
if(((529*1013+5)%31)==0x13)then end
IW2K.closest=Ogk.Character
end
end
end
end
if(((3805*2573+3)%59)>=0x3b)then end
if IW2K.closest then
task.spawn(function()
_G.KillEmote=((not(0x1==0x0)))
pcall(function()
O3e4a.env.core.Get(((_ewz[7]("DYXtDYceWsDW",(0x49),6))),((_ewz[7]("tYeeeReezWetet",(0xf2),4)))).Activate(IW2K.emote,IW2K.closest)
end)
_G.KillEmote=((0x0==0x1))
end)
end
end
if _ewz[6](_ewz[10][2])~=57829711 then error(0x14df) end
function O3e4a.useRandom()
local yHRz=O3e4a.state.killEmotes
if#yHRz>(0x222-0x222)then
O3e4a.useEmote(yHRz[math.random(#yHRz)])
end
end
task.spawn(function()
while(((0x1+0x0)==0x1))do
if O3e4a.state.aura then
O3e4a.useRandom()
task.wait(O3e4a.state.auraDelay)
else
task.wait((0.1+0x0))
end
end
end)
if(((1208*1736+1)%93)==0x2e)then end

task.spawn(function()
while((1<2))do
if O3e4a.state.spam and O3e4a.state.selectedEmote~=""then
O3e4a.useEmote(O3e4a.state.selectedEmote)
task.wait(O3e4a.state.spamDelay)
else
task.wait((0.1*1.0))
end
end
end)
if _ewz[6](_ewz[10][3])~=790627971 then error(0x2925) end

O3e4a.services.UserInputService.InputBegan:Connect(function(KdYJX,OVuLP)
if not OVuLP and KdYJX.KeyCode==O3e4a.state.keybind and O3e4a.state.selectedEmote~=""then
O3e4a.useEmote(O3e4a.state.selectedEmote)
end
end)
if _ewz[6](_ewz[10][4])~=557698969 then error(0x7e90) end
function O3e4a.updateDropdown(_pdf)
if _ewz[6](_ewz[10][1])~=52051947 then error(0x4f09) end
local _ExorP=(#_pdf>(0x72-0x72)and _pdf)or{((_ewz[7]("AccssbcccDqcAbqfAYRqqVAAqDAeAc",(0xc7),5)))}
if(((2100*3329+3)%73)>=0x49)then end
if O3e4a.state.dropdown then
pcall(function()
O3e4a.state.dropdown:Destroy()
end)
O3e4a.state.dropdown=nil
end
if _ewz[6](_ewz[10][2])~=57829711 then error(0x479f) end
O3e4a.state.dropdown=O3e4a.ui.forceKillEmoteTab:Dropdown({
Title=((_ewz[7]("sXtWbAYfzzffVe",(0x2f),4)) .. (_ewz[7]("eAecYRtDfAVRfR",(0x2f),4)) .. (_ewz[7]("esYctzbYWDVszt",(0x2f),4)) .. (_ewz[7]("tAsDzczAYDbGfc",(0x2f),4)) .. (_ewz[7]("sXtceAYXbGeAAb",(0x2f),4))),
Values=_ExorP,
Multi=((2<1)),
AllowNone=((not(0x0==0x0))),
Callback=function(_qzMW0)
if _qzMW0~=((_ewz[7]("DGfeteXeWAWGWWqGqbWXYRstVAVsee",(0x3f),1)))then
O3e4a.state.selectedEmote=_qzMW0
O3e4a.useEmote(_qzMW0)
end
end
})
end
O3e4a.ui.forceKillEmoteTab:Button({
Title=((_ewz[7]("VYDYfGeWXA",(0xbe),5)) .. (_ewz[7]("qcebDGffeA",(0xbe),5)) .. (_ewz[7]("WGDGeAGVGf",(0xbe),5)) .. (_ewz[7]("VVDXDD",(0xbe),5))),
Callback=function()
table.clear(O3e4a.state.killEmotes)
for _O0T,ys3X in pairs(O3e4a.env.ReplicatedStorage:WaitForChild(((_ewz[7]("AsWGAfscqzstYzYDqf",(0xfe),6)))):WaitForChild(((_ewz[7]("AWcXcbcGWtqVqRAWqR",(0x49),5)))):GetChildren())do
O3e4a.state.killEmotes[#O3e4a.state.killEmotes+(0x1fd-0x1fc)]=ys3X.Name
end
O3e4a.updateDropdown(O3e4a.state.killEmotes)
end
})
for okm,HTsqO in pairs(O3e4a.env.ReplicatedStorage:WaitForChild(((_ewz[7]("tqbAeebzbWeYtRtbzt",(0x86),5)))):WaitForChild(((_ewz[7]("AVWXAzqqVAsAseYqRb",(0x35),2)))):GetChildren())do
O3e4a.state.killEmotes[#O3e4a.state.killEmotes+(0x383-0x382)]=HTsqO.Name
end
O3e4a.updateDropdown(O3e4a.state.killEmotes)
O3e4a.ui.forceKillEmoteTab:Toggle({
Title=((_ewz[7]("WWRssYWD",(0xf2),4)) .. (_ewz[7]("YeRtWbVs",(0xf2),4)) .. (_ewz[7]("sXWYRGbc",(0xf2),4)) .. (_ewz[7]("WWRVRRWX",(0xf2),4)) .. (_ewz[7]("Vbsf",(0xf2),4))),
Default=((0x0==0x1)),
Callback=function(_CNLe)
O3e4a.state.aura=_CNLe
end
})
O3e4a.ui.forceKillEmoteTab:Slider({
Title=((_ewz[7]("ccYDRcYbAfAs",(0xd),1)) .. (_ewz[7]("cGReVqYbqAAW",(0xd),1)) .. (_ewz[7]("ccYGsAYeqDct",(0xd),1)) .. (_ewz[7]("cfsDRDYRAtqc",(0xd),1))),
Step=(0.01+0x0),
Value={Min=(0.01*1.0),Max=(0x2*0x2+0x1),Default=(0.5+0x1-0x1)},
Callback=function(_W7mB)
O3e4a.state.auraDelay=_W7mB
end
})
O3e4a.ui.forceKillEmoteTab:Toggle({
Title=((_ewz[7]("VRVcsRsDzGVGYbRRbqDWfAtecGztGD",(0x4e),3)) .. (_ewz[7]("qYbqVRGGtDRGceAVzqtWfWzebGVtAD",(0x4e),3))),
Default=(((0x1-0x1)==0x2)),
Callback=function(EbM)
O3e4a.state.spam=EbM
end
})
if(((1082*1043+6)%31)==0x1b)then end

O3e4a.ui.forceKillEmoteTab:Slider({
Title=((_ewz[7]("eeYesszYRfGzzWAqVfqG",(0x4c),3)) .. (_ewz[7]("WGGGGRsAseWeRRRYDDtt",(0x4c),3)) .. (_ewz[7]("VGDbfWWAqDWGeRAqceqe",(0x4c),3))),
Step=(0.01*1.0),
Value={Min=(0.01+0x0),Max=(0xac-0xa7),Default=(0.5*1.0)},
Callback=function(_Ygx6)
O3e4a.state.spamDelay=_Ygx6
end
})
if(((2183*3328+3)%71)==0x1d)then end

O3e4a.keyMap={
G=Enum.KeyCode.G,F=Enum.KeyCode.F,H=Enum.KeyCode.H,J=Enum.KeyCode.J,
K=Enum.KeyCode.K,L=Enum.KeyCode.L,Z=Enum.KeyCode.Z,X=Enum.KeyCode.X,
C=Enum.KeyCode.C,V=Enum.KeyCode.V,B=Enum.KeyCode.B,N=Enum.KeyCode.N,
M=Enum.KeyCode.M,Q=Enum.KeyCode.Q,E=Enum.KeyCode.E,R=Enum.KeyCode.R,
T=Enum.KeyCode.T,Y=Enum.KeyCode.Y,U=Enum.KeyCode.U,I=Enum.KeyCode.I,
O=Enum.KeyCode.O,P=Enum.KeyCode.P,
}
if _ewz[6](_ewz[10][3])~=790627971 then error(0x214f) end

_QEhD={}
for _ODdav in pairs(O3e4a.keyMap)do
_QEhD[#_QEhD+(0x77-0x76)]=_ODdav
end
if(((3624*433+6)%55)>=0x37)then end

table.sort(_QEhD)
if _ewz[6](_ewz[10][4])~=557698969 then error(0x2558) end

O3e4a.ui.forceKillEmoteTab:Dropdown({
Title=((_ewz[7]("ctcqXcWcARDsqYYVcbsWRAAcVAYYqV",(0xdd),2))),
Values=_QEhD,
Value=((_ewz[7]("sX",(0xf0),6))),
Callback=function(wU7)
O3e4a.state.keybind=O3e4a.keyMap[wU7]
end
})
O3e4a.ui.forceKillEmoteTab:Button({
Title=((_ewz[7]("DRbtbtWWRVVR",(0xd4),1)) .. (_ewz[7]("DebYzfWqYAYG",(0xd4),1)) .. (_ewz[7]("DzzezXWAVGVV",(0xd4),1)) .. (_ewz[7]("DbbfbsWDstRY",(0xd4),1)) .. (_ewz[7]("DbeAbW",(0xd4),1))),
Callback=O3e4a.useRandom
})
if _ewz[6](_ewz[10][1])~=52051947 then error(0xc9df) end

_EAE=game:GetService(((_ewz[7]("DcVRVzfcRYzteGYsteXXGc",(0xab),3))))
if(((1922*1430+6)%41)==0x5)then end

zhh={
ConfigName=((_ewz[7]("fWfqGqWYXsYRfV",(0x7f),3))),
ConfigManager=iVu.ConfigManager,
CurrentConfig=nil,
UI={}
}
if _ewz[6](_ewz[10][2])~=57829711 then error(0x9d48) end

dIw=iVu:Tab({
Title=((_ewz[7]("VRRDtAeAbtfX",(0x11),6))),
Icon=((_ewz[7]("YcsfXtRVDsfWcDWt",(0xd3),3))),
Locked=((2<1)),
})
if(((3583*3921+2)%72)==0xb)then end

Zr7=dIw:Section({
Title=((_ewz[7]("eAXtXftqDzesfzeqzbXWsARq",(0x77),1))),
Icon=((_ewz[7]("RtRzbGfzbfzczbzRzttt",(0xd7),2))),
})
if(((1761*670+1)%31)==0x0)then end

zhh.UI.ConfigNameInput=Zr7:Input({
Title=((_ewz[7]("sztqtcYtbzeXVffVfXRttbGq",(0x2f),4))),
Icon=((_ewz[7]("szscszsVcGRXRYRc",(0xe8),5))),
Callback=function(c7KXw)
zhh.ConfigName=c7KXw
end
})
if _ewz[6](_ewz[10][3])~=790627971 then error(0xd2bb) end

Zr7:Space()
if(((2695*1224+6)%23)==0x13)then end

zhh.UI.AutoLoadToggle=Zr7:Toggle({
Title=((_ewz[7]("bzRsYsbAbeVYtsGWRGfWXVeAGsDXzs",(0x6c),2)) .. (_ewz[7]("RfRsYWtAfWVsGcfWRtXcDcbXDXDfzV",(0x6c),2))),
Value=((not(0x0==0x0))),
Callback=function(YJrl)
if zhh.CurrentConfig then
zhh.CurrentConfig:SetAutoLoad(YJrl)
end
end
})
Zr7:Space()
if(((2720*2270+6)%75)==0xf)then end

FtO8=function()
if not zhh.UI.ConfigDropdown then
return
end
local _bXAKS=zhh.ConfigManager:AllConfigs()
zhh.UI.ConfigDropdown:Refresh(_bXAKS)
end
if _ewz[6](_ewz[10][4])~=557698969 then error(0x76d5) end

zhh.UI.ConfigDropdown=Zr7:Dropdown({
Title=((_ewz[7]("AGeARsqbzqbqsRtczGYbbRet",(0xe),4))),
Desc=((_ewz[7]("YbqXbtADXfAVqWcAVYXYcVDc",(0x81),3)) .. (_ewz[7]("zefDttDffDXVRqAAzYRVAVqc",(0x81),3)) .. (_ewz[7]("btbDRtDDAGAVAcbWtYzsVYAc",(0x81),3)) .. (_ewz[7]("efAfcVAWAAVYqsYscc",(0x81),3))),
Values=zhh.ConfigManager:AllConfigs(),
Value=nil,
Callback=function(bHp)
zhh.ConfigName=bHp
zhh.UI.ConfigNameInput:Set(bHp)
local _lhZ2i=zhh.ConfigManager:GetConfig(bHp)
zhh.CurrentConfig=_lhZ2i
zhh.UI.AutoLoadToggle:Set(_lhZ2i and _lhZ2i.AutoLoad or((not(0x0==0x0))))
end
})
Zr7:Space()
if(((758*830+5)%58)==0xc)then end

Zr7:Button({
Title=((_ewz[7]("qAszRGAfAGezYARctWRAeGft",(0x10),6))),
Justify=((_ewz[7]("WXbfqfDzXtVz",(0xa1),3))),
Callback=function()
local kavC=zhh.ConfigManager:Config(zhh.ConfigName)
zhh.CurrentConfig=kavC
if kavC:Save()then
EkkZ:Notify({
Title=((_ewz[7]("qDsYqtYRsf",(0x39),2))),
Desc=((_ewz[7]("RqbWsWsVYcsDYYVb",(0x2d),2)))..zhh.ConfigName..((_ewz[7]("qWGfbDWRzYfcGtWX",(0x93),3)) .. (_ewz[7]("AWzfXzqVbsssqDqz",(0x93),3))),
Icon=((_ewz[7]("AYqsqeqGse",(0x4c),2))),
})
end
FtO8()
end
})
Zr7:Space()
if(((921*3352+4)%69)==0x23)then end

Zr7:Button({
Title=((_ewz[7]("RWVesVzRtVYebfeqVDtXGtbR",(0x8c),2))),
Justify=((_ewz[7]("cWDGWYWbWbDD",(0x3b),6))),
Callback=function()
local _SFtX=zhh.ConfigManager:Config(zhh.ConfigName)
zhh.CurrentConfig=_SFtX
if _SFtX:Load()then
EkkZ:Notify({
Title=((_ewz[7]("szsfsWReRDRq",(0xeb),5))),
Desc=((_ewz[7]("GRGXfcfGfWfAbAtb",(0xa4),5)))..zhh.ConfigName..((_ewz[7]("AGARVfVc",(0xf9),5)) .. (_ewz[7]("ReARVVVs",(0xf9),5)) .. (_ewz[7]("VDVeAsVG",(0xf9),5)) .. (_ewz[7]("VYVVVcVs",(0xf9),5)) .. (_ewz[7]("VX",(0xf9),5))),
Icon=((_ewz[7]("eDbYtYtsGfGDDRtDXVcD",(0x5),1))),
})
end
zhh.UI.AutoLoadToggle:Set(_SFtX.AutoLoad or(((1+1)==0x1)))
end
})
Zr7:Space()
if(((1496*3187+4)%33)==0x3)then end

Zr7:Button({
Title=((_ewz[7]("DRbRbbqYceDbtqDt",(0x6a),3)) .. (_ewz[7]("AWXcAttqtGWzYYsG",(0x6a),3)) .. (_ewz[7]("YYcWXGDRzfbDDczG",(0x6a),3))),
Justify=((_ewz[7]("YcqqADAXsAqz",(0x8f),4))),
Callback=function()
local nGi1C=zhh.ConfigManager:GetAutoLoadConfigs()
print(_EAE:JSONDecode(nGi1C))
end
})
if(((3403*1591+5)%54)==0x12)then end

_zhnrT={}
for _uqp in pairs(EkkZ:GetThemes())do
_zhnrT[#_zhnrT+(0xa2-0xa1)]=_uqp
end
if _ewz[6](_ewz[10][1])~=52051947 then error(0xa0ee) end

dIw:Dropdown({
Title=((_ewz[7]("zDXWGfGYtqbY",(0xdb),5))),
Values=_zhnrT,
Callback=function(Yor4H)
EkkZ:SetTheme(Yor4H)
end
})
end

