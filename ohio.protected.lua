--[[ This file is protected by ylw ]]
local _hNG,_jXP8,_IGZYJ=string.byte,string.char,table.concat
local _dXj1n=(function()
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
local function H9mD(s)
local h=0
for i=1,#s do h=(h*131+_hNG(s,i))%0x100000000 end
return h%0x100000000
end
local Xw4DK={}
do local t="cXYfVRWeqtbAszDG" for i=1,#t do Xw4DK[_hNG(t,i)]=i-1 end end
local WhCv={}
local function cS4(s,k)
local c=WhCv[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_jXP8(_dXj1n(Xw4DK[_hNG(s,i*2-1)]*16+Xw4DK[_hNG(s,i*2)],(k+i*13)%256)) end
c=_IGZYJ(o)
WhCv[k..":"..s]=c
return c
end
local msuzm={}
local function wec7E(s,k)
local c=msuzm[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_jXP8((Xw4DK[_hNG(s,i*2-1)]*16+Xw4DK[_hNG(s,i*2)]-(k+j*7)%256)%256) end
c=_IGZYJ(o)
msuzm[k..":"..s]=c
return c
end
local _m1F8={}
local function EXZss(s,k)
local c=_m1F8[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_dXj1n(Xw4DK[_hNG(s,i*2-1)]*16+Xw4DK[_hNG(s,i*2)],(k*j)%256) o[j]=_jXP8((t%16)*16+(t-t%16)//16) end
c=_IGZYJ(o)
_m1F8[k..":"..s]=c
return c
end
local _uhBH={}
local function TEIL(s,k)
local c=_uhBH[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_jXP8((Xw4DK[_hNG(s,i*2-1)]*16+Xw4DK[_hNG(s,i*2)]+(k+i*5)%256)%256) end
c=_IGZYJ(o)
_uhBH[k..":"..s]=c
return c
end
local B84Vf={}
local function cRUy0(s,k)
local c=B84Vf[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_jXP8(_dXj1n(Xw4DK[_hNG(s,i*2-1)]*16+Xw4DK[_hNG(s,i*2)],(k*2+i*3)%256)) end
c=_IGZYJ(o)
B84Vf[k..":"..s]=c
return c
end
local _deLpX={}
local function H2hc(s,k)
local c=_deLpX[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=Xw4DK[_hNG(s,i*2-1)]*16+Xw4DK[_hNG(s,i*2)] o[j]=_jXP8((255-((e-(k+j*9)%256))%256)) end
c=_IGZYJ(o)
_deLpX[k..":"..s]=c
return c
end
local _s9G6N={(EXZss("setzzReAVYGqGcGWeDtVAzeWYbfcsqVbefDtYVzADYYtAX",(0x37)) .. EXZss("zWVqRXADcWszAVceGGtRtzcXbGGcXtqDWfczGRqbDYqqsX",(0x37)) .. EXZss("AWfzsVbDGfVqAXbWsADVRzqYqAzVzqGDteXstRYDtYcqWX",(0x37))),(cRUy0("zeGAsqsYqeGfsq",(0xcc))),(cS4("qceXWbWD",(0xe8))),(wec7E("tbqqqDYDqcWY",(0xf9))),(wec7E("fAYqDqYeYfXqGq",(0xa5))),(wec7E("YtcDGAsbcXGsDtbzzbDWzYzesRAsezeWebbsbYtGtqqR",(0x16)) .. wec7E("XRXXzXcDGbGYGqbDDGzYzstYsAAWAeAXWGWbWfRstAqt",(0x16)) .. wec7E("XXXqcDctcAGsDbzDzzzqsAzcsRqVAsAcbXbWWXtDqqeD",(0x16)) .. wec7E("cYcYGzAVAqbbbVtGtetVqDqfeeeWeYWtRsqfqX",(0x16))),(cS4("GebXAGAX",(0xa6))),(TEIL("YsXAYcfsfRYzYVXt",(0x24))),(TEIL("YzRYRWVXYbVWfGfeYDYf",(0x10))),(cS4("bXVqVtWtVtRXYAYbfYXz",(0xe7))),(EXZss("DARRDsReqDztGXbtAYAsfVzz",(0xf9))),(TEIL("RsecWGWeXsRcRe",(0xeb))),(H2hc("RWtWbqfz",(0x1b)) .. H2hc("tbRcqbef",(0x1b)) .. H2hc("qqqeVees",(0x1b)) .. H2hc("ReezeVfz",(0x1b)) .. H2hc("qftR",(0x1b))),(TEIL("VYWcVbRWVcVsfW",(0xdc))),(cRUy0("cWcVcWXzRqtssVGbWR",(0x33)) .. cRUy0("zfstqAszGXtzssDc",(0x33))),(EXZss("tRRGVWqssbXccq",(0x3a))),(H2hc("tcWzDbGDbfszDfqAzAzWeXAbqeRW",(0x33))),(EXZss("VDGRtVffzWGXReff",(0x61))),(cS4("sssVfDRRWWeReG",(0xe2))),(H2hc("qqqcqVWeeWWYeR",(0xbd))),(TEIL("bDAssYAt",(0x9f)) .. TEIL("sRAbAfsX",(0x9f)) .. TEIL("sXAAbRsX",(0x9f)) .. TEIL("sAstAfAV",(0x9f)) .. TEIL("sX",(0x9f))),(cRUy0("DqbzAebfAqADAcAeAY",(0x5e))),(cS4("VWWqVtRsYqcccRXGcsDDGesV",(0x5))),(cRUy0("RGWRezVResWDWtVAVWVz",(0x85))),(H2hc("ccGcDszqzAzfsqzs",(0x20))),(H2hc("qWbYeceVRzeY",(0xbf)) .. H2hc("qYqWqGWRRARe",(0xbf)) .. H2hc("ezeWWeRX",(0xbf))),(cRUy0("ttWReRec",(0xfd))),(EXZss("tYRczDRsqbfA",(0xe))),(TEIL("tYVbeAqXWzec",(0xdf))),(wec7E("qGVDbsRsVctVYqVYqXVzYAWb",(0x7e))),(cS4("VtRDVqYD",(0x17))),(wec7E("tARbAqWqVsbcWGfVqARbYsee",(0x8a))),(wec7E("VefXfqYDYGYV",(0xaa))),(TEIL("GRAVtWDfbAqqzVeztGsVWXtc",(0xef))),(TEIL("VeYtff",(0x2e))),(EXZss("sAfzsWDeWqebDYcVbDtDccfY",(0xbc))),(TEIL("eqeDeWeXWXWzYfWVRRVDRc",(0xe7))),(wec7E("RXYqqeVWYAeXXXfVRtDGGbVRcYzAfY",(0x44))),(cS4("bWqYtftWWAecVX",(0xc9))),(cS4("sRbXtRbsGqzRtVsRcVecXGYVRWeVRG",(0x15))),(TEIL("XcctGWGD",(0x60))),(TEIL("qtVRfceeXRfeWeceXeRAGXYW",(0x5b))),(cS4("GAGcsbzszb",(0x7e))),(TEIL("DAADtzDXefWGsDWDeDsYRqqz",(0xf4))),(H2hc("fDfVfXXzYeXqczGecfDz",(0x53))),(H2hc("cDcsbzsAGRtXsWzAeebtsfRt",(0x39))),(EXZss("GXRYGV",(0xd2))),(cRUy0("AesRDfqcssDetRssGttYzbXYWAcGfA",(0x2e))),(EXZss("sDqezD",(0x88))),(H2hc("GDDqDsDcsGsfADAebezX",(0xa))),(cRUy0("ezRtRXfXYsfsfY",(0x1b))),(cS4("tADefDecfzczDcDRtA",(0x65)) .. cS4("XscADRAVDczsbeDV",(0x65))),(wec7E("tYtbsXWYWRbz",(0xbd)) .. wec7E("RcRWVeXAGfDV",(0xbd)) .. wec7E("RcVsVYfVfVfe",(0xbd)) .. wec7E("GAVVfq",(0xbd))),(H2hc("ftfcGzRXVDDXXRYcsVGtXXbA",(0x88)) .. H2hc("fsWYGAfWYXDXYWcbsYDqDzbb",(0x88)) .. H2hc("fWWeGtYtVcDXfXGqAsGfDDbt",(0x88)) .. H2hc("RVYAGtYYXVDXfVXqsRcqzzbs",(0x88))),(wec7E("zbzXAtbX",(0x4a))),(cRUy0("GRzfzsbfbttAbqAsAqbVbf",(0x5b))),(TEIL("VXRAWqRRfAVeRfRc",(0xfc))),(wec7E("WWRAVzVGftYYfVYYXzYYGq",(0xa5))),(cRUy0("WRVRRDReReRfRWYW",(0x95)) .. cRUy0("eGRGRsVYWtRzVzfW",(0x95))),(EXZss("bDAYGcRqfYefbqDGfYYbssbR",(0xdb))),(TEIL("fRfYfVXD",(0x33))),(EXZss("tbDDVRWR",(0x20)) .. EXZss("qAfAsDDq",(0x20)) .. EXZss("qRYRsYYY",(0x20)) .. EXZss("VWeWfRYY",(0x20)) .. EXZss("zYtW",(0x20))),(TEIL("WbtYqReVeseqWzWf",(0xd9))),(cS4("RfRzRqYfYXffccXY",(0xe)) .. cS4("VtVeRbfWXGfzXAcY",(0xe))),(EXZss("WYcecDcztcbYDAzGbWcVWbtbAzXt",(0x5c))),(wec7E("VYtzffVzqefGfRWGYscRRA",(0x6e)) .. wec7E("DVDVzGzeAGDDDczcbAtscf",(0x6e))),(H2hc("fcYYXfcAcGGbDtcz",(0x4d))),(H2hc("WbAtbeVDqDqDfW",(0x14)) .. H2hc("YbYtAzqcVWeYWR",(0x14)) .. H2hc("zDDczYsDsqAezf",(0x14)) .. H2hc("YtztzfsYDVcRAe",(0x14))),(cS4("bXDXzctqsbcteDcGYtRAeXeD",(0x3c))),(cS4("YAcRXcDAGtsAzqzb",(0x56))),(TEIL("zzWGqtsbtbqXAARXRtbzReWz",(0x7))),(wec7E("qteReYWqWVRqRsffVffzfWfbfW",(0xbc))),(EXZss("YeAYefWYYReeAX",(0xcf)) .. EXZss("AXbVtXtVffsWYV",(0xcf)) .. EXZss("sfeXRRsVfVGctV",(0xcf))),(cRUy0("VYVGVVWz",(0x10)) .. cRUy0("RcRRVcRG",(0x10)) .. cRUy0("ReeRVsVY",(0x10)) .. cRUy0("RcVGRzVR",(0x10)) .. cRUy0("RRVGRzRR",(0x10))),(TEIL("WsctYVRzcXGYVDcVczVXGWDs",(0x76))),(H2hc("GGcRDf",(0x55))),(H2hc("WcVfcGRcRqGVfYYVzRcRcbAs",(0x9b))),(wec7E("WRRDReRcVb",(0x12))),(H2hc("zXAYeXtzbGRRqzbVfAqVRcXz",(0xfd))),(cS4("VGcAVVfVVD",(0x9d)) .. cS4("cRRcWWWXfe",(0x9d)) .. cS4("ctYtDVGttq",(0x9d)) .. cS4("sWzDbbAWGe",(0x9d))),(wec7E("XRXbXADe",(0x98)) .. wec7E("XqXWXRcz",(0x98)) .. wec7E("YqXsXRGX",(0x98)) .. wec7E("YqXGceDG",(0x98))),(TEIL("DcAYeGsGWseeAGeeWDAcqYeA",(0x3))),(wec7E("XYcYGfGfGeGcDRDXsA",(0x61))),(wec7E("XfGqfqGYszYXzGARcG",(0x20)) .. wec7E("DRXWftGcccYVsVsAcs",(0x20))),(H2hc("qXefWVRsWcVAfbRD",(0x9e)) .. H2hc("eXWbeYebVzVtVcRV",(0x9e))),(wec7E("sRAXAfARbW",(0x30))),(H2hc("eVWbWYWfez",(0xbb))),(cS4("AebqVfRf",(0xe3))),(cS4("GXsszbbWARtstDqfWReYeRWfRXfX",(0x8f))),(wec7E("AcAcbctGteqzte",(0x1a))),(H2hc("GbGWDYzYsDzVsRADbzbsbftftXqc",(0xe5))),(cS4("zeGezqssAW",(0x84))),(cRUy0("GbzfzcsXzA",(0x4e))),(wec7E("DeDRDVzssqszsDtb",(0x4b)) .. wec7E("GeDDzWADzAsGsqbV",(0x4b))),(cRUy0("zfDAsssRstsR",(0x4c)) .. cRUy0("GYGbGfsAsqzD",(0x4c)) .. cRUy0("sAGGzfzc",(0x4c))),(TEIL("stAsADAYbzqVAYbztRtYtRWzqtqG",(0x9f))),(cS4("tbtAWRWqeARt",(0xdd))),(wec7E("WfReRARAVGftfqYGfcYXXbXbcscz",(0x99))),(cRUy0("qAAfbVbzbXAzAsAs",(0x60)) .. cRUy0("tXbtbWAqtGAfbebs",(0x60))),(TEIL("szGRDqzezGzAzcsW",(0x76)) .. TEIL("zeDGDbDbsXszztzW",(0x76))),(wec7E("bqbWbRtzqtqDqGRA",(0xc))),(wec7E("YWYbXtXecAcX",(0x94))),(cRUy0("seDeGqGt",(0xc6)) .. cRUy0("DXGzGsGs",(0xc6)) .. cRUy0("zzGzGbDs",(0xc6)) .. cRUy0("zGGfDeDs",(0xc6))),(wec7E("VzVAVbVYYDfffVcc",(0xb1)) .. wec7E("RzRVfsYVVXfRYDcb",(0xb1))),(cRUy0("AReRWDWeWeWfWWeW",(0x7d))),(EXZss("RGfbGeVYqDftXWfYfGeb",(0xc))),(H2hc("cVbczYDsqY",(0x62)) .. H2hc("btccztqAsY",(0x62)) .. H2hc("zAGbtWDssW",(0x62)) .. H2hc("sqsGqR",(0x62))),(cRUy0("stbGARzDAftc",(0x16)) .. cRUy0("sbAeAszGARtX",(0x16)) .. cRUy0("cGWtzXqcAAzq",(0x16)) .. cRUy0("bVqXzYtGbtzq",(0x16)) .. cRUy0("AYAYWq",(0x16))),(TEIL("bsVWWVtbfb",(0x37)) .. TEIL("WsbeeYRDtq",(0x37)) .. TEIL("esVDzbXctR",(0x37)) .. TEIL("WqVftGfAWf",(0x37)) .. TEIL("YX",(0x37))),(wec7E("zsAecAsttGGt",(0xa)) .. wec7E("sbAscAAYbYGe",(0xa)) .. wec7E("XqsqbGcReffX",(0xa)) .. wec7E("eszYsA",(0xa))),(wec7E("tVefsqqzWsAWRDWstzRcfDqb",(0x9c))),(H2hc("VWfRffYWXDcb",(0x75))),(EXZss("WzRbDtGbVG",(0xc1)) .. EXZss("RAGGztGsVA",(0xc1)) .. EXZss("RDsGXzbtVq",(0xc1)) .. EXZss("ettqVG",(0xc1))),(cS4("sYDYstzczcbVAXqX",(0x7d))),(cRUy0("AfWAWYWceGYDVeeXWVWD",(0xfe))),(EXZss("YRtDXqXfqs",(0x9a))),(EXZss("eXWDYzDAYq",(0x7e))),(wec7E("YVYVXfcAXcXXcqGsGWsfzDDRDc",(0x64))),(EXZss("GYDsXeeYYbeRRDDqqYVz",(0x6a))),(cRUy0("eWWDWtVRVDRWRzesRbVcRWRcRbVzYV",(0xa))),(H2hc("WWRDWfWttWftfsfVYtfz",(0x81))),(EXZss("fGtcXYGbqzVWXeWqcbWYsVbDzDqcGY",(0x7c))),(wec7E("DzDDzRAbqWzqAzAsbzAYqV",(0x35))),(cRUy0("sczczfsGscscseDWsssDzsbbbVAAbD",(0xcf))),(TEIL("bzsGADsXAWsRWeqGtDbAtD",(0x96))),(wec7E("sRsWbztYRDActRtVqRqbRs",(0xd))),(wec7E("AWbqbzbYqG",(0x23))),(cRUy0("VVRfRqVDeYYffWYf",(0x98))),(wec7E("zzfXDGsRXG",(0x30)) .. wec7E("fADbDcYfzG",(0x30)) .. wec7E("fbeVWRADzq",(0x30)) .. wec7E("GtcVYbGRGY",(0x30)) .. wec7E("Wc",(0x30))),(EXZss("bWzYRDDbWWcYWGXq",(0x9c))),(wec7E("GtccDeDezADfzGAfzcsRAAbsAVbztf",(0x2b))),(cRUy0("AttGWGWcWWWzWq",(0x7c))),(EXZss("tAfVbXWbVeccbG",(0x8b))),(cRUy0("tcqtqDteeX",(0x79))),(wec7E("YWYWXRczXYXfcbGDGqsRDcDeDY",(0x66))),(H2hc("zzzssVDWsXbebRtDtzqe",(0xf1))),(H2hc("DfbeGcsDqt",(0x6a)) .. H2hc("AXGzzetWzz",(0x6a)) .. H2hc("zqzGtssYAW",(0x6a)) .. H2hc("zWADqA",(0x6a))),(cRUy0("DYGXDfDDGVsDsVzR",(0x47))),(wec7E("ctcecWGDDbDGGcAs",(0x6d)) .. wec7E("XtXcGqDcGzGXDbsW",(0x6d))),(cRUy0("GqGetYGWGY",(0x5b))),(EXZss("zWXGsezD",(0xc8))),(wec7E("fXRbebfecAWbYeYARcYYDGfs",(0x50))),(cRUy0("WzVzVbVb",(0x11))),(wec7E("tztAtbtYeDqfqVRc",(0x1)) .. wec7E("bzbVqseVtXqReDRb",(0x1))),(H2hc("eVWeRGRtWAVVVqfVYAfz",(0x8a))),(TEIL("DbXYcRGVGsGqDzDf",(0x59)) .. TEIL("GVcscecezDDbGWGf",(0x59))),(wec7E("RDVqqzVeVeetfRXcWVccGcRY",(0x62))),(wec7E("WzWfRRWsRA",(0x13))),(wec7E("etqYWDqc",(0x2c))),(EXZss("fsARGz",(0xd8))),(cRUy0("ecWWXbcAcq",(0x17))),(wec7E("qcqYtY",(0x3b))),(cS4("sfsAzszfAYGqbYqetX",(0x8a))),(wec7E("WzeGeR",(0x21))),(cRUy0("RbWGWDWcfRRV",(0x83))),(TEIL("zYzGbezqzDDV",(0x6a))),(cS4("cbczYY",(0x3e))),(wec7E("XeczGGXWcR",(0xbd))),(H2hc("qetfVtqbWeYzRXesXRfWRVGt",(0xd7))),(cS4("GWzYAqAVqXAeteWDeVVX",(0xa3))),(wec7E("RWReVtVWfDVY",(0xc8))),(TEIL("RcfDVVfAff",(0x1d)) .. TEIL("VXfbVqfVXb",(0x1d)) .. TEIL("RcVqfDfVYz",(0x1d)) .. TEIL("RYVYVcfVfz",(0x1d))),(cRUy0("tzAXbXbY",(0x65))),(cS4("qcbtAsqV",(0xb6))),(EXZss("qtzDVWWbecbWDzXYsqADWVYAqX",(0x86))),(cRUy0("RtVcVDVARcVb",(0x93))),(TEIL("AAstsVAcAfAXAc",(0xa1)) .. TEIL("bbsbsYbDbDbYbG",(0xa1)) .. TEIL("AGtWAzAqAR",(0xa1))),(TEIL("cfGXGfGXzDzs",(0x6a))),(H2hc("czbGcAsWtV",(0x71)) .. H2hc("AecczDttsb",(0x71)) .. H2hc("czDebWDzsW",(0x71)) .. H2hc("zYsWtV",(0x71))),(cS4("sAAfAsbXGcDYtqzDcGeYccfWReVA",(0x15)) .. cS4("bAsAqVDVAXGtGVtAXVfzVYXfcD",(0x15))),(TEIL("XeXDXzcscD",(0x49))),(EXZss("VYecWDqsWAtb",(0x1e)) .. EXZss("GfWcqDeGebqq",(0x1e)) .. EXZss("fGezYbXA",(0x1e))),(cS4("XYXYXtDcDcGV",(0x4d)) .. cS4("ffcfYWDDDXDG",(0x4d)) .. cS4("cbcWcWGR",(0x4d))),(wec7E("fsXDeYVXfbRsXsGVVqGDzGfV",(0x47))),(wec7E("ctGAGWGtbsDbzYzWsGsAAt",(0x4e))),(EXZss("WqzWcbAWqVcsfV",(0xba)) .. EXZss("AzcYeAcYeceDVY",(0xba)) .. EXZss("VcYAGVVsbseWsf",(0xba)) .. EXZss("ebAtRfes",(0xba))),(wec7E("szAGbAbXtbbcestcqXRs",(0xe))),(TEIL("YbVcVzfWfqftfAccXtYWXfXs",(0x1b))),(cS4("zcGDzGzstWAYtYtt",(0x85))),(wec7E("qqebeYeWVz",(0xf9))),(cS4("sVDssAzY",(0x7f)) .. cS4("DYGWsGze",(0x7f)) .. cS4("zDGWstse",(0x7f)) .. cS4("zsGqzVse",(0x7f))),(EXZss("bXfGWzbbeb",(0x1e))),(wec7E("fDfcfRYbXe",(0xab))),(cS4("GGzczAzA",(0x8b))),(H2hc("GGcXXtDzDsDRstscDbAzAVbVbYtX",(0xf6))),(cRUy0("GfGtDqsestsAsbzzzV",(0xcb))),(TEIL("XbczcGcfGDcVcVGqDqDq",(0x4e))),(wec7E("bctRqAqWqYRteAWGRzRbVGReVeVfXb",(0xc3))),(cS4("eVVcYVYGfe",(0x1a))),(cRUy0("GebRqGszbXqWzRqA",(0x8e)) .. cRUy0("qYsAAsqXssqcqcXV",(0x8e)) .. cRUy0("feeXVVVDVDRzXq",(0x8e))),(wec7E("YRYsXfXfcecGcAzGGsGXDezqDcztAG",(0x57))),(wec7E("qbeAebebWDRGWVfb",(0xe7))),(TEIL("sWzWDYzYsAAVAzAzAe",(0x81))),(cS4("bqtetAWRWsVAWcYXYAfG",(0xd8))),(wec7E("bzbetAqWtqtXeGqVWf",(0x9))),(EXZss("zVGWqqttestDbXAYRW",(0xf2))),(EXZss("cDYRYzYYqbqfsqeGqefsRRXAqfWtYY",(0x27))),(H2hc("WbRRVVWq",(0xa8)) .. H2hc("WeRtVbVY",(0xa8)) .. H2hc("ReRfVbRD",(0xa8)) .. H2hc("ReRcRqWc",(0xa8))),(cRUy0("RVeAWDVq",(0xa))),(H2hc("YYXXcRYV",(0x63))),(TEIL("bYAsstAWtsbqAVAX",(0x9b))),(cS4("fRWzRzDXtAAWszAYDeAAss",(0xd0)) .. cS4("WAcYRWqqfXfWWtRtYAfteW",(0xd0))),(cS4("WbRbRXYqfqcsXtXt",(0x15)) .. cS4("ecVcRffzcWcYcYct",(0x15))),(TEIL("fzftYRXsYYGfczXRczDcGtcWGW",(0x31))),(H2hc("zDsDzqGcRGeVXcVYRsGY",(0xd2))),(cRUy0("cYXYcVfG",(0xa0))),(wec7E("qDtfqVeYWGWA",(0xfc))),(cS4("VeeWVzRG",(0xfd))),(cRUy0("zADfGVGzGXszssss",(0xc8)) .. cRUy0("sXGtGWDqsGsfzezs",(0xc8))),(cRUy0("qzqzqbqYqRts",(0x71))),(wec7E("eceXRDfz",(0xef))),(EXZss("DeqcVbbReDbtXYbD",(0xfa))),(EXZss("RDtYDWcbWGbcRWYAeDqc",(0xb4))),(cRUy0("sGGXDcGfstGzDzzW",(0x45))),(wec7E("bbbzGzAcAWDqeAqWzXqDWeAD",(0xd0))),(wec7E("GGDGzA",(0x72))),(H2hc("zYDeqfARsGWR",(0x45)) .. H2hc("DVDVqfAXsYWq",(0x45)) .. H2hc("zXDqqXAezXWq",(0x45)) .. H2hc("zDsfWq",(0x45))),(H2hc("RcVDftfVfe",(0x94))),(EXZss("DDceYzXeRbeftqzc",(0xe7))),(EXZss("tbeWAVWsqV",(0xa)) .. EXZss("WsYczRVbqc",(0xa)) .. EXZss("fAzftctGtX",(0xa)) .. EXZss("DAeWqRezWV",(0xa)) .. EXZss("ef",(0xa))),(TEIL("GfXecccfcsbDsAGcDDzzDc",(0x54))),(cRUy0("VbVfVcRXVA",(0x96))),(cS4("bbtGtsVResVDRDVGYbfRcfcYXD",(0xd2))),(TEIL("XbcqcAcqcbGVzfGtDRDq",(0x53))),(EXZss("VXXqWYbzzbzVWDAWtWeqbRGq",(0x86))),(wec7E("RsVeVffb",(0xcc))),(TEIL("sVAeAcAcAc",(0xaa))),(H2hc("AetXRceAeRffWqezXtWzWzGA",(0xdc))),(cRUy0("DzqGbXDAtA",(0x81)) .. cRUy0("bzDcAGbfGR",(0x81)) .. cRUy0("AsAqDsbcbc",(0x81)) .. cRUy0("DcbRtA",(0x81))),(cS4("RefefWXGcqcRDWDf",(0x28))),(cS4("qfGGYGeeXR",(0x5e)) .. cS4("sftzftXYeb",(0x5e)) .. cS4("GAzeWYfsYD",(0x5e)) .. cS4("qDzRXR",(0x5e))),(TEIL("cecfDAGtDR",(0x67))),(EXZss("YWRRVYeYzDesXAGq",(0xe))),(EXZss("zsVXbcfqecYfstGGWYRqqsGR",(0x7b))),(cS4("eAWqVzVe",(0x1))),(TEIL("sYWfqeAcRRRe",(0x21)) .. TEIL("sYqYeWAceRWc",(0x21)) .. TEIL("AGRzqWAXWYVD",(0x21))),(wec7E("sRsfsYAbbWbAbseq",(0x29)) .. wec7E("zRssAVtsAtbzbWqY",(0x29))),(H2hc("RXVGVeffVs",(0x91))),(H2hc("qAebezqeWeRXVRfzfGfXYVXqXD",(0x7c))),(TEIL("teAXbtbXtWtfeDtYqqqcqVqYeq",(0xb4))),(TEIL("WzqbqYqWeYeXWqWDWDVcRzRRVDVsVA",(0xde))),(cS4("sGbAGYbAzc",(0x19)) .. cS4("ARzWsGzAeb",(0x19)) .. cS4("cDeYYDftff",(0x19)) .. cS4("cAeVfYYsfq",(0x19)) .. cS4("cG",(0x19))),(TEIL("ffReVGVW",(0xb)) .. TEIL("RDRGfqVW",(0xb)) .. TEIL("WcReVGVV",(0xb)) .. TEIL("RXRGRRRf",(0xb))),(cS4("fRcYcYcGDfGYsc",(0x49))),(TEIL("VzVWRYVzfGfWfc",(0x11))),(TEIL("RqcYXeVRzADqfWDqGeWYWR",(0x8c)) .. TEIL("AczqztstqqbXAGAAbbbzWW",(0x8c))),(H2hc("GcDzDzDczVGV",(0x2f)) .. H2hc("cXGYDWztzADR",(0x2f)) .. H2hc("DczbsszW",(0x2f))),(wec7E("qVeDezWDefWAWX",(0xef))),(wec7E("etefeYWfWqWcRW",(0xe4))),(EXZss("WRVbzcXtbe",(0xc9)) .. EXZss("AfqGtYGsfX",(0xc9)) .. EXZss("AVtGYRGtVX",(0xc9)) .. EXZss("YfWtVe",(0xc9))),(H2hc("cXccDADRzbsb",(0x37))),(cRUy0("cYRfeDcWVDefXc",(0xf1)) .. cRUy0("VYRfcDWVRtXfVs",(0xf1)) .. cRUy0("WbcXeGWDXVWXeX",(0xf1)) .. cRUy0("ccRYeqcARsWs",(0xf1))),(EXZss("DfzGqqcRqDztfVDXebteqcDz",(0x3b))),(wec7E("ccfXRfGtXqfz",(0x4f))),(H2hc("XcGftRDWAXesAYseWfqVqGVW",(0x25)) .. H2hc("ctsqtWDcAXesbqtbWfAtbXVq",(0x25))),(cS4("eXXqYRRR",(0x89)) .. cS4("YtYVRWfR",(0x89)) .. cS4("cDVRYWYb",(0x89)) .. cS4("eXYtcWRA",(0x89)) .. cS4("XWYY",(0x89))),(wec7E("XbVAWzXffYRe",(0x69))),(EXZss("tqVDtqGqzDttXAAD",(0xe0)) .. EXZss("RDzbbqXDVqAbVDtb",(0xe0)) .. EXZss("GbWtYDAqcADDGqsb",(0xe0)) .. EXZss("ftVDXbtbcDAqcqqD",(0xe0)) .. EXZss("VteAqDfq",(0xe0))),(cS4("YWfqfVcVccDqDXGR",(0x33))),(H2hc("YtffYtXRcbYzGtXRDYDf",(0x44))),(cS4("zqGessqDssce",(0x32))),(H2hc("GctezsDfes",(0x5a)) .. H2hc("bcseDbqVsA",(0x5a)) .. H2hc("zVsWqGDbDY",(0x5a)) .. H2hc("setRzGAceA",(0x5a)) .. H2hc("VsVAzA",(0x5a))),(TEIL("eq",(0xac))),(cS4("qzGtYzeVfcXzRseGVcfbWWRX",(0x5d))),(EXZss("RVqzbYGbAcRtWbRefsqRDAXYfqWX",(0xb7))),(cS4("AGDDDYWWXRfRVcXXRG",(0x4c))),(EXZss("tcWcqYqVVtcsWDsDtWDYGVDc",(0x7e))),(TEIL("GztAsRDG",(0xe3)) .. TEIL("bDsfGRte",(0xe3)) .. TEIL("sXGqAsAG",(0xe3)) .. TEIL("GztAbRGX",(0xe3)) .. TEIL("AtAA",(0xe3))),(TEIL("zqeYtcsWWW",(0xb)) .. TEIL("tqzXWGeVsf",(0xb)) .. TEIL("qVbcsDtcet",(0xb)) .. TEIL("XcXfsGqAeW",(0xb)) .. TEIL("zWeVtWcb",(0xb))),(cS4("GcDbzGzzbqbYbAbGtqWbeG",(0x84))),(EXZss("sGXVczXffAzYYtzDceYsWWRbffzqec",(0x47))),(EXZss("fGzfbWGbeDfY",(0xb4))),(EXZss("qAVDWWtVcqbbeYcVzDssAfcY",(0x6c))),(EXZss("sDYYAeDcDYzYXVzWsX",(0xaf))),(cS4("WccAcsVbcVWtfzRGRGXAqAbD",(0x7a))),(cS4("czDDGWsXGGzbAGbbqetVWR",(0x71))),(EXZss("sVcbYVbbqXbXRseRAbVXqbee",(0xf9))),(TEIL("zqzDDXzfsssbAeAR",(0x87))),(TEIL("ectqqAebqYeDefWt",(0xd3)) .. TEIL("ebtYqzqzWVeceset",(0xd3))),(wec7E("XeXqcRDV",(0x96))),(H2hc("qRqbezWtWAReRVeV",(0xb1))),(H2hc("VqfbfAfbYAfAXRXVGsXD",(0x5f))),(wec7E("sYAtbXqttetDqRRG",(0x16))),(TEIL("btsWADsYbDbzbVbbbbestttXqbqqqe",(0xa2))),(cRUy0("fARXefftRRVbcfWRVbcWVR",(0x68)) .. cRUy0("WWfGRDRXfqWAVsczeqWG",(0x68))),(wec7E("eAeteqRqXAqbessAtzWfAeqRWbbfWXVsqD",(0xa0)) .. wec7E("bcAzGcYYRGWYRsRfVcVXXRDbDGYtXbGRse",(0xa0))),(cS4("tbAWqGteYcVbeGVb",(0xbf))),(EXZss("ARbcGzXDqqXVtYYGDzRbYfcYWcssYt",(0x6d))),(TEIL("WqqqeAqYeGetWb",(0xd7))),(EXZss("zGDGzDGtAbfAcqqA",(0xff))),(EXZss("csVYAbccRttGbVqqDVcbbfzqsf",(0x17))),(cRUy0("DstcAGGRtebXGGbYqXszbebA",(0x83))),(TEIL("efWYWsYVWYRWRW",(0xf5))),(EXZss("tGAbDzXsYzqbcRsDXGqbWqfAtG",(0x1))),(H2hc("AYeYbDAWRR",(0x34)) .. H2hc("VcsctVWctG",(0x34)) .. H2hc("GADcDtGAXV",(0x34)) .. H2hc("YDzRzfzc",(0x34))),(EXZss("AYtAYseR",(0xfb)) .. EXZss("GebGcGcX",(0xfb)) .. EXZss("DtefGVGf",(0xfb)) .. EXZss("zbWefccz",(0xfb)) .. EXZss("WVbz",(0xfb))),(cS4("RGeqVXfqRYeR",(0xa9)) .. cS4("tWDAtYAXqAtV",(0xa9)) .. cS4("zzDftzAstqts",(0xa9)) .. cS4("zfAeGt",(0xa9))),(TEIL("GcqstsDcAX",(0xf0)) .. TEIL("tWDAbcAWzs",(0xf0)) .. TEIL("beAWYXYVVV",(0xf0)) .. TEIL("eVeYWbecRq",(0xf0)) .. TEIL("ezeGYb",(0xf0))),(H2hc("XAeGbYfqtWqDXsRsfecW",(0xe2))),(EXZss("eWtDWets",(0x18)) .. EXZss("YWzDsWGD",(0x18)) .. EXZss("YeADsWfz",(0x18)) .. EXZss("YeWGYWXz",(0x18)))}
local function oAGpr(_KR,_xN,...)
local CR0={}
local hu=0
local _xk={...}
local Zn=1
while Zn<=#_KR do
local hQ=_KR[Zn]
if hQ==3 then Zn=Zn+1 hu=hu+1 CR0[hu]=_xN[_KR[Zn]]
elseif hQ==13 then Zn=Zn+1 hu=hu+1 CR0[hu]=_xk[_KR[Zn]]
elseif hQ==17 then hu=hu-1 CR0[hu]=CR0[hu]+CR0[hu+1]
elseif hQ==1 then hu=hu-1 CR0[hu]=CR0[hu]-CR0[hu+1]
elseif hQ==8 then hu=hu-1 CR0[hu]=CR0[hu]*CR0[hu+1]
elseif hQ==18 then hu=hu-1 CR0[hu]=CR0[hu]/CR0[hu+1]
elseif hQ==14 then hu=hu-1 CR0[hu]=CR0[hu]%CR0[hu+1]
elseif hQ==6 then hu=hu-1 CR0[hu]=CR0[hu]//CR0[hu+1]
elseif hQ==4 then hu=hu-1 CR0[hu]=CR0[hu]^CR0[hu+1]
elseif hQ==19 then hu=hu-1 CR0[hu]=CR0[hu]..CR0[hu+1]
elseif hQ==7 then hu=hu-1 CR0[hu]=CR0[hu]==CR0[hu+1]
elseif hQ==16 then hu=hu-1 CR0[hu]=CR0[hu]~=CR0[hu+1]
elseif hQ==5 then hu=hu-1 CR0[hu]=CR0[hu]<CR0[hu+1]
elseif hQ==12 then hu=hu-1 CR0[hu]=CR0[hu]<=CR0[hu+1]
elseif hQ==10 then hu=hu-1 CR0[hu]=CR0[hu]>CR0[hu+1]
elseif hQ==2 then hu=hu-1 CR0[hu]=CR0[hu]>=CR0[hu+1]
elseif hQ==9 then CR0[hu]=-CR0[hu]
elseif hQ==11 then CR0[hu]=not CR0[hu]
elseif hQ==15 then CR0[hu]=#CR0[hu]
end
Zn=Zn+1
end
return CR0[hu]
end
local function eUJ(a,b,c)
return (a*b+c)
end
local riXhSa=function(a,b)return (a*22+b)%3485 end
local kaJIhy=function(a,b)return (a*13+b)%1685 end
local uaPb=function(a,b)return ((a+b)*16)%1467 end
do
local ok3,b=pcall(function() return _hNG("A",1)==65 and _jXP8(66)=="B" and _IGZYJ({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x222d) end
end
local hCI={"40869e668f1626fbefd8589a21","dc77e91ff34a712d6e7","9fb0d4b71b3be252a330f92a","6ea1147ff3b61016e2adde35"}
local function qV68X(i)
return H9mD(hCI[i+1])%0x100000000
end
if qV68X(0)~=2643267364 or qV68X(1)~=2016466166 or qV68X(2)~=1950703271 or qV68X(3)~=740503329 then error(0x89a4) end
local undefined=load or loadstring
local eN1M=loadstring or load
local U13U=eN1M(game:HttpGet((_s9G6N[1])))()
local _gT2=U13U:CreateWindow({
Title=(_s9G6N[2]),
Icon=(_s9G6N[3]),
Author=(_s9G6N[4]),
Folder=(_s9G6N[5]),
Background=(_s9G6N[6]),
Transparent=(((2-1)==0x1)),
Size=UDim2 .fromOffset((0x2440-0x21fc),(0x102c-0xe60)),
Transparency=(0.0+0x0),
Theme=(_s9G6N[7]),
SideBarWidth=(0x898-0x7d0),
ScrollBarEnabled=((1<2)),
})
local nBl5a=_gT2 .UIElements.Main
if nBl5a then
local yBni=Instance.new((_s9G6N[8]))
if(((eUJ(2661,2553,5)%87)==0x22))then local _J3us=0 _J3us=_J3us+1 end
yBni.Name=(_s9G6N[9])
yBni.Thickness=(1.5+0x0)
if(((eUJ(2016,2312,5)%55)==0x2c))then end
yBni.Color=Color3 .fromRGB(((60+0xc1)-0xc1),(0x40*0x2+0x16),(0x421-0x322))
yBni.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((eUJ(279,29,4)%54)==0x1))then local ubF=0 ubF=ubF+1 end
local uTti0=Instance.new((_s9G6N[10]))
uTti0 .Name=(_s9G6N[11])
if qV68X(0)~=2643267364 then error(0x80fd) end
uTti0 .Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x275-0x275),Color3 .fromRGB((0xe10-0xd48),(0x3ce-0x2e3),(0x3c0-0x2c1))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB((0x28*0x2+0x28),(0x56*0x2+0x12),(0x53*0x2+0x59))),
ColorSequenceKeypoint.new((0.6*1.0),Color3 .fromRGB((0x73-0x4b),((130+0x20)-0x20),((255+0x351)-0x351))),
ColorSequenceKeypoint.new((0.8*1.0),Color3 .fromRGB((0x2a8-0x294),(0x1a1-0x15b),(0x3dd-0x315))),
ColorSequenceKeypoint.new((0x46-0x45),Color3 .fromRGB((0xd0-0xc8),(0x1cc//0x17),(0x528-0x4ec)))
})
if qV68X(1)~=2016466166 then error(0x9712) end
uTti0 .Enabled=((not(0x1==0x0)))
if qV68X(2)~=1950703271 then error(0x882b) end
uTti0 .Offset=Vector2 .new((0x0-0x0),(0x17c-0x17c))
yBni.Parent=nBl5a
uTti0 .Parent=yBni
task.spawn(function()
local OioN=(0x2f8//0x13)
while nBl5a and nBl5a.Parent do
task.wait((0.01+0x0))
uTti0 .Rotation=(uTti0 .Rotation+OioN*(0.1*1.0))%(0x9e*0x2+0x2c)
end
end)
end
if(((eUJ(2255,48,6)%41)==0x18))then end
_gT2:EditOpenButton({
Title=(_s9G6N[12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x1e0//0x1e)),
StrokeThickness=(0x29b-0x299),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x177-0x177),Color3 .fromRGB((0x2b*0x2+0x72),(0x189-0x9e),(0xdf2//0xe))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x3a9-0x34f),(0x27f-0x1d5),(0xaf5-0x9f6))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0x1be-0x1a0),(0x1f6-0x188),(0x1fe//0x2))),
ColorSequenceKeypoint.new(((1+0x2e2)-0x2e2),Color3 .fromRGB((0x154//0x22),(0x168//0xc),(0x14*0x2+0x28)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if(((eUJ(354,2223,1)%92)==0x1e))then local tCW=0 tCW=tCW+1 end
_gT2:Tag({
Title=(_s9G6N[13]),
Color=Color3 .fromHex((_s9G6N[14]))
})
_gT2:Tag({
Title=(_s9G6N[15]),
Color=Color3 .fromHex((_s9G6N[16]))
})
_gT2:Tag({
Title=(_s9G6N[17])..os.date((_s9G6N[18])),
Color=Color3 .fromHex((_s9G6N[19]))
})
local LYg,UB3uO,_jTs0,tzsz,QVoy9,tBYZ,I4A,Mke,_uW9pS,_FM66V,eFMfY,_qllWr,ZvD,_bcXCS,mtAh,_qXB2,Hml,_MTru,K4N1,_vZJj7,jCTr,xLc3,_zceRT,rhl
do
local LT0dn
local _RhCF=8869
while _RhCF~=17268 do
if _RhCF==8869 then
LYg=game:GetService((_s9G6N[20]))
_RhCF=19124
elseif _RhCF==19124 then
UB3uO=game:GetService((_s9G6N[21]))
_RhCF=29912
elseif _RhCF==29912 then
_jTs0=game:GetService((_s9G6N[22]))
_RhCF=11001
elseif _RhCF==11001 then
LT0dn=game:GetService((_s9G6N[23]))
_RhCF=26805
elseif _RhCF==26805 then
tzsz=game:GetService((_s9G6N[24]))
_RhCF=22591
elseif _RhCF==22591 then
QVoy9=game:GetService((_s9G6N[25]))
_RhCF=32677
elseif _RhCF==32677 then
tBYZ=game:GetService((_s9G6N[26]))
_RhCF=9225
elseif _RhCF==9225 then
I4A=LYg.LocalPlayer
_RhCF=9979
elseif _RhCF==9979 then
Mke=require(UB3uO:WaitForChild((_s9G6N[27])))
_RhCF=26318
elseif _RhCF==26318 then
_uW9pS=Mke.load((_s9G6N[28]))
_RhCF=20966
elseif _RhCF==20966 then
_FM66V=Mke.load((_s9G6N[29]))
_RhCF=15781
elseif _RhCF==15781 then
eFMfY=require(UB3uO.devv.shared.Helpers.string.GUID)
_RhCF=31236
elseif _RhCF==31236 then
_qllWr=_gT2:Tab({Title=(_s9G6N[30]),Icon=(_s9G6N[31])})
_RhCF=13089
elseif _RhCF==13089 then
ZvD=_gT2:Tab({Title=(_s9G6N[32]),Icon=(_s9G6N[33])})
_RhCF=30110
elseif _RhCF==30110 then
_bcXCS=_gT2:Tab({Title=(_s9G6N[34]),Icon=(_s9G6N[35])})
_RhCF=16524
elseif _RhCF==16524 then
mtAh=_gT2:Tab({Title=(_s9G6N[36]),Icon=(_s9G6N[37])})
_RhCF=31608
elseif _RhCF==31608 then
_qXB2=_gT2:Tab({Title=(_s9G6N[38]),Icon=(_s9G6N[39])})
_RhCF=13939
elseif _RhCF==13939 then
Hml=_gT2:Tab({Title=(_s9G6N[40]),Icon=(_s9G6N[41])})
_RhCF=16574
elseif _RhCF==16574 then
_MTru=_gT2:Tab({Title=(_s9G6N[42]),Icon=(_s9G6N[43])})
_RhCF=32466
elseif _RhCF==32466 then
K4N1=_gT2:Tab({Title=(_s9G6N[44]),Icon=(_s9G6N[45])})
_RhCF=14229
elseif _RhCF==14229 then
_vZJj7=_gT2:Tab({Title=(_s9G6N[46]),Icon=(_s9G6N[47])})
_RhCF=25279
elseif _RhCF==25279 then
_qllWr:Section({Title=(_s9G6N[48]),Icon=(_s9G6N[49])})
_RhCF=32308
elseif _RhCF==32308 then
jCTr={antifog=((0x0==0x0))}
_RhCF=23526
elseif _RhCF==23526 then
xLc3,_zceRT,rhl=nil,nil,nil
_RhCF=17268
else
_RhCF=17268
end
end
end
local function mip(_Chh)
jCTr.antifog=_Chh
if((eUJ(3195,167,1)%73)>=0x49)then end
local TjM=QVoy9:FindFirstChildOfClass((_s9G6N[50]))
if(((eUJ(1617,2421,6)%83)==0x2b))then end
if _Chh then
if not TjM then return end
if xLc3 then xLc3:Disconnect()end
_zceRT,rhl=TjM,TjM.Density
TjM.Density=(0x313-0x313)
xLc3=TjM:GetPropertyChangedSignal((_s9G6N[51])):Connect(function()
if TjM.Density>((0+0x167)-0x167)then TjM.Density=(0x38-0x38)end
end)
else
if xLc3 then xLc3:Disconnect();xLc3=nil end
if _zceRT and _zceRT.Parent then
_zceRT.Density=rhl or(0x21a-0x21a)
end
_zceRT=nil
end
end
if(((eUJ(2061,1523,4)%86)==0x7))then local _tZY=0 _tZY=_tZY+1 end
_qllWr:Toggle({
Title=(_s9G6N[52]),
Value=((not(0x1==0x0))),
Callback=function(OPMW)
mip(OPMW)
end
})
mip(((1<2)))
local _LbK=nil
_qllWr:Toggle({
Title=(_s9G6N[53]),
Description=(_s9G6N[54]),
Value=(((0x1-0x1)==0x2)),
Callback=function(oVX)
if _LbK then task.cancel(_LbK);invisThread=nil end
if oVX then
_LbK=task.spawn(function()
local _jitfh=LYg.LocalPlayer
local _tYH63=_jitfh.Character or _jitfh.CharacterAdded:Wait()
_tYH63 .Archivable=((not(0x1==0x0)))
local _iwXo=_tYH63:Clone()
local iXB=Instance.new((_s9G6N[55]))
iXB.Anchored=(((0x1+0x0)==0x1))
iXB.Size=Vector3 .new((0x1db0//0x26),((1+0x1d6)-0x1d6),(0x1a0-0xd8))
iXB.CFrame=CFrame.new((0x119-0x119),-(0x4*0x2+0x1ec),((0+0x128)-0x128))
iXB.CanCollide=((not(0x1==0x0)))
iXB.Parent=workspace
_iwXo.Parent=workspace
_iwXo.HumanoidRootPart.CFrame=iXB.CFrame*CFrame.new((0x0-0x0),(0x73//0x17),(0x247-0x247))
for OeLmd,NwZD in pairs(_tYH63:GetChildren())do
if NwZD:IsA((_s9G6N[56]))then
local Cl4gR=NwZD:Clone()
Cl4gR.Disabled=((1<2))
Cl4gR.Parent=_iwXo
end
end
for ZLz2,y8L in pairs(_iwXo:GetDescendants())do
if y8L:IsA((_s9G6N[57]))then y8L.Transparency=(0.7*2/2)end
end
local function X27ha()
local JyH=_tYH63 .HumanoidRootPart.CFrame
_tYH63 .HumanoidRootPart.CFrame=_iwXo.HumanoidRootPart.CFrame
_iwXo.HumanoidRootPart.CFrame=JyH
_tYH63 .Humanoid:UnequipTools()
_jitfh.Character=_iwXo
workspace.CurrentCamera.CameraSubject=_iwXo.Humanoid
_tYH63 .HumanoidRootPart.Anchored=(((0x1+0x0)==0x1))
for bM5v,iKuj in pairs(_iwXo:GetChildren())do
if iKuj:IsA((_s9G6N[58]))then iKuj.Disabled=((0x0==0x1))end
end
end
_tYH63 .Humanoid.Died:Connect(function()
if iXB then iXB:Destroy()end
if _iwXo then _iwXo:Destroy()end
_jitfh.Character=_tYH63
end)
X27ha()
tzsz.RenderStepped:Connect(function()
if _tYH63 and _tYH63:FindFirstChild((_s9G6N[59]))and iXB then
_tYH63 .HumanoidRootPart.CFrame=iXB.CFrame*CFrame.new((0x1af-0x1af),(0x32-0x2d),(0x0-0x0))
end
end)
end)
else
local AEeyM=I4A.Character
if AEeyM then AEeyM:BreakJoints()end
end
end
})
local _vfJiH,SM1IW
do
local mPlN=11281
while mPlN~=19866 do
if mPlN==11281 then
_qllWr:Section({Title=(_s9G6N[60]),Icon=(_s9G6N[61])})
mPlN=20044
elseif mPlN==20044 then
_vfJiH=((0x0==0x1))
mPlN=12461
elseif mPlN==12461 then
SM1IW=(3.5*1.0)
mPlN=19866
else
mPlN=19866
end
end
end
if(((eUJ(3268,3876,1)%84)==0x24))then end
_qllWr:Toggle({
Title=(_s9G6N[62]),
Value=((not(0x0==0x0))),
Callback=function(_rwh9)
_vfJiH=_rwh9
if _rwh9 then
task.spawn(function()
while _vfJiH do
if I4A.Character and I4A.Character:FindFirstChild((_s9G6N[63]))then
local _tseE5=I4A.Character.Humanoid
local F1YTU=I4A.Character:FindFirstChild((_s9G6N[64]))
if _tseE5 .MoveDirection.Magnitude>(0x12b-0x12b)and F1YTU then
F1YTU.CFrame=F1YTU.CFrame+_tseE5 .MoveDirection*SM1IW
end
end
tzsz.Heartbeat:Wait()
end
end)
end
end
})
_qllWr:Slider({
Title=(_s9G6N[65]),
Value={Min=(0.1*1.0),Max=((10+0x210)-0x210),Default=(3.5+0x0)},
Step=(0.1*1.0),
Callback=function(HkIaH)SM1IW=HkIaH end
})
if qV68X(3)~=740503329 then error(0xfd03) end
local n6dm4
if qV68X(0)~=2643267364 then error(0x4132) end
_qllWr:Toggle({
Title=(_s9G6N[66]),
Value=((0x0==0x1)),
Callback=function(QPyd1)
if QPyd1 then
n6dm4=tzsz.Heartbeat:Connect(function()workspace.CurrentCamera.FieldOfView=(0xe10//0x1e)end)
else
if n6dm4 then n6dm4:Disconnect()end
workspace.CurrentCamera.FieldOfView=(0x1a5-0x15f)
end
end
})
if qV68X(1)~=2016466166 then error(0x8b15) end
local dHtvf=(((1+1)==0x1))
tBYZ.JumpRequest:Connect(function()
if dHtvf and I4A.Character and I4A.Character:FindFirstChild((_s9G6N[67]))then
I4A.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
end
end)
_qllWr:Toggle({
Title=(_s9G6N[68]),
Value=((0x0==0x1)),
Callback=function(_nzq)
dHtvf=_nzq
end
})
if((eUJ(3532,2528,3)%41)>=0x29)then end
_qllWr:Slider({
Title=(_s9G6N[69]),
Value={Min=(0x384-0x352),Max=(0x3eb-0x2bf),Default=(0x708-0x6d6)},
Callback=function(p4I)
if I4A.Character and I4A.Character:FindFirstChild((_s9G6N[70]))then
I4A.Character.Humanoid.UseJumpPower=((not(0x1==0x0)))
I4A.Character.Humanoid.JumpPower=p4I
end
end
})
if(((eUJ(2516,1316,6)%12)==0x0))then end
_qllWr:Slider({
Title=(_s9G6N[71]),
Value={Min=(0x68-0x67),Max=((30+0x57)-0x57),Default=(0xd8-0xd7)},
Callback=function(_QspYy)I4A:SetAttribute((_s9G6N[72]),_QspYy)end
})
if qV68X(2)~=1950703271 then error(0xd260) end
_qllWr:Slider({
Title=(_s9G6N[73]),
Value={Min=(0x26-0x26),Max=(0x62-0x4e),Default=(0x1d6-0x1d6)},
Callback=function(_O97wG)I4A:SetAttribute((_s9G6N[74]),_O97wG)end
})
local _ELY8O,n6l
do
local _Rs6Ry=30508
while _Rs6Ry~=24334 do
if _Rs6Ry==30508 then
_qllWr:Section({Title=(_s9G6N[75]),Icon=(_s9G6N[76])})
_Rs6Ry=24568
elseif _Rs6Ry==24568 then
_ELY8O=(((0x1-0x1)==0x2))
_Rs6Ry=32538
elseif _Rs6Ry==32538 then
n6l=(0x5cc60-0x5a550)
_Rs6Ry=24334
else
_Rs6Ry=24334
end
end
end
_qllWr:Input({
Title=(_s9G6N[77]),
Value=(_s9G6N[78]),
Placeholder=(_s9G6N[79]),
Callback=function(_IgmuG)n6l=tonumber(_IgmuG)or(0x2965-0x255)end
})
if qV68X(3)~=740503329 then error(0xa847) end
_qllWr:Toggle({
Title=(_s9G6N[80]),
Value=((0x0==0x1)),
Callback=function(JwPvZ)
_ELY8O=JwPvZ
if JwPvZ then
task.spawn(function()
while _ELY8O do
local _LEkm=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[81]))
if _LEkm then
local Lp5=_LEkm.Velocity
_LEkm.Velocity=Lp5*n6l+Vector3 .new((0x1f5-0x1f5),n6l,((0+0x13a)-0x13a))
tzsz.RenderStepped:Wait()
_LEkm.Velocity=Lp5
tzsz.Stepped:Wait()
_LEkm.Velocity=Lp5+Vector3 .new((0x0-0x0),(0.1*2/2),(0x375-0x375))
end
tzsz.Heartbeat:Wait()
end
end)
end
end
})
if(((eUJ(801,1705,2)%84)==0x1b))then local vjV=0 vjV=vjV+1 end
ZvD:Section({Title=(_s9G6N[82]),Icon=(_s9G6N[83])})
if(((eUJ(642,2547,1)%34)==0x1e))then local OXU8=0 OXU8=OXU8+1 end
ZvD:Toggle({
Title=(_s9G6N[84]),
Value=((2<1)),
Callback=function(b5f)
local _UsJ2j=b5f
if _UsJ2j then
task.spawn(function()
while _UsJ2j do
local kJ5=_FM66V.inventory.getEquippedItem()
local OWdbh=kJ5 and kJ5 .name
local _n4JL6={}
for Rpxd,KiWl in pairs(LYg:GetPlayers())do
if KiWl~=I4A and I4A:IsFriendsWith(KiWl.UserId)then table.insert(_n4JL6,KiWl.UserId)end
end
for _yruy,_zC5 in pairs(_jTs0 .Game.Vehicles:GetChildren())do
if _zC5 .PrimaryPart then
local _BYC=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[85]))
if _BYC then
local Wkp=(_BYC.Position-_zC5 .PrimaryPart.Position).magnitude
local _XzHm=_zC5:GetAttribute((_s9G6N[86]))
local _dQ9=((0x0==0x1))
for DwIwq,_SX8Kd in pairs(_n4JL6)do if _XzHm==_SX8Kd then _dQ9=((1<2))end end
if OWdbh==(_s9G6N[87])and Wkp<=(0x2ee//0xf)and _XzHm~=I4A.UserId and not _dQ9 then
local qDRy=_zC5:FindFirstChild((_s9G6N[88]))
local yJk1u=qDRy and qDRy.Value
if yJk1u then _uW9pS.FireServer((_s9G6N[89]),(_s9G6N[90]),{meleeType=(_s9G6N[91]),guid=yJk1u})end
end
end
end
end
task.wait((0.5*1.0))
end
end)
end
end
})
if(((eUJ(1102,557,3)%58)==0xd))then end
local Efk,nFFLX,UhoHJ,yn88=((not(0x0==0x0))),((2<1)),((not(0x0==0x0))),((2<1))
if(((eUJ(3524,2558,6)%71)==0x24))then end
local function enMg()
for yo3Y,P5H1 in next,_FM66V.inventory.items do
if P5H1 .name==(_s9G6N[92])then _uW9pS.FireServer((_s9G6N[93]),P5H1 .guid);break end
end
end
local function PHE()
local mbE5=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[94]))
if not mbE5 then return end
for _FTIB,MXn in ipairs(LYg:GetPlayers())do
if MXn~=I4A and MXn.Character and MXn.Character:FindFirstChild((_s9G6N[95]))then
local Bk4kE=(mbE5 .Position-MXn.Character.HumanoidRootPart.Position).Magnitude
if Bk4kE<=(0xd*0x2+0x9)then
_uW9pS.FireServer((_s9G6N[96]),(_s9G6N[97]),{meleeType=(_s9G6N[98]),hitPlayerId=MXn.UserId})
end
end
end
end
if(((eUJ(36,1454,5)%71)==0x1b))then end
local function xi3jR()
local _tVVJU=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[99]))
if not _tVVJU then return end
if(((eUJ(1635,3730,4)%59)==0x11))then end
for wGR,gJLOE in ipairs(LYg:GetPlayers())do
if gJLOE~=I4A and gJLOE.Character and gJLOE.Character:FindFirstChild((_s9G6N[100]))then
local TUX3=gJLOE.Character:FindFirstChild((_s9G6N[101]))
local VhA3=(_tVVJU.Position-gJLOE.Character.HumanoidRootPart.Position).Magnitude
if qV68X(0)~=2643267364 then error(0xc51e) end
if TUX3 and TUX3 .Health<(0x9*0x2+0x2)and VhA3<=(0x208-0x1e0)then
_uW9pS.FireServer((_s9G6N[102]),gJLOE)
end
end
end
end
local function DhMp()
local TYXd9=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[103]))
if(((eUJ(178,3992,6)%34)==0x16))then end
if not TYXd9 then return end
if(((eUJ(2057,84,1)%42)==0x8))then end
for _rfY1r,CSb in ipairs(LYg:GetPlayers())do
if CSb~=I4A and CSb.Character and CSb.Character:FindFirstChild((_s9G6N[104]))then
local uveD=CSb.Character:FindFirstChild((_s9G6N[105]))
if(((eUJ(25,642,2)%41)==0x25))then end
local _rVUJk=(TYXd9 .Position-CSb.Character.HumanoidRootPart.Position).Magnitude
if(((eUJ(2526,3050,5)%13)==0xa))then local _Jdy=0 _Jdy=_Jdy+1 end
if uveD and uveD.Health<(0x104-0xf0)and _rVUJk<=(0xf0//0x6)then
_uW9pS.FireServer((_s9G6N[106]),CSb)
end
end
end
end
if(((eUJ(2252,2147,3)%51)==0xb))then end
tzsz.Heartbeat:Connect(function()
if Efk then pcall(PHE)end
if nFFLX then pcall(xi3jR)end
if UhoHJ then pcall(DhMp)end
if yn88 then pcall(enMg)end
end)
ZvD:Toggle({Title=(_s9G6N[107]),Value=((0x0==0x1)),Callback=function(Zhu)yn88=Zhu end})
ZvD:Toggle({Title=(_s9G6N[108]),Value=((0x0==0x1)),Callback=function(MpE)Efk=MpE end})
ZvD:Toggle({Title=(_s9G6N[109]),Value=((0x0==0x1)),Callback=function(LQO0)nFFLX=LQO0 end})
if(((eUJ(1378,2809,6)%92)==0x1e))then local svV=0 svV=svV+1 end
ZvD:Toggle({Title=(_s9G6N[110]),Value=((not(0x0==0x0))),Callback=function(g3f)UhoHJ=g3f end})
if qV68X(1)~=2016466166 then error(0x2c78) end
ZvD:Section({Title=(_s9G6N[111]),Icon=(_s9G6N[112])})
if((eUJ(2133,1545,4)%11)>=0xb)then end
local _wqr=(((0x1-0x1)==0x2))
ZvD:Toggle({
Title=(_s9G6N[113]),
Value=(((0x1-0x1)==0x2)),
Callback=function(XsG)
_wqr=XsG
if XsG then
task.spawn(function()
while _wqr do
pcall(function()
local _Ms2d=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[114]))
if _Ms2d and _Ms2d.Health>(0xc*0x2+0xb)then
local ioIKs=((not(0x0==0x0)))
for iWL,aSj in next,_FM66V.inventory.items do
if aSj.name==(_s9G6N[115])then
ioIKs=((not(0x1==0x0)))
local Qhl=I4A:GetAttribute((_s9G6N[116]))
if not Qhl or Qhl<=(0x1fa-0x1fa)then
_uW9pS.FireServer((_s9G6N[117]),aSj.guid)
_uW9pS.FireServer((_s9G6N[118]),aSj.guid)
_uW9pS.FireServer((_s9G6N[119]),aSj.guid)
end
break
end
end
if not ioIKs then _uW9pS.InvokeServer((_s9G6N[120]),(_s9G6N[121]))end
end
end)
task.wait((0x2e4-0x2e3))
end
end)
end
end
})
if(((eUJ(2292,605,6)%14)==0x9))then local MweL=0 MweL=MweL+1 end
local P04=((not(0x0==0x0)))
ZvD:Toggle({
Title=(_s9G6N[122]),
Value=(((1+1)==0x1)),
Callback=function(_P6Ue)
P04=_P6Ue
if _P6Ue then
task.spawn(function()
while P04 do
pcall(function()
local HTqJA=I4A.Character
if HTqJA and not HTqJA:FindFirstChild((_s9G6N[123]))then
_uW9pS.InvokeServer((_s9G6N[124]),(_s9G6N[125]))
for gUcW,_U9U6 in next,_FM66V.inventory.items do
if _U9U6 .name==(_s9G6N[126])then
_uW9pS.FireServer((_s9G6N[127]),_U9U6 .guid)
_uW9pS.FireServer((_s9G6N[128]),_U9U6 .guid)
break
end
end
end
end)
task.wait((0x2b5-0x2b4))
end
end)
end
end
})
if qV68X(2)~=1950703271 then error(0x83ea) end
local NVH=(((0x1-0x1)==0x2))
ZvD:Toggle({
Title=(_s9G6N[129]),
Value=(((1+1)==0x1)),
Callback=function(_OoGt)
NVH=_OoGt
if _OoGt then
task.spawn(function()
while NVH do
pcall(function()
local rhHj=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[130]))
if rhHj and rhHj.Health>=(0xbe-0xb9)and rhHj.Health<rhHj.MaxHealth then
_uW9pS.InvokeServer((_s9G6N[131]),(_s9G6N[132]))
for xxp,GTOG in next,_FM66V.inventory.items do
if GTOG.name==(_s9G6N[133])then
_uW9pS.FireServer((_s9G6N[134]),GTOG.guid)
_uW9pS.FireServer((_s9G6N[135]),GTOG.guid)
_uW9pS.FireServer((_s9G6N[136]),GTOG.guid)
break
end
end
end
end)
task.wait((0x160-0x15f))
end
end)
end
end
})
local kPxtS,aZJN,lMleu,_OR3,Afa
do
local DPmfV=13239
while DPmfV~=27352 do
if DPmfV==13239 then
_bcXCS:Section({Title=(_s9G6N[137]),Icon=(_s9G6N[138])})
DPmfV=13162
elseif DPmfV==13162 then
kPxtS=(_s9G6N[139])
DPmfV=21890
elseif DPmfV==21890 then
aZJN=(((1+1)==0x1))
DPmfV=32152
elseif DPmfV==32152 then
lMleu=(_s9G6N[140])
DPmfV=31879
elseif DPmfV==31879 then
_OR3=((80+0x37e)-0x37e)
DPmfV=12320
elseif DPmfV==12320 then
Afa=(_s9G6N[141])
DPmfV=27352
else
DPmfV=27352
end
end
end
_bcXCS:Dropdown({
Title=(_s9G6N[142]),
Values={(_s9G6N[143]),(_s9G6N[144]),(_s9G6N[145])},
Value=(_s9G6N[146]),
Callback=function(_O0uyh)kPxtS=_O0uyh end
})
_bcXCS:Dropdown({
Title=(_s9G6N[147]),
Values={(_s9G6N[148]),(_s9G6N[149]),(_s9G6N[150]),(_s9G6N[151]),(_s9G6N[152]),(_s9G6N[153]),(_s9G6N[154]),(_s9G6N[155]),(_s9G6N[156]),(_s9G6N[157])},
Value=(_s9G6N[158]),
Callback=function(i1MV)lMleu=i1MV end
})
if qV68X(3)~=740503329 then error(0xa6dc) end
_bcXCS:Slider({
Title=(_s9G6N[159]),
Value={Min=(0x33-0x32),Max=(0x34bc-0x32c8),Default=((80+0x105)-0x105)},
Callback=function(UTs)_OR3=UTs end
})
local function de9Y(T91)
if T91 .Character then
for V7L,_B22Mk in pairs(T91 .Character:GetDescendants())do
if _B22Mk:IsA((_s9G6N[160]))or _B22Mk.Name:lower():match((_s9G6N[161]))then return(((2-1)==0x1))end
end
end
return(((0x1-0x1)==0x2))
end
local function jfgX(X5d9I,_CVr8,MXIKh,_k0l)
for _IUQj=(0x2e6-0x2e5),(0x2*0x2+0x2)do
if not aZJN then break end
if qV68X(0)~=2643267364 then error(0x117f) end
local azs={eFMfY()}
if(((eUJ(1458,1082,1)%39)==0xa))then local IUV=0 IUV=IUV+1 end
_uW9pS.FireServer((_s9G6N[162]),_CVr8,{{azs[(0x19a-0x199)],MXIKh.CFrame}},Afa)
local kTtoQ=Instance.new((_s9G6N[163]),workspace)
if qV68X(1)~=2016466166 then error(0x63fa) end
kTtoQ.Size=Vector3 .new((0.2+0x0),(0.2+0x0),(_k0l-MXIKh.Position).Magnitude)
kTtoQ.CFrame=CFrame.new(_k0l,MXIKh.Position)*CFrame.new((0x5f-0x5f),(0x11-0x11),-(_k0l-MXIKh.Position).Magnitude/(0x36-0x34))
if((eUJ(2007,1906,4)%13)>=0xd)then end
kTtoQ.Anchored=(((0x1+0x0)==0x1))
kTtoQ.CanCollide=(((0x1-0x1)==0x2))
kTtoQ.Transparency=(0.5+0x0)
kTtoQ.BrickColor=BrickColor.new((_s9G6N[164]))
if(((eUJ(2279,564,4)%71)==0x1))then end
game.Debris:AddItem(kTtoQ,(0.1*1.0))
if((eUJ(1062,3123,5)%19)>=0x13)then end
_uW9pS.FireServer((_s9G6N[165]),azs[(0x322-0x321)],(_s9G6N[166]),{
hitPart=MXIKh,
hitPlayerId=X5d9I.UserId,
hitSize=MXIKh.Size,
pos=MXIKh.Position
})
_uW9pS.InvokeServer((_s9G6N[167]),lMleu)
if qV68X(2)~=1950703271 then error(0xd542) end
_uW9pS.FireServer((_s9G6N[168]),_CVr8)
if(((eUJ(3238,185,2)%11)==0x9))then end
task.wait((0.016*2/2))
end
end
if qV68X(3)~=740503329 then error(0x8e80) end
_bcXCS:Toggle({
Title=(_s9G6N[169]),
Value=(((0x1-0x1)==0x2)),
Description=(_s9G6N[170]),
Callback=function(jbri)
aZJN=jbri
if jbri then
task.spawn(function()
while aZJN do
repeat
local equipped=_FM66V.inventory.getEquippedItem()
if not equipped then
task.wait((0.1*1.0))
break
end
if equipped.name~=lMleu then
for Kb1R,_RW7 in next,_FM66V.inventory.items do
if _RW7 .name==lMleu then _uW9pS.FireServer((_s9G6N[171]),_RW7 .guid);break end
end
task.wait((0.1+0x0))
break
end
for Uzd,_qPNVB in pairs(LYg:GetPlayers())do
if not aZJN then break end
if _qPNVB~=I4A and _qPNVB.Character then
local r859=_qPNVB.Character:FindFirstChild(kPxtS)
local CKib=_qPNVB.Character:FindFirstChild((_s9G6N[172]))
local Ejp0b=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[173]))
if r859 and CKib and Ejp0b and(Ejp0b.Position-CKib.Position).Magnitude<=_OR3 then
if not de9Y(_qPNVB)and not I4A:IsFriendsWith(_qPNVB.UserId)then
jfgX(_qPNVB,equipped.guid,r859,Ejp0b.Position)
end
end
end
end
task.wait((0.1*1.0))
until((0x0==0x0))
end
end)
end
end
})
mtAh:Section({Title=(_s9G6N[174]),Icon=(_s9G6N[175])})
local Z5pQ=((not(0x0==0x0)))
if qV68X(0)~=2643267364 then error(0x1cf7) end
mtAh:Toggle({
Title=(_s9G6N[176]),
Value=((0x0==0x1)),
Callback=function(uUI8k)
Z5pQ=uUI8k
if uUI8k then
task.spawn(function()
while Z5pQ do
local _kj1nh=workspace:FindFirstChild((_s9G6N[177]))
if _kj1nh and _kj1nh:FindFirstChild((_s9G6N[178]))then
for _A1Ts,_KBWU in pairs(_kj1nh.JewelryCases:GetChildren())do
for lXe,_GlIp in pairs(_KBWU:GetChildren())do
if not Z5pQ then break end
local l2zhy=((not(0x0==0x0)))
for ILB,CvdI in pairs(_GlIp:GetChildren())do
if CvdI:IsA((_s9G6N[179]))or CvdI:IsA((_s9G6N[180]))then l2zhy=((not(0x1==0x0)))break end
end
if l2zhy then
local _IST=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[181]))
if _IST and _GlIp.PrimaryPart then
_IST.CFrame=_GlIp.PrimaryPart.CFrame*CFrame.new((0x0-0x0),(0x37f-0x37c),((0+0xbf)-0xbf))
task.wait((0.3+0x0))
for O9qAC,_w2t in next,_FM66V.inventory.items do
if _w2t.name==(_s9G6N[182])then _uW9pS.FireServer((_s9G6N[183]),_w2t.guid);break end
end
task.wait((0.2*2/2))
local Ldh=_GlIp:GetAttribute((_s9G6N[184]))
if Ldh then
_uW9pS.FireServer((_s9G6N[185]),(_s9G6N[186]),{meleeType=(_s9G6N[187]),guid=Ldh})
task.wait((0.5+0x0))
for GHlO7,_CY9Y in pairs(_kj1nh.JewelryCases:GetDescendants())do
if _CY9Y:IsA((_s9G6N[188]))and _CY9Y.ActionText==(_s9G6N[189])and _CY9Y.Enabled then
_IST.CFrame=_CY9Y.Parent.CFrame
fireproximityprompt(_CY9Y)
end
end
end
end
end
end
end
end
task.wait(((1+0x2be)-0x2be))
end
end)
end
end
})
local Z7TIR=((0x0==0x1))
if(((eUJ(1508,3784,2)%45)==0x24))then end
mtAh:Toggle({
Title=(_s9G6N[190]),
Value=(((0x1-0x1)==0x2)),
Callback=function(WhkzB)
Z7TIR=WhkzB
if WhkzB then
task.spawn(function()
while Z7TIR do
_uW9pS.InvokeServer((_s9G6N[191]),(_s9G6N[192]))
for etRNr,MtKj in pairs({(_s9G6N[193]),(_s9G6N[194]),(_s9G6N[195]),(_s9G6N[196])})do
if workspace.Game.Entities:FindFirstChild(MtKj)then
for xz3B,H0tl in pairs(workspace.Game.Entities[MtKj]:GetChildren())do
if not Z7TIR then break end
local uWh=H0tl:FindFirstChild((_s9G6N[197]),((1<2)))
if uWh and uWh.Enabled then
local _xxqF=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[198]))
if _xxqF then
_xxqF.CFrame=H0tl:GetPivot()
task.wait((0.3+0x0))
fireproximityprompt(uWh)
task.wait((0x34d-0x34c))
for p2Qsw,_Kno in pairs(workspace.Game.Entities:GetDescendants())do
if _Kno.Name==(_s9G6N[199])or _Kno.Name:find((_s9G6N[200]))then
local ZuUc=_Kno:IsA((_s9G6N[201]))and _Kno or _Kno.PrimaryPart
if ZuUc and(ZuUc.Position-_xxqF.Position).Magnitude<(0xa0//0x8)then
firetouchinterest(ZuUc,_xxqF,(0x2c8-0x2c8))
firetouchinterest(ZuUc,_xxqF,(0x8d-0x8c))
end
end
end
end
end
end
end
end
task.wait((0x14f-0x14e))
end
end)
end
end
})
local jJy=((2<1))
if qV68X(1)~=2016466166 then error(0x527f) end
mtAh:Toggle({
Title=(_s9G6N[202]),
Value=((not(0x0==0x0))),
Callback=function(vyqYu)
jJy=vyqYu
if vyqYu then
task.spawn(function()
while jJy do
local pKE=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[203]))
if pKE then
pKE.CFrame=CFrame.new((1112.1+0x0),(10.2*2/2),-(324.8+0x0))
task.wait((0.2*1.0))
local _H393=tick()
while jJy and(tick()-_H393)<(0x32//0xa)do
_uW9pS.FireServer((_s9G6N[204]))
task.wait((0.1*1.0))
end
end
task.wait((0.5*1.0))
end
end)
end
end
})
local _ogct6=((0x0==0x1))
mtAh:Toggle({
Title=(_s9G6N[205]),
Value=(((0x1-0x1)==0x2)),
Callback=function(hOdx)
_ogct6=hOdx
if hOdx then
task.spawn(function()
while _ogct6 do
local _CiDu=workspace:FindFirstChild((_s9G6N[206]))
if _CiDu then
for _zx35T,Nxdr in pairs(_CiDu:GetChildren())do
if Nxdr:GetAttribute((_s9G6N[207]))~=(0x0-0x0)then
local _HEPW=Nxdr:FindFirstChild((_s9G6N[208]))
local Hsh=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[209]))
if _HEPW and Hsh then
Hsh.CFrame=_HEPW.CFrame
task.wait((0.1*2/2))
Nxdr:SetAttribute((_s9G6N[210]),((0+0x351)-0x351))
task.wait((0x34a-0x349))
local _VLxg=workspace:FindFirstChild((_s9G6N[211]))and workspace.Game:FindFirstChild((_s9G6N[212]))
local eB5i=_VLxg and _VLxg:FindFirstChild((_s9G6N[213]))
for sMA,_wcAIJ in pairs(eB5i and eB5i:GetChildren()or{})do
local Sqapk=_wcAIJ:FindFirstChildWhichIsA((_s9G6N[214]))
if Sqapk and(Sqapk.Position-Hsh.Position).Magnitude<(0x22b-0x217)then
Hsh.CFrame=Sqapk.CFrame
task.wait((0.1*2/2))
end
end
end
end
end
end
task.wait((0x1a9-0x1a8))
end
end)
end
end
})
_qXB2:Section({Title=(_s9G6N[215]),Icon=(_s9G6N[216])})
local _NYJTX=(((1+1)==0x1))
if(((eUJ(3661,1969,4)%22)==0x14))then end
_qXB2:Toggle({
Title=(_s9G6N[217]),
Value=((not(0x0==0x0))),
Callback=function(_JUecP)
_NYJTX=_JUecP
if _JUecP then
task.spawn(function()
while _NYJTX do
for r6U,nZW in next,_FM66V.inventory.items do
_uW9pS.FireServer((_s9G6N[218]),nZW.guid)
_uW9pS.FireServer((_s9G6N[219]),nZW.guid)
end
task.wait((0x1b5-0x1b0))
end
end)
end
end
})
if(((eUJ(2109,2465,3)%28)==0xa))then end
local _JIgjL=((not(0x0==0x0)))
_qXB2:Toggle({
Title=(_s9G6N[220]),
Value=((not(0x0==0x0))),
Callback=function(_icxu)
_JIgjL=_icxu
if _icxu then
task.spawn(function()
while _JIgjL do
for _FO0O,bpBAx in next,_FM66V.inventory.items do
if bpBAx.name:find((_s9G6N[221]))then
_uW9pS.FireServer((_s9G6N[222]),bpBAx.guid)
_uW9pS.FireServer((_s9G6N[223]),bpBAx.guid)
_uW9pS.FireServer((_s9G6N[224]),bpBAx.guid)
end
end
task.wait((0.5+0x0))
end
end)
end
end
})
if(((eUJ(2047,790,6)%88)==0x53))then end
_qXB2:Section({Title=(_s9G6N[225]),Icon=(_s9G6N[226])})
if qV68X(2)~=1950703271 then error(0x8a88) end
local DE1={}
local IxquO=Mke.load((_s9G6N[227]))
for _wnhoB,_MBl in pairs(IxquO.cases)do if _MBl.cashPrice then table.insert(DE1,_wnhoB)end end
if qV68X(3)~=740503329 then error(0xb6ce) end
table.sort(DE1)
if((eUJ(1816,317,3)%69)>=0x45)then end
local K7q=DE1[(0x174-0x173)]
if qV68X(0)~=2643267364 then error(0x614a) end
_qXB2:Dropdown({
Title=(_s9G6N[228]),
Values=DE1,
Callback=function(PHh2x)K7q=PHh2x end
})
if((eUJ(2423,2530,3)%79)>=0x4f)then end
local _U7un=(((0x1-0x1)==0x2))
if qV68X(1)~=2016466166 then error(0xc7ab) end
_qXB2:Toggle({
Title=(_s9G6N[229]),
Value=(((1+1)==0x1)),
Callback=function(hkq)
_U7un=hkq
if hkq then
task.spawn(function()
while _U7un do
_uW9pS.InvokeServer((_s9G6N[230]),K7q,(0x31-0x30))
task.wait((0.5*1.0))
end
end)
end
end
})
if qV68X(2)~=1950703271 then error(0x12c1) end
local ehS=((2<1))
_qXB2:Toggle({
Title=(_s9G6N[231]),
Value=((2<1)),
Callback=function(_C64Li)
ehS=_C64Li
if _C64Li then
task.spawn(function()
local _wGV2=Mke.load((_s9G6N[232]))
while ehS do
local _bdJ=_wGV2 .data.ownedCases[K7q]or((0+0x25e)-0x25e)
if _bdJ>(0x2be-0x2be)then
_uW9pS.InvokeServer((_s9G6N[233]),K7q)
task.wait((0.5*1.0))
else
task.wait(((1+0x131)-0x131))
end
end
end)
end
end
})
Hml:Section({Title=(_s9G6N[234]),Icon=(_s9G6N[235])})
Hml:Button({
Title=(_s9G6N[236]),
Callback=function()
local NGW=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[237]))
if NGW then
local _XKm=NGW.CFrame
for _JYkS,URnx in pairs(workspace.ServerFurniture:GetDescendants())do
if URnx:IsA((_s9G6N[238]))and URnx:GetAttribute((_s9G6N[239]))==(_s9G6N[240])then
NGW.CFrame=URnx.PrimaryPart.CFrame
task.wait((0.5*2/2))
if URnx.Handle and URnx.Handle:FindFirstChild((_s9G6N[241]))then fireproximityprompt(URnx.Handle.ProximityPrompt)end
break
end
end
task.wait((0.2+0x0))
NGW.CFrame=_XKm
end
end
})
if((eUJ(2940,2458,5)%22)>=0x16)then end
local _twd6=((0x0==0x1))
Hml:Toggle({
Title=(_s9G6N[242]),
Value=((not(0x0==0x0))),
Callback=function(nvjO)
_twd6=nvjO
if nvjO then
task.spawn(function()
local _pUa=Mke.load((_s9G6N[243]))
while _twd6 do
if _pUa.Get(I4A,(_s9G6N[244]))then _pUa.Set(I4A,(_s9G6N[245]),(((0x1-0x1)==0x2)))end
task.wait((0.1*1.0))
end
end)
end
end
})
if(((eUJ(2910,2907,5)%17)==0x0))then end
local ozfNe=(((0x1-0x1)==0x2))
if((eUJ(1848,2883,5)%89)>=0x59)then end
Hml:Toggle({
Title=(_s9G6N[246]),
Value=((2<1)),
Callback=function(ru5)
ozfNe=ru5
if ru5 then
task.spawn(function()
local VRG=Mke.load((_s9G6N[247]))
while ozfNe do
if I4A.Character then
VRG.Set(I4A,(_s9G6N[248]),(((0x1-0x1)==0x2)))
VRG.Replicate((_s9G6N[249]))
end
task.wait((0.1*2/2))
end
end)
end
end
})
Hml:Section({Title=(_s9G6N[250]),Icon=(_s9G6N[251])})
Hml:Button({
Title=(_s9G6N[252]),
Callback=function()
I4A:SetAttribute((_s9G6N[253]),((0x0==0x0)))
local _og7on=require(UB3uO.devv.shared.Indicies.mobileDealer)
for mikL,aaTi in pairs(_og7on)do
for _ebmf,L7kfM in ipairs(aaTi)do L7kfM.stock=(0xf449b-0x25c)end
end
U13U:Notify({Title=(_s9G6N[254]),Content=(_s9G6N[255]),Duration=(0x4c-0x4a)})
end
})
if qV68X(3)~=740503329 then error(0xdcc4) end
Hml:Button({
Title=(_s9G6N[256]),
Callback=function()
if not getgc or not hookfunction or not debug or not debug.getinfo then
U13U:Notify({Title=(_s9G6N[257]),Content=(_s9G6N[258]),Duration=(0xe//0x7)})
return
end
local _HGUA=(0x1a3-0x1a3)
for _Y7iWX,yUYL in pairs(getgc((((2-1)==0x1))))do
if type(yUYL)==(_s9G6N[259])then
local _DlBV,q2RaS=pcall(debug.getinfo,yUYL)
if _DlBV and q2RaS and q2RaS.name==(_s9G6N[260])then
pcall(hookfunction,yUYL,function()return((0x0==0x1))end)
_HGUA=oAGpr({13,1,3,1,17},{(0x18-0x17)},_HGUA)
end
end
end
U13U:Notify({Title=(_s9G6N[261]),Content=oAGpr({3,1,13,1,3,2,19,19},{(_s9G6N[262]),(_s9G6N[263])},_HGUA),Duration=(0x3a-0x38)})
end
})
_MTru:Section({Title=(_s9G6N[264]),Icon=(_s9G6N[265])})
local _tfMhf={target=nil,msg=(_s9G6N[266]),spam=((0x0==0x1)),call=(((1+1)==0x1))}
if qV68X(0)~=2643267364 then error(0x58c2) end
local function WvxAl()
if qV68X(1)~=2016466166 then error(0x6335) end
local xsu1D={}
for _AMS,LNZ in pairs(LYg:GetPlayers())do if LNZ~=I4A then table.insert(xsu1D,LNZ.Name)end end
return xsu1D
end
if qV68X(2)~=1950703271 then error(0x71e6) end
local _tgwni=_MTru:Dropdown({
Title=(_s9G6N[267]),
Values=WvxAl(),
Callback=function(_Mvp7)_tfMhf.target=LYg:FindFirstChild(_Mvp7)end
})
if(((eUJ(723,3136,3)%61)==0x3a))then end
_MTru:Button({Title=(_s9G6N[268]),Callback=function()_tgwni:Refresh(WvxAl())end})
if((eUJ(1234,2900,1)%57)>=0x39)then end
_MTru:Toggle({
Title=(_s9G6N[269]),
Value=((2<1)),
Callback=function(_T2K)
_tfMhf.call=_T2K
if _T2K and _tfMhf.target then
task.spawn(function()
while _tfMhf.call and _tfMhf.target do
pcall(function()
local bDb,nN7=_uW9pS.InvokeServer((_s9G6N[270]),_tfMhf.target.UserId)
if bDb then
task.wait((0x2*0x2+0x1))
_uW9pS.FireServer((_s9G6N[271]),nN7,(_s9G6N[272]))
end
end)
task.wait(((1+0xe5)-0xe5))
end
end)
end
end
})
_MTru:Input({
Title=(_s9G6N[273]),
Value=(_s9G6N[274]),
Callback=function(TUR)_tfMhf.msg=TUR end
})
if(((eUJ(1291,1026,5)%57)==0x1d))then end
_MTru:Toggle({
Title=(_s9G6N[275]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_Q0AA)
_tfMhf.spam=_Q0AA
if _Q0AA and _tfMhf.target then
task.spawn(function()
while _tfMhf.spam and _tfMhf.target do
_uW9pS.FireServer((_s9G6N[276]),_tfMhf.target.UserId,_tfMhf.msg)
task.wait((0x11-0x10))
end
end)
end
end
})
if qV68X(3)~=740503329 then error(0x3b57) end
_vZJj7:Section({Title=(_s9G6N[277]),Icon=(_s9G6N[278])})
local function yUQ8O(J0WFn)
local _zDs=I4A.Character and I4A.Character:FindFirstChild((_s9G6N[279]))
if qV68X(0)~=2643267364 then error(0x46bc) end
if not _zDs then return end
if qV68X(1)~=2016466166 then error(0x5b83) end
local _qPW=_zDs.CFrame
local lFEIo=workspace:FindFirstChild((_s9G6N[280]))and workspace.Game:FindFirstChild((_s9G6N[281]))
if qV68X(2)~=1950703271 then error(0xdc76) end
local IB7uZ=lFEIo and lFEIo:FindFirstChild((_s9G6N[282]))
if qV68X(3)~=740503329 then error(0x190d) end
if not IB7uZ then return end
for _LnxfT,yxB in pairs(IB7uZ:GetChildren())do
for _YbksB,_Dtqvg in pairs(yxB:GetChildren())do
if _Dtqvg:IsA((_s9G6N[283]))then
for lNTXC,_Jmtx in pairs(_Dtqvg:GetChildren())do
if _Jmtx:IsA((_s9G6N[284]))then
for _Ewt,_VQm3 in ipairs(J0WFn)do
if _Jmtx.ObjectText==_VQm3 then
_zDs.CFrame=_Dtqvg.CFrame
if qV68X(0)~=2643267364 then error(0x1b1b) end
_Jmtx.RequiresLineOfSight=(((1+1)==0x1))
_Jmtx.HoldDuration=(0x335-0x335)
fireproximityprompt(_Jmtx)
task.wait((0.1*2/2))
end
end
end
end
end
end
end
if qV68X(1)~=2016466166 then error(0xe8f5) end
_zDs.CFrame=_qPW
end
if qV68X(2)~=1950703271 then error(0x1719) end
local _U8Ur=(((0x1-0x1)==0x2))
if((eUJ(1879,2545,6)%32)>=0x20)then end
_vZJj7:Toggle({
Title=(_s9G6N[285]),
Value=(((1+1)==0x1)),
Description=(_s9G6N[286]),
Callback=function(_LAiXL)
_U8Ur=_LAiXL
if _LAiXL then
task.spawn(function()
while _U8Ur do
yUQ8O({(_s9G6N[287]),(_s9G6N[288]),(_s9G6N[289]),(_s9G6N[290]),(_s9G6N[291])})
task.wait((0x1c7-0x1c5))
end
end)
end
end
})
if qV68X(3)~=740503329 then error(0xf88b) end
K4N1:Section({Title=(_s9G6N[292]),Icon=(_s9G6N[293])})
local _p0N5o={
[(_s9G6N[294])]=CFrame.new((0x2ecb//0xb),(0x2*0x2+0x4),-(0x4c0-0x368)),
[(_s9G6N[295])]=CFrame.new((0x12a*0x2+0x3ea),(0x48-0x40),-((691+0x20a)-0x20a)),
[(_s9G6N[296])]=CFrame.new(((647+0x272)-0x272),(0x3*0x2+0x3),-((862+0x18f)-0x18f)),
[(_s9G6N[297])]=CFrame.new(((726+0x1cb)-0x1cb),-(0x252//0x16),-(0x1a1-0x131)),
[(_s9G6N[298])]=CFrame.new((0x15c4-0x12a8),((25+0x10e)-0x10e),-(0x73c-0x1e4))
}
for _o0mb6,axzdo in pairs(_p0N5o)do
K4N1:Button({
Title=oAGpr({3,1,13,1,19},{(_s9G6N[299])},_o0mb6),
Callback=function()
if I4A.Character and I4A.Character:FindFirstChild((_s9G6N[300]))then
I4A.Character.HumanoidRootPart.CFrame=axzdo
end
end
})
end
