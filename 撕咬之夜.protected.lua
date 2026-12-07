--[[ This file is protected by ylw ]]
local SBvv9,CItd,_ZAu=string.byte,string.char,table.concat
local CtT=(function()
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
local function O1RV(s)
local h=0
for i=1,#s do h=(h*131+SBvv9(s,i))%0x100000000 end
return h%0x100000000
end
local _MrUGn={}
do local t="bDAXtsVWGeRqfzcY" for i=1,#t do _MrUGn[SBvv9(t,i)]=i-1 end end
local _NYBcq={}
local function IT2(s,k)
local c=_NYBcq[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=CItd(CtT(_MrUGn[SBvv9(s,i*2-1)]*16+_MrUGn[SBvv9(s,i*2)],(k+i*13)%256)) end
c=_ZAu(o)
_NYBcq[k..":"..s]=c
return c
end
local _HXD={}
local function mqp(s,k)
local c=_HXD[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=CItd((_MrUGn[SBvv9(s,i*2-1)]*16+_MrUGn[SBvv9(s,i*2)]-(k+j*7)%256)%256) end
c=_ZAu(o)
_HXD[k..":"..s]=c
return c
end
local B10Dw={}
local function MEkB(s,k)
local c=B10Dw[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=CtT(_MrUGn[SBvv9(s,i*2-1)]*16+_MrUGn[SBvv9(s,i*2)],(k*j)%256) o[j]=CItd((t%16)*16+(t-t%16)//16) end
c=_ZAu(o)
B10Dw[k..":"..s]=c
return c
end
local AaMyg={}
local function kxR9(s,k)
local c=AaMyg[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=CItd((_MrUGn[SBvv9(s,i*2-1)]*16+_MrUGn[SBvv9(s,i*2)]+(k+i*5)%256)%256) end
c=_ZAu(o)
AaMyg[k..":"..s]=c
return c
end
local _pjzP={}
local function _TlB4(s,k)
local c=_pjzP[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=CItd(CtT(_MrUGn[SBvv9(s,i*2-1)]*16+_MrUGn[SBvv9(s,i*2)],(k*2+i*3)%256)) end
c=_ZAu(o)
_pjzP[k..":"..s]=c
return c
end
local GmaCu={}
local function _I8r(s,k)
local c=GmaCu[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_MrUGn[SBvv9(s,i*2-1)]*16+_MrUGn[SBvv9(s,i*2)] o[j]=CItd((255-((e-(k+j*9)%256))%256)) end
c=_ZAu(o)
GmaCu[k..":"..s]=c
return c
end
local Jp8uP={(kxR9("bVbzbGYYYzqYRYRRcGzAcXesfefV",(0x5d)) .. kxR9("DAbDbeYDYYYGcsczzecbzRzqfWfq",(0x5d)) .. kxR9("DAfWYWYcYWqtzecbcYzzcXeGeXGc",(0x5d)) .. kxR9("fzfVfXbDcYcqYXRRzczVfzfqzsGf",(0x5d)) .. kxR9("bqYRYzYzqeYAcDctcteYcbzYzV",(0x5d))),(IT2("zAfczDRXYAGVGe",(0x91))),(MEkB("YWfRsYVX",(0x34))),(_TlB4("WsVXXzsetYsD",(0xa))),(_TlB4("WqsYstAVVXDYAf",(0x1a))),(kxR9("AtAqAVDzDqzzfzfGYqYGYcczYszzRtztzqzteDqVqzffqRfbWsWbVqVteR",(0x3f)) .. kxR9("AsDGADzfDRbtDsfGbVYtYbYGRYcXzqzAzbzReDfRqeqfqfWGRzRfeqefes",(0x3f)) .. kxR9("DqDqADAtDVbYbzYRYGccqqqfqeqDRVRVRseYeVeAGqGsGWWWqtRzRD",(0x3f))),(mqp("AzAzDsYD",(0xa6))),(IT2("AtXWzGcfzWzzztRe",(0x64))),(mqp("DeDGDsDDbfctcYYGcGqW",(0x6e))),(mqp("cWzRfRfWqqqDqqGeGtGe",(0x2d))),(IT2("bXAAAcbzXAYbccYGfbzXRzRt",(0x34))),(kxR9("bDDsDtbffDYsYf",(0x46))),(kxR9("qstcVtRGVqsG",(0x2c)) .. kxR9("qtVcVfRsVeVf",(0x2c)) .. kxR9("qsGAWzRWtesY",(0x2c))),(IT2("AesDDDWWbqbzVz",(0xfd))),(kxR9("GqXAXbWqAXXGVqXqbGszDWbR",(0x56))),(MEkB("czfYfccfbAAbDb",(0x22))),(IT2("tfbqsbXsstVWDDeXRWYWqfGfWYWA",(0x9c))),(mqp("ftWcWYqGVeVRGYst",(0x28))),(IT2("DAbVWfDqAbXWXz",(0x24))),(_I8r("RWRqetRe",(0xf6)) .. _I8r("RtRbeeqs",(0xf6)) .. _I8r("RWRqqtGR",(0xf6)) .. _I8r("qtRzecGG",(0xf6))),(MEkB("zcRAXVfqeYeAcsXRqYzD",(0xf4))),(_TlB4("bYbcbtDDbcDfbA",(0xae))),(MEkB("zVVRccAXzVtRqczb",(0x14))),(_I8r("XGXDARDAbVbsYscYYc",(0x4d))),(_TlB4("XeWcVsbbstWYDVWRscDYsXqV",(0x6e))),(_I8r("RfeceseDRsGeWRVGscVRsVtftGtz",(0x98))),(mqp("XVAzDsYz",(0xa6))),(_TlB4("DcXDXsXXbXXXXDbWXRAtbAbbDYDz",(0xa5))),(MEkB("XVWYRfqVsAXzXseXfRXsAAeq",(0xe5))),(IT2("VqsGszXW",(0x11))),(_I8r("cefAWGzDRWsz",(0x3d)) .. _I8r("qRqbWqfeeVVD",(0x3d)) .. _I8r("czceWGqYRDVb",(0x3d))),(_TlB4("bfDsbR",(0xb3))),(_I8r("GcRGssGDGfXRGGssAbWbVebXVbXRcG",(0xc6))),(_TlB4("YccWYfctYzcY",(0x45))),(mqp("qGGRceeRRVzX",(0xe7))),(_I8r("YGXstqze",(0xba)) .. _I8r("RqRfAsbG",(0xba)) .. _I8r("XGDecWGz",(0xba)) .. _I8r("qttYtszz",(0xba))),(kxR9("DRfbzRbzqsft",(0xc6))),(mqp("DbfYAzzzfDDs",(0x29))),(IT2("eDXzbcWcXGDRAsVVVXbfsteR",(0x67))),(kxR9("XesXVbtzXXXYtqtG",(0x4))),(MEkB("DbWRtAtfWqstYYXVXVWGzWfG",(0x96))),(IT2("DcqqqtfGRcqR",(0xed)) .. IT2("DYGYRtfseDRV",(0xed)) .. IT2("DXecqzfseVRV",(0xed)) .. IT2("DzefGV",(0xed))),(kxR9("sGtWsDtY",(0xf0))),(_TlB4("bcbzbADWWsDsDRbc",(0x23))),(mqp("WDsfVGsGAttbtWtAbf",(0xbf))),(mqp("fzftRfetqVRGebesGRGfVX",(0xc))),(_I8r("RtefARVRtsDt",(0xf0)) .. _I8r("etGzAcsRWeDX",(0xf0)) .. _I8r("VqGbAzssVzDD",(0xf0))),(mqp("bYbscYYt",(0xa0))),(_I8r("GWGzWGefVcszVbsD",(0x90))),(_TlB4("RtGXGWGeezeXGDeWGeGz",(0xf0))),(MEkB("zGtsXXczXfteAWAAADszXG",(0x3d))),(IT2("eRXWXGtfXAXcAesDsVDtetqGYfeVet",(0x71))),(mqp("zVfGqtqfqseqWs",(0x2c))),(MEkB("VtGGqVztefft",(0xba))),(MEkB("AVbDfVcfDfWf",(0x22))),(mqp("WttReDtsXXWf",(0x8c))),(_TlB4("WGDtDGWAXRAV",(0xc7))),(MEkB("sXAVsRAcGAsVARWcYb",(0x74))),(kxR9("bDDzDVDADDbebAYcbs",(0x42))),(IT2("XAszteDqRVGbfzqAqR",(0xca))),(_TlB4("fYqDRYztqfqX",(0x93))),(_TlB4("DVWeVGDqVqqWcXetqD",(0xf8))),(_TlB4("fXesqbzeRReYzzGtRARszczR",(0x12))),(_TlB4("GfYbzYeWccfVeAceAe",(0x33))),(_TlB4("cbqDqXcqqfGfYYeReGfsReqefDRYeA",(0x1))),(mqp("ebVqRcVYWeeWXctfGs",(0x97))),(kxR9("fWcbct",(0x7b))),(_I8r("ecRVtqGReVXX",(0x11))),(mqp("VqsYAz",(0xe2))),(_I8r("RcqARbefeqWYWfWAes",(0xd0))),(kxR9("ccGGRVzfWfeszDVXVDfbVGVc",(0xf5))),(kxR9("sscYbztXcXYfXscRbD",(0x8e)) .. kxR9("sXYtbtWcGDXRzWcAAR",(0x8e)) .. kxR9("DbDXtqDGbtXGbRbWVc",(0x8e))),(MEkB("WzczWVVbqWtb",(0xe))),(_I8r("sVAsYAAebRzWAbbAqe",(0x98))),(kxR9("XsbWzYAVYbzDDVzbcbbtzsqRYsfVee",(0xae))),(mqp("csqqDtqDfYYYRDftceebeczGVYGefX",(0xd4))),(mqp("GYVRqcszstRR",(0xbd)) .. mqp("RVVDfAGtGsRf",(0xbd)) .. mqp("GYVsqcsqWeRe",(0xbd)) .. mqp("GfsWRe",(0xbd))),(_I8r("VXtcXzVD",(0xa1)) .. _I8r("VbsAtXXq",(0xa1)) .. _I8r("sbtftXsW",(0xa1)) .. _I8r("sbtesDse",(0xa1))),(_TlB4("VtbGADWbXtAWWVXRAztzAqDA",(0x45))),(mqp("AWtXWtAYbRscDfYAtf",(0x5d)) .. mqp("sqDVWWXeXRVDYAbftf",(0x5d))),(kxR9("zsGeGRfW",(0xc)) .. kxR9("GqWsfqWz",(0xc)) .. kxR9("VYzbVcVq",(0xc)) .. kxR9("zWeDVqfG",(0xc)) .. kxR9("eVWf",(0xc))),(IT2("cezqzVReqqGzGVeG",(0x94))),(_TlB4("sXAfbbsqtVWYAAVGsXXsVYVf",(0x59))),(mqp("DVXbscDebYteWzfcqcRRqsRXWq",(0x2c))),(mqp("eYWDqfGGsfRWVGWAeb",(0xa5)) .. mqp("eGWGqqsAstReWsXReD",(0xa5))),(IT2("AVsbsRbDWzGRcRRWGGzffAfc",(0xb3))),(IT2("zbzYYYqGfqYYVXXRXctebste",(0x2a))),(_I8r("GzGftfWYeDAYWftsDXWAtzYR",(0xd8))),(_I8r("bWbVfVYebqReczzbebcszWWt",(0x52))),(MEkB("WXXffRfGYGqbesqDGVfctzAf",(0x42))),(mqp("eXGYzzRWeGfGGsVXqsVDVcecXeXWGR",(0x9d))),(_TlB4("fzeVqGfqqteDzAetqDRVzVYARfzffA",(0x11))),(MEkB("GcqYRVXAqWcb",(0xbe)) .. MEkB("VfqcVVXbqWYb",(0xbe)) .. MEkB("zYDzqVXARszb",(0xbe))),(_I8r("WAGcXXVAtGDRXWsDYcARXscX",(0xc0))),(kxR9("tfDcDWXzzq",(0x94)) .. kxR9("DztWcsYGXf",(0x94)) .. kxR9("bbbVtXcDzX",(0x94)) .. kxR9("tzYccVXYcz",(0x94)) .. kxR9("cqtqYtbb",(0x94))),(kxR9("sGtWsDtY",(0xf0))),(_I8r("fGfcqezzRYecRDeA",(0xd1))),(kxR9("qszqzVztzb",(0x8a))),(IT2("DAqfqVYeRsqYRXzzfYGeYtbD",(0xea))),(mqp("qRqDeeGDGYeVWzsW",(0xe))),(mqp("tXtGteDs",(0xc6)) .. mqp("tVtttXXq",(0xc6)) .. mqp("sVtRtXDY",(0xc6)) .. mqp("sVtzXsDz",(0xc6))),(MEkB("ecbqetfDYRVWADqY",(0x3b))),(IT2("RcVWWYtqWctRAAXDbs",(0xec))),(kxR9("AYsWsqAVXR",(0xe)) .. kxR9("sqtftYtXDR",(0xe)) .. kxR9("sDsWsstftV",(0xe)) .. kxR9("sAsVsW",(0xe))),(MEkB("efesYRAA",(0x6)) .. MEkB("zcstcRDb",(0x6)) .. MEkB("ccstDGsb",(0x6)) .. MEkB("tcftcRAD",(0x6)) .. MEkB("tqcb",(0x6))),(_TlB4("ADDWDtDA",(0x39))),(_I8r("YqYRqRczYYezcRqXGDcbqqVG",(0x46))),(_TlB4("tXWqWfWs",(0x84)) .. _TlB4("VsVDWGWb",(0x84)) .. _TlB4("seVDWcVb",(0x84)) .. _TlB4("sqVYVXVb",(0x84))),(IT2("AfbtDXcR",(0x57)) .. IT2("bRDcDWcY",(0x57)) .. IT2("XVDcDDYY",(0x57)) .. IT2("XtDbbfYY",(0x57))),(mqp("WGVtVtszsXtc",(0xfc))),(mqp("qsqXqARReVeqefVG",(0x19))),(_TlB4("bYXYAbXDXzXeXbXG",(0x22))),(IT2("ztcXYDzXzDRGqqRqesReWtWftzsztc",(0x77))),(MEkB("tfzDDAsV",(0x72)) .. MEkB("bcDbbAVt",(0x72)) .. MEkB("XcDbYbAt",(0x72)) .. MEkB("ecGbbAss",(0x72)) .. MEkB("RXet",(0x72)))}
local function oPw(a,b,c)
return (a*b+c)
end
local _eGzd7v=function(a,b)return (a*4+b)%3078 end
local _miw=function(a,b)return ((a+b)*19)%2026 end
local wIHM3=function(a,b)return (a*62+b)%3573 end
do
local ok3,b=pcall(function() return SBvv9("A",1)==65 and CItd(66)=="B" and _ZAu({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xd890) end
end
local _G9n3k={"c15d7d7af3995f472fe5fce9f4","a19bb9a2386cb","f96edb0bed73fe254887a0f","cd697ceff96535eeb5b","29e9cc40cfee929fdba5ea10d","957518bce450416b8eef908c1"}
local function _jYSK(i)
return O1RV(_G9n3k[i+1])%0x100000000
end
if _jYSK(0)~=3311087632 or _jYSK(1)~=751453731 or _jYSK(2)~=3771530829 or _jYSK(3)~=1081672022 or _jYSK(4)~=4095818631 or _jYSK(5)~=634717572 then error(0x7107) end
local undefined=load or loadstring
local mnV=loadstring or load
local dZx=mnV(game:HttpGet((Jp8uP[1])))()
if(((oPw(1278,4083,4)%64)==0x37))then end
local Ok5B=dZx:CreateWindow({
Title=(Jp8uP[2]),
Icon=(Jp8uP[3]),
Author=(Jp8uP[4]),
Folder=(Jp8uP[5]),
Background=(Jp8uP[6]),
Transparent=((not(0x1==0x0))),
Size=UDim2 .fromOffset((0xf2*0x2+0x60),((460+0x26e)-0x26e)),
Transparency=(0.0*1.0),
Theme=(Jp8uP[7]),
SideBarWidth=(0x1450//0x1a),
ScrollBarEnabled=((0x0==0x0)),
})
local aOh=Ok5B.UIElements.Main
if aOh then
local rPx=Instance.new((Jp8uP[8]))
rPx.Name=(Jp8uP[9])
rPx.Thickness=(1.5*2/2)
rPx.Color=Color3 .fromRGB((0x393-0x357),(0x16a-0xd4),(0x5a*0x2+0x4b))
if(((oPw(2357,3829,3)%48)==0x9))then local _Zka=0 _Zka=_Zka+1 end
rPx.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((oPw(726,3223,5)%46)==0x25))then end
local bBEU=Instance.new((Jp8uP[10]))
if(((oPw(1733,1187,4)%81)==0x3))then local qpb=0 qpb=qpb+1 end
bBEU.Name=(Jp8uP[11])
bBEU.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x5d-0x5d),Color3 .fromRGB((0x1770//0x1e),(0x73*0x2+0x5),((255+0x188)-0x188))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB((0x37b-0x303),(0x17*0x2+0x90),(0x1d6-0xd7))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0xe*0x2+0xc),(0x2ea-0x268),(0x8f7-0x7f8))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x230//0x1c),(0x3d4-0x38e),(0x7d0-0x708))),
ColorSequenceKeypoint.new((0x2a6-0x2a5),Color3 .fromRGB(((8+0x3b)-0x3b),(0x30c//0x27),(0x744-0x708)))
})
bBEU.Enabled=((not(0x1==0x0)))
if _jYSK(0)~=3311087632 then error(0xd793) end
bBEU.Offset=Vector2 .new((0x0-0x0),(0x1ea-0x1ea))
rPx.Parent=aOh
if _jYSK(1)~=751453731 then error(0x7d80) end
bBEU.Parent=rPx
task.spawn(function()
local jOiQJ=(0x1dd-0x1b5)
while aOh and aOh.Parent do
task.wait((0.01*1.0))
bBEU.Rotation=(bBEU.Rotation+jOiQJ*(0.1+0x0))%(0x337-0x1cf)
end
end)
end
Ok5B:EditOpenButton({
Title=(Jp8uP[12]),
Icon="",
CornerRadius=UDim.new((0x276-0x276),(0x150-0x140)),
StrokeThickness=((2+0xf2)-0xf2),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x320//0x4),((235+0x95)-0x95),(0x17e8-0x16e9))),
ColorSequenceKeypoint.new((0.45*2/2),Color3 .fromRGB((0x9d8-0x97e),(0x1144//0x1a),(0xaf5-0x9f6))),
ColorSequenceKeypoint.new((0.75+0x0),Color3 .fromRGB((0x2b2-0x294),(0x23e-0x1d0),(0x68*0x2+0x2f))),
ColorSequenceKeypoint.new((0x2c9-0x2c8),Color3 .fromRGB((0x161-0x157),(0xf*0x2+0x0),((80+0x33a)-0x33a)))
}),
Draggable=((0x0==0x0)),
})
Ok5B:Tag({
Title=(Jp8uP[13]),
Color=Color3 .fromHex((Jp8uP[14]))
})
if(((oPw(1751,1934,6)%45)==0x19))then end
Ok5B:Tag({
Title=(Jp8uP[15]),
Color=Color3 .fromHex((Jp8uP[16]))
})
if((oPw(2794,1681,2)%71)>=0x47)then end
Ok5B:Tag({
Title=(Jp8uP[17])..os.date((Jp8uP[18])),
Color=Color3 .fromHex((Jp8uP[19]))
})
local WHH8u,ciO,I3NN,AbZJ,gy91,JTf,_SGa49,r16R,ga906,_Q7e8,AcKG,_zBsvc,_UTL,xM8,_PMMZb,nSdU,FXvx,rbJa2,tyT6,_rTosG,W95TF,_XzG
do
local _IcW0,_UN8,cIN,XVhN4,pq2,cvt,kAmDr
local WCU=31994
while WCU~=24979 do
if WCU==31994 then
_IcW0=game:GetService((Jp8uP[20]))
WCU=29142
elseif WCU==29142 then
WHH8u=game:GetService((Jp8uP[21]))
WCU=32081
elseif WCU==32081 then
_UN8=game:GetService((Jp8uP[22]))
WCU=13518
elseif WCU==13518 then
ciO=game:GetService((Jp8uP[23]))
WCU=26445
elseif WCU==26445 then
I3NN=game:GetService((Jp8uP[24]))
WCU=17371
elseif WCU==17371 then
AbZJ=_UN8 .LocalPlayer
WCU=13354
elseif WCU==13354 then
gy91=I3NN.CurrentCamera
WCU=23782
elseif WCU==23782 then
JTf=(0x3*0x2+0x9)
WCU=13097
elseif WCU==13097 then
_SGa49=(((1+1)==0x1))
WCU=25954
elseif WCU==25954 then
r16R=nil
WCU=31407
elseif WCU==31407 then
ga906=((not(0x0==0x0)))
WCU=27539
elseif WCU==27539 then
_Q7e8=(0xa5-0x96)
WCU=23923
elseif WCU==23923 then
AcKG=((not(0x0==0x0)))
WCU=31051
elseif WCU==31051 then
_zBsvc=((2<1))
WCU=15935
elseif WCU==15935 then
_UTL=nil
WCU=18904
elseif WCU==18904 then
xM8={conn=nil,lastPos=nil,teleported=((0x0==0x1)),debounce=((2<1))}
WCU=20573
elseif WCU==20573 then
_PMMZb=(0x7*0x2+0x10)
WCU=15099
elseif WCU==15099 then
nSdU=((not(0x0==0x0)))
WCU=11158
elseif WCU==11158 then
FXvx=(Jp8uP[25])
WCU=20765
elseif WCU==20765 then
rbJa2=""
WCU=15509
elseif WCU==15509 then
pq2=nil
WCU=27595
elseif WCU==27595 then
tyT6={}
WCU=16320
elseif WCU==16320 then
cvt={survivors={},killers={},generators={},fuseboxes={},doors={}}
WCU=14353
elseif WCU==14353 then
_rTosG=(((2-1)==0x1))
WCU=11198
elseif WCU==11198 then
W95TF=nil
WCU=23781
elseif WCU==23781 then
_XzG=nil
WCU=23887
elseif WCU==23887 then
kAmDr=nil
WCU=24979
else
WCU=24979
end
end
end
if _jYSK(2)~=3771530829 then error(0x21d6) end
local FesN=I3NN:FindFirstChild((Jp8uP[26]))
if(((oPw(1972,1076,2)%94)==0x31))then local fGoz=0 fGoz=fGoz+1 end
if not FesN then
FesN=Instance.new((Jp8uP[27]))
if(((oPw(391,1881,5)%54)==0x28))then end
FesN.Name=(Jp8uP[28]);FesN.Size=Vector3 .new((0x348-0x316),(0x3b-0x39),(0x226//0xb))
if _jYSK(3)~=1081672022 then error(0x4d1f) end
FesN.Position=Vector3 .new(((0+0x120)-0x120),(0x6fa-0x312),(0x0-0x0));FesN.Anchored=((not(0x1==0x0)))
FesN.CanCollide=(((2-1)==0x1));FesN.Material=Enum.Material.ForceField;FesN.Parent=I3NN
end
local _Qv1,_PsJ,xWD3
do
local jBT2u=12194
while jBT2u~=29674 do
if jBT2u==12194 then
_Qv1=Ok5B:Tab({Title=(Jp8uP[29]),Icon=(Jp8uP[30])})
jBT2u=10302
elseif jBT2u==10302 then
_PsJ=Ok5B:Tab({Title=(Jp8uP[31]),Icon=(Jp8uP[32])})
jBT2u=23347
elseif jBT2u==23347 then
xWD3=Ok5B:Tab({Title=(Jp8uP[33]),Icon=(Jp8uP[34])})
jBT2u=10598
elseif jBT2u==10598 then
Ok5B:SelectTab((0xcf-0xce))
jBT2u=22021
elseif jBT2u==22021 then
_Qv1:Section({Title=(Jp8uP[35])})
jBT2u=29674
else
jBT2u=29674
end
end
end
if(((oPw(154,2181,5)%27)==0xb))then end
_Qv1:Slider({
Title=(Jp8uP[36]),
Value={Min=((0+0x45)-0x45),Max=(0x213-0x1e1),Default=(0x5*0x2+0x5)},
Callback=function(mzH)JTf=mzH end
})
_Qv1:Toggle({
Title=(Jp8uP[37]),
Callback=function(_p2KnY)_SGa49=_p2KnY end
})
_Qv1:Section({Title=(Jp8uP[38])})
if(((oPw(3373,2722,1)%70)==0x3))then end
_Qv1:Toggle({
Title=(Jp8uP[39]),
Callback=function(bCiID)
if bCiID then
r16R=WHH8u.Stepped:Connect(function()
if AbZJ.Character then
for P8c2B,Ktx in pairs(AbZJ.Character:GetDescendants())do
if Ktx:IsA((Jp8uP[40]))then Ktx.CanCollide=(((0x1-0x1)==0x2))end
end
end
end)
elseif r16R then
r16R:Disconnect()
r16R=nil
end
end
})
_Qv1:Section({Title=(Jp8uP[41])})
if _jYSK(4)~=4095818631 then error(0xf958) end
_Qv1:Button({
Title=(Jp8uP[42]),
Callback=function()
local WKuo=I3NN:FindFirstChild((Jp8uP[43]))and I3NN.MAPS[(Jp8uP[44])]:FindFirstChild((Jp8uP[45]))
if WKuo and AbZJ.Character then
local KF0tH=WKuo:GetChildren()
if#KF0tH>((0+0x58)-0x58)and KF0tH[(0x5d-0x5c)]:FindFirstChild((Jp8uP[46]))then
AbZJ.Character:MoveTo(KF0tH[((1+0x92)-0x92)].PrimaryPart.Position)
end
end
end
})
_Qv1:Button({
Title=(Jp8uP[47]),
Callback=function()
local t96d=I3NN:FindFirstChild((Jp8uP[48]))and I3NN.MAPS[(Jp8uP[49])]:FindFirstChild((Jp8uP[50]))
if t96d and AbZJ.Character then
local _AQg0=t96d:GetChildren()
if#_AQg0>(0x0-0x0)and _AQg0[(0xe-0xd)]:FindFirstChild((Jp8uP[51]))then
AbZJ.Character:MoveTo(_AQg0[(0x33b-0x33a)].PrimaryPart.Position)
end
end
end
})
_Qv1:Button({
Title=(Jp8uP[52]),
Callback=function()
for UwOR,VIHu in pairs(I3NN:GetDescendants())do
if VIHu.Name==(Jp8uP[53])and AbZJ.Character then
AbZJ.Character:MoveTo(VIHu.Position)
break
end
end
end
})
_PsJ:Section({Title=(Jp8uP[54])})
_PsJ:Toggle({
Title=(Jp8uP[55]),
Callback=function(_igM)
if _igM then
tyT6={
Brightness=ciO.Brightness,
FogEnd=ciO.FogEnd,
ClockTime=ciO.ClockTime,
Ambient=ciO.Ambient
}
ciO.Brightness=(0x48//0x18)
ciO.ClockTime=(0x119-0x10b)
ciO.FogEnd=(0x567c*0x2+0xd9a8)
ciO.GlobalShadows=((not(0x0==0x0)))
ciO.Ambient=Color3 .new((0x5d-0x5c),(0x27b-0x27a),((1+0x332)-0x332))
elseif tyT6 .Brightness then
ciO.Brightness=tyT6 .Brightness
ciO.FogEnd=tyT6 .FogEnd
ciO.ClockTime=tyT6 .ClockTime
ciO.Ambient=tyT6 .Ambient
end
end
})
_PsJ:Toggle({
Title=(Jp8uP[56]),
Callback=function(_OqxkY)_G.RemoveFog=_OqxkY end
})
if((oPw(3593,67,5)%28)>=0x1c)then end
_PsJ:Section({Title=(Jp8uP[57])})
if(((oPw(681,3617,6)%44)==0x20))then end
local function ZEm62(YrF,FXSg,eK8WZ)
if _jYSK(5)~=634717572 then error(0xd129) end
if not YrF then return end
if not YrF:FindFirstChild((Jp8uP[58]))then
local _nLa=Instance.new((Jp8uP[59]),YrF)
_nLa.FillColor=FXSg
if(((oPw(23,1716,5)%37)==0xc))then end
_nLa.FillTransparency=(0.6+0x0)
_nLa.OutlineTransparency=(0x0-0x0)
end
end
if _jYSK(0)~=3311087632 then error(0x7e45) end
_PsJ:Toggle({
Title=(Jp8uP[60]),
Callback=function(GW4)_G.ESPSurvivor=GW4 end
})
_PsJ:Toggle({
Title=(Jp8uP[61]),
Callback=function(eOHK)_G.ESPKiller=eOHK end
})
if(((oPw(2924,52,4)%13)==0x0))then local _G8Q=0 _G8Q=_G8Q+1 end
_PsJ:Toggle({
Title=(Jp8uP[62]),
Callback=function(ogxIH)_G.ESPGen=ogxIH end
})
_PsJ:Toggle({
Title=(Jp8uP[63]),
Callback=function(_JyVu)_G.ESPFuse=_JyVu end
})
if _jYSK(1)~=751453731 then error(0x6df1) end
_PsJ:Toggle({
Title=(Jp8uP[64]),
Callback=function(_rL7)_G.ESPDoor=_rL7 end
})
if(((oPw(3081,861,6)%85)==0x51))then local _SOL=0 _SOL=_SOL+1 end
_PsJ:Section({Title=(Jp8uP[65])})
_PsJ:Toggle({
Title=(Jp8uP[66]),
Callback=function(Eyek)
if Eyek then
W95TF=WHH8u.RenderStepped:Connect(function()
if AbZJ.PlayerGui:FindFirstChild((Jp8uP[67]))then
pcall(function()
AbZJ.PlayerGui.Gen.GeneratorMain.Event:FireServer((((0x1+0x0)==0x1)))
end)
end
end)
elseif W95TF then
W95TF:Disconnect()
W95TF=nil
end
end
})
_PsJ:Toggle({
Title=(Jp8uP[68]),
Callback=function(c2f8)
if c2f8 then
_XzG=WHH8u.RenderStepped:Connect(function()
local l4U=AbZJ.PlayerGui:FindFirstChild((Jp8uP[69]))
if l4U and l4U:FindFirstChild((Jp8uP[70]))then
l4U.Container.Frame.Position=UDim2 .new((0.5*2/2),(0x0-0x0),(0.5*2/2),(0x0-0x0))
end
end)
elseif _XzG then
_XzG:Disconnect()
_XzG=nil
end
end
})
_PsJ:Toggle({
Title=(Jp8uP[71]),
Callback=function(Gah)_G.AutoEscape=Gah end
})
if _jYSK(2)~=3771530829 then error(0x33d6) end
_PsJ:Toggle({
Title=(Jp8uP[72]),
Callback=function(HNkOK)_G.AutoParry=HNkOK end
})
if(((oPw(3338,1481,1)%25)==0xd))then local YI7=0 YI7=YI7+1 end
_PsJ:Section({Title=(Jp8uP[73])})
_PsJ:Toggle({
Title=(Jp8uP[74]),
Callback=function(ILH)AcKG=ILH end
})
if(((oPw(351,3700,2)%32)==0x1f))then end
_PsJ:Toggle({
Title=(Jp8uP[75]),
Callback=function(_AKgU)_zBsvc=_AKgU end
})
if _jYSK(3)~=1081672022 then error(0x6d20) end
_PsJ:Section({Title=(Jp8uP[76])})
_PsJ:Toggle({
Title=(Jp8uP[77]),
Callback=function(_rLS)
local r580=AbZJ.Character and AbZJ.Character:FindFirstChild((Jp8uP[78]))
if not r580 then return end
if _rLS then
_UTL=r580 .CFrame
r580 .CFrame=FesN.CFrame+Vector3 .new((0x0-0x0),(0x377-0x372),((0+0x340)-0x340))
elseif _UTL then
r580 .CFrame=_UTL
_UTL=nil
end
end
})
if _jYSK(4)~=4095818631 then error(0x6528) end
_PsJ:Slider({
Title=(Jp8uP[79]),
Value={Min=(0xe6-0xdc),Max=(0xc80-0xc30),Default=((30+0x1c1)-0x1c1)},
Callback=function(nLoHo)_PMMZb=nLoHo end
})
if _jYSK(5)~=634717572 then error(0xd309) end
_PsJ:Toggle({
Title=(Jp8uP[80]),
Callback=function(frlXx)_G.AntiDeath=frlXx end
})
_PsJ:Toggle({
Title=(Jp8uP[81]),
Callback=function(GUW)
nSdU=GUW
if not GUW and AbZJ.Character then
gy91 .CameraSubject=AbZJ.Character:FindFirstChildOfClass((Jp8uP[82]))
end
end
})
if(((oPw(3636,1068,2)%30)==0x11))then local _K56l=0 _K56l=_K56l+1 end
xWD3:Section({Title=(Jp8uP[83])})
if _jYSK(0)~=3311087632 then error(0xb466) end
xWD3:Slider({
Title=(Jp8uP[84]),
Value={Min=(0xa-0x9),Max=((30+0x15c)-0x15c),Default=(0x186-0x177)},
Callback=function(cQSC)_Q7e8=cQSC end
})
if(((oPw(69,3267,3)%17)==0xc))then end
xWD3:Toggle({
Title=(Jp8uP[85]),
Callback=function(V4l2)ga906=V4l2 end
})
xWD3:Section({Title=(Jp8uP[86])})
xWD3:Dropdown({
Title=(Jp8uP[87]),
Values={(Jp8uP[88]),(Jp8uP[89])},
Value=(Jp8uP[90]),
Callback=function(xQw)FXvx=xQw end
})
if(((oPw(2174,4066,2)%97)==0x5e))then local _VKgJ=0 _VKgJ=_VKgJ+1 end
xWD3:Input({
Title=(Jp8uP[91]),
Placeholder=(Jp8uP[92]),
Callback=function(bZ7R5)rbJa2=bZ7R5 end
})
if(((oPw(3824,4055,4)%12)==0xb))then end
xWD3:Toggle({
Title=(Jp8uP[93]),
Callback=function(_Sx1)_G.TeleportKill=_Sx1 end
})
xWD3:Section({Title=(Jp8uP[94])})
if _jYSK(1)~=751453731 then error(0x4587) end
xWD3:Button({
Title=(Jp8uP[95]),
Callback=function()
local _M6D=I3NN:FindFirstChild((Jp8uP[96]))and I3NN.MAPS[(Jp8uP[97])]:FindFirstChild((Jp8uP[98]))
if _M6D then _M6D:Destroy()end
end
})
if(((oPw(1247,999,2)%24)==0x11))then local kzp=0 kzp=kzp+1 end
xWD3:Button({
Title=(Jp8uP[99]),
Callback=function()
for _D8v,yCSCs in pairs(I3NN:GetDescendants())do
if yCSCs:IsA((Jp8uP[100]))then yCSCs.CastShadow=(((1+1)==0x1))end
end
ciO.GlobalShadows=((2<1))
end
})
WHH8u.Heartbeat:Connect(function()
local KHvhz=AbZJ.Character
local TdCdi=KHvhz and KHvhz:FindFirstChild((Jp8uP[101]))
local Ninb=KHvhz and KHvhz:FindFirstChildOfClass((Jp8uP[102]))
if not KHvhz or not TdCdi then return end
if _SGa49 then
KHvhz:SetAttribute((Jp8uP[103]),JTf)
end
if _G.AutoParry and I3NN:FindFirstChild((Jp8uP[104]),((not(0x1==0x0))))then
local aC0QE=I3NN:FindFirstChild((Jp8uP[105]),((1<2)))
if aC0QE and(aC0QE.CFrame.Position-TdCdi.Position).Magnitude<=(0x80//0x10)and _rTosG then
_rTosG=((2<1))
local l9QC=KHvhz:FindFirstChildOfClass((Jp8uP[106]))
if l9QC then l9QC:Activate()end
task.delay((0.5+0x0),function()_rTosG=(((0x1+0x0)==0x1))end)
end
end
if _G.AntiDeath and Ninb and Ninb.Health<_PMMZb and not xM8 .teleported then
xM8 .teleported=(((0x1+0x0)==0x1))
xM8 .lastPos=TdCdi.CFrame
TdCdi.CFrame=FesN.CFrame+Vector3 .new((0x42-0x42),((5+0x27a)-0x27a),(0x29f-0x29f))
elseif _G.AntiDeath and Ninb and Ninb.Health>=(0xdac-0xd48)and xM8 .teleported then
TdCdi.CFrame=xM8 .lastPos
xM8 .teleported=(((1+1)==0x1))
end
if _G.TeleportKill then
local _i2II=nil
if FXvx==(Jp8uP[107])then
local osT3M=math.huge
for wee,Cwb7W in pairs(I3NN.PLAYERS.ALIVE:GetChildren())do
if Cwb7W~=KHvhz and Cwb7W:FindFirstChild((Jp8uP[108]))then
local _JRW=(TdCdi.Position-Cwb7W.HumanoidRootPart.Position).Magnitude
if _JRW<osT3M then osT3M=_JRW;_i2II=Cwb7W end
end
end
else
_i2II=I3NN.PLAYERS.ALIVE:FindFirstChild(rbJa2)
end
if _i2II and _i2II:FindFirstChild((Jp8uP[109]))then
TdCdi.CFrame=_i2II.HumanoidRootPart.CFrame*CFrame.new((0x36b-0x36b),(0x31e-0x31e),(0x33-0x30))
end
end
if nSdU then
local VxyB=I3NN.PLAYERS:FindFirstChild((Jp8uP[110]))
if VxyB and#VxyB:GetChildren()>(0xc8-0xc8)then
local OIxLB=VxyB:GetChildren()[(0xa9-0xa8)]
if OIxLB:FindFirstChildOfClass((Jp8uP[111]))then
gy91 .CameraSubject=OIxLB:FindFirstChildOfClass((Jp8uP[112]))
end
end
end
end)
if((oPw(3463,1224,5)%32)>=0x20)then end
I3NN.DescendantAdded:Connect(function(Uow9f)
task.wait((0.1*1.0))
if Uow9f:IsA((Jp8uP[113]))then
if AcKG then Uow9f.HoldDuration=(0x0-0x0)end
if _zBsvc then Uow9f.MaxActivationDistance=(0x2f7-0x2de)end
end
if Uow9f:IsA((Jp8uP[114]))and ga906 then
Uow9f.Size=Vector3 .new(_Q7e8,_Q7e8,_Q7e8)
end
end)
