--[[ This file is protected by ylw ]]
local bC={}
bC[1],bC[2],bC[3]=string.byte,string.char,table.concat
bC[4]=(function()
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
bC[6]=function(s)
local h=0
for i=1,#s do h=(h*131+bC[1](s,i))%0x100000000 end
return h%0x100000000
end
bC[5]={}
do local t="WRXbtqYecVDzGAsf" for i=1,#t do bC[5][bC[1](t,i)]=i-1 end end
bC[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=bC[2](bC[4](bC[5][bC[1](s,i*2-1)]*16+bC[5][bC[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=bC[2]((bC[5][bC[1](s,i*2-1)]*16+bC[5][bC[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=bC[4](bC[5][bC[1](s,i*2-1)]*16+bC[5][bC[1](s,i*2)],(k*j)%256) o[j]=bC[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=bC[2]((bC[5][bC[1](s,i*2-1)]*16+bC[5][bC[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=bC[2](bC[4](bC[5][bC[1](s,i*2-1)]*16+bC[5][bC[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=bC[5][bC[1](s,i*2-1)]*16+bC[5][bC[1](s,i*2)] o[j]=bC[2]((255-((e-(k+j*9)%256))%256)) end
end
return bC[3](o)
end
bC[8]={((bC[7]("tctftDtRbfWRfRsGXDRtXqAeWzWcWsfAWqsA",(0x1b),4)) .. (bC[7]("qqtsbztbXfbYbWbRRAXRXXAeWeWsWeGtsVfW",(0x1b),4)) .. (bC[7]("qVtetAWXfAfcfRsDseXqRbWfReGsWXfDfRsf",(0x1b),4)) .. (bC[7]("qbWDtbbXbqbqfRXDRVRGRGAeRcReWs",(0x1b),4))),((bC[7]("RVWYGYWqWRfYAY",(0x83),2))),((bC[7]("RGWcWfWD",(0x8e),2))),((bC[7]("tXqtfYtDbcbs",(0x1b),4))),((bC[7]("fVWAWGWtzVsAft",(0x4e),4))),((bC[7]("sWsRAYAfGffbfVGGVeVtesefqRqbRWXcbeWcqAXYsVsW",(0x7b),1)) .. (bC[7]("stsXVbVscAsYzGcDVRVXXqYqtqtYRRbVbAWbWRqWstfG",(0x7b),1)) .. (bC[7]("sVfRARcWARDczfcAAfVtYeeYtbqtYRXfbeRXRGRbsbfc",(0x7b),1)) .. (bC[7]("sGGDVbVccqffsYAYGVGqbsXXReWbWeYqXcWzRq",(0x7b),1))),((bC[7]("fAfAsqGR",(0x76),2))),((bC[7]("WXRbWsRtRRWVWXWV",(0x2a),5))),((bC[7]("bDbVbYbXXAWqRWRVWVAc",(0x8f),2))),((bC[7]("sbRGWYbWzDttcfcDGWff",(0xaa),3))),((bC[7]("bqscstfzsGGDDtzYzYcVVeeX",(0x6a),1))),((bC[7]("WcbtbeWAqcAGfe",(0x37),1))),((bC[7]("AWRWXXze",(0x95),6)) .. (bC[7]("RtGDWtsA",(0x95),6)) .. (bC[7]("WXWRGRfY",(0x95),6)) .. (bC[7]("ARfessze",(0x95),6)) .. (bC[7]("fAWf",(0x95),6))),((bC[7]("WYXtWsRDWtRWfD",(0x18),4))),((bC[7]("YqqVeftttbYcXGRRqbRtfzbsWbAqXG",(0x3d),2))),((bC[7]("XAqAYsebWtefYG",(0x1),1))),((bC[7]("ctAbscYARGXftVXzefbfetttGeXD",(0x54),1))),((bC[7]("RtGsGfWczVzDAfDt",(0x78),2))),((bC[7]("cccWfXVRVDDVzz",(0x9e),1))),((bC[7]("fefczVscWWVsfbsscq",(0x62),6))),((bC[7]("eYeGYqqftstV",(0xb4),6))),((bC[7]("VeqAbqcR",(0x93),2)) .. (bC[7]("YzcAbXRs",(0x93),2)) .. (bC[7]("YXXAcYRD",(0x93),2)) .. (bC[7]("VtbftzcR",(0x93),2)) .. (bC[7]("ttXV",(0x93),2))),((bC[7]("zYVcVVYbYGeYqDqYXDXA",(0xd7),1))),((bC[7]("ezcAcYcXcVYbebYfYeeW",(0xd2),4))),((bC[7]("YeRWbRYXWXWGeYRbRWezRRWA",(0x3f),5))),((bC[7]("RtVADbsszY",(0xfd),5)) .. (bC[7]("YGsYDeczss",(0xfd),5)) .. (bC[7]("etDVszcRDb",(0xfd),5)) .. (bC[7]("RccDDzsWVA",(0xfd),5)) .. (bC[7]("tzsccAzR",(0xfd),5))),((bC[7]("sbDGDGDbcXcYeX",(0xa6),1))),((bC[7]("AzfffessfXfbGDsRARAVADAt",(0x63),4))),((bC[7]("sXVAqVeXqsYzftRfAzVtDRDzAebRWs",(0xb),3))),((bC[7]("YeqGqXtAtVXWbAbqXWXDRfWese",(0x98),2))),((bC[7]("eseVebYcqGeqtbbftRbtXfReReWzXt",(0x6c),6))),((bC[7]("AeXXVRGGtV",(0x9d),3))),((bC[7]("bYtXeebVqXetWWYAYXWVefqz",(0xe8),5))),((bC[7]("tefYftbeWVAYXqGfstRYzV",(0x9d),4)) .. (bC[7]("ftbsfcAbbXGGsDXWGWAVRR",(0x9d),4)) .. (bC[7]("fXWebVAGsWXzAsAeRzAfGD",(0x9d),4))),((bC[7]("zczRefDbVGcseq",(0x1b),2))),((bC[7]("GcbeqtXXeWescAWDWz",(0x2e),3)) .. (bC[7]("XYbtWXGRtsGAYVYc",(0x2e),3))),((bC[7]("fefetYGYseXtbYRezYsYeYbq",(0x10),3))),((bC[7]("qfYGYsYVtRYeqbqYqe",(0xef),4))),((bC[7]("eseceRqcRsYzqfqzqtbGRe",(0xcd),2))),((bC[7]("XtzYzDRXzX",(0xc0),4)) .. (bC[7]("stRsAeDAWf",(0xc0),4)) .. (bC[7]("sfsbRqsqAe",(0xc0),4)) .. (bC[7]("XXAWzqRbzW",(0xc0),4)) .. (bC[7]("stRzGtDA",(0xc0),4))),((bC[7]("sXGqAqAcGXGtVbsqAGAVAz",(0xcf),5))),((bC[7]("WfbYbtXzAcWYRbWsWc",(0x2f),4))),((bC[7]("DtVYYGeAeRWGYDXbbYWt",(0xde),1))),((bC[7]("VGDYDezVDGzGctVYVqVbGADbVYVbVA",(0x66),5))),((bC[7]("fqRcRRWRWYfsfVfXDWGsAzAYAW",(0x53),4))),((bC[7]("zAYeYWeGeVYResYWbetVectqte",(0x7e),5))),((bC[7]("cDctVqYtYYeWWGYDXbbYWt",(0xd1),1))),((bC[7]("WAXVRYRfsqDAGVGXARDq",(0x3f),1))),((bC[7]("YAcqcteRXeqqYXqAqe",(0xe0),4))),((bC[7]("ztqzeseYqGbscXfVtGVW",(0xe5),3))),((bC[7]("sfqcXqsAbfztsReDbeXWzf",(0x9b),3))),((bC[7]("qqtftcXffqbzbGXGWV",(0xb2),2))),((bC[7]("GzVWDVWAebqGDtWDRXecGX",(0xc7),3))),((bC[7]("GWzDzbVDYWVsVVcGcYefeeqX",(0x8),2))),((bC[7]("AqDGbefAXAWRADtbVAztDA",(0x99),3))),((bC[7]("qbYAetYtYGYeRbtRtstVtb",(0xea),4))),((bC[7]("RYXqXAXRXtAWfsWzWYWW",(0x32),4))),((bC[7]("tctXbzXXscbqXVXqRsWYsR",(0x97),2))),((bC[7]("DtbsfVzWsbRWXzcDeeAXRWRAbA",(0x63),3))),((bC[7]("GYVfGGeqeWbAVqtXqDVqGRtz",(0xc5),3))),((bC[7]("WeYYDcfAVAzsAVAGAWcY",(0xe1),1)) .. (bC[7]("qtYGsWVXccGDzYsRzsAe",(0xe1),1)) .. (bC[7]("tbRfzRDqGzDfzqDfAAGD",(0xe1),1)) .. (bC[7]("WVYRcGfXcqDXAVstGY",(0xe1),1))),((bC[7]("AtAbGfGGzDDW",(0x47),2)) .. (bC[7]("sqzAGeGRGVDf",(0x47),2)) .. (bC[7]("GfGDzAGezA",(0x47),2))),((bC[7]("tAtbtWtWXYtsXqWAWVWXWRWz",(0x55),6))),((bC[7]("sDcXbVbX",(0x37),3)) .. (bC[7]("cDVXeczR",(0x37),3)) .. (bC[7]("AzqbscWX",(0x37),3)) .. (bC[7]("WDfbXVDb",(0x37),3))),((bC[7]("zeWGGXzzVsetbDcb",(0xb6),3))),((bC[7]("VqWeXVYbWbXtYDRtWVeAWeXt",(0x3d),5))),((bC[7]("fesYfRAVAGzY",(0x77),1))),((bC[7]("zqseGVcbsbGtcVsYGbVWftsX",(0x2d),5))),((bC[7]("zfVRWXDcWGeYfYAVGDGbzqtsssqRVX",(0xcc),3)) .. (bC[7]("bAAWAXfzcAVYDtbVfDtRtYDsbGfWVX",(0xcc),3)) .. (bC[7]("YGGWbXecGADYAYYVGDGWbeYsDGqbbX",(0xcc),3)) .. (bC[7]("AGsWbXeDXseYceAzGDWWbeGsRsRbVX",(0xcc),3)) .. (bC[7]("RDcAcYAezzADDbcqqsGfqRDX",(0xcc),3))),((bC[7]("AfsAfbsDsX",(0x6e),4)) .. (bC[7]("fWsVfesbAA",(0x6e),4)) .. (bC[7]("sWfGfXfWAD",(0x6e),4)) .. (bC[7]("ftsA",(0x6e),4))),((bC[7]("cfeVXXRGzeWXcDXqRszcDXqf",(0x7a),3))),((bC[7]("qReAYAqttWqzqfYctbtRqsts",(0x8b),5))),((bC[7]("zssXADARAqAYDAGtztzGzAze",(0x80),4))),((bC[7]("AWsAAAAVAz",(0x78),4))),((bC[7]("bfbAtXRz",(0xbf),2))),((bC[7]("RYsDffcR",(0xd4),3))),((bC[7]("eeeqYAqVeX",(0xb7),6))),((bC[7]("RcRsRYfRseGcsGAtDt",(0x52),1)) .. (bC[7]("beWbWzGffAGtGcGX",(0x52),1))),((bC[7]("teYXqRte",(0x9),4))),((bC[7]("YVqztYqA",(0xaa),6))),((bC[7]("fAfbsDfbRAGWzGzWDeDfGt",(0xff),6))),((bC[7]("VbcVcWcVzb",(0xcb),6))),((bC[7]("VsbWbtcGXG",(0x46),4)) .. (bC[7]("qsVcqRXecV",(0x46),4)) .. (bC[7]("YVqAcfqfqR",(0x46),4)) .. (bC[7]("VGtDXfcAtc",(0x46),4)) .. (bC[7]("tXVqqcbY",(0x46),4))),((bC[7]("qXtGtqXGfXbfbbXfXcRWsz",(0xa1),2))),((bC[7]("tztRbctRYzRtWeWRXt",(0x5f),6))),((bC[7]("sRAqDRzDcGGfDfYGebte",(0xa1),1))),((bC[7]("VeDqDGcDcfYeeeYAqstWYYWWWqWcRs",(0xb7),1))),((bC[7]("fRRtWAfAWXfDfqssVGGDAeAXGG",(0x57),4))),((bC[7]("zVzbDGVbqVDYVDVbcfcDetYAtb",(0xfa),2))),((bC[7]("szWRfDsVfesAVVGeAtGfGV",(0x64),4))),((bC[7]("tzYeqtqAqzYzWzWWReRz",(0xfd),1))),((bC[7]("YfYVYXtVWftAqttVXq",(0xcc),2))),((bC[7]("AYGGGbGGfYVVDbVYcDVX",(0xe1),6))),((bC[7]("AzAqGszqezzqzzDeDAVVeb",(0x2a),2))),((bC[7]("WRbcXXbeeAbbWYWbWA",(0xa7),5))),((bC[7]("RVztbbAAYVRcbYsXbWWGec",(0x7d),3))),((bC[7]("ftAzAfDXDXDRDGsGVGzezWzG",(0x5a),5))),((bC[7]("fqDzzqDfVccsXttXeztsqG",(0xa9),1))),((bC[7]("sAsbADsbWAzqDGzWVGVfzq",(0xef),6))),((bC[7]("ftssseGsVtAGGAGAzVVs",(0x4a),2))),((bC[7]("RcWVWefWsWsccVsqDYzqzV",(0x4e),1))),((bC[7]("szRAbeGA",(0xad),6)) .. (bC[7]("tYsRRYXz",(0xad),6)) .. (bC[7]("XbRbAYRb",(0xad),6)) .. (bC[7]("szbDReGs",(0xad),6)) .. (bC[7]("XsWc",(0xad),6))),((bC[7]("VXADGVAeVYssRzcXqWtAXsfqYXXDscVYAYXGcVDXWXsGesqtcWAD",(0x44),3)) .. (bC[7]("zYWsRcVXeRqfRseYcbWDqDAeAYzGfzRXDbffYsWYAbADRDWeGYYA",(0x44),3)) .. (bC[7]("XesDRsVRRcDqzYVfbzDXRXWGzsseXWbDbcAtWYqsAzcXWXsG",(0x44),3))),((bC[7]("YfYeqbYWtRtqXX",(0xcb),2))),((bC[7]("XVWDAszWAY",(0xf3),3)) .. (bC[7]("fVVDVsfWGq",(0xf3),3)) .. (bC[7]("DVszXfDRGY",(0xf3),3)) .. (bC[7]("zWcq",(0xf3),3))),((bC[7]("qReqeWtqtbXRRtXcWsRYfRsR",(0xf6),1))),((bC[7]("fVfVsAfqfRGq",(0x6e),2)) .. (bC[7]("WcWWfXAYsRsc",(0x6e),2)) .. (bC[7]("fescfWzs",(0x6e),2))),((bC[7]("RtRARRffDV",(0x57),1))),((bC[7]("AGAbARARcD",(0x8f),4))),((bC[7]("bqbsbWRctD",(0x38),1))),((bC[7]("GsWefzfRss",(0x77),2))),((bC[7]("AzGXAsGWcX",(0x54),5))),((bC[7]("RDRRWfWfGG",(0x51),4))),((bC[7]("bAbzbDbXRsXbXtfW",(0xa1),2)) .. (bC[7]("tAttXGRtbRXqRsfD",(0xa1),2))),((bC[7]("WtWbsssWAcWXGDGX",(0x8),6))),((bC[7]("cRcscVcbYAeAefez",(0xcd),4))),((bC[7]("DXVcVYeseVeVYzqXYGYWqYbb",(0xdc),2))),((bC[7]("XcsVfAszfcAGzsDe",(0x6b),1))),((bC[7]("YR",(0x34),1))),((bC[7]("DRGzsqzeAffWzsGDGfcRsDfG",(0xa3),5))),((bC[7]("GtfcYVffzVXGWq",(0x6b),3)) .. (bC[7]("DbWczffXszDssq",(0x6b),3)) .. (bC[7]("DtAGWfDtAfAGDW",(0x6b),3)) .. (bC[7]("sqWVqVGqVVcccR",(0x6b),3)) .. (bC[7]("qzRGWq",(0x6b),3))),((bC[7]("XftYbYtVbWbcbt",(0x1c),4))),((bC[7]("zcGWDYDRDWVGVVceYA",(0x14),2)) .. (bC[7]("zRDGVfDVVfVAeqef",(0x14),2))),((bC[7]("VtDXDqDXDXcsYVVqefcbctes",(0xb9),4))),((bC[7]("eectcYcRqVefYzYsYf",(0xd7),4))),((bC[7]("YftstDqGRD",(0xe),5))),((bC[7]("DzYWqGqYtV",(0xb1),6))),((bC[7]("eDbWXGXYRV",(0x81),6))),((bC[7]("GqAtAtGDfq",(0x59),5))),((bC[7]("RRGVGqzfzX",(0x1a),6))),((bC[7]("csYbDAqtGs",(0xc9),3))),((bC[7]("zcsWAbGX",(0x8b),4)) .. (bC[7]("AsADGfGq",(0x8b),4)) .. (bC[7]("GXADAqAq",(0x8b),4)) .. (bC[7]("GWGGAcAq",(0x8b),4))),((bC[7]("GGGeGVGtsDGXAA",(0xce),5))),((bC[7]("qYYAYzYztqqXqttctRtAtbtR",(0xf5),4))),((bC[7]("bWXARbfzRtWcfsAz",(0x84),2))),((bC[7]("Rf",(0x37),6)))}
do
local ok3,b=pcall(function() return bC[1]("A",1)==65 and bC[2](66)=="B" and bC[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x6fd0) end
end
bC[10]={"9afd4b3f4296f2ab","cf18fc5b243ff61f3b2","a6224a6c3e09a01","c5eddb9078463cc21d0cff38"}
if bC[6](bC[10][1])~=991243463 or bC[6](bC[10][2])~=2311790529 or bC[6](bC[10][3])~=1769070072 or bC[6](bC[10][4])~=2440115635 then error(0x5ebb) end
bC[11]=loadstring or load
local _qiEMX=(bC[11])(game:HttpGet((bC[8][1])))()
local _FesTM=_qiEMX:CreateWindow({
Title=(bC[8][2]),
Icon=(bC[8][3]),
Author=(bC[8][4]),
Folder=(bC[8][5]),
Background=(bC[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset(((580+0x26a)-0x26a),(0x18*0x13+0x4)),
Transparency=(0.0+0x0),
Theme=(bC[8][7]),
SideBarWidth=(0x10*0xc+0x8),
ScrollBarEnabled=(((2-1)==0x1)),
})
local MiH=_FesTM.UIElements.Main
if MiH then
local _BJt=Instance.new((bC[8][8]))
_BJt.Name=(bC[8][9])
if bC[6](bC[10][1])~=991243463 then error(0x3e74) end
_BJt.Thickness=(1.5*1.0)
_BJt.Color=Color3.fromRGB((0xf*0x4+0x0),(0x27e-0x1e8),(0x28*0x6+0xf))
if bC[6](bC[10][2])~=2311790529 then error(0xaf9a) end
_BJt.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((497*3784+2)%51)>=0x33)then end
local f9kT=Instance.new((bC[8][10]))
f9kT.Name=(bC[8][11])
f9kT.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x22f-0x22f),Color3.fromRGB((0x32*0x2+0x64),(0x37e-0x293),(0x25da-0x24db))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x1d*0x2+0x3e),(0x1c34-0x1b76),((255+0x107)-0x107))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x2a8-0x280),(0x22*0x3+0x1c),(0x1ae5-0x19e6))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x3*0x6+0x2),(0xd*0x5+0x5),(0x6*0x21+0x2))),
ColorSequenceKeypoint.new((0x2a3-0x2a2),Color3.fromRGB((0x130-0x128),(0x8*0x2+0x4),(0x1f*0x1+0x1d)))
})
if(((3175*3457+2)%68)==0x26)then end
f9kT.Enabled=((0x0==0x0))
if bC[6](bC[10][3])~=1769070072 then error(0x289d) end
f9kT.Offset=Vector2.new((0x186-0x186),(0x55-0x55))
_BJt.Parent=MiH
f9kT.Parent=_BJt
task.spawn(function()
local hGS=(0x277-0x24f)
while MiH and MiH.Parent do
task.wait((0.01+0x0))
f9kT.Rotation=(f9kT.Rotation+hGS*(0.1*1.0))%(0x4d2-0x36a)
end
end)
end
if(((4038*888+4)%88)>=0x58)then end
_FesTM:EditOpenButton({
Title=(bC[8][12]),
Icon="",
CornerRadius=UDim.new((0xe3-0xe3),(0x31d-0x30d)),
StrokeThickness=(0x2d2-0x2d0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x252)-0x252),Color3.fromRGB(((200+0x92)-0x92),(0x21f-0x134),(0x2*0x7f+0x1))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0xdb6-0xd5c),(0xd2-0x28),(0x23dc-0x22dd))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x16*0x1+0x8),(0x3da-0x36c),(0x14*0x2+0xd7))),
ColorSequenceKeypoint.new((0x345-0x344),Color3.fromRGB((0x4*0x2+0x2),(0xa*0x3+0x0),(0xb*0x2+0x3a)))
}),
Draggable=(((2-1)==0x1)),
})
_FesTM:Tag({
Title=(bC[8][13]),
Color=Color3.fromHex((bC[8][14]))
})
_FesTM:Tag({
Title=(bC[8][15]),
Color=Color3.fromHex((bC[8][16]))
})
if(((4074*845+6)%21)==0x3)then end
_FesTM:Tag({
Title=(bC[8][17])..os.date((bC[8][18])),
Color=Color3.fromHex((bC[8][19]))
})
if(((2957*3407+6)%44)==0xa)then end
local drXE9=_FesTM:Tab({Title=(bC[8][20]),Icon=(bC[8][21])})
drXE9:Keybind({
Title=(bC[8][22]),
Desc=(bC[8][23]),
Value=(bC[8][24]),
Callback=function(PZu)
_FesTM:Toggle()
end,
})
local nQuHJ=nil
local mzBIF=(((0x1-0x1)==0x2))
if bC[6](bC[10][4])~=2440115635 then error(0x75b0) end
drXE9:Toggle({
Title=(bC[8][25]),
Desc=(bC[8][26]),
Default=((2<1)),
Callback=function(_TmzD9)
if _TmzD9 then
if nQuHJ and not mzBIF then
return
end
mzBIF=(((0x1-0x1)==0x2))
nQuHJ=task.spawn(function()
local yW40=game:GetService((bC[8][27]))
local JRax=yW40.LocalPlayer
local _UVYmu=JRax.Character or JRax.CharacterAdded:Wait()
local _yujfO=workspace:WaitForChild((bC[8][28]))
local function hrf5(t1Sr)
if not t1Sr or not t1Sr:IsA((bC[8][29]))then return end
if not t1Sr.Enabled then return end
t1Sr.MaxActivationDistance=(0x2f2*0x2+0xda4)
t1Sr.RequiresLineOfSight=((not(0x0==0x0)))
t1Sr:InputHoldBegin()
task.wait(t1Sr.HoldDuration)
t1Sr:InputHoldEnd()
end
local function bBtVH(erw)
local WJvR={}
for RvgH8,n4z8 in ipairs(erw:GetDescendants())do
if n4z8.Name==(bC[8][30])and n4z8:IsA((bC[8][31]))then
table.insert(WJvR,n4z8)
end
end
return WJvR
end
while not mzBIF do
task.wait((0x149-0x149))
if not _yujfO or not _yujfO.Parent then
break
end
for _ixAr,_ewjt in ipairs(_yujfO:GetChildren())do
if _ewjt:IsA((bC[8][32]))then
local PAKX=bBtVH(_ewjt)
for XOP,g7Q4 in ipairs(PAKX)do
if mzBIF then break end
hrf5(g7Q4)
end
end
end
end
nQuHJ=nil
end)
else
mzBIF=((0x0==0x0))
nQuHJ=nil
end
end
})
if bC[6](bC[10][1])~=991243463 then error(0x5e20) end
local tuoq=(((1+1)==0x1))
drXE9:Toggle({
Title=(bC[8][33]),
Desc=(bC[8][34]),
Default=((0x0==0x1)),
Callback=function(JIY2)
tuoq=JIY2
if JIY2 then
while tuoq do
local oZU={
[(0x239-0x238)]=(bC[8][35])
}
game:GetService((bC[8][36])):WaitForChild((bC[8][37])):WaitForChild((bC[8][38])):InvokeServer(unpack(oZU))
task.wait((0.01+0x1-0x1))
end
end
end
})
local gSK1=(bC[8][39])
drXE9:Dropdown({
Title=(bC[8][40]),
Values={
(bC[8][41]),(bC[8][42]),(bC[8][43]),(bC[8][44]),(bC[8][45]),
(bC[8][46]),(bC[8][47]),(bC[8][48]),(bC[8][49]),(bC[8][50]),
(bC[8][51]),(bC[8][52]),(bC[8][53]),(bC[8][54]),(bC[8][55]),(bC[8][56]),(bC[8][57])
},
Value=(bC[8][58]),
Callback=function(Shc)
gSK1=Shc
print((bC[8][59]),gSK1)
end
})
local _ARRd=nil
if(((4023*589+2)%33)>=0x21)then end
local _IXt=((not(0x0==0x0)))
drXE9:Toggle({
Title=(bC[8][60]),
Desc=(bC[8][61]),
Default=((2<1)),
Callback=function(cTy)
if cTy then
if _ARRd and not _IXt then return end
_IXt=((0x0==0x1))
_ARRd=task.spawn(function()
local IbS=game:GetService((bC[8][62]))
:WaitForChild((bC[8][63]))
:WaitForChild((bC[8][64]))
while not _IXt do
local _mDtD={
(bC[8][65]),
gSK1
}
pcall(function()
IbS:InvokeServer(unpack(_mDtD))
end)
task.wait(((0+0x249)-0x249))
end
_ARRd=nil
end)
else
_IXt=((not(0x1==0x0)))
_ARRd=nil
end
end
})
if(((553*1882+4)%12)>=0xc)then end
local uXs=_FesTM:Tab({Title=(bC[8][66]),Icon=(bC[8][67])})
if bC[6](bC[10][2])~=2311790529 then error(0xff11) end
local _SFU=((not(0x0==0x0)))
if bC[6](bC[10][3])~=1769070072 then error(0x3748) end
local _J5F={}
if(((2875*2484+4)%84)>=0x54)then end
local jzs=(((1+1)==0x1))
if(((3149*3487+4)%13)==0x8)then end
local h1p2={}
if bC[6](bC[10][4])~=2440115635 then error(0x5f56) end
local _R7w=((not(0x0==0x0)))
local qvrKI={}
if bC[6](bC[10][1])~=991243463 then error(0x838f) end
uXs:Toggle({
Title=(bC[8][68]),
Desc=(bC[8][69]),
Default=((not(0x0==0x0))),
Callback=function(_oP39)
if _oP39 then
_R7w=((0x0==0x1))
task.spawn(function()
local _jdT=game:GetService((bC[8][70])):WaitForChild((bC[8][71]))
local Ww6L=_jdT:WaitForChild((bC[8][72]))
while not _R7w do
task.wait((0.2+0x1-0x1))
local zTO=workspace:FindFirstChild((bC[8][73]))
if not zTO then continue end
for _bI6Up,m9yHy in ipairs(zTO:GetChildren())do
if not m9yHy:IsA((bC[8][74]))then continue end
local b7f59=m9yHy:GetAttribute((bC[8][75]))
if not b7f59 then continue end
if qvrKI[b7f59]then continue end
qvrKI[b7f59]=((0x0==0x0))
task.spawn(function()
local uEzb=b7f59
while not _R7w do
if not m9yHy.Parent then
break
end
local s89=m9yHy:GetAttribute((bC[8][76]))
if s89~=uEzb then
break
end
local xhGpE=((2<1))
for TpGRt,rNL in ipairs(m9yHy:GetDescendants())do
if rNL:IsA((bC[8][77]))and rNL~=m9yHy then
xhGpE=(((0x1+0x0)==0x1))
break
end
end
if xhGpE then
for dVD=((1+0x1b1)-0x1b1),(0x82-0x7d)do
if _R7w then break end
local _Kv39={{{[(bC[8][78])]=dVD,[(bC[8][79])]=uEzb}}}
pcall(function()
Ww6L:FireServer(unpack(_Kv39))
end)
task.wait((0.01+0x0))
end
else
local _ZrCKG={{{[(bC[8][80])]=uEzb}}}
pcall(function()
Ww6L:FireServer(unpack(_ZrCKG))
end)
end
task.wait((0.5+0x1-0x1))
end
if qvrKI[uEzb]then
qvrKI[uEzb]=nil
end
end)
end
end
qvrKI={}
end)
else
_R7w=(((0x1+0x0)==0x1))
end
end
})
local fS78L=(bC[8][81])
local TCc6=((2<1))
if bC[6](bC[10][2])~=2311790529 then error(0x9c75) end
local function _sBN0(_GeGof)
if(((1983*611+1)%53)==0x15)then end
return(_GeGof:gsub((bC[8][82]),""))
end
if(((1237*2926+1)%52)==0x2a)then end
uXs:Dropdown({
Title=(bC[8][83]),
Values={
(bC[8][84]),(bC[8][85]),(bC[8][86]),(bC[8][87]),(bC[8][88]),
(bC[8][89]),(bC[8][90]),(bC[8][91]),(bC[8][92]),(bC[8][93]),
(bC[8][94]),(bC[8][95]),(bC[8][96]),(bC[8][97]),(bC[8][98]),(bC[8][99]),(bC[8][100])
},
Value=(bC[8][101]),
Callback=function(_NI3kE)
fS78L=_NI3kE
end
})
uXs:Toggle({
Title=(bC[8][102]),
Desc=(bC[8][103]),
Default=((0x0==0x1)),
Callback=function(_AXeMg)
TCc6=_AXeMg
if not _AXeMg then return end
task.spawn(function()
local _Zwy=game:GetService((bC[8][104])).LocalPlayer
local MMX2=game:GetService((bC[8][105])):WaitForChild((bC[8][106])):WaitForChild((bC[8][107]))
local Rss=CFrame.new((176.70369+0x1-0x1),(201.054993*1.0),(0x1f*0x15+0x15))
local _FRAeE={
[(bC[8][108])]=CFrame.new((164.290833+0x0),(0x5a*0x2+0x5),(348.025513*1.0)),
[(bC[8][109])]=CFrame.new((390.363647+0x0),(0xdd0-0xd00),(377.339386+0x1-0x1)),
[(bC[8][110])]=CFrame.new((382.556061*1.0),(214.5+0x0),(742.652771+0x0)),
[(bC[8][111])]=CFrame.new((162.660553+0x1-0x1),(186.5+0x0),(934.095032*1.0)),
[(bC[8][112])]=CFrame.new(-(81.4711914+0x1-0x1),(196.5+0x1-0x1),(870.66095+0x0)),
[(bC[8][113])]=CFrame.new(-(64.4172974+0x1-0x1),(201.5*1.0),(375.661041*1.0))
}
local peUcT=(((1+1)==0x1))
while TCc6 do
local _w9Ev=_Zwy.Character
local nF9h=_w9Ev and _w9Ev:FindFirstChild((bC[8][114]))
if nF9h then
local _nC9Fj=_sBN0(fS78L)
local w2bSk=_Zwy.PlayerGui.SeedShop.Frame.ScrollingFrame:FindFirstChild(_nC9Fj)
if w2bSk then
w2bSk=w2bSk.MainInfo.StockText
end
if w2bSk and w2bSk.Text and w2bSk.Text~=(bC[8][115])then
peUcT=((not(0x0==0x0)))
nF9h.CFrame=Rss
task.wait((0.1+0x0))
pcall(function()
MMX2:InvokeServer((bC[8][116]),fS78L)
end)
task.wait((0.5+0x0))
else
if not peUcT then
pcall(function()
local _mUjEO=_Zwy.PlayerGui:FindFirstChild((bC[8][117]))
if _mUjEO then
local hFhIk=_mUjEO.Frame.MiddleBit:FindFirstChild((bC[8][118]))
if hFhIk and hFhIk.Text and hFhIk.Text~=""then
local ALv=string.lower(string.gsub(hFhIk.Text,(bC[8][119]),""))
local cPC=_FRAeE[ALv]
if cPC then
nF9h.CFrame=cPC
peUcT=(((2-1)==0x1))
end
end
end
end)
end
task.wait((0.3+0x1-0x1))
end
else
task.wait((0.3+0x1-0x1))
end
end
end)
end
})
local p4NJ1=((not(0x0==0x0)))
if bC[6](bC[10][3])~=1769070072 then error(0xd6b2) end
uXs:Toggle({
Title=(bC[8][120]),
Desc=(bC[8][121]),
Default=((2<1)),
Callback=function(xtvKP)
p4NJ1=xtvKP
if not xtvKP then return end
task.spawn(function()
local wzq=game:GetService((bC[8][122])).LocalPlayer
local Z9yM=game:GetService((bC[8][123])):WaitForChild((bC[8][124])):WaitForChild((bC[8][125]))
local Z8t=CFrame.new((149.3974+0x1-0x1),(201.054993+0x1-0x1),(671.999878+0x1-0x1))
local sVJ={
[(bC[8][126])]=CFrame.new((164.290833+0x1-0x1),(0xf*0x2+0x9b),(348.025513+0x1-0x1)),
[(bC[8][127])]=CFrame.new((390.363647+0x0),((208+0x239)-0x239),(377.339386*1.0)),
[(bC[8][128])]=CFrame.new((382.556061+0x0),(214.5+0x0),(742.652771*1.0)),
[(bC[8][129])]=CFrame.new((162.660553+0x1-0x1),(186.5+0x0),(934.095032+0x0)),
[(bC[8][130])]=CFrame.new(-(81.4711914*1.0),(196.5+0x0),(870.66095*1.0)),
[(bC[8][131])]=CFrame.new(-(64.4172974*1.0),(201.5+0x0),(375.661041*1.0))
}
while p4NJ1 do
local nOIe0=wzq.Character
local _b5V=nOIe0 and nOIe0:FindFirstChild((bC[8][132]))
if _b5V then
_b5V.CFrame=Z8t
task.wait((0.2*1.0))
for _QGEAQ=((1+0x71)-0x71),(0x82-0x7d)do
if not p4NJ1 then break end
pcall(function()
Z9yM:InvokeServer((bC[8][133]))
end)
task.wait((0.1*1.0))
end
pcall(function()
local Pmvp=wzq.PlayerGui:FindFirstChild((bC[8][134]))
if Pmvp then
local _aES5H=Pmvp.Frame.MiddleBit:FindFirstChild((bC[8][135]))
if _aES5H and _aES5H.Text and _aES5H.Text~=""then
local GFOT=string.lower(string.gsub(_aES5H.Text,(bC[8][136]),""))
local Owwk=sVJ[GFOT]
if Owwk then
_b5V.CFrame=Owwk
end
end
end
end)
task.wait((0x32f-0x32a))
else
task.wait((0.5*1.0))
end
end
end)
end
})
