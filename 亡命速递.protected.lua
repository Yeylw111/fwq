--[[ This file is protected by ylw ]]
local _yLf={}
_yLf[1],_yLf[2],_yLf[3]=string.byte,string.char,table.concat
_yLf[4]=(function()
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
_yLf[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_yLf[1](s,i))%0x100000000 end
return h%0x100000000
end
_yLf[5]={}
do local t="efAYRGXbcDqzVstW" for i=1,#t do _yLf[5][_yLf[1](t,i)]=i-1 end end
_yLf[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_yLf[2](_yLf[4](_yLf[5][_yLf[1](s,i*2-1)]*16+_yLf[5][_yLf[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_yLf[2]((_yLf[5][_yLf[1](s,i*2-1)]*16+_yLf[5][_yLf[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_yLf[4](_yLf[5][_yLf[1](s,i*2-1)]*16+_yLf[5][_yLf[1](s,i*2)],(k*j)%256) o[j]=_yLf[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_yLf[2]((_yLf[5][_yLf[1](s,i*2-1)]*16+_yLf[5][_yLf[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_yLf[2](_yLf[4](_yLf[5][_yLf[1](s,i*2-1)]*16+_yLf[5][_yLf[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_yLf[5][_yLf[1](s,i*2-1)]*16+_yLf[5][_yLf[1](s,i*2)] o[j]=_yLf[2]((255-((e-(k+j*9)%256))%256)) end
end
return _yLf[3](o)
end
_yLf[8]={((_yLf[7]("zDqeqYqqqtsqVVVDDzcsDcsVDADfcWDXbRXXbAbDXcXAbebDbbXcbqRVGfeXRcRfGVfzXt",(0xe7),5)) .. (_yLf[7]("zRqszzqstVsfsAVDVRVYDsDbDYczsRDXXRXGXYbDAAbsbAbWbbYYbARYRVRXeGGqRDRe",(0xe7),5))),((_yLf[7]("eRYeezeDGVseWY",(0x3b),1))),((_yLf[7]("cDbqbYGf",(0xef),1))),((_yLf[7]("GfRWfDRGGYYG",(0x18),5))),((_yLf[7]("GRReGzGDXVeeeY",(0xb),1))),((_yLf[7]("cfcVcWzeXDGtXfcsGeYRYcAYAGftRsRRYetttcszsAsG",(0x35),6)) .. (_yLf[7]("DGcDzDXVbeXcGAcVYzRcAtXcfWARfYeDYzYeAbftVWsf",(0x35),6)) .. (_yLf[7]("DDcAbVbfGWGtXeGVRsRAYWAqAGGXeteqeDWRADsVtAsV",(0x35),6)) .. (_yLf[7]("bcXcGsDXcAcebXXzXYGXRVRbRYYRAcAffttbsD",(0x35),6))),((_yLf[7]("cfbfbDcs",(0xc9),6))),((_yLf[7]("AAVsVAtqsDsbqtzb",(0x6a),1))),((_yLf[7]("RXbsXzRtXzYfAeYeebfV",(0xf7),1))),((_yLf[7]("sAsstXsVsqqVzVcbcfcc",(0x7a),1))),((_yLf[7]("zfXVbcbWXeRXAeAqYAesfzWX",(0xe6),1))),((_yLf[7]("sDtstVtRDDVssR",(0x6e),4))),((_yLf[7]("sszqstqVWbtc",(0x1c),5)) .. (_yLf[7]("stDqtXqftDWV",(0x1c),5)) .. (_yLf[7]("sscXWDqYVDtY",(0x1c),5))),((_yLf[7]("qeVezVVqzqsRqe",(0x40),5))),((_yLf[7]("sbqccqVDbeDbztGeXqqWRfRt",(0x8),4))),((_yLf[7]("tqDeqGzXzzYqAb",(0xbc),1))),((_yLf[7]("bRADeRbWfRAsRGYffWRGYceXcWDc",(0xc7),5))),((_yLf[7]("tRDstqtWqeWsWXzA",(0x5f),5))),((_yLf[7]("feetetbWbqebeb",(0x98),5))),((_yLf[7]("zX",(0xe3),6))),((_yLf[7]("RGXYGbYbRRRVRzYDAtAz",(0x8),4))),((_yLf[7]("VWDbYtzbVtGXRs",(0x48),3))),((_yLf[7]("YfAqAYezWWWttttcWb",(0x46),6))),((_yLf[7]("YseftXWGWYWDsAzXqbzbccDs",(0x5c),1))),((_yLf[7]("fGYVYbAteVfDAfAeeteYee",(0x2e),4))),((_yLf[7]("eXYRfceYWfWeWA",(0x43),1)) .. (_yLf[7]("fDYYfqeAWesVWW",(0x43),1)) .. (_yLf[7]("YtYVesfAWX",(0x43),1))),((_yLf[7]("VWbWtXfeWbte",(0xae),3)) .. (_yLf[7]("YsXtAXWYGRYe",(0xae),3)) .. (_yLf[7]("bttceYcffAAV",(0xae),3)) .. (_yLf[7]("RqqWseGRttzX",(0xae),3)) .. (_yLf[7]("DcWbXb",(0xae),3))),((_yLf[7]("eRfVeReY",(0xb1),5))),((_yLf[7]("ADGYXzeW",(0xee),6)) .. (_yLf[7]("GGAYXtbA",(0xee),6)) .. (_yLf[7]("GtcYfqbX",(0xee),6)) .. (_yLf[7]("AVbfGGeW",(0xee),6)) .. (_yLf[7]("GVXb",(0xee),6))),((_yLf[7]("WbVfVVVXVGtbsWsYszzR",(0x51),5))),((_yLf[7]("sVVbVYzzDWzDqXDtDDbz",(0x22),2))),((_yLf[7]("eRYGVbebfYqWeqsVDfzGqWbq",(0x56),6))),((_yLf[7]("zzcYDRDsDfXsXVXV",(0xf8),5))),((_yLf[7]("XtzGtcWWeAsDGscf",(0x5),3))),((_yLf[7]("RzAtWWYzRctRfqWsVDeXfVqq",(0x8b),6))),((_yLf[7]("YRfqecfGfbYYfbfsfstttetV",(0x32),5))),((_yLf[7]("WssbVGsRsAss",(0x56),5)) .. (_yLf[7]("VtVXsesVtcVq",(0x56),5)) .. (_yLf[7]("VeVesRsWst",(0x56),5))),((_yLf[7]("XRfzztRRYDRWAftDGsAe",(0x5),3))),((_yLf[7]("Dc",(0xde),1))),((_yLf[7]("DeqqqVcGDWXebfXDRWGYfbAGYffDfDtAWbzf",(0xb5),1)) .. (_yLf[7]("cfqYzGcVDcbbYtRtGYRRYeYRYYRGAcWbWstW",(0xb5),1)) .. (_yLf[7]("qbzsqcDescGeXRbVRbGtAqYefXeqfXtfWtWq",(0xb5),1))),((_yLf[7]("ccDeAVbGRAfAGsRzWAYAYAsq",(0xb8),6))),((_yLf[7]("AeeAfcfffXtVtRVstGtWWYWcWAWt",(0x38),5))),((_yLf[7]("DsqszXzW",(0xe9),5)) .. (_yLf[7]("zzzbzAzq",(0xe9),5)) .. (_yLf[7]("cbzbzRqq",(0xe9),5)) .. (_yLf[7]("cGzDqDqq",(0xe9),5))),((_yLf[7]("fcDVzcVYqbzY",(0xf1),1))),((_yLf[7]("YRttWGtWtbtWtXWeWD",(0xbd),5)) .. (_yLf[7]("fcVGtstbtztetqWX",(0xbd),5))),((_yLf[7]("DtftftbzeWYVAeGGXGeDXsqc",(0x6a),1))),((_yLf[7]("fDeVetfc",(0x62),6)) .. (_yLf[7]("fffzfeef",(0x62),6)) .. (_yLf[7]("ffADeWeG",(0x62),6)) .. (_yLf[7]("ftfzefWz",(0x62),6)) .. (_yLf[7]("eG",(0x62),6))),((_yLf[7]("VbzWqzzcDDDsbq",(0x23),2))),((_yLf[7]("WDfeeefY",(0x52),4)) .. (_yLf[7]("etfXtcec",(0x52),4)) .. (_yLf[7]("ttfeeRfe",(0x52),4)) .. (_yLf[7]("eqfceteV",(0x52),4))),((_yLf[7]("bcXtGtGWGbRfXfYfAcAXAWeeeAAX",(0x5f),6))),((_yLf[7]("XscGbtbqcfbfbfXG",(0xda),4))),((_yLf[7]("qRcXDAXYXqGXGzAGYWYW",(0xd8),1))),((_yLf[7]("tfDRzXVWcAtz",(0xf7),1))),((_yLf[7]("ffstsGVYtD",(0x27),6)) .. (_yLf[7]("sWtAsqVWzs",(0x27),6)) .. (_yLf[7]("tbtcteVqtq",(0x27),6)) .. (_yLf[7]("sRVq",(0x27),6))),((_yLf[7]("cbXAqRGRYbcW",(0xa3),2))),((_yLf[7]("ADfzWftctttD",(0x3c),5)) .. (_yLf[7]("fqeqtRtesRWt",(0x3c),5)) .. (_yLf[7]("fReVtetYtA",(0x3c),5))),((_yLf[7]("tssWsbszzA",(0x5e),2))),((_yLf[7]("GzbsbqbR",(0x86),5))),((_yLf[7]("YAbbscGssWsYARGcDqGtceAb",(0xb3),3))),((_yLf[7]("RARR",(0x92),5))),((_yLf[7]("DXYXeXRXVbcXWXYbfXYbRXRR",(0xd0),3))),((_yLf[7]("RDRtfDYsADYXfbfzWc",(0xa1),2))),((_yLf[7]("GeRfRqRc",(0xd),5))),((_yLf[7]("XRGDGXGtReAWARRA",(0x82),6))),((_yLf[7]("ztzGqYVDDYDDcXcqDq",(0xda),6))),((_yLf[7]("VcVDsYVXqDqzqfcXXD",(0x8b),1))),((_yLf[7]("Rebfbqbc",(0x85),5))),((_yLf[7]("bXqqctGfRXfqbtVe",(0x44),3))),((_yLf[7]("ADefeGeefcfb",(0xb4),5))),((_yLf[7]("AXectVWztbsGVDqzztcccA",(0x62),1))),((_yLf[7]("qXtRXAGAAtXVYzAq",(0xbe),3))),((_yLf[7]("Yb",(0xa),1))),((_yLf[7]("XXXRXYGzRbRVRsfD",(0xca),2)) .. (_yLf[7]("bXXsGGYsGqRtRbAY",(0xca),2))),((_yLf[7]("zeVqsbVRqqzXVAzW",(0x8d),4))),((_yLf[7]("sXszsVqc",(0x59),2)) .. (_yLf[7]("sDsbsXVt",(0x59),2)) .. (_yLf[7]("tDsssXzA",(0x59),2)) .. (_yLf[7]("tDteVcze",(0x59),2))),((_yLf[7]("zqXVbWXDbWbt",(0xe9),1))),((_yLf[7]("cGzRqcqfqq",(0x60),5))),((_yLf[7]("VAAXfqAWcf",(0x84),3))),((_yLf[7]("XG",(0x48),1))),((_yLf[7]("AeRqsR",(0x86),3))),((_yLf[7]("WWtqtAtA",(0x6f),2))),((_yLf[7]("fsRG",(0x5a),1))),((_yLf[7]("DWDXbtXXbRbzXAYV",(0xf3),2))),((_yLf[7]("ffADYAeY",(0x2b),5)) .. (_yLf[7]("YbYYYXeX",(0x2b),5)) .. (_yLf[7]("ezYYYefX",(0x2b),5)) .. (_yLf[7]("eDYsAsfX",(0x2b),5))),((_yLf[7]("YtfReDtGWftbtqWcttWeWDWs",(0x3a),5))),((_yLf[7]("sqWtVAssqqzX",(0x85),1))),((_yLf[7]("RGXzbtbGRYbbXzXc",(0x82),5))),((_yLf[7]("qfqfDeccDRbVbYbsXDbfXRYc",(0xe8),2))),((_yLf[7]("WVqVzzzDDzDbXeXRbVRcGzAf",(0xa8),1))),((_yLf[7]("VsWWtqVtVqqRzfqzcsDzXqbX",(0x77),1))),((_yLf[7]("bAGcGtbRfqeA",(0x86),3))),((_yLf[7]("sXsAVzqD",(0x4e),2))),((_yLf[7]("AVRDYDYGYb",(0x1c),4))),((_yLf[7]("WGteVWWY",(0x33),6)) .. (_yLf[7]("WAtRsGVs",(0x33),6)) .. (_yLf[7]("tAstsGtD",(0x33),6)) .. (_yLf[7]("tAsztYtz",(0x33),6))),((_yLf[7]("YsqqzzecAz",(0xff),3))),((_yLf[7]("btbVqqXz",(0x2e),3))),((_yLf[7]("AsfWeqtttqVRsfVzqszzcqDX",(0x57),1))),((_yLf[7]("WXWRtVscWf",(0x36),6))),((_yLf[7]("tesVsGzY",(0x58),2))),((_yLf[7]("esYWAqeteqtRWftzVsszqqzX",(0x37),1))),((_yLf[7]("cesYbAeGzDfVbtstqXsecRWe",(0x7e),3))),((_yLf[7]("ctbDXccV",(0xcc),6)) .. (_yLf[7]("czbsXtXX",(0xcc),6)) .. (_yLf[7]("bzbbXtcA",(0xcc),6)) .. (_yLf[7]("bzbRbVcR",(0xcc),6))),((_yLf[7]("etqefAYb",(0x72),3))),((_yLf[7]("DRzfqfDsDW",(0xb4),4))),((_yLf[7]("bVYGYbAD",(0x1d),5)) .. (_yLf[7]("btAWAWAq",(0x1d),5)) .. (_yLf[7]("GcAYYbeY",(0x1d),5)) .. (_yLf[7]("GYAfAfAq",(0x1d),5)) .. (_yLf[7]("GcAR",(0x1d),5))),((_yLf[7]("AXVestfRzRVseXqRqDWXVccb",(0xbd),4))),((_yLf[7]("qAsfVzVfDVzcqcqVbtqADecVDfcGbW",(0x9a),4))),((_yLf[7]("WeWGVetRsessztVADW",(0x48),2))),((_yLf[7]("AqezeRft",(0x32),5))),((_yLf[7]("fReXfztXVeWVVssA",(0x4f),1))),((_yLf[7]("zqVzVctz",(0x9f),3))),((_yLf[7]("YVRRGqAefbfVeXecWbtzeRsWtfVqtD",(0x28),6))),((_yLf[7]("XRRDRcRebzGbRsRV",(0x90),5))),((_yLf[7]("btXqbYcc",(0xc3),6))),((_yLf[7]("WAqsqtze",(0xa8),1))),((_yLf[7]("XcYRbc",(0x25),5))),((_yLf[7]("VfzXbRqqDtct",(0xb5),6))),((_yLf[7]("sRzVzcVcqfqYDXDcbVDG",(0xe0),6))),((_yLf[7]("VVsYVsVtztztVeqz",(0x92),4))),((_yLf[7]("beAzGXtcYYstseVzGXbqXeWtsAAcqX",(0x28),3))),((_yLf[7]("VttbtfWbsGWzsD",(0xc6),5)) .. (_yLf[7]("WzsRWDWbWRtVtR",(0xc6),5)) .. (_yLf[7]("tfWYWbWRWtWq",(0xc6),5))),((_yLf[7]("sXcXcXbbWXWG",(0xd0),3)) .. (_yLf[7]("qbAGeXAXtbVX",(0xd0),3)) .. (_yLf[7]("RXYXXXcbAX",(0xd0),3))),((_yLf[7]("btGDGsRDGYAbfXAzYDAbAfAe",(0x98),5))),((_yLf[7]("zYqtqRqGDWXV",(0x22),2))),((_yLf[7]("XfbDbDbARR",(0x89),5))),((_yLf[7]("GqWRfARctcefYqsqecAqVWsf",(0x89),4))),((_yLf[7]("VttttWsztYVsVqsXztzqzWzY",(0x76),4))),((_yLf[7]("RDXYXtRARXAeAsAWeDfbtttq",(0xf3),1))),((_yLf[7]("fWYWReAVYRftfz",(0x25),4)) .. (_yLf[7]("RqAGAsYDADAAAV",(0x25),4)) .. (_yLf[7]("fDYDAsYGADAAfV",(0x25),4))),((_yLf[7]("sqeDeYWD",(0x62),4)) .. (_yLf[7]("tDWsWAWG",(0x62),4)) .. (_yLf[7]("eteRsRWc",(0x62),4)) .. (_yLf[7]("WqWXWztW",(0x62),4)) .. (_yLf[7]("Ws",(0x62),4))),((_yLf[7]("beGbefGqYVtGeWAcVseAfbzYtGWWDG",(0x75),6))),((_yLf[7]("AXffeeAR",(0x64),6)) .. (_yLf[7]("AYfGeXWt",(0x64),6)) .. (_yLf[7]("fYeWeXfq",(0x64),6)) .. (_yLf[7]("fYeVfRfV",(0x64),6))),((_yLf[7]("eqeffq",(0x57),6))),((_yLf[7]("tAAsXReV",(0x49),3))),((_yLf[7]("WRqAqYzczqDXbXXG",(0xa9),1))),((_yLf[7]("XecWcDbWRtbGXsXcGVGGXf",(0xdc),4)) .. (_yLf[7]("XRcfbVGGbDXbXYXcGVGX",(0xdc),4))),((_yLf[7]("GqYbceqWRqAbGAftXD",(0x6c),3))),((_yLf[7]("VqztqWDR",(0x40),2))),((_yLf[7]("RfbWXYbY",(0x2),5))),((_yLf[7]("XqGtRqGYRfGsXzGWYYYeYt",(0x13),5))),((_yLf[7]("ztcDDXRsXbXAXtXsXG",(0xfb),5))),((_yLf[7]("zGbWbqRG",(0xf0),1)) .. (_yLf[7]("DYXGbtRe",(0xf0),1)) .. (_yLf[7]("qWXGbcGe",(0xf0),1)) .. (_yLf[7]("qsXzXGGe",(0xf0),1))),((_yLf[7]("sAVeWtcRtRsYXsADAARqesRD",(0x2d),1))),((_yLf[7]("sbRRWYAYctDsXzcq",(0x9e),3)) .. (_yLf[7]("zXeRbAYeXtYVXcsD",(0x9e),3))),((_yLf[7]("qXYfARAfzYfDRVcssqRDYqAW",(0xa1),3))),((_yLf[7]("XeRVRRRGRfff",(0xc4),2))),((_yLf[7]("YbYGYeXAfVfcGDRYAcYA",(0xcd),2))),((_yLf[7]("AXRctAceXtYeAWccVeXW",(0x8a),3))),((_yLf[7]("szVXtzzbzzDtqsDDqV",(0xf4),6))),((_yLf[7]("DGDfDeDz",(0xe0),6))),((_yLf[7]("qWsfVqzsqYqWzeqD",(0x94),4))),((_yLf[7]("tAVbVqVA",(0xd1),5))),((_yLf[7]("RVXWGVXARfGtGXRDRWYsRXRfezAGYf",(0xf6),4))),((_yLf[7]("qRDWDVXXRYRfRDRq",(0xd6),1))),((_yLf[7]("zcDWbAXV",(0xfc),5))),((_yLf[7]("WtzVtqWq",(0x8e),3))),((_yLf[7]("XVAcXR",(0x23),5))),((_yLf[7]("AXfqfARVeteb",(0x4),4))),((_yLf[7]("VADGtXAzVzGVstXesYWb",(0xc2),3))),((_yLf[7]("RYGzYWAqeefYez",(0x24),1))),((_yLf[7]("bcRbeWXcAqfqGcfWtzRqWReq",(0x6a),4))),((_yLf[7]("qGzzzVzXzAqc",(0x64),5))),((_yLf[7]("DYcscfbcRV",(0xfc),2))),((_yLf[7]("RsfXYcRzYRff",(0x51),5)) .. (_yLf[7]("RAfYAYRcfVfX",(0x51),5)) .. (_yLf[7]("RefDADRcAReR",(0x51),5)) .. (_yLf[7]("czcXcG",(0x51),5))),((_yLf[7]("fefqzceXRW",(0xaa),3))),((_yLf[7]("tY",(0xc9),1))),((_yLf[7]("Ys",(0x6a),6))),((_yLf[7]("WWYXGtGXfVXbztbbAs",(0x18),3))),((_yLf[7]("tzsbDGtqqtbDqWVRXeDAqVRA",(0x22),6))),((_yLf[7]("VbzsqsqtqXDezebVbRXXbtGDRzRfXV",(0xa5),6))),((_yLf[7]("tzWbqstbWeDYtbszbcVqqRGVDtbARe",(0x20),6))),((_yLf[7]("AAVGXXWztzAVftWezYVb",(0xf2),3))),((_yLf[7]("ettVtAsfsGsVzt",(0x6f),1)))}
_yLf[9]=function(LL,CFs,...)
local gt={}
local _PQa=0
local iEo={...}
local _ym=1
while _ym<=#LL do
local FRV=LL[_ym]
if FRV==8 then _ym=_ym+1 _PQa=_PQa+1 gt[_PQa]=CFs[LL[_ym]]
elseif FRV==11 then _ym=_ym+1 _PQa=_PQa+1 gt[_PQa]=iEo[LL[_ym]]
elseif FRV==18 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]+gt[_PQa+1]
elseif FRV==12 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]-gt[_PQa+1]
elseif FRV==14 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]*gt[_PQa+1]
elseif FRV==4 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]/gt[_PQa+1]
elseif FRV==13 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]%gt[_PQa+1]
elseif FRV==16 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]//gt[_PQa+1]
elseif FRV==5 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]^gt[_PQa+1]
elseif FRV==19 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]..gt[_PQa+1]
elseif FRV==7 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]==gt[_PQa+1]
elseif FRV==6 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]~=gt[_PQa+1]
elseif FRV==3 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]<gt[_PQa+1]
elseif FRV==17 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]<=gt[_PQa+1]
elseif FRV==2 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]>gt[_PQa+1]
elseif FRV==10 then _PQa=_PQa-1 gt[_PQa]=gt[_PQa]>=gt[_PQa+1]
elseif FRV==9 then gt[_PQa]=-gt[_PQa]
elseif FRV==1 then gt[_PQa]=not gt[_PQa]
elseif FRV==15 then gt[_PQa]=#gt[_PQa]
end
_ym=_ym+1
end
return gt[_PQa]
end
do
local ok3,b=pcall(function() return _yLf[1]("A",1)==65 and _yLf[2](66)=="B" and _yLf[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xb12c) end
end
_yLf[10]={"e91d57738ca45","24cc1321325c2b69d4a336ca23","532826a93d493e5101802c847ba7","0a48f6081f4bfaf703547ce"}
if _yLf[6](_yLf[10][1])~=4087234202 or _yLf[6](_yLf[10][2])~=3158726283 or _yLf[6](_yLf[10][3])~=4023913303 or _yLf[6](_yLf[10][4])~=205672615 then error(0x18bc) end
_yLf[11]=loadstring or load
local _V5V2=(_yLf[11])(game:HttpGet((_yLf[8][1])))()
local Y3XE=_V5V2:CreateWindow({
Title=(_yLf[8][2]),
Icon=(_yLf[8][3]),
Author=(_yLf[8][4]),
Folder=(_yLf[8][5]),
Background=(_yLf[8][6]),
Transparent=(((2-1)==0x1)),
Size=UDim2.fromOffset((0xf0*0x2+0x64),(0x8*0x39+0x4)),
Transparency=(0.0*1.0),
Theme=(_yLf[8][7]),
SideBarWidth=(0x63*0x2+0x2),
ScrollBarEnabled=((0x0==0x0)),
})
if(((2349*114+1)%69)==0x3f)then end
local Q53=Y3XE.UIElements.Main
if(((1099*4090+5)%51)==0x13)then end
if Q53 then
local _g0JwM=Instance.new((_yLf[8][8]))
if _yLf[6](_yLf[10][1])~=4087234202 then error(0xe18f) end
_g0JwM.Name=(_yLf[8][9])
_g0JwM.Thickness=(1.5+0x0)
_g0JwM.Color=Color3.fromRGB((0x2*0x1e+0x0),(0x2e8-0x252),(0xc*0x2+0xe7))
if(((1394*1060+6)%60)==0x2a)then end
_g0JwM.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((622*382+1)%63)==0x1c)then end
local ZoDC6=Instance.new((_yLf[8][10]))
if(((513*1456+3)%80)>=0x50)then end
ZoDC6.Name=(_yLf[8][11])
if _yLf[6](_yLf[10][2])~=3158726283 then error(0x9852) end
ZoDC6.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xeb-0xeb),Color3.fromRGB((0x1ce8-0x1c20),(0x2f8-0x20d),((255+0x1eb)-0x1eb))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x18*0x5+0x0),((190+0x23a)-0x23a),(0x5c*0x2+0x47))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x28*0x1+0x0),((130+0xbc)-0xbc),(0x371-0x272))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x3*0x6+0x2),((70+0x20f)-0x20f),(0x318-0x250))),
ColorSequenceKeypoint.new((0x1f9-0x1f8),Color3.fromRGB((0x4*0x2+0x0),((20+0x250)-0x250),(0x9*0x2+0x2a)))
})
ZoDC6.Enabled=(((0x1+0x0)==0x1))
ZoDC6.Offset=Vector2.new((0x8c-0x8c),(0x29b-0x29b))
_g0JwM.Parent=Q53
if _yLf[6](_yLf[10][3])~=4023913303 then error(0x14ec) end
ZoDC6.Parent=_g0JwM
if _yLf[6](_yLf[10][4])~=205672615 then error(0x5d86) end
task.spawn(function()
local hfJ=(0x460-0x438)
while Q53 and Q53.Parent do
task.wait((0.01+0x1-0x1))
ZoDC6.Rotation=(ZoDC6.Rotation+hfJ*(0.1*1.0))%(0xc*0x1e+0x0)
end
end)
end
Y3XE:EditOpenButton({
Title=(_yLf[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x24e)-0x24e),(0x8d-0x7d)),
StrokeThickness=(0x14-0x12),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2d0-0x2d0),Color3.fromRGB((0x3b2-0x2ea),(0x18c9-0x17de),(0x59*0x2+0x4d))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x12*0x2+0x36),(0x2a*0x2+0x56),(0x7f8-0x6f9))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB(((30+0x2b1)-0x2b1),((110+0x287)-0x287),(0x8*0x1f+0x7))),
ColorSequenceKeypoint.new((0xca-0xc9),Color3.fromRGB((0x1ff-0x1f5),((30+0x247)-0x247),(0x12*0x4+0x8)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if _yLf[6](_yLf[10][1])~=4087234202 then error(0xe659) end
Y3XE:Tag({
Title=(_yLf[8][13]),
Color=Color3.fromHex((_yLf[8][14]))
})
if(((1137*259+1)%30)==0x12)then end
Y3XE:Tag({
Title=(_yLf[8][15]),
Color=Color3.fromHex((_yLf[8][16]))
})
if _yLf[6](_yLf[10][2])~=3158726283 then error(0xc7a1) end
Y3XE:Tag({
Title=(_yLf[8][17])..os.date((_yLf[8][18])),
Color=Color3.fromHex((_yLf[8][19]))
})
getgenv().Aero=getgenv().Aero or{
SpeedEnabled=(((0x1-0x1)==0x2)),
StaminaEnabled=((2<1)),
InvincibleEnabled=(((1+1)==0x1)),
AnySellEnabled=((0x0==0x1)),
FullBrightEnabled=((0x0==0x1)),
AutoCollectEnabled=((not(0x0==0x0))),
AutoOpenEnabled=((not(0x0==0x0))),
AutoNextFloorEnabled=((0x0==0x1)),
AutoPickupEnabled=((2<1)),
AutoCollectEggEnabled=(((0x1-0x1)==0x2)),
AutoStartEnabled=((0x0==0x1)),
AutoStopEnabled=((0x0==0x1)),
StopFloor=(_yLf[8][20]),
}
_G.AeroControls={}
local eCuc=cloneref or(clonereference or function(Uv8w)return Uv8w end)
local fXT=Vector3.new
if(((1734*2705+5)%56)>=0x38)then end
local aWd=CFrame.new
if(((278*1065+1)%62)==0x3)then end
local WeR=task.wait
local wA0DK=task.spawn
local _Iglqf=math.max
if _yLf[6](_yLf[10][3])~=4023913303 then error(0xac5a) end
local _owB=math.min
local tr9qJ=math.clamp
local Avv=string.format
if _yLf[6](_yLf[10][4])~=205672615 then error(0x71db) end
local eTm=pairs
local NU0hM=ipairs
local fvFTU=pcall
local BLe=tick
local EMS={
RunService=eCuc(game:GetService((_yLf[8][21]))),
Players=eCuc(game:GetService((_yLf[8][22]))),
Workspace=eCuc(game:GetService((_yLf[8][23]))),
TweenService=eCuc(game:GetService((_yLf[8][24]))),
HttpService=eCuc(game:GetService((_yLf[8][25]))),
}
if _yLf[6](_yLf[10][1])~=4087234202 then error(0x7569) end
local _hFi=((0x0==0x1))
local HSpG=(0x2ba-0x2ba)
if _yLf[6](_yLf[10][2])~=3158726283 then error(0xf6ea) end
local JBNl1=game:GetService((_yLf[8][26]))
local Wm9Q={
Value=((2<1)),
Set=function(self,_WERL)self.Value=_WERL end
}
local _gdOpQ,Fql4,wKIU
if(((1230*1574+3)%57)==0x13)then end
local _XsjI=Y3XE:Tab({Title=(_yLf[8][27]),Icon=(_yLf[8][28])})
if _yLf[6](_yLf[10][3])~=4023913303 then error(0x11ac) end
_XsjI:Keybind({
Title=(_yLf[8][29]),
Desc=(_yLf[8][30]),
Value=(_yLf[8][31]),
Callback=function(_gQl)
Y3XE:Toggle()
end,
})
if(((189*2761+4)%26)>=0x1a)then end
local qZOaD=_XsjI:Section({Title=(_yLf[8][32]),Box=((not(0x1==0x0))),Opened=((1<2))})
do
local USmmo=((not(0x0==0x0)))
if(((2949*3351+6)%87)>=0x57)then end
local _EYm=(0x12c-0xfa)
if(((239*2366+2)%15)==0x5)then end
local fEEEa=nil
local oG3=nil
local _bhlDA=nil
if _yLf[6](_yLf[10][4])~=205672615 then error(0x2434) end
local function U3gH(_v9bxH)
if not _v9bxH then return end
if(((2985*1928+2)%59)==0x2c)then end
fvFTU(function()
local V5NU0=_v9bxH:FindFirstChildOfClass((_yLf[8][33]))
if V5NU0 then
if not fEEEa then
fEEEa=V5NU0.WalkSpeed
end
V5NU0.WalkSpeed=_EYm
end
end)
end
local function mAcd()
if _yLf[6](_yLf[10][1])~=4087234202 then error(0x46e6) end
if oG3 then return end
local e6lH3=EMS.Players.LocalPlayer
if e6lH3.Character then
U3gH(e6lH3.Character)
end
oG3=EMS.RunService.Heartbeat:Connect(function()
if not USmmo then
if oG3 then
oG3:Disconnect()
oG3=nil
end
return
end
local _Id5u=e6lH3.Character
if _Id5u then
U3gH(_Id5u)
end
end)
_bhlDA=e6lH3.CharacterAdded:Connect(function(_Tbr4)
if USmmo then
task.wait((0.1+0x0))
fEEEa=nil
U3gH(_Tbr4)
end
end)
end
local function OGrl()
if oG3 then
oG3:Disconnect()
oG3=nil
end
if _yLf[6](_yLf[10][2])~=3158726283 then error(0x1365) end
if _bhlDA then
_bhlDA:Disconnect()
_bhlDA=nil
end
local _UR258=EMS.Players.LocalPlayer
if(((3789*512+2)%26)==0xa)then end
if _UR258.Character then
fvFTU(function()
local BrsLH=_UR258.Character:FindFirstChildOfClass((_yLf[8][34]))
if BrsLH and fEEEa then
BrsLH.WalkSpeed=fEEEa
fEEEa=nil
end
end)
end
end
local Lr4=qZOaD:Toggle({
Title=(_yLf[8][35]),
Value=getgenv().Aero.SpeedEnabled,
Callback=function(E8X)
getgenv().Aero.SpeedEnabled=E8X
USmmo=E8X
if E8X then
mAcd()
else
OGrl()
end
end
})
if(((256*787+3)%89)==0x45)then end
_G.AeroControls[(_yLf[8][36])]=Lr4
end
do
local JlHkq=((not(0x0==0x0)))
local TbE=nil
if _yLf[6](_yLf[10][3])~=4023913303 then error(0x1852) end
local function A8QeD()
if TbE then return end
fvFTU(function()
local AmCsS=eCuc(game:GetService((_yLf[8][37])))
local twuGp=eCuc(game:GetService((_yLf[8][38])))
local Rgz=require(AmCsS.Shared.Core.Value)
for RaE,zeU in getconnections(twuGp.PreRender)do
local _SGBBD=debug.info(zeU.Function,(_yLf[8][39]))
if _SGBBD==(_yLf[8][40])then
zeU:Disconnect()
end
end
TbE=twuGp.PreRender:Connect(function()
if JlHkq then
Rgz.Stamina=(0xf*0x6+0xa)
end
end)
end)
end
local function _t15Ax()
if(((565*3503+6)%65)==0x29)then end
if TbE then
TbE:Disconnect()
TbE=nil
end
end
if(((2170*1547+2)%44)>=0x2c)then end
local lsxUl=qZOaD:Toggle({
Title=(_yLf[8][41]),
Value=getgenv().Aero.StaminaEnabled,
Callback=function(_SlQ7U)
getgenv().Aero.StaminaEnabled=_SlQ7U
JlHkq=_SlQ7U
if _SlQ7U then
A8QeD()
else
_t15Ax()
end
end
})
_G.AeroControls[(_yLf[8][42])]=lsxUl
end
do
local _eohS0=(((1+1)==0x1))
local dEXk=nil
local function B1z()
local CCmlp=EMS.Players.LocalPlayer.Character
if CCmlp and CCmlp:FindFirstChild((_yLf[8][43]))then
local NMc=CCmlp.HumanoidRootPart:Clone()
NMc.Parent=CCmlp
end
end
if _yLf[6](_yLf[10][4])~=205672615 then error(0xfe44) end
local function eH3Ma(CVPfB)
if(((1308*1441+5)%44)==0x0)then end
task.wait((0.5+0x1-0x1))
if _eohS0 then
B1z()
end
end
local _EsTF=qZOaD:Toggle({
Title=(_yLf[8][44]),
Value=getgenv().Aero.InvincibleEnabled,
Callback=function(ZSw)
getgenv().Aero.InvincibleEnabled=ZSw
_eohS0=ZSw
if ZSw then
B1z()
if dEXk then
dEXk:Disconnect()
end
dEXk=EMS.Players.LocalPlayer.CharacterAdded:Connect(eH3Ma)
else
if dEXk then
dEXk:Disconnect()
dEXk=nil
end
end
end
})
_G.AeroControls[(_yLf[8][45])]=_EsTF
end
if(((1585*821+4)%65)==0x2f)then end
local _MQNEc=qZOaD:Toggle({
Title=(_yLf[8][46]),
Value=getgenv().Aero.AnySellEnabled,
Callback=function(_Qni)
getgenv().Aero.AnySellEnabled=_Qni
if _Qni then
fvFTU(function()
local DnYi=require(game:GetService((_yLf[8][47])).Shared.Core.TEvent)
local bcb=game:GetService((_yLf[8][48])).LocalPlayer
if bcb.Character and bcb.Character.PrimaryPart then
DnYi.FireRemote((_yLf[8][49]),(((2-1)==0x1)),bcb.Character.PrimaryPart.CFrame.Position,DnYi.UnixTimeMillis())
end
end)
end
end
})
if(((3010*412+6)%84)>=0x54)then end
_G.AeroControls[(_yLf[8][50])]=_MQNEc
local _yDrw=eCuc(game:GetService((_yLf[8][51])))
local zA9To=_yDrw:FindFirstChild((_yLf[8][52]))
local _JqZvV=nil
if(((3128*3785+2)%52)==0x2b)then end
if zA9To then
_JqZvV=zA9To.Density
end
local PmlLX=_yDrw.GlobalShadows
local RWN=_yDrw.ClockTime
local _oXhx=_yDrw.Brightness
local _ubi=_yDrw.FogEnd
local u0Q4=_yDrw.OutdoorAmbient
local _earoG=qZOaD:Toggle({
Title=(_yLf[8][53]),
Value=getgenv().Aero.FullBrightEnabled,
Callback=function(_ngA)
getgenv().Aero.FullBrightEnabled=_ngA
if _ngA then
if zA9To then zA9To.Density=(0x2b8-0x2b8)end
_yDrw.GlobalShadows=((0x0==0x1))
_yDrw.ClockTime=((12+0x82)-0x82)
_yDrw.Brightness=(0x2*0x2+0x0)
_yDrw.FogEnd=((100000+0xbd)-0xbd)
_yDrw.OutdoorAmbient=Color3.fromRGB((0x2*0x2+0x7c),(0xa*0x2+0x6c),(0x151-0xd1))
else
if zA9To and _JqZvV then zA9To.Density=_JqZvV end
_yDrw.GlobalShadows=PmlLX
_yDrw.ClockTime=RWN
_yDrw.Brightness=_oXhx
_yDrw.FogEnd=_ubi
_yDrw.OutdoorAmbient=u0Q4
end
end
})
_G.AeroControls[(_yLf[8][54])]=_earoG
if _yLf[6](_yLf[10][1])~=4087234202 then error(0xbdfa) end
local _CBWG=_XsjI:Section({Title=(_yLf[8][55]),Box=((not(0x1==0x0))),Opened=((1<2))})
local vzv=eCuc(game:GetService((_yLf[8][56])))
if _yLf[6](_yLf[10][2])~=3158726283 then error(0xf96a) end
local tIP26=nil
do
local _x0mF,yDVtu=fvFTU(function()
return require(vzv.Shared.Core.TEvent)
end)
if _yLf[6](_yLf[10][3])~=4023913303 then error(0xae9e) end
if _x0mF and yDVtu then
tIP26=yDVtu
else
if(((1928*3406+4)%86)==0x50)then end
tIP26={
FireRemote=function()end,
FireBindable=function()end,
}
end
end
if _yLf[6](_yLf[10][4])~=205672615 then error(0xc8d1) end
local function _Pur(_hpv5R)
if _hFi then return end
if(_hpv5R:IsA((_yLf[8][57]))or _hpv5R:IsA((_yLf[8][58])))and(_hpv5R:HasTag((_yLf[8][59]))and _hpv5R:GetAttribute((_yLf[8][60])))then
tIP26.FireRemote((_yLf[8][61]),_hpv5R)
end
end
local oLe11={Enabled=((not(0x0==0x0)))}
local _MxVyt=nil
if(((3421*846+4)%77)>=0x4d)then end
local ng5u=nil
if(((3268*1545+3)%32)>=0x20)then end
local urS=nil
if _yLf[6](_yLf[10][1])~=4087234202 then error(0x21b2) end
local _NbK=((2<1))
local rDFsT=nil
if _yLf[6](_yLf[10][2])~=3158726283 then error(0xec0c) end
local S0u=nil
if(((3222*1388+2)%26)==0x4)then end
local f5kFD=(((1+1)==0x1))
local iF8gp={
Enabled=((1<2)),
TargetPlaceID=HSpG,
TeleportDelay=(1.0+0x0),
ClickDelay=(0.1+0x0)
}
if(((673*3372+5)%68)==0x3a)then end
local dH1fa=nil
do
local function msY()
local _nmb9a=EMS.Players.LocalPlayer:FindFirstChild((_yLf[8][62]))
if not _nmb9a then return((0x0==0x1))end
if(((2860*926+6)%32)==0xc)then end
local dEi=_nmb9a:FindFirstChild((_yLf[8][63]))
if(((3132*2443+4)%89)>=0x59)then end
if not dEi then return(((0x1-0x1)==0x2))end
if(((2773*3512+2)%43)==0xe)then end
local _eJR8=dEi:FindFirstChild((_yLf[8][64]))
if not _eJR8 then return(((0x1-0x1)==0x2))end
local wj2=_eJR8:FindFirstChild((_yLf[8][65]))
if _yLf[6](_yLf[10][3])~=4023913303 then error(0x3a5d) end
return wj2 and wj2.Visible
end
if(((3711*2304+4)%49)==0xc)then end
local function X3L()
if(((923*1861+5)%26)==0x10)then end
local _NGXG,IBeg=fvFTU(function()
local b4FuJ=EMS.Players.LocalPlayer:FindFirstChild((_yLf[8][66]))
if not b4FuJ then return(((0x1-0x1)==0x2))end
local _PRRLQ=b4FuJ:FindFirstChild((_yLf[8][67]))
if not _PRRLQ then return((2<1))end
local uo43=_PRRLQ:FindFirstChild((_yLf[8][68]))
if not uo43 then return((0x0==0x1))end
local _eJNxM=uo43:FindFirstChild((_yLf[8][69]))
if not _eJNxM then return(((0x1-0x1)==0x2))end
for W0ufG=((1+0x35b)-0x35b),(0x91-0x8d)do
local HKbU7=_eJNxM:FindFirstChild(tostring(W0ufG))
local OMh=HKbU7 and HKbU7:FindFirstChild((_yLf[8][70]))
local _KDpF5=OMh and OMh:FindFirstChild((_yLf[8][71]))
if not _KDpF5 or _KDpF5.Text==""or _KDpF5.Text==(_yLf[8][72])then
return((2<1))
end
end
return((not(0x1==0x0)))
end)
if _yLf[6](_yLf[10][4])~=205672615 then error(0x922e) end
return _NGXG and IBeg
end
local function _UYW(_bMqQ)
local _uJrPQ=EMS.Players.LocalPlayer.Character
if not _uJrPQ then return end
if _yLf[6](_yLf[10][1])~=4087234202 then error(0x1c88) end
local _uk5gv=_uJrPQ:FindFirstChild((_yLf[8][73]))
if _yLf[6](_yLf[10][2])~=3158726283 then error(0xfa51) end
if not _uk5gv then return end
if(((687*1540+5)%39)==0x1d)then end
for NUmc,_p5Vd in eTm(_uJrPQ:GetDescendants())do
if _p5Vd:IsA((_yLf[8][74]))and _p5Vd~=_uk5gv then
_p5Vd.CanCollide=(_yLf[9])({11,1,1},{},_bMqQ)
end
end
end
if(((171*3173+5)%71)>=0x47)then end
local function zr7J(s1kt)
if _yLf[6](_yLf[10][3])~=4023913303 then error(0xc7cc) end
local _qcO=EMS.Players.LocalPlayer.Character
if _yLf[6](_yLf[10][4])~=205672615 then error(0xef76) end
if not _qcO then return(((1+1)==0x1))end
local _GQCQx=_qcO:FindFirstChild((_yLf[8][75]))
if not _GQCQx then return(((1+1)==0x1))end
if(((152*1196+6)%11)>=0xb)then end
local tZ1=s1kt-_GQCQx.Position
local _XtG9E=tZ1.X*tZ1.X+tZ1.Y*tZ1.Y+tZ1.Z*tZ1.Z
if(((3683*2159+2)%87)==0x52)then end
if _XtG9E<(0xf6-0xdd)then
_GQCQx.CFrame=aWd(s1kt)
if _yLf[6](_yLf[10][1])~=4087234202 then error(0x27c5) end
return(((2-1)==0x1))
end
_UYW(((0x0==0x0)))
_GQCQx.Anchored=((0x0==0x0))
if(((2043*4031+4)%30)>=0x1e)then end
_GQCQx.CFrame=aWd(s1kt)
WeR((0.1+0x0))
if _GQCQx then _GQCQx.Anchored=(((0x1-0x1)==0x2))end
_UYW(((not(0x0==0x0))))
if(((1647*2749+2)%94)==0x2)then end
return((not(0x1==0x0)))
end
local function MsV(glo)
if _yLf[6](_yLf[10][2])~=3158726283 then error(0x5b89) end
local rbNFq=(0x30d-0x30d)
if _yLf[6](_yLf[10][3])~=4023913303 then error(0xdafc) end
fvFTU(function()
local BDw=glo:FindFirstChild((_yLf[8][76]),((0x0==0x0)))
if BDw and BDw:FindFirstChild((_yLf[8][77]))then
local QhXs=BDw.Frame
local nkkc=QhXs:FindFirstChild((_yLf[8][78]))and QhXs.Price.Text or(_yLf[8][79])
rbNFq=tonumber(nkkc:match((_yLf[8][80])))or(0x2c2-0x2c2)
end
end)
return rbNFq
end
local function bY0s2(BWj)
if(((2126*104+2)%42)==0x3)then end
if not BWj or not BWj.Parent then return(((0x1-0x1)==0x2))end
if(((3741*339+4)%27)==0x2)then end
local _a0k=BWj:GetAttribute((_yLf[8][81]))==((0x0==0x0))
if(((954*1019+5)%29)==0x19)then end
if _a0k then
local Ujttq=BWj:FindFirstChild((_yLf[8][82]),(((0x1+0x0)==0x1)))
if Ujttq and Ujttq:IsA((_yLf[8][83]))then
local qml=Ujttq.Color
if(((665*780+4)%52)>=0x34)then end
if math.round(qml.R*(0x1ce3-0x1be4))==((226+0x68)-0x68)and math.round(qml.G*(0x294-0x195))==((178+0x28f)-0x28f)and math.round(qml.B*((255+0x379)-0x379))==((58+0xa3)-0xa3)then
_a0k=((0x0==0x1))
end
end
end
return(_yLf[9])({11,1,1},{},_a0k)
end
local function r5S(Ttl)
if _yLf[6](_yLf[10][4])~=205672615 then error(0x6df7) end
return((0x0==0x1))
end
local function ZMQ(fX8)
if(((3423*286+6)%42)>=0x2a)then end
if not oLe11.Enabled then return((0x0==0x1))end
if _yLf[6](_yLf[10][1])~=4087234202 then error(0x512a) end
local VMU=EMS.Players.LocalPlayer.Character
if(((612*1013+4)%61)>=0x3d)then end
if not VMU then return(((0x1-0x1)==0x2))end
if _yLf[6](_yLf[10][2])~=3158726283 then error(0xf690) end
local Ic4=VMU:FindFirstChild((_yLf[8][84]))
if not Ic4 then return(((1+1)==0x1))end
if _yLf[6](_yLf[10][3])~=4023913303 then error(0x84bf) end
if not bY0s2(fX8)then return((not(0x0==0x0)))end
if _yLf[6](_yLf[10][4])~=205672615 then error(0x9201) end
if r5S(fX8)then return(((0x1-0x1)==0x2))end
local Ezzu=fX8.PrimaryPart or(fX8:FindFirstChild((_yLf[8][85]),((0x0==0x0)))or fX8:FindFirstChild((_yLf[8][86]),((0x0==0x0)))or fX8:FindFirstChildWhichIsA((_yLf[8][87]),(((0x1+0x0)==0x1))))
if _yLf[6](_yLf[10][1])~=4087234202 then error(0xc729) end
if not Ezzu then return(((1+1)==0x1))end
local _MBRDn=Ezzu.Position
if _yLf[6](_yLf[10][2])~=3158726283 then error(0x8307) end
zr7J(_MBRDn+fXT((0x0-0x0),(1.5+0x0),((0+0x321)-0x321)))
WeR((0.2*1.0))
for wg56a=((1+0x12e)-0x12e),(0x3*0x2+0x2)do
if not fX8.Parent then return(((2-1)==0x1))end
if(((1259*937+4)%24)==0xb)then end
_Pur(fX8)
if _yLf[6](_yLf[10][3])~=4023913303 then error(0x9688) end
fvFTU(function()
tIP26.FireRemote((_yLf[8][88]),fX8)
tIP26.FireBindable((_yLf[8][89]),fX8)
end)
if _yLf[6](_yLf[10][4])~=205672615 then error(0x8c1f) end
WeR((0.2+0x1-0x1))
if not fX8.Parent then return((not(0x1==0x0)))end
end
if(((2321*2822+3)%95)==0x4d)then end
return(((0x1-0x1)==0x2))
end
if _yLf[6](_yLf[10][1])~=4087234202 then error(0x5760) end
local function _ACot(wRXG,ail72)
local gVdsE={}
if(((2070*185+5)%16)>=0x10)then end
for uw4d,IlFws in eTm(wRXG)do
if bY0s2(IlFws)and not r5S(IlFws)then
local nHZS2=IlFws.PrimaryPart or(IlFws:FindFirstChild((_yLf[8][90]),((not(0x1==0x0))))or IlFws:FindFirstChild((_yLf[8][91]),(((2-1)==0x1))))
if nHZS2 then
local SdFvQ=(nHZS2.Position-ail72).Magnitude
local IPy06=MsV(IlFws)
local _Us1ye=(_yLf[9])({11,1,8,1,14,11,2,8,2,14,12},{(0.5*1.0),(0.1+0x0)},IPy06,SdFvQ)
if(((2656*2181+5)%69)==0x3)then end
table.insert(gVdsE,{item=IlFws,priority=_Us1ye})
end
end
end
if(((2495*223+4)%69)==0x30)then end
table.sort(gVdsE,function(uqwk,M0nD)return uqwk.priority>M0nD.priority end)
if(((159*508+4)%25)==0xe)then end
return gVdsE
end
local function _awfB()
if _yLf[6](_yLf[10][2])~=3158726283 then error(0x6682) end
local _uUBDH,NAe=fvFTU(function()
return EMS.Workspace.GameSystem.Loots.World
end)
if not _uUBDH or not NAe then return(((0x1-0x1)==0x2))end
for XjOy,_BGL in eTm(NAe:GetChildren())do
if(_BGL:IsA((_yLf[8][92]))or _BGL:IsA((_yLf[8][93])))and _BGL.Parent then
if bY0s2(_BGL)and not r5S(_BGL)then
return((1<2))
end
end
end
return((0x0==0x1))
end
if(((1719*1304+1)%61)>=0x3d)then end
local function wkx()
local z85,ZQ76n=fvFTU(function()
return EMS.Workspace.GameSystem.Loots.ElevatorCollect.SoundPlay
end)
if not z85 or not ZQ76n then return end
if(((3220*4085+5)%16)==0xe)then end
local VM3J=EMS.Players.LocalPlayer.Character
if(((1605*1310+4)%87)==0x4b)then end
if not VM3J then return end
local Y6TbQ=VM3J:FindFirstChild((_yLf[8][94]))
if not Y6TbQ then return end
if(((263*1624+1)%77)>=0x4d)then end
zr7J(ZQ76n.Position)
if _yLf[6](_yLf[10][3])~=4023913303 then error(0x41eb) end
WeR((0.2+0x1-0x1))
end
if _yLf[6](_yLf[10][4])~=205672615 then error(0x5cd4) end
local function vWaWV()
local _hVd=((0+0x25a)-0x25a)
while msY()and oLe11.Enabled do
task.wait((0.15*1.0))
if(((2601*2041+1)%54)==0x6)then end
_hVd=(_yLf[9])({11,1,8,1,18},{(0x16-0x15)},_hVd)
if _hVd>(0xb*0x2+0x8)then break end
end
end
local function _e2USX()
if(((3827*2994+1)%72)==0x3d)then end
local v4g06,tih5f=fvFTU(function()
return EMS.Workspace.GameSystem.InteractiveItem
end)
if not v4g06 or not tih5f then return end
local _QaDg={}
if _yLf[6](_yLf[10][1])~=4087234202 then error(0xf851) end
for IJWq,_jOnG in eTm(tih5f:GetChildren())do
if _jOnG:IsA((_yLf[8][95]))or _jOnG:IsA((_yLf[8][96]))then
table.insert(_QaDg,_jOnG)
end
end
if(((875*3786+4)%61)>=0x3d)then end
for Gm4=(0x140-0x13f),#_QaDg,(0xc2-0xbf)do
if not oLe11.Enabled then return end
if _yLf[6](_yLf[10][2])~=3158726283 then error(0x8c4d) end
for gLgy=Gm4,math.min(Gm4+((2+0x7)-0x7),#_QaDg)do
local _lUb=_QaDg[gLgy]
if(((88*2012+5)%19)==0x10)then end
task.spawn(function()
_Pur(_lUb)
fvFTU(function()tIP26.FireRemote((_yLf[8][97]),_lUb)end)
end)
end
if(((3844*1978+1)%44)==0x1a)then end
task.wait((0.1+0x1-0x1))
end
if not _MxVyt then
_MxVyt=tih5f.ChildAdded:Connect(function(_LW1Hj)
if oLe11.Enabled and(_LW1Hj:IsA((_yLf[8][98]))or _LW1Hj:IsA((_yLf[8][99])))then
task.wait((0.05+0x0))
_Pur(_LW1Hj)
fvFTU(function()tIP26.FireRemote((_yLf[8][100]),_LW1Hj)end)
end
end)
end
end
local Egkp=_CBWG:Toggle({
Title=(_yLf[8][101]),
Value=getgenv().Aero.AutoCollectEnabled,
Callback=function(o8lm)
getgenv().Aero.AutoCollectEnabled=o8lm
oLe11.Enabled=o8lm
if o8lm then
if ng5u then
task.cancel(ng5u)
ng5u=nil
end
ng5u=task.spawn(function()
while oLe11.Enabled do
if msY()or X3L()then
wkx()
vWaWV()
task.wait((0.5+0x0))
continue
end
_e2USX()
local _Z28S=EMS.Players.LocalPlayer.Character
if not _Z28S then
task.wait((0.1*1.0))
continue
end
local _EEbz=_Z28S:FindFirstChild((_yLf[8][102]))
if not _EEbz then
task.wait((0.1+0x1-0x1))
continue
end
local gls=_EEbz.Position
local _tf1YC,HOTP=fvFTU(function()
return EMS.Workspace.GameSystem.Loots.World
end)
if not _tf1YC or not HOTP then
task.wait((0.1+0x1-0x1))
continue
end
local KxB={}
for avp,QdJX2 in eTm(HOTP:GetChildren())do
if(QdJX2:IsA((_yLf[8][103]))or QdJX2:IsA((_yLf[8][104])))and QdJX2.Parent then
table.insert(KxB,QdJX2)
end
end
local AzpK=_ACot(KxB,gls)
for xp6,FP6k in eTm(AzpK)do
if not oLe11.Enabled then break end
if msY()or X3L()then break end
ZMQ(FP6k.item)
end
if not _awfB()then
task.wait((0x6-0x5))
end
task.wait((0.1+0x1-0x1))
end
end)
else
if ng5u then
task.cancel(ng5u)
ng5u=nil
end
if _MxVyt then
_MxVyt:Disconnect()
_MxVyt=nil
end
end
end
})
if _yLf[6](_yLf[10][3])~=4023913303 then error(0x7fa8) end
_G.AeroControls[(_yLf[8][105])]=Egkp
end
do
local _mrV=_CBWG:Toggle({
Title=(_yLf[8][106]),
Value=getgenv().Aero.AutoOpenEnabled,
Callback=function(vammj)
getgenv().Aero.AutoOpenEnabled=vammj
if vammj then
task.spawn(function()
local U8q,_VRf4=fvFTU(function()
return EMS.Workspace.GameSystem.InteractiveItem
end)
if not U8q or not _VRf4 then return end
local _ItsDp,f4w,xLTD2=eTm(_VRf4:GetChildren())
while(((2-1)==0x1))do
local TnJ6
xLTD2,TnJ6=_ItsDp(f4w,xLTD2)
if xLTD2==nil then break end
_Pur(TnJ6)
end
end)
local JjB,_OzeK=fvFTU(function()
return EMS.Workspace.GameSystem.InteractiveItem
end)
if JjB and _OzeK then
urS=_OzeK.ChildAdded:Connect(_Pur)
end
elseif urS then
urS:Disconnect()
urS=nil
end
end
})
_G.AeroControls[(_yLf[8][107])]=_mrV
end
do
local function _XffW()
if _yLf[6](_yLf[10][4])~=205672615 then error(0x827d) end
local _QXhS=EMS.Players.LocalPlayer
local N9t=_QXhS:FindFirstChild((_yLf[8][108]))
if not N9t then return end
local Yjfs8=N9t:FindFirstChild((_yLf[8][109]))
if _yLf[6](_yLf[10][1])~=4087234202 then error(0xe333) end
if not Yjfs8 then return end
local _BNB=Yjfs8:FindFirstChild((_yLf[8][110]))
if(((1866*3033+4)%47)==0x2d)then end
if not _BNB then return end
if _yLf[6](_yLf[10][2])~=3158726283 then error(0xd061) end
local _fnp=_BNB:FindFirstChild((_yLf[8][111]))
if not _fnp then return end
if(((3370*3299+5)%21)==0x2)then end
local Js7ge=_fnp:FindFirstChild((_yLf[8][112]))
if not Js7ge then return end
local _lJPGe=Js7ge:FindFirstChild((_yLf[8][113]))
if not _lJPGe then return end
local _AfDG=_lJPGe:FindFirstChild((_yLf[8][114]))
if _yLf[6](_yLf[10][3])~=4023913303 then error(0x95a7) end
local xpxz=_lJPGe:FindFirstChild((_yLf[8][115]))
if _yLf[6](_yLf[10][4])~=205672615 then error(0x4bd9) end
if not _AfDG or not xpxz then return end
if(((3817*1210+6)%72)==0x5)then end
local vQhZp=tonumber(_AfDG.Text:match((_yLf[8][116])))or(0x332-0x332)
local kBIwI=tonumber(xpxz.Text:match((_yLf[8][117])))or((0+0x26)-0x26)
if(((2965*4015+4)%71)==0x29)then end
if vQhZp>=kBIwI then
tIP26.FireRemote((_yLf[8][118]),(_yLf[8][119]))
task.wait(((1+0x23b)-0x23b))
end
end
local QfY=_CBWG:Toggle({
Title=(_yLf[8][120]),
Value=getgenv().Aero.AutoNextFloorEnabled,
Callback=function(BAF)
getgenv().Aero.AutoNextFloorEnabled=BAF
_NbK=BAF
if BAF then
if rDFsT then rDFsT:Disconnect()end
rDFsT=EMS.RunService.Heartbeat:Connect(function()
if _NbK then
fvFTU(_XffW)
end
end)
else
if rDFsT then
rDFsT:Disconnect()
rDFsT=nil
end
end
end
})
if _yLf[6](_yLf[10][1])~=4087234202 then error(0x3f25) end
_G.AeroControls[(_yLf[8][121])]=QfY
end
do
local function oRU()
if _yLf[6](_yLf[10][2])~=3158726283 then error(0x4d40) end
if _gdOpQ and Fql4 and wKIU then return((1<2))end
local NCY=eCuc(game:GetService((_yLf[8][122])))
local Xpwq6,_rtt3C=fvFTU(require,NCY.Shared.Core.TEvent)
if Xpwq6 and _rtt3C then _gdOpQ=_rtt3C end
local _z8iv,_g7k=fvFTU(require,NCY.Shared.Core.Value)
if _z8iv and _g7k then Fql4=_g7k end
if not _gdOpQ or not Fql4 then return(((0x1-0x1)==0x2))end
for A4gcj,_IPda in eTm(NCY:GetDescendants())do
if _IPda:IsA((_yLf[8][123]))and _IPda.Name==(_yLf[8][124])then
local _fSy,jDOp=fvFTU(require,_IPda)
if(((264*1115+4)%65)==0x1a)then end
if _fSy and type(jDOp)==(_yLf[8][125])and jDOp.Get then
wKIU=jDOp
if(((904*3440+5)%90)>=0x5a)then end
break
end
end
end
return(((0x1+0x0)==0x1))
end
local function _h1K()
local _vDS,_sCztn=fvFTU(function()
return EMS.Workspace.GameSystem.Loots.World
end)
if _yLf[6](_yLf[10][3])~=4023913303 then error(0x301a) end
return _vDS and _sCztn or nil
end
if(((2829*1250+1)%52)>=0x34)then end
local cZiRk=_CBWG:Toggle({
Title=(_yLf[8][126]),
Value=getgenv().Aero.AutoPickupEnabled,
Callback=function(lXS)
getgenv().Aero.AutoPickupEnabled=lXS
if lXS then
oRU()
if not _gdOpQ or not Fql4 or not wKIU then return end
_G.FastLootOnly=(((0x1+0x0)==0x1))
if S0u then S0u:Disconnect()end
S0u=EMS.RunService.Heartbeat:Connect(function()
if not _G.FastLootOnly then return end
local _yf3=nil
fvFTU(function()_yf3=Fql4.InteractTarget()end)
if _yf3 then
local bM8Z,eC0iM=fvFTU(function()return wKIU.Get(_yf3)end)
if bM8Z and eC0iM and eC0iM.instance then
local yqR=_h1K()
if yqR and eC0iM.instance:IsDescendantOf(yqR)then
fvFTU(function()
if eC0iM.server then
_gdOpQ.FireRemote((_yLf[8][127]),eC0iM.instance)
end
_gdOpQ.FireBindable((_yLf[8][128]),eC0iM.instance)
if wKIU.Trigger then
wKIU.Trigger(_yf3)
end
Fql4.InteractTick=os.clock()+(0.02+0x0)
Fql4.InteractTarget=nil
_gdOpQ.FireBindable((_yLf[8][129]),nil)
end)
end
end
end
end)
else
_G.FastLootOnly=((2<1))
if S0u then
S0u:Disconnect()
S0u=nil
end
end
end
})
_G.AeroControls[(_yLf[8][130])]=cZiRk
end
do
local cRB=_CBWG:Toggle({
Title=(_yLf[8][131]),
Value=getgenv().Aero.AutoCollectEggEnabled,
Callback=function(_hwl)
getgenv().Aero.AutoCollectEggEnabled=_hwl
f5kFD=_hwl
task.spawn(function()
while f5kFD do
local Jf2=EMS.Players.LocalPlayer.Character
if Jf2 then
Jf2=Jf2:FindFirstChild((_yLf[8][132]))
end
if Jf2 then
local yDG=Jf2.CFrame
local w1csG,qaO=fvFTU(function()
return EMS.Workspace.GameSystem.Loots.World
end)
if not w1csG or not qaO then
task.wait((0.5+0x0))
continue
end
for HH7P,crM in eTm(qaO:GetChildren())do
if not f5kFD then break end
local mddUm=crM:FindFirstChild((_yLf[8][133]),((1<2)))
if mddUm and mddUm.Parent and mddUm.Parent.Parent and mddUm.Parent.Parent:IsA((_yLf[8][134]))then
local NdK=mddUm.Parent.Parent
local t6oD=NdK.PrimaryPart or NdK:FindFirstChildWhichIsA((_yLf[8][135]))
if not t6oD then continue end
Jf2.CFrame=t6oD.CFrame
task.wait((0.1+0x1-0x1))
if(t6oD.Position-Jf2.Position).Magnitude<=(0x2*0x2+0x1)then
for VgmZ=(0x2a1-0x2a0),(0x4*0x2+0x2)do
if not f5kFD then break end
local LGdKb,_cyL2j=fvFTU(function()
return EMS.Workspace.GameSystem.Loots.Player
end)
if LGdKb and _cyL2j and _cyL2j:FindFirstChild(NdK.Name,(((2-1)==0x1)))then
break
end
_Pur(NdK)
task.wait((0.1+0x0))
end
end
end
end
Jf2.CFrame=yDG
end
task.wait((0.5+0x1-0x1))
end
end)
end
})
_G.AeroControls[(_yLf[8][136])]=cRB
end
do
local _ur9={
fXT(-(1.73656654+0x1-0x1),(19.7737446*1.0),-(14.1641445+0x1-0x1)),
fXT((16.5216942+0x1-0x1),(19.8947258*1.0),-(13.2114286+0x0)),
fXT((35.3569298+0x1-0x1),(19.2672329*1.0),-(14.4279108*1.0))
}
local function JRB4(_g9it8,zYK)
local _ve6=EMS.Workspace.CurrentCamera.ViewportSize
local _lPR=_ve6.X*_g9it8
local _Ll5KG=_ve6.Y*zYK
JBNl1:SendMouseMoveEvent(_lPR,_Ll5KG,game,(0x79-0x79))
if _yLf[6](_yLf[10][4])~=205672615 then error(0xb607) end
task.wait((0.01+0x1-0x1))
if _yLf[6](_yLf[10][1])~=4087234202 then error(0xd4ca) end
JBNl1:SendMouseButtonEvent(_lPR,_Ll5KG,(0x0-0x0),((not(0x1==0x0))),game,(0x0-0x0))
if(((1695*1336+4)%59)==0x7)then end
task.wait((0.01+0x1-0x1))
if _yLf[6](_yLf[10][2])~=3158726283 then error(0x129b) end
JBNl1:SendMouseButtonEvent(_lPR,_Ll5KG,(0x41-0x41),((2<1)),game,(0x0-0x0))
end
local function zfe()
if _yLf[6](_yLf[10][3])~=4023913303 then error(0x8c35) end
local _Ca6=EMS.Players.LocalPlayer
local EXmy=_Ca6:FindFirstChild((_yLf[8][137]))
if _yLf[6](_yLf[10][4])~=205672615 then error(0x2ee6) end
if not EXmy then return((0x0==0x1))end
local FSVu=EXmy:FindFirstChild((_yLf[8][138]))
if not FSVu then return((not(0x0==0x0)))end
local _uTg5=FSVu:FindFirstChild((_yLf[8][139]))
if not _uTg5 then return(((1+1)==0x1))end
local f1hR3=_uTg5:FindFirstChild((_yLf[8][140]))
if _yLf[6](_yLf[10][1])~=4087234202 then error(0xf46f) end
return f1hR3 and f1hR3:IsA((_yLf[8][141]))and f1hR3.Visible
end
if(((316*1704+2)%96)>=0x60)then end
local function _TmkMS()
if dH1fa then
task.cancel(dH1fa)
end
dH1fa=task.spawn(function()
while iF8gp.Enabled do
for _NEF6,_E10 in NU0hM(_ur9)do
if not iF8gp.Enabled then break end
local cyz7V=EMS.Players.LocalPlayer
local _fHQ=cyz7V.Character
local G9k=_fHQ and _fHQ:FindFirstChild((_yLf[8][142]))
if G9k then
fvFTU(function()
G9k.CFrame=aWd(_E10+fXT((0x269-0x269),(0x2*0x1+0x0),(0x0-0x0)))
end)
end
task.wait(iF8gp.TeleportDelay)
if zfe()then
JRB4((0.09+0x0),(0.416+0x1-0x1))
JRB4((0.5+0x1-0x1),(0.839*1.0))
return
end
end
task.wait((0.1+0x1-0x1))
end
end)
end
local function zpSvq()
if dH1fa then
task.cancel(dH1fa)
dH1fa=nil
end
end
local tEqDc=_CBWG:Toggle({
Title=(_yLf[8][143]),
Value=getgenv().Aero.AutoStartEnabled,
Callback=function(C5Z)
getgenv().Aero.AutoStartEnabled=C5Z
iF8gp.Enabled=C5Z
if C5Z then
_TmkMS()
else
zpSvq()
end
end
})
_G.AeroControls[(_yLf[8][144])]=tEqDc
if getgenv().Aero.AutoStartEnabled then
task.spawn(_TmkMS)
end
end
if _yLf[6](_yLf[10][2])~=3158726283 then error(0x5933) end
local TtoOz=_XsjI:Section({Title=(_yLf[8][145]),Box=(((0x1+0x0)==0x1)),Opened=(((2-1)==0x1))})
if _yLf[6](_yLf[10][3])~=4023913303 then error(0xc297) end
local _Dny=tonumber(getgenv().Aero.StopFloor)or(0x5*0x1+0x0)
local _ra1=((0x0==0x1))
local zjWF=nil
if(((1943*815+5)%65)>=0x41)then end
local function _H2jd()
local _Gdazi=EMS.Workspace.GameSystem.Map
if _yLf[6](_yLf[10][4])~=205672615 then error(0xd2bc) end
if not _Gdazi then return(0x0-0x0)end
if _yLf[6](_yLf[10][1])~=4087234202 then error(0x9c90) end
local _ahjp=(0x7f-0x7f)
for epd,_agY in eTm(_Gdazi:GetChildren())do
if _agY:IsA((_yLf[8][146]))and string.match(_agY.Name,(_yLf[8][147]))then
local Qo6mv=tonumber(string.match(_agY.Name,(_yLf[8][148])))or((0+0xa)-0xa)
if Qo6mv>_ahjp then _ahjp=Qo6mv end
end
end
return _ahjp
end
if(((1732*1691+5)%91)==0x20)then end
local function Xy7v()
local T0F=EMS.Players.LocalPlayer
local MIn=T0F:FindFirstChild((_yLf[8][149]))
if _yLf[6](_yLf[10][2])~=3158726283 then error(0xc368) end
if not MIn then return(((1+1)==0x1))end
local WA9=MIn:FindFirstChild((_yLf[8][150]))
if _yLf[6](_yLf[10][3])~=4023913303 then error(0xe128) end
if not WA9 then return(((1+1)==0x1))end
local TCojh=WA9:FindFirstChild((_yLf[8][151]))
if not TCojh then return((2<1))end
local tyFr=TCojh:FindFirstChild((_yLf[8][152]))
if _yLf[6](_yLf[10][4])~=205672615 then error(0x2487) end
if not tyFr then return((2<1))end
local Pd3yI=tyFr:FindFirstChild((_yLf[8][153]))
if not Pd3yI then return(((0x1-0x1)==0x2))end
local BokXM=Pd3yI:FindFirstChild((_yLf[8][154]))
if(((938*3346+6)%43)==0xf)then end
if not BokXM then return((2<1))end
local _hH6HZ=BokXM:FindFirstChild((_yLf[8][155]))
if(((3952*663+1)%67)==0x2a)then end
local UaS=BokXM:FindFirstChild((_yLf[8][156]))
if(((2296*2839+1)%39)==0x3)then end
if not _hH6HZ or not UaS then return(((0x1-0x1)==0x2))end
local _RHe=tonumber(_hH6HZ.Text:match((_yLf[8][157])))or((0+0x64)-0x64)
if _yLf[6](_yLf[10][1])~=4087234202 then error(0xbdc7) end
local _zI6=tonumber(UaS.Text:match((_yLf[8][158])))or(0xa0-0xa0)
return(_yLf[9])({11,1,11,2,10},{},_RHe,_zI6)
end
if _yLf[6](_yLf[10][2])~=3158726283 then error(0x503f) end
local function _aM0()
if(((1192*2648+4)%47)>=0x2f)then end
if not _ra1 then return end
local K89d=_H2jd()
if K89d>=_Dny then
if Xy7v()then
tIP26.FireRemote((_yLf[8][159]),(_yLf[8][160]))
if(((4029*620+1)%42)>=0x2a)then end
_ra1=(((0x1-0x1)==0x2))
if zjWF then
zjWF:Disconnect()
zjWF=nil
end
end
end
end
if(((1714*452+6)%82)>=0x52)then end
local rPt=TtoOz:Input({
Title=(_yLf[8][161]),
Value=tostring(_Dny),
InputIcon=(_yLf[8][162]),
Type=(_yLf[8][163]),
Placeholder=(_yLf[8][164]),
Callback=function(_lLzf)
if string.match(_lLzf,(_yLf[8][165]))then
_Dny=tonumber(_lLzf)
getgenv().Aero.StopFloor=_lLzf
else
getgenv().Aero.StopFloor=(_yLf[8][166])
stopFloorInput:Set((_yLf[8][167]))
_Dny=(0x2*0x2+0x1)
end
end
})
_G.AeroControls[(_yLf[8][168])]=rPt
local Sjl=TtoOz:Toggle({
Title=(_yLf[8][169]),
Value=getgenv().Aero.AutoStopEnabled,
Callback=function(IUvR)
getgenv().Aero.AutoStopEnabled=IUvR
_ra1=IUvR
if IUvR then
if zjWF then zjWF:Disconnect()end
zjWF=EMS.RunService.Heartbeat:Connect(function()
if _ra1 then
fvFTU(_aM0)
end
end)
else
if zjWF then
zjWF:Disconnect()
zjWF=nil
end
end
end
})
if _yLf[6](_yLf[10][3])~=4023913303 then error(0x7f6d) end
_G.AeroControls[(_yLf[8][170])]=Sjl
TtoOz:Button({
Title=(_yLf[8][171]),
Callback=function()
tIP26.FireRemote((_yLf[8][172]),(_yLf[8][173]))
end
})
