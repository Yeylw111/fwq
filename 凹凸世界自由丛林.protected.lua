--[[ This file is protected by ylw ]]
local Bfb,_EY6,X7mH=string.byte,string.char,table.concat
local IVo=(function()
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
local function _l36(s)
local h=0
for i=1,#s do h=(h*131+Bfb(s,i))%0x100000000 end
return h%0x100000000
end
local _zwVI={}
do local t="VeGWAbtsqfcYXRzD" for i=1,#t do _zwVI[Bfb(t,i)]=i-1 end end
local _FUbY={}
local function P62tE(s,k)
local c=_FUbY[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_EY6(IVo(_zwVI[Bfb(s,i*2-1)]*16+_zwVI[Bfb(s,i*2)],(k+i*13)%256)) end
c=X7mH(o)
_FUbY[k..":"..s]=c
return c
end
local _icz2f={}
local function FWs(s,k)
local c=_icz2f[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_EY6((_zwVI[Bfb(s,i*2-1)]*16+_zwVI[Bfb(s,i*2)]-(k+j*7)%256)%256) end
c=X7mH(o)
_icz2f[k..":"..s]=c
return c
end
local UbRnD={}
local function fI6x(s,k)
local c=UbRnD[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=IVo(_zwVI[Bfb(s,i*2-1)]*16+_zwVI[Bfb(s,i*2)],(k*j)%256) o[j]=_EY6((t%16)*16+(t-t%16)//16) end
c=X7mH(o)
UbRnD[k..":"..s]=c
return c
end
local lfxl7={}
local function vDA(s,k)
local c=lfxl7[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_EY6((_zwVI[Bfb(s,i*2-1)]*16+_zwVI[Bfb(s,i*2)]+(k+i*5)%256)%256) end
c=X7mH(o)
lfxl7[k..":"..s]=c
return c
end
local f53w2={}
local function f74(s,k)
local c=f53w2[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_EY6(IVo(_zwVI[Bfb(s,i*2-1)]*16+_zwVI[Bfb(s,i*2)],(k*2+i*3)%256)) end
c=X7mH(o)
f53w2[k..":"..s]=c
return c
end
local _FuW={}
local function phF(s,k)
local c=_FuW[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_zwVI[Bfb(s,i*2-1)]*16+_zwVI[Bfb(s,i*2)] o[j]=_EY6((255-((e-(k+j*9)%256))%256)) end
c=X7mH(o)
_FuW[k..":"..s]=c
return c
end
local _Qust={(vDA("efGVeYeGeVRGXGYRDYzbDtcqRXRfRDXzRtYzXXXbYGYcct",(0x4a)) .. vDA("GVeceYVsVYVXXeDeDqDeczRWRczfRsRRfGqRqqqescssYb",(0x4a)) .. vDA("eteGecReVbDRDADGDXYWzXRYRzRzfcRWXGXbXbqVXeXVYs",(0x4a))),(P62tE("eWVfeVzVYWDfXq",(0x52))),(f74("WXWDGcGV",(0x23))),(phF("fqfcqARAsGqV",(0xda))),(f74("RsDYXqXGqsDWXq",(0xcc))),(fI6x("VbetWtsbYAfDzDDRDRsfRDYqbfXtRWbAzAsGsGzVXeVcXYRfqXDYscWfWf",(0xbf)) .. fI6x("DbfGWWYVWeecXDDXYRWcRDbfzfzttsDAAeXWbWGVfVVcAztXfXVzXYtqGf",(0xbf)) .. fI6x("bWqVcVVcYcAffqYDtzzRWXcWWGeeGVqsGtqWDezzXDYXbRqYXYWqAc",(0xbf))),(FWs("DRDRzbXe",(0x76))),(fI6x("czzDAXWXWYzqccXc",(0x9f))),(FWs("GqGsGAGVeYDWDzVsDsXt",(0x7d))),(P62tE("eDezGWVWeDzDDeXVRXXY",(0x3d))),(FWs("csfcqcqssYsesYAftVtfbfGq",(0xdf))),(phF("cWctRtqssYstqt",(0xca))),(vDA("fzWsARfe",(0x43)) .. vDA("tqbbfWAR",(0x43)) .. vDA("bDfqbXbD",(0x43)) .. vDA("fztYttfV",(0x43)) .. vDA("AtbX",(0x43))),(phF("ffsDqstRsbbYsb",(0x90))),(P62tE("eqRcXYzVqWDAWq",(0x25)) .. P62tE("RtqsRcYzDWDDtq",(0x25)) .. P62tE("YbfbcYXRRsfsWq",(0x25)) .. P62tE("cfRfRGXz",(0x25))),(FWs("RcRWzGRYRAXRcW",(0x79))),(FWs("YAXsWcetteGsVeAfzfRzWWRcDRez",(0x32))),(P62tE("fWfcDRDqqsRcGesb",(0xa9))),(f74("qtfVfXzRDADeDb",(0x51))),(vDA("AtzWeVWsRAVV",(0x9a)) .. vDA("AbeAzRWfzGRA",(0x9a)) .. vDA("AfzWVeWfzeDf",(0x9a)) .. vDA("AsDDVbWqzYRD",(0x9a))),(f74("GRWRWfGX",(0xa6))),(phF("XzDWeWYV",(0x90)) .. phF("GcXAVYVf",(0x90)) .. phF("GcVzYYeq",(0x90)) .. phF("XRGbDzYV",(0x90)) .. phF("DWVD",(0x90))),(vDA("cfYsYRYAcX",(0xa4)) .. vDA("YcYWXecRcs",(0xa4)) .. vDA("ccXtYXYccA",(0xa4)) .. vDA("YzYs",(0xa4))),(f74("YWfAqtqtqcfeqe",(0xf0))),(P62tE("RGzqDsXqXVcAqYcRqRfYst",(0x73))),(FWs("GXGqGAeDeGVXRf",(0x8f)) .. FWs("GbGVeWezesVGzW",(0x8f)) .. FWs("GtefVfeWRY",(0x8f))),(P62tE("DDccqtRYXAXzqRReDztfeeVGbAbVAz",(0xa))),(FWs("WYWqGtVX",(0xb3)) .. FWs("AWGfGAGW",(0xb3)) .. FWs("AWeYGbeD",(0xb3)) .. FWs("WtGfWWGf",(0xb3)) .. FWs("eD",(0xb3))),(f74("eYWXWzWzWGWfGf",(0xa4))),(fI6x("XtYqtRsDceqAzqscYDeVVt",(0x23))),(vDA("cbXXXtXsXVYqYVqXfDcq",(0x99)) .. vDA("RbYzYDYqfWYDcfcRcz",(0x99)))}
local function mV40o(a,b,c)
return (a*b+c)
end
local CooRXv=function(a,b)return (a*21+b)%2132 end
local gRkCiT=function(a,b)return (a*39+b)%1810 end
local _aLAV=function(a,b)return ((a+b)*95)%3064 end
do
local ok3,b=pcall(function() return Bfb("A",1)==65 and _EY6(66)=="B" and X7mH({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x4a16) end
end
local jyzwA={"25a5ad3de2d75a58f4f0ec7a","8dfc54324064a7","62b9e109f754b6d16","393634bea4d0cecc6bf","6dc79359a9914e9c5bb","8f5312aec001c9cac1e63aed6"}
local function Yi6(i)
return _l36(jyzwA[i+1])%0x100000000
end
if Yi6(0)~=889740106 or Yi6(1)~=569415003 or Yi6(2)~=3849455633 or Yi6(3)~=3928600532 or Yi6(4)~=2898344910 or Yi6(5)~=3936050259 then error(0x5931) end
local undefined=load or loadstring
local yMb=loadstring or load
local _akgod=yMb(game:HttpGet((_Qust[1])))()
if Yi6(0)~=889740106 then error(0x916a) end
local _TAdt=_akgod:CreateWindow({
Title=(_Qust[2]),
Icon=(_Qust[3]),
Author=(_Qust[4]),
Folder=(_Qust[5]),
Background=(_Qust[6]),
Transparent=(((2-1)==0x1)),
Size=UDim2 .fromOffset(((580+0x2d4)-0x2d4),(0x87*0x2+0xbe)),
Transparency=(0.0+0x0),
Theme=(_Qust[7]),
SideBarWidth=((200+0x2b8)-0x2b8),
ScrollBarEnabled=((1<2)),
})
local kIb0m=_TAdt.UIElements.Main
if(((mV40o(2313,1347,6)%40)==0x22))then local lcpD=0 lcpD=lcpD+1 end
if kIb0m then
local C1H=Instance.new((_Qust[8]))
C1H.Name=(_Qust[9])
C1H.Thickness=(1.5*1.0)
C1H.Color=Color3 .fromRGB((0x8*0x2+0x2c),(0x13ec-0x1356),(0x51*0x2+0x5d))
if Yi6(1)~=569415003 then error(0x1bb4) end
C1H.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _FTch=Instance.new((_Qust[10]))
if(((mV40o(966,1979,3)%34)==0x14))then end
_FTch.Name=(_Qust[11])
if Yi6(2)~=3849455633 then error(0x7f21) end
_FTch.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x1c)-0x1c),Color3 .fromRGB(((200+0x369)-0x369),(0x8*0x2+0xdb),(0xff0//0x10))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0x390-0x318),((190+0x313)-0x313),(0x206-0x107))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0x168//0x9),(0x1a7-0x125),(0x19e6//0x1a))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x36d-0x359),(0x15*0x2+0x1c),(0x9*0x2+0xb6))),
ColorSequenceKeypoint.new((0x14-0x13),Color3 .fromRGB((0x30-0x28),(0xfa-0xe6),(0x29a-0x25e)))
})
if(((mV40o(3787,3887,1)%52)==0x5))then local _Lhsn=0 _Lhsn=_Lhsn+1 end
_FTch.Enabled=(((2-1)==0x1))
_FTch.Offset=Vector2 .new((0x0-0x0),((0+0x1f5)-0x1f5))
if(((mV40o(3936,1376,2)%44)==0x19))then end
C1H.Parent=kIb0m
if(((mV40o(725,2712,4)%82)==0x23))then end
_FTch.Parent=C1H
if(((mV40o(874,2136,6)%85)==0x2f))then end
task.spawn(function()
local sHA=(0x2d0//0x12)
while kIb0m and kIb0m.Parent do
task.wait((0.01*1.0))
_FTch.Rotation=(_FTch.Rotation+sHA*(0.1*1.0))%(0x62*0x2+0xa4)
end
end)
end
_TAdt:EditOpenButton({
Title=(_Qust[12]),
Icon="",
CornerRadius=UDim.new(((0+0x30a)-0x30a),(0x1c0//0x1c)),
StrokeThickness=(0x1bf-0x1bd),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x640//0x8),(0x23cd//0x27),((255+0x6)-0x6))),
ColorSequenceKeypoint.new((0.45*2/2),Color3 .fromRGB((0xd02-0xca8),(0x1342-0x1298),(0x187-0x88))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0x37a-0x35c),((110+0x1ef)-0x1ef),(0x254-0x155))),
ColorSequenceKeypoint.new((0x3-0x2),Color3 .fromRGB(((10+0x320)-0x320),((30+0x18c)-0x18c),(0x254-0x204)))
}),
Draggable=((0x0==0x0)),
})
if Yi6(3)~=3928600532 then error(0xdfcc) end
_TAdt:Tag({
Title=(_Qust[13]),
Color=Color3 .fromHex((_Qust[14]))
})
if Yi6(4)~=2898344910 then error(0x66e5) end
_TAdt:Tag({
Title=(_Qust[15]),
Color=Color3 .fromHex((_Qust[16]))
})
if((mV40o(3282,691,1)%90)>=0x5a)then end
_TAdt:Tag({
Title=(_Qust[17])..os.date((_Qust[18])),
Color=Color3 .fromHex((_Qust[19]))
})
if Yi6(5)~=3936050259 then error(0xec9f) end
local gkf=_TAdt:Tab({
Title=(_Qust[20]),
Icon=(_Qust[21])
})
local _HRX=nil
if(((mV40o(493,3828,5)%34)==0x4))then local _l6I=0 _l6I=_l6I+1 end
_HRX=gkf:Toggle({
Title=(_Qust[22]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(_JCtUC)
if _JCtUC then
local TiI=game:GetService((_Qust[23])):WaitForChild((_Qust[24]),(0x2*0x2+0x1))
if not TiI then return end
TiI=TiI:WaitForChild((_Qust[25]),((5+0x132)-0x132))
if not TiI then return end
TiI=TiI:WaitForChild((_Qust[26]),(0x102-0xfd))
if not TiI then return end
for j5YD=(0x34c-0x34b),(0x1d3-0x1cf)do
local _JGREN={(0x14e-0x14c),{((2+0x122)-0x122),j5YD}}
pcall(function()TiI:FireServer(unpack(_JGREN))end)
end
if _HRX then
_HRX:SetValue((((0x1-0x1)==0x2)))
end
end
end
})
local IzX=nil
gkf:Toggle({
Title=(_Qust[27]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(bEZmY)
if IzX then
task.cancel(IzX)
IzX=nil
end
if bEZmY then
IzX=task.spawn(function()
local Fq3c=game:GetService((_Qust[28])):WaitForChild((_Qust[29]),(0x96-0x91))
if not Fq3c then return end
Fq3c=Fq3c:WaitForChild((_Qust[30]),(0xa0//0x20))
if not Fq3c then return end
Fq3c=Fq3c:WaitForChild((_Qust[31]),(0x32-0x2d))
if not Fq3c then return end
local GmlqW={(0x34-0x32),{(0xdb-0xda),(0x37f-0x37e),(0x1a4//0x1c)}}
while bEZmY do
pcall(function()Fq3c:FireServer(unpack(GmlqW))end)
task.wait((0.1*1.0))
end
end)
end
end
})
