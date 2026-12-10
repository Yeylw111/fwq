--[[ This file is protected by ylw ]]
local qag={}
qag[1],qag[2],qag[3]=string.byte,string.char,table.concat
qag[4]=(function()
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
qag[6]=function(s)
local h=0
for i=1,#s do h=(h*131+qag[1](s,i))%0x100000000 end
return h%0x100000000
end
qag[5]={}
do local t="XbcRAVzYsDqeWftG" for i=1,#t do qag[5][qag[1](t,i)]=i-1 end end
qag[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=qag[2](qag[4](qag[5][qag[1](s,i*2-1)]*16+qag[5][qag[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=qag[2]((qag[5][qag[1](s,i*2-1)]*16+qag[5][qag[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=qag[4](qag[5][qag[1](s,i*2-1)]*16+qag[5][qag[1](s,i*2)],(k*j)%256) o[j]=qag[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=qag[2]((qag[5][qag[1](s,i*2-1)]*16+qag[5][qag[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=qag[2](qag[4](qag[5][qag[1](s,i*2-1)]*16+qag[5][qag[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=qag[5][qag[1](s,i*2-1)]*16+qag[5][qag[1](s,i*2)] o[j]=qag[2]((255-((e-(k+j*9)%256))%256)) end
end
return qag[3](o)
end
qag[8]={((qag[7]("YqzeVsADRVzDAGAcXstztRsGWDfceWefDYsfsDYqYRVbVRVccAcRXbbGXqqVGeWqfGDXDV",(0x5),1)) .. (qag[7]("YYzzAXAtYYzcVbAcVYqstzWAWsWstYefsYstDsYqRDAtVbVAcAYsXDbXbYtVezfbWqWe",(0x5),1))),((qag[7]("fYfGbbeqRRRsGR",(0x37),3))),((qag[7]("VYVWVDRe",(0x15),1))),((qag[7]("DqssstctsXzc",(0xf9),2))),((qag[7]("WzRVecqzAzezRA",(0xf0),3))),((qag[7]("qbeseeqcqztcGAGbszsfDRscDsDcffDVDzDbfXVezXYbzYYDcXcVczRVYY",(0xe3),5)) .. (qag[7]("qXqfqXGfqYeDqWGbDRsbsbDDWcDsDzDYDfsGfXzGzAzbzVcbYsYDYzYfYs",(0xe3),5)) .. (qag[7]("DzqsqXqVeeeAeAeGsVeefzfffAWzWRWRWXWAWeRYRzRqRccXzbYqYX",(0xe3),5))),((qag[7]("zqAcGsRR",(0x77),3))),((qag[7]("sDYqzfzbVzztzGVq",(0xa7),6))),((qag[7]("cDbAGXGYWWfsWeqDessV",(0x5e),1))),((qag[7]("DVVeGtXVRsYGYRAeetAX",(0x15),3))),((qag[7]("bqRGARctXeRbbebDbDbXbAbV",(0x23),4))),((qag[7]("zeztDtAGARRtAt",(0x92),6))),((qag[7]("fsYbsYWest",(0x9),4)) .. (qag[7]("DAfcsWsqWR",(0x9),4)) .. (qag[7]("qXqRWtDeDz",(0x9),4)) .. (qag[7]("fDYeDb",(0x9),4))),((qag[7]("GeqRWYeDRDVGbR",(0xcb),1))),((qag[7]("bbXffYXcGRettqGVqRfcfesseRfbzq",(0x4a),6))),((qag[7]("DYsYssDfqtWVRc",(0xa7),1))),((qag[7]("RqDYYeVVezAGVDYcWXsWAtRVfRVq",(0x4),3))),((qag[7]("YXqzDVAWseYqAVYX",(0x8d),6))),((qag[7]("bRecWbYXsXcbzR",(0x51),3))),((qag[7]("WGeeecXcWWcttAGXsq",(0xd4),3))),((qag[7]("czbVXXXttftV",(0x48),1))),((qag[7]("VcGqbzAAfetR",(0x90),4)) .. (qag[7]("VXcctbAbfWXV",(0x90),4)) .. (qag[7]("VcbXGsAbtzGV",(0x90),4))),((qag[7]("cftetctXGGffGDGfGbtt",(0xbe),5))),((qag[7]("WRGfGXGctDGRWeWGWGfs",(0xc7),5))),((qag[7]("tbDteeGsDWsqGWDDDzWVqesY",(0x82),5))),((qag[7]("RAYYVYtWqtsG",(0xd0),1)) .. (qag[7]("ReAtYqtRDseY",(0xd0),1)) .. (qag[7]("RVzfVftbDeez",(0xd0),1)) .. (qag[7]("ReYtAbtWDGqD",(0xd0),1))),((qag[7]("tftVfbfteGWRqX",(0x49),2))),((qag[7]("WXtAfWfRfYfsqGWzezeteGeD",(0x7e),4))),((qag[7]("YbstszsqYzYVzWYcYcAAzbVDVcVXAG",(0xda),4))),((qag[7]("VfARVfAqcWcVbYcXXGtVGqfAWV",(0x8),1))),((qag[7]("YRztzsVfVbzqRsRARzcDcAXWXWXXbD",(0x61),6))),((qag[7]("AWRtRzRqbb",(0xbd),2))),((qag[7]("YVbGRAzzXDXfVYGcGbAqtWXs",(0x6b),4))),((qag[7]("RXXtGXeqYzXDAXsttcXDczqDbRqtVcADVz",(0xc8),3)) .. (qag[7]("zDVcqttbsDGzeDfXbtDcGDezqqGXWtzc",(0xc8),3))),((qag[7]("DzsGVfsbYqzWVR",(0xf9),2))),((qag[7]("eRWbWYetezqe",(0x9a),4)) .. (qag[7]("WcfXeWezqXeW",(0x9a),4)) .. (qag[7]("fXWteseDec",(0x9a),4))),((qag[7]("fVtGtXGGtYGRfWtqGqWWfbfe",(0x42),5))),((qag[7]("zWcYcDcAXcRqRARDcA",(0x9e),5))),((qag[7]("fAGetGfcWWfcsDGGWqfYfb",(0x4a),5))),((qag[7]("XsARGffscWWsesbq",(0x2a),2)) .. (qag[7]("ADXeXfRbGRGRcXec",(0x2a),2)) .. (qag[7]("tRttRDGzWGczeWWe",(0x2a),2))),((qag[7]("WWGRtYtqGAtqsbGYWcWGWD",(0x46),5))),((qag[7]("WAeqebeqtAsfsXYqDf",(0xd8),6))),((qag[7]("eqAXzzYGzzDsztcAcqbc",(0xe6),3))),((qag[7]("qRDDDXDDWRzbVGVzVqVARzARcDbtRz",(0x81),6))),((qag[7]("GRRqYVtGDRDtXDAXAqqctWWVDf",(0x49),3))),((qag[7]("cWccbDccAWtGtetcfzWefbWstc",(0x1c),6))),((qag[7]("cbsAzeDfbbssqtAczDfWfX",(0x95),3))),((qag[7]("fGfVWWfVGGebqbDAseeb",(0xea),6))),((qag[7]("zVVGVsRGXVARAqRGbe",(0xc2),2))),((qag[7]("bsRAXWbYGYeXWtWGfcqX",(0x42),1))),((qag[7]("YWbqXsAVsXscAXqtcWWqWq",(0xee),3))),((qag[7]("tsqDqYecWWqqzRYzAA",(0xab),1))),((qag[7]("qRefefqVeRqDVVsRDXsesV",(0xa8),4))),((qag[7]("btYXqcGYDcXsVqtWtteXYcXz",(0x32),3))),((qag[7]("fcGWGctstGfDsRGVWWWDWe",(0xc7),5))),((qag[7]("tDfDqseXeXsRfDVVYzAVAD",(0x9e),1))),((qag[7]("zszcVeAcXsVXAbAbcfbc",(0xbe),2))),((qag[7]("XYGfGAGfcYWqWzeqebeDWt",(0x9),6))),((qag[7]("VtfzcRsAqbsXADGttfDqcqeDtG",(0xb1),3))),((qag[7]("ffsWDzfqGsGAqcWGWAeYffGD",(0x99),5))),((qag[7]("XAzfVRbtAzzfbqDYsRtfebDDGD",(0x75),5)) .. (qag[7]("zqVqbzYWVbbAAeqGtbebeetYDb",(0x75),5)) .. (qag[7]("zAbzYsVGbtzzYetVqcsVttqRsb",(0x75),5))),((qag[7]("zbADVRAsRDcfcXcccW",(0x76),6)) .. (qag[7]("VsAfAqRXcqbWRAbq",(0x76),6))),((qag[7]("XYqeAtRcAYssWtbRtzbqftzb",(0x44),3))),((qag[7]("GbbbXDGV",(0x5a),4)) .. (qag[7]("XDGfXqGY",(0x5a),4)) .. (qag[7]("GAXAXzXc",(0x5a),4)) .. (qag[7]("tqbXGWGG",(0x5a),4))),((qag[7]("WzWYWqfsDqetsWsX",(0x88),1))),((qag[7]("beYbVRbDYVqqtXstDYtesfqt",(0xf8),5))),((qag[7]("DzDGsADWDVsY",(0x71),5))),((qag[7]("VfADDezcRDsARGbqztcWXcVW",(0x6d),2))),((qag[7]("YsRWXeAbRfbWAqcDbsVXRYRfcAVGYR",(0x4d),5)) .. (qag[7]("YsczczAGXcRAADcYRfVtcGXscDAeVe",(0x4d),5)) .. (qag[7]("YcbWcGARbVcWAqccbqVfceRXcYAqAt",(0x4d),5)) .. (qag[7]("YsbsXAADbVcXAqXDXGVXbVbXcYAsAV",(0x4d),5)) .. (qag[7]("YeRWbDAXRtbqAeXGXqVGcGbz",(0x4d),5))),((qag[7]("sqsXscDRzVYq",(0xcb),1)) .. (qag[7]("eDDbDYDeVGzf",(0xcb),1)) .. (qag[7]("eYDYDRDszD",(0xcb),1))),((qag[7]("qXqtebqtqtDqYVqbsesGDXsq",(0xad),4))),((qag[7]("WYYzbYsYzAcYGYYztYWYVzcA",(0xa0),3))),((qag[7]("tAWzWAfVffWctDfXftqWebee",(0x52),5))),((qag[7]("GqGsGXfWGV",(0x3a),6))),((qag[7]("sXqfeceq",(0x69),5))),((qag[7]("eDqeDzqf",(0xfa),6))),((qag[7]("RqRsRXbWRV",(0x7a),6))),((qag[7]("cbAYRGAcRqcD",(0x21),4)) .. (qag[7]("beARRRRRRVRR",(0x21),4)) .. (qag[7]("cRARRARXRt",(0x21),4))),((qag[7]("sGqqDDsG",(0xc1),4))),((qag[7]("ztWsWRDG",(0xca),3))),((qag[7]("csAbAfAsAXAXtYbVccbfbY",(0x16),4))),((qag[7]("sGscsDfGGY",(0xf5),3))),((qag[7]("bqGVADtVfVRY",(0x47),2)) .. (qag[7]("btbtAeffGeRz",(0x47),2)) .. (qag[7]("GVXAAqXWXtRc",(0x47),2)) .. (qag[7]("XbbYAstDGWRV",(0x47),2))),((qag[7]("XGDsXVtfVGqVDbWeVztXAG",(0x7b),3))),((qag[7]("VzYYzDYXXbYYAcAGAD",(0x9),5))),((qag[7]("zDzRVWARXDVXAqRfRebV",(0xbf),2))),((qag[7]("qeGWRbbbtRXDYWRGsReARsbqttWbYz",(0x43),3))),((qag[7]("DeDbssDbeezVVqVbAVAzRccYAz",(0x8b),6))),((qag[7]("stezqtcVcqXYqtszqGtYttszWW",(0xe8),3))),((qag[7]("XYsscfcfeYqAqsDqGGRXcz",(0x63),3))),((qag[7]("tAfsfeWcfADAtAfGfsqA",(0x51),5))),((qag[7]("zfsVsAYbcYVVzcVfVY",(0xe0),4))),((qag[7]("eGeVqWeVfGscsWYGYRYe",(0xca),6))),((qag[7]("bzbXXDGXezGXGztctsfAqt",(0x65),2))),((qag[7]("WtWYWfqsGcsWsDDWzc",(0x91),1))),((qag[7]("RVcGcsXGfVbfbeXbXfXbfe",(0x84),2))),((qag[7]("GfGYGXfYDffefzWDWReWeAsG",(0x45),2))),((qag[7]("GtqsqzeAeeeVtGsbeXefeG",(0xdd),5))),((qag[7]("tsXcXDGDXbGWqsfztRftfs",(0x55),4))),((qag[7]("zbVYAtVYsbcDcsbsbWcY",(0x6c),6))),((qag[7]("bsbcXeGcesXVGDGVttfzeb",(0x67),2))),((qag[7]("ecfestGV",(0x7b),3)) .. (qag[7]("AAbGYWfR",(0x7b),3)) .. (qag[7]("RzRqYsVb",(0x7b),3)) .. (qag[7]("ecqDsWXV",(0x7b),3)) .. (qag[7]("GGqb",(0x7b),3))),((qag[7]("tRRDbfWqbYGbeXGGfWDRtfWtYsqfWcVtececAX",(0x21),6)) .. (qag[7]("XGfRXDGYWRGbtbqAtRetsffzeszGeRssVYseYV",(0x21),6)) .. (qag[7]("ceXzfVXsbfeDteXVDetXeVsAesqczVqRsDAWDf",(0x21),6)) .. (qag[7]("VYVRAfzXcRXAqtfeWWDVWYtbYYqzWVVGeqecAX",(0x21),6))),((qag[7]("bGRzczRDcXcscA",(0x2c),4))),((qag[7]("ebsRDDsXszDb",(0x70),5)) .. (qag[7]("scDcsWsseWsz",(0x70),5)) .. (qag[7]("sWDAsssesq",(0x70),5))),((qag[7]("qcDWsGYGsDVbzqYczzVfAtRA",(0xdb),2))),((qag[7]("VVzYzfAGVbcY",(0xf8),1)) .. (qag[7]("YzYYAWAAVzRz",(0xf8),1)) .. (qag[7]("AWzzYqAb",(0xf8),1))),((qag[7]("qGtefGfVfc",(0x5b),2))),((qag[7]("WbYzYczWVG",(0xc7),6))),((qag[7]("ftfYqYqbfb",(0xa1),1))),((qag[7]("bDXXXXXzAb",(0x33),5))),((qag[7]("GzWRDVsAcz",(0x21),3))),((qag[7]("fqDRsGsDYW",(0xe4),6))),((qag[7]("AGYGzXYb",(0x82),5)) .. (qag[7]("zDzVzAYA",(0x82),5)) .. (qag[7]("VVzVzczA",(0x82),5)) .. (qag[7]("VYzeYGzA",(0x82),5))),((qag[7]("VVVbXbYYYRzVztYe",(0x8c),5))),((qag[7]("qXDRDWDsqWzqzqYs",(0x78),5))),((qag[7]("AAAfAbAGbeRXXtXqbGGfGDfb",(0x7),1))),((qag[7]("YbssszszzbzfYeYc",(0xda),4))),((qag[7]("YX",(0x72),3))),((qag[7]("AzAztVbRcAWqGtbRqGtbGeDb",(0x71),6))),((qag[7]("tfWsDYWqfGYeqfWYVfqqsWARtWsDzXcX",(0xfe),6)) .. (qag[7]("tRWGsWtDqsYResesVYsVDzRWDYsGbf",(0xfe),6))),((qag[7]("bsbXbAGYXzGcXV",(0x4d),6))),((qag[7]("zRVbAYVzVAcRccRccW",(0x97),5)) .. (qag[7]("VVzYARVVAGcbcAcR",(0x97),5))),((qag[7]("zbVYVAVARqzcRDcbbfbzbVbG",(0x69),6))),((qag[7]("DWqDqeqzYtqADXDRDA",(0xb2),4))),((qag[7]("betYWtbzzG",(0x68),3))),((qag[7]("XqAVRDcGcW",(0xb5),2))),((qag[7]("tDXGAXtcDV",(0x92),3))),((qag[7]("DGDXzzzcbY",(0xe2),1))),((qag[7]("AWXesGzXfA",(0xd3),3))),((qag[7]("cVbWbqbqfY",(0x46),4))),((qag[7]("ezYtYVAAVWVXcVRf",(0xf1),1)) .. (qag[7]("qWzAYYVbzcVtRtcf",(0xf1),1))),((qag[7]("cVbttWbXXDGetc",(0x88),2))),((qag[7]("AGeWzeRsqzbAtcqRRGqWGqbe",(0x1e),3))),((qag[7]("eGetcWGteeWeeseq",(0xbf),3))),((qag[7]("zV",(0x3e),2)))}
do
local ok3,b=pcall(function() return qag[1]("A",1)==65 and qag[2](66)=="B" and qag[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xb69f) end
end
qag[10]={"2327297ad840789f971ea800e1","7f09a5233b92","d08650c72b4b660a6b","c78edeb562407f3f"}
if qag[6](qag[10][1])~=2120898174 or qag[6](qag[10][2])~=2943079821 or qag[6](qag[10][3])~=2103711908 or qag[6](qag[10][4])~=1252086195 then error(0x8e02) end
qag[11]=loadstring or load
local _v91r=(qag[11])(game:HttpGet((qag[8][1])))()
local _JVO4g=_v91r:CreateWindow({
Title=(qag[8][2]),
Icon=(qag[8][3]),
Author=(qag[8][4]),
Folder=(qag[8][5]),
Background=(qag[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x546-0x302),(0x14*0x17+0x0)),
Transparency=(0.0*1.0),
Theme=(qag[8][7]),
SideBarWidth=((200+0xde)-0xde),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
local p7S=_JVO4g.UIElements.Main
if(((2568*1285+6)%78)==0x2e)then end
if p7S then
local IzT=Instance.new((qag[8][8]))
if(((3495*4024+4)%36)>=0x24)then end
IzT.Name=(qag[8][9])
if qag[6](qag[10][1])~=2120898174 then error(0x2a12) end
IzT.Thickness=(1.5+0x1-0x1)
if qag[6](qag[10][2])~=2943079821 then error(0x4575) end
IzT.Color=Color3.fromRGB((0x924-0x8e8),(0xd*0xb+0x7),(0x26d9-0x25da))
IzT.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2692*925+1)%63)>=0x3f)then end
local _IYy=Instance.new((qag[8][10]))
if(((3171*803+1)%71)>=0x47)then end
_IYy.Name=(qag[8][11])
_IYy.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x21*0x2+0x86),((235+0x2be)-0x2be),(0xff0-0xef1))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x22*0x2+0x34),((190+0x269)-0x269),(0xbf4-0xaf5))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x13*0x2+0x2),(0x17*0x2+0x54),(0x11ee-0x10ef))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x2b2-0x29e),(0xc*0x2+0x2e),(0xcc-0x4))),
ColorSequenceKeypoint.new((0x37f-0x37e),Color3.fromRGB((0x6*0x1+0x2),(0x351-0x33d),((60+0x10)-0x10)))
})
if qag[6](qag[10][3])~=2103711908 then error(0x1968) end
_IYy.Enabled=(((2-1)==0x1))
_IYy.Offset=Vector2.new(((0+0x35c)-0x35c),(0x141-0x141))
if qag[6](qag[10][4])~=1252086195 then error(0x39aa) end
IzT.Parent=p7S
_IYy.Parent=IzT
task.spawn(function()
local ETiX=(0x370-0x348)
while p7S and p7S.Parent do
task.wait((0.01+0x0))
_IYy.Rotation=(_IYy.Rotation+ETiX*(0.1+0x0))%((360+0x220)-0x220)
end
end)
end
_JVO4g:EditOpenButton({
Title=(qag[8][12]),
Icon="",
CornerRadius=UDim.new((0x334-0x334),((16+0x19)-0x19)),
StrokeThickness=((2+0x257)-0x257),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x178)-0x178),Color3.fromRGB((0x2c1-0x1f9),((235+0x2d1)-0x2d1),(0x296-0x197))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x1d*0x2+0x20),((170+0x27)-0x27),(0x276-0x177))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x396-0x378),(0x906-0x898),((255+0x1b4)-0x1b4))),
ColorSequenceKeypoint.new((0x3c-0x3b),Color3.fromRGB((0x5*0x2+0x0),(0x346-0x328),(0xf*0x2+0x32)))
}),
Draggable=(((2-1)==0x1)),
})
_JVO4g:Tag({
Title=(qag[8][13]),
Color=Color3.fromHex((qag[8][14]))
})
_JVO4g:Tag({
Title=(qag[8][15]),
Color=Color3.fromHex((qag[8][16]))
})
_JVO4g:Tag({
Title=(qag[8][17])..os.date((qag[8][18])),
Color=Color3.fromHex((qag[8][19]))
})
if(((2726*2719+1)%11)==0x1)then end
local Hk9Ns=_JVO4g:Tab({Title=(qag[8][20]),Icon=(qag[8][21])})
if(((1978*3101+5)%13)>=0xd)then end
Hk9Ns:Keybind({
Title=(qag[8][22]),
Desc=(qag[8][23]),
Value=(qag[8][24]),
Callback=function(_fMxUN)
_JVO4g:Toggle()
end,
})
local _RASGm=nil
local GNs7=((not(0x0==0x0)))
Hk9Ns:Toggle({
Title=(qag[8][25]),
Desc=(qag[8][26]),
Default=(((0x1-0x1)==0x2)),
Callback=function(bqR)
if bqR then
if _RASGm and not GNs7 then
return
end
GNs7=(((1+1)==0x1))
_RASGm=task.spawn(function()
local als=game:GetService((qag[8][27]))
local _MleGm=als.LocalPlayer
local zVr=_MleGm.Character or _MleGm.CharacterAdded:Wait()
local geG=workspace:WaitForChild((qag[8][28]))
local function uMsfl(XVw)
if not XVw or not XVw:IsA((qag[8][29]))then return end
if not XVw.Enabled then return end
XVw.MaxActivationDistance=(0x84f*0x2+0x2ea)
XVw.RequiresLineOfSight=((2<1))
XVw:InputHoldBegin()
task.wait(XVw.HoldDuration)
XVw:InputHoldEnd()
end
local function lwn(uMoDV)
local _bEZI={}
for _opw,BEz in ipairs(uMoDV:GetDescendants())do
if BEz.Name==(qag[8][30])and BEz:IsA((qag[8][31]))then
table.insert(_bEZI,BEz)
end
end
return _bEZI
end
while not GNs7 do
task.wait((0x23c-0x23c))
if not geG or not geG.Parent then
break
end
for EpU7V,_MAk in ipairs(geG:GetChildren())do
if _MAk:IsA((qag[8][32]))then
local Lvi=lwn(_MAk)
for OZCC,DzF2f in ipairs(Lvi)do
if GNs7 then break end
uMsfl(DzF2f)
end
end
end
end
_RASGm=nil
end)
else
GNs7=((0x0==0x0))
_RASGm=nil
end
end
})
local _D9O=((not(0x0==0x0)))
Hk9Ns:Toggle({
Title=(qag[8][33]),
Desc=(qag[8][34]),
Default=(((0x1-0x1)==0x2)),
Callback=function(vQgF8)
_D9O=vQgF8
if vQgF8 then
while _D9O do
local _u9z={
[(0x83-0x82)]=(qag[8][35])
}
game:GetService((qag[8][36])):WaitForChild((qag[8][37])):WaitForChild((qag[8][38])):InvokeServer(unpack(_u9z))
task.wait((0.01+0x0))
end
end
end
})
if qag[6](qag[10][1])~=2120898174 then error(0xaec7) end
local ZTi=(qag[8][39])
Hk9Ns:Dropdown({
Title=(qag[8][40]),
Values={
(qag[8][41]),(qag[8][42]),(qag[8][43]),(qag[8][44]),(qag[8][45]),
(qag[8][46]),(qag[8][47]),(qag[8][48]),(qag[8][49]),(qag[8][50]),
(qag[8][51]),(qag[8][52]),(qag[8][53]),(qag[8][54]),(qag[8][55]),(qag[8][56]),(qag[8][57])
},
Value=(qag[8][58]),
Callback=function(_k21Mr)
ZTi=_k21Mr
print((qag[8][59]),ZTi)
end
})
if qag[6](qag[10][2])~=2943079821 then error(0xe21c) end
local qW1=nil
local Nrukj=(((0x1-0x1)==0x2))
if qag[6](qag[10][3])~=2103711908 then error(0x1c49) end
Hk9Ns:Toggle({
Title=(qag[8][60]),
Desc=(qag[8][61]),
Default=(((1+1)==0x1)),
Callback=function(dOIRZ)
if dOIRZ then
if qW1 and not Nrukj then return end
Nrukj=((0x0==0x1))
qW1=task.spawn(function()
local _oqX=game:GetService((qag[8][62]))
:WaitForChild((qag[8][63]))
:WaitForChild((qag[8][64]))
while not Nrukj do
local _mTlx={
(qag[8][65]),
ZTi
}
pcall(function()
_oqX:InvokeServer(unpack(_mTlx))
end)
task.wait((0x3c-0x3c))
end
qW1=nil
end)
else
Nrukj=((1<2))
qW1=nil
end
end
})
local Hk9Ns=_JVO4g:Tab({Title=(qag[8][66]),Icon=(qag[8][67])})
local wtzr=((0x0==0x1))
local zAQM={}
local wtzr=((2<1))
if qag[6](qag[10][4])~=1252086195 then error(0x5901) end
local roa={}
if(((2295*3201+6)%62)==0x2b)then end
local wtzr=(((0x1-0x1)==0x2))
if(((1172*1945+2)%29)==0x10)then end
local zAQM={}
Hk9Ns:Toggle({
Title=(qag[8][68]),
Desc=(qag[8][69]),
Default=(((0x1-0x1)==0x2)),
Callback=function(kgji)
if kgji then
wtzr=(((0x1-0x1)==0x2))
task.spawn(function()
local CTrW=game:GetService((qag[8][70])):WaitForChild((qag[8][71]))
local _dI4u7=CTrW:WaitForChild((qag[8][72]))
while not wtzr do
task.wait((0.2+0x1-0x1))
local coZ=workspace:FindFirstChild((qag[8][73]))
if not coZ then continue end
for Khgjt,_z2vV in ipairs(coZ:GetChildren())do
if not _z2vV:IsA((qag[8][74]))then continue end
local _B9Ns=_z2vV:GetAttribute((qag[8][75]))
if not _B9Ns then continue end
if zAQM[_B9Ns]then continue end
zAQM[_B9Ns]=(((0x1+0x0)==0x1))
task.spawn(function()
local rCLu=_B9Ns
while not wtzr do
if not _z2vV.Parent then
break
end
local k76U=_z2vV:GetAttribute((qag[8][76]))
if k76U~=rCLu then
break
end
local _TpLP=(((1+1)==0x1))
for _gf9h,_fRSwX in ipairs(_z2vV:GetDescendants())do
if _fRSwX:IsA((qag[8][77]))and _fRSwX~=_z2vV then
_TpLP=(((0x1+0x0)==0x1))
break
end
end
if _TpLP then
for _PLMg=(0xb1-0xb0),(0x2a2-0x29d)do
if wtzr then break end
local U6Aq={{{[(qag[8][78])]=_PLMg,[(qag[8][79])]=rCLu}}}
pcall(function()
_dI4u7:FireServer(unpack(U6Aq))
end)
task.wait((0.01+0x1-0x1))
end
else
local _xUK={{{[(qag[8][80])]=rCLu}}}
pcall(function()
_dI4u7:FireServer(unpack(_xUK))
end)
end
task.wait((0.5*1.0))
end
if zAQM[rCLu]then
zAQM[rCLu]=nil
end
end)
end
end
zAQM={}
end)
else
wtzr=(((2-1)==0x1))
end
end
})
if(((641*169+2)%87)==0x36)then end
local ZTi=(qag[8][81])
local _eFe=((0x0==0x1))
if qag[6](qag[10][1])~=2120898174 then error(0xf27d) end
local function UnJ2(uDfn)
return(uDfn:gsub((qag[8][82]),""))
end
Hk9Ns:Dropdown({
Title=(qag[8][83]),
Values={
(qag[8][84]),(qag[8][85]),(qag[8][86]),(qag[8][87]),(qag[8][88]),
(qag[8][89]),(qag[8][90]),(qag[8][91]),(qag[8][92]),(qag[8][93]),
(qag[8][94]),(qag[8][95]),(qag[8][96]),(qag[8][97]),(qag[8][98]),(qag[8][99]),(qag[8][100])
},
Value=(qag[8][101]),
Callback=function(oIT)
ZTi=oIT
end
})
Hk9Ns:Toggle({
Title=(qag[8][102]),
Desc=(qag[8][103]),
Default=(((0x1-0x1)==0x2)),
Callback=function(_nko)
_eFe=_nko
if not _nko then return end
task.spawn(function()
local _GKdb=game:GetService((qag[8][104])).LocalPlayer
local TXjw7=game:GetService((qag[8][105])):WaitForChild((qag[8][106])):WaitForChild((qag[8][107]))
local AfB=CFrame.new((176.70369+0x1-0x1),(201.054993+0x1-0x1),((672+0x2e)-0x2e))
local dh55={
[(qag[8][108])]=CFrame.new((164.290833+0x0),(0xc*0xf+0x5),(348.025513+0x0)),
[(qag[8][109])]=CFrame.new((390.363647+0x1-0x1),(0x31c-0x24c),(377.339386*1.0)),
[(qag[8][110])]=CFrame.new((382.556061+0x0),(214.5+0x0),(742.652771+0x0)),
[(qag[8][111])]=CFrame.new((162.660553+0x1-0x1),(186.5+0x0),(934.095032*1.0)),
[(qag[8][112])]=CFrame.new(-(81.4711914+0x1-0x1),(196.5+0x1-0x1),(870.66095+0x0)),
[(qag[8][113])]=CFrame.new(-(64.4172974+0x1-0x1),(201.5*1.0),(375.661041*1.0))
}
local wv2=((not(0x0==0x0)))
while _eFe do
local gsB=_GKdb.Character
local Ayhj=gsB and gsB:FindFirstChild((qag[8][114]))
if Ayhj then
local _X14rH=UnJ2(ZTi)
local zeH1r=_GKdb.PlayerGui.SeedShop.Frame.ScrollingFrame:FindFirstChild(_X14rH)
if zeH1r then
zeH1r=zeH1r.MainInfo.StockText
end
if zeH1r and zeH1r.Text and zeH1r.Text~=(qag[8][115])then
wv2=((0x0==0x1))
Ayhj.CFrame=AfB
task.wait((0.1+0x1-0x1))
pcall(function()
TXjw7:InvokeServer((qag[8][116]),ZTi)
end)
task.wait((0.5+0x1-0x1))
else
if not wv2 then
pcall(function()
local AE86h=_GKdb.PlayerGui:FindFirstChild((qag[8][117]))
if AE86h then
local hpCI=AE86h.Frame.MiddleBit:FindFirstChild((qag[8][118]))
if hpCI and hpCI.Text and hpCI.Text~=""then
local _Wxq1d=string.lower(string.gsub(hpCI.Text,(qag[8][119]),""))
local HbH=dh55[_Wxq1d]
if HbH then
Ayhj.CFrame=HbH
wv2=((0x0==0x0))
end
end
end
end)
end
task.wait((0.3*1.0))
end
else
task.wait((0.3*1.0))
end
end
end)
end
})
if qag[6](qag[10][2])~=2943079821 then error(0x9393) end
local _D9O=(((0x1-0x1)==0x2))
Hk9Ns:Toggle({
Title=(qag[8][120]),
Desc=(qag[8][121]),
Default=((0x0==0x1)),
Callback=function(o93Kb)
_D9O=o93Kb
if not o93Kb then return end
task.spawn(function()
local heQYq=game:GetService((qag[8][122])).LocalPlayer
local _eOiQr=game:GetService((qag[8][123])):WaitForChild((qag[8][124])):WaitForChild((qag[8][125]))
local OrLfL=CFrame.new((149.3974+0x0),(201.054993+0x0),(671.999878*1.0))
local xp7={
[(qag[8][126])]=CFrame.new((164.290833+0x1-0x1),(0x2a*0x2+0x65),(348.025513+0x1-0x1)),
[(qag[8][127])]=CFrame.new((390.363647+0x0),(0x270-0x1a0),(377.339386*1.0)),
[(qag[8][128])]=CFrame.new((382.556061+0x0),(214.5*1.0),(742.652771*1.0)),
[(qag[8][129])]=CFrame.new((162.660553+0x1-0x1),(186.5*1.0),(934.095032+0x1-0x1)),
[(qag[8][130])]=CFrame.new(-(81.4711914*1.0),(196.5+0x1-0x1),(870.66095+0x1-0x1)),
[(qag[8][131])]=CFrame.new(-(64.4172974+0x0),(201.5+0x1-0x1),(375.661041*1.0))
}
while _D9O do
local _GTl=heQYq.Character
local E1QH=_GTl and _GTl:FindFirstChild((qag[8][132]))
if E1QH then
E1QH.CFrame=OrLfL
task.wait((0.2*1.0))
for fNw=(0xb-0xa),(0x2*0x2+0x1)do
if not _D9O then break end
pcall(function()
_eOiQr:InvokeServer((qag[8][133]))
end)
task.wait((0.1+0x0))
end
pcall(function()
local _ZMF=heQYq.PlayerGui:FindFirstChild((qag[8][134]))
if _ZMF then
local Kx2L=_ZMF.Frame.MiddleBit:FindFirstChild((qag[8][135]))
if Kx2L and Kx2L.Text and Kx2L.Text~=""then
local uaOIs=string.lower(string.gsub(Kx2L.Text,(qag[8][136]),""))
local rC2C1=xp7[uaOIs]
if rC2C1 then
E1QH.CFrame=rC2C1
end
end
end
end)
task.wait(((5+0xbf)-0xbf))
else
task.wait((0.5+0x0))
end
end
end)
end
})
