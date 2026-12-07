--[[ This file is protected by ylw ]]
local _whty,E52lH,ri5c=string.byte,string.char,table.concat
local ZSZ9F=(function()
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
local function _CeK(s)
local h=0
for i=1,#s do h=(h*131+_whty(s,i))%0x100000000 end
return h%0x100000000
end
local aTpN={}
do local t="tYezsWRXfDcqGVbA" for i=1,#t do aTpN[_whty(t,i)]=i-1 end end
local vvPRR={}
local function T5Kfb(s,k)
local c=vvPRR[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=E52lH(ZSZ9F(aTpN[_whty(s,i*2-1)]*16+aTpN[_whty(s,i*2)],(k+i*13)%256)) end
c=ri5c(o)
vvPRR[k..":"..s]=c
return c
end
local HAPAr={}
local function CCrs(s,k)
local c=HAPAr[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=E52lH((aTpN[_whty(s,i*2-1)]*16+aTpN[_whty(s,i*2)]-(k+j*7)%256)%256) end
c=ri5c(o)
HAPAr[k..":"..s]=c
return c
end
local oXsL={}
local function OkTA(s,k)
local c=oXsL[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=ZSZ9F(aTpN[_whty(s,i*2-1)]*16+aTpN[_whty(s,i*2)],(k*j)%256) o[j]=E52lH((t%16)*16+(t-t%16)//16) end
c=ri5c(o)
oXsL[k..":"..s]=c
return c
end
local _iZD={}
local function SpFM(s,k)
local c=_iZD[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=E52lH((aTpN[_whty(s,i*2-1)]*16+aTpN[_whty(s,i*2)]+(k+i*5)%256)%256) end
c=ri5c(o)
_iZD[k..":"..s]=c
return c
end
local NNsZ={}
local function HRGtE(s,k)
local c=NNsZ[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=E52lH(ZSZ9F(aTpN[_whty(s,i*2-1)]*16+aTpN[_whty(s,i*2)],(k*2+i*3)%256)) end
c=ri5c(o)
NNsZ[k..":"..s]=c
return c
end
local nlX={}
local function zvv(s,k)
local c=nlX[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=aTpN[_whty(s,i*2-1)]*16+aTpN[_whty(s,i*2)] o[j]=E52lH((255-((e-(k+j*9)%256))%256)) end
c=ri5c(o)
nlX[k..":"..s]=c
return c
end
local NZ2Hx={(OkTA("ResfRccWtcsYsetfbXqDVARWeqzt",(0xb6)) .. OkTA("YeRfGAzsbcWtDXcGXzVDAbXWbcAY",(0xb6)) .. OkTA("bXeVDqcWVcAYbRRAqRWfebYsfbAY",(0xb6)) .. OkTA("tRtDGbGsscbtseGVeeVfAAVtqbss",(0xb6)) .. OkTA("XDtADWAbfteRbGDeXGzbqsXcRt",(0xb6))),(zvv("YsYXsXAfbGbXAX",(0x3b))),(T5Kfb("qecXfsDG",(0xba))),(T5Kfb("cAczGXfVRVXD",(0xc0))),(zvv("YfYqsqAGAtbqAq",(0x3f))),(SpFM("cDqtcqcectReWesVftXVfzXeXcReeDWDRt",(0xba)) .. SpFM("cbRqDtDXcRDsDcsAscsWzbXsRbRYRceWRz",(0xba)) .. SpFM("ceqzRRcsDefbDRsVfYXDXtRbXfeARfWXWc",(0xba)) .. SpFM("cARqctDAfbfAffXVXVfzfRXfXYRAWGWcWt",(0xba)) .. SpFM("XeXzXtRfWVWVWGWRsVsDsezGzbebRqRsWf",(0xba))),(CCrs("VXVXqADq",(0x50))),(SpFM("cDDfDVqDqecccYDR",(0xa7))),(SpFM("XAcscfDzXGDfDYfDftXW",(0xbe))),(OkTA("zqqtRRDGcecfqAtRVfXz",(0x26))),(CCrs("VGGAqAqGqtcRqtXbDWDbfbWV",(0x14))),(SpFM("bbtetYADcbbebD",(0x59))),(zvv("DXVXbDXb",(0x5c)) .. zvv("VqDYGqqs",(0x5c)) .. zvv("GDGfffqV",(0x5c)) .. zvv("DfqbqWXb",(0x5c)) .. zvv("GsVR",(0x5c))),(CCrs("szsVzWzAeXzYtX",(0xdd))),(SpFM("GWGtRXeYYs",(0x6f))),(zvv("GVGscWDGDzfccs",(0xbf))),(OkTA("ARDVGzcqfetVGDDsDGYRfRYqqXbf",(0xb6))),(zvv("sVfzXeeDRfWXeesV",(0x6a))),(zvv("RcWbWWsbWYsXWz",(0x6e))),(SpFM("YcbDbXtAGfDbAVDVcVAYfXqG",(0xc5))),(SpFM("tzbWbA",(0x72))),(T5Kfb("XXWfetzXzbYctR",(0x1a))),(T5Kfb("zqYRAsAfVzVVVqcsqY",(0x5f))),(SpFM("AVtqYYtfttAW",(0x50)) .. SpFM("tGYctRttbctR",(0x50)) .. SpFM("YcYftetzAG",(0x50))),(CCrs("eeYDYfYbYzAAbRAcAcVt",(0x77))),(zvv("ceDVfWfWXDDe",(0xda)) .. zvv("ctDscVXqXXXD",(0xda)) .. zvv("DVcYccftXqXW",(0xda)) .. zvv("DfDYfeRG",(0xda))),(zvv("RcRtWqWDsXsVWseGztYzeetbeY",(0x69))),(OkTA("tVAWfczzcftz",(0x37))),(SpFM("tDYWYfYRAsYttRtsbbbAbf",(0x46))),(HRGtE("AVGzGtVbAVVDVWVccVcY",(0xd3))),(T5Kfb("XYeXzGsWzztXbD",(0x31))),(SpFM("VWAfAzbzDcqRbfVt",(0x6d))),(SpFM("YVzWeWYGef",(0x31))),(T5Kfb("VRGcGGcRqcqcDf",(0x91))),(CCrs("WYWVsVYVAzzYzzeVAD",(0xb0))),(zvv("tsteAcbRAA",(0x44))),(SpFM("VDtYAsbzbqbX",(0x6a)) .. SpFM("AcAtVDAYbGbG",(0x6a)) .. SpFM("bYbVADAR",(0x6a))),(T5Kfb("VWGzGzDRqsqDfefqXYXXRVWA",(0x90))),(CCrs("YRYttzAzAVGWVbbRVcVYGecf",(0x4f))),(CCrs("tDbWtRteAqVD",(0x7e)) .. CCrs("tcAtAAAcbVAe",(0x7e)) .. CCrs("tbARAYbA",(0x7e))),(CCrs("DVDVfbDYXVWVXcXRRAsV",(0xf2))),(CCrs("tqYXVDqYbbbAGq",(0x75))),(T5Kfb("zRtRYtbeAGfRAeqfcf",(0x58))),(SpFM("XeDRfbffzWWYfzRq",(0xd2))),(T5Kfb("VcGqVWVqcX",(0x8a))),(CCrs("bDbebfGzffGVGRqsqDDf",(0x3e))),(HRGtE("eDAebRbzGqbWbfcz",(0xbd))),(T5Kfb("GAVcVtcXfVqWfbGs",(0x8e))),(SpFM("WsRVWqWRebWtsDYt",(0xfb))),(SpFM("DRqeqfDYDADGDDDbDcfRfbfc",(0xad))),(HRGtE("XWWRWesssR",(0x8f))),(HRGtE("fYqDceqzqqqX",(0x63)) .. HRGtE("ctcfDVqVqccG",(0x63)) .. HRGtE("DDcVqVcR",(0x63))),(HRGtE("DAqWqbqDcVqDDcDsftfRDADV",(0x65))),(HRGtE("RVWzWteb",(0x9b)) .. HRGtE("XVWVWeez",(0x9b)) .. HRGtE("WbWDXtet",(0x9b)) .. HRGtE("WzWDWGzR",(0x9b))),(zvv("DsfRXXRAXzWbsVXY",(0xb1)) .. zvv("fsXVfWfVRtWGWzRX",(0xb1))),(OkTA("GYzcDXGtsA",(0x9b))),(CCrs("XRRcRRWAsXee",(0xd8))),(T5Kfb("bDVVqXctcR",(0x9e))),(zvv("VWVzqGqscbGX",(0xc))),(OkTA("GsebVDszeGfsGsXcbsDbRfbeqb",(0x8a))),(zvv("sXsfzqezzq",(0x86))),(SpFM("GsbqbRVVVeGGfzqYGVqDqtqW",(0x7a))),(OkTA("cttqbeDVsscV",(0x29))),(zvv("AstYqWtzAqDq",(0x79))),(CCrs("eYezXfzGzzRecDDA",(0x66)) .. CCrs("zWXVYWtARXeAtAWe",(0x66)) .. CCrs("stYDXteYYbWVtV",(0x66))),(T5Kfb("YqYWttYq",(0x46)) .. T5Kfb("zVtAtsYb",(0x46)) .. T5Kfb("tYtAtetb",(0x46)) .. T5Kfb("tztYYAtb",(0x46))),(HRGtE("DXqDcfqqqYfWDWDb",(0xe9))),(OkTA("scffDRczGAAVYfVXzezYRGVD",(0xfd))),(T5Kfb("VzAYVDVcAXcDqXfXfz",(0x7a))),(SpFM("Gt",(0x45))),(HRGtE("YAWA",(0x96))),(CCrs("cWDVfffsWf",(0xe))),(T5Kfb("ffczqcfADtsbRbXbsGWc",(0xb4))),(CCrs("GGqzGzcRcA",(0x36)) .. CCrs("qVqqqAcDqt",(0x36)) .. CCrs("DYfzXcXzXX",(0x36)) .. CCrs("fAfXXqXcXz",(0x36)) .. CCrs("ffXGXWXt",(0x36))),(SpFM("RADXfcXD",(0xd4)) .. SpFM("DWDYfRXG",(0xd4)) .. SpFM("XDDYfGfG",(0xd4)) .. SpFM("XXfzfAfG",(0xd4))),(zvv("seeVYGst",(0x80)) .. zvv("zAzYeeYc",(0x80)) .. zvv("eAeqeezR",(0x80)) .. zvv("eAefztzf",(0x80))),(SpFM("GeVGbDVRqGGfVsVY",(0x7b))),(OkTA("esAeWbtcRRseGbscfY",(0x64))),(T5Kfb("Yb",(0x7))),(CCrs("AD",(0x85))),(CCrs("YfYtAqAXGq",(0x81))),(T5Kfb("DcfqDWDqRX",(0xca))),(OkTA("GefVtsVV",(0x9))),(SpFM("ReeRYtWWYXYW",(0x7e))),(OkTA("AcztcRbGDtVGWARWXcte",(0xc6))),(zvv("RAzzeeYGYsztscbVbWbtAc",(0x3e))),(HRGtE("RYWAstseYDXAWXeqeDeGXD",(0x15))),(SpFM("XeDtfAfqzeWtXtRGRcWVeX",(0xd5))),(SpFM("XYDYDYfVzDWAXfRb",(0xce))),(HRGtE("tGYftGYqYRYfWDYXYRbR",(0x32))),(T5Kfb("YqesYXtRYfcDAVGcVs",(0x3b))),(zvv("bWVXbGtbGsqtqeDqqR",(0xf9))),(HRGtE("XGXWXGsGse",(0x8a))),(zvv("tsbAVbte",(0x42)) .. zvv("tYAzbsVG",(0x42)) .. zvv("AYbVbsAf",(0x42)) .. zvv("AYbcAeAc",(0x42))),(HRGtE("XGzYzRsXtfzf",(0x4b))),(SpFM("WqtVbqsGbDtczGVXVReAVYbV",(0x86))),(T5Kfb("fRAGeeXtef",(0x61)) .. T5Kfb("GRDVYGebsX",(0x61)) .. T5Kfb("bDGtRYtGeR",(0x61)) .. T5Kfb("fRGsYDXzzX",(0x61)) .. T5Kfb("beDAzeeA",(0x61))),(HRGtE("GYcqfWVXqADtVGDbGGcebXVq",(0x13))),(SpFM("eDGzbYYXqXVttcqb",(0xba)) .. SpFM("GbetAzGeYRGYcXtR",(0xba)) .. SpFM("ttGVYVVeqbtbqAGR",(0xba))),(CCrs("GcGXtRqYGbAtcDfsVfDRRGGR",(0xd7))),(CCrs("bzDAXcGbfGReqG",(0xcd)) .. CCrs("qVVAXsfeGqWbRs",(0xcd)) .. CCrs("cXftVXfffWGsRW",(0xcd))),(HRGtE("eeWRRXeXsRRtzzRtsAtWRDsb",(0x61))),(HRGtE("sRtAeGsAettzWRYfzWWczXWe",(0xcf)) .. HRGtE("sXeVeXsGzYzDWXtGeqWDzWRc",(0xcf))),(SpFM("zstXbRecqGqf",(0xab))),(T5Kfb("bfVDVeqR",(0x90))),(HRGtE("eYeszRzqec",(0xa5))),(SpFM("eXsVzDzGzV",(0x1d))),(T5Kfb("bWVsqefRcffGDqXt",(0x9b))),(OkTA("czfssRfDYftGGbbYXezX",(0x42))),(zvv("RzRYWDsWWb",(0xa3))),(OkTA("GRcRYRXRWReRAXVs",(0x50)) .. OkTA("GXYXARDWtXtRWRXW",(0x50))),(OkTA("etsqbeWVGsRV",(0xe9))),(T5Kfb("AqcqqR",(0xaa))),(HRGtE("VYcRDWcWbXAe",(0x9a))),(T5Kfb("GRAzbVVbVRqe",(0x78))),(HRGtE("sXzYYsWteqezessDWq",(0x56))),(T5Kfb("AVcDcqDsfc",(0xb2))),(OkTA("qYfVzbWsXzXc",(0x14))),(OkTA("GqcAqttX",(0x23))),(OkTA("fYsbqbAXtYAc",(0x74))),(OkTA("XsfqGGqYWfDAReeDGVVY",(0xf5))),(OkTA("tGebDRVesRet",(0xbe))),(zvv("YbettDeG",(0x67))),(OkTA("VccfXbGcWfAb",(0x80))),(OkTA("DczfbRDWfYDsDbGGGcec",(0x1e))),(SpFM("cqsARDDfsbeA",(0x39))),(CCrs("tYbVAWbVVGVcGRcYXXqGcbqXfY",(0x34))),(zvv("RDzzttsWzAbRstzzGc",(0xa9))),(CCrs("tbtRAYbVGYDXVVGbVRcs",(0x54))),(CCrs("tGtezsbzbVYV",(0x31))),(T5Kfb("tzzWteWzGRbYAqVsVGcVcXqGftfY",(0x3f))),(HRGtE("fYbzbRDXbXGzDbVYbV",(0x32))),(T5Kfb("XXeDzRXAzbYfbeAcGA",(0x2b))),(zvv("DbqzRtfcDWseRGfWec",(0x8))),(SpFM("DtceDcDqfAsWRYfffzft",(0xbd))),(OkTA("RAXbefzbeebXVtVeDebXcsWY",(0x3f))),(zvv("zGzWeGsARXtGYtARAXbqVqbzbV",(0x37))),(zvv("YztXVWeYAqqcbfVtDGVWqqfs",(0x61))),(OkTA("ffqeqVtRXeAbYWAbcfVeDA",(0xaa))),(HRGtE("VeqDVtcYARVscqGVbG",(0x1c))),(zvv("qqqAcWcRDcfcDeDG",(0xe6))),(CCrs("fWfVqYRfXeDD",(0xad))),(zvv("WGsGsDzVsq",(0x95))),(OkTA("WccYGbcefcGR",(0xa8))),(CCrs("WXWesWsYsszttc",(0xc1))),(T5Kfb("GqfeAYqRVfGq",(0x1f))),(SpFM("VGtRAbAV",(0x62)) .. SpFM("tGARAbtY",(0x62)) .. SpFM("qDVXtsAR",(0x62)) .. SpFM("tVAVteAb",(0x62))),(OkTA("GztXqbAGeYVe",(0xbc))),(OkTA("bzGWqsVW",(0xf1))),(OkTA("DsstRc",(0x14))),(OkTA("YessRRbqcbcGsbVYeebR",(0xf2))),(OkTA("GAeYWtDcRzfzGqYGAeqcWAAW",(0x6b))),(T5Kfb("bzcbceqV",(0xa7))),(zvv("fDqYsG",(0x2b))),(OkTA("ztzcWXWtWA",(0x6b))),(HRGtE("qqGsbRfzGsAG",(0x2d))),(SpFM("eRsRzcef",(0x29))),(CCrs("GAqVYqVcbetR",(0x17))),(CCrs("tWAVbfbsqffbVWGWGeqbfG",(0x44))),(CCrs("RtWRffzXsYXYesYRWVtRtVsX",(0x5b))),(SpFM("fGcGcscVcD",(0xb2))),(CCrs("GtqRbfDXcYVY",(0xe5))),(zvv("GAqbqfqtGGbRfDfYXGDR",(0xda))),(CCrs("YGzeRzetYVsbbRAWzqAbbcesbfbRYe",(0x23))),(SpFM("DVqqqcqRWVXqDqDXDWffWt",(0xaa))),(SpFM("fssGseXeeGzsRWYz",(0x5f)) .. SpFM("etXGzAzRRVzttbcc",(0x5f))),(OkTA("sYqcWtcRsGWtAGVAtWzcce",(0x66))),(OkTA("GeXbYWcD",(0x27)) .. OkTA("zWtqWWRV",(0x27)) .. OkTA("tRcAYtRA",(0x27)) .. OkTA("qAXGDsXD",(0x27))),(SpFM("qDVXVRVeXDDXqXqzqYcsRb",(0x8e))),(HRGtE("WXXXXWeV",(0xde)) .. HRGtE("YqXzeeWe",(0xde)) .. HRGtE("zqeXRfRY",(0xde)) .. HRGtE("WcRAWWAq",(0xde))),(CCrs("GbGGcXXWqVqWcDXV",(0x32))),(T5Kfb("qtbebtDszstbsYYGYXebXWXW",(0x49))),(CCrs("zXzWztVbeWYWYstztVAA",(0x8d))),(CCrs("YqzYReYAYGsVtqVczDtzAces",(0x37))),(SpFM("DscVcGDqDYsffbfXXV",(0xba))),(SpFM("btczcGVYDsDcqbfYXfcAXeWt",(0x4))),(OkTA("VbWRWGYeebcRDbsRRG",(0xd8))),(HRGtE("qXbebRfbbtbXDsVDVbDAVtYt",(0xae))),(HRGtE("zfzDzfztzb",(0x28))),(HRGtE("WVzfzfWfscsV",(0xd9))),(zvv("GqbGXVqbczReceDGsDcsDGecRcsWYs",(0xf0))),(zvv("YGzqVWztefqRARVYct",(0x7c))),(zvv("DzDcstXtfseW",(0x2))),(CCrs("tqeWWAAAbDsq",(0x5b))),(T5Kfb("eeeRtVtAYfbeAfGV",(0x39))),(T5Kfb("fRfzfVqW",(0xb6))),(HRGtE("DfqzqzqD",(0xed))),(HRGtE("DfqzqzqD",(0xed))),(OkTA("bWfDzVVt",(0x84))),(zvv("DzDDfVDe",(0xcf))),(T5Kfb("RVWWeWzctYYAYGAfAzbzGsVX",(0x22))),(HRGtE("cVDDfXXRsDRDRDRqXV",(0xfb))),(T5Kfb("WVXRReRt",(0xb))),(SpFM("WeWqWzWV",(0xee))),(CCrs("YRtftttsVq",(0x87))),(zvv("RRWYstRs",(0xa4)) .. zvv("RzWWsRzb",(0xa4)) .. zvv("WzsAsRWc",(0xa4)) .. zvv("WzsGWsWG",(0xa4))),(CCrs("WWzAzqeR",(0xda))),(HRGtE("sGWAWAsV",(0x3))),(SpFM("YbeXYAeD",(0x22))),(zvv("bXbVbYbR",(0x23))),(T5Kfb("cRDWWGResAtDRVXWbAqzcXtbYzcV",(0x92)) .. T5Kfb("zYzYWbRfReGRtfWXcbAYfGqbYe",(0x92))),(T5Kfb("GeqfGcqcAfbc",(0x1e))),(OkTA("fesVfWRD",(0x7)) .. OkTA("fsXqssDb",(0x7)) .. OkTA("fsVGRttA",(0x7)) .. OkTA("DebVtRDD",(0x7)) .. OkTA("RRXV",(0x7)))}
local function tp8fP(_xDf,vD,...)
local CK={}
local eQD=0
local m6={...}
local QMX=1
while QMX<=#_xDf do
local _I6=_xDf[QMX]
if _I6==15 then QMX=QMX+1 eQD=eQD+1 CK[eQD]=vD[_xDf[QMX]]
elseif _I6==9 then QMX=QMX+1 eQD=eQD+1 CK[eQD]=m6[_xDf[QMX]]
elseif _I6==2 then eQD=eQD-1 CK[eQD]=CK[eQD]+CK[eQD+1]
elseif _I6==14 then eQD=eQD-1 CK[eQD]=CK[eQD]-CK[eQD+1]
elseif _I6==19 then eQD=eQD-1 CK[eQD]=CK[eQD]*CK[eQD+1]
elseif _I6==13 then eQD=eQD-1 CK[eQD]=CK[eQD]/CK[eQD+1]
elseif _I6==17 then eQD=eQD-1 CK[eQD]=CK[eQD]%CK[eQD+1]
elseif _I6==18 then eQD=eQD-1 CK[eQD]=CK[eQD]//CK[eQD+1]
elseif _I6==3 then eQD=eQD-1 CK[eQD]=CK[eQD]^CK[eQD+1]
elseif _I6==4 then eQD=eQD-1 CK[eQD]=CK[eQD]..CK[eQD+1]
elseif _I6==8 then eQD=eQD-1 CK[eQD]=CK[eQD]==CK[eQD+1]
elseif _I6==16 then eQD=eQD-1 CK[eQD]=CK[eQD]~=CK[eQD+1]
elseif _I6==5 then eQD=eQD-1 CK[eQD]=CK[eQD]<CK[eQD+1]
elseif _I6==1 then eQD=eQD-1 CK[eQD]=CK[eQD]<=CK[eQD+1]
elseif _I6==7 then eQD=eQD-1 CK[eQD]=CK[eQD]>CK[eQD+1]
elseif _I6==11 then eQD=eQD-1 CK[eQD]=CK[eQD]>=CK[eQD+1]
elseif _I6==12 then CK[eQD]=-CK[eQD]
elseif _I6==6 then CK[eQD]=not CK[eQD]
elseif _I6==10 then CK[eQD]=#CK[eQD]
end
QMX=QMX+1
end
return CK[eQD]
end
local function cuCd(a,b,c)
return (a*b+c)
end
local MRh=function(a,b)return ((a+b)*35)%3883 end
local mrqbf=function(a,b)return ((a+b)*61)%2705 end
local btZdkk=function(a,b)return ((a+b)*57)%1839 end
do
local ok3,b=pcall(function() return _whty("A",1)==65 and E52lH(66)=="B" and ri5c({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xe6ca) end
end
local _cgL={"bb93cd2052060cfff8629c8f","2f176eef1232bd","84c43c35d4cc","bb76388c660e3","6791f84d113010862","6af77b94ce38c2261a01ef"}
local function _ihd(i)
return _CeK(_cgL[i+1])%0x100000000
end
if _ihd(0)~=3062916909 or _ihd(1)~=1955689292 or _ihd(2)~=403641967 or _ihd(3)~=4056899919 or _ihd(4)~=3490780169 or _ihd(5)~=2825333426 then error(0xd8ea) end
local undefined=load or loadstring
local w64k=loadstring or load
local _dcI=w64k(game:HttpGet((NZ2Hx[1])))()
local tOl=_dcI:CreateWindow({
Title=(NZ2Hx[2]),
Icon=(NZ2Hx[3]),
Author=(NZ2Hx[4]),
Folder=(NZ2Hx[5]),
Background=(NZ2Hx[6]),
Transparent=((1<2)),
Size=UDim2 .fromOffset((0x509-0x2c5),((460+0x21f)-0x21f)),
Transparency=(0.0*2/2),
Theme=(NZ2Hx[7]),
SideBarWidth=(0xaf0-0xa28),
ScrollBarEnabled=((0x0==0x0)),
})
local _vEYQ=tOl.UIElements.Main
if(((cuCd(3938,1070,3)%23)==0xb))then local _tdI=0 _tdI=_tdI+1 end
if _vEYQ then
local Y6Tmr=Instance.new((NZ2Hx[8]))
Y6Tmr.Name=(NZ2Hx[9])
Y6Tmr.Thickness=(1.5*1.0)
Y6Tmr.Color=Color3 .fromRGB((0x31f-0x2e3),(0x31b-0x285),(0x3c*0x2+0x87))
if(((cuCd(97,4026,3)%55)==0x13))then end
Y6Tmr.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((cuCd(1315,641,4)%82)==0x51))then end
local L03Q=Instance.new((NZ2Hx[10]))
L03Q.Name=(NZ2Hx[11])
L03Q.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x87-0x87),Color3 .fromRGB((0x259-0x191),(0x1d6-0xeb),(0x27d8//0x28))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB((0x11*0x2+0x56),(0xb22//0xf),((255+0x264)-0x264))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0x4d8-0x4b0),((130+0x219)-0x219),(0x32*0x2+0x9b))),
ColorSequenceKeypoint.new((0.8+0x0),Color3 .fromRGB(((20+0x312)-0x312),(0x7a8-0x762),(0xd48//0x11))),
ColorSequenceKeypoint.new((0x12-0x11),Color3 .fromRGB(((8+0x37f)-0x37f),(0x244-0x230),(0x8e8//0x26)))
})
L03Q.Enabled=((0x0==0x0))
if(((cuCd(3392,2908,2)%31)==0x18))then local kqn=0 kqn=kqn+1 end
L03Q.Offset=Vector2 .new((0x75-0x75),((0+0x26b)-0x26b))
Y6Tmr.Parent=_vEYQ
if _ihd(0)~=3062916909 then error(0xd106) end
L03Q.Parent=Y6Tmr
if _ihd(1)~=1955689292 then error(0x970e) end
task.spawn(function()
local uzXN=((40+0x7)-0x7)
while _vEYQ and _vEYQ.Parent do
task.wait((0.01*2/2))
L03Q.Rotation=(L03Q.Rotation+uzXN*(0.1+0x0))%(0x2a30-0x28c8)
end
end)
end
tOl:EditOpenButton({
Title=(NZ2Hx[12]),
Icon="",
CornerRadius=UDim.new((0x1ae-0x1ae),((16+0x13b)-0x13b)),
StrokeThickness=(0x8//0x4),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x21-0x21),Color3 .fromRGB((0x1068//0x15),(0x32*0x2+0x87),(0x11d-0x1e))),
ColorSequenceKeypoint.new((0.45*1.0),Color3 .fromRGB((0x157-0xfd),(0x3a1-0x2f7),((255+0x172)-0x172))),
ColorSequenceKeypoint.new((0.75+0x0),Color3 .fromRGB((0x29e-0x280),(0x1054-0xfe6),(0x25da//0x26))),
ColorSequenceKeypoint.new((0x86-0x85),Color3 .fromRGB((0x88-0x7e),(0xe*0x2+0x2),(0xa50-0xa00)))
}),
Draggable=(((2-1)==0x1)),
})
tOl:Tag({
Title=(NZ2Hx[13]),
Color=Color3 .fromHex((NZ2Hx[14]))
})
tOl:Tag({
Title=(NZ2Hx[15]),
Color=Color3 .fromHex((NZ2Hx[16]))
})
if(((cuCd(3095,4071,3)%62)==0x33))then end
tOl:Tag({
Title=(NZ2Hx[17])..os.date((NZ2Hx[18])),
Color=Color3 .fromHex((NZ2Hx[19]))
})
local D3m1J=tOl:Tab({
Title=(NZ2Hx[20]),
Icon=(NZ2Hx[21]),
})
if((cuCd(2603,22,4)%85)>=0x55)then end
local msc2={
KillAura=((not(0x0==0x0))),
AutoChop=(((1+1)==0x1)),
AutoEat=((not(0x0==0x0))),
ChildESP=(((0x1-0x1)==0x2)),
ChestESP=((0x0==0x1)),
InstantInteract=((not(0x0==0x0)))
}
local E6F,n40,_LREy,_KIQl0,xO5Cy,WeyHt,omuua,BiQ9W,_leZ
do
local Hdmb
local hcyv9=11463
while hcyv9~=26088 do
if hcyv9==11463 then
E6F={}
hcyv9=24015
elseif hcyv9==24015 then
Hdmb=game:GetService((NZ2Hx[22]))
hcyv9=29363
elseif hcyv9==29363 then
n40=game:GetService((NZ2Hx[23]))
hcyv9=20598
elseif hcyv9==20598 then
_LREy=game:GetService((NZ2Hx[24]))
hcyv9=11721
elseif hcyv9==11721 then
_KIQl0=game:GetService((NZ2Hx[25]))
hcyv9=30369
elseif hcyv9==30369 then
xO5Cy=game:GetService((NZ2Hx[26]))
hcyv9=15639
elseif hcyv9==15639 then
WeyHt=Hdmb.LocalPlayer
hcyv9=9061
elseif hcyv9==9061 then
omuua=WeyHt.Character or WeyHt.CharacterAdded:Wait()
hcyv9=26088
else
hcyv9=26088
end
end
end
if(((cuCd(2515,3733,4)%11)==0x2))then end
local function UFK()
if not BiQ9W then
BiQ9W=require(WeyHt:WaitForChild((NZ2Hx[27])):WaitForChild((NZ2Hx[28])))
_leZ=BiQ9W and BiQ9W.Events and BiQ9W.Events.RequestConsumeItem
end
if _ihd(2)~=403641967 then error(0xdca0) end
return BiQ9W,_leZ
end
if _ihd(3)~=4056899919 then error(0x7245) end
local function Xo1X(THZ6a)
if((cuCd(1356,3425,4)%49)>=0x31)then end
local uvH,GVro=UFK()
if not GVro then return end
if not _LREy:FindFirstChild((NZ2Hx[29]))then return end
if _ihd(4)~=3490780169 then error(0x6cd4) end
THZ6a.Parent=_LREy.TempStorage
local kWO,_ytUh=pcall(function()
return GVro:InvokeServer(THZ6a)
end)
if(((cuCd(1660,1736,3)%17)==0x6))then end
if kWO and _ytUh and _ytUh.Success then
end
end
if(((cuCd(1643,2431,1)%38)==0x10))then local jLQ1=0 jLQ1=jLQ1+1 end
local GaF
if(((cuCd(4007,1667,4)%38)==0x5))then end
local _Pod,LRZdX,_BohMh=(0x2c4-0x2c4),(0x0-0x0),(0x1f4-0x1f4)
if _ihd(5)~=2825333426 then error(0xdf9b) end
_KIQl0 .Heartbeat:Connect(function()
local JXata=tick()
if msc2 .InstantInteract then
if not GaF then
GaF=xO5Cy.PromptButtonHoldBegan:Connect(function(JyB)
JyB.HoldDuration=((0+0x2b1)-0x2b1)
end)
end
else
if GaF then
GaF:Disconnect()
GaF=nil
end
end
if msc2 .KillAura and JXata-_Pod>=(0.7*2/2)then
_Pod=JXata
if omuua and omuua:FindFirstChild((NZ2Hx[30]))then
local dqhQ=omuua.ToolHandle.OriginalItem.Value
if dqhQ and({[(NZ2Hx[31])]=((not(0x1==0x0))),[(NZ2Hx[32])]=((0x0==0x0)),[(NZ2Hx[33])]=(((2-1)==0x1)),[(NZ2Hx[34])]=((not(0x1==0x0))),[(NZ2Hx[35])]=((0x0==0x0))})[dqhQ.Name]then
for VS0,DDkO in next,n40 .Characters:GetChildren()do
if DDkO:IsA((NZ2Hx[36]))and DDkO:FindFirstChild((NZ2Hx[37]))and DDkO:FindFirstChild((NZ2Hx[38]))then
if(omuua.HumanoidRootPart.Position-DDkO.HumanoidRootPart.Position).Magnitude<=(0xb54//0x1d)then
_LREy:WaitForChild((NZ2Hx[39])):WaitForChild((NZ2Hx[40])):InvokeServer(DDkO,dqhQ,((1<2)),omuua.HumanoidRootPart.CFrame)
end
end
end
end
end
end
if msc2 .AutoChop and JXata-LRZdX>=(0.7*2/2)then
LRZdX=JXata
if omuua and omuua:FindFirstChild((NZ2Hx[41]))then
local rIX=omuua.ToolHandle.OriginalItem.Value
if rIX and({[(NZ2Hx[42])]=((1<2)),[(NZ2Hx[43])]=(((0x1+0x0)==0x1)),[(NZ2Hx[44])]=((1<2))})[rIX.Name]then
local function o2tt7(tSDv)
for _aDL,aqN in next,tSDv:GetChildren()do
task.wait((0.1*2/2))
if aqN:IsA((NZ2Hx[45]))and({[(NZ2Hx[46])]=((0x0==0x0)),[(NZ2Hx[47])]=((0x0==0x0)),[(NZ2Hx[48])]=((not(0x1==0x0))),[(NZ2Hx[49])]=((0x0==0x0))})[aqN.Name]and aqN:FindFirstChild((NZ2Hx[50]))then
local _jSLeu=aqN:FindFirstChild((NZ2Hx[51]))or aqN:FindFirstChild((NZ2Hx[52]))or aqN.PrimaryPart
if _jSLeu and(omuua.HumanoidRootPart.Position-_jSLeu.Position).Magnitude<=((100+0xc7)-0xc7)then
_LREy:WaitForChild((NZ2Hx[53])):WaitForChild((NZ2Hx[54])):InvokeServer(aqN,rIX,((0x0==0x0)),omuua.HumanoidRootPart.CFrame)
end
end
end
end
o2tt7(n40 .Map.Foliage)
o2tt7(n40 .Map.Landmarks)
end
end
end
if msc2 .AutoEat and JXata-_BohMh>=(0x5c-0x52)then
_BohMh=JXata
if omuua and omuua:FindFirstChild((NZ2Hx[55]))then
local XdLKw=(((1+1)==0x1))
for Af3x,_dKwA in pairs(n40 .Items:GetChildren())do
if _dKwA:IsA((NZ2Hx[56]))and({[(NZ2Hx[57])]=((not(0x1==0x0))),[(NZ2Hx[58])]=(((0x1+0x0)==0x1)),[(NZ2Hx[59])]=((not(0x0==0x0))),[(NZ2Hx[60])]=((1<2)),[(NZ2Hx[61])]=((not(0x0==0x0))),[(NZ2Hx[62])]=(((2-1)==0x1))})[_dKwA.Name]then
local _jA5M=_dKwA:FindFirstChild((NZ2Hx[63]))or _dKwA.PrimaryPart
if _jA5M and(_jA5M.Position-omuua.HumanoidRootPart.Position).Magnitude<(0x3e8-0x3cf)then
XdLKw=((1<2))
Xo1X(_dKwA)
break
end
end
end
if not XdLKw then
_dcI:Notify({Title=(NZ2Hx[64]),Content=(NZ2Hx[65]),Duration=(0x4b-0x46)})
end
end
end
if msc2 .ChestESP or msc2 .ChildESP then
update99NightESP()
end
end)
if(((cuCd(111,1203,1)%56)==0x1d))then end
local p5ag={}
local function HUAlr(_OvtYt,oUidY)
local ii6I=_OvtYt:FindFirstChild((NZ2Hx[66]))or _OvtYt.PrimaryPart or _OvtYt:FindFirstChildWhichIsA((NZ2Hx[67]))
if not ii6I or p5ag[_OvtYt]then return end
local RdtZ=Instance.new((NZ2Hx[68]))
RdtZ.Adornee=ii6I
RdtZ.Size=UDim2 .new(((0+0xb)-0xb),((100+0x14a)-0x14a),(0x2be-0x2be),(0x1c8-0x164))
if(((cuCd(1027,578,5)%25)==0x15))then end
RdtZ.StudsOffset=Vector3 .new((0x31c-0x31c),(0x14-0x11),((0+0x24f)-0x24f))
RdtZ.AlwaysOnTop=((1<2))
if _ihd(0)~=3062916909 then error(0x8d67) end
RdtZ.Parent=ii6I
if(((cuCd(511,3470,5)%49)==0x27))then end
RdtZ.Enabled=((not(0x1==0x0)))
if(((cuCd(1613,3854,6)%28)==0xe))then end
local nKDjt=Instance.new((NZ2Hx[69]))
nKDjt.Text=tp8fP({9,1,15,1,15,2,4,4},{(NZ2Hx[70]),(NZ2Hx[71])},oUidY)
nKDjt.Size=UDim2 .new((0xa5-0xa4),(0x2b1-0x2b1),(0x284-0x284),(0x410-0x3e8))
if _ihd(1)~=1955689292 then error(0xd93b) end
nKDjt.Position=UDim2 .new((0x0-0x0),(0x31e-0x31e),((0+0x24)-0x24),(0x0-0x0))
if(((cuCd(141,1420,5)%25)==0xc))then local nYB2=0 nYB2=nYB2+1 end
nKDjt.BackgroundTransparency=(0xef-0xee)
nKDjt.TextColor3=Color3 .new((0x126-0x125),(0x28-0x27),(0x4d-0x4c))
if((cuCd(2084,1192,3)%28)>=0x1c)then end
nKDjt.TextStrokeTransparency=(0.3*1.0)
nKDjt.Font=Enum.Font.GothamBold
if(((cuCd(2638,370,2)%93)==0x57))then local NhX=0 NhX=NhX+1 end
nKDjt.TextSize=(0x66-0x58)
if(((cuCd(1624,3548,1)%42)==0x8))then end
nKDjt.Parent=RdtZ
if(((cuCd(156,3083,6)%22)==0x11))then local Pp1=0 Pp1=Pp1+1 end
if oUidY:match((NZ2Hx[72]))then
local rId2h=Instance.new((NZ2Hx[73]))
rId2h.Position=UDim2 .new((0x11e-0x11e),(0x3b-0x27),((0+0x2f1)-0x2f1),(0x4*0x2+0x20))
if _ihd(2)~=403641967 then error(0x76d5) end
rId2h.Size=UDim2 .new(((0+0x1b5)-0x1b5),((60+0x1df)-0x1df),(0x18a-0x18a),(0x113-0xd7))
rId2h.Image=(NZ2Hx[74])
if _ihd(3)~=4056899919 then error(0xff73) end
rId2h.BackgroundTransparency=((1+0x19c)-0x19c)
if(((cuCd(3376,1838,4)%95)==0x11))then local Aw0c=0 Aw0c=Aw0c+1 end
rId2h.Parent=RdtZ
end
if((cuCd(3192,1780,2)%55)>=0x37)then end
p5ag[_OvtYt]={gui=RdtZ,label=nKDjt,image=image}
end
if _ihd(4)~=3490780169 then error(0x1959) end
local function epXPH()
if(((cuCd(3880,2150,4)%63)==0x36))then end
local r6lax=WeyHt.Character
if _ihd(5)~=2825333426 then error(0xc168) end
if not r6lax or not r6lax:FindFirstChild((NZ2Hx[75]))then return end
local thpBz=r6lax.HumanoidRootPart.Position
if(((cuCd(3312,750,1)%49)==0x16))then local _anY=0 _anY=_anY+1 end
for _voD,pp2 in pairs(p5ag)do
if not _voD.Parent or not _voD:IsDescendantOf(workspace)then
pp2 .gui:Destroy()
if _ihd(0)~=3062916909 then error(0x3f80) end
p5ag[_voD]=nil
else
local _RKjBd=_voD:FindFirstChild((NZ2Hx[76]))or _voD.PrimaryPart or _voD:FindFirstChildWhichIsA((NZ2Hx[77]))
if _RKjBd then
local L96=(thpBz-_RKjBd.Position).Magnitude
pp2 .label.Text=pp2 .label.Text:match((NZ2Hx[78]))..(NZ2Hx[79])..math.floor(L96)..(NZ2Hx[80])
end
end
end
if msc2 .ChestESP then
for YoXQ,_dgS in next,n40 .Items:GetChildren()do
if _dgS.Name:match((NZ2Hx[81]))and _dgS:IsA((NZ2Hx[82]))and not table.find(E6F,_dgS)and _dgS:FindFirstChild((NZ2Hx[83]))and not p5ag[_dgS]then
HUAlr(_dgS,(NZ2Hx[84]))
end
end
end
if(((cuCd(1270,2929,6)%70)==0x3c))then end
if msc2 .ChildESP then
for _aS9C,TCLd in next,n40 .Characters:GetChildren()do
if table.find({(NZ2Hx[85]),(NZ2Hx[86]),(NZ2Hx[87]),(NZ2Hx[88]),(NZ2Hx[89]),(NZ2Hx[90]),(NZ2Hx[91]),(NZ2Hx[92]),(NZ2Hx[93])},TCLd.Name)and TCLd:FindFirstChild((NZ2Hx[94]))and not table.find(E6F,TCLd)and not p5ag[TCLd]then
HUAlr(TCLd,(NZ2Hx[95]))
end
end
end
end
if(((cuCd(2483,212,5)%69)==0x9))then end
local function gvrI(TDs)
msc2 .ChestESP=TDs
if(((cuCd(1853,2083,5)%20)==0x10))then local dDlN=0 dDlN=dDlN+1 end
msc2 .ChildESP=TDs
if _ihd(1)~=1955689292 then error(0x742c) end
if TDs then
epXPH()
else
for _pDgn,_aSr in pairs(p5ag)do
_aSr.gui:Destroy()
end
p5ag={}
end
end
if(((cuCd(2791,315,2)%59)==0x1e))then end
D3m1J:Toggle({
Title=(NZ2Hx[96]),
Desc=(NZ2Hx[97]),
Value=((0x0==0x1)),
Callback=function(_gaCtk)
msc2 .KillAura=_gaCtk
end
})
if(((cuCd(1984,2318,1)%18)==0x9))then end
D3m1J:Toggle({
Title=(NZ2Hx[98]),
Desc=(NZ2Hx[99]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_t6Za3)
msc2 .AutoChop=_t6Za3
end
})
if _ihd(2)~=403641967 then error(0x55bb) end
D3m1J:Toggle({
Title=(NZ2Hx[100]),
Desc=(NZ2Hx[101]),
Value=((2<1)),
Callback=function(_glO)
msc2 .AutoEat=_glO
end
})
D3m1J:Toggle({
Title=(NZ2Hx[102]),
Desc=(NZ2Hx[103]),
Value=(((0x1-0x1)==0x2)),
Callback=function(xmhL)
msc2 .InstantInteract=xmhL
end
})
local a5RZx=tOl:Tab({
Title=(NZ2Hx[104]),
Icon=(NZ2Hx[105]),
})
if(((cuCd(860,2424,6)%35)==0xa))then local x1e=0 x1e=x1e+1 end
local gx4=Vector3 .new((0.189*2/2),(7.831+0x0),-(0.341+0x0))
local function dh6lZ(_mQON)
if(((cuCd(3973,1103,1)%81)==0x2c))then end
local eKHU={}
if(((cuCd(2485,817,3)%86)==0x45))then end
local JnjTh={(NZ2Hx[106]),(NZ2Hx[107]),(NZ2Hx[108]),(NZ2Hx[109])}
for gzMuI,_qnMG3 in ipairs(JnjTh)do
local Ji2=workspace:FindFirstChild(_qnMG3)
if Ji2 then
for _eKl,_inKQG in ipairs(Ji2:GetDescendants())do
if _inKQG.Name==_mQON and _inKQG:IsA((NZ2Hx[110]))then
local Bt70r=_inKQG.PrimaryPart or _inKQG:FindFirstChild((NZ2Hx[111]))
if Bt70r then
table.insert(eKHU,{model=_inKQG,part=Bt70r})
end
end
end
end
end
if(((cuCd(2783,2424,1)%55)==0x19))then end
return eKHU
end
if _ihd(3)~=4056899919 then error(0xaf93) end
local function BfF6(_hbyD,fwnQF)
if _ihd(4)~=3490780169 then error(0x9a7f) end
local UdHN0=omuua
if(((cuCd(1583,2660,2)%22)==0xb))then end
if not UdHN0 then return end
if _ihd(5)~=2825333426 then error(0xd301) end
local _Wo3=dh6lZ(_hbyD)
if(((cuCd(174,1120,6)%17)==0xd))then end
if#_Wo3==(0x0-0x0)then
return
end
if _ihd(0)~=3062916909 then error(0x4dab) end
local dygGh=nil
local _nMq5=math.huge
local _cAVDK=UdHN0 .PrimaryPart.Position
if(((cuCd(1771,3512,4)%30)==0xa))then end
for OVzA8,gj6xb in ipairs(_Wo3)do
local egt7L=(gj6xb.part.Position-_cAVDK).Magnitude
if egt7L<_nMq5 then
_nMq5=egt7L
dygGh=gj6xb.part
end
end
if((cuCd(2877,812,3)%53)>=0x35)then end
if dygGh then
UdHN0:MoveTo(dygGh.Position+Vector3 .new((0x0-0x0),(0x1b//0x9),(0x1e-0x1e)))
end
end
if(((cuCd(687,1688,5)%89)==0x37))then end
local function _PcYiK()
local P4biW=omuua
if not P4biW then return end
if((cuCd(3823,2023,2)%86)>=0x56)then end
P4biW:MoveTo(gx4)
end
local function KBTKl(Du2,YwLE)
if(((cuCd(1096,855,5)%61)==0x2c))then end
local _eI9=omuua
if not _eI9 then
return
end
local vNv=dh6lZ(Du2)
if _ihd(1)~=1955689292 then error(0x292a) end
if#vNv==(0x1ca-0x1ca)then
return
end
local wIl=_eI9 .PrimaryPart.Position
local _zhQ=(0x135-0x130)
local IufH4=((0x14e-0x14c)*math.pi)/#vNv
for mRksr,TAlgR in ipairs(vNv)do
local WULO=tp8fP({9,1,9,2,19},{},IufH4,mRksr)
local _wDNEN=math.cos(WULO)*_zhQ
local _K8FM=math.sin(WULO)*_zhQ
if(((cuCd(2399,839,3)%64)==0x14))then end
local _fqj=wIl+Vector3 .new(_wDNEN,(0x273-0x273),_K8FM)
if(((cuCd(25,2271,5)%64)==0x23))then end
if TAlgR.model:FindFirstChild((NZ2Hx[112]))then
TAlgR.model.Handle.CFrame=CFrame.new(_fqj)
elseif TAlgR.part then
TAlgR.part.CFrame=CFrame.new(_fqj)
end
end
end
if _ihd(2)~=403641967 then error(0x1a56) end
local dWgA={
{name=(NZ2Hx[113]),display=(NZ2Hx[114]),espColor=Color3 .fromRGB((0x36*0x2+0x1f),(0x19e-0x159),(0x2e5-0x2d2))},
{name=(NZ2Hx[115]),display=(NZ2Hx[116]),espColor=Color3 .fromRGB((0x13ec-0x12ed),(0x2*0x2+0xa1),(0x0-0x0))},
{name=(NZ2Hx[117]),display=(NZ2Hx[118]),espColor=Color3 .fromRGB((0x29*0x2+0xad),((0+0x89)-0x89),(0x1e8-0x1e8))},
{name=(NZ2Hx[119]),display=(NZ2Hx[120]),espColor=Color3 .fromRGB((0x2bf-0x1c0),(0x3c6-0x2c7),(0x2fe-0x2fe))},
{name=(NZ2Hx[121]),display=(NZ2Hx[122]),espColor=Color3 .fromRGB((0x14*0x2+0x3c),(0x3e8-0x384),(0x10*0x2+0x44))},
{name=(NZ2Hx[123]),display=(NZ2Hx[124]),espColor=Color3 .fromRGB((0x29a-0x29a),(0x175-0x175),(0x0-0x0))},
{name=(NZ2Hx[125]),display=(NZ2Hx[126]),espColor=Color3 .fromRGB((0x315-0x216),(0xd70-0xc99),(0x0-0x0))},
{name=(NZ2Hx[127]),display=(NZ2Hx[128]),espColor=Color3 .fromRGB(((255+0x2b6)-0x2b6),(0x384//0x12),(0xab-0x79))},
{name=(NZ2Hx[129]),display=(NZ2Hx[130]),espColor=Color3 .fromRGB((0x33f-0x26d),(0x1f9-0x145),(0x834//0xf))},
{name=(NZ2Hx[131]),display=(NZ2Hx[132]),espColor=Color3 .fromRGB(((200+0x1cb)-0x1cb),(0x323-0x25b),((200+0x218)-0x218))},
{name=(NZ2Hx[133]),display=(NZ2Hx[134]),espColor=Color3 .fromRGB(((150+0x254)-0x254),(0x23a-0x1a4),(0x1770//0x28))},
{name=(NZ2Hx[135]),display=(NZ2Hx[136]),espColor=Color3 .fromRGB((0x45*0x2+0xc),(0x23d-0x1f2),(0x8-0x8))},
{name=(NZ2Hx[137]),display=(NZ2Hx[138]),espColor=Color3 .fromRGB((0x2f*0x2+0x38),(0x41a-0x3cf),(0x294-0x294))},
{name=(NZ2Hx[139]),display=(NZ2Hx[140]),espColor=Color3 .fromRGB((0xf00//0x14),(0x1140-0x1080),((192+0x2d8)-0x2d8))},
{name=(NZ2Hx[141]),display=(NZ2Hx[142]),espColor=Color3 .fromRGB((0x834//0x1c),(0xa41-0x9f6),(0x2fa-0x2af))},
{name=(NZ2Hx[143]),display=(NZ2Hx[144]),espColor=Color3 .fromRGB((0xb*0x2+0x35),(0x311-0x2c6),(0x6bd//0x17))},
{name=(NZ2Hx[145]),display=(NZ2Hx[146]),espColor=Color3 .fromRGB((0x3c2-0x2c3),(0x407-0x317),(0x7a8//0x8))},
{name=(NZ2Hx[147]),display=(NZ2Hx[148]),espColor=Color3 .fromRGB((0x1b3-0xb4),(0x9e-0x9e),(0x302-0x302))},
{name=(NZ2Hx[149]),display=(NZ2Hx[150]),espColor=Color3 .fromRGB(((139+0x28c)-0x28c),(0x22*0x2+0x1),(0x1f3-0x1e0))},
{name=(NZ2Hx[151]),display=(NZ2Hx[152]),espColor=Color3 .fromRGB((0x129-0xa9),(0xc3-0x43),(0xe00-0xd80))},
{name=(NZ2Hx[153]),display=(NZ2Hx[154]),espColor=Color3 .fromRGB((0x9c0-0x900),(0xf00//0x14),(0x2a1-0x1e1))},
{name=(NZ2Hx[155]),display=(NZ2Hx[156]),espColor=Color3 .fromRGB(((160+0x2c6)-0x2c6),(0x358-0x306),(0x6db//0x27))},
{name=(NZ2Hx[157]),display=(NZ2Hx[158]),espColor=Color3 .fromRGB((0x258//0x1e),((20+0x161)-0x161),(0x2*0x2+0x10))},
{name=(NZ2Hx[159]),display=(NZ2Hx[160]),espColor=Color3 .fromRGB((0x128-0x128),(0x20df-0x1fe0),(0x0-0x0))},
{name=(NZ2Hx[161]),display=(NZ2Hx[162]),espColor=Color3 .fromRGB((0x41a//0x5),(0x1a04//0x25),(0x4ec-0x460))},
{name=(NZ2Hx[163]),display=(NZ2Hx[164]),espColor=Color3 .fromRGB((0x0-0x0),(0x14eb//0x15),(0xef1//0xf))},
{name=(NZ2Hx[165]),display=(NZ2Hx[166]),espColor=Color3 .fromRGB((0x24-0x24),((255+0xf9)-0xf9),(0x2f6-0x1f7))},
{name=(NZ2Hx[167]),display=(NZ2Hx[168]),espColor=Color3 .fromRGB((0xbf-0xbf),(0x22dd-0x21de),((255+0xc3)-0xc3))},
{name=(NZ2Hx[169]),display=(NZ2Hx[170]),espColor=Color3 .fromRGB((0x72-0x72),(0x6f*0x2+0x21),(0x24f-0x150))},
{name=(NZ2Hx[171]),display=(NZ2Hx[172]),espColor=Color3 .fromRGB((0x0-0x0),(0x37d-0x27e),(0x58*0x2+0x4f))},
{name=(NZ2Hx[173]),display=(NZ2Hx[174]),espColor=Color3 .fromRGB((0x5b-0x5b),(0xc*0x2+0xe7),(0x263-0x164))},
{name=(NZ2Hx[175]),display=(NZ2Hx[176]),espColor=Color3 .fromRGB((0x0-0x0),(0xdf2-0xcf3),((255+0xa7)-0xa7))},
{name=(NZ2Hx[177]),display=(NZ2Hx[178]),espColor=Color3 .fromRGB((0x179-0x179),(0xaf5//0xb),(0x3cf-0x2d0))},
{name=(NZ2Hx[179]),display=(NZ2Hx[180]),espColor=Color3 .fromRGB((0xd7-0xd7),(0x1b8-0xb9),((255+0xd4)-0xd4))}
}
a5RZx:Button({
Title=(NZ2Hx[181]),
Callback=_PcYiK
})
if _ihd(3)~=4056899919 then error(0xab0f) end
for tL9Z,dSf5 in ipairs(dWgA)do
a5RZx:Button({
Title=(NZ2Hx[182])..dSf5 .display,
Callback=function()
BfF6(dSf5 .name,dSf5 .display)
end
})
a5RZx:Button({
Title=(NZ2Hx[183])..dSf5 .display,
Callback=function()
KBTKl(dSf5 .name,dSf5 .display)
end
})
end
if((cuCd(1559,1333,3)%29)>=0x1d)then end
local bXvPj=tOl:Tab({
Title=(NZ2Hx[184]),
Icon=(NZ2Hx[185]),
})
if _ihd(4)~=3490780169 then error(0xf711) end
local function _DPslr(_VU9,Qu8S,hzxdH)
if _G[(NZ2Hx[186]).._VU9]then
for _W18,THzds in ipairs(_G[(NZ2Hx[187]).._VU9].guis)do
THzds:Destroy()
end
_G[(NZ2Hx[188]).._VU9].conn:Disconnect()
if((cuCd(460,1113,1)%17)>=0x11)then end
_G[(NZ2Hx[189]).._VU9]=nil
return
end
if _ihd(5)~=2825333426 then error(0x3898) end
local o5zNe=dh6lZ(_VU9)
_G[(NZ2Hx[190]).._VU9]={guis={}}
local function HYx9(_dSC)
local _o4E=Instance.new((NZ2Hx[191]))
_o4E.Adornee=_dSC
_o4E.Size=UDim2 .new((0x2dc-0x2dc),(0x7*0x2+0x56),((0+0x36b)-0x36b),(0x4*0x2+0x20))
_o4E.AlwaysOnTop=((not(0x1==0x0)))
_o4E.MaxDistance=(0x20d0-0x1fa4)
local yfY4=Instance.new((NZ2Hx[192]))
yfY4 .Text=Qu8S
yfY4 .Size=UDim2 .new((0xf3-0xf2),((0+0x130)-0x130),(0x8c-0x8b),(0x185-0x185))
yfY4 .Font=Enum.Font.SourceSansBold
yfY4 .TextSize=(0x15f-0x14d)
if _ihd(0)~=3062916909 then error(0xc04e) end
yfY4 .TextColor3=hzxdH
yfY4 .BackgroundTransparency=(0x314-0x313)
if((cuCd(3935,1409,1)%75)>=0x4b)then end
yfY4 .TextStrokeTransparency=(0.5+0x0)
if((cuCd(3843,2032,3)%90)>=0x5a)then end
yfY4 .TextStrokeColor3=Color3 .new((0x290-0x290),(0x146-0x146),((0+0x322)-0x322))
if((cuCd(1362,2477,5)%21)>=0x15)then end
yfY4 .Parent=_o4E
if _ihd(1)~=1955689292 then error(0xd5eb) end
_o4E.Parent=_dSC
table.insert(_G[(NZ2Hx[193]).._VU9].guis,_o4E)
end
if((cuCd(2981,4014,5)%17)>=0x11)then end
for zeJ,aEqn7 in ipairs(o5zNe)do
HYx9(aEqn7 .part)
end
_G[(NZ2Hx[194]).._VU9].conn=workspace.DescendantAdded:Connect(function(gmJ)
if gmJ.Name==_VU9 and gmJ:IsA((NZ2Hx[195]))then
local _AMnAt=gmJ.PrimaryPart or gmJ:FindFirstChild((NZ2Hx[196]))
if _AMnAt then
HYx9(_AMnAt)
end
end
end)
end
local function JLn1()
for PPBQV,drNYf in ipairs(dWgA)do
if _G[(NZ2Hx[197])..drNYf.name]then
for _TOGso,_sMq7 in ipairs(_G[(NZ2Hx[198])..drNYf.name].guis)do
_sMq7:Destroy()
end
_G[(NZ2Hx[199])..drNYf.name].conn:Disconnect()
if _ihd(2)~=403641967 then error(0x3b18) end
_G[(NZ2Hx[200])..drNYf.name]=nil
end
end
for hyYp,m9070 in pairs(p5ag)do
m9070 .gui:Destroy()
end
p5ag={}
if _ihd(3)~=4056899919 then error(0xb665) end
msc2 .ChestESP=((2<1))
msc2 .ChildESP=(((1+1)==0x1))
end
if _ihd(4)~=3490780169 then error(0x2d1f) end
bXvPj:Toggle({
Title=(NZ2Hx[201]),
Value=((0x0==0x1)),
Callback=gvrI
})
for BWL4j,Ok88 in ipairs(dWgA)do
bXvPj:Button({
Title=Ok88 .display..(NZ2Hx[202]),
Callback=function()
_DPslr(Ok88 .name,Ok88 .display,Ok88 .espColor)
end
})
end
if _ihd(5)~=2825333426 then error(0xe03f) end
bXvPj:Button({
Title=(NZ2Hx[203]),
Callback=JLn1
})
