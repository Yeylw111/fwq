--[[ This file is protected by ylw ]]
local _pbh,ROaq,YP24=string.byte,string.char,table.concat
local eZEp=(function()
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
local function miYZ(s)
local h=0
for i=1,#s do h=(h*131+_pbh(s,i))%0x100000000 end
return h%0x100000000
end
local _uo6d={}
do local t="eRqcVADbszWGYtXf" for i=1,#t do _uo6d[_pbh(t,i)]=i-1 end end
local _SG9e={}
local function UtFq(s,k)
local c=_SG9e[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=ROaq(eZEp(_uo6d[_pbh(s,i*2-1)]*16+_uo6d[_pbh(s,i*2)],(k+i*13)%256)) end
c=YP24(o)
_SG9e[k..":"..s]=c
return c
end
local G7V={}
local function _ht6(s,k)
local c=G7V[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=ROaq((_uo6d[_pbh(s,i*2-1)]*16+_uo6d[_pbh(s,i*2)]-(k+j*7)%256)%256) end
c=YP24(o)
G7V[k..":"..s]=c
return c
end
local ebtSr={}
local function deLWL(s,k)
local c=ebtSr[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=eZEp(_uo6d[_pbh(s,i*2-1)]*16+_uo6d[_pbh(s,i*2)],(k*j)%256) o[j]=ROaq((t%16)*16+(t-t%16)//16) end
c=YP24(o)
ebtSr[k..":"..s]=c
return c
end
local URDz3={}
local function _ez8(s,k)
local c=URDz3[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=ROaq((_uo6d[_pbh(s,i*2-1)]*16+_uo6d[_pbh(s,i*2)]+(k+i*5)%256)%256) end
c=YP24(o)
URDz3[k..":"..s]=c
return c
end
local _kFZ7F={}
local function _EsxxQ(s,k)
local c=_kFZ7F[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=ROaq(eZEp(_uo6d[_pbh(s,i*2-1)]*16+_uo6d[_pbh(s,i*2)],(k*2+i*3)%256)) end
c=YP24(o)
_kFZ7F[k..":"..s]=c
return c
end
local BZr={}
local function ky0Tr(s,k)
local c=BZr[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_uo6d[_pbh(s,i*2-1)]*16+_uo6d[_pbh(s,i*2)] o[j]=ROaq((255-((e-(k+j*9)%256))%256)) end
c=YP24(o)
BZr[k..":"..s]=c
return c
end
local _YK2={(ky0Tr("RzRqVqfeftXcRtRVeeGXGsWGWqWA",(0x5)) .. ky0Tr("RVRVfYfzXffqtWtXYbGYYDWWWXzz",(0x5)) .. ky0Tr("ARVscffefqtYXbXWeGYVGzGYXszz",(0x5)) .. ky0Tr("AceDeYeDfzXtRttetVYYGDfeXztX",(0x5)) .. ky0Tr("eAfsfcceXbXcXqYteqGWGDGAWe",(0x5))),(ky0Tr("YDYzfzWWzXzzWz",(0xed))),(ky0Tr("VfAccYcR",(0x9e))),(UtFq("qsqXVVesRqfY",(0x3d))),(_ht6("seDtqtDYDsAtct",(0xea))),(_ez8("qRqsqcRWRstWYWYAfsfAfGXWfqtWWRtRtstRsXGcGWYzGbGtbqDtDsDRzbzRsVstVssDbesRcVbqDeAYDVRGVf",(0x42)) .. _ez8("RXRARcRttVetfYffffGGfeXftXtftsYtYttctDYsYRGfWYWWWeDtDXDGDcAsAsAbARVsVVctcbczqzDDAfAc",(0x42))),(deLWL("qWzqtsWc",(0xe7))),(_ez8("DfAXDcbfbsbeDbAY",(0xe1))),(_ez8("GfXVXstcGYtstRYzYeGA",(0x7e))),(deLWL("cfsWcDYqeXqWRbAesYAz",(0xc))),(_ez8("XYRRRAeettecXtXGXGXqXDXb",(0x51))),(_ez8("AeDVDcAGReVVVG",(0xf7))),(_EsxxQ("XzzDsWfeWGGY",(0x86)) .. _EsxxQ("XWGDGqftGAWs",(0x86)) .. _EsxxQ("XzWWWtffzAGb",(0x86))),(_ht6("bssqDWbVAYDDcY",(0x12))),(_ez8("AXefXXVXqeRzVettXsceXqfG",(0x83))),(_ez8("YzXbXqtttsGtGs",(0x55))),(_ht6("sszGeXXWcAfGtARtGtGqebWXtRfq",(0x6))),(_ht6("qVtXtfRsYzYWXfGV",(0x88))),(_ez8("VAAAVfADAcVXVD",(0xd9))),(ky0Tr("tXteYRGzGtWszbGG",(0xfb)) .. ky0Tr("YXYbYftbWWWDztGR",(0xfb))),(ky0Tr("eGfYfD",(0x21))),(deLWL("qDsXYeVzbfYbttbVsWbqDsse",(0xa7)) .. deLWL("YbGXRAsYAGfqDzqetffDAtAA",(0xa7))),(_ht6("DfDsVfAfVqVG",(0xd2)) .. _ht6("qGqfAqAeAVcX",(0xd2)) .. _ht6("cqqGqqRbRRes",(0xd2)) .. _ht6("qYqAqDRGRbRq",(0xd2))),(_ez8("bDDRbqADDc",(0xf7)) .. _ez8("bbDVDXAXAV",(0xf7)) .. _ez8("cXqXqzqDqe",(0xf7)) .. _ez8("cscDqGqsqc",(0xf7)) .. _ez8("cWcDqtqY",(0xf7))),(UtFq("AVARcsqYqzRVRRfAXbffzqzW",(0x19)) .. UtFq("ezeqbqbsDGAbVAGDGXWqzest",(0x19))),(_ht6("WfzzWezzsezebcbY",(0x3)) .. _ht6("DtDDAXAAVXAqbAbc",(0x3)) .. _ht6("beDAAfAWAsAeVcVR",(0x3))),(deLWL("WGcAbXVzRqGt",(0x9a)) .. deLWL("DXWRqXAsbcYY",(0x9a)) .. deLWL("ffzRVGXtqbDs",(0x9a)) .. deLWL("XfqRqGXtGbRz",(0x9a))),(UtFq("ssDADYVeAtVs",(0xed)) .. UtFq("zfbcbtVARVRV",(0xed)) .. UtFq("tAcDqDRqRXeY",(0xed)) .. UtFq("YYcqqqRbRfet",(0xed))),(_EsxxQ("bfbqDGbbDWDf",(0x85)) .. _EsxxQ("DsDVbWbqqccc",(0x85)) .. _EsxxQ("qqqRqRqAqYqt",(0x85)) .. _EsxxQ("cAqAqbqcqYqW",(0x85))),(_EsxxQ("szzYbzDAbVbz",(0x7c)) .. _EsxxQ("zXsWDsDectqA",(0x7c)) .. _EsxxQ("tVYfcccRcVcX",(0x7c)) .. _EsxxQ("YYYtcVcbcfcs",(0x7c))),(_EsxxQ("qGcXqbecRDRG",(0x2b)) .. _EsxxQ("cYqscDeDAfVb",(0x2b)) .. _EsxxQ("bDDtDtAbAAAW",(0x2b)) .. _EsxxQ("DfDWDGAqARAY",(0x2b))),(ky0Tr("czcfqsRfqsesRAfY",(0x66)) .. ky0Tr("bsbqDWDcAWVDRceA",(0x66)) .. ky0Tr("bWbqDVAtAzVGcXcX",(0x66))),(_ez8("zVbfzebVsR",(0xd9)) .. _ez8("zAsqsYbYbq",(0xd9)) .. _ez8("AYVYVbVVVe",(0xd9)) .. _ez8("AsVXAeVAVb",(0xd9)) .. _ez8("AVVXAeVG",(0xd9))),(ky0Tr("tRtWGWYbWX",(0x18)) .. ky0Tr("XetqGXYVWt",(0x18)) .. ky0Tr("RqeWecfWXD",(0x18)) .. ky0Tr("eYeWfXfRXW",(0x18)) .. ky0Tr("eWfGfeXG",(0x18))),(ky0Tr("fefztzXDYt",(0x37)) .. ky0Tr("fffRttXcYY",(0x37)) .. ky0Tr("ceqzqqRzeA",(0x37)) .. ky0Tr("qtqqRGRReY",(0x37)) .. ky0Tr("qzRWRVeD",(0x37))),(_EsxxQ("ezRYfzXAfVfzXsXV",(0xbc)) .. _EsxxQ("RqRWGGWGWsGGGXWq",(0xbc)) .. _EsxxQ("VqVWGDGtGbGsGsWe",(0xbc))),(_ht6("eqXzfztYXA",(0x6c)) .. _ht6("fcfRfAtfXD",(0x6c)) .. _ht6("YqGzGeWzWt",(0x6c)) .. _ht6("YAYRGbGRWD",(0x6c)) .. _ht6("YRGDGeWA",(0x6c))),(deLWL("tXfecYcbsfGzqReWbqeYzVfX",(0xd9)) .. deLWL("efqeVzYqAGYYeAcXcbGsWRqG",(0xd9))),(ky0Tr("VYcseAfbXcXztqYztqGqGfWD",(0x10)) .. ky0Tr("VVcGcqqGqVRYRReYecfDfeXz",(0x10))),(_EsxxQ("ebRWecRffq",(0x39)) .. _EsxxQ("eDRtefRbXA",(0x39)) .. _EsxxQ("VfAbAVVfGA",(0x39)) .. _EsxxQ("VAVsVsVsGR",(0x39)) .. _EsxxQ("VqVsVXVz",(0x39))),(_ht6("ADAWbtbGbfDzbeDzAeDeVcVY",(0xd3)) .. _ht6("DeARVfVsVecGccqWRfRYRqez",(0xd3))),(UtFq("XYYzYeWVWRWYszstDfbbRWeq",(0x91)) .. UtFq("GRzWsYfAXDXbtfYtcfqqRcRf",(0x91))),(ky0Tr("RWqeezeeezXzfDtt",(0x47)) .. ky0Tr("AYARVGVVcGqbfVXD",(0x47)) .. ky0Tr("AXAAVbcXcbceRfRD",(0x47))),(_ht6("AWAccWVWqtcD",(0xbd)) .. _ht6("RDRWctcGcfqz",(0xbd)) .. _ht6("RXRDRqeDfYfc",(0xbd)) .. _ht6("RGRAeYeGfYfD",(0xbd))),(UtFq("qfesefXAXqXt",(0x50)) .. UtFq("csRXRXXeWGGR",(0x50)) .. UtFq("bqAGVcGbWVWz",(0x50)) .. UtFq("DVAcVeGqWzWz",(0x50))),(ky0Tr("fVXeWtzfsGzRbWbRbWAWDbVX",(0xb8)) .. ky0Tr("XYXqtttAYGGtGDWfWszXzszR",(0xb8))),(_ez8("zWsAzDbWsb",(0xd3)) .. _ez8("zGsszqsqbs",(0xd3)) .. _ez8("DqAqVtVWVz",(0xd3)) .. _ez8("AWAYVXAqVb",(0xd3)) .. _ez8("AsAAVXVX",(0xd3))),(_EsxxQ("GRWVGRWtGYWR",(0xe0)) .. _EsxxQ("WDGqWeWsfAft",(0xe0)) .. _EsxxQ("XYfbfYftfGXb",(0xe0)) .. _EsxxQ("fbfefGfWfbXq",(0xe0))),(_ht6("zXzbbXsXbRbW",(0x1)) .. _ht6("AWAXsRbfscDt",(0x1)) .. _ht6("DeAtVfVGVecb",(0x1)) .. _ht6("AXAzAVVGVsVe",(0x1))),(_ez8("tGYDtbGGYsYc",(0x92)) .. _ez8("YXtsYsGXsfbf",(0x92)) .. _ez8("zszAzVstsDsR",(0x92)) .. _ez8("zfzYzVzesbss",(0x92))),(_EsxxQ("DzbYAzVAAVAzVsVVAWAqecRc",(0xc)) .. _EsxxQ("cVqfRbRARVRcRYeeeGeReseV",(0xc))),(_ez8("bADebRAADqAt",(0xf8)) .. _ez8("DsbqDqAsqzRz",(0xf8)) .. _ez8("cqqfqfqAqqqc",(0xf8)) .. _ez8("cbqXqGqzqbRY",(0xf8))),(UtFq("GGGVzGzRsXbzbqAe",(0xbc)) .. UtFq("WeGqtztftqcGqRRR",(0xbc)) .. UtFq("fsXctGYAYtcGqqRb",(0xbc))),(_EsxxQ("YztYGzWAGVGzWsWVGWGqXcfc",(0xdc)) .. _EsxxQ("zVsffbfefVfGfzXzXqXVXsXz",(0xdc))),(_EsxxQ("eARseAXRfefAXYfs",(0x3a)) .. _EsxxQ("RXRXVbWfWYGbGfGz",(0x3a)) .. _EsxxQ("VXVtVXGqGRGAGeGV",(0x3a))),(ky0Tr("RcffYYGXWWGezzzezzbzsDDt",(0xd7)) .. ky0Tr("RqeqfXfVXAXRtcYtYDYRGbGe",(0xd7))),(deLWL("zDWqVefYYW",(0xed)) .. deLWL("XbqqsesYtW",(0xed)) .. deLWL("WqWbcAqsVX",(0xed)) .. deLWL("zqtbAVGzWX",(0xed)) .. deLWL("GbzVVzXX",(0xed))),(_ez8("WbzqWcsbzV",(0xc6)) .. _ez8("WszAzfsfsA",(0xc6)) .. _ez8("DfAfAWAbAR",(0xc6)) .. _ez8("DzDDDVAYAV",(0xc6)) .. _ez8("DXDqAtAs",(0xc6))),(_EsxxQ("qzcYRzeARVRz",(0x2c)) .. _EsxxQ("cXqWeseeAtVA",(0x2c)) .. _EsxxQ("bVDfARAeARAc",(0x2c)) .. _EsxxQ("DtDWAqAqAcAz",(0x2c))),(_ez8("bsDcbVAsDADeVtAb",(0xf5)) .. _ez8("DfDAcDqDqRRXRGRs",(0xf5)) .. _ez8("czcccRqtqVqRRzRG",(0xf5))),(_ez8("bcAXDfAcDeAGVsAqVqcsezfz",(0xfa)) .. _ez8("ceqtqWqDqDRzRzRReXeseqft",(0xfa))),(_ez8("fWXAfDtWXbXqYftz",(0x73)) .. _ez8("fRXbGsWsWcWeztzb",(0x73)) .. _ez8("YRGzGcGeWGWDWqzs",(0x73))),(ky0Tr("DGbVAVDRVs",(0xb2)) .. ky0Tr("bWDYAsAXVb",(0xb2)) .. ky0Tr("WGWVztzVse",(0xb2)) .. ky0Tr("WtzYzbsWss",(0xb2)) .. ky0Tr("zYzczesR",(0xb2))),(_ez8("zzsVzAbzsD",(0xd4)) .. _ez8("zWsbzRsRbb",(0xd4)) .. _ez8("DRARVYVzVD",(0xd4)) .. _ez8("AWAzVtVGVV",(0xd4)) .. _ez8("AbAbVXVG",(0xd4))),(UtFq("YqtfGqGDzb",(0xa3)) .. UtFq("YctsGXGXse",(0xa3)) .. UtFq("sWzqXAXDtb",(0xa3)) .. UtFq("scsVfWXAtb",(0xa3)) .. UtFq("sesVftXV",(0xa3))),(deLWL("ebtDtbYDAb",(0x70)) .. deLWL("bDADRbGDVb",(0x70)) .. deLWL("ectcWqRqtc",(0x70)) .. deLWL("DcGctczcVc",(0x70)) .. deLWL("GcVczcDc",(0x70))),(ky0Tr("sfbGVscWqDqYRAeYRAfAeqXz",(0x53)) .. ky0Tr("sAbYbGDGDWAWAeVsVccWccqY",(0x53))),(_ht6("RbRefbebXWfc",(0x7a)) .. _ht6("tctbfWfsfYXD",(0x7a)) .. _ht6("tsYtYDYcGzGe",(0x7a)) .. _ht6("tztAYfYRGWGc",(0x7a))),(_ht6("cqcDAzAbAGVAVYVAqYcYRfqs",(0xaf)) .. _ht6("ccceqXqeqeReReeGeVfbXXXA",(0xaf))),(_ht6("qYRcqceDef",(0x96)) .. _ht6("RtRGRfezRe",(0x96)) .. _ht6("XtXctWtctb",(0x96)) .. _ht6("XfXGtYtVYt",(0x96)) .. _ht6("XctGtste",(0x96))),(UtFq("btbXARAbceqccsRX",(0x2)) .. UtFq("DDbsRcRzDYDRDzAG",(0x2)) .. UtFq("cYqWRteAbADRDsAt",(0x2))),(ky0Tr("VVcGVVqVcRRs",(0x82)) .. ky0Tr("ssbVVRccRfqA",(0x82)) .. ky0Tr("bXbzbcDbDqAG",(0x82)) .. ky0Tr("sbbAbqDGAtAz",(0x82))),(deLWL("RXXetYDbefYzYRbWGqbYbVsX",(0xa9)) .. deLWL("ffbeezzqAGGYfAeXsbWsVRAG",(0xa9))),(_ez8("eWfAeDXWfbfqtfXz",(0x63)) .. _ez8("eRfbYsGsGcGeWfWb",(0x63)) .. _ez8("YYYcGfYeGWGbGRWs",(0x63))),(UtFq("GRGqWAsGsVbbbVDWVqAYbfbt",(0xb6)) .. UtFq("XYXRXstGYRcDqbqbRfezbYDe",(0xb6))),(UtFq("tztWGtGcWYzfzYbq",(0x9e)) .. UtFq("YqtYffftfettYfcc",(0x9e)) .. UtFq("zWstfeXqXYtzYzcR",(0x9e))),(_ht6("WRsszsbGsV",(0xb)) .. _ht6("zqzezVbXsA",(0xb)) .. _ht6("DVAsVfVsVY",(0xb)) .. _ht6("DeAYAAVWVb",(0xb)) .. _ht6("AsAcVtVq",(0xb))),(deLWL("tVeWtqWsXe",(0xc7)) .. deLWL("WAsWRqtsfe",(0xc7)) .. deLWL("seefWbbYDV",(0xc7)) .. deLWL("WeAfeDztzV",(0xc7)) .. deLWL("sftDstVV",(0xc7))),(ky0Tr("GeWbGezeztsV",(0xee)) .. ky0Tr("fVXeWtzfsGzR",(0xee)) .. ky0Tr("fRXAtYtqYXYb",(0xee)) .. ky0Tr("fcXRtYtVYYYV",(0xee))),(_ez8("RfeWRGffeYeb",(0x4e)) .. _ez8("RqRYeYeqtcYc",(0x4e)) .. _ez8("tYtztWtDtRYt",(0x4e)) .. _ez8("XRtttGtcYfYb",(0x4e))),(_EsxxQ("sbzWsczfbq",(0x79)) .. _EsxxQ("sDztsfzbDA",(0x79)) .. _EsxxQ("YftbtVYfcD",(0x79)) .. _EsxxQ("YtYeYqYWcb",(0x79)) .. _EsxxQ("YVYeYWYX",(0x79))),(deLWL("tbDstGWtAXbRsqbA",(0x52)) .. deLWL("RcVtffDsGWAAXqYV",(0x52)) .. deLWL("RcWtXfszcGGAcbtR",(0x52))),(_ht6("qeeWRReWfReRXVXt",(0x74)) .. _ht6("XVtYYfYDGfYcXDXV",(0x74)) .. _ht6("XAtGtcYbYzGGGGGc",(0x74))),(UtFq("YDWcGDGWzGsDDbbG",(0xa7)) .. UtFq("ttWAfVfVYbYVcqcG",(0xa7)) .. UtFq("scfsftXsttYDcGcs",(0xa7))),(_ht6("eqXzfztYXA",(0x6c)) .. _ht6("fcfRfAtfXD",(0x6c)) .. _ht6("YqGzGeWzWt",(0x6c)) .. _ht6("YVGWGRGqWD",(0x6c)) .. _ht6("GzGDGRWs",(0x6c))),(_EsxxQ("qAcsqAeRReRAeYRseDRDVfAb",(0x2a)) .. _EsxxQ("bsDGDXAcAAAVAYAVAsVWVeVG",(0x2a))),(ky0Tr("AzDqVqVfcD",(0xa0)) .. ky0Tr("DsAWVDVYcA",(0xa0)) .. ky0Tr("zGzqsGsqDX",(0xa0)) .. ky0Tr("zDsXsAbGbA",(0xa0)) .. ky0Tr("sXsAbfbA",(0xa0))),(_EsxxQ("fbXWfcXfXqXb",(0xc1)) .. _EsxxQ("XefYXqXWWGGG",(0xc1)) .. _EsxxQ("WWGzGzGbWzWb",(0xc1)) .. _EsxxQ("GDGGGsGzWqWb",(0xc1))),(_EsxxQ("RzeYezRAeVez",(0x34)) .. _EsxxQ("eXRWRsReVtAA",(0x34)) .. _EsxxQ("VVAfVqVtVAVt",(0x34)) .. _EsxxQ("AtAfVcVtVqVG",(0x34))),(ky0Tr("tctYGYYzGe",(0x1a)) .. ky0Tr("XqtVYeYDWf",(0x1a)) .. ky0Tr("RceYeAfYXs",(0x1a)) .. ky0Tr("RAeDfXfbfR",(0x1a)) .. ky0Tr("eGfXfVfq",(0x1a))),(ky0Tr("RsRXebfXebXbfVtG",(0x45)) .. ky0Tr("AbVXVzVqczqAfqXV",(0x45)) .. ky0Tr("AzAeVscfcAqXqDRG",(0x45))),(UtFq("RbReebXtXWtA",(0x58)) .. UtFq("eeeDRDXsWcsz",(0x58)) .. UtFq("VWVcVzGYWRzV",(0x58)) .. UtFq("AVVeVYGGWszV",(0x58))),(_EsxxQ("GcDfbRDGDsDeqfVqDebDbsbD",(0xfd))),(_ht6("YYGsYeWDzAAbzbzbsGzqscbzVY",(0xff))),(ky0Tr("DfstcfqtqzqRRtRDqR",(0x66)) .. ky0Tr("cWqtqYqDVbDeezfz",(0x66))),(_EsxxQ("WGzYzqsAzRtYWYbDbbDRDeDG",(0x75))),(deLWL("GGGAVeGWWbeeff",(0x7b))),(UtFq("WWbtbYVRVVRYRWcWeWRcRs",(0xee))),(_ez8("XtRGetesfYeDWtYWXVfeXGtAtDYf",(0x50))),(_ht6("RqeGetXRWWXWXWtXtDtWtAYGzA",(0x4b))),(UtFq("VqDVbeVAVVDVRqcqeXRzfcfb",(0xf6))),(ky0Tr("zesXsqWsYADfDRAGVtVAVGcscVct",(0x8c))),(ky0Tr("cVqYqVRsVqAGeVfWfbXcXAtbtAXW",(0x2b))),(ky0Tr("WtWYztGqtVsbbVbeAzAGVYVYVVVY",(0x9b))),(deLWL("fXeqqVDzYGffResb",(0xa3))),(_ez8("ztYVGXGX",(0xa1)) .. _ez8("GfGsYAGf",(0xa1)) .. _ez8("YcYGGADG",(0xa1)) .. _ez8("WWYWGXWX",(0xa1)) .. _ez8("YqGWYc",(0xa1))),(ky0Tr("XYtYYbYttt",(0x21)) .. ky0Tr("XVtYXVRqGt",(0x21)) .. ky0Tr("tftGYVYDGb",(0x21)) .. ky0Tr("tGteXsRqYA",(0x21)) .. ky0Tr("YXtRYV",(0x21))),(deLWL("YsYcfWAbAsWbWXqzGezWGqbteVXY",(0x89))),(UtFq("cDRWRefWfY",(0x58))),(_ht6("YDYqWzGcsRAczfVYzebYsVbbbbVc",(0xf4))),(deLWL("qcWYtDbccXzADfsstqqX",(0xa))),(UtFq("ezeVRAfAfWfXtW",(0x4d))),(UtFq("YbfffGYzteXRztGbszzs",(0x73))),(ky0Tr("bADGzVWXARVXVWcGcRqWqDcD",(0x7e))),(_ez8("bYzssXssbWceVXbADbDqDeDe",(0xd2))),(deLWL("XfsWcbXecWsWsDDqfftWzbtqAXRz",(0x6c))),(UtFq("zfWzsWzWbV",(0xbf)) .. UtFq("XYsWsczeDf",(0xbf)) .. UtFq("WqGtYDGeDf",(0xbf)) .. UtFq("GzGbzqzDbq",(0xbf))),(ky0Tr("etfzXXeWcRXcYzYtGWGsWDWqzRGG",(0xf8))),(_ht6("stzbscAbqYbzDcVR",(0xf0))),(_ez8("szGbWWWR",(0xb7)) .. _ez8("GcGqWcWG",(0xb7)) .. _ez8("WzAfstzt",(0xb7)) .. _ez8("GzGRWcWe",(0xb7)) .. _ez8("WzWt",(0xb7))),(_ez8("DcsbssbWqzVDDeDDDR",(0xde))),(UtFq("AAbtDWVqVDqqcGqf",(0xf3))),(_ht6("qsqeRsestXGRXXXVXRGt",(0x6e))),(deLWL("tDbqzftWDAcDcfWXqbtqbfqz",(0x2c))),(_EsxxQ("DzVAAfAtAqAWRzDYVWqYqDqe",(0x92))),(ky0Tr("cbcGqcqtqXAYeYfYfsXRXetWfb",(0x35))),(deLWL("XWGDtqsXzs",(0x4c)) .. deLWL("qGVVXDYXWW",(0x4c)) .. deLWL("sWfDYezWWW",(0x4c)) .. deLWL("WfcG",(0x4c))),(UtFq("sDWRGGzVzYqRAtDfAWAYqzqW",(0xb3))),(_EsxxQ("zfGAGesAzRzcsb",(0xea))),(UtFq("cbeDXzXXfRsbXbWtWbGsst",(0x59))),(deLWL("bXqWsDXctfcWVVzDsfWWfDWqYfXs",(0xcc))),(_EsxxQ("WszYsVsbzfzczcDbqcADbYDeDc",(0xf4))),(deLWL("bXXYtteGeGDsbG",(0x4f)) .. deLWL("bXtfszDWsWeses",(0x4f)) .. deLWL("GYDWDGWsWz",(0x4f))),(deLWL("sWcYbYcfftAAXeXcVqtVcVfA",(0x31)) .. deLWL("YtfYXfWfReRcfbsqbAfVVD",(0x31))),(deLWL("tbqfsbbfzVcWqDGXVDRfbDsXsDXY",(0x78))),(_ez8("etRzRARzeXRVeReRfqWzYfXsttXe",(0x45))),(_EsxxQ("XGYzYXYDtRtbYYte",(0xd3))),(_ht6("GYYDWWWbWbbbVtzzsXsAsAVG",(0x3))),(_ez8("YqYfYfYeYWYDGYGWGeAXbfWzWRWc",(0x90))),(deLWL("sXeqWDzsqWAqYDsWzXqcsDXWRXDR",(0x4))),(UtFq("DfqRczRARA",(0x2f))),(UtFq("qzRGRAfYfetessYfXzzRzRzRsXbW",(0x54))),(UtFq("GtDebeAqVzDeRXcqesee",(0xf2))),(deLWL("fYRssDbcGRqYGs",(0x8d))),(_EsxxQ("seGsWYGXGbfDsWGeGXsf",(0x62))),(deLWL("AfeRWeteAbWsRWcYefWeRqYb",(0xc2))),(UtFq("bYVsqDcseDAecXXAfRYqtste",(0x22))),(deLWL("WbeDDbtVXqbDDDVDAbGDXbsDXDYA",(0xb0))),(UtFq("zDsYsqqcAVbVAYAq",(0xcf))),(UtFq("GGbcDsVzAtVY",(0xf1)) .. UtFq("zbbtbteADRAb",(0xf1)) .. UtFq("sGbzbRVXAbAR",(0xf1))),(UtFq("ssGVztzzqqVtbtVAAW",(0xc1))),(_ht6("XqYfYWGRbbYVGqWXWGsb",(0x2d)) .. _ht6("XAtRtzYYYYGfsYDqzfWq",(0x2d))),(_ht6("AbAGADqWfccRcGqbqWRYRXRqRctz",(0x8d))),(_ht6("qWqeqqeXfqGGebGVffXVXWYR",(0x6a))),(_ez8("YDtXtAtcsWWGYzYtYzYA",(0x7d))),(deLWL("cbRAqqYRXXstAGbG",(0x2e))),(_ez8("eqXtfXXqXfXW",(0x6b)) .. _ez8("fAffXfXAGDWD",(0x6b)) .. _ez8("GfGYGDGAGqWf",(0x6b)) .. _ez8("YDYRGGGWGAWs",(0x6b))),(UtFq("RVRRfsXYXztV",(0x59)) .. UtFq("ecebXzXzWess",(0x59)) .. UtFq("VzVqGeGzWYzR",(0x59)) .. UtFq("AfVVGVGAWWzb",(0x59))),(_ez8("DWAADDVWAb",(0x3)) .. _ez8("DGAsDqAqVs",(0x3)) .. _ez8("cqqqRtRWRV",(0x3)) .. _ez8("qYqWRfRYRb",(0x3)) .. _ez8("qXqWqRqe",(0x3))),(_EsxxQ("WzGYzzsAzVzz",(0xec)) .. _EsxxQ("GXWWsssettYA",(0xec)) .. _EsxxQ("fVXftctRtDtW",(0xec)) .. _EsxxQ("XWXztRtttftq",(0xec))),(UtFq("bXbGAXAqcccXcfRcRtXAGVGV",(0xff)) .. UtFq("qcqsRVeRbbbfDqAXVeGcGfWX",(0xff))),(_ht6("fRtGXqtGYqtqGAGX",(0x45)) .. _ht6("WfWsWezbzezVGbGA",(0x45)) .. _ht6("GVWsWczWzzzqszsA",(0x45))),(_ht6("YVGtWVGVzbWe",(0x27)) .. _ht6("sesVWbWAWzzc",(0x27)) .. _ht6("ssbWbDDXDDAt",(0x27)) .. _ht6("sbbGbzbqDWDV",(0x27))),(deLWL("tXGeGYbbsffzWRVWbqYYRVcX",(0x19)) .. deLWL("VfVeWzWqzGqYsAqXAbDsqRXG",(0x19))),(UtFq("DVVRVsAYczqV",(0x9)) .. UtFq("bcAbAzAzbebs",(0x9)) .. UtFq("czRqeqesbzDc",(0x9)) .. UtFq("qRReeAeXbqDA",(0x9))),(_ez8("AGVDAbcGVsVccecW",(0x12)) .. _ez8("AqVsRzezeVeRftfG",(0x12)) .. _ez8("RzRDRAReezeefffW",(0x12))),(ky0Tr("WtGczYzczYbYszbe",(0xda)) .. ky0Tr("XYXDtXtbYXGWsbbz",(0xda)) .. ky0Tr("XXXDtstRYtGfGqGq",(0xda))),(_EsxxQ("RzeYezRAeVezRsfV",(0xb4)) .. _EsxxQ("eqeWVGAGAsVGVfGD",(0xb4)) .. _EsxxQ("AWADVcVtVAVGVAGs",(0xb4))),(_EsxxQ("fGXXfbfcXDXGfXXWYsYeztsA",(0xc3)) .. _EsxxQ("WDGtGtWVWtWYWWWDzVztzezG",(0xc3))),(ky0Tr("DtbcAYAcAYcYVzce",(0x9a)) .. ky0Tr("WXWAzXzbsXbWVbcz",(0x9a)) .. ky0Tr("GeWRzGstsbbYbADG",(0x9a))),(_ht6("DDVtAtVeVz",(0xd0)) .. _ht6("AbAAAzVcVW",(0xd0)) .. _ht6("qDRtRVetRR",(0xd0)) .. _ht6("qYqcRzRbez",(0xd0)) .. _ht6("RYRWReeb",(0xd0))),(deLWL("tXfecYcbsfGzqReWbqeYzVfX",(0xd9)) .. deLWL("GfeeRzsqWGbYbAVXAbGsWRqG",(0xd9))),(UtFq("szDWDtVcAYVfqYqqeWRVVbWA",(0xee)) .. UtFq("tVczqDRbRfetbGDfAAVcVWGs",(0xee))),(ky0Tr("tRtWGWYbWX",(0x18)) .. ky0Tr("XetqGXYVWt",(0x18)) .. ky0Tr("ReeWecfWXD",(0x18)) .. ky0Tr("RRezfXfzfe",(0x18)) .. ky0Tr("eVfGfqXG",(0x18))),(_ht6("WfGctDtVtsYqYzYqWzGzzYWA",(0x2c)) .. _ht6("GbWXWqWqzVzcszbfbsbADGDq",(0x2c))),(ky0Tr("WVzeAtVfcGVRqWqRqWeWRbfX",(0x68)) .. ky0Tr("zWzzsGsqbWDfDbDeAGVXVsVR",(0x68))),(_EsxxQ("RbeWRcefeqebRqeX",(0xb1)) .. _EsxxQ("eYeYARVRAXVAVcVW",(0xb1)) .. _EsxxQ("ARAeAsAWVsVAVVVs",(0xb1))),(_ht6("fXXAfAtsXR",(0x68)) .. _ht6("XfXtfRtGXq",(0x68)) .. _ht6("GfGAWYWAWz",(0x68)) .. _ht6("GXGAGDWfWR",(0x68)) .. _ht6("GVWtWGWV",(0x68))),(_ht6("zGsAsYsADYbYAfDs",(0xef)) .. _ht6("DeAVVWVRcWcXDRAf",(0xef)) .. _ht6("AGAAVYVGcYcDcVqY",(0xef))),(_ht6("tWtXeRffecXtfVXttVXVYbte",(0x57)) .. _ht6("XqtYtcYtYsYRGsWfWDWezDst",(0x57))),(_ez8("RDeRRqfDecfXXGfAXAtGWYzY",(0x57)) .. _ez8("tcteYXYsYAYqGfGAWfWGWWWV",(0x57))),(_ez8("AGVDAbcGVsVc",(0x12)) .. _ez8("VXAsVscXefff",(0x12)) .. _ez8("RsRARVeYeXee",(0x12)) .. _ez8("qqRbefeYeAeA",(0x12))),(_ez8("DAAeDRVAAqVtcWVVcVqWfGXG",(0x8)) .. _ez8("qqRfRXRARcefezeDftfYfzXY",(0x8))),(UtFq("seztbVbsAA",(0xe5)) .. UtFq("sRzWbsbeVq",(0xe5)) .. UtFq("YsteqcqsRc",(0xe5)) .. UtFq("YeYDczqRRf",(0xe5)) .. UtFq("YbYsczqW",(0xe5))),(_ez8("cAqecRRAqq",(0x38)) .. _ez8("cDqcqtRtRc",(0x38)) .. _ez8("ftXtXsXAXV",(0x38)) .. _ez8("fDXfXWXWXb",(0x38)) .. _ez8("fsfVXGXY",(0x38))),(ky0Tr("bXsbDbbVAG",(0xc5)) .. ky0Tr("stbfDGbRAW",(0xc5)) .. ky0Tr("GGGbGeWbzc",(0xc5)) .. ky0Tr("YRGbWDWczY",(0xc5)) .. ky0Tr("GeWXzfzA",(0xc5))),(deLWL("VfGRfRzqzqXVDVeD",(0x21)) .. deLWL("RGsVtAAbbDYeeVGb",(0x21)) .. deLWL("qGDVzAsDsbqetRRq",(0x21))),(_ht6("DzAcAWAccWVWqtcD",(0xbd)) .. _ht6("qWqVRsefeseYqfqt",(0xbd)) .. _ht6("qsqcRsReeXeWeefA",(0xbd))),(deLWL("GqbcqDDDYbVDzbebtDtbYDAb",(0x70)) .. deLWL("RcYcVcXcRcAcGcecscccfcsq",(0x70))),(deLWL("fbsYccRzVXeAsWfR",(0xd6)) .. deLWL("XcGzRbtYWWqRXWVe",(0xd6)) .. deLWL("ccVzcbetbGGRtfVA",(0xd6))),(UtFq("cGcVRGRReXfzfqtetstWfRfb",(0x3c)) .. UtFq("DDDbAcVVVGGcWcztsqsYfYXs",(0x3c))),(_ez8("zWzqsqbGbYDfbA",(0xd4))),(ky0Tr("AeVecYcqqcRfRReGeVfffA",(0x1e))),(deLWL("etbbWzAcAARfeRYGfttbfz",(0xea))),(_ht6("WVztzDzDszsAsRbbDXDcAt",(0x25))),(_EsxxQ("YWYXcAcqcXcYczqcqAqqqW",(0xfc))),(_EsxxQ("VWVtGVGbGAGfGGWqWbWbWR",(0x3c))),(ky0Tr("qVRGRRebeefVfetftGtcYY",(0xf5))),(ky0Tr("AfARVzVecbceqDRWRseXeb",(0x30))),(UtFq("WszAsRfzfsXctDYtcqcbqq",(0x8c))),(_EsxxQ("fsfffYXAXAXGXWXXtVtAtV",(0x63))),(_EsxxQ("cscfcYqGqAqWqsqXRsRcRV",(0x3))),(deLWL("efzGXbGcffYGVbWcXftGXb",(0xf4))),(_EsxxQ("eWetbqbcbfbtbtDsDqDfDe",(0x1c))),(UtFq("tzYRcqcfqsRGeVbRDzDAAf",(0xdb))),(_ez8("YeGtGXGzGqWDWWzXWezDst",(0x6c))),(UtFq("WfzfssfAXcXDtWYWcqqcRR",(0x91))),(_ht6("DzDeAAAcVzVccXcVqGqbRt",(0xe5))),(_ht6("VsVWctcVcqqDqbRYRqeXec",(0xcb))),(deLWL("sGXczGqcDGzcXGDcbGYctG",(0xc8))),(_EsxxQ("YWYGcccecbcGcWqDqGqRqW",(0x7c))),(_ht6("VVVVcAcRqfqARWRbeGesft",(0xc5))),(_ez8("zGzGzAsYsGsDbYbWbbDtDf",(0x91))),(UtFq("zbsAfAfYXftqYDcRcWqsRz",(0x99))),(UtFq("YGcRqRReRGefbYDtAqAbVA",(0xed))),(_ht6("qcqARWRqeWeqfGfbfeXWtX",(0xa6))),(ky0Tr("WWzXzDsWsVbYDXDDAtAAAq",(0x7b))),(deLWL("WzbfWtXctRcbWAbGczefqt",(0x3e))),(UtFq("zqsbsAfqXXteYDYfcGqRRt",(0x96))),(deLWL("DeAztqYGzYbAeXDbWseRWW",(0xb9))),(_ez8("YsYqYRGfGYGRWYWzWqWczY",(0x64))),(UtFq("tzYDcRcbqYRGecbDDbDsAG",(0xdb))),(_EsxxQ("cYqeqbqeqfqAqsRDRtRsRG",(0x5))),(ky0Tr("cXqfqGqeRzeYeDfXfcXtXA",(0xe))),(UtFq("YtctqDRbeDeWbfDRAqVeVb",(0xef))),(ky0Tr("eDeRfbfqXAtztcYzYVGGGV",(0xdd))),(deLWL("XtqbqzfcGARfDRfGXtRbsz",(0x9a))),(_ez8("VGVbVDcYcXcccAqzqcqAqe",(0xe1))),(_EsxxQ("eYbqbAbbbRbXbsDcDYDRDc",(0x1d))),(UtFq("bXDfAWVRGAWsWGzcscfcXe",(0x42))),(_ez8("tXtftWtbtqYDYRGXGtGDGR",(0x4e))),(deLWL("WRffYAWccztbAtWGfRDfXA",(0xf6))),(ky0Tr("YtYqGtGAWbzGzAzescbzbA",(0x9e))),(UtFq("DzAcVDVYGtWtzfsqfqfYXf",(0x4b))),(UtFq("fctqWVGGsXzGzRDGAsVs",(0xa4)) .. UtFq("tstcWWWYsYztzRVAbt",(0xa4))),(UtFq("RARfRWXAfffR",(0x50)) .. UtFq("cVeXqAXGfXXW",(0x50)) .. UtFq("eteGeAfe",(0x50))),(_EsxxQ("sfGfWeGRGtGzGeGs",(0xe2)) .. _EsxxQ("zAWAWqWVscGbWGWs",(0xe2))),(UtFq("RVeqbR",(0x1a))),(UtFq("eYqVcceWRDXWfGfG",(0x37))),(UtFq("VzqGcAesRV",(0x30))),(UtFq("fDYVtezsGtzbsVzDDfbY",(0x97))),(ky0Tr("teYqGcWGWfzWszWt",(0xed)) .. ky0Tr("YeGzYRYzzYzssfWc",(0xed))),(_EsxxQ("qtRteDefRfRGRXRX",(0xb1))),(_EsxxQ("GbbbDsDzDADRbsbe",(0xfe)) .. _EsxxQ("WtDtDWbYAGDfDcDe",(0xfe))),(ky0Tr("sGbDDAsz",(0xc9)) .. ky0Tr("ssbWDGDc",(0xc9)) .. ky0Tr("bsbVDGbf",(0xc9)) .. ky0Tr("bsbRbzsR",(0xc9))),(_ez8("fXRDRXes",(0x49))),(_ht6("DXDXDVADAYcc",(0xdf))),(_ht6("WRsfzDDb",(0x19))),(_EsxxQ("fAtztzGDsDWVWqWtGW",(0x5b))),(deLWL("AfcbXXfbRXbDAt",(0x58))),(_ez8("RAcsqAqG",(0x2d))),(UtFq("YqfXYXYR",(0x81)) .. UtFq("YtfbYRtD",(0x81)) .. UtFq("XAYzYttz",(0x81)) .. UtFq("XGfWtGte",(0x81))),(UtFq("XGtYWqWVGDsq",(0x99))),(deLWL("GqAAeztGqfXeRD",(0x13))),(deLWL("AVGzsfscAzVYYe",(0xc5))),(ky0Tr("eteAezXYfGXbfW",(0x42))),(_ht6("zbzYztDz",(0x1a)) .. _ht6("zWzszbsf",(0x1a)) .. _ht6("WWzXzbbc",(0x1a)) .. _ht6("WWWRszbR",(0x1a))),(_ht6("zesXstsAbRbDbbVc",(0xf4))),(_ez8("WWYRGRYVWGGcWf",(0xa1))),(deLWL("beWcRqRAtAYA",(0x41)) .. deLWL("YRGcfqXDYVtb",(0x41)) .. deLWL("VcXVzVVV",(0x41))),(ky0Tr("XGtDYAXz",(0x29)) .. ky0Tr("XstWYGYc",(0x29)) .. ky0Tr("tstVYGtf",(0x29)) .. ky0Tr("tstRtzXR",(0x29))),(ky0Tr("GGWDzAGz",(0xf9)) .. ky0Tr("GsWWzGzc",(0xf9)) .. ky0Tr("WsWVzGWf",(0xf9)) .. ky0Tr("WsWRWzGR",(0xf9))),(_EsxxQ("YVXzXsXe",(0xc0))),(deLWL("bfcXtRVefRVcqAtVeA",(0xc1))),(_ht6("YGYGYRGcGzze",(0x3c))),(_ht6("YeGsWVGRzqzDbc",(0x1c))),(_ez8("zVGbWVWW",(0xae))),(_ez8("esRYRsqR",(0x3f)) .. _ez8("ffqcRGRe",(0x3f)) .. _ez8("qbezRbRz",(0x3f)) .. _ez8("qRRsqARq",(0x3f))),(_EsxxQ("YefffRfffAfz",(0x45))),(ky0Tr("sfsbsGDXbtDzbY",(0xc4))),(_EsxxQ("VtVbVcVbVcVzADqzqfqW",(0x14))),(_ht6("cVqtqcRXRfRzRRezfzXf",(0x82))),(_ez8("DcDRDADRAtAbVWVcVRcY",(0xfe))),(ky0Tr("ztzVsXscbqbsDAAGAXAccY",(0xa7))),(_ez8("YtGWGcGWGVWAWfWqzGzzzV",(0xa1))),(UtFq("GqWGGssbzGDDbYbbVeAWqf",(0xb4))),(_EsxxQ("GzGsGWWVGtWfGVsGszsV",(0x65))),(deLWL("VDeDzDfDGbsDqbtDeDsb",(0xc0))),(deLWL("tYfbtXXzVRYGscqtAVWX",(0xe9))),(deLWL("XfYsDADXsWqVYeVGeDYebt",(0x1b))),(UtFq("zADfbsDsAcAYcqqAcqeVRz",(0xe6))),(ky0Tr("bWbRDGDeVfARcYcAqzqDqD",(0x84))),(_ez8("efqDRDqzReRsRV",(0x3c))),(_EsxxQ("RzqRcWcG",(0xa7)) .. _EsxxQ("cfcGcXcX",(0xa7)) .. _EsxxQ("eccGcsqX",(0xa7)) .. _EsxxQ("eRcAqAqX",(0xa7))),(_ht6("WVzYssstsXAW",(0xb)) .. _ht6("WzztzDbqbtbG",(0xb)) .. _ht6("zGzqbWDq",(0xb))),(deLWL("RzDGcYRfGeeqXb",(0xe2))),(_ht6("XqXqRVYX",(0xa2))),(deLWL("bbWbzDzbADVDYA",(0xc0))),(_ez8("btGbbzDt",(0xa3))),(deLWL("bffbeXbbbXcDbt",(0x78))),(UtFq("bbDbDX",(0x37))),(UtFq("GVfWsezY",(0x84))),(deLWL("qXGssqVX",(0x3a))),(UtFq("eVczReqDfRfAXXtz",(0x42))),(_ht6("ebXYYG",(0x79))),(_EsxxQ("ztGYGqWfGYWXWY",(0x65))),(UtFq("RGeDRbXf",(0x4f))),(UtFq("VcbeAGbtAzqAcceqecRs",(0xfb))),(_ez8("AzDXbt",(0xed))),(deLWL("zbDbGDRbcDeDDA",(0x60))),(ky0Tr("fDfsXRee",(0x3f))),(UtFq("DWVGVqRsqbebRYef",(0x14))),(ky0Tr("XYfbes",(0x4b))),(_ht6("XtXAtRtXGfYcWe",(0x49))),(_ht6("YAGcGWsG",(0x3d))),(deLWL("VXYGfDzqDXtWAAYcDXWs",(0x1c))),(UtFq("RReqet",(0x4d))),(_EsxxQ("VtVYVqAfVYAXAY",(0x8d))),(ky0Tr("qbqzRqcR",(0x70))),(ky0Tr("XctWtfYzXqGeGGYY",(0xf))),(ky0Tr("RAqecR",(0x74))),(_ht6("RzRRfteWXGXfYY",(0x75))),(_EsxxQ("cWXfXqXW",(0x3d))),(_ez8("ttfqeRtAXcXAtztettYW",(0x69))),(_ez8("GAYWtz",(0x91))),(_ht6("ccqGRbqVeAezXD",(0x8f))),(ky0Tr("WczGzfsqzRbtze",(0xd8))),(UtFq("zGscfq",(0x9b))),(deLWL("WWsbVeWf",(0xdb))),(ky0Tr("eteYftfRRRtbtYtVXV",(0x28))),(deLWL("YYDtqWXGqscG",(0xef))),(UtFq("qfXefstftDGqGX",(0x72))),(_EsxxQ("WsztzVzV",(0x76))),(_ht6("YDGRWzsz",(0x36)) .. _ht6("GAGVGese",(0x36)) .. _ht6("GXGezDWs",(0x36)) .. _ht6("GbGXWAWq",(0x36))),(_EsxxQ("fWtAtfWzWfWc",(0xda))),(_EsxxQ("bAVVVWAbAVVDVV",(0x11))),(_ht6("zesqbWbXAA",(0x1))),(UtFq("RfeRReRW",(0x4a))),(ky0Tr("fWfcfGec",(0x4b))),(_EsxxQ("XGYcYsYs",(0xd0))),(_ht6("tAtctqYWGDGGGYss",(0x39))),(deLWL("sXczDezGbqztDAzt",(0x19))),(_ez8("zRGzWYzGWczfzVsW",(0xb2))),(_EsxxQ("bDcqbq",(0xa8))),(_ez8("RqfRqVqVRs",(0x36))),(UtFq("eDbWDqXqzVzz",(0xd6))),(_EsxxQ("zWzGsesezRsG",(0x73))),(UtFq("VccWqbqWVfbRRDsWzqfqWVsz",(0x98))),(deLWL("bWRbtqDfcG",(0xc))),(_ez8("XzzcWstDbcWqYsDDDG",(0xfb))),(_EsxxQ("zcfzqGDRetqqDGRzeebqqcqD",(0xbc))),(_EsxxQ("YAsXWetcGYzztsYYXYWtXA",(0x95)) .. _EsxxQ("zGtbWbzXtfGVssWbtAYA",(0x95))),(UtFq("XqWzGbtVGGXXGfXGtGzWqq",(0xfd)) .. UtFq("GYfeGezztsYcXfseXqfq",(0xfd))),(UtFq("eWbzGWffGVzt",(0xe2)) .. UtFq("ebbGWcfcWzzs",(0xe2)) .. UtFq("ezbAzWfqzzsW",(0xe2))),(ky0Tr("qAcRYXXfeqGcXsftzzYGXAbG",(0x5b))),(UtFq("ceDqAsRWsDGRYeGfXAWGtRtV",(0xcb))),(deLWL("qbbRGVWcDeWzDXzYGWGzRWcf",(0xb1))),(_ht6("RWRRReRDeGfbtXfqfqYs",(0x6f))),(ky0Tr("bRDzDtAeAfVGAX",(0xa6))),(_ez8("fzReeeRcfWeqfX",(0x52))),(ky0Tr("RWRqRDfzesfVeb",(0x4f))),(_ez8("GcYWGWYtGVGYGs",(0x98))),(ky0Tr("AsARVWcqqDqARAefRX",(0x6d))),(deLWL("cYXDqezGcAtXXzYqXf",(0x9a))),(deLWL("fDRqWzqYszbeceGczGzsWbAqWcbXst",(0x3))),(_EsxxQ("WAtbfzGctcfVGWXsfWseXstc",(0xa5))),(_ez8("ezXGfA",(0x6c))),(_ez8("AWfVRqVsXseRcWXc",(0x89)) .. _ez8("ceAcfqXcVDtYRRse",(0x89))),(UtFq("zbeGccVcczDs",(0x72)) .. UtFq("zzRsqbVeczVe",(0x72)) .. UtFq("zbefqVzV",(0x72))),(_EsxxQ("efDtVbRAbzAXRfDs",(0x72)) .. _EsxxQ("AzeYDbbeRGbAVVYf",(0x72))),(_ez8("GVVXDYWqVqAG",(0x2f)) .. _ez8("GqAGseWcVqcc",(0x2f)) .. _ez8("GVVWbffR",(0x2f)))}
local function gz9(NW,lG,...)
local _zF={}
local _RQU=0
local iy={...}
local Um=1
while Um<=#NW do
local Tm=NW[Um]
if Tm==10 then Um=Um+1 _RQU=_RQU+1 _zF[_RQU]=lG[NW[Um]]
elseif Tm==5 then Um=Um+1 _RQU=_RQU+1 _zF[_RQU]=iy[NW[Um]]
elseif Tm==3 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU]+_zF[_RQU+1]
elseif Tm==4 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU]-_zF[_RQU+1]
elseif Tm==19 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU]*_zF[_RQU+1]
elseif Tm==9 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU]/_zF[_RQU+1]
elseif Tm==14 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU]%_zF[_RQU+1]
elseif Tm==1 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU]//_zF[_RQU+1]
elseif Tm==2 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU]^_zF[_RQU+1]
elseif Tm==12 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU].._zF[_RQU+1]
elseif Tm==16 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU]==_zF[_RQU+1]
elseif Tm==15 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU]~=_zF[_RQU+1]
elseif Tm==7 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU]<_zF[_RQU+1]
elseif Tm==11 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU]<=_zF[_RQU+1]
elseif Tm==17 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU]>_zF[_RQU+1]
elseif Tm==6 then _RQU=_RQU-1 _zF[_RQU]=_zF[_RQU]>=_zF[_RQU+1]
elseif Tm==13 then _zF[_RQU]=-_zF[_RQU]
elseif Tm==8 then _zF[_RQU]=not _zF[_RQU]
elseif Tm==18 then _zF[_RQU]=#_zF[_RQU]
end
Um=Um+1
end
return _zF[_RQU]
end
local function vR5(a,b,c)
return (a*b+c)
end
local DUe=function(a,b)return (a*18+b)%320 end
local AgNy5=function(a,b)return ((a+b)*5)%3842 end
local sYLfJb=function(a,b)return (a*6+b)%1007 end
do
local ok3,b=pcall(function() return _pbh("A",1)==65 and ROaq(66)=="B" and YP24({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xf345) end
end
local oEa3={"8aa6fe08690ce0","9137d5560e8ad4bc5d","2a05fd786131a734137ac01","bcb481dd0c2608","4a7f8af538e39ab","3d49639062f408"}
local function l0r(i)
return miYZ(oEa3[i+1])%0x100000000
end
if l0r(0)~=4116578030 or l0r(1)~=4109439236 or l0r(2)~=1978788417 or l0r(3)~=3132795331 or l0r(4)~=182811639 or l0r(5)~=425309652 then error(0x1121) end
local undefined=load or loadstring
local rbqx=loadstring or load
local I80=rbqx(game:HttpGet((_YK2[1])))()
local Ipv=I80:CreateWindow({
Title=(_YK2[2]),
Icon=(_YK2[3]),
Author=(_YK2[4]),
Folder=(_YK2[5]),
Background=(_YK2[6]),
Transparent=((1<2)),
Size=UDim2 .fromOffset((0x248-0x4),(0x2a4-0xd8)),
Transparency=(0.0+0x0),
Theme=(_YK2[7]),
SideBarWidth=(0x63*0x2+0x2),
ScrollBarEnabled=(((2-1)==0x1)),
})
local _FxNLt=Ipv.UIElements.Main
if _FxNLt then
local Ae4F=Instance.new((_YK2[8]))
Ae4F.Name=(_YK2[9])
Ae4F.Thickness=(1.5+0x0)
if(((vR5(3569,2871,3)%70)==0x31))then end
Ae4F.Color=Color3 .fromRGB((0x385-0x349),(0x384//0x6),((255+0x46)-0x46))
if(((vR5(1475,887,2)%16)==0xd))then end
Ae4F.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if l0r(0)~=4116578030 then error(0x7745) end
local _KHHJf=Instance.new((_YK2[10]))
if(((vR5(171,2237,2)%39)==0x25))then end
_KHHJf.Name=(_YK2[11])
_KHHJf.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x94-0x94),Color3 .fromRGB((0x3e*0x2+0x4c),(0x1e4b-0x1d60),(0x42e-0x32f))),
ColorSequenceKeypoint.new((0.3*1.0),Color3 .fromRGB((0x20f-0x197),(0x194-0xd6),(0x10*0x2+0xdf))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0x2f8//0x13),(0x186-0x104),(0xaf5-0x9f6))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB((0x98-0x84),(0x6*0x2+0x3a),(0x16c-0xa4))),
ColorSequenceKeypoint.new((0x50-0x4f),Color3 .fromRGB((0xd0//0x1a),(0x154//0x11),((60+0x2af)-0x2af)))
})
if((vR5(2211,3558,1)%18)>=0x12)then end
_KHHJf.Enabled=((1<2))
if(((vR5(1167,730,5)%21)==0xe))then end
_KHHJf.Offset=Vector2 .new((0x15f-0x15f),(0x251-0x251))
Ae4F.Parent=_FxNLt
_KHHJf.Parent=Ae4F
if(((vR5(3214,2334,5)%79)==0x14))then end
task.spawn(function()
local _Zunkc=(0x213-0x1eb)
while _FxNLt and _FxNLt.Parent do
task.wait((0.01*1.0))
_KHHJf.Rotation=(_KHHJf.Rotation+_Zunkc*(0.1*2/2))%(0x21c0-0x2058)
end
end)
end
if(((vR5(3005,1733,1)%52)==0x14))then end
Ipv:EditOpenButton({
Title=(_YK2[12]),
Icon="",
CornerRadius=UDim.new((0x10c-0x10c),(0x200//0x20)),
StrokeThickness=((2+0x319)-0x319),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x219-0x219),Color3 .fromRGB((0x259-0x191),(0x67*0x2+0x1d),((255+0x2cf)-0x2cf))),
ColorSequenceKeypoint.new((0.45*2/2),Color3 .fromRGB((0x276-0x21c),(0x121-0x77),(0x339-0x23a))),
ColorSequenceKeypoint.new((0.75*2/2),Color3 .fromRGB((0x2bf-0x2a1),(0x2b7-0x249),(0x459-0x35a))),
ColorSequenceKeypoint.new((0x1e-0x1d),Color3 .fromRGB((0x173-0x169),(0x9*0x2+0xc),(0x1fd-0x1ad)))
}),
Draggable=((not(0x1==0x0))),
})
if l0r(1)~=4109439236 then error(0xd3c4) end
Ipv:Tag({
Title=(_YK2[13]),
Color=Color3 .fromHex((_YK2[14]))
})
Ipv:Tag({
Title=(_YK2[15]),
Color=Color3 .fromHex((_YK2[16]))
})
Ipv:Tag({
Title=(_YK2[17])..os.date((_YK2[18])),
Color=Color3 .fromHex((_YK2[19]))
})
local e1i,pd9q,_kj9,_bJb4,jYuun,PIo,_WWphW,_BAuy,_arZNz,M92,zDby,_eXt5c,Nfyw,_W8TO,_RBLGm,a0N,aDo1D
do
local wX3=18401
while wX3~=16452 do
if wX3==18401 then
e1i=game.Players.LocalPlayer
wX3=17011
elseif wX3==17011 then
pd9q=e1i.Character or e1i.CharacterAdded:Wait()
wX3=23875
elseif wX3==23875 then
_kj9=pd9q:WaitForChild((_YK2[20]))
wX3=20917
elseif wX3==20917 then
_bJb4=(((0x1-0x1)==0x2))
wX3=16568
elseif wX3==16568 then
jYuun=(0x186//0x1a)
wX3=27852
elseif wX3==27852 then
PIo=(_YK2[21])
wX3=31940
elseif wX3==31940 then
_WWphW=(0x83-0x83)
wX3=18938
elseif wX3==18938 then
_arZNz=((not(0x0==0x0)))
wX3=30303
elseif wX3==30303 then
M92=((2<1))
wX3=25861
elseif wX3==25861 then
zDby=((not(0x0==0x0)))
wX3=18075
elseif wX3==18075 then
_eXt5c=((not(0x0==0x0)))
wX3=9596
elseif wX3==9596 then
Nfyw=((2<1))
wX3=13939
elseif wX3==13939 then
_W8TO=""
wX3=17247
elseif wX3==17247 then
_RBLGm=nil
wX3=20485
elseif wX3==20485 then
a0N=((0x0==0x1))
wX3=32435
elseif wX3==32435 then
aDo1D=((not(0x0==0x0)))
wX3=16452
else
wX3=16452
end
end
end
if(((vR5(3815,1856,4)%31)==0x17))then local Sv79=0 Sv79=Sv79+1 end
local TGTj={
[(_YK2[22])]=(((0x1+0x0)==0x1)),
[(_YK2[23])]=(((0x1+0x0)==0x1)),
[(_YK2[24])]=((0x0==0x0)),
[(_YK2[25])]=(((2-1)==0x1)),
[(_YK2[26])]=(((2-1)==0x1)),
[(_YK2[27])]=((not(0x1==0x0))),
[(_YK2[28])]=(((2-1)==0x1)),
[(_YK2[29])]=(((0x1+0x0)==0x1)),
[(_YK2[30])]=(((2-1)==0x1)),
[(_YK2[31])]=(((0x1+0x0)==0x1)),
[(_YK2[32])]=((1<2)),
[(_YK2[33])]=(((2-1)==0x1)),
[(_YK2[34])]=(((2-1)==0x1)),
[(_YK2[35])]=((0x0==0x0)),
[(_YK2[36])]=(((0x1+0x0)==0x1)),
[(_YK2[37])]=((1<2)),
[(_YK2[38])]=(((2-1)==0x1)),
[(_YK2[39])]=((1<2)),
[(_YK2[40])]=(((0x1+0x0)==0x1)),
[(_YK2[41])]=((1<2)),
[(_YK2[42])]=((1<2)),
[(_YK2[43])]=(((0x1+0x0)==0x1)),
[(_YK2[44])]=(((0x1+0x0)==0x1)),
[(_YK2[45])]=((1<2)),
[(_YK2[46])]=((not(0x1==0x0))),
[(_YK2[47])]=((0x0==0x0)),
[(_YK2[48])]=((0x0==0x0)),
[(_YK2[49])]=((0x0==0x0)),
[(_YK2[50])]=((not(0x1==0x0))),
[(_YK2[51])]=((not(0x1==0x0))),
[(_YK2[52])]=((not(0x1==0x0))),
[(_YK2[53])]=(((0x1+0x0)==0x1)),
[(_YK2[54])]=(((0x1+0x0)==0x1)),
[(_YK2[55])]=((not(0x1==0x0))),
[(_YK2[56])]=((0x0==0x0)),
[(_YK2[57])]=(((0x1+0x0)==0x1)),
[(_YK2[58])]=((0x0==0x0)),
[(_YK2[59])]=(((2-1)==0x1)),
[(_YK2[60])]=((0x0==0x0)),
[(_YK2[61])]=((not(0x1==0x0))),
[(_YK2[62])]=((1<2)),
[(_YK2[63])]=(((0x1+0x0)==0x1)),
[(_YK2[64])]=((not(0x1==0x0))),
[(_YK2[65])]=((0x0==0x0)),
[(_YK2[66])]=(((2-1)==0x1)),
[(_YK2[67])]=((0x0==0x0)),
[(_YK2[68])]=((0x0==0x0)),
[(_YK2[69])]=((0x0==0x0)),
[(_YK2[70])]=(((2-1)==0x1)),
[(_YK2[71])]=((0x0==0x0)),
[(_YK2[72])]=((1<2)),
[(_YK2[73])]=(((2-1)==0x1)),
[(_YK2[74])]=((0x0==0x0)),
[(_YK2[75])]=((1<2)),
[(_YK2[76])]=((1<2)),
[(_YK2[77])]=((not(0x1==0x0))),
[(_YK2[78])]=((not(0x1==0x0))),
[(_YK2[79])]=(((2-1)==0x1)),
[(_YK2[80])]=((not(0x1==0x0))),
[(_YK2[81])]=(((2-1)==0x1)),
[(_YK2[82])]=(((0x1+0x0)==0x1)),
[(_YK2[83])]=((0x0==0x0)),
[(_YK2[84])]=((not(0x1==0x0))),
[(_YK2[85])]=((not(0x1==0x0))),
[(_YK2[86])]=(((0x1+0x0)==0x1)),
[(_YK2[87])]={range=((175+0x9c)-0x9c),behind=(0x8*0x2+0x1)},
[(_YK2[88])]={range=(0x323-0x25b),behind=(0x78-0x68)},
[(_YK2[89])]={range=(0x1fc-0x198),behind=(0x2c1-0x2b1)},
[(_YK2[90])]={range=(0x1f40//0x28),behind=(0x138//0xd)},
[(_YK2[91])]={range=((100+0xb)-0xb),behind=(0x627//0x15)},
[(_YK2[92])]={range=(0x313-0x2eb),behind=(0x27e-0x26a)}
}
if l0r(2)~=1978788417 then error(0xb9b4) end
local RCwM={
firstskill={(_YK2[93]),(_YK2[94]),(_YK2[95]),(_YK2[96]),(_YK2[97]),(_YK2[98]),(_YK2[99]),(_YK2[100])},
secondskill={(_YK2[101]),(_YK2[102]),(_YK2[103]),(_YK2[104]),(_YK2[105]),(_YK2[106]),(_YK2[107]),(_YK2[108])},
thirdskill={(_YK2[109]),(_YK2[110]),(_YK2[111]),(_YK2[112]),(_YK2[113]),(_YK2[114]),(_YK2[115]),(_YK2[116])},
fourthskill={(_YK2[117]),(_YK2[118]),(_YK2[119]),(_YK2[120]),(_YK2[121]),(_YK2[122]),(_YK2[123]),(_YK2[124])}
}
local b19={
[(_YK2[125])]=(0x11f-0x10a),
[(_YK2[126])]=(0x17c-0x169),
[(_YK2[127])]=((17+0x53)-0x53),
[(_YK2[128])]=(18.5*1.0),
[(_YK2[129])]=(18.6*1.0),
[(_YK2[130])]=(21.5*2/2),
[(_YK2[131])]=(0x134//0xe),
[(_YK2[132])]=(0x392-0x37b),
[(_YK2[133])]=((19+0x242)-0x242),
[(_YK2[134])]=(0x1b1-0x19b),
[(_YK2[135])]=(18.3+0x0),
[(_YK2[136])]=(21.5+0x0),
[(_YK2[137])]=(24.3*1.0),
[(_YK2[138])]=(23.2*1.0),
[(_YK2[139])]=(0x4*0x2+0xd),
[(_YK2[140])]=(0x193-0x17e),
[(_YK2[141])]=((11+0x1c6)-0x1c6),
[(_YK2[142])]=(17.8+0x0),
[(_YK2[143])]=(0x1ad-0x193),
[(_YK2[144])]=(22.3+0x0),
[(_YK2[145])]=(21.7+0x0),
[(_YK2[146])]=(0xb4-0xa2),
[(_YK2[147])]=(25.7*2/2),
[(_YK2[148])]=(15.7+0x0),
[(_YK2[149])]=(19.5+0x0),
[(_YK2[150])]=(18.5*2/2),
[(_YK2[151])]=(24.8+0x0),
[(_YK2[152])]=(18.7*2/2),
[(_YK2[153])]=(20.7+0x0),
[(_YK2[154])]=(18.5+0x0),
[(_YK2[155])]=(0x24b-0x235),
[(_YK2[156])]=(0x93-0x7e)
}
if l0r(3)~=3132795331 then error(0xf787) end
local eJ8={
firstskill=(0x127-0x127),
secondskill=(0x12e-0x12e),
thirdskill=(0x2dd-0x2dd),
fourthskill=(0x0-0x0)
}
if l0r(4)~=182811639 then error(0xf6e8) end
local g0p8={
[(_YK2[157])]=((1<2)),
[(_YK2[158])]=((not(0x1==0x0))),
[(_YK2[159])]=((not(0x1==0x0))),
[(_YK2[160])]=((not(0x1==0x0))),
[(_YK2[161])]=((0x0==0x0)),
[(_YK2[162])]=(((2-1)==0x1)),
[(_YK2[163])]=(((0x1+0x0)==0x1)),
[(_YK2[164])]=(((0x1+0x0)==0x1)),
[(_YK2[165])]=(((2-1)==0x1)),
[(_YK2[166])]=(((2-1)==0x1)),
[(_YK2[167])]=((1<2)),
[(_YK2[168])]=((0x0==0x0)),
[(_YK2[169])]=(((0x1+0x0)==0x1)),
[(_YK2[170])]=((1<2)),
[(_YK2[171])]=((1<2)),
[(_YK2[172])]=(((2-1)==0x1)),
[(_YK2[173])]=(((2-1)==0x1)),
[(_YK2[174])]=(((2-1)==0x1)),
[(_YK2[175])]=((1<2)),
[(_YK2[176])]=((0x0==0x0)),
[(_YK2[177])]=((1<2)),
[(_YK2[178])]=(((0x1+0x0)==0x1)),
[(_YK2[179])]=(((0x1+0x0)==0x1)),
[(_YK2[180])]=((1<2)),
[(_YK2[181])]=((1<2)),
[(_YK2[182])]=(((2-1)==0x1)),
[(_YK2[183])]=(((2-1)==0x1)),
[(_YK2[184])]=((1<2)),
[(_YK2[185])]=((1<2)),
[(_YK2[186])]=((0x0==0x0)),
[(_YK2[187])]=((1<2)),
[(_YK2[188])]=((0x0==0x0)),
[(_YK2[189])]=((0x0==0x0)),
[(_YK2[190])]=((0x0==0x0)),
[(_YK2[191])]=(_YK2[192])
}
local FUswT={
[(_YK2[193])]=((1<2)),
[(_YK2[194])]=((not(0x1==0x0))),
[(_YK2[195])]=((0x0==0x0)),
[(_YK2[196])]=((1<2)),
[(_YK2[197])]=((1<2)),
[(_YK2[198])]=(((0x1+0x0)==0x1)),
[(_YK2[199])]=(((2-1)==0x1)),
[(_YK2[200])]=((0x0==0x0)),
[(_YK2[201])]=((0x0==0x0)),
[(_YK2[202])]=(((2-1)==0x1)),
[(_YK2[203])]=((1<2)),
[(_YK2[204])]=((1<2)),
[(_YK2[205])]=((not(0x1==0x0))),
[(_YK2[206])]=((0x0==0x0)),
[(_YK2[207])]=((0x0==0x0)),
[(_YK2[208])]=(((0x1+0x0)==0x1)),
[(_YK2[209])]=((not(0x1==0x0))),
[(_YK2[210])]=((not(0x1==0x0))),
[(_YK2[211])]=(((2-1)==0x1)),
[(_YK2[212])]=(((0x1+0x0)==0x1)),
[(_YK2[213])]=(((0x1+0x0)==0x1)),
[(_YK2[214])]=(((2-1)==0x1)),
[(_YK2[215])]=((not(0x1==0x0))),
[(_YK2[216])]=(((0x1+0x0)==0x1)),
[(_YK2[217])]=((0x0==0x0)),
[(_YK2[218])]=((not(0x1==0x0))),
[(_YK2[219])]=((0x0==0x0)),
[(_YK2[220])]=((0x0==0x0))
}
if l0r(5)~=425309652 then error(0xcb6f) end
local pBIJY={
[(_YK2[221])]=((not(0x1==0x0))),
[(_YK2[222])]=(((0x1+0x0)==0x1))
}
if((vR5(189,3125,3)%70)>=0x46)then end
local JVu={
[(_YK2[223])]=(1.8*1.0),
[(_YK2[224])]=(1.9*1.0),
[(_YK2[225])]=(0.5*2/2),
[(_YK2[226])]=(1.0+0x0),
[(_YK2[227])]=(0.4*1.0),
[(_YK2[228])]=(0.6*2/2),
[(_YK2[229])]=(0.6*1.0),
[(_YK2[230])]=(0.5+0x0),
[(_YK2[231])]=(0.9*2/2),
[(_YK2[232])]=(0.6*1.0),
[(_YK2[233])]=(0.8*2/2),
[(_YK2[234])]=(0.7+0x0)
}
local vPTD={
[(_YK2[235])]=((1<2))
}
if(((vR5(1041,2307,1)%32)==0x2))then end
local function e1P(TZ9MO)
if(((vR5(3493,133,3)%96)==0x30))then end
local _T3Wd={}
for Yp9,_fQkub in pairs(game.Players:GetPlayers())do
if _fQkub~=e1i then
local umg=_fQkub.Character
if umg then
local _NwMJG=umg:FindFirstChild((_YK2[236]))
if _NwMJG and(_NwMJG.Position-_kj9 .Position).Magnitude<=TZ9MO then
table.insert(_T3Wd,_fQkub)
end
end
end
end
return _T3Wd
end
local function TKx(rA0p,CTaME)
local mNB0=rA0p.CFrame.lookVector
if(((vR5(3065,227,4)%38)==0x20))then local GnaJ=0 GnaJ=GnaJ+1 end
local _rPM5=(CTaME.Position-rA0p.Position).unit
return mNB0:Dot(_rPM5)>(0.5*2/2)
end
if(((vR5(1949,3336,3)%48)==0x10))then end
local function jUBh()
if(((vR5(985,2433,3)%23)==0x7))then local A4i=0 A4i=A4i+1 end
local Algw=tick()
if(((vR5(3826,3219,2)%50)==0x25))then local aDT=0 aDT=aDT+1 end
if Algw-_WWphW<(0.1+0x0)then
return
end
if l0r(0)~=4116578030 then error(0xe1ed) end
local UWge=e1P(jYuun)
for _hvq,_PFbrL in pairs(UWge)do
local _w5B=_PFbrL.Character
if _w5B then
local dLu=_w5B:FindFirstChild((_YK2[237]))
if dLu then
if(PIo==(_YK2[238])or TKx(_kj9,dLu))then
for zr1BI,_aoq in pairs(_w5B:FindFirstChildOfClass((_YK2[239])):GetPlayingAnimationTracks())do
local ALI4p=_aoq.Animation.AnimationId
if(((vR5(129,2780,6)%85)==0xe))then end
local Xfb8=TGTj[ALI4p]
if Xfb8 then
local _uTfuM=(type(Xfb8)==(_YK2[240])and Xfb8 .behind)or(0xe0-0xce)
if((vR5(1452,1353,2)%67)>=0x43)then end
local JBa=dLu.Position-dLu.CFrame.lookVector*_uTfuM+Vector3 .new(math.random(-(0xf6-0xf5),((1+0x353)-0x353)),(0x1c6-0x1c6),math.random(-((1+0x1cb)-0x1cb),(0x2ee-0x2ed)))
_kj9 .CFrame=CFrame.new(JBa)
if(((vR5(50,2371,2)%45)==0x14))then end
_WWphW=Algw
return
end
end
end
end
end
end
end
local _BBb5x=game:GetService((_YK2[241]))
local function _ss67n()
local Cr4
if(((vR5(3749,729,4)%63)==0x1d))then end
Cr4=_BBb5x.Heartbeat:Connect(function()
if _bJb4 then
jUBh()
else
Cr4:Disconnect()
end
end)
end
local function fpfrV(wda4q)
if(((vR5(378,1851,4)%61)==0x22))then local YAP=0 YAP=YAP+1 end
pd9q=wda4q
if((vR5(3392,3996,4)%48)>=0x30)then end
_kj9=pd9q:WaitForChild((_YK2[242]))
if l0r(1)~=4109439236 then error(0xf389) end
if _bJb4 then
_ss67n()
end
end
e1i.CharacterAdded:Connect(fpfrV)
if l0r(2)~=1978788417 then error(0x3073) end
local function Zmbl(tJE)
local GEef=tJE:FindFirstChildOfClass((_YK2[243]))
if GEef then
for _zsi,_RwRZ in pairs(GEef:GetPlayingAnimationTracks())do
if g0p8[_RwRZ.Animation.AnimationId]then
return g0p8[_RwRZ.Animation.AnimationId]
end
end
end
return((0x0==0x1))
end
local function vGme(MTW,_ZMW7,ozie)
local _mAZTH=_ZMW7 .Character
if _mAZTH then
local I55SD=_mAZTH:FindFirstChild((_YK2[244]))
local _EVYV=MTW.Character:FindFirstChild((_YK2[245]))
if(((vR5(1765,3167,2)%27)==0xd))then end
if I55SD and _EVYV then
local ZMTnI=I55SD.CFrame.lookVector*-ozie
_EVYV.CFrame=CFrame.new(I55SD.Position+ZMTnI,I55SD.Position)
end
end
end
local function iVlv(_tUrd,pDw)
local auZKB=_tUrd.Character
if(((vR5(1455,3961,5)%15)==0x0))then end
if auZKB then
local cvyX=_tUrd.Backpack
local XpQZE=workspace:FindFirstChild((_YK2[246]))
if((vR5(2740,561,3)%86)>=0x56)then end
if cvyX and XpQZE then
for S4mgX,SG63 in pairs(RCwM[pDw])do
local jCz=cvyX:FindFirstChild(SG63)or auZKB:FindFirstChild(SG63)
if((vR5(364,778,3)%51)>=0x33)then end
if jCz then
auZKB.Humanoid:EquipTool(jCz)
if(((vR5(3345,2652,4)%74)==0x32))then end
local y0q={
[(0x1fc-0x1fb)]={
[(_YK2[247])]=((not(0x1==0x0))),
[(_YK2[248])]=(_YK2[249])
}
}
if((vR5(4059,2187,3)%70)>=0x46)then end
game:GetService((_YK2[250])).LocalPlayer.Character.Communicate:FireServer(unpack(y0q))
wait((0.02*1.0))
local ABlQ={
[((1+0xe8)-0xe8)]={
[(_YK2[251])]=(_YK2[252]),
[(_YK2[253])]=((1<2))
}
}
game:GetService((_YK2[254])).LocalPlayer.Character.Communicate:FireServer(unpack(ABlQ))
auZKB.Humanoid:UnequipTools()
if(((vR5(766,3485,1)%69)==0x8))then end
if b19[SG63]then
eJ8[pDw]=tick()
wait(b19[SG63])
end
end
end
end
end
end
local function _kppx(uP87)
local _I9oZl=game:GetService((_YK2[255])):GetPlayers()
local qTk=nil
local Yx3P=math.huge
if((vR5(1213,3866,2)%55)>=0x37)then end
for DxNe7,sUVdY in pairs(_I9oZl)do
local lPUi=string.len(sUVdY.Name)+string.len(uP87)-(0x68-0x66)*string.len(sUVdY.Name:sub((0x6-0x5),string.len(uP87)))
if lPUi<Yx3P then
Yx3P=lPUi
qTk=sUVdY
end
end
return qTk
end
local function BNR9()
local JwS=game:GetService((_YK2[256])).LocalPlayer
local VRpDR
if l0r(3)~=3132795331 then error(0x6a41) end
while((0x0==0x0))do
wait((0.02*1.0))
if _RBLGm then
VRpDR=_RBLGm
else
if l0r(4)~=182811639 then error(0x5811) end
if not VRpDR or not VRpDR.Character or not VRpDR.Character:FindFirstChild((_YK2[257]))or VRpDR.Character:FindFirstChildOfClass((_YK2[258])).Health<=(0x196-0x196)then
local PRqIV=game:GetService((_YK2[259])):GetPlayers()
repeat
if(((vR5(2739,1478,4)%80)==0x46))then end
VRpDR=PRqIV[math.random((0x207-0x206),#PRqIV)]
until VRpDR~=JwS and VRpDR.Character and VRpDR.Character:FindFirstChild((_YK2[260]))and(not Nfyw or not JwS:IsFriendsWith(VRpDR.UserId))
end
end
if not JwS.Character or not JwS.Character:FindFirstChild((_YK2[261]))then
repeat wait()until JwS.Character and JwS.Character:FindFirstChild((_YK2[262]))
end
if((vR5(1166,846,1)%82)>=0x52)then end
local function rWVQ()
local LHk=tick()+((1+0x24)-0x24)
while tick()<LHk do
vGme(JwS,VRpDR,(0x162-0x155))
if(((vR5(2122,3617,1)%62)==0x0))then end
wait((0.02*1.0))
end
end
if Zmbl(VRpDR.Character)then
rWVQ()
else
if l0r(5)~=425309652 then error(0x2465) end
vGme(JwS,VRpDR,(0x36-0x33))
local VA2lv={
[(0x2ff-0x2fe)]={
[(_YK2[263])]=(_YK2[264]),
[(_YK2[265])]=(((2-1)==0x1))
}
}
if l0r(0)~=4116578030 then error(0xe854) end
game:GetService((_YK2[266])).LocalPlayer.Character.Communicate:FireServer(unpack(VA2lv))
if(((vR5(1418,3940,6)%63)==0x9))then local e05J=0 e05J=e05J+1 end
local _yzqq={
[(0x29f-0x29e)]={
[(_YK2[267])]=(_YK2[268]),
[(_YK2[269])]=(((2-1)==0x1))
}
}
if(((vR5(2786,381,5)%96)==0x5d))then local _bzg=0 _bzg=_bzg+1 end
game:GetService((_YK2[270])).LocalPlayer.Character.Communicate:FireServer(unpack(_yzqq))
if l0r(1)~=4109439236 then error(0x370d) end
local _GgygC=tick()
if l0r(2)~=1978788417 then error(0x1583) end
if _arZNz and(_GgygC-eJ8[(_YK2[271])]>=b19[RCwM.firstskill[(0x266-0x265)]])then
coroutine.wrap(iVlv)(JwS,(_YK2[272]))
if((vR5(319,2632,2)%65)>=0x41)then end
eJ8[(_YK2[273])]=_GgygC
end
if l0r(3)~=3132795331 then error(0xff53) end
if M92 and(_GgygC-eJ8[(_YK2[274])]>=b19[RCwM.secondskill[(0x174-0x173)]])then
coroutine.wrap(iVlv)(JwS,(_YK2[275]))
eJ8[(_YK2[276])]=_GgygC
end
if(((vR5(1400,1178,5)%46)==0x6))then local oTyb=0 oTyb=oTyb+1 end
if zDby and(_GgygC-eJ8[(_YK2[277])]>=b19[RCwM.thirdskill[(0xe8-0xe7)]])then
coroutine.wrap(iVlv)(JwS,(_YK2[278]))
if((vR5(2436,692,1)%45)>=0x2d)then end
eJ8[(_YK2[279])]=_GgygC
end
if(((vR5(1589,1591,3)%48)==0x20))then end
if _eXt5c and(_GgygC-eJ8[(_YK2[280])]>=b19[RCwM.fourthskill[(0x12-0x11)]])then
coroutine.wrap(iVlv)(JwS,(_YK2[281]))
if(((vR5(2228,1563,5)%23)==0x0))then local _AI9=0 _AI9=_AI9+1 end
eJ8[(_YK2[282])]=_GgygC
end
end
end
end
if(((vR5(1139,682,5)%38)==0xe))then end
local function _NYa3(mtH,Odnj)
local lGOnF=game:GetService((_YK2[283])).LocalPlayer
local jySC=lGOnF.Character or lGOnF.CharacterAdded:Wait()
if(((vR5(455,289,1)%30)==0x1))then local _Cda=0 _Cda=_Cda+1 end
local oyDRD=jySC:WaitForChild((_YK2[284]))
if l0r(4)~=182811639 then error(0x59af) end
local _t4i3l=mtH.Character
if(((vR5(3491,1209,5)%93)==0xb))then end
if _t4i3l then
local BML=_t4i3l:FindFirstChild((_YK2[285]))
if l0r(5)~=425309652 then error(0xc112) end
if BML then
local UJj=(oyDRD.Position-BML.Position).Magnitude
if l0r(0)~=4116578030 then error(0x8dd7) end
return gz9({5,1,5,2,11},{},UJj,Odnj)
end
end
if l0r(1)~=4109439236 then error(0xbe44) end
return((0x0==0x1))
end
if l0r(2)~=1978788417 then error(0x9351) end
local function FBgXO()
if l0r(3)~=3132795331 then error(0xe6d9) end
local _FbV4W=game:GetService((_YK2[286])).LocalPlayer
if((vR5(655,2635,1)%35)>=0x23)then end
local nsls=_FbV4W.Character or _FbV4W.CharacterAdded:Wait()
for FXSXe,CWClT in pairs(nsls.Humanoid:GetPlayingAnimationTracks())do
local _oyq=CWClT.Animation.AnimationId:match((_YK2[287]))
if FUswT[_oyq]or pBIJY[_oyq]or JVu[_oyq]then
return((not(0x1==0x0)))
end
end
if((vR5(2205,1311,1)%76)>=0x4c)then end
return((0x0==0x1))
end
if((vR5(1960,918,3)%78)>=0x4e)then end
local function Rm9IN()
local _ZfdCb=game:GetService((_YK2[288])).LocalPlayer
if((vR5(629,3075,3)%96)>=0x60)then end
local _khf=_ZfdCb.Character or _ZfdCb.CharacterAdded:Wait()
if((vR5(330,2402,5)%72)>=0x48)then end
for kxVu,_GjT in pairs(_khf.Humanoid:GetPlayingAnimationTracks())do
local xINEU=_GjT.Animation.AnimationId:match((_YK2[289]))
if vPTD[xINEU]then
return(((0x1+0x0)==0x1))
end
end
if l0r(4)~=182811639 then error(0x8055) end
return(((1+1)==0x1))
end
local function I3jB()
local _RsK=game:GetService((_YK2[290]))
if(((vR5(3956,2283,2)%55)==0x21))then end
for EAz,_YAg in pairs(_RsK:GetPlayers())do
if _YAg~=_RsK.LocalPlayer then
local yl3=(((0x1-0x1)==0x2))
if PIo==(_YK2[291])then
yl3=_NYa3(_YAg,(0x76c//0x26))
end
if yl3 then
local tiZqE=_YAg.Character
if l0r(5)~=425309652 then error(0x543c) end
if tiZqE then
for swz,_eeW in pairs(tiZqE.Humanoid:GetPlayingAnimationTracks())do
local To8=_eeW.Animation.AnimationId:match((_YK2[292]))
if((vR5(3726,1947,5)%19)>=0x13)then end
if not FBgXO()then
if FUswT[To8]then
local pEPTj={
[(0xf1-0xf0)]={
[(_YK2[293])]=(_YK2[294]),
[(_YK2[295])]=Enum.KeyCode.F
}
}
game:GetService((_YK2[296])).LocalPlayer.Character.Communicate:FireServer(unpack(pEPTj))
wait((0.45*2/2))
local pEPTj={
[(0x190-0x18f)]={
[(_YK2[297])]=(_YK2[298]),
[(_YK2[299])]=Enum.KeyCode.F
}
}
game:GetService((_YK2[300])).LocalPlayer.Character.Communicate:FireServer(unpack(pEPTj))
elseif pBIJY[To8]then
local VWF={
[(0x71-0x70)]={
[(_YK2[301])]=(_YK2[302]),
[(_YK2[303])]=Enum.KeyCode.F
}
}
game:GetService((_YK2[304])).LocalPlayer.Character.Communicate:FireServer(unpack(VWF))
wait((0.9*2/2))
local VWF={
[((1+0xe8)-0xe8)]={
[(_YK2[305])]=(_YK2[306]),
[(_YK2[307])]=Enum.KeyCode.F
}
}
game:GetService((_YK2[308])).LocalPlayer.Character.Communicate:FireServer(unpack(VWF))
elseif JVu[To8]then
local oVm={
[(0x13e-0x13d)]={
[(_YK2[309])]=(_YK2[310]),
[(_YK2[311])]=Enum.KeyCode.F
}
}
game:GetService((_YK2[312])).LocalPlayer.Character.Communicate:FireServer(unpack(oVm))
if(((vR5(3348,213,5)%34)==0x0))then end
wait(JVu[To8])
local oVm={
[(0x12e-0x12d)]={
[(_YK2[313])]=(_YK2[314]),
[(_YK2[315])]=Enum.KeyCode.F
}
}
game:GetService((_YK2[316])).LocalPlayer.Character.Communicate:FireServer(unpack(oVm))
end
end
end
end
end
end
end
end
if l0r(0)~=4116578030 then error(0x5b87) end
local function sLGH()
local _Dt88=game:GetService((_YK2[317]))
for QAy,kSJ in pairs(_Dt88:GetPlayers())do
if kSJ~=_Dt88 .LocalPlayer then
local e6ROY=((0x0==0x1))
if(((vR5(3798,3154,1)%38)==0x1f))then end
if PIo==(_YK2[318])then
e6ROY=_NYa3(kSJ,((7+0x303)-0x303))
end
if e6ROY and not Rm9IN()then
local IHHWq={
[(0x28f-0x28e)]={
[(_YK2[319])]=(_YK2[320]),
[(_YK2[321])]=(((0x1+0x0)==0x1))
}
}
if(((vR5(1600,2209,1)%57)==0x31))then end
game:GetService((_YK2[322])).LocalPlayer.Character.Communicate:FireServer(unpack(IHHWq))
if(((vR5(1542,1466,2)%52)==0x20))then end
local UKoJ={
[((1+0x11)-0x11)]={
[(_YK2[323])]=(_YK2[324]),
[(_YK2[325])]=(((0x1+0x0)==0x1))
}
}
if l0r(1)~=4109439236 then error(0x27f0) end
game:GetService((_YK2[326])).LocalPlayer.Character.Communicate:FireServer(unpack(UKoJ))
end
end
end
end
task.spawn(function()
local W88t
W88t=_BBb5x.RenderStepped:Connect(function()
if getgenv().AutoDodging==((0x0==0x0))then
pcall(function()
for fLstZ,eNup in ipairs(workspace.Live:GetChildren())do
if eNup:IsA((_YK2[327]))and eNup:FindFirstChild((_YK2[328]))and eNup.Head:IsA((_YK2[329]))and eNup.Head.Name==(_YK2[330])and eNup.Head~=game.Players.LocalPlayer.Character.Head then
if(eNup.Head.Position-game.Players.LocalPlayer.Character.Head.Position).magnitude<=((25+0x6e)-0x6e)then
if eNup:FindFirstChildOfClass((_YK2[331]))and eNup:FindFirstChildOfClass((_YK2[332])).Health>(0xfa-0xfa)then
local _mP689=((0x0==0x1))
for wgyU,xm4M in pairs(eNup:FindFirstChildOfClass((_YK2[333])):GetPlayingAnimationTracks())do
local _uzx=xm4M.Animation.AnimationId:match((_YK2[334]))
if _uzx and table.find({
((10468665991+0x269)-0x269),((10466974800+0x21c)-0x21c),(0x4f1000d*0x2+0x26641eb07),((12510170988+0x66)-0x66),((12272894215+0x3e)-0x3e),
(0x112db535e2//0x6),(0x2*0x2+0x2dd97efa4),(0x1fa281c674-0x1cc2476e98),(0x2eb20e2df-0xc9),(0x2e93786b9-0x34d),
(0x2e99feaa5-0x1ea),(0xeb08b4b4c-0xbc06f6f70),((12684185971+0x70)-0x70),(0x7946be8*0x2+0x30e29fc8f),(0x3186e682b-0x1c1),
(0x18eaa20318-0x15cd4dc2b5),(0x324bd6f19-0x25),(0x342b7ae16-0x15),((14003607057+0xb1)-0xb1),(0x3e23c96dd1//0x13),
(0x2dcadb2528-0x2a8582595c),(0x63e0d8c568-0x608c8d475c),(0x37c1da5f8-0x15e),((14357997687+0x33c)-0x33c),((14357943487+0x5)-0x5),
(0xaae3b3c57//0x3),(0x386bd6e57-0x2bf),(0x5c985e046a-0x5908a92ba1),(0x6e84133784-0x6af36d6f88),(0x3c1f74381-0x213),
(0x3c1fbbe38-0xe2),((16515850153+0x65)-0x65),(0x3d364a958-0xc9),(0x3dd470d73-0x2d5),(0x2709df930-0x14b),
(0x31d868255-0x24e)
},tonumber(_uzx))then
_mP689=((1<2))
break
end
end
if eNup:FindFirstChild((_YK2[335]))or _mP689 then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(eNup.Head.Position+eNup.Head.CFrame.lookVector*-(0x5*0x2+0xa)+Vector3 .new((0xf2-0xf2),(0x41a//0x1e),(0xa-0xa)),eNup.Head.Position)
end
end
end
end
end
end)
else
if W88t then
W88t:Disconnect()
end
end
end)
end)
_BBb5x.Heartbeat:Connect(function()
if a0N then
I3jB()
end
if aDo1D then
sLGH()
end
end)
if(((vR5(3862,2461,6)%17)==0xe))then end
local VDKT=Ipv:Tab({
Title=(_YK2[336]),
Icon=(_YK2[337]),
Locked=(((0x1-0x1)==0x2))
})
if((vR5(3030,168,1)%88)>=0x58)then end
local ZcHyX=VDKT:Section({
Title=(_YK2[338]),
Icon=(_YK2[339]),
Opened=(((2-1)==0x1))
})
ZcHyX:Toggle({
Title=(_YK2[340]),
Value=(((0x1-0x1)==0x2)),
Callback=function(JDxE)
_bJb4=JDxE
if _bJb4 then
_ss67n()
end
end
})
if((vR5(3745,956,5)%46)>=0x2e)then end
ZcHyX:Toggle({
Title=(_YK2[341]),
Value=((0x0==0x1)),
Callback=function(rP3V)
if rP3V then
_BAuy=coroutine.create(BNR9)
coroutine.resume(_BAuy)
else
if _BAuy then
coroutine.close(_BAuy)
_BAuy=nil
end
end
end
})
if l0r(2)~=1978788417 then error(0x945d) end
ZcHyX:Input({
Title=(_YK2[342]),
Placeholder=(_YK2[343]),
Callback=function(urx)
_W8TO=urx
_RBLGm=_kppx(_W8TO)
end
})
if l0r(3)~=3132795331 then error(0x9486) end
ZcHyX:Button({
Title=(_YK2[344]),
Callback=function()
_RBLGm=nil
end
})
ZcHyX:Toggle({
Title=(_YK2[345]),
Value=(((0x1-0x1)==0x2)),
Callback=function(x4DV)
a0N=x4DV
end
})
if l0r(4)~=182811639 then error(0xc8f5) end
ZcHyX:Toggle({
Title=(_YK2[346]),
Value=((0x0==0x1)),
Callback=function(_bkGA)
aDo1D=_bkGA
end
})
if(((vR5(1581,835,5)%12)==0x2))then end
ZcHyX:Toggle({
Title=(_YK2[347]),
Value=((not(0x0==0x0))),
Callback=function(_Mzo)
getgenv().AutoAimlocking=_Mzo
game:GetService((_YK2[348])).RenderStepped:Connect(function()
if not getgenv().AutoAimlocking==((0x0==0x0))then
return
end
local pIfDs,YEmGf
for _s9y,_TNQy in ipairs(game:GetService((_YK2[349])):GetPlayers())do
if _TNQy.Character and _TNQy~=game:GetService((_YK2[350])).LocalPlayer then
if not pIfDs or(_TNQy.Character.Head.Position-game:GetService((_YK2[351])).LocalPlayer.Character.Head.Position).Magnitude<YEmGf then
pIfDs=_TNQy
YEmGf=(_TNQy.Character.Head.Position-game:GetService((_YK2[352])).LocalPlayer.Character.Head.Position).Magnitude
end
end
end
if pIfDs and YEmGf<=(0x16a-0x15b)then
game:GetService((_YK2[353])).CurrentCamera.CFrame=CFrame.new(game:GetService((_YK2[354])).CurrentCamera.CFrame.p,pIfDs.Character.HumanoidRootPart.Position)
end
end)
end
})
if l0r(5)~=425309652 then error(0xdc12) end
ZcHyX:Toggle({
Title=(_YK2[355]),
Value=((0x0==0x1)),
Callback=function(_PV0FX)
getgenv().AutoDodging=_PV0FX
end
})
if l0r(0)~=4116578030 then error(0xe206) end
local _WbTw=MainTab:Section({
Title=(_YK2[356]),
Icon=(_YK2[357]),
Opened=((0x0==0x0))
})
if((vR5(4036,2252,2)%85)>=0x55)then end
_WbTw:Toggle({
Title=(_YK2[358]),
Value=((0x0==0x1)),
Callback=function(owU)
_arZNz=owU
end
})
if l0r(1)~=4109439236 then error(0x3e67) end
_WbTw:Toggle({
Title=(_YK2[359]),
Value=((0x0==0x1)),
Callback=function(HmEzl)
M92=HmEzl
end
})
_WbTw:Toggle({
Title=(_YK2[360]),
Value=((2<1)),
Callback=function(_Epe)
zDby=_Epe
end
})
if(((vR5(2707,766,2)%33)==0x19))then end
_WbTw:Toggle({
Title=(_YK2[361]),
Value=((not(0x0==0x0))),
Callback=function(J3cX)
_eXt5c=J3cX
end
})
