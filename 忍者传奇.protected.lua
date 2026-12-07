--[[ This file is protected by ylw ]]
local _FCrn,_gHrpq,_wzt=string.byte,string.char,table.concat
local r12r=(function()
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
local function _k5a(s)
local h=0
for i=1,#s do h=(h*131+_FCrn(s,i))%0x100000000 end
return h%0x100000000
end
local sPDVR={}
do local t="DeVXtGbzYqcARfWs" for i=1,#t do sPDVR[_FCrn(t,i)]=i-1 end end
local _l0Z5={}
local function HCD(s,k)
local c=_l0Z5[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_gHrpq(r12r(sPDVR[_FCrn(s,i*2-1)]*16+sPDVR[_FCrn(s,i*2)],(k+i*13)%256)) end
c=_wzt(o)
_l0Z5[k..":"..s]=c
return c
end
local ixXTa={}
local function WukDK(s,k)
local c=ixXTa[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_gHrpq((sPDVR[_FCrn(s,i*2-1)]*16+sPDVR[_FCrn(s,i*2)]-(k+j*7)%256)%256) end
c=_wzt(o)
ixXTa[k..":"..s]=c
return c
end
local xnrZg={}
local function FPYq(s,k)
local c=xnrZg[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=r12r(sPDVR[_FCrn(s,i*2-1)]*16+sPDVR[_FCrn(s,i*2)],(k*j)%256) o[j]=_gHrpq((t%16)*16+(t-t%16)//16) end
c=_wzt(o)
xnrZg[k..":"..s]=c
return c
end
local CeZ={}
local function _hI3(s,k)
local c=CeZ[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_gHrpq((sPDVR[_FCrn(s,i*2-1)]*16+sPDVR[_FCrn(s,i*2)]+(k+i*5)%256)%256) end
c=_wzt(o)
CeZ[k..":"..s]=c
return c
end
local XDgz={}
local function _ladIB(s,k)
local c=XDgz[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_gHrpq(r12r(sPDVR[_FCrn(s,i*2-1)]*16+sPDVR[_FCrn(s,i*2)],(k*2+i*3)%256)) end
c=_wzt(o)
XDgz[k..":"..s]=c
return c
end
local _S5YN={}
local function UrWf(s,k)
local c=_S5YN[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=sPDVR[_FCrn(s,i*2-1)]*16+sPDVR[_FCrn(s,i*2)] o[j]=_gHrpq((255-((e-(k+j*9)%256))%256)) end
c=_wzt(o)
_S5YN[k..":"..s]=c
return c
end
local OWNX={(_hI3("cYcsccceqsbeGetRYcztYGXzbAbY",(0xbb)) .. _hI3("AtcXcAqXceqcYzYszAYVzRzfbqbf",(0xbb)) .. _hI3("AtbqqqcDqqGbzAYVqezsYGXcXGXD",(0xbb)) .. _hI3("bsbYbGcXqeYfqGtRYDzYbsbfzzVW",(0xbb)) .. _hI3("cfqRqsqsGAqtYXYbYbteYVYezY",(0xbb))),(_ladIB("eAXsXtDbtXXsDR",(0x2a))),(_ladIB("bRbszcGD",(0xb))),(WukDK("GttVtYWYXceR",(0xb3))),(HCD("qqYzYbqcVqtstb",(0xc8))),(_ladIB("AXccqGqtqtfDRVfsqtqsYfqtYcbDVAbAbtbXXWtfzVbX",(0xec)) .. _ladIB("AzcqfDfGfbRGYzqqqVqqfbYWqWzGVczcbWbYbVXAzszs",(0xec)) .. _ladIB("AcAcqVRAYcYAYtqWfRqsqtqfqYbzGcbRbtzqzszYzYzA",(0xec)) .. _ladIB("AsYefDfXfWfRffRGRcRWRfRqRRXDXRVbzAbDzb",(0xec))),(WukDK("tRtRXteD",(0xc5))),(FPYq("tbfYXcDfRsfXfDsz",(0xa2))),(_hI3("AAWDWtRsAYftRfRGARAe",(0x82))),(HCD("DeVYVqDqWqseRARcfVAf",(0x47))),(_ladIB("sscRAbcXYWAWcWAbARAfAGcc",(0xdd))),(_ladIB("DAVsVtXbzXDsXR",(0x22))),(_hI3("eGcWRtDYRAAY",(0xcc)) .. _hI3("etRWRRDGRqRR",(0xcc)) .. _hI3("eGWVffDzcqAs",(0xcc))),(UrWf("bfGXGAtetqVstq",(0x64))),(FPYq("cDeRWcVYGAADXtfVRbbWfsRR",(0x92))),(HCD("VfGfbWzXDtzsbR",(0x1))),(_hI3("YcGfVWzAeceqbfeqXXbeDcVVcXYt",(0x56))),(_hI3("DbXGDtszXcsGWYVV",(0x1a))),(UrWf("YXzzbWbzbcbDbR",(0x87))),(WukDK("ctDGcXRWWf",(0x1)) .. WukDK("DqAffVsXYf",(0x1)) .. WukDK("fsfGscqbcf",(0x1)) .. WukDK("qzAGsD",(0x1))),(_hI3("RtRbRzRDcf",(0x9f))),(WukDK("GWeeDWtY",(0x59)) .. WukDK("sWGtWYst",(0x59)) .. WukDK("sWDctfWD",(0x59)) .. WukDK("GcDqeqtG",(0x59)) .. WukDK("Vbee",(0x59))),(_ladIB("bfXVeVztXqXqzsVVDe",(0x43)) .. _ladIB("bDDRDWzceVVAzfezVe",(0x43)) .. _ladIB("bseDDbzzVzDXzWVseW",(0x43))),(HCD("etqXqXRfqRcccWWcsW",(0xf0))),(FPYq("bDcXbqVWRRXcDcVAXs",(0x51))),(WukDK("stDtXDfRWtefRfRfDY",(0x1a))),(_hI3("fzqeqVRcYzqXAqYebG",(0x9))),(_hI3("fYztctRqzAzqAcYVbb",(0x8))),(WukDK("sfDfXqfsRzVGsDWeeD",(0x23))),(_hI3("VssbfYVDRsWteDfYAR",(0xb2))),(_ladIB("zcDfVWzcDGebtDecXD",(0x48))),(_hI3("zqtAVXbzDReRGcsDVGtAWcDAXcDVWb",(0x6a))),(UrWf("zGGGeqttVssWtXXzWVVXeVRYeRDWcf",(0x8a))),(FPYq("sttefqYReAtDcDDDtAfAeGsVtDqRqf",(0xe3))),(HCD("GRtDzsDGtDGqWVAecbRbYtseADfDst",(0xac))),(HCD("DftczcWVqsAtfzqAWAARfWsAbGXsDe",(0xd7))),(HCD("ezAGYeReYWqscqsRWeqbXVeb",(0xf1))),(UrWf("DzWzcADDfqqDRRczzbAzAAGcqAzYXR",(0x1c))),(_ladIB("ebGVGDeqtfqYWfAWYWWbqVcqsVcYYb",(0x78))),(_ladIB("DzGXGDDRGszReztcGqeqGcYGWDAcqD",(0x6f))),(WukDK("tDGDzReYeqbzDYeVGGWYDRteDbRAVc",(0x3c))),(WukDK("qbcbfVYbqXAsGttscYGXtsqtXYGAYV",(0x92))),(WukDK("cXAXfscbcGRcbcbqAGtRYecDXqXXYA",(0x9f))),(WukDK("tsGsYAtDtWzzXXXsbVsfsetWeffAXq",(0x4b))),(_hI3("scVVeGDtDRDY",(0x49)) .. _hI3("eAeesceVDfDf",(0x49)) .. _hI3("DVDWecez",(0x49))),(_hI3("DeefDGeeDWscDVfVsAWc",(0x4d))),(HCD("YDYGYXqW",(0xc6)) .. HCD("qfYsqqqX",(0xc6)) .. HCD("AGYqYWqA",(0xc6)) .. HCD("czYqYVqt",(0xc6))),(FPYq("csebqYRbeXcsAVVcYVWsstRq",(0x47))),(HCD("ARfeRebtXeXctWXttDVAGXGYecAWqG",(0x4c))),(FPYq("sfYGfq",(0x27))),(HCD("sc",(0xc8))),(_hI3("XGsfRG",(0xb5))),(_ladIB("YtcWARqVqzYXqAcAqcqA",(0xea))),(HCD("tstRGYVz",(0xf)) .. HCD("GVtbtVVc",(0xf)) .. HCD("zctDGGVV",(0xf)) .. HCD("bYtDGqVf",(0xf))),(_hI3("qzGetYYqVsezzbXceXbYDGDY",(0x4c))),(FPYq("DYqcXRbDbtebbbAWcqGsqYqXeesVszfARRcResebeVVtXD",(0x5e)) .. FPYq("DRzfcbcXbbGDVYbYzcfWbDqtcbYGAWsqcsYYbDGXVVbt",(0x5e))),(_hI3("RAbYqXAAbGGX",(0x17))),(FPYq("GsXzWWszeWzbGf",(0x58))),(UrWf("XsXqVYtcVVDWDfsAsc",(0x5f))),(HCD("WRRVfscfcbqXYqqW",(0x91))),(UrWf("YDYbXebzGzeGtfGfscVsttWDeVVRRV",(0xa2))),(HCD("GqeDzAXfGAbGeqYzcb",(0xa4)) .. HCD("GqDAzRXWtYGtecqGAe",(0xa4))),(_ladIB("XWVzXcXYXWezXWebDtDbDc",(0xa5))),(UrWf("sGWfseftWXRsWV",(0x2a))),(HCD("efWqWXsDRbseAzcAAGqR",(0x66))),(FPYq("RfGqDDfeGecAGYDzfVRXXWcf",(0x23))),(_ladIB("cbRYReAssVWtYtWXffYssqfW",(0x26))),(HCD("YGbbzRzebAtGVeXDefDVDcWbsWscfs",(0xe9))),(WukDK("tVVWXDVqsfeVeVDVDcscWf",(0x83))),(HCD("RWWbRfRR",(0x79)) .. HCD("WYsRRqRq",(0x79)) .. HCD("ftsRRsfq",(0x79)) .. HCD("fbsVfVfq",(0x79))),(_ladIB("XGtVbsXGttbtDVGqGD",(0x68))),(UrWf("fAfAfsRcRb",(0x27))),(_hI3("WbYscRfcYzbf",(0xfb)) .. _hI3("WbYtzbfzYYzD",(0xfb)) .. _hI3("WGcqqXfYqcqY",(0xfb))),(HCD("zDVVeYGctbzeDWGt",(0x8b)) .. HCD("XWtVeDDsVcGDbbeG",(0x8b)) .. HCD("DtVRGzeeGeXWtYtV",(0x8b))),(UrWf("bbGYtqtetGXDestX",(0x83)) .. UrWf("GbtsGzGsXVVWVGXq",(0x83))),(HCD("etDRetDfss",(0x4a))),(WukDK("cqqGqzqDbtzqzqbqzebeGt",(0xea))),(_ladIB("ttXtestRVtXDGGVcXDGAXebf",(0xcf))),(_hI3("tWetWGteWXssXV",(0x92)) .. _hI3("eDesttWtsfXGfX",(0x92)) .. _hI3("eqtAWfDXXcsWDe",(0x92)) .. _hI3("tfVeWRteeVsW",(0x92))),(UrWf("GVtRttXAGq",(0x99))),(WukDK("XDVYVesX",(0xa4))),(FPYq("zzVVRWeY",(0x9c))),(UrWf("qqqVqccVYezfbVGsGe",(0xbd))),(HCD("RDAVWYccfbReqDezVbztXeXeVVbetc",(0x1b))),(_ladIB("czqbqRzqbbztzc",(0xfa))),(WukDK("XVXDVsVzeXeYeqWG",(0x96)) .. WukDK("tVXqVeDqVbeceXWs",(0x96))),(HCD("cVcWYcYsbAzzzAbsGbVsXfeX",(0xc4))),(_hI3("fRWVWYWXfzWb",(0x75))),(WukDK("bVGqteVqXzXWVGss",(0xb6))),(UrWf("eteVDcsbDs",(0x54))),(_hI3("WsDqebDXWqsGDesW",(0x4e))),(UrWf("VcGqbsee",(0xee)) .. UrWf("YcesGzbV",(0xee)) .. UrWf("qDGDecbG",(0xee)) .. UrWf("VYGVbAeD",(0xee)) .. UrWf("zqGA",(0xee))),(_hI3("ccReAeRtcAAXcs",(0xa1))),(_ladIB("qfcfAbAs",(0xe9)) .. _ladIB("AAAzAVAc",(0xe9)) .. _ladIB("YzAzAtcc",(0xe9)) .. _ladIB("YGAqcqcc",(0xe9))),(UrWf("cWcccbqzAcqDYbztbVbsGztA",(0xb6))),(FPYq("bssVqbXcAWXe",(0x54))),(_ladIB("DYVeXYXc",(0x24))),(FPYq("czYXzWVqcbYXbWeY",(0x3c))),(_ladIB("AsbezDbXGqbfzfbb",(0x7d))),(FPYq("GReWADGVYb",(0x52))),(WukDK("bbGftGVfXAtVVqDX",(0xba))),(HCD("VeGetqeGzzcVssqDqRfcsVWYYVRXRt",(0xbc))),(UrWf("GbtsGztR",(0xa7))),(HCD("WbqRYVfDRYWzAYfDRbbbeqDR",(0x1))),(FPYq("bAzVGVeRRWRbXDcc",(0x24)) .. FPYq("tWsttDfcqAszDbsW",(0x24)) .. FPYq("fAWzYbDfAAXVfDWf",(0x24)) .. FPYq("ReVRRWVtWeGc",(0x24))),(FPYq("bXDAbeRqtsDtWRWGDYYVGqVe",(0x7))),(WukDK("tWGeGetttDDW",(0xc0))),(HCD("qzqDYtYsbAzADtzYtfVzXqDAeb",(0xc9))),(HCD("AbYVqWbszRDbzcXXVeXADqeD",(0xd8))),(WukDK("YbYqzGzqzqtYeYGVGRtztctcVV",(0xc7))),(UrWf("VzeteYDtsteGXGWDWVRRAsRXcAfe",(0xe))),(UrWf("DsDesAWfWGWAfYfRWe",(0x2c))),(HCD("eRXfezDeeYWRWtfDRtfVAYAc",(0x3b))),(HCD("XWWVscRsfbcW",(0x72)) .. HCD("DAcRfDRYfGcG",(0x72)) .. HCD("DfWVsbYbscAX",(0x72)) .. HCD("eXWfszRV",(0x72))),(WukDK("GGGDtWXfXAeY",(0xc4)) .. WukDK("tstsXXsqtbXX",(0xc4)) .. WukDK("beXDDDGDteVs",(0xc4)) .. WukDK("tttzXXXz",(0xc4))),(_hI3("ttbAbeGDtRteXctDWsefXt",(0x4)) .. _hI3("bRGWbDDYVRGetGXGXfVW",(0x4))),(_hI3("eYVGVGVbeV",(0x3a)) .. _hI3("XXfRDWVeeA",(0x3a)) .. _hI3("VGVeVqfVsb",(0x3a)) .. _hI3("XtVYeYVDee",(0x3a))),(HCD("WefVccceYDYDYR",(0xa4))),(UrWf("VeeecsssssqeRDcWzccfRVGWqDcctD",(0x20))),(UrWf("VffcXzVGAsWRfccbftRtYzAWfXbsceAAGe",(0x31)) .. UrWf("XAVARqeqeqcADbWzqeADAGzYAqqqGfAD",(0x31))),(FPYq("WAYszVsbcYAWcVttcAzsXV",(0x14))),(FPYq("fVtDWsXRsAqc",(0xee))),(UrWf("AWcAcsqAYAcRRRzzzqGsGttRzG",(0xae))),(WukDK("XVXGVeVGVGstRtDVsqsDsYft",(0x7a))),(UrWf("DGsVsbWVfVsXeXRqcsAtceqecq",(0xf5))),(UrWf("zDGfbetfXfGWzWVqVAeGDYDRstec",(0x57))),(FPYq("fsVsseteXVtVWGetXt",(0x1))),(_hI3("sqDYeDDtsGsesqsGseWzWGfA",(0x56))),(_ladIB("RRsWsDsssRsVWAYV",(0xc5)) .. _ladIB("RtsWsGsXWAsVsDYV",(0xc5)) .. _ladIB("RtWXssszszsY",(0xc5))),(_hI3("AAfVRYRfRXARAYAs",(0x8d)) .. _hI3("YWARRRRDAWRtRzbA",(0x8d)) .. _hI3("AzfRfDRDRYAq",(0x8d))),(WukDK("fAfXfYfbcX",(0x4f)) .. WukDK("RGYAfDAWAq",(0x4f)) .. WukDK("qVfWfDfVRG",(0x4f)) .. WukDK("WDRRfDfDqs",(0x4f)) .. WukDK("Ac",(0x4f))),(HCD("VVWAWeWYRRRtWXYzAVYt",(0x68)) .. HCD("eeWzsfARWDRGcsAeAXYW",(0x68))),(FPYq("qGsXGDcszRGcRA",(0xce))),(WukDK("tsDWbRsfDDGGeYecXWsAfbVcWYAWeY",(0x29))),(HCD("DGzfcfsecAYbfXsRsYYbfbRRbsesVXGbVe",(0xe0)) .. HCD("btesAGYsRtqsYtcsRsWbYqsbDqzWVDDf",(0xe0))),(FPYq("RAWeqtWAeWWbXYWstDWYsfsX",(0xd5))),(FPYq("GbGWXzsWqzVR",(0x58))),(HCD("bbtzXGXRXcDtGGRAsRsDRYfYcz",(0x1a))),(WukDK("tctfXqXfXfDRfReceeDYeDWR",(0x92))),(_ladIB("VfDqeeWbszWqcARzWVsYsbstsq",(0x3b))),(_hI3("XWbYGtGRGXtetzsbecXsXXVXVAeR",(0x2))),(_ladIB("VYesWsWDstsWWVWVsW",(0x3c))),(_ladIB("AqqYYbqYqfqqYfzezebzzqbX",(0x75))),(_ladIB("WWfRfbfefWfDAGWtYWctcA",(0xd6)) .. _ladIB("RcRDfAfzqAszAVcYcbctcq",(0xd6))),(HCD("VAecWtWXsXRDfRAGWWYYYD",(0x59)) .. HCD("DzezWsscAcWWRzcfcsAGYR",(0x59))),(_ladIB("RtsGsAscsRsAscsVYeszRY",(0xc3)) .. _ladIB("sRWDsRAVfRWAszssRsRD",(0xc3))),(WukDK("VcXVVGeqDD",(0xa2)) .. WukDK("XXVfDWfDeA",(0xa2)) .. WukDK("DWfWVqeGDf",(0xa2)) .. WukDK("VqVReYeReR",(0xa2))),(WukDK("GsGztXGDXeXGeV",(0xbb))),(FPYq("YeDfVsqzVWRRsbXXefztDeDcGGfVfA",(0x55))),(FPYq("sRVGsceeccbz",(0xe9)) .. FPYq("zfebWcbeqqbz",(0xe9)) .. FPYq("WWttRcAXtcYz",(0xe9)) .. FPYq("DRVbfcfDGAzz",(0xe9))),(UrWf("WbfcfWWtAtcsAq",(0x13))),(HCD("XAeXsXsR",(0x5c)) .. HCD("DDeGWVWt",(0x5c)) .. HCD("DReVfDWt",(0x5c)) .. HCD("DbDtWVsz",(0x5c)) .. HCD("DR",(0x5c))),(FPYq("VVsVqGAtst",(0xd1))),(FPYq("qWGVRzqcbsGD",(0x24))),(_hI3("cRRXAXRbcfAGAe",(0x9f))),(HCD("AfWGRGqqDXXW",(0x48)) .. HCD("AffbRVqYXDVb",(0x48)) .. HCD("AfWqRqqceWXb",(0x48))),(HCD("AbWRfVbDeYXzttDfbAXzGqGf",(0x51)) .. HCD("AqWqRGbVeeeztcDGbsXGGbtR",(0x51)) .. HCD("AAfqWXbVDYeAttXVbDXGzztf",(0x51))),(WukDK("qqqezfYcbAbstR",(0xf5))),(_ladIB("RqfARYsGfAfbWWcYAbAtcDczccARcb",(0xd4))),(_hI3("eqXWVWtVVR",(0x24)) .. _hI3("tGXqWfeWXV",(0x24)) .. _hI3("tqtbXVtDWX",(0x24)) .. _hI3("VDtGXqVqXe",(0x24)) .. _hI3("XA",(0x24))),(WukDK("WcDYVcsGAfeb",(0x2a))),(_hI3("AARVAG",(0xa3))),(_hI3("GeszectVffsAXzRRWRVbRYfWeGfqfR",(0x8f))),(FPYq("qXWAWYqzDcsbqbGsst",(0xaa)) .. FPYq("bVWYRYqzAYsbbtARft",(0xaa)) .. FPYq("WeVAsYGbVcVbsGfRst",(0xaa)) .. FPYq("bzXARbVbRRst",(0xaa))),(HCD("XWezWqWRRzffRs",(0x61))),(_hI3("fRsXWXsbffWGWe",(0x6f))),(FPYq("sVfGtqfAbsbDfb",(0xd3))),(FPYq("seeAWtAsYYfVYs",(0x8a))),(WukDK("sqsWssRA",(0x7c)) .. WukDK("sRscsqse",(0x7c)) .. WukDK("DRDDsqfG",(0x7c)) .. WukDK("DRDXWAfX",(0x7c))),(FPYq("zbeWbzeR",(0x98)) .. FPYq("VbGWRbzW",(0x98)) .. FPYq("VzXWRbAf",(0x98)) .. FPYq("VzWsVbqf",(0x98))),(_ladIB("VttfzXXW",(0xe5)) .. _ladIB("zVteXAGe",(0xe5)) .. _ladIB("bzXGGqzW",(0xe5)) .. _ladIB("VAttbYXX",(0xe5)) .. _ladIB("tcbA",(0xe5))),(UrWf("DbXXtqWAtzDVfD",(0xad)) .. UrWf("besfVstqfsXDVG",(0xad)) .. UrWf("XDGAsteGXXfYDf",(0xad)) .. UrWf("DGGeecWYtXVGRR",(0xad)) .. UrWf("esebWXXVVD",(0xad))),(UrWf("teWVDzVzRt",(0xa4)) .. UrWf("WctzXGRseb",(0xa4)) .. UrWf("tftVfqVReD",(0xa4)) .. UrWf("eWDeRG",(0xa4))),(UrWf("tcGAsfGfeRWz",(0xc3)) .. UrWf("beXeDeVbtbWX",(0xc3)) .. UrWf("bsGXDDGftAWG",(0xc3)) .. UrWf("GYXAssGctsWb",(0xc3))),(_hI3("XYtbtRtXXAXD",(0x15)) .. _hI3("tzGGteXAVGte",(0x15)) .. _hI3("GGGXXfXWXz",(0x15))),(FPYq("RWRcXYtYXDftbXebfRXWVR",(0xa2)) .. FPYq("tRtYqWcbfbctVeWWfcVY",(0xa2))),(_ladIB("cRsRRqAzfDsDAV",(0x23)) .. _ladIB("RcWtcbfVRsADsc",(0x23)) .. _ladIB("RGctWDfXAVssWD",(0x23)) .. _ladIB("ceRAsRAzWVWcAf",(0x23)) .. _ladIB("RVWqcqRWfR",(0x23))),(_hI3("tDtWGttA",(0xd)) .. _hI3("GztRtGGX",(0xd)) .. _hI3("GXtfXzGX",(0xd)) .. _hI3("GfGAtGtb",(0xd)) .. _hI3("GX",(0xd))),(_ladIB("bWzcbAeWXtVDzzDqXeDsezeG",(0xa1))),(_ladIB("ADcfYestRVfWYfWXfsfqRfRs",(0x4c))),(UrWf("AAAecfczAzWeYtYcqbAfcDcD",(0xc3))),(FPYq("qVbARGtRAzRssqVVXsbzYYcebA",(0xd9))),(_hI3("ctcbqsqcYGcXARRbAVcsADAbAb",(0x82))),(FPYq("RXDcfDDqVWXbXRezeWebVfAG",(0x7))),(FPYq("sAWttRVzGWzYcDfqVbGYsezA",(0xc9))),(FPYq("fzbcYeWbYszWYtRYesDVtqVRse",(0x65))),(WukDK("DfDeszsYRR",(0x7c)) .. WukDK("WfAYsbsWWR",(0x7c)) .. WukDK("eXDesAsYWR",(0x7c)) .. WukDK("sssb",(0x7c))),(HCD("qsAqqAqAbVzW",(0xc2)) .. HCD("ccAVqffbtcbX",(0xc2)) .. HCD("cXAfYzqVzDXD",(0xc2)) .. HCD("qcAVYGqqbDzA",(0xc2))),(_ladIB("XqzbbzDqVVXqXfVG",(0x9f))),(_hI3("bqeWDzVbXWtGXtXGVW",(0xa))),(HCD("VzGWGqRWsbReReRWcs",(0x52))),(FPYq("XcXefYcWzzYRqGzYXzWfWD",(0x67))),(UrWf("fbRRRXcsRXWffVYX",(0xf3))),(HCD("tzbsbYGRGDXDbsDseWeqsest",(0xf4))),(_ladIB("RsYqqfqDcbAVWqYscXAfAAAfcY",(0xda))),(WukDK("GsGRYbXWXtbWDVezGc",(0x6d)) .. WukDK("GRXcYtXYXRbsDGXVGR",(0x6d))),(WukDK("YzYAAWGtYecAbsbRqbVfGDzW",(0x92)) .. WukDK("DsDfYAYVczzcbXqbGzXGzs",(0x92))),(UrWf("YtYezebWqeGAGGttbbXWVcVqezeb",(0x7b))),(UrWf("GXXRtGGAVsebebeYec",(0x68)))}
local function wic1(vgr,GJ,...)
local Vyf={}
local fc=0
local sn={...}
local TEI=1
while TEI<=#vgr do
local Db=vgr[TEI]
if Db==1 then TEI=TEI+1 fc=fc+1 Vyf[fc]=GJ[vgr[TEI]]
elseif Db==12 then TEI=TEI+1 fc=fc+1 Vyf[fc]=sn[vgr[TEI]]
elseif Db==8 then fc=fc-1 Vyf[fc]=Vyf[fc]+Vyf[fc+1]
elseif Db==7 then fc=fc-1 Vyf[fc]=Vyf[fc]-Vyf[fc+1]
elseif Db==2 then fc=fc-1 Vyf[fc]=Vyf[fc]*Vyf[fc+1]
elseif Db==4 then fc=fc-1 Vyf[fc]=Vyf[fc]/Vyf[fc+1]
elseif Db==15 then fc=fc-1 Vyf[fc]=Vyf[fc]%Vyf[fc+1]
elseif Db==10 then fc=fc-1 Vyf[fc]=Vyf[fc]//Vyf[fc+1]
elseif Db==5 then fc=fc-1 Vyf[fc]=Vyf[fc]^Vyf[fc+1]
elseif Db==17 then fc=fc-1 Vyf[fc]=Vyf[fc]..Vyf[fc+1]
elseif Db==16 then fc=fc-1 Vyf[fc]=Vyf[fc]==Vyf[fc+1]
elseif Db==9 then fc=fc-1 Vyf[fc]=Vyf[fc]~=Vyf[fc+1]
elseif Db==19 then fc=fc-1 Vyf[fc]=Vyf[fc]<Vyf[fc+1]
elseif Db==14 then fc=fc-1 Vyf[fc]=Vyf[fc]<=Vyf[fc+1]
elseif Db==11 then fc=fc-1 Vyf[fc]=Vyf[fc]>Vyf[fc+1]
elseif Db==18 then fc=fc-1 Vyf[fc]=Vyf[fc]>=Vyf[fc+1]
elseif Db==6 then Vyf[fc]=-Vyf[fc]
elseif Db==13 then Vyf[fc]=not Vyf[fc]
elseif Db==3 then Vyf[fc]=#Vyf[fc]
end
TEI=TEI+1
end
return Vyf[fc]
end
local function _DBc9(a,b,c)
return (a*b+c)
end
local AaHd=function(a,b)return ((a+b)*96)%1096 end
local _q6Qkxx=function(a,b)return ((a+b)*75)%1720 end
local tP5Z2e=function(a,b)return (a*13+b)%2099 end
do
local ok3,b=pcall(function() return _FCrn("A",1)==65 and _gHrpq(66)=="B" and _wzt({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xe2f8) end
end
local _Droge={"18d21160e44991cd48b","9b04f71c5a32cdd3429536d72698","34b2269b6a127c496","d9db34381844f3ae"}
local function Aqq(i)
return _k5a(_Droge[i+1])%0x100000000
end
if Aqq(0)~=1479746270 or Aqq(1)~=815870982 or Aqq(2)~=2869537391 or Aqq(3)~=2226120489 then error(0x90be) end
local undefined=load or loadstring
local KNh=loadstring or load
local gAS=KNh(game:HttpGet((OWNX[1])))()
local c6BcO=gAS:CreateWindow({
Title=(OWNX[2]),
Icon=(OWNX[3]),
Author=(OWNX[4]),
Folder=(OWNX[5]),
Background=(OWNX[6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2 .fromOffset((0x2c8-0x84),((460+0x113)-0x113)),
Transparency=(0.0*2/2),
Theme=(OWNX[7]),
SideBarWidth=(0x395-0x2cd),
ScrollBarEnabled=(((2-1)==0x1)),
})
if(((_DBc9(1074,1990,4)%70)==0x4))then end
local nCp=c6BcO.UIElements.Main
if nCp then
local aS4D1=Instance.new((OWNX[8]))
if((_DBc9(2177,2068,5)%24)>=0x18)then end
aS4D1 .Name=(OWNX[9])
aS4D1 .Thickness=(1.5+0x0)
aS4D1 .Color=Color3 .fromRGB((0x3c0//0x10),(0x2f*0x2+0x38),(0x46c-0x36d))
aS4D1 .ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _GVyHj=Instance.new((OWNX[10]))
if((_DBc9(1760,2003,6)%32)>=0x20)then end
_GVyHj.Name=(OWNX[11])
_GVyHj.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x25b-0x25b),Color3 .fromRGB(((200+0x10c)-0x10c),(0x24b8//0x28),((255+0x2fb)-0x2fb))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0xe10//0x1e),(0xdf-0x21),(0x3b3-0x2b4))),
ColorSequenceKeypoint.new((0.6*1.0),Color3 .fromRGB((0x2f4-0x2cc),(0x3d*0x2+0x8),(0x1ec-0xed))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB((0xf0-0xdc),(0x578//0x14),(0x5*0x2+0xbe))),
ColorSequenceKeypoint.new((0x9-0x8),Color3 .fromRGB(((8+0x189)-0x189),(0x2cc-0x2b8),(0x1f5-0x1b9)))
})
_GVyHj.Enabled=((not(0x1==0x0)))
if Aqq(0)~=1479746270 then error(0x2e66) end
_GVyHj.Offset=Vector2 .new((0x0-0x0),(0x20f-0x20f))
aS4D1 .Parent=nCp
if(((_DBc9(710,3699,4)%49)==0x17))then end
_GVyHj.Parent=aS4D1
if(((_DBc9(1332,2628,6)%18)==0xb))then end
task.spawn(function()
local _AZzn=(0x6*0x2+0x1c)
while nCp and nCp.Parent do
task.wait((0.01*1.0))
_GVyHj.Rotation=(_GVyHj.Rotation+_AZzn*(0.1*2/2))%(0x182-0x1a)
end
end)
end
c6BcO:EditOpenButton({
Title=(OWNX[12]),
Icon="",
CornerRadius=UDim.new((0x5f-0x5f),((16+0xd)-0xd)),
StrokeThickness=(0xfb-0xf9),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x131-0x131),Color3 .fromRGB((0x2b*0x2+0x72),((235+0x2ef)-0x2ef),(0x2a*0x2+0xab))),
ColorSequenceKeypoint.new((0.45*1.0),Color3 .fromRGB((0x145-0xeb),(0x1892-0x17e8),(0x27d8//0x28))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0x4*0x2+0x16),(0x1d3-0x165),(0x3fc//0x4))),
ColorSequenceKeypoint.new(((1+0xda)-0xda),Color3 .fromRGB((0x32d-0x323),(0x144-0x126),(0x202-0x1b2)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if(((_DBc9(3069,316,1)%87)==0x2c))then local _nBsS=0 _nBsS=_nBsS+1 end
c6BcO:Tag({
Title=(OWNX[13]),
Color=Color3 .fromHex((OWNX[14]))
})
if(((_DBc9(3697,3142,3)%71)==0x22))then end
c6BcO:Tag({
Title=(OWNX[15]),
Color=Color3 .fromHex((OWNX[16]))
})
if(((_DBc9(158,824,5)%51)==0x30))then local svZw=0 svZw=svZw+1 end
c6BcO:Tag({
Title=(OWNX[17])..os.date((OWNX[18])),
Color=Color3 .fromHex((OWNX[19]))
})
local Afyk,Kqs,_iOL,_Q5LV,oZT2l,_kRRJ
do
local PVb1S=9463
while PVb1S~=27983 do
if PVb1S==9463 then
Interstellar=Interstellar or{}
PVb1S=9336
elseif PVb1S==9336 then
Interstellar.swing=(((1+1)==0x1))
PVb1S=22655
elseif PVb1S==22655 then
Interstellar.sell=((not(0x0==0x0)))
PVb1S=25789
elseif PVb1S==25789 then
Interstellar.hoops=((2<1))
PVb1S=26284
elseif PVb1S==26284 then
Interstellar.collectChi=((2<1))
PVb1S=22366
elseif PVb1S==22366 then
Interstellar.collectCoins=((0x0==0x1))
PVb1S=20032
elseif PVb1S==20032 then
Interstellar.buy=((2<1))
PVb1S=25200
elseif PVb1S==25200 then
Interstellar.shuriken=(((1+1)==0x1))
PVb1S=28137
elseif PVb1S==28137 then
Interstellar.pullPlayers=(((0x1-0x1)==0x2))
PVb1S=31743
elseif PVb1S==31743 then
Interstellar.collectChest=(((1+1)==0x1))
PVb1S=29275
elseif PVb1S==29275 then
getgenv().configs=getgenv().configs or{}
PVb1S=32065
elseif PVb1S==32065 then
getgenv().configs.connections=getgenv().configs.connections or{}
PVb1S=31094
elseif PVb1S==31094 then
Run=(((1+1)==0x1))
PVb1S=12223
elseif PVb1S==12223 then
Afyk=((0x0==0x1))
PVb1S=18071
elseif PVb1S==18071 then
Kqs=nil
PVb1S=24271
elseif PVb1S==24271 then
_iOL=((not(0x0==0x0)))
PVb1S=31994
elseif PVb1S==31994 then
_Q5LV=nil
PVb1S=26820
elseif PVb1S==26820 then
oZT2l=(((1+1)==0x1))
PVb1S=11104
elseif PVb1S==11104 then
_kRRJ=nil
PVb1S=27983
else
PVb1S=27983
end
end
end
local bQJsX=c6BcO:Tab({
Title=(OWNX[20]),
Icon=(OWNX[21]),
})
if Aqq(1)~=815870982 then error(0x6980) end
bQJsX:Button({
Title=(OWNX[22]),
Desc=(OWNX[23]),
Callback=function()
local OttBQ={
{Name=(OWNX[24]),CFrame=CFrame.new((51.17238235473633*2/2),(766.1807861328125*1.0),-(138.44842529296875*1.0))},
{Name=(OWNX[25]),CFrame=CFrame.new((207.2932891845703+0x0),(2013.88037109375+0x0),(237.36672973632812*1.0))},
{Name=(OWNX[26]),CFrame=CFrame.new((171.97178649902344*2/2),(4047.380859375*2/2),(42.0699577331543*2/2))},
{Name=(OWNX[27]),CFrame=CFrame.new((148.83824157714844*1.0),(5657.18505859375*2/2),(73.5014877319336*1.0))},
{Name=(OWNX[28]),CFrame=CFrame.new((139.28330993652344*2/2),(9285.18359375*1.0),(77.36406707763672+0x0))},
{Name=(OWNX[29]),CFrame=CFrame.new((149.34817504882812*2/2),(13680.037109375*2/2),(73.3861312866211*2/2))},
{Name=(OWNX[30]),CFrame=CFrame.new((133.37144470214844*1.0),(17686.328125+0x0),(72.00334167480469+0x0))},
{Name=(OWNX[31]),CFrame=CFrame.new((143.19349670410156+0x0),(24070.021484375*1.0),(78.05432891845703+0x0))},
{Name=(OWNX[32]),CFrame=CFrame.new((141.27163696289062*1.0),(28256.294921875*1.0),(69.3790283203125*1.0))},
{Name=(OWNX[33]),CFrame=CFrame.new((132.74267578125*2/2),(33206.98046875+0x0),(57.495574951171875*1.0))},
{Name=(OWNX[34]),CFrame=CFrame.new((137.76148986816406*2/2),(39317.5703125*1.0),(61.06639862060547*1.0))},
{Name=(OWNX[35]),CFrame=CFrame.new((137.2720184326172*2/2),(46010.5546875+0x0),(55.941951751708984*2/2))},
{Name=(OWNX[36]),CFrame=CFrame.new((128.32339477539062+0x0),(52607.765625*2/2),(56.69411849975586+0x0))},
{Name=(OWNX[37]),CFrame=CFrame.new((146.35226440429688*1.0),(59594.6796875*2/2),(77.53300476074219*1.0))},
{Name=(OWNX[38]),CFrame=CFrame.new((137.3321075439453+0x0),(66669.1640625*1.0),(72.21722412109375+0x0))},
{Name=(OWNX[39]),CFrame=CFrame.new((135.48077392578125*2/2),(70271.15625*2/2),(57.02311325073242*1.0))},
{Name=(OWNX[40]),CFrame=CFrame.new((148.58590698242188*1.0),(74442.8515625+0x0),(69.3177719116211+0x0))},
{Name=(OWNX[41]),CFrame=CFrame.new((136.9700927734375+0x0),(79746.984375*2/2),(58.54051971435547*2/2))},
{Name=(OWNX[42]),CFrame=CFrame.new((141.697265625*2/2),(83198.984375*1.0),(72.73107147216797*2/2))},
{Name=(OWNX[43]),CFrame=CFrame.new((135.3157501220703+0x0),(87051.0625*1.0),(66.78429412841797+0x0))},
{Name=(OWNX[44]),CFrame=CFrame.new((135.08216857910156*1.0),(91246.0703125*1.0),(69.56692504882812*2/2))}
}
local sUUSI=game.Players.LocalPlayer
local _NQi0=sUUSI.Character or sUUSI.CharacterAdded:Wait()
local _PJYLC=_NQi0:WaitForChild((OWNX[45]))
for _cUW3,b1Pk in ipairs(OttBQ)do
_PJYLC.CFrame=b1Pk.CFrame
game:GetService((OWNX[46])):SetCore((OWNX[47]),{
Title=(OWNX[48]),
Text=(OWNX[49])..b1Pk.Name..(OWNX[50]).._cUW3 ..(OWNX[51])..#OttBQ..(OWNX[52]),
Duration=(0x3e-0x3c)
})
task.wait((0x27f-0x27d))
end
game:GetService((OWNX[53])):SetCore((OWNX[54]),{
Title=(OWNX[55]),
Text=(OWNX[56]),
Duration=((4+0x234)-0x234)
})
end
})
if(((_DBc9(569,3160,6)%34)==0x11))then local tYsg=0 tYsg=tYsg+1 end
bQJsX:Toggle({
Title=(OWNX[57]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_o1w)
if _o1w then
if _Q5LV then return end
_iOL=((1<2))
_Q5LV=task.spawn(function()
while _iOL do
game:GetService((OWNX[58])).LocalPlayer.ninjaEvent:FireServer((OWNX[59]),(OWNX[60]))
task.wait()
end
_Q5LV=nil
end)
else
_iOL=((not(0x0==0x0)))
if _Q5LV then
task.cancel(_Q5LV)
_Q5LV=nil
end
end
end
})
if Aqq(2)~=2869537391 then error(0x9800) end
local _IYBZ=(((1+1)==0x1))
if(((_DBc9(1103,2081,2)%12)==0x8))then end
local yvBon=nil
if Aqq(3)~=2226120489 then error(0x9750) end
bQJsX:Toggle({
Title=(OWNX[61]),
Desc=(OWNX[62]),
Value=((2<1)),
Callback=function(_kYq)
if _kYq then
if yvBon then
_IYBZ=(((1+1)==0x1))
task.wait()
end
_IYBZ=(((0x1+0x0)==0x1))
yvBon=task.spawn(function()
while _IYBZ do
local _Ob6G={(OWNX[63])}
game:GetService((OWNX[64])).LocalPlayer:WaitForChild((OWNX[65])):FireServer(unpack(_Ob6G))
task.wait((0.0+0x0))
end
end)
else
_IYBZ=((not(0x0==0x0)))
yvBon=nil
end
end
})
bQJsX:Toggle({
Title=(OWNX[66]),
Desc=(OWNX[67]),
Value=((0x0==0x1)),
Callback=function(PkEJW)
Interstellar.sell=PkEJW
local oVsgp=game.Players.LocalPlayer
while Interstellar.sell do
local _hvOq3=workspace:FindFirstChild((OWNX[68]))
if not _hvOq3 then
task.wait((0x1f8-0x1f7))
else
local Ouy=nil
for _n8o5e,KFt in pairs(_hvOq3:GetChildren())do
if KFt:FindFirstChild((OWNX[69]))then
Ouy=KFt.circleInner
break
end
end
local _htA=oVsgp.Character
local _kwghs=_htA and _htA:FindFirstChild((OWNX[70]))
if Ouy and _kwghs then
firetouchinterest(Ouy,_kwghs,(0x152-0x152))
firetouchinterest(Ouy,_kwghs,(0xa7-0xa6))
end
task.wait()
end
end
end
})
local nAhw=c6BcO:Tab({
Title=(OWNX[71]),
Icon=(OWNX[72]),
})
nAhw:Toggle({
Title=(OWNX[73]),
Desc=(OWNX[74]),
Value=((not(0x0==0x0))),
Callback=function(_Xsav)
Interstellar.collectChest=_Xsav
local VeL6N=game.Players.LocalPlayer
while Interstellar.collectChest do
local _A7xc9=VeL6N.Character
local Krw=_A7xc9 and _A7xc9:FindFirstChild((OWNX[75]))
if not Krw then
task.wait((0xbe-0xbd))
else
for ZEC,Al7q in next,workspace:GetChildren()do
if not Interstellar.collectChest then break end
if Al7q and Al7q.Parent and Al7q.Name:find((OWNX[76]))then
local RE7=Al7q:FindFirstChild((OWNX[77]))
if RE7 then
firetouchinterest(RE7,Krw,(0x0-0x0))
firetouchinterest(RE7,Krw,(0x2b-0x2a))
end
task.wait((0.3+0x0))
end
end
task.wait((0.5*1.0))
end
end
end
})
nAhw:Toggle({
Title=(OWNX[78]),
Desc=(OWNX[79]),
Value=(((1+1)==0x1)),
Callback=function(_QnReY)
Interstellar.hoops=_QnReY
if Interstellar.hoops then
while Interstellar.hoops do
local _IYE=workspace:FindFirstChild((OWNX[80]))
if _IYE then
for tAv1l,pCbg in ipairs(_IYE:GetChildren())do
if pCbg.Name==(OWNX[81])then
pCbg.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
end
end
local UnbS=_IYE:FindFirstChild((OWNX[82]))
if UnbS then
for Fhp,SGNf in ipairs(UnbS:GetChildren())do
if SGNf.Name==(OWNX[83])then
SGNf.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
end
end
end
end
task.wait()
end
end
end
})
if(((_DBc9(773,1931,4)%45)==0x5))then end
nAhw:Toggle({
Title=(OWNX[84]),
Desc="",
Value=((2<1)),
Callback=function(dd7rD)
Afyk=dd7rD
if dd7rD then
if Kqs then return end
Kqs=task.spawn(function()
local GyoeV=game:GetService((OWNX[85]))
local qwPS8=GyoeV.LocalPlayer
while((0x0==0x0))do
task.wait((0.2*1.0))
if not Afyk then break end
local Jior=qwPS8 .Character
if not Jior then continue end
local GFh=Jior:FindFirstChild((OWNX[86]))
if not GFh then continue end
local r4O=workspace:FindFirstChild((OWNX[87]))
if not r4O then continue end
local _WTssg=r4O:FindFirstChild((OWNX[88]))
if not _WTssg then continue end
local eeqrB=_WTssg:GetChildren()
if#eeqrB<=(0x2a3-0x2a2)then continue end
for R3Y,CD4N in ipairs(eeqrB)do
if not Afyk then break end
if not CD4N.Parent then continue end
local nsGMM
if CD4N:IsA((OWNX[89]))then
nsGMM=CD4N
elseif CD4N:IsA((OWNX[90]))and CD4N.PrimaryPart then
nsGMM=CD4N.PrimaryPart
else
for lLGOc,_nlzw in ipairs(CD4N:GetDescendants())do
if _nlzw:IsA((OWNX[91]))then
nsGMM=_nlzw
break
end
end
end
if not nsGMM then continue end
GFh.CFrame=CFrame.new(nsGMM.Position+Vector3 .new((0x149-0x149),((3+0x20c)-0x20c),(0x144-0x144)))
task.wait((0.15*1.0))
end
end
Kqs=nil
end)
else
if Kqs then
task.cancel(Kqs)
Kqs=nil
end
end
end
})
nAhw:Toggle({
Title=(OWNX[92]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_Xoil7)
oZT2l=_Xoil7
if _Xoil7 then
_kRRJ=coroutine.create(function()
local _KB8L=game:GetService((OWNX[93]))
local oi6b=_KB8L.LocalPlayer
while oZT2l do
task.wait((0.2*2/2))
local Ms1=oi6b.Character
if not Ms1 then continue end
local _iE65=Ms1:FindFirstChild((OWNX[94]))
if not _iE65 then continue end
local bK5q4=workspace:FindFirstChild((OWNX[95]))
if not bK5q4 then continue end
local zFA=bK5q4:FindFirstChild((OWNX[96]))
if not zFA then continue end
local Sx7=zFA:GetChildren()
if#Sx7<=(0xa7-0xa6)then continue end
for XCa2K,T8lx in ipairs(Sx7)do
if not T8lx.Parent then continue end
local _DCg2h=T8lx:FindFirstChild((OWNX[97]))
if not _DCg2h or not _DCg2h:IsA((OWNX[98]))then
if T8lx:IsA((OWNX[99]))then
_DCg2h=T8lx
elseif T8lx:IsA((OWNX[100]))and T8lx.PrimaryPart then
_DCg2h=T8lx.PrimaryPart
else
for BGRN,_tXQ in ipairs(T8lx:GetDescendants())do
if _tXQ:IsA((OWNX[101]))then
_DCg2h=_tXQ
break
end
end
end
end
if not _DCg2h then continue end
_iE65 .CFrame=CFrame.new(_DCg2h.Position+Vector3 .new((0x0-0x0),(0x1b//0x9),(0x0-0x0)))
task.wait((0.15+0x0))
end
end
end)
coroutine.resume(_kRRJ)
else
_kRRJ=nil
end
end
})
if(((_DBc9(2200,3057,4)%78)==0xb))then end
local _gTMaR=c6BcO:Tab({
Title=(OWNX[102]),
Icon=(OWNX[103]),
})
if(((_DBc9(35,3379,6)%79)==0x4a))then end
_gTMaR:Toggle({
Title=(OWNX[104]),
Desc=(OWNX[105]),
Value=((not(0x0==0x0))),
Callback=function(pfT)
Interstellar.buy=pfT
if Interstellar.buy then
while Interstellar.buy do
local iUu=(OWNX[106])
local _tpz={
(OWNX[107]),(OWNX[108]),(OWNX[109]),
(OWNX[110]),(OWNX[111]),(OWNX[112]),
(OWNX[113]),(OWNX[114]),
(OWNX[115]),(OWNX[116]),
(OWNX[117])
}
for _Edx=(0x10f-0x10e),#_tpz do
if not Interstellar.buy then break end
game:GetService((OWNX[118])).LocalPlayer.ninjaEvent:FireServer(iUu,_tpz[_Edx])
task.wait()
end
end
end
end
})
_gTMaR:Toggle({
Title=(OWNX[119]),
Desc=(OWNX[120]),
Value=(((1+1)==0x1)),
Callback=function(_Wfk)
Interstellar.buy=_Wfk
if Interstellar.buy then
while Interstellar.buy do
local TYB=(OWNX[121])
local Wsyn={
(OWNX[122]),(OWNX[123]),(OWNX[124]),
(OWNX[125]),(OWNX[126]),(OWNX[127]),
(OWNX[128]),(OWNX[129]),
(OWNX[130]),(OWNX[131]),
(OWNX[132])
}
for _IVD=(0xda-0xd9),#Wsyn do
if not Interstellar.buy then break end
game:GetService((OWNX[133])).LocalPlayer.ninjaEvent:FireServer(TYB,Wsyn[_IVD])
task.wait()
end
end
end
end
})
if((_DBc9(1290,3981,4)%45)>=0x2d)then end
_gTMaR:Toggle({
Title=(OWNX[134]),
Desc=(OWNX[135]),
Value=(((1+1)==0x1)),
Callback=function(L1VSS)
Interstellar.buy=L1VSS
if Interstellar.buy then
while Interstellar.buy do
local _MNRN=(OWNX[136])
local nEgJ={
(OWNX[137]),(OWNX[138]),(OWNX[139]),
(OWNX[140]),(OWNX[141]),(OWNX[142]),
(OWNX[143]),(OWNX[144]),
(OWNX[145]),(OWNX[146]),
(OWNX[147])
}
for _tmPq=(0x81-0x80),#nEgJ do
if not Interstellar.buy then break end
game:GetService((OWNX[148])).LocalPlayer.ninjaEvent:FireServer(_MNRN,nEgJ[_tmPq])
task.wait()
end
end
end
end
})
if Aqq(0)~=1479746270 then error(0xfc0e) end
_gTMaR:Toggle({
Title=(OWNX[149]),
Desc=(OWNX[150]),
Value=(((0x1-0x1)==0x2)),
Callback=function(UCDGA)
Interstellar.buy=UCDGA
if Interstellar.buy then
while Interstellar.buy do
local HIKo=(OWNX[151])
local d4aS=game:GetService((OWNX[152])):FindFirstChild((OWNX[153]))
local kO9Y=d4aS and d4aS:FindFirstChild((OWNX[154]))
local _MDj2=kO9Y and kO9Y:GetChildren()or{}
for _K6Uqm=(0x271-0x270),#_MDj2 do
if not Interstellar.buy then break end
local l0b4A=_MDj2[_K6Uqm].Name
game:GetService((OWNX[155])).LocalPlayer.ninjaEvent:FireServer(HIKo,l0b4A)
task.wait()
end
task.wait((0x228-0x227))
end
end
end
})
_gTMaR:Toggle({
Title=(OWNX[156]),
Desc=(OWNX[157]),
Value=((not(0x0==0x0))),
Callback=function(I0DH)
Interstellar.shuriken=I0DH
while Interstellar.shuriken do
game:GetService((OWNX[158])).LocalPlayer.ninjaEvent:FireServer((OWNX[159]),(OWNX[160]))
task.wait()
end
end
})
if(((_DBc9(3678,1484,2)%49)==0x1e))then end
local IWrBd=c6BcO:Tab({
Title=(OWNX[161]),
Icon=(OWNX[162]),
})
IWrBd:Toggle({
Title=(OWNX[163]),
Desc=(OWNX[164]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_kgR)
Interstellar.pullPlayers=_kgR
if Interstellar.pullPlayers then
while Interstellar.pullPlayers do
for _UIl3S,bKbYv in next,game:GetService((OWNX[165])):GetPlayers()do
if bKbYv~=game:GetService((OWNX[166])).LocalPlayer then
local _L1z0=game:GetService((OWNX[167])).LocalPlayer.Character and game:GetService((OWNX[168])).LocalPlayer.Character:FindFirstChild((OWNX[169]))
if _L1z0 then
local _w7cEM=_L1z0 .Position
local _tlp=_L1z0 .CFrame.lookVector
local _sKM=wic1({12,1,12,2,1,1,2,8},{((3+0x1f9)-0x1f9)},_w7cEM,_tlp)
if bKbYv.Character and bKbYv.Character:FindFirstChild((OWNX[170]))then
bKbYv.Character.HumanoidRootPart.CFrame=CFrame.new(_sKM,_w7cEM+_tlp*(0x291-0x28d))
end
end
task.wait()
end
end
task.wait()
end
end
end
})
if Aqq(1)~=815870982 then error(0xaadf) end
IWrBd:Toggle({
Title=(OWNX[171]),
Desc=(OWNX[172]),
Value=((2<1)),
Callback=function(w6Jc)
if w6Jc then
else
if getgenv().configs then
local XJY=getgenv().configs.Disable
if XJY then
XJY:Fire()
XJY:Destroy()
end
if getgenv().configs.connections then
for _uUGk,cIRe in pairs(getgenv().configs.connections)do
cIRe:Disconnect()
end
table.clear(getgenv().configs.connections)
end
end
Run=((0x0==0x1))
end
end
})
if(((_DBc9(146,3207,2)%40)==0x6))then end
IWrBd:Button({
Title=(OWNX[173]),
Desc=(OWNX[174]),
Callback=function()
for _fMGI,Te2R in pairs(game:GetService((OWNX[175])).Elements:GetChildren())do
game.ReplicatedStorage.rEvents.elementMasteryEvent:FireServer(Te2R.Name)
end
end
})
IWrBd:Button({
Title=(OWNX[176]),
Desc=(OWNX[177]),
Callback=function()
local _z3l=game:GetService((OWNX[178])).gamepassIds
local _z9yZ=game.Players.LocalPlayer.ownedGamepasses
local ah9={
(OWNX[179]),(OWNX[180]),(OWNX[181]),
(OWNX[182]),(OWNX[183]),(OWNX[184]),
(OWNX[185]),(OWNX[186]),(OWNX[187]),
(OWNX[188]),(OWNX[189]),(OWNX[190]),
(OWNX[191]),(OWNX[192]),(OWNX[193]),
(OWNX[194]),(OWNX[195])
}
for XD6,WP6 in ipairs(ah9)do
local bvjeO=_z3l:FindFirstChild(WP6)
if bvjeO then
bvjeO.Parent=_z9yZ
end
end
end
})
IWrBd:Button({
Title=(OWNX[196]),
Desc=(OWNX[197]),
Callback=function()
local _WrVaP=game.Players.LocalPlayer:FindFirstChild((OWNX[198]))
if _WrVaP and _WrVaP:IsA((OWNX[199]))then
_WrVaP.Value=((50+0x1a1)-0x1a1)
end
end
})
