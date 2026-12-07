--[[ This file is protected by ylw ]]
local KSRl,cjl4W,rfo8R=string.byte,string.char,table.concat
local ii6p=(function()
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
local function _Xn0R(s)
local h=0
for i=1,#s do h=(h*131+KSRl(s,i))%0x100000000 end
return h%0x100000000
end
local FxP={}
do local t="DXfzARGWcVbqtsYe" for i=1,#t do FxP[KSRl(t,i)]=i-1 end end
local sKA={}
local function _I3xhI(s,k)
local c=sKA[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=cjl4W(ii6p(FxP[KSRl(s,i*2-1)]*16+FxP[KSRl(s,i*2)],(k+i*13)%256)) end
c=rfo8R(o)
sKA[k..":"..s]=c
return c
end
local pryI={}
local function _hEK(s,k)
local c=pryI[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=cjl4W((FxP[KSRl(s,i*2-1)]*16+FxP[KSRl(s,i*2)]-(k+j*7)%256)%256) end
c=rfo8R(o)
pryI[k..":"..s]=c
return c
end
local _Sjt={}
local function hVIw(s,k)
local c=_Sjt[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=ii6p(FxP[KSRl(s,i*2-1)]*16+FxP[KSRl(s,i*2)],(k*j)%256) o[j]=cjl4W((t%16)*16+(t-t%16)//16) end
c=rfo8R(o)
_Sjt[k..":"..s]=c
return c
end
local _moZh={}
local function M9aB(s,k)
local c=_moZh[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=cjl4W((FxP[KSRl(s,i*2-1)]*16+FxP[KSRl(s,i*2)]+(k+i*5)%256)%256) end
c=rfo8R(o)
_moZh[k..":"..s]=c
return c
end
local _G9v={}
local function _GNb(s,k)
local c=_G9v[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=cjl4W(ii6p(FxP[KSRl(s,i*2-1)]*16+FxP[KSRl(s,i*2)],(k*2+i*3)%256)) end
c=rfo8R(o)
_G9v[k..":"..s]=c
return c
end
local _T1m={}
local function _zhN(s,k)
local c=_T1m[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=FxP[KSRl(s,i*2-1)]*16+FxP[KSRl(s,i*2)] o[j]=cjl4W((255-((e-(k+j*9)%256))%256)) end
c=rfo8R(o)
_T1m[k..":"..s]=c
return c
end
local KmEL9={(hVIw("sDztcXXGReXDztYfsqRXWVsYcWXsVRWqcfWcqDeGqYXAWsWGGbqDDcAbqzGVGAsqffbVeX",(0x77)) .. hVIw("cVsDbWcqXAYsXfRqYAWVqYbWYtzXWqVzAcqXeGDqqRGstfzbRAesAbRfsVADbqbzWVfX",(0x77))),(_hEK("XVDGtGDRDXeGsG",(0x83))),(_zhN("GtWDRVAY",(0xbb))),(_hEK("cAWfWcXcGbAt",(0xe3))),(hVIw("DqWWGRcbYWbDqe",(0x7b))),(_zhN("qttWtbYqbAVVVttccqGeWzRYGDRVccWeGqfVfzXGDsXD",(0x70)) .. _zhN("sDtAeAbWbqbzcstWWGczGVbzRbReAYAAWGGqGfRVDbDt",(0x70)) .. _zhN("sAqsqWbtVbVVVqVWccWsWbGRGDVXAVARAAfeGAXWXsXW",(0x70)) .. _zhN("qzbzVcsXqsqqqXbGVYVXcWcfWYGeGzRtRVffXA",(0x70))),(_hEK("XDXDecsA",(0x89))),(_I3xhI("XtXezDDADeYRettX",(0x3c))),(_I3xhI("tceqsXsAYsqebbcbVVVb",(0x7d))),(_GNb("GGWeWYAYRYfGftfsfRzb",(0x98))),(_I3xhI("DRzcXADqztebeAtGtGsVbWbf",(0x3a))),(_hEK("beVtRtVqVWctGt",(0x19))),(_GNb("DRGfWGDARe",(0x70)) .. _GNb("AXDzAsAqDb",(0x70)) .. _GNb("AsRDDeRARW",(0x70)) .. _GNb("DAGcAD",(0x70))),(_I3xhI("zRGRDRWqWeXXRX",(0x9))),(hVIw("scAzGYefbbsGAccXsYDftcVG",(0xe8))),(M9aB("ttYbYRYDsqtDqq",(0x52))),(_zhN("YAtXzYRfeWfXzWsefefbtRDYsqbb",(0x87))),(hVIw("VYAeqDWXqYYzYzYV",(0xbb))),(M9aB("zzAzzsAAAXztzA",(0xeb))),(hVIw("teVWzYqWtYRGAs",(0x48))),(_GNb("WWRsARWsRAAGAXRzRYfR",(0x11))),(_hEK("GsGbRczY",(0xe5)) .. _hEK("WRRqRGRR",(0xe5)) .. _hEK("WRAsRWRX",(0xe5)) .. _hEK("GcRqGRRq",(0xe5)) .. _hEK("RX",(0xe5))),(_hEK("sqtWtYbVqVbWqAbtbzVzWV",(0x1c))),(_hEK("XqDGDYDfeVYbsD",(0x77))),(M9aB("DWfRfDDY",(0x35)) .. M9aB("fYfGfXfz",(0x35)) .. M9aB("XVzXfRfR",(0x35)) .. M9aB("Xtfffcft",(0x35)) .. M9aB("fq",(0x35))),(M9aB("XqzefezfzXXXXeftXXXsDb",(0x23))),(_zhN("VVcAWsWsWqGeWV",(0xc3))),(_hEK("WYcAsAVXGDqeceGRbtWzWAVG",(0xa7))),(_GNb("feDzDc",(0xb3))),(_GNb("DAGWRVXzWtWRXcczbYYeVqcs",(0xf5))),(_GNb("WRRRRcfbzXfXfRfV",(0x1b))),(hVIw("XAsbDAVqsDXXXseRXbqXbbfW",(0x59))),(_I3xhI("tVeRsqsz",(0x82))),(_GNb("ADfYXqAWfsfcRDzqXGfWRzAR",(0x51))),(M9aB("GVWYWq",(0xdb))),(M9aB("ecbRqtYWcebqscGsVftVGsRq",(0xec))),(_zhN("cqcecWWAGAGcWz",(0xbf))),(M9aB("bDzGGGVARzzRczXczsWAXcDG",(0x41))),(_hEK("sVtesRqsVR",(0x4a))),(_I3xhI("YYbbqctqqGeeqfYztAVqXVXR",(0xfa))),(_I3xhI("qXVscsGfWcAfRt",(0xd8))),(_I3xhI("WYXtXXfAGbWXDeWAbVYcctbb",(0x8d))),(hVIw("WYRWVtWAcbYzbVfz",(0x77))),(_hEK("tctYXYsqbbDVtGVReAbfVqYX",(0xf1))),(_zhN("tDbbbbbAcscRcDWAVW",(0xd5))),(_GNb("btsqesbcYzYWqDsqeGcWezYR",(0xa1))),(hVIw("beDztGsbWYtD",(0xb4))),(M9aB("RGfDYWAWeAeGzVtYezfbtYqt",(0x8b))),(_zhN("VcVfVzWqcXVD",(0xd5))),(_GNb("sXbfbfbAeVsWbYtsYAqRtRsq",(0x1a))),(_GNb("AXWWWWGsWWWe",(0x86))),(_zhN("bsVWzWGbcqXtAVzADzfAXsYc",(0xc5))),(hVIw("tRccbYqfbVbtVD",(0x95))),(_GNb("XqqDqWYXVVce",(0xfd))),(M9aB("DWDtXbDGDY",(0x4b))),(_zhN("sqtRGRVcqVAbccGzzDWARfXR",(0xf3))),(_I3xhI("XtDDDXXbeYYs",(0x4b))),(_zhN("qcbfAfWRVGfWcfGtDtGfARef",(0xd0))),(_hEK("tDbcbYbYWY",(0x2b))),(_I3xhI("AtfYGbzcRYWXXecAqVecqtqb",(0x9d))),(_I3xhI("zWXWXq",(0x58))),(M9aB("AYXfeDzeDbDXzXtGYqfftGqA",(0x93))),(_hEK("YtYWseteqV",(0x5c))),(hVIw("RtWcDDzXcDsqsVfGbfVfYsVs",(0xf3))),(_zhN("GeWXRRAszYztGf",(0x9d))),(_zhN("AqzRsRDcfVqbDGYDbDsGYqcG",(0x63))),(_GNb("DXzqzYfVzfDY",(0xa7))),(_hEK("WVWetectRqqbGtWVbRAGzzcY",(0xa2))),(hVIw("AGRGDWVGcR",(0x80))),(_GNb("VzYfYtVWzbXRGDDqfGWWDzXR",(0xb9))),(_I3xhI("GsRWzXzq",(0x1c))),(hVIw("bAeXfbDbXAXGtsebffGzRYYYWAVfsb",(0xa4))),(_zhN("btVWccVXWsVD",(0xd8))),(_GNb("DYGXAXXsRAWAXbcXbcYXVVce",(0x74))),(_hEK("VAVGcfWsWtWYWWWzze",(0xf0))),(hVIw("eDYqcfbtfczAReeWDGXccGqc",(0xe6))),(_GNb("DAfezz",(0xaa))),(M9aB("YDbbbWsXVbGttzRcWsqARcAG",(0x1))),(_GNb("bGcecbVzVqVXVc",(0x73))),(M9aB("RWDVXcAbYVDbzqsDeRftsDqY",(0x89))),(_hEK("YsezYzsVscsXtzVe",(0x50))),(hVIw("cAXYDtWWzDestARfebWRcXtq",(0xa5))),(hVIw("GXAzDzRARAqA",(0xd1))),(hVIw("tAGYbtcWqDGszGYfDbqGtXXq",(0x95))),(_hEK("bzbfbbVbWc",(0x1d))),(_GNb("AXzDzbRWzbXeRXDcXWfRAAGzftRYRf",(0xd2))),(_zhN("XYffDbDXDqXGzbYGsGsYef",(0x2e))),(hVIw("sDbzXfVAYcttRsXebGYfcGqD",(0x3e))),(_zhN("GYGAAsARzVGf",(0x9d))),(_I3xhI("tXVWtzqGYqscVDDRzbWVzqzq",(0x1c))),(hVIw("DAVYWcWfeY",(0xda))),(hVIw("RcRXfYefRcAGDbYXWYeXAbWG",(0x8))),(_zhN("fRfVXszq",(0x7b))),(_GNb("DXWzAzXVWzGtXXRfRfYRqYcq",(0x72))),(_hEK("eDYAsRseqb",(0x5f))),(_I3xhI("tsVqtRbbefeDVfzbXqWcfzfG",(0x1b))),(_I3xhI("VRctczVDGzWADAGfAVfAfbDX",(0xc9))),(hVIw("fYeGsezGesRfeYqGzYqGft",(0x38))),(_hEK("fsfYfsfzDAtGXcDzYA",(0x8a))),(_GNb("GfAARGRVRcGDXAfVzqfDfq",(0x97))),(_GNb("XYfAzffAfszVfsAfzfDWXVDfXR",(0xa5))),(_zhN("fsXtDsDWXGAAYVYsYRsfYf",(0x2f))),(hVIw("WDcqtfAtfcXAAeGWcGfVWWAc",(0xc6))),(_zhN("GbfVeAfRXqscXsfYqtYYebbA",(0x82))),(M9aB("cbqfbRVAVtVccscz",(0xb9))),(_I3xhI("AAGtAqRf",(0xff)) .. _I3xhI("GfWGAeRW",(0xff)) .. _I3xhI("RYWGAVAW",(0xff)) .. _I3xhI("RtWcRAAW",(0xff))),(M9aB("VzbsbbbsbsVVVGVV",(0xaa))),(_GNb("qGcDVtVfcq",(0xf8))),(_zhN("GzVGqWAc",(0x27)) .. _zhN("VtRVqRVe",(0x27)) .. _zhN("tWcGRXcf",(0x27)) .. _zhN("GfbfbYAb",(0x27)) .. _zhN("Wqbt",(0x27))),(_zhN("VsbzcX",(0xf3))),(_zhN("RtAAXXzXzceRRXXDsqDtDfqe",(0x9f))),(_zhN("zWXttXeADqbAeeqYcVqbqDGs",(0x4d))),(hVIw("bAWAWtYecfXRGWDVbbcsDzbz",(0xcd))),(_hEK("GYReqARzWbVYAtRbcbfRARWR",(0x89))),(hVIw("sDsXVfqAXbetRsWYGGVDGRXD",(0x7e))),(_zhN("RtWXDszeRVYe",(0xcf)) .. _zhN("AVWADszDRYeD",(0xcf)) .. _zhN("cXADDqztzfYe",(0xcf))),(_I3xhI("RtRDRGfYzV",(0xc))),(_GNb("ccezsYVeYqesGVfbzVGszDzY",(0x36))),(_GNb("zcRARYztRGAV",(0xe7)) .. _GNb("zGRRWtzsAsGz",(0xe7)) .. _GNb("zGGRGtzeAzGq",(0xe7))),(hVIw("XDzzzfYAGcetWeXefGqXfWGD",(0xee))),(_I3xhI("VsDRfRWVfzXY",(0x68)) .. _I3xhI("VDDsXYWVXVzf",(0x68)) .. _I3xhI("VfDzfAWqzVzR",(0x68))),(hVIw("qtRGcGscAWDc",(0x46))),(hVIw("sqzADDqYsGfDAs",(0x9b))),(_I3xhI("qDYYsRVVXGDVAWDtXsfzRWGR",(0x48))),(_GNb("eRYeeVAVfzDcRDfWfA",(0x50))),(hVIw("GVesfGAWbccbVDqAGYeWebVe",(0x8c))),(_GNb("cXVcctRVzeAefDAAWXfqAYAq",(0x58))),(hVIw("eeGGGGWbbfRsAAzsVDzA",(0x67))),(_I3xhI("efYDzcGbWbYXVsbAtYbWsb",(0xb6))),(_I3xhI("RXRVRzzWAbAX",(0xaa))),(M9aB("fWXAXYXVDVDVesDA",(0x47))),(_zhN("AAXGYADVzXtc",(0xa5))),(_I3xhI("RcAfGDDXWqGRYfVebb",(0xb0))),(_zhN("bGbbcecYbA",(0xec))),(_zhN("WWVtqtRV",(0x39)) .. _zhN("fzXbqAqf",(0x39)) .. _zhN("WGqfVYRq",(0x39)) .. _zhN("VeGqqebb",(0x39)) .. _zhN("VR",(0x39))),(hVIw("qXsYWtVqWq",(0x4e))),(_zhN("VftzRRVRbXzsceGffXARGtDR",(0xe4))),(_GNb("GVDRzRWYDYXfAWDtDGAeXXze",(0xc6))),(_zhN("WYGsRYRcGWVRzbzYfGXefWDqfz",(0x6e))),(_GNb("RXDfDXRVAcGsffADGszVRzAV",(0xd9))),(_zhN("AzRcDRGDAsYbzbfesD",(0xad)))}
local function _GdjX(a,b,c)
return (a*b+c)
end
local _cbj2G=function(a,b)return (a*10+b)%2226 end
local _OXjM=function(a,b)return (a*79+b)%2009 end
local gKirId=function(a,b)return ((a+b)*22)%1409 end
do
local ok3,b=pcall(function() return KSRl("A",1)==65 and cjl4W(66)=="B" and rfo8R({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xbe1d) end
end
local V5z={"d5b3bf51894b9173d08d4f00b9","c2a4c7f83dcb160f4e8dadb157a","165363d58fd27b93d15fdc0","ef075d63618eb570205f84708ca","62eb332320a1a3c"}
local function P7aa5(i)
return _Xn0R(V5z[i+1])%0x100000000
end
if P7aa5(0)~=1562185658 or P7aa5(1)~=1796919429 or P7aa5(2)~=2055340313 or P7aa5(3)~=156518034 or P7aa5(4)~=777662497 then error(0xa566) end
local undefined=load or loadstring
local dlaWY=loadstring or load
local nbz=dlaWY(game:HttpGet((KmEL9[1])))()
if P7aa5(0)~=1562185658 then error(0xad09) end
local J4Zk=nbz:CreateWindow({
Title=(KmEL9[2]),
Icon=(KmEL9[3]),
Author=(KmEL9[4]),
Folder=(KmEL9[5]),
Background=(KmEL9[6]),
Transparent=(((2-1)==0x1)),
Size=UDim2 .fromOffset((0x4bf-0x27b),((460+0x23e)-0x23e)),
Transparency=(0.0*2/2),
Theme=(KmEL9[7]),
SideBarWidth=(0x232-0x16a),
ScrollBarEnabled=((1<2)),
})
local WhBx=J4Zk.UIElements.Main
if WhBx then
local _Orur=Instance.new((KmEL9[8]))
_Orur.Name=(KmEL9[9])
if(((_GdjX(1692,3436,3)%67)==0x25))then end
_Orur.Thickness=(1.5+0x0)
_Orur.Color=Color3 .fromRGB((0xf8-0xbc),(0xf3c-0xea6),((255+0x168)-0x168))
_Orur.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local enHlg=Instance.new((KmEL9[10]))
enHlg.Name=(KmEL9[11])
enHlg.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x346)-0x346),Color3 .fromRGB((0x3e*0x2+0x4c),(0x1b7-0xcc),((255+0x36f)-0x36f))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB(((120+0x220)-0x220),(0x140a-0x134c),((255+0x256)-0x256))),
ColorSequenceKeypoint.new((0.6*1.0),Color3 .fromRGB((0x195-0x16d),((130+0x345)-0x345),(0x3d8-0x2d9))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB((0x16f-0x15b),(0x578//0x14),(0x437-0x36f))),
ColorSequenceKeypoint.new((0x16-0x15),Color3 .fromRGB((0x252-0x24a),(0x1b8//0x16),(0x834//0x23)))
})
enHlg.Enabled=(((2-1)==0x1))
enHlg.Offset=Vector2 .new((0x1e4-0x1e4),(0x0-0x0))
if P7aa5(1)~=1796919429 then error(0xa6c4) end
_Orur.Parent=WhBx
if(((_GdjX(907,717,2)%94)==0x6))then end
enHlg.Parent=_Orur
if P7aa5(2)~=2055340313 then error(0xc311) end
task.spawn(function()
local _INofY=(0x5f0//0x26)
while WhBx and WhBx.Parent do
task.wait((0.01*1.0))
enHlg.Rotation=(enHlg.Rotation+_INofY*(0.1+0x0))%(0x48e-0x326)
end
end)
end
if P7aa5(3)~=156518034 then error(0xa896) end
J4Zk:EditOpenButton({
Title=(KmEL9[12]),
Icon="",
CornerRadius=UDim.new((0x36e-0x36e),(0x108-0xf8)),
StrokeThickness=(0x32-0x30),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1fd-0x1fd),Color3 .fromRGB((0x15e-0x96),(0x92e//0xa),(0x62*0x2+0x3b))),
ColorSequenceKeypoint.new((0.45*1.0),Color3 .fromRGB((0x24*0x2+0x12),(0x109a-0xff0),(0x176-0x77))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB(((30+0x273)-0x273),(0x82a-0x7bc),(0x17e8//0x18))),
ColorSequenceKeypoint.new((0x11-0x10),Color3 .fromRGB((0x4d-0x43),(0x1ce-0x1b0),(0xf7-0xa7)))
}),
Draggable=((not(0x1==0x0))),
})
J4Zk:Tag({
Title=(KmEL9[13]),
Color=Color3 .fromHex((KmEL9[14]))
})
J4Zk:Tag({
Title=(KmEL9[15]),
Color=Color3 .fromHex((KmEL9[16]))
})
J4Zk:Tag({
Title=(KmEL9[17])..os.date((KmEL9[18])),
Color=Color3 .fromHex((KmEL9[19]))
})
local _Akn,_DJwy,_VmnA,Omg
do
local _OMJd,TNrOt,NMJgZ,_Aad6B,_EAi
local ld6FE=25061
while ld6FE~=30745 do
if ld6FE==25061 then
_OMJd=game:GetService((KmEL9[20]))
ld6FE=23840
elseif ld6FE==23840 then
_Akn=_OMJd.LocalPlayer
ld6FE=13248
elseif ld6FE==13248 then
_DJwy=game:GetService((KmEL9[21]))
ld6FE=16048
elseif ld6FE==16048 then
TNrOt=game:GetService((KmEL9[22]))
ld6FE=14595
elseif ld6FE==14595 then
_VmnA=game:GetService((KmEL9[23]))
ld6FE=12310
elseif ld6FE==12310 then
NMJgZ=TNrOt:WaitForChild((KmEL9[24]))
ld6FE=25045
elseif ld6FE==25045 then
Omg=NMJgZ:WaitForChild((KmEL9[25]))
ld6FE=20492
elseif ld6FE==20492 then
_Aad6B=NMJgZ:WaitForChild((KmEL9[26]))
ld6FE=16248
elseif ld6FE==16248 then
_EAi=NMJgZ:WaitForChild((KmEL9[27]))
ld6FE=30745
else
ld6FE=30745
end
end
end
if P7aa5(4)~=777662497 then error(0x4af0) end
local xML={
[(KmEL9[28])]=(KmEL9[29]),[(KmEL9[30])]=(KmEL9[31]),[(KmEL9[32])]=(KmEL9[33]),[(KmEL9[34])]=(KmEL9[35]),
[(KmEL9[36])]=(KmEL9[37]),[(KmEL9[38])]=(KmEL9[39]),[(KmEL9[40])]=(KmEL9[41]),[(KmEL9[42])]=(KmEL9[43]),
[(KmEL9[44])]=(KmEL9[45]),[(KmEL9[46])]=(KmEL9[47]),[(KmEL9[48])]=(KmEL9[49]),[(KmEL9[50])]=(KmEL9[51]),
[(KmEL9[52])]=(KmEL9[53]),[(KmEL9[54])]=(KmEL9[55]),[(KmEL9[56])]=(KmEL9[57]),[(KmEL9[58])]=(KmEL9[59]),
[(KmEL9[60])]=(KmEL9[61]),[(KmEL9[62])]=(KmEL9[63]),[(KmEL9[64])]=(KmEL9[65]),[(KmEL9[66])]=(KmEL9[67]),
[(KmEL9[68])]=(KmEL9[69]),[(KmEL9[70])]=(KmEL9[71]),[(KmEL9[72])]=(KmEL9[73]),[(KmEL9[74])]=(KmEL9[75]),
[(KmEL9[76])]=(KmEL9[77]),[(KmEL9[78])]=(KmEL9[79]),[(KmEL9[80])]=(KmEL9[81]),[(KmEL9[82])]=(KmEL9[83]),
[(KmEL9[84])]=(KmEL9[85]),[(KmEL9[86])]=(KmEL9[87]),[(KmEL9[88])]=(KmEL9[89]),[(KmEL9[90])]=(KmEL9[91]),[(KmEL9[92])]=(KmEL9[93]),
}
local rHOlU={}
for ON64g,qqHDB in pairs(xML)do rHOlU[qqHDB]=ON64g end
local Ads={}
for _DJy1X,GwBp in pairs(xML)do table.insert(Ads,_DJy1X)end
local t0pd,WdV,ONo,LSxpD,WLmjC,qUVa2,zzoud,_vzGY,_o4OVx,sgzkt,kk0i,goi,hSWzj,MFnrJ,Cvb,b117C
do
local _napT,a8t,_jQMP,_TNZ,D6cLc,_xQY,iVYu
local cEPQ=28578
while cEPQ~=26485 do
if cEPQ==28578 then
table.sort(Ads)
cEPQ=14961
elseif cEPQ==14961 then
t0pd={[(KmEL9[94])]=(KmEL9[95]),[(KmEL9[96])]=(KmEL9[97])}
cEPQ=24862
elseif cEPQ==24862 then
_napT={(KmEL9[98]),(KmEL9[99]),(KmEL9[100]),(KmEL9[101]),(KmEL9[102])}
cEPQ=30950
elseif cEPQ==30950 then
WdV=(KmEL9[103])
cEPQ=24092
elseif cEPQ==24092 then
ONo=(KmEL9[104])
cEPQ=24669
elseif cEPQ==24669 then
LSxpD,WLmjC,qUVa2,a8t,zzoud,_vzGY,_o4OVx=(((0x1-0x1)==0x2)),((2<1)),((0x0==0x1)),((not(0x0==0x0))),(((1+1)==0x1)),((0x0==0x1)),(((0x1-0x1)==0x2))
cEPQ=26916
elseif cEPQ==26916 then
sgzkt,kk0i=((0x0==0x1)),(((0x1-0x1)==0x2))
cEPQ=31592
elseif cEPQ==31592 then
_jQMP=(0x371-0x371)
cEPQ=26485
else
cEPQ=26485
end
end
end
if(((_GdjX(964,2650,2)%84)==0x53))then local XXDx=0 XXDx=XXDx+1 end
local function _i5v()return _Akn.Character or _Akn.CharacterAdded:Wait()end
local function _DOH89()local y4m=_i5v()return y4m and y4m:FindFirstChildOfClass((KmEL9[105]))end
if P7aa5(0)~=1562185658 then error(0x2737) end
local function cs2PW()local bPtaS=_i5v()return bPtaS and bPtaS:FindFirstChild((KmEL9[106]))end
if P7aa5(1)~=1796919429 then error(0x381e) end
local function b97(q17l)
local _CDv=_Akn:FindFirstChild((KmEL9[107]))
if P7aa5(2)~=2055340313 then error(0x73e7) end
local OyBu=_i5v()
if(((_GdjX(3231,2926,5)%41)==0x27))then end
if not _CDv or not OyBu then return((not(0x0==0x0)))end
if((_GdjX(2461,3602,5)%34)>=0x22)then end
local gI7T6=_CDv:FindFirstChild(q17l)
if gI7T6 then
_DOH89():EquipTool(gI7T6)
return(((0x1+0x0)==0x1))
end
if((_GdjX(1836,1164,3)%90)>=0x5a)then end
return OyBu:FindFirstChild(q17l)~=nil
end
if(((_GdjX(506,3049,1)%49)==0x16))then local Lzy1=0 Lzy1=Lzy1+1 end
local function _rcV()
if(((_GdjX(3632,2347,4)%40)==0x2))then local _Onr=0 _Onr=_Onr+1 end
if not sgzkt then return end
local VcQI=xML[WdV]
if not kk0i then b97(VcQI)kk0i=((0x0==0x0))end
local _dgO=_i5v():FindFirstChild(VcQI)
if P7aa5(3)~=156518034 then error(0xe1dd) end
if _dgO and _dgO:FindFirstChild((KmEL9[108]))then
for p1vze=(0x133-0x133),(0x271-0x22a)do
local yihjA=math.rad(p1vze*(0x6e//0x16))
local aBW=Vector3 .new(-(0x145*0x2+0x2bb)+((300+0x8)-0x8)*math.cos(yihjA),(0xdb66-0xd4c0),-(0x20e-0x147)+(0x12c0-0x1194)*math.sin(yihjA))
_dgO.Event:FireServer(aBW)
end
end
end
if(((_GdjX(3589,2551,4)%64)==0x32))then local IIHc=0 IIHc=IIHc+1 end
local hXYN=J4Zk:Tab({
Title=(KmEL9[109]),
Icon=(KmEL9[110]),
})
local OoRo=hXYN:Section({
Title=(KmEL9[111]),
Box=((1<2)),
Opened=((0x0==0x0)),
})
OoRo:Dropdown({
Title=(KmEL9[112]),
Values={(KmEL9[113]),(KmEL9[114])},
Value=(KmEL9[115]),
Callback=function(_HTcC)ONo=_HTcC end
})
if P7aa5(4)~=777662497 then error(0x7093) end
OoRo:Toggle({
Title=(KmEL9[116]),
Value=(((1+1)==0x1)),
Callback=function(pMKXx)
LSxpD=pMKXx
if goi then goi:Disconnect()end
if pMKXx then
goi=_DJwy.Heartbeat:Connect(function()
local yJrgP=t0pd[ONo]
if b97(yJrgP)then
local TUun=_i5v():FindFirstChild(yJrgP)
if TUun and TUun:FindFirstChild((KmEL9[117]))then TUun.Event:FireServer()end
end
task.wait((0.1+0x0))
end)
end
end
})
if P7aa5(0)~=1562185658 then error(0xc3b2) end
local rpU9c=hXYN:Section({
Title=(KmEL9[118]),
Box=((0x0==0x0)),
Opened=(((2-1)==0x1)),
})
if(((_GdjX(1332,1090,4)%21)==0x13))then end
rpU9c:Dropdown({
Title=(KmEL9[119]),
Values=Ads,
Value=(KmEL9[120]),
Callback=function(wIH)WdV=wIH end
})
rpU9c:Toggle({
Title=(KmEL9[121]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_Ojerh)
WLmjC=_Ojerh
if hSWzj then hSWzj:Disconnect()end
if _Ojerh then
sgzkt=((1<2))
hSWzj=_DJwy.Heartbeat:Connect(function()
_rcV()
task.wait((0.2*2/2))
end)
end
end
})
if(((_GdjX(2791,2413,5)%19)==0x7))then local aqA=0 aqA=aqA+1 end
local LeWI=J4Zk:Tab({
Title=(KmEL9[122]),
Icon=(KmEL9[123]),
})
if(((_GdjX(2816,1801,4)%34)==0x5))then end
local GE61=LeWI:Section({
Title=(KmEL9[124]),
Box=((1<2)),
Opened=((1<2)),
})
local _o5YIo={
{(KmEL9[125]),Vector3 .new(-((1610+0x171)-0x171),(0x2e44//0x7),-((544+0x37b)-0x37b))},
{(KmEL9[126]),Vector3 .new(-(0x69d-0x104),(0x915-0x275),-(0x13d*0x2+0x31))},
{(KmEL9[127]),Vector3 .new(-((1588+0x25d)-0x25d),(0x7b3-0x10f),-(0x14d8//0x8))},
{(KmEL9[128]),Vector3 .new(-(0x99a0//0x20),(0xb1b7-0xab22),-((689+0x2eb)-0x2eb))},
{(KmEL9[129]),Vector3 .new(-(0x2101//0x7),(0x8f1-0x249),-(0x202-0x101))},
}
if(((_GdjX(3234,1697,2)%68)==0x28))then end
for XdJ,ZUgY in pairs(_o5YIo)do
GE61:Button({
Title=ZUgY[(0x146-0x145)],
Callback=function()cs2PW().CFrame=CFrame.new(ZUgY[(0x379-0x377)])end
})
end
if(((_GdjX(3269,2426,2)%77)==0x38))then end
local iSy=J4Zk:Tab({
Title=(KmEL9[130]),
Icon=(KmEL9[131]),
})
if P7aa5(1)~=1796919429 then error(0x4d06) end
local szy3w=iSy:Section({
Title=(KmEL9[132]),
Box=((1<2)),
Opened=((1<2)),
})
szy3w:Toggle({
Title=(KmEL9[133]),
Value=((not(0x0==0x0))),
Callback=function(eppGB)
_vzGY=eppGB
if Cvb then Cvb:Disconnect()end
if eppGB then
Cvb=_DJwy.Heartbeat:Connect(function()
Omg:FireServer((KmEL9[134]),(0x21052728*0x2+0x17066c99af))
task.wait((0.1*2/2))
end)
end
end
})
szy3w:Button({
Title=(KmEL9[135]),
Callback=function()Omg:FireServer((KmEL9[136]),(0x37c-0x319))end
})
local ioMrd=iSy:Section({
Title=(KmEL9[137]),
Box=(((2-1)==0x1)),
Opened=((not(0x1==0x0))),
})
if P7aa5(2)~=2055340313 then error(0xab7d) end
ioMrd:Toggle({
Title=(KmEL9[138]),
Value=(((1+1)==0x1)),
Callback=function(S8cX)
_o4OVx=S8cX
if b117C then b117C:Disconnect()end
if S8cX then
b117C=_DJwy.Heartbeat:Connect(function()
pcall(function()
local voC=cs2PW()
local v1U=workspace.IgnoreParts.SafeZones[(KmEL9[139])].Safe
v1U.CFrame=voC.CFrame
end)
end)
end
end
})
ioMrd:Toggle({
Title=(KmEL9[140]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_A5FTd)
qUVa2=_A5FTd
if MFnrJ then MFnrJ:Disconnect()end
if _A5FTd then
MFnrJ=_DJwy.Heartbeat:Connect(function()
local i62p=_DOH89()
if i62p then i62p.WalkSpeed=(0x12*0x2+0x2c)i62p.JumpPower=(0x1194//0x1e)end
end)
else
local sdqQ9=_DOH89()
if sdqQ9 then sdqQ9 .WalkSpeed=(0xc0//0xc)sdqQ9 .JumpPower=(0xb7-0x85)end
end
end
})
ioMrd:Toggle({
Title=(KmEL9[141]),
Value=(((0x1-0x1)==0x2)),
Callback=function(AD23)
zzoud=AD23
if AD23 then
_Akn.Idled:Connect(function()
_VmnA:Button2Down(Vector2 .new((0x246-0x246),(0x22f-0x22f)),workspace.CurrentCamera.CFrame)
task.wait((0x1e7-0x1e6))
_VmnA:Button2Up(Vector2 .new((0x9b-0x9b),(0x1eb-0x1eb)),workspace.CurrentCamera.CFrame)
end)
end
end
})
J4Zk:OnClose(function()
if goi then goi:Disconnect()end
if hSWzj then hSWzj:Disconnect()end
if MFnrJ then MFnrJ:Disconnect()end
if Cvb then Cvb:Disconnect()end
if b117C then b117C:Disconnect()end
end)
