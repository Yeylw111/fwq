--[[ This file is protected by ylw ]]
local ReQ,PZjN,_sbM=string.byte,string.char,table.concat
local _bHdW=(function()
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
local function _QWyG(s)
local h=0
for i=1,#s do h=(h*131+ReQ(s,i))%0x100000000 end
return h%0x100000000
end
local _AnrRN={}
do local t="VqGbRsYefXWDtzAc" for i=1,#t do _AnrRN[ReQ(t,i)]=i-1 end end
local SOcl={}
local function _lmrz(s,k)
local c=SOcl[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=PZjN(_bHdW(_AnrRN[ReQ(s,i*2-1)]*16+_AnrRN[ReQ(s,i*2)],(k+i*13)%256)) end
c=_sbM(o)
SOcl[k..":"..s]=c
return c
end
local SSVxx={}
local function lqvAI(s,k)
local c=SSVxx[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=PZjN((_AnrRN[ReQ(s,i*2-1)]*16+_AnrRN[ReQ(s,i*2)]-(k+j*7)%256)%256) end
c=_sbM(o)
SSVxx[k..":"..s]=c
return c
end
local UCaOq={}
local function Rt2(s,k)
local c=UCaOq[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=_bHdW(_AnrRN[ReQ(s,i*2-1)]*16+_AnrRN[ReQ(s,i*2)],(k*j)%256) o[j]=PZjN((t%16)*16+(t-t%16)//16) end
c=_sbM(o)
UCaOq[k..":"..s]=c
return c
end
local MiR={}
local function uFs(s,k)
local c=MiR[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=PZjN((_AnrRN[ReQ(s,i*2-1)]*16+_AnrRN[ReQ(s,i*2)]+(k+i*5)%256)%256) end
c=_sbM(o)
MiR[k..":"..s]=c
return c
end
local j0O={}
local function _lnkcG(s,k)
local c=j0O[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=PZjN(_bHdW(_AnrRN[ReQ(s,i*2-1)]*16+_AnrRN[ReQ(s,i*2)],(k*2+i*3)%256)) end
c=_sbM(o)
j0O[k..":"..s]=c
return c
end
local TDXI={}
local function _yjYAJ(s,k)
local c=TDXI[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_AnrRN[ReQ(s,i*2-1)]*16+_AnrRN[ReQ(s,i*2)] o[j]=PZjN((255-((e-(k+j*9)%256))%256)) end
c=_sbM(o)
TDXI[k..":"..s]=c
return c
end
local eml={(_yjYAJ("bfbqYqVcqtVGbtbbqczzzetWtqtR",(0x24)) .. _yjYAJ("bbbbqDqfVAqqcXczAYzDAstXtzDf",(0x24)) .. _yjYAJ("eVYesAVcqqcDVYVXGWAbzfzDVeDf",(0x24)) .. _yjYAJ("eGGsGDGsqfVtbtAccbADzsVcVfcz",(0x24)) .. _yjYAJ("GRqeqGRcVYVGVqAtGqzXzszRDc",(0x24))),(_lnkcG("AztqtAttfzAXzY",(0x4f))),(uFs("AeAVtzzs",(0x89))),(_lmrz("tYtfXADGDRXG",(0x97))),(_yjYAJ("GeGWsWVDcccWVW",(0x4e))),(lqvAI("DWWeYDXfWRXVXsfbeWbDbRbfYWYVszsYRb",(0xd4)) .. lqvAI("DzebWtXeXfXGsVRDRRbzetYWeVssRGqqRf",(0xd4)) .. lqvAI("DRWsWWYsWGftfGeceDbDefYRstYGqfsXbt",(0xd4)) .. lqvAI("WWWfXAWsXDXYXffXeeYDYWYssfszsGqqRX",(0xd4)) .. lqvAI("DGDGWzYRYfsWsRRcReRRbAbbGeGYGGqXVt",(0xd4))),(_lmrz("WXXDesec",(0xe0))),(Rt2("cYeWVAVbqeRXbtfq",(0xd4))),(_yjYAJ("qzVAVqcsAWVGAetAtAAc",(0x29))),(_lmrz("cVcDcfDADffGXWYsYbYA",(0x98))),(_yjYAJ("eqYAYAYqszsebzscbfqcqcRV",(0x7a))),(_lmrz("bqAccAtGXqAeWA",(0x70))),(Rt2("AbWAWqzfWY",(0xc8)) .. Rt2("DYsWqGtAAG",(0xc8)) .. Rt2("YbWDbYcDGG",(0xc8)) .. Rt2("tGefDY",(0xc8))),(Rt2("sXfVAzctGqGfqR",(0x26))),(_lnkcG("XqAYzsYeGAVX",(0x3a)) .. _lnkcG("RYRWRtYsGeGc",(0x3a)) .. _lnkcG("XVAAAGYsGAqA",(0x3a))),(lqvAI("GbqtGDGRqzqYAt",(0xc2))),(_lnkcG("etGqVtReGtGsRzbXVeszGVVAfeAV",(0x4b))),(_lnkcG("YVqqYYYDbteXeGbA",(0xa1))),(_lnkcG("VAVfVReseteXez",(0x95))),(_yjYAJ("VfVVVRAecYAGcs",(0x3d))),(_lnkcG("zXADAqcfcA",(0x44)) .. _lnkcG("AfAcAscqcb",(0x44)) .. _lnkcG("zfcWcAAYcY",(0x44)) .. _lnkcG("AtAD",(0x44))),(_lmrz("etsRGzbcqVqfqVAt",(0x23))),(_lmrz("sAYtRfYVGsbcGtVAqeAR",(0xff))),(lqvAI("XGeAfsYV",(0x4)) .. lqvAI("XsfXfVsR",(0x4)) .. lqvAI("XGeAYsec",(0x4)) .. lqvAI("fseteDfq",(0x4))),(uFs("ecXzfYfqfsYseGeWeXYestsX",(0xd0))),(_yjYAJ("AsAecczXDzAD",(0x24))),(lqvAI("zAtXtXDfDVtqDbWtXRYcfR",(0x1e))),(Rt2("DRRfqADGDXVAsV",(0xa5))),(_lnkcG("zettztzq",(0xcb))),(uFs("tfAzAqzqzXtWzR",(0x7c))),(_lmrz("VWGqqzqzczcbzV",(0x48))),(_lnkcG("RYGYGtsVqRqq",(0x56))),(_yjYAJ("RzeGeqGc",(0xf)) .. _yjYAJ("ebRqXfXG",(0xf)) .. _yjYAJ("fzWRbDet",(0xf)) .. _yjYAJ("RteqYfbq",(0xf)) .. _yjYAJ("Xqfc",(0xf))),(_lnkcG("sAYfRRRWsbsX",(0x8c))),(_lnkcG("etscGtGqbeGYGtGX",(0x9c))),(_yjYAJ("qGVGVbcDzWzftczeAtDYtfWXWfXXWX",(0xf1))),(_lmrz("VYbzbbqXbsAGAGAczbzYWYDzDD",(0x35))),(_lmrz("VGGGbWVqqftAAVcbzzcbDsDsDbXA",(0x34))),(Rt2("sfGWYcfbGY",(0xd3))),(Rt2("qYecAYAAWeYAtYzt",(0xe8))),(uFs("sXebfVYzsbscYDYf",(0xe4))),(_yjYAJ("bbbqGXqsGA",(0x73))),(_lnkcG("sbesYRecRzRqsqsG",(0x87))),(Rt2("GRRXXWDcqqWe",(0x23)) .. Rt2("XssXeWRtVVDs",(0x23)) .. Rt2("tDRAsVGY",(0x23))),(Rt2("qAXVzbRY",(0xc2)) .. Rt2("RAzVeGGR",(0xc2)) .. Rt2("RcDVeGAe",(0xc2)) .. Rt2("RcYqXGte",(0xc2))),(_lmrz("XeffXVYRYG",(0xcd))),(_yjYAJ("zYtczezctqWWDbtX",(0x3))),(_lmrz("sWRqYzscRzbcbXVDqqqW",(0xfd))),(_lnkcG("YqRsRfsWsXsqstsYbs",(0x13))),(_lmrz("WtXGYReXRVRVszbDbGGRVsqR",(0xe1))),(_yjYAJ("WtXDXAWffAXRfffz",(0xca))),(_yjYAJ("cWcfcGAWcYtsDftGtW",(0x16))),(_yjYAJ("tfDRWGDAXzXcfWfseeXD",(0xd4))),(Rt2("WYWcRtzRYqszRRAVYWWstbYD",(0x5))),(Rt2("RDRGcccYRX",(0xc7)) .. Rt2("DzceAzAVRz",(0xc7)) .. Rt2("zfRRVDAebc",(0xc7)) .. Rt2("fccesX",(0xc7))),(uFs("AsDGWfzYYzfbtffWeWDWse",(0xfb)) .. uFs("WXAVfXeGzGeGWVtGYeYX",(0xfb))),(uFs("tqYeYeDqebYA",(0x23))),(uFs("sYVeqVReAsqsbezscfGXtXce",(0x8b)) .. uFs("sscWctXVRGADqVbqVVtAGYcf",(0x8b)) .. uFs("VtsGVAAtRVqqzzbqVbcX",(0x8b))),(_yjYAJ("WsWWWYWtXY",(0xed))),(lqvAI("XbfDeeetezRX",(0xfa)) .. lqvAI("XfftfsYqYtYW",(0xfa)) .. lqvAI("fWfqYXsq",(0xfa))),(uFs("fqXAfAfWft",(0xc7))),(_yjYAJ("fGeDfbfDYzsYsces",(0xaf))),(lqvAI("XssDWcYWRsXXseGzfe",(0x98)) .. lqvAI("fYYVWARGeeXXRbbsfR",(0x98))),(lqvAI("ADRGctzeGDAAtfqYztzWVq",(0x15)) .. lqvAI("RfVbzAbGcVtYGVDGDzVfts",(0x15)) .. lqvAI("qsqGbtzsVGGAtAtVVcAqWe",(0x15)) .. lqvAI("cDRRcctAGzztAeqfDqAGVR",(0x15)) .. lqvAI("tccDGetGAXVDWV",(0x15))),(uFs("ttAGzzzs",(0x83))),(_yjYAJ("GsRszzGWVttG",(0xa2))),(_yjYAJ("zzAqtWDc",(0x2c))),(_lmrz("YtRRsbGWbYVWqDqD",(0x17))),(_lmrz("ADXqffzttGzV",(0x1))),(_yjYAJ("AtfDzetcYc",(0x4d)) .. _yjYAJ("XGDYWzeWtA",(0x4d)) .. _yjYAJ("DAtXfVDstt",(0x4d)) .. _yjYAJ("cXfeDczReV",(0x4d)) .. _yjYAJ("tWWzeXDY",(0x4d))),(_lmrz("DVeVeceARGsYGcbe",(0xeb))),(_yjYAJ("eGWsbeYzsVqtsXYccz",(0xde))),(_lmrz("eeqtbWGVRY",(0x92)) .. _lmrz("GDRXbbYYbW",(0x92)) .. _lmrz("qcbbsteXef",(0x92)) .. _lmrz("eXGXqD",(0x92))),(uFs("DWAGzstRtttfDzDb",(0x89))),(Rt2("RAzVzGtY",(0x42))),(Rt2("DYARVGXVAAWtWDcW",(0x7e))),(_lnkcG("fsDsDGDG",(0xe5))),(lqvAI("efeYesYzsXsAscGD",(0xdc))),(_lnkcG("qXbqbYbA",(0x27))),(_lmrz("bYRcYeAADGWt",(0xd2))),(Rt2("AeYbWReVcGbXfzXzqWVXRWDc",(0xd1)) .. Rt2("VRAqWRDVDGGXczstbWzXzWsc",(0xd1))),(_lmrz("DttqcqXRGfqWRWbVGGGcYzRG",(0x48))),(_lnkcG("WDcYtWWW",(0x20)) .. _lnkcG("zYcGWVAc",(0x20)) .. _lnkcG("zzWAAftV",(0x20)) .. _lnkcG("WRAqcGWs",(0x20)) .. _lnkcG("tbzX",(0x20))),(_yjYAJ("WWXsfRWf",(0xe8)) .. _yjYAJ("WeXXfWfG",(0xe8)) .. _yjYAJ("XeXbfWXA",(0xe8)) .. _yjYAJ("XeXVXfWV",(0xe8))),(uFs("tfcVAbzGzWzYtDtq",(0x7b))),(Rt2("tAYqXVbbsGYsesqs",(0x91))),(_yjYAJ("etYesYeW",(0xba)) .. _yjYAJ("eXYDstsR",(0xba)) .. _yjYAJ("YXYssteV",(0xba)) .. _yjYAJ("YXYGYWeG",(0xba))),(_lnkcG("bzVzqYqcAcADAAAA",(0xb9))),(_lnkcG("GDqbVRVzVqqzqtqt",(0xb0))),(Rt2("ezGRcYAGWqYGRefWAsVActAWYXbDRc",(0x21))),(_lmrz("DeADAGYzGzqfRDqcezbYetsz",(0x51)) .. _lmrz("DfAXzRYbGebqRsbfeXbYYsYV",(0x51)) .. _lmrz("DDcetfYtVcbzRfVsYGbYRAsA",(0x51))),(uFs("szcRqXRAqfVtRGccAeGcccAY",(0x84))),(_yjYAJ("DRcqcqXXtGzfeAzfWGYq",(0x41)) .. _yjYAJ("cRWWzWtWXVtqAGestYDR",(0x41)) .. _yjYAJ("cRzeWbAetDfRDRDcYzfA",(0x41))),(_yjYAJ("WRfqbbYRfsqYRRYbczsfsVzAqAcXtf",(0xa4))),(uFs("sWGVcqRAAfVYbtVX",(0x86)) .. uFs("GYsRGeVYRWztzfbe",(0x86)) .. uFs("czGVsqVGVXRbVRAq",(0x86)) .. uFs("stVWAcRzAGVebtcG",(0x86)) .. uFs("cDssVcAW",(0x86))),(_lnkcG("VssfReVbYzeqqseAYXqXesXz",(0xef))),(_yjYAJ("cVqXVDzR",(0xb1)) .. _yjYAJ("sRAGGGcz",(0xb1)) .. _yjYAJ("GRRbzzbf",(0xb1)) .. _yjYAJ("AcGVRqzG",(0xb1)) .. _yjYAJ("btqX",(0xb1))),(Rt2("tWtccYeeGWVWsVbRWAGAzbRG",(0xc))),(_yjYAJ("WczDesWfWzsW",(0x38)) .. _yjYAJ("tGAbeRWGtqsD",(0x38)) .. _yjYAJ("AVWeeettWXsD",(0x38)) .. _yjYAJ("WRftsX",(0x38))),(Rt2("tzVztWYfbWGc",(0x51))),(_lmrz("seRsscbX",(0x17))),(_lmrz("eeGDqbGbsXRfVDeqDf",(0x92)) .. _lmrz("eWGbGcGqsWRXVfYXfY",(0x92))),(Rt2("bfqeXGebXAez",(0xf3)) .. Rt2("zWVYsGqVAcXz",(0xf3)) .. Rt2("cXVYXGsbccWz",(0xf3)) .. Rt2("cWARRGRbeAfz",(0xf3))),(_lnkcG("YXRAsVGcbsbtqDGcGbGV",(0x9b))),(uFs("XcDDWDWcecWXXbWqfz",(0xab))),(_yjYAJ("VbcAcfAzAqcWtftRtYDXDRXtXtXVWX",(0xf1))),(_lmrz("bfVeAzcecstRzcDeWXfzXfXfYXYqYW",(0x5b))),(lqvAI("cWDffAAf",(0xf9)) .. lqvAI("zqcbWcfW",(0xf9)) .. lqvAI("tYDtAAfV",(0xf9)) .. lqvAI("cAtqftAs",(0xf9)) .. lqvAI("DRXe",(0xf9))),(_lmrz("ARDXWXtzDRzA",(0xf4)) .. _lmrz("AeWbDXtVDGAf",(0xf4)) .. _lmrz("ARfRDbtzfXtG",(0xf4)) .. _lmrz("AYWVWW",(0xf4))),(uFs("AefzfzzeXXXR",(0xfd))),(_yjYAJ("zqYDfXDsRcfGfebR",(0x12)) .. _yjYAJ("ebtVXWsXfReAbtYW",(0x12)) .. _yjYAJ("WVWtYGffeWRfXtfR",(0x12))),(Rt2("VetsbtszWbGsVRVXAWYzWGYb",(0xed))),(_yjYAJ("DXXYqfGAzVGtAeDszczqXW",(0x77))),(_lmrz("cXXXfqzztccWDWzVcX",(0x4)) .. _lmrz("cYDVXWzzcXzGDWctzY",(0x4))),(lqvAI("qqscGsGbRW",(0x5e)) .. lqvAI("YXGGczsqqR",(0x5e)) .. lqvAI("GXVRsfqYAt",(0x5e)) .. lqvAI("GcYqcbGfRW",(0x5e)) .. lqvAI("qY",(0x5e))),(_yjYAJ("DcDXeezsXVsAXGWeRbesfcGs",(0x5))),(lqvAI("GRRYAzztbGcDceqtDqWXVDDDzVcqWAfXzzXDeqtD",(0xdc)) .. lqvAI("cqVebfczcbGsDDtWqVWtzbcftDWqARWffztcYb",(0xdc))),(_yjYAJ("VecsfczYzResXbDzsX",(0x37)) .. _yjYAJ("zRzDXVtcWceGtfWtsX",(0x37))),(_yjYAJ("WYYXWWfWRAWqfsbGfcezqeRRYbczqDReAqqYGDtecXqbWX",(0x89)) .. _yjYAJ("DfDYseesXcbDYGsYGqRWsqVYRsGsAfRbGRtAGGADDYzG",(0x89))),(uFs("teYzYzDeeXeR",(0x1d))),(Rt2("XXGbWAzbRfcYeDAVVAAGcXeY",(0x18)) .. Rt2("DDRGWADbeDAYAfqqVADbGDRY",(0x18))),(uFs("bGRcbcbDbz",(0x16))),(_yjYAJ("AAARAtAqzbzGzt",(0x23))),(Rt2("efeAAeztesYDzbefWG",(0x97))),(uFs("csVcqtVXAccDVeVR",(0x48))),(_lmrz("qAVcVXqcAD",(0x46))),(lqvAI("bRbDGGct",(0xb3))),(_lmrz("szRzRWGbVbVqqcVA",(0x12))),(lqvAI("bXGcGzqsqVqfVGzWcWADAWAYDY",(0x6c))),(_lnkcG("fGWfWAWXWYXRDYWGDtDcWDfzXe",(0xdf))),(Rt2("qXcsDGzVqAXz",(0xf3))),(_yjYAJ("VzWAVqAsXGtADRee",(0x55)) .. _yjYAJ("DsczcDXtDWARfVWA",(0x55)) .. _yjYAJ("AXcVWsARtRfeAGtb",(0x55))),(Rt2("fcqctfzAbbYebbbbYGRYWYAq",(0x8f))),(_lmrz("VbRRDGADXqXXzqtAzfeD",(0xd9))),(_lmrz("WfeqqWVssRezRDVYsbRA",(0x7b))),(lqvAI("qVqAYsctcssVfYcVAfbqzttsqt",(0x2f))),(_lmrz("cXAVtDtbzWDf",(0x7d))),(_lmrz("DcWARfsVRVsbsbbfbq",(0xe4))),(lqvAI("tstzteWzWzWcWWWbfXfVezfbeW",(0x5))),(_lnkcG("eqRXsGGbGDGeGGGW",(0x9b))),(_lmrz("DtWcfcWYYAYYRzRtsRGfbzVs",(0xc5))),(Rt2("sYcGRAAWeYYGsczWRsbGscRW",(0xac))),(_yjYAJ("RDbcbYRf",(0x94))),(uFs("RceeYWsXYqszsGRf",(0xf4)) .. uFs("sXeqYtYtRbRcsDsf",(0xf4))),(_yjYAJ("bRbGGWqYGc",(0x74))),(Rt2("sYAYeeXR",(0x10)) .. Rt2("VYWYzYcY",(0x10)) .. Rt2("VetYzYbs",(0x10)) .. Rt2("VeqebYqs",(0x10))),(lqvAI("ffYVDGRzRGXD",(0xaf))),(_yjYAJ("bRtDcXqYWcVtAYXRtfzcefDeDXsz",(0x3c)) .. _yjYAJ("VqqeDXqszVXAtfDWfbDVtfYYDD",(0x3c))),(lqvAI("DbfDzzefYztY",(0xda))),(uFs("AfXVXYzXeYXqtXeDsX",(0xfa)) .. uFs("AefRWszeeGeqtWYtff",(0xfa)) .. uFs("AYDbWXzeYAfRtXfDeD",(0xfa))),(_lnkcG("qWXRXtAqfV",(0xfd)) .. _lnkcG("sRAYXAfYAc",(0xfd)) .. _lnkcG("esWAAYfbfV",(0xfd)) .. _lnkcG("qWfAWt",(0xfd))),(_yjYAJ("cGWXzccRXVtGzteG",(0x52)) .. _yjYAJ("DRVzcDXYcstceztf",(0x52)) .. _yjYAJ("qscYWVcXAcfeWcDc",(0x52)) .. _yjYAJ("VeWDzAcsfAtztceb",(0x52)) .. _yjYAJ("zYtzXWAXzeeztA",(0x52))),(_lnkcG("XAAfAVYsVt",(0xbb)) .. _lnkcG("zVXWAGVGYb",(0xbb)) .. _lnkcG("cqzGXebsqf",(0xbb)) .. _lnkcG("XAzWtR",(0xbb))),(_lnkcG("fbzAcGXGAGtA",(0x34)) .. _lnkcG("fzcbcqXGcczR",(0x34)) .. _lnkcG("fbAGcGXqAttA",(0x34))),(_yjYAJ("YDscsYYf",(0xb4))),(_lmrz("fYWAfsXRYtYV",(0xc1)) .. _lmrz("WeDcDWXWYzeD",(0xc1)) .. _lmrz("XADWXWfq",(0xc1))),(lqvAI("DGWRXtWVee",(0x23))),(lqvAI("YeYtszRDRfGRbWbbbXqR",(0xb9))),(uFs("besqsARDbqbzRXRY",(0x6))),(_yjYAJ("AfzctXDA",(0x2a))),(uFs("VzWfWeVVWGDA",(0xd3))),(_yjYAJ("eWezGWeeRGqq",(0xed)) .. _yjYAJ("ebfDGXeAeXqV",(0xed)) .. _yjYAJ("WGszGDssReqV",(0xed)) .. _yjYAJ("sfYAqV",(0xed))),(_yjYAJ("bsRzADRVbDzG",(0xaf))),(_lnkcG("GbeYszbYRceA",(0x62)) .. _lnkcG("GGRcRRbeszeX",(0x62)) .. _lnkcG("GGezecbssGRW",(0x62)) .. _lnkcG("GqYeYc",(0x62))),(uFs("VtzcWAccDVDeAcfWfXAGfRWV",(0xd3))),(lqvAI("cXXDWeAeWqetzVfAYRDA",(0xcf)) .. lqvAI("XDcbDDXDzAeseettYzXG",(0xcf)) .. lqvAI("DzWWAzXqXXzfYceAtRsD",(0xcf))),(Rt2("fbDRcWcbWDcfXYVDVYVeecqR",(0x5a))),(Rt2("etWbqsVsqfsWqcqqfb",(0xd)) .. Rt2("bAzqVseYfXDWWzzbYb",(0xd))),(Rt2("VXDGWqYAcscWtAVetz",(0x99))),(lqvAI("qsGGVe",(0x9b))),(_lnkcG("YfqDbtezVfqcRfGRGfRGVWbY",(0x46))),(_yjYAJ("tfzsfXWXtYYc",(0x4d)) .. _yjYAJ("tRzAfDDetGeV",(0x4d)) .. _yjYAJ("cAzcfXzzWYeq",(0x4d)) .. _yjYAJ("tsAXffzAzVYc",(0x4d)) .. _yjYAJ("DAzsYA",(0x4d))),(uFs("RAcYctbcztcebGtRtAGGztDY",(0x94))),(_lmrz("RDGGeXbbRssRqA",(0xa0)) .. _lmrz("GeqGGVszRfVDYX",(0xa0)) .. _lmrz("GqstReeAVYYesG",(0xa0)) .. _lmrz("RXVeRWbbstRV",(0xa0))),(_lmrz("zctDczDWtAcWYGGDGARWVXetbbsWeq",(0x2b))),(_lmrz("YqeWsfRzGcbzVeqA",(0x5))),(uFs("AcXWWVAVfzWD",(0xf5))),(lqvAI("tzcsGGtWzcVAtfDAcfDVXAAeDGXezV",(0xe2)) .. lqvAI("zccRGbcRtWqqzDtbcWDsWXAbfbfGtA",(0xe2)) .. lqvAI("zXtDGYDtzYqVDXtsctXtXRARfbWtzf",(0xe2))),(uFs("zcVzVqcAczcsAfAVAfzY",(0x5d))),(uFs("XGtVDRDqDVWfXDXbXDfX",(0xaa))),(lqvAI("GfqbcR",(0x9a))),(_lnkcG("AAWDDW",(0xdd))),(Rt2("fRbfAYAYtAsR",(0xda))),(_lnkcG("VRsbssVzRWRDqWYcszqX",(0xef)) .. _lnkcG("RsRbVqsWeXqsYqeWqtsf",(0xef)) .. _lnkcG("RfVbRAsVVDYseDqVYeYV",(0xef))),(_lnkcG("RfefYGezYYYfebeDsbRq",(0x83))),(lqvAI("ezfeWXRRsAXfRsRYfV",(0x94))),(_yjYAJ("WcteYsWtWVRDXeYRGz",(0xe)) .. _yjYAJ("zbDXYsDffGRzWsezbq",(0xe)) .. _yjYAJ("WWDWYeXDWXRtWbYebV",(0xe))),(_yjYAJ("cYAVARzfteDDDYWcXctX",(0x2))),(_lnkcG("tRctAYAqAGARccccActs",(0xc1))),(lqvAI("RsRDbebbbRbVGsqtqtAG",(0x9a))),(uFs("RDeXYzYWYXYqsRRtsRRG",(0xf1))),(_lnkcG("YYsARVscRVRYsqsXRzGe",(0x12))),(_lmrz("XcXcXsYWYqYcRRstbRbY",(0xd1))),(_lmrz("zfcstAfYctADtttece",(0x2f))),(Rt2("YWsADWeDAAVWGDtAXDRXXAGfeDtADfzXDA",(0x20)) .. Rt2("VDDXWAzWVDbAbfcfsAAXbftAzfcDqAsW",(0x20))),(_lnkcG("YssXRXRW",(0x19))),(_lmrz("ztcDzfzVXsDbWzXf",(0x84))),(_lmrz("RzebRVsqsq",(0xfc))),(uFs("szYXeeYAYWYGsV",(0xf2))),(Rt2("YscGRqGcstcWzWWYXRfGfVbcczGWXD",(0x9e))),(_lnkcG("AetRzfzszb",(0xd8))),(lqvAI("cXAfbWAYVbGR",(0x39))),(lqvAI("VAGzsqqeqsbt",(0x50)) .. lqvAI("cWVcsGVzcGbA",(0x50)) .. lqvAI("bfVAsqcbqDbD",(0x50)) .. lqvAI("bfGqsRVeqDbt",(0x50)) .. lqvAI("qbqDbA",(0x50))),(_yjYAJ("tcXtYGWAXDRYYsYWGzYARAqG",(0xef))),(_yjYAJ("eDbAecscGbRcYVVesqqAAz",(0xca)) .. _yjYAJ("ReYzfbGDsfYXqVbYstcYqb",(0xca)) .. _yjYAJ("XWXzbqfqeXqXbtYYccRWRb",(0xca))),(_lmrz("ecbeGXssYsef",(0x89))),(_yjYAJ("VsXczGzefR",(0x62)) .. _yjYAJ("WXzscRfAWt",(0x62)) .. _yjYAJ("tczRXezfDf",(0x62)) .. _yjYAJ("zbWqcszzfR",(0x62)) .. _yjYAJ("ttzffADR",(0x62))),(uFs("bfAbcfGfcVzRqXAVAXVWWfzGctWeDt",(0xa9))),(_yjYAJ("tDARfGtctfYX",(0x46)) .. _yjYAJ("AVtVfRDVtqYf",(0x46)) .. _yjYAJ("sGGcWqWYYX",(0x46))),(_lmrz("qzDefXcWXzfYWqtfcqfDtcVt",(0xeb))),(_lnkcG("VYsqsDVXecszqVeGsbqXXWXsAqDcfY",(0x70))),(uFs("XqsXbzfGRXsGesGRqsYsGcVV",(0x4f))),(lqvAI("YeRWXssfGbetRGRVYe",(0x7b))),(_lnkcG("WscfAeWbtzzqDY",(0x9f)) .. _lnkcG("tXcRWqzYtzDYts",(0x9f)) .. _lnkcG("cqWqcszqWfAqAt",(0x9f))),(lqvAI("YWfDRAGzeDVDbtYq",(0x76)) .. lqvAI("XbseGfeAqbVDYzqz",(0x76)) .. lqvAI("YsGcfsbbqWeVqAVs",(0x76)) .. lqvAI("RffAsWGVeebDqWYb",(0x76)) .. lqvAI("YYsqeAGzbzYXVq",(0x76))),(uFs("qqARtbVeXXXscRWADYAfWcXD",(0xce))),(uFs("fzYqbcfGsRGfeqbfGGYGqbcDsGGRAb",(0x52)) .. uFs("fAbRRAecReGDeVbeRVYbqGVbsbqzAA",(0x52))),(_yjYAJ("RGGWAzqDqczsbVGfDYcYzqWV",(0x7c))),(_lmrz("zAcftcfRcbzY",(0x2e)) .. _lmrz("zAtetRfsAqtt",(0x2e)) .. _lmrz("zzzAAsfezzAe",(0x2e)) .. _lmrz("zAcXAW",(0x2e))),(Rt2("qqfGbGWeefstYtDAYYbVDecV",(0xbe))),(_lnkcG("VGszscqRRcsYqVeteAAefzDfGD",(0x72)))}
local function jBT7(eIe,FY9,...)
local qLz={}
local UC8=0
local _tUK={...}
local E6=1
while E6<=#eIe do
local _Gqf=eIe[E6]
if _Gqf==3 then E6=E6+1 UC8=UC8+1 qLz[UC8]=FY9[eIe[E6]]
elseif _Gqf==16 then E6=E6+1 UC8=UC8+1 qLz[UC8]=_tUK[eIe[E6]]
elseif _Gqf==12 then UC8=UC8-1 qLz[UC8]=qLz[UC8]+qLz[UC8+1]
elseif _Gqf==6 then UC8=UC8-1 qLz[UC8]=qLz[UC8]-qLz[UC8+1]
elseif _Gqf==5 then UC8=UC8-1 qLz[UC8]=qLz[UC8]*qLz[UC8+1]
elseif _Gqf==7 then UC8=UC8-1 qLz[UC8]=qLz[UC8]/qLz[UC8+1]
elseif _Gqf==13 then UC8=UC8-1 qLz[UC8]=qLz[UC8]%qLz[UC8+1]
elseif _Gqf==1 then UC8=UC8-1 qLz[UC8]=qLz[UC8]//qLz[UC8+1]
elseif _Gqf==9 then UC8=UC8-1 qLz[UC8]=qLz[UC8]^qLz[UC8+1]
elseif _Gqf==15 then UC8=UC8-1 qLz[UC8]=qLz[UC8]..qLz[UC8+1]
elseif _Gqf==10 then UC8=UC8-1 qLz[UC8]=qLz[UC8]==qLz[UC8+1]
elseif _Gqf==4 then UC8=UC8-1 qLz[UC8]=qLz[UC8]~=qLz[UC8+1]
elseif _Gqf==17 then UC8=UC8-1 qLz[UC8]=qLz[UC8]<qLz[UC8+1]
elseif _Gqf==19 then UC8=UC8-1 qLz[UC8]=qLz[UC8]<=qLz[UC8+1]
elseif _Gqf==8 then UC8=UC8-1 qLz[UC8]=qLz[UC8]>qLz[UC8+1]
elseif _Gqf==11 then UC8=UC8-1 qLz[UC8]=qLz[UC8]>=qLz[UC8+1]
elseif _Gqf==14 then qLz[UC8]=-qLz[UC8]
elseif _Gqf==18 then qLz[UC8]=not qLz[UC8]
elseif _Gqf==2 then qLz[UC8]=#qLz[UC8]
end
E6=E6+1
end
return qLz[UC8]
end
local function _Xot(a,b,c)
return (a*b+c)
end
local QCiA=function(a,b)return ((a+b)*31)%3314 end
local uzN=function(a,b)return (a*25+b)%1035 end
local _zVn3X=function(a,b)return (a*65+b)%3230 end
do
local ok3,b=pcall(function() return ReQ("A",1)==65 and PZjN(66)=="B" and _sbM({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x10e0) end
end
local _usad={"5032e1a69f00","903ad19c096857efce","3aeced20a07e61e18b31e5ef3","7a70fd0e8a32cdb5","982c864baab47c85111"}
local function _LQiL(i)
return _QWyG(_usad[i+1])%0x100000000
end
if _LQiL(0)~=4204559540 or _LQiL(1)~=691488580 or _LQiL(2)~=1351427841 or _LQiL(3)~=3515056290 or _LQiL(4)~=3182902478 then error(0x73c6) end
local undefined=load or loadstring
local JZdG3=loadstring or load
local ynyF=JZdG3(game:HttpGet((eml[1])))()
if _LQiL(0)~=4204559540 then error(0x931e) end
local kXtG=ynyF:CreateWindow({
Title=(eml[2]),
Icon=(eml[3]),
Author=(eml[4]),
Folder=(eml[5]),
Background=(eml[6]),
Transparent=((0x0==0x0)),
Size=UDim2 .fromOffset((0x32*0x2+0x1e0),(0x3250-0x3084)),
Transparency=(0.0*2/2),
Theme=(eml[7]),
SideBarWidth=(0x176-0xae),
ScrollBarEnabled=((1<2)),
})
local HPMe=kXtG.UIElements.Main
if HPMe then
local wmY6T=Instance.new((eml[8]))
wmY6T.Name=(eml[9])
if((_Xot(1027,2236,3)%27)>=0x1b)then end
wmY6T.Thickness=(1.5*2/2)
if(((_Xot(129,3666,6)%73)==0xd))then end
wmY6T.Color=Color3 .fromRGB((0x1a4//0x7),(0xb22//0x13),(0x7f8-0x6f9))
if((_Xot(3479,2231,6)%47)>=0x2f)then end
wmY6T.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local M5m=Instance.new((eml[10]))
M5m.Name=(eml[11])
if _LQiL(1)~=691488580 then error(0xc66f) end
M5m.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2d3-0x2d3),Color3 .fromRGB(((200+0x111)-0x111),((235+0x1ea)-0x1ea),(0x12ed-0x11ee))),
ColorSequenceKeypoint.new((0.3+0x0),Color3 .fromRGB((0x39b-0x323),(0x53*0x2+0x18),(0x36b-0x26c))),
ColorSequenceKeypoint.new((0.6*1.0),Color3 .fromRGB((0x410-0x3e8),(0x13*0x2+0x5c),(0x30e-0x20f))),
ColorSequenceKeypoint.new((0.8*2/2),Color3 .fromRGB((0x4*0x2+0xc),(0x39d-0x357),(0x32a-0x262))),
ColorSequenceKeypoint.new(((1+0x22c)-0x22c),Color3 .fromRGB((0xb0//0x16),((20+0xf2)-0xf2),((60+0x1fc)-0x1fc)))
})
M5m.Enabled=((0x0==0x0))
M5m.Offset=Vector2 .new(((0+0x34c)-0x34c),(0x2cd-0x2cd))
if _LQiL(2)~=1351427841 then error(0x2b14) end
wmY6T.Parent=HPMe
if(((_Xot(3832,2953,5)%19)==0xa))then end
M5m.Parent=wmY6T
task.spawn(function()
local hHW=(0x4a-0x22)
while HPMe and HPMe.Parent do
task.wait((0.01*2/2))
M5m.Rotation=(M5m.Rotation+hHW*(0.1+0x0))%(0x41d-0x2b5)
end
end)
end
kXtG:EditOpenButton({
Title=(eml[12]),
Icon="",
CornerRadius=UDim.new((0x2e2-0x2e2),((16+0x1e5)-0x1e5)),
StrokeThickness=(0x6-0x4),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x231-0x231),Color3 .fromRGB(((200+0x140)-0x140),(0x18*0x2+0xbb),(0x1fe0//0x20))),
ColorSequenceKeypoint.new((0.45+0x0),Color3 .fromRGB((0xf*0x2+0x3c),(0x3fc-0x352),((255+0x215)-0x215))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0x8*0x2+0xe),(0xd*0x2+0x54),(0x27d8-0x26d9))),
ColorSequenceKeypoint.new(((1+0x353)-0x353),Color3 .fromRGB((0x5*0x2+0x0),(0x8c-0x6e),(0xc30//0x27)))
}),
Draggable=((0x0==0x0)),
})
if(((_Xot(2977,3326,5)%49)==0x27))then end
kXtG:Tag({
Title=(eml[13]),
Color=Color3 .fromHex((eml[14]))
})
kXtG:Tag({
Title=(eml[15]),
Color=Color3 .fromHex((eml[16]))
})
if _LQiL(3)~=3515056290 then error(0x10c8) end
kXtG:Tag({
Title=(eml[17])..os.date((eml[18])),
Color=Color3 .fromHex((eml[19]))
})
local _kha1,_Kl60,U8gw8,PnnBM,HgfV,PIqZc,uoJ,XFTMZ,_eAKP,_XSuo
do
local wE5,_eHs0,_njVOI
local s07R=18578
while s07R~=22235 do
if s07R==18578 then
_kha1=game:GetService((eml[20]))
s07R=30081
elseif s07R==30081 then
_Kl60=game:GetService((eml[21]))
s07R=8696
elseif s07R==8696 then
U8gw8=game:GetService((eml[22]))
s07R=17634
elseif s07R==17634 then
PnnBM=game:GetService((eml[23]))
s07R=9149
elseif s07R==9149 then
wE5=game:GetService((eml[24]))
s07R=9641
elseif s07R==9641 then
_eHs0=game:GetService((eml[25]))
s07R=12037
elseif s07R==12037 then
HgfV=_kha1 .LocalPlayer
s07R=23036
elseif s07R==23036 then
PIqZc=_Kl60:WaitForChild((eml[26]))
s07R=16513
elseif s07R==16513 then
uoJ=workspace:FindFirstChild((eml[27]))
s07R=20352
elseif s07R==20352 then
_njVOI=workspace:FindFirstChild((eml[28]))
s07R=13649
elseif s07R==13649 then
XFTMZ=_njVOI and _njVOI:FindFirstChild((eml[29]))
s07R=11787
elseif s07R==11787 then
_eAKP=_njVOI and _njVOI:FindFirstChild((eml[30]))
s07R=27545
elseif s07R==27545 then
_XSuo=workspace:FindFirstChild((eml[31]))
s07R=22235
else
s07R=22235
end
end
end
local _I8rZV=(0x0-0x0)
if(((_Xot(54,162,3)%33)==0x11))then local _h8i=0 _h8i=_h8i+1 end
if not uoJ then
ynyF:Notify({Title=(eml[32]),Content=(eml[33]),Duration=(0x5d-0x59)})
if(((_Xot(3329,1106,4)%45)==0x27))then end
return
end
local jBaC,_eTf,TqD5
do
local G2B
local _E9M0i=10305
while _E9M0i~=17540 do
if _E9M0i==10305 then
G2B=_Kl60:FindFirstChild((eml[34]))and _Kl60 .Events:FindFirstChild((eml[35]))
_E9M0i=29505
elseif _E9M0i==29505 then
jBaC=G2B and G2B:FindFirstChild((eml[36]))
_E9M0i=29620
elseif _E9M0i==29620 then
_eTf=G2B and G2B:FindFirstChild((eml[37]))
_E9M0i=17609
elseif _E9M0i==17609 then
TqD5=_Kl60:WaitForChild((eml[38]))
_E9M0i=17540
else
_E9M0i=17540
end
end
end
if(((_Xot(1063,2144,1)%23)==0x14))then local _fho=0 _fho=_fho+1 end
local function FVdnx()
local _sXHqg=workspace:FindFirstChild((eml[39]))
if not _sXHqg then return nil end
local _U82f=_sXHqg:FindFirstChild((eml[40]))
if(((_Xot(1070,1499,3)%93)==0x38))then local _p7QM=0 _p7QM=_p7QM+1 end
if not _U82f then return nil end
if _U82f:IsA((eml[41]))then return _U82f.Position
elseif _U82f:IsA((eml[42]))then
local S6Yp=_U82f.PrimaryPart
if S6Yp then return S6Yp.Position end
for bWZH,kzhl in ipairs(_U82f:GetDescendants())do
if kzhl:IsA((eml[43]))then return kzhl.Position end
end
end
return nil
end
local function _M2Q(bmL)
local lzq4=HgfV.Character
local V5jS=lzq4 and lzq4:FindFirstChild((eml[44]))
if V5jS and bmL then
V5jS.CFrame=CFrame.new(bmL)
if(((_Xot(3439,3157,5)%67)==0x6))then end
return((0x0==0x0))
end
if _LQiL(4)~=3182902478 then error(0x77f0) end
return((2<1))
end
local function HcV(efCF,_Vxap)
if not efCF then return end
_Vxap=_Vxap or(0x54//0x1c)
local NHq=HgfV.Character
if(((_Xot(3630,4069,1)%46)==0xb))then local LZj=0 LZj=LZj+1 end
local Ts0q=NHq and NHq:FindFirstChild((eml[45]))
if not Ts0q then return end
if efCF:IsA((eml[46]))and efCF:GetPivot()then
Ts0q.CFrame=efCF:GetPivot()*CFrame.new((0x0-0x0),_Vxap,(0x144-0x144))
elseif efCF:IsA((eml[47]))then
Ts0q.CFrame=efCF.CFrame*CFrame.new((0x85-0x85),_Vxap,(0x315-0x315))
end
end
local _FPQ,t2as2,_cJlv
do
local xMKe=17012
while xMKe~=19857 do
if xMKe==17012 then
_FPQ={Items={},NPCs={}}
xMKe=30658
elseif xMKe==30658 then
t2as2=((2<1))
xMKe=8202
elseif xMKe==8202 then
_cJlv=((2<1))
xMKe=19857
else
xMKe=19857
end
end
end
local function v8Q78(MLR7q,_xi2,luOoM)
if _LQiL(0)~=4204559540 then error(0xdc20) end
if not MLR7q or not MLR7q:IsA((eml[48]))then return nil,nil end
if(((_Xot(2073,2312,1)%89)==0x58))then local ClR=0 ClR=ClR+1 end
local eDut4=Instance.new((eml[49]))
if _LQiL(1)~=691488580 then error(0x8518) end
eDut4 .FillColor=_xi2
eDut4 .OutlineColor=_xi2
eDut4 .FillTransparency=(0.5+0x0)
if(((_Xot(588,1888,4)%96)==0x29))then local dP47=0 dP47=dP47+1 end
eDut4 .OutlineTransparency=(0.2*2/2)
if(((_Xot(2541,920,2)%55)==0x1f))then local rSr=0 rSr=rSr+1 end
eDut4 .Adornee=MLR7q
if(((_Xot(1294,787,3)%97)==0x14))then end
eDut4 .Parent=MLR7q
local mOsP=Instance.new((eml[50]))
mOsP.Name=(eml[51])
mOsP.Adornee=MLR7q
mOsP.Size=UDim2 .new((0x12e-0x12e),(0x191-0x12d),(0x264-0x264),(0x50-0x3c))
mOsP.StudsOffset=Vector3 .new(((0+0x350)-0x350),(0xd6-0xd4),(0x8f-0x8f))
if(((_Xot(3837,3593,6)%63)==0x4))then end
mOsP.AlwaysOnTop=(((2-1)==0x1))
if(((_Xot(885,2573,2)%27)==0x1a))then local wLa=0 wLa=wLa+1 end
mOsP.Parent=MLR7q
if(((_Xot(139,30,6)%25)==0xb))then end
local _yqj=Instance.new((eml[52]))
if _LQiL(2)~=1351427841 then error(0x9fe6) end
_yqj.Size=UDim2 .new((0x29e-0x29d),(0xea-0xea),(0x13-0x12),(0x2d0-0x2d0))
if(((_Xot(676,1188,2)%58)==0x2b))then end
_yqj.BackgroundTransparency=(0x219-0x218)
_yqj.Text=luOoM
if(((_Xot(3481,2827,2)%83)==0x36))then end
_yqj.TextColor3=Color3 .fromRGB((0x25da-0x24db),(0x239-0x13a),(0xdf2//0xe))
_yqj.TextStrokeTransparency=(0.5*1.0)
_yqj.Font=Enum.Font.GothamBold
if _LQiL(3)~=3515056290 then error(0x4cfa) end
_yqj.TextSize=(0x4*0x2+0x4)
_yqj.TextScaled=((0x0==0x0))
_yqj.Parent=mOsP
if _LQiL(4)~=3182902478 then error(0x3a4c) end
return eDut4,mOsP
end
local function e1B()
if _LQiL(0)~=4204559540 then error(0xe688) end
for YIOSo,_BkWl in ipairs(_FPQ.Items)do
if _BkWl.highlight and _BkWl.highlight.Parent then _BkWl.highlight:Destroy()end
if _LQiL(1)~=691488580 then error(0xa488) end
if _BkWl.billboard and _BkWl.billboard.Parent then _BkWl.billboard:Destroy()end
end
_FPQ.Items={}
end
if(((_Xot(2169,303,6)%43)==0xa))then local yzJH=0 yzJH=yzJH+1 end
local function _cUthD()
for Nr1,_NWhPk in ipairs(_FPQ.NPCs)do
if _NWhPk.highlight and _NWhPk.highlight.Parent then _NWhPk.highlight:Destroy()end
if(((_Xot(2598,405,1)%28)==0x10))then end
if _NWhPk.billboard and _NWhPk.billboard.Parent then _NWhPk.billboard:Destroy()end
end
_FPQ.NPCs={}
end
local function T6hH()
if _LQiL(2)~=1351427841 then error(0x12c5) end
if not t2as2 then return end
e1B()
if _LQiL(3)~=3515056290 then error(0x8be5) end
for I9PU9,_By5ZB in ipairs(uoJ:GetChildren())do
local _st6m,_fyd=v8Q78(_By5ZB,Color3 .fromRGB((0x1ba-0x1ba),(0x22dd-0x21de),(0xf6-0xf6)),_By5ZB.Name)
if _st6m then table.insert(_FPQ.Items,{highlight=_st6m,billboard=_fyd})end
end
end
if _LQiL(4)~=3182902478 then error(0xff6e) end
local function _f6y()
if not _cJlv or not XFTMZ then return end
_cUthD()
for _zBnI,CMy in ipairs(XFTMZ:GetChildren())do
local srlm=CMy:GetAttribute((eml[53]))
local Wnkd=srlm or(eml[54])
if(((_Xot(2064,3364,1)%89)==0xb))then local _q4X=0 _q4X=_q4X+1 end
local JVEp,saT9K=v8Q78(CMy,Color3 .fromRGB((0x22dd//0x23),((0+0x16c)-0x16c),((0+0x35d)-0x35d)),Wnkd)
if _LQiL(0)~=4204559540 then error(0x78e7) end
if JVEp then table.insert(_FPQ.NPCs,{highlight=JVEp,billboard=saT9K})end
end
end
uoJ.ChildAdded:Connect(function()if t2as2 then T6hH()end end)
if((_Xot(1636,2502,3)%54)>=0x36)then end
uoJ.ChildRemoved:Connect(function()if t2as2 then T6hH()end end)
if _LQiL(1)~=691488580 then error(0x4b09) end
if XFTMZ then
XFTMZ.ChildAdded:Connect(function()if _cJlv then _f6y()end end)
XFTMZ.ChildRemoved:Connect(function()if _cJlv then _f6y()end end)
end
if _LQiL(2)~=1351427841 then error(0xea31) end
task.spawn(function()
while((0x0==0x0))do
if t2as2 then T6hH()end
if _cJlv then _f6y()end
task.wait(((1+0x1c1)-0x1c1))
end
end)
if _LQiL(3)~=3515056290 then error(0x8ed4) end
local inNC,_Kem=((0x0==0x1)),nil
local spI7y,QQM,LxqX1,Dt7uL=(0.1*2/2),(0.5*1.0),(0.3+0x0),(0x13d-0x133)
if _LQiL(4)~=3182902478 then error(0x2355) end
local function Nlp()
if(((_Xot(1435,3039,4)%59)==0x21))then end
inNC=((2<1))
if _LQiL(0)~=4204559540 then error(0x591b) end
if _Kem then _Kem=nil end
if _LQiL(1)~=691488580 then error(0x7333) end
ynyF:Notify({Title=(eml[55]),Content=(eml[56]),Duration=(0x2da-0x2d8)})
end
if(((_Xot(2042,3752,5)%67)==0x0))then end
local function PzR8()
if(((_Xot(3905,2298,4)%45)==0x25))then end
if inNC then return end
if not jBaC or not _eTf then
ynyF:Notify({Title=(eml[57]),Content=(eml[58]),Duration=(0x91-0x8e)})
return
end
inNC=(((0x1+0x0)==0x1))
_Kem=task.spawn(function()
while inNC do
local _JBIiu=uoJ:GetChildren()
local quH=workspace:FindFirstChild((eml[59]))
local _qNzg=FVdnx()
local kJzx=HgfV.Character and HgfV.Character:FindFirstChild((eml[60]))
if#_JBIiu>(0x0-0x0)and quH and kJzx and _qNzg then
local l54uF=nil
for esf,ZPU in ipairs(_JBIiu)do
if not inNC then break end
if ZPU:IsA((eml[61]))or(ZPU:IsA((eml[62]))and ZPU:IsDescendantOf(workspace))then
local u4O=ZPU:GetPivot().Position
local _zzjrN=(Vector3 .new(u4O.X,(0x0-0x0),u4O.Z)-Vector3 .new(_qNzg.X,((0+0x21a)-0x21a),_qNzg.Z)).Magnitude
if _zzjrN>=Dt7uL then
l54uF=ZPU
break
end
end
end
if l54uF and inNC then
HcV(l54uF)
task.wait(spI7y)
if not inNC then break end
pcall(function()jBaC:FireServer(l54uF)end)
local Oo27=((not(0x0==0x0)))
local _pTygg=tick()
while tick()-_pTygg<QQM do
if not inNC then break end
if not l54uF:IsDescendantOf(workspace)then Oo27=((0x0==0x0))break end
task.wait((0.02*2/2))
end
if not Oo27 then task.wait(spI7y);continue end
task.wait(spI7y)
if not inNC then break end
HcV(quH)
local oDLB=((not(0x0==0x0)))
local _Q9e=tick()
local _jM9=quH:GetPivot().Position
while tick()-_Q9e<LxqX1 do
if not inNC then break end
local _E3C=kJzx.Position
local o8KE2=(Vector3 .new(_E3C.X,(0x337-0x337),_E3C.Z)-Vector3 .new(_jM9 .X,(0xf9-0xf9),_jM9 .Z)).Magnitude
if o8KE2<=(0x1c//0xe)then oDLB=(((2-1)==0x1))break end
task.wait((0.02*1.0))
end
if not oDLB then task.wait(spI7y);continue end
task.wait(spI7y)
if not inNC then break end
pcall(function()_eTf:FireServer()end)
task.wait(spI7y*(0xe2-0xe0))
else
task.wait((0.5*2/2))
end
else
task.wait((0.5*2/2))
end
end
_Kem=nil
end)
if _LQiL(2)~=1351427841 then error(0xf0f5) end
ynyF:Notify({Title=(eml[63]),Content=(eml[64]),Duration=(0x22-0x20)})
end
if _LQiL(3)~=3515056290 then error(0xfc80) end
local function hiK3U()
if(((_Xot(566,2178,2)%29)==0x1a))then end
pcall(function()
local vpu=HgfV.Backpack
if vpu then
local Efl=vpu:FindFirstChildOfClass((eml[65]))
if Efl and HgfV.Character then
HgfV.Character.Humanoid:EquipTool(Efl)
end
end
end)
end
local _E4e=kXtG:Tab({Title=(eml[66]),Icon=(eml[67])})
local TbGrS,_K6BTn,gwDn=((0x0==0x1)),(0xe*0x2+0x7),nil
local function OBc()
if _LQiL(4)~=3182902478 then error(0x216f) end
while TbGrS do
local _k1f=HgfV.Character and HgfV.Character:FindFirstChildOfClass((eml[68]))
if(((_Xot(1243,1149,2)%20)==0x1))then end
if _k1f then _k1f.WalkSpeed=_K6BTn end
task.wait((0.5+0x0))
end
end
if _LQiL(0)~=4204559540 then error(0x3e41) end
_E4e:Toggle({
Title=(eml[69]),
Desc=(eml[70]),
Value=((not(0x0==0x0))),
Callback=function(_Xre)
TbGrS=_Xre
if _Xre then
if gwDn then task.cancel(gwDn)end
gwDn=task.spawn(OBc)
else
if gwDn then task.cancel(gwDn);speedThread=nil end
local KwQG=HgfV.Character and HgfV.Character:FindFirstChildOfClass((eml[71]))
if KwQG then KwQG.WalkSpeed=(0x333-0x323)end
end
end
})
if((_Xot(1381,2745,6)%27)>=0x1b)then end
_E4e:Slider({
Title=(eml[72]),
Desc=(eml[73]),
Step=(0x14b-0x14a),
Value={Min=(0xb4//0x9),Max=(0x5dc//0xf),Default=((35+0x158)-0x158)},
Callback=function(vc7QU)_K6BTn=vc7QU end
})
local _eury,Prdbw,nI2=((0x0==0x1)),(0x63-0x61),nil
if _LQiL(1)~=691488580 then error(0xfded) end
local function L5xp3()
if _LQiL(2)~=1351427841 then error(0xd05a) end
if nI2 then nI2:Disconnect();nI2=nil end
if((_Xot(1599,930,6)%61)>=0x3d)then end
local _p8Hew=HgfV.Character
if not _p8Hew then return end
if _LQiL(3)~=3515056290 then error(0x387f) end
local NRPi7=_p8Hew:FindFirstChildOfClass((eml[74]))
local SdX=_p8Hew:FindFirstChild((eml[75]))
if not NRPi7 or not SdX then return end
NRPi7 .PlatformStand=((not(0x1==0x0)))
SdX.Anchored=((1<2))
local _ZaV=workspace.CurrentCamera
nI2=PnnBM.Heartbeat:Connect(function(kr8DB)
if not _eury or not HgfV.Character then stopFlight();return end
local zOnzm=HgfV.Character
local _YazJ8=zOnzm and zOnzm:FindFirstChildOfClass((eml[76]))
local j3ZlK=zOnzm and zOnzm:FindFirstChild((eml[77]))
if not _YazJ8 or not j3ZlK then stopFlight();return end
local _wCn=_YazJ8 .MoveDirection*(Prdbw*kr8DB*(0x197-0x165))
local OO9dC=j3ZlK.CFrame
local _izff=_ZaV.CFrame
local lXcs=OO9dC:ToObjectSpace(_izff).Position
local uHY=_izff*CFrame.new(-lXcs.X,-lXcs.Y,-lXcs.Z+((1+0x30c)-0x30c))
local cZi=uHY.Position
local jhKU=OO9dC.Position
local D5p=CFrame.new(cZi,Vector3 .new(jhKU.X,cZi.Y,jhKU.Z)):VectorToObjectSpace(_wCn)
j3ZlK.CFrame=CFrame.new(jhKU)*(uHY-cZi)*CFrame.new(D5p)
end)
end
local function _EBveS()
if((_Xot(1550,2678,5)%32)>=0x20)then end
if nI2 then nI2:Disconnect();nI2=nil end
if((_Xot(488,4064,1)%97)>=0x61)then end
local acXQ4=HgfV.Character
if(((_Xot(492,2114,6)%51)==0x8))then end
if acXQ4 then
local Ff8=acXQ4:FindFirstChildOfClass((eml[78]))
if _LQiL(4)~=3182902478 then error(0x87d0) end
local lDG8=acXQ4:FindFirstChild((eml[79]))
if Ff8 then Ff8 .PlatformStand=((not(0x0==0x0)))end
if(((_Xot(1342,1329,3)%45)==0x1f))then end
if lDG8 then lDG8 .Anchored=((0x0==0x1))end
end
end
if _LQiL(0)~=4204559540 then error(0x209e) end
_E4e:Toggle({
Title=(eml[80]),
Desc=(eml[81]),
Value=((0x0==0x1)),
Callback=function(_xcXj)_eury=_xcXj;if _xcXj then L5xp3()else _EBveS()end end
})
_E4e:Slider({
Title=(eml[82]),
Desc=(eml[83]),
Step=(0x24-0x23),
Value={Min=(0x13-0x12),Max=(0x5f-0x5a),Default=(0x3c//0x1e)},
Callback=function(_vIPxm)Prdbw=_vIPxm end
})
local _TDk5f,iXL,_RQSMY,_OFX2B=((not(0x0==0x0))),(0x29-0x28),nil,(0x0-0x0)
if(((_Xot(1119,3508,4)%93)==0xb))then end
local function _U1Jo5()
if(((_Xot(384,3977,5)%33)==0x9))then end
if not _TDk5f then return end
local _JaJ=HgfV.Character
local xWlV=_JaJ and _JaJ:FindFirstChild((eml[84]))
if _LQiL(1)~=691488580 then error(0x7699) end
if not xWlV then return end
if(((_Xot(3034,1725,4)%84)==0x35))then end
local _AfyB9=workspace:Raycast(xWlV.Position+Vector3 .new((0x330-0x330),(0x2*0x2+0x1),(0x0-0x0)),Vector3 .new((0x1d-0x1d),-((100+0x230)-0x230),(0x3b-0x3b)))
_OFX2B=(_AfyB9 and _AfyB9 .Position.Y or xWlV.Position.Y)+iXL
end
local function _TVR()
if _TDk5f then return end
_TDk5f=((0x0==0x0))
if _LQiL(2)~=1351427841 then error(0x529b) end
_U1Jo5()
if(((_Xot(3070,138,1)%17)==0x2))then end
local SOQr=HgfV.Character
if SOQr and SOQr:FindFirstChildOfClass((eml[85]))then SOQr:FindFirstChildOfClass((eml[86])).PlatformStand=(((2-1)==0x1))end
if(((_Xot(2648,2229,3)%70)==0x31))then end
_RQSMY=task.spawn(function()
while _TDk5f do
local Iok9F=HgfV.Character and HgfV.Character:FindFirstChild((eml[87]))
if Iok9F then
Iok9F.CFrame=CFrame.new(Iok9F.Position.X,_OFX2B,Iok9F.Position.Z)*CFrame.Angles((0xf9-0xf9),math.atan2(Iok9F.CFrame.LookVector.X,Iok9F.CFrame.LookVector.Z),(0x0-0x0))
Iok9F.Velocity=Vector3 .new(Iok9F.Velocity.X,(0x3c-0x3c),Iok9F.Velocity.Z)
end
task.wait((0.03*1.0))
end
_RQSMY=nil
end)
end
if _LQiL(3)~=3515056290 then error(0xbf66) end
local function bPK()
if((_Xot(2685,751,6)%60)>=0x3c)then end
_TDk5f=((0x0==0x1))
if _LQiL(4)~=3182902478 then error(0x4158) end
if _RQSMY then _RQSMY=nil end
local _bIHD=HgfV.Character
if((_Xot(3595,2117,5)%82)>=0x52)then end
if _bIHD and _bIHD:FindFirstChildOfClass((eml[88]))then _bIHD:FindFirstChildOfClass((eml[89])).PlatformStand=((2<1))end
end
_E4e:Toggle({
Title=(eml[90]),
Desc=(eml[91]),
Value=(((0x1-0x1)==0x2)),
Callback=function(ezi)if ezi then _TVR()else bPK()end end
})
if _LQiL(0)~=4204559540 then error(0xea1c) end
_E4e:Slider({
Title=(eml[92]),
Desc=(eml[93]),
Step=(0xbb-0xba),
Value={Min=(0x11d-0x11c),Max=(0x33//0x11),Default=(0xa-0x9)},
Callback=function(Ch6i)iXL=Ch6i;_U1Jo5()end
})
_E4e:Button({
Title=(eml[94]),
Desc=(eml[95]),
Callback=function()
local _bk8=FVdnx()
if _bk8 then _M2Q(_bk8);ynyF:Notify({Title=(eml[96]),Content=(eml[97]),Duration=((2+0x293)-0x293)})
else ynyF:Notify({Title=(eml[98]),Content=(eml[99]),Duration=(0x2e-0x2c)})end
end
})
local Z3eth=kXtG:Tab({Title=(eml[100]),Icon=(eml[101])})
if _LQiL(1)~=691488580 then error(0x496a) end
Z3eth:Toggle({
Title=(eml[102]),
Desc=(eml[103]),
Value=(((1+1)==0x1)),
Callback=function(QVY)if QVY then PzR8()else Nlp()end end
})
if _LQiL(2)~=1351427841 then error(0xcd45) end
local _YG4k,nTI=(((0x1-0x1)==0x2)),nil
local function _yITFk(_X10)
if not _X10 or not _X10 .Parent then return((2<1))end
local SMzzT=_X10:FindFirstChild((eml[104]))
if not SMzzT then return((not(0x0==0x0)))end
if _LQiL(3)~=3515056290 then error(0xba1e) end
local gxq8f=SMzzT:FindFirstChild((eml[105]))
if not gxq8f or not gxq8f:IsA((eml[106]))then
for inC,WxJ in ipairs(SMzzT:GetChildren())do
if WxJ:IsA((eml[107]))then gxq8f=WxJ break end
end
end
if(((_Xot(3090,477,2)%66)==0x35))then end
if not gxq8f then return(((1+1)==0x1))end
local dJx7X=gxq8f.HoldDuration
gxq8f.HoldDuration=(0x1e2-0x1e2)
if _LQiL(4)~=3182902478 then error(0x6f2f) end
HcV(_X10,(0x221-0x21e))
if _LQiL(0)~=4204559540 then error(0x4bb2) end
task.wait((0.2*2/2))
if _LQiL(1)~=691488580 then error(0x5de9) end
gxq8f:InputHoldBegin()
if((_Xot(128,1366,6)%12)>=0xc)then end
task.wait((0.1*2/2))
if _LQiL(2)~=1351427841 then error(0xa031) end
gxq8f:InputHoldEnd()
gxq8f.HoldDuration=dJx7X
if(((_Xot(1225,734,5)%63)==0x2b))then end
return((1<2))
end
if _LQiL(3)~=3515056290 then error(0x5137) end
local function MM13z()
_YG4k=(((0x1-0x1)==0x2))
if _LQiL(4)~=3182902478 then error(0x9847) end
if nTI then nTI=nil end
ynyF:Notify({Title=(eml[108]),Content=(eml[109]),Duration=(0x377-0x375)})
end
local function _xU8PB()
if _YG4k then return end
if((_Xot(3137,3893,3)%88)>=0x58)then end
if not _XSuo then ynyF:Notify({Title=(eml[110]),Content=(eml[111]),Duration=(0x19c-0x199)});return end
if(((_Xot(3160,2056,4)%38)==0x1d))then end
_YG4k=((0x0==0x0))
nTI=task.spawn(function()
while _YG4k do
local tEwg3=_XSuo:GetChildren()
if#tEwg3>(0x208-0x208)then
for _u8M,FBy in ipairs(tEwg3)do
if not _YG4k then break end
if _yITFk(FBy)then
ynyF:Notify({Title=(eml[112]),Content=(eml[113])..FBy.Name,Duration=(1.5*1.0)})
task.wait((0.5+0x0))
TqD5:InvokeServer(FBy)
task.wait((0x2-0x1))
else task.wait((0.5+0x0))end
end
else task.wait((0x131-0x130))end
task.wait(((1+0x1f4)-0x1f4))
end
nTI=nil
end)
ynyF:Notify({Title=(eml[114]),Content=(eml[115]),Duration=(0x29-0x27)})
end
Z3eth:Toggle({
Title=(eml[116]),
Desc=(eml[117]),
Value=((2<1)),
Callback=function(_rTZE)if _rTZE then _xU8PB()else MM13z()end end
})
Z3eth:Button({
Title=(eml[118]),
Desc=(eml[119]),
Callback=function()
if not _eAKP then ynyF:Notify({Title=(eml[120]),Content=(eml[121]),Duration=(0x57//0x1d)});return end
local tjet=(0x2df-0x2df)
for YnAe,zZLF in ipairs(_eAKP:GetChildren())do
if not zZLF:IsA((eml[122]))then continue end
local wfs=zZLF:FindFirstChild((eml[123]))and zZLF.Objects:FindFirstChild((eml[124]))
if not wfs then continue end
for _JAjJf,tcQs in ipairs(wfs:GetChildren())do
local cC5=tcQs:IsA((eml[125]))and tcQs or(tcQs:IsA((eml[126]))and(tcQs:FindFirstChild((eml[127]))or tcQs:FindFirstChildWhichIsA((eml[128]))))
if cC5 and cC5:FindFirstChildOfClass((eml[129]))then
fireclickdetector(cC5:FindFirstChildOfClass((eml[130])))
tjet=jBT7({16,1,3,1,12},{(0x18-0x17)},tjet)
end
end
end
if tjet==(0x34f-0x34f)then ynyF:Notify({Title=(eml[131]),Content=(eml[132]),Duration=(0x271-0x26f)})
else ynyF:Notify({Title=(eml[133]),Content=jBT7({3,1,16,1,3,2,15,15},{(eml[134]),(eml[135])},tjet),Duration=(0x1e5-0x1e3)})end
end
})
local joLvb=kXtG:Tab({Title=(eml[136]),Icon=(eml[137])})
if _LQiL(0)~=4204559540 then error(0x8a93) end
local bGZBp,_Dz9u,bAHm=(((0x1-0x1)==0x2)),nil,(0x28a0-0x2710)
local function koP(FZ0B)
if FZ0B:GetAttribute((eml[138]))~=nil then return(eml[139])
elseif FZ0B:FindFirstChildOfClass((eml[140]))and not _kha1:GetPlayerFromCharacter(FZ0B)then return(eml[141])end
if XFTMZ and FZ0B:IsDescendantOf(XFTMZ)then return(eml[142])end
if _LQiL(1)~=691488580 then error(0x17bc) end
return nil
end
if _LQiL(2)~=1351427841 then error(0x3382) end
local function _yFD0j()
if((_Xot(1054,2290,2)%65)>=0x41)then end
if bGZBp then return end
if _LQiL(3)~=3515056290 then error(0xdf66) end
bGZBp=(((2-1)==0x1))
_Dz9u=task.spawn(function()
while bGZBp do
if not HgfV.Character:FindFirstChildOfClass((eml[143]))then hiK3U()end
task.wait((0.1+0x0))
if bGZBp and HgfV.Character and HgfV.Character:FindFirstChild((eml[144]))then
local ODMgS=HgfV.Character.HumanoidRootPart.Position
local _pCiAT={}
for _UyM,sdt4 in ipairs(workspace:GetDescendants())do
if not bGZBp then break end
if sdt4:IsA((eml[145]))then
local OXip=sdt4:FindFirstChild((eml[146]))or sdt4 .PrimaryPart
if OXip and(OXip.Position-ODMgS).Magnitude<=bAHm then
local hzFO=koP(sdt4)
if hzFO and not _pCiAT[sdt4]then
_pCiAT[sdt4]=((1<2))
_I8rZV=jBT7({16,1,3,1,12},{((1+0x127)-0x127)},_I8rZV)
pcall(function()PIqZc:FireServer(sdt4,hzFO,_I8rZV)end)
end
end
end
end
end
end
_Dz9u=nil
end)
ynyF:Notify({Title=(eml[147]),Content=(eml[148]),Duration=(0x257-0x255)})
end
local function eqNr()
bGZBp=(((1+1)==0x1))
if _Dz9u then _Dz9u=nil end
if((_Xot(1790,3839,6)%45)>=0x2d)then end
ynyF:Notify({Title=(eml[149]),Content=(eml[150]),Duration=(0x338-0x336)})
end
if _LQiL(4)~=3182902478 then error(0x7f58) end
joLvb:Toggle({
Title=(eml[151]),
Desc=(eml[152]),
Value=((2<1)),
Callback=function(_EvK4)if _EvK4 then _yFD0j()else eqNr()end end
})
joLvb:Slider({
Title=(eml[153]),
Desc=(eml[154]),
Step=(0xdc-0xd2),
Value={Min=(0x88-0x56),Max=(0x1f40//0x4),Default=(0x1770//0xf)},
Callback=function(_jvh)bAHm=_jvh end
})
local YE5,_S5fK,_n6gja=(((1+1)==0x1)),nil,(0x320-0x190)
local function UJBs()
if YE5 then return end
if _LQiL(0)~=4204559540 then error(0x353b) end
YE5=((not(0x1==0x0)))
if _LQiL(1)~=691488580 then error(0x2b5f) end
_S5fK=task.spawn(function()
while YE5 do
if not HgfV.Character:FindFirstChildOfClass((eml[155]))then hiK3U()end
task.wait((0.1*2/2))
if YE5 and HgfV.Character and HgfV.Character:FindFirstChild((eml[156]))then
local qtY=HgfV.Character.HumanoidRootPart.Position
local zxt6t={}
for pfHSX,_TX9 in ipairs(workspace:GetDescendants())do
if not YE5 then break end
if _TX9:IsA((eml[157]))and _TX9:GetAttribute((eml[158]))~=nil then
local KKfu=_TX9 .PrimaryPart or _TX9:FindFirstChildWhichIsA((eml[159]))
if KKfu and(KKfu.Position-qtY).Magnitude<=_n6gja and not zxt6t[_TX9]then
zxt6t[_TX9]=((1<2))
_I8rZV=jBT7({16,1,3,1,12},{(0x25-0x24)},_I8rZV)
pcall(function()PIqZc:FireServer(_TX9,(eml[160]),_I8rZV)end)
end
end
end
end
end
_S5fK=nil
end)
if((_Xot(2886,1197,2)%26)>=0x1a)then end
ynyF:Notify({Title=(eml[161]),Content=(eml[162]),Duration=(0xc3-0xc1)})
end
if(((_Xot(1232,174,2)%44)==0xd))then end
local function QDN4s()
if _LQiL(2)~=1351427841 then error(0x933d) end
YE5=(((0x1-0x1)==0x2))
if((_Xot(3708,2413,5)%88)>=0x58)then end
if _S5fK then _S5fK=nil end
ynyF:Notify({Title=(eml[163]),Content=(eml[164]),Duration=((2+0xec)-0xec)})
end
joLvb:Toggle({
Title=(eml[165]),
Desc=(eml[166]),
Value=((not(0x0==0x0))),
Callback=function(_sjy)if _sjy then UJBs()else QDN4s()end end
})
if(((_Xot(1509,1082,2)%33)==0x19))then end
joLvb:Slider({
Title=(eml[167]),
Desc=(eml[168]),
Step=(0xaa-0xa0),
Value={Min=(0x2*0x2+0x2e),Max=(0xdac0//0x1c),Default=(0x217-0x87)},
Callback=function(TvLo)_n6gja=TvLo end
})
if _LQiL(3)~=3515056290 then error(0x2ebb) end
local R9y=kXtG:Tab({Title=(eml[169]),Icon=(eml[170])})
R9y:Toggle({
Title=(eml[171]),
Desc=(eml[172]),
Value=((not(0x0==0x0))),
Callback=function(ppp2)
t2as2=ppp2
if ppp2 then T6hH()else e1B()end
end
})
R9y:Toggle({
Title=(eml[173]),
Desc=(eml[174]),
Value=((2<1)),
Callback=function(OG4P2)
_cJlv=OG4P2
if OG4P2 then _f6y()else _cUthD()end
end
})
if(((_Xot(3406,368,2)%11)==0x5))then end
local yoWeE=kXtG:Tab({Title=(eml[175]),Icon=(eml[176])})
if _LQiL(4)~=3182902478 then error(0xa53a) end
yoWeE:Button({
Title=(eml[177]),
Desc=(eml[178]),
Callback=function()
if U8gw8:FindFirstChild((eml[179]))then U8gw8:FindFirstChild((eml[180])):Destroy()end
if U8gw8:FindFirstChild((eml[181]))then U8gw8:FindFirstChild((eml[182])):Destroy()end
ynyF:Notify({Title=(eml[183]),Content=(eml[184]),Duration=(0x16d-0x16b)})
end
})
if(((_Xot(1362,2105,6)%22)==0x10))then end
local WErqW,_CIU,vmSz,_diNX,xOt=U8gw8 .Brightness,U8gw8 .Ambient,U8gw8 .OutdoorAmbient,U8gw8 .FogEnd,nil
if((_Xot(312,421,3)%72)>=0x48)then end
local LKaJh=U8gw8:FindFirstChild((eml[185]))
if _LQiL(0)~=4204559540 then error(0x5a85) end
if LKaJh then xOt=LKaJh.Density end
if(((_Xot(837,589,2)%34)==0x15))then end
yoWeE:Toggle({
Title=(eml[186]),
Desc=(eml[187]),
Value=(((1+1)==0x1)),
Callback=function(_Gk4N)
if _Gk4N then
WErqW,_CIU,vmSz,origFogEnd=U8gw8 .Brightness,U8gw8 .Ambient,U8gw8 .OutdoorAmbient,U8gw8 .FogEnd
if U8gw8:FindFirstChild((eml[188]))then xOt=U8gw8:FindFirstChild((eml[189])).Density end
U8gw8 .Brightness=((3+0x4c)-0x4c)
U8gw8 .Ambient=Color3 .new(((1+0x2d4)-0x2d4),(0x163-0x162),(0x1c4-0x1c3))
U8gw8 .OutdoorAmbient=Color3 .new((0x11c-0x11b),(0x262-0x261),(0x173-0x172))
U8gw8 .FogEnd=(0xc3500//0x8)
if U8gw8:FindFirstChild((eml[190]))then U8gw8:FindFirstChild((eml[191])).Density=((0+0x318)-0x318)end
else
U8gw8 .Brightness,U8gw8 .Ambient,U8gw8 .OutdoorAmbient,U8gw8 .FogEnd=WErqW,_CIU,vmSz,_diNX
if U8gw8:FindFirstChild((eml[192]))and xOt then U8gw8:FindFirstChild((eml[193])).Density=xOt end
end
end
})
if _LQiL(1)~=691488580 then error(0x688c) end
yoWeE:Button({
Title=(eml[194]),
Desc=(eml[195]),
Callback=function()
settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
U8gw8 .FogEnd=(9000000000.0*1.0)
for XzQ,dM7 in ipairs(workspace:GetDescendants())do
if dM7:IsA((eml[196]))or dM7:IsA((eml[197]))then
dM7 .Material=Enum.Material.SmoothPlastic
dM7 .Reflectance=(0x0-0x0)
elseif dM7:IsA((eml[198]))or dM7:IsA((eml[199]))then dM7 .Transparency=(0x21f-0x21e)
elseif dM7:IsA((eml[200]))or dM7:IsA((eml[201]))then dM7 .Enabled=(((0x1-0x1)==0x2))end
end
ynyF:Notify({Title=(eml[202]),Content=(eml[203]),Duration=((2+0x37b)-0x37b)})
end
})
if((_Xot(395,700,6)%94)>=0x5e)then end
local sbS,VpaN,H4Zc=(((0x1-0x1)==0x2)),nil,nil
yoWeE:Toggle({
Title=(eml[204]),
Desc=(eml[205]),
Value=((not(0x0==0x0))),
Callback=function(WPDDx)
sbS=WPDDx
if WPDDx then
if not _eAKP then ynyF:Notify({Title=(eml[206]),Content=(eml[207]),Duration=(0x21-0x1e)});return end
H4Zc=_eAKP.ChildAdded:Connect(function(Qrzz)
VpaN=Qrzz
ynyF:Notify({Title=(eml[208]),Content=(eml[209])..Qrzz.Name,Duration=(0x2bd-0x2ba)})
end)
ynyF:Notify({Title=(eml[210]),Content=(eml[211]),Duration=((2+0x195)-0x195)})
else
if H4Zc then H4Zc:Disconnect();islandMonitorConnection=nil end
ynyF:Notify({Title=(eml[212]),Content=(eml[213]),Duration=(0x25b-0x259)})
end
end
})
if _LQiL(2)~=1351427841 then error(0xb182) end
yoWeE:Button({
Title=(eml[214]),
Desc=(eml[215]),
Callback=function()
if not sbS then ynyF:Notify({Title=(eml[216]),Content=(eml[217]),Duration=(0x4c//0x26)});return end
if not VpaN or not VpaN.Parent then ynyF:Notify({Title=(eml[218]),Content=(eml[219]),Duration=(0x32//0x19)});return end
HcV(VpaN,(0x69//0x15))
ynyF:Notify({Title=(eml[220]),Content=(eml[221])..VpaN.Name,Duration=(0x1ff-0x1fd)})
end
})
