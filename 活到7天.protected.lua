--[[ This file is protected by ylw ]]
local _cNq={}
_cNq[1],_cNq[2],_cNq[3]=string.byte,string.char,table.concat
_cNq[4]=(function()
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
_cNq[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_cNq[1](s,i))%0x100000000 end
return h%0x100000000
end
_cNq[5]={}
do local t="qGfcVAztYsbWeDRX" for i=1,#t do _cNq[5][_cNq[1](t,i)]=i-1 end end
_cNq[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_cNq[2](_cNq[4](_cNq[5][_cNq[1](s,i*2-1)]*16+_cNq[5][_cNq[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_cNq[2]((_cNq[5][_cNq[1](s,i*2-1)]*16+_cNq[5][_cNq[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_cNq[4](_cNq[5][_cNq[1](s,i*2-1)]*16+_cNq[5][_cNq[1](s,i*2)],(k*j)%256) o[j]=_cNq[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_cNq[2]((_cNq[5][_cNq[1](s,i*2-1)]*16+_cNq[5][_cNq[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_cNq[2](_cNq[4](_cNq[5][_cNq[1](s,i*2-1)]*16+_cNq[5][_cNq[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_cNq[5][_cNq[1](s,i*2-1)]*16+_cNq[5][_cNq[1](s,i*2)] o[j]=_cNq[2]((255-((e-(k+j*9)%256))%256)) end
end
return _cNq[3](o)
end
_cNq[8]={((_cNq[7]("bAbVbtbzbbRzXqeDstYsseeqszsDYcsfYYzftztAzetRzetDtWzetRtqAAqbVVVAVqGXzb",(0x65),5)) .. (_cNq[7]("bYbsWXbGRYRDRReDeYetssYWstYtDYsfsYzGzttAfzzGzRtWtWcttztXVYVbqsARAAVV",(0x65),5))),((_cNq[7]("YebqsXstVeYqYt",(0xbb),4))),((_cNq[7]("qsqfRXXt",(0x67),4))),((_cNq[7]("YDcDzWXXzsDs",(0xff),3))),((_cNq[7]("bYWeWWWczYsebc",(0x9f),4))),((_cNq[7]("bDWeWXWRbfRRXYXAWbYsstYRseYReGsGsbsADVbtzVtDzWtDcefGffcstctAtRVDqbAbVbAsGRVzAfAeVRzXfW",(0xe1),5)) .. (_cNq[7]("bqbsbXWDXRWsWzWcWceXYbYWYYYWYbbDsGstYesqzDzWzzzRAffGfVfXfXfefbGWGDGeGRGDqcqDGsVbAcft",(0xe1),5))),((_cNq[7]("zfXYXeWG",(0xf5),3))),((_cNq[7]("qAXVXsGAqRqzXDXf",(0x4b),4))),((_cNq[7]("DtXVRRXWXfDqDAeAezDA",(0xc9),5))),((_cNq[7]("VczbttVXfWccqDGVGqXX",(0x9),1))),((_cNq[7]("tqzcAcAqVVcbVVGffscfffXG",(0xa8),2))),((_cNq[7]("qsRcYXeffDYVfD",(0xe9),3))),((_cNq[7]("qDzbzRGe",(0xf4),5)) .. (_cNq[7]("AWVeGVAq",(0xf4),5)) .. (_cNq[7]("VeqWAXVf",(0xf4),5)) .. (_cNq[7]("qDAzVsGc",(0xf4),5)) .. (_cNq[7]("zAVt",(0xf4),5))),((_cNq[7]("WssXbtYDsAtWsA",(0xb0),6))),((_cNq[7]("sbcDfDVzcYqDXDcfVqAY",(0x6f),1))),((_cNq[7]("DsqtVbceRzeYRV",(0xd6),3))),((_cNq[7]("fYzDVqccAqAGcstAAcqGteAbeWDV",(0x65),5))),((_cNq[7]("GqcXqRqGVVXXXffe",(0x10),4))),((_cNq[7]("bebVsRXAYzsAsX",(0x82),1))),((_cNq[7]("tqtcDzbVfDXDsbbYfsDX",(0xb1),3))),((_cNq[7]("fRczqbqt",(0x3f),1))),((_cNq[7]("ctVsAXGX",(0xc3),1)) .. (_cNq[7]("AVVeqXVW",(0xc3),1)) .. (_cNq[7]("AqcYzXVV",(0xc3),1)) .. (_cNq[7]("cttttDGf",(0xc3),1)) .. (_cNq[7]("AXtR",(0xc3),1))),((_cNq[7]("XGWGzRsXqXGeXbRWfYXb",(0xdf),3))),((_cNq[7]("sAbcbbWYbtYAWGWAWssz",(0x62),5))),((_cNq[7]("WYeAeRVssVWqcbftsGsR",(0xcb),3))),((_cNq[7]("qqGVGqGs",(0x47),4))),((_cNq[7]("VqtzzGAGAfVzAG",(0xef),2))),((_cNq[7]("besqzettAGzVAYcffc",(0xe2),1))),((_cNq[7]("XeRcRcXzXe",(0xd2),5)) .. (_cNq[7]("XbYbVWfzcV",(0xd2),5)) .. (_cNq[7]("VGczqGAAqV",(0xd2),5)) .. (_cNq[7]("GAVeGAcAAb",(0xd2),5)) .. (_cNq[7]("cRqR",(0xd2),5))),((_cNq[7]("fAqAGRGtGtGcGzRz",(0x35),5)) .. (_cNq[7]("cXGXGeqffsGDqDXz",(0x35),5))),((_cNq[7]("XWDsWtbz",(0x9e),1))),((_cNq[7]("qfqqXYRVXD",(0x42),6))),((_cNq[7]("cbfRfRfq",(0x31),4))),((_cNq[7]("AzVWVYVR",(0xf),5))),((_cNq[7]("tbtWtG",(0xfe),2))),((_cNq[7]("eqWtsXYt",(0x30),2))),((_cNq[7]("XbDADsbAbX",(0x5a),5))),((_cNq[7]("DsXRRzXXXVRbRfeReqDzDc",(0xc3),5))),((_cNq[7]("cffWcccW",(0x83),6))),((_cNq[7]("XfbRssDsefXGYeXfXqzVcRfq",(0xa),1))),((_cNq[7]("eGecDcbbWAYDsD",(0x93),1))),((_cNq[7]("zbzRzzAfVezsAzVbVXGXfGqeqtXsGD",(0x56),6))),((_cNq[7]("efWGsVbeDGeesWXXqctGqGcA",(0x17),1))),((_cNq[7]("ezzXsRYsAzsstDcz",(0x17),6)) .. (_cNq[7]("tYDAecADYqYDVGzG",(0x17),6)) .. (_cNq[7]("WAeezAssWbVWsXYc",(0x17),6)) .. (_cNq[7]("DAtqWeWVAVbAzecq",(0x17),6)) .. (_cNq[7]("bXsXAWWzYXcXsf",(0x17),6))),((_cNq[7]("DbeXDXeG",(0x53),5))),((_cNq[7]("eADetAbsebAW",(0x39),6))),((_cNq[7]("tDGRqWVcfRqc",(0xcc),5))),((_cNq[7]("zfAtVttXzRGqqAfbfzfYfbfq",(0x17),5))),((_cNq[7]("ceRfeAWzcWYbsRqqVc",(0x3d),3))),((_cNq[7]("GAGcqzqD",(0x52),4))),((_cNq[7]("VXVDVq",(0x18),4))),((_cNq[7]("eqWeWWbz",(0xb),6))),((_cNq[7]("bDtcfYtRcAssWGXtbeGfDYAXsVeWtc",(0x76),3))),((_cNq[7]("czcYXtVVceDeGVfseAXtGGbt",(0x87),6))),((_cNq[7]("YAYGYGsf",(0xca),1)) .. (_cNq[7]("WRYtsqYb",(0xca),1)) .. (_cNq[7]("WfYqbfYb",(0xca),1)) .. (_cNq[7]("WYszsqss",(0xca),1)) .. (_cNq[7]("Wf",(0xca),1))),((_cNq[7]("GecADbsfAYbf",(0x87),3)) .. (_cNq[7]("zDszAbecVssG",(0x87),3)) .. (_cNq[7]("XAzbYcfstG",(0x87),3))),((_cNq[7]("ceGAzeGDGbAsReXfVqRzXVfD",(0x3f),2))),((_cNq[7]("qfRtbbDRRfeDDceqWYWR",(0x45),2))),((_cNq[7]("XGXtXAXWXsXXee",(0xfe),3))),((_cNq[7]("bqbsWX",(0xe1),5))),((_cNq[7]("qsqDqfXfRfRz",(0x46),6))),((_cNq[7]("AstfGtVezGXDfXVsDX",(0xbf),6)) .. (_cNq[7]("tztqGtzVVRXeAccADR",(0xbf),6))),((_cNq[7]("sAsbsWzt",(0x18),2)) .. (_cNq[7]("sYszsAYD",(0x18),2)) .. (_cNq[7]("bYsesAtG",(0x18),2)) .. (_cNq[7]("bYsXYtzX",(0x18),2))),((_cNq[7]("qXXbqVRRXYXz",(0x5f),4))),((_cNq[7]("tftDVDVecbVActfXft",(0x83),6)) .. (_cNq[7]("sbsqVeVRcDfWfXGt",(0x83),6))),((_cNq[7]("bGfWbVVRDsVGGDstYqYbcVzXDYAcWX",(0xba),3))),((_cNq[7]("GcRzeAqssW",(0xcc),4)) .. (_cNq[7]("WqqXeqWRqq",(0xcc),4)) .. (_cNq[7]("WzRVqeWVWb",(0xcc),4)) .. (_cNq[7]("GzbeDR",(0xcc),4))),((_cNq[7]("GRqcezXbXRRsRXDeDVDb",(0x61),2))),((_cNq[7]("tVtetttfzDzYzc",(0xaa),4))),((_cNq[7]("tYtqtVAXVRtf",(0xb2),6)) .. (_cNq[7]("tczXzztbAXAG",(0xb2),6)) .. (_cNq[7]("zGAbzfzb",(0xb2),6))),((_cNq[7]("tRGYczzeqefA",(0x65),4)) .. (_cNq[7]("tefAVftqGDqc",(0x65),4)) .. (_cNq[7]("teGsGezRqYGe",(0x65),4)) .. (_cNq[7]("tWfVqD",(0x65),4))),((_cNq[7]("qcqGqqXYRVRsRbWz",(0x67),2)) .. (_cNq[7]("GcqbXfDbXtRWRVeq",(0x67),2))),((_cNq[7]("YAtDYfzYzczWAW",(0xbb),6))),((_cNq[7]("GbqRXXqV",(0x90),2))),((_cNq[7]("qqXWXARbDRXteAeGecWzWGssssYDbz",(0xee),6))),((_cNq[7]("qfcVRRzRbqzf",(0xec),3)) .. (_cNq[7]("RqfAfRbXsGYf",(0xec),3)) .. (_cNq[7]("tcqtfRcDsGsf",(0xec),3)) .. (_cNq[7]("AeXqzf",(0xec),3))),((_cNq[7]("bDbWbbbfYRscsVzq",(0x11),2)) .. (_cNq[7]("WDWVseYVbGsAYRzb",(0x11),2))),((_cNq[7]("czGRGAGXqWGcqzXb",(0x8a),2))),((_cNq[7]("XWXccYtG",(0x37),3))),((_cNq[7]("DAeRDzesWDXqbqbcscYcYc",(0xe7),6)) .. (_cNq[7]("DzDWeseAWGbsbRszscYXec",(0xe7),6))),((_cNq[7]("WAbsWGYAszeV",(0xeb),5)) .. (_cNq[7]("WGWsWRsqsGeV",(0xeb),5)) .. (_cNq[7]("WqWfbWYtszse",(0xeb),5)) .. (_cNq[7]("WqWfWbsG",(0xeb),5))),((_cNq[7]("YqsDsAssYAYVtWYGYGActqzYzGAXAR",(0xcb),4))),((_cNq[7]("WDbGWsWDbR",(0xe7),5)) .. (_cNq[7]("XDWeWfWWbX",(0xe7),5)) .. (_cNq[7]("bAXYWRWVbs",(0xe7),5)) .. (_cNq[7]("WVbtbcWcWc",(0xe7),5)) .. (_cNq[7]("WVbt",(0xe7),5))),((_cNq[7]("cAztVsqczcVV",(0xed),5)) .. (_cNq[7]("cWtVAAqXtfzb",(0xed),5)) .. (_cNq[7]("cYzezzqRzztq",(0xed),5))),((_cNq[7]("VRXtfGcbDXGVfseAXtGGbt",(0x87),6)) .. (_cNq[7]("qVVVAGRsfsfDeWfAGAWcqs",(0x87),6)) .. (_cNq[7]("VDAGRXVscsDtfXGqWbDRXc",(0x87),6))),((_cNq[7]("eRXzRsDYRqDeDGet",(0x75),4)) .. (_cNq[7]("DYXqRWRWefeRDbDt",(0x75),4))),((_cNq[7]("stYDsfsfzAtt",(0xf9),5))),((_cNq[7]("zRzeAVcfqAVccRcGfWfVGeXt",(0xad),2))),((_cNq[7]("WcGqReXW",(0xbd),3))),((_cNq[7]("ccAqVYVecYctfRcVcVqzfcGWGVGfGG",(0x18),4))),((_cNq[7]("XfbsWzDDDRefYtRARczGGAGR",(0x7),1))),((_cNq[7]("sXsXsRYRtbtGzezqzz",(0xc1),6))),((_cNq[7]("DRXzsVRsRVtWbtbeAXsfsAVV",(0x22),6))),((_cNq[7]("GqGRfVGWGcqYqGqXXW",(0x3d),4)) .. (_cNq[7]("ffqefYGRGeqzqtqq",(0x3d),4))),((_cNq[7]("sXYbtssD",(0xdd),6)) .. (_cNq[7]("seYRtXtt",(0xdd),6)) .. (_cNq[7]("YeYYtXsc",(0xdd),6)) .. (_cNq[7]("YeYAYDsA",(0xdd),6))),((_cNq[7]("cDXtRfXD",(0x68),1)) .. (_cNq[7]("GWRDRzXY",(0x68),1)) .. (_cNq[7]("ftRDRqRY",(0x68),1)) .. (_cNq[7]("fARcXDRY",(0x68),1))),((_cNq[7]("VXGfXqVqGfqbcVqzXXfAXqDD",(0x91),4))),((_cNq[7]("bDYtsfzDttVs",(0xd8),1)) .. (_cNq[7]("YeszbDzctzAf",(0xd8),1)) .. (_cNq[7]("WAscYDtY",(0xd8),1))),((_cNq[7]("tbzRzGzczD",(0xb7),6)) .. (_cNq[7]("tXtAADztAe",(0xb7),6)) .. (_cNq[7]("YfzYzfAVze",(0xb7),6)) .. (_cNq[7]("zcAY",(0xb7),6))),((_cNq[7]("WDYDszsX",(0x79),5)) .. (_cNq[7]("sWstsfsb",(0x79),5)) .. (_cNq[7]("btstsVYb",(0x79),5)) .. (_cNq[7]("bAssYsYb",(0x79),5))),((_cNq[7]("VAcWcYGV",(0xc5),2))),((_cNq[7]("sbefWAbVbebYsDsc",(0xa9),4))),((_cNq[7]("GsfGcbcWccqX",(0x27),5)) .. (_cNq[7]("cYcqqAcAcfGV",(0x27),5)) .. (_cNq[7]("qGcAfAfR",(0x27),5))),((_cNq[7]("DcXWeqeq",(0x4c),5))),((_cNq[7]("GYGzGAqDXsXRXXeW",(0x7c),2))),((_cNq[7]("RDYtbADWtWsV",(0xf6),4)) .. (_cNq[7]("RWYWWsDWYqYf",(0xf6),4)) .. (_cNq[7]("RRbcssDeYDbz",(0xf6),4)) .. (_cNq[7]("RWbRYzDXsWbV",(0xf6),4))),((_cNq[7]("XsRDRWDX",(0x3f),6))),((_cNq[7]("tAYGzDsG",(0xcb),6))),((_cNq[7]("AAVcbqARXDqsbsctcVqfsqWXseWWeW",(0xce),3))),((_cNq[7]("fzttVbqRzcYXXYWcsVDqXsXX",(0xb5),1))),((_cNq[7]("YDYDYWtstt",(0xd5),4))),((_cNq[7]("stWeAzYWsWcbsVzefqVDzAqc",(0xe2),6))),((_cNq[7]("RqbRsXesbs",(0xf8),1)) .. (_cNq[7]("bbXVYYYeDq",(0xf8),1)) .. (_cNq[7]("seYfXsYVsY",(0xf8),1)) .. (_cNq[7]("RqbRsq",(0xf8),1))),((_cNq[7]("AYzqVRVeVqczctfW",(0xbb),2))),((_cNq[7]("AqffRGVGRtqGczRcRWfcDDDD",(0x90),4))),((_cNq[7]("qqGRRAXteXDDbt",(0x65),1))),((_cNq[7]("bezqYqsDVz",(0x24),6)) .. (_cNq[7]("zbYXYzVXtf",(0x24),6)) .. (_cNq[7]("bXYYAbbzbV",(0x24),6)) .. (_cNq[7]("YXWVVz",(0x24),6))),((_cNq[7]("WqWDWAWqsRbfbcYsYsYGsV",(0xae),4))),((_cNq[7]("sfYsYfsbsVsq",(0xf1),5))),((_cNq[7]("ceAfVGcsVtccGAfDfDGX",(0x14),4))),((_cNq[7]("tfttzXtX",(0xc3),6))),((_cNq[7]("WXDfVGGXzsfAGsAcXVRscRRAqYfs",(0x3d),2))),((_cNq[7]("bsstscbtYAzDttzWAzzY",(0xb5),6))),((_cNq[7]("VGVzcRVR",(0x92),6))),((_cNq[7]("bbRXezWDDfDcYtXcDGYcXbeVVsAz",(0x26),5))),((_cNq[7]("YVDXWWetcqWbGtGqAX",(0x6b),3))),((_cNq[7]("btDWecscqscYtsGzGt",(0x42),1)) .. (_cNq[7]("bzDeRYsqGXGqtAGAfz",(0x42),1)) .. (_cNq[7]("bYezRDsqGXcYtYqRqc",(0x42),1))),((_cNq[7]("VzcGfqVV",(0x84),6)) .. (_cNq[7]("VccAfzGR",(0x84),6)) .. (_cNq[7]("ccfXfzcb",(0x84),6)) .. (_cNq[7]("ccfecVce",(0x84),6))),((_cNq[7]("cYqYRtXz",(0x63),1)) .. (_cNq[7]("GRGfRcXc",(0x63),1)) .. (_cNq[7]("ffGfRARc",(0x63),1)) .. (_cNq[7]("fqGeXYRc",(0x63),1))),((_cNq[7]("fDAAVYctcXcW",(0x16),4)) .. (_cNq[7]("VRVVfDVAVqVq",(0x16),4)) .. (_cNq[7]("cAVGVDVb",(0x16),4)))}
do
local ok3,b=pcall(function() return _cNq[1]("A",1)==65 and _cNq[2](66)=="B" and _cNq[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x60c3) end
end
_cNq[10]={"32820fe8493e94afe6f28696","34235acf8d2ccca771a99336a8","96f73e9dec2037340c4a6","f9ae1feba64ac70ac877dd"}
if _cNq[6](_cNq[10][1])~=3866252853 or _cNq[6](_cNq[10][2])~=3881912314 or _cNq[6](_cNq[10][3])~=797551114 or _cNq[6](_cNq[10][4])~=3069180697 then error(0x974d) end
_cNq[11]=loadstring or load
local RKUs=(_cNq[11])(game:HttpGet((_cNq[8][1])))()
local jNsy=RKUs:CreateWindow({
Title=(_cNq[8][2]),
Icon=(_cNq[8][3]),
Author=(_cNq[8][4]),
Folder=(_cNq[8][5]),
Background=(_cNq[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x1a*0x16+0x8),(0x564-0x398)),
Transparency=(0.0+0x0),
Theme=(_cNq[8][7]),
SideBarWidth=((200+0x18d)-0x18d),
ScrollBarEnabled=((not(0x1==0x0))),
})
local UeR=jNsy.UIElements.Main
if _cNq[6](_cNq[10][1])~=3866252853 then error(0x8b3f) end
if UeR then
local _M1Vo=Instance.new((_cNq[8][8]))
_M1Vo.Name=(_cNq[8][9])
_M1Vo.Thickness=(1.5+0x0)
if(((731*3022+1)%66)>=0x42)then end
_M1Vo.Color=Color3.fromRGB((0xf*0x2+0x1e),(0x24*0x4+0x6),(0x14eb-0x13ec))
_M1Vo.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local cXG9=Instance.new((_cNq[8][10]))
if(((596*303+4)%92)>=0x5c)then end
cXG9.Name=(_cNq[8][11])
cXG9.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2e6-0x2e6),Color3.fromRGB((0x1c20-0x1b58),(0x26*0x6+0x7),(0xf*0x11+0x0))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB(((120+0xae)-0xae),(0x20*0x5+0x1e),(0x29c-0x19d))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB(((40+0x2fa)-0x2fa),(0x345-0x2c3),((255+0x348)-0x348))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0xf*0x1+0x5),(0x690-0x64a),((200+0x72)-0x72))),
ColorSequenceKeypoint.new((0x24-0x23),Color3.fromRGB((0x2*0x2+0x4),(0x320-0x30c),(0x2c6-0x28a)))
})
if(((2780*906+4)%27)>=0x1b)then end
cXG9.Enabled=((1<2))
cXG9.Offset=Vector2.new((0xb3-0xb3),((0+0x215)-0x215))
if(((1819*3065+5)%81)>=0x51)then end
_M1Vo.Parent=UeR
if(((3192*3241+6)%19)==0x11)then end
cXG9.Parent=_M1Vo
task.spawn(function()
local ysNrU=(0xe*0x2+0xc)
while UeR and UeR.Parent do
task.wait((0.01+0x0))
cXG9.Rotation=(cXG9.Rotation+ysNrU*(0.1+0x0))%(0x1e*0x2+0x12c)
end
end)
end
jNsy:EditOpenButton({
Title=(_cNq[8][12]),
Icon="",
CornerRadius=UDim.new((0x36-0x36),(0x116-0x106)),
StrokeThickness=(0x2dd-0x2db),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x46-0x46),Color3.fromRGB(((200+0x23d)-0x23d),(0x1d*0x8+0x3),(0x4f*0x2+0x61))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x2d*0x2+0x0),(0x21c-0x172),(0x451-0x352))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x12*0x1+0xc),(0x338-0x2ca),(0x13a-0x3b))),
ColorSequenceKeypoint.new((0x1a-0x19),Color3.fromRGB(((10+0x328)-0x328),(0x3*0xa+0x0),(0x4*0x14+0x0)))
}),
Draggable=((1<2)),
})
if _cNq[6](_cNq[10][2])~=3881912314 then error(0x8661) end
jNsy:Tag({
Title=(_cNq[8][13]),
Color=Color3.fromHex((_cNq[8][14]))
})
jNsy:Tag({
Title=(_cNq[8][15]),
Color=Color3.fromHex((_cNq[8][16]))
})
if _cNq[6](_cNq[10][3])~=797551114 then error(0x93a8) end
jNsy:Tag({
Title=(_cNq[8][17])..os.date((_cNq[8][18])),
Color=Color3.fromHex((_cNq[8][19]))
})
if(((1531*3954+4)%86)==0x29)then end
local _AWb=jNsy:Tab({
Title=(_cNq[8][20]),
Icon=(_cNq[8][21])
})
_AWb:Keybind({
Title=(_cNq[8][22]),
Desc=(_cNq[8][23]),
Value=(_cNq[8][24]),
Callback=function(tyf)
jNsy:Toggle()
end,
})
local _cu2Q
if _cNq[6](_cNq[10][4])~=3069180697 then error(0xc198) end
local _X5u
if _cNq[6](_cNq[10][1])~=3866252853 then error(0x1212) end
local function _qFK(_u6FE,FyP4U,_BJC)
if _u6FE==(_cNq[8][25])then
if FyP4U==(_cNq[8][26])then
print((_cNq[8][27])..(_BJC or""))
end
elseif _u6FE==(_cNq[8][28])then
print((_cNq[8][29]))
end
end
local function _LiUlf()
local _VVm=game.Players.LocalPlayer.Character
if not _VVm or not _VVm:FindFirstChild((_cNq[8][30]))then
return nil
end
if _cNq[6](_cNq[10][2])~=3881912314 then error(0x6b40) end
local _pxn=_VVm.HumanoidRootPart.Position
local bKxTF=nil
local _AKEm=math.huge
if _cNq[6](_cNq[10][3])~=797551114 then error(0x1082) end
for _gfsdg,gOBzo in ipairs(workspace:GetDescendants())do
if gOBzo:IsA((_cNq[8][31]))or gOBzo:IsA((_cNq[8][32]))then
local _Tnlr=gOBzo.Name:lower()
if _cNq[6](_cNq[10][4])~=3069180697 then error(0xcb9c) end
if _Tnlr:find((_cNq[8][33]))or _Tnlr:find((_cNq[8][34]))or _Tnlr:find((_cNq[8][35]))then
local _wi4Aq
if gOBzo:IsA((_cNq[8][36]))then
_wi4Aq=gOBzo.Position
elseif gOBzo:IsA((_cNq[8][37]))and gOBzo:FindFirstChild((_cNq[8][38]))then
_wi4Aq=gOBzo.PrimaryPart.Position
else
if _cNq[6](_cNq[10][1])~=3866252853 then error(0x3f11) end
local n66=gOBzo:FindFirstChildWhichIsA((_cNq[8][39]))
if n66 then _wi4Aq=n66.Position end
end
if _wi4Aq then
local vPwPo=(_pxn-_wi4Aq).Magnitude
if(((3864*783+6)%71)==0x33)then end
if vPwPo<_AKEm then
_AKEm=vPwPo
bKxTF={Position=_wi4Aq}
end
end
end
end
end
if _cNq[6](_cNq[10][2])~=3881912314 then error(0x2fb7) end
return bKxTF
end
if _cNq[6](_cNq[10][3])~=797551114 then error(0xe32e) end
_AWb:Toggle({
Title=(_cNq[8][40]),
Desc="",
Default=((2<1)),
Callback=function(RPqF5)
if _cu2Q then _cu2Q:Disconnect()_cu2Q=nil end
if RPqF5 then
if workspace:FindFirstChild((_cNq[8][41]))then
for _r7I,MphD in next,workspace.animals:GetChildren()do
ESPAnimal(MphD.Name,MphD,Color3.new((0x1d3-0x1d2),((0+0x1e)-0x1e),(0x0-0x0)))
end
_cu2Q=workspace.animals.ChildAdded:Connect(function(s55d)
ESPAnimal(s55d.Name,s55d,Color3.new((0x116-0x115),(0x25b-0x25b),(0x2b9-0x2b9)))
end)
end
else
if workspace:FindFirstChild((_cNq[8][42]))then
workspace.AnimalESPFloder:ClearAllChildren()
end
end
end
})
if _cNq[6](_cNq[10][4])~=3069180697 then error(0xbee7) end
_AWb:Toggle({
Title=(_cNq[8][43]),
Desc=(_cNq[8][44]),
Default=((not(0x0==0x0))),
Callback=function(NWp)
if _X5u then _X5u:Disconnect()_X5u=nil end
if NWp then
if workspace:FindFirstChild((_cNq[8][45]))then
for p6o6,_lqA2Q in next,workspace.scps:GetChildren()do
ESPMonster((_cNq[8][46]),_lqA2Q,Color3.new((0x2fc-0x2fc),(0x0-0x0),(0x19-0x18)))
end
_X5u=workspace.scps.ChildAdded:Connect(function(_vQw)
ESPMonster((_cNq[8][47]),_vQw,Color3.new((0x67-0x67),(0x198-0x198),((1+0x347)-0x347)))
end)
end
else
if workspace:FindFirstChild((_cNq[8][48]))then
workspace.ScpESPFloder:ClearAllChildren()
end
end
end
})
if _cNq[6](_cNq[10][1])~=3866252853 then error(0xc086) end
_AWb:Toggle({
Title=(_cNq[8][49]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(hTQSA)
OvO.instantlycutofftree=hTQSA
if OvO._cutThread then task.cancel(OvO._cutThread)OvO._cutThread=nil end
if hTQSA then
OvO._cutThread=task.spawn(function()
while OvO.instantlycutofftree do
task.wait((0.1+0x1-0x1))
pcall(function()
QWQ.remotes.swing_axe:FireServer()
if workspace:FindFirstChild((_cNq[8][50]))then
for o2S,_wJqM in next,workspace.logs:GetChildren()do
if _wJqM.Name==(_cNq[8][51])and _wJqM:FindFirstChild((_cNq[8][52]))and _wJqM.main:FindFirstChild((_cNq[8][53]))then
fireproximityprompt(_wJqM.main.ProximityPrompt)
end
end
end
end)
end
end)
end
end
})
if(((565*2190+2)%82)==0x1f)then end
_AWb:Toggle({
Title=(_cNq[8][54]),
Desc="",
Default=((0x0==0x1)),
Callback=function(b5ch4)
OvO.AutoCast=b5ch4
if OvO._fishThread then task.cancel(OvO._fishThread)OvO._fishThread=nil end
if b5ch4 then
OvO._fishThread=task.spawn(function()
while OvO.AutoCast do
task.wait((0.5+0x1-0x1))
pcall(function()
game:GetService((_cNq[8][55])).remotes.cast:FireServer()
task.wait((0.2*1.0))
for ahG4Q=(0x372-0x371),(0x7*0x1+0x1)do
game:GetService((_cNq[8][56])).remotes.hit_fish:FireServer()
end
end)
end
end)
end
end
})
if(((109*3383+2)%70)>=0x46)then end
_AWb:Button({
Title=(_cNq[8][57]),
Icon=(_cNq[8][58]),
Color=Color3.fromHex((_cNq[8][59])),
Callback=function()
pcall(function()
local _jxZJ=OAO.Character
if not _jxZJ then return end
for _v8dKC,rsV in pairs(OAO.Backpack:GetChildren())do
if rsV:FindFirstChild((_cNq[8][60]))and _jxZJ:FindFirstChild((_cNq[8][61]))and _jxZJ.hunger.Value<((30+0x6)-0x6)then
rsV.Parent=_jxZJ
_jxZJ[rsV.Name].eat:FireServer()
break
end
end
end)
end
})
if _cNq[6](_cNq[10][2])~=3881912314 then error(0xc491) end
_AWb:Toggle({
Title=(_cNq[8][62]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(iam2P)
OvO.AutoCollectScraps=iam2P
if OvO._scrapThread then task.cancel(OvO._scrapThread)OvO._scrapThread=nil end
if iam2P then
OvO._scrapThread=task.spawn(function()
while OvO.AutoCollectScraps do
task.wait((0.5+0x0))
pcall(function()
local _O3si9=OAO.Character
if not _O3si9 or not _O3si9:FindFirstChild((_cNq[8][63]))then return end
local VWKab=_O3si9.HumanoidRootPart
local K60=VWKab.CFrame
if workspace:FindFirstChild((_cNq[8][64]))then
for _fr3N,OGkVG in pairs(workspace.scraps:GetChildren())do
local Qtqq=OGkVG:FindFirstChild((_cNq[8][65]))
if Qtqq and OvO.AutoCollectScraps then
local SGh=Qtqq:FindFirstChild((_cNq[8][66]))
if SGh then
VWKab.CFrame=Qtqq.CFrame+Vector3.new((0x120-0x120),(0x3*0x1+0x0),(0x258-0x258))
task.wait((0.15+0x0))
fireproximityprompt(SGh)
task.wait((0.15+0x0))
VWKab.CFrame=K60
end
end
end
end
end)
end
end)
end
end
})
if(((3655*512+2)%46)>=0x2e)then end
_AWb:Button({
Title=(_cNq[8][67]),
Icon=(_cNq[8][68]),
Color=Color3.fromHex((_cNq[8][69])),
Callback=function()
local _Pr4J7=OAO.Character
if _Pr4J7 and _Pr4J7:FindFirstChild((_cNq[8][70]))then
_Pr4J7.HumanoidRootPart.CFrame=CFrame.new((0x8*0x7+0x1),(0x5*0x8+0x2),((416+0x293)-0x293))
end
end
})
if(((1107*2812+4)%70)==0x29)then end
_AWb:Toggle({
Title=(_cNq[8][71]),
Desc="",
Default=(((0x1-0x1)==0x2)),
Callback=function(tk1h0)
OvO.AutoCollectHarvt=tk1h0
if OvO._harvestThread then task.cancel(OvO._harvestThread)OvO._harvestThread=nil end
if tk1h0 then
OvO._harvestThread=task.spawn(function()
while OvO.AutoCollectHarvt do
task.wait((0.5*1.0))
pcall(function()
local _ER1hU=OAO.Character
if not _ER1hU or not _ER1hU:FindFirstChild((_cNq[8][72]))then return end
local G0tp=_ER1hU.HumanoidRootPart
if workspace:FindFirstChild((_cNq[8][73]))then
for KEpu,rw3L1 in next,workspace.harvest:GetChildren()do
if rw3L1:FindFirstChild((_cNq[8][74]))and rw3L1.main:FindFirstChild((_cNq[8][75]))then
G0tp.CFrame=rw3L1.main.CFrame
fireproximityprompt(rw3L1.main.ProximityPrompt)
task.wait((0.2+0x1-0x1))
end
end
end
end)
end
end)
end
end
})
if _cNq[6](_cNq[10][3])~=797551114 then error(0x227e) end
_AWb:Toggle({
Title=(_cNq[8][76]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(K0za8)
OvO.AutoCollectDeer=K0za8
if OvO._deerThread then task.cancel(OvO._deerThread)OvO._deerThread=nil end
if K0za8 then
OvO._deerThread=task.spawn(function()
while OvO.AutoCollectDeer do
task.wait((0.5+0x1-0x1))
pcall(function()
local _QKx=OAO.Character
if not _QKx or not _QKx:FindFirstChild((_cNq[8][77]))then return end
local prtAG=_QKx.HumanoidRootPart
if workspace:FindFirstChild((_cNq[8][78]))then
for qZLW,cNxwT in next,workspace.interact:GetChildren()do
if cNxwT.Name==(_cNq[8][79])and cNxwT:FindFirstChild((_cNq[8][80]))then
local PiV=cNxwT[(_cNq[8][81])]:FindFirstChild((_cNq[8][82]))
if PiV then
prtAG.CFrame=cNxwT[(_cNq[8][83])].CFrame
fireproximityprompt(PiV)
task.wait((0.2+0x0))
end
end
end
end
end)
end
end)
end
end
})
_AWb:Toggle({
Title=(_cNq[8][84]),
Desc=(_cNq[8][85]),
Default=((0x0==0x1)),
Callback=function(BzMV)
OvO.AutoCollectDirt=BzMV
if OvO._cabbageThread then task.cancel(OvO._cabbageThread)OvO._cabbageThread=nil end
if BzMV then
OvO._cabbageThread=task.spawn(function()
while OvO.AutoCollectDirt do
task.wait((0.5*1.0))
pcall(function()
local Ftd=OAO.Character
if not Ftd or not Ftd:FindFirstChild((_cNq[8][86]))then return end
local xSa=Ftd.HumanoidRootPart
local c9Em=workspace:FindFirstChild((_cNq[8][87]))and workspace.builds:FindFirstChild((_cNq[8][88]))
if c9Em and c9Em:FindFirstChild((_cNq[8][89]))then
local HpO=c9Em.dirt:FindFirstChild((_cNq[8][90]))
if HpO then
xSa.CFrame=c9Em.dirt.CFrame
fireproximityprompt(HpO)
task.wait((0.2+0x1-0x1))
end
else
OvO.AutoCollectDirt=((2<1))
end
end)
end
end)
end
end
})
local VzM=jNsy:Tab({
Title=(_cNq[8][91]),
Icon=(_cNq[8][92])
})
VzM:Toggle({
Title=(_cNq[8][93]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(BY5mr)
OvO.KillAll=BY5mr
if OvO._killAllThread then task.cancel(OvO._killAllThread)OvO._killAllThread=nil end
if BY5mr then
OvO._killAllThread=task.spawn(function()
while OvO.KillAll do
task.wait((0.1+0x1-0x1))
pcall(function()
local orVF5=game:GetService((_cNq[8][94])).remotes
for wzM,_Fjhw in next,workspace.scps:GetChildren()do
if _Fjhw:FindFirstChild((_cNq[8][95]))then
local ldMzd=_Fjhw.HumanoidRootPart.Position
orVF5.shoot:FireServer(CFrame.new(ldMzd),CFrame.new(ldMzd))
orVF5.reload:FireServer()
end
end
for cQHH,Mjb7 in next,workspace.animals:GetChildren()do
if Mjb7:FindFirstChild((_cNq[8][96]))then
local dR1L=Mjb7.HumanoidRootPart.Position
orVF5.shoot:FireServer(CFrame.new(dR1L),CFrame.new(dR1L))
orVF5.reload:FireServer()
end
end
end)
end
end)
end
end
})
if _cNq[6](_cNq[10][4])~=3069180697 then error(0x1bff) end
VzM:Toggle({
Title=(_cNq[8][97]),
Desc="",
Default=(((0x1-0x1)==0x2)),
Callback=function(ky9jh)
OvO.KillAura=ky9jh
if OvO._killAuraThread then task.cancel(OvO._killAuraThread)OvO._killAuraThread=nil end
if ky9jh then
OvO._killAuraThread=task.spawn(function()
while OvO.KillAura do
task.wait((0.1*1.0))
pcall(function()
local n4Kp=game.Players.LocalPlayer.Character
if not n4Kp or not n4Kp:FindFirstChild((_cNq[8][98]))then return end
local hfSS=game:GetService((_cNq[8][99])).remotes
for mKfgT,gRO in ipairs(workspace.scps:GetChildren())do
local u8tq=gRO:FindFirstChild((_cNq[8][100]))or gRO:FindFirstChild((_cNq[8][101]))
if u8tq and gRO:FindFirstChildWhichIsA((_cNq[8][102]))and gRO.Humanoid.Health>((0+0x98)-0x98)then
hfSS.shoot:FireServer(u8tq.CFrame+Vector3.new(((0+0x1b8)-0x1b8),(0.5+0x0),(0x0-0x0)),u8tq.CFrame)
end
end
for tdM,gNP90 in ipairs(workspace.animals:GetChildren())do
local Vl6=gNP90:FindFirstChild((_cNq[8][103]))or gNP90:FindFirstChild((_cNq[8][104]))
if Vl6 and gNP90:FindFirstChildWhichIsA((_cNq[8][105]))and gNP90.Humanoid.Health>((0+0x1eb)-0x1eb)then
hfSS.shoot:FireServer(Vl6.CFrame+Vector3.new((0x24-0x24),(0.5+0x0),((0+0x126)-0x126)),Vl6.CFrame)
end
end
end)
end
end)
end
end
})
VzM:Toggle({
Title=(_cNq[8][106]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(Jjfk0)
OvO.AutoHeli=Jjfk0
if OvO._heliThread then task.cancel(OvO._heliThread)OvO._heliThread=nil end
if Jjfk0 then
OvO._heliThread=task.spawn(function()
while OvO.AutoHeli do
task.wait((0.5+0x0))
pcall(function()
for byy,e2P in next,workspace.interact:GetChildren()do
if e2P.Name==(_cNq[8][107])and e2P:FindFirstChild((_cNq[8][108]))then
local _Fdlo=e2P.Body:FindFirstChild((_cNq[8][109]))
if _Fdlo then
fireproximityprompt(_Fdlo)
end
end
end
end)
end
end)
end
end
})
local _XXcM=jNsy:Tab({
Title=(_cNq[8][110]),
Icon=(_cNq[8][111])
})
_XXcM:Section({
Title=(_cNq[8][112]),
TextSize=((18+0x34d)-0x34d),
FontWeight=Enum.FontWeight.SemiBold
})
_XXcM:Toggle({
Title=(_cNq[8][113]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(_ioxf)
if workspace:FindFirstChild((_cNq[8][114]))then
workspace.infinite.Value=_ioxf
end
end
})
if _cNq[6](_cNq[10][1])~=3866252853 then error(0xfc7d) end
_XXcM:Toggle({
Title=(_cNq[8][115]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(XAeq)
if workspace:FindFirstChild((_cNq[8][116]))then
workspace.raining.Value=XAeq
end
end
})
if _cNq[6](_cNq[10][2])~=3881912314 then error(0x20fd) end
_XXcM:Toggle({
Title=(_cNq[8][117]),
Desc="",
Default=((0x0==0x1)),
Callback=function(hz2)
if hz2 then
if workspace:FindFirstChild((_cNq[8][118]))and workspace:FindFirstChild((_cNq[8][119]))then
_qFK((_cNq[8][120]),(_cNq[8][121]),(_cNq[8][122])..workspace.current_day.Value)
_qFK((_cNq[8][123]),(_cNq[8][124]),(_cNq[8][125])..workspace.waited.Value)
end
else
_qFK((_cNq[8][126]))
end
end
})
if _cNq[6](_cNq[10][3])~=797551114 then error(0x4870) end
_XXcM:Toggle({
Title=(_cNq[8][127]),
Desc="",
Default=((0x0==0x1)),
Callback=function(GzI)
OvO.AutoTpPine=GzI
if OvO._tpPineThread then task.cancel(OvO._tpPineThread)OvO._tpPineThread=nil end
if GzI then
OvO._tpPineThread=task.spawn(function()
while OvO.AutoTpPine do
task.wait((0.3*1.0))
local AVG1=game.Players.LocalPlayer.Character
if not AVG1 or not AVG1:FindFirstChild((_cNq[8][128]))then
continue
end
local _fVBgt=AVG1.HumanoidRootPart
local aYlh=_LiUlf()
if aYlh then
local _ZQvd=aYlh.Position
_fVBgt.CFrame=CFrame.new(Vector3.new(_ZQvd.X,_ZQvd.Y+(0x3c-0x39),_ZQvd.Z))
_fVBgt.Anchored=((not(0x1==0x0)))
end
end
local pyjxn=game.Players.LocalPlayer.Character
if pyjxn and pyjxn:FindFirstChild((_cNq[8][129]))then
pyjxn.HumanoidRootPart.Anchored=((2<1))
end
end)
else
local AblM=game.Players.LocalPlayer.Character
if AblM and AblM:FindFirstChild((_cNq[8][130]))then
AblM.HumanoidRootPart.Anchored=((2<1))
end
end
end
})
