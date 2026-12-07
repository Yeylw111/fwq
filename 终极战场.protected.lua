--[[ This file is protected by ylw ]]
local Z1ViH,NAyv6,_xWdiv=string.byte,string.char,table.concat
local Jcek=(function()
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
local function Jowt3(s)
local h=0
for i=1,#s do h=(h*131+Z1ViH(s,i))%0x100000000 end
return h%0x100000000
end
local cbENc={}
do local t="sqcRzGVAWbYXfetD" for i=1,#t do cbENc[Z1ViH(t,i)]=i-1 end end
local SGI={}
local function k2Goh(s,k)
local c=SGI[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=NAyv6(Jcek(cbENc[Z1ViH(s,i*2-1)]*16+cbENc[Z1ViH(s,i*2)],(k+i*13)%256)) end
c=_xWdiv(o)
SGI[k..":"..s]=c
return c
end
local _alwL0={}
local function SY9S(s,k)
local c=_alwL0[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=NAyv6((cbENc[Z1ViH(s,i*2-1)]*16+cbENc[Z1ViH(s,i*2)]-(k+j*7)%256)%256) end
c=_xWdiv(o)
_alwL0[k..":"..s]=c
return c
end
local _lKf={}
local function uuib(s,k)
local c=_lKf[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=Jcek(cbENc[Z1ViH(s,i*2-1)]*16+cbENc[Z1ViH(s,i*2)],(k*j)%256) o[j]=NAyv6((t%16)*16+(t-t%16)//16) end
c=_xWdiv(o)
_lKf[k..":"..s]=c
return c
end
local RBfl={}
local function v24P(s,k)
local c=RBfl[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=NAyv6((cbENc[Z1ViH(s,i*2-1)]*16+cbENc[Z1ViH(s,i*2)]+(k+i*5)%256)%256) end
c=_xWdiv(o)
RBfl[k..":"..s]=c
return c
end
local rEg={}
local function X0O5(s,k)
local c=rEg[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=NAyv6(Jcek(cbENc[Z1ViH(s,i*2-1)]*16+cbENc[Z1ViH(s,i*2)],(k*2+i*3)%256)) end
c=_xWdiv(o)
rEg[k..":"..s]=c
return c
end
local ZFE2F={}
local function NSwXA(s,k)
local c=ZFE2F[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=cbENc[Z1ViH(s,i*2-1)]*16+cbENc[Z1ViH(s,i*2)] o[j]=NAyv6((255-((e-(k+j*9)%256))%256)) end
c=_xWdiv(o)
ZFE2F[k..":"..s]=c
return c
end
local _yaoL={(v24P("ecebezfXfbWXAXAVXzbtYDVqbGbcbWWAWDAAWGAtVXARGD",(0x91)) .. v24P("ebeRezfsfzfGAYYYXqYYVAWfbRYcbsbVzXzVzqRYRRRsVt",(0x91)) .. v24P("fDfXeRWYXtXVYeYXXGVfYGbzbAbAGRWfAXAtAtRbAYAbAs",(0x91))),(k2Goh("zVAczeGAqtqcRe",(0xfd))),(uuib("XRXbAeDc",(0xa5))),(NSwXA("eVeWfcqcXsXt",(0x18))),(v24P("AYWtWeWGRYVtAG",(0xcd))),(NSwXA("YGeAfffRXYVXVeGAVcVGWVRDRzRAVRcVsYstDbDXDzcRqYsVfzXtXqYWYX",(0xb)) .. NSwXA("YYbDbfWAWcXRVXVAVVGqWVRbRDRbcfcsGssRsADDtbcReceDfGDDXVXXYY",(0xb)) .. NSwXA("bVWVAXXzYsbtbzWbWqAzVYVGVqGczVRDRfsGDADqeYezfbXAXVXWXz",(0xb))),(k2Goh("tqeRfeYA",(0x98))),(X0O5("stqARcqsqGsGsVqG",(0xac))),(NSwXA("DWtbefesfGeefcYbYbfY",(0x4))),(SY9S("XsYRbRbsWzAYWzGczeGc",(0xf6))),(X0O5("DGeVfWYGWzXzYWYWYVXAXXYf",(0x5a))),(uuib("qAGDGqXYDRXWXR",(0x77))),(uuib("AYstXcbR",(0xfd)) .. uuib("XtYbesDV",(0xfd)) .. uuib("bDqeYzWA",(0xfd)) .. uuib("WYAfAqbR",(0xfd)) .. uuib("VsqG",(0xfd))),(SY9S("RzRtcVRsqWccDW",(0xce))),(k2Goh("VscDcbzWcGzbRRVYAAqbbGYf",(0x7a))),(X0O5("GzRfRXfVfGXVXb",(0xba))),(SY9S("WXbtqqteRWDteWcsfsXGsYXqezDG",(0x9))),(X0O5("zzRezYzDssGeGVqc",(0x2f))),(v24P("qfcfcVcecYcGqe",(0x2))),(k2Goh("qGzVXsDsWRXReYfVfVWtDsRe",(0xe4))),(SY9S("VcVbGDVsGG",(0xdb))),(X0O5("tt",(0x6e))),(NSwXA("tDsXXstfeGbz",(0x73))),(SY9S("ezqfXRfcsWfRYqDR",(0x5)) .. SY9S("cqtceXsDXYbYDWfc",(0x5)) .. SY9S("XeDcqzXsYVDDbRfz",(0x5)) .. SY9S("DGqYfWtAsbfbYRDq",(0x5)) .. SY9S("DRXcqsfsYzDWXV",(0x5))),(SY9S("AeVRVDGXVsztzGsGzAcYRztYtRtAqbsDsfsGDc",(0x83)) .. SY9S("VbVVVfGAqXGczeRYDtReRscscWqXqGscsYDVDe",(0x83)) .. SY9S("AYRsVtVRGGGAzqzYDeRsczRstRtVebeqfDfWDA",(0x83)) .. SY9S("ceRARDqWqXGRzARWReDWRGqDqGqcstftsXDAtD",(0x83)) .. SY9S("AGAcVAqYcVqDDfsWsqtADqDbeceftsXeeRfc",(0x83))),(NSwXA("Xc",(0xdc))),(X0O5("esXbXfeAebDVVDYDfWtRXYfqDzXbeGDeWetXeV",(0x19)) .. X0O5("esYWXGeWfefeYRDcfeXVDDDAXsfzteWAeXfbWt",(0x19)) .. X0O5("XWWXetXqttYqfWefYXtVeXXReWeXXVDYeAzq",(0x19))),(k2Goh("szVDAftqWebs",(0xd4))),(v24P("bzcXcfWbRRzW",(0x4c))),(X0O5("RbsXsqqWqtqb",(0x34)) .. X0O5("sYqYqzqsczst",(0x34)) .. X0O5("szqfqsqRqc",(0x34))),(uuib("VzYWttYccbDfAs",(0x55))),(uuib("qGDbYYDDRsGA",(0x63))),(NSwXA("fsXDYYYzfG",(0xff))),(NSwXA("bWbsbzAAWVAcWG",(0xcd))),(NSwXA("bGWGWqAVAGVsGYAXzqVc",(0xa3))),(uuib("bsDAWfXcDWbtzGAYRR",(0x16)) .. uuib("tVtfbczbYtsGqbGs",(0x16))),(k2Goh("DX",(0xbb))),(X0O5("XDtsfVWeDsfsWXtAeRbRDDfXbYsDRq",(0xac))),(k2Goh("RbGzGsteWVXzfeYDtGXAebeXbfsXcA",(0xd0))),(X0O5("befceWVXqcccVeqbRqAqqqceAWceqA",(0xbb))),(NSwXA("GbzfztGW",(0xa2)) .. NSwXA("GqGXGszq",(0xa2)) .. NSwXA("GqVbzDzG",(0xa2)) .. NSwXA("GtGXzqRX",(0xa2)) .. NSwXA("zG",(0xa2))),(uuib("WqVYzVWszt",(0x6b)) .. uuib("GqDYsVfsGe",(0x6b)) .. uuib("sqWXXAbqGt",(0x6b)) .. uuib("Wsqe",(0x6b))),(v24P("fD",(0x60))),(X0O5("ReVAzYRWVbAfsqAezeqGAGzqqfAqzX",(0xe9))),(NSwXA("tqDDbtfRtXWRXDXDVAYfXRzfbWVqcD",(0xf))),(X0O5("GqsRctczzeGsceGbAqRqGqVeRWVeGA",(0x5b))),(X0O5("cDtGDRtYts",(0xbd)) .. X0O5("qttqDAtRte",(0xbd)) .. X0O5("ctDztfDztW",(0xbd)) .. X0O5("qYtG",(0xbd))),(NSwXA("tzeGfbXfXtfW",(0x12)) .. NSwXA("eRtXeqfAYDXb",(0x12)) .. NSwXA("ebftfXXqYX",(0x12))),(SY9S("tf",(0xb0))),(k2Goh("RsVbAsqGWbYYfcYVbtYtetecbADcRWXq",(0xc9)) .. k2Goh("RcGWAGqWYzYWfqXRbAYRDDDAbYDVRtXs",(0xc9))),(v24P("cVfGXVqbYDtzsWXzXWDWbzfstbWfYt",(0xbb))),(k2Goh("tVWAbYfDXADfYWfffWbsszRWAbczsc",(0xf3))),(v24P("RDzeGRzYzcRARsRtcY",(0xe)) .. v24P("GqRXGAzezXRGRVcD",(0xe))),(uuib("WfcAetqWbqXXqqXefGtf",(0xc9))),(NSwXA("be",(0xcb))),(k2Goh("WWtYesVcqtsb",(0x53)) .. k2Goh("WAfsfzVcqfqq",(0x53)) .. k2Goh("WWffecVqqAcz",(0x53))),(SY9S("YeVXzqbX",(0xac)) .. SY9S("AGYWVcRe",(0xac)) .. SY9S("AWzbbDAq",(0xac)) .. SY9S("YtVbGXbX",(0xac)) .. SY9S("RDRV",(0xac))),(k2Goh("WzDtcfAV",(0x5f)) .. k2Goh("tVeqVqRt",(0x5f)) .. k2Goh("ecbfstcR",(0x5f)) .. k2Goh("WzeWctAG",(0x5f)) .. k2Goh("tDDf",(0x5f))),(v24P("YsYtXzYXYR",(0xad)) .. v24P("XqYYXWYzbt",(0xad)) .. v24P("YqXeXRXqbX",(0xad)) .. v24P("XGYt",(0xad))),(NSwXA("be",(0xcc))),(SY9S("XXXVDAbcbWtcbzVtesVDVsXAVXGXYR",(0xb6))),(NSwXA("XbfDGeYtYezVWcWccY",(0x8))),(k2Goh("fXYetAXqtVtqbcsWsY",(0x20))),(v24P("DW",(0x3b))),(v24P("bcRARbWzzDqf",(0x4e)) .. v24P("bGzYztWzcezD",(0x4e)) .. v24P("bccDGtWGRYzs",(0x4e)) .. v24P("bzzRGA",(0x4e))),(NSwXA("fDeDWYXfXtVDfGWtGGbfbYRX",(0x18))),(SY9S("bRARXWAVVzYRReVzWeRVcWAA",(0x8b))),(k2Goh("RG",(0xff))),(X0O5("ceADAWcVVtGRRDAezDsWVYGz",(0x61)) .. X0O5("csAzzXcXzeVtRcGsAGszGtAY",(0x61))),(uuib("ADtzeWeADRfDbcXWqcftRGcb",(0xa7))),(v24P("YRVeVzbzVVcbWcGzqRARcGRt",(0x40))),(uuib("VRcR",(0x30))),(k2Goh("DYXsbWYGfztVWftsczAzqeqtGDGtVV",(0xf))),(v24P("YWGVVVbbzcVzWYRVRYAYqRzsVeqfRs",(0x39))),(SY9S("tRfRsWfDbVDqYGbGeeYXAefWWbVeXR",(0xc6))),(NSwXA("GXGc",(0x7b))),(k2Goh("btcqRXAWccqfcsVX",(0x69)) .. k2Goh("ffVVqAcVzDRAGVRG",(0x69)) .. k2Goh("ftstAzcqRsGczXzb",(0x69)) .. k2Goh("bssXssAWqcRzcqAb",(0x69)) .. k2Goh("DGVVRWqt",(0x69))),(NSwXA("XYWfzVbDAqcXWzzVqsRYzXDq",(0xd2))),(k2Goh("RWzVGbqeXebqDYWzXYYRDXtR",(0xc4))),(NSwXA("VYVc",(0x8b))),(NSwXA("qzRGeWscDzfq",(0x9e)) .. NSwXA("RWRDeXqqsXfq",(0x9e)) .. NSwXA("qDRReWscqWfs",(0x9e))),(uuib("bqzcYctzRYqfqeADcVWscGzs",(0x2e))),(NSwXA("qcqbXGtXtGbXtAeGAfXfXfVz",(0x42))),(SY9S("XfXR",(0x7b))),(uuib("YbbcWRtYcfXceWWfWG",(0xfb))),(v24P("zWsRtbRAsbfWcWtcts",(0x9a))),(SY9S("qfqczftsqGRAeetXcz",(0x36))),(NSwXA("RfRzRWqXcYqVcb",(0x71))),(uuib("bYAAGsfD",(0x5b))),(SY9S("GqGqzGcG",(0xce))),(SY9S("GXGq",(0x19))),(SY9S("VsAWXWAXAfYsqfqfqsqs",(0x99))),(k2Goh("WAWebDbbtDYqbzeGbDfe",(0xca))),(NSwXA("WYVcqcRDctDYVtGtGYVY",(0xb2))),(v24P("ttDfscDb",(0x5f)) .. v24P("sGDYDRsq",(0x5f)) .. v24P("sqDXtGsq",(0x5f)) .. v24P("sXsbDRDz",(0x5f)) .. v24P("sq",(0x5f))),(v24P("tzDqDXDVtVtVeYtq",(0x6a))),(k2Goh("YRWtVzVqzXGDGscsRRqqsR",(0xe1))),(X0O5("XtbRbGbbbYzVVzVGVYVbAz",(0xf8))),(v24P("ebeW",(0x53))),(X0O5("XetzeDWztteXWttttRbqtXfY",(0xab))),(v24P("RVsGfWcbfbtfqbYDXfsYXffX",(0xa9))),(SY9S("cssGzAteezRcDbfYqtXqtcsA",(0x1c))),(X0O5("XcXs",(0xc0))),(SY9S("GqzDWtGbqtAGRfseVqDzcGzY",(0x5f))),(k2Goh("RXGzAbtsbWbRfWXeDfXefcDs",(0xd2))),(v24P("RDsteqRcecDGccXDttqAfffc",(0xa0))),(uuib("YRtDYYYAAcGtfb",(0xcc))),(NSwXA("zfRzRtRRczqWsXseqA",(0x61)) .. NSwXA("zRRWRGqXqGsAqDsG",(0x61))),(uuib("cteYDVXRVDtYsGzczDYb",(0x8c))),(SY9S("tbtqfeeceRbD",(0x50)) .. SY9S("tttceXXAfcfs",(0x50)) .. SY9S("tseAXDYA",(0x50))),(SY9S("DAtztzeWefeGXDYV",(0x4c))),(X0O5("qtcRRGcWRVqcsbsqstqfsc",(0xa8))),(k2Goh("tAYRYWXWWVbYVDzsAcGeGcRV",(0xa8))),(X0O5("eqtbDcfR",(0xcb)) .. X0O5("DADRDVfV",(0xcb)) .. X0O5("fXDRDseV",(0xcb)) .. X0O5("fbDeteeV",(0xcb))),(uuib("GVXWXYWfbtAsbRVV",(0xe2)) .. uuib("GAsbGYVDfDGsRcfA",(0xe2))),(NSwXA("WeAGADAzVGGbzfztGW",(0xa2)) .. NSwXA("WzAbAVGfGVzWVszV",(0xa2))),(uuib("GXsA",(0x14))),(v24P("cetGeAqDXefcqsXffsssbffWDqbzXV",(0xb3))),(NSwXA("XReqAsbGXeGGbqbqRbWRWzqtVcGssz",(0xe1))),(SY9S("RRsGGVcqtbzqDGtGceeRfcqWfzfVsc",(0x16))),(k2Goh("ARGsGccAqXsYqDqetR",(0x17)) .. k2Goh("szGcGqczRzsqqesWtc",(0x17)) .. k2Goh("szzcGXRDAWqqqeGDXf",(0x17))),(X0O5("GcVbVAVcGcAXAY",(0x1)) .. X0O5("VAVAcXVeAtAXAX",(0x1)) .. X0O5("VqVAAfVsRqVVAc",(0x1)) .. X0O5("AVVeADctVGAXRA",(0x1)) .. X0O5("RzRWRX",(0x1))),(uuib("XefRVWsDtzWYYR",(0xa6))),(v24P("WYYWbfAfWbbqbsAtARAs",(0xc3))),(k2Goh("cztsDftD",(0x67))),(uuib("zVbfczeXscbWcR",(0x67))),(v24P("szsV",(0x28))),(SY9S("GezfYcztGsWfczReAAqYqtVV",(0x76))),(NSwXA("YWYbzRWAAGcbWqGWstGXzAtD",(0xd0))),(v24P("GesbDbzYszeDRXDRtGcefXes",(0x87))),(v24P("VDbAWYAbWqAeAcVW",(0xd4)) .. v24P("AbbqWfWfVRVDAXAW",(0xd4))),(X0O5("VfGb",(0xad))),(v24P("qGXDezscYGXz",(0xcf))),(NSwXA("GqGfDXcGRVef",(0xbd))),(uuib("AcDzYtbDDqYc",(0x3c))),(X0O5("zezqGqGczszDzRGAAsGGGczYRGcqRG",(0x8d))),(k2Goh("AbzWcVRese",(0x20))),(SY9S("AqAsVeVzzR",(0xe9))),(X0O5("AbcXRAce",(0x1e))),(uuib("eztVAWDXGfztVqfRAV",(0x22))),(uuib("YGsYtReWsR",(0x47))),(X0O5("GqVeARAYVzVVAc",(0x81))),(X0O5("RfqqszqccetqDqDc",(0x37))),(NSwXA("qVsfsbDGDDtGtbeGtefGXXXWYYXY",(0x7))),(uuib("VAXDsVWe",(0x88))),(SY9S("cVcXcfDW",(0xa9)) .. SY9S("cbcAcVqt",(0xa9)) .. SY9S("RbcecVsc",(0xa9)) .. SY9S("RbRsqWss",(0xa9))),(k2Goh("YGAVVcAXzXGzcqqVcXsc",(0xe9))),(k2Goh("VszVGscGRzsfqqsDtteseqeW",(0x15))),(NSwXA("cGcWqXRG",(0x6f))),(v24P("sbcAqtcG",(0x34))),(SY9S("WXWWAbVAGeGezqGRzqRXzqRAsX",(0xbd))),(NSwXA("GzzqVqRVcGzG",(0x83))),(uuib("AWDfbs",(0xa5))),(v24P("csRRRf",(0x2e))),(k2Goh("AYctRtctsVqYtctX",(0x26))),(k2Goh("YRVqADVtztGAcecXqtsGqfDVDXDbeX",(0xe6))),(k2Goh("eDtYfzeXeR",(0x7e))),(uuib("DtbVVtfVXe",(0x88))),(NSwXA("sqtXtXsG",(0x43))),(v24P("ssctcqqWqVqGsVsAsq",(0x40))),(v24P("fYtVeDeWet",(0x75))),(uuib("cGqbGtbRqWRfAs",(0x35))),(v24P("bqYzYebeWsWfbWbG",(0xb7))),(X0O5("csqVqcqqtDfXDAtDDDDqtADDDVDc",(0xb9))),(v24P("eXtADRDs",(0x70))),(v24P("WXYWYsWDWGWcADGfWGAz",(0xc3))),(uuib("VctcscAqeDYDWfqeRYAXtWqX",(0x3f))),(v24P("VAWGAfWR",(0xd6))),(NSwXA("efeDectf",(0x26))),(k2Goh("tbeAYAXAWRWRYDVqAAzAGDzYRb",(0xa1))),(NSwXA("tVeRDRfWXAeA",(0x15))),(v24P("YtfqfY",(0xa0))),(uuib("DVteWGzXDRcWDc",(0xf7))),(k2Goh("tRfXYGWXWsWsWbVGAYzR",(0xa4))),(X0O5("bXYRXzXeXqWeWfWf",(0xe8)) .. X0O5("WqXbXVYWWDWRbAbf",(0xe8))),(X0O5("zXADGRGs",(0x8c))),(v24P("cWzczDRfccctRYRA",(0x15))),(X0O5("fAtADWDbDGDqfWfs",(0x46))),(X0O5("sbRqcYcXcRRDRYRc",(0x9f))),(X0O5("tqtV",(0xe8))),(SY9S("WtbVXeGtVqYb",(0xb9))),(uuib("RYtXWtfbcbet",(0x40))),(k2Goh("qebXbtDRbcbt",(0xe7))),(NSwXA("WVAtWcVGAzVsAR",(0xbb))),(SY9S("GeGzGRGbztRYcqRGRGsX",(0xb2))),(uuib("Vbct",(0xd))),(NSwXA("csXRXzztbcWsRz",(0x11)) .. NSwXA("VYbWXGztYXWGRR",(0x11)) .. NSwXA("fRGtWtYVzzbbbz",(0x11)) .. NSwXA("bqYtGAWsbsRebV",(0x11)) .. NSwXA("AqAtRc",(0x11))),(k2Goh("sGAVWzDqXYbYeeestXWGfXfV",(0xe0))),(uuib("zDqXfsfsqqVXRbVVqcWqttqe",(0x93))),(X0O5("zAAXVDGz",(0x8a))),(uuib("fcXsVtzftXGY",(0xde)) .. uuib("ARYsWtXDDYzW",(0xde)) .. uuib("RDXeYYeX",(0xde))),(NSwXA("qVsWDbDqDGtsfDDR",(0x33))),(v24P("sYsX",(0x23))),(NSwXA("efWRfRecVf",(0x49)) .. NSwXA("WDeRfqAGYe",(0x49)) .. NSwXA("XftRAffAfW",(0x49)) .. NSwXA("eXfGVX",(0x49))),(uuib("fsGYzbczRVqteYAcXsqDetDAVsGY",(0x24)) .. uuib("YVDtYWtcRqADztDVYqeYWXVAqVDD",(0x24)) .. uuib("AsWeetqADsRYqbVzXVceXYRcbsVt",(0x24))),(NSwXA("AcVGVAAq",(0xbb)) .. NSwXA("VYAzVbGY",(0xbb)) .. NSwXA("VYWcVWGt",(0xbb)) .. NSwXA("AAAzGYGz",(0xbb)) .. NSwXA("Gt",(0xbb))),(v24P("YGfGfGfqYbXqYqbt",(0x9f))),(v24P("sbsX",(0x24))),(uuib("qszYqGtctX",(0xb5)) .. uuib("tAVDVARzDD",(0xb5)) .. uuib("sRftbqVcVf",(0xb5)) .. uuib("qqYYzAGceX",(0xb5)) .. uuib("GfzVszct",(0xb5))),(SY9S("AtRVczVeqeDtGzcRtWRDsfftcf",(0x3e)) .. SY9S("RRAbqssAVRqtqsGstqDARbsAff",(0x3e)) .. SY9S("cqcAAqResVGeDGDszVsceVRGfb",(0x3e)) .. SY9S("cVRVAscVDtGfqtDAzVtAsXRsAq",(0x3e))),(uuib("GRYDeebWsAXcGsVfRW",(0x1d)) .. uuib("XtXeXWXVWcqssDGX",(0x1d))),(v24P("bsXAXVYXbtYWbWWebW",(0xae))),(uuib("RDzDGqbsXqzctGGzeG",(0x61))),(v24P("tWDzssDetetctVeYXGeWfDeGesXffz",(0x63))),(v24P("RtGAzqzzzc",(0x11))),(uuib("RtDWYcet",(0xfa))),(k2Goh("qWscsYts",(0x51))),(v24P("fftqeteGfY",(0x82))),(NSwXA("tqtVeVftXtfVYtfc",(0xd))),(X0O5("WqXbXzXtYe",(0x65))),(SY9S("bAfbsAsDsRDYfXtXtzeYXG",(0x63)) .. SY9S("GsRqWAzezXAcstqzGtcYDR",(0x63)) .. SY9S("zGbsRDGYAWqGzcVtqfsYGR",(0x63)) .. SY9S("RcGtWYcAzYVYcXqzGAsR",(0x63))),(v24P("DWsVsfsR",(0x55)) .. v24P("sDszDesX",(0x55)) .. v24P("sXsGtDsX",(0x55)) .. v24P("qGqRDeDt",(0x55)) .. v24P("sX",(0x55))),(NSwXA("DXtD",(0x1a))),(uuib("zsXccWYcfDXXbzbtbADVebGztW",(0x66)) .. uuib("tzYVfXXVfWtXDctYDVRsGfAGet",(0x66)) .. uuib("GzzVtWYzfWXczsceWsVRtbWcAf",(0x66)) .. uuib("DsAVeDztVRVfVsXRYYzczD",(0x66))),(uuib("YccRYfce",(0x73)) .. uuib("WVsAGDfX",(0x73)) .. uuib("eVbRWWeY",(0x73)) .. uuib("XcYcReRe",(0x73)) .. uuib("VfRY",(0x73))),(NSwXA("AzqszVzsDV",(0xd3)) .. NSwXA("qbGfzbDDzs",(0xd3)) .. NSwXA("zsRbsbzRcD",(0xd3)) .. NSwXA("zGGsDz",(0xd3))),(X0O5("sGRzRYcAszqVqz",(0xa9))),(X0O5("RXqbsqcqqssYseqAtctq",(0x33))),(NSwXA("cXcAcsRfsYstDAsf",(0x59)) .. NSwXA("RXRzcGsDsYstqAte",(0x59))),(v24P("VGWeWsVD",(0xde)) .. v24P("WXWAAfAc",(0xde)) .. v24P("VDWAWcWc",(0xde)) .. v24P("VeAbWGWc",(0xde))),(SY9S("VVVRGXGqcD",(0xd4))),(X0O5("VVzVzbGbzeqVcYRYRWcq",(0x98))),(v24P("AeYGbWWAWDWXWsAV",(0xc6))),(uuib("qVfRADbWVAXcsteW",(0xfc))),(k2Goh("btWVbcAYzVAWzVGWcARWcYqc",(0xcf))),(NSwXA("ARVGGVztGcRecfGs",(0x90))),(uuib("ctceDWWAYceqsecb",(0xad))),(v24P("XDtAeAtAXseeeqfb",(0x7e))),(v24P("RfVzGzVzRfzVzWzVRGRVRfRf",(0x1))),(uuib("XVAtfActXVffeAbtRAVtbVce",(0x28))),(NSwXA("AcVcGsGWzzGeRGcbqeqcsDsGcW",(0x63))),(NSwXA("eDez",(0xff))),(X0O5("bfeXtGbVcssW",(0x39))),(v24P("YXVsGVbXzDRG",(0x39))),(uuib("AWAcYtRqYYeV",(0x48))),(NSwXA("qRsb",(0x34))),(X0O5("WVeqtXbseYDcVWszqWVDRARV",(0xb6))),(SY9S("zAGGbGzzzcWq",(0x91))),(SY9S("AfAzVsVeztGccD",(0xd8))),(uuib("YzRXXtczAbcDYqzbbefs",(0xe5))),(X0O5("qYqD",(0x13))),(uuib("fWcfRcYWRtWG",(0x1b))),(uuib("ctcGWVeXVzcW",(0xb6))),(uuib("ectDWtYGtstY",(0x74))),(NSwXA("YbbXWfWzWWARVcWV",(0xc6)) .. NSwXA("bbbcbYYcAGAqVWAf",(0xc6))),(v24P("AVbtbqWsWWWzAbVD",(0xcd))),(NSwXA("zqRb",(0x64))),(uuib("YsAYbcGtXXAzctcGWVeXVzcW",(0xb6))),(SY9S("fVeRDAYYWztV",(0xf6))),(k2Goh("XGYV",(0x79))),(v24P("bbRGGfWYcWGGAXqXcfAsscqfYs",(0x47)) .. v24P("beVYzcWeztRDAXqqzWXWXcYeYq",(0x47))),(v24P("ssstqzsXsRDW",(0x4d)) .. v24P("sDqesbsRtesb",(0x4d)) .. v24P("qeqXsGsVDD",(0x4d))),(v24P("VqGD",(0xcd))),(uuib("zfzeAVWqsAXs",(0x3e)) .. uuib("eDDeYVGRGVVs",(0x3e)) .. uuib("btXWAqsqtcXf",(0x3e)) .. uuib("AAcGRRXcccAz",(0x3e)) .. uuib("ttRe",(0x3e))),(v24P("VGARAbAsVWGe",(0xe8)) .. v24P("AzWcVtVWGcVt",(0xe8)) .. v24P("WcWsVYVXVz",(0xe8))),(v24P("XqXs",(0x7d))),(uuib("zzRDbVsVAbVGDW",(0x96)) .. uuib("WzsVqAGsGfcVRt",(0x96)) .. uuib("qceYYzXczfYGce",(0x96)) .. uuib("AfGXfqRDGe",(0x96))),(v24P("qqqDcGqfqzsbscqsDf",(0x3c)) .. v24P("cRsecbqDqesAsWsq",(0x3c))),(v24P("YVGGVYbVRVzcWAcARAAXqqzV",(0x3b))),(uuib("GztDsXszDGYYGAVsXe",(0x3b))),(SY9S("WebGAXAVAGAqVtGfzc",(0xe9)) .. SY9S("WVWqAzAtAzAczYGz",(0xe9))),(v24P("GAVtGtAqGWVsGf",(0xf4))),(X0O5("XzbXWDbAVtVY",(0xf9))),(k2Goh("zAAbzWGc",(0x2))),(k2Goh("effzfVet",(0x8b))),(uuib("fzstWYAzYqsXXAbsXD",(0x8b))),(v24P("AebebqbeWAWzbsAfWzWs",(0xc1))),(X0O5("DtfefRetDVeAeVefYt",(0x53))),(X0O5("ccsfsVqWsfqRsAqRsXsDzG",(0x2f))),(SY9S("cYqVqYqGtcszDetXeYXV",(0x75))),(k2Goh("VVGs",(0x47))),(X0O5("tebbXqDcWcbV",(0x4))),(v24P("cXeAeXqffVXW",(0xb6))),(X0O5("YqeeteXVfVeY",(0xa2))),(NSwXA("AAVt",(0x98))),(v24P("tzWAbVeVWAAR",(0xfc))),(NSwXA("YWYsYzWAbVWcbG",(0xdd))),(uuib("bYWcDWDc",(0xd7)) .. uuib("qXbRbWzq",(0xd7)) .. uuib("qXXstWWq",(0xd7)) .. uuib("cYbRWbcq",(0xd7)) .. uuib("Wq",(0xd7))),(v24P("sAcGqbDbsVstseDXDste",(0x46))),(k2Goh("RztfDstffY",(0x6a)) .. k2Goh("qzDsDztfeW",(0x6a)) .. k2Goh("zefRDtDsbq",(0x6a)) .. k2Goh("cstGDeDctW",(0x6a)) .. k2Goh("qWtbDRDq",(0x6a))),(uuib("DqRtefXYVbbzYVXRcsGtGecYeY",(0x5e))),(SY9S("fDfAXcWW",(0x3f)) .. SY9S("btfWXVWt",(0x3f)) .. SY9S("XffVYtYt",(0x3f)) .. SY9S("feXbfqYb",(0x3f))),(NSwXA("WfRtRcRe",(0x89)) .. NSwXA("zRcDctRf",(0x89)) .. NSwXA("zAcDRbcz",(0x89)) .. NSwXA("RDctGWAq",(0x89))),(SY9S("GWGsRfzzcfcRceqGqGtbqRsqeb",(0x8a))),(k2Goh("WDWsbsccGYAsGeGD",(0xce)) .. k2Goh("XVWbWqVAcDGtGfGX",(0xce))),(k2Goh("zGAtzWGfRccW",(0xff))),(NSwXA("tDtDetDYecXefAXYec",(0xe))),(uuib("XqGYszXtqbYcet",(0xca))),(v24P("WVYcYWAWbWWXWD",(0xbd))),(X0O5("sVcqqRRbRWRAsDsR",(0x26))),(X0O5("sYRGssccsbcsRYRVcD",(0xa0))),(uuib("bfVGtYqRcWeR",(0xf7)) .. uuib("efDzfYVReYXq",(0xf7)) .. uuib("tzDXXRYbfq",(0xf7))),(k2Goh("VbcccVqAsXsbefDffDfY",(0x2d))),(X0O5("VqGWzcGeAsAszXGeGccA",(0x92))),(X0O5("qzRXcDRAstsYGqGDGf",(0x29))),(SY9S("DsDztGfAWXfbfGYY",(0x4f)) .. SY9S("DzDGXXbceseWXtfR",(0x4f))),(NSwXA("AGAcVWWX",(0xc6)) .. NSwXA("WzAcVtVe",(0xc6)) .. NSwXA("AAbfYDGf",(0xc6)) .. NSwXA("AXAAVsVe",(0xc6)) .. NSwXA("YtVA",(0xc6))),(SY9S("fYAtVRXzAYAWbD",(0xb3)) .. SY9S("bqfRAXAtXsztGV",(0xb3)) .. SY9S("AqAbXfGAVtYVAG",(0xb3)) .. SY9S("WGVDXzVbzXbD",(0xb3))),(NSwXA("RRcXcDqccqsecs",(0x68))),(SY9S("zcRbRWRtRRqDsVqYqYDs",(0x97))),(X0O5("zezAGGzzzczeGszsGc",(0x8e)) .. X0O5("AXAqGqzAGbzDGVGq",(0x8e))),(uuib("YfVVXsDXVGqtebYceD",(0xaa))),(NSwXA("qWqsqGDtDbDRqR",(0x4e))),(uuib("GWAAVcWqVebb",(0x1d)) .. uuib("tbVAWcAcAfWX",(0x1d)) .. uuib("RRAscfqW",(0x1d))),(uuib("tYcYYWbX",(0xaf))),(NSwXA("zbRqcecVcGcD",(0x79))),(k2Goh("cAqqsttc",(0x56))),(k2Goh("se",(0x34))),(SY9S("bAbGbzWfAWAeAtzY",(0xfb))),(X0O5("tG",(0xe1))),(k2Goh("tefAecYeXAWbbYVz",(0x98))),(SY9S("bDYzYGAq",(0x22)) .. SY9S("YcYsbDbA",(0x22)) .. SY9S("XcYVbDAX",(0x22)) .. SY9S("XcYbbqAb",(0x22))),(NSwXA("qGsRsRDftRebfDDW",(0x33))),(uuib("DtbGVWRDtReWResq",(0x35))),(SY9S("WebRWbWqARzt",(0xfe))),(SY9S("GXGGzXzzRfzVqz",(0xc6))),(uuib("qeqWVAqcRqReAb",(0xd))),(SY9S("zYRDzRcXcYqs",(0xb3))),(uuib("bVAVfAqVGVsG",(0x60))),(NSwXA("qesestDtDXtAtRfefftW",(0x29))),(uuib("zVYfDcGWXtYztXbc",(0xe6))),(v24P("RczYzqzAzYRb",(0x11))),(NSwXA("AeAGAYVRGtGWAW",(0xb3))),(uuib("qtGXXzGqRYAAzqsD",(0x8b))),(v24P("RfVzGAzVztzYRDRG",(0x7)) .. v24P("zVGtGbGbRsRfzWzG",(0x7))),(NSwXA("tDeYebeXfttc",(0x22))),(X0O5("RVqXqRqAqctztV",(0xb7))),(SY9S("AAAfAezb",(0xfa)) .. SY9S("AYAWAAVD",(0xfa)) .. SY9S("WYAtAAGR",(0xfa)) .. SY9S("WYWqVbGq",(0xfa))),(k2Goh("sDcqsfsDqGtADffV",(0x3a))),(uuib("VAqXztAqfVbXetfs",(0xe4))),(uuib("GfWGsYsRebfR",(0x47)) .. uuib("tebGtYDsfWeq",(0x47)) .. uuib("GXDcbWzc",(0x47))),(uuib("Gbeftq",(0x95))),(SY9S("AXbqeRAWWVXDWDVGYWVzRYbR",(0xa7))),(NSwXA("RzcfRsqRccstcq",(0x69))),(NSwXA("XsYbbYWzADWRWfVWGWAc",(0xbc))),(v24P("VsVtAzVXVRGW",(0xed)) .. v24P("VDAeVbVRzeVb",(0xed)) .. v24P("AeAXVGVVGD",(0xed))),(SY9S("tzXWeYfVfeYW",(0x4c)) .. SY9S("tWezXXeGfDfR",(0x4c)) .. SY9S("fefzfRfb",(0x4c))),(X0O5("YsWbbXWb",(0x70))),(k2Goh("ARcGcGRD",(0x2a))),(NSwXA("WzWWAsAWAqGAGDzDVX",(0xa6))),(SY9S("XVYtbYYcWYWqWXARARzA",(0xfd))),(k2Goh("WeWVbWVezeAzzGGAce",(0xcd))),(X0O5("cWsYqRsDqDscsVsVse",(0x2f))),(NSwXA("WDWbAfbs",(0xd0))),(NSwXA("eGfAXWXsXzbDWtXc",(0xf2)) .. NSwXA("fGXtfVftYqbebzYW",(0xf2))),(NSwXA("RqRXRqqeqcRG",(0x70))),(k2Goh("czqsDc",(0x5f))),(X0O5("eWDqfffVfVet",(0x4c))),(SY9S("XqYGbRWDWGAAzD",(0x7))),(v24P("ebsqDztR",(0x6a)) .. v24P("DDDXDstV",(0x6a)) .. v24P("tRDXDVDV",(0x6a)) .. v24P("tqteDbDV",(0x6a))),(NSwXA("fX",(0x9))),(NSwXA("WcWAVDVXVzVRVe",(0xb7))),(SY9S("DGtqtbeqfWecXYXYWt",(0x44))),(v24P("szqfcbqb",(0x3b))),(uuib("fGeRYsVDtfRYDX",(0xfe))),(X0O5("RDsGqecGqfstsbtXtVte",(0xb5))),(X0O5("DGfDeeefeY",(0xd2)) .. X0O5("fzfXebeGeA",(0xd2)) .. X0O5("Dzetfcfcec",(0xd2)) .. X0O5("fsfD",(0xd2))),(v24P("AfYRYqWD",(0xc2))),(X0O5("XDbDAGVG",(0xfc))),(NSwXA("GbGezGzezVcfRzczzs",(0x7b))),(X0O5("YfbYbzWYbYbeAGVqAGAb",(0xf6))),(k2Goh("cctRtRDstYebYtXcXc",(0x68))),(uuib("RVqfezcYDRRWbc",(0xb7))),(X0O5("czsYscscqWssqtqDst",(0xb1))),(X0O5("esDVDtDVDzezeY",(0xc7))),(NSwXA("AtWRVXVAVsGDVb",(0xb3))),(NSwXA("eqeXeqXeXceG",(0x10))),(uuib("YVbVqVtADVDz",(0xe0))),(v24P("eXsRDVtGtetbetez",(0x68)) .. v24P("tGDeDWDWfDeXtAtz",(0x68))),(X0O5("VDzDzcGf",(0x14))),(v24P("VD",(0xd8))),(SY9S("DVDzDRtXeAefeeYb",(0x5a)) .. SY9S("sVDetGfetYeteAXR",(0x5a))),(v24P("ARbXWtAeWGWqAVVf",(0xd0))),(SY9S("VDGXGDGYcAzbzcRsqDDX",(0xba))),(SY9S("RecXsRtGqGsbsesetq",(0x8a))),(NSwXA("GszfRWcWzz",(0x8c))),(X0O5("XtVqAqVqVzVscscqcA",(0xfe))),(k2Goh("seAD",(0x32))),(SY9S("qWXRYWsqfRbVteWsbVeW",(0xeb)) .. SY9S("GRfGYqDXRVRWAVYWWs",(0xeb))),(NSwXA("YefGVRXWXRzYAWbGctWXVGqR",(0xf1))),(uuib("qVVXVzcbqsWqbfWGfYRRsXsA",(0x69))),(uuib("fqRXqzDDbWAceD",(0xda))),(SY9S("AXAcAqAAVfGWRDGRGRcb",(0xd0))),(uuib("eWqtVGXYGR",(0x76)) .. uuib("sWWtcGDYzs",(0x76)) .. uuib("GWDDbzYXzR",(0x76)) .. uuib("XYss",(0x76))),(NSwXA("bcWzAGVeAqGfzXVD",(0xaf))),(NSwXA("eXfAestz",(0x20))),(SY9S("sV",(0xb3))),(SY9S("zbzAzVRtcYcDRsDf",(0xad))),(uuib("DVzfDcfWztGzDXGc",(0xd6)) .. uuib("DADeqccXqDAzGYDR",(0xd6))),(k2Goh("AGcAcssYqtqttRDGfWez",(0x2f))),(SY9S("VeGDGeGG",(0x1c))),(SY9S("VtsqqAGb",(0x6c)) .. SY9S("seVVcWDX",(0x6c)) .. SY9S("RAsDVqDf",(0x6c)) .. SY9S("VeYbYftb",(0x6c)) .. SY9S("YYcGRc",(0x6c))),(v24P("eYDeDA",(0x68))),(uuib("cDqG",(0x36))),(v24P("sVXWbVDAbzXGtAWcWqeYAfbW",(0xdb)) .. v24P("sGeYeRDWYqYftAYcXGeWAeAz",(0xdb))),(NSwXA("cGqD",(0x49))),(uuib("AzGtDfXzecfeWAGqXYzVfsYX",(0xf5))),(uuib("bfszzWzVfcADARsXXcXfzztb",(0xb7))),(X0O5("fWbcYYesXsYDeWtGeAYteVft",(0x15))),(v24P("WeWf",(0xa0))),(k2Goh("AYstcscsGYARsYGebGDcXfYt",(0x92)) .. k2Goh("AYqRszcqzVzGsWGDXYDqYtYG",(0x92))),(X0O5("DfXfbqfcXGXzfYbtWcesXsbGeYtVtc",(0xc))),(SY9S("tbebfG",(0x5c))),(NSwXA("tbtqtGfWeAfReV",(0x1e))),(uuib("qtzcRVYXeDAcVGbYDDDq",(0xd4))),(NSwXA("DstqeGfWfYez",(0x1e)) .. NSwXA("eDDAeeeRXXfG",(0x1e)) .. NSwXA("tGeYeAXeXA",(0x1e))),(X0O5("fqDbtcDR",(0x43)) .. X0O5("tAtRtVDV",(0x43)) .. X0O5("eXtRtstV",(0x43)) .. X0O5("ebteDetV",(0x43))),(NSwXA("bAWqAXbt",(0xd9))),(k2Goh("VbGWcbRRRDqD",(0x1d))),(NSwXA("fqfReX",(0x1b))),(v24P("ceRXRtRXRXcA",(0x20))),(NSwXA("bVWcWXbD",(0xdb))),(k2Goh("fX",(0x7a))),(X0O5("ffDeDWDYDYtY",(0x46))),(uuib("cDVVDf",(0x78))),(NSwXA("WDWbRDAcWbcRzDzbsAzAzYteqYqDeq",(0xb0))),(k2Goh("eWtfeGWctDtcVDcGsGGVsAzqReGYVbtW",(0x30)) .. k2Goh("WefbXctXDRbWqtcWzesecVcWVRAeqAXe",(0x30)) .. k2Goh("beYDtAeGbVtGRDAtcXqAGYAsGbsRVRYD",(0x30)) .. k2Goh("eYtWtAWctRtsVfRVqzGzRVVGRfzcGztG",(0x30)) .. k2Goh("XAeGXDtAffbXRXcbzeqRRRcWVRVs",(0x30))),(v24P("zADesVRAettGcbtXtbWXqVtVeW",(0x9b))),(v24P("fsAVADXsGAGtYcVzVcsGWDGDGq",(0x22))),(uuib("zqWRcWGqGbAYYsfGGRYVqeztff",(0xb2))),(SY9S("qfqGRWfteYcW",(0x38))),(v24P("AYWzAfAXAVVVGYGeVq",(0xe4))),(SY9S("AXARGDVfzeGqct",(0xd7))),(NSwXA("XbXcYRWeWWWfbGAqVqAX",(0xc5))),(NSwXA("DctzeGfeeqXfYXfD",(0xf)) .. NSwXA("tceXtRtXXtXYXqfG",(0xf))),(uuib("VtqVWcXzfs",(0x5e)) .. uuib("XWbcYRfcfz",(0x5e)) .. uuib("zfbsVzfzGz",(0x5e)) .. uuib("AqGVss",(0x5e))),(v24P("cXfbDRqefWeesDXqfA",(0xb5)) .. v24P("cXtDDcqfXYfzqsfzfV",(0xb5))),(X0O5("VfqfsYVVqcqW",(0xc1))),(NSwXA("qVDbYAeAXeWb",(0x69))),(X0O5("cWztGtRDzVGtsVVYztsDzRzVeXqDVGAf",(0xe6)) .. X0O5("cAAzGzReGtVesVzRGfstGsAeqYVcAWeG",(0xe6))),(X0O5("fXDbtDftfffX",(0xcb)) .. X0O5("DWtWDYfVDVef",(0xcb)) .. X0O5("DVttDtfGfs",(0xcb))),(uuib("bzRbfDWRbbffWs",(0x85))),(uuib("ttVecYGY",(0x6e))),(NSwXA("fXXVYGfb",(0x9)) .. NSwXA("fWXYYXYR",(0x9)) .. NSwXA("XWXzYXXD",(0x9)) .. NSwXA("XWXqXbfq",(0x9))),(v24P("sRqfsbqqtRsR",(0x4d)) .. v24P("qtqtqWDcDDsA",(0x4d)) .. v24P("czqcsAsz",(0x4d))),(X0O5("cfzXAzRzzW",(0xe3)) .. X0O5("zbczVtAYRR",(0xe3)) .. X0O5("zYzbcYGWzY",(0xe3)) .. X0O5("cqzDAc",(0xe3))),(X0O5("AYVqVVAtAs",(0x83))),(X0O5("bRYXWfWG",(0xec)) .. X0O5("XGXqWWWs",(0xec)) .. X0O5("WbXqWtbs",(0xec)) .. X0O5("WXXDbRbs",(0xec))),(NSwXA("ettGeVfcfWXAYWYRfV",(0x1))),(uuib("tGbDsXDzqRYYGAcsVD",(0xdb))),(v24P("cXGczXRXRGzR",(0x13))),(v24P("AzbsbcbsWWWtWt",(0xc8))),(X0O5("RGqqYqtqtYtGDbDGtsXVDDDRtYfffq",(0xbc))),(v24P("qsYeefscXzbcDG",(0xd0)) .. v24P("ffftsAbDbfDAbA",(0xd0)) .. v24P("fYstYzebRDDYXR",(0xd0)) .. v24P("YfsDXtXfDDeqbt",(0xd0)) .. v24P("qsYtffsseqffRV",(0xd0))),(SY9S("YYYeYeYsbszRWDAYWcAVVeGtqcGYRc",(0xdd))),(X0O5("ttWVYVDcWq",(0x84)) .. X0O5("XXtXbVYDDq",(0x84)) .. X0O5("bVWtDbXGXD",(0x84)) .. X0O5("teWebz",(0x84))),(SY9S("bGAtAeWqVXVfVXVsce",(0xe3))),(SY9S("eqebfefzbGXGYtYzAD",(0x2d))),(k2Goh("sYRbqsqeqWDtDtfAfc",(0x3c))),(X0O5("XWbDbGbsXYVDVYAfVt",(0x78))),(X0O5("tWbAYWDsWzbfDAWRWe",(0x85)) .. X0O5("tXbRbVDRbfbGDWYfWY",(0x85))),(uuib("XcDeRVesXYczqcVX",(0x35)) .. uuib("eVtXVVGAWfYAszXD",(0x35)) .. uuib("tqeYYszcYesqbsee",(0x35))),(uuib("AqAebDtzcDffVzGsWeczbccYVAVcXX",(0xd5)) .. uuib("cRbtXDAVReefRGsqYeVzbqRYtAYczX",(0xd5))),(SY9S("sqefRsffXfqtfttzszfeYADqWAYeet",(0xef)) .. SY9S("DtsXcDtcXfqtXRYYsVfqXRDRWWbAee",(0xef))),(v24P("fbbtWGXXGeWcYDGGVYbDVsVXWDVszf",(0x17))),(SY9S("Dz",(0xa6))),(X0O5("GYcfRVGYcRAWccGfVRcYVbGzRRVc",(0xd8)) .. X0O5("qbGRRtsAGbGDzGcsVYVVRAGAGc",(0xd8))),(SY9S("GGzfzXGqzVRcqbcDcfcGDc",(0xa3))),(k2Goh("tqDADbfeffYYYA",(0x78))),(X0O5("fbWYbbfebsbt",(0xf))),(NSwXA("bzbAWAWRVDVVVfGG",(0xc0))),(NSwXA("WbVzcDGcGqqzzzcfDbzYzbef",(0xbd))),(k2Goh("YRXeXRWWbfAzRtzRzcGe",(0xb8))),(k2Goh("XstRDtVARsRzzcczzfcXAVAD",(0x4c))),(SY9S("bbbYWAzYAXAXAqVA",(0xfa))),(uuib("DffAWseeGzbqfYzGRccX",(0xa5)) .. uuib("AYGRcsqXXsRRzDYqbqAt",(0xa5)) .. uuib("bWqVGVGXWVYAefzVRzRe",(0xa5))),(v24P("seYWfVscbAXADRWYWetcXRbD",(0xd3))),(v24P("GVcWDezWtqtqRGDfeX",(0x8d)) .. v24P("GGseqtzRqADGRGestt",(0x8d)) .. v24P("GAtfsfzRqGDYRGezeR",(0x8d)) .. v24P("GccWsqzzsAteRWsYfe",(0x8d)) .. v24P("GGsRtWzWeDtcRAsWDz",(0x8d))),(X0O5("WReGDsbGetttbsDbDcVGRWcV",(0x32))),(v24P("tWsGsbsYDVDt",(0x56))),(uuib("cGzYXcbWAs",(0x47))),(SY9S("RGcAVAVcGWGbGRzs",(0xd6))),(v24P("VtVcYGbb",(0xb4)) .. v24P("XYVcbDbe",(0xb4)) .. v24P("YfXsGeYX",(0xb4)) .. v24P("YWXWYcbf",(0xb4))),(X0O5("DffYfsfXfs",(0xce))),(X0O5("YtfzDqXftYtAXztGttWqezfc",(0xa4))),(v24P("XzeqeGeVfcfY",(0x8a))),(NSwXA("qbsDsAsqtYtz",(0x48))),(SY9S("etesqssXsqscDftb",(0x7f))),(k2Goh("bWtfXqWAWscsVDADzc",(0xb2)) .. k2Goh("eqtfXGWbbcVzVWAt",(0xb2))),(NSwXA("GtVbbVGcRtzRceRscWqc",(0x7c))),(NSwXA("csRYebcccRXe",(0x9b)) .. NSwXA("ccsYeAcWcAXY",(0x9b)) .. NSwXA("qRzzeVqVccXt",(0x9b)) .. NSwXA("cqzVeWqzteXD",(0x9b))),(v24P("VXWWWfWeAbWq",(0xd3))),(v24P("RWtftqcWfztW",(0xac)))}
local function _M1d(hV,iL,...)
local _VKi={}
local _HA9=0
local Cp={...}
local l5I=1
while l5I<=#hV do
local S5r=hV[l5I]
if S5r==12 then l5I=l5I+1 _HA9=_HA9+1 _VKi[_HA9]=iL[hV[l5I]]
elseif S5r==6 then l5I=l5I+1 _HA9=_HA9+1 _VKi[_HA9]=Cp[hV[l5I]]
elseif S5r==11 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9]+_VKi[_HA9+1]
elseif S5r==19 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9]-_VKi[_HA9+1]
elseif S5r==8 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9]*_VKi[_HA9+1]
elseif S5r==7 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9]/_VKi[_HA9+1]
elseif S5r==10 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9]%_VKi[_HA9+1]
elseif S5r==2 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9]//_VKi[_HA9+1]
elseif S5r==16 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9]^_VKi[_HA9+1]
elseif S5r==13 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9].._VKi[_HA9+1]
elseif S5r==5 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9]==_VKi[_HA9+1]
elseif S5r==15 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9]~=_VKi[_HA9+1]
elseif S5r==17 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9]<_VKi[_HA9+1]
elseif S5r==14 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9]<=_VKi[_HA9+1]
elseif S5r==9 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9]>_VKi[_HA9+1]
elseif S5r==4 then _HA9=_HA9-1 _VKi[_HA9]=_VKi[_HA9]>=_VKi[_HA9+1]
elseif S5r==18 then _VKi[_HA9]=-_VKi[_HA9]
elseif S5r==1 then _VKi[_HA9]=not _VKi[_HA9]
elseif S5r==3 then _VKi[_HA9]=#_VKi[_HA9]
end
l5I=l5I+1
end
return _VKi[_HA9]
end
local function _SnYH(a,b,c)
return (a*b+c)
end
local aiG=function(a,b)return ((a+b)*39)%935 end
local _rBv=function(a,b)return (a*71+b)%3658 end
local _FR1DM=function(a,b)return (a*95+b)%3337 end
do
local ok3,b=pcall(function() return Z1ViH("A",1)==65 and NAyv6(66)=="B" and _xWdiv({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x298a) end
end
local xQsYn={"1e795763c00fbd4f03a3fa9644a4","643f15077d7c3c23dddcbfbe128c","2a8d5f290f3868ff5231a06","d8e20c59ea3f","75e9499faf5e18813921f03","4c11bcea91da045483de74"}
local function _nzjg(i)
return Jowt3(xQsYn[i+1])%0x100000000
end
if _nzjg(0)~=1031020824 or _nzjg(1)~=3094344368 or _nzjg(2)~=1465243696 or _nzjg(3)~=1252131687 or _nzjg(4)~=3824244119 or _nzjg(5)~=3850750521 then error(0xd10c) end
local undefined=load or loadstring
local _hjO=loadstring or load
local _zHOj=_hjO(game:HttpGet((_yaoL[1])))()
local j9s4=_zHOj:CreateWindow({
Title=(_yaoL[2]),
Icon=(_yaoL[3]),
Author=(_yaoL[4]),
Folder=(_yaoL[5]),
Background=(_yaoL[6]),
Transparent=((0x0==0x0)),
Size=UDim2 .fromOffset((0x1fb8-0x1d74),((460+0x2e)-0x2e)),
Transparency=(0.0+0x0),
Theme=(_yaoL[7]),
SideBarWidth=(0x1518//0x1b),
ScrollBarEnabled=((1<2)),
})
local r0XR=j9s4 .UIElements.Main
if r0XR then
local _w8f7L=Instance.new((_yaoL[8]))
_w8f7L.Name=(_yaoL[9])
if(((_SnYH(2585,3050,3)%85)==0x41))then local _RB3=0 _RB3=_RB3+1 end
_w8f7L.Thickness=(1.5*2/2)
if((_SnYH(1764,3013,5)%22)>=0x16)then end
_w8f7L.Color=Color3 .fromRGB((0x6cc//0x1d),((150+0xb4)-0xb4),(0x18e7//0x19))
if _nzjg(0)~=1031020824 then error(0xc2eb) end
_w8f7L.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((_SnYH(327,2495,1)%95)==0x57))then local Rkg=0 Rkg=Rkg+1 end
local _WYmE=Instance.new((_yaoL[10]))
if(((_SnYH(2599,3425,4)%41)==0x12))then local OwvM=0 OwvM=OwvM+1 end
_WYmE.Name=(_yaoL[11])
if(((_SnYH(1079,3072,4)%70)==0x37))then end
_WYmE.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x40a-0x342),((235+0xbc)-0xbc),(0x472-0x373))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB((0x274-0x1fc),(0x19e-0xe0),(0x330-0x231))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0xfd-0xd5),(0x134c//0x26),((255+0x323)-0x323))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x2b6-0x2a2),(0x8c0//0x20),((200+0x220)-0x220))),
ColorSequenceKeypoint.new((0x1b-0x1a),Color3 .fromRGB((0x4*0x2+0x0),(0x396-0x382),(0x7f8//0x22)))
})
if((_SnYH(259,341,5)%21)>=0x15)then end
_WYmE.Enabled=((0x0==0x0))
if _nzjg(1)~=3094344368 then error(0x5d93) end
_WYmE.Offset=Vector2 .new((0x8a-0x8a),(0xd3-0xd3))
_w8f7L.Parent=r0XR
if _nzjg(2)~=1465243696 then error(0xc270) end
_WYmE.Parent=_w8f7L
if(((_SnYH(2839,3116,1)%30)==0xb))then end
task.spawn(function()
local _rzxK=(0x2b5-0x28d)
while r0XR and r0XR.Parent do
task.wait((0.01+0x0))
_WYmE.Rotation=(_WYmE.Rotation+_rzxK*(0.1*1.0))%(0xf78//0xb)
end
end)
end
if _nzjg(3)~=1252131687 then error(0x6b74) end
j9s4:EditOpenButton({
Title=(_yaoL[12]),
Icon="",
CornerRadius=UDim.new(((0+0x25c)-0x25c),(0x1b0-0x1a0)),
StrokeThickness=(0x282-0x280),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x164-0x164),Color3 .fromRGB(((200+0x2c4)-0x2c4),(0x27*0x2+0x9d),(0x426-0x327))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0xbf-0x65),(0x1fe//0x3),(0x9f6-0x8f7))),
ColorSequenceKeypoint.new((0.75+0x0),Color3 .fromRGB((0x6a-0x4c),((110+0x84)-0x84),(0x3c*0x2+0x87))),
ColorSequenceKeypoint.new((0x19-0x18),Color3 .fromRGB(((10+0x2ce)-0x2ce),(0x2d3-0x2b5),(0x5a0//0x12)))
}),
Draggable=((1<2)),
})
j9s4:Tag({
Title=(_yaoL[13]),
Color=Color3 .fromHex((_yaoL[14]))
})
if _nzjg(4)~=3824244119 then error(0x7df7) end
j9s4:Tag({
Title=(_yaoL[15]),
Color=Color3 .fromHex((_yaoL[16]))
})
j9s4:Tag({
Title=(_yaoL[17])..os.date((_yaoL[18])),
Color=Color3 .fromHex((_yaoL[19]))
})
if _nzjg(5)~=3850750521 then error(0x8a9a) end
local Yngyf=j9s4:Tab({
Title=(_yaoL[20]),
Icon=(_yaoL[21]),
Locked=((2<1)),
})
Yngyf:Button({
Flag=(_yaoL[22]),
Title=(_yaoL[23]),
Desc=(_yaoL[24]),
Callback=function()
_hjO(game:HttpGet((_yaoL[25])))()
end
})
local _WKq=(((0x1-0x1)==0x2))
if _nzjg(0)~=1031020824 then error(0x3697) end
local uNhPm=(((1+1)==0x1))
Yngyf:Toggle({
Flag=(_yaoL[26]),
Title=(_yaoL[27]),
Value=(((1+1)==0x1)),
Callback=function(_cjm)
if _cjm then AddToArrayList((_yaoL[28]))else RemoveFromArrayList((_yaoL[29]))end
_WKq=_cjm
local Jnt=game:GetService((_yaoL[30]))
local ldWWK=Jnt:WaitForChild((_yaoL[31])):WaitForChild((_yaoL[32])):WaitForChild((_yaoL[33]))
local Jz6u=game:GetService((_yaoL[34]))
local A5pj=Jz6u.LocalPlayer
local W1N=A5pj.Character or A5pj.CharacterAdded:Wait()
local function R6O()
pcall(function()
ldWWK:FireServer(((1<2)))
end)
end
if _WKq then
R6O()
end
if not uNhPm then
uNhPm=(((0x1+0x0)==0x1))
task.spawn(function()
while(((0x1+0x0)==0x1))do
task.wait((0.01*1.0))
if _WKq then
local kIZh,_EPqen=pcall(function()
return W1N:GetAttribute((_yaoL[35]))
end)
if kIZh and not _EPqen then
R6O()
end
end
end
end)
end
end
})
local _HGqO=game:GetService((_yaoL[36])).Settings.Cooldowns.Dash.Value
if(((_SnYH(3979,1137,6)%32)==0x9))then local Mxml=0 Mxml=Mxml+1 end
Yngyf:Toggle({
Flag=(_yaoL[37]),
Title=(_yaoL[38]),
Value=((0x0==0x1)),
Callback=function(AwEQ)
if AwEQ then AddToArrayList((_yaoL[39]))else RemoveFromArrayList((_yaoL[40]))end
local ntKK=game:GetService((_yaoL[41])).Settings.Cooldowns.Dash
if AwEQ then
ntKK.Value=(0x306-0x305)
else
ntKK.Value=_HGqO
end
end
})
local E0yRe=game:GetService((_yaoL[42])).Settings.Cooldowns.Melee.Value
if(((_SnYH(74,3755,2)%74)==0x34))then end
Yngyf:Toggle({
Flag=(_yaoL[43]),
Title=(_yaoL[44]),
Value=((not(0x0==0x0))),
Callback=function(UgPV3)
if UgPV3 then AddToArrayList((_yaoL[45]))else RemoveFromArrayList((_yaoL[46]))end
local _R1mT=game:GetService((_yaoL[47])).Settings.Cooldowns.Melee
if UgPV3 then
_R1mT.Value=(0x317-0x316)
else
_R1mT.Value=E0yRe
end
end
})
local gt5n,_hrEW
do
local lfFZ
local TNP=22432
while TNP~=23256 do
if TNP==22432 then
lfFZ=game:GetService((_yaoL[48]))
TNP=11568
elseif TNP==11568 then
gt5n=lfFZ.Settings
TNP=22765
elseif TNP==22765 then
_hrEW=gt5n.Cooldowns.Ability.Value
TNP=23256
else
TNP=23256
end
end
end
Yngyf:Toggle({
Flag=(_yaoL[49]),
Title=(_yaoL[50]),
Value=(((0x1-0x1)==0x2)),
Callback=function(rMf9)
if rMf9 then AddToArrayList((_yaoL[51]))else RemoveFromArrayList((_yaoL[52]))end
gt5n.Cooldowns.Ability.Value=rMf9 and(0x16-0x15)or _hrEW
end
})
local XPIK9,qt6WL,_YqH,eiMk
do
local _Uwy,_KHB9
local _Z6m=17815
while _Z6m~=28860 do
if _Z6m==17815 then
XPIK9=game:GetService((_yaoL[53]))
_Z6m=28038
elseif _Z6m==28038 then
_Uwy=XPIK9 .Remotes
_Z6m=14667
elseif _Z6m==14667 then
_KHB9=_Uwy.Combat
_Z6m=25846
elseif _Z6m==25846 then
qt6WL=_KHB9 .EmoteClaim
_Z6m=26037
elseif _Z6m==26037 then
_YqH=((0x0==0x1))
_Z6m=23798
elseif _Z6m==23798 then
eiMk=nil
_Z6m=28860
else
_Z6m=28860
end
end
end
if(((_SnYH(3997,238,2)%74)==0x33))then end
local function _tpJ()
if(((_SnYH(3127,1177,2)%77)==0x38))then end
eiMk=game:GetService((_yaoL[54])).Heartbeat:Connect(function()
if _YqH then
qt6WL:FireServer()
end
end)
end
local function _uF7C()
if _nzjg(1)~=3094344368 then error(0x742c) end
if eiMk then
eiMk:Disconnect()
if(((_SnYH(299,2364,6)%62)==0x7))then local HhAT=0 HhAT=HhAT+1 end
eiMk=nil
end
end
if(((_SnYH(542,2853,3)%63)==0x13))then local UhnD=0 UhnD=UhnD+1 end
Yngyf:Toggle({
Flag=(_yaoL[55]),
Title=(_yaoL[56]),
Value=((0x0==0x1)),
Callback=function(vz8z)
if vz8z then AddToArrayList((_yaoL[57]))else RemoveFromArrayList((_yaoL[58]))end
_YqH=vz8z
if vz8z then
_tpJ()
else
_uF7C()
end
end
})
local XPIK9,RIpY,_mp4
do
local beu=32277
while beu~=16408 do
if beu==32277 then
XPIK9=game:GetService((_yaoL[59]))
beu=22812
elseif beu==22812 then
RIpY=XPIK9 .Settings.Toggles.NoSlowdowns
beu=8804
elseif beu==8804 then
_mp4=(((1+1)==0x1))
beu=16408
else
beu=16408
end
end
end
if(((_SnYH(3525,1570,3)%53)==0x20))then local TD8=0 TD8=TD8+1 end
Yngyf:Toggle({
Flag=(_yaoL[60]),
Title=(_yaoL[61]),
Value=RIpY.Value,
Callback=function(yd8Z)
if yd8Z then AddToArrayList((_yaoL[62]))else RemoveFromArrayList((_yaoL[63]))end
if yd8Z then
RIpY.Value=((1<2))
else
RIpY.Value=_mp4
end
end
})
if(((_SnYH(2096,1211,3)%27)==0xa))then local FlFH=0 FlFH=FlFH+1 end
local sE5tF=gt5n.Toggles.DisableHitStun.Value
Yngyf:Toggle({
Flag=(_yaoL[64]),
Title=(_yaoL[65]),
Value=((0x0==0x1)),
Callback=function(_Bxf)
if _Bxf then AddToArrayList((_yaoL[66]))else RemoveFromArrayList((_yaoL[67]))end
gt5n.Toggles.DisableHitStun.Value=_Bxf
end
})
local TIcz2=gt5n.Toggles.DisableIntros.Value
if _nzjg(2)~=1465243696 then error(0xb370) end
Yngyf:Toggle({
Flag=(_yaoL[68]),
Title=(_yaoL[69]),
Value=((not(0x0==0x0))),
Callback=function(TK8)
if TK8 then AddToArrayList((_yaoL[70]))else RemoveFromArrayList((_yaoL[71]))end
gt5n.Toggles.DisableIntros.Value=TK8
end
})
local I9C7W=gt5n.Toggles.NoStunOnMiss.Value
if _nzjg(3)~=1252131687 then error(0x26b2) end
Yngyf:Toggle({
Flag=(_yaoL[72]),
Title=(_yaoL[73]),
Value=(((1+1)==0x1)),
Callback=function(_nHcf9)
if _nHcf9 then AddToArrayList((_yaoL[74]))else RemoveFromArrayList((_yaoL[75]))end
gt5n.Toggles.NoStunOnMiss.Value=_nHcf9
end
})
local Fy8y=gt5n.Multipliers.RagdollTimer.Value
if(((_SnYH(3666,2183,4)%44)==0x21))then local WWJ=0 WWJ=WWJ+1 end
Yngyf:Toggle({
Flag=(_yaoL[76]),
Title=(_yaoL[77]),
Value=((2<1)),
Callback=function(DkIge)
if DkIge then AddToArrayList((_yaoL[78]))else RemoveFromArrayList((_yaoL[79]))end
gt5n.Multipliers.RagdollTimer.Value=DkIge and(0.5*1.0)or Fy8y
end
})
local _seEH=gt5n.Multipliers.UltimateTimer.Value
if _nzjg(4)~=3824244119 then error(0x8e58) end
Yngyf:Toggle({
Flag=(_yaoL[80]),
Title=(_yaoL[81]),
Value=(((1+1)==0x1)),
Callback=function(_o5P3r)
if _o5P3r then AddToArrayList((_yaoL[82]))else RemoveFromArrayList((_yaoL[83]))end
gt5n.Multipliers.UltimateTimer.Value=_o5P3r and(0x1cfde0//0x13)or _seEH
end
})
if((_SnYH(942,729,1)%49)>=0x31)then end
local coXL=gt5n.Toggles.InstantTransformation.Value
if(((_SnYH(94,2047,1)%86)==0x4e))then local t5D=0 t5D=t5D+1 end
Yngyf:Toggle({
Flag=(_yaoL[84]),
Title=(_yaoL[85]),
Value=((2<1)),
Callback=function(OTBT)
if OTBT then AddToArrayList((_yaoL[86]))else RemoveFromArrayList((_yaoL[87]))end
gt5n.Toggles.InstantTransformation.Value=OTBT
end
})
local WCoc,_ivx,Pqq3,aLGp
do
local uK9m=20441
while uK9m~=23492 do
if uK9m==20441 then
WCoc=game:GetService((_yaoL[88]))
uK9m=21352
elseif uK9m==21352 then
_ivx=WCoc.LocalPlayer
uK9m=26953
elseif uK9m==26953 then
Pqq3=_ivx:WaitForChild((_yaoL[89])):WaitForChild((_yaoL[90]))
uK9m=23492
else
uK9m=23492
end
end
end
if _nzjg(5)~=3850750521 then error(0xfa24) end
Yngyf:Toggle({
Flag=(_yaoL[91]),
Title=(_yaoL[92]),
Value=(((0x1-0x1)==0x2)),
Callback=function(DPki0)
if DPki0 then AddToArrayList((_yaoL[93]))else RemoveFromArrayList((_yaoL[94]))end
if DPki0 then
aLGp=task.spawn(function()
while DPki0 do
for _oZE7c=(0x19c-0x19c),(0x9c18//0x28),((25+0x85)-0x85)do
if not DPki0 then break end
Pqq3 .Value=_oZE7c
task.wait((0.03+0x0))
end
for _LOq=(0x653-0x26c),(0x113-0x113),-(0x7d-0x64)do
if not DPki0 then break end
Pqq3 .Value=_LOq
task.wait((0.03+0x0))
end
end
end)
else
if aLGp then
task.cancel(aLGp)
aLGp=nil
end
end
end
})
local XPIK9,LV1o
do
local _nxq7N=12033
while _nxq7N~=26864 do
if _nxq7N==12033 then
XPIK9=game:GetService((_yaoL[95]))
_nxq7N=22928
elseif _nxq7N==22928 then
LV1o=XPIK9:WaitForChild((_yaoL[96])):WaitForChild((_yaoL[97])):WaitForChild((_yaoL[98]))
_nxq7N=21743
elseif _nxq7N==21743 then
LV1o.Value=((100+0x86)-0x86)
_nxq7N=26864
else
_nxq7N=26864
end
end
end
Yngyf:Toggle({
Flag=(_yaoL[99]),
Title=(_yaoL[100]),
Value=(((0x1-0x1)==0x2)),
Callback=function(MkkX)
if MkkX then AddToArrayList((_yaoL[101]))else RemoveFromArrayList((_yaoL[102]))end
if MkkX then
LV1o.Value=(0x14fb180-0x1406f40)
else
LV1o.Value=(0xe*0x2+0x48)
end
end
})
if((_SnYH(3965,2012,3)%29)>=0x1d)then end
Yngyf:Toggle({
Flag=(_yaoL[103]),
Title=(_yaoL[104]),
Value=((0x0==0x1)),
Callback=function(GrsDW)
if GrsDW then AddToArrayList((_yaoL[105]))else RemoveFromArrayList((_yaoL[106]))end
local icK7=game:GetService((_yaoL[107]))
local _HMX=game:GetService((_yaoL[108]))
local _XIX=game:GetService((_yaoL[109]))
local F4YV=icK7 .LocalPlayer
local BXEqi=F4YV.Character or F4YV.CharacterAdded:Wait()
local _ZFI=BXEqi:WaitForChild((_yaoL[110]))
local _USmP=_HMX:WaitForChild((_yaoL[111])):WaitForChild((_yaoL[112])):WaitForChild((_yaoL[113]))
local HMgVw=(0x231-0x1ff)
local _cpUz=_ZFI.Position
local ofE
if GrsDW then
_USmP.Value=(0x27100-0x249f0)
ofE=_XIX.RenderStepped:Connect(function()
if not F4YV.Character or not F4YV.Character:FindFirstChild((_yaoL[114]))then
BXEqi=F4YV.Character or F4YV.CharacterAdded:Wait()
_ZFI=BXEqi:WaitForChild((_yaoL[115]))
_cpUz=_ZFI.Position
end
local wbZ=_ZFI.Position
local AJtE2=(wbZ-_cpUz).Magnitude
if AJtE2>HMgVw then
_ZFI.CFrame=CFrame.new(_cpUz)
else
_cpUz=wbZ
end
end)
else
_USmP.Value=(0x7d0//0x14)
if ofE then
ofE:Disconnect()
ofE=nil
end
end
end
})
local XPIK9=game:GetService((_yaoL[116]))
local _W4fo=XPIK9 .Settings.Cooldowns.WallCombo
if _nzjg(0)~=1031020824 then error(0x4ebc) end
Yngyf:Toggle({
Flag=(_yaoL[117]),
Title=(_yaoL[118]),
Value=((not(0x0==0x0))),
Callback=function(_hkkHC)
if _hkkHC then AddToArrayList((_yaoL[119]))else RemoveFromArrayList((_yaoL[120]))end
if _hkkHC then
_W4fo.Value=(0x2f2-0x2f2)
print((_yaoL[121]))
else
_W4fo.Value=(0x960//0x18)
print((_yaoL[122]))
end
end
})
local WCoc,dYS,_ivx,_kgies
do
local hRU=10408
while hRU~=20417 do
if hRU==10408 then
WCoc=game:GetService((_yaoL[123]))
hRU=22018
elseif hRU==22018 then
dYS=game:GetService((_yaoL[124]))
hRU=30088
elseif hRU==30088 then
_ivx=WCoc.LocalPlayer
hRU=9107
elseif hRU==9107 then
_kgies=nil
hRU=20417
else
hRU=20417
end
end
end
if(((_SnYH(650,1791,4)%49)==0x2))then end
pcall(function()
_kgies=workspace.Map.Structural.Terrain:GetChildren()[(0x2*0x2+0x1)]:GetChildren()[((12+0x32d)-0x32d)]
end)
if _nzjg(1)~=3094344368 then error(0xf59a) end
if not _kgies then
_kgies=Instance.new((_yaoL[125]))
if _nzjg(2)~=1465243696 then error(0x92fc) end
_kgies.Parent=workspace
end
do
local _f4MYk=31834
while _f4MYk~=18072 do
if _f4MYk==31834 then
_kgies.Size=Vector3 .new((0x3*0x2+0x6),(0x2*0x2+0x2),(0x22-0x20))
_f4MYk=8899
elseif _f4MYk==8899 then
_kgies.Transparency=(0.6+0x0)
_f4MYk=18080
elseif _f4MYk==18080 then
_kgies.Material=Enum.Material.SmoothPlastic
_f4MYk=24415
elseif _f4MYk==24415 then
_kgies.Anchored=((1<2))
_f4MYk=15430
elseif _f4MYk==15430 then
_kgies.CanCollide=(((0x1+0x0)==0x1))
_f4MYk=18072
else
_f4MYk=18072
end
end
end
if(((_SnYH(774,514,5)%93)==0x48))then end
_kgies.CFrame=_kgies.CFrame or CFrame.new((0x2f-0x2f),(0x2*0x2+0x1),(0xb7-0xb7))
if getconnections then
for _U7I,eB6nn in pairs(getconnections(_kgies.AncestryChanged))do
eB6nn:Disable()
end
end
local _LZNE,_ejD9
do
local P3Wa=13288
while P3Wa~=18461 do
if P3Wa==13288 then
_LZNE=getrawmetatable(game)
P3Wa=20114
elseif P3Wa==20114 then
setreadonly(_LZNE,((0x0==0x1)))
P3Wa=24563
elseif P3Wa==24563 then
_ejD9=_LZNE.__namecall
P3Wa=18461
else
P3Wa=18461
end
end
end
if _nzjg(3)~=1252131687 then error(0x9d3b) end
_LZNE.__namecall=newcclosure(function(self,...)
local xhuq=getnamecallmethod()
if self==_kgies and xhuq==(_yaoL[126])then
return
end
return _ejD9(self,...)
end)
if(((_SnYH(3361,3849,4)%85)==0x5))then end
setreadonly(_LZNE,((0x0==0x0)))
local BiUYy=nil
if(((_SnYH(976,1915,6)%82)==0x22))then end
Yngyf:Toggle({
Flag=(_yaoL[127]),
Title=(_yaoL[128]),
Value=((0x0==0x1)),
Callback=function(FOx)
if FOx then AddToArrayList((_yaoL[129]))else RemoveFromArrayList((_yaoL[130]))end
if FOx then
if not BiUYy then
BiUYy=dYS.RenderStepped:Connect(function()
local _aos4=_ivx.Character and _ivx.Character:FindFirstChild((_yaoL[131]))
if _aos4 then
_kgies.CFrame=_aos4 .CFrame*CFrame.new((0x2a0-0x2a0),(0x16c-0x16c),-(0xbe-0xb6))
end
end)
end
else
if BiUYy then
BiUYy:Disconnect()
BiUYy=nil
end
end
end
})
if _nzjg(4)~=3824244119 then error(0xbb52) end
local R8EH={}
local _ueax=nil
if(((_SnYH(718,508,2)%74)==0xa))then end
Yngyf:Toggle({
Flag=(_yaoL[132]),
Title=(_yaoL[133]),
Value=((2<1)),
Callback=function(cqn4)
if cqn4 then AddToArrayList((_yaoL[134]))else RemoveFromArrayList((_yaoL[135]))end
if cqn4 then
R8EH={}
for zrP,_tzVbP in pairs(workspace:GetDescendants())do
if _tzVbP:IsA((_yaoL[136]))or _tzVbP:IsA((_yaoL[137]))or _tzVbP:IsA((_yaoL[138]))or _tzVbP:IsA((_yaoL[139]))or _tzVbP:IsA((_yaoL[140]))then
R8EH[_tzVbP]=_tzVbP.Enabled
_tzVbP.Enabled=(((1+1)==0x1))
elseif _tzVbP:IsA((_yaoL[141]))or _tzVbP:IsA((_yaoL[142]))then
R8EH[_tzVbP]=_tzVbP.Transparency
_tzVbP.Transparency=(0x23d-0x23c)
elseif _tzVbP:IsA((_yaoL[143]))or _tzVbP:IsA((_yaoL[144]))or _tzVbP:IsA((_yaoL[145]))then
if _tzVbP.Name~=(_yaoL[146])then
R8EH[_tzVbP]=_tzVbP.Material
_tzVbP.Material=Enum.Material.SmoothPlastic
end
elseif _tzVbP:IsA((_yaoL[147]))or _tzVbP:IsA((_yaoL[148]))or _tzVbP:IsA((_yaoL[149]))then
if _tzVbP:IsA((_yaoL[150]))then
R8EH[_tzVbP]=_tzVbP.Enabled
_tzVbP.Enabled=((2<1))
else
R8EH[_tzVbP]=_tzVbP.Enabled~=nil and _tzVbP.Enabled or((not(0x1==0x0)))
if _tzVbP.Enabled~=nil then
_tzVbP.Enabled=(((0x1-0x1)==0x2))
end
end
end
end
R8EH[(_yaoL[151])]=game.Lighting.GlobalShadows
R8EH[(_yaoL[152])]=game.Lighting.FogEnd
game.Lighting.GlobalShadows=((2<1))
game.Lighting.FogEnd=(9000000000.0+0x0)
local roQX=game.Lighting:FindFirstChildOfClass((_yaoL[153]))
if roQX then
_ueax=roQX:Clone()
roQX:Destroy()
end
local Xt27=Instance.new((_yaoL[154]))
Xt27 .SkyboxBk=""
Xt27 .SkyboxDn=""
Xt27 .SkyboxFt=""
Xt27 .SkyboxLf=""
Xt27 .SkyboxRt=""
Xt27 .SkyboxUp=""
Xt27 .SunAngularSize=((0+0x207)-0x207)
Xt27 .MoonAngularSize=((0+0x1b1)-0x1b1)
Xt27 .Parent=game.Lighting
game.Lighting.Ambient=Color3 .fromRGB((0xf00-0xe80),(0x355-0x2d5),(0xb00-0xa80))
game.Lighting.OutdoorAmbient=Color3 .fromRGB(((128+0xcb)-0xcb),(0xc80//0x19),((128+0x114)-0x114))
else
for rgK,InWbN in pairs(R8EH)do
if typeof(rgK)==(_yaoL[155])and rgK.Parent then
if rgK:IsA((_yaoL[156]))or rgK:IsA((_yaoL[157]))or rgK:IsA((_yaoL[158]))or rgK:IsA((_yaoL[159]))or rgK:IsA((_yaoL[160]))then
rgK.Enabled=InWbN
elseif rgK:IsA((_yaoL[161]))or rgK:IsA((_yaoL[162]))then
rgK.Transparency=InWbN
elseif rgK:IsA((_yaoL[163]))or rgK:IsA((_yaoL[164]))or rgK:IsA((_yaoL[165]))then
rgK.Material=InWbN
elseif rgK:IsA((_yaoL[166]))or rgK:IsA((_yaoL[167]))or rgK:IsA((_yaoL[168]))then
if rgK:IsA((_yaoL[169]))then
rgK.Enabled=InWbN
elseif rgK.Enabled~=nil then
rgK.Enabled=InWbN
end
end
elseif rgK==(_yaoL[170])then
game.Lighting.GlobalShadows=InWbN
elseif rgK==(_yaoL[171])then
game.Lighting.FogEnd=InWbN
end
end
if _ueax then
local _aRPv=game.Lighting:FindFirstChildOfClass((_yaoL[172]))
if _aRPv then
_aRPv:Destroy()
end
_ueax.Parent=game.Lighting
_ueax=nil
end
R8EH={}
end
end
})
local WCoc,dYS,cD6c,h4T4,FIq,oix,xht,YZl,_ndp9
do
local dCW
local _xUbLh=20581
while _xUbLh~=29025 do
if _xUbLh==20581 then
WCoc=game:GetService((_yaoL[173]))
_xUbLh=26709
elseif _xUbLh==26709 then
dYS=game:GetService((_yaoL[174]))
_xUbLh=14922
elseif _xUbLh==14922 then
cD6c=WCoc.LocalPlayer
_xUbLh=13916
elseif _xUbLh==13916 then
h4T4=cD6c.Character or cD6c.CharacterAdded:Wait()
_xUbLh=15023
elseif _xUbLh==15023 then
FIq=h4T4:WaitForChild((_yaoL[175]))
_xUbLh=22036
elseif _xUbLh==22036 then
oix=workspace.CurrentCamera
_xUbLh=29025
else
_xUbLh=29025
end
end
end
local function _inWks(gah)
local _tCo=Instance.new((_yaoL[176]))
if _nzjg(5)~=3850750521 then error(0x57c2) end
_tCo.Size=Vector3 .new((0x5*0x2+0x0),(0xf3-0xf2),(0x26-0x1c))
if _nzjg(0)~=1031020824 then error(0xcc2d) end
_tCo.Position=gah-Vector3 .new((0x79-0x79),((3+0x1bb)-0x1bb),((0+0x306)-0x306))
if(((_SnYH(2959,3103,4)%51)==0x18))then end
_tCo.Anchored=(((0x1+0x0)==0x1))
_tCo.CanCollide=(((2-1)==0x1))
_tCo.Transparency=(0.5+0x0)
if _nzjg(1)~=3094344368 then error(0xd444) end
_tCo.Parent=workspace
if((_SnYH(1180,1447,2)%84)>=0x54)then end
return _tCo
end
if _nzjg(2)~=1465243696 then error(0xd3aa) end
local function gY7()
if _nzjg(3)~=1252131687 then error(0x6fcf) end
local gFur=h4T4:Clone()
for _un6F,t8aE in ipairs(gFur:GetDescendants())do
if t8aE:IsA((_yaoL[177]))then
t8aE.Transparency=(0.5*1.0)
end
end
gFur.Parent=workspace
if _nzjg(4)~=3824244119 then error(0x7ab8) end
return gFur
end
if((_SnYH(3891,282,3)%38)>=0x26)then end
local function AkXX(f6L)
if(((_SnYH(2605,791,2)%61)==0xd))then end
if f6L then
_ndp9=FIq.CFrame
FIq.CFrame=FIq.CFrame+Vector3 .new((0x1b9-0x1b9),-((50+0x12b)-0x12b),(0x0-0x0))
if _nzjg(5)~=3850750521 then error(0x86aa) end
YZl=_inWks(FIq.Position)
if _nzjg(0)~=1031020824 then error(0xe4e7) end
task.wait((0x23e-0x23d))
xht=gY7()
if(((_SnYH(3699,3902,5)%96)==0x2f))then end
xht:MoveTo(_ndp9 .Position)
oix.CameraSubject=xht:FindFirstChildWhichIsA((_yaoL[178]))
cD6c.Character=xht
else
if(((_SnYH(96,2926,4)%53)==0x4))then end
if xht then
xht:Destroy()
xht=nil
end
if YZl then
YZl:Destroy()
YZl=nil
end
if(((_SnYH(417,2757,1)%17)==0x2))then end
if _ndp9 then
FIq.CFrame=_ndp9
_ndp9=nil
end
if _nzjg(1)~=3094344368 then error(0x1233) end
oix.CameraSubject=h4T4:FindFirstChildWhichIsA((_yaoL[179]))
if _nzjg(2)~=1465243696 then error(0x5d03) end
cD6c.Character=h4T4
end
end
if(((_SnYH(1326,2349,3)%72)==0x21))then end
Yngyf:Toggle({
Flag=(_yaoL[180]),
Title=(_yaoL[181]),
Value=((not(0x0==0x0))),
Callback=function(_sEUq)
if _sEUq then AddToArrayList((_yaoL[182]))else RemoveFromArrayList((_yaoL[183]))end
AkXX(_sEUq)
end
})
local WCoc,dYS,cD6c,gunl,_xJL
do
local _f1vV=17372
while _f1vV~=19152 do
if _f1vV==17372 then
WCoc=game:GetService((_yaoL[184]))
_f1vV=27461
elseif _f1vV==27461 then
dYS=game:GetService((_yaoL[185]))
_f1vV=18966
elseif _f1vV==18966 then
cD6c=WCoc.LocalPlayer
_f1vV=30731
elseif _f1vV==30731 then
gunl={}
_f1vV=19152
else
_f1vV=19152
end
end
end
if _nzjg(3)~=1252131687 then error(0x1319) end
local function ijRE(gZA)
if _nzjg(4)~=3824244119 then error(0xd4f1) end
local ngm=math.sin(gZA)*(0x320//0x14)+(0x1e*0x2+0x78)
local mtKFt=math.sin(gZA+(0x2eb-0x2e9))*(0x410-0x3e8)+((180+0x84)-0x84)
local _Vbl=math.sin(gZA+((4+0x5c)-0x5c))*(0x168-0x140)+((180+0x343)-0x343)
if(((_SnYH(746,3155,3)%13)==0x6))then end
return Color3 .fromRGB(ngm,mtKFt,_Vbl)
end
Yngyf:Toggle({
Flag=(_yaoL[186]),
Title=(_yaoL[187]),
Value=((not(0x0==0x0))),
Callback=function(l37x)
if l37x then AddToArrayList((_yaoL[188]))else RemoveFromArrayList((_yaoL[189]))end
local function agx(qXmB,_Yr2,_Jlo)
local _KzI={}
for zn11X=(0x46-0x45),_Yr2 do
local cP7e=Instance.new((_yaoL[190]))
cP7e.Anchored=(((2-1)==0x1))
cP7e.CanCollide=(((0x1-0x1)==0x2))
cP7e.Material=Enum.Material.Neon
cP7e.Size=Vector3 .new(_Jlo,(0.2+0x0),qXmB*(0x50//0x28)*math.pi/_Yr2)
cP7e.Color=Color3 .fromRGB((0x369-0x2b5),(0x3df-0x32b),(0x223-0x16f))
cP7e.Parent=workspace
table.insert(_KzI,cP7e)
end
return _KzI
end
local function q8cxJ()
if _xJL then
_xJL:Disconnect()
_xJL=nil
end
for _qxLs,_b7D in ipairs(gunl)do
if _b7D and _b7D.Parent then
_b7D:Destroy()
end
end
gunl={}
end
if l37x then
q8cxJ()
local uXjnJ=(0x300-0x2c4)
local M8Gq=(0xc1-0x85)
local _dBlJ=(0.2*2/2)
gunl=agx(uXjnJ,M8Gq,_dBlJ)
local hrU=(0x245-0x245)
local FZas=(0x22f-0x22f)
local _IEY=_M1d({12,1,12,2,7},{((1+0x377)-0x377),(0x168//0x6)})
_xJL=dYS.RenderStepped:Connect(function(U46Vy)
hrU=_M1d({6,1,6,2,11},{},hrU,U46Vy)
FZas=_M1d({6,1,6,2,11},{},FZas,U46Vy)
if FZas<_IEY then return end
FZas=(0x0-0x0)
local vFz=cD6c.Character
if vFz and vFz:FindFirstChild((_yaoL[191]))then
local F8lZ=vFz.HumanoidRootPart.Position
local tsSR=vFz:FindFirstChild((_yaoL[192]))
local Pj6R2=tsSR and tsSR.HipHeight/((2+0x10d)-0x10d)+(0.1+0x0)or(0.9+0x0)
local iG0=F8lZ-Vector3 .new((0x2f3-0x2f3),Pj6R2,(0x0-0x0))
for DSp,YCBr in ipairs(gunl)do
local a39k=(DSp/#gunl)*(0x105-0x103)*math.pi
local Cclaj=iG0 .X+math.cos(a39k)*uXjnJ
local _los=iG0 .Z+math.sin(a39k)*uXjnJ
YCBr.Position=Vector3 .new(Cclaj,iG0 .Y,_los)
YCBr.Orientation=Vector3 .new(((0+0x23)-0x23),-math.deg(a39k),(0x2db-0x2db))
YCBr.Color=ijRE(hrU+DSp*(0.1*2/2))
end
end
end)
else
q8cxJ()
end
end
})
if((_SnYH(3443,1190,2)%66)>=0x42)then end
Yngyf:Button({
Flag=(_yaoL[193]),
Title=(_yaoL[194]),
Desc=(_yaoL[195]),
Callback=function()
local _Cqm=game:GetService((_yaoL[196]))
local FPN7e={
_Cqm.Characters.Gon.WallCombo.GonWallCombo.Center,
_Cqm.Characters.Gon.WallCombo.GonWallCombo.Explosion,
_Cqm.Characters.Gon.WallCombo.GonIntroHands,
_Cqm.Characters.Mob.WallCombo.MobWallCombo.Center,
_Cqm.Characters.Nanami.WallCombo.NanamiWallCombo.Center,
_Cqm.Characters.Stark.WallCombo.StarkWallCombo.Center,
_Cqm.Characters.Sukuna.WallCombo.SukunaTransformWallCombo,
_Cqm.Characters.Sukuna.WallCombo.SukunaWallCombo
}
for _tmI,FDM in ipairs(FPN7e)do
if FDM and FDM:IsA((_yaoL[197]))then
for _dU5z,_CqZhI in ipairs(FDM:GetChildren())do
_CqZhI:Destroy()
end
end
end
end
})
if((_SnYH(2632,2804,4)%43)>=0x2b)then end
Yngyf:Button({
Flag=(_yaoL[198]),
Title=(_yaoL[199]),
Desc=(_yaoL[200]),
Callback=function()
local _SQfhR=game:GetService((_yaoL[201]))
local lbON=_SQfhR:WaitForChild((_yaoL[202])):WaitForChild((_yaoL[203]))
local function _j2aVa(a9TV)
for _HVp,ZbTI in ipairs(a9TV:GetChildren())do
if ZbTI:IsA((_yaoL[204]))
or ZbTI:IsA((_yaoL[205]))
or ZbTI:IsA((_yaoL[206]))
or ZbTI:IsA((_yaoL[207]))
or ZbTI:IsA((_yaoL[208]))
or ZbTI:IsA((_yaoL[209]))
or ZbTI:IsA((_yaoL[210]))then
ZbTI:Destroy()
else
_j2aVa(ZbTI)
end
end
end
_j2aVa(lbON)
print((_yaoL[211]))
end
})
local XPIK9,UvhTL,_mp4
do
local _axYlT=29808
while _axYlT~=30251 do
if _axYlT==29808 then
XPIK9=game:GetService((_yaoL[212]))
_axYlT=13087
elseif _axYlT==13087 then
UvhTL=XPIK9 .Settings.Toggles.MultiUseCutscenes
_axYlT=31059
elseif _axYlT==31059 then
_mp4=((0x0==0x1))
_axYlT=30251
else
_axYlT=30251
end
end
end
if _nzjg(5)~=3850750521 then error(0x27e7) end
Yngyf:Toggle({
Flag=(_yaoL[213]),
Title=(_yaoL[214]),
Value=UvhTL.Value,
Callback=function(_aojSo)
if _aojSo then AddToArrayList((_yaoL[215]))else RemoveFromArrayList((_yaoL[216]))end
if _aojSo then
UvhTL.Value=((not(0x1==0x0)))
else
UvhTL.Value=_mp4
end
end
})
local WCoc,dYS,_HGghZ,cD6c,_mL6Z3,C2o9m,Z6mBK,_CbJD1,nsDE,igYf,UzLo
do
local w8aO=22333
while w8aO~=28039 do
if w8aO==22333 then
WCoc=game:GetService((_yaoL[217]))
w8aO=15366
elseif w8aO==15366 then
dYS=game:GetService((_yaoL[218]))
w8aO=27032
elseif w8aO==27032 then
_HGghZ=game:GetService((_yaoL[219]))
w8aO=14181
elseif w8aO==14181 then
cD6c=WCoc.LocalPlayer
w8aO=27073
elseif w8aO==27073 then
_mL6Z3=((1<2))
w8aO=28542
elseif w8aO==28542 then
C2o9m=(((0x1-0x1)==0x2))
w8aO=14230
elseif w8aO==14230 then
igYf=(0x191-0x18f)
w8aO=26573
elseif w8aO==26573 then
UzLo=(0x13e-0x13c)
w8aO=28039
else
w8aO=28039
end
end
end
if(((_SnYH(872,1890,5)%39)==0x4))then end
local function wG9(Zzme)
return Zzme:FindFirstChild((_yaoL[220]))or Zzme:FindFirstChild((_yaoL[221]))or Zzme:FindFirstChild((_yaoL[222]))
end
if(((_SnYH(1108,648,1)%35)==0xc))then end
local function wkwWD()
if(((_SnYH(3047,721,1)%64)==0x26))then end
C2o9m=((not(0x0==0x0)))
if(((_SnYH(2444,2110,6)%78)==0xf))then end
if Z6mBK then Z6mBK:Disconnect()Z6mBK=nil end
if _CbJD1 then _CbJD1:Disconnect()_CbJD1=nil end
if nsDE then nsDE:Disconnect()nsDE=nil end
if(((_SnYH(565,297,6)%36)==0x1f))then end
local _SyMyJ=cD6c.Character
if _SyMyJ then
local VW2M=_SyMyJ:FindFirstChildOfClass((_yaoL[223]))
if _nzjg(0)~=1031020824 then error(0x6ace) end
local m7b=wG9(_SyMyJ)
if VW2M then VW2M.PlatformStand=(((1+1)==0x1))end
for AYDnu,SOSU in pairs(m7b:GetChildren())do
if SOSU:IsA((_yaoL[224]))or SOSU:IsA((_yaoL[225]))then
SOSU:Destroy()
end
end
end
pcall(function()
workspace.CurrentCamera.CameraType=Enum.CameraType.Custom
end)
end
local function _lxi4b(cKrO)
local g2Z=cD6c.Character or cD6c.CharacterAdded:Wait()
local CGMKV=g2Z:FindFirstChildOfClass((_yaoL[226]))or g2Z:WaitForChild((_yaoL[227]))
if(((_SnYH(422,3132,3)%59)==0x28))then end
local Pyu9V=wG9(g2Z)
if _nzjg(1)~=3094344368 then error(0xdb73) end
if Z6mBK then Z6mBK:Disconnect()end
if _CbJD1 then _CbJD1:Disconnect()end
if nsDE then nsDE:Disconnect()end
if((_SnYH(341,2021,3)%62)>=0x3e)then end
local ZrRW={F=(0x12b-0x12b),B=(0x9d-0x9d),L=((0+0x225)-0x225),R=(0x138-0x138),Q=(0x1e9-0x1e9),E=(0x0-0x0)}
if _nzjg(2)~=1465243696 then error(0xe122) end
local _J5jf=Instance.new((_yaoL[228]))
local P39=Instance.new((_yaoL[229]))
if _nzjg(3)~=1252131687 then error(0x2894) end
_J5jf.P=(90000.0*2/2)
_J5jf.MaxTorque=Vector3 .new((9000000000.0+0x0),(9000000000.0+0x0),(9000000000.0+0x0))
if _nzjg(4)~=3824244119 then error(0x9426) end
_J5jf.CFrame=Pyu9V.CFrame
_J5jf.Parent=Pyu9V
P39 .MaxForce=Vector3 .new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0+0x0))
if((_SnYH(3809,3916,6)%68)>=0x44)then end
P39 .Velocity=Vector3 .new((0x1c0-0x1c0),(0x46-0x46),(0x35a-0x35a))
if((_SnYH(1214,1341,4)%53)>=0x35)then end
P39 .Parent=Pyu9V
if _nzjg(5)~=3850750521 then error(0xc4c9) end
C2o9m=(((2-1)==0x1))
if _nzjg(0)~=1031020824 then error(0x1254) end
Z6mBK=_HGghZ.InputBegan:Connect(function(dGW)
if dGW.UserInputType==Enum.UserInputType.Keyboard then
if dGW.KeyCode==Enum.KeyCode.W then ZrRW.F=igYf end
if dGW.KeyCode==Enum.KeyCode.S then ZrRW.B=_M1d({6,1,18},{},igYf)end
if dGW.KeyCode==Enum.KeyCode.A then ZrRW.L=_M1d({6,1,18},{},igYf)end
if dGW.KeyCode==Enum.KeyCode.D then ZrRW.R=igYf end
if dGW.KeyCode==Enum.KeyCode.E and _mL6Z3 then ZrRW.Q=_M1d({6,1,12,1,8},{(0x24//0x12)},igYf)end
if dGW.KeyCode==Enum.KeyCode.Q and _mL6Z3 then ZrRW.E=_M1d({6,1,18,12,1,8},{(0xd4-0xd2)},igYf)end
end
end)
if _nzjg(1)~=3094344368 then error(0xe6d5) end
_CbJD1=_HGghZ.InputEnded:Connect(function(gAkSe)
if gAkSe.UserInputType==Enum.UserInputType.Keyboard then
if gAkSe.KeyCode==Enum.KeyCode.W then ZrRW.F=(0x296-0x296)end
if gAkSe.KeyCode==Enum.KeyCode.S then ZrRW.B=(0x0-0x0)end
if gAkSe.KeyCode==Enum.KeyCode.A then ZrRW.L=(0x216-0x216)end
if gAkSe.KeyCode==Enum.KeyCode.D then ZrRW.R=(0x0-0x0)end
if gAkSe.KeyCode==Enum.KeyCode.E then ZrRW.Q=(0x43-0x43)end
if gAkSe.KeyCode==Enum.KeyCode.Q then ZrRW.E=(0xf7-0xf7)end
end
end)
if _nzjg(2)~=1465243696 then error(0xdb37) end
nsDE=dYS.RenderStepped:Connect(function()
if not C2o9m then return end
local TdRu=workspace.CurrentCamera
local _oOKrT=Vector3 .new(ZrRW.L+ZrRW.R,ZrRW.Q+ZrRW.E,ZrRW.F+ZrRW.B)
local _FPbO,_cyfB=pcall(function()
return require(cD6c.PlayerScripts:WaitForChild((_yaoL[230])):WaitForChild((_yaoL[231])))
end)
if _FPbO and _cyfB then
local ScI=_cyfB:GetMoveVector()
_oOKrT=Vector3 .new(ScI.X*(cKrO and UzLo or igYf),_oOKrT.Y,-ScI.Z*(cKrO and UzLo or igYf))
end
P39 .Velocity=(TdRu.CFrame.RightVector*_oOKrT.X+Vector3 .new((0x0-0x0),_oOKrT.Y,(0x0-0x0))+TdRu.CFrame.LookVector*_oOKrT.Z)*(0x399-0x367)
_J5jf.CFrame=TdRu.CFrame
CGMKV.PlatformStand=(((2-1)==0x1))
end)
end
local function IPiN()
if _nzjg(3)~=1252131687 then error(0xe2b6) end
_lxi4b()
cD6c.CharacterAdded:Connect(function()
if FLY_TOGGLE_STATE then
task.wait((0.5+0x0))
_lxi4b()
end
end)
end
local _IxKU=((0x0==0x1))
if _nzjg(4)~=3824244119 then error(0x80b3) end
Yngyf:Toggle({
Flag=(_yaoL[232]),
Title=(_yaoL[233]),
Value=(((1+1)==0x1)),
Callback=function(jJt)
_IxKU=jJt
if jJt then AddToArrayList((_yaoL[234]),igYf)else RemoveFromArrayList((_yaoL[235]))end
if jJt then
IPiN()
else
wkwWD()
end
end
})
if((_SnYH(2125,2811,3)%84)>=0x54)then end
Yngyf:Slider({
Flag=(_yaoL[236]),
Title=(_yaoL[237]),
Value={
Min=(0x4-0x3),
Max=(0x314-0x30a),
Default=(0x188-0x186)
},
Callback=function(HeDOU)
igYf=HeDOU
UzLo=HeDOU
if _IxKU then UpdateModuleDisplay((_yaoL[238]),HeDOU)end
end
})
local WCoc,dYS,cD6c,_DmJZ,_mtDQ
do
local jLCwm=11352
while jLCwm~=20596 do
if jLCwm==11352 then
WCoc=game:GetService((_yaoL[239]))
jLCwm=22856
elseif jLCwm==22856 then
dYS=game:GetService((_yaoL[240]))
jLCwm=18521
elseif jLCwm==18521 then
cD6c=WCoc.LocalPlayer
jLCwm=31495
elseif jLCwm==31495 then
_DmJZ=((2<1))
jLCwm=11014
elseif jLCwm==11014 then
_mtDQ=(0x353-0x2ef)
jLCwm=20596
else
jLCwm=20596
end
end
end
if(((_SnYH(2561,2655,4)%73)==0x24))then end
Yngyf:Toggle({
Flag=(_yaoL[241]),
Title=(_yaoL[242]),
Value=((not(0x0==0x0))),
Callback=function(NFHK)
_DmJZ=NFHK
if NFHK then AddToArrayList((_yaoL[243]),_mtDQ)else RemoveFromArrayList((_yaoL[244]))end
if NFHK then
spawn(function()
while _DmJZ do
local z7A12=cD6c.Character or cD6c.CharacterAdded:Wait()
local _d61j=z7A12:FindFirstChild((_yaoL[245]))
local _BulPv=z7A12:FindFirstChildWhichIsA((_yaoL[246]))
local Myq=dYS.Heartbeat:Wait()
if _d61j and _BulPv and _BulPv.MoveDirection.Magnitude>(0x1c4-0x1c4)then
_d61j.CFrame=_d61j.CFrame+(_BulPv.MoveDirection*_mtDQ*Myq)
end
end
end)
end
end
})
Yngyf:Slider({
Flag=(_yaoL[247]),
Title=(_yaoL[248]),
Value={
Min=(0xdf-0xdf),
Max=(0x2dd-0x1e3),
Default=_mtDQ,
},
Callback=function(_nMU)
_mtDQ=_nMU
if _DmJZ then UpdateModuleDisplay((_yaoL[249]),_nMU)end
end
})
if(((_SnYH(2223,2327,4)%25)==0x11))then end
Yngyf:Slider({
Flag=(_yaoL[250]),
Title=(_yaoL[251]),
Value={
Min=(0x15-0x15),
Max=(0x4f0-0x108),
Default=(0x6f-0xb),
},
Callback=function(Egc1)
game:GetService((_yaoL[252])).Settings.Multipliers.DashSpeed.Value=Egc1
end
})
if _nzjg(5)~=3850750521 then error(0x7f4d) end
Yngyf:Slider({
Flag=(_yaoL[253]),
Title=(_yaoL[254]),
Value={
Min=(0x0-0x0),
Max=(0x60d-0x225),
Default=((100+0x165)-0x165),
},
Callback=function(_Eic)
game:GetService((_yaoL[255])).Settings.Multipliers.JumpHeight.Value=_Eic
end
})
if(((_SnYH(533,1065,4)%59)==0x19))then end
Yngyf:Slider({
Flag=(_yaoL[256]),
Title=(_yaoL[257]),
Value={
Min=(0x0-0x0),
Max=((1000+0x151)-0x151),
Default=(0xff-0x9b),
},
Callback=function(O59v)
game:GetService((_yaoL[258])).Settings.Multipliers.MeleeSpeed.Value=O59v
end
})
if _nzjg(0)~=1031020824 then error(0xb8ad) end
local Yngyf=j9s4:Tab({
Title=(_yaoL[259]),
Icon=(_yaoL[260]),
Locked=((2<1)),
})
local XPIK9,WCoc,cD6c,PebCH
do
local tECDG=19786
while tECDG~=27570 do
if tECDG==19786 then
XPIK9=game:GetService((_yaoL[261]))
tECDG=16232
elseif tECDG==16232 then
WCoc=game:GetService((_yaoL[262]))
tECDG=18920
elseif tECDG==18920 then
cD6c=WCoc.LocalPlayer
tECDG=25353
elseif tECDG==25353 then
PebCH=(((0x1-0x1)==0x2))
tECDG=27570
else
tECDG=27570
end
end
end
if _nzjg(1)~=3094344368 then error(0x8fbe) end
local function vPT0()
return cD6c.Character
end
local function _fuw5n()
if _nzjg(2)~=1465243696 then error(0x2a4f) end
return(_yaoL[263])..math.random((0x61a-0x232),(0x2801-0xf2))
end
local function FWv()
return tick()
end
local function _hRckG()
if _nzjg(3)~=1252131687 then error(0x1133) end
local UUnF=vPT0()
if not UUnF then return(((1+1)==0x1))end
local USv=UUnF:FindFirstChild((_yaoL[264]))
if(((_SnYH(1812,1441,6)%30)==0x11))then end
if not USv then return(((0x1-0x1)==0x2))end
local _ZN8Ea=cD6c:FindFirstChild((_yaoL[265]))
if _nzjg(4)~=3824244119 then error(0x1418) end
local RAp=_ZN8Ea and _ZN8Ea:FindFirstChild((_yaoL[266]))and _ZN8Ea.Character.Value
if not RAp then return(((1+1)==0x1))end
if((_SnYH(2729,2556,4)%35)>=0x23)then end
local _x6gi=XPIK9:FindFirstChild((_yaoL[267]))
if _nzjg(5)~=3850750521 then error(0x8a0c) end
if not _x6gi or not _x6gi:FindFirstChild(RAp)then return(((1+1)==0x1))end
if(((_SnYH(2349,1253,4)%95)==0x21))then end
local _kA5i=_x6gi[RAp]:FindFirstChild((_yaoL[268]))
if _nzjg(0)~=1031020824 then error(0xb6e0) end
if not _kA5i then return(((1+1)==0x1))end
local TQUk=UUnF
if not TQUk then return((0x0==0x1))end
if((_SnYH(3912,3933,6)%46)>=0x2e)then end
local jLdk=_fuw5n()
local _IADS=FWv()
if _nzjg(1)~=3094344368 then error(0xb45f) end
local OYB68=math.random((0x231860//0x17),(0x64533*0x2+0x2b7d9))
local _Un0W={
_kA5i,
(_yaoL[269])..RAp..(_yaoL[270]),
(0x27-0x26),
OYB68,
{
HitboxCFrames={nil},
BestHitCharacter=TQUk,
HitCharacters={TQUk},
Ignore={[jLdk]={TQUk}},
DeathInfo={},
Actions={[jLdk]={}},
HitInfo={
Blocked=((0x0==0x1)),
IsFacing=(((2-1)==0x1)),
IsInFront=(((2-1)==0x1))
},
BlockedCharacters={},
ServerTime=_IADS,
FromCFrame=nil
},
jLdk
}
pcall(function()
XPIK9 .Remotes.Abilities.Ability:FireServer(_kA5i,OYB68)
end)
pcall(function()
XPIK9 .Remotes.Combat.Action:FireServer(unpack(_Un0W))
end)
end
task.spawn(function()
while task.wait((0.01*2/2))do
if PebCH then
pcall(_hRckG)
end
end
end)
if((_SnYH(2206,1507,5)%70)>=0x46)then end
Yngyf:Toggle({
Flag=(_yaoL[271]),
Title=(_yaoL[272]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_BFf4)
if _BFf4 then AddToArrayList((_yaoL[273]))else RemoveFromArrayList((_yaoL[274]))end
PebCH=_BFf4
end
})
Yngyf:Button({
Flag=(_yaoL[275]),
Title=(_yaoL[276]),
Callback=function()
local X5Yh=game:GetService((_yaoL[277]))
local AGXGT=game:GetService((_yaoL[278]))
local vME0=game:GetService((_yaoL[279]))
local TNJG=X5Yh.LocalPlayer
local _M87i=((1<2))
local tV7J={}
local function Yz5Z()
return{
[(0x11-0x10)]=AGXGT.Characters.Gon.WallCombo,
[(0x8-0x6)]=(_yaoL[280]),
[(0x259-0x256)]=(0x289-0x288),
[(0x2e2-0x2de)]=(0x81b3-0xa7),
[(0x91//0x1d)]={
[(_yaoL[281])]={},
[(_yaoL[282])]=workspace.Characters.NPCs:FindFirstChild((_yaoL[283])),
[(_yaoL[284])]={workspace.Characters.NPCs:FindFirstChild((_yaoL[285]))},
[(_yaoL[286])]={},
[(_yaoL[287])]={},
[(_yaoL[288])]={},
[(_yaoL[289])]={
[(_yaoL[290])]=((not(0x1==0x0))),
[(_yaoL[291])]=((not(0x1==0x0)))
},
[(_yaoL[292])]={},
[(_yaoL[293])]=os.clock(),
[(_yaoL[294])]=CFrame.new((534.693*1.0),(5.532*2/2),(79.486*2/2))
},
[((6+0x319)-0x319)]=(_yaoL[295]),
[(0x46-0x3f)]=(0x254-0x254)
}
end
local UcC={
[((1+0x290)-0x290)]=AGXGT.Characters.Gon.WallCombo,
[(0x84-0x82)]=(0x1194*0x2+0x5de4),
[(0x22a-0x226)]=workspace.Characters.NPCs:FindFirstChild((_yaoL[296])),
[(0x2*0x2+0x1)]=Vector3 .new((527.693*1.0),(4.532*2/2),(79.978+0x0))
}
for qnn=(0x1c-0x1b),(0x11a2*0x2+0x3cc)do
local _dLFk=task.spawn(function()
if _M87i then
pcall(function()
local WyDT9=Yz5Z()
AGXGT.Remotes.Abilities.Ability:FireServer(unpack(UcC))
AGXGT.Remotes.Combat.Action:FireServer(unpack(WyDT9))
end)
end
end)
table.insert(tV7J,_dLFk)
end
task.delay((0x66-0x63),function()
_M87i=((2<1))
for xRP,JadYN in ipairs(tV7J)do
if task.cancel then
task.cancel(JadYN)
end
end
tV7J={}
local r5zLq=workspace:FindFirstChild((_yaoL[297]))
if r5zLq then
for _CJK,ZWx in ipairs(r5zLq:GetChildren())do
if ZWx.Name:match(tostring(TNJG.UserId))then
ZWx:Destroy()
end
end
end
print((_yaoL[298]))
end)
end
})
local nKq
do
local _hSKg=12751
while _hSKg~=16835 do
if _hSKg==12751 then
nKq={}
_hSKg=12456
elseif _hSKg==12456 then
nKq.P=game:GetService((_yaoL[299]))
_hSKg=8555
elseif _hSKg==8555 then
nKq.R=game:GetService((_yaoL[300]))
_hSKg=25916
elseif _hSKg==25916 then
nKq.RS=game:GetService((_yaoL[301]))
_hSKg=9709
elseif _hSKg==9709 then
nKq.W=game:GetService((_yaoL[302]))
_hSKg=19471
elseif _hSKg==19471 then
nKq.L=nKq.P.LocalPlayer
_hSKg=16835
else
_hSKg=16835
end
end
end
nKq.Cfg={
Enabled=((2<1)),
Range=(67.5*1.0),
Friends=(((0x1+0x0)==0x1)),
Target=(_yaoL[303])
}
nKq.Data={
List={},
Idx=(0x27-0x26),
FCon=nil,
KCon=nil,
OSub=nil,
OType=nil,
SCFrame=nil,
SCCFrame=nil,
SCType=nil
}
nKq.Dash=function()
local z91=nKq.L.Character or nKq.L.CharacterAdded:Wait()
local Jvn=z91:FindFirstChild((_yaoL[304]))
if Jvn then
require(nKq.RS:WaitForChild((_yaoL[305]))).Library((_yaoL[306])).Send((_yaoL[307]),Jvn.CFrame,(_yaoL[308]),(0x1cc-0x1cb))
end
end
if(((_SnYH(1842,2772,5)%19)==0xf))then end
nKq.HRP=function()
local fioF=nKq.L.Character
if fioF and fioF:FindFirstChild((_yaoL[309]))and fioF.Humanoid.RootPart then
return fioF.Humanoid.RootPart
end
return nil
end
if _nzjg(2)~=1465243696 then error(0xa1ea) end
nKq.IsF=function(_WeY1)
if not _WeY1 or _WeY1==nKq.L then return((not(0x0==0x0)))end
return nKq.L:IsFriendsWith(_WeY1 .UserId)
end
nKq.GetT=function()
local _zJyS={}
if _nzjg(3)~=1252131687 then error(0x3c82) end
local _mo7=nKq.HRP()
if not _mo7 then return _zJyS end
local _oxtl=_mo7 .Position
if((_SnYH(610,2008,2)%84)>=0x54)then end
for f3Bo,Ajam in ipairs(nKq.P:GetPlayers())do
local n6d=Ajam.Character
if _nzjg(4)~=3824244119 then error(0x36e9) end
if n6d and Ajam~=nKq.L and n6d:FindFirstChild((_yaoL[310]))==nil then
if nKq.Cfg.Friends and nKq.IsF(Ajam)then continue end
local sugaM=n6d:FindFirstChild((_yaoL[311]))
if(((_SnYH(1611,4018,1)%86)==0x4))then end
local _Yau=n6d:FindFirstChild((_yaoL[312]))
if sugaM and _Yau then
local HMLVp=(_Yau.Position-_oxtl).Magnitude
if _nzjg(5)~=3850750521 then error(0x2be4) end
if HMLVp<nKq.Cfg.Range then
local _aAsk=nKq.L.Character
if(((_SnYH(1193,76,4)%55)==0x7))then end
if _aAsk then
local Rr1=_aAsk.Name
local _X1l6S=n6d:GetAttribute((_yaoL[313]))
if _nzjg(0)~=1031020824 then error(0xd3af) end
local _miFGa=_M1d({6,1,1},{},_X1l6S)or _X1l6S==_aAsk:GetAttribute((_yaoL[314]))
if(((_SnYH(3969,2049,4)%40)==0x9))then end
if _Yau and not n6d:GetAttribute((_yaoL[315]))and _miFGa and
((not n6d:GetAttribute((_yaoL[316]))or n6d:GetAttribute((_yaoL[317]))==Rr1)and
(not n6d:GetAttribute((_yaoL[318]))or n6d:GetAttribute((_yaoL[319]))==Rr1))and
not n6d:GetAttribute((_yaoL[320]))and not n6d:GetAttribute((_yaoL[321]))then
table.insert(_zJyS,{c=n6d,d=HMLVp,h=sugaM:GetAttribute((_yaoL[322]))or sugaM.Health or(0x0-0x0)})
end
end
end
end
end
end
if nKq.Cfg.Target==(_yaoL[323])and#_zJyS>(0x36e-0x36e)then
table.sort(_zJyS,function(mZ1bV,_JgyvE)return mZ1bV.d<_JgyvE.d end)
return{_zJyS[(0x339-0x338)]}
end
if((_SnYH(1133,641,5)%45)>=0x2d)then end
return _zJyS
end
if _nzjg(1)~=3094344368 then error(0xb871) end
nKq.Aura=function(_hrR5)
if _nzjg(2)~=1465243696 then error(0xcce7) end
local oM7Z=nKq.HRP()
if _nzjg(3)~=1252131687 then error(0x3be9) end
if not oM7Z then return end
local mkHCr=nKq.GetT()
if((_SnYH(2883,142,6)%31)>=0x1f)then end
for oBI6,Vla7 in ipairs(mkHCr)do
if Vla7 .c then
for X7m1=(0xe-0xd),_hrR5 do
nKq.Data.List[nKq.Data.Idx]=Vla7 .c
nKq.Data.Idx=nKq.Data.Idx+(0x24e-0x24d)
end
end
end
if((_SnYH(2052,3910,5)%28)>=0x1c)then end
if nKq.Data.Idx>(0x2b4-0x2b3)then
local _Slcx=nKq.L.Data.Character.Value
local K70Gq=nKq.RS.Characters[_Slcx].WallCombo
nKq.RS.Remotes.Abilities.Ability:FireServer(K70Gq,(0xf4-0xaf))
nKq.RS.Remotes.Combat.Action:FireServer(K70Gq,"",(0x30//0xc),((69+0xf1)-0xf1),{BestHitCharacter=nil,HitCharacters=nKq.Data.List,Ignore={},Actions={}})
if(((_SnYH(711,498,5)%40)==0x10))then end
for _eyc in pairs(nKq.Data.List)do nKq.Data.List[_eyc]=nil end
nKq.Data.Idx=(0x2a-0x29)
end
end
nKq.GetR=function()
if _nzjg(4)~=3824244119 then error(0x4289) end
local _G8n={}
if _nzjg(5)~=3850750521 then error(0x4bba) end
for RYplC,_E0V in ipairs(nKq.P:GetPlayers())do
if _E0V~=nKq.L and _E0V.Character then
local UhG=_E0V.Character:FindFirstChild((_yaoL[324]))
if _nzjg(0)~=1031020824 then error(0xb1e8) end
local _dtz8k=_E0V.Character:FindFirstChild((_yaoL[325]))
if _nzjg(1)~=3094344368 then error(0xb6bf) end
if UhG and _dtz8k and(UhG:GetAttribute((_yaoL[326]))or(0x0-0x0))>(0x15-0x15)and not UhG:GetAttribute((_yaoL[327]))then
table.insert(_G8n,_E0V)
end
end
end
return _M1d({6,1,3,12,1,9},{(0x16f-0x16f)},_G8n)and _G8n[math.random((0x33a-0x339),#_G8n)]or nil
end
if(((_SnYH(3126,1770,1)%50)==0x2d))then end
nKq.TP=function(Ra2Sx)
if not Ra2Sx or not Ra2Sx.Character then return((2<1))end
if(((_SnYH(3910,1419,5)%17)==0xa))then end
local MwCl=Ra2Sx.Character:FindFirstChild((_yaoL[328]))
if not MwCl then return((0x0==0x1))end
pcall(function()
require(nKq.L.PlayerScripts.Character.FullCustomReplication).Override(nKq.L.Character,CFrame.new(MwCl.Position-Vector3 .new((0x0-0x0),((30+0x66)-0x66),(0x17e-0x17e))))
end)
return(((0x1+0x0)==0x1))
end
if _nzjg(2)~=1465243696 then error(0x125b) end
nKq.Spec=function(_ptE)
if(((_SnYH(829,2487,6)%11)==0x5))then end
local nSPw=nKq.W.CurrentCamera
if _nzjg(3)~=1252131687 then error(0xb296) end
if nSPw and _ptE and _ptE.Character then
local _r0i=_ptE.Character:FindFirstChildOfClass((_yaoL[329]))
if _r0i then nSPw.CameraType=Enum.CameraType.Custom nSPw.CameraSubject=_r0i end
end
end
nKq.Loop=function()
local pjW=nKq.L.Character
if _nzjg(4)~=3824244119 then error(0x3000) end
if not pjW or not pjW.Parent then return end
if _nzjg(5)~=3850750521 then error(0x1ed8) end
local yll=nKq.GetR()
if yll then
nKq.TP(yll)
if _nzjg(0)~=1031020824 then error(0xdd99) end
nKq.Spec(yll)
task.wait((0.5+0x0))
end
end
nKq.Grav=function(_IVrH)
local _z6O7=nKq.L.Character
if((_SnYH(887,324,5)%28)>=0x1c)then end
if not _z6O7 then return end
for QBSz6,BWTeR in ipairs(_z6O7:GetDescendants())do
if BWTeR:IsA((_yaoL[330]))then
BWTeR.Anchored=_M1d({6,1,1},{},_IVrH)
if(((_SnYH(2161,3151,1)%37)==0x20))then end
if not _IVrH then BWTeR.Velocity=Vector3 .new((0x305-0x305),(0x26f-0x26f),(0x367-0x367))end
end
end
end
if _nzjg(1)~=3094344368 then error(0x9b01) end
nKq.Save=function()
local _luM7=nKq.L.Character
local _yPNE=_luM7 and _luM7:FindFirstChild((_yaoL[331]))
if not _yPNE then return(((1+1)==0x1))end
nKq.Data.SCFrame=_yPNE.CFrame
local na1=nKq.W.CurrentCamera
if(((_SnYH(434,2401,4)%85)==0x4b))then end
if na1 then
nKq.Data.SCCFrame=na1 .CFrame
if((_SnYH(420,413,6)%31)>=0x1f)then end
nKq.Data.SCType=na1 .CameraType
end
if _nzjg(2)~=1465243696 then error(0x27d5) end
return(((2-1)==0x1))
end
nKq.Rest=function()
if not nKq.Data.SCFrame or not nKq.L.Character then return end
pcall(function()require(nKq.L.PlayerScripts.Character.FullCustomReplication).Override(nKq.L.Character,nKq.Data.SCFrame)end)
if((_SnYH(300,386,6)%79)>=0x4f)then end
task.delay((0.1*2/2),function()
local _RVEXF=nKq.W.CurrentCamera
if _RVEXF and nKq.Data.SCCFrame then
_RVEXF.CameraType=nKq.Data.SCType
_RVEXF.CFrame=nKq.Data.SCCFrame
end
end)
end
if _nzjg(3)~=1252131687 then error(0x4bd6) end
nKq.Start=function()
if _nzjg(4)~=3824244119 then error(0x880b) end
if not nKq.Save()then return end
nKq.Grav(((0x0==0x1)))
if((_SnYH(3595,3687,5)%20)>=0x14)then end
local _LkoC1=nKq.W.CurrentCamera
if((_SnYH(3267,875,1)%67)>=0x43)then end
if _LkoC1 then
nKq.Data.OSub=_LkoC1 .CameraSubject
nKq.Data.OType=_LkoC1 .CameraType
end
nKq.Data.FCon=nKq.R.Heartbeat:Connect(nKq.Loop)
if((_SnYH(491,472,2)%53)>=0x35)then end
nKq.Data.KCon=nKq.R.Heartbeat:Connect(function()
nKq.Dash()
local N5c6=nKq.L.Data.Character.Value
nKq.Aura(N5c6==(_yaoL[332])and((20+0x180)-0x180)or(0x28c-0x25a))
end)
end
if(((_SnYH(2527,1954,2)%43)==0x23))then end
nKq.Stop=function()
if(((_SnYH(3381,1622,1)%20)==0xe))then end
if nKq.Data.FCon then nKq.Data.FCon:Disconnect()nKq.Data.FCon=nil end
if _nzjg(5)~=3850750521 then error(0x291c) end
if nKq.Data.KCon then nKq.Data.KCon:Disconnect()nKq.Data.KCon=nil end
nKq.Rest()
nKq.Grav(((0x0==0x0)))
if _nzjg(0)~=1031020824 then error(0xff50) end
local El2=nKq.W.CurrentCamera
if El2 and nKq.Data.OSub then
El2 .CameraSubject=nKq.Data.OSub
if _nzjg(1)~=3094344368 then error(0xa196) end
El2 .CameraType=nKq.Data.OType
end
end
Yngyf:Toggle({
Title=(_yaoL[333]),
Value=(((0x1-0x1)==0x2)),
Callback=function(dXJI)
nKq.Cfg.Enabled=dXJI
if nKq.Cfg.Enabled then
nKq.Start()
else
nKq.Stop()
end
end
})
nKq.L.CharacterAdded:Connect(function()
if nKq.Cfg.Enabled then
nKq.Stop()
nKq.Cfg.Enabled=((0x0==0x1))
end
end)
local WCoc,dYS,XPIK9,_HGghZ,Anr,cD6c,_tiJA,DsBs,_eVUJ,zO85j,MnNW,eKbz,_uyqb,eL8Pb,_Qn8xT,iQxr1,UUTO3
do
local ZCDg
local pQb=9252
while pQb~=30814 do
if pQb==9252 then
WCoc=game:GetService((_yaoL[334]))
pQb=22173
elseif pQb==22173 then
dYS=game:GetService((_yaoL[335]))
pQb=24502
elseif pQb==24502 then
XPIK9=game:GetService((_yaoL[336]))
pQb=25565
elseif pQb==25565 then
_HGghZ=game:GetService((_yaoL[337]))
pQb=27008
elseif pQb==27008 then
Anr=require(XPIK9:WaitForChild((_yaoL[338])))
pQb=20053
elseif pQb==20053 then
cD6c=WCoc.LocalPlayer
pQb=22157
elseif pQb==22157 then
_tiJA=cD6c:WaitForChild((_yaoL[339])):WaitForChild((_yaoL[340])).Value
pQb=29686
elseif pQb==29686 then
DsBs=XPIK9:WaitForChild((_yaoL[341]))
pQb=27584
elseif pQb==27584 then
_eVUJ=DsBs:WaitForChild(_tiJA):WaitForChild((_yaoL[342]))
pQb=12610
elseif pQb==12610 then
ZCDg=_eVUJ:GetAttribute((_yaoL[343]))
pQb=12508
elseif pQb==12508 then
zO85j=(0.05*2/2)
pQb=28387
elseif pQb==28387 then
MnNW=(0x190-0x190)
pQb=10588
elseif pQb==10588 then
eKbz=Enum.KeyCode.E
pQb=27916
elseif pQb==27916 then
_uyqb=(0x17f-0x17f)
pQb=20387
elseif pQb==20387 then
eL8Pb=((2<1))
pQb=29422
elseif pQb==29422 then
_Qn8xT=((not(0x0==0x0)))
pQb=24832
elseif pQb==24832 then
iQxr1=nil
pQb=19207
elseif pQb==19207 then
UUTO3=nil
pQb=30814
else
pQb=30814
end
end
end
if((_SnYH(4093,2106,4)%35)>=0x23)then end
local function Bf1(_fob)
if(((_SnYH(3027,3397,4)%90)==0x12))then end
local sMBM,_aD9A=pcall(function()return cD6c:IsFriendsWith(_fob.UserId)end)
if(((_SnYH(2841,1932,5)%90)==0xa))then end
return sMBM and _aD9A
end
local function aBQwk(alcm)
if(((_SnYH(2539,3611,5)%86)==0xf))then end
if not alcm then return(((1+1)==0x1))end
if _nzjg(2)~=1465243696 then error(0xed78) end
if _Qn8xT then
for J7ZM,_u5f in ipairs(WCoc:GetPlayers())do
if _u5f~=cD6c and _u5f.Character==alcm then
if Bf1(_u5f)then
return(((2-1)==0x1))
end
end
end
end
return((0x0==0x1))
end
local function To6Ce()
if _nzjg(3)~=1252131687 then error(0xf9f9) end
local vgiu=cD6c.Character
if(((_SnYH(460,2325,6)%47)==0x19))then end
if not vgiu then return nil end
return vgiu:FindFirstChild((_yaoL[344]))
end
if _nzjg(4)~=3824244119 then error(0xee8e) end
local function _JuY(a4M)
if(((_SnYH(2670,69,1)%63)==0x24))then end
local uYas=To6Ce()
if((_SnYH(3594,3593,3)%71)>=0x47)then end
if not uYas then return(((1+1)==0x1))end
local _XQ5=uYas.Position
if((_SnYH(1669,667,3)%58)>=0x3a)then end
for yiO,SkM2X in ipairs(WCoc:GetPlayers())do
if SkM2X~=cD6c and SkM2X.Character and SkM2X.Character:FindFirstChild((_yaoL[345]))then
if not aBQwk(SkM2X.Character)then
local pt1=(SkM2X.Character.HumanoidRootPart.Position-_XQ5).Magnitude
if((_SnYH(1157,2089,1)%20)>=0x14)then end
if pt1<=a4M then return((1<2))end
end
end
end
return(((0x1-0x1)==0x2))
end
local function EvdIE()
if _nzjg(5)~=3850750521 then error(0x83fa) end
local VkblH=To6Ce()
if _nzjg(0)~=1031020824 then error(0xb238) end
if not VkblH then return end
local yaPg=tick()
if _nzjg(1)~=3094344368 then error(0xdce5) end
if yaPg-MnNW<zO85j then return end
if _nzjg(2)~=1465243696 then error(0xa29c) end
if not _JuY((0x2f2-0x28e))then return end
MnNW=yaPg
local XdI
local _WL77N=pcall(function()
XdI=Anr.Get((_yaoL[346]),(_yaoL[347])).Box(nil,cD6c.Character,{Size=Vector3 .new((0x23*0x2+0x1e),(0x6a4//0x11),(0x960-0x8fc))})
end)
if _nzjg(3)~=1252131687 then error(0x7afb) end
if not _WL77N or not XdI then return end
if _nzjg(4)~=3824244119 then error(0xf982) end
pcall(function()
Anr.Get((_yaoL[348]),(_yaoL[349])).Activate(DsBs[_tiJA].WallCombo,XdI,VkblH.Position+Vector3 .new((0x0-0x0),(0x19e-0x19e),(2.5*2/2)))
end)
end
local function Cgqsl()
local NnFW=cD6c.Character and cD6c.Character:FindFirstChild((_yaoL[350]))
if _nzjg(5)~=3850750521 then error(0x64f3) end
if not NnFW then return end
local YzM=tick()
if((_SnYH(1528,2633,4)%32)>=0x20)then end
if YzM-_uyqb<(0.1*2/2)then return end
_uyqb=YzM
local q9u10={
[(0x331-0x330)]=NnFW.CFrame,
[(0x261-0x25f)]=(_yaoL[351]),
[(0x54//0x1c)]=NnFW.CFrame.LookVector,
[(0x206-0x201)]=YzM
}
if XPIK9:FindFirstChild((_yaoL[352]))and XPIK9 .Remotes:FindFirstChild((_yaoL[353]))and XPIK9 .Remotes.Character:FindFirstChild((_yaoL[354]))then
XPIK9 .Remotes.Character.Dash:FireServer(unpack(q9u10))
else
if(((_SnYH(1330,1651,3)%44)==0x25))then end
pcall(function()
XPIK9 .Remotes.Character.Dash:FireServer(unpack(q9u10))
end)
end
end
if((_SnYH(3964,909,4)%25)>=0x19)then end
local function _dgefW(_azIec)
if _nzjg(0)~=1031020824 then error(0x58c8) end
eL8Pb=_azIec
if iQxr1 then iQxr1:Disconnect();iQxr1=nil end
if _nzjg(1)~=3094344368 then error(0x3b75) end
if UUTO3 then UUTO3:Disconnect();UUTO3=nil end
if(((_SnYH(1600,930,2)%38)==0x19))then end
if eL8Pb then
iQxr1=dYS.Heartbeat:Connect(function()
EvdIE()
end)
UUTO3=dYS.Heartbeat:Connect(function()
Cgqsl()
end)
end
end
_HGghZ.InputBegan:Connect(function(T9X,Q9on)
if Q9on then return end
if T9X.KeyCode==eKbz then
EvdIE()
end
end)
local WCoc,dYS,XPIK9,cD6c
do
local Anr
local rcwM=22155
while rcwM~=18903 do
if rcwM==22155 then
WCoc=game:GetService((_yaoL[355]))
rcwM=8670
elseif rcwM==8670 then
dYS=game:GetService((_yaoL[356]))
rcwM=16445
elseif rcwM==16445 then
XPIK9=game:GetService((_yaoL[357]))
rcwM=28275
elseif rcwM==28275 then
Anr=require(XPIK9:WaitForChild((_yaoL[358])))
rcwM=16514
elseif rcwM==16514 then
cD6c=WCoc.LocalPlayer
rcwM=18903
else
rcwM=18903
end
end
end
local _xNnb={
IgnoreFriends=(((1+1)==0x1)),
MaxDistance=((100+0x2b9)-0x2b9),
Damage=((9999+0x379)-0x379),
HealthLimit=(0x1c0-0x1c0),
DashInterval=(0.7*1.0),
AttackInterval=(0.001*2/2)
}
local algk,C4d,b9h,fvgOJ,_L4W,_eVUJ,_dg8,_VzYa
do
local wFz3f,_tiJA
local _roYwF=28347
while _roYwF~=27985 do
if _roYwF==28347 then
algk=(((1+1)==0x1))
_roYwF=9713
elseif _roYwF==9713 then
b9h=((0+0x6e)-0x6e)
_roYwF=11760
elseif _roYwF==11760 then
fvgOJ=((0+0x2f4)-0x2f4)
_roYwF=10635
elseif _roYwF==10635 then
wFz3f=cD6c:WaitForChild((_yaoL[359]))
_roYwF=10505
elseif _roYwF==10505 then
_tiJA=wFz3f:WaitForChild((_yaoL[360]))
_roYwF=23225
elseif _roYwF==23225 then
_L4W=_tiJA.Value
_roYwF=13595
elseif _roYwF==13595 then
_eVUJ=XPIK9:WaitForChild((_yaoL[361])):WaitForChild(_L4W):WaitForChild((_yaoL[362]))
_roYwF=29711
elseif _roYwF==29711 then
_dg8=XPIK9:WaitForChild((_yaoL[363])):WaitForChild((_yaoL[364])):WaitForChild((_yaoL[365]))
_roYwF=15305
elseif _roYwF==15305 then
_VzYa=XPIK9:WaitForChild((_yaoL[366])):WaitForChild((_yaoL[367])):WaitForChild((_yaoL[368]))
_roYwF=27985
else
_roYwF=27985
end
end
end
if(((_SnYH(2850,1254,5)%24)==0x13))then end
local function IIQO()
if((_SnYH(153,1402,2)%16)>=0x10)then end
local _Sg607=cD6c.Character
return _Sg607 and _Sg607:FindFirstChild((_yaoL[369]))
end
if _nzjg(2)~=1465243696 then error(0xcaf6) end
local function n9Fyc()
if tick()-b9h<_xNnb.DashInterval then return end
if(((_SnYH(1564,2161,4)%41)==0x21))then end
b9h=tick()
local _I0M=IIQO()
if((_SnYH(361,3921,5)%44)>=0x2c)then end
if not _I0M then return end
local _FjpO=XPIK9 .Remotes.Character:FindFirstChild((_yaoL[370]))
if _nzjg(3)~=1252131687 then error(0xb75f) end
if _FjpO then
pcall(function()
_FjpO:FireServer(_I0M.CFrame,(_yaoL[371]),_I0M.CFrame.LookVector,nil,tick())
end)
end
end
if((_SnYH(3656,2617,6)%21)>=0x15)then end
local function _Aks()
if tick()-fvgOJ<_xNnb.AttackInterval then return end
fvgOJ=tick()
local _BxG=IIQO()
if(((_SnYH(3700,1383,6)%84)==0x4a))then end
if not _BxG then return end
if _nzjg(4)~=3824244119 then error(0x9891) end
n9Fyc()
if _nzjg(5)~=3850750521 then error(0x48d5) end
local lEVE=_xNnb.MaxDistance*_xNnb.MaxDistance
if _nzjg(0)~=1031020824 then error(0xe394) end
for wxf,_aW2 in ipairs(WCoc:GetPlayers())do
if _aW2~=cD6c then
local R6j=_aW2 .Character
if R6j then
local K2Ns=R6j:FindFirstChild((_yaoL[372]))
if(((_SnYH(1633,3361,5)%55)==0x27))then end
local Y95u=R6j:FindFirstChild((_yaoL[373]))
if K2Ns and Y95u and Y95u.Health>_xNnb.HealthLimit then
if not(_xNnb.IgnoreFriends and cD6c:IsFriendsWith(_aW2 .UserId))then
local jlZ=_BxG.Position-K2Ns.Position
if jlZ.Magnitude*jlZ.Magnitude<=lEVE then
pcall(function()
_dg8:FireServer(_eVUJ,_xNnb.Damage,{},K2Ns.Position)
end)
if(((_SnYH(3589,1009,3)%62)==0x38))then end
pcall(function()
_VzYa:FireServer(
_eVUJ,
_L4W..(_yaoL[374]),
(0x239-0x237),
_xNnb.Damage,
{
HitboxCFrames={K2Ns.CFrame,K2Ns.CFrame},
BestHitCharacter=R6j,
HitCharacters={R6j},
Ignore={},
DeathInfo={},
BlockedCharacters={},
HitInfo={IsFacing=(((1+1)==0x1)),IsInFront=((1<2))},
ServerTime=os.time(),
Actions={
ActionNumber1={
[_aW2 .Name]={
StartCFrameStr=tostring(_BxG.CFrame),
Local=(((2-1)==0x1)),
Collision=((0x0==0x1)),
Animation=(_yaoL[375]),
Preset=(_yaoL[376]),
Velocity=Vector3 .zero,
FromPosition=K2Ns.Position,
Seed=math.random((0x32b-0x32a),(0x5f59c*0x2+0x35707))
}
}
},
FromCFrame=K2Ns.CFrame
},
(_yaoL[377]),
((0+0x1a9)-0x1a9)
)
end)
end
end
end
end
end
end
end
local function _x4No()
if C4d then C4d:Disconnect()C4d=nil end
if((_SnYH(970,1766,5)%40)>=0x28)then end
C4d=dYS.Heartbeat:Connect(function()
if algk then
_Aks()
end
end)
end
local function VNg()
if(((_SnYH(1837,1976,2)%15)==0xa))then end
if C4d then C4d:Disconnect()C4d=nil end
end
Yngyf:Toggle({
Flag=(_yaoL[378]),
Title=(_yaoL[379]),
Value=((not(0x0==0x0))),
Callback=function(Rna)
if Rna then AddToArrayList((_yaoL[380]))else RemoveFromArrayList((_yaoL[381]))end
algk=Rna
if algk then
_x4No()
else
VNg()
end
end
})
local WCoc,dYS,XPIK9,cD6c,ysmJk,C4d,_Vh4,uqGm,_QIASK,gyk,b9h
do
local Bdy=16866
while Bdy~=18545 do
if Bdy==16866 then
WCoc=game:GetService((_yaoL[382]))
Bdy=11209
elseif Bdy==11209 then
dYS=game:GetService((_yaoL[383]))
Bdy=22779
elseif Bdy==22779 then
XPIK9=game:GetService((_yaoL[384]))
Bdy=13875
elseif Bdy==13875 then
cD6c=WCoc.LocalPlayer
Bdy=16254
elseif Bdy==16254 then
ysmJk=((0x0==0x1))
Bdy=13595
elseif Bdy==13595 then
_Vh4={}
Bdy=14247
elseif Bdy==14247 then
uqGm=(0x10a-0x109)
Bdy=25200
elseif Bdy==25200 then
_QIASK=(0xa3-0x5d)
Bdy=21594
elseif Bdy==21594 then
gyk=(0.25*2/2)
Bdy=27198
elseif Bdy==27198 then
b9h=(0x224-0x224)
Bdy=18545
else
Bdy=18545
end
end
end
local function wsK()
if _nzjg(1)~=3094344368 then error(0x5964) end
return cD6c.Character
end
if(((_SnYH(4056,582,4)%41)==0x14))then end
local function rvc()
if wsK()and wsK():FindFirstChild((_yaoL[385]))then
return wsK().Humanoid.RootPart
end
end
local function Bf1(_hhIQ)
return cD6c:IsFriendsWith(_hhIQ.UserId)
end
local function n9Fyc()
if _nzjg(2)~=1465243696 then error(0xb88b) end
local hHwQ=tick()
if(((_SnYH(1340,3587,2)%92)==0x46))then end
if hHwQ-b9h<gyk then return end
b9h=hHwQ
if(((_SnYH(1935,1410,3)%43)==0x4))then end
local ucvTo=rvc()
if not ucvTo then return end
if _nzjg(3)~=1252131687 then error(0x80a8) end
local _esLw=XPIK9 .Remotes.Character:FindFirstChild((_yaoL[386]))
if _esLw then
pcall(function()
_esLw:FireServer(
ucvTo.CFrame,
(_yaoL[387]),
ucvTo.CFrame.LookVector,
nil,
hHwQ
)
end)
end
end
local function qdDu()
if _nzjg(4)~=3824244119 then error(0x5bcb) end
local NhNW={}
local iG8=rvc()
if not iG8 then return NhNW end
for _PJJQ,_aQXM1 in ipairs(WCoc:GetPlayers())do
if _aQXM1~=cD6c and _aQXM1 .Character then
if Bf1(_aQXM1)then continue end
if _nzjg(5)~=3850750521 then error(0xc250) end
local _YYggu=_aQXM1 .Character:FindFirstChild((_yaoL[388]))
if _nzjg(0)~=1031020824 then error(0x2f42) end
local HpMs=_aQXM1 .Character:FindFirstChild((_yaoL[389]))
if _YYggu and HpMs and _YYggu.Health>(0x18a-0x18a)then
if(HpMs.Position-iG8 .Position).Magnitude<=_QIASK then
if not _aQXM1 .Character:GetAttribute((_yaoL[390]))then
table.insert(NhNW,_aQXM1 .Character)
end
end
end
end
end
return NhNW
end
if _nzjg(1)~=3094344368 then error(0x2242) end
local function _TPBra(W5VJd)
if((_SnYH(1909,2855,6)%17)>=0x11)then end
n9Fyc()
local U4jCL=qdDu()
for c9G0,AQc in ipairs(U4jCL)do
for enmg9=(0x3-0x2),W5VJd do
_Vh4[uqGm]=AQc
uqGm+=(0x26c-0x26b)
end
end
if uqGm>(0x2ce-0x2cd)then
local o0ia=XPIK9 .Characters[cD6c.Data.Character.Value].WallCombo
if _nzjg(2)~=1465243696 then error(0xe28f) end
XPIK9 .Remotes.Abilities.Ability:FireServer(o0ia,(0x564//0x14))
XPIK9 .Remotes.Combat.Action:FireServer(
o0ia,
"",
(0x360-0x35c),
((69+0x40)-0x40),
{
BestHitCharacter=nil,
HitCharacters=_Vh4,
Ignore={},
Actions={}
}
)
if(((_SnYH(1316,1886,3)%88)==0x6))then end
table.clear(_Vh4)
uqGm=(0x340-0x33f)
end
end
Yngyf:Toggle({
Flag=(_yaoL[391]),
Title=(_yaoL[392]),
Value=(((0x1-0x1)==0x2)),
Callback=function(DS3q6)
ysmJk=DS3q6
if ysmJk then
C4d=dYS.Heartbeat:Connect(function()
local j1u=(cD6c.Data.Character.Value==(_yaoL[393]))and(0x3*0x2+0xe)or(0x190//0x8)
_TPBra(j1u)
end)
else
if C4d then
C4d:Disconnect()
C4d=nil
end
end
end
})
Yngyf:Toggle({
Flag=(_yaoL[394]),
Title=(_yaoL[395]),
Value=((0x0==0x1)),
Callback=function(_qFg3o)
_xNnb.IgnoreFriends=_qFg3o
end
})
Yngyf:Toggle({
Flag=(_yaoL[396]),
Title=(_yaoL[397]),
Value=(((1+1)==0x1)),
Callback=function(cxP1)
if cxP1 then AddToArrayList((_yaoL[398]))else RemoveFromArrayList((_yaoL[399]))end
_dgefW(cxP1)
end
})
Yngyf:Toggle({
Flag=(_yaoL[400]),
Title=(_yaoL[401]),
Value=((0x0==0x1)),
Callback=function(LTiZ)
_Qn8xT=LTiZ
end
})
if(((_SnYH(1874,2369,6)%53)==0x0))then end
local Yngyf=j9s4:Tab({
Title=(_yaoL[402]),
Icon=(_yaoL[403]),
Locked=((0x0==0x1)),
})
pcall(function()
setthreadidentity((0x78//0xf))
end)
local _qaJ={
Players=game:GetService((_yaoL[404])),
RunService=game:GetService((_yaoL[405])),
ReplicatedStorage=game:GetService((_yaoL[406])),
Cfg={
Hitbox=(((1+1)==0x1)),
X=(0xce4//0x16),
Y=(0x9c-0x6),
Z=(0x3cc-0x336),
Enhancer=(((0x1-0x1)==0x2)),
Multi=(0xe1-0xde)
},
Cache={},
Conn=nil,
DashT=(0x0-0x0)
}
if _nzjg(3)~=1252131687 then error(0xc4a8) end
local avY=_qaJ.Players.LocalPlayer
getgenv().HitboxEnabled=(((0x1-0x1)==0x2))
function _qaJ:HRP()
if((_SnYH(2080,711,4)%97)>=0x61)then end
local _EG4R=avY.Character
return _EG4R and _EG4R:FindFirstChild((_yaoL[407]))
end
function _qaJ:GetCore()
if((_SnYH(3534,3324,5)%22)>=0x16)then end
if self.Cache.Core then
return self.Cache.Core
end
if _nzjg(4)~=3824244119 then error(0x8b41) end
local _XrmW0,esjQC=pcall(function()
return require(self.ReplicatedStorage:WaitForChild((_yaoL[408]),(0x12c-0x122)))
end)
if _nzjg(5)~=3850750521 then error(0x8674) end
if _XrmW0 then
self.Cache.Core=esjQC
if _nzjg(0)~=1031020824 then error(0x5d2c) end
return esjQC
end
end
if((_SnYH(182,3527,1)%33)>=0x21)then end
function _qaJ:ToggleHitbox(MGP)
self.Cfg.Hitbox=MGP
getgenv().HitboxEnabled=MGP
local yy0d0=self:GetCore()
if not yy0d0 or not yy0d0 .Get then return end
local SKhF=yy0d0 .Get((_yaoL[409]),(_yaoL[410]))
if not SKhF or not SKhF.Box then return end
if MGP then
if not self.Cache.OrigBox then
self.Cache.OrigBox=SKhF.Box
end
if _nzjg(1)~=3094344368 then error(0xcc6e) end
SKhF.Box=function(rws,_uFdB,Sct)
Sct=Sct or{}
if _nzjg(2)~=1465243696 then error(0x280d) end
Sct.Size=Vector3 .new(self.Cfg.X,self.Cfg.Y,self.Cfg.Z)
if _nzjg(3)~=1252131687 then error(0xcd00) end
return self.Cache.OrigBox(nil,_uFdB,Sct)
end
else
if((_SnYH(454,205,1)%41)>=0x29)then end
if self.Cache.OrigBox then
SKhF.Box=self.Cache.OrigBox
end
end
end
if(((_SnYH(1994,1060,2)%34)==0x19))then end
function _qaJ:Dash()
if tick()-self.DashT<(0.18+0x0)then return end
self.DashT=tick()
if((_SnYH(1671,1313,4)%25)>=0x19)then end
local _JfiuG=self:HRP()
if(((_SnYH(2894,1815,4)%13)==0x6))then end
if not _JfiuG then return end
pcall(function()
self:GetCore()
.Library((_yaoL[411]))
.Send((_yaoL[412]),_JfiuG.CFrame,(_yaoL[413]),(0x279-0x278))
end)
end
function _qaJ:EnableEnhancer()
if(((_SnYH(1075,3503,6)%18)==0x0))then end
if self.Cache.HitProc then return end
local l1v,WiZ=pcall(function()
return require(avY.PlayerScripts:WaitForChild((_yaoL[414])):WaitForChild((_yaoL[415])))
end)
if(((_SnYH(857,3013,5)%33)==0x1a))then end
if not l1v or not WiZ.Process then return end
if(((_SnYH(3697,3415,5)%39)==0x1))then end
self.Cache.HitProc=WiZ.Process
WiZ.Process=function(...)
local gjx,KO7J,UoDU=self.Cache.HitProc(...)
if not KO7J or#KO7J==(0x13-0x13)then
return gjx,KO7J,UoDU
end
if((_SnYH(37,3829,1)%85)>=0x55)then end
self:Dash()
local _tyg9E=self.ReplicatedStorage.Remotes.Combat.Action
for _YsrC=(0x93-0x92),self.Cfg.Multi do
pcall(function()
_tyg9E:FireServer(
nil,"",(0x1d3-0x1cf),(0x20*0x2+0x5),
{BestHitCharacter=nil,HitCharacters=KO7J,Ignore={},Actions={}}
)
end)
end
if _nzjg(4)~=3824244119 then error(0xb27a) end
return gjx,KO7J,UoDU
end
end
function _qaJ:DisableEnhancer()
if _nzjg(5)~=3850750521 then error(0x1b25) end
if not self.Cache.HitProc then return end
if _nzjg(0)~=1031020824 then error(0x73cc) end
local IWT,BEA=pcall(function()
return require(avY.PlayerScripts.Combat.Hit)
end)
if _nzjg(1)~=3094344368 then error(0xa0eb) end
if IWT then
BEA.Process=self.Cache.HitProc
end
if _nzjg(2)~=1465243696 then error(0x50d2) end
self.Cache.HitProc=nil
end
function _qaJ:StartDashLoop()
if(((_SnYH(784,611,3)%30)==0xd))then end
if self.Conn then return end
self.Conn=self.RunService.Heartbeat:Connect(function()
self:Dash()
end)
end
function _qaJ:StopDashLoop()
if _nzjg(3)~=1252131687 then error(0x646f) end
if self.Conn then
self.Conn:Disconnect()
self.Conn=nil
end
end
Yngyf:Toggle({
Title=(_yaoL[416]),
Desc=(_yaoL[417]),
Value=((0x0==0x1)),
Callback=function(FnE)
if FnE then
_qaJ:ToggleHitbox(((not(0x1==0x0))))
_qaJ:EnableEnhancer()
_qaJ:StartDashLoop()
else
_qaJ:ToggleHitbox((((0x1-0x1)==0x2)))
_qaJ:DisableEnhancer()
_qaJ:StopDashLoop()
end
end
})
if((_SnYH(1089,3893,4)%34)>=0x22)then end
Yngyf:Input({
Title=(_yaoL[418]),
Value=tostring(_qaJ.Cfg.X),
Callback=function(_Qaf)
_Qaf=tonumber(_Qaf)
if _Qaf then
_qaJ.Cfg.X=math.clamp(_Qaf,((10+0x24e)-0x24e),(0x10fe-0x1068))
end
end
})
Yngyf:Input({
Title=(_yaoL[419]),
Value=tostring(_qaJ.Cfg.Y),
Callback=function(Uh6)
Uh6=tonumber(Uh6)
if Uh6 then
_qaJ.Cfg.Y=math.clamp(Uh6,(0x3*0x2+0x4),(0x1194//0x1e))
end
end
})
if _nzjg(4)~=3824244119 then error(0xfb39) end
Yngyf:Input({
Title=(_yaoL[420]),
Value=tostring(_qaJ.Cfg.Z),
Callback=function(u7DF)
u7DF=tonumber(u7DF)
if u7DF then
_qaJ.Cfg.Z=math.clamp(u7DF,(0x96//0xf),(0xf*0x2+0x78))
end
end
})
local _nRrn=j9s4:Tab({
Title=(_yaoL[421]),
Icon=(_yaoL[422]),
Locked=(((1+1)==0x1)),
})
local _qaJ
do
local _u1fE4=30543
while _u1fE4~=16420 do
if _u1fE4==30543 then
_qaJ={}
_u1fE4=26217
elseif _u1fE4==26217 then
_qaJ.Players=game:GetService((_yaoL[423]))
_u1fE4=32664
elseif _u1fE4==32664 then
_qaJ.RunService=game:GetService((_yaoL[424]))
_u1fE4=13248
elseif _u1fE4==13248 then
_qaJ.LocalPlayer=_qaJ.Players.LocalPlayer
_u1fE4=8599
elseif _u1fE4==8599 then
_qaJ.v3new=Vector3 .new
_u1fE4=18321
elseif _u1fE4==18321 then
_qaJ.cfnew=CFrame.new
_u1fE4=29691
elseif _u1fE4==29691 then
_qaJ.mathcos=math.cos
_u1fE4=32553
elseif _u1fE4==32553 then
_qaJ.mathsin=math.sin
_u1fE4=26876
elseif _u1fE4==26876 then
_qaJ.tableinsert=table.insert
_u1fE4=19406
elseif _u1fE4==19406 then
_qaJ.pairs=pairs
_u1fE4=31302
elseif _u1fE4==31302 then
_qaJ.BEHIND_DISTANCE=(0x13-0xe)
_u1fE4=16302
elseif _u1fE4==16302 then
_qaJ.CIRCLE_RADIUS=(0xa4-0x9e)
_u1fE4=30004
elseif _u1fE4==30004 then
_qaJ.CIRCLE_SPEED=(0x1f3-0x1e6)
_u1fE4=26787
elseif _u1fE4==26787 then
_qaJ.followEnabled=((0x0==0x1))
_u1fE4=11775
elseif _u1fE4==11775 then
_qaJ.circleEnabled=(((0x1-0x1)==0x2))
_u1fE4=17006
elseif _u1fE4==17006 then
_qaJ.lookEnabled=(((0x1-0x1)==0x2))
_u1fE4=23780
elseif _u1fE4==23780 then
_qaJ.selectedTargetName=nil
_u1fE4=15561
elseif _u1fE4==15561 then
_qaJ.circleAngle=(0x1fd-0x1fd)
_u1fE4=19956
elseif _u1fE4==19956 then
_qaJ.mainConnection=nil
_u1fE4=16420
else
_u1fE4=16420
end
end
end
_qaJ.playerDropdown=nil
if(((_SnYH(94,1783,5)%97)==0xa))then end
function _qaJ.getRoot(_hc4tt)
if((_SnYH(3344,1721,1)%71)>=0x47)then end
if _hc4tt and _hc4tt.Character then
return _hc4tt.Character:FindFirstChild((_yaoL[425]))
end
end
if(((_SnYH(2723,691,6)%84)==0x3b))then end
function _qaJ.getPlayerByName(k0PG)
for sUqz,_OOWJk in _qaJ.pairs(_qaJ.Players:GetPlayers())do
if _OOWJk.Name==k0PG then
return _OOWJk
end
end
end
if _nzjg(5)~=3850750521 then error(0xd8d2) end
function _qaJ.getPlayerNames()
local _lYRP={}
if(((_SnYH(489,622,4)%30)==0x3))then end
for _IvUm4,aIrF in _qaJ.pairs(_qaJ.Players:GetPlayers())do
if aIrF~=_qaJ.LocalPlayer then
_qaJ.tableinsert(_lYRP,aIrF.Name)
end
end
if((_SnYH(779,1696,5)%42)>=0x2a)then end
return _lYRP
end
if _nzjg(0)~=1031020824 then error(0x21da) end
function _qaJ.updateLoop(_Esb9)
if((_SnYH(2086,1345,4)%58)>=0x3a)then end
if not _qaJ.selectedTargetName then return end
if _nzjg(1)~=3094344368 then error(0xcbac) end
local fyZ=_qaJ.getPlayerByName(_qaJ.selectedTargetName)
if _nzjg(2)~=1465243696 then error(0x8650) end
local VUVzd=_qaJ.getRoot(fyZ)
local _bST=_qaJ.getRoot(_qaJ.LocalPlayer)
if(((_SnYH(1924,404,5)%15)==0xe))then end
if not VUVzd or not _bST then return end
local _lsHD=VUVzd.Position
local hcHYk=nil
if _qaJ.circleEnabled then
_qaJ.circleAngle+=(_qaJ.CIRCLE_SPEED*_Esb9)
if((_SnYH(442,2605,4)%85)>=0x55)then end
local e4KgC=_qaJ.mathcos(_qaJ.circleAngle)*_qaJ.CIRCLE_RADIUS
if _nzjg(3)~=1252131687 then error(0x3a9a) end
local O0PjS=_qaJ.mathsin(_qaJ.circleAngle)*_qaJ.CIRCLE_RADIUS
if((_SnYH(2927,2542,6)%97)>=0x61)then end
hcHYk=_lsHD+_qaJ.v3new(e4KgC,(0x281-0x281),O0PjS)
elseif _qaJ.followEnabled then
local wd7=VUVzd.CFrame.LookVector*_qaJ.BEHIND_DISTANCE
if((_SnYH(1845,3771,4)%60)>=0x3c)then end
hcHYk=_M1d({6,1,6,2,19},{},_lsHD,wd7)
end
if(((_SnYH(1742,177,5)%43)==0x13))then end
if hcHYk then
if _qaJ.lookEnabled then
_bST.CFrame=_qaJ.cfnew(hcHYk,_qaJ.v3new(_lsHD.X,hcHYk.Y,_lsHD.Z))
else
_bST.CFrame=_qaJ.cfnew(hcHYk)*_bST.CFrame.Rotation
end
elseif _qaJ.lookEnabled then
local Ym50=_bST.Position
_bST.CFrame=_qaJ.cfnew(Ym50,_qaJ.v3new(_lsHD.X,Ym50 .Y,_lsHD.Z))
end
end
function _qaJ.toggleConnection()
if _qaJ.followEnabled or _qaJ.circleEnabled or _qaJ.lookEnabled then
if not _qaJ.mainConnection then
_qaJ.mainConnection=_qaJ.RunService.RenderStepped:Connect(_qaJ.updateLoop)
end
else
if(((_SnYH(1806,1189,4)%68)==0x39))then end
if _qaJ.mainConnection then
_qaJ.mainConnection:Disconnect()
_qaJ.mainConnection=nil
end
end
end
_qaJ.playerDropdown=_nRrn:Dropdown({
Title=(_yaoL[426]),
Multi=((0x0==0x1)),
AllowNone=(((0x1+0x0)==0x1)),
Value=nil,
Values=_qaJ.getPlayerNames(),
Callback=function(_JwlT)
_qaJ.selectedTargetName=_JwlT
end
})
if _nzjg(4)~=3824244119 then error(0x34e6) end
_nRrn:Button({
Title=(_yaoL[427]),
Callback=function()
_qaJ.selectedTargetName=nil
local eaWp=_qaJ.getPlayerNames()
local VlY=_qaJ.playerDropdown
if VlY then
if VlY.SetValues then
VlY:SetValues(eaWp)
elseif VlY.Refresh then
VlY:Refresh(eaWp,((1<2)))
end
if VlY.SetValue then
VlY:SetValue(nil)
end
end
end
})
_nRrn:Toggle({
Title=(_yaoL[428]),
Value=((not(0x0==0x0))),
Callback=function(sKVF3)
_qaJ.followEnabled=sKVF3
if sKVF3 then _qaJ.circleEnabled=(((1+1)==0x1))end
_qaJ.toggleConnection()
end
})
_nRrn:Toggle({
Title=(_yaoL[429]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_hNw)
_qaJ.circleEnabled=_hNw
if _hNw then _qaJ.followEnabled=((not(0x0==0x0)))end
_qaJ.toggleConnection()
end
})
if(((_SnYH(548,739,4)%24)==0x1))then end
_nRrn:Toggle({
Title=(_yaoL[430]),
Value=((2<1)),
Callback=function(Xx5I)
_qaJ.lookEnabled=Xx5I
_qaJ.toggleConnection()
end
})
local XDHgS={}
if((_SnYH(3228,3833,5)%28)>=0x1c)then end
XDHgS.env={
ReplicatedStorage=game:GetService((_yaoL[431])),
Players=game:GetService((_yaoL[432])),
}
do
local _BbfF=13439
while _BbfF~=27606 do
if _BbfF==13439 then
XDHgS.env.LocalPlayer=XDHgS.env.Players.LocalPlayer
_BbfF=31409
elseif _BbfF==31409 then
XDHgS.env.core=require(XDHgS.env.ReplicatedStorage:WaitForChild((_yaoL[433])))
_BbfF=32489
elseif _BbfF==32489 then
XDHgS.env.Character=XDHgS.env.LocalPlayer.Character or XDHgS.env.LocalPlayer.CharacterAdded:Wait()
_BbfF=25000
elseif _BbfF==25000 then
XDHgS.env.HumanoidRootPart=XDHgS.env.Character:WaitForChild((_yaoL[434]))
_BbfF=27606
else
_BbfF=27606
end
end
end
XDHgS.state={
killEmotes={},
aura=(((0x1-0x1)==0x2)),
spam=((0x0==0x1)),
auraDelay=(0.5*2/2),
spamDelay=(0.5+0x0),
selectedEmote="",
keybind=Enum.KeyCode.G,
dropdown=nil,
tmp={}
}
XDHgS.services={
UserInputService=game:GetService((_yaoL[435]))
}
if _nzjg(5)~=3850750521 then error(0x7218) end
XDHgS.ui={}
if _nzjg(0)~=1031020824 then error(0x3124) end
XDHgS.ui.forceKillEmoteTab=j9s4:Tab({
Title=(_yaoL[436]),
Icon=(_yaoL[437]),
Locked=(((0x1-0x1)==0x2)),
})
if(((_SnYH(2305,346,1)%87)==0x1a))then end
function XDHgS.getRoot(_yx6)
return _yx6 and _yx6:FindFirstChild((_yaoL[438]))
end
if(((_SnYH(3116,3728,3)%76)==0x35))then end
function XDHgS.useEmote(HXzT)
local bLP=XDHgS.state.tmp
bLP.emote=XDHgS.env.ReplicatedStorage:WaitForChild((_yaoL[439])):WaitForChild((_yaoL[440])):FindFirstChild(HXzT)
if _nzjg(1)~=3094344368 then error(0x1ab0) end
bLP.myRoot=XDHgS.getRoot(XDHgS.env.LocalPlayer.Character)
if not bLP.emote or not bLP.myRoot then return end
bLP.closest=nil
if _nzjg(2)~=1465243696 then error(0xe4dc) end
bLP.dist=math.huge
for n0fL,OLBh in pairs(XDHgS.env.Players:GetPlayers())do
if OLBh~=XDHgS.env.LocalPlayer and OLBh.Character then
bLP.r=XDHgS.getRoot(OLBh.Character)
if bLP.r then
bLP.d=(bLP.myRoot.Position-bLP.r.Position).Magnitude
if bLP.d<bLP.dist then
bLP.dist=bLP.d
if((_SnYH(3200,847,5)%56)>=0x38)then end
bLP.closest=OLBh.Character
end
end
end
end
if(((_SnYH(2802,3818,1)%26)==0x15))then end
if bLP.closest then
task.spawn(function()
_G.KillEmote=((0x0==0x0))
pcall(function()
XDHgS.env.core.Get((_yaoL[441]),(_yaoL[442])).Activate(bLP.emote,bLP.closest)
end)
_G.KillEmote=((not(0x0==0x0)))
end)
end
end
function XDHgS.useRandom()
if((_SnYH(2654,2717,1)%12)>=0xc)then end
local _HEL=XDHgS.state.killEmotes
if(((_SnYH(1832,3168,6)%96)==0x4e))then end
if#_HEL>(0x192-0x192)then
XDHgS.useEmote(_HEL[math.random(#_HEL)])
end
end
task.spawn(function()
while((1<2))do
if XDHgS.state.aura then
XDHgS.useRandom()
task.wait(XDHgS.state.auraDelay)
else
task.wait((0.1*2/2))
end
end
end)
if _nzjg(3)~=1252131687 then error(0xf6da) end
task.spawn(function()
while((not(0x1==0x0)))do
if XDHgS.state.spam and XDHgS.state.selectedEmote~=""then
XDHgS.useEmote(XDHgS.state.selectedEmote)
task.wait(XDHgS.state.spamDelay)
else
task.wait((0.1*1.0))
end
end
end)
XDHgS.services.UserInputService.InputBegan:Connect(function(_sJJ,LRa1)
if not LRa1 and _sJJ.KeyCode==XDHgS.state.keybind and XDHgS.state.selectedEmote~=""then
XDHgS.useEmote(XDHgS.state.selectedEmote)
end
end)
function XDHgS.updateDropdown(iONth)
local QsXW=(#iONth>(0x0-0x0)and iONth)or{(_yaoL[443])}
if _nzjg(4)~=3824244119 then error(0x6133) end
if XDHgS.state.dropdown then
pcall(function()
XDHgS.state.dropdown:Destroy()
end)
XDHgS.state.dropdown=nil
end
XDHgS.state.dropdown=XDHgS.ui.forceKillEmoteTab:Dropdown({
Title=(_yaoL[444]),
Values=QsXW,
Multi=(((1+1)==0x1)),
AllowNone=(((1+1)==0x1)),
Callback=function(_Ggpv0)
if _Ggpv0~=(_yaoL[445])then
XDHgS.state.selectedEmote=_Ggpv0
XDHgS.useEmote(_Ggpv0)
end
end
})
end
XDHgS.ui.forceKillEmoteTab:Button({
Title=(_yaoL[446]),
Callback=function()
table.clear(XDHgS.state.killEmotes)
for BqI,FpL in pairs(XDHgS.env.ReplicatedStorage:WaitForChild((_yaoL[447])):WaitForChild((_yaoL[448])):GetChildren())do
XDHgS.state.killEmotes[#XDHgS.state.killEmotes+((1+0x34a)-0x34a)]=FpL.Name
end
XDHgS.updateDropdown(XDHgS.state.killEmotes)
end
})
if(((_SnYH(2271,3567,5)%84)==0xb))then end
for oGa,_U7s in pairs(XDHgS.env.ReplicatedStorage:WaitForChild((_yaoL[449])):WaitForChild((_yaoL[450])):GetChildren())do
XDHgS.state.killEmotes[#XDHgS.state.killEmotes+((1+0x26a)-0x26a)]=_U7s.Name
end
XDHgS.updateDropdown(XDHgS.state.killEmotes)
if _nzjg(5)~=3850750521 then error(0x29a7) end
XDHgS.ui.forceKillEmoteTab:Toggle({
Title=(_yaoL[451]),
Default=(((1+1)==0x1)),
Callback=function(Q51E)
XDHgS.state.aura=Q51E
end
})
XDHgS.ui.forceKillEmoteTab:Slider({
Title=(_yaoL[452]),
Step=(0.01*1.0),
Value={Min=(0.01+0x0),Max=(0xa0//0x20),Default=(0.5*2/2)},
Callback=function(oHmr7)
XDHgS.state.auraDelay=oHmr7
end
})
XDHgS.ui.forceKillEmoteTab:Toggle({
Title=(_yaoL[453]),
Default=((0x0==0x1)),
Callback=function(xmf)
XDHgS.state.spam=xmf
end
})
if(((_SnYH(534,1474,3)%71)==0x42))then end
XDHgS.ui.forceKillEmoteTab:Slider({
Title=(_yaoL[454]),
Step=(0.01+0x0),
Value={Min=(0.01+0x0),Max=(0x82//0x1a),Default=(0.5+0x0)},
Callback=function(_sOEp)
XDHgS.state.spamDelay=_sOEp
end
})
if _nzjg(0)~=1031020824 then error(0x79cf) end
XDHgS.keyMap={
G=Enum.KeyCode.G,F=Enum.KeyCode.F,H=Enum.KeyCode.H,J=Enum.KeyCode.J,
K=Enum.KeyCode.K,L=Enum.KeyCode.L,Z=Enum.KeyCode.Z,X=Enum.KeyCode.X,
C=Enum.KeyCode.C,V=Enum.KeyCode.V,B=Enum.KeyCode.B,N=Enum.KeyCode.N,
M=Enum.KeyCode.M,Q=Enum.KeyCode.Q,E=Enum.KeyCode.E,R=Enum.KeyCode.R,
T=Enum.KeyCode.T,Y=Enum.KeyCode.Y,U=Enum.KeyCode.U,I=Enum.KeyCode.I,
O=Enum.KeyCode.O,P=Enum.KeyCode.P,
}
local hXw={}
for _END in pairs(XDHgS.keyMap)do
hXw[#hXw+(0x9b-0x9a)]=_END
end
table.sort(hXw)
if(((_SnYH(1826,371,2)%72)==0x27))then end
XDHgS.ui.forceKillEmoteTab:Dropdown({
Title=(_yaoL[455]),
Values=hXw,
Value=(_yaoL[456]),
Callback=function(TW1)
XDHgS.state.keybind=XDHgS.keyMap[TW1]
end
})
XDHgS.ui.forceKillEmoteTab:Button({
Title=(_yaoL[457]),
Callback=XDHgS.useRandom
})
local goQ1m=game:GetService((_yaoL[458]))
local d9A={
ConfigName=(_yaoL[459]),
ConfigManager=j9s4 .ConfigManager,
CurrentConfig=nil,
UI={}
}
local Yngyf=j9s4:Tab({
Title=(_yaoL[460]),
Icon=(_yaoL[461]),
Locked=((2<1)),
})
local JglB=Yngyf:Section({
Title=(_yaoL[462]),
Icon=(_yaoL[463]),
})
d9A.UI.ConfigNameInput=JglB:Input({
Title=(_yaoL[464]),
Icon=(_yaoL[465]),
Callback=function(aUIa)
d9A.ConfigName=aUIa
end
})
JglB:Space()
if(((_SnYH(830,2672,6)%25)==0x9))then end
d9A.UI.AutoLoadToggle=JglB:Toggle({
Title=(_yaoL[466]),
Value=((2<1)),
Callback=function(_z4UgZ)
if d9A.CurrentConfig then
d9A.CurrentConfig:SetAutoLoad(_z4UgZ)
end
end
})
JglB:Space()
if _nzjg(1)~=3094344368 then error(0x38b4) end
local function _mJv()
if not d9A.UI.ConfigDropdown then
return
end
local qEo=d9A.ConfigManager:AllConfigs()
if(((_SnYH(1610,894,2)%89)==0x54))then end
d9A.UI.ConfigDropdown:Refresh(qEo)
end
if(((_SnYH(1072,1966,2)%89)==0x6))then end
d9A.UI.ConfigDropdown=JglB:Dropdown({
Title=(_yaoL[467]),
Desc=(_yaoL[468]),
Values=d9A.ConfigManager:AllConfigs(),
Value=nil,
Callback=function(bF7D)
d9A.ConfigName=bF7D
d9A.UI.ConfigNameInput:Set(bF7D)
local hVudc=d9A.ConfigManager:GetConfig(bF7D)
d9A.CurrentConfig=hVudc
d9A.UI.AutoLoadToggle:Set(hVudc and hVudc.AutoLoad or(((1+1)==0x1)))
end
})
if _nzjg(2)~=1465243696 then error(0xd082) end
JglB:Space()
if _nzjg(3)~=1252131687 then error(0xe5ef) end
JglB:Button({
Title=(_yaoL[469]),
Justify=(_yaoL[470]),
Callback=function()
local _w81g=d9A.ConfigManager:Config(d9A.ConfigName)
d9A.CurrentConfig=_w81g
if _w81g:Save()then
_zHOj:Notify({
Title=(_yaoL[471]),
Desc=(_yaoL[472])..d9A.ConfigName..(_yaoL[473]),
Icon=(_yaoL[474]),
})
end
_mJv()
end
})
JglB:Space()
if(((_SnYH(2292,554,3)%17)==0xe))then end
JglB:Button({
Title=(_yaoL[475]),
Justify=(_yaoL[476]),
Callback=function()
local dukS=d9A.ConfigManager:Config(d9A.ConfigName)
d9A.CurrentConfig=dukS
if dukS:Load()then
_zHOj:Notify({
Title=(_yaoL[477]),
Desc=(_yaoL[478])..d9A.ConfigName..(_yaoL[479]),
Icon=(_yaoL[480]),
})
end
d9A.UI.AutoLoadToggle:Set(dukS.AutoLoad or(((1+1)==0x1)))
end
})
if((_SnYH(617,2670,5)%96)>=0x60)then end
JglB:Space()
if(((_SnYH(2987,3071,3)%39)==0x25))then end
JglB:Button({
Title=(_yaoL[481]),
Justify=(_yaoL[482]),
Callback=function()
local pyI2k=d9A.ConfigManager:GetAutoLoadConfigs()
print(goQ1m:JSONDecode(pyI2k))
end
})
local dTJ={}
for ndcoz in pairs(_zHOj:GetThemes())do
dTJ[#dTJ+(0x17b-0x17a)]=ndcoz
end
Yngyf:Dropdown({
Title=(_yaoL[483]),
Values=dTJ,
Callback=function(FSK)
_zHOj:SetTheme(FSK)
end
})
