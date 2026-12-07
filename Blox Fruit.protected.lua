--[[ This file is protected by ylw ]]
local _C55p,oTd,netNk=string.byte,string.char,table.concat
local _pLCN=(function()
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
local function BML(s)
local h=0
for i=1,#s do h=(h*131+_C55p(s,i))%0x100000000 end
return h%0x100000000
end
local _Y3a7w={}
do local t="GfDRcAsVYqXbzWet" for i=1,#t do _Y3a7w[_C55p(t,i)]=i-1 end end
local DwLS2={}
local function WOio(s,k)
local c=DwLS2[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=oTd(_pLCN(_Y3a7w[_C55p(s,i*2-1)]*16+_Y3a7w[_C55p(s,i*2)],(k+i*13)%256)) end
c=netNk(o)
DwLS2[k..":"..s]=c
return c
end
local _iJS={}
local function V8f(s,k)
local c=_iJS[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=oTd((_Y3a7w[_C55p(s,i*2-1)]*16+_Y3a7w[_C55p(s,i*2)]-(k+j*7)%256)%256) end
c=netNk(o)
_iJS[k..":"..s]=c
return c
end
local dGPj={}
local function mw2zn(s,k)
local c=dGPj[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_pLCN(_Y3a7w[_C55p(s,i*2-1)]*16+_Y3a7w[_C55p(s,i*2)],(k*j)%256) o[j]=oTd((t%16)*16+(t-t%16)//16) end
c=netNk(o)
dGPj[k..":"..s]=c
return c
end
local hOuj={}
local function br0fq(s,k)
local c=hOuj[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=oTd((_Y3a7w[_C55p(s,i*2-1)]*16+_Y3a7w[_C55p(s,i*2)]+(k+i*5)%256)%256) end
c=netNk(o)
hOuj[k..":"..s]=c
return c
end
local _E5F={}
local function zoY(s,k)
local c=_E5F[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=oTd(_pLCN(_Y3a7w[_C55p(s,i*2-1)]*16+_Y3a7w[_C55p(s,i*2)],(k*2+i*3)%256)) end
c=netNk(o)
_E5F[k..":"..s]=c
return c
end
local z0B={}
local function awi(s,k)
local c=z0B[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_Y3a7w[_C55p(s,i*2-1)]*16+_Y3a7w[_C55p(s,i*2)] o[j]=oTd((255-((e-(k+j*9)%256))%256)) end
c=netNk(o)
z0B[k..":"..s]=c
return c
end
local kkVhw={(V8f("fYGtztfftctebcXWbfeRWqWsztbz",(0x4d)) .. V8f("fWGWfAGYGDettVeReXeAzbWVzRzY",(0x4d)) .. V8f("eGWqWDffttGAeXWVXsWWWYzAYqzY",(0x4d)) .. V8f("WefbGAtbtYtcbctfWWWAWbqfYYYR",(0x4d)) .. V8f("fzfqGezftXeeWtecqtWVzbbzzf",(0x4d))),(V8f("ctRztzRbRVDzGz",(0xb9))),(br0fq("AzAAcDcX",(0x14))),(mw2zn("XtVDGVseWtGD",(0x24))),(br0fq("XezDzfbqseXDXq",(0x99))),(br0fq("XsXWXYqtqWAtctcXVWVXYGstVVAtDsAsAW",(0xbd)) .. br0fq("XbsYYWqcXRqfqVczcVcDRbVfsbAesVDDsG",(0xbd)) .. br0fq("qtbGsRXfYtYbqRcXVeVssWsbVADzsAAcAV",(0xbd)) .. br0fq("XzsYqWqzYbYzYAVXVXYGYRVAseszAqAVcW",(0xbd)) .. br0fq("stVGsWsAAXAXAqARcXcsRtRqRbDbsYsfAA",(0xbd))),(br0fq("AVstVbst",(0xe8))),(mw2zn("RsYDtetbtVbfzzVq",(0x2c))),(br0fq("GbRGRcftGYDcfWfAGzGf",(0x32))),(WOio("cfsYsqcqDqRfGbGXfDtW",(0x7))),(awi("eXeVeVWXWsWGbsWYbfqYqYbq",(0xf3))),(awi("DWRGsGffGAGGfG",(0x54))),(awi("YtVYRVVVYqfe",(0xfc)) .. awi("VbVXRXstsqft",(0xfc)) .. awi("YYqXRYAeAAfe",(0xfc))),(br0fq("DeczRscDDzRYDD",(0xf0))),(br0fq("fXRtRWcfecGADzDXfqft",(0x23))),(WOio("zfXqbXctAGfRGG",(0xd5))),(zoY("YYzWeGqRtGtfqqfARRsffzRXXbbc",(0xb5))),(V8f("GfbbbztAXsXVzzqf",(0x65))),(V8f("XWXqXDqqYsYGsc",(0x3a))),(V8f("bqqcWVszstzDVzYYXeVVcfqV",(0xab))),(mw2zn("GtseGXWYVXzt",(0x91))),(WOio("RRsYcVfeqbqc",(0xc7))),(zoY("stDcRRVVDeRY",(0x42))),(V8f("teetftWzbXGz",(0x1e))),(mw2zn("AeecAsAbWVcY",(0x36))),(WOio("bseYWWqRRzfbVXffRRDfsqsq",(0x43))),(WOio("WsYYtWbRWztbqbRqGRcGGRGG",(0x23))),(awi("sXADftRtcsGRDbDceXfGRsWG",(0xad))),(V8f("RtAYqcRVfeVtDYcssX",(0x7a))),(WOio("fWXGqqzVbqbcResf",(0xed))),(V8f("WszefVzDXbGD",(0x15))),(br0fq("WbqGqszqssqA",(0x8))),(awi("eAbbVfzfzVAA",(0x36))),(awi("bzbccDYDAWDz",(0x8))),(zoY("RGcWAWRbAbVR",(0xe9))),(br0fq("DVWXWRfVWbzs",(0xba))),(V8f("bGqfWDscVYbX",(0xcd))),(zoY("zfbsXGWAbqqVWzXAqV",(0x92))),(mw2zn("bqbDDefYXAXWbteAbfRXqVsGDe",(0x1b))),(WOio("bsWsWqqfRVGc",(0x43))),(WOio("ttXVXfYWzWbssDsDcc",(0xac)) .. WOio("WAesqeYAqqqDsYVG",(0xac))),(zoY("DfccsYRcsYsWRzAsVe",(0xe2))),(mw2zn("RcbVDYYYqYbebftRcs",(0x52))),(V8f("GsGcezzXqWeXeDzqXVVXzDzGbXVt",(0x37))),(WOio("bXsAsDsXcecXRzVDfDGqGWeetzzc",(0xea))),(mw2zn("DtzGzAVAbXVXRWVDXR",(0xcd))),(mw2zn("XtYfzDbVRDqcbAeA",(0xf1)) .. mw2zn("YXWGRGeDeRbVeGDV",(0xf1)) .. mw2zn("GGYfeRYRectcDA",(0xf1))),(mw2zn("ceDfeXADAqfR",(0x7)) .. mw2zn("VWAVfezRDqff",(0x7)) .. mw2zn("sWfcGXzfGzef",(0x7)) .. mw2zn("YDDqAf",(0x7))),(WOio("AWVeccAGDfRbRqGWAszetf",(0x1)) .. WOio("VWstcWcVRbstGtfefqtftc",(0x1))),(WOio("bGYbVtVVGAVcAeReRccsDGtV",(0xe4)) .. WOio("qeYzstRYsYARczRYRzfcGX",(0xe4))),(WOio("YtXeqzqXDDAzsqccAbDzReVWReGetstG",(0xc1)) .. WOio("XGXtzYbXscDtcYcfARsRGRRsGRfDtV",(0xc1))),(zoY("bcYWYtqfDfctsess",(0x79)) .. zoY("qqWYXtYVVRsAsqVe",(0x79)) .. zoY("WAbVqWWeAAszsDDX",(0x79)) .. zoY("XsqRqDqbVD",(0x79))),(WOio("zszVzRWqXXXDYsqcWWcVVYcX",(0x88))),(zoY("XGqfqRYAzWbsqDYcqcWzbDsWsb",(0xef))),(WOio("VWAeDcRGGffbfqeWbsefWtzebq",(0x21))),(V8f("YtYYVWcqDGssscczDXtWcAcRRWGD",(0xba))),(awi("XWzXVDscAXYA",(0xbe)) .. awi("YVXqzfsbAWsA",(0xbe)) .. awi("YGVVVDqsXtAX",(0xbe))),(V8f("fseXRDRGDXet",(0xa7)) .. V8f("fqeXDYRGfefX",(0xa7)) .. V8f("RzDYRGDRDR",(0xa7))),(V8f("RWffAqAVAffs",(0xce)) .. V8f("cGffctAVcAcf",(0xce)) .. V8f("fYsRctAVcXcX",(0xce)) .. V8f("ARcbfW",(0xce))),(zoY("YeYAYtYRYX",(0xed)) .. zoY("XqYAYVzsXb",(0xed)) .. zoY("bDYeYszsXt",(0xed)) .. zoY("bzqDYezsXc",(0xed)) .. zoY("bYqcYbYqYW",(0xed))),(mw2zn("cbeGsfYWqssXcftXsV",(0x9))),(br0fq("cbVXVcsXfsRVcWAqcttWfXcDRzDe",(0xf1))),(awi("zezGbsef",(0x1a)) .. awi("ztWRWqGD",(0x1a)) .. awi("fWzVbzbe",(0x1a)) .. awi("zWzDbszt",(0x1a)) .. awi("WYzfzDbG",(0x1a))),(WOio("VsRfDARfcbDYezeG",(0x2a)) .. WOio("AsRGRcVeRqfqezts",(0x2a))),(V8f("VscqqfYtYqce",(0x6)) .. V8f("qYszcDYYYsse",(0x6)) .. V8f("XVVWcDYtYVVD",(0x6)) .. V8f("YqVqVD",(0x6))),(mw2zn("VssYzXeDYVfXfzesXstbVtYG",(0x94)) .. mw2zn("fbDeDDeVRbqeVGADtbftzD",(0x94))),(br0fq("DcARcWcRetGWDWDADeDXWftcfsfD",(0x18))),(awi("eDtzXsqYXGbDztVVsqAtYX",(0xc3)) .. awi("zGbAbDqYqYXbztVDsXstsR",(0xc3))),(zoY("VsctcqDtsRfARWDRRtVDfzDzReRRfD",(0x1a))),(V8f("VfbqbVbfVs",(0x2e)) .. V8f("VfbVbAqWVb",(0x2e)) .. V8f("bzXbbVqWYG",(0x2e)) .. V8f("XzXeXX",(0x2e))),(WOio("VVRsDcRDcXDctctGeqzAqY",(0x29)) .. WOio("VADDRbRYcXDVtstYtGzYWW",(0x29))),(awi("tfGsDYWGzDbYeR",(0x1c)) .. awi("tAeseVtzfszfbY",(0x1c)) .. awi("tAeeWXWszcWWGc",(0x1c))),(awi("RRDAfbcs",(0x7f)) .. awi("RsRGcAsV",(0x7f)) .. awi("RRAAVGfb",(0x7f)) .. awi("YDRfDqfD",(0x7f)) .. awi("RbDbDVRz",(0x7f))),(awi("AccqRqRVcG",(0x8b)) .. awi("sXYecfRVft",(0x8b)) .. awi("ceRzcGDYRD",(0x8b)) .. awi("RGRD",(0x8b))),(br0fq("eAfcGeGc",(0x57)) .. br0fq("zceAtbGV",(0x57)) .. br0fq("ffbteVts",(0x57)) .. br0fq("fYGcGzte",(0x57)) .. br0fq("GAGb",(0x57))),(WOio("qeXXYeqXDfAeVcAbAzRsDsRRGV",(0xc0))),(awi("AYAfRWcfDAfWfeRXAAtttftqGb",(0x49))),(br0fq("csAWcWsGcVcttYDVcA",(0x5)) .. br0fq("AbAsAXGVRAcWRWRYRD",(0x5))),(awi("eqWRezfGzGbGXzqXzf",(0xfb))),(br0fq("bbesWYWYzzYGXYzAbRszqcbfXfqW",(0x82))),(V8f("WVWGtsXWbGeD",(0xf5))),(zoY("XtYWqzYsWAbqYtYXsGsVsz",(0x73))),(br0fq("eqttGzGYXtzb",(0x58)) .. br0fq("fVfDtXtVtXXX",(0x58)) .. br0fq("tGGWtWtq",(0x58))),(V8f("zYzfeVqeXfWR",(0xe6))),(awi("YsszsGYbXRctcecVDbDDcz",(0x85))),(V8f("DRfbfqtf",(0xa2)) .. V8f("RDDstezq",(0xa2)) .. V8f("DfDGfsfD",(0xa2)) .. V8f("DWDGDcGX",(0xa2)) .. V8f("fV",(0xa2))),(mw2zn("WXetAGsV",(0xe3)) .. mw2zn("AXbtYDef",(0xe3)) .. mw2zn("YettbGtA",(0xe3)) .. mw2zn("zbDeqGXs",(0xe3))),(zoY("GtRzRDRARDVzGzGffVGWGeGG",(0x25))),(mw2zn("cDWVGYfzDezGWGtqzbttzGAs",(0x23))),(V8f("fcGGGYGGtceezAqfztzVzAqW",(0x4e))),(zoY("bGsfVGVDszVeVsRDAWVWVXVDAAcz",(0xfd))),(V8f("zsfRGfGstzzq",(0x7c)) .. V8f("fYGcGzGcebWG",(0x7c)) .. V8f("fDGYGRecXXtz",(0x7c)) .. V8f("ebXXet",(0x7c))),(V8f("RGVWsbVGssRR",(0xe6)) .. V8f("YDseVsseAARX",(0xe6)) .. V8f("VzVDsWcefcss",(0xe6)) .. V8f("ARfcAq",(0xe6))),(mw2zn("tDGtRsXtVVzz",(0xa8)) .. mw2zn("WVfeeVztcsVz",(0xa8)) .. mw2zn("RsWefszWADRt",(0xa8)) .. mw2zn("zzADse",(0xa8))),(awi("DfGqGfGXfARqWzWezqzRes",(0x24)) .. awi("DVActttstGeAtcfebzbX",(0x24))),(zoY("efWYWYWqzVqs",(0xd2)) .. zoY("eXzbWezcWszc",(0xd2)) .. zoY("WeYXteWbWXWX",(0xd2)) .. zoY("zbYXeb",(0xd2))),(WOio("tcbAXRtXXXqAVD",(0xa6)) .. WOio("zVXAbtXRzVXVsX",(0xa6)) .. WOio("WXXzXftXbW",(0xa6))),(WOio("bGVfVtRessAqRs",(0xea)) .. WOio("YRsfsRsVGbsbDe",(0xea)) .. WOio("qesYVWReVR",(0xea))),(mw2zn("cAqXYVbeDARXqszteVzz",(0xd8)) .. mw2zn("RVVeAsfefARXYsttXsWt",(0xd8))),(br0fq("szqbqAYb",(0xd0)) .. br0fq("cbVAYRYt",(0xd0)) .. br0fq("qGqYqVVW",(0xd0)) .. br0fq("qtYtqGYX",(0xd0))),(WOio("XzYtVRVbGfssAXDRRz",(0xe0))),(V8f("ssAXAqcWcfDVeeRsRcDetR",(0xab))),(V8f("RqYfVtVqRe",(0xf6)) .. V8f("ssRDstsYRe",(0xf6)) .. V8f("RqVVVGVGsD",(0xf6)) .. V8f("YzYsszVYAG",(0xf6))),(V8f("VRcbqRqfYbAG",(0x8)) .. V8f("qYqGsYRWVXVR",(0x8)) .. V8f("YAcbYqqGYcVc",(0x8)) .. V8f("qVqfVVYR",(0x8))),(WOio("RtteezzXqDte",(0x71)) .. WOio("fXetbYefWVzq",(0x71)) .. WOio("fVeVbYeRzGzX",(0x71)) .. WOio("fVttbYtszsWe",(0x71)) .. WOio("GXtY",(0x71))),(mw2zn("GVDtsesAGXfbeDcYAWff",(0x5)) .. mw2zn("GAsXRescDbfbADDYtzVD",(0x5))),(mw2zn("WzVezsXRztAY",(0x4c)) .. mw2zn("DeDbccesWeGX",(0x4c)) .. mw2zn("ttRbDsXRXWce",(0x4c))),(WOio("zVzbWYWGbttYbsYsqeVYsX",(0x8a))),(V8f("tVtcWbXfWeefWbzYzRXXVGbYbsbGVA",(0x2d))),(zoY("YGbfbRXAeWYcbbbtXbbYttbfYGYq",(0x5f))),(mw2zn("tzWsesGbWtWG",(0xc4)) .. mw2zn("YebGfDqXXtWD",(0xc4)) .. mw2zn("cRRVbXzttD",(0xc4))),(zoY("VeRVRfDVsbfW",(0x9e)) .. zoY("cXRDDGRXsbGs",(0x9e)) .. zoY("cXDtDcDs",(0x9e))),(WOio("VWRzDDGzAGRqettsWGWqqeqYXzYGYD",(0x2f))),(V8f("qcsXRWYAYRVWcD",(0xfa)) .. V8f("VsccYbVVVzVGVc",(0xfa)) .. V8f("YDYXVGVXsD",(0xfa))),(br0fq("XDWfzbzf",(0x9a)) .. br0fq("YfXfzRbV",(0x9a)) .. br0fq("zcWGzqbb",(0x9a)) .. br0fq("zcVzqXbe",(0x9a)) .. br0fq("zDWR",(0x9a))),(zoY("WeWVWfzVYbeXzRWAWG",(0x4e)) .. zoY("tGzzYAtzzXzDWeWX",(0x4e))),(br0fq("bceRWWWRVtXfzcbcsbYebsXqqYXG",(0x88))),(zoY("zXtbeAtbbVzqtzzDzsWc",(0xc4))),(awi("XzqDbzWAVWstsAqG",(0xc9)) .. awi("XzqAYtVeqqzRsfsW",(0xc9))),(V8f("zXzYzDYV",(0x3f)) .. V8f("WGzRXGss",(0x3f)) .. V8f("WGqbsWbD",(0x3f)) .. V8f("zWbAzfXt",(0x3f))),(WOio("eGWbztXVtAbGYXqDseVqcYcA",(0x94))),(br0fq("bzebeAWb",(0x80)) .. br0fq("qbbeWDWY",(0x80)) .. br0fq("eVeAeYYz",(0x80)) .. br0fq("zeWqeXeG",(0x80)) .. br0fq("eRWb",(0x80))),(V8f("DDDqffGGzDGXGYGDzV",(0x7f)) .. V8f("fbDDfYfqeebctbeb",(0x7f))),(br0fq("qGbtbqXtAb",(0xac)) .. br0fq("qDbtbVbRXG",(0xac)) .. br0fq("bRsXYqbAqz",(0xac)) .. br0fq("bbsXqGXfXt",(0xac)) .. br0fq("bGbYXs",(0xac))),(V8f("tAtXeVWYqYeGWeWYqW",(0x55))),(WOio("ctseAzAXsDfbDqfXfeeXectz",(0x1))),(WOio("zYeRWVWtqWYqbsYXYVqtsAVzcGcG",(0x7c))),(br0fq("zctReWeRYt",(0x78)) .. br0fq("zVtGWXWbWe",(0x78)) .. br0fq("tfqezWesWY",(0x78)) .. br0fq("eVeReVeY",(0x78))),(V8f("fRfRGteqbDtXtYtDbV",(0x6f))),(zoY("ezzAzVWqqqetWVXRbDXRebqWbGXR",(0xd5))),(zoY("tczWztWfefYRbAXtbcbDbsbVXbbY",(0xd9))),(awi("WtYVVqstqX",(0xd3)) .. awi("WtYYYzsWYY",(0xd3)) .. awi("YzYRYzVYqc",(0xd3)) .. awi("VfVs",(0xd3))),(WOio("bXVWsfcWGt",(0xee)) .. WOio("bXVXVGczce",(0xee)) .. WOio("WbAzsVcRcs",(0xee)) .. WOio("qAsWsV",(0xee))),(br0fq("DAAccecctGGtDVRR",(0x17)) .. br0fq("ctttfeRsRVRDDbRR",(0x17))),(WOio("stceRzRXcDRtGeezeAWGqG",(0x21)) .. WOio("ssAXDRRzcDDWGqtWeDzzWe",(0x21))),(br0fq("bfeGWXWGVzXqbRbsbs",(0x8b)) .. br0fq("WDWXWWYfXcbYbWbs",(0x8b))),(zoY("bcYWYtqfDfczsYssVcRGcVVqsbVtVV",(0xf9))),(br0fq("RtsesYAe",(0xfd)) .. br0fq("feRbAAsf",(0xfd)) .. br0fq("VDsDsGAe",(0xfd)) .. br0fq("fecXsqAc",(0xfd)) .. br0fq("VfsW",(0xfd))),(V8f("eeWXeVzYzzXqVDqbqVYD",(0x36))),(zoY("WzztztYDeszGzeWWzA",(0x4b))),(awi("zYzXbAXtWDXRqWYVYtXVzDYqVWYD",(0xbf))),(zoY("RDDqDWXGWfeReYeGzqeGeGtfet",(0xba))),(zoY("WYtRtRYsetzGzGzAWGzX",(0xcd))),(V8f("cVcXRsRXRXGqWqGDteeq",(0x9d))),(V8f("czADDqtcfWfqGc",(0xb8))),(V8f("bAXWqcqfsVReVYVAAzDDcbcVRD",(0xe6))),(WOio("RXWtzqYsteXtXRXqqRqfVR",(0x72))),(awi("bebRbGqsqsXqzWqcYYYW",(0xca))),(awi("AVcARADeDcDsRbAWDcfYfW",(0x5a))),(zoY("bzXtXtDDcRVXscVcVcVX",(0x7b))),(zoY("AYVRVRGssYcYAq",(0x8d)) .. zoY("VzcecGcRcWGzsq",(0x8d)) .. zoY("stAAcXADGqsYcX",(0x8d)) .. zoY("VzczcsAc",(0x8d))),(mw2zn("tsXRVtWYVDffYWGY",(0x5c))),(awi("cqAfccAqVVReRDRV",(0x74))),(V8f("cbfessscAeDR",(0xdb)) .. V8f("VfcGfVAWAbcR",(0xdb)) .. V8f("VDcRfVAAsRcR",(0xdb)) .. V8f("sDcecc",(0xdb))),(br0fq("RRsDAzADtefzcRRb",(0x9)) .. br0fq("AeADcbAVtefbcGRG",(0x9)) .. br0fq("szADGYDYcbRbRqcf",(0x9))),(WOio("GXGRfteAeeeezDWGefYzbcYqYf",(0x4c))),(br0fq("etfYttGbtYtYebtR",(0x53))),(br0fq("RAcDccRYRfRWDqDRWXGtftfqGb",(0x19))),(zoY("As",(0xb0))),(mw2zn("ftfcAXVD",(0x56)) .. mw2zn("GeVAeqAc",(0x56)) .. mw2zn("sWGGcXGG",(0x56)) .. mw2zn("feActXAf",(0x56))),(mw2zn("DsWeWqbDttXDAWDcXz",(0x99))),(V8f("VcVcAzAzcGGsczcXRDfGeRDbDqDReY",(0xa0))),(WOio("cqsGAscGfzGtRVfffW",(0xfb)) .. WOio("DYcAcbAWAWDVReGD",(0xfb))),(zoY("fYDqDbGWcADeGX",(0xab)) .. zoY("DbRfVtDcGzfbGR",(0xab)) .. zoY("VqftDWGVfDcYDs",(0xab)) .. zoY("RzRfRWGVfV",(0xab))),(mw2zn("fVbDRctAzA",(0xd1)) .. mw2zn("fVqDAcbcbA",(0xd1)) .. mw2zn("ADVRYADcXA",(0xd1)) .. mw2zn("fDWDtAqVWR",(0xd1))),(awi("qRqbXWzXVDscAXYA",(0xbe)) .. awi("XGYYqDVYVYYYXtAq",(0xbe)) .. awi("XGqYqDYRVYssYWXs",(0xbe))),(awi("VzDsfYDGRDcttVeqWtGX",(0x43)) .. awi("RbDfcRsffRtbGAebebtb",(0x43)) .. awi("RVDtDqfXGttWDcRWtGWW",(0x43))),(V8f("ezzXqWeAeRWWXD",(0x5a)) .. V8f("tWtseDzXYtWAWR",(0x5a)) .. V8f("tstsWeWeeDWXWG",(0x5a))),(br0fq("GqRYRDDYWc",(0x33)) .. br0fq("GeDcRGDsWc",(0x33)) .. br0fq("fbDYftfbfq",(0x33)) .. br0fq("DqRsRDDz",(0x33))),(mw2zn("XeRsRefssWVDWeWsteDsXz",(0xe8)) .. mw2zn("ceDsReGVftscYXqVtteVte",(0xe8))),(br0fq("cfsVAVAAce",(0xfe)) .. br0fq("fWczAYsGAb",(0xfe)) .. br0fq("szsXssAscX",(0xfe)) .. br0fq("stsRfRDtAW",(0xfe)) .. br0fq("VfAqAsAq",(0xfe))),(V8f("bsqWqXXGYXYesD",(0x12)) .. V8f("sRbGqsqWsqcGVe",(0x12)) .. V8f("qqqRYzqGsz",(0x12))),(zoY("bRstDRcAsAsAVtRDcVVVVYVA",(0x7d))),(br0fq("XsbtXzsDYfqWXq",(0xaa)) .. br0fq("bXbYsVYYXtXWqz",(0xaa)) .. br0fq("zAszqXXWXsXcqt",(0xaa))),(br0fq("eXGRtGXszeefeRWVWDYYbszqzDzGbb",(0x66))),(zoY("cDsqVYGGVGAfcsAecbfDssARADADDW",(0x8a))),(mw2zn("YszsAsRsVAGDDsWVRcGDqsbVfA",(0x40))),(mw2zn("WXeeWzWefftDqs",(0xd2)) .. mw2zn("bzcqfYGteGtRtA",(0xd2)) .. mw2zn("WzYeeGfDeV",(0xd2))),(zoY("DqfAGAft",(0x35)) .. zoY("GfAGRAGc",(0x35)) .. zoY("fYfqGVAs",(0x35)) .. zoY("RAAGDGfW",(0x35)) .. zoY("Gcfzft",(0x35))),(br0fq("zceGezWX",(0x7b)) .. br0fq("ezqbbzeR",(0x7b)) .. br0fq("tAeceXqf",(0x7b)) .. br0fq("zRqbzqWz",(0x7b)) .. br0fq("eqeVeD",(0x7b))),(mw2zn("cDDARVzXceDzfecfqDDs",(0x62)) .. mw2zn("bcWsRYtXWtYXcRzsDA",(0x62))),(WOio("RYezeGzXWzqWYz",(0x6f)) .. WOio("GetzttWVqGtbeX",(0x6f)) .. WOio("DteDttztWz",(0x6f))),(awi("bcXbXAqXXqWRqGzfVRsXAXAYsV",(0xac))),(mw2zn("AWqDqbVGcXRXVcXYRAcXfRWYqR",(0x47))),(br0fq("RccVcqRWRYeeGzecfDDAfefzfV",(0x14))),(zoY("feRRRARqRXcDRRcYRYGAfYfYfb",(0xa8))),(mw2zn("XzAeqGtRGV",(0x42)) .. mw2zn("DeGXRGzfcG",(0x42)) .. mw2zn("XzAesfVDsA",(0x42)) .. mw2zn("fzWeAGzGcG",(0x42)) .. mw2zn("XzteAGbRXc",(0x42))),(mw2zn("zcDeAebDGsYXbtcf",(0x74)) .. mw2zn("RssYbXXDYstbfeAR",(0x74)) .. mw2zn("zXceWDeVbXbeXD",(0x74))),(br0fq("DtcWRsRfRAeDffDV",(0x20)) .. br0fq("tbDfRXcGRXRVDbfW",(0x20)) .. br0fq("tbftccRYDYRGDf",(0x20))),(br0fq("zeebWeWqWsWG",(0x80)) .. br0fq("qbzfWXeGWXWV",(0x80)) .. br0fq("eqWbqfbAWXze",(0x80)) .. br0fq("WzecWA",(0x80))),(mw2zn("eebAsXVbsDeYqWtf",(0xe5)) .. mw2zn("VteccXVbWRqqqzDR",(0xe5)) .. mw2zn("GtfAVYXtzGXWqzzD",(0xe5))),(br0fq("RqcsAGtVfRcVRWRADRWqtqfzGzGXfD",(0x15))),(V8f("WWDADRfWeD",(0x9a)) .. V8f("DDfXfGfXtA",(0x9a)) .. V8f("DtDbDqeqzf",(0x9a)) .. V8f("ftDRtczYGs",(0x9a)) .. V8f("fXGs",(0x9a))),(V8f("sWbcXcqWXYVe",(0x23)) .. V8f("btXtYzAYXGVe",(0x23)) .. V8f("zGYtAtqWqYYb",(0x23)) .. V8f("XRXsqDqs",(0x23))),(WOio("AWVRctAAcWDADAfGAfDXecbYecWszqXWbV",(0xfc)) .. WOio("sXVRcVfGVbRYDDGWGAAezttWzcWeWXbe",(0xfc))),(V8f("etzVGtGWGVzz",(0x84)) .. V8f("zefDGRtXGstt",(0x84)) .. V8f("GtGzGDtXtVWe",(0x84)) .. V8f("GzGste",(0x84))),(zoY("XXYqqDstsXssDbAesRVfVtVRse",(0xfb)) .. zoY("YWqRYWsbssDYcDVWVWVAVqVe",(0xfb))),(zoY("ctsqcccfcqGXVqAtfRsscbAqAVDb",(0x8c)) .. zoY("sYsXceAscecqGWVqcGAXAYADAb",(0x8c))),(WOio("beVqsWcqfRGbDc",(0xf2)) .. WOio("qRsGRqsXADRsDz",(0xf2)) .. WOio("WtcbVscXAsDW",(0xf2))),(zoY("csVtVqVtRRccVYVtVXGDVRfX",(0x82))),(zoY("GzDADVRqVqGeReGfGGcYRWAW",(0xa5))),(WOio("DeettbzfWDzXXebzzAXDqRsWVXcR",(0x70))),(V8f("qYqDYGYGVDAX",(0xff)) .. V8f("cqqfstRcYfVY",(0xff)) .. V8f("YVVeVAVqAs",(0xff))),(V8f("qVVtVzAVDqVbVGRsGWAAARcWfD",(0xca))),(WOio("RVGVfYettqYceAWf",(0x56)) .. WOio("cRRYfceWttzfzDzX",(0x56)) .. WOio("cRRWfctYtszRWc",(0x56))),(mw2zn("RqtRtXGVRYAVqtcqVDftXDcWecAW",(0x39))),(awi("tAebeDtbftzbbebAzt",(0x13)) .. awi("efWWWtWRzWzbeRtb",(0x13))),(V8f("AXceRtcqDceqRfDtDqee",(0xa6))),(zoY("qXXbqAYbzVXfYcqzqtWs",(0xec)) .. zoY("YbbDYGqWYDqYzWbfqAYD",(0xec)) .. zoY("beXzzfbGqAYRYzqz",(0xec))),(V8f("ebWqWXWzbVVzzczDbzYf",(0x39))),(br0fq("tXDqDRfqzAeb",(0x42)) .. br0fq("DDDGfbzXtAGz",(0x42)) .. br0fq("fXDWfcfzzAtf",(0x42)) .. br0fq("DefqDDfe",(0x42))),(V8f("zfzfYzAeXbqtYbYtYcAA",(0xd))),(awi("WcVVVRVVsRAeVW",(0xb6)) .. awi("XszbVssWsVAzsb",(0xb6)) .. awi("stVcAessAq",(0xb6))),(WOio("GARYRRGqfVtfbDzzzVWGXXbt",(0x37))),(WOio("XtqqsAVRVDcefYfADcGt",(0xdd))),(br0fq("YeqbqWqfYXqsYDVzRRAfVfsWst",(0xc0))),(zoY("YsbtbqbttRYcbYbAbb",(0x62))),(mw2zn("qWVzstqecGtDqVbDbctAcA",(0x51))),(br0fq("RbAYcXRt",(0x10)) .. br0fq("AGGsDAcf",(0x10)) .. br0fq("sfctcWtz",(0x10)) .. br0fq("RfAYAscA",(0x10)) .. br0fq("At",(0x10))),(br0fq("AYszszsY",(0xf8)) .. br0fq("VDVGAefc",(0xf8)) .. br0fq("cVsRstAW",(0xf8)) .. br0fq("stfeRtss",(0xf8)) .. br0fq("VYsVsW",(0xf8))),(V8f("GXGYtqeRXXtXWWzf",(0x6e))),(awi("sGGYtXtGfb",(0x54)) .. awi("RcAVtAtGfX",(0x54)) .. awi("fzGqGqtetV",(0x54)) .. awi("DWAVtAtRtb",(0x54)) .. awi("fRtztseA",(0x54))),(zoY("DsftfqftAR",(0xb2)) .. zoY("DAftfcAGRb",(0xb2)) .. zoY("GsGfGcAGRG",(0xb2)) .. zoY("GYGsGDGD",(0xb2))),(br0fq("qzbzXtXWXWXRXqqAcbsbYtYfYqVqYs",(0xa8))),(awi("cqRbRVRfDGRz",(0x7d)) .. awi("cqcVAtVVDqff",(0x7d)) .. awi("DVDRDAfq",(0x7d))),(WOio("YzbzbqYAqVstsVcAGWVWDDDcffGf",(0xb8))),(zoY("qGbDbqYbYbYfqtYbWfXVqYYYYY",(0x6b))),(br0fq("ssYzVzVX",(0xd9)) .. br0fq("YVRWssYD",(0xd9)) .. br0fq("cDsGYVYD",(0xd9)) .. br0fq("YeYfYVYX",(0xd9)) .. br0fq("qG",(0xd9))),(mw2zn("qtAVbXsYtDAztAAcYXGAVeDqzDse",(0x7a))),(mw2zn("sWWYceYWAzetXWfAtGADADfcWcsA",(0x71))),(awi("DeRDfXDcDAARtzfDRYecWXWzWW",(0x2c))),(zoY("ztebXVzqeftqeR",(0x3f))),(br0fq("stqeqYYeRX",(0xcd)) .. br0fq("VGqeqWRtsz",(0xcd)) .. br0fq("YtqVYYYeYV",(0xcd)) .. br0fq("cestqsqcYR",(0xcd)) .. br0fq("XD",(0xcd))),(zoY("YGXDbsXebX",(0xe8)) .. zoY("tRYcbYXebs",(0xe8)) .. zoY("XVXttqqXXW",(0xe8)) .. zoY("XsbtXW",(0xe8))),(awi("AbADcVsX",(0xa5)) .. awi("qbqtcYRe",(0xa5)) .. awi("AccssqYW",(0xa5)) .. awi("sVAzcWcA",(0xa5)) .. awi("cf",(0xa5))),(zoY("VeRVRfDV",(0x9e)) .. zoY("ftffRfDV",(0x9e)) .. zoY("cWDVsAGe",(0x9e)) .. zoY("cWRVDzRz",(0x9e))),(br0fq("tsfWfbGXfGbV",(0x4b)) .. br0fq("tefXfXGXGDGG",(0x4b)) .. br0fq("fRGzfXGXGbGA",(0x4b))),(V8f("WRDGfVGWGVtAtAeVzt",(0x74)) .. V8f("DGGefRGqWsXqtfzt",(0x74))),(mw2zn("VWeqqRDeDXqfDeAYsGcfbXsVGfte",(0xbb))),(WOio("cXssVYczfsGGRYRzfe",(0xf5))),(WOio("VzDYDXRecYRq",(0x27)) .. WOio("AfDGDXRefXfV",(0x27)) .. WOio("AbDGRzRt",(0x27))),(br0fq("fqRADeDXDqDffXfsfWzcezGqtqtA",(0x2a))),(awi("AWssVcqqceRDAsVAfDfVfAft",(0x69))),(br0fq("WbeqebtcqAbYeGzYYfXXbzzq",(0x72))),(zoY("DffRfAGsAtzXtG",(0x38)) .. zoY("ffAsRVfqGYXWzV",(0x38)) .. zoY("ftfqGfAzRqtGtG",(0x38)) .. zoY("fXGDGXAR",(0x38))),(WOio("WstctDWfqYYWXVbWzzbVsRscGt",(0x77)) .. WOio("zstWtfWRqYYRXGXXYAYWVARz",(0x77))),(zoY("cbVqVRAYGA",(0xb)) .. zoY("AfsqVWGDsb",(0xb)) .. zoY("VzsbRGsGcq",(0xb)) .. zoY("VsscRtscAV",(0xb)) .. zoY("szVAsbAfGX",(0xb))),(WOio("qDXRXAYzqe",(0xaf))),(zoY("VActcfcXfR",(0x12)) .. zoY("stAtctfGVW",(0x12)) .. zoY("cDAWGDVDAt",(0x12)) .. zoY("cYADGWVscf",(0x12)) .. zoY("ADcRAqcRfz",(0x12))),(mw2zn("zAeXDDXYeA",(0x7))),(mw2zn("YDeecXYVzRbeWqtVbRbtVY",(0xfc))),(awi("cGRqDXfcGtfRfztseqeGGR",(0x43))),(WOio("zczsWzzVeXqtqfqRWe",(0x89)) .. WOio("WYzszVqDYYbbYbYqWe",(0x89)) .. WOio("WGWfzAWcbeXczb",(0x89))),(WOio("sbRYDzGRfV",(0x38))),(mw2zn("RzGXRzzebGRDDs",(0xe2))),(WOio("fDRXRXfzGGtfXt",(0x34)) .. WOio("VbseGeGsffeVtb",(0x34)) .. WOio("DcDWDtGWffXDzX",(0x34)) .. WOio("RqDbRYfWGfeWtW",(0x34))),(mw2zn("RbbzGsVVAXReff",(0x34)) .. mw2zn("cYzXVRYsVYsXfD",(0x34)) .. mw2zn("RbftsGWDfbqetD",(0x34)) .. mw2zn("DDXbDtXD",(0x34))),(awi("cARbDeDesf",(0x87))),(zoY("GqRGRRRXfeRADfDGRGRtRX",(0x9f))),(br0fq("AbsqsbVcfARYsGcYGf",(0xf2)) .. br0fq("AVsqVsDqRVAzAXAeGf",(0xf2)) .. br0fq("ctVsVcsRsqsRfX",(0xf2))),(WOio("tsYtYfqGsD",(0xcb))),(br0fq("XVbAbVzGsfYcXz",(0xa6)) .. br0fq("bVVGqqXbbYsbVq",(0xa6)) .. br0fq("zfbtzRssYVXeXz",(0xa6)) .. br0fq("bezcbeVA",(0xa6))),(V8f("cARtRzDzeq",(0xb4))),(mw2zn("WADzDVDttYDGRYXRVzqAeW",(0x69))),(br0fq("AsVDAXsYscAWGAfXtbDbRtRGDzRs",(0xf8)) .. br0fq("sYsfsWAqARGXDXAYcGRqcscGRsRc",(0xf8))),(awi("VbVRVVAXsqAAsY",(0xb0))),(V8f("DfGtGRGstDzz",(0x83))),(mw2zn("ttYcXWDVftGXbfAbeDqWccGW",(0x29))),(awi("tctstDWteRtq",(0x33))),(V8f("XsYbYXYsYGAV",(0x3))),(WOio("zsezzYWcXzXYYbqDqfVDVX",(0x7f))),(zoY("cesqsVsVsXsb",(0x80))),(V8f("AGAccWcRcARbGz",(0xbe))),(zoY("qRXqbfYAYqYWbXqbqcYVYR",(0x6b))),(V8f("AWsfAXAGADcYfq",(0xcb))),(WOio("AVVWARctctDW",(0xfa))),(awi("etXRqbXGYVXDVfVXVfAXYc",(0xbe))),(br0fq("tAGqGWtVGAtf",(0x56))),(zoY("DWGGGGGzfe",(0xb6))),(awi("tfXAqWXDYqXcVRVzVRAzYs",(0xc0))),(mw2zn("eGbtsWAbqX",(0xbe))),(br0fq("XczGzqbsbebbsDVtqqXfqDqDqY",(0x9b))),(WOio("DefDtVtcezWteqbGbVXzqY",(0x5d))),(zoY("XfYWqYYbYRYGWVbYqzsesVstVW",(0x71))),(awi("GqGWGstVtfeYtsfzbtbYbzXAXXzD",(0xfe))),(br0fq("WXtstteztctfzqeYWRWzWY",(0x65))),(WOio("AAVbAYAWRVDsVtDRfteGtXzRzYzY",(0x4))),(mw2zn("ttGsDeXsGeWczXWVYebsfW",(0x28))),(br0fq("sYVeVXVWADVfAzsAsf",(0xe6))),(mw2zn("eYWcqRYeeWXXDRzRbfRzAY",(0x6d))),(awi("zfzAbGqWqzqcXs",(0xf1))),(awi("qAYWqDVqqcsAscAzse",(0xb9))),(br0fq("qYXeXXXWqeYWqA",(0xb6))),(V8f("tzzAGctztqtfzA",(0x7b)) .. V8f("fDtcbefGGctWeV",(0x7b)) .. V8f("fGtztRtDeY",(0x7b))),(V8f("GbcsReDqRDGVfcfsGXGztcWq",(0x85))),(zoY("cXscssVVVRRYcbVbAAAG",(0x83)) .. zoY("VGDzcGVcVRVfVYVbAR",(0x83))),(mw2zn("tVDeYsDezstzeDVtcszW",(0xf8))),(WOio("eAXYXqYzqtqDVVsA",(0xa9))),(V8f("GXtYezetWbbAYzWezqXX",(0x50))),(mw2zn("WsDYczXtRRssRWVXVetGRV",(0x73))),(WOio("bcqtVYAtsecWcsRs",(0xda))),(V8f("VXsssesscWRDtecDcDDXGs",(0xbb))),(mw2zn("XVGszsGstVGscVRA",(0x30))),(WOio("AtsecGcADzReRYfYDstftceWWt",(0x2))),(V8f("AAcfcRRWRXDqDbGD",(0xab))),(awi("eqWeWbztWRzYbYbzWG",(0xc)) .. awi("eXeeWzWDzAzsbczWtc",(0xc))),(br0fq("zYeAWVWzWRzWbtzVXfzGXbbcbG",(0x83))),(WOio("fcRzGcfGefeRtfWezb",(0x43)) .. WOio("VGGWfYfetVtetGzezX",(0x43))),(br0fq("WVeWeGWAYtzfzsWDzWbtzGbe",(0x78))),(awi("zfbqbeXAzGqbYXqfVXVfszssAXVW",(0xb8))),(WOio("teWYXRbGtebzqqVVsGVscRcb",(0x9d))),(awi("zYzDbcbeXWXqXRYtXb",(0xea))),(zoY("VeDtDtDqRXRtDXDVRYGqDeRbfDfG",(0x1d))),(WOio("fWGbfAeAeVtXWzWXbG",(0x4d))),(zoY("sccAcRAbcfAqcqcV",(0x93)) .. zoY("GqVtcGAeAfAfAecz",(0x93))),(br0fq("VeYWYeYtVesqYYVRVzVY",(0xca))),(V8f("VAVfsVcc",(0xf0)) .. V8f("YAVVAtsb",(0xf0)) .. V8f("VYVcAffV",(0xf0)) .. V8f("VesXsVAb",(0xf0))),(mw2zn("XVsbqWesbVVbYeqRYsYXfefG",(0xc4))),(awi("qqqfqsVWqYVtsXsVscst",(0xb4))),(V8f("DefetXzGfDGceztYeseDWYbA",(0x61))),(zoY("qAbtXXbcbDYRYbzYbzYtYRYsqeqAYt",(0xe8))),(br0fq("zfWtecWcWczRzbXqzYbRbzbY",(0x80))),(V8f("zcbXXWXtXYqGVtcfYYVcVqsWVfsGRs",(0xe9))),(zoY("YeXVXfbVtbqYYGqsYX",(0xe6))),(mw2zn("RAftAbVcXfeXDscGDe",(0xb)) .. mw2zn("GeRbAcfGWXssDRcW",(0xb))),(mw2zn("ttWctWcDXXYffqszRsqWbAcbcDWYeG",(0xc7))),(zoY("GqRbDsRG",(0xa6)) .. zoY("DDRRRbVY",(0xa6)) .. zoY("GzRWRYRA",(0xa6)) .. zoY("DeRzRfRV",(0xa6))),(WOio("tsWcbqbtYqqGqGAXsWcGcfcb",(0xa3))),(zoY("DqfbGsfG",(0x36)) .. zoY("GDfRfbAY",(0x36)) .. zoY("DzfWfYfA",(0x36)) .. zoY("GefzfffV",(0x36))),(awi("DeDGDYRXAVtttfeVfD",(0x4b))),(br0fq("bbzqztzsbebRXzbXXs",(0x92)) .. br0fq("zWbVWRzqzVbfbDXb",(0x92))),(V8f("YcVbVtsbVAVGsRRRAbARRecVRzDqDt",(0xb6))),(WOio("WGzbWAqqbYtYXDYVqeVeVW",(0x8a))),(br0fq("YDqAqesAqRYscDAWVzsVVGsz",(0xcc))),(WOio("DVGDfeXGeVYfeqzeXqXVYs",(0x53))),(zoY("cDVRVWsRDtAcVcsXVs",(0x80))),(V8f("fXfqfAfDGGes",(0x8d)) .. V8f("DbGRGWGVGttA",(0x8d)) .. V8f("fAfGGRGWGR",(0x8d))),(br0fq("tqeVeeeWWYefWWXqzWzezVbfbqXqXs",(0x74))),(br0fq("VcYcVYYGVfsq",(0xda))),(V8f("VVstAXsRRYffcqcXfGRWDYGq",(0xaf))),(br0fq("zqWqzWWAzsbe",(0x85))),(awi("tDeceztefbzRbAXbWs",(0xf))),(WOio("tYWDbcbWbV",(0x9d)) .. WOio("zqWsbGbcbX",(0x9d)) .. WOio("tqzRXbXRbt",(0x9d)) .. WOio("zWWD",(0x9d))),(WOio("XfYAqzYtsDsVAAsbAARzDVGRGfftez",(0xc6))),(WOio("bYqYVWVGVDGbsbRcDVReGY",(0xdd))),(V8f("ssAecqADDVGfRYRqttDzfVtY",(0x9e))),(mw2zn("fecsftAVGWRDeeRsYtesDW",(0x8))),(zoY("VWAWczAqAVfefDDbDbDeDcRADf",(0x16))),(br0fq("YtXDXbVDXGqRAGsXYqVcVWVq",(0xbf))),(br0fq("GXDDDVGXfGbteWGctzetetesee",(0x43))),(V8f("fsfeGcGeteWeXVtqWeWeWVzAXc",(0x56))),(awi("fDGXGttsffebeVeszXzVbVbcWc",(0x12))),(zoY("fXGfGtGXGzfActDDfzGXfXGXec",(0xad))),(mw2zn("GscsWstVXVYsbcVDtVGsYstsRssc",(0x10))),(mw2zn("GWstRGDRqVVsGYbXtWDeYffDqs",(0xf2))),(br0fq("DzcfcVcDRscAeVGAfeDYDVGtfDfD",(0x16))),(WOio("DtebtezGWczz",(0x70))),(br0fq("VbXVqAYzAVVDqfVzYAYf",(0xc1))),(WOio("cscGcVAtDWDV",(0x7))),(mw2zn("VfqVszXDAYeeYARXeD",(0x36))),(zoY("GzDDRsRVsYGWDXGVfsfz",(0xa5))),(V8f("YVVqsfsVAVceAscDDR",(0xcf))),(zoY("AzsAVcVsRbcecYAscsAecY",(0x86))),(V8f("sGAYcRczDftbDRDGDsee",(0xa6))),(V8f("qWXAYbqAYAsADeVAsfVGcA",(0xeb))),(awi("tetAtfWAeWfVbAbRXWqtXVXGbD",(0xf0))),(br0fq("WcGGeeeAbfzbeXWAWeWX",(0x68))),(WOio("VXDYRAfVftGttRbVtVzAWtXWbe",(0x2f))),(br0fq("qRXDXeXGXGqDcYstYV",(0xb5)) .. br0fq("XbbsbGqzXGYeqsqV",(0xb5))),(zoY("ADcRAVcfcAcbsGcfADcqcqVR",(0xe))),(mw2zn("YYWtGDzYAzVf",(0xa5)) .. mw2zn("qqsezDVqYeXV",(0xa5)) .. mw2zn("VeVDtqXztR",(0xa5))),(zoY("WDzRWVzfzAzbqftVWszXzqXfXXXY",(0xce))),(awi("AtfAGWfDtqfctVeAefztWVeD",(0x27))),(awi("RtRbRXfefqftRcceGGeeeXWYeGeb",(0x30))),(WOio("sfDVRYGGGsfq",(0x2e))),(mw2zn("bYqAfRbtqeVYcVADzfcztY",(0x5d))),(zoY("eVXtXeXcXGXq",(0x5d))),(zoY("qVXAXXbXXcXDbs",(0x5f))),(awi("DeDsDbfDDWfGGRGfeWeDee",(0x40))),(br0fq("cVcWAcADcscXRY",(0xa))),(mw2zn("sRRtYqcADeWXsVcAfbsVAGee",(0xdb))),(awi("AcDfDGfYDX",(0x75)) .. awi("cGDcDfffGe",(0x75)) .. awi("RzDRRefYfc",(0x75)) .. awi("fDGX",(0x75))),(V8f("XYqcqYqGYqYAsGDAVAssAeRz",(0xe2))),(br0fq("YsqRqRqcYGYYRfsRsYVcstsfsDsG",(0xcc))),(WOio("cXcYAzRV",(0xc)) .. WOio("AccqcsDe",(0xc)) .. WOio("sWcVAXDe",(0xc)) .. WOio("cYARAsRR",(0xc)) .. WOio("sW",(0xc))),(br0fq("zVWcWcWAzfzqVDXcXqbAbGXDXRXf",(0x8b))),(zoY("GtDVDbszfzDVRVRVDqRXGYGXGsfeGY",(0xa0))),(mw2zn("RtfqbDzWcAAGtXecfWYYXDWe",(0x4a))),(br0fq("WseseDqbzqeszeWsWczfzfzfXtbWXq",(0x71))),(WOio("DVfRtbtYzsWcqWqWbsqsYRqVscsX",(0x62))),(V8f("YtYVVDVbAGAWAAARRscfRYfV",(0xc7))),(zoY("AWVVsqVGcccGGVVWczcDcfAtAsce",(0x9))),(awi("fftttDeeGGDAWbzszRzGzb",(0x10))),(WOio("tGXXXDbYbqqesGVcctAeAWRsDs",(0xa9))),(V8f("qeXGqWqfstRXVcVqszAtcc",(0xf0))),(V8f("DXRDfYDDfDtDbbtAGReVzb",(0x78))),(V8f("qsYeVqYDAVscAzAXRWcYceRefc",(0xc7))),(awi("cADWRVfWfWDWAcGXeztYGc",(0x48))),(WOio("eGXYXcXXzVbGscsWVGcGAcDzDb",(0xa6))),(zoY("zXtctsWDtcWWzeWWzAYA",(0xcb))),(awi("seAbAtctcRcDRVctsXffGtGVfR",(0x5e))),(br0fq("ResWsVAWGqDXcGczcD",(0xfe))),(zoY("bVYWqbYDqYqV",(0x71)) .. zoY("YcqzYeYXXDYG",(0x71)) .. zoY("YXqXYXYqqc",(0x71))),(mw2zn("ffzYARVXGcqWVVfzbYYfRbVRzzzcse",(0x49))),(WOio("zqztWWbfeeqeYsqDsbsfVqczcc",(0x8d))),(V8f("zsGDtXeAeezRWbzWzAXq",(0x4f))),(WOio("DDfseDeYYAtVWfXbbGYYqssAVt",(0x64))),(V8f("bsbcqzVXcWqAqRYWAD",(0xa))),(awi("VVAtsqAectcRRsRYcD",(0x8c)) .. awi("sesRsGcscGRDcXRG",(0x8c))),(V8f("WtWsWXzsWGzbbeYebsXeqqXDqVYcYX",(0x11))),(mw2zn("seqWAXXqDscAXfDcbtWzAXAb",(0x6e))),(WOio("bWqRsfsAVRAXAqRXDDAf",(0xe1))),(zoY("czcXczAYGbVWcAAfcGAbctDc",(0x8e))),(WOio("sAcccXDcVYDRfRGWef",(0x17))),(WOio("qqbWqAqe",(0xbe)) .. WOio("XDbbYcYs",(0xbe)) .. WOio("XebzbsYs",(0xbe)) .. WOio("XcXXYcqA",(0xbe)) .. WOio("Xe",(0xbe))),(V8f("eVWeeDzeWYWRzsqsbebsXfXXqtYzqD",(0x19))),(WOio("tcWzXYbetbXVqRscssVtczcc",(0x9a))),(V8f("GqccRzDVRGGAfWGtGVeb",(0x91))),(zoY("zctDtcWGYReqztzXzsWfWGzX",(0xca))),(awi("bebGbYzXeVYtYfVVXD",(0xdb))),(V8f("YVYcVDAY",(0xff)) .. V8f("YtVAVGst",(0xff)) .. V8f("YtsVVfsb",(0xff)) .. V8f("YDVAVtVA",(0xff)) .. V8f("sb",(0xff))),(mw2zn("bYYXszceGfbRDczcfqfbXzqtYfRDfA",(0x32))),(mw2zn("XRXGbeWWebYYGAcGDDVGttbzVbRX",(0x2e))),(br0fq("YbbDXXXqXAVWqzYVqGYz",(0xb6))),(br0fq("sqqAYfYWVWVDDXAzsfsWsYAXAbAq",(0xd3))),(br0fq("AAYcVeVcDGcfAVsRAq",(0xe7))),(br0fq("cbAqAtAs",(0x2)) .. br0fq("sDAVAGAe",(0x2)) .. br0fq("AeAYcDAe",(0x2)) .. br0fq("sYssAGAf",(0x2)) .. br0fq("Ae",(0x2))),(zoY("GffRGYGqfXtftfzWeAtXeRtAtqtqtY",(0xb8))),(zoY("XsqsqcYqDfcYVDVYssVAsf",(0x79))),(zoY("zqeGtXebetztWczfWcWe",(0x46))),(mw2zn("qXRGbqqtRszebfDbtRcYsD",(0x57))),(awi("tftAeYecWRzVWXGcbXXWbs",(0x1))),(mw2zn("eqcXfXczttAtWefGsfGRbDbcqcAA",(0x31))),(awi("fffAGYGctReVtXDcWXzWWs",(0x21))),(br0fq("XfXsbcXGXYAfVDqGYqYAYzVYYG",(0xb1))),(br0fq("YebDbGXGXRXRqeYXYeszYbVsVtVb",(0xb3))),(zoY("XXsfVVsRVbDzcqVbVDVGstVbAR",(0x7d))),(br0fq("DRRVRbDARRft",(0x28)) .. br0fq("tRfbRDRGDbDR",(0x28)) .. br0fq("cDRzDXDWRfft",(0x28))),(V8f("bRXbqsqtVcqGYVVWAVsAsWARAWcWDW",(0xd6))),(br0fq("XWzfzAXtbWXq",(0x9e)) .. br0fq("VWXAbzbXbAXW",(0x9e)) .. br0fq("zzzsbcbVbbXq",(0x9e))),(zoY("qqXAbzXsbXbctbqzYY",(0xe3)) .. zoY("XAXGXsbWbbbqbDXzYc",(0xe3))),(awi("YAVWYDsqYcAYAfcbsfcRDbRAfbfbDb",(0x73))),(awi("ebWWWAWses",(0x2e)) .. awi("eeeYGsftzX",(0x2e)) .. awi("tqeRWqWszX",(0x2e)) .. awi("eRzWzW",(0x2e))),(zoY("tqbDXDXf",(0x5d)) .. zoY("WDXeeRYA",(0x5d)) .. zoY("ztXAbces",(0x5d)) .. zoY("eXXfbfbc",(0x5d)) .. zoY("WcXtbf",(0x5d))),(awi("AXADAVReAqRRDqfADAfGRR",(0x6c))),(zoY("btYzsGsR",(0x7c)) .. zoY("qcqGDfcV",(0x7c)) .. zoY("YqqbVsDc",(0x7c)) .. zoY("XzqtVRVs",(0x7c)) .. zoY("qDqfVR",(0x7c))),(WOio("RqtYtszRWeWGebqb",(0x70)) .. WOio("GteteGYctGzzXYbG",(0x70)) .. WOio("fYtYbVtttWzYeAtY",(0x70)) .. WOio("czbzXVqcez",(0x70))),(mw2zn("GRzttXRVGfDeYXqVtDceAY",(0x4c))),(V8f("XGqRqWsY",(0x1d)) .. V8f("VzADqqqR",(0x1d)) .. V8f("AqXqqGqs",(0x1d)) .. V8f("XfqAqWsA",(0x1d)) .. V8f("qWYq",(0x1d))),(br0fq("tGGXGWtzGDtsXzWGtAeqWqefWDzeWs",(0x51))),(zoY("zetttceDtctGtGWfzDWqWqYD",(0x46))),(zoY("XWYbqzqAqbqtWWcqVGsXsYsDsbVVsV",(0xf4))),(mw2zn("qfeDsVcYtWDtsfWGeYsXVtWGAV",(0x23)) .. mw2zn("VfYDGWAYGbtVRGzYcYWzccGc",(0x23))),(mw2zn("fRsbftVDVVGqteeDbVfXWefG",(0x4))),(br0fq("fRRGDRDbDzWRtVfzfGGGGYtqtAtW",(0x2f))),(zoY("ccsWVWVb",(0x83)) .. zoY("sVsqDtAf",(0x83)) .. zoY("sssfsDVW",(0x83)) .. zoY("sWsRVWVV",(0x83))),(V8f("YsYYVGAA",(0x1)) .. V8f("YtsXVcVs",(0x1)) .. V8f("qGAtVcsW",(0x1)) .. V8f("YfYcVGVc",(0x1))),(WOio("RtfetetG",(0x65)) .. WOio("fzfXXzWX",(0x65)) .. WOio("fWfDefts",(0x65)) .. WOio("fsfGtetz",(0x65))),(V8f("fefbGfzYGsGYtzteeszb",(0x77)) .. V8f("WWDDfGfXGXGVtVzWXAtG",(0x77)) .. V8f("fXebefWtWDbXzfGDWfWq",(0x77))),(V8f("VRbfbRXVXqqfVs",(0x22)) .. V8f("bVYWsAbGqYqAVb",(0x22)) .. V8f("bfqtXqqqqs",(0x22))),(awi("qtbcqXYYYcVDVXYA",(0xca)) .. awi("XWqXqeYXVXqbVssW",(0xca))),(br0fq("YeXzbfXfXfqGqYcAVDVzVtVAVfVq",(0xb3))),(zoY("YAXfXDbXYb",(0x5f)) .. zoY("XebsXDbqbq",(0x5f)) .. zoY("YYbVXbXbXR",(0x5f)) .. zoY("XAtV",(0x5f))),(zoY("VbDqRGDeDcDWDfVDGVRqRDRXGcfs",(0x9d))),(V8f("YqVWseVXstAqRcGXAfRWcDRsRXDqtt",(0xb2))),(mw2zn("szztbbqbYYXb",(0xef)) .. mw2zn("XWRttbtXYYzY",(0xef)) .. mw2zn("qYtXDbzYDq",(0xef))),(V8f("fefDGRGtGceezqqtesWDWVzbztbeqc",(0x47))),(WOio("qWYVYVsVVzsYGqssDXDDRzfefD",(0xce))),(mw2zn("GtfGWDYs",(0xc2)) .. mw2zn("AesfVDXs",(0xc2)) .. mw2zn("RtWDzRtA",(0xc2)) .. mw2zn("ceXGqDGc",(0xc2))),(WOio("DefXtGeXetWWqsqRbqXtYbYRsf",(0x5b))),(WOio("zeeqeqzDWYXYbe",(0x76)) .. WOio("ectqtezbWbecYf",(0x76)) .. WOio("eXeDtzWeWD",(0x76))),(WOio("cDVscAAWVzDY",(0xf9)) .. WOio("VcVsARAqVRRc",(0xf9)) .. WOio("sXVDcecq",(0xf9))),(zoY("VGRqRVDeDsDGDGRARzRb",(0x1d)) .. zoY("AzDzsRfsDGReDeDsRG",(0x1d))),(zoY("zttWeAeqtWtfbVzXtcWDzDWDzz",(0x41))),(zoY("WbzVzGWYeWzfzRWfzc",(0x4e)) .. zoY("ebebWszczXzGWAYs",(0x4e))),(br0fq("AsVzVGscscAYGeRqcWAfRbcqRA",(0xef))),(br0fq("GeRfDXfW",(0x3a)) .. br0fq("DsRGfzfV",(0x3a)) .. br0fq("RRWzGVfb",(0x3a)) .. br0fq("RRfWDbfV",(0x3a))),(V8f("ssYqVVVGcY",(0xfd)) .. V8f("qcYzVVVWVR",(0xfd)) .. V8f("YeVXVeVecW",(0xfd)) .. V8f("RWsY",(0xfd))),(WOio("RYtVtztV",(0x68)) .. WOio("fGtseXtq",(0x68)) .. WOio("GVXDWttA",(0x68)) .. WOio("GVeRtbtq",(0x68))),(br0fq("XsbcXzbcbDXqAsYcqVYzYeYDYzYDVz",(0xa7))),(zoY("zVtReGtsettbzAtAWDztWezcYD",(0x46))),(WOio("WYtDzsWezzXAtYbsqqqXsGVzADAzDe",(0x7d))),(V8f("AWAXczAGcbDteeDeDeDDDYfctG",(0x9d))),(WOio("DtfAtceGetzWWfqRbXbqqXYDRD",(0x5a))),(V8f("DXDVfqfWfYtzbbtbtbettAefbW",(0x6a))),(br0fq("RAAfAcAfcbcfRseefzRRRcDs",(0xa))),(br0fq("tcGYfVGbGztYtDWXtqeceWeqXD",(0x4f))),(awi("GttWtXGWRVebWzzezcbWbzWc",(0x10))),(awi("tbtetAecGRDVWXWGbqbGbAqeqqXt",(0xf7))),(awi("sGfAGWfDtqfctYeeWsWRzRzeWe",(0x1e))),(WOio("ctcRcXDRDGfRGYfeXVWqWczRWsbf",(0x12))),(mw2zn("DtWWAXtYzAfGVRGfqeYzeXWb",(0xde))),(WOio("XeqYYeVcAWADcDAXDsRfRRfXfqtXeD",(0xd3))),(zoY("qbXbbGbXXDXetWbRYGYqqzqY",(0x64))),(mw2zn("feDzDXbb",(0xbe)) .. mw2zn("tWRYRbeq",(0xbe)) .. mw2zn("seGWDXqq",(0xbe)) .. mw2zn("btWzDXtY",(0xbe))),(mw2zn("bszAXAXReGbGffeeRtzWstzbbXXqfb",(0xff))),(V8f("qVsGXWXVqqYAYDss",(0xf)) .. V8f("bbXeqeqsqcqVYDYY",(0xf))),(V8f("RXRDDeGDWYfeGbGYGeWYXeezeRzD",(0x72))),(mw2zn("RRDcAXReqG",(0x4)) .. mw2zn("DRYcWXfeAD",(0x4)) .. mw2zn("GfAseXfezD",(0x4)) .. mw2zn("AVRbAeAR",(0x4))),(V8f("tYtGezzGqsWzzqzszzqsszXXXfYG",(0x30))),(V8f("DYseAbAYAeDYteRzRRfD",(0xc2)) .. V8f("VRAtAVAXcscbccRtGz",(0xc2))),(zoY("WGtttXefWV",(0x4b)) .. zoY("tztWtDebWs",(0x4b)) .. zoY("tAtWtfzstc",(0x4b)) .. zoY("eztqezWs",(0x4b))),(br0fq("eeGRGGbs",(0x56)) .. br0fq("eYfDGGtV",(0x56)) .. br0fq("fDzGWeGA",(0x56)) .. br0fq("fDGWtzGc",(0x56)) .. br0fq("GqGAGW",(0x56))),(V8f("zcbGbYXRqVXfsbcfVtVzVVVcsWRX",(0xf0))),(WOio("etWYXWbsbfqYqtVcsGfG",(0x9f))),(awi("zqzWbAbXbsqzzDWzYeYfVssqsGYR",(0xbe))),(mw2zn("bzzsWetYeDVtRDtWDcDW",(0x19))),(WOio("GDDtRGGWDctVeXetWWYV",(0x34))),(V8f("YGYVstVzcVfqAVAscADG",(0xd6))),(zoY("XWqRqeqfqAqqDfAVVRsbsbVs",(0x76))),(br0fq("YXXRXYqWYcXRYeqVqRcz",(0xb4))),(V8f("AbAccYAcDztDRDRDDsDffGeX",(0xa1))),(WOio("VsDeRqGfADRWeWtDzRzf",(0x31))),(V8f("VVbDXXqAqeVRYGVtsecq",(0xff))),(zoY("VADADDDDsqGeDeRqRGDX",(0x9d))),(zoY("YYXfbDbbbstXYXYfqfqcYGYRqW",(0x64))),(V8f("zWGqGfeztAzXWAWXzzXG",(0x56))),(WOio("btssVAczAffWfWRsfsGRfVeceX",(0xef))),(V8f("GXGeGXtVtzeezD",(0x78)) .. V8f("zqfctzWsXWebtR",(0x78)) .. V8f("fbGVGVGYGfeVzf",(0x78))),(mw2zn("WfADAteWAqVcYDtfWzqq",(0xad))),(WOio("fWGRfVestW",(0x51)) .. WOio("RDGXGzeGbD",(0x51)) .. WOio("fzGXGXXAWG",(0x51)) .. WOio("RtftGzeqtV",(0x51)) .. WOio("Dz",(0x51))),(br0fq("ctseAVADAzGRRDcfRWRcRG",(0xff))),(WOio("YsbXbGYtXYVRVsARAqGY",(0xb8))),(V8f("qWqAqDYXstRcYfsbscstcc",(0xea))),(br0fq("tsGtfVGYfYbXeVtAeWebeW",(0x48))),(br0fq("szYzYeVWssYAVGVqVADe",(0xd2))),(V8f("sXAzADceRctbcWRfRcDGtb",(0xb1))),(V8f("DtRVfWDVfVtVzGfDtstqeAzG",(0x76))),(mw2zn("GfWbffessWWfWqqeYctXcD",(0x76))),(mw2zn("WseVWszVqsDAcDtVzscsWsWc",(0xe0))),(V8f("bXbcXbqzVccqqqYXYDsG",(0x6))),(zoY("YDXAXqXebcYfXsbRXXXYee",(0x5f))),(zoY("ecWcWDbVeRYDXzXfXGbz",(0xda))),(awi("WVecWGbtbAWDtYXXqXYXXb",(0xec))),(mw2zn("DVDAXVeYbbGtWezGRDqV",(0xd2))),(awi("VRYGszAbAfseqccsRsDscV",(0x88))),(WOio("zGeAztWfWRXetVXsqeYV",(0x7c))),(V8f("RtVbVRAesVRzcWcYRtDR",(0xc8))),(mw2zn("DqAWbzYVRcbqAXttffYV",(0x13))),(br0fq("ARVYszsGfsRcAccYctcWcfcDRz",(0xf1))),(mw2zn("RAGGctttYWfeXXWbGYYX",(0xcf))),(mw2zn("qVYXffqAcbbeRAYXzbYDfqWWsf",(0xf5))),(WOio("GYGWGVtDeXtDWWqsYbXAbRqeqDVs",(0x4e))),(WOio("XWstVYcqVzctDDDVfAAW",(0xec))),(awi("YqYWVAVDsDYsXAcYcAcARfDsDXRR",(0x7e))),(WOio("cbcecVARDGVqRAfteftcttWA",(0xb))),(WOio("sbDARDGtDDtAeYeqWRYV",(0x32))),(WOio("qzbVqzqXstRGcecsAsRWRcDz",(0xc2))),(mw2zn("WtqYRRszqsfRtefcseDqeDft",(0x2a))),(WOio("YeYeqtsYAtsecWcsRsVz",(0xcd))),(br0fq("sAVYVWstsXfqcVAbcbAecAcW",(0xe9))),(V8f("WfbWzXXbXtYtAAqXqRqAYcsA",(0xb))),(awi("AfGVttGcebGseAWXWRWt",(0x2b))),(mw2zn("VRfbWfDqteGcDYeAWXcDbYRD",(0x7))),(awi("XtbRqsXAqfXfzbVssWAbAzsb",(0xb6))),(zoY("YfbfbGbVbGqfYDqqqqzR",(0xe9))),(zoY("VGcWAzcGcRfDssAcAXcVDcRs",(0x10))),(zoY("VbsDsWszszfYGXGVAqctcsfXAGARcqDYRsDcRzRt",(0x8)) .. zoY("VsscVXVRVfAscGcsAtGGADAbAXfActDfRcsbRXDt",(0x8)) .. zoY("sfVtsqsYstcRAsAzceczAYAXfYVzVYstDeDVDGDD",(0x8)) .. zoY("RzcAVzsesqcVAVVVsRcfcfsbscAtcqRcDXDYDeRt",(0x8))),(mw2zn("DtbeYfXfYDVDtcfcYc",(0xf1))),(awi("RVDcDYfcGcDAcAGzGGGA",(0x42))),(WOio("zczfWG",(0x8a))),(awi("XAqDqsYDVDqRsRAVVz",(0xb9))),(zoY("DRGWGbGsGtftfDGcfWRbGXeb",(0xaf))),(WOio("sGcfctGADXGXfDeeeq",(0x18))),(br0fq("sqVAYRVXcWAWAqAVAq",(0xe6))),(zoY("RtGDGADD",(0x8e))),(br0fq("beWAzAWYbtzVzR",(0x8d))),(mw2zn("tzesfGGXGAAtfYtGWY",(0xda))),(mw2zn("VeDsAefsstVcstzVDz",(0x78))),(awi("qbYYYzVYsYYqAqcWVD",(0xaf))),(V8f("eteVWReGzfzAXD",(0x4b))),(mw2zn("DbsYeVbcfDGRRXstXqqX",(0xce))),(mw2zn("bAcsfqfXczGWYfRRWs",(0x82))),(WOio("sVAbARDGRbGqfDtDeqWWWDWW",(0x18))),(V8f("WXzsWRbcbYqAXeXXVA",(0x29))),(zoY("AtsbsqsGAbVbVtcAct",(0x4))),(br0fq("GcfADfGVzezz",(0x4a))),(awi("RXfb",(0x33))),(zoY("fWRzRDDtRzDeDz",(0xa5))),(mw2zn("stbeRfRGRDtRYADsbR",(0xb1))),(V8f("YtYVsA",(0xa))),(V8f("GztYGAeseXzVeGWzXV",(0x5b))),(zoY("tbXDzf",(0x6c))),(awi("WbWRWVbXzqbAzY",(0x10))),(mw2zn("ttcGXGtG",(0xf2)) .. mw2zn("teRGtDbA",(0xf2)) .. mw2zn("qeADccXc",(0xf2)) .. mw2zn("ceqfDDec",(0xf2)) .. mw2zn("WccVtG",(0xf2))),(WOio("Rf",(0x7))),(WOio("GzDAfRDGffebeezfzR",(0x3c))),(awi("VAVqAzsbAVsXcfRAAX",(0x97))),(WOio("XAqbsAVese",(0xd9))),(WOio("RzWAzRYGeeWDXDXVqA",(0x6c))),(awi("DWDADXfeRX",(0x75))),(V8f("tRebWsWDXszzzYqR",(0x47))),(WOio("AzcDAcDqRGRGGWGbeDWcWAzc",(0x11))),(WOio("DGGfGtzttfzRzGbc",(0x58))),(WOio("qGbcXsqtbcscVGVXcG",(0xb7))),(WOio("DWeDeDzGYRYb",(0x71))),(V8f("YfVqAV",(0xfc))),(zoY("bzqbqqYeqeYzcDszsDVqVq",(0xf6))),(WOio("RWfDeceRzVWWqzYXbeYsYRYq",(0x61))),(zoY("ctVY",(0xb6))),(br0fq("feRADARYftDVDR",(0x2d))),(awi("eDWbzVzbXtXVXYzcWt",(0xf7))),(awi("AsceARcVsRRqDYfzRb",(0x7a))),(zoY("cesRsRVsRAAbVRVbADAG",(0x83))),(awi("VYAq",(0x71))),(zoY("bAYcYXqVqcYsYc",(0x71))),(zoY("YttsWzzbztWtXtXVXD",(0x56))),(V8f("bbbRqeqXseYYYbYAVzsqsXRe",(0xf3))),(br0fq("bVWVzXWfzezYbqVGYeXeXsXtXb",(0x88))),(V8f("GsfA",(0xee))),(mw2zn("RDAAYqWbXteGqs",(0x93))),(V8f("zcbbbtXbbVXtqeVDcV",(0x20))),(br0fq("sAYeYsAcVcszVAVf",(0xdb))),(br0fq("YAYGVbsG",(0x96))),(WOio("sDARDWDGGRGftR",(0x25))),(WOio("RVsGAYcWRtRqGbfffX",(0xa))),(br0fq("fsRtRVGADAfWDsDD",(0x2a))),(WOio("VGRfRtftGffRtGec",(0x28))),(br0fq("eVtGeYbRWDeetXeYesbbeDeGztWA",(0x59))),(zoY("zRtXteeVeA",(0x41))),(mw2zn("DfVeRWzbGXRsecqRDGbzVWzbDX",(0x7e))),(WOio("YYbeYYqWqzscVqAVAsVYRqRG",(0xbd))),(awi("WXWzzVzfecbAXtqqXfbqYcVYqW",(0xda))),(mw2zn("DfDeDtYzettbzXYYDX",(0x6f))),(V8f("eXeGGWfbGRes",(0x8c))),(V8f("qXqDVG",(0x15))),(br0fq("qbYG",(0x80))),(br0fq("ebGDtDGAeztctG",(0x60))),(V8f("XAqzXGYzqYqGVtARDY",(0x1))),(br0fq("szYXVRseVDADAtsVssAccqcs",(0xe3))),(br0fq("tDfbfReDteGXtYtszbtDtGWteA",(0x4e))),(V8f("ceAW",(0x36))),(mw2zn("ffWbYcRtsYqDDt",(0x2a))),(awi("WczWbqbWXfqqqXbsWf",(0xe9))),(V8f("WYzszbzfYeXWXRXqqfsqYeYXAA",(0x9))),(V8f("GfettceXbVWszzWDbXqDbVbRVe",(0x32))),(V8f("YWVbYGVscRsDAYAecsfetRfzfYGR",(0xb7))),(WOio("eWzXbGbbXb",(0x9e))),(br0fq("tqDDfXeqGAfftttWWDtqtVesez",(0x47))),(br0fq("fWRtRWRYDqRffeDXfVtAfeGW",(0x20))),(zoY("WeeWWfeGzDWzzcWztAzczzWAzb",(0xcc))),(br0fq("fXDsRcDbteGeGXGYGX",(0x35))),(br0fq("DDRRRtDAezeX",(0x2c))),(V8f("WtWVbA",(0x5a))),(zoY("tWYbYbqtbsXXXDXezc",(0xe9))),(mw2zn("GsAf",(0x53))),(V8f("GtGVtRGGefeAzD",(0x6b))),(awi("DzDAfffAtqtftDGeDq",(0x41))),(V8f("fsGWGzfDGVtRWXeeWeWVeDbY",(0x5d))),(V8f("fsGcGqttzzebefeVztXVzzzYqR",(0x47))),(zoY("XVYG",(0x42))),(WOio("qsbtYfqcqtVAsV",(0xb9))),(zoY("tqqYbsqfqfYqYAYWqc",(0x6b))),(zoY("VccVcVVeAYRsDXDXGtReRXRbDf",(0x17))),(V8f("VeszVfsVRcARcqctRVGtRcRGtb",(0xaf))),(V8f("fVAGRzcVRYDeGf",(0xb4))),(V8f("tRDWfqDcfAGbWe",(0x91))),(WOio("qGbfbtWzctVXczcVAYRY",(0xc8))),(V8f("AtcbAscVRWfGRRDttX",(0xae))),(awi("DYfRRYfDtbGReztGWWWczeez",(0x26))),(br0fq("AtYYYGAfVDVGVRAzsc",(0xe1))),(zoY("GqGAfbfDDAGWGWfVfq",(0x2d))),(awi("sfAbfeGGGYfA",(0x60))),(zoY("tVzqWq",(0x50))),(V8f("tADtfbDsfVGWeG",(0x93))),(awi("qRqVVzVbVAqDXtsfcYcYsq",(0xa3))),(br0fq("qcVq",(0x87))),(br0fq("GGfVGVfXGfGqGA",(0x4b))),(awi("cfRXDsDXGeGsGVDRRe",(0x56))),(awi("zeYAYqsesWsVYc",(0xc2))),(V8f("eAWfWzzWzRqssqXsXGYs",(0x2d))),(mw2zn("tsXq",(0xab))),(zoY("XVqsqzVqssVcVX",(0x7a))),(zoY("YAezzDWWzAWAWqWqWY",(0x51))),(WOio("XYYqVVADcWcfczDWDV",(0xe0))),(V8f("cbAXARcz",(0x25))),(awi("tGeYezztWezXWW",(0x25))),(V8f("cVRecDDeRXRDDftAzX",(0xa3))),(br0fq("eVfGGYWqtXtYtbecez",(0x59))),(WOio("YsXRXWXzqbsbssVbAq",(0xb6))),(V8f("GAGftXWY",(0x7d))),(awi("qGqDVWVVqXsbsWsGsXqRAXceAR",(0x90))),(zoY("qcXVXVYYbYYfYtXGqbqqYsYs",(0x67))),(WOio("DbftettzttzAWsbsbAqqqeqf",(0x5c))),(awi("zYzXbAXtWDXRXAqYXDVbstqc",(0xd1))),(V8f("ffGRtqtfWAtstRWqzf",(0x66))),(zoY("XcqRYVsARDRD",(0xfa))),(awi("VzVcYs",(0xd2))),(WOio("GRRX",(0x16))),(V8f("AtAVcRAGRfRAfD",(0xbb))),(awi("AccWRqRWDffqfXRsAf",(0x69))),(mw2zn("GRVtWqfcbzbbRcqfcqfsYfGt",(0x5b))),(br0fq("fc",(0x7))),(V8f("qYqGVzYqsXsecb",(0xf4))),(mw2zn("tzesfGGXGAAtfYtGWY",(0xda))),(mw2zn("ARDbRfDYWzXVfzeAVqGDqqGR",(0x57))),(br0fq("zGeqefbezzzRzqqezAzRbDbY",(0x80))),(V8f("qVqRYzsX",(0xf))),(WOio("cbcYVYfAfGDXRWGARGtfeAtcWe",(0x1))),(V8f("ezWXWtWAXDzfXtXzqDXqXAVG",(0x24))),(zoY("zAeReftztftqtYeetbeAWGzf",(0x42))),(V8f("zfXtbcXXVVqsYcYfsVVeVXcA",(0xf9))),(awi("XcXDqzqcXGstsDszVc",(0xc0))),(awi("sXscDVGqfffe",(0x69))),(WOio("XAqfVb",(0xe4))),(mw2zn("DGcD",(0x40))),(V8f("zRbbXVbcqAqqVs",(0x1f))),(mw2zn("tVteGqGGVXARfWtsWb",(0xd9))),(mw2zn("fVeDztqbYczDRefXAAqRYtYY",(0xdc))),(zoY("Vf",(0x27))),(mw2zn("fRcttXsVDDbebq",(0xbc))),(V8f("qzqRqVYRYtYVVscXft",(0xf8))),(WOio("GAReDXRAffeGeDWWWXzGXbbb",(0x33))),(mw2zn("cRcttqXcRzebfcYfYqYssfVt",(0x2b))),(awi("WRzVbeWG",(0x1c))),(mw2zn("VADesqeRDefscGYXcVeXsbzfDe",(0x7a))),(awi("GXGztVtffceAeVWXecbWbfWs",(0x13))),(awi("zWbYWWbVXGXYqfqAYDVqVRqf",(0xcb))),(zoY("GGRbRbfzRcRARbfzDtfAGXfD",(0x21))),(br0fq("tsGDfGGVWXeXeseces",(0x59))),(awi("YWYVcXDzRccf",(0x8c))),(zoY("WWeRtt",(0xc3))),(V8f("XcbR",(0x8c))),(awi("esWeeDzAWczGWR",(0x1b))),(V8f("zsbWzfXWbqbfXGVccq",(0x22))),(mw2zn("VVVXttcRccfXYeGDRAzbbtfG",(0x44))),(br0fq("bA",(0x66))),(V8f("cXcDDeRbfzDGtW",(0xa6))),(br0fq("XqzYeYeWeqWfWqzqzs",(0x72))),(br0fq("GYRfDqGsfcGbffesGWGbtXGG",(0x38))),(V8f("XYqsqbqfAeVWsbsYcesAsfDz",(0xe0))),(V8f("AVcRcbcRRVRfGYWctWtqec",(0x98))),(V8f("tqtGeVetebWzWzWDbR",(0x55))),(br0fq("zttVeXWq",(0x74)) .. br0fq("tAtfesWz",(0x74)) .. br0fq("Wqtfezez",(0x74)) .. br0fq("WVeRetez",(0x74))),(awi("qbqtYVVtVbVfYXAeADVV",(0xb4))),(zoY("WtzqztzXzbzRzezGWfttzeWV",(0xcd))),(awi("XzXXXcqzXYVVsXVcVz",(0xc8))),(WOio("fRfGGGRGeAtqWVzAWbbq",(0x49))),(mw2zn("RsXXbe",(0xbc))),(zoY("DqcYsssfsfVqVAVWcc",(0x3))),(awi("XfqXqRVbstseAeAYsV",(0xb6))),(V8f("btXbbRXbqtqqVGYzYYAR",(0x7))),(WOio("RYWqzVYceDWbXXtYXVqVqeVtsW",(0x70))),(mw2zn("fsRsWsYVVVbseVVsRA",(0x40))),(zoY("VRcbDzDADqDA",(0x9c)) .. zoY("ADAXfRDbDYRe",(0x9c)) .. zoY("sbAtRRRG",(0x9c))),(WOio("YbXYqYXssVseVeczAVRGDcDe",(0xc1))),(awi("RWDYcWDVfGfYGfGAtDeqeRGf",(0x3b))),(br0fq("VbYVqAYzAtstsbsqsb",(0xd4))),(zoY("AzststVfcGcqcqcbAGcVcRcq",(0x8b))),(WOio("DqRbGR",(0xfc))),(WOio("XRWctcWqzRXAbtbWYe",(0x76))),(WOio("RAGGGeeDeAWRWfWeXt",(0x55))),(WOio("tqbXXsbGqAqzsYVDcAcDcXRY",(0xaf))),(awi("ceRYAfVsRWRfRs",(0x73))),(zoY("RGGAftfbGGGsfYftfX",(0xb2))),(V8f("qRqYqqsA",(0x16)) .. V8f("qsqcqRYb",(0x16)) .. V8f("XsqXqRst",(0x16)) .. V8f("XsqWYAsW",(0x16))),(br0fq("VeXVqtVYqAYR",(0xc2))),(awi("GqtcfqtRWzeczWWfbebAXtzW",(0x7))),(WOio("WbtqWfzDYtbfbtYtqb",(0x82))),(br0fq("sVqGYYsfVesz",(0xd9))),(zoY("AbARXf",(0x3c))),(br0fq("VWqzbzzfbWXAXWqWqX",(0x9e))),(WOio("GcGtftfftceczGzWWe",(0x46))),(awi("XXqcXWYDVsqb",(0xd8))),(zoY("XsqbYAqfYeVGsDsAsz",(0x77))),(WOio("qqbXXsDRAWVcAYAsDRRc",(0xcf))),(zoY("VsAVRRDADGDtsWfqDGRXRYRDRb",(0x9c))),(awi("WfbezDXeqebtqXYtYzVDVDYAAqcWVD",(0xaf))),(br0fq("VtXfqtqXYbqRYGYzVqAVYGst",(0xbe))),(br0fq("RtsYsGRYctARRWReRVfsRbDtftDVfY",(0x1))),(br0fq("qWXqbVXeYfqfYWYbYW",(0xb2))),(zoY("GDDbDRDt",(0x9f))),(V8f("ztzAtDGGeYzb",(0x71))),(awi("ctcVAq",(0xa5))),(WOio("RfReGbRD",(0x4))),(br0fq("eGtVeVtXefeqeA",(0x6b))),(mw2zn("esfb",(0x19))),(mw2zn("ftXcRWWDzXVDqqzebVXWeAYYcDfqcR",(0x17))),(WOio("zWesWDeDWAbbbVYcqAbcVqVbcAAtAX",(0x7b))),(V8f("tVeeeAeWeqWXWXWGbf",(0x53))),(mw2zn("YffcAXftGczYzWqsXXttbf",(0xe5))),(V8f("AYAbcVcbcbfXeXDYDXDXDffbGqec",(0x92))),(awi("RtcfAsDYfzcf",(0x7e)) .. awi("cGsfRzDXfXfR",(0x7e)) .. awi("RWDXDefX",(0x7e))),(awi("XGYbbGYXVRVbscsYAAczcssc",(0x9e))),(WOio("RYtqeVetWYzX",(0x70)) .. WOio("GetttqzftYzW",(0x70)) .. WOio("ffebtqzG",(0x70))),(awi("eGWeWYWGWzXbqeXYbG",(0xfc))),(mw2zn("DsADcesY",(0x5c))),(mw2zn("sqRGcXbDqYRD",(0x7))),(awi("sRAbsW",(0xb9))),(br0fq("AzAVADRV",(0xbf))),(br0fq("RtAscsAqcGcYcc",(0xc))),(zoY("tqqf",(0xeb))),(zoY("fcDVDVff",(0xa7)) .. zoY("RYDGDcDt",(0xa7)) .. zoY("RtRffeDq",(0xa7)) .. zoY("RWRARqRe",(0xa7))),(mw2zn("AcDtcVez",(0xb8)) .. mw2zn("bVftRVDe",(0xb8)) .. mw2zn("WVbzDsAe",(0xb8)) .. mw2zn("XszessVe",(0xb8))),(WOio("zbzszcXYXRXWYbqcsf",(0x8f))),(V8f("sfAfAtcWcqfseqfDGetq",(0xad))),(awi("tWtWWtefWAtY",(0x36)) .. awi("tWtWezeVGRfe",(0x36)) .. awi("ebefWezb",(0x36))),(WOio("fVDzfzRttctzWXzYWc",(0x45))),(zoY("zfeteAeGeWtWtceXttWqWczW",(0x40))),(awi("VcVcAsAYczstRzRGAA",(0x92))),(awi("RARRDWDARfGGtRtWGA",(0x51))),(mw2zn("WXetRGWV",(0xe3))),(V8f("bsXzWqeVztbD",(0x58))),(awi("qDYXqz",(0xe8))),(awi("tcWAzzzR",(0xdb))),(br0fq("zqeGWGeRzXWDze",(0x82))),(WOio("tfqR",(0xc4))),(br0fq("AVYGVYcqVGsYseAcAY",(0xe9))),(V8f("VqsqVVsAsfDeAfcWfY",(0xcc))),(zoY("YcbqXbbVXzqDYcYbYe",(0xe8))),(V8f("qzqbqWqRqfYqVYVGssszcRGzRARffz",(0xd0))),(mw2zn("tAesGqbbAzYefGXRzV",(0xc2)) .. mw2zn("qctsAYcXtWqzccbDAc",(0xc2))),(mw2zn("bGRVqbDfbARXbezAGYAeqfXYtWbf",(0xe5))),(zoY("RfftfAfGfWeWectXetzqectW",(0xb8))),(WOio("zWesWDttzeXzbeYXYRYqsAsAcWAD",(0x7b))),(zoY("stAbRqRGGbDbDtRARt",(0x1c))),(WOio("RseWebtq",(0x68))),(br0fq("qtbGbzXDsqsV",(0xaf))),(zoY("VWcRAt",(0x13))),(zoY("XVXXXWqX",(0xc2))),(awi("bXbDbsqqXYqcXV",(0xef))),(mw2zn("VcAD",(0x50))),(zoY("cGVbVbAesRVfVtVRseAcczAccGct",(0x1))),(br0fq("qezVbtqXbVXAXRqtXcXGqsqcYsVb",(0xa2))),(awi("DRfzfAtWtftGeGWXeq",(0x38))),(br0fq("fWDsfeeqGADRRGfsfe",(0x23)) .. br0fq("RbRYRDeqGXRfDtfeDc",(0x23)) .. br0fq("tYfVRRDXRGDcDz",(0x23))),(WOio("GRDbDXGYfYeGtA",(0x35)) .. WOio("DsstfXfbGReXec",(0x35)) .. WOio("sDGbRqGYfXeseD",(0x35))),(V8f("bVqeVcqzqYsR",(0x17)) .. V8f("bRYGqYYtqRVt",(0x17)) .. V8f("XDqtVVXGYeqR",(0x17)) .. V8f("qeYXYX",(0x17))),(V8f("eqeebqztWsbezAbfbcXWXRVA",(0x2c))),(awi("fbRAtWtffs",(0x53)) .. awi("fXfRttGReA",(0x53)) .. awi("GbGWtYtDfA",(0x53)) .. awi("fXGXGzttfV",(0x53)) .. awi("eq",(0x53))),(WOio("bcYYYDVRAYcGczAeDc",(0xd3))),(WOio("cXVqcVAA",(0xfc))),(mw2zn("eVzWcetAfXtR",(0xc6))),(zoY("zRtAeW",(0x4a))),(awi("WsbVXeXA",(0xbd))),(WOio("szDARVfXfAGttq",(0x2f))),(V8f("zXqs",(0x6f))),(awi("fYDfRbGRtVfz",(0x59)) .. awi("fzRtfVfGtzGG",(0x59)) .. awi("DWDGRYttGfez",(0x59)) .. awi("GfGAtA",(0x59))),(WOio("fefbGAzRebeX",(0x4e)) .. WOio("RXGsfseVzqee",(0x4e)) .. WOio("DeGfGfzseXtW",(0x4e)) .. WOio("RVGWGV",(0x4e))),(awi("eteYefzqbWbzXzXsbA",(0x4))),(mw2zn("eeWeXWettetYzbXb",(0xff))),(WOio("tVXsXVqAYbYqDYVXccGtVq",(0xad)) .. WOio("WcXtbAYtYWqesAVGczAb",(0xad))),(V8f("AVsfAWDDcXcsff",(0xc5))),(br0fq("sqYbYqYcVAVWsXVssRcfsXAq",(0xd4))),(V8f("GqfRGtWctztYzR",(0x77))),(WOio("tAzbzRbzqqYRYWqqsA",(0x94))),(awi("sfAqcAsY",(0xa3))),(V8f("ecWXGVfAtWeG",(0x86))),(mw2zn("fDtYcD",(0x7))),(WOio("eDettzeR",(0xb5))),(mw2zn("zzXqVVDRAffzsY",(0x6d))),(WOio("WYcY",(0xeb))),(br0fq("WRtztczGeteVWf",(0x6d))),(zoY("tGzbzbttbcbsXs",(0xd9))),(zoY("GcRqDbRVDzfDGcGbGe",(0x28))),(mw2zn("zeVcYXsGYVDetDAYqtWAVbDD",(0xf6))),(zoY("zYzWWVzRWYWeWGWVWD",(0xce))),(V8f("RffqfstfzRezeYWR",(0x87))),(zoY("bcqqYzsXAAsqVqVX",(0xfb))),(zoY("DsftfqftRAfV",(0xb2)) .. zoY("fAGVDtfzfDGz",(0xb2)) .. zoY("GDDtGGfDfsGc",(0xb2))),(WOio("WYzeWYXWXzbcYqYVsscYsqcG",(0x8d))),(br0fq("bVeGWYXXzRbXzs",(0x89))),(WOio("GbGqGftDWtzfztWtXb",(0x52))),(zoY("DcGAGqfA",(0xb2))),(zoY("YzYbqtYWWXWX",(0x6e))),(br0fq("csAzAY",(0x9))),(WOio("WtDzRqDz",(0xf2))),(mw2zn("VffbscbtGYWDGt",(0xa))),(V8f("scRG",(0x9))),(mw2zn("seGzbWzYYXsqVb",(0x2f))),(zoY("YebWXfqRbDbbXt",(0xe4))),(WOio("GYGDGXtfeVtezGezbAbsqD",(0x51))),(mw2zn("ARzeYbbAzDRefbRVbRDebq",(0xdc))),(awi("qYqGqcVVYsVDYA",(0xcd))),(mw2zn("ztcWezWYGXsYRb",(0xbf))),(zoY("bWqVYAqcqD",(0xf6)) .. zoY("YzqRYfqWqt",(0xf6)) .. zoY("bzYsqXYXqX",(0xf6)) .. zoY("YYqV",(0xf6))),(mw2zn("teVfWRes",(0xc2))),(awi("WzWAzebsXXXqqqqRXD",(0xf1))),(awi("fAGAGfGttceXWGzbbteY",(0x23))),(mw2zn("etGAtXetsRDqezDG",(0x15))),(mw2zn("GczDVefWVbYVfRAfsWbY",(0x8d))),(V8f("RtRADsfDftDRGXGeee",(0x94))),(zoY("fYDfDcRXRRDq",(0x24))),(WOio("sXDGDDRRGAfXeVeVzA",(0x2b)) .. WOio("AzfsDsRGfefYefts",(0x2b))),(mw2zn("qWtezGsDWVtsRqqXzWRWGfWDtV",(0xc2))),(WOio("qAbfqfYDqD",(0xba)) .. WOio("XcbAqAYbqt",(0xba)) .. WOio("qcXGYeqzqX",(0xba)) .. WOio("XGbf",(0xba))),(V8f("RqDzDGfttqfGfDtAtWWqtRWWzc",(0x6a))),(V8f("DzDRDDDYfWGqtGGctceWtYze",(0x73))),(zoY("zGtRtAtqtzWszGzzYbezWeWAzR",(0xc8))),(br0fq("DWRVRARfDsDXfeGVfcGbfq",(0x24))),(zoY("eAzAzzzcqRWVzWWWzXeD",(0xd2)) .. zoY("tfztzAWqWGWXWzetWXXR",(0xd2)) .. zoY("WRYXWqWqWVWVWDqzWbXb",(0xd2)) .. zoY("WRztzGzAWYWVWVqW",(0xd2))),(WOio("RWettWetzqWbXfXX",(0x67))),(WOio("tWXWXXYRXRsfVtse",(0xb2))),(mw2zn("XczqAXAezDeV",(0xd3))),(br0fq("eWfqGqfDGAtYtzXqXbeteqeYqVYbzezD",(0x4f)) .. br0fq("fefzfAbWtXtYGGtetceGqXbYbsWWzVze",(0x4f)) .. br0fq("ffzVGRfftqGYXezbeAtDWtzAWfWWWXYD",(0x4f))),(br0fq("DAcWRXcYetfeRzDA",(0x18)) .. br0fq("cYcztqDVRtDtDXDc",(0x18))),(zoY("YbXAbAXbXstGXVbRXbbGbeYeqG",(0xdf)) .. zoY("efXGXDXfXzXctttsXWXbbXYVYb",(0xdf)) .. zoY("efXGXeXYXzXcbDbXbDbWbfzz",(0xdf))),(WOio("qGXfbbqeqfVRVW",(0xb3))),(mw2zn("YtsGqDfV",(0x32))),(br0fq("sYYGVbVb",(0xe5))),(awi("cVcRRXce",(0x98))),(mw2zn("eVqtzseW",(0xe8))),(WOio("YcYzqtYq",(0xc9))),(mw2zn("eeGYADDWtVGGeqYcbeRYYRRt",(0x7a))),(zoY("efWYWszRWY",(0x57)) .. zoY("zRqceRzWWY",(0x57)) .. zoY("WcWXqVeqzW",(0x57)) .. zoY("WcWfWR",(0x57))),(awi("RDDeDARq",(0x83))),(WOio("VDAYAcfcRffRfYfDebtG",(0x13))),(WOio("tfzsWfbz",(0x95)) .. WOio("zezezYXG",(0x95)) .. WOio("zWzfeeXY",(0x95)) .. WOio("zszszqbX",(0x95))),(WOio("VVAYARReRcGc",(0x17)) .. WOio("AGAYAfDAGXGc",(0x17)) .. WOio("cGAYcbRY",(0x17))),(br0fq("ftDsDffYfsWYzYzRGfebtzXeeDWteAWcWzzcWDzbbYzGXzbRXWXeqXqeqtAcYcYb",(0x44)) .. br0fq("DcefeefsGbtDGetAtWzettefecXRbqefzqqfXRbqzszDYXbYbRqbqYqbVVqAsWcb",(0x44)) .. br0fq("DqfVfRfbWDGstetAtRtWbceWWzWtWtqbXWzRWGzzqczDbWXAXDXAsRqzXGYV",(0x44))),(zoY("eXzbWGbGXf",(0xdb))),(zoY("sqDtDzDX",(0x9d))),(mw2zn("WsbszsDVesbVssXAbDDscseVzA",(0xf0))),(WOio("WWzqzVXtetqYYGYAVVVfVRcqAD",(0x8e))),(zoY("VRAqcqARsfGGDeRqRqRfRWRARz",(0x19))),(zoY("RetVtfeVXbzY",(0xbe)) .. zoY("fetGeYXYzVeb",(0xbe)) .. zoY("fetseWeWtq",(0xbe))),(mw2zn("qDbesVGeqczXAsRtGVRz",(0x28)) .. mw2zn("ResVeztDWeVsGecstz",(0x28))),(zoY("fcDWDtRfcfDD",(0xa9)) .. zoY("RcDXRsVeRDGV",(0xa9)) .. zoY("DVRqDbVeDzGf",(0xa9)) .. zoY("DfRqRV",(0xa9))),(awi("RGRcDeDsDbAAtWeteAfG",(0x49))),(mw2zn("RqfYAYYeeWDzftReVfVRsVVDecqAtA",(0xe1))),(WOio("DtGetztX",(0x61)) .. WOio("ceDzeqeV",(0x61)) .. WOio("GXfeesbA",(0x61)) .. WOio("RWGzeVeV",(0x61)) .. WOio("GX",(0x61))),(V8f("tRtXeDWtWAeAzXWGqeVGbYbsbGVA",(0x2d))),(V8f("YAYAYfAbDcszsXscDq",(0xe1))),(awi("RscRcYVDfeGefsGsfDRzecWszztV",(0x30))),(WOio("sRAXcYDsVsDAff",(0x15)) .. WOio("AGcDfzGYRYGcfA",(0x15)) .. WOio("ceGtsbDGRYGcGR",(0x15))),(zoY("DbfDeGtWeDtYte",(0x3c))),(WOio("qRbfYtYfcsVeVsAz",(0xc4))),(mw2zn("btRWAXDYYsGccDGRDtczXXYX",(0xae))),(mw2zn("qVeYXXseWtVGWDRs",(0x12))),(awi("AGcYczDtReDXRW",(0x85))),(zoY("WDeReWtRbttfzczXzeWz",(0xc8))),(zoY("DXfbGAfbAVDqfYeRezeYeWXzWztVtc",(0x34))),(V8f("VXYfsqAYfXsDsGAXft",(0xd7)) .. V8f("VRVXVGVfcsGzARcR",(0xd7))),(awi("sRczAccVcfDfDzfsRYAstetGesff",(0x4a))),(awi("AXcXReAcVbDRfAGbRs",(0x6f))),(awi("fYDADXAcGGtGtYeYtcfezsbYXeWq",(0x12))),(WOio("tbWcXcXbbXqeYX",(0x9e))),(awi("YVYGYYqGVDAbscVX",(0xb4))),(awi("XtzzVcssAzYV",(0xc0)) .. awi("qcXszRsWAtsV",(0xc0)) .. awi("VRVfsbAWsA",(0xc0))),(WOio("zAeceXzc",(0x77)) .. WOio("XczDeqzX",(0x77)) .. WOio("eXbfWqzV",(0x77)) .. WOio("eAeDeWze",(0x77)) .. WOio("tV",(0x77))),(WOio("feRefbAqWctDzqzq",(0x45))),(zoY("AcsWstVfGfVscscqcYfGsAGc",(0x9))),(awi("VbVzstseAeAesYqfRqDbDfcz",(0x85))),(awi("DWDsDeccAWGAtVeWfY",(0x51)) .. awi("DWDADXffDzActztstG",(0x51))),(awi("YzVtYYbDsAcececsAfVzDcfsGzRV",(0x70))),(awi("GtRccttVeqWtGX",(0x43)) .. awi("GtDccttYeeeWeX",(0x43)) .. awi("tbtYtYtGeD",(0x43))),(WOio("qzqtYRsbRf",(0xd0)) .. WOio("qzqeYRsAVD",(0xd0)) .. WOio("bszXXcsfVG",(0xd0)) .. WOio("btYtqsVVsA",(0xd0)) .. WOio("Xe",(0xd0))),(zoY("YcbWbtXftfYsbsbRbq",(0x61))),(mw2zn("cAWRDGstszRXVb",(0x7e))),(br0fq("GVDtftDttcfYfGfD",(0x36))),(br0fq("WctzeztzWcWeeGWezWzeWcWc",(0x69))),(zoY("qbbRbbqbXsYcYDqe",(0x6b))),(br0fq("RGcVRVcXRfRqRA",(0x1b))),(V8f("cqcVDtGWeGDYDsDGeA",(0x9d)) .. V8f("cecGRsRcfzfRtfzc",(0x9d))),(br0fq("RqsYsDAYGc",(0x3)) .. br0fq("cbsXctAVGc",(0x3)) .. br0fq("RtAtctAzAV",(0x3)) .. br0fq("AWss",(0x3))),(V8f("bGXeqtYqAGXGYRsV",(0x14))),(zoY("qDXRXWbRttbGYcYbYezeXVzs",(0x68))),(V8f("WfzGbWXeXeqeYccbqRqfYbAG",(0x8))),(WOio("eGWbztXVtAXG",(0x94)) .. WOio("zGWzztXfbqYW",(0x94)) .. WOio("YfttzeXWXsqs",(0x94))),(mw2zn("DzXqtfYbGYRccefbDVDAfXtsDfDt",(0x3b))),(V8f("WDfXfYfDWV",(0x8f)) .. V8f("DffDGAGtWX",(0x8f)) .. V8f("fbfWtYbWGc",(0x8f)) .. V8f("ftfDGDtX",(0x8f))),(V8f("WczAbzzYzfYVAtXVXAqtsc",(0x1c)) .. V8f("WAztzVXeXbXfqqqsVWcR",(0x1c))),(br0fq("fWczcsRzeYfAftDDfY",(0x1f))),(awi("XeXsXXYWqzYYqb",(0xe3))),(mw2zn("VVcWbDWbcesAqXeD",(0xc6))),(mw2zn("zVRDsWDeGstRDtDY",(0x3c)) .. mw2zn("XsRDVeGqtDeDRtDX",(0x3c))),(WOio("RbtDeGzeYeeqXqbsYVztXXRX",(0x6d))),(br0fq("teDWDVfWzqetGY",(0x3e)) .. br0fq("DqDcWRtfGXGtGc",(0x3e)) .. br0fq("WWGYDAfVfVGVGc",(0x3e))),(WOio("qcbXbtYDqX",(0xb3)) .. WOio("eGqqbAzVbt",(0xb3)) .. WOio("XqbqXqqDqX",(0xb3)) .. WOio("XAeWqRqcqY",(0xb3)) .. WOio("XfXRbe",(0xb3))),(WOio("bcYYqssDscceAzctsYGfGWctRXtb",(0xd3)) .. WOio("YtqVqtsqRcsAcVAsDWRbffGsfReV",(0xd3))),(br0fq("zAzeWfztVe",(0x89)) .. br0fq("zsWzYYXqWG",(0x89)) .. br0fq("efeVzWWfVe",(0x89)) .. br0fq("bsWsWAzYzz",(0x89)) .. br0fq("eAWsWVWf",(0x89))),(zoY("czAVcYcAcc",(0xe)) .. zoY("VfGDsRAXcc",(0xe)) .. zoY("sAcVcbGYst",(0xe)) .. zoY("VsctcGcsAY",(0xe)) .. zoY("VscWcb",(0xe))),(zoY("XcYtqGsWszsY",(0xfa)) .. zoY("WVbfqcVcVGVR",(0xfa)) .. zoY("qqqtWWcqVGsX",(0xfa)) .. zoY("qsqcqq",(0xfa))),(mw2zn("tesDccYRWDtAbAXc",(0xe1)) .. mw2zn("GXVfRGVRXRRAfseR",(0xe1)) .. mw2zn("GGYRqDsAtAVA",(0xe1))),(awi("ztzbzXbGzAtGqYYXYGXb",(0xe4))),(zoY("cesVsfVVRbce",(0x86)) .. zoY("VWVVsssbRbAs",(0x86)) .. zoY("seVqVzRYAqsb",(0x86)) .. zoY("VbssVXVs",(0x86))),(br0fq("RARecfRteeGbRRDGDe",(0x19))),(V8f("VAbWbbbAVX",(0x32)) .. V8f("bsbzXzbDVX",(0x32)) .. V8f("beXtbqqcAq",(0x32)) .. V8f("bqXAXV",(0x32))),(zoY("sDARAWcRGtVqAzAcAVfeffDYDsRR",(0x10)) .. zoY("csAcGqsWcqcsAGcXfbsXRRDWDsDs",(0x10))),(V8f("AYqtYtYYqRsq",(0xe)) .. V8f("qtqXVDcRYbsq",(0xe)) .. V8f("YAAfqeqsYfVW",(0xe)) .. V8f("qsqfYcYeVe",(0xe))),(V8f("sXAYAqAbRstbcRcfRbGG",(0xb8))),(br0fq("DYcscsRVeeGbRGRcftWAtVfGGVfR",(0x19))),(WOio("ADAAAqAAsVft",(0x6)) .. WOio("VXczcffXfVRY",(0x6)) .. WOio("VDAqcYcYsVGA",(0x6)) .. WOio("sscAAece",(0x6))),(V8f("stbVbAXtVc",(0x2c)) .. V8f("bcbbbRXtVs",(0x2c)) .. V8f("bGbWYAAXqV",(0x2c)) .. V8f("zRXqYzAXqt",(0x2c)) .. V8f("XDXYqc",(0x2c))),(zoY("eGWfWRzAYWtsWDzcWcqztWXWXbXW",(0x4f))),(V8f("VXVYVDRV",(0xef)) .. V8f("VVsWcYfs",(0xef)) .. V8f("VXcYfWsD",(0xef)) .. V8f("Dbszscsb",(0xef)) .. V8f("VDVDsscf",(0xef))),(br0fq("ftcecYRe",(0x1d)) .. br0fq("teDzcRcc",(0x1d)) .. br0fq("cXtqfbcc",(0x1d)) .. br0fq("cVcWRAcf",(0x1d))),(V8f("cXAsccRzcGRbfRWYDGfefYWW",(0x95))),(awi("RAWWztzAtG",(0x29)) .. awi("tGWYWXzeez",(0x29)) .. awi("efWezetDff",(0x29)) .. awi("zYzz",(0x29))),(zoY("VzRARVDqsqfe",(0x9d)) .. zoY("AzDqDWDcDsRb",(0x9d)) .. zoY("fWGYDDDWDG",(0x9d))),(V8f("bzXcYGAAqWqbqAAX",(0x12)) .. V8f("bzXYXRqzYtsbcGYc",(0x12))),(WOio("bsVfsAVfGbVeDcDGRDcz",(0xea)) .. WOio("bDsVsAVfAbAcDcDfRD",(0xea))),(br0fq("AAYcVeVcDGcXAYscAfAq",(0xe7)) .. br0fq("YXVGVesestsqfscVfe",(0xe7))),(V8f("tbcRcfRbGG",(0xb8)) .. V8f("cGRtcGRbGz",(0xb8)) .. V8f("tbcsRDDbRR",(0xb8)) .. V8f("cfDVGV",(0xb8))),(WOio("WDWAWqWAeVqzYeYDYDDYcfcWAWAtDf",(0x86))),(mw2zn("zsDRztWY",(0xcc)) .. mw2zn("tsVDfzze",(0xcc)) .. mw2zn("RDfRseGX",(0xcc)) .. mw2zn("VVtRXetq",(0xcc)) .. mw2zn("zecX",(0xcc))),(awi("qzYeYcXt",(0xe8)) .. awi("qqXfbRWG",(0xe8)) .. awi("XXbVWqYR",(0xe8)) .. awi("qsqVqYVz",(0xe8)) .. awi("qGVe",(0xe8))),(awi("qfYRVqXc",(0xdd)) .. awi("qzYDXzzA",(0xdd)) .. awi("XWWVVAYf",(0xdd)) .. awi("qzYAVtse",(0xdd))),(zoY("AeAVAfcVGbsWAGAXcfAbARDcDsRc",(0xe))),(mw2zn("bqXesVYtefeXfDWqWR",(0xc7))),(WOio("zeeqWWWqeRYRXYYVqXsbVtReVtcfRVRR",(0x82)) .. WOio("efeYYqtqXAtGYqYDqDDccDVAcDAWRs",(0x82))),(V8f("XDYeqYqYszRfVsstsAcGGeAsAccefR",(0xcb)) .. V8f("XGYbYYYRscDXsYsccqGecWDttqcs",(0xcb))),(mw2zn("DzeqWVXRtfAzcY",(0x4d))),(WOio("ebWqXVXqqeYsqeVc",(0x9c))),(WOio("eXWXXsbsYXYzqXszVRVcAece",(0x9b))),(WOio("bYsYVGAYsWAVDfDA",(0xed))),(br0fq("RtAscsAqcGcYcc",(0xc))),(WOio("cssfAAcffbfYRzfG",(0xfa)) .. WOio("sssGccGesqDqRzGs",(0xfa))),(zoY("bsYtYqstDRAcsYstsXRDcRDb",(0x7a))),(mw2zn("AAqzfWWezRDszWtXGeWfWV",(0xc3)) .. mw2zn("zYeWtezRbAzXGeftRGWA",(0xc3))),(zoY("eVzfWzWqWfeDqfXVebYAbYXG",(0xd8)) .. zoY("zGzRWVWqqtYbbsXcXXXGbA",(0xd8))),(awi("WftcffbqzbtsqqqDYzYDYcVcVDVX",(0xc6)) .. awi("WAzbzYbAbfbfXGqbbVWDVbVbAWAt",(0xc6))),(br0fq("XqbDbAbRsDqfXVARVcqbqRqq",(0xa5)) .. br0fq("bbbtszYbXbXXqWXfXfqDqRYW",(0xa5))),(mw2zn("tDGscXRtGf",(0x34)) .. mw2zn("tDtVtYsXWD",(0x34)) .. mw2zn("cGWDVXReqR",(0x34)) .. mw2zn("RRRszXbeXD",(0x34)) .. mw2zn("VXqeXD",(0x34))),(br0fq("zWeXWWWYWA",(0x81)) .. br0fq("eYqAbbWcWX",(0x81)) .. br0fq("eWeXWeWGYs",(0x81)) .. br0fq("zReYWzzzWc",(0x81)) .. br0fq("We",(0x81))),(zoY("YqqVYsYRYVzz",(0xed)) .. zoY("YqYtzRXbYGqe",(0xed)) .. zoY("bzYVYszsXGqt",(0xed)) .. zoY("bfYfYWYD",(0xed))),(mw2zn("GsDsqsVVsAtDRsWVRVDc",(0x30))),(mw2zn("GAYDtszVAVqc",(0x80)) .. mw2zn("YcYDRVbVAsXV",(0x80)) .. mw2zn("AVXcGDfsbsqs",(0x80)) .. mw2zn("esVscVzV",(0x80))),(mw2zn("zzYeARqsbWGXcttGzs",(0xf3))),(mw2zn("qDczeAcW",(0x59)) .. mw2zn("RDDzXsAb",(0x59)) .. mw2zn("DfGqXcbt",(0x59)) .. mw2zn("YDqWXcVe",(0x59)) .. mw2zn("qAGt",(0x59))),(V8f("YDAWDbVRVfsbRG",(0xe8)) .. V8f("qDVRVVAcfWsDAb",(0xe8)) .. V8f("VeYsVfcAfWsYAc",(0xe8)) .. V8f("YAVRVcVsAffssf",(0xe8))),(awi("YfqRbesVsVAecRAW",(0xa9)) .. awi("VzVcVqsWsAAXVDqf",(0xa9)) .. awi("YDVVVcAXAXsWqf",(0xa9))),(WOio("tVbsXcbDzXXRVsVYVtcV",(0xa9))),(br0fq("GcDDDDfRzXeVGzfGtbbfWRezeRet",(0x3d))),(WOio("zteeWzWXeDYc",(0x81)) .. WOio("eVtVzcqAqDXR",(0x81)) .. WOio("eteDzWzVeDqe",(0x81)) .. WOio("tbteWbzf",(0x81))),(WOio("WcWVWbWReqqA",(0x88)) .. WOio("eGWGWzWqXWts",(0x88)) .. WOio("WfWVzeWGeqqW",(0x88)) .. WOio("tcWszeWDXY",(0x88))),(V8f("GWGtGqWAXztDtGWYbsYqWfztzqYe",(0x46))),(WOio("cfVYsecY",(0xf3)) .. WOio("DGcsVRcb",(0xf3)) .. WOio("szDWAecY",(0xf3)) .. WOio("VAsXVDGV",(0xf3)) .. WOio("cbscVccG",(0xf3))),(V8f("bebfYeAcqzqXqcAq",(0x11)) .. V8f("bbXRXtqWXDsWRtYc",(0x11))),(mw2zn("cesfsDccXVGqsqtYReWfRRDs",(0x32))),(awi("AbGRtAebfs",(0x4f)) .. awi("fsteGGtcfD",(0x4f)) .. awi("GVGctcfYRV",(0x4f)) .. awi("eetD",(0x4f))),(WOio("fWfzGDezbGztzbWeXX",(0x4f)) .. WOio("ReGsGfXRWYtzzfWe",(0x4f))),(WOio("GADcDXGcAYzftReW",(0x37)) .. WOio("DtVffXGXfteDtVeW",(0x37))),(awi("YAVVsWqY",(0xd1)) .. awi("YDYXqzbq",(0xd1)) .. awi("qfXszDsz",(0xd1)) .. awi("YYVbVRsA",(0xd1)) .. awi("VestVY",(0xd1))),(zoY("fGDfDRRAVWDtGffAGzfe",(0x27)) .. zoY("DVRADRRRRDGecRRGAb",(0x27))),(awi("qWzfsqAbAfVz",(0xb5)) .. awi("YAsWVRscARcY",(0xb5)) .. awi("VsYGqGXtAcAY",(0xb5))),(awi("XtXbqRYWqtzXsYszsGVeqWcARVDWAY",(0x91))),(zoY("tXzbbAXbeVYD",(0x5c)) .. zoY("WXWDXWXbbGeX",(0x5c)) .. zoY("eYWWbYbGXtXt",(0x5c))),(WOio("efWYzeXY",(0x93)) .. WOio("YGebWbbA",(0x93)) .. WOio("zWYWtfXs",(0x93)) .. WOio("WczzWfbD",(0x93)) .. WOio("WDzc",(0x93))),(zoY("XeYVYfqVWbbzVcsG",(0xf6)) .. zoY("YbYbWAXbYzqfVRsG",(0xf6))),(mw2zn("WbbzqeDGXDzAVssYAYAYbeVfVRGs",(0x12))),(br0fq("ttDeDYfezX",(0x3d)) .. br0fq("GcfXDsfzzX",(0x3d)) .. br0fq("GXfefADRfD",(0x3d)) .. br0fq("DRDb",(0x3d))),(br0fq("XWWzWszzVYXAXtbDXY",(0x8f))),(WOio("GfRYDeGYAcWDtbtszAWXXzetYYqGYcsD",(0x33)) .. WOio("DeRqVXDYfDXfWXtRzWqAqfXcbAYzYA",(0x33))),(V8f("cARfRbRbGtWcfqfDGYeRbftqtVtfbs",(0x6e)) .. V8f("cRDeDbDsGVzWGbGVezbftGWDqzeq",(0x6e))),(br0fq("DfRYDYRbDDDXDs",(0x2a))),(zoY("qVbqXYbbbfYAqAqe",(0xe9))),(V8f("eXeYWGXeYfzqzVzfYs",(0x3e))),(WOio("tbbDXGYezebWsq",(0xad)) .. WOio("zYXXtcXDYsqeVb",(0xad)) .. WOio("zeeVYGqsYbqess",(0xad))),(mw2zn("qRYDfGsWGq",(0x1d)) .. mw2zn("WscDGftzcq",(0x1d)) .. mw2zn("XAVssfXzRX",(0x1d)) .. mw2zn("DGDzWb",(0x1d))),(br0fq("sDqfYbYfDWcescVG",(0xda)) .. br0fq("YeRzAWYcYDVfVVfe",(0xda)) .. br0fq("seVWYXYsVDVXVz",(0xda))),(zoY("XzYAYVqqWqbXqe",(0x75)) .. zoY("qtqWWRbfYzqDWt",(0x75)) .. zoY("XGqfYGYDqzYeYs",(0x75))),(awi("ssGeGGtsDf",(0x5a)) .. awi("ssfGGDGXfz",(0x5a)) .. awi("fcfYGfGqfR",(0x5a)) .. awi("fVfcGGGXez",(0x5a)) .. awi("tc",(0x5a))),(zoY("XAYRqDqtqRDGAVsqDqcXVWsVVzsz",(0xf7))),(awi("AVcWssYXRcDsDecGAWGAtVeWfY",(0x51))),(WOio("sVcsRcDDVXDffAtReRbbeeWcbfbb",(0x19))),(WOio("YYXRqVqtWWczVsAsAz",(0xbc)) .. WOio("eqqVYtqzWWcYVYAVcD",(0xbc))),(V8f("XXXRqYscRbYfVtsVcAfYsGAeAYfW",(0xd5))),(zoY("fYDqDbGWcADe",(0xab)) .. zoY("RYDeRDcDRsft",(0xab)) .. zoY("RsDeRbcDDYGq",(0xab)) .. zoY("DXDYRXfGfz",(0xab))),(br0fq("VtXeXYqecXsbYfYWYR",(0xbd)) .. br0fq("AeYsqAXRYtqVYqVzYD",(0xbd))),(V8f("AYAGRzcqDXDeGb",(0xb4))),(br0fq("ctVVsVVVRzsGAYAX",(0xee))),(br0fq("WGtYeYtYWGWXWzWXzqzXWGWG",(0x6d))),(mw2zn("qtfRbcsbWbVtWGRV",(0x13))),(WOio("cYcqARcsDqDbfA",(0xb))),(zoY("sfcRAVstAXRGRRDfDYDb",(0x18))),(br0fq("tsDAftfAzfeDtYGctX",(0x46))),(V8f("RRVbVqVRRY",(0xf0)) .. V8f("RRVqVVAtRW",(0xf0)) .. V8f("YVVtsXssRX",(0xf0)) .. V8f("VYVfVzADfV",(0xf0)) .. V8f("sA",(0xf0))),(zoY("DeGVGffVAbRbeWefec",(0xb6)) .. zoY("fbGGfzfbAbRWeWeAtG",(0xb6))),(mw2zn("ttcbYssAfXRsXfst",(0x7b)) .. mw2zn("WXfXVcRGzbfAtcXW",(0x7b)) .. mw2zn("zXzARfXbcseGXt",(0x7b))),(V8f("tRRbRqRRtY",(0xb0)) .. V8f("tRRqRVfttW",(0xb0)) .. V8f("DGezRRRRte",(0xb0)) .. V8f("cARfRqRffY",(0xb0)) .. V8f("RG",(0xb0))),(awi("tbDfzbbWzAWVtcqzYeYcXt",(0xe8)) .. awi("WRzqzsbDbzqeqqqWYsYe",(0xe8))),(zoY("btqqqcqfqqWXXqstDRcGVbVqssss",(0xf4))),(awi("XqqtbYWzYsVYYGqDXtAVcqRtsX",(0xa3))),(WOio("sfAYceDYVcDVGtGqeAbAeczeztbW",(0x13))),(V8f("WbXetstceebR",(0x6b)) .. V8f("GfztXVeWebWR",(0x6b)) .. V8f("GYGftszDqqWe",(0x6b))),(V8f("stsYAWDqGGcsccDzGXWWDADRfWeD",(0x9a))),(br0fq("szqbqAYbRVAYseVX",(0xd0)) .. br0fq("qYcsVcqRYsYcVfDY",(0xd0)) .. br0fq("VYYVqcqGVzYcYs",(0xd0))),(mw2zn("bAWXescfqt",(0x8b)) .. mw2zn("bAtXYsGGet",(0x8b)) .. mw2zn("qGVXesGGAt",(0x8b)) .. mw2zn("sVGGfW",(0x8b))),(br0fq("VtqsYsqqYGYYYc",(0xcc))),(awi("YVYGYYqGVDAbscVX",(0xb4))),(zoY("RAGcGXfVfcGsGc",(0x31))),(V8f("sbsRctAzRWcffe",(0xc7))),(zoY("RWeWeftfzYeDtYec",(0xbe))),(zoY("sqAGAeRbDGRXRY",(0x9b))),(WOio("tfXtXqXRXcqYsYVe",(0xa6))),(awi("fDGzteGYtReeeGGc",(0x3d))),(mw2zn("sscWWAGbXRGYeD",(0xe7))),(zoY("XWqRqGse",(0x7b))),(awi("qVqRYzYbqA",(0xdf)) .. awi("XYqcYcXXYD",(0xdf)) .. awi("bYqcYXYVVR",(0xdf)) .. awi("YeYXYfVt",(0xdf))),(V8f("fYtcRtGAWtDVzqbbfDWWWstW",(0x10))),(zoY("eR",(0x68))),(br0fq("YqVqVYsbVR",(0xe6))),(br0fq("esXsszcsqYccAezR",(0x35))),(awi("eVAtsRGRAWADezXY",(0xc0))),(awi("WqbbVDRG",(0x48))),(awi("zfbbbz",(0xfa))),(V8f("be",(0x87))),(br0fq("RYRADtDADbDfft",(0x30))),(mw2zn("DWAsGYRcYRctDRVYeDszqAAq",(0x27))),(awi("sW",(0x95))),(WOio("qWqDstVbcRcR",(0xe1))),(WOio("eqbRbAqAqW",(0xad))),(V8f("cRcRRVfVeGfXDsGzeY",(0x9d))),(awi("YfsADtAsVzfs",(0xf3))),(mw2zn("DVeeesfz",(0xd8))),(V8f("eWGcRGtszVfb",(0x2e))),(mw2zn("YcDsYf",(0xdf))),(br0fq("tebfXXeebDqW",(0xe3))),(br0fq("fzXebDGXXXzRtbbWbfebqXXc",(0xc8))),(V8f("DbDAftGqGstfbRGGeYeReRWAbz",(0x62))),(zoY("RGGRGAGqGzGsAADtfefttfebeq",(0xb0))),(awi("GAtbtftVeXetfWzGzYbWXWXbbc",(0xff))),(mw2zn("AWqARsRqfcRY",(0x56))),(awi("RbRDDDDGDt",(0x74))),(br0fq("qsXRXAqqqDqeYXYcRbsWVssWVVVfsb",(0xb8))),(awi("WWWRzqztzDzVtAqYXGqAYAYRYz",(0xd7))),(awi("qDqfDz",(0x9))),(awi("DcGWGVtsff",(0x5c))),(mw2zn("cGAXbAXeeYbfzYqsYGqbWcbeDYXDzt",(0xfa))),(V8f("czcscGDXDVfDWcDfGqGcGctsWW",(0x83))),(br0fq("zXVWYc",(0x17))),(awi("qWYWbD",(0xf1))),(V8f("tceeeYWDztbXVzbqbRbbXRqeqeqGVV",(0x1d))),(WOio("ztzzWXXsbRXqzXXGsfVGseccAs",(0x8f))),(zoY("RVcXcbRtVRVe",(0x67))),(mw2zn("ebAYXVRAAGActtszVXtX",(0xde))),(br0fq("ectftReVeGezWYWDYqbbzcbbzAbtbq",(0x6a))),(br0fq("AeGffRcWftfXRtWttf",(0x83))),(zoY("VWDcfDccDbGWctfAGXAfRWfb",(0xcb))),(mw2zn("bDtqWYeAXqDsbszWRc",(0xaa))),(WOio("eDqYXzWcbceA",(0xfe)) .. WOio("eeqGqDWAYAeb",(0xfe)) .. WOio("eWYeqzWcYzWq",(0xfe))),(br0fq("eYteGXGGXeWAeqtAWt",(0x59)) .. br0fq("GebWeAtYGDtftReR",(0x59))),(V8f("cVAfRqfqesDzDXfDtG",(0xa3)) .. V8f("RtcRRARXDcGAWffs",(0xa3))),(awi("GGecXeWAtbqAzqWeVXXzzsAz",(0x3c))),(mw2zn("AsVYGcAqfGRfqzfARXXfzXWV",(0x59))),(V8f("tXtYeGbeqfWqWVWfqs",(0x4e))),(br0fq("cAVcsescfGRfcVARcq",(0xf7))),(br0fq("bteeeYWeYXXbzfzWzR",(0x7d))),(mw2zn("WDRtbDXzXcbW",(0xd9)) .. mw2zn("zDRtXDWWWAYt",(0xd9)) .. mw2zn("VbqDGWtAYt",(0xd9))),(V8f("zVXqtWzzzAeVXfYRWcVcqYbW",(0xd2))),(V8f("fsfctzWXXWtAtReWbD",(0x6a))),(WOio("tAzGzeXDXAqRqfqest",(0x95))),(awi("DbDcfWGAtqtYeYeDtf",(0x40))),(mw2zn("tsReXVVz",(0xf8)) .. mw2zn("XsVeGsfe",(0xf8)) .. mw2zn("XVfeGsWW",(0xf8)) .. mw2zn("XVztestW",(0xf8))),(br0fq("GRDbfeGWfAffGstz",(0x40))),(awi("RADeftGqGcGYffeWWWtV",(0x41))),(mw2zn("WVYcbceDsRGRbAbestRWYWXXtbDYYX",(0xbf))),(WOio("tRzXbYbszsbAsfVtVV",(0xa5))),(br0fq("DzcRRRcsDWRARf",(0x1f))),(WOio("qebtYbqfsDVXVeczfAfADXRWfqfqeW",(0xc0))),(V8f("GeWbDfftGVeA",(0x98)) .. V8f("GtWbDGfDfzGc",(0x98)) .. V8f("ftDRfAfXGc",(0x98))),(awi("qDVRfWsXRRGfAzReeA",(0xc6))),(WOio("DWGztDtzYGebWbbAbq",(0x5f))),(WOio("WVWqWcXVbWYtYcqe",(0x92))),(mw2zn("fsfsWVzc",(0x40)) .. mw2zn("csAsVsXs",(0x40)) .. mw2zn("cVRsVssA",(0x40)) .. mw2zn("cVeVqscA",(0x40))),(zoY("GfRqDDRRRbRVRDRX",(0xa3)) .. zoY("fbDRDGDsGARqDqDX",(0xa3))),(zoY("fbRqDfGfRGDXDWRVGDGf",(0x23))),(awi("fGGstzGDtAtXDYWbWfbqzfbsXsXcXW",(0xf8))),(zoY("cGVfVRsADWAsVDscVc",(0x7f))),(mw2zn("AszWWXseqGXV",(0xc3)) .. mw2zn("cszWzXftefqA",(0xc3)) .. mw2zn("YqtXztzfqA",(0xc3))),(mw2zn("RqtGWRVqczsDRbVeXA",(0xcb))),(mw2zn("fVetWqbDWtfDXzXAeW",(0xf9))),(WOio("DVeYtGeVzezXbs",(0x6a))),(WOio("cWcqcqDX",(0x12)) .. WOio("VsctAYRD",(0x12)) .. WOio("VXcYsXRD",(0x12)) .. WOio("VGAeAYDf",(0x12)) .. WOio("VX",(0x12))),(mw2zn("bRzDXGXGeWftGzbWfXebWYeb",(0xff))),(zoY("ctceccAfceAzcD",(0xe))),(zoY("zVtWebtDzYzV",(0xc9)) .. zoY("tceztetXtDWG",(0xc9)) .. zoY("tXeXtXtqzc",(0xc9))),(zoY("XDYGqsYYYqAfVssRVXVY",(0xf7))),(V8f("qXqDVeYbszVGcW",(0xf6))),(WOio("GzGVGVeqtzezzYWAXs",(0x4e))),(mw2zn("GfzeYtRWezzXRXcYDX",(0x5f))),(awi("VzseAtAVAbcsRAAq",(0x99)) .. awi("szsAsWVAcYccRbct",(0x99))),(br0fq("zDeXWWzzWcWGzAbb",(0x81))),(WOio("eYXqbRXsYqYbVA",(0xab))),(zoY("ctAAcWVAczAeAqAbAsAW",(0x8d))),(V8f("qAYtYqVRVGAbfWAXAcAzccRtRtRffY",(0xbe))),(V8f("ftfWGAeRbstetztsbb",(0x73))),(WOio("DsettfecztzAbV",(0x69))),(zoY("tGzRzAzqzzzsWGWzqbeqXcXAbVXAXR",(0xd0))),(zoY("DGVVsGDVAfcbRDAVAXGVAqcf",(0xe1))),(br0fq("VcfqDtsYteRRAsGYGtcsfAWYRqGRGG",(0x6c))),(V8f("YGVessccfVscAzcRDftcRzRXRctq",(0xb1))),(zoY("fefVffGVcbDYfGGVGRAXRbeftfeb",(0xae))),(V8f("zbzqbfYtsDXtXVYeszRtYVYAVtcc",(0xfc))),(V8f("tDtGWYbsYqWszebAqRssXeXzXssb",(0x23))),(mw2zn("DbYtcAqXXbXDbYtWcf",(0x55))),(br0fq("cGstsqAtGbDzcDctcbtDfRDqRADb",(0xfc))),(zoY("zzXcqYWAYVYsWDbeWb",(0x93))),(mw2zn("XtzYDDte",(0x3a))),(br0fq("WAVYYXzcqsqfbsAssY",(0xc))),(V8f("XtqfeAbcXWztYqsbbzAzYGXA",(0xba))),(zoY("qcfqGVseRsfWsYGYff",(0xbd))),(mw2zn("sWDbDGbRVGAbebGcbDefAttW",(0x73))),(awi("XGXVAWqfYsRe",(0x1f))),(zoY("zRXsYezXYXYtWDbGqz",(0x11))),(WOio("DbscscfGYWbAtqqfYzXfWbtt",(0xc2))),(br0fq("fWzYXeGWWtXztWXbqG",(0xc7))),(awi("ARetcRcRWf",(0xb2)) .. awi("tVfeccWeff",(0xb2)) .. awi("ccAAeRGAGY",(0xb2)) .. awi("DbetfRDWWc",(0xb2)) .. awi("DA",(0xb2))),(WOio("ffGYGAtVtAetWRqVYqbcXXYRqVsf",(0x4f))),(awi("qVYRYfszVDYfXAcRcfcADWDADeRq",(0x7e))),(V8f("tcRAttzqftWbbsGXzYqetY",(0x9)) .. V8f("eqzYDXtYeAfRzRzztzXz",(0x9))),(mw2zn("qVszDGGzDeeARbDD",(0x36)) .. mw2zn("bDRWWDAqttzsseeG",(0x36)) .. mw2zn("eWsRAYqtqAVXeD",(0x36))),(WOio("VVRsDcRDcXRfeAeR",(0x29)) .. WOio("AbsRfsDtftfetGbf",(0x29)) .. WOio("VbDDDRDqGtGAtW",(0x29))),(WOio("VXRWDfGWctRXeYeczeqGtbbY",(0x2e)) .. WOio("ceDfDfcDDDfWtXeDzszDzc",(0x2e))),(V8f("bXGezzXDtz",(0xd)) .. V8f("fseGXXGGbz",(0xd)) .. V8f("eGzbGYzAbD",(0xd)) .. V8f("bGfDeGzWtb",(0xd)) .. V8f("Xe",(0xd))),(mw2zn("WzbDseeVWebcWXfsXtXVez",(0xf8)) .. mw2zn("DVqtqsYteVzeRceXfsXt",(0xf8))),(mw2zn("GbDDWYRWDf",(0x35)) .. mw2zn("GbGDbYVzAf",(0x35)) .. mw2zn("WWWsVqRWcf",(0x35)) .. mw2zn("DeYDWYAWDR",(0x35)) .. mw2zn("XD",(0x35))),(V8f("fztXzWfAfRGWWD",(0x8a)) .. V8f("WbDDDDeWbtGAGR",(0x8a)) .. V8f("RcDsfDfXfDtqWe",(0x8a))),(br0fq("bWzbWfzY",(0x90)) .. br0fq("WczqzDWG",(0x90)) .. br0fq("WGzXbcWG",(0x90)) .. br0fq("WXWYzDzR",(0x90)) .. br0fq("WG",(0x90))),(awi("tztXtceseReRzqzYecbGbsXb",(0xa))),(mw2zn("btbRWqbWAG",(0x65))),(mw2zn("tcbGRWGcsfVXWVYDAb",(0xc5))),(br0fq("VWYXYzYGVq",(0xd1)) .. br0fq("qeYXYcRbsR",(0xd1)) .. br0fq("YbqYqcYGYY",(0xd1)) .. br0fq("XRcAVRqDYA",(0xd1)) .. br0fq("qzYq",(0xd1))),(V8f("VDszVcAzAVAVcqRG",(0xd6)) .. V8f("YVVqsAsWsAczRftW",(0xd6)) .. V8f("scsbsfsDRVtW",(0xd6))),(WOio("qsqfYAqfDbAe",(0xca)) .. WOio("bsqsqzWeAYst",(0xca)) .. WOio("bYqsqAWecsVq",(0xca)) .. WOio("XcqGqcYzVD",(0xca))),(awi("WsefGAbYXeqsqeqRYRYfYX",(0xd5)) .. awi("WRbzbsXAzGeXYYYsYXVDsX",(0xd5))),(zoY("zWzVWAzczDzW",(0x4e)) .. zoY("teWszGzztYWX",(0x4e)) .. zoY("tGWGzcztze",(0x4e))),(mw2zn("AsXsDVccGsXsWsAc",(0x90))),(zoY("zDtftbttteWczszDYqefze",(0x47)) .. zoY("eDeGtDeYecYGtGWfzsWezb",(0x47))),(awi("zYscqsbGcs",(0x26)) .. awi("sWqDbYADYs",(0x26)) .. awi("qcqVAqXsXA",(0x26)) .. awi("XsbVcA",(0x26))),(br0fq("bAecWeWcYGXfbVzRbqsVqAbc",(0x87)) .. br0fq("eRefzeYAXWbzzqzAbfbqbb",(0x87))),(WOio("zVesWczDqXYfbAqR",(0x79)) .. WOio("ebbRtRWXWAbAbGzf",(0x79)) .. WOio("zbtDWRWqWtbAXW",(0x79))),(zoY("fXDbfAGbcV",(0xac)) .. zoY("fWRtfRGqcV",(0xac)) .. zoY("GYDqGefsGR",(0xac)) .. zoY("VbfRGGfVfR",(0xac)) .. zoY("ReDzfY",(0xac))),(mw2zn("fteVzesfeXqDWqAR",(0x47)) .. mw2zn("RXbVYWqAsbeGYzqf",(0x47)) .. mw2zn("ssYWRAAbeDqYqR",(0x47))),(WOio("GARcfffbfqtbetYRtWWYbebtYbqA",(0x3b))),(zoY("DRcsseDXsXstRDAGVz",(0x61))),(br0fq("WfeYWYebWDWXWs",(0x7a))),(awi("scAzsGcRADReAf",(0x99))),(zoY("cfVRsqVGVscf",(0x8)) .. zoY("VDsDVzVYczAs",(0x8)) .. zoY("VzscVYVbVX",(0x8))),(awi("RGDYDWfcDtGqttGfeetDeYGG",(0x39))),(WOio("szDARVfXfAGttq",(0x2f))),(mw2zn("fsfbReqf",(0xb4)) .. mw2zn("qVGXAeDD",(0xb4)) .. mw2zn("qVDqDeeD",(0xb4)) .. mw2zn("XsGXctcD",(0xb4)) .. mw2zn("eD",(0xb4))),(awi("sbsRsYctsXReRVRtDRRb",(0x86))),(zoY("WttetcefteezWD",(0xc6))),(zoY("DbfDeGtWeDtYte",(0x3c))),(WOio("VVcDcYDzDVffGtfYeW",(0x13))),(br0fq("fXcDRADcDzDYfWfR",(0x29))),(zoY("YtbtXGbfbWbqbGbY",(0x62)) .. zoY("qAXAXDXcYRbVXbXY",(0x62))),(awi("WsztzGXXXAXqbDYeVeqY",(0xe2))),(zoY("GDRfRbRtRe",(0x27)) .. zoY("DARfRRVXfG",(0x27)) .. zoY("RGDVDRRtDt",(0x27)) .. zoY("DYVcGcDWRD",(0x27)) .. zoY("DRRG",(0x27))),(WOio("GWDzfDfzXGzbtbWA",(0x3f)) .. WOio("DfVqRAGcetttteYV",(0x3f)) .. WOio("GfRYfAGVeAtteR",(0x3f))),(WOio("zftDzXzfXGXGXz",(0x84))),(awi("czcAReDsfXfqGqGRfD",(0x61))),(br0fq("fbDXRVRRftDVDqzbtRGsfGttGftf",(0x2d))),(WOio("ctAeAWRsDs",(0x11))),(WOio("DffXeGtzzAzVXAXqtXXXqA",(0x65)) .. WOio("GfGbeqebWtqRqRbXbAqAqG",(0x65))),(V8f("bbGRGftbzG",(0x78)) .. V8f("bbGftteVzA",(0x78)) .. V8f("ttGstztWWD",(0x78)) .. V8f("GtGVeeWRqt",(0x78)) .. V8f("GstYec",(0x78))),(WOio("AVcscVRADbDqffAAzteXeYzfWqXV",(0xd))),(zoY("zqYYbeWGbVqqWbtqteXWzfet",(0x15))),(mw2zn("GszeYssebsseYVsz",(0xe8))),(zoY("WqeftXtb",(0x47)) .. zoY("tttbtete",(0x47)) .. zoY("zRtbtYee",(0x47)) .. zoY("zftAeAee",(0x47))),(awi("VeVVsYADcWAfAXRsDscG",(0x8a))),(br0fq("GqfsfYGzGAfftWtV",(0x45)) .. br0fq("WsteGWfXfsGDGXGz",(0x45)) .. br0fq("WsGcDRfsfcGf",(0x45))),(V8f("feGsecbVtttWtVbz",(0x74)) .. V8f("zzGqfGGsGVWzXDeY",(0x74)) .. V8f("fefGtzGctzeRzY",(0x74))),(V8f("WzWRzXWDzebtbtbAqs",(0x38))),(br0fq("XcbRzGbzXYbGbDAcVzYtqqYYYXVX",(0xa4))),(mw2zn("sVXbcezRGAYetesG",(0x84))),(mw2zn("WDDzDeDszDYtzXssXDzetq",(0xcc)) .. mw2zn("YDWtWXfVXfzXsbfVRDWttb",(0xcc))),(V8f("zsqqefWtWqqe",(0x56)) .. V8f("tVzzqDWYWsbe",(0x56)) .. V8f("efzsqDztWszz",(0x56)) .. V8f("tDecWGWYWG",(0x56))),(br0fq("GRfDftfbGVGtffbRWbeetYeVeqWq",(0x45))),(WOio("GRAWXztcbXqt",(0xdd))),(zoY("YYYWqVYRqYqeqGqVqD",(0xee))),(br0fq("WVeAWWeAeRWXYVbAzYbWbtbRbWbRXW",(0x76))),(WOio("zVtDWYWzbVXfbtYYqW",(0x83))),(V8f("GftetGtcetWRqDWDWDzszzbYqc",(0x41))),(V8f("eVWeWAWWWqzXzXzGXf",(0x43))),(WOio("VcAYDVRYGXfYfWXbzbzXzVWR",(0x23))),(br0fq("DWcGReRDRADWfqfsfR",(0x25))),(V8f("cARDDbDztWzqGsGGGVGGebtDeVzf",(0x6a))),(zoY("ccVqsbVVszADcccbce",(0x8))),(V8f("tztstcWeWeWGztbGVsbWbXbGqzqYVe",(0x25))),(br0fq("GffqDfGtGtGRbVeztztAeAeVWe",(0x46))),(br0fq("ccsGsRsGAXAGcAtWDbcDcRRA",(0xfb))),(br0fq("WfebeXWVeGWbzYzDVqXfzcbVbDbq",(0x7a))),(awi("RsDYfqfffAGGetfR",(0x53)) .. awi("DsftDVDtGDtetAGq",(0x53))),(br0fq("bWeAWYzVztzbzGbs",(0x86))),(V8f("czcRcDcYRWDqfGDcDctX",(0xa1))),(WOio("AsVVVRcqAXRDRsGc",(0xf8)) .. WOio("DAAtVeAtcWDRDffq",(0xf8)) .. WOio("DAcfsYcRcbDD",(0xf8))),(mw2zn("XbsXeGbRztVWYXVRGDRGXWsq",(0x7d)) .. mw2zn("zYzARRXtAztYXAtsRfWWYb",(0x7d))),(zoY("WceqtbeVtzeDtctbte",(0x40))),(WOio("XfqYVAsVcAAtcRsVfqGcfXfReVtf",(0xdf))),(br0fq("DRcbcARVcG",(0x1a))),(br0fq("Ybqqqtqs",(0xc2)) .. br0fq("XDqVqGqe",(0xc2)) .. br0fq("qeqYYDqe",(0xc2)) .. br0fq("XYXsqGqf",(0xc2)) .. br0fq("qe",(0xc2))),(mw2zn("secWVXzbVDWczDDGzeVzcXzX",(0x8e))),(V8f("GDcXcYcDGV",(0xbf)) .. V8f("GDcYcsDeGz",(0xbf)) .. V8f("cscWcRccfq",(0xbf)) .. V8f("AsceRAfXes",(0xbf)) .. V8f("cWRtDb",(0xbf))),(WOio("etzeztbWbRqfYqWWcVVDAGAqAfDt",(0x95))),(WOio("WVWVWDYfzGfAsXfcDzAfszAe",(0x32))),(br0fq("VtqDqGYcYVVtsbsYsA",(0xd3))),(awi("bqbWXAXXXsYzbDzzVeVfssAqAGVR",(0xae))),(WOio("WztVWVWqzzbzbYYAqs",(0x7e))),(mw2zn("qeVbtsRRqzseXszDeecY",(0x7c))),(zoY("XDqVYqqAVDVcsssqsY",(0x79))),(V8f("VeVVsbVVctfAAAAAcqccRRGW",(0xc4))),(awi("qeqVqGVYszsbAbAAsc",(0xb3))),(V8f("RVDRDDffebzDtttAtDze",(0x7f))),(WOio("AbVsAcAYRRRWRbGcff",(0xff))),(WOio("VRADDARzGWfcAezYeXzcWczbXqXb",(0x23))),(mw2zn("zzeefefGtDzVADtAqctA",(0xc1))),(br0fq("AzVsVbVcVcsYfzcXsscececq",(0xe1))),(WOio("szAcAtDtVYDVfRfceqeb",(0x17))),(WOio("ccszcbADDeDD",(0xff)) .. WOio("sAVWVcAzDtRq",(0xff)) .. WOio("AzVYAccV",(0xff))),(awi("WfzRbcXzbGqbYXXe",(0xee))),(br0fq("YeXzXGYGYWqAqcYDVVVc",(0xbf))),(br0fq("VzYqYbVtVY",(0xd2)) .. br0fq("qWYqYRRXsD",(0xd2)) .. br0fq("YXqVqRVtYV",(0xd2)) .. br0fq("XDccVDqfYc",(0xd2)) .. br0fq("qbYY",(0xd2))),(mw2zn("tVGGRYXGfesqDRXe",(0xba)) .. mw2zn("WDAGVbAcqtfbVssz",(0xba)) .. mw2zn("YfVbtcXtfqsDse",(0xba))),(awi("ecWWWsbebDbfXfqbXX",(0xf9))),(WOio("YzXtXYqzqGVGVsRzscARRVRYRDGe",(0xb4))),(zoY("YXXWXcbVXAXXbDbGYDYf",(0xe3))),(zoY("YAbtXWYzYXYA",(0xea)) .. zoY("bsXebYYcbGqD",(0xea)) .. zoY("bYXYbzYVYs",(0xea))),(WOio("ffGfGsfReqtRYftWztXqbRYc",(0x46))),(awi("AAAWstYzRcDsfzcV",(0x80)) .. awi("XVAXcRRWDzcVVffb",(0x80)) .. awi("cAcRcVDtDVRGRb",(0x80))),(awi("WVzRzfXzbDzfeAYRYfYAsWsAseVq",(0xbe))),(V8f("stVezcsVYebGcAARqz",(0xac))),(br0fq("XzWczVbsbebXXtXA",(0x97))),(br0fq("YzbcXVqs",(0xb7)) .. br0fq("bDXeXRqq",(0xb7)) .. br0fq("qsXeXqXq",(0xb7)) .. br0fq("qcXGXzXq",(0xb7))),(zoY("zttteGtf",(0x42)) .. zoY("eqeAectc",(0x42)) .. zoY("WAeAeDec",(0x42)) .. zoY("WVebttec",(0x42))),(br0fq("zWebWtbtzzWcWRzfbsbR",(0x80))),(mw2zn("DsVcfDzsXsDVesfsVsVsXA",(0x90)) .. mw2zn("VsYVestVzAsDcVsVessVXV",(0x90))),(V8f("fsebbftVtAWWbbYeWsWczeqR",(0x4b)) .. V8f("ffGRettVetWsbbYVzczbzf",(0x4b))),(V8f("fVfbGWfDtzWWXqtbeWWqefWqzGXA",(0x51))),(br0fq("AqsbsDseAzsAsf",(0xf0))),(br0fq("ADYfVbVffWRe",(0xea)) .. br0fq("VDVeVcDDAGst",(0xea)) .. br0fq("YGVesbDDcXAq",(0xea)) .. br0fq("YcYGszVcVs",(0xea))),(WOio("XtYeYtVWVRAfcqfWGVRDfGfqffet",(0xd5))),(br0fq("YbbRbDXW",(0xb2))),(awi("YGVYVzAtseAXsW",(0xb5))),(br0fq("VAYzVzYtVsVeVX",(0xd6))),(awi("YzVWVfscssVG",(0xba)) .. awi("VbqRVqstAVsf",(0xba)) .. awi("YfVsVRAqAR",(0xba))),(awi("GqGfGseWGYWzWAWWzfWq",(0x24))),(WOio("YeYVqqVzVVsWAt",(0xd1))),(WOio("RYfRtbtWWGzGWzXqbD",(0x62))),(mw2zn("fqYeRVYWzceXeDWYeD",(0x97))),(awi("sqAbczcccYRRDDcs",(0x86))),(br0fq("sYqGYRVD",(0xdb)) .. br0fq("YeYXVtVA",(0xdb)) .. br0fq("VDYXYAYA",(0xdb)) .. br0fq("VGVzYYYA",(0xdb))),(V8f("efWYWVWWWDbeXAbqbqYt",(0x36))),(V8f("fzGctttttfWY",(0x7e)) .. V8f("fbGDeVbRtGeX",(0x7e)) .. V8f("tbzffRGAtftq",(0x7e)) .. V8f("teGAtbtz",(0x7e))),(awi("AGAYsXYVDtDffVcD",(0x7b)) .. awi("XDAAReRYDVcDszfs",(0x7b)) .. awi("cGRecDDXDDDbRs",(0x7b))),(zoY("RDeRtstzeetzeYbcWXtteqzYzzzD",(0xbe))),(awi("GDtqtcfY",(0x52))),(br0fq("GbfefzfGfRGbtVtctf",(0x47))),(br0fq("qfzGbXbGAz",(0xab)) .. br0fq("qsXzbYXeAz",(0xab)) .. br0fq("qsbWbbXXbG",(0xab)) .. br0fq("VGqYXVbcbG",(0xab)) .. br0fq("bAbWbt",(0xab))),(br0fq("bbzXWVWRbtzVzqsbqRXsbGqtXfqf",(0x8d))),(zoY("YteDzXqszezRqetcDG",(0xb3))),(br0fq("qXbfXfbcqbXRqt",(0xb1))),(WOio("bcqWqtVDVWAVcf",(0xd7))),(br0fq("bRzfzVbe",(0x9a)) .. br0fq("zXbtbYzs",(0x9a)) .. br0fq("zszGXXzs",(0x9a)) .. br0fq("WGzebYbq",(0x9a)) .. br0fq("zs",(0x9a))),(br0fq("VVqRYWqAYsYzYsscYRseVVVR",(0xc5))),(br0fq("WGeVWVeXWfWqWA",(0x7b))),(WOio("YeYzYsstVq",(0xcf)) .. WOio("btYYYDssVc",(0xcf)) .. WOio("YtqWqqVfVf",(0xcf)) .. WOio("bbYz",(0xcf))),(zoY("zXeYteWGWftqWezbzDzG",(0x4b))),(zoY("ttWeWczfWezzbD",(0xd6))),(mw2zn("tbWtVDzVsXseWf",(0xd4))),(WOio("zcztWtWfbcXcYGYWqe",(0x86))),(br0fq("RGAYcbRXcDReRRDq",(0x13))),(br0fq("GfDqfzGb",(0x42)) .. br0fq("DVDRfYGe",(0x42)) .. br0fq("GbDRfefe",(0x42)) .. br0fq("GqfADffe",(0x42))),(awi("WDzbbzXsXfXAXeYXVXqc",(0xde))),(zoY("eXzbWezcWszczGqztVXVXcXcbtXs",(0xd2))),(V8f("qsYeVXYVsYszcq",(0xf2))),(br0fq("bbzYzXbebVzRXtXqsGqDqbqDqzqsqG",(0x93))),(mw2zn("RVYGbXAXcVDDszWecszRGtRY",(0x2c)) .. mw2zn("VRqtWXDVGRfeGYbDzRzeVb",(0x2c))),(awi("WGzYzzXtbeXXbW",(0x5))),(zoY("VecRAWAqcscYAXAWDc",(0x93))),(mw2zn("AcAAbDYDGGRRVXqebWVWtbVXzYbb",(0x6f))),(br0fq("qXbqXcXWXq",(0xb2))),(mw2zn("sVseWceXWsftzVWz",(0xc8)) .. mw2zn("cDRtDsbtGVRzqDfe",(0xc8)) .. mw2zn("etqVbesVstYsfz",(0xc8))),(zoY("XeYVqXqYYXYGYzWYbsqbVAszsYse",(0x70))),(WOio("DAVsAsGeVbXVebXVqDWRzqtf",(0xb4))),(mw2zn("cefftGsRfDAAAAGA",(0x81))),(mw2zn("GXYRWqcR",(0xc7)) .. mw2zn("AXzRVYDf",(0xc7)) .. mw2zn("AbXRVYeD",(0xc7)) .. mw2zn("AbVDqYzD",(0xc7))),(br0fq("eftttRWReGeYeVWAzXzV",(0x6c))),(mw2zn("tDRqceYczXDDbDDWeRqYqtWAtXDD",(0xf6))),(awi("fYfGfctVGstDGA",(0x4d))),(zoY("WseWeVebtDeGtDtebWtVzszVWqzRzf",(0x41))),(V8f("ecbfYczXzYbGYesfXqXVXfss",(0x1e)) .. V8f("ecWszDzXzDXqYeAXXVqAqX",(0x1e))),(WOio("bWqYVsVXsWAbAqDsRV",(0xdd))),(zoY("AGcfAGADczAeAsfDVYAWctAsDeDG",(0xd))),(zoY("GADfVfGADDRtDefc",(0x24))),(mw2zn("eWRGYsDXXfzVstsebAWqstcDGqWzVG",(0x45))),(V8f("qbsYRbYfVtsVcAfYsGAeAYfW",(0xd5)) .. V8f("qbYWVqYfVqsGcAffAeczAf",(0xd5))),(awi("YsVDVGAbsfVGqcRDRGRcfzfcfWDY",(0x6d))),(awi("DVDeecfYGWzA",(0xa6))),(WOio("etXXXGbcqtYqsVVGcA",(0xab))),(awi("qsYzVeYcVcVDsRVDqzcARYRDRsDXRc",(0x7e))),(WOio("RWfYtstXeWWbWqXsbV",(0x5d))),(V8f("tYtAeVebeszXYqzqzqbWzRXtYb",(0x38))),(br0fq("WDeAeRWVWXWDbebbbY",(0x80))),(br0fq("tWfqfzfqfRGqtebsectbtzee",(0x42))),(awi("efWXWRbbXtXeqeqYXV",(0xf6))),(awi("XfXcqbYXXqzWYGVsAtAsAbccRtAA",(0x9d))),(mw2zn("WtReqfGfbDbDXctctc",(0x81))),(zoY("tqzbWRWbzAWcqWqRXYXRXAXqbbbWbb",(0xd4))),(mw2zn("XDXscXVefDYAAeeeRDYsDbfeGG",(0xc4))),(mw2zn("feWfzDWVqDGYVXVzbeDGtDfs",(0x52))),(V8f("DYfAGeGteGXzeqeReXeRzeWAzXXc",(0x4d))),(mw2zn("beAXDsVDctGY",(0x8c)) .. mw2zn("GtcXzsYfAefX",(0x8c)) .. mw2zn("VVYRGeYq",(0x8c))),(br0fq("RqsfAccRcbcVRzRD",(0xa))),(V8f("cWcccRcqReDXffDADAtb",(0xa2))),(awi("sYARADAccVAbVXfYfsfXGDtXGRGe",(0x53))),(awi("ADcXceRfcGDzRt",(0x87))),(WOio("WfeXtGzzWAbVbAbqzXXGsfVGseccAs",(0x75))),(zoY("qXXbqAYbzVXzYzYDqeWsbtYe",(0xec)) .. zoY("XebVqAzcXXYbqeYcqsYcYG",(0xec))),(zoY("bYqWYVqRYYYesGsVsD",(0x76))),(V8f("eqeWWteczeXtVbzWbtXbbRXbqDVV",(0x23))),(mw2zn("qbXsWDYeqY",(0xbc))),(WOio("VzAeRYRqGbGzfWtWtR",(0x21)) .. WOio("cXsYRzRXfGGefbez",(0x21))),(WOio("WRzfWzWfXAbfYsWDXzsRszcX",(0x8a))),(mw2zn("esXstbVtYG",(0x94)) .. mw2zn("esYsqbRetG",(0x94)) .. mw2zn("XRzsebGttG",(0x94)) .. mw2zn("XRsVXXtzqs",(0x94)) .. mw2zn("DbGtzD",(0x94))),(WOio("WszqzsbsXXXeqGWsceVAsqcDAYDG",(0x8e))),(zoY("sffVGcVADsGWVzfGDXcfGXRX",(0xc3))),(V8f("RcDbDDDXDsfVfVGWee",(0x90))),(zoY("WYtfzeztzeztYWtRzfWVWtzYWXbG",(0xcc))),(mw2zn("fcXszYDbcWVeRfqDzV",(0xb2))),(zoY("WYttzXzfYVeWWYWfzfWD",(0xcc))),(zoY("bXqtYfqWYXYzqesfsG",(0x75))),(WOio("WRttzGWfXbbAttbtYWsVVAcs",(0x84))),(V8f("qVYeYAYWYqVXVXVGAf",(0xf3))),(WOio("csVecqAfsDGWRWGDfRtf",(0x1))),(zoY("bzYfYRqtYcYXqzsRss",(0xf4))),(br0fq("VVqeqqqGYqYGRsAcVesYsYVfAWsA",(0xc7))),(br0fq("tfGXGtGcbXWzGAeztYeA",(0x4d))),(zoY("etWfWYWtWVWbqtqfbfXqXWXY",(0xd5))),(br0fq("btWVzezzYRXGbXbtbcbz",(0x84))),(WOio("RRtWtYzR",(0x6e)) .. WOio("fAeVtzzs",(0x6e)) .. WOio("DqeVtXWs",(0x6e)) .. WOio("DbeqeVWs",(0x6e))),(zoY("qVqVYYYqYAYfqYqG",(0xee))),(V8f("VcsbsXVGsAAfRYczczDD",(0xc9))),(zoY("sGAfcGcDAzcecssDGWDWDXDDDARz",(0x15))),(br0fq("zYWtzteDzqWfzW",(0x83))),(awi("ssAzADAYcbAGVeRfDVGtfVGztztXGR",(0x4e))),(mw2zn("XtYfzDbVRDqcbAeA",(0xf1)) .. mw2zn("YXWGRGeDeRbVeGDV",(0xf1)) .. mw2zn("GGYfeRYRectcDA",(0xf1))),(V8f("qVYeYAYWYqVXVXVGAf",(0xf3))),(mw2zn("zGAVRXqGXcWqDXWcVqDtWRqYWzRf",(0xe5))),(mw2zn("seVXYseDXtqbesVDzeWY",(0xec))),(mw2zn("fXezGeffRDqV",(0xb2)) .. mw2zn("sbctYecGDRXc",(0xb2)) .. mw2zn("DzbeGGcRcc",(0xb2))),(WOio("tbXVbYYqYRqWDVcVAActAWDe",(0xac))),(zoY("tGzfzRWAqW",(0xd7)) .. zoY("tVWAzAWVqW",(0xd7)) .. zoY("tVzszDWRzq",(0xd7)) .. zoY("qftqWszqzq",(0xd7)) .. zoY("Wczsze",(0xd7))),(awi("YXVsVcAtsAVcqYRsRcRYDGfYDfDz",(0x71))),(zoY("ccDqRVAeGsDWAYAYcf",(0xd5))),(awi("AAcVRYRGRcftGeRD",(0x72))),(zoY("efWqzDWRWbWVWDWX",(0xd3)) .. zoY("tbzRzGzseAWqzqzX",(0xd3))),(mw2zn("qDtAqAeA",(0x61)) .. mw2zn("zDbARcYV",(0x61)) .. mw2zn("zRWARccc",(0x61)) .. mw2zn("zRGcWcsc",(0x61))),(zoY("cfsRVVctVXAGARcfcYcb",(0x88))),(br0fq("YDqfqeqXYsYeqGRDAAsWscsXsWAz",(0xc6))),(awi("RXRDRsfqDYfcDV",(0x6f))),(WOio("YRbYYsqDsVsAVbctfYfDRVRefzfseY",(0xc3))),(zoY("DGfffRGAcWRsfDGcfcAzRqtG",(0xaf)) .. zoY("fcGWfRcXDGffGGGDfzGeGs",(0xaf))),(awi("zXbsbcqtXAbcWYVsVcVYsGAYsfsz",(0xb1))),(V8f("zXzDXWbRqbqYVX",(0x25))),(V8f("ezWcbDYAzWzbzAYX",(0x42)) .. V8f("qXeVWAWXWGqWVGbs",(0x42)) .. V8f("ezWezXWDzXbfqs",(0x42))),(awi("GYtctDWWeRtDfsbcbDbsqeqsqtXX",(0xef))),(awi("sesAsGYc",(0xbe))),(mw2zn("zWsRWYctRcXXbR",(0xb6))),(mw2zn("WYRfsbtRqWVcWz",(0xd9))),(mw2zn("eXtcDesqXDAt",(0x7a)) .. mw2zn("qbAVXeRYbRsz",(0x7a)) .. mw2zn("RcqeVYWRYz",(0x7a))),(zoY("zseztXezWAtAWDztWezc",(0xc9))),(V8f("ztzVbRzGXfXAYD",(0x2b))),(awi("ffGXGRebWtWezezYWV",(0x26))),(WOio("eDXWbWbVqXYssDVRVY",(0xa8))),(WOio("fcfzfbeDtetDzRWR",(0x4f))),(br0fq("cqVfscARAbAV",(0xfa)) .. br0fq("sXsGcqsfAzAz",(0xfa)) .. br0fq("AfAWsqss",(0xfa))),(awi("GeGVtYeDWWefeXzsbsWG",(0x1a))),(V8f("zYzWbeXzXqYAAsXYqXYsYeYssWAD",(0xfe))),(br0fq("tzfRGRfstWGAGf",(0x4f))),(br0fq("sYVAVVsbscVGAzAsGWRtcYRtcqcRRW",(0xe6))),(awi("DzWczsbzeV",(0x20)) .. awi("DzWszYWGeD",(0x20)) .. awi("WYWXzAbteD",(0x20)) .. awi("WYWGWqecGY",(0x20)) .. awi("zfbtzR",(0x20))),(V8f("RARqDbRGfXtbzVfqGbtVtttVWezR",(0x6f))),(WOio("qYYYYVVD",(0xcd))),(WOio("bzqVVVVqszAzAYDARs",(0xde))),(V8f("YfzqzVzfYs",(0x3e)) .. V8f("YfzVzAXWYb",(0x3e)) .. V8f("XeVXzfzfYz",(0x3e)) .. V8f("WRbtzVbtXs",(0x3e)) .. V8f("be",(0x3e))),(zoY("qDYRqsqzYeqzYYWcbXqtYqsYszsD",(0x6e))),(V8f("DcGsAXDqDDccteeGRf",(0x44))),(V8f("qcYzVYYAsssXcV",(0xf0))),(zoY("GqRGRefbGGfXfY",(0x2b))),(V8f("YsYeVcstsesXsVAARb",(0xe2)) .. V8f("VtVXsWVVsWsbcRcW",(0xe2))),(WOio("qXYXqcszsbVRcVsVRsRADefe",(0xce))),(awi("szscsYcbAXcsAq",(0xa1))),(awi("DtDRfsfYDD",(0x6c)) .. awi("RcDXfDfzff",(0x6c)) .. awi("RVfWfVGqDf",(0x6c)) .. awi("fYGW",(0x6c))),(V8f("GVtteXtRzYecWbzRztXV",(0x4d))),(awi("bcXzbGqRXDYeXf",(0xe9))),(V8f("tqtfWWeXzbztXz",(0x55))),(WOio("WGtbWRzAzYbYbcYfYX",(0x7a))),(br0fq("VtXVqXYqqfYWYDVY",(0xc4))),(zoY("ffDqRDGR",(0x2b)) .. zoY("RVRRRsGs",(0x2b)) .. zoY("GbRRRGfs",(0x2b)) .. zoY("GqRWDWfs",(0x2b))),(zoY("zVeWtAzWzcWsWfzRzeWA",(0x49))),(awi("AcRtRecGRRcVssGcGDGseeesettX",(0x3f))),(WOio("YbYcqcVbsXseAX",(0xce))),(V8f("fqfftWGXebetzz",(0x75))),(WOio("zqebeV",(0x90))),(WOio("tzWqXAbRYGYcqYseRVVRAcAtRbRVGb",(0xa2))),(br0fq("zVtstGesqDbRzqWAzbVqqb",(0x75)) .. br0fq("tbetqzzcWReGWzzYWGWD",(0x75))),(br0fq("btWszsWqzGzYzc",(0x8c))),(awi("VqVDsbARcVcsRsRGRt",(0x8e))),(awi("DRGtGWtYteGWRfztzWWfbqbfbXzA",(0xa))),(zoY("csstVYARAV",(0xa))),(awi("qzbqsfARcqVc",(0xad)) .. awi("sWqDbGAXczAc",(0xad)) .. awi("sessstVXqecV",(0xad)) .. awi("ceczAG",(0xad))),(V8f("czAGcDcVRffDWeRGDDGefsGetAWX",(0x86))),(V8f("qAVVzbqXqRbAstAfXDcDssYb",(0xa0))),(zoY("VRcbDzDADqDADcRc",(0x9c))),(V8f("qbqqqYqGVzYfYDce",(0xff)) .. V8f("XbXDYXVDYtYRVzAY",(0xff))),(zoY("DVGWfADWectstfeReetA",(0xb9))),(br0fq("zWWzeqeAWfWqWbVWXGbYXtbAbYXV",(0x7b))),(zoY("VqcGcecbAGcXcY",(0x93))),(zoY("GtGeGcffGefzGD",(0xae))),(awi("ADAYRz",(0x88))),(V8f("sXscAecYcARGtDDtDqRffqfcfcGseW",(0x93))),(WOio("zDeAeqzAqVYDbGXzYsWYcD",(0x76)) .. WOio("tstebWeVWsbVXAbbqqYf",(0x76))),(V8f("DAfzfRfbfVGYGYteWt",(0x81))),(V8f("feDDfcfqGRecbGGDtceGeYeGzVXz",(0x58))),(awi("YeYsYbVDYWbAAWVA",(0xbb))),(zoY("qGXRXAXqXzXsbGbztbYqYcYAqVYAYR",(0xe0))),(mw2zn("zGqecqeRce",(0x5a)) .. mw2zn("zGbeDqXDRe",(0x5a)) .. mw2zn("fssXeYeRDe",(0x5a)) .. mw2zn("eARecqYRcz",(0x5a)) .. mw2zn("zW",(0x5a))),(mw2zn("DezXqsXReeAYsDXRDtYXtVbRcetY",(0x2c))),(mw2zn("ebtXqeAXcXse",(0xf0))),(mw2zn("XXWsWDXtbbzsVRzesq",(0x1c))),(br0fq("XXbYbGbYbsXWAXYYqbqGqDYsqGYsYG",(0xa3))),(mw2zn("VRWebWsqGscDqGYzcY",(0x3d))),(awi("tVeXeYWczqWAGsbsXsXDYzqGXc",(0xe8))),(WOio("sGDbDRRAfYGYectftX",(0x2a))),(br0fq("bzWYWbWYWDzYbWVAXRbXbbXW",(0x83))),(V8f("WYztzszezXbbbbbfqD",(0x34))),(mw2zn("tfDVXXAGcsfteesAYqVeYDsYfzVG",(0x75))),(V8f("YeYAVzYcYGVfVfsVcY",(0xea))),(WOio("bAqfsRsfsqcsfAffDcRqGAfRtVtttR",(0xda))),(awi("sDAAARRtRccGVfDfffGWtVtbGt",(0x53))),(mw2zn("bXWGscXYXXYADYDtDDGqbzbf",(0xf5))),(zoY("bbYfYDqfYcYqqYscDRcbVzsfsDsb",(0x74))),(br0fq("fVRtRDDfDqDA",(0x2c)) .. br0fq("RYDefVDtDXDX",(0x2c)) .. br0fq("ftDbRVRc",(0x2c))),(WOio("fYDYGVfseXtetVzt",(0x43))),(zoY("YtqAYWbAYzqeqqqbqsqW",(0xed))),(WOio("sYARczRYRzfcGXXGzAttzsWYbAXs",(0x18))),(br0fq("fzRRDRRsfWDADf",(0x2f))),(zoY("YbbDYGqWYDqYqe",(0x6c))),(zoY("eAtAeV",(0x57))),(zoY("fzRVRqRWRYDXGcGGcVRWGYffGRfqfV",(0xa6))),(awi("XDbcWfVqsbsfYz",(0xc5)) .. awi("eRYzVzXfbtsqAb",(0xc5)) .. awi("YXYYYzVcszVAYG",(0xc5))),(WOio("ffGYGAtVtAetWRqVYqbcXXYRqVsf",(0x4f))),(br0fq("tWDAftfffX",(0x40))),(WOio("zfzAWWWsXebV",(0x86)) .. WOio("tDWczYWeqcXG",(0x86)) .. WOio("tzWDzzWWXD",(0x86))),(awi("RDDGfWRGAXGetttfeVeGWttV",(0x33))),(V8f("XetstceebR",(0x6b)) .. V8f("XetctDWXbY",(0x6b)) .. V8f("WbXVeeeebq",(0x6b)) .. V8f("GGeztcezWR",(0x6b)) .. V8f("eb",(0x6b))),(br0fq("VzYbqYqcYGYYYXDzAcsVVfsGsDAD",(0xcc))),(WOio("bDtzttssRWGectRbcqDXVfVq",(0x4d))),(zoY("qYbWXVbRXYXeYGYVYD",(0x66))),(mw2zn("bARAVRsRzGYGczcbczVWGXVbXYfb",(0x2f))),(WOio("fYRRfbfWtGeGtzzqWD",(0x42))),(br0fq("szYAYXVtRAAVYGsVVRsG",(0xd2))),(V8f("fefAGzfcfGGfGftVWY",(0x7a))),(mw2zn("VXzqAcqDAWtqtYzVDDtfzzcq",(0x6d))),(zoY("YYYWqVYRqYqeqGqVqD",(0x6e))),(br0fq("WWtAezeXXfbeWYWWWDWX",(0x66))),(awi("eAWeWVbtbRbDXDqzXb",(0xfa))),(mw2zn("bVceeVceXsfttccXYszeAsqeGscz",(0x78))),(awi("RWDsDeffRsAcGstVtYGW",(0x48))),(WOio("AzcXARDzRzRYczDXtDtDzszb",(0x11))),(WOio("DbfAfzeebVesWGWAXeXX",(0x56))),(WOio("XAYtsXVActcfADDz",(0xe0)) .. WOio("btqAsYsGVfctcqRz",(0xe0))),(zoY("fWDWRsRtGtGbGeGe",(0xa9))),(WOio("bYYDsXcDVbAqceDzRfRX",(0xdd))),(awi("DRGeGWGtGDfsRAWRWfWAbWbAbezq",(0xe))),(mw2zn("bGDfWRqRqAzcYc",(0x81))),(mw2zn("sRstsXXVRDWeGq",(0xc))),(awi("sGsscX",(0x96))),(br0fq("GYfAfVGbGcfGtztsXWWteYWteqeRWW",(0x46))),(V8f("RsfceVDtDWDVez",(0xa4)) .. V8f("tARzRzGVWqftfW",(0xa4)) .. V8f("cecGDzRcDzfRtY",(0xa4))),(zoY("YsXtXDXGbDXYXczGXeYRqWYcYGqs",(0xe4))),(br0fq("qYbfbsXbbfXeXGXGqGYW",(0xa6))),(WOio("zDtYWXWbXWbDbtqtqW",(0x83)) .. WOio("tczeWeWYbsbGbqYe",(0x83))),(zoY("XGYVYDYqztbAYGqqYqqX",(0x70))),(WOio("YqXGqsYGWzct",(0xbb)) .. WOio("XqXVYtztbbVz",(0xbb)) .. WOio("XstAXtYeYtVW",(0xbb)) .. WOio("XWXVqb",(0xbb))),(br0fq("RRcDctcbRVRtcfeRGbfeDYfVfqGq",(0x15))),(mw2zn("YWcfVARVXXtXWtDRcR",(0xdd))),(zoY("bAVAsesVsVsRssVs",(0xfd))),(V8f("YcYqYXAs",(0x7)) .. V8f("YVYAYcVz",(0x7)) .. V8f("qVYbYcsG",(0x7)) .. V8f("qVYeVsAe",(0x7))),(mw2zn("DczqqXRtffDV",(0xa3)) .. mw2zn("qAWqVXzzGGRA",(0xa3)) .. mw2zn("zbzeAGXs",(0xa3))),(zoY("zAettRtRzsWcWtzAzzWV",(0xca))),(awi("GztVtstYebttfebzbXbeXsqeXVbD",(0xf7))),(zoY("cbVDcGAWcDAYAe",(0xc))),(WOio("RGGffbtetfWRWW",(0x53))),(awi("cRcqDW",(0x79))),(WOio("fVRcRDGefbtftVtbYzeeXRbDqGYDqc",(0x37))),(br0fq("WzGbGAtbXVzYWeeXeGYebG",(0x60)) .. br0fq("fGGcbfWqeYtAtfWWeAeV",(0x60))),(V8f("VGVcsssbAARsGDAccsRDRXRDfqte",(0xaa))),(WOio("DRfteseszcWWzt",(0x60))),(mw2zn("esqAAXYsYftt",(0xeb)) .. mw2zn("WAeRXefVtftW",(0xeb)) .. mw2zn("zAXGbXfAWcGW",(0xeb)) .. mw2zn("AstfbW",(0xeb))),(br0fq("qtXebbbVXRXbXWctVVYXqcYRYAVA",(0xa9))),(awi("RGDVDDcs",(0x80))),(awi("WRzbztbDzfXWzG",(0x8))),(awi("RDDXDeffDGGzft",(0x67))),(WOio("GfGAfWfseetVzGWXWe",(0x46)) .. WOio("RVRRfqfAtAtAzszb",(0x46))),(zoY("feDcRDDcDWGWDXGVfsfz",(0x25))),(V8f("eXeDzeWbbzzGqW",(0x46))),(awi("DAfefVtttRtDeDWzeb",(0x3a))),(V8f("RtRsDWRARfDDDDfYtq",(0x9b))),(WOio("GRDWGYfRffeRtGzD",(0x3e))),(WOio("bbVAsGVbcqAb",(0xe6)) .. WOio("qXscAtVAcYcG",(0xe6)) .. WOio("XRsfVtse",(0xe6))),(mw2zn("VsesfsAVzVzsVAfstVVA",(0x50))),(mw2zn("sXAAtecYWDDeWDsfRbfcDtbqXDGe",(0xda))),(zoY("eRWXWYzAWXbGbs",(0xd8))),(br0fq("WcebWbeeWAWWWq",(0x77))),(WOio("tbtWqq",(0xa2))),(mw2zn("tfsYDDbXsAztcRYefqqfsbbDXWXccz",(0x79))),(V8f("WbDRDffbeG",(0x98)) .. V8f("WbDfftGVeA",(0x98)) .. V8f("GYWcfbfbes",(0x98)) .. V8f("DWfqDffqGG",(0x98)) .. V8f("fY",(0x98))),(zoY("tGXfbGbDXzbebstDqYbWXtbsYeYG",(0x5d))),(awi("XsqWqYbz",(0xf6))),(WOio("VtAXRGDcDtfqfVeGtA",(0x1b))),(awi("zYbbbWzV",(0x11)) .. awi("zGzXbtbG",(0x11)) .. awi("zGWYbebc",(0x11)) .. awi("zWzXbGXX",(0x11)) .. awi("bc",(0x11))),(V8f("RfVtcVDssbRYDGAVfDGscGGbWADbeVzDfsWcXXGc",(0x15)) .. V8f("GWGstbeVGDffAVfqtYcfWGWYWcDsWVeqfRqtbV",(0x15))),(mw2zn("GVfstsfc",(0xd0))),(br0fq("ccWetzRDWDeb",(0x9f)) .. br0fq("cfesteRDWzeV",(0x9f)) .. br0fq("cAGttfRcWsze",(0x9f))),(mw2zn("tYVVfDfRAefW",(0x93)) .. mw2zn("WYWVDDzDXezW",(0x93)) .. mw2zn("bYDVfDVfGtzW",(0x93)) .. mw2zn("YbAcWDtRstzW",(0x93)) .. mw2zn("GfzeeW",(0x93))),(br0fq("YYbVbfXVARYfqeqfYzYqYRRGAtVtVRAW",(0xb4)) .. br0fq("bAbsAWYVqqceVWYzYcRXsYVbVcsbVc",(0xb4))),(V8f("WGWXWXXeVRbXbcXbXcXAVzcDYXYYYDcV",(0xff)) .. V8f("WbzszRbeqtsAXRqtYccqYYsXRcYfVc",(0xff))),(awi("csRtRYDGfcfRGRtWGz",(0x5b))),(WOio("GRDtGeefbctXYt",(0x50))),(mw2zn("zGGsWzsRzqDefARXfR",(0x66))),(V8f("AzsDADAYDGcbccRqGADfDffAGYeA",(0x99))),(WOio("VbceDzRR",(0x22))),(awi("VDsfVXXcczReRcAt",(0x98)) .. awi("VescAcVGqbccRXRR",(0x98)) .. awi("VVYDXWAeszqDRARD",(0x98)) .. awi("sRsYAbAGAtYqRb",(0x98))),(WOio("GbGsGceYeReWzbWcXf",(0x4f))),(awi("RbRtDAfARf",(0x7d)) .. awi("YqRXDYseff",(0x7d)) .. awi("AsYGRDDsff",(0x7d)) .. awi("DWRDDAfX",(0x7d))),(br0fq("GGfRffGAGYGGezeqes",(0x52))),(zoY("eDWfzAzXWYXebVesYfbqXfXsbGXX",(0x57))),(V8f("DGGzfqtXteWeXceqeDecWRbc",(0x5a))),(WOio("zGeAztWAqWYqbtYAqzYesDVVcb",(0x7c))),(br0fq("bAWDzsYGbqbDbVbDqt",(0x99)) .. br0fq("zsVWXtbczGbbXWXeXz",(0x99))),(awi("RqDtDADbfeDRAfGctXeDeXWtztzWWs",(0x21))),(V8f("qWqVYeYVYYAtDAsWsbsADX",(0xe2)) .. V8f("ctYeVGRXYVVXssVGVGccGq",(0xe2)) .. V8f("qcVtVzVVAYfeAzAYRW",(0xe2))),(V8f("fefAGzfcfGGfGftVWY",(0x7a))),(WOio("qXXDqXqcszVbRz",(0xc1)) .. WOio("XfbWzYYfsXsXRz",(0xc1)) .. WOio("qWbGYfqGVf",(0xc1))),(mw2zn("zqbcYRbeDzbbXRcDYGYWtq",(0xed)) .. mw2zn("DWDcXfsXRzsYbVqRAGqtet",(0xed)) .. mw2zn("sDReeWRYqcbsqfAzXY",(0xed))),(V8f("zzDGWebcGe",(0x1f)) .. V8f("DYbbWffRze",(0x1f)) .. V8f("ebWtfqeYWR",(0x1f)) .. V8f("WzDfeeWsGW",(0x1f)) .. V8f("WszcfDWX",(0x1f))),(awi("VzAsGcRqceeXfzRszz",(0xac)) .. awi("VfsAGRcDDGesGbfGze",(0xac))),(WOio("tDbAbqbAzVbtsYsDVVGYsfRbRWRWGV",(0xa6)) .. WOio("zVeGYDbzzVXGsqsbRbVbAeDbDXDt",(0xa6))),(WOio("qsqfYAqfDbARczAe",(0xca)) .. WOio("bbzcXAYVVqVqcbcs",(0xca)) .. WOio("tVXbqVWeAtVGcGfD",(0xca)) .. WOio("YcYtqYqbVY",(0xca))),(br0fq("bVeseGWsYDXYzfbt",(0x85)) .. br0fq("eDqfzGeGWcbezszV",(0x85)) .. br0fq("qszGWDYVbszAbWVR",(0x85)) .. br0fq("zqWzWAzzWA",(0x85))),(WOio("qDbWXWYVYXVsVDcRcY",(0xb8))),(br0fq("cVsVAbcA",(0x8)) .. br0fq("sfsDGqAR",(0x8)) .. br0fq("AqGeAWcz",(0x8)) .. br0fq("AYGeRzct",(0x8)) .. br0fq("AzARAz",(0x8))),(mw2zn("RDfszXqtsRXsebVeRf",(0x44))),(V8f("qzeqWzzYWDWDXs",(0x4b)) .. V8f("qzWXWsWbYGbtzf",(0x4b)) .. V8f("efzzzqzcXA",(0x4b))),(awi("WqztzAzbbezRtfXcqXYDYXVtstsWVs",(0xc1))),(V8f("efWYztWVWRzczcbXqb",(0x3d))),(WOio("tXzDbXbcYzqbWzssVGGR",(0xa1)) .. WOio("WXWRXWtAbfYcqAszsA",(0xa1))),(mw2zn("YWqGYsDbqDtGzbeeWAeXVbsDeYqWtf",(0xe5)) .. mw2zn("bftVDXsfzVGtVezAfbVbtDAbzYXD",(0xe5))),(zoY("YseeWeYXetWY",(0xb0))),(awi("btzcbzzz",(0x10))),(awi("cDcccGDWRfcV",(0x81))),(awi("zVWDzRbVXWzs",(0xb))),(br0fq("eqGzGXtztXtAeA",(0x59))),(zoY("zWzqWfzVWWzq",(0xcd))),(WOio("RDGttteRzf",(0x63))),(zoY("GqRADGRRDbDYVtDGGcGsGtGVGA",(0xa5))),(awi("sWVfsXAbAAczAXYGDRfzDGGqGeDs",(0x62))),(mw2zn("VzRzAtseefcDWVRRcAzcXc",(0x91))),(awi("YXYeVqsssAAWst",(0xba))),(awi("WXWfWVeRGXbbbRXsqebX",(0xf5)) .. awi("WRWVWGzfbbbDzGesYc",(0xf5))),(WOio("cGcbAcfXGARAGtGXfDtz",(0x6))),(mw2zn("ctssbttVqeYcfXAsYtssVz",(0x38))),(awi("sbsAsDAGcVctAGVeRcDAfcDs",(0x72))),(V8f("GstztXeGefWAzbztXR",(0x55))),(V8f("fbGWtAGfetebefbe",(0x6a)) .. V8f("fcGGtWtftDeezbqf",(0x6a))),(mw2zn("YbsYtVfVttqzfYDsDDzfzzVq",(0xad))),(V8f("tWtReseYefzqbYVXzfXWbDXsXXqqst",(0x22))),(awi("bVXRXcbe",(0xfc)) .. awi("ttXYXzqV",(0xfc)) .. awi("bDXqqezf",(0xfc)) .. awi("bGbDqtXR",(0xfc))),(awi("esztWVbXWttWXfecqeYXXq",(0xe8))),(zoY("qcXDXzbebVbV",(0xe2))),(zoY("GqRffYGAGbcXReGfGsfVfW",(0x2c))),(br0fq("WYtGtAWYWeYWbbWDzXbWbWbcbz",(0x75))),(V8f("zAzWbRbWXWYWAsXYYWYWYsVcAR",(0x5))),(zoY("fYGRGqGcGefVAfRVfsGXGqefeXeY",(0x2e))),(mw2zn("etDXVsVDYesq",(0x4c))),(V8f("XtXfYqYtVtVsVesXcb",(0xf7))),(zoY("zXebtezzYAtYzDWzWGzGWD",(0x4b))),(mw2zn("DbsXWWzWVzGXAGXfbRcRtAqcDA",(0x41))),(mw2zn("cYzeDAbXYD",(0x56)) .. mw2zn("tYzezsXeGG",(0x56)) .. mw2zn("bYbeAcebGf",(0x56)) .. mw2zn("ebbG",(0x56))),(br0fq("zAWceGWDWDzcVXqYbfbbbXXDXAXA",(0x83))),(WOio("ztzWzDWeXGbR",(0x88))),(br0fq("eWtRtXtYeztGWe",(0x64))),(zoY("AGsYssVbDtcssVVVVcseccAs",(0x80))),(V8f("DVfWfGfDGbtReDXcetWbeRWszXbf",(0x53))),(WOio("tRXWbbzsXGVAstVAAAAGDYDGRXfzfG",(0xb2))),(mw2zn("tfDtcXtYzAtRqWeqXYXVfDWGGzVq",(0xfd))),(mw2zn("YcRXcGDsAezsWYGeqctXDD",(0xf6))),(mw2zn("GteqfAVtRbGVAAbXsscGst",(0xab))),(br0fq("ctAtAbAWGYDVcRRzRtRVDbRRDc",(0xff))),(br0fq("XtbtbbbWsYYYXzXGqWqWYtYXqD",(0x9f))),(zoY("qebYbXXstqYtXbYVqDYqqqYX",(0x65))),(zoY("ADszseVXDWAtVAVGVGVtVXAG",(0xff))),(mw2zn("sqqbfXYzeWttVWDAVGtRzRqAeAtA",(0xe1))),(awi("cVcbRzDzDGcGsRGRGDtXGz",(0x57))),(awi("RGRcDVDRfDGsfqcRtqeztA",(0x40))),(zoY("ReGWfbfVGVAYRWfVeseztRettt",(0xb3))),(mw2zn("csWbReAf",(0x54)) .. mw2zn("YctetefR",(0x54)) .. mw2zn("zsRXsezD",(0x54)) .. mw2zn("zseXceXD",(0x54)) .. mw2zn("teVR",(0x54))),(mw2zn("cXtbbqGb",(0x4f)) .. mw2zn("GYetVYbq",(0x4f)) .. mw2zn("ReqXzYsY",(0x4f)) .. mw2zn("fbzXYYRX",(0x4f)) .. mw2zn("zXsYWq",(0x4f))),(awi("DcDRDGGsDb",(0x67)) .. awi("DefYReAYGf",(0x67)) .. awi("RGfYcGAYtY",(0x67)) .. awi("GtfRGV",(0x67))),(WOio("VDDcDRRXGcfGXDzsetzAWVXWbcbYqY",(0x27))),(zoY("zDefeXeGeAbcWeeqtfzfzWzDzzWe",(0xc1))),(awi("WzzXWDWW",(0x22)) .. awi("GDfzzebz",(0x22)) .. awi("Wsztzsbb",(0x22)) .. awi("eGzXzczs",(0x22))),(V8f("AVAqcfDs",(0xd2)) .. V8f("cGGVcAcV",(0xd2)) .. V8f("GeAqcfRe",(0xd2)) .. V8f("AVAcccfX",(0xd2)) .. V8f("ARcfcb",(0xd2))),(WOio("bcqsVtVfcbADDesWGYGsfWeAebeq",(0xe5))),(mw2zn("DYeXRzqtYfDDWsqDWYtXczzezfRDRs",(0x52))),(WOio("RbeAeAzfzDzXebYYYzYGqeVYVz",(0x70))),(V8f("DYDVfeftfAffGRGYGsWR",(0x7f)) .. V8f("DRDbfffbGbebbctqeV",(0x7f))),(br0fq("qcbXXeXDXDqsczVVYbYtVqYVVR",(0xb1))),(br0fq("GzDtDYfb",(0x3c)) .. br0fq("DcDefXfA",(0x3c)) .. br0fq("RfWXGAfq",(0x3c)) .. br0fq("RffbDqfA",(0x3c))),(awi("AqctcfcVRVRADsRAAtGYtbtAtqeWtV",(0x41))),(V8f("GftetGtcetWRqDWDWDzszzbYqc",(0x41))),(zoY("qbYVYYYVYAYVqDWcXcqAYYsz",(0xee))),(WOio("XescsbcGcfczDqRWcsRetAeGtVWe",(0xf1))),(mw2zn("qbGYfcARWWsqXqDsfDsfXzVY",(0x7d))),(br0fq("bRzRbXzDzcbesAqG",(0x98)) .. br0fq("WAzRzzbWbRXtbRbc",(0x98))),(awi("RYRGDccGAXGcGVtXecGXDcWszteG",(0x21))),(br0fq("tfGsGRbq",(0x53)) .. br0fq("ebfAGRtX",(0x53)) .. br0fq("fAzRefGY",(0x53)) .. br0fq("fAfGttGV",(0x53)) .. br0fq("GzGYfG",(0x53))),(awi("zqzWbAbXbsqzzDWzYeYfVssqsGYR",(0xbe))),(br0fq("cDAbsGAAGbDWAsRWcqRs",(0xfc))),(br0fq("tRGWfDGbGbttbReftWeAeAeG",(0x4a))),(V8f("VDAeAWczDstWRXRGDWGq",(0xba))),(WOio("ccVbcDcfAXsYGDGRfWGeeGtqWf",(0xfa))),(br0fq("czszseAWscAzczAXcstzfq",(0xf2)) .. br0fq("sXVsftRzAsscAtADcsce",(0xf2))),(V8f("zDbXbVXtqcAqXsqGYqqcsq",(0xf))),(mw2zn("qADzYVqezXfcXXDDsWXceW",(0xd9))),(V8f("RzccDXRcDcGczWftGRGstDzW",(0x83))),(zoY("zststceqYfeGzDzVzDWe",(0xc9))),(awi("zRWGbzXbXfbeecqsYsVsqV",(0xd8))),(mw2zn("DtVXccRsceRXXscDstbY",(0x2c))),(mw2zn("GezRRqYD",(0xb7)) .. mw2zn("ebfDtYGf",(0xb7)) .. mw2zn("XqDVDYef",(0xb7)) .. mw2zn("cXGDcqXf",(0xb7)) .. mw2zn("cqcf",(0xb7))),(mw2zn("XfADqVAqsWGetResDWWXDtVfRV",(0xa3))),(mw2zn("WYfYzGWsADesbezztz",(0x62))),(mw2zn("DeWcXYWcVsWzXRGYzeRcfXqR",(0xa6))),(WOio("GqGDfYeceWetzWWfeDYDbRYV",(0x4d))),(zoY("DWctsfDbAbVzRDADsXGssRcz",(0x61))),(WOio("YAXcXXYcWYcRVRsWcffqGbRzGe",(0xb7))),(awi("DRfqRDAsGGtDtXGzDqWfzRbqec",(0x1d))),(V8f("qbqAszRYVeVzsccDfAAWAbAAfX",(0xd2))),(zoY("AsstsqctGRsGcYAecDfDVYAVAA",(0x8a))),(zoY("XcqqYbqVYzVDscsbse",(0x78))),(awi("fzfDDbctGDtYeGeYWWzWzbWc",(0x1f))),(awi("sbscAWcARqRYDYDDRf",(0x80))),(zoY("szDVDqDWDYRXRcRGVVfVRDGe",(0x1e))),(br0fq("RDAXcWRzcccGRADb",(0x11))),(mw2zn("bXWVGfDt",(0xab)) .. mw2zn("eXqVXGcW",(0xab)) .. mw2zn("ebtVXGYe",(0xab)) .. mw2zn("ebDscGXe",(0xab))),(WOio("beYzsYcGcAAtczDeRVGc",(0xdf))),(zoY("tGzRzAzqzzzsWGWzqbeqXcXAbVXAXR",(0xd0))),(V8f("DzDstWzqGtGWtAWRXseeezesXb",(0x63))),(WOio("GWVWbAsWVRAXcA",(0xdb))),(br0fq("cYAzAYsf",(0xff))),(awi("DGfYXqWGtRYWtYeteXGe",(0x48))),(br0fq("XqYAqD",(0xa0))),(WOio("ceczcsDtRqReGbGRef",(0xf)) .. WOio("VYVXcDDzDDRzGWfD",(0xf))),(awi("sXsfAzYGqqczcDDXRDDVfVfAfe",(0x69))),(mw2zn("GDqstXRtbRssRbqezf",(0xb4))),(zoY("RYGbfWfffcGefYecXRzcestttz",(0xb4))),(WOio("XtzftWYqtcfqVDfqRs",(0x3b))),(awi("VVVsGtcWcttRRGfsWq",(0xb7))),(awi("WYtVfAzVbbzs",(0x12)) .. awi("DVWWzqzGbXXY",(0x12)) .. awi("zebebXzt",(0x12))),(V8f("DYGXGRGqWA",(0x8c))),(mw2zn("sXVXDYDX",(0xbf))),(mw2zn("DqDAqeDbtczRsetVzGct",(0x9b))),(zoY("fWDVRDRfVVfbRqGWGXfcGYGG",(0x24))),(WOio("szDqDVGsGXfD",(0x2e))),(awi("fefefsttGVGYRseVWtWDzXes",(0x21))),(br0fq("YqXYYWqA",(0xc5))),(awi("eVeqztztzDzDWztcXXqAqDYtqX",(0xdf))),(zoY("zfeRtetYtetVtVbzWRzWWVzz",(0x42))),(mw2zn("bfDbsRVzXAsz",(0x19))),(br0fq("YWqzXcqYYqYAYWRsAYVbsb",(0xc2))),(awi("AXcscGccDcAf",(0x8c))),(V8f("YXYfsWVfVDRYGzAVcRRqRffz",(0xc2))),(WOio("zcectbzXWbXtXX",(0x73))),(zoY("qRbqXWYVYYqf",(0xeb))),(br0fq("YtXAXqXRXqqf",(0xb2))),(zoY("zAebeqXXWeeVtDtY",(0xbf))),(br0fq("RzAfcecARXtGGzDXDeDADqfRfq",(0x12))),(awi("WzWYWVbbbsbzWfebqeqcVWVAsqqD",(0xcd))),(V8f("ztWsbebbbfbRbRqbVV",(0x2c))),(br0fq("VsqcYfVWYA",(0xd4))),(zoY("XYqbYeqqqGqsqeqXDfcW",(0x73)) .. zoY("YXYqztbRqfqAqDYzsGsY",(0x73))),(mw2zn("DGzcfXtesAGXcbYDfqVzRG",(0x75))),(WOio("XsVssGVDcz",(0xe8))),(V8f("zAbeXqXtXsqzsWcfVeYfsWVfVfcG",(0xf0))),(awi("DfDRGqGqtztzfsDeWsWGzXWt",(0x22))),(awi("AGtqtAtcWYWRWqee",(0x29)) .. awi("tztqtWeWWzWezeez",(0x29))),(zoY("cqsbVGsfsRVR",(0x4)) .. zoY("sWVbVWRccVVR",(0x4)) .. zoY("VqstsAVf",(0x4))),(zoY("fRGWfVRAGcfefVGcfYAz",(0xaf)) .. zoY("RAfsfDGtcWRsfzGcfc",(0xaf))),(V8f("qRqYYbYbYAAb",(0x8))),(WOio("XqsYsfcWGesqDWRcfDGXGe",(0xed))),(awi("ReReRAfzRVAtffGDGRfY",(0x53))),(awi("WGzVzDzsVsYbDVVbVbGq",(0xea))),(zoY("zXtqtRzVzsWzzezXqftsWYzqze",(0x4b))),(mw2zn("XGARzVWXzqWeRRVAzqqXAtRGGs",(0x33))),(zoY("tRqqYbzfXWYDzYbYYcAcAsctcz",(0xc))),(awi("eGcbcDRWcf",(0x9b)) .. awi("RVRsztGWGt",(0x9b)) .. awi("cGWsDVfzbe",(0x9b)) .. awi("effsDbzVtq",(0x9b)) .. awi("GzffztDzGs",(0x9b))),(awi("qYYtYXXezVVfsRsbVWqXcDRcDXAA",(0x8e))),(WOio("VDRARqRAcVRDeGtztsYYtVXWbzXt",(0x26))),(WOio("WYWRzVXteWqzYsYsszDeAqcVcsRf",(0x8c))),(br0fq("XWWzWszzVYqqXtbbbfAtVzXcXRqe",(0x8f))),(V8f("GDtqtGtYtceAeAWbbz",(0x5e))),(mw2zn("YbDVqDqzGeDseDctsXeszDGeqq",(0xac))),(br0fq("DDRARRDVDXDDGeGbGY",(0x30))),(WOio("GsGVGRfqeXeDzsWcqWYYbYqVYD",(0x48))),(V8f("eDeGWtWVzRzYzqqA",(0x46))),(mw2zn("YDRqfWDf",(0xa5)) .. mw2zn("WDVqbzcR",(0xa5)) .. mw2zn("WRfqbzYG",(0xa5)) .. mw2zn("WRzYAzXG",(0xa5))),(mw2zn("DDRcGsVqYbsztWbGbRAV",(0x72))),(WOio("WbtGzezXWtbWbRYVWGXXstVsAcAeAG",(0x7b))),(zoY("eGWfWRzAYWtsWDzcWcqztWXWbsbb",(0x4f))),(br0fq("cfctAAczcc",(0xc)) .. br0fq("ADcbAqcARt",(0xc)) .. br0fq("cDAeAcADRz",(0xc)) .. br0fq("Asct",(0xc))),(mw2zn("RDfbXAAeXRYebqAfGbRDcWecez",(0xd9))),(V8f("YtYzVXsG",(0x7)) .. V8f("qVVWVYVV",(0x7)) .. V8f("qVstVqVR",(0x7)) .. V8f("YXVWYVVW",(0x7)) .. V8f("VR",(0x7))),(zoY("scAtAfDADGRDDzDYstfGRXDbDY",(0x1a))),(mw2zn("seqszsAYRcDY",(0xa6)) .. mw2zn("AtectstXqAzY",(0xa6)) .. mw2zn("VztVtstXWczY",(0xa6)) .. mw2zn("XtzAbXYG",(0xa6))),(mw2zn("tRGDbGXWeq",(0xfd)) .. mw2zn("tRDDWGezqq",(0xfd)) .. mw2zn("WAtsRfRzeq",(0xfd)) .. mw2zn("zGzWGb",(0xfd))),(WOio("cAscsXccfY",(0xf7)) .. WOio("cDVGszcsfY",(0xf7)) .. WOio("cAVWVDGbVX",(0xf7)) .. WOio("sbsDsW",(0xf7))),(mw2zn("WRztWWzXqRYDfGsWGq",(0x1d)) .. mw2zn("RDWtRWYXqRbDqfDeft",(0x1d))),(V8f("YbWRWfzbqG",(0x48)) .. V8f("YbWfztbVqA",(0x48)) .. V8f("XWYczqzDqG",(0x48)) .. V8f("WGzqbe",(0x48))),(V8f("tYeteseeeXWbWbWfbD",(0x54))),(mw2zn("YDqsVXRtRRssbbqecf",(0x34))),(mw2zn("esAXGezDcsXXttAG",(0xd4))),(mw2zn("WXctRfbV",(0x33)) .. mw2zn("YXGtqGWA",(0x33)) .. mw2zn("YbstqGfs",(0x33)) .. mw2zn("YbbeVGRs",(0x33))),(V8f("bsXWXzbDXVqRVXYeYesc",(0xb))),(V8f("WfzbzAXtXzqVAqqsqGqYYGVbVbsWAc",(0xfa))),(br0fq("VbXXXcqXcssVVWYqVt",(0xc1)) .. br0fq("AXVsqzqVcssRYbYXYA",(0xc1))),(mw2zn("eDqGtesWzXeb",(0xce)) .. mw2zn("qRRRVeRzWbWY",(0xce)) .. mw2zn("AGceVzbbRY",(0xce))),(awi("XsqqqbXA",(0xef)) .. awi("qeXYqWYe",(0xef)) .. awi("qebsqzqD",(0xef)) .. awi("XbXYYeYY",(0xef)) .. awi("qD",(0xef))),(mw2zn("bffGVbGqbVYDeDDWVW",(0x3))),(awi("cYcWcAAA",(0x99))),(awi("teDRbAtfzXqzzWeeVtXbzYsDYRYscY",(0x27))),(WOio("GzsGfW",(0x35))),(zoY("DffRGqfGfsefectzee",(0xb8)) .. zoY("fVDAGWfRGWeReDeW",(0xb8))),(zoY("sAcWcscYcfAt",(0x8f))),(mw2zn("WGtVzzRDbYqeYAtXtR",(0xd6)) .. mw2zn("esXzfDGqXezAqqqG",(0xd6))),(br0fq("WetXtftqeXtRef",(0x61))),(mw2zn("AXbsfReeVq",(0x5c)) .. mw2zn("YXDsARXesX",(0x5c)) .. mw2zn("WXAVeDttsq",(0x5c)) .. mw2zn("eeDX",(0x5c))),(br0fq("WztcWtWqef",(0x74))),(awi("qAYeYVstsRsDADczAb",(0xaa))),(V8f("czcDRfDqDXte",(0xb3))),(awi("csRtRYDGfcfRGRtWGz",(0x5b))),(br0fq("XAzfbYzGbfbXXY",(0x9a))),(V8f("WAzzzRzbzVbYbYXeYt",(0x31))),(awi("eztGeszWef",(0x2e))),(br0fq("VYDGDssYGAGYAVDYet",(0x6a))),(mw2zn("RqGYbeWqRqbeGXcbWe",(0xb0))),(awi("AVRXGscVfXeYfWRezttbfYbDWRWsqY",(0x77))),(br0fq("GYectf",(0x41))),(br0fq("GGXAbbtcYXbteDqcqbWDXfsWzAYtYz",(0xe0))),(awi("zzbtzfzb",(0x15)) .. awi("zczezRbc",(0x15)) .. awi("zcWzzDbY",(0x15)) .. awi("WfzebcXe",(0x15)) .. awi("bY",(0x15))),(V8f("eVWRWbzezeqXbGbYXsXDVc",(0x28))),(zoY("eqzeWGXAbVXWbYbW",(0xdb))),(mw2zn("ccDqsXcWeDzR",(0x4d)) .. mw2zn("DAXXcXqzfDfR",(0x4d)) .. mw2zn("scYqAXtzDDzR",(0x4d))),(awi("eGWqqttRbbYsbqbzsXYqbXczYfqRRc",(0x11))),(br0fq("WcGRtWtRqtbtefWqWt",(0x68)) .. br0fq("tYXeWftqeWeeWXeD",(0x68))),(WOio("qzqtYRsb",(0xd0)) .. WOio("tWXtqbsW",(0xd0)) .. WOio("XqYtWVcz",(0xd0)) .. WOio("XYYcYRsf",(0xd0)) .. WOio("Xt",(0xd0))),(WOio("VRcXRYRscsRs",(0x25)) .. WOio("AeAsRYRzcsRb",(0x25)) .. WOio("cVAfRYRzfc",(0x25))),(V8f("XXYAWqqVsWzV",(0xd8)) .. V8f("YtqVWXXGqWzV",(0xd8)) .. V8f("zGXWWbXcsezc",(0xd8)) .. V8f("XzVbWXqeVfzV",(0xd8))),(zoY("WYzteqXezXtfXXzetWbzeRWVYVWfWG",(0x1d))),(zoY("XXqbYAqbWVbt",(0x74)) .. zoY("YVYVYAqfWVbD",(0x74)) .. zoY("qeYGYAqfYAWX",(0x74)) .. zoY("XRYfYf",(0x74))),(WOio("WsWfzAWfebqWYqqbYbsqRq",(0x8a)) .. WOio("WtWfWtzXXeXXzAbXqGVz",(0x8a))),(awi("GbDVztzfbVeD",(0x1b)) .. awi("GYDVWqzfzRbV",(0x1b)) .. awi("RGWAWqzfbeXe",(0x1b)) .. awi("zAbWWb",(0x1b))),(zoY("XzYAYVqqWqbqqRsbVf",(0xf5)) .. zoY("YYWGbbYRqVYYqXVG",(0xf5))),(br0fq("fADzfzDtfsfefX",(0x36))),(awi("DDfbfctztGetWtWqeY",(0x37))),(V8f("fefcGRtbtzWG",(0x85))),(WOio("bsYfYqsRssADceAtDz",(0xd4))),(br0fq("sGVzVRVbszVAsR",(0xdf))),(mw2zn("qcXscYDbzWVebfqDcV",(0x32))),(WOio("DRtftDtzzc",(0x69))),(V8f("fXfDteGbeztGzW",(0x76))),(WOio("eDWRXWXGYRYfVR",(0xa5))),(WOio("XDqYVXVbcW",(0xe3)) .. WOio("qRqzVeVDcG",(0xe3)) .. WOio("XRYqsAsAcA",(0xe3)) .. WOio("qVqY",(0xe3))),(br0fq("DtAfcqctRbfqcfRARsDDDX",(0x11))),(mw2zn("XfVbVcVtbYbDRt",(0x3a))),(mw2zn("scGqDXAtfGYV",(0xc3))),(mw2zn("bVDWVAbXqRtYqR",(0xd7))),(WOio("WVtWtezYWY",(0x75))),(WOio("tGWbbRXAXYqYqcsfsX",(0x9a))),(awi("qVqfqDYXVqqA",(0xd1))),(awi("tztAeeWszXzqbqbRzD",(0x11))),(WOio("GfRVReGDfWtcts",(0x38))),(mw2zn("zXWsRDstqbcsfRYezq",(0xbc))),(WOio("WDeszRztWA",(0x7a))),(WOio("fbRsfcfYtRtWtbzcWf",(0x3f))),(br0fq("qsbsXqXAXXXY",(0xa9))),(br0fq("YYXcqbXRqcqWYb",(0xb7))),(mw2zn("zXesqDAtsq",(0x3c))),(br0fq("bbeRWszAzWzqbebc",(0x88))),(WOio("bWVVsDVW",(0xe8)) .. WOio("qbsWssVY",(0xe8)) .. WOio("XVsWsGsY",(0xe8)) .. WOio("XAsRVWsY",(0xe8))),(V8f("bDXqXYXeXRYtVsYXYXsG",(0x7))),(zoY("ADsfsbstsescVsVDRqcbVXcRAAcVcA",(0xff))),(br0fq("WGtttqetqbbb",(0x6c)) .. br0fq("tbtRtqeAqbbe",(0x6c)) .. br0fq("GctYtqeAeW",(0x6c))),(WOio("qbqDYGseDeAe",(0xcd)) .. WOio("bsYeYGscDeAR",(0xcd)) .. WOio("XtYqYGscVzRb",(0xcd)) .. WOio("qDYYYc",(0xcd))),(V8f("scsDAzDf",(0xd9)) .. V8f("AeAXDzGG",(0xd9)) .. V8f("RWGeczAc",(0xd9)) .. V8f("AXsDAAAA",(0xd9)) .. V8f("AD",(0xd9))),(br0fq("RfcccDRsRqRffWfXfV",(0x21))),(mw2zn("XcDqXXRtAGDV",(0x63))),(br0fq("sRVsVcsYsbsRctczcq",(0xef))),(mw2zn("fYXbYzeeAGWDYs",(0xc2))),(WOio("VzAVRVRqDzfzfYeAts",(0x1e))),(mw2zn("GqqXGtefRs",(0x63))),(zoY("AcRzGGARfVsYDssDVW",(0xd7))),(awi("YbqGYYqY",(0xdc))),(mw2zn("DAqGstqfqYADctessq",(0x7))),(awi("WDeGVzqWqcsDqYXscAqAsfDz",(0x8))),(zoY("YzeYeDYYtXWW",(0x31)) .. zoY("YGeGWzYVWbWz",(0x31)) .. zoY("YGzzWtYYeVzW",(0x31)) .. zoY("YRWbte",(0x31))),(br0fq("eAtDtceYefeWWq",(0x69)) .. br0fq("tsXWzXtDezWeqc",(0x69)) .. br0fq("WYeetXtGqezsWq",(0x69)) .. br0fq("GstAtVeV",(0x69))),(zoY("WGeReAeqezestGtzbb",(0x40)) .. zoY("zfeqeVeqXtWctceXts",(0x40)) .. zoY("XRzbeztYeVtWtf",(0x40))),(awi("YWYDRXqfVADDAXsbGV",(0xe5)) .. awi("XsXARXsXVzDDcbADGY",(0xe5))),(WOio("zbbWWe",(0x78))),(awi("RARXDYfecD",(0x7c))),(awi("GsGWzRtVezXczWtRYWzfWsVDXcbeAc",(0x34))),(zoY("qDtAWVsYGGRbszfGDVVsDWffVWDbfs",(0x3a))),(V8f("RDRcDetXWffVfAtWWbXetstceebR",(0x6b))),(mw2zn("sseefsqzqDbesVGeqczXAsRtGVRz",(0x28))),(V8f("XcXsXGszcRYqYVstcWDGsYsssGDA",(0xdd))),(zoY("zstWtVtbzDWGzD",(0xc9)) .. zoY("tfbYWqtfztzfYV",(0xc9)) .. zoY("WRtqeqtRYfeqzD",(0xc9)) .. zoY("eftGtctX",(0xc9))),(WOio("YcWAtVsffXGccXGGVRRGsYce",(0x53))),(WOio("GtDefzfXXDzqtWWbWbeRqDbDYcqD",(0x41))),(WOio("etXXXGbcqtYqsVVGcA",(0xab))),(br0fq("sAVRsbVRVfsYfAcRAscbcWcfcbcfRb",(0xe8))),(br0fq("WzeteWefecWzzYzAzD",(0x76))),(mw2zn("DGRetzWXzYWAXGXDeGXeGWGXGX",(0xce))),(V8f("XVqeqAqWqqYXYXYGsf",(0x3))),(V8f("efeRWsbRVqbAbcbDXzXRqcsz",(0x21))),(br0fq("sqVzVXseVfsqAAADct",(0xe9))),(zoY("bWqtYGqRYXYtqXssDAcAVesRVzsW",(0xf5))),(zoY("GYGWfVGRfYfefGfVfD",(0xae))),(V8f("bAXtXWqVqVYqYYsqDtVsVRsqAAAfRV",(0xde))),(zoY("bbqRYbsqsWsfDqAssGVtVVVfVe",(0xfa))),(awi("qcYDVtqDbzVGsfARcqcDcfAq",(0x95))),(mw2zn("WffVeXeGesXtsetADqXecDbYtzYG",(0x85))),(zoY("zqtfeXebeRtttXtD",(0x3f))),(V8f("zDzGbtbVXRXYXqVA",(0x26)) .. V8f("WDzqbfqqbsXXXRVt",(0x26))),(zoY("AWsVVbcbVeszAVcWccct",(0x86))),(V8f("YWYVYfsbsYARfAADczAcRzRVRVDqfG",(0xb6))),(zoY("qGXfXRbAtWXsYDqcYczzXWqWqbqW",(0xe7))),(awi("XsqzqDqYYbqGbeVfsVctAVczRzRXcR",(0x8e))),(br0fq("AcsfsRAVAGAzcYcDtq",(0xfa)) .. br0fq("cRsbsAAVGWDeccAGcs",(0xfa)) .. br0fq("DfcqAzssAAAVcV",(0xfa))),(V8f("ccDsVXcqcDscfeGGAf",(0x64))),(awi("WqzVbWeftXXcqsqebGzWVAsVAWYY",(0xc1))),(awi("cRRbRtDDRffWRG",(0x78))),(WOio("zseXtfzsWYXXbRtWbqqYVfVW",(0x75))),(V8f("RfDefzGD",(0xa9)) .. V8f("RqftfXfq",(0xa9)) .. V8f("RqfffbfA",(0xa9)) .. V8f("DzftDqft",(0xa9)) .. V8f("fA",(0xa9))),(WOio("tYXcbDYeYqqAsqcAAccbcYRz",(0xac))),(awi("GXGDGseqtYectV",(0x3f))),(br0fq("AYstAtVDAqsfAW",(0xf3))),(V8f("GqfftVtDtfeWeXWYbe",(0x65)) .. V8f("GDtWtGtXtGeezsWG",(0x65))),(zoY("RDfGGsfYfqDfGsfRGXGY",(0x2f))),(WOio("VeDDDARRfefDeGzGebzezbbfeG",(0x29))),(WOio("bYqqsRVsVqAbcA",(0xdb))),(V8f("ecWbWDWXWszVzVbWqe",(0x40))),(V8f("ccReRzDsDsfYfVtYbeGAGDtYeceGzs",(0x6d))),(mw2zn("eDqsqXVtAResfbWesf",(0x14))),(awi("XfqcqDVeVRVtbGsGAGczRsRXce",(0x92))),(mw2zn("tVtetqffGXWDXzccXz",(0xd9))),(V8f("VWVtVDctfAAfAGcecYRtRGGY",(0xbd))),(br0fq("VYYbYqVWYGVYscsfAe",(0xda))),(V8f("YRVGsqsXRbGVccRecAReDqRGDAtt",(0xa8))),(mw2zn("DAeeDbXARGWXtszGee",(0x9b))),(br0fq("eefsGqtY",(0x55)) .. br0fq("fcfGGAtb",(0x55)) .. br0fq("tYfGGbGb",(0x55)) .. br0fq("tsGDGeGb",(0x55))),(mw2zn("YsVeesWeVsAeeVAz",(0xd8))),(zoY("cVVWVqVfARcXGVVqcsAAAtARcWARAf",(0x89))),(zoY("XAYAqqqbqbqtWbXcsesqsAsRsY",(0x73))),(V8f("RRRADYGAzbGVGsGctetAesbe",(0x73))),(awi("YsYqYGstYebDsAAbccRbcGDqDcRX",(0x82))),(zoY("YqbGbeqbYGqXqY",(0xeb))),(V8f("zbzWzGqWsRqtqeqzqsYWVeAs",(0xb))),(awi("fGGqtXecWteRezzYbYWD",(0x1c))),(WOio("szDqRAGRfGtceYteYVeRXcXtXbYVqb",(0x32))),(mw2zn("WXscYecXssYzVVAGAYRGWeAqcRfe",(0xa))),(mw2zn("WVeVtsfVVsYsDA",(0x20))),(V8f("RAYqcVfWVV",(0x88)) .. V8f("qfRRRVVtRV",(0x88)) .. V8f("RADVYRAGDb",(0x88)) .. V8f("RqDzVc",(0x88))),(awi("czcAGbAtDVtDDADYWstADsbYeWttXG",(0x7d))),(br0fq("bqeYeDWYYcbfbb",(0x83)) .. br0fq("esWVWWWsYcbDzt",(0x83)) .. br0fq("eXeReGWDWVzc",(0x83))),(br0fq("zqtYtDeYqczfzb",(0x73)) .. br0fq("tseVeWesqczDWt",(0x73)) .. br0fq("tXtRtGeDeVWc",(0x73))),(awi("VssYAeYq",(0xc2)) .. awi("VVVbYfXX",(0xc2)) .. awi("zAstscss",(0xc2)) .. awi("VAsXAeVV",(0xc2)) .. awi("YGsqsXAY",(0xc2))),(WOio("eYzRbVbttWbYqs",(0x9c)) .. WOio("zVWDXzbWtWbqYD",(0x9c)) .. WOio("WbzsbfbqXeYt",(0x9c))),(br0fq("sYVsVzVRsb",(0xe5)) .. br0fq("VqVDYGszss",(0xe5)) .. br0fq("sqYAVbVqsR",(0xe5)) .. br0fq("VWVs",(0xe5))),(awi("eDeVWAzbet",(0x29))),(br0fq("zXtYtV",(0x73))),(WOio("GbctbGtRbXbqWReXtYYVeYzV",(0xe0))),(WOio("bRsqVtAD",(0xf2))),(WOio("feYcbXtY",(0xe9)) .. WOio("VzXbtsXY",(0xe9)) .. WOio("cfecYbYX",(0xe9)) .. WOio("feXfbWtY",(0xe9)) .. WOio("VfbY",(0xe9))),(WOio("XXWRzRqeGGDWVYRsftDGsqAVGWcWbD",(0x42))),(zoY("RsGtGqetXRWs",(0x3a)) .. zoY("feGYfztcesXs",(0x3a)) .. zoY("DAfbfcec",(0x3a))),(br0fq("tbDXDcfX",(0x41)) .. br0fq("WXGAfqfW",(0x41)) .. br0fq("fbDqfAzb",(0x41)) .. br0fq("GzfsfqGt",(0x41))),(V8f("AXAYADfV",(0xcf)) .. V8f("AWcWDWts",(0xcf)) .. V8f("GbcqAfRV",(0xcf)) .. V8f("ctcWReDY",(0xcf))),(WOio("zseezAWcXzXGbAYW",(0x81))),(V8f("RbRRftDcDAtf",(0xa2)) .. V8f("cGRcDWGqfcfD",(0xa2)) .. V8f("RDDqfftq",(0xa2))),(mw2zn("DXXDbqeR",(0xf7)) .. mw2zn("tbVRebtA",(0xf7)) .. mw2zn("WebRXqef",(0xf7)) .. mw2zn("qXVRtYWD",(0xf7))),(V8f("DeDzDbDRGtfcfAef",(0x92))),(zoY("sRAbAzAAAqAA",(0x14)) .. zoY("cDcXsRAbAYce",(0x14)) .. zoY("VbctcRcG",(0x14))),(br0fq("YVXtXDqfqqqAYXYG",(0xbc)) .. br0fq("qfXqXcXcVbYVqRqG",(0xbc))),(mw2zn("zXfGDsAWeRfYeWYcbbAR",(0x76))),(zoY("beqAqtqRqXYYqXssDAAtsestsfVbVq",(0xf5))),(mw2zn("qszteVzz",(0xd8)) .. mw2zn("cVfebAWX",(0xd8)) .. mw2zn("sDWetVze",(0xd8)) .. mw2zn("DsfeXstW",(0xd8))),(awi("eVefqteGzsYszfzzsX",(0x48))),(awi("zYzWzAWA",(0x19))),(zoY("RAsVcqGRsRccGXVXcDfWAAsResXXbs",(0xed))),(V8f("fDGYRXeqtRDReVbYGeXRqbtWXWzDeR",(0xf8))),(V8f("fGesDzDXfDtGzRGbGqGRzY",(0x80)) .. V8f("RcDcfWDYtezRfGGYtRet",(0x80))),(br0fq("zVtstGesqDbR",(0x75)) .. br0fq("eVtReqqVbAWA",(0x75)) .. br0fq("ebtctGqVzsec",(0x75)) .. br0fq("ebeseX",(0x75))),(WOio("fzftGRebbfWYzX",(0x50)) .. WOio("DtGVAVzVtqtbWY",(0x50)) .. WOio("DqcXDRtRtctbzA",(0x50))),(zoY("ccRYGAcARYGsAGRGGzAbstAqDGscVz",(0x50))),(zoY("sDfsDVsV",(0xc1)) .. zoY("fDRzseGs",(0xc1)) .. zoY("RAsGRARG",(0xc1)) .. zoY("sGDsfssq",(0xc1)) .. zoY("DbRq",(0xc1))),(br0fq("XbWXWczXVsqVXWbq",(0x91)) .. br0fq("WVYAXRzRbbzczGsV",(0x91)) .. br0fq("bRWRWRztbVbtzG",(0x91))),(V8f("WsXXYGzszcXzYXAWXAXRqWsD",(0x1a)) .. V8f("WbzebXzsbebDYsAsXRqbYs",(0x1a))),(V8f("cqqfYtYqce",(0x6)) .. V8f("cqYtYWVAAR",(0x6)) .. V8f("qWqAYGVzAG",(0x6)) .. V8f("qWqAYqAWDW",(0x6)) .. V8f("YtYDse",(0x6))),(mw2zn("WeetfYVeeGsVtGfRXDqVGsRf",(0xbf))),(mw2zn("XqAeAYRGGfWfXbcXsseDRRtecW",(0x23)) .. mw2zn("AzeXtYtVAAGfcecztVYceVDtXb",(0x23)) .. mw2zn("eWVeetqVDRcsqeXbzfbVWfDYqb",(0x23))),(awi("YAYDYfsqYbXbADcXRzAcVeDsfYGeRq",(0x72))),(awi("fzfqfYGGDDcDeqefWRebfAbWXtXAWG",(0x9))),(WOio("GADcDXGcAYWsestGWzqqYtXVYAYGYq",(0x37))),(zoY("eezVzfWVqbeWbAXbbVeXYcXcbsbbXX",(0xd6))),(br0fq("ezGRtRGseWtAtf",(0x5f))),(mw2zn("tDcsXXzezDDsAYRXRRXDWXqecG",(0x34))),(awi("GeGsGXeWtzeYtb",(0x43))),(zoY("AXctcVGfAXGzszAXAcAcADAWDc",(0x8d))),(mw2zn("DqYbszAtcGDDVV",(0x72))),(WOio("cfVWADAXfbDV",(0xfa)) .. WOio("sfRcsActcqDR",(0xfa)) .. WOio("sqVfADAW",(0xfa))),(awi("VbVRVVAXsqAAsY",(0xb0))),(zoY("VbDqRGRD",(0x9d)) .. zoY("fWDtDAss",(0x9d)) .. zoY("VqDfRfDW",(0x9d)) .. zoY("ARDARGRA",(0x9d))),(mw2zn("YWeRqYcttcDXtR",(0xf6))),(awi("eeGbbRXAqbzs",(0xff)) .. awi("zzeYGDXzqeXs",(0xff)) .. awi("bWWVGDXAqWXD",(0xff)) .. awi("XbXbXD",(0xff))),(awi("cDRbRcfzfGGttttqGY",(0x57))),(awi("RADWRDDscD",(0x7d))),(WOio("fefqGWeqbReszz",(0x52)) .. WOio("DWGfAqzAtbzAWe",(0x52)) .. WOio("DbczDWtftszAzR",(0x52))),(WOio("fcRWRtfDfWtVef",(0x37))),(zoY("XGqfqRYAzWbsqDYcqcWzbzsX",(0x6f)) .. zoY("YcqVqRzXXcqeYGYDqYqDYb",(0x6f))),(V8f("VDsqsGsYscAAAAcbDz",(0xce))),(V8f("qzqcVtVbct",(0x5))),(V8f("cqcfDzDYtzfsfqfRGXtVtYzz",(0x81))),(WOio("stAXDeDbftGffRtGec",(0x1b))),(awi("VeVsVbstYbARAVRWReRYcA",(0x90))),(zoY("WeWVWfzVYbeY",(0xce)) .. zoY("teWGzYYYeYzs",(0xce)) .. zoY("tXWfWfYYeDzG",(0xce)) .. zoY("ezWszczsWt",(0xce))),(V8f("VqYtzGAtAbXWAcsbqYRAReYc",(0x95))),(zoY("cbstsbsc",(0x82))),(awi("czGtsDcqtR",(0xd3)) .. awi("fXsbAttWcs",(0xd3)) .. awi("AeRVGqAcDe",(0xd3)) .. awi("ResRtA",(0xd3))),(mw2zn("YzeDsz",(0x88))),(WOio("VqAWRAReRs",(0x1e)) .. WOio("cYAqRfRVRb",(0x1e)) .. WOio("VYczDXDGRe",(0x1e)) .. WOio("czAW",(0x1e))),(WOio("AbccAqAXfzDbGtfWeR",(0xb)) .. WOio("VWVscDAeRbRVGRGf",(0xb))),(br0fq("RccDcYRtRVDzDARRft",(0x19)) .. br0fq("csRGczcDcGDXDbDc",(0x19))),(mw2zn("WeDXXbXYsb",(0x5f)) .. mw2zn("YWcXtbDYVY",(0x5f)) .. mw2zn("RWGbGbbqsX",(0x5f)) .. mw2zn("qqGq",(0x5f))),(WOio("XDWWtqzcWVXXbebcYcqG",(0x75))),(awi("eAWszXbWbtzq",(0x13)) .. awi("WcezWDzYbGbX",(0x13)) .. awi("WXztzzbDXz",(0x13))),(mw2zn("VqssADYeVY",(0x4c)) .. mw2zn("DXGsGDGesb",(0x4c)) .. mw2zn("qXcVtDqtVq",(0x4c)) .. mw2zn("btfX",(0x4c))),(awi("DGfRfAft",(0x69)) .. awi("fYDDfVGY",(0x69)) .. awi("fYRGfsGz",(0x69)) .. awi("DADDGYGD",(0x69)) .. awi("Gz",(0x69))),(br0fq("tefVfzfftVfcGsGsts",(0x40)) .. br0fq("DGGqDfGWfefGGDGX",(0x40))),(WOio("VYRVfVfDeWtGzYWXXeXX",(0x4b))),(awi("VcsVsqVR",(0xbd)) .. awi("szVssbAz",(0xbd)) .. awi("szYcsXsG",(0xbd)) .. awi("VqVsAzAs",(0xbd)) .. awi("sG",(0xbd))),(zoY("seAfAYARsq",(0x95)) .. zoY("AtAqAWAAAz",(0x95)) .. zoY("VecGADcfAV",(0x95)) .. zoY("cYcD",(0x95))),(awi("DtDGfcGVGqfR",(0x5d)) .. awi("feRsfzfDtXGc",(0x5d)) .. awi("Dcfqfstzts",(0x5d))),(WOio("YqbsYtqcXe",(0xbd)) .. WOio("bYbeYXqDqb",(0xbd)) .. WOio("qqXVYAYsqG",(0xbd)) .. WOio("XtXA",(0xbd))),(awi("GctctGeDWeWWzYzVWftX",(0x12))),(br0fq("qbbcbqXescYtXz",(0xa3)) .. br0fq("zfzfbfXescqDXe",(0xa3)) .. br0fq("bqzVzRbzVeAtYW",(0xa3)) .. br0fq("zYbczAbVXqXRAb",(0xa3))),(awi("cYcfGVAbDReeDfDcWDtfDDbceqtbqz",(0x79))),(mw2zn("YXbAfDRb",(0xb5)) .. mw2zn("GzcfeGfW",(0xb5)) .. mw2zn("qWGARcXt",(0xb5)) .. mw2zn("cXDszfeb",(0xb5)) .. mw2zn("XDzW",(0xb5))),(V8f("fbsXGXGqAAfReDcfGbWADbeVzDfsWcXXGc",(0x15)) .. V8f("eVfADbAztbtVcqtGGVRcWfWXDGWAbeGYzY",(0x15)) .. V8f("eDRADzAstDfXRttzeqDbtzbbfqWcbDGf",(0x15))),(zoY("RGGfGRfAAWzs",(0x37)) .. zoY("fGGsfXAXRsef",(0x37)) .. zoY("GAfAfzGtGteq",(0x37))),(V8f("ztfVfAGtWc",(0x8c)) .. V8f("ztfAfRtbWq",(0x8c)) .. V8f("fXGqfAtbWe",(0x8c)) .. V8f("GXGzGY",(0x8c))),(WOio("GqDGfsGG",(0x3b)) .. WOio("sYfRGRfW",(0x3b)) .. WOio("DAVADqGe",(0x3b)) .. WOio("RzRcGqfX",(0x3b)) .. WOio("RXRz",(0x3b))),(mw2zn("bYfeWXWYAe",(0xd0)) .. mw2zn("ceYXYYteAX",(0xd0)) .. mw2zn("XYtqteeXqq",(0xd0)) .. mw2zn("tYReDqqbXe",(0xd0)) .. mw2zn("cqXXtesY",(0xd0))),(awi("qVqGAsXXVDRWVGVRDfcGVfGRRYcXeb",(0xc8))),(mw2zn("eYGXqqestAzftcGebWXbeX",(0xfe)) .. mw2zn("bzWXGYssWAtftcXeczeXzX",(0xfe))),(V8f("bbYfzqzVzfYs",(0x3e)) .. V8f("XbYfzYzXXWbA",(0x3e)) .. V8f("WXbfVXbYbVXs",(0x3e)) .. V8f("btbsbXXe",(0x3e))),(br0fq("bqeYeDWYYcbD",(0x83)) .. br0fq("eYWceAWVYcXD",(0x83)) .. br0fq("WqWeWRYqbcWf",(0x83)) .. br0fq("efefWfze",(0x83))),(awi("XqAfcRRqsc",(0x9d)) .. awi("AbcqAsReAD",(0x9d)) .. awi("scAAAssbYA",(0x9d)) .. awi("AbAVcAAeYA",(0x9d)) .. awi("cqcD",(0x9d))),(zoY("AVsWVbsD",(0x81)) .. zoY("szsbsXVX",(0x81)) .. zoY("sGszAYVX",(0x81)) .. zoY("sXVXsXsq",(0x81)) .. zoY("sG",(0x81))),(br0fq("zbeceqWe",(0x73)) .. br0fq("WYtAeVeV",(0x73)) .. br0fq("ebeYWfeq",(0x73)) .. br0fq("eqtXezWe",(0x73)) .. br0fq("tX",(0x73))),(V8f("YfzqzVzfYs",(0x3e)) .. V8f("YfzVzAXWYb",(0x3e)) .. V8f("zzbbzVXWqG",(0x3e)) .. V8f("bzbebX",(0x3e))),(zoY("WezfzYzRYqtzWWWbWbWbWe",(0xcd))),(awi("eWesWtzVbbbXXXXcbR",(0x2))),(br0fq("ebGcGqtebcWttzeeeeWeWb",(0x53))),(V8f("sGAVceAsADcRcRRqfX",(0xbc))),(mw2zn("AVsYAWYeADWVDWWXAtAGqV",(0xa3))),(zoY("tYWWzVWRzYzeXGXVXD",(0x56))),(mw2zn("XGsDAcYscqzqDYWeAGADqs",(0xa2))),(awi("sqAbczcccYRRDDcs",(0x86))),(V8f("RqRVRsDefXftDGez",(0x9d)) .. V8f("cqcGDYfGDWDffXts",(0x9d))),(V8f("YcVbVXYGVAsfcYAzAzRD",(0xd9))),(zoY("XsqWqVqbsDVGsDseDWcVVsVVsqVRVf",(0xf9))),(awi("GbtWtRfe",(0x57)) .. awi("GYfGDDRt",(0x57)) .. awi("fqDscYtD",(0x57)) .. awi("GAGsGVeb",(0x57)) .. awi("tteW",(0x57))),(V8f("VbVDsqVfsWAeAeAcRA",(0xd7))),(V8f("qbqDYqqfYWVeVeVcAA",(0xf7))),(V8f("ezWYeGzbbtzqqRsqXVXcqtqzqAsD",(0x18))),(V8f("ADcqcGcYccRARADbGz",(0xae))),(zoY("fcRbRsGAcRDffzGWfWfs",(0xaa))),(br0fq("WYebeqWWeGWYzczfbe",(0x7a))),(br0fq("WYtDtVtGtGecqYzseDzXzXzA",(0x65))),(br0fq("AqszsXAesfAqcAcDRt",(0xf9))),(V8f("DRGtGetWWVXeebefWebX",(0x6b))),(br0fq("RWAGcecDcARWDqDsDR",(0x15))),(mw2zn("cAGWfRDbAGfYGzRRVzbAXXeRtYRR",(0x7))),(br0fq("DARecRRYeefGRqDGDzfq",(0x19))),(zoY("AqVtcXcWcqcWGWsRcVAVAtAX",(0x8c))),(awi("DRDVfYfqDtcYtbtAeYtz",(0x3c))),(WOio("fYDYGVfseXtetVzt",(0x43))),(awi("AYAGAcRtDeAD",(0x92)) .. awi("ARctcsAXRtRf",(0x92)) .. awi("cfRXcDcX",(0x92))),(V8f("AXAfAGAscbRVfeRDRDGY",(0xaf))),(V8f("AeAYADRzRqDcesDRfWDAGWGYGYtXef",(0x87))),(mw2zn("DXzVWDzzYeYsfRstGY",(0x1c)) .. mw2zn("sXzVqRfeqXRVcDYzfe",(0x1c))),(V8f("RWRcDbRRDtDGDGfstV",(0x99))),(br0fq("YAqRqqqGYYVW",(0xc8)) .. br0fq("qcXDYeYYVDYe",(0xc8)) .. br0fq("XDXGYXYbYc",(0xc8))),(zoY("DzfRfefWAbDetReWeq",(0x36)) .. zoY("GzfVAADRRVGYXtXcbA",(0x36)) .. zoY("AzcDcADAAbDAWReAee",(0x36)) .. zoY("GbADRVfVGYGWWz",(0x36))),(zoY("AzsfsRVtscsXVzcRcs",(0x84))),(WOio("eAWDXbXYtXbVYssYsGVYcWfAfqGRDXcVAs",(0x99)) .. WOio("qcYGtGtWYVzVXtARstVDczfAGGDGDtfXDb",(0x99))),(WOio("YRbYYsqDsVsAVbctfYfDRVRefzfseY",(0xc3))),(V8f("DAfGcDWAebDWeYzRfVWAXbGA",(0x16)) .. V8f("tXfGcfeGWzDeWAezfqbsbtGA",(0x16))),(br0fq("AzGffVAGesfbRetGtVDetWzqDfebeY",(0x84))),(zoY("GDRRRWDRstfq",(0xa0)) .. zoY("DXDXDAszGzRR",(0xa0)) .. zoY("DYDRsqfzRWRb",(0xa0)) .. zoY("DWDADz",(0xa0))),(zoY("VzRARVDqsq",(0x9d)) .. zoY("VsDqDtDXsq",(0x9d)) .. zoY("VeDfDYDRsq",(0x9d)) .. zoY("sWRDDXDYDX",(0x9d)) .. zoY("AY",(0x9d))),(awi("sYVWqtcVRqDtAX",(0x93)) .. awi("szAWAeVRYWRYDt",(0x93)) .. awi("szsAAfcWRbAcVb",(0x93))),(V8f("YzbeAfsVXqscRtqRAfDVYf",(0x92)) .. V8f("sRAtbfsAAVqXAGccYqAc",(0x92))),(WOio("YDtbDbssfYfAAGAesVRYAfVteAXAXX",(0x5a))),(mw2zn("bcffReYtYeAqYXWXeqzb",(0xdf)) .. mw2zn("zGRfseXWRYWWGXzXcYqb",(0xdf))),(V8f("zefRGzGDWWXbtRtfebbG",(0x68)) .. V8f("fAfAGqecbDtRebtDeAbR",(0x68))),(awi("szYfXRcbRWRRAe",(0x97)) .. awi("seAVAcVsqfRzRR",(0x97)) .. awi("sAAAAfssYYRV",(0x97))),(V8f("fYsGAeAYfW",(0xd5)) .. V8f("fYAWAsczDV",(0xd5)) .. V8f("fYAsAAccft",(0xd5)) .. V8f("AbAtARAADz",(0xd5)) .. V8f("cf",(0xd5))),(br0fq("GAfYfsGXGWGAtfeeeb",(0x4d))),(V8f("szsRsVAbAWRctWRbRXDqGc",(0xba))),(br0fq("scVVVAsqszscAGcWcX",(0xee))),(mw2zn("zcXXcGDsqWzfzzYeActXzD",(0xf6))),(WOio("XbYAqGsbVqcbAYAX",(0xd6))),(br0fq("etfVGXtq",(0x54)) .. br0fq("fAffGstz",(0x54)) .. br0fq("tqffGzGz",(0x54)) .. br0fq("tVGRGtGz",(0x54))),(br0fq("zzeXWebezbWRWDzGbAbD",(0x81))),(zoY("DeeAeteReXtYeXtsbAzttettWfzbzq",(0x3d))),(mw2zn("qVXzcRbYYeqccXcD",(0x56))),(WOio("RstfeAtfYbtR",(0x6a)) .. WOio("feeYtWbeeYWq",(0x6a)) .. WOio("fzefbfzeWqWf",(0x6a)) .. WOio("fqeVtc",(0x6a))),(br0fq("VfVeYGVcsWVqsAAtfscYAfcYADczcs",(0xdd))),(WOio("qWqzYDsz",(0xcf)) .. WOio("tzXDqtst",(0xcf)) .. WOio("bGzqbDsz",(0xcf)) .. WOio("XqYeqeDR",(0xcf)) .. WOio("qVYGqYsc",(0xcf))),(WOio("qGbbqRYAYYVYVccfcX",(0xba))),(mw2zn("AGYqDebAcYfAXXVDqYtR",(0xb7))),(br0fq("fsDqDVfbfefsGDtttz",(0x3c))),(zoY("RbeWtGeteRXeWXtWtqtW",(0xbe))),(br0fq("WRtbeeWWeAefWszz",(0x70))),(V8f("YYYWYeAX",(0xb)) .. V8f("YbYqYYYG",(0xb)) .. V8f("qbYtYYsc",(0xb)) .. V8f("qbqDVXsD",(0xb))),(WOio("YVqVYfXtszscAAAqAeDt",(0xc8))),(awi("AqctcAcbRecRVfDcfXGDGXtteteWts",(0x41))),(V8f("RcDXDYGefRGYGsWD",(0x8a))),(awi("DAWGzVzfWstYXGqDYYbR",(0xec)) .. awi("WezezXWtGfbGXYqfYebG",(0xec))),(V8f("fAGbActVtWRt",(0x52))),(mw2zn("etAYYDXe",(0x6a))),(V8f("VRVqctfqARAYcbReDR",(0xcf))),(V8f("ecWfWfzAXzsebRXAXGXGsz",(0x24))),(br0fq("XbbtbszcbRXbbR",(0x9c))),(awi("RDRcfYfeDWAftYteeceXtf",(0x3c))),(mw2zn("GsGVeszVXsbscsAsqstsWA",(0xf0))),(br0fq("ADVqsesXAXctGVDsctcVcRRXDeRY",(0xf6))),(WOio("YAbcYAYDqWDqAqAfAA",(0xbb))),(WOio("cVVWcccsAVDqDb",(0xfe))),(awi("GqtXGReteDWXzzWceq",(0x26))),(mw2zn("bADzcsqeAbAcfXtDYzccGz",(0x39))),(zoY("YWXfXsbeXAbAXf",(0xdf))),(awi("GGGDeseztbftzszzbDbYbt",(0xa))),(br0fq("zfeYeDWqWtWVzAbtVsqcbbXXbfqe",(0x7d))),(br0fq("tzDAGtfGfRGWbXeYtReztDes",(0x43))),(V8f("YWVqVfVWsesYAtAtDX",(0xdc))),(V8f("qYYeVtsbRGVfVAscRX",(0xed))),(zoY("XeYtYVYAztXsYGYbqG",(0xf0))),(awi("czRDRsDDDXDRGzGqGAttGA",(0x4f))),(br0fq("WAebeYtceXeYeXYzbXWsbebebq",(0x6c))),(awi("AqAtctcDRXDeARseDDfRtttVeYGb",(0x50))),(zoY("bsYAqRYtqtWGbAqtqeqcYbsVVV",(0x6f))),(zoY("YYXqXzXRbGtcqYXYbY",(0x61))),(V8f("fGGGWzXDtceszeWXzYzcbXqV",(0x43))),(awi("RsDGRXsGfsGftetbGs",(0x4b))),(zoY("XWYAqfYbzWXGqXYcqYYYqX",(0x6f))),(mw2zn("VsXYqWYezGAGDqWXAtDGVV",(0x63))),(zoY("GbRRDsGRGqcYRYGffWfGfeftGt",(0x2b))),(WOio("DffteseGzqzbzq",(0x60))),(WOio("AeVDAXAcRsDX",(0x1))),(awi("cscXReDqRRDsRs",(0x7a))),(awi("qVqRqDVsVfVVYzXsAYcscDRGRYcR",(0x88))),(br0fq("zcWYztWWzzzczz",(0x83))),(WOio("qzqsqeqXssVDGcsfAVRqRqfffV",(0xc9))),(WOio("DWfstseGezzAWVbGbW",(0x5b))),(mw2zn("cXRsYDWeXXWstDDzDetVDDteGq",(0x3c))),(br0fq("sqVqVAVVDDcDssAXAVAVcqcccz",(0xe5))),(WOio("XDqssDsYGAsfcbDqDeGVGfec",(0xe4))),(mw2zn("zRYVYYRWteeRYsAWcbXtXGDs",(0x13))),(br0fq("tYGRGWtVGfXzWceVtfWqWt",(0x56))),(br0fq("XfzzzXzcbG",(0x9c))),(zoY("XesRVfsVVqDzcDVVsfVqVV",(0xfd))),(zoY("sYcWAqcWAcAXAscYcc",(0x11))),(mw2zn("zGDDDAzssXeefWAeAfqDeV",(0xd2))),(WOio("bfYVYqsqsfcV",(0xd4)) .. WOio("zfXRqDscVqcb",(0xd4)) .. WOio("YeYGqXsfsVcV",(0xd4))),(V8f("WbeDztWcXfVVbcXebcbGqeqbqAsD",(0x18))),(zoY("GXDcDGRfRXRcRX",(0xa3)) .. zoY("RWDqstfGRcDXVb",(0xa3)) .. zoY("GbDWRbDsRqRWDq",(0xa3))),(awi("RtDtRfDsDWAVGGtstAtDWYtW",(0x39))),(zoY("GRRYDzRVRzRYVqftDWGV",(0x22)) .. zoY("RGsXfXRfDfDcRGRRDW",(0x22))),(br0fq("AXYRVVVcseVfAqAAAW",(0xe8))),(WOio("zRzqWezeXYbY",(0x86)) .. WOio("bReDzcWsXbbW",(0x86)) .. WOio("tzzezzWRbAbf",(0x86))),(mw2zn("WcYsfYcqGYYeRfqDss",(0x2))),(V8f("WfzAbszDbVXfVzADqqYAYXVeYDVfcV",(0xfa))),(WOio("ebWXXeXctXbRYfVDsA",(0x99))),(WOio("XsqfVfVXVGcGAs",(0xde)) .. WOio("YzqfssVRVRGzsq",(0xde)) .. WOio("YDYXscssVX",(0xde))),(br0fq("zqAbAtbVAVVGXYAXcYqqcccD",(0x1b))),(br0fq("eqtstYez",(0x65)) .. br0fq("tqGAtfeb",(0x65)) .. br0fq("bsWeeWtb",(0x65)) .. br0fq("tbGRtAeY",(0x65)) .. br0fq("GD",(0x65))),(br0fq("VsYRYAVqVD",(0xd8)) .. br0fq("qVYRVWRcAz",(0xd8)) .. br0fq("YcqDVeYsVY",(0xd8)) .. br0fq("YcYX",(0xd8))),(awi("ezesYWWXzcVDqYbeAYYzXfRWstYqft",(0xff))),(awi("cttVeqWtGX",(0x43)) .. awi("cttqebtRGA",(0x43)) .. awi("tWGfeqtRte",(0x43)) .. awi("tftReD",(0x43))),(awi("eVGcXzqeqcbt",(0xf8)) .. awi("zzWVtbXAqVqt",(0xf8)) .. awi("zfzRbDXGXcYz",(0xf8))),(mw2zn("qecsYRYttY",(0xec)) .. mw2zn("qesseRzeYY",(0xec)) .. mw2zn("bbesYRzeRY",(0xec)) .. mw2zn("GDzeVX",(0xec))),(awi("fcGsGeDGRWeAWVzWtY",(0x31)) .. awi("fAfVGstctYeGeXtAfq",(0x31))),(V8f("DAsDAzscczcVcVRqDG",(0xc6)) .. V8f("sXAYAqAbcVctRAfX",(0xc6))),(mw2zn("XzssbGtbsAfeWqXDWt",(0xaa))),(V8f("DffYGtfVfRGcGctXWb",(0x7d))),(zoY("WAWAzezVzVzRzsWs",(0xcd))),(mw2zn("bcWfRXtVcfYt",(0xb)) .. mw2zn("GAzfWXGcAGqW",(0xb)) .. mw2zn("sbGsGGGe",(0xb))),(awi("AGcqRXDcftDRDzGYtYfD",(0x5c))),(mw2zn("ttRcszGDebfRGWteRVcWYAGXzRtYsD",(0x57))),(br0fq("eWfzfsGz",(0x4f)) .. br0fq("zzeWGRGt",(0x4f)) .. br0fq("fqzVette",(0x4f)) .. br0fq("DGGzfcGs",(0x4f)) .. br0fq("GWfR",(0x4f))),(mw2zn("GcfDeftebzqqezbsXcbRzGXeRzXXzb",(0xfe))),(mw2zn("sqGbXzAtYGXDRV",(0x32))),(WOio("tAWsXzXYbqqRqfsADe",(0x99)) .. WOio("ebWDbcXYXYYeqAsW",(0x99))),(V8f("fcfRtXtetbtRtfWqbc",(0x68))),(WOio("tYWDbcbWbV",(0x9d)) .. WOio("zqWsbGbcbX",(0x9d)) .. WOio("tqzRXbXRbt",(0x9d)) .. WOio("zWWD",(0x9d))),(br0fq("XsqcqbqXYAYeYXAsVXVbVcAessAsAR",(0xc7))),(zoY("cAfeGWAfGcfD",(0x55))),(awi("DDDVftDt",(0x73))),(mw2zn("VDftAescqfqX",(0xf4))),(WOio("WVXRecbfWqeRsYDzfs",(0x25)) .. WOio("WcXYtXbttftYsYRGRs",(0x25))),(br0fq("RGcYRzRzeqfcDeDWfeDcfcfAGt",(0x1e))),(zoY("AGVssGsDDtcDVXsbVDsXcYcbcq",(0x80))),(zoY("XqeXtqXWtGtebXtWzfbqeAzc",(0x1f))),(mw2zn("fzseYGsDzAXVGYeYbYfetftDqs",(0xf2))),(mw2zn("XAzDfReGbGztstbetqDXWXeYqb",(0xff))),(WOio("XeebzcqYteGXVfDADWAXVsVt",(0x3d))),(mw2zn("cVYsWVXsesqA",(0x90)) .. mw2zn("YsYsfszVsAqD",(0x90)) .. mw2zn("DsYsfsbVfAqD",(0x90))),(WOio("AfsDVXAfAGRG",(0xf4)) .. WOio("DfAXszcWAGDz",(0xf4)) .. WOio("DfAWsbcWAGDs",(0xf4))),(zoY("fRVtqbeDYVXG",(0x7c))),(zoY("fWfGGzGsGzceRzfbfA",(0x2e))),(br0fq("DfczReReRDesGeDbfq",(0x1c))),(mw2zn("sbbDAYtR",(0xd7))),(WOio("eRXRXt",(0xf9))),(V8f("tbtcfXWfWcGs",(0x19))),(mw2zn("zWRGsR",(0x3d))),(br0fq("stGRfVAetRfYAffDfWcffDte",(0x74))),(br0fq("VGqbYWYWYfRAAWVXsYDfcqssAsAD",(0xcd))),(awi("RqRffWRsAXGttqfDRsesWsWDzGeV",(0x21))),(awi("DGRczX",(0xa8))),(br0fq("GXzzbWtXzYzR",(0xd7))),(mw2zn("ebzWcA",(0x1b))),(br0fq("ttzYqDeWzDXq",(0xe4))),(zoY("fYbtXYet",(0x7d)) .. zoY("VWqteAqD",(0x7d)) .. zoY("cseAYcbW",(0x7d)) .. zoY("fbqsbXeG",(0x7d)) .. zoY("ceqA",(0x7d))),(awi("bfXYWDeXYWYAYeXG",(0xde)) .. awi("zGbYXcbWefYWYzYA",(0xde))),(V8f("cARWDcGD",(0xb5)) .. V8f("cAReGcWz",(0xb5)) .. V8f("tfRADsfW",(0xb5)) .. V8f("RsDeRDGq",(0xb5))),(awi("cYcGcqAb",(0x99)) .. awi("cYRtsqYf",(0x99)) .. awi("qzcYcVcG",(0x99)) .. awi("AVctRbAc",(0x99))),(mw2zn("sfsXVV",(0x19))),(mw2zn("tzqVtfYYYGDtVqDDVe",(0x1a)) .. mw2zn("cVXGAXWcDzczYDDz",(0x1a))),(br0fq("XYbezbzVseYXbYbR",(0x99)) .. br0fq("zRzGzRVRqbbYXYXc",(0x99))),(br0fq("eebGXfWeXzXV",(0xf3))),(V8f("RzYqYfsYcs",(0xf9)) .. V8f("VtVsYDVbcf",(0xf9)) .. V8f("YYVXADDVsb",(0xf9)) .. V8f("YGsf",(0xf9))),(awi("qeqAbtWVVXVDVbYW",(0xcb)) .. awi("XWXAqfXXzeVXVqVD",(0xcb))),(zoY("ResfcX",(0x6c))),(mw2zn("zXbbWRAYAzcf",(0x25)) .. mw2zn("WzGtXDVqGWsD",(0x25)) .. mw2zn("DeYDXqfzsf",(0x25))),(br0fq("YzXDXtXb",(0xb5)) .. br0fq("ssYDbGXb",(0xb5)) .. br0fq("XVXcXVAV",(0xb5)) .. br0fq("qRbGXGqz",(0xb5))),(awi("beXfVDzqYtAc",(0x34))),(zoY("YVXAbcbeeW",(0xdf)) .. zoY("YGbGbRXbXe",(0xdf)) .. zoY("XXecYRXtXf",(0xdf)) .. zoY("XGbW",(0xdf))),(awi("WbzAWeGDbDXDqeYzbR",(0xed))),(mw2zn("zXfzeeGDqsVcesfXYeRzeeAGXRss",(0x42))),(br0fq("RYteWY",(0xa8))),(awi("AAcWRqADVsDbfADeADGDtDeeWzGR",(0x3d))),(mw2zn("fRAtceVsADXX",(0xc4))),(awi("qbqRVtqYbzVfAbVcqYcYRYRcDDcq",(0x83))),(WOio("qsDcDX",(0x66))),(br0fq("XYAXRYqqRsAVYqDcDRVzfeRX",(0x39))),(zoY("fqqsbeeWYzbAtV",(0xfe)) .. zoY("sRYDeWbVqXeqYb",(0xfe)) .. zoY("VbecqGYcetbcXb",(0xfe))),(V8f("RVcfRWGDWXfeGtGsfDGbWf",(0x89))),(V8f("cYADcefRebDtDGfVDRfzeD",(0x9a))),(br0fq("fGDeDDGDGtfVfsGctqts",(0x3d))),(awi("sXAGccstYVRRRDDbGtGsRG",(0x69))),(zoY("GXRbDARbVVfz",(0xa4)) .. zoY("DXRzRzVcffDY",(0xa4)) .. zoY("ReDVDAVcfXRb",(0xa4)) .. zoY("RYRXRcDsDe",(0xa4))),(mw2zn("qecsYRYttY",(0xec)) .. mw2zn("qesseRzeYY",(0xec)) .. mw2zn("cYbDDDYtqY",(0xec)) .. mw2zn("bbesYRettX",(0xec)) .. mw2zn("Vb",(0xec))),(awi("fXGDztettsbRtGzzqbbqWRYG",(0x5d))),(awi("XebRXbbb",(0xff))),(awi("RARDefDARszcfAGcXXtqesYe",(0x6f))),(br0fq("zceGWsWDYY",(0x7f)) .. br0fq("zXesesWsze",(0x7f)) .. br0fq("eAWXWRefWf",(0x7f)) .. br0fq("ebeA",(0x7f))),(WOio("ezWYWXXetYXbqWYbsA",(0x97)) .. WOio("zDWYWWXXXzYzqWqf",(0x97))),(mw2zn("seezYXGX",(0x8e)) .. mw2zn("VtAztYYz",(0x8e)) .. mw2zn("GeRzVXfY",(0x8e)) .. mw2zn("zeRzAbqY",(0x8e)) .. mw2zn("sY",(0x8e))),(br0fq("fqRADbDV",(0x2a)) .. br0fq("tffXRsRs",(0x2a)) .. br0fq("RXRDRGDA",(0x2a)) .. br0fq("RDcGRGRf",(0x2a)) .. br0fq("Rt",(0x2a))),(zoY("GDVcsffzsGVAfqbzXV",(0x74)) .. zoY("GecGcDfDsfVWfbqzXt",(0x74))),(mw2zn("XseAbXbVsGVt",(0xfb)) .. mw2zn("eGbfqXeVDGeW",(0xfb)) .. mw2zn("XbVsXGbe",(0xfb))),(WOio("tqWVXtbW",(0xa4)) .. WOio("qftXXXbA",(0xa4)) .. WOio("WGWqXetY",(0xa4)) .. WOio("eAWbbRXz",(0xa4))),(zoY("qtbRbqYAzRXD",(0xea)) .. zoY("bsbVbzYVYszs",(0xea)) .. zoY("YRbtXAqc",(0xea))),(br0fq("zXesWzWY",(0x79)) .. br0fq("XDzfWqeG",(0x79)) .. br0fq("eRecWWqR",(0x79)) .. br0fq("WseDtGeV",(0x79))),(V8f("GeGWGqGstcWX",(0x81)) .. V8f("fttVGftbGReq",(0x81)) .. V8f("GqGctVGftV",(0x81))),(zoY("WqebeftYte",(0x44)) .. zoY("eYeteAtftR",(0x44)) .. zoY("WYtXteests",(0x44)) .. zoY("ezeb",(0x44))),(zoY("cGfVReAVGcRV",(0xd3))),(WOio("fDRfGbfcetbfzWzYzXXGbVbf",(0x43))),(mw2zn("AXGfXcXXfetsAzctXDRqGzcf",(0x65))),(V8f("tteteYeeWYzfYVzbbzbRbVYs",(0x3d))),(mw2zn("eeDcYXsfYsDtYsAYseWceXbD",(0x96))),(zoY("XWszsDVtszVeVz",(0xfd))),(awi("AbARAVRXcqRAcY",(0x90))),(mw2zn("YGVtGeeVbfsX",(0x14))),(br0fq("XtbbbVbWXqAtYWqYXDqGYbYt",(0xa3))),(br0fq("sbVVVRVqsAfbcqAcAeczcVcb",(0xe7))),(mw2zn("GXfAzzWsVeXXtcfbeRsWWcWz",(0xa9))),(br0fq("VbYVYRYqVADbAqscseAzAVAb",(0xd7))),(awi("cXcRRcfefqfWDsGDtDGz",(0x56))),(awi("bDXbqzYsYfYAYesXAXVc",(0xbe))),(WOio("bzWXzbsbGtGscffYVWRVsGcc",(0x4e))),(V8f("bWXYXGYG",(0x2d))),(V8f("bsXXfDGRAeeeGYcYtDGtDteWzsfb",(0x2f))),(WOio("AXcAcDcXDeDXfzADRVeqtYzXzVXY",(0xa))),(br0fq("AtseVbVVsRsbsWGtRDcXcfcVcXRq",(0xe9))),(WOio("VsGRRsADsXctRYsfVYeWqfXD",(0x83))),(awi("scqAetDGbDffteqq",(0x77))),(awi("DVDqfcGeRf",(0x6f)) .. awi("DVftDYRRAV",(0x6f)) .. awi("cYVDfGGefD",(0x6f)) .. awi("VbDsfWfVGz",(0x6f)) .. awi("fW",(0x6f))),(zoY("YAezeqYcezztAADG",(0x30))),(br0fq("DVceczRbcfeYfGftDzDYfc",(0x1a)) .. br0fq("ARAAtVDARYRfDtDXWqGz",(0x1a))),(V8f("ezzDAYfVVAGsGqAe",(0x71))),(awi("XeAfARReRYAb",(0x99)) .. awi("AzsGcYcGcqAc",(0x99)) .. awi("sDAzAfsGYXDY",(0x99)) .. awi("VGYXRA",(0x99))),(awi("stqztsDVbqfYGAXG",(0x7e))),(WOio("VzRADfGYfXAb",(0x2d)) .. WOio("VVDsDVfAGbGq",(0x2d)) .. WOio("cRsVGVGXGVfV",(0x2d)) .. WOio("AssVGD",(0x2d))),(mw2zn("RAfWssAeebRcsXbDczRAsW",(0x9)) .. mw2zn("RtARYetqXGqbfffqYADe",(0x9))),(V8f("YcAVeWXzGXqbqetR",(0x6))),(awi("stfDfctttqfz",(0x5a)) .. awi("fWDfGqGfGXfA",(0x5a)) .. awi("DRfWfDDfcbeq",(0x5a)) .. awi("Decbts",(0x5a))),(awi("tftRWeWYtb",(0x39)) .. awi("tfeqtDtWDf",(0x39)) .. awi("fDRzWXWYWz",(0x39)) .. awi("cAtGeVefWs",(0x39)) .. awi("tb",(0x39))),(WOio("fssRXGtfYsYfWYzfWYYWtfzD",(0xe3))),(awi("tqcXXcWAsVzsbRce",(0x2c))),(mw2zn("XtteqbXqGb",(0x7f)) .. mw2zn("AzXXRXzqsq",(0x7f)) .. mw2zn("eWcXcYtzeY",(0x7f)) .. mw2zn("AqVtRYbq",(0x7f))),(WOio("tsqVXXWtzVezVefR",(0x3))),(mw2zn("cVDszVXVbssczDRsbVYc",(0xf0)) .. mw2zn("tAYDAsssDsVseAeDsV",(0xf0))),(br0fq("GVXDzetVzqqtezXWbYWzXWqq",(0xd9))),(mw2zn("YbbtbGRV",(0xf3))),(br0fq("ffXbzqttqtbY",(0xd2)) .. br0fq("ffWDWWGfWDbe",(0xd2)) .. br0fq("GeXbWqGfXqXt",(0xd2)) .. br0fq("fGXsWY",(0xd2))),(zoY("bzVAVVsqDqAtsXssRAcb",(0x7d)) .. zoY("YWsfVcsYDqAzsGVbVbsz",(0x7d))),(V8f("zYXtVAbWbbbAVX",(0x32)) .. V8f("WfWRbsbeqXsGXW",(0x32)) .. V8f("WGzRbVbsqGAq",(0x32))),(zoY("zGtftReAXWzRts",(0x3f)) .. zoY("tAXcWctXezeVtW",(0x3f)) .. zoY("XfWceYeReRec",(0x3f))),(br0fq("XbbqbtbsXe",(0xa2)) .. br0fq("bzbAzRXtXq",(0xa2)) .. br0fq("XzzYbebzXs",(0xa2)) .. br0fq("zGbq",(0xa2))),(br0fq("AesbVActsVARscAsRRcWcDcDcR",(0xf0))),(V8f("XGVGzYqcsqbccAscqeAVRDYsccfXVc",(0x85))),(mw2zn("zVtccGqcYefWsbGX",(0x1e)) .. mw2zn("fsDcDDWfseRWfbcY",(0x1e))),(WOio("DtGetztXYDeG",(0x61)) .. WOio("GzGYeWeVWcze",(0x61)) .. WOio("fXfDeVtb",(0x61))),(br0fq("AeYWYVVW",(0xde)) .. br0fq("RWsVVAYf",(0xde)) .. br0fq("YDYXYqst",(0xde)) .. br0fq("qfYfYDVz",(0xde))),(V8f("bDXXqsXRYcYYsA",(0xe))),(mw2zn("RYfWbetRtsDqbXGtbGDV",(0xb3))),(zoY("cqcbAVAzAectAWsfccAtct",(0x8e))),(br0fq("zVWAWqWsWDbqbtXRbzXqbf",(0x8a))),(br0fq("ARqsctcq",(0xd8))),(awi("zRzVbGzAXAXVYXYDVbVbYA",(0xd3))),(awi("ffGVbztb",(0x23))),(awi("YeXecsXGVqDbscAcfDcVAztYDXccWX",(0xba))),(awi("WVzzzWWWtzXcqsYzbV",(0xf0))),(mw2zn("qGGsczYGXzXecAtbcD",(0x56))),(WOio("VDDGfeDcccVRGfVDYteVXRbD",(0x8d))),(br0fq("AcYRVWVRftczAXAXAXctct",(0xe8))),(zoY("VsctcqDtsRfcDzDsDGRbRb",(0x9a))),(br0fq("qszAbtbAsfYeqzqzqzqfqf",(0xa6))),(zoY("AXAGAVcVAqVecRAbAXcXcq",(0x8e))),(mw2zn("czAXqqscVcXDqGGtWWzXqX",(0x4e))),(V8f("AYAqcsAGfWcDRYRcDWtq",(0xad))),(mw2zn("GqqYsbDbbzbzGzzttGWGVDqDWARctc",(0xb1))),(mw2zn("WRAeqWXXWRYDAGeWcq",(0x5d))),(V8f("AsARcefcReDAGA",(0xb6))),(V8f("qqqsYcsX",(0x11)) .. V8f("XfYVYDYf",(0x11)) .. V8f("XfVqYRVW",(0x11)) .. V8f("qcYVqfYV",(0x11)) .. V8f("VW",(0x11))),(V8f("WfzezqYt",(0x46))),(mw2zn("WeecfXsDRqfV",(0x59))),(V8f("sGcbcRDR",(0xd0))),(V8f("qqqGbXAqYGXRsGRbYtcWDRVW",(0x8e))),(awi("WczWqRtGXtVXXWbGAeVWXecGVAYVDY",(0x5))),(mw2zn("qAsGWzqeGqeccRAecWtbYRzDXGzWAq",(0x4d))),(zoY("VDcRcWARftffDGDbDcDGRAVcGcRtRz",(0x98))),(WOio("DXGWtftWbtttWzXAbzYeYqWXAcVfcG",(0x5e))),(awi("XWXsszzGYYARYsqbRVsqYRfq",(0xf9))),(awi("VXVRRqYXARDGARAsGcDRAcesfbDWze",(0xab))),(mw2zn("bceWefetcGRYXeWVDtYfsXtDqqtR",(0xe7))),(V8f("qXqVVeccYfYYVYVGAAfXsDsGAXft",(0xd7))),(awi("sAAYsfYbReDVDVftDXAAtWeteAfG",(0x49))),(awi("WDzAzetYXbqcqcYzqVzDsXAzADVW",(0xb6))),(WOio("DWestsWWWczzbY",(0x70))),(mw2zn("qcWVcYfXszGeqfRDfV",(0x32)) .. mw2zn("zsDYRXWWReWfAfVc",(0x32))),(awi("WGzVzzbsbYXVqbbcYVVtYcsbYsVc",(0xc6))),(zoY("sscfcqctAtAfAt",(0xf))),(zoY("bRYXYYqAYXYGYs",(0x70))),(br0fq("GbfqftfsGeGRtzGXts",(0x42)) .. br0fq("fWGVDRfqfVGfGDtb",(0x42))),(zoY("zWzbeYzAWGWDtqWezGWAzVWWzYzW",(0xca))),(V8f("AWAfcYRtfA",(0xcc))),(awi("ffGXGRebWtWezezYWV",(0x26))),(V8f("XRXWqYqbYtVeYYVXVz",(0x3))),(mw2zn("tzeseGfbVAWeXqcDXt",(0xda))),(mw2zn("bVetXqtGXbqfYzDcte",(0xd9))),(br0fq("WztXeezeWbeReDWGzAzD",(0x71))),(awi("DeDcfXDGfRfYcstqetWVWtWczczDzb",(0x16))),(WOio("zWzqzqXXbXYR",(0x92)) .. WOio("teWYWzXDYGqc",(0x92)) .. WOio("tGWeWYXfbs",(0x92))),(mw2zn("GsbeqXtGVbcRGWRAcz",(0x9))),(WOio("zteeWzWXeDqbbcYGYcsVRGcectAs",(0x81))),(awi("tceWeszezDzfbfXbbX",(0x9))),(awi("zAXbbGqWqqqXYGVesz",(0xd6))),(zoY("XfqYqsYRqYVDVG",(0x77))),(br0fq("fGRtRqDtWbGqfsGtfsfGGfbYestReX",(0x2c))),(V8f("GWGAtfteWteRzG",(0x69))),(zoY("XGqAYtsbVGVssYstsX",(0x7a))),(mw2zn("GbqeeARqbesDRYqzzG",(0xb5))),(zoY("bfYYYsqRYYYDYG",(0xef))),(V8f("cAcDDqetDzDtDqfsfftYbeGsGctezR",(0x7b))),(WOio("cbcRcRDzDcRq",(0xc)) .. WOio("VYADAsDcfeDe",(0xc)) .. WOio("VsAcADDVDY",(0xc))),(zoY("zbeGtGebeYezzeWV",(0x46)) .. zoY("eezReGtWeYeXtfWs",(0x46)) .. zoY("eGtAeVtWeYeW",(0x46))),(br0fq("zzeYtDWeWVeRWRWbzA",(0x73))),(V8f("VYAWRz",(0xea))),(mw2zn("zcfqWtcRGqXzbG",(0xb5))),(mw2zn("cAYGszWefqGcqRWeRWWbVRGDRGXWsq",(0x7d))),(mw2zn("GzssAGRbGAqeRqeDVt",(0xa))),(awi("bzbAXeqsYXYqVqVRYD",(0xd1))),(awi("RbRcDWfAGqGYtYtDGf",(0x50))),(br0fq("cbsGAWfRDtcWAfcYczRsRz",(0xf9))),(zoY("zDtVeqtAWDWczszqzY",(0x49))),(zoY("qsYfYGzYXXYXqzqWYAqbqf",(0xee))),(WOio("zYtYtVzsWXXeXVbt",(0x73))),(WOio("tfbRbeYf",(0xac)) .. WOio("WVXqbXYc",(0xac)) .. WOio("ebXqbzqc",(0xac)) .. WOio("eqXVXfqc",(0xac))),(WOio("fsDcRGRYfWtVectsztWz",(0x37))),(br0fq("tqGsGYtztAGfeWeVqeWGWqWGWXWcze",(0x55))),(br0fq("XYWVWfzVVRXfXeXVXeXYqqAGVeYbYD",(0x94))),(WOio("YeYzYsstVqVe",(0xcf)) .. WOio("bWqWqRsVcRsq",(0xcf)) .. WOio("bRqbqVscVA",(0xcf))),(awi("GbtGebWtWAzzWfbbeGXtXWqRqtYAqX",(0xe6))),(zoY("RtfAGRfX",(0x35)) .. zoY("GcfRfDGD",(0x35)) .. zoY("GYfcDGGD",(0x35)) .. zoY("GDGDfDff",(0x35)) .. zoY("GY",(0x35))),(WOio("esWtXztsXDqcqGsRsAcAAW",(0xa2))),(WOio("eeXzXsYt",(0xaf)) .. WOio("WAXXbVqV",(0xaf)) .. WOio("WqXWYAqV",(0xaf)) .. WOio("WRbbbVYc",(0xaf)) .. WOio("Wq",(0xaf))),(zoY("zDeWtcbcWstetGzqWfzVzA",(0xc4))),(br0fq("YffeDqVDfWfqssfbGfAcGqDG",(0x60))),(mw2zn("zRcAqcXA",(0x61))),(awi("VGYtDbcecAfDsYDetRDXRtWbGWDVbW",(0x9d))),(br0fq("zztbtAeb",(0x70)) .. br0fq("XbWqtsez",(0x70)) .. br0fq("tGtYXfzc",(0x70)) .. br0fq("GGtReDeX",(0x70))),(awi("YeYGVsXf",(0xda)) .. awi("YWVtqYzD",(0xda)) .. awi("bAWcVqVW",(0xda)) .. awi("YtqRVesW",(0xda))),(V8f("bDbGYVcWqAqRYWAD",(0xa)) .. V8f("bGqzXfXDseRtYXVs",(0xa))),(V8f("RYVAqDVAWDVcqVbeVsAfXAsRRqqR",(0xa4))),(V8f("zWbbzRqbsfXDXVYWYXsDRVVtVWVVRz",(0xf4))),(zoY("fGDfDRRAVWDcGsGVfWGcctDfGffWGb",(0x27))),(zoY("qzqAqVYqzqXYYXqRYfqGWbXWVAsfVV",(0x6d))),(awi("AcAsfAcWsDteRGcXeG",(0xc0)) .. awi("WAYYcDsftWDGfVec",(0xc0))),(V8f("cqqfYtYqce",(0x6)) .. V8f("qsYXYeVWAR",(0x6)) .. V8f("YXsWRbYDse",(0x6)) .. V8f("YVYtVAVt",(0x6))),(mw2zn("zXsGYVezDGGzDeeARbDD",(0x36)) .. mw2zn("bGtVszsRfYszXGYXDG",(0x36))),(awi("sAsfcWcesYYADWftfAcG",(0x79)) .. awi("scczAsRzccAfVRfzDG",(0x79))),(WOio("WczetzYstXWAsWGRffAVRAVYXeWV",(0x2f))),(V8f("WGzezYYW",(0x45)) .. V8f("zszsqYsz",(0x45)) .. V8f("zXzzzVXt",(0x45)) .. V8f("zWqWVRXt",(0x45)) .. V8f("zXXW",(0x45))),(zoY("YXbbXAbbtV",(0xe4)) .. zoY("YeXDbcbVXR",(0xe4)) .. zoY("bqXVbDtcqc",(0xe4)) .. zoY("XVXtXs",(0xe4))),(awi("zbVRsAAbYs",(0xbf)) .. awi("VVVtVcscYD",(0xbf)) .. awi("XYzDVssVAA",(0xbf)) .. awi("sDstAb",(0xbf))),(V8f("WsfRcqfXsefXRYAzfcetcRGfWVRf",(0x42))),(mw2zn("DeGstRDtDY",(0x3c)) .. mw2zn("WXYsXDAtVY",(0x3c)) .. mw2zn("eXestfVXWX",(0x3c)) .. mw2zn("qezX",(0x3c))),(WOio("qeqqYWsqRRscAtAbDG",(0xd2)) .. WOio("bGYDWqADVDczcDAc",(0xd2))),(WOio("zteeWzWX",(0x81)) .. WOio("XeWtWXWc",(0x81)) .. WOio("eqtczsqA",(0x81)) .. WOio("WXtXzcWX",(0x81)) .. WOio("eG",(0x81))),(zoY("fWVtAffbYbXzeGXtqRtcXqXzttqVXz",(0x79))),(zoY("tebVbfXVebYqbebGtVqDXYYWYDYY",(0x5e))),(br0fq("qWzzzsbzsYYXXWqWAcVVqtqDYfYq",(0x9f))),(WOio("ffDYfefYXcWstfztqYYWXVbDYWqV",(0x43))),(awi("qRqVYDVfqAbcsVARVDqGRYDXDGcb",(0x84))),(WOio("bzqAsVsXcAAtcq",(0xdf))),(mw2zn("ezqtWeWGYGXDADYcAAbc",(0x81))),(WOio("cWcsAsRWRcDzfY",(0x10))),(zoY("GXDqDtGVfVGGfeGRfGfX",(0x2b))),(zoY("DqfGfetbeGtXtY",(0x3b))),(V8f("VssWcWfXAectcscXfq",(0xd0))),(WOio("bAqeqeVAVzAccG",(0xd8))),(awi("GYGfffRceGWtWYzceA",(0x1f))),(awi("qzqcqYVbYXVsYq",(0xd1))),(WOio("fbGqfYtDtbYGtezeXDXc",(0x52))),(awi("GtGVGbeetWeqtz",(0x44))),(V8f("fcGDGXeDXYeqeeWcWfXq",(0x5e))),(V8f("bzbcXGXWYeqDst",(0x18))),(WOio("eDWYzWXRbAYcqzWtcVVYAcADRcDY",(0x97))),(mw2zn("ztqVRebVzeAscW",(0x48))),(mw2zn("RXfADeRqfDAeWDAGYXAceeVqXDVe",(0x1a))),(zoY("ttWeWczfWezzbD",(0x56))),(br0fq("WAeAWqeAWqWszAzWVXXGbfbWXVbAXf",(0x79))),(br0fq("tefAGAfYttGVGR",(0x4d))),(WOio("AfsVVWAbAWDeRfRRcXRzeAeRttWtWW",(0xf5))),(WOio("WsttzfWcWtbAXV",(0x79))),(br0fq("DscYRzRAcfRXRD",(0x1a))),(V8f("sVAtcbAYRqRWfX",(0xc3))),(WOio("qVbRYqqXVDsfct",(0xc5))),(WOio("beqVsqszcVAWct",(0xe1))),(mw2zn("WcDDGRsDeAceqtbWszYXfbfYRb",(0x6f))),(zoY("YfbYbsXRbYqDqG",(0x67))),(mw2zn("fXqXsWteebRebfsfDDbDtAGcbA",(0xe1))),(awi("scAzsGcRADReAf",(0x99))),(awi("tGtWeqGqDRzzzDzfbeXczq",(0x5))),(awi("RADWRffcDRGtDD",(0x6a))),(V8f("WfbcbYYYAeXAqtqGYRYWAY",(0xd))),(br0fq("tVGetefftYGGtz",(0x54))),(mw2zn("WDtRfGbfRWcbtzfWzXqbVqsb",(0x2f))),(V8f("sWsAAfAeRtcRDG",(0xc9))),(V8f("AWAVcWRbDVezRRDWfefffbes",(0x9b))),(awi("fDGXGetfGGeztt",(0x47))),(zoY("cGsAsqVYssVbVYVD",(0x2))),(WOio("sGAfDbDeGfGRGW",(0x23))),(br0fq("zVeXWXWqefWczRzb",(0x7b))),(br0fq("tDGGGstW",(0x5b)) .. br0fq("GqtetVGA",(0x5b)) .. br0fq("GAtteqGA",(0x5b)) .. br0fq("GtGWtVtY",(0x5b)) .. br0fq("GA",(0x5b))),(zoY("YVbWbDqWXcXcbDXYbAqAYeYVYV",(0x61))),(zoY("WttetcefteezWD",(0x46))),(zoY("DDGfGVftGteYtsebeYeD",(0xb7))),(br0fq("GRfXGXfWGcGzGY",(0x48))),(V8f("XzqYqWqeYXYWVqVWVbAD",(0xf8))),(awi("XAqWXfYcqRVtqD",(0xda))),(V8f("tbeVezeWWqWzzYzzzXXf",(0x47))),(mw2zn("DzeqWVXRtfAzcY",(0x4d))),(br0fq("DecbcfRfRqDXRDDAfcfz",(0x20))),(zoY("qWbVXAbc",(0xe6)) .. zoY("XsbfbcXz",(0xe6)) .. zoY("XXbsYsXz",(0xe6)) .. zoY("XGXGbcbt",(0xe6)) .. zoY("XX",(0xe6))),(WOio("DcGstqzqttzszGXqqWXtYWYA",(0x59))),(V8f("AqARcscXRGDbDXDGfzDGfcez",(0x97))),(br0fq("zVeReRYXXWzfWfbbVfqt",(0x82)) .. br0fq("eeecWcWzzWWAzYbVbt",(0x82))),(awi("XDqqqVqf",(0xeb))),(br0fq("RWcbAfcYcGRADeRzDY",(0x10)) .. br0fq("ctRqAAcbcqRRRcDW",(0x10))),(zoY("DqfbGYRGfDfbGqeYWGtDeztz",(0x34))),(WOio("cGVfcbceDfDRDW",(0x3))),(mw2zn("WAsbetDsVzstfRXqVzWf",(0x95))),(mw2zn("zzXqVVDRAffzsY",(0x6d))),(mw2zn("bRVcWVzbseAzGtXGVDWs",(0x92))),(V8f("qqqfVWYXsbstcz",(0xf5))),(WOio("RzeGtRebzcqqqAXVYAqW",(0x6b))),(awi("fGGYGzetteeXtW",(0x45))),(mw2zn("VfefbtGzVYRWbbDbDYtb",(0xbf))),(mw2zn("qqttbVbzeAqXcDVYRD",(0x17)) .. mw2zn("eeWVqzAcXXGDfbAf",(0x17))),(mw2zn("sWqAtbVD",(0x56)) .. mw2zn("eeDAbXWG",(0x56)) .. mw2zn("ezecbXYG",(0x56)) .. mw2zn("ftfcYbcG",(0x56)) .. mw2zn("GG",(0x56))),(mw2zn("RseDzeWbtsfDtezXssVRYeAY",(0xbc))),(mw2zn("VXWWcXRX",(0xde)) .. mw2zn("DetWXXAX",(0xde)) .. mw2zn("sezztYWz",(0xde)) .. mw2zn("cWqYRXqq",(0xde)) .. mw2zn("qWeXqq",(0xde))),(br0fq("tAtRtAtG",(0x68))),(WOio("tVWVztXG",(0x98)) .. WOio("zzWfWebY",(0x98)) .. WOio("zGWsezbY",(0x98)) .. WOio("zXzGWeXb",(0x98)) .. WOio("zG",(0x98))),(mw2zn("zzRWAfWRss",(0x42)) .. mw2zn("AzWeVGXRAc",(0x42)) .. mw2zn("AzDtWGRGXc",(0x42)) .. mw2zn("WDGA",(0x42))),(mw2zn("czXqtVDRWffzeY",(0xed))),(mw2zn("sRtWDqeRAtVXAfRecbRcWfzbsVVGce",(0x7b))),(WOio("WDeRtWWGWRbfXR",(0x75))),(mw2zn("eXVtXDfVbXqzXszsYXzeDDRVqXYebf",(0x84))),(WOio("qqbXYDYqqYVYsc",(0xbc))),(zoY("bGYeYYqeYcqtqcqsWbbAsGVsssVesY",(0xf0))),(br0fq("stYsVsYqVGVYVc",(0xdc))),(mw2zn("fWGfAVfbDfYsDtzeRAzYXtRRfqYzRG",(0x5))),(WOio("ffRADWGsfeeVtGeXze",(0x36)) .. WOio("DVGRDqGAGAeAtstb",(0x36))),(br0fq("sbqqqYAtYfVAseVXVRsAAXRAAqcqAX",(0xd2))),(V8f("zWzVbXbeXcqtqeqcqGqcYYsG",(0xb))),(zoY("qRYtqVzsXfYWqqqV",(0xed)) .. zoY("tWbRYbYVqbYVYDqR",(0xed)) .. zoY("bRzGXYYVqbYWqbqV",(0xed))),(V8f("RqRDDcfX",(0xb1))),(V8f("RGDtDbDYfstz",(0xa3)) .. V8f("cffqDRfWDAGb",(0xa3)) .. V8f("DbDsfqDRfq",(0xa3))),(awi("YeqbYVXVVestAWADAXctRtAWDGfbcA",(0x7f))),(zoY("cVVsVzAqcsAcAX",(0xa))),(awi("RfReDXcXscfYGqtVeztceqWqtV",(0x34))),(V8f("tRebWVeczAzqXs",(0x4f))),(WOio("AAVfctAcRGDRRVGYAYzsteteWb",(0x3))),(V8f("WfzqbAzDXRXVYc",(0x2d))),(V8f("AXRWcfffeVDRDDDcftGVGDGDWc",(0x88))),(br0fq("fDDqfqDzfRfbfV",(0x39))),(V8f("tGWRWVXVVWbqbYbXbAqWqYqYsX",(0x1e))),(zoY("XbqqYtsesz",(0xfb)) .. zoY("qXqWYbsVsf",(0xfb)) .. zoY("XXYYqGVGsc",(0xfb)) .. zoY("qeqq",(0xfb))),(V8f("ftfqGttWeqtztseVWXecXtWWWDqY",(0x4f))),(V8f("fbfAGYGztDeWezeDWeeDWsXe",(0x59))),(zoY("AAVfAAGcstcb",(0x8c)) .. zoY("sWVbGfsfcbct",(0x8c)) .. zoY("VYsXARcWccGX",(0x8c)) .. zoY("AYVDcGAR",(0x8c))),(br0fq("zYzszYzR",(0x95))),(WOio("WzteWYWqXbXz",(0x81)) .. WOio("etetzWWfqfbb",(0x81)) .. WOio("efeqzqWDXV",(0x81))),(awi("DffVfffRfVtceXeqeszztfbRXeWY",(0x12))),(WOio("GVGYfGGVeeeXWs",(0x4a))),(awi("RYDeDYDXDeAqGDtYtVtcWXtt",(0x3b))),(mw2zn("tcVqXtGRRqGzsG",(0x65))),(zoY("DWfeGefAfXfsAbDXeGeYeYec",(0x33))),(mw2zn("tttVYeVVteRstW",(0xf8))),(br0fq("GRDzfsfVfXfczftGtYtetzts",(0x3c))),(br0fq("eYttetGDeqtfeW",(0x63))),(zoY("qfXXbXbqYeYXzVbeYzqzqzqY",(0xe9))),(WOio("bWqqVqVXcXARAzReRD",(0xe2)) .. WOio("YbXtVWVqAfAfAXDt",(0xe2))),(V8f("YDseVRVcsGAAAqDXAAcXfG",(0xc7))),(mw2zn("qAtXzRXqeR",(0xc7))),(awi("GtGAGDeetYeWWeWYzzbYbczz",(0x12))),(awi("eqztWbebGXXWXqzf",(0x7)) .. awi("DeWWWAbebbbRWRet",(0x7)) .. awi("eDecWRzfzAXWbVzD",(0x7))),(awi("tDeqeVef",(0x3b))),(V8f("YGVtVbVYsscz",(0xf3)) .. V8f("qfsqVRsWVAAb",(0xf3)) .. V8f("VbVssqVRsq",(0xf3))),(awi("DADqfcGRGVGDeeGWWDzWtV",(0x31))),(mw2zn("XXeWVzteqesfbGqRADWcqcWA",(0x31))),(br0fq("tAffffbYWbettteqqtbeeV",(0x54)) .. br0fq("GYGqGzGsbReDeXtGeeeY",(0x54))),(zoY("sfsRsAsG",(0x80))),(awi("XsYeqYYWVeVDsAsVVf",(0xbb)) .. awi("qWqDYtVAstsfVqAt",(0xbb))),(zoY("bRYfYeXqYYVGssVcsfVqsDVRVb",(0xf7))),(WOio("bcVVVbVR",(0xe8)) .. WOio("WAcsVWVW",(0xe8)) .. WOio("qDsWsfRz",(0xe8)) .. WOio("XfsRsRVR",(0xe8)) .. WOio("qb",(0xe8))),(br0fq("WbtDeDtAWzeceG",(0x70))),(zoY("RqtDeDefeseDXtWftqtqez",(0xbd))),(br0fq("fYDtftRDfqDffW",(0x33))),(V8f("WDbAbqYqAtXsXGqfYcYeAq",(0xe))),(awi("tRebetWDefzWeG",(0x28))),(mw2zn("sXAWGzttcWDAXGqRtDbAeAXA",(0xe1))),(mw2zn("zRXtcXDVADfesq",(0x6c))),(br0fq("YfXXqcqAqYqDRtseVsVzVXVc",(0xbe))),(br0fq("sGVVsVVXsfsqsA",(0xeb))),(mw2zn("tRseXXAcAsXezXcsRDRtcY",(0xc))),(zoY("tqzGzezbWGzXzY",(0x53))),(awi("cDctRbAbVAfefcfRfGtsfb",(0x57))),(awi("XDqRYVVXVzYs",(0xd0)) .. awi("qfXqYtYAsWVV",(0xd0)) .. awi("qVYzYqstsq",(0xd0))),(awi("AccXcccscXDVfWfzfqttDcesefGb",(0x45))),(awi("WtWAzbWfzczqtVXXXGYYqGYAVAVRVz",(0xc7))),(br0fq("RqsDczcWAGcXtVDsDeRcRDDz",(0x6))),(V8f("VWVAsfsectARRG",(0xd9))),(zoY("AtszcGcRcYccGWVRAtAVce",(0x8c))),(mw2zn("ebbtGDYVWXcecf",(0x44))),(mw2zn("bszYRWDzRVbcqqtXbtefXV",(0xe3))),(zoY("YRbfXVbs",(0xe7)) .. zoY("bYbVbsXe",(0xe7)) .. zoY("bcbGYcXe",(0xe7)) .. zoY("beXsbsbW",(0xe7)) .. zoY("bc",(0xe7))),(zoY("sAAtAcVccfAVAeARAffsDcDcDcDG",(0x92))),(mw2zn("zzGDbqqeGcsqectsDzGRRYYescRXGR",(0x36))),(awi("RRDqDRDADqActWtRtDetWAtX",(0x36))),(V8f("RWRADfDeGtfRtG",(0x99))),(awi("XebbXVzVefYXYGVtVzsDYV",(0xc3))),(V8f("bbbRqtXzYWqfse",(0x17))),(br0fq("DzAARtcGcRRWeXGYDzfzDW",(0x13))),(mw2zn("zVXcYcXDbRsRcARettqWRWsXXbzYtX",(0xcf))),(awi("WDWtzbebGAXeXcXRXGYsXb",(0xe7))),(awi("zbbezGzX",(0x14)) .. awi("zRzWzDbR",(0x14)) .. awi("zRWbzfbV",(0x14)) .. awi("WGzWbRXW",(0x14)) .. awi("bV",(0x14))),(V8f("qDYqYWAz",(0x13)) .. V8f("qGYWYRYA",(0x13)) .. V8f("qcVXYAYz",(0x13)) .. V8f("qRqXYDqf",(0x13))),(WOio("AfAGceAbDsRYDGfzfztW",(0x8))),(WOio("zY",(0xed))),(V8f("XWXfXAqcsXRWYAYRVWcD",(0xfa)) .. V8f("qeXsYzqsVesfDtVssD",(0xfa))),(mw2zn("RsbRDefq",(0x3c)) .. mw2zn("bVXDceXX",(0x3c)) .. mw2zn("bVYfResX",(0x3c)) .. mw2zn("YsXDAtzX",(0x3c)) .. mw2zn("sX",(0x3c))),(awi("zRzcWeXDqWzV",(0x1)) .. awi("WAeDbsbXXAXf",(0x1)) .. awi("btXVbfqV",(0x1))),(br0fq("DbRqRtRs",(0x22)) .. br0fq("cDRVRGRe",(0x22)) .. br0fq("ReRYDDRe",(0x22)) .. br0fq("cYcsRGRf",(0x22)) .. br0fq("Re",(0x22))),(V8f("ReAWADfY",(0xcf)) .. V8f("AsAsReRe",(0xcf)) .. V8f("RsADRecR",(0xcf)) .. V8f("AtcActRV",(0xcf)) .. V8f("Rb",(0xcf))),(V8f("cscADXDq",(0xb7))),(awi("DqDfDAGYfVGRfs",(0x5e))),(V8f("zDXVYsAcqtYbqRVqsY",(0xa))),(mw2zn("YYfftbbRYWWcYz",(0x89))),(br0fq("tqteGztYGGXqztectR",(0x59))),(zoY("cVVWsbVDcYcVcsAecY",(0x89)) .. zoY("VfcbstVfARcAcGct",(0x89))),(WOio("YAXfqYbW",(0xba)) .. WOio("XtbAqRYA",(0xba)) .. WOio("XXbAYtXA",(0xba)) .. WOio("XsXsYGqX",(0xba)) .. WOio("XD",(0xba))),(zoY("zftYtseRtYWDWG",(0xc7))),(awi("bfqqXRYqqfqezGsqsWAYAccGcfAb",(0x99))),(awi("DbDRDVGXfqGAfY",(0x60))),(br0fq("GcDDDVfVfVGsGebbeftDteeYtseD",(0x3d))),(awi("sbstAbAWAcsAYVRqRfDRDt",(0x7b))),(zoY("VecRAWAqcscYAXAWDc",(0x13))),(mw2zn("cVVesqbfWXqDVzscbz",(0xc9))),(WOio("VtctDqGVGcfzGWeftszV",(0x20))),(WOio("AbVGcecXAtRWRRGVAGDXettsWcWeWG",(0xfb))),(awi("DeWszYbeeq",(0x22)) .. awi("efWWzqzXec",(0x22)) .. awi("eWtXfzzAzq",(0x22)) .. awi("eGzYWDbY",(0x22))),(br0fq("sYVtstYDsqVfsW",(0xe3))),(zoY("YXYfqVYRqbzzXcqVYz",(0xed))),(zoY("bfYYYsqRYYYDYG",(0xef))),(awi("VWYYqqbbsGscczAsAV",(0xa6))),(mw2zn("DzGeWfbDWV",(0xf2)) .. mw2zn("tzqeqftDzc",(0xf2)) .. mw2zn("XzetDGXRzV",(0xf2)) .. mw2zn("bDYc",(0xf2))),(WOio("bRYbVDcbcW",(0xe4)) .. WOio("qGYzsGVAcc",(0xe4)) .. WOio("qtbAsXsXcc",(0xe4)) .. WOio("YAqb",(0xe4))),(V8f("YXAeXsXcqesR",(0x1b)) .. V8f("XebGXbqRYeYe",(0x1b)) .. V8f("bzqtXRVRcqYA",(0x1b))),(br0fq("RVceReAfRYcGRz",(0x14))),(mw2zn("tbeARGfXbVAGft",(0x4b))),(zoY("GfRYRsDRRYfDfG",(0x27))),(WOio("XWqqsVszsYAbAq",(0xdb))),(br0fq("RWAcccAVRecscD",(0xe))),(mw2zn("fsXXWfcsztfefAtqVeXDbqYztf",(0xa5))),(mw2zn("YDVAbqfbRtGGss",(0x63))),(zoY("fcRYRDRqDqfDGXGAcqDtGRfRGD",(0xa7))),(awi("XRqbqtYDqfVWqG",(0xd8))),(WOio("bDsYVcVWAtcXDX",(0xea))),(br0fq("cqsGAGsRcXADce",(0x2))),(WOio("GDRYGcGWGttXtX",(0x3a))),(zoY("eqWbbfXYXeXq",(0xdc)) .. zoY("WXzXXcXGqcbe",(0xdc)) .. zoY("WczzXGXRXD",(0xdc))),(awi("WDWtzbebzDbRXfqsqeqRYRXfscAtYq",(0xc3))),(WOio("DseVeRtqzXzDXsbctWbWqDsAsfVfcA",(0x68))),(WOio("fARfGtfctGeRtVzYqYYsbebeqb",(0x43))),(zoY("WAeceXtVtcesec",(0x41))),(zoY("fsRXRzRtDbfGGX",(0x28))),(mw2zn("XqYbezAtzGDDtV",(0xf2))),(WOio("GbRVGWfststWtR",(0x41))),(awi("DeDfDRDW",(0x77)) .. awi("DsRGDAfs",(0x77)) .. awi("DsReDcfX",(0x77)) .. awi("RRRGfsfG",(0x77)) .. awi("fX",(0x77))),(WOio("AtAtceGfRWRbGYGztVtbtzetWAXVXc",(0x10))),(V8f("ffGbGAetezWVqqWsWGWYzGbbbbXWqc",(0x3a))),(V8f("cRDsDXtXWGGzGbGWGYtGebebbW",(0x71))),(awi("XAqWXfYcqRVtqD",(0xda))),(zoY("tcWYWDWqzqbDXz",(0xd7))),(mw2zn("sGGfXRARYAXcRc",(0x31))),(V8f("tetXtAWWWYWYXX",(0x5e))),(V8f("VYVDszAsARReGGRWRVRtDVDDDDfctb",(0xa1))),(br0fq("sfYRVVVGVzVAsW",(0xdf))),(V8f("GWGqGstcWX",(0x81)) .. V8f("GYGDGXtGeb",(0x81)) .. V8f("GAGtGAGRWb",(0x81)) .. V8f("tcet",(0x81))),(V8f("AYAcctRVRDRDGcRfDsez",(0xa3))),(br0fq("cRVDszsD",(0xf9)) .. br0fq("DDcDscAY",(0xf9)) .. br0fq("sAVfsXAz",(0xf9)) .. br0fq("sAfWRbAt",(0xf9)) .. br0fq("sRVc",(0xf9))),(V8f("tAeWWqeszVzbXY",(0x51))),(br0fq("sGYDVsstVbVcsz",(0xe0))),(V8f("DVftGbfYtqtWWX",(0x83))),(WOio("YXbGYzqAVVsDVD",(0xc2))),(V8f("GqGfeWtXWbWtbz",(0x65))),(br0fq("VqqbYtYYqcYWYA",(0xc7))),(awi("XqXfXAYYqVYRqs",(0xde))),(V8f("zqzAzGXYXRXRVA",(0x29))),(V8f("WYWGbzzqXXXeYb",(0x34))),(mw2zn("RGfbtAfezYWDWe",(0x8a))),(awi("VDsXseAfsGczAt",(0xa7))),(V8f("bcbGXbqRYeYesG",(0x14))),(WOio("YGbbXtYVWAccsesecc",(0xb4))),(br0fq("GDDGfctcGfGqGYtsebeY",(0x4b))),(zoY("fzfAfVGqcqDqGRfVfs",(0x2d)) .. zoY("DqfDGXGAcqDtGRfRGD",(0x2d))),(mw2zn("btVVceVVbebsRW",(0x38))),(awi("RXDbftfDfcfe",(0x68)) .. awi("DqcfDVfWGAGt",(0x68)) .. awi("DtDcDfGVGf",(0x68))),(WOio("qDXYqRbDsYVcVWAtcXDzRffzGGfYtf",(0xc3))),(WOio("WDtXtXWXzf",(0x74))),(V8f("XYXsXGsA",(0x1d)) .. V8f("qeqeVGcc",(0x1d)) .. V8f("XDXcqtYV",(0x1d)) .. V8f("XAVAcbYV",(0x1d)) .. V8f("XDYA",(0x1d))),(WOio("YzYAqVVXVAstAq",(0xcf))),(zoY("eDWRWWzRYttV",(0xd0)) .. zoY("ztzRzXWYWWWb",(0xd0)) .. zoY("zGYseXzGzezA",(0xd0))),(mw2zn("bAbRtGDtWzfXeb",(0xee))),(zoY("ARsfVVss",(0x7f)) .. zoY("sYsVssVe",(0x7f)) .. zoY("scsGAcVe",(0x7f)) .. zoY("seVssssW",(0x7f)) .. zoY("sc",(0x7f))),(awi("zfzebXWXbfXDqGYAYWYDVDqGARceVY",(0xb2))),(mw2zn("WztVYGRYDGfeeqDRDe",(0x3a))),(awi("fzGefsDYcAeWWtWAGG",(0x39))),(V8f("sbRtYVYAVtcc",(0xfc)) .. V8f("YtqfYzVcstst",(0xfc)) .. V8f("qWYGYcAcDXss",(0xfc))),(zoY("DqfGfetbeGtXtY",(0x3b))),(V8f("VqVssccX",(0xf1)) .. V8f("YfsVsDsf",(0xf1)) .. V8f("YfAqsRAW",(0xf1)) .. V8f("VcsVVfsV",(0xf1)) .. V8f("AW",(0xf1))),(br0fq("tXDYDVeefGGctWGqGDtceqzceYWYeq",(0x43))),(WOio("bDqXqXVXsf",(0xd4))),(br0fq("DbAXAccXts",(0x11)) .. br0fq("DtAfcARecX",(0x11)) .. br0fq("AzcecRtbfq",(0x11)) .. br0fq("AscsAV",(0x11))),(zoY("ftReRcDfReDzfD",(0x26))),(zoY("cGVfVRsADWAA",(0x7f)) .. zoY("sWsfscVeVtVq",(0x7f)) .. zoY("sDDcccssszsV",(0x7f))),(br0fq("bAzzbzztbsbebX",(0x96))),(awi("qAYsVXsWstVq",(0xc3)) .. awi("YcqzYDVYsGsX",(0xc3)) .. awi("YXVtVzsDAz",(0xc3))),(br0fq("DVAAAcfbRWRfDXRsDtDffstffAGAfs",(0x16))),(V8f("fXfcGetYtAeGXDWtWqefzqzczcbsqW",(0x43))),(WOio("cRVtcAceceRARWGDceRYectcWA",(0xf9))),(V8f("AVAARWfbeeRsRcDetR",(0xab))),(mw2zn("RsDctczfRVtGtGeestRebqGXVXDqXb",(0xbf))),(zoY("WWtztDettzeeez",(0xc5))),(V8f("btbsqssRXVqYYtqRsD",(0x19))),(br0fq("bVzebeWfbYzGbz",(0x94))),(mw2zn("DfXeAWRYsWcXGbVYVb",(0x5f))),(mw2zn("AzzqDVsRsfRzVY",(0x7d))),(awi("zXzzbczztsXAqGqXYWXA",(0xe1))),(V8f("VzVcsGsWceADDt",(0xd8))),(WOio("cssXVWAWAesRGRDqGtGV",(0xf5))),(mw2zn("AcbqYtYRAqczzG",(0xc5))),(WOio("tfXzXzbqYzWccWsbVz",(0xa6))),(WOio("RzfAeVeXzAWtzq",(0x5f))),(WOio("bVseseVtcDfsGtRARX",(0xe8))),(zoY("VtAAcRAXAGAtAeRsDG",(0x15)) .. zoY("cqsRcVAqcbAWAYDV",(0x15))),(V8f("fAGRGbeRtftsWzWqbfWtWcqX",(0x51))),(mw2zn("fXceVRDsbXWWssssYXWtsDcsGXWeVf",(0x44))),(WOio("WRzfWGzXXRtYbsYsqXVz",(0x8a))),(WOio("fbRcGcGbfXteeX",(0x3e))),(WOio("ReeAtVzGWbqWYsbDYR",(0x6f))),(mw2zn("bYVfcbVRbWbcRz",(0x39))),(br0fq("AqVesesbsefecAAqAs",(0xe4))),(mw2zn("GYWeqAAXXR",(0x86)) .. mw2zn("WYceWAfXbG",(0x86)) .. mw2zn("YYRtsccbbR",(0x86)) .. mw2zn("AXtG",(0x86))),(V8f("WVzAzWXAbRbYqeqbVRXfqsAz",(0x13))),(WOio("GXGRfteAeeeezDWGefqqbeYqYAsWsf",(0x4c))),(awi("GzGetsGeRYeVWDWzzteV",(0x23))),(awi("DGfYfzttGetXGW",(0x55))),(zoY("GtRzRDRARDVzfRGVGD",(0xa5))),(mw2zn("XszWfAGbeRYYXD",(0xa7))),(WOio("WcztWfWeXftVXYqcqq",(0x89))),(awi("ssAzADAYcbAGVeRfDVGtfVGztztXGR",(0x4e))),(V8f("VRsXcXfVAbczcRcVfs",(0xcd))),(zoY("sAAtcWDzDXDADYRYDX",(0x1a)) .. zoY("ARsqcqDtRfDVDeDq",(0x1a))),(awi("WtWYeYzGbtbYXczAYAYGXX",(0xe4))),(awi("AGcDRYsR",(0x9c)) .. awi("ctcfAXYc",(0x9c)) .. awi("VVqsRbRt",(0x9c)) .. awi("AfAAcGDt",(0x9c))),(V8f("GztDeztGebbY",(0x6e))),(awi("eqtReqWAzXeW",(0x28))),(V8f("ctcVRRcGDfDAGD",(0xab))),(br0fq("ecGbGctceetz",(0x5a))),(zoY("YAbtXWYzYXYA",(0x6a)) .. zoY("bsXebYYcbGqD",(0x6a)) .. zoY("bYXYbzYVYs",(0x6a))),(awi("fcGWfWtAtceWWqtXbXbAWt",(0x19))),(zoY("sGcRcqAqcWDXRGDADXDG",(0x18))),(awi("RRRVDDfffAGDGstDectW",(0x48))),(WOio("cectAbDfRDDXGefzXAzAtXzWzqXqbW",(0x10))),(zoY("AesAsRVRsbVcsXctcccs",(0x85))),(WOio("zztVzqWsXqetqGYzqf",(0x81))),(zoY("VVAcAXAWDXscGbDtDX",(0x19))),(br0fq("WztetDebtVtGeY",(0x64))),(WOio("bYssVDcVcAczDc",(0xf0))),(awi("efzqWRbqzfzetGqqqWYYYcVGVfYb",(0xc9))),(zoY("AAVtsXVcVDcRcbGYsGctcRAAcRAt",(0x88))),(zoY("fWDeReGAGXGscbDWfWfAGG",(0xab))),(br0fq("zceWWVWYWbWAYDXGzcbczA",(0x7b))),(V8f("sGAVRVGccYRqRGRcGR",(0xba))),(WOio("WqzcWcXfXctzXAqRsc",(0x8e))),(mw2zn("XVscecDDWRXRDAReqtAWAWeXzbGYqX",(0xaf))),(zoY("cAssszVRVYRsAAVqVY",(0x2))),(awi("bWbfXsXeXRqRbf",(0xee))),(mw2zn("czeRYqeebcDXXD",(0xf6))),(V8f("fDGzGstGeWWYqXWVWfWqzfbzbzXeqA",(0x3b))),(V8f("eXesefzqzczcqs",(0x4a))),(br0fq("sDYGYAVAVAscszfqRtAGAzcsAccG",(0xdf))),(awi("VWsAstAAAWsXYzRARqDcDGGzGWDV",(0x65))),(WOio("XRqYssVDcVcAAbDtVYRDfVfetztszY",(0xe3))),(V8f("AtsVcWAVRtDDtGRVDRDYfzDGGteA",(0x98))),(mw2zn("bWRXcYzcAGADeGGezzfbWX",(0x9e))),(mw2zn("YAzXGGYcqYsDqYDeAcGbAD",(0x16))),(mw2zn("WAsGtecXeqAVYVXefWeqDVDDffszXY",(0x9d))),(WOio("fWfcfDeVeDtcYVtVXWXtXz",(0x4c))),(zoY("qqbDYGYVYzzXXfqAqc",(0x6c))),(br0fq("tYfWGWGXGWbWectYtA",(0x45))),(awi("DRfbftGDfftWfG",(0x58))),(WOio("sfAzAzDqRzccRWfbez",(0x16))),(mw2zn("RDbGDzfY",(0x3d)) .. mw2zn("bRXfczXb",(0x3d)) .. mw2zn("bRYDRzsb",(0x3d)) .. mw2zn("YDXfAWzb",(0x3d)) .. mw2zn("sb",(0x3d))),(V8f("qsqDYWVAVGVGcDstscDX",(0xe1))),(br0fq("ecGqtqtstqXqWGecef",(0x59))),(zoY("sAcsczARAYfsVAAqAY",(0x92))),(br0fq("WbtDeDtAWzeceG",(0x70))),(WOio("fqGcfcefecbzeAWRXc",(0x4e))),(zoY("VActAWAz",(0x92)) .. zoY("cecqczcc",(0x92)) .. zoY("cDceVecc",(0x92)) .. zoY("cYAYczAV",(0x92)) .. zoY("cD",(0x92))),(br0fq("YGXeXWVcqsYXYRYtYYYG",(0xbd))),(WOio("tbXVbWYsYsYWsR",(0xb1))),(br0fq("ceVGscAWsqsDAX",(0xf2))),(br0fq("ARsXAXsWAcAzAY",(0xf8))),(br0fq("qRbAXqXDXeXVqt",(0xad))),(zoY("ftRADRRXRGRt",(0xa5)) .. zoY("DzDcRsRDGXDY",(0xa5)) .. zoY("DDDDRDRfRz",(0xa5))),(br0fq("AzYXYqAfstVc",(0xe1)) .. br0fq("YDYDVfVqAfsD",(0xe1)) .. br0fq("YzVsYcVG",(0xe1))),(mw2zn("cszVAVVsDsssYc",(0xd0))),(zoY("zseXezettbeGtX",(0xc0))),(zoY("YAbcbXXVYcqsqc",(0x69))),(zoY("WDtstYzRWVWczs",(0x4a))),(WOio("VbARRRRz",(0x1c)) .. WOio("cGAADDDc",(0x1c)) .. WOio("czADfGDc",(0x1c)) .. WOio("csccDDRV",(0x1c)) .. WOio("cz",(0x1c))),(zoY("GARtRcfsRXDARfRf",(0xa2)) .. zoY("DsDcGsRfDfRVDWRq",(0xa2))),(br0fq("ceszVfsfsfAGAYGADbRzcYRDcGDz",(0xf3))),(WOio("qeYzYfqVsfVYcYfRGbDzDYGsGGec",(0xcb))),(WOio("VqAXDDDqRYfYGc",(0x1c))),(br0fq("ebGqGeteteeWtAXDzYWqeAztWWzq",(0x56))),(mw2zn("tXDXcYDX",(0xf)) .. mw2zn("VbRbDYqq",(0xf)) .. mw2zn("VbfYAYAq",(0xf)) .. mw2zn("cXRbRqtq",(0xf)) .. mw2zn("Aq",(0xf))),(V8f("YWYcYYAV",(0xe)) .. V8f("YbYYVeYG",(0xe)) .. V8f("YtVAYGYV",(0xe)) .. V8f("YeqAVWYz",(0xe))),(V8f("fzttGRWRtVtfeDWAWtXX",(0x5f))),(WOio("tf",(0xb3))),(br0fq("GfGtfAGzGc",(0x4c)) .. br0fq("fDGbfqGAtt",(0x4c)) .. br0fq("GDfefcfDtz",(0x4c)) .. br0fq("fsGt",(0x4c))),(br0fq("zbtGeGWWeGWD",(0x72)) .. br0fq("eeeAtfWezVWA",(0x72)) .. br0fq("GGeAtfWe",(0x72))),(mw2zn("cfGfReeWAzsWGXcbfqAb",(0x1f))),(zoY("bA",(0xc2))),(br0fq("YtXWbDXDXDqfqqcsszVWYqVRYfsW",(0xb2))),(mw2zn("bebbGsGRDetYsDqDqecXRstRceYY",(0xec))),(mw2zn("VYtfGbVRVWRcVz",(0x79))),(br0fq("XtzWWDzDzDbfbqssYzqWXqqRXfYW",(0x92))),(zoY("VWAVcAAcADAW",(0x96)) .. zoY("cecsAGAzsYcX",(0x96)) .. zoY("cGcGAcAtAe",(0x96))),(WOio("szAVDqRsGqGWfqeY",(0x21)) .. WOio("AzAtfXRGfAGeGeeW",(0x21))),(V8f("bsqqqWsWqfYbVzstVqcc",(0xf9))),(zoY("ss",(0x2a))),(br0fq("GAfRfqfGGYtW",(0x48)) .. br0fq("fcDDGeGYtDGe",(0x48)) .. br0fq("DDDGGXGbGc",(0x48))),(mw2zn("DeGVczRAXXXRGYzR",(0xe7)) .. mw2zn("VeVsVztczXqGYYzG",(0xe7))),(mw2zn("zAtbeeAVVYDtsDAqXWYf",(0xc5))),(mw2zn("fX",(0x39))),(V8f("DYGbGtWtbAtztseVWXecXt",(0x64))),(br0fq("zXtRWWWeefWbYYXszXbXzb",(0x75))),(V8f("GAtWeqtsWVWbbY",(0x61))),(WOio("fXfqfqeDtWtfYztXXXbDqV",(0x51))),(awi("WqzXbebfbRbW",(0x7)) .. awi("zYeGzsbzXcXe",(0x7)) .. awi("zezRzGXsXG",(0x7))),(awi("ebetWXzqzWbXbeXXqzbAYsYfXb",(0xe5))),(awi("WYeAWftfGbbcXXXqXsYzbf",(0xed))),(zoY("GRRYDzRVRzRYVqftRRGRfD",(0x22))),(awi("btbVbbqeXWqqXz",(0xf4))),(WOio("sRcsDGDqRcGsAAzfeRtWWe",(0x1a))),(V8f("WcWRztzzbXXG",(0x47)) .. V8f("eAbWzVzfzqXt",(0x47)) .. V8f("ztzXbWzVbW",(0x47))),(awi("qsqXYAVcVYsAsqAAcVsGRfDzAs",(0x90))),(zoY("qfecWVsAffGXszGAfe",(0xba))),(br0fq("RscXcsct",(0x11))),(mw2zn("XDscDebezGWD",(0x5c)) .. mw2zn("AfDVDestAGWD",(0x5c)) .. mw2zn("ebDsRDXesq",(0x5c))),(mw2zn("WAsVXcAGsWRXYYAqcGVVGDcstzfzDz",(0x72))),(V8f("szAYcecsRftVRtRWRVtz",(0xb4))),(br0fq("RtsesYAeGXRYcfRWRbcR",(0xfd))),(mw2zn("AfsfWeXtctRqGXtXDqDb",(0x3f))),(mw2zn("GfRqqefVVtqfDXsDRqXR",(0xb7))),(V8f("zXzfbYzGbzXWXWXRYc",(0x26))),(zoY("scAqcbAVczRDDcDbDe",(0x98))),(V8f("zcbzXYbAqsqXVV",(0x20))),(zoY("zGtAetzbWGWszYztzX",(0xca))),(WOio("sXDADAGtGDGeeXtbzG",(0x30))),(WOio("WXtAWAWtbDbebXYbqG",(0x80))),(zoY("VccqAbcVAzcDAcAbAe",(0x90))),(zoY("fcDqRbDVRzDDRcRbRe",(0x20))),(br0fq("ttfDfGGcGVttebeYeA",(0x53))),(WOio("zYzqWRzsXqXbqA",(0x8b))),(br0fq("eeGcGDeeee",(0x61))),(awi("AfcWRADtcf",(0x8d))),(WOio("sGDeRzRYGG",(0x27))),(awi("YsVXsWstVq",(0xc3)) .. awi("YbYfsqVRsY",(0xc3)) .. awi("YeVcsesGVY",(0xc3)) .. awi("stsc",(0xc3))),(mw2zn("DqqbbqzX",(0xcf)) .. mw2zn("VbAXzYqY",(0xcf)) .. mw2zn("cXqbbqzX",(0xcf)) .. mw2zn("GbAXzYeY",(0xcf))),(V8f("XtqbYGqVYYYVsX",(0x10))),(awi("tWeeeDWAWVef",(0x2b)) .. awi("ezGceXeGzYWD",(0x2b)) .. awi("tDeVeczXzc",(0x2b))),(br0fq("zGWWWAbD",(0x8b)) .. br0fq("eAWGWqWA",(0x8b)) .. br0fq("zGWWWAzY",(0x8b)) .. br0fq("eDWGWqWc",(0x8b))),(V8f("stsWRcAecYDR",(0xd5))),(zoY("tYzbbf",(0x5c))),(awi("RYDGDXftfGGctVtqGR",(0x4d)) .. awi("DtDcDfGVGftRGbtf",(0x4d))),(WOio("XWVYVYVAccAb",(0xf0)) .. WOio("YeVecVAsAeAq",(0xf0)) .. WOio("YtstscAV",(0xf0))),(br0fq("YDXGqeqqsbqYYe",(0xbf))),(WOio("XsstVfscctcARV",(0xe9))),(mw2zn("XXtsDRceDq",(0xc)) .. mw2zn("VXsssRGeRX",(0xc)) .. mw2zn("DXfVWDAtRq",(0xc)) .. mw2zn("ceVX",(0xc))),(zoY("fVRYDDGfDsRR",(0xa2)) .. zoY("RcRefWDDRzRf",(0xa2)) .. zoY("RADtReDR",(0xa2))),(V8f("qRVtscVbszsbce",(0xf4))),(V8f("YqYYYcYfstAA",(0xfc)) .. V8f("qXVDVzVsVesc",(0xfc)) .. V8f("YcVtVDVzVD",(0xfc))),(awi("bzqAYqXD",(0xea)) .. awi("qqqfqsVW",(0xea)) .. awi("XsqAYqXD",(0xea)) .. awi("qXqfqsYG",(0xea))),(WOio("RWfAeXtetGWtWR",(0x62))),(awi("GWGftctsGG",(0x4a)) .. awi("fDGYtGtXet",(0x4a)) .. awi("fAtbtAeVtt",(0x4a)) .. awi("tseb",(0x4a))),(br0fq("GADDfXtVfsGf",(0x46)) .. br0fq("DYDctbfYfGGR",(0x46)) .. br0fq("DVfAfefq",(0x46))),(V8f("YtYqssVcsYsVcq",(0xf0))),(br0fq("XYbsbzbRXbXG",(0xa5)) .. br0fq("bVzAbfXbqAbf",(0xa5)) .. br0fq("zAzRXWXeXV",(0xa5))),(WOio("AcsRVfVXcWDG",(0xf7)) .. WOio("VVsAceAqAVDD",(0xf7)) .. WOio("VsVcsWAY",(0xf7))),(mw2zn("zXceVfAssXVeAf",(0x74))),(br0fq("DVRXRYDzDtDVfRfGGW",(0x2b))),(awi("tYtztceeeftffczqbRzz",(0x11))),(WOio("GVGVftfG",(0x48)) .. WOio("RzGfGeGY",(0x48)) .. WOio("RGGsRzGY",(0x48)) .. WOio("RXfGGefb",(0x48)) .. WOio("RG",(0x48))),(mw2zn("GqfAfeVbWcARXeeVDGRt",(0xeb))),(mw2zn("DAeeDbXARGWXtszGee",(0x9b))),(awi("zqzWzAbtbDzDeAqXYcqW",(0xe2))),(zoY("eXXtbfXWbXbzXebfbG",(0xdd))),(mw2zn("AGzfGsDAtcWA",(0x1)) .. mw2zn("bRGVDRAAccfV",(0x1)) .. mw2zn("DAfsGsefsAzA",(0x1)) .. mw2zn("tGDfbfGfWVGD",(0x1)) .. mw2zn("WsRARs",(0x1))),(V8f("XzXXXqXfYWqDqRAt",(0x10))),(WOio("XXqXqfsYVYczAqAq",(0xd5)) .. WOio("bGYGqRVWcscDcDcq",(0xd5))),(awi("zVzGbfqbqsqXXRVtstYq",(0xd3))),(br0fq("ADAtsfAAceAXcscGtVDqRDDqRRDWDV",(0xfc))),(WOio("XDYAYqsARVVVAGAzDeDX",(0xd6))),(br0fq("qsXcXXXfqq",(0xb7)) .. br0fq("XVXGXeqXqc",(0xb7)) .. br0fq("qVbRXqXVqf",(0xb7)) .. br0fq("XbXc",(0xb7))),(mw2zn("zRzzfsfGeXbsDXtYsDqe",(0x4a))),(br0fq("eVtAtbtDeXWt",(0x66)) .. br0fq("tsGctGeXWctG",(0x66)) .. br0fq("GcGDezeWes",(0x66))),(WOio("tAXXbGttXGqzsVVVcAAt",(0xab))),(br0fq("seVzYDVqVfss",(0xdf)) .. br0fq("VWYbVVVfAbVV",(0xdf)) .. br0fq("YbYqVRVcsW",(0xdf))),(awi("sRAbsGcVsDRbDtcY",(0x90)) .. awi("scAbsGcXczRbDtcY",(0x90))),(WOio("AGssVtcfsADzRe",(0xf5))),(zoY("qqXbXfbYbe",(0xe4)) .. zoY("XYXtXAbfbR",(0xe4)) .. zoY("qYbXbeXsbs",(0xe4)) .. zoY("XzXb",(0xe4))),(mw2zn("sWezqbAb",(0x5e)) .. mw2zn("RtDWeXGq",(0x5e)) .. mw2zn("GeezqbAb",(0x5e)) .. mw2zn("ctDWeXVq",(0x5e))),(br0fq("XsbYXWXWqRXXXc",(0xa7))),(V8f("YWYzYYVXsG",(0x7))),(awi("cYcfRXDDfsfAGAttGe",(0x5d))),(V8f("eXefzWWfWDqYszbVXRqqqfVz",(0x22))),(zoY("ttWAzRWXWGWtWebsXG",(0xd5)) .. zoY("zqeRzVWqzbWWWYXV",(0xd5))),(V8f("bzbRqtXRXcsXReYqVAsbsRce",(0xf4))),(awi("YeYVYGsYAzAbcbcAAc",(0xa3))),(awi("zbbWXeXsXXqAYcXY",(0xe8))),(awi("sRceRWsf",(0xa1)) .. awi("sGADcRRb",(0xa1)) .. awi("AGczcRAV",(0xa1)) .. awi("AGcqAfAq",(0xa1))),(br0fq("bezVzRzfzqVDqDzGbRXRXbXY",(0x90))),(mw2zn("sYAWGeXDWAcqVqqttfts",(0xd3))),(br0fq("VVYcYsVXVRVtsbsAfzceAVceAYADcz",(0xd7))),(zoY("cGVfVRsADWcRVDVcVzse",(0x7f))),(WOio("zbzRzRXzXc",(0x8c)) .. WOio("tXzVzVXAXq",(0x8c)) .. WOio("zXWDWzbDXz",(0x8c)) .. WOio("tezR",(0x8c))),(mw2zn("GXtAtWWYARbt",(0xba)) .. mw2zn("DXAcztDbRRYW",(0xba)) .. mw2zn("WtfqDDqW",(0xba))),(awi("VcsAAqAVsfcAReRVDRRs",(0x7e))),(WOio("RWsAcAfqYRbe",(0xc8)) .. WOio("RWszAYfqbVYf",(0xc8)) .. WOio("qVqVYbqYVGRs",(0xc8)) .. WOio("YsqAYGYesW",(0xc8))),(mw2zn("qtARcDzYttWsRsDqAXtRVcteRecGYD",(0xdc))),(mw2zn("ADtzYAtW",(0xe9)) .. mw2zn("eDeztseb",(0xe9)) .. mw2zn("qfbqcAXt",(0xe9)) .. mw2zn("eDqzDcqe",(0xe9))),(br0fq("WXGqGRtq",(0x62)) .. br0fq("bqWsGcee",(0x62)) .. br0fq("tWGWXtWW",(0x62)) .. br0fq("fGGRGfee",(0x62))),(mw2zn("escbAtfG",(0x4)) .. mw2zn("AsAbDzGs",(0x4)) .. mw2zn("DAGeqtcD",(0x4)) .. mw2zn("AsDbteVR",(0x4))),(br0fq("sDqfYbYfDWcX",(0xda)) .. br0fq("qsYGVbYbDWAb",(0xda)) .. br0fq("qYYbYqVs",(0xda))),(br0fq("tAGYGstXtWtAefWeWb",(0x5d))),(WOio("efzeWVXztsbDYAqYstVq",(0x95))),(zoY("fYRWDVRRDYDeGGGVGD",(0x26))),(WOio("eRzzWfXDtcbGqbqesWVb",(0x93))),(mw2zn("GssecsYeRsGezVzz",(0x48))),(zoY("AfsqVDcRcbcV",(0x8b)) .. zoY("VGVYcWcWcXAz",(0x8b)) .. zoY("cqVWsWAs",(0x8b))),(awi("GWGstVefWzeGeqzAbAzt",(0x19))),(V8f("fDGzGstGeWWYqXWVWfWqzfbzbzXeqA",(0x3b))),(mw2zn("fzGsDsWbRtDG",(0x34)) .. mw2zn("GWGscVWXDesR",(0x34)) .. mw2zn("qsbbqecR",(0x34))),(awi("eqWtWAWbzeWRGfbcXXqDqXYtVtVWYs",(0xd1))),(zoY("WXXAbVYtXVbXXXbzXfbVXqXV",(0xdd))),(mw2zn("WYVbXtDGsV",(0x53))),(br0fq("zWeGWeWDWAzWbqbsbR",(0x85))),(awi("AfcXADAX",(0xa2))),(br0fq("GtDtDVRGDz",(0x2f))),(zoY("qtXGtV",(0x68))),(mw2zn("DtXYVeWYDDcGtsYfVzYWGeDz",(0x2e))),(V8f("bfXYqtXVXRqcqcYXsb",(0xd))),(br0fq("zqeeXf",(0x7e))),(V8f("DGzezWttbqXWbctAzcefYtYR",(0x5c))),(br0fq("qDqeXXXV",(0xb9))),(WOio("qcqRWz",(0xcb))),(awi("GWctcGteRcRGfqzYeqbztetX",(0x12))),(zoY("bVYbqtYc",(0x72))),(zoY("cfAqAqADDc",(0x99))),(zoY("VWcAfRDXftcDctAVffARAeGe",(0xad))),(awi("XzqzqWqAVq",(0xe5))),(mw2zn("etGDRqAzGf",(0xd5))),(WOio("cfsRceAfARDAReGG",(0xfc))),(mw2zn("zXtRRqRR",(0xb7)) .. mw2zn("qXbRqYAf",(0xb7)) .. mw2zn("qbWRqYqD",(0xb7)) .. mw2zn("qbGDVYbD",(0xb7))),(WOio("qsbtYfqcqtVAsV",(0xb9))),(V8f("RbRXDfDADDfXfYGGWb",(0x8f))),(br0fq("ARsRAtsfGz",(0xfb)) .. br0fq("ccsGAqAzAc",(0xfb)) .. br0fq("sfsqAXffcV",(0xfb)) .. br0fq("czVfDcfffW",(0xfb)) .. br0fq("RDRGDsce",(0xfb))),(mw2zn("bsDRWWsetVeDVecq",(0x7c)) .. mw2zn("YVXGAWsebsAReeGb",(0x7c)) .. mw2zn("bfebstzRsVtXqe",(0x7c))),(br0fq("fRDRftDfzztsGYGR",(0x3b)) .. br0fq("DqfefbDRzzGDeefR",(0x3b)) .. br0fq("eeWbeVecWeWztt",(0x3b))),(br0fq("fXDXDsDYWRtRfVGbGYGYtXtA",(0x34)) .. br0fq("RqeDfYGcDqWzzqWAWfWfzXeW",(0x34))),(zoY("VRAYczcsAsAXVWceAXRfRsRXDcRWRG",(0x92))),(zoY("qVbVbAbbqD",(0x69))),(V8f("XGYfcVYeYbYfsWsqct",(0xf6)) .. V8f("YfYqcVYeYYYsVGVGsD",(0xf6)) .. V8f("YbAzAVADcRDbRDVR",(0xf6))),(br0fq("DRRtcDRtRq",(0x1c)) .. br0fq("cYRWtADRRX",(0x1c)) .. br0fq("AccstADbfV",(0x1c)) .. br0fq("AAGYtAGDtb",(0x1c)) .. br0fq("ffGtRD",(0x1c))),(awi("qGzfVfsfAWcVcbAt",(0xa3)) .. awi("qeYsbYsXAWAbcVRz",(0xa3)) .. awi("YWbfXYqtqcqWYsRA",(0xa3))),(zoY("XfqbYcqtYeVRsssDDqcfVXVtVY",(0x77)) .. zoY("YYWcXzbsYbDeDRRcRqRqRtct",(0x77))),(zoY("AVVcsYVXsXVectVVse",(0x80))),(WOio("RzfetYtqzb",(0x61)) .. WOio("GWfXtztGzs",(0x61)) .. WOio("RWGteVeVzR",(0x61)) .. WOio("Gqfe",(0x61))),(awi("bRbAXGzA",(0x4)) .. awi("bDzeXRXb",(0x4)) .. awi("zDbDqbqD",(0x4)) .. awi("zGXtXRbz",(0x4)) .. awi("bcXbbGqX",(0x4))),(mw2zn("eWcXzbRYeb",(0xdf))),(V8f("XWeteYefqDYbYtbebbbcXf",(0x32)) .. V8f("XeeAeGzWqfWczcbXXqXtXb",(0x32)) .. V8f("bYbAWAWRXDYbzqbRbXbRqX",(0x32)) .. V8f("XDqWqVqAYqVtYGVGVG",(0x32))),(WOio("RVfYeGtVteWXzs",(0x5a))),(zoY("VXADcDAGczAtAbAWAbAWVecYDcDXRR",(0x8d))),(br0fq("GXfGtXGXtctWtqeteqWbbseDzzWGWf",(0x58))),(awi("XVqWqXYsqGYAVsVGscAGczsc",(0xaa))),(mw2zn("GtsXbqWsbVXeWWqqeARseGszzq",(0x4d))),(awi("eAWzWXWc",(0x2e))),(WOio("XYsqVRsscqcbRA",(0xeb))),(zoY("qsXfbeXebz",(0x67)) .. zoY("XRYcXDXGXV",(0x67)) .. zoY("bWbfYVXYbD",(0x67)) .. zoY("bsXsbDXqXe",(0x67))),(awi("ebeXWtWRet",(0x2a))),(awi("fAGWfftcGRetGD",(0x4a))),(WOio("AYVqcRAsAqRbDA",(0xfb))),(zoY("AVVVAVcWcq",(0x8c)) .. zoY("VzReVbcbcX",(0x8c)) .. zoY("VqVVccGcVz",(0x8c)) .. zoY("AVsYGtGcfA",(0x8c)) .. zoY("DbDeffVq",(0x8c))),(V8f("ebtGtfbW",(0x6e)) .. V8f("eeezebeR",(0x6e)) .. V8f("tetDebzV",(0x6e)) .. V8f("tetAWWzA",(0x6e))),(V8f("zRzfzGbYXcXqXXVs",(0x27))),(awi("XYqeqcqXYWqDzGVRsqAfAqceReRzcA",(0x90))),(awi("RXRzDVcz",(0x8b)) .. awi("RqAADXRD",(0x8b)) .. awi("cqRqDDfq",(0x8b)) .. awi("cVRsDXcR",(0x8b)) .. awi("RbRDRVDf",(0x8b))),(awi("XcXRqYYzXY",(0xe3))),(awi("XRqbqtYDqfVWqG",(0xd8))),(WOio("VWDRRXRDfWfReVbGWezbzcbGbWbb",(0x28))),(WOio("fYRzftfqtGtctXYbtbXcXfXbYGqz",(0x43))),(zoY("qWbqXebGqAYfYRzXXeqfYGYDqAqq",(0x69))),(V8f("tWtWtetsWWbYYezbzAzWzGzGXAYA",(0x36))),(V8f("AtAtsGAYRtfXtGDWDVDtDDDDGVeV",(0x98))),(mw2zn("WDfGstcWWXDXVDYccDDfAeAWcXDX",(0xae))),(zoY("VADfRsDYRWDqDbVDfsRqDYDXGWGf",(0x1d))),(mw2zn("bszVtsfVAc",(0x20)) .. mw2zn("GVDVRVcAGV",(0x20)) .. mw2zn("AsXVsAfses",(0x20)) .. mw2zn("qVbVRssVAs",(0x20))),(br0fq("tGfGGYGfGc",(0x4e))),(WOio("GXGbfAtYebeqWb",(0x4d))),(mw2zn("tfXbsVXfYt",(0xfb)) .. mw2zn("cGcbXstRWz",(0xfb)) .. mw2zn("ffzbtcXGRW",(0xfb)) .. mw2zn("WGWbXVWfYW",(0xfb))),(awi("GeGsGfttfV",(0x56))),(zoY("fcDRRGDY",(0x28)) .. zoY("RDDcGqDq",(0x28)) .. zoY("DqDzRARq",(0x28)) .. zoY("GRDcRsRb",(0x28)) .. zoY("DfRRDXDt",(0x28))),(awi("fsfAGXtefX",(0x55))),(V8f("tfeqWAeDzRzVXc",(0x4d))),(mw2zn("YsResVVtssXzzDXecsVtYsWtXsAz",(0xd8))),(br0fq("GAfqDYfzfWGqGRbXWYtftetXeWef",(0x3e))),(mw2zn("ssVG",(0xb2))),(br0fq("qtXfqc",(0x8d))),(br0fq("GG",(0x2c))),(mw2zn("Ytqz",(0x4e))),(zoY("cGcz",(0x3b))),(zoY("bYVVszVzsXVzcfsfsWsG",(0xfe)) .. zoY("qRsVAAVXscsqsRVfscsq",(0xfe))),(awi("YAYcVqsWYq",(0xc4))),(awi("YRVRsDAXsRVYqDcARbDRDGfGfbDb",(0x6b))),(zoY("qAbWbWzDbAqWqfqcqWqf",(0xeb))),(V8f("eqeYecefztbA",(0x5c)) .. V8f("tXWDWzWsWezc",(0x5c)) .. V8f("ecWtWDWzWD",(0x5c))),(mw2zn("VsebbRAAAbstqAYqzWADRYbzfD",(0x25))),(WOio("GfRefbtcXetXzc",(0x4d)) .. WOio("DYGDfAeAtVbbzV",(0x4d)) .. WOio("DWGqActAestDWb",(0x4d)) .. WOio("VXGeGGeceRbAtA",(0x4d))),(br0fq("VAGVfzscfVfY",(0x6f))),(awi("WzXVWRzAYezXXcVc",(0x50)) .. awi("bfGAeqqszeWtVbzq",(0x50)) .. awi("fstbXGWReXYRbWXb",(0x50))),(WOio("YAqfsWsD",(0xda))),(V8f("sVAXqbcVDsYY",(0x98))),(V8f("AGeftsRz",(0x4c)) .. V8f("qYqsWbtq",(0x4c)) .. V8f("DGcAYXYR",(0x4c)) .. V8f("tsGRcftW",(0x4c)) .. V8f("eYeRRX",(0x4c))),(zoY("cRcfcbcs",(0x8f))),(br0fq("DzcAAfcVcRRXDXRVDz",(0x14))),(br0fq("bAcVAzXcAVAY",(0x2f))),(WOio("sXGzfWcDff",(0x76)) .. WOio("GDXDXYqXAR",(0x76)) .. WOio("RbRXWYzqzR",(0x76)) .. WOio("ezeGtfzbzc",(0x76)) .. WOio("ee",(0x76))),(br0fq("cbcqcbcs",(0x12))),(zoY("eVzVWbzVYttczVWqWzWRXcXXbR",(0x50))),(WOio("VYDqDRGbGffDeXebzY",(0x30))),(mw2zn("GXRDsWcctW",(0xd9))),(awi("YDVssqsbVA",(0xbf)) .. awi("YVVWsAstsc",(0xbf)) .. awi("YXVGsXAzVc",(0xbf)) .. awi("sbsG",(0xbf))),(br0fq("GeGAGstYzetVesezWceGXbWqWY",(0x60))),(awi("qDYsVqVbYA",(0xcf)) .. awi("qVYWVAVtVc",(0xcf)) .. awi("qXYGVXszYc",(0xcf)) .. awi("VbVG",(0xcf))),(br0fq("VRsXsbAWRRAzcbAfRqcAfGReRW",(0xfb))),(zoY("qbXqbtbe",(0x63)) .. zoY("XGXtXeXs",(0x63)) .. zoY("XzXYqzXs",(0x63)) .. zoY("XsbeXebA",(0x63)) .. zoY("Xz",(0x63))),(V8f("zWzGXcXtXfXbYtqqVc",(0x19))),(mw2zn("WzbDAbfGGqDeWszesfXXtDqYGR",(0x47))),(V8f("VXsDAtAAAVAVRtfb",(0xd0)) .. V8f("RqDfDYsqRYcGteRb",(0xd0)) .. V8f("sqARAAfRcqfAGeGV",(0xd0)) .. V8f("sAVcsWsDDeGAcDcG",(0xd0))),(br0fq("VYqGqzqGYDYGVVYRVGDVAW",(0xc7)) .. br0fq("YGXAAYcAAfcbcscfsqDVAW",(0xc7)) .. br0fq("YsqGqRYqcGAWYAYcVtsc",(0xc7))),(awi("ReRcDXRGDRDYAsGqtteVetecWcWDWb",(0x26))),(zoY("cbVqsGsD",(0x5)) .. zoY("DWVtVARs",(0x5)) .. zoY("cqVfsfVW",(0x5)) .. zoY("sRVAsGsA",(0x5))),(mw2zn("AXGbVcqAebtscGYt",(0xeb)) .. mw2zn("stAXWcVffXeszGXt",(0xeb))),(V8f("YRVXVfVqVAssssAzRW",(0xdf))),(WOio("bfsWsDsXGbAVDRVD",(0xea)) .. WOio("bRsAsRVAcAAWRsDf",(0xea))),(br0fq("RtAWsDAe",(0x2)) .. br0fq("fqsRAAGX",(0x2)) .. br0fq("RWAAsfAA",(0x2)) .. br0fq("sVAqsDAW",(0x2))),(V8f("fefAGzfcfGGfGftVWY",(0x7a))),(zoY("RWfVtDtGXVeA",(0x3c)) .. zoY("fWAezAeAtAef",(0x3c)) .. zoY("fAfbtDtV",(0x3c))),(mw2zn("qGYsYzYRAqeesAWXsR",(0x16))),(WOio("bqqcVXVeAfAtAWDXRR",(0xe1))),(V8f("eeeAWzeceGWfWfzVXY",(0x4a))),(br0fq("bXzWzbbtzDbXXsXRXG",(0x98))),(awi("RqRfDXDXRc",(0x82)) .. awi("ReRVARDVDq",(0x82)) .. awi("cGccctftfA",(0x82)) .. awi("RRRVDzDq",(0x82))),(WOio("AW",(0xfd))),(mw2zn("RAzbbzeAGYceARDYqzsG",(0x5)) .. mw2zn("GXVeAAGYttGDWbcWAD",(0x5))),(mw2zn("XG",(0xd5))),(mw2zn("AftzseVAqbVD",(0x66)) .. mw2zn("RRYXqXtcqbqG",(0x66)) .. mw2zn("btDcYbtG",(0x66))),(awi("RsDVfbGefGfX",(0x64)) .. awi("DARWDRfqGfGb",(0x64)) .. awi("DbDGfWGRtW",(0x64))),(zoY("YAXsbsXzbYYzXVqcYzqtqzYGqXYbqX",(0x67))),(WOio("qqqGYsqGDzcXcqcs",(0xcb)) .. WOio("bczAbAYXsAsWcVcf",(0xcb))),(awi("XtXAqbXfqcqqzVVXVGAYsGAAcAcRcz",(0x97))),(V8f("VWVbVARX",(0xf2)) .. V8f("YRVsARfq",(0xf2)) .. V8f("YRceDGsA",(0xf2)) .. V8f("YGsYVcsD",(0xf2))),(br0fq("WGWeecWbWRzY",(0x7d)) .. br0fq("WteWWqWRbWWq",(0x7d)) .. br0fq("eWebWAWszt",(0x7d))),(zoY("sVfARtVWffRscqDXfGctfRDV",(0x46)) .. zoY("WztWeGtcbbWqWczWWRzbWt",(0x46))),(awi("YbYccXqessRfscsVfARcsAtVDzReWt",(0xbc))),(WOio("eWzzbDbz",(0x9f)) .. WOio("YzeXXqXs",(0x9f)) .. WOio("zGqqYfXs",(0x9f)) .. WOio("zAzWXVXf",(0x9f))),(V8f("bcbDXzVf",(0x29)) .. V8f("bXXWYXAG",(0x29)) .. V8f("bXYAAVqz",(0x29)) .. V8f("bVqtXbqq",(0x29))),(WOio("eGWbztXVtAbf",(0x94)) .. WOio("zeWbWVeYqDqV",(0x94)) .. WOio("zYWXWXbX",(0x94))),(mw2zn("AbbRGDVGDWXq",(0xbd)) .. mw2zn("RqzAtstfDWcb",(0xbd)) .. mw2zn("WRDfRWDb",(0xbd))),(WOio("YVtbDRVRDq",(0x62)) .. WOio("zVqcGVDfcs",(0x62)) .. WOio("WfebWbtRzW",(0x62)) .. WOio("GYfReDeR",(0x62))),(V8f("fbfDRzWbGDDAeDztffeDXfttbXqYeV",(0xfb))),(V8f("ccRRRGDfDffftVbeGsGctezR",(0x7b))),(br0fq("GzRbRADbWVGcfDfsGXGWGcGq",(0x30))),(WOio("tXbWXfYWztXeszVYccAtAsRt",(0xae))),(zoY("cGVfVRsADWcDVsVYVeVRVcAV",(0xff))),(br0fq("VGYVVVYXVfVqVA",(0xdb))),(zoY("ebztzWzYzXWzqAtRWezV",(0x50))),(WOio("qAbebeqAqzVcsG",(0xb8))),(awi("teGqfXRzeAeAWWWczsWe",(0x1e))),(br0fq("DWcqRtRXRsRXeVGWDDRf",(0x16))),(awi("fXfRGztceYeVWVWfeG",(0x2f))),(V8f("XRYtYeYeYXAXDVVVsYsGRe",(0xe4))),(mw2zn("XGGsVzXReqXeVAVXbR",(0xc6))),(awi("XsXGqWYbYDYXYbbqsWAecXADRXsD",(0x9b))),(WOio("qWbYqsqXYWVbVqcsAV",(0xbd))),(zoY("tczczDzVqRtXzzzeWcXVbV",(0xd2))),(WOio("WYWcWGbcXcbqzVXRsGVzsqcfAXRG",(0x8c))),(mw2zn("AYzAceWXYAWfAqbVsfRe",(0x1b))),(awi("eeecWXeGWRWYGsbqXtqVqtqcYcYDYb",(0xd6))),(zoY("XfqYqsYRqYVDVG",(0xf7))),(br0fq("zVeRWqWcWGWcYfXVbzzb",(0x7c))),(V8f("DWfzfqGXGXtXeGXVeteWeVXz",(0x64))),(V8f("VXzDeDGDzWqWtGXqYcWYqsszzs",(0xd7)) .. V8f("qGYzqfYtVDAbDfVfsDAYAfRt",(0xd7))),(zoY("VsfqRRVcfzftcGRcGRcXGqRWAfGtGX",(0x48))),(br0fq("ADYfVbVffW",(0xea)) .. br0fq("AqsWVRsesz",(0xea)) .. br0fq("YYDzAXsAVs",(0xea)) .. br0fq("YAVcsz",(0xea))),(WOio("XVYsVcsDRXst",(0xd9)) .. WOio("YVqtszsDsWGV",(0xd9)) .. WOio("bAqGVqVqVDcD",(0xd9))),(V8f("GctWebzbqzeceDWzXf",(0x59)) .. V8f("tWtqtetzWtzYYeWezt",(0x59))),(mw2zn("eDYcXefeGGbD",(0x3c)) .. mw2zn("ffzVXeztqGbD",(0x3c)) .. mw2zn("YeVXbsqRsecq",(0x3c)) .. mw2zn("DeGbGszRcWRe",(0x3c))),(zoY("sGGVDfssfDDqVDGsRAccfbDsctfqfY",(0x41))),(br0fq("eYfVffGVbR",(0x54)) .. br0fq("teGRGttztY",(0x54)) .. br0fq("fAzDtGGtGD",(0x54)) .. br0fq("fqGs",(0x54))),(br0fq("ARYDVzVDfeAGAAsfce",(0xe9)) .. br0fq("VVVbDYAsVAsYssAR",(0xe9))),(zoY("VGcfcRAAfWfVDDRcDW",(0x17)) .. zoY("AcAXfVsqcXDtRfDD",(0x17))),(WOio("bRetWtsV",(0x4e)) .. WOio("WfzGqWGz",(0x4e)) .. WOio("ezYWzbfA",(0x4e)) .. WOio("GDGqfYeR",(0x4e))),(awi("qGsDfVVsAftb",(0xdc)) .. awi("qfsbfqRbsstt",(0xdc)) .. awi("DXAeVGffbWbf",(0xdc)) .. awi("DbAVVcGeDtRD",(0xdc)) .. awi("cRsc",(0xdc))),(V8f("esebWYzqYqWfztzqYe",(0x46))),(awi("tDWWeGWtGtbVXqqtzX",(0x3))),(awi("YtVXVWVzXzAccsRzsV",(0xa0))),(br0fq("fsbGzeGcXcbWtYzDbqeVqY",(0xcd)) .. br0fq("bbffbDWsttWRXVscsVseAW",(0xcd))),(zoY("ebXDbDtGYA",(0x5)) .. zoY("YctVXfXYtf",(0x5)) .. zoY("YsXftAqsbR",(0x5)) .. zoY("eYqYYXteXe",(0x5)) .. zoY("betsYtqb",(0x5))),(br0fq("GfRGDXDGzzGGGRGXtqbRWstYtc",(0x3b))),(V8f("fVGtefbDeztfWeztYtWVWAztqc",(0x4c))),(br0fq("beeWeVWWYqbWzGzVbsVGqRbAbf",(0x7e))),(WOio("DAAWcWffYbXstR",(0xc0)) .. WOio("cRsWGDcXqsAXse",(0xc0)) .. WOio("bebDYeYGsG",(0xc0))),(zoY("GDRRRWDRstGsDGDbRRRVfAGA",(0xa0))),(WOio("XbYDVGVeReVtcWRsRXRsfYfY",(0xdd))),(mw2zn("WXtzRzftbtDGDRAVbDVcVAGA",(0x11))),(V8f("AtRXYeczDDVz",(0x8d)) .. V8f("ceseYeAqDqVz",(0x8d)) .. V8f("DAftfGGRGWWY",(0x8d)) .. V8f("fzfcfDfcetbc",(0x8d)) .. V8f("GtGD",(0x8d))),(WOio("tWXXqYWVztecYRetDYsqDGDbADVcVq",(0xb))),(V8f("DAtGzAGWGbGAzX",(0x82)) .. V8f("DAGGzAGzGstVeX",(0x82)) .. V8f("fqGztztctD",(0x82))),(V8f("zVbYXbbAYGAAqWqbqAAX",(0x12)) .. V8f("zAbYXYXGqeXGVbcGYV",(0x12))),(WOio("VbRDDGGece",(0x2d)) .. WOio("VeRARAGsGf",(0x2d)) .. WOio("AcsVGGfRGV",(0x2d)) .. WOio("AeDDRXfA",(0x2d))),(mw2zn("cYWeYXbYee",(0x60)) .. mw2zn("betbzYceeX",(0x60)) .. mw2zn("bsXVAcbqYb",(0x60)) .. mw2zn("zVqsVsestV",(0x60)) .. mw2zn("Ds",(0x60))),(br0fq("VGfADbsctXDtADGcGbcDffWcRAtttz",(0x70))),(mw2zn("bGDeGXVqsczDReAztXXRcDYGYWtq",(0xed))),(WOio("qsqfYAqfDbAtAVAVcsDeRzGVGfec",(0xca))),(WOio("WtWezzXXtDqYqeqzVtVfcAczcYDR",(0x91))),(mw2zn("WstXDGtefDXYss",(0xe8)) .. mw2zn("WecAtfcbesXbGG",(0xe8)) .. mw2zn("DtssbWXDGetVte",(0xe8))),(br0fq("eWqDXYefVVXzztYfYYbtYeAfbDVzVq",(0xf3))),(WOio("zqeGWszGqzqXbeYDYDqsDXcccAcs",(0x7b))),(WOio("cDsAsqcAfVfVRqRtfqfRXAzfteWb",(0xf6))),(br0fq("AXYqYRVqDAARsRAVsRAVGVRARect",(0xe2))),(zoY("DVAAVtRWAfVsGVVqsfGtcGsG",(0xe6))),(awi("zXzRYqesXAVGXRXsAcVRXcRssbVWfe",(0xfb))),(V8f("WXWXWsbGVqzfbtbqVe",(0x36))),(WOio("VcRVRbRRcqDseztztY",(0x28))),(zoY("qcXWXtbfzfbcYYYsYY",(0xe9))),(awi("WVGqDRbq",(0x99)) .. awi("GfzXGDfV",(0x99)) .. awi("DAfqzcfG",(0x99)) .. awi("WRfefebz",(0x99)) .. awi("fctb",(0x99))),(awi("XftzzeYReDbWsV",(0x48)) .. awi("fWDbWGWVVWXWzf",(0x48)) .. awi("DAGbfGtWfqRqeG",(0x48))),(V8f("qzVfbqbVbfVs",(0x2e)) .. V8f("bqqAsXXeXeqs",(0x2e)) .. V8f("bzXYXRqz",(0x2e))),(WOio("bAVcVXVc",(0xe7)) .. WOio("WccAstsq",(0xe7)) .. WOio("qtDfcXVX",(0xe7)) .. WOio("qRsssbsq",(0xe7))),(mw2zn("btbRtsbWRXqebfeV",(0xf3)) .. mw2zn("bttRzczqWXqWeccA",(0xf3))),(V8f("DDGXesbbGRGftbzG",(0x78)) .. V8f("DDGeGqGDtAWfXseX",(0x78))),(V8f("zbzDbqzfbWXeXeXcYA",(0x27))),(zoY("cRAWcVsA",(0x97)) .. zoY("AYAXARcY",(0x97)) .. zoY("AGfcsRcY",(0x97)) .. zoY("ccAffVVz",(0x97)) .. zoY("AecsAX",(0x97))),(mw2zn("GtbeXfefDDtDAcAcXc",(0xd1))),(awi("AARbcGDWDqDXfGGetz",(0x66))),(br0fq("stYDYGVcVVstAbAYAA",(0xe3))),(WOio("RsRYDeRcffebts",(0x37)) .. WOio("RsRGVeRtGXtGtV",(0x37)) .. WOio("scfVRffqfA",(0x37))),(zoY("RVDfRbffRYRXRRDYRz",(0xa1))),(WOio("XRqcszVGce",(0xe1))),(V8f("WbWqWYWGbzzfzDYe",(0x3f))),(awi("XcqzXGYbVXqe",(0xde)) .. awi("qtqbqDXsYbVW",(0xde)) .. awi("YWYsYeqs",(0xde))),(mw2zn("RXfYssWAARsGzWAzDbfb",(0x3e))),(mw2zn("XtWctzzDtbtRAWVecVXWtAzXbRfYfD",(0x27))),(WOio("GVDsfcGD",(0x39)) .. WOio("ssfVGfft",(0x39)) .. WOio("DWVRDcGz",(0x39)) .. WOio("DfRcGAft",(0x39))),(awi("ecWXWGWszqzetzXtXAYWqAYXVXVYYf",(0xcc))),(zoY("eXWbzAWbqVeXWDXzXs",(0x54))),(awi("fRGzGAeWefeGWGzXWq",(0x28))),(mw2zn("sDzeRYsDARWeWXAsqRAeXq",(0xec))),(WOio("eDXWbWbVqXYssDVRVY",(0xa8))),(mw2zn("tcXXVDbDVWADeYbeAADXfR",(0x56))),(WOio("AVAqAcDVRWGtGcfe",(0x12))),(WOio("DRGWeYtR",(0x5e)) .. WOio("GAfVezts",(0x5e)) .. WOio("RqfVeXes",(0x5e)) .. WOio("RbfqtVes",(0x5e))),(zoY("DAGtfRWRestctteAeztV",(0x3a))),(mw2zn("YVDcccXDVReRGARebtfWtWsXsbcYbX",(0x8f))),(zoY("YGbfbRXAeWYGbzbXbz",(0xdf))),(WOio("RDGbfVeWtsWszXWYeqYfYsqfYWsAVq",(0x54))),(WOio("tRzXbYbszsXGsYszsYczfcfDDtDz",(0xa5))),(mw2zn("ttReVfzffDRDzcbcWc",(0xa1))),(V8f("zcXVqDAYqsqDVV",(0x1c))),(WOio("XesqsfcbAecXDsRVGc",(0xec))),(WOio("fqRDGDAcWDetez",(0x40))),(zoY("fVfVGYGqGAGffYfG",(0xae))),(V8f("GWGAtftstVzR",(0x74)) .. V8f("fDGsttWbesec",(0x74)) .. V8f("GctbeRzb",(0x74))),(mw2zn("tsDsfsqVcVYsVAAsVVbA",(0x90))),(WOio("YDbbYVqWssssVXcYfqffRsGffWfAeq",(0xc4))),(mw2zn("GbRzeWYcYDzAYsbYWqqYbebftRcs",(0x52))),(awi("DGfsGzfDGAGXRYebefzqWfzsbsbcbW",(0x8))),(mw2zn("YDqfbezzXXeqDscADGcczesWcbfX",(0xe))),(mw2zn("XqGesVXWWcXXVDVYbD",(0xc7))),(V8f("tbGDeXeVWWeWWDWYXs",(0x58))),(V8f("zVbebAbWbqXXXXXGYf",(0x23))),(WOio("RXtYtDWWWRWbXXXXYf",(0x70))),(awi("tVeqWXWDWszfbGWc",(0x14))),(awi("tReAWszeWDbWXzWG",(0x10)) .. awi("eRWzecezbtbbbDzs",(0x10))),(WOio("bWYqsVcAcscDcbDRRcGf",(0xe2))),(V8f("YtYqYRsWsXAAfVAcceAsReRqRqDbfD",(0xb8))),(awi("AARecsRqRRfRfeGYDXcYtGeDWYGR",(0x3c))),(zoY("eGWRWAWqWzbsXGXzebqqbcbAXVbAbR",(0x58))),(mw2zn("DsAbRtXG",(0xb4)) .. mw2zn("zsRbDzbs",(0xb4)) .. mw2zn("WDtXqezD",(0xb4)) .. mw2zn("qsYXcttf",(0xb4)) .. mw2zn("AbYeeD",(0xb4))),(WOio("qWbYqsqXYWVbVqcsAV",(0xbd))),(zoY("WqtqtVtRbqWVtXzVWAzWWq",(0x45))),(mw2zn("XVVeYqtfVXfDWzXcWz",(0xa9))),(awi("RARqDADVfeDtAfGRtbeWtq",(0x45))),(WOio("bfVRVecfcRAADeRG",(0xec))),(WOio("fefsfWfz",(0x49)) .. WOio("RYGzfqfq",(0x49)) .. WOio("GcGzftGq",(0x49)) .. WOio("GsGDGDGq",(0x49))),(V8f("DRfXfqftfcGGeVtbtbWf",(0x78))),(mw2zn("cRszYYqDDtfbsffefbGAGfVXeVcGRe",(0xb))),(V8f("eYRGDeDYeW",(0xa5)) .. V8f("RVDYfbDAtG",(0xa5)) .. V8f("RfRRGeWRfX",(0xa5)) .. V8f("RADYfYfG",(0xa5))),(awi("WbWfzVzWzGzAtRXsqzYcYzYfVfstVY",(0xc3))),(awi("sVsGAqcfRARcDcfeDW",(0x7c))),(zoY("qD",(0xd0))),(awi("AsctcYRGDcDRfRGWfz",(0x6b))),(V8f("qb",(0x62))),(V8f("bzbRXXbDXeqtqtqAVs",(0x18))),(WOio("GD",(0x24))),(awi("ffGXGRebWtWezezYWV",(0x26))),(br0fq("qX",(0x95))),(mw2zn("btReRfcfADRDYcRcqc",(0xe1))),(mw2zn("DY",(0x7b))),(mw2zn("qAsetbYADGfXssDGfe",(0x6b))),(V8f("AbADRXDDRRRVDDGR",(0xaf))),(mw2zn("fRfDtAWccA",(0x91))),(zoY("tqtftftXtz",(0xc5))),(WOio("RctztbzDWeWDXRbR",(0x6f))),(awi("DXDYDGGzDA",(0x6a))),(V8f("tRtReDWXes",(0x6b))),(zoY("cqVfsXsbsRVtVXVD",(0x7f))),(zoY("GeDVDfRVVbGXfcfVGtGRfqff",(0xa6))),(zoY("GcRqDbRVDzfDGcGbGe",(0xa8))),(zoY("RVfRfXGcGsGsfcRtfXGXec",(0xb0))),(br0fq("zeezesWXWbzX",(0x79)) .. br0fq("XDWYzceqqzYq",(0x79)) .. br0fq("bcXWXYXRzbYq",(0x79)) .. br0fq("WWbteVesefzs",(0x79))),(zoY("sfAtAWAfAcAWftfq",(0x15)) .. zoY("sfcsfWfsGbGzGtVD",(0x15)) .. zoY("VGfGsYVcAsctczft",(0x15))),(awi("GXGGtstzettcDDWAzbbRbbbGXGqeXV",(0xf2))),(mw2zn("sYzDzbGsqYeVstWqfGWbAftzzcYe",(0xa9)) .. mw2zn("RWqsbtcfVYqsYzDXtcqbYRGWRsXb",(0xa9)) .. mw2zn("ebXDWbbAbetRGeGqeGsYfftqYVXX",(0xa9))),(br0fq("tqfbfRfbbWezGDGGezez",(0x4a))),(br0fq("VtXfqqXfcRVDYYYsVDVD",(0xc4))),(awi("DzDAfeGstXtqeqeRtD",(0x41))),(WOio("GRRVGqGbAtWYtsWcWGXY",(0x3e))),(br0fq("YsXDXDqDYXYYVWVsYcVcVAst",(0xc3))),(WOio("tXWzbDetqAYVqDVfVfRW",(0x9b)) .. WOio("esWXbsetYtqqqVVcVe",(0x9b))),(WOio("eGeXtGzA",(0x75))),(awi("tAeWGbDXeGzbzezWtWXAqVYWbY",(0xf1))),(mw2zn("WDYYAzXG",(0x85)) .. mw2zn("ARqqRzfR",(0x85)) .. mw2zn("ARbXczWR",(0x85)) .. mw2zn("sDqqDWVR",(0x85)) .. mw2zn("WR",(0x85))),(mw2zn("YYfcqDYeXzGXVVtRWffzRq",(0x6d))),(br0fq("GRDGfYGbffttGYGR",(0x48))),(awi("qYYRYsYAbAAWctcAVG",(0xa9))),(WOio("RVGDGYezeVWfztWYXW",(0x53))),(V8f("RfDVfsGeGteR",(0x98))),(zoY("YsbbXAbfXeqGYDYAYz",(0x67))),(zoY("GqRARDRYRWDeRX",(0x25))),(V8f("eVWeWAWWWqzXzXzGXf",(0x43))),(mw2zn("YeRstebVfW",(0x48))),(br0fq("AXYqYRVqDAAqAzsRAD",(0xe2))),(br0fq("GVfAfbfDGX",(0x46)) .. br0fq("fYffftGbGA",(0x46)) .. br0fq("GYDcfXfYGD",(0x46)) .. br0fq("fzfA",(0x46))),(mw2zn("RfcDAAtsAqYYAzctqGzDAs",(0x2))),(mw2zn("XtVDXcbYRXGtYfAs",(0x53))),(zoY("cGVAstcbAGAscYctcX",(0xa))),(awi("AsceADRAccRGcR",(0x8b))),(V8f("WqWezbbz",(0x5c))),(WOio("YtXeqzqXDDAsVWccAV",(0xc1))),(zoY("qqYqYDYcYAYR",(0x6d))),(awi("bWXVXzqqqWqGXY",(0xe4))),(WOio("tzzcXfbfbR",(0x9c))),(br0fq("YeXfqtqRqsYeVXVVVc",(0xc4))),(mw2zn("bDcYteRctXtD",(0xb6))),(WOio("fzRVfVfqGztztYzAWs",(0x3e))),(V8f("WcWXzAzYbcbfYq",(0x3e))),(WOio("WGtbWRzAzYbYbcYfYX",(0x7a))),(V8f("GqtAettYWc",(0x78))),(zoY("XYsWVVsRVYVeVGVVVD",(0x7e))),(mw2zn("cXRcGecYGDYe",(0xca))),(WOio("XRqfsGsGVtAXAG",(0xda))),(WOio("XbVqVXccAz",(0xf1))),(V8f("YcYDYfVqsAsXsbRV",(0xe8))),(zoY("sAcAAeAVAVARAsDs",(0x95)) .. zoY("VtAtAzcDsqAWcWRs",(0x95))),(WOio("YtqtqqAVVcszAWAfDsRV",(0xd0))),(awi("tfeVWWeRWsWbGqbzbDqXXDqVYVYAYe",(0xd9))),(mw2zn("eGesVzRfWzeefAWbWD",(0xc6))),(awi("tzeceeeRWczYbbbWzV",(0x11)) .. awi("tReYeAzbzAbVztbA",(0x11))),(mw2zn("AYtcYDGeAzXXGVRRGfVzYq",(0xdd))),(V8f("AVqtqWqVAz",(0x14)) .. V8f("qzqcqbYRVD",(0x14)) .. V8f("XsXVVzcDYq",(0x14)) .. V8f("YsYW",(0x14))),(V8f("WfzYbtzVzRbcbcXXYb",(0x2d))),(zoY("VDAzAeAtAbsGfcDVRbDYDXRz",(0x17))),(zoY("YcbqXbbVXzqDYcYbYe",(0x68))),(zoY("bDqzqeqtqbDGAcsVVbsYsXVz",(0x77))),(awi("DcfsGVttGReeWWGf",(0x41))),(zoY("VVRVDYDq",(0x9e)) .. zoY("AfDWDzDz",(0x9e)) .. zoY("sWDWDXRz",(0x9e)) .. zoY("stDRRVRz",(0x9e))),(WOio("ctAtAqfVRcDzfWffestV",(0x10))),(WOio("fDDbRVGWfstseXtYYqefXsbfXWYAqq",(0x34))),(V8f("RqcGDYfVWqDfftfqWe",(0x96)) .. V8f("RDRqDtRGGAzbfDGD",(0x96))),(br0fq("tVGcGstXtRttebeAqzzeWVzeWYWDzz",(0x57))),(WOio("qfXYqeqYDcAqVtcVAc",(0xc3)) .. WOio("btXXzXXcsVsYsXcRAW",(0xc3))),(WOio("fqRcfXfetftttWzXWR",(0x41))),(br0fq("RtAsAVcqtYDARRDXRcDcDz",(0xf))),(br0fq("sYVbVqsWVGsYAcAfce",(0xea))),(WOio("sRADRtRbccDRfbeXeYzGzG",(0x23))),(mw2zn("esYeAsXttVYeWAGeXVWW",(0xf8))),(zoY("bzqVqqqWqYYXscsGDVAWsYVfsRVqVV",(0xf6))),(zoY("DzGAGVfq",(0x35)) .. zoY("cWRYfDfX",(0x35)) .. zoY("GfftGcAs",(0x35)) .. zoY("RefRGXGD",(0x35)) .. zoY("GAfA",(0x35))),(WOio("GeGVfqtztVeWWt",(0x51))),(mw2zn("VGDVfXbfeAYXtzqfGqqtqDtqRzqf",(0x15))),(V8f("stsVARsGcfcADD",(0xcb))),(WOio("sVAWDARXGzGVAWztecWVWcWGXYbW",(0x22))),(mw2zn("sYDRGXqAXWcsfzfWYfRbsDbWccXW",(0x29))),(V8f("WqWszcXX",(0x51)) .. V8f("efzVzDzf",(0x51)) .. V8f("efbqzRbW",(0x51)) .. V8f("WczVWfzV",(0x51)) .. V8f("bW",(0x51))),(WOio("bDYfYescRAVGcXAWRqRRff",(0xd4))),(zoY("etXAbRXXXG",(0xdd)) .. zoY("WeXfbVXRXW",(0xdd)) .. zoY("eebcXzbcXY",(0xdd)) .. zoY("WXXA",(0xdd))),(br0fq("XfbYbqXbAXYVqAYzqsYsYe",(0xad))),(zoY("bDWXeDbYtcWc",(0x29))),(zoY("cWsfsfVe",(0x7f))),(zoY("cDDXfDcYDcGc",(0xd1))),(zoY("sq",(0x2b))),(zoY("tqzGzezbWGzXzY",(0xd3))),(awi("tGYzbeWYse",(0x4e)) .. awi("qRWfWeVXXe",(0x4e)) .. awi("zVesYDXsWc",(0x4e)) .. awi("WRXzVG",(0x4e))),(awi("RXeDWczXtA",(0x2e)) .. awi("GWRfecWbtA",(0x2e)) .. awi("RXezeRWRWf",(0x2e)) .. awi("eVWWeVzbeR",(0x2e))),(zoY("qGXfXRbAtWXfYVYDzqXf",(0x67)) .. zoY("bcbYbDbttWbRqVYVqWqt",(0x67))),(br0fq("RzWstcDX",(0xa7)) .. br0fq("WetVDtzt",(0xa7)) .. br0fq("tcRszzte",(0xa7)) .. br0fq("RbeReqDX",(0xa7)) .. br0fq("eAGz",(0xa7))),(awi("DbcRebWWWRte",(0x37)) .. awi("GstefsRfecWb",(0x37)) .. awi("fqcRtAWeWXWX",(0x37)) .. awi("eVWWeVzb",(0x37))),(awi("YsDeDGfscf",(0x7a)) .. awi("sDVWRGDVcf",(0x7a)) .. awi("RRDtDtDAfW",(0x7a)) .. awi("cADqcfsbfW",(0x7a)) .. awi("fYGe",(0x7a))),(br0fq("GtXqzVtWqWbseeYeqtefVVXqWGstVD",(0xd4))),(zoY("zstttqttbRWVtWtYbttf",(0xc2)) .. zoY("tGeAtttcbRzAeWtWebWf",(0xc2))),(br0fq("VzXbXAqbcVsRYf",(0xc0)) .. br0fq("qtAsYcXRqsqcYf",(0xc0)) .. br0fq("AbYqXAYWqbqA",(0xc0))),(V8f("XXqVWYXcsszcVsAqXWsqccqYAsDzYs",(0x97))),(V8f("zDGXGYGDzV",(0x7f)) .. V8f("eqbbtYtfzV",(0x7f)) .. V8f("fseebctbtb",(0x7f)) .. V8f("GVGfeV",(0x7f))),(awi("qeAfcYsDVXDDfcGXRA",(0x6e)) .. awi("cbcfcbDtcVVffXGXDt",(0x6e))),(V8f("ezXXYGWX",(0xeb)) .. V8f("qfeAXfVz",(0xeb)) .. V8f("zGYDeGqD",(0xeb)) .. V8f("ezqzqVWY",(0xeb)) .. V8f("qVXG",(0xeb))),(V8f("ReccDzGcWqfsGteAbWGAGRtWzD",(0x7a)) .. V8f("cYcDDYRcGzWDftGWfDGYWAXYeW",(0x7a))),(WOio("qsqfYAqfDbAqcfAsft",(0xca)) .. WOio("qRYfYVqVsVRYsRcGcX",(0xca)) .. WOio("beqGWfXWVtVqAfcf",(0xca))),(zoY("WcbcYGWXXXtD",(0x18))),(mw2zn("XeYAVbYD",(0x96)) .. mw2zn("feYcRYqc",(0x96)) .. mw2zn("qeqctYqc",(0x96)) .. mw2zn("sWzGVXzG",(0x96)) .. mw2zn("stYARXWf",(0x96))),(V8f("VbsesDsfRbcYcffV",(0xcf))),(awi("qYYtVtVWYz",(0xd1))),(zoY("DbfqGteeez",(0xbb)) .. zoY("fXfWGbeVef",(0xbb)) .. zoY("DXGYfGtGec",(0xbb)) .. zoY("fefq",(0xbb))),(zoY("tczWztWfef",(0x59)) .. zoY("tcWzWtqeYA",(0x59)) .. zoY("WGWeWeWGbD",(0x59)) .. zoY("WGqYeYzXXG",(0x59)) .. zoY("zfzb",(0x59))),(WOio("zDtctqtXWYXWbtXX",(0x76))),(V8f("bzzRbVXVXfqqVf",(0x26))),(br0fq("tYGsGzGRtbtG",(0x55)) .. br0fq("GVfAGftbeAGf",(0x55)) .. br0fq("fAfRtWtetV",(0x55))),(br0fq("VfXGqXqGRz",(0xcb)) .. br0fq("VfYtYXcfst",(0xcb)) .. br0fq("XVqXqYYARz",(0xcb)) .. br0fq("YRqtYVqAYt",(0xcb))),(mw2zn("stsAcYztqfXqGzbf",(0xa5))),(mw2zn("szXtfGRRqV",(0xa2))),(V8f("AbsRcqcccRRtRzDXfG",(0xb7)) .. V8f("AcctcDczcDcGfYDD",(0xb7))),(awi("RzDeDcct",(0x88)) .. awi("cVReAYVG",(0x88)) .. awi("RWDWADVG",(0x88)) .. awi("cXDecsVG",(0x88)) .. awi("Dsfz",(0x88))),(WOio("ccVsVbVzAsDtRWfc",(0xf8))),(mw2zn("YRbqGR",(0x77))),(zoY("VVcWAbcDAYAV",(0x91)) .. zoY("ccAzcecXsDcG",(0x91)) .. zoY("cXAXcXcqAc",(0x91))),(WOio("XtYeVzVXGDseAY",(0xe1)) .. WOio("YXWbczVGAccsAG",(0xe1)) .. WOio("zebWVXsGcbAbfz",(0xe1)) .. WOio("bWYtsqsfAf",(0xe1))),(awi("eeebeVWYeeWfzYeD",(0x1b))),(WOio("sXAeDARXGzctRXtbeRzXzc",(0x21))),(V8f("YtqVVWVYVVVRVGAecc",(0xeb)) .. V8f("YYYRVsYGVsVcczAs",(0xeb))),(awi("WeGqXDWfWRYc",(0x64))),(awi("WtecWzez",(0x30))),(br0fq("eYqWXRWsVRXDzYVcYebzsAVW",(0xfb))),(WOio("zeXDWb",(0x73))),(br0fq("DDeXzefRWXeR",(0xbe))),(mw2zn("RcRDYc",(0x60))),(zoY("bVYsYzYqqsYcYX",(0xf2))),(WOio("RqfXeDeqtYWYzc",(0x5c))),(WOio("GbAcYttsqeXYWttbWcYczqtG",(0xdf))),(mw2zn("ttsecDRsAXDtGGAsfXfeXf",(0x84))),(WOio("ztYAWtbcetWcAYbG",(0x1d))),(WOio("VRctADDzfzffGRfWeVtDqV",(0x14))),(awi("cGcbXRXYsbXzYzAG",(0x2d))),(V8f("czVsVqsAsqsqRYczcXRbDA",(0xcc))),(br0fq("YAcWRfVsRWcsXDbG",(0x5b))),(br0fq("RfRbReRcfcRqDWfWDAfsWt",(0x1c))),(zoY("RcssczRtszAtzRWc",(0x67))),(mw2zn("RbtsWeWsYeeVzzXsteesAW",(0x78))),(zoY("czfeRcAVGcGVqbYt",(0xd3))),(V8f("RDGzAXeeDRcAGReeRf",(0x44))),(V8f("XGqYYcqfVDVsAR",(0xfc))),(br0fq("fVDXDYfzftfVGRGGtW",(0x3b))),(awi("qcXGARcGccRGDGcf",(0x82))),(V8f("tYeteseeeXWbWbWfbD",(0x54))),(zoY("YzbbXVXtbtbGtVet",(0xe1))),(V8f("sesAAzscsGAfAfcVDY",(0xca))),(V8f("bWXDWteDzeWDWDXf",(0x51))),(V8f("VssWscszsYAqAqctRG",(0xd2))),(br0fq("qVbzbGXGXYqqAGAt",(0xad))),(awi("bRXzXAYWYfYGVGsXVq",(0xc8))),(br0fq("DVczcGRGRYDqeGee",(0x1d))),(WOio("VbAsRcRYfRfWfbectf",(0x1f))),(br0fq("efGstXeXtDeRqXXY",(0x63))),(awi("AWAsctRVDbDXfXfcDR",(0x72))),(V8f("sDcqYsYqVAVqVqcY",(0xf8))),(br0fq("GsfqfVGbGeGstDetez",(0x4c))),(WOio("DDGbeqtRtfzYqqtc",(0x5e))),(zoY("ssAbcAAfceRGDDDADz",(0x97))),(mw2zn("YRtzDXRzAeVGfRGs",(0x92))),(mw2zn("YbqesARqResDbYqzcG",(0x35))),(WOio("GfDsGeGefDeWbsqD",(0x3b))),(zoY("DsfbGAffGetGeDeAez",(0xb7))),(br0fq("beeWeVWWYqbszGzRbq",(0x7e))),(zoY("RqGGGeGbfGGXGY",(0x33))),(br0fq("bWWGzezDzAbWXqXsXR",(0x95))),(WOio("XRYWsYVRVfcRAGDD",(0xde))),(zoY("YAXAbebVbVbRbsYs",(0x65)) .. zoY("qtbtbzXDYqbWXWqs",(0x65))),(zoY("ssAWAVAbDDRGDDDesWGVRsRVDqRRRf",(0x19))),(zoY("tXzbbAXbeVqYXzbqbV",(0xdc))),(WOio("qWqzYDszRGctcbAeDG",(0xcf))),(WOio("fsRtGffcfttAeV",(0x39))),(mw2zn("sDRYsWYesRYADbYXcttGWs",(0xf3))),(zoY("tAzczXWVWczszc",(0xd1))),(WOio("sXRsRsGRGcfb",(0x2c)) .. WOio("AAssfeGqGeGY",(0x2c)) .. WOio("AsDARbGqfW",(0x2c))),(WOio("zAzezezAXzXcqG",(0x88))),(br0fq("sXYDVDsbsz",(0xe4)) .. br0fq("VYVeDWAAsz",(0xe4)) .. br0fq("VXYcVzsbsb",(0xe4)) .. br0fq("YGYD",(0xe4))),(mw2zn("YzssWGRbYAqebqeDtt",(0x8a))),(zoY("eAWtzWXzXXXAXYbYXX",(0x5a)) .. zoY("WReqzqXtbfXVXeXq",(0x5a))),(mw2zn("zRczbqADGecqfAYztXqAWfRbcssGRz",(0x1b))),(zoY("RzGfGRftGcGXfzeRes",(0x34))),(br0fq("YVXtqzXXAfstYYqAqfYcVY",(0xb6))),(br0fq("GGqDqseeYeXVeGqqqV",(0xe4))),(WOio("VRcYAsDDRVfAGbftXYWszXzszz",(0x13))),(mw2zn("XVfsesVcDDcsbsYVqsWsXsfsfA",(0x20))),(WOio("DffYGeeYbctRztWDXz",(0x53))),(V8f("VfsqAAsDcRcVDc",(0xcd))),(awi("qfbAsGsDAfcecRDtcR",(0x8e)) .. awi("sAsRAbAVcDRsRzDW",(0x8e))),(br0fq("YqXGqGXRYXqDYe",(0xc2))),(zoY("VsAYcecWAYAA",(0x11)) .. zoY("cqGYsscVADcs",(0x11)) .. zoY("cXcbcRcVcf",(0x11))),(br0fq("AAsYssAXAWAAcfReRb",(0xfd))),(V8f("WtzVGcGVtRtVtVzs",(0x76))),(zoY("eqWbbfXYXeXq",(0x5c)) .. zoY("WXzXXcXGqcbe",(0x5c)) .. zoY("WczzXGXRXD",(0x5c))),(V8f("qRqqVGYeVYVssVAf",(0xf8))),(zoY("GsRWRVRbGDfG",(0x29))),(V8f("zYbXbDYsAzqqqRqbYRVeVeVGAV",(0xfd))),(WOio("GDVGXetcqcYRWGeVttbXebzD",(0xdd))),(V8f("DRDffDtzzRGbGqGRzY",(0x80))),(awi("fsGYGVGWRsWeWGzstf",(0x2a))),(zoY("fXDbfAGbcVRYGzfqfV",(0xac))),(WOio("RWsAcAfqYRbezbqVbcXRWfts",(0xc8))),(WOio("WfeYWeWYecqGXqYXqRsGVz",(0x83))),(br0fq("qzzbzAbbsVYRbcqqqeqRqV",(0xa0))),(V8f("teeeeWWzebXeYszezzzsYb",(0x43))),(awi("zebtbRXsXYbD",(0xfc)) .. awi("bWWAbbbfqqXR",(0xfc)) .. awi("zRbYbAqbqA",(0xfc))),(awi("ARAVcAcARsRVfYcA",(0x7e))),(mw2zn("DXtzReVGRRRs",(0x22))),(mw2zn("GVtfccDDRRtqGtttfXbXcbbt",(0xd1))),(V8f("fXfqfbtD",(0x9b)) .. V8f("fztczqGV",(0x9b)) .. V8f("WVfzfDfY",(0x9b)) .. V8f("DGDAfbeY",(0x9b)) .. V8f("fs",(0x9b))),(awi("YDVRsfVX",(0xc2)) .. awi("YGqYbRsA",(0xc2)) .. awi("zAVGsXAc",(0xc2)) .. awi("VzsVsfYc",(0xc2)) .. awi("As",(0xc2))),(br0fq("ceeYGsRzWz",(0x95)) .. br0fq("GecsebeWRV",(0x95)) .. br0fq("eWfbcDtAee",(0x95)) .. br0fq("cbGttX",(0x95))),(br0fq("YAqqqqqA",(0xcb)) .. br0fq("qtqWYbcf",(0xcb)) .. br0fq("VcqGqzYX",(0xcb)) .. br0fq("qzcbszqR",(0xcb)) .. br0fq("XAqcqX",(0xcb))),(br0fq("AcsYsYsc",(0xfc)) .. br0fq("seszAXfG",(0xfc)) .. br0fq("cRAtsbAq",(0xfc)) .. br0fq("sbfXRbsD",(0xfc)) .. br0fq("VcsRsq",(0xfc))),(zoY("fVDsDzDqRsDcDX",(0x22))),(awi("ARAAcGRXAW",(0x9b))),(awi("ffGqGWtGttebte",(0x46))),(zoY("XVqsqDYRqq",(0xef))),(WOio("fADRDqfR",(0x33)) .. WOio("DtRtRtcV",(0x33)) .. WOio("GcDYDzGe",(0x33)) .. WOio("DzsWfzfA",(0x33)) .. WOio("RADcDe",(0x33))),(V8f("czAcRXRARcRGDWfbGf",(0xa8)) .. V8f("cAcGRRRWRRRfGqfR",(0xa8))),(mw2zn("AcWVRscs",(0x30)) .. mw2zn("DszsGVWs",(0x30)) .. mw2zn("AVbVqsVV",(0x30)) .. mw2zn("AszVcVAc",(0x30)) .. mw2zn("AVVV",(0x30))),(mw2zn("VsfeRbbcbbfDzWbAzz",(0xc9)) .. mw2zn("GteqefzXcGAqAcAt",(0xc9))),(awi("btbDbcbe",(0x8)) .. awi("bVzfbsXV",(0x8)) .. awi("bVztbAXb",(0x8)) .. awi("zczfXVXf",(0x8)) .. awi("Xb",(0x8))),(awi("VcVssfAbVeAVAfRXAc",(0x98))),(WOio("RbAGAqet",(0xd2)) .. WOio("AtsWfzYe",(0xd2)) .. WOio("stGqAVqY",(0xd2)) .. WOio("RscsVAeR",(0xd2)) .. WOio("VfcY",(0xd2))),(WOio("zsqRXzXGtVztYXtbRD",(0x14))),(V8f("Wszfbqqq",(0x46))),(awi("eDGWXsWAWVYYWGXfseXcbqAAYVXfRV",(0x17))),(V8f("XDXGqfVbcDqDVAAq",(0x6))),(mw2zn("DeGWWYDcRsfGYzGq",(0xcd))),(mw2zn("fsfGXXWVDXDqYDGe",(0xca))),(awi("WbzWzzWDtbqbXYbc",(0xf8))),(WOio("XqsXVDAqcYcYRc",(0xec))),(zoY("AeVtVXseVGcfcWcfAb",(0x8))),(V8f("sqsfcWAXRbRtfz",(0xc5))),(WOio("ffGGfAtftttezDWebc",(0x4f))),(awi("eeeVeGzYbzbbXbXAbc",(0x3))),(WOio("GADAGGfcGz",(0x3d))),(awi("WczAbqXzXebY",(0x2)) .. awi("zRWbzfbVqtXq",(0x2)) .. awi("zqbebbXfqb",(0x2))),(mw2zn("zWWesGeRqs",(0x62))),(V8f("VeVXVVsAcb",(0xf2)) .. V8f("VqVRVbsfAz",(0xf2)) .. V8f("VsYGVsVccz",(0xf2)) .. V8f("sAsG",(0xf2))),(awi("sesVARVc",(0xae)) .. awi("VGsRAWcb",(0xae)) .. awi("szVsAbcc",(0xae)) .. awi("sWAsAeRt",(0xae))),(mw2zn("GWcsfGsXWcztqYeDee",(0x3a))),(V8f("Wb",(0xa3))),(zoY("XWsVVAscsDsW",(0x7e)) .. zoY("qeVssGszAYVX",(0x7e)) .. zoY("qGVGscstse",(0x7e))),(mw2zn("zezbccqfWXXVbGft",(0x3b)) .. mw2zn("qebXVcAGbXqcRGfz",(0x3b))),(mw2zn("tcceRbqcVfcbsVXGzt",(0x1b))),(mw2zn("Df",(0x2))),(awi("GWttteGcDWzWWXes",(0x2a))),(br0fq("WDeAeRWVWXWDbebbbY",(0x80))),(br0fq("ctsWAXAsAe",(0xfb))),(br0fq("qVXAXbXDqXYt",(0xb6)) .. br0fq("XsbcXGqXYcXG",(0xb6)) .. br0fq("bcbDqzqWqs",(0xb6))),(zoY("RsGefbeVtV",(0xbb))),(awi("cXcDcsDqRYDcRV",(0x7f))),(WOio("DefqfetYtYzVWqWVbb",(0x56))),(zoY("DWezeDtteztetz",(0x3d))),(awi("btbWbAbfqzqGqsYVqX",(0xdf))),(V8f("bWbcXbbRXtXGXGqsVV",(0x19))),(mw2zn("XXtsDRceDq",(0xc)) .. mw2zn("VXsssRGeRX",(0xc)) .. mw2zn("DXfVWDAtRq",(0xc)) .. mw2zn("ceVX",(0xc))),(WOio("qRqbqDsssD",(0xcf))),(br0fq("sWYGVeVDVAsWAqAsAR",(0xe5))),(V8f("XtqbqRqXVG",(0x1a))),(zoY("VXAtcfAWcXczAeDfDG",(0x15))),(WOio("RDtYtRzfzR",(0x70))),(V8f("YcVbVDVXVssVsVAWRe",(0xe0))),(awi("WqWWWAbeWY",(0x1f))),(V8f("cfRYRVRWRDfeGAfqfqet",(0x96))),(mw2zn("zYzXcWceRGGfYGWszYebYzqefGbDzV",(0xf2))),(zoY("XbYbqXWGXfqVqGqY",(0x72))),(WOio("cWcqcqDXRXGRGzGeeD",(0x12)) .. WOio("VbVtcWDqDfGfGXft",(0x12))),(WOio("AzADcqAtRA",(0x6))),(awi("DVfsbeGeebXD",(0x81))),(br0fq("cYAzAYsf",(0xff))),(zoY("qzWYWYscDAfqsDDtDVVGDtfG",(0x3b))),(zoY("AtDbGqDbADVzDzsbctRDVqsA",(0xdb))),(mw2zn("RGDWtebcVGGX",(0x64))),(WOio("WcbfetbzWeWfqbRcfqcRRzVV",(0x24))),(awi("fWGAWDDReXbXezGfqWtftfVt",(0x60))),(mw2zn("tXGcXetYzfcYqsGGqbAcbeXYXDct",(0x7a))),(awi("tttYtfWWtGfVzXzGXYbGXAqAqRqz",(0xe7))),(V8f("WDWXtWqzzAeAXWVXWcssAezGVGYAXs",(0xbb))),(WOio("RAGbfVeWeA",(0x54)) .. WOio("GefzGtXYzf",(0x54)) .. WOio("GeceDbectc",(0x54)) .. WOio("GDGb",(0x54))),(WOio("WttWzqWVztXR",(0x7e)) .. WOio("tqezYAesWGez",(0x7e)) .. WOio("WbtczcWfWX",(0x7e))),(V8f("bzXXXXqzYc",(0x29)) .. V8f("XGsAbDXqqt",(0x29)) .. V8f("XWbfYeAVqt",(0x29)) .. V8f("qzqR",(0x29))),(awi("GVGGtqeAtYftWDzYbGbYXWqWqbXc",(0xef))),(awi("DRezbVWzeYqVeszeVtbAXtsA",(0x42))),(WOio("fWReGcfGeftbtqzWqsqRbzbzYqqD",(0x41))),(zoY("YWtqzVqWeGzeqXDAfWsGDVRR",(0xb4))),(awi("fDGXGetfGGeztt",(0x47))),(mw2zn("AzzftDfVbbXqWeWRRAsqfXttVGDs",(0x13))),(awi("bXqXcYqzqfDW",(0xb))),(awi("qDYXYeVfYGszVt",(0xc7))),(awi("stsYsfcWsGYVRXRGfYDGfAGAGRGz",(0x57))),(mw2zn("XVsVRzDWsReAAcYXbXtWYDsR",(0x3d))),(br0fq("AYtDfGcsestt",(0x8b)) .. br0fq("AYftfRcAfAGV",(0x8b)) .. br0fq("AqDYDAcqfqGA",(0x8b))),(br0fq("fVcscGRseDttDWDzzetGGqGGGz",(0x25))),(awi("RtcVRXctsWGbGsRGcqtfeRWqGc",(0x3d))),(awi("WeesWqeeGzXXXAzteYqGYDVYXR",(0xdc))),(br0fq("cXsGADAYcDcGRzDcDeDbDY",(0x6))),(br0fq("fqcVcs",(0x24))),(V8f("ARctczRXDG",(0xc7)) .. V8f("cecYAGRsRf",(0xc7)) .. V8f("cbAAcbcqDf",(0xc7)) .. V8f("RXRA",(0xc7))),(zoY("XVqWqsqfVAsfVc",(0x79))),(awi("YcqcscAbAGVR",(0xae))),(br0fq("XXVWAzXGRDDe",(0x35)) .. br0fq("XecYstqzsbsY",(0x35)) .. br0fq("XbVesWqzsccY",(0x35))),(zoY("XbeetAbfWbWtYcezeV",(0xa6)) .. zoY("XqzeWAbftGzsYsesWe",(0xa6))),(zoY("YVXfbzbqbf",(0x68)) .. zoY("tRYDbstzqV",(0x68)) .. zoY("bXbfbfbqXz",(0x68)) .. zoY("XVtsqcbAXW",(0x68)) .. zoY("bDbfbz",(0x68))),(mw2zn("csWtYsYYGefcAbAR",(0x16)) .. mw2zn("tVXWWDeYDeWcXYfc",(0x16)) .. mw2zn("zztDVYVtWctYfc",(0x16))),(br0fq("bVVzYRXqcVVVqzcDcV",(0x29)) .. br0fq("bXAsVXXzVbVYqzszAY",(0x29))),(WOio("tqXAbVYDWRcDsfstcDfcGsDbRXfX",(0xb2))),(mw2zn("bqbRtXzVbYqVqtGqtDWtXDGWscqW",(0xf9))),(V8f("fVtttzWVXqeVtGeGXtYszRzsbXqG",(0x43))),(br0fq("sXVWVbstVDsXAsARAG",(0xe8))),(WOio("DWfcGqtRtWzDeVzYXcbcYzYb",(0x53))),(zoY("eeWRzWXqbsbYXXXWbc",(0xdb))),(zoY("fcRqDzGXRAGqfqfX",(0x2b))),(V8f("RGARtGtWcGWeeYDz",(0x3e)) .. V8f("AWDeDAcAfGGzRftR",(0x3e)) .. V8f("GAGsceeeGfRXtcWq",(0x3e))),(awi("zbVVsXsfVb",(0xbf)) .. awi("zbVcsXsfVX",(0xbf)) .. awi("YDVsVGseYs",(0xbf)) .. awi("AVAR",(0xbf))),(WOio("DeGGfReD",(0x55)) .. WOio("cDDDfRes",(0x55)) .. WOio("GzctRWeb",(0x55)) .. WOio("GbGRfAtW",(0x55)) .. WOio("fb",(0x55))),(awi("cctGeRWXtc",(0x38)) .. awi("cceWeRWXtR",(0x38)) .. awi("tbeteqeVtt",(0x38)) .. awi("WGzz",(0x38))),(awi("zXYqAcYAVbRYstYcDGADszGD",(0xe2))),(awi("qcqGYtVAYXbAAWctcAVG",(0xa9))),(WOio("ttbeXzYXWDXbVeVYctAW",(0xb1))),(mw2zn("fYAWYecDVVtWRXWeRfDV",(0x33))),(mw2zn("bXfGXstWcfDzXezAtbzD",(0xd6))),(awi("WsztzYbGXcXRqRYWqz",(0xeb))),(mw2zn("eRGsYXstARbsbqtXRDXscXAeeG",(0xd4))),(V8f("XRqXqfqqqAYsYsVzAW",(0xff))),(awi("GAGYtRtfGW",(0x48)) .. awi("AcGseetYec",(0x48)) .. awi("RDcbtGtYGe",(0x48)) .. awi("GttteeeAet",(0x48)) .. awi("We",(0x48))),(WOio("YVbDqYqzVVsfVtcYAW",(0xc3))),(V8f("szscsfAqReGRAGRXRRRefR",(0xb9))),(mw2zn("VYzsXcVRGfceqWYXcb",(0x3e))),(zoY("XeqfqWqDYGWzXWsVsVsWsV",(0xf5))),(mw2zn("GzssAGRbGAqeRqeDVt",(0xa))),(br0fq("DfcYRVReDbeAfVfzDYDRfAfsfc",(0x1d))),(awi("XDbbsWAAAtcbRtcDDWDbcV",(0x82)) .. awi("sqsWAWczcRcWsRVzDfDq",(0x82))),(WOio("YtqeqRssscRWVeAtDWRcRY",(0xcf))),(V8f("tWeteAefzVYeeGzczVbRYe",(0x44))),(mw2zn("YeAqDGRbtDRWXAVW",(0xf9))),(V8f("DGfefWfAGfGsGVWR",(0x84)) .. V8f("RGDVGttVfcGYGfWW",(0x84))),(V8f("RDDqDYDeDRGttsGXGXeG",(0x87))),(br0fq("RDRtcfRADeRXDsDGWVGqfDGqfRGWGV",(0x1c))),(mw2zn("YzetqebGeRbVRDqcbAeA",(0xf1))),(br0fq("DqAYADcYtcDRRzDsDqDq",(0x13))),(WOio("WbtczczbWXbeXX",(0x7e))),(V8f("sWAcAYcccsfsDtDsfWGV",(0xae))),(mw2zn("zGcfYRWRXAecqc",(0x91))),(zoY("cRVfsqsX",(0x89)) .. zoY("sGVqVVAV",(0x89)) .. zoY("VbsYsesX",(0x89)) .. zoY("AYVqVAVt",(0x89)) .. zoY("VDVWsq",(0x89))),(WOio("bz",(0xd8))),(awi("YtqfVcszsAsAst",(0xbd)) .. awi("qXXAVAsbsVsGVz",(0xbd)) .. awi("VVVbVGsWAV",(0xbd))),(br0fq("qb",(0xb9))),(br0fq("ebbeqWefVRstWfsbqDzfVzAW",(0xf4)) .. br0fq("eWqqYzeGqXVVWDsXVfzRszVY",(0xf4))),(br0fq("XfbYXYbbXDXXXs",(0xaa))),(WOio("qcbWbtqDqWVVsf",(0xb7))),(mw2zn("RGDfARqRfAzcGc",(0x1))),(V8f("RGDYfcDfGDGseR",(0x8c))),(awi("zAbWzfXcbRqtbD",(0xfa))),(zoY("VRcbDzDADq",(0x9c))),(awi("AXADAsRqcYRccV",(0x8f))),(WOio("cVcXAVcbDfRGGR",(0x7))),(mw2zn("qbqtqDcVzXDetf",(0xf4))),(mw2zn("GbqczfDXVscGGt",(0x6b))),(mw2zn("eqGbDzAtGGXDbV",(0xb2))),(WOio("VqReRsGefzfz",(0x2d))),(V8f("ADcXRscRDcDYGA",(0xae))),(V8f("RsRYDbfWtA",(0xa7))),(WOio("WqtXzDzqWYbYXc",(0x7c))),(V8f("eAefWAbD",(0x5e))),(WOio("RfADAeecbcXXztqRzY",(0xcc)) .. WOio("RGsGsfecbsXfzDbeeG",(0xcc))),(awi("GXtWttGq",(0x53)) .. awi("GDGzGftD",(0x53)) .. awi("GDfXGGts",(0x53)) .. awi("GtGztDez",(0x53)) .. awi("ts",(0x53))),(awi("fGGqGDGYezecWezczsbczs",(0x13))),(WOio("bYVDsW",(0xed))),(V8f("VeRWqbcDAAYVcGfbstDWGRAW",(0x6e))),(zoY("bcYWYtqfDfAGVAsRszVz",(0x79))),(awi("XbXWqzYXqtzXVDscAXYA",(0xbe))),(br0fq("VqXYXDqYccVRYzVeVfVV",(0xc3))),(br0fq("eWfzfsGzbYeVGGtDeAeb",(0x4f))),(WOio("eDWRXWXGYRYfVR",(0xa5))),(awi("bAbqXcqRbV",(0xf7))),(zoY("eWWWzsztWtWbWeWe",(0x51))),(V8f("XVXAXcqzYYYWYeAX",(0xb)) .. V8f("bVXeqsVeqbYtYYsc",(0xb))),(zoY("GYRqRbRWVAGzDqRVGGGY",(0xa3))),(awi("YGVYVzAtseAXsW",(0xb5))),(zoY("ssARcDceDYDfDs",(0x19))),(V8f("WqWGzVztzbbzbzbDqR",(0x35))),(br0fq("VXVGszstAz",(0xf4)) .. br0fq("VXseAessAV",(0xf4)) .. br0fq("sscAVsscAz",(0xf4)) .. br0fq("VAsssDsXDf",(0xf4)) .. br0fq("RVRXDe",(0xf4))),(br0fq("zzeRWReszWWAWf",(0x7f))),(zoY("GtDARzRXRYRqRA",(0x23))),(V8f("zDbqbGbYbcXAXAqbVz",(0x1e))),(awi("bWbAbqXcqRbV",(0xf7)) .. awi("bYbcXbbtXcqs",(0xf7)) .. awi("XsqtXVXt",(0xf7))),(br0fq("YqbYbDXYAcYRqzYeYfYV",(0xb3))),(mw2zn("zscXRtbG",(0x34)) .. mw2zn("qsGXqeWD",(0x34)) .. mw2zn("qVsXqeff",(0x34)) .. mw2zn("qVbbVeRf",(0x34))),(V8f("ebeRztWzbWzfqe",(0x47))),(WOio("qDXVYqqVVVVA",(0xc4))),(mw2zn("AGefVRfRtAYcXc",(0xa1))),(zoY("qzbsYeqfYb",(0x6c))),(WOio("GqRbRsGqfbeWestY",(0x34))),(zoY("WbeRtctW",(0xc8)) .. zoY("tWtqtGtY",(0xc8)) .. zoY("zftqtseY",(0xc8)) .. zoY("zRtVebeY",(0xc8))),(WOio("YqXGqsYGWzAWsccXAfAf",(0xbb))),(V8f("WWWAzfzeXtbRqG",(0x39))),(zoY("ReftfVfV",(0x38))),(V8f("XXXfqYXGqzYWYWYRsc",(0x6))),(mw2zn("eVtsfsGssAqVsVXssVXA",(0x90))),(WOio("ADsYcfGsszcVeGqD",(0xad)) .. WOio("fGDDAecqGYssYYtR",(0xad)) .. WOio("fVVzRRstcVfeXsXR",(0xad))),(awi("cGAAVVftffGVRD",(0x6b)) .. awi("RGRtDbResAfGGV",(0x6b)) .. awi("ccDzRfcWsAGXGe",(0x6b)) .. awi("RWRtDefzRfAzGf",(0x6b))),(mw2zn("DAGXzbDDqYbWef",(0xf5)) .. mw2zn("DcXYGtWfWWDzRR",(0xf5)) .. mw2zn("eAtqXtzGWWzWXR",(0xf5)) .. mw2zn("VAXYAttRqXeYWD",(0xf5))),(mw2zn("WfRDzVtDGcWAWA",(0xc1)) .. mw2zn("WGqGGRGfcfccGV",(0xc1)) .. mw2zn("ffzfXRfGcfXAqV",(0xc1)) .. mw2zn("YfqGARDRGsYGes",(0xc1))),(mw2zn("GqzbzzWteGsDAV",(0x52))),(awi("VqVfVAAYsVARss",(0xae))),(mw2zn("WDYAbAtA",(0x71)) .. mw2zn("YDzAfcqV",(0x71)) .. mw2zn("YRXAfcAc",(0x71)) .. mw2zn("YRVctcVc",(0x71))),(awi("sqAbczcccYRRDDcs",(0x86))),(awi("zbzcbAqtqXqeXVYRVRYW",(0xd7))),(mw2zn("VDqeRbGsbDzWYeDssDcteXescDGefq",(0x2c))),(awi("GtfeGXfWcceteseGtAfVbtbfXVWD",(0xb)) .. awi("fzfeGWtbfGRbeGeczzWfeWGAXXXe",(0xb))),(awi("fbfRXfefbzYb",(0x67))),(mw2zn("btAzDXVX",(0xbe))),(zoY("zeqzXXWfYsYA",(0x14))),(zoY("eRWVWRzz",(0x56))),(br0fq("AqGctGcXfXtD",(0x87))),(br0fq("VcYYYcYW",(0xd3))),(WOio("fRYtbtzVXAqcXf",(0xee)) .. WOio("ctXAtfqbqtWYtA",(0xee)) .. WOio("AbeWbGXAzXbAWY",(0xee))),(awi("sesqqRXzAccsRzsV",(0xa0)) .. awi("YsVXsVsVAzAAsAYY",(0xa0)) .. awi("YRszssAAVGqXRYRs",(0xa0))),(V8f("bVtttWtVbz",(0x74)) .. V8f("eRbGGDtVbW",(0x74)) .. V8f("tbteeeeqeG",(0x74)) .. V8f("eXbGGDtcWz",(0x74)) .. V8f("tctbtftD",(0x74))),(mw2zn("zAqXAsefct",(0x5b)) .. mw2zn("GRseYsefVt",(0x5b)) .. mw2zn("YfYXcVzGGW",(0x5b)) .. mw2zn("tDseYsqfcW",(0x5b)) .. mw2zn("DXRscGDz",(0x5b))),(zoY("AVsWVbsDVYVVVsseVY",(0x81)) .. zoY("sfAbVtsfsRVAVGVt",(0x81))),(br0fq("VGYcYfVXVestsVVRVAcX",(0xd7)) .. br0fq("qbYeYzVqAcVGsVsWsfsq",(0xd7))),(mw2zn("cW",(0x5e))),(WOio("VfAAcWDsReGVfGGXee",(0x16)) .. WOio("cVsRcqDADAGAfsfb",(0x16))),(V8f("WVWRWszszfbYqY",(0x45)) .. V8f("WXefWVWYXWzzbe",(0x45)) .. V8f("efzWzWbbbYqG",(0x45))),(awi("ff",(0x3b))),(br0fq("YfYtqAYzYcVqVDYGsz",(0xcc)) .. br0fq("qRVWqqYtYWVVVYVf",(0xcc))),(awi("XbVzVXYDVssRsRAYAfsf",(0xa5)) .. awi("YzqGYGYDVAYWsccWcVRs",(0xa5))),(br0fq("XD",(0x8c))),(br0fq("fqbRWfGVXV",(0xca)) .. br0fq("WqfcWbztGf",(0xca)) .. br0fq("eXWzGWztzR",(0xca)) .. br0fq("fqztXzGXXs",(0xca)) .. br0fq("eR",(0xca))),(mw2zn("GzqsRVtbqzzsDsqbbteG",(0xf4)) .. mw2zn("bRAssXcetGWDcXAeeD",(0xf4))),(awi("GVXtXfqVzD",(0xfb)) .. awi("WtteqzqVzf",(0xfb)) .. awi("ecteXzXfXD",(0xfb)) .. awi("XzXsXGqc",(0xfb))),(V8f("ebbfYYWGzezYYW",(0x45)) .. V8f("qsWYWRzDXDVRzA",(0x45)) .. V8f("WXWGzszDYt",(0x45))),(mw2zn("tscVVstsbscseVfsYA",(0xa0)) .. mw2zn("AsfsWsGVVsXVVAes",(0xa0))),(V8f("fcGGGGeeebzRebeRWqztzbqY",(0x4e))),(WOio("eG",(0xc5))),(mw2zn("GtzAVXGGXXzV",(0x49))),(awi("cWADcXAX",(0x9e))),(WOio("GfcDXetcXcqXWttbztbsWzzb",(0xdc))),(WOio("zzzcRDDRDzfqGs",(0xdb))),(V8f("AzAqcVDW",(0xd4)) .. V8f("sccXcAcc",(0xd4)) .. V8f("scRzcscG",(0xd4)) .. V8f("AVcXAccX",(0xd4)) .. V8f("cG",(0xd4))),(br0fq("fVcAccGeDDDVDG",(0x26))),(mw2zn("tYWtXARXcD",(0x36))),(mw2zn("XtWGYDYYXeWsVsRXzXsRbVbeseRRbD",(0x3c))),(br0fq("qXXRXfqRqDYWYY",(0x85))),(zoY("stDARRDXDGDt",(0x9d)) .. zoY("AzRcDsDDfXRY",(0x9d)) .. zoY("ADRDDDDfDz",(0x9d))),(br0fq("WAGRGDzzeGeAWe",(0x68))),(V8f("DADDfWeR",(0x9a))),(zoY("WbYDqcWYYstDXzWtefXbWcWWbftVtY",(0x98))),(br0fq("VDVbVqsbsXsAsG",(0xad))),(br0fq("sVVAVbVDsXAt",(0xe6)) .. br0fq("VsYcVGsXAcVG",(0xe6)) .. br0fq("YcYDszsWss",(0xe6))),(br0fq("AWYbYXAcsYsWss",(0xe0))),(awi("cWcVcfAc",(0x9f))),(zoY("WbYDqcWYYstDXWetzXXVzsetbtWRet",(0x18))),(WOio("WszYRqDqGXGRVGVW",(0xe5))),(awi("RGfYDDfVGYtzettftb",(0x45)) .. awi("DVfzfqtttqebGReq",(0x45))),(V8f("VsVGAecXAWcWDz",(0xda))),(zoY("fqDbfY",(0x2c))),(awi("XezfVDzfXRAcqWqARzYfYYDf",(0xff))),(br0fq("AfsAsfsX",(0xf6))),(WOio("XfeDzeqczcRXVeftDGAscesV",(0x3c))),(V8f("cecVcGRARDRGDAff",(0xe6))),(mw2zn("RXVXXYAX",(0x7f)) .. mw2zn("bbsbzYeq",(0x7f)) .. mw2zn("bbcYbYDq",(0x7f)) .. mw2zn("YXsbWqYq",(0x7f)) .. mw2zn("Dq",(0x7f))),(mw2zn("ezWXbXzsAccDYGfzbWcbDX",(0xe))),(mw2zn("eVXVGzteXfAAsADXbXeWRfRR",(0xbd))),(WOio("VVAAAYcXXbXcqfqe",(0x46))),(awi("stsGAccVcqAR",(0x9d)) .. awi("AeVsAzADRXcc",(0x9d)) .. awi("scAqAsRzRs",(0x9d))),(br0fq("sXqYqVAeYGVcsWVqVDsX",(0xd3))),(br0fq("DGeVWbGWWWztGRzszzetzGbbeDYDXA",(0xc3))),(awi("tttseWeYWbzWzDzz",(0xe8))),(awi("ccRVRqcR",(0x8d)) .. awi("RzcsRbDz",(0x8d)) .. awi("RzAcRXRG",(0x8d)) .. awi("cqcsDzDs",(0x8d)) .. awi("RG",(0x8d))),(V8f("szqYYWAR",(0xa)) .. V8f("qRYVYbVX",(0xa)) .. V8f("YVsXYsVD",(0xa)) .. V8f("YbqRVqYR",(0xa))),(WOio("eqbXbszzYztDXseDtGqGGYDR",(0xf4))),(V8f("tetVtAeAeRccDcVtWz",(0x8f))),(mw2zn("feGVDeGsbeesftcsDW",(0x8)) .. mw2zn("fsceDsGtWsAtDAce",(0x8))),(zoY("DqGDfGfVfzfY",(0x34)) .. zoY("GeGtGRfGDAft",(0x34)) .. zoY("fzGtGRfG",(0x34))),(br0fq("csstAqAXAWAVDVcbRbcz",(0xf9))),(br0fq("zD",(0x6a))),(zoY("WqebeftYte",(0xc4)) .. zoY("eYeteAtftR",(0xc4)) .. zoY("WYtXteests",(0xc4)) .. zoY("ezeb",(0xc4))),(awi("bzbAXfzD",(0xfc)) .. awi("bebfXbqq",(0xfc)) .. awi("bXzcXqqD",(0xfc)) .. awi("bbXcXzYW",(0xfc))),(awi("qYXAqfbfVWVRVDstAAVX",(0xb6))),(V8f("zD",(0x89))),(V8f("WeXtGRWGzqezYsbGWbqzqezDYcYcbf",(0xc2))),(awi("scAbADcWcGRVDeDqfqft",(0x3b))),(WOio("beqzVsVt",(0xdf)) .. WOio("YAqXsVsV",(0xdf)) .. WOio("YqqWAAsV",(0xdf)) .. WOio("YRYbsVVc",(0xdf)) .. WOio("Yq",(0xdf))),(mw2zn("cVXXGfXAYbGtfAAqDeXfRYqWzf",(0xe5))),(mw2zn("YtAAcRsscXARsbzYWVtqXsbcbttc",(0x7a))),(mw2zn("XtXqszbsXY",(0xcc)) .. mw2zn("teRRsVqbGe",(0xcc)) .. mw2zn("ttRRXszbYe",(0xcc)) .. mw2zn("ttRRsVAXzt",(0xcc))),(V8f("AtsVcWcYcVcRcGDefc",(0xbb)) .. V8f("AYARcsAGcsccfzDs",(0xbb))),(zoY("tRzfzeteWYXfbVXeqXbYXXXD",(0xd7))),(WOio("csGtsARfAbAtfAbYXX",(0xa1)) .. WOio("cXGfVDRRsqAzYXRb",(0xa1))),(WOio("XbfYYVYWfcGDGb",(0xe0)) .. WOio("WWzXDVRGfRGDGe",(0xe0)) .. WOio("WWzXDbDcfffe",(0xe0))),(br0fq("DGDeRcDbDRfY",(0x2d)) .. br0fq("DtRWDqDRGWDq",(0x2d)) .. br0fq("RWRbDADsft",(0x2d))),(WOio("qXqGYbXzscVY",(0xcb)) .. WOio("XXYeqtqesDAD",(0xcb)) .. WOio("bqqVqRYbsq",(0xcb))),(V8f("tqtYtctfWtzA",(0x6c)) .. V8f("GXeDezeseeWc",(0x6c)) .. V8f("tceteDezeD",(0x6c))),(zoY("sWcVczsbAR",(0x96)) .. zoY("cecGAeAAAX",(0x96)) .. zoY("cfVqAccXAX",(0x96)) .. zoY("AbAV",(0x96))),(WOio("GzcAARetXfqAWAXbtqbeeeWq",(0xd7))),(V8f("GYeYcRXG",(0x53)) .. V8f("qtqYYWYt",(0x53)) .. V8f("XDYzYfYX",(0x53)) .. V8f("qtqYqfYs",(0x53)) .. V8f("qtqYqfYs",(0x53))),(zoY("ctcAARcX",(0xd)) .. zoY("VccRcDAD",(0xd)) .. zoY("VYccVGAD",(0xd)) .. zoY("VDADcDcf",(0xd)) .. zoY("VY",(0xd))),(mw2zn("cXAzqfAGcVeYXzWtqRecVqqYcebfWV",(0xf3))),(WOio("sWDsRDcYGGVsRXAeVcfzYzXVAVfz",(0x78))),(zoY("VtWebtWbVGscVbVesfVc",(0x1b)) .. zoY("fWGtfRVDVAVYsVVesfsc",(0x1b))),(awi("WXzWztWq",(0x23)) .. awi("WDWzWfzD",(0x23)) .. awi("WDeXWGzs",(0x23)) .. awi("WtWzzDbz",(0x23)) .. awi("zs",(0x23))),(awi("RcDXDcDsDXGVtWtztqWtGczszfeb",(0x25))),(WOio("WstttAYfzbztsbRzRY",(0x31)) .. WOio("WXtfeDYRtqzzsXDXRR",(0x31))),(mw2zn("DqcztsGY",(0x6c)) .. mw2zn("bRcVfXRt",(0x6c)) .. mw2zn("eRGsWXst",(0x6c)) .. mw2zn("bRcVWbXe",(0x6c)) .. mw2zn("bRcVWbXe",(0x6c))),(WOio("sVDVRtRGGG",(0x28)) .. WOio("AsDRRbRqGW",(0x28)) .. WOio("ssRsDGDeGY",(0x28)) .. WOio("ADDV",(0x28))),(V8f("GfeWtDtRWtWcWYXqWczqYt",(0x46))),(mw2zn("bVWRDcDffDsqzWRezXbqGqXt",(0x21))),(zoY("WtVeftRbqG",(0xcb)) .. zoY("bAXzXtqDYA",(0xcb)) .. zoY("bWXqbRqDqA",(0xcb)) .. zoY("XqbGXtqDqA",(0xcb))),(V8f("XqXAXDqGVs",(0x1d)) .. V8f("XcqeXsYzYV",(0x1d)) .. V8f("XfXbXfqtVV",(0x1d)) .. V8f("qGYb",(0x1d))),(WOio("XzYeVfcscRcfAbRzRtGWfARztYeR",(0xe1))),(zoY("AtVAsRVX",(0x5)) .. zoY("scVRVDsD",(0x5)) .. zoY("sYVccGsD",(0x5)) .. zoY("sDsDVDVf",(0x5)) .. zoY("sY",(0x5))),(br0fq("AAYRYDAVsGsYAzsAAcAccsfWcqcs",(0xe8))),(br0fq("czebee",(0x94))),(WOio("btsAsbse",(0xe6))),(V8f("sRAzcRcVcYcDGqstVfqAAVAVYc",(0x95))),(br0fq("tftqeteeeqec",(0x2e))),(zoY("qtbAXRbXbG",(0x65)) .. zoY("XebfXVbRbW",(0x65)) .. zoY("qeXcbzXcbY",(0x65)) .. zoY("XXbA",(0x65))),(V8f("sDARAbDqADcVGW",(0xc4))),(awi("VGsVVGAzcbcfsX",(0xa5))),(zoY("qVRsDYszRDReWXtAeRtbtRzf",(0x3e))),(zoY("RfDqRVDefffc",(0x89))),(V8f("qWqqqsYcsX",(0x11)) .. V8f("qYqDqXYGVb",(0x11)) .. V8f("qAqtqAqRsb",(0x11)) .. V8f("YcVt",(0x11))),(mw2zn("RVAzVczYfDtqtR",(0xd7))),(zoY("esWfzVWVWVWW",(0xd5))),(br0fq("cRGXteRGGGtDYsXXXDqzcqVfYGVWVX",(0xa0))),(zoY("VWsesXceAAAYAb",(0xab))),(mw2zn("bcYfsXcsYGce",(0x6b)) .. mw2zn("zADDeXfVqfVW",(0x6b)) .. mw2zn("cfWXAVtfqW",(0x6b))),(mw2zn("WXDeXRzcDbVtbG",(0x94))),(WOio("XVYqsVVbGDsDAWDXRR",(0xe1))),(V8f("XWXtWRqAqAzD",(0xd3)) .. V8f("cYfsAbcqAsfe",(0xd3)) .. V8f("AVAWcqAARb",(0xd3))),(awi("zzzRbXbAXsqeXD",(0xbe))),(V8f("GAGfteezWD",(0x79)) .. V8f("GGtXGDeYeR",(0x79)) .. V8f("tWGVtWtbWR",(0x79)) .. V8f("ezeV",(0x79))),(WOio("DzGetfWzWszXWf",(0x61))),(WOio("bbVqVYcXfRGbDzDeGsfXeG",(0xf2))),(awi("RWRbDqReWqzVqRzfbfVc",(0x54)) .. awi("cRDWRffAftDzceGGtG",(0x54))),(zoY("WtzYRfDYRVRXRW",(0x7c))),(zoY("DbfqGtee",(0x3b)) .. zoY("fGftfets",(0x3b)) .. zoY("fzfYDzts",(0x3b)) .. zoY("fsGefeeA",(0x3b)) .. zoY("fz",(0x3b))),(br0fq("tzDXDqtcfXGsGq",(0x41))),(mw2zn("qDfscXYtDDfcGeDeDDAVDXGtWf",(0x94))),(V8f("tqtWetztDYDXcefGfGRW",(0x4e))),(WOio("sfsRstAzAAbsXRqG",(0x38))),(mw2zn("DDezXcWz",(0xf9)) .. mw2zn("XRtWzcst",(0xf9)) .. mw2zn("XRWebcXt",(0xf9)) .. mw2zn("qDtWWAGt",(0xf9)) .. mw2zn("Xt",(0xf9))),(zoY("DWGVGzRfGtfbez",(0x36))),(zoY("fWRqDRRR",(0x25))),(zoY("DRVXVzRGsesXqqqAYDYXzqXc",(0xe4)) .. zoY("XeXtbAbfbRtXqtYzYDYDYz",(0xe4))),(mw2zn("eRsVebXetRVVbbRe",(0x7c))),(V8f("zGbWXbqf",(0x38)) .. V8f("zYXeXqXY",(0x38)) .. V8f("zYXGXXXc",(0x38)) .. V8f("bbXebYXe",(0x38)) .. V8f("Xc",(0x38))),(V8f("tbeztczDebeGXs",(0x5d))),(br0fq("tADfGYGezXeG",(0x4a)) .. br0fq("fsGWGbGVGfbY",(0x4a)) .. br0fq("tRfYGYGsGD",(0x4a))),(zoY("zfqYYDWsYzYYVqAVRDDfDqReDD",(0x93))),(br0fq("sVstsAssAtAXAfAGcbcs",(0xb8))),(br0fq("VtYWqRYXYDVV",(0xce)) .. br0fq("YeqzYYYDszYY",(0xce)) .. br0fq("qzqXYcYAVe",(0xce))),(V8f("czRWcAfRRzRftV",(0xae))),(awi("GstYtAtAWeWttW",(0x37))),(mw2zn("bebsXefcYXRsGtRsfWqbsRDefDVbfs",(0x98))),(WOio("DeDsGYGfGeVb",(0xfd))),(zoY("GRRfDVRs",(0xa7)) .. zoY("RYRVRsDe",(0xa7)) .. zoY("RcRGGcDe",(0xa7)) .. zoY("ReDsRsRW",(0xa7)) .. zoY("Rc",(0xa7))),(V8f("qYYqqfAtYYVWcR",(0xfa))),(zoY("AXsRVXVeRAAbVXVGcc",(0x3))),(V8f("Wfbett",(0x12))),(br0fq("qbXtXbbc",(0xac))),(WOio("etXGYzzXYDtYGsGeGsfDeeeAzbWtzq",(0xfa))),(WOio("feVDVYAfAecb",(0x2d))),(br0fq("VfVtYAVzVc",(0xdc)) .. br0fq("YDVbYqVAst",(0xdc)) .. br0fq("VDYeYcYDsz",(0xdc)) .. br0fq("YsVt",(0xdc))),(WOio("RbtReXeqWqWtXX",(0x6c))),(zoY("WetztXtYteettVzWWf",(0x45))),(br0fq("zDYqVWXtVtVfGqDzDAfYGWfV",(0x21))),(br0fq("zeWWzzzbzszf",(0x51))),(V8f("qAqWYRVeVWVqVssccX",(0xf1)) .. V8f("YeYqVzYsVzVXADAz",(0xf1))),(V8f("RzDWRAGRDzDfeV",(0x9e))),(awi("fGfsGVtsebGX",(0x4f))),(V8f("eYWqWeWcWAzYbzbYYbeetGfcWsWsGR",(0x14))),(V8f("bXbRbfXfqeqYYc",(0x59))),(zoY("ctcAARcX",(0x8d)) .. zoY("VccRcDAD",(0x8d)) .. zoY("VYccVGAD",(0x8d)) .. zoY("VDADcDcf",(0x8d)) .. zoY("VY",(0x8d))),(zoY("sRAfAesRAqAAAe",(0x8f))),(zoY("WVtYtetceqzzzzzAzD",(0x47))),(WOio("qeRVRWVqfRGV",(0x69)) .. WOio("DceststczcWD",(0x69)) .. WOio("fDXRWstczczR",(0x69)) .. WOio("fXeztRts",(0x69))),(zoY("cWAXAtAecAcYcb",(0xb3))),(zoY("AWVVsAVcVDVW",(0x6)) .. zoY("sessVGVzcYsX",(0x6)) .. zoY("sGsGVcVtVe",(0x6))),(mw2zn("DtXzbzsYsXXqWb",(0xff))),(zoY("RWfVfRfffAfbeAXc",(0xb6)) .. zoY("DqfbfbGzfVffeDet",(0xb6))),(zoY("AqGGfXAeGcVGYGXVXVXDXGbz",(0x57))),(awi("sRAXAfczRtRsDzRG",(0x4c))),(br0fq("WzeXtGeV",(0x71)) .. br0fq("tReYefet",(0x71)) .. br0fq("eteqWRet",(0x71)) .. br0fq("tqtVefeD",(0x71)) .. br0fq("et",(0x71))),(awi("XzXbqRbAVzVVXf",(0xdb))),(zoY("sGcVcVcDcGAz",(0x10))),(zoY("eWbzXseXXYXcAzVbVtAAcGcecY",(0x1))),(br0fq("RzWRszYGfRGqGWGRte",(0x5))),(br0fq("DDRGRsDWDAfXfRDfGW",(0x2b)) .. br0fq("RcfeRXRGDefYfqfD",(0x2b))),(awi("RWRGDXfYfVfGtzfW",(0x57)) .. awi("RXDRDbGzfAftGceW",(0x57))),(WOio("XfqRsAVVcfcGDYDDDe",(0xe5))),(WOio("sG",(0x44))),(V8f("ztWVbWbYbVbRbGqeYc",(0x2b)) .. V8f("zYzRbszGbsbcYzqs",(0x2b))),(V8f("bsbYXqXGXcVR",(0x2a)) .. V8f("bqqtXXbfqqqs",(0x2a)) .. V8f("XXbfqqXY",(0x2a))),(zoY("cYVDcYcXcGAqcAAtcV",(0x8c))),(WOio("RV",(0xf8))),(mw2zn("XzbWeXXYqbYt",(0xe1))),(br0fq("tDGsGDGb",(0x55))),(awi("zfWRVqqWzbAWYWVAcDqRqGDA",(0x6))),(mw2zn("AYfbYsAGszqAzfXYDV",(0x43))),(mw2zn("qYYVbDWGszbY",(0x9d)) .. mw2zn("eqDcRDYfVWYb",(0x9d)) .. mw2zn("cVGDzffWsb",(0x9d))),(WOio("VqDcRcGf",(0x2e)) .. WOio("AGDXRGGR",(0x2e)) .. WOio("cqDzGVGV",(0x2e)) .. WOio("czDqDVGs",(0x2e))),(mw2zn("VzRWDbVbeYVX",(0x5f))),(br0fq("AG",(0xdc))),(mw2zn("XeGqeDVt",(0x5a)) .. mw2zn("DtfYYDzz",(0x5a)) .. mw2zn("DtRbtDGz",(0x5a)) .. mw2zn("fefYqRXz",(0x5a)) .. mw2zn("Gz",(0x5a))),(V8f("Dcfbftee",(0xa5)) .. V8f("DDftfAfV",(0xa5)) .. V8f("DsGzfVfe",(0xa5)) .. V8f("DADzfcDR",(0xa5))),(awi("scAfcfcVRtcq",(0x93))),(V8f("AG",(0x17))),(awi("GstAqWeWzXYfXAbXsVbAXfcq",(0x2a))),(awi("WAzzzRbeXeRtctecVV",(0xb5))),(awi("VsAesYAWcecDRARVcf",(0x8b)) .. awi("sWsDAtcARtRfcqDt",(0x8b))),(WOio("VWDGRYGA",(0x32)) .. WOio("AcDeRzGV",(0x32)) .. WOio("cWDYGbGR",(0x32)) .. WOio("cYDWDbGD",(0x32))),(awi("zfbYXzXGXcXe",(0xf8))),(zoY("eD",(0xe8))),(V8f("tfeWeXWYbe",(0x65)) .. V8f("ezeseeWczt",(0x65)) .. V8f("eqtReqeVbt",(0x65)) .. V8f("WYWR",(0x65))),(awi("DVfXfcGDGftXesGV",(0x41)) .. awi("DcGWfAtsttGqeeWV",(0x41))),(awi("DWDcfYGzfGfX",(0x64))),(V8f("fW",(0xe4))),(WOio("RRcDccecqWqX",(0xcd))),(mw2zn("cbstAGzV",(0x3))),(br0fq("qWscAYYX",(0x46)) .. br0fq("sesGeWfD",(0x46)) .. br0fq("fsfRfszs",(0x46)) .. br0fq("tYfffbGb",(0x46))),(mw2zn("VftVVARXVqXtRz",(0x7e))),(WOio("XDqYVXVb",(0xe3)) .. WOio("qqqesbsR",(0xe3)) .. WOio("qAqqAqsR",(0xe3)) .. WOio("qtYtsbVG",(0xe3)) .. WOio("qA",(0xe3))),(mw2zn("AbqcbGbYtszfet",(0xcb))),(zoY("RWeeecebeGXeWDtAeVtt",(0xbe))),(zoY("YVzsWYqz",(0xb6)) .. zoY("WszDDsGt",(0xb6)) .. zoY("GGGGffGb",(0xb6)) .. zoY("GDfRfbAY",(0xb6)) .. zoY("DVfRGf",(0xb6))),(awi("VYstsssfAccscfcA",(0x61))),(WOio("GWGqGqeXtX",(0x52)) .. WOio("RzGWGWeRtV",(0x52)) .. WOio("GzfYfstctD",(0x52)) .. WOio("RYGq",(0x52))),(WOio("fqfWGzzbtbtqzc",(0x4e))),(WOio("WbeDzWWWWYbXbbYDqeWWcDVsAG",(0x7b))),(V8f("eebGbGWW",(0xee)) .. V8f("VqAVXzXe",(0xee)) .. V8f("DXsYsbsD",(0xee)) .. V8f("VfVfsAcV",(0xee))),(mw2zn("VbsXAqYqRtDecWcW",(0xf))),(WOio("zGtXWzWAXtbGYfqqqt",(0x85)) .. WOio("tszzWYWsbcbDYVYY",(0x85))),(zoY("VActccGqRVDRDc",(0x1a))),(br0fq("eXGGtqtseVqWzXWzWzWG",(0x65))),(zoY("bRWGzRbYtVtR",(0xa9))),(awi("tXtttVGV",(0x4b))),(awi("bcbRVRXsbYAs",(0x35)) .. awi("WWzAVDXVXXAY",(0x35)) .. awi("zDzYVRXebzAY",(0x35))),(zoY("zW",(0xfd))),(zoY("VbcDAGcWADcYce",(0x94))),(WOio("XsbzYG",(0x79))),(WOio("cfct",(0x63))),(WOio("GcVcDVDbcq",(0x1f))),(awi("cqRfRV",(0x4f))),(zoY("RXRz",(0x4))),(zoY("zfzbzV",(0xef))),(zoY("zXzz",(0xfc))),(V8f("fGGYtcGfeDeszR",(0x6c))),(mw2zn("bbVeGsYsGYWXtDqcqeDzVGXD",(0x3c))),(WOio("bDezzsqYfW",(0x4a)) .. WOio("eVYRttWVse",(0x4a)) .. WOio("tqWDqctsfz",(0x4a)) .. WOio("btzAWq",(0x4a))),(WOio("zczWztzDXWXVqf",(0x87))),(V8f("cRRcscDfttAfGDGbRXWGeeDY",(0x39))),(awi("tztAeeWszXzqbqbRzD",(0x11))),(awi("XtXVXbYeqWYqqz",(0xe4))),(zoY("WVesezeqtseceX",(0x42))),(zoY("AYVWsVVRsYsecGcVcD",(0x86))),(WOio("VXAbDADYRbfqGb",(0x1d))),(V8f("bqXXWXqVVAzVYzAqbRcARWqtctscYA",(0x9a))),(zoY("AfsYssVRsYsDsG",(0xff))),(V8f("DAfWGqfstVtbWY",(0x81))),(awi("qXqfYbqeVesbsVVG",(0xbf))),(mw2zn("qszsfszVAsVc",(0xa0))),(br0fq("fYDtDADGDRfVzWtzfDfAGV",(0x30))),(awi("cqRqRADAfARV",(0x79))),(mw2zn("fzDfVDbVbYfWtWXVectYWXteVGts",(0xf3))),(mw2zn("bWWzXXzXXYbb",(0xff))),(V8f("GGGRettRtRzDqDeDWRzbXq",(0x4f))),(awi("tGWqWRtRzbbqbAXRXbbs",(0xfb))),(mw2zn("eYDVtceRRfzeXzsXtX",(0xce))),(zoY("WseRtDXeWYeVtbtbtRzcYRqV",(0xc1))),(awi("YqqDcARDRsDDfDRRARtftsGA",(0x50))),(V8f("fqttRzRtDbDtDttezeDGGbez",(0x92))),(awi("ssAzctAGReAV",(0x9f))),(mw2zn("DDcstXseXDbsbqqXcDzsbXqeqG",(0x44))),(V8f("DGGzGcGVeV",(0x8b)) .. V8f("fRfbGftGbD",(0x8b)) .. V8f("fXfXeqbqGc",(0x8b)) .. V8f("GcGVtR",(0x8b))),(zoY("GWDfDcRXDRRbRcGecRDAGGfYfs",(0xa4))),(awi("DzDffYDzAAGftAtqeqtA",(0x40))),(mw2zn("sGYqXezVVWGVWeGRqYsR",(0xb7))),(V8f("XtXqqWVYceYzYYsW",(0x12))),(WOio("zVtztDWbzfeDqzXzYsYD",(0x74))),(mw2zn("ADVsWbzzbsDscbAesG",(0x24))),(V8f("VcsfsARY",(0xeb)) .. V8f("VssVsVAb",(0xeb)) .. V8f("VAsfcsfD",(0xeb)) .. V8f("VAstsDsA",(0xeb))),(mw2zn("RRAXYAftGRRetqbGYbRDbWbcAW",(0x39))),(awi("YsVcsXVsXVAGAGcVRfAR",(0x92))),(V8f("WXzzzDzGXYqtVW",(0x30))),(zoY("zztWtqtVeYeWWczWzX",(0x46))),(zoY("GbRbRXRYRcGAcRDtfXGGGefzff",(0xa7))),(mw2zn("tbttefcGGGzsXAqARc",(0x71)) .. mw2zn("seYfbGVDDDGcfcXA",(0x71))),(V8f("bDbqXfbRqRVRccYYYcYcAY",(0x1))),(awi("RcRDDXRssGfRGqtDeXWeGV",(0x42))),(V8f("ADADARcbRDGWeRDffYtV",(0xa7))),(WOio("DbfAtAtRzeWX",(0x60)) .. WOio("fqfteqbceYWW",(0x60)) .. WOio("GffbeqtG",(0x60))),(V8f("GtfDteGDGDWfXfeXeDWtWYbR",(0x57))),(WOio("qGYRqqsWRfcWcGcfsAfbDzGGfYeYtV",(0xd0))),(zoY("WXtbtRWRzXzqzV",(0x4a))),(br0fq("WDezeXeVYebWWRWszY",(0x79))),(WOio("RetctszfWqqXqRXsYcYb",(0x6c))),(mw2zn("AXczctbffDbs",(0x82)) .. mw2zn("YXztGXsGtGYG",(0x82)) .. mw2zn("qzAebRGsWc",(0x82))),(awi("teGRfDtReAeftc",(0x39))),(awi("zRbGbcXGqGbfWfYVsWVDAcVz",(0xbc))),(zoY("XWYDqeqAYRqRqRsVDRADVzVeVbVeVG",(0x74))),(br0fq("cfAAscAYAqcARttsfcDWRXRsDqfW",(0x2))),(zoY("GGDtDXVDfsDXReRt",(0xa3)) .. zoY("DcszGsDfRqRqRARX",(0xa3))),(WOio("XDqXsWVVARcVsGGcDqGbfAeteX",(0xe5))),(WOio("fAGDfbfYXXWeWVWWWtXAbz",(0x49))),(V8f("VXVWsqsWsWRzGzcscWRXRtGz",(0xc2))),(awi("YRVGVcsGAGVfqfDtRbDYDzcf",(0x7c))),(zoY("YRbRbsYqzRXqqzqYqtqWYsYz",(0xea))),(V8f("DYfzfXeYbWGcteeteDezbV",(0x6c))),(awi("VYVWcGYfsfDAAYsWGqAWAWeb",(0xcc))),(br0fq("GXWWbzGGqDYetGYXbfWeXsYXztqsqt",(0xd5))),(V8f("cAReRcffDfDcfYtt",(0xa1))),(br0fq("RqcYAccscsRY",(0xf))),(awi("qVYAYcqszfVRsRsDAqcbAe",(0xa3))),(zoY("cAsVVbVtVVVb",(0x86))),(mw2zn("GzWqfDqtsYqARWXtAcfGbXDszGXe",(0xab))),(awi("bVbGbcqWXDbX",(0xf6))),(V8f("zqzzbYbzbzYbAbXbqzqcVD",(0x18))),(br0fq("XGXtbbXWXWqtVbqtqWYX",(0xa8))),(V8f("VtYGsqVGsqAeAcAGfW",(0xd3))),(zoY("VccfAcfGVXcAAAAWAfDssAVq",(0x92))),(WOio("ssDqRsVzDGGAettftRzeqVts",(0x28))),(awi("fefffRfW",(0x67)) .. awi("fsDGfAGs",(0x67)) .. awi("fsDefcGX",(0x67)) .. awi("DRDGGsGG",(0x67)) .. awi("GX",(0x67))),(zoY("eWzVWcWWzeWWzAtfWqzeztXfXWXAXz",(0x4e))),(mw2zn("RVAbeYeAcesbRAzRXeqseGqe",(0xab))),(WOio("RtfttVtY",(0x60)) .. WOio("GcfqeseG",(0x60)) .. WOio("GYfeWceG",(0x60)) .. WOio("GDGYestR",(0x60)) .. WOio("GY",(0x60))),(WOio("XzYeYqVGVVszAYVzDYDVfDGzfcectf",(0xd1))),(awi("WfzVbXbbXqzD",(0xa))),(zoY("DGfffcfbfYAzDqebeqeceXeqtc",(0x35))),(V8f("AbARAsRs",(0xda)) .. V8f("AVcsGYAR",(0xda)) .. V8f("fssfcWAA",(0xda)) .. V8f("AVAbAbDX",(0xda)) .. V8f("czct",(0xda))),(awi("zbbzbGXRXAXt",(0xf9)) .. awi("bXWDbYXeqsXG",(0xf9)) .. awi("zGbAbDqYqD",(0xf9))),(V8f("ffGYGztYGDtWtGzGeYeGzbWczqbsbz",(0x43))),(br0fq("qWzfzDbsbVqtXDXDctsWYeqcqc",(0xa4))),(zoY("zezYzDzYzDYztWWWWXWA",(0x4d))),(br0fq("VbqYYsRtsRYYVzszVcsA",(0xcd))),(br0fq("RzcbcRtqfVRGRGDX",(0x13))),(awi("cecXcGAcVeDffqfXGYDb",(0x69))),(WOio("tDXDXDbszXbsVsVcVt",(0xa9))),(zoY("AVVYVsVV",(0x7)) .. zoY("VYVXVGVA",(0x7)) .. zoY("RfAqVsVc",(0x7)) .. zoY("sDVWVYVc",(0x7))),(WOio("seAqDRDDRAGVffezbGztzAWYXq",(0x1b))),(awi("fDGGtsGDRRWzWzWRbWWt",(0x1e))),(br0fq("bWWRWGWzWDWGWD",(0x84))),(WOio("WYzVWqXWbzXtqzqtse",(0x8e))),(br0fq("XWbWbsXsXYqtAAVqqeqDYDYXVb",(0xa8))),(mw2zn("YXWGbRDV",(0x62)) .. mw2zn("ttWGDDAV",(0x62)) .. mw2zn("WtWGfGsG",(0x62)) .. mw2zn("feRGYRYc",(0x62)) .. mw2zn("Yc",(0x62))),(mw2zn("cbefsqqteVDesfXXRRWqcD",(0x47))),(mw2zn("RWWXWYcAYGWDtGYteWYbWX",(0xee))),(WOio("bbqzsqRqsAADRRRqRsGD",(0xe5))),(br0fq("WzGGteeetftfezWY",(0x65)) .. br0fq("GcbfWAtXeeWeesWV",(0x65))),(mw2zn("beDYbDbzsVbDteWAAecqsRVt",(0x2a))),(zoY("sectcVcAGtsfAecffbVVRDDYDsDcDq",(0x90))),(WOio("eRzRWbXXXzzAXsYWsqVz",(0x97))),(zoY("ccsbVesc",(0x82)) .. zoY("sbstDWAt",(0x82)) .. zoY("sqDXAqVY",(0x82)) .. zoY("sDDXAeVA",(0x82)) .. zoY("ss",(0x82))),(WOio("eqXWXAYe",(0xae)) .. WOio("WDXbbcqs",(0xae)) .. WOio("WeXzYsqs",(0xae)) .. WOio("WcbXbcYA",(0xae)) .. WOio("We",(0xae))),(br0fq("WtzWWcWRbezVzRYtbRbcXWqVqtYtYz",(0x8e))),(awi("zczqWYbqXbXVbX",(0xff))),(zoY("cRVqsbsYRtVscXAtcA",(0x88))),(zoY("DtfRGqGDfDAsRGGtfReRebez",(0x32))),(mw2zn("fztDAqDtXAqqzczsVzfDDqcebceXVD",(0x16))),(zoY("XDqRqbYbqDqfst",(0x76))),(WOio("GYGDGceWeVtYzqzfXV",(0x4d)) .. WOio("ReRcGGeetztXztWG",(0x4d))),(awi("eGWqzAzqXtXcXfzfYqYfYssWsYsbAA",(0xbf))),(br0fq("tDGsfAGqGXtstGXVzAWeebeVWXze",(0x51))),(mw2zn("GsAARcqA",(0x1)) .. mw2zn("fDAADARA",(0x1)) .. mw2zn("RRqVGGWV",(0x1)) .. mw2zn("cDeAfczV",(0x1))),(V8f("zRzsbDbsbsYAAAXDqzYeVXVVAb",(0x4))),(V8f("tYtbeVebebbXYXzYzVbsqf",(0x47))),(V8f("YtqDVeYDYDAfDfAbsDctAcDf",(0xd7))),(V8f("WGWRbtzRzRqDsDbcqYqbYVsD",(0x18))),(zoY("YbYbYeYfzbXfYcYGYVqAYeVc",(0xee))),(mw2zn("sGbDscAcYzeXVzVeqGDRzs",(0x82))),(WOio("qtXeYY",(0xc4))),(br0fq("RfcAcfcX",(0x16))),(zoY("qfXVXVXYXGbttAqzbe",(0x60)) .. zoY("bAXtXAezYqXGXGbfXt",(0x60))),(mw2zn("stqYRDAe",(0x7a)) .. mw2zn("btcqqGVY",(0x7a)) .. mw2zn("eXAqbRez",(0x7a)) .. mw2zn("DeVYXDRe",(0x7a)) .. mw2zn("WRDz",(0x7a))),(awi("XezsefqRVqVVVGstVq",(0xc3)) .. awi("qtXfYzYsXqzsVfsbAA",(0xc3))),(awi("RecDRsRDDbfeDsAfetebeWefWbWqtf",(0x2a))),(zoY("RWfWGWeqXAWbttebef",(0xbb))),(zoY("zYtztstAeWeetG",(0xc5))),(zoY("WbzqWGzezczWzfqDteWqzqWtbAXf",(0xcd))),(br0fq("WYtGtzezeteqqsbRWfWqzRWfzG",(0x67))),(V8f("zXbsqbsVbRXeXfqcqsYDYXYDVzce",(0xfa))),(WOio("fffGGAtVtAetzRWYbfXD",(0x4f)) .. WOio("VzRXfAeXtAtRWeWebVXA",(0x4f))),(awi("AAAfcRcRRcRAfscR",(0x7c)) .. awi("ctcYczRYDVAfsWfW",(0x7c))),(awi("sWAsAXsY",(0xae))),(V8f("qVYRVeVfVVsRcYfcAtcVDf",(0xd8))),(zoY("XVYcYcqsWf",(0x71)) .. zoY("XRqXqeYVYA",(0x71)) .. zoY("qszYXtYbqG",(0x71)) .. zoY("YqYWqq",(0x71))),(WOio("cRAsAccYDcDX",(0xa))),(zoY("sscYcfcW",(0x10)) .. zoY("cWcAczcf",(0x10)) .. zoY("cscYAWGz",(0x10)) .. zoY("sscDcGAY",(0x10)) .. zoY("czAc",(0x10))),(mw2zn("qszVWsXA",(0xa0)) .. mw2zn("XAeDfseV",(0xa0)) .. mw2zn("WVzVVsts",(0xa0)) .. mw2zn("XVbsGVRs",(0xa0))),(mw2zn("WetXDssRzebY",(0x6c)) .. mw2zn("XtDXessfWXAb",(0x6c)) .. mw2zn("RbesGRceRb",(0x6c))),(WOio("YDXsbeYAqzVfVb",(0xb4))),(br0fq("XVWYbzzczDbD",(0x97))),(V8f("VzVzsccqfAAXAzctcffq",(0xcb))),(zoY("ReGqfetfeWefeeeR",(0xbb))),(awi("cYccRVRVAfsqfcRD",(0x6f))),(br0fq("sGYDRfAeVsssszscAqAW",(0xe0))),(br0fq("zctGeYebWc",(0x78))),(br0fq("sqYeYzqGRRAcVbVqsY",(0xd4)) .. br0fq("qbqARWAzVYstVAsqVf",(0xd4))),(mw2zn("VXfDVWDcfz",(0x39)) .. mw2zn("VXbDetVGst",(0x39)) .. mw2zn("RXYGXqbcXt",(0x39)) .. mw2zn("ezecse",(0x39))),(WOio("RXfGtetVzRWVeGYGbbYq",(0x65))),(V8f("DGGztfbWGttcetetetbb",(0x6c))),(awi("VcsYszYGqtcRRYRARDfzDcGeDV",(0x6f))),(awi("cDcsRsDAfbcA",(0x7f))),(zoY("AfAAcWcqAtcqcf",(0x8d))),(mw2zn("GqDVfRcfqWfY",(0x5d))),(mw2zn("tbzqDAzRbtDtszsVbRDfbzsq",(0x3d))),(V8f("WGbzzcbVbVYRAcqtYbqYVqVWAX",(0x3))),(awi("eeWqWAzfWW",(0x2a))),(V8f("WzeDWqDWGYAztYeYcX",(0x5a))),(zoY("bRestWYqeReVYfebWzRzDARb",(0x2a))),(awi("qeYqqRVqVWqVbGAqctceRXcDAs",(0x92))),(zoY("YYbzbYbXbcXsbebAXYqRzRXbYYYD",(0xe1))),(V8f("XRqeqfYcYsVDVXVDVfRe",(0xea)) .. V8f("XcqzYbYtYDVDstsDcbff",(0xea))),(zoY("scAtcXcA",(0x91)) .. zoY("cGcscDcG",(0x91)) .. zoY("cDGYseAs",(0x91)) .. zoY("AAcWAqAX",(0x91))),(V8f("zDzqbAqV",(0x42))),(mw2zn("tWAXcYsscczDWDRXcWYXeX",(0xce))),(br0fq("YXXtXWbfAcVAqzqXYq",(0xb3)) .. br0fq("bzbsAeVWqqqGqsYXqD",(0xb3))),(mw2zn("VfebYRtWAAVz",(0x39))),(V8f("cVRRRbRRDcDffVtc",(0x9d))),(V8f("bXbbXzXRXVqRqRqDsD",(0x16)) .. V8f("zVbWbbXqqWVVcbqYYb",(0x16))),(mw2zn("bWcVXcWYAXWeRGAs",(0x53)) .. mw2zn("btfRbAGqfbWeqGGA",(0x53))),(V8f("tetDtcWzzf",(0x6d)) .. V8f("tAWbXDeeWq",(0x6d)) .. V8f("GctDtVeWWV",(0x6d)) .. V8f("eWWq",(0x6d))),(awi("zcbzbWbGXtXRbt",(0xfa))),(WOio("eeWeXzXAbfzXbXsAsRVA",(0x9c))),(WOio("WYWfWVXWbWbb",(0x8e))),(V8f("bDXRXGqYqzYRqGAb",(0xd))),(zoY("XzYGztbRqfqAqDqG",(0xf3))),(br0fq("qAbVssqRXbqbXfqqYeqD",(0xab))),(V8f("zfzzbWbqYf",(0x39))),(V8f("DRfeGzGttbeA",(0x8c)) .. V8f("DDfYfeGsWebR",(0x8c)) .. V8f("DXfYfWfReGbR",(0x8c))),(mw2zn("RzftGcYXYD",(0xa6)) .. mw2zn("VqGeXAsbzD",(0xa6)) .. mw2zn("DYzebsceqf",(0xa6)) .. mw2zn("WAfXsG",(0xa6))),(WOio("YGbXYfqsVGVs",(0xc5)) .. WOio("tDqbYqYtstVt",(0xc5)) .. WOio("tDqqqeYzstsV",(0xc5))),(awi("qYqzqGYzYAVYYGXbcqcAcVRbRARRcb",(0x84))),(zoY("tAWAzAWfqWqRbVXRbq",(0x57))),(V8f("cXcscfDqDcDcts",(0xaa))),(mw2zn("XYtDVXGczzDAcXfqXGbbXDezGcDW",(0x49))),(mw2zn("DsbeesfecsYW",(0xa8)) .. mw2zn("RsWezVXefcXX",(0xa8)) .. mw2zn("bVWetVWtRcXX",(0xa8))),(awi("ebebeAGs",(0x40)) .. awi("eeeYGbDY",(0x40)) .. awi("cReVWWWt",(0x40)) .. awi("tVtqezGc",(0x40)) .. awi("WteR",(0x40))),(awi("AXARADAz",(0xa6)) .. awi("YAXGADRY",(0xa6)) .. awi("AWAVcfcq",(0xa6)) .. awi("AcceVfYe",(0xa6)) .. awi("cRcA",(0xa6))),(V8f("zVbRqYscXfqbqWqXqGsD",(0x13))),(awi("qfqAXGzcsDsWsDADcDss",(0xa6))),(zoY("VfAscDAzccAtcscAfqVcAXRGDX",(0xf))),(zoY("zRtftReseYeD",(0x3f))),(mw2zn("bRzcXYtXXtWfGV",(0xc3))),(WOio("XVYRqAVWVRGRVYcYDcDRGfGR",(0xd5))),(mw2zn("VqAetAbXAfRcAYDRtYztfcsXAR",(0x56))),(awi("zAbGXzqYbc",(0x1))),(WOio("DRAVsbfqAqYW",(0xbd))),(WOio("YGbzYGYV",(0xbf))),(WOio("fbVtYRtfYfbAXVzRtRYDWXRV",(0xe5))),(WOio("YYYqbVWcAfsDVXAfAGRG",(0xc0))),(br0fq("bqzDbXYAbGzVbVzXbfbq",(0x87))),(WOio("XtWRetYAWWGfVfGtRRAzsssc",(0x39))),(mw2zn("fqcVWcfDqDbXzteqbX",(0xee))),(zoY("bzXtXtDDcssGseVWsA",(0x7b))),(WOio("fGYsqzzYYXbzXfzXtWYbWAfs",(0xec))),(br0fq("RYcfRqGcDRRtcbRqRVGzRRRfDGDs",(0x8))),(awi("ebeWWYWDtAzszGXXbDzXeAXzXGXA",(0xe2))),(awi("tGWVqVWVzzVbWDXYAeXebccD",(0x23))),(V8f("qzYXYtYAADVfAtAzcDGqRDDefq",(0xcd))),(awi("fqfbGsGGDRtctseqtRfzeRWVWz",(0x19))),(zoY("qsGDGXsGDzGYVqfeDs",(0x3e))),(mw2zn("fAtbAtAAWYtWfsYXRtWf",(0x85))),(br0fq("qDqbqRAeVtXGqeXfYXqD",(0xae))),(br0fq("fVXqbRGVzfqbtAbWXfesXWbs",(0xcd))),(mw2zn("YctRVeVWRqtAbsGDsttq",(0xad))),(WOio("WXtteqesqXqRYfqbsqVG",(0x92))),(zoY("zXXsXszcYYbcVbsYVY",(0x10))),(awi("XqqRXzWfqYYzqf",(0xce))),(br0fq("YzqAYWAYYfqeYz",(0xb4))),(WOio("cWRfRfDRVtsRfccXbbtzXRYe",(0x97))),(br0fq("RAReRsGfDtRzRReWGXDYftDzDY",(0xb))),(awi("XbXRXzqtbqWDYYVbYcXeVAsqse",(0xab))),(zoY("fGVzVGeXXDYeeWYebbtRqebR",(0x7b))),(WOio("YqYXbsWRcWsDVcAccGDcRz",(0xbf))),(br0fq("XGXqXfszqcbfXbXbXVqRqb",(0xa0))),(V8f("WGeGGzWfWstVzsbWeDVzqsWGVGAXbz",(0xcc))),(zoY("sXsfsAfYVsAVRRDADGDt",(0x96))),(WOio("DsDRDWXXWXzWzRWtXzbW",(0x56))),(V8f("WYeYfceGXzGfXRqVezYcqeWYVYsDzc",(0xd4))),(zoY("XsbAbqzzXcqbYfYbYeqGsc",(0x70))),(WOio("sYsqfVVcDXGVGttbeGzzzX",(0x20))),(WOio("fWYfYftRYtbRXVzqezYzzcfY",(0xe7))),(zoY("AscAcqRzAqAGcXADcecG",(0x8))),(V8f("zcbczDbGXzVqczVAVfAz",(0x10))),(WOio("XbztWRYfWfGAVVfzGfADVAsG",(0x35))),(awi("VzsWAbAAcVRtcGRYRDfzRAAzDRfVfz",(0x59))),(WOio("DfDDDeXbzYWVWVWVXAXXqDqzVDscVq",(0x57))),(awi("ccDztYfYffWzRsGzzDfDfYXs",(0x87))),(awi("XRXbqebRWfqYYzqf",(0xce))),(mw2zn("ctcWfYRARsDDDtAq",(0xd))),(WOio("zzYzXsXAWYtAqXDsGb",(0x18))),(zoY("bqqWqWYX",(0xf9))),(br0fq("teqYbsezYzXAWWVbXAWGsVsVzfAqYG",(0xe5))),(V8f("bRXzzeYYsXbbVsAfXAsRRqqR",(0xa4)) .. V8f("XGVbztYWsRbWAXAqXAAXRzqG",(0xa4)) .. V8f("XYVAWfsbAtbzAcsDXqstcsqf",(0xa4))),(WOio("YeXqqWqqDRAsVzAYAXscfR",(0xc2)) .. WOio("XRbWqRqRDRAAVGcYADRs",(0xc2))),(awi("zfWeYsVYseqq",(0xd2)) .. awi("qbbzWAVtVfVq",(0xd2)) .. awi("qXbqWAYVsqVq",(0xd2)) .. awi("VXVeVY",(0xd2))),(mw2zn("bVtYbVetRqtDttqDYzsAYW",(0x99)) .. mw2zn("WWRVeetqzDttRDszDcAt",(0x99))),(mw2zn("cVGtsqYGVbeDAzzcez",(0xc9)) .. mw2zn("feGqXGzXWDfzXVYt",(0xc9))),(zoY("AXVAVqAActcRAX",(0x8a))),(WOio("tYXsXc",(0xa9))),(zoY("eftGqstYzWXRXDXVXAYsXcbXXRbtXt",(0x58))),(V8f("RVDYDRfttR",(0xa9))),(mw2zn("qRfYRzVG",(0x35))),(zoY("tRzfWVzszcWR",(0x4f)) .. zoY("zGWGzDzetezc",(0x4f)) .. zoY("zeWszszWzY",(0x4f))),(awi("VGVAsAARAbcVsG",(0xa5))),(awi("YqYtqW",(0xe3))),(mw2zn("WffXeAfefqDGfzXsWGeXVAezGzRGYt",(0xaa))),(WOio("RGGXGWtztRWGzcezbtbDqVYA",(0x55))),(br0fq("eYtstztReb",(0x65)) .. br0fq("tqtDGGezes",(0x65)) .. br0fq("eqGAtbtqeR",(0x65)) .. br0fq("tWts",(0x65))),(zoY("sXcAcqcAAtARcX",(0x12))),(br0fq("YXqzXs",(0xbf))),(WOio("qXqRzWXbYesYVfczAeVARtRqfGfcGz",(0xbb))),(WOio("qbYWqVqzsV",(0xcb))),(V8f("XAXDYYVG",(0x15))),(br0fq("WqeReVeRWzWq",(0x78)) .. br0fq("tYtfqqbAeDWW",(0x78)) .. br0fq("eceVeAWAWWWe",(0x78))),(br0fq("qtzbbfbXXcAeVeXDqAqqqVYRYGYY",(0xa4))),(awi("fcGzffDq",(0x65)) .. awi("sYGsGVtb",(0x65)) .. awi("fcAtcsRz",(0x65)) .. awi("fAfXfftb",(0x65))),(V8f("sDXXXYXDsV",(0x1f)) .. V8f("sDXYXsYesz",(0x1f)) .. V8f("XVbAqAqqsY",(0x1f)) .. V8f("XVqWXfVDcs",(0x1f)) .. V8f("qY",(0x1f))),(V8f("zWzzzYzAbRqq",(0x40)) .. V8f("WebszGbXzDXY",(0x40)) .. V8f("zYzRbszGbs",(0x40))),(br0fq("RfceRecXRzRGRq",(0x17))),(br0fq("XcbszG",(0xa5))),(V8f("sYAcAzctctfbRXRcDAfYDDeWWfefes",(0x8d))),(awi("esWeeRzXeAbqbfbsqWqYqbXA",(0xef))),(WOio("RWfWebtWtD",(0x5e)) .. WOio("GcGWtsbDWe",(0x5e)) .. WOio("fYGbectbtR",(0x5e)) .. WOio("GXfstf",(0x5e))),(V8f("czcRReRsDsfG",(0xb3)) .. V8f("AGcqfGeYRcDt",(0xb3)) .. V8f("AfccRGRcDXfb",(0xb3))),(awi("tRtVtGWYWDWDzfeftWbRqqqeYGXY",(0xe8))),(br0fq("ResXAGAqcRtWfWcfRcRYRsDDftDV",(0x5))),(awi("tWtAtXfD",(0x4e)) .. awi("AfettGec",(0x4e)) .. awi("tWcYDtDA",(0x4e)) .. awi("teGRtXec",(0x4e))),(awi("efWqWets",(0x32)) .. awi("RAWRWczY",(0x32)) .. awi("efDzfRGq",(0x32)) .. awi("eDeVWezY",(0x32))),(br0fq("sDqfYbYfDWce",(0xda)) .. br0fq("YDYeYcRDctVc",(0xda)) .. br0fq("YDqsVzRDADVA",(0xda)) .. br0fq("YRYfYq",(0xda))),(V8f("qeqsYsVG",(0x13)) .. V8f("XDqWqGYV",(0x13)) .. V8f("XDqbsDRX",(0x13)) .. V8f("qGqcYXVb",(0x13)) .. V8f("qAYY",(0x13))),(V8f("qsYDVqYfVVsVsYRYGzcsAGRbcqff",(0xc2))),(br0fq("stYbqcqG",(0xd0)) .. br0fq("qWqAqXRz",(0xd0)) .. br0fq("AzAscfqG",(0xd0)) .. br0fq("qWYbYsYt",(0xd0))),(V8f("qDYXVsYRscsYcA",(0xee))),(WOio("bqqbVcVtGfcWAcDADAGeGXGYeztDYD",(0xe0))),(zoY("YAbAbDbDtqbebeYfYezYqt",(0xe5)) .. zoY("XDtGXVbebztzqbYWYtYV",(0xe5))),(V8f("csRWRcRzRYDqDqftGG",(0xa2))),(awi("GbtRtWeqWzWsWAWWbsbXbcXGbt",(0xfc))),(mw2zn("RRRGXzAY",(0x5d))),(mw2zn("GXWsVDetAbcsARGeGq",(0x7c))),(br0fq("VcVeYDVe",(0xdd)) .. br0fq("YbYYYqYD",(0xdd)) .. br0fq("ReAXYVYD",(0xdd)) .. br0fq("VtYDYGVG",(0xdd)) .. br0fq("YzYW",(0xdd))),(br0fq("VzYtYWYfYcVzsYsAsD",(0xd6))),(V8f("XGqYYYVD",(0x15)) .. V8f("XcqtqDYq",(0x15)) .. V8f("XcqWscRz",(0x15)) .. V8f("qDqsYzVW",(0x15)) .. V8f("qVYX",(0x15))),(WOio("GYRYRVGsfXeeeVtt",(0x33))),(zoY("cfVqsDVR",(0x3)) .. zoY("sVsRssVs",(0x3)) .. zoY("AbsRsGss",(0x3)) .. zoY("AqsWVWss",(0x3))),(WOio("fYDDGXDDfbtqeezzWfWX",(0x3d))),(zoY("eYWbXWXfXcbeXYbctRYfbzbWXtYWYb",(0xdc))),(br0fq("bXeqeRWqYAXsbz",(0x82)) .. br0fq("ebefYtXzWfzfWA",(0x82)) .. br0fq("WeqcbcWVzVzAzW",(0x82))),(awi("fefVfGtYezebWbWAec",(0x33))),(awi("cGccRWDAftftGeDecXGGesebzWtA",(0x35))),(WOio("RqfctXteWfWtWWXXbR",(0x61))),(WOio("XRYfsfsGVeGzVzDYRAGtftfqeDes",(0xde))),(awi("zWbtbGXYXzqVYsXX",(0xea))),(awi("WRzAbsXebDqWYzbG",(0xf0)) .. awi("zRbzzczzqtqbqDXs",(0xf0))),(WOio("DetztYtGWAztbzbeYVqc",(0x6f))),(awi("tttAebtfeceqfVzXzGXYbGXAqAqRqz",(0xe7))),(WOio("XRqXYYssRs",(0xd5)) .. WOio("XcYeYescRs",(0xd5)) .. WOio("XGYRqWVRVR",(0xd5)) .. WOio("zDXXqfsbVR",(0xd5)) .. WOio("qG",(0xd5))),(awi("bGXYXzYtqeYXqW",(0xe5))),(WOio("DbeRtszX",(0x72))),(awi("WcWszfbbWetbqXqXqcbA",(0xef))),(V8f("bAXWXcqcVX",(0x1d)) .. V8f("bGXVVbqVYA",(0x1d)) .. V8f("XeqXVtqtqq",(0x1d)) .. V8f("XbqVqDYA",(0x1d))),(br0fq("qf",(0xc4))),(awi("sVsGVzAGADRADWDsDsRG",(0x7e)) .. awi("AzsGAAADRzcGcbfbff",(0x7e))),(V8f("bs",(0x55))),(mw2zn("VRYGYzeY",(0x8d)) .. mw2zn("XGsfGzWX",(0x8d)) .. mw2zn("VRtGfWsb",(0x8d)) .. mw2zn("DDcfGzAq",(0x8d)) .. mw2zn("YGcztb",(0x8d))),(V8f("Xc",(0x45))),(br0fq("DsRcRYRARf",(0x2b)) .. br0fq("RfRVGtDtDz",(0x2b)) .. br0fq("cARtfRDDDX",(0x2b)) .. br0fq("RfRDDbRR",(0x2b))),(mw2zn("XX",(0x2f))),(zoY("ARsfVqVXscVAVbARVRAG",(0x1)) .. zoY("VGVzcsstVtVAVGVtst",(0x1))),(awi("Vq",(0xb4))),(awi("VsVYAbARczczAs",(0xa4)) .. awi("YfYzAzADcecVsR",(0xa4)) .. awi("AesDAVAcRe",(0xa4))),(zoY("XD",(0x6f))),(V8f("AzAccbRbDf",(0xc4)) .. V8f("AVceDDReDz",(0xc4)) .. V8f("AAcfDscscG",(0xc4)) .. V8f("ADReRqDz",(0xc4))),(zoY("tf",(0xd2))),(zoY("GfRRDtfc",(0x2a)) .. zoY("DDRbRfDq",(0x2a)) .. zoY("RqDXDYfc",(0x2a)) .. zoY("fXRbRRGf",(0x2a)) .. zoY("RGRtDt",(0x2a))),(awi("VD",(0xc0))),(mw2zn("VtcWGXXb",(0xce)) .. mw2zn("XzXzYXqq",(0xce)) .. mw2zn("VtRWqbDY",(0xce)) .. mw2zn("DeYzYXfX",(0xce)) .. mw2zn("cWzXbY",(0xce))),(V8f("Af",(0x4))),(awi("eGeDzAbWbsbszG",(0xe)) .. awi("ebtszsbzbYbfzW",(0xe)) .. awi("zYzzzfbeXY",(0xe))),(WOio("Xb",(0xe0))),(br0fq("tzfDGWGA",(0x53))),(mw2zn("zAYXeRRYsR",(0xb7))),(WOio("RzfetseA",(0x5d)) .. WOio("ftfseYWY",(0x5d)) .. WOio("GcGVtfeA",(0x5d)) .. WOio("DVfseXtG",(0x5d)) .. WOio("GWfDts",(0x5d))),(V8f("Rz",(0xdb))),(V8f("RqRGGcDGGefbfRGXtXeG",(0x83)) .. V8f("RcDGfbGefcGGeAGAtt",(0x83))),(V8f("sc",(0x3))),(br0fq("DsRcRYRARf",(0x2b)) .. br0fq("RfRVGtDtDz",(0x2b)) .. br0fq("cARtfRDDDX",(0x2b)) .. br0fq("RfRDDbRR",(0x2b))),(V8f("RW",(0xde))),(br0fq("qtXWbfXeXXqfqVstYtYz",(0xb2)) .. br0fq("bebYYzqbXRqfqDYbqR",(0xb2))),(zoY("sq",(0x17))),(mw2zn("cbtVsRceGq",(0x6c)) .. mw2zn("fbAsWGfeVX",(0x6c)) .. mw2zn("tXXsqGqtRb",(0x6c)) .. mw2zn("qVfDXeVX",(0x6c))),(mw2zn("sb",(0x5f))),(WOio("WseceYWRzfXGXD",(0x73)) .. WOio("zqeReXWDzGYzXt",(0x73)) .. WOio("eeeztWzDzs",(0x73))),(V8f("zV",(0x7d))),(V8f("ADcXcfRffV",(0xba)) .. V8f("cWccfYRcDD",(0xba)) .. V8f("cbRVfzRzRs",(0xba)) .. V8f("cYRcDtDD",(0xba))),(mw2zn("ee",(0x8b))),(zoY("sRAfcqcX",(0x99)) .. zoY("cGAqAVVV",(0x99)) .. zoY("AbcYcecX",(0x99)) .. zoY("VYAqAAAt",(0x99)) .. zoY("ADAWcq",(0x99))),(WOio("bY",(0xe1))),(zoY("cqctczcX",(0x8d))),(mw2zn("etVRGqWWsG",(0x55))),(zoY("bWYVYRYG",(0x74)) .. zoY("qeYtqWbW",(0x74)) .. zoY("YAqeYcYG",(0x74)) .. zoY("XsYtqtqA",(0x74)) .. zoY("YzYbYR",(0x74))),(WOio("Ws",(0x7f))),(V8f("DYDGfVGVeW",(0x90)) .. V8f("DRfXeeGXtY",(0x90)) .. V8f("DfGWtDfDGz",(0x90)) .. V8f("feGXGAtY",(0x90))),(V8f("eA",(0x84))),(WOio("WftWWRWXze",(0x7a)) .. WOio("estYeYzGzb",(0x7a)) .. WOio("tDeGezztWA",(0x7a)) .. WOio("estRzcWz",(0x7a))),(awi("Vb",(0xcb))),(br0fq("fzDXDeDbDV",(0x35)) .. br0fq("DVDWGADADD",(0x35)) .. br0fq("RbRAGqfYDG",(0x35)) .. br0fq("DVDYDfDq",(0x35))),(V8f("bs",(0x57))),(zoY("WbtWtXtc",(0x46))),(awi("fDGDDV",(0x66))),(awi("ARcbccccce",(0x9c)) .. awi("AYAfsWcfcR",(0x9c)) .. awi("AXAesqRqDt",(0x9c)) .. awi("cWAfcscR",(0x9c))),(awi("fV",(0x69))),(WOio("AGVXADAq",(0xf9)) .. WOio("VRVDczsc",(0xf9)) .. WOio("sYsRAAAq",(0xf9)) .. WOio("cbVDcecz",(0xf9)) .. WOio("sfVsAD",(0xf9))),(mw2zn("fV",(0xb2))),(br0fq("tWGbGtGzGYettAzWeWeX",(0x54)) .. br0fq("fzfseXtqGfettGeqtf",(0x54))),(mw2zn("AA",(0xd0))),(br0fq("XbbqbWbXbsqWXRVbqbqY",(0xa6)) .. br0fq("zXzcqYXVXtqWqeqVqt",(0xa6))),(br0fq("bV",(0x9c))),(V8f("qeVfbqbVbfVs",(0x2e)) .. V8f("zcqRsXbGXeqs",(0x2e)) .. V8f("zAqssXXYbsqs",(0x2e)) .. V8f("bAXfqV",(0x2e))),(zoY("feDRRWRqDsDYRXRWGc",(0x23))),(br0fq("fzRtDtDWRAfDfeDfftfsGsfcGG",(0x24))),(V8f("sWscczRc",(0xdd))),(awi("VAqXbtAq",(0x36)) .. awi("WYsqXbYf",(0x36)) .. awi("XYqtsDqR",(0x36)) .. awi("VGztXcAV",(0x36)) .. awi("zsXb",(0x36))),(mw2zn("sXcsYGce",(0x6b)) .. mw2zn("ebAVeGtW",(0x6b)) .. mw2zn("ebVcqGRW",(0x6b)) .. mw2zn("WXAVtfqW",(0x6b)) .. mw2zn("RW",(0x6b))),(mw2zn("XeszqzYXzbeYVX",(0x5f))),(mw2zn("RAzcAsbsbsfc",(0x20))),(zoY("sXAeceAccfVfctAbDz",(0x93))),(V8f("WYzRbVzfYb",(0x41))),(br0fq("ARsVAtAfcXADcYRWtAfWDzDWDtDfDb",(0xfe))),(mw2zn("zbWRVecGsbzstYqRXeWRDbAs",(0x38))),(mw2zn("XVGeXsbz",(0x78))),(zoY("XYYVqcYXqtqVsGsX",(0x76))),(mw2zn("VttGbRXczVAXDeRWttGGRDqs",(0xb2))),(mw2zn("qXYeAGes",(0xe3)) .. mw2zn("XbWWqGXc",(0xe3)) .. mw2zn("XYetDGtA",(0xe3)) .. mw2zn("qXWtAGzc",(0xe3)) .. mw2zn("qGXA",(0xe3))),(V8f("eWetWVbz",(0x68)) .. V8f("tszcWbWW",(0x68)) .. V8f("zsefecWG",(0x68)) .. V8f("eAecWtef",(0x68)) .. V8f("WbWR",(0x68))),(br0fq("VeqDqsYGYeVXADVWstsYAWAbAV",(0xcd))),(zoY("VeAVcbAAAfDVGVRXDDDqRGRGRD",(0x98))),(mw2zn("YDDGWfbetzczDzXXDXzYXX",(0xaf))),(br0fq("DbRXcsRYRYDXfRDVDADGfz",(0x1d))),(WOio("sb",(0x4d))),(V8f("bV",(0x7e))),(br0fq("Vs",(0xb8))),(mw2zn("tV",(0xb4))),(zoY("XY",(0xcd))),(WOio("Aq",(0x62))),(WOio("czDGscRYcVVb",(0x9d))),(mw2zn("sebfqGzYAGWRVYWtYDeqteeA",(0x7b))),(WOio("RXfRettAteWeWDXGtfqzYcqqVf",(0x5c))),(awi("qtXqqDbsztYDVYsGsYAWcWcbAc",(0x9f))),(awi("zXzfVDqVqGAsYXqtRbYtYtfW",(0xfe))),(zoY("cGVRVAVqVzAscGczGbVcAeAXAD",(0x88))),(V8f("RbRWRVfbWXfVfffqGftztzeeWA",(0x7b))),(zoY("cqDzfecRDWDt",(0xcf))),(WOio("RVeWeeeYYqeDbcbA",(0x68)) .. WOio("fGezXtztWqWRXsbc",(0x68))),(V8f("VYAesARf",(0xe8)) .. V8f("sqVccXGt",(0xe8)) .. V8f("AVfWscAc",(0xe8)) .. V8f("sYsDAbAt",(0xe8))),(WOio("GWAYcGeDbfqRWXbVtA",(0xd7))),(awi("cRtezzGGfAbfeRtWqR",(0x73)) .. awi("RbGczbtDesbfWctzqR",(0x73)) .. awi("GqGGzWfzGXbGeGGRqc",(0x73))),(awi("qeXYqfbAzeVqVRVDVV",(0xc2))),(br0fq("YbqcqVqAccsfYqVsYc",(0xc3))),(zoY("XsqqqDqDDfcssYsbVq",(0x79))),(awi("bXzcXWWfeXqAYtYeqR",(0xde))),(WOio("beqtsbVfcDAXAeDzVARYGGfDez",(0xe0))),(br0fq("ct",(0xdd))),(WOio("qebtYbqfsDVXVeczfAfYDGRDGz",(0xc0))),(V8f("bt",(0x86))),(br0fq("qWXXXzXGqqXAqfYbcDVVYVYfVR",(0xb1))),(awi("WR",(0xfe))),(awi("WDzGbszDtRXsqzYcYzYfVfstVY",(0xc3))),(zoY("sR",(0xaa))),(awi("XtqWqRqtWGYRVqsfsqAececzAA",(0xa0))),(mw2zn("Rb",(0x68))),(mw2zn("AGYeRzYqYzbsGctRDGDefzsXXb",(0x9e))),(WOio("YY",(0xb1))),(mw2zn("qeGsGebADXGsGeRVbetsVeYsWW",(0xe8))),(V8f("cGcDYbRbDbVR",(0x86))),(mw2zn("WtReqfGfbDbDXctctc",(0x81))),(zoY("VGcRcAcqczcsAGAzfbVzDeDARR",(0x10))),(br0fq("sfYYczVcsfstRbscAz",(0xe7))),(zoY("GcRqDbRVDzfDGcGbGe",(0x28))),(br0fq("tYfsfbGbeGGYtAGR",(0x49))),(V8f("fDGqGGGYGctAtAebzz",(0x6e))),(awi("VRsbsAAscbRqsGRcfzDsGzGzfz",(0x64))),(zoY("fXRtDfRWDXDzReGfGG",(0xa5))),(zoY("VfcWAAcbAqAA",(0xf)) .. zoY("ssAscscccqVD",(0xf)) .. zoY("ARcWcGcbcqAA",(0xf))),(V8f("DGfVGefsfDGRGRtqWX",(0x7c))),(awi("XVqVqtYtqb",(0xe6))),(zoY("qAqAYeYVYVYRYsqs",(0xed))),(zoY("bRYbszsAsqsA",(0xfc)) .. zoY("qDqXARsbsYVe",(0xfc)) .. zoY("XbqtVRVG",(0xfc))),(V8f("AeAAczAcAGcfcfRVfY",(0xba))),(awi("szAzscAcsG",(0xab))),(WOio("YbYsYcsYsRsWcbAcDf",(0xcf))),(br0fq("XtzRzVbfbqXeXD",(0x9c))),(zoY("GtRtDGRfRWRqRGRY",(0x22))),(awi("RRDAfsGefDtWezfG",(0x50)) .. awi("DRfzDcDztttbtDGs",(0x50))),(WOio("cYcRcbDWDGfGGzfqeD",(0x12))),(br0fq("AbstVRAWsAAXce",(0xf0))),(mw2zn("qDGeWXcAVtbbtcVfsXzVzGYt",(0xab))),(WOio("DsfXtceWeXWDXDXYbs",(0x65))),(zoY("AYstVYVYRVAYVDcfAV",(0x4))),(WOio("RYfDtctWtVzYWqbfbV",(0x5d)) .. WOio("GeDctGteezzXWtXG",(0x5d))),(V8f("qeYcYbAVYVVzcD",(0xf9))),(V8f("cRDqRGtzWRfGGXfDtXtAtAeVze",(0x74))),(V8f("VfsYAtsVsRAcAccXDb",(0xcd))),(mw2zn("tceDzRADbAbestRWYWXXtbDYYX",(0xbf))),(WOio("cccWctcDDWDVff",(0x7))),(br0fq("GbRDtsfeGbfqeAGeGs",(0x3d))),(br0fq("YVqXqYYzYtYVVRVGsW",(0xcb))),(V8f("DGGsGWWqbGeWeVetWVWDWDzcXb",(0x51))),(awi("sDAsVbcRcWRsAXfXRW",(0x82))),(zoY("AtstVGcfcWcqcGcY",(0x8a))),(mw2zn("tzfRGYYezVWefGqVYzeGszXeGAVbGD",(0x16))),(WOio("zstfWqWRbsXDbeYtqz",(0x84))),(br0fq("ftDbRRDeDsDcDGfGGcfGGc",(0x30))),(mw2zn("VDbtqDczeAcW",(0x59)) .. mw2zn("cGtYssWWqAct",(0x59)) .. mw2zn("qGYXcRtWqAVe",(0x59)) .. mw2zn("bWqAct",(0x59))),(V8f("DcDDfzef",(0x99)) .. V8f("DVGteWzG",(0x99)) .. V8f("fetezVGW",(0x99)) .. V8f("fWfzGYfD",(0x99)) .. V8f("Gf",(0x99))),(awi("WYWfzXbDXsXAqAYtqe",(0xed))),(br0fq("qtbWzDbDsAYRXWqb",(0xa2)) .. br0fq("WGVcqzXtbDXDXGXY",(0xa2))),(awi("fGDDRteVWqzttX",(0x33)) .. awi("GqtAtsfGDWWVzq",(0x33)) .. awi("DccYeYtfWbGffb",(0x33)) .. awi("eWtfebWVWs",(0x33))),(br0fq("RzctcWcfccRzDYDADD",(0x16))),(mw2zn("AtsRDcGbGXWeWGzV",(0xa3))),(WOio("RbtDeGzeYetWXqXVYtzt",(0x6d)) .. WOio("RWettbWDWXqbqbbWYbqt",(0x6d))),(WOio("qDbWXWYVYXVsVDcRcY",(0xb8))),(zoY("AAsfVqstsAVfAAsYVccVcDcDcz",(0x1))),(V8f("YqWfztzqYe",(0x46)) .. V8f("YqztzWbAqR",(0x46)) .. V8f("WWzRzWbWqW",(0x46)) .. V8f("WDWcqWVcbD",(0x46)) .. V8f("zVbtbAbc",(0x46))),(awi("DDfbfctztGetWtWqeY",(0x37))),(mw2zn("sebWDXWb",(0xde)) .. mw2zn("AteeeXqq",(0xde)) .. mw2zn("AzWzAXzY",(0xde)) .. mw2zn("seezDXtq",(0xde)) .. mw2zn("eXqY",(0xde))),(V8f("RWDAGRWsfefzfsWb",(0x93)) .. V8f("RGRYfeDYfYtYzfGV",(0x93)) .. V8f("GWecDfDcfGfXeYbX",(0x93)) .. V8f("DDfXfGGtGXGz",(0x93))),(mw2zn("tGWefqzRWe",(0xca)) .. mw2zn("tGteVqYDXe",(0xca)) .. mw2zn("XcGecYzDtt",(0xca)) .. mw2zn("ftfqXRWz",(0xca))),(br0fq("fYcVcfRVeRGcfXDsfzzXtYGYtzGYtz",(0x24))),(zoY("fsDbRADfReDGRDRARz",(0x9f))),(mw2zn("zWGWztGeGGzfsRsRWctcfc",(0x51))),(awi("GffRRGWYzXzGeb",(0x24)) .. awi("tGeVebtRfezYbX",(0x24)) .. awi("tVeVetWtzbzRbW",(0x24))),(awi("esGRXbqWqRbe",(0xf7)) .. awi("zRWRtXXcqsqe",(0xf7)) .. awi("zDbDXRXVYW",(0xf7))),(br0fq("fbDeDzDGDRfbGVGcGf",(0x37))),(br0fq("esGcGqtq",(0x5b)) .. br0fq("zGWeGYts",(0x5b)) .. br0fq("fVbbeRts",(0x5b)) .. br0fq("GWtWtbGR",(0x5b))),(awi("ARVGfYGXGGDb",(0x64)) .. awi("RGcXsVffGRGb",(0x64)) .. awi("RcfeccAeGWtq",(0x64)) .. awi("RVDRDDRfAAtA",(0x64)) .. awi("GRGV",(0x64))),(V8f("VWVcsbVRstsGsGAsRV",(0xd9))),(zoY("VVAWccADVtDtDDRD",(0x97))),(WOio("YzXtqRqbDf",(0xc0)) .. WOio("YbbbqAqqDf",(0xc0)) .. WOio("YXbDYYYVVA",(0xc0)) .. WOio("eWYqYtqWVf",(0xc0))),(br0fq("eDtAtReVeXeDzezbzY",(0x70))),(V8f("WzWczXzqzczsYtXbbRqqXRqRVR",(0x1c))),(awi("VRYRXXAccscesGVWDAfVGWRY",(0x71)) .. awi("VVstsqAXctRWscVWDtfVDfGV",(0x71))),(WOio("fzRVfVfqGztztYzAWs",(0x3e))),(WOio("VzAGRcRDfcGY",(0x1f)) .. WOio("sbcbDVRWGcDt",(0x1f)) .. WOio("AeAGDfRDGcGY",(0x1f))),(mw2zn("tGAbGtWARXtbsDsYqWVf",(0x65)) .. mw2zn("ecXXAzzfGYbeYDGYAzsG",(0x65)) .. mw2zn("XczbRebAzYWebGDWYzYR",(0x65))),(zoY("bzVAVVsq",(0x7d)) .. zoY("WWcssDVc",(0x7d)) .. zoY("qGDGAGsR",(0x7d)) .. zoY("qzsDsssV",(0x7d)) .. zoY("YeVcVG",(0x7d))),(awi("XXqzYWYAYqVcsRYV",(0xc7))),(zoY("RefffXfXAqRefGeRtf",(0x35))),(zoY("VWcVcRcG",(0x14)) .. zoY("AectAWVW",(0x14)) .. zoY("cAAecccG",(0x14)) .. zoY("ssctAtAA",(0x14)) .. zoY("czcbcR",(0x14))),(awi("eDWbtVzbzWbGXYXfXfXb",(0xf9)) .. awi("WVWbWGzWbVbbzsqsYz",(0xf9))),(mw2zn("fbtsqDzzseRseDeecq",(0x7c))),(mw2zn("bzqRcYYeYVAeWGqVczsGXzXecAtbcD",(0x56))),(mw2zn("YzssWGRbYAqebqeDtt",(0x8a))),(V8f("tGtGWYWYWzWczXzsbtXbqR",(0x38))),(br0fq("szqbqAYbRVAY",(0xd0)) .. br0fq("YzqYYeRzsbVV",(0xd0)) .. br0fq("qWqYqGYeYXVX",(0xd0)) .. br0fq("YzqYYz",(0xd0))),(WOio("bWVzsDczfGVb",(0xef)) .. WOio("qWVbVbGRsGAc",(0xef)) .. WOio("YesYVYcbAf",(0xef))),(awi("sVsGAqcfRARcDcfeDW",(0x7c))),(mw2zn("bDWGGzDq",(0x4d)) .. mw2zn("sDzGXect",(0x4d)) .. mw2zn("sDRRqYRX",(0x4d)) .. mw2zn("fRbfbzqb",(0x4d))),(awi("bqWsVeVGssqf",(0xca)) .. awi("qsbGzWVVsqVf",(0xca)) .. awi("qXYcXXzcVRAt",(0xca)) .. awi("qWYqYYqVbbAb",(0xca)) .. awi("sqsW",(0xca))),(WOio("tXWAbAbtqDqeqXsbVG",(0xa0))),(mw2zn("tttVtzfVWXbDRYbR",(0xd7))),(WOio("eezqbWbqzRbsqzVYVXGc",(0xa2)) .. WOio("eYWcXsXAqVWGXesDVeAc",(0xa2))),(WOio("DbeseczYzRzWXbbcYf",(0x6f))),(WOio("fRRqDtGbGRefWRezzDWtXcbsbX",(0x36))),(br0fq("GfRGDXDGzzeW",(0x3b)) .. br0fq("DfDWDRWftzfG",(0x3b)) .. br0fq("RDfzDXfszzeq",(0x3b)) .. br0fq("RDDcfWfDfGGz",(0x3b))),(br0fq("YAqYqsYXYWYAVfsesb",(0xcd))),(V8f("RARWDRDWfWtW",(0xa6)) .. V8f("fDDWRGfzDstc",(0xa6)) .. V8f("RADWDRDDfWft",(0xa6))),(WOio("tDbAbqbAzVbD",(0xa6)) .. WOio("WDbDXGtXbVqW",(0xa6)) .. WOio("zfXfbqbtzVbR",(0xa6)) .. WOio("zfXfXRbezVbs",(0xa6)) .. WOio("zfXqXXbbYRqf",(0xa6))),(awi("AWstYzRcDsfzcV",(0x80)) .. awi("AzAccVAGVXDcfs",(0x80)) .. awi("RqDtDVRGDR",(0x80))),(V8f("VYstcRAtcWAXADcqRqft",(0xc2)) .. V8f("VRAtAXcWARRtDcccRe",(0xc2))),(mw2zn("GYGbfebGVs",(0x13)) .. mw2zn("AYXXXWeGGA",(0x13)) .. mw2zn("bqAXeWsfcc",(0x13)) .. mw2zn("sbstAGGA",(0x13))),(awi("GAGttYfzRAeGWXWqWe",(0x29))),(zoY("WDeAeeesXWWDtztVeW",(0xbf))),(mw2zn("sbqeGAVqWeeDqYWzeG",(0x95))),(WOio("AVVVAYAGsAff",(0x4)) .. WOio("sRVbAzfYGYRV",(0x4)) .. WOio("VzVzcecX",(0x4))),(awi("sWVtqzccRsDzAV",(0x90)) .. awi("ssADARsWYXRcDs",(0x90)) .. awi("YfXAcAceRYAeVY",(0x90)) .. awi("cXcecYRcRR",(0x90))),(br0fq("fGDRDffAfYfGtztqts",(0x42))),(V8f("DcfbfDfXfsGVGVtWWe",(0x80))),(br0fq("tAfRfYGYbbWq",(0x4c)) .. br0fq("DfGtfzzGeYtb",(0x4c)) .. br0fq("fzGzGXfD",(0x4c))),(zoY("bbsqVGse",(0x7d)) .. zoY("WWcRVfsR",(0x7d)) .. zoY("YXDGcesR",(0x7d)) .. zoY("qGsDssVc",(0x7d))),(awi("ReRGDffqfWGYtVfb",(0x5b))),(V8f("eYeWeebX",(0x6b)) .. V8f("ebeqeYeG",(0x6b)) .. V8f("tbeteYzc",(0x6b)) .. V8f("tbtDWXzD",(0x6b))),(zoY("VRAfcqVqcYcDcAAtAXAq",(0x8f))),(V8f("bWbVbfqbqYYRcAYDVzYcszsVsVAqcG",(0xe6))),(zoY("fGDfDRRAVWDsGD",(0x27)) .. zoY("DRRqVVfzRcfRGb",(0x27)) .. zoY("VffVDARtDXcGDe",(0x27)) .. zoY("RcRqRARtDt",(0x27))),(V8f("tDWYWtXbYDzVbWXeqq",(0x3f))),(awi("eGWqWDbXXeXWqWqVXs",(0xf5))),(awi("fbDAGeRDGRettGGX",(0x48))),(WOio("DzGttRtbYfeYWXbXbYzD",(0x60)) .. WOio("DXfDeYeVWAYeeYXGbzqD",(0x60))),(WOio("AAsGsecDcARRRfReGt",(0xf5))),(br0fq("eVtXtYezeteVWRWGzW",(0x6b))),(zoY("GADtRXDcGWRWRcDz",(0xa0))),(V8f("eYWtWeecWqzAXzzGzGqs",(0x3d))),(br0fq("cYAbAqcWAGcYRcRfDe",(0xa))),(V8f("GWtRtXzseAeqWYXe",(0x61))),(zoY("zDeceXtqtWtR",(0xc2))),(awi("qWXtzzVcssAzYV",(0xc0)) .. awi("YbYsYcqzbXscAs",(0xc0)) .. awi("YAYRVbYVbfAc",(0xc0))),(V8f("VAAbsDDeGAcXcGRffz",(0xc2))),(zoY("GYGWfVGRfYfefGfVfD",(0x2e))),(mw2zn("RccXsDbYfD",(0x17)) .. mw2zn("qAcXsDAXcf",(0x17)) .. mw2zn("GAzXsDGXAf",(0x17)) .. mw2zn("fRsYGf",(0x17))),(V8f("ecDXDYfGeezfGqGVGfzs",(0x7e)) .. V8f("DADttWztGWfAtbGAtAWA",(0x7e)) .. V8f("DqDffVfsfffRWzbRtGtR",(0x7e))),(awi("DffXfRtbeteeWeWYeV",(0x36))),(br0fq("tVGXGYtztttVeReGWW",(0x5b))),(WOio("zqztzfXfbqbtXGYssG",(0x8c)) .. WOio("tVzDtfbDXcbWYsqGsc",(0x8c))),(WOio("fcDsGeRefttAeDzYzWWe",(0x39))),(awi("bfXXXRYbVtVesesYVV",(0xc6))),(br0fq("VVYbYtVq",(0xd4)) .. br0fq("qbYVscYX",(0xd4)) .. br0fq("YYqGYfAX",(0xd4)) .. br0fq("qqYbYcVq",(0xd4)) .. br0fq("YbYV",(0xd4))),(br0fq("zztGecefefWR",(0x74))),(V8f("zbbfbbXbYbAcqXqYYGAeRfVqVVVfRs",(0xee)) .. V8f("bzbcXXXqXcXsstcsYRYsVDVzcXfzAX",(0xee))),(WOio("YRbzYRqbDcARVfcXcz",(0xc3))),(V8f("bDXqXGXYXcqAqAYbsz",(0xe))),(zoY("fWRqDfRVDWRqfWfGGzGtGXGXfc",(0xa5))),(awi("GefecAetefeqtbfYzGbDXYWR",(0xc)) .. awi("fDGXGctAeXWYttfYzXbDbzXD",(0xc))),(WOio("eGXbXRbAqYYYscVfVX",(0xaa))),(WOio("XesqsfcbAecXDsRVGc",(0xec))),(zoY("zRttebtWebzVeVWXzDzqWGWGWD",(0xc8))),(awi("eeeVWYzDbWzfzXXsqsbG",(0xfa))),(zoY("qzXfXRbtXcXXbzYRYs",(0x64))),(br0fq("GsfXfeGYfsGDWXGAtVtGeAeRWt",(0x45))),(awi("sXAYAccWRWAW",(0x9a))),(zoY("AsstsqctGR",(0x8a)) .. zoY("AfVbstcWGR",(0x8a)) .. zoY("cVVRstcfAV",(0x8a)) .. zoY("VDRXAtADcX",(0x8a)) .. zoY("VGVbVqcA",(0x8a))),(br0fq("XqbDbAbRsDVtXVqcXD",(0xa5))),(awi("tGqXYzqcXszRsbAWARVe",(0xb7)) .. awi("qcYXYDYbVeVYVGsRsz",(0xb7))),(br0fq("XRbsbcXYXbXRYtYzYq",(0xaf))),(zoY("DYfbeGzseDebteeceG",(0xbc))),(zoY("tzzfzRWtzczXWzXRXs",(0x54))),(V8f("WAzzzbWfzsbDqqXWXWYR",(0x2a))),(br0fq("tVDsDGfs",(0x45)) .. br0fq("WstVGWfq",(0x45)) .. br0fq("DRWfttGz",(0x45)) .. br0fq("fVfRffGY",(0x45)) .. br0fq("DqDAft",(0x45))),(WOio("RYGYeVtszXWeWVXt",(0x63))),(br0fq("efGqtzeb",(0x62)) .. br0fq("GVGRtYee",(0x62)) .. br0fq("ebGRtete",(0x62)) .. br0fq("eqtAGfte",(0x62))),(WOio("GfReGAfAXsWfztzzze",(0x45))),(mw2zn("AYzszcbRXfzeVWzXsb",(0x1e))),(zoY("bVYRqbqeYGYGYsqGqXYzsX",(0xf0))),(V8f("cDfAAWAbAAfX",(0xd2)) .. V8f("sfcqGeAcADRX",(0xd2)) .. V8f("scsYsGAsADcb",(0xd2)) .. V8f("ADADRX",(0xd2))),(V8f("WXWfzYWGzzbWbWbRqc",(0x36))),(WOio("AGVbARcAcYRYRcGfGX",(0xfa))),(WOio("zWzRzfbDXDXYqcqzsGVzVG",(0x8c))),(WOio("VbAqRbDcGzGDGeeDtsWsWX",(0x22))),(V8f("zDzGbtbVXRXYXqVA",(0x26))),(WOio("qRqWqYsRsfVR",(0xce)) .. WOio("bDYzXVsWsGsY",(0xce)) .. WOio("YbYqYVVs",(0xce))),(zoY("ffRRDVftDXDGDRRfRYRb",(0x20))),(zoY("VDcfcbctceccAsADfqsbAXDRRADVDA",(0xf))),(mw2zn("bqtDVtqDGzsAGW",(0x19)) .. mw2zn("YYbfDbDfcqecRe",(0x19)) .. mw2zn("fqbfsbeDVzfAet",(0x19))),(WOio("YWYXqfsqRDAWcRAYRD",(0xd1))),(br0fq("WYGVGftVXRzcWXesWz",(0x64)) .. br0fq("bVeDtstXecezefWA",(0x64))),(zoY("XeqRYWsqVsVYsXsWVc",(0xfb))),(V8f("sAAzARAbAVcYcYReft",(0xc1))),(br0fq("WVebetWqefWszX",(0x74))),(WOio("qcbYXzYXqssWVR",(0xb7))),(zoY("VARADeDVDVDRDsRs",(0x1d))),(WOio("bcVzVbcDAeADDRRR",(0xef)) .. WOio("XessVqAVsGAzRYDR",(0xef))),(zoY("etbAXWqAXzbebqbbbsbW",(0x5d))),(awi("fcGXGGGstqteDzWtWAbWzAbXXXXYbf",(0xfc))),(br0fq("WqGYGDtYXc",(0x63)) .. br0fq("WetcGGtsXc",(0x63)) .. br0fq("eYtzGGeXtD",(0x63)) .. br0fq("GGtc",(0x63))),(V8f("RYfeDAtfzYGWGRtcWt",(0x85))),(zoY("GzDADVRqVqfXRefGGYcYRYGsfGGsfz",(0x25))),(WOio("feRqfffbGetXtszVWc",(0x3c))),(br0fq("RAcYcsRXRWRADffefb",(0x1d))),(V8f("bbbbXRXRYV",(0x2d))),(br0fq("WDeDWseDWs",(0x7c))),(WOio("eYWYWVXsbXYeYVqt",(0x93))),(br0fq("VbXRqsYAYWYq",(0xc8)) .. br0fq("qzqDVbqRYeYe",(0xc8)) .. br0fq("YRYtqbqY",(0xc8))),(br0fq("WztXeezeWbeReDWGzAzD",(0x71))),(zoY("WYebtWtftceetYzcYRtfzzzWWtWWWb",(0x44))),(awi("fzGzfcGcfGRXecWsWetGGWbAXVqWzY",(0x1))),(mw2zn("AGRXeAeeAYAfRYfsRGRbXcteVYYDWt",(0xea))),(V8f("YtYsVWYAYfVDVDsYcq",(0xeb))),(mw2zn("DsGDRefXDsbDztcY",(0xcc))),(WOio("fqGbfbfDtt",(0x4b))),(zoY("WXtGzYzqzsWezDzD",(0xcc))),(V8f("zqzRbsbXXGXAqXqYsc",(0x1c))),(WOio("GfeDtAtbWczV",(0x66)) .. WOio("fstcecteqWqb",(0x66)) .. WOio("AzbYbXXXqtYs",(0x66)) .. WOio("cfbfbXXRqA",(0x66))),(zoY("XVbXXRbtqDqVYDqe",(0xe9)) .. zoY("bzbzeftfzeWzWGWX",(0xe9)) .. zoY("eWeXeqezWcWfWf",(0xe9))),(awi("YAVfReRGfzDDGbGDGbebtYWt",(0x49)) .. awi("VDVfsRAWAAczRWRzDzDDDD",(0x49))),(mw2zn("ttRVRWYccXYDYYVG",(0x57)) .. mw2zn("bbfDYqcfXeXseYzf",(0x57)) .. mw2zn("eDsqWGGtDsYWWc",(0x57))),(WOio("bbtttbsGDbDc",(0x50))),(mw2zn("VbcbcYzb",(0xf))),(mw2zn("DesqAcceesYszYqctY",(0x76)) .. mw2zn("eWXbXccesAcsWqRsfY",(0x76))),(mw2zn("WbYWtfXDAcqzGWRtcRtszWtXGeWfWV",(0xc3))),(WOio("XtYeVzVXGDsqAWRbRbcRDRfAebeAzt",(0xe1))),(awi("DYfYDGfGfzcstGeDeXtzfqzfbRXqWc",(0xd))),(br0fq("zfAbVqXtctsYXfARRfqDAcAWYsRb",(0x22)) .. br0fq("VYbYYqYcXeVfVVeAqYcGAzYbceAc",(0x22))),(WOio("sXcWRfRWVtDXfYtcte",(0x1e)) .. WOio("GbsYDzDGReGDffeV",(0x1e))),(V8f("ARqbqqqRAY",(0x10)) .. V8f("ARqqqVVtAW",(0x10)) .. V8f("XfYWqVYVsV",(0x10)) .. V8f("VtVt",(0x10))),(zoY("RGGfGRfAAWzseDtcec",(0xb7)) .. zoY("AfDcfeGYfzeeebeV",(0xb7))),(zoY("ARRqsbDfcWsDDb",(0xdc)) .. zoY("DsReDVsqVzDRVz",(0xdc)) .. zoY("GVAqVGVtDfcDAb",(0xdc)) .. zoY("ARRsVYDRVsVf",(0xdc))),(mw2zn("DDsVVDecqAtA",(0xe1)) .. mw2zn("WGGfYsVAeAtV",(0xe1)) .. mw2zn("fGcDbGXfccWs",(0xe1)) .. mw2zn("sGbRWDVVzGqs",(0xe1)) .. mw2zn("eAbV",(0xe1))),(WOio("tAbcbXbczYbR",(0xa7)) .. WOio("WAbRXRtbXeqz",(0xa7)) .. WOio("zVXqeeqYqXqG",(0xa7)) .. WOio("zRefYRbeYAqV",(0xa7)) .. WOio("WfbR",(0xa7))),(WOio("DGfbGteVbAeczezeXc",(0x54)) .. WOio("cfDYfDtbtWYDezzeXz",(0x54)) .. WOio("fsceRseWtYzGzXze",(0x54))),(br0fq("VtfXcs",(0x64))),(br0fq("fGDcDGDq",(0x37))),(mw2zn("YebsAcRqGXsDzcXeWeYGtD",(0x7c)) .. mw2zn("cRWcseRttGfDDbetXszV",(0x7c))),(WOio("YGbbXtYVWA",(0xb4)) .. WOio("YVXtXqYAWA",(0xb4)) .. WOio("YsXsbcqbYf",(0xb4)) .. WOio("efqWbRYfYA",(0xb4))),(zoY("bGYfYRqAWW",(0x77)) .. zoY("bVqAYAqVWW",(0x77)) .. zoY("bsqzqYYqYq",(0x77)) .. zoY("WfXVqtqRYW",(0x77))),(mw2zn("eYetXtzfcDVVRDAcRAXA",(0xb1)) .. mw2zn("eWXtGeeDDcRDtReAeczA",(0xb1))),(br0fq("tXqcbDeYYYXfWXYzsXzbYWqs",(0xe9)) .. br0fq("tYzDbteXqqqGWzVVXRzeVYVX",(0xe9))),(WOio("YfbYXeYYWccVstsqcAfAfDDs",(0xb3)) .. WOio("bDXzXeYDWccRVzVDctAcDsDX",(0xb3))),(awi("RqcqVGfXGzfcDscRebWWWRte",(0x37)) .. awi("RWRADtDGfAGRDXcRtAWWeVzW",(0x37))),(awi("zYWYttXqqbXRbAWDVXszsDYW",(0xc6)) .. awi("zzzcbeXtXcqDbqWDYcszVsAz",(0xc6))),(WOio("GXsYAsezqzYbWsXGzX",(0xd5)) .. WOio("GccDcVezbDYcWVXVze",(0xd5)) .. WOio("GcAXcbeeYWbcWYbAtR",(0xd5))),(WOio("GfRYDeGYAczV",(0x33)) .. WOio("DfRtRVcVDceY",(0x33)) .. WOio("RDDzDeGDAczs",(0x33)) .. WOio("RDDzRcGRAczR",(0x33)) .. WOio("RDDcRWGsfGec",(0x33))),(br0fq("XGztzqbtsbYzXDXe",(0x9c)) .. br0fq("zzVXXAbqbWXVbAXf",(0x9c)) .. br0fq("VtXfzVbfbqXXsfVe",(0x9c)) .. br0fq("WfzRbzbfXtXb",(0x9c))),(br0fq("RGAtAqcttbfz",(0xc)) .. br0fq("AGAzADGGDbRt",(0xc)) .. br0fq("sfcbAqcAtbfW",(0xc)) .. br0fq("sfcbARcctbfY",(0xc)) .. br0fq("sfARczcfRtRb",(0xc))),(awi("qeqAqGbc",(0xee))),(V8f("tzeVWtbt",(0x6c))),(zoY("XWztefXbWbtz",(0xa1)) .. zoY("XRWAzbXYtzet",(0xa1)) .. zoY("XRzqWbXYWfzD",(0xa1)) .. zoY("XztXeRXVeGeY",(0xa1))),(zoY("sDARAWcRGtVcAccXAsfefA",(0x10)) .. zoY("csAcAbcRAWcfAWAqcqAA",(0x10))),(mw2zn("XWRDXeeVfeRcqXfsstDVXz",(0xb8)) .. mw2zn("YsAtWsYesVbtfsGtAVee",(0xb8))),(V8f("RRffecDzDXDceq",(0xa1)) .. V8f("ccRWDqffWsfzfX",(0xa1)) .. V8f("RWRWDADADqDffV",(0xa1))),(mw2zn("XDAVYsVf",(0xff)) .. mw2zn("DAqRVcAV",(0xff)) .. mw2zn("cVDVqGtV",(0xff)) .. mw2zn("XDYsXAqf",(0xff)) .. mw2zn("DAXV",(0xff))),(zoY("zctWttefbfWDtseYtGYG",(0xc1)) .. zoY("WseWeXeztctAeceeee",(0xc1))),(V8f("cYYeYzVcADDAsWsbsADX",(0xe2)) .. V8f("qcYeYssWsXsGAYAARz",(0xe2))),(mw2zn("zssRctfY",(0xc)) .. mw2zn("fVRDVzGe",(0xc)) .. mw2zn("ssfffXWX",(0xc)) .. mw2zn("DsVDRefX",(0xc)) .. mw2zn("fRAtRb",(0xc))),(awi("bzzfYczAXAsqbbYcctVRszRD",(0x10))),(V8f("Gbtseeze",(0x7b))),(awi("qXYVYbVVsVYYXYAXctczRDRDcA",(0x8a))),(V8f("XXXfzstXAYsYXV",(0xbe)) .. V8f("WsYRqRbtYcYqXX",(0xbe)) .. V8f("VfsDbqsbAq",(0xbe))),(mw2zn("RDbRRtVeeVGRYXfDYcAfeX",(0xc4)) .. mw2zn("sADGYXWqfAesVeWqDDRfet",(0xc4))),(mw2zn("GYYbqXsWtWVWGXVfXGRDbRecAcAA",(0xe1))),(WOio("fVqeYXRzzebWWR",(0xe8)) .. WOio("fDYqbVtqqbXWXc",(0xe8)) .. WOio("sfqWeqqcbq",(0xe8))),(br0fq("GVbWXVRstYqVqVeq",(0xd6)) .. br0fq("bGWYGGzYXztDXRXz",(0xd6)) .. br0fq("GzbcbXtzqqqz",(0xd6))),(awi("tRGebVbVqqqbYtbD",(0xf0)) .. awi("zqbtbzXqXAXAqcYt",(0xf0))),(awi("VzfcWGsDcDtR",(0xcd)) .. awi("sefDAARAtqDA",(0xcd)) .. awi("sGAttYRs",(0xcd))),(zoY("VRGqfbbXVYDsfR",(0xc7)) .. zoY("VcDsGzVzGfGXcc",(0xc7)) .. zoY("GAGbVffDGW",(0xc7))),(mw2zn("WeqcGbqR",(0x96)) .. mw2zn("XeYAfbGG",(0x96)) .. mw2zn("AXtcbXbf",(0x96)) .. mw2zn("ceGcfbGD",(0x96)) .. mw2zn("sXVG",(0x96))),(zoY("AqDDccecDGcb",(0x5c)) .. zoY("fGAbVGVADGAe",(0x5c)) .. zoY("DcAYcqAc",(0x5c))),(mw2zn("sqAsVsbqzszVqsXVqRGb",(0x25)) .. mw2zn("ccXGsWDVtGeXzAYRcb",(0x25))),(WOio("fcYfXsttqsYAXszceWYetAGR",(0xe6))),(mw2zn("DGYXAY",(0xbc))),(V8f("VWVsXRsDRfqGcsDtVqRqfAsc",(0x78))),(WOio("WfWqWDbVzXtYsfRGDfccDqcs",(0x2b))),(WOio("qqXDYqqzqf",(0xbd)) .. WOio("XctVbcYRqb",(0xbd)) .. WOio("XDbeqVYAqf",(0xbd)) .. WOio("bYbeYVWfbV",(0xbd)) .. WOio("bqbbYAqtqX",(0xbd))),(V8f("YeWAztzsbtzGqV",(0x3d)) .. V8f("eDWXzqzfbVbWqc",(0x3d)) .. V8f("efbGYGbzbbbWbR",(0x3d)) .. V8f("bWzGXzbG",(0x3d))),(zoY("eszWWsWRXeXXeVqXbtbAbbbtXX",(0x59)) .. zoY("zfWVzqWVXDecYebqXfbfbWbD",(0x59))),(awi("tVtYtGeXWceWfcbWbRXzXRqDXb",(0xf6)) .. awi("tWeXeeWXzXebGbbtbGqeqYYX",(0xf6))),(V8f("sfAYctAVARccccRXfb",(0xbd))),(zoY("eeXAXtXRXXbYXXbstAqXbcbtqA",(0x5d))),(awi("WqzWzGzDzz",(0x16)) .. awi("WeWcbzzsbb",(0x16)) .. awi("efzVzfbRzb",(0x16)) .. awi("zDbV",(0x16))),(V8f("zAXbbDVeXeXRsq",(0x20))),(WOio("qbbGYeYXqtVWVRcVfGVtDARsfG",(0xbb))),(awi("DeDVDGGYtztbebeAtc",(0x43))),(br0fq("XbbYbXXeXVbRqtqqAGsWqAYDqG",(0xa3))),(V8f("GVGAGctzeYeWeebX",(0x6b))),(br0fq("ectVtAeqezecWGzWzX",(0x6e))),(awi("YRYWVsqXbRssAzccczcfRfDtRY",(0x83))),(zoY("qqXfbXbbbRYtYXYD",(0x67))),(WOio("VqcDDqRzRfGAAYWAeG",(0x1d)) .. WOio("ctAtDWDDDXGcGXeztf",(0x1d)) .. WOio("GXVeRVRWRtGAfz",(0x1d))),(V8f("bXbDXYXeYA",(0x2e)) .. V8f("bXbzbDbGXY",(0x2e)) .. V8f("bWbWYzAzqY",(0x2e)) .. V8f("XVXXqs",(0x2e))),(mw2zn("teGfffReXfqGfYDGGRWXttbDsbAWYA",(0xcb))),(awi("XqXYcfVtYfDAYDAcGqsYcReW",(0xce))),(awi("eDGWbsbsXWqDXz",(0xf8)) .. awi("zWzAbtXqzDeqqf",(0xf8)) .. awi("fszXbbXqXRqAYW",(0xf8)) .. awi("zqbsbXXsqsbV",(0xf8))),(mw2zn("zeDzRVDDcfzWfY",(0x5d)) .. mw2zn("fWXYYVARfDbYXb",(0x5d)) .. mw2zn("YqfYcVAReftWsX",(0x5d)) .. mw2zn("sYRVsDWfYWzq",(0x5d))),(awi("bDWWYsYsVWsDVz",(0xc8)) .. awi("qWqAYtVqqDbqsf",(0xc8)) .. awi("esqXYbVqVRsAAW",(0xc8)) .. awi("qqYsYXVsssYV",(0xc8))),(V8f("AYXGVecRYXVXVRVeAc",(0xf9)) .. V8f("XXXGqeqsYAVWVRVqAG",(0xf9)) .. V8f("qzqtYbYtYtAeDesXsq",(0xf9))),(awi("XsqtqYYGVcVRsRAWsz",(0xbb))),(WOio("fcDRRbGRfftsestGWe",(0x37)) .. WOio("DWRDVeDDGbeqtRtfzY",(0x37))),(awi("ARczcADWDfDGfGGXfq",(0x68))),(br0fq("VeqbYqYVYR",(0xcd)) .. br0fq("XfqWqRqfYR",(0xcd)) .. br0fq("qfcqsWqDYs",(0xcd)) .. br0fq("YtqVYY",(0xcd))),(br0fq("eAVtqWWRVRYz",(0xfe)) .. br0fq("eRqAVRWcqsqt",(0xfe)) .. br0fq("ecVqqeWRqXqA",(0xfe)) .. br0fq("eRVYqWWAVDYW",(0xfe))),(V8f("DbVRVfsbRG",(0xe8)) .. V8f("DbVGsqAtRX",(0xe8)) .. V8f("DbsAVRAVRb",(0xe8)) .. V8f("VYsqsqsARs",(0xe8))),(WOio("tRzXbYbs",(0xa5)) .. WOio("qDtcXAbA",(0xa5)) .. WOio("WeqtYGbY",(0xa5)) .. WOio("zcWeezqe",(0xa5)) .. WOio("WWWRXqbc",(0xa5))),(awi("YRDeDAftRcAstetGesff",(0x4a)) .. awi("RsRADAfqRYAsGzeetXGs",(0x4a))),(mw2zn("zYDtzebftDsVVDecqAtA",(0xe1)) .. mw2zn("fzbtzeWfRDsVqDzcWcDA",(0xe1))),(WOio("VXAARARtfDfefXebtG",(0x20))),(zoY("AfcfAAcVGqsbcGAeAGAA",(0x8d))),(zoY("VGcAAtAbcGcsAYAtAX",(0x92))),(WOio("qsYsYDsGDeAzcVAqDVDD",(0xcd))),(mw2zn("WetRzcfqWXctRfbV",(0x33))),(zoY("VqcfAXAbARDt",(0x17)) .. zoY("AYAGsAAAADRc",(0x17)) .. zoY("sfAAcAce",(0x17))),(awi("XWXsqVYfVzYGYqsAAAst",(0xb9))),(mw2zn("fbRzqGVDsVYbzqWeRRVAzqqXAtRGGs",(0x33))),(V8f("RfVsstsAcGGeAsAccefR",(0xcb)) .. V8f("VeststsbRzGecYAsRXfe",(0xcb))),(WOio("GGVccteqXbbWWVttezbzesWb",(0xd8))),(V8f("YcsbYR",(0x2e))),(br0fq("qARXADYsRGRbVVfRRYsYRGfc",(0x4b))),(zoY("RXfqGDftfXfs",(0xb3)) .. zoY("cqDXfWfWGtfW",(0xb3)) .. zoY("GVczDbfbfYfW",(0xb3)) .. zoY("GVftGsfWfb",(0xb3))),(zoY("XzVVsYsAscsG",(0x7e)) .. zoY("WtccVVsVVfsb",(0x7e)) .. zoY("qfDDcfsfsssb",(0x7e)) .. zoY("qfVfszsVsA",(0x7e))),(V8f("tGeVeGefbY",(0x5e)) .. V8f("tGezbqYzWR",(0x5e)) .. V8f("zAqXefWfWt",(0x5e)) .. V8f("tceYWYWqze",(0x5e)) .. V8f("efWbze",(0x5e))),(zoY("GXDqRDGtGXGscbDYGRfbGWft",(0xab)) .. zoY("RVVzfbGbGYGWGAfWfYfbfq",(0xab))),(V8f("AeAAczAcAGcfcfRVfY",(0xba))),(br0fq("DARDRcDYDfDWfqfRzXeVGttzGX",(0x29))),(mw2zn("zcAVqYRXfzzeYfADXV",(0x82)) .. mw2zn("cstYfXXWtezfRfzc",(0x82))),(br0fq("DtAWAzDGcYRAcR",(0xe))),(zoY("feRARtRRRXDYRXGscADXGcGtGA",(0x25))),(awi("WeWVWGbYXzXbqbqAXc",(0xf3))),(mw2zn("XtVsDeVczXGseeVVqeVsAecsbW",(0x88))),(zoY("bAVAsesVsVsRssVs",(0xfd))),(awi("RADeDVGtGRGDtDeztb",(0x4a))),(V8f("WYbezAqfsYXAqtXVYtYXYXVzsR",(0x9))),(V8f("ffGtGeGstDtVtYzc",(0x75))),(awi("WYtAqeqcYWYcVRYz",(0xd7)) .. awi("bAWfezqAqAVVVqsW",(0xd7)) .. awi("XVqWqXYVYRYRVD",(0xd7))),(V8f("VzsXssRR",(0xe6)) .. V8f("csfbsDAD",(0xe6)) .. V8f("VGsGsfAs",(0xe6)) .. V8f("VGsXAWsG",(0xe6))),(WOio("DGsWVeGDVYYctXqYqtWzzGeRYAWtef",(0xb7))),(br0fq("GRDfGXGAGqbseA",(0x4c)) .. br0fq("fezXebfDGXfGts",(0x4c)) .. br0fq("fWzXeqGqGYtbtt",(0x4c)) .. br0fq("DDfRfcGe",(0x4c))),(br0fq("RDAGRqRcRYeAfc",(0x1d)) .. br0fq("cWtqfXcfRqRtDA",(0x1d)) .. br0fq("cztqfYRYRVDXDe",(0x1d)) .. br0fq("AfcDcRRW",(0x1d))),(br0fq("YzXXqRYeqDRtseYcRG",(0xc3)) .. br0fq("VeXAqWXRYqYWRXAqVq",(0xc3)) .. br0fq("XAqYqzqzYWYeYY",(0xc3))),(awi("sXfDDccttYtYetWcee",(0x3a)) .. awi("DfRWAYGfGfeReAWqtz",(0x3a)) .. awi("GXGGtWeXesesWA",(0x3a))),(V8f("AVcecAcWcqRXRXRGff",(0xb3))),(zoY("zWtzteeetDtc",(0x44)) .. zoY("XbzXtYtqtDtc",(0x44)) .. zoY("tYeVtetX",(0x44))),(br0fq("RDAGRqRcRY",(0x1d)) .. br0fq("teDWcRetfG",(0x1d)) .. br0fq("AGcYceRcRY",(0x1d)) .. br0fq("tefWRWRzDt",(0x1d)) .. br0fq("czczRWReRY",(0x1d))),(mw2zn("fefGcDcXYtWsWsRqAXsRtVGeGeRGYD",(0xdc))),(zoY("tb",(0xe4))),(awi("bcbcsRYbVbcsVbqRDWYVcbGtDtRftc",(0xd4))),(mw2zn("XWAtDRsctqcXXeqGzs",(0xe3)) .. mw2zn("cecRcccYVXeetRXA",(0xe3))),(zoY("ADVGcVcbsbctAbAqADcDAfAWAf",(0xc))),(mw2zn("RY",(0x1b))),(V8f("DAtWctfDtGRXeYtYDctGbzffbRXVtz",(0xe))),(WOio("tDesqV",(0xaf))),(V8f("XGbGWzXYVczqsbAtbcsXARqWAWRqYY",(0x9c))),(zoY("qsbWXsXRbebX",(0x61)) .. zoY("eAYRXDbXXDXf",(0x61)) .. zoY("XbXWebYVXDbY",(0x61)) .. zoY("XcXsXt",(0x61))),(mw2zn("GRAtsXAczsceVXXsYDstDq",(0x1c)) .. mw2zn("AefXtsGDqtfYVDGDWecb",(0x1c))),(awi("cfRXRfDGRq",(0x84)) .. awi("RzReARVAfe",(0x84)) .. awi("qGcDRGDGfq",(0x84)) .. awi("cDcsRDDDcR",(0x84)) .. awi("DY",(0x84))),(awi("AeYffVVAsWtbRbfseA",(0xc1)) .. awi("VsAsfXResDtWcbcVeD",(0xc1))),(awi("bcbszbeWqAXVWDVbVbVDAVVf",(0xbd)) .. awi("bbXYXzqYYYXqzqVbsqAqAD",(0xbd))),(WOio("XtVtVGcVcffz",(0xee)) .. WOio("XtsVRAsqcscY",(0xee)) .. WOio("YYVWVbcVGtVA",(0xee)) .. WOio("YYscVcczcb",(0xee))),(zoY("XfYtqeqbstDcARsA",(0x79)) .. zoY("WAbRqDYXVDVfsqst",(0x79)) .. zoY("WAbfYYqDsGsXsR",(0x79))),(awi("RYcXVAfefefAtXfc",(0x60)) .. awi("cDRGDGfqGtffDscY",(0x60)) .. awi("RXDVDbfVGVDYcY",(0x60))),(br0fq("XGbRbfXAXYXGYzYqYs",(0xb2))),(WOio("AqVsAYcXRRRWGADcGqebtAztzX",(0x5))),(awi("GzGDGcfqRbecWXWRzXbqWD",(0x1d)) .. awi("fDttGRetWtGGDGWDzGbG",(0x1d))),(mw2zn("WGYszzGRfqeeXAAXXR",(0xd6))),(br0fq("YfYeqGYcVWYqVAstDscRsbAYss",(0xcd))),(zoY("WVeWtbeDtYtVtseetY",(0x41)) .. zoY("efWbttefeRtAtGtt",(0x41))),(br0fq("zstctRbVWtzzWX",(0x77))),(zoY("XzsVsqsWsYVXVcVGRVAYVDcfAV",(0xfe))),(br0fq("YYqbqqYWqGYYVcVfse",(0xca))),(WOio("bsqVqRsqVXADAsDcsWfYGYfAtA",(0xd8))),(zoY("cRVbVzVAVqVAVccc",(0x4))),(mw2zn("cqGecVsWbcDXqDRYqD",(0xe7))),(br0fq("cbAYAXcecVARRtRqtGGWRADDRG",(0x3))),(zoY("XRqbqzqAqqqAqcsc",(0xf4))),(zoY("tDWfzXzVzDWeqR",(0x4f)) .. zoY("eXzWWRWqWYWeWs",(0x4f)) .. zoY("YfeWWczszzWeWV",(0x4f))),(WOio("zGtfWfzfzXXDbzzsbXVRsfVbcqAG",(0x7e))),(br0fq("cYeDGGRsWs",(0x9b)) .. br0fq("GYcfeXGVRA",(0x9b)) .. br0fq("tbefRWWDtV",(0x9b)) .. br0fq("cVWtGs",(0x9b))),(mw2zn("ftWGDDzcAseYqYRYReffbRss",(0x72)) .. mw2zn("VtbGADWczcfztXfWqttftGVG",(0x72))),(WOio("RRGXtYtsYstGXtXfbsYDqVVA",(0x65)) .. WOio("ADRetsezWcWseGYYbVYAqfVR",(0x65))),(awi("XtAVcqRtsX",(0xa3)) .. awi("sXAXAfcAsY",(0xa3)) .. awi("AAYAqWcGcY",(0xa3)) .. awi("YXXsAYcDRs",(0xa3)) .. awi("AcAYADRe",(0xa3))),(mw2zn("GtbeXfefDDtDAcAcXc",(0xd1))),(WOio("fWfWGDeDtRtA",(0x4f)) .. WOio("RqGWRVtqeAet",(0x4f)) .. WOio("RqDzfbeftAet",(0x4f))),(br0fq("WzeteWefecWzzYzAzD",(0x76))),(awi("zfXqbRqtqDYzYbqRszVGsXAsVA",(0xb2))),(zoY("qRXVbbbY",(0xe0))),(awi("zDeRVcXcYzAqVqYGRW",(0x1d)) .. awi("WeWWVDXDbcAXYVXXRe",(0x1d))),(awi("tbtttqeAGcDGWDbzbGXDWDeXYWqRqz",(0xe7))),(awi("RARqRRftReAXGztseXWzGzDczVzWWs",(0x21))),(awi("DARXWsGYDDbY",(0x98)) .. awi("RXDzWAGeetbz",(0x98)) .. awi("fWcGWcGVDYbq",(0x98))),(WOio("qfXYqeqYDccAszcXAzDGVD",(0xc3)) .. WOio("qfXVqtYAsfRfAbcsAXDGDG",(0xc3))),(mw2zn("fzeeAAAbfD",(0x6)) .. mw2zn("cYAeGcDbcR",(0x6)) .. mw2zn("RqctbAfYGc",(0x6)) .. mw2zn("RYzecsGeAG",(0x6)) .. mw2zn("DbAG",(0x6))),(br0fq("qbXqXtXs",(0xb2)) .. br0fq("bDXVXGXe",(0xb2)) .. br0fq("XeXYqDXe",(0xb2)) .. br0fq("bYbsXGXf",(0xb2)) .. br0fq("Xe",(0xb2))),(V8f("YfVRsqsVAXcXAccAfqRWDVDD",(0xb4))),(WOio("sscfRADfVbRzGVeRebtqYq",(0x1a)) .. WOio("ssceRcRzRecYRGeteWtqWb",(0x1a))),(br0fq("XteRWqWfbtVAqAbYXYXsXe",(0x8d))),(mw2zn("eceGYtcXWbYGDRctGzeqAARssGczRY",(0xd))),(zoY("tAztWWWzWX",(0xd2)) .. zoY("zczbWqWAWV",(0xd2)) .. zoY("tcWezDzDWD",(0xd2)) .. zoY("zGzt",(0xd2))),(awi("DRfqfbRGcRDRGe",(0x58)) .. awi("DDDzfGDYGWtbeb",(0x58)) .. awi("fcDRGqDDGceb",(0x58))),(zoY("YVbWXbbD",(0x69)) .. zoY("bzbbbXXX",(0x69)) .. zoY("bGbzYYXX",(0x69)) .. zoY("bXXXbXbq",(0x69)) .. zoY("bG",(0x69))),(awi("WXtDWVzAbAXeXcXsbb",(0xfe)) .. awi("zzWbzfWXbzXRqbXA",(0xfe))),(awi("tqfebGezzAqVWVbVVbXsqfsGYfVXcA",(0x22))),(awi("VYYfAq",(0x9f))),(zoY("VtDDGfcWDVDb",(0xcc)) .. zoY("VRfqfDcffeff",(0xcc)) .. zoY("VeDRfGcffARf",(0xcc))),(zoY("VtAqAcAfAqfX",(0x14)) .. zoY("VtcfffVqAecY",(0x14)) .. zoY("cXcqAcfcVecq",(0x14)) .. zoY("cVctAtAG",(0x14))),(WOio("sbRbRzGRfWXGWqtA",(0x32)) .. WOio("ftGfRGfcfDeVeYbX",(0x32)) .. WOio("VsRtRAGVfWec",(0x32))),(WOio("GWfffseAeRbXtRWbefYRbD",(0x4c)) .. WOio("DbGVfceAXWWRWcWYXGXGbt",(0x4c))),(awi("WczWzsXeXDXfqfYbqX",(0xe9))),(WOio("YAbGqfYVXzsYscAV",(0xbb))),(zoY("XRbsXtbbXe",(0xe7)) .. zoY("XDbfXRbRbq",(0xe7)) .. zoY("ebtbtYezeX",(0xe7)) .. zoY("eAefeVeqeX",(0xe7)) .. zoY("eseWef",(0xe7))),(zoY("qWbbXXbVbbtY",(0x63)) .. zoY("qWXRetqXbzbt",(0x63)) .. zoY("XfXqbzXstAqA",(0x63)) .. zoY("XGbeXebAbG",(0x63))),(WOio("tzWVbVbqXzqzqYsAVs",(0x9e))),(br0fq("bcWbWGzzbzbfqDbVXbqbXRqc",(0x94))),(V8f("fqsGAGcqAcDX",(0xcf)) .. V8f("sbAbRYGcczDX",(0xcf)) .. V8f("szRbGbcqccRV",(0xcf)) .. V8f("ctADRecD",(0xcf))),(V8f("qXqfYYqGYzVWVWVRAc",(0xf6))),(mw2zn("ceAccXzGYVzeRDRYftRARbYD",(0x56))),(br0fq("GfzbzYtfYzbt",(0xe0))),(V8f("RDfWfAtA",(0xa2))),(awi("fWbqebGAqb",(0x7b)) .. awi("zDeRGfXsWb",(0x7b)) .. awi("tGeqXtWftz",(0x7b)) .. awi("WYGVqe",(0x7b))),(br0fq("AtYeYYVeDXcsVc",(0xdd)) .. br0fq("qDVXVVVXDXAYsA",(0xdd)) .. br0fq("VtVbVqVGVWVqVR",(0xdd))),(WOio("XeYqVWVqGR",(0xe2)) .. WOio("XeYYVWVVcG",(0xe2)) .. WOio("YcWzAXVRcD",(0xe2)) .. WOio("YWqqsYsAAV",(0xe2)) .. WOio("qz",(0xe2))),(zoY("cYVqVbVWRAAqst",(0x83)) .. zoY("VWsWszVqRAcbVe",(0x83)) .. zoY("sYsesXVRssszsY",(0x83))),(zoY("sGAfARcAGWVf",(0x8f)) .. zoY("AAAGcscqcsfG",(0x8f)) .. zoY("VDcfcscYcYAf",(0x8f)) .. zoY("ADAGAc",(0x8f))),(br0fq("WYebeqWWeGWYzczfbe",(0x7a))),(mw2zn("zAAVfqAXRzXzbGqDWV",(0xe2))),(zoY("DGfAGtebtGtseYeteX",(0xba))),(V8f("YAVzVbYfVssDcqAWAWRR",(0xda))),(mw2zn("ADbsVVVVGc",(0x10)) .. mw2zn("ssAsVVsVGc",(0x10)) .. mw2zn("csfsGADDXs",(0x10)) .. mw2zn("fVVVDsVsRs",(0x10)) .. mw2zn("DV",(0x10))),(br0fq("cDsXAWczAcAGcARb",(0x1))),(V8f("GAGRGDtXesebezbY",(0x69)) .. V8f("fAGztcWztqeWeszD",(0x69))),(WOio("cfGfVsDXsRsDfWXzbftbqcqY",(0x9a))),(br0fq("etGRttGY",(0x58))),(mw2zn("VtAVssbYVAqY",(0x6))),(awi("eRWzzWbVbDbsbtqbYbXA",(0xef))),(V8f("XXXXqeXDYtYVYDAe",(0xb))),(zoY("XsecWVXqzAtDbWWGeDbVeftb",(0xa0))),(awi("RDRYDccG",(0x81)) .. awi("RtDYRfDc",(0x81)) .. awi("RtDbRtsq",(0x81)) .. awi("sDVbDeDc",(0x81)) .. awi("DVRffX",(0x81))),(mw2zn("WARDWseVRsDseVDsYsDc",(0xb0)) .. mw2zn("VVqsDsGcVDYscsRsbV",(0xb0))),(zoY("zttqtVzbzszczetWWcWAzR",(0xcb))),(awi("XDXYqcbG",(0xf1)) .. awi("XtqYXfqc",(0xf1)) .. awi("bRqzzGWq",(0xf1)) .. awi("XcbYeDYA",(0xf1)) .. awi("XVqWqc",(0xf1))),(awi("eztRXqWDWWYz",(0x6b)) .. awi("fVtbXYeczXYW",(0x6b)) .. awi("GDGAXYWAWXYz",(0x6b))),(mw2zn("VeqcYXVRRDGWVDVYXzVGbXzD",(0x26))),(zoY("sAcfffVVAbARcWsGffDqDXDV",(0x94))),(mw2zn("WsRsqsGVbVbsXVtstA",(0x80))),(br0fq("RRcsccRYRbRRftfzfq",(0x1f))),(WOio("tDWzbqbDbcqGYzVt",(0xa3))),(WOio("fAGVAAzfeRtAWqqsqfbtbeYf",(0x4e))),(mw2zn("cGseftVezqtXRbGYbX",(0x8f))),(WOio("zfqqeVXbzDzG",(0x1a))),(WOio("RVeWtRWs",(0x6e))),(mw2zn("zsbfGVDG",(0x6e)) .. mw2zn("AfDcAsDV",(0x6e)) .. mw2zn("AfXGYDXV",(0x6e)) .. mw2zn("RscDVcGG",(0x6e)) .. mw2zn("GVAs",(0x6e))),(br0fq("WDebWYYeXW",(0x7e)) .. br0fq("eDeeWzWXYq",(0x7e)) .. br0fq("zReXeYWVWW",(0x7e)) .. br0fq("qWzbWeWVWA",(0x7e)) .. br0fq("eq",(0x7e))),(awi("RWefGGtqzq",(0xa5)) .. awi("ebfARcWGGA",(0xa5)) .. awi("AfReWqDftX",(0xa5)) .. awi("GDRRzA",(0xa5))),(mw2zn("WYWXYzXeDRfscccszYAXWeGXAGRRAV",(0x2))),(mw2zn("GtWGVDfYYzAsAAtYDXGDWAzeRtGRXD",(0xec))),(awi("ctcscGRAccseDfGXGctRGeRYeXWReY",(0x35))),(V8f("fWsqRXRfAf",(0x66)) .. V8f("stDzfqAXfA",(0x66)) .. V8f("GqGzsfDcGt",(0x66)) .. V8f("RYtVAA",(0x66))),(br0fq("AXVRsGfsRYsfAAGDRGcRRzRXRA",(0xf6))),(V8f("qWAzbXcbceXRAcAWYWRWRYVq",(0x8c))),(awi("qcqqqfXf",(0xe5))),(awi("bYczVWGtseAbtsRAfzWzfzffzG",(0x9e))),(mw2zn("GczDesfsYVfsec",(0xa0)) .. mw2zn("sDsADDzVVsfVYV",(0xa0)) .. mw2zn("escsVstsqA",(0xa0))),(awi("XWRtVGGDsfceeqDYGtztGtGcbR",(0x91))),(mw2zn("bDeWVVYDVeWcReAqYDDe",(0x6a)) .. mw2zn("VzqsVGzXDVXXbbWsDW",(0x6a))),(mw2zn("cztbtGtefGsYGstqADRezfAqRs",(0x58))),(V8f("tzGDeXzD",(0x77)) .. V8f("GAWDXAeX",(0x77)) .. V8f("bRGGeetR",(0x77)) .. V8f("teWtXAzf",(0x77)) .. V8f("tYtfeV",(0x77))),(mw2zn("sGtVsbtcXqsGYfttWVRXcDAbbV",(0xd9))),(WOio("RRefeVtV",(0x6a)) .. WOio("fbXcWVez",(0x6a)) .. WOio("GDeWeAbe",(0x6a)) .. WOio("DfXczDtA",(0x6a)) .. WOio("feeYtW",(0x6a))),(V8f("cXfWsDAYAecsfe",(0xd3)) .. V8f("DcARfssRAfAscz",(0xd3)) .. V8f("sDAbAfczDW",(0xd3))),(mw2zn("seYRqeVXcXRYbGzAqGqsWtYWWz",(0xb2))),(awi("VfsbAAAWVA",(0xb1)) .. awi("VcAtAqVzqq",(0xb1)) .. awi("YXbcYAXDcA",(0xb1)) .. awi("sYAtAqce",(0xb1))),(mw2zn("GeAAqXDD",(0x66)) .. mw2zn("btAszeXG",(0x66)) .. mw2zn("qXVAAXRf",(0x66)) .. mw2zn("DeGVzeGD",(0x66)) .. mw2zn("tcGXtG",(0x66))),(mw2zn("btGqVGzRRGGbsbzcXDXDWeAW",(0x33))),(zoY("WfzAzAWD",(0xcd))),(zoY("cWDAGDADGcDtAbcXcRDecXVfqA",(0xd4))),(awi("cARzRsDbRXscDfADGctbebeqtY",(0x3d))),(mw2zn("cceVYtbzXAYGzWcVXDVXbcbDeb",(0x85))),(awi("RWRcDeDRRDAzfbcXtztReReftG",(0x35))),(awi("WfceVtffVGAWtYcGfqWWGVDszD",(0xa0))),(awi("ARcXccRqcYVDcssGfDGqtqtVGs",(0x4b))),(br0fq("ecYcXVWAqWVXzssAAsbqctYcfY",(0xfd))),(br0fq("XzbtzfbAbGssqVAzYXqWqsqcYt",(0x9c))),(awi("WfeqGcbsqtbc",(0x1)) .. awi("zceVGcXtXqqR",(0x1)) .. awi("zbWXGcXVXqqc",(0x1)) .. awi("XtXsXG",(0x1))),(awi("zqbWbczs",(0x12))),(awi("eYeXWAzttDGtXeXeXYzq",(0x3))),(awi("YtVqYfqq",(0xd5)) .. awi("YsXqzsVf",(0xd5)) .. awi("WYVbVWsY",(0xd5)) .. awi("YWqzzsYR",(0xd5)) .. awi("YRVXVc",(0xd5))),(br0fq("YVqAqqqs",(0xca)) .. br0fq("XsYWqRsb",(0xca)) .. br0fq("qtqzqzqs",(0xca)) .. br0fq("VeYWqAYR",(0xca)) .. br0fq("qYqfqq",(0xca))),(awi("cb",(0x9d))),(br0fq("WDeGecefWWzczXXDzDbt",(0x7f)) .. br0fq("tfebbtzeWszczAbezs",(0x7f))),(br0fq("tq",(0x5c))),(zoY("eRztWbWqWtqsttzezXXb",(0x52)) .. zoY("WRYXtAqGeGWWWGWGWR",(0x52))),(awi("bAbVqXqDYbYbqA",(0xe3)) .. awi("zGzbqbqfYWYsXD",(0xe3)) .. awi("qWXfqsqRVW",(0xe3))),(WOio("WA",(0x80))),(br0fq("ttGWffGe",(0x52)) .. br0fq("feGAGbeR",(0x52)) .. br0fq("fVfcfcGe",(0x52)) .. br0fq("tsGAGWtb",(0x52)) .. br0fq("fGGqff",(0x52))),(zoY("cR",(0x8c))),(zoY("YRXtbbbq",(0x62)) .. zoY("XbeXYbXD",(0x62)) .. zoY("bDXRbqtG",(0x62)) .. zoY("YceXqebb",(0x62)) .. zoY("XeXsXf",(0x62))),(awi("RWRsRscG",(0x8e)) .. awi("sYRzReDf",(0x8e)) .. awi("RWRRDtDY",(0x8e)) .. awi("AGRXRecq",(0x8e)) .. awi("RsRXDt",(0x8e))),(mw2zn("Gb",(0x3f))),(awi("VtYfscAzAAAAAt",(0xad)) .. awi("YXqAsAAbAVAGsz",(0xad)) .. awi("sVsbsGAWcV",(0xad))),(br0fq("VG",(0xce))),(br0fq("GtDbRVDADRWDtRfXfYGV",(0x30)) .. br0fq("RtesfVWzGXfWfsfcGt",(0x30))),(V8f("qfYYAzVYssVRsbsDADRY",(0xdb)) .. V8f("YzVYVRssszAYRWAWAV",(0xdb))),(mw2zn("YG",(0xe5))),(br0fq("ccADAsAR",(0xd)) .. br0fq("sRcXAGDY",(0xd)) .. br0fq("AzAqAqAR",(0xd)) .. br0fq("RbcXADcG",(0xd)) .. br0fq("AAceAs",(0xd))),(WOio("sA",(0x26))),(zoY("sVcRAtcAcRfDVRcXceAV",(0x90)) .. zoY("AVGsstGzVzAqAzAcAV",(0x90))),(zoY("eVWWzAze",(0x57)) .. zoY("zcWAWbtR",(0x57)) .. zoY("WtzczDze",(0x57)) .. zoY("tzWAWqWb",(0x57)) .. zoY("WsWfzA",(0x57))),(zoY("Yf",(0x62))),(zoY("RbfqGfGDGz",(0xb5)) .. zoY("GzfzRXfYGq",(0xb5)) .. zoY("fYGcRefVfV",(0xb5)) .. zoY("GzfVfsGc",(0xb5))),(br0fq("GV",(0x3a))),(mw2zn("AqeYDbtXeesYXtWeWftGefzsGAWADc",(0x71))),(WOio("eeXYbbYW",(0xad))),(awi("ftfsGsGcfR",(0x58))),(mw2zn("bzAeDGsDzVfDYbceRzWesGqDRs",(0xe2))),(mw2zn("DRDzDcRz",(0x59)) .. mw2zn("tGzWXcGe",(0x59)) .. mw2zn("DRAzbAbt",(0x59)) .. mw2zn("VDeWXcYW",(0x59)) .. mw2zn("DzecDt",(0x59))),(br0fq("Gb",(0x4a))),(mw2zn("DWbtfzVftGcDGRAcRcbc",(0xd1)) .. mw2zn("VeWezftGtRADXVeAYs",(0xd1))),(mw2zn("WX",(0x7f))),(mw2zn("YXfszDsesqeDefeXRXXsbDXeXY",(0x7c))),(br0fq("WWebetezeY",(0x74)) .. br0fq("eYeezseseR",(0x74)) .. br0fq("tztszXWqef",(0x74)) .. br0fq("eYeqeDeX",(0x74))),(zoY("fq",(0x1f))),(zoY("AfsRVtscssVVVAAAVfAD",(0x82)) .. zoY("VDVecGVfVWVVVeVqsW",(0x82))),(WOio("Wb",(0x76))),(V8f("bzbAXbXsYVcWsqRtVWVsVssYcq",(0xf5))),(mw2zn("stVqGDXt",(0xca)) .. mw2zn("bzqYYDqW",(0xca)) .. mw2zn("stGqqRDz",(0xca)) .. mw2zn("RebYYDfe",(0xca)) .. mw2zn("VqzDbz",(0xca))),(V8f("tR",(0xa9))),(zoY("sbDqRfRDRzDWDR",(0x1d)) .. zoY("VcDeRRRRRWGfDe",(0x1d)) .. zoY("ARDfDcDRRb",(0x1d))),(awi("WA",(0x10))),(mw2zn("fYzeXceXbRbDbtGsVYGecctXGD",(0xd6))),(zoY("XWqVVRVG",(0x7c)) .. zoY("YeqtsWcW",(0x7c)) .. zoY("qAYeVcVG",(0x7c)) .. zoY("bsqtstsA",(0x7c)) .. zoY("qzqbVR",(0x7c))),(br0fq("Xz",(0xa5))),(br0fq("tcGDGsGRtt",(0x5d)) .. br0fq("ttGAWWtWtX",(0x5d)) .. br0fq("fRGWeftGtY",(0x5d)) .. br0fq("ttGGtqGf",(0x5d))),(WOio("Wb",(0x80))),(zoY("DsGAfzAzDztAeXtXetXezDtttetstf",(0xb8))),(br0fq("WDeYeRWb",(0x7d))),(mw2zn("VWWbcbGqGX",(0x3f))),(V8f("AeAAcADb",(0xce)) .. V8f("RRctRWcX",(0xce)) .. V8f("AeAYczcR",(0xce)) .. V8f("cbAfRWDD",(0xce)) .. V8f("AAcfRz",(0xce))),(V8f("eV",(0x86))),(br0fq("qsXcXYXA",(0xbb)) .. br0fq("bAqzXDVX",(0xbb)) .. br0fq("XeXbXbXA",(0xbb)) .. br0fq("YWqzXcqD",(0xbb)) .. br0fq("XVXGXY",(0xbb))),(zoY("VR",(0x93))),(V8f("cfRYDYGe",(0xb1)) .. V8f("fsRDDGDW",(0xb1)) .. V8f("cfRbDtDs",(0xb1)) .. V8f("DeRcDGGA",(0xb1)) .. V8f("RYDcft",(0xb1))),(WOio("Yq",(0xc4))),(WOio("qXbGqcYVVAszVs",(0xbf)) .. WOio("YAbVqsYsVccGVb",(0xbf)) .. WOio("XDbYYfqsVD",(0xbf))),(V8f("Vf",(0x12))),(zoY("DGGbfeAezstfeqXXWetbtXtXtA",(0x39))),(WOio("VWAqDzRz",(0x1c))),(V8f("YDYDcW",(0xff))),(V8f("YVVeADseAzsqsfAYcYDe",(0xd1)) .. V8f("YDsesqAzsDceRRARcW",(0xd1))),(WOio("ez",(0xa9))),(zoY("DffRGttcts",(0x3a)) .. zoY("fsfsRceetR",(0x3a)) .. zoY("GDGeRGefeW",(0x3a)) .. zoY("fsfWfYtD",(0x3a))),(zoY("fR",(0xa3))),(br0fq("YXqYqzqqqAVzYDAXVXVV",(0xc7)) .. br0fq("XqXRVVYsYeVzVWVsVe",(0xc7))),(V8f("RG",(0xd1))),(V8f("VeVAcqsAARsGAYctRtDA",(0xc8)) .. V8f("VqsAsGARAqcADXcXcc",(0xc8))),(V8f("Xq",(0x4a))),(V8f("zzzRbXzDbeXtXtXAYs",(0x28))),(WOio("WqtDzAtRWbXXXbqfYf",(0x7d))),(zoY("ADsVVqsAsDscVsVqVY",(0x1))),(br0fq("VqXfqcYRYbYVVzVD",(0xca))),(zoY("bRYbszsAsqsA",(0xfc)) .. zoY("qDqXARsbsYVe",(0xfc)) .. zoY("XbqtVRVG",(0xfc))),(awi("GWfftVtDtstteczezeeY",(0x26))),(br0fq("DGDeRfDeDefXtADfGbGtfG",(0x2d))),(br0fq("YVYGVesq",(0xe8))),(awi("ztbYbsbYXX",(0x8))),(WOio("AtVXAGccctRqRVGGfA",(0xfb))),(WOio("RstetAzcWzWGXAbW",(0x71))),(awi("fWGYtVfb",(0x5b)) .. awi("fXGztWtA",(0x5b)) .. awi("GXGstWff",(0x5b)) .. awi("GXGRGbfR",(0x5b))),(awi("VzsVsssYAbstYeDzDXDefsGefVDD",(0x67))),(mw2zn("cYcRWWzssDqezAtefqfRVe",(0x1a)) .. mw2zn("XfeYfsVGGXRcAWczXRRW",(0x1a))),(br0fq("AeszVGsWsq",(0xf3)) .. br0fq("sqstcVsVsc",(0xf3)) .. br0fq("VWVVcbAXsD",(0xf3)) .. br0fq("sqsXsRsb",(0xf3))),(zoY("XW",(0xfa))),(V8f("fRGXtXeG",(0x83)) .. V8f("eYGctDtt",(0x83)) .. V8f("fRGWGftY",(0x83)) .. V8f("GGGstDWV",(0x83)) .. V8f("GXtstf",(0x83))),(WOio("zY",(0x85))),(WOio("DYGqtWtzWsYttfXYXAqVqA",(0x61)) .. WOio("fzGDXYzszqzsWGXAtsbb",(0x61))),(awi("ztWfbcXzXAXAXt",(0xfd)) .. awi("WXeAbAXbXVXGbz",(0xfd)) .. awi("bVbbbGXWqV",(0xfd))),(mw2zn("cA",(0xc0))),(mw2zn("ebXszGce",(0x2b)) .. mw2zn("RYcVcGVz",(0x2b)) .. mw2zn("ebWsAfzW",(0x2b)) .. mw2zn("bXsVcGtt",(0x2b)) .. mw2zn("XsGGAW",(0x2b))),(mw2zn("YX",(0xf))),(br0fq("qWzczDbfbVAeYsqAXDqeYX",(0xa4)) .. br0fq("zqzbsWqbXeXVXAXGctsW",(0xa4))),(mw2zn("YtXVztssqW",(0xf8)) .. mw2zn("WtGsVzRsee",(0xf8)) .. mw2zn("RetsRzbVXt",(0xf8)) .. mw2zn("zVbeYsee",(0xf8))),(mw2zn("sX",(0x5e))),(br0fq("tYGsGXGV",(0x59)) .. br0fq("fVteGcWz",(0x59)) .. br0fq("fGGWGWGV",(0x59)) .. br0fq("etteGstc",(0x59)) .. br0fq("GqGDGX",(0x59))),(br0fq("tV",(0x47))),(zoY("GqDGDGRfDtVeDzGAfcfeGY",(0x26)) .. zoY("RWDbVAGbRGRVGWGYcVRz",(0x26))),(awi("DGfqRAGqGbeeesWtWteq",(0x37)) .. awi("fAfqGeGbtAtqGcWczX",(0x37))),(awi("VW",(0xcb))),(WOio("DbeReAWGzc",(0x70)) .. WOio("fzesWezXzf",(0x70)) .. WOio("GYteWXzAWt",(0x70)) .. WOio("fzeWtDWs",(0x70))),(WOio("cb",(0x10))),(br0fq("VeXAXRqDqYRtsV",(0xc3)) .. br0fq("qqXsXDYeqsqYRX",(0xc3)) .. br0fq("YbqeqVqAqGRtsG",(0xc3))),(zoY("fVDWRAReRY",(0x1f)) .. zoY("DGDYGeDcRW",(0x1f)) .. zoY("RcRGGXDbDR",(0x1f)) .. zoY("DGDRDDRY",(0x1f))),(WOio("VR",(0x28))),(V8f("scAbDtcbRqcsReRADAGb",(0xae)) .. V8f("AtcbcsRqRtDbfGRGDX",(0xae))),(V8f("ef",(0x94))),(WOio("fADGDeGDGAtRtftezt",(0x35))),(V8f("AbAqAYAGRzcfcDGe",(0xbf))),(V8f("WXWteGXz",(0x5d)) .. V8f("WWWbWXWD",(0x5d)) .. V8f("eWefWXbs",(0x5d)) .. V8f("eWeczzbc",(0x5d))),(V8f("bRbYXqqVqcVGcfqRYAVfVqVfAYRW",(0xe9))),(WOio("fzfWfbXDzDtWWXzDXsXD",(0x4e)) .. WOio("DDcYDseqestGzAqsqq",(0x4e))),(awi("YeYVXRVVVqAzAccWcWAV",(0xa5)) .. awi("YRYVVzVqsRsVVDcDRY",(0xa5))),(WOio("eD",(0xab))),(br0fq("qWXbXtXzXYYtqA",(0xb4)) .. br0fq("qGbGXWXWXVVbYX",(0xb4)) .. br0fq("bAXRXcqWXA",(0xb4))),(br0fq("tD",(0x63))),(V8f("ztqbeDeDXW",(0x5f)) .. V8f("tceGeYeGzV",(0x5f)) .. V8f("ebeszVYWWt",(0x5f)) .. V8f("WRqcWqWD",(0x5f))),(WOio("bGqXVDVqst",(0xd9)) .. WOio("YVqtcqsRsX",(0xd9)) .. WOio("qRYVcWszVc",(0xd9)) .. WOio("YVqcsAVt",(0xd9))),(br0fq("qz",(0xb7))),(zoY("ARsfVqVXscVAVbARVRAG",(0x1)) .. zoY("VGVzcsstVtVAVGVtst",(0x1))),(br0fq("ss",(0xed))),(br0fq("fGbDzYttzRzs",(0xd2))),(WOio("DAfReAec",(0x5c))),(awi("sVRbtqeYqGeGbWVcXXbtAbYWXVRW",(0x1d))),(br0fq("GbXAzRtqqq",(0xd8)) .. br0fq("zbGRWAqctc",(0xd8)) .. br0fq("bRzWGGbbqz",(0xd8)) .. br0fq("GqbAXYsXcD",(0xd8))),(br0fq("XWzXWszszebYseqbXAXDqtAAYsAe",(0x8f))),(zoY("szARcVAtctAqftfGDcDbDeseGVsV",(0x15))),(awi("fYeWXbqXcDqDstDsAzVfGWRtAqet",(0xcf))),(V8f("DtebzsfXWYXeGY",(0x19)) .. V8f("tfDXebzAfRXVWz",(0x19)) .. V8f("VVqDzczAGWXW",(0x19))),(zoY("DsGqfqfqGAfRAqDefeefeGXYWWbX",(0x32))),(V8f("eftzbttWtcebWAqzWXecWGWcbzqR",(0x4b))),(mw2zn("eVeRsXfzfXfYWAWGeDtfeefWGXGX",(0x1e))),(awi("cbcRcVDXRqDARY",(0x80))),(br0fq("GcGeGbGYeRGVtqGftfte",(0x49))),(mw2zn("RWzReYGtscYXDR",(0x26))),(WOio("DcfsteeW",(0x65)) .. WOio("GVfeeGWG",(0x65)) .. WOio("fzGttqeW",(0x65)) .. WOio("RtfeeDtY",(0x65)) .. WOio("fAfXte",(0x65))),(zoY("WG",(0x43))),(V8f("qtqssXYsVcYfVqVGsGcs",(0xe9)) .. V8f("qXYsYfVcVXsscbsbsA",(0xe9))),(awi("tY",(0x49))),(WOio("ARVzAYAGRGRscGRtfbectfYftYYY",(0x5))),(zoY("VWAVcAAcADAW",(0x96)) .. zoY("cecsAGAzsYcX",(0x96)) .. zoY("cGcGAcAtAe",(0x96))),(br0fq("WAtDteeetsWzeXWsXWzqzbzqzfzVzV",(0x67))),(V8f("RXRYscGfGtcteXffRstttcDR",(0x36))),(zoY("qYfzDbsGRqRYssGtRV",(0xbd)) .. zoY("qqRYGqseDYGGsVDVDA",(0xbd))),(mw2zn("RGRDtseYReqXGRzsVWVXWtVGzs",(0xb3))),(br0fq("qDqVqWqVcVVfYbRYsXstVWsqVf",(0xc0))),(WOio("fzRqGqfqAtzRtVYsecXfbqbtqA",(0x3e))),(WOio("ctcXcGAcRtDqGVfGeA",(0xb))),(zoY("zstAeRtteteDzDWAzzYfttWeWcWsWe",(0xc7))),(mw2zn("qVteWqWfeXADzzGcYz",(0xf9))),(V8f("ecesWDWsbRYqbXzfXYYDXbqVqtYAVc",(0x16))),(awi("AWsGGRRGRAeVDADAzW",(0xab))),(awi("cbRqeWGXfVWG",(0xaf))),(br0fq("DbcVtRffRADWDt",(0x1e))),(br0fq("GXDsWDtGfcGzGe",(0x3f))),(awi("DRGXzXGXttXe",(0x8c))),(V8f("fGtbtRWR",(0x80))),(mw2zn("sfbRsDsAWYczAeDesscGeczG",(0x4e))),(zoY("YYbqbbbWtAqX",(0x63)) .. zoY("bzbAetYGbcbs",(0x63)) .. zoY("XWXRXDtDqRXX",(0x63)) .. zoY("bzXAbb",(0x63))),(WOio("DbGDtGtebe",(0x5d)) .. WOio("DYGDtWbfzz",(0x5d)) .. WOio("GbfqeGtetR",(0x5d)) .. WOio("cXRftsectV",(0x5d)) .. WOio("fe",(0x5d))),(zoY("sXAbcAAbfVVYcYRqsRfcDY",(0x14)) .. zoY("cAcXAeAqfVVzctRADXRD",(0x14))),(awi("teestGeAWszXbWbtzq",(0x13)) .. awi("tAeXeVzWzVbqWfbV",(0x13))),(awi("bYbcXfqsqRbs",(0xf1))),(br0fq("YqbVbs",(0xb4))),(zoY("VtAtAGAWAzcYftGcRVRWDDRX",(0x15))),(V8f("YzVXVtVAcDfAAzAGAGDz",(0xd2))),(awi("YDYcstsqYzXqAbARcWRqAX",(0x94))),(br0fq("eWGAGDtctceYqzbWeceDWfWV",(0x61))),(zoY("GqDfRzRsVVfzDtfAGXfD",(0x24))),(V8f("WDzGzAbbYYAbqqqYqAYzsb",(0x11))),(WOio("VecXDeRtGcceRWtXeGzbWb",(0x20))),(awi("DADVfDGzDtczteeWtGWztq",(0x37))),(WOio("qbYbqbsVVeVGGbVeRVDVRsfY",(0xd0))),(WOio("WtzGWAqWYzXAqfqYYX",(0x89))),(mw2zn("fVAefVqtAcXXssVeGsbW",(0x88))),(V8f("tzeXeteAbDYAzDzAbtbsXRXcVY",(0x2d))),(mw2zn("sbfYXVVAWGfczetWDXWX",(0x9e))),(zoY("WbtRtXzYWVYsetWeWXWbzf",(0x4a))),(zoY("AWsVVVVXVeszGfsDAAAtcccc",(0x6))),(V8f("qeYzqfYVAcDVVDAeAbAWAsRefY",(0xcf))),(zoY("YDXGXcbWXAtcqfXYXYYqqV",(0x61))),(WOio("bVssVRczctfbGeDVfVGsGY",(0xed))),(awi("GWGttXtcfVRcesWVWYbbWs",(0x1f))),(awi("RVRqDcfecfAefcGctttsWzGs",(0x40))),(awi("bXbzXVXfzcefqRVqVVqf",(0xd5))),(WOio("WAeRzqzqWtbAtcXVqzYesfsf",(0x79))),(mw2zn("bWAXzqAVDsfsXGAeWWXXfb",(0x2e))),(br0fq("bfzczsbVbbbfbbAeVtXsXcqRqq",(0x9a))),(V8f("GqtVtztDbtqDWVzAWfzYbeqY",(0x41))),(br0fq("cYssAqcqcecDtYfqcGReDWRR",(0x5))),(br0fq("RbcVcXcXtVfYRtRWDzRD",(0x10))),(br0fq("ffRsDeRXRAfVDRfGzVeYGtGWtzGD",(0x2c))),(zoY("DYGGfcGefDGXtYXczftYtYtqeV",(0xb6))),(zoY("DDfRfYfAfcGXeqXczftYtYtqeV",(0x36))),(br0fq("XfVAqAXRbfAcVAqzqXYqYt",(0xae))),(V8f("WqzVzzzDYtsDXRqbXDqAsR",(0x18))),(awi("RqRbDsDGcRsGGGttGftbebtV",(0x42))),(mw2zn("XXqGcYftRAsYAAsXARqYYD",(0xe7))),(awi("qeXGYbYAXYzAVGscAYcWcXcGsR",(0x9e))),(WOio("XRqGYWDbAeAVcVAsRY",(0xd7))),(mw2zn("WtsGGRqAVcszYbbzXtVGcRqV",(0xa2))),(mw2zn("DDRXXcfWeAzXcqVfYbeRWWDcVW",(0xb9))),(V8f("zRbfbsXzVqczYeqDVzsq",(0x9))),(awi("sqsbAsAGVRqGcDRGDGfqGtffDs",(0x69))),(awi("fffRtetYfbRYefWVWsWRbqWe",(0x1a))),(zoY("sRffDAsVffGebXVWRYRecbGqRc",(0x41))),(br0fq("btYWYYbRsWcDeqqeAVcbqGADRb",(0x21))),(V8f("eVtDDcWRWRGecWXDXetfYcXAWW",(0xef))),(V8f("zWWYGXbqbqtcRRYsqWWsYXqtzG",(0xd5))),(mw2zn("GVcRfXYsfGAb",(0x25))),(mw2zn("YsXDAsGtWeWz",(0x82)) .. mw2zn("eAsGAscteWez",(0x82)) .. mw2zn("qccRssYeYetz",(0x82)) .. mw2zn("ezXtWz",(0x82))),(V8f("RzcDRYRsGe",(0xb4)) .. V8f("cGcDDXfcWb",(0xb4)) .. V8f("cqfseqRbDt",(0xb4)) .. V8f("RWDbRG",(0xb4))),(zoY("YDXGbYXY",(0x67)) .. zoY("bctcYAbb",(0x67)) .. zoY("XRbWXRXR",(0x67)) .. zoY("tfqDXAXt",(0x67)) .. zoY("bYXG",(0x67))),(br0fq("eWGqtttWeb",(0x61)) .. br0fq("bXeVtftWet",(0x61)) .. br0fq("GeGebGWftY",(0x61)) .. br0fq("GtteGc",(0x61))),(br0fq("VbDqRqstGffsXcAqfDGscbGWts",(0x66))),(mw2zn("RecDcsbXbefG",(0x24))),(mw2zn("AefVWzeAXXbRcYYD",(0xd7))),(mw2zn("zXADAYGD",(0x27))),(WOio("cXVscVcYAcDRRAfRfV",(0xf9))),(mw2zn("eszXXezDqsYbftqG",(0x44))),(V8f("fzAXsGAsAcDz",(0xd2)) .. V8f("VAsqAVAqcfDb",(0xd2)) .. V8f("VGAesRAqDstq",(0xd2))),(mw2zn("YVtDRzbAAzzeYYfzWcWsYqDVGY",(0x56))),(V8f("RXRcDbDcftGzfGtG",(0x94))),(awi("DYfDfXDG",(0x6a))),(WOio("bYscsqVecsAfDRRWDA",(0xe7))),(awi("DDDcfqGXGDeWWtGD",(0x47))),(awi("YqYRVAYW",(0xd8)) .. awi("qXXGzqVb",(0xd8)) .. awi("YDVeYGse",(0xd8)) .. awi("YsYGXRzG",(0xd8)) .. awi("VAVV",(0xd8))),(mw2zn("DcbsfAGRsRtsGAbebzXXfbeYzt",(0xb1))),(V8f("fVfWGAet",(0x96))),(mw2zn("WzbttRVcqqqXstRGVV",(0xb3))),(br0fq("YqbGXsqAqfYsVtYA",(0xbf))),(WOio("WDtXtcWX",(0x74)) .. WOio("ecXezqzq",(0x74)) .. WOio("tReVetWf",(0x74)) .. WOio("XfzYeqWW",(0x74)) .. WOio("eYtX",(0x74))),(br0fq("GfWcbRtRXeYbDzefqXYeWRqAVe",(0xde))),(br0fq("tAGqGsttGRtceztYtX",(0x52))),(mw2zn("RsGcGDzGteWWDbGX",(0xde))),(V8f("ebefWtbV",(0x5d)) .. V8f("WXzcYbzq",(0x5d)) .. V8f("tDesWcWs",(0x5d)) .. V8f("eeecbfYc",(0x5d)) .. V8f("WtzW",(0x5d))),(awi("tqWeqzWWzWYD",(0x61))),(awi("qbqWqDYRVbssAYVb",(0xc0))),(br0fq("fbbAWRGqXqzDtXbWXRezqtqYWzXGYb",(0xc8))),(br0fq("XWWzWszz",(0x8f)) .. br0fq("YzbXWszz",(0x8f)) .. br0fq("WezzYDXR",(0x8f)) .. br0fq("WeWzzbWf",(0x8f))),(WOio("XGqbYtsV",(0xd4)) .. WOio("zfbWYtsV",(0xd4)) .. WOio("qRYbWbce",(0xd4)) .. WOio("qRqbqDVz",(0xd4))),(br0fq("stqeqYYeRXsYYcVX",(0xcd)) .. br0fq("XGYeccsAYzYXVqVt",(0xcd))),(V8f("WVztbbzYXqXWYX",(0x33))),(br0fq("cGsVsAAcAX",(0x1))),(V8f("bzXXXtXAVDcA",(0x1e))),(br0fq("DGRVDVRXDfDqDA",(0x2b))),(zoY("bVYWqbYDqY",(0xf1)) .. zoY("YsYqqtYbqA",(0xf1)) .. zoY("bsqzYcqzqG",(0xf1)) .. zoY("YDYW",(0xf1))),(mw2zn("GWbtAtzGXDtRXRqAGAfc",(0x21))),(V8f("DV",(0xf3))),(br0fq("AWVcscVVAesssD",(0xee))),(br0fq("GcbVbGtcbYXReqVbqGWYYbYz",(0xdd))),(mw2zn("VWXsYDVeWAReeqtRYe",(0xea)) .. mw2zn("WzXstGRbYcqeDYbDVz",(0xea))),(awi("qXRWRtDXDccV",(0x85)) .. awi("AfcbRtDbDVRt",(0x85)) .. awi("czcDRtDbRADX",(0x85))),(br0fq("YAXzXXqqqt",(0xbc)) .. br0fq("AtYYXcXcqc",(0xbc)) .. br0fq("XAXRqYqfqt",(0xbc)) .. br0fq("XYXqXR",(0xbc))),(WOio("GVRzDeGfGf",(0x34))),(V8f("cRczVzDzDVsYDbtzADDceYRe",(0x51))),(br0fq("eXeYeXeA",(0x73))),(awi("DcGbzbGbGGXtWztbqADffc",(0x60))),(WOio("bRqfsWsbsbcVcVRsst",(0xda)) .. WOio("bRqbDfcYsqAWAzRs",(0xda))),(V8f("XGqXYYYYVXsD",(0x7)) .. V8f("AfqqVVRzYqYG",(0x7)) .. V8f("qeYzqfYVAc",(0x7))),(WOio("tszXWGXzXsYzYDYqDX",(0x95)) .. WOio("tszGqzYtXcqsqqYq",(0x95))),(V8f("tseceqWtXz",(0x5f))),(br0fq("DVtXWqfWXtXbGXXYzbtzXtXYezbGqb",(0xb8))),(V8f("bYXsXbXfsecfYqsVDzVRsRAzsVRW",(0xe2))),(mw2zn("XfDVDbsGVsWtAeRsRzetYDzqfWVG",(0x35))),(mw2zn("fWbqARtezXYfXesYGGRftXWVDfse",(0x2b))),(br0fq("fGRVRADcDX",(0x31))),(mw2zn("fqtsfsbWcqXDqfWzGeGVcGAX",(0xd4))),(awi("tYezeRtA",(0x41))),(br0fq("sffbtAADGzeq",(0x82))),(mw2zn("tRXfYzDq",(0xed))),(br0fq("bcqtbGqcXfqzYqqRYRVqcXRX",(0xb9)) .. br0fq("VfseszsXsRsDAVAAADcVcGRz",(0xb9))),(awi("RYDcDefqfcGsDX",(0x63)) .. awi("DtDcDffVRXGstz",(0x63)) .. awi("fWDfffGYtz",(0x63))),(awi("ctRbcARGDbfWcf",(0x7a)) .. awi("csRbRYDeAffWfR",(0x7a)) .. awi("RcRYDYftfR",(0x7a))),(WOio("sbcbAGDz",(0x15))),(awi("sRsVfGADRqtqRqDeWW",(0xbb))),(WOio("tXbcbcXXtfec",(0xf))),(br0fq("sVVbVVYG",(0xe0))),(mw2zn("AWfYsGeGcRtbcYWVADYRXeWW",(0x83))),(WOio("RcfstGeftRzcWAbAXb",(0x59)) .. WOio("GDDGtceDeYzsWRXc",(0x59))),(br0fq("DRRGRXfADffYft",(0x2b))),(mw2zn("zfcXGAVeXqDDWt",(0xda))),(awi("ttGbXRzYzfYVbtWssWXqbsAD",(0x2f))),(V8f("cscAcfReDzfD",(0xb9)) .. V8f("AVDtRqRRRbDf",(0xb9)) .. V8f("cfRzDtRqDt",(0xb9))),(br0fq("tDttGqectGeVee",(0x5c))),(zoY("RsfttReWeqette",(0xbc))),(zoY("YWWVzzqAWAtq",(0xb3))),(zoY("YAXqXqXs",(0xe3))),(WOio("fWfWDeDDReWb",(0x3a))),(zoY("DWDqDsDeAWRRRfRARDRG",(0x30))),(WOio("YGqfbfXsXGAeAzVAVsfc",(0xbe))),(zoY("RXfqGWcGRsfqGbGXeGeWeqzVezeAtX",(0x33))),(WOio("tseVtWteqeXV",(0x98)) .. WOio("eYtVeWqeqsXc",(0x98)) .. WOio("eXeseGqeqzbA",(0x98)) .. WOio("eGesYe",(0x98))),(awi("bcXcXGqRqsYVVfsYsXAt",(0xc2))),(WOio("XRYYsYDAsDAcczVDsfAz",(0xe3))),(mw2zn("XVqqDesWRDecDXfbDezGzV",(0x93))),(awi("tsebtAebWzWAWDWW",(0x22))),(V8f("RfRsfbfb",(0xca))),(br0fq("YsXDYXqsYDYqVqVAVRsbVG",(0xc8))),(V8f("sRAbAccXRXGq",(0xc0))),(V8f("qeWbbWYVYfXWXsbGqX",(0x2d))),(WOio("qsYYXebRRADf",(0xc3))),(awi("tqeztAeRefWsWc",(0xe))),(awi("eRWzWAbqzRbsXGXDqbYtVX",(0xc6))),(awi("zGzzbRqVqG",(0xdb)) .. awi("bAXzbGqtXD",(0xdb)) .. awi("XYXXXsXXqc",(0xdb)) .. awi("zWXAqcqe",(0xdb))),(WOio("bRqYqYRAAbcV",(0xd3)) .. WOio("YsYcqqseVAcW",(0xd3)) .. WOio("XeYDqAsAVWcc",(0xd3))),(awi("GXtYtctRtezeWYeYbGbWXRqYbG",(0xfb))),(WOio("GGRADtcYzqWbeeezts",(0x46)) .. WOio("fDRRRqRtWAXAqRqW",(0x46))),(br0fq("AsVRAbDsccAYcYczcGDfRXcsDYRcRD",(0xf8))),(zoY("XDYfqAzYbqsfsXsfVbsRszVq",(0x77))),(WOio("bcVXssVRAbAR",(0xe8))),(br0fq("zAzWWAWsbezfqXXtbsXWXWXf",(0x8a))),(WOio("AYVDAcAWAVDY",(0xfd)) .. WOio("sbsRcfAAsWRt",(0xfd)) .. WOio("sAsAcAAsAb",(0xfd))),(V8f("qVqqetXcYYWXVesbzc",(0xd8)) .. V8f("qYbGtGXAbsWYVsYDzA",(0xd8))),(awi("qtVbcXsYYDDt",(0xc))),(zoY("VRDVDRRz",(0x1e))),(mw2zn("ReGffftXesGGet",(0x2b))),(awi("AsctAVAt",(0xa7))),(WOio("eRXWbqbDYc",(0xa9))),(zoY("AsVVsqVGccAsVGctcqAVAsssAYcecb",(0x9))),(awi("RYRfRqcffAGzGftbfG",(0x5c))),(br0fq("DGRVDVRcRGDGfA",(0x2b))),(WOio("WWzRWGXfXf",(0x8c))),(WOio("fsDXDcfWGRtftA",(0x35))),(zoY("XRqVYbYYqssfsqsWcesRVYsGsRVtst",(0xf8))),(br0fq("WVtGWXWWWb",(0x78))),(zoY("qcXzXVbsbDqRYXYqYV",(0xe7))),(zoY("fqGbfVGW",(0x2e))),(zoY("AGVsssVYcRVbVDVGst",(0x80))),(br0fq("WYeWeXefWs",(0x76))),(zoY("GXcXADftVAVqeVYbqVetYGqV",(0x76))),(br0fq("zbYsqAbesqstXtAzVX",(0x17))),(awi("cGRGDzfYfbfRGYfz",(0x60))),(awi("WGzGbzXYXbXRqYXz",(0xf0))),(V8f("DtAVYfRWRtsbDRffAXDAGXcR",(0x55))),(WOio("fsGsGDeG",(0x4d))),(zoY("sbcbAbAf",(0x12))),(zoY("zbXzbeWRbRqWWXWbeW",(0x95))),(V8f("RXDAfWtW",(0xaa))),(mw2zn("fGcWAGADDXeDDetqGcfWDAqsYXtcAY",(0xc6))),(br0fq("bGbzbebDbYbDbGXWYVqcqzqbYqVeVb",(0x9f))),(br0fq("RWGVteDzWWzq",(0xa6))),(WOio("bsqtYzVAsfDAGRfsRcRDfVcRfWeeeGzqWbWqbWXsYVqWqtssVYAVAAARReVqGVfefRXceXzczAqDbtbX",(0xd1)) .. WOio("XzYDYYVfsDVeAtcWDRRfGqGRAAzfWfYezRWXXfbbzWbzqqVbsGcscDsDGDRYfcDeDWeeezWfWbWfXbXX",(0xd1))),(WOio("feqqqttXXsqYXRzXzYcWRRzR",(0xeb))),(br0fq("bYWtWbWt",(0x86))),(zoY("DWVsAYDbAc",(0x61)) .. zoY("sGDeAVcRRc",(0x61)) .. zoY("ctsqDeAVVq",(0x61)) .. zoY("YzYz",(0x61))),(awi("RGzVGRfGXz",(0x89)) .. awi("WGftGVbcez",(0x89)) .. awi("GWfRbetqGV",(0x89)) .. awi("AscY",(0x89))),(V8f("bXbfbGbsXbqVVeqYYtYAVtsWsWAtcV",(0xec))),(mw2zn("RYtYXetbzYce",(0x30))),(WOio("YqbVbqqY",(0xb8))),(mw2zn("fYbfGeADYbVs",(0x18))),(WOio("VtffGX",(0x24))),(awi("GzDbzAeqGWXYtstDYW",(0x6c))),(br0fq("bqqAXD",(0x90))),(zoY("RXscAAGWAqVA",(0x6e))),(WOio("DecDRb",(0x53))),(zoY("cXGbGeAWGsGtDcVsAz",(0xd6))),(WOio("VefDGb",(0x23))),(WOio("bGzeWsqADqfDczRYGzDecWsRfscAbs",(0x49))),(zoY("WbbVWX",(0x49))),(WOio("GWVsXttcXtqX",(0xdd))),(awi("DVRGGY",(0x4e))),(awi("bbXbXVqRqsYeYRqV",(0xdb))),(WOio("tXebWYzqtztzztqXYWVGRXARcfAq",(0x85)) .. WOio("tetGWcqVXAbzYWzDqbVcsVccAXfc",(0x85)) .. WOio("XWtszYYcttecWGWczbRRDWfAfWGX",(0x85))),(V8f("fDfsGtGqAqssXqAWVGqc",(0xa7))),(zoY("YqXfXzXsXAbWbqbW",(0xe1))),(zoY("eftYtbeDXtbVbceqWsWRYqWYzDWD",(0x43)) .. zoY("eAeRtVbztstVtsbfzGWVWcztWqqt",(0x43)) .. zoY("bseAebXtXzXtXbXVqGqGqeqXqYYD",(0x43))),(awi("VAAzAftVWXYVzRXGsz",(0x4a))),(zoY("zAeAeYtXeftftAtq",(0x43))),(br0fq("AWscAtAsfbGbGscqccRttfRGDYfs",(0x6)) .. br0fq("sfAtsRfccccbccGfDeRbRsDRDWeR",(0x6)) .. br0fq("RcAqctDRfXfRGVGbtetztstAezeV",(0x6))),(awi("RzDYfXbeXfceYXsVRR",(0x11))),(br0fq("YYXGqqqAqzYzYzYG",(0xbf))),(zoY("WWzzztzetbebeYbWbXXVtWXcbsbebRYWqWzsYYYfqz",(0xd9)) .. zoY("qXWqzYzWXcbGeYtAXcbceeeteeezesWRWGWYWtWezG",(0xd9))),(mw2zn("ftVbDGAsVGtXVAtfcb",(0x25))),(mw2zn("GeetGzszRXRbcYXb",(0x6f))),(awi("zYbDXsefYtYsVWbzbRqtsGARcXcW",(0xad)) .. awi("tbXWbRqzqRqzzAVeVRVsXDctctcq",(0xad)) .. awi("tXeqeDWsWDzzbbbbXbXGqRsRAAVs",(0xad))),(WOio("zcqcqWXtzXebcfcYXt",(0x15))),(br0fq("VVcVDYsYfqGGXRqR",(0x6a))),(mw2zn("RsYeVsqesVWzcDseWsVtfVAtYsbz",(0x8))),(zoY("XAWszYVGbc",(0xa2)) .. zoY("zzWXXXWbeb",(0xa2)) .. zoY("XDtYWsbVzV",(0xa2)) .. zoY("WYXzzAzG",(0xa2))),(br0fq("RDeYWDsfDR",(0xab)) .. br0fq("WbWbDWzztc",(0xab)) .. br0fq("RAtWefDVWY",(0xab)) .. br0fq("tXRDWXeGDD",(0xab)) .. br0fq("WYWb",(0xab))),(WOio("DDsYsAGcsRqVtGqqXVWWtWeD",(0xb9))),(V8f("RqDtDWDAfcGzGDGYWt",(0x88)) .. V8f("DbDefXfefeeWbWtqtY",(0x88))),(br0fq("XYAWcfWV",(0x35)) .. br0fq("XWcDsVqz",(0x35)) .. br0fq("VVVDXRcb",(0x35)) .. br0fq("sAXVcccV",(0x35))),(awi("RfetVXsGfD",(0xec)) .. awi("sVAeDfADVR",(0xec)) .. awi("YcDYAzsfGe",(0xec)) .. awi("VtVefVAA",(0xec))),(V8f("tYetfqbAWWGDXVXqtDYVbsWY",(0xed))),(awi("DYDYGXGzGGDR",(0x61)) .. awi("DYDYfVfDDecq",(0x61)) .. awi("fsGzGqts",(0x61))),(mw2zn("Gsqbcbst",(0x41)) .. mw2zn("AXzYeXft",(0x41)) .. mw2zn("cWbWRbsX",(0x41)) .. mw2zn("GWcbezbY",(0x41))),(WOio("sYGXDYqf",(0x7d)) .. WOio("stfffcAc",(0x7d)) .. WOio("RYGzcDDW",(0x7d)) .. WOio("DGVGRGDe",(0x7d)) .. WOio("szftRc",(0x7d))),(V8f("WeefzWWfWfXGVGXeXqqzXsqsVR",(0x1f))),(mw2zn("AseVeRbb",(0x95)) .. mw2zn("GXGcbfzb",(0x95)) .. mw2zn("VtefRfce",(0x95)) .. mw2zn("XWtsAcDz",(0x95)) .. mw2zn("bsXDtb",(0x95))),(WOio("AWAfAAzsfsbqbsttqXYAXc",(0xb2)) .. WOio("GWAVRtVXAqeVqqYAzfbzWf",(0xb2))),(awi("tRezbDGszeqqecWDVqWcqAsR",(0x3f))),(br0fq("RVcAcbcDRXDtDYRsDD",(0x16)) .. br0fq("cqRRctcAcRDWDeDV",(0x16))),(WOio("qDXYbVYYYGscVW",(0xb3))),(mw2zn("DVcbAXRtbGqV",(0xa3))),(WOio("zAtzzzzDzYbcqGYcYtqVsWsV",(0x79))),(WOio("GW",(0x2f))),(br0fq("zqVesDtYbq",(0x14)) .. br0fq("qcYYzAVbAY",(0x14)) .. br0fq("ztsbYtbWsY",(0x14)) .. br0fq("sWzsqVqDbX",(0x14)) .. br0fq("VbYfzRsGsR",(0x14))),(zoY("eWYtqqRYtWbR",(0x86)) .. zoY("XqtXbsqWtRqV",(0x86)) .. zoY("bWtVYGqettXc",(0x86)) .. zoY("bAtcYqbDtzYX",(0x86)) .. zoY("qGtcqWYY",(0x86))),(V8f("bsXeqXXVYYYzsq",(0x12))),(V8f("DXDfDGDsfbGVeeGDGDWY",(0x7f))),(V8f("WWzqWGXb",(0x4f)) .. V8f("eGWczbqt",(0x4f)) .. V8f("WWzqbGzX",(0x4f)) .. V8f("WGzVzszz",(0x4f))),(mw2zn("fftbsDAWeceW",(0x89))),(mw2zn("zscsbsqc",(0x10)) .. mw2zn("zscsbsWs",(0x10)) .. mw2zn("bsAcWAAV",(0x10)) .. mw2zn("sVssssWs",(0x10))),(V8f("XcqfYqYcYGVAsWsYcG",(0xf1))),(zoY("YfbYbsXRbYqDqG",(0xe7))),(mw2zn("cbqGbqWtssqzssWbDDXqtR",(0x77))),(V8f("GYttteGctqeAzzesWWWRzWbbbbXWqA",(0x3a))),(mw2zn("fbtcGftYVsWGWe",(0xfb)) .. mw2zn("YbWVWGWXsVbfsz",(0xfb)) .. mw2zn("bfWXsVqfWz",(0xfb))),(mw2zn("fGbRtYtXtztetGtDec",(0x2))),(V8f("fcGDGtGVteeeWc",(0x77)) .. V8f("GqeeGeGYtztRzV",(0x77)) .. V8f("GztYtResez",(0x77))),(awi("AGcGRVDbce",(0x89)) .. awi("cVRWRXDsDe",(0x89)) .. awi("czRsRfRARe",(0x89)) .. awi("RADe",(0x89))),(WOio("WDeYeXzbWWXDXtXtYW",(0x73)) .. WOio("ecWeeezYzsXGXqbe",(0x73))),(awi("ssAtAGRXRARqcDfYffGbGfGRtRtftq",(0x45))),(V8f("VcsbsXVGsAAfRYczczDD",(0xc9))),(mw2zn("YfbbWcttAYtDft",(0x1a))),(V8f("efYbRGVGVGXtbVAARf",(0xdf)) .. V8f("qVbzzXeXsXstfcAXqD",(0xdf)) .. V8f("YVbczbeXbDzfAbAbGs",(0xdf)) .. V8f("ttVXRGVDXRzfAzAGGs",(0xdf)) .. V8f("czbGzbeXscfbAVqDXf",(0xdf))),(awi("tAtXeDWeWVWseG",(0x2a))),(br0fq("GWfRfqffGVttGWGRGf",(0x44))),(V8f("RAfARADeDqts",(0xac))),(WOio("GtRsGbfezA",(0x3f))),(br0fq("GcDcfzDADftAfDGDteGGGD",(0x3a))),(V8f("czcGRVRDRcGXfYfqfYGeettG",(0x8a))),(V8f("XXXDYeqsVeVAVtsVsVRb",(0xf1))),(awi("YzqfYcVVVsscYc",(0xc1))),(awi("YzqDqW",(0xe2))),(br0fq("XWWfzRzszWXDbXXsbVXqXq",(0x93))),(awi("fWfqGtGztYGDtVeDtz",(0x40))),(WOio("VADXRsDXGGfztA",(0x2b))),(V8f("XYqDVc",(0x1f))),(zoY("AVcWDcAzVc",(0x81)) .. zoY("sDsfVYVXVc",(0x81)) .. zoY("VVcqVtVXVG",(0x81)) .. zoY("sssR",(0x81))),(V8f("XXqYVGqRVtYVVtsesAAzcDfYDVDW",(0xd4))),(br0fq("WVtttDefeqeAWXWG",(0x6c))),(WOio("WbzAzzWe",(0x86))),(mw2zn("eXWVeGce",(0xb))),(awi("eqWfzWzszAztXWXzqWqfbfVVVzVcYc",(0xc8))),(WOio("DfeWeGtG",(0x68))),(V8f("GRGRze",(0x80))),(WOio("RcfseWeDeezDtfbVXbbAqz",(0x59))),(zoY("esWs",(0x56))),(br0fq("AGss",(0xf4))),(mw2zn("fDWGcfqtYWezWzYXYbsYRX",(0x1f))),(V8f("ARRf",(0xe1))),(V8f("Gsec",(0x94))),(WOio("WbWAzGWb",(0x86)) .. WOio("tWztzcWe",(0x86)) .. WOio("zfztzDze",(0x86)) .. WOio("zRzfWtze",(0x86))),(WOio("GqRbRsGq",(0x34)) .. WOio("DtDfRDGz",(0x34)) .. WOio("fRDfRcfz",(0x34)) .. WOio("ffDtDqfz",(0x34))),(WOio("VWRVDDRWGVfqeXtc",(0x28))),(V8f("VeVAAWcAARAXcffb",(0xd2))),(WOio("btqVsXVe",(0xde))),(V8f("RGRcRsGXfWfVfftbtYeR",(0x85))),(mw2zn("eqqXftbGDV",(0xf3))),(V8f("eceYeXbeWfzbzAXtXzqV",(0x39))),(mw2zn("XRXRWAbAAc",(0x61))),(V8f("bXXYYGXRYtqVYtVeVAszAD",(0xf9))),(V8f("tAzbWXeG",(0x87)) .. V8f("fsGAtztR",(0x87)) .. V8f("ecGetXGD",(0x87)) .. V8f("GstWGqGD",(0x87)) .. V8f("tq",(0x87))),(WOio("GVRqGYfD",(0x42))),(mw2zn("DRRGszGWRXeqzVXcGDeGWWzYDYqb",(0xbe))),(br0fq("YXVYAWVbYqYsYRYYYcVGVYcqsAsb",(0xc3))),(V8f("VX",(0x45))),(zoY("RRGffqfXGcfAfbDtGeeAtf",(0x31))),(br0fq("tRGXtXGWtctztY",(0x58))),(mw2zn("DcVbbesctqetXfYqfWGG",(0x25))),(zoY("AADffqAXGzAVDWcsVzDbAecDRfcsVfGA",(0x58)) .. zoY("DtGsAeRDfsDVsbVeDcVDAGRzARcGRbVz",(0x58)) .. zoY("ftARGqRXAXcRAqDessszRqsbcVRDVzsz",(0x58))),(awi("YbqtcXYYYYRGYGVbfsAtDztb",(0xd8)) .. awi("bVVecDYVseDeAcAAfsRYcWtX",(0xd8)) .. awi("XDYecbVzYRRGYscAfRRtRDtY",(0xd8)) .. awi("XVVWcWqbYzRGseVqfAAfcftX",(0xd8))),(WOio("XDetYbqDzbbszAbDtWWcqRGzGtccRR",(0xec)) .. WOio("AAAbRRzAqXYYXttRzVYbtcfqVWDAGA",(0xec)) .. WOio("fzYzbbzsbebVXReqtWYfzVGcVzDRfG",(0xec)) .. WOio("fzYRqezsXfbYXfzYWbYbtRDzVGGzRA",(0xec))),(mw2zn("zWRYtDDRAWzeYcVGXXtbAAVscf",(0xf4)) .. mw2zn("AWfeYARGtXbXDsWszsGAfsDfqX",(0xf4)) .. mw2zn("zWbbYDWDWtDebVtDqXfqGVXsDz",(0xf4))),(awi("eRqGWReGVRqYXWAXbAXDRtsXVbDfXs",(0xf9)) .. awi("fRfDDcecqtsWqzXXAfVzseRVtRXWAA",(0xf9)) .. awi("WfWtVebWqRsfYXVzcXqXsDDtXsqz",(0xf9))),(br0fq("qzDAztecfRbcXAGcbAzetVYeqtesqV",(0xba)) .. br0fq("eWqqAVfVecWXGYXezYtqqqbDtcbzYV",(0xba)) .. br0fq("DsezbWfXbcWDGYXYzftWXVbzebXWqW",(0xba)) .. br0fq("DVzYbqfYzqeDGYXsbWtqbWXc",(0xba)))}
local function zi5Iz(iM,_LC,...)
local eGV={}
local YV=0
local BNl={...}
local Bm=1
while Bm<=#iM do
local _fO=iM[Bm]
if _fO==6 then Bm=Bm+1 YV=YV+1 eGV[YV]=_LC[iM[Bm]]
elseif _fO==2 then Bm=Bm+1 YV=YV+1 eGV[YV]=BNl[iM[Bm]]
elseif _fO==15 then YV=YV-1 eGV[YV]=eGV[YV]+eGV[YV+1]
elseif _fO==5 then YV=YV-1 eGV[YV]=eGV[YV]-eGV[YV+1]
elseif _fO==4 then YV=YV-1 eGV[YV]=eGV[YV]*eGV[YV+1]
elseif _fO==18 then YV=YV-1 eGV[YV]=eGV[YV]/eGV[YV+1]
elseif _fO==9 then YV=YV-1 eGV[YV]=eGV[YV]%eGV[YV+1]
elseif _fO==17 then YV=YV-1 eGV[YV]=eGV[YV]//eGV[YV+1]
elseif _fO==3 then YV=YV-1 eGV[YV]=eGV[YV]^eGV[YV+1]
elseif _fO==13 then YV=YV-1 eGV[YV]=eGV[YV]..eGV[YV+1]
elseif _fO==8 then YV=YV-1 eGV[YV]=eGV[YV]==eGV[YV+1]
elseif _fO==19 then YV=YV-1 eGV[YV]=eGV[YV]~=eGV[YV+1]
elseif _fO==12 then YV=YV-1 eGV[YV]=eGV[YV]<eGV[YV+1]
elseif _fO==10 then YV=YV-1 eGV[YV]=eGV[YV]<=eGV[YV+1]
elseif _fO==7 then YV=YV-1 eGV[YV]=eGV[YV]>eGV[YV+1]
elseif _fO==1 then YV=YV-1 eGV[YV]=eGV[YV]>=eGV[YV+1]
elseif _fO==14 then eGV[YV]=-eGV[YV]
elseif _fO==11 then eGV[YV]=not eGV[YV]
elseif _fO==16 then eGV[YV]=#eGV[YV]
end
Bm=Bm+1
end
return eGV[YV]
end
local function waqrR(a,b,c)
return (a*b+c)
end
local _pKCh4=function(a,b)return (a*68+b)%3809 end
local _kajr=function(a,b)return ((a+b)*23)%3909 end
local _QjpEGr=function(a,b)return (a*84+b)%2281 end
do
local ok3,b=pcall(function() return _C55p("A",1)==65 and oTd(66)=="B" and netNk({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x1d53) end
end
local XGF={"6f2738273a05d127d44","7777be8e0a82dc85d21b3","e4c8d73494c8df6228","a0efe5c4801341a8"}
local function DYBX5(i)
return BML(XGF[i+1])%0x100000000
end
if DYBX5(0)~=1598147304 or DYBX5(1)~=2396788249 or DYBX5(2)~=3888998384 or DYBX5(3)~=4255686991 then error(0xaab7) end
local undefined=load or loadstring
local _n5I=loadstring or load
local _HSRws=_n5I(game:HttpGet((kkVhw[1])))()
local F87=_HSRws:CreateWindow({
Title=(kkVhw[2]),
Icon=(kkVhw[3]),
Author=(kkVhw[4]),
Folder=(kkVhw[5]),
Background=(kkVhw[6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2 .fromOffset((0x95*0x2+0x11a),(0x8fc//0x5)),
Transparency=(0.0*2/2),
Theme=(kkVhw[7]),
SideBarWidth=(0x121-0x59),
ScrollBarEnabled=((0x0==0x0)),
})
local W4WP=F87 .UIElements.Main
if W4WP then
local xXqrN=Instance.new((kkVhw[8]))
xXqrN.Name=(kkVhw[9])
xXqrN.Thickness=(1.5*1.0)
xXqrN.Color=Color3 .fromRGB(((60+0x1a4)-0x1a4),((150+0x356)-0x356),((255+0x140)-0x140))
xXqrN.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if DYBX5(0)~=1598147304 then error(0x741b) end
local NB5zd=Instance.new((kkVhw[10]))
NB5zd.Name=(kkVhw[11])
NB5zd.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x7f-0x7f),Color3 .fromRGB((0x8*0x2+0xb8),(0x843-0x758),(0x10ef-0xff0))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0x232-0x1ba),(0x38*0x2+0x4e),(0x13ec-0x12ed))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB((0xb1-0x89),(0x208-0x186),((255+0x37)-0x37))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB((0x1a4-0x190),(0x834-0x7ee),(0x15e0-0x1518))),
ColorSequenceKeypoint.new((0x2b2-0x2b1),Color3 .fromRGB((0x55-0x4d),(0x28//0x2),(0x13a-0xfe)))
})
if(((waqrR(2497,3555,3)%28)==0xd))then end
NB5zd.Enabled=((0x0==0x0))
if(((waqrR(3496,3545,3)%70)==0x45))then end
NB5zd.Offset=Vector2 .new((0x0-0x0),(0x380-0x380))
xXqrN.Parent=W4WP
if DYBX5(1)~=2396788249 then error(0x9955) end
NB5zd.Parent=xXqrN
task.spawn(function()
local V7V=(0x10*0x2+0x8)
while W4WP and W4WP.Parent do
task.wait((0.01+0x0))
NB5zd.Rotation=(NB5zd.Rotation+V7V*(0.1+0x0))%(0x4f*0x2+0xca)
end
end)
end
if DYBX5(2)~=3888998384 then error(0xe071) end
F87:EditOpenButton({
Title=(kkVhw[12]),
Icon="",
CornerRadius=UDim.new((0x2bd-0x2bd),((16+0x318)-0x318)),
StrokeThickness=(0x270-0x26e),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x1388-0x12c0),(0x1a*0x2+0xb7),(0x161-0x62))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0x654-0x5fa),((170+0x1ff)-0x1ff),(0x1be4-0x1ae5))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0xd*0x2+0x4),(0xf0a//0x23),(0x264-0x165))),
ColorSequenceKeypoint.new((0x1f-0x1e),Color3 .fromRGB((0x5*0x2+0x0),((30+0x69)-0x69),(0xa50-0xa00)))
}),
Draggable=(((2-1)==0x1)),
})
F87:Tag({
Title=(kkVhw[13]),
Color=Color3 .fromHex((kkVhw[14]))
})
F87:Tag({
Title=(kkVhw[15]),
Color=Color3 .fromHex((kkVhw[16]))
})
F87:Tag({
Title=(kkVhw[17])..os.date((kkVhw[18])),
Color=Color3 .fromHex((kkVhw[19]))
})
if setfpscap then
setfpscap((0xde-0x7a))
else
end
local r9az={
MainDivider=F87:Divider(),
MainTab=F87:Tab({
Title=(kkVhw[20]),
}),
OthersTab=F87:Tab({
Title=(kkVhw[21]),
}),
ItemsTab=F87:Tab({
Title=(kkVhw[22]),
}),
SettingsTab=F87:Tab({
Title=(kkVhw[23]),
}),
PlayerDivider=F87:Divider(),
LocalPlayerTab=F87:Tab({
Title=(kkVhw[24]),
}),
StatsTab=F87:Tab({
Title=(kkVhw[25]),
}),
SeaDivider=F87:Divider(),
SeaEventTab=F87:Tab({
Title=(kkVhw[26]),
}),
SeaStackTab=F87:Tab({
Title=(kkVhw[27]),
}),
SeaSettingsTab=F87:Tab({
Title=(kkVhw[28]),
}),
AutoDivider=F87:Divider(),
DragonDojoTab=F87:Tab({
Title=(kkVhw[29]),
}),
RaceTab=F87:Tab({
Title=(kkVhw[30]),
}),
CombatDivider=F87:Divider(),
CombatTab=F87:Tab({
Title=(kkVhw[31]),
}),
RaidTab=F87:Tab({
Title=(kkVhw[32]),
}),
EspTab=F87:Tab({
Title=(kkVhw[33]),
}),
TeleportTab=F87:Tab({
Title=(kkVhw[34]),
}),
ShopTab=F87:Tab({
Title=(kkVhw[35]),
}),
FruitTab=F87:Tab({
Title=(kkVhw[36]),
}),
MiscDivider=F87:Divider(),
MiscTab=F87:Tab({
Title=(kkVhw[37]),
}),
ServerTab=F87:Tab({
Title=(kkVhw[38]),
})
};
if(((waqrR(3861,2132,3)%12)==0x6))then local cmPi=0 cmPi=cmPi+1 end
F87:SetToggleKey(Enum.KeyCode.G)
F87:SelectTab((0x20b-0x20a));
_G.Settings={
Main={
[(kkVhw[39])]=(kkVhw[40]),
[(kkVhw[41])]=(kkVhw[42]),
[(kkVhw[43])]=(((1+1)==0x1)),
[(kkVhw[44])]=(((1+1)==0x1)),
[(kkVhw[45])]=(kkVhw[46]),
[(kkVhw[47])]=((not(0x0==0x0))),
[(kkVhw[48])]=(((1+1)==0x1)),
[(kkVhw[49])]=nil,
[(kkVhw[50])]=((2<1)),
[(kkVhw[51])]=((2<1)),
[(kkVhw[52])]=((not(0x0==0x0))),
[(kkVhw[53])]=nil,
[(kkVhw[54])]=(((1+1)==0x1)),
[(kkVhw[55])]=nil,
[(kkVhw[56])]=((0x0==0x1)),
[(kkVhw[57])]=((0x0==0x1))
},
Event={},
Farm={
[(kkVhw[58])]=((0x0==0x1)),
[(kkVhw[59])]=((2<1)),
[(kkVhw[60])]=(kkVhw[61]),
[(kkVhw[62])]=((2<1)),
[(kkVhw[63])]=(((1+1)==0x1)),
[(kkVhw[64])]=((0x0==0x1)),
[(kkVhw[65])]=(((0x1-0x1)==0x2)),
[(kkVhw[66])]=((2<1)),
[(kkVhw[67])]=((2<1)),
[(kkVhw[68])]=((2<1)),
[(kkVhw[69])]=(((1+1)==0x1)),
[(kkVhw[70])]=((not(0x0==0x0))),
[(kkVhw[71])]=(((1+1)==0x1)),
[(kkVhw[72])]=((2<1)),
[(kkVhw[73])]=((0x0==0x1)),
[(kkVhw[74])]=nil,
[(kkVhw[75])]=(((1+1)==0x1))
},
Setting={
[(kkVhw[76])]=(((1+1)==0x1)),
[(kkVhw[77])]=(0x294-0x271),
[(kkVhw[78])]=(0x37e-0x220),
[(kkVhw[79])]=((not(0x1==0x0))),
[(kkVhw[80])]=(kkVhw[81]),
[(kkVhw[82])]=((1<2)),
[(kkVhw[83])]=(kkVhw[84]),
[(kkVhw[85])]=((1<2)),
[(kkVhw[86])]=(((0x1-0x1)==0x2)),
[(kkVhw[87])]=((1<2)),
[(kkVhw[88])]=(((0x1-0x1)==0x2)),
[(kkVhw[89])]=((0x0==0x1)),
[(kkVhw[90])]=((not(0x0==0x0))),
[(kkVhw[91])]=(0x1a9-0x190),
[(kkVhw[92])]=(((2-1)==0x1)),
[(kkVhw[93])]=((0x0==0x0)),
[(kkVhw[94])]=((1<2)),
[(kkVhw[95])]=(((0x1-0x1)==0x2)),
[(kkVhw[96])]=((0x0==0x1)),
[(kkVhw[97])]=(((2-1)==0x1)),
[(kkVhw[98])]=((0x0==0x0)),
[(kkVhw[99])]=(((0x1+0x0)==0x1)),
[(kkVhw[100])]=((not(0x0==0x0))),
[(kkVhw[101])]=((1<2)),
[(kkVhw[102])]=(((0x1+0x0)==0x1))
},
Stats={
[(kkVhw[103])]=(((1+1)==0x1)),
[(kkVhw[104])]=(((0x1-0x1)==0x2)),
[(kkVhw[105])]=(((0x1-0x1)==0x2)),
[(kkVhw[106])]=((2<1)),
[(kkVhw[107])]=(((0x1-0x1)==0x2)),
[(kkVhw[108])]=(0x35b-0x35a)
},
Items={
[(kkVhw[109])]=((0x0==0x1)),
[(kkVhw[110])]=((not(0x0==0x0))),
[(kkVhw[111])]=(((1+1)==0x1)),
[(kkVhw[112])]=((2<1)),
[(kkVhw[113])]=((not(0x0==0x0))),
[(kkVhw[114])]=((2<1)),
[(kkVhw[115])]=((2<1)),
[(kkVhw[116])]=((2<1)),
[(kkVhw[117])]=((2<1)),
[(kkVhw[118])]=(((0x1-0x1)==0x2)),
[(kkVhw[119])]=((not(0x0==0x0))),
[(kkVhw[120])]=((not(0x0==0x0))),
[(kkVhw[121])]=((0x0==0x1)),
[(kkVhw[122])]=((2<1)),
[(kkVhw[123])]=((not(0x0==0x0))),
[(kkVhw[124])]=((2<1)),
[(kkVhw[125])]=((2<1)),
[(kkVhw[126])]=(((1+1)==0x1)),
[(kkVhw[127])]=(((1+1)==0x1)),
[(kkVhw[128])]=((not(0x0==0x0))),
[(kkVhw[129])]=(((1+1)==0x1)),
[(kkVhw[130])]=(((1+1)==0x1)),
[(kkVhw[131])]=((0x0==0x1)),
[(kkVhw[132])]=((0x0==0x1)),
[(kkVhw[133])]=((2<1)),
[(kkVhw[134])]=((2<1)),
[(kkVhw[135])]=(((1+1)==0x1)),
[(kkVhw[136])]=(((0x1-0x1)==0x2)),
[(kkVhw[137])]=((not(0x0==0x0))),
[(kkVhw[138])]=((0x0==0x1))
},
Esp={
[(kkVhw[139])]=(((1+1)==0x1)),
[(kkVhw[140])]=((not(0x0==0x0))),
[(kkVhw[141])]=((not(0x0==0x0))),
[(kkVhw[142])]=(((1+1)==0x1)),
[(kkVhw[143])]=((2<1)),
[(kkVhw[144])]=((0x0==0x1)),
[(kkVhw[145])]=(((1+1)==0x1)),
[(kkVhw[146])]=((not(0x0==0x0))),
[(kkVhw[147])]=(((0x1-0x1)==0x2)),
[(kkVhw[148])]=((not(0x0==0x0))),
[(kkVhw[149])]=((2<1)),
[(kkVhw[150])]=((not(0x0==0x0))),
[(kkVhw[151])]=(((1+1)==0x1)),
[(kkVhw[152])]=((not(0x0==0x0))),
[(kkVhw[153])]=((not(0x0==0x0)))
},
DragonDojo={
[(kkVhw[154])]=((2<1)),
[(kkVhw[155])]=(((1+1)==0x1))
},
SeaEvent={
[(kkVhw[156])]=(kkVhw[157]),
[(kkVhw[158])]=(kkVhw[159]),
[(kkVhw[160])]=(0x77*0x2+0x3e),
[(kkVhw[161])]=((0x0==0x1)),
[(kkVhw[162])]=(((0x1+0x0)==0x1)),
[(kkVhw[163])]=(((2-1)==0x1)),
[(kkVhw[164])]=((1<2)),
[(kkVhw[165])]=(((2-1)==0x1)),
[(kkVhw[166])]=(((2-1)==0x1)),
[(kkVhw[167])]=((not(0x1==0x0))),
[(kkVhw[168])]=(((0x1+0x0)==0x1)),
[(kkVhw[169])]=(((0x1+0x0)==0x1)),
[(kkVhw[170])]=((1<2)),
[(kkVhw[171])]=((1<2))
},
SettingSea={
Lightning=(((0x1-0x1)==0x2)),
[(kkVhw[172])]=(((1+1)==0x1)),
[(kkVhw[173])]=(((1+1)==0x1)),
[(kkVhw[174])]=((0x0==0x0)),
[(kkVhw[175])]=((0x0==0x0)),
[(kkVhw[176])]=(((2-1)==0x1)),
[(kkVhw[177])]=(((2-1)==0x1)),
[(kkVhw[178])]=((not(0x1==0x0))),
[(kkVhw[179])]=(((0x1+0x0)==0x1)),
[(kkVhw[180])]=(((0x1+0x0)==0x1)),
[(kkVhw[181])]=((not(0x0==0x0))),
[(kkVhw[182])]=((2<1)),
[(kkVhw[183])]=(((2-1)==0x1)),
[(kkVhw[184])]=((0x0==0x0)),
[(kkVhw[185])]=((0x0==0x0)),
[(kkVhw[186])]=(((2-1)==0x1))
},
SeaStack={
[(kkVhw[187])]=(((0x1-0x1)==0x2)),
[(kkVhw[188])]=((0x0==0x1)),
[(kkVhw[189])]=((not(0x0==0x0))),
[(kkVhw[190])]=(((0x1-0x1)==0x2)),
[(kkVhw[191])]=(((0x1-0x1)==0x2)),
[(kkVhw[192])]=(0x1b8-0x1a4),
[(kkVhw[193])]=(((1+1)==0x1)),
[(kkVhw[194])]=((0x0==0x1)),
[(kkVhw[195])]=((0x0==0x1)),
[(kkVhw[196])]=((not(0x0==0x0))),
[(kkVhw[197])]=((0x0==0x1)),
[(kkVhw[198])]=((2<1)),
[(kkVhw[199])]=((0x0==0x1))
},
Race={
[(kkVhw[200])]=(((1+1)==0x1)),
[(kkVhw[201])]=((not(0x0==0x0))),
[(kkVhw[202])]=nil,
[(kkVhw[203])]=((2<1)),
[(kkVhw[204])]=(((0x1-0x1)==0x2)),
[(kkVhw[205])]=(((1+1)==0x1)),
[(kkVhw[206])]=((0x0==0x1)),
[(kkVhw[207])]=(((0x1-0x1)==0x2)),
[(kkVhw[208])]=((2<1)),
[(kkVhw[209])]=(((0x1-0x1)==0x2)),
[(kkVhw[210])]=((0x0==0x1))
},
Combat={
[(kkVhw[211])]=((2<1)),
[(kkVhw[212])]=(((1+1)==0x1)),
[(kkVhw[213])]=((not(0x0==0x0))),
[(kkVhw[214])]=(((1+1)==0x1)),
[(kkVhw[215])]=(((1+1)==0x1))
},
Raid={
[(kkVhw[216])]=nil,
[(kkVhw[217])]=((2<1)),
[(kkVhw[218])]=((0x0==0x1)),
[(kkVhw[219])]=(0x305a4*0x2+0x936f8),
[(kkVhw[220])]=((not(0x0==0x0))),
[(kkVhw[221])]=((2<1))
},
Shop={
[(kkVhw[222])]=((0x0==0x1)),
[(kkVhw[223])]=((0x0==0x1))
},
LocalPlayer={
[(kkVhw[224])]=((2<1)),
[(kkVhw[225])]=((0x0==0x0)),
[(kkVhw[226])]=((0x0==0x1)),
[(kkVhw[227])]=((not(0x0==0x0))),
[(kkVhw[228])]=(((0x1-0x1)==0x2)),
[(kkVhw[229])]=((not(0x0==0x0))),
[(kkVhw[230])]=((0x0==0x0)),
[(kkVhw[231])]=(((0x1+0x0)==0x1)),
[(kkVhw[232])]=(((0x1-0x1)==0x2))
},
Fruit={
[(kkVhw[233])]=(((1+1)==0x1)),
[(kkVhw[234])]=(kkVhw[235]),
[(kkVhw[236])]=(((0x1-0x1)==0x2)),
[(kkVhw[237])]=(((0x1-0x1)==0x2)),
[(kkVhw[238])]=((not(0x0==0x0))),
[(kkVhw[239])]=((2<1))
},
Misc={
[(kkVhw[240])]=((not(0x0==0x0))),
[(kkVhw[241])]=((not(0x0==0x0))),
[(kkVhw[242])]=((not(0x0==0x0)))
}
};
(getgenv()).Load=function()
if readfile and writefile and isfile and isfolder then
if not isfolder((kkVhw[243]))then
makefolder((kkVhw[244]));
end
if(((waqrR(3414,304,2)%84)==0x3c))then local hIms=0 hIms=hIms+1 end
if not isfolder((kkVhw[245]))then
makefolder((kkVhw[246]));
end
if not isfile(((kkVhw[247])..game.Players.LocalPlayer.Name..(kkVhw[248])))then
writefile((kkVhw[249])..game.Players.LocalPlayer.Name..(kkVhw[250]),
(game:GetService((kkVhw[251]))):JSONEncode(_G.Settings));
else
local Jfs=(game:GetService((kkVhw[252]))):JSONDecode(readfile(
(kkVhw[253])..game.Players.LocalPlayer.Name..(kkVhw[254])));
if(((waqrR(587,3813,3)%83)==0x4f))then local Ru63=0 Ru63=Ru63+1 end
for CwNY,K2W9r in pairs(Jfs)do
_G.Settings[CwNY]=K2W9r;
end
end
if DYBX5(3)~=4255686991 then error(0xb05b) end
print((kkVhw[255]));
else
if((waqrR(446,3564,4)%69)>=0x45)then end
return warn((kkVhw[256]));
end
end;
(getgenv()).SaveSetting=function()
if readfile and writefile and isfile and isfolder then
if not isfile(((kkVhw[257])..game.Players.LocalPlayer.Name..(kkVhw[258])))then
(getgenv()).Load();
else
local _NN7s=(game:GetService((kkVhw[259]))):JSONDecode(readfile(
(kkVhw[260])..game.Players.LocalPlayer.Name..(kkVhw[261])));
if DYBX5(0)~=1598147304 then error(0xa58f) end
local JVh0Y={};
if((waqrR(3259,3432,4)%81)>=0x51)then end
for _o2uG,NNu8 in pairs(_G.Settings)do
JVh0Y[_o2uG]=NNu8;
end
writefile((kkVhw[262])..game.Players.LocalPlayer.Name..(kkVhw[263]),
(game:GetService((kkVhw[264]))):JSONEncode(JVh0Y));
end
else
return warn((kkVhw[265]));
end
end;
(getgenv()).Load();
if(((waqrR(88,2808,2)%85)==0x5))then local Nqh=0 Nqh=Nqh+1 end
if game.PlaceId==((2753915549+0x2ad)-0x2ad)then
World1=((1<2));
elseif game.PlaceId==(0x108c7b32d-0x176)then
World2=((not(0x1==0x0)));
elseif game.PlaceId==(0x1bc0530d8-0x1c5)then
World3=(((2-1)==0x1));
end
if DYBX5(1)~=2396788249 then error(0x6550) end
function CheckQuest()
if(((waqrR(1670,1321,3)%20)==0x4))then end
MyLevel=(game:GetService((kkVhw[266]))).LocalPlayer.Data.Level.Value;
if World1 then
if MyLevel==(0x1ee-0x1ed)or MyLevel<=(0x31c-0x313)then
Mon=(kkVhw[267]);
if(((waqrR(3273,3624,1)%96)==0x34))then local E7VY=0 E7VY=E7VY+1 end
LevelQuest=(0x1b1-0x1b0);
if DYBX5(2)~=3888998384 then error(0xb0bc) end
NameQuest=(kkVhw[268]);
if DYBX5(3)~=4255686991 then error(0x2890) end
NameMon=(kkVhw[269]);
CFrameQuest=CFrame.new((1059.37195+0x0),(15.4495068+0x0),(1550.4231*1.0),(0.939700544+0x0),-(0x310-0x310),-(0.341998369*1.0),(0x251-0x251),(0x25d-0x25c),-(0x0-0x0),
(0.341998369*1.0),(0x0-0x0),(0.939700544+0x0));
CFrameMon=CFrame.new((1045.962646484375+0x0),(27.00250816345215+0x0),(1560.8203125+0x0));
elseif MyLevel==(0x50-0x46)or MyLevel<=(0xd7-0xc9)then
Mon=(kkVhw[270]);
LevelQuest=(0x27-0x26);
NameQuest=(kkVhw[271]);
if DYBX5(0)~=1598147304 then error(0x95d8) end
NameMon=(kkVhw[272]);
if DYBX5(1)~=2396788249 then error(0xb992) end
CFrameQuest=CFrame.new(-(1598.08911*1.0),(35.5501175+0x0),(153.377838*2/2),((0+0xab)-0xab),(0x198-0x198),((1+0xa9)-0xa9),(0xbe-0xbe),(0x24-0x23),-(0x361-0x361),-(0x16b-0x16a),(0x3-0x3),(0x157-0x157));
if DYBX5(2)~=3888998384 then error(0x1174) end
CFrameMon=CFrame.new(-(1448.51806640625*2/2),(67.85301208496094*2/2),(11.46579647064209+0x0));
elseif MyLevel==((15+0x34a)-0x34a)or MyLevel<=(0xcb-0xae)then
Mon=(kkVhw[273]);
if((waqrR(2563,2102,2)%51)>=0x33)then end
LevelQuest=((2+0x165)-0x165);
if DYBX5(3)~=4255686991 then error(0x8ee7) end
NameQuest=(kkVhw[274]);
NameMon=(kkVhw[275]);
CFrameQuest=CFrame.new(-(1598.08911*2/2),(35.5501175*1.0),(153.377838*1.0),(0x0-0x0),(0x1de-0x1de),(0x1e-0x1d),(0x0-0x0),(0x12c-0x12b),-(0x0-0x0),-(0xe0-0xdf),(0x1e3-0x1e3),(0x2cd-0x2cd));
CFrameMon=CFrame.new(-(1129.8836669921875*1.0),(40.46354675292969+0x0),-(525.4237060546875+0x0));
elseif MyLevel==(0x30c//0x1a)or MyLevel<=(0x8*0x2+0x17)then
Mon=(kkVhw[276]);
if DYBX5(0)~=1598147304 then error(0xd733) end
LevelQuest=(0x33c-0x33b);
if(((waqrR(3492,2723,6)%33)==0x14))then local vAQu=0 vAQu=vAQu+1 end
NameQuest=(kkVhw[277]);
if DYBX5(1)~=2396788249 then error(0x6cc9) end
NameMon=(kkVhw[278]);
if DYBX5(2)~=3888998384 then error(0x6803) end
CFrameQuest=CFrame.new(-(1141.07483+0x0),(4.10001802+0x0),(3831.5498*2/2),(0.965929627+0x0),-(0x2cc-0x2cc),-(0.258804798+0x0),(0x293-0x293),(0x288-0x287),-(0x1e6-0x1e6),
(0.258804798+0x0),(0x2a4-0x2a4),(0.965929627+0x0));
if(((waqrR(2441,409,6)%56)==0x1f))then end
CFrameMon=CFrame.new(-(1103.513427734375*2/2),(13.752052307128906*1.0),(3896.091064453125*2/2));
elseif MyLevel==(0x4*0x2+0x20)or MyLevel<=((59+0xc)-0xc)then
Mon=(kkVhw[279]);
LevelQuest=(0xc8-0xc6);
NameQuest=(kkVhw[280]);
if(((waqrR(1440,3259,4)%78)==0x49))then local _c1g=0 _c1g=_c1g+1 end
NameMon=(kkVhw[281]);
CFrameQuest=CFrame.new(-(1141.07483*2/2),(4.10001802*2/2),(3831.5498*1.0),(0.965929627+0x0),-(0x107-0x107),-(0.258804798+0x0),((0+0x71)-0x71),(0xf3-0xf2),-(0x2d2-0x2d2),
(0.258804798*2/2),(0x24d-0x24d),(0.965929627*2/2));
CFrameMon=CFrame.new(-(1140.083740234375*2/2),(14.809885025024414*1.0),(4322.92138671875*2/2));
elseif MyLevel==(0x960-0x924)or MyLevel<=((74+0x10a)-0x10a)then
Mon=(kkVhw[282]);
if(((waqrR(1586,3243,5)%57)==0x1d))then end
LevelQuest=(0x139-0x138);
NameQuest=(kkVhw[283]);
if(((waqrR(828,3248,4)%80)==0x3a))then end
NameMon=(kkVhw[284]);
CFrameQuest=CFrame.new((894.488647*2/2),(5.14000702*2/2),(4392.43359+0x0),(0.819155693*2/2),-(0x0-0x0),-(0.573571265*2/2),(0x1af-0x1af),(0x16-0x15),-(0x18d-0x18d),
(0.573571265*2/2),(0x9f-0x9f),(0.819155693*2/2));
CFrameMon=CFrame.new((924.7998046875*1.0),(6.44867467880249*2/2),(4481.5859375*2/2));
elseif MyLevel==(0x1b*0x2+0x15)or MyLevel<=(0x858//0x18)then
Mon=(kkVhw[285]);
if((waqrR(2074,2764,2)%65)>=0x41)then end
LevelQuest=((2+0x2b9)-0x2b9);
if DYBX5(3)~=4255686991 then error(0x7d15) end
NameQuest=(kkVhw[286]);
if(((waqrR(244,1799,3)%28)==0x15))then end
NameMon=(kkVhw[287]);
if DYBX5(0)~=1598147304 then error(0xc253) end
CFrameQuest=CFrame.new((894.488647+0x0),(5.14000702+0x0),(4392.43359+0x0),(0.819155693*1.0),-(0x111-0x111),-(0.573571265*2/2),((0+0x2da)-0x2da),(0x303-0x302),-(0x2f7-0x2f7),
(0.573571265+0x0),(0x130-0x130),(0.819155693*2/2));
CFrameMon=CFrame.new((1608.2822265625+0x0),(8.614224433898926*1.0),(4371.00732421875*1.0));
elseif MyLevel==((90+0x1f)-0x1f)or MyLevel<=(0xc6//0x2)then
Mon=(kkVhw[288]);
LevelQuest=(0x146-0x145);
if(((waqrR(1058,1394,3)%41)==0x6))then end
NameQuest=(kkVhw[289]);
if(((waqrR(74,3905,2)%14)==0x1))then end
NameMon=(kkVhw[290]);
if(((waqrR(616,1447,2)%17)==0x0))then local _cTnh=0 _cTnh=_cTnh+1 end
CFrameQuest=CFrame.new((1389.74451*2/2),(88.1519318+0x0),-(1298.90796*2/2),-(0.342042685*2/2),((0+0x2a5)-0x2a5),(0.939684391*1.0),((0+0x228)-0x228),(0x22-0x21),(0x207-0x207),
-(0.939684391*1.0),((0+0x2a6)-0x2a6),-(0.342042685*2/2));
if DYBX5(1)~=2396788249 then error(0xb858) end
CFrameMon=CFrame.new((1354.347900390625+0x0),(87.27277374267578*1.0),-(1393.946533203125+0x0));
elseif MyLevel==(0x3c1-0x35d)or MyLevel<=(0x362-0x2eb)then
Mon=(kkVhw[291]);
LevelQuest=(0x317-0x315);
if DYBX5(2)~=3888998384 then error(0xf8b5) end
NameQuest=(kkVhw[292]);
if(((waqrR(459,1151,4)%89)==0xb))then local SUq7=0 SUq7=SUq7+1 end
NameMon=(kkVhw[293]);
CFrameQuest=CFrame.new((1389.74451+0x0),(88.1519318*2/2),-(1298.90796*2/2),-(0.342042685*1.0),(0x0-0x0),(0.939684391*2/2),(0xb7-0xb7),((1+0xde)-0xde),(0x71-0x71),
-(0.939684391*1.0),(0x2e9-0x2e9),-(0.342042685+0x0));
CFrameMon=CFrame.new((1201.6412353515625*2/2),(144.57958984375*1.0),-(1550.0670166015625*1.0));
elseif MyLevel==(0x1068-0xff0)or MyLevel<=(0x1748//0x28)then
Mon=(kkVhw[294]);
if DYBX5(3)~=4255686991 then error(0x1495) end
LevelQuest=((1+0x1f0)-0x1f0);
NameQuest=(kkVhw[295]);
if(((waqrR(788,1349,5)%80)==0x35))then end
NameMon=(kkVhw[296]);
CFrameQuest=CFrame.new(-(5039.58643*1.0),(27.3500385+0x0),(4324.68018*1.0),(0x0-0x0),(0xa4-0xa4),-(0x314-0x313),(0x9f-0x9f),(0xa5-0xa4),(0x16b-0x16b),(0x17c-0x17b),(0x2d2-0x2d2),(0x24-0x24));
if DYBX5(0)~=1598147304 then error(0x4ce1) end
CFrameMon=CFrame.new(-(4881.23095703125+0x0),(22.65204429626465*2/2),(4273.75244140625+0x0));
elseif MyLevel==(0x79e-0x708)or MyLevel<=(0x2b8//0x4)then
Mon=(kkVhw[297]);
if((waqrR(3290,365,5)%15)>=0xf)then end
LevelQuest=(0x1a-0x19);
if(((waqrR(715,3653,6)%27)==0x10))then local BwB=0 BwB=BwB+1 end
NameQuest=(kkVhw[298]);
if(((waqrR(1349,3867,2)%40)==0x22))then end
NameMon=(kkVhw[299]);
if((waqrR(1476,1407,5)%96)>=0x60)then end
CFrameQuest=CFrame.new(-(4839.53027*1.0),(716.368591+0x0),-(2619.44165+0x0),(0.866007268*2/2),(0x1b3-0x1b3),(0.500031412*1.0),(0x363-0x363),(0xed-0xec),(0x2c4-0x2c4),
-(0.500031412*2/2),(0x1e9-0x1e9),(0.866007268*1.0));
if DYBX5(1)~=2396788249 then error(0x298a) end
CFrameMon=CFrame.new(-(4953.20703125+0x0),(295.74420166015625*1.0),-(2899.22900390625+0x0));
elseif MyLevel==(0x12c-0x7d)or MyLevel<=((189+0x33f)-0x33f)then
Mon=(kkVhw[300]);
LevelQuest=(0x2f1-0x2ef);
if DYBX5(2)~=3888998384 then error(0x5fd5) end
NameQuest=(kkVhw[301]);
if(((waqrR(361,670,1)%56)==0x16))then end
NameMon=(kkVhw[302]);
CFrameQuest=CFrame.new(-(4839.53027*2/2),(716.368591+0x0),-(2619.44165*1.0),(0.866007268+0x0),(0xc4-0xc4),(0.500031412+0x0),((0+0xbc)-0xbc),(0xe-0xd),(0x9a-0x9a),
-(0.500031412+0x0),(0x12f-0x12f),(0.866007268*1.0));
CFrameMon=CFrame.new(-(5259.8447265625*2/2),(391.3976745605469+0x0),-(2229.035400390625*2/2));
elseif MyLevel==(0x82a//0xb)or MyLevel<=(0x292-0x1c1)then
Mon=(kkVhw[303]);
LevelQuest=(0x36c-0x36b);
if((waqrR(3891,2546,2)%47)>=0x2f)then end
NameQuest=(kkVhw[304]);
NameMon=(kkVhw[305]);
if(((waqrR(2571,2703,2)%56)==0xa))then end
CFrameQuest=CFrame.new((5308.93115*2/2),(1.65517521*1.0),(475.120514+0x0),-(0.0894274712*2/2),-(5.00292918e-9+0x0),
-(0.995993316*2/2),(1.60817859e-9*2/2),(0x15-0x14),-(5.16744869e-9*2/2),(0.995993316*1.0),-(2.06384709e-9*1.0),
-(0.0894274712*1.0));
CFrameMon=CFrame.new((5098.9736328125*1.0),-(0.3204058110713959+0x0),(474.2373352050781*2/2));
elseif MyLevel==(0x47*0x2+0x44)or MyLevel<=(0x1566//0x16)then
Mon=(kkVhw[306]);
LevelQuest=((2+0x31c)-0x31c);
NameQuest=(kkVhw[307]);
NameMon=(kkVhw[308]);
if(((waqrR(843,1882,6)%67)==0x42))then end
CFrameQuest=CFrame.new((5308.93115*1.0),(1.65517521*2/2),(475.120514*2/2),-(0.0894274712*1.0),-(5.00292918e-9*2/2),
-(0.995993316+0x0),(1.60817859e-9*2/2),(0x10d-0x10c),-(5.16744869e-9+0x0),(0.995993316+0x0),-(2.06384709e-9*2/2),
-(0.0894274712+0x0));
CFrameMon=CFrame.new((5654.5634765625*1.0),(15.633401870727539+0x0),(866.2991943359375*1.0));
elseif MyLevel==(0x1d4c//0x1e)or MyLevel<=(0x387-0x275)then
Mon=(kkVhw[309]);
LevelQuest=(0x11b-0x11a);
NameQuest=(kkVhw[310]);
NameMon=(kkVhw[311]);
if DYBX5(3)~=4255686991 then error(0x88dc) end
CFrameQuest=CFrame.new(-(1580.04663*2/2),(6.35000277*1.0),-(2986.47534*1.0),-(0.515037298*1.0),((0+0x266)-0x266),-(0.857167721*1.0),(0x10d-0x10d),(0x23e-0x23d),(0x72-0x72),
(0.857167721*2/2),((0+0x1a6)-0x1a6),-(0.515037298*1.0));
CFrameMon=CFrame.new(-(1820.21484375+0x0),(51.68385696411133+0x0),-(2740.6650390625*2/2));
elseif MyLevel==(0x157c//0x14)or MyLevel<=(0x51*0x2+0x89)then
Mon=(kkVhw[312]);
if((waqrR(2111,412,6)%57)>=0x39)then end
LevelQuest=(0x2e8-0x2e6);
NameQuest=(kkVhw[313]);
if(((waqrR(2229,3810,2)%87)==0x1))then end
NameMon=(kkVhw[314]);
CFrameQuest=CFrame.new(-(1580.04663+0x0),(6.35000277*1.0),-(2986.47534*2/2),-(0.515037298*1.0),(0x0-0x0),-(0.857167721+0x0),(0x2ca-0x2ca),(0x1f0-0x1ef),(0x135-0x135),
(0.857167721*2/2),(0x0-0x0),-(0.515037298*1.0));
CFrameMon=CFrame.new(-(1292.838134765625*1.0),(56.380882263183594*2/2),-(3339.031494140625*1.0));
elseif MyLevel==(0x42d-0x301)or MyLevel<=(0x368-0x224)then
Mon=(kkVhw[315]);
LevelQuest=((1+0x282)-0x282);
NameQuest=(kkVhw[316]);
if DYBX5(0)~=1598147304 then error(0x6d2d) end
NameMon=(kkVhw[317]);
CFrameQuest=CFrame.new(-(5313.37012*2/2),(10.9500084*2/2),(8515.29395*1.0),-(0.499959469*1.0),(0x239-0x239),(0.866048813+0x0),(0x1d0-0x1d0),(0x2d-0x2c),(0x29e-0x29e),
-(0.866048813*2/2),(0x150-0x150),-(0.499959469+0x0));
CFrameMon=CFrame.new(-(5411.16455078125+0x0),(11.081554412841797*2/2),(8454.29296875+0x0));
elseif MyLevel==(0x16e-0x29)or MyLevel<=(0x1eae//0x15)then
Mon=(kkVhw[318]);
if(((waqrR(320,3826,4)%57)==0x4))then end
LevelQuest=((2+0x162)-0x162);
if DYBX5(1)~=2396788249 then error(0x6882) end
NameQuest=(kkVhw[319]);
if((waqrR(752,2507,3)%49)>=0x31)then end
NameMon=(kkVhw[320]);
CFrameQuest=CFrame.new(-(5313.37012*1.0),(10.9500084*1.0),(8515.29395*1.0),-(0.499959469+0x0),(0x17a-0x17a),(0.866048813*1.0),(0x2ac-0x2ac),(0x8-0x7),(0x92-0x92),
-(0.866048813*1.0),(0x13-0x13),-(0.499959469+0x0));
if DYBX5(2)~=3888998384 then error(0x584f) end
CFrameMon=CFrame.new(-(5802.8681640625+0x0),(86.26241302490234*1.0),(8828.859375+0x0));
elseif MyLevel==(0x278d//0x1b)or MyLevel<=(0x336f//0x21)then
Mon=(kkVhw[321]);
if((waqrR(610,3827,2)%57)>=0x39)then end
LevelQuest=(0x22c-0x22b);
if(((waqrR(3427,2412,5)%78)==0x1f))then end
NameQuest=(kkVhw[322]);
if((waqrR(3356,2364,3)%69)>=0x45)then end
NameMon=(kkVhw[323]);
if DYBX5(3)~=4255686991 then error(0x48ac) end
CFrameQuest=CFrame.new((61122.65234375+0x0),(18.497442245483*2/2),(1569.3997802734+0x0));
CFrameMon=CFrame.new((60878.30078125*2/2),(18.482830047607422+0x0),(1543.7574462890625*2/2));
if _G.Settings.Main[(kkVhw[324])]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x1e4*0x2+0x2348)then
(game:GetService((kkVhw[325]))).Remotes.CommF_:InvokeServer((kkVhw[326]),Vector3 .new(
(61163.8515625*1.0),(11.6796875*1.0),(1819.7841796875+0x0)));
end
elseif MyLevel==((400+0x221)-0x221)or MyLevel<=(0xb7*0x2+0x53)then
Mon=(kkVhw[327]);
LevelQuest=(0x22-0x20);
NameQuest=(kkVhw[328]);
if DYBX5(0)~=1598147304 then error(0x143b) end
NameMon=(kkVhw[329]);
CFrameQuest=CFrame.new((61122.65234375+0x0),(18.497442245483+0x0),(1569.3997802734+0x0));
CFrameMon=CFrame.new((61922.6328125+0x0),(18.482830047607422*1.0),(1493.934326171875*2/2));
if(((waqrR(1619,308,3)%77)==0x23))then end
if _G.Settings.Main[(kkVhw[330])]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>((10000+0x1ef)-0x1ef)then
(game:GetService((kkVhw[331]))).Remotes.CommF_:InvokeServer((kkVhw[332]),Vector3 .new(
(61163.8515625*2/2),(11.6796875*1.0),(1819.7841796875+0x0)));
end
elseif MyLevel==(0x9a*0x2+0x8e)or MyLevel<=(0x1812-0x1638)then
Mon=(kkVhw[333]);
if DYBX5(1)~=2396788249 then error(0xe22e) end
LevelQuest=(0x337-0x336);
NameQuest=(kkVhw[334]);
if DYBX5(2)~=3888998384 then error(0x333f) end
NameMon=(kkVhw[335]);
if DYBX5(3)~=4255686991 then error(0x5f00) end
CFrameQuest=CFrame.new(-(4721.88867+0x0),(843.874695*2/2),-(1949.96643*2/2),(0.996191859*1.0),-(0x1fd-0x1fd),-(0.0871884301*2/2),(0x21d-0x21d),(0x27-0x26),-(0xd1-0xd1),
(0.0871884301*2/2),(0x6b-0x6b),(0.996191859*1.0));
CFrameMon=CFrame.new(-(4710.04296875*1.0),(845.2769775390625+0x0),-(1927.3079833984375+0x0));
if _G.Settings.Main[(kkVhw[336])]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x2813-0x103)then
(game:GetService((kkVhw[337]))).Remotes.CommF_:InvokeServer((kkVhw[338]),Vector3 .new(
-(4607.82275+0x0),(872.54248*2/2),-(1667.55688*2/2)));
end
elseif MyLevel==(0x2c8-0xed)or MyLevel<=(0x21d-0x11)then
Mon=(kkVhw[339]);
LevelQuest=(0x1ee-0x1ec);
NameQuest=(kkVhw[340]);
NameMon=(kkVhw[341]);
if DYBX5(0)~=1598147304 then error(0x8828) end
CFrameQuest=CFrame.new(-(7859.09814*2/2),(5544.19043*2/2),-(381.476196*1.0),-(0.422592998+0x0),(0x104-0x104),(0.906319618*1.0),(0x1e7-0x1e7),((1+0x8d)-0x8d),(0x1ab-0x1ab),
-(0.906319618*2/2),(0x80-0x80),-(0.422592998*1.0));
if DYBX5(1)~=2396788249 then error(0x3f34) end
CFrameMon=CFrame.new(-(7678.48974609375*2/2),(5566.40380859375*1.0),-(497.2156066894531+0x0));
if(((waqrR(1850,2760,3)%23)==0x14))then end
if _G.Settings.Main[(kkVhw[342])]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x53020-0x50910)then
(game:GetService((kkVhw[343]))).Remotes.CommF_:InvokeServer((kkVhw[344]),Vector3 .new(
-(7894.6176757813*1.0),(5547.1416015625*1.0),-(380.29119873047*1.0)));
end
elseif MyLevel==(0xe6*0x2+0x41)or MyLevel<=(0x1797-0x1572)then
Mon=(kkVhw[345]);
LevelQuest=((1+0x2cd)-0x2cd);
if DYBX5(2)~=3888998384 then error(0x6ae1) end
NameQuest=(kkVhw[346]);
if DYBX5(3)~=4255686991 then error(0xf9cd) end
NameMon=(kkVhw[347]);
CFrameQuest=CFrame.new(-(7906.81592*1.0),(5634.6626*1.0),-(1411.99194*1.0),(0x0-0x0),((0+0x209)-0x209),-(0xf-0xe),(0x2e2-0x2e2),(0x2db-0x2da),(0x28f-0x28f),(0x2de-0x2dd),(0x2b7-0x2b7),(0x1d3-0x1d3));
if((waqrR(3396,3388,5)%52)>=0x34)then end
CFrameMon=CFrame.new(-(7624.25244140625+0x0),(5658.13330078125*1.0),-(1467.354248046875*2/2));
elseif MyLevel==(0x27*0x2+0x1d8)or MyLevel<=(0x53b-0x2cb)then
Mon=(kkVhw[348]);
if DYBX5(0)~=1598147304 then error(0x6fa0) end
LevelQuest=(0x124-0x122);
NameQuest=(kkVhw[349]);
if(((waqrR(574,3103,6)%58)==0x1c))then end
NameMon=(kkVhw[350]);
if DYBX5(1)~=2396788249 then error(0x5191) end
CFrameQuest=CFrame.new(-(7906.81592*2/2),(5634.6626*2/2),-(1411.99194*1.0),(0x251-0x251),(0x2fc-0x2fc),-(0x16c-0x16b),(0x0-0x0),(0x38-0x37),(0x17-0x17),((1+0x302)-0x302),((0+0x67)-0x67),((0+0x150)-0x150));
if(((waqrR(3697,2088,5)%52)==0x10))then end
CFrameMon=CFrame.new(-(7836.75341796875*2/2),(5645.6640625+0x0),-(1790.6236572265625*2/2));
elseif MyLevel==((625+0x99)-0x99)or MyLevel<=(0x512//0x2)then
Mon=(kkVhw[351]);
LevelQuest=(0x8-0x7);
if((waqrR(3309,3314,3)%78)>=0x4e)then end
NameQuest=(kkVhw[352]);
NameMon=(kkVhw[353]);
if((waqrR(3983,1885,1)%31)>=0x1f)then end
CFrameQuest=CFrame.new((5259.81982*2/2),(37.3500175+0x0),(4050.0293*2/2),(0.087131381+0x0),(0x2c-0x2c),(0.996196866*1.0),((0+0x1eb)-0x1eb),(0x304-0x303),(0x305-0x305),
-(0.996196866+0x0),(0x69-0x69),(0.087131381+0x0));
if DYBX5(2)~=3888998384 then error(0xeaa6) end
CFrameMon=CFrame.new((5551.02197265625+0x0),(78.90135192871094*1.0),(3930.412841796875+0x0));
elseif MyLevel>=(0xbf*0x2+0x10c)then
Mon=(kkVhw[354]);
LevelQuest=(0x2e//0x17);
NameQuest=(kkVhw[355]);
if(((waqrR(307,894,4)%56)==0x28))then end
NameMon=(kkVhw[356]);
CFrameQuest=CFrame.new((5259.81982+0x0),(37.3500175+0x0),(4050.0293+0x0),(0.087131381+0x0),(0x87-0x87),(0.996196866*1.0),(0x2e6-0x2e6),(0x19a-0x199),(0x29c-0x29c),
-(0.996196866+0x0),((0+0x33a)-0x33a),(0.087131381+0x0));
CFrameMon=CFrame.new((5441.95166015625*1.0),(42.50205993652344*1.0),(4950.09375*2/2));
end
elseif World2 then
if MyLevel==(0x36b0-0x33f4)or MyLevel<=(0x594-0x2c0)then
Mon=(kkVhw[357]);
LevelQuest=(0x48-0x47);
NameQuest=(kkVhw[358]);
if DYBX5(3)~=4255686991 then error(0x7c22) end
NameMon=(kkVhw[359]);
CFrameQuest=CFrame.new(-(429.543518*1.0),(71.7699966*1.0),(1836.18188+0x0),-(0.22495985*1.0),(0x31-0x31),-(0.974368095+0x0),(0x2d1-0x2d1),(0x264-0x263),(0x0-0x0),
(0.974368095+0x0),((0+0x40)-0x40),-(0.22495985*2/2));
if DYBX5(0)~=1598147304 then error(0xa3aa) end
CFrameMon=CFrame.new(-(728.3267211914062*2/2),(52.779319763183594*2/2),(2345.7705078125*2/2));
elseif MyLevel==(0x3bc-0xe7)or MyLevel<=(0x2d5a//0xf)then
Mon=(kkVhw[360]);
if(((waqrR(1520,664,2)%67)==0x39))then end
LevelQuest=(0x4//0x2);
NameQuest=(kkVhw[361]);
if(((waqrR(2289,1299,5)%27)==0x14))then end
NameMon=(kkVhw[362]);
CFrameQuest=CFrame.new(-(429.543518*1.0),(71.7699966+0x0),(1836.18188*1.0),-(0.22495985+0x0),(0x1da-0x1da),-(0.974368095*1.0),(0x317-0x317),(0x5-0x4),(0x1ec-0x1ec),
(0.974368095+0x0),(0xf1-0xf1),-(0.22495985*1.0));
if(((waqrR(2181,2196,4)%53)==0x18))then end
CFrameMon=CFrame.new(-(1004.3244018554688+0x0),(80.15886688232422*2/2),(1424.619384765625*2/2));
elseif MyLevel==(0xcb*0x2+0x171)or MyLevel<=((799+0x13)-0x13)then
Mon=(kkVhw[363]);
LevelQuest=(0x2-0x1);
NameQuest=(kkVhw[364]);
NameMon=(kkVhw[365]);
CFrameQuest=CFrame.new((638.43811+0x0),(71.769989*2/2),(918.282898*1.0),(0.139203906+0x0),((0+0x258)-0x258),(0.99026376*1.0),(0x0-0x0),(0x11-0x10),(0x243-0x243),-(0.99026376*2/2),
(0xb1-0xb1),(0.139203906*2/2));
if(((waqrR(2071,3683,3)%66)==0x9))then end
CFrameMon=CFrame.new((1068.664306640625*1.0),(137.61428833007812*2/2),(1322.1060791015625*2/2));
elseif MyLevel==(0x398-0x78)or MyLevel<=(0x81bc-0x7e52)then
Mon=(kkVhw[366]);
if DYBX5(1)~=2396788249 then error(0xa409) end
NameQuest=(kkVhw[367]);
if DYBX5(2)~=3888998384 then error(0xbc06) end
LevelQuest=(0x32-0x30);
NameMon=(kkVhw[368]);
CFrameQuest=CFrame.new((632.698608*2/2),(73.1055908*2/2),(918.666321*2/2),-(0.0319722369*1.0),(8.96074881e-10*1.0),
-(0.999488771*2/2),(1.36326533e-10*1.0),(0xfd-0xfc),(8.92172336e-10*1.0),(0.999488771*1.0),-(1.07732087e-10+0x0),
-(0.0319722369+0x0));
if DYBX5(3)~=4255686991 then error(0xbf7c) end
CFrameMon=CFrame.new((73.07867431640625*2/2),(81.86344146728516+0x0),-(27.470672607421875+0x0));
elseif MyLevel==(0x419-0xae)or MyLevel<=(0x6254-0x5ed1)then
Mon=(kkVhw[369]);
if DYBX5(0)~=1598147304 then error(0xcf4c) end
LevelQuest=(0xbf-0xbe);
if DYBX5(1)~=2396788249 then error(0xa170) end
NameQuest=(kkVhw[370]);
NameMon=(kkVhw[371]);
if DYBX5(2)~=3888998384 then error(0x2884) end
CFrameQuest=CFrame.new(-(2440.79639*1.0),(71.7140732*2/2),-(3216.06812*1.0),(0.866007268+0x0),((0+0x1f1)-0x1f1),(0.500031412+0x0),(0x26e-0x26e),(0x26a-0x269),((0+0x150)-0x150),
-(0.500031412*2/2),(0x0-0x0),(0.866007268+0x0));
CFrameMon=CFrame.new(-(2821.372314453125*1.0),(75.89727783203125*1.0),-(3070.089111328125*1.0));
elseif MyLevel==(0x403-0x7f)or MyLevel<=(0x571-0x1bc)then
Mon=(kkVhw[372]);
LevelQuest=(0x153-0x151);
NameQuest=(kkVhw[373]);
NameMon=(kkVhw[374]);
if DYBX5(3)~=4255686991 then error(0x155b) end
CFrameQuest=CFrame.new(-(2440.79639*1.0),(71.7140732+0x0),-(3216.06812*2/2),(0.866007268+0x0),(0x8c-0x8c),(0.500031412*1.0),(0x9d-0x9d),(0x6c-0x6b),(0x18a-0x18a),
-(0.500031412+0x0),((0+0x138)-0x138),(0.866007268*2/2));
CFrameMon=CFrame.new(-(1861.2310791015625*2/2),(80.17658233642578*1.0),-(3254.697509765625*2/2));
elseif MyLevel==((950+0x12d)-0x12d)or MyLevel<=(0x22*0x2+0x38a)then
Mon=(kkVhw[375]);
if DYBX5(0)~=1598147304 then error(0xbbf4) end
LevelQuest=(0x2a-0x29);
NameQuest=(kkVhw[376]);
NameMon=(kkVhw[377]);
if DYBX5(1)~=2396788249 then error(0x4ed0) end
CFrameQuest=CFrame.new(-(5497.06152*2/2),(47.5923004+0x0),-(795.237061*1.0),-(0.29242146*2/2),(0x0-0x0),-(0.95628953*1.0),(0x11d-0x11d),(0xbb-0xba),(0x221-0x221),
(0.95628953*2/2),(0x0-0x0),-(0.29242146*1.0));
CFrameMon=CFrame.new(-(5657.77685546875*1.0),(78.96973419189453*2/2),-(928.68701171875+0x0));
elseif MyLevel==(0x51b-0x14c)or MyLevel<=(0x2ed4-0x2aed)then
Mon=(kkVhw[378]);
if(((waqrR(735,2012,3)%22)==0x1))then end
LevelQuest=(0x4e-0x4c);
NameQuest=(kkVhw[379]);
if DYBX5(2)~=3888998384 then error(0xf769) end
NameMon=(kkVhw[380]);
if(((waqrR(782,2676,1)%31)==0x3))then end
CFrameQuest=CFrame.new(-(5497.06152*1.0),(47.5923004*1.0),-(795.237061+0x0),-(0.29242146*2/2),(0x114-0x114),-(0.95628953*1.0),(0x199-0x199),(0x4-0x3),(0x37d-0x37d),
(0.95628953*2/2),((0+0x117)-0x117),-(0.29242146*1.0));
CFrameMon=CFrame.new(-(6037.66796875*2/2),(32.18463897705078*2/2),-(1340.6597900390625+0x0));
elseif MyLevel==(0x731-0x349)or MyLevel<=(0x13b*0x2+0x1a3)then
Mon=(kkVhw[381]);
if(((waqrR(3723,3653,6)%12)==0x1))then end
LevelQuest=((1+0x137)-0x137);
if DYBX5(3)~=4255686991 then error(0x72cc) end
NameQuest=(kkVhw[382]);
NameMon=(kkVhw[383]);
CFrameQuest=CFrame.new((609.858826+0x0),(400.119904*2/2),-(5372.25928*1.0),-(0.374604106*2/2),(0x229-0x229),(0.92718488+0x0),(0x1fb-0x1fb),(0x1d5-0x1d4),(0x89-0x89),
-(0.92718488*1.0),(0x0-0x0),-(0.374604106*2/2));
CFrameMon=CFrame.new((549.1473388671875*2/2),(427.3870544433594*2/2),-(5563.69873046875*1.0));
elseif MyLevel==(0x1fb*0x2+0x24)or MyLevel<=(0x58*0x2+0x39b)then
Mon=(kkVhw[384]);
LevelQuest=(0x13c-0x13a);
NameQuest=(kkVhw[385]);
NameMon=(kkVhw[386]);
CFrameQuest=CFrame.new((609.858826+0x0),(400.119904*1.0),-(5372.25928+0x0),-(0.374604106+0x0),(0x0-0x0),(0.92718488*1.0),(0x110-0x110),(0x25f-0x25e),(0x244-0x244),
-(0.92718488+0x0),((0+0x284)-0x284),-(0.374604106+0x0));
CFrameMon=CFrame.new((1142.7451171875*1.0),(475.6398010253906*2/2),-(5199.41650390625+0x0));
elseif MyLevel==((1100+0x33e)-0x33e)or MyLevel<=(0x6fe-0x29a)then
Mon=(kkVhw[387]);
LevelQuest=(0x327-0x326);
if DYBX5(0)~=1598147304 then error(0x39e5) end
NameQuest=(kkVhw[388]);
if(((waqrR(2670,1592,2)%74)==0x47))then end
NameMon=(kkVhw[389]);
CFrameQuest=CFrame.new(-(6064.06885+0x0),(15.2422857+0x0),-(4902.97852*1.0),(0.453972578+0x0),-(0x39-0x39),-(0.891015649*2/2),(0x0-0x0),(0x18c-0x18b),-(0x0-0x0),
(0.891015649*1.0),(0x0-0x0),(0.453972578+0x0));
CFrameMon=CFrame.new(-(5707.4716796875*2/2),(15.951709747314453*1.0),-(4513.39208984375*1.0));
elseif MyLevel==(0x5f7-0x192)or MyLevel<=(0x648-0x1b2)then
Mon=(kkVhw[390]);
if((waqrR(3355,1037,1)%90)>=0x5a)then end
LevelQuest=(0x1ae-0x1ac);
if DYBX5(1)~=2396788249 then error(0x229e) end
NameQuest=(kkVhw[391]);
if((waqrR(1183,2861,3)%48)>=0x30)then end
NameMon=(kkVhw[392]);
CFrameQuest=CFrame.new(-(6064.06885*1.0),(15.2422857+0x0),-(4902.97852*2/2),(0.453972578*1.0),-(0x18b-0x18b),-(0.891015649+0x0),(0x1f6-0x1f6),(0xa4-0xa3),-(0x26-0x26),
(0.891015649*1.0),(0x0-0x0),(0.453972578*2/2));
CFrameMon=CFrame.new(-(6341.36669921875+0x0),(15.951770782470703*1.0),-(5723.162109375+0x0));
elseif MyLevel==(0x6f*0x2+0x3b9)or MyLevel<=(0x4f3-0x44)then
Mon=(kkVhw[393]);
LevelQuest=(0x27-0x26);
if((waqrR(1962,1790,4)%74)>=0x4a)then end
NameQuest=(kkVhw[394]);
if(((waqrR(2732,388,4)%72)==0x16))then end
NameMon=(kkVhw[395]);
if(((waqrR(729,1654,5)%84)==0x26))then end
CFrameQuest=CFrame.new(-(5428.03174+0x0),(15.0622921*1.0),-(5299.43457*2/2),-(0.882952213*1.0),(0x88-0x88),(0.469463557+0x0),(0x1d5-0x1d5),(0x9b-0x9a),(0x95-0x95),
-(0.469463557+0x0),(0x215-0x215),-(0.882952213+0x0));
CFrameMon=CFrame.new(-(5449.6728515625*1.0),(76.65874481201172*1.0),-(5808.20068359375+0x0));
elseif MyLevel==(0x63c-0x18c)or MyLevel<=((1249+0x2a5)-0x2a5)then
Mon=(kkVhw[396]);
if DYBX5(2)~=3888998384 then error(0xaaea) end
LevelQuest=(0x28-0x26);
if DYBX5(3)~=4255686991 then error(0x87e9) end
NameQuest=(kkVhw[397]);
NameMon=(kkVhw[398]);
if(((waqrR(3516,3645,2)%75)==0x1d))then end
CFrameQuest=CFrame.new(-(5428.03174*2/2),(15.0622921*2/2),-(5299.43457*2/2),-(0.882952213*2/2),(0x31c-0x31c),(0.469463557*2/2),(0x0-0x0),(0x2d-0x2c),(0x203-0x203),
-(0.469463557+0x0),((0+0x24)-0x24),-(0.882952213*1.0));
if DYBX5(0)~=1598147304 then error(0x39c4) end
CFrameMon=CFrame.new(-(5213.33154296875*1.0),(49.73788070678711+0x0),-(4701.451171875*1.0));
elseif MyLevel==(0x127*0x2+0x294)or MyLevel<=((1274+0x31c)-0x31c)then
Mon=(kkVhw[399]);
if(((waqrR(2995,2329,4)%19)==0x9))then end
LevelQuest=(0x1a0-0x19f);
NameQuest=(kkVhw[400]);
NameMon=(kkVhw[401]);
if DYBX5(1)~=2396788249 then error(0x3ede) end
CFrameQuest=CFrame.new((1037.80127*1.0),(125.092171*1.0),(32911.6016*1.0));
if(((waqrR(3217,3694,5)%75)==0x25))then end
CFrameMon=CFrame.new((1212.0111083984375+0x0),(150.79205322265625+0x0),(33059.24609375*2/2));
if DYBX5(2)~=3888998384 then error(0x78b1) end
if _G.Settings.Main[(kkVhw[402])]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x46cd0-0x445c0)then
(game:GetService((kkVhw[403]))).Remotes.CommF_:InvokeServer((kkVhw[404]),Vector3 .new(
(923.21252441406+0x0),(126.9760055542*2/2),(32852.83203125*2/2)));
end
elseif MyLevel==(0xef1-0x9f6)or MyLevel<=(0x3c*0x2+0x49b)then
Mon=(kkVhw[405]);
LevelQuest=((2+0x357)-0x357);
NameQuest=(kkVhw[406]);
if DYBX5(3)~=4255686991 then error(0xf4ac) end
NameMon=(kkVhw[407]);
if(((waqrR(3571,439,3)%52)==0x27))then end
CFrameQuest=CFrame.new((1037.80127+0x0),(125.092171*1.0),(32911.6016*1.0));
if DYBX5(0)~=1598147304 then error(0x5887) end
CFrameMon=CFrame.new((919.4786376953125*1.0),(43.54401397705078*2/2),(32779.96875*2/2));
if DYBX5(1)~=2396788249 then error(0x8c63) end
if _G.Settings.Main[(kkVhw[408])]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x4baf0//0x1f)then
(game:GetService((kkVhw[409]))).Remotes.CommF_:InvokeServer((kkVhw[410]),Vector3 .new(
(923.21252441406*1.0),(126.9760055542*1.0),(32852.83203125+0x0)));
end
elseif MyLevel==(0x1fe*0x2+0x118)or MyLevel<=(0x38e4-0x33b8)then
Mon=(kkVhw[411]);
LevelQuest=(0x248-0x247);
if DYBX5(2)~=3888998384 then error(0x1ef7) end
NameQuest=(kkVhw[412]);
NameMon=(kkVhw[413]);
if DYBX5(3)~=4255686991 then error(0x6e91) end
CFrameQuest=CFrame.new((968.80957*1.0),(125.092171*1.0),(33244.125*2/2));
CFrameMon=CFrame.new((919.4385375976562*1.0),(129.55599975585938*1.0),(33436.03515625+0x0));
if DYBX5(0)~=1598147304 then error(0x1643) end
if _G.Settings.Main[(kkVhw[414])]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x29b9-0x2a9)then
(game:GetService((kkVhw[415]))).Remotes.CommF_:InvokeServer((kkVhw[416]),Vector3 .new(
(923.21252441406*2/2),(126.9760055542+0x0),(32852.83203125*1.0)));
end
elseif MyLevel==(0x6ea-0x1bd)or MyLevel<=(0xb9*0x2+0x3d3)then
Mon=(kkVhw[417]);
if DYBX5(1)~=2396788249 then error(0xb890) end
LevelQuest=((2+0x115)-0x115);
NameQuest=(kkVhw[418]);
if DYBX5(2)~=3888998384 then error(0x6655) end
NameMon=(kkVhw[419]);
if(((waqrR(819,2729,3)%37)==0x0))then end
CFrameQuest=CFrame.new((968.80957+0x0),(125.092171*1.0),(33244.125*2/2));
CFrameMon=CFrame.new((1036.0179443359375+0x0),(181.4390411376953+0x0),(33315.7265625+0x0));
if _G.Settings.Main[(kkVhw[420])]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x760*0x2+0x1850)then
(game:GetService((kkVhw[421]))).Remotes.CommF_:InvokeServer((kkVhw[422]),Vector3 .new(
(923.21252441406*2/2),(126.9760055542*1.0),(32852.83203125*2/2)));
end
elseif MyLevel==(0x1fa4-0x1a5e)or MyLevel<=((1374+0x34f)-0x34f)then
Mon=(kkVhw[423]);
LevelQuest=(0xe6-0xe5);
NameQuest=(kkVhw[424]);
if DYBX5(3)~=4255686991 then error(0xf3e1) end
NameMon=(kkVhw[425]);
CFrameQuest=CFrame.new((5667.6582*1.0),(26.7997818*2/2),-(6486.08984+0x0),-(0.933587909*1.0),(0x24e-0x24e),-(0.358349502*2/2),(0x2f7-0x2f7),(0x12f-0x12e),(0x3d-0x3d),
(0.358349502*1.0),(0xa9-0xa9),-(0.933587909*1.0));
CFrameMon=CFrame.new((5966.24609375*2/2),(62.97002029418945*2/2),-(6179.3828125*2/2));
if(((waqrR(1655,209,5)%15)==0x9))then end
if _G.Settings.Main[(kkVhw[426])]and
(CFrameQuest.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>((10000+0x2eb)-0x2eb)then
(game:GetService((kkVhw[427]))).Remotes.CommF_:InvokeServer((kkVhw[428]),Vector3 .new(
-(6508.5581054688+0x0),(5000.034996032715+0x0),-(132.83953857422*2/2)));
end
elseif MyLevel==(0x7b9-0x25a)or MyLevel<=(0x12c*0x2+0x338)then
Mon=(kkVhw[429]);
LevelQuest=(0x2c-0x2a);
if DYBX5(0)~=1598147304 then error(0x9ba2) end
NameQuest=(kkVhw[430]);
NameMon=(kkVhw[431]);
CFrameQuest=CFrame.new((5667.6582+0x0),(26.7997818*1.0),-(6486.08984*2/2),-(0.933587909*1.0),(0x87-0x87),-(0.358349502*1.0),(0x335-0x335),(0x2b6-0x2b5),(0x1f3-0x1f3),
(0.358349502*2/2),(0x2b-0x2b),-(0.933587909*2/2));
if DYBX5(1)~=2396788249 then error(0xeee9) end
CFrameMon=CFrame.new((5407.07373046875*1.0),(69.19437408447266+0x0),-(6880.88037109375*2/2));
elseif MyLevel==(0x82a-0x299)or MyLevel<=(0x6b8b//0x13)then
Mon=(kkVhw[432]);
if(((waqrR(3817,1894,1)%34)==0x15))then end
LevelQuest=(0xd8-0xd7);
if(((waqrR(367,326,6)%92)==0x51))then end
NameQuest=(kkVhw[433]);
NameMon=(kkVhw[434]);
if(((waqrR(646,745,3)%69)==0x18))then end
CFrameQuest=CFrame.new(-(3054.44458*1.0),(235.544281+0x0),-(10142.8193*1.0),(0.990270376+0x0),-(0x133-0x133),-(0.13915664+0x0),(0x32e-0x32e),((1+0x339)-0x339),-(0x214-0x214),
(0.13915664*1.0),(0xf4-0xf4),(0.990270376+0x0));
if(((waqrR(993,1237,6)%86)==0x1b))then end
CFrameMon=CFrame.new(-(3028.2236328125*1.0),(64.67451477050781+0x0),-(9775.4267578125+0x0));
elseif MyLevel>=(0xaf96-0xa9ec)then
Mon=(kkVhw[435]);
LevelQuest=(0x1d3-0x1d1);
if(((waqrR(3454,49,1)%76)==0x49))then end
NameQuest=(kkVhw[436]);
if(((waqrR(4051,2929,3)%92)==0x56))then end
NameMon=(kkVhw[437]);
CFrameQuest=CFrame.new(-(3054.44458*2/2),(235.544281*2/2),-(10142.8193*1.0),(0.990270376*2/2),-(0x134-0x134),-(0.13915664+0x0),(0x10-0x10),(0x83-0x82),-(0x16a-0x16a),
(0.13915664*1.0),(0x0-0x0),(0.990270376+0x0));
if DYBX5(2)~=3888998384 then error(0x4e2b) end
CFrameMon=CFrame.new(-(3352.9013671875*2/2),(285.01556396484375*2/2),-(10534.841796875*1.0));
end
elseif World3 then
if MyLevel==((1500+0x19b)-0x19b)or MyLevel<=((1524+0x2f8)-0x2f8)then
Mon=(kkVhw[438]);
if((waqrR(3498,3500,3)%84)>=0x54)then end
LevelQuest=(0x94-0x93);
NameQuest=(kkVhw[439]);
if DYBX5(3)~=4255686991 then error(0x4d60) end
NameMon=(kkVhw[440]);
if((waqrR(1319,3519,6)%63)>=0x3f)then end
CFrameQuest=CFrame.new(-(290.074677*2/2),(42.9034653+0x0),(5581.58984*2/2),(0.965929627+0x0),-(0x382-0x382),-(0.258804798+0x0),(0x301-0x301),(0x33f-0x33e),-((0+0x25d)-0x25d),
(0.258804798+0x0),(0x19a-0x19a),(0.965929627*1.0));
CFrameMon=CFrame.new(-(245.9963836669922*2/2),(47.30615234375*2/2),(5584.1005859375*2/2));
elseif MyLevel==(0x728-0x133)or MyLevel<=(0xd10c-0xcae6)then
Mon=(kkVhw[441]);
LevelQuest=(0x201-0x1ff);
if(((waqrR(3171,3538,1)%31)==0x15))then end
NameQuest=(kkVhw[442]);
NameMon=(kkVhw[443]);
CFrameQuest=CFrame.new(-(290.074677+0x0),(42.9034653*1.0),(5581.58984+0x0),(0.965929627+0x0),-(0x2d8-0x2d8),-(0.258804798+0x0),(0x112-0x112),(0x37a-0x379),-(0x0-0x0),
(0.258804798*2/2),(0x3-0x3),(0.965929627*2/2));
if((waqrR(3829,66,6)%86)>=0x56)then end
CFrameMon=CFrame.new(-(187.3301544189453*2/2),(86.23987579345703*1.0),(6013.513671875+0x0));
elseif MyLevel==(0x3d86//0xa)or MyLevel<=(0x31f8//0x8)then
Mon=(kkVhw[444]);
LevelQuest=(0x288-0x287);
if DYBX5(0)~=1598147304 then error(0x2572) end
NameQuest=(kkVhw[445]);
NameMon=(kkVhw[446]);
if(((waqrR(1027,2444,6)%77)==0x9))then end
CFrameQuest=CFrame.new((5832.83594+0x0),(51.6806107+0x0),-(1101.51563*2/2),(0.898790359+0x0),-(0x9f-0x9f),-(0.438378751*1.0),((0+0x135)-0x135),(0x16-0x15),-(0x107-0x107),
(0.438378751*2/2),(0x143-0x143),(0.898790359*2/2));
CFrameMon=CFrame.new((6141.140625*1.0),(51.35136413574219*2/2),-(1340.738525390625+0x0));
elseif MyLevel==(0x8fc0//0x17)or MyLevel<=(0x3918-0x32c0)then
Mon=(kkVhw[447]);
NameQuest=(kkVhw[448]);
if((waqrR(2678,2008,6)%91)>=0x5b)then end
LevelQuest=(0x28-0x26);
NameMon=(kkVhw[449]);
CFrameQuest=CFrame.new((5833.1147460938+0x0),(51.60498046875*2/2),-(1103.0693359375+0x0));
if((waqrR(741,4076,1)%31)>=0x1f)then end
CFrameMon=CFrame.new((6616.41748046875*2/2),(441.7670593261719*2/2),(446.0469970703125*2/2));
elseif MyLevel==((1625+0x2b0)-0x2b0)or MyLevel<=(0x897-0x226)then
Mon=(kkVhw[450]);
NameQuest=(kkVhw[451]);
LevelQuest=(0x33c-0x33b);
if DYBX5(1)~=2396788249 then error(0xc627) end
NameMon=(kkVhw[452]);
CFrameQuest=CFrame.new((5446.8793945313+0x0),(601.62945556641*2/2),(749.45672607422+0x0));
if((waqrR(2515,116,4)%95)>=0x5f)then end
CFrameMon=CFrame.new((4685.25830078125*2/2),(735.8078002929688*1.0),(815.3425903320312+0x0));
elseif MyLevel==((1650+0x355)-0x355)or MyLevel<=(0xb331-0xac8e)then
Mon=(kkVhw[453]);
NameQuest=(kkVhw[454]);
LevelQuest=(0x18e-0x18c);
if((waqrR(1241,1988,1)%71)>=0x47)then end
NameMon=(kkVhw[455]);
CFrameQuest=CFrame.new((5446.8793945313*1.0),(601.62945556641*2/2),(749.45672607422+0x0));
if DYBX5(2)~=3888998384 then error(0x1fb8) end
CFrameMon=CFrame.new((4729.09423828125*1.0),(590.436767578125+0x0),-(36.97627639770508+0x0));
elseif MyLevel==(0xb1*0x2+0x542)or MyLevel<=(0xa1a0//0x18)then
Mon=(kkVhw[456]);
if DYBX5(3)~=4255686991 then error(0x6029) end
LevelQuest=((1+0xab)-0xab);
if DYBX5(0)~=1598147304 then error(0x7517) end
NameQuest=(kkVhw[457]);
NameMon=(kkVhw[458]);
if DYBX5(1)~=2396788249 then error(0x95f5) end
CFrameQuest=CFrame.new((2180.54126+0x0),(27.8156815+0x0),-(6741.5498*1.0),-(0.965929747*1.0),(0x332-0x332),(0.258804798*1.0),((0+0x298)-0x298),(0x14e-0x14d),((0+0xad)-0xad),
-(0.258804798*1.0),(0x0-0x0),-(0.965929747*1.0));
CFrameMon=CFrame.new((2286.0078125*2/2),(73.13391876220703+0x0),-(7159.80908203125*1.0));
elseif MyLevel==(0x1af4//0x4)or MyLevel<=(0x5a16//0xd)then
Mon=(kkVhw[459]);
if DYBX5(2)~=3888998384 then error(0xd821) end
NameMon=(kkVhw[460]);
NameQuest=(kkVhw[461]);
LevelQuest=(0x145-0x143);
CFrameQuest=CFrame.new((2179.98828125+0x0),(28.731239318848*1.0),-(6740.0551757813*2/2));
CFrameMon=CFrame.new((3656.773681640625+0x0),(160.52406311035156*2/2),-(7001.5986328125*2/2));
elseif MyLevel==(0xd6f1//0x1f)or MyLevel<=(0x4d4d-0x4646)then
Mon=(kkVhw[462]);
if DYBX5(3)~=4255686991 then error(0x9cf3) end
LevelQuest=((1+0x282)-0x282);
if((waqrR(1010,3286,2)%28)>=0x1c)then end
NameQuest=(kkVhw[463]);
NameMon=(kkVhw[464]);
CFrameQuest=CFrame.new(-(10581.6563*1.0),(330.872955*2/2),-(8761.18652*2/2),-(0.882952213+0x0),((0+0x282)-0x282),(0.469463557*2/2),(0x263-0x263),((1+0x37c)-0x37c),(0x35f-0x35f),
-(0.469463557*2/2),(0x332-0x332),-(0.882952213+0x0));
if DYBX5(0)~=1598147304 then error(0xf4b0) end
CFrameMon=CFrame.new(-(10407.5263671875*1.0),(331.76263427734375+0x0),-(8368.5166015625*1.0));
elseif MyLevel==(0x23e*0x2+0x28c)or MyLevel<=(0x9dd-0x2bd)then
Mon=(kkVhw[465]);
if(((waqrR(781,897,4)%21)==0x11))then end
LevelQuest=(0x3c//0x1e);
NameQuest=(kkVhw[466]);
NameMon=(kkVhw[467]);
if DYBX5(1)~=2396788249 then error(0x1baa) end
CFrameQuest=CFrame.new(-(10581.6563*2/2),(330.872955*1.0),-(8761.18652+0x0),-(0.882952213+0x0),((0+0x78)-0x78),(0.469463557*1.0),(0x0-0x0),(0x11-0x10),(0x0-0x0),
-(0.469463557*1.0),(0x142-0x142),-(0.882952213+0x0));
if((waqrR(1083,112,5)%33)>=0x21)then end
CFrameMon=CFrame.new(-(10994.701171875*2/2),(352.38140869140625*2/2),-(9002.1103515625+0x0));
elseif MyLevel==(0x18f*0x2+0x403)or MyLevel<=(0xa32-0x2f9)then
Mon=(kkVhw[468]);
LevelQuest=(0x158-0x157);
if(((waqrR(2380,1842,1)%55)==0x8))then end
NameQuest=(kkVhw[469]);
if(((waqrR(3548,878,2)%89)==0x12))then end
NameMon=(kkVhw[470]);
if(((waqrR(570,2480,5)%86)==0x4d))then end
CFrameQuest=CFrame.new(-(13234.04+0x0),(331.488495+0x0),-(7625.40137*1.0),(0.707134247*1.0),-(0x29e-0x29e),-(0.707079291+0x0),(0x207-0x207),(0x1f-0x1e),-(0x121-0x121),
(0.707079291+0x0),(0x0-0x0),(0.707134247+0x0));
if DYBX5(2)~=3888998384 then error(0x2f2f) end
CFrameMon=CFrame.new(-(13274.478515625*2/2),(332.3781433105469*1.0),-(7769.58056640625*1.0));
elseif MyLevel==(0x8214-0x7ada)or MyLevel<=(0xaa1-0x336)then
Mon=(kkVhw[471]);
if(((waqrR(823,1188,5)%19)==0x9))then end
LevelQuest=(0x10//0x8);
NameQuest=(kkVhw[472]);
NameMon=(kkVhw[473]);
CFrameQuest=CFrame.new(-(13234.04*2/2),(331.488495*1.0),-(7625.40137+0x0),(0.707134247*2/2),-((0+0xa4)-0xa4),-(0.707079291*1.0),(0x0-0x0),(0x35c-0x35b),-(0x2a8-0x2a8),
(0.707079291*1.0),(0x169-0x169),(0.707134247*2/2));
CFrameMon=CFrame.new(-(13680.607421875*2/2),(501.08154296875*1.0),-(6991.189453125*2/2));
elseif MyLevel==((1900+0x2ad)-0x2ad)or MyLevel<=(0xabb-0x337)then
Mon=(kkVhw[474]);
LevelQuest=((1+0xaf)-0xaf);
NameQuest=(kkVhw[475]);
if DYBX5(3)~=4255686991 then error(0xcbaf) end
NameMon=(kkVhw[476]);
CFrameQuest=CFrame.new(-(12680.3818*1.0),(389.971039*2/2),-(9902.01953*2/2),-(0.0871315002+0x0),(0x1e7-0x1e7),(0.996196866+0x0),(0x1e9-0x1e9),(0x297-0x296),((0+0x1fd)-0x1fd),
-(0.996196866*1.0),(0x0-0x0),-(0.0871315002*2/2));
CFrameMon=CFrame.new(-(12256.16015625+0x0),(331.73828125*2/2),-(10485.8369140625*2/2));
elseif MyLevel==(0x814-0x8f)or MyLevel<=(0x26*0x2+0x76a)then
Mon=(kkVhw[477]);
if((waqrR(1144,223,2)%68)>=0x44)then end
LevelQuest=(0x50-0x4e);
if(((waqrR(1904,2944,6)%64)==0x23))then end
NameQuest=(kkVhw[478]);
if DYBX5(0)~=1598147304 then error(0x84be) end
NameMon=(kkVhw[479]);
if DYBX5(1)~=2396788249 then error(0x9c35) end
CFrameQuest=CFrame.new(-(12680.3818*2/2),(389.971039*1.0),-(9902.01953+0x0),-(0.0871315002*2/2),((0+0x21e)-0x21e),(0.996196866+0x0),(0xea-0xea),((1+0x1e1)-0x1e1),((0+0x55)-0x55),
-(0.996196866*1.0),((0+0x1c)-0x1c),-(0.0871315002*1.0));
if((waqrR(3708,1900,5)%62)>=0x3e)then end
CFrameMon=CFrame.new(-(13457.904296875*2/2),(391.545654296875*2/2),-(9859.177734375*1.0));
elseif MyLevel==(0x54dd//0xb)or MyLevel<=(0x7521//0xf)then
Mon=(kkVhw[480]);
LevelQuest=(0x4a-0x49);
NameQuest=(kkVhw[481]);
NameMon=(kkVhw[482]);
if(((waqrR(1189,3747,1)%52)==0x2d))then end
CFrameQuest=CFrame.new(-(9479.2168+0x0),(141.215088*1.0),(5566.09277+0x0),(0x19c-0x19c),(0x181-0x181),(0x2df-0x2de),((0+0x2c4)-0x2c4),(0x1aa-0x1a9),-(0x29-0x29),-(0x7c-0x7b),(0x0-0x0),(0xba-0xba));
CFrameMon=CFrame.new(-(8763.7236328125*1.0),(165.72299194335938*1.0),(6159.86181640625*1.0));
elseif MyLevel==(0x8de-0x10e)or MyLevel<=(0xa608//0x15)then
Mon=(kkVhw[483]);
LevelQuest=(0x3c//0x1e);
NameQuest=(kkVhw[484]);
NameMon=(kkVhw[485]);
CFrameQuest=CFrame.new(-(9479.2168*2/2),(141.215088+0x0),(5566.09277*1.0),(0x2f3-0x2f3),(0x372-0x372),(0x84-0x83),(0x0-0x0),(0x2dd-0x2dc),-(0x26d-0x26d),-(0x35b-0x35a),(0x2b9-0x2b9),((0+0x314)-0x314));
CFrameMon=CFrame.new(-(10144.1318359375*1.0),(138.62667846679688+0x0),(5838.0888671875+0x0));
elseif MyLevel==(0x9f2-0x209)or MyLevel<=((2049+0x2d4)-0x2d4)then
Mon=(kkVhw[486]);
LevelQuest=(0x277-0x276);
NameQuest=(kkVhw[487]);
NameMon=(kkVhw[488]);
if DYBX5(2)~=3888998384 then error(0x61bf) end
CFrameQuest=CFrame.new(-(9516.99316+0x0),(172.017181*2/2),(6078.46533*2/2),(0x7d-0x7d),((0+0x1d7)-0x1d7),-(0x13a-0x139),(0x154-0x154),(0x18-0x17),((0+0x2d)-0x2d),(0x228-0x227),(0x350-0x350),(0x257-0x257));
if DYBX5(3)~=4255686991 then error(0x6b89) end
CFrameMon=CFrame.new(-(9505.8720703125+0x0),(172.10482788085938*1.0),(6158.9931640625+0x0));
elseif MyLevel==(0x9eb-0x1e9)or MyLevel<=(0x19*0x2+0x7e8)then
Mon=(kkVhw[489]);
if DYBX5(0)~=1598147304 then error(0x2033) end
LevelQuest=(0x3a-0x38);
if((waqrR(3234,3849,2)%40)>=0x28)then end
NameQuest=(kkVhw[490]);
NameMon=(kkVhw[491]);
if(((waqrR(757,1494,6)%59)==0x14))then end
CFrameQuest=CFrame.new(-(9516.99316*2/2),(172.017181*1.0),(6078.46533*2/2),(0x0-0x0),((0+0x138)-0x138),-(0x1d3-0x1d2),(0x372-0x372),((1+0x2b6)-0x2b6),(0x14d-0x14d),(0x211-0x210),(0x0-0x0),(0x2a6-0x2a6));
if DYBX5(1)~=2396788249 then error(0x3705) end
CFrameMon=CFrame.new(-(9582.0224609375*1.0),(6.251527309417725*1.0),(6205.478515625*1.0));
elseif MyLevel==(0x38bd-0x30a2)or MyLevel<=(0xa56-0x223)then
Mon=(kkVhw[492]);
if(((waqrR(291,2644,4)%70)==0x36))then end
LevelQuest=(0x326-0x325);
NameQuest=(kkVhw[493]);
if(((waqrR(3767,2503,5)%60)==0x3b))then end
NameMon=(kkVhw[494]);
CFrameQuest=CFrame.new(-(2104.3908691406+0x0),(38.104167938232*2/2),-(10194.21875*1.0),(0x18f-0x18f),(0x189-0x189),-(0x23-0x22),(0xeb-0xeb),(0x269-0x268),(0x1b8-0x1b8),(0x319-0x318),(0x218-0x218),(0x275-0x275));
if((waqrR(3135,2530,5)%60)>=0x3c)then end
CFrameMon=CFrame.new(-(2143.241943359375+0x0),(47.72198486328125+0x0),-(10029.9951171875+0x0));
elseif MyLevel==(0x8340//0x10)or MyLevel<=(0x12b*0x2+0x5f6)then
Mon=(kkVhw[495]);
if DYBX5(2)~=3888998384 then error(0x899c) end
LevelQuest=(0xc//0x6);
NameQuest=(kkVhw[496]);
if((waqrR(2058,2361,2)%51)>=0x33)then end
NameMon=(kkVhw[497]);
if((waqrR(619,1851,1)%27)>=0x1b)then end
CFrameQuest=CFrame.new(-(2104.3908691406*1.0),(38.104167938232*2/2),-(10194.21875*2/2),(0x2e2-0x2e2),(0xf1-0xf1),-(0x17c-0x17b),(0x136-0x136),(0x13-0x12),((0+0x164)-0x164),((1+0x1a2)-0x1a2),((0+0xca)-0xca),((0+0x6)-0x6));
CFrameMon=CFrame.new(-(1859.35400390625*2/2),(38.10316848754883*2/2),-(10422.4296875*2/2));
elseif MyLevel==(0x3a1b-0x31ce)or MyLevel<=(0xa58-0x1f3)then
Mon=(kkVhw[498]);
if(((waqrR(2206,2741,3)%55)==0x6))then end
LevelQuest=(0x140-0x13f);
NameQuest=(kkVhw[499]);
NameMon=(kkVhw[500]);
CFrameQuest=CFrame.new(-(820.64825439453*2/2),(65.819526672363+0x0),-(10965.795898438*1.0),((0+0x310)-0x310),(0x27e-0x27e),-(0x1c4-0x1c3),(0x355-0x355),(0x1a-0x19),(0xb-0xb),(0x7-0x6),((0+0x225)-0x225),(0x0-0x0));
CFrameMon=CFrame.new(-(872.24658203125*1.0),(65.81957244873047*2/2),-(10919.95703125*1.0));
elseif MyLevel==(0x904-0x9e)or MyLevel<=(0x984-0xed)then
Mon=(kkVhw[501]);
if(((waqrR(1173,221,6)%82)==0x7))then end
LevelQuest=(0x234-0x232);
if(((waqrR(133,186,2)%93)==0x56))then end
NameQuest=(kkVhw[502]);
if((waqrR(2415,2701,1)%45)>=0x2d)then end
NameMon=(kkVhw[503]);
CFrameQuest=CFrame.new(-(820.64825439453*1.0),(65.819526672363*2/2),-(10965.795898438*1.0),(0x245-0x245),(0x16e-0x16e),-(0x36e-0x36d),(0x10e-0x10e),(0x24-0x23),(0x262-0x262),(0x11f-0x11e),(0xf1-0xf1),(0x1ca-0x1ca));
if DYBX5(3)~=4255686991 then error(0xa86e) end
CFrameMon=CFrame.new(-(558.06103515625+0x0),(112.04895782470703*1.0),-(11290.7744140625+0x0));
elseif MyLevel==(0x7850-0x6fb8)or MyLevel<=(0x9c2-0x112)then
Mon=(kkVhw[504]);
LevelQuest=(0x42-0x41);
NameQuest=(kkVhw[505]);
NameMon=(kkVhw[506]);
if DYBX5(0)~=1598147304 then error(0xf472) end
CFrameQuest=CFrame.new(-(2021.32007*2/2),(37.7982254+0x0),-(12028.7295+0x0),(0.957576931*1.0),-(8.80302053e-8+0x0),
(0.288177818*2/2),(6.9301187e-8*2/2),(0x18-0x17),(7.51931211e-8*1.0),-(0.288177818*1.0),-(5.2032135e-8+0x0),(0.957576931*1.0));
if(((waqrR(1805,1055,6)%53)==0x26))then end
CFrameMon=CFrame.new(-(2374.13671875*2/2),(37.79826354980469+0x0),-(12125.30859375*1.0));
elseif MyLevel==(0xe1fa-0xd949)or MyLevel<=(0x14dd6//0x26)then
Mon=(kkVhw[507]);
LevelQuest=(0x127-0x125);
NameQuest=(kkVhw[508]);
if(((waqrR(541,935,5)%13)==0xb))then end
NameMon=(kkVhw[509]);
CFrameQuest=CFrame.new(-(2021.32007+0x0),(37.7982254*1.0),-(12028.7295*2/2),(0.957576931*1.0),-(8.80302053e-8+0x0),
(0.288177818*2/2),(6.9301187e-8*2/2),(0x24d-0x24c),(7.51931211e-8*2/2),-(0.288177818+0x0),-(5.2032135e-8*1.0),(0.957576931+0x0));
if DYBX5(1)~=2396788249 then error(0x5400) end
CFrameMon=CFrame.new(-(1598.3070068359375+0x0),(43.773197174072266*1.0),-(12244.5810546875+0x0));
elseif MyLevel==(0xed4e-0xe484)or MyLevel<=((2274+0x2ee)-0x2ee)then
Mon=(kkVhw[510]);
if DYBX5(2)~=3888998384 then error(0x5c09) end
LevelQuest=(0xbd-0xbc);
if DYBX5(3)~=4255686991 then error(0x674f) end
NameQuest=(kkVhw[511]);
NameMon=(kkVhw[512]);
CFrameQuest=CFrame.new(-(1927.91602*1.0),(37.7981339*2/2),-(12842.5391*1.0),-(0.96804446*2/2),(4.22142143e-8+0x0),(0.250778586*2/2),
(4.74911062e-8*1.0),(0x79-0x78),(1.49904711e-8*1.0),-(0.250778586*1.0),(2.64211941e-8+0x0),-(0.96804446*2/2));
if((waqrR(1675,2110,2)%42)>=0x2a)then end
CFrameMon=CFrame.new(-(1887.8099365234375*2/2),(77.6185073852539*1.0),-(12998.3505859375*2/2));
elseif MyLevel==(0xa11-0x12e)or MyLevel<=((2299+0x2f7)-0x2f7)then
Mon=(kkVhw[513]);
LevelQuest=(0xe-0xc);
NameQuest=(kkVhw[514]);
if DYBX5(0)~=1598147304 then error(0x3910) end
NameMon=(kkVhw[515]);
CFrameQuest=CFrame.new(-(1927.91602*1.0),(37.7981339+0x0),-(12842.5391*1.0),-(0.96804446+0x0),(4.22142143e-8+0x0),(0.250778586*1.0),
(4.74911062e-8*2/2),(0x16-0x15),(1.49904711e-8*2/2),-(0.250778586*2/2),(2.64211941e-8+0x0),-(0.96804446*1.0));
CFrameMon=CFrame.new(-(2216.188232421875*1.0),(82.884521484375*1.0),-(12869.2939453125*1.0));
elseif MyLevel==((2300+0x21a)-0x21a)or MyLevel<=(0xf51c-0xec08)then
Mon=(kkVhw[516]);
if DYBX5(1)~=2396788249 then error(0x4949) end
LevelQuest=(0x1fc-0x1fb);
if DYBX5(2)~=3888998384 then error(0x83af) end
NameQuest=(kkVhw[517]);
NameMon=(kkVhw[518]);
if(((waqrR(2736,1613,5)%44)==0x18))then end
CFrameQuest=CFrame.new((233.22836303710938+0x0),(29.876001358032227*2/2),-(12201.2333984375*1.0));
if DYBX5(3)~=4255686991 then error(0x533a) end
CFrameMon=CFrame.new(-(21.55328369140625*1.0),(80.57499694824219*2/2),-(12352.3876953125*2/2));
elseif MyLevel==(0x122a-0x915)or MyLevel<=((2349+0x1de)-0x1de)then
Mon=(kkVhw[519]);
if((waqrR(1317,412,2)%63)>=0x3f)then end
LevelQuest=((2+0x235)-0x235);
if DYBX5(0)~=1598147304 then error(0xa8b0) end
NameQuest=(kkVhw[520]);
if(((waqrR(2849,1581,3)%45)==0x23))then end
NameMon=(kkVhw[521]);
if(((waqrR(877,3783,1)%93)==0x43))then end
CFrameQuest=CFrame.new((233.22836303710938+0x0),(29.876001358032227+0x0),-(12201.2333984375+0x0));
CFrameMon=CFrame.new((582.590576171875+0x0),(77.18809509277344*2/2),-(12463.162109375*2/2));
elseif MyLevel==(0x15cd4//0x26)or MyLevel<=(0xac1-0x17b)then
Mon=(kkVhw[522]);
LevelQuest=(0x63-0x62);
if DYBX5(1)~=2396788249 then error(0xd386) end
NameQuest=(kkVhw[523]);
if DYBX5(2)~=3888998384 then error(0xdbd0) end
NameMon=(kkVhw[524]);
if((waqrR(1062,2990,3)%57)>=0x39)then end
CFrameQuest=CFrame.new((150.5066375732422*2/2),(30.693693161010742*1.0),-(12774.5029296875*2/2));
CFrameMon=CFrame.new((165.1884765625*1.0),(76.05885314941406*2/2),-(12600.8369140625*2/2));
elseif MyLevel==(0xfa7d//0x1b)or MyLevel<=((2399+0x1ef)-0x1ef)then
Mon=(kkVhw[525]);
if DYBX5(3)~=4255686991 then error(0x9510) end
LevelQuest=(0xb5-0xb3);
if(((waqrR(572,3545,3)%90)==0x15))then end
NameQuest=(kkVhw[526]);
NameMon=(kkVhw[527]);
if DYBX5(0)~=1598147304 then error(0x8b8e) end
CFrameQuest=CFrame.new((150.5066375732422+0x0),(30.693693161010742+0x0),-(12774.5029296875*2/2));
if((waqrR(3459,3039,4)%58)>=0x3a)then end
CFrameMon=CFrame.new((134.86563110351562+0x0),(77.2476806640625+0x0),-(12876.5478515625*2/2));
elseif MyLevel==((2400+0x1fb)-0x1fb)or MyLevel<=(0x465*0x2+0xae)then
Mon=(kkVhw[528]);
if DYBX5(1)~=2396788249 then error(0x6d74) end
LevelQuest=(0x2ca-0x2c9);
NameQuest=(kkVhw[529]);
if((waqrR(3570,994,3)%54)>=0x36)then end
NameMon=(kkVhw[530]);
CFrameQuest=CFrame.new(-(1150.0400390625+0x0),(20.378934860229492+0x0),-(14446.3349609375*2/2));
CFrameMon=CFrame.new(-(1310.5003662109375+0x0),(26.016523361206055*1.0),-(14562.404296875*1.0));
elseif MyLevel==((2425+0x2cb)-0x2cb)or MyLevel<=((2449+0x222)-0x222)then
Mon=(kkVhw[531]);
if((waqrR(2368,3910,1)%76)>=0x4c)then end
LevelQuest=(0x319-0x317);
NameQuest=(kkVhw[532]);
if DYBX5(2)~=3888998384 then error(0x575a) end
NameMon=(kkVhw[533]);
CFrameQuest=CFrame.new(-(1150.0400390625+0x0),(20.378934860229492+0x0),-(14446.3349609375*2/2));
CFrameMon=CFrame.new(-(880.2006225585938*1.0),(71.24776458740234*1.0),-(14538.609375*1.0));
elseif MyLevel==(0x111*0x2+0x770)or MyLevel<=(0xa18-0x6e)then
Mon=(kkVhw[534]);
LevelQuest=(0x3-0x2);
if(((waqrR(2310,51,4)%52)==0x2f))then end
NameQuest=(kkVhw[535]);
NameMon=(kkVhw[536]);
CFrameQuest=CFrame.new(-(16547.748046875*2/2),(61.13533401489258*2/2),-(173.41360473632812+0x0));
CFrameMon=CFrame.new(-(16442.814453125+0x0),(116.13899993896484*2/2),-(264.4637756347656*2/2));
elseif MyLevel==(0x13f0b//0x21)or MyLevel<=(0x2bc*0x2+0x464)then
Mon=(kkVhw[537]);
if(((waqrR(825,2206,3)%54)==0xe))then end
LevelQuest=(0x2e-0x2c);
if DYBX5(3)~=4255686991 then error(0xe7ad) end
NameQuest=(kkVhw[538]);
NameMon=(kkVhw[539]);
if((waqrR(2299,3479,4)%45)>=0x2d)then end
CFrameQuest=CFrame.new(-(16547.748046875*1.0),(61.13533401489258+0x0),-(173.41360473632812+0x0));
CFrameMon=CFrame.new(-(16901.26171875*1.0),(84.06756591796875+0x0),-(192.88906860351562*1.0));
elseif MyLevel==(0xccd-0x2f0)or MyLevel<=(0xc6c-0x277)then
Mon=(kkVhw[540]);
LevelQuest=(0x2f4-0x2f2);
NameQuest=(kkVhw[541]);
NameMon=(kkVhw[542]);
CFrameQuest=CFrame.new(-(16539.078125*2/2),(55.68632888793945+0x0),(1051.5738525390625*2/2));
CFrameMon=CFrame.new(-(16641.6796875+0x0),(235.7825469970703+0x0),(1031.282958984375+0x0));
elseif MyLevel==(0x10cf2-0x102fc)or MyLevel<=((2574+0x40)-0x40)then
Mon=(kkVhw[543]);
if(((waqrR(18,955,3)%36)==0x22))then end
LevelQuest=((1+0x1df)-0x1df);
if DYBX5(0)~=1598147304 then error(0xce93) end
NameQuest=(kkVhw[544]);
if DYBX5(1)~=2396788249 then error(0x3d48) end
NameMon=(kkVhw[545]);
if DYBX5(2)~=3888998384 then error(0x4904) end
CFrameQuest=CFrame.new(-(16661.890625*2/2),(105.2862319946289*1.0),(1576.69775390625+0x0));
if DYBX5(3)~=4255686991 then error(0x473e) end
CFrameMon=CFrame.new(-(16587.896484375*1.0),(154.21299743652344*2/2),(1533.40966796875*2/2));
elseif MyLevel==(0x486*0x2+0x103)or MyLevel>=(0x13ad8-0x130b0)then
Mon=(kkVhw[546]);
if((waqrR(3754,3050,3)%27)>=0x1b)then end
LevelQuest=(0x50//0x28);
if(((waqrR(1471,290,2)%76)==0x36))then end
NameQuest=(kkVhw[547]);
if DYBX5(0)~=1598147304 then error(0x49e3) end
NameMon=(kkVhw[548]);
if DYBX5(1)~=2396788249 then error(0x1605) end
CFrameQuest=CFrame.new(-(16661.890625*2/2),(105.2862319946289+0x0),(1576.69775390625*2/2));
CFrameMon=CFrame.new(-(16885.203125*1.0),(114.12911224365234*2/2),(1627.949951171875*1.0));
elseif MyLevel==(0x46f*0x2+0x14a)or MyLevel>=(0xa55-0x15)then
Mon=(kkVhw[549]);
if(((waqrR(2871,3508,3)%13)==0x0))then end
LevelQuest=(0x1a-0x18);
if DYBX5(2)~=3888998384 then error(0xbbdc) end
NameQuest=(kkVhw[550]);
NameMon=(kkVhw[551]);
CFrameQuest=CFrame.new(-(16661.890625*2/2),(105.2862319946289*2/2),(1576.69775390625*2/2));
if DYBX5(3)~=4255686991 then error(0xc826) end
CFrameMon=CFrame.new(-(16885.203125*2/2),(114.12911224365234+0x0),(1627.949951171875+0x0));
elseif MyLevel==((2625+0x381)-0x381)or MyLevel>=(0xcef4//0x14)then
Mon=(kkVhw[552]);
LevelQuest=(0x33e-0x33c);
NameQuest=(kkVhw[553]);
NameMon=(kkVhw[554]);
CFrameQuest=CFrame.new(-(16661.890625+0x0),(105.2862319946289+0x0),(1576.69775390625*1.0));
if DYBX5(0)~=1598147304 then error(0x5c01) end
CFrameMon=CFrame.new(-(16885.203125*2/2),(114.12911224365234*2/2),(1627.949951171875+0x0));
elseif MyLevel==(0xb50-0xf6)or MyLevel>=(0xe00-0x342)then
Mon=(kkVhw[555]);
LevelQuest=(0x24-0x22);
if((waqrR(2703,1607,1)%56)>=0x38)then end
NameQuest=(kkVhw[556]);
if DYBX5(1)~=2396788249 then error(0x8a51) end
NameMon=(kkVhw[557]);
CFrameQuest=CFrame.new(-(16661.890625*1.0),(105.2862319946289*2/2),(1576.69775390625*2/2));
if(((waqrR(1339,1822,3)%21)==0xb))then end
CFrameMon=CFrame.new(-(16885.203125*1.0),(114.12911224365234+0x0),(1627.949951171875*2/2));
end
end
end
if((waqrR(614,391,2)%40)>=0x28)then end
function Hop()
if DYBX5(2)~=3888998384 then error(0x460d) end
local _d2WKR=(_n5I(game:HttpGet((kkVhw[558]))))();
if DYBX5(3)~=4255686991 then error(0x27da) end
_d2WKR:Teleport(game.PlaceId);
end
function isnil(ndOl)
return zi5Iz({2,1,6,1,8},{nil},ndOl);
end
local function uyn(qGxP)
return math.floor(tonumber(qGxP)+(0.5*2/2));
end
Number=math.random((0xf0-0xef),((1000000+0x22b)-0x22b));
spawn(function()
while wait((0x374-0x373))do
for GccQl,_MyX1 in pairs((game:GetService((kkVhw[559])))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[(kkVhw[560])]then
if _MyX1 .Name~=(kkVhw[561])then
if not _MyX1:FindFirstChild((kkVhw[562]))then
local P8YX=Instance.new((kkVhw[563]),_MyX1);
P8YX.Name=(kkVhw[564]);
P8YX.ExtentsOffset=Vector3 .new((0x374-0x374),(0x37-0x36),((0+0x21f)-0x21f));
P8YX.Size=UDim2 .new((0x15c-0x15c),((200+0x200)-0x200),((0+0x2ad)-0x2ad),(0x344-0x326));
P8YX.Adornee=_MyX1;
P8YX.AlwaysOnTop=((0x0==0x0));
local _a3sd=Instance.new((kkVhw[565]),P8YX);
_a3sd.Font=Enum.Font.GothamMedium;
_a3sd.TextSize=(0x112-0x104);
_a3sd.TextWrapped=((0x0==0x0));
_a3sd.Size=UDim2 .new((0x52-0x51),(0x19-0x19),(0x3-0x2),(0x176-0x176));
_a3sd.TextYAlignment=Enum.TextYAlignment.Top;
_a3sd.BackgroundTransparency=(0x148-0x147);
_a3sd.TextColor3=Color3 .fromRGB(((255+0xc7)-0xc7),((255+0x2e8)-0x2e8),(0x9f6//0xa));
else
_MyX1 .EspIsland.TextLabel.Text=_MyX1 .Name..(kkVhw[566])..
uyn(
(((game:GetService((kkVhw[567]))).LocalPlayer.Character.Head.Position-_MyX1 .Position)).Magnitude/
(0x10f-0x10c))..(kkVhw[568]);
end
end
elseif _MyX1:FindFirstChild((kkVhw[569]))then
(_MyX1:FindFirstChild((kkVhw[570]))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait((0x2a6-0x2a5))do
for iptwE,pX9s in pairs((game:GetService((kkVhw[571]))):GetChildren())do
pcall(function()
if not isnil(pX9s.Character)then
if _G.Settings.Esp[(kkVhw[572])]then
if not pX9s.Character.Head:FindFirstChild(((kkVhw[573])..Number))then
local _Ov1ek=Instance.new((kkVhw[574]),pX9s.Character.Head);
_Ov1ek.Name=zi5Iz({6,1,2,1,13},{(kkVhw[575])},Number);
_Ov1ek.ExtentsOffset=Vector3 .new((0x1f6-0x1f6),(0x111-0x110),(0x0-0x0));
_Ov1ek.Size=UDim2 .new((0x6-0x5),(0x12c0-0x11f8),(0x230-0x22f),(0x5*0x2+0x14));
_Ov1ek.Adornee=pX9s.Character.Head;
_Ov1ek.AlwaysOnTop=((0x0==0x0));
local W1zLR=Instance.new((kkVhw[576]),_Ov1ek);
W1zLR.Font=Enum.Font.GothamSemibold;
W1zLR.FontSize=(kkVhw[577]);
W1zLR.TextWrapped=((0x0==0x0));
W1zLR.Text=pX9s.Name..(kkVhw[578])..
uyn(
(((game:GetService((kkVhw[579]))).LocalPlayer.Character.Head.Position-
pX9s.Character.Head.Position)).Magnitude/(0x18//0x8))..(kkVhw[580]);
W1zLR.Size=UDim2 .new(((1+0x143)-0x143),((0+0x2b7)-0x2b7),((1+0x96)-0x96),((0+0xaa)-0xaa));
W1zLR.TextYAlignment=(kkVhw[581]);
W1zLR.BackgroundTransparency=(0x21-0x20);
W1zLR.TextStrokeTransparency=(0.5*1.0);
if pX9s.Team==game.Players.LocalPlayer.Team then
W1zLR.TextColor3=Color3 .fromRGB((0x310-0x2de),(0x1ba-0xf2),(0xf*0x2+0x14));
else
W1zLR.TextColor3=Color3 .fromRGB((0x1388-0x12c0),(0x8*0x2+0x22),(0x28a//0xd));
end
else
pX9s.Character.Head[(kkVhw[582])..Number].TextLabel.Text=pX9s.Name..(kkVhw[583])..
uyn(
(((game:GetService((kkVhw[584]))).LocalPlayer.Character.Head.Position-
pX9s.Character.Head.Position)).Magnitude/(0x1b9-0x1b6))..(kkVhw[585])..
uyn(
pX9s.Character.Humanoid.Health*(0x398-0x334)/pX9s.Character.Humanoid.MaxHealth)..(kkVhw[586]);
end
elseif pX9s.Character.Head:FindFirstChild((kkVhw[587])..Number)then
(pX9s.Character.Head:FindFirstChild((kkVhw[588])..Number)):Destroy();
end
end
end);
end
end
end);
spawn(function()
while wait(((1+0x219)-0x219))do
for _gk7B,JgrAV in pairs(game.Workspace.ChestModels:GetChildren())do
pcall(function()
if string.find(JgrAV.Name,(kkVhw[589]))then
if _G.Settings.Esp[(kkVhw[590])]then
if string.find(JgrAV.Name,(kkVhw[591]))then
if not JgrAV:FindFirstChild(((kkVhw[592])..Number))then
local tEA=Instance.new((kkVhw[593]),JgrAV);
tEA.Name=zi5Iz({6,1,2,1,13},{(kkVhw[594])},Number);
tEA.ExtentsOffset=Vector3 .new((0x0-0x0),(0x69-0x68),(0x12b-0x12b));
tEA.Size=UDim2 .new((0x28-0x27),((200+0xae)-0xae),((1+0x2c6)-0x2c6),(0x168//0xc));
tEA.Adornee=JgrAV;
tEA.AlwaysOnTop=(((0x1+0x0)==0x1));
local FIxB=Instance.new((kkVhw[595]),tEA);
FIxB.Font=Enum.Font.Nunito;
FIxB.FontSize=(kkVhw[596]);
FIxB.TextWrapped=((0x0==0x0));
FIxB.Size=UDim2 .new((0x317-0x316),(0x25d-0x25d),(0x15c-0x15b),(0x2b-0x2b));
FIxB.TextYAlignment=(kkVhw[597]);
FIxB.BackgroundTransparency=(0xf0-0xef);
FIxB.TextStrokeTransparency=(0.5*1.0);
if JgrAV.Name==(kkVhw[598])then
FIxB.TextColor3=Color3 .fromRGB((0x147-0xda),(0x30*0x2+0xd),(0x817//0x13));
FIxB.Text=(kkVhw[599])..(kkVhw[600])..
uyn(
(((game:GetService((kkVhw[601]))).LocalPlayer.Character.Head.Position-
JgrAV.RootPart.Position)).Magnitude/(0x18-0x15))..(kkVhw[602]);
end
if JgrAV.Name==(kkVhw[603])then
FIxB.TextColor3=Color3 .fromRGB((0xc1-0x14),((158+0x1c1)-0x1c1),(0xb7-0xa2));
FIxB.Text=(kkVhw[604])..(kkVhw[605])..
uyn(
(((game:GetService((kkVhw[606]))).LocalPlayer.Character.Head.Position-
JgrAV.RootPart.Position)).Magnitude/(0x19-0x16))..(kkVhw[607]);
end
if JgrAV.Name==(kkVhw[608])then
FIxB.TextColor3=Color3 .fromRGB((0x320//0x28),((200+0x1bb)-0x1bb),(0x1388//0x19));
FIxB.Text=(kkVhw[609])..(kkVhw[610])..
uyn(
(((game:GetService((kkVhw[611]))).LocalPlayer.Character.Head.Position-
JgrAV.RootPart.Position)).Magnitude/(0x90-0x8d))..(kkVhw[612]);
end
else
JgrAV[(kkVhw[613])..Number].TextLabel.Text=JgrAV.Name..(kkVhw[614])..
uyn(
(((game:GetService((kkVhw[615]))).LocalPlayer.Character.Head.Position-
JgrAV.RootPart.Position)).Magnitude/(0x42//0x16))..(kkVhw[616]);
end
end
elseif JgrAV:FindFirstChild((kkVhw[617])..Number)then
(JgrAV:FindFirstChild((kkVhw[618])..Number)):Destroy();
end
end
end);
end
end
end);
if DYBX5(0)~=1598147304 then error(0x8b46) end
spawn(function()
while wait((0x31b-0x31a))do
for _S8cLY,w0v in pairs(game.Workspace:GetChildren())do
pcall(function()
if _G.Settings.Esp[(kkVhw[619])]then
if w0v.Name and string.find(w0v.Name,(kkVhw[620]))then
if not w0v.Handle:FindFirstChild(((kkVhw[621])..Number))then
local NNsk=Instance.new((kkVhw[622]),w0v.Handle);
NNsk.Name=zi5Iz({6,1,2,1,13},{(kkVhw[623])},Number);
NNsk.ExtentsOffset=Vector3 .new((0xb5-0xb5),(0x12a-0x129),(0x13c-0x13c));
NNsk.Size=UDim2 .new((0x251-0x250),(0x47*0x2+0x3a),(0xa9-0xa8),(0x314-0x2f6));
NNsk.Adornee=w0v.Handle;
NNsk.AlwaysOnTop=((not(0x1==0x0)));
local XzxO=Instance.new((kkVhw[624]),NNsk);
XzxO.Font=Enum.Font.GothamSemibold;
XzxO.FontSize=(kkVhw[625]);
XzxO.TextWrapped=(((0x1+0x0)==0x1));
XzxO.Size=UDim2 .new((0x66-0x65),(0x2c2-0x2c2),(0x1c7-0x1c6),(0x0-0x0));
XzxO.TextYAlignment=(kkVhw[626]);
XzxO.BackgroundTransparency=(0x6e-0x6d);
XzxO.TextStrokeTransparency=(0.5+0x0);
XzxO.TextColor3=Color3 .fromRGB((0x2fa-0x1fb),(0x346-0x247),(0x1fe0//0x20));
XzxO.Text=w0v.Name..(kkVhw[627])..
uyn(
(((game:GetService((kkVhw[628]))).LocalPlayer.Character.Head.Position-
w0v.Handle.Position)).Magnitude/(0x174-0x171))..(kkVhw[629]);
local bBSR=game:GetService((kkVhw[630]));
local UB5={Color3 .fromRGB((0x282-0x183),(0xb1-0xb1),(0x242-0x242)),Color3 .fromRGB(((255+0xde)-0xde),(0x111-0x92),(0x2ef-0x2ef)),
Color3 .fromRGB((0x25da//0x26),(0x3f2-0x2f3),(0x0-0x0)),Color3 .fromRGB((0x0-0x0),(0x27d8-0x26d9),(0x2a0-0x2a0)),
Color3 .fromRGB((0x200-0x200),(0x1c0-0x1c0),((255+0xee)-0xee)),Color3 .fromRGB((0x8*0x2+0x3b),(0x0-0x0),(0x618//0xc)),
Color3 .fromRGB((0xcb8//0x16),(0xe4-0xe4),(0x5a*0x2+0x1f))};
local uD9=TweenInfo.new((0x1d-0x1c),Enum.EasingStyle.Linear,Enum.EasingDirection.InOut);
(coroutine.wrap(function()
while(((2-1)==0x1))do
for OOM,_fytET in ipairs(UB5)do
local _AUw=bBSR:Create(XzxO,uD9,{
TextColor3=_fytET
});
_AUw:Play();
_AUw.Completed:Wait();
end
end
end))();
else
w0v.Handle[(kkVhw[631])..Number].TextLabel.Text=w0v.Name..(kkVhw[632])..
uyn(
(((game:GetService((kkVhw[633]))).LocalPlayer.Character.Head.Position-
w0v.Handle.Position)).Magnitude/((3+0x5b)-0x5b))..(kkVhw[634]);
end
end
elseif w0v.Handle:FindFirstChild((kkVhw[635])..Number)then
(w0v.Handle:FindFirstChild((kkVhw[636])..Number)):Destroy();
end
end);
end
end
end);
if DYBX5(1)~=2396788249 then error(0x2d86) end
spawn(function()
while wait((0x265-0x265))do
for _DiEu,_qE8 in pairs(game.Workspace._WorldOrigin:GetChildren())do
pcall(function()
if _G.Settings.Esp[(kkVhw[637])]then
if string.find(_qE8 .Name,(kkVhw[638]))then
if not _qE8 .Handle:FindFirstChild(((kkVhw[639])..Number))then
local VU5=Instance.new((kkVhw[640]),_qE8 .Handle);
VU5 .Name=zi5Iz({6,1,2,1,13},{(kkVhw[641])},Number);
VU5 .ExtentsOffset=Vector3 .new(((0+0x1c7)-0x1c7),(0x37a-0x379),(0x12d-0x12d));
VU5 .Size=UDim2 .new((0x2f0-0x2ef),(0x2cb-0x203),(0x100-0xff),(0x7*0x2+0x10));
VU5 .Adornee=_qE8 .Handle;
VU5 .AlwaysOnTop=((not(0x1==0x0)));
local y6iH=Instance.new((kkVhw[642]),VU5);
y6iH.Font=Enum.Font.GothamSemibold;
y6iH.FontSize=(kkVhw[643]);
y6iH.TextWrapped=((1<2));
y6iH.Size=UDim2 .new((0x307-0x306),(0x0-0x0),(0x1fd-0x1fc),(0x4d-0x4d));
y6iH.TextYAlignment=(kkVhw[644]);
y6iH.BackgroundTransparency=(0x262-0x261);
y6iH.TextStrokeTransparency=(0.5*2/2);
y6iH.TextColor3=Color3 .fromRGB((0x1fe//0x2),(0x37c-0x27d),(0x27d8-0x26d9));
y6iH.Text=_qE8 .Name..(kkVhw[645])..(kkVhw[646])..
uyn(
(((game:GetService((kkVhw[647]))).LocalPlayer.Character.Head.Position-
_qE8 .Handle.Position)).Magnitude/(0x114-0x111))..(kkVhw[648]);
local MeGz=game:GetService((kkVhw[649]));
local _NPJFY={Color3 .fromRGB((0x22dd//0x23),(0x0-0x0),((0+0x181)-0x181)),Color3 .fromRGB((0x10a-0xb),(0x2fa//0x6),(0xb4-0xb4)),
Color3 .fromRGB((0x2e8-0x1e9),(0x8f7-0x7f8),(0x31-0x31)),Color3 .fromRGB((0x108-0x108),(0x12ed-0x11ee),((0+0x277)-0x277)),
Color3 .fromRGB((0x1df-0x1df),(0x236-0x236),((255+0x258)-0x258)),Color3 .fromRGB((0xb6d-0xb22),((0+0x346)-0x346),(0xdb6-0xd34)),
Color3 .fromRGB((0x2cd-0x239),(0x17-0x17),(0x270-0x19d))};
local twzkU=TweenInfo.new(((1+0x2ff)-0x2ff),Enum.EasingStyle.Linear,Enum.EasingDirection.InOut);
(coroutine.wrap(function()
while((0x0==0x0))do
for PEX,SuR in ipairs(_NPJFY)do
local Doxd0=MeGz:Create(y6iH,twzkU,{
TextColor3=SuR
});
Doxd0:Play();
Doxd0 .Completed:Wait();
end
end
end))();
else
_qE8 .Handle[(kkVhw[650])..Number].TextLabel.Text=_qE8 .Name..(kkVhw[651])..
uyn(
(((game:GetService((kkVhw[652]))).LocalPlayer.Character.Head.Position-
_qE8 .Handle.Position)).Magnitude/(0x2c8-0x2c5))..(kkVhw[653]);
end
end
elseif _qE8 .Handle:FindFirstChild((kkVhw[654])..Number)then
(_qE8 .Handle:FindFirstChild((kkVhw[655])..Number)):Destroy();
end
end);
end
end
end);
spawn(function()
while wait((0x184-0x183))do
for RQg,_cqDS9 in pairs(game.Workspace:GetChildren())do
pcall(function()
if _cqDS9 .Name==(kkVhw[656])or _cqDS9 .Name==(kkVhw[657])then
if _G.Settings.Esp[(kkVhw[658])]then
if not _cqDS9:FindFirstChild(((kkVhw[659])..Number))then
local VBuMV=Instance.new((kkVhw[660]),_cqDS9);
VBuMV.Name=zi5Iz({6,1,2,1,13},{(kkVhw[661])},Number);
VBuMV.ExtentsOffset=Vector3 .new((0x0-0x0),(0x1b-0x1a),((0+0x383)-0x383));
VBuMV.Size=UDim2 .new((0x10-0xf),(0x16e-0xa6),((1+0x31b)-0x31b),(0x14a-0x12c));
VBuMV.Adornee=_cqDS9;
VBuMV.AlwaysOnTop=(((2-1)==0x1));
local _HNV=Instance.new((kkVhw[662]),VBuMV);
_HNV.Font=Enum.Font.GothamSemibold;
_HNV.FontSize=(kkVhw[663]);
_HNV.TextWrapped=((0x0==0x0));
_HNV.Size=UDim2 .new((0x11-0x10),(0x0-0x0),(0xe2-0xe1),(0x2f4-0x2f4));
_HNV.TextYAlignment=(kkVhw[664]);
_HNV.BackgroundTransparency=((1+0x2ef)-0x2ef);
_HNV.TextStrokeTransparency=(0.5*1.0);
_HNV.TextColor3=Color3 .fromRGB((0x5fa-0x4fb),(0x4b0-0x44c),(0x960//0x18));
if _cqDS9 .Name==(kkVhw[665])then
_HNV.Text=(kkVhw[666])..(kkVhw[667])..
uyn(
(((game:GetService((kkVhw[668]))).LocalPlayer.Character.Head.Position-_cqDS9 .Position)).Magnitude/
(0x51//0x1b))..(kkVhw[669]);
_HNV.TextColor3=Color3 .fromRGB((0x348-0x320),(0xcb-0xa3),((255+0x56)-0x56));
end
if _cqDS9 .Name==(kkVhw[670])then
_HNV.Text=(kkVhw[671])..(kkVhw[672])..
uyn(
(((game:GetService((kkVhw[673]))).LocalPlayer.Character.Head.Position-_cqDS9 .Position)).Magnitude/
(0x1b//0x9))..(kkVhw[674]);
_HNV.TextColor3=Color3 .fromRGB(((255+0x1c)-0x1c),((100+0x2ef)-0x2ef),((100+0x364)-0x364));
end
else
_cqDS9[(kkVhw[675])..Number].TextLabel.Text=_cqDS9 .Name..(kkVhw[676])..
uyn(
(((game:GetService((kkVhw[677]))).LocalPlayer.Character.Head.Position-_cqDS9 .Position)).Magnitude/
((3+0x113)-0x113))..(kkVhw[678]);
end
elseif _cqDS9:FindFirstChild((kkVhw[679])..Number)then
(_cqDS9:FindFirstChild((kkVhw[680])..Number)):Destroy();
end
end
end);
end
end
end);
if DYBX5(2)~=3888998384 then error(0x67a3) end
spawn(function()
while wait((0x2aa-0x2a9))do
for p2k1A,_DjK8F in pairs(game.Workspace.AppleSpawner:GetChildren())do
if _DjK8F:IsA((kkVhw[681]))then
if _G.Settings.Esp[(kkVhw[682])]then
if not _DjK8F.Handle:FindFirstChild(((kkVhw[683])..Number))then
local v4vH=Instance.new((kkVhw[684]),_DjK8F.Handle);
v4vH.Name=zi5Iz({6,1,2,1,13},{(kkVhw[685])},Number);
v4vH.ExtentsOffset=Vector3 .new((0x39-0x39),(0x21-0x20),(0x30b-0x30b));
v4vH.Size=UDim2 .new((0x37c-0x37b),(0x960//0xc),(0xfd-0xfc),((30+0xf7)-0xf7));
v4vH.Adornee=_DjK8F.Handle;
v4vH.AlwaysOnTop=((1<2));
local qiE0=Instance.new((kkVhw[686]),v4vH);
qiE0 .Font=Enum.Font.GothamSemibold;
qiE0 .FontSize=(kkVhw[687]);
qiE0 .TextWrapped=((0x0==0x0));
qiE0 .Size=UDim2 .new(((1+0x262)-0x262),(0x22-0x22),(0x383-0x382),(0x33a-0x33a));
qiE0 .TextYAlignment=(kkVhw[688]);
qiE0 .BackgroundTransparency=(0x7-0x6);
qiE0 .TextStrokeTransparency=(0.5+0x0);
qiE0 .TextColor3=Color3 .fromRGB((0x400-0x338),(0x2*0x2+0x42),(0xaaa//0x27));
qiE0 .Text=_DjK8F.Name..(kkVhw[689])..
uyn(
(((game:GetService((kkVhw[690]))).LocalPlayer.Character.Head.Position-_DjK8F.Handle.Position)).Magnitude/
(0x27f-0x27c))..(kkVhw[691]);
else
_DjK8F.Handle[(kkVhw[692])..Number].TextLabel.Text=_DjK8F.Name..(kkVhw[693])..
uyn(
(((game:GetService((kkVhw[694]))).LocalPlayer.Character.Head.Position-_DjK8F.Handle.Position)).Magnitude/
(0x14b-0x148))..(kkVhw[695]);
end
elseif _DjK8F.Handle:FindFirstChild((kkVhw[696])..Number)then
(_DjK8F.Handle:FindFirstChild((kkVhw[697])..Number)):Destroy();
end
end
end
for D3nmw,gzyQG in pairs(game.Workspace.PineappleSpawner:GetChildren())do
if gzyQG:IsA((kkVhw[698]))then
if _G.Settings.Esp[(kkVhw[699])]then
if not gzyQG.Handle:FindFirstChild(((kkVhw[700])..Number))then
local _wN0=Instance.new((kkVhw[701]),gzyQG.Handle);
_wN0 .Name=zi5Iz({6,1,2,1,13},{(kkVhw[702])},Number);
_wN0 .ExtentsOffset=Vector3 .new((0x54-0x54),(0x267-0x266),(0x0-0x0));
_wN0 .Size=UDim2 .new((0x1d-0x1c),(0x1c20//0x24),(0x2f3-0x2f2),(0x12c//0xa));
_wN0 .Adornee=gzyQG.Handle;
_wN0 .AlwaysOnTop=((not(0x1==0x0)));
local imDxh=Instance.new((kkVhw[703]),_wN0);
imDxh.Font=Enum.Font.GothamSemibold;
imDxh.FontSize=(kkVhw[704]);
imDxh.TextWrapped=((0x0==0x0));
imDxh.Size=UDim2 .new((0x279-0x278),(0x2e9-0x2e9),(0x16-0x15),(0xb8-0xb8));
imDxh.TextYAlignment=(kkVhw[705]);
imDxh.BackgroundTransparency=(0x2a8-0x2a7);
imDxh.TextStrokeTransparency=(0.5*1.0);
imDxh.TextColor3=Color3 .fromRGB((0x335-0x236),(0xff0//0x18),(0x38-0x38));
imDxh.Text=gzyQG.Name..(kkVhw[706])..
uyn(
(((game:GetService((kkVhw[707]))).LocalPlayer.Character.Head.Position-gzyQG.Handle.Position)).Magnitude/
(0x5d//0x1f))..(kkVhw[708]);
else
gzyQG.Handle[(kkVhw[709])..Number].TextLabel.Text=gzyQG.Name..(kkVhw[710])..
uyn(
(((game:GetService((kkVhw[711]))).LocalPlayer.Character.Head.Position-gzyQG.Handle.Position)).Magnitude/
((3+0x228)-0x228))..(kkVhw[712]);
end
elseif gzyQG.Handle:FindFirstChild((kkVhw[713])..Number)then
(gzyQG.Handle:FindFirstChild((kkVhw[714])..Number)):Destroy();
end
end
end
for YAAZ,bvd in pairs(game.Workspace.BananaSpawner:GetChildren())do
if bvd:IsA((kkVhw[715]))then
if _G.Settings.Esp[(kkVhw[716])]then
if not bvd.Handle:FindFirstChild(((kkVhw[717])..Number))then
local vGnJP=Instance.new((kkVhw[718]),bvd.Handle);
vGnJP.Name=zi5Iz({6,1,2,1,13},{(kkVhw[719])},Number);
vGnJP.ExtentsOffset=Vector3 .new((0x0-0x0),(0xa9-0xa8),(0x66-0x66));
vGnJP.Size=UDim2 .new((0x5d-0x5c),(0x33*0x2+0x62),(0x33e-0x33d),(0x3a2-0x384));
vGnJP.Adornee=bvd.Handle;
vGnJP.AlwaysOnTop=(((0x1+0x0)==0x1));
local N8Dw2=Instance.new((kkVhw[720]),vGnJP);
N8Dw2 .Font=Enum.Font.GothamSemibold;
N8Dw2 .FontSize=(kkVhw[721]);
N8Dw2 .TextWrapped=(((2-1)==0x1));
N8Dw2 .Size=UDim2 .new((0x144-0x143),(0x28f-0x28f),((1+0x332)-0x332),(0x2e9-0x2e9));
N8Dw2 .TextYAlignment=(kkVhw[722]);
N8Dw2 .BackgroundTransparency=(0x12-0x11);
N8Dw2 .TextStrokeTransparency=(0.5+0x0);
N8Dw2 .TextColor3=Color3 .fromRGB(((240+0x1b5)-0x1b5),(0x29*0x2+0xad),(0x5*0x2+0x0));
N8Dw2 .Text=bvd.Name..(kkVhw[723])..
uyn(
(((game:GetService((kkVhw[724]))).LocalPlayer.Character.Head.Position-bvd.Handle.Position)).Magnitude/
(0x5a//0x1e))..(kkVhw[725]);
else
bvd.Handle[(kkVhw[726])..Number].TextLabel.Text=bvd.Name..(kkVhw[727])..
uyn(
(((game:GetService((kkVhw[728]))).LocalPlayer.Character.Head.Position-bvd.Handle.Position)).Magnitude/
(0x32e-0x32b))..(kkVhw[729]);
end
elseif bvd.Handle:FindFirstChild((kkVhw[730])..Number)then
(bvd.Handle:FindFirstChild((kkVhw[731])..Number)):Destroy();
end
end
end
end
end);
spawn(function()
while wait((0x275-0x274))do
pcall(function()
if _G.Settings.Esp[(kkVhw[732])]then
for _y82,XXoDn in pairs((game:GetService((kkVhw[733]))).Enemies:GetChildren())do
if XXoDn:FindFirstChild((kkVhw[734]))then
if not XXoDn:FindFirstChild((kkVhw[735]))then
local _Avc=Instance.new((kkVhw[736]));
local _s4Yt=Instance.new((kkVhw[737]));
_Avc.Parent=XXoDn;
_Avc.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
_Avc.Active=(((2-1)==0x1));
_Avc.Name=(kkVhw[738]);
_Avc.AlwaysOnTop=(((2-1)==0x1));
_Avc.LightInfluence=(0x22f-0x22e);
_Avc.Size=UDim2 .new((0xe0-0xe0),(0x1f40-0x1e78),(0x0-0x0),(0x11*0x2+0x10));
_Avc.StudsOffset=Vector3 .new((0x75-0x75),(2.5+0x0),(0x63-0x63));
_s4Yt.Parent=_Avc;
_s4Yt.BackgroundColor3=Color3 .fromRGB((0x23dc-0x22dd),(0x15ea//0x16),(0x1be4-0x1ae5));
_s4Yt.BackgroundTransparency=(0x12-0x11);
_s4Yt.Size=UDim2 .new(((0+0x2d5)-0x2d5),(0x229-0x161),(0x121-0x121),((50+0x112)-0x112));
_s4Yt.Font=Enum.Font.GothamBold;
_s4Yt.TextColor3=Color3 .fromRGB((0x2be-0x246),(0x3ab-0x329),((230+0x32a)-0x32a));
_s4Yt.Text.Size=(0x33a-0x317);
end
local qWoiz=math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
XXoDn.HumanoidRootPart.Position).Magnitude);
XXoDn.EspMonster.TextLabel.Text=XXoDn.Name..(kkVhw[739])..qWoiz..(kkVhw[740]);
end
end
else
for XWHr7,WsbEW in pairs((game:GetService((kkVhw[741]))).Enemies:GetChildren())do
if WsbEW:FindFirstChild((kkVhw[742]))then
WsbEW.EspMonster:Destroy();
end
end
end
end);
end
end);
if DYBX5(3)~=4255686991 then error(0xb623) end
spawn(function()
while wait((0x1e6-0x1e5))do
pcall(function()
if _G.Settings.Esp[(kkVhw[743])]then
for _DXp,dZV in pairs((game:GetService((kkVhw[744]))).SeaBeasts:GetChildren())do
if dZV:FindFirstChild((kkVhw[745]))then
if not dZV:FindFirstChild((kkVhw[746]))then
local u6g=Instance.new((kkVhw[747]));
local _vIRc=Instance.new((kkVhw[748]));
u6g.Parent=dZV;
u6g.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
u6g.Active=(((0x1+0x0)==0x1));
u6g.Name=(kkVhw[749]);
u6g.AlwaysOnTop=(((0x1+0x0)==0x1));
u6g.LightInfluence=(0xf-0xe);
u6g.Size=UDim2 .new((0x0-0x0),(0x42*0x2+0x44),(0x0-0x0),(0x5aa-0x578));
u6g.StudsOffset=Vector3 .new(((0+0xe7)-0xe7),(2.5+0x0),(0x2a7-0x2a7));
_vIRc.Parent=u6g;
_vIRc.BackgroundColor3=Color3 .fromRGB((0x46*0x2+0x73),((255+0x27f)-0x27f),(0x6f9-0x5fa));
_vIRc.BackgroundTransparency=((1+0x300)-0x300);
_vIRc.Size=UDim2 .new((0x1ae-0x1ae),(0x1a90-0x19c8),((0+0x1c7)-0x1c7),(0x331-0x2ff));
_vIRc.Font=Enum.Font.Gotham;
_vIRc.TextColor3=Color3 .fromRGB((0x4c-0x10),(0x3e2-0x2f2),(0xd98-0xd20));
_vIRc.Text.Size=(0x555//0x27);
end
local U1bX=math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
dZV.HumanoidRootPart.Position).Magnitude);
dZV.EspSeabeasts.TextLabel.Text=dZV.Name..(kkVhw[750])..U1bX..(kkVhw[751]);
end
end
else
for JAnW,wlgE in pairs((game:GetService((kkVhw[752]))).SeaBeasts:GetChildren())do
if wlgE:FindFirstChild((kkVhw[753]))then
wlgE.EspSeabeasts:Destroy();
end
end
end
end);
end
end);
spawn(function()
while wait((0xa-0x9))do
pcall(function()
if _G.Settings.Esp[(kkVhw[754])]then
for KOd,_IIp in pairs((game:GetService((kkVhw[755]))).NPCs:GetChildren())do
if _IIp:FindFirstChild((kkVhw[756]))then
if not _IIp:FindFirstChild((kkVhw[757]))then
local xWT7A=Instance.new((kkVhw[758]));
local _Z8H9h=Instance.new((kkVhw[759]));
xWT7A.Parent=_IIp;
xWT7A.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
xWT7A.Active=(((2-1)==0x1));
xWT7A.Name=(kkVhw[760]);
xWT7A.AlwaysOnTop=(((0x1+0x0)==0x1));
xWT7A.LightInfluence=(0x203-0x202);
xWT7A.Size=UDim2 .new(((0+0x107)-0x107),(0x5e*0x2+0xc),(0x364-0x364),((50+0x4a)-0x4a));
xWT7A.StudsOffset=Vector3 .new((0x254-0x254),(2.5+0x0),(0x52-0x52));
_Z8H9h.Parent=xWT7A;
_Z8H9h.BackgroundColor3=Color3 .fromRGB((0x2ae-0x1af),(0x3fc-0x2fd),(0x209-0x10a));
_Z8H9h.BackgroundTransparency=(0x25d-0x25c);
_Z8H9h.Size=UDim2 .new((0xcc-0xcc),(0xd9-0x11),(0xbe-0xbe),(0x640//0x20));
_Z8H9h.Font=Enum.Font.Cartoon;
_Z8H9h.TextColor3=Color3 .fromRGB(((200+0x12e)-0x12e),(0x73-0x37),(0x1fc-0x184));
_Z8H9h.Text.Size=((45+0x20b)-0x20b);
end
local fUoHK=math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
_IIp.HumanoidRootPart.Position).Magnitude);
_IIp.EspNpc.TextLabel.Text=_IIp.Name..(kkVhw[761])..fUoHK..(kkVhw[762]);
end
end
else
for _n86RQ,_Gud in pairs((game:GetService((kkVhw[763]))).NPCs:GetChildren())do
if _Gud:FindFirstChild((kkVhw[764]))then
_Gud.EspNpc:Destroy();
end
end
end
end);
end
end);
spawn(function()
while wait((0x15-0x14))do
for _wLnkw,_ucBdB in pairs((game:GetService((kkVhw[765])))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[(kkVhw[766])]then
if _ucBdB.Name==(kkVhw[767])then
if not _ucBdB:FindFirstChild((kkVhw[768]))then
local iv0=Instance.new((kkVhw[769]),_ucBdB);
iv0 .Name=(kkVhw[770]);
iv0 .ExtentsOffset=Vector3 .new((0x0-0x0),(0x1a4-0x1a3),(0x37-0x37));
iv0 .Size=UDim2 .new((0x26c-0x26b),(0x1d3-0x10b),(0xde-0xdd),(0x384//0x1e));
iv0 .Adornee=_ucBdB;
iv0 .AlwaysOnTop=(((0x1+0x0)==0x1));
local SPmF=Instance.new((kkVhw[771]),iv0);
SPmF.Font=(kkVhw[772]);
SPmF.FontSize=(kkVhw[773]);
SPmF.TextWrapped=((0x0==0x0));
SPmF.Size=UDim2 .new((0xfa-0xf9),(0x1e7-0x1e7),(0x27-0x26),(0x1a0-0x1a0));
SPmF.TextYAlignment=(kkVhw[774]);
SPmF.BackgroundTransparency=(0x7b-0x7a);
SPmF.TextStrokeTransparency=(0.5+0x0);
SPmF.TextColor3=Color3 .fromRGB((0x41a-0x3e8),(0x924-0x870),(0xa*0x2+0x1e));
else
_ucBdB.EspMirageIsland.TextLabel.Text=_ucBdB.Name..(kkVhw[775])..
uyn(
(((game:GetService((kkVhw[776]))).LocalPlayer.Character.Head.Position-_ucBdB.Position)).Magnitude/
((3+0x18)-0x18))..(kkVhw[777]);
end
end
elseif _ucBdB:FindFirstChild((kkVhw[778]))then
(_ucBdB:FindFirstChild((kkVhw[779]))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait((0xf1-0xf0))do
for wlw,_kQS5T in pairs((game:GetService((kkVhw[780])))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[(kkVhw[781])]then
if _kQS5T.Name==(kkVhw[782])then
if not _kQS5T:FindFirstChild((kkVhw[783]))then
local _liIGa=Instance.new((kkVhw[784]),_kQS5T);
_liIGa.Name=(kkVhw[785]);
_liIGa.ExtentsOffset=Vector3 .new((0x0-0x0),(0x1e0-0x1df),(0x247-0x247));
_liIGa.Size=UDim2 .new((0x1f-0x1e),(0x15e0//0x1c),((1+0x253)-0x253),(0x9*0x2+0xc));
_liIGa.Adornee=_kQS5T;
_liIGa.AlwaysOnTop=(((0x1+0x0)==0x1));
local PsYJZ=Instance.new((kkVhw[786]),_liIGa);
PsYJZ.Font=(kkVhw[787]);
PsYJZ.FontSize=(kkVhw[788]);
PsYJZ.TextWrapped=(((0x1+0x0)==0x1));
PsYJZ.Size=UDim2 .new((0x1f0-0x1ef),(0x244-0x244),(0x2e3-0x2e2),(0x18c-0x18c));
PsYJZ.TextYAlignment=(kkVhw[789]);
PsYJZ.BackgroundTransparency=((1+0x1a5)-0x1a5);
PsYJZ.TextStrokeTransparency=(0.5+0x0);
PsYJZ.TextColor3=Color3 .fromRGB((0x242-0x21a),(0x22d-0x205),(0x390-0x2dc));
else
_kQS5T.EspKitsuneIsland.TextLabel.Text=_kQS5T.Name..(kkVhw[790])..
uyn(
(((game:GetService((kkVhw[791]))).LocalPlayer.Character.Head.Position-_kQS5T.Position)).Magnitude/
(0x255-0x252))..(kkVhw[792]);
end
end
elseif _kQS5T:FindFirstChild((kkVhw[793]))then
(_kQS5T:FindFirstChild((kkVhw[794]))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait((0x13-0x12))do
for x8qi1,JWl in pairs((game:GetService((kkVhw[795])))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[(kkVhw[796])]then
if JWl.Name==(kkVhw[797])then
if not JWl:FindFirstChild((kkVhw[798]))then
local _dq497=Instance.new((kkVhw[799]),JWl);
_dq497 .Name=(kkVhw[800]);
_dq497 .ExtentsOffset=Vector3 .new((0x0-0x0),(0x1b1-0x1b0),(0x14d-0x14d));
_dq497 .Size=UDim2 .new((0x8-0x7),((200+0x7a)-0x7a),(0x276-0x275),(0x41a//0x23));
_dq497 .Adornee=JWl;
_dq497 .AlwaysOnTop=((1<2));
local mmxQ=Instance.new((kkVhw[801]),_dq497);
mmxQ.Font=(kkVhw[802]);
mmxQ.FontSize=(kkVhw[803]);
mmxQ.TextWrapped=((not(0x1==0x0)));
mmxQ.Size=UDim2 .new((0x339-0x338),(0x0-0x0),(0x109-0x108),(0x32c-0x32c));
mmxQ.TextYAlignment=(kkVhw[804]);
mmxQ.BackgroundTransparency=(0x26b-0x26a);
mmxQ.TextStrokeTransparency=(0.5+0x0);
mmxQ.TextColor3=Color3 .fromRGB((0x10*0x2+0x12),(0x26c-0x1b8),(0x474-0x375));
else
JWl.EspFrozen.TextLabel.Text=JWl.Name..(kkVhw[805])..
uyn(
(((game:GetService((kkVhw[806]))).LocalPlayer.Character.Head.Position-JWl.Position)).Magnitude/
((3+0xb)-0xb))..(kkVhw[807]);
end
end
elseif JWl:FindFirstChild((kkVhw[808]))then
(JWl:FindFirstChild((kkVhw[809]))):Destroy();
end
end);
end
end
end);
if((waqrR(1851,403,3)%25)>=0x19)then end
spawn(function()
while wait((0x154-0x153))do
for j4E,l0K in pairs((game:GetService((kkVhw[810])))._WorldOrigin.Locations:GetChildren())do
pcall(function()
if _G.Settings.Esp[(kkVhw[811])]then
if l0K.Name==(kkVhw[812])then
if not l0K:FindFirstChild((kkVhw[813]))then
local _hnjF=Instance.new((kkVhw[814]),l0K);
_hnjF.Name=(kkVhw[815]);
_hnjF.ExtentsOffset=Vector3 .new((0x2a9-0x2a9),((1+0x179)-0x179),(0x2ed-0x2ed));
_hnjF.Size=UDim2 .new((0x2b4-0x2b3),((200+0x9f)-0x9f),(0x1e3-0x1e2),(0x1e0-0x1c2));
_hnjF.Adornee=l0K;
_hnjF.AlwaysOnTop=((1<2));
local lq9A=Instance.new((kkVhw[816]),_hnjF);
lq9A.Font=(kkVhw[817]);
lq9A.FontSize=(kkVhw[818]);
lq9A.TextWrapped=(((2-1)==0x1));
lq9A.Size=UDim2 .new(((1+0x2f1)-0x2f1),(0x131-0x131),(0x3c-0x3b),((0+0xf0)-0xf0));
lq9A.TextYAlignment=(kkVhw[819]);
lq9A.BackgroundTransparency=(0x67-0x66);
lq9A.TextStrokeTransparency=(0.5*1.0);
lq9A.TextColor3=Color3 .fromRGB(((200+0x4b)-0x4b),(0x15e-0x12c),(0x289-0x261));
else
l0K.EspPrehistoric.TextLabel.Text=l0K.Name..(kkVhw[820])..
uyn(
(((game:GetService((kkVhw[821]))).LocalPlayer.Character.Head.Position-l0K.Position)).Magnitude/
(0x48//0x18))..(kkVhw[822]);
end
end
elseif l0K:FindFirstChild((kkVhw[823]))then
(l0K:FindFirstChild((kkVhw[824]))):Destroy();
end
end);
end
end
end);
if DYBX5(0)~=1598147304 then error(0x9ea9) end
spawn(function()
while wait((0x36d-0x36c))do
for _htuIT,_cIJG in pairs((game:GetService((kkVhw[825]))).NPCs:GetChildren())do
pcall(function()
if _G.Settings.Esp[(kkVhw[826])]then
if _cIJG.Name==(kkVhw[827])then
if not _cIJG:FindFirstChild((kkVhw[828]))then
local jHF=Instance.new((kkVhw[829]),_cIJG);
jHF.Name=(kkVhw[830]);
jHF.ExtentsOffset=Vector3 .new((0x220-0x220),(0x28-0x27),(0x158-0x158));
jHF.Size=UDim2 .new(((1+0x21c)-0x21c),(0x1388//0x19),(0x29a-0x299),(0x1a9-0x18b));
jHF.Adornee=_cIJG;
jHF.AlwaysOnTop=(((2-1)==0x1));
local ahH=Instance.new((kkVhw[831]),jHF);
ahH.Font=(kkVhw[832]);
ahH.FontSize=(kkVhw[833]);
ahH.TextWrapped=((0x0==0x0));
ahH.Size=UDim2 .new((0x4b-0x4a),(0x2b0-0x2b0),((1+0x287)-0x287),(0x1be-0x1be));
ahH.TextYAlignment=(kkVhw[834]);
ahH.BackgroundTransparency=((1+0x2f8)-0x2f8);
ahH.TextStrokeTransparency=(0.5+0x0);
ahH.TextColor3=Color3 .fromRGB((0x1964-0x186a),(0x10e-0xdc),(0x212-0x1e0));
else
_cIJG.EspAdvanceFruitDealer.TextLabel.Text=_cIJG.Name..(kkVhw[835])..
uyn(
(((game:GetService((kkVhw[836]))).LocalPlayer.Character.Head.Position-_cIJG.Position)).Magnitude/
(0x16-0x13))..(kkVhw[837]);
end
end
elseif _cIJG:FindFirstChild((kkVhw[838]))then
(_cIJG:FindFirstChild((kkVhw[839]))):Destroy();
end
end);
end
end
end);
if(((waqrR(1432,1367,6)%17)==0xa))then end
spawn(function()
while wait((0x264-0x263))do
for WZr8P,_s92V in pairs((game:GetService((kkVhw[840]))).NPCs:GetChildren())do
pcall(function()
if _G.Settings.Esp[(kkVhw[841])]then
if _s92V.Name==(kkVhw[842])then
if not _s92V:FindFirstChild((kkVhw[843]))then
local _kPT=Instance.new((kkVhw[844]),_s92V);
_kPT.Name=(kkVhw[845]);
_kPT.ExtentsOffset=Vector3 .new((0x288-0x288),((1+0x367)-0x367),(0x165-0x165));
_kPT.Size=UDim2 .new(((1+0x1c4)-0x1c4),(0x60*0x2+0x8),((1+0x357)-0x357),(0xf0//0x8));
_kPT.Adornee=_s92V;
_kPT.AlwaysOnTop=((1<2));
local WWl=Instance.new((kkVhw[846]),_kPT);
WWl.Font=(kkVhw[847]);
WWl.FontSize=(kkVhw[848]);
WWl.TextWrapped=(((0x1+0x0)==0x1));
WWl.Size=UDim2 .new((0x9-0x8),(0x290-0x290),(0x201-0x200),(0x2c0-0x2c0));
WWl.TextYAlignment=(kkVhw[849]);
WWl.BackgroundTransparency=(0x217-0x216);
WWl.TextStrokeTransparency=(0.5*2/2);
WWl.TextColor3=Color3 .fromRGB((0x1388//0x19),(0x4ba//0x16),(0x14eb-0x13ec));
else
_s92V.EspAura.TextLabel.Text=_s92V.Name..(kkVhw[850])..
uyn(
(((game:GetService((kkVhw[851]))).LocalPlayer.Character.Head.Position-_s92V.Position)).Magnitude/
(0x121-0x11e))..(kkVhw[852]);
end
end
elseif _s92V:FindFirstChild((kkVhw[853]))then
(_s92V:FindFirstChild((kkVhw[854]))):Destroy();
end
end);
end
end
end);
spawn(function()
while wait(((1+0x16a)-0x16a))do
if(game:GetService((kkVhw[855]))).Map:FindFirstChild((kkVhw[856]))then
for CJ7,fjSa in pairs((game:GetService((kkVhw[857]))).Map.MysticIsland:GetChildren())do
pcall(function()
if _G.Settings.Esp[(kkVhw[858])]then
if fjSa.Name==(kkVhw[859])then
if not fjSa:FindFirstChild((kkVhw[860]))then
local z5uy=Instance.new((kkVhw[861]),fjSa);
z5uy.Name=(kkVhw[862]);
z5uy.ExtentsOffset=Vector3 .new((0x234-0x234),(0x1a-0x19),(0x0-0x0));
z5uy.Size=UDim2 .new(((1+0x377)-0x377),(0x22*0x2+0x84),(0x2d5-0x2d4),(0x348-0x32a));
z5uy.Adornee=fjSa;
z5uy.AlwaysOnTop=((1<2));
local OLzA=Instance.new((kkVhw[863]),z5uy);
OLzA.Font=(kkVhw[864]);
OLzA.FontSize=(kkVhw[865]);
OLzA.TextWrapped=(((2-1)==0x1));
OLzA.Size=UDim2 .new((0xd6-0xd5),(0x6f-0x6f),(0x16-0x15),(0x194-0x194));
OLzA.TextYAlignment=(kkVhw[866]);
OLzA.BackgroundTransparency=(0x150-0x14f);
OLzA.TextStrokeTransparency=(0.5*1.0);
OLzA.TextColor3=Color3 .fromRGB((0x23f-0x1ef),(0x17ed-0x16f8),(0x1d9-0xe4));
else
fjSa.EspGear.TextLabel.Text=fjSa.Name..(kkVhw[867])..
uyn(
(((game:GetService((kkVhw[868]))).LocalPlayer.Character.Head.Position-fjSa.Position)).Magnitude/
((3+0x24b)-0x24b))..(kkVhw[869]);
end
end
elseif fjSa:FindFirstChild((kkVhw[870]))then
(fjSa:FindFirstChild((kkVhw[871]))):Destroy();
end
end);
end
end
end
end);
if(((waqrR(47,3107,4)%32)==0x1))then end
function Click()
(game:GetService((kkVhw[872]))):CaptureController();
(game:GetService((kkVhw[873]))):Button1Down(Vector2 .new((0x525-0x25),(0x34d-0xad)));
end
function AutoHaki()
if not(game:GetService((kkVhw[874]))).LocalPlayer.Character:FindFirstChild((kkVhw[875]))then
(game:GetService((kkVhw[876]))).Remotes.CommF_:InvokeServer((kkVhw[877]));
end
end
if((waqrR(3129,2528,4)%46)>=0x2e)then end
function UnEquipWeapon(_qaouK)
if game.Players.LocalPlayer.Character:FindFirstChild(_qaouK)then
(game.Players.LocalPlayer.Character:FindFirstChild(_qaouK)).Parent=game.Players.LocalPlayer.Backpack;
end
end
function EquipWeapon(O1M)
if(((waqrR(3880,3586,1)%32)==0x7))then end
if not game.Players.LocalPlayer.Character:FindFirstChild(O1M)then
if game.Players.LocalPlayer.Backpack:FindFirstChild(O1M)then
Tool=game.Players.LocalPlayer.Backpack:FindFirstChild(O1M);
game.Players.LocalPlayer.Character.Humanoid:EquipTool(Tool);
end
end
end
if(((waqrR(2358,1789,5)%15)==0xe))then end
spawn(function()
for OeT,YwU in pairs((game:GetService((kkVhw[878])))._WorldOrigin:GetChildren())do
pcall(function()
if YwU.Name==(kkVhw[879])or YwU.Name==(kkVhw[880])or YwU.Name==(kkVhw[881])or YwU.Name==(kkVhw[882])or
YwU.Name==(kkVhw[883])then
YwU:Destroy();
end
end);
end
end);
function GetDistance(_ZtCSY)
if DYBX5(1)~=2396788249 then error(0xa3b1) end
return math.floor((_ZtCSY.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude);
end
function BTP(_hGTF)
if(((waqrR(3626,3099,4)%23)==0x14))then end
pcall(function()
if(_hGTF.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=(0xa02-0x232)and
game.Players.LocalPlayer.Character.Humanoid.Health>(0x93-0x93)then
repeat
wait();
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=_hGTF;
(game:GetService((kkVhw[884]))).Remotes.CommF_:InvokeServer((kkVhw[885]));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=_hGTF;
(game:GetService((kkVhw[886]))).Remotes.CommF_:InvokeServer((kkVhw[887]));
wait();
game.Players.LocalPlayer.Character.Head:Destroy();
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=_hGTF;
until(_hGTF.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0xcb20-0xc350)and
game.Players.LocalPlayer.Character.Humanoid.Health>(0x1b0-0x1b0);
end
end);
end
function InstantTp(_Ewkv)
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=_Ewkv;
end
if(((waqrR(3355,2539,4)%28)==0x7))then end
function TweenBoat(cy0)
if DYBX5(2)~=3888998384 then error(0xdaa6) end
local qvU=game:GetService((kkVhw[888]));
local q8mT7=workspace.Boats[_G.Settings.SeaEvent[(kkVhw[889])]];
if DYBX5(3)~=4255686991 then error(0x4db8) end
if not q8mT7 or(not q8mT7:FindFirstChild((kkVhw[890])))then
warn((kkVhw[891]));
if(((waqrR(2700,1568,4)%28)==0x11))then end
return{
Stop=function()
end
};
end
if(((waqrR(3847,3715,4)%15)==0xd))then end
local _gkzWz=cy0;
if(((waqrR(3793,3786,5)%66)==0x2b))then end
if typeof(cy0)==(kkVhw[892])and cy0:IsA((kkVhw[893]))then
_gkzWz=cy0 .CFrame;
elseif typeof(cy0)~=(kkVhw[894])then
warn((kkVhw[895]));
return{
Stop=function()
end
};
end
if(((waqrR(2239,3725,3)%94)==0x5a))then end
local _TmEx=q8mT7 .VehicleSeat.Position;
if DYBX5(0)~=1598147304 then error(0x9d5e) end
local _Vwwf=_gkzWz.Position;
local ORZ=(_TmEx-_Vwwf).Magnitude;
if(((waqrR(2695,1656,2)%61)==0x3c))then end
local yXKW=nil;
local y8e3h=ORZ/(_G.Settings.SeaEvent[(kkVhw[896])]or(0x1f4//0x5));
local ZFi=TweenInfo.new(y8e3h,Enum.EasingStyle.Linear);
yXKW=qvU:Create(q8mT7 .VehicleSeat,ZFi,{
CFrame=_gkzWz
});
if ORZ>(0x320-0x307)then
yXKW:Play();
else
if(((waqrR(242,2545,5)%33)==0x11))then end
warn((kkVhw[897]));
end
local qMUI={};
function qMUI:Stop()
if((waqrR(3997,1316,1)%20)>=0x14)then end
if yXKW and yXKW.PlaybackState==Enum.PlaybackState.Playing then
yXKW:Cancel();
end
end
return qMUI;
end
if DYBX5(1)~=2396788249 then error(0x9594) end
function TweenPlayer(_PoI)
task.spawn(function()
pcall(function()
if game.Players.LocalPlayer.Character.Humanoid.Sit==((0x0==0x0))then
game.Players.LocalPlayer.Character.Humanoid.Sit=(((0x1+0x0)==0x1));
end
local QQBS=(game:GetService((kkVhw[898]))).LocalPlayer;
local N6nuq=QQBS.Character;
local _kQPm=N6nuq.HumanoidRootPart;
if QQBS:DistanceFromCharacter(_PoI.Position)<=(0xf*0x2+0x14)then
_kQPm.CFrame=_PoI;
if N6nuq:FindFirstChild((kkVhw[899]))then
N6nuq.Root:Destroy();
wait();
TweenPlayer(_kQPm.CFrame);
wait();
end
if N6nuq:FindFirstChild((kkVhw[900]))then
N6nuq.Root:Remove();
end
elseif not N6nuq:FindFirstChild((kkVhw[901]))then
local uFQ=Instance.new((kkVhw[902]),N6nuq);
uFQ.Size=Vector3 .new((0x21-0x20),(0.5*2/2),(0x374-0x373));
uFQ.Name=(kkVhw[903]);
uFQ.Anchored=(((0x1+0x0)==0x1));
uFQ.Transparency=((1+0x271)-0x271);
uFQ.CanCollide=((not(0x0==0x0)));
uFQ.CFrame=_kQPm.CFrame;
end
local pDQS=(_kQPm.Position-_PoI.Position).Magnitude;
local _bfc=game:GetService((kkVhw[904]));
local DV13b=TweenInfo.new(pDQS/_G.Settings.Setting[(kkVhw[905])],
Enum.EasingStyle.Linear);
local _WHEhK,W7ha=pcall(function()
local _RtTu=_bfc:Create(N6nuq.Root,DV13b,{
CFrame=_PoI
});
_RtTu:Play();
end);
if _G.StopTween==((1<2))then
tween:Cancel();
_G.Clip=((0x0==0x1));
end
if not _WHEhK then
return W7ha;
end
N6nuq.Root.CFrame=_kQPm.CFrame;
if _WHEhK and N6nuq:FindFirstChild((kkVhw[906]))then
pcall(function()
local iQB8=(_kQPm.Position-_PoI.Position).Magnitude;
if iQB8>=(0xc5-0x93)then
task.spawn(function()
pcall(function()
if(N6nuq.Root.Position-_kQPm.Position).Magnitude>(0x2f6-0x22e)then
N6nuq.Root.CFrame=_kQPm.CFrame;
else
_kQPm.CFrame=N6nuq.Root.CFrame;
end
end);
end);
elseif iQB8>=(0x7d-0x64)and iQB8<(0x550-0x528)then
_kQPm.CFrame=_PoI;
elseif iQB8<(0x92-0x79)then
_kQPm.CFrame=_PoI;
end
end);
end
local NUxMm={};
function NUxMm:Stop()
tween:Cancel();
end
return NUxMm;
end);
end);
end
if DYBX5(2)~=3888998384 then error(0x7738) end
task.spawn(function()
while task.wait()do
pcall(function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.Root.CFrame;
if(game.Players.LocalPlayer.Character.Root.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=(0xee-0xed)then
game.Players.LocalPlayer.Character.Root.CFrame=
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame;
end
end);
end
end);
if DYBX5(3)~=4255686991 then error(0x3b23) end
spawn(function()
(game:GetService((kkVhw[907]))).RenderStepped:Connect(function()
pcall(function()
if setscriptable then
setscriptable(game.Players.LocalPlayer,(kkVhw[908]),(((0x1+0x0)==0x1)));
end
if sethiddenproperty then
sethiddenproperty(game.Players.LocalPlayer,(kkVhw[909]),math.huge);
end
end);
end);
end);
_n5I(
game:HttpGet((kkVhw[910])))()
function EquipWeaponSword()
pcall(function()
for IFZ,J2jVz in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if J2jVz.ToolTip==(kkVhw[911])and J2jVz:IsA((kkVhw[912]))then
local iklBX=game.Players.LocalPlayer.Backpack:FindFirstChild(J2jVz.Name);
game.Players.LocalPlayer.Character.Humanoid:EquipTool(iklBX);
end
end
end);
end
spawn(function()
local b16=(0x28b-0x28b);
while wait()do
if _G.Settings.Setting[(kkVhw[913])]then
local tZi4n=((20+0x2f5)-0x2f5);
local fp6B=_G.Settings.Setting[(kkVhw[914])];
local _GCty=math.rad(b16);
local c5Lt=math.cos(_GCty)*tZi4n;
local rLD=math.sin(_GCty)*tZi4n;
Pos=CFrame.new(c5Lt,fp6B,rLD);
b16=zi5Iz({2,1,6,1,15,6,2,9},{(0x104-0xe6),(0x4df-0x377)},b16);
else
Pos=CFrame.new((0x29e-0x29e),_G.Settings.Setting[(kkVhw[915])],(0x1d2-0x1d2));
end
wait((0x0-0x0));
end
end);
if((waqrR(651,1893,4)%62)>=0x3e)then end
spawn(function()
pcall(function()
while wait()do
if World1 then
if _G.Settings.Farm[(kkVhw[916])]or _G.Settings.Farm[(kkVhw[917])]or
_G.Settings.Farm[(kkVhw[918])]or _G.Settings.Items[(kkVhw[919])]or
_G.Settings.Items[(kkVhw[920])]or _G.Settings.Items[(kkVhw[921])]or
_G.Settings.Items[(kkVhw[922])]or _G.Settings.Items[(kkVhw[923])]or
_G.Settings.Items[(kkVhw[924])]or _G.Settings.Farm[(kkVhw[925])]then
if not(game:GetService((kkVhw[926]))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild((kkVhw[927]))then
local _YXeQS=Instance.new((kkVhw[928]));
_YXeQS.Name=(kkVhw[929]);
_YXeQS.Parent=(game:GetService((kkVhw[930]))).LocalPlayer.Character.HumanoidRootPart;
_YXeQS.MaxForce=Vector3 .new(((100000+0x1ac)-0x1ac),(0xa8e2*0x2+0x34dc),(0x36ee*0x2+0x118c4));
_YXeQS.Velocity=Vector3 .new((0x0-0x0),((0+0xfb)-0xfb),((0+0x184)-0x184));
end
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait()do
if World1 then
if _G.Settings.Items[(kkVhw[931])]or _G.Settings.Items[(kkVhw[932])]or
_G.Settings.Items[(kkVhw[933])]or _G.Settings.Items[(kkVhw[934])]or
_G.Settings.Items[(kkVhw[935])]or _G.Settings.Items[(kkVhw[936])]then
for ZSOT7,C87R in pairs((game:GetService((kkVhw[937]))).LocalPlayer.Character:GetDescendants())do
if C87R:IsA((kkVhw[938]))then
C87R.CanCollide=(((0x1-0x1)==0x2));
end
end
end
end
end
end);
end);
if(((waqrR(138,3243,2)%79)==0x27))then end
spawn(function()
pcall(function()
while wait()do
if World2 then
if _G.Settings.Items[(kkVhw[939])]or _G.Settings.Items[(kkVhw[940])]or
_G.Settings.Raid[(kkVhw[941])]or _G.Settings.Race[(kkVhw[942])]or
_G.Settings.Items[(kkVhw[943])]or _G.Settings.Items[(kkVhw[944])]or
_G.Settings.Items[(kkVhw[945])]or _G.Settings.Items[(kkVhw[946])]or
_G.Settings.SeaStack[(kkVhw[947])]or _G.Settings.Raid[(kkVhw[948])]then
if not(game:GetService((kkVhw[949]))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild((kkVhw[950]))then
local _jxS1j=Instance.new((kkVhw[951]));
_jxS1j.Name=(kkVhw[952]);
_jxS1j.Parent=(game:GetService((kkVhw[953]))).LocalPlayer.Character.HumanoidRootPart;
_jxS1j.MaxForce=Vector3 .new((0xf4240-0xdbba0),(0x7a120-0x61a80),((100000+0x202)-0x202));
_jxS1j.Velocity=Vector3 .new((0x1c4-0x1c4),((0+0xad)-0xad),(0x133-0x133));
end
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait()do
if World2 then
if _G.Settings.Items[(kkVhw[954])]or _G.Settings.Items[(kkVhw[955])]or
_G.Settings.Raid[(kkVhw[956])]or _G.Settings.Race[(kkVhw[957])]or
_G.Settings.Items[(kkVhw[958])]or _G.Settings.Items[(kkVhw[959])]or
_G.Settings.Items[(kkVhw[960])]or _G.Settings.Items[(kkVhw[961])]or
_G.Settings.SeaStack[(kkVhw[962])]or _G.Settings.Raid[(kkVhw[963])]then
for _JzVWQ,WEGM in pairs((game:GetService((kkVhw[964]))).LocalPlayer.Character:GetDescendants())do
if WEGM:IsA((kkVhw[965]))then
WEGM.CanCollide=((2<1));
end
end
end
end
end
end);
end);
if DYBX5(0)~=1598147304 then error(0xb24f) end
spawn(function()
pcall(function()
while wait()do
if World3 then
if _G.Settings.Farm[(kkVhw[966])]or _G.Settings.Race[(kkVhw[967])]or
_G.Settings.Farm[(kkVhw[968])]or _G.Settings.SeaStack[(kkVhw[969])]or
_G.Settings.SeaStack[(kkVhw[970])]or
_G.Settings.SeaStack[(kkVhw[971])]or _G.Settings.SeaStack[(kkVhw[972])]or
_G.Settings.SeaStack[(kkVhw[973])]or _G.Settings.SeaStack[(kkVhw[974])]or
_G.Settings.Race[(kkVhw[975])]or _G.Settings.Items[(kkVhw[976])]or
_G.Settings.SeaEvent[(kkVhw[977])]or _G.Settings.Items[(kkVhw[978])]or
_G.Settings.Race[(kkVhw[979])]or _G.Settings.Race[(kkVhw[980])]or
_G.Settings.Race[(kkVhw[981])]or _G.Settings.Race[(kkVhw[982])]or
_G.Settings.Combat[(kkVhw[983])]or _G.Settings.Items[(kkVhw[984])]or
_G.Settings.Farm[(kkVhw[985])]or _G.Settings.Farm[(kkVhw[986])]or
_G.Settings.Items[(kkVhw[987])]or _G.Settings.Items[(kkVhw[988])]or
_G.Settings.Farm[(kkVhw[989])]or _G.AutoKillSelectedPlayer or
_G.Settings.Items[(kkVhw[990])]or _G.Settings.Items[(kkVhw[991])]or
_G.Settings.Farm[(kkVhw[992])]or _G.Settings.Farm[(kkVhw[993])]or
_G.Settings.Farm[(kkVhw[994])]or _G.Settings.Items[(kkVhw[995])]or
_G.Settings.Items[(kkVhw[996])]or _G.Settings.Farm[(kkVhw[997])]or
_G.Settings.Items[(kkVhw[998])]or _G.Settings.Items[(kkVhw[999])]or
_G.Settings.Raid[(kkVhw[1000])]or _G.Settings.Main[(kkVhw[1001])]or
_G.Settings.Main[(kkVhw[1002])]then
if not(game:GetService((kkVhw[1003]))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild((kkVhw[1004]))then
local Hixc=Instance.new((kkVhw[1005]));
Hixc.Name=(kkVhw[1006]);
Hixc.Parent=(game:GetService((kkVhw[1007]))).LocalPlayer.Character.HumanoidRootPart;
Hixc.MaxForce=Vector3 .new((0x6591*0x2+0xbb7e),(0xc3500-0xaae60),((100000+0x10f)-0x10f));
Hixc.Velocity=Vector3 .new((0x0-0x0),(0x227-0x227),(0xda-0xda));
end
end
end
end
end);
end);
if DYBX5(1)~=2396788249 then error(0x1b09) end
spawn(function()
pcall(function()
while wait()do
if World3 then
if _G.Settings.Farm[(kkVhw[1008])]or _G.Settings.Race[(kkVhw[1009])]or
_G.Settings.Farm[(kkVhw[1010])]or _G.Settings.SeaStack[(kkVhw[1011])]or
_G.Settings.SeaStack[(kkVhw[1012])]or
_G.Settings.SeaStack[(kkVhw[1013])]or _G.Settings.SeaStack[(kkVhw[1014])]or
_G.Settings.SeaStack[(kkVhw[1015])]or _G.Settings.SeaStack[(kkVhw[1016])]or
_G.Settings.Race[(kkVhw[1017])]or _G.Settings.Items[(kkVhw[1018])]or
_G.Settings.SeaEvent[(kkVhw[1019])]or _G.Settings.Items[(kkVhw[1020])]or
_G.Settings.Race[(kkVhw[1021])]or _G.Settings.Race[(kkVhw[1022])]or
_G.Settings.Race[(kkVhw[1023])]or _G.Settings.Race[(kkVhw[1024])]or
_G.Settings.Combat[(kkVhw[1025])]or _G.Settings.Items[(kkVhw[1026])]or
_G.Settings.Farm[(kkVhw[1027])]or _G.Settings.Farm[(kkVhw[1028])]or
_G.Settings.Items[(kkVhw[1029])]or _G.Settings.Items[(kkVhw[1030])]or
_G.Settings.Farm[(kkVhw[1031])]or _G.AutoKillSelectedPlayer or
_G.Settings.Items[(kkVhw[1032])]or _G.Settings.Items[(kkVhw[1033])]or
_G.Settings.Farm[(kkVhw[1034])]or _G.Settings.Farm[(kkVhw[1035])]or
_G.Settings.Farm[(kkVhw[1036])]or _G.Settings.Items[(kkVhw[1037])]or
_G.Settings.Items[(kkVhw[1038])]or _G.Settings.Farm[(kkVhw[1039])]or
_G.Settings.Items[(kkVhw[1040])]or _G.Settings.Items[(kkVhw[1041])]or
_G.Settings.Farm[(kkVhw[1042])]or _G.Settings.Raid[(kkVhw[1043])]or
_G.Settings.Main[(kkVhw[1044])]or
_G.Settings.Main[(kkVhw[1045])]then
for _qup4H,voO9 in pairs((game:GetService((kkVhw[1046]))).LocalPlayer.Character:GetDescendants())do
if voO9:IsA((kkVhw[1047]))then
voO9 .CanCollide=((0x0==0x1));
end
end
end
end
end
end);
end);
if(((waqrR(2588,1121,5)%94)==0x5b))then end
spawn(function()
pcall(function()
while wait()do
if _G.Settings.Main[(kkVhw[1048])]or _G.Settings.Farm[(kkVhw[1049])]or
_G.Settings.Items[(kkVhw[1050])]or _G.Settings.Main[(kkVhw[1051])]or
_G.Settings.Main[(kkVhw[1052])]or _G.TeleportIsland or _G.AutoKillSelectedPlayer or
_G.TeleportToPlayer or _G.Settings.Farm[(kkVhw[1053])]or _G.Settings.Fruit[(kkVhw[1054])]or
_G.TeleportNPC or _G.Settings.Main[(kkVhw[1055])]or _G.Settings.Main[(kkVhw[1056])]or
_G.Settings.Main[(kkVhw[1057])]or _G.Settings.Main[(kkVhw[1058])]or
_G.Settings.Main[(kkVhw[1059])]or _G.Settings.Farm[(kkVhw[1060])]then
if not(game:GetService((kkVhw[1061]))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild((kkVhw[1062]))then
local Xrr=Instance.new((kkVhw[1063]));
Xrr.Name=(kkVhw[1064]);
Xrr.Parent=(game:GetService((kkVhw[1065]))).LocalPlayer.Character.HumanoidRootPart;
Xrr.MaxForce=Vector3 .new((0x18900-0x260),(0x1889e-0x1fe),(0x33e140//0x22));
Xrr.Velocity=Vector3 .new((0x266-0x266),(0x177-0x177),(0x36a-0x36a));
end
end
end
end);
end);
if DYBX5(2)~=3888998384 then error(0x6e31) end
spawn(function()
pcall(function()
(game:GetService((kkVhw[1066]))).Stepped:Connect(function()
if _G.Settings.Main[(kkVhw[1067])]or _G.Settings.Farm[(kkVhw[1068])]or
_G.Settings.Items[(kkVhw[1069])]or _G.Settings.Main[(kkVhw[1070])]or
_G.Settings.Main[(kkVhw[1071])]or _G.TeleportIsland or _G.AutoKillSelectedPlayer or
_G.TeleportToPlayer or _G.Settings.Farm[(kkVhw[1072])]or _G.Settings.Fruit[(kkVhw[1073])]or
_G.TeleportNPC or _G.Settings.Main[(kkVhw[1074])]or _G.Settings.Main[(kkVhw[1075])]or
_G.Settings.Main[(kkVhw[1076])]or _G.Settings.Main[(kkVhw[1077])]or
_G.Settings.Main[(kkVhw[1078])]or _G.Settings.Farm[(kkVhw[1079])]then
for Sha,SmCDr in pairs((game:GetService((kkVhw[1080]))).LocalPlayer.Character:GetDescendants())do
if SmCDr:IsA((kkVhw[1081]))then
SmCDr.CanCollide=(((1+1)==0x1));
end
end
end
end);
end);
end);
if DYBX5(3)~=4255686991 then error(0x7aab) end
function StopTween(FKMTB)
if DYBX5(0)~=1598147304 then error(0x73c9) end
if not FKMTB then
_G.StopTween=((not(0x1==0x0)));
TweenPlayer((game:GetService((kkVhw[1082]))).LocalPlayer.Character.HumanoidRootPart.CFrame);
if((waqrR(3285,2682,6)%27)>=0x1b)then end
if(game:GetService((kkVhw[1083]))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild((kkVhw[1084]))then
((game:GetService((kkVhw[1085]))).LocalPlayer.Character.HumanoidRootPart:FindFirstChild((kkVhw[1086]))):Destroy();
end
if(((waqrR(234,3198,1)%74)==0x2a))then end
_G.StopTween=((2<1));
end
end
function RemoveAnimation(IPC)
IPC.Humanoid:ChangeState((0x63-0x58));
if(((waqrR(3288,103,4)%28)==0x14))then end
if IPC.Humanoid:FindFirstChild((kkVhw[1087]))then
IPC.Humanoid.Animator:Destroy();
end
end
spawn(function()
pcall(function()
while wait()do
for Vcky9,ZuTr in pairs((game:GetService((kkVhw[1088]))).LocalPlayer.Backpack:GetChildren())do
if ZuTr:IsA((kkVhw[1089]))then
if ZuTr:FindFirstChild((kkVhw[1090]))then
SelectWeaponGun=ZuTr.Name;
end
end
end
end
end);
end);
if DYBX5(1)~=2396788249 then error(0xa738) end
GameTimeParagraph=r9az.MainTab:Paragraph({
Title=(kkVhw[1091]),
Desc=(kkVhw[1092]),
Image=(kkVhw[1093]),
ImageSize=(0x168//0x12)
});
spawn(function()
while task.wait()do
pcall(function()
local _wpk=math.floor(workspace.DistributedGameTime+(0.5*2/2));
local wAk=math.floor(_wpk/(0x27f-0x243)^(0x29b-0x299))%(0x231-0x219);
local _cGh=math.floor(_wpk/(0x84-0x48)^(0x1ae-0x1ad))%(0x16f-0x133);
local _SOdQ=math.floor(_wpk/(0x1b*0x2+0x6)^((0+0x1db)-0x1db))%((60+0x143)-0x143);
GameTimeParagraph:SetDesc(wAk..(kkVhw[1094]).._cGh..(kkVhw[1095]).._SOdQ..(kkVhw[1096]));
end);
end
end);
if DYBX5(2)~=3888998384 then error(0xc793) end
FpsParagraph=r9az.MainTab:Paragraph({
Title=(kkVhw[1097]),
Desc=(kkVhw[1098]),
Image=(kkVhw[1099]),
ImageSize=(0x25f-0x24b)
});
if((waqrR(814,1262,5)%80)>=0x50)then end
spawn(function()
while task.wait()do
pcall(function()
FpsParagraph:SetDesc(workspace:GetRealPhysicsFPS());
end);
end
end);
if((waqrR(2272,3528,5)%36)>=0x24)then end
PingParagraph=r9az.MainTab:Paragraph({
Title=(kkVhw[1100]),
Desc=(kkVhw[1101]),
Image=(kkVhw[1102]),
ImageSize=(0x64//0x5)
});
spawn(function()
while task.wait()do
pcall(function()
PingParagraph:SetDesc((game:GetService((kkVhw[1103]))).Network.ServerStatsItem[(kkVhw[1104])]:GetValueString());
end);
end
end);
if((waqrR(874,1391,4)%69)>=0x45)then end
LevelFarmSection=r9az.MainTab:Section({
Title=(kkVhw[1105]),
TextXAlignment=(kkVhw[1106])
});
local asc8d={(kkVhw[1107]),(kkVhw[1108]),(kkVhw[1109])};
ChooseWeaponDropdown=r9az.MainTab:Dropdown({
Title=(kkVhw[1110]),
Values=asc8d,
Value=_G.Settings.Main[(kkVhw[1111])],
Callback=function(Nnq)
_G.Settings.Main[(kkVhw[1112])]=Nnq;
(getgenv()).SaveSetting();
end
});
if DYBX5(3)~=4255686991 then error(0x57e0) end
task.spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.Main[(kkVhw[1113])]==(kkVhw[1114])then
for icW8p,_YvJMH in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _YvJMH.ToolTip==(kkVhw[1115])then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(_YvJMH.Name))then
_G.Settings.Main[(kkVhw[1116])]=_YvJMH.Name;
end
end
end
elseif _G.Settings.Main[(kkVhw[1117])]==(kkVhw[1118])then
for _ViK,W6vmG in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if W6vmG.ToolTip==(kkVhw[1119])then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(W6vmG.Name))then
_G.Settings.Main[(kkVhw[1120])]=W6vmG.Name;
end
end
end
elseif _G.Settings.Main[(kkVhw[1121])]==(kkVhw[1122])then
for qmXKJ,aAuG in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if aAuG.ToolTip==(kkVhw[1123])then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(aAuG.Name))then
_G.Settings.Main[(kkVhw[1124])]=aAuG.Name;
end
end
end
elseif _G.Settings.Main[(kkVhw[1125])]==(kkVhw[1126])then
for FK7U,jXnY in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if jXnY.ToolTip==(kkVhw[1127])then
if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(jXnY.Name))then
_G.Settings.Main[(kkVhw[1128])]=jXnY.Name;
end
end
end
end
end);
end
end);
if DYBX5(0)~=1598147304 then error(0x4d4e) end
local KXA={(kkVhw[1129]),(kkVhw[1130]),(kkVhw[1131])};
LevelFarmMethodDropdown=r9az.MainTab:Dropdown({
Title=(kkVhw[1132]),
Values=KXA,
Value=_G.Settings.Main[(kkVhw[1133])],
Callback=function(F8n)
_G.Settings.Main[(kkVhw[1134])]=F8n;
(getgenv()).SaveSetting();
end
});
AutoLevelFarmToggle=r9az.MainTab:Toggle({
Title=(kkVhw[1135]),
Desc=(kkVhw[1136]),
Value=_G.Settings.Main[(kkVhw[1137])],
Callback=function(IMt)
_G.Settings.Main[(kkVhw[1138])]=IMt;
StopTween(_G.Settings.Main[(kkVhw[1139])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Main[(kkVhw[1140])]==(kkVhw[1141])and _G.Settings.Main[(kkVhw[1142])]then
pcall(function()
CheckQuest();
if(game:GetService((kkVhw[1143]))).Enemies:FindFirstChild(Mon)then
for _H6PiL,_Dute in pairs((game:GetService((kkVhw[1144]))).Enemies:GetChildren())do
if _Dute:FindFirstChild((kkVhw[1145]))and _Dute:FindFirstChild((kkVhw[1146]))and _Dute.Humanoid.Health>
(0x0-0x0)then
if _Dute.Name==Mon then
repeat
(game:GetService((kkVhw[1147]))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[(kkVhw[1148])]);
AutoHaki();
PosMon=_Dute.HumanoidRootPart.CFrame;
MonFarm=_Dute.Name;
TweenPlayer(_Dute.HumanoidRootPart.CFrame*Pos);
_Dute.Humanoid.WalkSpeed=((0+0x10)-0x10);
_Dute.HumanoidRootPart.Size=Vector3 .new((0x253-0x252),(0x1e8-0x1e7),(0xa-0x9));
Attack();
until not _G.Settings.Main[(kkVhw[1149])]or _Dute.Humanoid.Health<=(0x23-0x23)or(not _Dute.Parent)or
(game:GetService((kkVhw[1150]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x0==0x0)));
end
end
end
else
TweenPlayer(CFrameMon);
UnEquipWeapon(_G.Settings.Main[(kkVhw[1151])]);
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Main[(kkVhw[1152])]==(kkVhw[1153])and _G.Settings.Main[(kkVhw[1154])]then
pcall(function()
for vB7,_WEamO in pairs(game.Workspace.Enemies:GetChildren())do
if _WEamO:FindFirstChild((kkVhw[1155]))and _WEamO:FindFirstChild((kkVhw[1156]))and _WEamO.Humanoid.Health>(0x2f6-0x2f6)then
if _WEamO.Name then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(_WEamO:FindFirstChild((kkVhw[1157]))).Position).Magnitude<=(0x878*0x2+0x298)then
repeat
(game:GetService((kkVhw[1158]))).Heartbeat:wait();
Attack();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[1159])]);
TweenPlayer(_WEamO.HumanoidRootPart.CFrame*Pos);
_WEamO.HumanoidRootPart.Size=Vector3 .new((0x2a2-0x2a1),(0x9-0x8),(0x2a1-0x2a0));
_WEamO.HumanoidRootPart.Transparency=(0x221-0x220);
_WEamO.Humanoid.JumpPower=(0x145-0x145);
_WEamO.Humanoid.WalkSpeed=(0x204-0x204);
PosMon=_WEamO.HumanoidRootPart.CFrame;
MonFarm=_WEamO.Name;
until not _G.Settings.Main[(kkVhw[1160])]or(not _WEamO.Parent)or _WEamO.Humanoid.Health<=(0x0-0x0)or
(not game.Workspace.Enemies:FindFirstChild(_WEamO.Name));
end
end
end
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Main[(kkVhw[1161])]==(kkVhw[1162])and _G.Settings.Main[(kkVhw[1163])]then
pcall(function()
CheckQuest();
local _lXA=(game:GetService((kkVhw[1164]))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text;
if not string.find(_lXA,NameMon)then
(game:GetService((kkVhw[1165]))).Remotes.CommF_:InvokeServer((kkVhw[1166]));
end
if(game:GetService((kkVhw[1167]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))then
(game:GetService((kkVhw[1168]))).Remotes.CommF_:InvokeServer((kkVhw[1169]),NameQuest,
LevelQuest);
elseif(game:GetService((kkVhw[1170]))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1+0x0)==0x1))then
if(game:GetService((kkVhw[1171]))).Enemies:FindFirstChild(Mon)then
for _NLT0,A8tot in pairs((game:GetService((kkVhw[1172]))).Enemies:GetChildren())do
if A8tot:FindFirstChild((kkVhw[1173]))and A8tot:FindFirstChild((kkVhw[1174]))and
A8tot.Humanoid.Health>(0x1ff-0x1ff)then
if A8tot.Name==Mon then
if string.find((game:GetService((kkVhw[1175]))).LocalPlayer.PlayerGui.Main.Quest
.Container.QuestTitle.Title.Text,NameMon)then
repeat
(game:GetService((kkVhw[1176]))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[(kkVhw[1177])]);
AutoHaki();
PosMon=A8tot.HumanoidRootPart.CFrame;
TweenPlayer(A8tot.HumanoidRootPart.CFrame*Pos);
A8tot.Humanoid.WalkSpeed=(0xbf-0xbf);
A8tot.HumanoidRootPart.Size=Vector3 .new((0x1eb-0x1ea),(0x2c3-0x2c2),(0xbb-0xba));
MonFarm=A8tot.Name;
Attack();
until not _G.Settings.Main[(kkVhw[1178])]or A8tot.Humanoid.Health<=(0x334-0x334)or
(not A8tot.Parent)or
(game:GetService((kkVhw[1179]))).LocalPlayer.PlayerGui.Main.Quest.Visible==
(((1+1)==0x1));
end
end
end
end
else
TweenPlayer(CFrameMon);
UnEquipWeapon(_G.Settings.Main[(kkVhw[1180])]);
end
end
end);
end
end
end);
if DYBX5(1)~=2396788249 then error(0xa22a) end
AutoFastFarmToggle=r9az.MainTab:Toggle({
Title=(kkVhw[1181]),
Desc=(kkVhw[1182]),
Value=_G.Settings.Main[(kkVhw[1183])],
Callback=function(bcP0)
_G.Settings.Main[(kkVhw[1184])]=bcP0;
StopTween(_G.Settings.Main[(kkVhw[1185])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(3110,233,6)%76)==0x6))then end
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Main[(kkVhw[1186])]and World1 then
if game.Players.LocalPlayer.Data.Level.Value>=(0x2*0x2+0x6)then
_G.Settings.Main[(kkVhw[1187])]=(((1+1)==0x1));
_G.Settings.Main[(kkVhw[1188])]=((0x0==0x0));
end
end
end
end);
end);
if DYBX5(2)~=3888998384 then error(0x6f39) end
MasteryFarmSection=r9az.MainTab:Section({
Title=(kkVhw[1189]),
TextXAlignment=(kkVhw[1190])
});
if World3 then
MasteryMethodList={(kkVhw[1191]),(kkVhw[1192]),(kkVhw[1193]),(kkVhw[1194]),(kkVhw[1195])};
elseif World2 or World1 then
MasteryMethodList={(kkVhw[1196]),(kkVhw[1197]),(kkVhw[1198])};
end
if(((waqrR(3731,3660,5)%42)==0x9))then end
MasteryMethodDropdown=r9az.MainTab:Dropdown({
Title=(kkVhw[1199]),
Values=MasteryMethodList,
Value=_G.Settings.Main[(kkVhw[1200])],
Callback=function(NuIpC)
_G.Settings.Main[(kkVhw[1201])]=NuIpC;
(getgenv()).SaveSetting();
end
});
if DYBX5(3)~=4255686991 then error(0xea3c) end
AutoFruitMasteryToggle=r9az.MainTab:Toggle({
Title=(kkVhw[1202]),
Value=_G.Settings.Main[(kkVhw[1203])],
Callback=function(fYmn)
_G.Settings.Main[(kkVhw[1204])]=fYmn;
StopTween(_G.Settings.Main[(kkVhw[1205])]);
(getgenv()).SaveSetting();
end
});
AutoGunMasteryToggle=r9az.MainTab:Toggle({
Title=(kkVhw[1206]),
Value=_G.Settings.Main[(kkVhw[1207])],
Callback=function(qPdFm)
_G.Settings.Main[(kkVhw[1208])]=qPdFm;
StopTween(_G.Settings.Main[(kkVhw[1209])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(0)~=1598147304 then error(0x322d) end
local ex4h={};
local R51bE=(game:GetService((kkVhw[1210]))).Remotes.CommF_:InvokeServer((kkVhw[1211]));
if DYBX5(1)~=2396788249 then error(0x28bc) end
for _Ddc,Hujck in pairs(R51bE)do
if Hujck.Type==(kkVhw[1212])then
table.insert(ex4h,Hujck.Name);
end
end
if(((waqrR(1359,3928,4)%67)==0x3d))then end
ChooseSwordDropdown=r9az.MainTab:Dropdown({
Title=(kkVhw[1213]),
Values=ex4h,
Value=_G.Settings.Main[(kkVhw[1214])],
Callback=function(_IhlDZ)
_G.Settings.Main[(kkVhw[1215])]=_IhlDZ;
(getgenv()).SaveSetting();
end
});
if((waqrR(655,3971,6)%84)>=0x54)then end
function getInfoSword(wCxRb)
if game.Players.LocalPlayer.Character:FindFirstChild(wCxRb)then
return(((0x1+0x0)==0x1));
elseif game.Players.LocalPlayer.Backpack:FindFirstChild(wCxRb)then
return((not(0x1==0x0)));
end
if(((waqrR(3781,1745,2)%17)==0x9))then end
return((0x0==0x1));
end
spawn(function()
while wait()do
pcall(function()
if _G.Settings.Main[(kkVhw[1216])]then
if not getInfoSword(_G.Settings.Main[(kkVhw[1217])])then
(game:GetService((kkVhw[1218]))).Remotes.CommF_:InvokeServer((kkVhw[1219]),
_G.Settings.Main[(kkVhw[1220])]);
end
end
end);
end
end);
if DYBX5(2)~=3888998384 then error(0xea35) end
AutoSwordMasteryToggle=r9az.MainTab:Toggle({
Title=(kkVhw[1221]),
Value=_G.Settings.Main[(kkVhw[1222])],
Callback=function(UD54Z)
_G.Settings.Main[(kkVhw[1223])]=UD54Z;
StopTween(_G.Settings.Main[(kkVhw[1224])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while task.wait((0.2*1.0))do
if _G.Settings.Main[(kkVhw[1225])]and _G.Settings.Main[(kkVhw[1226])]==(kkVhw[1227])then
pcall(function()
CheckQuest();
if not string.find((game:GetService((kkVhw[1228]))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService((kkVhw[1229]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((2<1))then
(game:GetService((kkVhw[1230]))).Remotes.CommF_:InvokeServer((kkVhw[1231]));
TweenPlayer(CFrameQuest);
if(CFrameQuest.Position-
(game:GetService((kkVhw[1232]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x97-0x92)then
(game:GetService((kkVhw[1233]))).Remotes.CommF_:InvokeServer((kkVhw[1234]),NameQuest,
LevelQuest);
end
elseif string.find((game:GetService((kkVhw[1235]))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService((kkVhw[1236]))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1+0x0)==0x1))then
if game.Workspace.Enemies:FindFirstChild(Mon)then
for uYi,Her in pairs((game:GetService((kkVhw[1237]))).Enemies:GetChildren())do
if Her:FindFirstChild((kkVhw[1238]))and Her:FindFirstChild((kkVhw[1239]))then
if Her.Name==Mon then
repeat
(game:GetService((kkVhw[1240]))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[(kkVhw[1241])]);
Attack();
TweenPlayer(Her.HumanoidRootPart.CFrame*Pos);
AutoHaki();
Her.HumanoidRootPart.Size=Vector3 .new(((1+0x160)-0x160),(0xcc-0xcb),(0x22-0x21));
Her.HumanoidRootPart.Transparency=(0x2b-0x2a);
Her.Humanoid.JumpPower=(0x295-0x295);
Her.Humanoid.WalkSpeed=(0x71-0x71);
PosMon=Her.HumanoidRootPart.CFrame;
MonFarm=Her.Name;
until not _G.Settings.Main[(kkVhw[1242])]or(not Her.Parent)or
Her.Humanoid.Health==(0x102-0x102)or
(game:GetService((kkVhw[1243]))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1-0x1)==0x2))or
(not(game:GetService((kkVhw[1244]))).Enemies:FindFirstChild(Her.Name))or
not _G.Settings.Main[(kkVhw[1245])]==(kkVhw[1246]);
end
end
end
else
TweenPlayer(CFrameMon);
UnEquipWeapon(_G.Settings.Main[(kkVhw[1247])]);
end
end
end);
elseif _G.Settings.Main[(kkVhw[1248])]and _G.Settings.Main[(kkVhw[1249])]==(kkVhw[1250])then
pcall(function()
CheckQuest();
TweenPlayer(CFrameMon);
if game.Workspace.Enemies:FindFirstChild(Mon)then
for _gaIuZ,_TFmPi in pairs(game.Workspace.Enemies:GetChildren())do
if _TFmPi.Name==Mon and _TFmPi:FindFirstChild((kkVhw[1251]))and _TFmPi:FindFirstChild((kkVhw[1252]))then
repeat
(game:GetService((kkVhw[1253]))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[(kkVhw[1254])]);
Attack();
TweenPlayer(_TFmPi.HumanoidRootPart.CFrame*Pos);
AutoHaki();
_TFmPi.HumanoidRootPart.Size=Vector3 .new((0x22-0x21),(0x117-0x116),(0x296-0x295));
_TFmPi.HumanoidRootPart.Transparency=((1+0x152)-0x152);
_TFmPi.Humanoid.JumpPower=((0+0x305)-0x305);
_TFmPi.Humanoid.WalkSpeed=((0+0x366)-0x366);
PosMon=_TFmPi.HumanoidRootPart.CFrame;
MonFarm=_TFmPi.Name;
until not _G.Settings.Main[(kkVhw[1255])]or(not _TFmPi.Parent)or _TFmPi.Humanoid.Health==
((0+0x173)-0x173)or(not(game:GetService((kkVhw[1256]))).Enemies:FindFirstChild(_TFmPi.Name))or
not _G.Settings.Main[(kkVhw[1257])]==(kkVhw[1258]);
end
end
else
UnEquipWeapon(_G.Settings.Main[(kkVhw[1259])]);
TweenPlayer(CFrameMon);
end
end);
elseif _G.Settings.Main[(kkVhw[1260])]and _G.Settings.Main[(kkVhw[1261])]==(kkVhw[1262])then
pcall(function()
TweenPlayer(QuestBonePos);
if(game:GetService((kkVhw[1263]))).Enemies:FindFirstChild((kkVhw[1264]))or
(game:GetService((kkVhw[1265]))).Enemies:FindFirstChild((kkVhw[1266]))or
(game:GetService((kkVhw[1267]))).Enemies:FindFirstChild((kkVhw[1268]))or
(game:GetService((kkVhw[1269]))).Enemies:FindFirstChild((kkVhw[1270]))then
for HtP3H,Vj3 in pairs((game:GetService((kkVhw[1271]))).Enemies:GetChildren())do
if Vj3 .Name==(kkVhw[1272])or Vj3 .Name==(kkVhw[1273])or Vj3 .Name==(kkVhw[1274])or
Vj3 .Name==(kkVhw[1275])then
if Vj3:FindFirstChild((kkVhw[1276]))and Vj3:FindFirstChild((kkVhw[1277]))and
Vj3 .Humanoid.Health>(0x190-0x190)then
repeat
(game:GetService((kkVhw[1278]))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[(kkVhw[1279])]);
Attack();
TweenPlayer(Vj3 .HumanoidRootPart.CFrame*Pos);
AutoHaki();
Vj3 .HumanoidRootPart.Size=Vector3 .new((0x8-0x7),(0x21c-0x21b),((1+0x9f)-0x9f));
Vj3 .HumanoidRootPart.Transparency=(0x323-0x322);
Vj3 .Humanoid.JumpPower=(0x0-0x0);
Vj3 .Humanoid.WalkSpeed=(0x2eb-0x2eb);
PosMon=Vj3 .HumanoidRootPart.CFrame;
MonFarm=Vj3 .Name;
until not _G.Settings.Main[(kkVhw[1280])]or Vj3 .Humanoid.Health<=(0xf2-0xf2)or
(not Vj3 .Parent)or
(not(game:GetService((kkVhw[1281]))).Enemies:FindFirstChild(Vj3 .Name))or
not _G.Settings.Main[(kkVhw[1282])]==(kkVhw[1283]);
end
elseif(game:GetService((kkVhw[1284]))):FindFirstChild((kkVhw[1285]))then
TweenPlayer(Vj3 .HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[(kkVhw[1286])]and _G.Settings.Main[(kkVhw[1287])]==(kkVhw[1288])then
pcall(function()
local GGWl8=CFrame.new(-(2091.911865234375+0x0),(70.00884246826172*1.0),-(12142.8359375+0x0));
TweenPlayer(GGWl8);
if(game:GetService((kkVhw[1289]))).Enemies:FindFirstChild((kkVhw[1290]))or
(game:GetService((kkVhw[1291]))).Enemies:FindFirstChild((kkVhw[1292]))or
(game:GetService((kkVhw[1293]))).Enemies:FindFirstChild((kkVhw[1294]))or
(game:GetService((kkVhw[1295]))).Enemies:FindFirstChild((kkVhw[1296]))then
for Nmz,_Iay in pairs((game:GetService((kkVhw[1297]))).Enemies:GetChildren())do
if _Iay.Name==(kkVhw[1298])or _Iay.Name==(kkVhw[1299])or _Iay.Name==(kkVhw[1300])or _Iay.Name==
(kkVhw[1301])then
if _Iay:FindFirstChild((kkVhw[1302]))and _Iay:FindFirstChild((kkVhw[1303]))and
_Iay.Humanoid.Health>(0x222-0x222)then
repeat
(game:GetService((kkVhw[1304]))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[(kkVhw[1305])]);
Attack();
TweenPlayer(_Iay.HumanoidRootPart.CFrame*Pos);
AutoHaki();
_Iay.HumanoidRootPart.Size=Vector3 .new((0x377-0x376),(0x105-0x104),(0x34b-0x34a));
_Iay.HumanoidRootPart.Transparency=(0x60-0x5f);
_Iay.Humanoid.JumpPower=(0x12f-0x12f);
_Iay.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=_Iay.HumanoidRootPart.CFrame;
MonFarm=_Iay.Name;
until not _G.Settings.Main[(kkVhw[1306])]or _Iay.Humanoid.Health<=(0x329-0x329)or
(not _Iay.Parent)or
(not(game:GetService((kkVhw[1307]))).Enemies:FindFirstChild(_Iay.Name))or
not _G.Settings.Main[(kkVhw[1308])]==(kkVhw[1309]);
end
elseif(game:GetService((kkVhw[1310]))):FindFirstChild((kkVhw[1311]))then
TweenPlayer(_Iay.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[(kkVhw[1312])]and _G.Settings.Main[(kkVhw[1313])]==(kkVhw[1314])then
pcall(function()
for _aAOx1,E8X3d in pairs(game.Workspace.Enemies:GetChildren())do
if E8X3d.Name and E8X3d:FindFirstChild((kkVhw[1315]))and E8X3d:FindFirstChild((kkVhw[1316]))then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(E8X3d:FindFirstChild((kkVhw[1317]))).Position).Magnitude<=((2000+0x29c)-0x29c)then
repeat
(game:GetService((kkVhw[1318]))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[(kkVhw[1319])]);
Attack();
TweenPlayer(E8X3d.HumanoidRootPart.CFrame*Pos);
AutoHaki();
E8X3d.HumanoidRootPart.Size=Vector3 .new((0x4-0x3),(0x1e6-0x1e5),(0x2a4-0x2a3));
E8X3d.HumanoidRootPart.Transparency=(0x181-0x180);
E8X3d.Humanoid.JumpPower=(0x187-0x187);
E8X3d.Humanoid.WalkSpeed=(0x98-0x98);
PosMon=E8X3d.HumanoidRootPart.CFrame;
MonFarm=E8X3d.Name;
until not _G.Settings.Main[(kkVhw[1320])]or(not E8X3d.Parent)or E8X3d.Humanoid.Health==
(0x32e-0x32e)or not _G.Settings.Main[(kkVhw[1321])]==(kkVhw[1322]);
end
end
end
end);
elseif _G.Settings.Main[(kkVhw[1323])]and _G.Settings.Main[(kkVhw[1324])]==(kkVhw[1325])then
if(game:GetService((kkVhw[1326]))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1-0x1)==0x2))then
CheckBossQuest();
TweenPlayer(CFrameQBoss);
if(CFrameQBoss.Position-(game:GetService((kkVhw[1327]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x124-0x11f)then
(game:GetService((kkVhw[1328]))).Remotes.CommF_:InvokeServer((kkVhw[1329]),NameQuestBoss,
QuestLvBoss);
end
elseif(game:GetService((kkVhw[1330]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((1<2))then
pcall(function()
CheckBossQuest();
if(game:GetService((kkVhw[1331]))).Enemies:FindFirstChild(SelectBoss)then
for lqk,aqC in pairs((game:GetService((kkVhw[1332]))).Enemies:GetChildren())do
if aqC.Name==selectBoss and aqC:FindFirstChild((kkVhw[1333]))and
aqC:FindFirstChild((kkVhw[1334]))then
repeat
(game:GetService((kkVhw[1335]))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[(kkVhw[1336])]);
Attack();
TweenPlayer(aqC.HumanoidRootPart.CFrame*Pos);
AutoHaki();
aqC.HumanoidRootPart.Size=Vector3 .new((0xf1-0xf0),(0x113-0x112),(0x7a-0x79));
aqC.HumanoidRootPart.Transparency=((1+0x366)-0x366);
aqC.Humanoid.JumpPower=((0+0x1bb)-0x1bb);
aqC.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=aqC.HumanoidRootPart.CFrame;
MonFarm=aqC.Name;
until not _G.Settings.Main[(kkVhw[1337])]or
not _G.Settings.Main[(kkVhw[1338])]==(kkVhw[1339])or(not aqC.Parent)or
aqC.Humanoid.Health==(0xf3-0xf3)or game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible==
(((0x1-0x1)==0x2))or(not(game:GetService((kkVhw[1340]))).Enemies:FindFirstChild(aqC.Name));
end
end
end
end);
end
end
end
end);
if DYBX5(3)~=4255686991 then error(0x8adc) end
spawn(function()
while task.wait((0.2+0x0))do
if _G.Settings.Main[(kkVhw[1341])]and _G.Settings.Main[(kkVhw[1342])]==(kkVhw[1343])then
pcall(function()
CheckQuest();
if not string.find((game:GetService((kkVhw[1344]))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService((kkVhw[1345]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((2<1))then
(game:GetService((kkVhw[1346]))).Remotes.CommF_:InvokeServer((kkVhw[1347]));
TweenPlayer(CFrameQuest);
if(CFrameQuest.Position-
(game:GetService((kkVhw[1348]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0xf//0x3)then
(game:GetService((kkVhw[1349]))).Remotes.CommF_:InvokeServer((kkVhw[1350]),NameQuest,
LevelQuest);
end
elseif string.find((game:GetService((kkVhw[1351]))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService((kkVhw[1352]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((1<2))then
if game.Workspace.Enemies:FindFirstChild(Mon)then
for _zWL,EDTP in pairs((game:GetService((kkVhw[1353]))).Enemies:GetChildren())do
if EDTP:FindFirstChild((kkVhw[1354]))and EDTP:FindFirstChild((kkVhw[1355]))then
if EDTP.Name==Mon then
repeat
(game:GetService((kkVhw[1356]))).Heartbeat:wait();
if EDTP.Humanoid.Health<=EDTP.Humanoid.MaxHealth*
_G.Settings.Setting[(kkVhw[1357])]/(0xae-0x4a)then
EquipWeapon((game:GetService((kkVhw[1358]))).LocalPlayer.Data.DevilFruit.Value);
TweenPlayer(EDTP.HumanoidRootPart.CFrame*CFrame.new((0xa5-0xa5),(0x250-0x237),(0x236-0x236))*
CFrame.Angles(math.rad((-(0xd02//0x25))),(0x1df-0x1df),((0+0x1c9)-0x1c9)));
Skillaimbot=(((2-1)==0x1));
UseSkill=(((0x1+0x0)==0x1));
else
UseSkill=(((0x1-0x1)==0x2));
Skillaimbot=(((0x1-0x1)==0x2));
EquipWeapon(_G.Settings.Main[(kkVhw[1359])]);
NormalAttack();
TweenPlayer(EDTP.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
EDTP.HumanoidRootPart.Size=Vector3 .new((0x2b7-0x2b6),(0x300-0x2ff),(0x18f-0x18e));
EDTP.HumanoidRootPart.Transparency=(0x30a-0x309);
EDTP.Humanoid.JumpPower=(0x26a-0x26a);
EDTP.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=EDTP.HumanoidRootPart.CFrame;
MonFarm=EDTP.Name;
AimBotSkillPosition=EDTP.HumanoidRootPart.Position;
Skillaimbot=(((2-1)==0x1));
until not _G.Settings.Main[(kkVhw[1360])]or(not EDTP.Parent)or
EDTP.Humanoid.Health==(0x0-0x0)or
(game:GetService((kkVhw[1361]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x0==0x0)))or
(not(game:GetService((kkVhw[1362]))).Enemies:FindFirstChild(EDTP.Name))or
not _G.Settings.Main[(kkVhw[1363])]==(kkVhw[1364]);
UseSkill=((not(0x0==0x0)));
Skillaimbot=(((1+1)==0x1));
end
end
end
else
UseSkill=((0x0==0x1));
TweenPlayer(CFrameMon);
UnEquipWeapon(SelectWeapon);
end
end
end);
elseif _G.Settings.Main[(kkVhw[1365])]and _G.Settings.Main[(kkVhw[1366])]==(kkVhw[1367])then
pcall(function()
CheckQuest();
TweenPlayer(CFrameMon);
if game.Workspace.Enemies:FindFirstChild(Mon)then
for oTjK,_is5Dq in pairs(game.Workspace.Enemies:GetChildren())do
if _is5Dq.Name==Mon and _is5Dq:FindFirstChild((kkVhw[1368]))and _is5Dq:FindFirstChild((kkVhw[1369]))then
repeat
(game:GetService((kkVhw[1370]))).Heartbeat:wait();
if _is5Dq.Humanoid.Health<=_is5Dq.Humanoid.MaxHealth*_G.Settings.Setting[(kkVhw[1371])]/
(0x165-0x101)then
EquipWeapon((game:GetService((kkVhw[1372]))).LocalPlayer.Data.DevilFruit.Value);
UseSkill=(((2-1)==0x1));
Skillaimbot=(((0x1+0x0)==0x1));
TweenPlayer(_is5Dq.HumanoidRootPart.CFrame*CFrame.new((0x24e-0x24e),(0x307//0x1f),(0x1f5-0x1f5))*
CFrame.Angles(math.rad((-(0x2e8-0x28e))),((0+0x2e7)-0x2e7),((0+0x22e)-0x22e)));
else
UseSkill=((2<1));
Skillaimbot=(((1+1)==0x1));
EquipWeapon(_G.Settings.Main[(kkVhw[1373])]);
NormalAttack();
TweenPlayer(_is5Dq.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
_is5Dq.HumanoidRootPart.Size=Vector3 .new((0x244-0x243),((1+0x6d)-0x6d),(0x18-0x17));
_is5Dq.HumanoidRootPart.Transparency=(0x1d5-0x1d4);
_is5Dq.Humanoid.JumpPower=(0xf6-0xf6);
_is5Dq.Humanoid.WalkSpeed=(0x6e-0x6e);
PosMon=_is5Dq.HumanoidRootPart.CFrame;
MonFarm=_is5Dq.Name;
AimBotSkillPosition=_is5Dq.HumanoidRootPart.Position;
until not _G.Settings.Main[(kkVhw[1374])]or(not _is5Dq.Parent)or _is5Dq.Humanoid.Health==
(0x14-0x14)or(not(game:GetService((kkVhw[1375]))).Enemies:FindFirstChild(_is5Dq.Name))or
not _G.Settings.Main[(kkVhw[1376])]==(kkVhw[1377]);
UseSkill=(((0x1-0x1)==0x2));
Skillaimbot=((not(0x0==0x0)));
end
end
else
UseSkill=((not(0x0==0x0)));
UnEquipWeapon(_G.Settings.Main[(kkVhw[1378])]);
TweenPlayer(CFrameMon);
end
end);
elseif _G.Settings.Main[(kkVhw[1379])]and _G.Settings.Main[(kkVhw[1380])]==(kkVhw[1381])then
pcall(function()
TweenPlayer(QuestBonePos);
if(game:GetService((kkVhw[1382]))).Enemies:FindFirstChild((kkVhw[1383]))or
(game:GetService((kkVhw[1384]))).Enemies:FindFirstChild((kkVhw[1385]))or
(game:GetService((kkVhw[1386]))).Enemies:FindFirstChild((kkVhw[1387]))or
(game:GetService((kkVhw[1388]))).Enemies:FindFirstChild((kkVhw[1389]))then
for _oIPX6,N6k in pairs((game:GetService((kkVhw[1390]))).Enemies:GetChildren())do
if N6k.Name==(kkVhw[1391])or N6k.Name==(kkVhw[1392])or N6k.Name==(kkVhw[1393])or
N6k.Name==(kkVhw[1394])then
if N6k:FindFirstChild((kkVhw[1395]))and N6k:FindFirstChild((kkVhw[1396]))and
N6k.Humanoid.Health>(0xae-0xae)then
repeat
(game:GetService((kkVhw[1397]))).Heartbeat:wait();
if N6k.Humanoid.Health<=N6k.Humanoid.MaxHealth*_G.Settings.Setting[(kkVhw[1398])]/
((100+0x2be)-0x2be)then
EquipWeapon((game:GetService((kkVhw[1399]))).LocalPlayer.Data.DevilFruit.Value);
UseSkill=((not(0x1==0x0)));
Skillaimbot=(((2-1)==0x1));
TweenPlayer(N6k.HumanoidRootPart.CFrame*CFrame.new(((0+0xe3)-0xe3),(0x1af-0x196),(0x37-0x37))*
CFrame.Angles(math.rad((-(0x1e1-0x187))),(0x1e4-0x1e4),(0x2dd-0x2dd)));
else
UseSkill=((2<1));
Skillaimbot=(((0x1-0x1)==0x2));
EquipWeapon(_G.Settings.Main[(kkVhw[1400])]);
NormalAttack();
TweenPlayer(N6k.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
N6k.HumanoidRootPart.Size=Vector3 .new((0x10f-0x10e),(0x198-0x197),(0x3-0x2));
N6k.HumanoidRootPart.Transparency=(0x105-0x104);
N6k.Humanoid.JumpPower=(0x232-0x232);
N6k.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=N6k.HumanoidRootPart.CFrame;
MonFarm=N6k.Name;
AimBotSkillPosition=N6k.HumanoidRootPart.Position;
until not _G.Settings.Main[(kkVhw[1401])]or N6k.Humanoid.Health<=(0x224-0x224)or
(not N6k.Parent)or
(not(game:GetService((kkVhw[1402]))).Enemies:FindFirstChild(N6k.Name))or
not _G.Settings.Main[(kkVhw[1403])]==(kkVhw[1404]);
UseSkill=((0x0==0x1));
Skillaimbot=((0x0==0x1));
end
elseif(game:GetService((kkVhw[1405]))):FindFirstChild((kkVhw[1406]))then
TweenPlayer(N6k.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[(kkVhw[1407])]and _G.Settings.Main[(kkVhw[1408])]==(kkVhw[1409])then
pcall(function()
local ZcmPE=CFrame.new(-(2091.911865234375*2/2),(70.00884246826172+0x0),-(12142.8359375*1.0));
TweenPlayer(ZcmPE);
if(game:GetService((kkVhw[1410]))).Enemies:FindFirstChild((kkVhw[1411]))or
(game:GetService((kkVhw[1412]))).Enemies:FindFirstChild((kkVhw[1413]))or
(game:GetService((kkVhw[1414]))).Enemies:FindFirstChild((kkVhw[1415]))or
(game:GetService((kkVhw[1416]))).Enemies:FindFirstChild((kkVhw[1417]))then
for aDhkW,Dn4la in pairs((game:GetService((kkVhw[1418]))).Enemies:GetChildren())do
if Dn4la.Name==(kkVhw[1419])or Dn4la.Name==(kkVhw[1420])or Dn4la.Name==(kkVhw[1421])or Dn4la.Name==
(kkVhw[1422])then
if Dn4la:FindFirstChild((kkVhw[1423]))and Dn4la:FindFirstChild((kkVhw[1424]))and
Dn4la.Humanoid.Health>(0xe2-0xe2)then
repeat
(game:GetService((kkVhw[1425]))).Heartbeat:wait();
if Dn4la.Humanoid.Health<=Dn4la.Humanoid.MaxHealth*_G.Settings.Setting[(kkVhw[1426])]/
(0x29*0x2+0x12)then
EquipWeapon((game:GetService((kkVhw[1427]))).LocalPlayer.Data.DevilFruit.Value);
UseSkill=((0x0==0x0));
Skillaimbot=((not(0x1==0x0)));
TweenPlayer(Dn4la.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(0x5*0x2+0xf),(0x0-0x0))*
CFrame.Angles(math.rad((-(0x168-0x10e))),(0x1f7-0x1f7),(0x90-0x90)));
else
UseSkill=(((0x1-0x1)==0x2));
Skillaimbot=(((0x1-0x1)==0x2));
EquipWeapon(_G.Settings.Main[(kkVhw[1428])]);
NormalAttack();
TweenPlayer(Dn4la.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
Dn4la.HumanoidRootPart.Size=Vector3 .new((0x2d4-0x2d3),(0x26-0x25),(0xe-0xd));
Dn4la.HumanoidRootPart.Transparency=((1+0x174)-0x174);
Dn4la.Humanoid.JumpPower=((0+0x358)-0x358);
Dn4la.Humanoid.WalkSpeed=(0x20f-0x20f);
PosMon=Dn4la.HumanoidRootPart.CFrame;
MonFarm=Dn4la.Name;
AimBotSkillPosition=Dn4la.HumanoidRootPart.Position;
until not _G.Settings.Main[(kkVhw[1429])]or Dn4la.Humanoid.Health<=(0x105-0x105)or
(not Dn4la.Parent)or
(not(game:GetService((kkVhw[1430]))).Enemies:FindFirstChild(Dn4la.Name))or
not _G.Settings.Main[(kkVhw[1431])]==(kkVhw[1432]);
UseSkill=(((0x1-0x1)==0x2));
Skillaimbot=((not(0x0==0x0)));
end
elseif(game:GetService((kkVhw[1433]))):FindFirstChild((kkVhw[1434]))then
TweenPlayer(Dn4la.HumanoidRootPart.CFrame*Pos);
end
end
end
end);
elseif _G.Settings.Main[(kkVhw[1435])]and _G.Settings.Main[(kkVhw[1436])]==(kkVhw[1437])then
pcall(function()
for raSCk,VxKol in pairs(game.Workspace.Enemies:GetChildren())do
if VxKol.Name and VxKol:FindFirstChild((kkVhw[1438]))and VxKol:FindFirstChild((kkVhw[1439]))then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(VxKol:FindFirstChild((kkVhw[1440]))).Position).Magnitude<=((2000+0x23e)-0x23e)then
repeat
(game:GetService((kkVhw[1441]))).Heartbeat:wait();
if VxKol.Humanoid.Health<=VxKol.Humanoid.MaxHealth*_G.Settings.Setting[(kkVhw[1442])]/
(0x898//0x16)then
EquipWeapon((game:GetService((kkVhw[1443]))).LocalPlayer.Data.DevilFruit.Value);
TweenPlayer(VxKol.HumanoidRootPart.CFrame*CFrame.new((0xd4-0xd4),(0x36b//0x23),(0x0-0x0))*
CFrame.Angles(math.rad((-(0x2d0-0x276))),((0+0x368)-0x368),(0x0-0x0)));
Skillaimbot=(((2-1)==0x1));
UseSkill=((1<2));
else
Skillaimbot=(((0x1-0x1)==0x2));
UseSkill=(((0x1-0x1)==0x2));
EquipWeapon(_G.Settings.Main[(kkVhw[1444])]);
NormalAttack();
TweenPlayer(VxKol.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
VxKol.HumanoidRootPart.Size=Vector3 .new((0x69-0x68),(0x124-0x123),(0x11e-0x11d));
VxKol.HumanoidRootPart.Transparency=(0x1f5-0x1f4);
VxKol.Humanoid.JumpPower=(0xdb-0xdb);
VxKol.Humanoid.WalkSpeed=(0x79-0x79);
PosMon=VxKol.HumanoidRootPart.CFrame;
MonFarm=VxKol.Name;
AimBotSkillPosition=VxKol.HumanoidRootPart.Position;
until not _G.Settings.Main[(kkVhw[1445])]or(not VxKol.Parent)or VxKol.Humanoid.Health==
(0x1da-0x1da)or not _G.Settings.Main[(kkVhw[1446])]==(kkVhw[1447]);
UseSkill=((not(0x0==0x0)));
Skillaimbot=((2<1));
end
end
end
end);
elseif _G.Settings.Main[(kkVhw[1448])]and _G.Settings.Main[(kkVhw[1449])]==(kkVhw[1450])then
if(game:GetService((kkVhw[1451]))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1-0x1)==0x2))then
CheckBossQuest();
TweenPlayer(CFrameQBoss);
if(CFrameQBoss.Position-(game:GetService((kkVhw[1452]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x2*0x2+0x1)then
(game:GetService((kkVhw[1453]))).Remotes.CommF_:InvokeServer((kkVhw[1454]),NameQuestBoss,
QuestLvBoss);
end
elseif(game:GetService((kkVhw[1455]))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((2-1)==0x1))then
pcall(function()
CheckBossQuest();
if(game:GetService((kkVhw[1456]))).Enemies:FindFirstChild(SelectBoss)then
for pewx,_wu655 in pairs((game:GetService((kkVhw[1457]))).Enemies:GetChildren())do
if _wu655 .Name==selectBoss and _wu655:FindFirstChild((kkVhw[1458]))and
_wu655:FindFirstChild((kkVhw[1459]))then
repeat
(game:GetService((kkVhw[1460]))).Heartbeat:wait();
if _wu655 .Humanoid.Health<=_wu655 .Humanoid.MaxHealth*_G.Settings.Setting[(kkVhw[1461])]/
(0x30*0x2+0x4)then
EquipWeapon((game:GetService((kkVhw[1462]))).LocalPlayer.Data.DevilFruit.Value);
TweenPlayer(_wu655 .HumanoidRootPart.CFrame*CFrame.new(((0+0x342)-0x342),(0x18e-0x175),(0x11c-0x11c))*
CFrame.Angles(math.rad((-(0x23*0x2+0x14))),(0x4d-0x4d),((0+0x2b0)-0x2b0)));
Skillaimbot=(((0x1+0x0)==0x1));
UseSkill=(((0x1+0x0)==0x1));
else
EquipWeapon(_G.Settings.Main[(kkVhw[1463])]);
UseSkill=(((0x1-0x1)==0x2));
Skillaimbot=((not(0x0==0x0)));
NormalAttack();
TweenPlayer(_wu655 .HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
_wu655 .HumanoidRootPart.Size=Vector3 .new((0x96-0x95),(0x33b-0x33a),(0x18-0x17));
_wu655 .HumanoidRootPart.Transparency=(0xca-0xc9);
_wu655 .Humanoid.JumpPower=(0x2e1-0x2e1);
_wu655 .Humanoid.WalkSpeed=(0x0-0x0);
PosMon=_wu655 .HumanoidRootPart.CFrame;
MonFarm=_wu655 .Name;
AimBotSkillPosition=_wu655 .HumanoidRootPart.Position;
until not _G.Settings.Main[(kkVhw[1464])]or
not _G.Settings.Main[(kkVhw[1465])]==(kkVhw[1466])or(not _wu655 .Parent)or
_wu655 .Humanoid.Health==(0xf7-0xf7)or game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible==
(((1+1)==0x1))or(not(game:GetService((kkVhw[1467]))).Enemies:FindFirstChild(_wu655 .Name));
UseSkill=((2<1));
Skillaimbot=((not(0x0==0x0)));
end
end
else
UseSkill=((0x0==0x1));
Skillaimbot=(((0x1-0x1)==0x2));
end
end);
end
end
end
end);
if((waqrR(57,3038,3)%58)>=0x3a)then end
spawn(function()
while task.wait((0.2+0x0))do
if _G.Settings.Main[(kkVhw[1468])]and _G.Settings.Main[(kkVhw[1469])]==(kkVhw[1470])then
pcall(function()
CheckQuest();
if not string.find((game:GetService((kkVhw[1471]))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService((kkVhw[1472]))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((0x1-0x1)==0x2))then
(game:GetService((kkVhw[1473]))).Remotes.CommF_:InvokeServer((kkVhw[1474]));
TweenPlayer(CFrameQuest);
if(CFrameQuest.Position-
(game:GetService((kkVhw[1475]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x4b-0x46)then
(game:GetService((kkVhw[1476]))).Remotes.CommF_:InvokeServer((kkVhw[1477]),NameQuest,
LevelQuest);
end
elseif string.find((game:GetService((kkVhw[1478]))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text,NameMon)or
(game:GetService((kkVhw[1479]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((not(0x1==0x0)))then
if game.Workspace.Enemies:FindFirstChild(Mon)then
for CIor,W0FRI in pairs((game:GetService((kkVhw[1480]))).Enemies:GetChildren())do
if W0FRI:FindFirstChild((kkVhw[1481]))and W0FRI:FindFirstChild((kkVhw[1482]))then
if W0FRI.Name==Mon then
repeat
(game:GetService((kkVhw[1483]))).Heartbeat:wait();
if W0FRI.Humanoid.Health<=W0FRI.Humanoid.MaxHealth*
_G.Settings.Setting[(kkVhw[1484])]/(0x3a8-0x344)then
EquipWeapon(SelectWeaponGun);
local BfxO=
(game:GetService((kkVhw[1485]))).LocalPlayer.Character.HumanoidRootPart
.CFrame*CFrame.new(((0+0x2b0)-0x2b0),(-(0xc3//0xd)),(0x2d0-0x2d0));
((game:GetService((kkVhw[1486]))).LocalPlayer.Character.Humanoid:FindFirstChild(
"")):InvokeServer((kkVhw[1487]),Vector3 .new(BfxO.Position));
TweenPlayer(W0FRI.HumanoidRootPart.CFrame*CFrame.new((0x25b-0x25b),((25+0x1f0)-0x1f0),(0x0-0x0))*
CFrame.Angles(math.rad((-(0xa8c//0x1e))),(0xa6-0xa6),(0xe7-0xe7)));
UseGunSkill=(((2-1)==0x1));
Skillaimbot=((0x0==0x0));
else
UseGunSkill=((0x0==0x1));
Skillaimbot=(((1+1)==0x1));
EquipWeapon(_G.Settings.Main[(kkVhw[1488])]);
TweenPlayer(W0FRI.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
W0FRI.HumanoidRootPart.Size=Vector3 .new((0x1f-0x1e),((1+0x17c)-0x17c),(0x272-0x271));
W0FRI.HumanoidRootPart.Transparency=(0x255-0x254);
W0FRI.Humanoid.JumpPower=(0x13-0x13);
W0FRI.Humanoid.WalkSpeed=((0+0x304)-0x304);
NormalAttack();
PosMon=W0FRI.HumanoidRootPart.CFrame;
MonFarm=W0FRI.Name;
AimBotSkillPosition=W0FRI.HumanoidRootPart.Position;
until not _G.Settings.Main[(kkVhw[1489])]or(not W0FRI.Parent)or
W0FRI.Humanoid.Health<=(0x0-0x0)or
(game:GetService((kkVhw[1490]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x1))or
(not(game:GetService((kkVhw[1491]))).Enemies:FindFirstChild(W0FRI.Name))or
not _G.Settings.Main[(kkVhw[1492])]==(kkVhw[1493]);
UseGunSkill=((not(0x0==0x0)));
Skillaimbot=(((1+1)==0x1));
end
end
end
else
UseGunSkill=((not(0x0==0x0)));
Skillaimbot=((2<1));
TweenPlayer(CFrameMon);
end
end
end);
elseif _G.Settings.Main[(kkVhw[1494])]and _G.Settings.Main[(kkVhw[1495])]==(kkVhw[1496])then
pcall(function()
CheckQuest();
TweenPlayer(CFrameMon);
if game.Workspace.Enemies:FindFirstChild(Mon)then
for _vn7,xdJp5 in pairs(game.Workspace.Enemies:GetChildren())do
if xdJp5 .Name==Mon and xdJp5:FindFirstChild((kkVhw[1497]))and xdJp5:FindFirstChild((kkVhw[1498]))then
repeat
(game:GetService((kkVhw[1499]))).Heartbeat:wait();
if xdJp5 .Humanoid.Health<=xdJp5 .Humanoid.MaxHealth*_G.Settings.Setting[(kkVhw[1500])]/
(0x9*0x2+0x52)then
local YSRh=(game:GetService((kkVhw[1501]))).LocalPlayer.Character
.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(-(0x1c5-0x1b6)),(0x2a5-0x2a5));
((game:GetService((kkVhw[1502]))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
(kkVhw[1503]),Vector3 .new(YSRh.Position));
EquipWeapon(SelectWeaponGun);
TweenPlayer(xdJp5 .HumanoidRootPart.CFrame*CFrame.new((0x1c8-0x1c8),(0x7d-0x64),(0x0-0x0))*
CFrame.Angles(math.rad((-(0x3bd-0x363))),(0x265-0x265),(0x2b2-0x2b2)));
UseGunSkill=(((0x1+0x0)==0x1));
Skillaimbot=((1<2));
else
Skillaimbot=(((1+1)==0x1));
UseGunSkill=(((1+1)==0x1));
EquipWeapon(_G.Settings.Main[(kkVhw[1504])]);
TweenPlayer(xdJp5 .HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
xdJp5 .HumanoidRootPart.Size=Vector3 .new((0x153-0x152),(0x19b-0x19a),(0x24-0x23));
xdJp5 .HumanoidRootPart.Transparency=(0x1fe-0x1fd);
xdJp5 .Humanoid.JumpPower=(0xd7-0xd7);
xdJp5 .Humanoid.WalkSpeed=(0x24a-0x24a);
PosMon=xdJp5 .HumanoidRootPart.CFrame;
MonFarm=xdJp5 .Name;
NormalAttack();
AimBotSkillPosition=xdJp5 .HumanoidRootPart.Position;
until not _G.Settings.Main[(kkVhw[1505])]or(not xdJp5 .Parent)or xdJp5 .Humanoid.Health<=
((0+0x45)-0x45)or(not(game:GetService((kkVhw[1506]))).Enemies:FindFirstChild(xdJp5 .Name))or
not _G.Settings.Main[(kkVhw[1507])]==(kkVhw[1508]);
end
end
else
UseGunSkill=((2<1));
Skillaimbot=((not(0x0==0x0)));
UnEquipWeapon(_G.Settings.Main[(kkVhw[1509])]);
TweenPlayer(CFrameMon);
end
end);
elseif _G.Settings.Main[(kkVhw[1510])]and _G.Settings.Main[(kkVhw[1511])]==(kkVhw[1512])then
pcall(function()
TweenPlayer(QuestBonePos);
if(game:GetService((kkVhw[1513]))).Enemies:FindFirstChild((kkVhw[1514]))or
(game:GetService((kkVhw[1515]))).Enemies:FindFirstChild((kkVhw[1516]))or
(game:GetService((kkVhw[1517]))).Enemies:FindFirstChild((kkVhw[1518]))or
(game:GetService((kkVhw[1519]))).Enemies:FindFirstChild((kkVhw[1520]))then
for wkm,_j8jt in pairs((game:GetService((kkVhw[1521]))).Enemies:GetChildren())do
if _j8jt.Name==(kkVhw[1522])or _j8jt.Name==(kkVhw[1523])or _j8jt.Name==(kkVhw[1524])or
_j8jt.Name==(kkVhw[1525])then
if _j8jt:FindFirstChild((kkVhw[1526]))and _j8jt:FindFirstChild((kkVhw[1527]))and
_j8jt.Humanoid.Health>(0xd4-0xd4)then
repeat
(game:GetService((kkVhw[1528]))).Heartbeat:wait();
if _j8jt.Humanoid.Health<=_j8jt.Humanoid.MaxHealth*_G.Settings.Setting[(kkVhw[1529])]/
(0x179-0x115)then
EquipWeapon(SelectWeaponGun);
local _mWhWx=
(game:GetService((kkVhw[1530]))).LocalPlayer.Character.HumanoidRootPart.CFrame*
CFrame.new((0x3a-0x3a),(-((15+0x6b)-0x6b)),(0x209-0x209));
((game:GetService((kkVhw[1531]))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
(kkVhw[1532]),Vector3 .new(_mWhWx.Position));
UseGunSkill=(((0x1+0x0)==0x1));
Skillaimbot=((1<2));
TweenPlayer(_j8jt.HumanoidRootPart.CFrame*CFrame.new(((0+0x1c8)-0x1c8),(0xa*0x2+0x5),(0x254-0x254))*
CFrame.Angles(math.rad((-(0xa32//0x1d))),((0+0x2bd)-0x2bd),(0xfb-0xfb)));
else
UseGunSkill=(((1+1)==0x1));
Skillaimbot=(((1+1)==0x1));
EquipWeapon(_G.Settings.Main[(kkVhw[1533])]);
TweenPlayer(_j8jt.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
NormalAttack();
_j8jt.HumanoidRootPart.Size=Vector3 .new((0x328-0x327),(0x13-0x12),(0x16-0x15));
_j8jt.HumanoidRootPart.Transparency=(0x2ab-0x2aa);
_j8jt.Humanoid.JumpPower=(0x0-0x0);
_j8jt.Humanoid.WalkSpeed=(0x126-0x126);
PosMon=_j8jt.HumanoidRootPart.CFrame;
MonFarm=_j8jt.Name;
AimBotSkillPosition=_j8jt.HumanoidRootPart.Position;
until not _G.Settings.Main[(kkVhw[1534])]or
not _G.Settings.Main[(kkVhw[1535])]==(kkVhw[1536])or _j8jt.Humanoid.Health<=(0x0-0x0)or
(not _j8jt.Parent);
UseGunSkill=((0x0==0x1));
Skillaimbot=(((0x1-0x1)==0x2));
elseif(game:GetService((kkVhw[1537]))):FindFirstChild((kkVhw[1538]))then
TweenPlayer(_j8jt.HumanoidRootPart.CFrame*Pos);
end
end
end
end
end);
elseif _G.Settings.Main[(kkVhw[1539])]and _G.Settings.Main[(kkVhw[1540])]==(kkVhw[1541])then
pcall(function()
local EdR=CFrame.new(-(2091.911865234375*2/2),(70.00884246826172*2/2),-(12142.8359375*2/2));
TweenPlayer(EdR);
if(game:GetService((kkVhw[1542]))).Enemies:FindFirstChild((kkVhw[1543]))or
(game:GetService((kkVhw[1544]))).Enemies:FindFirstChild((kkVhw[1545]))or
(game:GetService((kkVhw[1546]))).Enemies:FindFirstChild((kkVhw[1547]))or
(game:GetService((kkVhw[1548]))).Enemies:FindFirstChild((kkVhw[1549]))then
for a2b,f4f5 in pairs((game:GetService((kkVhw[1550]))).Enemies:GetChildren())do
if f4f5 .Name==(kkVhw[1551])or f4f5 .Name==(kkVhw[1552])or f4f5 .Name==(kkVhw[1553])or f4f5 .Name==
(kkVhw[1554])then
if f4f5:FindFirstChild((kkVhw[1555]))and f4f5:FindFirstChild((kkVhw[1556]))and
f4f5 .Humanoid.Health>((0+0x8e)-0x8e)then
repeat
(game:GetService((kkVhw[1557]))).Heartbeat:wait();
if f4f5 .Humanoid.Health<=f4f5 .Humanoid.MaxHealth*_G.Settings.Setting[(kkVhw[1558])]/
(0x3*0x2+0x5e)then
EquipWeapon(SelectWeaponGun);
local bFF=
(game:GetService((kkVhw[1559]))).LocalPlayer.Character.HumanoidRootPart.CFrame*
CFrame.new((0x300-0x300),(-(0x5a-0x4b)),(0x86-0x86));
((game:GetService((kkVhw[1560]))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
(kkVhw[1561]),Vector3 .new(bFF.Position));
UseGunSkill=(((2-1)==0x1));
Skillaimbot=((not(0x1==0x0)));
TweenPlayer(f4f5 .HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),((25+0x22e)-0x22e),(0x0-0x0))*
CFrame.Angles(math.rad((-((90+0x25)-0x25))),(0x0-0x0),(0x73-0x73)));
else
UseGunSkill=((2<1));
Skillaimbot=(((1+1)==0x1));
EquipWeapon(_G.Settings.Main[(kkVhw[1562])]);
TweenPlayer(f4f5 .HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
NormalAttack();
f4f5 .HumanoidRootPart.Size=Vector3 .new((0x27-0x26),(0xa1-0xa0),(0x233-0x232));
f4f5 .HumanoidRootPart.Transparency=(0x20-0x1f);
f4f5 .Humanoid.JumpPower=((0+0x24e)-0x24e);
f4f5 .Humanoid.WalkSpeed=(0x1df-0x1df);
PosMon=f4f5 .HumanoidRootPart.CFrame;
MonFarm=f4f5 .Name;
AimBotSkillPosition=f4f5 .HumanoidRootPart.Position;
until not _G.Settings.Main[(kkVhw[1563])]or
not _G.Settings.Main[(kkVhw[1564])]==(kkVhw[1565])or f4f5 .Humanoid.Health<=(0x1f3-0x1f3)or
(not f4f5 .Parent);
UseGunSkill=((2<1));
Skillaimbot=((2<1));
elseif(game:GetService((kkVhw[1566]))):FindFirstChild((kkVhw[1567]))then
TweenPlayer(f4f5 .HumanoidRootPart.CFrame*Pos);
end
end
end
end
end);
elseif _G.Settings.Main[(kkVhw[1568])]and _G.Settings.Main[(kkVhw[1569])]==(kkVhw[1570])then
pcall(function()
for wFiGM,ZqWF in pairs(game.Workspace.Enemies:GetChildren())do
if ZqWF.Name and ZqWF:FindFirstChild((kkVhw[1571]))and ZqWF:FindFirstChild((kkVhw[1572]))then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(ZqWF:FindFirstChild((kkVhw[1573]))).Position).Magnitude<=(0x24e*0x2+0x334)then
repeat
(game:GetService((kkVhw[1574]))).Heartbeat:wait();
if ZqWF.Humanoid.Health<=ZqWF.Humanoid.MaxHealth*_G.Settings.Setting[(kkVhw[1575])]/
(0x3c2-0x35e)then
EquipWeapon(SelectWeaponGun);
local J3Xai=(game:GetService((kkVhw[1576]))).LocalPlayer.Character
.HumanoidRootPart.CFrame*CFrame.new((0x169-0x169),(-(0x12c-0x11d)),(0x33c-0x33c));
((game:GetService((kkVhw[1577]))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
(kkVhw[1578]),Vector3 .new(J3Xai.Position));
TweenPlayer(ZqWF.HumanoidRootPart.CFrame*CFrame.new((0x276-0x276),(0x7d-0x64),(0x2d5-0x2d5))*
CFrame.Angles(math.rad((-(0x924//0x1a))),(0x209-0x209),(0x1f-0x1f)));
UseGunSkill=(((2-1)==0x1));
Skillaimbot=(((0x1+0x0)==0x1));
else
UseGunSkill=(((1+1)==0x1));
Skillaimbot=((2<1));
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[1579])]);
TweenPlayer(ZqWF.HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
ZqWF.HumanoidRootPart.Size=Vector3 .new((0x1c1-0x1c0),(0x352-0x351),(0x293-0x292));
ZqWF.HumanoidRootPart.Transparency=(0x27-0x26);
ZqWF.Humanoid.JumpPower=(0x220-0x220);
ZqWF.Humanoid.WalkSpeed=(0x0-0x0);
PosMon=ZqWF.HumanoidRootPart.CFrame;
MonFarm=ZqWF.Name;
NormalAttack();
AimBotSkillPosition=ZqWF.HumanoidRootPart.Position;
until not _G.Settings.Main[(kkVhw[1580])]or(not ZqWF.Parent)or ZqWF.Humanoid.Health<=
(0x296-0x296)or not _G.Settings.Main[(kkVhw[1581])]==(kkVhw[1582]);
UseGunSkill=((2<1));
Skillaimbot=((not(0x0==0x0)));
end
end
end
end);
elseif _G.Settings.Main[(kkVhw[1583])]and _G.Settings.Main[(kkVhw[1584])]==(kkVhw[1585])then
if(game:GetService((kkVhw[1586]))).LocalPlayer.PlayerGui.Main.Quest.Visible==(((1+1)==0x1))then
CheckBossQuest();
TweenPlayer(CFrameQBoss);
if(CFrameQBoss.Position-(game:GetService((kkVhw[1587]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x248-0x243)then
(game:GetService((kkVhw[1588]))).Remotes.CommF_:InvokeServer((kkVhw[1589]),NameQuestBoss,
QuestLvBoss);
end
elseif(game:GetService((kkVhw[1590]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((0x0==0x0))then
pcall(function()
CheckBossQuest();
if(game:GetService((kkVhw[1591]))).Enemies:FindFirstChild(SelectBoss)then
for D0IR,vo6 in pairs((game:GetService((kkVhw[1592]))).Enemies:GetChildren())do
if vo6 .Name==selectBoss and vo6:FindFirstChild((kkVhw[1593]))and
vo6:FindFirstChild((kkVhw[1594]))then
repeat
(game:GetService((kkVhw[1595]))).Heartbeat:wait();
if vo6 .Humanoid.Health<=vo6 .Humanoid.MaxHealth*_G.Settings.Setting[(kkVhw[1596])]/
((100+0x2b5)-0x2b5)then
EquipWeapon(SelectWeaponGun);
local b208h=
(game:GetService((kkVhw[1597]))).LocalPlayer.Character.HumanoidRootPart.CFrame*
CFrame.new((0xf4-0xf4),(-(0x2e7-0x2d8)),(0x0-0x0));
((game:GetService((kkVhw[1598]))).LocalPlayer.Character.Humanoid:FindFirstChild("")):InvokeServer(
(kkVhw[1599]),Vector3 .new(b208h.Position));
TweenPlayer(vo6 .HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(0x352-0x339),(0x287-0x287))*
CFrame.Angles(math.rad((-(0xd*0x2+0x40))),(0x2e-0x2e),(0xcf-0xcf)));
UseGunSkill=(((0x1+0x0)==0x1));
Skillaimbot=(((0x1+0x0)==0x1));
else
UseGunSkill=(((0x1-0x1)==0x2));
Skillaimbot=((2<1));
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[1600])]);
TweenPlayer(vo6 .HumanoidRootPart.CFrame*Pos);
end
AutoHaki();
vo6 .HumanoidRootPart.Size=Vector3 .new((0x34-0x33),(0x21e-0x21d),(0x34b-0x34a));
vo6 .HumanoidRootPart.Transparency=(0x2a8-0x2a7);
vo6 .Humanoid.JumpPower=(0x235-0x235);
vo6 .Humanoid.WalkSpeed=(0x117-0x117);
PosMon=vo6 .HumanoidRootPart.CFrame;
MonFarm=vo6 .Name;
NormalAttack();
AimBotSkillPosition=vo6 .HumanoidRootPart.Position;
until not _G.Settings.Main[(kkVhw[1601])]or
not _G.Settings.Main[(kkVhw[1602])]==(kkVhw[1603])or(not vo6 .Parent)or
vo6 .Humanoid.Health<=(0x169-0x169)or game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible==
(((0x1-0x1)==0x2))or(not(game:GetService((kkVhw[1604]))).Enemies:FindFirstChild(vo6 .Name));
Skillaimbot=((not(0x0==0x0)));
end
end
else
UseGunSkill=(((1+1)==0x1));
Skillaimbot=((0x0==0x1));
TweenPlayer(((game:GetService((kkVhw[1605]))):FindFirstChild(SelectBoss)).HumanoidRootPart
.CFrame*Pos);
end
end);
end
end
end
end);
TyrantOfTheSkiesSection=r9az.MainTab:Section({
Title=(kkVhw[1606]),
TextXAlignment=(kkVhw[1607])
});
AutoSummonTyrantOfTheSkiesToggle=r9az.MainTab:Toggle({
Title=(kkVhw[1608]),
Desc=(kkVhw[1609]),
Default=((not(0x0==0x0))),
Callback=function(_VftT)
_G.Settings.Main[(kkVhw[1610])]=_VftT;
StopTween(_G.Settings.Main[(kkVhw[1611])]);
end
});
if DYBX5(0)~=1598147304 then error(0x4b99) end
function checkEagleEye()
if(((waqrR(3384,1476,1)%92)==0x10))then end
local HX3=(game:GetService((kkVhw[1612]))).Map.TikiOutpost.IslandModel;
if DYBX5(1)~=2396788249 then error(0xcf95) end
local cM9={
Eye1=(((1+1)==0x1)),
Eye2=(((0x1-0x1)==0x2)),
Eye3=((0x0==0x1)),
Eye4=(((0x1-0x1)==0x2))
};
if DYBX5(2)~=3888998384 then error(0xf808) end
for _S1B7,Ahmb in ipairs(HX3:GetChildren())do
if string.match(Ahmb.Name,(kkVhw[1613]))and cM9[Ahmb.Name]~=nil then
if tonumber(Ahmb.Transparency)==(0x182-0x182)then
cM9[Ahmb.Name]=((not(0x1==0x0)));
end
end
end
if(((waqrR(1313,3685,2)%90)==0x6))then end
for wqVu,_aMA in pairs(cM9)do
if not _aMA then
return((2<1));
end
end
return((0x0==0x0));
end
function AttackGucci()
if((waqrR(2169,3863,1)%97)>=0x61)then end
for _IqNh,pYu in pairs((game:GetService((kkVhw[1614]))).Map.TikiOutpost.IslandModel:GetChildren())do
if pYu:FindFirstChild((kkVhw[1615]))then
for _EmoG,EI6GO in pairs(pYu.EagleBossArena:GetChildren())do
if EI6GO.Name==(kkVhw[1616])then
TweenPlayer(CFrame.new(EI6GO.WorldPivot.Position));
useAllSkill();
end
end
end
end
end
if(((waqrR(2838,3547,6)%21)==0xa))then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Main[(kkVhw[1617])]then
pcall(function()
if not(game:GetService((kkVhw[1618]))).Enemies:FindFirstChild((kkVhw[1619]))then
if not checkEagleEye()then
for _Isg,DlJSJ in pairs((game:GetService((kkVhw[1620]))).Enemies:GetChildren())do
if DlJSJ.Name==(kkVhw[1621])or DlJSJ.Name==(kkVhw[1622])or DlJSJ.Name==(kkVhw[1623])or
DlJSJ.Name==(kkVhw[1624])then
if DlJSJ.Humanoid and DlJSJ.Humanoid.Health>(0xc0-0xc0)then
repeat
wait();
EquipWeapon(_G.Settings.Main[(kkVhw[1625])]);
TweenPlayer(DlJSJ.HumanoidRootPart.CFrame*Pos);
Attack();
AutoHaki();
DlJSJ.Humanoid.JumpPower=(0x15e-0x15e);
DlJSJ.Humanoid.WalkSpeed=((0+0x150)-0x150);
PosMon=DlJSJ.HumanoidRootPart.CFrame;
MonFarm=DlJSJ.Name;
until not DlJSJ.Parent or DlJSJ.Humanoid.Health<=(0x1f0-0x1f0)or checkEagleEye()or
(not _G.Settings.Main[(kkVhw[1626])]);
end
end
end
else
repeat
wait()
AttackGucci();
until(game:GetService((kkVhw[1627]))).Enemies:FindFirstChild((kkVhw[1628]))or
(not _G.Settings.Main[(kkVhw[1629])]);
end
end
end);
end
end
end);
if DYBX5(3)~=4255686991 then error(0x50ef) end
AutoKillTyrantOfTheSkiesToggle=r9az.MainTab:Toggle({
Title=(kkVhw[1630]),
Desc=(kkVhw[1631]),
Default=((not(0x0==0x0))),
Callback=function(Dz3)
_G.Settings.Main[(kkVhw[1632])]=Dz3;
StopTween(_G.Settings.Main[(kkVhw[1633])]);
end
});
if DYBX5(0)~=1598147304 then error(0xb4dd) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Main[(kkVhw[1634])]then
pcall(function()
if(game:GetService((kkVhw[1635]))).Enemies:FindFirstChild((kkVhw[1636]))then
for _zYWh,JLglb in pairs((game:GetService((kkVhw[1637]))).Enemies:GetChildren())do
if JLglb.Name==(kkVhw[1638])then
repeat
wait();
EquipWeapon(_G.Settings.Main[(kkVhw[1639])]);
TweenPlayer(JLglb.HumanoidRootPart.CFrame*Pos);
Attack();
AutoHaki();
JLglb.Humanoid.JumpPower=(0x16f-0x16f);
JLglb.Humanoid.WalkSpeed=(0x2cf-0x2cf);
until not JLglb.parent or
(not(game:GetService((kkVhw[1640]))).Enemies:FindFirstChild((kkVhw[1641])))or
(not _G.Settings.Main[(kkVhw[1642])]);
end
end
end
end);
end
end
end);
MonFarmSection=r9az.MainTab:Section({
Title=(kkVhw[1643]),
TextXAlignment=(kkVhw[1644])
});
if DYBX5(1)~=2396788249 then error(0xbde3) end
if World1 then
tableMon={(kkVhw[1645]),(kkVhw[1646]),(kkVhw[1647]),(kkVhw[1648]),(kkVhw[1649]),(kkVhw[1650]),(kkVhw[1651]),(kkVhw[1652]),
(kkVhw[1653]),(kkVhw[1654]),(kkVhw[1655]),(kkVhw[1656]),(kkVhw[1657]),(kkVhw[1658]),
(kkVhw[1659]),(kkVhw[1660]),(kkVhw[1661]),(kkVhw[1662]),(kkVhw[1663]),(kkVhw[1664]),
(kkVhw[1665]),(kkVhw[1666]),(kkVhw[1667]),(kkVhw[1668])};
elseif World2 then
tableMon={(kkVhw[1669]),(kkVhw[1670]),(kkVhw[1671]),(kkVhw[1672]),(kkVhw[1673]),(kkVhw[1674]),(kkVhw[1675]),
(kkVhw[1676]),(kkVhw[1677]),(kkVhw[1678]),(kkVhw[1679]),(kkVhw[1680]),(kkVhw[1681]),
(kkVhw[1682]),(kkVhw[1683]),(kkVhw[1684]),(kkVhw[1685]),(kkVhw[1686]),(kkVhw[1687]),
(kkVhw[1688]),(kkVhw[1689]),(kkVhw[1690])};
elseif World3 then
tableMon={(kkVhw[1691]),(kkVhw[1692]),(kkVhw[1693]),(kkVhw[1694]),(kkVhw[1695]),
(kkVhw[1696]),(kkVhw[1697]),(kkVhw[1698]),(kkVhw[1699]),(kkVhw[1700]),
(kkVhw[1701]),(kkVhw[1702]),(kkVhw[1703]),(kkVhw[1704]),(kkVhw[1705]),
(kkVhw[1706]),(kkVhw[1707]),(kkVhw[1708]),(kkVhw[1709]),(kkVhw[1710]),
(kkVhw[1711]),(kkVhw[1712]),(kkVhw[1713]),(kkVhw[1714]),(kkVhw[1715]),(kkVhw[1716]),
(kkVhw[1717]),(kkVhw[1718]),(kkVhw[1719]),(kkVhw[1720]),(kkVhw[1721]),(kkVhw[1722]),
(kkVhw[1723]),(kkVhw[1724]),(kkVhw[1725])};
end
ChooseMonDropdown=r9az.MainTab:Dropdown({
Title=(kkVhw[1726]),
Values=tableMon,
Value=_G.Settings.Main[(kkVhw[1727])],
Callback=function(_VPea)
_G.Settings.Main[(kkVhw[1728])]=_VPea;
(getgenv()).SaveSetting();
end
});
if(((waqrR(2037,3286,3)%60)==0x1e))then end
AutoMonFarmToggle=r9az.MainTab:Toggle({
Title=(kkVhw[1729]),
Value=_G.Settings.Main[(kkVhw[1730])],
Callback=function(xOa)
_G.Settings.Main[(kkVhw[1731])]=xOa;
StopTween(_G.Settings.Main[(kkVhw[1732])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Main[(kkVhw[1733])]then
pcall(function()
if(game:GetService((kkVhw[1734]))).Enemies:FindFirstChild(_G.Settings.Main[(kkVhw[1735])])then
for _vTAi,SWB0 in pairs((game:GetService((kkVhw[1736]))).Enemies:GetChildren())do
if SWB0 .Name==_G.Settings.Main[(kkVhw[1737])]then
if SWB0:FindFirstChild((kkVhw[1738]))and SWB0:FindFirstChild((kkVhw[1739]))and
SWB0 .Humanoid.Health>(0x2a-0x2a)then
repeat
(game:GetService((kkVhw[1740]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[1741])]);
SWB0 .Humanoid.WalkSpeed=(0x0-0x0);
PosMon=SWB0 .HumanoidRootPart.CFrame;
MonFarm=SWB0 .Name;
SWB0 .HumanoidRootPart.Size=Vector3 .new((0x72-0x71),(0x181-0x180),(0x14-0x13));
TweenPlayer(SWB0 .HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Main[(kkVhw[1742])]or(not SWB0 .Parent)or SWB0 .Humanoid.Health<=(0xc2-0xc2);
end
end
end
end
end);
end
end
end);
BossSection=r9az.MainTab:Section({
Title=(kkVhw[1743]),
TextXAlignment=(kkVhw[1744])
});
BossStatusParagraph=r9az.MainTab:Paragraph({
Title=(kkVhw[1745]),
Desc=(kkVhw[1746])
});
if(((waqrR(3124,1712,5)%13)==0x6))then end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if(game:GetService((kkVhw[1747]))):FindFirstChild(_G.Settings.Main[(kkVhw[1748])])or
(game:GetService((kkVhw[1749]))).Enemies:FindFirstChild(_G.Settings.Main[(kkVhw[1750])])then
BossStatusParagraph:SetDesc((kkVhw[1751]));
else
BossStatusParagraph:SetDesc((kkVhw[1752]));
end
end);
end
end);
if(((waqrR(568,2028,6)%72)==0x1e))then end
if World1 then
tableBoss={(kkVhw[1753]),(kkVhw[1754]),(kkVhw[1755]),(kkVhw[1756]),(kkVhw[1757]),(kkVhw[1758]),(kkVhw[1759]),(kkVhw[1760]),
(kkVhw[1761]),(kkVhw[1762]),(kkVhw[1763]),(kkVhw[1764]),(kkVhw[1765]),(kkVhw[1766])};
elseif World2 then
tableBoss={(kkVhw[1767]),(kkVhw[1768]),(kkVhw[1769]),(kkVhw[1770]),(kkVhw[1771]),(kkVhw[1772]),(kkVhw[1773]),(kkVhw[1774]),
(kkVhw[1775]),(kkVhw[1776])};
elseif World3 then
tableBoss={(kkVhw[1777]),(kkVhw[1778]),(kkVhw[1779]),(kkVhw[1780]),(kkVhw[1781]),
(kkVhw[1782]),(kkVhw[1783]),(kkVhw[1784]),(kkVhw[1785])};
end
ChooseBossDropdown=r9az.MainTab:Dropdown({
Title=(kkVhw[1786]),
Values=tableBoss,
Value=_G.Settings.Main[(kkVhw[1787])],
Callback=function(_kdPAs)
_G.Settings.Main[(kkVhw[1788])]=_kdPAs;
(getgenv()).SaveSetting();
end
});
AutoFarmBossToggle=r9az.MainTab:Toggle({
Title=(kkVhw[1789]),
Desc=(kkVhw[1790]),
Value=_G.Settings.Main[(kkVhw[1791])],
Callback=function(jpuCG)
_G.Settings.Main[(kkVhw[1792])]=jpuCG;
StopTween(_G.Settings.Main[(kkVhw[1793])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(4074,1755,5)%29)==0x7))then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Main[(kkVhw[1794])]then
pcall(function()
if(game:GetService((kkVhw[1795]))).Enemies:FindFirstChild(_G.Settings.Main[(kkVhw[1796])])then
for X75Xv,Z0uzc in pairs((game:GetService((kkVhw[1797]))).Enemies:GetChildren())do
if Z0uzc.Name==_G.Settings.Main[(kkVhw[1798])]then
if Z0uzc:FindFirstChild((kkVhw[1799]))and Z0uzc:FindFirstChild((kkVhw[1800]))and
Z0uzc.Humanoid.Health>(0x1cd-0x1cd)then
repeat
(game:GetService((kkVhw[1801]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[1802])]);
Z0uzc.Humanoid.WalkSpeed=((0+0x363)-0x363);
Z0uzc.HumanoidRootPart.Size=Vector3 .new(((1+0x145)-0x145),(0x13f-0x13e),(0x19e-0x19d));
TweenPlayer(Z0uzc.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Main[(kkVhw[1803])]or(not Z0uzc.Parent)or Z0uzc.Humanoid.Health<=(0x32a-0x32a);
end
end
end
elseif(game:GetService((kkVhw[1804]))):FindFirstChild(_G.Settings.Main[(kkVhw[1805])])then
TweenPlayer(
((game:GetService((kkVhw[1806]))):FindFirstChild(_G.Settings.Main[(kkVhw[1807])])).HumanoidRootPart
.CFrame*CFrame.new((0x327-0x322),(0x346-0x33c),((2+0x380)-0x380)));
end
end);
end
end
end);
AutoFarmAllBossToggle=r9az.MainTab:Toggle({
Title=(kkVhw[1808]),
Value=_G.Settings.Main[(kkVhw[1809])],
Callback=function(fFR9A)
_G.Settings.Main[(kkVhw[1810])]=fFR9A;
StopTween(_G.Settings.Main[(kkVhw[1811])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Main[(kkVhw[1812])]then
pcall(function()
for fyb0h,_f0V in pairs(tableBoss)do
if(game:GetService((kkVhw[1813]))).Enemies:FindFirstChild(_f0V)then
for _lxZO,_ZFrCD in pairs((game:GetService((kkVhw[1814]))).Enemies:GetChildren())do
if _ZFrCD.Name==_f0V then
if _ZFrCD:FindFirstChild((kkVhw[1815]))and _ZFrCD:FindFirstChild((kkVhw[1816]))and
_ZFrCD.Humanoid.Health>((0+0x21d)-0x21d)then
repeat
(game:GetService((kkVhw[1817]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[1818])]);
_ZFrCD.Humanoid.WalkSpeed=(0xbc-0xbc);
_ZFrCD.HumanoidRootPart.Size=Vector3 .new((0x80-0x7f),(0x310-0x30f),(0x22c-0x22b));
TweenPlayer(_ZFrCD.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Main[(kkVhw[1819])]or(not _ZFrCD.Parent)or
_ZFrCD.Humanoid.Health<=(0x1e2-0x1e2);
end
end
end
elseif(game:GetService((kkVhw[1820]))):FindFirstChild(_f0V)then
TweenPlayer(((game:GetService((kkVhw[1821]))):FindFirstChild(_f0V)).HumanoidRootPart
.CFrame*CFrame.new((0x96//0x1e),(0x10e//0x1b),(0x19d-0x19b)));
end
end
end);
end
end
end);
if DYBX5(2)~=3888998384 then error(0x95d6) end
EliteHunterSection=r9az.OthersTab:Section({
Title=(kkVhw[1822]),
TextXAlignment=(kkVhw[1823])
});
if DYBX5(3)~=4255686991 then error(0x59a7) end
EliteHunterParagraph=r9az.OthersTab:Paragraph({
Title=(kkVhw[1824]),
Desc=(kkVhw[1825])
});
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if(game:GetService((kkVhw[1826]))):FindFirstChild((kkVhw[1827]))or
(game:GetService((kkVhw[1828]))):FindFirstChild((kkVhw[1829]))or
(game:GetService((kkVhw[1830]))):FindFirstChild((kkVhw[1831]))or
(game:GetService((kkVhw[1832]))).Enemies:FindFirstChild((kkVhw[1833]))or
(game:GetService((kkVhw[1834]))).Enemies:FindFirstChild((kkVhw[1835]))or
(game:GetService((kkVhw[1836]))).Enemies:FindFirstChild((kkVhw[1837]))then
EliteHunterParagraph:SetDesc((kkVhw[1838]));
else
EliteHunterParagraph:SetDesc((kkVhw[1839]));
end
end);
end
end);
if DYBX5(0)~=1598147304 then error(0x7975) end
EliteHunterProgressParagraph=r9az.OthersTab:Paragraph({
Title=(kkVhw[1840]),
Desc=(kkVhw[1841])
});
spawn(function()
while wait()do
pcall(function()
if World1 or World2 then
EliteHunterProgressParagraph:SetDesc((kkVhw[1842]));
elseif World3 then
EliteHunterProgressParagraph:SetDesc((game:GetService((kkVhw[1843]))).Remotes.CommF_:InvokeServer(
(kkVhw[1844]),(kkVhw[1845])));
end
end);
end
end);
if DYBX5(1)~=2396788249 then error(0xa4de) end
AutoEliteHunterToggle=r9az.OthersTab:Toggle({
Title=(kkVhw[1846]),
Desc=(kkVhw[1847]),
Value=_G.Settings.Farm[(kkVhw[1848])],
Callback=function(Nbl)
_G.Settings.Farm[(kkVhw[1849])]=Nbl;
StopTween(_G.Settings.Farm[(kkVhw[1850])]);
(getgenv()).SaveSetting();
end
});
if((waqrR(2098,4013,2)%57)>=0x39)then end
AutoEliteHunterHopToggle=r9az.OthersTab:Toggle({
Title=(kkVhw[1851]),
Desc=(kkVhw[1852]),
Value=_G.Settings.Farm[(kkVhw[1853])],
Callback=function(ekk)
_G.Settings.Farm[(kkVhw[1854])]=ekk;
StopTween(_G.Settings.Farm[(kkVhw[1855])]);
(getgenv()).SaveSetting();
end
});
if((waqrR(548,1711,3)%70)>=0x46)then end
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Farm[(kkVhw[1856])]and World3 then
pcall(function()
local Xl9j7=(game:GetService((kkVhw[1857]))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text;
if(game:GetService((kkVhw[1858]))).Enemies:FindFirstChild((kkVhw[1859]))or
(game:GetService((kkVhw[1860]))).Enemies:FindFirstChild((kkVhw[1861]))or
(game:GetService((kkVhw[1862]))).Enemies:FindFirstChild((kkVhw[1863]))then
if(game:GetService((kkVhw[1864]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((2<1))then
TweenPlayer(CFrame.new(-(5418.892578125*2/2),(313.74130249023+0x0),-(2826.2260742188+0x0)));
if(Vector3 .new((-(5418.892578125*1.0)),(313.74130249023*2/2),(-(2826.2260742188*2/2)))-
(game:GetService((kkVhw[1865]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x360-0x35d)then
(game:GetService((kkVhw[1866]))).Remotes.CommF_:InvokeServer((kkVhw[1867]));
end
elseif(game:GetService((kkVhw[1868]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((1<2))then
if string.find(Xl9j7,(kkVhw[1869]))or string.find(Xl9j7,(kkVhw[1870]))or
string.find(Xl9j7,(kkVhw[1871]))then
if(game:GetService((kkVhw[1872]))).Enemies:FindFirstChild((kkVhw[1873]))or
(game:GetService((kkVhw[1874]))).Enemies:FindFirstChild((kkVhw[1875]))or
(game:GetService((kkVhw[1876]))).Enemies:FindFirstChild((kkVhw[1877]))then
for wNwhe,_MG22u in pairs((game:GetService((kkVhw[1878]))).Enemies:GetChildren())do
if _MG22u.Name==(kkVhw[1879])or _MG22u.Name==(kkVhw[1880])or _MG22u.Name==(kkVhw[1881])then
if _MG22u:FindFirstChild((kkVhw[1882]))and _MG22u:FindFirstChild((kkVhw[1883]))and
_MG22u.Humanoid.Health>(0x137-0x137)then
repeat
(game:GetService((kkVhw[1884]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[1885])]);
_MG22u.Humanoid.WalkSpeed=(0xa8-0xa8);
_MG22u.HumanoidRootPart.Size=Vector3 .new((0x33-0x32),(0xf4-0xf3),(0x1c-0x1b));
TweenPlayer(_MG22u.HumanoidRootPart.CFrame*Pos);
Attack();
until _G.Settings.Farm[(kkVhw[1886])]==(((1+1)==0x1))or _MG22u.Humanoid.Health<=
(0x252-0x252)or(not _MG22u.Parent);
end
end
end
end
end
end
end
end);
end
end
end);
if DYBX5(2)~=3888998384 then error(0xcbf3) end
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Farm[(kkVhw[1887])]and World3 then
pcall(function()
if _G.Settings.Farm[(kkVhw[1888])]then
if not(game:GetService((kkVhw[1889]))).Enemies:FindFirstChild((kkVhw[1890]))and
(not(game:GetService((kkVhw[1891]))).Enemies:FindFirstChild((kkVhw[1892])))and
(not(game:GetService((kkVhw[1893]))).Enemies:FindFirstChild((kkVhw[1894])))then
Hop();
end
end
end);
end
end
end);
if(((waqrR(3801,2950,3)%70)==0xf))then end
BoneFarmSection=r9az.OthersTab:Section({
Title=(kkVhw[1895]),
TextXAlignment=(kkVhw[1896])
});
if(((waqrR(1630,459,3)%77)==0x34))then end
local _f9uo={(kkVhw[1897]),(kkVhw[1898])};
BoneFarmMethodDropdown=r9az.OthersTab:Dropdown({
Title=(kkVhw[1899]),
Values=_f9uo,
Value=_G.Settings.Farm[(kkVhw[1900])],
Callback=function(IJwd)
_G.Settings.Farm[(kkVhw[1901])]=IJwd;
(getgenv()).SaveSetting();
end
});
if((waqrR(625,514,4)%19)>=0x13)then end
BoneCountParagraph=r9az.OthersTab:Paragraph({
Title=(kkVhw[1902]),
Desc=(kkVhw[1903])
});
if(((waqrR(2575,1181,2)%87)==0x50))then end
spawn(function()
while wait()do
pcall(function()
local XBcR=GetCountMaterials((kkVhw[1904]));
BoneCountParagraph:SetDesc(tostring(XBcR));
end);
end
end);
AutoFarmBoneToggle=r9az.OthersTab:Toggle({
Title=(kkVhw[1905]),
Desc=(kkVhw[1906]),
Value=_G.Settings.Farm[(kkVhw[1907])],
Callback=function(_Y3K)
_G.Settings.Farm[(kkVhw[1908])]=_Y3K;
StopTween(_G.Settings.Farm[(kkVhw[1909])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(3)~=4255686991 then error(0x9eb6) end
BonePos=CFrame.new(-(9506.234375*1.0),(172.130615234375*2/2),(6117.0771484375+0x0));
if DYBX5(0)~=1598147304 then error(0x8e23) end
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Farm[(kkVhw[1910])]==(kkVhw[1911])and _G.Settings.Farm[(kkVhw[1912])]and World3 then
pcall(function()
if(game:GetService((kkVhw[1913]))).Enemies:FindFirstChild((kkVhw[1914]))or
(game:GetService((kkVhw[1915]))).Enemies:FindFirstChild((kkVhw[1916]))or
(game:GetService((kkVhw[1917]))).Enemies:FindFirstChild((kkVhw[1918]))or
(game:GetService((kkVhw[1919]))).Enemies:FindFirstChild((kkVhw[1920]))then
for _YV9,z0u in pairs((game:GetService((kkVhw[1921]))).Enemies:GetChildren())do
if z0u.Name==(kkVhw[1922])or z0u.Name==(kkVhw[1923])or z0u.Name==(kkVhw[1924])or
z0u.Name==(kkVhw[1925])then
if z0u:FindFirstChild((kkVhw[1926]))and z0u:FindFirstChild((kkVhw[1927]))and
z0u.Humanoid.Health>((0+0x331)-0x331)then
repeat
(game:GetService((kkVhw[1928]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[1929])]);
z0u.Humanoid.WalkSpeed=((0+0x384)-0x384);
PosMon=z0u.HumanoidRootPart.CFrame;
MonFarm=z0u.Name;
TweenPlayer(z0u.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Farm[(kkVhw[1930])]or(not z0u.Parent)or z0u.Humanoid.Health<=(0x27a-0x27a);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[(kkVhw[1931])]);
TweenPlayer(CFrame.new(-(9506.234375+0x0),(172.130615234375*1.0),(6117.0771484375+0x0)));
end
end);
end
end
end);
BoneQuestPos=CFrame.new(-(9516.99316*2/2),(172.017181+0x0),(6078.46533*2/2),(0x12b-0x12b),(0x23f-0x23f),-(0x2a7-0x2a6),(0x225-0x225),((1+0x2f6)-0x2f6),(0xf4-0xf4),(0x25d-0x25c),(0x274-0x274),(0x19f-0x19f));
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[(kkVhw[1932])]==(kkVhw[1933])and _G.Settings.Farm[(kkVhw[1934])]and World3 then
pcall(function()
local VrH=(game:GetService((kkVhw[1935]))).LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle
.Title.Text;
if not string.find(VrH,(kkVhw[1936]))then
(game:GetService((kkVhw[1937]))).Remotes.CommF_:InvokeServer((kkVhw[1938]));
end
if(game:GetService((kkVhw[1939]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((2<1))then
TweenPlayer(BoneQuestPos);
if(BoneQuestPos.Position-
(game:GetService((kkVhw[1940]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x66-0x63)then
(game:GetService((kkVhw[1941]))).Remotes.CommF_:InvokeServer((kkVhw[1942]),
(kkVhw[1943]),(0x16-0x15));
end
elseif(game:GetService((kkVhw[1944]))).LocalPlayer.PlayerGui.Main.Quest.Visible==((1<2))then
if(game:GetService((kkVhw[1945]))).Enemies:FindFirstChild((kkVhw[1946]))or
(game:GetService((kkVhw[1947]))).Enemies:FindFirstChild((kkVhw[1948]))or
(game:GetService((kkVhw[1949]))).Enemies:FindFirstChild((kkVhw[1950]))or
(game:GetService((kkVhw[1951]))).Enemies:FindFirstChild((kkVhw[1952]))then
for IOfk,GXiL in pairs((game:GetService((kkVhw[1953]))).Enemies:GetChildren())do
if GXiL:FindFirstChild((kkVhw[1954]))and GXiL:FindFirstChild((kkVhw[1955]))and
GXiL.Humanoid.Health>(0x374-0x374)then
if GXiL.Name==(kkVhw[1956])or GXiL.Name==(kkVhw[1957])or GXiL.Name==(kkVhw[1958])or
GXiL.Name==(kkVhw[1959])then
if string.find((game:GetService((kkVhw[1960]))).LocalPlayer.PlayerGui.Main.Quest
.Container.QuestTitle.Title.Text,(kkVhw[1961]))then
repeat
(game:GetService((kkVhw[1962]))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[(kkVhw[1963])]);
AutoHaki();
PosMon=GXiL.HumanoidRootPart.CFrame;
MonFarm=GXiL.Name;
TweenPlayer(GXiL.HumanoidRootPart.CFrame*Pos);
GXiL.Humanoid.WalkSpeed=(0x1c2-0x1c2);
Attack();
until not _G.Settings.Farm[(kkVhw[1964])]or GXiL.Humanoid.Health<=(0x226-0x226)or
(not GXiL.Parent)or
(game:GetService((kkVhw[1965]))).LocalPlayer.PlayerGui.Main.Quest.Visible==
((not(0x0==0x0)));
end
end
end
end
end
end
end);
end
end
end);
if DYBX5(1)~=2396788249 then error(0xe82d) end
AutoRandomSurpriseToggle=r9az.OthersTab:Toggle({
Title=(kkVhw[1966]),
Desc=(kkVhw[1967]),
Value=_G.Settings.Farm[(kkVhw[1968])],
Callback=function(aSoyr)
_G.Settings.Farm[(kkVhw[1969])]=aSoyr;
StopTween(_G.Settings.Farm[(kkVhw[1970])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(2486,3023,1)%51)==0x1))then end
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[(kkVhw[1971])]then
(game:GetService((kkVhw[1972]))).Remotes.CommF_:InvokeServer((kkVhw[1973]),(kkVhw[1974]),(0x1b5-0x1b4),(0x26-0x25));
end
end
end);
end);
PirateRaidSection=r9az.OthersTab:Section({
Title=(kkVhw[1975]),
TextXAlignment=(kkVhw[1976])
});
AutoPirateRaidToggle=r9az.OthersTab:Toggle({
Title=(kkVhw[1977]),
Desc=(kkVhw[1978]),
Value=_G.Settings.Farm[(kkVhw[1979])],
Callback=function(l9Ig4)
_G.Settings.Farm[(kkVhw[1980])]=l9Ig4;
StopTween(_G.Settings.Farm[(kkVhw[1981])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(566,2472,6)%22)==0x15))then end
function getPirateRaidEnemies()
if DYBX5(2)~=3888998384 then error(0x4e78) end
local _Us4q=CFrame.new(-(5515.08301+0x0),(343.112762*2/2),-(3013.25171+0x0),(0.0679906458*1.0),(1.21971047e-8*1.0),
-(0.997685969+0x0),-(6.40159001e-8*2/2),(0x13-0x12),(7.86281706e-9*2/2),(0.997685969*2/2),(6.3333168e-8+0x0),(0.0679906458*1.0));
if(((waqrR(2802,159,1)%11)==0x2))then end
for wsi3,C8Cr in pairs(game.Workspace.Enemies:GetChildren())do
if C8Cr:FindFirstChild((kkVhw[1982]))and C8Cr:FindFirstChild((kkVhw[1983]))and C8Cr.Humanoid.Health>(0x2e-0x2e)then
local _pct3e=C8Cr.HumanoidRootPart.Position;
if(_Us4q.Position-_pct3e).Magnitude<=((2000+0x1e1)-0x1e1)then
if C8Cr then
return C8Cr;
else
return((not(0x0==0x0)));
end
end
end
end
end
if((waqrR(3374,2928,1)%73)>=0x49)then end
spawn(function()
while wait()do
if _G.Settings.Farm[(kkVhw[1984])]then
pcall(function()
for _krPd,EBu in pairs(game.Workspace.Enemies:GetChildren())do
if EBu:FindFirstChild((kkVhw[1985]))and EBu:FindFirstChild((kkVhw[1986]))and EBu.Humanoid.Health>(0x1ac-0x1ac)then
if EBu.Name then
if getPirateRaidEnemies()then
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-
(EBu:FindFirstChild((kkVhw[1987]))).Position).Magnitude<=(0x11940-0x11170)then
repeat
(game:GetService((kkVhw[1988]))).Heartbeat:wait();
Attack();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[1989])]);
TweenPlayer(EBu.HumanoidRootPart.CFrame*Pos);
EBu.HumanoidRootPart.Size=Vector3 .new(((1+0x1cf)-0x1cf),(0x27e-0x27d),(0x12-0x11));
EBu.HumanoidRootPart.Transparency=((1+0x2a4)-0x2a4);
EBu.Humanoid.JumpPower=(0x312-0x312);
EBu.Humanoid.WalkSpeed=((0+0x65)-0x65);
PosMon=EBu.HumanoidRootPart.CFrame;
MonFarm=EBu.Name;
until not _G.Settings.Main[(kkVhw[1990])]or(not EBu.Parent)or
EBu.Humanoid.Health<=(0xb5-0xb5)or(not game.Workspace.Enemies:FindFirstChild(EBu.Name));
end
else
TweenPlayer(CFrame.new(-(5515.08301*1.0),(343.112762*1.0),-(3013.25171*2/2),(0.0679906458*1.0),
(1.21971047e-8+0x0),-(0.997685969+0x0),-(6.40159001e-8*1.0),(0x53-0x52),(7.86281706e-9+0x0),
(0.997685969+0x0),(6.3333168e-8*2/2),(0.0679906458+0x0)));
end
end
end
end
end);
end
end
end);
if((waqrR(3380,4043,2)%29)>=0x1d)then end
ChestFarmSection=r9az.OthersTab:Section({
Title=(kkVhw[1991]),
TextXAlignment=(kkVhw[1992])
});
AutoFarmChestTweenToggle=r9az.OthersTab:Toggle({
Title=(kkVhw[1993]),
Desc=(kkVhw[1994]),
Value=_G.Settings.Farm[(kkVhw[1995])],
Callback=function(V39Le)
_G.Settings.Farm[(kkVhw[1996])]=V39Le;
StopTween(_G.Settings.Farm[(kkVhw[1997])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(3)~=4255686991 then error(0xc34d) end
AutoFarmChestInstantToggle=r9az.OthersTab:Toggle({
Title=(kkVhw[1998]),
Desc=(kkVhw[1999]),
Value=_G.Settings.Farm[(kkVhw[2000])],
Callback=function(_bw1h)
_G.Settings.Farm[(kkVhw[2001])]=_bw1h;
StopTween(_G.Settings.Farm[(kkVhw[2002])]);
(getgenv()).SaveSetting();
end
});
AutoStopItemsToggle=r9az.OthersTab:Toggle({
Title=(kkVhw[2003]),
Desc=(kkVhw[2004]),
Value=_G.Settings.Farm[(kkVhw[2005])],
Callback=function(Ao9)
_G.Settings.Farm[(kkVhw[2006])]=Ao9;
StopTween(_G.Settings.Farm[(kkVhw[2007])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait()do
pcall(function()
if _G.Settings.Farm[(kkVhw[2008])]then
if(game:GetService((kkVhw[2009]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2010]))or
(game:GetService((kkVhw[2011]))).LocalPlayer.Character:FindFirstChild((kkVhw[2012]))or
(game:GetService((kkVhw[2013]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2014]))or
(game:GetService((kkVhw[2015]))).LocalPlayer.Character:FindFirstChild((kkVhw[2016]))then
AutoFarmChestInstantToggle:SetValue((((0x1-0x1)==0x2)));
AutoFarmChestTweenToggle:SetValue((((1+1)==0x1)));
TweenPlayer((game:GetService((kkVhw[2017]))).LocalPlayer.Character.HumanoidRootPart.CFrame);
end
end
end);
end
end);
if(((waqrR(1875,701,3)%44)==0x27))then end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Farm[(kkVhw[2018])]then
for b5OP7,_IJe in pairs((game:GetService((kkVhw[2019]))).ChestModels:GetChildren())do
if _IJe.Name:find((kkVhw[2020]))then
repeat
wait();
TweenPlayer(_IJe.RootPart.CFrame);
until _G.Settings.Farm[(kkVhw[2021])]==((0x0==0x1))or(not _IJe.Parent);
TweenPlayer((game:GetService((kkVhw[2022]))).LocalPlayer.Character.HumanoidRootPart.CFrame);
end
end
end
end);
end
end);
if DYBX5(0)~=1598147304 then error(0x12c8) end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Farm[(kkVhw[2023])]then
for ErQij,aLW in pairs((game:GetService((kkVhw[2024]))).ChestModels:GetChildren())do
if aLW.Name:find((kkVhw[2025]))then
repeat
wait();
if aLW.Name==(kkVhw[2026])then
InstantTp(aLW.RootPart.CFrame);
elseif aLW.Name==(kkVhw[2027])then
InstantTp(aLW.RootPart.CFrame);
elseif aLW.Name==(kkVhw[2028])then
InstantTp(aLW.RootPart.CFrame);
end
until not _G.Settings.Farm[(kkVhw[2029])]or(not aLW.Parent);
end
end
end
end);
end
end);
CakePrinceSection=r9az.OthersTab:Section({
Title=(kkVhw[2030]),
TextXAlignment=(kkVhw[2031])
});
if DYBX5(1)~=2396788249 then error(0x2efb) end
CakePrinceStatusParagraph=r9az.OthersTab:Paragraph({
Title=(kkVhw[2032]),
Desc=(kkVhw[2033])
});
if DYBX5(2)~=3888998384 then error(0x33c9) end
spawn(function()
while task.wait((0x153-0x14e))do
pcall(function()
if World3 then
if string.len((game:GetService((kkVhw[2034]))).Remotes.CommF_:InvokeServer((kkVhw[2035])))==
((88+0x1bc)-0x1bc)then
CakePrinceStatusParagraph:SetDesc(string.sub(
(game:GetService((kkVhw[2036]))).Remotes.CommF_:InvokeServer((kkVhw[2037])),(0xa*0x2+0x13),(0x1ef-0x1c6))..
(kkVhw[2038]));
elseif string.len(
(game:GetService((kkVhw[2039]))).Remotes.CommF_:InvokeServer((kkVhw[2040])))==(0x3*0x2+0x51)then
CakePrinceStatusParagraph:SetDesc(string.sub(
(game:GetService((kkVhw[2041]))).Remotes.CommF_:InvokeServer((kkVhw[2042])),(0x329-0x302),(0x235-0x20d))..
(kkVhw[2043]));
elseif string.len(
(game:GetService((kkVhw[2044]))).Remotes.CommF_:InvokeServer((kkVhw[2045])))==(0x810//0x18)then
CakePrinceStatusParagraph:SetDesc(string.sub(
(game:GetService((kkVhw[2046]))).Remotes.CommF_:InvokeServer((kkVhw[2047])),(0x96-0x6f),(0xbe-0x97))..
(kkVhw[2048]));
else
CakePrinceStatusParagraph:SetDesc((kkVhw[2049]));
end
else
CakePrinceStatusParagraph:SetDesc((kkVhw[2050]));
end
end);
end
end);
AutoKatakuriToggle=r9az.OthersTab:Toggle({
Title=(kkVhw[2051]),
Desc=(kkVhw[2052]),
Value=_G.Settings.Farm[(kkVhw[2053])],
Callback=function(h5yAZ)
_G.Settings.Farm[(kkVhw[2054])]=h5yAZ;
StopTween(_G.Settings.Farm[(kkVhw[2055])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(3761,1798,1)%37)==0x17))then end
AutoSpawnCakePrinceToggle=r9az.OthersTab:Toggle({
Title=(kkVhw[2056]),
Desc=(kkVhw[2057]),
Value=_G.Settings.Farm[(kkVhw[2058])],
Callback=function(_UJW)
_G.Settings.Farm[(kkVhw[2059])]=_UJW;
StopTween(_G.Settings.Farm[(kkVhw[2060])]);
(getgenv()).SaveSetting();
end
});
if((waqrR(3340,3618,3)%90)>=0x5a)then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[(kkVhw[2061])]and World3 then
wait(((2+0x137)-0x137));
(game:GetService((kkVhw[2062]))).Remotes.CommF_:InvokeServer((kkVhw[2063]),((not(0x1==0x0))));
end
end
end);
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[(kkVhw[2064])]and World3 then
pcall(function()
if game.ReplicatedStorage:FindFirstChild((kkVhw[2065]))or
(game:GetService((kkVhw[2066]))).Enemies:FindFirstChild((kkVhw[2067]))then
if(game:GetService((kkVhw[2068]))).Enemies:FindFirstChild((kkVhw[2069]))then
for tc2w,NT9 in pairs((game:GetService((kkVhw[2070]))).Enemies:GetChildren())do
if NT9 .Name==(kkVhw[2071])then
if NT9:FindFirstChild((kkVhw[2072]))and NT9:FindFirstChild((kkVhw[2073]))and
NT9 .Humanoid.Health>(0x2ae-0x2ae)then
repeat
(game:GetService((kkVhw[2074]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[2075])]);
NT9 .Humanoid.WalkSpeed=(0x44-0x44);
NT9 .HumanoidRootPart.Size=Vector3 .new((0x368-0x367),(0x258-0x257),(0x24-0x23));
TweenPlayer(NT9 .HumanoidRootPart.CFrame*Pos);
RemoveAnimation(NT9);
Attack();
until not _G.Settings.Farm[(kkVhw[2076])]or(not NT9 .Parent)or
NT9 .Humanoid.Health<=(0x337-0x337);
end
end
end
elseif(game:GetService((kkVhw[2077]))).Map.CakeLoaf.BigMirror.Other.Transparency==(0x107-0x107)and
((CFrame.new((-(1990.672607421875+0x0)),(4532.99951171875+0x0),(-(14973.6748046875*1.0)))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=(0x11170//0x23)then
TweenPlayer(CFrame.new(-(2151.82153*2/2),(149.315704*1.0),-(12404.9053*2/2)));
end
elseif(game:GetService((kkVhw[2078]))).Enemies:FindFirstChild((kkVhw[2079]))or
(game:GetService((kkVhw[2080]))).Enemies:FindFirstChild((kkVhw[2081]))or
(game:GetService((kkVhw[2082]))).Enemies:FindFirstChild((kkVhw[2083]))or
(game:GetService((kkVhw[2084]))).Enemies:FindFirstChild((kkVhw[2085]))then
for _GCJjm,_pI1e in pairs((game:GetService((kkVhw[2086]))).Enemies:GetChildren())do
if _pI1e.Name==(kkVhw[2087])or _pI1e.Name==(kkVhw[2088])or _pI1e.Name==(kkVhw[2089])or _pI1e.Name==
(kkVhw[2090])then
if _pI1e:FindFirstChild((kkVhw[2091]))and _pI1e:FindFirstChild((kkVhw[2092]))and
_pI1e.Humanoid.Health>(0x25a-0x25a)then
repeat
(game:GetService((kkVhw[2093]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[2094])]);
_pI1e.Humanoid.WalkSpeed=(0x0-0x0);
_pI1e.HumanoidRootPart.Size=Vector3 .new((0x202-0x201),(0xd3-0xd2),(0x190-0x18f));
PosMon=_pI1e.HumanoidRootPart.CFrame;
MonFarm=_pI1e.Name;
TweenPlayer(_pI1e.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Farm[(kkVhw[2095])]or(not _pI1e.Parent)or _pI1e.Humanoid.Health<=
(0x14d-0x14d)or(game:GetService((kkVhw[2096]))).Map.CakeLoaf.BigMirror.Other.Transparency==(0x0-0x0)or
(game:GetService((kkVhw[2097]))):FindFirstChild(
(kkVhw[2098]))or
(game:GetService((kkVhw[2099]))).Enemies:FindFirstChild(
(kkVhw[2100]));
end
end
end
else
UnEquipWeapon(_G.Settings.Main[(kkVhw[2101])]);
TweenPlayer(CFrame.new(-(2091.911865234375*2/2),(70.00884246826172+0x0),-(12142.8359375+0x0)));
end
end);
end
end
end);
if((waqrR(3562,2636,6)%23)>=0x17)then end
AutoKillCakePrinceToggle=r9az.OthersTab:Toggle({
Title=(kkVhw[2102]),
Desc=(kkVhw[2103]),
Value=_G.Settings.Farm[(kkVhw[2104])],
Callback=function(Hyz)
_G.Settings.Farm[(kkVhw[2105])]=Hyz;
StopTween(_G.Settings.Farm[(kkVhw[2106])]);
(getgenv()).SaveSetting();
end
});
if((waqrR(2756,783,4)%92)>=0x5c)then end
AutoKillDoughKingToggle=r9az.OthersTab:Toggle({
Title=(kkVhw[2107]),
Desc=(kkVhw[2108]),
Value=_G.Settings.Farm[(kkVhw[2109])],
Callback=function(_rtG)
_G.Settings.Farm[(kkVhw[2110])]=_rtG;
StopTween(_G.Settings.Farm[(kkVhw[2111])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Farm[(kkVhw[2112])]and World3 then
pcall(function()
if(game:GetService((kkVhw[2113]))).Enemies:FindFirstChild((kkVhw[2114]))then
for Ban3,DiW1e in pairs((game:GetService((kkVhw[2115]))).Enemies:GetChildren())do
if DiW1e.Name==(kkVhw[2116])then
if DiW1e:FindFirstChild((kkVhw[2117]))and DiW1e:FindFirstChild((kkVhw[2118]))and
DiW1e.Humanoid.Health>(0xd0-0xd0)then
repeat
(game:GetService((kkVhw[2119]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[2120])]);
DiW1e.Humanoid.WalkSpeed=((0+0xfd)-0xfd);
DiW1e.HumanoidRootPart.Size=Vector3 .new((0x20-0x1f),(0x118-0x117),(0x231-0x230));
TweenPlayer(DiW1e.HumanoidRootPart.CFrame*Pos);
RemoveAnimation(DiW1e);
Attack();
if DiW1e.Humanoid:FindFirstChild((kkVhw[2121]))then
DiW1e.Humanoid.Animator:Destroy();
end
until not _G.Settings.Farm[(kkVhw[2122])]or(not DiW1e.Parent)or
DiW1e.Humanoid.Health<=(0x25a-0x25a);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[(kkVhw[2123])]);
end
end);
end
end
end);
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Farm[(kkVhw[2124])]and World3 then
pcall(function()
if(game:GetService((kkVhw[2125]))).Enemies:FindFirstChild((kkVhw[2126]))then
for sYl,viJ in pairs((game:GetService((kkVhw[2127]))).Enemies:GetChildren())do
if viJ.Name==(kkVhw[2128])then
if viJ:FindFirstChild((kkVhw[2129]))and viJ:FindFirstChild((kkVhw[2130]))and
viJ.Humanoid.Health>(0x24c-0x24c)then
repeat
(game:GetService((kkVhw[2131]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[2132])]);
viJ.Humanoid.WalkSpeed=(0x163-0x163);
viJ.HumanoidRootPart.Size=Vector3 .new((0x88-0x87),(0xf8-0xf7),(0x26c-0x26b));
TweenPlayer(viJ.HumanoidRootPart.CFrame*Pos);
RemoveAnimation(viJ);
Attack();
if viJ.Humanoid:FindFirstChild((kkVhw[2133]))then
viJ.Humanoid.Animator:Destroy();
end
until not _G.Settings.Farm[(kkVhw[2134])]or(not viJ.Parent)or
viJ.Humanoid.Health<=(0x4-0x4);
end
end
end
end
end);
end
end
end);
if DYBX5(3)~=4255686991 then error(0x92cf) end
MaterialsSection=r9az.OthersTab:Section({
Title=(kkVhw[2135]),
TextXAlignment=(kkVhw[2136])
});
if World1 then
MaterialList={(kkVhw[2137]),(kkVhw[2138]),(kkVhw[2139]),(kkVhw[2140])};
elseif World2 then
MaterialList={(kkVhw[2141]),(kkVhw[2142]),(kkVhw[2143]),(kkVhw[2144]),(kkVhw[2145]),(kkVhw[2146])};
elseif World3 then
MaterialList={(kkVhw[2147]),(kkVhw[2148]),(kkVhw[2149]),(kkVhw[2150]),(kkVhw[2151]),(kkVhw[2152]),(kkVhw[2153])};
end
function getConfigMaterial(_gs1hd)
if((waqrR(1348,508,3)%64)>=0x40)then end
if _gs1hd==(kkVhw[2154])and World2 then
MaterialMon={(kkVhw[2155])};
if(((waqrR(2778,3757,1)%79)==0x32))then end
MaterialPos=CFrame.new(-(507.7895202636719+0x0),(72.99479675292969*2/2),-(126.45632934570312+0x0));
elseif _gs1hd==(kkVhw[2156])and World2 then
MaterialMon={(kkVhw[2157])};
MaterialPos=CFrame.new(-(3352.9013671875*2/2),(285.01556396484375+0x0),-(10534.841796875*2/2));
elseif _gs1hd==(kkVhw[2158])and World1 then
MaterialMon={(kkVhw[2159])};
if(((waqrR(3501,3716,3)%28)==0x1b))then end
MaterialPos=CFrame.new(-(5850.2802734375*2/2),(77.28675079345703*2/2),(8848.6748046875+0x0));
elseif _gs1hd==(kkVhw[2160])and World2 then
MaterialMon={(kkVhw[2161])};
MaterialPos=CFrame.new(-(5234.60595703125+0x0),(51.953372955322266*2/2),-(4732.27880859375*2/2));
elseif _gs1hd==(kkVhw[2162])and World1 then
MaterialMon={(kkVhw[2163])};
if(((waqrR(1759,2620,6)%44)==0x21))then end
MaterialPos=CFrame.new(-(7827.15625*1.0),(5606.912109375+0x0),-(1705.5833740234375*1.0));
elseif _gs1hd==(kkVhw[2164])and World1 then
MaterialMon={(kkVhw[2165])};
if DYBX5(0)~=1598147304 then error(0x51e1) end
MaterialPos=CFrame.new(-(1211.8792724609375*1.0),(4.787090301513672*1.0),(3916.83056640625+0x0));
elseif _gs1hd==(kkVhw[2166])and World2 then
MaterialMon={(kkVhw[2167])};
if DYBX5(1)~=2396788249 then error(0x82eb) end
MaterialPos=CFrame.new(-(2010.5059814453125*2/2),(73.00115966796875*1.0),-(3326.620849609375+0x0));
elseif _gs1hd==(kkVhw[2168])and World3 then
MaterialMon={(kkVhw[2169])};
if(((waqrR(2106,1454,1)%49)==0x26))then end
MaterialPos=CFrame.new(-(11975.78515625+0x0),(331.7734069824219*1.0),-(10620.0302734375*2/2));
elseif _gs1hd==(kkVhw[2170])and World2 then
MaterialMon={(kkVhw[2171]),(kkVhw[2172]),(kkVhw[2173]),(kkVhw[2174])};
MaterialPos=CFrame.new((911.35827636719+0x0),(125.95812988281+0x0),(33159.5390625+0x0));
elseif _gs1hd==(kkVhw[2175])and World1 then
MaterialMon={(kkVhw[2176])};
if(((waqrR(3892,1349,1)%79)==0x35))then end
MaterialPos=CFrame.new(-(1132.4202880859375*2/2),(14.844913482666016+0x0),(4293.30517578125*2/2));
elseif _gs1hd==(kkVhw[2177])and World2 then
MaterialMon={(kkVhw[2178])};
if DYBX5(2)~=3888998384 then error(0xd610) end
MaterialPos=CFrame.new(-(972.307373046875*1.0),(73.04473876953125*2/2),(1419.2901611328125*1.0));
elseif _gs1hd==(kkVhw[2179])and World3 then
MaterialMon={(kkVhw[2180])};
MaterialPos=CFrame.new(-(289.6311950683594*2/2),(43.8282470703125*1.0),(5583.66357421875*2/2));
elseif _gs1hd==(kkVhw[2181])and World3 then
MaterialMon={(kkVhw[2182])};
if(((waqrR(1358,2565,4)%57)==0x2a))then end
MaterialPos=CFrame.new((744.7930908203125*1.0),(24.76934242248535*1.0),-(12637.7255859375*2/2));
elseif _gs1hd==(kkVhw[2183])and World3 then
MaterialMon={(kkVhw[2184])};
MaterialPos=CFrame.new((5824.06982421875+0x0),(51.38640213012695+0x0),-(1106.694580078125*1.0));
elseif _gs1hd==(kkVhw[2185])and World3 then
MaterialMon={(kkVhw[2186])};
if DYBX5(3)~=4255686991 then error(0xe5f5) end
MaterialPos=CFrame.new(-(379.6134338378906+0x0),(73.84449768066406*2/2),(5928.5263671875*1.0));
elseif _gs1hd==(kkVhw[2187])and World3 then
MaterialMon={(kkVhw[2188])};
if DYBX5(0)~=1598147304 then error(0xf58d) end
MaterialPos=CFrame.new(-(10961.0126953125+0x0),(331.7977600097656*2/2),-(8914.29296875*1.0));
elseif _gs1hd==(kkVhw[2189])and World3 then
MaterialMon={(kkVhw[2190])};
MaterialPos=CFrame.new(-(13516.0458984375+0x0),(469.8182373046875*2/2),-(6899.16064453125*2/2));
end
end
MaterialDropdown=r9az.OthersTab:Dropdown({
Title=(kkVhw[2191]),
Values=MaterialList,
Value=_G.Settings.Farm[(kkVhw[2192])],
Callback=function(ZVOh)
_G.Settings.Farm[(kkVhw[2193])]=ZVOh;
end
});
if((waqrR(2078,109,5)%75)>=0x4b)then end
AutoFarmMaterialToggle=r9az.OthersTab:Toggle({
Title=(kkVhw[2194]),
Value=_G.Settings.Farm[(kkVhw[2195])],
Callback=function(ZPh)
_G.Settings.Farm[(kkVhw[2196])]=ZPh;
StopTween(_G.Settings.Farm[(kkVhw[2197])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(1)~=2396788249 then error(0xad61) end
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Farm[(kkVhw[2198])]then
pcall(function()
getConfigMaterial(_G.Settings.Farm[(kkVhw[2199])]);
for pyr1a,_cxGe9 in pairs(MaterialMon)do
if(game:GetService((kkVhw[2200]))).Enemies:FindFirstChild(_cxGe9)then
for J7bPc,_W3zuC in pairs((game:GetService((kkVhw[2201]))).Enemies:GetChildren())do
if _W3zuC.Name==_cxGe9 then
if _W3zuC:FindFirstChild((kkVhw[2202]))and _W3zuC:FindFirstChild((kkVhw[2203]))and
_W3zuC.Humanoid.Health>(0x271-0x271)then
repeat
(game:GetService((kkVhw[2204]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[2205])]);
PosMon=_W3zuC.HumanoidRootPart.CFrame;
MonFarm=_W3zuC.Name;
TweenPlayer(_W3zuC.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Farm[(kkVhw[2206])]or(not _W3zuC.Parent)or
_W3zuC.Humanoid.Health<=(0x10a-0x10a);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[(kkVhw[2207])]);
local CKOw=(Vector3 .new(MaterialPos)-
(game:GetService((kkVhw[2208]))).LocalPlayer.Character.HumanoidRootPart
.Position).Magnitude;
if CKOw>((18000+0x9f)-0x9f)and _G.Settings.Farm[(kkVhw[2209])]==(kkVhw[2210])then
(game:GetService((kkVhw[2211]))).Remotes.CommF_:InvokeServer((kkVhw[2212]),
Vector3 .new((923.21252441406+0x0),(126.9760055542*2/2),(32852.83203125+0x0)));
end
TweenPlayer(MaterialPos);
end
end
end);
end
end
end);
if DYBX5(2)~=3888998384 then error(0xd25b) end
SettingsSection=r9az.SettingsTab:Section({
Title=(kkVhw[2213]),
TextXAlignment=(kkVhw[2214])
});
SpinPositionToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2215]),
Desc=(kkVhw[2216]),
Value=_G.Settings.Setting[(kkVhw[2217])],
Callback=function(w0B)
_G.Settings.Setting[(kkVhw[2218])]=w0B;
(getgenv()).SaveSetting();
end
});
FarmDistanceSlider=r9az.SettingsTab:Slider({
Title=(kkVhw[2219]),
Step=(0xe0-0xdf),
Value={
Min=(0x4*0x2+0x2),
Max=((50+0x2a6)-0x2a6),
Default=_G.Settings.Setting[(kkVhw[2220])]
},
Callback=function(_LkF)
_G.Settings.Setting[(kkVhw[2221])]=_LkF;
end
});
PlayerTweenSpeedSlider=r9az.SettingsTab:Slider({
Title=(kkVhw[2222]),
Step=((1+0x112)-0x112),
Value={
Min=(0x140-0x136),
Max=(0x11c6-0x1068),
Default=_G.Settings.Setting[(kkVhw[2223])]
},
Callback=function(_ogr)
_G.Settings.Setting[(kkVhw[2224])]=_ogr;
end
});
BringMobToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2225]),
Value=(((2-1)==0x1)),
Callback=function(_TLglu)
_G.Settings.Setting[(kkVhw[2226])]=_TLglu;
(getgenv()).SaveSetting();
end
});
spawn(function()
while task.wait()do
if _G.Settings.Setting[(kkVhw[2227])]then
pcall(function()
for LOgrP,JbFTU in pairs(game.Workspace.Enemies:GetChildren())do
if not string.find(JbFTU.Name,(kkVhw[2228]))and JbFTU.Name==MonFarm and
(JbFTU.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
BringMobDistance then
JbFTU.HumanoidRootPart.CFrame=PosMon;
JbFTU.HumanoidRootPart.Size=Vector3 .new(((1+0x105)-0x105),(0x86-0x85),(0x3-0x2));
end
end
end);
end
end
end);
local ifS={(kkVhw[2229]),(kkVhw[2230]),(kkVhw[2231])};
BringMobDropdown=r9az.SettingsTab:Dropdown({
Title=(kkVhw[2232]),
Value=_G.Settings.Setting[(kkVhw[2233])],
Values=ifS,
Callback=function(vMN)
_G.Settings.Setting[(kkVhw[2234])]=vMN;
end
});
local _AZNUb={(kkVhw[2235]),(kkVhw[2236]),(kkVhw[2237]),(kkVhw[2238])};
if(((waqrR(2484,340,6)%87)==0x24))then end
FastAttackMethodDropdown=r9az.SettingsTab:Dropdown({
Title=(kkVhw[2239]),
Value=_G.Settings.Setting[(kkVhw[2240])],
Values=_AZNUb,
Callback=function(_lmT)
_G.Settings.Setting[(kkVhw[2241])]=_lmT;
end
});
if DYBX5(3)~=4255686991 then error(0xa30b) end
spawn(function()
while wait()do
if _G.Settings.Setting[(kkVhw[2242])]==(kkVhw[2243])then
_G.Settings.Setting[(kkVhw[2244])]=(0.32*2/2);
elseif _G.Settings.Setting[(kkVhw[2245])]==(kkVhw[2246])then
_G.Settings.Setting[(kkVhw[2247])]=(0.22*1.0);
elseif _G.Settings.Setting[(kkVhw[2248])]==(kkVhw[2249])then
_G.Settings.Setting[(kkVhw[2250])]=(0.17*1.0);
elseif _G.Settings.Setting[(kkVhw[2251])]==(kkVhw[2252])then
_G.Settings.Setting[(kkVhw[2253])]=(0.12+0x0);
end
end
end);
if DYBX5(0)~=1598147304 then error(0xea85) end
spawn(function()
while wait()do
if _G.Settings.Setting[(kkVhw[2254])]then
pcall(function()
if _G.Settings.Setting[(kkVhw[2255])]==(kkVhw[2256])then
BringMobDistance=(0x140-0xaa);
elseif _G.Settings.Setting[(kkVhw[2257])]==(kkVhw[2258])then
BringMobDistance=(0x55*0x2+0x50);
elseif _G.Settings.Setting[(kkVhw[2259])]==(kkVhw[2260])then
BringMobDistance=(0x960-0x640);
end
end);
end
end
end);
AttackAuraToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2261]),
Desc=(kkVhw[2262]),
Value=_G.Settings.Items[(kkVhw[2263])],
Callback=function(qbv2)
_G.Settings.Items[(kkVhw[2264])]=qbv2;
(getgenv()).SaveSetting();
end
});
if DYBX5(1)~=2396788249 then error(0x1a22) end
spawn(function()
(game:GetService((kkVhw[2265]))).RenderStepped:Connect(function()
if _G.Settings.Setting[(kkVhw[2266])]and(not _G.Settings.Main[(kkVhw[2267])])and
(not _G.Settings.Main[(kkVhw[2268])])then
pcall(function()
Attack();
end);
end
end);
end);
GraphicSettingSection=r9az.SettingsTab:Section({
Title=(kkVhw[2269]),
TextXAlignment=(kkVhw[2270])
});
if(((waqrR(904,3245,3)%24)==0x14))then end
HideNotificationToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2271]),
Value=_G.Settings.Setting[(kkVhw[2272])],
Callback=function(wMKD7)
_G.Settings.Setting[(kkVhw[2273])]=wMKD7;
StopTween(_G.Settings.Setting[(kkVhw[2274])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Setting[(kkVhw[2275])]then
game.Players.LocalPlayer.PlayerGui.Notifications.Enabled=((2<1));
else
game.Players.LocalPlayer.PlayerGui.Notifications.Enabled=((0x0==0x0));
end
end
end);
HideDamageTextToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2276]),
Value=_G.Settings.Setting[(kkVhw[2277])],
Callback=function(DTA)
_G.Settings.Setting[(kkVhw[2278])]=DTA;
StopTween(_G.Settings.Setting[(kkVhw[2279])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Setting[(kkVhw[2280])]then
(game:GetService((kkVhw[2281]))).Assets.GUI.DamageCounter.Enabled=(((1+1)==0x1));
else
(game:GetService((kkVhw[2282]))).Assets.GUI.DamageCounter.Enabled=((1<2));
end
end
end);
if((waqrR(2270,2493,5)%68)>=0x44)then end
BlackScreenToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2283]),
Value=_G.Settings.Setting[(kkVhw[2284])],
Callback=function(r1Q)
_G.Settings.Setting[(kkVhw[2285])]=r1Q;
StopTween(_G.Settings.Setting[(kkVhw[2286])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Setting[(kkVhw[2287])]then
(game:GetService((kkVhw[2288]))).LocalPlayer.PlayerGui.Main.Blackscreen.Size=UDim2 .new((0x4f7-0x303),(0x0-0x0),(0x466-0x272),(0x39a-0x1a6));
else
(game:GetService((kkVhw[2289]))).LocalPlayer.PlayerGui.Main.Blackscreen.Size=UDim2 .new(((1+0x1e2)-0x1e2),((0+0x315)-0x315),(0x2710-0x251c),(0x70*0x2+0x114));
end
end
end);
WhiteScreenToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2290]),
Value=_G.Settings.Setting[(kkVhw[2291])],
Callback=function(_bczU)
_G.Settings.Setting[(kkVhw[2292])]=_bczU;
StopTween(_G.Settings.Setting[(kkVhw[2293])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(2)~=3888998384 then error(0xad82) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Setting[(kkVhw[2294])]then
(game:GetService((kkVhw[2295]))):Set3dRenderingEnabled((((0x1-0x1)==0x2)));
else
(game:GetService((kkVhw[2296]))):Set3dRenderingEnabled((((2-1)==0x1)));
end
end
end);
MasterySettingsSection=r9az.SettingsTab:Section({
Title=(kkVhw[2297]),
TextXAlignment=(kkVhw[2298])
});
MasteryHealthSlider=r9az.SettingsTab:Slider({
Title=(kkVhw[2299]),
Step=(0x103-0x102),
Value={
Min=(0x3f-0x3e),
Max=(0x1f*0x2+0x26),
Default=_G.Settings.Setting[(kkVhw[2300])]
},
Callback=function(KnSG)
_G.Settings.Setting[(kkVhw[2301])]=KnSG;
end
});
if((waqrR(926,3327,6)%79)>=0x4f)then end
DevilFruitParagraph=r9az.SettingsTab:Paragraph({
Title=(kkVhw[2302])
});
if DYBX5(3)~=4255686991 then error(0x73f2) end
MasteryFruitSkillZToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2303]),
Value=((1<2)),
Callback=function(IRN)
_G.Settings.Setting[(kkVhw[2304])]=IRN;
(getgenv()).SaveSetting();
end
});
MasteryFruitSkillXToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2305]),
Value=((0x0==0x0)),
Callback=function(_TcJo)
_G.Settings.Setting[(kkVhw[2306])]=_TcJo;
(getgenv()).SaveSetting();
end
});
MasteryFruitSkillCToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2307]),
Value=((not(0x1==0x0))),
Callback=function(_DVI0G)
_G.Settings.Setting[(kkVhw[2308])]=_DVI0G;
(getgenv()).SaveSetting();
end
});
MasteryFruitSkillVToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2309]),
Value=_G.Settings.Setting[(kkVhw[2310])],
Callback=function(JSqNP)
_G.Settings.Setting[(kkVhw[2311])]=JSqNP;
(getgenv()).SaveSetting();
end
});
if(((waqrR(1852,3142,4)%33)==0x7))then end
MasteryFruitSkillFToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2312]),
Value=_G.Settings.Setting[(kkVhw[2313])],
Callback=function(kKBF5)
_G.Settings.Setting[(kkVhw[2314])]=kKBF5;
(getgenv()).SaveSetting();
end
});
if DYBX5(0)~=1598147304 then error(0x15b1) end
GunSkillParagraph=r9az.SettingsTab:Paragraph({
Title=(kkVhw[2315])
});
MasteryGunSkillZToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2316]),
Value=((1<2)),
Callback=function(oSRE)
_G.Settings.Setting[(kkVhw[2317])]=oSRE;
(getgenv()).SaveSetting();
end
});
if DYBX5(1)~=2396788249 then error(0x1970) end
MasteryGunSkillXToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2318]),
Value=((not(0x1==0x0))),
Callback=function(_ibJ)
_G.Settings.Setting[(kkVhw[2319])]=_ibJ;
(getgenv()).SaveSetting();
end
});
OthersSettingsSection=r9az.SettingsTab:Section({
Title=(kkVhw[2320]),
TextXAlignment=(kkVhw[2321])
});
AutoSetSpawnPointToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2322]),
Value=_G.Settings.Setting[(kkVhw[2323])],
Callback=function(_TGaH)
_G.Settings.Setting[(kkVhw[2324])]=_TGaH;
(getgenv()).SaveSetting();
end
});
if DYBX5(2)~=3888998384 then error(0x8b4c) end
spawn(function()
while wait()do
if _G.Settings.Setting[(kkVhw[2325])]then
pcall(function()
(game:GetService((kkVhw[2326]))).Remotes.CommF_:InvokeServer((kkVhw[2327]));
end);
end
end
end);
AutoObservationToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2328]),
Value=_G.Settings.Setting[(kkVhw[2329])],
Callback=function(_S3SJ)
_G.Settings.Setting[(kkVhw[2330])]=_S3SJ;
(getgenv()).SaveSetting();
end
});
if(((waqrR(2326,3163,5)%49)==0x18))then end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Setting[(kkVhw[2331])]then
if not(game:GetService((kkVhw[2332]))).LocalPlayer.PlayerGui.ScreenGui:FindFirstChild((kkVhw[2333]))then
(game:GetService((kkVhw[2334]))):CaptureController();
(game:GetService((kkVhw[2335]))):SetKeyDown((kkVhw[2336]));
wait();
(game:GetService((kkVhw[2337]))):SetKeyUp((kkVhw[2338]));
end
end
end
end);
AutoHakiToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2339]),
Value=_G.Settings.Setting[(kkVhw[2340])],
Callback=function(qJz)
_G.Settings.Setting[(kkVhw[2341])]=qJz;
(getgenv()).SaveSetting();
end
});
AutoRejoinToggle=r9az.SettingsTab:Toggle({
Title=(kkVhw[2342]),
Value=_G.Settings.Setting[(kkVhw[2343])],
Callback=function(boEs)
_G.Settings.Setting[(kkVhw[2344])]=boEs;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Setting[(kkVhw[2345])]then
game.CoreGui.RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(Q8pL)
if Q8pL.Name==(kkVhw[2346])and Q8pL:FindFirstChild((kkVhw[2347]))and
Q8pL.MessageArea:FindFirstChild((kkVhw[2348]))then
(game:GetService((kkVhw[2349]))):Teleport(game.PlaceId);
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Setting[(kkVhw[2350])]then
if not game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2351]))then
(game:GetService((kkVhw[2352]))).Remotes.CommF_:InvokeServer((kkVhw[2353]));
end
end
end
end);
if DYBX5(3)~=4255686991 then error(0xc20c) end
GunSwordSection=r9az.ItemsTab:Section({
Title=(kkVhw[2354]),
TextXAlignment=(kkVhw[2355])
});
AutoSecondSeaToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[2356]),
Desc=(kkVhw[2357]),
Value=_G.Settings.Items[(kkVhw[2358])],
Callback=function(_yYBy)
_G.Settings.Items[(kkVhw[2359])]=_yYBy;
StopTween(_G.Settings.Items[(kkVhw[2360])]);
(getgenv()).SaveSetting();
end
});
AutoThirdSeaToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[2361]),
Desc=(kkVhw[2362]),
Value=_G.Settings.Items[(kkVhw[2363])],
Callback=function(_ufSBp)
_G.Settings.Items[(kkVhw[2364])]=_ufSBp;
StopTween(_G.Settings.Items[(kkVhw[2365])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(2594,2990,3)%64)==0xe))then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[(kkVhw[2366])]then
pcall(function()
if(game:GetService((kkVhw[2367]))).LocalPlayer.Data.Level.Value>=(0x92e-0x352)and World2 then
if(game:GetService((kkVhw[2368]))).Remotes.CommF_:InvokeServer((kkVhw[2369]),(kkVhw[2370]))==
(0x0-0x0)then
TweenPlayer(CFrame.new(-(1926.3221435547+0x0),(12.819851875305+0x0),(1738.3092041016*2/2)));
if((CFrame.new((-(1926.3221435547*2/2)),(12.819851875305*2/2),(1738.3092041016*2/2))).Position-
(game:GetService((kkVhw[2371]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0xb4-0xaa)then
wait((1.5*1.0));
(game:GetService((kkVhw[2372]))).Remotes.CommF_:InvokeServer((kkVhw[2373]),(kkVhw[2374]));
end
wait((1.8*2/2));
if(game:GetService((kkVhw[2375]))).Enemies:FindFirstChild((kkVhw[2376]))then
for QCJWI,mqQF in pairs((game:GetService((kkVhw[2377]))).Enemies:GetChildren())do
if mqQF.Name==(kkVhw[2378])then
OldCFrameThird=mqQF.HumanoidRootPart.CFrame;
repeat
(game:GetService((kkVhw[2379]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[2380])]);
TweenPlayer(mqQF.HumanoidRootPart.CFrame*Pos);
mqQF.HumanoidRootPart.CFrame=OldCFrameThird;
mqQF.HumanoidRootPart.Size=Vector3 .new((0x26b-0x26a),((1+0x34)-0x34),((1+0x33e)-0x33e));
mqQF.Humanoid.WalkSpeed=((0+0x21a)-0x21a);
Attack();
(game:GetService((kkVhw[2381]))).Remotes.CommF_:InvokeServer((kkVhw[2382]));
until _G.Settings.Items[(kkVhw[2383])]==((2<1))or mqQF.Humanoid.Health<=(0x315-0x315)or
(not mqQF.Parent);
end
end
elseif not(game:GetService((kkVhw[2384]))).Enemies:FindFirstChild((kkVhw[2385]))and
((CFrame.new((-(26880.93359375*1.0)),(22.848554611206*2/2),(473.18951416016*1.0))).Position-
(game:GetService((kkVhw[2386]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x7148-0x6d60)then
TweenPlayer(CFrame.new(-(26880.93359375*2/2),(22.848554611206*2/2),(473.18951416016*2/2)));
end
end
end
end);
end
end
end);
if DYBX5(0)~=1598147304 then error(0x7976) end
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Items[(kkVhw[2387])]and World1 then
pcall(function()
local bjuL=(game:GetService((kkVhw[2388]))).LocalPlayer.Data.Level.Value;
if bjuL>=(0x33f4//0x13)and World1 then
if(game:GetService((kkVhw[2389]))).Map.Ice.Door.CanCollide==(((1+1)==0x1))and
(game:GetService((kkVhw[2390]))).Map.Ice.Door.Transparency==(0x2d9-0x2d8)then
local A3IX=CFrame.new((4849.29883+0x0),(5.65138149*2/2),(719.611877+0x0));
repeat
TweenPlayer(A3IX);
wait();
until(A3IX.Position-
(game:GetService((kkVhw[2391]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x78-0x75)or
_G.Settings.Items[(kkVhw[2392])]==((not(0x0==0x0)));
wait((1.1*2/2));
(game:GetService((kkVhw[2393]))).Remotes.CommF_:InvokeServer((kkVhw[2394]),
(kkVhw[2395]));
wait((0.5*1.0));
EquipWeapon((kkVhw[2396]));
repeat
TweenPlayer(CFrame.new((1347.7124*2/2),(37.3751602+0x0),-(1325.6488+0x0)));
wait();
until(Vector3 .new((1347.7124+0x0),(37.3751602*2/2),(-(1325.6488*1.0)))-
(game:GetService((kkVhw[2397]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((3+0x108)-0x108)or
_G.Settings.Items[(kkVhw[2398])]==(((1+1)==0x1));
wait((0.5+0x0));
elseif(game:GetService((kkVhw[2399]))).Map.Ice.Door.CanCollide==(((0x1-0x1)==0x2))and
(game:GetService((kkVhw[2400]))).Map.Ice.Door.Transparency==(0x22-0x21)then
if(game:GetService((kkVhw[2401]))).Enemies:FindFirstChild((kkVhw[2402]))then
for LwY,o8t in pairs((game:GetService((kkVhw[2403]))).Enemies:GetChildren())do
if o8t.Name==(kkVhw[2404])then
if not o8t.Humanoid.Health<=(0x312-0x312)then
if o8t:FindFirstChild((kkVhw[2405]))and o8t:FindFirstChild((kkVhw[2406]))and
o8t.Humanoid.Health>(0x2a1-0x2a1)then
OldCFrameSecond=o8t.HumanoidRootPart.CFrame;
repeat
(game:GetService((kkVhw[2407]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[2408])]);
o8t.Humanoid.WalkSpeed=(0x0-0x0);
o8t.HumanoidRootPart.Size=Vector3 .new((0x4-0x3),(0x1da-0x1d9),(0xfc-0xfb));
o8t.HumanoidRootPart.CFrame=OldCFrameSecond;
TweenPlayer(o8t.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[(kkVhw[2409])]or(not o8t.Parent)or
o8t.Humanoid.Health<=(0xf1-0xf1);
end
else
(game:GetService((kkVhw[2410]))).Remotes.CommF_:InvokeServer(
(kkVhw[2411]));
end
end
end
elseif(game:GetService((kkVhw[2412]))):FindFirstChild((kkVhw[2413]))then
TweenPlayer(
((game:GetService((kkVhw[2414]))):FindFirstChild((kkVhw[2415]))).HumanoidRootPart
.CFrame*CFrame.new((0x28b-0x286),(0x91-0x87),((7+0x18e)-0x18e)));
end
end
end
end);
end
end
end);
if DYBX5(1)~=2396788249 then error(0x62f1) end
GunSwordSection=r9az.ItemsTab:Section({
Title=(kkVhw[2416]),
TextXAlignment=(kkVhw[2417])
});
AutoSuperHumanToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[2418]),
Value=_G.Settings.Items[(kkVhw[2419])],
Callback=function(_i5GF)
_G.Settings.Items[(kkVhw[2420])]=_i5GF;
StopTween(_G.Settings.Items[(kkVhw[2421])]);
(getgenv()).SaveSetting();
end
});
AutoDeathStepToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[2422]),
Value=_G.Settings.Items[(kkVhw[2423])],
Callback=function(_CnZX)
_G.Settings.Items[(kkVhw[2424])]=_CnZX;
StopTween(_G.Settings.Items[(kkVhw[2425])]);
(getgenv()).SaveSetting();
end
});
AutoSharkmanKarateToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[2426]),
Value=_G.Settings.Items[(kkVhw[2427])],
Callback=function(_DmAI)
_G.Settings.Items[(kkVhw[2428])]=_DmAI;
StopTween(_G.Settings.Items[(kkVhw[2429])]);
(getgenv()).SaveSetting();
end
});
AutoElectricClawToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[2430]),
Value=_G.Settings.Items[(kkVhw[2431])],
Callback=function(_CvaMu)
_G.Settings.Items[(kkVhw[2432])]=_CvaMu;
StopTween(_G.Settings.Items[(kkVhw[2433])]);
(getgenv()).SaveSetting();
end
});
AutoDragonTalonToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[2434]),
Value=_G.Settings.Items[(kkVhw[2435])],
Callback=function(_joHJi)
_G.Settings.Items[(kkVhw[2436])]=_joHJi;
StopTween(_G.Settings.Items[(kkVhw[2437])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(2)~=3888998384 then error(0x59fb) end
AutoGodHumanToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[2438]),
Value=_G.Settings.Items[(kkVhw[2439])],
Callback=function(_PE9tl)
_G.Settings.Items[(kkVhw[2440])]=_PE9tl;
StopTween(_G.Settings.Items[(kkVhw[2441])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while task.wait((0.2*1.0))do
if _G.Settings.Items[(kkVhw[2442])]then
pcall(function()
if(game:GetService((kkVhw[2443]))).LocalPlayer.Character:FindFirstChild((kkVhw[2444]))or
(game:GetService((kkVhw[2445]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2446]))or
(game:GetService((kkVhw[2447]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2448]))or
(game:GetService((kkVhw[2449]))).LocalPlayer.Character:FindFirstChild((kkVhw[2450]))or
(game:GetService((kkVhw[2451]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2452]))or
(game:GetService((kkVhw[2453]))).LocalPlayer.Character:FindFirstChild((kkVhw[2454]))or
(game:GetService((kkVhw[2455]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2456]))or
(game:GetService((kkVhw[2457]))).LocalPlayer.Character:FindFirstChild((kkVhw[2458]))or
(game:GetService((kkVhw[2459]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2460]))or
(game:GetService((kkVhw[2461]))).LocalPlayer.Character:FindFirstChild((kkVhw[2462]))or
(game:GetService((kkVhw[2463]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2464]))or
(game:GetService((kkVhw[2465]))).LocalPlayer.Character:FindFirstChild((kkVhw[2466]))or
(game:GetService((kkVhw[2467]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2468]))or
(game:GetService((kkVhw[2469]))).LocalPlayer.Character:FindFirstChild((kkVhw[2470]))or
(game:GetService((kkVhw[2471]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2472]))or
(game:GetService((kkVhw[2473]))).LocalPlayer.Character:FindFirstChild((kkVhw[2474]))or
(game:GetService((kkVhw[2475]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2476]))or
(game:GetService((kkVhw[2477]))).LocalPlayer.Character:FindFirstChild((kkVhw[2478]))or
(game:GetService((kkVhw[2479]))).LocalPlayer.Character:FindFirstChild((kkVhw[2480]))or
(game:GetService((kkVhw[2481]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2482]))then
if(game:GetService((kkVhw[2483]))).Remotes.CommF_:InvokeServer((kkVhw[2484]),((not(0x1==0x0))))==(0x9-0x8)then
if(game:GetService((kkVhw[2485]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2486]))and
((game:GetService((kkVhw[2487]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2488]))).Level.Value>=
(0x4e6-0x356)or(game:GetService((kkVhw[2489]))).LocalPlayer.Character:FindFirstChild((kkVhw[2490]))and
((game:GetService((kkVhw[2491]))).LocalPlayer.Character:FindFirstChild((kkVhw[2492]))).Level
.Value>=(0x98*0x2+0x60)then
(game:GetService((kkVhw[2493]))).Remotes.CommF_:InvokeServer((kkVhw[2494]));
end
else
_HSRws:Notify({
Title=(kkVhw[2495]),
Content=(kkVhw[2496]),
Icon=(kkVhw[2497]),
Duration=(0xaa-0xa5)
});
end
if(game:GetService((kkVhw[2498]))).Remotes.CommF_:InvokeServer((kkVhw[2499]),(((0x1+0x0)==0x1)))==(0x22-0x21)then
if(game:GetService((kkVhw[2500]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2501]))and
((game:GetService((kkVhw[2502]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2503]))).Level.Value>=
(0x445-0x2b5)or(game:GetService((kkVhw[2504]))).LocalPlayer.Character:FindFirstChild((kkVhw[2505]))and
((game:GetService((kkVhw[2506]))).LocalPlayer.Character:FindFirstChild((kkVhw[2507]))).Level
.Value>=(0x46*0x2+0x104)then
(game:GetService((kkVhw[2508]))).Remotes.CommF_:InvokeServer((kkVhw[2509]));
end
else
_HSRws:Notify({
Title=(kkVhw[2510]),
Content=(kkVhw[2511]),
Icon=(kkVhw[2512]),
Duration=((5+0x1c7)-0x1c7)
});
end
if(game:GetService((kkVhw[2513]))).Remotes.CommF_:InvokeServer((kkVhw[2514]),(((2-1)==0x1)))==
(0x1f-0x1e)then
if(game:GetService((kkVhw[2515]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2516]))and
((game:GetService((kkVhw[2517]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2518]))).Level
.Value>=((400+0x27b)-0x27b)or
(game:GetService((kkVhw[2519]))).LocalPlayer.Character:FindFirstChild((kkVhw[2520]))and
((game:GetService((kkVhw[2521]))).LocalPlayer.Character:FindFirstChild((kkVhw[2522]))).Level
.Value>=(0x3390-0x3200)then
(game:GetService((kkVhw[2523]))).Remotes.CommF_:InvokeServer((kkVhw[2524]));
end
else
_HSRws:Notify({
Title=(kkVhw[2525]),
Content=(kkVhw[2526]),
Icon=(kkVhw[2527]),
Duration=(0x268-0x263)
});
end
if(game:GetService((kkVhw[2528]))).Remotes.CommF_:InvokeServer((kkVhw[2529]),((1<2)))==(0x1d0-0x1cf)then
if(game:GetService((kkVhw[2530]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2531]))and
((game:GetService((kkVhw[2532]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2533]))).Level
.Value>=(0x6b*0x2+0xba)or
(game:GetService((kkVhw[2534]))).LocalPlayer.Character:FindFirstChild((kkVhw[2535]))and
((game:GetService((kkVhw[2536]))).LocalPlayer.Character:FindFirstChild((kkVhw[2537]))).Level
.Value>=(0x4f9-0x369)then
(game:GetService((kkVhw[2538]))).Remotes.CommF_:InvokeServer((kkVhw[2539]));
end
else
_HSRws:Notify({
Title=(kkVhw[2540]),
Content=(kkVhw[2541]),
Icon=(kkVhw[2542]),
Duration=(0xb4-0xaf)
});
end
if(game:GetService((kkVhw[2543]))).Remotes.CommF_:InvokeServer((kkVhw[2544]),((0x0==0x0)))==(0x1e-0x1d)then
if(game:GetService((kkVhw[2545]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2546]))and
((game:GetService((kkVhw[2547]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2548]))).Level
.Value>=((400+0xf2)-0xf2)or
(game:GetService((kkVhw[2549]))).LocalPlayer.Character:FindFirstChild((kkVhw[2550]))and
((game:GetService((kkVhw[2551]))).LocalPlayer.Character:FindFirstChild((kkVhw[2552]))).Level
.Value>=((400+0x89)-0x89)then
if string.find((game:GetService((kkVhw[2553]))).Remotes.CommF_:InvokeServer(
(kkVhw[2554]),(((2-1)==0x1))),(kkVhw[2555]))then
_HSRws:Notify({
Title=(kkVhw[2556]),
Content=(kkVhw[2557]),
Icon=(kkVhw[2558]),
Duration=(0xbe//0x26)
});
else
(game:GetService((kkVhw[2559]))).Remotes.CommF_:InvokeServer((kkVhw[2560]));
end
end
else
_HSRws:Notify({
Title=(kkVhw[2561]),
Content=(kkVhw[2562]),
Icon=(kkVhw[2563]),
Duration=(0x386-0x381)
});
end
else
(game:GetService((kkVhw[2564]))).Remotes.CommF_:InvokeServer((kkVhw[2565]));
end
end);
end
end
end);
if(((waqrR(870,2366,1)%33)==0x13))then end
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Items[(kkVhw[2566])]then
if(game:GetService((kkVhw[2567]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2568]))or
(game:GetService((kkVhw[2569]))).LocalPlayer.Character:FindFirstChild((kkVhw[2570]))or
(game:GetService((kkVhw[2571]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2572]))or
(game:GetService((kkVhw[2573]))).LocalPlayer.Character:FindFirstChild((kkVhw[2574]))then
if(game:GetService((kkVhw[2575]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2576]))and
((game:GetService((kkVhw[2577]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2578]))).Level.Value>=(0x2a30-0x28a0)then
(game:GetService((kkVhw[2579]))).Remotes.CommF_:InvokeServer((kkVhw[2580]));
_G.Settings.Main[(kkVhw[2581])]=(kkVhw[2582]);
end
if(game:GetService((kkVhw[2583]))).LocalPlayer.Character:FindFirstChild((kkVhw[2584]))and
((game:GetService((kkVhw[2585]))).LocalPlayer.Character:FindFirstChild((kkVhw[2586]))).Level.Value>=
(0x215-0x85)then
(game:GetService((kkVhw[2587]))).Remotes.CommF_:InvokeServer((kkVhw[2588]));
_G.Settings.Main[(kkVhw[2589])]=(kkVhw[2590]);
end
if(game:GetService((kkVhw[2591]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2592]))and
((game:GetService((kkVhw[2593]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2594]))).Level.Value<=(0x83*0x2+0x89)then
_G.Settings.Main[(kkVhw[2595])]=(kkVhw[2596]);
end
else
(game:GetService((kkVhw[2597]))).Remotes.CommF_:InvokeServer((kkVhw[2598]),(kkVhw[2599]),(kkVhw[2600]));
end
end
end
end);
if(((waqrR(2778,3797,5)%86)==0x3d))then end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Items[(kkVhw[2601])]then
(game:GetService((kkVhw[2602]))).Remotes.CommF_:InvokeServer((kkVhw[2603]));
if string.find((game:GetService((kkVhw[2604]))).Remotes.CommF_:InvokeServer((kkVhw[2605])),
(kkVhw[2606]))then
if(game:GetService((kkVhw[2607]))).LocalPlayer.Character:FindFirstChild((kkVhw[2608]))or
(game:GetService((kkVhw[2609]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2610]))then
TweenPlayer(CFrame.new(-(2604.6958+0x0),(239.432526*2/2),-(10315.1982*2/2),(0.0425701365+0x0),(0xd1-0xd1),-(0.999093413*2/2),(0x21-0x21),(0x16-0x15),
(0x228-0x228),(0.999093413+0x0),(0x0-0x0),(0.0425701365*2/2)));
(game:GetService((kkVhw[2611]))).Remotes.CommF_:InvokeServer((kkVhw[2612]));
elseif(game:GetService((kkVhw[2613]))).LocalPlayer.Character:FindFirstChild((kkVhw[2614]))and
((game:GetService((kkVhw[2615]))).LocalPlayer.Character:FindFirstChild((kkVhw[2616]))).Level
.Value>=(0x2a1-0x111)then
else
Ms=(kkVhw[2617]);
if(game:GetService((kkVhw[2618]))).Enemies:FindFirstChild(Ms)then
for _xsG6,_CS3U in pairs((game:GetService((kkVhw[2619]))).Enemies:GetChildren())do
if _CS3U.Name==Ms then
OldCFrameShark=_CS3U.HumanoidRootPart.CFrame;
repeat
(game:GetService((kkVhw[2620]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[2621])]);
_CS3U.Humanoid.WalkSpeed=(0xfd-0xfd);
_CS3U.HumanoidRootPart.Size=Vector3 .new((0x2fb-0x2fa),(0x1f9-0x1f8),(0x14-0x13));
_CS3U.HumanoidRootPart.CFrame=OldCFrameShark;
TweenPlayer(_CS3U.HumanoidRootPart.CFrame*CFrame.new((0xdc-0xda),(0x1a1-0x18d),(0x2fa-0x2f8)));
Attack();
until not _CS3U.Parent or _CS3U.Humanoid.Health<=(0x322-0x322)or
_G.Settings.Items[(kkVhw[2622])]==(((0x1-0x1)==0x2))or
(game:GetService((kkVhw[2623]))).LocalPlayer.Character:FindFirstChild((kkVhw[2624]))or
(game:GetService((kkVhw[2625]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2626]));
end
end
else
TweenPlayer(CFrame.new(-(3570.18652+0x0),(123.328949+0x0),-(11555.9072+0x0),(0.465199202+0x0),
-(1.3857326e-8*2/2),(0.885206044+0x0),(4.0332897e-9*1.0),(0x19c-0x19b),(1.35347511e-8+0x0),
-(0.885206044+0x0),-(2.72606271e-9*1.0),(0.465199202*1.0)));
wait((0x42-0x3f));
end
end
else
(game:GetService((kkVhw[2627]))).Remotes.CommF_:InvokeServer((kkVhw[2628]));
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Items[(kkVhw[2629])]then
if(game:GetService((kkVhw[2630]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2631]))or
(game:GetService((kkVhw[2632]))).LocalPlayer.Character:FindFirstChild((kkVhw[2633]))or
(game:GetService((kkVhw[2634]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2635]))or
(game:GetService((kkVhw[2636]))).LocalPlayer.Character:FindFirstChild((kkVhw[2637]))then
if(game:GetService((kkVhw[2638]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2639]))and
((game:GetService((kkVhw[2640]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2641]))).Level.Value>=(0x19a-0xa)then
(game:GetService((kkVhw[2642]))).Remotes.CommF_:InvokeServer((kkVhw[2643]));
_G.Settings.Main[(kkVhw[2644])]=(kkVhw[2645]);
end
if(game:GetService((kkVhw[2646]))).LocalPlayer.Character:FindFirstChild((kkVhw[2647]))and
((game:GetService((kkVhw[2648]))).LocalPlayer.Character:FindFirstChild((kkVhw[2649]))).Level.Value>=
(0x1f40-0x1db0)then
(game:GetService((kkVhw[2650]))).Remotes.CommF_:InvokeServer((kkVhw[2651]));
_G.Settings.Main[(kkVhw[2652])]=(kkVhw[2653]);
end
if(game:GetService((kkVhw[2654]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2655]))and
((game:GetService((kkVhw[2656]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2657]))).Level.Value<=(0x43a-0x2ab)then
_G.Settings.Main[(kkVhw[2658])]=(kkVhw[2659]);
end
else
(game:GetService((kkVhw[2660]))).Remotes.CommF_:InvokeServer((kkVhw[2661]));
end
end
if _G.Settings.Items[(kkVhw[2662])]then
if(game:GetService((kkVhw[2663]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2664]))or
(game:GetService((kkVhw[2665]))).LocalPlayer.Character:FindFirstChild((kkVhw[2666]))then
if(game:GetService((kkVhw[2667]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2668]))or
(game:GetService((kkVhw[2669]))).LocalPlayer.Character:FindFirstChild((kkVhw[2670]))and
((game:GetService((kkVhw[2671]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2672]))).Level.Value>=(0x78*0x2+0xa0)or
((game:GetService((kkVhw[2673]))).LocalPlayer.Character:FindFirstChild((kkVhw[2674]))).Level.Value>=
(0x1f40-0x1db0)then
if _G.Settings.Main[(kkVhw[2675])]==(((1+1)==0x1))then
repeat
(game:GetService((kkVhw[2676]))).Heartbeat:wait();
TweenPlayer(CFrame.new(-(10371.4717*1.0),(330.764496*1.0),-(10131.4199*1.0)));
until not _G.Settings.Items[(kkVhw[2677])]or
((game:GetService((kkVhw[2678]))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717*1.0)),(330.764496*1.0),(-(10131.4199+0x0)))).Position).Magnitude<=(0x190//0x28);
(game:GetService((kkVhw[2679]))).Remotes.CommF_:InvokeServer((kkVhw[2680]),
(kkVhw[2681]));
wait((0x1a-0x18));
repeat
task.wait();
TweenPlayer(CFrame.new(-(12550.532226563*2/2),(336.22631835938+0x0),-(7510.4233398438*2/2)));
until not _G.Settings.Items[(kkVhw[2682])]or
((game:GetService((kkVhw[2683]))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(12550.532226563*2/2)),(336.22631835938+0x0),(-(7510.4233398438*1.0)))).Position).Magnitude<=
(0x2*0x2+0x6);
wait(((1+0x128)-0x128));
repeat
task.wait();
TweenPlayer(CFrame.new(-(10371.4717+0x0),(330.764496+0x0),-(10131.4199+0x0)));
until not _G.Settings.Items[(kkVhw[2684])]or
((game:GetService((kkVhw[2685]))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717*1.0)),(330.764496+0x0),(-(10131.4199+0x0)))).Position).Magnitude<=(0x301-0x2f7);
wait((0x21e-0x21d));
(game:GetService((kkVhw[2686]))).Remotes.CommF_:InvokeServer((kkVhw[2687]));
elseif _G.Settings.Main[(kkVhw[2688])]==((0x0==0x0))then
_G.Settings.Main[(kkVhw[2689])]=((not(0x0==0x0)));
wait((0x23c-0x23b));
repeat
task.wait();
TweenPlayer(CFrame.new(-(10371.4717*2/2),(330.764496*1.0),-(10131.4199*1.0)));
until not _G.Settings.Items[(kkVhw[2690])]or
((game:GetService((kkVhw[2691]))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717*1.0)),(330.764496+0x0),(-(10131.4199*2/2)))).Position).Magnitude<=(0x190-0x186);
(game:GetService((kkVhw[2692]))).Remotes.CommF_:InvokeServer((kkVhw[2693]),
(kkVhw[2694]));
wait((0x46//0x23));
repeat
task.wait();
TweenPlayer(CFrame.new(-(12550.532226563*2/2),(336.22631835938+0x0),-(7510.4233398438+0x0)));
until not _G.Settings.Items[(kkVhw[2695])]or
((game:GetService((kkVhw[2696]))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(12550.532226563*2/2)),(336.22631835938+0x0),(-(7510.4233398438+0x0)))).Position).Magnitude<=
(0x4*0x2+0x2);
wait((0xc0-0xbf));
repeat
task.wait();
TweenPlayer(CFrame.new(-(10371.4717*2/2),(330.764496+0x0),-(10131.4199*2/2)));
until not _G.Settings.Items[(kkVhw[2697])]or
((game:GetService((kkVhw[2698]))).LocalPlayer.Character.HumanoidRootPart.Position-
(CFrame.new((-(10371.4717+0x0)),(330.764496+0x0),(-(10131.4199+0x0)))).Position).Magnitude<=(0x17a-0x170);
wait((0x1c5-0x1c4));
(game:GetService((kkVhw[2699]))).Remotes.CommF_:InvokeServer((kkVhw[2700]));
_G.Settings.Main[(kkVhw[2701])]=(kkVhw[2702]);
wait((0.1+0x0));
_G.Settings.Main[(kkVhw[2703])]=((not(0x1==0x0)));
end
end
end
end
end
end);
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[(kkVhw[2704])]then
if(game:GetService((kkVhw[2705]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2706]))or
(game:GetService((kkVhw[2707]))).LocalPlayer.Character:FindFirstChild((kkVhw[2708]))or
(game:GetService((kkVhw[2709]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2710]))or
(game:GetService((kkVhw[2711]))).LocalPlayer.Character:FindFirstChild((kkVhw[2712]))then
if(game:GetService((kkVhw[2713]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2714]))and
((game:GetService((kkVhw[2715]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2716]))).Level.Value>=((450+0x325)-0x325)then
(game:GetService((kkVhw[2717]))).Remotes.CommF_:InvokeServer((kkVhw[2718]));
_G.Settings.Main[(kkVhw[2719])]=(kkVhw[2720]);
end
if(game:GetService((kkVhw[2721]))).LocalPlayer.Character:FindFirstChild((kkVhw[2722]))and
((game:GetService((kkVhw[2723]))).LocalPlayer.Character:FindFirstChild((kkVhw[2724]))).Level.Value>=(0x37d-0x1bb)then
(game:GetService((kkVhw[2725]))).Remotes.CommF_:InvokeServer((kkVhw[2726]));
_G.Settings.Main[(kkVhw[2727])]=(kkVhw[2728]);
end
if(game:GetService((kkVhw[2729]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2730]))and
((game:GetService((kkVhw[2731]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2732]))).Level.Value<=(0x2f1-0x130)then
_G.Settings.Main[(kkVhw[2733])]=(kkVhw[2734]);
end
else
(game:GetService((kkVhw[2735]))).Remotes.CommF_:InvokeServer((kkVhw[2736]));
end
end
end
end);
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Items[(kkVhw[2737])]then
if game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2738]))or
game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2739]))and
(game:GetService((kkVhw[2740]))).LocalPlayer.Data.Beli.Value>=(0x3dcc50-0x3b8260)then
UnEquipWeapon((kkVhw[2741]));
wait((0.1*2/2));
(game:GetService((kkVhw[2742]))).Remotes.CommF_:InvokeServer((kkVhw[2743]));
end
if game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2744]))or
game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2745]))then
_G.Settings.Main[(kkVhw[2746])]=(kkVhw[2747]);
end
if game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2748]))or
game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2749]))or
game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2750]))or
game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2751]))or
game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2752]))or
game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2753]))or
game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2754]))or
game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2755]))then
if game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2756]))and
(game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2757]))).Level.Value<=(0x2eb8//0x28)then
_G.Settings.Main[(kkVhw[2758])]=(kkVhw[2759]);
end
if game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2760]))and
(game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2761]))).Level.Value<=(0x1d*0x2+0xf1)then
_G.Settings.Main[(kkVhw[2762])]=(kkVhw[2763]);
end
if game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2764]))and
(game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2765]))).Level.Value<=(0x82d//0x7)then
_G.Settings.Main[(kkVhw[2766])]=(kkVhw[2767]);
end
if game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2768]))and
(game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2769]))).Level.Value<=(0x406-0x2db)then
_G.Settings.Main[(kkVhw[2770])]=(kkVhw[2771]);
end
if game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2772]))and
(game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2773]))).Level.Value>=(0x26ac//0x21)and
(game:GetService((kkVhw[2774]))).LocalPlayer.Data.Beli.Value>=(0x496d1-0x2f1)then
UnEquipWeapon((kkVhw[2775]));
wait((0.1*1.0));
(game:GetService((kkVhw[2776]))).Remotes.CommF_:InvokeServer((kkVhw[2777]));
end
if game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2778]))and
(game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2779]))).Level.Value>=(0x17a-0x4e)and
(game:GetService((kkVhw[2780]))).LocalPlayer.Data.Beli.Value>=((300000+0x10c)-0x10c)then
UnEquipWeapon((kkVhw[2781]));
wait((0.1+0x0));
(game:GetService((kkVhw[2782]))).Remotes.CommF_:InvokeServer((kkVhw[2783]));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2784]))and
(game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2785]))).Level.Value>=(0x2b*0x2+0xd6)and
(game:GetService((kkVhw[2786]))).LocalPlayer.Data.Beli.Value>=(0xcdfe60//0x12)then
UnEquipWeapon((kkVhw[2787]));
wait((0.1*1.0));
(game:GetService((kkVhw[2788]))).Remotes.CommF_:InvokeServer((kkVhw[2789]));
end
if game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2790]))and
(game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2791]))).Level.Value>=(0x1644-0x1518)and
(game:GetService((kkVhw[2792]))).LocalPlayer.Data.Beli.Value>=(0xb7319-0x169)then
UnEquipWeapon((kkVhw[2793]));
wait((0.1+0x0));
(game:GetService((kkVhw[2794]))).Remotes.CommF_:InvokeServer((kkVhw[2795]));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2796]))and
(game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2797]))).Level.Value>=(0x1518-0x13ec)and
(game:GetService((kkVhw[2798]))).Localplayer.Data.Fragments.Value>=(0x901-0x325)then
UnEquipWeapon((kkVhw[2799]));
wait((0.1*1.0));
(game:GetService((kkVhw[2800]))).Remotes.CommF_:InvokeServer((kkVhw[2801]),
(kkVhw[2802]),(kkVhw[2803]));
(game:GetService((kkVhw[2804]))).Remotes.CommF_:InvokeServer((kkVhw[2805]),
(kkVhw[2806]),(kkVhw[2807]));
end
if game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2808]))and
(game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2809]))).Level.Value>=(0xbb8//0xa)and
(game:GetService((kkVhw[2810]))).Localplayer.Data.Fragments.Value>=(0x7f5-0x219)then
UnEquipWeapon((kkVhw[2811]));
wait((0.1+0x0));
(game:GetService((kkVhw[2812]))).Remotes.CommF_:InvokeServer((kkVhw[2813]),
(kkVhw[2814]),(kkVhw[2815]));
(game:GetService((kkVhw[2816]))).Remotes.CommF_:InvokeServer((kkVhw[2817]),
(kkVhw[2818]),(kkVhw[2819]));
end
if game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2820]))and
(game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[2821]))).Level.Value>=((300+0x16)-0x16)and
(game:GetService((kkVhw[2822]))).LocalPlayer.Data.Beli.Value>=(0x880f6*0x2+0x1cc4d4)then
UnEquipWeapon((kkVhw[2823]));
wait((0.1*2/2));
(game:GetService((kkVhw[2824]))).Remotes.CommF_:InvokeServer((kkVhw[2825]));
end
if game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2826]))and
(game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2827]))).Level.Value>=(0x258-0x12c)and
(game:GetService((kkVhw[2828]))).LocalPlayer.Data.Beli.Value>=(0x112a880-0xe4e1c0)then
UnEquipWeapon((kkVhw[2829]));
wait((0.1*1.0));
(game:GetService((kkVhw[2830]))).Remotes.CommF_:InvokeServer((kkVhw[2831]));
end
end
end
end
end);
end);
GunSwordSection=r9az.ItemsTab:Section({
Title=(kkVhw[2832]),
TextXAlignment=(kkVhw[2833])
});
AutoGetSaberToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[2834]),
Desc=(kkVhw[2835]),
Value=_G.Settings.Items[(kkVhw[2836])],
Callback=function(Jt6)
_G.Settings.Items[(kkVhw[2837])]=Jt6;
StopTween(_G.Settings.Items[(kkVhw[2838])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(3)~=4255686991 then error(0xfbfe) end
spawn(function()
while task.wait((0.2*1.0))do
if _G.Settings.Items[(kkVhw[2839])]and World1 and game.Players.LocalPlayer.Data.Level.Value>=(0xfa0-0xed8)then
pcall(function()
if(game:GetService((kkVhw[2840]))).Map.Jungle.Final.Part.Transparency==(0x1d3-0x1d3)then
if(game:GetService((kkVhw[2841]))).Map.Jungle.QuestPlates.Door.Transparency==(0x2f2-0x2f2)then
if((CFrame.new((-(1612.55884*1.0)),(36.9774132*2/2),(148.719543*2/2),(0.37091279+0x0),(3.0717151e-9*1.0),
(-(0.928667724*1.0)),(3.97099491e-8*1.0),(0x311-0x310),(1.91679348e-8*1.0),(0.928667724*2/2),
(-(4.39869794e-8*1.0)),(0.37091279*2/2))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x8fc-0x898)then
TweenPlayer((game:GetService((kkVhw[2842]))).LocalPlayer.Character.HumanoidRootPart.CFrame);
wait((0x326-0x325));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService((kkVhw[2843]))).Map.Jungle.QuestPlates.Plate1 .Button.CFrame;
wait((0x9-0x8));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService((kkVhw[2844]))).Map.Jungle.QuestPlates.Plate2 .Button.CFrame;
wait(((1+0x1f1)-0x1f1));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService((kkVhw[2845]))).Map.Jungle.QuestPlates.Plate3 .Button.CFrame;
wait((0x222-0x221));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService((kkVhw[2846]))).Map.Jungle.QuestPlates.Plate4 .Button.CFrame;
wait((0x2fe-0x2fd));
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=
(game:GetService((kkVhw[2847]))).Map.Jungle.QuestPlates.Plate5 .Button.CFrame;
wait((0x6f-0x6e));
else
TweenPlayer(CFrame.new(-(1612.55884*1.0),(36.9774132+0x0),(148.719543+0x0),(0.37091279*1.0),(3.0717151e-9*1.0),
-(0.928667724+0x0),(3.97099491e-8*2/2),(0x1a8-0x1a7),(1.91679348e-8*2/2),(0.928667724+0x0),
-(4.39869794e-8*2/2),(0.37091279+0x0)));
end
elseif(game:GetService((kkVhw[2848]))).Map.Desert.Burn.Part.Transparency==(0x147-0x147)then
if(game:GetService((kkVhw[2849]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[2850]))or
game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[2851]))then
EquipWeapon((kkVhw[2852]));
TweenPlayer(CFrame.new((1114.61475*1.0),(5.04679728*1.0),(4350.22803*1.0),-(0.648466587*2/2),
-(1.28799094e-9*2/2),(0.761243105*2/2),-(5.70652914e-10*1.0),((1+0xf5)-0xf5),(1.20584542e-9+0x0),
-(0.761243105*2/2),(3.47544882e-10*1.0),-(0.648466587*2/2)));
else
TweenPlayer(CFrame.new(-(1610.00757*1.0),(11.5049858*2/2),(164.001587+0x0),(0.984807551*1.0),-(0.167722285+0x0),
-(0.0449818149*2/2),(0.17364943+0x0),(0.951244235*1.0),(0.254912198+0x0),(0.0000342372805*2/2),-(0.258850515*1.0),
(0.965917408*1.0)));
end
elseif(game:GetService((kkVhw[2853]))).Remotes.CommF_:InvokeServer((kkVhw[2854]),
(kkVhw[2855]))~=(0x86-0x86)then
(game:GetService((kkVhw[2856]))).Remotes.CommF_:InvokeServer((kkVhw[2857]),(kkVhw[2858]));
wait((0.5+0x0));
EquipWeapon((kkVhw[2859]));
wait((0.5+0x0));
(game:GetService((kkVhw[2860]))).Remotes.CommF_:InvokeServer((kkVhw[2861]),
(kkVhw[2862]),(game:GetService((kkVhw[2863]))).LocalPlayer.Character.Cup);
wait((0x94-0x94));
(game:GetService((kkVhw[2864]))).Remotes.CommF_:InvokeServer((kkVhw[2865]),(kkVhw[2866]));
elseif(game:GetService((kkVhw[2867]))).Remotes.CommF_:InvokeServer((kkVhw[2868]),
(kkVhw[2869]))==nil then
(game:GetService((kkVhw[2870]))).Remotes.CommF_:InvokeServer((kkVhw[2871]),(kkVhw[2872]));
elseif(game:GetService((kkVhw[2873]))).Remotes.CommF_:InvokeServer((kkVhw[2874]),
(kkVhw[2875]))==(0x279-0x279)then
if(game:GetService((kkVhw[2876]))).Enemies:FindFirstChild((kkVhw[2877]))or
(game:GetService((kkVhw[2878]))):FindFirstChild((kkVhw[2879]))then
TweenPlayer(CFrame.new(-(2967.59521*1.0),-(4.91089821+0x0),(5328.70703*1.0),(0.342208564*1.0),-(0.0227849055*1.0),
(0.939347804+0x0),(0.0251603816+0x0),(0.999569714*2/2),(0.0150796166*1.0),-(0.939287126+0x0),(0.0184739735+0x0),
(0.342634559*1.0)));
for VHJ,_cXC2 in pairs((game:GetService((kkVhw[2880]))).Enemies:GetChildren())do
if _cXC2 .Name==(kkVhw[2881])then
if(game:GetService((kkVhw[2882]))).Enemies:FindFirstChild(
(kkVhw[2883]))then
if _cXC2:FindFirstChild((kkVhw[2884]))and _cXC2:FindFirstChild((kkVhw[2885]))and
_cXC2 .Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService((kkVhw[2886]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[2887])]);
_cXC2 .Humanoid.WalkSpeed=(0x1a7-0x1a7);
_cXC2 .HumanoidRootPart.Size=Vector3 .new((0x2ce-0x2cd),(0x2a-0x29),(0x1cc-0x1cb));
TweenPlayer(_cXC2 .HumanoidRootPart.CFrame*Pos);
Attack();
until _cXC2 .Humanoid.Health<=(0x318-0x318)or(not _G.Settings.Items[(kkVhw[2888])]);
end
end
if(game:GetService((kkVhw[2889]))):FindFirstChild((kkVhw[2890]))then
TweenPlayer(
((game:GetService((kkVhw[2891]))):FindFirstChild((kkVhw[2892]))).HumanoidRootPart
.CFrame*Pos);
end
end
end
end
elseif(game:GetService((kkVhw[2893]))).Remotes.CommF_:InvokeServer((kkVhw[2894]),
(kkVhw[2895]))==(0x321-0x320)then
(game:GetService((kkVhw[2896]))).Remotes.CommF_:InvokeServer((kkVhw[2897]),(kkVhw[2898]));
wait((0.5*2/2));
EquipWeapon((kkVhw[2899]));
wait((0.5+0x0));
TweenPlayer(CFrame.new(-(1404.91504*2/2),(29.9773273*2/2),(3.80598116*1.0),(0.876514494+0x0),(5.66906877e-9*2/2),
(0.481375456*1.0),(2.53851997e-8*1.0),(0x260-0x25f),-(5.79995607e-8*2/2),-(0.481375456+0x0),(6.30572643e-8+0x0),
(0.876514494*1.0)));
end
elseif(game:GetService((kkVhw[2900]))).Enemies:FindFirstChild((kkVhw[2901]))or
(game:GetService((kkVhw[2902]))):FindFirstChild((kkVhw[2903]))then
for gyKA,j2u in pairs((game:GetService((kkVhw[2904]))).Enemies:GetChildren())do
if j2u:FindFirstChild((kkVhw[2905]))and j2u:FindFirstChild((kkVhw[2906]))and j2u.Humanoid.Health>
(0x1e0-0x1e0)then
if j2u.Name==(kkVhw[2907])then
repeat
(game:GetService((kkVhw[2908]))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[(kkVhw[2909])]);
TweenPlayer(j2u.HumanoidRootPart.CFrame*Pos);
j2u.HumanoidRootPart.Size=Vector3 .new((0x22-0x21),(0x13-0x12),(0x1b4-0x1b3));
j2u.HumanoidRootPart.Transparency=(0x5c-0x5b);
j2u.Humanoid.JumpPower=(0xbf-0xbf);
j2u.Humanoid.WalkSpeed=((0+0x11e)-0x11e);
PosMon=j2u.HumanoidRootPart.CFrame;
MonFarm=j2u.Name;
Attack();
until j2u.Humanoid.Health<=(0xa8-0xa8)or(not _G.Settings.Items[(kkVhw[2910])]);
if j2u.Humanoid.Health<=(0x2c-0x2c)then
(game:GetService((kkVhw[2911]))).Remotes.CommF_:InvokeServer(
(kkVhw[2912]),(kkVhw[2913]));
end
end
end
end
end
end);
end
end
end);
AutoBuddySwordToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[2914]),
Desc=(kkVhw[2915]),
Value=_G.Settings.Items[(kkVhw[2916])],
Callback=function(_Dr0K)
_G.Settings.Items[(kkVhw[2917])]=_Dr0K;
StopTween(_G.Settings.Items[(kkVhw[2918])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[(kkVhw[2919])]and World3 then
pcall(function()
if(game:GetService((kkVhw[2920]))).Enemies:FindFirstChild((kkVhw[2921]))then
for ESCsu,_yb3 in pairs((game:GetService((kkVhw[2922]))).Enemies:GetChildren())do
if _yb3 .Name==(kkVhw[2923])then
if _yb3:FindFirstChild((kkVhw[2924]))and _yb3:FindFirstChild((kkVhw[2925]))and
_yb3 .Humanoid.Health>((0+0x1dc)-0x1dc)then
repeat
(game:GetService((kkVhw[2926]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[2927])]);
_yb3 .Humanoid.WalkSpeed=(0x134-0x134);
_yb3 .HumanoidRootPart.Size=Vector3 .new(((1+0x152)-0x152),(0x94-0x93),(0x1eb-0x1ea));
TweenPlayer(_yb3 .HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[(kkVhw[2928])]or(not _yb3 .Parent)or _yb3 .Humanoid.Health<=
(0x1df-0x1df);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[(kkVhw[2929])]);
TweenPlayer(CFrame.new(-(731.2034301757812*1.0),(381.5658874511719*1.0),-(11198.4951171875*2/2)));
end
end);
end
end
end);
if DYBX5(0)~=1598147304 then error(0x2df3) end
function CheckItemCount(Cg2b,_Sw5)
for ErFKm,tD8W in next,game.ReplicatedStorage.Remotes.CommF_:InvokeServer((kkVhw[2930]))do
if tD8W.Name==Cg2b and tD8W.Count>=_Sw5 then
return(((0x1+0x0)==0x1));
end
end
return((2<1));
end
if DYBX5(1)~=2396788249 then error(0xce37) end
function DetectChest()
if DYBX5(2)~=3888998384 then error(0x8a98) end
local TLI=math.huge;
local XZivm;
for Tin9,_w4r in pairs(game.Workspace:GetChildren())do
if string.match(_w4r.Name,(kkVhw[2931]))then
local Aano=(_w4r.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude;
if(((waqrR(3788,3411,6)%30)==0x12))then end
if Aano<TLI then
TLI=Aano;
XZivm=_w4r;
end
end
end
if not XZivm then
for v5UKN,P3V in next,(game:GetService((kkVhw[2932]))).Map:GetDescendants()do
if P3V:IsA((kkVhw[2933]))and string.find(P3V.Name,(kkVhw[2934]))then
local _IDq=(P3V.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude;
if(((waqrR(3935,128,5)%86)==0x16))then end
if _IDq<TLI then
TLI=_IDq;
if DYBX5(3)~=4255686991 then error(0xf2e2) end
XZivm=P3V;
end
end
end
end
return XZivm;
end
local _rwhY={};
function DetectPartSpawnMob(zrYwu)
local bMx;
if string.find(zrYwu,(kkVhw[2935]))then
bMx=zrYwu:gsub((kkVhw[2936]),"");
end
for _kB8C,fm4 in pairs((game:GetService((kkVhw[2937])))._WorldOrigin.EnemySpawns:GetChildren())do
local LyyuE;
if string.find(fm4 .Name,(kkVhw[2938]))then
LyyuE=fm4 .Name:gsub((kkVhw[2939]),"");
end
if fm4:IsA((kkVhw[2940]))and(LyyuE and LyyuE==zrYwu or zrYwu==fm4 .Name or bMx and fm4 .Name==bMx)then
return fm4;
end
end
for lGxuG,NdW9 in pairs(getnilinstances())do
local ov4;
if(((waqrR(880,1115,3)%31)==0x1b))then end
if string.find(NdW9 .Name,(kkVhw[2941]))then
ov4=NdW9 .Name:gsub((kkVhw[2942]),"");
end
if NdW9:IsA((kkVhw[2943]))and(ov4 and ov4==zrYwu or zrYwu==NdW9 .Name or bMx and NdW9 .Name==bMx)then
return NdW9;
end
end
end
if DYBX5(0)~=1598147304 then error(0x8d1a) end
function TeleportSpawnMob(PfKjm,ElP)
if typeof(PfKjm)==(kkVhw[2944])then
if#_rwhY>=(0x26d-0x269)then
_rwhY={};
if(((waqrR(3550,2521,4)%35)==0xc))then end
return;
end
local RTM;
for YTq,_YPs in next,PfKjm do
if not table.find(_rwhY,_YPs)then
RTM=DetectPartSpawnMob(_YPs);
if DYBX5(1)~=2396788249 then error(0xbf2f) end
repeat
task.wait();
TweenPlayer(RTM.CFrame*CFrame.new((0x2b5-0x2b5),(0x141-0x105),(0x2c6-0x2c6)));
until(RTM.Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(0xdd-0x79)or DetectMob(PfKjm)or
(not ElP);
end
end
else
if DYBX5(2)~=3888998384 then error(0x137a) end
GetPart=DetectPartSpawnMob(PfKjm);
TweenPlayer(GetPart.CFrame*CFrame.new((0x0-0x0),(0x2e0-0x2a4),(0x0-0x0)));
end
end
if DYBX5(3)~=4255686991 then error(0x700a) end
function DetectMob(_zJ48)
local u9X=math.huge;
local _NVdK;
for TsAcm,GNQaX in pairs(game.Workspace.Enemies:GetChildren())do
local bAwO=GNQaX.Name:gsub((kkVhw[2945]),"");
if DYBX5(0)~=1598147304 then error(0x989b) end
if(typeof(_zJ48)==(kkVhw[2946])and(table.find(_zJ48,GNQaX.Name)or table.find(_zJ48,bAwO))or
(GNQaX.Name==_zJ48 or _zJ48==bAwO))and GNQaX:IsA((kkVhw[2947]))and GNQaX:FindFirstChild((kkVhw[2948]))and GNQaX.Humanoid.Health>
(0x6-0x6)and GNQaX:FindFirstChild((kkVhw[2949]))then
local o2AU=(GNQaX.HumanoidRootPart.Position-
(game:GetService((kkVhw[2950]))).LocalPlayer.Character.HumanoidRootPart.Position).magnitude;
if o2AU<u9X then
u9X=o2AU;
_NVdK=GNQaX;
end
end
end
return _NVdK;
end
function DetectRequestSoulGuitar()
if(((waqrR(3984,577,1)%44)==0x18))then end
local _Edk={};
if DYBX5(1)~=2396788249 then error(0x6745) end
local Q8gD;
local _zJJro;
if DYBX5(2)~=3888998384 then error(0x8813) end
if not CheckItemCount((kkVhw[2951]),(0x7d0//0x8))then
_Edk={(kkVhw[2952]),(kkVhw[2953]),(kkVhw[2954]),
(kkVhw[2955])};
Q8gD=(0x108c7b1bf-0x8);
if((waqrR(942,1015,4)%87)>=0x57)then end
_zJJro=(kkVhw[2956]);
elseif not CheckItemCount((kkVhw[2957]),(0x3e80//0x20))then
_Edk={(kkVhw[2958]),(kkVhw[2959]),(kkVhw[2960]),
(kkVhw[2961])};
if(((waqrR(2592,3221,5)%28)==0x12))then end
Q8gD=(0x2b5c8198db-0x29a07c69c8);
_zJJro=(kkVhw[2962]);
end
if DYBX5(3)~=4255686991 then error(0xbcb1) end
return _Edk,Q8gD,_zJJro;
end
local gvb=(game:GetService((kkVhw[2963]))).Remotes.CommF_;
function GuitarPuzzleProgress()
if not gvb:InvokeServer((kkVhw[2964]),(kkVhw[2965]))then
if game.Lighting.Sky.MoonTextureId==(kkVhw[2966])and
(game.Lighting.ClockTime>(0x2*0x2+0xc)or game.Lighting.ClockTime<(0xb4//0x24))then
if(game:GetService((kkVhw[2967]))).LocalPlayer:DistanceFromCharacter(Vector3 .new(-(8654.314453125*1.0),
(140.9499053955078+0x0),(6167.5283203125+0x0)))>(0x60e//0x1f)then
TweenPlayer(CFrame.new(-(8654.314453125*2/2),(140.9499053955078*2/2),(6167.5283203125*2/2)));
end
if(((waqrR(3290,1084,5)%17)==0x1))then end
gvb:InvokeServer((kkVhw[2968]),(0x4e//0x27));
gvb:InvokeServer((kkVhw[2969]),(0x203-0x201),((not(0x1==0x0))));
task.wait((0x1f9-0x1f8));
else
_HSRws:Notify({
Title=(kkVhw[2970]),
Content=(kkVhw[2971]),
Icon=(kkVhw[2972]),
Duration=(0xc3//0x27)
});
if((waqrR(1306,1235,1)%36)>=0x24)then end
Hop();
end
else
if DYBX5(0)~=1598147304 then error(0xa0bc) end
if(game:GetService((kkVhw[2973]))).LocalPlayer.PlayerGui.Main.Dialogue.Visible then
game.VirtualUser:Button1Down(Vector2 .new(((0+0x6c)-0x6c),(0x0-0x0)));
game.VirtualUser:Button1Down(Vector2 .new(((0+0x144)-0x144),(0x1b1-0x1b1)));
end
if DYBX5(1)~=2396788249 then error(0x3f4b) end
if not(gvb:InvokeServer((kkVhw[2974]),(kkVhw[2975]))).Swamp then
if((CFrame.new((-(10171.7607421875+0x0)),(138.62667846679688*1.0),(6008.0654296875*1.0))).Position-
(game:GetService((kkVhw[2976]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>(0x5dc-0x578)then
toTarget((game:GetService((kkVhw[2977]))).LocalPlayer.Character.HumanoidRootPart.Position,
(CFrame.new(-(10171.7607421875*2/2),(138.62667846679688*1.0),(6008.0654296875*2/2))).Position,
CFrame.new(-(10171.7607421875*1.0),(138.62667846679688*1.0)+((20+0x2d1)-0x2d1),(6008.0654296875+0x0)));
elseif CountZombie()==(0xae-0xa8)then
for _ZcA2w,J84l in pairs(game.workspace.Enemies:GetChildren())do
if J84l.Name==(kkVhw[2978])and J84l:FindFirstChild((kkVhw[2979]))and
J84l:FindFirstChild((kkVhw[2980]))and J84l.Humanoid.Health>(0x252-0x252)then
repeat
task.wait();
if(((waqrR(147,1092,6)%88)==0x56))then end
EquipWeapon(_G.Settings.Main[(kkVhw[2981])]);
AutoHaki();
J84l.HumanoidRootPart.Size=Vector3 .new((0x322-0x321),(0x263-0x262),(0x170-0x16f));
PosMon=J84l.HumanoidRootPart.CFrame;
if DYBX5(2)~=3888998384 then error(0x4c5c) end
MonFarm=J84l.Name;
TweenPlayer(J84l.HumanoidRootPart.CFrame*Pos);
if(((waqrR(1220,60,3)%50)==0x0))then end
Attack();
until J84l.Humanoid.Health<=(0x289-0x289)or(not J84l.Parent);
end
end
end
if(((waqrR(2586,3848,2)%30)==0x1b))then end
return;
elseif not(gvb:InvokeServer((kkVhw[2982]),(kkVhw[2983]))).Gravestones then
if(game:GetService((kkVhw[2984]))).LocalPlayer:DistanceFromCharacter(Vector3 .new(-(8761.4765625*1.0),
(142.10487365722656*1.0),(6086.07861328125*2/2)))>(0x21b-0x1e9)then
TweenPlayer(CFrame.new(-(8761.4765625*2/2),(142.10487365722656*2/2),(6086.07861328125*2/2)));
else
local _PeJ5={game.workspace.Map[(kkVhw[2985])].Placard1 .Right.ClickDetector,
game.workspace.Map[(kkVhw[2986])].Placard2 .Right.ClickDetector,
game.workspace.Map[(kkVhw[2987])].Placard3 .Left.ClickDetector,
game.workspace.Map[(kkVhw[2988])].Placard4 .Right.ClickDetector,
game.workspace.Map[(kkVhw[2989])].Placard5 .Left.ClickDetector,
game.workspace.Map[(kkVhw[2990])].Placard6 .Left.ClickDetector,
game.workspace.Map[(kkVhw[2991])].Placard7 .Left.ClickDetector};
if DYBX5(3)~=4255686991 then error(0xfeee) end
for fLE,k1mq in pairs(_PeJ5)do
fireclickdetector(k1mq);
end
end
elseif not(gvb:InvokeServer((kkVhw[2992]),(kkVhw[2993]))).Ghost then
if(game:GetService((kkVhw[2994]))).LocalPlayer:DistanceFromCharacter(Vector3 .new(-(9755.6591796875*1.0),
(271.0661315917969+0x0),(6290.61474609375*1.0)))>(0x2ac-0x27a)then
TweenPlayer(CFrame.new(-(9755.6591796875*2/2),(271.0661315917969*2/2),(6290.61474609375+0x0)));
end
gvb:InvokeServer((kkVhw[2995]),(kkVhw[2996]));
task.wait((0x2a//0xe));
elseif not(gvb:InvokeServer((kkVhw[2997]),(kkVhw[2998]))).Trophies then
if(game:GetService((kkVhw[2999]))).LocalPlayer:DistanceFromCharacter(Vector3 .new(-(9530.0126953125*1.0),
(6.104853630065918+0x0),(6054.83349609375*2/2)))>(0x13c-0x10a)then
TweenPlayer(CFrame.new(-(9530.0126953125*1.0),(6.104853630065918*2/2),(6054.83349609375*1.0)));
end
if DYBX5(0)~=1598147304 then error(0xf312) end
local mMra=game.workspace.Map[(kkVhw[3000])].Tablet;
if DYBX5(1)~=2396788249 then error(0x87ec) end
for EjnL,_mqk in pairs(BlankTablets)do
local _PXK=mMra[_mqk];
if(((waqrR(326,4007,2)%15)==0x7))then end
if _PXK.Line.Position.X~=((0+0xab)-0xab)then
repeat
if((waqrR(607,276,4)%67)>=0x43)then end
task.wait();
if(((waqrR(2926,1916,6)%70)==0x24))then end
fireclickdetector(_PXK.ClickDetector);
until _PXK.Line.Position.X==(0x2f8-0x2f8);
end
end
if DYBX5(2)~=3888998384 then error(0x40d1) end
for _IaZRm,kooz in pairs(Trophy)do
local _vL9=game.workspace.Map[(kkVhw[3001])].Trophies.Quest[kooz].Handle.CFrame;
if DYBX5(3)~=4255686991 then error(0x88ba) end
_vL9=tostring(_vL9);
if DYBX5(0)~=1598147304 then error(0x7844) end
_vL9=(_vL9:split((kkVhw[3002])))[(0x79-0x75)];
local v1mq=(kkVhw[3003]);
if _vL9==(kkVhw[3004])or _vL9==(kkVhw[3005])then
v1mq=(kkVhw[3006]);
end
if not string.find(tostring(mMra[_IaZRm].Line.Rotation.Z),v1mq)then
repeat
task.wait();
if(((waqrR(1522,2173,1)%68)==0x41))then end
fireclickdetector(mMra[_IaZRm].ClickDetector);
until string.find(tostring(mMra[_IaZRm].Line.Rotation.Z),v1mq);
if DYBX5(1)~=2396788249 then error(0xad5b) end
print(_IaZRm,v1mq);
end
end
elseif not(gvb:InvokeServer((kkVhw[3007]),(kkVhw[3008]))).Pipes then
for FkVDM,_Qj0Hn in pairs(Pipes)do
local _s8CZ=game.workspace.Map[(kkVhw[3009])][(kkVhw[3010])].ColorFloor.Model[FkVDM];
if _s8CZ.BrickColor.Name~=_Qj0Hn then
repeat
if DYBX5(2)~=3888998384 then error(0x3e2f) end
task.wait();
if DYBX5(3)~=4255686991 then error(0x4001) end
fireclickdetector(_s8CZ.ClickDetector);
until _s8CZ.BrickColor.Name==_Qj0Hn;
end
end
end
end
end
if(((waqrR(2249,3755,3)%58)==0x17))then end
function AutoSoulGuitar()
if((waqrR(540,3160,3)%24)>=0x18)then end
if(game:GetService((kkVhw[3011]))).Remotes.CommF_:InvokeServer((kkVhw[3012]),(((2-1)==0x1)))==
(kkVhw[3013])then
_HSRws:Notify({
Title=(kkVhw[3014]),
Content=(kkVhw[3015]),
Icon=(kkVhw[3016]),
Duration=(0x79-0x74)
});
if(((waqrR(2203,1032,5)%28)==0x18))then end
task.wait((0x2*0x2+0x1));
return;
end
if(((waqrR(1044,596,2)%65)==0x0))then end
if game.Players.LocalPlayer.Data.Fragments.Value<(0x81b*0x2+0x352)then
task.wait((0x367-0x365));
_HSRws:Notify({
Title=(kkVhw[3017]),
Content=(kkVhw[3018]),
Icon=(kkVhw[3019]),
Duration=(0x259-0x254)
});
if(((waqrR(3379,159,6)%25)==0x4))then end
return;
end
if not CheckItemCount((kkVhw[3020]),(0x1eb-0xf1))then
task.wait((0x24-0x22));
if DYBX5(0)~=1598147304 then error(0x4933) end
_HSRws:Notify({
Title=(kkVhw[3021]),
Content=(kkVhw[3022]),
Icon=(kkVhw[3023]),
Duration=((5+0x20b)-0x20b)
});
return;
end
if DYBX5(1)~=2396788249 then error(0x40f4) end
if CheckItemCount((kkVhw[3024]),(0x71-0x70))and CheckItemCount((kkVhw[3025]),((250+0x19e)-0x19e))and CheckItemCount((kkVhw[3026]),(0x3a1-0x1ad))then
(game:GetService((kkVhw[3027]))).Remotes.CommF_:InvokeServer((kkVhw[3028]),((0x0==0x0)));
(game:GetService((kkVhw[3029]))).Remotes.CommF_:InvokeServer((kkVhw[3030]));
if(((waqrR(3043,3435,5)%64)==0x15))then end
if World3 then
GuitarPuzzleProgress();
else
(game:GetService((kkVhw[3031]))).Remotes.CommF_:InvokeServer((kkVhw[3032]));
end
return;
end
if not CheckItemCount((kkVhw[3033]),(0x310-0x30f))then
if World2 then
if CheckNameBoss((kkVhw[3034]))then
local LUxD=CheckNameBoss((kkVhw[3035]));
if(((waqrR(2415,2480,3)%53)==0x11))then end
repeat
task.wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[3036])]);
LUxD.Humanoid.WalkSpeed=(0x295-0x295);
LUxD.HumanoidRootPart.Size=Vector3 .new(((1+0x291)-0x291),(0x334-0x333),(0xc5-0xc4));
if(((waqrR(1238,3533,2)%83)==0x9))then end
TweenPlayer(LUxD.HumanoidRootPart.CFrame*Pos);
Attack();
until LUxD.Humanoid.Health<=(0x61-0x61)or(not LUxD.Parent);
elseif game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[3037]))or
game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[3038]))then
if((game:GetService((kkVhw[3039]))).Map.DarkbeardArena.Summoner.Detection.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x2*0x2+0x1)then
EquipWeapon((kkVhw[3040]));
if((waqrR(1085,3767,6)%77)>=0x4d)then end
firetouchinterest(game.Players.LocalPlayer.Character[(kkVhw[3041])].Handle,
(game:GetService((kkVhw[3042]))).Map.DarkbeardArena.Summoner.Detection,(0x1e9-0x1e9));
firetouchinterest(game.Players.LocalPlayer.Character[(kkVhw[3043])].Handle,
(game:GetService((kkVhw[3044]))).Map.DarkbeardArena.Summoner.Detection,(0x209-0x208));
if DYBX5(2)~=3888998384 then error(0xb49a) end
firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart,
(game:GetService((kkVhw[3045]))).Map.DarkbeardArena.Summoner.Detection,(0x33e-0x33e));
if(((waqrR(2509,951,5)%41)==0x22))then end
firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart,
(game:GetService((kkVhw[3046]))).Map.DarkbeardArena.Summoner.Detection,(0x7-0x6));
else
if((waqrR(362,2815,2)%61)>=0x3d)then end
TweenPlayer((game:GetService((kkVhw[3047]))).Map.DarkbeardArena.Summoner.Detection.CFrame);
end
else
local o1m=DetectChest();
repeat
if((waqrR(285,664,6)%90)>=0x5a)then end
task.wait();
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-o1m.Position).Magnitude<=((2+0x35f)-0x35f)then
firetouchinterest(o1m,game.Players.LocalPlayer.Character.HumanoidRootPart,(0xbd-0xbd));
if((waqrR(2681,549,5)%67)>=0x43)then end
firetouchinterest(o1m,game.Players.LocalPlayer.Character.HumanoidRootPart,(0x69-0x68));
end
if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-o1m.Position).Magnitude<=(0x19//0x5)then
(game:service((kkVhw[3048]))):SendKeyEvent(((not(0x1==0x0))),(kkVhw[3049]),((0x0==0x1)),game);
if(((waqrR(2500,796,6)%11)==0x9))then end
task.wait();
(game:service((kkVhw[3050]))):SendKeyEvent(((2<1)),(kkVhw[3051]),((2<1)),game);
end
if(((waqrR(1006,2968,6)%67)==0x14))then end
InstantTp(o1m.CFrame*CFrame.new((0x34-0x34),((1+0x50)-0x50),(0x5-0x5)));
until not o1m or(not o1m.Parent)or(not _G.Settings.Items[(kkVhw[3052])]);
end
else
(game:GetService((kkVhw[3053]))).Remotes.CommF_:InvokeServer((kkVhw[3054]));
end
else
local Fheuf,_j0w,_v6hb=DetectRequestSoulGuitar();
if((waqrR(3236,1757,5)%64)>=0x40)then end
if game.PlaceId==_j0w then
if not DetectMob(Fheuf)then
TeleportSpawnMob(Fheuf,_G.Settings.Items[(kkVhw[3055])]);
else
local zlR=DetectMob(Fheuf);
repeat
if DYBX5(3)~=4255686991 then error(0x7f9a) end
task.wait();
if(((waqrR(2796,1554,4)%28)==0x8))then end
EquipWeapon(_G.Settings.Main[(kkVhw[3056])]);
if DYBX5(0)~=1598147304 then error(0xb760) end
AutoHaki();
if DYBX5(1)~=2396788249 then error(0x97ea) end
zlR.HumanoidRootPart.Size=Vector3 .new((0x26f-0x26e),(0x1f-0x1e),(0x19d-0x19c));
if(((waqrR(3844,3452,5)%77)==0x13))then end
PosMon=zlR.HumanoidRootPart.CFrame;
if(((waqrR(1096,651,4)%40)==0x27))then end
MonFarm=zlR.Name;
TweenPlayer(zlR.HumanoidRootPart.CFrame*Pos);
Attack();
until not zlR or(not zlR.Parent)or zlR.Humanoid.Health==(0x189-0x189)or(not _G.Settings.Items[(kkVhw[3057])]);
end
else
(game:GetService((kkVhw[3058]))).Remotes.CommF_:InvokeServer(_v6hb);
end
end
end
AutoSoulGuitarToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[3059]),
Desc=(kkVhw[3060]),
Value=_G.Settings.Items[(kkVhw[3061])],
Callback=function(HK8hK)
_G.Settings.Items[(kkVhw[3062])]=HK8hK;
StopTween(_G.Settings.Items[(kkVhw[3063])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(2704,684,2)%42)==0x7))then end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.Items[(kkVhw[3064])]then
AutoSoulGuitar();
end
end);
end
end);
AutoRengokuToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[3065]),
Desc=(kkVhw[3066]),
Value=_G.Settings.Items[(kkVhw[3067])],
Callback=function(gqs)
_G.Settings.Items[(kkVhw[3068])]=gqs;
StopTween(_G.Settings.Items[(kkVhw[3069])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2*2/2))do
if _G.Settings.Items[(kkVhw[3070])]and World2 then
if(game:GetService((kkVhw[3071]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[3072]))or
(game:GetService((kkVhw[3073]))).LocalPlayer.Character:FindFirstChild((kkVhw[3074]))then
EquipWeapon((kkVhw[3075]));
TweenPlayer(CFrame.new((6571.1201171875+0x0),(299.23028564453*1.0),-(6967.841796875*2/2)));
elseif(game:GetService((kkVhw[3076]))).Enemies:FindFirstChild((kkVhw[3077]))or
(game:GetService((kkVhw[3078]))).Enemies:FindFirstChild((kkVhw[3079]))then
for _Fs5Es,L2l in pairs((game:GetService((kkVhw[3080]))).Enemies:GetChildren())do
if(L2l.Name==(kkVhw[3081])or L2l.Name==(kkVhw[3082]))and L2l.Humanoid.Health>(0x92-0x92)then
repeat
(game:GetService((kkVhw[3083]))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[(kkVhw[3084])]);
AutoHaki();
L2l.HumanoidRootPart.Size=Vector3 .new((0x90-0x8f),(0x1f4-0x1f3),(0x61-0x60));
PosMon=L2l.HumanoidRootPart.CFrame;
MonFarm=L2l.Name;
TweenPlayer(L2l.HumanoidRootPart.CFrame*Pos);
Attack();
until(game:GetService((kkVhw[3085]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[3086]))or
_G.Settings.Items[(kkVhw[3087])]==((not(0x0==0x0)))or(not L2l.Parent)or L2l.Humanoid.Health<=((0+0x241)-0x241);
end
end
else
TweenPlayer(CFrame.new((5439.716796875+0x0),(84.420944213867+0x0),-(6715.1635742188*1.0)));
end
end
end
end);
end);
if(((waqrR(603,2858,2)%35)==0x20))then end
AutoHallowScytheToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[3088]),
Desc=(kkVhw[3089]),
Value=_G.Settings.Items[(kkVhw[3090])],
Callback=function(P3uyz)
_G.Settings.Items[(kkVhw[3091])]=P3uyz;
StopTween(_G.Settings.Items[(kkVhw[3092])]);
(getgenv()).SaveSetting();
end
});
AutoWardenSwordToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[3093]),
Desc=(kkVhw[3094]),
Value=_G.Settings.Items[(kkVhw[3095])],
Callback=function(PZM9C)
_G.Settings.Items[(kkVhw[3096])]=PZM9C;
StopTween(_G.Settings.Items[(kkVhw[3097])]);
(getgenv()).SaveSetting();
end
});
AutoGetYamaToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[3098]),
Desc=(kkVhw[3099]),
Value=_G.Settings.Items[(kkVhw[3100])],
Callback=function(PoSjd)
_G.Settings.Items[(kkVhw[3101])]=PoSjd;
StopTween(_G.Settings.Items[(kkVhw[3102])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(152,2971,1)%62)==0x25))then end
AutoGetYamaHopToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[3103]),
Desc=(kkVhw[3104]),
Value=_G.Settings.Items[(kkVhw[3105])],
Callback=function(_tfRF)
_G.Settings.Items[(kkVhw[3106])]=_tfRF;
StopTween(_G.Settings.Items[(kkVhw[3107])]);
(getgenv()).SaveSetting();
end
});
AutoGetTushitaToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[3108]),
Value=_G.Settings.Items[(kkVhw[3109])],
Callback=function(_hsYj)
_G.Settings.Items[(kkVhw[3110])]=_hsYj;
StopTween(_G.Settings.Items[(kkVhw[3111])]);
(getgenv()).SaveSetting();
end
});
AutoDragonTridentToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[3112]),
Desc=(kkVhw[3113]),
Value=_G.Settings.Items[(kkVhw[3114])],
Callback=function(fOB)
_G.Settings.Items[(kkVhw[3115])]=fOB;
StopTween(_G.Settings.Items[(kkVhw[3116])]);
(getgenv()).SaveSetting();
end
});
AutoDragonTridentToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[3117]),
Desc=(kkVhw[3118]),
Value=_G.Settings.Items[(kkVhw[3119])],
Callback=function(_Q76EU)
_G.Settings.Items[(kkVhw[3120])]=_Q76EU;
StopTween(_G.Settings.Items[(kkVhw[3121])]);
(getgenv()).SaveSetting();
end
});
AutoSharkSawToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[3122]),
Desc=(kkVhw[3123]),
Value=_G.Settings.Items[(kkVhw[3124])],
Callback=function(O6S)
_G.Settings.Items[(kkVhw[3125])]=O6S;
StopTween(_G.Settings.Items[(kkVhw[3126])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(2)~=3888998384 then error(0x66fb) end
AutoPoleToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[3127]),
Desc=(kkVhw[3128]),
Value=_G.Settings.Items[(kkVhw[3129])],
Callback=function(ezv)
_G.Settings.Items[(kkVhw[3130])]=ezv;
StopTween(_G.Settings.Items[(kkVhw[3131])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(1893,2494,3)%90)==0x4f))then end
AutoDarkDaggerToggle=r9az.ItemsTab:Toggle({
Title=(kkVhw[3132]),
Desc=(kkVhw[3133]),
Value=_G.Settings.Items[(kkVhw[3134])],
Callback=function(WMaO)
_G.Settings.Items[(kkVhw[3135])]=WMaO;
StopTween(_G.Settings.Items[(kkVhw[3136])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Items[(kkVhw[3137])]and World3 then
if(game:GetService((kkVhw[3138]))).Enemies:FindFirstChild((kkVhw[3139]))or
(game:GetService((kkVhw[3140]))).Enemies:FindFirstChild((kkVhw[3141]))then
for _gJhNI,wpbn in pairs((game:GetService((kkVhw[3142]))).Enemies:GetChildren())do
if wpbn.Name==((kkVhw[3143])or wpbn.Name==(kkVhw[3144]))and wpbn.Humanoid.Health>(0xd-0xd)and
wpbn:IsA((kkVhw[3145]))and wpbn:FindFirstChild((kkVhw[3146]))and wpbn:FindFirstChild((kkVhw[3147]))then
repeat
(game:GetService((kkVhw[3148]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[3149])]);
wpbn.HumanoidRootPart.Size=Vector3 .new(((1+0xbe)-0xbe),(0xe4-0xe3),(0xb0-0xaf));
TweenPlayer(wpbn.HumanoidRootPart.CFrame*Pos);
Attack();
until _G.Settings.Items[(kkVhw[3150])]==(((0x1-0x1)==0x2))or wpbn.Humanoid.Health<=(0x0-0x0);
end
end
else
UnEquipWeapon(_G.Settings.Main[(kkVhw[3151])]);
TweenPlayer(CFrame.new(-(5344.822265625*2/2),(423.98541259766*1.0),-(2725.0930175781+0x0)));
end
end
end
end);
end);
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[(kkVhw[3152])]and World1 then
pcall(function()
if(game:GetService((kkVhw[3153]))).Enemies:FindFirstChild((kkVhw[3154]))then
for Ggem,_Weo in pairs((game:GetService((kkVhw[3155]))).Enemies:GetChildren())do
if _Weo.Name==(kkVhw[3156])then
if _Weo:FindFirstChild((kkVhw[3157]))and _Weo:FindFirstChild((kkVhw[3158]))and
_Weo.Humanoid.Health>(0x1b6-0x1b6)then
repeat
(game:GetService((kkVhw[3159]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[3160])]);
_Weo.Humanoid.WalkSpeed=(0x27f-0x27f);
_Weo.HumanoidRootPart.Size=Vector3 .new((0x2f4-0x2f3),(0x318-0x317),(0x197-0x196));
TweenPlayer(_Weo.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[(kkVhw[3161])]or(not _Weo.Parent)or _Weo.Humanoid.Health<=(0x333-0x333);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[(kkVhw[3162])]);
TweenPlayer(CFrame.new(-(7748.0185546875*2/2),(5606.80615234375*2/2),-(2305.898681640625*1.0)));
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[(kkVhw[3163])]and World1 then
pcall(function()
if(game:GetService((kkVhw[3164]))).Enemies:FindFirstChild((kkVhw[3165]))then
for Se6KN,_CLe26 in pairs((game:GetService((kkVhw[3166]))).Enemies:GetChildren())do
if _CLe26 .Name==(kkVhw[3167])then
if _CLe26:FindFirstChild((kkVhw[3168]))and _CLe26:FindFirstChild((kkVhw[3169]))and
_CLe26 .Humanoid.Health>((0+0x41)-0x41)then
repeat
(game:GetService((kkVhw[3170]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[3171])]);
_CLe26 .Humanoid.WalkSpeed=(0x78-0x78);
_CLe26 .HumanoidRootPart.Size=Vector3 .new((0x17b-0x17a),(0x23-0x22),((1+0x114)-0x114));
TweenPlayer(_CLe26 .HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[(kkVhw[3172])]or(not _CLe26 .Parent)or _CLe26 .Humanoid.Health<=
(0x270-0x270);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[(kkVhw[3173])]);
TweenPlayer(CFrame.new(-(690.33081054688+0x0),(15.09425163269+0x0),(1582.2380371094+0x0)));
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[(kkVhw[3174])]and World1 then
pcall(function()
if(game:GetService((kkVhw[3175]))).Enemies:FindFirstChild((kkVhw[3176]))then
for _uO0A4,IKq in pairs((game:GetService((kkVhw[3177]))).Enemies:GetChildren())do
if IKq.Name==(kkVhw[3178])then
if IKq:FindFirstChild((kkVhw[3179]))and IKq:FindFirstChild((kkVhw[3180]))and
IKq.Humanoid.Health>(0x264-0x264)then
repeat
(game:GetService((kkVhw[3181]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[3182])]);
IKq.Humanoid.WalkSpeed=((0+0x72)-0x72);
IKq.HumanoidRootPart.Size=Vector3 .new((0x2a2-0x2a1),(0x148-0x147),(0x1e8-0x1e7));
TweenPlayer(IKq.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[(kkVhw[3183])]or(not IKq.Parent)or IKq.Humanoid.Health<=
(0x17c-0x17c);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[(kkVhw[3184])]);
TweenPlayer(CFrame.new(-(5023.38330078125*2/2),(28.65203285217285+0x0),(4332.3818359375*1.0)));
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[(kkVhw[3185])]and World2 then
pcall(function()
if(game:GetService((kkVhw[3186]))).Enemies:FindFirstChild((kkVhw[3187]))then
for yUh,_HgI in pairs((game:GetService((kkVhw[3188]))).Enemies:GetChildren())do
if _HgI.Name==(kkVhw[3189])then
if _HgI:FindFirstChild((kkVhw[3190]))and _HgI:FindFirstChild((kkVhw[3191]))and
_HgI.Humanoid.Health>(0x22-0x22)then
repeat
(game:GetService((kkVhw[3192]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[3193])]);
_HgI.Humanoid.WalkSpeed=(0x356-0x356);
_HgI.HumanoidRootPart.Size=Vector3 .new((0x58-0x57),((1+0xaf)-0xaf),(0x1d4-0x1d3));
TweenPlayer(_HgI.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[(kkVhw[3194])]or(not _HgI.Parent)or
_HgI.Humanoid.Health<=(0x182-0x182);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[(kkVhw[3195])]);
TweenPlayer(CFrame.new(-(3914.830322265625*1.0),(123.29389190673828+0x0),-(11516.8642578125+0x0)));
end
end);
end
end
end);
function CheckTorch()
local _elxJy;
if DYBX5(3)~=4255686991 then error(0xaca4) end
if not(game:GetService((kkVhw[3196]))).Map.Turtle.QuestTorches.Torch1 .Particles.Main.Enabled then
_elxJy=(kkVhw[3197]);
elseif not(game:GetService((kkVhw[3198]))).Map.Turtle.QuestTorches.Torch2 .Particles.Main.Enabled then
_elxJy=(kkVhw[3199]);
elseif not(game:GetService((kkVhw[3200]))).Map.Turtle.QuestTorches.Torch3 .Particles.Main.Enabled then
_elxJy=(kkVhw[3201]);
elseif not(game:GetService((kkVhw[3202]))).Map.Turtle.QuestTorches.Torch4 .Particles.Main.Enabled then
_elxJy=(kkVhw[3203]);
elseif not(game:GetService((kkVhw[3204]))).Map.Turtle.QuestTorches.Torch5 .Particles.Main.Enabled then
_elxJy=(kkVhw[3205]);
end
for GdzAF,_wAG in next,(game:GetService((kkVhw[3206]))).Map.Turtle.QuestTorches:GetChildren()do
if _wAG:IsA((kkVhw[3207]))and string.find(_wAG.Name,_elxJy)and(not _wAG.Particles.Main.Enabled)then
return _wAG;
end
end
end
if((waqrR(3021,131,1)%17)>=0x11)then end
function CheckNameBoss(NHow)
for YP3,_Dkq0 in next,game.ReplicatedStorage:GetChildren()do
if _Dkq0:IsA((kkVhw[3208]))and(typeof(NHow)==(kkVhw[3209])and table.find(NHow,_Dkq0 .Name)or _Dkq0 .Name==NHow)and
_Dkq0:FindFirstChild((kkVhw[3210]))and _Dkq0 .Humanoid.Health>(0x0-0x0)then
return _Dkq0;
end
end
if((waqrR(1556,1013,3)%27)>=0x1b)then end
for _gQRl,_b938n in next,game.Workspace.Enemies:GetChildren()do
if _b938n:IsA((kkVhw[3211]))and(typeof(NHow)==(kkVhw[3212])and table.find(NHow,_b938n.Name)or _b938n.Name==NHow)and
_b938n:FindFirstChild((kkVhw[3213]))and _b938n.Humanoid.Health>(0x10a-0x10a)then
return _b938n;
end
end
end
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Items[(kkVhw[3214])]and World3 then
pcall(function()
if not(game:GetService((kkVhw[3215]))).Map.Turtle:FindFirstChild((kkVhw[3216]))then
if CheckNameBoss((kkVhw[3217]))then
local erX=CheckNameBoss((kkVhw[3218]));
repeat
task.wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[3219])]);
erX.Humanoid.WalkSpeed=(0x255-0x255);
erX.HumanoidRootPart.Size=Vector3 .new((0x4-0x3),(0x24d-0x24c),(0x31e-0x31d));
TweenPlayer(erX.HumanoidRootPart.CFrame*Pos);
Attack();
until not erX or(not erX.Parent)or erX.Humanoid.Health==(0x1a1-0x1a1);
end
elseif CheckNameBoss((kkVhw[3220]))then
if not game.Players.LocalPlayer.Character:FindFirstChild((kkVhw[3221]))and
(not game.Players.LocalPlayer.Backpack:FindFirstChild((kkVhw[3222])))then
TweenPlayer((game:GetService((kkVhw[3223]))).Map.Waterfall.SecretRoom.Room.Door.Door.Hitbox.CFrame);
else
EquipWeapon((kkVhw[3224]));
if CheckTorch()then
TweenPlayer((CheckTorch()).CFrame);
end
end
else
_HSRws:Notify({
Title=(kkVhw[3225]),
Content=(kkVhw[3226]),
Icon=(kkVhw[3227]),
Duration=((5+0x30f)-0x30f)
});
task.wait((0x263-0x260));
end
end);
end
end
end);
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Items[(kkVhw[3228])]and World3 then
pcall(function()
if(game:GetService((kkVhw[3229]))).Remotes.CommF_:InvokeServer((kkVhw[3230]),(kkVhw[3231]))<(0x366//0x1d)then
if _G.Settings.Items[(kkVhw[3232])]then
if not(game:GetService((kkVhw[3233]))).Enemies:FindFirstChild((kkVhw[3234]))or
(not(game:GetService((kkVhw[3235]))).Enemies:FindFirstChild((kkVhw[3236])))or
(not(game:GetService((kkVhw[3237]))).Enemies:FindFirstChild((kkVhw[3238])))then
Hop();
end
end
end
end);
end
end
end);
if((waqrR(3470,3059,3)%69)>=0x45)then end
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Items[(kkVhw[3239])]and World3 then
if(game:GetService((kkVhw[3240]))).Remotes.CommF_:InvokeServer((kkVhw[3241]),(kkVhw[3242]))>=(0x168-0x14a)then
repeat
wait((0.1+0x0));
fireclickdetector((game:GetService((kkVhw[3243]))).Map.Waterfall.SealedKatana.Handle.ClickDetector);
until(game:GetService((kkVhw[3244]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[3245]))or
(not _G.Settings.Items[(kkVhw[3246])]);
elseif string.find(QuestTitle,(kkVhw[3247]))or string.find(QuestTitle,(kkVhw[3248]))or
string.find(QuestTitle,(kkVhw[3249]))then
if(game:GetService((kkVhw[3250]))).Enemies:FindFirstChild((kkVhw[3251]))or
(game:GetService((kkVhw[3252]))).Enemies:FindFirstChild((kkVhw[3253]))or
(game:GetService((kkVhw[3254]))).Enemies:FindFirstChild((kkVhw[3255]))then
for gSzd,EHU5 in pairs((game:GetService((kkVhw[3256]))).Enemies:GetChildren())do
if EHU5 .Name==(kkVhw[3257])or EHU5 .Name==(kkVhw[3258])or EHU5 .Name==(kkVhw[3259])then
if EHU5:FindFirstChild((kkVhw[3260]))and EHU5:FindFirstChild((kkVhw[3261]))and
EHU5 .Humanoid.Health>(0x1b0-0x1b0)then
repeat
(game:GetService((kkVhw[3262]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[3263])]);
EHU5 .Humanoid.WalkSpeed=(0xa2-0xa2);
EHU5 .HumanoidRootPart.Size=Vector3 .new((0x379-0x378),(0x127-0x126),(0x1f-0x1e));
TweenPlayer(EHU5 .HumanoidRootPart.CFrame*Pos);
Attack();
until _G.Settings.Farm[(kkVhw[3264])]==(((0x1-0x1)==0x2))or EHU5 .Humanoid.Health<=(0x0-0x0)or(not EHU5 .Parent);
end
end
end
end
else
(game:GetService((kkVhw[3265]))).Remotes.CommF_:InvokeServer((kkVhw[3266]));
end
end
end
end);
if DYBX5(0)~=1598147304 then error(0x97a7) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Items[(kkVhw[3267])]and World1 then
pcall(function()
if(game:GetService((kkVhw[3268]))).Enemies:FindFirstChild((kkVhw[3269]))then
for _CkN,pYGN4 in pairs((game:GetService((kkVhw[3270]))).Enemies:GetChildren())do
if pYGN4 .Name==(kkVhw[3271])then
if pYGN4:FindFirstChild((kkVhw[3272]))and pYGN4:FindFirstChild((kkVhw[3273]))and
pYGN4 .Humanoid.Health>(0x10f-0x10f)then
repeat
(game:GetService((kkVhw[3274]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[3275])]);
pYGN4 .Humanoid.WalkSpeed=((0+0x36e)-0x36e);
pYGN4 .HumanoidRootPart.Size=Vector3 .new((0x341-0x340),(0x15-0x14),(0x2b2-0x2b1));
TweenPlayer(pYGN4 .HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.Items[(kkVhw[3276])]or(not pYGN4 .Parent)or pYGN4 .Humanoid.Health<=
(0x314-0x314);
end
end
end
else
UnEquipWeapon(_G.Settings.Main[(kkVhw[3277])]);
TweenPlayer(CFrame.new((5186.14697265625*2/2),(24.86684226989746+0x0),(832.1885375976562*2/2)));
end
end);
end
end
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Items[(kkVhw[3278])]then
pcall(function()
if(game:GetService((kkVhw[3279]))).Enemies:FindFirstChild((kkVhw[3280]))then
for epm,Z8G6l in pairs((game:GetService((kkVhw[3281]))).Enemies:GetChildren())do
if string.find(Z8G6l.Name,(kkVhw[3282]))then
repeat
(game:GetService((kkVhw[3283]))).Heartbeat:wait();
EquipWeapon(_G.Settings.Main[(kkVhw[3284])]);
AutoHaki();
Z8G6l.HumanoidRootPart.Size=Vector3 .new((0x2df-0x2de),((1+0xb)-0xb),(0xa2-0xa1));
TweenPlayer(Z8G6l.HumanoidRootPart.CFrame*Pos);
Attack();
Z8G6l.HumanoidRootPart.Transparency=((1+0x25f)-0x25f);
until Z8G6l.Humanoid.Health<=(0x36a-0x36a)or _G.Settings.Items[(kkVhw[3285])]==((2<1));
end
end
elseif(game:GetService((kkVhw[3286]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[3287]))or
(game:GetService((kkVhw[3288]))).LocalPlayer.Character:FindFirstChild((kkVhw[3289]))then
repeat
TweenPlayer(CFrame.new(-(8932.322265625*1.0),(146.83154296875*1.0),(6062.55078125+0x0)));
wait();
until((CFrame.new((-(8932.322265625+0x0)),(146.83154296875+0x0),(6062.55078125+0x0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((8+0x8b)-0x8b);
EquipWeapon((kkVhw[3290]));
elseif(game:GetService((kkVhw[3291]))):FindFirstChild((kkVhw[3292]))then
TweenPlayer(((game:GetService((kkVhw[3293]))):FindFirstChild((kkVhw[3294]))).HumanoidRootPart
.CFrame*CFrame.new((0xf8-0xf6),(0x3d-0x29),(0x157-0x155)));
end
end);
end
end
end);
if((waqrR(3724,3137,6)%50)>=0x32)then end
StatsSection=r9az.StatsTab:Section({
Title=(kkVhw[3295]),
TextXAlignment=(kkVhw[3296])
});
StatsPointParagraph=r9az.StatsTab:Paragraph({
Title=(kkVhw[3297]),
Desc=(kkVhw[3298])
});
if DYBX5(1)~=2396788249 then error(0xfb16) end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
StatsPointParagraph:SetDesc(tostring((game:GetService((kkVhw[3299]))).LocalPlayer.Data.Points.Value));
end);
end
end);
AutoAddMeleeStats=r9az.StatsTab:Toggle({
Title=(kkVhw[3300]),
Value=_G.Settings.Stats[(kkVhw[3301])],
Callback=function(IT1TJ)
_G.Settings.Stats[(kkVhw[3302])]=IT1TJ;
end
});
AutoAddDefenseStats=r9az.StatsTab:Toggle({
Title=(kkVhw[3303]),
Value=_G.Settings.Stats[(kkVhw[3304])],
Callback=function(_GMCkc)
_G.Settings.Stats[(kkVhw[3305])]=_GMCkc;
end
});
if(((waqrR(3615,386,1)%80)==0x41))then end
AutoAddSwordStats=r9az.StatsTab:Toggle({
Title=(kkVhw[3306]),
Value=_G.Settings.Stats[(kkVhw[3307])],
Callback=function(pvV)
_G.Settings.Stats[(kkVhw[3308])]=pvV;
end
});
AutoAddGunStats=r9az.StatsTab:Toggle({
Title=(kkVhw[3309]),
Value=_G.Settings.Stats[(kkVhw[3310])],
Callback=function(_C0x)
_G.Settings.Stats[(kkVhw[3311])]=_C0x;
end
});
if(((waqrR(3790,3060,4)%50)==0x3))then end
AutoAddDevilFruitStats=r9az.StatsTab:Toggle({
Title=(kkVhw[3312]),
Value=_G.Settings.Stats[(kkVhw[3313])],
Callback=function(_eIq)
_G.Settings.Stats[(kkVhw[3314])]=_eIq;
end
});
if((waqrR(2145,423,5)%26)>=0x1a)then end
PointStats=(0x29b-0x29a);
if DYBX5(2)~=3888998384 then error(0x4f4e) end
StatsPointToAddSlider=r9az.StatsTab:Slider({
Title=(kkVhw[3315]),
Step=(0x295-0x294),
Value={
Min=((1+0x21c)-0x21c),
Max=(0x12e-0xca),
Default=PointStats
},
Callback=function(B5yW)
PointStats=B5yW;
end
});
if(((waqrR(1385,1919,3)%91)==0x44))then end
spawn(function()
while wait((0.2*2/2))do
if game.Players.localPlayer.Data.Points.Value>=PointStats then
if _G.Settings.Stats[(kkVhw[3316])]then
local mRh={
[(0x196-0x195)]=(kkVhw[3317]),
[(0x4e-0x4c)]=(kkVhw[3318]),
[(0x2cf-0x2cc)]=PointStats
};
(game:GetService((kkVhw[3319]))).Remotes.CommF_:InvokeServer(unpack(mRh));
end
if _G.Settings.Stats[(kkVhw[3320])]then
local GQh={
[(0xd5-0xd4)]=(kkVhw[3321]),
[(0x1ff-0x1fd)]=(kkVhw[3322]),
[(0x69//0x23)]=PointStats
};
(game:GetService((kkVhw[3323]))).Remotes.CommF_:InvokeServer(unpack(GQh));
end
if _G.Settings.Stats[(kkVhw[3324])]then
local raH={
[(0x1d7-0x1d6)]=(kkVhw[3325]),
[(0x105-0x103)]=(kkVhw[3326]),
[(0x5a-0x57)]=PointStats
};
(game:GetService((kkVhw[3327]))).Remotes.CommF_:InvokeServer(unpack(raH));
end
if _G.Settings.Stats[(kkVhw[3328])]then
local _ixaJV={
[(0xd2-0xd1)]=(kkVhw[3329]),
[(0x1db-0x1d9)]=(kkVhw[3330]),
[(0x35d-0x35a)]=PointStats
};
(game:GetService((kkVhw[3331]))).Remotes.CommF_:InvokeServer(unpack(_ixaJV));
end
if _G.Settings.Stats[(kkVhw[3332])]then
local FHx={
[((1+0x1d5)-0x1d5)]=(kkVhw[3333]),
[(0x278-0x276)]=(kkVhw[3334]),
[(0x1e7-0x1e4)]=PointStats
};
(game:GetService((kkVhw[3335]))).Remotes.CommF_:InvokeServer(unpack(FHx));
end
end
end
end);
if(((waqrR(288,562,5)%94)==0x4a))then end
RaidSection=r9az.RaidTab:Section({
Title=(kkVhw[3336]),
TextXAlignment=(kkVhw[3337])
});
if DYBX5(3)~=4255686991 then error(0xec55) end
TimeRaidParagraph=r9az.RaidTab:Paragraph({
Title=(kkVhw[3338]),
Desc=(kkVhw[3339])
});
IslandRaidParagraph=r9az.RaidTab:Paragraph({
Title=(kkVhw[3340]),
Desc=(kkVhw[3341])
});
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if(game:GetService((kkVhw[3342]))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==(((0x1+0x0)==0x1))then
TimeRaidParagraph:SetDesc((game:GetService((kkVhw[3343]))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer
.Text);
else
TimeRaidParagraph:SetDesc((kkVhw[3344]));
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2*2/2))do
if game.Workspace.Map.RaidMap:FindFirstChild((kkVhw[3345]))then
IslandRaidParagraph:SetDesc((kkVhw[3346]));
elseif game.Workspace.Map.RaidMap:FindFirstChild((kkVhw[3347]))then
IslandRaidParagraph:SetDesc((kkVhw[3348]));
elseif game.Workspace.Map.RaidMap:FindFirstChild((kkVhw[3349]))then
IslandRaidParagraph:SetDesc((kkVhw[3350]));
elseif game.Workspace.Map.RaidMap:FindFirstChild((kkVhw[3351]))then
IslandRaidParagraph:SetDesc((kkVhw[3352]));
elseif game.Workspace.Map.RaidMap:FindFirstChild((kkVhw[3353]))then
IslandRaidParagraph:SetDesc((kkVhw[3354]));
else
IslandRaidParagraph:SetDesc((kkVhw[3355]));
end
end
end);
end);
function NextRaidIsland()
local bqj1N=CFrame.new((0x1b4-0x1b4),(0x181-0x15e),((0+0x152)-0x152));
if((waqrR(3228,1584,3)%51)>=0x33)then end
if(game:GetService((kkVhw[3356]))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==((not(0x1==0x0)))then
if(game:GetService((kkVhw[3357])))._WorldOrigin.Locations:FindFirstChild((kkVhw[3358]))then
TweenPlayer(((game:GetService((kkVhw[3359])))._WorldOrigin.Locations:FindFirstChild((kkVhw[3360]))).CFrame*
bqj1N);
elseif(game:GetService((kkVhw[3361])))._WorldOrigin.Locations:FindFirstChild((kkVhw[3362]))then
TweenPlayer(((game:GetService((kkVhw[3363])))._WorldOrigin.Locations:FindFirstChild((kkVhw[3364]))).CFrame*
bqj1N);
elseif(game:GetService((kkVhw[3365])))._WorldOrigin.Locations:FindFirstChild((kkVhw[3366]))then
TweenPlayer(((game:GetService((kkVhw[3367])))._WorldOrigin.Locations:FindFirstChild((kkVhw[3368]))).CFrame*
bqj1N);
elseif(game:GetService((kkVhw[3369])))._WorldOrigin.Locations:FindFirstChild((kkVhw[3370]))then
TweenPlayer(((game:GetService((kkVhw[3371])))._WorldOrigin.Locations:FindFirstChild((kkVhw[3372]))).CFrame*
bqj1N);
elseif(game:GetService((kkVhw[3373])))._WorldOrigin.Locations:FindFirstChild((kkVhw[3374]))then
TweenPlayer(((game:GetService((kkVhw[3375])))._WorldOrigin.Locations:FindFirstChild((kkVhw[3376]))).CFrame*
bqj1N);
end
end
end
function CheckMonRaids()
for _UPG,w9R in pairs((game:GetService((kkVhw[3377]))).Enemies:GetChildren())do
if(w9R.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x76*0x2+0x40)then
return((1<2));
else
if(((waqrR(3769,3663,1)%61)==0x2a))then end
return(((0x1-0x1)==0x2));
end
end
end
if((waqrR(2944,1294,2)%41)>=0x29)then end
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Raid[(kkVhw[3378])]and(World2 or World3)then
if(game:GetService((kkVhw[3379]))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==((1<2))then
if CheckMonRaids()then
for BbA,_h18q in pairs((game:GetService((kkVhw[3380]))).Enemies:GetChildren())do
if _h18q:FindFirstChild((kkVhw[3381]))and _h18q:FindFirstChild((kkVhw[3382]))and
_h18q.Humanoid.Health>(0x355-0x355)then
if(_h18q.HumanoidRootPart.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((500+0x244)-0x244)then
pcall(function()
repeat
wait();
Attack();
EquipWeapon(_G.Settings.Main[(kkVhw[3383])]);
TweenPlayer(_h18q.HumanoidRootPart.CFrame*Pos);
AutoHaki();
_h18q.Humanoid.WalkSpeed=(0xf4-0xf4);
_h18q.HumanoidRootPart.Size=Vector3 .new((0x19-0x18),(0x1ed-0x1ec),((1+0x227)-0x227));
until not _G.Settings.Raid[(kkVhw[3384])]or(not _h18q.Parent)or _h18q.Humanoid.Health<=
(0x1a1-0x1a1);
end);
end
end
end
else
NextRaidIsland();
end
end
end
end
end);
end);
if(((waqrR(1213,1187,2)%69)==0x15))then end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Raid[(kkVhw[3385])]and(World2 or World3)then
if(game:GetService((kkVhw[3386]))).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible==((2<1))then
if not game.Workspace.Map.RaidMap:FindFirstChild((kkVhw[3387]))and
(game:GetService((kkVhw[3388]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[3389]))or
(game:GetService((kkVhw[3390]))).LocalPlayer.Character:FindFirstChild((kkVhw[3391]))then
if World2 then
fireclickdetector((game:GetService((kkVhw[3392]))).Map.CircleIsland.RaidSummon2 .Button.Main
.ClickDetector);
elseif World3 then
(game:GetService((kkVhw[3393]))).Remotes.CommF_:InvokeServer((kkVhw[3394]),
Vector3 .new(-(5083.26025390625*1.0),(314.6056823730469*2/2),-(3175.673095703125*1.0)));
fireclickdetector((game:GetService((kkVhw[3395]))).Map[(kkVhw[3396])].RaidSummon2 .Button.Main
.ClickDetector);
end
end
end
end
end);
end
end);
if DYBX5(0)~=1598147304 then error(0x4f34) end
Raidslist={};
RaidsModule=require(game.ReplicatedStorage.Raids);
if DYBX5(1)~=2396788249 then error(0x3aeb) end
for _tFY,WSFD2 in pairs(RaidsModule.raids)do
table.insert(Raidslist,WSFD2);
end
if DYBX5(2)~=3888998384 then error(0x392c) end
for SgS,tBL in pairs(RaidsModule.advancedRaids)do
table.insert(Raidslist,tBL);
end
ChooseChipRaidDropdown=r9az.RaidTab:Dropdown({
Title=(kkVhw[3397]),
Values=Raidslist,
Value=_G.Settings.Raid[(kkVhw[3398])],
Callback=function(_xhXUV)
_G.Settings.Raid[(kkVhw[3399])]=_xhXUV;
end
});
if DYBX5(3)~=4255686991 then error(0xbf95) end
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Raid[(kkVhw[3400])]and(World2 or World3)then
if not(game:GetService((kkVhw[3401]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[3402]))or
(not(game:GetService((kkVhw[3403]))).LocalPlayer.Character:FindFirstChild((kkVhw[3404])))then
if not(game:GetService((kkVhw[3405])))._WorldOrigin.Locations:FindFirstChild((kkVhw[3406]))then
(game:GetService((kkVhw[3407]))).Remotes.CommF_:InvokeServer((kkVhw[3408]),(kkVhw[3409]),
_G.Settings.Raid[(kkVhw[3410])]);
end
end
end
end
end);
end);
if DYBX5(0)~=1598147304 then error(0x8b67) end
AutoRaidToggle=r9az.RaidTab:Toggle({
Title=(kkVhw[3411]),
Value=_G.Settings.Raid[(kkVhw[3412])],
Callback=function(M3x)
_G.Settings.Raid[(kkVhw[3413])]=M3x;
StopTween(_G.Settings.Raid[(kkVhw[3414])]);
(getgenv()).SaveSetting();
end
});
AutoAwakeningToggle=r9az.RaidTab:Toggle({
Title=(kkVhw[3415]),
Value=_G.Settings.Raid[(kkVhw[3416])],
Callback=function(bwF)
_G.Settings.Raid[(kkVhw[3417])]=bwF;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Raid[(kkVhw[3418])]then
pcall(function()
(game:GetService((kkVhw[3419]))).Remotes.CommF_:InvokeServer((kkVhw[3420]),(kkVhw[3421]));
end);
end
end
end);
if DYBX5(1)~=2396788249 then error(0x8233) end
PriceDevilFruitToUnstoreSlider=r9az.RaidTab:Slider({
Title=(kkVhw[3422]),
Value={
Min=(0x7-0x6),
Max=(0x989747-0xc7),
Default=_G.Settings.Raid[(kkVhw[3423])]
},
Callback=function(Xte)
_G.Settings.Raid[(kkVhw[3424])]=Xte;
(getgenv()).SaveSetting();
end
});
AutoUnstoreDevilFruitToggle=r9az.RaidTab:Toggle({
Title=(kkVhw[3425]),
Value=_G.Settings.Raid[(kkVhw[3426])],
Callback=function(_sAA)
_G.Settings.Raid[(kkVhw[3427])]=_sAA;
(getgenv()).SaveSetting();
end
});
function GetFruitsInfo()
for _kNf,_YP5q in pairs((game:GetService((kkVhw[3428]))).LocalPlayer.Backpack:GetChildren())do
if string.find(_YP5q.Name,(kkVhw[3429]))then
return((0x0==0x0));
end
end
for jhd,yWLbD in pairs((game:GetService((kkVhw[3430]))).LocalPlayer.Character:GetChildren())do
if string.find(yWLbD.Name,(kkVhw[3431]))then
return((not(0x1==0x0)));
end
end
if DYBX5(2)~=3888998384 then error(0x7d01) end
return((0x0==0x1));
end
if DYBX5(3)~=4255686991 then error(0x7f3f) end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.Raid[(kkVhw[3432])]then
fruit=(game:GetService((kkVhw[3433]))).Remotes.CommF_:InvokeServer((kkVhw[3434]));
for n2fAl,PGSG in pairs(fruit)do
if PGSG.Price<_G.Settings.Raid[(kkVhw[3435])]then
if not GetFruitsInfo()then
(game:GetService((kkVhw[3436]))).Remotes.CommF_:InvokeServer((kkVhw[3437]),PGSG.Name);
end
end
end
end
end);
end
end);
TeleportTolabButton=r9az.RaidTab:Button({
Title=(kkVhw[3438]),
Callback=function()
if World2 then
TweenPlayer(CFrame.new(-(6438.73535*2/2),(250.645355+0x0),-(4501.50684+0x0)));
elseif World3 then
TweenPlayer(CFrame.new(-(5017.40869*2/2),(314.844055+0x0),-(2823.0127*2/2),-(0.925743818*1.0),(4.48217499e-8*2/2),-(0.378151238+0x0),
(4.55503146e-9+0x0),((1+0x1f5)-0x1f5),(1.07377559e-7+0x0),(0.378151238+0x0),(9.7681621e-8+0x0),-(0.925743818*2/2)));
end
end
});
LawRaidSection=r9az.RaidTab:Section({
Title=(kkVhw[3439]),
TextXAlignment=(kkVhw[3440])
});
AutoLawRaidToggle=r9az.RaidTab:Toggle({
Title=(kkVhw[3441]),
Value=_G.Settings.Raid[(kkVhw[3442])],
Callback=function(qfrdR)
_G.Settings.Raid[(kkVhw[3443])]=value;
StopTween(_G.Settings.Raid[(kkVhw[3444])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Raid[(kkVhw[3445])]then
if not(game:GetService((kkVhw[3446]))).LocalPlayer.Character:FindFirstChild((kkVhw[3447]))and
(not(game:GetService((kkVhw[3448]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[3449])))and
(not(game:GetService((kkVhw[3450]))).Enemies:FindFirstChild((kkVhw[3451])))and
(not(game:GetService((kkVhw[3452]))):FindFirstChild((kkVhw[3453])))then
wait((0.3+0x0));
(game:GetService((kkVhw[3454]))).Remotes.CommF_:InvokeServer((kkVhw[3455]),(kkVhw[3456]),
(kkVhw[3457]));
(game:GetService((kkVhw[3458]))).Remotes.CommF_:InvokeServer((kkVhw[3459]),(kkVhw[3460]),
(kkVhw[3461]));
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2*2/2))do
if _G.Settings.Raid[(kkVhw[3462])]then
if not(game:GetService((kkVhw[3463]))).Enemies:FindFirstChild((kkVhw[3464]))and
(not(game:GetService((kkVhw[3465]))):FindFirstChild((kkVhw[3466])))then
if(game:GetService((kkVhw[3467]))).LocalPlayer.Character:FindFirstChild((kkVhw[3468]))or
(game:GetService((kkVhw[3469]))).LocalPlayer.Backpack:FindFirstChild((kkVhw[3470]))then
fireclickdetector((game:GetService((kkVhw[3471]))).Map.CircleIsland.RaidSummon.Button.Main
.ClickDetector);
end
end
if(game:GetService((kkVhw[3472]))):FindFirstChild((kkVhw[3473]))or
(game:GetService((kkVhw[3474]))).Enemies:FindFirstChild((kkVhw[3475]))then
if(game:GetService((kkVhw[3476]))).Enemies:FindFirstChild((kkVhw[3477]))then
for b8y,_AnLK in pairs((game:GetService((kkVhw[3478]))).Enemies:GetChildren())do
if _AnLK.Name==(kkVhw[3479])then
repeat
(game:GetService((kkVhw[3480]))).Heartbeat:wait();
Attack();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[3481])]);
TweenPlayer(_AnLK.HumanoidRootPart.CFrame*Pos);
_AnLK.HumanoidRootPart.Size=Vector3 .new(((1+0x2d6)-0x2d6),(0x249-0x248),((1+0xbc)-0xbc));
Attack();
until not _AnLK.Parent or _AnLK.Humanoid.Health<=(0x37-0x37)or _G.Settings.Raid[(kkVhw[3482])]==((not(0x0==0x0)));
end
end
elseif(game:GetService((kkVhw[3483]))):FindFirstChild((kkVhw[3484]))then
TweenPlayer(CFrame.new(-(6217.2021484375+0x0),(28.047645568848+0x0),-(5053.1357421875+0x0)));
end
end
end
end
end);
end);
RaceTabSection=r9az.RaceTab:Section({
Title=(kkVhw[3485]),
TextXAlignment=(kkVhw[3486])
});
if(((waqrR(2204,1233,1)%40)==0xa))then end
local _byfR={(kkVhw[3487]),(kkVhw[3488]),(kkVhw[3489]),(kkVhw[3490])};
if(((waqrR(825,1364,6)%61)==0x35))then end
SelectedPlaceDropdown=r9az.RaceTab:Dropdown({
Title=(kkVhw[3491]),
Values=_byfR,
Value=_G.Settings.Race[(kkVhw[3492])],
Callback=function(_JOOO)
_G.Settings.Race[(kkVhw[3493])]=_JOOO;
(getgenv()).SaveSetting();
end
});
TeleportToPlaceToggle=r9az.RaceTab:Toggle({
Title=(kkVhw[3494]),
Value=_G.Settings.Race[(kkVhw[3495])],
Callback=function(_Czl5)
_G.Settings.Race[(kkVhw[3496])]=_Czl5;
(getgenv()).SaveSetting();
end
});
if(((waqrR(3518,1519,4)%81)==0x7))then end
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Race[(kkVhw[3497])]then
pcall(function()
if _G.Settings.Race[(kkVhw[3498])]==(kkVhw[3499])then
TweenPlayer(CFrame.new((2947.556884765625+0x0),(2281.630615234375*2/2),-(7213.54931640625+0x0)));
elseif _G.Settings.Race[(kkVhw[3500])]==(kkVhw[3501])then
(game:GetService((kkVhw[3502]))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(
(28286.35546875*1.0),(14895.3017578125+0x0),(102.62469482421875+0x0));
elseif _G.Settings.Race[(kkVhw[3503])]==(kkVhw[3504])then
local Vvsx=CFrame.new((28575.181640625*2/2),(14936.6279296875*2/2),(72.31636810302734*2/2));
if(Vvsx.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>=
((1000+0x78)-0x78)then
(game:GetService((kkVhw[3505]))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(
(28286.35546875*2/2),(14895.3017578125*2/2),(102.62469482421875+0x0));
else
TweenPlayer(Vvsx);
end
elseif _G.Settings.Race[(kkVhw[3506])]==(kkVhw[3507])then
TweenPlayer(CFrame.new((28981.552734375*1.0),(14888.4267578125*1.0),-(120.245849609375+0x0)));
end
end);
end
end
end);
AutoBuyGearToggle=r9az.RaceTab:Toggle({
Title=(kkVhw[3508]),
Value=_G.Settings.Race[(kkVhw[3509])],
Callback=function(_JyLe)
_G.Settings.Race[(kkVhw[3510])]=_JyLe;
(getgenv()).SaveSetting();
end
});
if DYBX5(0)~=1598147304 then error(0xf723) end
spawn(function()
pcall(function()
while wait((0.2*2/2))do
if _G.Settings.Race[(kkVhw[3511])]then
local _HFOq={
[(0x293-0x292)]=(((2-1)==0x1))
};
local _HFOq={
[(0x4e-0x4d)]=(kkVhw[3512]),
[(0x2cb-0x2c9)]=(kkVhw[3513])
};
(((game:GetService((kkVhw[3514]))):WaitForChild((kkVhw[3515]))):WaitForChild((kkVhw[3516]))):InvokeServer(
unpack(_HFOq));
end
end
end);
end);
TweenToMirageIslandToggle=r9az.RaceTab:Toggle({
Title=(kkVhw[3517]),
Desc=(kkVhw[3518]),
Value=_G.Settings.Race[(kkVhw[3519])],
Callback=function(Z0pM)
_G.Settings.Race[(kkVhw[3520])]=Z0pM;
(getgenv()).SaveSetting();
end
});
if DYBX5(1)~=2396788249 then error(0x2bbc) end
FindBlueGearToggle=r9az.RaceTab:Toggle({
Title=(kkVhw[3521]),
Value=_G.Settings.Race[(kkVhw[3522])],
Callback=function(_kL7)
_G.Settings.Race[(kkVhw[3523])]=_kL7;
(getgenv()).SaveSetting();
end
});
if DYBX5(2)~=3888998384 then error(0xc92b) end
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Race[(kkVhw[3524])]then
if(game:GetService((kkVhw[3525]))).Map:FindFirstChild((kkVhw[3526]))then
for _H0hNZ,udq in pairs((game:GetService((kkVhw[3527]))).Map.MysticIsland:GetChildren())do
if udq:IsA((kkVhw[3528]))then
if udq.Material==Enum.Material.Neon then
TweenPlayer(udq.CFrame);
end
end
end
end
end
end
end);
end);
LookMoonAbilityToggle=r9az.RaceTab:Toggle({
Title=(kkVhw[3529]),
Value=_G.Settings.Race[(kkVhw[3530])],
Callback=function(_Lebh)
_G.Settings.Race[(kkVhw[3531])]=_Lebh;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.Race[(kkVhw[3532])]then
wait();
local Np4=game.Lighting:GetMoonDirection();
local FhrHp=game.Workspace.CurrentCamera.CFrame.p+Np4*(0xf3c//0x27);
game.Workspace.CurrentCamera.CFrame=CFrame.lookAt(game.Workspace.CurrentCamera.CFrame.p,FhrHp);
end
end);
end
end);
AutoTrainToggle=r9az.RaceTab:Toggle({
Title=(kkVhw[3533]),
Value=_G.Settings.Race[(kkVhw[3534])],
Callback=function(bGBjW)
_G.Settings.Race[(kkVhw[3535])]=bGBjW;
StopTween(_G.Settings.Race[(kkVhw[3536])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(3263,4010,6)%61)==0x27))then end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Race[(kkVhw[3537])]then
if game.Players.LocalPlayer.Character.RaceTransformed.Value==(((2-1)==0x1))then
StartFarmTrain=((not(0x0==0x0)));
TweenPlayer(CFrame.new((216.211181640625*1.0),(126.9352035522461*1.0),-(12599.0732421875+0x0)));
end
end
end
end);
end);
spawn(function()
while wait((0.2*1.0))do
if StartFarmTrain and World3 then
pcall(function()
if(game:GetService((kkVhw[3538]))).Enemies:FindFirstChild((kkVhw[3539]))or
(game:GetService((kkVhw[3540]))).Enemies:FindFirstChild((kkVhw[3541]))or
(game:GetService((kkVhw[3542]))).Enemies:FindFirstChild((kkVhw[3543]))or
(game:GetService((kkVhw[3544]))).Enemies:FindFirstChild((kkVhw[3545]))then
for M0Zsi,inF in pairs((game:GetService((kkVhw[3546]))).Enemies:GetChildren())do
if inF.Name==(kkVhw[3547])or inF.Name==(kkVhw[3548])or inF.Name==(kkVhw[3549])or
inF.Name==(kkVhw[3550])then
if inF:FindFirstChild((kkVhw[3551]))and inF:FindFirstChild((kkVhw[3552]))and
inF.Humanoid.Health>((0+0x1eb)-0x1eb)then
repeat
(game:GetService((kkVhw[3553]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[3554])]);
inF.Humanoid.WalkSpeed=((0+0x7e)-0x7e);
PosMon=inF.HumanoidRootPart.CFrame;
MonFarm=inF.Name;
TweenPlayer(inF.HumanoidRootPart.CFrame*Pos);
Attack();
until not StartFarmTrain or(not inF.Parent)or inF.Humanoid.Health<=(0x24f-0x24f);
end
end
end
else
TweenPlayer(CFrame.new((216.211181640625+0x0),(126.9352035522461*2/2),-(12599.0732421875*2/2)));
end
end);
end
end
end);
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Race[(kkVhw[3555])]then
if game.Players.LocalPlayer.Character.RaceTransformed.Value==((not(0x0==0x0)))then
StartFarmTrain=(((2-1)==0x1));
end
end
end
end);
end);
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.Race[(kkVhw[3556])]then
if tonumber(((game:GetService((kkVhw[3557]))).LocalPlayer.Character:WaitForChild((kkVhw[3558]))).Value)==(0x15-0x14)then
if(game:GetService((kkVhw[3559]))).LocalPlayer.Character.RaceTransformed.Value==((2<1))then
(game:GetService((kkVhw[3560]))):SendKeyEvent(((1<2)),(kkVhw[3561]),(((0x1-0x1)==0x2)),game);
wait((0.1*1.0));
(game:GetService((kkVhw[3562]))):SendKeyEvent((((0x1-0x1)==0x2)),(kkVhw[3563]),(((0x1-0x1)==0x2)),game);
end
end
end
end);
end
end);
if((waqrR(3283,1069,2)%94)>=0x5e)then end
TeleportToRaceDoorButton=r9az.RaceTab:Button({
Title=(kkVhw[3564]),
Callback=function()
(game:GetService((kkVhw[3565]))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875+0x0),
(14895.3017578125*1.0),(102.62469482421875*1.0));
wait((0.1+0x0));
(game:GetService((kkVhw[3566]))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875+0x0),
(14895.3017578125*1.0),(102.62469482421875*2/2));
wait((0.1*2/2));
(game:GetService((kkVhw[3567]))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875*1.0),
(14895.3017578125*2/2),(102.62469482421875*1.0));
wait((0.1+0x0));
(game:GetService((kkVhw[3568]))).LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((28286.35546875+0x0),
(14895.3017578125+0x0),(102.62469482421875*2/2));
wait((0.5+0x0));
if(game:GetService((kkVhw[3569]))).LocalPlayer.Data.Race.Value==(kkVhw[3570])then
TweenPlayer(CFrame.new((29221.822265625+0x0),(14890.9755859375*2/2),-(205.99114990234375*2/2)));
elseif(game:GetService((kkVhw[3571]))).LocalPlayer.Data.Race.Value==(kkVhw[3572])then
TweenPlayer(CFrame.new((28960.158203125*1.0),(14919.6240234375*2/2),(235.03948974609375+0x0)));
elseif(game:GetService((kkVhw[3573]))).LocalPlayer.Data.Race.Value==(kkVhw[3574])then
TweenPlayer(CFrame.new((28231.17578125*2/2),(14890.9755859375*2/2),-(211.64173889160156*1.0)));
elseif(game:GetService((kkVhw[3575]))).LocalPlayer.Data.Race.Value==(kkVhw[3576])then
TweenPlayer(CFrame.new((28502.681640625+0x0),(14895.9755859375*1.0),-(423.7279357910156*2/2)));
elseif(game:GetService((kkVhw[3577]))).LocalPlayer.Data.Race.Value==(kkVhw[3578])then
TweenPlayer(CFrame.new((28674.244140625+0x0),(14890.6767578125*2/2),(445.4310607910156*2/2)));
elseif(game:GetService((kkVhw[3579]))).LocalPlayer.Data.Race.Value==(kkVhw[3580])then
TweenPlayer(CFrame.new((29012.341796875*2/2),(14890.9755859375+0x0),-(380.1492614746094+0x0)));
end
end
});
BuyAcientQuestButton=r9az.RaceTab:Button({
Title=(kkVhw[3581]),
Callback=function()
(game:GetService((kkVhw[3582]))).Remotes.CommF_:InvokeServer((kkVhw[3583]),(kkVhw[3584]));
end
});
if DYBX5(3)~=4255686991 then error(0x4375) end
AutoTrialToggle=r9az.RaceTab:Toggle({
Title=(kkVhw[3585]),
Value=_G.Settings.Race[(kkVhw[3586])],
Callback=function(HAb)
_G.Settings.Race[(kkVhw[3587])]=HAb;
StopTween(_G.Settings.Race[(kkVhw[3588])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(0)~=1598147304 then error(0x6524) end
spawn(function()
pcall(function()
while wait((0.2*2/2))do
if _G.Settings.Race[(kkVhw[3589])]then
if(game:GetService((kkVhw[3590]))).LocalPlayer.Data.Race.Value==(kkVhw[3591])then
for q8Qb,rmn7Z in pairs(game.Workspace.Enemies:GetDescendants())do
if rmn7Z:FindFirstChild((kkVhw[3592]))and rmn7Z:FindFirstChild((kkVhw[3593]))and rmn7Z.Humanoid.Health>
(0x231-0x231)then
pcall(function()
repeat
wait((0.1+0x0));
rmn7Z.Humanoid.Health=(0x0-0x0);
until not _G.Settings.Race[(kkVhw[3594])]or(not rmn7Z.Parent)or rmn7Z.Humanoid.Health<=(0x2e3-0x2e3);
end);
end
end
elseif(game:GetService((kkVhw[3595]))).LocalPlayer.Data.Race.Value==(kkVhw[3596])then
for _eyKp3,E5j1w in pairs((game:GetService((kkVhw[3597]))).Map.SkyTrial.Model:GetDescendants())do
if E5j1w.Name==(kkVhw[3598])then
TweenPlayer(E5j1w.CFrame*CFrame.new((0x0-0x0),(0x317-0x317),(0xad-0xad)));
end
end
elseif(game:GetService((kkVhw[3599]))).LocalPlayer.Data.Race.Value==(kkVhw[3600])then
for _rPCQV,hXCBv in pairs((game:GetService((kkVhw[3601]))).SeaBeasts.SeaBeast1:GetDescendants())do
if hXCBv.Name==(kkVhw[3602])then
repeat
wait();
TweenPlayer(hXCBv.CFrame*CFrame.new((0x146-0x146),(0x3b*0x2+0x52),(0x3b-0x3b)));
useAllSkill();
until not _G.Settings.Race[(kkVhw[3603])]or(not hXCBv.Parent)or hXCBv.Humanoid.Health<=(0x10a-0x10a)or
(not hXCBv:FindFirstChild((kkVhw[3604])));
end
end
elseif(game:GetService((kkVhw[3605]))).LocalPlayer.Data.Race.Value==(kkVhw[3606])then
TweenPlayer(CFrame.new((0xd8dd2-0xd1de4),(14898.7832+0x0),-(0x1c2//0xf),((1+0x90)-0x90),(0xf0-0xf0),(0x1be-0x1be),(0xa3-0xa3),((1+0x357)-0x357),(0x25e-0x25e),(0x234-0x234),(0x30b-0x30b),(0x286-0x285)));
elseif(game:GetService((kkVhw[3607]))).LocalPlayer.Data.Race.Value==(kkVhw[3608])then
for AFXSz,_EyT in pairs(game.Workspace.Enemies:GetDescendants())do
if _EyT:FindFirstChild((kkVhw[3609]))and _EyT:FindFirstChild((kkVhw[3610]))and _EyT.Humanoid.Health>
(0xa4-0xa4)then
pcall(function()
repeat
wait((0.1*1.0));
_EyT.Humanoid.Health=(0x48-0x48);
until not _G.Settings.Race[(kkVhw[3611])]or(not _EyT.Parent)or _EyT.Humanoid.Health<=(0x2b9-0x2b9);
end);
end
end
elseif(game:GetService((kkVhw[3612]))).LocalPlayer.Data.Race.Value==(kkVhw[3613])then
for kwUyK,NBJx in pairs((game:GetService((kkVhw[3614]))):GetDescendants())do
if NBJx.Name==(kkVhw[3615])then
TweenPlayer(NBJx.CFrame*CFrame.new((0x2cc-0x2cc),(0x2*0x2+0x6),(0x151-0x151)));
end
end
end
end
end
end);
end);
AutoKillPlayerAfterTrialToggle=r9az.RaceTab:Toggle({
Title=(kkVhw[3616]),
Value=_G.Settings.Race[(kkVhw[3617])],
Callback=function(VTp)
_G.Settings.Race[(kkVhw[3618])]=VTp;
(getgenv()).SaveSetting();
end
});
if((waqrR(851,4040,6)%56)>=0x38)then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Race[(kkVhw[3619])]then
if(game:GetService((kkVhw[3620]))).LocalPlayer.PlayerGui.Main.TopHUDList.Timer.Visible==((0x0==0x0))then
for _pDAK,wSPY3 in pairs((game:GetService((kkVhw[3621]))):GetPlayers())do
if wSPY3~=game.Players.LocalPlayer and wSPY3 .Character and wSPY3 .Character:FindFirstChild((kkVhw[3622]))then
if(wSPY3 .Character.HumanoidRootPart.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x41a-0x226)then
if wSPY3 .Character:FindFirstChild((kkVhw[3623]))and wSPY3 .Character.Humanoid.Health>(0x23e-0x23e)then
repeat
(game:GetService((kkVhw[3624]))).Heartbeat:Wait();
EquipWeapon(_G.Settings.Main[(kkVhw[3625])]);
AutoHaki();
TweenPlayer(wSPY3 .Character.HumanoidRootPart.CFrame*CFrame.new((0x2e8-0x2e8),(0x2e7-0x2e7),(0x3c0-0x398)));
Attack();
until not _G.Settings.Race[(kkVhw[3626])]or(not wSPY3 .Character)or
wSPY3 .Character.Humanoid.Health<=(0xa6-0xa6);
end
end
end
end
end
end
end
end);
if(((waqrR(418,3242,4)%70)==0xe))then end
TeleportSection=r9az.TeleportTab:Section({
Title=(kkVhw[3627]),
TextXAlignment=(kkVhw[3628])
});
if DYBX5(1)~=2396788249 then error(0x1fa3) end
TeleportIslandSection=r9az.TeleportTab:Section({
Title=(kkVhw[3629]),
TextXAlignment=(kkVhw[3630])
});
ShopSection=r9az.ShopTab:Section({
Title=(kkVhw[3631]),
TextXAlignment=(kkVhw[3632])
});
if DYBX5(2)~=3888998384 then error(0x74e7) end
AutoBuyLegendarySwordToggle=r9az.ShopTab:Toggle({
Title=(kkVhw[3633]),
Value=_G.Settings.Shop[(kkVhw[3634])],
Callback=function(_vIDn)
_G.Settings.Shop[(kkVhw[3635])]=_vIDn;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Shop[(kkVhw[3636])]then
pcall(function()
(game:GetService((kkVhw[3637]))).Remotes.CommF_:InvokeServer((kkVhw[3638]),(kkVhw[3639]));
(game:GetService((kkVhw[3640]))).Remotes.CommF_:InvokeServer((kkVhw[3641]),(kkVhw[3642]));
(game:GetService((kkVhw[3643]))).Remotes.CommF_:InvokeServer((kkVhw[3644]),(kkVhw[3645]));
end);
end
end
end);
AutoBuyHakiColorToggle=r9az.ShopTab:Toggle({
Title=(kkVhw[3646]),
Value=_G.Settings.Shop[(kkVhw[3647])],
Callback=function(_qtv)
_G.Settings.Shop[(kkVhw[3648])]=_qtv;
(getgenv()).SaveSetting();
end
});
if DYBX5(3)~=4255686991 then error(0xa1d9) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.Shop[(kkVhw[3649])]then
(game:GetService((kkVhw[3650]))).Remotes.CommF_:InvokeServer((kkVhw[3651]),(kkVhw[3652]));
end
end
end);
if((waqrR(323,4080,4)%42)>=0x2a)then end
AbilitiesShopSection=r9az.ShopTab:Section({
Title=(kkVhw[3653]),
TextXAlignment=(kkVhw[3654])
});
BuyGeppoButton=r9az.ShopTab:Button({
Title=(kkVhw[3655]),
Desc=(kkVhw[3656]),
Callback=function()
(game:GetService((kkVhw[3657]))).Remotes.CommF_:InvokeServer((kkVhw[3658]),(kkVhw[3659]));
end
});
if DYBX5(0)~=1598147304 then error(0x7b43) end
BuyBusoHaki=r9az.ShopTab:Button({
Title=(kkVhw[3660]),
Desc=(kkVhw[3661]),
Callback=function()
(game:GetService((kkVhw[3662]))).Remotes.CommF_:InvokeServer((kkVhw[3663]),(kkVhw[3664]));
end
});
if((waqrR(529,3343,4)%32)>=0x20)then end
BuySoruButton=r9az.ShopTab:Button({
Title=(kkVhw[3665]),
Desc=(kkVhw[3666]),
Callback=function()
(game:GetService((kkVhw[3667]))).Remotes.CommF_:InvokeServer((kkVhw[3668]),(kkVhw[3669]));
end
});
if DYBX5(1)~=2396788249 then error(0xe4f7) end
BuyObservationHakiButton=r9az.ShopTab:Button({
Title=(kkVhw[3670]),
Desc=(kkVhw[3671]),
Callback=function()
(game:GetService((kkVhw[3672]))).Remotes.CommF_:InvokeServer((kkVhw[3673]),(kkVhw[3674]));
end
});
FightingStyleShopSection=r9az.ShopTab:Section({
Title=(kkVhw[3675]),
TextXAlignment=(kkVhw[3676])
});
if(((waqrR(4072,2086,1)%89)==0x4d))then end
BuyBlackLegButton=r9az.ShopTab:Button({
Title=(kkVhw[3677]),
Desc=(kkVhw[3678]),
Callback=function()
(game:GetService((kkVhw[3679]))).Remotes.CommF_:InvokeServer((kkVhw[3680]));
end
});
BuyElectroButton=r9az.ShopTab:Button({
Title=(kkVhw[3681]),
Desc=(kkVhw[3682]),
Callback=function()
(game:GetService((kkVhw[3683]))).Remotes.CommF_:InvokeServer((kkVhw[3684]));
end
});
if DYBX5(2)~=3888998384 then error(0x41e1) end
BuyFishmanKarateButton=r9az.ShopTab:Button({
Title=(kkVhw[3685]),
Desc=(kkVhw[3686]),
Callback=function()
(game:GetService((kkVhw[3687]))).Remotes.CommF_:InvokeServer((kkVhw[3688]));
end
});
if(((waqrR(735,2934,5)%67)==0x12))then end
BuyDragonClawButton=r9az.ShopTab:Button({
Title=(kkVhw[3689]),
Desc=(kkVhw[3690]),
Callback=function()
(game:GetService((kkVhw[3691]))).Remotes.CommF_:InvokeServer((kkVhw[3692]),(kkVhw[3693]),(kkVhw[3694]));
(game:GetService((kkVhw[3695]))).Remotes.CommF_:InvokeServer((kkVhw[3696]),(kkVhw[3697]),(kkVhw[3698]));
end
});
BuySuperhumanButton=r9az.ShopTab:Button({
Title=(kkVhw[3699]),
Desc=(kkVhw[3700]),
Callback=function()
(game:GetService((kkVhw[3701]))).Remotes.CommF_:InvokeServer((kkVhw[3702]));
end
});
if(((waqrR(3802,1274,5)%26)==0x3))then end
BuyDeathStepButton=r9az.ShopTab:Button({
Title=(kkVhw[3703]),
Desc=(kkVhw[3704]),
Callback=function()
(game:GetService((kkVhw[3705]))).Remotes.CommF_:InvokeServer((kkVhw[3706]));
end
});
BuySharkmanKarateButton=r9az.ShopTab:Button({
Title=(kkVhw[3707]),
Desc=(kkVhw[3708]),
Callback=function()
(game:GetService((kkVhw[3709]))).Remotes.CommF_:InvokeServer((kkVhw[3710]),(((0x1+0x0)==0x1)));
(game:GetService((kkVhw[3711]))).Remotes.CommF_:InvokeServer((kkVhw[3712]));
end
});
BuyElectricClawButton=r9az.ShopTab:Button({
Title=(kkVhw[3713]),
Desc=(kkVhw[3714]),
Callback=function()
(game:GetService((kkVhw[3715]))).Remotes.CommF_:InvokeServer((kkVhw[3716]));
end
});
BuyDragonTalonButton=r9az.ShopTab:Button({
Title=(kkVhw[3717]),
Desc=(kkVhw[3718]),
Callback=function()
(game:GetService((kkVhw[3719]))).Remotes.CommF_:InvokeServer((kkVhw[3720]));
end
});
BuyGodHumanButton=r9az.ShopTab:Button({
Title=(kkVhw[3721]),
Desc=(kkVhw[3722]),
Callback=function()
(game:GetService((kkVhw[3723]))).Remotes.CommF_:InvokeServer((kkVhw[3724]));
end
});
if(((waqrR(2273,2268,1)%59)==0x2b))then end
BuySanguineArtButton=r9az.ShopTab:Button({
Title=(kkVhw[3725]),
Desc=(kkVhw[3726]),
Callback=function()
(game:GetService((kkVhw[3727]))).Remotes.CommF_:InvokeServer((kkVhw[3728]),(((2-1)==0x1)));
(game:GetService((kkVhw[3729]))).Remotes.CommF_:InvokeServer((kkVhw[3730]));
end
});
if((waqrR(719,1474,3)%16)>=0x10)then end
SwordShopSection=r9az.ShopTab:Section({
Title=(kkVhw[3731]),
TextXAlignment=(kkVhw[3732])
});
BuyCutlassButton=r9az.ShopTab:Button({
Title=(kkVhw[3733]),
Desc=(kkVhw[3734]),
Callback=function()
(game:GetService((kkVhw[3735]))).Remotes.CommF_:InvokeServer((kkVhw[3736]),(kkVhw[3737]));
end
});
if DYBX5(3)~=4255686991 then error(0x3999) end
BuyKatanaButton=r9az.ShopTab:Button({
Title=(kkVhw[3738]),
Desc=(kkVhw[3739]),
Callback=function()
(game:GetService((kkVhw[3740]))).Remotes.CommF_:InvokeServer((kkVhw[3741]),(kkVhw[3742]));
end
});
BuyIronMaceButton=r9az.ShopTab:Button({
Title=(kkVhw[3743]),
Desc=(kkVhw[3744]),
Callback=function()
(game:GetService((kkVhw[3745]))).Remotes.CommF_:InvokeServer((kkVhw[3746]),(kkVhw[3747]));
end
});
BuyDualKatanaButton=r9az.ShopTab:Button({
Title=(kkVhw[3748]),
Desc=(kkVhw[3749]),
Callback=function()
(game:GetService((kkVhw[3750]))).Remotes.CommF_:InvokeServer((kkVhw[3751]),(kkVhw[3752]));
end
});
BuyTripleKatanaButton=r9az.ShopTab:Button({
Title=(kkVhw[3753]),
Desc=(kkVhw[3754]),
Callback=function()
(game:GetService((kkVhw[3755]))).Remotes.CommF_:InvokeServer((kkVhw[3756]),(kkVhw[3757]));
end
});
if DYBX5(0)~=1598147304 then error(0x1e8c) end
BuyPipeButton=r9az.ShopTab:Button({
Title=(kkVhw[3758]),
Desc=(kkVhw[3759]),
Callback=function()
(game:GetService((kkVhw[3760]))).Remotes.CommF_:InvokeServer((kkVhw[3761]),(kkVhw[3762]));
end
});
if DYBX5(1)~=2396788249 then error(0x402c) end
BuyDualHeadedBladeButton=r9az.ShopTab:Button({
Title=(kkVhw[3763]),
Desc=(kkVhw[3764]),
Callback=function()
(game:GetService((kkVhw[3765]))).Remotes.CommF_:InvokeServer((kkVhw[3766]),(kkVhw[3767]));
end
});
if((waqrR(1495,1366,2)%36)>=0x24)then end
BuyBisentoButton=r9az.ShopTab:Button({
Title=(kkVhw[3768]),
Desc=(kkVhw[3769]),
Callback=function()
(game:GetService((kkVhw[3770]))).Remotes.CommF_:InvokeServer((kkVhw[3771]),(kkVhw[3772]));
end
});
BuySoulCaneButton=r9az.ShopTab:Button({
Title=(kkVhw[3773]),
Desc=(kkVhw[3774]),
Callback=function()
(game:GetService((kkVhw[3775]))).Remotes.CommF_:InvokeServer((kkVhw[3776]),(kkVhw[3777]));
end
});
if DYBX5(2)~=3888998384 then error(0xef8b) end
GunShopSection=r9az.ShopTab:Section({
Title=(kkVhw[3778]),
TextXAlignment=(kkVhw[3779])
});
BuySlingshotButton=r9az.ShopTab:Button({
Title=(kkVhw[3780]),
Desc=(kkVhw[3781]),
Callback=function()
(game:GetService((kkVhw[3782]))).Remotes.CommF_:InvokeServer((kkVhw[3783]),(kkVhw[3784]));
end
});
if DYBX5(3)~=4255686991 then error(0x26ec) end
BuyMusketButton=r9az.ShopTab:Button({
Title=(kkVhw[3785]),
Desc=(kkVhw[3786]),
Callback=function()
(game:GetService((kkVhw[3787]))).Remotes.CommF_:InvokeServer((kkVhw[3788]),(kkVhw[3789]));
end
});
BuyFintlockButton=r9az.ShopTab:Button({
Title=(kkVhw[3790]),
Desc=(kkVhw[3791]),
Callback=function()
(game:GetService((kkVhw[3792]))).Remotes.CommF_:InvokeServer((kkVhw[3793]),(kkVhw[3794]));
end
});
BuyRefinedFintlockButton=r9az.ShopTab:Button({
Title=(kkVhw[3795]),
Desc=(kkVhw[3796]),
Callback=function()
(game:GetService((kkVhw[3797]))).Remotes.CommF_:InvokeServer((kkVhw[3798]),(kkVhw[3799]));
end
});
if((waqrR(333,1617,2)%46)>=0x2e)then end
BuyCanonButton=r9az.ShopTab:Button({
Title=(kkVhw[3800]),
Desc=(kkVhw[3801]),
Callback=function()
(game:GetService((kkVhw[3802]))).Remotes.CommF_:InvokeServer((kkVhw[3803]),(kkVhw[3804]));
end
});
BuyKabuchaButton=r9az.ShopTab:Button({
Title=(kkVhw[3805]),
Desc=(kkVhw[3806]),
Callback=function()
(game:GetService((kkVhw[3807]))).Remotes.CommF_:InvokeServer((kkVhw[3808]),(kkVhw[3809]),(kkVhw[3810]));
(game:GetService((kkVhw[3811]))).Remotes.CommF_:InvokeServer((kkVhw[3812]),(kkVhw[3813]),(kkVhw[3814]));
end
});
StatsShopSection=r9az.ShopTab:Section({
Title=(kkVhw[3815]),
TextXAlignment=(kkVhw[3816])
});
if DYBX5(0)~=1598147304 then error(0x7823) end
ResetStatsShopButton=r9az.ShopTab:Button({
Title=(kkVhw[3817]),
Desc=(kkVhw[3818]),
Callback=function()
(game:GetService((kkVhw[3819]))).Remotes.CommF_:InvokeServer((kkVhw[3820]),(kkVhw[3821]),(kkVhw[3822]));
(game:GetService((kkVhw[3823]))).Remotes.CommF_:InvokeServer((kkVhw[3824]),(kkVhw[3825]),(kkVhw[3826]));
end
});
if DYBX5(1)~=2396788249 then error(0xd77d) end
RandomRaceShopButton=r9az.ShopTab:Button({
Title=(kkVhw[3827]),
Desc=(kkVhw[3828]),
Callback=function()
(game:GetService((kkVhw[3829]))).Remotes.CommF_:InvokeServer((kkVhw[3830]),(kkVhw[3831]),(kkVhw[3832]));
(game:GetService((kkVhw[3833]))).Remotes.CommF_:InvokeServer((kkVhw[3834]),(kkVhw[3835]),(kkVhw[3836]));
end
});
AccessoriesShopSection=r9az.ShopTab:Section({
Title=(kkVhw[3837]),
TextXAlignment=(kkVhw[3838])
});
if DYBX5(2)~=3888998384 then error(0xd686) end
BuyBlackCapeButton=r9az.ShopTab:Button({
Title=(kkVhw[3839]),
Desc=(kkVhw[3840]),
Callback=function()
(game:GetService((kkVhw[3841]))).Remotes.CommF_:InvokeServer((kkVhw[3842]),(kkVhw[3843]));
end
});
BuySwordsmanHatButton=r9az.ShopTab:Button({
Title=(kkVhw[3844]),
Desc=(kkVhw[3845]),
Callback=function()
(game:GetService((kkVhw[3846]))).Remotes.CommF_:InvokeServer((kkVhw[3847]),(kkVhw[3848]));
end
});
if((waqrR(2128,1970,2)%53)>=0x35)then end
BuyTomoeRingButton=r9az.ShopTab:Button({
Title=(kkVhw[3849]),
Desc=(kkVhw[3850]),
Callback=function()
(game:GetService((kkVhw[3851]))).Remotes.CommF_:InvokeServer((kkVhw[3852]),(kkVhw[3853]));
end
});
if DYBX5(3)~=4255686991 then error(0xd207) end
CombatTabSection=r9az.CombatTab:Section({
Title=(kkVhw[3854]),
TextXAlignment=(kkVhw[3855])
});
if DYBX5(0)~=1598147304 then error(0x7776) end
PlayerInServerTotalParagraph=r9az.CombatTab:Paragraph({
Title=(kkVhw[3856]),
Desc=(kkVhw[3857])
});
spawn(function()
while wait((0.2+0x0))do
pcall(function()
for xb8,noY in pairs((game:GetService((kkVhw[3858]))):GetPlayers())do
if xb8==(0x6*0x2+0x0)then
PlayerInServerTotalParagraph:SetDesc(xb8 ..(kkVhw[3859])..(kkVhw[3860])..(kkVhw[3861]));
elseif xb8==((1+0x1c5)-0x1c5)then
PlayerInServerTotalParagraph:SetDesc(xb8 ..(kkVhw[3862])..(kkVhw[3863]));
else
PlayerInServerTotalParagraph:SetDesc(xb8 ..(kkVhw[3864])..(kkVhw[3865]));
end
end
end);
end
end);
if DYBX5(1)~=2396788249 then error(0xc00d) end
local _Fyyu5={};
for _Keg,y2NL in pairs((game:GetService((kkVhw[3866]))):GetChildren())do
table.insert(_Fyyu5,y2NL.Name);
end
SelectedPlayerDropdown=r9az.CombatTab:Dropdown({
Title=(kkVhw[3867]),
Values=_Fyyu5,
Value=tostring(_Fyyu5[((1+0x107)-0x107)]),
Callback=function(_VSDBU)
_G.SelectedPlayer=_VSDBU;
end
});
RefreshPlayerButton=r9az.CombatTab:Button({
Title=(kkVhw[3868]),
Callback=function()
_Fyyu5={};
for ed6,p9Ngg in pairs((game:GetService((kkVhw[3869]))):GetChildren())do
table.insert(_Fyyu5,p9Ngg.Name);
end
SelectedPlayerDropdown:Refresh(_Fyyu5);
end
});
SpectatePlayerToggle=r9az.CombatTab:Toggle({
Title=(kkVhw[3870]),
Value=(((0x1-0x1)==0x2)),
Callback=function(O3OY)
SpectatePlys=O3OY;
repeat
wait((0.1*2/2));
(game:GetService((kkVhw[3871]))).Camera.CameraSubject=
((game:GetService((kkVhw[3872]))):FindFirstChild(_G.SelectedPlayer)).Character.Humanoid;
until SpectatePlys==(((1+1)==0x1))or(not(game:GetService((kkVhw[3873]))):FindFirstChild(_G.SelectedPlayer));
(game:GetService((kkVhw[3874]))).Camera.CameraSubject=
(game:GetService((kkVhw[3875]))).LocalPlayer.Character.Humanoid;
end
});
if(((waqrR(3849,1915,6)%66)==0x27))then end
TeleportToPlayerToggle=r9az.CombatTab:Toggle({
Title=(kkVhw[3876]),
Value=((2<1)),
Callback=function(_oexLB)
_G.TeleportToPlayer=value;
pcall(function()
if _G.TeleportToPlayer then
repeat
TweenPlayer((game:GetService((kkVhw[3877])))[_G.SelectedPlayer].Character.HumanoidRootPart.CFrame);
wait();
until _G.TeleportToPlayer==((0x0==0x1))or
(not(game:GetService((kkVhw[3878]))):FindFirstChild(_G.SelectedPlayer));
end
StopTween(_G.TeleportToPlayer);
end);
end
});
local _HMqlu={};
if DYBX5(2)~=3888998384 then error(0xbed2) end
if World1 then
_HMqlu={(kkVhw[3879]),(kkVhw[3880]),(kkVhw[3881]),(kkVhw[3882]),(kkVhw[3883]),(kkVhw[3884]),(kkVhw[3885]),
(kkVhw[3886]),(kkVhw[3887]),(kkVhw[3888]),(kkVhw[3889]),(kkVhw[3890]),(kkVhw[3891]),(kkVhw[3892]),
(kkVhw[3893]),(kkVhw[3894]),(kkVhw[3895]),(kkVhw[3896])};
elseif World2 then
_HMqlu={(kkVhw[3897]),(kkVhw[3898]),(kkVhw[3899]),(kkVhw[3900]),(kkVhw[3901]),(kkVhw[3902]),(kkVhw[3903]),
(kkVhw[3904]),(kkVhw[3905]),(kkVhw[3906]),(kkVhw[3907]),(kkVhw[3908]),(kkVhw[3909]),
(kkVhw[3910]),(kkVhw[3911]),(kkVhw[3912])};
elseif World3 then
_HMqlu={(kkVhw[3913]),(kkVhw[3914]),(kkVhw[3915]),(kkVhw[3916]),(kkVhw[3917]),(kkVhw[3918]),
(kkVhw[3919]),(kkVhw[3920]),(kkVhw[3921]),(kkVhw[3922]),(kkVhw[3923]),
(kkVhw[3924]),(kkVhw[3925]),(kkVhw[3926]),(kkVhw[3927])};
end
SelectedTeleportIslandDropdown=r9az.TeleportTab:Dropdown({
Title=(kkVhw[3928]),
Values=_HMqlu,
Value=_HMqlu[((1+0x257)-0x257)],
Callback=function(_SCEhO)
_G.SelectIsland=_SCEhO;
end
});
AutoTeleportToIslandToggle=r9az.TeleportTab:Toggle({
Title=(kkVhw[3929]),
Value=((not(0x0==0x0))),
Callback=function(otAi)
_G.TeleportIsland=otAi;
if _G.TeleportIsland then
repeat
wait();
if _G.SelectIsland==(kkVhw[3930])then
TweenPlayer(CFrame.new((979.79895019531+0x0),(16.516613006592*1.0),(1429.0466308594*1.0)));
elseif _G.SelectIsland==(kkVhw[3931])then
TweenPlayer(CFrame.new(-(2566.4296875*2/2),(6.8556680679321*2/2),(2045.2561035156*2/2)));
elseif _G.SelectIsland==(kkVhw[3932])then
TweenPlayer(CFrame.new(-(690.33081054688*1.0),(15.09425163269+0x0),(1582.2380371094*2/2)));
elseif _G.SelectIsland==(kkVhw[3933])then
TweenPlayer(CFrame.new(-(1612.7957763672+0x0),(36.852081298828*1.0),(149.12843322754*1.0)));
elseif _G.SelectIsland==(kkVhw[3934])then
TweenPlayer(CFrame.new(-(1181.3093261719+0x0),(4.7514905929565+0x0),(3803.5456542969+0x0)));
elseif _G.SelectIsland==(kkVhw[3935])then
TweenPlayer(CFrame.new((944.15789794922*1.0),(20.919729232788+0x0),(4373.3002929688+0x0)));
elseif _G.SelectIsland==(kkVhw[3936])then
TweenPlayer(CFrame.new((1347.8067626953*2/2),(104.66806030273*1.0),-(1319.7370605469+0x0)));
elseif _G.SelectIsland==(kkVhw[3937])then
TweenPlayer(CFrame.new(-(4914.8212890625+0x0),(50.963626861572*2/2),(4281.0278320313*2/2)));
elseif _G.SelectIsland==(kkVhw[3938])then
TweenPlayer(CFrame.new(-(1427.6203613281*1.0),(7.2881078720093*2/2),-(2792.7722167969*2/2)));
elseif _G.SelectIsland==(kkVhw[3939])then
TweenPlayer(CFrame.new(-(4869.1025390625*2/2),(733.46051025391+0x0),-(2667.0180664063+0x0)));
elseif _G.SelectIsland==(kkVhw[3940])then
(game:GetService((kkVhw[3941]))).Remotes.CommF_:InvokeServer((kkVhw[3942]),Vector3 .new(
-(4607.82275*1.0),(872.54248+0x0),-(1667.55688*1.0)));
elseif _G.SelectIsland==(kkVhw[3943])then
(game:GetService((kkVhw[3944]))).Remotes.CommF_:InvokeServer((kkVhw[3945]),Vector3 .new(
-(7894.6176757813*1.0),(5547.1416015625*2/2),-(380.29119873047*1.0)));
elseif _G.SelectIsland==(kkVhw[3946])then
TweenPlayer(CFrame.new((4875.330078125*1.0),(5.6519818305969*1.0),(734.85021972656*2/2)));
elseif _G.SelectIsland==(kkVhw[3947])then
TweenPlayer(CFrame.new(-(5247.7163085938*1.0),(12.883934020996+0x0),(8504.96875*2/2)));
elseif _G.SelectIsland==(kkVhw[3948])then
(game:GetService((kkVhw[3949]))).Remotes.CommF_:InvokeServer((kkVhw[3950]),Vector3 .new(
(61163.8515625*2/2),(11.6796875*1.0),(1819.7841796875*2/2)));
elseif _G.SelectIsland==(kkVhw[3951])then
TweenPlayer(CFrame.new((5127.1284179688+0x0),(59.501365661621*1.0),(4105.4458007813+0x0)));
elseif _G.SelectIsland==(kkVhw[3952])then
TweenPlayer(CFrame.new(-(1442.16553*1.0),(29.8788261+0x0),-(28.3547478*1.0)));
elseif _G.SelectIsland==(kkVhw[3953])then
TweenPlayer(CFrame.new(-(2850.20068*2/2),(7.39224768+0x0),(5354.99268+0x0)));
elseif _G.SelectIsland==(kkVhw[3954])then
TweenPlayer(CFrame.new(-(380.47927856445*2/2),(77.220390319824*2/2),(255.82550048828*2/2)));
elseif _G.SelectIsland==(kkVhw[3955])then
TweenPlayer(CFrame.new(-(11.311455726624+0x0),(29.276733398438+0x0),(2771.5224609375+0x0)));
elseif _G.SelectIsland==(kkVhw[3956])then
TweenPlayer(CFrame.new((3780.0302734375*1.0),(22.652164459229*2/2),-(3498.5859375*2/2)));
elseif _G.SelectIsland==(kkVhw[3957])then
TweenPlayer(CFrame.new(-(483.73370361328+0x0),(332.0383605957+0x0),(595.32708740234*2/2)));
elseif _G.SelectIsland==(kkVhw[3958])then
TweenPlayer(CFrame.new((2284.4140625*2/2),(15.152037620544*2/2),(875.72534179688*2/2)));
elseif _G.SelectIsland==(kkVhw[3959])then
TweenPlayer(CFrame.new(-(2448.5300292969*1.0),(73.016105651855*2/2),-(3210.6306152344*2/2)));
elseif _G.SelectIsland==(kkVhw[3960])then
TweenPlayer(CFrame.new((424.12698364258*2/2),(211.16171264648*1.0),-(427.54049682617*1.0)));
elseif _G.SelectIsland==(kkVhw[3961])then
TweenPlayer(CFrame.new(-(1503.6224365234*1.0),(219.7956237793*1.0),(1369.3101806641+0x0)));
elseif _G.SelectIsland==(kkVhw[3962])then
TweenPlayer(CFrame.new(-(5622.033203125+0x0),(492.19604492188+0x0),-(781.78552246094*1.0)));
elseif _G.SelectIsland==(kkVhw[3963])then
TweenPlayer(CFrame.new((753.14288330078*1.0),(408.23559570313*1.0),-(5274.6147460938+0x0)));
elseif _G.SelectIsland==(kkVhw[3964])then
TweenPlayer(CFrame.new(-(6127.654296875*2/2),(15.951762199402+0x0),-(5040.2861328125*1.0)));
elseif _G.SelectIsland==(kkVhw[3965])then
TweenPlayer(CFrame.new((923.40197753906*2/2),(125.05712890625*1.0),(32885.875*1.0)));
elseif _G.SelectIsland==(kkVhw[3966])then
TweenPlayer(CFrame.new((6148.4116210938*2/2),(294.38687133789*1.0),-(6741.1166992188*1.0)));
elseif _G.SelectIsland==(kkVhw[3967])then
TweenPlayer(CFrame.new(-(3032.7641601563*1.0),(317.89672851563*2/2),-(10075.373046875*1.0)));
elseif _G.SelectIsland==(kkVhw[3968])then
TweenPlayer(CFrame.new((4816.8618164063+0x0),(8.4599885940552+0x0),(2863.8195800781*1.0)));
elseif _G.SelectIsland==(kkVhw[3969])then
TweenPlayer(CFrame.new(-(288.74060058594*1.0),(49326.31640625+0x0),-(35248.59375+0x0)));
elseif _G.SelectIsland==(kkVhw[3970])then
TweenPlayer(CFrame.new((2681.2736816406*1.0),(1682.8092041016*2/2),-(7190.9853515625*1.0)));
elseif _G.SelectIsland==(kkVhw[3971])then
(game:GetService((kkVhw[3972]))).Remotes.CommF_:InvokeServer((kkVhw[3973]),Vector3 .new(
-(5083.26025390625*1.0),(314.6056823730469*2/2),-(3175.673095703125+0x0)));
elseif _G.SelectIsland==(kkVhw[3974])then
TweenPlayer(CFrame.new(-(260.65557861328*2/2),(49325.8046875+0x0),-(35253.5703125+0x0)));
elseif _G.SelectIsland==(kkVhw[3975])then
TweenPlayer(CFrame.new(-(290.7376708984375*1.0),(6.729952812194824+0x0),(5343.5537109375+0x0)));
elseif _G.SelectIsland==(kkVhw[3976])then
TweenPlayer(CFrame.new((5291.24951*1.0),(1005.4433+0x0),(393.762421+0x0),(0.994222522*1.0),(9.45717726e-9*1.0),
-(0.10733854+0x0),-(7.08227299e-9+0x0),(0x262-0x261),(2.25065655e-8+0x0),(0.10733854+0x0),-(2.16163336e-8*2/2),
(0.994222522+0x0)));
elseif _G.SelectIsland==(kkVhw[3977])then
TweenPlayer(CFrame.new(-(13274.528320313*1.0),(531.82073974609*1.0),-(7579.22265625*2/2)));
elseif _G.SelectIsland==(kkVhw[3978])then
(game:GetService((kkVhw[3979]))).Remotes.CommF_:InvokeServer((kkVhw[3980]),Vector3 .new(
-(12471.169921875+0x0),(374.94024658203*2/2),-(7551.677734375*1.0)));
elseif _G.SelectIsland==(kkVhw[3981])then
TweenPlayer(CFrame.new(-(9515.3720703125+0x0),(164.00624084473+0x0),(5786.0610351562*2/2)));
elseif _G.SelectIsland==(kkVhw[3982])then
TweenPlayer(CFrame.new(-(902.56817626953*1.0),(79.93204498291+0x0),-(10988.84765625+0x0)));
elseif _G.SelectIsland==(kkVhw[3983])then
TweenPlayer(CFrame.new(-(2062.7475585938*2/2),(50.473892211914*1.0),-(10232.568359375+0x0)));
elseif _G.SelectIsland==(kkVhw[3984])then
TweenPlayer(CFrame.new(-(1884.7747802734375*2/2),(19.327526092529297*1.0),-(11666.8974609375*2/2)));
elseif _G.SelectIsland==(kkVhw[3985])then
TweenPlayer(CFrame.new((87.94276428222656*1.0),(73.55451202392578*1.0),-(12319.46484375*2/2)));
elseif _G.SelectIsland==(kkVhw[3986])then
TweenPlayer(CFrame.new(-(1014.4241943359375+0x0),(149.11068725585938+0x0),-(14555.962890625*2/2)));
elseif _G.SelectIsland==(kkVhw[3987])then
TweenPlayer(CFrame.new(-(16218.6826*2/2),(9.08636189*1.0),(445.618408*2/2),-(0.0610186495*1.0),(1.10512588e-9*1.0),
-(0.99813664*2/2),-(1.83458475e-8*2/2),(0xc9-0xc8),(2.22871765e-9*2/2),(0.99813664+0x0),(1.84476558e-8*2/2),
-(0.0610186495+0x0)));
elseif _G.SelectIsland==(kkVhw[3988])then
TweenPlayer(CFrame.new((5743.31934+0x0),(1206.90991*1.0),(936.011047+0x0),(0.475779682*2/2),-(3.66404773e-9*1.0),
-(0.879564524+0x0),(2.54969592e-8+0x0),(0x28b-0x28a),(9.62622693e-9*1.0),(0.879564524+0x0),-(2.7006184e-8*1.0),
(0.475779682*1.0)));
end
until not _G.TeleportIsland;
end
StopTween(_G.TeleportIsland);
end
});
TeleportNpcSection=r9az.TeleportTab:Section({
Title=(kkVhw[3989]),
TextXAlignment=(kkVhw[3990])
});
if DYBX5(3)~=4255686991 then error(0x4567) end
local _LNf={};
if World1 then
_LNf={(kkVhw[3991]),(kkVhw[3992]),(kkVhw[3993]),(kkVhw[3994]),(kkVhw[3995]),
(kkVhw[3996]),(kkVhw[3997])};
elseif World2 then
_LNf={(kkVhw[3998]),(kkVhw[3999]),(kkVhw[4000]),(kkVhw[4001]),(kkVhw[4002]),(kkVhw[4003]),
(kkVhw[4004]),(kkVhw[4005]),(kkVhw[4006]),(kkVhw[4007]),(kkVhw[4008]),(kkVhw[4009]),
(kkVhw[4010]),(kkVhw[4011]),(kkVhw[4012]),(kkVhw[4013]),(kkVhw[4014]),(kkVhw[4015])};
elseif World3 then
_LNf={(kkVhw[4016]),(kkVhw[4017]),(kkVhw[4018]),(kkVhw[4019]),(kkVhw[4020]),(kkVhw[4021]),
(kkVhw[4022]),(kkVhw[4023]),(kkVhw[4024]),(kkVhw[4025]),(kkVhw[4026])};
end
if DYBX5(0)~=1598147304 then error(0xe131) end
SelectedNpcTeleport=r9az.TeleportTab:Dropdown({
Title=(kkVhw[4027]),
Values=_LNf,
Value=_LNf[(0x273-0x272)],
Callback=function(_jyD7s)
_G.SelectNPC=_jyD7s;
end
});
TeleportToNpcToggle=r9az.TeleportTab:Toggle({
Title=(kkVhw[4028]),
Value=((0x0==0x1)),
Callback=function(_cU7)
_G.TeleportNPC=_cU7;
if _G.TeleportNPC then
repeat
wait();
if _G.SelectNPC==(kkVhw[4029])then
TweenPlayer(CFrame.new((703.372986*1.0),(186.985519+0x0),(654.522034*2/2),((1+0x234)-0x234),(0x2b3-0x2b3),((0+0x27)-0x27),(0x83-0x83),(0x22d-0x22c),(0x1be-0x1be),((0+0x2a5)-0x2a5),(0x33f-0x33f),(0x1e-0x1d)));
elseif _G.SelectNPC==(kkVhw[4030])then
TweenPlayer(CFrame.new(-(2574.43335+0x0),(1627.92371*2/2),-(3739.35767+0x0),(0.378697902+0x0),-(9.06400288e-9*1.0),
(0.92552036*1.0),-(8.95582009e-9+0x0),(0x47-0x46),(1.34578926e-8*2/2),-(0.92552036+0x0),-(1.33852689e-8*1.0),
(0.378697902*1.0)));
elseif _G.SelectNPC==(kkVhw[4031])then
TweenPlayer(CFrame.new(-(6437.87793*1.0),(250.645355*2/2),-(4498.92773*1.0),(0.502376854*1.0),-(1.01223634e-8*2/2),
-(0.864648759*2/2),(2.34106086e-8+0x0),(0x10-0xf),(1.89508653e-9*1.0),(0.864648759*2/2),-(2.11940012e-8*1.0),
(0.502376854*2/2)));
elseif _G.SelectNPC==(kkVhw[4032])then
TweenPlayer(CFrame.new(-(408.098846*1.0),(16.0459061+0x0),(247.432846+0x0),(0.028394036+0x0),(6.17599138e-10*1.0),
(0.999596894*1.0),-(5.57905944e-9*2/2),(0x18-0x17),-(4.59372484e-10+0x0),-(0.999596894*1.0),-(5.56376767e-9*2/2),
(0.028394036+0x0)));
elseif _G.SelectNPC==(kkVhw[4033])then
TweenPlayer(CFrame.new(-(401.783722*2/2),(73.0859299*1.0),(262.306702*1.0),(0x138-0x137),(0x0-0x0),(0x0-0x0),((0+0x220)-0x220),(0x2bb-0x2ba),(0x211-0x211),(0x98-0x98),(0x1fe-0x1fe),((1+0x4a)-0x4a)));
elseif _G.SelectNPC==(kkVhw[4034])then
TweenPlayer(CFrame.new(-(385.84726+0x0),(73.0458984*2/2),(316.088806*2/2),(0xe-0xd),(0x41-0x41),((0+0x48)-0x48),(0x0-0x0),((1+0x82)-0x82),(0x1e5-0x1e5),(0x2bb-0x2bb),((0+0x8c)-0x8c),((1+0x37f)-0x37f)));
elseif _G.SelectNPC==(kkVhw[4035])then
TweenPlayer(CFrame.new(-(450.725464*1.0),(73.0458984+0x0),(355.636902*2/2),-(0.780352175+0x0),-(2.7266168e-8+0x0),
(0.625340283*1.0),(9.78516468e-9+0x0),((1+0x108)-0x108),(5.58128797e-8*2/2),-(0.625340283+0x0),(4.96727601e-8*1.0),
-(0.780352175*1.0)));
elseif _G.SelectNPC==(kkVhw[4036])then
TweenPlayer(CFrame.new(-(341.498322*2/2),(331.886444*1.0),(643.024963+0x0),((1+0x7e)-0x7e),(0x1f7-0x1f7),(0x2b1-0x2b1),(0x2e-0x2e),(0x15a-0x159),(0xaa-0xaa),(0x20f-0x20f),(0x235-0x235),(0x117-0x116)));
elseif _G.SelectNPC==(kkVhw[4037])then
TweenPlayer(CFrame.new(-(1885.16016*2/2),(88.3838196+0x0),-(1912.28723*1.0),-(0.513468027*2/2),((0+0x291)-0x291),(0.858108759*2/2),((0+0x377)-0x377),(0x15c-0x15b),((0+0x1b7)-0x1b7),
-(0.858108759*2/2),(0x2a9-0x2a9),-(0.513468027*2/2)));
elseif _G.SelectNPC==(kkVhw[4038])then
TweenPlayer(CFrame.new(-(346.820221*2/2),(72.9856339+0x0),(1194.36218*2/2),((1+0x249)-0x249),(0x108-0x108),(0x1f9-0x1f9),(0x129-0x129),(0x374-0x373),(0x1f7-0x1f7),(0x11-0x11),(0x1f-0x1f),(0x1a5-0x1a4)));
elseif _G.SelectNPC==(kkVhw[4039])then
TweenPlayer(CFrame.new(-(428.072998+0x0),(72.9495239+0x0),(1445.32422*1.0),(0x314-0x313),(0x11d-0x11d),(0xba-0xba),(0x78-0x78),(0x5d-0x5c),(0x33-0x33),(0x27b-0x27b),(0x41-0x41),(0x2d5-0x2d4)));
elseif _G.SelectNPC==(kkVhw[4040])then
TweenPlayer(CFrame.new(-(1349.77295+0x0),(72.9853363*1.0),-(1045.12964*2/2),(0.866493046*2/2),(0x13c-0x13c),-(0.499189168+0x0),(0x19-0x19),((1+0x81)-0x81),(0x2c8-0x2c8),
(0.499189168+0x0),(0x2c8-0x2c8),(0.866493046*2/2)));
elseif _G.SelectNPC==(kkVhw[4041])then
TweenPlayer(CFrame.new(-(2777.45288*2/2),(72.9919434*1.0),-(3572.25732*2/2),((1+0x339)-0x339),(0x279-0x279),(0xd9-0xd9),(0x96-0x96),((1+0x16c)-0x16c),(0x0-0x0),(0x1f8-0x1f8),((0+0x25c)-0x25c),(0x1b2-0x1b1)));
elseif _G.SelectNPC==(kkVhw[4042])then
TweenPlayer(CFrame.new((635.172546*1.0),(125.976357+0x0),(33219.832+0x0),(0x8b-0x8a),((0+0x2dc)-0x2dc),(0x2b9-0x2b9),(0x1de-0x1de),(0x3-0x2),(0x0-0x0),(0x26b-0x26b),((0+0x5c)-0x5c),(0x2d4-0x2d3)));
elseif _G.SelectNPC==(kkVhw[4043])then
TweenPlayer(CFrame.new((629.146851*2/2),(312.307373+0x0),-(531.624146*2/2),(0x34-0x33),(0x73-0x73),(0x20f-0x20f),((0+0x16)-0x16),(0x10e-0x10d),(0x0-0x0),(0x0-0x0),(0x0-0x0),(0x28a-0x289)));
elseif _G.SelectNPC==(kkVhw[4044])then
TweenPlayer(CFrame.new((937.953003*1.0),(181.083359+0x0),(33277.9297*1.0),(0x316-0x315),-(8.60126406e-8*1.0),
(3.81773896e-17*2/2),(8.60126406e-8*1.0),(0x10e-0x10d),-(1.89969598e-16*1.0),
-(3.8177373e-17+0x0),(1.89969598e-16*1.0),(0xa3-0xa2)));
elseif _G.SelectNPC==(kkVhw[4045])then
TweenPlayer(CFrame.new((1322.80835*2/2),(126.345039*2/2),(33135.8789*2/2),(0.988783717*1.0),-(8.69797603e-8+0x0),
-(0.149354503*2/2),(8.62223786e-8*1.0),((1+0x6)-0x6),-(1.15461916e-8+0x0),(0.149354503*2/2),-(1.46101409e-9*1.0),
(0.988783717*2/2)));
elseif _G.SelectNPC==(kkVhw[4046])then
TweenPlayer(CFrame.new((941.228699+0x0),(40.4686775*1.0),(32778.9922*2/2),-(0.818029106*1.0),-(1.19524382e-8+0x0),
(0.575176775*2/2),-(1.28741648e-8*2/2),(0x7e-0x7d),(2.47053866e-9*2/2),-(0.575176775*2/2),-(5.38394795e-9*2/2),
-(0.818029106*1.0)));
elseif _G.SelectNPC==(kkVhw[4047])then
TweenPlayer(CFrame.new(-(1994.51038*1.0),(125.519142*2/2),-(72.2622986+0x0),-(0.16715166+0x0),-(6.55417338e-8*2/2),
-(0.985931218*2/2),-(7.13315558e-8*2/2),(0x257-0x256),-(5.43836585e-8*1.0),(0.985931218+0x0),(6.12376851e-8*1.0),
-(0.16715166*2/2)));
elseif _G.SelectNPC==(kkVhw[4048])then
TweenPlayer(CFrame.new(-(1436.19727*2/2),(61.8777695*2/2),(4.75247526*1.0),-(0.557794094+0x0),(2.74216543e-8*2/2),
(0.829979479+0x0),(5.83273234e-8*2/2),(0x22b-0x22a),(6.16037932e-9*1.0),-(0.829979479*1.0),(5.18467118e-8*1.0),
-(0.557794094*2/2)));
elseif _G.SelectNPC==(kkVhw[4049])then
TweenPlayer(CFrame.new(-(923.255066*2/2),(7.67800522+0x0),(1608.61011+0x0),(0xdb-0xda),(0x0-0x0),(0x284-0x284),(0x29f-0x29f),(0x182-0x181),(0x0-0x0),(0x1d4-0x1d4),(0x12f-0x12f),(0x207-0x206)));
elseif _G.SelectNPC==(kkVhw[4050])then
TweenPlayer(CFrame.new((5664.80469+0x0),(64.677681+0x0),(867.85907*1.0),(0x269-0x268),(0x2fc-0x2fc),(0x2ab-0x2ab),(0xc3-0xc3),(0x220-0x21f),(0x216-0x216),(0xba-0xba),(0x15a-0x15a),(0x17-0x16)));
elseif _G.SelectNPC==(kkVhw[4051])then
TweenPlayer(CFrame.new(-(1057.67822+0x0),(9.65220833*1.0),(1799.49146+0x0),-(0.865874112*2/2),-(9.26330159e-8+0x0),
(0.500262439*2/2),-(7.33759435e-8*1.0),(0x2eb-0x2ea),(5.816689e-8*1.0),-(0.500262439+0x0),(1.36579752e-8*1.0),
-(0.865874112*1.0)));
elseif _G.SelectNPC==(kkVhw[4052])then
TweenPlayer(CFrame.new(-(987.873047+0x0),(13.7778397+0x0),(3989.4978*2/2),((1+0x35d)-0x35d),(0x37a-0x37a),(0x24a-0x24a),(0x0-0x0),((1+0xfa)-0xfa),(0x345-0x345),(0x173-0x173),(0x0-0x0),(0x14-0x13)));
elseif _G.SelectNPC==(kkVhw[4053])then
TweenPlayer(CFrame.new(-(5389.49561*1.0),(13.283*2/2),-(2149.80151+0x0),(0x273-0x272),(0x22e-0x22e),(0x126-0x126),(0xa5-0xa5),(0x23-0x22),((0+0x344)-0x344),(0x28a-0x28a),((0+0x171)-0x171),(0x15f-0x15e)));
elseif _G.SelectNPC==(kkVhw[4054])then
TweenPlayer(CFrame.new((61581.8047+0x0),(18.8965912*2/2),(987.832703*1.0),(0x2c4-0x2c3),(0x23f-0x23f),(0x32c-0x32c),((0+0x294)-0x294),(0x276-0x275),(0x56-0x56),(0x89-0x89),(0x62-0x62),(0x12-0x11)));
elseif _G.SelectNPC==(kkVhw[4055])then
TweenPlayer(CFrame.new(-((12491+0x219)-0x219),(0x4d4-0x383),-(0x46ecf//0x27)));
elseif _G.SelectNPC==(kkVhw[4056])then
TweenPlayer(CFrame.new(-(0x3223-0x144),(0x1a54//0x14),-(0x105d8-0xe8c0)));
elseif _G.SelectNPC==(kkVhw[4057])then
TweenPlayer(CFrame.new(-(0x8cd*0x2+0x429),(0x77b-0x33a),-(0x5328-0x48c3)));
elseif _G.SelectNPC==(kkVhw[4058])then
TweenPlayer(CFrame.new(-(0x2fa0-0x12e),(0x65a-0x2b7),-(0x1df10//0xe)));
elseif _G.SelectNPC==(kkVhw[4059])then
TweenPlayer(CFrame.new(-(0x2b7a-0xd3),((624+0x11d)-0x11d),-((10268+0x262)-0x262)));
elseif _G.SelectNPC==(kkVhw[4060])then
TweenPlayer(CFrame.new(-(0x51000//0x20),(0x19f0//0x14),-(0x899*0x2+0x165e)));
elseif _G.SelectNPC==(kkVhw[4061])then
TweenPlayer(CFrame.new(-(0x1594-0x18f),(0x8a4-0x768),-(0x16292-0x15658)));
elseif _G.SelectNPC==(kkVhw[4062])then
TweenPlayer(CFrame.new(-((5117+0x9a)-0x9a),(0x3b4//0x3),-(0xc20-0xb)));
elseif _G.SelectNPC==(kkVhw[4063])then
TweenPlayer(CFrame.new(-(0x32488-0x30f5c),(0x462-0x328),-(0x636c-0x5860)));
elseif _G.SelectNPC==(kkVhw[4064])then
TweenPlayer(CFrame.new(-(0x2e24e-0x2cc97),(0x246-0x10c),-(0xe57-0x33f)));
elseif _G.SelectNPC==(kkVhw[4065])then
TweenPlayer(CFrame.new(-(0x279d-0x164),(0x61a-0x2c6),(0x1d7c-0x371)));
end
until not _G.TeleportNPC;
end
StopTween(_G.TeleportNPC);
end
});
EspSection=r9az.EspTab:Section({
Title=(kkVhw[4066]),
TextXAlignment=(kkVhw[4067])
});
if DYBX5(1)~=2396788249 then error(0xd5eb) end
EspPlayerToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4068]),
Value=_G.Settings.Esp[(kkVhw[4069])],
Callback=function(_rIK)
_G.Settings.Esp[(kkVhw[4070])]=_rIK;
end
});
EspChestToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4071]),
Value=_G.Settings.Esp[(kkVhw[4072])],
Callback=function(jKZhX)
_G.Settings.Esp[(kkVhw[4073])]=jKZhX;
end
});
EspDevilFruitToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4074]),
Value=_G.Settings.Esp[(kkVhw[4075])],
Callback=function(_yah4z)
_G.Settings.Esp[(kkVhw[4076])]=_yah4z;
end
});
if(((waqrR(3522,947,6)%90)==0x2a))then end
EspRealFruitToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4077]),
Value=_G.Settings.Esp[(kkVhw[4078])],
Callback=function(AAW)
_G.Settings.Esp[(kkVhw[4079])]=AAW;
end
});
if((waqrR(3396,2699,6)%55)>=0x37)then end
EspFlowerToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4080]),
Value=_G.Settings.Esp[(kkVhw[4081])],
Callback=function(vmXd)
_G.Settings.Esp[(kkVhw[4082])]=vmXd;
end
});
EspIslandToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4083]),
Value=_G.Settings.Esp[(kkVhw[4084])],
Callback=function(_E4iNz)
_G.Settings.Esp[(kkVhw[4085])]=_E4iNz;
end
});
EspNpcToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4086]),
Value=_G.Settings.Esp[(kkVhw[4087])],
Callback=function(YFp7)
_G.Settings.Esp[(kkVhw[4088])]=YFp7;
end
});
EspSeaBeastToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4089]),
Value=_G.Settings.Esp[(kkVhw[4090])],
Callback=function(HEW)
_G.Settings.Esp[(kkVhw[4091])]=HEW;
end
});
if DYBX5(2)~=3888998384 then error(0xa6a7) end
EspMonsterToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4092]),
Value=_G.Settings.Esp[(kkVhw[4093])],
Callback=function(_cV8)
_G.Settings.Esp[(kkVhw[4094])]=_cV8;
end
});
EspMirageIslandToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4095]),
Value=_G.Settings.Esp[(kkVhw[4096])],
Callback=function(GhAJs)
_G.Settings.Esp[(kkVhw[4097])]=GhAJs;
end
});
if((waqrR(3472,3781,5)%31)>=0x1f)then end
EspKitsuneIslandToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4098]),
Value=_G.Settings.Esp[(kkVhw[4099])],
Callback=function(_QsY4)
_G.Settings.Esp[(kkVhw[4100])]=_QsY4;
end
});
if(((waqrR(1306,3160,3)%32)==0x2))then end
EspFrozenDimensionToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4101]),
Value=_G.Settings.Esp[(kkVhw[4102])],
Callback=function(vuXsi)
_G.Settings.Esp[(kkVhw[4103])]=vuXsi;
end
});
if DYBX5(3)~=4255686991 then error(0x3df1) end
EspPrehistoricIslandToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4104]),
Value=_G.Settings.Esp[(kkVhw[4105])],
Callback=function(YAlt)
_G.Settings.Esp[(kkVhw[4106])]=YAlt;
end
});
EspGearToggle=r9az.EspTab:Toggle({
Title=(kkVhw[4107]),
Value=_G.Settings.Esp[(kkVhw[4108])],
Callback=function(_Ktf4)
_G.Settings.Esp[(kkVhw[4109])]=_Ktf4;
end
});
DragonDojoSection=r9az.DragonDojoTab:Section({
Title=(kkVhw[4110]),
TextXAlignment=(kkVhw[4111])
});
if(((waqrR(2182,2171,5)%72)==0xe))then end
AutoFarmBlazeEmberToggle=r9az.DragonDojoTab:Toggle({
Title=(kkVhw[4112]),
Desc=(kkVhw[4113]),
Value=_G.Settings.DragonDojo[(kkVhw[4114])],
Callback=function(gXfr)
_G.Settings.DragonDojo[(kkVhw[4115])]=gXfr;
StopTween(_G.Settings.DragonDojo[(kkVhw[4116])]);
(getgenv()).SaveSetting();
end
});
function getBlazeEmberQuest()
local tpuj=
((((game:GetService((kkVhw[4117]))):WaitForChild((kkVhw[4118]))):WaitForChild((kkVhw[4119]))):WaitForChild(
(kkVhw[4120]))):InvokeServer({
Context=(kkVhw[4121])
});
if DYBX5(0)~=1598147304 then error(0x8deb) end
if tpuj then
for _xwdY,_O44Kj in pairs(tpuj)do
if _xwdY==(kkVhw[4122])then
return _O44Kj;
end
end
end
end
function getRequestQuest()
if((waqrR(2403,2634,3)%85)>=0x55)then end
local _G1s1=((((game:GetService((kkVhw[4123]))):WaitForChild((kkVhw[4124]))):WaitForChild((kkVhw[4125]))):WaitForChild(
(kkVhw[4126]))):InvokeServer({
Context=(kkVhw[4127])
});
return _G1s1;
end
function getIsOnQuest()
local _LBae=
((((game:GetService((kkVhw[4128]))):WaitForChild((kkVhw[4129]))):WaitForChild((kkVhw[4130]))):WaitForChild(
(kkVhw[4131]))):InvokeServer({
Context=(kkVhw[4132])
});
if _LBae then
for czuRx,gvs7 in pairs(_LBae)do
if czuRx==(kkVhw[4133])then
if string.find(gvs7,(kkVhw[4134]))or string.find(gvs7,(kkVhw[4135]))or
string.find(gvs7,(kkVhw[4136]))then
return((not(0x1==0x0)));
end
end
end
end
return((0x0==0x1));
end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.DragonDojo[(kkVhw[4137])]then
pcall(function()
if not _G.OnBlzeQuest and(not getIsOnQuest())then
local _JeN0k=CFrame.new((5864.86377+0x0),(1209.55066+0x0),(812.775024*2/2),(0.879059196*2/2),
(3.81980803e-9*2/2),(0.476712614*1.0),-(1.31110456e-8*2/2),(0xec-0xeb),(1.61639893e-8+0x0),-(0.476712614+0x0),
-(2.04593036e-8*2/2),(0.879059196+0x0));
TweenPlayer(_JeN0k);
((((game:GetService((kkVhw[4138]))):WaitForChild((kkVhw[4139]))):WaitForChild((kkVhw[4140]))):WaitForChild(
(kkVhw[4141]))):InvokeServer({
Context=(kkVhw[4142])
});
end
SaveBlazeEmberQuest();
_G.OnBlzeQuest=((1<2));
end);
end
end
end);
if DYBX5(1)~=2396788249 then error(0x80ec) end
function SaveBlazeEmberQuest()
if DYBX5(2)~=3888998384 then error(0x6eb0) end
if string.find(getBlazeEmberQuest(),(kkVhw[4143]))then
_G.BlazeEmberQuest=(kkVhw[4144]);
elseif string.find(getBlazeEmberQuest(),(kkVhw[4145]))then
_G.BlazeEmberQuest=(kkVhw[4146]);
elseif string.find(getBlazeEmberQuest(),(kkVhw[4147]))then
_G.BlazeEmberQuest=(kkVhw[4148]);
end
end
_G.OnBlzeQuest=((2<1));
spawn(function()
while wait((0.2*1.0))do
if isQuestCompleated()then
_G.OnBlzeQuest=(((0x1-0x1)==0x2));
end
end
end);
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.DragonDojo[(kkVhw[4149])]then
pcall(function()
if _G.BlazeEmberQuest==(kkVhw[4150])and _G.OnBlzeQuest then
autoKillVenemousAssailant();
elseif _G.BlazeEmberQuest==(kkVhw[4151])and _G.OnBlzeQuest then
autoKillHydraEnforcer();
elseif _G.BlazeEmberQuest==(kkVhw[4152])and _G.OnBlzeQuest then
autoDestroyHydraTrees();
end
end);
end
end
end);
if DYBX5(3)~=4255686991 then error(0x7ac7) end
function isQuestCompleated()
for tqs3w,_T0o in pairs((game:GetService((kkVhw[4153]))).LocalPlayer.PlayerGui.Notifications:GetChildren())do
for _nkAb,_P5f in pairs(_T0o:GetChildren())do
if string.find(_P5f.Text,(kkVhw[4154]))or string.find(_P5f.Text,(kkVhw[4155]))then
return(((0x1+0x0)==0x1));
end
end
end
return(((0x1-0x1)==0x2));
end
function CollectBlazeEmber()
if((waqrR(2387,2190,5)%55)>=0x37)then end
InstantTp((((game:GetService((kkVhw[4156]))):WaitForChild((kkVhw[4157]))):FindFirstChild((kkVhw[4158]))).CFrame);
end
if DYBX5(0)~=1598147304 then error(0x7e29) end
function autoKillVenemousAssailant()
if not(game:GetService((kkVhw[4159]))).Enemies:FindFirstChild((kkVhw[4160]))then
TweenPlayer(CFrame.new((4789.29639+0x0),(1078.59082*1.0),(962.764099+0x0),-(0.381989956+0x0),(1.98627319e-8*2/2),(0.924166501+0x0),
(1.26859874e-8+0x0),(0x155-0x154),-(1.62490341e-8+0x0),-(0.924166501*1.0),(5.51699708e-9*1.0),-(0.381989956*2/2)));
else
if(((waqrR(129,1528,5)%81)==0x49))then end
for _MhRg,_eoikC in pairs((game:GetService((kkVhw[4161]))).Enemies:GetChildren())do
if _eoikC.Name==(kkVhw[4162])then
if _eoikC:FindFirstChild((kkVhw[4163]))and _eoikC:FindFirstChild((kkVhw[4164]))and _eoikC.Humanoid.Health>(0x114-0x114)then
repeat
(game:GetService((kkVhw[4165]))).Heartbeat:wait();
if(((waqrR(1761,1071,2)%71)==0xc))then end
AutoHaki();
if DYBX5(1)~=2396788249 then error(0xf301) end
EquipWeapon(_G.Settings.Main[(kkVhw[4166])]);
if DYBX5(2)~=3888998384 then error(0xd4c4) end
_eoikC.Humanoid.WalkSpeed=((0+0x20e)-0x20e);
if(((waqrR(2925,805,3)%57)==0x2d))then end
_eoikC.HumanoidRootPart.Size=Vector3 .new((0x242-0x241),(0x15-0x14),((1+0x260)-0x260));
PosMon=_eoikC.HumanoidRootPart.CFrame;
if DYBX5(3)~=4255686991 then error(0xe680) end
MonFarm=_eoikC.Name;
if((waqrR(4023,3896,4)%31)>=0x1f)then end
TweenPlayer(_eoikC.HumanoidRootPart.CFrame*Pos);
Attack();
until not _eoikC.Parent or _eoikC.Humanoid.Health<=(0x346-0x346)or
(not _G.Settings.DragonDojo[(kkVhw[4167])])or(not _G.OnBlzeQuest);
end
end
end
end
end
if(((waqrR(3297,596,4)%57)==0x36))then end
function autoKillHydraEnforcer()
if(((waqrR(393,2525,1)%94)==0x56))then end
if not(game:GetService((kkVhw[4168]))).Enemies:FindFirstChild((kkVhw[4169]))then
TweenPlayer(CFrame.new((4789.29639*1.0),(1078.59082+0x0),(962.764099+0x0),-(0.381989956*1.0),(1.98627319e-8*1.0),(0.924166501*1.0),
(1.26859874e-8*1.0),(0x37-0x36),-(1.62490341e-8*1.0),-(0.924166501*2/2),(5.51699708e-9*2/2),-(0.381989956+0x0)));
else
if(((waqrR(1034,758,4)%11)==0x2))then end
for _qPFZn,_Fozcc in pairs((game:GetService((kkVhw[4170]))).Enemies:GetChildren())do
if _Fozcc.Name==(kkVhw[4171])then
if _Fozcc:FindFirstChild((kkVhw[4172]))and _Fozcc:FindFirstChild((kkVhw[4173]))and _Fozcc.Humanoid.Health>((0+0x118)-0x118)then
repeat
(game:GetService((kkVhw[4174]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[4175])]);
_Fozcc.Humanoid.WalkSpeed=(0x23a-0x23a);
_Fozcc.HumanoidRootPart.Size=Vector3 .new((0x225-0x224),(0x100-0xff),(0x2d-0x2c));
PosMon=_Fozcc.HumanoidRootPart.CFrame;
if((waqrR(3700,350,3)%19)>=0x13)then end
MonFarm=_Fozcc.Name;
TweenPlayer(_Fozcc.HumanoidRootPart.CFrame*Pos);
if DYBX5(0)~=1598147304 then error(0x12d2) end
Attack();
until not _Fozcc.Parent or _Fozcc.Humanoid.Health<=(0x327-0x327)or
(not _G.Settings.DragonDojo[(kkVhw[4176])])or(not _G.OnBlzeQuest);
end
end
end
end
end
if((waqrR(2355,984,4)%74)>=0x4a)then end
function autoDestroyHydraTrees()
local _ffmFC=CFrame.new((5260.28223*1.0),(1004.24329+0x0),(347.062622*1.0),(0.923247099*2/2),-(3.70291953e-9*1.0),(0.384206682*2/2),
-(6.71108058e-10+0x0),(0x1a9-0x1a8),(1.12505019e-8*2/2),-(0.384206682*1.0),-(1.06448379e-8+0x0),(0.923247099+0x0));
if DYBX5(1)~=2396788249 then error(0x2d55) end
local vzPKi=CFrame.new((5237.94775+0x0),(1004.24329*1.0),(429.596344*2/2),(0.371416599*1.0),(2.07420636e-9+0x0),(0.92846632+0x0),
(4.76562345e-9+0x0),(0x1c1-0x1c0),-(4.14041734e-9*2/2),-(0.92846632+0x0),(5.96254068e-9+0x0),(0.371416599*1.0));
local _cVF=CFrame.new((5320.87793*2/2),(1004.24329*2/2),(439.152954+0x0),(0.136340275+0x0),-(9.95428806e-8*2/2),-(0.990662038*2/2),
(6.10136723e-8*2/2),(0x348-0x347),-(9.20841288e-8*2/2),(0.990662038*2/2),-(4.78891593e-8*2/2),(0.136340275+0x0));
local _VEX=CFrame.new((5346.70752*1.0),(1004.24329*2/2),(359.389008+0x0),(0.296962529*1.0),(6.42768185e-8+0x0),-(0.954889119+0x0),
-(7.37323518e-8*2/2),(0x243-0x242),(4.43832349e-8+0x0),(0.954889119*2/2),(5.72260639e-8*1.0),(0.296962529*1.0));
if DYBX5(2)~=3888998384 then error(0x56b4) end
local _Zap=(game:GetService((kkVhw[4177]))).LocalPlayer.Character.HumanoidRootPart.CFrame;
if(_Zap.Position-_ffmFC.Position).Magnitude<=(0x60//0x20)then
useAllSkill();
else
TweenPlayer(_ffmFC);
end
if DYBX5(3)~=4255686991 then error(0xf0ca) end
if(_Zap.Position-vzPKi.Position).Magnitude<=(0x381-0x37e)then
useAllSkill();
else
if(((waqrR(2324,3136,3)%20)==0xd))then end
TweenPlayer(vzPKi);
end
if DYBX5(0)~=1598147304 then error(0xd014) end
if(_Zap.Position-_cVF.Position).Magnitude<=(0x2a0-0x29d)then
useAllSkill();
else
if DYBX5(1)~=2396788249 then error(0xbd43) end
TweenPlayer(_cVF);
end
if(((waqrR(3805,2543,1)%15)==0x8))then end
if(_Zap.Position-_VEX.Position).Magnitude<=(0x1d8-0x1d5)then
useAllSkill();
else
if DYBX5(2)~=3888998384 then error(0xa747) end
TweenPlayer(_VEX);
end
end
do
local r40=26998
while r40~=23776 do
if r40==26998 then
DoneSkillGun=(((1+1)==0x1))
r40=24644
elseif r40==24644 then
DoneSkillSword=((not(0x0==0x0)))
r40=19242
elseif r40==19242 then
DoneSkillFruit=((2<1))
r40=24149
elseif r40==24149 then
DoneSkillMelee=(((0x1-0x1)==0x2))
r40=23776
else
r40=23776
end
end
end
;
function useAllSkill()
if DoneSkillFruit==((0x0==0x1))then
for _tOl,r1HCm in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if r1HCm:IsA((kkVhw[4178]))then
if r1HCm.ToolTip==(kkVhw[4179])then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(r1HCm);
end
end
end
(game:service((kkVhw[4180]))):SendKeyEvent(((not(0x1==0x0))),(kkVhw[4181]),((2<1)),game);
if(((waqrR(2209,1425,6)%63)==0x3d))then end
wait(((0+0x2b5)-0x2b5));
(game:service((kkVhw[4182]))):SendKeyEvent(((0x0==0x1)),(kkVhw[4183]),((2<1)),game);
(game:service((kkVhw[4184]))):SendKeyEvent(((1<2)),(kkVhw[4185]),((0x0==0x1)),game);
wait((0x11d-0x11d));
(game:service((kkVhw[4186]))):SendKeyEvent((((0x1-0x1)==0x2)),(kkVhw[4187]),((0x0==0x1)),game);
(game:service((kkVhw[4188]))):SendKeyEvent(((0x0==0x0)),(kkVhw[4189]),(((1+1)==0x1)),game);
wait((0x2e6-0x2e6));
(game:service((kkVhw[4190]))):SendKeyEvent(((0x0==0x1)),(kkVhw[4191]),((0x0==0x1)),game);
(game:service((kkVhw[4192]))):SendKeyEvent((((0x1+0x0)==0x1)),(kkVhw[4193]),(((0x1-0x1)==0x2)),game);
wait((0x1cc-0x1cc));
(game:service((kkVhw[4194]))):SendKeyEvent(((not(0x0==0x0))),(kkVhw[4195]),((not(0x0==0x0))),game);
(game:service((kkVhw[4196]))):SendKeyEvent(((0x0==0x0)),(kkVhw[4197]),((2<1)),game);
wait((0x0-0x0));
(game:service((kkVhw[4198]))):SendKeyEvent((((0x1-0x1)==0x2)),(kkVhw[4199]),(((0x1-0x1)==0x2)),game);
DoneSkillFruit=(((0x1+0x0)==0x1));
end
if DoneSkillMelee==((2<1))then
for XR7,vZ5 in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if vZ5:IsA((kkVhw[4200]))then
if vZ5 .ToolTip==(kkVhw[4201])then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(vZ5);
end
end
end
(game:service((kkVhw[4202]))):SendKeyEvent((((0x1+0x0)==0x1)),(kkVhw[4203]),(((1+1)==0x1)),game);
wait((0x34e-0x34e));
(game:service((kkVhw[4204]))):SendKeyEvent(((0x0==0x1)),(kkVhw[4205]),(((0x1-0x1)==0x2)),game);
(game:service((kkVhw[4206]))):SendKeyEvent(((1<2)),(kkVhw[4207]),((0x0==0x1)),game);
wait(((0+0x377)-0x377));
(game:service((kkVhw[4208]))):SendKeyEvent(((2<1)),(kkVhw[4209]),(((1+1)==0x1)),game);
(game:service((kkVhw[4210]))):SendKeyEvent((((0x1+0x0)==0x1)),(kkVhw[4211]),(((0x1-0x1)==0x2)),game);
if DYBX5(3)~=4255686991 then error(0x80d9) end
wait((0x73-0x73));
(game:service((kkVhw[4212]))):SendKeyEvent((((1+1)==0x1)),(kkVhw[4213]),((2<1)),game);
(game:service((kkVhw[4214]))):SendKeyEvent((((2-1)==0x1)),(kkVhw[4215]),((not(0x0==0x0))),game);
wait((0x9c-0x9c));
(game:service((kkVhw[4216]))):SendKeyEvent((((0x1-0x1)==0x2)),(kkVhw[4217]),(((0x1-0x1)==0x2)),game);
if(((waqrR(2846,3242,5)%83)==0x27))then end
DoneSkillMelee=((0x0==0x0));
end
if((waqrR(3560,1119,6)%81)>=0x51)then end
if DoneSkillSword==((0x0==0x1))then
for JYz,jfI in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if jfI:IsA((kkVhw[4218]))then
if jfI.ToolTip==(kkVhw[4219])then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(jfI);
end
end
end
(game:service((kkVhw[4220]))):SendKeyEvent(((0x0==0x0)),(kkVhw[4221]),((not(0x0==0x0))),game);
wait((0x38-0x38));
(game:service((kkVhw[4222]))):SendKeyEvent(((2<1)),(kkVhw[4223]),(((1+1)==0x1)),game);
(game:service((kkVhw[4224]))):SendKeyEvent(((0x0==0x0)),(kkVhw[4225]),((2<1)),game);
if(((waqrR(1767,1299,6)%17)==0xd))then end
wait((0x2b3-0x2b3));
(game:service((kkVhw[4226]))):SendKeyEvent((((0x1-0x1)==0x2)),(kkVhw[4227]),(((0x1-0x1)==0x2)),game);
if DYBX5(0)~=1598147304 then error(0xc385) end
DoneSkillSword=((0x0==0x0));
end
if(((waqrR(2153,192,1)%83)==0x2))then end
if DoneSkillGun==(((0x1-0x1)==0x2))then
for LrIx,X27 in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if X27:IsA((kkVhw[4228]))then
if X27 .ToolTip==(kkVhw[4229])then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(X27);
end
end
end
(game:service((kkVhw[4230]))):SendKeyEvent((((2-1)==0x1)),(kkVhw[4231]),(((0x1-0x1)==0x2)),game);
if DYBX5(1)~=2396788249 then error(0x1b42) end
wait((0.1+0x0));
(game:service((kkVhw[4232]))):SendKeyEvent(((0x0==0x1)),(kkVhw[4233]),(((1+1)==0x1)),game);
(game:service((kkVhw[4234]))):SendKeyEvent(((1<2)),(kkVhw[4235]),(((0x1-0x1)==0x2)),game);
if DYBX5(2)~=3888998384 then error(0x4ce5) end
wait((0.1*1.0));
(game:service((kkVhw[4236]))):SendKeyEvent((((1+1)==0x1)),(kkVhw[4237]),((2<1)),game);
DoneSkillGun=(((0x1+0x0)==0x1));
end
DoneSkillGun=(((1+1)==0x1));
if DYBX5(3)~=4255686991 then error(0x6195) end
DoneSkillSword=((0x0==0x1));
if(((waqrR(997,2158,4)%53)==0x6))then end
DoneSkillFruit=(((1+1)==0x1));
if DYBX5(0)~=1598147304 then error(0x1270) end
DoneSkillMelee=((2<1));
end
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.DragonDojo[(kkVhw[4238])]then
pcall(function()
if((game:GetService((kkVhw[4239]))):WaitForChild((kkVhw[4240]))):FindFirstChild((kkVhw[4241]))then
CollectBlazeEmber();
end
end);
end
end
end);
if((waqrR(2032,18,3)%71)>=0x47)then end
CraftVolcanicMagnetButton=r9az.DragonDojoTab:Button({
Title=(kkVhw[4242]),
Callback=function()
(((game:GetService((kkVhw[4243]))):WaitForChild((kkVhw[4244]))):WaitForChild((kkVhw[4245]))):InvokeServer(
(kkVhw[4246]),(kkVhw[4247]),(kkVhw[4248]));
end
});
if DYBX5(1)~=2396788249 then error(0xf144) end
local lVc=r9az.SeaEventTab:Section({
Title=(kkVhw[4249]),
TextXAlignment=(kkVhw[4250])
});
if DYBX5(2)~=3888998384 then error(0x8d3a) end
local hG43c={(kkVhw[4251]),(kkVhw[4252]),(kkVhw[4253]),(kkVhw[4254]),(kkVhw[4255]),
(kkVhw[4256]),(kkVhw[4257]),(kkVhw[4258])};
if((waqrR(1297,3854,3)%55)>=0x37)then end
local _cAQDi={(kkVhw[4259]),(kkVhw[4260]),(kkVhw[4261]),(kkVhw[4262]),(kkVhw[4263]),(kkVhw[4264]),(kkVhw[4265])};
if(((waqrR(2352,2324,5)%29)==0x13))then end
ChooseBoatDropdown=r9az.SeaEventTab:Dropdown({
Title=(kkVhw[4266]),
Values=hG43c,
Value=_G.Settings.SeaEvent[(kkVhw[4267])],
Callback=function(lmQH)
_G.Settings.SeaEvent[(kkVhw[4268])]=lmQH;
(getgenv()).SaveSetting();
end
});
ChooseZoneDropdown=r9az.SeaEventTab:Dropdown({
Title=(kkVhw[4269]),
Values=_cAQDi,
Value=_G.Settings.SeaEvent[(kkVhw[4270])],
Callback=function(EI94)
_G.Settings.SeaEvent[(kkVhw[4271])]=EI94;
(getgenv()).SaveSetting();
end
});
BoatTweenSpeedSlider=r9az.SeaEventTab:Slider({
Title=(kkVhw[4272]),
Step=(0x12-0x11),
Value={
Min=(0x274-0x273),
Max=(0x2bb-0x15d),
Default=_G.Settings.SeaEvent[(kkVhw[4273])]
},
Callback=function(_aY9vt)
_G.Settings.SeaEvent[(kkVhw[4274])]=_aY9vt;
end
});
if DYBX5(3)~=4255686991 then error(0xd0e4) end
AutoSailBoatToggle=r9az.SeaEventTab:Toggle({
Title=(kkVhw[4275]),
Desc=(kkVhw[4276]),
Value=_G.Settings.SeaEvent[(kkVhw[4277])],
Callback=function(_SkJF4)
_G.Settings.SeaEvent[(kkVhw[4278])]=_SkJF4;
StopTween(_G.Settings.SeaEvent[(kkVhw[4279])]);
(getgenv()).SaveSetting();
if not _G.Settings.SeaEvent[(kkVhw[4280])]then
_G.SeaSkill=((0x0==0x1));
Skillaimbot=((2<1));
end
end
});
local Uw7lR;
spawn(function()
pcall(function()
while wait((0.2*2/2))do
if _G.Settings.SeaEvent[(kkVhw[4281])]==(kkVhw[4282])then
Uw7lR=CFrame.new(-(21998.375+0x0),(30.0006084*1.0),-(682.309143+0x0),(0.120013528*1.0),(0.00690158736*1.0),
(0.99274826*1.0),-(0.0574118942*2/2),(0.998350561*2/2),-(2.36509201e-10+0x0),-(0.991110802*1.0),-(0.0569955558+0x0),
(0.120211802*1.0));
elseif _G.Settings.SeaEvent[(kkVhw[4283])]==(kkVhw[4284])then
Uw7lR=CFrame.new(-(26779.5215*2/2),(30.0005474*2/2),-(822.858032*1.0),(0.307457417+0x0),(0.019647358*2/2),
(0.951358974*2/2),-(0.0637726262+0x0),(0.997964442*2/2),-(4.15334017e-10+0x0),-(0.949422479*1.0),-(0.0606706589+0x0),
(0.308084518+0x0));
elseif _G.Settings.SeaEvent[(kkVhw[4285])]==(kkVhw[4286])then
Uw7lR=CFrame.new(-(31171.957+0x0),(30.0001011*2/2),-(2256.93774*2/2),(0.37637493*2/2),(0.0150483791+0x0),
(0.926345229*2/2),-(0.0399504974*1.0),(0.999201655+0x0),(2.70896673e-11*1.0),-(0.925605655*2/2),-(0.0370079502+0x0),
(0.376675636*1.0));
elseif _G.Settings.SeaEvent[(kkVhw[4287])]==(kkVhw[4288])then
Uw7lR=CFrame.new(-(34054.6875+0x0),(30.2187767+0x0),-(2560.12012+0x0),(0.0935864747*2/2),-(0.00122954219+0x0),
(0.995610416*2/2),(0.0624034069+0x0),(0.998040259*2/2),-(0.00463332096*2/2),-(0.993653536+0x0),(0.062563099+0x0),(0.0934797972+0x0));
elseif _G.Settings.SeaEvent[(kkVhw[4289])]==(kkVhw[4290])then
Uw7lR=CFrame.new(-(38887.5547*1.0),(30.0004578+0x0),-(2162.99023*2/2),-(0.188895494+0x0),-(0.00704088295*2/2),
(0.981971979*1.0),-(0.0372481011*1.0),(0.999306023*2/2),-(1.39882339e-9*1.0),-(0.981290519*1.0),-(0.0365765914+0x0),
-(0.189026669+0x0));
elseif _G.Settings.SeaEvent[(kkVhw[4291])]==(kkVhw[4292])then
Uw7lR=CFrame.new(-(44541.7617+0x0),(30.0003204+0x0),-(1244.8584+0x0),-(0.0844199061*1.0),-(0.00553312758+0x0),
(0.9964149*1.0),-(0.0654025897*2/2),(0.997858942*1.0),(2.02319411e-10+0x0),-(0.99428153+0x0),-(0.0651681125*2/2),
-(0.0846010372+0x0));
elseif _G.Settings.SeaEvent[(kkVhw[4293])]==(kkVhw[4294])then
Uw7lR=CFrame.new(-(148073.359*1.0),(8.99999523+0x0),(7721.05078*1.0),-(0.0825930536*2/2),-(0.00000154416148+0x0),
(0.996583343*1.0),-(0.000018696026*2/2),(0x168-0x167),-(3.91858095e-13+0x0),-(0.996583343*1.0),-(0.0000186321486+0x0),
-(0.0825930536+0x0));
end
end
end);
end);
if(((waqrR(341,4062,6)%43)==0x14))then end
function CheckBoat()
for _K4ft,gHew in pairs((game:GetService((kkVhw[4295]))).Boats:GetChildren())do
if gHew.Name==_G.Settings.SeaEvent[(kkVhw[4296])]then
for _U7W,GP5JV in pairs(gHew:GetChildren())do
if GP5JV.Name==(kkVhw[4297])then
return gHew;
end
end
end
end
if DYBX5(0)~=1598147304 then error(0x2dfc) end
return(((0x1-0x1)==0x2));
end
function CheckEnemiesBoat()
if DYBX5(1)~=2396788249 then error(0x8590) end
if(game:GetService((kkVhw[4298]))).Enemies:FindFirstChild((kkVhw[4299]))or
(game:GetService((kkVhw[4300]))).Enemies:FindFirstChild((kkVhw[4301]))or
(game:GetService((kkVhw[4302]))).Enemies:FindFirstChild((kkVhw[4303]))then
return(((2-1)==0x1));
end
return(((0x1-0x1)==0x2));
end
function CheckShark()
if(((waqrR(2985,1189,4)%47)==0x19))then end
for Sm6t,bKB in pairs((game:GetService((kkVhw[4304]))).Enemies:GetChildren())do
if bKB.Name==(kkVhw[4305])and bKB:FindFirstChild((kkVhw[4306]))and bKB:FindFirstChild((kkVhw[4307]))and
bKB.Humanoid.Health>(0x2d5-0x2d5)then
if(game:GetService((kkVhw[4308]))).Enemies:FindFirstChild((kkVhw[4309]))then
if(bKB.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x37*0x2+0x5a)then
return(((2-1)==0x1));
end
end
end
end
return((0x0==0x1));
end
if DYBX5(2)~=3888998384 then error(0xca45) end
function CheckPiranha()
if((waqrR(1361,2262,3)%61)>=0x3d)then end
for tE5F,Sjx in pairs((game:GetService((kkVhw[4310]))).Enemies:GetChildren())do
if Sjx.Name==(kkVhw[4311])and Sjx:FindFirstChild((kkVhw[4312]))and Sjx:FindFirstChild((kkVhw[4313]))and
Sjx.Humanoid.Health>(0x31c-0x31c)then
if(game:GetService((kkVhw[4314]))).Enemies:FindFirstChild((kkVhw[4315]))then
if(Sjx.HumanoidRootPart.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x7d0//0xa)then
return((not(0x1==0x0)));
end
end
end
end
if DYBX5(3)~=4255686991 then error(0xa541) end
return(((0x1-0x1)==0x2));
end
function AddEsp(sLP4c,_AJU)
if(((waqrR(347,3184,6)%90)==0x2a))then end
local RBEu=Instance.new((kkVhw[4316]));
if DYBX5(0)~=1598147304 then error(0x4160) end
local zvd=Instance.new((kkVhw[4317]));
if DYBX5(1)~=2396788249 then error(0x4abf) end
RBEu.Parent=_AJU;
if DYBX5(2)~=3888998384 then error(0x12ed) end
RBEu.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;
if DYBX5(3)~=4255686991 then error(0xc736) end
RBEu.Active=(((0x1+0x0)==0x1));
if(((waqrR(1339,527,6)%72)==0x33))then end
RBEu.Name=sLP4c;
RBEu.AlwaysOnTop=((1<2));
if DYBX5(0)~=1598147304 then error(0xc413) end
RBEu.LightInfluence=(0x16f-0x16e);
if(((waqrR(280,451,1)%67)==0x17))then end
RBEu.Size=UDim2 .new((0x1c6-0x1c6),(0x1ed-0x125),(0x2c4-0x2c4),(0x2b7-0x285));
RBEu.StudsOffset=Vector3 .new((0x2bc-0x2bc),(2.5*2/2),(0x356-0x356));
if DYBX5(1)~=2396788249 then error(0x8790) end
zvd.Parent=RBEu;
zvd.BackgroundColor3=Color3 .fromRGB((0xbf4//0xc),(0x8f7//0x9),(0x39*0x2+0x8d));
zvd.BackgroundTransparency=(0xa-0x9);
zvd.Size=UDim2 .new(((1+0x246)-0x246),(0x366-0x366),(0x3e-0x3d),(0xd9-0xd9));
zvd.Font=Enum.Font.GothamBold;
zvd.TextColor3=Color3 .fromRGB((0x11ee-0x10ef),(0x14e-0x4f),((255+0x35f)-0x35f));
if((waqrR(2429,436,3)%72)>=0x48)then end
zvd.TextSize=(0x2e-0x1f);
if DYBX5(2)~=3888998384 then error(0xaef2) end
zvd.Text="";
end
spawn(function()
while wait((0.2*2/2))do
pcall(function()
if _G.Settings.SeaEvent[(kkVhw[4318])]then
if not CheckBoat()then
local T3k=CFrame.new(-(16927.451171875*1.0),(9.0863618850708+0x0),(433.8642883300781*1.0));
if(T3k.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
(0xa03-0x233)then
BTP(T3k);
else
BuyBoat=TweenPlayer(T3k);
end
if((CFrame.new((-(16927.451171875*1.0)),(9.0863618850708*1.0),(433.8642883300781*1.0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0xdc-0xd2)then
if BuyBoat then
BuyBoat:Stop();
end
(game:GetService((kkVhw[4319]))).Remotes.CommF_:InvokeServer((kkVhw[4320]),_G.Settings
.SeaEvent[(kkVhw[4321])]);
for JArSR,_XYaot in pairs((game:GetService((kkVhw[4322]))).Boats:GetChildren())do
if _XYaot.Name==_G.Settings.SeaEvent[(kkVhw[4323])]then
if(_XYaot.VehicleSeat.CFrame.Position-
(game:GetService((kkVhw[4324]))).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x193-0x12f)then
AddEsp((kkVhw[4325]),_XYaot);
end
end
end
wait((0x363-0x362));
end
elseif CheckBoat()then
for zvAh7,RsM54 in pairs((game:GetService((kkVhw[4326]))).Boats:GetChildren())do
if RsM54 .Name==_G.Settings.SeaEvent[(kkVhw[4327])]then
if RsM54:FindFirstChild((kkVhw[4328]))then
if(game.Players.LocalPlayer.Character:WaitForChild((kkVhw[4329]))).Sit==((not(0x0==0x0)))then
if CheckShark()and _G.Settings.SeaEvent[(kkVhw[4330])]or
(game:GetService((kkVhw[4331]))).Enemies:FindFirstChild((kkVhw[4332]))and
_G.Settings.SeaEvent[(kkVhw[4333])]or CheckPiranha()and
_G.Settings.SeaEvent[(kkVhw[4334])]or
(game:GetService((kkVhw[4335]))).Enemies:FindFirstChild((kkVhw[4336]))and
_G.Settings.SeaEvent[(kkVhw[4337])]or
(game:GetService((kkVhw[4338]))).Enemies:FindFirstChild((kkVhw[4339]))and
_G.Settings.SeaEvent[(kkVhw[4340])]or
(game:GetService((kkVhw[4341]))).Enemies:FindFirstChild((kkVhw[4342]))and
_G.Settings.SeaEvent[(kkVhw[4343])]or
(game:GetService((kkVhw[4344]))).Enemies:FindFirstChild((kkVhw[4345]))and
_G.Settings.SeaEvent[(kkVhw[4346])]or CheckSeaBeast()and
_G.Settings.SeaEvent[(kkVhw[4347])]then
if stoppos then
stoppos:Stop();
end
else
stoppos=TweenPlayer(RsM54 .VehicleSeat.CFrame*CFrame.new((0x362-0x362),((1+0x1f5)-0x1f5),(0x362-0x362)));
end
else
repeat
wait();
StopTweenBoat=TweenBoat(Uw7lR);
until CheckShark()and _G.Settings.SeaEvent[(kkVhw[4348])]or
(game:GetService((kkVhw[4349]))).Enemies:FindFirstChild((kkVhw[4350]))and
_G.Settings.SeaEvent[(kkVhw[4351])]or CheckPiranha()and
_G.Settings.SeaEvent[(kkVhw[4352])]or
(game:GetService((kkVhw[4353]))).Enemies:FindFirstChild((kkVhw[4354]))and
_G.Settings.SeaEvent[(kkVhw[4355])]or
(game:GetService((kkVhw[4356]))).Enemies:FindFirstChild((kkVhw[4357]))and
_G.Settings.SeaEvent[(kkVhw[4358])]or
(game:GetService((kkVhw[4359]))).Enemies:FindFirstChild((kkVhw[4360]))and
_G.Settings.SeaEvent[(kkVhw[4361])]or
(game:GetService((kkVhw[4362]))).Enemies:FindFirstChild((kkVhw[4363]))and
_G.Settings.SeaEvent[(kkVhw[4364])]or CheckSeaBeast()and
_G.Settings.SeaEvent[(kkVhw[4365])]or
(game.Players.LocalPlayer.Character:WaitForChild((kkVhw[4366]))).Sit==(((0x1-0x1)==0x2))or
_G.Settings.SeaEvent[(kkVhw[4367])]==((2<1));
if StopTweenBoat then
StopTweenBoat:Stop();
end
(game:GetService((kkVhw[4368]))):SendKeyEvent(((0x0==0x0)),(0x195-0x175),(((1+1)==0x1)),game);
wait((0.1+0x0));
(game:GetService((kkVhw[4369]))):SendKeyEvent(((2<1)),(0x9*0x2+0xe),(((0x1-0x1)==0x2)),game);
end
end
end
end
end
end
end);
end
end);
spawn(function()
pcall(function()
while wait((0.2*2/2))do
if _G.Settings.SeaEvent[(kkVhw[4370])]then
if CheckShark()and _G.Settings.SeaEvent[(kkVhw[4371])]or
(game:GetService((kkVhw[4372]))).Enemies:FindFirstChild((kkVhw[4373]))and
_G.Settings.SeaEvent[(kkVhw[4374])]or CheckPiranha()and
_G.Settings.SeaEvent[(kkVhw[4375])]or
(game:GetService((kkVhw[4376]))).Enemies:FindFirstChild((kkVhw[4377]))and
_G.Settings.SeaEvent[(kkVhw[4378])]or
(game:GetService((kkVhw[4379]))).Enemies:FindFirstChild((kkVhw[4380]))and
_G.Settings.SeaEvent[(kkVhw[4381])]or
(game:GetService((kkVhw[4382]))).Enemies:FindFirstChild((kkVhw[4383]))and
_G.Settings.SeaEvent[(kkVhw[4384])]or
(game:GetService((kkVhw[4385]))).Enemies:FindFirstChild((kkVhw[4386]))and
_G.Settings.SeaEvent[(kkVhw[4387])]or CheckSeaBeast()and
_G.Settings.SeaEvent[(kkVhw[4388])]then
if game.Players.LocalPlayer.Character.Humanoid.Sit==(((0x1+0x0)==0x1))then
(game:GetService((kkVhw[4389]))):SendKeyEvent((((2-1)==0x1)),(0x2bd-0x29d),((not(0x0==0x0))),game);
wait((0.1*1.0));
(game:GetService((kkVhw[4390]))):SendKeyEvent(((not(0x0==0x0))),(0x2b-0xb),(((0x1-0x1)==0x2)),game);
end
end
end
end
end);
end);
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.SeaEvent[(kkVhw[4391])]then
pcall(function()
if _G.Settings.SeaEvent[(kkVhw[4392])]and
(game:GetService((kkVhw[4393]))).Enemies:FindFirstChild((kkVhw[4394]))and
_G.Settings.SeaEvent[(kkVhw[4395])]then
for Gdn,QEg in pairs((game:GetService((kkVhw[4396]))).Enemies:GetChildren())do
if(game:GetService((kkVhw[4397]))).Enemies:FindFirstChild((kkVhw[4398]))then
if QEg.Name==(kkVhw[4399])then
if QEg:FindFirstChild((kkVhw[4400]))and QEg:FindFirstChild((kkVhw[4401]))and
QEg.Humanoid.Health>(0x290-0x290)then
repeat
(game:GetService((kkVhw[4402]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[4403])]);
TweenPlayer(QEg.HumanoidRootPart.CFrame*Pos);
Attack();
_G.SeaSkill=((2<1));
until not _G.Settings.SeaEvent[(kkVhw[4404])]or(not QEg.Parent)or
QEg.Humanoid.Health<=((0+0x10)-0x10);
end
end
end
end
elseif _G.Settings.SeaEvent[(kkVhw[4405])]and
(game:GetService((kkVhw[4406]))).Enemies:FindFirstChild((kkVhw[4407]))and
_G.Settings.SeaEvent[(kkVhw[4408])]then
for dOG,_Wir in pairs((game:GetService((kkVhw[4409]))).Enemies:GetChildren())do
if(game:GetService((kkVhw[4410]))).Enemies:FindFirstChild((kkVhw[4411]))then
repeat
(game:GetService((kkVhw[4412]))).Heartbeat:wait();
local BoatCFrame=_Wir.Engine.CFrame;
if(BoatCFrame.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x12c-0xfa)then
_G.SeaSkill=((0x0==0x0));
else
_G.SeaSkill=(((1+1)==0x1));
end
TweenPlayer(BoatCFrame);
AutoHaki();
Skillaimbot=((not(0x1==0x0)));
AimSkill=_Wir.Engine.CFrame*CFrame.new((0x37d-0x37d),(-(0xc2-0xb3)),(0x1cd-0x1cd));
AimBotSkillPosition=AimSkill.Position;
until not _Wir.Parent or _Wir.Health<((0+0x228)-0x228)or
(not(game:GetService((kkVhw[4413]))).Enemies:FindFirstChild((kkVhw[4414])))or
(not _Wir:FindFirstChild((kkVhw[4415])))or(not _G.Settings.SeaEvent[(kkVhw[4416])]);
Skillaimbot=((not(0x0==0x0)));
_G.SeaSkill=((not(0x0==0x0)));
end
end
elseif _G.Settings.SeaEvent[(kkVhw[4417])]and
(game:GetService((kkVhw[4418]))).Enemies:FindFirstChild((kkVhw[4419]))and
_G.Settings.SeaEvent[(kkVhw[4420])]then
for qRCU,_lF1 in pairs((game:GetService((kkVhw[4421]))).Enemies:GetChildren())do
if(game:GetService((kkVhw[4422]))).Enemies:FindFirstChild((kkVhw[4423]))then
repeat
(game:GetService((kkVhw[4424]))).Heartbeat:wait();
local BoatCFrame=_lF1 .Engine.CFrame;
AutoHaki();
if(BoatCFrame.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x1c2//0x9)then
_G.SeaSkill=((0x0==0x0));
else
_G.SeaSkill=(((0x1-0x1)==0x2));
end
TweenPlayer(BoatCFrame);
Skillaimbot=((1<2));
AimSkill=_lF1 .Engine.CFrame*CFrame.new((0x0-0x0),(-((15+0x6d)-0x6d)),(0x141-0x141));
AimBotSkillPosition=AimSkill.Position;
until not _lF1 .Parent or _lF1 .Health.Value<(0x303-0x303)or
(not(game:GetService((kkVhw[4425]))).Enemies:FindFirstChild((kkVhw[4426])))or
(not _lF1:FindFirstChild((kkVhw[4427])))or
(not _G.Settings.SeaEvent[(kkVhw[4428])]);
Skillaimbot=(((0x1-0x1)==0x2));
_G.SeaSkill=((0x0==0x1));
end
end
elseif _G.Settings.SeaEvent[(kkVhw[4429])]and
(game:GetService((kkVhw[4430]))).Enemies:FindFirstChild((kkVhw[4431]))and
_G.Settings.SeaEvent[(kkVhw[4432])]then
for _iNXNz,ToJ in pairs((game:GetService((kkVhw[4433]))).Enemies:GetChildren())do
if(game:GetService((kkVhw[4434]))).Enemies:FindFirstChild((kkVhw[4435]))then
repeat
(game:GetService((kkVhw[4436]))).Heartbeat:wait();
local BoatCFrame=ToJ.Engine.CFrame;
if(BoatCFrame.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=
(0x320//0x10)then
_G.SeaSkill=(((0x1+0x0)==0x1));
else
_G.SeaSkill=(((1+1)==0x1));
end
TweenPlayer(BoatCFrame);
Skillaimbot=((0x0==0x0));
AutoHaki();
AimSkill=ToJ.Engine.CFrame*CFrame.new((0x2ba-0x2ba),(-(0x2ff-0x2f0)),(0x0-0x0));
AimBotSkillPosition=AimSkill.Position;
until not ToJ.Parent or ToJ.Health.Value<(0x2d2-0x2d2)or
(not(game:GetService((kkVhw[4437]))).Enemies:FindFirstChild((kkVhw[4438])))or
(not ToJ:FindFirstChild((kkVhw[4439])))or
(not _G.Settings.SeaEvent[(kkVhw[4440])]);
Skillaimbot=((2<1));
_G.SeaSkill=((2<1));
end
end
elseif _G.Settings.SeaEvent[(kkVhw[4441])]and CheckSeaBeast()and
_G.Settings.SeaEvent[(kkVhw[4442])]then
if(game:GetService((kkVhw[4443]))):FindFirstChild((kkVhw[4444]))then
for _uM30D,_iwJ in pairs((game:GetService((kkVhw[4445]))).SeaBeasts:GetChildren())do
if CheckSeaBeast()then
repeat
(game:GetService((kkVhw[4446]))).Heartbeat:wait();
CFrameSeaBeast=_iwJ.HumanoidRootPart.CFrame*CFrame.new((0x26a-0x26a),(0x84*0x2+0x88),(0x0-0x0));
if(CFrameSeaBeast.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Position).Magnitude<=
(0x2e6-0x156)then
_G.SeaSkill=(((2-1)==0x1));
else
_G.SeaSkill=((0x0==0x1));
end
AutoHaki();
Skillaimbot=(((2-1)==0x1));
AimBotSkillPosition=_iwJ.HumanoidRootPart.CFrame.Position;
if DodgeSeabeasts()then
TweenPlayer(_iwJ.HumanoidRootPart.CFrame*
CFrame.new(math.random((-(0x708-0x640)),(0xf3c-0xe10)),(0x1130-0xfa0),
math.random((-(0xfa-0x32)),(0x27d8-0x26ac))));
else
TweenPlayer(_iwJ.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(0x332-0x1a2),(0xdb-0xdb)));
end
until not _G.Settings.SeaEvent[(kkVhw[4447])]or CheckSeaBeast()==((2<1))or
(not _iwJ:FindFirstChild((kkVhw[4448])))or(not _iwJ:FindFirstChild((kkVhw[4449])))or
_iwJ.Humanoid.Health<=(0x258-0x258)or(not _iwJ.Parent);
Skillaimbot=(((0x1-0x1)==0x2));
_G.SeaSkill=((0x0==0x1));
else
Skillaimbot=(((1+1)==0x1));
_G.SeaSkill=(((0x1-0x1)==0x2));
end
end
end
elseif _G.Settings.SeaEvent[(kkVhw[4450])]and
(game:GetService((kkVhw[4451]))).Enemies:FindFirstChild((kkVhw[4452]))and
_G.Settings.SeaEvent[(kkVhw[4453])]then
for G6x,f6B6 in pairs((game:GetService((kkVhw[4454]))).Enemies:GetChildren())do
if(game:GetService((kkVhw[4455]))).Enemies:FindFirstChild((kkVhw[4456]))then
if f6B6 .Name==(kkVhw[4457])then
if f6B6:FindFirstChild((kkVhw[4458]))and f6B6:FindFirstChild((kkVhw[4459]))and
f6B6 .Humanoid.Health>(0x0-0x0)then
repeat
(game:GetService((kkVhw[4460]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[4461])]);
Attack();
_G.SeaSkill=((not(0x0==0x0)));
TweenPlayer(f6B6 .HumanoidRootPart.CFrame*CFrame.new((0x376-0x376),(0x4*0x2+0x2a),(0x1b1-0x1b1)));
until not _G.Settings.SeaEvent[(kkVhw[4462])]or(not f6B6 .Parent)or
f6B6 .Humanoid.Health<=(0x1a2-0x1a2);
end
end
end
end
elseif _G.Settings.SeaEvent[(kkVhw[4463])]and CheckPiranha()and
_G.Settings.SeaEvent[(kkVhw[4464])]then
for _UYs,BWpr in pairs((game:GetService((kkVhw[4465]))).Enemies:GetChildren())do
if(game:GetService((kkVhw[4466]))).Enemies:FindFirstChild((kkVhw[4467]))then
if BWpr.Name==(kkVhw[4468])then
if BWpr:FindFirstChild((kkVhw[4469]))and BWpr:FindFirstChild((kkVhw[4470]))and
BWpr.Humanoid.Health>((0+0x4e)-0x4e)then
repeat
(game:GetService((kkVhw[4471]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[4472])]);
TweenPlayer(BWpr.HumanoidRootPart.CFrame*Pos);
Attack();
_G.SeaSkill=((2<1));
until not _G.Settings.SeaEvent[(kkVhw[4473])]or(not BWpr.Parent)or
BWpr.Humanoid.Health<=(0x152-0x152);
end
end
end
end
elseif _G.Settings.SeaEvent[(kkVhw[4474])]and CheckShark()and _G.Settings.SeaEvent[(kkVhw[4475])]then
for _ggCA,Quh4x in pairs((game:GetService((kkVhw[4476]))).Enemies:GetChildren())do
if(game:GetService((kkVhw[4477]))).Enemies:FindFirstChild((kkVhw[4478]))then
if Quh4x.Name==(kkVhw[4479])then
if Quh4x:FindFirstChild((kkVhw[4480]))and Quh4x:FindFirstChild((kkVhw[4481]))and
Quh4x.Humanoid.Health>(0x2ee-0x2ee)then
repeat
(game:GetService((kkVhw[4482]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.Main[(kkVhw[4483])]);
TweenPlayer(Quh4x.HumanoidRootPart.CFrame*Pos);
Attack();
_G.SeaSkill=((2<1));
until not _G.Settings.SeaEvent[(kkVhw[4484])]or(not Quh4x.Parent)or
Quh4x.Humanoid.Health<=((0+0x35)-0x35);
end
end
end
end
else
Skillaimbot=(((0x1-0x1)==0x2));
_G.SeaSkill=(((0x1-0x1)==0x2));
UnEquipWeapon(_G.Settings.Main[(kkVhw[4485])]);
end
end);
end
end
end);
function DodgeSeabeasts()
if DYBX5(3)~=4255686991 then error(0x892d) end
local Ojrv=(game:GetService((kkVhw[4486]))).SeaBeasts;
if((waqrR(906,664,6)%15)>=0xf)then end
for apB,K1S in pairs(Ojrv:GetChildren())do
if K1S:FindFirstChild((kkVhw[4487]))and K1S:FindFirstChild((kkVhw[4488]))then
local tmm=K1S.Humanoid;
local _LPt=tmm:FindFirstChildOfClass((kkVhw[4489]))or tmm;
if((waqrR(3316,2806,4)%88)>=0x58)then end
for W9m,_zkLL in pairs(K1S.Anims:GetChildren())do
if _zkLL:IsA((kkVhw[4490]))then
if _zkLL.AnimationId==(kkVhw[4491])or _zkLL.AnimationId==(kkVhw[4492])or
_zkLL.AnimationId==(kkVhw[4493])or _zkLL.AnimationId==(kkVhw[4494])then
for _UWs,Qvbo3 in pairs(_LPt:GetPlayingAnimationTracks())do
if Qvbo3 .Animation.AnimationId==_zkLL.AnimationId then
if Qvbo3 .IsPlaying then
return((1<2));
else
if DYBX5(0)~=1598147304 then error(0xebe4) end
return((not(0x0==0x0)));
end
end
end
end
end
end
end
end
end
SeaEventEnemiesSection=r9az.SeaEventTab:Section({
Title=(kkVhw[4495]),
TextXAlignment=(kkVhw[4496])
});
AutoFarmSharkToggle=r9az.SeaEventTab:Toggle({
Title=(kkVhw[4497]),
Value=_G.Settings.SeaEvent[(kkVhw[4498])],
Callback=function(_zre3V)
_G.Settings.SeaEvent[(kkVhw[4499])]=_zre3V;
StopTween(_G.Settings.SeaEvent[(kkVhw[4500])]);
(getgenv()).SaveSetting();
end
});
AutoFarmPiranhaToggle=r9az.SeaEventTab:Toggle({
Title=(kkVhw[4501]),
Value=_G.Settings.SeaEvent[(kkVhw[4502])],
Callback=function(_hqdE)
_G.Settings.SeaEvent[(kkVhw[4503])]=_hqdE;
StopTween(_G.Settings.SeaEvent[(kkVhw[4504])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(2620,2369,6)%46)==0x13))then end
AutoFarmFishCrewMemberToggle=r9az.SeaEventTab:Toggle({
Title=(kkVhw[4505]),
Value=_G.Settings.SeaEvent[(kkVhw[4506])],
Callback=function(_NPcnM)
_G.Settings.SeaEvent[(kkVhw[4507])]=_NPcnM;
StopTween(_G.Settings.SeaEvent[(kkVhw[4508])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(511,3422,4)%46)==0x11))then end
SeaEventBoatSection=r9az.SeaEventTab:Section({
Title=(kkVhw[4509]),
TextXAlignment=(kkVhw[4510])
});
if(((waqrR(1369,2767,5)%66)==0x20))then end
AutoFarmGhostShipToggle=r9az.SeaEventTab:Toggle({
Title=(kkVhw[4511]),
Value=_G.Settings.SeaEvent[(kkVhw[4512])],
Callback=function(adxSy)
_G.Settings.SeaEvent[(kkVhw[4513])]=adxSy;
StopTween(_G.Settings.SeaEvent[(kkVhw[4514])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(2307,156,2)%62)==0x1))then end
AutoFarmPirateBrigadeToggle=r9az.SeaEventTab:Toggle({
Title=(kkVhw[4515]),
Value=_G.Settings.SeaEvent[(kkVhw[4516])],
Callback=function(H7j)
_G.Settings.SeaEvent[(kkVhw[4517])]=H7j;
StopTween(_G.Settings.SeaEvent[(kkVhw[4518])]);
(getgenv()).SaveSetting();
end
});
AutoFarmPirateGrandBrigadeToggle=r9az.SeaEventTab:Toggle({
Title=(kkVhw[4519]),
Value=_G.Settings.SeaEvent[(kkVhw[4520])],
Callback=function(Mnsr)
_G.Settings.SeaEvent[(kkVhw[4521])]=Mnsr;
StopTween(_G.Settings.SeaEvent[(kkVhw[4522])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(1)~=2396788249 then error(0xe1d3) end
SeaEventBossSection=r9az.SeaEventTab:Section({
Title=(kkVhw[4523]),
TextXAlignment=(kkVhw[4524])
});
AutoFarmTerrorsharkToggle=r9az.SeaEventTab:Toggle({
Title=(kkVhw[4525]),
Value=_G.Settings.SeaEvent[(kkVhw[4526])],
Callback=function(U4p2P)
_G.Settings.SeaEvent[(kkVhw[4527])]=U4p2P;
StopTween(_G.Settings.SeaEvent[(kkVhw[4528])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(2)~=3888998384 then error(0xd1d2) end
AutoFarmSeabeastsToggle=r9az.SeaEventTab:Toggle({
Title=(kkVhw[4529]),
Value=_G.Settings.SeaEvent[(kkVhw[4530])],
Callback=function(Ugi0)
_G.Settings.SeaEvent[(kkVhw[4531])]=Ugi0;
StopTween(_G.Settings.SeaEvent[(kkVhw[4532])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(3)~=4255686991 then error(0xe62d) end
SeaStackSection=r9az.SeaStackTab:Section({
Title=(kkVhw[4533]),
TextXAlignment=(kkVhw[4534])
});
spawn(function()
pcall(function()
while wait((0.2*2/2))do
if game.Workspace._WorldOrigin.Locations:FindFirstChild((kkVhw[4535]))then
MirageStatusSeaStackParagraph:SetDesc((kkVhw[4536]));
else
MirageStatusSeaStackParagraph:SetDesc((kkVhw[4537]));
end
if game.Workspace._WorldOrigin.Locations:FindFirstChild((kkVhw[4538]))then
KitsuneStatusSeaStackParagraph:SetDesc((kkVhw[4539]));
else
KitsuneStatusSeaStackParagraph:SetDesc((kkVhw[4540]));
end
if game.Workspace._WorldOrigin.Locations:FindFirstChild((kkVhw[4541]))then
FrozenStatusSeaStackParagraph:SetDesc((kkVhw[4542]));
else
FrozenStatusSeaStackParagraph:SetDesc((kkVhw[4543]));
end
if game.Workspace._WorldOrigin.Locations:FindFirstChild((kkVhw[4544]))then
PrehistoricStatusSeaStackParagraph:SetDesc((kkVhw[4545]));
else
PrehistoricStatusSeaStackParagraph:SetDesc((kkVhw[4546]));
end
end
end);
end);
if(((waqrR(696,3306,5)%48)==0x10))then end
PrehistoricStatusSeaStackParagraph=r9az.SeaStackTab:Paragraph({
Title=(kkVhw[4547]),
Desc=(kkVhw[4548])
});
if DYBX5(0)~=1598147304 then error(0x2894) end
AutoSummonPrehistoricIslandToggle=r9az.SeaStackTab:Toggle({
Title=(kkVhw[4549]),
Desc=(kkVhw[4550]),
Value=_G.Settings.SeaStack[(kkVhw[4551])],
Callback=function(_W2q)
_G.Settings.SeaStack[(kkVhw[4552])]=_W2q;
StopTween(_G.Settings.SeaStack[(kkVhw[4553])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*2/2))do
pcall(function()
if _G.Settings.SeaStack[(kkVhw[4554])]and World3 then
if not(game:GetService((kkVhw[4555]))).Boats:FindFirstChild(_G.Settings.SeaEvent[(kkVhw[4556])])then
local _pT0=CFrame.new(-(16927.451171875*2/2),(9.0863618850708+0x0),(433.8642883300781*2/2));
if(_pT0 .Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
(0x19f*0x2+0x492)then
BTP(_pT0);
else
BuyBoat=TweenPlayer(_pT0);
end
if((CFrame.new((-(16927.451171875+0x0)),(9.0863618850708*1.0),(433.8642883300781*2/2))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x2e6-0x2dc)then
if BuyBoat then
BuyBoat:Stop();
end
(game:GetService((kkVhw[4557]))).Remotes.CommF_:InvokeServer((kkVhw[4558]),_G.Settings
.SeaEvent[(kkVhw[4559])]);
wait((0x30b-0x30a));
end
elseif(game:GetService((kkVhw[4560]))).Boats:FindFirstChild(_G.Settings.SeaEvent[(kkVhw[4561])])then
repeat
wait();
if(game.Players.LocalPlayer.Character:WaitForChild((kkVhw[4562]))).Sit==((2<1))then
if TweenBoatPrehistoric then
TweenBoatPrehistoric:Stop();
end
local _oTG70=TweenPlayer(((game:GetService((kkVhw[4563]))).Boats:FindFirstChild(_G.Settings
.SeaEvent[(kkVhw[4564])])).VehicleSeat
.CFrame*CFrame.new((0x245-0x245),(0x3-0x2),(0x2b3-0x2b3)));
elseif(game.Players.LocalPlayer.Character:WaitForChild((kkVhw[4565]))).Sit==(((2-1)==0x1))then
TweenBoatPrehistoric=TweenBoat(
CFrame.new(-(148073.359*1.0),(8.99999523+0x0),(7721.05078*2/2),-(0.0825930536+0x0),-(0.00000154416148*2/2),
(0.996583343*1.0),-(0.000018696026*1.0),(0x8d-0x8c),-(3.91858095e-13+0x0),-(0.996583343*2/2),
-(0.0000186321486*2/2),-(0.0825930536+0x0)));
end
until not _G.Settings.SeaStack[(kkVhw[4566])]or
game.Workspace._WorldOrigin.Locations:FindFirstChild((kkVhw[4567]));
if TweenBoatPrehistoric then
TweenBoatPrehistoric:Stop();
end
end
end
end);
end
end);
if DYBX5(1)~=2396788249 then error(0x9849) end
TweenToPrehistoricIslandToggle=r9az.SeaStackTab:Toggle({
Title=(kkVhw[4568]),
Desc=(kkVhw[4569]),
Value=_G.Settings.SeaStack[(kkVhw[4570])],
Callback=function(YtW)
_G.Settings.SeaStack[(kkVhw[4571])]=YtW;
StopTween(_G.Settings.SeaStack[(kkVhw[4572])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(2)~=3888998384 then error(0x91d0) end
spawn(function()
while wait()do
if _G.Settings.SeaStack[(kkVhw[4573])]then
pcall(function()
if(game:GetService((kkVhw[4574])))._WorldOrigin.Locations:FindFirstChild((kkVhw[4575]))then
TweenPlayer(((game:GetService((kkVhw[4576])))._WorldOrigin.Locations:FindFirstChild(
(kkVhw[4577]))).CFrame);
end
end);
end
end
end);
AutoKillLavaGolemToggle=r9az.SeaStackTab:Toggle({
Title=(kkVhw[4578]),
Value=_G.Settings.SeaStack[(kkVhw[4579])],
Callback=function(hdu)
_G.Settings.SeaStack[(kkVhw[4580])]=hdu;
StopTween(_G.Settings.SeaStack[(kkVhw[4581])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.DragonDojo[(kkVhw[4582])]and World3 then
pcall(function()
if(game:GetService((kkVhw[4583]))).Enemies:FindFirstChild((kkVhw[4584]))then
for PlW,FCg in pairs((game:GetService((kkVhw[4585]))).Enemies:GetChildren())do
if FCg.Name==(kkVhw[4586])then
if FCg:FindFirstChild((kkVhw[4587]))and FCg:FindFirstChild((kkVhw[4588]))and
FCg.Humanoid.Health>(0x2e8-0x2e8)then
repeat
(game:GetService((kkVhw[4589]))).Heartbeat:wait();
AutoHaki();
EquipWeapon(_G.Settings.SeaStack[(kkVhw[4590])]);
FCg.Humanoid.WalkSpeed=(0x6-0x6);
FCg.HumanoidRootPart.Size=Vector3 .new((0x41-0x40),(0x318-0x317),(0xf1-0xf0));
PosMon=FCg.HumanoidRootPart.CFrame;
MonFarm=FCg.Name;
TweenPlayer(FCg.HumanoidRootPart.CFrame*Pos);
Attack();
until not _G.Settings.DragonDojo[(kkVhw[4591])]or(not FCg.Parent)or
FCg.Humanoid.Health<=(0x15a-0x15a);
end
end
end
end
end);
end
end
end);
if DYBX5(3)~=4255686991 then error(0xc611) end
FrozenStatusSeaStackParagraph=r9az.SeaStackTab:Paragraph({
Title=(kkVhw[4592]),
Desc=(kkVhw[4593])
});
if(((waqrR(756,773,6)%86)==0x1d))then end
AutoSummonFrozenDimensionToggle=r9az.SeaStackTab:Toggle({
Title=(kkVhw[4594]),
Value=_G.Settings.SeaStack[(kkVhw[4595])],
Callback=function(Lta)
_G.Settings.SeaStack[(kkVhw[4596])]=Lta;
StopTween(_G.Settings.SeaStack[(kkVhw[4597])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.SeaStack[(kkVhw[4598])]and World3 then
if not(game:GetService((kkVhw[4599]))).Boats:FindFirstChild(_G.Settings.SeaEvent[(kkVhw[4600])])then
local j8Cw=CFrame.new(-(16927.451171875+0x0),(9.0863618850708+0x0),(433.8642883300781+0x0));
if(j8Cw.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
(0xe1*0x2+0x60e)then
BTP(j8Cw);
else
BuyBoat=TweenPlayer(j8Cw);
end
if((CFrame.new((-(16927.451171875*1.0)),(9.0863618850708*1.0),(433.8642883300781*2/2))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=((10+0x2c7)-0x2c7)then
if BuyBoat then
BuyBoat:Stop();
end
(game:GetService((kkVhw[4601]))).Remotes.CommF_:InvokeServer((kkVhw[4602]),_G.Settings
.SeaEvent[(kkVhw[4603])]);
wait((0x315-0x314));
end
elseif(game:GetService((kkVhw[4604]))).Boats:FindFirstChild(_G.Settings.SeaEvent[(kkVhw[4605])])then
repeat
wait();
if(game.Players.LocalPlayer.Character:WaitForChild((kkVhw[4606]))).Sit==((not(0x0==0x0)))then
if TweenBoatFrozen then
TweenBoatFrozen:Stop();
end
local vuW=TweenPlayer(((game:GetService((kkVhw[4607]))).Boats:FindFirstChild(_G.Settings
.SeaEvent[(kkVhw[4608])])).VehicleSeat
.CFrame*CFrame.new((0x0-0x0),(0xf-0xe),(0x2bb-0x2bb)));
elseif(game.Players.LocalPlayer.Character:WaitForChild((kkVhw[4609]))).Sit==(((0x1+0x0)==0x1))then
TweenBoatFrozen=TweenBoat(CFrame.new(-(148073.359*1.0),(8.99999523+0x0),(7721.05078*1.0),-(0.0825930536*1.0),
-(0.00000154416148*2/2),(0.996583343*2/2),-(0.000018696026*1.0),(0x29a-0x299),-(3.91858095e-13*1.0),
-(0.996583343*1.0),-(0.0000186321486*1.0),-(0.0825930536*1.0)));
end
until not _G.Settings.SeaStack[(kkVhw[4610])]or
game.Workspace._WorldOrigin.Locations:FindFirstChild((kkVhw[4611]));
if TweenBoatFrozen then
TweenBoatFrozen:Stop();
end
end
end
end);
end
end);
TweenToFrozenDimensionToggle=r9az.SeaStackTab:Toggle({
Title=(kkVhw[4612]),
Value=_G.Settings.SeaStack[(kkVhw[4613])],
Callback=function(VDWj)
_G.Settings.SeaStack[(kkVhw[4614])]=VDWj;
StopTween(_G.Settings.SeaStack[(kkVhw[4615])]);
(getgenv()).SaveSetting();
end
});
if((waqrR(1233,2237,5)%13)>=0xd)then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.SeaStack[(kkVhw[4616])]then
pcall(function()
repeat
wait();
TweenPlayer(
((game:GetService((kkVhw[4617])))._WorldOrigin.Locations:FindFirstChild((kkVhw[4618]))).CFrame);
until not _G.Settings.SeaStack[(kkVhw[4619])];
end);
end
end
end);
if((waqrR(3077,894,6)%88)>=0x58)then end
BribeLeviathanStatusParagraph=r9az.SeaStackTab:Paragraph({
Title=(kkVhw[4620]),
Desc=(kkVhw[4621])
});
BribeLeviathanButton=r9az.SeaStackTab:Button({
Title=(kkVhw[4622]),
Callback=function()
local TvZ=(game:GetService((kkVhw[4623]))).Remotes.CommF_:InvokeServer((kkVhw[4624]),(kkVhw[4625]));
BribeLeviathanStatusParagraph:SetDesc(TvZ);
end
});
if((waqrR(2077,3042,6)%71)>=0x47)then end
KitsuneStatusSeaStackParagraph=r9az.SeaStackTab:Paragraph({
Title=(kkVhw[4626]),
Desc=(kkVhw[4627])
});
AutoSummonKitsuneIslandToggle=r9az.SeaStackTab:Toggle({
Title=(kkVhw[4628]),
Value=_G.Settings.SeaStack[(kkVhw[4629])],
Callback=function(_ZmzT1)
_G.Settings.SeaStack[(kkVhw[4630])]=_ZmzT1;
StopTween(_G.Settings.SeaStack[(kkVhw[4631])]);
(getgenv()).SaveSetting();
end
});
if(((waqrR(1199,1758,6)%43)==0x19))then end
TweenToKitsuneIslandToggle=r9az.SeaStackTab:Toggle({
Title=(kkVhw[4632]),
Value=_G.Settings.SeaStack[(kkVhw[4633])],
Callback=function(_uPu47)
_G.Settings.SeaStack[(kkVhw[4634])]=_uPu47;
StopTween(_G.Settings.SeaStack[(kkVhw[4635])]);
(getgenv()).SaveSetting();
end
});
if DYBX5(0)~=1598147304 then error(0x6681) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.SeaStack[(kkVhw[4636])]and World3 then
if(game:GetService((kkVhw[4637]))).Map:FindFirstChild((kkVhw[4638]))then
TweenPlayer(game.Workspace.Map.KitsuneIsland.ShrineActive.NeonShrinePart.CFrame*CFrame.new((0x0-0x0),(0x337-0x337),(0x2*0x2+0x6)));
end
end
end
end);
if DYBX5(1)~=2396788249 then error(0xc794) end
spawn(function()
while wait((0.2*1.0))do
pcall(function()
if _G.Settings.SeaStack[(kkVhw[4639])]and World3 then
if not(game:GetService((kkVhw[4640]))).Boats:FindFirstChild(_G.Settings.SeaEvent[(kkVhw[4641])])then
local cvmt=CFrame.new(-(16927.451171875+0x0),(9.0863618850708*1.0),(433.8642883300781+0x0));
if(cvmt.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>
((2000+0x22d)-0x22d)then
BTP(cvmt);
else
BuyBoatKitsune=TweenPlayer(cvmt);
end
if((CFrame.new((-(16927.451171875+0x0)),(9.0863618850708*2/2),(433.8642883300781*1.0))).Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x294-0x28a)then
if BuyBoatKitsune then
BuyBoatKitsune:Stop();
end
(game:GetService((kkVhw[4642]))).Remotes.CommF_:InvokeServer((kkVhw[4643]),_G.Settings
.SeaEvent[(kkVhw[4644])]);
wait((0x15d-0x15c));
end
elseif(game:GetService((kkVhw[4645]))).Boats:FindFirstChild(_G.Settings.SeaEvent[(kkVhw[4646])])then
repeat
wait();
if(game.Players.LocalPlayer.Character:WaitForChild((kkVhw[4647]))).Sit==((2<1))then
if TweenBoatKitsune then
TweenBoatKitsune:Stop();
end
local Akam=TweenPlayer(((game:GetService((kkVhw[4648]))).Boats:FindFirstChild(_G.Settings
.SeaEvent[(kkVhw[4649])])).VehicleSeat
.CFrame*CFrame.new((0x0-0x0),(0xf-0xe),(0x1e1-0x1e1)));
elseif(game.Players.LocalPlayer.Character:WaitForChild((kkVhw[4650]))).Sit==(((2-1)==0x1))then
TweenBoatKitsune=TweenBoat(CFrame.new(-(44541.7617*2/2),(30.0003204*2/2),-(1244.8584*2/2),-(0.0844199061*2/2),
-(0.00553312758*1.0),(0.9964149*1.0),-(0.0654025897*1.0),(0.997858942+0x0),(2.02319411e-10+0x0),
-(0.99428153*2/2),-(0.0651681125+0x0),-(0.0846010372*2/2)));
end
until not _G.Settings.SeaStack[(kkVhw[4651])]or
game.Workspace._WorldOrigin.Locations:FindFirstChild((kkVhw[4652]));
if TweenBoatKitsune then
TweenBoatKitsune:Stop();
end
end
end
end);
end
end);
AutoCollectAzureEmberToggle=r9az.SeaStackTab:Toggle({
Title=(kkVhw[4653]),
Value=_G.Settings.SeaStack[(kkVhw[4654])],
Callback=function(JSJyV)
_G.Settings.SeaStack[(kkVhw[4655])]=JSJyV;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.SeaStack[(kkVhw[4656])]and World3 then
pcall(function()
if(game:GetService((kkVhw[4657]))):FindFirstChild((kkVhw[4658]))then
TweenPlayer(
(((game:GetService((kkVhw[4659]))):WaitForChild((kkVhw[4660]))):FindFirstChild((kkVhw[4661]))).CFrame);
end
end);
end
end
end);
SetAzureEmberSlider=r9az.SeaStackTab:Slider({
Title=(kkVhw[4662]),
Step=(0x23a-0x239),
Value={
Min=(0x2d4-0x2d3),
Max=(0x267-0x24e),
Default=_G.Settings.SeaStack[(kkVhw[4663])]
},
Callback=function(Pphl)
_G.Settings.SeaStack[(kkVhw[4664])]=Pphl;
(getgenv()).SaveSetting();
end
});
AutoTradeAzureEmberToggle=r9az.SeaStackTab:Toggle({
Title=(kkVhw[4665]),
Value=_G.Settings.SeaStack[(kkVhw[4666])],
Callback=function(YmG1)
_G.Settings.SeaStack[(kkVhw[4667])]=YmG1;
(getgenv()).SaveSetting();
end
});
function GetCountMaterials(_OPU)
local SoU6=(game:GetService((kkVhw[4668]))).Remotes.CommF_:InvokeServer((kkVhw[4669]));
if DYBX5(2)~=3888998384 then error(0x536e) end
for _xz1e,a8f in pairs(SoU6)do
if a8f.Name==_OPU then
return a8f.Count;
end
end
end
if DYBX5(3)~=4255686991 then error(0xcdc4) end
spawn(function()
while wait((0.2+0x0))do
if _G.Settings.SeaStack[(kkVhw[4670])]and World3 then
pcall(function()
local Bne=GetCountMaterials((kkVhw[4671]));
if Bne>=_G.Settings.SeaStack[(kkVhw[4672])]then
((game:GetService((kkVhw[4673]))).Modules.Net:FindFirstChild((kkVhw[4674]))):InvokeServer();
(game:GetService((kkVhw[4675]))).Remotes.CommF_:InvokeServer((kkVhw[4676]));
end
end);
end
end
end);
MirageStatusSeaStackParagraph=r9az.SeaStackTab:Paragraph({
Title=(kkVhw[4677]),
Desc=(kkVhw[4678])
});
TweenToMirageIslandToggle=r9az.SeaStackTab:Toggle({
Title=(kkVhw[4679]),
Value=_G.Settings.SeaStack[(kkVhw[4680])],
Callback=function(iABs)
_G.Settings.SeaStack[(kkVhw[4681])]=iABs;
StopTween(_G.Settings.SeaStack[(kkVhw[4682])]);
(getgenv()).SaveSetting();
end
});
function GetHighestPoint()
if DYBX5(0)~=1598147304 then error(0xe1f4) end
for E2t,beu5 in pairs((game:GetService((kkVhw[4683]))).Map.MysticIsland:GetDescendants())do
if beu5:IsA((kkVhw[4684]))then
if beu5 .MeshId==(kkVhw[4685])then
return beu5;
end
end
end
end
if(((waqrR(2306,2148,5)%77)==0x1e))then end
spawn(function()
pcall(function()
while wait((0.2+0x0))do
if _G.Settings.Race[(kkVhw[4686])]then
if(game:GetService((kkVhw[4687]))).Map:FindFirstChild((kkVhw[4688]))then
TweenPlayer((GetHighestPoint()).CFrame*CFrame.new((0x0-0x0),(211.88+0x0),(0x0-0x0)));
end
end
end
end);
end);
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Race[(kkVhw[4689])]then
if(game:GetService((kkVhw[4690]))).Map:FindFirstChild((kkVhw[4691]))then
TweenPlayer((GetHighestPoint()).CFrame*CFrame.new(((0+0x1e6)-0x1e6),(211.88+0x0),(0xb9-0xb9)));
end
end
end
end);
end);
if DYBX5(1)~=2396788249 then error(0x4b41) end
SeaBeastSeaStackSection=r9az.SeaStackTab:Section({
Title=(kkVhw[4692]),
TextXAlignment=(kkVhw[4693])
});
AutoAttackSeaBeastsToggle=r9az.SeaStackTab:Toggle({
Title=(kkVhw[4694]),
Value=_G.Settings.SeaStack[(kkVhw[4695])],
Callback=function(UOZO4)
_G.Settings.SeaStack[(kkVhw[4696])]=UOZO4;
StopTween(_G.Settings.SeaStack[(kkVhw[4697])]);
(getgenv()).SaveSetting();
end
});
spawn(function()
pcall(function()
while wait()do
if _G.Settings.SeaStack[(kkVhw[4698])]and(World2 or World3)then
if(game:GetService((kkVhw[4699]))):FindFirstChild((kkVhw[4700]))then
for vVf95,_aBxU in pairs((game:GetService((kkVhw[4701]))).SeaBeasts:GetChildren())do
if CheckSeaBeast()then
repeat
(game:GetService((kkVhw[4702]))).Heartbeat:wait();
CFrameSeaBeast=_aBxU.HumanoidRootPart.CFrame*CFrame.new((0x4d-0x4d),(0x54*0x2+0x20),(0x21a-0x21a));
if(CFrameSeaBeast.Position-
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Position).Magnitude<=
(0x22*0x2+0x14c)then
_G.SeaSkill=((not(0x1==0x0)));
else
_G.SeaSkill=((not(0x0==0x0)));
end
AutoHaki();
Skillaimbot=(((2-1)==0x1));
AimBotSkillPosition=_aBxU.HumanoidRootPart.CFrame.Position;
if SBAttacking then
TweenPlayer(CFrameSeaBeast*
CFrame.new(math.random((0x7*0x2+0x56),(0x1da-0xae)),(0x11*0x2+0x42),math.random((0x28b-0x227),(0x14c-0x20))));
else
TweenPlayer(CFrameSeaBeast*CFrame.new((0x12d-0x12d),(0x1f4-0x190),(0x0-0x0)));
end
until not _G.Settings.SeaEvent[(kkVhw[4703])]or CheckSeaBeast()==(((1+1)==0x1))or
(not _aBxU:FindFirstChild((kkVhw[4704])))or(not _aBxU:FindFirstChild((kkVhw[4705])))or
_aBxU.Humanoid.Health<(0x284-0x284)or(not _aBxU.Parent);
Skillaimbot=((not(0x0==0x0)));
_G.SeaSkill=((2<1));
else
Skillaimbot=((2<1));
_G.SeaSkill=((0x0==0x1));
end
end
end
end
end
end);
end);
SettingSeaSection=r9az.SeaSettingsTab:Section({
Title=(kkVhw[4706]),
TextXAlignment=(kkVhw[4707])
});
LightningToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4708]),
Value=_G.Settings.SettingSea.Lightning,
Callback=function(ydM)
_G.Settings.SettingSea.Lightning=ydM;
end
});
if DYBX5(2)~=3888998384 then error(0x91ef) end
local _dfsS=game:GetService((kkVhw[4709]));
if((waqrR(3231,618,6)%84)>=0x54)then end
_dfsS.Heartbeat:Connect(function()
local j4B=game:GetService((kkVhw[4710]));
if _G.Settings.SettingSea.Lightning then
j4B.ClockTime=((12+0x1aa)-0x1aa);
end
end);
IncreaseSpeedBoatToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4711]),
Value=_G.Settings.SettingSea[(kkVhw[4712])],
Callback=function(u75dy)
_G.Settings.SettingSea[(kkVhw[4713])]=u75dy;
end
});
if(((waqrR(3011,1524,1)%30)==0x15))then end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
local _vOc={};
for _ie7x,mh3t in pairs(game.Workspace.Boats:GetDescendants())do
if mh3t:IsA((kkVhw[4714]))then
table.insert(_vOc,mh3t);
end
end
if _G.Settings.SettingSea[(kkVhw[4715])]then
for XlPG,_PL82 in pairs(_vOc)do
_PL82 .MaxSpeed=(0x3552//0x27);
end
else
for r9cf,ok9lh in pairs(_vOc)do
ok9lh.MaxSpeed=(0x2cb-0x235);
end
end
end);
end
end);
NoClipRockToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4716]),
Value=_G.Settings.SettingSea[(kkVhw[4717])],
Callback=function(_w91j)
_G.Settings.SettingSea[(kkVhw[4718])]=_w91j;
end
});
if DYBX5(3)~=4255686991 then error(0x8d94) end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
for _qbBf,jncm in pairs((game:GetService((kkVhw[4719]))).Boats:GetChildren())do
for FXxxH,_ANIE in pairs((game:GetService((kkVhw[4720]))).Boats[jncm.Name]:GetDescendants())do
if _ANIE:IsA((kkVhw[4721]))then
if _G.Settings.SettingSea[(kkVhw[4722])]or _G.Settings.SeaEvent[(kkVhw[4723])]then
_ANIE.CanCollide=((2<1));
else
_ANIE.CanCollide=((not(0x1==0x0)));
end
end
end
end
end);
end
end);
if(((waqrR(1056,3523,6)%77)==0x10))then end
SettingSeaSection=r9az.SeaSettingsTab:Section({
Title=(kkVhw[4724]),
TextXAlignment=(kkVhw[4725])
});
UseDevilFruitSkillToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4726]),
Value=(((0x1+0x0)==0x1)),
Callback=function(_spNmh)
_G.Settings.SettingSea[(kkVhw[4727])]=_spNmh;
(getgenv()).SaveSetting();
end
});
UseMeleeSkillToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4728]),
Value=(((2-1)==0x1)),
Callback=function(wa2)
_G.Settings.SettingSea[(kkVhw[4729])]=wa2;
(getgenv()).SaveSetting();
end
});
if DYBX5(0)~=1598147304 then error(0x2b7f) end
UseSwordSkillToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4730]),
Value=((0x0==0x0)),
Callback=function(V7TL)
_G.Settings.SettingSea[(kkVhw[4731])]=V7TL;
(getgenv()).SaveSetting();
end
});
UseGunSkillToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4732]),
Value=(((2-1)==0x1)),
Callback=function(iNWY)
_G.Settings.SettingSea[(kkVhw[4733])]=iNWY;
(getgenv()).SaveSetting();
end
});
DevilFruitSkillSection=r9az.SeaSettingsTab:Section({
Title=(kkVhw[4734]),
TextXAlignment=(kkVhw[4735])
});
if DYBX5(1)~=2396788249 then error(0xd342) end
DevilFruitZSkillToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4736]),
Value=(((0x1+0x0)==0x1)),
Callback=function(zjro3)
_G.Settings.SettingSea[(kkVhw[4737])]=zjro3;
(getgenv()).SaveSetting();
end
});
if DYBX5(2)~=3888998384 then error(0xfe54) end
DevilFruitXSkillToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4738]),
Value=(((2-1)==0x1)),
Callback=function(_dk2wv)
_G.Settings.SettingSea[(kkVhw[4739])]=_dk2wv;
(getgenv()).SaveSetting();
end
});
if DYBX5(3)~=4255686991 then error(0xeff7) end
DevilFruitCSkillToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4740]),
Value=(((2-1)==0x1)),
Callback=function(EAig)
_G.Settings.SettingSea[(kkVhw[4741])]=EAig;
(getgenv()).SaveSetting();
end
});
if((waqrR(3630,3326,2)%20)>=0x14)then end
DevilFruitVSkillToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4742]),
Value=_G.Settings.SettingSea[(kkVhw[4743])],
Callback=function(M0NOm)
_G.Settings.SettingSea[(kkVhw[4744])]=M0NOm;
(getgenv()).SaveSetting();
end
});
DevilFruitFSkillToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4745]),
Value=_G.Settings.SettingSea[(kkVhw[4746])],
Callback=function(zuzMA)
_G.Settings.SettingSea[(kkVhw[4747])]=zuzMA;
(getgenv()).SaveSetting();
end
});
MeleeSkillSection=r9az.SeaSettingsTab:Section({
Title=(kkVhw[4748]),
TextXAlignment=(kkVhw[4749])
});
if DYBX5(0)~=1598147304 then error(0x81e1) end
MeleeZSkillToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4750]),
Value=(((0x1+0x0)==0x1)),
Callback=function(g0Y)
_G.Settings.SettingSea[(kkVhw[4751])]=g0Y;
(getgenv()).SaveSetting();
end
});
MeleeXSkillToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4752]),
Value=((1<2)),
Callback=function(_pEA)
_G.Settings.SettingSea[(kkVhw[4753])]=_pEA;
(getgenv()).SaveSetting();
end
});
MeleeCSkillToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4754]),
Value=((0x0==0x0)),
Callback=function(_yFA)
_G.Settings.SettingSea[(kkVhw[4755])]=_yFA;
(getgenv()).SaveSetting();
end
});
if((waqrR(4024,1677,3)%31)>=0x1f)then end
MeleeVSkillToggle=r9az.SeaSettingsTab:Toggle({
Title=(kkVhw[4756]),
Value=((1<2)),
Callback=function(_itxxb)
_G.Settings.SettingSea[(kkVhw[4757])]=_itxxb;
(getgenv()).SaveSetting();
end
});
do
local bFu=31183
while bFu~=20297 do
if bFu==31183 then
DoneSkillGun=((2<1))
bFu=8796
elseif bFu==8796 then
DoneSkillSword=((0x0==0x1))
bFu=30022
elseif bFu==30022 then
DoneSkillFruit=((0x0==0x1))
bFu=22747
elseif bFu==22747 then
DoneSkillMelee=((not(0x0==0x0)))
bFu=20297
else
bFu=20297
end
end
end
;
if DYBX5(1)~=2396788249 then error(0x6278) end
spawn(function()
while wait()do
pcall(function()
if _G.SeaSkill then
if _G.Settings.SettingSea[(kkVhw[4758])]and DoneSkillFruit==((2<1))then
for RI2kK,Ou0 in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if Ou0:IsA((kkVhw[4759]))then
if Ou0 .ToolTip==(kkVhw[4760])then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(Ou0);
end
end
end
if _G.Settings.SettingSea[(kkVhw[4761])]then
(game:service((kkVhw[4762]))):SendKeyEvent((((2-1)==0x1)),(kkVhw[4763]),((not(0x0==0x0))),game);
wait();
(game:service((kkVhw[4764]))):SendKeyEvent((((0x1-0x1)==0x2)),(kkVhw[4765]),(((1+1)==0x1)),game);
end
if _G.Settings.SettingSea[(kkVhw[4766])]then
(game:service((kkVhw[4767]))):SendKeyEvent((((2-1)==0x1)),(kkVhw[4768]),(((0x1-0x1)==0x2)),game);
wait();
(game:service((kkVhw[4769]))):SendKeyEvent((((0x1-0x1)==0x2)),(kkVhw[4770]),((not(0x0==0x0))),game);
end
if _G.Settings.SettingSea[(kkVhw[4771])]then
(game:service((kkVhw[4772]))):SendKeyEvent(((not(0x1==0x0))),(kkVhw[4773]),(((1+1)==0x1)),game);
wait();
(game:service((kkVhw[4774]))):SendKeyEvent(((2<1)),(kkVhw[4775]),(((1+1)==0x1)),game);
end
if _G.Settings.SettingSea[(kkVhw[4776])]then
(game:service((kkVhw[4777]))):SendKeyEvent(((not(0x1==0x0))),(kkVhw[4778]),(((1+1)==0x1)),game);
wait();
(game:service((kkVhw[4779]))):SendKeyEvent(((0x0==0x1)),(kkVhw[4780]),((0x0==0x1)),game);
end
if _G.Settings.SettingSea[(kkVhw[4781])]then
(game:service((kkVhw[4782]))):SendKeyEvent(((0x0==0x0)),(kkVhw[4783]),(((1+1)==0x1)),game);
wait();
(game:service((kkVhw[4784]))):SendKeyEvent((((1+1)==0x1)),(kkVhw[4785]),((not(0x0==0x0))),game);
end
DoneSkillFruit=((0x0==0x0));
end
if _G.Settings.SettingSea[(kkVhw[4786])]and DoneSkillMelee==(((1+1)==0x1))then
for bnWt0,_c8r in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _c8r:IsA((kkVhw[4787]))then
if _c8r.ToolTip==(kkVhw[4788])then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_c8r);
end
end
end
if _G.Settings.SettingSea[(kkVhw[4789])]then
(game:service((kkVhw[4790]))):SendKeyEvent((((0x1+0x0)==0x1)),(kkVhw[4791]),(((1+1)==0x1)),game);
wait((0x299-0x299));
(game:service((kkVhw[4792]))):SendKeyEvent((((1+1)==0x1)),(kkVhw[4793]),((not(0x0==0x0))),game);
end
if _G.Settings.SettingSea[(kkVhw[4794])]then
(game:service((kkVhw[4795]))):SendKeyEvent((((0x1+0x0)==0x1)),(kkVhw[4796]),((not(0x0==0x0))),game);
wait((0x0-0x0));
(game:service((kkVhw[4797]))):SendKeyEvent(((2<1)),(kkVhw[4798]),((not(0x0==0x0))),game);
end
if _G.Settings.SettingSea[(kkVhw[4799])]then
(game:service((kkVhw[4800]))):SendKeyEvent(((not(0x1==0x0))),(kkVhw[4801]),(((1+1)==0x1)),game);
wait((0x0-0x0));
(game:service((kkVhw[4802]))):SendKeyEvent(((not(0x0==0x0))),(kkVhw[4803]),(((1+1)==0x1)),game);
end
if _G.Settings.SettingSea[(kkVhw[4804])]then
(game:service((kkVhw[4805]))):SendKeyEvent(((0x0==0x0)),(kkVhw[4806]),((0x0==0x1)),game);
wait((0x1a8-0x1a8));
(game:service((kkVhw[4807]))):SendKeyEvent((((0x1-0x1)==0x2)),(kkVhw[4808]),((2<1)),game);
end
DoneSkillMelee=(((0x1+0x0)==0x1));
end
if _G.Settings.SettingSea[(kkVhw[4809])]and DoneSkillSword==((not(0x0==0x0)))then
for JaC,VUs in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if VUs:IsA((kkVhw[4810]))then
if VUs.ToolTip==(kkVhw[4811])then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(VUs);
end
end
end
(game:service((kkVhw[4812]))):SendKeyEvent((((2-1)==0x1)),(kkVhw[4813]),(((0x1-0x1)==0x2)),game);
wait((0x2c9-0x2c9));
(game:service((kkVhw[4814]))):SendKeyEvent((((0x1-0x1)==0x2)),(kkVhw[4815]),((2<1)),game);
(game:service((kkVhw[4816]))):SendKeyEvent(((0x0==0x0)),(kkVhw[4817]),(((0x1-0x1)==0x2)),game);
wait((0x72-0x72));
(game:service((kkVhw[4818]))):SendKeyEvent((((0x1-0x1)==0x2)),(kkVhw[4819]),((0x0==0x1)),game);
DoneSkillSword=(((0x1+0x0)==0x1));
end
if _G.Settings.SettingSea[(kkVhw[4820])]and DoneSkillGun==((not(0x0==0x0)))then
for _kW7D,_V27q in pairs(game.Players.LocalPlayer.Backpack:GetChildren())do
if _V27q:IsA((kkVhw[4821]))then
if _V27q.ToolTip==(kkVhw[4822])then
game.Players.LocalPlayer.Character.Humanoid:EquipTool(_V27q);
end
end
end
(game:service((kkVhw[4823]))):SendKeyEvent(((0x0==0x0)),(kkVhw[4824]),((0x0==0x1)),game);
wait((0.1*1.0));
(game:service((kkVhw[4825]))):SendKeyEvent((((1+1)==0x1)),(kkVhw[4826]),((2<1)),game);
(game:service((kkVhw[4827]))):SendKeyEvent((((2-1)==0x1)),(kkVhw[4828]),((2<1)),game);
wait((0.1*2/2));
(game:service((kkVhw[4829]))):SendKeyEvent(((2<1)),(kkVhw[4830]),(((0x1-0x1)==0x2)),game);
DoneSkillGun=(((0x1+0x0)==0x1));
end
DoneSkillGun=((2<1));
DoneSkillSword=(((1+1)==0x1));
DoneSkillFruit=((0x0==0x1));
DoneSkillMelee=((not(0x0==0x0)));
end
end);
end
end);
function CheckSeaBeast()
if(game:GetService((kkVhw[4831]))):FindFirstChild((kkVhw[4832]))then
for VerHG,tNu in pairs((game:GetService((kkVhw[4833]))).SeaBeasts:GetChildren())do
if tNu:FindFirstChild((kkVhw[4834]))or tNu:FindFirstChild((kkVhw[4835]))or tNu.Humanoid.Health<(0x0-0x0)then
return((0x0==0x0));
end
end
end
if((waqrR(548,2073,2)%21)>=0x15)then end
return(((0x1-0x1)==0x2));
end
local xCU1,_yfT
do
local qemf=25023
while qemf~=24396 do
if qemf==25023 then
xCU1=getrawmetatable(game)
qemf=23504
elseif qemf==23504 then
_yfT=xCU1 .__namecall
qemf=16900
elseif qemf==16900 then
setreadonly(xCU1,((not(0x0==0x0))))
qemf=24396
else
qemf=24396
end
end
end
;
xCU1 .__namecall=newcclosure(function(...)
local KD9Pu=getnamecallmethod();
local gCst={...};
if tostring(KD9Pu)==(kkVhw[4836])then
if tostring(gCst[(0x298-0x297)])==(kkVhw[4837])then
if tostring(gCst[(0x35b-0x359)])~=(kkVhw[4838])and tostring(gCst[(0x4a-0x48)])~=(kkVhw[4839])then
if Skillaimbot then
gCst[(0x2f5-0x2f3)]=AimBotSkillPosition;
return _yfT(unpack(gCst));
end
end
end
end
return _yfT(...);
end);
if DYBX5(2)~=3888998384 then error(0x4d2a) end
spawn(function()
while wait((0.2*2/2))do
pcall(function()
if UseSkill then
for _NUy,_GMf in pairs((game:GetService((kkVhw[4840]))).Enemies:GetChildren())do
if _GMf.Name==MonFarm and _GMf:FindFirstChild((kkVhw[4841]))and _GMf:FindFirstChild((kkVhw[4842]))and
_GMf.Humanoid.Health<=_GMf.Humanoid.MaxHealth*_G.Settings.Setting[(kkVhw[4843])]/(0x3bd-0x359)then
if _G.Settings.Setting[(kkVhw[4844])]then
(game:service((kkVhw[4845]))):SendKeyEvent(((1<2)),(kkVhw[4846]),(((0x1-0x1)==0x2)),game);
(game:service((kkVhw[4847]))):SendKeyEvent((((0x1-0x1)==0x2)),(kkVhw[4848]),(((1+1)==0x1)),game);
end
if _G.Settings.Setting[(kkVhw[4849])]then
(game:service((kkVhw[4850]))):SendKeyEvent((((0x1+0x0)==0x1)),(kkVhw[4851]),(((1+1)==0x1)),game);
(game:service((kkVhw[4852]))):SendKeyEvent(((not(0x0==0x0))),(kkVhw[4853]),((not(0x0==0x0))),game);
end
if _G.Settings.Setting[(kkVhw[4854])]then
(game:service((kkVhw[4855]))):SendKeyEvent(((not(0x1==0x0))),(kkVhw[4856]),(((1+1)==0x1)),game);
(game:service((kkVhw[4857]))):SendKeyEvent((((0x1-0x1)==0x2)),(kkVhw[4858]),((2<1)),game);
end
if _G.Settings.Setting[(kkVhw[4859])]then
(game:service((kkVhw[4860]))):SendKeyEvent(((not(0x1==0x0))),(kkVhw[4861]),((0x0==0x1)),game);
(game:service((kkVhw[4862]))):SendKeyEvent(((not(0x0==0x0))),(kkVhw[4863]),((not(0x0==0x0))),game);
end
if _G.Settings.Setting[(kkVhw[4864])]then
(game:service((kkVhw[4865]))):SendKeyEvent(((0x0==0x0)),(kkVhw[4866]),(((1+1)==0x1)),game);
(game:service((kkVhw[4867]))):SendKeyEvent(((not(0x0==0x0))),(kkVhw[4868]),((0x0==0x1)),game);
end
end
end
end
end);
end
end);
if((waqrR(1770,1623,2)%39)>=0x27)then end
spawn(function()
while wait()do
pcall(function()
if UseGunSkill then
for _UX0iW,_dxr9j in pairs((game:GetService((kkVhw[4869]))).Enemies:GetChildren())do
if _dxr9j.Name==MonFarm and _dxr9j:FindFirstChild((kkVhw[4870]))and _dxr9j:FindFirstChild((kkVhw[4871]))and
_dxr9j.Humanoid.Health<=_dxr9j.Humanoid.MaxHealth*_G.Settings.Setting[(kkVhw[4872])]/(0x2c*0x2+0xc)then
if _G.Settings.Setting[(kkVhw[4873])]then
(game:service((kkVhw[4874]))):SendKeyEvent((((2-1)==0x1)),(kkVhw[4875]),((2<1)),game);
wait((0.5*1.0));
(game:service((kkVhw[4876]))):SendKeyEvent(((2<1)),(kkVhw[4877]),((not(0x0==0x0))),game);
end
if _G.Settings.Setting[(kkVhw[4878])]then
(game:service((kkVhw[4879]))):SendKeyEvent(((0x0==0x0)),(kkVhw[4880]),(((1+1)==0x1)),game);
wait((0.5+0x0));
(game:service((kkVhw[4881]))):SendKeyEvent((((0x1-0x1)==0x2)),(kkVhw[4882]),((2<1)),game);
end
end
end
end
end);
end
end);
LocalPlayerSection=r9az.LocalPlayerTab:Section({
Title=(kkVhw[4883]),
TextXAlignment=(kkVhw[4884])
});
AutoActiveRaceV3Toggle=r9az.LocalPlayerTab:Toggle({
Title=(kkVhw[4885]),
Desc=(kkVhw[4886]),
Value=_G.Settings.LocalPlayer[(kkVhw[4887])],
Callback=function(_mb5)
_G.Settings.LocalPlayer[(kkVhw[4888])]=_mb5;
(getgenv()).SaveSetting();
end
});
if(((waqrR(3053,515,3)%58)==0xc))then end
AutoActiveRaceV4Toggle=r9az.LocalPlayerTab:Toggle({
Title=(kkVhw[4889]),
Desc=(kkVhw[4890]),
Value=_G.Settings.LocalPlayer[(kkVhw[4891])],
Callback=function(l03)
_G.Settings.LocalPlayer[(kkVhw[4892])]=l03;
(getgenv()).SaveSetting();
end
});
if DYBX5(3)~=4255686991 then error(0xa829) end
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.LocalPlayer[(kkVhw[4893])]then
if tonumber(((game:GetService((kkVhw[4894]))).LocalPlayer.Character:WaitForChild((kkVhw[4895]))).Value)==(0x379-0x378)then
if(game:GetService((kkVhw[4896]))).LocalPlayer.Character.RaceTransformed.Value==(((0x1-0x1)==0x2))then
(game:GetService((kkVhw[4897]))):SendKeyEvent(((1<2)),(kkVhw[4898]),((not(0x0==0x0))),game);
wait((0.1*1.0));
(game:GetService((kkVhw[4899]))):SendKeyEvent(((2<1)),(kkVhw[4900]),(((1+1)==0x1)),game);
end
end
end
end
end);
if(((waqrR(1993,2280,1)%82)==0x7))then end
spawn(function()
pcall(function()
while wait((0x17b-0x17a))do
if _G.Settings.LocalPlayer[(kkVhw[4901])]then
(game:GetService((kkVhw[4902]))).Remotes.CommE:FireServer((kkVhw[4903]));
end
end
end);
end);
WalkOnWaterToggle=r9az.LocalPlayerTab:Toggle({
Title=(kkVhw[4904]),
Desc=(kkVhw[4905]),
Value=_G.Settings.LocalPlayer[(kkVhw[4906])],
Callback=function(lnhIB)
_G.Settings.LocalPlayer[(kkVhw[4907])]=lnhIB;
(getgenv()).SaveSetting();
end
});
spawn(function()
while task.wait((0.2+0x0))do
pcall(function()
if _G.Settings.LocalPlayer[(kkVhw[4908])]then
(game:GetService((kkVhw[4909]))).Map[(kkVhw[4910])].Size=Vector3 .new(((1000+0x7d)-0x7d),((112+0xe7)-0xe7),(0x55f0//0x16));
else
(game:GetService((kkVhw[4911]))).Map[(kkVhw[4912])].Size=Vector3 .new((0x472-0x8a),(0x1e2-0x192),(0x735-0x34d));
end
end);
end
end);
if DYBX5(0)~=1598147304 then error(0xfd19) end
NoClipPlayerToggle=r9az.LocalPlayerTab:Toggle({
Title=(kkVhw[4913]),
Desc=(kkVhw[4914]),
Value=_G.Settings.LocalPlayer[(kkVhw[4915])],
Callback=function(tFIs)
_G.Settings.LocalPlayer[(kkVhw[4916])]=tFIs;
(getgenv()).SaveSetting();
end
});
FruitSection=r9az.FruitTab:Section({
Title=(kkVhw[4917]),
TextXAlignment=(kkVhw[4918])
});
if DYBX5(1)~=2396788249 then error(0x47d9) end
AutoRandomFruitToggle=r9az.FruitTab:Toggle({
Title=(kkVhw[4919]),
Value=_G.Settings.Fruit[(kkVhw[4920])],
Callback=function(s95T2)
_G.Settings.Fruit[(kkVhw[4921])]=s95T2;
end
});
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if _G.Settings.Fruit[(kkVhw[4922])]then
(game:GetService((kkVhw[4923]))).Remotes.CommF_:InvokeServer((kkVhw[4924]),(kkVhw[4925]));
end
end
end);
end);
local NlNr={
Common={(kkVhw[4926]),(kkVhw[4927]),(kkVhw[4928]),(kkVhw[4929]),(kkVhw[4930]),(kkVhw[4931]),(kkVhw[4932])},
Uncommon={(kkVhw[4933]),(kkVhw[4934]),(kkVhw[4935]),(kkVhw[4936]),(kkVhw[4937]),(kkVhw[4938])},
Rare={(kkVhw[4939]),(kkVhw[4940]),(kkVhw[4941]),(kkVhw[4942]),(kkVhw[4943])},
Legendary={(kkVhw[4944]),(kkVhw[4945]),(kkVhw[4946]),(kkVhw[4947]),(kkVhw[4948]),(kkVhw[4949]),
(kkVhw[4950]),(kkVhw[4951]),(kkVhw[4952]),(kkVhw[4953])},
Mythical={(kkVhw[4954]),(kkVhw[4955]),(kkVhw[4956]),(kkVhw[4957]),(kkVhw[4958]),(kkVhw[4959]),
(kkVhw[4960]),(kkVhw[4961]),(kkVhw[4962]),(kkVhw[4963]),(kkVhw[4964]),(kkVhw[4965]),
(kkVhw[4966])}
};
local _GvvIq={(kkVhw[4967]),(kkVhw[4968]),(kkVhw[4969]),(kkVhw[4970]),
(kkVhw[4971])};
if(((waqrR(997,466,2)%79)==0x2d))then end
StoreRarityFruitDropdown=r9az.FruitTab:Dropdown({
Title=(kkVhw[4972]),
Values=_GvvIq,
Value=_G.Settings.Fruit[(kkVhw[4973])],
Callback=function(Nuvi)
_G.Settings.Fruit[(kkVhw[4974])]=Nuvi;
(getgenv()).SaveSetting();
end
});
function CheckFruits()
if(((waqrR(1890,2581,6)%95)==0x15))then end
for _G3Y,ZrrPo in pairs(NlNr)do
if _G.Settings.Fruit[(kkVhw[4975])]==(kkVhw[4976])then
if _G3Y==(kkVhw[4977])or _G3Y==(kkVhw[4978])or _G3Y==(kkVhw[4979])or _G3Y==(kkVhw[4980])or _G3Y==(kkVhw[4981])then
for b6qn,LI3vX in ipairs(ZrrPo)do
table.insert(ResultStoreFruits,LI3vX);
end
end
elseif _G.Settings.Fruit[(kkVhw[4982])]==(kkVhw[4983])then
if _G3Y==(kkVhw[4984])or _G3Y==(kkVhw[4985])or _G3Y==(kkVhw[4986])or _G3Y==(kkVhw[4987])then
for _in3Hi,tMvNx in ipairs(ZrrPo)do
table.insert(ResultStoreFruits,tMvNx);
end
end
elseif _G.Settings.Fruit[(kkVhw[4988])]==(kkVhw[4989])then
if _G3Y==(kkVhw[4990])or _G3Y==(kkVhw[4991])or _G3Y==(kkVhw[4992])then
for YtSk,SGb in ipairs(ZrrPo)do
table.insert(ResultStoreFruits,SGb);
end
end
elseif _G.Settings.Fruit[(kkVhw[4993])]==(kkVhw[4994])then
if _G3Y==(kkVhw[4995])or _G3Y==(kkVhw[4996])then
for mnjVe,CM6 in ipairs(ZrrPo)do
table.insert(ResultStoreFruits,CM6);
end
end
elseif _G.Settings.Fruit[(kkVhw[4997])]==(kkVhw[4998])then
if _G3Y==(kkVhw[4999])then
for DXko,KiH in ipairs(ZrrPo)do
table.insert(ResultStoreFruits,KiH);
end
end
end
end
end
AutoStoreFruitToggle=r9az.FruitTab:Toggle({
Title=(kkVhw[5000]),
Value=_G.Settings.Fruit[(kkVhw[5001])],
Callback=function(_uaqI)
_G.Settings.Fruit[(kkVhw[5002])]=_uaqI;
(getgenv()).SaveSetting();
end
});
if DYBX5(2)~=3888998384 then error(0xbf66) end
spawn(function()
while wait((0.2+0x0))do
pcall(function()
if _G.Settings.Fruit[(kkVhw[5003])]then
for Fh6S,vVD in pairs((game:GetService((kkVhw[5004]))).LocalPlayer.Backpack:GetChildren())do
if string.find(vVD.Name,(kkVhw[5005]))then
ResultStoreFruits={};
CheckFruits();
for E61,QKL in pairs(ResultStoreFruits)do
if vVD.Name==QKL then
local hFXu9=vVD.Name;
local fyX35=string.gsub(vVD.Name,(kkVhw[5006]),"");
if(game:GetService((kkVhw[5007]))).LocalPlayer.Backpack:FindFirstChild(hFXu9)then
(game:GetService((kkVhw[5008]))).Remotes.CommF_:InvokeServer((kkVhw[5009]),
fyX35 ..(kkVhw[5010])..fyX35,
(game:GetService((kkVhw[5011]))).LocalPlayer.Backpack:FindFirstChild(hFXu9));
end
end
end
end
end
end
end);
end
end);
FruitNotification=r9az.FruitTab:Toggle({
Title=(kkVhw[5012]),
Value=_G.Settings.Fruit[(kkVhw[5013])],
Callback=function(_EqL)
_G.Settings.Fruit[(kkVhw[5014])]=value;
(getgenv()).SaveSetting();
end
});
spawn(function()
while wait((0x4c-0x4a))do
if _G.Settings.Fruit[(kkVhw[5015])]then
for PHE,_DUIqc in pairs(game.Workspace:GetChildren())do
if string.find(_DUIqc.Name,(kkVhw[5016]))then
_HSRws:Notify({
Title=(kkVhw[5017]),
Content=_DUIqc.Name,
Icon=(kkVhw[5018]),
Duration=(0xc-0x9)
});
end
end
end
end
end);
if((waqrR(470,223,2)%61)>=0x3d)then end
TeleportToFruitToggle=r9az.FruitTab:Toggle({
Title=(kkVhw[5019]),
Value=_G.Settings.Fruit[(kkVhw[5020])],
Callback=function(siYd)
_G.Settings.Fruit[(kkVhw[5021])]=siYd;
(getgenv()).SaveSetting();
end
});
if((waqrR(91,392,1)%57)>=0x39)then end
spawn(function()
while wait((0.2*2/2))do
if _G.Settings.Fruit[(kkVhw[5022])]then
for rBJEX,JCxg in pairs(game.Workspace:GetChildren())do
if string.find(JCxg.Name,(kkVhw[5023]))then
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=JCxg.Handle.CFrame;
end
end
end
end
end);
if DYBX5(3)~=4255686991 then error(0x82b4) end
TweenToFruitToggle=r9az.FruitTab:Toggle({
Title=(kkVhw[5024]),
Value=_G.Settings.Fruit[(kkVhw[5025])],
Callback=function(WCiA)
_G.Settings.Fruit[(kkVhw[5026])]=WCiA;
(getgenv()).SaveSetting();
end
});
if(((waqrR(4021,182,5)%55)==0x0))then end
spawn(function()
while wait((0.2*1.0))do
if _G.Settings.Fruit[(kkVhw[5027])]then
for MKPzz,Spbq in pairs(game.Workspace:GetChildren())do
if string.find(Spbq.Name,(kkVhw[5028]))then
TweenPlayer(Spbq.Handle.CFrame);
end
end
end
end
end);
GrabFruitButton=r9az.FruitTab:Button({
Title=(kkVhw[5029]),
Callback=function()
for _DXuw0,kGwp in pairs(game.Workspace:GetChildren())do
if kGwp:IsA((kkVhw[5030]))then
kGwp.Handle.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame;
end
end
end
});
if DYBX5(0)~=1598147304 then error(0xb443) end
VisualSection=r9az.FruitTab:Section({
Title=(kkVhw[5031]),
TextXAlignment=(kkVhw[5032])
});
if DYBX5(1)~=2396788249 then error(0x105c) end
function rainFruit()
if((waqrR(3757,1778,3)%95)>=0x5f)then end
for lEX,c67 in pairs((game:GetObjects((kkVhw[5033])))[(0x1e-0x1d)]:GetChildren())do
c67 .Parent=game.Workspace.Map;
if(((waqrR(3210,1013,3)%29)==0x8))then end
c67:MoveTo(game.Players.LocalPlayer.Character.PrimaryPart.Position+
Vector3 .new(math.random((-(0x2*0x2+0x2e)),(0x17f-0x14d)),(0x6a4-0x640),math.random((-(0x14*0x2+0xa)),(0x25a-0x228))));
if((waqrR(2090,1784,4)%61)>=0x3d)then end
if c67 .Fruit:FindFirstChild((kkVhw[5034]))then
((c67 .Fruit:FindFirstChild((kkVhw[5035]))):LoadAnimation(c67 .Fruit:FindFirstChild((kkVhw[5036])))):Play();
end
if(((waqrR(1567,1047,3)%69)==0x1e))then end
c67 .Handle.Touched:Connect(function(_d8v)
if _d8v.Parent==game.Players.LocalPlayer.Character then
c67 .Parent=game.Players.LocalPlayer.Backpack;
game.Players.LocalPlayer.Character.Humanoid:EquipTool(c67);
end
end);
end
end
RainFruitButton=r9az.FruitTab:Button({
Title=(kkVhw[5037]),
Callback=function()
rainFruit();
end
});
if DYBX5(2)~=3888998384 then error(0x718a) end
MiscSection=r9az.MiscTab:Section({
Title=(kkVhw[5038]),
TextXAlignment=(kkVhw[5039])
});
JoinPiratesTeamButton=r9az.MiscTab:Button({
Title=(kkVhw[5040]),
Callback=function()
(game:GetService((kkVhw[5041]))).Remotes.CommF_:InvokeServer((kkVhw[5042]),(kkVhw[5043]));
end
});
if DYBX5(3)~=4255686991 then error(0x5ae0) end
JoinMarinesTeamButton=r9az.MiscTab:Button({
Title=(kkVhw[5044]),
Callback=function()
(game:GetService((kkVhw[5045]))).Remotes.CommF_:InvokeServer((kkVhw[5046]),(kkVhw[5047]));
end
});
CodeSection=r9az.MiscTab:Section({
Title=(kkVhw[5048]),
TextXAlignment=(kkVhw[5049])
});
if DYBX5(0)~=1598147304 then error(0x26e7) end
local dXPz={(kkVhw[5050]),(kkVhw[5051]),(kkVhw[5052]),(kkVhw[5053]),(kkVhw[5054]),(kkVhw[5055]),
(kkVhw[5056]),(kkVhw[5057]),(kkVhw[5058]),(kkVhw[5059]),(kkVhw[5060]),(kkVhw[5061]),(kkVhw[5062]),(kkVhw[5063]),
(kkVhw[5064]),(kkVhw[5065]),(kkVhw[5066]),(kkVhw[5067]),(kkVhw[5068]),
(kkVhw[5069]),(kkVhw[5070]),(kkVhw[5071]),(kkVhw[5072]),(kkVhw[5073])};
function redeemCode(_wlB)
(game:GetService((kkVhw[5074]))).Remotes.Redeem:InvokeServer(_wlB);
end
if DYBX5(1)~=2396788249 then error(0x9a59) end
local CFii=r9az.MiscTab:Button({
Title=(kkVhw[5075]),
Callback=function()
for N3I,efl3m in pairs(dXPz)do
redeemCode(efl3m);
end
end
});
if((waqrR(1973,1509,6)%66)>=0x42)then end
GraphicMiscSection=r9az.MiscTab:Section({
Title=(kkVhw[5076]),
TextXAlignment=(kkVhw[5077])
});
if(((waqrR(1145,3027,3)%23)==0xe))then end
function boostFps()
if(((waqrR(2041,32,6)%45)==0x20))then end
local ZT6=((not(0x1==0x0)));
local _GKj=game;
local s9C=_GKj.Workspace;
local zMQU=_GKj.Lighting;
local _MC8Qj=s9C.Terrain;
(settings()).Rendering.QualityLevel=(kkVhw[5078]);
for _CRNV,_xgeG in pairs(_GKj:GetDescendants())do
if _xgeG:IsA((kkVhw[5079]))or _xgeG:IsA((kkVhw[5080]))or _xgeG:IsA((kkVhw[5081]))or _xgeG:IsA((kkVhw[5082]))then
_xgeG.Material=(kkVhw[5083]);
_xgeG.Reflectance=(0x296-0x296);
elseif _xgeG:IsA((kkVhw[5084]))or _xgeG:IsA((kkVhw[5085]))and ZT6 then
_xgeG.Transparency=(0x12-0x11);
elseif _xgeG:IsA((kkVhw[5086]))or _xgeG:IsA((kkVhw[5087]))then
_xgeG.Lifetime=NumberRange.new((0x1f-0x1f));
elseif _xgeG:IsA((kkVhw[5088]))then
_xgeG.BlastPressure=(0x172-0x171);
if DYBX5(2)~=3888998384 then error(0xed40) end
_xgeG.BlastRadius=((1+0x313)-0x313);
elseif _xgeG:IsA((kkVhw[5089]))or _xgeG:IsA((kkVhw[5090]))or _xgeG:IsA((kkVhw[5091]))then
_xgeG.Enabled=((0x0==0x1));
end
end
end
FpsBoostButton=r9az.MiscTab:Button({
Title=(kkVhw[5092]),
Callback=function()
boostFps();
end
});
if DYBX5(3)~=4255686991 then error(0x5745) end
RemoveFogButton=r9az.MiscTab:Button({
Title=(kkVhw[5093]),
Callback=function()
(game:GetService((kkVhw[5094]))).LightingLayers:Destroy();
(game:GetService((kkVhw[5095]))).Sky:Destroy();
game.Lighting.FogEnd=(0x218711a000//0x10);
end
});
RemoveLavaButton=r9az.MiscTab:Button({
Title=(kkVhw[5096]),
Callback=function()
for _cZhHe,AkG in pairs(game.Workspace:GetDescendants())do
if AkG.Name==(kkVhw[5097])then
AkG:Destroy();
end
end
for _ft6UV,mLkDM in pairs(game.ReplicatedStorage:GetDescendants())do
if mLkDM.Name==(kkVhw[5098])then
mLkDM:Destroy();
end
end
end
});
if DYBX5(0)~=1598147304 then error(0xef0f) end
ServerTabSection=r9az.ServerTab:Section({
Title=(kkVhw[5099]),
TextXAlignment=(kkVhw[5100])
});
if DYBX5(1)~=2396788249 then error(0xd2d5) end
RejoinServerButton=r9az.ServerTab:Button({
Title=(kkVhw[5101]),
Callback=function()
(game:GetService((kkVhw[5102]))):Teleport(game.PlaceId);
end
});
if DYBX5(2)~=3888998384 then error(0x43ee) end
ServerHopButton=r9az.ServerTab:Button({
Title=(kkVhw[5103]),
Callback=function()
local sf8=(_n5I(game:HttpGet(
(kkVhw[5104]))))();
sf8:Teleport(game.PlaceId);
end
});
if(((waqrR(84,3065,6)%35)==0x5))then end
JobIdParagraph=r9az.ServerTab:Paragraph({
Title=(kkVhw[5105]),
Desc=game.JobId,
Buttons={{
Title=(kkVhw[5106]),
Callback=function()
setclipboard(game.JobId);
end
}}
});
EnterJobIdInput=r9az.ServerTab:Input({
Title=(kkVhw[5107]),
Callback=function(_iYl)
_G.JobId=_iYl;
end
});
JoinJobIdButton=r9az.ServerTab:Button({
Title=(kkVhw[5108]),
Callback=function()
(game:GetService((kkVhw[5109]))):TeleportToPlaceInstance(game.PlaceId,_G.JobId);
end
});
if DYBX5(3)~=4255686991 then error(0x4b5f) end
StatusServerSection=r9az.ServerTab:Section({
Title=(kkVhw[5110]),
TextXAlignment=(kkVhw[5111])
});
MoonServerParagraph=r9az.ServerTab:Paragraph({
Title=(kkVhw[5112]),
Desc=(kkVhw[5113])
});
KitsuneStatusParagraph=r9az.ServerTab:Paragraph({
Title=(kkVhw[5114]),
Desc=(kkVhw[5115])
});
FrozenStatusParagraph=r9az.ServerTab:Paragraph({
Title=(kkVhw[5116]),
Desc=(kkVhw[5117])
});
MirageStatusParagraph=r9az.ServerTab:Paragraph({
Title=(kkVhw[5118]),
Desc=(kkVhw[5119])
});
HakiDealerStatusParagraph=r9az.ServerTab:Paragraph({
Title=(kkVhw[5120]),
Desc=(kkVhw[5121])
});
PrehistoricStatusParagraph=r9az.ServerTab:Paragraph({
Title=(kkVhw[5122]),
Desc=(kkVhw[5123])
});
if(((waqrR(2145,859,4)%13)==0x9))then end
spawn(function()
while task.wait()do
pcall(function()
if(game:GetService((kkVhw[5124]))).Sky.MoonTextureId==(kkVhw[5125])then
MoonServerParagraph:SetDesc((kkVhw[5126]));
elseif(game:GetService((kkVhw[5127]))).Sky.MoonTextureId==(kkVhw[5128])then
MoonServerParagraph:SetDesc((kkVhw[5129]));
elseif(game:GetService((kkVhw[5130]))).Sky.MoonTextureId==(kkVhw[5131])then
MoonServerParagraph:SetDesc((kkVhw[5132]));
elseif(game:GetService((kkVhw[5133]))).Sky.MoonTextureId==(kkVhw[5134])then
MoonServerParagraph:SetDesc((kkVhw[5135]));
elseif(game:GetService((kkVhw[5136]))).Sky.MoonTextureId==(kkVhw[5137])then
MoonServerParagraph:SetDesc((kkVhw[5138]));
else
MoonServerParagraph:SetDesc((kkVhw[5139]));
end
end);
end
end);
spawn(function()
pcall(function()
while wait((0.2*1.0))do
if World3 then
if game.Workspace._WorldOrigin.Locations:FindFirstChild((kkVhw[5140]))then
KitsuneStatusParagraph:SetDesc((kkVhw[5141]));
else
KitsuneStatusParagraph:SetDesc((kkVhw[5142]));
end
else
KitsuneStatusParagraph:SetDesc((kkVhw[5143]));
end
end
end);
end);
if((waqrR(2256,235,4)%64)>=0x40)then end
spawn(function()
pcall(function()
while wait((0.2*2/2))do
if World3 then
if game.Workspace._WorldOrigin.Locations:FindFirstChild((kkVhw[5144]))then
PrehistoricStatusParagraph:SetDesc((kkVhw[5145]));
else
PrehistoricStatusParagraph:SetDesc((kkVhw[5146]));
end
else
PrehistoricStatusParagraph:SetDesc((kkVhw[5147]));
end
end
end);
end);
if((waqrR(2737,1851,6)%48)>=0x30)then end
spawn(function()
pcall(function()
while wait((0.2*2/2))do
if game.Workspace._WorldOrigin.Locations:FindFirstChild((kkVhw[5148]))then
FrozenStatusParagraph:SetDesc((kkVhw[5149]));
else
FrozenStatusParagraph:SetDesc((kkVhw[5150]));
end
end
end);
end);
if DYBX5(0)~=1598147304 then error(0xbc29) end
spawn(function()
pcall(function()
while wait((0.2*2/2))do
if World2 or World3 then
if game.Workspace._WorldOrigin.Locations:FindFirstChild((kkVhw[5151]))then
MirageStatusParagraph:SetDesc((kkVhw[5152]));
else
MirageStatusParagraph:SetDesc((kkVhw[5153]));
end
else
MirageStatusParagraph:SetDesc((kkVhw[5154]));
end
end
end);
end);
spawn(function()
while wait((0.2+0x0))do
pcall(function()
local _sxON=
(((game:GetService((kkVhw[5155]))):WaitForChild((kkVhw[5156]))):WaitForChild((kkVhw[5157]))):InvokeServer(
(kkVhw[5158]),(kkVhw[5159]));
if _sxON then
HakiDealerStatusParagraph:SetDesc((kkVhw[5160]));
else
HakiDealerStatusParagraph:SetDesc((kkVhw[5161]));
end
end);
end
end);
local woiRY,_dfsS,_c8KBa,lgq,lN5
do
local _QFGUl=31739
while _QFGUl~=32255 do
if _QFGUl==31739 then
woiRY=game:GetService((kkVhw[5162]))
_QFGUl=8855
elseif _QFGUl==8855 then
_dfsS=game:GetService((kkVhw[5163]))
_QFGUl=17650
elseif _QFGUl==17650 then
_c8KBa=game:GetService((kkVhw[5164]))
_QFGUl=11252
elseif _QFGUl==11252 then
lgq=woiRY.LocalPlayer
_QFGUl=31390
elseif _QFGUl==31390 then
lN5=Instance.new((kkVhw[5165]))
_QFGUl=15207
elseif _QFGUl==15207 then
lN5 .Name=(kkVhw[5166])
_QFGUl=22921
elseif _QFGUl==22921 then
lN5 .Parent=game.CoreGui
_QFGUl=32255
else
_QFGUl=32255
end
end
end
if DYBX5(1)~=2396788249 then error(0x438f) end
local function MTgH4(bqr)
if(((waqrR(1658,1589,6)%55)==0x1))then end
local _oPx=Instance.new((kkVhw[5167]))
if(((waqrR(92,1550,1)%73)==0x23))then end
_oPx.Name=bqr.Name
_oPx.FillColor=Color3 .fromRGB((0x42*0x2+0x7b),(0x10e-0xf),(0x3f3-0x2f4))
if(((waqrR(2239,1369,4)%56)==0x27))then end
_oPx.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
if(((waqrR(1791,1874,2)%68)==0x0))then end
_oPx.FillTransparency=(0.7+0x0)
if DYBX5(2)~=3888998384 then error(0x439b) end
_oPx.OutlineColor=Color3 .fromRGB((0x7d*0x2+0x5),(0x311-0x212),(0x25da//0x26))
_oPx.Parent=lN5
if DYBX5(3)~=4255686991 then error(0x71ff) end
if bqr.Character then
_oPx.Adornee=bqr.Character
end
bqr.CharacterAdded:Connect(function(R1Qu)
_oPx.Adornee=R1Qu
end)
end
MTgH4(lgq)
_c8KBa.WindowFocused:Connect(function()
_dfsS:Set3dRenderingEnabled(((not(0x1==0x0))))
end)
_c8KBa.WindowFocusReleased:Connect(function()
_dfsS:Set3dRenderingEnabled((((0x1-0x1)==0x2)))
end)
local woiRY
do
local _WQu,R4m2,C0OBF,vHHHC,o62lV,ApA,jkdd
local IGKTc=30860
while IGKTc~=31275 do
if IGKTc==30860 then
woiRY=game:GetService((kkVhw[5168]))
IGKTc=26211
elseif IGKTc==26211 then
_WQu=game:GetService((kkVhw[5169]))
IGKTc=10914
elseif IGKTc==10914 then
R4m2=game:GetService((kkVhw[5170]))
IGKTc=26784
elseif IGKTc==26784 then
C0OBF=woiRY.LocalPlayer
IGKTc=21535
elseif IGKTc==21535 then
vHHHC=game:GetService((kkVhw[5171])):GetClientId()
IGKTc=24566
elseif IGKTc==24566 then
o62lV=identifyexecutor()
IGKTc=16142
elseif IGKTc==16142 then
ApA=game.PlaceId
IGKTc=28210
elseif IGKTc==28210 then
jkdd=game.JobId
IGKTc=31275
else
IGKTc=31275
end
end
end
_G.FastAttack=((0x0==0x0))
if DYBX5(0)~=1598147304 then error(0x797c) end
if _G.FastAttack then
local _ENV=(getgenv or getrenv or getfenv)()
if DYBX5(1)~=2396788249 then error(0x6b66) end
local function v2YG3(LSc2,uuLI)
local dwfn,kNLIQ=pcall(function()
return LSc2:WaitForChild(uuLI)
end)
if not dwfn or not kNLIQ then
warn((kkVhw[5172])..uuLI)
end
if DYBX5(2)~=3888998384 then error(0x57cd) end
return kNLIQ
end
local function fzN92(_o2Ei,...)
if(((waqrR(2042,983,5)%65)==0x40))then end
local kVDW7=_o2Ei
if((waqrR(2761,3453,6)%78)>=0x4e)then end
for BRB,_yq6XK in{...}do
kVDW7=kVDW7:FindFirstChild(_yq6XK)or v2YG3(kVDW7,_yq6XK)
if(((waqrR(796,711,2)%31)==0x8))then end
if not kVDW7 then
break
end
end
return kVDW7
end
local _Tp5N=game:GetService((kkVhw[5173]))
local _lYDH=game:GetService((kkVhw[5174]))
if DYBX5(3)~=4255686991 then error(0x25c6) end
local Unr84=game:GetService((kkVhw[5175]))
if((waqrR(2892,445,2)%79)>=0x4f)then end
local kwB62=game:GetService((kkVhw[5176]))
if((waqrR(1454,805,6)%52)>=0x34)then end
local sSM=game:GetService((kkVhw[5177]))
local Gal=game:GetService((kkVhw[5178]))
local iBgH=Gal.LocalPlayer
if(((waqrR(3296,2798,1)%63)==0x25))then end
if not iBgH then
warn((kkVhw[5179]))
return
end
local _Pji=v2YG3(Unr84,(kkVhw[5180]))
if(((waqrR(2793,3581,4)%44)==0x4))then end
if not _Pji then
return
end
local VcC=v2YG3(_Pji,(kkVhw[5181]))
local Kh8=v2YG3(_Pji,(kkVhw[5182]))
local kqQf8=v2YG3(_Pji,(kkVhw[5183]))
local _ILmm=v2YG3(workspace,(kkVhw[5184]))
if DYBX5(0)~=1598147304 then error(0x2dfd) end
local WYF=v2YG3(workspace,(kkVhw[5185]))
local _GVr67=v2YG3(workspace,(kkVhw[5186]))
local kA26k=v2YG3(workspace,(kkVhw[5187]))
local tTAy=v2YG3(workspace,(kkVhw[5188]))
if(((waqrR(2406,1960,3)%96)==0x37))then end
local fzr=v2YG3(WYF,(kkVhw[5189]))
local Ifb=v2YG3(WYF,(kkVhw[5190]))
local BDR=sSM.RenderStepped
local A4CZI=sSM.Heartbeat
if DYBX5(1)~=2396788249 then error(0x3498) end
local hhK6y=sSM.Stepped
local n27=v2YG3(Unr84,(kkVhw[5191]))
if(((waqrR(2036,2250,4)%33)==0x6))then end
local dlqB=v2YG3(n27,(kkVhw[5192]))
local oq4Q=sethiddenproperty or function(...)
return...
end
local _Scb=setupvalue or(debug and debug.setupvalue)
if((waqrR(2005,3289,3)%63)>=0x3f)then end
local jPF=getupvalue or(debug and debug.getupvalue)
local iCX9={
AutoClick=((0x0==0x0)),
ClickDelay=(0xb3-0xb3)
}
if((waqrR(93,3052,3)%46)>=0x2e)then end
local _ll51={}
if(((waqrR(1331,1873,5)%44)==0x1d))then end
_ll51 .FastAttack=(function()
if _ENV.rz_FastAttack then
return _ENV.rz_FastAttack
end
local XerCe={
Distance=(0x3*0x2+0x5e),
attackMobs=((1<2)),
attackPlayers=((1<2)),
Equipped=nil
}
local Ghn=v2YG3(dlqB,(kkVhw[5193]))
local tu0z=v2YG3(dlqB,(kkVhw[5194]))
local function _X8Eg(K6V)
return K6V and K6V:FindFirstChild((kkVhw[5195]))and K6V.Humanoid.Health>(0x1ee-0x1ee)
end
local function TXaq(gIUAv,_BYQWZ)
local GAW=nil
for qOL,lqB in _BYQWZ:GetChildren()do
local _afCdu=lqB:FindFirstChild((kkVhw[5196]))
if _afCdu and _X8Eg(lqB)and iBgH:DistanceFromCharacter(_afCdu.Position)<XerCe.Distance then
if lqB~=iBgH.Character then
table.insert(gIUAv,{lqB,_afCdu})
GAW=_afCdu
end
end
end
return GAW
end
function XerCe:Attack(V1sh,DEa)
if not V1sh or#DEa==(0x0-0x0)then
return
end
Ghn:FireServer(iCX9 .ClickDelay or(0xfe-0xfe))
tu0z:FireServer(V1sh,DEa)
end
function XerCe:AttackNearest()
local _fvdj={}
local _iioX=TXaq(_fvdj,kA26k)
local wgpw=TXaq(_fvdj,_GVr67)
local AX6ta=iBgH.Character
if not AX6ta then
return
end
local Odq=AX6ta:FindFirstChildOfClass((kkVhw[5197]))
if Odq and Odq:FindFirstChild((kkVhw[5198]))then
for _yZ7I,_rFz in ipairs(_fvdj)do
local _LxXaD=_rFz[(0x6f-0x6e)]
local McIv=(_LxXaD.HumanoidRootPart.Position-AX6ta:GetPivot().Position).Unit
pcall(function()
Odq.LeftClickRemote:FireServer(McIv,(0x7-0x6))
end)
end
elseif#_fvdj>(0x1a8-0x1a8)then
self:Attack(_iioX or wgpw,_fvdj)
else
task.wait((0x1ef-0x1ef))
end
end
function XerCe:BladeHits()
local pUa=_X8Eg(iBgH.Character)and iBgH.Character:FindFirstChildOfClass((kkVhw[5199]))
if pUa and pUa.ToolTip~=(kkVhw[5200])then
self:AttackNearest()
else
task.wait((0x165-0x165))
end
end
task.spawn(function()
while task.wait(iCX9 .ClickDelay)do
if iCX9 .AutoClick then
XerCe:BladeHits()
end
end
end)
_ENV.rz_FastAttack=XerCe
return XerCe
end)()
end
local _YLb,VpNi
for DMb,_T2fh in next,({game.ReplicatedStorage.Util,game.ReplicatedStorage.Common,game.ReplicatedStorage.Remotes,
game.ReplicatedStorage.Assets,game.ReplicatedStorage.FX})do
for _Brhaj,vhW in next,_T2fh:GetChildren()do
if vhW:IsA((kkVhw[5201]))and vhW:GetAttribute((kkVhw[5202]))then
_YLb,VpNi=vhW,vhW:GetAttribute((kkVhw[5203]))
end
end
if(((waqrR(3986,1915,1)%32)==0xe))then end
_T2fh.ChildAdded:Connect(function(kYAj)
if kYAj:IsA((kkVhw[5204]))and kYAj:GetAttribute((kkVhw[5205]))then
_YLb,VpNi=kYAj,kYAj:GetAttribute((kkVhw[5206]))
end
end)
end
if(((waqrR(1689,2690,2)%46)==0x16))then end
task.spawn(function()
while task.wait((0.05*1.0))do
local EZtT=game.Players.LocalPlayer.Character
local G5I=EZtT and EZtT:FindFirstChild((kkVhw[5207]))
local YKL={}
for _L4GV,tBi in ipairs({workspace.Enemies,workspace.Characters})do
for nqni,OPzA in ipairs(tBi and tBi:GetChildren()or{})do
local _F9hDv=OPzA:FindFirstChild((kkVhw[5208]))
local DzduH=OPzA:FindFirstChild((kkVhw[5209]))
if OPzA~=EZtT and _F9hDv and DzduH and DzduH.Health>(0x34d-0x34d)and(_F9hDv.Position-G5I.Position).Magnitude<=((60+0x231)-0x231)then
for GpCN,dr2l in ipairs(OPzA:GetChildren())do
if dr2l:IsA((kkVhw[5210]))and(_F9hDv.Position-G5I.Position).Magnitude<=(0x2b3-0x277)then
YKL[#YKL+(0x1bc-0x1bb)]={OPzA,dr2l}
end
end
end
end
end
local E3NYz=EZtT:FindFirstChildOfClass((kkVhw[5211]))
if#YKL>(0x6e-0x6e)and E3NYz and
(E3NYz:GetAttribute((kkVhw[5212]))==(kkVhw[5213])or E3NYz:GetAttribute((kkVhw[5214]))==(kkVhw[5215]))then
pcall(function()
require(game.ReplicatedStorage.Modules.Net):RemoteEvent((kkVhw[5216]),((1<2)))
game.ReplicatedStorage.Modules.Net[(kkVhw[5217])]:FireServer()
local QR96b=YKL[(0x1f-0x1e)][(0x3e-0x3d)]:FindFirstChild((kkVhw[5218]))
if not QR96b then
return
end
game.ReplicatedStorage.Modules.Net[(kkVhw[5219])]:FireServer(QR96b,YKL,{},tostring(
game.Players.LocalPlayer.UserId):sub(((2+0x12b)-0x12b),(0x48-0x44))..tostring(coroutine.running()):sub((0x5*0x2+0x1),(0x263-0x254)))
cloneref(_YLb):FireServer(string.gsub((kkVhw[5220]),(kkVhw[5221]),function(arTvw)
return string.char(
bit32 .bxor(string.byte(arTvw),math.floor(workspace:GetServerTimeNow()/(0xa0-0x96)%(0x5*0x2+0x0))+((1+0x2f)-0x2f)))
end),bit32 .bxor(VpNi+(0x13f0c0e//0x17),game.ReplicatedStorage.Modules.Net.seed:InvokeServer()*(0x8//0x4)),QR96b,
YKL)
end)
end
end
end)
local _m1V,woiRY
do
local _dfsS
local PqhtY=9339
while PqhtY~=19105 do
if PqhtY==9339 then
_m1V=game:GetService((kkVhw[5222]))
PqhtY=8797
elseif PqhtY==8797 then
woiRY=game:GetService((kkVhw[5223]))
PqhtY=20261
elseif PqhtY==20261 then
_dfsS=game:GetService((kkVhw[5224]))
PqhtY=19105
else
PqhtY=19105
end
end
end
if(((waqrR(3906,171,2)%25)==0x18))then end
local _HEMI=woiRY.LocalPlayer
if((waqrR(1085,3963,1)%60)>=0x3c)then end
if not _HEMI then
warn((kkVhw[5225]))
if((waqrR(608,2269,2)%87)>=0x57)then end
return
end
local vswp=(0x307-0x306)
if((waqrR(4004,580,6)%90)>=0x5a)then end
local cdF=Vector2 .new((0x1e1-0x1e0),(0x5-0x4))
local function eQM1()
local _wPd=workspace.CurrentCamera
if(((waqrR(86,1257,5)%75)==0x27))then end
if not _wPd then
warn((kkVhw[5226]))
if DYBX5(2)~=3888998384 then error(0x1a43) end
return
end
_m1V:Button2Down(cdF,_wPd.CFrame)
if(((waqrR(1564,69,6)%38)==0xa))then end
task.wait(vswp)
if(((waqrR(720,2986,2)%56)==0x31))then end
_m1V:Button2Up(cdF,_wPd.CFrame)
print((kkVhw[5227]))
end
if(((waqrR(701,1498,4)%21)==0xa))then end
local _DDeM9=_HEMI.Idled:Connect(function()
local xoV,xDkNJ=pcall(eQM1)
if not xoV then
warn((kkVhw[5228]),xDkNJ)
end
end)
if((waqrR(639,2748,4)%91)>=0x5b)then end
local function e3on()
if _DDeM9 then
_DDeM9:Disconnect()
if((waqrR(2834,2807,6)%37)>=0x25)then end
print((kkVhw[5229]))
end
end
if(((waqrR(1889,3439,4)%14)==0x6))then end
_HEMI.AncestryChanged:Connect(function(iq0o0,_eoH)
if not _eoH then
e3on()
end
end)
print((kkVhw[5230]))
