--[[ This file is protected by ylw ]]
local hia2x,BpQ,LQpC5=string.byte,string.char,table.concat
local _W5Mc=(function()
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
local function zkinQ(s)
local h=0
for i=1,#s do h=(h*131+hia2x(s,i))%0x100000000 end
return h%0x100000000
end
local HCgq7={}
do local t="RVDYtcAsWzefbqGX" for i=1,#t do HCgq7[hia2x(t,i)]=i-1 end end
local _YieQ={}
local function _oWX(s,k)
local c=_YieQ[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=BpQ(_W5Mc(HCgq7[hia2x(s,i*2-1)]*16+HCgq7[hia2x(s,i*2)],(k+i*13)%256)) end
c=LQpC5(o)
_YieQ[k..":"..s]=c
return c
end
local RtO6a={}
local function _KSicx(s,k)
local c=RtO6a[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=BpQ((HCgq7[hia2x(s,i*2-1)]*16+HCgq7[hia2x(s,i*2)]-(k+j*7)%256)%256) end
c=LQpC5(o)
RtO6a[k..":"..s]=c
return c
end
local LFHk={}
local function m842(s,k)
local c=LFHk[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_W5Mc(HCgq7[hia2x(s,i*2-1)]*16+HCgq7[hia2x(s,i*2)],(k*j)%256) o[j]=BpQ((t%16)*16+(t-t%16)//16) end
c=LQpC5(o)
LFHk[k..":"..s]=c
return c
end
local TCF5={}
local function _JcN(s,k)
local c=TCF5[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=BpQ((HCgq7[hia2x(s,i*2-1)]*16+HCgq7[hia2x(s,i*2)]+(k+i*5)%256)%256) end
c=LQpC5(o)
TCF5[k..":"..s]=c
return c
end
local LTL={}
local function _BXpOT(s,k)
local c=LTL[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=BpQ(_W5Mc(HCgq7[hia2x(s,i*2-1)]*16+HCgq7[hia2x(s,i*2)],(k*2+i*3)%256)) end
c=LQpC5(o)
LTL[k..":"..s]=c
return c
end
local tewS={}
local function _fAQ(s,k)
local c=tewS[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=HCgq7[hia2x(s,i*2-1)]*16+HCgq7[hia2x(s,i*2)] o[j]=BpQ((255-((e-(k+j*9)%256))%256)) end
c=LQpC5(o)
tewS[k..":"..s]=c
return c
end
local dmS={(_oWX("cWtzYGDsVstfcVetGebtbczVeffRzDzfscAXAXctcVYYDq",(0x23)) .. _oWX("cXcYYGYDReRccRGWXsbWzqGAezeRWeWtYVYbDfRWVzAGYb",(0x23)) .. _oWX("cccfYzsWRbVtVXGXGfWeqXqGecfsbzzGAVAtstRztRYzYe",(0x23))),(_oWX("WYfzWRzRDYtzsW",(0xc2))),(_oWX("ftfqfGze",(0xb4))),(_KSicx("tzYsYqqqDXVV",(0xa8))),(_BXpOT("WcezeAftXcWVfG",(0x63))),(_fAQ("bcbWXtfszfzXWeWbWcftefzscctXtDYzYb",(0x9c)) .. _fAQ("bDXbfYfWeszqbXbtfffDAYActXcecqsGYs",(0x9c)) .. _fAQ("bfbefcGezqeYzqzRWtftAsAfAYtqWsYAtY",(0x9c)) .. _fAQ("qcbsbVeeetzzWsWAWWWtscAeAscDtqsGYA",(0x9c)) .. _fAQ("bqfqfDGfqsqcbfbRfWefeVzbzWWzsqsAsY",(0x9c))),(_fAQ("zcWcWqeV",(0xdd))),(_JcN("WeszsGzezYWfWDss",(0xc6))),(_oWX("DWVfXVXtbqqXbeeefzfe",(0x5d))),(_KSicx("eDzcWcWDsAAbsAttYXtt",(0xe8))),(_fAQ("bcbDbDfcfVefzVfYWbsYsYzt",(0xce))),(m842("sAqcADGAYAzADt",(0xe0))),(_JcN("WsDRYAseYqDe",(0x5a)) .. _JcN("WAtRYGssYfYG",(0x5a)) .. _JcN("WscttXszVfYV",(0x5a))),(_fAQ("tfYVYzVXDsRqDs",(0x42))),(_KSicx("tqcDYGYGDGYtDXDsbqRfRYXzRYqGeq",(0x7c))),(_oWX("cebRqcGAGfWeXs",(0x6c))),(m842("AWDtGXfWtRzRAVcfWeXsqDzRVqfq",(0xe3))),(_fAQ("zqqYbDszfWessDzq",(0xba))),(_KSicx("eWetzqztWVsfcX",(0x35))),(_JcN("WzcbYfsXVVRq",(0x56))),(_BXpOT("fVfYeezVWR",(0x6b))),(_KSicx("tYVeAcDRXftXRqGYYq",(0x4e)) .. _KSicx("tRDcAAYYRYcYGzXsYG",(0x4e))),(m842("VRfGfqteef",(0xde))),(_BXpOT("eGzAzV",(0x76))),(_BXpOT("tXctsessstsYsVtA",(0x5))),(_BXpOT("fzzXsDAVcsAfsXAt",(0x7c))),(_KSicx("GfGYbXqtqceV",(0x52)) .. _KSicx("XRGtqqfzbtbD",(0x52)) .. _KSicx("GDqzbVez",(0x52))),(_fAQ("tRczXGYYtWGtVAYRbA",(0xa6)) .. _fAQ("tRctXGDsDDGYYeVbbc",(0xa6))),(_BXpOT("WDfsezfDWc",(0x69))),(_oWX("bXXXbb",(0x81))),(_JcN("fffsGVGYqWqtfbbD",(0x82))),(_KSicx("eWzXWsAXsqWtAftc",(0xfc))),(_fAQ("WqsXsRAWAbcstAAe",(0xaa)) .. _fAQ("sqsAsGWAczcctbAR",(0xaa))),(_fAQ("VRfcGeXXzfbqGssq",(0x5d)) .. _fAQ("tYYtDqVbXeqbWceX",(0x5d))),(m842("RefAfYtGez",(0xdc))),(_BXpOT("eDWDWq",(0x70))),(_oWX("XeWWfsfWWq",(0xab))),(_KSicx("WbWYAfcYAVAWtXDz",(0xe0))),(m842("zGbfVtWVXeeseVXX",(0x7b)) .. m842("zXseXtADefWsRRcG",(0x7b))),(_JcN("GszAefqs",(0xfa)) .. _JcN("WfzsqXsz",(0xfa)) .. _JcN("efGVWVze",(0xfa)) .. _JcN("GszReqqs",(0xfa)) .. _JcN("zRzD",(0xfa))),(m842("fAstbDRRAGWbXWse",(0x5e))),(_BXpOT("fXtYsVsXsesWAGsG",(0xfd))),(_fAQ("bVfDeffefb",(0xf6))),(_JcN("DDteYqDbYtYR",(0x21)) .. _JcN("tYYzDDYeYcYc",(0x21)) .. _JcN("DeYAtDYX",(0x21))),(_oWX("ccARAGtccD",(0xf5))),(_JcN("qGXbXs",(0x5e))),(_KSicx("RcXbGtbbqeGVbWeD",(0x59))),(_KSicx("GsfDRWbYeYXtWWWRGDzDesbW",(0xdd))),(m842("GAtDeGze",(0xac))),(_oWX("bbGtXYbe",(0x77)) .. _oWX("GeXGXsbX",(0x77)) .. _oWX("qAXGXVqX",(0x77)) .. _oWX("qtXRGbqX",(0x77))),(_JcN("ccsqsRcX",(0xee)) .. _JcN("sfssAbAD",(0xee)) .. _JcN("cXsssDsD",(0xee)) .. _JcN("cqAzscsD",(0xee))),(_BXpOT("tfsYAtAq",(0x80)) .. _BXpOT("AqAzARAW",(0x80)) .. _BXpOT("cVAzAAsW",(0x80)) .. _BXpOT("cYAssfsW",(0x80))),(_JcN("ttGAXbYYXs",(0x9e)) .. _JcN("VYYqqfGcYV",(0x9e)) .. _JcN("XGRRtDReqV",(0x9e)) .. _JcN("tDXbGqYsbz",(0x9e)) .. _JcN("GAtsRXqs",(0x9e))),(m842("AXYVXVcbbVcRWzAYzYseGXsDVetGec",(0xfb))),(_fAQ("AsARcVYfYAYetYVXRXDz",(0x73))),(_fAQ("eAzWYczVWzVscsYDRV",(0xdd)) .. _fAQ("sssAYAAzsfVzcqtRRR",(0xdd))),(_BXpOT("qDWAfqecqYGzebqbbV",(0x1a)) .. _BXpOT("qDWeffecbWXWeRbbbA",(0x1a)) .. _BXpOT("qReRfzesbqGXebGDXz",(0x1a)) .. _BXpOT("qYWAzqezbYbsebbtXX",(0x1a)) .. _BXpOT("qYWszqecbebfeXqeXA",(0x1a))),(_oWX("eYGWbVWsXfRz",(0x3a)) .. _oWX("eDqVbzWsXWDR",(0x3a)) .. _oWX("eRqebWWfqcYG",(0x3a))),(_fAQ("eqseYbWesXDVtGAtRAADVqGf",(0xc8)) .. _fAQ("zqAXYqADWeDVstcWRcADcRGe",(0xc8)) .. _fAQ("fDeeYWsWcYDDtstARAYztfGz",(0xc8)) .. _fAQ("seztYfWfWADVcqYsRsYDcVGf",(0xc8))),(_KSicx("cefRAXsszGczDXWzVfVYscDcYecf",(0x70)) .. _KSicx("WVsDeDcXYqWXtGcDssVcRcAsDs",(0x70))),(m842("cGfVGGbbYscbcRccqetDqzeWesYeYAVczbet",(0xda)) .. m842("fXbDXGAbAscbYRqcbeARVeWWVsbeYAzAfbtt",(0xda)) .. m842("fGeVqGVGYscbcYftqeYRYWWWctGfVAVAfbtt",(0xda))),(_JcN("DqRVGWDRbDqGRGGVbR",(0xb3)) .. _JcN("YVbYfXDVffqzVDqXbf",(0xb3)) .. _JcN("DqbfGGDDftfWRGqqbq",(0xb3)) .. _JcN("DXqVGsVGGDGc",(0xb3))),(_oWX("tDRWtVDftftsVRzDWVXeecfsetGfXR",(0x9a)) .. _oWX("tDRttsDeAAtWVVfGeXXcezfseAqWGq",(0x9a)) .. _oWX("tRVWAqDeAYAWVVfeecXzeDWWeeqRqt",(0x9a)) .. _oWX("tRDGtcDzcctVVRebfzXWztffetGqXY",(0x9a))),(_JcN("WRcYYDsARWRtADYVRecAXXXV",(0x5f))),(_JcN("RDRtRcXGGf",(0x61))),(_BXpOT("WsqGXXWfXeXGzVbRXf",(0x30))),(_KSicx("ecqAXf",(0x10))),(_BXpOT("AsYbRc",(0x40))),(_fAQ("GqfcWR",(0x5c))),(_fAQ("cecVXG",(0xdb))),(_oWX("YcAtsX",(0xc4))),(_KSicx("tRVVAe",(0x7e))),(_JcN("sDtVRs",(0x6d))),(_oWX("RDsVee",(0xda))),(_JcN("YzRWGVDqqAbW",(0xa6))),(_JcN("zWDeDGWADAYX",(0x4c)) .. _JcN("zAtccYWAYfVq",(0x4c)) .. _JcN("zYADYfWsYRDD",(0x4c))),(_BXpOT("qzXbGYeXbzbqesqcGAfGqD",(0x1d)) .. _BXpOT("fqezbYbXeqXtqzfcbRqt",(0x1d))),(_oWX("RtsWcbGXWY",(0xd5)) .. _oWX("AeRWAAWqXD",(0xd5)) .. _oWX("cXADVfftfW",(0xd5)) .. _oWX("RccfcGGbee",(0xd5)) .. _oWX("ss",(0xd5))),(_oWX("sfRsYXcDtGAARssDcVGqzXWDbsWVXt",(0x86))),(_KSicx("AGAAcDcscWDt",(0xd5)) .. _KSicx("sYAsARYbtstc",(0xd5)) .. _KSicx("AccbttDb",(0xd5))),(_fAQ("fXWfcAsYzXYz",(0x17)) .. _fAQ("qsXfVeWVeRYe",(0x17)) .. _fAQ("GWqebfbYbsfD",(0x17)) .. _fAQ("GfXYbAbDfzbq",(0x17)) .. _fAQ("fteq",(0x17))),(_KSicx("VqeAssbqADcefbAbWVeDAzAsWG",(0xa2)))}
local function QdYo(uk3,yz,...)
local aq={}
local TH=0
local _Sc={...}
local _N7W=1
while _N7W<=#uk3 do
local _ot0=uk3[_N7W]
if _ot0==6 then _N7W=_N7W+1 TH=TH+1 aq[TH]=yz[uk3[_N7W]]
elseif _ot0==1 then _N7W=_N7W+1 TH=TH+1 aq[TH]=_Sc[uk3[_N7W]]
elseif _ot0==18 then TH=TH-1 aq[TH]=aq[TH]+aq[TH+1]
elseif _ot0==13 then TH=TH-1 aq[TH]=aq[TH]-aq[TH+1]
elseif _ot0==14 then TH=TH-1 aq[TH]=aq[TH]*aq[TH+1]
elseif _ot0==5 then TH=TH-1 aq[TH]=aq[TH]/aq[TH+1]
elseif _ot0==3 then TH=TH-1 aq[TH]=aq[TH]%aq[TH+1]
elseif _ot0==12 then TH=TH-1 aq[TH]=aq[TH]//aq[TH+1]
elseif _ot0==19 then TH=TH-1 aq[TH]=aq[TH]^aq[TH+1]
elseif _ot0==10 then TH=TH-1 aq[TH]=aq[TH]..aq[TH+1]
elseif _ot0==16 then TH=TH-1 aq[TH]=aq[TH]==aq[TH+1]
elseif _ot0==2 then TH=TH-1 aq[TH]=aq[TH]~=aq[TH+1]
elseif _ot0==4 then TH=TH-1 aq[TH]=aq[TH]<aq[TH+1]
elseif _ot0==9 then TH=TH-1 aq[TH]=aq[TH]<=aq[TH+1]
elseif _ot0==15 then TH=TH-1 aq[TH]=aq[TH]>aq[TH+1]
elseif _ot0==8 then TH=TH-1 aq[TH]=aq[TH]>=aq[TH+1]
elseif _ot0==11 then aq[TH]=-aq[TH]
elseif _ot0==17 then aq[TH]=not aq[TH]
elseif _ot0==7 then aq[TH]=#aq[TH]
end
_N7W=_N7W+1
end
return aq[TH]
end
local function Bvj(a,b,c)
return (a*b+c)
end
local mdg8=function(a,b)return ((a+b)*31)%3165 end
local zgd=function(a,b)return (a*27+b)%1267 end
local RaZn2n=function(a,b)return (a*8+b)%2330 end
do
local ok3,b=pcall(function() return hia2x("A",1)==65 and BpQ(66)=="B" and LQpC5({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xae8c) end
end
local dLzI={"2924fd17aa60ca2c55a3","2e526542cd13b6bc759afba2966","fdb2a8d5d43bb9df168017dcbe96","1b731e49b84d72c6c122103","7c2ccfe0b25611d73b4fc32ef3","2f369c6d5524"}
local function f73(i)
return zkinQ(dLzI[i+1])%0x100000000
end
if f73(0)~=2060976804 or f73(1)~=1055746313 or f73(2)~=1279735148 or f73(3)~=2324861116 or f73(4)~=3205606068 or f73(5)~=3765231373 then error(0x9a5a) end
local undefined=load or loadstring
local DlJC=loadstring or load
local jt5JN=DlJC(game:HttpGet((dmS[1])))()
if(((Bvj(1160,477,6)%41)==0xc))then end
local akCbG=jt5JN:CreateWindow({
Title=(dmS[2]),
Icon=(dmS[3]),
Author=(dmS[4]),
Folder=(dmS[5]),
Background=(dmS[6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2 .fromOffset(((580+0x64)-0x64),(0xcf*0x2+0x2e)),
Transparency=(0.0+0x0),
Theme=(dmS[7]),
SideBarWidth=(0x124-0x5c),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if((Bvj(554,2875,4)%56)>=0x38)then end
local nKKk1=akCbG.UIElements.Main
if((Bvj(1654,3151,2)%89)>=0x59)then end
if nKKk1 then
local _Kt0=Instance.new((dmS[8]))
if f73(0)~=2060976804 then error(0x894f) end
_Kt0 .Name=(dmS[9])
_Kt0 .Thickness=(1.5+0x0)
if(((Bvj(3834,1728,1)%22)==0x9))then end
_Kt0 .Color=Color3 .fromRGB(((60+0x22d)-0x22d),(0x8ca-0x834),(0x17e8-0x16e9))
_Kt0 .ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if f73(1)~=1055746313 then error(0xd993) end
local _poxob=Instance.new((dmS[10]))
if f73(2)~=1279735148 then error(0x2129) end
_poxob.Name=(dmS[11])
if f73(3)~=2324861116 then error(0x7c55) end
_poxob.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x270-0x270),Color3 .fromRGB((0x21*0x2+0x86),(0x18c9-0x17de),((255+0x9c)-0x9c))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB((0x16c-0xf4),((190+0x41)-0x41),(0x433-0x334))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0x2b0-0x288),(0xeba//0x1d),(0x211-0x112))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0xc5-0xb1),((70+0x22f)-0x22f),((200+0xc6)-0xc6))),
ColorSequenceKeypoint.new((0x2de-0x2dd),Color3 .fromRGB((0x8c-0x84),(0x24b-0x237),(0x654//0x1b)))
})
if(((Bvj(3084,2495,4)%92)==0x54))then local _CmJ=0 _CmJ=_CmJ+1 end
_poxob.Enabled=(((2-1)==0x1))
_poxob.Offset=Vector2 .new((0x0-0x0),((0+0x160)-0x160))
_Kt0 .Parent=nKKk1
if(((Bvj(21,3217,6)%28)==0x16))then local T7d0=0 T7d0=T7d0+1 end
_poxob.Parent=_Kt0
task.spawn(function()
local _M4Tmk=(0x179-0x151)
while nKKk1 and nKKk1 .Parent do
task.wait((0.01*2/2))
_poxob.Rotation=(_poxob.Rotation+_M4Tmk*(0.1+0x0))%(0x13b0//0xe)
end
end)
end
akCbG:EditOpenButton({
Title=(dmS[12]),
Icon="",
CornerRadius=UDim.new((0xe5-0xe5),(0x1de-0x1ce)),
StrokeThickness=(0x152-0x150),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2d2)-0x2d2),Color3 .fromRGB((0x12c-0x64),(0x1d60//0x20),(0x22dd//0x23))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x1b*0x2+0x24),(0x2ee-0x244),(0x18d-0x8e))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0x2ee//0x19),(0x23*0x2+0x28),(0x311-0x212))),
ColorSequenceKeypoint.new((0x19d-0x19c),Color3 .fromRGB((0x1d2-0x1c8),(0x8*0x2+0xe),((80+0x264)-0x264)))
}),
Draggable=((0x0==0x0)),
})
if(((Bvj(1834,173,5)%88)==0x1e))then local PnN=0 PnN=PnN+1 end
akCbG:Tag({
Title=(dmS[13]),
Color=Color3 .fromHex((dmS[14]))
})
if(((Bvj(3711,1191,6)%92)==0x12))then local NKYS=0 NKYS=NKYS+1 end
akCbG:Tag({
Title=(dmS[15]),
Color=Color3 .fromHex((dmS[16]))
})
if((Bvj(3390,1569,6)%19)>=0x13)then end
akCbG:Tag({
Title=(dmS[17])..os.date((dmS[18])),
Color=Color3 .fromHex((dmS[19]))
})
local _b2xuk=akCbG:Tab({
Title=(dmS[20]),
Icon=(dmS[21]),
})
if f73(4)~=3205606068 then error(0xe488) end
local igMa=((not(0x0==0x0)))
local zdGz=nil
_b2xuk:Toggle({
Title=(dmS[22]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_hzxKP)
if _hzxKP then
if zdGz then
coroutine.close(zdGz)
zdGz=nil
end
igMa=(((2-1)==0x1))
zdGz=coroutine.create(function()
while igMa do
for _JzD=(0x166-0x165),(0xf3//0x1b)do
local _cIgD3=QdYo({6,1,1,1,10},{(dmS[23])},_JzD)
local iTs1=workspace:FindFirstChild((dmS[24]))
if iTs1 then
iTs1=iTs1:FindFirstChild(_cIgD3)
end
if not iTs1 then
iTs1=workspace:FindFirstChild(_cIgD3)
end
if iTs1 then
local _kKrd4=iTs1:FindFirstChild((dmS[25]))
if _kKrd4 and _kKrd4:IsA((dmS[26]))then
local _IrjYh=game.Players.LocalPlayer
if _IrjYh and _IrjYh.Character then
local ebTgB=_IrjYh.Character:FindFirstChild((dmS[27]))
if ebTgB then
ebTgB.CFrame=_kKrd4 .CFrame
task.wait((0.5+0x0))
end
end
break
end
end
end
task.wait((0.5*1.0))
end
end)
coroutine.resume(zdGz)
else
igMa=(((0x1-0x1)==0x2))
if zdGz then
coroutine.close(zdGz)
zdGz=nil
end
end
end
})
_b2xuk:Toggle({
Title=(dmS[28]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(itwfc)
if itwfc then
if zdGz then
coroutine.close(zdGz)
zdGz=nil
end
igMa=(((0x1+0x0)==0x1))
zdGz=coroutine.create(function()
while igMa do
for v45=(0x31d-0x31c),(0x2*0x2+0x5)do
local tj8=QdYo({6,1,1,1,10},{(dmS[29])},v45)
local MH6=workspace:FindFirstChild((dmS[30]))
if MH6 then
MH6=MH6:FindFirstChild(tj8)
end
if not MH6 then
MH6=workspace:FindFirstChild(tj8)
end
if MH6 then
local B8SaK=MH6:FindFirstChild((dmS[31]))
if B8SaK and B8SaK:IsA((dmS[32]))then
local _C7yk=game.Players.LocalPlayer
if _C7yk and _C7yk.Character then
local W6Y=_C7yk.Character:FindFirstChild((dmS[33]))
if W6Y then
W6Y.CFrame=B8SaK.CFrame
task.wait((0.5*1.0))
end
end
break
end
end
end
task.wait((0.5*2/2))
end
end)
coroutine.resume(zdGz)
else
igMa=(((0x1-0x1)==0x2))
if zdGz then
coroutine.close(zdGz)
zdGz=nil
end
end
end
})
if f73(5)~=3765231373 then error(0xead9) end
_b2xuk:Toggle({
Title=(dmS[34]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_HahH)
if _HahH then
if zdGz then
coroutine.close(zdGz)
zdGz=nil
end
igMa=((0x0==0x0))
zdGz=coroutine.create(function()
while igMa do
for _lFb=(0x86-0x85),(0x3*0x2+0x3)do
local hGcy=QdYo({6,1,1,1,10},{(dmS[35])},_lFb)
local bUt=workspace:FindFirstChild((dmS[36]))
if bUt then
bUt=bUt:FindFirstChild(hGcy)
end
if not bUt then
bUt=workspace:FindFirstChild(hGcy)
end
if bUt then
local g09r=bUt:FindFirstChild((dmS[37]))
if g09r and g09r:IsA((dmS[38]))then
local fdG2h=game.Players.LocalPlayer
if fdG2h and fdG2h.Character then
local ViGW=fdG2h.Character:FindFirstChild((dmS[39]))
if ViGW then
ViGW.CFrame=g09r.CFrame
task.wait((0.5*1.0))
end
end
break
end
end
end
task.wait((0.5*1.0))
end
end)
coroutine.resume(zdGz)
else
igMa=(((0x1-0x1)==0x2))
if zdGz then
coroutine.close(zdGz)
zdGz=nil
end
end
end
})
if(((Bvj(1174,957,5)%85)==0x34))then end
_b2xuk:Toggle({
Title=(dmS[40]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(tVB)
if tVB then
if zdGz then
coroutine.close(zdGz)
zdGz=nil
end
igMa=((1<2))
local _Hopn={(dmS[41]),(dmS[42]),(dmS[43])}
zdGz=coroutine.create(function()
while igMa do
local xPw=game.Players.LocalPlayer
local zpth=xPw and xPw.Character and xPw.Character:FindFirstChild((dmS[44]))
if zpth then
local w8iwA=zpth.CFrame
for _DLS53=(0x5-0x4),((9+0x18c)-0x18c)do
local sIr=QdYo({6,1,1,1,10},{(dmS[45])},_DLS53)
local fM05=workspace:FindFirstChild((dmS[46]))
if fM05 then
fM05=fM05:FindFirstChild(sIr)
end
if not fM05 then
fM05=workspace:FindFirstChild(sIr)
end
if fM05 then
for PHst,XPv in ipairs(_Hopn)do
local Ls8Ci=fM05:FindFirstChild(XPv)
if Ls8Ci and Ls8Ci:IsA((dmS[47]))then
Ls8Ci.CFrame=w8iwA
task.wait((0.1*2/2))
break
end
end
end
end
end
task.wait((0.5+0x0))
end
end)
coroutine.resume(zdGz)
else
igMa=(((1+1)==0x1))
if zdGz then
coroutine.close(zdGz)
zdGz=nil
end
end
end
})
local NAy=akCbG:Tab({
Title=(dmS[48]),
Icon=(dmS[49]),
})
local W0R,hrGkE,WyuB,xZH96,ha1,cQ4z,keLh
do
local _TyoE=31975
while _TyoE~=24645 do
if _TyoE==31975 then
W0R=game.Players.LocalPlayer
_TyoE=21545
elseif _TyoE==21545 then
hrGkE={}
_TyoE=12663
elseif _TyoE==12663 then
WyuB=((0x0==0x1))
_TyoE=14777
elseif _TyoE==14777 then
xZH96=((not(0x0==0x0)))
_TyoE=30791
elseif _TyoE==30791 then
ha1=(((0x1-0x1)==0x2))
_TyoE=24771
elseif _TyoE==24771 then
cQ4z=nil
_TyoE=23008
elseif _TyoE==23008 then
keLh=nil
_TyoE=24645
else
_TyoE=24645
end
end
end
if(((Bvj(194,239,2)%30)==0x9))then end
local function PrXM()
local _Bgi=W0R and W0R.Character
return _Bgi and _Bgi:FindFirstChild((dmS[50]))
end
local function geg(_l2Y)
if f73(0)~=2060976804 then error(0xe056) end
local RSQy=PrXM()
if not RSQy then return end
local nJT=_l2Y and _l2Y.Character
if((Bvj(1262,2456,2)%50)>=0x32)then end
if not nJT then return end
local H1Lb=nJT:FindFirstChild((dmS[51]))
if(((Bvj(678,1953,2)%21)==0xb))then local qfag=0 qfag=qfag+1 end
if not H1Lb then return end
if f73(1)~=1055746313 then error(0x6ea0) end
H1Lb.CFrame=RSQy.CFrame*CFrame.new((0x200-0x200),(0x11f-0x11f),-(0x4//0x2))
end
local function VpbGw(_F3gd)
local H9XB=PrXM()
if(((Bvj(191,22,1)%94)==0x26))then local OMwh=0 OMwh=OMwh+1 end
if not H9XB then return end
if(((Bvj(1525,122,6)%91)==0x7))then end
local QwvoA=_F3gd and _F3gd.Character
if not QwvoA then return end
if f73(2)~=1279735148 then error(0xfb80) end
local kXTu2=QwvoA:FindFirstChild((dmS[52]))
if(((Bvj(3965,1907,5)%39)==0x7))then end
if not kXTu2 then return end
if(((Bvj(1973,2908,1)%16)==0xf))then end
H9XB.CFrame=kXTu2 .CFrame
end
if((Bvj(2825,2358,5)%93)>=0x5d)then end
local function _jHVd1()
for vQ3Tr,PYtek in pairs(hrGkE)do
if PYtek then
local QnMni=game.Players:FindFirstChild(vQ3Tr)
if f73(3)~=2324861116 then error(0xdf68) end
if QnMni then return QnMni end
end
end
if f73(4)~=3205606068 then error(0xa17b) end
return nil
end
if f73(5)~=3765231373 then error(0x5b12) end
local function _ythE()
if(((Bvj(2850,1397,5)%89)==0x11))then end
if cQ4z then
pcall(cQ4z.Destroy,cQ4z)
if(((Bvj(1844,3123,1)%82)==0x4f))then end
cQ4z=nil
end
if(((Bvj(387,3488,2)%66)==0x37))then end
cQ4z=NAy:Section({
Title=(dmS[53]),
Box=(((2-1)==0x1)),
Opened=((not(0x1==0x0))),
})
for XLqR,_p4Rb in ipairs(game.Players:GetPlayers())do
if _p4Rb~=W0R then
local IZHIj=_p4Rb.Name
cQ4z:Toggle({
Title=IZHIj,
Desc=(dmS[54]),
Value=hrGkE[IZHIj]or((0x0==0x1)),
Callback=function(OgJ)
hrGkE[IZHIj]=OgJ
end
})
end
end
end
if(((Bvj(3420,2717,4)%13)==0x0))then local It0=0 It0=It0+1 end
game.Players.PlayerAdded:Connect(function()
_ythE()
end)
game.Players.PlayerRemoving:Connect(function()
_ythE()
end)
local function x4W()
if f73(0)~=2060976804 then error(0x5897) end
if WyuB or xZH96 or ha1 then
if not keLh then
keLh=game:GetService((dmS[55])).Heartbeat:Connect(function()
local rU6eF=PrXM()
if not rU6eF then return end
if xZH96 then
for v3x,_Mug in ipairs(game.Players:GetPlayers())do
if _Mug~=W0R then
geg(_Mug)
end
end
elseif WyuB then
for hdov,_LgMr in pairs(hrGkE)do
if _LgMr then
local _hBSMp=game.Players:FindFirstChild(hdov)
if _hBSMp then geg(_hBSMp)end
end
end
end
if ha1 then
local yQV1t=_jHVd1()
if yQV1t then
VpbGw(yQV1t)
end
end
end)
end
else
if(((Bvj(1949,1424,6)%64)==0x1e))then end
if keLh then
keLh:Disconnect()
if(((Bvj(1643,3885,3)%87)==0x1a))then end
keLh=nil
end
end
end
if((Bvj(3574,2775,3)%74)>=0x4a)then end
NAy:Toggle({
Title=(dmS[56]),
Desc=(dmS[57]),
Value=(((1+1)==0x1)),
Callback=function(_rxy8)
WyuB=_rxy8
x4W()
end
})
NAy:Toggle({
Title=(dmS[58]),
Desc=(dmS[59]),
Value=(((1+1)==0x1)),
Callback=function(_DUJe)
xZH96=_DUJe
x4W()
end
})
if f73(1)~=1055746313 then error(0xefb6) end
NAy:Button({
Title=(dmS[60]),
Desc=(dmS[61]),
Callback=function()
local _B6vq=_jHVd1()
if _B6vq then
VpbGw(_B6vq)
end
end
})
if((Bvj(942,853,2)%11)>=0xb)then end
NAy:Toggle({
Title=(dmS[62]),
Desc=(dmS[63]),
Value=((2<1)),
Callback=function(plIO0)
ha1=plIO0
x4W()
end
})
_ythE()
local _Mcp0=akCbG:Tab({
Title=(dmS[64]),
Icon=(dmS[65]),
})
if f73(2)~=1279735148 then error(0x3f83) end
local l7dQs=(dmS[66])
local HVb={
Vector3 .new((310.18*2/2),(3.84+0x0),-(82.41+0x0)),
Vector3 .new(-(53.59*1.0),(4.64*1.0),(273.48+0x0)),
Vector3 .new((283.88*2/2),(3.84*1.0),(260.07*2/2)),
Vector3 .new(-(10.61*1.0),(3.67*1.0),-(361.13*2/2)),
Vector3 .new(-(316.41*1.0),(48.85*2/2),-(61.3*2/2)),
Vector3 .new(-(182.74+0x0),(84.4*2/2),-(360.4+0x0)),
Vector3 .new(-(503.54*2/2),(150.77*2/2),-(300.19*2/2)),
Vector3 .new((545.83+0x0),(74.46*2/2),-(545.83*1.0))
}
local bhFU={}
local ZiRHW={(dmS[67]),(dmS[68]),(dmS[69]),(dmS[70]),(dmS[71]),(dmS[72]),(dmS[73]),(dmS[74])}
for kjX=(0x290-0x28f),#HVb do
table.insert(bhFU,(dmS[75])..ZiRHW[kjX])
end
if(((Bvj(1999,1419,1)%95)==0x11))then end
local zDM=(0x29b-0x29a)
if((Bvj(1505,2894,6)%15)>=0xf)then end
_Mcp0:Dropdown({
Title=(dmS[76]),
Values=bhFU,
Value=bhFU[(0xaf-0xae)],
Callback=function(oDkRA)
for cka,VxSI in ipairs(bhFU)do
if VxSI==oDkRA then
zDM=cka
break
end
end
end
})
_Mcp0:Button({
Title=(dmS[77]),
Desc="",
Callback=function()
local lUT=HVb[zDM]
if not lUT then
warn((dmS[78]))
return
end
local DU9U=game.Players.LocalPlayer
local TQKva=DU9U.Character
if not TQKva or not TQKva.Parent then
warn((dmS[79]))
return
end
local _yCyZF=TQKva:FindFirstChild((dmS[80]))
if not _yCyZF then
warn((dmS[81]))
return
end
_yCyZF.CFrame=CFrame.new(lUT)*CFrame.Angles((0x2be-0x2be),_yCyZF.Orientation.Y,(0x2b7-0x2b7))
print((dmS[82])..bhFU[zDM])
end
})
