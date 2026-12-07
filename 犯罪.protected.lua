--[[ This file is protected by ylw ]]
local VpxDq,TtWu2,_mRN7j=string.byte,string.char,table.concat
local C5J=(function()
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
local function _MCuQG(s)
local h=0
for i=1,#s do h=(h*131+VpxDq(s,i))%0x100000000 end
return h%0x100000000
end
local lnW={}
do local t="AVbWqDfcYzRXsGte" for i=1,#t do lnW[VpxDq(t,i)]=i-1 end end
local yAx={}
local function gMPH(s,k)
local c=yAx[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=TtWu2(C5J(lnW[VpxDq(s,i*2-1)]*16+lnW[VpxDq(s,i*2)],(k+i*13)%256)) end
c=_mRN7j(o)
yAx[k..":"..s]=c
return c
end
local _X0G={}
local function Njb(s,k)
local c=_X0G[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=TtWu2((lnW[VpxDq(s,i*2-1)]*16+lnW[VpxDq(s,i*2)]-(k+j*7)%256)%256) end
c=_mRN7j(o)
_X0G[k..":"..s]=c
return c
end
local _feA2W={}
local function _jK50E(s,k)
local c=_feA2W[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=C5J(lnW[VpxDq(s,i*2-1)]*16+lnW[VpxDq(s,i*2)],(k*j)%256) o[j]=TtWu2((t%16)*16+(t-t%16)//16) end
c=_mRN7j(o)
_feA2W[k..":"..s]=c
return c
end
local eZe={}
local function R3Nf(s,k)
local c=eZe[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=TtWu2((lnW[VpxDq(s,i*2-1)]*16+lnW[VpxDq(s,i*2)]+(k+i*5)%256)%256) end
c=_mRN7j(o)
eZe[k..":"..s]=c
return c
end
local _GaM={}
local function _Ur6N(s,k)
local c=_GaM[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=TtWu2(C5J(lnW[VpxDq(s,i*2-1)]*16+lnW[VpxDq(s,i*2)],(k*2+i*3)%256)) end
c=_mRN7j(o)
_GaM[k..":"..s]=c
return c
end
local wfLyv={}
local function SO1W(s,k)
local c=wfLyv[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=lnW[VpxDq(s,i*2-1)]*16+lnW[VpxDq(s,i*2)] o[j]=TtWu2((255-((e-(k+j*9)%256))%256)) end
c=_mRN7j(o)
wfLyv[k..":"..s]=c
return c
end
local ksHJa={(_jK50E("WRbzffADWbcAYRXGWRRzAbRAVcbVcezGcXVY",(0x9e)) .. _jK50E("qRtXVbzqDbWAYRYGsRGYXcXqqbbADeYsAXsz",(0x9e)) .. _jK50E("DRfYXfsqDfWVAtzsAXcsbbRARcADfXRGeRAz",(0x9e)) .. _jK50E("ADbWqVYRbsXRzYbfRADbYAftAsstRz",(0x9e))),(Njb("tRGczcGfGbscRc",(0x54))),(_jK50E("GXfXqztY",(0xbf))),(R3Nf("AfVYXRAtesAb",(0x57))),(SO1W("GsGeAesAXqReXe",(0x3))),(_Ur6N("bXWbWGWsWsfYcRccWsWcVDAsVbAYqWVWVs",(0xa0)) .. _Ur6N("btfzVAbzWfWtbbfzfRfeqtAtAtAXAbDeAV",(0xa0)) .. _Ur6N("bbWVffWtbRWqbfccWWWXAAAAVqqDAAVVVR",(0xa0)) .. _Ur6N("bGfzbAbVbtWDWAAcWeWVVfARAXADAsVqbs",(0xa0)) .. _Ur6N("cbcVcAcRcefcfsfAfefXDbDfDtqqVGVtVq",(0xa0))),(R3Nf("tfetARet",(0x59))),(Njb("GXGRGcGWstRfzDzR",(0x3e))),(Njb("bAVeVsVYVWtXefeeteXt",(0x75))),(_jK50E("tGceGttVbAqWfWqcXfqq",(0x11))),(Njb("RqzcYcYqcYftcYqfDGffDfbD",(0xdc))),(_jK50E("XbcGttzffbRtWY",(0xfc))),(_jK50E("etqRfRbRDe",(0x31)) .. _jK50E("RXXtGzWsVX",(0x31)) .. _jK50E("ctqeeGAzGX",(0x31)) .. _jK50E("AzYRqe",(0x31))),(gMPH("eVzzGzXeWWDDVD",(0xc5))),(_jK50E("RfDVcfcsRses",(0x82))),(_jK50E("ceGXDAeqYYbszf",(0xa4))),(_jK50E("fRVeDXVGbffcVzGRGAsqttWGYWeb",(0xac))),(SO1W("bfDsqXAbqVWAeXbf",(0x43))),(_jK50E("XReYttesRDfcsA",(0xf2))),(Njb("GVszXDsbRWRcYq",(0x2d))),(Njb("beVXbbeG",(0xa1)) .. Njb("WbbfVGeV",(0xa1)) .. Njb("beVXAbVs",(0xa1)) .. Njb("bbVzVYVt",(0xa1))),(R3Nf("tfAqeYGYtDtGtsGRsess",(0x67))),(SO1W("VAAzeRtqGetWtssYsYXeRqXt",(0xa))),(R3Nf("RGsDXtXRsVXVXVRD",(0x9a))),(SO1W("cADYfbDcqYWsbeWVWX",(0x85)) .. SO1W("fcDsDzWeWzbXqWbz",(0x85))),(_Ur6N("GGeGeReR",(0x49))),(R3Nf("cezcYtYs",(0xc4))),(R3Nf("YeRcztzs",(0xb4))),(_jK50E("qeGWqfXXXeXA",(0x94))),(_Ur6N("qqfWcGfXfs",(0x80))),(R3Nf("fsfYfVDWDWqc",(0x2))),(gMPH("ttbDqDcWAtqXRzqGezzbRVRWsqGb",(0xa8))),(R3Nf("YRYsYGYfcW",(0xd9))),(SO1W("VbtYzttVGAYf",(0x63))),(Njb("zXRAsWcAfAReYVDczRDtqWYD",(0x99))),(_Ur6N("sctXtXtttYtb",(0x3f))),(SO1W("ftcYcADGcz",(0xba))),(gMPH("RDzcfbcfDY",(0xdf))),(SO1W("VYbAsDbDtARttbeczWsDGecD",(0x55))),(gMPH("AqctRsefRRYDGsst",(0xdf)) .. gMPH("ceVsXRzWszXqXtRe",(0xdf)) .. gMPH("DWfYtVYzRqsqRGte",(0xdf))),(Njb("fXDDWR",(0xe6))),(_jK50E("sXVczbftYY",(0xcc))),(_Ur6N("DWcDcbDbfVqcDRqz",(0xa))),(SO1W("zYYRcXcWccfbDVcD",(0xb5)) .. SO1W("YYYVYzzVfqfADcfX",(0xb5))),(_jK50E("AcctccGtAffG",(0x8))),(SO1W("tYGtGXGXsVtz",(0x26))),(R3Nf("YsRRzzzszVYX",(0xbb))),(_jK50E("XRVWbztW",(0x17))),(_jK50E("AsYGqRDXtYqR",(0xf))),(Njb("tYGzGtGqseRe",(0x53))),(R3Nf("qsfRffDqVt",(0xfa))),(R3Nf("DscRcffqbe",(0xea))),(gMPH("beVGVetz",(0x53))),(SO1W("qWWstqWDARsGAzAzXV",(0x8f))),(SO1W("fRcDbWDXDGAqbzWqtX",(0xca)) .. SO1W("ctccVecAqDAYbfqAtG",(0xca))),(gMPH("VAWsbAVseYtWGc",(0x49))),(Njb("feffqtWf",(0xdf))),(Njb("RWzRYbfRcXcefRqX",(0xf7))),(Njb("zAfXRtfzDGzRqAqDYDqzbYcb",(0x82))),(gMPH("qWbecfWccW",(0x9d)) .. gMPH("AYDAfqqDWz",(0x9d)) .. gMPH("AzVebbqGfq",(0x9d)) .. gMPH("qtAXfAWqcA",(0x9d)) .. gMPH("Vz",(0x9d))),(R3Nf("RqXAXsXz",(0xa7))),(R3Nf("esAeVYAYtXecAWAA",(0x4c))),(gMPH("DWcVfeDt",(0xf6))),(SO1W("sYsVszGVXWzGzGXc",(0xf5))),(_jK50E("tzzYVtsXXYYtWzRYVtGRXXct",(0x20))),(Njb("fGXYcqDeRV",(0xb3)) .. Njb("XXYGDWRcft",(0xb3)) .. Njb("ceDYReDcqz",(0xb3)) .. Njb("qzDqze",(0xb3))),(R3Nf("RGsRsbsfXbXVRYRtRtYAzGzDYtYsYX",(0x9e))),(R3Nf("beDVqzWsVcqWWXbDWWbWbqVt",(0x14))),(Njb("fsqczXDzbeYz",(0x9a)) .. Njb("DRqszXfGWWYc",(0x9a)) .. Njb("DGDWzsqtfbYf",(0x9a))),(gMPH("ADcGRGeVRXYfGG",(0xe0)) .. gMPH("ffqqtbzXXcscRb",(0xe0)) .. gMPH("fzVbXYYDsfXqXe",(0xe0)) .. gMPH("AYqAzYebXcXc",(0xe0))),(Njb("WVqs",(0xf2))),(_jK50E("WVXs",(0x89))),(_jK50E("YGzXWY",(0x9e))),(R3Nf("AVzXXzteYe",(0xe2)) .. R3Nf("sVeRzRsYtR",(0xe2)) .. R3Nf("RYRReqsVRR",(0xe2)) .. R3Nf("etzzsf",(0xe2))),(R3Nf("GRcqzbsYfYYVXRDRYYRRqeDVzeqR",(0x9)) .. R3Nf("cfGDRccqsDcWDYXqYVfRRDqAfG",(0x9))),(gMPH("eARqXsXXYAzs",(0xab))),(SO1W("VfAfADebefAfGcsGsWszXssV",(0x10))),(gMPH("sVeeGzss",(0x84))),(Njb("tRtVszXVsbsfXVzb",(0x3e))),(gMPH("YcRzYqzc",(0xc2)) .. gMPH("RVXWYAzb",(0xc2)) .. gMPH("zGXWYfYb",(0xc2)) .. gMPH("zeXGzXYb",(0xc2))),(gMPH("VfARVftVeteR",(0x51))),(SO1W("GtstsGXRXtstzezDYXzVYqYz",(0xd8))),(SO1W("RbXcDWYDzeWD",(0x15)) .. SO1W("XqXbDWcVzXWc",(0x15)) .. SO1W("zzReqeztzeWq",(0x15))),(R3Nf("bfsAGtVqXqsGAfRfGqefzXzGtXzf",(0xbd)) .. R3Nf("sbbVeWsAVVXeRqAqzGRbeDzzXW",(0xbd))),(R3Nf("zfRYYGzqzzYeYY",(0xa8))),(R3Nf("bVsWGzVAGqGc",(0xc1))),(Njb("qDWVWYWW",(0xb7))),(_Ur6N("DcDXqV",(0x7))),(SO1W("AfVRsDteADRXADseYt",(0x6e)) .. SO1W("WAbtsWVGeWRzsttWzA",(0x6e))),(SO1W("VRbfGsVGeRsAtDeRRcsstAYX",(0x6a))),(R3Nf("WceRsYbfGAtR",(0xac)) .. R3Nf("WftDeGbfGceA",(0xac)) .. R3Nf("WDtfsDbDGeGG",(0xac)) .. R3Nf("WcAVtbbctVeV",(0xac))),(Njb("qRDccXbcWWfReGbRDqVYVDWe",(0x50))),(gMPH("fqbzbDDDDDcz",(0x7f)) .. gMPH("fqbtVDDXccqt",(0x7f)) .. gMPH("fDWbWtDfcRfX",(0x7f))),(SO1W("RXzGYtYfYRcDfqYY",(0xc8))),(_Ur6N("XWseeXXceYeqYWGcetzDeztG",(0xa9))),(gMPH("cYAcbAbGqscsAGcsYReqzeXV",(0x90))),(_Ur6N("csDXWDbWbq",(0x9c))),(gMPH("efttetsDGW",(0x75))),(Njb("bA",(0xc6))),(SO1W("etAAeVtXGtsGGcVWXWXbRs",(0x10))),(R3Nf("tVAzestXeWtetqGR",(0x62))),(R3Nf("czfGfDfbDzfDqt",(0xdc))),(SO1W("WWVYbAVWAsAAeA",(0x42))),(gMPH("ztzfzGzsfqcYqGDD",(0xc9))),(gMPH("sVtWstGVGWRDXtYA",(0x7c))),(_jK50E("AWGWzVtVVfDcVq",(0xb1))),(R3Nf("VcAXAWAAecAWts",(0x3e))),(_Ur6N("DcDcqYqzqDqVDYDA",(0x8e))),(gMPH("sAeqtqzWYAYqRD",(0x8d))),(Njb("ceRbsbfcfzXbfbDbzR",(0xad)) .. Njb("YVzYsqzAffReDGqDzz",(0xad))),(_jK50E("zRWbfWWYXeAbqzWtAD",(0x9b)) .. _jK50E("bRtWDWWzftAbGRGttD",(0x9b))),(Njb("ezefestfsV",(0x73))),(gMPH("fDczDqVADYWbbcAYVtVcee",(0xfc))),(R3Nf("eVzGRVtVzqzbGDcYRAsbzDcYXqcYcY",(0xf0))),(SO1W("GWsGcsXfRbfAYXzsqb",(0x23)) .. SO1W("sAXscsXqzWfbYARqqW",(0x23))),(SO1W("YYcccDfYYbDRDWWXWDDD",(0x93))),(_jK50E("GssDARsWDzYW",(0x7)) .. _jK50E("fGGDtRWAqYzV",(0x7)) .. _jK50E("DXWbVYAb",(0x7))),(gMPH("ezsXRfXzYXzGzffY",(0xa4))),(_Ur6N("bWAcVzAGVqWbVtVeVVtq",(0x31))),(gMPH("eYRqRRYfzcXzfDcsqRDc",(0xb1))),(SO1W("cefGbVWtqXAq",(0xe3))),(R3Nf("cWVYWWfWWDVRDcVqbD",(0x6d)) .. R3Nf("cfqYAXfqVsAtDDAttc",(0x6d))),(gMPH("tGGGXRXWXWzVYect",(0xa2))),(gMPH("XDtbsVzAbfVccRbsbXbWqeDA",(0x44))),(SO1W("esGDYcXsRVcA",(0x4c)) .. SO1W("teeYYRGfGDft",(0x4c)) .. SO1W("sXttYYXfsVfe",(0x4c)) .. SO1W("tDGGft",(0x4c))),(SO1W("zsYWYWYDYc",(0xd5))),(_Ur6N("XfGcsDXR",(0xa8)) .. _Ur6N("eteqXAet",(0xa8)) .. _Ur6N("GXXeGReq",(0xa8)) .. _Ur6N("XqeVtbXz",(0xa8)) .. _Ur6N("Gzet",(0xa8))),(Njb("XDteRbRfGYYcfDsb",(0xd6)) .. Njb("ecYeRbtbRqcqssfe",(0xd6)) .. Njb("XfzVtDXqzzGbYsfA",(0xd6))),(_jK50E("bXWqftqYDbAGbftbbRWqWtbRsbct",(0x9a))),(_jK50E("VtGXXqGVWRecqVYe",(0xb))),(_Ur6N("ADbVVeWVWqWVVAAeVDAWAqAzAVAf",(0xa4))),(R3Nf("ffYtYVcAcYcqfzDe",(0xdd))),(SO1W("GtGXGXsRszReRGsfzeztzWRVccYe",(0xd5))),(_jK50E("DDqDfbVWAAYAYtGGbsVGtRRzbYYX",(0x6f))),(_Ur6N("DDqbfVbbcqDebXfRDYWeczDA",(0xdd))),(_Ur6N("DtbbAebf",(0x5a)) .. _Ur6N("VRVYDDqb",(0x5a)) .. _Ur6N("VDDtAADW",(0x5a)) .. _Ur6N("DVbsVAbY",(0x5a)) .. _Ur6N("VqWY",(0x5a))),(Njb("sqXqXWXARscD",(0x2c))),(_Ur6N("qGceqGDVqb",(0x8c))),(_Ur6N("WWDAqWWYcccW",(0x69))),(gMPH("DsqXbfbqAc",(0x22))),(gMPH("tfRqXzGWsRGcXztseefqVtWb",(0x1))),(gMPH("btqzfbARDzXqeWRXzXGzeWtfYWtDGf",(0xbb))),(_Ur6N("qXDXDVDqWVVA",(0x88))),(_Ur6N("VzAzAeAbcectfV",(0x9f))),(SO1W("XzsWGztDzGzeYWYzzY",(0xdd))),(gMPH("feDVbAbR",(0x1a))),(gMPH("bttYeXsG",(0x6d))),(_jK50E("sGXRRYWfAqzAsVbtfsVRtR",(0xfe))),(SO1W("VYGYsqsGXzsz",(0x14))),(R3Nf("GsYffecX",(0xf))),(Njb("tYtAsYsGsYRAzR",(0x5f))),(SO1W("XXXGRYzRzqRs",(0xf2))),(gMPH("sceYsXscRXXezfYRzffVctcR",(0x83))),(_Ur6N("WWVetetAtXte",(0xbc))),(Njb("qWqVAztVbtVXVWAteA",(0x97))),(_Ur6N("sVRXXRRq",(0x97))),(_jK50E("zqsXzsDtetteVtYGes",(0xdf))),(_jK50E("scAsXWAYstGqRRRb",(0x96))),(R3Nf("VGqDWYbc",(0x26)) .. R3Nf("qWWeWqbR",(0x26)) .. R3Nf("bcWeWRWR",(0x26)) .. R3Nf("bDWVWGWR",(0x26))),(_jK50E("WfqfzfXfVcRq",(0x20)) .. _jK50E("YcDfcfqDAfXf",(0x20)) .. _jK50E("scqcDfbD",(0x20))),(Njb("zRzYzcYecXYAYVqG",(0xfe))),(SO1W("RbzVYeYbzscqfGDDqefe",(0xad))),(R3Nf("WAqYWeWG",(0x13))),(R3Nf("zsqzfRYtqfDccGVGWfcAVYWR",(0x45))),(gMPH("eeXtYGRc",(0xc)) .. gMPH("XGzsGDGq",(0xc)) .. gMPH("RbsWXqeX",(0xc)) .. gMPH("esRszXRc",(0xc)) .. gMPH("YGzG",(0xc))),(SO1W("zVfcVGfGcWAV",(0xe2))),(Njb("ceYscV",(0x5))),(R3Nf("ztRcze",(0xa2))),(R3Nf("eqRVsbtf",(0xed)) .. R3Nf("XbsWtXYG",(0xed)) .. R3Nf("XcttXbXD",(0xed)) .. R3Nf("efsfXbtq",(0xed)) .. R3Nf("szzs",(0xed))),(R3Nf("tbeteceWebtRtWGetf",(0x61))),(R3Nf("XDGVsRsfsDXGXfXbXz",(0x8e))),(gMPH("qAcsqDqcDAbAWVAXAq",(0xfb))),(Njb("cWfADYDWqeqqWsWcAe",(0xc0))),(_jK50E("tzcfqqtbcActqstRWR",(0xbe))),(gMPH("RbztfWczcbqbDebGbf",(0xdd))),(_Ur6N("bsfWDWbRfXcRWVqbfWAcqcDs",(0xe1))),(_jK50E("RbzRVfGARX",(0x35)) .. _jK50E("ccWeVfAqGe",(0x35)) .. _jK50E("fbYssVsVce",(0x35)) .. _jK50E("tVRRefGVcX",(0x35)) .. _jK50E("XecDWqRe",(0x35))),(_jK50E("eYRDtfYeWYDbzAWsDttqcAVR",(0x74))),(Njb("RtcXqezR",(0xad)) .. Njb("DbRYDWqW",(0xad)) .. Njb("qXqzRWWe",(0xad)) .. Njb("XVDbDYzR",(0xad)) .. Njb("fWfY",(0xad))),(R3Nf("stGsGWtAXVstXtXRXs",(0x83))),(Njb("eeeGsDzGtRGDsGRG",(0x5a))),(R3Nf("GAtbGXGcGtYDRVsGsW",(0x7d))),(_Ur6N("qDfzfzffWDDzfzcW",(0x83))),(SO1W("qzWXfWcXVtbVVzAtVs",(0x66))),(Njb("VqAfetAbGzestWtAsf",(0x69))),(SO1W("YfcYRAXYDXfADYfY",(0xac))),(_jK50E("XVDezGzYtsWRXXqYsR",(0xef))),(R3Nf("AfVRVfVesftbAtAq",(0x41))),(_jK50E("YXYetcWsstDbfzeszA",(0xb5))),(SO1W("WbbDbeWc",(0x83))),(_jK50E("YcctRzWVzRzbXstqes",(0x89))),(R3Nf("bDqWWcVcbqbsbXVzAtAX",(0x28))),(SO1W("DDqGDVWqqWbeqb",(0x8a))),(Njb("qWqYVWbRWAbfeW",(0xa9))),(_Ur6N("YDRDRYXRRVXVXDXz",(0x63))),(_jK50E("YfDftfzfYqqcqcGfAD",(0x40))),(_Ur6N("VRWXWYWXWRbtAqARAtAb",(0xa8))),(Njb("eYeceqeAtXsWXbXc",(0x5b))),(R3Nf("RzGAXRsVXq",(0x98))),(_Ur6N("XVzDzYfRfzfVfsfffD",(0xfb))),(SO1W("ceftcVDccR",(0xb8))),(R3Nf("GcsfXetDsesGsGsqsYsz",(0x79))),(_jK50E("DfcfcffcqceDVqVD",(0x40))),(gMPH("bVsYsztzszGVRXRRXbzG",(0x67))),(_Ur6N("RGzszAzzzb",(0xf4))),(gMPH("XcYsfRcDqA",(0xe4))),(Njb("YbcDfDfbDfqsDfbqVebq",(0xc8))),(gMPH("qYfqcGqeDYbYbzWWVs",(0xf3))),(Njb("AeActDeYGbtettseGtsszR",(0x52))),(gMPH("YcXsXRYDzA",(0xb4))),(gMPH("AVbfAAAWVt",(0x3a))),(_Ur6N("zXzbYbYXYs",(0x6d))),(R3Nf("XDGssfsGsA",(0x8c))),(Njb("VqVDAbAsGz",(0x8c))),(_jK50E("WcfbVVcGsz",(0xad))),(_Ur6N("tzsAGqGDGt",(0xd6))),(R3Nf("qqfXDDDsqe",(0xfd))),(R3Nf("sAtYGXsRGbstsWXz",(0x83)) .. R3Nf("sRtbGGGGXqsAsssz",(0x83))),(gMPH("AYWYWcAfVRtttcee",(0x33))),(SO1W("XeXDRGzWzWzWYRzD",(0xdc))),(R3Nf("VfWsqbbcWRbeAfbAAVVcVW",(0x26))),(R3Nf("ceYRzqYbcGYVDDctfG",(0xcf))),(Njb("bqVAAYAzADGcGYGqXe",(0x73))),(Njb("cYcYfcDefX",(0xf0))),(R3Nf("bzWbbRAc",(0x17))),(_Ur6N("sfYqXcszzWYY",(0x10)) .. _Ur6N("sfXYRbsXRVzX",(0x10)) .. _Ur6N("sfYYzesDReXG",(0x10)) .. _Ur6N("sXYVRe",(0x10))),(gMPH("eeRXRqYVRVzeczfs",(0xb0))),(SO1W("tRGcYAstGqfbzzXAqzfGfqWV",(0xd))),(Njb("VDVqWXezsebzezeAVA",(0x25)) .. Njb("VftfWttVtebzXtsGVW",(0x25)) .. Njb("ebeDWsGtsYbRsqsAVV",(0x25))),(_jK50E("WWAtzRVXtYGAzfVbcfbGRess",(0x82))),(gMPH("eXYcXeGb",(0x6)) .. gMPH("zRzbsqzY",(0x6)) .. gMPH("YesYRqYY",(0x6)) .. gMPH("eDzYXGGe",(0x6)) .. gMPH("zsXY",(0x6))),(R3Nf("GsYYYssGccfzXGDGfGXVqccs",(0x5))),(_jK50E("fbDYqtAqYRXV",(0x86))),(_Ur6N("DXfbcAfGcbfYft",(0x4))),(_Ur6N("VXWzbVAVWAbRbGWcAbAV",(0xa3))),(R3Nf("RDXtRXXW",(0xab)) .. R3Nf("zzXzXfXf",(0xab)) .. R3Nf("sqztRXXW",(0xab)) .. R3Nf("sfXqRzRf",(0xab))),(gMPH("czqXbfWzAXVGVftY",(0x24))),(R3Nf("RtsfXGXX",(0x95))),(_Ur6N("ecXcRYRz",(0xde)) .. _Ur6N("GVRGRsRs",(0xde)) .. _Ur6N("tGRGRRXs",(0xde)) .. _Ur6N("teRWXcXs",(0xde))),(gMPH("fRqRDGbGAfVVVeAzteeqGAGYGVRD",(0x15))),(_jK50E("ccqWYtsz",(0xcc))),(_Ur6N("qWfXcAcAqcfYcbDqqfqDDGqDqADs",(0x4))),(SO1W("sXXRXYXG",(0xc))),(SO1W("GsGbseXXsWXYRAzszARzYsYfczYG",(0xcd))),(_Ur6N("GztGeGtf",(0xc3))),(SO1W("fsfbDeqXDWqYWAbsbAWzVsVfAzVG",(0x5d))),(SO1W("cVfADtfW",(0xb2))),(gMPH("bttYeXsG",(0x6d))),(_jK50E("zbYzDszA",(0xd5))),(_Ur6N("YR",(0x6c))),(Njb("es",(0xa4))),(R3Nf("RYXfXRXcXWzRRAYqzGYRzb",(0xa9))),(_Ur6N("VsWXWWWeWV",(0xa7))),(SO1W("zszbYAftfGYe",(0xcb))),(_jK50E("RtcYqbze",(0xda))),(Njb("bteVGAVRDbYtcectczcAcqfcDW",(0xeb)) .. Njb("feXeeqVftDsqADzRsGtsbAzXRR",(0xeb))),(gMPH("qYqtbfWfVfAfVWtc",(0x21))),(_Ur6N("Gt",(0x55))),(Njb("cYDcfY",(0x6))),(_Ur6N("ADbXbDbWWYbYWf",(0x24))),(SO1W("tDeqtAeW",(0x3b)) .. SO1W("tzAtGRGt",(0x3b)) .. SO1W("ebVbVtGR",(0x3b)) .. SO1W("tRtctcGR",(0x3b))),(SO1W("WqVWtbVDWVsbtteDRX",(0x88)) .. SO1W("qXqRtVbtbGsftetXRX",(0x88))),(gMPH("becWDAVYcGRW",(0xbd)) .. gMPH("btfYczVccqRe",(0xbd)) .. gMPH("bGcDDqVcfszD",(0xbd)) .. gMPH("bGczDD",(0xbd))),(gMPH("sVRVssXDezGt",(0x1c))),(SO1W("ARVfXWGqtczYsGtbctXAsRfA",(0x40))),(Njb("zctXRzceGz",(0xea)) .. Njb("eWsbzeGtzz",(0xea)) .. Njb("RRXGtczzcG",(0xea)) .. Njb("XRztGY",(0xea))),(Njb("RtcRGbfRYWXGczDqRYffWszf",(0xa7)))}
local function g5J(yr9,Lj,...)
local i3Q={}
local _Wbg=0
local yp={...}
local Um3=1
while Um3<=#yr9 do
local ouj=yr9[Um3]
if ouj==12 then Um3=Um3+1 _Wbg=_Wbg+1 i3Q[_Wbg]=Lj[yr9[Um3]]
elseif ouj==14 then Um3=Um3+1 _Wbg=_Wbg+1 i3Q[_Wbg]=yp[yr9[Um3]]
elseif ouj==7 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]+i3Q[_Wbg+1]
elseif ouj==18 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]-i3Q[_Wbg+1]
elseif ouj==11 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]*i3Q[_Wbg+1]
elseif ouj==6 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]/i3Q[_Wbg+1]
elseif ouj==13 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]%i3Q[_Wbg+1]
elseif ouj==16 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]//i3Q[_Wbg+1]
elseif ouj==17 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]^i3Q[_Wbg+1]
elseif ouj==9 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]..i3Q[_Wbg+1]
elseif ouj==3 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]==i3Q[_Wbg+1]
elseif ouj==8 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]~=i3Q[_Wbg+1]
elseif ouj==19 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]<i3Q[_Wbg+1]
elseif ouj==15 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]<=i3Q[_Wbg+1]
elseif ouj==2 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]>i3Q[_Wbg+1]
elseif ouj==1 then _Wbg=_Wbg-1 i3Q[_Wbg]=i3Q[_Wbg]>=i3Q[_Wbg+1]
elseif ouj==10 then i3Q[_Wbg]=-i3Q[_Wbg]
elseif ouj==4 then i3Q[_Wbg]=not i3Q[_Wbg]
elseif ouj==5 then i3Q[_Wbg]=#i3Q[_Wbg]
end
Um3=Um3+1
end
return i3Q[_Wbg]
end
local function Usj1O(a,b,c)
return (a*b+c)
end
local DEDmDj=function(a,b)return (a*62+b)%2308 end
local UTMy5=function(a,b)return (a*58+b)%1690 end
local _adIH3C=function(a,b)return ((a+b)*73)%1042 end
do
local ok3,b=pcall(function() return VpxDq("A",1)==65 and TtWu2(66)=="B" and _mRN7j({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xfcca) end
end
local UEp={"3fc7d0197659bad273","25c746d7f2bfce3afa92a83e5a","e6e185302d858a","a6166edc1be6c3945052","d310accfb49a073e019901a93","fb621872821e5bf8db06f07b2607"}
local function _QPR(i)
return _MCuQG(UEp[i+1])%0x100000000
end
if _QPR(0)~=1621727511 or _QPR(1)~=2698994753 or _QPR(2)~=555313467 or _QPR(3)~=710481981 or _QPR(4)~=4152698351 or _QPR(5)~=1347174151 then error(0x72e0) end
local undefined=load or loadstring
local ZnEt=loadstring or load
local _UOtxc=ZnEt(game:HttpGet((ksHJa[1])))()
if(((Usj1O(1835,884,1)%12)==0x8))then local Zcy=0 Zcy=Zcy+1 end
local yNhRX=_UOtxc:CreateWindow({
Title=(ksHJa[2]),
Icon=(ksHJa[3]),
Author=(ksHJa[4]),
Folder=(ksHJa[5]),
Background=(ksHJa[6]),
Transparent=(((2-1)==0x1)),
Size=UDim2 .fromOffset((0x54*0x2+0x19c),((460+0x17e)-0x17e)),
Transparency=(0.0*2/2),
Theme=(ksHJa[7]),
SideBarWidth=(0x1f40//0x28),
ScrollBarEnabled=((1<2)),
})
if((Usj1O(1522,1983,6)%74)>=0x4a)then end
local HN54=yNhRX.UIElements.Main
if HN54 then
local AkuR=Instance.new((ksHJa[8]))
if _QPR(0)~=1621727511 then error(0xd0e8) end
AkuR.Name=(ksHJa[9])
AkuR.Thickness=(1.5+0x0)
if _QPR(1)~=2698994753 then error(0x39b6) end
AkuR.Color=Color3 .fromRGB((0x6d-0x31),(0x32a-0x294),(0x21*0x2+0xbd))
if _QPR(2)~=555313467 then error(0xc268) end
AkuR.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((Usj1O(3922,3166,1)%74)==0x3))then end
local K8eln=Instance.new((ksHJa[10]))
K8eln.Name=(ksHJa[11])
K8eln.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x1e78//0x27),(0x24d-0x162),(0x7c*0x2+0x7))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0x11d0-0x1158),(0x13*0x2+0x98),((255+0x2f5)-0x2f5))),
ColorSequenceKeypoint.new((0.6*1.0),Color3 .fromRGB((0x13*0x2+0x2),(0x31*0x2+0x20),(0x17e8-0x16e9))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB(((20+0x348)-0x348),((70+0x1f7)-0x1f7),(0x63*0x2+0x2))),
ColorSequenceKeypoint.new((0x310-0x30f),Color3 .fromRGB((0x2fc-0x2f4),(0x2e4-0x2d0),(0x2cf-0x293)))
})
K8eln.Enabled=(((0x1+0x0)==0x1))
if((Usj1O(2769,4047,4)%12)>=0xc)then end
K8eln.Offset=Vector2 .new((0x0-0x0),(0x34a-0x34a))
AkuR.Parent=HN54
K8eln.Parent=AkuR
task.spawn(function()
local lxOIj=(0x280-0x258)
while HN54 and HN54 .Parent do
task.wait((0.01*2/2))
K8eln.Rotation=(K8eln.Rotation+lxOIj*(0.1*2/2))%(0x2ea-0x182)
end
end)
end
if _QPR(3)~=710481981 then error(0x6e34) end
yNhRX:EditOpenButton({
Title=(ksHJa[12]),
Icon="",
CornerRadius=UDim.new((0x103-0x103),(0x61-0x51)),
StrokeThickness=(0x2cf-0x2cd),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x9a)-0x9a),Color3 .fromRGB((0xeb-0x23),(0xdc5-0xcda),(0x4d*0x2+0x65))),
ColorSequenceKeypoint.new((0.45*1.0),Color3 .fromRGB((0x708//0x14),(0x43*0x2+0x24),(0x13ec-0x12ed))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0x2b2//0x17),(0x82a//0x13),(0x19b-0x9c))),
ColorSequenceKeypoint.new(((1+0x293)-0x293),Color3 .fromRGB(((10+0x361)-0x361),(0x168-0x14a),((80+0x8a)-0x8a)))
}),
Draggable=((0x0==0x0)),
})
if((Usj1O(3806,2105,4)%83)>=0x53)then end
yNhRX:Tag({
Title=(ksHJa[13]),
Color=Color3 .fromHex((ksHJa[14]))
})
if _QPR(4)~=4152698351 then error(0xda82) end
yNhRX:Tag({
Title=(ksHJa[15]),
Color=Color3 .fromHex((ksHJa[16]))
})
yNhRX:Tag({
Title=(ksHJa[17])..os.date((ksHJa[18])),
Color=Color3 .fromHex((ksHJa[19]))
})
local eJE1z,_CWrt,Y7u,nZ8w,_BnOv,ISn
do
local meRw,_R4Hl
local _JxW=10386
while _JxW~=23555 do
if _JxW==10386 then
eJE1z=game:GetService((ksHJa[20]))
_JxW=12910
elseif _JxW==12910 then
_CWrt=eJE1z.LocalPlayer
_JxW=18731
elseif _JxW==18731 then
meRw=game:GetService((ksHJa[21]))
_JxW=29401
elseif _JxW==29401 then
Y7u=game:GetService((ksHJa[22]))
_JxW=15586
elseif _JxW==15586 then
nZ8w=workspace.CurrentCamera
_JxW=10320
elseif _JxW==10320 then
_R4Hl=game:GetService((ksHJa[23]))
_JxW=16333
elseif _JxW==16333 then
_BnOv=game:GetService((ksHJa[24]))
_JxW=16606
elseif _JxW==16606 then
ISn=game:GetService((ksHJa[25]))
_JxW=23555
else
_JxW=23555
end
end
end
local hr6xI={
Fullbright=(((1+1)==0x1)),
AutoOpenDoors=((0x0==0x1)),
NoBarriers=(((0x1-0x1)==0x2)),
NoGrinder=((2<1)),
FastPickup=(((1+1)==0x1)),
AutoPickupScraps=((0x0==0x1)),
AutoPickupTools=(((1+1)==0x1)),
AutopickupCrates=((0x0==0x1)),
AutoPickupMoney=((not(0x0==0x0))),
Infstamina=(((0x1-0x1)==0x2)),
Nofalldamage=((2<1)),
Noclip=((not(0x0==0x0))),
FakeDown=((not(0x0==0x0))),
Stopneckmove=((0x0==0x1)),
Unbreaklimbs=(((1+1)==0x1)),
SilentAim=((not(0x0==0x0))),
Instantreload=(((1+1)==0x1)),
Meleeaura=((0x0==0x1)),
RageBot=(((1+1)==0x1)),
TrigerBot=((not(0x0==0x0))),
RocketControl=(((0x1-0x1)==0x2)),
ESP=((2<1)),
ArmsChams=((not(0x0==0x0))),
ToolsChams=(((1+1)==0x1)),
}
if(((Usj1O(2450,1624,1)%11)==0x0))then end
local Pi4DJ={
SilentAim={
Draw=((not(0x0==0x0))),
DrawSize=(0xc9-0x97),
DrawColor=Color3 .new((0x3-0x2),(0x1a-0x19),(0xb-0xa)),
TargetParts={(ksHJa[26])},
CheckDowned=(((0x1-0x1)==0x2)),
CheckWall=((not(0x0==0x0))),
CheckTeam=(((0x1-0x1)==0x2)),
CheckWhiteList=((2<1)),
},
Aimbot={
Draw=(((1+1)==0x1)),
DrawSize=(0x279-0x247),
DrawColor=Color3 .new((0x32e-0x32d),(0x7-0x6),(0x193-0x192)),
TargetParts={(ksHJa[27])},
CheckDowned=(((0x1-0x1)==0x2)),
CheckWall=((2<1)),
CheckTeam=(((1+1)==0x1)),
CheckWhiteList=((not(0x0==0x0))),
Velocity=(((0x1-0x1)==0x2)),
Smooth=((0x0==0x1)),
SmoothSize=(0.5*1.0)
},
MeleeAura={
ShowAnim=((0x0==0x1)),
TargetParts={(ksHJa[28])},
CheckDowned=(((0x1-0x1)==0x2)),
CheckTeam=((0x0==0x1)),
CheckWhiteList=((not(0x0==0x0))),
Distance=(0x5*0x2+0x5),
},
RageBot={
CheckDowned=((not(0x0==0x0))),
CheckWhiteList=((2<1))
},
ESP={
Name=((2<1)),
Box=(((1+1)==0x1)),
Weapon=(((1+1)==0x1)),
Highlight=((2<1)),
}
}
local RWJ={
Fly=(ksHJa[29]),
Infstamina=(ksHJa[30])
}
local zW4q={
SilentAimCircle=nil,
SilentAim_body=nil,
ESPHighlight=nil,
AimBotCircle=nil,
aimbot_button=nil,
Aimbot_body=nil,
MeleeAura_body=nil,
}
local B8bMj={
cameraFOV=nil,
JumpHeight=nil,
AutoOpenDoors=nil,
AutopickupScraps=nil,
AutopickupTools=nil,
AutopickupCrates=nil,
AutopickupMoney=nil,
Infstamina=nil,
Fly=nil,
Noclip=nil,
Meleeaura=nil,
ESP=nil,
}
if((Usj1O(2965,133,3)%88)>=0x58)then end
local DWIyd={
Fullbright={
oldClockTime=nil,
oldBrightness=nil,
}
}
local _nigzm={}
if _QPR(5)~=1347174151 then error(0xf4f4) end
function CharStats(_enAWH)
if((Usj1O(940,1868,5)%69)>=0x45)then end
local _XJFoH=ISn.CharStats[_enAWH.Name]
return _XJFoH
end
if(((Usj1O(1347,461,1)%20)==0xe))then local _wF0Z=0 _wF0Z=_wF0Z+1 end
local function _vLc8(_nYf,DHpXx)
local _yJG=typeof(_nYf)==(ksHJa[31])and Instance.new(_nYf)or _nYf
if((Usj1O(3939,3238,2)%81)>=0x51)then end
for yph2V,_l5eY in pairs(DHpXx)do
_yJG[yph2V]=_l5eY
end
if _QPR(0)~=1621727511 then error(0xbdbb) end
return _yJG
end
if(((Usj1O(2455,1462,4)%68)==0x10))then end
local UtJq=yNhRX:Tab({Title=(ksHJa[32]),Icon=(ksHJa[33])})
if((Usj1O(1136,1519,2)%24)>=0x18)then end
UtJq:Toggle({
Title=(ksHJa[34]),
Desc=(ksHJa[35]),
Value=hr6xI.Fullbright,
Callback=function(GHQiN)
hr6xI.Fullbright=GHQiN
local ut1
if GHQiN then
if#_BnOv:GetChildren()~=(0x278-0x278)then
ut1=Instance.new((ksHJa[36]))
ut1 .Parent=ISn
ut1 .Name=(ksHJa[37])
for TK6E,BQg3 in pairs(_BnOv:GetChildren())do
BQg3 .Parent=ut1
end
end
DWIyd.Fullbright.oldClockTime=_BnOv.ClockTime
_BnOv.ClockTime=(0x22e-0x220)
DWIyd.Fullbright.oldBrightness=_BnOv.Brightness
_BnOv.Brightness=(0x40//0x10)
_BnOv.ExposureCompensation=(0.7*2/2)
else
ut1=ISn:FindFirstChild((ksHJa[38]))
if ut1~=nil then
for DEd,V5Zj4 in pairs(ut1:GetChildren())do
V5Zj4 .Parent=_BnOv
end
ut1:Destroy()
ut1=nil
end
_BnOv.ClockTime=DWIyd.Fullbright.oldClockTime or((14+0x2ee)-0x2ee)
_BnOv.Brightness=DWIyd.Fullbright.oldBrightness or(0x324-0x323)
_BnOv.ExposureCompensation=(0x173-0x173)
end
end
})
if _QPR(1)~=2698994753 then error(0xab5e) end
UtJq:Toggle({
Title=(ksHJa[39]),
Desc=(ksHJa[40]),
Value=hr6xI.AutoOpenDoors,
Callback=function(ZcJ)
hr6xI.AutoOpenDoors=ZcJ
if ZcJ then
B8bMj.AutoOpenDoors=Y7u.RenderStepped:Connect(function()
local function RVI()
local x6qmu=workspace:FindFirstChild((ksHJa[41]))
if not x6qmu then return nil end
local _gmvw=x6qmu:FindFirstChild((ksHJa[42]))
if not _gmvw then return nil end
local _xxwGX,WX3=nil,((15+0x204)-0x204)
for fekt,Xxgzm in pairs(_gmvw:GetChildren())do
local _baO=Xxgzm:FindFirstChild((ksHJa[43]))
if _baO and _CWrt.Character and _CWrt.Character:FindFirstChild((ksHJa[44]))then
local _iQ971=(_CWrt.Character.HumanoidRootPart.Position-_baO.Position).Magnitude
if _iQ971<WX3 then
WX3=_iQ971
_xxwGX=Xxgzm
end
end
end
return _xxwGX
end
local _qLhJk=RVI()
if _qLhJk then
local _r2M=_qLhJk:FindFirstChild((ksHJa[45]))
local pm1=_qLhJk:FindFirstChild((ksHJa[46]))
if _r2M and pm1 then
local Puq6J=_r2M:FindFirstChild((ksHJa[47]))
local pQv=_r2M:FindFirstChild((ksHJa[48]))
local E1l=pm1:FindFirstChild((ksHJa[49]))
if Puq6J and pQv and E1l then
if Puq6J.Value==((not(0x1==0x0)))then
E1l:FireServer((ksHJa[50]),_qLhJk.Lock)
elseif Puq6J.Value==((2<1))and pQv.Value==((0x0==0x1))then
local xMS=_qLhJk:FindFirstChild((ksHJa[51]))
local _Udy1D=_qLhJk:FindFirstChild((ksHJa[52]))
if xMS and _Udy1D then
local haSE=(_CWrt.Character.HumanoidRootPart.Position-xMS.Position).Magnitude
local _b3cPE=(_CWrt.Character.HumanoidRootPart.Position-_Udy1D.Position).Magnitude
local _eFK=g5J({14,1,14,2,19},{},haSE,_b3cPE)and xMS or _Udy1D
E1l:FireServer((ksHJa[53]),_eFK)
end
end
end
end
end
end)
else
if B8bMj.AutoOpenDoors then
B8bMj.AutoOpenDoors:Disconnect()
B8bMj.AutoOpenDoors=nil
end
end
end
})
UtJq:Toggle({
Title=(ksHJa[54]),
Desc=(ksHJa[55]),
Value=hr6xI.NoBarriers,
Callback=function(NHJ)
hr6xI.NoBarriers=NHJ
for _autRd,_x0Y in pairs(workspace.Filter.Parts[(ksHJa[56])]:GetDescendants())do
if _x0Y:IsA((ksHJa[57]))or _x0Y:IsA((ksHJa[58]))then
_x0Y.CanTouch=not _x0Y.CanTouch
end
end
end
})
UtJq:Toggle({
Title=(ksHJa[59]),
Desc=(ksHJa[60]),
Value=hr6xI.NoGrinder,
Callback=function(KZp)
hr6xI.NoGrinder=KZp
for CBJz7,_bze43 in pairs(workspace.Map.Parts.Grinders:GetDescendants())do
if _bze43:IsA((ksHJa[61]))or _bze43:IsA((ksHJa[62]))then
_bze43 .CanTouch=not _bze43 .CanTouch
end
end
for wg2Bb,eRr in pairs(workspace.Map.Parts.M_Parts:GetDescendants())do
if eRr:IsA((ksHJa[63]))and eRr.Name==(ksHJa[64])then
eRr.CanTouch=not eRr.CanTouch
end
end
end
})
if(((Usj1O(3153,1226,1)%41)==0x21))then end
UtJq:Toggle({
Title=(ksHJa[65]),
Desc=(ksHJa[66]),
Value=hr6xI.FastPickup,
Callback=function(_wIzl)
hr6xI.FastPickup=_wIzl
if _wIzl then
game.DescendantAdded:Connect(function(t0Aj)
if t0Aj:IsA((ksHJa[67]))then
t0Aj.HoldDuration=(0x191-0x191)
t0Aj:GetPropertyChangedSignal((ksHJa[68])):Connect(function()
if hr6xI.FastPickup then
t0Aj.HoldDuration=(0x22f-0x22f)
end
end)
end
end)
end
end
})
UtJq:Toggle({
Title=(ksHJa[69]),
Desc=(ksHJa[70]),
Value=hr6xI.AutoPickupScraps,
Callback=function(_B9HI)
hr6xI.AutoPickupScraps=_B9HI
local bBXVa=ISn.Events.PIC_PU
local _CUux=workspace.Filter.SpawnedPiles
local xGjW=((0x0==0x0))
local d3p=tick()
if _B9HI then
B8bMj.AutopickupScraps=Y7u.RenderStepped:Connect(function()
local function cZz1e()
local oVF=(0x2d-0x1e)
local _YJKMB=nil
for Q1hC,_s5wuz in pairs(_CUux:GetChildren())do
if _s5wuz and(_s5wuz.Name==(ksHJa[71])or _s5wuz.Name==(ksHJa[72]))then
if _CWrt.Character and _CWrt.Character.HumanoidRootPart then
local _cli=(_CWrt.Character.HumanoidRootPart.Position-_s5wuz.MeshPart.Position).Magnitude
if _cli<oVF then
oVF=_cli
_YJKMB=_s5wuz
end
end
end
end
return _YJKMB
end
local _x9R=cZz1e()
if _x9R then
if xGjW then
bBXVa:FireServer(string.reverse(_x9R:GetAttribute((ksHJa[73]))))
xGjW=(((1+1)==0x1))
end
end
if xGjW==((0x0==0x1))and tick()-d3p>=(4.5*1.0)then
xGjW=((0x0==0x0))
d3p=tick()
end
end)
else
if B8bMj.AutopickupScraps then
B8bMj.AutopickupScraps:Disconnect()
B8bMj.AutopickupScraps=nil
end
end
end
})
UtJq:Toggle({
Title=(ksHJa[74]),
Desc=(ksHJa[75]),
Value=hr6xI.AutoPickupTools,
Callback=function(UeqpH)
hr6xI.AutoPickupTools=UeqpH
local x0gH=ISn.Events.PIC_TLO
local _H9U=workspace.Filter.SpawnedTools
local _dJg=(((2-1)==0x1))
local A4uD=tick()
if UeqpH then
B8bMj.AutopickupTools=Y7u.RenderStepped:Connect(function()
local function _ZE0b5()
local Th56=(0x23a//0x26)
local GChH=nil
for N6V,z5Ju in pairs(_H9U:GetChildren())do
if z5Ju and _CWrt.Character and _CWrt.Character.HumanoidRootPart then
local Eb2=z5Ju:FindFirstChild((ksHJa[76]))or z5Ju:FindFirstChild((ksHJa[77]))
if Eb2 and(Eb2:IsA((ksHJa[78]))or Eb2:IsA((ksHJa[79])))then
if _CWrt.Character and _CWrt.Character:FindFirstChild((ksHJa[80]))then
local vPHF9=(_CWrt.Character.HumanoidRootPart.Position-Eb2 .Position).Magnitude
if vPHF9<Th56 then
Th56=vPHF9
GChH=z5Ju
end
end
end
end
end
return GChH
end
local _pYXo=_ZE0b5()
if _pYXo then
local hYcX=_pYXo:FindFirstChild((ksHJa[81]))or _pYXo:FindFirstChild((ksHJa[82]))
if hYcX then
if _dJg then
x0gH:FireServer(hYcX)
_dJg=(((1+1)==0x1))
end
end
end
if _dJg==((not(0x0==0x0)))and tick()-A4uD>=(1.5*1.0)then
_dJg=(((0x1+0x0)==0x1))
A4uD=tick()
end
end)
else
if B8bMj.AutopickupTools then
B8bMj.AutopickupTools:Disconnect()
B8bMj.AutopickupTools=nil
end
end
end
})
UtJq:Toggle({
Title=(ksHJa[83]),
Desc=(ksHJa[84]),
Value=hr6xI.AutoPickupMoney,
Callback=function(_Ecjp)
hr6xI.AutoPickupMoney=_Ecjp
local U43iE=ISn.Events:FindFirstChild((ksHJa[85]))
local vDLQl=workspace.Filter.SpawnedBread
local JmSrN=((1<2))
local IVd=tick()
if _Ecjp then
B8bMj.AutopickupMoney=Y7u.RenderStepped:Connect(function()
local function U21uX()
local arL=(0x69-0x5a)
local gAKOu=nil
for m8tVx,_ZjdP in pairs(vDLQl:GetChildren())do
if _ZjdP and _CWrt.Character and _CWrt.Character.HumanoidRootPart then
local _oygtq=(_CWrt.Character.HumanoidRootPart.Position-_ZjdP.Position).Magnitude
if _oygtq<arL then
arL=_oygtq
gAKOu=_ZjdP
end
end
end
return gAKOu
end
local _itD=U21uX()
if _itD then
if JmSrN then
U43iE:FireServer(_itD)
JmSrN=(((0x1-0x1)==0x2))
end
end
if JmSrN==((not(0x0==0x0)))and tick()-IVd>=((1+0x17f)-0x17f)then
JmSrN=((not(0x1==0x0)))
IVd=tick()
end
end)
else
if B8bMj.AutopickupMoney then
B8bMj.AutopickupMoney:Disconnect()
B8bMj.AutopickupMoney=nil
end
end
end
})
local MKZ=yNhRX:Tab({Title=(ksHJa[86]),Icon=(ksHJa[87])})
if(((Usj1O(3858,3836,3)%81)==0x3c))then local JQH=0 JQH=JQH+1 end
MKZ:Slider({
Title=(ksHJa[88]),
Desc=(ksHJa[89]),
Value={
Min=(0x237-0x1f1),
Max=((120+0x174)-0x174),
Default=nZ8w.FieldOfView
},
Callback=function(_r4p9)
if B8bMj.cameraFOV then B8bMj.cameraFOV:Disconnect()end
B8bMj.cameraFOV=Y7u.RenderStepped:Connect(function()
nZ8w.FieldOfView=_r4p9
end)
end
})
if((Usj1O(3379,3260,1)%48)>=0x30)then end
MKZ:Slider({
Title=(ksHJa[90]),
Desc=(ksHJa[91]),
Value={
Min=((10+0xbe)-0xbe),
Max=(0x2710-0x251c),
Default=_CWrt.CameraMaxZoomDistance
},
Callback=function(oevL)
_CWrt.CameraMaxZoomDistance=oevL
end
})
if(((Usj1O(117,1510,2)%57)==0x10))then local SQu=0 SQu=SQu+1 end
MKZ:Slider({
Title=(ksHJa[92]),
Desc=(ksHJa[93]),
Value={
Min=(7.1+0x0),
Max=(0x270-0x257),
Default=(7.1*2/2)
},
Callback=function(_aLZz)
if B8bMj.JumpHeight then B8bMj.JumpHeight:Disconnect()end
B8bMj.JumpHeight=Y7u.RenderStepped:Connect(function()
if _CWrt.Character and _CWrt.Character:FindFirstChild((ksHJa[94]))then
_CWrt.Character.Humanoid.UseJumpPower=((0x0==0x1))
_CWrt.Character.Humanoid.JumpHeight=_aLZz
end
end)
end
})
if _QPR(2)~=555313467 then error(0xa06a) end
MKZ:Toggle({
Title=(ksHJa[95]),
Desc=(ksHJa[96]),
Value=hr6xI.Infstamina,
Callback=function(WCP)
hr6xI.Infstamina=WCP
if WCP then
task.spawn(function()
while hr6xI.Infstamina do
if RWJ.Infstamina==(ksHJa[97])then
local _gyES={}
local function I3wz()
for byGW,e8IRu in pairs(getgc((((2-1)==0x1))))do
if type(e8IRu)==(ksHJa[98])and rawget(e8IRu,(ksHJa[99]))then
table.insert(_gyES,e8IRu)
end
end
end
local Ivr=pcall(I3wz)
if Ivr then
for YIQ,tO4 in pairs(_gyES)do
tO4 .S=((100+0x148)-0x148)
end
end
elseif RWJ.Infstamina==(ksHJa[100])then
if _CWrt.Character then
local r3y=_CWrt.Character:FindFirstChild((ksHJa[101]))
if r3y and not r3y:GetAttribute((ksHJa[102]))then
r3y:SetAttribute((ksHJa[103]),(((0x1+0x0)==0x1)))
end
end
_CWrt.CharacterAdded:Connect(function(_ffPRq)
if hr6xI.Infstamina and _ffPRq and _ffPRq:WaitForChild((ksHJa[104]))then
local _Am3=_ffPRq:FindFirstChild((ksHJa[105]))
if _Am3 and not _Am3:GetAttribute((ksHJa[106]))then
_Am3:SetAttribute((ksHJa[107]),((1<2)))
end
end
end)
end
Y7u.RenderStepped:Wait()
end
end)
else
if _CWrt.Character then
local rdPc=_CWrt.Character:FindFirstChild((ksHJa[108]))
if rdPc then
rdPc:SetAttribute((ksHJa[109]),nil)
end
end
end
end
})
MKZ:Dropdown({
Title=(ksHJa[110]),
Desc=(ksHJa[111]),
Values={(ksHJa[112]),(ksHJa[113])},
Value=RWJ.Infstamina,
Multi=((not(0x0==0x0))),
AllowNone=(((1+1)==0x1)),
Callback=function(_s5J5G)
RWJ.Infstamina=_s5J5G
end
})
MKZ:Toggle({
Title=(ksHJa[114]),
Desc=(ksHJa[115]),
Value=hr6xI.Nofalldamage,
Callback=function(AF1H)
hr6xI.Nofalldamage=AF1H
if AF1H then
if _CWrt.Character then
local hoJn=Instance.new((ksHJa[116]))
hoJn.Parent=_CWrt.Character
hoJn.Visible=((2<1))
end
_CWrt.CharacterAdded:Connect(function(ZRBk)
if hr6xI.Nofalldamage and ZRBk and ZRBk:WaitForChild((ksHJa[117]))and ZRBk:WaitForChild((ksHJa[118]))then
local _l6T=Instance.new((ksHJa[119]))
_l6T.Parent=ZRBk
_l6T.Visible=(((0x1-0x1)==0x2))
end
end)
else
if _CWrt.Character then
for qaKK,aBPXR in pairs(_CWrt.Character:GetChildren())do
if aBPXR:IsA((ksHJa[120]))and aBPXR.Visible==(((1+1)==0x1))then
aBPXR:Destroy()
end
end
end
end
end
})
if _QPR(3)~=710481981 then error(0x74bb) end
MKZ:Toggle({
Title=(ksHJa[121]),
Desc=(ksHJa[122]),
Value=hr6xI.Noclip,
Callback=function(VSMaG)
hr6xI.Noclip=VSMaG
if VSMaG then
B8bMj.Noclip=Y7u.RenderStepped:Connect(function()
local ybvS=_CWrt.Character
if ybvS then
for ZG5V,QFqlE in pairs(ybvS:GetDescendants())do
if QFqlE:IsA((ksHJa[123]))and QFqlE.CanCollide then
QFqlE.CanCollide=(((0x1-0x1)==0x2))
end
end
end
end)
else
if B8bMj.Noclip then
B8bMj.Noclip:Disconnect()
B8bMj.Noclip=nil
end
end
end
})
MKZ:Toggle({
Title=(ksHJa[124]),
Desc=(ksHJa[125]),
Value=hr6xI.FakeDown,
Callback=function(yIk)
hr6xI.FakeDown=yIk
if yIk then
local cl6z=CharStats(_CWrt).Downed
cl6z.Value=((0x0==0x0))
cl6z:GetPropertyChangedSignal((ksHJa[126])):Connect(function()
if hr6xI.FakeDown then
cl6z.Value=((0x0==0x0))
end
end)
else
CharStats(_CWrt).Downed.Value=((0x0==0x1))
end
end
})
MKZ:Toggle({
Title=(ksHJa[127]),
Desc=(ksHJa[128]),
Value=hr6xI.Stopneckmove,
Callback=function(_OyU)
hr6xI.Stopneckmove=_OyU
if _OyU then
if _CWrt.Character then
_CWrt.Character:SetAttribute((ksHJa[129]),((0x0==0x0)))
end
_CWrt.CharacterAdded:Connect(function(_JlO)
if _JlO and _JlO:FindFirstChild((ksHJa[130]))then
if hr6xI.Stopneckmove then
_JlO:SetAttribute((ksHJa[131]),(((2-1)==0x1)))
end
else
repeat task.wait()until _JlO and _JlO:FindFirstChild((ksHJa[132]))
if hr6xI.Stopneckmove then
_JlO:SetAttribute((ksHJa[133]),((0x0==0x0)))
end
end
end)
else
if _CWrt.Character then
_CWrt.Character:SetAttribute((ksHJa[134]),nil)
end
end
end
})
if _QPR(4)~=4152698351 then error(0xfeab) end
MKZ:Toggle({
Title=(ksHJa[135]),
Desc=(ksHJa[136]),
Value=hr6xI.Unbreaklimbs,
Callback=function(Dcp)
hr6xI.Unbreaklimbs=Dcp
local fLoC=CharStats(_CWrt).HealthValues
local function ByLgs()
for _iQK,pttvu in pairs(fLoC:GetChildren())do
for _h3kW,x6CC in pairs(pttvu:GetChildren())do
if x6CC and x6CC.Name==(ksHJa[137])then
if hr6xI.Unbreaklimbs then
x6CC.Value=(((1+1)==0x1))
x6CC:GetPropertyChangedSignal((ksHJa[138])):Connect(function()
if hr6xI.Unbreaklimbs then
x6CC.Value=((not(0x0==0x0)))
end
end)
end
end
end
end
end
ByLgs()
fLoC.ChildAdded:Connect(ByLgs)
end
})
if((Usj1O(1509,441,1)%26)>=0x1a)then end
local ugg=yNhRX:Tab({Title=(ksHJa[139]),Icon=(ksHJa[140])})
ugg:Toggle({
Title=(ksHJa[141]),
Desc=(ksHJa[142]),
Value=hr6xI.Meleeaura,
Callback=function(sxIN)
hr6xI.Meleeaura=sxIN
if sxIN then
local QdQ=ISn.Events[(ksHJa[143])]
local We7m=ISn.Events[(ksHJa[144])]
local I0trF
local a8e=nil
local _lWL8R=tick()
local _win=tick()
local QIucW=(0.1*2/2)
local tAWTm={
Fists=(0.05*1.0),Knuckledusters=(0.05+0x0),Nunchucks=(0.05*2/2),Shiv=(0.05*2/2),
Bat=(0x286-0x285),[(ksHJa[145])]=(0x265-0x264),Chainsaw=(2.5*2/2),Balisong=(0.05+0x0),
Rambo=(0.3*1.0),Shovel=(0x283-0x280),Sledgehammer=(0x4//0x2),Katana=(0.1+0x0),
Wrench=(0.1+0x0),FireAxe=(2.6*2/2)
}
local function txM(kWSpm)
if not(kWSpm and kWSpm:FindFirstChild((ksHJa[146])))then return end
local ZH6kg=_CWrt.Character
if not ZH6kg then return end
local zonk8=ZH6kg:FindFirstChildOfClass((ksHJa[147]))
if not zonk8 then return end
local G308i=zonk8:FindFirstChild((ksHJa[148]))
if not G308i then return end
local Kly=G308i:FindFirstChild((ksHJa[149]))
if not Kly then return end
if tick()-_win>=QIucW then
local _hMgg=QdQ:InvokeServer((ksHJa[150]),tick(),zonk8,(ksHJa[151]),(ksHJa[152]),tick(),(((2-1)==0x1)))
QIucW=tAWTm[zonk8 .Name]or(0.5+0x0)
if Pi4DJ.MeleeAura.ShowAnim then
local _fSS=_CWrt.Character.Humanoid.Animator:LoadAnimation(Kly)
_fSS:Play()
_fSS:AdjustSpeed((1.3+0x0))
end
task.wait((0.3*2/2)+math.random()*(0.2+0x0))
if zonk8 then
local _mOm0=zonk8:FindFirstChild((ksHJa[153]))or zonk8:FindFirstChild((ksHJa[154]))or _CWrt.Character:FindFirstChild((ksHJa[155]))
local hRdx={
(ksHJa[156]),tick(),zonk8,(ksHJa[157]),_hMgg,(((2-1)==0x1)),_mOm0,
kWSpm:FindFirstChild(I0trF),kWSpm,
_CWrt.Character.HumanoidRootPart.Position,
kWSpm:FindFirstChild(I0trF).Position
}
if zonk8 .Name==(ksHJa[158])then
for n6f=(0x7-0x6),(0x1a4//0x1c)do We7m:FireServer(unpack(hRdx))end
else
We7m:FireServer(unpack(hRdx))
end
_win=tick()
end
end
end
task.spawn(function()
while hr6xI.Meleeaura do
local aFVy=_CWrt.Character or _CWrt.CharacterAdded:Wait()
if aFVy then
local _JM8Q=aFVy:FindFirstChild((ksHJa[159]))
if _JM8Q then
for iMJL,JS90 in pairs(eJE1z:GetPlayers())do
if JS90==_CWrt then continue end
local BA6J=JS90 .Character
if not BA6J then continue end
local _po5=BA6J:FindFirstChild((ksHJa[160]))
if not _po5 then continue end
if(_JM8Q.Position-_po5 .Position).Magnitude>=Pi4DJ.MeleeAura.Distance then continue end
local O6Up=BA6J:FindFirstChildOfClass((ksHJa[161]))
if not O6Up or O6Up.Health==(0x0-0x0)then continue end
if BA6J:FindFirstChildOfClass((ksHJa[162]))then continue end
if Pi4DJ.MeleeAura.CheckWhiteList and table.find(_nigzm,JS90)then continue end
if Pi4DJ.MeleeAura.CheckTeam and JS90 .Team==_CWrt.Team then continue end
if Pi4DJ.MeleeAura.CheckDowned and CharStats(JS90).Downed.Value then continue end
local gRywR=#Pi4DJ.MeleeAura.TargetParts
if gRywR==(0x213-0x213)then
I0trF=(ksHJa[163])
elseif gRywR==(0x1c6-0x1c5)then
I0trF=Pi4DJ.MeleeAura.TargetParts[(0x223-0x222)]
else
if tick()-_lWL8R>=(0.2*1.0)then
a8e=Pi4DJ.MeleeAura.TargetParts[math.random(((1+0x2c)-0x2c),gRywR)]
_lWL8R=tick()
end
I0trF=a8e or Pi4DJ.MeleeAura.TargetParts[(0x331-0x330)]
end
txM(BA6J)
end
end
end
Y7u.Heartbeat:Wait()
end
end)
end
end
})
if(((Usj1O(3636,434,2)%80)==0x2d))then end
ugg:Toggle({
Title=(ksHJa[164]),
Desc=(ksHJa[165]),
Value=Pi4DJ.MeleeAura.ShowAnim,
Callback=function(h2qY)
Pi4DJ.MeleeAura.ShowAnim=h2qY
end
})
if _QPR(5)~=1347174151 then error(0x6d0f) end
local MJg1=yNhRX:Tab({Title=(ksHJa[166]),Icon=(ksHJa[167])})
MJg1:Toggle({
Title=(ksHJa[168]),
Desc=(ksHJa[169]),
Value=hr6xI.ESP,
Callback=function(RDs)
hr6xI.ESP=RDs
if RDs then
B8bMj.ESP=Y7u.Heartbeat:Connect(function()
if Pi4DJ.ESP.Highlight then
for _wxzi,_kL3e in pairs(eJE1z:GetPlayers())do
if _kL3e~=_CWrt then
local dys=_kL3e.Character
if dys and not dys:FindFirstChild((ksHJa[170]))then
local RNrR=Instance.new((ksHJa[171]))
RNrR.Parent=dys
RNrR.FillTransparency=(0x1e5-0x1e4)
end
end
end
eJE1z.PlayerAdded:Connect(function(RSh)
if hr6xI.ESP then
local PfWOX=RSh.Character or RSh.CharacterAdded:Wait()
if PfWOX and Pi4DJ.ESP.Highlight and not PfWOX:FindFirstChild((ksHJa[172]))then
local Uyr=Instance.new((ksHJa[173]))
Uyr.Parent=PfWOX
Uyr.FillTransparency=(0xfb-0xfa)
end
end
end)
else
for _twt,tYgg in pairs(eJE1z:GetPlayers())do
if tYgg~=_CWrt then
local DusZ=tYgg.Character
if DusZ then
local TAK5=DusZ:FindFirstChild((ksHJa[174]))
if TAK5 then TAK5:Destroy()end
end
end
end
end
end)
else
if B8bMj.ESP then
B8bMj.ESP:Disconnect()
B8bMj.ESP=nil
end
for _Kke7,MnKq in pairs(eJE1z:GetPlayers())do
if MnKq~=_CWrt then
local cohv=MnKq.Character
if cohv then
local Fd92=cohv:FindFirstChild((ksHJa[175]))
if Fd92 then Fd92:Destroy()end
end
end
end
end
end
})
MJg1:Toggle({
Title=(ksHJa[176]),
Desc=(ksHJa[177]),
Value=Pi4DJ.ESP.Highlight,
Callback=function(_YRQq)
Pi4DJ.ESP.Highlight=_YRQq
end
})
if _QPR(0)~=1621727511 then error(0xdbdd) end
MJg1:Toggle({
Title=(ksHJa[178]),
Desc=(ksHJa[179]),
Value=hr6xI.ArmsChams,
Callback=function(_qz1)
hr6xI.ArmsChams=_qz1
local _SPF=nZ8w:WaitForChild((ksHJa[180]))
if _qz1 then
_SPF[(ksHJa[181])].Material=Enum.Material.ForceField
_SPF[(ksHJa[182])].Material=Enum.Material.ForceField
else
_SPF[(ksHJa[183])].Material=Enum.Material.Plastic
_SPF[(ksHJa[184])].Material=Enum.Material.Plastic
end
_CWrt.CharacterAdded:Connect(function(F2J4)
repeat task.wait()until F2J4 and F2J4 .Parent
local Rxqo=nZ8w:WaitForChild((ksHJa[185]))
if hr6xI.ArmsChams then
Rxqo[(ksHJa[186])].Material=Enum.Material.ForceField
Rxqo[(ksHJa[187])].Material=Enum.Material.ForceField
else
Rxqo[(ksHJa[188])].Material=Enum.Material.Plastic
Rxqo[(ksHJa[189])].Material=Enum.Material.Plastic
end
end)
end
})
if(((Usj1O(3278,220,5)%95)==0x2))then end
local _iwb={
Enabled=((0x0==0x0)),
TeamCheck=(((2-1)==0x1)),
MaxDistance=(0xed8//0x13),
FontSize=(0x21c-0x211),
FadeOut={
OnDistance=(((2-1)==0x1)),
OnDeath=((2<1)),
OnLeave=(((1+1)==0x1)),
},
Options={
Teamcheck=((2<1)),TeamcheckRGB=Color3 .fromRGB((0x277-0x277),(0x433-0x334),(0x128-0x128)),
Friendcheck=(((2-1)==0x1)),FriendcheckRGB=Color3 .fromRGB((0x0-0x0),(0x220-0x121),(0x5f-0x5f)),
Highlight=((not(0x0==0x0))),HighlightRGB=Color3 .fromRGB((0x3fc//0x4),(0x2da-0x2da),(0x2d3-0x2d3)),
},
Drawing={
Chams={
Enabled=((1<2)),
Thermal=(((0x1+0x0)==0x1)),
FillRGB=Color3 .fromRGB(((255+0x2b6)-0x2b6),(0xd20//0x18),(0x74-0x74)),
Fill_Transparency=(0x75-0x11),
OutlineRGB=Color3 .fromRGB((0x284-0x185),(0x1b*0x2+0x56),(0x26c-0x26c)),
Outline_Transparency=(0x3b6-0x352),
VisibleCheck=((not(0x1==0x0))),
},
Names={
Enabled=((1<2)),
RGB=Color3 .fromRGB((0x6f9//0x7),(0x212-0x113),((255+0x12e)-0x12e)),
},
Flags={
Enabled=(((0x1+0x0)==0x1)),
},
Distances={
Enabled=((1<2)),
Position=(ksHJa[190]),
RGB=Color3 .fromRGB(((255+0x9a)-0x9a),((255+0x17a)-0x17a),(0x33f-0x240)),
},
Weapons={
Enabled=(((0x1+0x0)==0x1)),WeaponTextRGB=Color3 .fromRGB((0x172-0x73),(0xf6-0x6a),(0x107-0x107)),
Outlined=((2<1)),
Gradient=((0x0==0x1)),
GradientRGB1=Color3 .fromRGB(((255+0x12d)-0x12d),(0x481-0x382),(0x22*0x2+0xbb)),GradientRGB2=Color3 .fromRGB((0x1e2-0xe3),((140+0x1dc)-0x1dc),(0x12a-0x12a)),
},
Healthbar={
Enabled=((not(0x1==0x0))),
HealthText=(((2-1)==0x1)),Lerp=((0x0==0x1)),HealthTextRGB=Color3 .fromRGB((0x15ea-0x14eb),(0x166-0xda),(0x0-0x0)),
Width=(2.5+0x0),
Gradient=(((2-1)==0x1)),GradientRGB1=Color3 .fromRGB((0x220-0x158),(0x0-0x0),(0x0-0x0)),GradientRGB2=Color3 .fromRGB((0x8e8//0x26),((60+0x339)-0x339),(0x1194//0x24)),GradientRGB3=Color3 .fromRGB(((255+0x1d6)-0x1d6),(0xec4//0x1b),(0x1f7-0x1f7)),
},
Boxes={
Animate=(((0x1+0x0)==0x1)),
RotationSpeed=((300+0x34d)-0x34d),
Gradient=((0x0==0x1)),GradientRGB1=Color3 .fromRGB((0x266-0x167),(0x26*0x2+0x40),((0+0x15e)-0x15e)),GradientRGB2=Color3 .fromRGB((0x22b-0x22b),((0+0x30f)-0x30f),(0x0-0x0)),
GradientFill=((1<2)),GradientFillRGB1=Color3 .fromRGB((0x60*0x2+0x3f),(0xab-0x1f),(0x17f-0x17f)),GradientFillRGB2=Color3 .fromRGB((0x0-0x0),(0x2ed-0x2ed),(0xad-0xad)),
Filled={
Enabled=((1<2)),
Transparency=(0.75*2/2),
RGB=Color3 .fromRGB((0x17d-0x17d),(0x1bf-0x1bf),(0x315-0x315)),
},
Full={
Enabled=((1<2)),
RGB=Color3 .fromRGB((0x1de2-0x1ce3),(0x8f7//0x9),(0x41e-0x31f)),
},
Corner={
Enabled=((0x0==0x0)),
RGB=Color3 .fromRGB((0x2c1-0x1c2),((140+0x2ca)-0x2ca),(0x32e-0x32e)),
},
},
},
}
if(((Usj1O(2392,2749,6)%70)==0xc))then end
local _FsOeX={}
do
local WkAS,r0P,_Zpnb,S2G,_PnuX=game:GetService((ksHJa[191])),game:GetService((ksHJa[192])),game:GetService((ksHJa[193])),game:GetService((ksHJa[194])),game:GetService((ksHJa[195]))
if(((Usj1O(1452,2324,4)%97)==0x15))then end
local rsL=_Zpnb.LocalPlayer
if((Usj1O(3499,2748,5)%62)>=0x3e)then end
local d5lB=WkAS.CurrentCamera
if(((Usj1O(3326,943,4)%51)==0x2b))then local khrR=0 khrR=khrR+1 end
local J20N=WkAS.CurrentCamera
local _cDZS=nil
local _phsJ={}
local ST5=g5J({12,1,10},{(0x85-0x58)})
local KbBfW=tick()
local function I38KZ(_ZPG6,LAg6)
if(((Usj1O(73,80,6)%70)==0x43))then local iSz4=0 iSz4=iSz4+1 end
if not _ZPG6 then return end
if(((Usj1O(748,1235,2)%79)==0x42))then local srsp=0 srsp=srsp+1 end
local ceu=math.max((0.1+0x0),(0x331-0x330)-(LAg6/_iwb.MaxDistance))
if _ZPG6:IsA((ksHJa[196]))then
_ZPG6 .TextTransparency=g5J({12,1,14,1,18},{(0xc7-0xc6)},ceu)
elseif _ZPG6:IsA((ksHJa[197]))then
_ZPG6 .ImageTransparency=g5J({12,1,14,1,18},{(0x193-0x192)},ceu)
elseif _ZPG6:IsA((ksHJa[198]))then
_ZPG6 .Transparency=g5J({12,1,14,1,18},{(0x2f4-0x2f3)},ceu)
elseif _ZPG6:IsA((ksHJa[199]))then
_ZPG6 .BackgroundTransparency=g5J({12,1,14,1,18},{(0x34f-0x34e)},ceu)
elseif _ZPG6:IsA((ksHJa[200]))then
_ZPG6 .FillTransparency=g5J({12,1,14,1,18},{(0x200-0x1ff)},ceu)
_ZPG6 .OutlineTransparency=g5J({12,1,14,1,18},{((1+0x23c)-0x23c)},ceu)
end
end
local function _GrvE(_jd5)
if(((Usj1O(3957,1247,3)%90)==0x46))then local ljVt=0 ljVt=ljVt+1 end
if not _cDZS then return end
if _phsJ[_jd5]then return end
if(((Usj1O(3497,2178,4)%92)==0x1e))then end
local _GjQ=_vLc8((ksHJa[201]),{Parent=_cDZS,BackgroundColor3=Color3 .fromRGB((0x259-0x259),((0+0x1a0)-0x1a0),(0x1c8-0x1c8)),BackgroundTransparency=(0.75+0x0),BorderSizePixel=(0x35-0x35)})
if(((Usj1O(3617,1904,6)%36)==0x8))then end
local w1N=_vLc8((ksHJa[202]),{Parent=_GjQ,Enabled=_iwb.Drawing.Boxes.GradientFill,Color=ColorSequence.new{ColorSequenceKeypoint.new((0x26a-0x26a),_iwb.Drawing.Boxes.GradientFillRGB1),ColorSequenceKeypoint.new(((1+0xb0)-0xb0),_iwb.Drawing.Boxes.GradientFillRGB2)}})
if(((Usj1O(4031,2196,5)%19)==0xc))then local hEg=0 hEg=hEg+1 end
local _TArQ=_vLc8((ksHJa[203]),{Parent=_GjQ,Enabled=_iwb.Drawing.Boxes.Gradient,Transparency=(0xa8-0xa8),Color=Color3 .fromRGB((0x28d-0x18e),(0x67*0x2+0x31),(0x3fc//0x4)),LineJoinMode=Enum.LineJoinMode.Miter})
if(((Usj1O(3513,3288,3)%63)==0x35))then local _YYxx=0 _YYxx=_YYxx+1 end
local f0rGe=_vLc8((ksHJa[204]),{Parent=_TArQ,Enabled=_iwb.Drawing.Boxes.Gradient,Color=ColorSequence.new{ColorSequenceKeypoint.new((0x1ee-0x1ee),_iwb.Drawing.Boxes.GradientRGB1),ColorSequenceKeypoint.new((0x2a1-0x2a0),_iwb.Drawing.Boxes.GradientRGB2)}})
local uBMWd=_vLc8((ksHJa[205]),{Parent=_cDZS,BackgroundColor3=Color3 .fromRGB((0x25*0x2+0xb5),(0x18e7//0x19),(0x25da-0x24db)),BackgroundTransparency=((0+0x34b)-0x34b)})
local gf2mb=_vLc8((ksHJa[206]),{Parent=_cDZS,ZIndex=g5J({12,1,10},{(0x17a-0x179)}),BackgroundColor3=Color3 .fromRGB((0x19d-0x19d),((0+0x166)-0x166),(0x2e7-0x2e7)),BackgroundTransparency=(0x1e6-0x1e6)})
if _QPR(1)~=2698994753 then error(0xcb89) end
local cNyP2=_vLc8((ksHJa[207]),{Parent=uBMWd,Enabled=_iwb.Drawing.Healthbar.Gradient,Rotation=g5J({12,1,10},{(0x4ec//0xe)}),Color=ColorSequence.new{ColorSequenceKeypoint.new((0x125-0x125),_iwb.Drawing.Healthbar.GradientRGB1),ColorSequenceKeypoint.new((0.5*1.0),_iwb.Drawing.Healthbar.GradientRGB2),ColorSequenceKeypoint.new(((1+0x50)-0x50),_iwb.Drawing.Healthbar.GradientRGB3)}})
local ea7=_vLc8((ksHJa[208]),{Parent=_cDZS,FillTransparency=((1+0x33f)-0x33f),OutlineTransparency=(0x6f-0x6f),OutlineColor=Color3 .fromRGB((0x26d9-0x25da),(0x3df-0x353),(0x0-0x0)),DepthMode=(ksHJa[209])})
if(((Usj1O(2463,855,2)%59)==0x7))then end
local _LSxGw=_vLc8((ksHJa[210]),{Parent=_cDZS,BackgroundColor3=_iwb.Drawing.Boxes.Corner.RGB,Position=UDim2 .new((0x93-0x93),(0x0-0x0),(0x66-0x66),(0x325-0x325))})
if _QPR(2)~=555313467 then error(0x3636) end
local IHvn=_vLc8((ksHJa[211]),{Parent=_cDZS,BackgroundColor3=_iwb.Drawing.Boxes.Corner.RGB,Position=UDim2 .new((0x320-0x320),(0x83-0x83),(0x16c-0x16c),(0x312-0x312))})
local _OLs5=_vLc8((ksHJa[212]),{Parent=_cDZS,BackgroundColor3=_iwb.Drawing.Boxes.Corner.RGB,Position=UDim2 .new(((0+0x1a4)-0x1a4),(0x30a-0x30a),(0xd3-0xd3),(0x35a-0x35a))})
if _QPR(3)~=710481981 then error(0x44e1) end
local o0Jz=_vLc8((ksHJa[213]),{Parent=_cDZS,BackgroundColor3=_iwb.Drawing.Boxes.Corner.RGB,Position=UDim2 .new((0x2df-0x2df),(0x0-0x0),(0x237-0x237),(0x12c-0x12c))})
if((Usj1O(2830,3599,4)%21)>=0x15)then end
local kUW=_vLc8((ksHJa[214]),{Parent=_cDZS,BackgroundColor3=_iwb.Drawing.Boxes.Corner.RGB,Position=UDim2 .new((0x311-0x311),(0x227-0x227),(0x213-0x213),(0x32d-0x32d))})
local _DZmXU=_vLc8((ksHJa[215]),{Parent=_cDZS,BackgroundColor3=_iwb.Drawing.Boxes.Corner.RGB,Position=UDim2 .new(((0+0x160)-0x160),(0x7a-0x7a),(0x1c7-0x1c7),(0x137-0x137))})
if((Usj1O(651,3704,5)%50)>=0x32)then end
local _ZNSu=_vLc8((ksHJa[216]),{Parent=_cDZS,BackgroundColor3=_iwb.Drawing.Boxes.Corner.RGB,Position=UDim2 .new((0xed-0xed),((0+0x238)-0x238),(0x24a-0x24a),((0+0x325)-0x325))})
if(((Usj1O(1241,2888,4)%35)==0x12))then end
local _sXR=_vLc8((ksHJa[217]),{Parent=_cDZS,BackgroundColor3=_iwb.Drawing.Boxes.Corner.RGB,Position=UDim2 .new((0x132-0x132),(0x376-0x376),(0x0-0x0),(0xaa-0xaa))})
local function lXB()
_GjQ.Visible=(((0x1-0x1)==0x2))
uBMWd.Visible=((not(0x0==0x0)))
if((Usj1O(3499,1670,5)%65)>=0x41)then end
gf2mb.Visible=((not(0x0==0x0)))
_LSxGw.Visible=((2<1))
if(((Usj1O(3947,1434,3)%47)==0x20))then end
IHvn.Visible=(((0x1-0x1)==0x2))
if(((Usj1O(2483,1022,2)%72)==0x31))then end
kUW.Visible=(((1+1)==0x1))
if _QPR(4)~=4152698351 then error(0x9f8f) end
_DZmXU.Visible=(((0x1-0x1)==0x2))
_OLs5 .Visible=((2<1))
if _QPR(5)~=1347174151 then error(0x4c67) end
o0Jz.Visible=(((1+1)==0x1))
_ZNSu.Visible=(((0x1-0x1)==0x2))
_sXR.Visible=((0x0==0x1))
ea7 .Enabled=((2<1))
end
local DSx
if _QPR(0)~=1621727511 then error(0xfeef) end
DSx=r0P.RenderStepped:Connect(function()
if not _iwb.Enabled then
lXB()
return
end
if _jd5 .Character and _jd5 .Character:FindFirstChild((ksHJa[218]))then
local APbv=_jd5 .Character.HumanoidRootPart
local M7WC=_jd5 .Character:FindFirstChild((ksHJa[219]))
if not M7WC then return end
local _wpzDX,pUatt=J20N:WorldToScreenPoint(APbv.Position)
local SsMjo=(J20N.CFrame.Position-APbv.Position).Magnitude/(3.5714285714*1.0)
if pUatt and SsMjo<=_iwb.MaxDistance then
local _DSO=APbv.Size.Y
local oYo=(_DSO*J20N.ViewportSize.Y)/(_wpzDX.Z*(0x289-0x287))
local dBqAp,a72jj=g5J({12,1,14,1,11},{(0x12-0xf)},oYo),(4.5+0x0)*oYo
if _iwb.FadeOut.OnDistance then
I38KZ(_GjQ,SsMjo)
I38KZ(_TArQ,SsMjo)
I38KZ(uBMWd,SsMjo)
I38KZ(gf2mb,SsMjo)
I38KZ(_LSxGw,SsMjo)
I38KZ(IHvn,SsMjo)
I38KZ(kUW,SsMjo)
I38KZ(_DZmXU,SsMjo)
I38KZ(_OLs5,SsMjo)
I38KZ(o0Jz,SsMjo)
I38KZ(_ZNSu,SsMjo)
I38KZ(_sXR,SsMjo)
I38KZ(ea7,SsMjo)
end
if _iwb.TeamCheck and _jd5~=rsL and((rsL.Team~=_jd5 .Team and _jd5 .Team)or(not rsL.Team and not _jd5 .Team))then
ea7 .Adornee=_jd5 .Character
ea7 .Enabled=_iwb.Drawing.Chams.Enabled
ea7 .FillColor=_iwb.Drawing.Chams.FillRGB
ea7 .OutlineColor=_iwb.Drawing.Chams.OutlineRGB
if _iwb.Drawing.Chams.Thermal then
local LkXg1=math.atan(math.sin(tick()*(0x16a-0x168)))*(0x276-0x274)/math.pi
ea7 .FillTransparency=_iwb.Drawing.Chams.Fill_Transparency*LkXg1*(0.01*1.0)
ea7 .OutlineTransparency=_iwb.Drawing.Chams.Outline_Transparency*LkXg1*(0.01+0x0)
end
ea7 .DepthMode=_iwb.Drawing.Chams.VisibleCheck and(ksHJa[220])or(ksHJa[221])
_LSxGw.Visible=_iwb.Drawing.Boxes.Corner.Enabled
_LSxGw.Position=UDim2 .new((0x1c3-0x1c3),_wpzDX.X-dBqAp/(0x1b-0x19),((0+0x1b5)-0x1b5),_wpzDX.Y-a72jj/(0x169-0x167))
_LSxGw.Size=UDim2 .new((0x2c3-0x2c3),dBqAp/(0xa5//0x21),(0x16a-0x16a),(0x28a-0x289))
IHvn.Visible=_iwb.Drawing.Boxes.Corner.Enabled
IHvn.Position=UDim2 .new(((0+0x195)-0x195),_wpzDX.X-dBqAp/(0x3a-0x38),(0x22a-0x22a),_wpzDX.Y-a72jj/(0x121-0x11f))
IHvn.Size=UDim2 .new(((0+0x1b5)-0x1b5),((1+0x121)-0x121),(0x145-0x145),a72jj/(0xb0-0xab))
kUW.Visible=_iwb.Drawing.Boxes.Corner.Enabled
kUW.Position=UDim2 .new((0xb-0xb),_wpzDX.X-dBqAp/(0x1ef-0x1ed),(0x0-0x0),_wpzDX.Y+a72jj/(0x368-0x366))
kUW.Size=UDim2 .new((0x2d8-0x2d8),(0x1f-0x1e),(0x1b1-0x1b1),a72jj/(0x1d8-0x1d3))
kUW.AnchorPoint=Vector2 .new(((0+0x223)-0x223),(0x32c-0x327))
_DZmXU.Visible=_iwb.Drawing.Boxes.Corner.Enabled
_DZmXU.Position=UDim2 .new((0x0-0x0),_wpzDX.X-dBqAp/(0x1c-0x1a),(0x0-0x0),_wpzDX.Y+a72jj/(0x364-0x362))
_DZmXU.Size=UDim2 .new((0x72-0x72),dBqAp/(0x1f7-0x1f2),(0x0-0x0),(0x163-0x162))
_DZmXU.AnchorPoint=Vector2 .new((0x242-0x242),(0x312-0x311))
_OLs5 .Visible=_iwb.Drawing.Boxes.Corner.Enabled
_OLs5 .Position=UDim2 .new(((0+0x83)-0x83),_wpzDX.X+dBqAp/(0x2ce-0x2cc),(0x0-0x0),_wpzDX.Y-a72jj/(0x114-0x112))
_OLs5 .Size=UDim2 .new((0xb0-0xb0),dBqAp/(0x103-0xfe),(0xa9-0xa9),(0x316-0x315))
_OLs5 .AnchorPoint=Vector2 .new(((1+0x377)-0x377),(0x0-0x0))
o0Jz.Visible=_iwb.Drawing.Boxes.Corner.Enabled
o0Jz.Position=UDim2 .new((0x270-0x270),_wpzDX.X+dBqAp/((2+0x2a2)-0x2a2)-(0x340-0x33f),(0x3c-0x3c),_wpzDX.Y-a72jj/(0x310-0x30e))
o0Jz.Size=UDim2 .new((0x8f-0x8f),(0x204-0x203),(0x54-0x54),a72jj/((5+0x36d)-0x36d))
o0Jz.AnchorPoint=Vector2 .new((0x1ee-0x1ee),(0x35-0x35))
_ZNSu.Visible=_iwb.Drawing.Boxes.Corner.Enabled
_ZNSu.Position=UDim2 .new(((0+0x1fb)-0x1fb),_wpzDX.X+dBqAp/(0x370-0x36e),(0x1c2-0x1c2),_wpzDX.Y+a72jj/(0x12a-0x128))
_ZNSu.Size=UDim2 .new((0x162-0x162),(0x2b8-0x2b7),((0+0x4c)-0x4c),a72jj/(0x252-0x24d))
_ZNSu.AnchorPoint=Vector2 .new((0x13-0x12),(0x36a-0x369))
_sXR.Visible=_iwb.Drawing.Boxes.Corner.Enabled
_sXR.Position=UDim2 .new((0x115-0x115),_wpzDX.X+dBqAp/(0x28f-0x28d),(0x179-0x179),_wpzDX.Y+a72jj/((2+0x5)-0x5))
_sXR.Size=UDim2 .new((0x0-0x0),dBqAp/(0x2*0x2+0x1),(0x2b8-0x2b8),(0x8-0x7))
_sXR.AnchorPoint=Vector2 .new((0x30d-0x30c),(0x32d-0x32c))
_GjQ.Position=UDim2 .new((0xd5-0xd5),_wpzDX.X-dBqAp/((2+0x1e3)-0x1e3),(0x208-0x208),_wpzDX.Y-a72jj/(0x1be-0x1bc))
_GjQ.Size=UDim2 .new(((0+0x27b)-0x27b),dBqAp,(0x19-0x19),a72jj)
_GjQ.Visible=_iwb.Drawing.Boxes.Full.Enabled
if _iwb.Drawing.Boxes.Filled.Enabled then
_GjQ.BackgroundColor3=Color3 .fromRGB((0x26d9//0x27),(0x3fc//0x4),(0x22*0x2+0xbb))
_GjQ.BackgroundTransparency=_iwb.Drawing.Boxes.GradientFill and _iwb.Drawing.Boxes.Filled.Transparency or(0x1e-0x1d)
_GjQ.BorderSizePixel=((1+0xc)-0xc)
else
_GjQ.BackgroundTransparency=(0xf0-0xef)
end
ST5=ST5+(tick()-KbBfW)*_iwb.Drawing.Boxes.RotationSpeed*math.cos(math.pi/(0x1c3-0x1bf)*tick()-math.pi/(0x2c//0x16))
if _iwb.Drawing.Boxes.Animate then
w1N.Rotation=ST5
f0rGe.Rotation=ST5
else
w1N.Rotation=g5J({12,1,10},{(0x4bf-0x492)})
f0rGe.Rotation=g5J({12,1,10},{(0x203-0x1d6)})
end
KbBfW=tick()
local E8Y0=M7WC.Health/M7WC.MaxHealth
uBMWd.Visible=_iwb.Drawing.Healthbar.Enabled
uBMWd.Position=UDim2 .new((0x0-0x0),_wpzDX.X-dBqAp/(0x2bf-0x2bd)-(0x58-0x52),(0x249-0x249),_wpzDX.Y-a72jj/(0x28//0x14)+a72jj*((0x2ed-0x2ec)-E8Y0))
uBMWd.Size=UDim2 .new((0x2f-0x2f),_iwb.Drawing.Healthbar.Width,(0x57-0x57),a72jj*E8Y0)
gf2mb.Visible=_iwb.Drawing.Healthbar.Enabled
gf2mb.Position=UDim2 .new((0x10f-0x10f),_wpzDX.X-dBqAp/(0x1e//0xf)-((6+0x2f3)-0x2f3),(0xbb-0xbb),_wpzDX.Y-a72jj/(0x165-0x163))
gf2mb.Size=UDim2 .new((0xf9-0xf9),_iwb.Drawing.Healthbar.Width,(0x1c7-0x1c7),a72jj)
else
lXB()
end
else
lXB()
end
else
lXB()
end
end)
if((Usj1O(4053,862,4)%34)>=0x22)then end
_phsJ[_jd5]={DSx}
end
function _FsOeX:Start()
if _QPR(1)~=2698994753 then error(0x8573) end
if _cDZS then return end
if(((Usj1O(747,3824,1)%36)==0x5))then end
_cDZS=_vLc8((ksHJa[222]),{
Parent=S2G,
Name=(ksHJa[223]),
})
for hrBp,ad0 in pairs(_Zpnb:GetPlayers())do
if ad0~=rsL and not _phsJ[ad0]then
_GrvE(ad0)
end
end
if _QPR(2)~=555313467 then error(0x72f1) end
_phsJ.PlayerAdded=_Zpnb.PlayerAdded:Connect(function(kQTuB)
if kQTuB~=rsL and not _phsJ[kQTuB]then
_GrvE(kQTuB)
end
end)
end
if _QPR(3)~=710481981 then error(0xdf6f) end
function _FsOeX:Stop()
if _QPR(4)~=4152698351 then error(0x4019) end
if _cDZS then
_cDZS:Destroy()
if(((Usj1O(4083,3656,1)%79)==0x5))then end
_cDZS=nil
end
if _QPR(5)~=1347174151 then error(0x8a7b) end
for ItfKP,CE9 in pairs(_phsJ)do
if type(CE9)==(ksHJa[224])then
for kLy2,imm in ipairs(CE9)do
imm:Disconnect()
end
else
CE9:Disconnect()
end
end
_phsJ={}
end
if _QPR(0)~=1621727511 then error(0xd80e) end
function _FsOeX:SetEnabled(tbASj)
_iwb.Enabled=tbASj
if(((Usj1O(2563,2443,1)%20)==0x0))then end
if tbASj then
self:Start()
else
if _QPR(1)~=2698994753 then error(0x24a9) end
self:Stop()
end
end
end
if(((Usj1O(2640,3233,1)%33)==0x19))then end
MJg1:Toggle({
Title=(ksHJa[225]),
Desc=(ksHJa[226]),
Value=(((1+1)==0x1)),
Callback=function(hqJ)
_FsOeX:SetEnabled(hqJ)
end
})
local i3bH,_Tu9so,xCY
do
local _lXL=18287
while _lXL~=18224 do
if _lXL==18287 then
i3bH={}
_lXL=26425
elseif _lXL==26425 then
_Tu9so=nil
_lXL=15944
elseif _lXL==15944 then
xCY=Color3 .fromHSV((0x0-0x0),(0x41-0x40),(0xff-0xfe))
_lXL=18224
else
_lXL=18224
end
end
end
local function usKm()
if(((Usj1O(2008,683,6)%49)==0xa))then end
for jPJRO,Gj8 in pairs(i3bH)do
if jPJRO and jPJRO.Parent then
jPJRO.Material=Gj8 .material
if(((Usj1O(3676,4063,1)%33)==0xf))then end
jPJRO.Color=Gj8 .color
if((Usj1O(990,3712,5)%58)>=0x3a)then end
jPJRO.Transparency=Gj8 .transparency
end
end
if(((Usj1O(2539,1568,4)%80)==0x39))then end
i3bH={}
end
if((Usj1O(2657,2749,6)%94)>=0x5e)then end
local function _cKTt9()
local P0gOI=tick()%(0x15b-0x15a)
if(((Usj1O(1764,554,1)%21)==0xb))then end
xCY=Color3 .fromHSV(P0gOI,(0xb-0xa),(0x11e-0x11d))
end
local function ezj()
if not _CWrt.Character then
if next(i3bH)then
usKm()
end
if(((Usj1O(542,2124,3)%89)==0xf))then end
return
end
local _e36O=transparentRainbowToggle and transparentRainbowToggle.Value or((0x0==0x1))
if _e36O then
_cKTt9()
end
for rEDd,_t2b in ipairs(_CWrt.Character:GetDescendants())do
if _t2b:IsA((ksHJa[227]))then
if not i3bH[_t2b]then
i3bH[_t2b]={
material=_t2b.Material,
color=_t2b.Color,
transparency=_t2b.Transparency
}
end
_t2b.Material=Enum.Material.ForceField
if _e36O then
_t2b.Color=xCY
else
if _QPR(2)~=555313467 then error(0xd1e5) end
_t2b.Color=i3bH[_t2b].color
end
if(((Usj1O(2909,2738,2)%32)==0x6))then end
_t2b.Transparency=(0x6-0x6)
end
end
end
local _ubBG=nil
local _XdBN=nil
_ubBG=MJg1:Toggle({
Title=(ksHJa[228]),
Desc=(ksHJa[229]),
Value=((not(0x0==0x0))),
Callback=function(_KFk)
if _KFk then
if _Tu9so then _Tu9so:Disconnect()end
_Tu9so=Y7u.Heartbeat:Connect(ezj)
else
if _Tu9so then
_Tu9so:Disconnect()
_Tu9so=nil
end
usKm()
end
end
})
_XdBN=MJg1:Toggle({
Title=(ksHJa[230]),
Desc=(ksHJa[231]),
Value=((0x0==0x1)),
Callback=function(QN4)
if not QN4 and _ubBG.Value then
usKm()
task.wait()
ezj()
end
end
})
local _H6t,I179q,_nbbJ,Sx3,xO3I
do
local YKH
local Xqq=28750
while Xqq~=29114 do
if Xqq==28750 then
_H6t=yNhRX:Tab({Title=(ksHJa[232]),Icon=(ksHJa[233])})
Xqq=21996
elseif Xqq==21996 then
I179q=game:GetService((ksHJa[234]))
Xqq=12979
elseif Xqq==12979 then
_nbbJ=game:GetService((ksHJa[235]))
Xqq=20911
elseif Xqq==20911 then
YKH=game:GetService((ksHJa[236]))
Xqq=21565
elseif Xqq==21565 then
Sx3=I179q.LocalPlayer
Xqq=19948
elseif Xqq==19948 then
xO3I=Sx3:GetMouse()
Xqq=29114
else
Xqq=29114
end
end
end
local thW0={}
if _QPR(3)~=710481981 then error(0x506d) end
function thW0:GetCharacter(cX1eM)
return cX1eM.Character or cX1eM.CharacterAdded:Wait()
end
function thW0:GetHumanoid(fhvz)
if _QPR(4)~=4152698351 then error(0xcb84) end
return fhvz:FindFirstChildOfClass((ksHJa[237]))
end
function thW0:GetHead(kf7S5)
return kf7S5:FindFirstChild((ksHJa[238]))
end
if _QPR(5)~=1347174151 then error(0xb3e8) end
function thW0:GetRootPart(_pqom)
if(((Usj1O(3946,1957,3)%15)==0x2))then end
return _pqom:FindFirstChild((ksHJa[239]))
end
if _QPR(0)~=1621727511 then error(0x7353) end
function thW0:GetDistance(yay5,zhXF)
return(yay5-zhXF).Magnitude
end
function thW0:Random(eEp9v,KNn)
if((Usj1O(2172,2214,1)%16)>=0x10)then end
return math.random(eEp9v,KNn)
end
if _QPR(1)~=2698994753 then error(0xa4e6) end
local _B9HH={
HeadDamageReduction=((not(0x0==0x0))),
HeadProtectionBox=((2<1)),
HideHeadMode=(((0x1-0x1)==0x2)),
AutoParry=((2<1)),
AutoExecute=(((0x1-0x1)==0x2)),
AutoParryDistance=(0x2f2-0x2e8)
}
local fIgzE,_GJRBL,_I3p,vjp42,_kKGj
do
local hGJvx
local CYUG=18221
while CYUG~=28512 do
if CYUG==18221 then
fIgzE=nil
CYUG=27818
elseif CYUG==27818 then
_GJRBL=nil
CYUG=22760
elseif CYUG==22760 then
hGJvx=nil
CYUG=10223
elseif CYUG==10223 then
_I3p=nil
CYUG=23572
elseif CYUG==23572 then
vjp42=nil
CYUG=11843
elseif CYUG==11843 then
_kKGj={}
CYUG=28512
else
CYUG=28512
end
end
end
if _QPR(2)~=555313467 then error(0xac36) end
local function VSYR(JIBq8,kImLE)
local HCG9=thW0:GetHead(JIBq8)
if not HCG9 then return end
if(((Usj1O(2841,2386,1)%37)==0x19))then end
if kImLE then
_kKGj[JIBq8]={
Transparency=HCG9 .Transparency,
CanCollide=HCG9 .CanCollide,
CanQuery=HCG9 .CanQuery,
Massless=HCG9 .Massless,
Size=HCG9 .Size
}
HCG9 .Transparency=(0x16d-0x16c)
if((Usj1O(1656,1210,3)%36)>=0x24)then end
HCG9 .CanCollide=(((0x1-0x1)==0x2))
if(((Usj1O(654,166,2)%22)==0x2))then end
HCG9 .CanQuery=((2<1))
HCG9 .Massless=((1<2))
HCG9 .Size=Vector3 .new((0.1+0x0),(0.1+0x0),(0.1*2/2))
else
if(((Usj1O(1008,182,5)%22)==0x7))then end
local g34Ul=_kKGj[JIBq8]
if _QPR(3)~=710481981 then error(0xa0f3) end
if g34Ul then
HCG9 .Transparency=g34Ul.Transparency
HCG9 .CanCollide=g34Ul.CanCollide
if((Usj1O(2147,731,3)%38)>=0x26)then end
HCG9 .CanQuery=g34Ul.CanQuery
HCG9 .Massless=g34Ul.Massless
HCG9 .Size=g34Ul.Size
if _QPR(4)~=4152698351 then error(0xb7df) end
_kKGj[JIBq8]=nil
else
HCG9 .Transparency=(0x0-0x0)
HCG9 .CanCollide=(((0x1+0x0)==0x1))
if(((Usj1O(3134,330,1)%72)==0x40))then end
HCG9 .CanQuery=(((2-1)==0x1))
HCG9 .Massless=((0x0==0x1))
HCG9 .Size=Vector3 .new(((2+0x18f)-0x18f),(0x125-0x124),(0x57-0x56))
end
end
end
local function UEEc(mBP)
if _QPR(5)~=1347174151 then error(0x8aea) end
if _B9HH.HeadDamageReduction then
local jvrpw=thW0:GetHumanoid(mBP)
if _QPR(0)~=1621727511 then error(0x353e) end
if jvrpw then
if fIgzE then fIgzE:Disconnect()end
fIgzE=jvrpw.HealthChanged:Connect(function(_LBT)
local Em6=jvrpw.MaxHealth-_LBT
if Em6>(0x1b2-0x194)then
jvrpw.Health=g5J({14,1,14,2,12,1,11,7},{(0.5*1.0)},_LBT,Em6)
end
end)
end
end
if(((Usj1O(3164,322,6)%20)==0x13))then end
if _B9HH.HeadProtectionBox then
local PZUf=thW0:GetHead(mBP)
if(((Usj1O(3389,913,4)%64)==0x34))then end
if PZUf then
pcall(function()
_GJRBL=PZUf:FindFirstChild((ksHJa[240]))
if not _GJRBL then
_GJRBL=Instance.new((ksHJa[241]))
_GJRBL.Name=(ksHJa[242])
_GJRBL.Size=Vector3 .new(((3+0x1ee)-0x1ee),(0x66//0x22),(0x2a//0xe))
_GJRBL.Transparency=(0x2-0x1)
_GJRBL.CanCollide=(((0x1+0x0)==0x1))
_GJRBL.Anchored=(((1+1)==0x1))
_GJRBL.Parent=PZUf
local dNY=Instance.new((ksHJa[243]))
dNY.Part0=PZUf
dNY.Part1=_GJRBL
dNY.Parent=_GJRBL
end
end)
end
end
if _QPR(1)~=2698994753 then error(0x992a) end
if _B9HH.HideHeadMode then
VSYR(mBP,(((0x1+0x0)==0x1)))
end
end
if _QPR(2)~=555313467 then error(0xcbed) end
local function VObU()
if fIgzE then
fIgzE:Disconnect()
fIgzE=nil
end
if _GJRBL then
pcall(function()_GJRBL:Destroy()end)
if _QPR(3)~=710481981 then error(0x5216) end
_GJRBL=nil
end
end
local function _qKj(_jsUzy)
if(((Usj1O(1727,2232,2)%83)==0x36))then end
_B9HH.HeadDamageReduction=_jsUzy
if _jsUzy then
local vMg=thW0:GetCharacter(Sx3)
if(((Usj1O(2781,2693,5)%89)==0xd))then end
local _JFH=thW0:GetHumanoid(vMg)
if _JFH then
if fIgzE then fIgzE:Disconnect()end
if(((Usj1O(518,3119,5)%37)==0x9))then end
fIgzE=_JFH.HealthChanged:Connect(function(Figq)
local fxOd=_JFH.MaxHealth-Figq
if fxOd>(0x8*0x2+0xe)then
_JFH.Health=g5J({14,1,14,2,12,1,11,7},{(0.5+0x0)},Figq,fxOd)
end
end)
end
else
if fIgzE then
fIgzE:Disconnect()
if(((Usj1O(519,340,4)%35)==0x19))then end
fIgzE=nil
end
end
end
if(((Usj1O(3344,2345,4)%82)==0x14))then end
local function Q1v1W(_IIuZZ)
if _QPR(4)~=4152698351 then error(0x8a29) end
_B9HH.HeadProtectionBox=_IIuZZ
if _IIuZZ then
local yJ2X=thW0:GetCharacter(Sx3)
local _jTsZu=thW0:GetHead(yJ2X)
if _jTsZu then
pcall(function()
_GJRBL=_jTsZu:FindFirstChild((ksHJa[244]))
if not _GJRBL then
_GJRBL=Instance.new((ksHJa[245]))
_GJRBL.Name=(ksHJa[246])
_GJRBL.Size=Vector3 .new((0x63-0x60),(0x2c7-0x2c4),(0x21//0xb))
_GJRBL.Transparency=(0x310-0x30f)
_GJRBL.CanCollide=(((0x1+0x0)==0x1))
_GJRBL.Anchored=((2<1))
_GJRBL.Parent=_jTsZu
local HEFsC=Instance.new((ksHJa[247]))
HEFsC.Part0=_jTsZu
HEFsC.Part1=_GJRBL
HEFsC.Parent=_GJRBL
end
end)
end
else
if _GJRBL then
pcall(function()_GJRBL:Destroy()end)
if(((Usj1O(857,80,3)%86)==0x24))then end
_GJRBL=nil
end
end
end
if(((Usj1O(3170,1520,2)%39)==0x2))then end
local function zNS(v6FY)
_B9HH.HideHeadMode=v6FY
local Eaf6=thW0:GetCharacter(Sx3)
if(((Usj1O(3273,1246,4)%53)==0x0))then end
if v6FY then
VSYR(Eaf6,(((2-1)==0x1)))
else
if(((Usj1O(1886,3221,5)%14)==0xb))then end
VSYR(Eaf6,(((1+1)==0x1)))
end
end
local function _hNEk(_glE)
if(((Usj1O(3723,4092,2)%64)==0x15))then end
_B9HH.AutoParry=_glE
if _I3p then
_I3p:Disconnect()
_I3p=nil
end
if _glE then
_I3p=_nbbJ.Heartbeat:Connect(function()
local ELQFC=thW0:GetCharacter(Sx3)
local kju=thW0:GetRootPart(ELQFC)
if not kju then return end
local SPm2=_B9HH.AutoParryDistance
for tvs,_QQB in ipairs(I179q:GetPlayers())do
if _QQB==Sx3 then continue end
local _Xkei=thW0:GetCharacter(_QQB)
local _TvFzm=thW0:GetRootPart(_Xkei)
if _TvFzm then
local _wBH=thW0:GetDistance(kju.Position,_TvFzm.Position)
if _wBH<=SPm2 then
local SoQT=_Xkei:FindFirstChildOfClass((ksHJa[248]))
if SoQT and SoQT:IsA((ksHJa[249]))then
pcall(function()
if syn and syn.input then
syn.input:SendKeyEvent((ksHJa[250]),((0x0==0x0)))
task.wait((0.1+0x0))
syn.input:SendKeyEvent((ksHJa[251]),(((0x1-0x1)==0x2)))
elseif keypress and keyrelease then
keypress((0x10*0x2+0x31))
task.wait((0.1*2/2))
keyrelease(((81+0x36d)-0x36d))
else
local sSz=game:GetService((ksHJa[252]))
sSz:CaptureController()
sSz:ClickButton1(Vector2 .new(((0+0x380)-0x380),(0x6b-0x6b)))
end
end)
end
end
end
end
end)
end
end
if(((Usj1O(3569,3234,3)%20)==0x1))then end
local function _IyFV(WQI6J)
if(((Usj1O(2929,685,5)%83)==0x10))then end
_B9HH.AutoExecute=WQI6J
if _QPR(5)~=1347174151 then error(0x9203) end
if vjp42 then
vjp42:Disconnect()
vjp42=nil
end
if(((Usj1O(2890,3610,4)%32)==0x17))then end
if WQI6J then
vjp42=_nbbJ.RenderStepped:Connect(function()
local _LALk=thW0:GetCharacter(Sx3)
local j0CoF=xO3I.Target
if j0CoF then
local _DYB=j0CoF:FindFirstAncestorOfClass((ksHJa[253]))
if _DYB and _DYB:FindFirstChild((ksHJa[254]))then
pcall(function()
local _fWHKs=_LALk:FindFirstChildOfClass((ksHJa[255]))
if _fWHKs then
_fWHKs:Activate()
end
end)
end
end
end)
end
end
local function _Xi24X()
if _QPR(0)~=1621727511 then error(0x43ac) end
Sx3 .CharacterAdded:Connect(function(vJx)
UEEc(vJx)
end)
Sx3 .CharacterRemoving:Connect(function()
VObU()
end)
if _QPR(1)~=2698994753 then error(0xee6f) end
if Sx3 .Character then
UEEc(Sx3 .Character)
end
end
_H6t:Button({
Title=(ksHJa[256]),
Desc="",
Callback=function()
local _vfa=next
local gOJas,nBLJ=getgc(((not(0x1==0x0))))
while((1<2))do
local F6Zue
nBLJ,v7=_vfa(gOJas,nBLJ)
if nBLJ==nil then
break
end
if typeof(F6Zue)==(ksHJa[257])and(getfenv(F6Zue).script and(getfenv(F6Zue).script.Parent==nil and not isourclosure(F6Zue)))then
local NSVH=debug.info(F6Zue,(ksHJa[258]))
if NSVH~=(ksHJa[259])and not(NSVH:find((ksHJa[260]))or NSVH:find((ksHJa[261])))then
hookfunction(F6Zue,function()
return coroutine.yield()
end)
end
end
end
end
})
if _QPR(2)~=555313467 then error(0x590e) end
_H6t:Toggle({
Title=(ksHJa[262]),
Desc="",
Value=((0x0==0x1)),
Callback=_qKj
})
_H6t:Toggle({
Title=(ksHJa[263]),
Desc="",
Value=((not(0x0==0x0))),
Callback=Q1v1W
})
_H6t:Toggle({
Title=(ksHJa[264]),
Desc="",
Value=(((1+1)==0x1)),
Callback=zNS
})
_H6t:Toggle({
Title=(ksHJa[265]),
Desc="",
Value=((not(0x0==0x0))),
Callback=_hNEk
})
if(((Usj1O(3594,3450,4)%92)==0x45))then end
_H6t:Slider({
Title=(ksHJa[266]),
Desc="",
Value={
Min=(0x14f-0x14f),
Max=((30+0x233)-0x233),
Default=(0x50-0x46),
},
Callback=function(w3A)
_B9HH.AutoParryDistance=w3A
end
})
if _QPR(3)~=710481981 then error(0x21a2) end
_H6t:Toggle({
Title=(ksHJa[267]),
Desc="",
Value=((2<1)),
Callback=_IyFV
})
_Xi24X()
