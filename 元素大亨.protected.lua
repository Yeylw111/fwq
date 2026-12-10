--[[ This file is protected by ylw ]]
local ym={}
ym[1],ym[2],ym[3]=string.byte,string.char,table.concat
ym[4]=(function()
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
ym[6]=function(s)
local h=0
for i=1,#s do h=(h*131+ym[1](s,i))%0x100000000 end
return h%0x100000000
end
ym[5]={}
do local t="ctYqWsDfGXAVezRb" for i=1,#t do ym[5][ym[1](t,i)]=i-1 end end
ym[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=ym[2](ym[4](ym[5][ym[1](s,i*2-1)]*16+ym[5][ym[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=ym[2]((ym[5][ym[1](s,i*2-1)]*16+ym[5][ym[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=ym[4](ym[5][ym[1](s,i*2-1)]*16+ym[5][ym[1](s,i*2)],(k*j)%256) o[j]=ym[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=ym[2]((ym[5][ym[1](s,i*2-1)]*16+ym[5][ym[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=ym[2](ym[4](ym[5][ym[1](s,i*2-1)]*16+ym[5][ym[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=ym[5][ym[1](s,i*2-1)]*16+ym[5][ym[1](s,i*2)] o[j]=ym[2]((255-((e-(k+j*9)%256))%256)) end
end
return ym[3](o)
end
ym[8]={((ym[7]("GsGRfqDWsYtWtWDfYfcqtGsYRRbbzfzGeGAG",(0xe0),1)) .. (ym[7]("XGGXDYDDWYWtssqeqccetVsYRAbXeRXbRWAb",(0xe0),1)) .. (ym[7]("XWXDfcYstctbtWDsfAtccAtAbAVXeVzszeAR",(0xe0),1)) .. (ym[7]("XRzsDAfsWGWctWYsqWcVctsYbzRRzf",(0xe0),1))),((ym[7]("DbsssWYeffqztW",(0x16),1))),((ym[7]("ebzqVeVt",(0x1e),6))),((ym[7]("VDAWAAWAXefR",(0x15),2))),((ym[7]("zqeXzcAcbqVXGG",(0x92),1))),((ym[7]("bYbXbWRVRXAVXVXDeXeDeeVVeqAVfYAYAXAYsbGWGVXAGGGRWqqRqXqYDG",(0x71),4)) .. (ym[7]("bqRDRbAARGzYRqXDzWeYVReDfzVtAXAcXRAGsbXGGfGAGAWDfVfADXDADq",(0x71),4)) .. (ym[7]("RXRXRbbYRWzzzVeGeDVeGXGAGffbfWfWfqDzDWDcsXsqssWsGYfVDb",(0x71),4))),((ym[7]("RXzXRtbs",(0x31),6))),((ym[7]("bRbtXDADAzGqXYDq",(0x9e),1))),((ym[7]("qAYVtRtYcftbcWRVRVce",(0x46),6))),((ym[7]("RfRWRWzfzqezVqzseAVs",(0x2),6))),((ym[7]("GRGtftDRDYsGDYqcWfscWccb",(0xc6),2))),((ym[7]("RAbRbzbsAAzRRs",(0x5d),4))),((ym[7]("sAWAVRRAAVcRXXcGWR",(0x20),3)) .. (ym[7]("VARGXRWVYVRRcVAAfR",(0x20),3))),((ym[7]("bDAWzAVAqesctD",(0xc8),1))),((ym[7]("qAWsDGYWtAsWcGtsWtzDztYA",(0x3e),2))),((ym[7]("XGezDssccqbRbb",(0xcd),3))),((ym[7]("WqsDeXAsbcVDXczGfGDzeYDXGeAz",(0xc1),2))),((ym[7]("VRbtXGRfAYbteeXY",(0x8e),1))),((ym[7]("AfXVXYGVGRGWXc",(0xab),6))),((ym[7]("bVXDGbRRVDXzzzXfXsezXRGf",(0xe5),4))),((ym[7]("cVbscf",(0x86),2))),((ym[7]("sDYccYsYqX",(0x57),5)) .. (ym[7]("YcstcVqAsG",(0x57),5)) .. (ym[7]("qWcfsctcYA",(0x57),5)) .. (ym[7]("sWqVtW",(0x57),5))),((ym[7]("bsGVVRRsAVXRXYqXteRc",(0xc5),3))),((ym[7]("GVfGRDWWYtYtqRfeeAGV",(0xae),3))),((ym[7]("RAAVVsXGGVGXfV",(0xad),1))),((ym[7]("WXWcqbWsqAYDczYtYtbf",(0x9e),2))),((ym[7]("VeXbGAGc",(0x73),5)) .. (ym[7]("AcGYXbGf",(0x73),5)) .. (ym[7]("XzVbGAGc",(0x73),5)) .. (ym[7]("XbGsGeXf",(0x73),5))),((ym[7]("RWADAcVtGq",(0xa9),1)) .. (ym[7]("zsAYAWVGGR",(0xa9),1)) .. (ym[7]("RsVfVbAbGV",(0xa9),1)) .. (ym[7]("ztAD",(0xa9),1))),((ym[7]("qGqstetcczbGbzztzVzVbDbD",(0x3d),1)) .. (ym[7]("DsDDsYWcWfVVAbXzGcGRbWRG",(0x3d),1))),((ym[7]("bRzczezW",(0x8b),1))),((ym[7]("WRqXWAYRqVqDYqYz",(0x1f),4)) .. (ym[7]("WsqVcebebfbWbWRA",(0x1f),4)) .. (ym[7]("tscfcXcsbAbWbDRA",(0x1f),4))),((ym[7]("fsWVbDVfXbeW",(0xaa),3))),((ym[7]("bRAfWbfDebtDqb",(0x18),3)) .. (ym[7]("VVDYGAeqcRADsb",(0x18),3)) .. (ym[7]("zVGqqVbqWVqqcV",(0x18),3)) .. (ym[7]("zVeqWVsqWVWqDV",(0x18),3))),((ym[7]("ADYAzbYY",(0x44),3))),((ym[7]("fbDbXWVYDWszsDqRsY",(0x9d),6))),((ym[7]("DDfGRDzffzGW",(0x1a),3))),((ym[7]("tWADAteDVsVsAqzfRz",(0xef),1)) .. (ym[7]("tAGYVbesVAVzAYzWzX",(0xef),1))),((ym[7]("ztffffetGqfR",(0x13),4))),((ym[7]("YsYGzDYsbtVe",(0x98),6)) .. (ym[7]("tbYqzWcbbeVA",(0x98),6)) .. (ym[7]("tscezsYRcbVX",(0x98),6)) .. (ym[7]("YccezfYqYtVA",(0x98),6))),((ym[7]("DRfefbfefeDGWqDbsXszsR",(0xdf),4))),((ym[7]("fWDzXbWXqzGV",(0x9b),2))),((ym[7]("GbbcesXWbeeDXRbDqtAWzs",(0x33),5)) .. (ym[7]("cectcccDtcqzcztVRbbc",(0x33),5))),((ym[7]("sDqtqGqqtfYVRe",(0x26),1)) .. (ym[7]("WAqqqXqbtsczzR",(0x26),1)) .. (ym[7]("WcqcYGqDcV",(0x26),1))),((ym[7]("tGGqGGecVGAc",(0xf1),1))),((ym[7]("cYWqVqRDXsXbzcezzX",(0xda),1)) .. (ym[7]("ctfRGtRDXGXscbDY",(0xda),1))),((ym[7]("YeDGfRqADtfz",(0xe3),5))),((ym[7]("WqYccDstqGYesVWAWqYR",(0xd4),5)) .. (ym[7]("YGtqsWtccDsYcXDsbXRD",(0xd4),5))),((ym[7]("eDRRRtzczGzWeXVb",(0x7d),4))),((ym[7]("ccYVVYAzcsAz",(0x29),3)) .. (ym[7]("VtqVsYsRtWVb",(0x29),3)) .. (ym[7]("RqseWWYe",(0x29),3))),((ym[7]("DGsGsfYDqAcRcftb",(0x13),1))),((ym[7]("VqVqccVAVARR",(0xff),2))),((ym[7]("etGXAzzDGDVzzeVWGbAfbzeVARRD",(0x92),5)) .. (ym[7]("AWebGsVqzWVeGbzAVbeqAAbWefAV",(0x92),5)) .. (ym[7]("XcXGeGVtAbzcXWXRzXzseRAcbDRY",(0x92),5))),((ym[7]("AtzebtGVbttf",(0x3a),1))),((ym[7]("ztAzVDAGbRRAAebVbzVfesbfVeeAeX",(0x1a),5))),((ym[7]("AcGcDbDRfYWDsbYf",(0xdb),1))),((ym[7]("ReGXGezefeGe",(0xf5),4))),((ym[7]("ctfzDDtGWRsAteWVWzRfGWXWRzAqVq",(0xf2),5))),((ym[7]("RczXRtRXeVVWVzzq",(0xd),6))),((ym[7]("AqVzeAVfXzAXVsVY",(0x9a),4))),((ym[7]("AfGXDWffWzsbsWYR",(0xe2),1))),((ym[7]("GDzRYDVRbDVRAfbe",(0x78),3))),((ym[7]("zXzfzDeRVAVbecGe",(0x3d),2))),((ym[7]("sbWDbbXDzRRDfz",(0x58),3))),((ym[7]("VWzAVqeYeqecVs",(0x8b),4))),((ym[7]("eAAWAWAYbGeV",(0x16),1))),((ym[7]("cVVeesbeXAeA",(0xd6),4)) .. (ym[7]("cAAGeVbeAsef",(0xd6),4)) .. (ym[7]("cAAfzDbRzcAG",(0xd6),4)) .. (ym[7]("ceeGADbAeVXf",(0xd6),4)) .. (ym[7]("cXzVzt",(0xd6),4))),((ym[7]("RRAeAVbA",(0x7e),3)) .. (ym[7]("VRRecAXG",(0x7e),3)) .. (ym[7]("VbGecAsV",(0x7e),3)) .. (ym[7]("VbszRAfV",(0x7e),3))),((ym[7]("ARtYGDbAXbRc",(0x64),3)) .. (ym[7]("tbcYDDcXGRbY",(0x64),3)) .. (ym[7]("zfcVzRDt",(0x64),3))),((ym[7]("GRGfGcDGfe",(0xc7),6))),((ym[7]("bsbsecXYzcefVReDAY",(0x48),2))),((ym[7]("GDGGDAVfDzAsWGWWqe",(0xa2),6)) .. (ym[7]("GcGWfRDADXsGXeWbWt",(0xa2),6))),((ym[7]("XDAYVRGbXeYDsWssWq",(0xb8),1))),((ym[7]("eRGRGYVeDqsf",(0x15),4))),((ym[7]("RRVeXfeGVbebVeRb",(0xf9),1)) .. (ym[7]("VtbDAbVVDXqfqscY",(0xf9),1)) .. (ym[7]("DqqqDfsGsWAtzRRt",(0xf9),1)) .. (ym[7]("RRXcXzeYGDeD",(0xf9),1))),((ym[7]("AeXeqbfsDsYt",(0x1),6))),((ym[7]("YsDsWXYAfAsXqcscDVqVWsfRctWDWetXDfDbttsqscRzVX",(0xe0),5)) .. (ym[7]("WbYqfRfRYfssfbqzstfDcDWYDDczfXsGAtXfXRXXVzDzft",(0xe0),5))),((ym[7]("ccfGfDtAsAsf",(0x73),5))),((ym[7]("zqAeGczVeDbbAYRRbeVGRfbqDqfe",(0x99),5))),((ym[7]("AqzAebGXbqtX",(0x38),1))),((ym[7]("zbbtbWbqzV",(0x45),5)) .. (ym[7]("RYRWVqfqYR",(0x45),5)) .. (ym[7]("qbfscqqXfR",(0x45),5)) .. (ym[7]("tXqG",(0x45),5))),((ym[7]("sfqDsVqzDbDz",(0xa4),1))),((ym[7]("fcDtsYVsXWDW",(0x41),3)) .. (ym[7]("bGDRfbXzGccD",(0x41),3)) .. (ym[7]("ebWzVzXAYV",(0x41),3))),((ym[7]("VGzGVzeWVbVXVX",(0x97),4))),((ym[7]("zscqbzbGRRRGRG",(0x68),4))),((ym[7]("zAzWzYeVesGV",(0x42),2))),((ym[7]("XDbDXfRW",(0x60),3)) .. (ym[7]("eDVDqDGD",(0x60),3)) .. (ym[7]("efzDqDWs",(0x60),3)) .. (ym[7]("efcfzDDs",(0x60),3))),((ym[7]("VcsbzbGeAzYAGAcXVV",(0xaf),3))),((ym[7]("RqcAcYbzbtRAbDReRA",(0x5b),4))),((ym[7]("YXbAfeWRYcVYXD",(0xa2),3))),((ym[7]("cRcXccAVVYYzcsYz",(0xa9),3)) .. (ym[7]("cbVGRcWGRqczAWGe",(0xa9),3))),((ym[7]("RAscDWRAteDsYGebsYYXseGt",(0xa5),3))),((ym[7]("DsGbfXGffq",(0xd9),4))),((ym[7]("fAcfDttb",(0x9b),3)) .. (ym[7]("YAWfecfz",(0x9b),3)) .. (ym[7]("YVYfecVR",(0x9b),3)) .. (ym[7]("YVbDYcXR",(0x9b),3))),((ym[7]("DXqVXeARWtfttszfcGfAYeWbYceqbf",(0xf2),3))),((ym[7]("bsztAfVWGWGc",(0xa4),1))),((ym[7]("bebWbGRqzYbD",(0x36),6)) .. (ym[7]("bfbqRAbRRqzs",(0x36),6)) .. (ym[7]("RszRRDRR",(0x36),6))),((ym[7]("YGWtYbYDqqqcYGtD",(0x27),4))),((ym[7]("ztbtRXbYRRRG",(0x6d),4))),((ym[7]("WefWWeWsqf",(0x2),1))),((ym[7]("cfbYRtcs",(0x45),6)) .. (ym[7]("cWbDRfzb",(0x45),6)) .. (ym[7]("bWbcRfbV",(0x45),6)) .. (ym[7]("bWRzbsbz",(0x45),6))),((ym[7]("qcYstVtDtYRXcVbbRzRAzbRfzfzqAA",(0x53),2))),((ym[7]("XVAqVWVzVtGz",(0x68),5)) .. (ym[7]("VAVYGVVqVcXD",(0x68),5)) .. (ym[7]("GqVfAVAG",(0x68),5))),((ym[7]("eVzARW",(0x7d),4))),((ym[7]("bRRAbYRszsAe",(0x62),2))),((ym[7]("GqtqAYqWbDzt",(0xbf),3))),((ym[7]("bfDWzqcRDAbAXGAcRDstcDzzzbce",(0x52),3)) .. (ym[7]("eqDtzGfztXtRssffeWfcczbAGG",(0x52),3))),((ym[7]("VbbfRXXsYsqG",(0x49),1))),((ym[7]("YtsDDfqDsADGqesWDb",(0x62),5)) .. (ym[7]("YqfYDcqsDessqRsRDD",(0x62),5))),((ym[7]("qDYDWfXDGs",(0xb0),3))),((ym[7]("stRbzRXfqtfA",(0xe4),3))),((ym[7]("GWWDqffWYDYzDDczYqsfccYsXefz",(0x5d),4))),((ym[7]("VDXARRXYGqzA",(0xed),2))),((ym[7]("zqXYfsVVsAWAAG",(0xb9),2)) .. (ym[7]("AteGDeGRVYfAsb",(0xb9),2)) .. (ym[7]("XXfqetssGAAefY",(0xb9),2))),((ym[7]("YAcRDYcDbfWR",(0x61),2))),((ym[7]("RtWefWWAXqAAWf",(0xc9),3)) .. (ym[7]("cWRGRWVbtsAXqc",(0xc9),3)) .. (ym[7]("AsebfqtbcqeeRY",(0xc9),3))),((ym[7]("VtXWDRYzXcDY",(0xc),3))),((ym[7]("eczqWstYDetbcqssRbRXqbcscqYA",(0x3e),2))),((ym[7]("GzbYcsfAtettseWeWecGDRWf",(0x5e),1))),((ym[7]("XzVtVtAR",(0x67),5))),((ym[7]("eGbXGVRAzffYADVVsfAVAVqX",(0x1a),6))),((ym[7]("eRVzzYAAzDbD",(0x1b),1))),((ym[7]("XDeteVXsbb",(0x38),5)) .. (ym[7]("bAXcbYzsXX",(0x38),5)) .. (ym[7]("bXbDXtbbeY",(0x38),5)) .. (ym[7]("WXsD",(0x38),5))),((ym[7]("ssWWDcctfRDGRzXYAszAVebt",(0xb0),1))),((ym[7]("bbzXtcAYVcGVtGRfsYfYbeqz",(0x43),3))),((ym[7]("feXcGeXs",(0xcb),4))),((ym[7]("fXqsYRWctDcYsGqWYGsbcfDD",(0x4e),5))),((ym[7]("RRbGteVGVzcsecAsbtVYGezA",(0xee),2))),((ym[7]("bGGsGDAqbtbXGVzYYDfttzYt",(0x12),1))),((ym[7]("qcbqVXRszGXRRzzVGYeYeYDA",(0x48),6))),((ym[7]("sDDqGfqAtWfDYRcXszYettWA",(0x5c),2))),((ym[7]("YVsGWVqcWbWVqADGfAccDGsq",(0xe5),5))),((ym[7]("DDDVDqfq",(0xb7),6))),((ym[7]("WfqbtqYRWYWVAYXeDzfYDDsRWA",(0x95),1))),((ym[7]("cAGYVzsGtWDRYfeDWAAfsG",(0x16),3)) .. (ym[7]("sDGbeRDcGzqcqqzXfYfb",(0x16),3))),((ym[7]("ftAbYzVGWzWAeVqXAA",(0x9f),3))),((ym[7]("eqAcVVeVVVAV",(0x91),5))),((ym[7]("ffeefsDfVDGtstAWDfDsGe",(0xa0),2)) .. (ym[7]("zWXsDbVzGfGqAGfXqGXDYf",(0xa0),2)) .. (ym[7]("sqWftqYbYAtzcfsDqV",(0xa0),2))),((ym[7]("eWGcGceRXfXGzDVeADzWVebb",(0x8f),5))),((ym[7]("ecbeecef",(0x7f),1))),((ym[7]("XDDbztXVXsVGfWWbAqDtqfXt",(0xa2),2))),((ym[7]("VGXebcXWGsze",(0xef),2))),((ym[7]("WWqRDeqDDAWs",(0x9f),1)) .. (ym[7]("WXcYfeqADcWz",(0x9f),1)) .. (ym[7]("WXcRfWqDfcWY",(0x9f),1)) .. (ym[7]("WVYzDR",(0x9f),1))),((ym[7]("VAzGeDXeceqVWDqXceYRWbDfcfDXVX",(0x45),1))),((ym[7]("Dztcqssfqssq",(0x7e),1))),((ym[7]("WfReYtqDzYcWtRVW",(0x94),6)) .. (ym[7]("bDYtqfzfqttqVeRD",(0x94),6)) .. (ym[7]("qqqRRYttYfeXbqRs",(0x94),6))),((ym[7]("Wszbbzqqzq",(0x9e),4)) .. (ym[7]("csqRRfcWqY",(0x9e),4)) .. (ym[7]("bGzRqAzfbY",(0x9e),4)) .. (ym[7]("WYRVzW",(0x9e),4))),((ym[7]("bYbfRbbb",(0x43),6))),((ym[7]("XDceqYWc",(0x71),1)) .. (ym[7]("bWYqfRqt",(0x71),1)) .. (ym[7]("eGDYcqYq",(0x71),1)) .. (ym[7]("XftXYXWY",(0x71),1)) .. (ym[7]("zcqA",(0x71),1))),((ym[7]("qDzqzDYDeDzD",(0xab),4))),((ym[7]("qteVRXtbVbzGtt",(0xb2),4)) .. (ym[7]("zzbAYGzsVVtXVz",(0xb2),4)) .. (ym[7]("bAYVRzRVtARfzz",(0xb2),4)) .. (ym[7]("YRzWRRYteXzG",(0xb2),4))),((ym[7]("zRVtXqqeDDfbYWsXDRcAqesDRe",(0xcc),6)) .. (ym[7]("GDXeqeXGfXYqfGDAcXfqDADs",(0xcc),6))),((ym[7]("ffsVAbsqWWXV",(0xae),2))),((ym[7]("GXYqWtfftfqcDX",(0x5a),4)) .. (ym[7]("qssYGcYztqRAbY",(0x5a),4)) .. (ym[7]("tWcbfzYctDDbtz",(0x5a),4)) .. (ym[7]("YsGsYXWqfYqbqs",(0x5a),4)) .. (ym[7]("GDYeWDfXYtqc",(0x5a),4))),((ym[7]("fqczYVDtcttAsqbetX",(0x70),4)) .. (ym[7]("fWYtcfDtYscbsWtDtW",(0x70),4))),((ym[7]("AteYzzVszXeX",(0xa2),5))),((ym[7]("eYXXRWXbfAeRGeDYVe",(0xcd),2)) .. (ym[7]("VzVqRsXWXReRDGfDVz",(0xcd),2)) .. (ym[7]("VWXXRsADGceRXWXYVX",(0xcd),2))),((ym[7]("GssGqffV",(0x5a),4)) .. (ym[7]("YttzfVWA",(0x5a),4)) .. (ym[7]("YtGYWqqq",(0x5a),4)) .. (ym[7]("GssWWWff",(0x5a),4)) .. (ym[7]("Dctb",(0x5a),4))),((ym[7]("sfWtWXYRsYDtqGWVDWqRDWfc",(0xde),5))),((ym[7]("qsWXWsWR",(0x12),4))),((ym[7]("GRWbYXff",(0x8b),2)) .. (ym[7]("YAGGWtYD",(0x8b),2)) .. (ym[7]("sDqXfbtR",(0x8b),2)) .. (ym[7]("GVsqqGfV",(0x8b),2)) .. (ym[7]("YXWV",(0x8b),2))),((ym[7]("qVcXzsbzcGVsRectXzbtbtfb",(0x60),6))),((ym[7]("AAAeGGXG",(0xbf),1))),((ym[7]("zezAfzesXWDt",(0x3f),6))),((ym[7]("bAtbbtqs",(0x53),3))),((ym[7]("zAAXGAzGGDzYAezfbGAfzDzV",(0x18),5))),((ym[7]("AYARWAXDXsYR",(0xc),6))),((ym[7]("sfDVWVcRfAVYRWXzAAzq",(0xb2),1)) .. (ym[7]("YVsqqeWGfbRDGsGAeGGG",(0xb2),1)) .. (ym[7]("qqXRVGGtXDWYDYDReYGq",(0xb2),1)) .. (ym[7]("czYXDXsftWVVAf",(0xb2),1)))}
ym[9]=function(_cI,KN,...)
local vaR={}
local ptc=0
local kpj={...}
local Pd=1
while Pd<=#_cI do
local KEj=_cI[Pd]
if KEj==9 then Pd=Pd+1 ptc=ptc+1 vaR[ptc]=KN[_cI[Pd]]
elseif KEj==2 then Pd=Pd+1 ptc=ptc+1 vaR[ptc]=kpj[_cI[Pd]]
elseif KEj==8 then ptc=ptc-1 vaR[ptc]=vaR[ptc]+vaR[ptc+1]
elseif KEj==16 then ptc=ptc-1 vaR[ptc]=vaR[ptc]-vaR[ptc+1]
elseif KEj==5 then ptc=ptc-1 vaR[ptc]=vaR[ptc]*vaR[ptc+1]
elseif KEj==7 then ptc=ptc-1 vaR[ptc]=vaR[ptc]/vaR[ptc+1]
elseif KEj==3 then ptc=ptc-1 vaR[ptc]=vaR[ptc]%vaR[ptc+1]
elseif KEj==15 then ptc=ptc-1 vaR[ptc]=vaR[ptc]//vaR[ptc+1]
elseif KEj==12 then ptc=ptc-1 vaR[ptc]=vaR[ptc]^vaR[ptc+1]
elseif KEj==10 then ptc=ptc-1 vaR[ptc]=vaR[ptc]..vaR[ptc+1]
elseif KEj==14 then ptc=ptc-1 vaR[ptc]=vaR[ptc]==vaR[ptc+1]
elseif KEj==18 then ptc=ptc-1 vaR[ptc]=vaR[ptc]~=vaR[ptc+1]
elseif KEj==4 then ptc=ptc-1 vaR[ptc]=vaR[ptc]<vaR[ptc+1]
elseif KEj==11 then ptc=ptc-1 vaR[ptc]=vaR[ptc]<=vaR[ptc+1]
elseif KEj==19 then ptc=ptc-1 vaR[ptc]=vaR[ptc]>vaR[ptc+1]
elseif KEj==1 then ptc=ptc-1 vaR[ptc]=vaR[ptc]>=vaR[ptc+1]
elseif KEj==13 then vaR[ptc]=-vaR[ptc]
elseif KEj==6 then vaR[ptc]=not vaR[ptc]
elseif KEj==17 then vaR[ptc]=#vaR[ptc]
end
Pd=Pd+1
end
return vaR[ptc]
end
do
local ok3,b=pcall(function() return ym[1]("A",1)==65 and ym[2](66)=="B" and ym[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xb1c9) end
end
ym[10]={"ab08792f46bf9573dac8155d68","665cfbd763433f","a574a53f94f2a","0184774c8dbc56b40eca0f5dd1","67ecc0d76528a6efad9d"}
if ym[6](ym[10][1])~=26769824 or ym[6](ym[10][2])~=2453105492 or ym[6](ym[10][3])~=3668379034 or ym[6](ym[10][4])~=2167470729 or ym[6](ym[10][5])~=142575896 then error(0xcb6e) end
ym[11]=loadstring or load
local _Bha=(ym[11])(game:HttpGet((ym[8][1])))()
local NbD3Z=_Bha:CreateWindow({
Title=(ym[8][2]),
Icon=(ym[8][3]),
Author=(ym[8][4]),
Folder=(ym[8][5]),
Background=(ym[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x2e6-0xa2),(0x3b9-0x1ed)),
Transparency=(0.0*1.0),
Theme=(ym[8][7]),
SideBarWidth=(0x1c20-0x1b58),
ScrollBarEnabled=((1<2)),
})
local _iz9=NbD3Z.UIElements.Main
if(((711*702+3)%87)==0x4b)then end
if _iz9 then
local QPGXy=Instance.new((ym[8][8]))
if ym[6](ym[10][1])~=26769824 then error(0xfe86) end
QPGXy.Name=(ym[8][9])
if(((3215*3697+6)%24)==0x9)then end
QPGXy.Thickness=(1.5+0x0)
if ym[6](ym[10][2])~=2453105492 then error(0x3be8) end
QPGXy.Color=Color3.fromRGB((0xb*0x2+0x26),((150+0x2dc)-0x2dc),(0x26*0x6+0x1b))
QPGXy.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2501*3795+3)%91)>=0x5b)then end
local _gxf=Instance.new((ym[8][10]))
_gxf.Name=(ym[8][11])
if ym[6](ym[10][3])~=3668379034 then error(0xecda) end
_gxf.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x377)-0x377),Color3.fromRGB((0x708-0x640),((235+0x351)-0x351),(0x1fe-0xff))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB(((120+0x25c)-0x25c),(0x3d3-0x315),(0x19*0xa+0x5))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x1f*0x1+0x9),(0x21c-0x19a),(0x12b-0x2c))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x1e6-0x1d2),((70+0x2df)-0x2df),(0x1b58-0x1a90))),
ColorSequenceKeypoint.new((0x196-0x195),Color3.fromRGB(((8+0x312)-0x312),((20+0x313)-0x313),((60+0x101)-0x101)))
})
if(((380*1652+4)%51)==0xa)then end
_gxf.Enabled=((not(0x1==0x0)))
if ym[6](ym[10][4])~=2167470729 then error(0xa61a) end
_gxf.Offset=Vector2.new((0x0-0x0),(0x19a-0x19a))
QPGXy.Parent=_iz9
_gxf.Parent=QPGXy
if ym[6](ym[10][5])~=142575896 then error(0xf73a) end
task.spawn(function()
local _iTTJ=(0x7*0x2+0x1a)
while _iz9 and _iz9.Parent do
task.wait((0.01+0x0))
_gxf.Rotation=(_gxf.Rotation+_iTTJ*(0.1+0x1-0x1))%(0x1d4-0x6c)
end
end)
end
if(((4060*1280+3)%45)==0x4)then end
NbD3Z:EditOpenButton({
Title=(ym[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),((16+0x39)-0x39)),
StrokeThickness=(0x26-0x24),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x13a)-0x13a),Color3.fromRGB((0x26*0x5+0xa),(0x1e0-0xf5),(0x21*0x7+0x18))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x2c4-0x26a),(0x1694-0x15ea),(0x22dd-0x21de))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x348-0x32a),(0x10c2-0x1054),(0x19*0xa+0x5))),
ColorSequenceKeypoint.new(((1+0xc8)-0xc8),Color3.fromRGB((0x52-0x48),(0x384-0x366),(0x3*0x2+0x4a)))
}),
Draggable=((0x0==0x0)),
})
if ym[6](ym[10][1])~=26769824 then error(0xd985) end
NbD3Z:Tag({
Title=(ym[8][13]),
Color=Color3.fromHex((ym[8][14]))
})
NbD3Z:Tag({
Title=(ym[8][15]),
Color=Color3.fromHex((ym[8][16]))
})
if(((3147*2790+6)%65)==0x6)then end
NbD3Z:Tag({
Title=(ym[8][17])..os.date((ym[8][18])),
Color=Color3.fromHex((ym[8][19]))
})
if(((1138*2126+6)%74)==0x22)then end
local gPUf=NbD3Z:Tab({Title=(ym[8][20]),Icon=(ym[8][21])})
gPUf:Keybind({
Title=(ym[8][22]),
Desc=(ym[8][23]),
Value=(ym[8][24]),
Callback=function(_op7e)
NbD3Z:Toggle()
end,
})
if(((2551*1075+1)%21)==0x11)then end
local WVmfZ=game:GetService((ym[8][25]))
local _kQYJH=game:GetService((ym[8][26]))
if ym[6](ym[10][2])~=2453105492 then error(0x2a67) end
local oCo80=game:GetService((ym[8][27]))
if(((3659*1392+2)%22)==0x4)then end
local aBPm=game:GetService((ym[8][28]))
if ym[6](ym[10][3])~=3668379034 then error(0xf665) end
local _ozXm=WVmfZ.LocalPlayer
local _xi6vp={
autobuild=((0x0==0x1)),
autocollect=((not(0x0==0x0))),
autocollectcrate=((not(0x0==0x0))),
autocollectdollar=((not(0x0==0x0))),
autocollectchest=((0x0==0x1))
}
if(((2207*1383+4)%92)==0x54)then end
local MvUP=((2<1))
local _sEO=(0xf3c-0xed8)
local _cqZ8=nil
local GLT=((0+0x1e4)-0x1e4)
if ym[6](ym[10][4])~=2167470729 then error(0x3e1f) end
local D7Q=((not(0x0==0x0)))
if(((2676*2255+2)%49)==0xf)then end
local B5IA=nil
local D7Xl=((2<1))
if ym[6](ym[10][5])~=142575896 then error(0xe4bb) end
local qwX=nil
if(((2036*3630+3)%27)>=0x1b)then end
local _auQW=(0x1c0-0x1b0)
if(((1427*3942+2)%86)>=0x56)then end
local _aA9TA=nil
local v5yjt=(((0x1-0x1)==0x2))
if ym[6](ym[10][1])~=26769824 then error(0x1469) end
local j3iN=nil
if ym[6](ym[10][2])~=2453105492 then error(0x7080) end
local _BYeFe=((0+0xf5)-0xf5)
if(((253*4027+4)%13)==0x3)then end
local fmUT=(0xbd-0xbd)
if ym[6](ym[10][3])~=3668379034 then error(0x1af5) end
local _ytM=((3+0x2d3)-0x2d3)
if(((2148*4038+3)%12)>=0xc)then end
local qtriw=((2<1))
if(((405*51+3)%84)>=0x54)then end
local Kqylg=(((0x1-0x1)==0x2))
local o4B=(ym[8][29])
local _x5b=(0.75+0x0)
local CLF=nil
local _zcsjI={
[(ym[8][30])]=(ym[8][31]),
[(ym[8][32])]=(ym[8][33])
}
local estX=(ym[8][34])
if ym[6](ym[10][4])~=2167470729 then error(0xce99) end
local ETPEa={(ym[8][35])}
if(((1376*3957+4)%43)==0x22)then end
local fLduR=ETPEa[((1+0x378)-0x378)]
if(((1277*967+6)%76)==0x4b)then end
local function pjqm()
if not fLduR then
_Bha:Notify({
Title=(ym[8][36]),
Content=(ym[8][37]),
Duration=(0x2f1-0x2ef)
})
if(((3074*2853+2)%95)==0x3e)then end
return(((1+1)==0x1))
end
if game.PlaceId~=(0x16*0x1bc77629+0xb)then
_Bha:Notify({
Title=(ym[8][38]),
Content=(ym[8][39]),
Duration=(0x18-0x15)
})
return((2<1))
end
local rZT=aBPm:FindFirstChild((ym[8][40]))
if not rZT then
_Bha:Notify({
Title=(ym[8][41]),
Content=(ym[8][42]),
Duration=((3+0x1f3)-0x1f3)
})
if(((3206*2335+6)%87)==0x18)then end
return((not(0x0==0x0)))
end
local _c0Jep,u8p9=pcall(function()
rZT:FireServer((ym[8][43]),fLduR)
end)
if _c0Jep then
_Bha:Notify({
Title=(ym[8][44]),
Content=(ym[9])({9,1,2,1,10},{(ym[8][45])},fLduR),
Duration=((3+0x103)-0x103)
})
qtriw=(((2-1)==0x1))
if ym[6](ym[10][5])~=142575896 then error(0x4d8a) end
return(((2-1)==0x1))
else
_Bha:Notify({
Title=(ym[8][46]),
Content=(ym[8][47])..tostring(u8p9),
Duration=(0x2*0x1+0x1)
})
if(((2926*2261+5)%27)>=0x1b)then end
qtriw=(((1+1)==0x1))
if ym[6](ym[10][1])~=26769824 then error(0x9bea) end
return((0x0==0x1))
end
end
local function qr2j(HZfTX)
if(((953*193+1)%15)==0x6)then end
_sEO=tonumber(HZfTX)or((100+0xe3)-0xe3)
end
if(((518*1758+4)%91)>=0x5b)then end
local function JB5zF(tjFo)
if(((2971*3680+6)%88)>=0x58)then end
if MvUP and not tjFo then return end
if ym[6](ym[10][2])~=2453105492 then error(0xc254) end
MvUP=((1<2))
local Gz9b=WVmfZ.LocalPlayer
if(((3261*2874+5)%33)==0x20)then end
if not Gz9b or not Gz9b.Character then return end
if(((1073*3466+1)%56)==0xf)then end
local _v1q=Gz9b.Character:FindFirstChild((ym[8][48]))
if ym[6](ym[10][3])~=3668379034 then error(0x9653) end
if _v1q then
_v1q.AutoRotate=((0x0==0x1))
end
if _cqZ8 then
_cqZ8:Disconnect()
if ym[6](ym[10][4])~=2167470729 then error(0x9f4f) end
_cqZ8=nil
end
GLT=(0x52-0x52)
_cqZ8=_kQYJH.RenderStepped:Connect(function(_gL6X)
if not MvUP then return end
local VAJ=_ozXm.Character
if not VAJ then return end
local R97C=VAJ:FindFirstChild((ym[8][49]))
if not R97C then return end
local xTPAl=VAJ:FindFirstChild((ym[8][50]))
if xTPAl and xTPAl:GetState()==Enum.HumanoidStateType.Physics then
if _cqZ8 then
_cqZ8:Disconnect()
_cqZ8=nil
end
MvUP=(((0x1-0x1)==0x2))
if xTPAl then
xTPAl.AutoRotate=(((0x1+0x0)==0x1))
end
_Bha:Notify({
Title=(ym[8][51]),
Content=(ym[8][52]),
Duration=(0x2*0x1+0x0)
})
return
end
local c9KH=(ym[9])({2,1,2,2,5},{},_sEO,_gL6X)
GLT=(ym[9])({2,1,2,2,8,9,1,3},{(0x81*0x2+0x66)},GLT,c9KH)
local eC9w,A9hQ=pcall(function()
local _kXI=R97C.CFrame
local dMSC=_kXI.Position
R97C.CFrame=CFrame.new(
dMSC.X,
dMSC.Y,
dMSC.Z
)*CFrame.Angles((0x2b1-0x2b1),math.rad(GLT),(0x2a0-0x2a0))
end)
if not eC9w then
if _cqZ8 then
_cqZ8:Disconnect()
_cqZ8=nil
end
MvUP=((2<1))
if xTPAl then
xTPAl.AutoRotate=((1<2))
end
end
end)
_Bha:Notify({
Title=(ym[8][53]),
Content=(ym[8][54]),
Duration=(0x327-0x325)
})
end
if(((683*2780+4)%67)==0x41)then end
local function _Wtlqh()
if not MvUP then return end
MvUP=((0x0==0x1))
if ym[6](ym[10][5])~=142575896 then error(0xfb25) end
if _cqZ8 then
_cqZ8:Disconnect()
_cqZ8=nil
end
if(((441*695+5)%60)>=0x3c)then end
local ykG=WVmfZ.LocalPlayer
if not ykG or not ykG.Character then return end
local _Uu9=ykG.Character:FindFirstChild((ym[8][55]))
if(((4016*2035+2)%40)==0x18)then end
if _Uu9 then
_Uu9.AutoRotate=(((0x1+0x0)==0x1))
end
_Bha:Notify({
Title=(ym[8][56]),
Content=(ym[8][57]),
Duration=(0x172-0x170)
})
end
local jN9={}
if(((2214*1035+3)%55)>=0x37)then end
local function FA8A(_x3DC)
D7Q=_x3DC
if B5IA then
B5IA:Disconnect()
B5IA=nil
end
local RCL=WVmfZ.LocalPlayer
if(((3910*3158+5)%84)==0x4a)then end
if _x3DC then
B5IA=_kQYJH.Stepped:Connect(function()
if not D7Q then return end
if not RCL or not RCL.Character then return end
for AYoS,_NtL in pairs(RCL.Character:GetDescendants())do
if _NtL:IsA((ym[8][58]))then
if jN9[_NtL]==nil then jN9[_NtL]=_NtL.CanCollide end
_NtL.CanCollide=((not(0x0==0x0)))
end
end
end)
if(((776*529+3)%41)==0x23)then end
if RCL and RCL.Character then
for _Ij0,_QIok in pairs(RCL.Character:GetDescendants())do
if _QIok:IsA((ym[8][59]))then
if jN9[_QIok]==nil then jN9[_QIok]=_QIok.CanCollide end
_QIok.CanCollide=((not(0x0==0x0)))
end
end
end
else
if ym[6](ym[10][1])~=26769824 then error(0xf6f3) end
for c0waf,sSBU9 in pairs(jN9)do
if c0waf.Parent then c0waf.CanCollide=sSBU9 end
end
if ym[6](ym[10][2])~=2453105492 then error(0xc4e3) end
jN9={}
end
end
if(((21*2919+1)%35)==0xc)then end
local function _TT0O(zkDo)
if ym[6](ym[10][3])~=3668379034 then error(0x688f) end
D7Xl=zkDo
if ym[6](ym[10][4])~=2167470729 then error(0xdf2c) end
if qwX then
qwX:Disconnect()
qwX=nil
end
if zkDo then
qwX=oCo80.JumpRequest:Connect(function()
if not D7Xl then return end
local _SbXK=WVmfZ.LocalPlayer
if not _SbXK or not _SbXK.Character then return end
local UgMY=_SbXK.Character:FindFirstChild((ym[8][60]))
if not UgMY then return end
UgMY:ChangeState(Enum.HumanoidStateType.Jumping)
end)
end
end
local function JpGl(K8Vk1)
_auQW=tonumber(K8Vk1)or((16+0x3b)-0x3b)
if _aA9TA then
_aA9TA:Disconnect()
_aA9TA=nil
end
_aA9TA=_kQYJH.Heartbeat:Connect(function()
local KXkZE=WVmfZ.LocalPlayer
if not KXkZE or not KXkZE.Character then return end
local rhhq=KXkZE.Character:FindFirstChild((ym[8][61]))
if rhhq then
rhhq.WalkSpeed=_auQW
end
end)
local dt2b=WVmfZ.LocalPlayer
if(((3528*3731+4)%14)==0x9)then end
if dt2b and dt2b.Character then
local _faX=dt2b.Character:FindFirstChild((ym[8][62]))
if ym[6](ym[10][5])~=142575896 then error(0xc485) end
if _faX then
_faX.WalkSpeed=_auQW
end
end
end
local function KIQA()
if(((2233*621+2)%76)==0x28)then end
if j3iN then
j3iN:Disconnect()
if ym[6](ym[10][1])~=26769824 then error(0x96e1) end
j3iN=nil
end
local hGdz=(0x34c-0x2b6)
if(((3066*2215+2)%78)>=0x4e)then end
local _W5NGL=(0.15+0x0)
if(((2260*1670+5)%57)>=0x39)then end
local function w5n()
local uQBIQ=aBPm:FindFirstChild((ym[8][63]))
if uQBIQ then
return uQBIQ:FindFirstChild((ym[8][64]))
end
if(((717*1465+5)%41)==0x18)then end
return nil
end
local KXx=(0x32c-0x32c)
j3iN=_kQYJH.Heartbeat:Connect(function()
if not v5yjt then return end
local _ar3=tick()
if _ar3-KXx<_W5NGL then return end
local h2Dq=w5n()
if not h2Dq then
if _ar3-_BYeFe>(0x224-0x1e8)then
_Bha:Notify({
Title=(ym[8][65]),
Content=(ym[8][66]),
Duration=(0x9b-0x98)
})
_BYeFe=_ar3
end
return
end
local Id1pB=WVmfZ.LocalPlayer
if not Id1pB or not Id1pB.Character then return end
local _ywM3J=Id1pB.Character:FindFirstChild((ym[8][67]))
if not _ywM3J then return end
local _I9A=nil
local PLh=hGdz
local YYT=nil
for _RUmp,yp3 in pairs(WVmfZ:GetPlayers())do
if yp3~=Id1pB then
local _RxY=yp3.Character
if _RxY then
local Zijqp=_RxY:FindFirstChild((ym[8][68]))
if Zijqp then
local _K9Wnt=(Zijqp.Position-_ywM3J.Position).Magnitude
if _K9Wnt<hGdz and _K9Wnt<PLh then
_I9A=yp3
PLh=_K9Wnt
YYT=Zijqp.Position
end
end
end
end
end
if _I9A and YYT then
local UFNw=workspace.CurrentCamera
if UFNw then
local CNq={
(ym[8][69]),
(ym[8][70]),
{
Mouse=YYT,
Camera=UFNw.CFrame
}
}
local L2Kc,_QhR=pcall(function()
h2Dq:FireServer(unpack(CNq))
end)
KXx=_ar3
if L2Kc then
fmUT=(0x0-0x0)
qtriw=(((0x1+0x0)==0x1))
else
fmUT=(ym[9])({2,1,9,1,8},{(0x2b1-0x2b0)},fmUT)
local jbRs=tostring(_QhR)
if string.find(jbRs,(ym[8][71]))or string.find(jbRs,(ym[8][72]))then
if _ar3-_BYeFe>(0xd2-0xb4)then
_Bha:Notify({
Title=(ym[8][73]),
Content=(ym[8][74]),
Duration=(0x11e-0x11b)
})
_BYeFe=_ar3
qtriw=((not(0x0==0x0)))
if fmUT>=_ytM then
_Bha:Notify({
Title=(ym[8][75]),
Content=(ym[8][76]),
Duration=(0x19-0x16)
})
v5yjt=((2<1))
if j3iN then
j3iN:Disconnect()
j3iN=nil
end
end
end
else
_Bha:Notify({
Title=(ym[8][77]),
Content=(ym[9])({9,1,2,1,10},{(ym[8][78])},jbRs),
Duration=(0x45-0x42)
})
end
end
end
end
end)
if(((3636*3874+1)%90)==0x33)then end
_Bha:Notify({
Title=(ym[8][79]),
Content=(ym[8][80]),
Duration=(0x339-0x337)
})
end
if(((604*203+4)%30)>=0x1e)then end
local function _ct1Uo()
if ym[6](ym[10][2])~=2453105492 then error(0x1aac) end
v5yjt=((not(0x0==0x0)))
if(((1069*2736+1)%80)>=0x50)then end
if j3iN then
j3iN:Disconnect()
if(((1566*1413+3)%86)==0x25)then end
j3iN=nil
end
_Bha:Notify({
Title=(ym[8][81]),
Content=(ym[8][82]),
Duration=(0x2c1-0x2bf)
})
end
if(((1620*188+2)%39)==0x1c)then end
local function U2cE(ADRF)
if ym[6](ym[10][3])~=3668379034 then error(0xd380) end
v5yjt=ADRF
if ADRF then
KIQA()
else
_ct1Uo()
end
end
if(((742*3179+4)%80)==0x3d)then end
local function bbqV()
if(((1370*866+2)%40)==0x21)then end
while _xi6vp.autobuild and task.wait((0.1*1.0))do
local h4RH=workspace:FindFirstChild((ym[8][83]))
if h4RH then
for NfQ,_OYKc in next,h4RH:GetChildren()do
if _OYKc.Name==game.Players.LocalPlayer.Name then
local mru=_OYKc:FindFirstChild((ym[8][84]))
if mru then
for x3JDR,_FfS in next,mru:GetChildren()do
local aWpAC=_FfS:FindFirstChild((ym[8][85]))
if aWpAC and aWpAC.Color==Color3.fromRGB(((0+0x364)-0x364),(0x256-0x1d7),(0x68-0x68))then
local IoRRL=game.Players.LocalPlayer.Character
if ym[6](ym[10][4])~=2167470729 then error(0x2901) end
if IoRRL and IoRRL:FindFirstChild((ym[8][86]))then
IoRRL.HumanoidRootPart.CFrame=aWpAC:GetPivot()
end
end
end
end
end
end
end
end
end
local function IeaaH()
while _xi6vp.autocollect and task.wait((0x31e-0x319))do
for _I1QL,o5GYS in next,workspace.Tycoons:GetChildren()do
if o5GYS.Name==game.Players.LocalPlayer.Name then
local _qdNT=game.Players.LocalPlayer.Character
local odV9=o5GYS:FindFirstChild((ym[8][87]))and o5GYS.Auxiliary:FindFirstChild((ym[8][88]))and o5GYS.Auxiliary.Collector:FindFirstChild((ym[8][89]))
if _qdNT and _qdNT:FindFirstChild((ym[8][90]))and odV9 then
_qdNT.HumanoidRootPart.CFrame=odV9:GetPivot()
end
end
end
end
end
if ym[6](ym[10][5])~=142575896 then error(0x6c87) end
local function _hcV5()
while _xi6vp.autocollectcrate and task.wait()do
for mLF,_wmnOm in next,workspace:GetChildren()do
if _wmnOm.Name==(ym[8][91])then
local r6kPA=_wmnOm:FindFirstChild((ym[8][92]))
if ym[6](ym[10][1])~=26769824 then error(0x60cf) end
local kMI=game.Players.LocalPlayer.Character
if r6kPA and kMI and kMI:FindFirstChild((ym[8][93]))then
kMI.HumanoidRootPart.CFrame=r6kPA:GetPivot()
if(((1521*3396+6)%88)>=0x58)then end
local _m88S=r6kPA:FindFirstChild((ym[8][94]))
if _m88S then fireproximityprompt(_m88S)end
end
end
end
end
end
local function VMVi()
while _xi6vp.autocollectdollar and task.wait()do
for C2Ej,_tTD8j in next,workspace:GetChildren()do
if _tTD8j.Name==(ym[8][95])then
local wDiT=game.Players.LocalPlayer.Character
if wDiT and wDiT:FindFirstChild((ym[8][96]))then
wDiT.HumanoidRootPart.CFrame=_tTD8j.CFrame
end
end
end
end
end
local function _J578k()
while _xi6vp.autocollectchest and task.wait()do
if workspace:FindFirstChild((ym[8][97]))and workspace.Treasure:FindFirstChild((ym[8][98]))then
for C2hSW,_xeHxs in pairs(workspace.Treasure.Chests:GetChildren())do
if _xeHxs.Name==(ym[8][99])then
local A45=game.Players.LocalPlayer.Character
if ym[6](ym[10][2])~=2453105492 then error(0x2064) end
if A45 and A45:FindFirstChild((ym[8][100]))then
A45.HumanoidRootPart.CFrame=_xeHxs:GetPivot()
if ym[6](ym[10][3])~=3668379034 then error(0x9281) end
if _xeHxs:FindFirstChild((ym[8][101]))then
fireproximityprompt(_xeHxs.ProximityPrompt)
end
end
end
end
end
end
end
local function sRzM()
local Q0HS=game.Players.LocalPlayer.Character
if Q0HS and Q0HS:FindFirstChild((ym[8][102]))then
local oYaR=Q0HS.HumanoidRootPart.CFrame
task.wait((0.5+0x1-0x1))
if(((2902*1998+3)%28)==0x0)then end
if workspace:FindFirstChild((ym[8][103]))and workspace.Map:FindFirstChild((ym[8][104]))then
Q0HS.HumanoidRootPart.CFrame=workspace.Map.Center:GetPivot()
if(((3733*3808+6)%38)==0x1f)then end
task.wait((0.3+0x0))
Q0HS.HumanoidRootPart.CFrame=oYaR
if ym[6](ym[10][4])~=2167470729 then error(0x9964) end
_Bha:Notify({
Title=(ym[8][105]),
Content=(ym[8][106]),
Duration=(0x18-0x16)
})
else
_Bha:Notify({
Title=(ym[8][107]),
Content=(ym[8][108]),
Duration=(0x10-0xe)
})
end
end
end
if(((382*2192+4)%67)==0xe)then end
local function _kijy()
if(((3280*2176+5)%21)==0x1)then end
if CLF then
CLF:Stop()
CLF:Destroy()
CLF=nil
end
if not Kqylg then return end
if ym[6](ym[10][5])~=142575896 then error(0x756e) end
CLF=Instance.new((ym[8][109]))
if(((3854*3614+5)%48)==0xd)then end
CLF.SoundId=o4B
if(((2490*3374+6)%38)==0x5)then end
CLF.Volume=math.clamp(_x5b,((0+0x2cf)-0x2cf),(0x349-0x348))
if ym[6](ym[10][1])~=26769824 then error(0xe723) end
CLF.Looped=((not(0x1==0x0)))
if(((554*3136+4)%63)>=0x3f)then end
CLF.Parent=workspace
CLF:Play()
_Bha:Notify({
Title=(ym[8][110]),
Content=(ym[9])({9,1,2,1,10},{(ym[8][111])},estX),
Duration=((2+0x32c)-0x32c)
})
end
if ym[6](ym[10][2])~=2453105492 then error(0x775c) end
local function _rn9()
if CLF then
CLF:Stop()
CLF:Destroy()
if(((515*3194+4)%34)==0x1e)then end
CLF=nil
end
end
local function gtsjt(_pK4dm)
if ym[6](ym[10][3])~=3668379034 then error(0xac2c) end
Kqylg=_pK4dm
if _pK4dm then
_kijy()
_Bha:Notify({
Title=(ym[8][112]),
Content=(ym[8][113]),
Duration=(0x1c7-0x1c5)
})
else
if ym[6](ym[10][4])~=2167470729 then error(0x31b5) end
_rn9()
if(((3909*3621+4)%16)==0x9)then end
_Bha:Notify({
Title=(ym[8][114]),
Content=(ym[8][115]),
Duration=(0x13b-0x139)
})
end
end
local function m7u1M(_Vfbr0)
if(((2407*89+5)%59)==0x18)then end
if _zcsjI[_Vfbr0]then
estX=_Vfbr0
o4B=_zcsjI[_Vfbr0]
if Kqylg then
_rn9()
if(((683*1667+2)%33)>=0x21)then end
task.wait((0.1*1.0))
_kijy()
end
_Bha:Notify({
Title=(ym[8][116]),
Content=(ym[9])({9,1,2,1,10},{(ym[8][117])},_Vfbr0),
Duration=((2+0x150)-0x150)
})
end
end
local function POP(Todnk)
_x5b=math.clamp((tonumber(Todnk)or((150+0x223)-0x223))/(0x13e-0x76),(0x9d-0x9d),(0x45-0x44))
if CLF then
CLF.Volume=_x5b
end
end
gPUf:Section({
Title=(ym[8][118]),
TextXAlignment=(ym[8][119])
})
gPUf:Dropdown({
Title=(ym[8][120]),
Values=ETPEa,
Value=ETPEa[(0x221-0x220)],
Callback=function(_XKSXX)
fLduR=_XKSXX
_Bha:Notify({
Title=(ym[8][121]),
Content=(ym[9])({9,1,2,1,10},{(ym[8][122])},_XKSXX),
Duration=(0x3a-0x38)
})
end
})
if(((270*2095+6)%51)==0x18)then end
gPUf:Button({
Title=(ym[8][123]),
Callback=function()
pjqm()
end
})
if ym[6](ym[10][5])~=142575896 then error(0x4239) end
gPUf:Section({
Title=(ym[8][124]),
TextXAlignment=(ym[8][125])
})
if(((654*623+5)%76)==0x48)then end
gPUf:Slider({
Title=(ym[8][126]),
Value={
Min=(0x2a3-0x2a3),
Max=(0x92*0x2+0x2c4),
Default=(0xa*0x2+0x50)
},
Callback=function(EiE)
qr2j(EiE)
end
})
gPUf:Toggle({
Title=(ym[8][127]),
Value=(((1+1)==0x1)),
Callback=function(MncA)
if MncA then
JB5zF()
else
_Wtlqh()
end
end
})
if ym[6](ym[10][1])~=26769824 then error(0xe417) end
gPUf:Toggle({
Title=(ym[8][128]),
Value=((not(0x0==0x0))),
Callback=function(pW1)
FA8A(pW1)
end
})
if ym[6](ym[10][2])~=2453105492 then error(0x9b16) end
gPUf:Toggle({
Title=(ym[8][129]),
Value=((2<1)),
Callback=function(iVqW)
_TT0O(iVqW)
end
})
if ym[6](ym[10][3])~=3668379034 then error(0xc5e4) end
gPUf:Slider({
Title=(ym[8][130]),
Value={
Min=((0+0x2a6)-0x2a6),
Max=((500+0x316)-0x316),
Default=(0x180-0x170)
},
Callback=function(eP6FA)
JpGl(eP6FA)
end
})
if(((3439*3716+4)%70)==0x24)then end
gPUf:Section({
Title=(ym[8][131]),
TextXAlignment=(ym[8][132])
})
gPUf:Toggle({
Title=(ym[8][133]),
Value=((not(0x0==0x0))),
Callback=function(_cmKi)
U2cE(_cmKi)
end
})
gPUf:Button({
Title=(ym[8][134]),
Callback=function()
fLduR=(ym[8][135])
if pjqm()then
U2cE((((2-1)==0x1)))
_Bha:Notify({
Title=(ym[8][136]),
Content=(ym[8][137]),
Duration=(0x2*0x1+0x0)
})
end
end
})
gPUf:Section({
Title=(ym[8][138]),
TextXAlignment=(ym[8][139])
})
gPUf:Toggle({
Title=(ym[8][140]),
Value=((0x0==0x1)),
Callback=function(_rDtJU)
_xi6vp.autobuild=_rDtJU
if _rDtJU then
task.spawn(bbqV)
_Bha:Notify({
Title=(ym[8][141]),
Content=(ym[8][142]),
Duration=(0x46-0x44)
})
end
end
})
if ym[6](ym[10][4])~=2167470729 then error(0xebb4) end
gPUf:Toggle({
Title=(ym[8][143]),
Value=((not(0x0==0x0))),
Callback=function(aNWDS)
_xi6vp.autocollect=aNWDS
if aNWDS then
task.spawn(IeaaH)
_Bha:Notify({
Title=(ym[8][144]),
Content=(ym[8][145]),
Duration=((2+0x198)-0x198)
})
end
end
})
gPUf:Section({
Title=(ym[8][146]),
TextXAlignment=(ym[8][147])
})
if(((3135*1105+5)%24)==0x2)then end
gPUf:Toggle({
Title=(ym[8][148]),
Value=((2<1)),
Callback=function(NeQrq)
_xi6vp.autocollectcrate=NeQrq
if NeQrq then
task.spawn(_hcV5)
_Bha:Notify({
Title=(ym[8][149]),
Content=(ym[8][150]),
Duration=((2+0x34c)-0x34c)
})
end
end
})
if ym[6](ym[10][5])~=142575896 then error(0xc7db) end
gPUf:Toggle({
Title=(ym[8][151]),
Value=((not(0x0==0x0))),
Callback=function(htCgM)
_xi6vp.autocollectdollar=htCgM
if htCgM then
task.spawn(VMVi)
_Bha:Notify({
Title=(ym[8][152]),
Content=(ym[8][153]),
Duration=(0x50-0x4e)
})
end
end
})
gPUf:Toggle({
Title=(ym[8][154]),
Value=((2<1)),
Callback=function(rqa)
_xi6vp.autocollectchest=rqa
if rqa then
task.spawn(_J578k)
_Bha:Notify({
Title=(ym[8][155]),
Content=(ym[8][156]),
Duration=(0x4e-0x4c)
})
end
end
})
gPUf:Button({
Title=(ym[8][157]),
Callback=function()
sRzM()
end
})
gPUf:Section({
Title=(ym[8][158]),
TextXAlignment=(ym[8][159])
})
if(((3907*3954+2)%24)==0x14)then end
gPUf:Toggle({
Title=(ym[8][160]),
Value=(((1+1)==0x1)),
Callback=function(qaY0)
gtsjt(qaY0)
end
})
gPUf:Dropdown({
Title=(ym[8][161]),
Values={(ym[8][162]),(ym[8][163])},
Value=(ym[8][164]),
Callback=function(POz)
m7u1M(POz)
end
})
if(((485*3818+1)%90)>=0x5a)then end
gPUf:Slider({
Title=(ym[8][165]),
Value={
Min=(0x1b6-0x1b6),
Max=(0x16*0x2+0x9c),
Default=((150+0xd7)-0xd7)
},
Callback=function(_Xhn2T)
POP(_Xhn2T)
end
})
local function DpQ(a1X)
task.wait(((1+0xcf)-0xcf))
if(((3460*3366+6)%42)==0x16)then end
_BYeFe=(0x36c-0x36c)
fmUT=(0x1e6-0x1e6)
if MvUP then
if _cqZ8 then _cqZ8:Disconnect();_cqZ8=nil end
if ym[6](ym[10][1])~=26769824 then error(0xfff9) end
MvUP=(((1+1)==0x1))
JB5zF(((not(0x1==0x0))))
end
if ym[6](ym[10][2])~=2453105492 then error(0x25b8) end
JpGl(_auQW)
if(((321*1638+5)%45)==0x1f)then end
if D7Q then
FA8A((((2-1)==0x1)))
end
if ym[6](ym[10][3])~=3668379034 then error(0x6c0f) end
if v5yjt then
_Bha:Notify({
Title=(ym[8][166]),
Content=(ym[8][167]),
Duration=(0x74-0x72)
})
end
if _xi6vp.autobuild then
task.spawn(bbqV)
end
if ym[6](ym[10][4])~=2167470729 then error(0x340b) end
if _xi6vp.autocollect then
task.spawn(IeaaH)
end
if ym[6](ym[10][5])~=142575896 then error(0x7e8e) end
if _xi6vp.autocollectcrate then
task.spawn(_hcV5)
end
if _xi6vp.autocollectdollar then
task.spawn(VMVi)
end
if ym[6](ym[10][1])~=26769824 then error(0x72ce) end
if _xi6vp.autocollectchest then
task.spawn(_J578k)
end
end
_ozXm.CharacterAdded:Connect(DpQ)
if _ozXm.Character then
task.spawn(function()
DpQ(_ozXm.Character)
end)
end
