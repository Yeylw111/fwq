--[[ This file is protected by ylw ]]
local L1={}
L1[1],L1[2],L1[3]=string.byte,string.char,table.concat
L1[4]=(function()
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
L1[6]=function(s)
local h=0
for i=1,#s do h=(h*131+L1[1](s,i))%0x100000000 end
return h%0x100000000
end
L1[5]={}
do local t="DRAYXtqeWsbGfVcz" for i=1,#t do L1[5][L1[1](t,i)]=i-1 end end
L1[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=L1[2](L1[4](L1[5][L1[1](s,i*2-1)]*16+L1[5][L1[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=L1[2]((L1[5][L1[1](s,i*2-1)]*16+L1[5][L1[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=L1[4](L1[5][L1[1](s,i*2-1)]*16+L1[5][L1[1](s,i*2)],(k*j)%256) o[j]=L1[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=L1[2]((L1[5][L1[1](s,i*2-1)]*16+L1[5][L1[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=L1[2](L1[4](L1[5][L1[1](s,i*2-1)]*16+L1[5][L1[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=L1[5][L1[1](s,i*2-1)]*16+L1[5][L1[1](s,i*2)] o[j]=L1[2]((255-((e-(k+j*9)%256))%256)) end
end
return L1[3](o)
end
L1[8]={((L1[7]("fRVWVGfAfqWAsXsRGYbtGDcXbbGsbeGcbfGc",(0xd3),5)) .. (L1[7]("VfVzfbfDVqVeVtfbbXbbGYcXbcGzGczsWDGs",(0xd3),5)) .. (L1[7]("VDfDVWWYWXWssXsYccGqbAbfGczzGGGYGWGW",(0xd3),5)) .. (L1[7]("VbWYfAVYVfVqsXVYbDbVbscXGsbWbe",(0xd3),5))),((L1[7]("ztWGsGeARstfXR",(0x85),3))),((L1[7]("DeXcAetz",(0x8),3))),((L1[7]("DfzbDDbDzAVX",(0x6b),2))),((L1[7]("GzsYsDsbVztGqD",(0x78),5))),((L1[7]("fqbGsWqescssWqXbeeWYqzeXqAtsRbRYReXsYzYfYtAA",(0xb3),2)) .. (L1[7]("GAbcqcbGseWzstXGWfqzesAzqWtYtXXcDfDeDDzsYWAq",(0xb3),2)) .. (L1[7]("bcGtbGbqbWssWeeGebetqWqVqAARtsXVYcXYzcYGAtRG",(0xb3),2)) .. (L1[7]("szszsbtRttXeXRYfYXYRAGADRXRYDzDqzsADRc",(0xb3),2))),((L1[7]("bssRWRsV",(0xf5),5))),((L1[7]("WAeReqsAWGWYebqz",(0xce),4))),((L1[7]("AftRttXDAsXtYcYqAVAA",(0x11),4))),((L1[7]("tRXDYstzXsXeXeYcXAXY",(0xff),4))),((L1[7]("zfARAtRDcVRYzVzGzGzAzqze",(0x41),4))),((L1[7]("VbfeWefqfAGese",(0x44),2))),((L1[7]("cDesWzVYsqWY",(0x1),4)) .. (L1[7]("VzssseVDsXse",(0x1),4)) .. (L1[7]("cDbVbWVAeXWb",(0x1),4))),((L1[7]("GAGfbXbcsqbDeq",(0x4c),2))),((L1[7]("GYcqzYsbYcYeXRRtRsAzqAXV",(0x49),1))),((L1[7]("AeXtXDYGYqRGRq",(0xf7),4))),((L1[7]("tfeGXDDtqXeecRWYsefebfzfqzXA",(0xac),1))),((L1[7]("zVAfzGccYRcfVzRs",(0x23),4))),((L1[7]("RtDsDDzszfzAzc",(0x19),6))),((L1[7]("ebAeAqXzRzDctXRDRDtcDeqW",(0x4e),5))),((L1[7]("fWfcbf",(0x1e),6))),((L1[7]("fYzbzWctzbVDVq",(0x48),5))),((L1[7]("fzVtfVztffVcVsVGVqVV",(0xcd),5))),((L1[7]("fcVAGGVD",(0x1d),6)) .. (L1[7]("fGfefDVf",(0x1d),6)) .. (L1[7]("fcVAVGGR",(0x1d),6)) .. (L1[7]("VGVXftbz",(0x1d),6))),((L1[7]("AfYbXDYeAz",(0x21),4)) .. (L1[7]("YVYqXXYDAb",(0x21),4)) .. (L1[7]("AVXsYzYVAe",(0x21),4)) .. (L1[7]("XRYb",(0x21),4))),((L1[7]("ARYXARYVAfRRDDRfDADbXGtG",(0x28),5)) .. (L1[7]("efqeqzqVqqtAtAtDtstzXsXt",(0x28),5))),((L1[7]("DfRqDbDA",(0x55),4))),((L1[7]("YVXRqXqAqqtDtetDYeXeAbYY",(0xba),2)) .. (L1[7]("YzYzYRAGAbAARXRqDeDtzszD",(0xba),2))),((L1[7]("eGWqRAGDqVYV",(0x53),3))),((L1[7]("GXGRsWWfWseX",(0xb9),1)) .. (L1[7]("bYbeWsWsfDAW",(0xb9),1)) .. (L1[7]("cscAVRVVfbYc",(0xb9),1)) .. (L1[7]("zAcAVeVbfVYe",(0xb9),1)) .. (L1[7]("ztcDVtVb",(0xb9),1))),((L1[7]("tctAXAXW",(0xa6),6))),((L1[7]("fztzsYfXzYGAetXtRX",(0x21),3))),((L1[7]("tqXVDGtRXVcz",(0xd0),6))),((L1[7]("AqqRXqVD",(0x5e),3)) .. (L1[7]("eDWXYXDq",(0x5e),3)) .. (L1[7]("cAbAVAfq",(0x5e),3)) .. (L1[7]("zqRARXYD",(0x5e),3)) .. (L1[7]("qeqq",(0x5e),3))),((L1[7]("XYcscsYYztzD",(0xa1),4))),((L1[7]("fqGAzRbqbsVGsqWYftqqWbbz",(0xc4),2)) .. (L1[7]("ftfsccsAWXVGbqszfqtVqfGA",(0xc4),2))),((L1[7]("AWAtAtDGYYDbzAcccecqzD",(0x3a),6))),((L1[7]("AWVtDAeDDzYV",(0xa3),3))),((L1[7]("DqAzsqGtXzqVssYYqqqGRW",(0xf6),6)) .. (L1[7]("VGVWVWGccqGVbtbRsbss",(0xf6),6))),((L1[7]("RVtGsqcADDAVXG",(0x1d),3)) .. (L1[7]("YcYsGqAARDDVWb",(0x1d),3)) .. (L1[7]("teGADRYVAb",(0x1d),3))),((L1[7]("zWDXbDcfcGWX",(0x62),6))),((L1[7]("tReRDcYGAVzq",(0xd3),6)) .. (L1[7]("WWetRDtettzq",(0xd3),6)) .. (L1[7]("VzGfYDqRzY",(0xd3),6))),((L1[7]("czGYstVsWbcc",(0xfd),1))),((L1[7]("ebszGztf",(0x3c),6)) .. (L1[7]("VteDGeGt",(0x3c),6)) .. (L1[7]("bAVYqtfX",(0x3c),6)) .. (L1[7]("eebtbstz",(0x3c),6)) .. (L1[7]("YzRfbWsD",(0x3c),6))),((L1[7]("ADRcRVRtDRDqDeVY",(0x84),2))),((L1[7]("VcRYWXGstbczeRse",(0x13),3)) .. (L1[7]("VzbAqXtbDGfzVDYq",(0x13),3))),((L1[7]("WqscbqeczqzcAeYf",(0xb8),3))),((L1[7]("zcWcsqVWVGVV",(0x9),1))),((L1[7]("eGYYDGqfYqDetfzbRV",(0x66),4)) .. (L1[7]("ebXWDcqGAszztfRbzD",(0x66),4)) .. (L1[7]("efRbXRqfDRzVqqAczs",(0x66),4)) .. (L1[7]("ebXeYVqGDARWtVRzDz",(0x66),4)) .. (L1[7]("eGAeRqqcYcAW",(0x66),4))),((L1[7]("fXbebfbfVfzf",(0x15),1))),((L1[7]("YtAeqYYqeAeXzAzYqsAfXcfbXGVGYz",(0x51),3))),((L1[7]("VGDYzqctcVcsVcVX",(0x68),4))),((L1[7]("GYVDfGGGcGzG",(0xa9),5))),((L1[7]("esAtRXqfYfAqtbAeRVXGcAzWYVzzcz",(0x68),4))),((L1[7]("cecGccARDqXGGczD",(0xd4),3))),((L1[7]("DAzGDYDGcVVqVzzt",(0x2f),6))),((L1[7]("GqDXfAYDqcffcGVb",(0x5e),3))),((L1[7]("WRbYWcsRsYqtecXD",(0xbc),1))),((L1[7]("RcXqYsAWYDAfARRe",(0x25),4))),((L1[7]("RARezzzGzXzYzV",(0x47),6))),((L1[7]("czcDVsVqcRGqVW",(0x14),6))),((L1[7]("WcffeqAYYtbD",(0x3e),3))),((L1[7]("VcVszWGsctfeqYRGRDXGAcefYRqq",(0x2b),1)) .. (L1[7]("WYbVcVfYWGVRDVeeRbAqtcefqA",(0x2b),1))),((L1[7]("scqGVXbRebXecRtz",(0xdb),3)) .. (L1[7]("szVbYXXAAGqeXDzc",(0xdb),3))),((L1[7]("RfXXYeAq",(0x27),4)) .. (L1[7]("XAYcYYAs",(0x27),4)) .. (L1[7]("AqYcYsYs",(0x27),4)) .. (L1[7]("AXYDYfYs",(0x27),4))),((L1[7]("DYzbzRzsVt",(0x7b),2))),((L1[7]("DVRGRscqzeGzcGffbW",(0x51),1))),((L1[7]("sWYVGcDbAWWs",(0x6f),3)) .. (L1[7]("sWqVAbWGfWDW",(0x6f),3)) .. (L1[7]("GVeVsbsGWWGs",(0x6f),3))),((L1[7]("AYGzezAfDeXAWRGVcW",(0xdd),3))),((L1[7]("qVtVDDYqAqcA",(0xc2),6))),((L1[7]("bGsYbetGtszbRzYzVfYYAVfXcscWbq",(0x86),6)) .. (L1[7]("WGXeDGYXqtzetqXYVcXVYVqAWDYAAG",(0x86),6))),((L1[7]("efRzqqDDXqXD",(0xce),3))),((L1[7]("XDAVcYDzAcfWRscqbfDsVVsR",(0x6f),6)) .. (L1[7]("XcRtVsRDDeftDGDebscWVXsR",(0x6f),6)) .. (L1[7]("tsAGcRReAffWzbRXbbVefssA",(0x6f),6)) .. (L1[7]("tXtDeXXWYVYbXDcRcfsD",(0x6f),6))),((L1[7]("WYAsAseYYtYD",(0x61),4))),((L1[7]("XcAGGeszqAsDsXXbqGsqAztDqcRY",(0xf1),6))),((L1[7]("DbeRsqzqbbGA",(0xdf),1))),((L1[7]("sXGWWfWRecWX",(0xce),6)) .. (L1[7]("RcXWYbDYGzqA",(0xce),6)) .. (L1[7]("tAtVDRYDXq",(0xce),6))),((L1[7]("cVWbWVVVeVWV",(0xf4),4))),((L1[7]("szsbWVee",(0x1e),2)) .. (L1[7]("tbbesGqe",(0x1e),2)) .. (L1[7]("ARctcYDb",(0x1e),2)) .. (L1[7]("fcRbbVfG",(0x1e),2)) .. (L1[7]("fV",(0x1e),2))),((L1[7]("eWXDAtYfDzDYDs",(0x1f),1))),((L1[7]("fVbAeWszqtYGsA",(0xb6),3))),((L1[7]("ADRbRWRRDGVR",(0x88),2))),((L1[7]("qWsDWYeA",(0xdb),4)) .. (L1[7]("WcWbezet",(0xdb),4)) .. (L1[7]("eAWbWtWt",(0xdb),4)) .. (L1[7]("eDefWWWt",(0xdb),4))),((L1[7]("bRsYeGefeWqceqqfYR",(0xe9),2))),((L1[7]("DYzszeVzVbVbVYfzsf",(0x52),2))),((L1[7]("tzXqtbAzYtYcRc",(0xf),1))),((L1[7]("VXzfczVc",(0x6f),4)) .. (L1[7]("zbzqcGcR",(0x6f),4)) .. (L1[7]("VczqzRzR",(0x6f),4)) .. (L1[7]("VfcWzXzR",(0x6f),4))),((L1[7]("ccDWDcDsDeDAzfffzqcDccVb",(0x4f),4))),((L1[7]("zqzccXccGW",(0x6e),2))),((L1[7]("sAYtRtAt",(0xa1),3)) .. (L1[7]("fAetGXXe",(0xa1),3)) .. (L1[7]("fYRtGXWX",(0xa1),3)) .. (L1[7]("fYfXtXbX",(0xa1),3))),((L1[7]("sVbAGfbcGDGRGqsqsfGWssWRsfWXWY",(0x65),5))),((L1[7]("ssWtsGqWeDqf",(0xd0),1))),((L1[7]("DAzbzccsVWzf",(0x3c),6)) .. (L1[7]("zVzszDDXcsVG",(0x3c),6)) .. (L1[7]("cGcXcfzX",(0x3c),6))),((L1[7]("szWseVeqezeAtfeR",(0xbd),6))),((L1[7]("AcRWRqDtDVDz",(0x35),5))),((L1[7]("cAGYYtfXRt",(0x21),3))),((L1[7]("AVRVDqDzRzRG",(0x31),5)) .. (L1[7]("DfDfYsDRRcDD",(0x31),5)) .. (L1[7]("YtDsRsRb",(0x31),5))),((L1[7]("szGfGXGWbXbYsbbDbDeAWzWeWDeceV",(0xac),4))),((L1[7]("VAVeVWbX",(0x55),2)) .. (L1[7]("VtVYVAfb",(0x55),2)) .. (L1[7]("ctVsVAbc",(0x55),2)) .. (L1[7]("ctVffXbf",(0x55),2))),((L1[7]("sYeVqA",(0xe),2))),((L1[7]("qbXsXRXqtDXb",(0x93),5))),((L1[7]("fVbqbRVRGVbt",(0x14),5))),((L1[7]("GsGRRYfYVWzsfDGcct",(0xf9),2)) .. (L1[7]("GGzDDzVDVXzsGcWzct",(0xf9),2)) .. (L1[7]("VqffDzGeVGzVfXfDct",(0xf9),2))),((L1[7]("VAfGzVbesGcs",(0xf9),2))),((L1[7]("GActcbse",(0x75),6)) .. (L1[7]("RDbbfWzX",(0x75),6)) .. (L1[7]("cGVebAfV",(0x75),6)) .. (L1[7]("GRDffesW",(0x75),6)) .. (L1[7]("fVzG",(0x75),6))),((L1[7]("fscDcRVtfq",(0x85),4))),((L1[7]("szRfAYesRYAe",(0x69),1))),((L1[7]("GVVDXVRfqeAeDttADVzbYfzYzqAW",(0x3b),2))),((L1[7]("sRzAcVqtDsRs",(0xba),5))),((L1[7]("ActDqfDGqYbWzVGcsVVzzR",(0xb9),1)) .. (L1[7]("tqYqtetzRzGGsXfXGcsX",(0xb9),1))),((L1[7]("Dbbebbzbsbbb",(0xd7),4))),((L1[7]("DeYWXtczXDXDVA",(0xb2),6)) .. (L1[7]("YsDAXcRfcWRDRG",(0xb2),6)) .. (L1[7]("XYtDztAAXeVcDW",(0xb2),6))),((L1[7]("ttzAztXtctzt",(0x8c),4))),((L1[7]("zfVsteebRDXVtszeXVXYVVDezsfA",(0x9f),6))),((L1[7]("DYYcGbsGYWcDYeAAfqecDfGf",(0xd2),3))),((L1[7]("bAGqGAGG",(0xa5),4))),((L1[7]("RXXtVeYqAYGczADebYzezeWt",(0x66),6))),((L1[7]("AszDGcqReWRq",(0x78),3))),((L1[7]("stfbYWecAXYW",(0x63),1)) .. (L1[7]("sqzqAYeRAcYR",(0x63),1)) .. (L1[7]("sWzcYebVWX",(0x63),1))),((L1[7]("YAVYzeADftfeRAGRbADtsGVD",(0xb1),4))),((L1[7]("seVbYReAAcRstGXRXeDVeRXA",(0x63),1))),((L1[7]("YtADRWzW",(0xa5),2))),((L1[7]("VzcfRDfYsVzzGGftcsWtWbVA",(0xe5),2))),((L1[7]("YDVqzDAYfGVbRYGzbcDqVqfD",(0xb0),4))),((L1[7]("cWDcYDctctRffWfbDqVsGfzY",(0x5),2))),((L1[7]("DGqetYRzqDqfReGtGqcDGfWV",(0x75),5))),((L1[7]("XARRRAAeeWsfRcWccqzRbqRD",(0x6e),3))),((L1[7]("VeGYWXeDbDVsezcfqbDbWbcz",(0x81),3))),((L1[7]("DGtzeDVe",(0x13),3))),((L1[7]("etRGYtqWRDRzfXfcfzfWbDfWfW",(0x6b),4))),((L1[7]("YVtceYcsssGXfzGbzqbGVX",(0xcc),1)) .. (L1[7]("XzDYXbGqcWWbWWVYVtcq",(0xcc),1))),((L1[7]("WXWXXzARtztqXVttYR",(0xd7),2))),((L1[7]("XWctcWYWVWcW",(0x99),4))),((L1[7]("AGqftbRVWfGWzs",(0xc1),1)) .. (L1[7]("XRXVDcezWAcesz",(0xc1),1)) .. (L1[7]("eYYctRXYceszGY",(0xc1),1)) .. (L1[7]("AsXzXDbeqYqWes",(0xc1),1)) .. (L1[7]("WfGXsf",(0xc1),1))),((L1[7]("GWfXfXWAVYfXWbzWcbsDzWfY",(0x2d),5))),((L1[7]("cGAeWDbz",(0x6b),3))),((L1[7]("sAqGfVsesRGXeDXGsztVYYWV",(0x9e),2))),((L1[7]("tqYbWcYAAYeb",(0x8d),2))),((L1[7]("YqqftAcDsWGefs",(0xd1),1)) .. (L1[7]("qttRRRWtGAzbsG",(0xd1),1)) .. (L1[7]("qfDcqWbbztWGWX",(0xd1),1))),((L1[7]("sRbeXebRWYAftqqzRXXstczbAfXqVf",(0xbc),6))),((L1[7]("WDqXGWtfXVbX",(0xb7),2))),((L1[7]("zsXXzzVbAccffARf",(0x2d),2)) .. (L1[7]("XbDzcsYsfzVVAXcb",(0x2d),2)) .. (L1[7]("DVzAYczzVsAecVcG",(0x2d),2))),((L1[7]("eGAeDetzXVefDeebXV",(0x86),1)) .. (L1[7]("ebYGAGtVXceVDXeVeb",(0x86),1))),((L1[7]("Gfbeszez",(0x2c),2))),((L1[7]("qYYcsAtDAqWD",(0x91),2)) .. (L1[7]("XRXzsqtfYYec",(0x91),2)) .. (L1[7]("qfqAsXteYRWR",(0x91),2))),((L1[7]("VVebeVfVqVeV",(0x4),4))),((L1[7]("WqADYceXRXAV",(0x5d),4)) .. (L1[7]("WXAVXbeWAtDG",(0x5d),4)) .. (L1[7]("WeAGXteqYWYq",(0x5d),4)) .. (L1[7]("WYtDXqeXRbYX",(0x5d),4)) .. (L1[7]("WtAVYf",(0x5d),4))),((L1[7]("zRRsqWYqVbeqeXcffX",(0x4a),3)) .. (L1[7]("eAYcYRWGWXDcGqAVVX",(0x4a),3)) .. (L1[7]("RVstcfqDeecbVA",(0x4a),3))),((L1[7]("bGGetYszscYe",(0x15),6))),((L1[7]("YYWsXqRbtDYcqAXWRq",(0x98),3)) .. (L1[7]("GDbcRzbeDcXqbDWsDq",(0x98),3)) .. (L1[7]("AYscYYGsqqAWqRXcDD",(0x98),3)) .. (L1[7]("bAVsWqsbfRqcGY",(0x98),3))),((L1[7]("DXVGAqcRGfRDfcbXzc",(0xf),2)) .. (L1[7]("zzztAeVqcDRDbbGWzz",(0xf),2))),((L1[7]("qzRcYYttYett",(0x7c),1))),((L1[7]("eWXzsbttYDWXXARWeA",(0x83),2)) .. (L1[7]("eYqssGXbtXWXRcAfeY",(0x83),2)) .. (L1[7]("qbXzsGtfYqWXXbXWqz",(0x83),2))),((L1[7]("zRfXbYcees",(0xee),4)) .. (L1[7]("WccfGGecVz",(0xee),4)) .. (L1[7]("GsbsceGqbq",(0xee),4)) .. (L1[7]("zAfeWq",(0xee),4))),((L1[7]("RteXWfbcsRbtzXeWVbXzqAbY",(0x2d),3))),((L1[7]("WGbzbGbX",(0x62),5))),((L1[7]("VcWAtseq",(0x28),3)) .. (L1[7]("sWzqVbqR",(0x28),3)) .. (L1[7]("tbcRYccD",(0x28),3)) .. (L1[7]("ccXYbsGq",(0x28),3)) .. (L1[7]("tsGY",(0x28),3))),((L1[7]("DAAXXWRDztYWzRffADGfbfDc",(0x1e),2))),((L1[7]("XtXRXRAG",(0xbe),2))),((L1[7]("DbDWbGzYfAWz",(0x6d),6))),((L1[7]("GXGcGAbb",(0xad),4))),((L1[7]("sAReAqXqRqAfADXstDRsebWt",(0x6e),1))),((L1[7]("csztsRVVVfet",(0x53),6))),((L1[7]("tVRzAstqXWeqAcXV",(0x59),5)) .. (L1[7]("YWtzAzARAXqbXGAf",(0x59),5)) .. (L1[7]("YVAWtXDAXVsqbqbV",(0x59),5)) .. (L1[7]("VDzbVXfbAXeYetAz",(0x59),5)) .. (L1[7]("DtDstfDtqG",(0x59),5)))}
L1[9]=function(_Ai,VfI,...)
local pih={}
local VN=0
local _iwL={...}
local JB=1
while JB<=#_Ai do
local Ag=_Ai[JB]
if Ag==2 then JB=JB+1 VN=VN+1 pih[VN]=VfI[_Ai[JB]]
elseif Ag==18 then JB=JB+1 VN=VN+1 pih[VN]=_iwL[_Ai[JB]]
elseif Ag==13 then VN=VN-1 pih[VN]=pih[VN]+pih[VN+1]
elseif Ag==5 then VN=VN-1 pih[VN]=pih[VN]-pih[VN+1]
elseif Ag==4 then VN=VN-1 pih[VN]=pih[VN]*pih[VN+1]
elseif Ag==19 then VN=VN-1 pih[VN]=pih[VN]/pih[VN+1]
elseif Ag==14 then VN=VN-1 pih[VN]=pih[VN]%pih[VN+1]
elseif Ag==15 then VN=VN-1 pih[VN]=pih[VN]//pih[VN+1]
elseif Ag==16 then VN=VN-1 pih[VN]=pih[VN]^pih[VN+1]
elseif Ag==7 then VN=VN-1 pih[VN]=pih[VN]..pih[VN+1]
elseif Ag==6 then VN=VN-1 pih[VN]=pih[VN]==pih[VN+1]
elseif Ag==11 then VN=VN-1 pih[VN]=pih[VN]~=pih[VN+1]
elseif Ag==9 then VN=VN-1 pih[VN]=pih[VN]<pih[VN+1]
elseif Ag==3 then VN=VN-1 pih[VN]=pih[VN]<=pih[VN+1]
elseif Ag==12 then VN=VN-1 pih[VN]=pih[VN]>pih[VN+1]
elseif Ag==10 then VN=VN-1 pih[VN]=pih[VN]>=pih[VN+1]
elseif Ag==8 then pih[VN]=-pih[VN]
elseif Ag==17 then pih[VN]=not pih[VN]
elseif Ag==1 then pih[VN]=#pih[VN]
end
JB=JB+1
end
return pih[VN]
end
do
local ok3,b=pcall(function() return L1[1]("A",1)==65 and L1[2](66)=="B" and L1[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc22d) end
end
L1[10]={"257cd008f4ed340c264","06ba033878663b8b55a6771caefd","0c0c1f385575","995b6a1b65cc7d035cbd4f4079","044269d0da9bd77b37b11cf10a74","92b276a771a165b"}
if L1[6](L1[10][1])~=3992022392 or L1[6](L1[10][2])~=868258000 or L1[6](L1[10][3])~=3336890814 or L1[6](L1[10][4])~=2493808236 or L1[6](L1[10][5])~=4227387783 or L1[6](L1[10][6])~=2962966883 then error(0x9aaf) end
L1[11]=loadstring or load
local MDY=(L1[11])(game:HttpGet((L1[8][1])))()
local HrR=MDY:CreateWindow({
Title=(L1[8][2]),
Icon=(L1[8][3]),
Author=(L1[8][4]),
Folder=(L1[8][5]),
Background=(L1[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset(((580+0x11c)-0x11c),(0x3e2-0x216)),
Transparency=(0.0+0x0),
Theme=(L1[8][7]),
SideBarWidth=(0x2a4-0x1dc),
ScrollBarEnabled=((0x0==0x0)),
})
if(((2841*2026+4)%77)==0x49)then end
local RkG9A=HrR.UIElements.Main
if(((805*1886+6)%44)==0x20)then end
if RkG9A then
local _tCLl=Instance.new((L1[8][8]))
if L1[6](L1[10][1])~=3992022392 then error(0xae48) end
_tCLl.Name=(L1[8][9])
_tCLl.Thickness=(1.5*1.0)
_tCLl.Color=Color3.fromRGB((0xf*0x2+0x1e),(0xd*0xb+0x7),((255+0x29b)-0x29b))
if L1[6](L1[10][2])~=868258000 then error(0x48a3) end
_tCLl.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2017*2535+5)%41)>=0x29)then end
local _ir99t=Instance.new((L1[8][10]))
_ir99t.Name=(L1[8][11])
_ir99t.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x154-0x154),Color3.fromRGB((0x1c*0x7+0x4),(0x18*0x9+0x13),((255+0x2ca)-0x2ca))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x12*0x2+0x54),(0x10*0xb+0xe),(0x4b*0x2+0x69))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x1e0-0x1b8),(0x2ac-0x22a),(0x312-0x213))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0xb4-0xa0),(0x1a*0x2+0x12),(0x37*0x2+0x5a))),
ColorSequenceKeypoint.new((0xc3-0xc2),Color3.fromRGB((0xa0-0x98),(0xa0-0x8c),((60+0xb3)-0xb3)))
})
_ir99t.Enabled=(((0x1+0x0)==0x1))
_ir99t.Offset=Vector2.new(((0+0x115)-0x115),((0+0x10b)-0x10b))
_tCLl.Parent=RkG9A
if L1[6](L1[10][3])~=3336890814 then error(0x8fc1) end
_ir99t.Parent=_tCLl
if L1[6](L1[10][4])~=2493808236 then error(0x197d) end
task.spawn(function()
local d1U4u=(0x29f-0x277)
while RkG9A and RkG9A.Parent do
task.wait((0.01+0x0))
_ir99t.Rotation=(_ir99t.Rotation+d1U4u*(0.1+0x0))%((360+0x32f)-0x32f)
end
end)
end
if L1[6](L1[10][5])~=4227387783 then error(0x42f0) end
HrR:EditOpenButton({
Title=(L1[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x1b0-0x1a0)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x1c*0x7+0x4),(0x23*0x6+0x19),((255+0xc9)-0xc9))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0xf*0x2+0x3c),(0x33d-0x293),(0x9f6-0x8f7))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x6*0x5+0x0),(0x44c-0x3de),(0x2ad-0x1ae))),
ColorSequenceKeypoint.new((0x269-0x268),Color3.fromRGB((0x5*0x2+0x0),(0x5a-0x3c),(0xa*0x2+0x3c)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
HrR:Tag({
Title=(L1[8][13]),
Color=Color3.fromHex((L1[8][14]))
})
if(((1243*2621+2)%18)==0x6)then end
HrR:Tag({
Title=(L1[8][15]),
Color=Color3.fromHex((L1[8][16]))
})
if(((3120*1667+4)%22)==0x8)then end
HrR:Tag({
Title=(L1[8][17])..os.date((L1[8][18])),
Color=Color3.fromHex((L1[8][19]))
})
local _CSc=HrR:Tab({Title=(L1[8][20]),Icon=(L1[8][21])})
local _B4b=game:GetService((L1[8][22]))
if(((496*2392+4)%55)==0x2e)then end
local GlkbQ=game:GetService((L1[8][23]))
local _tqP3T=game:GetService((L1[8][24]))
local _R2Xd=game:GetService((L1[8][25]))
local VYO=_B4b.LocalPlayer
if L1[6](L1[10][6])~=2962966883 then error(0xf2fa) end
local _p5UKz={
autobuild=((not(0x0==0x0))),
autocollect=((2<1)),
autocollectcrate=(((0x1-0x1)==0x2)),
autocollectdollar=((0x0==0x1)),
autocollectchest=((not(0x0==0x0)))
}
local kzahP=(((0x1-0x1)==0x2))
local X8a=(0x2bc-0x258)
if(((3259*3060+2)%40)==0x24)then end
local mi4=nil
if(((3258*1105+1)%68)>=0x44)then end
local ktz9f=((0+0x1e4)-0x1e4)
local _DyRu=((not(0x0==0x0)))
if L1[6](L1[10][1])~=3992022392 then error(0xdb6d) end
local gJ1G2=nil
local hnO0b=((2<1))
if(((4055*1395+6)%72)==0x46)then end
local cRPd=nil
local DwPO=(0xc0-0xb0)
if L1[6](L1[10][2])~=868258000 then error(0x4418) end
local Ykit3=nil
if L1[6](L1[10][3])~=3336890814 then error(0x6167) end
local Kg3=(((0x1-0x1)==0x2))
if L1[6](L1[10][4])~=2493808236 then error(0xd62d) end
local jaRR=nil
if(((1667*89+4)%28)==0x19)then end
local _xRg5=(0x2bc-0x2bc)
local _qgD=(0x19f-0x19f)
if L1[6](L1[10][5])~=4227387783 then error(0x3e91) end
local _HTsJ0=(0x3*0x1+0x0)
if(((275*3132+2)%82)>=0x52)then end
local uVYLe=((not(0x0==0x0)))
local _Mm8h=((0x0==0x1))
if(((1073*1969+3)%55)==0x1e)then end
local _cVVf=(L1[8][26])
if L1[6](L1[10][6])~=2962966883 then error(0x2366) end
local Brnr=(0.75+0x1-0x1)
local GOohF=nil
local YWV={
[(L1[8][27])]=(L1[8][28]),
[(L1[8][29])]=(L1[8][30])
}
local hVhB=(L1[8][31])
local nHHA={(L1[8][32])}
if(((449*3077+4)%95)==0x46)then end
local crTH=nHHA[(0x28c-0x28b)]
if L1[6](L1[10][1])~=3992022392 then error(0x1d9e) end
local function I4uK()
if not crTH then
MDY:Notify({
Title=(L1[8][33]),
Content=(L1[8][34]),
Duration=((2+0x1a1)-0x1a1)
})
return((2<1))
end
if game.PlaceId~=(0x2632427910-0x23cf1e517f)then
MDY:Notify({
Title=(L1[8][35]),
Content=(L1[8][36]),
Duration=(0x66-0x63)
})
return((0x0==0x1))
end
local CiNs1=_R2Xd:FindFirstChild((L1[8][37]))
if not CiNs1 then
MDY:Notify({
Title=(L1[8][38]),
Content=(L1[8][39]),
Duration=(0x2d-0x2a)
})
return((0x0==0x1))
end
if(((2315*2903+4)%77)>=0x4d)then end
local G1Y,_NfEQW=pcall(function()
CiNs1:FireServer((L1[8][40]),crTH)
end)
if G1Y then
MDY:Notify({
Title=(L1[8][41]),
Content=(L1[9])({2,1,18,1,7},{(L1[8][42])},crTH),
Duration=(0xdd-0xda)
})
if L1[6](L1[10][2])~=868258000 then error(0x7b71) end
uVYLe=((not(0x1==0x0)))
return((0x0==0x0))
else
MDY:Notify({
Title=(L1[8][43]),
Content=(L1[8][44])..tostring(_NfEQW),
Duration=(0x78-0x75)
})
uVYLe=(((0x1-0x1)==0x2))
return((0x0==0x1))
end
end
if(((1748*1675+2)%78)==0x3)then end
local function lex(gbci)
X8a=tonumber(gbci)or((100+0x2bf)-0x2bf)
end
if(((3768*462+1)%41)>=0x29)then end
local function Ywpk(_ChTQ)
if L1[6](L1[10][3])~=3336890814 then error(0x8bd3) end
if kzahP and not _ChTQ then return end
if(((2389*3510+4)%35)==0x12)then end
kzahP=((1<2))
local _gWq9F=_B4b.LocalPlayer
if not _gWq9F or not _gWq9F.Character then return end
if(((791*1251+4)%27)>=0x1b)then end
local _soc=_gWq9F.Character:FindFirstChild((L1[8][45]))
if _soc then
_soc.AutoRotate=((2<1))
end
if mi4 then
mi4:Disconnect()
if L1[6](L1[10][4])~=2493808236 then error(0xc335) end
mi4=nil
end
ktz9f=(0x359-0x359)
mi4=GlkbQ.RenderStepped:Connect(function(_RwKpt)
if not kzahP then return end
local vZQ=VYO.Character
if not vZQ then return end
local nWEVK=vZQ:FindFirstChild((L1[8][46]))
if not nWEVK then return end
local _KIF0r=vZQ:FindFirstChild((L1[8][47]))
if _KIF0r and _KIF0r:GetState()==Enum.HumanoidStateType.Physics then
if mi4 then
mi4:Disconnect()
mi4=nil
end
kzahP=(((1+1)==0x1))
if _KIF0r then
_KIF0r.AutoRotate=(((2-1)==0x1))
end
MDY:Notify({
Title=(L1[8][48]),
Content=(L1[8][49]),
Duration=((2+0xe2)-0xe2)
})
return
end
local _Zmk=(L1[9])({18,1,18,2,4},{},X8a,_RwKpt)
ktz9f=(L1[9])({18,1,18,2,13,2,1,14},{(0x1c6-0x5e)},ktz9f,_Zmk)
local oT4,fcHml=pcall(function()
local _xJEaP=nWEVK.CFrame
local YIVx=_xJEaP.Position
nWEVK.CFrame=CFrame.new(
YIVx.X,
YIVx.Y,
YIVx.Z
)*CFrame.Angles((0x100-0x100),math.rad(ktz9f),((0+0x1c9)-0x1c9))
end)
if not oT4 then
if mi4 then
mi4:Disconnect()
mi4=nil
end
kzahP=((2<1))
if _KIF0r then
_KIF0r.AutoRotate=((1<2))
end
end
end)
if(((3283*4035+3)%45)==0x19)then end
MDY:Notify({
Title=(L1[8][50]),
Content=(L1[8][51]),
Duration=(0xbe-0xbc)
})
end
local function _MLx()
if(((892*334+2)%75)==0x2)then end
if not kzahP then return end
if L1[6](L1[10][5])~=4227387783 then error(0x1fd9) end
kzahP=((not(0x0==0x0)))
if mi4 then
mi4:Disconnect()
if L1[6](L1[10][6])~=2962966883 then error(0xe32d) end
mi4=nil
end
local xLBXp=_B4b.LocalPlayer
if not xLBXp or not xLBXp.Character then return end
local LVbL3=xLBXp.Character:FindFirstChild((L1[8][52]))
if LVbL3 then
LVbL3.AutoRotate=(((0x1+0x0)==0x1))
end
if L1[6](L1[10][1])~=3992022392 then error(0x7f0c) end
MDY:Notify({
Title=(L1[8][53]),
Content=(L1[8][54]),
Duration=((2+0x1e8)-0x1e8)
})
end
if(((1442*1170+4)%50)==0x20)then end
local _qY3={}
local function whjW(_Afc)
if(((2365*2364+4)%71)==0x2e)then end
_DyRu=_Afc
if gJ1G2 then
gJ1G2:Disconnect()
if(((2429*454+1)%95)>=0x5f)then end
gJ1G2=nil
end
if(((3085*2723+6)%72)==0x44)then end
local PDdcO=_B4b.LocalPlayer
if L1[6](L1[10][2])~=868258000 then error(0x6ba4) end
if _Afc then
gJ1G2=GlkbQ.Stepped:Connect(function()
if not _DyRu then return end
if not PDdcO or not PDdcO.Character then return end
for m6U,aRm4c in pairs(PDdcO.Character:GetDescendants())do
if aRm4c:IsA((L1[8][55]))then
if _qY3[aRm4c]==nil then _qY3[aRm4c]=aRm4c.CanCollide end
aRm4c.CanCollide=(((1+1)==0x1))
end
end
end)
if PDdcO and PDdcO.Character then
for _owJ,_IlEID in pairs(PDdcO.Character:GetDescendants())do
if _IlEID:IsA((L1[8][56]))then
if _qY3[_IlEID]==nil then _qY3[_IlEID]=_IlEID.CanCollide end
if(((3560*547+6)%40)==0x1b)then end
_IlEID.CanCollide=((2<1))
end
end
end
else
for _Gov,_whz in pairs(_qY3)do
if _Gov.Parent then _Gov.CanCollide=_whz end
end
if L1[6](L1[10][3])~=3336890814 then error(0x1124) end
_qY3={}
end
end
if(((2440*2921+1)%35)==0x19)then end
local function gKHY(lUk)
hnO0b=lUk
if L1[6](L1[10][4])~=2493808236 then error(0xb95e) end
if cRPd then
cRPd:Disconnect()
if L1[6](L1[10][5])~=4227387783 then error(0x7eda) end
cRPd=nil
end
if lUk then
cRPd=_tqP3T.JumpRequest:Connect(function()
if not hnO0b then return end
local _dHzDg=_B4b.LocalPlayer
if not _dHzDg or not _dHzDg.Character then return end
local _H1c=_dHzDg.Character:FindFirstChild((L1[8][57]))
if not _H1c then return end
_H1c:ChangeState(Enum.HumanoidStateType.Jumping)
end)
end
end
if(((3563*3862+2)%34)==0x13)then end
local function so0(ERR)
DwPO=tonumber(ERR)or(0xfa-0xea)
if Ykit3 then
Ykit3:Disconnect()
Ykit3=nil
end
if L1[6](L1[10][6])~=2962966883 then error(0x8910) end
Ykit3=GlkbQ.Heartbeat:Connect(function()
local qvBF=_B4b.LocalPlayer
if not qvBF or not qvBF.Character then return end
local _JNa=qvBF.Character:FindFirstChild((L1[8][58]))
if _JNa then
_JNa.WalkSpeed=DwPO
end
end)
if(((2700*961+6)%75)>=0x4b)then end
local hRW=_B4b.LocalPlayer
if hRW and hRW.Character then
local JH43C=hRW.Character:FindFirstChild((L1[8][59]))
if JH43C then
JH43C.WalkSpeed=DwPO
end
end
end
if(((1779*1624+1)%71)==0x20)then end
local function TTSEU()
if jaRR then
jaRR:Disconnect()
if(((2566*2146+3)%58)==0x37)then end
jaRR=nil
end
if(((577*2970+6)%11)==0x8)then end
local _V5iof=(0x30*0x2+0x36)
if(((1848*1840+4)%15)>=0xf)then end
local v40=(0.15*1.0)
local function fAWCX()
local Qs96=_R2Xd:FindFirstChild((L1[8][60]))
if Qs96 then
return Qs96:FindFirstChild((L1[8][61]))
end
if L1[6](L1[10][1])~=3992022392 then error(0x4377) end
return nil
end
if L1[6](L1[10][2])~=868258000 then error(0xc5d5) end
local qttt1=(0x0-0x0)
if(((26*2470+2)%17)==0x7)then end
jaRR=GlkbQ.Heartbeat:Connect(function()
if not Kg3 then return end
local Jgd=tick()
if Jgd-qttt1<v40 then return end
local _vIBji=fAWCX()
if not _vIBji then
if Jgd-_xRg5>(0x27b-0x23f)then
MDY:Notify({
Title=(L1[8][62]),
Content=(L1[8][63]),
Duration=(0x9-0x6)
})
_xRg5=Jgd
end
return
end
local cqwA=_B4b.LocalPlayer
if not cqwA or not cqwA.Character then return end
local I3j4=cqwA.Character:FindFirstChild((L1[8][64]))
if not I3j4 then return end
local _jjej=nil
local JVZ=_V5iof
local _OPS=nil
for YhFcU,xhQ1L in pairs(_B4b:GetPlayers())do
if xhQ1L~=cqwA then
local MHKQ0=xhQ1L.Character
if MHKQ0 then
local dgKpU=MHKQ0:FindFirstChild((L1[8][65]))
if dgKpU then
local l1xMM=(dgKpU.Position-I3j4.Position).Magnitude
if l1xMM<_V5iof and l1xMM<JVZ then
_jjej=xhQ1L
JVZ=l1xMM
_OPS=dgKpU.Position
end
end
end
end
end
if _jjej and _OPS then
local zVIlf=workspace.CurrentCamera
if zVIlf then
local Mu4C={
(L1[8][66]),
(L1[8][67]),
{
Mouse=_OPS,
Camera=zVIlf.CFrame
}
}
local o8zL,f1L=pcall(function()
_vIBji:FireServer(unpack(Mu4C))
end)
qttt1=Jgd
if o8zL then
_qgD=(0x286-0x286)
uVYLe=((0x0==0x0))
else
_qgD=(L1[9])({18,1,2,1,13},{(0x13c-0x13b)},_qgD)
local ibYo=tostring(f1L)
if string.find(ibYo,(L1[8][68]))or string.find(ibYo,(L1[8][69]))then
if Jgd-_xRg5>(0x3*0xa+0x0)then
MDY:Notify({
Title=(L1[8][70]),
Content=(L1[8][71]),
Duration=(0x2*0x1+0x1)
})
_xRg5=Jgd
uVYLe=(((0x1-0x1)==0x2))
if _qgD>=_HTsJ0 then
MDY:Notify({
Title=(L1[8][72]),
Content=(L1[8][73]),
Duration=(0x27f-0x27c)
})
Kg3=(((1+1)==0x1))
if jaRR then
jaRR:Disconnect()
jaRR=nil
end
end
end
else
MDY:Notify({
Title=(L1[8][74]),
Content=(L1[9])({2,1,18,1,7},{(L1[8][75])},ibYo),
Duration=(0x212-0x20f)
})
end
end
end
end
end)
if(((991*1207+4)%69)==0x1b)then end
MDY:Notify({
Title=(L1[8][76]),
Content=(L1[8][77]),
Duration=((2+0x346)-0x346)
})
end
local function Moli()
if L1[6](L1[10][3])~=3336890814 then error(0xe213) end
Kg3=(((0x1-0x1)==0x2))
if jaRR then
jaRR:Disconnect()
if(((1782*1567+1)%46)==0x27)then end
jaRR=nil
end
if(((3766*3514+2)%17)>=0x11)then end
MDY:Notify({
Title=(L1[8][78]),
Content=(L1[8][79]),
Duration=(0x3c-0x3a)
})
end
if L1[6](L1[10][4])~=2493808236 then error(0x62e5) end
local function HC9(IuoN)
if L1[6](L1[10][5])~=4227387783 then error(0x7983) end
Kg3=IuoN
if(((1471*2191+5)%53)>=0x35)then end
if IuoN then
TTSEU()
else
Moli()
end
end
if L1[6](L1[10][6])~=2962966883 then error(0x6843) end
local function S1WN()
while _p5UKz.autobuild and task.wait((0.1+0x1-0x1))do
local hCu=workspace:FindFirstChild((L1[8][80]))
if hCu then
for jUi,_kjIRD in next,hCu:GetChildren()do
if _kjIRD.Name==game.Players.LocalPlayer.Name then
local s3RkI=_kjIRD:FindFirstChild((L1[8][81]))
if L1[6](L1[10][1])~=3992022392 then error(0xc92d) end
if s3RkI then
for _udonU,GnP1 in next,s3RkI:GetChildren()do
local Ik8=GnP1:FindFirstChild((L1[8][82]))
if Ik8 and Ik8.Color==Color3.fromRGB(((0+0x314)-0x314),(0xc67-0xbe8),(0x0-0x0))then
local _o9it=game.Players.LocalPlayer.Character
if _o9it and _o9it:FindFirstChild((L1[8][83]))then
_o9it.HumanoidRootPart.CFrame=Ik8:GetPivot()
end
end
end
end
end
end
end
end
end
if L1[6](L1[10][2])~=868258000 then error(0xb358) end
local function iDZ()
while _p5UKz.autocollect and task.wait((0x2*0x2+0x1))do
for UbxMQ,_sqb in next,workspace.Tycoons:GetChildren()do
if _sqb.Name==game.Players.LocalPlayer.Name then
local EUNvb=game.Players.LocalPlayer.Character
local _ybc4G=_sqb:FindFirstChild((L1[8][84]))and _sqb.Auxiliary:FindFirstChild((L1[8][85]))and _sqb.Auxiliary.Collector:FindFirstChild((L1[8][86]))
if EUNvb and EUNvb:FindFirstChild((L1[8][87]))and _ybc4G then
EUNvb.HumanoidRootPart.CFrame=_ybc4G:GetPivot()
end
end
end
end
end
local function _fCdEj()
while _p5UKz.autocollectcrate and task.wait()do
for VVe,SVS in next,workspace:GetChildren()do
if SVS.Name==(L1[8][88])then
local Fm1sZ=SVS:FindFirstChild((L1[8][89]))
local _saIba=game.Players.LocalPlayer.Character
if L1[6](L1[10][3])~=3336890814 then error(0xc7cf) end
if Fm1sZ and _saIba and _saIba:FindFirstChild((L1[8][90]))then
_saIba.HumanoidRootPart.CFrame=Fm1sZ:GetPivot()
local _UlKD=Fm1sZ:FindFirstChild((L1[8][91]))
if L1[6](L1[10][4])~=2493808236 then error(0xe537) end
if _UlKD then fireproximityprompt(_UlKD)end
end
end
end
end
end
local function V8D9o()
if(((2550*3103+4)%16)==0xd)then end
while _p5UKz.autocollectdollar and task.wait()do
for pdmFk,_o6I in next,workspace:GetChildren()do
if _o6I.Name==(L1[8][92])then
local _fgQ=game.Players.LocalPlayer.Character
if(((3142*2914+1)%85)>=0x55)then end
if _fgQ and _fgQ:FindFirstChild((L1[8][93]))then
_fgQ.HumanoidRootPart.CFrame=_o6I.CFrame
end
end
end
end
end
local function _tJOZI()
if(((499*1103+2)%39)==0xa)then end
while _p5UKz.autocollectchest and task.wait()do
if workspace:FindFirstChild((L1[8][94]))and workspace.Treasure:FindFirstChild((L1[8][95]))then
for _k3JQu,_nKwv in pairs(workspace.Treasure.Chests:GetChildren())do
if _nKwv.Name==(L1[8][96])then
local XFJIV=game.Players.LocalPlayer.Character
if L1[6](L1[10][5])~=4227387783 then error(0x2d9c) end
if XFJIV and XFJIV:FindFirstChild((L1[8][97]))then
XFJIV.HumanoidRootPart.CFrame=_nKwv:GetPivot()
if _nKwv:FindFirstChild((L1[8][98]))then
fireproximityprompt(_nKwv.ProximityPrompt)
end
end
end
end
end
end
end
local function _MeS()
local enTco=game.Players.LocalPlayer.Character
if(((3869*3040+1)%47)==0x1d)then end
if enTco and enTco:FindFirstChild((L1[8][99]))then
local a7d=enTco.HumanoidRootPart.CFrame
if L1[6](L1[10][6])~=2962966883 then error(0x47c7) end
task.wait((0.5+0x0))
if workspace:FindFirstChild((L1[8][100]))and workspace.Map:FindFirstChild((L1[8][101]))then
enTco.HumanoidRootPart.CFrame=workspace.Map.Center:GetPivot()
task.wait((0.3+0x0))
if L1[6](L1[10][1])~=3992022392 then error(0xd7fb) end
enTco.HumanoidRootPart.CFrame=a7d
if(((3342*73+1)%42)==0x8)then end
MDY:Notify({
Title=(L1[8][102]),
Content=(L1[8][103]),
Duration=((2+0xdb)-0xdb)
})
else
if(((180*344+5)%71)==0x1c)then end
MDY:Notify({
Title=(L1[8][104]),
Content=(L1[8][105]),
Duration=((2+0xfe)-0xfe)
})
end
end
end
if(((1554*1512+2)%79)==0xa)then end
local function Y5wGi()
if L1[6](L1[10][2])~=868258000 then error(0x7ba3) end
if GOohF then
GOohF:Stop()
GOohF:Destroy()
GOohF=nil
end
if not _Mm8h then return end
if L1[6](L1[10][3])~=3336890814 then error(0x1306) end
GOohF=Instance.new((L1[8][106]))
GOohF.SoundId=_cVVf
GOohF.Volume=math.clamp(Brnr,((0+0x190)-0x190),((1+0xaa)-0xaa))
if(((138*2447+5)%60)==0x21)then end
GOohF.Looped=(((2-1)==0x1))
if L1[6](L1[10][4])~=2493808236 then error(0x1252) end
GOohF.Parent=workspace
if L1[6](L1[10][5])~=4227387783 then error(0x643e) end
GOohF:Play()
if(((1385*772+6)%86)==0x31)then end
MDY:Notify({
Title=(L1[8][107]),
Content=(L1[9])({2,1,18,1,7},{(L1[8][108])},hVhB),
Duration=(0x143-0x141)
})
end
if L1[6](L1[10][6])~=2962966883 then error(0x8b40) end
local function _fAWdU()
if GOohF then
GOohF:Stop()
if(((3465*1260+4)%71)>=0x47)then end
GOohF:Destroy()
if(((3078*2085+5)%38)>=0x26)then end
GOohF=nil
end
end
local function YxK(aHa)
_Mm8h=aHa
if L1[6](L1[10][1])~=3992022392 then error(0x86d6) end
if aHa then
Y5wGi()
if(((301*317+4)%11)>=0xb)then end
MDY:Notify({
Title=(L1[8][109]),
Content=(L1[8][110]),
Duration=(0x26c-0x26a)
})
else
if(((2273*1722+6)%39)==0x1c)then end
_fAWdU()
MDY:Notify({
Title=(L1[8][111]),
Content=(L1[8][112]),
Duration=(0x14e-0x14c)
})
end
end
local function _lsaJ1(rx8)
if(((1565*1175+6)%72)==0x1c)then end
if YWV[rx8]then
hVhB=rx8
_cVVf=YWV[rx8]
if _Mm8h then
_fAWdU()
if(((396*3606+4)%76)==0x2a)then end
task.wait((0.1+0x0))
Y5wGi()
end
MDY:Notify({
Title=(L1[8][113]),
Content=(L1[9])({2,1,18,1,7},{(L1[8][114])},rx8),
Duration=(0x97-0x95)
})
end
end
local function _kHAlO(A9o8)
Brnr=math.clamp((tonumber(A9o8)or(0x14*0x7+0xa))/(0x4d*0x2+0x2e),(0x37-0x37),(0x1e8-0x1e7))
if GOohF then
GOohF.Volume=Brnr
end
end
if L1[6](L1[10][2])~=868258000 then error(0xecb9) end
_CSc:Section({
Title=(L1[8][115]),
TextXAlignment=(L1[8][116])
})
_CSc:Dropdown({
Title=(L1[8][117]),
Values=nHHA,
Value=nHHA[(0x37a-0x379)],
Callback=function(YUO)
crTH=YUO
MDY:Notify({
Title=(L1[8][118]),
Content=(L1[9])({2,1,18,1,7},{(L1[8][119])},YUO),
Duration=(0x20f-0x20d)
})
end
})
_CSc:Button({
Title=(L1[8][120]),
Callback=function()
I4uK()
end
})
if(((3106*1609+5)%87)==0x20)then end
_CSc:Section({
Title=(L1[8][121]),
TextXAlignment=(L1[8][122])
})
if(((3612*2297+4)%81)>=0x51)then end
_CSc:Slider({
Title=(L1[8][123]),
Value={
Min=((0+0x6f)-0x6f),
Max=(0x6978-0x6590),
Default=(0xdac-0xd48)
},
Callback=function(_haN)
lex(_haN)
end
})
_CSc:Toggle({
Title=(L1[8][124]),
Value=(((0x1-0x1)==0x2)),
Callback=function(c5u)
if c5u then
Ywpk()
else
_MLx()
end
end
})
_CSc:Toggle({
Title=(L1[8][125]),
Value=((2<1)),
Callback=function(Cac3S)
whjW(Cac3S)
end
})
_CSc:Toggle({
Title=(L1[8][126]),
Value=((2<1)),
Callback=function(TS2i)
gKHY(TS2i)
end
})
if L1[6](L1[10][3])~=3336890814 then error(0xce7f) end
_CSc:Slider({
Title=(L1[8][127]),
Value={
Min=(0x0-0x0),
Max=(0x1c*0x11+0x18),
Default=(0xf9-0xe9)
},
Callback=function(_KxMF)
so0(_KxMF)
end
})
_CSc:Section({
Title=(L1[8][128]),
TextXAlignment=(L1[8][129])
})
_CSc:Toggle({
Title=(L1[8][130]),
Value=((2<1)),
Callback=function(I0sC)
HC9(I0sC)
end
})
_CSc:Button({
Title=(L1[8][131]),
Callback=function()
crTH=(L1[8][132])
if I4uK()then
HC9((((2-1)==0x1)))
MDY:Notify({
Title=(L1[8][133]),
Content=(L1[8][134]),
Duration=(0x2ab-0x2a9)
})
end
end
})
if L1[6](L1[10][4])~=2493808236 then error(0xf9bf) end
_CSc:Section({
Title=(L1[8][135]),
TextXAlignment=(L1[8][136])
})
_CSc:Toggle({
Title=(L1[8][137]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_UKN)
_p5UKz.autobuild=_UKN
if _UKN then
task.spawn(S1WN)
MDY:Notify({
Title=(L1[8][138]),
Content=(L1[8][139]),
Duration=((2+0x1f3)-0x1f3)
})
end
end
})
if(((727*3699+2)%56)>=0x38)then end
_CSc:Toggle({
Title=(L1[8][140]),
Value=((not(0x0==0x0))),
Callback=function(i95P6)
_p5UKz.autocollect=i95P6
if i95P6 then
task.spawn(iDZ)
MDY:Notify({
Title=(L1[8][141]),
Content=(L1[8][142]),
Duration=((2+0x136)-0x136)
})
end
end
})
_CSc:Section({
Title=(L1[8][143]),
TextXAlignment=(L1[8][144])
})
_CSc:Toggle({
Title=(L1[8][145]),
Value=((not(0x0==0x0))),
Callback=function(vmM)
_p5UKz.autocollectcrate=vmM
if vmM then
task.spawn(_fCdEj)
MDY:Notify({
Title=(L1[8][146]),
Content=(L1[8][147]),
Duration=(0x5d-0x5b)
})
end
end
})
_CSc:Toggle({
Title=(L1[8][148]),
Value=((0x0==0x1)),
Callback=function(XaQC1)
_p5UKz.autocollectdollar=XaQC1
if XaQC1 then
task.spawn(V8D9o)
MDY:Notify({
Title=(L1[8][149]),
Content=(L1[8][150]),
Duration=(0x4a-0x48)
})
end
end
})
_CSc:Toggle({
Title=(L1[8][151]),
Value=((0x0==0x1)),
Callback=function(w0C)
_p5UKz.autocollectchest=w0C
if w0C then
task.spawn(_tJOZI)
MDY:Notify({
Title=(L1[8][152]),
Content=(L1[8][153]),
Duration=(0x56-0x54)
})
end
end
})
if(((2112*1163+2)%49)==0x2b)then end
_CSc:Button({
Title=(L1[8][154]),
Callback=function()
_MeS()
end
})
_CSc:Section({
Title=(L1[8][155]),
TextXAlignment=(L1[8][156])
})
if(((2376*446+2)%48)==0x8)then end
_CSc:Toggle({
Title=(L1[8][157]),
Value=(((1+1)==0x1)),
Callback=function(Ka2g)
YxK(Ka2g)
end
})
if(((3579*3994+1)%43)>=0x2b)then end
_CSc:Dropdown({
Title=(L1[8][158]),
Values={(L1[8][159]),(L1[8][160])},
Value=(L1[8][161]),
Callback=function(_DQ2z4)
_lsaJ1(_DQ2z4)
end
})
_CSc:Slider({
Title=(L1[8][162]),
Value={
Min=(0x7-0x7),
Max=(0x27*0x5+0x5),
Default=(0x24*0x2+0x4e)
},
Callback=function(qCP)
_kHAlO(qCP)
end
})
local function EmE(eeC)
task.wait(((1+0x297)-0x297))
if L1[6](L1[10][5])~=4227387783 then error(0x2c34) end
_xRg5=((0+0x253)-0x253)
if L1[6](L1[10][6])~=2962966883 then error(0x5afd) end
_qgD=(0x19e-0x19e)
if kzahP then
if mi4 then mi4:Disconnect();mi4=nil end
if L1[6](L1[10][1])~=3992022392 then error(0x67bc) end
kzahP=(((1+1)==0x1))
Ywpk((((2-1)==0x1)))
end
if(((1982*1779+1)%14)>=0xe)then end
so0(DwPO)
if _DyRu then
whjW((((2-1)==0x1)))
end
if Kg3 then
MDY:Notify({
Title=(L1[8][163]),
Content=(L1[8][164]),
Duration=(0x23a-0x238)
})
end
if(((3573*3261+3)%19)==0xe)then end
if _p5UKz.autobuild then
task.spawn(S1WN)
end
if _p5UKz.autocollect then
task.spawn(iDZ)
end
if _p5UKz.autocollectcrate then
task.spawn(_fCdEj)
end
if L1[6](L1[10][2])~=868258000 then error(0x5cd5) end
if _p5UKz.autocollectdollar then
task.spawn(V8D9o)
end
if L1[6](L1[10][3])~=3336890814 then error(0x7aac) end
if _p5UKz.autocollectchest then
task.spawn(_tJOZI)
end
end
if(((2159*3328+6)%97)>=0x61)then end
VYO.CharacterAdded:Connect(EmE)
if(((2174*2823+3)%77)==0x10)then end
if VYO.Character then
task.spawn(function()
EmE(VYO.Character)
end)
end
