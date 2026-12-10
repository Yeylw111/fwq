--[[ This file is protected by ylw ]]
local EN={}
EN[1],EN[2],EN[3]=string.byte,string.char,table.concat
EN[4]=(function()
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
EN[6]=function(s)
local h=0
for i=1,#s do h=(h*131+EN[1](s,i))%0x100000000 end
return h%0x100000000
end
EN[5]={}
do local t="tzsWDcXAbGfReqYV" for i=1,#t do EN[5][EN[1](t,i)]=i-1 end end
EN[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=EN[2](EN[4](EN[5][EN[1](s,i*2-1)]*16+EN[5][EN[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=EN[2]((EN[5][EN[1](s,i*2-1)]*16+EN[5][EN[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=EN[4](EN[5][EN[1](s,i*2-1)]*16+EN[5][EN[1](s,i*2)],(k*j)%256) o[j]=EN[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=EN[2]((EN[5][EN[1](s,i*2-1)]*16+EN[5][EN[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=EN[2](EN[4](EN[5][EN[1](s,i*2-1)]*16+EN[5][EN[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=EN[5][EN[1](s,i*2-1)]*16+EN[5][EN[1](s,i*2)] o[j]=EN[2]((255-((e-(k+j*9)%256))%256)) end
end
return EN[3](o)
end
EN[8]={((EN[7]("AAcXczcbcbzDzYzRDccRDfXYsDsV",(0x8e),5)) .. (EN[7]("XRDfctDfcYcqcDDXcDcccWWDsXsb",(0x8e),5)) .. (EN[7]("XRteDXDADXtzXbczDYcXDfAzAsAA",(0x8e),5)) .. (EN[7]("WttVtfcfDYDbDszRcVcVcesDWtXG",(0x8e),5)) .. (EN[7]("AsDWDeDXtDDWctcqcGzDDGWbWA",(0x8e),5))),((EN[7]("GfbADAbXbsAAcA",(0x4),2))),((EN[7]("DGDqWXsR",(0x98),6))),((EN[7]("GAARsVXcDcDz",(0xe8),1))),((EN[7]("bGGqGeGDDGAqbD",(0xbe),4))),((EN[7]("YsAXbYRYGWAXcRqYtscsWYcRzWcAWRYVcs",(0xd4),3)) .. (EN[7]("WWRsGfbYcscXYYcRXARWRRWYRWtXYGcfts",(0xd4),3)) .. (EN[7]("bscXRfXfVWRXtfzYVscsVRGYAsAAbYqVes",(0xd4),3)) .. (EN[7]("YztXAfXYtszXXRRYWsccGfbYWsbXYfcfWs",(0xd4),3)) .. (EN[7]("XsfXXRAfcAqWsVzRWAsWcVfRsAWWYVqReA",(0xd4),3))),((EN[7]("eWYRVVVR",(0xc2),5))),((EN[7]("eRYsYRRzftRtbAGe",(0x91),1))),((EN[7]("DXDcDsWYWGzzzesczcYD",(0x9b),2))),((EN[7]("DVWsVXVfAYzsVAYbVeXz",(0x34),3))),((EN[7]("zXtGVGVXYfYtYfRbeVqbebGA",(0x4e),2))),((EN[7]("RcfsXsfzGqGsAs",(0x1f),2))),((EN[7]("DfWqcGWRctDV",(0x9f),1)) .. (EN[7]("DGzqXzWXDYcR",(0x9f),1)) .. (EN[7]("DftzAYWDXYDD",(0x9f),1))),((EN[7]("fGstqqReAztbbD",(0xb6),3))),((EN[7]("fXVbWDqRbsRzzeAXzfRWYfbA",(0xd9),3))),((EN[7]("zXWDsVsfsctftc",(0x8),4))),((EN[7]("WRDYezGqYbfYbbqtAtXcRfXzbDfc",(0xb9),2))),((EN[7]("GDYqGfGVqtYqYXfs",(0xd7),5))),((EN[7]("GXbtbeVqbDbzbc",(0x59),5))),((EN[7]("eXfWffeRGRGsqtGeGeqfVRYe",(0x10),5))),((EN[7]("sRWztV",(0x81),6))),((EN[7]("eWXRbARcDecD",(0x1f),4)) .. (EN[7]("ezGWcsRsDqAX",(0x1f),4)) .. (EN[7]("eWbzXGRscAXX",(0x1f),4))),((EN[7]("qqYsqXeYqfRtRWfRftfY",(0xf8),6))),((EN[7]("AzAXXfXsXYDDDAWVWDDs",(0x8c),6))),((EN[7]("qRYsVtYqVsYbYY",(0x44),5))),((EN[7]("beffGYAYbRGWGsbtAcAs",(0xc1),4))),((EN[7]("tDsqtYtfeeVeYVqG",(0x44),1)) .. (EN[7]("sctqtYtfVWVRVeeG",(0x44),1))),((EN[7]("XAXDcsWb",(0xdf),2)) .. (EN[7]("XVccctDV",(0xdf),2)) .. (EN[7]("XVDAczDR",(0xdf),2)) .. (EN[7]("XscccVcc",(0xdf),2)) .. (EN[7]("DR",(0xdf),2))),((EN[7]("VzqeYqqzqY",(0x7c),4)) .. (EN[7]("VsqVYGqGeV",(0x7c),4)) .. (EN[7]("RGfGfDfzfz",(0x7c),4)) .. (EN[7]("RtRWfcfAfW",(0x7c),4)) .. (EN[7]("RzfRfqfz",(0x7c),4))),((EN[7]("cccVcWDR",(0xc),4))),((EN[7]("bqXtAqXGAbAq",(0x7e),5)) .. (EN[7]("GfAXXeXeWzsz",(0x7e),5)) .. (EN[7]("qtWWWWWGWsWY",(0x7e),5)) .. (EN[7]("ebWfWAWGWWWV",(0x7e),5))),((EN[7]("cGDzRYszWRzX",(0x78),3))),((EN[7]("zDtqVDtDYAVt",(0x77),2)) .. (EN[7]("qtqDVAVcVGYW",(0x77),2)) .. (EN[7]("qfefeWRqRXfq",(0x77),2)) .. (EN[7]("qzqzefeWRXRs",(0x77),2)) .. (EN[7]("efezRbRz",(0x77),2))),((EN[7]("fbfDfDbY",(0x21),2))),((EN[7]("fcGcRfqbbfbWAeXDAb",(0xc3),6))),((EN[7]("WeqVtfAftRWV",(0xa1),3))),((EN[7]("RfAeAVfbDWDzGqsVWW",(0x29),4)) .. (EN[7]("RbcbAzfGDbWGGeWsXA",(0x29),4))),((EN[7]("ReRWAzRARWcc",(0x36),6))),((EN[7]("sqXYXYzcXz",(0xbc),1)) .. (EN[7]("XzWtDYcWzf",(0xbc),1)) .. (EN[7]("XbAbtDXfAG",(0xbc),1)) .. (EN[7]("sVXYcRzXAc",(0xbc),1)) .. (EN[7]("DXWscRcq",(0xbc),1))),((EN[7]("RseteWetetfebARWGqfzfs",(0x9b),4))),((EN[7]("XXVbYXcAAqtD",(0x9a),3))),((EN[7]("GAYbqqGeVDWY",(0x37),5)) .. (EN[7]("GDVeeAcfsVYc",(0x37),5)) .. (EN[7]("zezRtWzVWbVX",(0x37),5)) .. (EN[7]("zDzftW",(0x37),5))),((EN[7]("zczfttVYYGYDYA",(0x44),6)) .. (EN[7]("sWttVYtsYfYsqW",(0x44),6)) .. (EN[7]("tDVRVGYcqG",(0x44),6))),((EN[7]("DYWqcssfcXAX",(0x9b),1))),((EN[7]("WGbeDVDqAD",(0x88),2)) .. (EN[7]("GzWfseARDX",(0x88),2)) .. (EN[7]("XbsAbczXzG",(0x88),2)) .. (EN[7]("RXeG",(0x88),2))),((EN[7]("eYGeVDRfYReG",(0x1e),1))),((EN[7]("zbRGqYVYGR",(0x7b),6)) .. (EN[7]("RVzYtRfXYq",(0x7b),6)) .. (EN[7]("VXVfRteVtt",(0x7b),6)) .. (EN[7]("bAXDVtqbGR",(0x7b),6))),((EN[7]("tXsYtczDYeYtVceq",(0x41),1))),((EN[7]("GtRbfRGffsGY",(0xb3),4)) .. (EN[7]("RzfAGtfbfWfW",(0xb3),4)) .. (EN[7]("GbfDRtfq",(0xb3),4))),((EN[7]("VszftqVetDttVcYR",(0x51),4))),((EN[7]("VWYWbXRefeXb",(0x48),6))),((EN[7]("AbWttbXGWWtDcGVAzfDfzbqYWRVGeVseYfetzVRqYD",(0x69),4)) .. (EN[7]("AbtqtGAsWftccGsXzeDfYzVAWeVYYYsqqGebstVtqf",(0x69),4))),((EN[7]("sYzsXXtfVRcs",(0x65),2))),((EN[7]("zcsteDVWtGfRqceAGtetfXAseXRzcG",(0x37),6))),((EN[7]("AYAeARAWcVXDXcWz",(0xe2),2))),((EN[7]("YbVDGtqeqRAD",(0x52),6))),((EN[7]("czWqVRWeDYYztRVqeXVXqefbVeYAbV",(0x6d),6))),((EN[7]("VtqYRVReRXGsAsAG",(0xa5),1))),((EN[7]("qWVVqbqqGcRWfqGb",(0x84),1))),((EN[7]("GzbVbYbXAsAAAbDD",(0xf5),2))),((EN[7]("eYYzGtRWcsYcAcGc",(0x11),3))),((EN[7]("WfWbWAsVzRstszYq",(0x9e),2))),((EN[7]("qYeGqzecRefqGW",(0x3a),2))),((EN[7]("stefqDVYVfbsVY",(0xba),3))),((EN[7]("GbqqXssbWVfc",(0x3b),3))),((EN[7]("RVVfqGXXtDsDDsWeAz",(0x4c),1)) .. (EN[7]("RVVsebXctfszDVtRcq",(0x4c),1)) .. (EN[7]("RYeYVbXDWAzzDWtVAA",(0x4c),1))),((EN[7]("YYqGebYe",(0x2c),6)) .. (EN[7]("YRqqeYeX",(0x2c),6)) .. (EN[7]("qRqAeYYs",(0x2c),6)) .. (EN[7]("qRqDqeYD",(0x2c),6))),((EN[7]("AAWAsbsGscszWbWt",(0x9e),5)) .. (EN[7]("XqsqsfWezRsVsWst",(0x9e),5))),((EN[7]("WXzbtftqzD",(0x31),5))),((EN[7]("ADDDstsqWYDbWsVAYz",(0x1a),1))),((EN[7]("DqWRDGYesXqYsRzVzA",(0xa2),2)) .. (EN[7]("cWWVWcWGsfsRqAzDzs",(0xa2),2))),((EN[7]("RRRRbXcbGXbqbDbeXb",(0xe),2))),((EN[7]("sftYVssRteYc",(0x6b),3))),((EN[7]("bsAbqzGebqRV",(0xd0),2)) .. (EN[7]("GtbsqzGeXeRV",(0xd0),2)) .. (EN[7]("zfcbDVDXDYsf",(0xd0),2)) .. (EN[7]("AfAqqscWcWzY",(0xd0),2)) .. (EN[7]("ARfVqRfsXzRV",(0xd0),2))),((EN[7]("YqqqbtRXfXXs",(0x42),6))),((EN[7]("XtWtstDRtVDeWzXGcYzYfebVeDbWGqft",(0x79),1)) .. (EN[7]("zstfDbtszcsbXbXqtRDeRfVqfcbcqGeW",(0x79),1)) .. (EN[7]("sYADtXsecqcWAeRWbVGeXqcADqcR",(0x79),1))),((EN[7]("VfVzfVVcVzGW",(0x74),6))),((EN[7]("btfbeYcXsbWDVszVAzsRbsqYfAzG",(0x77),3))),((EN[7]("RYfsVXGfbRYs",(0xf5),2))),((EN[7]("eVezeDeWYR",(0xcd),5)) .. (EN[7]("VsqDbWDWzY",(0xcd),5)) .. (EN[7]("sVDcWWtGDY",(0xcd),5)) .. (EN[7]("tGtb",(0xcd),5))),((EN[7]("zVReRVtVfVRV",(0xc2),4))),((EN[7]("GfRDbcbfRYXXXstWqc",(0xbb),1)) .. (EN[7]("AVXAtcDGAqYYbsbR",(0xbb),1))),((EN[7]("YbqeqXeVReeRGV",(0x44),2))),((EN[7]("eGecRRfqfDGfeD",(0xfe),6))),((EN[7]("RsfbGfGzbARz",(0xeb),6))),((EN[7]("WVWqWeWDstscsXVs",(0xa3),2)) .. (EN[7]("DVDXsYzXWWsAstVe",(0xa3),2))),((EN[7]("YbzAzctzVVVAYfVXVb",(0x54),4))),((EN[7]("VDzRzWtYtsVRtAVqVR",(0x4a),4))),((EN[7]("DtXAcVcfDYDAcW",(0xfe),4))),((EN[7]("GcGcbYbA",(0x6d),5)) .. (EN[7]("RWbVbfbs",(0x6d),5)) .. (EN[7]("bVbVbeGs",(0x6d),5)) .. (EN[7]("bqbzGzGs",(0x6d),5))),((EN[7]("bWbRAzARDcXGXWcecsDRWGzW",(0xca),2))),((EN[7]("qqqGqGRzRA",(0x91),1))),((EN[7]("sctVYfVc",(0x60),1)) .. (EN[7]("tWzcYYVt",(0x60),1)) .. (EN[7]("WVzcYbYt",(0x60),1)) .. (EN[7]("WqzRVcYt",(0x60),1))),((EN[7]("GXbRbzAeAbDVAzXccWctDcDqWqWGzt",(0xb9),2))),((EN[7]("WAzVsWzezbYX",(0x9b),2))),((EN[7]("VsDbDYqDVRqs",(0x56),3)) .. (EN[7]("DWcbfYsAYfet",(0x56),3)) .. (EN[7]("zVscRfcW",(0x56),3))),((EN[7]("XYADAtXADYDRczse",(0xd1),2))),((EN[7]("DeAfAtXRXVXq",(0x6),5))),((EN[7]("etcRtARtsV",(0x1b),3))),((EN[7]("tXeYbXXYRXXYbAXe",(0xe8),3)) .. (EN[7]("tAAVXXbqYADYsXeq",(0xe8),3))),((EN[7]("RXbzXVAcAWDfcqWcWAtRzfzfYVVVYb",(0xd9),1))),((EN[7]("bfRsfcGD",(0xb9),4)) .. (EN[7]("RtfefzGA",(0xb9),4)) .. (EN[7]("GDfefAfA",(0xb9),4)) .. (EN[7]("GsGYfffA",(0xb9),4))),((EN[7]("beGsGq",(0xe2),6))),((EN[7]("qqVfVYVVYRVW",(0x61),4))),((EN[7]("VetbfDVtYVbb",(0x66),6))),((EN[7]("eReWscqcYftRqsqtVA",(0xb),2)) .. (EN[7]("eqtsszYsYXtRqtfzVA",(0xb),2)) .. (EN[7]("YbqYszeGYqtVqXqsVA",(0xb),2))),((EN[7]("GcWRWRbcDADs",(0x4f),4))),((EN[7]("XczXzVcX",(0x7c),4)) .. (EN[7]("tbWbcfVb",(0x7c),4)) .. (EN[7]("sVcYsqzq",(0x7c),4)) .. (EN[7]("XDWGVbcA",(0x7c),4)) .. (EN[7]("tzWW",(0x7c),4))),((EN[7]("eAefefRqGf",(0x40),2))),((EN[7]("DfsVtYsYXYAD",(0x96),1))),((EN[7]("cVAsYVRYtGeGfAVDfVGeqYGcGbef",(0xdd),2))),((EN[7]("tRYVDWYAqbsV",(0x42),2))),((EN[7]("cAfXWVqGfsfsYqVYXDVtXf",(0xe4),3)) .. (EN[7]("zstqAYWDGWsfRRqAGXYq",(0xe4),3))),((EN[7]("WDqzqDsDeDqD",(0xad),4))),((EN[7]("zAfqRztXRDecVffRRfYXRX",(0xcc),4)) .. (EN[7]("RVtVqeqsttGReDVcGYfV",(0xcc),4))),((EN[7]("feqVVDGDVDzD",(0x3d),1))),((EN[7]("ssXWcWtRAWbVVWfVbqqDeYYccGct",(0xba),1))),((EN[7]("DzAstDDDctYetRWeeYsqzfRc",(0x93),6))),((EN[7]("eRDVGtfA",(0x63),3))),((EN[7]("DRWeVXYDebRfqstDcYWeztzs",(0x8c),3))),((EN[7]("WctsqXXVeeDe",(0x22),3))),((EN[7]("WWGccAccAe",(0x90),2)) .. (EN[7]("GGccWtbDst",(0x90),2)) .. (EN[7]("AtsVbqzYsz",(0x90),2)) .. (EN[7]("RYqz",(0x90),2))),((EN[7]("fGetYebqVfzDXGzXsGcYDtXq",(0x34),1))),((EN[7]("ezbtqYbYAseXbscqRzbtXcGY",(0xb0),2))),((EN[7]("qfYYYfVW",(0x6d),4))),((EN[7]("eGfcRYqtbXGsfbeDqbfVVAVX",(0x96),5))),((EN[7]("VGqVfRVVYfGseAqsAXfcRRcq",(0x3a),6))),((EN[7]("eDbVGXeGbqfRqWGtGfqRVqeR",(0x10),5))),((EN[7]("XbzDzbcetAVGDezXtqWqtAeY",(0x79),4))),((EN[7]("VVYsfYYRtzbVeAqeAbGGfDcR",(0x3a),6))),((EN[7]("eAfeRVeeRRfAqXRefXqDReVV",(0xf),5))),((EN[7]("YfVYVftW",(0x5d),4))),((EN[7]("ecRGbcfzGebVAGebfqVGRfGDYs",(0xf6),2))),((EN[7]("zsYsGcWcGz",(0xdf),3)) .. (EN[7]("tctAAcWtWc",(0xdf),3)) .. (EN[7]("WtYAeWqAsA",(0xdf),3)) .. (EN[7]("zstsXARAbz",(0xdf),3)) .. (EN[7]("cc",(0xdf),3))),((EN[7]("zesetbzcYXRtqfqVqG",(0x42),1))),((EN[7]("GqbzqcAGXfez",(0xd4),2))),((EN[7]("DAzbqAWceXeGzYeARGtbqWfWVXRGRAqY",(0xf2),2)) .. (EN[7]("eVeWbVfRfXGGbWqsRAtWeDGYYeRXRs",(0xf2),2))),((EN[7]("ctbzzWcWcVVRsVzDYzzctVec",(0xa2),6))),((EN[7]("eYqWeRqR",(0x1f),6))),((EN[7]("RVcGAAfqDqXXGYXVXGGWscDt",(0x24),4))),((EN[7]("WRXsXAYzGRbz",(0xd0),1))),((EN[7]("YXezzcqWfGtW",(0x14),2)) .. (EN[7]("qYRAzGYWqqtt",(0x14),2)) .. (EN[7]("YqeAzcqRqGtt",(0x14),2)) .. (EN[7]("qzRXts",(0x14),2))),((EN[7]("sGeWYzzARAqttGRseVVqffGtYYGsfe",(0xba),4))),((EN[7]("AVbRsAAWAstR",(0xe9),6))),((EN[7]("bRscDWAGzG",(0x58),4)) .. (EN[7]("DRbDsqDfAb",(0x58),4)) .. (EN[7]("WYsDbssXDt",(0x58),4)) .. (EN[7]("bbccDRAGzV",(0x58),4)) .. (EN[7]("csbcsqWe",(0x58),4))),((EN[7]("GGRscAbefzWqXVbGzV",(0xff),6)) .. (EN[7]("eYRWcbbRfsWRGWAczY",(0xff),6))),((EN[7]("qWeAeWqe",(0xce),5))),((EN[7]("YfYqfsYW",(0x6d),3)) .. (EN[7]("VqsGctec",(0x6d),3)) .. (EN[7]("qeVYDDtX",(0x6d),3)) .. (EN[7]("efceVWVW",(0x6d),3)) .. (EN[7]("ezbA",(0x6d),3))),((EN[7]("AVzDtVDAsVWA",(0x4b),5))),((EN[7]("RzYzqGXctAWsDzstAAsADtXYzeGt",(0x4c),1)) .. (EN[7]("YbbzqqWzXbsqzcczczXzWeAecq",(0x4c),1))),((EN[7]("zqAVczzRbRfeYzGYRR",(0x79),5)) .. (EN[7]("zeXWAqGeXYAAADYebW",(0x79),5)) .. (EN[7]("AezVXzAfYbGXRX",(0x79),5))),((EN[7]("VWVVGRYAYXAV",(0x5d),6))),((EN[7]("WcGVGXGzGcXbDfVWzqWXqRztscezVWtqfW",(0x83),6)) .. (EN[7]("AWAYssczXAtGWWscYYzGsVeVsRteRXtRVq",(0x83),6))),((EN[7]("GeRzDqAVGGsV",(0xf),6)) .. (EN[7]("RYftDGAWbeWz",(0xf),6)) .. (EN[7]("GWbqDRbeAsWs",(0xf),6))),((EN[7]("AYbfsXAsAztf",(0xe8),6))),((EN[7]("bXDXGeAYsAczXftVDDcGVcsADzqA",(0xb7),6)) .. (EN[7]("bWbYWsXzAAzGDWWcVYsGsWYzss",(0xb7),6))),((EN[7]("feAVcYfsWDWtbYcqst",(0x33),4)) .. (EN[7]("fYXVcVGqXecebVXDsW",(0x33),4))),((EN[7]("qfReetRVVVqeXGzssGDWtqcz",(0x25),1))),((EN[7]("cYAfDfDq",(0x5),1))),((EN[7]("fYRGcqbefsDD",(0x21),6)) .. (EN[7]("fARDcYfVfVDz",(0x21),6)) .. (EN[7]("eXGDXtbbGWDt",(0x21),6))),((EN[7]("eDRfeYRsYfeAGszAsXDXzXse",(0x20),1))),((EN[7]("ecqWeAeA",(0x50),5))),((EN[7]("XAXctbctzVYe",(0xca),6))),((EN[7]("GWbqGcGc",(0x79),5))),((EN[7]("GAzDsRDztRsVscDXcczfbAbs",(0x71),1))),((EN[7]("XGctWYezRbVX",(0x98),3))),((EN[7]("WqAVDGWXXbcXtYXq",(0x69),5)) .. (EN[7]("cbWVDVDztDDfXRte",(0x69),5)) .. (EN[7]("cqDbWDXsXqRXbXbq",(0x69),5)) .. (EN[7]("RtGfRDfftDcWcctV",(0x69),5)) .. (EN[7]("XcXGWeXcDR",(0x69),5)))}
EN[9]=function(_Rbt,ij,...)
local _p1={}
local g30=0
local RrU={...}
local CA=1
while CA<=#_Rbt do
local ja=_Rbt[CA]
if ja==11 then CA=CA+1 g30=g30+1 _p1[g30]=ij[_Rbt[CA]]
elseif ja==16 then CA=CA+1 g30=g30+1 _p1[g30]=RrU[_Rbt[CA]]
elseif ja==17 then g30=g30-1 _p1[g30]=_p1[g30]+_p1[g30+1]
elseif ja==15 then g30=g30-1 _p1[g30]=_p1[g30]-_p1[g30+1]
elseif ja==5 then g30=g30-1 _p1[g30]=_p1[g30]*_p1[g30+1]
elseif ja==8 then g30=g30-1 _p1[g30]=_p1[g30]/_p1[g30+1]
elseif ja==18 then g30=g30-1 _p1[g30]=_p1[g30]%_p1[g30+1]
elseif ja==3 then g30=g30-1 _p1[g30]=_p1[g30]//_p1[g30+1]
elseif ja==19 then g30=g30-1 _p1[g30]=_p1[g30]^_p1[g30+1]
elseif ja==1 then g30=g30-1 _p1[g30]=_p1[g30].._p1[g30+1]
elseif ja==9 then g30=g30-1 _p1[g30]=_p1[g30]==_p1[g30+1]
elseif ja==12 then g30=g30-1 _p1[g30]=_p1[g30]~=_p1[g30+1]
elseif ja==6 then g30=g30-1 _p1[g30]=_p1[g30]<_p1[g30+1]
elseif ja==2 then g30=g30-1 _p1[g30]=_p1[g30]<=_p1[g30+1]
elseif ja==13 then g30=g30-1 _p1[g30]=_p1[g30]>_p1[g30+1]
elseif ja==10 then g30=g30-1 _p1[g30]=_p1[g30]>=_p1[g30+1]
elseif ja==7 then _p1[g30]=-_p1[g30]
elseif ja==14 then _p1[g30]=not _p1[g30]
elseif ja==4 then _p1[g30]=#_p1[g30]
end
CA=CA+1
end
return _p1[g30]
end
do
local ok3,b=pcall(function() return EN[1]("A",1)==65 and EN[2](66)=="B" and EN[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xca20) end
end
EN[10]={"8fa4dc527f7d11165957085","a98ff897f14f","dbaa1fa7250bcf7","93f3981c5f9d2c3"}
if EN[6](EN[10][1])~=2857953913 or EN[6](EN[10][2])~=1348890979 or EN[6](EN[10][3])~=2775775930 or EN[6](EN[10][4])~=2674333262 then error(0xb005) end
EN[11]=loadstring or load
local _jBODG=(EN[11])(game:HttpGet((EN[8][1])))()
if EN[6](EN[10][1])~=2857953913 then error(0xf30e) end
local SHEG=_jBODG:CreateWindow({
Title=(EN[8][2]),
Icon=(EN[8][3]),
Author=(EN[8][4]),
Folder=(EN[8][5]),
Background=(EN[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x4f*0x2+0x1a6),(0x2788-0x25bc)),
Transparency=(0.0+0x0),
Theme=(EN[8][7]),
SideBarWidth=(0x1d*0x6+0x1a),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local cx5Hg=SHEG.UIElements.Main
if cx5Hg then
local _ao8=Instance.new((EN[8][8]))
if EN[6](EN[10][2])~=1348890979 then error(0xa639) end
_ao8.Name=(EN[8][9])
_ao8.Thickness=(1.5*1.0)
_ao8.Color=Color3.fromRGB((0x19*0x2+0xa),(0xd*0xb+0x7),(0x37*0x2+0x91))
if EN[6](EN[10][3])~=2775775930 then error(0x1edd) end
_ao8.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if EN[6](EN[10][4])~=2674333262 then error(0x93f8) end
local lkL9m=Instance.new((EN[8][10]))
lkL9m.Name=(EN[8][11])
lkL9m.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x211-0x149),(0x3dd-0x2f2),(0x25da-0x24db))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0xe10-0xd98),(0x2c8-0x20a),(0x58*0x2+0x4f))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x1f0-0x1c8),((130+0x11b)-0x11b),(0x4a*0x2+0x6b))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0xc8-0xb4),((70+0x311)-0x311),(0x12c0-0x11f8))),
ColorSequenceKeypoint.new((0x12-0x11),Color3.fromRGB(((8+0x139)-0x139),((20+0x259)-0x259),(0x27*0x1+0x15)))
})
lkL9m.Enabled=((not(0x1==0x0)))
if(((181*2575+1)%12)==0x6)then end
lkL9m.Offset=Vector2.new((0x380-0x380),((0+0x28b)-0x28b))
if(((1969*3831+3)%70)>=0x46)then end
_ao8.Parent=cx5Hg
lkL9m.Parent=_ao8
task.spawn(function()
local jUua=(0xd*0x3+0x1)
while cx5Hg and cx5Hg.Parent do
task.wait((0.01+0x0))
lkL9m.Rotation=(lkL9m.Rotation+jUua*(0.1+0x0))%((360+0x1cc)-0x1cc)
end
end)
end
SHEG:EditOpenButton({
Title=(EN[8][12]),
Icon="",
CornerRadius=UDim.new((0x356-0x356),(0x20c-0x1fc)),
StrokeThickness=(0x3e-0x3c),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x37c-0x37c),Color3.fromRGB((0x3a*0x2+0x54),(0x1b7-0xcc),(0x16e9-0x15ea))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x27*0x2+0xc),(0x248-0x19e),(0x2*0x7f+0x1))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x2ee-0x2d0),((110+0x1d4)-0x1d4),(0x7e*0x2+0x3))),
ColorSequenceKeypoint.new(((1+0x1dc)-0x1dc),Color3.fromRGB((0x25b-0x251),(0x4d-0x2f),(0x2d0-0x280)))
}),
Draggable=((not(0x1==0x0))),
})
if(((3752*1184+1)%48)==0x16)then end
SHEG:Tag({
Title=(EN[8][13]),
Color=Color3.fromHex((EN[8][14]))
})
SHEG:Tag({
Title=(EN[8][15]),
Color=Color3.fromHex((EN[8][16]))
})
SHEG:Tag({
Title=(EN[8][17])..os.date((EN[8][18])),
Color=Color3.fromHex((EN[8][19]))
})
if EN[6](EN[10][1])~=2857953913 then error(0x335a) end
local _Irx=SHEG:Tab({Title=(EN[8][20]),Icon=(EN[8][21])})
_Irx:Keybind({
Title=(EN[8][22]),
Desc=(EN[8][23]),
Value=(EN[8][24]),
Callback=function(ltY)
SHEG:Toggle()
end,
})
local PFIkH=game:GetService((EN[8][25]))
if(((1591*1064+2)%94)==0x2c)then end
local sxv=game:GetService((EN[8][26]))
if EN[6](EN[10][2])~=1348890979 then error(0x6ddc) end
local sgk=game:GetService((EN[8][27]))
local _MvV7=game:GetService((EN[8][28]))
local _Hht=PFIkH.LocalPlayer
if EN[6](EN[10][3])~=2775775930 then error(0xf32f) end
local _S4Net={
autobuild=((2<1)),
autocollect=((0x0==0x1)),
autocollectcrate=((2<1)),
autocollectdollar=(((0x1-0x1)==0x2)),
autocollectchest=((not(0x0==0x0)))
}
if(((218*2813+5)%97)>=0x61)then end
local _orxk=((2<1))
if(((1308*783+3)%55)==0x2f)then end
local Ced=(0x7*0xe+0x2)
if(((552*1594+3)%78)==0x37)then end
local Tk1gU=nil
if(((639*415+3)%25)>=0x19)then end
local _bQUf=(0x1c3-0x1c3)
local _DgK38=((0x0==0x1))
if EN[6](EN[10][4])~=2674333262 then error(0xa1fb) end
local n6Cr=nil
if EN[6](EN[10][1])~=2857953913 then error(0x7e36) end
local _Om5xs=(((0x1-0x1)==0x2))
if(((3368*3676+2)%57)>=0x39)then end
local _ODV3=nil
local _M9w65=(0x65-0x55)
if EN[6](EN[10][2])~=1348890979 then error(0xc44a) end
local nOTew=nil
local lM94R=((2<1))
local _l9aIh=nil
local _Wtmrh=(0x199-0x199)
local _MmW=(0x235-0x235)
local tpt=((3+0x343)-0x343)
local _x1Xo=(((1+1)==0x1))
local t7Jr=(((0x1-0x1)==0x2))
if(((495*356+4)%68)>=0x44)then end
local _qPI=(EN[8][29])
if(((741*1689+6)%84)==0x52)then end
local miu=(0.75+0x1-0x1)
if(((3486*2952+4)%59)>=0x3b)then end
local CS8o=nil
if EN[6](EN[10][3])~=2775775930 then error(0x2a6c) end
local PsjJK={
[(EN[8][30])]=(EN[8][31]),
[(EN[8][32])]=(EN[8][33])
}
local T25a7=(EN[8][34])
local SzcB={(EN[8][35])}
local m95V=SzcB[(0x89-0x88)]
if(((3654*3454+3)%51)>=0x33)then end
local function _BpGD()
if EN[6](EN[10][4])~=2674333262 then error(0x5371) end
if not m95V then
_jBODG:Notify({
Title=(EN[8][36]),
Content=(EN[8][37]),
Duration=(0xce-0xcc)
})
if EN[6](EN[10][1])~=2857953913 then error(0x68c5) end
return(((1+1)==0x1))
end
if game.PlaceId~=((10253248401+0x36b)-0x36b)then
_jBODG:Notify({
Title=(EN[8][38]),
Content=(EN[8][39]),
Duration=(0x1e8-0x1e5)
})
return((not(0x0==0x0)))
end
if(((2935*320+4)%90)>=0x5a)then end
local r67Se=_MvV7:FindFirstChild((EN[8][40]))
if not r67Se then
_jBODG:Notify({
Title=(EN[8][41]),
Content=(EN[8][42]),
Duration=((3+0x75)-0x75)
})
return(((1+1)==0x1))
end
local _lMK,_srkvy=pcall(function()
r67Se:FireServer((EN[8][43]),m95V)
end)
if EN[6](EN[10][2])~=1348890979 then error(0x5b9e) end
if _lMK then
_jBODG:Notify({
Title=(EN[8][44]),
Content=(EN[9])({11,1,16,1,1},{(EN[8][45])},m95V),
Duration=(0x26c-0x269)
})
_x1Xo=((not(0x1==0x0)))
if(((275*1304+6)%91)>=0x5b)then end
return((not(0x1==0x0)))
else
_jBODG:Notify({
Title=(EN[8][46]),
Content=(EN[8][47])..tostring(_srkvy),
Duration=(0x2*0x1+0x1)
})
if(((2862*2836+5)%30)==0xb)then end
_x1Xo=(((0x1-0x1)==0x2))
if(((3093*2951+4)%74)>=0x4a)then end
return((0x0==0x1))
end
end
if(((1394*1808+6)%84)==0x4a)then end
local function _cm8P(o8w)
if EN[6](EN[10][3])~=2775775930 then error(0x65d0) end
Ced=tonumber(o8w)or(0x25*0x2+0x1a)
end
local function _jdOl(NPX7X)
if(((2061*1155+6)%45)>=0x2d)then end
if _orxk and not NPX7X then return end
_orxk=(((0x1+0x0)==0x1))
local Gvf=PFIkH.LocalPlayer
if EN[6](EN[10][4])~=2674333262 then error(0x9166) end
if not Gvf or not Gvf.Character then return end
if EN[6](EN[10][1])~=2857953913 then error(0xeb2a) end
local _sCHD=Gvf.Character:FindFirstChild((EN[8][48]))
if _sCHD then
_sCHD.AutoRotate=((not(0x0==0x0)))
end
if(((1803*1379+4)%53)==0x15)then end
if Tk1gU then
Tk1gU:Disconnect()
Tk1gU=nil
end
if EN[6](EN[10][2])~=1348890979 then error(0x5d60) end
_bQUf=(0x5d-0x5d)
if(((1678*2104+4)%90)==0x0)then end
Tk1gU=sxv.RenderStepped:Connect(function(_NFOu)
if not _orxk then return end
local _Ygi=_Hht.Character
if not _Ygi then return end
local nYq=_Ygi:FindFirstChild((EN[8][49]))
if not nYq then return end
local k0fd=_Ygi:FindFirstChild((EN[8][50]))
if k0fd and k0fd:GetState()==Enum.HumanoidStateType.Physics then
if Tk1gU then
Tk1gU:Disconnect()
Tk1gU=nil
end
_orxk=((not(0x0==0x0)))
if k0fd then
k0fd.AutoRotate=(((0x1+0x0)==0x1))
end
_jBODG:Notify({
Title=(EN[8][51]),
Content=(EN[8][52]),
Duration=(0x1e-0x1c)
})
return
end
local hA7=(EN[9])({16,1,16,2,5},{},Ced,_NFOu)
_bQUf=(EN[9])({16,1,16,2,17,11,1,18},{(0x1ea-0x82)},_bQUf,hA7)
local yrxx,_fyh=pcall(function()
local WwlsF=nYq.CFrame
local _Z4S4=WwlsF.Position
nYq.CFrame=CFrame.new(
_Z4S4.X,
_Z4S4.Y,
_Z4S4.Z
)*CFrame.Angles((0x289-0x289),math.rad(_bQUf),(0xd7-0xd7))
end)
if not yrxx then
if Tk1gU then
Tk1gU:Disconnect()
Tk1gU=nil
end
_orxk=((0x0==0x1))
if k0fd then
k0fd.AutoRotate=((0x0==0x0))
end
end
end)
_jBODG:Notify({
Title=(EN[8][53]),
Content=(EN[8][54]),
Duration=(0x25f-0x25d)
})
end
local function RmQx()
if not _orxk then return end
if(((1889*1155+6)%82)==0x15)then end
_orxk=((2<1))
if(((3449*1386+6)%38)>=0x26)then end
if Tk1gU then
Tk1gU:Disconnect()
if(((3518*1610+5)%91)==0x56)then end
Tk1gU=nil
end
local _mfx=PFIkH.LocalPlayer
if not _mfx or not _mfx.Character then return end
local iyp=_mfx.Character:FindFirstChild((EN[8][55]))
if iyp then
iyp.AutoRotate=((1<2))
end
_jBODG:Notify({
Title=(EN[8][56]),
Content=(EN[8][57]),
Duration=(0x2*0x1+0x0)
})
end
if(((3447*3888+3)%32)>=0x20)then end
local gGZqK={}
local function w3vS(R1Kv)
_DgK38=R1Kv
if(((3514*2193+6)%32)==0x19)then end
if n6Cr then
n6Cr:Disconnect()
if(((1508*1839+4)%79)==0x24)then end
n6Cr=nil
end
if(((3655*2084+6)%47)>=0x2f)then end
local DAFA=PFIkH.LocalPlayer
if(((2918*1218+5)%42)>=0x2a)then end
if R1Kv then
n6Cr=sxv.Stepped:Connect(function()
if not _DgK38 then return end
if not DAFA or not DAFA.Character then return end
for _RrQ,_mcAq in pairs(DAFA.Character:GetDescendants())do
if _mcAq:IsA((EN[8][58]))then
if gGZqK[_mcAq]==nil then gGZqK[_mcAq]=_mcAq.CanCollide end
_mcAq.CanCollide=(((0x1-0x1)==0x2))
end
end
end)
if DAFA and DAFA.Character then
for T0brT,_HyTo in pairs(DAFA.Character:GetDescendants())do
if _HyTo:IsA((EN[8][59]))then
if gGZqK[_HyTo]==nil then gGZqK[_HyTo]=_HyTo.CanCollide end
_HyTo.CanCollide=(((1+1)==0x1))
end
end
end
else
if EN[6](EN[10][3])~=2775775930 then error(0xc3f2) end
for _wZV0H,LN7ex in pairs(gGZqK)do
if _wZV0H.Parent then _wZV0H.CanCollide=LN7ex end
end
gGZqK={}
end
end
local function Zjo6(_uWrnR)
if EN[6](EN[10][4])~=2674333262 then error(0x710f) end
_Om5xs=_uWrnR
if(((2322*2001+2)%89)>=0x59)then end
if _ODV3 then
_ODV3:Disconnect()
if(((3739*3532+3)%12)>=0xc)then end
_ODV3=nil
end
if EN[6](EN[10][1])~=2857953913 then error(0x48ff) end
if _uWrnR then
_ODV3=sgk.JumpRequest:Connect(function()
if not _Om5xs then return end
local dQpp=PFIkH.LocalPlayer
if not dQpp or not dQpp.Character then return end
local m6Mj=dQpp.Character:FindFirstChild((EN[8][60]))
if not m6Mj then return end
m6Mj:ChangeState(Enum.HumanoidStateType.Jumping)
end)
end
end
local function UMVP5(_aciV3)
if(((3379*184+4)%47)==0x2d)then end
_M9w65=tonumber(_aciV3)or(0x2*0x2+0xc)
if nOTew then
nOTew:Disconnect()
if(((3656*934+4)%52)==0x6)then end
nOTew=nil
end
nOTew=sxv.Heartbeat:Connect(function()
local rMvG9=PFIkH.LocalPlayer
if not rMvG9 or not rMvG9.Character then return end
local _jv7l=rMvG9.Character:FindFirstChild((EN[8][61]))
if _jv7l then
_jv7l.WalkSpeed=_M9w65
end
end)
if(((2995*835+5)%12)==0xa)then end
local QQkA=PFIkH.LocalPlayer
if QQkA and QQkA.Character then
local _TW9=QQkA.Character:FindFirstChild((EN[8][62]))
if(((3422*3249+5)%18)==0x1)then end
if _TW9 then
_TW9.WalkSpeed=_M9w65
end
end
end
local function NRvl()
if _l9aIh then
_l9aIh:Disconnect()
if(((3671*1884+4)%23)>=0x17)then end
_l9aIh=nil
end
local fXnHO=((150+0x21)-0x21)
local izrJ=(0.15*1.0)
if(((1530*1974+1)%72)>=0x48)then end
local function _UEl5i()
local VQQx=_MvV7:FindFirstChild((EN[8][63]))
if VQQx then
return VQQx:FindFirstChild((EN[8][64]))
end
return nil
end
local TdqN=(0x0-0x0)
if(((2844*1501+1)%34)==0x6)then end
_l9aIh=sxv.Heartbeat:Connect(function()
if not lM94R then return end
local zHk=tick()
if zHk-TdqN<izrJ then return end
local _QOP7=_UEl5i()
if not _QOP7 then
if zHk-_Wtmrh>(0x12*0x3+0x6)then
_jBODG:Notify({
Title=(EN[8][65]),
Content=(EN[8][66]),
Duration=(0xf7-0xf4)
})
_Wtmrh=zHk
end
return
end
local ZVK4=PFIkH.LocalPlayer
if not ZVK4 or not ZVK4.Character then return end
local pZ6fD=ZVK4.Character:FindFirstChild((EN[8][67]))
if not pZ6fD then return end
local _xzHAj=nil
local qLUW=fXnHO
local DQF=nil
for _dHFg,suk in pairs(PFIkH:GetPlayers())do
if suk~=ZVK4 then
local EsTv=suk.Character
if EsTv then
local xyzwd=EsTv:FindFirstChild((EN[8][68]))
if xyzwd then
local _TUXw=(xyzwd.Position-pZ6fD.Position).Magnitude
if _TUXw<fXnHO and _TUXw<qLUW then
_xzHAj=suk
qLUW=_TUXw
DQF=xyzwd.Position
end
end
end
end
end
if _xzHAj and DQF then
local _RbG=workspace.CurrentCamera
if _RbG then
local jN4LV={
(EN[8][69]),
(EN[8][70]),
{
Mouse=DQF,
Camera=_RbG.CFrame
}
}
local cn9K,zn96=pcall(function()
_QOP7:FireServer(unpack(jN4LV))
end)
TdqN=zHk
if cn9K then
_MmW=(0x0-0x0)
_x1Xo=((0x0==0x0))
else
_MmW=(EN[9])({16,1,11,1,17},{((1+0x9f)-0x9f)},_MmW)
local jElX8=tostring(zn96)
if string.find(jElX8,(EN[8][71]))or string.find(jElX8,(EN[8][72]))then
if zHk-_Wtmrh>(0x5*0x2+0x14)then
_jBODG:Notify({
Title=(EN[8][73]),
Content=(EN[8][74]),
Duration=(0x344-0x341)
})
_Wtmrh=zHk
_x1Xo=(((1+1)==0x1))
if _MmW>=tpt then
_jBODG:Notify({
Title=(EN[8][75]),
Content=(EN[8][76]),
Duration=(0x100-0xfd)
})
lM94R=(((0x1-0x1)==0x2))
if _l9aIh then
_l9aIh:Disconnect()
_l9aIh=nil
end
end
end
else
_jBODG:Notify({
Title=(EN[8][77]),
Content=(EN[9])({11,1,16,1,1},{(EN[8][78])},jElX8),
Duration=((3+0x20a)-0x20a)
})
end
end
end
end
end)
if(((2168*3249+6)%51)==0x26)then end
_jBODG:Notify({
Title=(EN[8][79]),
Content=(EN[8][80]),
Duration=(0x166-0x164)
})
end
local function feSjK()
lM94R=(((0x1-0x1)==0x2))
if EN[6](EN[10][2])~=1348890979 then error(0x27f2) end
if _l9aIh then
_l9aIh:Disconnect()
_l9aIh=nil
end
if EN[6](EN[10][3])~=2775775930 then error(0xac47) end
_jBODG:Notify({
Title=(EN[8][81]),
Content=(EN[8][82]),
Duration=(0x2*0x1+0x0)
})
end
local function fYb8(fS9)
lM94R=fS9
if fS9 then
NRvl()
else
if EN[6](EN[10][4])~=2674333262 then error(0x3870) end
feSjK()
end
end
if(((3797*1555+2)%21)==0x0)then end
local function mh85b()
while _S4Net.autobuild and task.wait((0.1+0x1-0x1))do
local MUJ8=workspace:FindFirstChild((EN[8][83]))
if(((886*1117+6)%29)>=0x1d)then end
if MUJ8 then
for tzbCj,ACUZB in next,MUJ8:GetChildren()do
if ACUZB.Name==game.Players.LocalPlayer.Name then
local qvz=ACUZB:FindFirstChild((EN[8][84]))
if EN[6](EN[10][1])~=2857953913 then error(0xe1d2) end
if qvz then
for KkFB,Bpmq in next,qvz:GetChildren()do
local bPBqS=Bpmq:FindFirstChild((EN[8][85]))
if EN[6](EN[10][2])~=1348890979 then error(0xc22c) end
if bPBqS and bPBqS.Color==Color3.fromRGB((0x0-0x0),(0xb*0xb+0x6),(0xfb-0xfb))then
local _xQNUR=game.Players.LocalPlayer.Character
if _xQNUR and _xQNUR:FindFirstChild((EN[8][86]))then
_xQNUR.HumanoidRootPart.CFrame=bPBqS:GetPivot()
end
end
end
end
end
end
end
end
end
local function pSN()
while _S4Net.autocollect and task.wait((0x2c4-0x2bf))do
for A5K,mhd in next,workspace.Tycoons:GetChildren()do
if mhd.Name==game.Players.LocalPlayer.Name then
local _Rlf2Y=game.Players.LocalPlayer.Character
local zOQ=mhd:FindFirstChild((EN[8][87]))and mhd.Auxiliary:FindFirstChild((EN[8][88]))and mhd.Auxiliary.Collector:FindFirstChild((EN[8][89]))
if _Rlf2Y and _Rlf2Y:FindFirstChild((EN[8][90]))and zOQ then
_Rlf2Y.HumanoidRootPart.CFrame=zOQ:GetPivot()
end
end
end
end
end
if EN[6](EN[10][3])~=2775775930 then error(0x29d9) end
local function PPyD()
if(((3999*2391+4)%35)==0x20)then end
while _S4Net.autocollectcrate and task.wait()do
for _wsG,k5d in next,workspace:GetChildren()do
if k5d.Name==(EN[8][91])then
local wRW=k5d:FindFirstChild((EN[8][92]))
if EN[6](EN[10][4])~=2674333262 then error(0x2f36) end
local _eV2y=game.Players.LocalPlayer.Character
if EN[6](EN[10][1])~=2857953913 then error(0x8308) end
if wRW and _eV2y and _eV2y:FindFirstChild((EN[8][93]))then
_eV2y.HumanoidRootPart.CFrame=wRW:GetPivot()
local Jjqg=wRW:FindFirstChild((EN[8][94]))
if Jjqg then fireproximityprompt(Jjqg)end
end
end
end
end
end
if EN[6](EN[10][2])~=1348890979 then error(0x9b24) end
local function aCzCd()
if(((3452*698+4)%76)==0x26)then end
while _S4Net.autocollectdollar and task.wait()do
for _VmhC,_G3F in next,workspace:GetChildren()do
if _G3F.Name==(EN[8][95])then
local _cA3fS=game.Players.LocalPlayer.Character
if _cA3fS and _cA3fS:FindFirstChild((EN[8][96]))then
_cA3fS.HumanoidRootPart.CFrame=_G3F.CFrame
end
end
end
end
end
if(((141*1970+1)%22)==0xb)then end
local function _HFAc()
while _S4Net.autocollectchest and task.wait()do
if workspace:FindFirstChild((EN[8][97]))and workspace.Treasure:FindFirstChild((EN[8][98]))then
for GOVFL,j2I in pairs(workspace.Treasure.Chests:GetChildren())do
if j2I.Name==(EN[8][99])then
local _K2xTX=game.Players.LocalPlayer.Character
if EN[6](EN[10][3])~=2775775930 then error(0x7559) end
if _K2xTX and _K2xTX:FindFirstChild((EN[8][100]))then
_K2xTX.HumanoidRootPart.CFrame=j2I:GetPivot()
if(((757*2434+1)%38)==0xf)then end
if j2I:FindFirstChild((EN[8][101]))then
fireproximityprompt(j2I.ProximityPrompt)
end
end
end
end
end
end
end
local function _hMXGG()
if EN[6](EN[10][4])~=2674333262 then error(0xb0bb) end
local gUtOU=game.Players.LocalPlayer.Character
if(((1969*2520+2)%64)==0x3)then end
if gUtOU and gUtOU:FindFirstChild((EN[8][102]))then
local _i3v8C=gUtOU.HumanoidRootPart.CFrame
task.wait((0.5+0x0))
if(((3863*594+6)%83)==0x36)then end
if workspace:FindFirstChild((EN[8][103]))and workspace.Map:FindFirstChild((EN[8][104]))then
gUtOU.HumanoidRootPart.CFrame=workspace.Map.Center:GetPivot()
if EN[6](EN[10][1])~=2857953913 then error(0xa7d6) end
task.wait((0.3+0x0))
gUtOU.HumanoidRootPart.CFrame=_i3v8C
if(((2684*3491+3)%75)==0xb)then end
_jBODG:Notify({
Title=(EN[8][105]),
Content=(EN[8][106]),
Duration=((2+0xd9)-0xd9)
})
else
_jBODG:Notify({
Title=(EN[8][107]),
Content=(EN[8][108]),
Duration=((2+0xb7)-0xb7)
})
end
end
end
if(((3147*1843+4)%82)==0xa)then end
local function Kvoi()
if CS8o then
CS8o:Stop()
CS8o:Destroy()
if(((1976*2753+6)%68)==0x29)then end
CS8o=nil
end
if(((2927*2099+5)%21)>=0x15)then end
if not t7Jr then return end
if EN[6](EN[10][2])~=1348890979 then error(0x6e2d) end
CS8o=Instance.new((EN[8][109]))
if EN[6](EN[10][3])~=2775775930 then error(0xdec3) end
CS8o.SoundId=_qPI
CS8o.Volume=math.clamp(miu,(0xd6-0xd6),(0xdd-0xdc))
if EN[6](EN[10][4])~=2674333262 then error(0xa6a7) end
CS8o.Looped=(((2-1)==0x1))
if(((2898*1574+1)%42)>=0x2a)then end
CS8o.Parent=workspace
CS8o:Play()
_jBODG:Notify({
Title=(EN[8][110]),
Content=(EN[9])({11,1,16,1,1},{(EN[8][111])},T25a7),
Duration=(0x27b-0x279)
})
end
local function _z9eW()
if EN[6](EN[10][1])~=2857953913 then error(0x7a4e) end
if CS8o then
CS8o:Stop()
if EN[6](EN[10][2])~=1348890979 then error(0xf46d) end
CS8o:Destroy()
if EN[6](EN[10][3])~=2775775930 then error(0xf582) end
CS8o=nil
end
end
local function _WEfR(Rbocb)
t7Jr=Rbocb
if(((76*1667+5)%92)>=0x5c)then end
if Rbocb then
Kvoi()
if(((412*2907+2)%79)==0x3f)then end
_jBODG:Notify({
Title=(EN[8][112]),
Content=(EN[8][113]),
Duration=(0x34-0x32)
})
else
if EN[6](EN[10][4])~=2674333262 then error(0xe9b7) end
_z9eW()
_jBODG:Notify({
Title=(EN[8][114]),
Content=(EN[8][115]),
Duration=((2+0x264)-0x264)
})
end
end
if EN[6](EN[10][1])~=2857953913 then error(0xab72) end
local function _kF7a(dW4p)
if PsjJK[dW4p]then
T25a7=dW4p
if(((2061*2520+5)%15)>=0xf)then end
_qPI=PsjJK[dW4p]
if(((734*2252+6)%72)==0x39)then end
if t7Jr then
_z9eW()
task.wait((0.1+0x0))
if(((2617*1754+5)%31)>=0x1f)then end
Kvoi()
end
if(((2119*3241+2)%39)>=0x27)then end
_jBODG:Notify({
Title=(EN[8][116]),
Content=(EN[9])({11,1,16,1,1},{(EN[8][117])},dW4p),
Duration=(0x239-0x237)
})
end
end
if(((2966*313+4)%23)==0x7)then end
local function _iM6c(_dMR)
if(((1284*2415+2)%14)==0x6)then end
miu=math.clamp((tonumber(_dMR)or(0x1770-0x16da))/(0x367-0x29f),(0xa1-0xa1),((1+0x30c)-0x30c))
if CS8o then
CS8o.Volume=miu
end
end
if(((1257*1079+3)%38)==0xd)then end
_Irx:Section({
Title=(EN[8][118]),
TextXAlignment=(EN[8][119])
})
if(((1532*3935+3)%31)==0x1c)then end
_Irx:Dropdown({
Title=(EN[8][120]),
Values=SzcB,
Value=SzcB[(0x19-0x18)],
Callback=function(lKcs)
m95V=lKcs
_jBODG:Notify({
Title=(EN[8][121]),
Content=(EN[9])({11,1,16,1,1},{(EN[8][122])},lKcs),
Duration=((2+0x329)-0x329)
})
end
})
if EN[6](EN[10][2])~=1348890979 then error(0x8ca0) end
_Irx:Button({
Title=(EN[8][123]),
Callback=function()
_BpGD()
end
})
if EN[6](EN[10][3])~=2775775930 then error(0x9087) end
_Irx:Section({
Title=(EN[8][124]),
TextXAlignment=(EN[8][125])
})
if EN[6](EN[10][4])~=2674333262 then error(0xe866) end
_Irx:Slider({
Title=(EN[8][126]),
Value={
Min=(0xfa-0xfa),
Max=(0x123*0x2+0x1a2),
Default=(0x27f-0x21b)
},
Callback=function(_ONLez)
_cm8P(_ONLez)
end
})
if EN[6](EN[10][1])~=2857953913 then error(0x1251) end
_Irx:Toggle({
Title=(EN[8][127]),
Value=(((1+1)==0x1)),
Callback=function(Tena)
if Tena then
_jdOl()
else
RmQx()
end
end
})
_Irx:Toggle({
Title=(EN[8][128]),
Value=(((1+1)==0x1)),
Callback=function(KDlq)
w3vS(KDlq)
end
})
_Irx:Toggle({
Title=(EN[8][129]),
Value=((0x0==0x1)),
Callback=function(QZiN)
Zjo6(QZiN)
end
})
if EN[6](EN[10][2])~=1348890979 then error(0xe8ee) end
_Irx:Slider({
Title=(EN[8][130]),
Value={
Min=(0x2b3-0x2b3),
Max=(0xf4*0x2+0xc),
Default=((16+0xff)-0xff)
},
Callback=function(j89)
UMVP5(j89)
end
})
_Irx:Section({
Title=(EN[8][131]),
TextXAlignment=(EN[8][132])
})
if(((1370*973+1)%27)==0x0)then end
_Irx:Toggle({
Title=(EN[8][133]),
Value=(((1+1)==0x1)),
Callback=function(Welw)
fYb8(Welw)
end
})
_Irx:Button({
Title=(EN[8][134]),
Callback=function()
m95V=(EN[8][135])
if _BpGD()then
fYb8(((0x0==0x0)))
_jBODG:Notify({
Title=(EN[8][136]),
Content=(EN[8][137]),
Duration=(0x4a-0x48)
})
end
end
})
if EN[6](EN[10][3])~=2775775930 then error(0x1967) end
_Irx:Section({
Title=(EN[8][138]),
TextXAlignment=(EN[8][139])
})
if(((3886*3423+4)%81)>=0x51)then end
_Irx:Toggle({
Title=(EN[8][140]),
Value=((not(0x0==0x0))),
Callback=function(b7qP)
_S4Net.autobuild=b7qP
if b7qP then
task.spawn(mh85b)
_jBODG:Notify({
Title=(EN[8][141]),
Content=(EN[8][142]),
Duration=(0x22b-0x229)
})
end
end
})
_Irx:Toggle({
Title=(EN[8][143]),
Value=(((0x1-0x1)==0x2)),
Callback=function(R5D70)
_S4Net.autocollect=R5D70
if R5D70 then
task.spawn(pSN)
_jBODG:Notify({
Title=(EN[8][144]),
Content=(EN[8][145]),
Duration=(0x2*0x1+0x0)
})
end
end
})
_Irx:Section({
Title=(EN[8][146]),
TextXAlignment=(EN[8][147])
})
if(((677*2684+4)%39)==0x1b)then end
_Irx:Toggle({
Title=(EN[8][148]),
Value=((0x0==0x1)),
Callback=function(OVjuR)
_S4Net.autocollectcrate=OVjuR
if OVjuR then
task.spawn(PPyD)
_jBODG:Notify({
Title=(EN[8][149]),
Content=(EN[8][150]),
Duration=(0x2*0x1+0x0)
})
end
end
})
_Irx:Toggle({
Title=(EN[8][151]),
Value=(((0x1-0x1)==0x2)),
Callback=function(r0u)
_S4Net.autocollectdollar=r0u
if r0u then
task.spawn(aCzCd)
_jBODG:Notify({
Title=(EN[8][152]),
Content=(EN[8][153]),
Duration=(0x221-0x21f)
})
end
end
})
_Irx:Toggle({
Title=(EN[8][154]),
Value=((0x0==0x1)),
Callback=function(_dThZL)
_S4Net.autocollectchest=_dThZL
if _dThZL then
task.spawn(_HFAc)
_jBODG:Notify({
Title=(EN[8][155]),
Content=(EN[8][156]),
Duration=(0x20-0x1e)
})
end
end
})
if(((1146*2447+1)%85)==0x48)then end
_Irx:Button({
Title=(EN[8][157]),
Callback=function()
_hMXGG()
end
})
if EN[6](EN[10][4])~=2674333262 then error(0x465a) end
_Irx:Section({
Title=(EN[8][158]),
TextXAlignment=(EN[8][159])
})
if(((684*2699+2)%79)==0xa)then end
_Irx:Toggle({
Title=(EN[8][160]),
Value=((not(0x0==0x0))),
Callback=function(_Fme)
_WEfR(_Fme)
end
})
if EN[6](EN[10][1])~=2857953913 then error(0xd96c) end
_Irx:Dropdown({
Title=(EN[8][161]),
Values={(EN[8][162]),(EN[8][163])},
Value=(EN[8][164]),
Callback=function(IHKUv)
_kF7a(IHKUv)
end
})
if(((3601*1002+2)%61)>=0x3d)then end
_Irx:Slider({
Title=(EN[8][165]),
Value={
Min=((0+0x2a2)-0x2a2),
Max=(0xed8-0xe10),
Default=(0x23*0x2+0x50)
},
Callback=function(_VfL)
_iM6c(_VfL)
end
})
local function mPrUA(CMI)
task.wait((0x15-0x14))
_Wtmrh=(0x32e-0x32e)
if(((1286*4052+3)%79)==0x9)then end
_MmW=(0x42-0x42)
if(((227*455+6)%57)==0x37)then end
if _orxk then
if Tk1gU then Tk1gU:Disconnect();Tk1gU=nil end
if(((3960*1357+1)%61)==0x15)then end
_orxk=(((1+1)==0x1))
_jdOl(((0x0==0x0)))
end
if EN[6](EN[10][2])~=1348890979 then error(0x7c2b) end
UMVP5(_M9w65)
if _DgK38 then
w3vS((((0x1+0x0)==0x1)))
end
if lM94R then
_jBODG:Notify({
Title=(EN[8][166]),
Content=(EN[8][167]),
Duration=((2+0x26a)-0x26a)
})
end
if EN[6](EN[10][3])~=2775775930 then error(0xc56a) end
if _S4Net.autobuild then
task.spawn(mh85b)
end
if _S4Net.autocollect then
task.spawn(pSN)
end
if _S4Net.autocollectcrate then
task.spawn(PPyD)
end
if(((3964*1960+3)%11)==0xa)then end
if _S4Net.autocollectdollar then
task.spawn(aCzCd)
end
if _S4Net.autocollectchest then
task.spawn(_HFAc)
end
end
if EN[6](EN[10][4])~=2674333262 then error(0x24b7) end
_Hht.CharacterAdded:Connect(mPrUA)
if _Hht.Character then
task.spawn(function()
mPrUA(_Hht.Character)
end)
end
