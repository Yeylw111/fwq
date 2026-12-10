--[[ This file is protected by ylw ]]
local _qZ={}
_qZ[1],_qZ[2],_qZ[3]=string.byte,string.char,table.concat
_qZ[4]=(function()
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
_qZ[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_qZ[1](s,i))%0x100000000 end
return h%0x100000000
end
_qZ[5]={}
do local t="RbzVWtsfcGADXYqe" for i=1,#t do _qZ[5][_qZ[1](t,i)]=i-1 end end
_qZ[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_qZ[2](_qZ[4](_qZ[5][_qZ[1](s,i*2-1)]*16+_qZ[5][_qZ[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_qZ[2]((_qZ[5][_qZ[1](s,i*2-1)]*16+_qZ[5][_qZ[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_qZ[4](_qZ[5][_qZ[1](s,i*2-1)]*16+_qZ[5][_qZ[1](s,i*2)],(k*j)%256) o[j]=_qZ[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_qZ[2]((_qZ[5][_qZ[1](s,i*2-1)]*16+_qZ[5][_qZ[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_qZ[2](_qZ[4](_qZ[5][_qZ[1](s,i*2-1)]*16+_qZ[5][_qZ[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_qZ[5][_qZ[1](s,i*2-1)]*16+_qZ[5][_qZ[1](s,i*2)] o[j]=_qZ[2]((255-((e-(k+j*9)%256))%256)) end
end
return _qZ[3](o)
end
_qZ[8]={((_qZ[7]("ttVWVfVsVAfssRfYzfVGzXfRRsRYbVRzbcbz",(0x9d),5)) .. (_qZ[7]("WcVVzsVWzAzVzbzsVRVszefRRzRDRAWtVWbt",(0x9d),5)) .. (_qZ[7]("WWzXVWfffcfYsRfefAzAVqVcbzWDReReRXbW",(0x9d),5)) .. (_qZ[7]("WqsezqzfzRzzsRVeVWVbVtfRbtbXbV",(0x9d),5))),((_qZ[7]("DzDtqtGscActGt",(0xd9),6))),((_qZ[7]("qVXeYsYb",(0x55),2))),((_qZ[7]("fVscXeRRVDfR",(0x56),3))),((_qZ[7]("XYYRRRDbAtARDR",(0xf4),6))),((_qZ[7]("AWADAsGYGDtYWYWcfDfcfqsYfttYzWtWtDtWbbVsVYWXVAWReteRqDqWbAbWRfbRXDRGeVRWDfetqVYeqfGqYz",(0xbf),4)) .. (_qZ[7]("AbGcGsARtfGRfeczczVqfVfzsbsztDtRtRtstGWDWWWzzezYzVeRebqqqsYDYDYAYWXDXfXRDADXAXqGqzYs",(0xbf),4))),((_qZ[7]("VDzDVVWf",(0x83),6))),((_qZ[7]("bsRebAVcVYVYVqVY",(0xa0),5))),((_qZ[7]("AzAbGqGAGtsYfccbfbWR",(0xf7),2))),((_qZ[7]("eAeDezXAYAYAAcAbAGDq",(0x56),5))),((_qZ[7]("VAtesVWqzDtbVDVGVGVRVWVt",(0x3),4))),((_qZ[7]("sXtGbGtctWWGzG",(0xd6),2))),((_qZ[7]("tztGcAVAbcfV",(0x86),2)) .. (_qZ[7]("sstfcfWzVcfz",(0x86),2)) .. (_qZ[7]("tGVfcGtVWXfV",(0x86),2))),((_qZ[7]("eYzcDGqXftARtR",(0x62),3))),((_qZ[7]("AzXGqRAGXbYfDeeWeRcfYcqt",(0xa1),5))),((_qZ[7]("cDeVcWcGGAYGXs",(0x9b),1))),((_qZ[7]("VstYfqbecqGGXfDGcYAbXzYstttX",(0xc6),1))),((_qZ[7]("VYefecVbqzqVRcXY",(0xa1),2))),((_qZ[7]("YVXeXcDeAXAscA",(0x60),2))),((_qZ[7]("bAVDRtRcbDeGqD",(0x3d),1))),((_qZ[7]("XstqYsfeYfGqGtGqRfRY",(0x28),3))),((_qZ[7]("tfffseWRtRztVzbWRc",(0xf8),1)) .. (_qZ[7]("sbWbsDWVWDzfVWRt",(0xf8),1))),((_qZ[7]("etRVRfRWRRqfqYYbqAYfYe",(0x5c),4))),((_qZ[7]("bAzczDzczcbWbY",(0x33),4))),((_qZ[7]("WGWtzYVVzXRz",(0xba),2)) .. (_qZ[7]("tzWsWszzVWzs",(0xba),2)) .. (_qZ[7]("WzWDVDzGbf",(0xba),2))),((_qZ[7]("DbGAAzcVcXGsfzsYsXtcfc",(0xb3),6))),((_qZ[7]("YWYGYRXRDzAqGW",(0x3b),2))),((_qZ[7]("GDsYsRcYVAtcfXbbVssYbbee",(0x48),4))),((_qZ[7]("AfcDcR",(0x6f),5))),((_qZ[7]("RtsqAXesAtAWYYXseecseqec",(0xdf),1))),((_qZ[7]("fWsWsRWXWeWfVXtR",(0x94),6))),((_qZ[7]("szRGzRsGbtzWfRbDVsWfVVzt",(0x41),5))),((_qZ[7]("VebtRYqf",(0xbb),5))),((_qZ[7]("zRzsfsVVRzsbReRcWqRqYYVt",(0x49),2))),((_qZ[7]("fWzVzs",(0x9d),5))),((_qZ[7]("eqqcccDDYXsYGsAqtzfGcXVt",(0x16),6))),((_qZ[7]("tRVXVWVfVfzVRc",(0xad),2))),((_qZ[7]("XbtfcfDtfWtsAWVGtqGtVGzf",(0x20),4))),((_qZ[7]("tWWqVcWRtc",(0x94),6))),((_qZ[7]("VbVfcfWWbVfzVDRAtDRczsWA",(0x5a),2))),((_qZ[7]("WqVXVzVcVtzDRG",(0xae),2))),((_qZ[7]("WDVtYtRczGDAqqqDAbYcDGcf",(0x63),6))),((_qZ[7]("GsDRAAfteqfcbVeq",(0xaa),3))),((_qZ[7]("zWRqAqqbRzGVXsqffcDADbtD",(0x3c),6))),((_qZ[7]("YcYfXWYztbWezXbDeA",(0x9e),3))),((_qZ[7]("zszXfXVGRcsfzXzWtbbAeRVe",(0x4f),2))),((_qZ[7]("zebWqqqqqWYR",(0x5b),1))),((_qZ[7]("zRbesAAcRcfRetcVssbqtesX",(0x2),3))),((_qZ[7]("YfVqesVeRseX",(0x28),3))),((_qZ[7]("bzGGGbeeGzAWAtXqefcqqsRR",(0xe7),1))),((_qZ[7]("qcqeRVtGeXVb",(0xd5),3))),((_qZ[7]("sqVYVAteVzzbtzqfRXWVqfYt",(0x72),4))),((_qZ[7]("XVDcAAAfADGDAA",(0xf2),6))),((_qZ[7]("YsXRsRcActWs",(0x24),6))),((_qZ[7]("WqfYsDWftf",(0x8b),5))),((_qZ[7]("zXbsDsqGRAGDYGDWcbXtAVss",(0x44),6))),((_qZ[7]("GfDVDXAGDbAq",(0xa8),4))),((_qZ[7]("bVbGsGzsettWqGqeVeYGqszG",(0x3c),2))),((_qZ[7]("ebeGqVYVeV",(0x37),6))),((_qZ[7]("fDVGRYWezGVsWcVVbqtezDVY",(0x4d),5))),((_qZ[7]("qDeGeV",(0x62),4))),((_qZ[7]("GYYbbVszVbVcsAbbVcfbRGbe",(0x3c),5))),((_qZ[7]("AfRzGbAXbc",(0x7d),3))),((_qZ[7]("RXbzszbeqqWYbtebVfeqeVzz",(0x35),2))),((_qZ[7]("YVeYeeeWeRYcYq",(0x6b),4))),((_qZ[7]("teWGqGbXVYXqbAeWDWqAeeGA",(0x77),6))),((_qZ[7]("cfAbGsGDGzcX",(0xc4),4))),((_qZ[7]("DGAVWVfsGfzcssWGRYtXteeW",(0xd1),6))),((_qZ[7]("AXGqAAGWfW",(0x1d),2))),((_qZ[7]("XXfXccXYqRRfqVXRszRWtfbb",(0x7f),3))),((_qZ[7]("efqfqeRV",(0x3f),6))),((_qZ[7]("zzqVDAbVXYYYRzXtAVetcAAeqscAfc",(0xc0),4))),((_qZ[7]("tAfDWtWztVzA",(0xfd),1))),((_qZ[7]("cDGbqbGqsYXXsXfADGfGtbAR",(0xb4),2))),((_qZ[7]("XbAeDVAcGGcffqfzGs",(0xd6),6))),((_qZ[7]("bWbAsAzfesttbAecWzeXqezG",(0x3d),2))),((_qZ[7]("XeDeYc",(0x23),6))),((_qZ[7]("tRtsAssVVzGbzqtRfDWtVXss",(0x79),2))),((_qZ[7]("qXGzXcWqYWGAzz",(0xd6),3))),((_qZ[7]("DYsefqDRWefRAbVstDGzVszW",(0x23),4))),((_qZ[7]("ebYDYDYtXsDYDDXe",(0xf),6))),((_qZ[7]("eYAzccXzGbcDXADbGcYbAGDe",(0x8c),5))),((_qZ[7]("bAVsbWRfqtet",(0x3f),1))),((_qZ[7]("cztVzRfRVsRtsVecbYtWecqs",(0x61),4))),((_qZ[7]("qYRVRfeVqc",(0x62),4))),((_qZ[7]("XzGYtRfzfAczbXfDWWeqssqsWDstRc",(0x66),3))),((_qZ[7]("XDDfDeDcGqcVWeGVGVfDtf",(0xc),2))),((_qZ[7]("sYzeRRtDRVeqWqqVRcVeqVYb",(0x76),4))),((_qZ[7]("eXezYDYVXfeR",(0x2b),6))),((_qZ[7]("eResWsRVYzVbetezbDAqXcRc",(0x19),2))),((_qZ[7]("etYsYzAeAf",(0xda),5))),((_qZ[7]("GRGsqsAVfzYbcsfcDAsXsXAf",(0xb9),2))),((_qZ[7]("AfGVcesb",(0x12),2))),((_qZ[7]("qVGbAtqfGbcqeeDWDRXfGcAt",(0x1),5))),((_qZ[7]("fDGWfqcbcb",(0xd4),4))),((_qZ[7]("GszqRAfeRGzYztfftRRYfXGV",(0x66),1))),((_qZ[7]("AscfGccVGcGfYfAGcAsefbsz",(0xf1),5))),((_qZ[7]("qAXzYcYbYGGAqAAeDbAAAY",(0xd4),5))),((_qZ[7]("YqeDqADsXqeVqYXqXb",(0xc5),5))),((_qZ[7]("YXeWqRYYYAGRXzYtYVXcDD",(0x72),4))),((_qZ[7]("eqqYYqYcqfbtDADqAsGeAfcDAV",(0xee),6))),((_qZ[7]("tWsAsVsefeVRWWfGsDfRfD",(0xff),5))),((_qZ[7]("VXtRYRDGWRYVqGqqVzfAAYzt",(0xab),3))),((_qZ[7]("ARcYAAAceAzRqtqzbsXXtYRX",(0x62),3))),((_qZ[7]("RtzYzRRebfbVRceq",(0x3e),4))),((_qZ[7]("cfAfDcDG",(0xe6),5)) .. (_qZ[7]("AbDYDXDX",(0xe6),5)) .. (_qZ[7]("GYDYDAAX",(0xe6),5)) .. (_qZ[7]("GeDVAfAX",(0xe6),5))),((_qZ[7]("WRsqfeWzWszzVVVs",(0xf5),1))),((_qZ[7]("XYXRDRDAcz",(0x36),2))),((_qZ[7]("cbbsVDfzbs",(0x61),4)) .. (_qZ[7]("bYfYVqVcsY",(0x61),4)) .. (_qZ[7]("ttbcftbtzt",(0x61),4)) .. (_qZ[7]("czbcWY",(0x61),4))),((_qZ[7]("WAtRzq",(0xa0),6))),((_qZ[7]("DztAfsAWVD",(0x30),4)) .. (_qZ[7]("tXADfYVXGX",(0x30),4)) .. (_qZ[7]("tRfGAcssWq",(0x30),4)) .. (_qZ[7]("DRttsW",(0x30),4))),((_qZ[7]("eARXRtRbRcqzezqqqsqe",(0x53),4))),((_qZ[7]("qVYfAXDRGbAbGfstfetz",(0xa4),1))),((_qZ[7]("bVbDVqRqefzADqqebWYVXYRR",(0x11),2))),((_qZ[7]("RqtYAYqAAbAWYVXcqfDqeDeW",(0xd9),1))),((_qZ[7]("cWqXcXtfXzWYefebRAXttVRD",(0x65),3))),((_qZ[7]("VAVGYWztqqDAeXYqGqeVXVcV",(0x60),6))),((_qZ[7]("ARYbesDtAeqzcYsXXqcXfRDs",(0xc9),2))),((_qZ[7]("DeebRDAb",(0x81),6)) .. (_qZ[7]("zzDWqAee",(0x81),6)) .. (_qZ[7]("qGbWAYYR",(0x81),6)) .. (_qZ[7]("DYqqqWAb",(0x81),6)) .. (_qZ[7]("ReXq",(0x81),6))),((_qZ[7]("bzzXVcRqbf",(0xaa),5))),((_qZ[7]("zAtDWXbVGbcYeVcscDAtezez",(0xc0),1))),((_qZ[7]("YfXDYbcV",(0x31),1)) .. (_qZ[7]("DtqzDeqW",(0x31),1)) .. (_qZ[7]("GtAXXcqs",(0x31),1)) .. (_qZ[7]("YGeAqVcR",(0x31),1)) .. (_qZ[7]("ARXR",(0x31),1))),((_qZ[7]("fectYtGzsbXRGRssAYfWftGf",(0xa8),2))),((_qZ[7]("cfYDGGseXG",(0xda),2)) .. (_qZ[7]("qzcffqXYcG",(0xda),2)) .. (_qZ[7]("AcffYssXGb",(0xda),2)) .. (_qZ[7]("fzfcXc",(0xda),2))),((_qZ[7]("XzRVAzsfttcb",(0xcf),3))),((_qZ[7]("bXRDbtXYRDeeee",(0x4c),4))),((_qZ[7]("ssRAVVsGbRRYfbzWVDffzbzt",(0x40),5))),((_qZ[7]("AWGzGWzWXsqebtXAXt",(0xad),4))),((_qZ[7]("sbceRAGGYcDRbWAzYsVtAsVb",(0x22),3))),((_qZ[7]("fbscfXAGXeYeDRYWqbDDeqeD",(0xa0),5))),((_qZ[7]("WRVfqcRAzeXYbXzRDztG",(0x86),6))),((_qZ[7]("GAcczRtztzRGftDXesDeDz",(0x9e),1))),((_qZ[7]("GfWGzGcDVqtb",(0x4a),4))),((_qZ[7]("qeWDWWGbzDGssRAX",(0x9b),3))),((_qZ[7]("YDcWczVzDqzY",(0x73),3))),((_qZ[7]("DqXccWVYWsRsDGAWXc",(0x96),3))),((_qZ[7]("bqRAbtRsqR",(0x89),2))),((_qZ[7]("tGVARRte",(0xd7),5)) .. (_qZ[7]("VqzzcqcV",(0xd7),5)) .. (_qZ[7]("tfbcbstX",(0xd7),5)) .. (_qZ[7]("zsVeteRf",(0xd7),5)) .. (_qZ[7]("bY",(0xd7),5))),((_qZ[7]("WGtftYzeVY",(0xd),1))),((_qZ[7]("zzqbVeqeYVzfXtqzbVYeAcee",(0x11),2))),((_qZ[7]("qsRXzqqVqVbADGDDRtDcAceR",(0x3),2))),((_qZ[7]("RDbbbVRYeceXYWGVGfAzAccDGR",(0x4b),1))),((_qZ[7]("XcYqsXAXDGttccGeVctXtVzR",(0xfc),6))),((_qZ[7]("sAWtccbYzRfVbVRqtY",(0x71),2)))}
do
local ok3,b=pcall(function() return _qZ[1]("A",1)==65 and _qZ[2](66)=="B" and _qZ[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x288c) end
end
_qZ[10]={"891f19c8d6baa","e9d2141daf2cf7325c","94e75987f8318739fdfb8","b476b6a3f387032e3ab22c52"}
if _qZ[6](_qZ[10][1])~=3213104649 or _qZ[6](_qZ[10][2])~=2751211220 or _qZ[6](_qZ[10][3])~=2558596553 or _qZ[6](_qZ[10][4])~=365739133 then error(0xe082) end
_qZ[11]=loadstring or load
local hBv95=(_qZ[11])(game:HttpGet((_qZ[8][1])))()
local fVFH=hBv95:CreateWindow({
Title=(_qZ[8][2]),
Icon=(_qZ[8][3]),
Author=(_qZ[8][4]),
Folder=(_qZ[8][5]),
Background=(_qZ[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset(((580+0x34b)-0x34b),(0xb3*0x2+0x66)),
Transparency=(0.0+0x1-0x1),
Theme=(_qZ[8][7]),
SideBarWidth=(0x4c*0x2+0x30),
ScrollBarEnabled=((1<2)),
})
local GCer=fVFH.UIElements.Main
if(((3508*1216+3)%88)==0x24)then end
if GCer then
local _usH=Instance.new((_qZ[8][8]))
_usH.Name=(_qZ[8][9])
_usH.Thickness=(1.5+0x0)
_usH.Color=Color3.fromRGB(((60+0xa5)-0xa5),(0x546-0x4b0),(0x25*0x6+0x21))
_usH.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((3987*1118+5)%77)>=0x4d)then end
local zf2=Instance.new((_qZ[8][10]))
if(((392*2764+6)%48)==0x7)then end
zf2.Name=(_qZ[8][11])
zf2.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x95-0x95),Color3.fromRGB((0x1838-0x1770),(0x18c9-0x17de),(0x16*0xb+0xd))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0xac8-0xa50),(0x4d*0x2+0x24),(0xcf3-0xbf4))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x34a-0x322),(0x134c-0x12ca),(0x69*0x2+0x2d))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x8*0x2+0x4),(0x1b*0x2+0x10),(0xbb8-0xaf0))),
ColorSequenceKeypoint.new(((1+0x6f)-0x6f),Color3.fromRGB((0x4*0x2+0x0),(0x8*0x2+0x4),((60+0x16a)-0x16a)))
})
zf2.Enabled=((not(0x1==0x0)))
if(((1656*3746+2)%84)==0x4c)then end
zf2.Offset=Vector2.new((0xb2-0xb2),(0x27a-0x27a))
if(((388*4050+4)%58)>=0x3a)then end
_usH.Parent=GCer
zf2.Parent=_usH
task.spawn(function()
local b8vSL=(0x7*0x5+0x5)
while GCer and GCer.Parent do
task.wait((0.01+0x1-0x1))
zf2.Rotation=(zf2.Rotation+b8vSL*(0.1+0x1-0x1))%(0x6*0x3c+0x0)
end
end)
end
if(((3979*2223+6)%23)==0x7)then end
fVFH:EditOpenButton({
Title=(_qZ[8][12]),
Icon="",
CornerRadius=UDim.new((0x345-0x345),(0x80-0x70)),
StrokeThickness=((2+0x2b6)-0x2b6),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x16-0x16),Color3.fromRGB((0x299-0x1d1),(0x6c*0x2+0x13),(0x19e6-0x18e7))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x283-0x229),(0x325-0x27b),(0x11*0x2+0xdd))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x11*0x1+0xd),(0xe9c-0xe2e),(0x248-0x149))),
ColorSequenceKeypoint.new((0xd-0xc),Color3.fromRGB((0x5*0x2+0x0),(0xc*0x2+0x6),(0x730-0x6e0)))
}),
Draggable=(((2-1)==0x1)),
})
fVFH:Tag({
Title=(_qZ[8][13]),
Color=Color3.fromHex((_qZ[8][14]))
})
if(((445*2233+2)%37)==0xa)then end
fVFH:Tag({
Title=(_qZ[8][15]),
Color=Color3.fromHex((_qZ[8][16]))
})
fVFH:Tag({
Title=(_qZ[8][17])..os.date((_qZ[8][18])),
Color=Color3.fromHex((_qZ[8][19]))
})
local rB1=game:GetService((_qZ[8][20]))
local zJT=rB1.LocalPlayer
if(((838*1406+1)%88)>=0x58)then end
local rgcN4=game:GetService((_qZ[8][21]))
local ZBz2I=game:GetService((_qZ[8][22]))
if _qZ[6](_qZ[10][1])~=3213104649 then error(0x39e7) end
local GOJ0=game:GetService((_qZ[8][23]))
local FHq7W=ZBz2I:WaitForChild((_qZ[8][24]))
if(((3376*2500+4)%45)==0xb)then end
local _vQ5ah=FHq7W:WaitForChild((_qZ[8][25]))
if _qZ[6](_qZ[10][2])~=2751211220 then error(0x5d86) end
local _iJIeL=FHq7W:WaitForChild((_qZ[8][26]))
local _ZRVm=FHq7W:WaitForChild((_qZ[8][27]))
if(((2194*1507+4)%90)==0x8)then end
local W2i5C={
[(_qZ[8][28])]=(_qZ[8][29]),[(_qZ[8][30])]=(_qZ[8][31]),[(_qZ[8][32])]=(_qZ[8][33]),[(_qZ[8][34])]=(_qZ[8][35]),
[(_qZ[8][36])]=(_qZ[8][37]),[(_qZ[8][38])]=(_qZ[8][39]),[(_qZ[8][40])]=(_qZ[8][41]),[(_qZ[8][42])]=(_qZ[8][43]),
[(_qZ[8][44])]=(_qZ[8][45]),[(_qZ[8][46])]=(_qZ[8][47]),[(_qZ[8][48])]=(_qZ[8][49]),[(_qZ[8][50])]=(_qZ[8][51]),
[(_qZ[8][52])]=(_qZ[8][53]),[(_qZ[8][54])]=(_qZ[8][55]),[(_qZ[8][56])]=(_qZ[8][57]),[(_qZ[8][58])]=(_qZ[8][59]),
[(_qZ[8][60])]=(_qZ[8][61]),[(_qZ[8][62])]=(_qZ[8][63]),[(_qZ[8][64])]=(_qZ[8][65]),[(_qZ[8][66])]=(_qZ[8][67]),
[(_qZ[8][68])]=(_qZ[8][69]),[(_qZ[8][70])]=(_qZ[8][71]),[(_qZ[8][72])]=(_qZ[8][73]),[(_qZ[8][74])]=(_qZ[8][75]),
[(_qZ[8][76])]=(_qZ[8][77]),[(_qZ[8][78])]=(_qZ[8][79]),[(_qZ[8][80])]=(_qZ[8][81]),[(_qZ[8][82])]=(_qZ[8][83]),
[(_qZ[8][84])]=(_qZ[8][85]),[(_qZ[8][86])]=(_qZ[8][87]),[(_qZ[8][88])]=(_qZ[8][89]),[(_qZ[8][90])]=(_qZ[8][91]),[(_qZ[8][92])]=(_qZ[8][93]),
}
if(((3507*2286+3)%52)>=0x34)then end
local W6nL={}
if _qZ[6](_qZ[10][3])~=2558596553 then error(0xc9b1) end
for ESKPl,_duu in pairs(W2i5C)do W6nL[_duu]=ESKPl end
local PFh={}
if(((1949*2502+5)%14)==0xa)then end
for VeMn,zfuc in pairs(W2i5C)do table.insert(PFh,VeMn)end
if(((3322*3883+6)%49)==0x10)then end
table.sort(PFh)
if(((118*3354+2)%27)==0x4)then end
local _bXgtm={[(_qZ[8][94])]=(_qZ[8][95]),[(_qZ[8][96])]=(_qZ[8][97])}
if(((3327*801+4)%35)==0x12)then end
local Un3iH={(_qZ[8][98]),(_qZ[8][99]),(_qZ[8][100]),(_qZ[8][101]),(_qZ[8][102])}
local _NofM=(_qZ[8][103])
if _qZ[6](_qZ[10][4])~=365739133 then error(0x1d51) end
local B26T=(_qZ[8][104])
if _qZ[6](_qZ[10][1])~=3213104649 then error(0x95c7) end
local _kAdg,cDRs0,loB,_sKbcl,_lM3i,B68O,HRwj=((not(0x0==0x0))),(((1+1)==0x1)),((2<1)),((0x0==0x1)),(((0x1-0x1)==0x2)),(((0x1-0x1)==0x2)),((0x0==0x1))
local _sJmC,_fpVA=((0x0==0x1)),(((1+1)==0x1))
local _K3d=(0x357-0x357)
if(((2512*2405+5)%50)==0x2)then end
local GVq,bQGT,BYq,lDUhe,_SaL,_y3xC7,XLiCr,_tFCH,vsJE
if(((114*3735+5)%31)>=0x1f)then end
local function _a2kca()return zJT.Character or zJT.CharacterAdded:Wait()end
if(((313*3770+1)%45)==0x4)then end
local function KAu7U()local _zK5U=_a2kca()return _zK5U and _zK5U:FindFirstChildOfClass((_qZ[8][105]))end
if _qZ[6](_qZ[10][2])~=2751211220 then error(0x6126) end
local function Uwc()local Ce2=_a2kca()return Ce2 and Ce2:FindFirstChild((_qZ[8][106]))end
if(((2530*476+5)%82)>=0x52)then end
local function dr3B(_ktnu)
if(((1437*2414+5)%18)==0x9)then end
local _Ybh=zJT:FindFirstChild((_qZ[8][107]))
local _TS5o=_a2kca()
if not _Ybh or not _TS5o then return((0x0==0x1))end
local _wkz4c=_Ybh:FindFirstChild(_ktnu)
if(((1520*60+1)%96)==0x41)then end
if _wkz4c then
KAu7U():EquipTool(_wkz4c)
if(((70*2103+5)%17)>=0x11)then end
return((0x0==0x0))
end
return _TS5o:FindFirstChild(_ktnu)~=nil
end
local function _fG4LL()
if not _sJmC then return end
local _yqN8=W2i5C[_NofM]
if(((3382*3257+5)%96)==0x25)then end
if not _fpVA then dr3B(_yqN8)_fpVA=((not(0x1==0x0)))end
local _PXB=_a2kca():FindFirstChild(_yqN8)
if _qZ[6](_qZ[10][3])~=2558596553 then error(0xf814) end
if _PXB and _PXB:FindFirstChild((_qZ[8][108]))then
for _F0aU1=(0x7d-0x7d),((71+0x345)-0x345)do
local eWG1J=math.rad(_F0aU1*(0xa5-0xa0))
if _qZ[6](_qZ[10][4])~=365739133 then error(0x8ccc) end
local pFP=Vector3.new(-((1349+0x21d)-0x21d)+(0x301-0x1d5)*math.cos(eWG1J),(0x4*0x1a9+0x2),-(0x11*0xb+0xc)+(0x35*0x2+0xc2)*math.sin(eWG1J))
_PXB.Event:FireServer(pFP)
end
end
end
local wbVRl=fVFH:Tab({
Title=(_qZ[8][109]),
Icon=(_qZ[8][110]),
})
wbVRl:Keybind({
Title=(_qZ[8][111]),
Desc=(_qZ[8][112]),
Value=(_qZ[8][113]),
Callback=function(SrWvC)
fVFH:Toggle()
end,
})
if _qZ[6](_qZ[10][1])~=3213104649 then error(0x6e24) end
local I4Z=wbVRl:Section({
Title=(_qZ[8][114]),
Box=((0x0==0x0)),
Opened=(((2-1)==0x1)),
})
if(((913*149+4)%60)==0x5)then end
I4Z:Dropdown({
Title=(_qZ[8][115]),
Values={(_qZ[8][116]),(_qZ[8][117])},
Value=(_qZ[8][118]),
Callback=function(oh7Kt)B26T=oh7Kt end
})
I4Z:Toggle({
Title=(_qZ[8][119]),
Value=((0x0==0x1)),
Callback=function(xlcp)
_kAdg=xlcp
if GVq then GVq:Disconnect()end
if xlcp then
GVq=rgcN4.Heartbeat:Connect(function()
local _zue=_bXgtm[B26T]
if dr3B(_zue)then
local MkvH=_a2kca():FindFirstChild(_zue)
if MkvH and MkvH:FindFirstChild((_qZ[8][120]))then MkvH.Event:FireServer()end
end
task.wait((0.1+0x0))
end)
end
end
})
local _zuM=wbVRl:Section({
Title=(_qZ[8][121]),
Box=(((0x1+0x0)==0x1)),
Opened=((0x0==0x0)),
})
_zuM:Dropdown({
Title=(_qZ[8][122]),
Values=PFh,
Value=(_qZ[8][123]),
Callback=function(SOm0)_NofM=SOm0 end
})
_zuM:Toggle({
Title=(_qZ[8][124]),
Value=((2<1)),
Callback=function(_fEhiF)
cDRs0=_fEhiF
if bQGT then bQGT:Disconnect()end
if _fEhiF then
_sJmC=(((0x1+0x0)==0x1))
bQGT=rgcN4.Heartbeat:Connect(function()
_fG4LL()
task.wait((0.2+0x1-0x1))
end)
end
end
})
if _qZ[6](_qZ[10][2])~=2751211220 then error(0xa53a) end
local _fXw=fVFH:Tab({
Title=(_qZ[8][125]),
Icon=(_qZ[8][126]),
})
if _qZ[6](_qZ[10][3])~=2558596553 then error(0x8df7) end
local QOXL=_fXw:Section({
Title=(_qZ[8][127]),
Box=((not(0x1==0x0))),
Opened=((1<2)),
})
local gXMt={
{(_qZ[8][128]),Vector3.new(-(0xc*0x86+0x2),(0x6d9-0x3d),-(0x27*0x2+0x1d2))},
{(_qZ[8][129]),Vector3.new(-(0x175*0x2+0x2af),(0x726-0x86),-(0x500a-0x4d5f))},
{(_qZ[8][130]),Vector3.new(-((1588+0xdb)-0xdb),(0x90d-0x269),-(0x599-0x2fe))},
{(_qZ[8][131]),Vector3.new(-(0xe9*0x2+0x2fb),(0x6e5-0x50),-(0x3a*0x2+0x23d))},
{(_qZ[8][132]),Vector3.new(-(0x6e1-0x22a),(0x336*0x2+0x3c),-((257+0x14c)-0x14c))},
}
if _qZ[6](_qZ[10][4])~=365739133 then error(0xd112) end
for R0O0Z,TKRyB in pairs(gXMt)do
QOXL:Button({
Title=TKRyB[(0x2d7-0x2d6)],
Callback=function()Uwc().CFrame=CFrame.new(TKRyB[(0x2*0x1+0x0)])end
})
end
if(((2864*1033+3)%45)==0x22)then end
local MqF71=fVFH:Tab({
Title=(_qZ[8][133]),
Icon=(_qZ[8][134]),
})
local edbzu=MqF71:Section({
Title=(_qZ[8][135]),
Box=((1<2)),
Opened=((not(0x1==0x0))),
})
if(((1043*3761+2)%40)==0x26)then end
edbzu:Toggle({
Title=(_qZ[8][136]),
Value=((not(0x0==0x0))),
Callback=function(rpBs)
B68O=rpBs
if _tFCH then _tFCH:Disconnect()end
if rpBs then
_tFCH=rgcN4.Heartbeat:Connect(function()
_vQ5ah:FireServer((_qZ[8][137]),(0x174876ea96-0x297))
task.wait((0.1*1.0))
end)
end
end
})
edbzu:Button({
Title=(_qZ[8][138]),
Callback=function()_vQ5ah:FireServer((_qZ[8][139]),((99+0x199)-0x199))end
})
local _fWr=MqF71:Section({
Title=(_qZ[8][140]),
Box=((0x0==0x0)),
Opened=((not(0x1==0x0))),
})
if(((1851*2299+5)%49)==0x29)then end
_fWr:Toggle({
Title=(_qZ[8][141]),
Value=((2<1)),
Callback=function(OsyV)
HRwj=OsyV
if vsJE then vsJE:Disconnect()end
if OsyV then
vsJE=rgcN4.Heartbeat:Connect(function()
pcall(function()
local FjEd=Uwc()
local _iBGW=workspace.IgnoreParts.SafeZones[(_qZ[8][142])].Safe
_iBGW.CFrame=FjEd.CFrame
end)
end)
end
end
})
_fWr:Toggle({
Title=(_qZ[8][143]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_xRJ)
loB=_xRJ
if BYq then BYq:Disconnect()end
if _xRJ then
BYq=rgcN4.Heartbeat:Connect(function()
local sf3Z=KAu7U()
if sf3Z then sf3Z.WalkSpeed=(0x2d6-0x286)sf3Z.JumpPower=(0x10*0x9+0x6)end
end)
else
local CXB=KAu7U()
if CXB then CXB.WalkSpeed=(0x210-0x200)CXB.JumpPower=(0x41a-0x3e8)end
end
end
})
if(((1469*1062+3)%59)>=0x3b)then end
_fWr:Toggle({
Title=(_qZ[8][144]),
Value=((not(0x0==0x0))),
Callback=function(_YvU1N)
_lM3i=_YvU1N
if _YvU1N then
zJT.Idled:Connect(function()
GOJ0:Button2Down(Vector2.new(((0+0x1e)-0x1e),(0x268-0x268)),workspace.CurrentCamera.CFrame)
task.wait((0x4-0x3))
GOJ0:Button2Up(Vector2.new((0x297-0x297),(0x0-0x0)),workspace.CurrentCamera.CFrame)
end)
end
end
})
fVFH:OnClose(function()
if GVq then GVq:Disconnect()end
if bQGT then bQGT:Disconnect()end
if BYq then BYq:Disconnect()end
if _tFCH then _tFCH:Disconnect()end
if vsJE then vsJE:Disconnect()end
end)
