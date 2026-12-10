--[[ This file is protected by ylw ]]
local _mVy={}
_mVy[1],_mVy[2],_mVy[3]=string.byte,string.char,table.concat
_mVy[4]=(function()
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
_mVy[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_mVy[1](s,i))%0x100000000 end
return h%0x100000000
end
_mVy[5]={}
do local t="VczDqstfYWAGebXR" for i=1,#t do _mVy[5][_mVy[1](t,i)]=i-1 end end
_mVy[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_mVy[2](_mVy[4](_mVy[5][_mVy[1](s,i*2-1)]*16+_mVy[5][_mVy[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_mVy[2]((_mVy[5][_mVy[1](s,i*2-1)]*16+_mVy[5][_mVy[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_mVy[4](_mVy[5][_mVy[1](s,i*2-1)]*16+_mVy[5][_mVy[1](s,i*2)],(k*j)%256) o[j]=_mVy[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_mVy[2]((_mVy[5][_mVy[1](s,i*2-1)]*16+_mVy[5][_mVy[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_mVy[2](_mVy[4](_mVy[5][_mVy[1](s,i*2-1)]*16+_mVy[5][_mVy[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_mVy[5][_mVy[1](s,i*2-1)]*16+_mVy[5][_mVy[1](s,i*2)] o[j]=_mVy[2]((255-((e-(k+j*9)%256))%256)) end
end
return _mVy[3](o)
end
_mVy[8]={((_mVy[7]("fGtztbtetecYVAVfsWqRqtcAsVsD",(0x8),5)) .. (_mVy[7]("tffXtefXtAscqVsAqYqcsRqVszsq",(0x8),5)) .. (_mVy[7]("tfDYfAfDfzVbfeqbszqzqtVsVtVG",(0x8),5)) .. (_mVy[7]("DeDGDttXfAqqstVfqDqGsVsVqqcs",(0x8),5)) .. (_mVy[7]("fXfffVfzDVqRqqqcqsVVqsqeqD",(0x8),5))),((_mVy[7]("eVeDRDAqWYWDAD",(0xe7),6))),((_mVy[7]("eAGtGbGY",(0x3c),2))),((_mVy[7]("qDqszRfRcbzG",(0x85),6))),((_mVy[7]("eRRsRqeeWfWbGq",(0x76),1))),((_mVy[7]("bAXsXYVWezGfGAXtAWYbWcfefXffAtWbYWqfqcDqzGzX",(0x8e),6)) .. (_mVy[7]("XXXzczeseWecAGXsWqAcYfecfYfbtetzWqYWYVffzYzA",(0x8e),6)) .. (_mVy[7]("RzbGbseAGYGfGWGsAtWGWYYDfXARtftDtzqbYzDsDGDs",(0x8e),6)) .. (_mVy[7]("bcecGtXRbGbWeReqGeARAsAVWeYbYcfAffqVDz",(0x8e),6))),((_mVy[7]("GDtstDfs",(0xea),1))),((_mVy[7]("tcszqsDWzXqtqfDz",(0x7f),6))),((_mVy[7]("sAVYYtVsWDGDtXGbsAtA",(0x4e),3))),((_mVy[7]("tcsVqWtRsWsfsfqXszsD",(0xef),4))),((_mVy[7]("sGqWcqqDzXXbAWssXzcVceqW",(0x6d),3))),((_mVy[7]("VcXXAXXbXWbXGX",(0x6b),2))),((_mVy[7]("fszqDzszffftVqqAse",(0x86),1)) .. (_mVy[7]("ftVXcGsefRteVttVsz",(0x86),1))),((_mVy[7]("VefAfecVstDtqY",(0x22),1))),((_mVy[7]("GtbsReGbebXDYGeYeqYGbqRc",(0x27),5))),((_mVy[7]("VefqfDfXfbVXfc",(0x16),5))),((_mVy[7]("cfzAWbfWeqYAtqAeqeqcWtDbtVYc",(0x95),2))),((_mVy[7]("sYYfstqWYeqfDAfq",(0xc8),4))),((_mVy[7]("tssWsVqWqeqzqX",(0x69),6))),((_mVy[7]("YfGtGeWWYtWqWA",(0xea),5))),((_mVy[7]("qDtcssDsqzqAqWDfzezW",(0xa),4))),((_mVy[7]("qDqzDXDGzWVR",(0xb6),2)) .. (_mVy[7]("sqzeDtDVDYcX",(0xb6),2)) .. (_mVy[7]("DXDWzeDtze",(0xb6),2))),((_mVy[7]("btezeWAqGqAzARAfWXYXfq",(0x17),2))),((_mVy[7]("RcRtbXbAbDbzbe",(0x26),6))),((_mVy[7]("tttXsYqRtW",(0xa2),6)) .. (_mVy[7]("sXfzsVqXqs",(0xa2),6)) .. (_mVy[7]("tztqttqsqc",(0xa2),6)) .. (_mVy[7]("qXDs",(0xa2),6))),((_mVy[7]("YctAfzsDsettqzDbDezYqY",(0x83),6))),((_mVy[7]("AcARAfAWAbAAWW",(0xac),4))),((_mVy[7]("zstRtqDRqztzDYtDqXVRfGtb",(0x65),5))),((_mVy[7]("XReDeY",(0xd3),5))),((_mVy[7]("eVAcXWGsbYXDWVVsDAfWDGDG",(0x1c),1))),((_mVy[7]("VbVbVcVsRzXAXsec",(0x6e),2))),((_mVy[7]("DbqDWDsVcRfXqVVbtWztRssq",(0x66),2))),((_mVy[7]("DtARztGe",(0xd8),3))),((_mVy[7]("YsXGeAtXVYDbqWDAtDDzfzte",(0x53),1))),((_mVy[7]("sYfffz",(0x7),5))),((_mVy[7]("fYfXeXYGsAGWYVsYAqtbqAWc",(0xa1),2))),((_mVy[7]("sAsXstqDDDDfqz",(0x8e),6))),((_mVy[7]("feztVzzYtDqRVRfqAWXYYeAA",(0x8d),1))),((_mVy[7]("bGfzeezqfb",(0x39),3))),((_mVy[7]("seqtXtcWDAeGRzcDGzRsefWD",(0x74),6))),((_mVy[7]("szzXDActWDYXfW",(0x3c),3))),((_mVy[7]("cbVfAfbARGYeeVGbfDAAYGsW",(0x35),6))),((_mVy[7]("VtDVcRcfcRVbVqVA",(0x3a),4))),((_mVy[7]("AAsYsDWWzXsDYAcRqqfGcRVb",(0x3a),4))),((_mVy[7]("fVsAsAsqDbDsDVzqqf",(0x85),6))),((_mVy[7]("VWfXqeXcAtWzeWGAXDGzRzXe",(0xd3),1))),((_mVy[7]("scqWzGzRcbRe",(0xae),2))),((_mVy[7]("RRAWWXeqGbGfeeARWAbDAfGW",(0x8b),5))),((_mVy[7]("zfftstefstsq",(0x80),3))),((_mVy[7]("qARfRWDWVAbezbezXfcXezGV",(0x97),4))),((_mVy[7]("qVzecAzqcYzt",(0x6c),6))),((_mVy[7]("WcWfXfAqfDbzWsWAGGYAYcAt",(0xba),2))),((_mVy[7]("tfzeDVDVcRcfXY",(0x2a),1))),((_mVy[7]("YYXcsXcDWGAt",(0xc8),3))),((_mVy[7]("zYcqceVzRc",(0x93),2))),((_mVy[7]("VfsetzXXAWYzeYGbXzGcRDRD",(0xd4),1))),((_mVy[7]("XebVGcAAAXWb",(0x9b),1))),((_mVy[7]("bebYeVccYVRGqAstDzGcXRfb",(0x13),3))),((_mVy[7]("DbVccWcGVR",(0x37),5))),((_mVy[7]("cYqcVXzzbYWtGWDVRXtzzWGt",(0xd8),3))),((_mVy[7]("bceGGc",(0x58),2))),((_mVy[7]("RAXqYqGfbYtWWsYYqRWAfqDq",(0x12),6))),((_mVy[7]("sqqWqcqcqf",(0x95),6))),((_mVy[7]("VzVYsYcsXqqDVGXfzbRqXWcY",(0x2b),2))),((_mVy[7]("qVAAGscReWGDRX",(0xca),3))),((_mVy[7]("XeRzqzRReXzbbcXfcfbcAeVc",(0x15),2))),((_mVy[7]("VsDfDzzbVXVA",(0x29),5))),((_mVy[7]("teVRVVfszcDYfecRVAqDDfzW",(0xc3),5))),((_mVy[7]("DRsDsbqsqf",(0xc),4))),((_mVy[7]("YfDtzXfGqYcWtARRzqsGRRXb",(0x5a),4))),((_mVy[7]("zqVeVYXe",(0x53),1))),((_mVy[7]("AcRXXWYAbeDefcVeDXseqWfXVsfRfR",(0x39),1))),((_mVy[7]("qWfVfXscqYqW",(0xb),5))),((_mVy[7]("GcWGDGtXYRzVfVszVDDDqGXe",(0xc9),6))),((_mVy[7]("RYeYGYAsYbWzWRtsfb",(0xa3),1))),((_mVy[7]("YstRVRqztDRqcRDcbfVbVAeV",(0x9d),6))),((_mVy[7]("ftDfVs",(0x30),3))),((_mVy[7]("RbWbYzAqRGbfYXRfzYffVbzW",(0xe),1))),((_mVy[7]("fWtAsetVsDqesf",(0x9e),6))),((_mVy[7]("WeeYAVqcVVqGqWbfRzAzVRGb",(0xe3),3))),((_mVy[7]("DbcbcfczXfXbRsXR",(0x39),5))),((_mVy[7]("tGfcecfXqbAesRtbWtszsXYc",(0x94),2))),((_mVy[7]("zWDbDGDYzqDz",(0x28),4))),((_mVy[7]("XqbtWesRRVWsAtRAAARXccfD",(0xfd),3))),((_mVy[7]("WXGYWeWYWb",(0xbd),1))),((_mVy[7]("YADWDcfecWDqtXDszqsXRDcYqRRDXc",(0x57),4))),((_mVy[7]("qesVDYzRDWqqtYcqVqVezV",(0x5c),6))),((_mVy[7]("WfzbVVtbcWceftcsDefbVbzD",(0xbe),5))),((_mVy[7]("qRfefqfVsbsf",(0xef),4))),((_mVy[7]("cbADYRRAWRYqAqbcRtYbXfVf",(0xe8),1))),((_mVy[7]("GWtqfAqbqG",(0xee),1))),((_mVy[7]("qXVWDcsfzWcGseDRtAzDsfqW",(0xd3),5))),((_mVy[7]("cGXRDVXf",(0x63),3))),((_mVy[7]("YqGsbAWWWDetfcsVGzfVsqWA",(0xad),2))),((_mVy[7]("AWWbYXWYfD",(0x18),2))),((_mVy[7]("YcbRRWtXDtDestVtqfDetRtz",(0x57),1))),((_mVy[7]("fezbDtzszzzbfcVfzVDszRVq",(0x1e),5))),((_mVy[7]("fXfRfXfqsscfsXqXqGqfcs",(0xcd),2))),((_mVy[7]("tRfVtRtsqtVYsAqszt",(0xcc),2))),((_mVy[7]("bVGRGVAAGWXfWWWzYGfDYf",(0xd2),6))),((_mVy[7]("RYbAbVeteDbReRXVWqAWGGAVAG",(0xd4),5))),((_mVy[7]("XtbYbbbWebXzWzAfGWAzGs",(0x58),5))),((_mVy[7]("bcYDYYAGbXRtAeeRRAGDefbW",(0x9b),5))),((_mVy[7]("GfefesWcVsVYffVzcqzctYtD",(0x44),1))),((_mVy[7]("RXWfGefseARDDWDD",(0xb7),3))),((_mVy[7]("tDsGsesssWsssqzq",(0x94),5)) .. (_mVy[7]("fWqcsXqVtfsGqRDq",(0x94),5))),((_mVy[7]("ztYYRAcbRXqVGzRt",(0xd2),3))),((_mVy[7]("VRzcVccRVA",(0x3d),1))),((_mVy[7]("cXzqfqDcVVsR",(0x71),2)) .. (_mVy[7]("cXqRfqDDzbtV",(0x71),2)) .. (_mVy[7]("sYcffszsVWsb",(0x71),2))),((_mVy[7]("zRttcR",(0xb8),3))),((_mVy[7]("WYqGzXfWcYeXtGtWtX",(0x10),3)) .. (_mVy[7]("AAfYzXcWRADXVGfYqX",(0x10),3))),((_mVy[7]("bVXzbGbfbXGYeYeqGees",(0x7d),4))),((_mVy[7]("YWfqfVtYqettsDqGqtzY",(0xcf),2))),((_mVy[7]("XsebWAGAecfXbAWWtqWsYGqY",(0x28),6))),((_mVy[7]("qGVYVqqGcqDcszDcczsGszqs",(0xd0),5))),((_mVy[7]("eqYDqXfRfsDzffYYctqYsqRX",(0xdc),6))),((_mVy[7]("sfstRcqzVGbfcWRGGGcVXVAV",(0x7d),6))),((_mVy[7]("qXVbbYVWRRGeVcczAVbzbXYY",(0x66),6))),((_mVy[7]("DcsGfsVftRqVVeteqY",(0xeb),5)) .. (_mVy[7]("DesGtqVAqGqsVessfz",(0xeb),5))),((_mVy[7]("XqbfefbcWW",(0x4d),2))),((_mVy[7]("WWYcqXtXfsDzYXfYcYqGteRb",(0xdc),6))),((_mVy[7]("tffecYteteRA",(0xdb),6)) .. (_mVy[7]("YbffcfqAtGRe",(0xdb),6)) .. (_mVy[7]("YstWcWDADGRe",(0xdb),6))),((_mVy[7]("WqfAqqGGbVRcGbAqfAbVYWGf",(0x39),3))),((_mVy[7]("AWAzqDffYezYsAfqVA",(0xea),6)) .. (_mVy[7]("GfAcqcfqWsztYVqGVb",(0xea),6))),((_mVy[7]("bfeRsbWbfYqf",(0x23),6))),((_mVy[7]("bGAzAVRVWAWXtA",(0xa9),1))),((_mVy[7]("AqWezAtAqscqsVqfRYcADRbb",(0xba),6))),((_mVy[7]("ebbfRcqczGcVqYzRze",(0xcc),5))),((_mVy[7]("ttqAqqWGVGcsqVDXVszWqtfW",(0x4a),1))),((_mVy[7]("fWsWWXqGeYfXWYtYbXRDzzeD",(0xe0),3))),((_mVy[7]("AfezqtsXcARcsqtccYfV",(0x23),3))),((_mVy[7]("qAqqRqYAWzXsYfGVbtYGYt",(0xe2),4))),((_mVy[7]("fGDbzcqRVYcs",(0x4d),5))),((_mVy[7]("fGfXtXtAstqbsDDe",(0xa7),6))),((_mVy[7]("GDbcRDGXYtbR",(0xf3),2))),((_mVy[7]("etAXWXeWAsAWbeGRGq",(0x10),5))),((_mVy[7]("eGGfezGDYb",(0x36),2))),((_mVy[7]("tDeGVzRXqtsW",(0xd7),3)) .. (_mVy[7]("tqzWWtXGDbqq",(0xd7),3)) .. (_mVy[7]("RWYfVGctAX",(0xd7),3))),((_mVy[7]("eAXeRteebt",(0x4b),5))),((_mVy[7]("AGqqVttbVYRzcVzXGXqffVYA",(0xf4),3))),((_mVy[7]("RGGfYDeVGeAVeWWAWqbbYfGc",(0xd),5))),((_mVy[7]("ztqzzADtDDcRzfbVVzcscDVYRG",(0x28),4))),((_mVy[7]("VcVtGADVRYDYXtVAbtcsfRAq",(0xea),3))),((_mVy[7]("YVzscXfzcDVqtDcqzb",(0x60),4)))}
do
local ok3,b=pcall(function() return _mVy[1]("A",1)==65 and _mVy[2](66)=="B" and _mVy[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x79da) end
end
_mVy[10]={"28d85d4c5c9b83639bec520e723f","512ed7f28b6769d990a4c29afb75","875aaebded33762b729b","cd998755369ed1971c","38e3f9bc73419be8437","772118438491e3b2bbc787f65d1f"}
if _mVy[6](_mVy[10][1])~=988591270 or _mVy[6](_mVy[10][2])~=3887195916 or _mVy[6](_mVy[10][3])~=501032791 or _mVy[6](_mVy[10][4])~=3056433416 or _mVy[6](_mVy[10][5])~=4293197660 or _mVy[6](_mVy[10][6])~=3313326754 then error(0x963c) end
_mVy[11]=loadstring or load
local T7qg1=(_mVy[11])(game:HttpGet((_mVy[8][1])))()
if _mVy[6](_mVy[10][1])~=988591270 then error(0xdb2f) end
local LPABc=T7qg1:CreateWindow({
Title=(_mVy[8][2]),
Icon=(_mVy[8][3]),
Author=(_mVy[8][4]),
Folder=(_mVy[8][5]),
Background=(_mVy[8][6]),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset(((580+0x269)-0x269),((460+0xd0)-0xd0)),
Transparency=(0.0+0x0),
Theme=(_mVy[8][7]),
SideBarWidth=(0x3*0x42+0x2),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if(((3723*2482+4)%14)==0x6)then end
local _kPZ=LPABc.UIElements.Main
if(((331*3898+2)%31)==0x8)then end
if _kPZ then
local _d6n7=Instance.new((_mVy[8][8]))
if(((2468*136+4)%34)==0x21)then end
_d6n7.Name=(_mVy[8][9])
_d6n7.Thickness=(1.5+0x1-0x1)
if _mVy[6](_mVy[10][2])~=3887195916 then error(0xc3a5) end
_d6n7.Color=Color3.fromRGB((0xa*0x2+0x28),(0x19*0x6+0x0),(0x69*0x2+0x2d))
if(((3060*4019+3)%54)>=0x36)then end
_d6n7.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local g6au2=Instance.new((_mVy[8][10]))
g6au2.Name=(_mVy[8][11])
g6au2.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1f8-0x1f8),Color3.fromRGB((0x1e78-0x1db0),((235+0x313)-0x313),(0x394-0x295))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB(((120+0xc1)-0xc1),(0x3f4-0x336),(0x19*0xa+0x5))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x2*0x2+0x24),(0x15*0x6+0x4),(0xb*0x17+0x2))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x10*0x1+0x4),(0x16*0x3+0x4),(0x15*0x9+0xb))),
ColorSequenceKeypoint.new((0x2f5-0x2f4),Color3.fromRGB((0x3*0x2+0x2),(0x13*0x1+0x1),(0x19*0x2+0xa)))
})
if(((2463*3576+5)%45)==0xa)then end
g6au2.Enabled=(((2-1)==0x1))
g6au2.Offset=Vector2.new((0x18c-0x18c),(0x17f-0x17f))
_d6n7.Parent=_kPZ
if _mVy[6](_mVy[10][3])~=501032791 then error(0x9bb4) end
g6au2.Parent=_d6n7
task.spawn(function()
local gryA=(0x578-0x550)
while _kPZ and _kPZ.Parent do
task.wait((0.01+0x1-0x1))
g6au2.Rotation=(g6au2.Rotation+gryA*(0.1+0x1-0x1))%(0x5b*0x2+0xb2)
end
end)
end
LPABc:EditOpenButton({
Title=(_mVy[8][12]),
Icon="",
CornerRadius=UDim.new((0x228-0x228),(0xc*0x1+0x4)),
StrokeThickness=(0x6-0x4),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x4-0x4),Color3.fromRGB((0x190-0xc8),(0x14e-0x63),(0xcf3-0xbf4))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x1d*0x3+0x3),(0x2c9-0x21f),(0x6f9-0x5fa))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0xf*0x2+0x0),(0x1b*0x2+0x38),(0x14*0xc+0xf))),
ColorSequenceKeypoint.new(((1+0x28f)-0x28f),Color3.fromRGB((0xdc-0xd2),(0x333-0x315),(0x2*0x28+0x0)))
}),
Draggable=(((2-1)==0x1)),
})
if(((2006*1010+5)%41)==0xc)then end
LPABc:Tag({
Title=(_mVy[8][13]),
Color=Color3.fromHex((_mVy[8][14]))
})
if _mVy[6](_mVy[10][4])~=3056433416 then error(0xf9bd) end
LPABc:Tag({
Title=(_mVy[8][15]),
Color=Color3.fromHex((_mVy[8][16]))
})
if(((1726*1544+1)%42)>=0x2a)then end
LPABc:Tag({
Title=(_mVy[8][17])..os.date((_mVy[8][18])),
Color=Color3.fromHex((_mVy[8][19]))
})
if _mVy[6](_mVy[10][5])~=4293197660 then error(0x1e07) end
local Tvpur=game:GetService((_mVy[8][20]))
local _etno=Tvpur.LocalPlayer
if _mVy[6](_mVy[10][6])~=3313326754 then error(0xe215) end
local PMD=game:GetService((_mVy[8][21]))
local qORV=game:GetService((_mVy[8][22]))
local zVY=game:GetService((_mVy[8][23]))
if(((1823*2444+6)%17)>=0x11)then end
local CLU=qORV:WaitForChild((_mVy[8][24]))
if _mVy[6](_mVy[10][1])~=988591270 then error(0xf958) end
local _jxBu=CLU:WaitForChild((_mVy[8][25]))
if _mVy[6](_mVy[10][2])~=3887195916 then error(0xbd66) end
local _dvBXH=CLU:WaitForChild((_mVy[8][26]))
local TBY71=CLU:WaitForChild((_mVy[8][27]))
local _LF1={
[(_mVy[8][28])]=(_mVy[8][29]),[(_mVy[8][30])]=(_mVy[8][31]),[(_mVy[8][32])]=(_mVy[8][33]),[(_mVy[8][34])]=(_mVy[8][35]),
[(_mVy[8][36])]=(_mVy[8][37]),[(_mVy[8][38])]=(_mVy[8][39]),[(_mVy[8][40])]=(_mVy[8][41]),[(_mVy[8][42])]=(_mVy[8][43]),
[(_mVy[8][44])]=(_mVy[8][45]),[(_mVy[8][46])]=(_mVy[8][47]),[(_mVy[8][48])]=(_mVy[8][49]),[(_mVy[8][50])]=(_mVy[8][51]),
[(_mVy[8][52])]=(_mVy[8][53]),[(_mVy[8][54])]=(_mVy[8][55]),[(_mVy[8][56])]=(_mVy[8][57]),[(_mVy[8][58])]=(_mVy[8][59]),
[(_mVy[8][60])]=(_mVy[8][61]),[(_mVy[8][62])]=(_mVy[8][63]),[(_mVy[8][64])]=(_mVy[8][65]),[(_mVy[8][66])]=(_mVy[8][67]),
[(_mVy[8][68])]=(_mVy[8][69]),[(_mVy[8][70])]=(_mVy[8][71]),[(_mVy[8][72])]=(_mVy[8][73]),[(_mVy[8][74])]=(_mVy[8][75]),
[(_mVy[8][76])]=(_mVy[8][77]),[(_mVy[8][78])]=(_mVy[8][79]),[(_mVy[8][80])]=(_mVy[8][81]),[(_mVy[8][82])]=(_mVy[8][83]),
[(_mVy[8][84])]=(_mVy[8][85]),[(_mVy[8][86])]=(_mVy[8][87]),[(_mVy[8][88])]=(_mVy[8][89]),[(_mVy[8][90])]=(_mVy[8][91]),[(_mVy[8][92])]=(_mVy[8][93]),
}
local _hW0Xi={}
for uJ7,_PPSUf in pairs(_LF1)do _hW0Xi[_PPSUf]=uJ7 end
if _mVy[6](_mVy[10][3])~=501032791 then error(0xf32e) end
local LuXi={}
if(((2973*2737+3)%84)>=0x54)then end
for _l6V,qF5q in pairs(_LF1)do table.insert(LuXi,_l6V)end
if(((3048*3383+5)%28)==0x8)then end
table.sort(LuXi)
if(((2964*1338+5)%76)>=0x4c)then end
local _VVtR={[(_mVy[8][94])]=(_mVy[8][95]),[(_mVy[8][96])]=(_mVy[8][97])}
if _mVy[6](_mVy[10][4])~=3056433416 then error(0xc0fe) end
local HOs4r={(_mVy[8][98]),(_mVy[8][99]),(_mVy[8][100]),(_mVy[8][101]),(_mVy[8][102])}
local o4HS=(_mVy[8][103])
local jxV=(_mVy[8][104])
if(((1831*895+4)%84)>=0x54)then end
local EkuxD,pJ523,IgV,_FV9,mxm,dYbQ4,JTfPj=(((0x1-0x1)==0x2)),((2<1)),(((0x1-0x1)==0x2)),((0x0==0x1)),(((0x1-0x1)==0x2)),(((1+1)==0x1)),((2<1))
local sY5,jDyo2=((not(0x0==0x0))),(((0x1-0x1)==0x2))
local L48=(0x1ac-0x1ac)
local uHLe,Xi8yY,ZKM,BWS,uBx,wGavM,aiE,hjf1m,_zN95
local function _pvuXh()return _etno.Character or _etno.CharacterAdded:Wait()end
if(((3631*1325+3)%72)>=0x48)then end
local function _pSn5D()local jE9=_pvuXh()return jE9 and jE9:FindFirstChildOfClass((_mVy[8][105]))end
if(((1529*1755+3)%20)>=0x14)then end
local function aLEWT()local _W2BI3=_pvuXh()return _W2BI3 and _W2BI3:FindFirstChild((_mVy[8][106]))end
if(((1970*540+6)%40)==0x22)then end
local function _HBCzK(_YE1q)
if(((379*3431+3)%12)==0x6)then end
local plGez=_etno:FindFirstChild((_mVy[8][107]))
if(((2104*799+4)%22)>=0x16)then end
local pxA=_pvuXh()
if not plGez or not pxA then return((not(0x0==0x0)))end
local ciEVJ=plGez:FindFirstChild(_YE1q)
if _mVy[6](_mVy[10][5])~=4293197660 then error(0xbfdf) end
if ciEVJ then
_pSn5D():EquipTool(ciEVJ)
return((1<2))
end
return pxA:FindFirstChild(_YE1q)~=nil
end
if _mVy[6](_mVy[10][6])~=3313326754 then error(0xed41) end
local function _LyhkA()
if(((1942*4072+3)%29)==0x13)then end
if not sY5 then return end
if _mVy[6](_mVy[10][1])~=988591270 then error(0xc8e1) end
local FXD=_LF1[o4HS]
if(((1502*339+1)%44)>=0x2c)then end
if not jDyo2 then _HBCzK(FXD)jDyo2=(((0x1+0x0)==0x1))end
local _lk4O=_pvuXh():FindFirstChild(FXD)
if _mVy[6](_mVy[10][2])~=3887195916 then error(0xf02d) end
if _lk4O and _lk4O:FindFirstChild((_mVy[8][108]))then
for bijn=((0+0x2fa)-0x2fa),(0x179-0x132)do
local _dUf=math.rad(bijn*(0x3*0x1+0x2))
local XvuHt=Vector3.new(-((1349+0x2fd)-0x2fd)+(0x24*0x8+0xc)*math.cos(_dUf),(0xc0ce-0xba28),-(0x4*0x2+0xbf)+(0x3b*0x2+0xb6)*math.sin(_dUf))
if _mVy[6](_mVy[10][3])~=501032791 then error(0xe2f4) end
_lk4O.Event:FireServer(XvuHt)
end
end
end
local QR6me=LPABc:Tab({
Title=(_mVy[8][109]),
Icon=(_mVy[8][110]),
})
QR6me:Keybind({
Title=(_mVy[8][111]),
Desc=(_mVy[8][112]),
Value=(_mVy[8][113]),
Callback=function(utQkv)
LPABc:Toggle()
end,
})
local YQcf=QR6me:Section({
Title=(_mVy[8][114]),
Box=((1<2)),
Opened=(((2-1)==0x1)),
})
YQcf:Dropdown({
Title=(_mVy[8][115]),
Values={(_mVy[8][116]),(_mVy[8][117])},
Value=(_mVy[8][118]),
Callback=function(_NaK)jxV=_NaK end
})
if(((2086*3211+2)%66)==0x3)then end
YQcf:Toggle({
Title=(_mVy[8][119]),
Value=((not(0x0==0x0))),
Callback=function(gtX)
EkuxD=gtX
if uHLe then uHLe:Disconnect()end
if gtX then
uHLe=PMD.Heartbeat:Connect(function()
local YPq=_VVtR[jxV]
if _HBCzK(YPq)then
local jFf=_pvuXh():FindFirstChild(YPq)
if jFf and jFf:FindFirstChild((_mVy[8][120]))then jFf.Event:FireServer()end
end
task.wait((0.1*1.0))
end)
end
end
})
if(((1992*3211+4)%80)==0x4b)then end
local sUU1o=QR6me:Section({
Title=(_mVy[8][121]),
Box=(((0x1+0x0)==0x1)),
Opened=(((0x1+0x0)==0x1)),
})
sUU1o:Dropdown({
Title=(_mVy[8][122]),
Values=LuXi,
Value=(_mVy[8][123]),
Callback=function(nIzF7)o4HS=nIzF7 end
})
sUU1o:Toggle({
Title=(_mVy[8][124]),
Value=(((1+1)==0x1)),
Callback=function(arah)
pJ523=arah
if Xi8yY then Xi8yY:Disconnect()end
if arah then
sY5=((1<2))
Xi8yY=PMD.Heartbeat:Connect(function()
_LyhkA()
task.wait((0.2*1.0))
end)
end
end
})
local qn4g5=LPABc:Tab({
Title=(_mVy[8][125]),
Icon=(_mVy[8][126]),
})
if(((1591*2555+4)%86)==0x19)then end
local axKcv=qn4g5:Section({
Title=(_mVy[8][127]),
Box=(((0x1+0x0)==0x1)),
Opened=((0x0==0x0)),
})
local Fd8={
{(_mVy[8][128]),Vector3.new(-(0x20*0x32+0xa),(0x24d*0x2+0x202),-(0x8*0x44+0x0))},
{(_mVy[8][129]),Vector3.new(-(0x10*0x59+0x9),((1696+0x27b)-0x27b),-(0x21*0x14+0x17))},
{(_mVy[8][130]),Vector3.new(-(0x886-0x252),(0x30c*0x2+0x8c),-(0x3bed-0x3952))},
{(_mVy[8][131]),Vector3.new(-((1229+0x31d)-0x31d),(0x19*0x43+0xa),-(0x45fa-0x4349))},
{(_mVy[8][132]),Vector3.new(-((1207+0x279)-0x279),(0xbd*0x2+0x52e),-(0x808-0x707))},
}
for _bA1,tOtU in pairs(Fd8)do
axKcv:Button({
Title=tOtU[(0x12f-0x12e)],
Callback=function()aLEWT().CFrame=CFrame.new(tOtU[(0x2fd-0x2fb)])end
})
end
if _mVy[6](_mVy[10][4])~=3056433416 then error(0x1d55) end
local _zEa6=LPABc:Tab({
Title=(_mVy[8][133]),
Icon=(_mVy[8][134]),
})
local CdMWs=_zEa6:Section({
Title=(_mVy[8][135]),
Box=((not(0x1==0x0))),
Opened=((0x0==0x0)),
})
if _mVy[6](_mVy[10][5])~=4293197660 then error(0x9cab) end
CdMWs:Toggle({
Title=(_mVy[8][136]),
Value=((not(0x0==0x0))),
Callback=function(_RKBGv)
dYbQ4=_RKBGv
if hjf1m then hjf1m:Disconnect()end
if _RKBGv then
hjf1m=PMD.Heartbeat:Connect(function()
_jxBu:FireServer((_mVy[8][137]),((99999999999+0x286)-0x286))
task.wait((0.1*1.0))
end)
end
end
})
CdMWs:Button({
Title=(_mVy[8][138]),
Callback=function()_jxBu:FireServer((_mVy[8][139]),(0x318-0x2b5))end
})
local _wGyGf=_zEa6:Section({
Title=(_mVy[8][140]),
Box=((1<2)),
Opened=(((0x1+0x0)==0x1)),
})
if(((281*3763+3)%26)==0xa)then end
_wGyGf:Toggle({
Title=(_mVy[8][141]),
Value=(((0x1-0x1)==0x2)),
Callback=function(Xxk)
JTfPj=Xxk
if _zN95 then _zN95:Disconnect()end
if Xxk then
_zN95=PMD.Heartbeat:Connect(function()
pcall(function()
local ZyW=aLEWT()
local ySe2=workspace.IgnoreParts.SafeZones[(_mVy[8][142])].Safe
ySe2.CFrame=ZyW.CFrame
end)
end)
end
end
})
if _mVy[6](_mVy[10][6])~=3313326754 then error(0x69cd) end
_wGyGf:Toggle({
Title=(_mVy[8][143]),
Value=(((1+1)==0x1)),
Callback=function(_u1p)
IgV=_u1p
if ZKM then ZKM:Disconnect()end
if _u1p then
ZKM=PMD.Heartbeat:Connect(function()
local CV8s=_pSn5D()
if CV8s then CV8s.WalkSpeed=((80+0x1a4)-0x1a4)CV8s.JumpPower=(0x24c-0x1b6)end
end)
else
local yHz=_pSn5D()
if yHz then yHz.WalkSpeed=((16+0x115)-0x115)yHz.JumpPower=(0x258-0x226)end
end
end
})
if _mVy[6](_mVy[10][1])~=988591270 then error(0x19e9) end
_wGyGf:Toggle({
Title=(_mVy[8][144]),
Value=(((0x1-0x1)==0x2)),
Callback=function(i1F)
mxm=i1F
if i1F then
_etno.Idled:Connect(function()
zVY:Button2Down(Vector2.new((0x29-0x29),(0x296-0x296)),workspace.CurrentCamera.CFrame)
task.wait((0x29c-0x29b))
zVY:Button2Up(Vector2.new((0x2db-0x2db),(0x14c-0x14c)),workspace.CurrentCamera.CFrame)
end)
end
end
})
LPABc:OnClose(function()
if uHLe then uHLe:Disconnect()end
if Xi8yY then Xi8yY:Disconnect()end
if ZKM then ZKM:Disconnect()end
if hjf1m then hjf1m:Disconnect()end
if _zN95 then _zN95:Disconnect()end
end)
