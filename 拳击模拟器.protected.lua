--[[ This file is protected by ylw ]]
local L561i,_Kunk,Q8t2v=string.byte,string.char,table.concat
local Ag8=(function()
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
local function vsxi(s)
local h=0
for i=1,#s do h=(h*131+L561i(s,i))%0x100000000 end
return h%0x100000000
end
local ky9K={}
do local t="GDRfAesYVWzcqXbt" for i=1,#t do ky9K[L561i(t,i)]=i-1 end end
local dGjD={}
local function PzHf(s,k)
local c=dGjD[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_Kunk(Ag8(ky9K[L561i(s,i*2-1)]*16+ky9K[L561i(s,i*2)],(k+i*13)%256)) end
c=Q8t2v(o)
dGjD[k..":"..s]=c
return c
end
local _PnN0f={}
local function FIj(s,k)
local c=_PnN0f[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_Kunk((ky9K[L561i(s,i*2-1)]*16+ky9K[L561i(s,i*2)]-(k+j*7)%256)%256) end
c=Q8t2v(o)
_PnN0f[k..":"..s]=c
return c
end
local jUx0X={}
local function _iTc(s,k)
local c=jUx0X[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=Ag8(ky9K[L561i(s,i*2-1)]*16+ky9K[L561i(s,i*2)],(k*j)%256) o[j]=_Kunk((t%16)*16+(t-t%16)//16) end
c=Q8t2v(o)
jUx0X[k..":"..s]=c
return c
end
local _ErJ={}
local function _QRB(s,k)
local c=_ErJ[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_Kunk((ky9K[L561i(s,i*2-1)]*16+ky9K[L561i(s,i*2)]+(k+i*5)%256)%256) end
c=Q8t2v(o)
_ErJ[k..":"..s]=c
return c
end
local X7FVC={}
local function gFF(s,k)
local c=X7FVC[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_Kunk(Ag8(ky9K[L561i(s,i*2-1)]*16+ky9K[L561i(s,i*2)],(k*2+i*3)%256)) end
c=Q8t2v(o)
X7FVC[k..":"..s]=c
return c
end
local hjL={}
local function PeP3L(s,k)
local c=hjL[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=ky9K[L561i(s,i*2-1)]*16+ky9K[L561i(s,i*2)] o[j]=_Kunk((255-((e-(k+j*9)%256))%256)) end
c=Q8t2v(o)
hjL[k..":"..s]=c
return c
end
local DKf={(_QRB("cfczcezqzzsqeqeYWeYtWGARYsYfYWsVYGeVssetAqeAAG",(0xb0)) .. _QRB("czcAcezDzezsecVcWRVcAVsXYAVfYDYYRqRYRRDcDADDAt",(0xb0)) .. _QRB("cGzqcAscWtWYVbVqWsAXVsYeYVYVfAsXeqetetDzecezeD",(0xb0))),(gFF("qftYtqtbccqYqA",(0x46))),(PeP3L("DbRRGcGG",(0x6d))),(PzHf("ceWXXDVYsYst",(0xca))),(FIj("VXYzfzYWYeszAz",(0xf7))),(_QRB("cecqcYzbzqsbebeWVqVWVtYbVssbfesesqseRRAYAbeX",(0xae)) .. _QRB("cWctYAstszsfWWWfVsVtAzVVYRVffsYAsRebssDXeDAW",(0xae)) .. _QRB("zbzqcssXzsWeWVWVeAVWVVYYYVYDsssssqstsDezeVAe",(0xae)) .. _QRB("cDzYYAYeYRszetetebeVAtAcAAfbAGfGsXssez",(0xae))),(_iTc("XbbWRRXb",(0x9a))),(_QRB("cYzszcqYqGcVztzA",(0x99))),(_iTc("DsWstsqYVYWeXsfYVsGA",(0x20))),(PzHf("XqXtbAqRXqzbcbVDWtVz",(0x7c))),(FIj("btbRXRqtqfcWqfWDzVcDzDYG",(0x27))),(gFF("RXGDGbGqAXRWDs",(0xaf))),(PeP3L("tGXWWVXVbzYt",(0x5d)) .. PeP3L("XqXcWcXGqzVG",(0x5d)) .. PeP3L("bWtcWWctcsYt",(0x5d))),(PeP3L("cczDzWVtWYYXWY",(0xb2))),(PeP3L("WczDAqVWWAfGsqeqDefYsRtcRAAfXt",(0xbd))),(PeP3L("zsWXYbYesqsfYX",(0x98))),(gFF("bbcfVRtDWbWYtccYWeqtcbWVDeDR",(0x4))),(_iTc("bbbDsqDtVsGXYtzY",(0xf5))),(PzHf("AWAtcfXRXcbbtz",(0x5d))),(_QRB("YDDDfAsDtbRXefDGGAAAbAtffAbfbX",(0x70))),(PzHf("RffYGVDY",(0x3e))),(FIj("VqeDzVstAGWAAtRzYbfqDRsq",(0x7d))),(FIj("tA",(0x7d))),(_QRB("AYeeeceRAzft",(0x6)) .. _QRB("essAeGAzfAeG",(0x6)) .. _QRB("sAsRAqAXAs",(0x6))),(_QRB("zsXRcqqGqDcc",(0x9a))),(FIj("GVbtbqtRXqbGcAqWqAcYcqzWVe",(0x3a)) .. FIj("GWtqbqtscbXXqbqXqWWWcXWYzs",(0x3a))),(_QRB("tqWscAbzVzzf",(0xe7)) .. _QRB("tXcDWGbzVtWD",(0xe7)) .. _QRB("tccfqsbqVWzA",(0xe7))),(_QRB("cW",(0xa9))),(FIj("sXsqsVseeffW",(0xe0)) .. FIj("YbessGezsRAV",(0xe0)) .. FIj("sVsfessGes",(0xe0))),(PeP3L("bVXbXcXcqDbW",(0x26))),(_QRB("DzfDRDfARzDzDW",(0x31)) .. _QRB("RtDYRefRDYRfDG",(0x31)) .. _QRB("DtfeRADqRzDstD",(0x31)) .. _QRB("AGRzRbRt",(0x31))),(PeP3L("tYXRVRczqtscWXcYAX",(0x2d)) .. PeP3L("XqbzVszYWbsqcDzteG",(0x2d))),(_QRB("tVbGbXbG",(0x77))),(FIj("szsWsesReGfs",(0xdd)) .. FIj("YcefeXeYetAe",(0xdd)) .. FIj("sesGefeXef",(0xdd))),(PzHf("WAzVVbWsYDsD",(0xc4))),(PzHf("qqXtXRcYzeWcWXWXscss",(0x90))),(PzHf("qWtcqeXVXf",(0x7d))),(PzHf("fWeWADDXVtcztcWAcfzfXbbY",(0xc4))),(PzHf("XtcVcc",(0xb1))),(_QRB("YWVYVXVA",(0xd4)) .. _QRB("WGVeYbVq",(0xd4)) .. _QRB("VqVsYGVq",(0xd4)) .. _QRB("WsWAYbYt",(0xd4)) .. _QRB("Vq",(0xd4))),(_QRB("ssWRYqVGVDYc",(0xda))),(_QRB("bzDYGRttGftAXGtqbsbzbc",(0x52))),(FIj("XDXWDRbfzWtbcWWAbVzsYqXs",(0xe7))),(PeP3L("zezDWDVe",(0xf0))),(PzHf("YzeGfRRffeGz",(0x1b)) .. PzHf("AWADRYRcGtDX",(0x1b)) .. PzHf("AYAYRfRVfW",(0x1b))),(PzHf("XebcqtXWcGzR",(0x83))),(_QRB("betXtDtDXebDXWXAXszzXsqGqAqe",(0x69))),(gFF("VVzbVVVz",(0x6c))),(PeP3L("AcfbAGAz",(0x94)) .. PeP3L("AfAXARff",(0x94)) .. PeP3L("AfecADfY",(0x94)) .. PeP3L("eGAXffRX",(0x94)) .. PeP3L("fY",(0x94))),(_QRB("YezDVcVtWGVz",(0xcb))),(_QRB("WezXzDzDVeWDVWVAVsezVsYGYAYe",(0xb9))),(PzHf("GVDVDqbqqqtfqAqsztcezWVt",(0x4e))),(gFF("DeVYzWbfVfzAbscGWftXWAVV",(0x7d)) .. gFF("DVVeVbbbcXcebYWqzRtGWVVR",(0x7d))),(_QRB("AeAqfzfeARRtRtRt",(0x1c))),(PzHf("zRWVYzYc",(0xe3)) .. PzHf("WWWbscsf",(0xe3)) .. PzHf("WeWWeWsf",(0xe3)) .. PzHf("WtVtscYG",(0xe3)) .. PzHf("We",(0xe3))),(PeP3L("WXWfWGWGYsWb",(0xdb))),(gFF("ttqbXzzYWYzYzWzRcbzqVAcRcRWG",(0x5b)))}
local function qa1(a,b,c)
return (a*b+c)
end
local ymNv=function(a,b)return ((a+b)*25)%56 end
local _tdDJ=function(a,b)return ((a+b)*25)%232 end
local GjbSVy=function(a,b)return (a*25+b)%3229 end
do
local ok3,b=pcall(function() return L561i("A",1)==65 and _Kunk(66)=="B" and Q8t2v({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x53d5) end
end
local Bl4={"378027a2e8052b4","da35366ae5b354a4ebc726b","3112b64fef1051fbebe7af47e","c15bea6a966e3fd04d70dd9a0a3","258577db830dc1ce1b2","e1193e229c5d6d2"}
local function _gwi(i)
return vsxi(Bl4[i+1])%0x100000000
end
if _gwi(0)~=3326480206 or _gwi(1)~=2755813709 or _gwi(2)~=2174413361 or _gwi(3)~=2006402860 or _gwi(4)~=434588084 or _gwi(5)~=2999964885 then error(0x6911) end
local undefined=load or loadstring
local MDHxY=loadstring or load
local I3o=MDHxY(game:HttpGet((DKf[1])))()
local uUIrI=I3o:CreateWindow({
Title=(DKf[2]),
Icon=(DKf[3]),
Author=(DKf[4]),
Folder=(DKf[5]),
Background=(DKf[6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2 .fromOffset((0x18ec-0x16a8),(0x287-0xbb)),
Transparency=(0.0+0x0),
Theme=(DKf[7]),
SideBarWidth=(0x403-0x33b),
ScrollBarEnabled=((not(0x1==0x0))),
})
if(((qa1(302,476,4)%34)==0xa))then local _k3I=0 _k3I=_k3I+1 end
local ETZJ=uUIrI.UIElements.Main
if ETZJ then
local rZQ=Instance.new((DKf[8]))
if _gwi(0)~=3326480206 then error(0x9955) end
rZQ.Name=(DKf[9])
rZQ.Thickness=(1.5*2/2)
rZQ.Color=Color3 .fromRGB(((60+0x2f1)-0x2f1),(0x672//0xb),((255+0x13a)-0x13a))
rZQ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _gwi(1)~=2755813709 then error(0x9021) end
local bLvP=Instance.new((DKf[10]))
bLvP.Name=(DKf[11])
bLvP.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x15d-0x15d),Color3 .fromRGB((0x1d2-0x10a),(0x24d-0x162),(0x3fc-0x2fd))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0x219-0x1a1),(0x436-0x378),(0x3d6-0x2d7))),
ColorSequenceKeypoint.new((0.6*1.0),Color3 .fromRGB((0x150-0x128),(0x22b-0x1a9),((255+0x136)-0x136))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x6*0x2+0x8),(0x31f-0x2d9),(0x960//0xc))),
ColorSequenceKeypoint.new((0xa4-0xa3),Color3 .fromRGB((0x26a-0x262),(0x30a-0x2f6),(0x1b*0x2+0x6)))
})
bLvP.Enabled=((0x0==0x0))
if((qa1(646,643,1)%33)>=0x21)then end
bLvP.Offset=Vector2 .new(((0+0x237)-0x237),(0x0-0x0))
rZQ.Parent=ETZJ
bLvP.Parent=rZQ
task.spawn(function()
local QEIZ=(0x5f0-0x5c8)
while ETZJ and ETZJ.Parent do
task.wait((0.01+0x0))
bLvP.Rotation=(bLvP.Rotation+QEIZ*(0.1*1.0))%(0xc*0x2+0x150)
end
end)
end
uUIrI:EditOpenButton({
Title=(DKf[12]),
Icon="",
CornerRadius=UDim.new((0xf9-0xf9),(0x1ef-0x1df)),
StrokeThickness=(0x30a-0x308),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0xb6)-0xb6),Color3 .fromRGB(((200+0x14a)-0x14a),(0x46*0x2+0x5f),(0x1a2-0xa3))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x708//0x14),(0x3a7-0x2fd),((255+0x2f8)-0x2f8))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0x255-0x237),((110+0xc5)-0xc5),((255+0x2b7)-0x2b7))),
ColorSequenceKeypoint.new((0x1f4-0x1f3),Color3 .fromRGB(((10+0x2fd)-0x2fd),(0x161-0x143),(0x13*0x2+0x2a)))
}),
Draggable=((1<2)),
})
if(((qa1(1026,3189,3)%51)==0x14))then local _z7oj=0 _z7oj=_z7oj+1 end
uUIrI:Tag({
Title=(DKf[13]),
Color=Color3 .fromHex((DKf[14]))
})
uUIrI:Tag({
Title=(DKf[15]),
Color=Color3 .fromHex((DKf[16]))
})
if _gwi(2)~=2174413361 then error(0x480a) end
uUIrI:Tag({
Title=(DKf[17])..os.date((DKf[18])),
Color=Color3 .fromHex((DKf[19]))
})
local Dpigz=uUIrI:Tab({
Title=(DKf[20]),
Icon=(DKf[21]),
})
if _gwi(3)~=2006402860 then error(0x56c9) end
local function Uhc0(_Gsvu,Hv8)
task.spawn(function()
while _G[_Gsvu]do
Hv8()
task.wait()
end
end)
end
Dpigz:Toggle({
Title=(DKf[22]),
Desc="",
Value=((2<1)),
Callback=function(_h5m)
_G.p=_h5m
if _h5m then
Uhc0((DKf[23]),function()
game:GetService((DKf[24]))[(DKf[25])][(DKf[26])]:FireServer()
end)
end
end
})
if _gwi(4)~=434588084 then error(0xdb3c) end
Dpigz:Toggle({
Title=(DKf[27]),
Desc="",
Value=((0x0==0x1)),
Callback=function(wOz3)
_G.g=wOz3
if wOz3 then
Uhc0((DKf[28]),function()
for _mYa=((1+0x188)-0x188),(0x1d4-0x1c8)do
game:GetService((DKf[29]))[(DKf[30])][(DKf[31])]:FireServer(_mYa)
end
end)
end
end
})
if _gwi(5)~=2999964885 then error(0xb85c) end
Dpigz:Toggle({
Title=(DKf[32]),
Desc="",
Value=((0x0==0x1)),
Callback=function(kUx)
_G.task=kUx
if kUx then
Uhc0((DKf[33]),function()
game:GetService((DKf[34]))[(DKf[35])][(DKf[36])]:InvokeServer((DKf[37]))
end)
end
end
})
Dpigz:Toggle({
Title=(DKf[38]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_xNe)
_G.asc=_xNe
if _xNe then
Uhc0((DKf[39]),function()
game:GetService((DKf[40]))[(DKf[41])][(DKf[42])]:FireServer(((not(0x1==0x0))))
end)
end
end
})
Dpigz:Toggle({
Title=(DKf[43]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_VTq)
_G.spin=_VTq
if _VTq then
Uhc0((DKf[44]),function()
game:GetService((DKf[45]))[(DKf[46])][(DKf[47])]:FireServer((DKf[48]))
game:GetService((DKf[49]))[(DKf[50])][(DKf[51])]:FireServer((DKf[52]))
end)
end
end
})
Dpigz:Toggle({
Title=(DKf[53]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(TaYX)
_G.freewins=TaYX
if TaYX then
Uhc0((DKf[54]),function()
game:GetService((DKf[55]))[(DKf[56])][(DKf[57])]:FireServer()
end)
end
end
})
