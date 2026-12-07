--[[ This file is protected by ylw ]]
local fKpL,Ti4,_CC1k=string.byte,string.char,table.concat
local _Qlo=(function()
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
local function MpmS1(s)
local h=0
for i=1,#s do h=(h*131+fKpL(s,i))%0x100000000 end
return h%0x100000000
end
local hnWFL={}
do local t="XzqsWceDtVbAYfRG" for i=1,#t do hnWFL[fKpL(t,i)]=i-1 end end
local _vCO5={}
local function jNTQ2(s,k)
local c=_vCO5[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=Ti4(_Qlo(hnWFL[fKpL(s,i*2-1)]*16+hnWFL[fKpL(s,i*2)],(k+i*13)%256)) end
c=_CC1k(o)
_vCO5[k..":"..s]=c
return c
end
local _dSXly={}
local function _PjV5P(s,k)
local c=_dSXly[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=Ti4((hnWFL[fKpL(s,i*2-1)]*16+hnWFL[fKpL(s,i*2)]-(k+j*7)%256)%256) end
c=_CC1k(o)
_dSXly[k..":"..s]=c
return c
end
local nYk9={}
local function _p3mf(s,k)
local c=nYk9[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_Qlo(hnWFL[fKpL(s,i*2-1)]*16+hnWFL[fKpL(s,i*2)],(k*j)%256) o[j]=Ti4((t%16)*16+(t-t%16)//16) end
c=_CC1k(o)
nYk9[k..":"..s]=c
return c
end
local By0H={}
local function XflQ(s,k)
local c=By0H[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=Ti4((hnWFL[fKpL(s,i*2-1)]*16+hnWFL[fKpL(s,i*2)]+(k+i*5)%256)%256) end
c=_CC1k(o)
By0H[k..":"..s]=c
return c
end
local _RRHg={}
local function BPWNY(s,k)
local c=_RRHg[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=Ti4(_Qlo(hnWFL[fKpL(s,i*2-1)]*16+hnWFL[fKpL(s,i*2)],(k*2+i*3)%256)) end
c=_CC1k(o)
_RRHg[k..":"..s]=c
return c
end
local _yjdp8={}
local function fyf(s,k)
local c=_yjdp8[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=hnWFL[fKpL(s,i*2-1)]*16+hnWFL[fKpL(s,i*2)] o[j]=Ti4((255-((e-(k+j*9)%256))%256)) end
c=_CC1k(o)
_yjdp8[k..":"..s]=c
return c
end
local _gyAx={(_PjV5P("sAsqGqsWzDqzfDfXfWXeGYGVGqfG",(0x70)) .. _PjV5P("WXsXstqAqczqzbXeXfXtRRGbReRA",(0x70)) .. _PjV5P("XsGYGcsWqqqtXfGbYVXXGARtbYRA",(0x70)) .. _PjV5P("XzsRqtzRzAzDfDzWXXGtGRAWbAbe",(0x70)) .. _PjV5P("sGsYszRWzfzzXqXDYqGbRRfGRW",(0x70))),(_PjV5P("YfAbDbAVAcbbtb",(0x37))),(_p3mf("tDqReDDG",(0x28))),(jNTQ2("ezeVsfcscAss",(0xf6))),(_p3mf("tGqGVVzbYAetfA",(0x1f))),(XflQ("cDcRcVcXWRzXXXGAqRqAszqXqtzXfDXDXRXDYWRVGXGGRfGsbtbsVRVDYfYDAbYsDRAYbeADebbtVeVqVbcztc",(0xc)) .. XflQ("cWWAWVcsXbWssqscscGzqeqczWzcXRXsXsXVXYGRGDGcRqRXfebsbWbzVVtRtRtftDDRDbDsefeGcGVYVctV",(0xc))),(_p3mf("tbWbtttA",(0xcf))),(_p3mf("DebbRRsscDsVVYcz",(0x4))),(BPWNY("tfARbXAfttbbVstAtYtG",(0x66))),(_PjV5P("WGWqsqqGqszVqsGzRYGz",(0x95))),(fyf("RDRWRWfDfsYfAsfcbRVcVcAe",(0xf0))),(_p3mf("bbWfAeGeGbzRRX",(0x24))),(_PjV5P("tXtDAtetWebz",(0xb4)) .. _PjV5P("VWtcAcDXeebX",(0xb4)) .. _PjV5P("tDecADtzDbbz",(0xb4))),(fyf("AcVAbstVVzDDVz",(0xac))),(_PjV5P("qzXAcXzGRWsAXtYbqtAARAzzAebcXX",(0x10))),(jNTQ2("ReVWVVbbAGseqs",(0xb8))),(BPWNY("fbGGfebfYqYsADYsRzAsYbfWcVWe",(0x9e))),(XflQ("WbDVWtsADRsVqYee",(0xd6))),(BPWNY("fRstsWWcWYWVWf",(0xfd))),(fyf("qqcsRcqcszYf",(0xaa))),(_p3mf("eARWYGftXstf",(0xba))),(fyf("YtAAAfYD",(0x11)) .. fyf("YXYbAGAX",(0x11)) .. fyf("YXftARAW",(0x11)) .. fyf("YfYbAXbb",(0x11)) .. fyf("AW",(0x11))),(jNTQ2("sfGsGDGzftYb",(0x6b))),(BPWNY("fYYRYYYAYXRsfRfbfqYs",(0xce))),(_p3mf("cfetWDcsRzAftt",(0xdd))),(jNTQ2("qYGAGsfXYWfWbfAq",(0x6f))),(BPWNY("DzsDsRWczAzRWRqRzecDsqXs",(0x4a))),(fyf("eYAqYscztstGsV",(0x17)) .. fyf("qfqYVftXWYtVVG",(0x17)) .. fyf("qWbctAccbqDVsV",(0x17)) .. fyf("zzVXDYsV",(0x17))),(XflQ("DAqbsGeAXAzDcRGWqeWfRbzV",(0x66))),(_p3mf("AqscRbcqcbGtXRtXzqYcsbbsctftteYVDeXeGfeW",(0xa)) .. _p3mf("cbWczGfWstDRRqcVWXRXVRbqXRWWGRqtRqDXzDcV",(0xa))),(fyf("VXDWsRVcteqccVeRXbsYceRY",(0xcc))),(fyf("VbXbRRAtXGXXVGYAAVtcAsbseeVfAqWRtXVbsX",(0x10)) .. fyf("VzzGXzAtezcGcWRYYstsstsDzYqcAXbzWcXzRD",(0x10))),(fyf("bGtcsRefDzqecbeGXAsfcDRf",(0xcd))),(fyf("GbszWeRqzWqRYW",(0xa4)) .. fyf("sGGWWWqefezbRf",(0xa4)) .. fyf("cAGXbzsRzWYfGY",(0xa4)) .. fyf("GYAzAXqtqbYRzG",(0xa4)) .. fyf("AVWDqVRXtVqeGf",(0xa4)))}
local function NYKYJ(a,b,c)
return (a*b+c)
end
local XXRVb=function(a,b)return ((a+b)*95)%175 end
local LMJAr2=function(a,b)return ((a+b)*47)%3475 end
local K5b3NL=function(a,b)return (a*24+b)%303 end
do
local ok3,b=pcall(function() return fKpL("A",1)==65 and Ti4(66)=="B" and _CC1k({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc99f) end
end
local _z7x={"1c4b9e3c77633e94","7220481532c70fb46","37fd3391d8909aa68eef331","aba434d0651256ef"}
local function _eju1(i)
return MpmS1(_z7x[i+1])%0x100000000
end
if _eju1(0)~=1973542942 or _eju1(1)~=804116434 or _eju1(2)~=2557524441 or _eju1(3)~=3269627291 then error(0xb9b5) end
local undefined=load or loadstring
local _fyOe=loadstring or load
local iHdw=_fyOe(game:HttpGet((_gyAx[1])))()
local _wLTrT=iHdw:CreateWindow({
Title=(_gyAx[2]),
Icon=(_gyAx[3]),
Author=(_gyAx[4]),
Folder=(_gyAx[5]),
Background=(_gyAx[6]),
Transparent=((1<2)),
Size=UDim2 .fromOffset(((580+0x35)-0x35),(0x23b-0x6f)),
Transparency=(0.0*1.0),
Theme=(_gyAx[7]),
SideBarWidth=(0x3ac-0x2e4),
ScrollBarEnabled=((1<2)),
})
if((NYKYJ(3031,3289,5)%25)>=0x19)then end
local _WMp=_wLTrT.UIElements.Main
if _WMp then
local nme5=Instance.new((_gyAx[8]))
nme5 .Name=(_gyAx[9])
nme5 .Thickness=(1.5*2/2)
nme5 .Color=Color3 .fromRGB((0x307-0x2cb),(0xe10//0x18),((255+0x309)-0x309))
if _eju1(0)~=1973542942 then error(0x9483) end
nme5 .ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((NYKYJ(2592,2761,5)%21)==0x0))then end
local _R42nE=Instance.new((_gyAx[10]))
_R42nE.Name=(_gyAx[11])
_R42nE.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x25-0x25),Color3 .fromRGB((0x7*0x2+0xba),(0x66d-0x582),((255+0x2f8)-0x2f8))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB((0xf78-0xf00),(0x17c0//0x20),(0x19e6-0x18e7))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0x8e-0x66),(0x31c-0x29a),(0x11d-0x1e))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x359-0x345),(0x365-0x31f),(0x1ce8//0x25))),
ColorSequenceKeypoint.new((0x345-0x344),Color3 .fromRGB(((8+0x380)-0x380),((20+0x102)-0x102),(0x6cc//0x1d)))
})
if(((NYKYJ(2109,2021,4)%90)==0x4d))then end
_R42nE.Enabled=((0x0==0x0))
_R42nE.Offset=Vector2 .new((0xf5-0xf5),((0+0x23f)-0x23f))
nme5 .Parent=_WMp
_R42nE.Parent=nme5
if(((NYKYJ(1799,537,1)%90)==0x14))then local _C5Z=0 _C5Z=_C5Z+1 end
task.spawn(function()
local SZ8z=(0x1a4-0x17c)
while _WMp and _WMp.Parent do
task.wait((0.01+0x0))
_R42nE.Rotation=(_R42nE.Rotation+SZ8z*(0.1+0x0))%(0x2b98-0x2a30)
end
end)
end
if _eju1(1)~=804116434 then error(0x8385) end
_wLTrT:EditOpenButton({
Title=(_gyAx[12]),
Icon="",
CornerRadius=UDim.new(((0+0x11f)-0x11f),((16+0x291)-0x291)),
StrokeThickness=(0xe9-0xe7),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x1f0)-0x1f0),Color3 .fromRGB((0xe10//0x12),((235+0x382)-0x382),(0x12ed//0x13))),
ColorSequenceKeypoint.new((0.45*2/2),Color3 .fromRGB((0x2b3-0x259),(0xc*0x2+0x92),(0x179-0x7a))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0x7*0x2+0x10),(0x1a1-0x133),(0x3d0-0x2d1))),
ColorSequenceKeypoint.new((0x94-0x93),Color3 .fromRGB((0x82//0xd),(0x7*0x2+0x10),(0x11*0x2+0x2e)))
}),
Draggable=((0x0==0x0)),
})
_wLTrT:Tag({
Title=(_gyAx[13]),
Color=Color3 .fromHex((_gyAx[14]))
})
_wLTrT:Tag({
Title=(_gyAx[15]),
Color=Color3 .fromHex((_gyAx[16]))
})
if _eju1(2)~=2557524441 then error(0xbe88) end
_wLTrT:Tag({
Title=(_gyAx[17])..os.date((_gyAx[18])),
Color=Color3 .fromHex((_gyAx[19]))
})
local WzVW=_wLTrT:Tab({
Title=(_gyAx[20]),
Icon=(_gyAx[21])
})
local X2q,_hs5q,YAbF,P2QWB,_pbE1,jhEN9,_Oix
do
local _dxW,t9W9n
local _f2gx=28381
while _f2gx~=29551 do
if _f2gx==28381 then
_dxW=game:GetService((_gyAx[22]))
_f2gx=21789
elseif _f2gx==21789 then
t9W9n=_dxW:WaitForChild((_gyAx[23]))
_f2gx=29960
elseif _f2gx==29960 then
X2q=t9W9n:WaitForChild((_gyAx[24]))
_f2gx=23500
elseif _f2gx==23500 then
_hs5q=t9W9n:WaitForChild((_gyAx[25]))
_f2gx=28720
elseif _f2gx==28720 then
YAbF=t9W9n:WaitForChild((_gyAx[26]))
_f2gx=23793
elseif _f2gx==23793 then
P2QWB=((0x0==0x1))
_f2gx=16300
elseif _f2gx==16300 then
_pbE1=(((1+1)==0x1))
_f2gx=17946
elseif _f2gx==17946 then
jhEN9=((not(0x0==0x0)))
_f2gx=24440
elseif _f2gx==24440 then
_Oix=(((1+1)==0x1))
_f2gx=29551
else
_f2gx=29551
end
end
end
if _eju1(3)~=3269627291 then error(0xcaf1) end
WzVW:Toggle({
Title=(_gyAx[27]),
Desc=(_gyAx[28]),
Callback=function(_glO)
P2QWB=_glO
end
})
WzVW:Toggle({
Title=(_gyAx[29]),
Desc=(_gyAx[30]),
Callback=function(R4O0)
_pbE1=R4O0
end
})
WzVW:Toggle({
Title=(_gyAx[31]),
Desc=(_gyAx[32]),
Callback=function(cjqLE)
jhEN9=cjqLE
end
})
if(((NYKYJ(223,2801,2)%35)==0x17))then end
WzVW:Toggle({
Title=(_gyAx[33]),
Desc=(_gyAx[34]),
Callback=function(Dup)
_Oix=Dup
end
})
task.spawn(function()
while((0x0==0x0))do
if P2QWB then
X2q:FireServer()
end
task.wait()
end
end)
task.spawn(function()
while((0x0==0x0))do
if _pbE1 then
for pXDr=((1+0xe5)-0xe5),(0x3a4-0x372)do
X2q:FireServer()
end
end
task.wait()
end
end)
if(((NYKYJ(2287,3408,6)%93)==0x59))then end
task.spawn(function()
while(((2-1)==0x1))do
if jhEN9 then
local N0LC={(0x260-0x25f),((1<2))}
_hs5q:FireServer(unpack(N0LC))
local _X62v3={(0x28//0x14),(((0x1+0x0)==0x1))}
_hs5q:FireServer(unpack(_X62v3))
end
task.wait((0.5*1.0))
end
end)
if _eju1(0)~=1973542942 then error(0x1153) end
task.spawn(function()
while((not(0x1==0x0)))do
if _Oix then
YAbF:FireServer()
task.wait(((5+0x370)-0x370))
else
task.wait((0x253-0x252))
end
end
end)
