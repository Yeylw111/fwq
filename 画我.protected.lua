--[[ This file is protected by ylw ]]
local j4Pg,rj3,fUNpA=string.byte,string.char,table.concat
local cVYi=(function()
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
local function vUMH(s)
local h=0
for i=1,#s do h=(h*131+j4Pg(s,i))%0x100000000 end
return h%0x100000000
end
local RwF={}
do local t="zesbRDtAcGXfqWYV" for i=1,#t do RwF[j4Pg(t,i)]=i-1 end end
local _B03p={}
local function _u5S(s,k)
local c=_B03p[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=rj3(cVYi(RwF[j4Pg(s,i*2-1)]*16+RwF[j4Pg(s,i*2)],(k+i*13)%256)) end
c=fUNpA(o)
_B03p[k..":"..s]=c
return c
end
local xiL={}
local function bqV3Z(s,k)
local c=xiL[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=rj3((RwF[j4Pg(s,i*2-1)]*16+RwF[j4Pg(s,i*2)]-(k+j*7)%256)%256) end
c=fUNpA(o)
xiL[k..":"..s]=c
return c
end
local K3uH={}
local function JdnYk(s,k)
local c=K3uH[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=cVYi(RwF[j4Pg(s,i*2-1)]*16+RwF[j4Pg(s,i*2)],(k*j)%256) o[j]=rj3((t%16)*16+(t-t%16)//16) end
c=fUNpA(o)
K3uH[k..":"..s]=c
return c
end
local JBdj={}
local function G2D(s,k)
local c=JBdj[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=rj3((RwF[j4Pg(s,i*2-1)]*16+RwF[j4Pg(s,i*2)]+(k+i*5)%256)%256) end
c=fUNpA(o)
JBdj[k..":"..s]=c
return c
end
local Oc8Y={}
local function QODX(s,k)
local c=Oc8Y[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=rj3(cVYi(RwF[j4Pg(s,i*2-1)]*16+RwF[j4Pg(s,i*2)],(k*2+i*3)%256)) end
c=fUNpA(o)
Oc8Y[k..":"..s]=c
return c
end
local _Iqv={}
local function Qjhl(s,k)
local c=_Iqv[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=RwF[j4Pg(s,i*2-1)]*16+RwF[j4Pg(s,i*2)] o[j]=rj3((255-((e-(k+j*9)%256))%256)) end
c=fUNpA(o)
_Iqv[k..":"..s]=c
return c
end
local _v6S={(G2D("AAAYAGAztYbzszefDGRbDRztbXbAbWsqbReqsXsbezeczR",(0xec)) .. G2D("AYAcAGtDtGtXeVRVDtRVzqbebcRAbDbfVzYfYtWVWcWDeb",(0xec)) .. G2D("ARAzAcsVtbDfDsDzDXeeRXbGbqbqVcbeszsbsbWYeVeYeD",(0xec))),(G2D("eesDsReqWezDzq",(0x36))),(JdnYk("DVRqcfzG",(0x5e))),(G2D("YXVqGYVsYzYt",(0x73))),(_u5S("szeqYVVDczVRWV",(0x5f))),(JdnYk("DDXGXGcftzzDztcVcqfzXsstzcXWYXXAbeVczfzYqeRD",(0xc3)) .. JdnYk("GRAGqYRYWzXDeAGVWWVezbGbtcqWcYVbtzWqeVDXVezD",(0xc3)) .. JdnYk("WRzGVXGVqezDAtGcVqGebsfAzcsGVYqbcReGVYAYqzWD",(0xc3)) .. JdnYk("zVDzVRWsVYcGWRAAsseWRcRfDtVeDqAVDXAbcD",(0xc3))),(JdnYk("ssqcDqYe",(0xa5))),(QODX("DsRbDYtRteAGAsAG",(0x82))),(_u5S("ttDWRfsYzfeezzezYAVq",(0x17))),(QODX("YsVbVXfsXsXsXzXGXeXt",(0x5a))),(Qjhl("qqqGqGfqfcfsGcfXGbAXAXGf",(0xd5))),(_u5S("VfXefcfcqfXetz",(0xaa))),(G2D("WstfceqDcc",(0xf)) .. G2D("cYqqctcRfW",(0xf)) .. G2D("GXGWqcGDGz",(0xf)) .. G2D("WbADcf",(0xf))),(G2D("WfVGYbYVWGYDqV",(0x43))),(QODX("fRqsYsfXWAVb",(0x28))),(QODX("GqcRcbcYcWVYYe",(0xde))),(_u5S("WzVVWqfGYzVftDzAsfRbszAzYfVY",(0x28))),(bqV3Z("AbsWsYtAeceGbYzb",(0xd7))),(Qjhl("besDeqeDeczYeX",(0x35))),(G2D("GVGqcqGccXAYbRbt",(0xc9))),(JdnYk("XcAXqVqRee",(0x63)) .. JdnYk("zGWfWVXzte",(0x63)) .. JdnYk("YWtXfVqRsD",(0x63)) .. JdnYk("sGqXqVGeRD",(0x63)) .. JdnYk("bD",(0x63))),(QODX("DfRzDtDcAYAcRetb",(0x4)) .. QODX("tbAfAVAVtRRtAVtf",(0x4)) .. QODX("RqRXbVActsAf",(0x4))),(_u5S("AetzAqzRbqzzbbbV",(0x14)) .. _u5S("RGDfDDsbstbYzqbR",(0x14)) .. _u5S("AbtbeDsRszzb",(0x14))),(Qjhl("VtWYYzWcYz",(0x2f))),(Qjhl("cbAGcb",(0xcd))),(JdnYk("AAsszeeWtG",(0x1d))),(QODX("fAGRcYGf",(0xf9))),(bqV3Z("bqbqeczqzqzA",(0xb0)) .. bqV3Z("RDReResWzeeb",(0xb0)) .. bqV3Z("efszzWsqeXsX",(0xb0)) .. bqV3Z("sWbXsXYD",(0xb0))),(_u5S("cbXYXXfttYAt",(0xc6)) .. _u5S("cVXbcDcVtGAV",(0xc6)) .. _u5S("XzfqXRfYRtRz",(0xc6)) .. _u5S("VWcqGcGf",(0xc6))),(Qjhl("ctAtAXGtARtDDDtGtDDDRX",(0x92)) .. Qjhl("GbAtAtXfcqAGAGtqDzbzsV",(0x92))),(JdnYk("YsWceqetzcAb",(0x76)) .. JdnYk("AsXccVYRWcfb",(0x76)) .. JdnYk("YezXDqVtsGRe",(0x76)) .. JdnYk("qYbDsXGR",(0x76))),(_u5S("DeRzDqtRDqsz",(0xf4)) .. _u5S("DWRWAbDWDfsG",(0xf4)) .. _u5S("AsDsRftRtezA",(0xf4)) .. _u5S("sVtstYRG",(0xf4))),(QODX("RfDzttzRzX",(0xc)) .. QODX("bfDARVDsRt",(0xc)) .. QODX("AAAARDzRAA",(0xc)) .. QODX("DARXtRzRRR",(0xc)) .. QODX("AbtfRVRVzG",(0xc))),(JdnYk("eRWGbYcsWRAcYqze",(0x4)) .. JdnYk("zDsfWWsbXtYXDVcs",(0x4)) .. JdnYk("zYRbWtYYsqAz",(0x4))),(QODX("sbbcbYbzetYzWGqfYbVfVV",(0x38)) .. QODX("eczDsDzcbXWXVeXtYAVfVz",(0x38))),(_u5S("eR",(0x7))),(JdnYk("GRcGWYbsGRccRqDe",(0x54)) .. JdnYk("bRzfbWGbYteXVVWs",(0x54)) .. JdnYk("YYVbGteYVqcz",(0x54))),(JdnYk("YeqDGfGqVtGcWVezsfzYAz",(0x75)) .. JdnYk("eeqDWfRXztDXtqGbGXWWqb",(0x75))),(JdnYk("tDsYWDVscY",(0x8b)) .. JdnYk("XeRfRAcscG",(0x8b)) .. JdnYk("VzsYYAczRW",(0x8b)) .. JdnYk("cesYGRVsXY",(0x8b)) .. JdnYk("GXRARezW",(0x8b))),(_u5S("zXsGbbqWYAVGVRVc",(0x4d)) .. _u5S("bDzbzeYWYfYcVRVA",(0x4d)) .. _u5S("bbzGeDVbVAqGqWWR",(0x4d)) .. _u5S("bYzsztXVYsYYqG",(0x4d))),(QODX("zfezstsczYzcbebWeq",(0xac)) .. QODX("bVsfzWzeeRbtsGeDeD",(0xac)) .. QODX("bAbVeDzeRGztecee",(0xac))),(JdnYk("cc",(0x3e))),(G2D("XqXzGVcWctcWczcsAccRtXtRefAzDWDDRGzsRz",(0xc4)) .. G2D("XtGVGWGXccGecqAWAYAcsDtWtztXDGDfRfeqVW",(0xc4))),(QODX("qYqRWfWeWVWVWWGq",(0x52)) .. QODX("WWqtqRWsGbqeWzWs",(0x52)) .. QODX("qbqDWXGzqzWVqbWG",(0x52)) .. QODX("GWcXqYWGWWWzWtce",(0x52))),(_u5S("ecezVWVGqGWfWfYq",(0x64)) .. _u5S("zfesYsVXcDWXWXXW",(0x64)) .. _u5S("eDefVGfccWWzWYXc",(0x64)) .. _u5S("DeecYcVzqzWeWRYq",(0x64)) .. _u5S("zszfYtfe",(0x64))),(QODX("fbfeXbqRDDRfRbRDsWbWbbDzDWDDDqAtzDRtRRDXee",(0xf9)) .. QODX("GtcWcGcqtRtXAbttARbzAXAftGAzAXRVRzRtDVRfDD",(0xf9))),(QODX("zReYzDeAeDeDefXs",(0xb5)) .. QODX("zGeGzzzseceseqYA",(0xb5))),(bqV3Z("sXeAqWzXzResVXVcYXYfWcWbWGqYqY",(0x52)) .. bqV3Z("eGeWeVebfcVVVGYqYVYcWbWGWzqt",(0x52))),(_u5S("YRcVcGGAceGADYRsAb",(0xa7)) .. _u5S("WzfRXsfYGfXGDAteAX",(0xa7)) .. _u5S("WWXWfXfYGXWftYAXAW",(0xa7))),(Qjhl("RcRWbWsfbbeVec",(0x7d)) .. Qjhl("DXRYbfbVsbefDA",(0x7d)) .. Qjhl("RfbfbztGsXeb",(0x7d))),(QODX("GVGqGsGRfsfq",(0x66)) .. QODX("GbGefWXWfDfD",(0x66)) .. QODX("fqcYfAGbGqGX",(0x66)) .. QODX("YefYXzfG",(0x66))),(G2D("qbfqfzfzqcfq",(0x88)) .. G2D("qVfeWeWGqWqD",(0x88)) .. G2D("YtqXqqXqfeXA",(0x88)) .. G2D("XeWXWYqD",(0x88))),(G2D("XqXDGGGGfeXD",(0x9f)) .. G2D("fcGXfXqsftXY",(0x9f)) .. G2D("qVfbfGcYGDcR",(0x9f)) .. G2D("cXqbqAXY",(0x9f))),(bqV3Z("zseRebebYVYbYbWY",(0x87)) .. bqV3Z("zbzezWeWzYzXzXVt",(0x87)) .. bqV3Z("eseVzVqXYGqV",(0x87))),(G2D("GbcqczczGc",(0xb8)) .. G2D("XDGXAqGqXR",(0xb8)) .. G2D("feXGXqGzAc",(0xb8)) .. G2D("cccqAWtsGf",(0xb8)) .. G2D("fcGV",(0xb8))),(_u5S("YAcXGtGscs",(0xaa)) .. _u5S("WDGcGsftGY",(0xaa)) .. _u5S("WGXVXscsXs",(0xaa)) .. _u5S("VVczcbVzcA",(0xaa)) .. _u5S("qsXD",(0xaa))),(_u5S("qVYsVYcXfXcs",(0x92)) .. _u5S("qbYVWefbfWcf",(0x92)) .. _u5S("YqVzYGcXcAXD",(0x92)) .. _u5S("feqzqqXA",(0x92))),(_u5S("XzfbRWDfRWDb",(0xe3)) .. _u5S("XqfYtstsRXDX",(0xe3)) .. _u5S("cbXeAGRDtbAb",(0xe3)) .. _u5S("WYGeAVAt",(0xe3))),(G2D("tWttDXDXAstt",(0xde)) .. G2D("AGDfAfcbAAtV",(0xde)) .. G2D("GzARcADbteAc",(0xde)) .. G2D("RfcRcctV",(0xde))),(Qjhl("XGfWfGXGGY",(0xe6)) .. Qjhl("GWXefWGfcq",(0xe6)) .. Qjhl("GYXWcWcqcz",(0xe6)) .. Qjhl("XtWfffXXXD",(0xe6)) .. Qjhl("GtAG",(0xe6))),(QODX("GDctcqcsfcft",(0x61)) .. QODX("GGcfXbfffVfV",(0x61)) .. QODX("ftGRfVGqGVcA",(0x61)) .. QODX("YfXRfYXV",(0x61))),(_u5S("GGGcXRfqGRtcRftG",(0xbc)) .. _u5S("XtfsGtGqGcAGRftt",(0xbc)) .. _u5S("XzfccscscRDcAsRD",(0xbc)) .. _u5S("XWfbGeWYGeAVAt",(0xbc))),(bqV3Z("sXsGsGzDVGVGVR",(0x9d)) .. bqV3Z("ResqsqsYeteXVe",(0x9d)) .. bqV3Z("RsscsqeVeAYVzz",(0x9d)) .. bqV3Z("sesYeYWGzG",(0x9d))),(bqV3Z("RYRWRWsGeWeWec",(0xc1)) .. bqV3Z("tDDzDzDsbXbYeD",(0xc1)) .. bqV3Z("ttDARWRbRRsRsR",(0xc1)) .. bqV3Z("RqDGRGzRResW",(0xc1))),(G2D("Vc",(0x5f))),(QODX("Ge",(0x65))),(G2D("efWWWtqXcfcbcYAG",(0x69))),(G2D("qcqefDcGGeAVXb",(0x83)) .. G2D("YtYbYbWWcRqbff",(0x83)) .. G2D("YqWRcYWsWAAVqc",(0x83)) .. G2D("YAYAcYqXcRXVXc",(0x83)) .. G2D("fVGbWRWsWzqRcc",(0x83))),(_u5S("btbWqAXWfAcAYeXVXV",(0x59)) .. _u5S("zReVYDXWYYqcGRfRXz",(0x59)) .. _u5S("etesYbYtfXVAVXctYY",(0x59)) .. _u5S("zsesVRYqfRcA",(0x59))),(QODX("YRYbYfYAVGVWYcfz",(0xc3)) .. QODX("VXVcYYVqVeVGYGVX",(0xc3)) .. QODX("XAYtVVVAVsftWGVA",(0xc3)) .. QODX("VWqYVXVRVbVWYG",(0xc3))),(_u5S("tsszRA",(0x4f))),(JdnYk("qfzRXf",(0x48))),(_u5S("bqecYtYcYWqVWRfzfRfXqfGDtRtzARRGRfttbX",(0x5c)) .. _u5S("zADtYtVYYGWcWcfRXcVYGccqAAAAAYRezbtt",(0x5c))),(JdnYk("qWzzXG",(0x4a))),(bqV3Z("DfRtRtRcbzbRsf",(0xb7)) .. bqV3Z("RGRDRcbRRzbcYq",(0xb7)) .. bqV3Z("RVRtRXbWVXsGbz",(0xb7)) .. bqV3Z("RGRYRzbGRezWYq",(0xb7)) .. bqV3Z("bVbcbYeGsq",(0xb7))),(_u5S("DbtfDcDqsfsbeRRWzYYcfRqzqXWVYcftcWcfGGsGtsRfDeRGtXbYeADeeVXfYcWA",(0x5)) .. _u5S("AAAGRDRettbqztRWefYGfRqzqsqGXWfRctGtWqtqtYRXRbRGsbbGzbDeeWYRVqqz",(0x5))),(G2D("XqXGGGXDGAcf",(0xbc)) .. G2D("fstcXcXRcqGR",(0xbc)) .. G2D("XbGfXAGRDGGz",(0xbc)) .. G2D("XVGVGqDYARtX",(0xbc)) .. G2D("cscY",(0xbc))),(G2D("tftcDctRDtRXDbzGRGRDsW",(0xfd)) .. G2D("tqDWDDteRYebRXRfbfbc",(0xfd))),(G2D("VcVDYDVeYbWAYzGtWtWsfXqsfbXffAXR",(0x70)) .. G2D("fGVzVeYeWYXzXVWeWAXzqYfXfDXVfA",(0x70))),(QODX("GXGDGGADtVtbAXssAq",(0x7a)) .. QODX("cbGfGbtRtsARtWsstD",(0x7a)) .. QODX("cAGVGXsYRfAbtVtXts",(0x7a)) .. QODX("GtGRXGAstttb",(0x7a))),(QODX("btbezDeezfzV",(0x2c)) .. QODX("scAzesezztzR",(0x2c)) .. QODX("bVbVebzzRGzz",(0x2c)) .. QODX("sfbfztRXsYsY",(0x2c)) .. QODX("eczX",(0x2c))),(JdnYk("fzcXzsVczs",(0x37))),(JdnYk("zXYzteVbqbeRGRRR",(0x61)) .. JdnYk("DYXDtefbbszRWRfD",(0x61)) .. JdnYk("VYWeRRsAXbWDYDRt",(0x61)) .. JdnYk("sVVeVzqsGsVDqzst",(0x61))),(JdnYk("zYtGAeefAseqGDDV",(0x9))),(G2D("sGsGsqesecezztfWzXVcVRVs",(0x3b)) .. G2D("sYszsbeteXefqsezVfVRVqfD",(0x3b)) .. G2D("YzVVVGWezWeDztfWWGWtXYYq",(0x3b)) .. G2D("sVszeqeAeezXzfzsztzAzeXG",(0x3b)) .. G2D("sesWefWeeGezeXzsVq",(0x3b))),(_u5S("WXVzWeWfWWffXsqb",(0x7b)) .. _u5S("qDVRWzqRWGffVtct",(0x7b)) .. _u5S("VXYAqWWWGzYGfecq",(0x7b)) .. _u5S("VqfDqVqYqYXsfbGe",(0x7b))),(QODX("fsXsXWcDczGscqcc",(0x6a))),(QODX("ccfYXtXtfWfDfYXXcc",(0x63)) .. QODX("XXYqXXfqftfAfVfAcV",(0x63)) .. QODX("XYYqXtXeVDftfRXXqe",(0x63)) .. QODX("fXfGfVXsfXXXXVffcD",(0x63))),(Qjhl("RVcGDRRGRX",(0x86)) .. Qjhl("RRRRsYsDeG",(0x86)) .. Qjhl("bWcGsAsfeX",(0x86)) .. Qjhl("RsbGsfsRsz",(0x86)) .. Qjhl("RYRRsqsDeV",(0x86))),(bqV3Z("zszzVAYfqf",(0x6f)) .. bqV3Z("VAVVVtYqYt",(0x6f)) .. bqV3Z("VbVWYXGWWX",(0x6f)) .. bqV3Z("fYYsYb",(0x6f))),(_u5S("RfReDWbV",(0x15)) .. _u5S("RYRtDctG",(0x15)) .. _u5S("RcDVDftG",(0x15)) .. _u5S("RRRtDzsq",(0x15))),(JdnYk("fsfeYXbRAVectseq",(0xca)) .. JdnYk("etXeXXfRqYRcWbVW",(0xca)) .. JdnYk("tAXeYXGDfYfcqbsc",(0xca)) .. JdnYk("ztVzXXsRfYXfDsWq",(0xca)) .. JdnYk("XeYXfRbYXcDsbV",(0xca))),(Qjhl("eYetDszRzGVGYAYVWfWR",(0x39)) .. Qjhl("sfefezRGzXVbVfYVWqYz",(0x39))),(_u5S("GbtRAqDzDYDXbVAAeDzAYe",(0xf1)) .. _u5S("GztVAGDADteestsGzbeR",(0xf1))),(QODX("qGWsWc",(0x4b))),(bqV3Z("AetctqDV",(0xe))),(_u5S("AcXYRDDVscbcsDRt",(0xe4))),(QODX("tRRt",(0xcc))),(G2D("eGeszt",(0x32))),(bqV3Z("sseGeWez",(0xbf))),(G2D("qqqWfV",(0x79))),(QODX("eXbqbqsYbYsqeszDzfsbzzee",(0x26)) .. QODX("scbAeGbAbXbXzRetDWRXsYee",(0x26)) .. QODX("sebqbXsqAfbXzRezzszGeGDz",(0x26)) .. QODX("stbVbRbVbYAYzAzfeDzAzqzR",(0x26))),(bqV3Z("bGzVseeqzVeRYGzDVbVYVtYsYqWcWtft",(0x5a)) .. bqV3Z("sVbAsYsReYeAeDzqzzYzXRfAYcWRqqqs",(0x5a)) .. bqV3Z("bzetefeGzVVVfsVzYfWYYbWcccqD",(0x5a))),(G2D("zDzsVsVYVzYRYWXbYD",(0x63)) .. G2D("zeVVVAYfVAXWYbYsWe",(0x63)) .. G2D("VVVcYWVqVbVRYqWcWD",(0x63)) .. G2D("VAztVbVDYGYsYYYRYs",(0x63))),(_u5S("YRqWXYXX",(0xa4)) .. _u5S("VcWzffXW",(0xa4)) .. _u5S("qDYWXYXX",(0xa4)) .. _u5S("qAWAXcfW",(0xa4))),(_u5S("eGsWzseeYVWWVYWXqbXfXqfG",(0x40))),(bqV3Z("YVYtYDYfYzqqfbqGqtfVcq",(0x3d))),(Qjhl("eAzVebVtzDVezR",(0x4c))),(QODX("GAXtXqXGftXRGYXGft",(0x62))),(JdnYk("WX",(0x8))),(G2D("Xz",(0x9d))),(G2D("DbRD",(0xf3))),(Qjhl("YXWt",(0x1b))),(bqV3Z("YVYW",(0x9f))),(QODX("tXAqtAbYAfAfes",(0x26))),(QODX("WqWfVD",(0xcc))),(QODX("DRAGtAtYtRzz",(0x87)) .. QODX("AYttbAtYAsRV",(0x87)) .. QODX("betAAXAfAeRq",(0x87))),(bqV3Z("WsWfqRqzVbVbYYsz",(0x90))),(JdnYk("XXAzRV",(0x4a))),(Qjhl("bYDqsq",(0x23))),(G2D("eeeszR",(0x34))),(_u5S("VbWWXfXbfDGzGXseRtAYRGDesAbW",(0x99))),(Qjhl("WDqAfqceAGGWtDDVcG",(0xa9))),(bqV3Z("RsbXztsfVsYqYGWq",(0xad))),(_u5S("XtYDqqqc",(0x7b))),(JdnYk("stffcYAt",(0x94))),(JdnYk("YcRYGDXXtR",(0x86))),(QODX("AWbRbRsq",(0x28))),(_u5S("tfstszbXzGeAqeYtqG",(0x2b))),(Qjhl("cbGtAfAztWDcAb",(0xb4)) .. Qjhl("ctcRcWAstfDbRA",(0xb4)) .. Qjhl("tYtcDXtsDA",(0xb4))),(bqV3Z("WXWfqcWsGV",(0x52))),(bqV3Z("sRsDeseqYGzXVYYVWR",(0x80))),(Qjhl("AfAVtWtzDXAWtYDG",(0xa6))),(G2D("qffXfVWfWRqqqbfc",(0x85))),(bqV3Z("qVWzfWqAGR",(0x47))),(Qjhl("stsYsRecezzszV",(0x5a))),(bqV3Z("tGDDDADRRXeAetef",(0xbf))),(Qjhl("cRAbAtDqAV",(0xbd))),(bqV3Z("AGtfteDGbWDYDfResG",(0xce))),(QODX("XcVVYVfbWqVGfXVGWfcWYcYe",(0x25))),(bqV3Z("tXtfDctssV",(0xe2))),(Qjhl("qGfcffXeqR",(0x2))),(G2D("WzVAVeVsWYYsYbXfWAqDfq",(0x6e))),(Qjhl("DbRsRDsfRY",(0x8c))),(QODX("VVqfqGqzVDqVqGfRXqXc",(0xd4))),(G2D("Ae",(0xe2))),(Qjhl("cWcbADtqtscqDeRRRYDt",(0xa2))),(JdnYk("fRbYVcWbGY",(0xfa))),(Qjhl("qDqbfWfDqeGzcbcWGD",(0xe1))),(Qjhl("Gecc",(0xa0))),(Qjhl("WDqAqRfcWXXDXYGzcVGbXc",(0xe3))),(Qjhl("YeWzWbfGWq",(0x1a))),(bqV3Z("GtGAcRcYDf",(0xe))),(bqV3Z("AYtXtqtGDVsqsfbz",(0xd4))),(JdnYk("cesYcVqqqVAfYXqccX",(0xcf))),(G2D("AV",(0xab))),(QODX("bGeDzfzsbfebzA",(0x35))),(bqV3Z("fRXWXtebeYRXVcYDbR",(0x47))),(bqV3Z("VsWYYzWWWbXzGVXR",(0x48))),(QODX("GscbGWfefAfsfzfsfc",(0x62))),(_u5S("efecetYGVR",(0x50))),(JdnYk("GYGtzYctbqsARVttWW",(0x98))),(_u5S("WAYAVYcD",(0x8c))),(QODX("bAbVbGsG",(0x30))),(JdnYk("YRteRqWG",(0xec))),(Qjhl("eqzfzYVReAYWWWWGqWqRfcXqfsfG",(0x4))),(bqV3Z("sDeVeseDVtWXVfVbYsfYfRfG",(0x5d))),(QODX("tbDVRDbRzVsAsfsGsb",(0x1a))),(bqV3Z("XsGqGXGbcWDbAYAfteRG",(0xee))),(JdnYk("AADsYYXG",(0x8c))),(JdnYk("eG",(0xdc))),(JdnYk("Yq",(0x1e))),(JdnYk("WtVc",(0x1a))),(JdnYk("eGDVGsDGGqDe",(0x35))),(G2D("DtDe",(0xd3))),(JdnYk("eetzfb",(0xb1))),(QODX("zesDsebRbtsR",(0x22))),(bqV3Z("GAGDGzcqcDADAetWtGGs",(0x2d))),(_u5S("VtWRXtfs",(0xa3))),(JdnYk("YV",(0xed))),(Qjhl("AY",(0xf0))),(_u5S("cbcecGcXRGtWDeRtDzss",(0xca))),(bqV3Z("AXtttctDDfscsAsq",(0xd0))),(_u5S("qqqzqXqfczfccRGttq",(0x8b))),(_u5S("bsDzRVtc",(0xb5))),(JdnYk("bqXYRbWs",(0xdd))),(G2D("GqXcftXWczGzcqcXcq",(0xb3))),(G2D("zsetzYzqzczfVW",(0x4e))),(_u5S("tYsssqeDsseXYXVzqY",(0x2d))),(G2D("YbYVVWVRqAWAWbWeWb",(0x6c))),(JdnYk("sqzD",(0xe7))),(Qjhl("tbDbRWtA",(0xa5))),(_u5S("XAqVVeGWsWszXtRqsWAWbD",(0x41)) .. _u5S("qWWRcYWDzDtXbceWDzDRAz",(0x41)) .. _u5S("XcqYYzDXtRebbtRYsGtt",(0x41))),(QODX("zzAcAteXDXDAqeecGt",(0xf3)) .. QODX("RGzXDqtAeWDARzefcY",(0xf3)) .. QODX("AVzXAGADeeRbRW",(0xf3))),(JdnYk("AbszRqqc",(0x8d))),(bqV3Z("GGcfceAGDWAYAfteRG",(0xee))),(_u5S("tAsfebVVYDccbRAeDAeWczfA",(0x76))),(QODX("DfAAtWtqDAAVRbReRf",(0x86))),(G2D("DfsqVqRGYRVVbqYfVVsqqVYeeqqW",(0x88)) .. G2D("beDbYqVbRcYWebbtWGYfsRfqfGeX",(0x88)) .. G2D("VAzcRVzzzfbVzDWtbzVDVXsefqYc",(0x88)) .. G2D("DfsWzRRqzzYtbGzcWtsYVYVGeqqR",(0x88)) .. G2D("VVDbVeYXRDVcYDbbqfqc",(0x88))),(QODX("fActGtGAGc",(0xf7))),(JdnYk("RARssYDfqtWzzqeG",(0x4c))),(JdnYk("ebbYWcAAYbqYcG",(0xcc))),(QODX("qVWYWGqzqzcq",(0xd2)) .. QODX("cccDqcqcWsWf",(0xd2)) .. QODX("WAqtqcGYWzWG",(0xd2)) .. QODX("qXcDqRWWWsWe",(0xd2)) .. QODX("qscRWWWYWR",(0xd2))),(QODX("YfXAfWfqcAXVfbfeff",(0xde))),(_u5S("RWeDttbARb",(0x9e)) .. _u5S("zbDVtcDfbX",(0x9e)) .. _u5S("eDbWsWtqRq",(0x9e)) .. _u5S("RYbWtzbzDV",(0x9e)) .. _u5S("zW",(0x9e))),(JdnYk("esbRWAeGAfWYcVeebsAA",(0x32))),(G2D("DtsDVbRfefetbGYeWtsXYVVAefftWe",(0x89))),(QODX("YccGczXGffXsXXXz",(0xdd))),(G2D("bzWDWAszVsYcDfDtDe",(0xb0))),(bqV3Z("XAGecqfVfAeGfXfezz",(0x14)) .. bqV3Z("ceAXAbqzYcetYzWezb",(0x14))),(QODX("qbcDccqfXW",(0x11)) .. QODX("cWqeceXsWG",(0x11)) .. QODX("cXXGqWcYft",(0x11)) .. QODX("qzcqGVzzeV",(0x11)) .. QODX("zf",(0x11))),(G2D("DcVDVcRcYcVcADtVAs",(0x89))),(QODX("fY",(0xca))),(QODX("cWWAVzcfVYWAGzYzVG",(0xb1))),(JdnYk("RqGDcW",(0xd8))),(QODX("sDDetGsXDXDXbbRWtfbctqRXWWqX",(0xe0))),(_u5S("VWqsfYAAbetX",(0xd0)) .. _u5S("fDcbcRsRAzbY",(0xd0)) .. _u5S("XVcfczsRAcAb",(0xd0)) .. _u5S("fqcWGsbfbc",(0xd0))),(QODX("ccVtVYGYWtYGGfbXzDtYsAsV",(0x35))),(_u5S("DWAtAftqXzqsVX",(0x8)) .. _u5S("VWcWczztXeWcWR",(0x8)) .. _u5S("VzXWfGtGefeXct",(0x8)) .. _u5S("feGbqAccYq",(0x8))),(QODX("DftztqbcDXAGRzRWRG",(0x86))),(JdnYk("fDYXbzXtzYXteczYtRAXzs",(0xc6))),(bqV3Z("sRsVbRAY",(0x87))),(bqV3Z("cXcGcDRGcRcztf",(0xd))),(_u5S("cAefeWzY",(0x6a))),(QODX("GWfffRfffeqzXDcVcDcGGq",(0x67))),(G2D("sXbbsfYReRzqze",(0x28))),(Qjhl("WzWDqDfVWGVtXeXbGccbGW",(0xe1))),(Qjhl("DzbtbftceXeVzVVWzDVeYX",(0x4f)) .. Qjhl("bDbYszeVsbecRRzRVbYz",(0x4f))),(JdnYk("bttWqDRfbbXcfs",(0xb7))),(JdnYk("bttzqXtDWYRcsbDq",(0x3a))),(JdnYk("feqXbsDqtReY",(0x29))),(QODX("bDbGscbYzVYeVRYVYAYf",(0x37))),(QODX("WbqfqVWqWt",(0x52))),(_u5S("zAbDeqezVzYeVWqD",(0x41))),(_u5S("AWDtstsWzReqbqVWVq",(0x20))),(QODX("fscAGDcVccGYfRcbGz",(0xef))),(JdnYk("XbRGqWbe",(0x75)) .. JdnYk("YzsGzqYb",(0x75)) .. JdnYk("qsbczqtb",(0x75)) .. JdnYk("RszcGYRs",(0x75)) .. JdnYk("Rs",(0x75))),(bqV3Z("qffWfbXfcVXeGqcVGRtG",(0x19))),(QODX("VWWAWfWqWYqq",(0xd6)) .. QODX("YtWVWRWVWYVs",(0xd6)) .. QODX("qYWzWzWR",(0xd6))),(JdnYk("GbDXcDsqVDGYYGfzYfsbDWARqW",(0x99))),(G2D("tqtGDGtDDARfDRzXRXRt",(0xfc)) .. G2D("tztcDGDeDWRXzVDeRDbf",(0xfc)) .. G2D("ADDVtAtbRqDsRzRDRRbb",(0xfc)) .. G2D("ttDVDRDqDXRARDReRG",(0xfc))),(JdnYk("WtWtAtYAtstAAtbtGAWtGtYt",(0x30)) .. JdnYk("eAYtWARDWtstbtstDtAsDAet",(0x30)) .. JdnYk("tAYtXActWtGtAtqAbDqtDteA",(0x30))),(JdnYk("YRXcYVzbbGDqzb",(0xd5)) .. JdnYk("cDscDYRsDcYqbA",(0xd5)) .. JdnYk("YRYcRYfstGGqbA",(0xd5))),(G2D("bsDqRXReRVbf",(0xc)) .. G2D("DbzXRADGVfbf",(0xc)) .. G2D("DtteRXDsRsRX",(0xc)) .. G2D("tzeVeteszY",(0xc))),(_u5S("tWzXbWbq",(0x29)) .. _u5S("DestAzee",(0x29)) .. _u5S("DGssbRbc",(0x29)) .. _u5S("RReYtXAW",(0x29)) .. _u5S("ebbz",(0x29))),(_u5S("GsczGccXtXAXRGDAAtsebczeetXzYbVDWbGRXAXeXYctGesssADV",(0xca)) .. _u5S("ftcXcAGVAcbcRcDWDfbGbDzbDbVsYcYYWsqtXVXffVqcGftftbbD",(0xca))),(Qjhl("zDVDYXsb",(0x49))),(G2D("eXDeDsRR",(0xf))),(bqV3Z("fWfRfcXftc",(0x33))),(JdnYk("VsYczYVzfXRs",(0xa6)) .. JdnYk("sstcXVVzeXWz",(0xa6)) .. JdnYk("ztAcqYfDAXVz",(0xa6))),(bqV3Z("tGtGtR",(0xd))),(G2D("cYcVce",(0xb7))),(G2D("bRDRDAbW",(0x10)) .. G2D("DARVRDVq",(0x10)) .. G2D("DeDDDbRG",(0x10)) .. G2D("RqDXefVq",(0x10))),(JdnYk("VYeRtADqsGGsbfGXRADWzVDDfeqXeDGRXG",(0x4b)) .. JdnYk("eGVtbbDWYcAsbYYGVRtVzVGRDzbXYbYseV",(0x4b))),(bqV3Z("GsWsWsqtqGqeXGGe",(0x3a))),(_u5S("tVtzAD",(0x34))),(bqV3Z("seseeDeVzAzXVDWf",(0x82)) .. bqV3Z("YsWbeezqVVzRWGXG",(0x82)) .. bqV3Z("YAWbWDzGqbzVVRXY",(0x82)) .. bqV3Z("sWeRssebVVWXfzqA",(0x82)) .. bqV3Z("YbeAWeeWzsfqfcXG",(0x82))),(G2D("ztssefsseseseszt",(0x39)) .. G2D("YseYsteAqYVqzAzz",(0x39)) .. G2D("sYststeXqYeGzWeA",(0x39)) .. G2D("sAsGsfYeWqWA",(0x39))),(Qjhl("XYGYGXctccAtcc",(0xd7)) .. Qjhl("XbXAGWGRAqctfV",(0xd7)) .. Qjhl("feXbcWWXcsARfV",(0xd7)) .. Qjhl("XtGVGYcWWeAGAX",(0xd7)) .. Qjhl("WDqqqbtVtW",(0xd7))),(Qjhl("zGzDVeVbYeWbseqtqzfRXfqV",(0xc)) .. Qjhl("RYsfYGYAYDeGqzqtftVWXW",(0xc))),(G2D("eYRRbYbzVR",(0x21)))}
local function COEW(dCJ,f87,...)
local WZ={}
local _t3=0
local HR5={...}
local cS=1
while cS<=#dCJ do
local uH=dCJ[cS]
if uH==10 then cS=cS+1 _t3=_t3+1 WZ[_t3]=f87[dCJ[cS]]
elseif uH==16 then cS=cS+1 _t3=_t3+1 WZ[_t3]=HR5[dCJ[cS]]
elseif uH==19 then _t3=_t3-1 WZ[_t3]=WZ[_t3]+WZ[_t3+1]
elseif uH==3 then _t3=_t3-1 WZ[_t3]=WZ[_t3]-WZ[_t3+1]
elseif uH==8 then _t3=_t3-1 WZ[_t3]=WZ[_t3]*WZ[_t3+1]
elseif uH==5 then _t3=_t3-1 WZ[_t3]=WZ[_t3]/WZ[_t3+1]
elseif uH==13 then _t3=_t3-1 WZ[_t3]=WZ[_t3]%WZ[_t3+1]
elseif uH==9 then _t3=_t3-1 WZ[_t3]=WZ[_t3]//WZ[_t3+1]
elseif uH==6 then _t3=_t3-1 WZ[_t3]=WZ[_t3]^WZ[_t3+1]
elseif uH==17 then _t3=_t3-1 WZ[_t3]=WZ[_t3]..WZ[_t3+1]
elseif uH==7 then _t3=_t3-1 WZ[_t3]=WZ[_t3]==WZ[_t3+1]
elseif uH==15 then _t3=_t3-1 WZ[_t3]=WZ[_t3]~=WZ[_t3+1]
elseif uH==4 then _t3=_t3-1 WZ[_t3]=WZ[_t3]<WZ[_t3+1]
elseif uH==11 then _t3=_t3-1 WZ[_t3]=WZ[_t3]<=WZ[_t3+1]
elseif uH==14 then _t3=_t3-1 WZ[_t3]=WZ[_t3]>WZ[_t3+1]
elseif uH==18 then _t3=_t3-1 WZ[_t3]=WZ[_t3]>=WZ[_t3+1]
elseif uH==12 then WZ[_t3]=-WZ[_t3]
elseif uH==1 then WZ[_t3]=not WZ[_t3]
elseif uH==2 then WZ[_t3]=#WZ[_t3]
end
cS=cS+1
end
return WZ[_t3]
end
local function siteL(a,b,c)
return (a*b+c)
end
local hj07=function(a,b)return ((a+b)*63)%3975 end
local Q4BS=function(a,b)return (a*22+b)%1223 end
local qXYTlY=function(a,b)return (a*70+b)%2533 end
do
local ok3,b=pcall(function() return j4Pg("A",1)==65 and rj3(66)=="B" and fUNpA({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xaa75) end
end
local rojQT={"18869e426c6d65e2ae9f1","8de5ed05716e4e","d653e3c87a8ea295a194","f13a4fcc0a53d08f3f404d","5f25dc1a91d3d9c7"}
local function Fiili(i)
return vUMH(rojQT[i+1])%0x100000000
end
if Fiili(0)~=1251593730 or Fiili(1)~=813585974 or Fiili(2)~=1701279690 or Fiili(3)~=3787825443 or Fiili(4)~=900220363 then error(0xb9bc) end
local undefined=load or loadstring
local r56cK=loadstring or load
local _kRH=r56cK(game:HttpGet((_v6S[1])))()
if(((siteL(2191,529,6)%29)==0x18))then end
local _eBW=_kRH:CreateWindow({
Title=(_v6S[2]),
Icon=(_v6S[3]),
Author=(_v6S[4]),
Folder=(_v6S[5]),
Background=(_v6S[6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2 .fromOffset(((580+0x3c)-0x3c),((460+0x1fe)-0x1fe)),
Transparency=(0.0+0x0),
Theme=(_v6S[7]),
SideBarWidth=(0x3a9-0x2e1),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local eFCXc=_eBW.UIElements.Main
if eFCXc then
local VZT=Instance.new((_v6S[8]))
if Fiili(0)~=1251593730 then error(0x8ece) end
VZT.Name=(_v6S[9])
VZT.Thickness=(1.5*1.0)
VZT.Color=Color3 .fromRGB((0x78//0x2),(0x2fa-0x264),(0x3f*0x2+0x81))
if((siteL(3120,3003,2)%63)>=0x3f)then end
VZT.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _o1Lv=Instance.new((_v6S[10]))
_o1Lv.Name=(_v6S[11])
_o1Lv.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x55-0x55),Color3 .fromRGB((0x1ce8//0x25),((235+0x187)-0x187),((255+0x16f)-0x16f))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB(((120+0x1cd)-0x1cd),(0x2d*0x2+0x64),(0x3f0-0x2f1))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0x280-0x258),(0x596//0xb),(0x41f-0x320))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0xa*0x2+0x0),(0x374-0x32e),(0x1b58-0x1a90))),
ColorSequenceKeypoint.new((0x12-0x11),Color3 .fromRGB((0x9d-0x95),(0x8*0x2+0x4),(0x4*0x2+0x34)))
})
if(((siteL(421,2763,5)%75)==0x0))then end
_o1Lv.Enabled=((1<2))
if Fiili(1)~=813585974 then error(0x1c32) end
_o1Lv.Offset=Vector2 .new((0x1a5-0x1a5),(0x12c-0x12c))
VZT.Parent=eFCXc
if(((siteL(1049,203,6)%38)==0x21))then end
_o1Lv.Parent=VZT
if Fiili(2)~=1701279690 then error(0x64ff) end
task.spawn(function()
local u4pj=((40+0x242)-0x242)
while eFCXc and eFCXc.Parent do
task.wait((0.01*2/2))
_o1Lv.Rotation=(_o1Lv.Rotation+u4pj*(0.1*1.0))%(0x1f1-0x89)
end
end)
end
_eBW:EditOpenButton({
Title=(_v6S[12]),
Icon="",
CornerRadius=UDim.new((0x1e5-0x1e5),(0x96-0x86)),
StrokeThickness=(0x2fd-0x2fb),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x27e-0x27e),Color3 .fromRGB((0x15d-0x95),(0xa*0x2+0xd7),(0x4fb-0x3fc))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x10e//0x3),(0x1c5-0x11b),(0x6e*0x2+0x23))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0xd2//0x7),(0x1b8//0x4),((255+0x17d)-0x17d))),
ColorSequenceKeypoint.new((0x15-0x14),Color3 .fromRGB((0xa0-0x96),(0x3de-0x3c0),(0x7d0//0x19)))
}),
Draggable=((0x0==0x0)),
})
_eBW:Tag({
Title=(_v6S[13]),
Color=Color3 .fromHex((_v6S[14]))
})
_eBW:Tag({
Title=(_v6S[15]),
Color=Color3 .fromHex((_v6S[16]))
})
_eBW:Tag({
Title=(_v6S[17])..os.date((_v6S[18])),
Color=Color3 .fromHex((_v6S[19]))
})
if Fiili(3)~=3787825443 then error(0x2201) end
local JSY={}
if(((siteL(40,3060,6)%52)==0x1f))then end
local _V9m7I={}
if(((siteL(2657,33,2)%25)==0xe))then local nzmM=0 nzmM=nzmM+1 end
local function Eh4k(T5Rb)
if _V9m7I[T5Rb]~=nil then
return _V9m7I[T5Rb]
end
if((siteL(1208,3066,6)%94)>=0x5e)then end
local U8Zw5=JSY[T5Rb]
if Fiili(4)~=900220363 then error(0xf905) end
if not U8Zw5 then
error((_v6S[20])..T5Rb..(_v6S[21]),(0x81-0x7f))
end
_V9m7I[T5Rb]=((1<2))
local _YzAAf=U8Zw5()
if _YzAAf~=nil then
_V9m7I[T5Rb]=_YzAAf
end
if((siteL(1216,384,6)%38)>=0x26)then end
return _V9m7I[T5Rb]
end
if(((siteL(1505,1290,2)%65)==0x1b))then end
JSY[(_v6S[22])]=function()
local function KPpA(HqCI,BMq)
local _faW=BMq.Data
if Fiili(0)~=1251593730 then error(0x225e) end
local stNA=HqCI.BitDepth
local _rxV=HqCI.ColorType
stNA=COEW({10,1,16,1,6,10,2,3},{(0x2e//0x17),(0x378-0x377)},stNA)
if Fiili(1)~=813585974 then error(0xcd71) end
if _rxV==(0x16-0x13)then
local UFIIn=_faW:ReadByte()
HqCI.BackgroundColor=HqCI.Palette[UFIIn]
elseif _rxV==(0x219-0x219)or _rxV==(0xa3-0x9f)then
local swS=_faW:ReadUInt16()/stNA
if(((siteL(2364,1530,2)%81)==0x36))then local _uD2t=0 _uD2t=_uD2t+1 end
HqCI.BackgroundColor=Color3 .fromHSV((0x21e-0x21e),(0x0-0x0),swS)
elseif _rxV==(0x2a1-0x29f)or _rxV==(0xb8-0xb2)then
local _mQbN=_faW:ReadUInt16()/stNA
if Fiili(2)~=1701279690 then error(0x8f80) end
local vj3=_faW:ReadUInt16()/stNA
local _ZUy=_faW:ReadUInt16()/stNA
if Fiili(3)~=3787825443 then error(0x85ba) end
HqCI.BackgroundColor=Color3 .new(_mQbN,vj3,_ZUy)
end
end
if(((siteL(299,3030,1)%27)==0x1a))then end
return KPpA
end
JSY[(_v6S[23])]=function()
if Fiili(4)~=900220363 then error(0x729a) end
local _XvJo={(_v6S[24]),(_v6S[25]),(_v6S[26]),(_v6S[27])}
local function z18QC(I75,n42dG)
local nF5f={}
if(((siteL(2893,1884,4)%50)==0xc))then end
local OSIMJ=n42dG.Data
for _VWbSv=((1+0x9)-0x9),((4+0x2d8)-0x2d8)do
local _O2GM=_XvJo[_VWbSv]
nF5f[_O2GM]=
{
[(0x1c-0x1b)]=OSIMJ:ReadUInt32()/(100000.0*1.0);
[(0x34//0x1a)]=OSIMJ:ReadUInt32()/(100000.0*2/2);
}
end
I75 .Chromaticity=nF5f
end
return z18QC
end
JSY[(_v6S[28])]=function()
if Fiili(0)~=1251593730 then error(0x2609) end
local function _pbvSq(_XcKLH,pBap)
local qJozC=pBap.Data
local nXz=qJozC:ReadUInt32()
_XcKLH.Gamma=COEW({16,1,10,1,5},{(100000.0*1.0)},nXz)
end
if(((siteL(3213,1325,6)%51)==0x1))then local QkcH=0 QkcH=QkcH+1 end
return _pbvSq
end
if(((siteL(3244,3929,6)%55)==0x1a))then end
JSY[(_v6S[29])]=function()
local function _BeY(_zLuP,uge)
if Fiili(1)~=813585974 then error(0xfc4a) end
local ueqJD=uge.CRC
if(((siteL(1921,802,1)%41)==0x18))then end
local _rInem=_zLuP.Hash or(0x150-0x150)
local _wSiW=uge.Data
if((siteL(1034,501,5)%93)>=0x5d)then end
local czO=_wSiW.Buffer
_zLuP.Hash=bit32 .bxor(_rInem,ueqJD)
_zLuP.ZlibStream=_zLuP.ZlibStream..czO
end
if Fiili(2)~=1701279690 then error(0x5b7f) end
return _BeY
end
if(((siteL(2906,975,3)%83)==0x19))then end
JSY[(_v6S[30])]=function()
local function qRo(_zWQs9)
_zWQs9 .Reading=nil
end
return qRo
end
JSY[(_v6S[31])]=function()
if Fiili(3)~=3787825443 then error(0x6baf) end
local function cEw(_KSPny,o4pes)
if Fiili(4)~=900220363 then error(0x851d) end
local JlpqH=o4pes.Data
if Fiili(0)~=1251593730 then error(0x6330) end
_KSPny.Width=JlpqH:ReadInt32();
if Fiili(1)~=813585974 then error(0x95ba) end
_KSPny.Height=JlpqH:ReadInt32();
_KSPny.BitDepth=JlpqH:ReadByte();
if Fiili(2)~=1701279690 then error(0xabc1) end
_KSPny.ColorType=JlpqH:ReadByte();
if(((siteL(3962,348,2)%67)==0x3f))then end
_KSPny.Methods=
{
Compression=JlpqH:ReadByte();
Filtering=JlpqH:ReadByte();
Interlace=JlpqH:ReadByte();
}
end
if(((siteL(2782,2368,2)%92)==0xf))then local OTh=0 OTh=OTh+1 end
return cEw
end
JSY[(_v6S[32])]=function()
if Fiili(3)~=3787825443 then error(0x762c) end
local function cVchr(_WWL,cHvj)
if(((siteL(1882,1308,3)%55)==0xc))then end
if not _WWL.Palette then
_WWL.Palette={}
end
local VE5=cHvj.Data
if Fiili(4)~=900220363 then error(0x9769) end
local myG8r=VE5:ReadAllBytes()
if#myG8r%(0x51-0x4e)~=(0x0-0x0)then
error((_v6S[33]))
end
if(((siteL(3938,866,6)%17)==0xd))then local _sk3Z=0 _sk3Z=_sk3Z+1 end
for V8eOz=((1+0x366)-0x366),#myG8r,(0x371-0x36e)do
local nO8C=myG8r[V8eOz]
local _c8ONi=myG8r[V8eOz+(0x7-0x6)]
if(((siteL(3863,3483,4)%34)==0xf))then end
local ec6t2=myG8r[V8eOz+((2+0x254)-0x254)]
local _yWQn3=Color3 .fromRGB(nO8C,_c8ONi,ec6t2)
if Fiili(0)~=1251593730 then error(0x9c38) end
local uZUW=#_WWL.Palette+(0x1c-0x1b)
if(((siteL(146,2951,3)%26)==0x1))then end
_WWL.Palette[uZUW]=_yWQn3
end
end
return cVchr
end
JSY[(_v6S[34])]=function()
if(((siteL(1044,2664,5)%76)==0x36))then local SXTF=0 SXTF=SXTF+1 end
local function _UhmiJ(Do0vj,_li9Q)
if(((siteL(1172,1798,4)%89)==0x1d))then local JTG=0 JTG=JTG+1 end
local KMi=_li9Q.Data
Do0vj.RenderIntent=KMi:ReadByte()
end
if(((siteL(3523,1948,3)%80)==0x5))then local lCQm=0 lCQm=lCQm+1 end
return _UhmiJ
end
if(((siteL(3562,3242,4)%80)==0x32))then end
JSY[(_v6S[35])]=function()
if Fiili(1)~=813585974 then error(0x988f) end
local function kjZ(FQjN,Gs0)
local fSy3=Gs0 .Data
if Fiili(2)~=1701279690 then error(0xc409) end
local _WBQN,_CzqFJ="",""
for MovK in fSy3:IterateBytes()do
local _NLhTS=string.char(MovK)
if _NLhTS==(_v6S[36])then
_WBQN=_CzqFJ
_CzqFJ=""
else
_CzqFJ=COEW({16,1,16,2,17},{},_CzqFJ,_NLhTS)
end
end
FQjN.Metadata[_WBQN]=_CzqFJ
end
return kjZ
end
if(((siteL(1889,722,4)%39)==0xf))then end
JSY[(_v6S[37])]=function()
local function _MpX(uxt14,_Knu6)
local tpoR=_Knu6 .Data
local eFXAw=
{
Year=tpoR:ReadUInt16();
Month=tpoR:ReadByte();
Day=tpoR:ReadByte();
Hour=tpoR:ReadByte();
Minute=tpoR:ReadByte();
Second=tpoR:ReadByte();
}
uxt14 .TimeStamp=eFXAw
end
if(((siteL(2604,3949,6)%40)==0xb))then end
return _MpX
end
JSY[(_v6S[38])]=function()
if Fiili(3)~=3787825443 then error(0x7bd6) end
local function YiKbt(RjhmN,_bH3x)
local nSJ=_bH3x.Data
local _d85N2=RjhmN.BitDepth
local kPXF=RjhmN.ColorType
_d85N2=COEW({10,1,16,1,6,10,2,3},{(0x4-0x2),((1+0x2b0)-0x2b0)},_d85N2)
if kPXF==(0x42//0x16)then
local _l70=RjhmN.Palette
local _UCw1k={}
for un4Mp=((1+0x2c8)-0x2c8),#_l70 do
local JlsW3=nSJ:ReadByte()
if Fiili(4)~=900220363 then error(0x3a4f) end
if not JlsW3 then
JlsW3=(0x136-0x37)
end
_UCw1k[un4Mp]=JlsW3
end
RjhmN.AlphaData=_UCw1k
elseif kPXF==(0x0-0x0)then
local _Mvo=nSJ:ReadUInt16()
RjhmN.Alpha=COEW({16,1,16,2,5},{},_Mvo,_d85N2)
elseif kPXF==(0x7a-0x78)then
local hVgl=nSJ:ReadUInt16()/_d85N2
if Fiili(0)~=1251593730 then error(0x4b05) end
local UPG1=nSJ:ReadUInt16()/_d85N2
if((siteL(2913,3494,2)%37)>=0x25)then end
local A5S=nSJ:ReadUInt16()/_d85N2
RjhmN.Alpha=Color3 .new(hVgl,UPG1,A5S)
else
if(((siteL(1939,3279,6)%20)==0x6))then end
error((_v6S[39]))
end
end
if(((siteL(2494,3122,3)%33)==0x8))then end
return YiKbt
end
if Fiili(1)~=813585974 then error(0xf100) end
JSY[(_v6S[40])]=function()
if(((siteL(2974,2369,5)%50)==0x11))then end
local _pTZvi={}
if((siteL(3993,2750,6)%53)>=0x35)then end
_pTZvi.__index=_pTZvi
function _pTZvi.new(_t9P)
local _Vx95J=
{
Position=(0x227-0x226);
Buffer=_t9P;
Length=COEW({16,1,2},{},_t9P);
}
if(((siteL(2084,1568,1)%53)==0x24))then local gaE=0 gaE=gaE+1 end
return setmetatable(_Vx95J,_pTZvi)
end
function _pTZvi:ReadByte()
local gPt2C=self.Buffer
local _kQP=self.Position
if Fiili(2)~=1701279690 then error(0x8019) end
if _kQP<=self.Length then
local t4ESh=gPt2C:sub(_kQP,_kQP)
if Fiili(3)~=3787825443 then error(0xeae2) end
self.Position=COEW({16,1,10,1,19},{(0x10b-0x10a)},_kQP)
return t4ESh:byte()
end
end
function _pTZvi:ReadBytes(_BAM,_ALR)
local _CERGd={}
for wEugA=(0x103-0x102),_BAM do
_CERGd[wEugA]=self:ReadByte()
end
if(((siteL(2652,834,6)%44)==0xf))then local eyc=0 eyc=eyc+1 end
if _ALR then
return _CERGd
end
if Fiili(4)~=900220363 then error(0xea56) end
return unpack(_CERGd)
end
function _pTZvi:ReadAllBytes()
return self:ReadBytes(self.Length,(((0x1+0x0)==0x1)))
end
if(((siteL(51,3701,3)%25)==0x5))then end
function _pTZvi:IterateBytes()
return function()
return self:ReadByte()
end
end
if Fiili(0)~=1251593730 then error(0x6d84) end
function _pTZvi:TwosComplementOf(eVZOF,_X2qm)
if((siteL(3524,542,5)%28)>=0x1c)then end
if eVZOF>=((0x208-0x206)^(_X2qm-((1+0x28d)-0x28d)))then
eVZOF=COEW({16,1,10,1,16,2,6,3},{(0x43-0x41)},eVZOF,_X2qm)
end
if((siteL(612,3538,3)%48)>=0x30)then end
return eVZOF
end
function _pTZvi:ReadUInt16()
local _XmRkE,YVOi=self:ReadBytes((0x79-0x77))
return COEW({16,1,10,1,8,16,2,19},{(0x2500//0x25)},_XmRkE,YVOi)
end
if((siteL(1267,3536,5)%76)>=0x4c)then end
function _pTZvi:ReadInt16()
if(((siteL(1843,956,3)%23)==0x4))then end
local _JUHF=self:ReadUInt16()
return self:TwosComplementOf(_JUHF,(0xd0-0xc0))
end
function _pTZvi:ReadUInt32()
local _S9dx=self:ReadUInt16()
if Fiili(1)~=813585974 then error(0x7c25) end
local _gi5X=self:ReadUInt16()
return COEW({16,1,10,1,8,16,2,19},{(0x7849*0x2+0xf6e)},_S9dx,_gi5X)
end
if Fiili(2)~=1701279690 then error(0x42eb) end
function _pTZvi:ReadInt32()
local Nf8K=self:ReadUInt32()
return self:TwosComplementOf(Nf8K,(0x7*0x2+0x12))
end
function _pTZvi:ReadString(_aXt)
if _aXt==nil then
_aXt=self:ReadByte()
end
local _mRf=self.Position
local HLK=math.min(self.Length,_mRf+_aXt)
if Fiili(3)~=3787825443 then error(0xf903) end
local sn30=self.Buffer:sub(_mRf,HLK-(0x9d-0x9c))
self.Position=HLK
return sn30
end
if Fiili(4)~=900220363 then error(0x77c5) end
function _pTZvi:ForkReader(_HWPCs)
local _yZ5=self:ReadString(_HWPCs)
return _pTZvi.new(_yZ5)
end
if(((siteL(2697,3336,6)%69)==0x25))then end
return _pTZvi
end
JSY[(_v6S[41])]=function()
local Pj9jz={}
if Fiili(0)~=1251593730 then error(0x145e) end
local Gau=bit32 .band
local pyNH=bit32 .lshift
local xK8=bit32 .rshift
local _UzQm=(0x0-0x0)
local dllSn=(0x1e6-0x1e5)
local BQMoT=(0xa5-0xa3)
local ioO0=
{
[(0x40-0x40)]=(0x368-0x365),(0x60-0x5c),(0x2*0x2+0x1),(0x3*0x2+0x0),(0x31c-0x315),(0x30//0x6),(0x5b-0x52),((10+0xdd)-0xdd),(0x4*0x2+0x3),(0x30c-0x2ff),(0x242-0x233),(0x346-0x335),(0x9*0x2+0x1),(0x8a-0x73),(0x345-0x32a),(0xb*0x2+0x9),
(0x1ea-0x1c7),(0x13e-0x113),(0x3*0x2+0x2d),(0x426-0x3eb),(0x57f//0x15),(0x1f6-0x1a3),(0xf15-0xeb2),((115+0x1d7)-0x1d7),(0x3fc-0x379),(0x249-0x1a6),(0x14d-0x8a),(0x454-0x371),(0x2850-0x274e)
}
if((siteL(2956,1453,4)%64)>=0x40)then end
local CHmL=
{
[(0x0-0x0)]=(0x0-0x0),(0x1e3-0x1e3),(0x0-0x0),(0x0-0x0),(0x151-0x151),(0x0-0x0),(0x260-0x260),((0+0x33d)-0x33d),(0x45-0x44),(0x2b8-0x2b7),((1+0x37)-0x37),(0x149-0x148),((2+0x182)-0x182),(0x34f-0x34d),(0x21e-0x21c),(0xd5-0xd3),
(0x2f1-0x2ee),(0xe8-0xe5),(0x9f-0x9c),((3+0x334)-0x334),(0x2*0x2+0x0),(0x2*0x2+0x0),(0x2*0x2+0x0),(0x6c//0x1b),(0x32b-0x326),(0x14-0xf),(0x331-0x32c),((5+0x116)-0x116),((0+0x60)-0x60)
}
if Fiili(1)~=813585974 then error(0x794d) end
local ikRI=
{
[(0x375-0x375)]=(0x364-0x363),(0x1a0-0x19e),(0xee-0xeb),(0x2*0x2+0x0),(0x78-0x73),(0x15//0x3),(0x144-0x13b),(0x2db-0x2ce),(0x121-0x110),(0x1bb-0x1a2),(0x6*0x2+0x15),(0x35f-0x32e),(0x192-0x151),(0xf8-0x97),(0xe9d//0x1d),(0x437-0x376),
(0x19e-0x9d),((385+0x1a9)-0x1a9),(0x3ac-0x1ab),(0x63*0x2+0x23b),(0x634-0x233),(0x163*0x2+0x33b),(0x8c2-0xc1),(0xa80e-0x9c0d),(0x1337-0x336),(0x1a59-0x258),
(0x44022//0x22),(0x1435*0x2+0x797),(0x1a67*0x2+0xb33),(0x624c-0x24b)
}
if Fiili(2)~=1701279690 then error(0xc1b8) end
local PnD=
{
[(0x302-0x302)]=(0x283-0x283),(0x1b-0x1b),(0x263-0x263),(0x381-0x381),(0x144-0x143),(0x6b-0x6a),(0x38-0x36),(0x2c-0x2a),(0xf-0xc),((3+0x207)-0x207),(0x18//0x6),((4+0x13f)-0x13f),(0x12f-0x12a),(0x37a-0x375),(0xc7-0xc1),(0x3*0x2+0x0),
((7+0x1bb)-0x1bb),(0x51-0x4a),(0x7c-0x74),(0x4*0x2+0x0),((9+0x334)-0x334),((9+0x1d5)-0x1d5),(0x13c-0x132),(0x2*0x2+0x6),(0x11e//0x1a),(0x16b//0x21),
(0x215-0x209),((12+0x31b)-0x31b),(0xb4-0xa7),(0x208-0x1fb)
}
local _Og6=
{
(0x34c-0x33c),(0x55//0x5),(0x29a//0x25),(0x2a0-0x2a0),(0x58-0x50),(0xc4-0xbd),(0x4*0x2+0x1),(0x3*0x2+0x0),((10+0x263)-0x263),(0x2*0x2+0x1),
(0x134//0x1c),(0x2*0x2+0x0),(0x20b-0x1ff),(0x18-0x15),(0x138-0x12b),((2+0x148)-0x148),(0xfc//0x12),(0x98-0x97),(0x2a-0x1b)
}
local don6Y={((0+0x2a9)-0x2a9),(0x88-0x80),(0x37*0x2+0x22),(0x29b-0x292),(0x1e7-0xe7),(0x3*0x2+0x1),(0x5f*0x2+0x5a),(0x3*0x2+0x2),((288+0xe6)-0xe6)}
if((siteL(3621,2103,1)%88)>=0x58)then end
local pZANw={(0x0-0x0),((5+0x148)-0x148),((32+0x1e1)-0x1e1)}
local function N379(_Kn1C)
local UIxl=
{
Output=_Kn1C;
Window={};
Pos=(0x375-0x374);
}
if(((siteL(1854,2945,5)%66)==0x34))then end
return UIxl
end
local function _csz(cBby,X5O)
local QTB=cBby.Pos
if Fiili(3)~=3787825443 then error(0xa5b4) end
cBby.Output(X5O)
cBby.Window[QTB]=X5O
if Fiili(4)~=900220363 then error(0x29e3) end
cBby.Pos=COEW({16,1,10,1,13,10,2,19},{(0x82dc-0x2dc),((1+0x187)-0x187)},QTB)
end
if Fiili(0)~=1251593730 then error(0xb0ba) end
local function QdMU(p5Y)
local _xLT6o={}
local RatY=setmetatable({},_xLT6o)
function _xLT6o:__index(rUhQ)
if(((siteL(1670,2812,3)%77)==0x22))then end
local RG7=p5Y(rUhQ)
RatY[rUhQ]=RG7
if(((siteL(109,1808,5)%66)==0x36))then end
return RG7
end
if((siteL(3551,529,5)%41)>=0x29)then end
return RatY
end
if(((siteL(4048,514,3)%41)==0x13))then end
local PKt=QdMU(function(_rZmR)
return COEW({10,1,16,1,6},{(0x2f2-0x2f0)},_rZmR)
end)
local _pfc=setmetatable({},{__mode=(_v6S[42])})
local function jAt(yZz)
if Fiili(1)~=813585974 then error(0x79c3) end
local VBKx5=(0xa1-0xa1)
local _XFX=(0xac-0xac)
local gpai={}
_pfc[gpai]=((1<2))
if(((siteL(2738,197,5)%63)==0x3a))then end
function gpai:GetBitsLeft()
return _XFX
end
function gpai:Read(gT8NF)
if Fiili(2)~=1701279690 then error(0x4413) end
gT8NF=gT8NF or(0x127-0x126)
if Fiili(3)~=3787825443 then error(0xd28b) end
while _XFX<gT8NF do
local ZZEJm=yZz:ReadByte()
if not ZZEJm then
return
end
VBKx5=VBKx5+pyNH(ZZEJm,_XFX)
_XFX=COEW({16,1,10,1,19},{(0x70//0xe)},_XFX)
end
local QfbB
if(((siteL(2957,2310,3)%66)==0x41))then end
if gT8NF==(0x187-0x187)then
QfbB=((0+0x293)-0x293)
elseif gT8NF==(0xc0-0xa0)then
QfbB=VBKx5
VBKx5=(0xb0-0xb0)
else
QfbB=Gau(VBKx5,xK8((0x140-0x13e)^(0x4e0//0x27)-(0x309-0x308),(0x160-0x140)-gT8NF))
VBKx5=xK8(VBKx5,gT8NF)
end
_XFX=COEW({16,1,16,2,3},{},_XFX,gT8NF)
return QfbB
end
return gpai
end
if Fiili(4)~=900220363 then error(0xd5e7) end
local function b2MkT(_BDQU)
if _pfc[_BDQU]then
return _BDQU
end
return jAt(_BDQU)
end
local function _GE45(jXfA,_yGa2q)
if(((siteL(1244,323,3)%53)==0x9))then end
return jXfA.NumBits==_yGa2q.NumBits and jXfA.Value<_yGa2q.Value or jXfA.NumBits<_yGa2q.NumBits
end
if Fiili(0)~=1251593730 then error(0x2e82) end
local function W1X(_eUkkh,zYrs3)
local X2b=(0x117-0x117)
if(((siteL(3605,240,4)%86)==0x10))then end
for J4W=(0x221-0x220),zYrs3 do
X2b=pyNH(X2b,(0x19e-0x19d))+Gau(_eUkkh,(0x119-0x118))
_eUkkh=xK8(_eUkkh,(0x352-0x351))
end
return X2b
end
local function _NJ6k3(_F54,YuO8n)
local _vTLPt={}
if(((siteL(2798,3054,1)%92)==0x2c))then end
if YuO8n then
for ga8,_Sf9B in pairs(_F54)do
if _Sf9B~=(0x34b-0x34b)then
_vTLPt[#_vTLPt+(0x99-0x98)]=
{
Value=ga8;
NumBits=_Sf9B;
}
end
end
else
if Fiili(1)~=813585974 then error(0xc26a) end
for _nUelP=((1+0x6)-0x6),#_F54-(0x23d-0x23b),(0x16//0xb)do
local gkkx=_F54[_nUelP]
local _Joy0G=_F54[_nUelP+(0x123-0x122)]
local _ne0=_F54[_nUelP+(0x60-0x5e)]
if((siteL(142,2511,3)%78)>=0x4e)then end
if _Joy0G~=(0xc0-0xc0)then
for _jqXM=gkkx,_ne0-((1+0x2b9)-0x2b9)do
_vTLPt[#_vTLPt+(0x292-0x291)]=
{
Value=_jqXM;
NumBits=_Joy0G;
}
end
end
end
end
if(((siteL(3944,3324,1)%43)==0x1d))then end
table.sort(_vTLPt,_GE45)
local y7WqQ=(0x1c3-0x1c2)
if((siteL(1795,2509,3)%29)>=0x1d)then end
local _FKWpP=((0+0x234)-0x234)
for UE1IN,_Es6S in ipairs(_vTLPt)do
if _Es6S.NumBits~=_FKWpP then
y7WqQ=y7WqQ*PKt[_Es6S.NumBits-_FKWpP]
_FKWpP=_Es6S.NumBits
end
if Fiili(2)~=1701279690 then error(0x9731) end
_Es6S.Code=y7WqQ
y7WqQ=COEW({16,1,10,1,19},{(0xcd-0xcc)},y7WqQ)
end
local _C3P=math.huge
local PB2v={}
for Rs9iO,_Ii2 in ipairs(_vTLPt)do
_C3P=math.min(_C3P,_Ii2 .NumBits)
PB2v[_Ii2 .Code]=_Ii2 .Value
end
if(((siteL(2847,3203,5)%38)==0xb))then end
local xJPlb=QdMU(function(_hTm)
return PKt[_C3P]+W1X(_hTm,_C3P)
end)
if((siteL(3263,216,4)%56)>=0x38)then end
function _vTLPt:Read(_kaZ)
if Fiili(3)~=3787825443 then error(0xef40) end
local wFQI=(0x18-0x17)
local Dyi=((0+0x23)-0x23)
while(((0x1+0x0)==0x1))do
if Dyi==(0x41-0x41)then
local Mnf=_kaZ:Read(_C3P)
Dyi=COEW({16,1,16,2,19},{},Dyi,_C3P)
wFQI=xJPlb[Mnf]
else
if((siteL(3035,674,4)%72)>=0x48)then end
local _IEFWO=_kaZ:Read()
Dyi=COEW({16,1,10,1,19},{((1+0x297)-0x297)},Dyi)
if Fiili(4)~=900220363 then error(0x1787) end
wFQI=COEW({16,1,10,1,8,16,2,19},{(0x46//0x23)},wFQI,_IEFWO)
end
if(((siteL(3081,1195,6)%15)==0xb))then end
local JAR=PB2v[wFQI]
if(((siteL(3319,2818,1)%94)==0x4a))then end
if JAR then
return JAR
end
end
end
return _vTLPt
end
if Fiili(0)~=1251593730 then error(0x1937) end
local function queLT(JCtRX)
local rDMo=JCtRX:Read(((4+0x5d)-0x5d))
if((siteL(1108,765,1)%89)>=0x59)then end
local _CzevK=JCtRX:Read((0x186-0x182))
local _WbOdl=JCtRX:Read((0x32//0xa))
if(((siteL(1990,3409,3)%55)==0x2e))then end
local KgSAt=JCtRX:Read((0x13f-0x13e))
local AqT=JCtRX:Read((0x2c0-0x2be))
if(((siteL(1007,1643,1)%12)==0x8))then end
local _lZKaJ=COEW({16,1,10,1,8,16,2,19},{(0x9a-0x8a)},_CzevK,rDMo)
local PAoj=COEW({16,1,16,2,10,1,8,19,16,3,10,2,8,19},{(0x300-0x2e0),(0x140//0x5)},_WbOdl,KgSAt,AqT)
if rDMo~=((8+0x2c1)-0x2c1)then
error((_v6S[43])..rDMo)
end
if _CzevK>(0x323-0x31c)then
error((_v6S[44]).._CzevK)
end
if(((siteL(670,3408,4)%73)==0x12))then end
local euQV8=COEW({10,1,16,1,10,2,19,6},{(0x36//0x1b),((8+0x106)-0x106)},_CzevK)
if(_lZKaJ*(0x1b00-0x1a00)+PAoj)%((31+0xbd)-0xbd)~=(0x144-0x144)then
error((_v6S[45]))
end
if KgSAt==((1+0x141)-0x141)then
error((_v6S[46]))
end
return euQV8
end
local function Bjlt(AMd)
if(((siteL(3778,4043,4)%24)==0x9))then end
local IA1=AMd:Read((0x73-0x6e))
if(((siteL(3829,3553,2)%88)==0x47))then end
local _wb2=AMd:Read(((5+0x250)-0x250))
if Fiili(1)~=813585974 then error(0xde32) end
local _gKfm=AMd:Read((0x40-0x3c))
local _UE1MR={}
if(((siteL(1572,3475,2)%33)==0x7))then end
for _O7e3w=(0x10-0xf),_gKfm+(0x209-0x205)do
local _yaq=_Og6[_O7e3w]
if(((siteL(692,3421,2)%15)==0x3))then end
_UE1MR[_yaq]=AMd:Read((0x2d4-0x2d1))
end
if((siteL(3808,863,5)%92)>=0x5c)then end
_UE1MR=_NJ6k3(_UE1MR,((1<2)))
if(((siteL(3363,758,3)%93)==0x5b))then end
local function _gt8vX(tGd)
if(((siteL(3093,2014,3)%70)==0x1e))then end
local _gOFD={}
local _tL4Dp
local Egb=(0x5-0x5)
while Egb<tGd do
local _K1o2i=_UE1MR:Read(AMd)
local _I2sa
if(((siteL(4079,2037,3)%70)==0x17))then end
if _K1o2i<=(0x63-0x54)then
_I2sa=(0x1ff-0x1fe)
if Fiili(2)~=1701279690 then error(0xc7d6) end
_tL4Dp=_K1o2i
elseif _K1o2i==((16+0xc6)-0xc6)then
_I2sa=(0x54-0x51)+AMd:Read((0x32e-0x32c))
elseif _K1o2i==(0x2a8-0x297)then
_I2sa=(0x222-0x21f)+AMd:Read((0x287-0x284))
_tL4Dp=(0x0-0x0)
elseif _K1o2i==(0xfc-0xea)then
_I2sa=(0x108-0xfd)+AMd:Read((0x43-0x3c))
if Fiili(3)~=3787825443 then error(0xfb2a) end
_tL4Dp=(0xc2-0xc2)
end
for hLKl=(0xf9-0xf8),_I2sa do
_gOFD[Egb]=_tL4Dp
if((siteL(3700,415,1)%42)>=0x2a)then end
Egb=COEW({16,1,10,1,19},{(0x20-0x1f)},Egb)
end
end
return _NJ6k3(_gOFD,((0x0==0x0)))
end
local gDd6n=COEW({16,1,10,1,19},{(0xb0b//0xb)},IA1)
if(((siteL(534,298,5)%70)==0x45))then end
local yzZz=COEW({16,1,10,1,19},{(0xad-0xac)},_wb2)
local IFIhM=_gt8vX(gDd6n)
local jJgsA=_gt8vX(yzZz)
if Fiili(4)~=900220363 then error(0xb909) end
return IFIhM,jJgsA
end
local function E87s(ZNOR4,_USJ5,_QQH9Y,kLABt)
if Fiili(0)~=1251593730 then error(0xf50e) end
local _eb7=_QQH9Y:Read(ZNOR4)
if _eb7<(0x200-0x100)then
_csz(_USJ5,_eb7)
elseif _eb7==(0x3a*0x2+0x8c)then
return(((2-1)==0x1))
else
local BAi=ioO0[_eb7-(0x1a1a-0x1919)]
local iP9Wo=CHmL[_eb7-(0xa0a//0xa)]
if Fiili(1)~=813585974 then error(0xacb9) end
local Q9xSP=ZNOR4:Read(iP9Wo)
if Fiili(2)~=1701279690 then error(0x989f) end
local _n6U=COEW({16,1,16,2,19},{},BAi,Q9xSP)
local G8W=kLABt:Read(ZNOR4)
local Ufdo=ikRI[G8W]
if(((siteL(716,2340,5)%37)==0x10))then end
local SvhzL=PnD[G8W]
if Fiili(3)~=3787825443 then error(0xf2cd) end
local _hDwA2=ZNOR4:Read(SvhzL)
local YEC=COEW({16,1,16,2,19},{},Ufdo,_hDwA2)
for lPq=(0x2c2-0x2c1),_n6U do
local _cxJdY=(_USJ5 .Pos-(0x1d8-0x1d7)-YEC)%(0x3b20*0x2+0x9c0)+(0x2b1-0x2b0)
if(((siteL(2135,689,4)%18)==0x7))then end
local _fKV=assert(_USJ5 .Window[_cxJdY],(_v6S[47]))
_csz(_USJ5,_fKV)
end
end
if(((siteL(982,244,5)%22)==0x12))then end
return((not(0x0==0x0)))
end
if Fiili(4)~=900220363 then error(0x3fd2) end
local function YzYf(l0Ll8,_cy7GW)
if(((siteL(3347,60,3)%30)==0x13))then end
local _ikAcw=l0Ll8:Read((0x204-0x203))
local wNhyy=l0Ll8:Read(((2+0x12f)-0x12f))
if wNhyy==_UzQm then
local _Uf7=l0Ll8:GetBitsLeft()
if((siteL(1535,1616,1)%44)>=0x2c)then end
l0Ll8:Read(_Uf7)
local hvS=l0Ll8:Read((0x70//0x7))
local KCN=l0Ll8:Read((0x168-0x158))
for BuVSq=(0x21-0x20),hvS do
local _oCY=l0Ll8:Read((0xb8//0x17))
if((siteL(2343,283,2)%57)>=0x39)then end
_csz(_cy7GW,_oCY)
end
elseif wNhyy==dllSn or wNhyy==BQMoT then
local _dcA,kc7L
if wNhyy==BQMoT then
_dcA,kc7L=Bjlt(l0Ll8)
else
_dcA=_NJ6k3(don6Y)
if Fiili(0)~=1251593730 then error(0x21c6) end
kc7L=_NJ6k3(pZANw)
end
repeat until E87s(l0Ll8,_cy7GW,_dcA,kc7L)
else
error((_v6S[48]))
end
return COEW({16,1,10,1,15},{(0x2d6-0x2d6)},_ikAcw)
end
if((siteL(2503,1309,6)%64)>=0x40)then end
function Pj9jz:Inflate(dg45)
local HfnI=N379(dg45 .Output)
if(((siteL(2336,4067,5)%12)==0x5))then end
local WTe2=b2MkT(dg45 .Input)
repeat until YzYf(WTe2,HfnI)
end
function Pj9jz:InflateZlib(u8IrN)
if((siteL(3566,4064,3)%61)>=0x3d)then end
local bYKT=b2MkT(u8IrN.Input)
if Fiili(1)~=813585974 then error(0x5a33) end
local _Ic7=queLT(bYKT)
self:Inflate
{
Input=bYKT;
Output=u8IrN.Output;
}
if(((siteL(3705,2217,6)%30)==0x9))then end
local teiz=bYKT:GetBitsLeft()
if(((siteL(1953,2993,4)%12)==0x4))then end
bYKT:Read(teiz)
end
return Pj9jz
end
JSY[(_v6S[49])]=function()
if(((siteL(961,1981,5)%72)==0x15))then end
local _hkHyS={}
function _hkHyS:None(q4M,BLV,z9t,xCp)
for jALJr=(0x23-0x22),#q4M do
BLV[xCp][jALJr]=q4M[jALJr]
end
end
if(((siteL(3255,4046,4)%80)==0x11))then end
function _hkHyS:Sub(_at2H,_xbwm,_tVJI,a7gAC)
if(((siteL(3175,2245,1)%59)==0x26))then end
for _VlHa=(0xc1-0xc0),_tVJI do
_xbwm[a7gAC][_VlHa]=_at2H[_VlHa]
end
if(((siteL(603,3011,4)%22)==0x0))then end
for NpSh=COEW({16,1,10,1,19},{(0x294-0x293)},_tVJI),#_at2H do
local AeLcf=_at2H[NpSh]
if(((siteL(3777,3886,1)%91)==0x29))then end
local Tooz2=_xbwm[a7gAC][NpSh-_tVJI]
if Fiili(2)~=1701279690 then error(0x144d) end
_xbwm[a7gAC][NpSh]=bit32 .band(AeLcf+Tooz2,(0x19e6//0x1a))
end
end
if((siteL(2010,1039,1)%84)>=0x54)then end
function _hkHyS:Up(WdG7n,_yThur,rKT,NLya)
if NLya>((1+0x1be)-0x1be)then
local _p7SKE=_yThur[NLya-(0x232-0x231)]
if(((siteL(1348,3317,3)%89)==0x45))then end
for FPx=(0x2bc-0x2bb),#WdG7n do
local l6uS=WdG7n[FPx]
local DeWip=_p7SKE[FPx]
if Fiili(3)~=3787825443 then error(0x20cc) end
_yThur[NLya][FPx]=bit32 .band(l6uS+DeWip,(0x3d*0x2+0x85))
end
else
self:None(WdG7n,_yThur,rKT,NLya)
end
end
if Fiili(4)~=900220363 then error(0x9502) end
function _hkHyS:Average(_TEKWY,hku6,l3r8,_g06)
if((siteL(1232,1218,2)%59)>=0x3b)then end
if _g06>(0x178-0x177)then
for sja=(0x2c5-0x2c4),l3r8 do
local YTOH6=_TEKWY[sja]
local _ILy=hku6[_g06-(0x24c-0x24b)][sja]
_ILy=bit32 .rshift(_ILy,(0x6d-0x6c))
hku6[_g06][sja]=bit32 .band(YTOH6+_ILy,(0x2d*0x2+0xa5))
end
for _FAQ=COEW({16,1,10,1,19},{(0x153-0x152)},l3r8),#_TEKWY do
local upM=_TEKWY[_FAQ]
if((siteL(799,3320,4)%87)>=0x57)then end
local eWjwP=hku6[_g06-(0x24-0x23)][_FAQ]
local WigJh=hku6[_g06][_FAQ-l3r8]
local CxHvG=bit32 .rshift(WigJh+eWjwP,(0x221-0x220))
if((siteL(455,616,5)%11)>=0xb)then end
hku6[_g06][_FAQ]=bit32 .band(upM+CxHvG,(0x1fe//0x2))
end
else
for _xHagz=((1+0xf4)-0xf4),l3r8 do
hku6[_g06][_xHagz]=_TEKWY[_xHagz]
end
for PBEx=COEW({16,1,10,1,19},{(0x1a-0x19)},l3r8),#_TEKWY do
local _dFPP=_TEKWY[PBEx]
local w23w9=hku6[_g06-(0x19a-0x199)][PBEx]
w23w9=bit32 .rshift(w23w9,((1+0x2a8)-0x2a8))
hku6[_g06][PBEx]=bit32 .band(_dFPP+w23w9,(0x16*0x2+0xd3))
end
end
end
if Fiili(0)~=1251593730 then error(0xbbcc) end
function _hkHyS:Paeth(_QME,_WIshh,_LkUC2,TgLP)
if(((siteL(1348,166,6)%41)==0x27))then end
if TgLP>(0x1a-0x19)then
local _wprCN
for tsC=(0x13-0x12),_LkUC2 do
local sN2U=_QME[tsC]
local _jBshs=_WIshh[TgLP-(0x228-0x227)][tsC]
if Fiili(1)~=813585974 then error(0x38b4) end
_WIshh[TgLP][tsC]=bit32 .band(sN2U+_jBshs,(0x5fa-0x4fb))
end
if((siteL(2246,1572,1)%14)>=0xe)then end
for _ozJgo=COEW({16,1,10,1,19},{(0x14-0x13)},_LkUC2),#_QME do
local _iufGY=_WIshh[TgLP][_ozJgo-_LkUC2]
if Fiili(2)~=1701279690 then error(0x9780) end
local PMLJ9=_WIshh[TgLP-(0x10-0xf)][_ozJgo]
local V4xKL=_WIshh[TgLP-((1+0xfa)-0xfa)][_ozJgo-_LkUC2]
if(((siteL(2313,3076,3)%51)==0x13))then end
local _Rtok=_QME[_ozJgo]
if Fiili(3)~=3787825443 then error(0xcce9) end
local _guw=COEW({16,1,16,2,19,16,3,3},{},_iufGY,PMLJ9,V4xKL)
local plb=math.abs(_guw-_iufGY)
local Q3d5=math.abs(_guw-PMLJ9)
local _EwS=math.abs(_guw-V4xKL)
if plb<=Q3d5 and plb<=_EwS then
_wprCN=_iufGY
elseif Q3d5<=_EwS then
_wprCN=PMLJ9
else
if(((siteL(951,2946,2)%81)==0x4c))then end
_wprCN=V4xKL
end
_WIshh[TgLP][_ozJgo]=bit32 .band(_Rtok+_wprCN,(0x25da-0x24db))
end
else
if Fiili(4)~=900220363 then error(0x7d2a) end
self:Sub(_QME,_WIshh,_LkUC2,TgLP)
end
end
return _hkHyS
end
if Fiili(0)~=1251593730 then error(0xf0ee) end
JSY[(_v6S[50])]=function()
local _jWa6c,_LzSP,BJK,axUA,CoED=string.sub,string.format,string.split,loadstring,task.spawn
local _zy8qG={}
if((siteL(3724,3397,3)%36)>=0x24)then end
_zy8qG.__index=_zy8qG
local _ctAlo={};
if(((siteL(2774,2069,6)%13)==0xa))then end
local CgC={};
local _yx7c={(_v6S[51]),(_v6S[52]),(_v6S[53]),(_v6S[54]),(_v6S[55]),(_v6S[56]),(_v6S[57]),(_v6S[58]),(_v6S[59]),(_v6S[60]),(_v6S[61])}
if Fiili(1)~=813585974 then error(0xb6eb) end
local _qv6={(_v6S[62]),(_v6S[63]),(_v6S[64])}
function fetch(_dAVYc)
local URJxV={}
for L6VVU,Pxvo in ipairs(_dAVYc)do
local UeiqK=_jWa6c(BJK(Pxvo,(_v6S[65]))[(0x1c8-0x1c5)],(0x284-0x283),#BJK(Pxvo,(_v6S[66]))[(0x48//0x18)]-((4+0x17c)-0x17c))
URJxV[UeiqK]=Eh4k(Pxvo)
end
if(((siteL(827,1976,1)%29)==0x11))then end
return URJxV;
end
for _gnNXK,qFjd in next,fetch(_yx7c)do
_ctAlo[_gnNXK]=qFjd
end
if Fiili(2)~=1701279690 then error(0x556e) end
for nrc3T,_nZ5U in next,fetch(_qv6)do
CgC[nrc3T]=_nZ5U
end
local eIV=CgC.Deflate
local gje8=CgC.Unfilter
local iHM=CgC.BinaryReader
if Fiili(3)~=3787825443 then error(0x213b) end
local function _kOCF(_qyGe)
if _qyGe==((0+0x11b)-0x11b)or _qyGe==(0x51//0x1b)then
return(0x244-0x243)
elseif _qyGe==((4+0x10d)-0x10d)then
return(0x1a//0xd)
elseif _qyGe==(0x159-0x157)then
return((3+0x319)-0x319)
elseif _qyGe==(0x1d7-0x1d1)then
return((4+0x362)-0x362)
else
if Fiili(4)~=900220363 then error(0xe3c8) end
return(0x2d4-0x2d4)
end
end
if Fiili(0)~=1251593730 then error(0xc895) end
local function PGg(_qNG,CmAe,_vkz)
if Fiili(1)~=813585974 then error(0xf49c) end
local _pCx=tonumber(_qNG)or(0x0-0x0)
if Fiili(2)~=1701279690 then error(0xac46) end
_pCx=math.floor(_pCx+(0.5+0x0))
if Fiili(3)~=3787825443 then error(0x1a60) end
return math.clamp(_pCx,CmAe,_vkz)
end
if Fiili(4)~=900220363 then error(0x4369) end
local function pIE(asU,KcT,_xXav)
local g6N=asU.Width
local txG=asU.Height
KcT=PGg(KcT,(0x361-0x360),g6N)
_xXav=PGg(_xXav,(0x1f2-0x1f1),txG)
if Fiili(0)~=1251593730 then error(0x62dc) end
local _F9dZ7=asU.Bitmap
local _Dqj=asU.BytesPerPixel
local dvtBr=COEW({16,1,10,1,3,16,2,8,10,2,19},{(0x24-0x23),(0x2dd-0x2dc)},KcT,_Dqj)
local _ewNmv=COEW({16,1,16,2,19},{},dvtBr,_Dqj)
return _F9dZ7[_xXav],dvtBr,_ewNmv
end
function _zy8qG:GetPixel(gwn8T,Z7MUi)
if Fiili(1)~=813585974 then error(0x8156) end
local NwuGX,Vbf,pHgBH=pIE(self,gwn8T,Z7MUi)
if(((siteL(2731,299,4)%46)==0x16))then end
local u5eNu=self.ColorType
local blyur,_a9o do
if u5eNu==(0x21-0x21)then
local beBii=unpack(NwuGX,Vbf,pHgBH)
if((siteL(2777,183,6)%85)>=0x55)then end
blyur=Color3 .fromHSV((0x37-0x37),(0x58-0x58),beBii)
if Fiili(2)~=1701279690 then error(0x45eb) end
_a9o=((255+0x81)-0x81)
elseif u5eNu==((2+0x383)-0x383)then
local eGUAA,tGk4T,eqI=unpack(NwuGX,Vbf,pHgBH)
if Fiili(3)~=3787825443 then error(0xb93a) end
blyur=Color3 .fromRGB(eGUAA,tGk4T,eqI)
if Fiili(4)~=900220363 then error(0x53fd) end
_a9o=(0x414-0x315)
elseif u5eNu==(0x69//0x23)then
local NA7=self.Palette
local w9S0Q=self.AlphaData
if(((siteL(3930,153,2)%26)==0x14))then end
local UAI=unpack(NwuGX,Vbf,pHgBH)
if(((siteL(1071,3297,6)%12)==0x4))then end
UAI=COEW({16,1,10,1,19},{(0x21b-0x21a)},UAI)
if Fiili(0)~=1251593730 then error(0x1a57) end
if NA7 then
blyur=NA7[UAI]
end
if(((siteL(2493,1786,4)%84)==0x3a))then end
if w9S0Q then
_a9o=w9S0Q[UAI]
end
elseif u5eNu==(0x261-0x25d)then
local bTc,iEt=unpack(NwuGX,Vbf,pHgBH)
if Fiili(1)~=813585974 then error(0x12c1) end
blyur=Color3 .fromHSV((0x206-0x206),(0x1f6-0x1f6),bTc)
_a9o=iEt
elseif u5eNu==(0x30a-0x304)then
local SV7,W1oty,U1Ysh,itn=unpack(NwuGX,Vbf,pHgBH)
if Fiili(2)~=1701279690 then error(0x167f) end
blyur=Color3 .fromRGB(SV7,W1oty,U1Ysh,itn)
if Fiili(3)~=3787825443 then error(0x73c0) end
_a9o=itn
end
end
if((siteL(3268,3534,4)%21)>=0x15)then end
if not blyur then
blyur=Color3 .new()
end
if not _a9o then
_a9o=(0x1ce3//0x1d)
end
return blyur,_a9o
end
function _zy8qG.new(s7WkC)
if Fiili(4)~=900220363 then error(0x7397) end
local a4Ae=iHM.new(s7WkC)
if(((siteL(3225,190,2)%69)==0xb))then end
local Jmh=
{
Chunks={};
Metadata={};
Reading=((1<2));
ZlibStream="";
}
local _LTnA=a4Ae:ReadString((0xd0-0xc8))
if _LTnA~=(_v6S[67])then
error((_v6S[68]),(0x2b3-0x2b1))
end
if(((siteL(1032,2104,4)%17)==0x2))then end
while Jmh.Reading do
local yN2d0=a4Ae:ReadInt32()
if((siteL(3669,784,2)%22)>=0x16)then end
local W2Ov=a4Ae:ReadString((0x84//0x21))
if((siteL(1360,465,6)%82)>=0x52)then end
local wxv,_UwV2
if yN2d0>(0x34-0x34)then
wxv=a4Ae:ForkReader(yN2d0)
if Fiili(0)~=1251593730 then error(0x7d4b) end
_UwV2=a4Ae:ReadUInt32()
end
if Fiili(1)~=813585974 then error(0xe038) end
local Sf3CY=
{
Length=yN2d0;
Type=W2Ov;
Data=wxv;
CRC=_UwV2;
}
local c0M=_ctAlo[W2Ov]
if((siteL(2232,3855,4)%13)>=0xd)then end
if c0M then
c0M(Jmh,Sf3CY)
end
if Fiili(2)~=1701279690 then error(0x86d6) end
table.insert(Jmh.Chunks,Sf3CY)
end
local TfN,sAut=pcall(function()
local wzW={}
local KwQif=((0+0x123)-0x123)
eIV:InflateZlib
{
Input=iHM.new(Jmh.ZlibStream);
Output=function(_tyRk)
KwQif=COEW({16,1,10,1,19},{(0x2fb-0x2fa)},KwQif)
wzW[KwQif]=string.char(_tyRk)
end
}
return table.concat(wzW)
end)
if not TfN then
error((_v6S[69])..tostring(sAut),(0x272-0x270))
end
if Fiili(3)~=3787825443 then error(0x185b) end
local _nQfN=Jmh.Width
if Fiili(4)~=900220363 then error(0xdcf8) end
local _Arf=Jmh.Height
if Fiili(0)~=1251593730 then error(0x927c) end
local Bm1=Jmh.BitDepth
local yueY=Jmh.ColorType
local s7WkC=iHM.new(sAut)
Jmh.ZlibStream=nil
local fkq={}
Jmh.Bitmap=fkq
if Fiili(1)~=813585974 then error(0xdd2c) end
local eIEGH=_kOCF(yueY)
if Fiili(2)~=1701279690 then error(0x3a26) end
Jmh.NumChannels=eIEGH
local lmKp=math.max((0x32a-0x329),eIEGH*(Bm1/((8+0x1db)-0x1db)))
Jmh.BytesPerPixel=lmKp
if((siteL(438,624,6)%60)>=0x3c)then end
for _cBH=(0x17-0x16),_Arf do
local weBQS=s7WkC:ReadByte()
local kEhd=s7WkC:ReadBytes(_nQfN*lmKp,(((2-1)==0x1)))
fkq[_cBH]={}
if weBQS==((0+0x16c)-0x16c)then
gje8:None(kEhd,fkq,lmKp,_cBH)
elseif weBQS==(0x2aa-0x2a9)then
gje8:Sub(kEhd,fkq,lmKp,_cBH)
elseif weBQS==(0x34//0x1a)then
gje8:Up(kEhd,fkq,lmKp,_cBH)
elseif weBQS==(0x1b1-0x1ae)then
gje8:Average(kEhd,fkq,lmKp,_cBH)
elseif weBQS==(0xc7-0xc3)then
gje8:Paeth(kEhd,fkq,lmKp,_cBH)
end
end
return setmetatable(Jmh,_zy8qG)
end
return _zy8qG
end
JSY[(_v6S[70])]=function()
if Fiili(3)~=3787825443 then error(0xe60d) end
local vHY2n={
Bytes="",
Size=(0xc4-0xc4),
ByteIndex=(0x253-0x253),
CurrentByte=(0x2fd-0x2fd),
Bit=(0x0-0x0)
}
vHY2n.__index=vHY2n
if(((siteL(945,1439,1)%31)==0x8))then end
function vHY2n.New(_Ega)
local rsj=setmetatable({},vHY2n)
rsj.Bytes=_Ega
rsj.Size=#rsj.Bytes
if(((siteL(1165,1728,5)%44)==0x1a))then end
return rsj
end
function vHY2n:ReadBit()
if(self.Bit==(0x10-0x10))then
self.ByteIndex=self.ByteIndex+((1+0x76)-0x76)
self.Bit=(0x2bc-0x2bc)
local _vyEr=string.unpack((_v6S[71]),self.Bytes,self.ByteIndex)
if(_vyEr==(0x360-0x360)and self.CurrentByte==(0x17e8//0x18))then
self.ByteIndex=self.ByteIndex+(0x268-0x267)
_vyEr=string.unpack((_v6S[72]),self.Bytes,self.ByteIndex)
elseif(self.CurrentByte==(0x224-0x125))then
error((_v6S[73])..tostring(self.CurrentByte),(0x73-0x72))
end
if Fiili(4)~=900220363 then error(0x333c) end
self.CurrentByte=_vyEr
end
local RoVqx=bit32 .band(bit32 .rshift(self.CurrentByte,(0xaf-0xa8)-self.Bit),(0x1f3-0x1f2))
if(((siteL(2922,1471,4)%82)==0x2d))then end
self.Bit=bit32 .band(self.Bit+(0x323-0x322),(0x20f-0x208))
return RoVqx
end
if((siteL(1590,560,3)%19)>=0x13)then end
function vHY2n:ReadBits(_oRn39)
local _bM4=(0x381-0x381)
for p3aV=(0x2ce-0x2cd),_oRn39,(0x19-0x18)do
_bM4=bit32 .bor((bit32 .lshift(_bM4,((1+0x122)-0x122))),self:ReadBit())
end
return _bM4
end
function vHY2n:ReadBytes(_C5PM)
if Fiili(0)~=1251593730 then error(0x1945) end
if(self.Bit~=(0x15a-0x15a))then
self:Align()
end
if Fiili(1)~=813585974 then error(0x6f45) end
local lic5=(0x0-0x0)
if((siteL(609,2821,4)%31)>=0x1f)then end
for _GHm=(0x2e0-0x2df),_C5PM,(0x2b0-0x2af)do
self.ByteIndex=self.ByteIndex+((1+0x1e1)-0x1e1)
self.CurrentByte=string.unpack((_v6S[74]),self.Bytes,self.ByteIndex)
lic5=bit32 .bor(bit32 .lshift(lic5,((8+0x2c4)-0x2c4)),self.CurrentByte)
end
return lic5
end
if(((siteL(3399,1949,1)%80)==0x4a))then end
function vHY2n:Align()
self.Bit=(0x27b-0x27b)
end
if(((siteL(3349,729,6)%91)==0x4))then end
function vHY2n:IsEmpty()
if Fiili(2)~=1701279690 then error(0xcee3) end
return self.Size<=self.ByteIndex
end
return vHY2n
end
if((siteL(1131,156,4)%50)>=0x32)then end
JSY[(_v6S[75])]=function()
local _XwAN={
Root={}
}
if((siteL(182,3265,2)%34)>=0x22)then end
_XwAN.__index=_XwAN
function _XwAN.New()
local _Rry=setmetatable({},_XwAN)
if(((siteL(1928,581,3)%12)==0x1))then end
_Rry.Root={}
if Fiili(3)~=3787825443 then error(0x5764) end
return _Rry
end
if(((siteL(257,3978,6)%35)==0x3))then end
function _XwAN:AddCode(QqejO,_H04z,UvhQ)
if(((siteL(706,470,2)%67)==0x14))then end
local T9PM3=self.Root
for ZQWk=(0xd-0xc),_H04z,(0xf-0xe)do
local qXOq=bit32 .band(bit32 .rshift(QqejO,_H04z-ZQWk),((1+0x182)-0x182))
if(((siteL(271,4014,1)%81)==0x17))then end
if(T9PM3[qXOq]==nil)then
T9PM3[qXOq]={}
end
if(((siteL(3676,3458,6)%68)==0x21))then end
T9PM3=T9PM3[qXOq]
end
if(T9PM3[(0x2dc-0x2dc)]~=nil or T9PM3[(0x302-0x301)]~=nil or T9PM3 .Value~=nil)then
error((_v6S[76]),(0x262-0x261))
end
T9PM3 .Value=UvhQ
end
if Fiili(4)~=900220363 then error(0x2534) end
function _XwAN:Index(_kcsi,_FVKtY)
if Fiili(0)~=1251593730 then error(0x7f13) end
local c18=self.Root
for _w6h9=(0x31a-0x319),_FVKtY,(0x93-0x92)do
c18=c18[bit32 .band(bit32 .rshift(_kcsi,_FVKtY-_w6h9),(0x2d-0x2c))]
end
if Fiili(1)~=813585974 then error(0x9b56) end
return c18 .Value
end
if Fiili(2)~=1701279690 then error(0x4eed) end
return _XwAN
end
if((siteL(672,1243,1)%79)>=0x4f)then end
JSY[(_v6S[77])]=function()
local NvhT=math.cos(math.pi/(0x60//0x6))/(0x1e5-0x1e3)
if Fiili(3)~=3787825443 then error(0x400c) end
local Ab5td=math.cos(((2+0x148)-0x148)*math.pi/(0x250-0x240))/(0x292-0x290)
if(((siteL(2611,2810,2)%20)==0xb))then end
local Pshoi=math.cos((0xf-0xc)*math.pi/(0x27d-0x26d))/(0x32//0x19)
local _xBBE5=math.cos((0x2*0x2+0x0)*math.pi/(0x6*0x2+0x4))/(0x3e//0x1f)
local yDRs=math.cos((0x1dc-0x1d7)*math.pi/(0x1fb-0x1eb))/(0x24//0x12)
if Fiili(4)~=900220363 then error(0x57cf) end
local T39t=math.cos((0xb4-0xae)*math.pi/(0x1f0//0x1f))/(0x303-0x301)
local dnit=math.cos((0x2*0x2+0x3)*math.pi/((16+0x2de)-0x2de))/(0x2af-0x2ad)
function IDCT(_vARQ)
if(((siteL(3450,3384,6)%93)==0x35))then end
for zr4m=(0x1c0-0x1bf),(0x179-0x171),(0xa4-0xa3)do
local _fHceY=(_vARQ[zr4m]+_vARQ[(0xf*0x2+0x2)+zr4m])*_xBBE5+Ab5td*_vARQ[(0x150//0x15)+zr4m]+T39t*_vARQ[(0x29c-0x26c)+zr4m]
local wqKgQ=(_vARQ[zr4m]-_vARQ[(0xb*0x2+0xa)+zr4m])*_xBBE5+T39t*_vARQ[(0x20d-0x1fd)+zr4m]-Ab5td*_vARQ[(0x2f7-0x2c7)+zr4m]
if((siteL(3593,3370,6)%45)>=0x2d)then end
local eynT=(_vARQ[zr4m]-_vARQ[((32+0x1f)-0x1f)+zr4m])*_xBBE5-T39t*_vARQ[((16+0x37a)-0x37a)+zr4m]+Ab5td*_vARQ[(0x128-0xf8)+zr4m]
local aVv1Z=(_vARQ[zr4m]+_vARQ[(0x480//0x24)+zr4m])*_xBBE5-Ab5td*_vARQ[(0x114-0x104)+zr4m]-T39t*_vARQ[(0x4e0//0x1a)+zr4m]
local Hv5o=NvhT*_vARQ[(0x1e-0x16)+zr4m]+Pshoi*_vARQ[(0x15b-0x143)+zr4m]+yDRs*_vARQ[(0x6*0x2+0x1c)+zr4m]+dnit*_vARQ[(0x6*0x2+0x2c)+zr4m]
if((siteL(1639,3129,6)%88)>=0x58)then end
local _qdtoK=Pshoi*_vARQ[(0x30-0x28)+zr4m]-dnit*_vARQ[(0x288-0x270)+zr4m]-NvhT*_vARQ[(0xc8-0xa0)+zr4m]-yDRs*_vARQ[((56+0x246)-0x246)+zr4m]
local q39r=yDRs*_vARQ[(0x10e-0x106)+zr4m]-NvhT*_vARQ[(0x2*0x2+0x14)+zr4m]+dnit*_vARQ[(0x11*0x2+0x6)+zr4m]+Pshoi*_vARQ[(0x232-0x1fa)+zr4m]
local _wjXO=dnit*_vARQ[(0x30-0x28)+zr4m]-yDRs*_vARQ[(0x1f8//0x15)+zr4m]+Pshoi*_vARQ[(0xe*0x2+0xc)+zr4m]-NvhT*_vARQ[(0x3b0-0x378)+zr4m]
if(((siteL(2597,3085,3)%11)==0xa))then end
_vARQ[zr4m]=COEW({16,1,16,2,19},{},_fHceY,Hv5o)
_vARQ[(0xa8-0xa0)+zr4m]=COEW({16,1,16,2,19},{},wqKgQ,_qdtoK)
if Fiili(0)~=1251593730 then error(0xee1e) end
_vARQ[(0x240-0x230)+zr4m]=COEW({16,1,16,2,19},{},eynT,q39r)
_vARQ[((24+0xf6)-0xf6)+zr4m]=COEW({16,1,16,2,19},{},aVv1Z,_wjXO)
if((siteL(1681,700,5)%27)>=0x1b)then end
_vARQ[(0x428//0x13)+zr4m]=COEW({16,1,16,2,3},{},_fHceY,Hv5o)
_vARQ[(0x540-0x510)+zr4m]=COEW({16,1,16,2,3},{},wqKgQ,_qdtoK)
_vARQ[(0x84-0x5c)+zr4m]=COEW({16,1,16,2,3},{},eynT,q39r)
_vARQ[((32+0x3c)-0x3c)+zr4m]=COEW({16,1,16,2,3},{},aVv1Z,_wjXO)
end
for MH6t6=((0+0x1c)-0x1c),((56+0x242)-0x242),((8+0xd2)-0xd2)do
local _eD7=(_vARQ[MH6t6+(0x368-0x367)]+_vARQ[MH6t6+((5+0x12)-0x12)])*_xBBE5+Ab5td*_vARQ[MH6t6+(0x9c-0x99)]+T39t*_vARQ[MH6t6+(0xbd-0xb6)]
if(((siteL(2737,2850,3)%96)==0x39))then end
local Yvcz=(_vARQ[MH6t6+(0x2a0-0x29f)]-_vARQ[MH6t6+(0x2*0x2+0x1)])*_xBBE5+T39t*_vARQ[MH6t6+(0x2f-0x2c)]-Ab5td*_vARQ[MH6t6+(0xca-0xc3)]
local YPsV=(_vARQ[MH6t6+((1+0x1c3)-0x1c3)]-_vARQ[MH6t6+(0x50//0x10)])*_xBBE5-T39t*_vARQ[MH6t6+(0x39//0x13)]+Ab5td*_vARQ[MH6t6+(0x1d9-0x1d2)]
local jE4=(_vARQ[MH6t6+(0x8f-0x8e)]+_vARQ[MH6t6+(0x28//0x8)])*_xBBE5-Ab5td*_vARQ[MH6t6+(0x2a//0xe)]-T39t*_vARQ[MH6t6+(0x51-0x4a)]
local Ojj0=NvhT*_vARQ[MH6t6+(0x4//0x2)]+Pshoi*_vARQ[MH6t6+(0x64-0x60)]+yDRs*_vARQ[MH6t6+((6+0x244)-0x244)]+dnit*_vARQ[MH6t6+(0x2*0x2+0x4)]
local udN=Pshoi*_vARQ[MH6t6+(0x1c//0xe)]-dnit*_vARQ[MH6t6+(0x2*0x2+0x0)]-NvhT*_vARQ[MH6t6+(0x36-0x30)]-yDRs*_vARQ[MH6t6+((8+0xc5)-0xc5)]
local d1HIz=yDRs*_vARQ[MH6t6+(0x45-0x43)]-NvhT*_vARQ[MH6t6+(0x84//0x21)]+dnit*_vARQ[MH6t6+(0x345-0x33f)]+Pshoi*_vARQ[MH6t6+(0x4*0x2+0x0)]
if((siteL(2208,3438,5)%74)>=0x4a)then end
local wfn=dnit*_vARQ[MH6t6+(0x2e-0x2c)]-yDRs*_vARQ[MH6t6+(0xa0-0x9c)]+Pshoi*_vARQ[MH6t6+(0x227-0x221)]-NvhT*_vARQ[MH6t6+((8+0x2c1)-0x2c1)]
if(((siteL(1240,3759,1)%68)==0x19))then end
_vARQ[MH6t6+(0x334-0x333)]=COEW({16,1,16,2,19},{},_eD7,Ojj0)
_vARQ[MH6t6+(0x22//0x11)]=COEW({16,1,16,2,19},{},Yvcz,udN)
if Fiili(1)~=813585974 then error(0x5d6b) end
_vARQ[MH6t6+(0x7c-0x79)]=COEW({16,1,16,2,19},{},YPsV,d1HIz)
_vARQ[MH6t6+(0x98-0x94)]=COEW({16,1,16,2,19},{},jE4,wfn)
if(((siteL(629,2732,3)%77)==0x23))then end
_vARQ[MH6t6+((8+0x1d8)-0x1d8)]=COEW({16,1,16,2,3},{},_eD7,Ojj0)
if((siteL(2039,3806,2)%40)>=0x28)then end
_vARQ[MH6t6+((7+0x14)-0x14)]=COEW({16,1,16,2,3},{},Yvcz,udN)
_vARQ[MH6t6+(0x1df-0x1d9)]=COEW({16,1,16,2,3},{},YPsV,d1HIz)
_vARQ[MH6t6+(0x330-0x32b)]=COEW({16,1,16,2,3},{},jE4,wfn)
end
end
if(((siteL(2879,2210,2)%72)==0x19))then end
return IDCT
end
JSY[(_v6S[78])]=function()
local kkw=Eh4k((_v6S[79]))
if Fiili(2)~=1701279690 then error(0x774d) end
local _rkD6l=Eh4k((_v6S[80]))
local by1=Eh4k((_v6S[81]))
if(((siteL(1754,2199,6)%82)==0x7))then end
local ktXmZ=(0x20e8//0x27)
local _EUxF=(0x1895//0x1d)
local wzrZ=(0x780//0xa)
local Z3xb2=(0x50*0x2+0x21)
if Fiili(3)~=3787825443 then error(0x4dd6) end
local _M8QkE=((194+0x28a)-0x28a)
local weyMA=((195+0x55)-0x55)
if(((siteL(1129,2750,2)%23)==0x14))then end
local Tpm=(0x1cf-0x10b)
local _uvtpi=((219+0x2d)-0x2d)
local _XHUHY=(0x2cf-0x203)
if(((siteL(438,21,2)%23)==0x9))then end
local PPq9G=(0x461-0x384)
local _EgGAy=(0x3d5-0x2fb)
if Fiili(4)~=900220363 then error(0x47ae) end
local CjIf=(0x13*0x2+0xb6)
local OtHR1=(0x1ad0//0x21)
local wgdW=(0x2bb-0x1e3)
if Fiili(0)~=1251593730 then error(0x425c) end
local _bDae=(224.0*2/2)
if Fiili(1)~=813585974 then error(0x4ace) end
local S4TKH=(254.0*1.0)
if(((siteL(1940,690,3)%66)==0x23))then end
local _CLO=(224.0*2/2)
local pY4={
((1+0xb7)-0xb7),(0x2bd-0x2bb),(0x66-0x60),((7+0x2b2)-0x2b2),((15+0x115)-0x115),(0x90-0x80),((28+0x293)-0x293),(0x8*0x2+0xd),
(0x60//0x20),(0xc8-0xc3),(0x3*0x2+0x2),(0x3*0x2+0x8),((17+0x65)-0x65),((27+0x23f)-0x23f),(0xb4//0x6),(0x12*0x2+0x7),
((4+0x29d)-0x29d),(0xd5-0xcc),(0x21e-0x211),(0x26e-0x25c),(0x9c//0x6),(0xf*0x2+0x1),(0x396-0x36c),((44+0x261)-0x261),
(0xfd-0xf3),(0x3a-0x2e),(0x23f-0x22c),(0x1d4-0x1bb),(0x220//0x11),(0x334//0x14),(0x8f-0x62),(0x654//0x1e),
(0x4*0x2+0x3),(0x2e6-0x2d2),(0x79-0x61),((33+0x1ad)-0x1ad),(0xa*0x2+0x14),(0x35b-0x32d),(0x6d5-0x6a0),(0x24b-0x214),
(0xd2//0xa),(0x9*0x2+0x5),(0xa3-0x81),(0x1fb-0x1d4),(0x158-0x129),(0x410-0x3dc),(0x2bd-0x285),(0x894//0x24),
(0x1e9-0x1d3),(0x10d-0xea),((38+0x1c0)-0x1c0),((48+0xd4)-0xd4),(0x321-0x2ee),(0x266-0x22d),(0x2*0x2+0x38),(0x1e*0x2+0x2),
(0xa*0x2+0x10),(0x137-0x112),(0x126-0xf5),(0x25f-0x22d),((58+0x47)-0x47),(0x4c-0x11),(0x185-0x146),((64+0xa1)-0xa1)
}
if Fiili(2)~=1701279690 then error(0x38e1) end
function YCbCrToRGB(LK0)
local ZcxHv=LK0 .Pixels
if(((siteL(4064,2602,2)%72)==0x3a))then end
local dVPmJ=LK0 .SamplePrecision>(0x15a-0x15a)and bit32 .lshift((0x258-0x257),(LK0 .SamplePrecision-(0x193-0x192)))or(0x1ef-0x1ef)
local _vBKw=COEW({16,1,10,1,8,10,2,3},{(0x4a-0x48),(0xb8-0xb7)},dVPmJ)
if Fiili(3)~=3787825443 then error(0x9c5e) end
local function WmS5(_y1rr)
if(_y1rr>_vBKw)then return _vBKw end
if(((siteL(3147,2721,2)%68)==0x13))then end
if(_y1rr<(0x89-0x89))then return(0x43-0x43)end
return _y1rr
end
local c4hfE=((1+0xd2)-0xd2)
for stYxn=(0x244-0x243),LK0 .Y,((1+0x1c4)-0x1c4)do
for QmK3=(0x40-0x3f),LK0 .X,(0x7a-0x79)do
local p3hTf=ZcxHv[(0xa4-0xa3)][c4hfE]
if(((siteL(1747,3213,1)%56)==0x0))then end
local bwd=ZcxHv[(0x2e6-0x2e4)][c4hfE]-dVPmJ
local _JKdF=ZcxHv[(0x42-0x3f)][c4hfE]-dVPmJ
local MIZ=WmS5(p3hTf+(1.402*2/2)*_JKdF)
local Ake=WmS5(p3hTf-(0.34414*1.0)*bwd-(0.71414*1.0)*_JKdF)
if(((siteL(1460,386,5)%95)==0x3c))then end
local _aGp2=WmS5(p3hTf+(1.772+0x0)*bwd)
ZcxHv[(0x12b-0x12a)][c4hfE]=math.floor(MIZ+(0.5*1.0))
ZcxHv[((2+0x2f5)-0x2f5)][c4hfE]=math.floor(Ake+(0.5*2/2))
ZcxHv[(0x1ba-0x1b7)][c4hfE]=math.floor(_aGp2+(0.5+0x0))
if Fiili(4)~=900220363 then error(0x7d5d) end
c4hfE=COEW({16,1,10,1,19},{(0x26-0x25)},c4hfE)
end
end
end
function ReadQuantizationTables(_GQ2,oMqMZ)
local JY7=_GQ2:ReadBytes((0x3a//0x1d))-(0x1df-0x1dd)
while(JY7>(0x1d0-0x1d0))do
local t8M=_GQ2:ReadBits(((4+0x2b4)-0x2b4))==((0+0x2df)-0x2df)and((1+0x22a)-0x22a)or(0x46-0x44)
if Fiili(0)~=1251593730 then error(0xbffe) end
local _vtO=_GQ2:ReadBits((0xd4-0xd0))
if Fiili(1)~=813585974 then error(0x6e6f) end
local ZCgjM={}
JY7=COEW({16,1,10,1,3},{(0x63-0x62)},JY7)
if((siteL(1337,751,1)%21)>=0x15)then end
for _QrZ=((1+0x1a7)-0x1a7),(0x211-0x1d1),(0x11a-0x119)do
ZCgjM[_QrZ]=_GQ2:ReadBytes(t8M)
end
JY7=COEW({16,1,16,2,10,1,8,3},{(0x200//0x8)},JY7,t8M)
oMqMZ.QuantizationTables[_vtO+(0x23-0x22)]=ZCgjM
end
end
function ReadHuffmanTable(bGxa,Bg7d)
if(((siteL(1357,3796,5)%70)==0x2a))then end
local cHsJU=bGxa:ReadBytes((0x236-0x234))-(0xb9-0xb7)
while(cHsJU>((0+0x72)-0x72))do
local _Thv=bGxa:ReadBits((0x94-0x90))
if(((siteL(1098,2590,1)%13)==0x7))then end
local _jwCo=bGxa:ReadBits((0xa0-0x9c))
if Fiili(2)~=1701279690 then error(0x9039) end
local WAChN={}
if(((siteL(1362,3692,5)%81)==0xd))then end
local _XoD0=_rkD6l.New()
if((siteL(1841,1855,6)%32)>=0x20)then end
local FHVe=((0+0x27)-0x27)
for g2G=(0x135-0x134),(0x199-0x189),(0x157-0x156)do
WAChN[g2G]=bGxa:ReadBytes((0x1d-0x1c))
end
if((siteL(1183,2638,5)%89)>=0x59)then end
cHsJU=COEW({16,1,10,1,3},{(0x209-0x1f8)},cHsJU)
if Fiili(3)~=3787825443 then error(0x7276) end
for qVssQ=(0x5-0x4),(0x260//0x26),(0xa-0x9)do
for kLe=((1+0x18a)-0x18a),WAChN[qVssQ],(0x1b1-0x1b0)do
local LlEFh=bGxa:ReadBytes((0x15a-0x159))
_XoD0:AddCode(FHVe,qVssQ,LlEFh)
FHVe=COEW({16,1,10,1,19},{(0x184-0x183)},FHVe)
end
cHsJU=cHsJU-WAChN[qVssQ]
FHVe=bit32 .lshift(FHVe,(0x2fb-0x2fa))
end
if(_Thv==(0x19-0x18))then
Bg7d.ACHuffmanCodes[_jwCo+(0xb-0xa)]=_XoD0
else
if Fiili(4)~=900220363 then error(0x2d7b) end
Bg7d.DCHuffmanCodes[_jwCo+(0xb7-0xb6)]=_XoD0
end
end
end
function ReadJFIFHeader(_hGcf)
local _FHx=_hGcf:ReadBytes(((2+0x80)-0x80))
if Fiili(0)~=1251593730 then error(0x390d) end
local mJVjj=_hGcf:ReadBytes(((5+0x303)-0x303))
if(mJVjj~=(0x4a4649490b-0x30b))then
_hGcf:ReadBytes(_FHx-((7+0x318)-0x318))
return
end
local TeK=_hGcf:ReadBytes((0x194-0x192))
local _gAlv=_hGcf:ReadBytes((0x1e5-0x1e4))
if(((siteL(1576,865,3)%83)==0x1a))then end
local bzw=_hGcf:ReadBytes((0x32//0x19))
local VY1Ws=_hGcf:ReadBytes((0x246-0x244))
if Fiili(1)~=813585974 then error(0x5408) end
local RvAj=_hGcf:ReadBytes((0xdf-0xde))
local HAO=_hGcf:ReadBytes((0x1f-0x1e))
if Fiili(2)~=1701279690 then error(0x91ab) end
_hGcf:ReadBytes(RvAj*HAO)
end
if(((siteL(4048,2597,6)%23)==0x9))then end
function ReadFrame(_CfO,elWe)
if Fiili(3)~=3787825443 then error(0x80e8) end
local oWHX=_CfO:ReadBytes(((2+0xc1)-0xc1))
local zVE=_CfO:ReadBytes(((1+0x284)-0x284))
if(((siteL(3710,3234,5)%73)==0x4))then end
elWe.SamplePrecision=zVE
elWe.Y=_CfO:ReadBytes((0x4d-0x4b))
if(((siteL(427,1953,2)%67)==0x25))then end
elWe.X=_CfO:ReadBytes((0x253-0x251))
elWe.HMax=(0x170-0x16f)
elWe.VMax=(0x1ac-0x1ab)
if((siteL(3684,2052,6)%49)>=0x31)then end
local _WH8=_CfO:ReadBytes((0x2e0-0x2df))
for _j3Jg=(0x26d-0x26c),_WH8,(0x1b-0x1a)do
local _ouJm=_CfO:ReadBytes((0x140-0x13f))
local Ydda={
HorizontalSamplingFactor=_CfO:ReadBits((0x2fc-0x2f8)),
VerticalSamplingFactor=_CfO:ReadBits((0x370-0x36c)),
QuantizationTableDestination=_CfO:ReadBytes((0x2eb-0x2ea))
}
if(((siteL(1408,3369,4)%69)==0x44))then end
if(Ydda.HorizontalSamplingFactor>elWe.HMax)then
elWe.HMax=Ydda.HorizontalSamplingFactor
end
if(Ydda.VerticalSamplingFactor>elWe.VMax)then
elWe.VMax=Ydda.VerticalSamplingFactor
end
if(((siteL(2197,755,6)%16)==0x7))then end
elWe.ComponantsInfo[_ouJm]=Ydda
elWe.Pixels[_j3Jg]={}
end
for wdD,_ZBfs in pairs(elWe.ComponantsInfo)do
local Jia=math.ceil(math.ceil(elWe.X/(0x3*0x2+0x2))*(_ZBfs.HorizontalSamplingFactor/elWe.HMax))
if((siteL(231,1096,4)%46)>=0x2e)then end
local _JG6J=math.ceil(math.ceil(elWe.Y/(0x23-0x1b))*(_ZBfs.VerticalSamplingFactor/elWe.VMax))
if((siteL(3410,1679,1)%55)>=0x37)then end
elWe.Blocks[wdD]={}
if Fiili(4)~=900220363 then error(0x62d7) end
elWe.Blocks[wdD].X=Jia
if Fiili(0)~=1251593730 then error(0x9360) end
elWe.Blocks[wdD].Y=_JG6J
local zQxoM=COEW({16,1,16,2,8},{},Jia,_JG6J)
for QoX=(0x146-0x145),zQxoM,(0x1ae-0x1ad)do
local p2E={}
if Fiili(1)~=813585974 then error(0x2120) end
for gT2=(0x2ff-0x2fe),(0x13*0x2+0x1a),(0x26a-0x269)do
p2E[gT2]=(0x48-0x48)
end
if(((siteL(3621,295,1)%58)==0x8))then end
elWe.Blocks[wdD][QoX]=p2E
end
end
print((_v6S[82]),elWe.X,elWe.Y,_WH8)
end
if Fiili(2)~=1701279690 then error(0xdc6b) end
function IndexHuffmanTree(_wYIC,Z5W)
local dxcxV=_wYIC.Root
if(((siteL(1651,731,6)%22)==0x5))then end
while(dxcxV.Value==nil)do
dxcxV=dxcxV[Z5W:ReadBit()]
end
return dxcxV.Value
end
function Extend(tzV,_Jd8)
if(((siteL(1521,22,4)%26)==0xb))then end
if(_Jd8==(0x0-0x0))then return(0xe-0xe)end
if(((siteL(112,2477,6)%44)==0x7))then end
return tzV<bit32 .lshift((0x1d-0x1c),(_Jd8-(0x2-0x1)))and tzV-bit32 .lshift((0x1ae-0x1ad),_Jd8)+(0x1d2-0x1d1)or tzV
end
if Fiili(3)~=3787825443 then error(0xa4bb) end
function ScanDimensions(LOp3,_rKD0,e2ap)
local nB3=((1+0x13d)-0x13d)
local SXhq=(0x10f-0x10e)
if Fiili(4)~=900220363 then error(0x601e) end
for wj1=(0x2c6-0x2c5),LOp3,((1+0x22d)-0x22d)do
local qVrVp=_rKD0[(0x207-0x206)]
if Fiili(0)~=1251593730 then error(0xc18c) end
local _C4fV=e2ap.ComponantsInfo[qVrVp.ScanComponantIndex]
if(_C4fV.HorizontalSamplingFactor>nB3)then
nB3=_C4fV.HorizontalSamplingFactor
end
if Fiili(1)~=813585974 then error(0x9a02) end
if(_C4fV.VerticalSamplingFactor>SXhq)then
SXhq=_C4fV.VerticalSamplingFactor
end
end
local avg=math.ceil(e2ap.X/((0x21c-0x214)*nB3))
if((siteL(3544,2329,6)%77)>=0x4d)then end
local MwQSF=math.ceil(e2ap.Y/((0xa0//0x14)*SXhq))
local VYe9
if Fiili(2)~=1701279690 then error(0xb34d) end
if(LOp3>(0x142-0x141))then
VYe9=COEW({16,1,16,2,8},{},avg,MwQSF)
else
local _Xrd8r=e2ap.ComponantsInfo[_rKD0[(0x2fb-0x2fa)].ScanComponantIndex]
if Fiili(3)~=3787825443 then error(0x1314) end
VYe9=math.max(_Xrd8r.HorizontalSamplingFactor,math.ceil(math.ceil(e2ap.X*_Xrd8r.HorizontalSamplingFactor/e2ap.HMax)/(0x102-0xfa)))*
math.max(_Xrd8r.VerticalSamplingFactor,math.ceil(math.ceil(e2ap.Y*_Xrd8r.VerticalSamplingFactor/e2ap.VMax)/((8+0x18c)-0x18c)))
end
return avg,VYe9
end
if Fiili(4)~=900220363 then error(0x4d21) end
function ReadSpectralScan(_G6d,_XYwMT,z5G,vLOBI,fjs,_GSB,l2Q,_NCoo)
if Fiili(0)~=1251593730 then error(0x18c2) end
local _iRa,_lV2gB=ScanDimensions(_GSB,l2Q,_NCoo)
if((siteL(1596,1970,6)%39)>=0x27)then end
local _bWO=_NCoo.RestartInterval
if(((siteL(773,3360,5)%80)==0x4c))then end
local _zPhhF={}
local rbMU=(0x0-0x0)
for DR0fj=(0x14-0x13),_GSB,(0x1f-0x1e)do
_zPhhF[DR0fj]=(0x0-0x0)
end
if Fiili(1)~=813585974 then error(0xb9bf) end
for OH5y=(0x157-0x156),_lV2gB,(0x1c4-0x1c3)do
for _LLq=(0x2b4-0x2b3),_GSB,(0x29-0x28)do
local _fwaFI=l2Q[_LLq]
local _dnzxK=_NCoo.ComponantsInfo[_fwaFI.ScanComponantIndex]
local _yUvr=_NCoo.ACHuffmanCodes[_fwaFI.ACTableIndex+(0x237-0x236)]
local H7OF=_NCoo.DCHuffmanCodes[_fwaFI.DCTableIndex+((1+0x8c)-0x8c)]
local _mLmt=COEW({16,1,10,1,14},{((1+0x174)-0x174)},_GSB)and _dnzxK.HorizontalSamplingFactor*_dnzxK.VerticalSamplingFactor or(0x26-0x25)
for _vImBI=(0x290-0x28f),_mLmt,((1+0x1a6)-0x1a6)do
if(rbMU>(0x0-0x0)and rbMU-(_mLmt-_vImBI+(0x254-0x253))>=(0x153-0x153))then
rbMU=COEW({16,1,16,2,16,3,3,10,1,19,3},{(0x9a-0x99)},rbMU,_mLmt,_vImBI)
if(((siteL(781,3821,4)%56)==0x2a))then end
break
else
if Fiili(2)~=1701279690 then error(0xe149) end
_vImBI=COEW({16,1,16,2,19},{},_vImBI,rbMU)
if Fiili(3)~=3787825443 then error(0xfac0) end
rbMU=(0xb1-0xb1)
end
if Fiili(4)~=900220363 then error(0xa0ed) end
local idvu
if((siteL(4026,1205,4)%70)>=0x46)then end
local XR7=COEW({16,1,10,1,19},{(0x283-0x282)},_XYwMT)
local _VTUCb=_NCoo.Blocks[_fwaFI.ScanComponantIndex].X
if((siteL(1503,1214,1)%21)>=0x15)then end
local QPu2=_NCoo.Blocks[_fwaFI.ScanComponantIndex].Y
if(_GSB>(0x207-0x206))then
local zps=COEW({16,1,10,1,3,16,2,9},{(0x141-0x140)},OH5y,_iRa)
local Wrls=COEW({16,1,10,1,3,16,2,16,3,8,3},{(0x18c-0x18b)},OH5y,zps,_iRa)
if Fiili(0)~=1251593730 then error(0x450d) end
local CYNde=zps*_dnzxK.VerticalSamplingFactor+(_vImBI-(0x2de-0x2dd))//_dnzxK.HorizontalSamplingFactor
local _rq1X=Wrls*_dnzxK.HorizontalSamplingFactor+((_vImBI-((1+0x64)-0x64))%_dnzxK.HorizontalSamplingFactor)+(0x20b-0x20a)
if Fiili(1)~=813585974 then error(0x8805) end
if(_rq1X<=_VTUCb and CYNde<=QPu2)then
idvu=_NCoo.Blocks[_fwaFI.ScanComponantIndex][CYNde*_VTUCb+_rq1X]
end
else
if((siteL(3656,1234,6)%36)>=0x24)then end
local _mj5kH=COEW({16,1,10,1,3,16,2,9},{(0x10-0xf)},OH5y,_VTUCb)
if Fiili(2)~=1701279690 then error(0x1c69) end
local AUp=COEW({16,1,10,1,3,16,2,16,3,8,3},{(0x121-0x120)},OH5y,_mj5kH,_VTUCb)
if Fiili(3)~=3787825443 then error(0x6895) end
if(AUp<=_VTUCb and _mj5kH<=QPu2)then
idvu=_NCoo.Blocks[_fwaFI.ScanComponantIndex][OH5y]
end
end
if(idvu==nil)then
idvu={}
if(((siteL(2433,2882,1)%24)==0x15))then end
for hRyn=(0x334-0x333),((64+0x2e6)-0x2e6),(0x27f-0x27e)do
idvu[hRyn]=(0x1b0-0x1b0)
end
end
if(((siteL(3429,1094,4)%45)==0x29))then end
if(_XYwMT==(0x31e-0x31e))then
local _bHwdv=IndexHuffmanTree(H7OF,_G6d)
local _JX2jg=Extend(_G6d:ReadBits(_bHwdv),_bHwdv)+_zPhhF[_LLq]
_zPhhF[_LLq]=_JX2jg
idvu[XR7]=idvu[XR7]+_JX2jg*bit32 .lshift((0x24e-0x24d),vLOBI)
XR7=COEW({16,1,10,1,19},{(0x184-0x183)},XR7)
end
while(XR7<=z5G+(0x7d-0x7c))do
local _Y5gH=IndexHuffmanTree(_yUvr,_G6d)
if((siteL(4010,3018,3)%64)>=0x40)then end
local BYVvg=bit32 .band(_Y5gH,(0xd2//0xe))
if(((siteL(1820,4066,3)%96)==0x8))then end
local ojUdm=bit32 .rshift(_Y5gH,(0x27f-0x27b))
if Fiili(4)~=900220363 then error(0x35db) end
if(BYVvg==(0xe8-0xe8))then
if(ojUdm==(0x4*0x2+0x7))then
XR7=COEW({16,1,10,1,19},{((16+0x1f6)-0x1f6)},XR7)
else
rbMU=bit32 .lshift((0x30a-0x309),ojUdm)+_G6d:ReadBits(ojUdm)-(0x8a-0x89)
if((siteL(1388,2418,3)%27)>=0x1b)then end
break
end
else
if Fiili(0)~=1251593730 then error(0x96ed) end
XR7=COEW({16,1,16,2,19},{},XR7,ojUdm)
idvu[XR7]=idvu[XR7]+Extend(_G6d:ReadBits(BYVvg),BYVvg)*bit32 .lshift(((1+0x1ca)-0x1ca),vLOBI)
if Fiili(1)~=813585974 then error(0xfb88) end
XR7=COEW({16,1,10,1,19},{(0x2b6-0x2b5)},XR7)
end
end
end
end
if Fiili(2)~=1701279690 then error(0x45b6) end
if(_bWO~=(0x0-0x0)and OH5y%_bWO==(0x305-0x305)and OH5y~=_lV2gB)then
_G6d:Align()
if Fiili(3)~=3787825443 then error(0x2195) end
local JwD=COEW({10,1,16,1,19,16,2,16,3,3,16,3,9,10,2,13,19},{(0xaf500-0x9f600),(0x60//0xc)},OtHR1,OH5y,_bWO)
local tGieB=_G6d:ReadBytes((0x38-0x36))
if(tGieB~=JwD)then
print((_v6S[83]),tGieB,(_v6S[84]),JwD)
return
end
if(((siteL(2930,2385,1)%53)==0x15))then end
rbMU=(0x10-0x10)
if(((siteL(2034,2632,1)%79)==0x48))then end
for _OoQHp=(0x74-0x73),_GSB,(0x201-0x200)do
_zPhhF[_OoQHp]=(0x92-0x92)
end
end
end
end
if(((siteL(327,341,1)%15)==0x8))then end
function ReadRefinementScan(RjA,hzf,_nVvG,_LHg13,Us3,_d6yYF,ZReea,_QrYgN)
local oTKJS=(0x277-0x277)
local d5C=_QrYgN.RestartInterval
if Fiili(4)~=900220363 then error(0xcd43) end
local _UMTbE=bit32 .lshift((0xf-0xe),_LHg13)
local _ewYS=COEW({10,1,12,16,1,8},{(0x6a-0x69)},_UMTbE)
local _dghkY,ZHy62=ScanDimensions(_d6yYF,ZReea,_QrYgN)
if((siteL(3529,2857,6)%46)>=0x2e)then end
for itTq1=(0x58-0x57),ZHy62,(0x193-0x192)do
for _Zoal=(0xe-0xd),_d6yYF,(0xd6-0xd5)do
local _XnV8C=ZReea[_Zoal]
local bzM=_QrYgN.ComponantsInfo[_XnV8C.ScanComponantIndex]
if(((siteL(2945,3964,4)%78)==0x20))then end
local _Hos=_QrYgN.ACHuffmanCodes[_XnV8C.ACTableIndex+(0x116-0x115)]
local _H9k=COEW({16,1,10,1,14},{(0x35b-0x35a)},_d6yYF)and bzM.HorizontalSamplingFactor*bzM.VerticalSamplingFactor or(0x1f0-0x1ef)
for c1l=(0x356-0x355),_H9k,((1+0x234)-0x234)do
local Byao
local _W6hs=COEW({16,1,10,1,19},{(0x27c-0x27b)},hzf)
if(((siteL(1532,1891,4)%25)==0x8))then end
local _a2H=_QrYgN.Blocks[_XnV8C.ScanComponantIndex].X
if Fiili(0)~=1251593730 then error(0xed0c) end
local ERT2=_QrYgN.Blocks[_XnV8C.ScanComponantIndex].Y
if Fiili(1)~=813585974 then error(0x5cf3) end
if(_d6yYF>(0x29c-0x29b))then
local r94dW=COEW({16,1,10,1,3,16,2,9},{(0x84-0x83)},itTq1,_dghkY)
local OX2Z=COEW({16,1,10,1,3,16,2,16,3,8,3},{(0x359-0x358)},itTq1,r94dW,_dghkY)
local _atCS=r94dW*bzM.VerticalSamplingFactor+(c1l-(0x4e-0x4d))//bzM.HorizontalSamplingFactor
if Fiili(2)~=1701279690 then error(0x6625) end
local _Ior=OX2Z*bzM.HorizontalSamplingFactor+((c1l-(0x16d-0x16c))%bzM.HorizontalSamplingFactor)+(0x150-0x14f)
if(_Ior<=_a2H and _atCS<=ERT2)then
Byao=_QrYgN.Blocks[_XnV8C.ScanComponantIndex][_atCS*_a2H+_Ior]
end
else
local _igx4=COEW({16,1,10,1,3,16,2,9},{(0x208-0x207)},itTq1,_a2H)
local GbgQ3=COEW({16,1,10,1,3,16,2,16,3,8,3},{(0xd8-0xd7)},itTq1,_igx4,_a2H)
if(GbgQ3<=_a2H and _igx4<=ERT2)then
Byao=_QrYgN.Blocks[_XnV8C.ScanComponantIndex][itTq1]
end
end
if Fiili(3)~=3787825443 then error(0x4274) end
if(Byao==nil)then
Byao={}
for FQnGv=(0x101-0x100),(0x100-0xc0),((1+0x4)-0x4)do
Byao[FQnGv]=(0x33-0x33)
end
end
if(hzf==(0x26b-0x26b)and oTKJS==(0x0-0x0))then
local O20=RjA:ReadBit()
if(Byao[_W6hs]==(0xbf-0xbf))then
Byao[_W6hs]=(O20==(0x259-0x259)and _ewYS or _UMTbE)
else
if Fiili(4)~=900220363 then error(0xc2dd) end
Byao[_W6hs]=Byao[_W6hs]+(Byao[_W6hs]<((0+0xbe)-0xbe)and _ewYS or _UMTbE)
end
_W6hs=COEW({16,1,10,1,19},{(0x329-0x328)},_W6hs)
if Fiili(0)~=1251593730 then error(0x39eb) end
if(_nVvG~=(0x319-0x319))then error((_v6S[85]))end
end
if(((siteL(241,1726,6)%94)==0x5a))then end
while(_W6hs<=_nVvG+(0xdd-0xdc)and oTKJS==(0x0-0x0))do
local _CRZMj=IndexHuffmanTree(_Hos,RjA)
local sRFfS=bit32 .band(_CRZMj,(0x6*0x2+0x3))
local _wDtx=bit32 .rshift(_CRZMj,(0x7c//0x1f))
if(sRFfS==((0+0x315)-0x315))then
if(_wDtx==(0x2a-0x1b))then
local q6OU=(0x1b5-0x1a5)
if Fiili(1)~=813585974 then error(0xb36c) end
while(q6OU>(0x1d6-0x1d6)and _W6hs<=_nVvG+(0x1bb-0x1ba))do
if(Byao[_W6hs]~=(0x3f-0x3f))then
Byao[_W6hs]=Byao[_W6hs]+RjA:ReadBit()*(Byao[_W6hs]<(0x375-0x375)and _ewYS or _UMTbE)
else
if Fiili(2)~=1701279690 then error(0x7585) end
q6OU=COEW({16,1,10,1,3},{(0x345-0x344)},q6OU)
end
if Fiili(3)~=3787825443 then error(0xd224) end
_W6hs=COEW({16,1,10,1,19},{(0x28-0x27)},_W6hs)
end
else
if Fiili(4)~=900220363 then error(0x54ae) end
oTKJS=bit32 .lshift((0x27c-0x27b),_wDtx)+RjA:ReadBits(_wDtx)
break
end
else
if(((siteL(1226,3528,1)%54)==0x2e))then end
local ijW5=_wDtx
if((siteL(1974,3511,3)%72)>=0x48)then end
local t9p=RjA:ReadBits(sRFfS)==(0x3e-0x3d)and(0x1f-0x1e)or-(0x258-0x257)
while((ijW5>(0x0-0x0)or Byao[_W6hs]~=(0x25f-0x25f))and _W6hs<=_nVvG+(0x1e-0x1d))do
if(Byao[_W6hs]~=((0+0x35f)-0x35f))then
Byao[_W6hs]=Byao[_W6hs]+RjA:ReadBit()*(Byao[_W6hs]<(0x0-0x0)and _ewYS or _UMTbE)
else
if(((siteL(3073,1696,1)%27)==0x18))then end
ijW5=COEW({16,1,10,1,3},{(0x25e-0x25d)},ijW5)
end
_W6hs=COEW({16,1,10,1,19},{(0x21-0x20)},_W6hs)
end
if(((siteL(2316,3519,2)%25)==0x16))then end
if(_W6hs>_nVvG+(0x363-0x362))then break end
if(((siteL(929,3829,1)%56)==0x33))then end
Byao[_W6hs]=Byao[_W6hs]+t9p*bit32 .lshift((0x8c-0x8b),_LHg13)
if((siteL(3295,1794,3)%38)>=0x26)then end
_W6hs=COEW({16,1,10,1,19},{(0x1c9-0x1c8)},_W6hs)
end
end
if(((siteL(93,3717,1)%25)==0x11))then end
if(oTKJS>(0x0-0x0))then
while(_W6hs<=_nVvG+(0x1a9-0x1a8))do
if(Byao[_W6hs]~=((0+0xe5)-0xe5))then
Byao[_W6hs]=Byao[_W6hs]+bit32 .lshift(RjA:ReadBit(),_LHg13)*(Byao[_W6hs]<(0x1e2-0x1e2)and-(0x24-0x23)or((1+0x32a)-0x32a))
end
if Fiili(0)~=1251593730 then error(0x175e) end
_W6hs=COEW({16,1,10,1,19},{(0xad-0xac)},_W6hs)
end
if(((siteL(2349,691,1)%94)==0x17))then end
oTKJS=COEW({16,1,10,1,3},{(0xac-0xab)},oTKJS)
end
end
end
if(_QrYgN.RestartInterval~=(0x2d6-0x2d6)and itTq1%_QrYgN.RestartInterval==(0xa3-0xa3)and itTq1~=ZHy62)then
RjA:Align()
local pk0oe=COEW({10,1,16,1,19,16,2,16,3,3,16,3,9,10,2,13,19},{(0x20df00//0x21),(0x4*0x2+0x0)},OtHR1,itTq1,d5C)
if((siteL(734,2404,5)%31)>=0x1f)then end
local FzT=RjA:ReadBytes(((2+0xca)-0xca))
if(FzT~=pk0oe)then
print((_v6S[86]),FzT,(_v6S[87]),pk0oe)
if((siteL(1114,1129,4)%75)>=0x4b)then end
return
end
if(((siteL(1956,2834,5)%30)==0x13))then end
oTKJS=(0x1a-0x1a)
end
end
end
function ReadScan(_AUoC,Y87)
local _j050g=_AUoC:ReadBytes((0x2d6-0x2d4))
if((siteL(2539,3720,4)%82)>=0x52)then end
local Ji9UT=_AUoC:ReadBytes(((1+0x354)-0x354))
if((siteL(1172,499,1)%87)>=0x57)then end
local es154={}
if(((siteL(3821,382,6)%72)==0x26))then end
for weQDi=(0x159-0x158),Ji9UT,(0x11-0x10)do
local pxFxa={
ScanComponantIndex=_AUoC:ReadBytes(((1+0x1c8)-0x1c8)),
DCTableIndex=_AUoC:ReadBits((0x18a-0x186)),
ACTableIndex=_AUoC:ReadBits(((4+0x375)-0x375))
}
es154[weQDi]=pxFxa
end
local vv7O=_AUoC:ReadBytes((0x1a3-0x1a2))
if(((siteL(845,1413,4)%91)==0x34))then end
local UYgp9=_AUoC:ReadBytes((0xf1-0xf0))
if((siteL(654,3327,2)%52)>=0x34)then end
local _rlope=_AUoC:ReadBits((0x1f7-0x1f3))
local _w7EMD=_AUoC:ReadBits(((4+0x3)-0x3))
if(((siteL(561,1457,4)%21)==0x12))then end
if(_rlope==(0x2c0-0x2c0))then
ReadSpectralScan(_AUoC,vv7O,UYgp9,_w7EMD,_rlope,Ji9UT,es154,Y87)
else
if(((siteL(3862,1014,5)%68)==0x2a))then end
ReadRefinementScan(_AUoC,vv7O,UYgp9,_w7EMD,_rlope,Ji9UT,es154,Y87)
end
if(((siteL(2308,3588,2)%51)==0x15))then end
task.wait()
end
if Fiili(1)~=813585974 then error(0x3f83) end
function ReadRestartInterval(_YIy,Mh2)
local Q55=_YIy:ReadBytes((0x130-0x12e))
Mh2 .RestartInterval=_YIy:ReadBytes((0x36-0x34))
end
function ReadDNL(_Hlb)
local fGT3p=_Hlb:ReadBytes((0xc-0xa))
if(((siteL(3422,3823,4)%95)==0x4f))then end
local _Jh2y=_Hlb:ReadBytes((0x238-0x236))
end
function InterpretMarker(_ZjIwr,af4Cj)
if Fiili(2)~=1701279690 then error(0x3f17) end
local _wivj=_ZjIwr:ReadBytes(((1+0x59)-0x59))
if Fiili(3)~=3787825443 then error(0xd91e) end
if(_wivj==_uvtpi)then
ReadQuantizationTables(_ZjIwr,af4Cj)
elseif(_wivj==Tpm)then
ReadHuffmanTable(_ZjIwr,af4Cj)
elseif(_wivj==_CLO)then
ReadJFIFHeader(_ZjIwr)
elseif(_wivj==wzrZ or _wivj==Z3xb2 or _wivj==_M8QkE)then
ReadFrame(_ZjIwr,af4Cj)
elseif(_wivj==_EgGAy)then
ReadScan(_ZjIwr,af4Cj)
if(((siteL(1612,3782,4)%96)==0x2f))then end
_ZjIwr:Align()
elseif(_wivj==PPq9G)then
ReadRestartInterval(_ZjIwr,af4Cj)
elseif(_wivj==_EUxF)then
return COEW({10,1,12},{(0x19f-0x19e)})
elseif(_wivj==_XHUHY)then
error((_v6S[88]))
elseif(_wivj==CjIf)then
ReadDNL(_ZjIwr)
error((_v6S[89]))
elseif(_wivj~=(0x1ae-0x1ae))then
local yFh7=_ZjIwr:ReadBytes((0xab-0xa9))-(0xac-0xaa)
if(_M8QkE<_wivj and _wivj<=(0x2c5-0x1f6))then
error((_v6S[90]),_wivj)
end
_ZjIwr:ReadBytes(yFh7)
end
end
if Fiili(4)~=900220363 then error(0x7408) end
function TransformBlocks(_I7q)
if Fiili(0)~=1251593730 then error(0xca55) end
local cBw=_I7q.Blocks
if(((siteL(2863,1269,1)%75)==0x0))then end
local _U809J=_I7q.Pixels
if(((siteL(2235,3137,2)%55)==0x2e))then end
local Efg=_I7q.X
if(((siteL(2820,3145,3)%62)==0x3))then end
local B19=_I7q.Y
for _JTj,oDV in pairs(_I7q.ComponantsInfo)do
local ZY7H=_I7q.QuantizationTables[oDV.QuantizationTableDestination+(0x16c-0x16b)]
if(((siteL(3697,3655,4)%32)==0x1f))then end
local Wme0L=_I7q.HMax//oDV.HorizontalSamplingFactor
if Fiili(1)~=813585974 then error(0xefa6) end
local clkYA=_I7q.VMax//oDV.VerticalSamplingFactor
local ItW=COEW({16,1,10,1,8},{(0x108-0x100)},Wme0L)
if(((siteL(3327,4019,1)%42)==0x28))then end
local QEkf=COEW({16,1,10,1,8},{(0x70//0xe)},clkYA)
if Fiili(2)~=1701279690 then error(0x9bea) end
for sTbCX=(0x17e-0x17d),cBw[_JTj].Y,(0x25-0x24)do
for H6H=(0x68-0x67),cBw[_JTj].X,(0x21d-0x21c)do
local ftukn=(sTbCX-((1+0x25f)-0x25f))*cBw[_JTj].X+H6H
local _uaMg=cBw[_JTj][ftukn]
if Fiili(3)~=3787825443 then error(0xc89b) end
local QyBSS={}
for xwo=(0x1dc-0x1db),((64+0x227)-0x227),(0x2f0-0x2ef)do
QyBSS[xwo]=_uaMg[pY4[xwo]]*ZY7H[pY4[xwo]]
end
by1(QyBSS)
local ioo=_I7q.SamplePrecision>(0x178-0x178)and bit32 .lshift((0x272-0x271),(_I7q.SamplePrecision-(0x201-0x200)))or(0x11-0x11)
for tLued=(0x4-0x3),(0x680-0x640),(0x4b-0x4a)do
QyBSS[tLued]=QyBSS[tLued]+ioo
end
if(((siteL(2924,3068,2)%59)==0x39))then end
local _TwZ=math.min(QEkf,(B19-((sTbCX-(0x22f-0x22e))*QEkf)))
local zFUGL=math.min(ItW,(Efg-((H6H-(0x36f-0x36e))*ItW)))
if(((siteL(1800,1118,1)%24)==0x16))then end
local ns91=COEW({16,1,10,1,3,16,2,8,16,3,8},{(0x1e2-0x1e1)},sTbCX,QEkf,Efg)
if Fiili(4)~=900220363 then error(0x2bbf) end
local _Z0Ai=COEW({16,1,10,1,3,16,2,8},{(0xa-0x9)},H6H,ItW)
if Fiili(0)~=1251593730 then error(0x6402) end
for wlu=((1+0x201)-0x201),_TwZ,(0x282-0x281)do
local _L3K=COEW({16,1,10,1,3,16,2,9},{((1+0x69)-0x69)},wlu,clkYA)
for _OJTl=((1+0x1fb)-0x1fb),zFUGL,(0x207-0x206)do
local KVt5=COEW({16,1,10,1,3,16,2,9},{(0x20f-0x20e)},_OJTl,Wme0L)
_U809J[_JTj][ns91+_Z0Ai+(0x12-0x11)]=QyBSS[_L3K*(0x4*0x2+0x0)+KVt5+(0x5-0x4)]
if((siteL(2975,1820,1)%23)>=0x17)then end
_Z0Ai=COEW({16,1,10,1,19},{(0x35f-0x35e)},_Z0Ai)
end
if((siteL(259,692,4)%47)>=0x2f)then end
_Z0Ai=COEW({16,1,16,2,3},{},_Z0Ai,zFUGL)
if(((siteL(3503,2478,2)%20)==0xa))then end
ns91=COEW({16,1,16,2,19},{},ns91,Efg)
end
end
end
end
end
function DecodeJpeg(Kfcgu)
local _vRX=kkw.New(Kfcgu)
if(((siteL(773,2845,6)%63)==0x24))then end
if(_vRX:ReadBytes((0x283-0x281))~=(0x1a8f*0x2+0xc9e2)+ktXmZ)then print((_v6S[91]))return end
local _RWh={
X=((0+0x1db)-0x1db),
Y=(0x352-0x352),
Pixels={},
QuantizationTables={{},{},{},{}},
DCHuffmanCodes={{},{},{},{}},
ACHuffmanCodes={{},{},{},{}},
ComponantsInfo={},
HMax=(0x32a-0x32a),
VMax=(0xb0-0xb0),
SamplePrecision=(0x6c-0x6c),
RestartInterval=((0+0x336)-0x336),
Blocks={}
}
while(not _vRX:IsEmpty())do
local otbE=_vRX:ReadBytes(((1+0x355)-0x355))
if(otbE==(0x25da//0x26))then
local xXH=InterpretMarker(_vRX,_RWh)
if Fiili(1)~=813585974 then error(0xce12) end
if(xXH==-(0x15c-0x15b))then
break
end
end
end
if(((siteL(2662,55,5)%31)==0x8))then end
TransformBlocks(_RWh)
YCbCrToRGB(_RWh)
if Fiili(2)~=1701279690 then error(0x31e2) end
_RWh.Blocks=nil
return _RWh
end
if Fiili(3)~=3787825443 then error(0x4659) end
return{decode=DecodeJpeg}
end
if(((siteL(3961,988,4)%69)==0x36))then end
JSY[(_v6S[92])]=function()
local BtJRq=Eh4k((_v6S[93]))
local KFz=Eh4k((_v6S[94]))
local _rWO={}
_rWO.__index=_rWO
local function _LHBkZ(_y292)
if Fiili(4)~=900220363 then error(0x520a) end
local WlJd={
Width=_y292 .Width,
Height=_y292 .Height,
_type=(_v6S[95]),
_pngImage=_y292
}
if Fiili(0)~=1251593730 then error(0x7442) end
function WlJd:GetPixel(_Y8m,H2xN)
if Fiili(1)~=813585974 then error(0xa03a) end
local NH4,siKI=self._pngImage:GetPixel(_Y8m,H2xN)
if((siteL(2419,4063,4)%38)>=0x26)then end
return NH4,(siKI or(0x227-0x128))/(0x198-0x99)
end
if Fiili(2)~=1701279690 then error(0xad69) end
return setmetatable(WlJd,_rWO)
end
if Fiili(3)~=3787825443 then error(0x97a4) end
local function cl1D(_B43p)
local O2n9T={
Width=_B43p.X,
Height=_B43p.Y,
_type=(_v6S[96]),
_jpegImage=_B43p
}
function O2n9T:GetPixel(N0a,v3x)
if(((siteL(3700,1924,4)%64)==0x5))then end
local BvKfi=(v3x-(0x12e-0x12d))*self.Width+N0a
local IhFF=self._jpegImage.Pixels[(0x142-0x141)][BvKfi]or(0x2f-0x2f)
local _yFt=self._jpegImage.Pixels[(0x259-0x257)][BvKfi]or(0x289-0x289)
local pTH=self._jpegImage.Pixels[(0x3f//0x15)][BvKfi]or((0+0x29)-0x29)
local dIV7Y=Color3 .fromRGB(IhFF,_yFt,pTH)
if((siteL(56,4024,5)%64)>=0x40)then end
local _ZNkb=(0x268-0x267)
if(((siteL(1764,1017,2)%18)==0x11))then end
return dIV7Y,_ZNkb
end
if(((siteL(3772,3697,6)%51)==0x1a))then end
return setmetatable(O2n9T,_rWO)
end
function _rWO.load(_lV5,ztA)
if(((siteL(3397,3065,6)%21)==0x12))then end
local _hfnh=string.sub(_lV5,(0x357-0x356),(0x171-0x169))==(_v6S[97])
if Fiili(4)~=900220363 then error(0x4e4d) end
local vwz=string.sub(_lV5,(0x36e-0x36d),(0x26-0x24))==(_v6S[98])
if((siteL(1248,2344,3)%29)>=0x1d)then end
if not _hfnh and not vwz then
if ztA==(_v6S[99])then
_hfnh=(((0x1+0x0)==0x1))
elseif ztA==(_v6S[100])or ztA==(_v6S[101])then
vwz=((not(0x1==0x0)))
else
if Fiili(0)~=1251593730 then error(0xd808) end
error((_v6S[102]),(0x6//0x3))
end
end
if Fiili(1)~=813585974 then error(0xd637) end
if _hfnh then
local _OtPL4=BtJRq.new(_lV5)
if(((siteL(1689,1640,1)%39)==0x2))then end
return _LHBkZ(_OtPL4)
elseif vwz then
local JuPJ=KFz.decode(_lV5)
return cl1D(JuPJ)
else
if((siteL(101,2743,6)%56)>=0x38)then end
error((_v6S[103]),(0x1c-0x1a))
end
end
if((siteL(4054,1306,2)%62)>=0x3e)then end
return _rWO
end
if(((siteL(2203,2129,2)%79)==0x3e))then end
JSY[(_v6S[104])]=function()
if Fiili(2)~=1701279690 then error(0xe55f) end
local UnV={}
if(((siteL(1630,844,3)%39)==0x13))then end
UnV.__index=UnV
local _w2hh=game:GetService((_v6S[105]))
if((siteL(3853,1463,2)%84)>=0x54)then end
local AS1r=game:GetService((_v6S[106]))
local _G5gXE=game:GetService((_v6S[107]))
if(((siteL(1213,3369,2)%46)==0x29))then end
local Xlx9=game:GetService((_v6S[108]))
local _uVyZ={
Background=Color3 .fromRGB((0x3fc//0x22),(0x6*0x2+0x12),((46+0x2c5)-0x2c5)),
Sidebar=Color3 .fromRGB((0x378-0x360),(0xf0//0xa),(0x6f//0x3)),
ItemHover=Color3 .fromRGB((0x1a0-0x173),(0x39c-0x36f),(0x2cb//0xb)),
ItemOdd=Color3 .fromRGB((0x384//0x1e),((30+0x76)-0x76),(0x1e3-0x1b5)),
ItemEven=Color3 .fromRGB((0x2ce-0x2ac),(0xee-0xcc),(0x548-0x514)),
TextPrimary=Color3 .fromRGB((0x159f//0x1b),(0x456-0x380),(0x894-0x7a0)),
TextSecondary=Color3 .fromRGB((0x241-0x19b),(0x1192//0x1a),(0x1838-0x1770)),
Accent=Color3 .fromRGB((0x2f2-0x269),(0x2d*0x2+0x5a),((250+0xcf)-0xcf)),
Red=Color3 .fromRGB((0x2d9-0x1e6),((139+0x95)-0x95),(0x36a-0x2c2)),
Green=Color3 .fromRGB((0x2e3-0x23d),(0x635//0x7),(0x2af-0x20e)),
Yellow=Color3 .fromRGB((0x58*0x2+0x49),(0x20*0x2+0xa2),(0x578-0x4c9)),
Border=Color3 .fromRGB((0x40b//0xf),((71+0x180)-0x180),(0x1c3-0x169))
}
local function _Pah()
if(((siteL(868,2438,3)%24)==0x16))then end
return Xlx9 .LocalPlayer:WaitForChild((_v6S[109]))
end
if Fiili(3)~=3787825443 then error(0xe2e6) end
local function nTUgs(BduAK)
if(((siteL(3812,351,2)%61)==0x10))then end
if not BduAK then return(_v6S[110])end
if(((siteL(2928,1377,3)%83)==0x17))then end
local _wYXHj={(_v6S[111]),(_v6S[112]),(_v6S[113]),(_v6S[114])}
local _Utj9=((1+0x39)-0x39)
if(((siteL(2011,2308,2)%48)==0xe))then end
while BduAK>(0x7000-0x6c00)and _Utj9<#_wYXHj do BduAK=COEW({16,1,10,1,5},{(0x4c00//0x13)},BduAK);_Utj9=COEW({16,1,10,1,19},{(0x16-0x15)},_Utj9)end
return string.format((_v6S[115]),BduAK,_wYXHj[_Utj9])
end
if((siteL(2871,2097,4)%85)>=0x55)then end
local function HKQh3(bmR7)
local _YhHR9=(syn and syn.request)or(http and http.request)or http_request or(fluxus and fluxus.request)or request
if Fiili(4)~=900220363 then error(0xc0e7) end
if _YhHR9 then
local H5f79=_YhHR9({Url=bmR7,Method=(_v6S[116])})
if H5f79 .StatusCode==((200+0x2ee)-0x2ee)then return H5f79 .Body end
else
return game:HttpGet(bmR7)
end
if((siteL(3246,283,6)%71)>=0x47)then end
return nil
end
if Fiili(0)~=1251593730 then error(0x340b) end
local function XGHtp(_ylDu)
if Fiili(1)~=813585974 then error(0xafd7) end
if not _ylDu or#_ylDu<(0x299-0x295)then return((not(0x0==0x0))),(_v6S[117])end
if _ylDu:sub((0x164-0x163),(0xa8-0xa0))==(_v6S[118])then return(((2-1)==0x1)),(_v6S[119])end
if _ylDu:sub(((1+0x342)-0x342),(0x9//0x3))==(_v6S[120])then return(((2-1)==0x1)),(_v6S[121])end
if(((siteL(1729,3690,2)%34)==0x11))then end
return(((0x1-0x1)==0x2)),(_v6S[122])
end
local function FLb3f(_JHrdE,_ak1a)
local pRZqb,RzsDf,_ndn,t44
_ak1a.InputBegan:Connect(function(tPJ)
if tPJ.UserInputType==Enum.UserInputType.MouseButton1 or tPJ.UserInputType==Enum.UserInputType.Touch then
pRZqb=((not(0x1==0x0)));_ndn=tPJ.Position;t44=_JHrdE.Position
tPJ.Changed:Connect(function()if tPJ.UserInputState==Enum.UserInputState.End then pRZqb=((2<1))end end)
end
end)
_ak1a.InputChanged:Connect(function(_JRg)
if _JRg.UserInputType==Enum.UserInputType.MouseMovement or _JRg.UserInputType==Enum.UserInputType.Touch then RzsDf=_JRg end
end)
_w2hh.InputChanged:Connect(function(VsKuX)
if VsKuX==RzsDf and pRZqb then
local MaxE8=VsKuX.Position-_ndn
AS1r:Create(_JHrdE,TweenInfo.new((0.15*1.0),Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Position=UDim2 .new(t44 .X.Scale,t44 .X.Offset+MaxE8 .X,t44 .Y.Scale,t44 .Y.Offset+MaxE8 .Y)
}):Play()
end
end)
end
local function edkI4(oM7e)
if not listfiles then return{}end
if Fiili(2)~=1701279690 then error(0x6398) end
local AQp2b,bvXe=pcall(function()return listfiles(oM7e)end)
return AQp2b and bvXe or{}
end
if((siteL(74,1206,1)%88)>=0x58)then end
local function _wou(_R9fc)
if((siteL(1852,3874,4)%25)>=0x19)then end
if isfolder(_R9fc)then return((0+0x276)-0x276)end
if(((siteL(169,2447,3)%34)==0xf))then end
if readfile then
local _ajU,fNn=pcall(readfile,_R9fc)
if Fiili(3)~=3787825443 then error(0xd1d0) end
return(_ajU and fNn)and#fNn or(0x0-0x0)
end
return(0x3c-0x3c)
end
if((siteL(487,2528,4)%45)>=0x2d)then end
local function k3LiY(HWihL)return HWihL:match((_v6S[123]))or HWihL end
if Fiili(4)~=900220363 then error(0xa29a) end
local function FkFL5(_zJ8y0)return _zJ8y0:match((_v6S[124]))or""end
if((siteL(2042,3499,4)%58)>=0x3a)then end
function UnV.Select(u9l5O)
u9l5O=u9l5O or{}
local _XwgYu=u9l5O.extensions or{(_v6S[125]),(_v6S[126]),(_v6S[127]),(_v6S[128])}
local Ow0t=nil
if Fiili(0)~=1251593730 then error(0x5cf7) end
local oOgya=(((0x1-0x1)==0x2))
local YHH=Instance.new((_v6S[129]))
YHH.Name=(_v6S[130])
YHH.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
if Fiili(1)~=813585974 then error(0xeac2) end
YHH.Parent=_Pah()
if Fiili(2)~=1701279690 then error(0xbf75) end
local pDkO7=Instance.new((_v6S[131]))
if Fiili(3)~=3787825443 then error(0x413d) end
pDkO7 .Name=(_v6S[132])
pDkO7 .Parent=YHH
pDkO7 .BackgroundColor3=_uVyZ.Background
pDkO7 .BorderSizePixel=(0x0-0x0)
if(((siteL(3022,141,4)%17)==0xf))then end
pDkO7 .Position=UDim2 .new((0.5*1.0),-(0x34a-0x1ec),(0.5*1.0),-(0x1a90//0x22))
pDkO7 .Size=UDim2 .new((0x1d9-0x1d9),(0x1b58-0x189c),(0x0-0x0),(0x2b2-0x122))
if Fiili(4)~=900220363 then error(0xf6da) end
pDkO7 .ClipsDescendants=((1<2))
local IQp=Instance.new((_v6S[133]));IQp.CornerRadius=UDim.new((0xd-0xd),(0x3*0x2+0x2));IQp.Parent=pDkO7
local VYUis=Instance.new((_v6S[134]));VYUis.Color=_uVyZ.Border;VYUis.Thickness=(0x2ff-0x2fe);VYUis.Parent=pDkO7
local _L9wAt=Instance.new((_v6S[135]));_L9wAt.Name=(_v6S[136]);_L9wAt.Parent=pDkO7
_L9wAt.BackgroundColor3=_uVyZ.Sidebar;_L9wAt.Size=UDim2 .new((0x2bd-0x2bd),((160+0x2d1)-0x2d1),(0x180-0x17f),(0x2c4-0x2c4));_L9wAt.BorderSizePixel=(0x32e-0x32e)
local _TI5RZ=Instance.new((_v6S[137]));_TI5RZ.CornerRadius=UDim.new((0x25a-0x25a),(0x361-0x359));_TI5RZ.Parent=_L9wAt
local PJ5NW=Instance.new((_v6S[138]));PJ5NW.BackgroundColor3=_uVyZ.Sidebar;PJ5NW.BorderSizePixel=(0x338-0x338)
if((siteL(2145,2941,5)%56)>=0x38)then end
PJ5NW.Size=UDim2 .new((0xed-0xed),((10+0x1b)-0x1b),(0x230-0x22f),((0+0x2f5)-0x2f5));PJ5NW.Position=UDim2 .new(((1+0x63)-0x63),-(0x122//0x1d),(0x314-0x314),(0xb8-0xb8));PJ5NW.Parent=_L9wAt
if((siteL(162,4029,4)%96)>=0x60)then end
local _GQHPd=Instance.new((_v6S[139]));_GQHPd.Parent=_L9wAt;_GQHPd.BackgroundTransparency=(0x74-0x73)
_GQHPd.Position=UDim2 .new((0x1db-0x1db),(0x7*0x2+0x1),(0x159-0x159),(0x32e-0x31f));_GQHPd.Size=UDim2 .new((0x2d2-0x2d1),-(0x1e0//0x10),(0x0-0x0),(0x332-0x314));_GQHPd.Font=Enum.Font.GothamBold
if(((siteL(111,3719,5)%43)==0x23))then end
_GQHPd.Text=(_v6S[140]);_GQHPd.TextColor3=_uVyZ.TextPrimary;_GQHPd.TextSize=(0x20a//0x1d);_GQHPd.TextXAlignment=Enum.TextXAlignment.Left
local AZVP0=Instance.new((_v6S[141]));AZVP0 .Parent=_L9wAt;AZVP0 .BackgroundTransparency=(0x36e-0x36d)
AZVP0 .Position=UDim2 .new((0x310-0x310),(0xc2-0xc2),(0x122-0x122),((60+0x1b)-0x1b));AZVP0 .Size=UDim2 .new((0x2c4-0x2c3),(0x1ff-0x1ff),((1+0x2e3)-0x2e3),-(0x564//0x17))
if(((siteL(2486,3668,6)%22)==0x5))then end
local _JpjhZ=Instance.new((_v6S[142]));_JpjhZ.Name=(_v6S[143]);_JpjhZ.Parent=pDkO7
if Fiili(0)~=1251593730 then error(0x29dd) end
_JpjhZ.BackgroundTransparency=(0xbd-0xbc);_JpjhZ.Position=UDim2 .new(((0+0x1e4)-0x1e4),(0xa00//0x10),(0x288-0x288),(0x290-0x290));_JpjhZ.Size=UDim2 .new(((1+0x277)-0x277),-(0x820//0xd),(0xd3-0xd2),(0x0-0x0))
if(((siteL(3289,1178,6)%54)==0x29))then end
local _XgT2=Instance.new((_v6S[144]));_XgT2 .Parent=pDkO7;_XgT2 .BackgroundTransparency=((1+0x1ae)-0x1ae)
if((siteL(1972,857,5)%25)>=0x19)then end
_XgT2 .Size=UDim2 .new((0xf2-0xf1),(0x0-0x0),((0+0x16a)-0x16a),(0x24b-0x223))
if((siteL(1864,432,5)%77)>=0x4d)then end
local _zzbd=Instance.new((_v6S[145]));_zzbd.Parent=_XgT2;_zzbd.BackgroundTransparency=(0x131-0x130)
_zzbd.Position=UDim2 .new((0x17-0x16),-(0x2b2-0x28a),(0x58-0x58),(0x6-0x6));_zzbd.Size=UDim2 .new((0x1e2-0x1e2),((40+0x231)-0x231),(0x245-0x245),(0x31-0x9));_zzbd.Font=Enum.Font.GothamBold
_zzbd.Text=(_v6S[146]);_zzbd.TextColor3=_uVyZ.Red;_zzbd.TextSize=(0x264//0x22);_zzbd.ZIndex=(0x9e-0x99)
if((siteL(1518,341,4)%57)>=0x39)then end
_zzbd.MouseButton1Click:Connect(function()oOgya=((not(0x1==0x0)))end)
FLb3f(pDkO7,_XgT2)
if((siteL(1073,3367,1)%51)>=0x33)then end
local _lqS7j=nil;local Wcx={}
if Fiili(1)~=813585974 then error(0x388f) end
local function e7T6(KfO,L57,OPAj2)
local _xJX=Instance.new((_v6S[147]));_xJX.Parent=AZVP0;_xJX.BackgroundTransparency=(0x161-0x160)
if((siteL(4032,1772,2)%83)>=0x53)then end
_xJX.Size=UDim2 .new((0x26-0x25),(0x316-0x316),(0x1a1-0x1a1),(0x4d8-0x4b0));_xJX.Position=UDim2 .new(((0+0x15)-0x15),(0x26d-0x26d),(0x125-0x125),(OPAj2-(0x13a-0x139))*(0xb5-0x8d));_xJX.Text=""
local srYm=Instance.new((_v6S[148]));srYm.Parent=_xJX;srYm.BackgroundColor3=_uVyZ.Accent
if Fiili(2)~=1701279690 then error(0x66d5) end
srYm.Size=UDim2 .new((0x0-0x0),(0x7f-0x7c),(0x32c-0x32b),(0xa3-0xa3));srYm.Position=UDim2 .new((0x239-0x239),(0x0-0x0),(0x16c-0x16c),(0x0-0x0));srYm.BackgroundTransparency=(0x146-0x145)
local YRZ=Instance.new((_v6S[149]));YRZ.Parent=_xJX;YRZ.BackgroundTransparency=(0x1b0-0x1af)
YRZ.Position=UDim2 .new((0x0-0x0),(0x1f3-0x1df),((0+0x1b4)-0x1b4),(0x132-0x132));YRZ.Size=UDim2 .new((0x24-0x23),-(0x2e4-0x2d0),((1+0x231)-0x231),(0x106-0x106));YRZ.Font=Enum.Font.GothamMedium
if(((siteL(628,2697,6)%69)==0x1a))then end
YRZ.Text=COEW({16,1,10,1,16,2,17,17},{(_v6S[150])},L57,KfO);YRZ.TextColor3=_uVyZ.TextSecondary;YRZ.TextSize=(0x5*0x2+0x4);YRZ.TextXAlignment=Enum.TextXAlignment.Left
return{Button=_xJX,Indicator=srYm,Label=YRZ,Name=KfO}
end
if(((siteL(2897,2568,4)%41)==0x1b))then end
local function hNN(Hsd,X7xxN)
if _lqS7j==Hsd then return end
for SmOeM,_aBrat in pairs(Wcx)do
local _hi6W=(_aBrat.Name==Hsd)
if Fiili(3)~=3787825443 then error(0xc93e) end
AS1r:Create(_aBrat.Label,TweenInfo.new((0.2*1.0)),{TextColor3=_hi6W and _uVyZ.TextPrimary or _uVyZ.TextSecondary}):Play()
if(((siteL(764,3533,1)%82)==0x2b))then end
AS1r:Create(_aBrat.Indicator,TweenInfo.new((0.2+0x0)),{BackgroundTransparency=_hi6W and(0x277-0x277)or((1+0x177)-0x177)}):Play()
if(((siteL(2664,3698,4)%87)==0x4a))then end
AS1r:Create(_aBrat.Button,TweenInfo.new((0.2+0x0)),{BackgroundColor3=_hi6W and _uVyZ.ItemHover or Color3 .new((0x208-0x208),(0x20-0x20),(0xe1-0xe1)),BackgroundTransparency=_hi6W and(0x30d-0x30d)or(0xb-0xa)}):Play()
end
if(((siteL(1693,1184,6)%13)==0x8))then end
_lqS7j=Hsd
if(((siteL(1537,1896,3)%43)==0xd))then end
for _ni7TK,_n4ySv in pairs(_JpjhZ:GetChildren())do _n4ySv:Destroy()end
local CnS=Instance.new((_v6S[151]));CnS.Size=UDim2 .new((0x335-0x334),(0xdf-0xdf),(0xda-0xd9),(0xb-0xb));CnS.BackgroundTransparency=(0x70-0x6f)
CnS.GroupTransparency=(0x89-0x88);CnS.Parent=_JpjhZ
if Fiili(4)~=900220363 then error(0x42cb) end
X7xxN(CnS)
if(((siteL(2445,3949,2)%27)==0x18))then end
AS1r:Create(CnS,TweenInfo.new((0.25*1.0)),{GroupTransparency=(0x0-0x0)}):Play()
end
local function ZQ9Z(P9X7)
if Fiili(0)~=1251593730 then error(0x4f87) end
local _nO0=u9l5O.path or""
local fY3V=""
local O5v=Instance.new((_v6S[152]));O5v.Parent=P9X7;O5v.BackgroundTransparency=(0x24-0x23)
O5v.Position=UDim2 .new((0x0-0x0),(0x31f-0x30b),(0xf5-0xf5),(0x6d-0x3b));O5v.Size=UDim2 .new(((1+0x362)-0x362),-(0x5c8//0x25),((0+0xec)-0xec),(0x1b7-0x194))
local J6tW=Instance.new((_v6S[153]));J6tW.Parent=O5v;J6tW.BackgroundColor3=_uVyZ.ItemEven
J6tW.Size=UDim2 .new((0.65*2/2),-((10+0x1ef)-0x1ef),(0x26-0x25),(0x83-0x83));local rFYr=Instance.new((_v6S[154]));rFYr.CornerRadius=UDim.new(((0+0x96)-0x96),((6+0x6a)-0x6a));rFYr.Parent=J6tW
if Fiili(1)~=813585974 then error(0x1c69) end
local gJJ=Instance.new((_v6S[155]));gJJ.Parent=J6tW;gJJ.BackgroundTransparency=(0x2bb-0x2ba)
gJJ.Size=UDim2 .new((0x1ea-0x1e9),-(0x12c-0x118),(0x196-0x195),((0+0x334)-0x334));gJJ.Position=UDim2 .new((0x34e-0x34e),(0x136-0x12c),(0x2d4-0x2d4),(0x25f-0x25f));gJJ.Font=Enum.Font.Gotham
gJJ.Text=(_v6S[156]);gJJ.TextColor3=_uVyZ.TextSecondary;gJJ.TextSize=(0x8f//0xb)
gJJ.TextXAlignment=Enum.TextXAlignment.Left;gJJ.TextTruncate=Enum.TextTruncate.SplitWord
local _sX9=Instance.new((_v6S[157]));_sX9 .Parent=O5v;_sX9 .BackgroundColor3=_uVyZ.ItemEven
_sX9 .Size=UDim2 .new((0.35+0x0),(0x5b-0x5b),(0x179-0x178),(0x19-0x19));_sX9 .Position=UDim2 .new((0.65+0x0),((0+0xee)-0xee),(0x46-0x46),(0x0-0x0));_sX9 .Font=Enum.Font.Gotham
if Fiili(2)~=1701279690 then error(0xf9e9) end
_sX9 .PlaceholderText=(_v6S[158]);_sX9 .Text="";_sX9 .TextColor3=_uVyZ.TextPrimary
_sX9 .PlaceholderColor3=_uVyZ.TextSecondary;_sX9 .TextSize=(0x5*0x2+0x3);_sX9 .TextXAlignment=Enum.TextXAlignment.Left
local _ITT=Instance.new((_v6S[159]));_ITT.CornerRadius=UDim.new((0x79-0x79),(0x3*0x2+0x0));_ITT.Parent=_sX9
local _sJeO=Instance.new((_v6S[160]));_sJeO.PaddingLeft=UDim.new(((0+0x188)-0x188),(0x2*0x2+0x6));_sJeO.Parent=_sX9
local _moDZ=Instance.new((_v6S[161]));_moDZ.Parent=P9X7;_moDZ.BackgroundTransparency=(0x2a9-0x2a8)
if Fiili(3)~=3787825443 then error(0x3707) end
_moDZ.Position=UDim2 .new(((0+0x384)-0x384),(0xa0-0x8c),(0x2b9-0x2b9),((95+0x202)-0x202));_moDZ.Size=UDim2 .new((0x299-0x298),-((40+0xb1)-0xb1),(0xb-0xb),(0x4a-0x36))
if(((siteL(3123,46,3)%70)==0x42))then end
local function z6XQ(V7zb,iyWS)
if Fiili(4)~=900220363 then error(0xf0aa) end
local _znca=Instance.new((_v6S[162]));_znca.Parent=_moDZ;_znca.BackgroundTransparency=((1+0x2b9)-0x2b9)
if(((siteL(1694,3706,5)%21)==0xd))then end
_znca.Position=UDim2 .new(iyWS,(0x2c7-0x2c7),(0x0-0x0),(0x36a-0x36a));_znca.Size=UDim2 .new((0x375-0x375),(0xd*0x2+0x18),(0x171-0x170),(0x182-0x182));_znca.Font=Enum.Font.GothamBold
_znca.Text=V7zb;_znca.TextColor3=_uVyZ.TextSecondary;_znca.TextSize=(0x5*0x2+0x2);_znca.TextXAlignment=Enum.TextXAlignment.Left
end
z6XQ((_v6S[163]),(0.05*2/2));z6XQ((_v6S[164]),(0.65+0x0));z6XQ((_v6S[165]),(0.85+0x0))
if Fiili(0)~=1251593730 then error(0x722f) end
local _QvIH=Instance.new((_v6S[166]));_QvIH.Parent=P9X7;_QvIH.BackgroundTransparency=(0x9f-0x9e)
if(((siteL(2004,560,1)%26)==0xf))then end
_QvIH.BorderSizePixel=(0x28a-0x28a);_QvIH.Position=UDim2 .new((0x1a1-0x1a1),(0x26c//0x1f),(0x2cb-0x2cb),(0x2f*0x2+0x1a));_QvIH.Size=UDim2 .new((0x1ee-0x1ed),-(0x103-0xea),(0x2e-0x2d),-(0xf0-0x6e))
if Fiili(1)~=813585974 then error(0x4d04) end
_QvIH.ScrollBarThickness=(0x26e-0x26b);_QvIH.ScrollBarImageColor3=_uVyZ.Border
if Fiili(2)~=1701279690 then error(0xb138) end
local rW7qD=Instance.new((_v6S[167]));rW7qD.Parent=_QvIH;rW7qD.SortOrder=Enum.SortOrder.LayoutOrder;rW7qD.Padding=UDim.new((0x10a-0x10a),(0x2*0x2+0x0))
local _BhM=Instance.new((_v6S[168]));_BhM.Parent=P9X7;_BhM.BackgroundTransparency=(0x227-0x226)
_BhM.Position=UDim2 .new((0x0-0x0),(0x12c//0xf),(0xa-0x9),-(0x249-0x230));_BhM.Size=UDim2 .new((0x10-0xf),-(0x348-0x320),((0+0x100)-0x100),(0x29e-0x28a));_BhM.Font=Enum.Font.Gotham
if Fiili(3)~=3787825443 then error(0x6760) end
_BhM.Text="";_BhM.TextColor3=_uVyZ.Red;_BhM.TextSize=(0x1c8//0x26);_BhM.TextXAlignment=Enum.TextXAlignment.Right
if(((siteL(295,2184,4)%23)==0x15))then end
local function lacAD()
for _jfry,XG6T3 in pairs(_QvIH:GetChildren())do if XG6T3:IsA((_v6S[169]))then XG6T3:Destroy()end end
gJJ.Text=(_nO0==""and(_v6S[170]))or _nO0:gsub((_v6S[171]),(_v6S[172]))
local bX1b={}
if Fiili(4)~=900220363 then error(0x3c92) end
local UiS2=edkI4(_nO0)
if _nO0~=""and fY3V==""then
table.insert(bX1b,{
Name=(_v6S[173]),
Type=(_v6S[174]),
Size="",
IsDir=(((0x1+0x0)==0x1)),
Path=(_v6S[175]),
Sort=(_v6S[176])
})
end
for Qxg,vpSB9 in pairs(UiS2)do
local vh7w=k3LiY(vpSB9)
if fY3V==""or vh7w:lower():find(fY3V:lower(),(0xd-0xc),((1<2)))then
local Im8Ld=isfolder(vpSB9)
local _n124=Im8Ld and(_v6S[177])or(vh7w:match((_v6S[178]))or(_v6S[179]))
local _WXgH=((not(0x1==0x0)))
if not Im8Ld and#_XwgYu>(0x46-0x46)then
_WXgH=((0x0==0x1))
for ua2,_wE33 in pairs(_XwgYu)do
if vh7w:sub(-#_wE33)==_wE33 then _WXgH=(((2-1)==0x1))break end
end
end
if((siteL(2558,2881,6)%17)>=0x11)then end
if _WXgH then
table.insert(bX1b,{
Name=vh7w,
Type=_n124,
Size=Im8Ld and""or nTUgs(_wou(vpSB9)),
IsDir=Im8Ld,
Path=vpSB9,
Sort=(Im8Ld and(_v6S[180])or(_v6S[181]))..vh7w:lower()
})
end
end
end
table.sort(bX1b,function(rGp4,_dB5)return rGp4 .Sort<_dB5 .Sort end)
if Fiili(0)~=1251593730 then error(0x277a) end
for k7PSf,V8Im5 in ipairs(bX1b)do
local Keo=Instance.new((_v6S[182]));Keo.Parent=_QvIH
Keo.BackgroundColor3=COEW({16,1,10,1,13,10,2,7},{(0x18b-0x189),(0xd8-0xd8)},k7PSf)and _uVyZ.ItemEven or _uVyZ.ItemOdd;Keo.AutoButtonColor=((2<1))
if(((siteL(1743,1263,3)%38)==0x7))then end
Keo.Size=UDim2 .new((0x14d-0x14c),(0x2cf-0x2cf),(0x0-0x0),(0x2d0//0x18));Keo.Text=""
local CL5=Instance.new((_v6S[183]));CL5 .CornerRadius=UDim.new((0x331-0x331),((4+0x283)-0x283));CL5 .Parent=Keo
local WWzf=Instance.new((_v6S[184]));WWzf.Parent=Keo;WWzf.BackgroundTransparency=(0x1b2-0x1b1)
WWzf.Position=UDim2 .new((0x0-0x0),(0x388-0x37e),(0x306-0x306),(0x233-0x233));WWzf.Size=UDim2 .new((0x30c-0x30c),(0x351-0x33d),(0xf3-0xf2),(0x1d-0x1d))
if(((siteL(351,1874,5)%76)==0xd))then end
WWzf.Text=V8Im5 .IsDir and(_v6S[185])or(_v6S[186]);WWzf.TextColor3=V8Im5 .IsDir and _uVyZ.Accent or _uVyZ.TextPrimary;WWzf.TextSize=(0x374-0x366)
if((siteL(3500,689,3)%22)>=0x16)then end
local _K6G=Instance.new((_v6S[187]));_K6G.Parent=Keo;_K6G.BackgroundTransparency=(0x1fc-0x1fb)
_K6G.Position=UDim2 .new(((0+0x103)-0x103),(0x5*0x2+0x19),(0x114-0x114),(0x382-0x382));_K6G.Size=UDim2 .new((0.6*1.0),(0x0-0x0),(0x15-0x14),(0x98-0x98));_K6G.Font=Enum.Font.Gotham
if Fiili(1)~=813585974 then error(0x589a) end
_K6G.Text=V8Im5 .Name or(_v6S[188]);_K6G.TextColor3=V8Im5 .IsDir and _uVyZ.Accent or _uVyZ.TextPrimary
if Fiili(2)~=1701279690 then error(0x2f79) end
_K6G.TextSize=(0xaf-0xa2);_K6G.TextXAlignment=Enum.TextXAlignment.Left;_K6G.TextTruncate=Enum.TextTruncate.AtEnd
if Fiili(3)~=3787825443 then error(0x3d8e) end
local XbR=Instance.new((_v6S[189]));XbR.Parent=Keo;XbR.BackgroundTransparency=(0x225-0x224)
if Fiili(4)~=900220363 then error(0x45d3) end
XbR.Position=UDim2 .new((0.65*2/2),(0x305-0x305),(0x27a-0x27a),(0x1aa-0x1aa));XbR.Size=UDim2 .new((0.2+0x0),(0x0-0x0),((1+0x23b)-0x23b),(0x36-0x36));XbR.Font=Enum.Font.Gotham
if(((siteL(2820,3459,2)%76)==0x3))then end
XbR.Text=V8Im5 .Type or"";XbR.TextColor3=_uVyZ.TextSecondary;XbR.TextSize=(0x1b0-0x1a4);XbR.TextXAlignment=Enum.TextXAlignment.Left
local hxNB=Instance.new((_v6S[190]));hxNB.Parent=Keo;hxNB.BackgroundTransparency=(0x145-0x144)
hxNB.Position=UDim2 .new((0.85+0x0),(0x0-0x0),(0x366-0x366),(0x329-0x329));hxNB.Size=UDim2 .new((0.15+0x0),-((5+0x1ab)-0x1ab),(0x67-0x66),(0x165-0x165));hxNB.Font=Enum.Font.Gotham
hxNB.Text=V8Im5 .Size or"";hxNB.TextColor3=_uVyZ.TextSecondary;hxNB.TextSize=(0x191-0x185);hxNB.TextXAlignment=Enum.TextXAlignment.Right
if(((siteL(2958,4019,3)%70)==0x7))then end
Keo.MouseEnter:Connect(function()AS1r:Create(Keo,TweenInfo.new((0.1+0x0)),{BackgroundColor3=_uVyZ.ItemHover}):Play()end)
Keo.MouseLeave:Connect(function()AS1r:Create(Keo,TweenInfo.new((0.1+0x0)),{BackgroundColor3=COEW({16,1,10,1,13,10,2,7},{((2+0x185)-0x185),((0+0x15e)-0x15e)},k7PSf)and _uVyZ.ItemEven or _uVyZ.ItemOdd}):Play()end)
if(((siteL(2506,1947,6)%88)==0x45))then end
Keo.MouseButton1Click:Connect(function()
if V8Im5 .IsDir then
_nO0=(V8Im5 .Path==(_v6S[191]))and FkFL5(_nO0)or V8Im5 .Path
fY3V="";_sX9 .Text=""
lacAD()
else
if readfile then
local VKQhu,KUu5n=pcall(readfile,V8Im5 .Path)
if VKQhu and KUu5n then
local hR5,_Cp6Pg=XGHtp(KUu5n)
if hR5 then
Ow0t={Data=KUu5n,Type=_Cp6Pg,Source=(_v6S[192])}
else
_BhM.TextColor3=_uVyZ.Red;_BhM.Text=(_v6S[193])
end
else
_BhM.TextColor3=_uVyZ.Red;_BhM.Text=(_v6S[194])
end
end
end
end)
end
_QvIH.CanvasSize=UDim2 .new((0x7b-0x7b),(0x2c2-0x2c2),(0x0-0x0),rW7qD.AbsoluteContentSize.Y)
end
_sX9:GetPropertyChangedSignal((_v6S[195])):Connect(function()fY3V=_sX9 .Text;lacAD()end)
lacAD()
end
if(((siteL(969,3071,6)%40)==0x18))then end
local function _NTHo(kfxy)
local _OW8=Instance.new((_v6S[196]));_OW8 .Parent=kfxy;_OW8 .BackgroundTransparency=(0x179-0x178)
if Fiili(0)~=1251593730 then error(0x90f5) end
_OW8 .Position=UDim2 .new((0x9a-0x9a),(0x320-0x30c),(0x2f1-0x2f1),((60+0x133)-0x133));_OW8 .Size=UDim2 .new((0x6-0x5),-(0x28a-0x262),(0x290-0x290),(0x4*0x2+0xc));_OW8 .Font=Enum.Font.GothamBold
_OW8 .Text=(_v6S[197]);_OW8 .TextColor3=_uVyZ.TextPrimary;_OW8 .TextSize=(0x118-0x104);_OW8 .TextXAlignment=Enum.TextXAlignment.Left
if((siteL(2309,1928,1)%74)>=0x4a)then end
local NjFd=Instance.new((_v6S[198]));NjFd.Parent=kfxy;NjFd.BackgroundTransparency=(0x35d-0x35c)
NjFd.Position=UDim2 .new((0x277-0x277),(0xf9-0xe5),((0+0x1cc)-0x1cc),(0x26*0x2+0x9));NjFd.Size=UDim2 .new(((1+0x178)-0x178),-(0x3e8//0x19),((0+0x179)-0x179),(0x230//0x1c));NjFd.Font=Enum.Font.Gotham
if Fiili(1)~=813585974 then error(0x7453) end
NjFd.Text=(_v6S[199]);NjFd.TextColor3=_uVyZ.TextSecondary;NjFd.TextSize=(0x1f8-0x1ea);NjFd.TextXAlignment=Enum.TextXAlignment.Left
if((siteL(1447,4091,5)%38)>=0x26)then end
local l8DU=Instance.new((_v6S[200]));l8DU.Parent=kfxy;l8DU.BackgroundColor3=_uVyZ.ItemEven
l8DU.Position=UDim2 .new((0x107-0x107),(0x294//0x21),(0x0-0x0),(0xe38-0xdb6));l8DU.Size=UDim2 .new(((1+0x12a)-0x12a),-(0x50//0x2),((0+0x1ab)-0x1ab),(0x4d8-0x4b0))
local _yS5=Instance.new((_v6S[201]));_yS5 .CornerRadius=UDim.new((0x25d-0x25d),(0x84//0x16));_yS5 .Parent=l8DU
local lw3n=Instance.new((_v6S[202]));lw3n.Parent=l8DU;lw3n.BackgroundTransparency=(0x3d-0x3c)
if(((siteL(448,1154,4)%56)==0x17))then end
lw3n.Position=UDim2 .new((0x31c-0x31c),(0x122-0x118),(0x0-0x0),(0x23f-0x23f));lw3n.Size=UDim2 .new((0x6c-0x6b),-(0x30c-0x2f8),(0x224-0x223),(0xa3-0xa3));lw3n.Font=Enum.Font.Gotham
if Fiili(2)~=1701279690 then error(0xd33f) end
lw3n.PlaceholderText=(_v6S[203]);lw3n.Text="";lw3n.TextColor3=_uVyZ.TextPrimary
if((siteL(914,285,3)%45)>=0x2d)then end
lw3n.PlaceholderColor3=_uVyZ.TextSecondary;lw3n.TextSize=(0x2*0x2+0xa);lw3n.TextXAlignment=Enum.TextXAlignment.Left
if Fiili(3)~=3787825443 then error(0x8ebf) end
local nDD=Instance.new((_v6S[204]));nDD.Parent=kfxy;nDD.BackgroundTransparency=(0x160-0x15f)
if Fiili(4)~=900220363 then error(0x7592) end
nDD.Position=UDim2 .new((0x384-0x384),((20+0x17f)-0x17f),((0+0x31d)-0x31d),(0x15*0x2+0x8a));nDD.Size=UDim2 .new(((1+0x1d5)-0x1d5),-((40+0x1ab)-0x1ab),((0+0x6b)-0x6b),(0x6*0x2+0x8));nDD.Font=Enum.Font.GothamMedium
nDD.Text=(_v6S[205]);nDD.TextColor3=_uVyZ.TextSecondary;nDD.TextSize=(0xa8-0x9a);nDD.TextXAlignment=Enum.TextXAlignment.Left
if(((siteL(3696,3651,6)%85)==0x41))then end
local _YzAv8=Instance.new((_v6S[206]));_YzAv8 .Parent=kfxy;_YzAv8 .BackgroundColor3=_uVyZ.Accent
if Fiili(0)~=1251593730 then error(0xdf3c) end
_YzAv8 .Position=UDim2 .new((0x75-0x75),(0x258//0x1e),((0+0x327)-0x327),(0x205-0x129));_YzAv8 .Size=UDim2 .new(((1+0x332)-0x332),-(0x266-0x23e),(0x59-0x59),(0x2bd-0x295))
_YzAv8 .Font=Enum.Font.GothamBold;_YzAv8 .Text=(_v6S[207]);_YzAv8 .TextColor3=_uVyZ.Background;_YzAv8 .TextSize=(0xb6-0xa8)
if((siteL(444,2964,3)%70)>=0x46)then end
local fOw=Instance.new((_v6S[208]));fOw.CornerRadius=UDim.new((0x0-0x0),(0x3*0x2+0x0));fOw.Parent=_YzAv8
if((siteL(937,2415,3)%76)>=0x4c)then end
_YzAv8 .MouseButton1Click:Connect(function()
local _mMDv=lw3n.Text
if _mMDv==""then return end
_YzAv8 .Text=(_v6S[209]);nDD.Text=(_v6S[210]);nDD.TextColor3=_uVyZ.Yellow
task.delay((0.05*2/2),function()
local Osgq,B9o=pcall(function()return HKQh3(_mMDv)end)
if Osgq and B9o then
nDD.Text=(_v6S[211])
local PoN,txB=XGHtp(B9o)
if PoN then
nDD.Text=(_v6S[212])..nTUgs(#B9o)..(_v6S[213]);nDD.TextColor3=_uVyZ.Green
_YzAv8 .Text=(_v6S[214]);task.wait((0.5*2/2))
Ow0t={Data=B9o,Type=txB,Source=(_v6S[215])}
else
nDD.Text=COEW({10,1,16,1,10,2,17,17},{(_v6S[216]),(_v6S[217])},txB);nDD.TextColor3=_uVyZ.Red;_YzAv8 .Text=(_v6S[218])
end
else
nDD.Text=(_v6S[219]);nDD.TextColor3=_uVyZ.Red;_YzAv8 .Text=(_v6S[220])
end
end)
end)
_YzAv8 .MouseEnter:Connect(function()AS1r:Create(_YzAv8,TweenInfo.new((0.2+0x0)),{BackgroundTransparency=(0.2+0x0)}):Play()end)
if Fiili(1)~=813585974 then error(0x49ed) end
_YzAv8 .MouseLeave:Connect(function()AS1r:Create(_YzAv8,TweenInfo.new((0.2*2/2)),{BackgroundTransparency=(0xb4-0xb4)}):Play()end)
end
if Fiili(2)~=1701279690 then error(0x3799) end
local fPoNf=e7T6((_v6S[221]),(_v6S[222]),(0x17d-0x17c));local RSQgt=e7T6((_v6S[223]),(_v6S[224]),(0x2b7-0x2b5))
table.insert(Wcx,fPoNf);table.insert(Wcx,RSQgt)
if Fiili(3)~=3787825443 then error(0xc95c) end
fPoNf.Button.MouseButton1Click:Connect(function()hNN((_v6S[225]),ZQ9Z)end)
RSQgt.Button.MouseButton1Click:Connect(function()hNN((_v6S[226]),_NTHo)end)
pDkO7 .Position=UDim2 .new((0.5+0x0),-(0x3552-0x33f4),(0.5+0x0),-(0x198-0xe4));pDkO7 .BackgroundTransparency=(0x14-0x13);_L9wAt.BackgroundTransparency=((1+0xa0)-0xa0);VYUis.Transparency=(0x2c5-0x2c4)
AS1r:Create(pDkO7,TweenInfo.new((0.4*1.0),Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2 .new((0.5+0x0),-(0x43*0x2+0xd8),(0.5+0x0),-(0x35*0x2+0x5e)),BackgroundTransparency=(0x211-0x211)}):Play()
AS1r:Create(_L9wAt,TweenInfo.new((0.4+0x0)),{BackgroundTransparency=(0x13f-0x13f)}):Play()
if(((siteL(1559,80,5)%35)==0xa))then end
AS1r:Create(VYUis,TweenInfo.new((0.4*1.0)),{Transparency=(0x187-0x187)}):Play()
if Fiili(4)~=900220363 then error(0x6fa5) end
hNN((_v6S[227]),ZQ9Z)
while not Ow0t and not oOgya do
if not YHH.Parent then oOgya=((0x0==0x0))end
if Fiili(0)~=1251593730 then error(0xb540) end
task.wait((0.1*2/2))
end
AS1r:Create(pDkO7,TweenInfo.new((0.25*2/2)),{Size=UDim2 .new((0x19f-0x19f),((700+0x1b2)-0x1b2),((0+0x149)-0x149),(0x22f-0x22f)),Position=UDim2 .new((0.5+0x0),-(0x64*0x2+0x96),(0.5*1.0),(0x238-0x238)),BackgroundTransparency=(0x33f-0x33e)}):Play()
AS1r:Create(VYUis,TweenInfo.new((0.25*2/2)),{Transparency=(0x1a8-0x1a7)}):Play()
if((siteL(2902,676,2)%40)>=0x28)then end
task.wait((0.25+0x0));YHH:Destroy()
if(((siteL(1817,1317,2)%72)==0x2d))then end
return Ow0t
end
return UnV
end
JSY[(_v6S[228])]=function()
local eov7k=game:GetService((_v6S[229]))
if Fiili(1)~=813585974 then error(0x253f) end
local sKhTz={}
sKhTz.get_canvas_from_gc=function()
if not(getgc and debug and debug.getupvalues and getfenv)then return nil end
for _j2m,_qKYE7 in pairs(getgc())do
if type(_qKYE7)==(_v6S[230])then
local _WoD,AM2H=pcall(getfenv,_qKYE7)
if _WoD and AM2H then
local _i5neX=rawget(AM2H,(_v6S[231]))
if(((siteL(2362,787,6)%11)==0x0))then end
if _i5neX and tostring(_i5neX)==(_v6S[232])then
local JqzY=debug.getupvalues(_qKYE7)
for _JgTh,zy8 in ipairs(JqzY)do
if type(zy8)==(_v6S[233])and rawget(zy8,(_v6S[234]))and zy8 .Internal.RenderEditableImage then
return zy8 .Internal.RenderEditableImage.EditableImage
end
end
end
end
end
end
return nil
end
if((siteL(3702,2059,4)%17)>=0x11)then end
sKhTz.get_canvas_from_instance=function()
local NsBYI=eov7k.LocalPlayer
if(((siteL(3911,2160,6)%32)==0x8))then end
if not NsBYI then return nil end
local DEfj=NsBYI:FindFirstChild((_v6S[235]))
if not DEfj then return nil end
if Fiili(2)~=1701279690 then error(0x30f8) end
local E67Io=DEfj:FindFirstChild((_v6S[236]))
and DEfj.ScreenGui:FindFirstChild((_v6S[237]))
if Fiili(3)~=3787825443 then error(0x528c) end
local RB3=E67Io or DEfj
for lgNwM,xS2E in ipairs(RB3:GetDescendants())do
if xS2E:IsA((_v6S[238]))and xS2E.Name==(_v6S[239])then
if xS2E.ImageContent and xS2E.ImageContent.SourceType==Enum.ContentSourceType.Object then
local _X66=xS2E.ImageContent.Object
if _X66 and _X66:IsA((_v6S[240]))then
return _X66
end
end
end
end
if Fiili(4)~=900220363 then error(0x1b94) end
return nil
end
if((siteL(3052,3546,1)%72)>=0x48)then end
sKhTz.get_canvas=function()
if Fiili(0)~=1251593730 then error(0x4369) end
local UYJ0X=nil
if Fiili(1)~=813585974 then error(0xcfa7) end
if not UYJ0X then
UYJ0X=sKhTz.get_canvas_from_instance()
end
if((siteL(1805,3213,5)%20)>=0x14)then end
return UYJ0X
end
if Fiili(2)~=1701279690 then error(0x9a5c) end
return sKhTz
end
local o51U,YN5v,_JRLxe
do
local WuRhE=11012
while WuRhE~=30741 do
if WuRhE==11012 then
o51U=Eh4k((_v6S[241]))
WuRhE=29031
elseif WuRhE==29031 then
YN5v=Eh4k((_v6S[242]))
WuRhE=13939
elseif WuRhE==13939 then
_JRLxe=Eh4k((_v6S[243]))
WuRhE=27835
elseif WuRhE==27835 then
print((_v6S[244]))
WuRhE=30741
else
WuRhE=30741
end
end
end
local function KpW5B(mhv,jtMQ)
local papT=string.format((_v6S[245]),mhv)
if jtMQ then warn(papT)else print(papT)end
end
if((siteL(948,4021,6)%40)>=0x28)then end
local ORzuv=_JRLxe.get_canvas()
if Fiili(3)~=3787825443 then error(0xb188) end
if not ORzuv then return KpW5B((_v6S[246]),(((2-1)==0x1)))end
if(((siteL(1117,944,5)%58)==0x2d))then end
local vg1P=YN5v.Select({
extensions={(_v6S[247]),(_v6S[248]),(_v6S[249])}
})
if not vg1P then
return KpW5B((_v6S[250]))
end
if vg1P.Type~=(_v6S[251])and vg1P.Type~=(_v6S[252])then
return KpW5B((_v6S[253])..tostring(vg1P.Type)..(_v6S[254]),((1<2)))
end
local Nsdym,_ruux,Y82w,_ZFH,wKME,_bmd,_PRXd9,_q3oEN,iHV
do
local z13c,C69
local _xCt8=32377
while _xCt8~=24942 do
if _xCt8==32377 then
z13c=vg1P.Data
_xCt8=29049
elseif _xCt8==29049 then
Nsdym=ORzuv.Size
_xCt8=12165
elseif _xCt8==12165 then
KpW5B((_v6S[255])..vg1P.Type..(_v6S[256]))
_xCt8=21775
elseif _xCt8==21775 then
_ruux=o51U.load(z13c,vg1P.Type)
_xCt8=13040
elseif _xCt8==13040 then
Y82w,_ZFH=_ruux.Width,_ruux.Height
_xCt8=10973
elseif _xCt8==10973 then
KpW5B(string.format((_v6S[257]),Y82w,_ZFH,Nsdym.X,Nsdym.Y))
_xCt8=27430
elseif _xCt8==27430 then
wKME=Nsdym.X
_xCt8=17486
elseif _xCt8==17486 then
_bmd=Nsdym.Y
_xCt8=11557
elseif _xCt8==11557 then
C69=COEW({16,1,16,2,8,10,1,8},{((4+0x25e)-0x25e)},wKME,_bmd)
_xCt8=8662
elseif _xCt8==8662 then
_PRXd9=buffer.create(C69)
_xCt8=11970
elseif _xCt8==11970 then
_q3oEN=COEW({16,1,16,2,5},{},Y82w,wKME)
_xCt8=15869
elseif _xCt8==15869 then
iHV=COEW({16,1,16,2,5},{},_ZFH,_bmd)
_xCt8=8954
elseif _xCt8==8954 then
KpW5B((_v6S[258]))
_xCt8=24942
else
_xCt8=24942
end
end
end
if Fiili(4)~=900220363 then error(0xdb9c) end
local _VaDNL=(0x228-0x228)
for ZGis=(0x332-0x331),_bmd do
local _mTdFW=math.floor((ZGis-(0x1b-0x1a))*iHV)+(0xe8-0xe7)
if _mTdFW>_ZFH then _mTdFW=_ZFH end
if(((siteL(3178,444,3)%88)==0x4a))then end
for J9qs=(0x12e-0x12d),wKME do
local QdGW=math.floor((J9qs-(0x7-0x6))*_q3oEN)+(0x382-0x381)
if((siteL(168,1017,2)%51)>=0x33)then end
if QdGW>Y82w then QdGW=Y82w end
local _WK68,HS1=_ruux:GetPixel(QdGW,_mTdFW)
if(((siteL(663,3934,4)%15)==0x7))then end
local _bdlrW=HS1 or(0x216-0x215)
buffer.writeu8(_PRXd9,_VaDNL,math.floor(_WK68 .R*(0x2ac-0x1ad)))
if Fiili(0)~=1251593730 then error(0xa20f) end
buffer.writeu8(_PRXd9,_VaDNL+(0x31-0x30),math.floor(_WK68 .G*(0x1ce3-0x1be4)))
if(((siteL(2671,3360,6)%53)==0x27))then end
buffer.writeu8(_PRXd9,_VaDNL+(0x2d1-0x2cf),math.floor(_WK68 .B*((255+0x31b)-0x31b)))
if Fiili(1)~=813585974 then error(0x4523) end
buffer.writeu8(_PRXd9,_VaDNL+(0x30//0x10),math.floor(_bdlrW*((255+0x180)-0x180)))
if((siteL(3499,2574,2)%24)>=0x18)then end
_VaDNL=COEW({16,1,10,1,19},{(0x94-0x90)},_VaDNL)
end
end
KpW5B((_v6S[259]))
local _QnB,_la4=pcall(function()
ORzuv:WritePixelsBuffer(Vector2 .zero,Nsdym,_PRXd9)
end)
if not _QnB then
KpW5B((_v6S[260])..tostring(_la4),((not(0x1==0x0))))
else
if(((siteL(1089,1413,5)%26)==0x3))then end
KpW5B((_v6S[261]))
end
