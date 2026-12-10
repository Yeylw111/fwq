--[[ This file is protected by ylw ]]
local WZk={}
WZk[1],WZk[2],WZk[3]=string.byte,string.char,table.concat
WZk[4]=(function()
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
WZk[6]=function(s)
local h=0
for i=1,#s do h=(h*131+WZk[1](s,i))%0x100000000 end
return h%0x100000000
end
WZk[5]={}
do local t="tDYbcXRseGfAVWqz" for i=1,#t do WZk[5][WZk[1](t,i)]=i-1 end end
WZk[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=WZk[2](WZk[4](WZk[5][WZk[1](s,i*2-1)]*16+WZk[5][WZk[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=WZk[2]((WZk[5][WZk[1](s,i*2-1)]*16+WZk[5][WZk[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=WZk[4](WZk[5][WZk[1](s,i*2-1)]*16+WZk[5][WZk[1](s,i*2)],(k*j)%256) o[j]=WZk[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=WZk[2]((WZk[5][WZk[1](s,i*2-1)]*16+WZk[5][WZk[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=WZk[2](WZk[4](WZk[5][WZk[1](s,i*2-1)]*16+WZk[5][WZk[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=WZk[5][WZk[1](s,i*2-1)]*16+WZk[5][WZk[1](s,i*2)] o[j]=WZk[2]((255-((e-(k+j*9)%256))%256)) end
end
return WZk[3](o)
end
WZk[8]={((WZk[7]("zbzfzXqVqffVGVGsWXAzWteYARAbAGfeAtGefRGzeVGcet",(0x70),4)) .. (WZk[7]("zfzczXqDqXqRGAVAWYVAeefWAcVbADAsRVRsRYXAXcXDez",(0x70),4)) .. (WZk[7]("ztqVzcfAWzWsVqVVWReWVRAXAeAescfWGVGzGzXfGAGfGD",(0x70),4))),((WZk[7]("DsbAtetYcsbbte",(0x2c),5))),((WZk[7]("GqGWGceR",(0x74),5))),((WZk[7]("YGbAWWbDDzYX",(0x34),4))),((WZk[7]("WWzDzqzVAWzGVR",(0x47),5))),((WZk[7]("XecGbqYsDscAXDfczzVVVRWsAGAAVeGtRzRtbXsqXDbe",(0x23),1)) .. (WZk[7]("XVcfsARRXXXqDcqYzGVfGWVWfWfqVGeDRXRARGteXVYc",(0x23),1)) .. (WZk[7]("XDXGbGsetGDtDsqXAsVVWzWqfAAVAGGsRzsfsccAXAYt",(0x23),1)) .. (WZk[7]("XcRYsARtXWcscqAqfDGWeRefzzqAWzWWstRbsW",(0x23),1))),((WZk[7]("zsqsqztb",(0x3f),6))),((WZk[7]("WVVXWVqRqszsztzA",(0x43),5))),((WZk[7]("YbYYDzDADRqqzGtYzYVD",(0x78),2))),((WZk[7]("qtWbVbVtAcffAceYsWeY",(0x26),2))),((WZk[7]("cAYWWVWzcqWDfDbDXYGcccRX",(0x41),3))),((WZk[7]("bbcscRbqzbYsYq",(0x14),4))),((WZk[7]("ebqVzceRVDWRGYWqWf",(0xb1),5)) .. (WZk[7]("etVRWWeeVGVVGtzcWc",(0xb1),5))),((WZk[7]("VRfqWqfeVcAYVY",(0x71),5))),((WZk[7]("DGXVYzsfzGGfAz",(0xc1),3)) .. (WZk[7]("VWqeeWtzDWGAbG",(0xc1),3)) .. (WZk[7]("VWDzGAzWzAqVWA",(0xc1),3))),((WZk[7]("bWbRcXbqbsbttR",(0xdc),2))),((WZk[7]("fqeDXYGzbqbWGDbWXseXYqcRVsfe",(0x32),4))),((WZk[7]("GYGWzVzAeRWXYtsR",(0xaa),1))),((WZk[7]("qVqcWqAXcRXXXz",(0xc2),1))),((WZk[7]("sGDeDecqtzYWcfbeYfXtbetb",(0x4d),5))),((WZk[7]("sscWcecW",(0x8e),5))),((WZk[7]("WeftecVGGtGGAGeVRAfzcDbW",(0x8),4))),((WZk[7]("GqGseG",(0x78),5))),((WZk[7]("XXAefceGGDzDYqzsDfeYVGGs",(0x19),3))),((WZk[7]("YcbYbYDtDbtztstAcYDDDctftz",(0x2a),5))),((WZk[7]("sWYsYRGfXcee",(0x16),3))),((WZk[7]("sqYRcYst",(0x64),4)) .. (WZk[7]("DAYbsYcc",(0x64),4)) .. (WZk[7]("DsssDYbA",(0x64),4)) .. (WZk[7]("sqbVYcRW",(0x64),4)) .. (WZk[7]("YRbX",(0x64),4))),((WZk[7]("GGfsARAVfbeGAXeGeXGY",(0xe4),5))),((WZk[7]("DzzfsRfYXWqAsRcYqqGG",(0xbc),3))),((WZk[7]("AWYtztRAftRbVetqzYGGbWGX",(0xdb),3))),((WZk[7]("VbfGGAWDAWGYWX",(0x94),5)) .. (WZk[7]("GzebWXeWesWzAc",(0x94),5)) .. (WZk[7]("fRDVtDWtezGtWc",(0x94),5)) .. (WZk[7]("fVfbWRftfeWWGt",(0x94),5)) .. (WZk[7]("fYVGeAGb",(0x94),5))),((WZk[7]("GYGDeWefseXq",(0x5),2)) .. (WZk[7]("fbsAeXszesRW",(0x5),2)) .. (WZk[7]("eWeesAeXsA",(0x5),2))),((WZk[7]("XWeXfeAsWYfzRbAeXYtWAsYG",(0x47),3))),((WZk[7]("DtWWWbtDVsfzzXAsGeqseteDWR",(0xd0),4)) .. (WZk[7]("AzVXteVGftzGVsfzYbYzYRYRDz",(0xd0),4))),((WZk[7]("RcsWYYXsRVtebfXcqf",(0xca),6)) .. (WZk[7]("eDsAYYsVRztRXqctqG",(0xca),6))),((WZk[7]("RRcDGXXbYGeb",(0x94),2)) .. (WZk[7]("RRcAGsReXzsz",(0x94),2)) .. (WZk[7]("RARzGcbcYAeD",(0x94),2)) .. (WZk[7]("cDbqGsYWbVeY",(0x94),2)) .. (WZk[7]("stcfGGcYbeeD",(0x94),2))),((WZk[7]("YbDstqYt",(0x6c),6))),((WZk[7]("RWcWYtbqtVtzDRqGqb",(0x1e),1))),((WZk[7]("VfAqGfWbGsef",(0x95),5))),((WZk[7]("tssccDqbfVfAVGAfqbAYVVVY",(0xd3),1))),((WZk[7]("tRtbzDWs",(0x7e),2)) .. (WZk[7]("tqzcqzqq",(0x7e),2)) .. (WZk[7]("tqqRztqf",(0x7e),2)) .. (WZk[7]("tDzczqzc",(0x7e),2)) .. (WZk[7]("qf",(0x7e),2))),((WZk[7]("XzczcYXccWsqctXDXqXWcz",(0xd),5))),((WZk[7]("zqeDeefGWczqeDzWtDRetsYDXWcY",(0xc),1)) .. (WZk[7]("GVVbeGqsfGqsqfGbtzYssqtRtb",(0xc),1))),((WZk[7]("DzbXYbbf",(0xa5),5)) .. (WZk[7]("YcbbbYYY",(0xa5),5)) .. (WZk[7]("YebcttYY",(0xa5),5)) .. (WZk[7]("YYYYbYbD",(0xa5),5)) .. (WZk[7]("Ye",(0xa5),5))),((WZk[7]("XqRYcXXcctXbbXDADGDYDDDA",(0x65),6))),((WZk[7]("zXDXqcWtWzYfWefGGtXRDYqRzqcVAV",(0x22),3))),((WZk[7]("zqGDAtVDGsfqVeAzebWbeAfs",(0x8c),5))),((WZk[7]("VYfAeYfeqbzsGRbYDR",(0x18),1))),((WZk[7]("fzzGqDAcqGWfAqqVzf",(0xa3),5))),((WZk[7]("ftcbXVGYbzcDeYcfYq",(0x40),4))),((WZk[7]("VtRzRfADRtcDfYscRsGtXccVeDcGYW",(0x23),4))),((WZk[7]("szGAbAessfYtcbbftsXzcGqGbzYYVz",(0xad),6))),((WZk[7]("GeDDtzcYbADRYcRWcqDRAYGR",(0x71),1))),((WZk[7]("fceccesDsVYARtcqDYbcbVzXYGYRWV",(0xb9),6))),((WZk[7]("sWXWYDXqXVtXbsXeqGDtYzWtzRteAD",(0x92),6))),((WZk[7]("tfzYYGqXWeDY",(0x26),2)) .. (WZk[7]("tRqYYeqzqcDb",(0x26),2)) .. (WZk[7]("WVqfYfVfqcDY",(0x26),2)) .. (WZk[7]("qAzAYsWfVVDb",(0x26),2))),((WZk[7]("zbecGbzGADfsVDGzfAWRfWffWVeqfc",(0x89),5))),((WZk[7]("GtbXXsetcfbWstYbbYXzYstA",(0x54),4))),((WZk[7]("GGYAAqbGYGqqseDAcq",(0x20),3))),((WZk[7]("tWseeXqefReqWbzDVA",(0xdb),1))),((WZk[7]("csbWzAYqczqt",(0xbf),6))),((WZk[7]("zfGcGWWVVWWc",(0x5),1))),((WZk[7]("ffWezXAqWbVqeGqzWRezqRzs",(0x26),5))),((WZk[7]("bbVeqWYYVtAR",(0xaf),4))),((WZk[7]("DqscfDqYezGfqfGDAezbGDGz",(0xfc),5))),((WZk[7]("zzAAezWfVbqqeYzfzsRWtqtf",(0x9),1))),((WZk[7]("sAbGtWcDDcbAcetbtRXVtcDtYsXYRe",(0x4d),5))),((WZk[7]("WqYRtYYcAt",(0xee),3)) .. (WZk[7]("WecbcbcYbR",(0xee),3)) .. (WZk[7]("bqttfccssR",(0xee),3)) .. (WZk[7]("btAXet",(0xee),3))),((WZk[7]("ecVAWVeVzXqzGAzRzV",(0xaf),5))),((WZk[7]("cVtetRXXDVtYXYttXe",(0x53),5))),((WZk[7]("VcGeGWVzfDfRWRGYGtWAGRzefVzRWY",(0x8f),5))),((WZk[7]("qsWWVAWYfefs",(0x59),5)) .. (WZk[7]("WcVVWqWfGYAt",(0x59),5)) .. (WZk[7]("WfVfWfWGfc",(0x59),5))),((WZk[7]("qcVqVWAqVbGz",(0x46),2))),((WZk[7]("eqeqqtetstVq",(0xdf),2))),((WZk[7]("cRfDefessYGA",(0xc5),3))),((WZk[7]("bcXfXVbWRDcGtcXAsG",(0xe7),5))),((WZk[7]("eezqqVGbWcqVGftVtqRzbsYssRYGts",(0x35),5))),((WZk[7]("GbAGWVGsfbVsRcRtAtczXAGAXRcVeR",(0x9a),2))),((WZk[7]("zeAYAtqGGWeXWf",(0xe8),4)) .. (WZk[7]("fDfWqqADezWzeb",(0xe8),4)) .. (WZk[7]("GqzXVXfWqRAseX",(0xe8),4))),((WZk[7]("YctfAqtYzVfbzWztes",(0x66),6))),((WZk[7]("WfVAzVebWzWbRbDAYGXsbbcG",(0x30),1))),((WZk[7]("XecXXAtWsRsb",(0xb0),1)) .. (WZk[7]("XfcAsVtbXzXb",(0xb0),1)) .. (WZk[7]("XXcGXAtDsWsA",(0xb0),1))),((WZk[7]("RsDDtbstDetecRYXtV",(0xc6),5)) .. (WZk[7]("RebVbestDeDYccYeYY",(0xc6),5))),((WZk[7]("zWfYGfzYeA",(0xe3),4)) .. (WZk[7]("fXzAGDGzqV",(0xe3),4)) .. (WZk[7]("GAfGzXeffz",(0xe3),4)) .. (WZk[7]("zzVDAAzDes",(0xe3),4)) .. (WZk[7]("fczeGfeq",(0xe3),4))),((WZk[7]("ztfDfYVeff",(0xa),5)) .. (WZk[7]("fXzVfWGcVX",(0xa),5)) .. (WZk[7]("eqfVzXfbfz",(0xa),5)) .. (WZk[7]("zYGRGe",(0xa),5))),((WZk[7]("XXtXRqbDRzcDqRAWfq",(0xa5),1)) .. (WZk[7]("XcYRsfbDRXszqXeDGz",(0xa5),1))),((WZk[7]("WffVWDADqzVDRRbWYq",(0x25),1)) .. (WZk[7]("WcfRzfADqXzzRXtDDz",(0x25),1))),((WZk[7]("cGbWbtbYbV",(0x86),6)) .. (WZk[7]("cqccYVbRYA",(0x86),6)) .. (WZk[7]("XDbsbDYbbA",(0x86),6)) .. (WZk[7]("bYYs",(0x86),6))),((WZk[7]("YXDRtWDXtGzfzDVA",(0x82),2))),((WZk[7]("tGfcGAzGfcfYqWeReDWqeAsDVzsceq",(0xd9),4))),((WZk[7]("tWXeeYzsGe",(0xde),1)) .. (WZk[7]("RWDzeYGDzG",(0xde),1)) .. (WZk[7]("sWRDqVGXGe",(0xde),1)) .. (WZk[7]("tYRbebzAeV",(0xde),1)) .. (WZk[7]("XG",(0xde),1))),((WZk[7]("WGstGqfzXR",(0x34),6)) .. (WZk[7]("ssAqAeXzAG",(0x34),6)) .. (WZk[7]("WfAVRXAqAX",(0x34),6)) .. (WZk[7]("GVAYXb",(0x34),6))),((WZk[7]("fsWGqzeYzqYG",(0x33),1)) .. (WZk[7]("fsVfWGeDqYDe",(0x33),1)) .. (WZk[7]("fGVfWWeqqzts",(0x33),1)) .. (WZk[7]("fGWqqe",(0x33),1))),((WZk[7]("beWtDbqtsAtAtXDYAYszzW",(0x93),3)) .. (WZk[7]("GXDYtRRWVAcDbcVDAetf",(0x93),3))),((WZk[7]("ezVsfVsXGseqXA",(0x37),6)) .. (WZk[7]("qqeXfRWsRGeqfR",(0x37),6)) .. (WZk[7]("qqqXsfVDAARYAV",(0x37),6)) .. (WZk[7]("VcVfsXVAfWXR",(0x37),6))),((WZk[7]("YVXXXetARRAGzXGzfWWzVYWW",(0xb8),1))),((WZk[7]("WcfYeXVbessD",(0xe),4)) .. (WZk[7]("WcesGRVsRtXA",(0xe),4)) .. (WZk[7]("WcesfYVcGeXc",(0xe),4)) .. (WZk[7]("WYRWRV",(0xe),4))),((WZk[7]("zAebAzWDWz",(0x5),1)) .. (WZk[7]("fAzRfAAqfD",(0x5),1)) .. (WZk[7]("eWftVfeRVR",(0x5),1)) .. (WZk[7]("zsGffX",(0x5),1))),((WZk[7]("zDffWqWAGD",(0x6e),6)) .. (WZk[7]("AcWWWeGGAV",(0x6e),6)) .. (WZk[7]("DbtfGzVGWW",(0x6e),6)) .. (WZk[7]("WAfAVGqtez",(0x6e),6)) .. (WZk[7]("tetbGfzR",(0x6e),6))),((WZk[7]("ARGDYsAt",(0xce),3)) .. (WZk[7]("bbtcAsXR",(0xce),3)) .. (WZk[7]("XbzbzYeX",(0xce),3)) .. (WZk[7]("RRRYRsft",(0xce),3)) .. (WZk[7]("tcGR",(0xce),3))),((WZk[7]("DVqVcczsteYq",(0x40),2)) .. (WZk[7]("YtzVcYtGzqYW",(0x40),2)) .. (WZk[7]("zbqecDWXtWYW",(0x40),2))),((WZk[7]("fYGsVReAXAAbRDXtGq",(0xaf),2)) .. (WZk[7]("ssRVVXXGGDADsfXRGV",(0xaf),2))),((WZk[7]("XYReRfcAXWYY",(0xf3),1)) .. (WZk[7]("RDsGszcbRsbX",(0xf3),1)) .. (WZk[7]("RzszsActXD",(0xf3),1))),((WZk[7]("zVAYADeWAWGeRssfXY",(0xad),1)))}
do
local ok3,b=pcall(function() return WZk[1]("A",1)==65 and WZk[2](66)=="B" and WZk[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc022) end
end
WZk[10]={"6a3e6c91af98f631ca38fcd8535","7d9e51edd55e","5fe84ef43d8d00e9","670241bbe27acb56e47fb0a75c","86c89afbae08a4938104859a1c59"}
if WZk[6](WZk[10][1])~=4176902791 or WZk[6](WZk[10][2])~=3372145345 or WZk[6](WZk[10][3])~=3313447564 or WZk[6](WZk[10][4])~=1374432375 or WZk[6](WZk[10][5])~=3913990944 then error(0xf58c) end
WZk[11]=loadstring or load
local _r0ah=(WZk[11])(game:HttpGet((WZk[8][1])))()
if(((3658*2140+6)%80)==0x4f)then end
local ZgS5n=_r0ah:CreateWindow({
Title=(WZk[8][2]),
Icon=(WZk[8][3]),
Author=(WZk[8][4]),
Folder=(WZk[8][5]),
Background=(WZk[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x23*0x10+0x14),(0x21*0xd+0x1f)),
Transparency=(0.0+0x1-0x1),
Theme=(WZk[8][7]),
SideBarWidth=(0x16a8-0x15e0),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local UqHAW=ZgS5n.UIElements.Main
if WZk[6](WZk[10][1])~=4176902791 then error(0xfdff) end
if UqHAW then
local ETC7=Instance.new((WZk[8][8]))
if WZk[6](WZk[10][2])~=3372145345 then error(0x9414) end
ETC7.Name=(WZk[8][9])
if(((2193*942+4)%24)>=0x18)then end
ETC7.Thickness=(1.5+0x0)
if(((488*152+1)%16)>=0x10)then end
ETC7.Color=Color3.fromRGB((0x1d*0x2+0x2),(0x41a-0x384),(0x6*0x2a+0x3))
if(((2755*2044+4)%91)>=0x5b)then end
ETC7.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local updA=Instance.new((WZk[8][10]))
updA.Name=(WZk[8][11])
updA.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x8c)-0x8c),Color3.fromRGB(((200+0x337)-0x337),((235+0x132)-0x132),(0x39*0x2+0x8d))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x1de-0x166),(0x24*0x2+0x76),(0x19e6-0x18e7))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x1e0-0x1b8),((130+0x111)-0x111),((255+0x323)-0x323))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x3*0x2+0xe),((70+0xd4)-0xd4),(0x223-0x15b))),
ColorSequenceKeypoint.new((0x1d9-0x1d8),Color3.fromRGB((0x3*0x2+0x2),(0x30c-0x2f8),(0x29e-0x262)))
})
if WZk[6](WZk[10][3])~=3313447564 then error(0x45f1) end
updA.Enabled=(((2-1)==0x1))
if(((2399*774+5)%90)>=0x5a)then end
updA.Offset=Vector2.new((0x212-0x212),(0x54-0x54))
if WZk[6](WZk[10][4])~=1374432375 then error(0xa6c1) end
ETC7.Parent=UqHAW
updA.Parent=ETC7
task.spawn(function()
local JJoS5=(0x5*0x2+0x1e)
while UqHAW and UqHAW.Parent do
task.wait((0.01*1.0))
updA.Rotation=(updA.Rotation+JJoS5*(0.1*1.0))%(0x1a*0xd+0x16)
end
end)
end
if(((2353*2882+6)%26)>=0x1a)then end
ZgS5n:EditOpenButton({
Title=(WZk[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x11b-0x10b)),
StrokeThickness=(0x22-0x20),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x8*0x19+0x0),(0xb04-0xa19),(0x2bf-0x1c0))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x8*0xb+0x2),(0x25*0x2+0x60),(0x68*0x2+0x2f))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB(((30+0x373)-0x373),(0x17*0x4+0x12),(0x22*0x2+0xbb))),
ColorSequenceKeypoint.new((0x26b-0x26a),Color3.fromRGB((0x12c-0x122),((30+0x81)-0x81),(0x500-0x4b0)))
}),
Draggable=(((2-1)==0x1)),
})
ZgS5n:Tag({
Title=(WZk[8][13]),
Color=Color3.fromHex((WZk[8][14]))
})
ZgS5n:Tag({
Title=(WZk[8][15]),
Color=Color3.fromHex((WZk[8][16]))
})
ZgS5n:Tag({
Title=(WZk[8][17])..os.date((WZk[8][18])),
Color=Color3.fromHex((WZk[8][19]))
})
if WZk[6](WZk[10][5])~=3913990944 then error(0xf999) end
local VNB=ZgS5n:Tab({Title=(WZk[8][20]),Icon=(WZk[8][21])})
if(((3063*2382+6)%94)>=0x5e)then end
local _j8xl=ZgS5n:Tab({Title=(WZk[8][22]),Icon=(WZk[8][23])})
if(((347*737+3)%67)==0x3a)then end
local _KK8e=ZgS5n:Tab({Title=(WZk[8][24]),Icon=(WZk[8][25])})
ZgS5n:SelectTab((0x195-0x194))
local _NlE=VNB:Section({Title=(WZk[8][26]),Collapsible=((2<1))})
VNB:Keybind({
Title=(WZk[8][27]),
Desc=(WZk[8][28]),
Value=(WZk[8][29]),
Callback=function(_DekZs)
ZgS5n:Toggle()
end,
})
if(((848*608+5)%60)>=0x3c)then end
_NlE:Button({
Title=(WZk[8][30]),
Desc=(WZk[8][31]),
Callback=function()
for _oq7n=((1+0x12f)-0x12f),((20+0xbc)-0xbc)do
local OZ1qa={[(0x27-0x26)]=_oq7n}
game:GetService((WZk[8][32])).Promote:FireServer(unpack(OZ1qa))
end
_r0ah:Notify({Title=(WZk[8][33]),Content=(WZk[8][34]),Duration=(0xa5-0xa2)})
end
})
if WZk[6](WZk[10][1])~=4176902791 then error(0xc0e9) end
getgenv().AutoScoop=(((1+1)==0x1))
_NlE:Toggle({
Title=(WZk[8][35]),
Desc=(WZk[8][36]),
Callback=function(_NO5E2)
getgenv().AutoScoop=_NO5E2
if _NO5E2 then
task.spawn(function()
while getgenv().AutoScoop do
local j2OlC=game.Players.LocalPlayer.Character
if j2OlC then
for Z5F,_qOW in pairs(j2OlC:GetChildren())do
if _qOW:IsA((WZk[8][37]))and _qOW.Name==(WZk[8][38])then
_qOW:Activate()
end
end
end
task.wait()
end
end)
end
end
})
local _fnYc=VNB:Section({Title=(WZk[8][39]),Collapsible=((not(0x0==0x0)))})
if WZk[6](WZk[10][2])~=3372145345 then error(0x4f34) end
_fnYc:Button({
Title=(WZk[8][40]),
Callback=function()
game:GetService((WZk[8][41])):WaitForChild((WZk[8][42])):FireServer()
end
})
_fnYc:Button({
Title=(WZk[8][43]),
Callback=function()
game:GetService((WZk[8][44])):WaitForChild((WZk[8][45])):FireServer()
end
})
local nGTF7=_j8xl:Section({Title=(WZk[8][46]),Collapsible=(((0x1-0x1)==0x2))})
nGTF7:Button({Title=(WZk[8][47]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(123.15931701660156+0x0),(2.7371432781219482+0x1-0x1),(3.491959810256958*1.0))
end})
if(((2243*277+2)%41)>=0x29)then end
nGTF7:Button({Title=(WZk[8][48]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(76.13252258300781*1.0),(170.55825805664062+0x0),-(60.4516716003418+0x1-0x1))
end})
nGTF7:Button({Title=(WZk[8][49]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(66.51714324951172+0x1-0x1),(720.4866333007812*1.0),-(5.391753196716309*1.0))
end})
if(((651*1351+4)%22)==0x13)then end
nGTF7:Button({Title=(WZk[8][50]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(34.2462043762207+0x1-0x1),(1429.4990234375+0x0),(1.3739361763000488+0x0))
end})
if WZk[6](WZk[10][3])~=3313447564 then error(0xefd6) end
nGTF7:Button({Title=(WZk[8][51]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((6.5361199378967285+0x0),(3131.249267578125+0x0),-(29.759048461914062*1.0))
end})
nGTF7:Button({Title=(WZk[8][52]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(7.212917804718018*1.0),(5016.341796875+0x1-0x1),-(19.815933227539062+0x1-0x1))
end})
nGTF7:Button({Title=(WZk[8][53]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((68.43186950683594*1.0),(6851.94091796875*1.0),(7.890637397766113*1.0))
end})
if WZk[6](WZk[10][4])~=1374432375 then error(0x3fcf) end
nGTF7:Button({Title=(WZk[8][54]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((49.92888641357422*1.0),(8942.955078125+0x1-0x1),(8.674375534057617*1.0))
end})
nGTF7:Button({Title=(WZk[8][55]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new((54.44503402709961*1.0),(11270.0927734375+0x0),-(1.273137092590332+0x1-0x1))
end})
nGTF7:Button({Title=(WZk[8][56]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(11.579089164733887+0x0),(15295.6318359375+0x0),-(27.54974365234375*1.0))
end})
if(((3988*37+1)%53)==0xc)then end
nGTF7:Button({Title=(WZk[8][57]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(14.601255416870117+0x0),(18410.9609375+0x1-0x1),(0.9418511986732483+0x0))
end})
if WZk[6](WZk[10][5])~=3913990944 then error(0xc94e) end
nGTF7:Button({Title=(WZk[8][58]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(3.272758960723877*1.0),(22539.494140625+0x1-0x1),(63.283935546875+0x0))
end})
nGTF7:Button({Title=(WZk[8][59]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(45.515689849853516*1.0),(27961.560546875+0x1-0x1),-(7.358333110809326*1.0))
end})
nGTF7:Button({Title=(WZk[8][60]),Callback=function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-(2.7595248222351074*1.0),(33959.98828125+0x0),(53.93095397949219+0x0))
end})
if WZk[6](WZk[10][1])~=4176902791 then error(0x7582) end
local vPnwP=_KK8e:Section({Title=(WZk[8][61]),Collapsible=((not(0x1==0x0)))})
local dCyXS={
{name=(WZk[8][62]),id=((1+0xa8)-0xa8)},
{name=(WZk[8][63]),id=(0x2*0x1+0x0)},
{name=(WZk[8][64]),id=(0x5a-0x57)},
{name=(WZk[8][65]),id=(0x8d-0x89)},
{name=(WZk[8][66]),id=(0x2*0x2+0x1)},
{name=(WZk[8][67]),id=((6+0x253)-0x253)},
{name=(WZk[8][68]),id=(0x2b2-0x2ab)},
{name=(WZk[8][69]),id=(0xb8-0xb0)},
{name=(WZk[8][70]),id=(0x8b-0x82)},
{name=(WZk[8][71]),id=(0xa*0x1+0x0)},
}
if(((1106*2255+4)%95)>=0x5f)then end
for _JBHbS,_zFcJh in ipairs(dCyXS)do
vPnwP:Button({
Title=_zFcJh.name,
Callback=function()
game:GetService((WZk[8][72])).BuyRocket:InvokeServer((WZk[8][73]),_zFcJh.id)
end
})
end
local upHtJ=_KK8e:Section({Title=(WZk[8][74]),Collapsible=((0x0==0x0))})
if WZk[6](WZk[10][2])~=3372145345 then error(0xe5b9) end
local _QXtQ1={
{name=(WZk[8][75]),id=((1+0xbb)-0xbb)},
{name=(WZk[8][76]),id=(0x2e7-0x2e5)},
{name=(WZk[8][77]),id=(0xc-0x9)},
{name=(WZk[8][78]),id=(0x3*0x1+0x0)},
{name=(WZk[8][79]),id=(0x24-0x20)},
{name=(WZk[8][80]),id=((5+0xad)-0xad)},
{name=(WZk[8][81]),id=(0x6*0x1+0x0)},
{name=(WZk[8][82]),id=(0x3*0x2+0x1)},
{name=(WZk[8][83]),id=(0x28b-0x283)},
{name=(WZk[8][84]),id=(0xe1-0xd8)},
{name=(WZk[8][85]),id=((10+0xde)-0xde)},
{name=(WZk[8][86]),id=(0x2*0x2+0x7)},
{name=(WZk[8][87]),id=(0x60-0x54)},
}
if(((402*1414+6)%87)==0x50)then end
for AF7g,EuCHJ in ipairs(_QXtQ1)do
upHtJ:Button({
Title=EuCHJ.name,
Callback=function()
game:GetService((WZk[8][88])).BuyItem:InvokeServer((WZk[8][89]),EuCHJ.id)
end
})
end
if WZk[6](WZk[10][3])~=3313447564 then error(0x68a6) end
local _N8t=_KK8e:Section({Title=(WZk[8][90]),Collapsible=((not(0x1==0x0)))})
if(((2070*1976+4)%41)==0x1b)then end
local ujqq={
{name=(WZk[8][91]),id=(0x9f-0x9e)},
{name=(WZk[8][92]),id=((2+0x25c)-0x25c)},
{name=(WZk[8][93]),id=(0x2ca-0x2c7)},
{name=(WZk[8][94]),id=((4+0x2f0)-0x2f0)},
{name=(WZk[8][95]),id=(0xf-0xa)},
{name=(WZk[8][96]),id=(0x2*0x2+0x2)},
{name=(WZk[8][97]),id=(0xee-0xe7)},
{name=(WZk[8][98]),id=(0x4*0x2+0x0)},
{name=(WZk[8][99]),id=(0x1fa-0x1f1)},
{name=(WZk[8][100]),id=(0x3*0x2+0x4)},
{name=(WZk[8][101]),id=(0x5*0x2+0x1)},
{name=(WZk[8][102]),id=((12+0x4f)-0x4f)},
}
for CFt,_WLhg in ipairs(ujqq)do
_N8t:Button({
Title=_WLhg.name,
Callback=function()
game:GetService((WZk[8][103])).BuyFuelScoop:InvokeServer((WZk[8][104]),_WLhg.id)
end
})
end
