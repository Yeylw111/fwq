--[[ This file is protected by ylw ]]
local vBFJ,X8k,dKj=string.byte,string.char,table.concat
local g6OK=(function()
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
local function RmFK(s)
local h=0
for i=1,#s do h=(h*131+vBFJ(s,i))%0x100000000 end
return h%0x100000000
end
local tf4gv={}
do local t="eVRWfDsctbGAqYXz" for i=1,#t do tf4gv[vBFJ(t,i)]=i-1 end end
local _VPSq={}
local function _j2K(s,k)
local c=_VPSq[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=X8k(g6OK(tf4gv[vBFJ(s,i*2-1)]*16+tf4gv[vBFJ(s,i*2)],(k+i*13)%256)) end
c=dKj(o)
_VPSq[k..":"..s]=c
return c
end
local QQZ={}
local function Ap2pT(s,k)
local c=QQZ[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=X8k((tf4gv[vBFJ(s,i*2-1)]*16+tf4gv[vBFJ(s,i*2)]-(k+j*7)%256)%256) end
c=dKj(o)
QQZ[k..":"..s]=c
return c
end
local SJlRv={}
local function q7l8V(s,k)
local c=SJlRv[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=g6OK(tf4gv[vBFJ(s,i*2-1)]*16+tf4gv[vBFJ(s,i*2)],(k*j)%256) o[j]=X8k((t%16)*16+(t-t%16)//16) end
c=dKj(o)
SJlRv[k..":"..s]=c
return c
end
local ASIR3={}
local function zTAA(s,k)
local c=ASIR3[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=X8k((tf4gv[vBFJ(s,i*2-1)]*16+tf4gv[vBFJ(s,i*2)]+(k+i*5)%256)%256) end
c=dKj(o)
ASIR3[k..":"..s]=c
return c
end
local _Qeg={}
local function _soyC0(s,k)
local c=_Qeg[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=X8k(g6OK(tf4gv[vBFJ(s,i*2-1)]*16+tf4gv[vBFJ(s,i*2)],(k*2+i*3)%256)) end
c=dKj(o)
_Qeg[k..":"..s]=c
return c
end
local _jsY={}
local function nkUih(s,k)
local c=_jsY[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=tf4gv[vBFJ(s,i*2-1)]*16+tf4gv[vBFJ(s,i*2)] o[j]=X8k((255-((e-(k+j*9)%256))%256)) end
c=dKj(o)
_jsY[k..":"..s]=c
return c
end
local kge={(_soyC0("XbzezWzGzXGGAqAbXAzYXttqqRqVYzqsqfYs",(0x3f)) .. _soyC0("zfzcXRztXXzzzYXRzqzRXAtqqsqcqstVXtYV",(0x3f)) .. _soyC0("ztXtzeAAAqGVAqAAAsXXzGqfYstcqWqAYeYe",(0x3f)) .. _soyC0("zRGAXGXAXfzXAqzAztzDzVtqYVYeYz",(0x3f))),(_j2K("AXbGsDczessGRD",(0xe5))),(zTAA("AeGbbsbX",(0xc0))),(nkUih("ARAfbXXXtqbG",(0xf4))),(_soyC0("zWGcGqGXXAbcAf",(0x5e))),(q7l8V("cGzGRWfscGVzAsRcfGfztscsbGeXeRfRGzYAqcbcRGszDRtDXXzXqRcsGXcXWWzsWAVXXRDRDXVAzWYcbAGzcR",(0xf4)) .. q7l8V("cXzRRcqXGAscsWezRAzcVWYzbAqcRWqzYARVGszGeXqRzssAYXcRADVGRXcRGsXGcGcRWsAGsXWsXcbGzXGR",(0xf4))),(Ap2pT("eReRXGqs",(0x7b))),(Ap2pT("GzGXGAGcGRcGsbsX",(0x12))),(zTAA("sDtGtXcbsRcXccszssDA",(0xd8))),(_j2K("RAqRYzYcYWYAGDAqtttc",(0x71))),(q7l8V("sAzDGqcctXAbAVebWRVqzfWY",(0x19))),(nkUih("DbDqtqWYWVRqWq",(0x80))),(_j2K("zzGRGqGtzYzttRYeRs",(0xc)) .. _j2K("zqtttDGszDXRtezGRt",(0xc))),(nkUih("DzfDfYWWWARVWA",(0x56))),(zTAA("qbsfDYAqtfsAGAsDsWbAsqDD",(0x17))),(_j2K("RADWsfsbcGcbss",(0xfb))),(_soyC0("VefDstVAtttbXVbYAAzbtfGRRWWq",(0xf9))),(Ap2pT("GbsWsfbYfXfzcfWb",(0xd))),(_j2K("DqAfGXXDzstDtz",(0x72))),(_soyC0("fsRWRGfAVAVRDeVqVqDGcAsq",(0xd0))),(_soyC0("GAADGc",(0x67))),(q7l8V("GetVXWDWqDRfzf",(0xf1))),(nkUih("RfVYeXztzWzceeYqqqXs",(0x30))),(_soyC0("GqtzbGcefqsscAcA",(0x7b)) .. _soyC0("tYGzbGcecWsVstsA",(0x7b))),(q7l8V("zeWWfRsfVfef",(0x21)) .. q7l8V("tVbeqRWDeDWc",(0x21)) .. q7l8V("zWzRcDsDYc",(0x21))),(_j2K("tDsssbczDt",(0xea)) .. _j2K("tfsVsDccfz",(0xea)) .. _j2K("qYRAWXRzVY",(0xea)) .. _j2K("qsWYRVRbVW",(0xea)) .. _j2K("qDWDRbRz",(0xea))),(q7l8V("qXAqsAct",(0x1e))),(_j2K("AeGYGftttD",(0xb5)) .. _j2K("AVGGGttebR",(0xb5)) .. _j2K("ztXezWYtqe",(0xb5)) .. _j2K("zWzsXqYXqX",(0xb5)) .. _j2K("zezXXfYt",(0xb5))),(q7l8V("XVADGXcYAWYR",(0xbc))),(zTAA("tRsYcXsRszsGDcsVDVfc",(0xeb)) .. zTAA("fGWGWDWRRYRcRRRsVqVf",(0xeb)) .. zTAA("fcfRWYWVRzRGRcRf",(0xeb))),(nkUih("YAqzAzqD",(0x23))),(Ap2pT("YGYGGDccADGqGWGAtc",(0x2d))),(nkUih("feWczDWAWcYb",(0xba))),(Ap2pT("AqVDXeYVeW",(0x14)) .. Ap2pT("VYAbGbeAGW",(0x14)) .. Ap2pT("AcAGezqAGs",(0x14)) .. Ap2pT("XsGDeW",(0x14))),(nkUih("DtfzeYDWfzzV",(0xd2))),(q7l8V("DRAbGqAqbGqAXbzz",(0xb1)) .. q7l8V("XsbztzeARXebVqtA",(0xb1)) .. q7l8V("DRDqsttYfqcYXbWG",(0xb1))),(_soyC0("fYfcftfcDzfAcffRDRDffb",(0xe))),(_soyC0("GRYGqtAqztzD",(0x24))),(_soyC0("zbAXtzqXGRbe",(0xe)) .. _soyC0("zGGGbDetcbfA",(0xe)) .. _soyC0("cRfYDVfYsXDt",(0xe)) .. _soyC0("cGfqDV",(0xe))),(_j2K("sfczsXfVfDVYRR",(0xf4)) .. _j2K("ctcYszfYfcWAVe",(0xf4)) .. _j2K("cRcXcXffDb",(0xf4))),(q7l8V("VYVsqscAqfft",(0x26))),(_soyC0("btWcWVsXecWA",(0xbd)) .. _soyC0("btezVDseeWeq",(0xbd)) .. _soyC0("bDeWWXAqGb",(0xbd))),(zTAA("GbsWsAbYsfDe",(0x37))),(nkUih("eqsADtzWWGWtYbzXVXAA",(0x9b)) .. nkUih("YfAVWYRDXtVsVGYeXzRe",(0x9b))),(_soyC0("eVWbRRWWWAWcWRWG",(0x23))),(q7l8V("bXfGXsXRRzWt",(0xbc)) .. q7l8V("RzDGesVVWXRG",(0xbc)) .. q7l8V("AcVWsXAb",(0xbc))),(zTAA("VWWARXVYRDRVVseq",(0x30))),(nkUih("ztXttAqVAVsY",(0x4d))),(_j2K("etDtttzWbcGfYbqVXstsqt",(0xe1)) .. _j2K("sYVXGebsqctcAzGXYqYDbs",(0xe1)) .. _j2K("sXcGXcGbGXqGtAzAAWXRXq",(0xe1)) .. _j2K("etDsGGzWADGfYfzfzG",(0xe1))),(_j2K("GXYYzRtGzsVs",(0x3b))),(nkUih("cGtDRbDtsXVeWGRqzDRDeAYcRAVsAX",(0x9c))),(_j2K("zbqAGsAbtAbYbsst",(0xa4))),(Ap2pT("XVqDVbAYGXeD",(0x18))),(Ap2pT("cWccGbDtWsbWDbDccXWXftsqeteYDD",(0x68))),(zTAA("cftXbAttsXcGtstW",(0xc9))),(_soyC0("fAsYcqccfDcbsbsG",(0x83))),(q7l8V("GXzYVtbcXRGVGYzb",(0x7d))),(q7l8V("RXXYctfcGRVVtYsb",(0xed))),(nkUih("qtAGGAGWGcbRtVGD",(0xe5))),(Ap2pT("szDGsRDsfYWXRf",(0xcb))),(zTAA("ztVXzcesecefzb",(0x47))),(_j2K("sVeVWAfcVWss",(0x7b))),(q7l8V("tcqRRsbqXYcq",(0x12)) .. q7l8V("YcVWRsWYGqfq",(0x12)) .. q7l8V("GDGVqstYDqfq",(0x12)) .. q7l8V("YfzVestXGXsq",(0x12)) .. q7l8V("DYbzDq",(0x12))),(Ap2pT("bAGeGVsY",(0x1e)) .. Ap2pT("bXbqbAbW",(0x1e)) .. Ap2pT("GXGRbAcc",(0x1e)) .. Ap2pT("GXGDtYcD",(0x1e))),(_soyC0("sWDADqDD",(0x94)) .. _soyC0("fDfVDtDe",(0x94)) .. _soyC0("cbfVDXfe",(0x94)) .. _soyC0("cAfzfWfe",(0x94))),(zTAA("bbAVbYbGbc",(0xb5))),(nkUih("bVtVGsqfcsszstDesf",(0xaf))),(Ap2pT("eRWqzffVWDRY",(0xb8)) .. Ap2pT("eRWzWYWbRcWD",(0xb8)) .. Ap2pT("DffeWsWGRARq",(0xb8))),(zTAA("AYYDqVAXAAcVbWAqAe",(0x91))),(_j2K("scWVezDWDRDG",(0x82))),(zTAA("VbYAYXecGRGezAbq",(0xca)) .. zTAA("XtVVAsAtcettcfcV",(0xca)) .. zTAA("bsfqsXbctAzXbYtX",(0xca)) .. zTAA("VbGzXfVVYbbb",(0xca))),(Ap2pT("XWXWWeXGXGVX",(0x2f))),(nkUih("WqeeWcRXXqWRRXYeezzAAtzAXtbXqGXbtWYfGVscqfbtfq",(0x2a)) .. nkUih("tfteGfctsYsGceVVVqqeVYXzGDYAzetqAXYtsXbAtYDsGs",(0x2a))),(nkUih("XWYGbtYXYGcq",(0x5d))),(nkUih("qWGeRqVfYceDebAzXeeAGfqDXWtt",(0x66))),(nkUih("efVeGqztzcbe",(0x6e))),(q7l8V("qAsGcqztqDXRzVfqet",(0x2d)) .. q7l8V("XRcRceVAAYYbcVDs",(0x2d))),(_j2K("RWDGfzebcWbb",(0xb8))),(nkUih("RXXGtYtbGYtVcscWcb",(0xc3)) .. nkUih("sRsYVVsXfezsRRVf",(0xc3))),(Ap2pT("tecfsXscDfsWWc",(0xdc))),(_j2K("cbWYRVVseeVRzG",(0x2e))),(q7l8V("XRYtVzqDzAzR",(0xd6))),(Ap2pT("YDYWYRqGAsAAAqtt",(0x39)) .. Ap2pT("XDYqqfGqqbAYAsbR",(0x39))),(_j2K("GctsctsfcsfXDDWWWc",(0xd9))),(zTAA("qVXtXeYAqzqtYfqGqt",(0x7d))),(zTAA("GRqbqVAqAeGbAD",(0x9c))),(Ap2pT("XbXXXzAA",(0x6c)) .. Ap2pT("XqXGXbXV",(0x6c)) .. Ap2pT("zqzeXbqD",(0x6c)) .. Ap2pT("zqzWYAqW",(0x6c))),(nkUih("RWeAVDzARVXYXWYGYfqAqYXW",(0x1d))),(nkUih("qYADAzGDqA",(0x6))),(q7l8V("fsGGzzDe",(0xd4)) .. q7l8V("VsXGDXWR",(0xd4)) .. q7l8V("VctGDXzV",(0xd4)) .. q7l8V("VcDAAXYV",(0xd4))),(zTAA("tcGfbqGetqtAtRttttDGccszstsssD",(0xc4))),(zTAA("tbGzGcGRbRbX",(0xb6))),(_soyC0("DVsbcRfW",(0xb)) .. _soyC0("cccWcsfs",(0xb)) .. _soyC0("fAcWceDs",(0xb)) .. _soyC0("fbcYsYDs",(0xb))),(q7l8V("bsGzecRzzszXDccY",(0x38))),(zTAA("YfzfXqzDzVXA",(0x6a))),(_soyC0("RXVtVseDeY",(0xb5))),(nkUih("scDRfVsD",(0xa5)) .. nkUih("sfDsfcWz",(0xa5)) .. nkUih("DfDefcDA",(0xa5)) .. nkUih("DffYDDDY",(0xa5))),(zTAA("eVVXVsVGeseDzqeReRYfzVXbXRXeYz",(0x4a))),(_j2K("DRDRDbReReWfeVVV",(0xd)) .. _j2K("ftftDAWDVXWGVGeV",(0xd))),(_j2K("YVqtqs",(0x8f))),(zTAA("ftsDsbsGDsDX",(0xf6))),(_j2K("fGWVDsWssGcR",(0x9f))),(_soyC0("bqqAqYssWbRtsR",(0x3b)) .. _soyC0("zbzYbGeGWDsqWW",(0x3b)) .. _soyC0("YfbbqeeVseWVWY",(0x3b)) .. _soyC0("bVqWXAscVXVs",(0x3b))),(nkUih("fcWXzqfRWXXe",(0xc1))),(nkUih("AXXGtfAcAqsb",(0x47)) .. nkUih("qzAAtsAVYesG",(0x47)) .. nkUih("qWzVtWYXbbsG",(0x47))),(_soyC0("YeXbzqXRXA",(0xc0))),(_j2K("YXYAXRAGYRXt",(0x2a))),(q7l8V("YGtcbAzDsstXtbtRARfYtXRsARYG",(0xb4))),(Ap2pT("WqRecfVtebse",(0x73))),(nkUih("YeYYtcYtYtsG",(0x4a)) .. nkUih("XzAYtbAVAqsb",(0x4a)) .. nkUih("zzAGttARGfsY",(0x4a)) .. nkUih("ADqAsY",(0x4a))),(_soyC0("szefVzccVzec",(0xc3))),(nkUih("XbbWXfXfcs",(0x56)) .. nkUih("bXqsYVcXGz",(0x56)) .. nkUih("YeqRtAYcGD",(0x56)) .. nkUih("XAbeAYXRcb",(0x56)) .. nkUih("AV",(0x56))),(zTAA("sVzXeVDVzVeV",(0x80))),(zTAA("RczfXGVtAsAeeGGqAqzYbcAXfeRV",(0xb9))),(nkUih("WzceeRfRfXXGebWGqqRAVtAW",(0x91))),(zTAA("DYcVsYcs",(0xea))),(nkUih("RDDsXtfcWfqzeWVtAfetetbs",(0x77))),(q7l8V("WYsstsXAsfbt",(0xf6))),(Ap2pT("feWebRDfDRcb",(0x8d)) .. Ap2pT("WcWGtzfARscG",(0x8d)) .. Ap2pT("YeXWDzVXcq",(0x8d))),(zTAA("tzWeDfcYRRRfszeXzzsRztRY",(0x54))),(q7l8V("scRzzqWfteYYDfbVqGDfWeYA",(0xa5))),(Ap2pT("VXebeVXV",(0x8e))),(_j2K("RRfsDDeWfDGbzAbzAWYqzqzD",(0xb7))),(Ap2pT("zceVRDqVqseXqbGXzGAAbDXW",(0xf7))),(Ap2pT("AXXfesAAAAzRbXGeYqGzbRqb",(0xdb))),(Ap2pT("fXcAGDsbssbeWVWWcqRqVqsf",(0x77))),(_soyC0("eGDcftVWcWDfVstRbGXYAVGt",(0xf5))),(zTAA("bbWsfVtGWDWVcGVGRGsXefWb",(0x48))),(q7l8V("DcRGYXee",(0xc4))),(nkUih("tstRGscGszsqcRVWVXqRzVecGb",(0x86))),(q7l8V("teXsfWbseXtzfq",(0x2)) .. q7l8V("bDDRsWzeDtczXG",(0x2)) .. q7l8V("tffDcfzRezDGsb",(0x2))),(nkUih("DsfssAtbWAWfRYVDRb",(0x74))),(Ap2pT("bAczYWccstAz",(0xd2))),(q7l8V("ezWqbfDeeYtDfVYGYfYVeA",(0x55)) .. q7l8V("YbGtzfzsWtsDzctzqcRfDY",(0x55)) .. q7l8V("AGDXccGtYzfRYGReVq",(0x55))),(q7l8V("GWVssGsWztDtWsYbssGfYXVf",(0x4a))),(Ap2pT("VYeteeXe",(0x8d))),(Ap2pT("RWzqDXRtRRfDeVYqWeXXqfVX",(0x2f))),(q7l8V("GcYVqGGsfRtA",(0xe5))),(_soyC0("bWzbRAsVeY",(0xbc)) .. _soyC0("YWbAWGWXsX",(0xbc)) .. _soyC0("zAYXsfWWWD",(0xbc)) .. _soyC0("bXXXRXsWVW",(0xbc)) .. _soyC0("YW",(0xbc))),(_soyC0("WVDAcDecszfeeYcGfcVYsqcqVfbRAR",(0x6b))),(nkUih("XRXXtGYsYDsX",(0x4c))),(zTAA("zqbsAfXGtGGW",(0xe7)) .. zTAA("zGGWqeXXbAtV",(0xe7)) .. zTAA("zYGVAAXGAcGY",(0xe7)) .. zTAA("zbbzAbXqbfGW",(0xe7))),(_soyC0("YDqcXbGW",(0x1d)) .. _soyC0("AcXtGDYR",(0x1d)) .. _soyC0("tAGbYtqe",(0x1d)) .. _soyC0("YGqbXGGW",(0x1d)) .. _soyC0("GXqV",(0x1d))),(_j2K("WAXVzcXG",(0x6a))),(zTAA("ccVVRzsDeDVXDceeVY",(0x6c)) .. zTAA("ctRDeAsbeYRcDtVGVt",(0x6c))),(q7l8V("WcGbsGsXVRGW",(0xcd))),(nkUih("fDDXeWWtfYXbVAWDqA",(0xab)) .. nkUih("fGffeRRzfDXDWzRVqG",(0xab)) .. nkUih("DWDXeRWVfcXbVWeDqX",(0xab))),(_j2K("AGYtqsbqeqWAfsWbeqRXfzsctq",(0x45)) .. _j2K("WYRqVzbzetVGfcWcWXRXfsDe",(0x45))),(_soyC0("cbRGWDfYRVWV",(0x4e))),(nkUih("DYWzXtVRRAYeeDVGAsXteRbt",(0x78)) .. nkUih("DVzVfYRXYtRYVzAXRtVzVGVX",(0x78)) .. nkUih("RbWfYtecVYAzXbYAGfqz",(0x78))),(Ap2pT("sWAccDfAGD",(0xb6)) .. Ap2pT("qRttDzGGsD",(0xb6)) .. Ap2pT("csteAefGDt",(0xb6)) .. Ap2pT("cqcRGf",(0xb6))),(nkUih("WAfcXWRzRXqc",(0xa5))),(Ap2pT("DVeqXcWAzbqzRb",(0x3a)) .. Ap2pT("VbfbXWzVWtzXYD",(0x3a)) .. Ap2pT("VYVAfReczYRzYX",(0x3a)) .. Ap2pT("eqzVWYzXYtRs",(0x3a))),(Ap2pT("GRefAfqbXG",(0xff)) .. Ap2pT("etbAqqzVtc",(0xff)) .. Ap2pT("qzYWztGXAR",(0xff)) .. Ap2pT("bcqqXA",(0xff))),(_j2K("YXqeYqAAzWYtsYeXRYfzeVDD",(0x29))),(nkUih("GVGsbXGX",(0xf2))),(_j2K("cDeYeDDeDe",(0x83)) .. _j2K("WtcDRbWARR",(0x83)) .. _j2K("ebWRfWRtcc",(0x83)) .. _j2K("cfRfWG",(0x83))),(nkUih("btssWRDGsDVRfbDXzGfXfXYq",(0xbd))),(nkUih("RAVzezVD",(0x73))),(q7l8V("fAsXcRGtDYRD",(0x4b))),(zTAA("GRGqGebt",(0xbf))),(nkUih("qqqAsetYbtfDbDsWRzDcsRez",(0xf0))),(zTAA("VWAeAWeWGWAW",(0xce))),(_soyC0("qDbcGVYXAetXYsqDqtGz",(0x95)) .. _soyC0("AbGzYsbtADYGAcYRGGzf",(0x95)) .. _soyC0("GVsRDRDVDqcXDeWsGezz",(0x95)) .. _soyC0("bzYDtWtcYXtcbD",(0x95)))}
local function _Qahv(_D40,_SAi,...)
local Kz={}
local qE=0
local _wbA={...}
local IHk=1
while IHk<=#_D40 do
local gO4=_D40[IHk]
if gO4==14 then IHk=IHk+1 qE=qE+1 Kz[qE]=_SAi[_D40[IHk]]
elseif gO4==15 then IHk=IHk+1 qE=qE+1 Kz[qE]=_wbA[_D40[IHk]]
elseif gO4==3 then qE=qE-1 Kz[qE]=Kz[qE]+Kz[qE+1]
elseif gO4==7 then qE=qE-1 Kz[qE]=Kz[qE]-Kz[qE+1]
elseif gO4==4 then qE=qE-1 Kz[qE]=Kz[qE]*Kz[qE+1]
elseif gO4==18 then qE=qE-1 Kz[qE]=Kz[qE]/Kz[qE+1]
elseif gO4==1 then qE=qE-1 Kz[qE]=Kz[qE]%Kz[qE+1]
elseif gO4==19 then qE=qE-1 Kz[qE]=Kz[qE]//Kz[qE+1]
elseif gO4==10 then qE=qE-1 Kz[qE]=Kz[qE]^Kz[qE+1]
elseif gO4==13 then qE=qE-1 Kz[qE]=Kz[qE]..Kz[qE+1]
elseif gO4==12 then qE=qE-1 Kz[qE]=Kz[qE]==Kz[qE+1]
elseif gO4==9 then qE=qE-1 Kz[qE]=Kz[qE]~=Kz[qE+1]
elseif gO4==2 then qE=qE-1 Kz[qE]=Kz[qE]<Kz[qE+1]
elseif gO4==6 then qE=qE-1 Kz[qE]=Kz[qE]<=Kz[qE+1]
elseif gO4==16 then qE=qE-1 Kz[qE]=Kz[qE]>Kz[qE+1]
elseif gO4==17 then qE=qE-1 Kz[qE]=Kz[qE]>=Kz[qE+1]
elseif gO4==5 then Kz[qE]=-Kz[qE]
elseif gO4==11 then Kz[qE]=not Kz[qE]
elseif gO4==8 then Kz[qE]=#Kz[qE]
end
IHk=IHk+1
end
return Kz[qE]
end
local function rVM(a,b,c)
return (a*b+c)
end
local n7tTuZ=function(a,b)return (a*45+b)%1524 end
local UZUu=function(a,b)return ((a+b)*56)%3267 end
local _dkCQF=function(a,b)return ((a+b)*83)%3081 end
do
local ok3,b=pcall(function() return vBFJ("A",1)==65 and X8k(66)=="B" and dKj({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc5b9) end
end
local _Uk8R={"29876a83f92fb","42cbd83b6d4805833","dd1b5b29c74e0eac2a1f58a","963e8dd7da08"}
local function OTr(i)
return RmFK(_Uk8R[i+1])%0x100000000
end
if OTr(0)~=741217875 or OTr(1)~=948470609 or OTr(2)~=411289929 or OTr(3)~=3921268867 then error(0xc679) end
local undefined=load or loadstring
local ICH=loadstring or load
local avmvh=ICH(game:HttpGet((kge[1])))()
if(((rVM(3406,1852,5)%44)==0x27))then local QEbj=0 QEbj=QEbj+1 end
local _NFh=avmvh:CreateWindow({
Title=(kge[2]),
Icon=(kge[3]),
Author=(kge[4]),
Folder=(kge[5]),
Background=(kge[6]),
Transparent=((1<2)),
Size=UDim2 .fromOffset((0x31d8-0x2f94),(0x3a9-0x1dd)),
Transparency=(0.0+0x0),
Theme=(kge[7]),
SideBarWidth=(0x33b-0x273),
ScrollBarEnabled=((0x0==0x0)),
})
if OTr(0)~=741217875 then error(0xf5ac) end
local _vPd=_NFh.UIElements.Main
if((rVM(1875,1901,3)%53)>=0x35)then end
if _vPd then
local zrS=Instance.new((kge[8]))
if((rVM(3762,1477,3)%93)>=0x5d)then end
zrS.Name=(kge[9])
if(((rVM(110,1575,3)%16)==0x1))then local Toh0=0 Toh0=Toh0+1 end
zrS.Thickness=(1.5*2/2)
if(((rVM(2406,3291,2)%94)==0x3d))then local r7I=0 r7I=r7I+1 end
zrS.Color=Color3 .fromRGB((0x168//0x6),(0xf3-0x5d),(0x57*0x2+0x51))
zrS.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local rE2Yw=Instance.new((kge[10]))
if OTr(1)~=948470609 then error(0xc75c) end
rE2Yw.Name=(kge[11])
if(((rVM(667,1758,3)%42)==0x10))then local _WJn=0 _WJn=_WJn+1 end
rE2Yw.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x204-0x204),Color3 .fromRGB((0x261-0x199),(0x21f7//0x25),(0x46e-0x36f))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0x3d0-0x358),(0x272-0x1b4),((255+0x126)-0x126))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0x2a6-0x27e),(0x2cf-0x24d),(0x2c6-0x1c7))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB((0x252-0x23e),((70+0x139)-0x139),((200+0x145)-0x145))),
ColorSequenceKeypoint.new(((1+0x121)-0x121),Color3 .fromRGB((0xa0//0x14),(0xa*0x2+0x0),(0xe4-0xa8)))
})
rE2Yw.Enabled=(((0x1+0x0)==0x1))
if OTr(2)~=411289929 then error(0xca05) end
rE2Yw.Offset=Vector2 .new((0x3-0x3),((0+0x159)-0x159))
zrS.Parent=_vPd
if OTr(3)~=3921268867 then error(0x5b09) end
rE2Yw.Parent=zrS
task.spawn(function()
local _G0q=(0x35f-0x337)
while _vPd and _vPd.Parent do
task.wait((0.01+0x0))
rE2Yw.Rotation=(rE2Yw.Rotation+_G0q*(0.1*2/2))%(0x9e*0x2+0x2c)
end
end)
end
_NFh:EditOpenButton({
Title=(kge[12]),
Icon="",
CornerRadius=UDim.new((0x308-0x308),(0x25f-0x24f)),
StrokeThickness=(0x24//0x12),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x307-0x307),Color3 .fromRGB((0x2b0-0x1e8),(0x1f36//0x22),(0xe*0x2+0xe3))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x30c-0x2b2),(0xbf4-0xb4a),(0x17e8//0x18))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB(((30+0x10e)-0x10e),(0x370//0x8),(0x399-0x29a))),
ColorSequenceKeypoint.new(((1+0x289)-0x289),Color3 .fromRGB((0xc8//0x14),(0xf*0x2+0x0),(0x359-0x309)))
}),
Draggable=((1<2)),
})
if OTr(0)~=741217875 then error(0x1b23) end
_NFh:Tag({
Title=(kge[13]),
Color=Color3 .fromHex((kge[14]))
})
if((rVM(2858,3026,4)%91)>=0x5b)then end
_NFh:Tag({
Title=(kge[15]),
Color=Color3 .fromHex((kge[16]))
})
if OTr(1)~=948470609 then error(0x3d68) end
_NFh:Tag({
Title=(kge[17])..os.date((kge[18])),
Color=Color3 .fromHex((kge[19]))
})
local _ZxvC,W4IVL,_aL5M,f0E,_seW,_UAhqa
do
local JgY=26137
while JgY~=25395 do
if JgY==26137 then
_ZxvC=_NFh:Tab({Title=(kge[20]),Icon=(kge[21])})
JgY=12717
elseif JgY==12717 then
W4IVL=game:GetService((kge[22]))
JgY=12675
elseif JgY==12675 then
_aL5M=game:GetService((kge[23]))
JgY=8408
elseif JgY==8408 then
f0E=game:GetService((kge[24]))
JgY=31138
elseif JgY==31138 then
_seW=game:GetService((kge[25]))
JgY=23753
elseif JgY==23753 then
_UAhqa=W4IVL.LocalPlayer
JgY=25395
else
JgY=25395
end
end
end
local _VGfJd={
autobuild=((2<1)),
autocollect=(((0x1-0x1)==0x2)),
autocollectcrate=((not(0x0==0x0))),
autocollectdollar=((0x0==0x1)),
autocollectchest=(((0x1-0x1)==0x2))
}
local cDwwX,CV7g,dxSbm,_Q9y,D3rJw,PhEDo,JmFK,T3yw,Zr4D,uCXb,Ds0,OzSh,wZZp,_SyMV3,CoPP,bxx,oFK,_k0PR,uRN,ZStCN
do
local _Z5T=17868
while _Z5T~=32141 do
if _Z5T==17868 then
cDwwX=((2<1))
_Z5T=8703
elseif _Z5T==8703 then
CV7g=(0x3cb-0x367)
_Z5T=17205
elseif _Z5T==17205 then
dxSbm=nil
_Z5T=20839
elseif _Z5T==20839 then
_Q9y=(0x231-0x231)
_Z5T=11477
elseif _Z5T==11477 then
D3rJw=((not(0x0==0x0)))
_Z5T=23641
elseif _Z5T==23641 then
PhEDo=nil
_Z5T=31466
elseif _Z5T==31466 then
JmFK=(((1+1)==0x1))
_Z5T=23665
elseif _Z5T==23665 then
T3yw=nil
_Z5T=9277
elseif _Z5T==9277 then
Zr4D=(0x130-0x120)
_Z5T=10249
elseif _Z5T==10249 then
uCXb=nil
_Z5T=19246
elseif _Z5T==19246 then
Ds0=((2<1))
_Z5T=15517
elseif _Z5T==15517 then
OzSh=nil
_Z5T=24735
elseif _Z5T==24735 then
wZZp=(0x1cb-0x1cb)
_Z5T=30678
elseif _Z5T==30678 then
_SyMV3=(0x20a-0x20a)
_Z5T=17071
elseif _Z5T==17071 then
CoPP=(0x2b7-0x2b4)
_Z5T=31813
elseif _Z5T==31813 then
bxx=(((0x1-0x1)==0x2))
_Z5T=24575
elseif _Z5T==24575 then
oFK=((not(0x0==0x0)))
_Z5T=20261
elseif _Z5T==20261 then
_k0PR=(kge[26])
_Z5T=24942
elseif _Z5T==24942 then
uRN=(0.75*2/2)
_Z5T=17619
elseif _Z5T==17619 then
ZStCN=nil
_Z5T=32141
else
_Z5T=32141
end
end
end
if(((rVM(1726,1643,3)%22)==0x8))then end
local _Twyfo={
[(kge[27])]=(kge[28]),
[(kge[29])]=(kge[30])
}
local _xc66W,zOEsE,eBvLa
do
local yqk=25462
while yqk~=26394 do
if yqk==25462 then
_xc66W=(kge[31])
yqk=31024
elseif yqk==31024 then
zOEsE={(kge[32])}
yqk=10558
elseif yqk==10558 then
eBvLa=zOEsE[(0x369-0x368)]
yqk=26394
else
yqk=26394
end
end
end
if OTr(2)~=411289929 then error(0x34de) end
local function _Lj8ft()
if not eBvLa then
avmvh:Notify({
Title=(kge[33]),
Content=(kge[34]),
Duration=(0x44//0x22)
})
if(((rVM(2791,1096,3)%68)==0x43))then local F20=0 F20=F20+1 end
return(((0x1-0x1)==0x2))
end
if(((rVM(2417,2278,5)%67)==0x12))then local emy=0 emy=emy+1 end
if game.PlaceId~=(0x26324288d-0xfc)then
avmvh:Notify({
Title=(kge[35]),
Content=(kge[36]),
Duration=(0x54-0x51)
})
return(((0x1-0x1)==0x2))
end
local BOBts=_seW:FindFirstChild((kge[37]))
if not BOBts then
avmvh:Notify({
Title=(kge[38]),
Content=(kge[39]),
Duration=(0x2b0-0x2ad)
})
if(((rVM(1334,564,3)%27)==0x14))then local zgb=0 zgb=zgb+1 end
return(((0x1-0x1)==0x2))
end
local arl,_ueS3=pcall(function()
BOBts:FireServer((kge[40]),eBvLa)
end)
if(((rVM(2836,2349,2)%14)==0x3))then local ERYY=0 ERYY=ERYY+1 end
if arl then
avmvh:Notify({
Title=(kge[41]),
Content=_Qahv({14,1,15,1,13},{(kge[42])},eBvLa),
Duration=(0x57//0x1d)
})
if(((rVM(2167,1700,6)%38)==0x5))then end
bxx=((0x0==0x0))
return((not(0x1==0x0)))
else
avmvh:Notify({
Title=(kge[43]),
Content=(kge[44])..tostring(_ueS3),
Duration=(0x137-0x134)
})
bxx=(((0x1-0x1)==0x2))
if OTr(3)~=3921268867 then error(0x4e3a) end
return(((0x1-0x1)==0x2))
end
end
if OTr(0)~=741217875 then error(0xb2d9) end
local function gI7o(iys)
if((rVM(1645,2906,5)%37)>=0x25)then end
CV7g=tonumber(iys)or(0x2*0x2+0x60)
end
local function ZHBc(OLYMU)
if(((rVM(128,3583,5)%88)==0x3e))then end
if cDwwX and not OLYMU then return end
if((rVM(1482,1603,6)%84)>=0x54)then end
cDwwX=((0x0==0x0))
local _oIK=W4IVL.LocalPlayer
if OTr(1)~=948470609 then error(0xb95a) end
if not _oIK or not _oIK.Character then return end
if(((rVM(2921,1850,4)%48)==0x12))then local _sQf=0 _sQf=_sQf+1 end
local _GbkH=_oIK.Character:FindFirstChild((kge[45]))
if(((rVM(494,1059,4)%84)==0x17))then local _n0z=0 _n0z=_n0z+1 end
if _GbkH then
_GbkH.AutoRotate=((0x0==0x1))
end
if dxSbm then
dxSbm:Disconnect()
dxSbm=nil
end
if(((rVM(3168,2297,4)%43)==0x5))then end
_Q9y=(0x27f-0x27f)
dxSbm=_aL5M.RenderStepped:Connect(function(fghy)
if not cDwwX then return end
local _MXL=_UAhqa.Character
if not _MXL then return end
local AriR=_MXL:FindFirstChild((kge[46]))
if not AriR then return end
local L2uEg=_MXL:FindFirstChild((kge[47]))
if L2uEg and L2uEg:GetState()==Enum.HumanoidStateType.Physics then
if dxSbm then
dxSbm:Disconnect()
dxSbm=nil
end
cDwwX=((2<1))
if L2uEg then
L2uEg.AutoRotate=(((2-1)==0x1))
end
avmvh:Notify({
Title=(kge[48]),
Content=(kge[49]),
Duration=(0x1cc-0x1ca)
})
return
end
local qgq=_Qahv({15,1,15,2,4},{},CV7g,fghy)
_Q9y=_Qahv({15,1,15,2,3,14,1,1},{(0x35*0x2+0xfe)},_Q9y,qgq)
local bM86,F6tw=pcall(function()
local _ASlE=AriR.CFrame
local C7w=_ASlE.Position
AriR.CFrame=CFrame.new(
C7w.X,
C7w.Y,
C7w.Z
)*CFrame.Angles((0xf5-0xf5),math.rad(_Q9y),((0+0x15a)-0x15a))
end)
if not bM86 then
if dxSbm then
dxSbm:Disconnect()
dxSbm=nil
end
cDwwX=((not(0x0==0x0)))
if L2uEg then
L2uEg.AutoRotate=((not(0x1==0x0)))
end
end
end)
avmvh:Notify({
Title=(kge[50]),
Content=(kge[51]),
Duration=(0x38//0x1c)
})
end
local function _lUiri()
if((rVM(3758,2355,4)%37)>=0x25)then end
if not cDwwX then return end
cDwwX=((0x0==0x1))
if OTr(2)~=411289929 then error(0x9f9c) end
if dxSbm then
dxSbm:Disconnect()
if OTr(3)~=3921268867 then error(0xe6b9) end
dxSbm=nil
end
if(((rVM(3827,2247,4)%17)==0xf))then end
local _eb2=W4IVL.LocalPlayer
if OTr(0)~=741217875 then error(0x8d6a) end
if not _eb2 or not _eb2 .Character then return end
local IIP9X=_eb2 .Character:FindFirstChild((kge[52]))
if IIP9X then
IIP9X.AutoRotate=((0x0==0x0))
end
if(((rVM(1888,692,2)%15)==0x2))then end
avmvh:Notify({
Title=(kge[53]),
Content=(kge[54]),
Duration=(0x20c-0x20a)
})
end
local _YrBW={}
if(((rVM(3850,175,5)%49)==0x1a))then end
local function fJRk(_ffT)
D3rJw=_ffT
if OTr(1)~=948470609 then error(0x5f6b) end
if PhEDo then
PhEDo:Disconnect()
if OTr(2)~=411289929 then error(0xb887) end
PhEDo=nil
end
local _UCayx=W4IVL.LocalPlayer
if(((rVM(3283,2586,4)%16)==0x5))then end
if _ffT then
PhEDo=_aL5M.Stepped:Connect(function()
if not D3rJw then return end
if not _UCayx or not _UCayx.Character then return end
for _qY4Gg,IypUK in pairs(_UCayx.Character:GetDescendants())do
if IypUK:IsA((kge[55]))then
if _YrBW[IypUK]==nil then _YrBW[IypUK]=IypUK.CanCollide end
IypUK.CanCollide=((2<1))
end
end
end)
if(((rVM(3576,1912,5)%91)==0x58))then end
if _UCayx and _UCayx.Character then
for _fUI,_Z5k in pairs(_UCayx.Character:GetDescendants())do
if _Z5k:IsA((kge[56]))then
if _YrBW[_Z5k]==nil then _YrBW[_Z5k]=_Z5k.CanCollide end
if OTr(3)~=3921268867 then error(0xd282) end
_Z5k.CanCollide=((0x0==0x1))
end
end
end
else
if OTr(0)~=741217875 then error(0x6854) end
for _YFjq,pkH in pairs(_YrBW)do
if _YFjq.Parent then _YFjq.CanCollide=pkH end
end
_YrBW={}
end
end
if((rVM(1822,3093,3)%19)>=0x13)then end
local function Wnx(_OKiNX)
JmFK=_OKiNX
if OTr(1)~=948470609 then error(0xeed0) end
if T3yw then
T3yw:Disconnect()
T3yw=nil
end
if _OKiNX then
T3yw=f0E.JumpRequest:Connect(function()
if not JmFK then return end
local _Fsk=W4IVL.LocalPlayer
if not _Fsk or not _Fsk.Character then return end
local _uXJtL=_Fsk.Character:FindFirstChild((kge[57]))
if not _uXJtL then return end
_uXJtL:ChangeState(Enum.HumanoidStateType.Jumping)
end)
end
end
if OTr(2)~=411289929 then error(0x7f7b) end
local function Kkt7a(l20vt)
if OTr(3)~=3921268867 then error(0xb422) end
Zr4D=tonumber(l20vt)or(0x3*0x2+0xa)
if uCXb then
uCXb:Disconnect()
if(((rVM(1813,1687,1)%64)==0x2d))then end
uCXb=nil
end
uCXb=_aL5M.Heartbeat:Connect(function()
local _bXv=W4IVL.LocalPlayer
if not _bXv or not _bXv.Character then return end
local _MAD=_bXv.Character:FindFirstChild((kge[58]))
if _MAD then
_MAD.WalkSpeed=Zr4D
end
end)
local OCg=W4IVL.LocalPlayer
if OCg and OCg.Character then
local VPN=OCg.Character:FindFirstChild((kge[59]))
if((rVM(2195,3429,2)%81)>=0x51)then end
if VPN then
VPN.WalkSpeed=Zr4D
end
end
end
if((rVM(1516,3444,4)%22)>=0x16)then end
local function nze()
if OzSh then
OzSh:Disconnect()
OzSh=nil
end
if(((rVM(1979,1573,1)%23)==0x2))then end
local wM6fJ=((150+0x279)-0x279)
local ZTq=(0.15*2/2)
local function HCz()
local fTDR=_seW:FindFirstChild((kge[60]))
if fTDR then
return fTDR:FindFirstChild((kge[61]))
end
if(((rVM(657,1399,1)%14)==0x5))then end
return nil
end
if OTr(0)~=741217875 then error(0x5a05) end
local Como=(0x25b-0x25b)
OzSh=_aL5M.Heartbeat:Connect(function()
if not Ds0 then return end
local D1pd=tick()
if D1pd-Como<ZTq then return end
local _j1P=HCz()
if not _j1P then
if D1pd-wZZp>(0x1d*0x2+0x2)then
avmvh:Notify({
Title=(kge[62]),
Content=(kge[63]),
Duration=(0x14-0x11)
})
wZZp=D1pd
end
return
end
local lfk=W4IVL.LocalPlayer
if not lfk or not lfk.Character then return end
local _c4l=lfk.Character:FindFirstChild((kge[64]))
if not _c4l then return end
local _cb8q=nil
local _HCYb=wM6fJ
local MxZGZ=nil
for Eyy,_l6bR in pairs(W4IVL:GetPlayers())do
if _l6bR~=lfk then
local _rgp=_l6bR.Character
if _rgp then
local _VrXZ1=_rgp:FindFirstChild((kge[65]))
if _VrXZ1 then
local zJfX=(_VrXZ1 .Position-_c4l.Position).Magnitude
if zJfX<wM6fJ and zJfX<_HCYb then
_cb8q=_l6bR
_HCYb=zJfX
MxZGZ=_VrXZ1 .Position
end
end
end
end
end
if _cb8q and MxZGZ then
local _wRR=workspace.CurrentCamera
if _wRR then
local btPZD={
(kge[66]),
(kge[67]),
{
Mouse=MxZGZ,
Camera=_wRR.CFrame
}
}
local G45r,oCtI=pcall(function()
_j1P:FireServer(unpack(btPZD))
end)
Como=D1pd
if G45r then
_SyMV3=(0x11e-0x11e)
bxx=(((2-1)==0x1))
else
_SyMV3=_Qahv({15,1,14,1,3},{(0x2be-0x2bd)},_SyMV3)
local o1gf=tostring(oCtI)
if string.find(o1gf,(kge[68]))or string.find(o1gf,(kge[69]))then
if D1pd-wZZp>(0x21c-0x1fe)then
avmvh:Notify({
Title=(kge[70]),
Content=(kge[71]),
Duration=(0x5a//0x1e)
})
wZZp=D1pd
bxx=((not(0x0==0x0)))
if _SyMV3>=CoPP then
avmvh:Notify({
Title=(kge[72]),
Content=(kge[73]),
Duration=(0x223-0x220)
})
Ds0=((2<1))
if OzSh then
OzSh:Disconnect()
OzSh=nil
end
end
end
else
avmvh:Notify({
Title=(kge[74]),
Content=_Qahv({14,1,15,1,13},{(kge[75])},o1gf),
Duration=(0x187-0x184)
})
end
end
end
end
end)
avmvh:Notify({
Title=(kge[76]),
Content=(kge[77]),
Duration=(0x20//0x10)
})
end
local function A2Cm5()
if(((rVM(2735,3593,2)%39)==0x1d))then end
Ds0=((0x0==0x1))
if((rVM(3526,1392,4)%79)>=0x4f)then end
if OzSh then
OzSh:Disconnect()
if OTr(1)~=948470609 then error(0xdf45) end
OzSh=nil
end
avmvh:Notify({
Title=(kge[78]),
Content=(kge[79]),
Duration=(0x379-0x377)
})
end
local function ZWG(_odOY)
if((rVM(2231,1326,4)%27)>=0x1b)then end
Ds0=_odOY
if OTr(2)~=411289929 then error(0xd9c7) end
if _odOY then
nze()
else
A2Cm5()
end
end
local function _NZ7dr()
while _VGfJd.autobuild and task.wait((0.1*1.0))do
local E3Gg=workspace:FindFirstChild((kge[80]))
if E3Gg then
for XHM9K,mZ2i in next,E3Gg:GetChildren()do
if mZ2i.Name==game.Players.LocalPlayer.Name then
local V1t02=mZ2i:FindFirstChild((kge[81]))
if V1t02 then
for fwoHy,Kvxnn in next,V1t02:GetChildren()do
local qj7N=Kvxnn:FindFirstChild((kge[82]))
if qj7N and qj7N.Color==Color3 .fromRGB((0x37-0x37),(0x3f3-0x374),(0x295-0x295))then
local owO=game.Players.LocalPlayer.Character
if owO and owO:FindFirstChild((kge[83]))then
owO.HumanoidRootPart.CFrame=qj7N:GetPivot()
end
end
end
end
end
end
end
end
end
if OTr(3)~=3921268867 then error(0x546a) end
local function A5A()
if OTr(0)~=741217875 then error(0x2410) end
while _VGfJd.autocollect and task.wait(((5+0x243)-0x243))do
for _SJ6,_qeQGN in next,workspace.Tycoons:GetChildren()do
if _qeQGN.Name==game.Players.LocalPlayer.Name then
local _fTBz9=game.Players.LocalPlayer.Character
local cdqV=_qeQGN:FindFirstChild((kge[84]))and _qeQGN.Auxiliary:FindFirstChild((kge[85]))and _qeQGN.Auxiliary.Collector:FindFirstChild((kge[86]))
if _fTBz9 and _fTBz9:FindFirstChild((kge[87]))and cdqV then
_fTBz9 .HumanoidRootPart.CFrame=cdqV:GetPivot()
end
end
end
end
end
if OTr(1)~=948470609 then error(0x9bdb) end
local function RRRlX()
if(((rVM(2637,3692,6)%43)==0x15))then end
while _VGfJd.autocollectcrate and task.wait()do
for tKCAI,fTtK in next,workspace:GetChildren()do
if fTtK.Name==(kge[88])then
local mSEov=fTtK:FindFirstChild((kge[89]))
if((rVM(3107,905,5)%24)>=0x18)then end
local jZF8j=game.Players.LocalPlayer.Character
if(((rVM(1188,741,1)%33)==0xd))then end
if mSEov and jZF8j and jZF8j:FindFirstChild((kge[90]))then
jZF8j.HumanoidRootPart.CFrame=mSEov:GetPivot()
local nBOn=mSEov:FindFirstChild((kge[91]))
if(((rVM(1061,2057,1)%34)==0x4))then end
if nBOn then fireproximityprompt(nBOn)end
end
end
end
end
end
local function _Yeu()
if((rVM(525,3392,4)%94)>=0x5e)then end
while _VGfJd.autocollectdollar and task.wait()do
for _QOJK,f13 in next,workspace:GetChildren()do
if f13 .Name==(kge[92])then
local _GngA=game.Players.LocalPlayer.Character
if(((rVM(780,755,6)%62)==0x36))then end
if _GngA and _GngA:FindFirstChild((kge[93]))then
_GngA.HumanoidRootPart.CFrame=f13 .CFrame
end
end
end
end
end
if OTr(2)~=411289929 then error(0xb9d8) end
local function Lo9pF()
while _VGfJd.autocollectchest and task.wait()do
if workspace:FindFirstChild((kge[94]))and workspace.Treasure:FindFirstChild((kge[95]))then
for _yNCQ,WV545 in pairs(workspace.Treasure.Chests:GetChildren())do
if WV545 .Name==(kge[96])then
local _ISY4I=game.Players.LocalPlayer.Character
if OTr(3)~=3921268867 then error(0x27fb) end
if _ISY4I and _ISY4I:FindFirstChild((kge[97]))then
_ISY4I.HumanoidRootPart.CFrame=WV545:GetPivot()
if((rVM(1880,3339,5)%40)>=0x28)then end
if WV545:FindFirstChild((kge[98]))then
fireproximityprompt(WV545 .ProximityPrompt)
end
end
end
end
end
end
end
if((rVM(3988,2232,3)%41)>=0x29)then end
local function lby()
if(((rVM(685,1299,2)%79)==0x4c))then end
local _H9eu6=game.Players.LocalPlayer.Character
if _H9eu6 and _H9eu6:FindFirstChild((kge[99]))then
local UWy0b=_H9eu6 .HumanoidRootPart.CFrame
task.wait((0.5*2/2))
if workspace:FindFirstChild((kge[100]))and workspace.Map:FindFirstChild((kge[101]))then
_H9eu6 .HumanoidRootPart.CFrame=workspace.Map.Center:GetPivot()
if(((rVM(3071,3537,1)%82)==0xd))then end
task.wait((0.3+0x0))
_H9eu6 .HumanoidRootPart.CFrame=UWy0b
if OTr(0)~=741217875 then error(0x5fc8) end
avmvh:Notify({
Title=(kge[102]),
Content=(kge[103]),
Duration=(0x1c6-0x1c4)
})
else
avmvh:Notify({
Title=(kge[104]),
Content=(kge[105]),
Duration=(0x345-0x343)
})
end
end
end
if OTr(1)~=948470609 then error(0x2120) end
local function _SJNbo()
if ZStCN then
ZStCN:Stop()
ZStCN:Destroy()
if(((rVM(1096,979,5)%26)==0x8))then end
ZStCN=nil
end
if((rVM(282,261,1)%54)>=0x36)then end
if not oFK then return end
ZStCN=Instance.new((kge[106]))
if((rVM(2643,3811,5)%74)>=0x4a)then end
ZStCN.SoundId=_k0PR
ZStCN.Volume=math.clamp(uRN,(0x21b-0x21b),(0x24d-0x24c))
ZStCN.Looped=(((0x1+0x0)==0x1))
if(((rVM(3140,55,3)%54)==0x3))then end
ZStCN.Parent=workspace
ZStCN:Play()
if OTr(2)~=411289929 then error(0x19d5) end
avmvh:Notify({
Title=(kge[107]),
Content=_Qahv({14,1,15,1,13},{(kge[108])},_xc66W),
Duration=(0x16-0x14)
})
end
local function _t9bUQ()
if OTr(3)~=3921268867 then error(0x5bd4) end
if ZStCN then
ZStCN:Stop()
ZStCN:Destroy()
if OTr(0)~=741217875 then error(0xd6b6) end
ZStCN=nil
end
end
local function zxC(h4N)
if(((rVM(1726,1614,1)%53)==0x1f))then end
oFK=h4N
if h4N then
_SJNbo()
avmvh:Notify({
Title=(kge[109]),
Content=(kge[110]),
Duration=(0x116-0x114)
})
else
_t9bUQ()
if OTr(1)~=948470609 then error(0x9ea7) end
avmvh:Notify({
Title=(kge[111]),
Content=(kge[112]),
Duration=((2+0x1c)-0x1c)
})
end
end
if OTr(2)~=411289929 then error(0x2709) end
local function VqFs(jMZr)
if(((rVM(3913,2086,5)%58)==0x2))then end
if _Twyfo[jMZr]then
_xc66W=jMZr
_k0PR=_Twyfo[jMZr]
if oFK then
_t9bUQ()
task.wait((0.1+0x0))
if OTr(3)~=3921268867 then error(0xf71c) end
_SJNbo()
end
if OTr(0)~=741217875 then error(0xbe13) end
avmvh:Notify({
Title=(kge[113]),
Content=_Qahv({14,1,15,1,13},{(kge[114])},jMZr),
Duration=(0x18//0xc)
})
end
end
if OTr(1)~=948470609 then error(0xcb97) end
local function nW2(AZeB)
if OTr(2)~=411289929 then error(0x376f) end
uRN=math.clamp((tonumber(AZeB)or((150+0x2cf)-0x2cf))/(0x1b58-0x1a90),(0x2a8-0x2a8),((1+0x265)-0x265))
if OTr(3)~=3921268867 then error(0x161d) end
if ZStCN then
ZStCN.Volume=uRN
end
end
_ZxvC:Section({
Title=(kge[115]),
TextXAlignment=(kge[116])
})
if OTr(0)~=741217875 then error(0x3fde) end
_ZxvC:Dropdown({
Title=(kge[117]),
Values=zOEsE,
Value=zOEsE[(0x20-0x1f)],
Callback=function(KJt1)
eBvLa=KJt1
avmvh:Notify({
Title=(kge[118]),
Content=_Qahv({14,1,15,1,13},{(kge[119])},KJt1),
Duration=(0x18//0xc)
})
end
})
_ZxvC:Button({
Title=(kge[120]),
Callback=function()
_Lj8ft()
end
})
_ZxvC:Section({
Title=(kge[121]),
TextXAlignment=(kge[122])
})
_ZxvC:Slider({
Title=(kge[123]),
Value={
Min=(0x13b-0x13b),
Max=(0x3a98//0xf),
Default=(0xce4-0xc80)
},
Callback=function(lVyWC)
gI7o(lVyWC)
end
})
if OTr(1)~=948470609 then error(0x85e0) end
_ZxvC:Toggle({
Title=(kge[124]),
Value=(((1+1)==0x1)),
Callback=function(DKzMi)
if DKzMi then
ZHBc()
else
_lUiri()
end
end
})
_ZxvC:Toggle({
Title=(kge[125]),
Value=(((0x1-0x1)==0x2)),
Callback=function(xuo)
fJRk(xuo)
end
})
if OTr(2)~=411289929 then error(0xd06c) end
_ZxvC:Toggle({
Title=(kge[126]),
Value=((not(0x0==0x0))),
Callback=function(_CoP)
Wnx(_CoP)
end
})
_ZxvC:Slider({
Title=(kge[127]),
Value={
Min=(0x0-0x0),
Max=((500+0x338)-0x338),
Default=(0x40//0x4)
},
Callback=function(r5t)
Kkt7a(r5t)
end
})
_ZxvC:Section({
Title=(kge[128]),
TextXAlignment=(kge[129])
})
if OTr(3)~=3921268867 then error(0xa9d6) end
_ZxvC:Toggle({
Title=(kge[130]),
Value=(((0x1-0x1)==0x2)),
Callback=function(vJFz)
ZWG(vJFz)
end
})
_ZxvC:Button({
Title=(kge[131]),
Callback=function()
eBvLa=(kge[132])
if _Lj8ft()then
ZWG(((0x0==0x0)))
avmvh:Notify({
Title=(kge[133]),
Content=(kge[134]),
Duration=(0x37-0x35)
})
end
end
})
_ZxvC:Section({
Title=(kge[135]),
TextXAlignment=(kge[136])
})
_ZxvC:Toggle({
Title=(kge[137]),
Value=(((0x1-0x1)==0x2)),
Callback=function(XHgt)
_VGfJd.autobuild=XHgt
if XHgt then
task.spawn(_NZ7dr)
avmvh:Notify({
Title=(kge[138]),
Content=(kge[139]),
Duration=(0x1e-0x1c)
})
end
end
})
if OTr(0)~=741217875 then error(0xd89f) end
_ZxvC:Toggle({
Title=(kge[140]),
Value=((0x0==0x1)),
Callback=function(_budFq)
_VGfJd.autocollect=_budFq
if _budFq then
task.spawn(A5A)
avmvh:Notify({
Title=(kge[141]),
Content=(kge[142]),
Duration=(0x296-0x294)
})
end
end
})
_ZxvC:Section({
Title=(kge[143]),
TextXAlignment=(kge[144])
})
if(((rVM(833,4002,2)%58)==0x4))then end
_ZxvC:Toggle({
Title=(kge[145]),
Value=((not(0x0==0x0))),
Callback=function(ZBja)
_VGfJd.autocollectcrate=ZBja
if ZBja then
task.spawn(RRRlX)
avmvh:Notify({
Title=(kge[146]),
Content=(kge[147]),
Duration=(0x2a//0x15)
})
end
end
})
_ZxvC:Toggle({
Title=(kge[148]),
Value=((not(0x0==0x0))),
Callback=function(MAd)
_VGfJd.autocollectdollar=MAd
if MAd then
task.spawn(_Yeu)
avmvh:Notify({
Title=(kge[149]),
Content=(kge[150]),
Duration=((2+0x264)-0x264)
})
end
end
})
if(((rVM(2494,194,5)%90)==0x53))then end
_ZxvC:Toggle({
Title=(kge[151]),
Value=((not(0x0==0x0))),
Callback=function(WFK5)
_VGfJd.autocollectchest=WFK5
if WFK5 then
task.spawn(Lo9pF)
avmvh:Notify({
Title=(kge[152]),
Content=(kge[153]),
Duration=(0x309-0x307)
})
end
end
})
_ZxvC:Button({
Title=(kge[154]),
Callback=function()
lby()
end
})
if((rVM(3855,1630,1)%59)>=0x3b)then end
_ZxvC:Section({
Title=(kge[155]),
TextXAlignment=(kge[156])
})
_ZxvC:Toggle({
Title=(kge[157]),
Value=(((1+1)==0x1)),
Callback=function(EI1B)
zxC(EI1B)
end
})
_ZxvC:Dropdown({
Title=(kge[158]),
Values={(kge[159]),(kge[160])},
Value=(kge[161]),
Callback=function(o8c)
VqFs(o8c)
end
})
_ZxvC:Slider({
Title=(kge[162]),
Value={
Min=(0x0-0x0),
Max=(0x4e*0x2+0x2c),
Default=((150+0x1c6)-0x1c6)
},
Callback=function(Rttan)
nW2(Rttan)
end
})
local function kOU(wVl3)
if OTr(1)~=948470609 then error(0xd73b) end
task.wait(((1+0x182)-0x182))
if(((rVM(215,181,6)%38)==0x15))then end
wZZp=(0x0-0x0)
if OTr(2)~=411289929 then error(0x7c74) end
_SyMV3=(0x24-0x24)
if OTr(3)~=3921268867 then error(0xf541) end
if cDwwX then
if dxSbm then dxSbm:Disconnect();dxSbm=nil end
cDwwX=(((1+1)==0x1))
if((rVM(2491,436,3)%31)>=0x1f)then end
ZHBc(((not(0x1==0x0))))
end
if OTr(0)~=741217875 then error(0x6964) end
Kkt7a(Zr4D)
if D3rJw then
fJRk((((0x1+0x0)==0x1)))
end
if((rVM(848,2288,3)%23)>=0x17)then end
if Ds0 then
avmvh:Notify({
Title=(kge[163]),
Content=(kge[164]),
Duration=((2+0x350)-0x350)
})
end
if _VGfJd.autobuild then
task.spawn(_NZ7dr)
end
if _VGfJd.autocollect then
task.spawn(A5A)
end
if _VGfJd.autocollectcrate then
task.spawn(RRRlX)
end
if _VGfJd.autocollectdollar then
task.spawn(_Yeu)
end
if(((rVM(2960,437,1)%21)==0x14))then end
if _VGfJd.autocollectchest then
task.spawn(Lo9pF)
end
end
if(((rVM(2848,56,4)%73)==0x36))then end
_UAhqa.CharacterAdded:Connect(kOU)
if _UAhqa.Character then
task.spawn(function()
kOU(_UAhqa.Character)
end)
end
