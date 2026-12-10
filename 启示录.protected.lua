--[[ This file is protected by ylw ]]
local c7Q={}
c7Q[1],c7Q[2],c7Q[3]=string.byte,string.char,table.concat
c7Q[4]=(function()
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
c7Q[6]=function(s)
local h=0
for i=1,#s do h=(h*131+c7Q[1](s,i))%0x100000000 end
return h%0x100000000
end
c7Q[5]={}
do local t="WezqfDGVXAsctRYb" for i=1,#t do c7Q[5][c7Q[1](t,i)]=i-1 end end
c7Q[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=c7Q[2](c7Q[4](c7Q[5][c7Q[1](s,i*2-1)]*16+c7Q[5][c7Q[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=c7Q[2]((c7Q[5][c7Q[1](s,i*2-1)]*16+c7Q[5][c7Q[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=c7Q[4](c7Q[5][c7Q[1](s,i*2-1)]*16+c7Q[5][c7Q[1](s,i*2)],(k*j)%256) o[j]=c7Q[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=c7Q[2]((c7Q[5][c7Q[1](s,i*2-1)]*16+c7Q[5][c7Q[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=c7Q[2](c7Q[4](c7Q[5][c7Q[1](s,i*2-1)]*16+c7Q[5][c7Q[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=c7Q[5][c7Q[1](s,i*2-1)]*16+c7Q[5][c7Q[1](s,i*2)] o[j]=c7Q[2]((255-((e-(k+j*9)%256))%256)) end
end
return c7Q[3](o)
end
c7Q[8]={((c7Q[7]("bWDfcGesetteWGGGzXftGsqVDezXfcqYYeDD",(0xd3),3)) .. (c7Q[7]("XWAGtzXcVtXeWGDGRXqRRbzqWfzAGczbAeXf",(0xd3),3)) .. (c7Q[7]("AWeDGGRcVXXWXzfVeAAAfsqVYeWtDbWYGWff",(0xd3),3)) .. (c7Q[7]("esWRbWWGbVsXVRfYqVefXADssbDfYf",(0xd3),3))),((c7Q[7]("XqXGcGGVDcDGGG",(0xaa),6))),((c7Q[7]("cDcAszAV",(0x4),6))),((c7Q[7]("tccfcbRtWqGt",(0x4a),3))),((c7Q[7]("scAXDXAVAqXXGX",(0x15),2))),((c7Q[7]("zVzGzezXzXGffYfcWWWqeAeXWGefDVebeWYbssReYYbVbRYqsGscstXbtAtbtXtqXWtWRftbAfttsfszcfYDsD",(0xa6),5)) .. (c7Q[7]("zsqqqezcVfqqWWWRWAfDWfeRezeeetzqecYRbzYGYVYebWbWtXscssAAADAGAtADAVXGXWXcXAXVYbcfsAsR",(0xa6),5))),((c7Q[7]("RststssY",(0x91),1))),((c7Q[7]("XVAGcbXRVfVtfcfX",(0xc5),1))),((c7Q[7]("RqbzRYRRAGsGsRXqAzGq",(0x84),1))),((c7Q[7]("YAYGYGRARDtbcDRVttcV",(0x4),6))),((c7Q[7]("DqfGqGqqzVeRzVbDWteDWDRf",(0x8b),2))),((c7Q[7]("VczeqXqXfczeYW",(0x2a),1))),((c7Q[7]("AVbsefVW",(0x64),1)) .. (c7Q[7]("teRtGYqt",(0x64),1)) .. (c7Q[7]("RGAczDzY",(0x64),1)) .. (c7Q[7]("AVtGqqVb",(0x64),1)) .. (c7Q[7]("bbRV",(0x64),1))),((c7Q[7]("XsAfVtXGGYVXfY",(0x24),2))),((c7Q[7]("GzXqsfVzDDAeDzztVs",(0x8e),2))),((c7Q[7]("AsXWADsGsctsqV",(0xac),1))),((c7Q[7]("YXbcGYfsADDcqDVReRezGVWYqeDz",(0x66),2))),((c7Q[7]("WttGtVWWceczRVAt",(0x70),2))),((c7Q[7]("AXWtsWsfDbfcDG",(0x64),3))),((c7Q[7]("YXbbYbWzYAbeYR",(0x63),4))),((c7Q[7]("VsGYGDqADcfVfYzA",(0xcd),2)) .. (c7Q[7]("GsGeGWGGDcfVzYfX",(0xcd),2))),((c7Q[7]("GVDYDRGqDXffzcqbqbeD",(0xbc),2))),((c7Q[7]("XfXbAbAeVfGffWfRDY",(0xc6),1))),((c7Q[7]("XGcYGGeYVGeYGVet",(0x98),3))),((c7Q[7]("YGsDWqcqAVYcXDAbRAVAGqtD",(0xd5),2))),((c7Q[7]("qYeeeW",(0x4e),1))),((c7Q[7]("XAqefRVcez",(0x59),4)) .. (c7Q[7]("qqXzDfeqVq",(0x59),4)) .. (c7Q[7]("zVDWVbqRzD",(0x59),4)) .. (c7Q[7]("XVztqc",(0x59),4))),((c7Q[7]("qGzeeReDbAeqWWbXbqRD",(0x7c),2))),((c7Q[7]("WGWcbbbVWqRARtRftARV",(0x21),6))),((c7Q[7]("VDzAqAzcVVDcWbDAAAbGcWAs",(0x8f),1))),((c7Q[7]("GtDRDXDDDfDWWRzczXqY",(0x96),5))),((c7Q[7]("GYGXGsGtfbDVqq",(0xd9),2))),((c7Q[7]("XzAbXbXcXR",(0xc6),4))),((c7Q[7]("DzGtVAGGftDXGfGe",(0xeb),4))),((c7Q[7]("DcDYDGfcqbqsqzzVqb",(0x7f),6))),((c7Q[7]("qctRRVzcYD",(0xa9),4)) .. (c7Q[7]("RXqDRcYWzG",(0xa9),4)) .. (c7Q[7]("YWYWzbtfts",(0xa9),4)) .. (c7Q[7]("qXYAbW",(0xa9),4))),((c7Q[7]("WzzVzceGWYWtefWbeeRDWqbtYt",(0x3b),4))),((c7Q[7]("bWYsYtYYReRAcD",(0x5b),2))),((c7Q[7]("VqAWXWVtVY",(0xd5),4))),((c7Q[7]("bDRctYsDAqsVcccX",(0xda),5))),((c7Q[7]("bVYfRtRVRqtXtWccAq",(0x44),2))),((c7Q[7]("qcqGRGsbDARzRWcYDYzfYWGs",(0xf4),3))),((c7Q[7]("YftYRzsYsG",(0xda),5))),((c7Q[7]("XXsYXWAqXAXbXA",(0x6c),5))),((c7Q[7]("RetqcccbAG",(0x42),2))),((c7Q[7]("tbbeYWbqtAbRYRRG",(0x45),5))),((c7Q[7]("tRbcbXtfRDsbcfXXAA",(0x78),1))),((c7Q[7]("ctRXRfcGtGYzXYbAbeAVYttAAYYqtt",(0xa9),5))),((c7Q[7]("sqtstGtececAAesbAR",(0x9b),4))),((c7Q[7]("tWYsefDbfXAqbb",(0xca),3))),((c7Q[7]("XqVDGRVefX",(0xf4),2))),((c7Q[7]("YRRqtGRRYcRbcqcW",(0x56),5))),((c7Q[7]("YtWXWebRbtbfYRYAbW",(0x57),4))),((c7Q[7]("sXtftXszYsRGcstDRXcctWRRXzbVRX",(0x1f),5))),((c7Q[7]("AtszVXAWXsXGDG",(0x6),2))),((c7Q[7]("WbftWRtcAcDAes",(0x2f),3))),((c7Q[7]("XqsWAWXtXY",(0xc5),4))),((c7Q[7]("XDcDAzXcscGAGVDG",(0xba),1))),((c7Q[7]("YcWVWWbtbcbqYtYXYb",(0x58),4))),((c7Q[7]("cfDDXAXqqsAfGszWVWVGWf",(0xe5),6)) .. (c7Q[7]("ADstfDAGVGzcDAGAWYGs",(0xe5),6))),((c7Q[7]("WRWDWqYDYDbebcRfsfctsc",(0x50),1))),((c7Q[7]("qXzYetWseVbbeq",(0x5e),6))),((c7Q[7]("RGRfttcXRe",(0x16),6))),((c7Q[7]("ARcVtfceAVsqsbst",(0xa0),4))),((c7Q[7]("YeqGttDzWXDYAfVsVz",(0xf6),3))),((c7Q[7]("WGfARtbRqDtRYVzetescWR",(0x1d),2)) .. (c7Q[7]("YfYbqsbVtbzDRecseesR",(0x1d),2))),((c7Q[7]("qbqqztWzefesWzYt",(0x93),2))),((c7Q[7]("cXXXGfGDVefADR",(0xde),1))),((c7Q[7]("XbstAtAXAs",(0xb9),4))),((c7Q[7]("tRbqYGbRtcbbRqRW",(0xc6),5))),((c7Q[7]("fbGcGfGWDbDVDWftDq",(0xf4),4))),((c7Q[7]("DffsDXWtDGVXYtcXsVRVXRYD",(0xb0),1))),((c7Q[7]("DGDXDzDWfXqzqDzeWt",(0xb2),2))),((c7Q[7]("GYqWzzqezVzAzc",(0x9d),5))),((c7Q[7]("VfAeXeVRVb",(0xd4),4))),((c7Q[7]("WAqAeGeVzbYRYcRz",(0x3e),1))),((c7Q[7]("zfRYqcRfbessDVXWXb",(0xb),3))),((c7Q[7]("zDcVteeDtbsAWDAYcX",(0xbf),4))),((c7Q[7]("RXbetWtX",(0xcc),5))),((c7Q[7]("qzRYVstVRzRbRA",(0xec),3))),((c7Q[7]("fYbGbYzGqt",(0xe8),3))),((c7Q[7]("tYtDsRADsqssAeGc",(0x22),2))),((c7Q[7]("WAzDeYeseAeeWsWGWR",(0x3a),4))),((c7Q[7]("RzcYtYstYWttsDRRRscYRVtbccRsbY",(0x1c),5))),((c7Q[7]("AAXDVssfGfGzDADRDVqAfGztzeqA",(0x84),6))),((c7Q[7]("fbfAfcfRqWqXef",(0xba),2))),((c7Q[7]("bbbeYAYRtf",(0x70),2))),((c7Q[7]("zDWceYeDzqeVWcWX",(0x32),5))),((c7Q[7]("ccAbAYAfAqGcGzGWVb",(0xf8),5))),((c7Q[7]("bRsfsftsXqsAtYsfsYRtcfXV",(0x8b),5))),((c7Q[7]("qszzebes",(0xac),2))),((c7Q[7]("esttssWcsXtAbcAG",(0xc7),4)) .. (c7Q[7]("cReGcXRfWXsVAAbG",(0xc7),4)) .. (c7Q[7]("tbYqezRDsqWesctD",(0xc7),4))),((c7Q[7]("RAAsXARRXWYY",(0x97),5)) .. (c7Q[7]("RVsWXtRbcsbc",(0x97),5)) .. (c7Q[7]("RAXqssRRAcbc",(0x97),5))),((c7Q[7]("RcRVRVXzbARWGYeRztDDqeGq",(0x30),1))),((c7Q[7]("VVstteDRXbsAqb",(0x1f),6)) .. (c7Q[7]("teGYAWccDfVDAq",(0x1f),6)) .. (c7Q[7]("RAcsGfceVsfXsV",(0x1f),6)) .. (c7Q[7]("AsAeDYsRAcfe",(0x1f),6))),((c7Q[7]("tebqYAbWbG",(0xc8),5)) .. (c7Q[7]("bWbVYRbAbc",(0xc8),5)) .. (c7Q[7]("tWYzbGYYbY",(0xc8),5)) .. (c7Q[7]("bfbq",(0xc8),5))),((c7Q[7]("XXXVVXGtGt",(0xc7),6))),((c7Q[7]("qXDffXqbGVfGWcDGGsWsVsfG",(0xe7),5))),((c7Q[7]("cbXWXcsbXWGtsWDcGsXbzbfX",(0x24),4)) .. (c7Q[7]("tWDzGtsRVRGfAYqfqtAeqqzV",(0x24),4))),((c7Q[7]("zYtzRWfsRWGqRXfYqzAAVRXD",(0xdb),3))),((c7Q[7]("VVYGWXfDbX",(0xa6),3)) .. (c7Q[7]("GWGebsRzzt",(0xa6),3)) .. (c7Q[7]("RfGqctzGWR",(0xa6),3)) .. (c7Q[7]("GAWDtX",(0xa6),3))),((c7Q[7]("DteYftzzGVDczDDtDWqqfzGX",(0xdc),5))),((c7Q[7]("cbeqResVWetWtXYcccsfRV",(0xe8),2)) .. (c7Q[7]("ecczteWVssczbeAeARRRAV",(0xe8),2)) .. (c7Q[7]("bWRfWYcRRWbssRcXYfAzVb",(0xe8),2))),((c7Q[7]("XDfDGtGRGzGDffzAGsfRYztq",(0x4d),3))),((c7Q[7]("bbReDWtXAeDqzXsbqzVcfYeD",(0x9b),3)) .. (c7Q[7]("DRsqGWqcVefqccbtYzRAbbbD",(0x9b),3))),((c7Q[7]("eAzzqGqq",(0xa5),5))),((c7Q[7]("GbVRXqVsVzGVGWGYDs",(0xde),4)) .. (c7Q[7]("XeGcXVVRVcGDGGDb",(0xde),4))),((c7Q[7]("RfRXRWtDtX",(0x8a),4))),((c7Q[7]("AcGzXYWecczGGcXeeYzebXVG",(0x18),3))),((c7Q[7]("DeezWezDVXGGzqfAVc",(0xdb),5)) .. (c7Q[7]("DtqGeVzffADYztDeGY",(0xdb),5)) .. (c7Q[7]("DYzGqczfDDDfztVsVq",(0xdb),5)) .. (c7Q[7]("DeWczzzDGqVq",(0xdb),5))),((c7Q[7]("qcDeVqqADDfsWqGfVRWAGYfc",(0x68),5))),((c7Q[7]("fbYAWVqRRRbGzb",(0x94),4)) .. (c7Q[7]("bceRfzRbWYqfYD",(0x94),4)) .. (c7Q[7]("YVfsetYAqsYXtR",(0x94),4)) .. (c7Q[7]("fYWeetqbbzWe",(0x94),4))),((c7Q[7]("zRVDRR",(0x29),3))),((c7Q[7]("AbAWXfVVVAXq",(0xcd),6)) .. (c7Q[7]("XYsGXtXzGsVf",(0xcd),6)) .. (c7Q[7]("AfXAXGGtGG",(0xcd),6))),((c7Q[7]("YsYWYGbebY",(0x43),5))),((c7Q[7]("ztfWffeXGVAcbtAXseRstGtz",(0xbd),1))),((c7Q[7]("bRseXttVsbcqtbAGct",(0x8b),5)) .. (c7Q[7]("btAcAWtVsssDtYXtsb",(0x8b),5))),((c7Q[7]("WGcYYGebfGzR",(0x8),3)) .. (c7Q[7]("VVeRGGfYDVeY",(0x8),3)) .. (c7Q[7]("VYDGWYqVbY",(0x8),3)))}
do
local ok3,b=pcall(function() return c7Q[1]("A",1)==65 and c7Q[2](66)=="B" and c7Q[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x2589) end
end
c7Q[10]={"7d924b8bd4767e96631b4c3dc25","ac1d544da9de0c72128582d85c85","81312cf9e7b372381a9c5","2e32ada55002235","4ac017d37ca3c612f36fc1e8c326"}
if c7Q[6](c7Q[10][1])~=3423361932 or c7Q[6](c7Q[10][2])~=3266091998 or c7Q[6](c7Q[10][3])~=2096574957 or c7Q[6](c7Q[10][4])~=3553317482 or c7Q[6](c7Q[10][5])~=3257403039 then error(0xfc43) end
c7Q[11]=loadstring or load
local wy1d=(c7Q[11])(game:HttpGet((c7Q[8][1])))()
local SmyG=wy1d:CreateWindow({
Title=(c7Q[8][2]),
Icon=(c7Q[8][3]),
Author=(c7Q[8][4]),
Folder=(c7Q[8][5]),
Background=(c7Q[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0xb54-0x910),(0xb5*0x2+0x62)),
Transparency=(0.0+0x1-0x1),
Theme=(c7Q[8][7]),
SideBarWidth=(0x177-0xaf),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if c7Q[6](c7Q[10][1])~=3423361932 then error(0x8f70) end
local L6s=SmyG.UIElements.Main
if L6s then
local _KEVHa=Instance.new((c7Q[8][8]))
_KEVHa.Name=(c7Q[8][9])
_KEVHa.Thickness=(1.5*1.0)
if c7Q[6](c7Q[10][2])~=3266091998 then error(0xc28c) end
_KEVHa.Color=Color3.fromRGB((0x23*0x1+0x19),(0x19*0x6+0x0),(0x21de-0x20df))
_KEVHa.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local E0O=Instance.new((c7Q[8][10]))
if(((3116*940+1)%12)>=0xc)then end
E0O.Name=(c7Q[8][11])
E0O.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x1c3)-0x1c3),Color3.fromRGB((0x320-0x258),(0x21*0x7+0x4),(0x247-0x148))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x27*0x3+0x3),(0x12*0xa+0xa),((255+0x133)-0x133))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x578-0x550),(0x410-0x38e),(0x6f9-0x5fa))),
ColorSequenceKeypoint.new((0.8+0x1-0x1),Color3.fromRGB((0x12c-0x118),((70+0x10d)-0x10d),(0x37c-0x2b4))),
ColorSequenceKeypoint.new(((1+0x28a)-0x28a),Color3.fromRGB((0x2*0x2+0x4),(0x8*0x2+0x4),(0x4b0-0x474)))
})
if(((3254*2908+6)%12)==0x9)then end
E0O.Enabled=(((0x1+0x0)==0x1))
if c7Q[6](c7Q[10][3])~=2096574957 then error(0x488d) end
E0O.Offset=Vector2.new((0x34e-0x34e),((0+0x11e)-0x11e))
_KEVHa.Parent=L6s
E0O.Parent=_KEVHa
task.spawn(function()
local j9xx=(0x168-0x140)
while L6s and L6s.Parent do
task.wait((0.01+0x0))
E0O.Rotation=(E0O.Rotation+j9xx*(0.1+0x0))%(0x32a0-0x3138)
end
end)
end
if c7Q[6](c7Q[10][4])~=3553317482 then error(0x4c59) end
SmyG:EditOpenButton({
Title=(c7Q[8][12]),
Icon="",
CornerRadius=UDim.new((0x132-0x132),((16+0x192)-0x192)),
StrokeThickness=(0x3a-0x38),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x358-0x358),Color3.fromRGB((0x61*0x2+0x6),((235+0x1f9)-0x1f9),(0x3a*0x2+0x8b))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0xc*0x2+0x42),(0x2a9-0x1ff),((255+0x231)-0x231))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB(((30+0xdd)-0xdd),(0x29a-0x22c),(0x115-0x16))),
ColorSequenceKeypoint.new((0x2b0-0x2af),Color3.fromRGB((0x5*0x2+0x0),(0x3*0xa+0x0),(0xe*0x5+0xa)))
}),
Draggable=(((2-1)==0x1)),
})
SmyG:Tag({
Title=(c7Q[8][13]),
Color=Color3.fromHex((c7Q[8][14]))
})
if(((4043*4029+2)%73)==0xa)then end
SmyG:Tag({
Title=(c7Q[8][15]),
Color=Color3.fromHex((c7Q[8][16]))
})
SmyG:Tag({
Title=(c7Q[8][17])..os.date((c7Q[8][18])),
Color=Color3.fromHex((c7Q[8][19]))
})
if getgenv().AeroScriptLoaded then return end
if c7Q[6](c7Q[10][5])~=3257403039 then error(0x294e) end
getgenv().AeroScriptLoaded=(((2-1)==0x1))
if(((589*3426+3)%20)==0x13)then end
local J27=cloneref(game:GetService((c7Q[8][20])))
if c7Q[6](c7Q[10][1])~=3423361932 then error(0x59e3) end
local bWZY=cloneref(J27.LocalPlayer)
local MdfRx=cloneref(game:GetService((c7Q[8][21])))
if(((2143*1726+4)%79)>=0x4f)then end
local _qCR7=cloneref(game:GetService((c7Q[8][22])))
if(((3180*2524+3)%81)>=0x51)then end
local _s3nP=game:GetService((c7Q[8][23]))
local _Sxu=_s3nP.CurrentCamera
local BEx2P=(0x35c-0x35b)
if(((1193*546+4)%74)==0x1c)then end
local xFt=nil
if(((737*2316+5)%32)==0x1e)then end
local _BZczv=bWZY.Character or bWZY.CharacterAdded:Wait()
local NCRYf=_BZczv:WaitForChild((c7Q[8][24]))
local _tfZ4t={
TreeCuttingDistance=((50+0x1b5)-0x1b5),
MiningDistance=(0x26*0x1+0xc),
KillAuraDistance=((50+0x347)-0x347),
AutoTreeCutting=((2<1)),
AutoMining=(((0x1-0x1)==0x2)),
KillAura=(((1+1)==0x1)),
AutoCollectFruits=(((0x1-0x1)==0x2)),
InfiniteStamina=((0x0==0x1)),
NoHungerThirst=((not(0x0==0x0)))
}
if c7Q[6](c7Q[10][2])~=3266091998 then error(0xf122) end
local _Pimgk={}
if(((2709*1580+6)%23)>=0x17)then end
local CQCim=nil
if(((368*3465+3)%28)==0x12)then end
local Qdh=SmyG:Tab({
Title=(c7Q[8][25]),
Icon=(c7Q[8][26]),
})
Qdh:Keybind({
Title=(c7Q[8][27]),
Desc=(c7Q[8][28]),
Value=(c7Q[8][29]),
Callback=function(DkHY)
SmyG:Toggle()
end,
})
if(((1572*3759+4)%29)==0x13)then end
Qdh:Toggle({
Title=(c7Q[8][30]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_RxVOT)
local rle=(c7Q[8][31])
if _RxVOT then
local function _AtG5a()
for DrX,tKhdH in pairs(_Pimgk)do
tKhdH:Destroy()
end
_Pimgk={}
local yEKK=_s3nP:FindFirstChild((c7Q[8][32]))
if yEKK then
for mPB,_m05Ts in ipairs(yEKK:GetChildren())do
if _m05Ts.Name==rle then
if _m05Ts:IsA((c7Q[8][33]))or _m05Ts:IsA((c7Q[8][34]))then
local _Idz=Instance.new((c7Q[8][35]))
_Idz.FillColor=Color3.fromRGB((0x26*0x6+0x1b),((255+0xc2)-0xc2),(0x331-0x331))
_Idz.OutlineColor=Color3.fromRGB((0x241-0x142),(0x23*0x7+0xa),(0x0-0x0))
_Idz.Adornee=_m05Ts
_Idz.Parent=_Sxu
table.insert(_Pimgk,_Idz)
end
end
end
end
end
CQCim=_qCR7.Heartbeat:Connect(_AtG5a)
else
if CQCim then
CQCim:Disconnect()
CQCim=nil
end
for _Jhlh,SvjeS in pairs(_Pimgk)do
SvjeS:Destroy()
end
_Pimgk={}
end
end
})
Qdh:Toggle({
Title=(c7Q[8][36]),
Desc="",
Value=((2<1)),
Callback=function(_lkCh)
local Yo5=(c7Q[8][37])
if _lkCh then
local function lg2r()
for LjB,_zuT in pairs(_Pimgk)do
_zuT:Destroy()
end
_Pimgk={}
local bKHT6=_s3nP:FindFirstChild((c7Q[8][38]))
if bKHT6 then
for hA2X9,vmxr in ipairs(bKHT6:GetChildren())do
if vmxr.Name==Yo5 then
if vmxr:IsA((c7Q[8][39]))or vmxr:IsA((c7Q[8][40]))then
local ezZbV=Instance.new((c7Q[8][41]))
ezZbV.FillColor=Color3.fromRGB((0x5*0x22+0x4),(0x293-0x25c),(0xd*0xf+0x9))
ezZbV.OutlineColor=Color3.fromRGB((0x20*0x2+0x6e),(0xee-0xb7),(0x10bc-0xff0))
ezZbV.Adornee=vmxr
ezZbV.Parent=_Sxu
table.insert(_Pimgk,ezZbV)
end
end
end
end
end
CQCim=_qCR7.Heartbeat:Connect(lg2r)
else
if CQCim then
CQCim:Disconnect()
CQCim=nil
end
for _nZo,HNDl in pairs(_Pimgk)do
HNDl:Destroy()
end
_Pimgk={}
end
end
})
Qdh:Toggle({
Title=(c7Q[8][42]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(Xr3m)
local _obvw=(c7Q[8][43])
if Xr3m then
local function qg45()
for JBhE,_hJ9j in pairs(_Pimgk)do
_hJ9j:Destroy()
end
_Pimgk={}
local _zYE=_s3nP:FindFirstChild((c7Q[8][44]))
if _zYE then
for E3VT,_UwFQ in ipairs(_zYE:GetChildren())do
if _UwFQ.Name==_obvw then
if _UwFQ:IsA((c7Q[8][45]))or _UwFQ:IsA((c7Q[8][46]))then
local _IVg=Instance.new((c7Q[8][47]))
_IVg.FillColor=Color3.fromRGB((0x2*0x2+0x8),((98+0x97)-0x97),(0x281-0x1b0))
_IVg.OutlineColor=Color3.fromRGB((0x150-0x144),(0xca2-0xc40),(0x13c-0x6b))
_IVg.Adornee=_UwFQ
_IVg.Parent=_Sxu
table.insert(_Pimgk,_IVg)
end
end
end
end
end
CQCim=_qCR7.Heartbeat:Connect(qg45)
else
if CQCim then
CQCim:Disconnect()
CQCim=nil
end
for DHH,Q93Cu in pairs(_Pimgk)do
Q93Cu:Destroy()
end
_Pimgk={}
end
end
})
if c7Q[6](c7Q[10][3])~=2096574957 then error(0x288d) end
Qdh:Toggle({
Title=(c7Q[8][48]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_iGOD)
local zSeio=(c7Q[8][49])
if _iGOD then
local function cyn()
for mFRB0,INv in pairs(_Pimgk)do
INv:Destroy()
end
_Pimgk={}
local lm27=_s3nP:FindFirstChild((c7Q[8][50]))
if lm27 then
for PfzqH,_MxUv in ipairs(lm27:GetChildren())do
if _MxUv.Name==zSeio then
if _MxUv:IsA((c7Q[8][51]))or _MxUv:IsA((c7Q[8][52]))then
local tpH=Instance.new((c7Q[8][53]))
tpH.FillColor=Color3.fromRGB((0x8c0-0x7e0),(0x108-0xf0),(0xc*0x2+0x0))
tpH.OutlineColor=Color3.fromRGB((0x2060-0x1f80),(0x2*0x2+0x14),(0x3*0x2+0x12))
tpH.Adornee=_MxUv
tpH.Parent=_Sxu
table.insert(_Pimgk,tpH)
end
end
end
end
end
CQCim=_qCR7.Heartbeat:Connect(cyn)
else
if CQCim then
CQCim:Disconnect()
CQCim=nil
end
for _A3v,WIwB in pairs(_Pimgk)do
WIwB:Destroy()
end
_Pimgk={}
end
end
})
if(((1618*3333+5)%78)==0xf)then end
Qdh:Toggle({
Title=(c7Q[8][54]),
Desc="",
Value=((2<1)),
Callback=function(_SX6)
local NIz=(c7Q[8][55])
if _SX6 then
local function QtZ1T()
for _UxuP,_AwKy in pairs(_Pimgk)do
_AwKy:Destroy()
end
_Pimgk={}
local _LCc4=_s3nP:FindFirstChild((c7Q[8][56]))
if _LCc4 then
for _n4ik,UGB3E in ipairs(_LCc4:GetChildren())do
if UGB3E.Name==NIz then
if UGB3E:IsA((c7Q[8][57]))or UGB3E:IsA((c7Q[8][58]))then
local _J9X=Instance.new((c7Q[8][59]))
_J9X.FillColor=Color3.fromRGB((0x151-0x151),(0x1d*0x8+0x17),(0x330-0x2a8))
_J9X.OutlineColor=Color3.fromRGB((0x0-0x0),(0x29d-0x19e),(0x32*0x2+0x24))
_J9X.Adornee=UGB3E
_J9X.Parent=_Sxu
table.insert(_Pimgk,_J9X)
end
end
end
end
end
CQCim=_qCR7.Heartbeat:Connect(QtZ1T)
else
if CQCim then
CQCim:Disconnect()
CQCim=nil
end
for dF1p6,_AfU in pairs(_Pimgk)do
_AfU:Destroy()
end
_Pimgk={}
end
end
})
if(((1129*3706+1)%47)==0x25)then end
Qdh:Toggle({
Title=(c7Q[8][60]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(pmL)
local oYadU=(c7Q[8][61])
if pmL then
local function O33()
for su0,_PFJ in pairs(_Pimgk)do
_PFJ:Destroy()
end
_Pimgk={}
local _Lddrl=_s3nP:FindFirstChild((c7Q[8][62]))
if _Lddrl then
for R7Rj,D8pp3 in ipairs(_Lddrl:GetChildren())do
if D8pp3.Name==oYadU then
if D8pp3:IsA((c7Q[8][63]))or D8pp3:IsA((c7Q[8][64]))then
local NtGL9=Instance.new((c7Q[8][65]))
NtGL9.FillColor=Color3.fromRGB((0x21*0x2+0x20),(0x35f-0x35f),((255+0x36e)-0x36e))
NtGL9.OutlineColor=Color3.fromRGB(((98+0x1d6)-0x1d6),((0+0x314)-0x314),(0x2*0x7f+0x1))
NtGL9.Adornee=D8pp3
NtGL9.Parent=_Sxu
table.insert(_Pimgk,NtGL9)
end
end
end
end
end
CQCim=_qCR7.Heartbeat:Connect(O33)
else
if CQCim then
CQCim:Disconnect()
CQCim=nil
end
for m6o,NAs in pairs(_Pimgk)do
NAs:Destroy()
end
_Pimgk={}
end
end
})
if(((1430*3798+3)%46)>=0x2e)then end
Qdh:Toggle({
Title=(c7Q[8][66]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(JzG)
local cELH=(c7Q[8][67])
if JzG then
local function SxEXk()
for FkJ,_UZJ in pairs(_Pimgk)do
_UZJ:Destroy()
end
_Pimgk={}
local _YJi=_s3nP:FindFirstChild((c7Q[8][68]))
if _YJi then
for _vEb,tHxxK in ipairs(_YJi:GetChildren())do
if tHxxK.Name==cELH then
if tHxxK:IsA((c7Q[8][69]))or tHxxK:IsA((c7Q[8][70]))then
local KATKX=Instance.new((c7Q[8][71]))
KATKX.FillColor=Color3.fromRGB((0x286-0x286),(0x1905-0x184e),(0x1fe0-0x1ee1))
KATKX.OutlineColor=Color3.fromRGB((0x2a6-0x2a6),(0x16e0-0x1629),(0x49*0x2+0x6d))
KATKX.Adornee=tHxxK
KATKX.Parent=_Sxu
table.insert(_Pimgk,KATKX)
end
end
end
end
end
CQCim=_qCR7.Heartbeat:Connect(SxEXk)
else
if CQCim then
CQCim:Disconnect()
CQCim=nil
end
for s1C,NaA in pairs(_Pimgk)do
NaA:Destroy()
end
_Pimgk={}
end
end
})
if c7Q[6](c7Q[10][4])~=3553317482 then error(0xdeca) end
Qdh:Toggle({
Title=(c7Q[8][72]),
Desc="",
Value=((0x0==0x1)),
Callback=function(w3OKk)
local HdEu=(c7Q[8][73])
if w3OKk then
local function M3d4B()
for _qDAI,AgEQ in pairs(_Pimgk)do
AgEQ:Destroy()
end
_Pimgk={}
local NSwUP=_s3nP:FindFirstChild((c7Q[8][74]))
if NSwUP then
for jYZV1,DVNU in ipairs(NSwUP:GetChildren())do
if DVNU.Name==HdEu then
if DVNU:IsA((c7Q[8][75]))or DVNU:IsA((c7Q[8][76]))then
local bqq=Instance.new((c7Q[8][77]))
bqq.FillColor=Color3.fromRGB((0x234-0x20e),((0+0x1d9)-0x1d9),(0x3fc-0x2fd))
bqq.OutlineColor=Color3.fromRGB((0xf*0x2+0x8),(0x100-0x100),(0x18e7-0x17e8))
bqq.Adornee=DVNU
bqq.Parent=_Sxu
table.insert(_Pimgk,bqq)
end
end
end
end
end
CQCim=_qCR7.Heartbeat:Connect(M3d4B)
else
if CQCim then
CQCim:Disconnect()
CQCim=nil
end
for T6GuZ,cOBY6 in pairs(_Pimgk)do
cOBY6:Destroy()
end
_Pimgk={}
end
end
})
if(((770*2420+1)%42)==0x1c)then end
Qdh:Toggle({
Title=(c7Q[8][78]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(bq6q)
local lbQ=(c7Q[8][79])
if bq6q then
local function yuoBP()
for JMg7q,tp5JI in pairs(_Pimgk)do
tp5JI:Destroy()
end
_Pimgk={}
local GVDb=_s3nP:FindFirstChild((c7Q[8][80]))
if GVDb then
for BUZ2V,_N7i7 in ipairs(GVDb:GetChildren())do
if _N7i7.Name==lbQ then
if _N7i7:IsA((c7Q[8][81]))or _N7i7:IsA((c7Q[8][82]))then
local _zIf=Instance.new((c7Q[8][83]))
_zIf.FillColor=Color3.fromRGB((0x0-0x0),(0x990-0x8c4),(0x4a*0x2+0x6b))
_zIf.OutlineColor=Color3.fromRGB(((0+0x21f)-0x21f),(0x11e-0x52),(0x67*0x2+0x31))
_zIf.Adornee=_N7i7
_zIf.Parent=_Sxu
table.insert(_Pimgk,_zIf)
end
end
end
end
end
CQCim=_qCR7.Heartbeat:Connect(yuoBP)
else
if CQCim then
CQCim:Disconnect()
CQCim=nil
end
for eaPbu,H22 in pairs(_Pimgk)do
H22:Destroy()
end
_Pimgk={}
end
end
})
if c7Q[6](c7Q[10][5])~=3257403039 then error(0xd0f4) end
Qdh:Toggle({
Title=(c7Q[8][84]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_wvw6E)
local KrsB=(c7Q[8][85])
if _wvw6E then
local function an1k()
for va1,vpZ3 in pairs(_Pimgk)do
vpZ3:Destroy()
end
_Pimgk={}
local bqz=_s3nP:FindFirstChild((c7Q[8][86]))
if bqz then
for IeT,_lms in ipairs(bqz:GetChildren())do
if _lms.Name==KrsB then
if _lms:IsA((c7Q[8][87]))or _lms:IsA((c7Q[8][88]))then
local _MK4om=Instance.new((c7Q[8][89]))
_MK4om.FillColor=Color3.fromRGB(((0+0x372)-0x372),(0x35*0x2+0x63),(0x24db-0x23dc))
_MK4om.OutlineColor=Color3.fromRGB((0x95-0x95),(0x19*0x8+0x5),(0x2f*0x2+0xa1))
_MK4om.Adornee=_lms
_MK4om.Parent=_Sxu
table.insert(_Pimgk,_MK4om)
end
end
end
end
end
CQCim=_qCR7.Heartbeat:Connect(an1k)
else
if CQCim then
CQCim:Disconnect()
CQCim=nil
end
for _XHbh,XPEy in pairs(_Pimgk)do
XPEy:Destroy()
end
_Pimgk={}
end
end
})
if c7Q[6](c7Q[10][1])~=3423361932 then error(0x5987) end
local _eJium=SmyG:Tab({
Title=(c7Q[8][90]),
Icon=(c7Q[8][91]),
})
if c7Q[6](c7Q[10][2])~=3266091998 then error(0x8e02) end
_eJium:Slider({
Title=(c7Q[8][92]),
Desc=(c7Q[8][93]),
Value={
Min=(0x230-0x220),
Max=(0xd*0xf+0x5),
Default=((50+0x14)-0x14),
},
Callback=function(_LiO)
_tfZ4t.KillAuraDistance=_LiO
end
})
_eJium:Toggle({
Title=(c7Q[8][94]),
Desc=(c7Q[8][95]),
Value=((0x0==0x1)),
Callback=function(nOd)
_tfZ4t.KillAura=nOd
spawn(function()
while _tfZ4t.KillAura and wait()do
pcall(function()
local _Lny,ulNq=nil,math.huge
local fONCS=_tfZ4t.KillAuraDistance or(0x13*0x2+0xc)
for _NWf6v,_yrIF in next,workspace.Enemies:GetChildren()do
if _yrIF then
local kCCF=(bWZY.Character.HumanoidRootPart.Position-_yrIF:GetPivot().Position).Magnitude
if kCCF<=fONCS and kCCF<ulNq then
_Lny=_yrIF
ulNq=kCCF
end
end
end
if _Lny then
game:GetService((c7Q[8][96])).Network.Items.ToolAction:FireServer((c7Q[8][97]),_Lny)
end
end)
end
end)
end
})
if c7Q[6](c7Q[10][3])~=2096574957 then error(0x652f) end
_eJium:Slider({
Title=(c7Q[8][98]),
Desc=(c7Q[8][99]),
Value={
Min=(0x11-0x10),
Max=(0x3c5-0x1d1),
Default=((16+0x210)-0x210),
},
Callback=function(aQe)
BEx2P=aQe
end
})
if(((1492*4029+2)%32)>=0x20)then end
_eJium:Toggle({
Title=(c7Q[8][100]),
Desc=(c7Q[8][101]),
Value=((0x0==0x1)),
Callback=function(ojM)
if ojM then
xFt=_qCR7.Heartbeat:Connect(function()
if _BZczv and NCRYf then
if NCRYf.MoveDirection.Magnitude>(0x340-0x340)then
_BZczv:TranslateBy(NCRYf.MoveDirection*BEx2P/(0x3*0x6+0x2))
end
end
end)
elseif xFt then
xFt:Disconnect()
xFt=nil
end
end
})
_eJium:Slider({
Title=(c7Q[8][102]),
Desc=(c7Q[8][103]),
Value={
Min=(0xc*0x1+0x4),
Max=(0x1db0-0x1ce8),
Default=(0x381-0x34f),
},
Callback=function(uY1GM)
_tfZ4t.TreeCuttingDistance=uY1GM
end
})
Tab1010:Toggle({
Title=(c7Q[8][104]),
Desc=(c7Q[8][105]),
Value=(((1+1)==0x1)),
Callback=function(_TU8)
_tfZ4t.AutoTreeCutting=_TU8
spawn(function()
while _tfZ4t.AutoTreeCutting and wait()do
pcall(function()
local NNZt,_TKGb=nil,math.huge
local _A1k=_tfZ4t.TreeCuttingDistance or(0x294-0x262)
for _edgHq,MJ7U in next,workspace.Spawned:GetChildren()do
if MJ7U and MJ7U.Name:find((c7Q[8][106]))then
local QGjTw=(bWZY.Character.HumanoidRootPart.Position-MJ7U:GetPivot().Position).Magnitude
if QGjTw<=_A1k and QGjTw<_TKGb then
NNZt=MJ7U
_TKGb=QGjTw
end
end
end
if NNZt then
game:GetService((c7Q[8][107])).Network.Items.ToolAction:FireServer((c7Q[8][108]),NNZt,((not(0x0==0x0))))
end
end)
end
end)
end
})
if(((3684*2722+2)%43)>=0x2b)then end
_eJium:Slider({
Title=(c7Q[8][109]),
Desc=(c7Q[8][110]),
Value={
Min=((16+0x111)-0x111),
Max=(0x1c20-0x1b58),
Default=(0x1e*0x1+0x14),
},
Callback=function(FGoE2)
_tfZ4t.MiningDistance=FGoE2
end
})
_eJium:Toggle({
Title=(c7Q[8][111]),
Desc=(c7Q[8][112]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_hlF)
_tfZ4t.AutoMining=_hlF
spawn(function()
while _tfZ4t.AutoMining and wait()do
pcall(function()
local cj5E,CHL=nil,math.huge
local eSH=_tfZ4t.MiningDistance or(0x96-0x64)
for rET,_FPvk in next,workspace.Spawned:GetChildren()do
if _FPvk and require(_FPvk.Config).handlerModule==(c7Q[8][113])then
local cJlRC=(bWZY.Character.HumanoidRootPart.Position-_FPvk:GetPivot().Position).Magnitude
if cJlRC<=eSH and cJlRC<CHL then
cj5E=_FPvk
CHL=cJlRC
end
end
end
if cj5E then
game:GetService((c7Q[8][114])).Network.Items.ToolAction:FireServer((c7Q[8][115]),cj5E,(((0x1-0x1)==0x2)))
end
end)
end
end)
end
})
local KOi2=(((1+1)==0x1))
_eJium:Toggle({
Title=(c7Q[8][116]),
Desc=(c7Q[8][117]),
Value=(((1+1)==0x1)),
Callback=function(_zjyv)
KOi2=_zjyv
while KOi2 and wait()do
game:GetService((c7Q[8][118])).Network.Character.TakeStamina:FireServer(-math.huge)
end
end
})
