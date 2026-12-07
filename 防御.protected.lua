--[[ This file is protected by ylw ]]
local Bpz,_g1Kk,BG6V=string.byte,string.char,table.concat
local EsGA6=(function()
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
local function u3Of(s)
local h=0
for i=1,#s do h=(h*131+Bpz(s,i))%0x100000000 end
return h%0x100000000
end
local _aEd8={}
do local t="qVWRzDfGeAYXctsb" for i=1,#t do _aEd8[Bpz(t,i)]=i-1 end end
local Wwd0G={}
local function Aur(s,k)
local c=Wwd0G[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_g1Kk(EsGA6(_aEd8[Bpz(s,i*2-1)]*16+_aEd8[Bpz(s,i*2)],(k+i*13)%256)) end
c=BG6V(o)
Wwd0G[k..":"..s]=c
return c
end
local Z68={}
local function oXuj(s,k)
local c=Z68[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_g1Kk((_aEd8[Bpz(s,i*2-1)]*16+_aEd8[Bpz(s,i*2)]-(k+j*7)%256)%256) end
c=BG6V(o)
Z68[k..":"..s]=c
return c
end
local G2q1={}
local function _ZihY2(s,k)
local c=G2q1[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=EsGA6(_aEd8[Bpz(s,i*2-1)]*16+_aEd8[Bpz(s,i*2)],(k*j)%256) o[j]=_g1Kk((t%16)*16+(t-t%16)//16) end
c=BG6V(o)
G2q1[k..":"..s]=c
return c
end
local nSA={}
local function LQ2DH(s,k)
local c=nSA[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_g1Kk((_aEd8[Bpz(s,i*2-1)]*16+_aEd8[Bpz(s,i*2)]+(k+i*5)%256)%256) end
c=BG6V(o)
nSA[k..":"..s]=c
return c
end
local lNe={}
local function _po8hz(s,k)
local c=lNe[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_g1Kk(EsGA6(_aEd8[Bpz(s,i*2-1)]*16+_aEd8[Bpz(s,i*2)],(k*2+i*3)%256)) end
c=BG6V(o)
lNe[k..":"..s]=c
return c
end
local zCU={}
local function W6Ae4(s,k)
local c=zCU[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_aEd8[Bpz(s,i*2-1)]*16+_aEd8[Bpz(s,i*2)] o[j]=_g1Kk((255-((e-(k+j*9)%256))%256)) end
c=BG6V(o)
zCU[k..":"..s]=c
return c
end
local gmv={(_ZihY2("RcVzbDAfYXReDqXWcGeAstXsXRsDYAqXWsAqYzXfWYRcAVcfVfeebcsYYGRVbeqXqscVzD",(0xc3)) .. _ZihY2("YVYzWGGbRceVzWzGRcsttsARVzqtqXRbYqYDXfAbAteVGWzffcqAsYzfeVtcGXebVVAD",(0xc3))),(W6Ae4("XzXGsGAeeceGAG",(0xdb))),(W6Ae4("zqzzWtWW",(0x8f))),(Aur("bYtcAWcfYqYs",(0x8b))),(W6Ae4("qXqsRssbsRtsss",(0x32))),(Aur("eWeRGqfVftVVVGfYRDRfVeVVbRbVescstDYYbXXeeXeWfzfWVRVsqtffRc",(0xdd)) .. Aur("eRAffXRsfczYzbfYWqRYqYqYYAbXcDcctsXzbXecebAWffRYzXzWDtWsRR",(0xdd)) .. Aur("XDARfXffGqzGDGWzRfqqDtzsXbYDAqAeeRbbsqtzttcARVRXDWzVDX",(0xdd))),(LQ2DH("cssfbWsf",(0x71))),(_po8hz("WecAtqbWbXsRszbG",(0x3d))),(oXuj("eceXeeezGbDGfWfXDXWY",(0xe1))),(_po8hz("RfWbWsVsqsVfVcVtVDqY",(0x30))),(oXuj("tWcDXDXWYfAcYfGzeXAzezDR",(0xa))),(W6Ae4("VtWqDqqVbDbqqq",(0x44))),(_ZihY2("zqqeVWccefqA",(0x67)) .. _ZihY2("qVsAcWzbezRA",(0x67)) .. _ZihY2("bqsXsWXszDqA",(0x67))),(oXuj("RtzGWbRAWVWXqV",(0xd7))),(LQ2DH("VAcRteqftYXe",(0xcb))),(LQ2DH("tGbDbqsXsfcXcf",(0x47))),(_ZihY2("efbDfReRDWbDqAWcccGssfXReGGq",(0x2e))),(LQ2DH("AAceAGeYcteeGXXD",(0x87))),(LQ2DH("qfVfVqVGVzqbqG",(0x18))),(LQ2DH("cbsftfsAtqtetz",(0x7c))),(W6Ae4("RDWsVbqAqzqeVVstttbG",(0x41))),(W6Ae4("YYAWAcAVeWGffAfXGD",(0xbf)) .. W6Ae4("YVAfARGAGRfDGtfR",(0xbf))),(oXuj("RfRbWbbsVYVYVGVWqssW",(0x8b))),(oXuj("zWzWRWRYWYbt",(0xb3))),(_ZihY2("DzsWYsRbAezGRRcqctze",(0x4d))),(_po8hz("tAXDYc",(0xdd))),(_po8hz("eWAVsfAAADbfbD",(0x4f))),(W6Ae4("RXRWRsWWWGWVWe",(0x43))),(LQ2DH("AteGeYeYGAeVez",(0xd0))),(LQ2DH("WGRRWe",(0x38))),(_ZihY2("VstWsqcYRReRcYecWWXYbtcD",(0xcb))),(_po8hz("qeWfRfReWtWb",(0x25))),(oXuj("XDXDYqYfAYecGqRfDVzc",(0x1))),(Aur("fzfbVYVzRcqsVYVcbtbX",(0x13))),(W6Ae4("fsfWDzzcztDtezRRVsVtVbVWbYVW",(0x5d))),(oXuj("cccecR",(0x67))),(_ZihY2("YRsqeqzbXbtbeAcYYYcADX",(0x4f))),(oXuj("YWebAsAAYV",(0x46))),(_po8hz("DeGAGcGqDzzAqGGYzzzRzGDADD",(0x9))),(oXuj("qcqcqqbRbqce",(0x7d))),(_ZihY2("fGfYAsYRYfXYDbYq",(0x84)) .. _ZihY2("cfcXfstRsfqYRtef",(0x84))),(_po8hz("bzeXeeeG",(0xdb))),(oXuj("RbRsRtqRzzzARYWeWDWtqD",(0xab))),(Aur("fVWVRWWYqzqY",(0x2a))),(W6Ae4("qRbRbesWtstcseVWXDXtXfAsAeetXq",(0xeb))),(W6Ae4("XcXtAYAGeW",(0xc7))),(LQ2DH("AVYtYfAeADeYAWRXfADsDR",(0xbd))),(LQ2DH("RXWsWcqzqfqW",(0x15))),(Aur("fDzVWtWWWXVtqDYWtctVss",(0x1a))),(LQ2DH("AXGbGV",(0xb0))),(LQ2DH("GcARADeRGYezWXDefYfWfRDG",(0xd2))),(oXuj("Vqqfbeqbbs",(0xb6))),(_ZihY2("ADWsqecWss",(0x2a)) .. _ZihY2("DztsseqWDt",(0x2a)) .. _ZihY2("zzzszXDfft",(0x2a)) .. _ZihY2("DAqWWt",(0x2a))),(LQ2DH("RAVXVW",(0xf))),(W6Ae4("XRYRYqAzYWcXGYfDfzffDAzVDA",(0xa4))),(Aur("WAzDRbXY",(0x57))),(LQ2DH("XbcYtVctXtXGfsAXYtYDYfAY",(0x8f))),(_po8hz("XWYRXs",(0x78))),(_po8hz("RXVRVeqYqfYWtfsfsWbsbzsf",(0x38))),(_ZihY2("tbXGVseGtbzfec",(0xa8))),(LQ2DH("YecqXGXD",(0x9b))),(_po8hz("sbtXYqYA",(0x5c))),(oXuj("qGbzbVtA",(0x7e))),(oXuj("GzfVDszf",(0xeb))),(_ZihY2("Xftsfftt",(0x98))),(Aur("ttbfcfctYzXcAReVAWfYfRGDzsDsRG",(0x80))),(Aur("cWbscRtAtWYWXbetef",(0x7d))),(oXuj("bYsGtbtYtfcXcRXsAfXAYDXWARAGGz",(0x1d))),(Aur("eeezeqeX",(0xcb))),(_ZihY2("WAeDqsAXczqVRYffDVVb",(0xb))),(oXuj("ezGGfGfeDcDqzGDRzcVW",(0xca))),(_ZihY2("XYcGfqXb",(0x9b))),(_ZihY2("YfssqqYAGbfGVtVzqYAWWeWq",(0x7)) .. _ZihY2("DsfDRcVXGWGAWqGbVfftbD",(0x7))),(oXuj("AGezeVfA",(0xe))),(oXuj("WeVDVWbY",(0x9f))),(LQ2DH("VXWGVsWD",(0x34))),(_ZihY2("DWRDAzWz",(0x61))),(W6Ae4("WGVAqYqWqfbVsqqz",(0x44))),(Aur("bbYRAXtAtDtczDDzDbfzWGWRDfzYfz",(0xa))),(_po8hz("WbztfGRGztDWRVGWfVqDDezf",(0x62))),(Aur("csceYeYGAWefAYfVfG",(0xa0))),(LQ2DH("zRDVDGzs",(0xa)) .. LQ2DH("DYzbzeDf",(0xa)) .. LQ2DH("DfDqRYDf",(0xa)) .. LQ2DH("fqDszezA",(0xa)) .. LQ2DH("Df",(0xa))),(oXuj("ftfDDVDsRbzRWq",(0xc9))),(W6Ae4("bzstsfcscWcVXVYXXY",(0x9))),(Aur("ADXVeceVebftDqDzzYDWRt",(0xba))),(Aur("DWDXze",(0x14))),(_ZihY2("XcXbfeccWRDGXqRRWWzGVDGV",(0x1f))),(oXuj("zRRfWXRs",(0xf0))),(W6Ae4("tetfcsXYtR",(0x18))),(W6Ae4("YRADefGseWftDceq",(0xc0))),(Aur("ftVcqVDzRbDsRbGYzAsDAzXWcResbX",(0x7e))),(Aur("GqWqRRRX",(0x2b))),(_ZihY2("fYRGzqeb",(0xb))),(LQ2DH("fAVRVDDDWebzzeqqteRAqRtz",(0x7b))),(oXuj("GtGcAsDGfDeADRzbGVVDWXDc",(0x70))),(Aur("XqtetYAGRR",(0x4b)) .. Aur("sVeRbsbsfX",(0x4b)) .. Aur("sRceAzseRY",(0x4b)) .. Aur("XVbWcf",(0x4b))),(_ZihY2("ezYzsczbtqADDfDXVYGtqRYR",(0xdd))),(oXuj("VYVqqtsA",(0x9a))),(W6Ae4("YtGYzqAtGVWDeVDfqXzsRcbq",(0xcd))),(_po8hz("YVcXsDXDcXtc",(0xa3))),(_po8hz("zcVDVcDzqsWADsqzfG",(0xd3))),(_po8hz("AXVeRtfVWtRfcAttcR",(0x3d))),(LQ2DH("GRGGGAqRYfAsbzceeA",(0xce))),(_po8hz("DWzAzt",(0xa))),(oXuj("WGWRqs",(0xc2))),(_po8hz("eWARee",(0xf2))),(LQ2DH("sebVsA",(0x58)))}
local function DC4(Qa,hX0,...)
local sgy={}
local GwT=0
local QYw={...}
local eL=1
while eL<=#Qa do
local uwK=Qa[eL]
if uwK==19 then eL=eL+1 GwT=GwT+1 sgy[GwT]=hX0[Qa[eL]]
elseif uwK==15 then eL=eL+1 GwT=GwT+1 sgy[GwT]=QYw[Qa[eL]]
elseif uwK==3 then GwT=GwT-1 sgy[GwT]=sgy[GwT]+sgy[GwT+1]
elseif uwK==2 then GwT=GwT-1 sgy[GwT]=sgy[GwT]-sgy[GwT+1]
elseif uwK==16 then GwT=GwT-1 sgy[GwT]=sgy[GwT]*sgy[GwT+1]
elseif uwK==9 then GwT=GwT-1 sgy[GwT]=sgy[GwT]/sgy[GwT+1]
elseif uwK==18 then GwT=GwT-1 sgy[GwT]=sgy[GwT]%sgy[GwT+1]
elseif uwK==8 then GwT=GwT-1 sgy[GwT]=sgy[GwT]//sgy[GwT+1]
elseif uwK==17 then GwT=GwT-1 sgy[GwT]=sgy[GwT]^sgy[GwT+1]
elseif uwK==13 then GwT=GwT-1 sgy[GwT]=sgy[GwT]..sgy[GwT+1]
elseif uwK==7 then GwT=GwT-1 sgy[GwT]=sgy[GwT]==sgy[GwT+1]
elseif uwK==14 then GwT=GwT-1 sgy[GwT]=sgy[GwT]~=sgy[GwT+1]
elseif uwK==4 then GwT=GwT-1 sgy[GwT]=sgy[GwT]<sgy[GwT+1]
elseif uwK==6 then GwT=GwT-1 sgy[GwT]=sgy[GwT]<=sgy[GwT+1]
elseif uwK==5 then GwT=GwT-1 sgy[GwT]=sgy[GwT]>sgy[GwT+1]
elseif uwK==12 then GwT=GwT-1 sgy[GwT]=sgy[GwT]>=sgy[GwT+1]
elseif uwK==1 then sgy[GwT]=-sgy[GwT]
elseif uwK==10 then sgy[GwT]=not sgy[GwT]
elseif uwK==11 then sgy[GwT]=#sgy[GwT]
end
eL=eL+1
end
return sgy[GwT]
end
local function o2z(a,b,c)
return (a*b+c)
end
local _hICd=function(a,b)return ((a+b)*56)%2836 end
local _kk2AW=function(a,b)return ((a+b)*25)%4091 end
local _LyNN=function(a,b)return ((a+b)*69)%114 end
do
local ok3,b=pcall(function() return Bpz("A",1)==65 and _g1Kk(66)=="B" and BG6V({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x88d7) end
end
local Dgh6={"f812abc08a6804d","a2fb2a7a627ca9","a76247bf5bc183086c17c6209","697e85bdeb5e9fd20ca89203da","d265871c0a448478"}
local function _WCZ(i)
return u3Of(Dgh6[i+1])%0x100000000
end
if _WCZ(0)~=2003219840 or _WCZ(1)~=1733512158 or _WCZ(2)~=1573794158 or _WCZ(3)~=2547006475 or _WCZ(4)~=2487304820 then error(0x6324) end
local undefined=load or loadstring
local bhxc=loadstring or load
local KTFm=bhxc(game:HttpGet((gmv[1])))()
if _WCZ(0)~=2003219840 then error(0x966a) end
local _zZi=KTFm:CreateWindow({
Title=(gmv[2]),
Icon=(gmv[3]),
Author=(gmv[4]),
Folder=(gmv[5]),
Background=(gmv[6]),
Transparent=((not(0x1==0x0))),
Size=UDim2 .fromOffset(((580+0x27c)-0x27c),(0x47e0//0x28)),
Transparency=(0.0*2/2),
Theme=(gmv[7]),
SideBarWidth=(0x1d0-0x108),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if _WCZ(1)~=1733512158 then error(0x7097) end
local SaMG=_zZi.UIElements.Main
if(((o2z(3758,1914,1)%42)==0x14))then local LAIs=0 LAIs=LAIs+1 end
if SaMG then
local tKS1l=Instance.new((gmv[8]))
tKS1l.Name=(gmv[9])
if(((o2z(2934,1149,6)%63)==0xc))then local wpE=0 wpE=wpE+1 end
tKS1l.Thickness=(1.5+0x0)
if(((o2z(973,867,3)%83)==0x40))then end
tKS1l.Color=Color3 .fromRGB(((60+0x315)-0x315),(0xc6-0x30),(0x65*0x2+0x35))
tKS1l.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _WCZ(2)~=1573794158 then error(0xd83e) end
local y8w=Instance.new((gmv[10]))
y8w.Name=(gmv[11])
y8w.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1b-0x1b),Color3 .fromRGB(((200+0x28c)-0x28c),((235+0x2bd)-0x2bd),((255+0xce)-0xce))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0x708-0x690),(0x2c0-0x202),(0xdf2//0xe))),
ColorSequenceKeypoint.new((0.6*1.0),Color3 .fromRGB(((40+0x303)-0x303),(0xa28//0x14),((255+0x14a)-0x14a))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x2*0x2+0x10),(0x604-0x5be),(0x1ce8//0x25))),
ColorSequenceKeypoint.new((0x2e8-0x2e7),Color3 .fromRGB((0xb8-0xb0),(0x1f5-0x1e1),(0x3c0-0x384)))
})
if(((o2z(2287,1332,5)%72)==0x33))then end
y8w.Enabled=(((0x1+0x0)==0x1))
if(((o2z(743,4085,1)%46)==0x28))then local Fjk=0 Fjk=Fjk+1 end
y8w.Offset=Vector2 .new((0x209-0x209),(0xab-0xab))
if(((o2z(315,1702,4)%29)==0x19))then end
tKS1l.Parent=SaMG
y8w.Parent=tKS1l
if _WCZ(3)~=2547006475 then error(0x874b) end
task.spawn(function()
local QAs=(0x8*0x2+0x18)
while SaMG and SaMG.Parent do
task.wait((0.01+0x0))
y8w.Rotation=(y8w.Rotation+QAs*(0.1*2/2))%(0x214-0xac)
end
end)
end
_zZi:EditOpenButton({
Title=(gmv[12]),
Icon="",
CornerRadius=UDim.new(((0+0xf9)-0xf9),((16+0x51)-0x51)),
StrokeThickness=(0x4//0x2),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB(((200+0xa7)-0xa7),(0x449-0x35e),(0x11a-0x1b))),
ColorSequenceKeypoint.new((0.45*2/2),Color3 .fromRGB(((90+0x29b)-0x29b),((170+0x128)-0x128),(0xdf2-0xcf3))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0x10e-0xf0),(0x386-0x318),(0x11ee-0x10ef))),
ColorSequenceKeypoint.new((0xe6-0xe5),Color3 .fromRGB((0x17f-0x175),(0x5*0x2+0x14),(0xaa0//0x22)))
}),
Draggable=(((2-1)==0x1)),
})
_zZi:Tag({
Title=(gmv[13]),
Color=Color3 .fromHex((gmv[14]))
})
if(((o2z(1349,2510,3)%70)==0x10))then local _RKjk=0 _RKjk=_RKjk+1 end
_zZi:Tag({
Title=(gmv[15]),
Color=Color3 .fromHex((gmv[16]))
})
if _WCZ(4)~=2487304820 then error(0xce3e) end
_zZi:Tag({
Title=(gmv[17])..os.date((gmv[18])),
Color=Color3 .fromHex((gmv[19]))
})
local EkFp,oDytY,_FiYC,V3M2D,_y3M7,_NvJw,okh
do
local rOMvs,thXZ,J4j7
local WBb=30984
while WBb~=25665 do
if WBb==30984 then
EkFp=game:GetService((gmv[20]))
WBb=19548
elseif WBb==19548 then
oDytY=game:GetService((gmv[21]))
WBb=9614
elseif WBb==9614 then
_FiYC=game:GetService((gmv[22]))
WBb=26353
elseif WBb==26353 then
V3M2D=EkFp.LocalPlayer
WBb=27112
elseif WBb==27112 then
rOMvs=((not(0x1==0x0)))
WBb=9019
elseif WBb==9019 then
thXZ=((3+0x142)-0x142)
WBb=28576
elseif WBb==28576 then
J4j7=(gmv[23])
WBb=32319
elseif WBb==32319 then
_y3M7=(((1+1)==0x1))
WBb=29393
elseif WBb==29393 then
_NvJw=(0x1482-0x13ec)
WBb=15974
elseif WBb==15974 then
okh=Drawing.new((gmv[24]))
WBb=29111
elseif WBb==29111 then
okh.Transparency=(0xf4-0xf3)
WBb=16512
elseif WBb==16512 then
okh.Thickness=((1+0x13a)-0x13a)
WBb=22557
elseif WBb==22557 then
okh.Color=Color3 .fromRGB((0x2de-0x1df),(0x7f*0x2+0x1),(0x342-0x243))
WBb=23475
elseif WBb==23475 then
okh.Filled=(((0x1-0x1)==0x2))
WBb=32345
elseif WBb==32345 then
okh.Visible=((2<1))
WBb=25665
else
WBb=25665
end
end
end
local KwsE={
[(gmv[25])]={type=(gmv[26]),color1=Color3 .fromHex((gmv[27])),color2=Color3 .fromHex((gmv[28]))}
}
local _qdEfs={}
for _pPB,oSE in pairs(KwsE)do
table.insert(_qdEfs,_pPB)
end
if _WCZ(0)~=2003219840 then error(0xded4) end
table.sort(_qdEfs)
if((o2z(359,1357,6)%21)>=0x15)then end
local function WhUx4(SOzwl,MeFk)
local _JyIqu=KwsE[SOzwl]
if _JyIqu.type==(gmv[29])then
local KIkH=DC4({15,1,19,1,16,19,2,18},{(0.5+0x0),(0x3e-0x3d)},MeFk)
if _WCZ(1)~=1733512158 then error(0xe135) end
return Color3 .fromHSV(KIkH,(0x1c6-0x1c5),(0x1e-0x1d))
elseif _JyIqu.type==(gmv[30])then
local BEkI=(math.sin(MeFk*(0x38//0x1c))+(0x22f-0x22e))/(0x25f-0x25d)
return _JyIqu.color1:Lerp(_JyIqu.color2,BEkI)
end
return Color3 .new((0xf-0xe),(0x21e-0x21d),(0x1a-0x19))
end
local _vtQPJ=(gmv[31])
local OjbJ=_FiYC:WaitForChild((gmv[32])):WaitForChild(_vtQPJ,(0x2*0x2+0x6))
if((o2z(3143,2869,6)%54)>=0x36)then end
local _v3d={
{Name=(gmv[33]),WeaponName=(gmv[34]),Normal=Vector3 .new((0.9340000152587891*2/2),-(0.289000004529953*1.0),-(0.20800000429153442+0x0)),hS=(2.4494898319244385+0x0),Arg3=(0x11-0x10),Arg4=(((1+1)==0x1))},
{Name=(gmv[35]),WeaponName=(gmv[36]),Normal=Vector3 .new((0.871999979019165*2/2),(0.47099998593330383+0x0),-(0.1379999965429306*1.0)),hS=(2.4494898319244385*1.0),Arg3=(0x1ea-0x1e9),Arg4=((2<1))},
{Name=(gmv[37]),WeaponName=(gmv[38]),Normal=Vector3 .new((0.8489999771118164*1.0),(0.19699999690055847*1.0),(0.49000000953674316*2/2)),hS=(2.4494898319244385+0x0),Arg3=(0x13-0x12),Arg4=(((0x1-0x1)==0x2))},
{Name=(gmv[39]),WeaponName=(gmv[40]),Normal=Vector3 .new((0.8669999837875366+0x0),-(0.029999999329447746*2/2),(0.49799999594688416+0x0)),hS=(0x1c2-0x1bf),Arg3=(0x1b4-0x1b3),Arg4=((2<1))},
{Name=(gmv[41]),WeaponName=(gmv[42]),Normal=Vector3 .new(-(0.847000002861023+0x0),(0.10000000149011612+0x0),-(0.5220000147819519*1.0)),hS=(0x5a-0x57),Arg3=(0x356-0x355),Arg4=(((2-1)==0x1))},
{Name=(gmv[43]),WeaponName=(gmv[44]),Normal=Vector3 .new(-(0.6850000023841858+0x0),-(0.13199999928474426+0x0),(0.7170000076293945*1.0)),hS=(0xf8-0xf5),Arg3=(0x2da-0x2d9),Arg4=(((0x1-0x1)==0x2))},
{Name=(gmv[45]),WeaponName=(gmv[46]),Normal=Vector3 .new((0.8970000147819519*2/2),(0.05400000140070915*1.0),-(0.4399999976158142*1.0)),hS=(2.4494898319244385+0x0),Arg3=(0x336-0x335),Arg4=((0x0==0x1))},
{Name=(gmv[47]),WeaponName=(gmv[48]),Normal=Vector3 .new((0.4230000078678131*2/2),-(0.6269999742507935+0x0),-(0.6539999842643738*1.0)),hS=(2.4494898319244385*1.0),Arg3=(((0x1-0x1)==0x2)),Arg4=(((2-1)==0x1))},
{Name=(gmv[49]),WeaponName=(gmv[50]),Normal=Vector3 .new((0.10499999672174454+0x0),-(0.11400000005960464*2/2),-(0.9879999756813049+0x0)),hS=(0x4e//0x1a),Arg3=(0x2b0-0x2af),Arg4=((2<1))},
{Name=(gmv[51]),WeaponName=(gmv[52]),Normal=Vector3 .new((0.8040000200271606*1.0),(0.5120000243186951+0x0),(0.30300000309944153*1.0)),hS=(0x5d//0x1f),Arg3=(0x102-0x101),Arg4=((not(0x0==0x0)))},
{Name=(gmv[53]),WeaponName=(gmv[54]),Normal=Vector3 .new(-(0.9660000205039978+0x0),-(0.2529999911785126+0x0),(0.061000000685453415*2/2)),hS=(2.4494898319244385*1.0),Arg3=(0x161-0x160),Arg4=(((0x1+0x0)==0x1))},
{Name=(gmv[55]),WeaponName=(gmv[56]),Normal=Vector3 .new((0.3529999852180481*2/2),-(0.1459999978542328*1.0),(0.9240000247955322*2/2)),hS=(0x5d//0x1f),Arg3=((1+0x215)-0x215),Arg4=((not(0x0==0x0)))},
{Name=(gmv[57]),WeaponName=(gmv[58]),Normal=Vector3 .new(-(0.5199999809265137*2/2),(0.007000000216066837+0x0),-(0.8539999723434448*1.0)),hS=(0x4b-0x48),Arg3=((1+0x163)-0x163),Arg4=(((0x1-0x1)==0x2)),Noscope=((not(0x1==0x0)))},
{Name=(gmv[59]),WeaponName=(gmv[60]),Normal=Vector3 .new(-(0.32100000977516174*1.0),-(0.009999999776482582+0x0),(0.9470000267028809*1.0)),hS=(0x4e-0x4b),Arg3=(0x41-0x40),Arg4=((not(0x0==0x0)))}
}
local _PLbs={}
for _rgAyf,r9o in ipairs(_v3d)do
table.insert(_PLbs,r9o.Name)
end
local _dBNh,_JAx,UCH,_o9QCO,_y6tgj
do
local VGJZ,OYGvE
local _ka2B3=11470
while _ka2B3~=17749 do
if _ka2B3==11470 then
VGJZ=_v3d[(0x32c-0x32b)]
_ka2B3=22831
elseif _ka2B3==22831 then
_dBNh=(gmv[61])
_ka2B3=11963
elseif _ka2B3==11963 then
OYGvE=((not(0x0==0x0)))
_ka2B3=16783
elseif _ka2B3==16783 then
_JAx=(((0x1-0x1)==0x2))
_ka2B3=30254
elseif _ka2B3==30254 then
UCH=((0x0==0x0))
_ka2B3=30328
elseif _ka2B3==30328 then
_o9QCO=(0.2*2/2)
_ka2B3=31461
elseif _ka2B3==31461 then
_y6tgj=((0x0==0x1))
_ka2B3=17749
else
_ka2B3=17749
end
end
end
if _WCZ(2)~=1573794158 then error(0x3eb0) end
local function yaMv(_Bhk)
if not _JAx then return(((0x1-0x1)==0x2))end
if _Bhk==V3M2D then return((not(0x1==0x0)))end
if _WCZ(3)~=2547006475 then error(0x8969) end
local _lIDB5=((not(0x0==0x0)))
if(((o2z(2591,1562,4)%89)==0x51))then local GHH=0 GHH=GHH+1 end
pcall(function()if V3M2D.Team and _Bhk.Team and V3M2D.Team==_Bhk.Team then _lIDB5=(((2-1)==0x1))end end)
if(((o2z(1126,1752,2)%20)==0x7))then local Ncc=0 Ncc=Ncc+1 end
if not _lIDB5 then
pcall(function()if V3M2D:GetAttribute((gmv[62]))and _Bhk:GetAttribute((gmv[63]))and V3M2D:GetAttribute((gmv[64]))==_Bhk:GetAttribute((gmv[65]))then _lIDB5=(((0x1+0x0)==0x1))end end)
end
if _WCZ(4)~=2487304820 then error(0xa2c2) end
return _lIDB5
end
if _WCZ(0)~=2003219840 then error(0xa068) end
local function zNuhh(fwM)
_y6tgj=DC4({15,1,19,1,14},{nil},fwM)and fwM or _y6tgj
if _WCZ(1)~=1733512158 then error(0x11db) end
for _zGjk,_SlT0 in ipairs(EkFp:GetPlayers())do
if _SlT0==V3M2D or not _SlT0 .Character then continue end
local wIA=_SlT0 .Character:FindFirstChild((gmv[66]))
if _y6tgj and not yaMv(_SlT0)then
if not wIA then
wIA=Instance.new((gmv[67]))
if(((o2z(3395,4024,2)%66)==0x3c))then local _HRw=0 _HRw=_HRw+1 end
wIA.Name=(gmv[68])
if _WCZ(2)~=1573794158 then error(0x62e7) end
wIA.FillColor=Color3 .fromRGB((0x62*0x2+0x3b),(0x3a*0x2+0x8b),(0x168-0x69))
wIA.OutlineColor=Color3 .fromRGB((0x151-0x52),(0x1ae5-0x19e6),(0x27e-0x17f))
wIA.FillTransparency=(0.5*1.0)
wIA.Parent=_SlT0 .Character
end
if((o2z(1137,3559,4)%56)>=0x38)then end
wIA.Enabled=((1<2))
else
if((o2z(1854,3621,1)%42)>=0x2a)then end
if wIA then wIA.Enabled=((not(0x0==0x0)))end
end
end
end
if _WCZ(3)~=2547006475 then error(0x696e) end
local function ls2h(_occ9,BTS)
if not UCH then return end
if _WCZ(4)~=2487304820 then error(0xac8a) end
local iVel=Instance.new((gmv[69]))
if(((o2z(897,1167,1)%22)==0xf))then end
iVel.Parent=workspace
iVel.Anchored=((1<2))
iVel.CanCollide=((2<1))
iVel.Transparency=(0xa6-0xa5)
if(((o2z(501,2763,3)%78)==0x9))then end
iVel.Size=Vector3 .new((0.1*2/2),(0.1*1.0),(0.1+0x0))
iVel.Position=_occ9
if(((o2z(2424,2086,2)%29)==0x12))then local gJr=0 gJr=gJr+1 end
local _ejueb=Instance.new((gmv[70]),iVel)
local AUL=Instance.new((gmv[71]),iVel)
AUL.WorldPosition=BTS
local ENb=Instance.new((gmv[72]),iVel)
if(((o2z(718,67,6)%95)==0x14))then end
ENb.Attachment0=_ejueb
ENb.Attachment1=AUL
if _WCZ(0)~=2003219840 then error(0x8dbb) end
ENb.Texture=(gmv[73])
if _WCZ(1)~=1733512158 then error(0xc2d1) end
ENb.Width0=(0.08*2/2)
if(((o2z(481,3830,4)%87)==0x11))then end
ENb.Width1=(0.08*2/2)
if _WCZ(2)~=1573794158 then error(0xd524) end
ENb.LightEmission=(0x18c-0x18b)
if(((o2z(2558,3801,6)%14)==0x2))then local _AzBm=0 _AzBm=_AzBm+1 end
ENb.FaceCamera=((not(0x1==0x0)))
if(((o2z(381,1203,2)%28)==0x1b))then local RgiZ=0 RgiZ=RgiZ+1 end
ENb.Color=ColorSequence.new(Color3 .fromRGB((0x5c*0x2+0x47),(0x1c1-0xc2),(0x2c0-0x1c1)))
ENb.Transparency=NumberSequence.new((0.3*2/2))
task.delay(_o9QCO,function()
iVel:Destroy()
end)
end
if((o2z(134,2577,5)%36)>=0x24)then end
local function PCp(cGa)
if _WCZ(3)~=2547006475 then error(0xb519) end
local awqm=workspace.CurrentCamera
if((o2z(3543,2685,1)%38)>=0x26)then end
local KvO6a=awqm.CFrame.Position
local TQVq=cGa.Position-KvO6a
local _wFQPV=RaycastParams.new()
_wFQPV.FilterDescendantsInstances={V3M2D.Character,workspace.CurrentCamera}
_wFQPV.FilterType=Enum.RaycastFilterType.Exclude
local _J7h=workspace:Raycast(KvO6a,TQVq,_wFQPV)
if((o2z(2324,516,4)%58)>=0x3a)then end
if _J7h then
return _J7h.Instance:IsDescendantOf(cGa.Parent)
end
if(((o2z(479,1092,2)%72)==0x30))then end
return((1<2))
end
if((o2z(1482,523,1)%15)>=0xf)then end
local iw2=(((0x1-0x1)==0x2))
if((o2z(1769,546,2)%96)>=0x60)then end
local function xeX0j()
local lPG=nil
local LJeme=math.huge
if _WCZ(4)~=2487304820 then error(0x5ee7) end
local VRu=V3M2D.Character
if not VRu or not VRu.PrimaryPart then return nil end
local XSW=workspace.CurrentCamera
if _WCZ(0)~=2003219840 then error(0x1486) end
for _XCY,_DkX in ipairs(EkFp:GetPlayers())do
if _DkX~=V3M2D and _DkX.Character then
local _z6Y=(((0x1-0x1)==0x2))
if _JAx then
local vrO5d=((0x0==0x1))
pcall(function()if V3M2D.Team and _DkX.Team and V3M2D.Team==_DkX.Team then vrO5d=(((0x1+0x0)==0x1))end end)
if _WCZ(1)~=1733512158 then error(0x9899) end
if not vrO5d then
pcall(function()if V3M2D:GetAttribute((gmv[74]))and _DkX:GetAttribute((gmv[75]))and V3M2D:GetAttribute((gmv[76]))==_DkX:GetAttribute((gmv[77]))then vrO5d=(((0x1+0x0)==0x1))end end)
end
if _WCZ(2)~=1573794158 then error(0x7975) end
if vrO5d then _z6Y=(((0x1+0x0)==0x1))end
end
if _z6Y then continue end
if(((o2z(2474,2704,6)%90)==0x0))then end
local _R0kl=_DkX.Character:FindFirstChildOfClass((gmv[78]))
if(((o2z(1783,2737,5)%77)==0x6))then end
local veii=_DkX.Character:FindFirstChild(_dBNh)
if _R0kl and _R0kl.Health>((0+0xb7)-0xb7)and veii then
if iw2 and not PCp(veii)then continue end
local qHIoq,vAip=XSW:WorldToViewportPoint(veii.Position)
local aKP=(Vector2 .new(qHIoq.X,qHIoq.Y)-Vector2 .new(XSW.ViewportSize.X/(0x382-0x380),XSW.ViewportSize.Y/(0x27b-0x279))).Magnitude
if _WCZ(3)~=2547006475 then error(0x15c8) end
if vAip and(not _y3M7 or aKP<=_NvJw)then
local QfuOJ=(veii.Position-VRu.PrimaryPart.Position).Magnitude
if _WCZ(4)~=2487304820 then error(0x19b5) end
if QfuOJ<LJeme then
LJeme=QfuOJ
if _WCZ(0)~=2003219840 then error(0x270f) end
lPG={Char=_DkX.Character,Part=veii}
end
end
end
end
end
if(((o2z(515,1104,5)%30)==0x14))then end
return lPG
end
if(((o2z(113,3429,5)%18)==0x6))then end
local function Cup5()
end
local _Vhc=((not(0x0==0x0)))
if _WCZ(1)~=1733512158 then error(0xe268) end
local _OGT0=(0.1+0x0)
oDytY.RenderStepped:Connect(function()
if _Vhc then
local y2fX=xeX0j()
if y2fX and y2fX.Part then
local hv9h=workspace.CurrentCamera
local qtkP=y2fX.Part.Position
local jJk=CFrame.lookAt(hv9h.CFrame.Position,qtkP)
hv9h.CFrame=hv9h.CFrame:Lerp(jJk,_OGT0)
end
end
end)
local fUEAb={
Main=_zZi:Section({Title=(gmv[79]),Opened=(((2-1)==0x1))})
}
if _WCZ(2)~=1573794158 then error(0x2c97) end
local _iXmQ9={
Aimbot=fUEAb.Main:Tab({Title=(gmv[80]),Icon=(gmv[81])})
}
local HpJU,AJ1,y7dTh
do
local c8hl9
local yMs2=32157
while yMs2~=31332 do
if yMs2==32157 then
HpJU=game:GetService((gmv[82]))
yMs2=18344
elseif yMs2==18344 then
c8hl9=game:GetService((gmv[83]))
yMs2=21155
elseif yMs2==21155 then
AJ1=c8hl9 .LocalPlayer
yMs2=10943
elseif yMs2==10943 then
y7dTh=game:GetService((gmv[84]))
yMs2=31332
else
yMs2=31332
end
end
end
local BpEI
for ywbC,_wye in pairs(HpJU.Events:GetChildren())do
if _wye:IsA((gmv[85]))and _wye.Name:sub(((1+0x29e)-0x29e),(0x30//0x10))==(gmv[86])then
BpEI=_wye
if((o2z(3930,3966,6)%11)>=0xb)then end
break
end
end
if((o2z(3784,3651,5)%70)>=0x46)then end
if not BpEI then warn((gmv[87]))return end
if _WCZ(3)~=2547006475 then error(0x4699) end
local jtA=HpJU.Weapons[(gmv[88])]
if _WCZ(4)~=2487304820 then error(0x38ca) end
local function p3Br(d30,eyB5M)
local nbtW=eyB5M.Position-d30
local k0I5=nbtW.Magnitude
local rsIZU=RaycastParams.new()
rsIZU.FilterType=Enum.RaycastFilterType.Exclude
if _WCZ(0)~=2003219840 then error(0x82e3) end
rsIZU.FilterDescendantsInstances={AJ1 .Character}
if _WCZ(1)~=1733512158 then error(0x3fff) end
local VtJ,_MTL=d30,k0I5
if(((o2z(3428,3082,4)%74)==0xc))then end
while _MTL>(0x0-0x0)do
local _hPU=y7dTh:Raycast(VtJ,nbtW.Unit*_MTL,rsIZU)
if not _hPU then return(((0x1+0x0)==0x1))end
if(((o2z(1044,1833,1)%80)==0xe))then end
local zU9H=_hPU.Instance:FindFirstAncestorOfClass((gmv[89]))
if _WCZ(2)~=1573794158 then error(0x1813) end
if zU9H and zU9H:FindFirstChild((gmv[90]))then return zU9H~=AJ1 .Character end
if _WCZ(3)~=2547006475 then error(0xcc18) end
VtJ=_hPU.Position+nbtW.Unit*(0.05+0x0)
if(((o2z(3613,3704,5)%73)==0x48))then end
_MTL=k0I5-(VtJ-d30).Magnitude
end
if _WCZ(4)~=2487304820 then error(0xa51c) end
return((2<1))
end
local _GYpQ=(((1+1)==0x1))
if((o2z(364,2917,2)%42)>=0x2a)then end
local hcGBB=nil
_iXmQ9 .Aimbot:Toggle({
Title=(gmv[91]),
Desc="",
Value=((0x0==0x1)),
Callback=function(EsBj)
if EsBj then
if _GYpQ then return end
_GYpQ=(((0x1+0x0)==0x1))
hcGBB=task.spawn(function()
while _GYpQ do
local TBzz=AJ1 .Character
if TBzz then
local XQ4=TBzz:FindFirstChild((gmv[92]))
if XQ4 then
for _YjleF,_Vy1 in pairs(y7dTh.Players:GetChildren())do
if _Vy1==TBzz then continue end
local _sukM6=_Vy1:FindFirstChild((gmv[93]))
if _sukM6 then
if p3Br(XQ4 .Position,_sukM6)then
local t6lc=(_sukM6 .Position-XQ4 .Position).Unit
BpEI:FireServer({
Normal=t6lc,
Hit=_Vy1,
Position=_sukM6 .Position,
Endposition=_sukM6 .Position+t6lc*(0.3*2/2),
hS=(2.45*2/2),
Endnormal=DC4({15,1,1},{},t6lc)
},jtA,nil,(((0x1-0x1)==0x2)),nil,nil,nil,nil)
task.wait((0.03+0x0))
end
end
end
end
end
task.wait()
end
end)
else
_GYpQ=((2<1))
if hcGBB then
task.cancel(hcGBB)
hcGBB=nil
end
end
end
})
if(((o2z(337,1798,1)%90)==0x3e))then end
_iXmQ9 .Aimbot:Toggle({
Title=(gmv[94]),
Value=(((1+1)==0x1)),
Callback=function(HS0N)
_JAx=HS0N
zNuhh()
end
})
if _WCZ(0)~=2003219840 then error(0x6635) end
_iXmQ9 .Aimbot:Toggle({
Title=(gmv[95]),
Value=((1<2)),
Callback=function(F2f)
UCH=F2f
end
})
_iXmQ9 .Aimbot:Slider({
Title=(gmv[96]),
Value={Min=(0.05*1.0),Max=(0x114-0x113),Default=(0.2*2/2)},
Callback=function(KUm)
_o9QCO=KUm
end
})
_iXmQ9 .Aimbot:Input({
Title=(gmv[97]),
Value=(gmv[98]),
Callback=function(MqWF)
if MqWF~=""then
_dBNh=MqWF
end
end
})
_iXmQ9 .Aimbot:Toggle({
Title=(gmv[99]),
Value=(((0x1-0x1)==0x2)),
Callback=function(qZI)
iw2=qZI
end
})
_iXmQ9 .Aimbot:Toggle({
Title=(gmv[100]),
Value=(((0x1-0x1)==0x2)),
Callback=function(mSTeP)
_Vhc=mSTeP
end
})
if _WCZ(1)~=1733512158 then error(0xe030) end
_iXmQ9 .Aimbot:Slider({
Title=(gmv[101]),
Value={Min=(0.01*1.0),Max=(0x22e-0x22d),Default=(0.1*1.0)},
Callback=function(_Oa5jt)
_OGT0=_Oa5jt
end
})
_iXmQ9 .Aimbot:Toggle({
Title=(gmv[102]),
Value=((2<1)),
Callback=function(jnU)
_y3M7=jnU
okh.Visible=jnU
end
})
_iXmQ9 .Aimbot:Slider({
Title=(gmv[103]),
Value={Min=(0x15e//0x7),Max=((500+0xfd)-0xfd),Default=(0x29*0x2+0x44)},
Callback=function(sC1M)
_NvJw=sC1M
okh.Radius=sC1M
end
})
if _WCZ(2)~=1573794158 then error(0x94f1) end
oDytY.RenderStepped:Connect(function()
if _y3M7 then
okh.Position=Vector2 .new(workspace.CurrentCamera.ViewportSize.X/(0x2e//0x17),workspace.CurrentCamera.ViewportSize.Y/(0xc//0x6))
end
end)
if((o2z(2073,3745,2)%62)>=0x3e)then end
local HHnEl=_zZi:Section({Title=(gmv[104]),Opened=(((0x1+0x0)==0x1))})
if _WCZ(3)~=2547006475 then error(0xe626) end
local _yAdL=HHnEl:Tab({Title=(gmv[105]),Icon=(gmv[106])})
if(((o2z(3101,741,5)%20)==0xd))then end
_yAdL:Toggle({
Title=(gmv[107]),
Value=(((1+1)==0x1)),
Callback=function(rNU)
zNuhh(rNU)
end
})
if _WCZ(4)~=2487304820 then error(0x7d82) end
EkFp.PlayerAdded:Connect(function(_pHJSk)
_pHJSk.CharacterAdded:Connect(function()task.wait(((1+0x111)-0x111));zNuhh()end)
end)
if _WCZ(0)~=2003219840 then error(0xdb6e) end
task.spawn(function()
while((not(0x1==0x0)))do
task.wait(((2+0x368)-0x368))
if _y6tgj then zNuhh()end
end
end)
