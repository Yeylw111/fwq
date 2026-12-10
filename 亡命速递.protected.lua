--[[ This file is protected by ylw ]]
local vk={}
vk[1],vk[2],vk[3]=string.byte,string.char,table.concat
vk[4]=(function()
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
vk[6]=function(s)
local h=0
for i=1,#s do h=(h*131+vk[1](s,i))%0x100000000 end
return h%0x100000000
end
vk[5]={}
do local t="zqAGefsWXDbRtYcV" for i=1,#t do vk[5][vk[1](t,i)]=i-1 end end
vk[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=vk[2](vk[4](vk[5][vk[1](s,i*2-1)]*16+vk[5][vk[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=vk[2]((vk[5][vk[1](s,i*2-1)]*16+vk[5][vk[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=vk[4](vk[5][vk[1](s,i*2-1)]*16+vk[5][vk[1](s,i*2)],(k*j)%256) o[j]=vk[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=vk[2]((vk[5][vk[1](s,i*2-1)]*16+vk[5][vk[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=vk[2](vk[4](vk[5][vk[1](s,i*2-1)]*16+vk[5][vk[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=vk[5][vk[1](s,i*2-1)]*16+vk[5][vk[1](s,i*2)] o[j]=vk[2]((255-((e-(k+j*9)%256))%256)) end
end
return vk[3](o)
end
vk[8]={((vk[7]("eDfbeVGXAsfXezfGVRVWYeDcYbbGbGXtXeDtWcsRezezft",(0x14),1)) .. (vk[7]("ecezeVAYGRqseqqVcsVRXtcDYXRGRRDGtztVGbGWzXqYeY",(0x14),1)) .. (vk[7]("eeeXeXsWGYzWzcqXVbRDtcYqYebeVXXDDzDWsfGsfqebeR",(0x14),1))),((vk[7]("cqVfVectbqYfYt",(0x66),4))),((vk[7]("sYssfGfR",(0x3),4))),((vk[7]("WAWefcbcetfb",(0xb4),6))),((vk[7]("AzAGfGzeVXVGzG",(0x47),6))),((vk[7]("YARGbzDqDYtqAWGbefeseXAqAGzqfcqccfVbXRcXYRRA",(0xad),1)) .. (vk[7]("YsRzcfYzYVYesAWteGezqGGRGWqefVzVcVVqYWDcYsbc",(0xad),1)) .. (vk[7]("YRbGbWtcXGDbsqWRzYesfqAXGqzsAVqDcfcztbYYYqbb",(0xad),1)) .. (vk[7]("YcDXcfYsYWtYGXAzqRqWzXWtsffqeDfGVbVDtG",(0xad),1))),((vk[7]("VsfWRsDe",(0xd0),3))),((vk[7]("fAeGfcsesqWDWAWD",(0x2),5))),((vk[7]("fGWXsAWVecfefqeDeAeD",(0x7),5))),((vk[7]("bDDXDqRWbqDVDVDsDbDR",(0xa7),4))),((vk[7]("zeVWcWceYXtcYXbsRYtsRsXf",(0x3c),2))),((vk[7]("YstAYYbWccXAXY",(0x8d),1))),((vk[7]("AWezfXAAWYWAGsWAWc",(0x5f),5)) .. (vk[7]("AesbWqAtWfsXGefXWz",(0x5f),5))),((vk[7]("bstcRctXbeYAbA",(0xc1),5))),((vk[7]("GAqDWRAbzessGGzzeYzAqeGW",(0x4c),2))),((vk[7]("qRqAVGcbcqYXVA",(0xd),6))),((vk[7]("fWsbYYRDzetbbectXtXqYsWYbztq",(0xd5),2))),((vk[7]("WAzGWzefzceRetzX",(0xaa),5))),((vk[7]("XcXXXeVfVtVDVY",(0x55),5))),((vk[7]("VA",(0x62),5))),((vk[7]("sGeqfDsDfXGAGfAVAbAD",(0x97),5))),((vk[7]("RcDWsDsteWfYeV",(0xe1),1))),((vk[7]("YDYAtRRGbWbsDsDzDV",(0xee),6))),((vk[7]("eYesGWAqqtAzADzfzfVtcqVR",(0x47),6))),((vk[7]("VfRcbGDebADRWDscetfqfb",(0xb0),1))),((vk[7]("WzfbGAGD",(0x19),1)) .. (vk[7]("fGfAAtze",(0x19),1)) .. (vk[7]("eXeGGfGD",(0x19),1)) .. (vk[7]("sRfAAcAt",(0x19),1)) .. (vk[7]("eqfsGA",(0x19),1))),((vk[7]("DRGsGXeGAAWYAefbWXqYXqDtGGtt",(0x72),1)) .. (vk[7]("tWGWWqzzGAcRAXftWRqqDYReGA",(0x72),1))),((vk[7]("zbqbqcqD",(0x34),5))),((vk[7]("XtDzAGeYsfzD",(0xe8),6)) .. (vk[7]("sbXVAsXAGYzR",(0xe8),6)) .. (vk[7]("WbXfAssReVzD",(0xe8),6))),((vk[7]("sYGVqcGqYGfAtAzfGeVe",(0xd1),3))),((vk[7]("RcYztDtfttbsRsRAbbRG",(0x8f),4))),((vk[7]("GWVsfezecXGtYqcVAbVsctqq",(0x26),2))),((vk[7]("efGWAXAzAezVVcAA",(0x62),6))),((vk[7]("cAczYVYWtGtXtDDf",(0x46),2))),((vk[7]("bVRtYRXVWAtsXzXYRqseGcbz",(0xb0),2))),((vk[7]("qtAAGzGYGVqRzVzfzfzszXqe",(0xa6),5))),((vk[7]("GGAsAXGA",(0x7c),6)) .. (vk[7]("ARGfAbqR",(0x7c),6)) .. (vk[7]("AReGADqV",(0x7c),6)) .. (vk[7]("GXGfqRqf",(0x7c),6)) .. (vk[7]("qV",(0x7c),6))),((vk[7]("RsXsqsGWzWbsVfWsGWqf",(0x30),3))),((vk[7]("Rc",(0x44),2))),((vk[7]("zfzqzqqAcAVRtetsYbbXXbDADtWA",(0x4a),1)) .. (vk[7]("GszGqefztXVettYWYqRXVWRfXbWG",(0x4a),1)) .. (vk[7]("AGzqqtfzYRcbtbtAYbRcbYDVYYfG",(0x4a),1)) .. (vk[7]("AGzfqtqWcfVDcYYGYqbXRfXG",(0x4a),1))),((vk[7]("GVcRcVGGYcYzqVVGteqqRqRY",(0xa2),4))),((vk[7]("RfbVbVDcDsDtstXqXWWRWXsfWqeD",(0xef),2))),((vk[7]("VcVtVRVGYVcecfRq",(0x62),2)) .. (vk[7]("zczfcYYfVAcsYVRR",(0x62),2))),((vk[7]("YtGVYszzAftz",(0xae),3))),((vk[7]("tYYGteDX",(0x48),2)) .. (vk[7]("tstsRDRY",(0x48),2)) .. (vk[7]("YAbARRRR",(0x48),2)) .. (vk[7]("tDtDRXRz",(0x48),2)) .. (vk[7]("RG",(0x48),2))),((vk[7]("WAGVzbDDsXRzXeczYsDccYRt",(0x22),3))),((vk[7]("eAGVAYqG",(0xba),2)) .. (vk[7]("ebGzARAb",(0xba),2)) .. (vk[7]("ebAAAtAs",(0xba),2)) .. (vk[7]("GYGzGbGz",(0xba),2)) .. (vk[7]("As",(0xba),2))),((vk[7]("qfAtqtAVqsqcqb",(0x36),4))),((vk[7]("zczWqDVtVWcY",(0x51),1)) .. (vk[7]("qWzfGYcDVWcD",(0x51),1)) .. (vk[7]("GVqVqWVW",(0x51),1))),((vk[7]("DAYXXcAebbDzseAtsAzXAYefsbfA",(0x46),3))),((vk[7]("bVbVbGbWDeXtXWsG",(0x10),2))),((vk[7]("zzGzAbAfGcAzGRGGARGD",(0x9f),5))),((vk[7]("VXbVDVbzcRVz",(0x10),1))),((vk[7]("zDcAYYefsY",(0x9),3)) .. (vk[7]("sbbAsYXeAc",(0x9),3)) .. (vk[7]("cRzAzYVefY",(0x9),3)) .. (vk[7]("fefV",(0x9),3))),((vk[7]("ARfYWeqzDcRf",(0xc1),1))),((vk[7]("RsRAbVDYXG",(0x2a),2)) .. (vk[7]("RqbRRGDDDe",(0x2a),2)) .. (vk[7]("bcRXbcbtXe",(0x2a),2)) .. (vk[7]("DYDX",(0x2a),2))),((vk[7]("XARYRqRYRW",(0x66),5))),((vk[7]("AcAbAGzq",(0xa6),2))),((vk[7]("WbDbDRXWXVWDWsXAsbsssRfV",(0xca),4))),((vk[7]("WeDV",(0xc9),3))),((vk[7]("VbRfqtqWXVRDezGbRActDebY",(0x39),3))),((vk[7]("fzGRszAtGzqGAAzcAq",(0x69),6))),((vk[7]("WGsWfXGY",(0xe9),2))),((vk[7]("zcGzADqtzAzczVzX",(0x35),4))),((vk[7]("RcRfbGtDDGDDXsXbDb",(0xda),6))),((vk[7]("RtDfsWsbeffVWYGAGY",(0xdf),1))),((vk[7]("RWssWYeV",(0xed),1))),((vk[7]("WRWssDfqfVszfRAY",(0xde),2))),((vk[7]("DRDzXAWDWfDD",(0xd3),6))),((vk[7]("XqWVWDWXftsAWbeXeWAVfq",(0x92),6))),((vk[7]("qGqezqcWVVVzVXts",(0x76),2))),((vk[7]("cD",(0xbc),1))),((vk[7]("bVDVXzDqDYDDDzDX",(0x72),5)) .. (vk[7]("RfXfXAXebGDWXRXX",(0x72),5))),((vk[7]("YtYGRRbGRqRXDVWD",(0x30),2))),((vk[7]("zbGAAfqe",(0x39),4)) .. (vk[7]("GzAtAqqW",(0x39),4)) .. (vk[7]("qeAtAWAW",(0x39),4)) .. (vk[7]("qAqcAbAW",(0x39),4))),((vk[7]("csYXbRbfXRbA",(0x9d),1))),((vk[7]("bcRsYcqWVt",(0x98),3))),((vk[7]("zXzqVAczVD",(0x41),6))),((vk[7]("tR",(0xfc),5))),((vk[7]("ADfRqf",(0xe9),2))),((vk[7]("GWWAccDb",(0x5c),3))),((vk[7]("DRsG",(0xc4),3))),((vk[7]("DWqqXbzWGcVDAARc",(0x9a),3))),((vk[7]("WtsWfsWb",(0xba),6)) .. (vk[7]("WDsRftfe",(0xba),6)) .. (vk[7]("sDsfftWz",(0xba),6)) .. (vk[7]("sDsAsbWA",(0xba),6))),((vk[7]("GDfDfbesecGXGfeqADAfAbqc",(0xb),4))),((vk[7]("eqsYsqWsWDWY",(0x3),5))),((vk[7]("VecRYGRRtDYzRWDq",(0x48),2))),((vk[7]("bbAqVebRcVbfsXeczAWXttXq",(0x15),3))),((vk[7]("WcWcsYsfWqfDfzfbeseceqqf",(0xc5),2))),((vk[7]("YctbtfYRRDRDXsXsDcscWfeG",(0x8a),1))),((vk[7]("tDcfcDcccqVf",(0x3f),5))),((vk[7]("WzXsXqWD",(0xdf),4))),((vk[7]("GefqeqGYGV",(0x14),4))),((vk[7]("XbRbRqXX",(0xb5),1)) .. (vk[7]("btbzRfXY",(0xb5),1)) .. (vk[7]("DzbzRGDY",(0xb5),1)) .. (vk[7]("DAbcbcDY",(0xb5),1))),((vk[7]("ztADqDqfqW",(0x3c),4))),((vk[7]("sDsffcGt",(0xe1),2))),((vk[7]("bzDXWWWfsVeRfeGzGzGtzWqY",(0xdc),1))),((vk[7]("YeYAtbRstV",(0x14),6))),((vk[7]("zfGRGXGs",(0x27),5))),((vk[7]("sVXVDzWtXescsRWWfVfRszfe",(0xd5),4))),((vk[7]("tbbXDsbtYttRDscDGtWcGVGW",(0x15),1))),((vk[7]("YztARGbRbVDbXDbY",(0xed),6)) .. (vk[7]("tzRDtqtDDtDXXVbG",(0xed),6))),((vk[7]("WbWRbXsb",(0x2f),3))),((vk[7]("cqRbVWXzcV",(0x3b),3))),((vk[7]("zeGYGVAq",(0xa1),5)) .. (vk[7]("zsAWAWAA",(0xa1),5)) .. (vk[7]("AzARGVzR",(0xa1),5)) .. (vk[7]("ARADADAA",(0xa1),5)) .. (vk[7]("AzAt",(0xa1),5))),((vk[7]("qcRXYsztbttfVcDtbqcctzWV",(0xc5),4))),((vk[7]("DARcGbGsGAYcqXXsAAXVsXesXGXVVX",(0xec),3))),((vk[7]("DfbtDtbVDsDcscDWXs",(0xb6),4))),((vk[7]("ssVsfsVe",(0x20),3))),((vk[7]("GtcccGVcVXYebfbb",(0x67),1))),((vk[7]("bqDtsqsq",(0xd9),1))),((vk[7]("cAtWtbtAcqtsYXYYtVbfRzRfXRbYRY",(0xd1),5))),((vk[7]("zWYVAstYssbcAsDt",(0xe8),3))),((vk[7]("DAVXDtWq",(0x45),3))),((vk[7]("sAseeYst",(0xab),6))),((vk[7]("zeGczz",(0x1c),4))),((vk[7]("WWeYfWqRbWRz",(0x4b),1))),((vk[7]("DtbDXRDRsbseeRefeGAq",(0xc2),1))),((vk[7]("qzqDqWzXqsctVzcY",(0xb8),5))),((vk[7]("zVGWseVXADecccqeGDVsYqAfcGRDqG",(0x24),2))),((vk[7]("GcVWVqcWtfcRcDczYqVs",(0x3e),5)) .. (vk[7]("qzcYVWtYcfcVVGVXVAVc",(0x3e),5))),((vk[7]("qYGWAfGe",(0x26),5)) .. (vk[7]("AsGqGeAt",(0x26),5)) .. (vk[7]("AbGszsAt",(0x26),5)) .. (vk[7]("AzAzGeGV",(0x26),5)) .. (vk[7]("Ab",(0x26),5))),((vk[7]("DVDbDXXsXtDGWXsXfsfcebsG",(0xa8),6))),((vk[7]("zVGszXqfcDcb",(0x3f),1))),((vk[7]("GDebXVYzbe",(0xe3),3))),((vk[7]("VfVWYtqcYzRftesDsbzYsAzG",(0x8d),3))),((vk[7]("ftWtWYsDWqfRfXseeteXeYeq",(0xe8),4))),((vk[7]("zzzzcVcWVGYRYAYttXYztGDW",(0x47),2))),((vk[7]("RbYbYRtWtV",(0x8a),4)) .. (vk[7]("YAtVYRRsRc",(0x8a),4)) .. (vk[7]("cGYGttYsbz",(0x8a),4)) .. (vk[7]("YDtYYftDtA",(0x8a),4)) .. (vk[7]("Yf",(0x8a),4))),((vk[7]("qcqzzsGq",(0x6a),6)) .. (vk[7]("AAAqqAAA",(0x6a),6)) .. (vk[7]("qVGVzRVY",(0x6a),6)) .. (vk[7]("AXqXqDqq",(0x6a),6)) .. (vk[7]("zc",(0x6a),6))),((vk[7]("bVRXVcDfbGcbRzXWYAXYsXRtWbfzbb",(0xbb),2))),((vk[7]("bXYztGRARbRsbRbq",(0x9b),4)) .. (vk[7]("RAtbtftfDtbXReRq",(0x9b),4))),((vk[7]("YRsXYR",(0x8f),3))),((vk[7]("teVAtfYR",(0x83),1))),((vk[7]("WzfcGVGtGsqAVAVD",(0x25),1))),((vk[7]("YbecGcfqGGbs",(0xb2),3)) .. (vk[7]("WXGYVcezbAWe",(0xb2),3)) .. (vk[7]("zbstAceAqAte",(0xb2),3)) .. (vk[7]("fzGAWe",(0xb2),3))),((vk[7]("WcsDXcfbfceqfzGteV",(0x97),6))),((vk[7]("bsbAbqbt",(0xf1),6))),((vk[7]("qDqDqWcf",(0x52),1))),((vk[7]("cRYVYsRcbsReRtbADVbfsV",(0x25),2))),((vk[7]("DGWRWsWesfeRfcsGAc",(0xe0),2))),((vk[7]("fcsGseGz",(0xe1),2)) .. (vk[7]("sqfVfcfs",(0xe1),2)) .. (vk[7]("WqsffcGb",(0xe1),2)) .. (vk[7]("WqsXfzGX",(0xe1),2))),((vk[7]("fzcbzXGcYcVWAVzqtzAzcWRq",(0x93),4))),((vk[7]("WGXRssfXecWD",(0xb2),6)) .. (vk[7]("XsWzDzfXfqfD",(0xb2),6)) .. (vk[7]("WqsWfWfX",(0xb2),6))),((vk[7]("zYsVeqzRWRftqzeqWfcsbcbe",(0xf1),5))),((vk[7]("DRXVXVXAXtDc",(0xed),5))),((vk[7]("GWAqGzGbcYcfqVcqYbYz",(0x22),4))),((vk[7]("YbAcfAeAWbtcWWXAstGD",(0xdc),3))),((vk[7]("XWWADWsGsWebfDeffX",(0xa0),6))),((vk[7]("AVARAbGf",(0x7a),6))),((vk[7]("tXcAVWtAcebzbDRc",(0x73),1))),((vk[7]("AGesGGGD",(0x1f),4))),((vk[7]("YttWYebcDVbcXsDqWqWfscfDWfAfAG",(0x8e),1))),((vk[7]("bWtbRWRYbzbtRbRq",(0x9b),4))),((vk[7]("sVfXGfGR",(0x1f),1))),((vk[7]("zXGYGeGe",(0xa6),5))),((vk[7]("eDqYbY",(0x5f),1))),((vk[7]("RceXXctecstz",(0x32),3))),((vk[7]("cAtqYfYWYeReDfbDRYbD",(0x57),5))),((vk[7]("YRcfYXtARWRYbW",(0x11),6))),((vk[7]("GYztYeAYcVYVqYceRzzVRDtV",(0xa5),4))),((vk[7]("ztzczqVqcVVW",(0x5d),4))),((vk[7]("DqXRWVWseb",(0xfa),2))),((vk[7]("AeWYAeeXsR",(0x7c),2)) .. (vk[7]("XfAzetWqAX",(0x7c),2)) .. (vk[7]("AqeDWsAtGz",(0x7c),2)) .. (vk[7]("tYtseqqVsD",(0x7c),2)) .. (vk[7]("Rq",(0x7c),2))),((vk[7]("cGcfbWcYcY",(0xdd),5))),((vk[7]("tX",(0xf5),6))),((vk[7]("sV",(0x33),2))),((vk[7]("ctRsbbRXXYbARcRRbf",(0x5e),5))),((vk[7]("XtDztAfYXDbcsXeGDWffARXf",(0x96),2))),((vk[7]("fsXfWVWffeWzsssAGAfseeezefGDGG",(0xe6),4))),((vk[7]("cRtbXczbRDXcbXeXRcDXVbRcYDDRGc",(0xb0),3))),((vk[7]("sAbfssfRbRztDcYzVGsW",(0x52),3))),((vk[7]("DeWbWWWYWXsAsX",(0xef),2)))}
vk[9]=function(dH,g9e,...)
local YtD={}
local eb=0
local asd={...}
local _DhY=1
while _DhY<=#dH do
local _rwN=dH[_DhY]
if _rwN==5 then _DhY=_DhY+1 eb=eb+1 YtD[eb]=g9e[dH[_DhY]]
elseif _rwN==19 then _DhY=_DhY+1 eb=eb+1 YtD[eb]=asd[dH[_DhY]]
elseif _rwN==8 then eb=eb-1 YtD[eb]=YtD[eb]+YtD[eb+1]
elseif _rwN==4 then eb=eb-1 YtD[eb]=YtD[eb]-YtD[eb+1]
elseif _rwN==11 then eb=eb-1 YtD[eb]=YtD[eb]*YtD[eb+1]
elseif _rwN==2 then eb=eb-1 YtD[eb]=YtD[eb]/YtD[eb+1]
elseif _rwN==13 then eb=eb-1 YtD[eb]=YtD[eb]%YtD[eb+1]
elseif _rwN==3 then eb=eb-1 YtD[eb]=YtD[eb]//YtD[eb+1]
elseif _rwN==14 then eb=eb-1 YtD[eb]=YtD[eb]^YtD[eb+1]
elseif _rwN==1 then eb=eb-1 YtD[eb]=YtD[eb]..YtD[eb+1]
elseif _rwN==16 then eb=eb-1 YtD[eb]=YtD[eb]==YtD[eb+1]
elseif _rwN==17 then eb=eb-1 YtD[eb]=YtD[eb]~=YtD[eb+1]
elseif _rwN==6 then eb=eb-1 YtD[eb]=YtD[eb]<YtD[eb+1]
elseif _rwN==10 then eb=eb-1 YtD[eb]=YtD[eb]<=YtD[eb+1]
elseif _rwN==12 then eb=eb-1 YtD[eb]=YtD[eb]>YtD[eb+1]
elseif _rwN==7 then eb=eb-1 YtD[eb]=YtD[eb]>=YtD[eb+1]
elseif _rwN==15 then YtD[eb]=-YtD[eb]
elseif _rwN==18 then YtD[eb]=not YtD[eb]
elseif _rwN==9 then YtD[eb]=#YtD[eb]
end
_DhY=_DhY+1
end
return YtD[eb]
end
do
local ok3,b=pcall(function() return vk[1]("A",1)==65 and vk[2](66)=="B" and vk[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xb3ab) end
end
vk[10]={"3315a1d0974ed070de1536a08","28ba428f9a438cbb3cdeb","c2afaf11b3974154c1abbf","61924681fab45ee4d3a722c17"}
if vk[6](vk[10][1])~=3818243841 or vk[6](vk[10][2])~=469171390 or vk[6](vk[10][3])~=2256381311 or vk[6](vk[10][4])~=3980413053 then error(0x3d29) end
vk[11]=loadstring or load
local _aRvr=(vk[11])(game:HttpGet((vk[8][1])))()
local XSH=_aRvr:CreateWindow({
Title=(vk[8][2]),
Icon=(vk[8][3]),
Author=(vk[8][4]),
Folder=(vk[8][5]),
Background=(vk[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x3d1-0x18d),(0x1d4-0x8)),
Transparency=(0.0*1.0),
Theme=(vk[8][7]),
SideBarWidth=(0x2*0x64+0x0),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local _IrG=XSH.UIElements.Main
if vk[6](vk[10][1])~=3818243841 then error(0x96ee) end
if _IrG then
local ErNK=Instance.new((vk[8][8]))
ErNK.Name=(vk[8][9])
ErNK.Thickness=(1.5+0x0)
ErNK.Color=Color3.fromRGB((0x181-0x145),(0x24*0x4+0x6),(0x15*0xc+0x3))
ErNK.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((3925*1616+2)%93)==0x41)then end
local GxthD=Instance.new((vk[8][10]))
if vk[6](vk[10][2])~=469171390 then error(0x7242) end
GxthD.Name=(vk[8][11])
if(((2749*3186+5)%31)>=0x1f)then end
GxthD.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0xe*0xe+0x4),(0x843-0x758),(0x27d8-0x26d9))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x15*0x5+0xf),(0x3d5-0x317),(0xb*0x17+0x2))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x78-0x50),(0xa*0x2+0x6e),(0x24f-0x150))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x2*0x2+0x10),(0x1e*0x2+0xa),(0xaf0-0xa28))),
ColorSequenceKeypoint.new((0x19-0x18),Color3.fromRGB((0x1e-0x16),((20+0x7b)-0x7b),(0x1b*0x2+0x6)))
})
if(((2391*1389+1)%64)>=0x40)then end
GxthD.Enabled=(((0x1+0x0)==0x1))
if(((1202*1844+1)%69)==0xa)then end
GxthD.Offset=Vector2.new((0x0-0x0),(0xe9-0xe9))
ErNK.Parent=_IrG
GxthD.Parent=ErNK
if vk[6](vk[10][3])~=2256381311 then error(0xca59) end
task.spawn(function()
local BMly=(0x20*0x1+0x8)
while _IrG and _IrG.Parent do
task.wait((0.01+0x0))
GxthD.Rotation=(GxthD.Rotation+BMly*(0.1+0x1-0x1))%(0x2490-0x2328)
end
end)
end
XSH:EditOpenButton({
Title=(vk[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),((16+0x1a0)-0x1a0)),
StrokeThickness=(0x7-0x5),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x25*0x5+0xf),(0x1e4b-0x1d60),(0x2b*0x2+0xa9))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x7*0xc+0x6),(0x12*0x2+0x86),((255+0x2ea)-0x2ea))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x16*0x1+0x8),(0xf0a-0xe9c),(0x5*0x33+0x0))),
ColorSequenceKeypoint.new((0x2c6-0x2c5),Color3.fromRGB((0x17c-0x172),(0x5*0x6+0x0),(0x21e-0x1ce)))
}),
Draggable=((1<2)),
})
XSH:Tag({
Title=(vk[8][13]),
Color=Color3.fromHex((vk[8][14]))
})
if(((2377*314+5)%35)==0xe)then end
XSH:Tag({
Title=(vk[8][15]),
Color=Color3.fromHex((vk[8][16]))
})
if vk[6](vk[10][4])~=3980413053 then error(0xf1f6) end
XSH:Tag({
Title=(vk[8][17])..os.date((vk[8][18])),
Color=Color3.fromHex((vk[8][19]))
})
getgenv().Aero=getgenv().Aero or{
SpeedEnabled=((0x0==0x1)),
StaminaEnabled=(((1+1)==0x1)),
InvincibleEnabled=(((0x1-0x1)==0x2)),
AnySellEnabled=(((0x1-0x1)==0x2)),
FullBrightEnabled=((0x0==0x1)),
AutoCollectEnabled=(((1+1)==0x1)),
AutoOpenEnabled=((not(0x0==0x0))),
AutoNextFloorEnabled=((0x0==0x1)),
AutoPickupEnabled=((0x0==0x1)),
AutoCollectEggEnabled=((2<1)),
AutoStartEnabled=((not(0x0==0x0))),
AutoStopEnabled=((0x0==0x1)),
StopFloor=(vk[8][20]),
}
if(((1822*454+2)%20)==0x4)then end
_G.AeroControls={}
if vk[6](vk[10][1])~=3818243841 then error(0x5013) end
local rE2G=cloneref or(clonereference or function(_Qrq)return _Qrq end)
if(((1997*1737+6)%24)==0x15)then end
local bW7=Vector3.new
local _iEE=CFrame.new
local _Ffw=task.wait
local _uOv5=task.spawn
if vk[6](vk[10][2])~=469171390 then error(0x114d) end
local jby5V=math.max
if vk[6](vk[10][3])~=2256381311 then error(0xcc94) end
local _OEOZi=math.min
local _j4ejw=math.clamp
if(((3603*860+2)%32)==0x15)then end
local sQG=string.format
local Q70Ly=pairs
local Y4m=ipairs
if vk[6](vk[10][4])~=3980413053 then error(0x90c0) end
local _QgChR=pcall
local KW5tW=tick
local _POg={
RunService=rE2G(game:GetService((vk[8][21]))),
Players=rE2G(game:GetService((vk[8][22]))),
Workspace=rE2G(game:GetService((vk[8][23]))),
TweenService=rE2G(game:GetService((vk[8][24]))),
HttpService=rE2G(game:GetService((vk[8][25]))),
}
local pzFI=(((0x1-0x1)==0x2))
local NP2qN=(0x5e-0x5e)
if(((638*816+6)%63)>=0x3f)then end
local _EjMah=game:GetService((vk[8][26]))
if(((1592*473+3)%62)==0xc)then end
local _UA3={
Value=((0x0==0x1)),
Set=function(self,_iM0)self.Value=_iM0 end
}
local hABxr,vk15U,_IYSgn
local Ot7=XSH:Tab({Title=(vk[8][27]),Icon=(vk[8][28])})
if(((1901*1766+1)%92)==0x3d)then end
Ot7:Keybind({
Title=(vk[8][29]),
Desc=(vk[8][30]),
Value=(vk[8][31]),
Callback=function(jwGa)
XSH:Toggle()
end,
})
local lyEUZ=Ot7:Section({Title=(vk[8][32]),Box=(((2-1)==0x1)),Opened=((0x0==0x0))})
do
local UBH=(((1+1)==0x1))
if(((813*3426+5)%88)==0x4)then end
local ziMTX=(0x15*0x2+0x8)
local pzibH=nil
if vk[6](vk[10][1])~=3818243841 then error(0xde43) end
local pFy=nil
if(((1469*776+6)%67)==0x9)then end
local fX66=nil
local function TLG1Z(_LV1m)
if not _LV1m then return end
if vk[6](vk[10][2])~=469171390 then error(0x9f1d) end
_QgChR(function()
local rDX=_LV1m:FindFirstChildOfClass((vk[8][33]))
if rDX then
if not pzibH then
pzibH=rDX.WalkSpeed
end
rDX.WalkSpeed=ziMTX
end
end)
end
if vk[6](vk[10][3])~=2256381311 then error(0x6217) end
local function _zv11()
if(((2288*2303+4)%69)>=0x45)then end
if pFy then return end
if vk[6](vk[10][4])~=3980413053 then error(0x6d61) end
local _GrQzn=_POg.Players.LocalPlayer
if(((3979*3040+3)%94)>=0x5e)then end
if _GrQzn.Character then
TLG1Z(_GrQzn.Character)
end
if vk[6](vk[10][1])~=3818243841 then error(0xa8b8) end
pFy=_POg.RunService.Heartbeat:Connect(function()
if not UBH then
if pFy then
pFy:Disconnect()
pFy=nil
end
return
end
local ITq=_GrQzn.Character
if ITq then
TLG1Z(ITq)
end
end)
if(((932*1302+5)%54)==0x1)then end
fX66=_GrQzn.CharacterAdded:Connect(function(ZO5A9)
if UBH then
task.wait((0.1+0x0))
pzibH=nil
TLG1Z(ZO5A9)
end
end)
end
local function l9x()
if(((459*2028+4)%94)==0x41)then end
if pFy then
pFy:Disconnect()
if vk[6](vk[10][2])~=469171390 then error(0xe777) end
pFy=nil
end
if(((411*3060+5)%13)==0x1)then end
if fX66 then
fX66:Disconnect()
fX66=nil
end
if(((1517*1296+6)%78)==0x17)then end
local eYer=_POg.Players.LocalPlayer
if vk[6](vk[10][3])~=2256381311 then error(0x22af) end
if eYer.Character then
_QgChR(function()
local avL=eYer.Character:FindFirstChildOfClass((vk[8][34]))
if avL and pzibH then
avL.WalkSpeed=pzibH
pzibH=nil
end
end)
end
end
if(((3931*1999+2)%85)==0x47)then end
local tck=lyEUZ:Toggle({
Title=(vk[8][35]),
Value=getgenv().Aero.SpeedEnabled,
Callback=function(RRRV)
getgenv().Aero.SpeedEnabled=RRRV
UBH=RRRV
if RRRV then
_zv11()
else
l9x()
end
end
})
if(((2742*168+6)%76)==0x29)then end
_G.AeroControls[(vk[8][36])]=tck
end
do
local SuzT=((0x0==0x1))
local yHva5=nil
if vk[6](vk[10][4])~=3980413053 then error(0xc775) end
local function _Tp1P3()
if yHva5 then return end
_QgChR(function()
local EuiJl=rE2G(game:GetService((vk[8][37])))
local aJr=rE2G(game:GetService((vk[8][38])))
local _lAW1Z=require(EuiJl.Shared.Core.Value)
for yyb,j6n in getconnections(aJr.PreRender)do
local VZJkD=debug.info(j6n.Function,(vk[8][39]))
if VZJkD==(vk[8][40])then
j6n:Disconnect()
end
end
yHva5=aJr.PreRender:Connect(function()
if SuzT then
_lAW1Z.Stamina=((100+0x20c)-0x20c)
end
end)
end)
end
if vk[6](vk[10][1])~=3818243841 then error(0xd282) end
local function gQN()
if vk[6](vk[10][2])~=469171390 then error(0x26f7) end
if yHva5 then
yHva5:Disconnect()
if vk[6](vk[10][3])~=2256381311 then error(0x1d5d) end
yHva5=nil
end
end
local _JSH=lyEUZ:Toggle({
Title=(vk[8][41]),
Value=getgenv().Aero.StaminaEnabled,
Callback=function(ML6VY)
getgenv().Aero.StaminaEnabled=ML6VY
SuzT=ML6VY
if ML6VY then
_Tp1P3()
else
gQN()
end
end
})
_G.AeroControls[(vk[8][42])]=_JSH
end
do
local Uko=((2<1))
if(((191*1814+5)%67)>=0x43)then end
local a92v=nil
if(((2193*1723+5)%94)==0x36)then end
local function JH2O()
if(((3166*3565+6)%67)==0x35)then end
local _nCZVQ=_POg.Players.LocalPlayer.Character
if(((1742*3370+5)%38)>=0x26)then end
if _nCZVQ and _nCZVQ:FindFirstChild((vk[8][43]))then
local Mifmw=_nCZVQ.HumanoidRootPart:Clone()
Mifmw.Parent=_nCZVQ
end
end
local function CK90p(Hgf)
task.wait((0.5*1.0))
if(((586*3673+6)%64)==0xd)then end
if Uko then
JH2O()
end
end
local _RlAlO=lyEUZ:Toggle({
Title=(vk[8][44]),
Value=getgenv().Aero.InvincibleEnabled,
Callback=function(m0duw)
getgenv().Aero.InvincibleEnabled=m0duw
Uko=m0duw
if m0duw then
JH2O()
if a92v then
a92v:Disconnect()
end
a92v=_POg.Players.LocalPlayer.CharacterAdded:Connect(CK90p)
else
if a92v then
a92v:Disconnect()
a92v=nil
end
end
end
})
_G.AeroControls[(vk[8][45])]=_RlAlO
end
if vk[6](vk[10][4])~=3980413053 then error(0x1292) end
local _xvB8=lyEUZ:Toggle({
Title=(vk[8][46]),
Value=getgenv().Aero.AnySellEnabled,
Callback=function(VRMn)
getgenv().Aero.AnySellEnabled=VRMn
if VRMn then
_QgChR(function()
local ZJp=require(game:GetService((vk[8][47])).Shared.Core.TEvent)
local YfUTj=game:GetService((vk[8][48])).LocalPlayer
if YfUTj.Character and YfUTj.Character.PrimaryPart then
ZJp.FireRemote((vk[8][49]),((0x0==0x0)),YfUTj.Character.PrimaryPart.CFrame.Position,ZJp.UnixTimeMillis())
end
end)
end
end
})
if(((3111*3745+5)%79)>=0x4f)then end
_G.AeroControls[(vk[8][50])]=_xvB8
if(((483*1435+1)%89)==0x2a)then end
local _b4Hw=rE2G(game:GetService((vk[8][51])))
if(((310*567+2)%34)>=0x22)then end
local zj53A=_b4Hw:FindFirstChild((vk[8][52]))
local Zgtn=nil
if(((2366*3442+3)%68)==0xc)then end
if zj53A then
Zgtn=zj53A.Density
end
if vk[6](vk[10][1])~=3818243841 then error(0x5b97) end
local _a93ZI=_b4Hw.GlobalShadows
local nX9AV=_b4Hw.ClockTime
local AcdLY=_b4Hw.Brightness
if vk[6](vk[10][2])~=469171390 then error(0x17bb) end
local Z8y=_b4Hw.FogEnd
if vk[6](vk[10][3])~=2256381311 then error(0xca46) end
local _W0t6a=_b4Hw.OutdoorAmbient
local qej=lyEUZ:Toggle({
Title=(vk[8][53]),
Value=getgenv().Aero.FullBrightEnabled,
Callback=function(gqSYC)
getgenv().Aero.FullBrightEnabled=gqSYC
if gqSYC then
if zj53A then zj53A.Density=(0x0-0x0)end
_b4Hw.GlobalShadows=(((0x1-0x1)==0x2))
_b4Hw.ClockTime=((12+0x44)-0x44)
_b4Hw.Brightness=((4+0x260)-0x260)
_b4Hw.FogEnd=(0x18860-0x1c0)
_b4Hw.OutdoorAmbient=Color3.fromRGB((0x23*0x3+0x17),(0x1a*0x2+0x4c),(0x29*0x2+0x2e))
else
if zj53A and Zgtn then zj53A.Density=Zgtn end
_b4Hw.GlobalShadows=_a93ZI
_b4Hw.ClockTime=nX9AV
_b4Hw.Brightness=AcdLY
_b4Hw.FogEnd=Z8y
_b4Hw.OutdoorAmbient=_W0t6a
end
end
})
if vk[6](vk[10][4])~=3980413053 then error(0xfb0e) end
_G.AeroControls[(vk[8][54])]=qej
local ADkE=Ot7:Section({Title=(vk[8][55]),Box=(((2-1)==0x1)),Opened=(((2-1)==0x1))})
local bHR=rE2G(game:GetService((vk[8][56])))
if(((870*830+3)%41)>=0x29)then end
local V1s=nil
do
local MQuz,PYSK=_QgChR(function()
return require(bHR.Shared.Core.TEvent)
end)
if MQuz and PYSK then
V1s=PYSK
else
V1s={
FireRemote=function()end,
FireBindable=function()end,
}
end
end
local function MnsL(VNnEa)
if(((2324*239+4)%57)==0x37)then end
if pzFI then return end
if(((1890*3952+3)%37)==0x19)then end
if(VNnEa:IsA((vk[8][57]))or VNnEa:IsA((vk[8][58])))and(VNnEa:HasTag((vk[8][59]))and VNnEa:GetAttribute((vk[8][60])))then
V1s.FireRemote((vk[8][61]),VNnEa)
end
end
if(((1394*2940+5)%12)>=0xc)then end
local _VNB={Enabled=(((0x1-0x1)==0x2))}
local _r0e4=nil
if vk[6](vk[10][1])~=3818243841 then error(0xea31) end
local _I8u21=nil
local _zaqG4=nil
if(((3361*2067+5)%78)>=0x4e)then end
local XwuK=(((0x1-0x1)==0x2))
if(((3796*4083+1)%80)>=0x50)then end
local _DEY=nil
local _f02n=nil
if(((1735*1495+5)%79)==0x3)then end
local oshz=((0x0==0x1))
local TMkR={
Enabled=((1<2)),
TargetPlaceID=NP2qN,
TeleportDelay=(1.0+0x1-0x1),
ClickDelay=(0.1*1.0)
}
if vk[6](vk[10][2])~=469171390 then error(0x6660) end
local zOm=nil
do
local function lXU()
local SfSlm=_POg.Players.LocalPlayer:FindFirstChild((vk[8][62]))
if not SfSlm then return(((1+1)==0x1))end
if(((628*1902+6)%61)==0xe)then end
local Qvc=SfSlm:FindFirstChild((vk[8][63]))
if vk[6](vk[10][3])~=2256381311 then error(0x9baf) end
if not Qvc then return(((1+1)==0x1))end
if(((4009*3280+2)%93)>=0x5d)then end
local JkvJH=Qvc:FindFirstChild((vk[8][64]))
if vk[6](vk[10][4])~=3980413053 then error(0x52c7) end
if not JkvJH then return((0x0==0x1))end
local pNGl=JkvJH:FindFirstChild((vk[8][65]))
if(((2691*1707+1)%95)==0x1e)then end
return pNGl and pNGl.Visible
end
if vk[6](vk[10][1])~=3818243841 then error(0xb0de) end
local function _aT2ZV()
local oRnd,rEH=_QgChR(function()
local haxD=_POg.Players.LocalPlayer:FindFirstChild((vk[8][66]))
if not haxD then return((0x0==0x1))end
local KVONk=haxD:FindFirstChild((vk[8][67]))
if not KVONk then return((0x0==0x1))end
local Vpcj=KVONk:FindFirstChild((vk[8][68]))
if not Vpcj then return((2<1))end
local w70=Vpcj:FindFirstChild((vk[8][69]))
if not w70 then return((0x0==0x1))end
for nmln5=((1+0xe8)-0xe8),(0x78-0x74)do
local CCLAV=w70:FindFirstChild(tostring(nmln5))
local l86dV=CCLAV and CCLAV:FindFirstChild((vk[8][70]))
local nfOdz=l86dV and l86dV:FindFirstChild((vk[8][71]))
if not nfOdz or nfOdz.Text==""or nfOdz.Text==(vk[8][72])then
return((2<1))
end
end
return(((2-1)==0x1))
end)
return oRnd and rEH
end
if(((2703*3335+5)%21)==0x14)then end
local function _PQs(_Ubo7)
if vk[6](vk[10][2])~=469171390 then error(0x14b9) end
local F0P2c=_POg.Players.LocalPlayer.Character
if not F0P2c then return end
local eUyg=F0P2c:FindFirstChild((vk[8][73]))
if not eUyg then return end
if vk[6](vk[10][3])~=2256381311 then error(0xa2c0) end
for XqVWr,Dixd in Q70Ly(F0P2c:GetDescendants())do
if Dixd:IsA((vk[8][74]))and Dixd~=eUyg then
Dixd.CanCollide=(vk[9])({19,1,18},{},_Ubo7)
end
end
end
local function v5sC(bvfv9)
local bud=_POg.Players.LocalPlayer.Character
if not bud then return(((0x1-0x1)==0x2))end
local aNUS=bud:FindFirstChild((vk[8][75]))
if not aNUS then return((not(0x0==0x0)))end
local xUqS=bvfv9-aNUS.Position
if vk[6](vk[10][4])~=3980413053 then error(0x292e) end
local CK2BM=xUqS.X*xUqS.X+xUqS.Y*xUqS.Y+xUqS.Z*xUqS.Z
if(((2788*320+5)%65)==0x1)then end
if CK2BM<(0x6*0x2+0xd)then
aNUS.CFrame=_iEE(bvfv9)
if vk[6](vk[10][1])~=3818243841 then error(0x40d1) end
return((0x0==0x0))
end
if vk[6](vk[10][2])~=469171390 then error(0x7e7b) end
_PQs(((not(0x1==0x0))))
aNUS.Anchored=(((2-1)==0x1))
aNUS.CFrame=_iEE(bvfv9)
_Ffw((0.1*1.0))
if aNUS then aNUS.Anchored=((2<1))end
_PQs(((not(0x0==0x0))))
if vk[6](vk[10][3])~=2256381311 then error(0xe631) end
return(((2-1)==0x1))
end
if vk[6](vk[10][4])~=3980413053 then error(0xcbfc) end
local function RjO(QSEN)
local gSx=(0x167-0x167)
_QgChR(function()
local dfJ3R=QSEN:FindFirstChild((vk[8][76]),((1<2)))
if dfJ3R and dfJ3R:FindFirstChild((vk[8][77]))then
local yGW9=dfJ3R.Frame
local MQbV=yGW9:FindFirstChild((vk[8][78]))and yGW9.Price.Text or(vk[8][79])
gSx=tonumber(MQbV:match((vk[8][80])))or(0x317-0x317)
end
end)
if vk[6](vk[10][1])~=3818243841 then error(0x7214) end
return gSx
end
local function KbZPr(cBtd)
if not cBtd or not cBtd.Parent then return((not(0x0==0x0)))end
if(((1305*326+4)%46)==0x27)then end
local _yb2i=cBtd:GetAttribute((vk[8][81]))==((not(0x1==0x0)))
if _yb2i then
local B6uj5=cBtd:FindFirstChild((vk[8][82]),((not(0x1==0x0))))
if B6uj5 and B6uj5:IsA((vk[8][83]))then
local Q8q=B6uj5.Color
if math.round(Q8q.R*(0x473-0x374))==(0x4d*0x2+0x48)and math.round(Q8q.G*((255+0xa2)-0xa2))==(0x18*0x2+0x82)and math.round(Q8q.B*(0x17*0x2+0xd1))==(0x315-0x2db)then
_yb2i=((0x0==0x1))
end
end
end
if(((3122*1609+2)%14)>=0xe)then end
return(vk[9])({19,1,18},{},_yb2i)
end
if(((176*1842+2)%75)>=0x4b)then end
local function _ZPe3(_gdB)
return((0x0==0x1))
end
local function tEB(bac)
if not _VNB.Enabled then return((0x0==0x1))end
local nE3XV=_POg.Players.LocalPlayer.Character
if not nE3XV then return(((0x1-0x1)==0x2))end
local _vaVL=nE3XV:FindFirstChild((vk[8][84]))
if(((3247*3053+2)%28)==0x5)then end
if not _vaVL then return(((0x1-0x1)==0x2))end
if vk[6](vk[10][2])~=469171390 then error(0xea7c) end
if not KbZPr(bac)then return(((0x1-0x1)==0x2))end
if _ZPe3(bac)then return(((1+1)==0x1))end
local MPs=bac.PrimaryPart or(bac:FindFirstChild((vk[8][85]),((0x0==0x0)))or bac:FindFirstChild((vk[8][86]),(((0x1+0x0)==0x1)))or bac:FindFirstChildWhichIsA((vk[8][87]),((1<2))))
if(((3428*2210+3)%17)>=0x11)then end
if not MPs then return((0x0==0x1))end
if(((1007*2808+5)%31)==0x1e)then end
local jz2=MPs.Position
v5sC(jz2+bW7((0x0-0x0),(1.5+0x0),(0x153-0x153)))
if(((476*1062+2)%57)==0x1f)then end
_Ffw((0.2+0x0))
for _xr8SU=((1+0x1db)-0x1db),((8+0x1a6)-0x1a6)do
if not bac.Parent then return((0x0==0x0))end
MnsL(bac)
_QgChR(function()
V1s.FireRemote((vk[8][88]),bac)
V1s.FireBindable((vk[8][89]),bac)
end)
if(((1273*951+1)%70)==0x27)then end
_Ffw((0.2+0x0))
if not bac.Parent then return((1<2))end
end
if vk[6](vk[10][3])~=2256381311 then error(0x5d83) end
return((not(0x0==0x0)))
end
if vk[6](vk[10][4])~=3980413053 then error(0x8a17) end
local function _yZj(_fSdB,VKLn)
if vk[6](vk[10][1])~=3818243841 then error(0xb0f9) end
local Nn8V={}
if(((3570*3742+2)%87)==0x44)then end
for _ixyhi,_EXx in Q70Ly(_fSdB)do
if KbZPr(_EXx)and not _ZPe3(_EXx)then
local oCY=_EXx.PrimaryPart or(_EXx:FindFirstChild((vk[8][90]),(((2-1)==0x1)))or _EXx:FindFirstChild((vk[8][91]),(((0x1+0x0)==0x1))))
if oCY then
local KXZRa=(oCY.Position-VKLn).Magnitude
if vk[6](vk[10][2])~=469171390 then error(0x1ba0) end
local YgKw=RjO(_EXx)
local GkC=(vk[9])({19,1,5,1,11,19,2,5,2,11,4},{(0.5+0x1-0x1),(0.1+0x0)},YgKw,KXZRa)
if(((1232*992+5)%20)==0xd)then end
table.insert(Nn8V,{item=_EXx,priority=GkC})
end
end
end
table.sort(Nn8V,function(egLEk,_EDrz)return egLEk.priority>_EDrz.priority end)
if vk[6](vk[10][3])~=2256381311 then error(0x8145) end
return Nn8V
end
local function rMS()
local _haOH,wZXS=_QgChR(function()
return _POg.Workspace.GameSystem.Loots.World
end)
if not _haOH or not wZXS then return(((1+1)==0x1))end
for yP0C,_trp in Q70Ly(wZXS:GetChildren())do
if(_trp:IsA((vk[8][92]))or _trp:IsA((vk[8][93])))and _trp.Parent then
if KbZPr(_trp)and not _ZPe3(_trp)then
return(((2-1)==0x1))
end
end
end
if vk[6](vk[10][4])~=3980413053 then error(0x4610) end
return((2<1))
end
local function _wIOS()
if vk[6](vk[10][1])~=3818243841 then error(0x4bc5) end
local _r1vL,dMwX2=_QgChR(function()
return _POg.Workspace.GameSystem.Loots.ElevatorCollect.SoundPlay
end)
if(((4035*2319+6)%67)>=0x43)then end
if not _r1vL or not dMwX2 then return end
if(((3023*3598+6)%81)==0x43)then end
local _hAD=_POg.Players.LocalPlayer.Character
if not _hAD then return end
local gHf=_hAD:FindFirstChild((vk[8][94]))
if vk[6](vk[10][2])~=469171390 then error(0x9ac2) end
if not gHf then return end
if(((1267*1036+2)%38)==0x10)then end
v5sC(dMwX2.Position)
_Ffw((0.2*1.0))
end
if vk[6](vk[10][3])~=2256381311 then error(0x7ad0) end
local function cU48z()
if vk[6](vk[10][4])~=3980413053 then error(0x7a18) end
local zcd=((0+0x60)-0x60)
if(((1919*2156+6)%32)>=0x20)then end
while lXU()and _VNB.Enabled do
task.wait((0.15+0x0))
if(((1455*37+5)%91)==0x4e)then end
zcd=(vk[9])({19,1,5,1,8},{(0x1d2-0x1d1)},zcd)
if(((3448*2760+1)%16)==0x8)then end
if zcd>(0x15*0x1+0x9)then break end
end
end
local function xeRiE()
if vk[6](vk[10][1])~=3818243841 then error(0xe38a) end
local gTk,nsqw=_QgChR(function()
return _POg.Workspace.GameSystem.InteractiveItem
end)
if not gTk or not nsqw then return end
local Stmxb={}
for fzH9,_y5U7d in Q70Ly(nsqw:GetChildren())do
if _y5U7d:IsA((vk[8][95]))or _y5U7d:IsA((vk[8][96]))then
table.insert(Stmxb,_y5U7d)
end
end
if vk[6](vk[10][2])~=469171390 then error(0xddd7) end
for _IcJLj=((1+0xb6)-0xb6),#Stmxb,(0x9a-0x97)do
if not _VNB.Enabled then return end
if(((1433*3138+6)%26)==0x6)then end
for _Uzewa=_IcJLj,math.min(_IcJLj+(0x2*0x1+0x0),#Stmxb)do
local KovE=Stmxb[_Uzewa]
task.spawn(function()
MnsL(KovE)
_QgChR(function()V1s.FireRemote((vk[8][97]),KovE)end)
end)
end
if(((1130*123+2)%19)>=0x13)then end
task.wait((0.1*1.0))
end
if(((2221*2857+5)%35)==0x1a)then end
if not _r0e4 then
_r0e4=nsqw.ChildAdded:Connect(function(lOOK)
if _VNB.Enabled and(lOOK:IsA((vk[8][98]))or lOOK:IsA((vk[8][99])))then
task.wait((0.05+0x1-0x1))
MnsL(lOOK)
_QgChR(function()V1s.FireRemote((vk[8][100]),lOOK)end)
end
end)
end
end
if vk[6](vk[10][3])~=2256381311 then error(0xf116) end
local WOqHw=ADkE:Toggle({
Title=(vk[8][101]),
Value=getgenv().Aero.AutoCollectEnabled,
Callback=function(_jhN8o)
getgenv().Aero.AutoCollectEnabled=_jhN8o
_VNB.Enabled=_jhN8o
if _jhN8o then
if _I8u21 then
task.cancel(_I8u21)
_I8u21=nil
end
_I8u21=task.spawn(function()
while _VNB.Enabled do
if lXU()or _aT2ZV()then
_wIOS()
cU48z()
task.wait((0.5+0x0))
continue
end
xeRiE()
local qaEh=_POg.Players.LocalPlayer.Character
if not qaEh then
task.wait((0.1+0x0))
continue
end
local wRWFR=qaEh:FindFirstChild((vk[8][102]))
if not wRWFR then
task.wait((0.1*1.0))
continue
end
local cXaB=wRWFR.Position
local muLI,_ilci=_QgChR(function()
return _POg.Workspace.GameSystem.Loots.World
end)
if not muLI or not _ilci then
task.wait((0.1+0x0))
continue
end
local _nrx={}
for _zSEFU,QbtY in Q70Ly(_ilci:GetChildren())do
if(QbtY:IsA((vk[8][103]))or QbtY:IsA((vk[8][104])))and QbtY.Parent then
table.insert(_nrx,QbtY)
end
end
local sdE5k=_yZj(_nrx,cXaB)
for zzkSH,_tE9 in Q70Ly(sdE5k)do
if not _VNB.Enabled then break end
if lXU()or _aT2ZV()then break end
tEB(_tE9.item)
end
if not rMS()then
task.wait((0x5-0x4))
end
task.wait((0.1+0x1-0x1))
end
end)
else
if _I8u21 then
task.cancel(_I8u21)
_I8u21=nil
end
if _r0e4 then
_r0e4:Disconnect()
_r0e4=nil
end
end
end
})
_G.AeroControls[(vk[8][105])]=WOqHw
end
do
local _FjYK=ADkE:Toggle({
Title=(vk[8][106]),
Value=getgenv().Aero.AutoOpenEnabled,
Callback=function(DMZTO)
getgenv().Aero.AutoOpenEnabled=DMZTO
if DMZTO then
task.spawn(function()
local EuHQi,I0D=_QgChR(function()
return _POg.Workspace.GameSystem.InteractiveItem
end)
if not EuHQi or not I0D then return end
local iboDA,AtLCz,_dpAq=Q70Ly(I0D:GetChildren())
while(((0x1+0x0)==0x1))do
local ng7G
_dpAq,ng7G=iboDA(AtLCz,_dpAq)
if _dpAq==nil then break end
MnsL(ng7G)
end
end)
local _lzhV,_bxm=_QgChR(function()
return _POg.Workspace.GameSystem.InteractiveItem
end)
if _lzhV and _bxm then
_zaqG4=_bxm.ChildAdded:Connect(MnsL)
end
elseif _zaqG4 then
_zaqG4:Disconnect()
_zaqG4=nil
end
end
})
_G.AeroControls[(vk[8][107])]=_FjYK
end
do
local function XpiN()
if vk[6](vk[10][4])~=3980413053 then error(0x6ebe) end
local ZV9F8=_POg.Players.LocalPlayer
if(((1178*3733+6)%40)>=0x28)then end
local IxIfc=ZV9F8:FindFirstChild((vk[8][108]))
if vk[6](vk[10][1])~=3818243841 then error(0x11e4) end
if not IxIfc then return end
local cBCh=IxIfc:FindFirstChild((vk[8][109]))
if not cBCh then return end
local hm8x=cBCh:FindFirstChild((vk[8][110]))
if vk[6](vk[10][2])~=469171390 then error(0x52c9) end
if not hm8x then return end
local _Ymr=hm8x:FindFirstChild((vk[8][111]))
if not _Ymr then return end
local _WiM=_Ymr:FindFirstChild((vk[8][112]))
if(((1626*601+3)%58)==0x10)then end
if not _WiM then return end
if(((544*3307+4)%47)>=0x2f)then end
local HKFE=_WiM:FindFirstChild((vk[8][113]))
if(((3964*3744+4)%53)==0x12)then end
if not HKFE then return end
if(((870*3136+6)%73)==0x12)then end
local SOfG=HKFE:FindFirstChild((vk[8][114]))
local ccbw=HKFE:FindFirstChild((vk[8][115]))
if not SOfG or not ccbw then return end
if(((2182*2762+1)%19)>=0x13)then end
local _Iq4Lw=tonumber(SOfG.Text:match((vk[8][116])))or(0x28f-0x28f)
if vk[6](vk[10][3])~=2256381311 then error(0x1aaa) end
local WNYh=tonumber(ccbw.Text:match((vk[8][117])))or(0xf5-0xf5)
if _Iq4Lw>=WNYh then
V1s.FireRemote((vk[8][118]),(vk[8][119]))
task.wait((0xe-0xd))
end
end
if(((349*3995+4)%40)==0x23)then end
local c6fWf=ADkE:Toggle({
Title=(vk[8][120]),
Value=getgenv().Aero.AutoNextFloorEnabled,
Callback=function(_HtS2)
getgenv().Aero.AutoNextFloorEnabled=_HtS2
XwuK=_HtS2
if _HtS2 then
if _DEY then _DEY:Disconnect()end
_DEY=_POg.RunService.Heartbeat:Connect(function()
if XwuK then
_QgChR(XpiN)
end
end)
else
if _DEY then
_DEY:Disconnect()
_DEY=nil
end
end
end
})
_G.AeroControls[(vk[8][121])]=c6fWf
end
do
local function TrgP()
if hABxr and vk15U and _IYSgn then return((1<2))end
if vk[6](vk[10][4])~=3980413053 then error(0x7432) end
local DL1=rE2G(game:GetService((vk[8][122])))
if(((1895*2361+2)%70)==0xc)then end
local tOA,hfA=_QgChR(require,DL1.Shared.Core.TEvent)
if tOA and hfA then hABxr=hfA end
local _cXeW,zG8HH=_QgChR(require,DL1.Shared.Core.Value)
if _cXeW and zG8HH then vk15U=zG8HH end
if not hABxr or not vk15U then return((2<1))end
if(((762*1066+1)%60)>=0x3c)then end
for iS8fe,pQW in Q70Ly(DL1:GetDescendants())do
if pQW:IsA((vk[8][123]))and pQW.Name==(vk[8][124])then
local Ybo6C,_UhC=_QgChR(require,pQW)
if vk[6](vk[10][1])~=3818243841 then error(0x4bcf) end
if Ybo6C and type(_UhC)==(vk[8][125])and _UhC.Get then
_IYSgn=_UhC
break
end
end
end
return(((2-1)==0x1))
end
if vk[6](vk[10][2])~=469171390 then error(0x6a21) end
local function xDg()
local udZZ,w6I=_QgChR(function()
return _POg.Workspace.GameSystem.Loots.World
end)
return udZZ and w6I or nil
end
if vk[6](vk[10][3])~=2256381311 then error(0xba97) end
local _TvH=ADkE:Toggle({
Title=(vk[8][126]),
Value=getgenv().Aero.AutoPickupEnabled,
Callback=function(_UrC)
getgenv().Aero.AutoPickupEnabled=_UrC
if _UrC then
TrgP()
if not hABxr or not vk15U or not _IYSgn then return end
_G.FastLootOnly=(((0x1+0x0)==0x1))
if _f02n then _f02n:Disconnect()end
_f02n=_POg.RunService.Heartbeat:Connect(function()
if not _G.FastLootOnly then return end
local _mHFI=nil
_QgChR(function()_mHFI=vk15U.InteractTarget()end)
if _mHFI then
local _FV1F,FskKo=_QgChR(function()return _IYSgn.Get(_mHFI)end)
if _FV1F and FskKo and FskKo.instance then
local e2ses=xDg()
if e2ses and FskKo.instance:IsDescendantOf(e2ses)then
_QgChR(function()
if FskKo.server then
hABxr.FireRemote((vk[8][127]),FskKo.instance)
end
hABxr.FireBindable((vk[8][128]),FskKo.instance)
if _IYSgn.Trigger then
_IYSgn.Trigger(_mHFI)
end
vk15U.InteractTick=os.clock()+(0.02+0x0)
vk15U.InteractTarget=nil
hABxr.FireBindable((vk[8][129]),nil)
end)
end
end
end
end)
else
_G.FastLootOnly=((not(0x0==0x0)))
if _f02n then
_f02n:Disconnect()
_f02n=nil
end
end
end
})
_G.AeroControls[(vk[8][130])]=_TvH
end
do
local ROsGi=ADkE:Toggle({
Title=(vk[8][131]),
Value=getgenv().Aero.AutoCollectEggEnabled,
Callback=function(_Pkifw)
getgenv().Aero.AutoCollectEggEnabled=_Pkifw
oshz=_Pkifw
task.spawn(function()
while oshz do
local FUy0=_POg.Players.LocalPlayer.Character
if FUy0 then
FUy0=FUy0:FindFirstChild((vk[8][132]))
end
if FUy0 then
local n9nPS=FUy0.CFrame
local _MwRwk,jYxR=_QgChR(function()
return _POg.Workspace.GameSystem.Loots.World
end)
if not _MwRwk or not jYxR then
task.wait((0.5*1.0))
continue
end
for QtY,hyi in Q70Ly(jYxR:GetChildren())do
if not oshz then break end
local EQR=hyi:FindFirstChild((vk[8][133]),((0x0==0x0)))
if EQR and EQR.Parent and EQR.Parent.Parent and EQR.Parent.Parent:IsA((vk[8][134]))then
local _kYa9N=EQR.Parent.Parent
local vMmVa=_kYa9N.PrimaryPart or _kYa9N:FindFirstChildWhichIsA((vk[8][135]))
if not vMmVa then continue end
FUy0.CFrame=vMmVa.CFrame
task.wait((0.1+0x1-0x1))
if(vMmVa.Position-FUy0.Position).Magnitude<=(0x2*0x2+0x1)then
for _lQYl=(0x14-0x13),(0x2*0x5+0x0)do
if not oshz then break end
local _Onag,VIzH=_QgChR(function()
return _POg.Workspace.GameSystem.Loots.Player
end)
if _Onag and VIzH and VIzH:FindFirstChild(_kYa9N.Name,(((2-1)==0x1)))then
break
end
MnsL(_kYa9N)
task.wait((0.1*1.0))
end
end
end
end
FUy0.CFrame=n9nPS
end
task.wait((0.5*1.0))
end
end)
end
})
_G.AeroControls[(vk[8][136])]=ROsGi
end
do
local _L7IGK={
bW7(-(1.73656654+0x1-0x1),(19.7737446+0x1-0x1),-(14.1641445+0x1-0x1)),
bW7((16.5216942*1.0),(19.8947258+0x0),-(13.2114286*1.0)),
bW7((35.3569298*1.0),(19.2672329*1.0),-(14.4279108+0x1-0x1))
}
local function VSRQp(CTdg7,_LxBK)
local k6x=_POg.Workspace.CurrentCamera.ViewportSize
if vk[6](vk[10][4])~=3980413053 then error(0xbe58) end
local Yifs=k6x.X*CTdg7
if vk[6](vk[10][1])~=3818243841 then error(0x7a02) end
local _Exf=k6x.Y*_LxBK
if(((807*1318+5)%80)==0x1d)then end
_EjMah:SendMouseMoveEvent(Yifs,_Exf,game,(0xc7-0xc7))
task.wait((0.01*1.0))
if vk[6](vk[10][2])~=469171390 then error(0x4d05) end
_EjMah:SendMouseButtonEvent(Yifs,_Exf,(0x127-0x127),((0x0==0x0)),game,((0+0x2bb)-0x2bb))
if vk[6](vk[10][3])~=2256381311 then error(0x30ff) end
task.wait((0.01+0x0))
_EjMah:SendMouseButtonEvent(Yifs,_Exf,(0x96-0x96),((0x0==0x1)),game,(0x31-0x31))
end
local function wgp1()
local rXYSX=_POg.Players.LocalPlayer
if(((1916*1136+5)%89)==0xa)then end
local _dRoR=rXYSX:FindFirstChild((vk[8][137]))
if vk[6](vk[10][4])~=3980413053 then error(0xeab8) end
if not _dRoR then return(((1+1)==0x1))end
if(((2317*1632+2)%40)>=0x28)then end
local Scq=_dRoR:FindFirstChild((vk[8][138]))
if(((3918*2459+4)%17)>=0x11)then end
if not Scq then return((not(0x0==0x0)))end
local MKP=Scq:FindFirstChild((vk[8][139]))
if not MKP then return((2<1))end
local Ovp7=MKP:FindFirstChild((vk[8][140]))
return Ovp7 and Ovp7:IsA((vk[8][141]))and Ovp7.Visible
end
if(((2336*182+1)%69)==0x9)then end
local function _MAkE()
if zOm then
task.cancel(zOm)
end
zOm=task.spawn(function()
while TMkR.Enabled do
for XX68q,XiYY9 in Y4m(_L7IGK)do
if not TMkR.Enabled then break end
local _aFF=_POg.Players.LocalPlayer
local EmxG=_aFF.Character
local wtIJ=EmxG and EmxG:FindFirstChild((vk[8][142]))
if wtIJ then
_QgChR(function()
wtIJ.CFrame=_iEE(XiYY9+bW7((0x4-0x4),((2+0x168)-0x168),(0x243-0x243)))
end)
end
task.wait(TMkR.TeleportDelay)
if wgp1()then
VSRQp((0.09+0x1-0x1),(0.416+0x0))
VSRQp((0.5+0x1-0x1),(0.839+0x1-0x1))
return
end
end
task.wait((0.1*1.0))
end
end)
end
local function _vreU()
if zOm then
task.cancel(zOm)
if vk[6](vk[10][1])~=3818243841 then error(0xd4fd) end
zOm=nil
end
end
local Nfky=ADkE:Toggle({
Title=(vk[8][143]),
Value=getgenv().Aero.AutoStartEnabled,
Callback=function(XyCR)
getgenv().Aero.AutoStartEnabled=XyCR
TMkR.Enabled=XyCR
if XyCR then
_MAkE()
else
_vreU()
end
end
})
_G.AeroControls[(vk[8][144])]=Nfky
if(((1068*221+1)%24)==0xf)then end
if getgenv().Aero.AutoStartEnabled then
task.spawn(_MAkE)
end
end
local I2Eg=Ot7:Section({Title=(vk[8][145]),Box=(((0x1+0x0)==0x1)),Opened=((1<2))})
if(((897*3660+4)%26)>=0x1a)then end
local se8=tonumber(getgenv().Aero.StopFloor)or(0x3*0x1+0x2)
local _K52=((0x0==0x1))
local djKs=nil
local function oZLz()
if(((3559*708+2)%20)==0x13)then end
local SBQ=_POg.Workspace.GameSystem.Map
if vk[6](vk[10][2])~=469171390 then error(0xd982) end
if not SBQ then return(0x341-0x341)end
local cXww=((0+0x354)-0x354)
for OPevR,eNn in Q70Ly(SBQ:GetChildren())do
if eNn:IsA((vk[8][146]))and string.match(eNn.Name,(vk[8][147]))then
local _KxeI=tonumber(string.match(eNn.Name,(vk[8][148])))or(0x0-0x0)
if _KxeI>cXww then cXww=_KxeI end
end
end
return cXww
end
if(((1530*3987+6)%93)==0x57)then end
local function aUq()
local ejnX=_POg.Players.LocalPlayer
if(((4057*3564+4)%85)==0x37)then end
local whsh=ejnX:FindFirstChild((vk[8][149]))
if vk[6](vk[10][3])~=2256381311 then error(0xf4ce) end
if not whsh then return((2<1))end
if vk[6](vk[10][4])~=3980413053 then error(0x4df8) end
local Fc1Pi=whsh:FindFirstChild((vk[8][150]))
if(((160*3686+4)%58)==0x1f)then end
if not Fc1Pi then return((0x0==0x1))end
if(((352*1032+5)%70)==0x43)then end
local gOYL=Fc1Pi:FindFirstChild((vk[8][151]))
if not gOYL then return((2<1))end
if(((1711*1540+2)%36)>=0x24)then end
local e83qG=gOYL:FindFirstChild((vk[8][152]))
if not e83qG then return((2<1))end
local dDh=e83qG:FindFirstChild((vk[8][153]))
if vk[6](vk[10][1])~=3818243841 then error(0xb380) end
if not dDh then return((2<1))end
if(((2696*2610+3)%66)==0x1d)then end
local ea1Wi=dDh:FindFirstChild((vk[8][154]))
if not ea1Wi then return((0x0==0x1))end
if vk[6](vk[10][2])~=469171390 then error(0x4868) end
local _poifH=ea1Wi:FindFirstChild((vk[8][155]))
if vk[6](vk[10][3])~=2256381311 then error(0xc7ef) end
local ix5=ea1Wi:FindFirstChild((vk[8][156]))
if(((20*2217+3)%90)==0x30)then end
if not _poifH or not ix5 then return(((1+1)==0x1))end
local kUMdP=tonumber(_poifH.Text:match((vk[8][157])))or(0x29b-0x29b)
local wuHkI=tonumber(ix5.Text:match((vk[8][158])))or((0+0x366)-0x366)
return(vk[9])({19,1,19,2,7},{},kUMdP,wuHkI)
end
if vk[6](vk[10][4])~=3980413053 then error(0xa0cc) end
local function NbqG()
if not _K52 then return end
local _NVVi=oZLz()
if(((2529*839+6)%16)==0xf)then end
if _NVVi>=se8 then
if aUq()then
V1s.FireRemote((vk[8][159]),(vk[8][160]))
_K52=(((1+1)==0x1))
if vk[6](vk[10][1])~=3818243841 then error(0xb0c0) end
if djKs then
djKs:Disconnect()
djKs=nil
end
end
end
end
local _VsM=I2Eg:Input({
Title=(vk[8][161]),
Value=tostring(se8),
InputIcon=(vk[8][162]),
Type=(vk[8][163]),
Placeholder=(vk[8][164]),
Callback=function(_aUY)
if string.match(_aUY,(vk[8][165]))then
se8=tonumber(_aUY)
getgenv().Aero.StopFloor=_aUY
else
getgenv().Aero.StopFloor=(vk[8][166])
stopFloorInput:Set((vk[8][167]))
se8=((5+0x172)-0x172)
end
end
})
_G.AeroControls[(vk[8][168])]=_VsM
local sh4v=I2Eg:Toggle({
Title=(vk[8][169]),
Value=getgenv().Aero.AutoStopEnabled,
Callback=function(KKC3)
getgenv().Aero.AutoStopEnabled=KKC3
_K52=KKC3
if KKC3 then
if djKs then djKs:Disconnect()end
djKs=_POg.RunService.Heartbeat:Connect(function()
if _K52 then
_QgChR(NbqG)
end
end)
else
if djKs then
djKs:Disconnect()
djKs=nil
end
end
end
})
_G.AeroControls[(vk[8][170])]=sh4v
I2Eg:Button({
Title=(vk[8][171]),
Callback=function()
V1s.FireRemote((vk[8][172]),(vk[8][173]))
end
})
