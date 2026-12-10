--[[ This file is protected by ylw ]]
local tS={}
tS[1],tS[2],tS[3]=string.byte,string.char,table.concat
tS[4]=(function()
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
tS[6]=function(s)
local h=0
for i=1,#s do h=(h*131+tS[1](s,i))%0x100000000 end
return h%0x100000000
end
tS[5]={}
do local t="tDYVzbARfcWqGseX" for i=1,#t do tS[5][tS[1](t,i)]=i-1 end end
tS[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=tS[2](tS[4](tS[5][tS[1](s,i*2-1)]*16+tS[5][tS[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=tS[2]((tS[5][tS[1](s,i*2-1)]*16+tS[5][tS[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=tS[4](tS[5][tS[1](s,i*2-1)]*16+tS[5][tS[1](s,i*2)],(k*j)%256) o[j]=tS[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=tS[2]((tS[5][tS[1](s,i*2-1)]*16+tS[5][tS[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=tS[2](tS[4](tS[5][tS[1](s,i*2-1)]*16+tS[5][tS[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=tS[5][tS[1](s,i*2-1)]*16+tS[5][tS[1](s,i*2)] o[j]=tS[2]((255-((e-(k+j*9)%256))%256)) end
end
return tS[3](o)
end
tS[8]={((tS[7]("VXzAzDVfVAXfefeVYDtqDGGetYXX",(0x24),4)) .. (tS[7]("zqVWzYYWVfVDDeYADYDcDVDztttz",(0x24),4)) .. (tS[7]("zqttVtVRVtesDYDcYfDADGsDGGGR",(0x24),4)) .. (tS[7]("tAXXXGVWYfYzYGeVDRtXtAtzteGb",(0x24),4)) .. (tS[7]("zzVVVAVAXYYqDWDsDssfDcDftX",(0x24),4))),((tS[7]("GeqqRqqWqAWqfq",(0x38),2))),((tS[7]("cRbYAXXq",(0xac),3))),((tS[7]("XXesXVcVebGR",(0x5e),2))),((tS[7]("DttGDXebqtGzGX",(0x4f),1))),((tS[7]("zstqtAXXXfVRYbYqDtXsGGtVXeeqWXsGefszscGRqeRXRfRGWeWzWDcWfR",(0x18),2)) .. (tS[7]("zfzVVAVqVteXYRDqtGDDGGtcXVeceAeYWYsXGqGVGcRXGtWVWsAVcGfRff",(0x18),2)) .. (tS[7]("VGVGVReeXYezsescsDGeGfqsqDqtWGWVcAqsqqqDqfWeWcWqcGfWRe",(0x18),2))),((tS[7]("cXfXcRWq",(0xe7),6))),((tS[7]("AeWRDGezsqztsWRY",(0x27),3))),((tS[7]("DttcGecAAscAzWGYGfWV",(0x87),3))),((tS[7]("YAGcGWefGAstWfWqqbcG",(0x66),1))),((tS[7]("qqGDtzeqeeGbscbstYYfAGXD",(0xd5),3))),((tS[7]("GDXXGesYeDcRqe",(0x80),1))),((tS[7]("YDtADXtGGG",(0xa2),3)) .. (tS[7]("RzXYWGDWff",(0xa2),3)) .. (tS[7]("WDtVffYXzf",(0xa2),3)) .. (tS[7]("RGWGsG",(0xa2),3))),((tS[7]("DVezcVAzDVezXY",(0xc0),3))),((tS[7]("bztqRRVGAezVVRefqefe",(0xa5),1))),((tS[7]("bGGzGVGeGsqeWD",(0xbe),5))),((tS[7]("YRRYzXtGRXfeXAfWcGsesVebAzzq",(0xb5),1))),((tS[7]("DAzGVqXYVDYteqDA",(0x33),6))),((tS[7]("WccsczfsctfAcY",(0xad),6))),((tS[7]("cWVsYszAVftsXsVYztbf",(0x6f),1))),((tS[7]("YeVAtWtR",(0x3f),1))),((tS[7]("czeYGGczXq",(0x38),5)) .. (tS[7]("eYcVGbXGcW",(0x38),5)) .. (tS[7]("XAGbcesAef",(0x38),5)) .. (tS[7]("cAXcsW",(0x38),5))),((tS[7]("RWbGYbYRYfVWDeeWXAec",(0x1b),1))),((tS[7]("WsAbRezezRDVYbVVtDtt",(0xf2),1))),((tS[7]("YRDbDDYbtVeqXbecszeA",(0x33),6))),((tS[7]("XVWRWVqG",(0xde),5))),((tS[7]("zRYRAqYfDsVYeA",(0x53),3))),((tS[7]("GfqqGbGsWAWeWDcDqD",(0xec),6))),((tS[7]("zseReXVfAqWDfGRGRsRDRG",(0x1a),2)) .. (tS[7]("tqXczYsRtVYWeXesDzszqs",(0x1a),2))),((tS[7]("AGczfRRAReRW",(0xd7),4)) .. (tS[7]("fsfVAGfzRXRX",(0xd7),4)) .. (tS[7]("RzftfGfc",(0xd7),4))),((tS[7]("qDqsGcGA",(0x9a),4))),((tS[7]("VAeRXDGRGV",(0x6e),1))),((tS[7]("GzWfWtqe",(0xa7),1))),((tS[7]("DADWDVDz",(0x96),2))),((tS[7]("GWGfqq",(0x9d),4))),((tS[7]("cVcXWqWf",(0xb8),4))),((tS[7]("GzeVeqXRXc",(0x43),5))),((tS[7]("RtAcRDRczRzbzsVfVVYDVW",(0x82),6))),((tS[7]("VRVVWebc",(0x5c),3))),((tS[7]("cbXRYYRtYsDfbRzqbRtsbbRc",(0x63),1))),((tS[7]("AWRYAfARbAbGbe",(0xf2),4))),((tS[7]("AYzfztzDzebeRtAqAqRfYsYqYVYXVX",(0x90),5))),((tS[7]("WVGfeDWcsfXsqesWsYffGzet",(0x21),5))),((tS[7]("YffGXDeRRtttXYzzAzRD",(0xef),3)) .. (tS[7]("betcetztXzWVYzWVRbWb",(0xef),3)) .. (tS[7]("bXcXDAzDbDbbYAbbWtzb",(0xef),3)) .. (tS[7]("tsWYtRsYfDYYDbzAqD",(0xef),3))),((tS[7]("GeGzqtqc",(0x3f),2))),((tS[7]("bqRYtqVXAtXD",(0xcf),6))),((tS[7]("YGzVsGDtVDGY",(0xa0),6))),((tS[7]("eGXtefszGeeqsfGGsDcsWDWf",(0xf3),6))),((tS[7]("DAbVAbDsbsfsebWAcf",(0x77),5))),((tS[7]("DcDRDGts",(0xb9),5))),((tS[7]("zfzcVX",(0xcc),2))),((tS[7]("ecssGesV",(0x5f),2))),((tS[7]("WqGfGtGzqtWXWAWGWGRecqcVfGfWfc",(0xa0),4))),((tS[7]("qcqqRWGRqXbXcRWGzfRWczYW",(0xa),6))),((tS[7]("WcAsAbzezAbXYfYYtA",(0xee),1)) .. (tS[7]("cXbqADzsbsbsYeVV",(0xee),1))),((tS[7]("GqGVGVWGWz",(0x8c),1)) .. (tS[7]("XWGRGRWbWc",(0x8c),1)) .. (tS[7]("GWsYsGqYWG",(0x8c),1)) .. (tS[7]("XeGV",(0x8c),1))),((tS[7]("WWGDbWccfGVscWfzYARtbYtc",(0xe8),6))),((tS[7]("XqecebeGsWeVsVcVGzsV",(0x72),4))),((tS[7]("XcsRGzVDVeYqDf",(0xcd),1))),((tS[7]("bGAAbc",(0xb6),6))),((tS[7]("eVesGqsbsWqe",(0x7e),1))),((tS[7]("VqbDRVVcbbzWtVRGbs",(0xe8),5)) .. (tS[7]("VWzsbXVWzYRYtVReRY",(0xe8),5))),((tS[7]("qbWtfXqV",(0xf3),6)) .. (tS[7]("qYWzcbfs",(0xf3),6)) .. (tS[7]("WYcecbWc",(0xf3),6)) .. (tS[7]("WYcqWVWq",(0xf3),6))),((tS[7]("DGDXXqXRsVGV",(0x62),1))),((tS[7]("tqDRDVDcteDYXbGceA",(0x36),5)) .. (tS[7]("DqDRtRDDDWDYqtqz",(0x36),5))),((tS[7]("zfAbbsADzszGzVzczcDqVfVtYcYRYA",(0x3),4))),((tS[7]("AAXtVRqt",(0xfe),3)) .. (tS[7]("zDWzezXA",(0xfe),3)) .. (tS[7]("bVfYWYDR",(0xfe),3)) .. (tS[7]("fAtVqbft",(0xfe),3)) .. (tS[7]("ARsA",(0xfe),3))),((tS[7]("cDfVfXcefWfDcssbcffc",(0xf0),5))),((tS[7]("XqqVAqYVsqcVRW",(0x48),3))),((tS[7]("RVcqfeRs",(0xd0),4)) .. (tS[7]("cccbfWft",(0xd0),4)) .. (tS[7]("Rscbctct",(0xd0),4)) .. (tS[7]("RqfRcVct",(0xd0),4))),((tS[7]("tqYtqGeetfce",(0x7e),6)) .. (tS[7]("YstXqfeYXqWt",(0x7e),6)) .. (tS[7]("DzYzqWtftRWt",(0x7e),6)) .. (tS[7]("DRXGWD",(0x7e),6))),((tS[7]("zfRfRRzAbWYe",(0xf3),1)) .. (tS[7]("AcAczfzfbqVb",(0xf3),1)) .. (tS[7]("btAGAfbV",(0xf3),1))),((tS[7]("fXfqcXfAcAfbfs",(0xf2),5))),((tS[7]("AGAtbDbA",(0xe2),2))),((tS[7]("tcXeXzeXeqGYezsfGAGVqfGtqtWGfV",(0x2c),2))),((tS[7]("XfVXtbsGYReYqsDDGXWbXX",(0x10),2)) .. (tS[7]("sXsDVtttXVDGGqqctbcs",(0x10),2))),((tS[7]("zeYYGAtWqXRt",(0xf4),3)) .. (tS[7]("XXVYYAXcWeAY",(0xf4),3)) .. (tS[7]("cRXqXeXD",(0xf4),3))),((tS[7]("cVcVczftffRYAXRq",(0xd1),4))),((tS[7]("sVqXqfqt",(0x45),2))),((tS[7]("WeWYsbfbffRfAfAf",(0xcc),6)) .. (tS[7]("WecAcVfXGVRYAqRV",(0xcc),6)) .. (tS[7]("fecVfDRsAcAD",(0xcc),6))),((tS[7]("sYGqsVGAqWescsWtctftft",(0xe4),6)) .. (tS[7]("sVsfGAGYWeWAWqcVctfGGt",(0xe4),6))),((tS[7]("ztAXzbzXYsVGVRDXtDsbetXtGDGcqY",(0x3),1))),((tS[7]("RYbebAYYYDRVtzDGeReDsz",(0x11),1)) .. (tS[7]("VYzYbAVDVRYGDfDtefXAsV",(0x11),1))),((tS[7]("VAAGbYetcfqRGWWsXt",(0xd1),1)) .. (tS[7]("VRRtReetcecWGzqAsW",(0xd1),1))),((tS[7]("XeWRsDeWfXGzscRbWRGDbR",(0x37),6)) .. (tS[7]("qzXztDccscssRqsbGbAVqc",(0x37),6)) .. (tS[7]("XstDcXXcecfRsXGtAWfeWV",(0x37),6))),((tS[7]("GqXVezeseDXsXGXG",(0xc0),5)) .. (tS[7]("sDeceAXfsXXVeReG",(0xc0),5))),((tS[7]("WVfsfefzfcAX",(0x6),2))),((tS[7]("DetDtDtztftqtWbYVVDctcDV",(0x2d),5))),((tS[7]("GVGVsXGz",(0x52),5))),((tS[7]("tbYWVzYAtftcteDeDzYttDDcDztGtq",(0x29),5))),((tS[7]("bczWbsYebsbcVzbezfVYbebs",(0xde),5))),((tS[7]("tVqAtWceYVYRXWYXVY",(0x4),3))),((tS[7]("XtWVWWeDcfWDsDAGAqGzAAfY",(0xf1),4))),((tS[7]("sqAYXGtzfG",(0xa9),3)) .. (tS[7]("tqXYqGzzcX",(0xa9),3)) .. (tS[7]("bqfVtsDbcG",(0xa9),3)) .. (tS[7]("tzsX",(0xa9),3))),((tS[7]("fXqXWtqDqsqc",(0x62),5)) .. (tS[7]("WeWecXqXqGWY",(0x62),5)) .. (tS[7]("cRWqqXWz",(0x62),5))),((tS[7]("tWzVbctV",(0x87),3)) .. (tS[7]("bWtVXfAD",(0x87),3)) .. (tS[7]("bqAVXfWY",(0x87),3)) .. (tS[7]("bqqYDffY",(0x87),3))),((tS[7]("VzVqAzVYYszXDcDbVRsqXDYY",(0x36),2))),((tS[7]("RGVzYVVW",(0x27),1)) .. (tS[7]("bWYeYRVX",(0x27),1)) .. (tS[7]("AAYeYDYX",(0x27),1)) .. (tS[7]("AzYtVGYX",(0x27),1))),((tS[7]("zDRVAcRtRAzDzzbGze",(0x88),5)) .. (tS[7]("RRzbAsRVAszVzYzs",(0x88),5))),((tS[7]("ststsXseWYqAfXcR",(0x8b),1)) .. (tS[7]("GWGWssGqcGqfczfR",(0x8b),1))),((tS[7]("cXqRWeWG",(0xa4),4))),((tS[7]("zsARRYzsbRYcVWtz",(0xf8),1))),((tS[7]("seztVVqA",(0x32),3)) .. (tS[7]("fettcYsz",(0x32),3)) .. (tS[7]("fXAtcYDR",(0x32),3)) .. (tS[7]("fXqDRYVR",(0x32),3))),((tS[7]("GseseWeW",(0x41),5))),((tS[7]("fDRVAzbGAtzqVWbe",(0x9e),6))),((tS[7]("GYbectWWzt",(0x20),6)) .. (tS[7]("ARfbWXzqft",(0x20),6)) .. (tS[7]("WeWtbDcqcc",(0x20),6)) .. (tS[7]("cebsftcbzY",(0x20),6)) .. (tS[7]("fqctzfcs",(0x20),6))),((tS[7]("GetzRWDt",(0x96),3))),((tS[7]("fRWXcXWX",(0xb6),4))),((tS[7]("XqVXAYGAfqYsVVARtWGetYcRRWYXfD",(0x84),3))),((tS[7]("beYstAbYXqeszztbDtVztbXD",(0x81),4))),((tS[7]("bDzqVbYXYq",(0x8a),6))),((tS[7]("zRsqYzsqYtfDYeDRVWRDbWWR",(0xd9),3))),((tS[7]("VftWGcYcGXecDqGRGq",(0xa8),4)) .. (tS[7]("VGeRscYWeRsqDWeGqW",(0xa8),4))),((tS[7]("zAzAVcVRVRYsVVDX",(0x1e),4))),((tS[7]("btRezXVcRcbceWfqqbGXcVes",(0xa8),1))),((tS[7]("WRWRcqccfsReff",(0xf),2))),((tS[7]("DbAezRDqbqqfeVqtqV",(0x78),5)) .. (tS[7]("DbReRADfztWVeVfcWz",(0x78),5))),((tS[7]("sfqcqbWcqRWWcWWtcccbRG",(0x12),2))),((tS[7]("teXVXAXGefeY",(0x64),4))),((tS[7]("YcVXYeYAVzYttYDWDWtG",(0x27),4))),((tS[7]("WDcbcbfY",(0x75),5))),((tS[7]("RGDqYtYbzzbRtYbtWfeffecftXAY",(0x8c),1))),((tS[7]("VADAtstsDqDRVcDDDbDq",(0xb0),5))),((tS[7]("sVGRGVsG",(0xce),5))),((tS[7]("XesqbfAGDDVqbDXczczzsXYfXbGz",(0xa1),6))),((tS[7]("WGstGzqqGRWzqtqeqb",(0x92),4))),((tS[7]("RcVADDAbYVXcbV",(0x64),2)) .. (tS[7]("VDRztfttAYDYYR",(0x64),2)) .. (tS[7]("DcYfAeDDVfbWeq",(0x64),2)) .. (tS[7]("zYYqAbYDtebD",(0x64),2))),((tS[7]("WebGtqWW",(0x2e),3)) .. (tS[7]("XeDGWWGf",(0x2e),3)) .. (tS[7]("XXRGWWtq",(0x2e),3)) .. (tS[7]("XXWszWYq",(0x2e),3))),((tS[7]("zcRDAzbVbqbR",(0xfa),4)) .. (tS[7]("AWAtzcADbGbG",(0xfa),4)) .. (tS[7]("bDbsAcAA",(0xfa),4))),((tS[7]("sDqGWqGX",(0xf),6)) .. (tS[7]("GeGtqDWc",(0xf),6)) .. (tS[7]("qeqWqDGb",(0xf),6)) .. (tS[7]("qeqRqXGR",(0xf),6)))}
do
local ok3,b=pcall(function() return tS[1]("A",1)==65 and tS[2](66)=="B" and tS[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xfb60) end
end
tS[10]={"8fbf2eda494367b91e0b58ef194f","b192813ab2c1ff3be49","4c4461d6cf8643146a38603f2f83","7977fffda80797ef2","138d63d40f161f9213016a854c3"}
if tS[6](tS[10][1])~=3201763570 or tS[6](tS[10][2])~=3172097958 or tS[6](tS[10][3])~=4251142443 or tS[6](tS[10][4])~=4218274109 or tS[6](tS[10][5])~=1515331881 then error(0xf6e2) end
tS[11]=loadstring or load
local y2Lb=(tS[11])(game:HttpGet((tS[8][1])))()
local p8H=y2Lb:CreateWindow({
Title=(tS[8][2]),
Icon=(tS[8][3]),
Author=(tS[8][4]),
Folder=(tS[8][5]),
Background=(tS[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset(((580+0x24)-0x24),(0xa8*0x2+0x7c)),
Transparency=(0.0+0x0),
Theme=(tS[8][7]),
SideBarWidth=(0x1a*0x7+0x12),
ScrollBarEnabled=((not(0x1==0x0))),
})
local Q878b=p8H.UIElements.Main
if(((407*713+4)%41)==0x15)then end
if Q878b then
local RELfJ=Instance.new((tS[8][8]))
RELfJ.Name=(tS[8][9])
if(((3298*884+4)%81)==0x5)then end
RELfJ.Thickness=(1.5+0x0)
RELfJ.Color=Color3.fromRGB(((60+0x1f5)-0x1f5),(0x9f6-0x960),(0x30*0x2+0x9f))
RELfJ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if tS[6](tS[10][1])~=3201763570 then error(0x6cc0) end
local _JwsC=Instance.new((tS[8][10]))
_JwsC.Name=(tS[8][11])
_JwsC.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x1a*0x7+0x12),((235+0x305)-0x305),(0x1e*0x2+0xc3))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x318-0x2a0),(0x28*0x4+0x1e),(0x450-0x351))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x11*0x2+0x6),(0x162-0xe0),((255+0x57)-0x57))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x2a8-0x294),(0x6*0xb+0x4),(0x5b*0x2+0x12))),
ColorSequenceKeypoint.new((0x135-0x134),Color3.fromRGB((0x1ab-0x1a3),(0x2*0x2+0x10),(0xf*0x4+0x0)))
})
if tS[6](tS[10][2])~=3172097958 then error(0x1ce5) end
_JwsC.Enabled=((not(0x1==0x0)))
if tS[6](tS[10][3])~=4251142443 then error(0xa64a) end
_JwsC.Offset=Vector2.new((0x2e3-0x2e3),(0x0-0x0))
if(((220*1315+4)%26)==0x8)then end
RELfJ.Parent=Q878b
_JwsC.Parent=RELfJ
if(((381*2573+6)%89)>=0x59)then end
task.spawn(function()
local n6F=((40+0x17e)-0x17e)
while Q878b and Q878b.Parent do
task.wait((0.01+0x0))
_JwsC.Rotation=(_JwsC.Rotation+n6F*(0.1+0x0))%(0x2ee-0x186)
end
end)
end
if(((1176*1308+5)%68)>=0x44)then end
p8H:EditOpenButton({
Title=(tS[8][12]),
Icon="",
CornerRadius=UDim.new((0x5c-0x5c),(0x4*0x2+0x8)),
StrokeThickness=((2+0x237)-0x237),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x22-0x22),Color3.fromRGB((0x411-0x349),(0xf9b-0xeb0),(0xc*0x15+0x3))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x16*0x4+0x2),(0x1e*0x2+0x6e),((255+0x335)-0x335))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x95-0x77),(0x28*0x2+0x1e),(0x45*0x2+0x75))),
ColorSequenceKeypoint.new((0x1ba-0x1b9),Color3.fromRGB(((10+0x298)-0x298),(0xc*0x2+0x6),(0x8*0x2+0x40)))
}),
Draggable=((0x0==0x0)),
})
p8H:Tag({
Title=(tS[8][13]),
Color=Color3.fromHex((tS[8][14]))
})
p8H:Tag({
Title=(tS[8][15]),
Color=Color3.fromHex((tS[8][16]))
})
if tS[6](tS[10][4])~=4218274109 then error(0x9cbf) end
p8H:Tag({
Title=(tS[8][17])..os.date((tS[8][18])),
Color=Color3.fromHex((tS[8][19]))
})
local h0E=p8H:Tab({
Title=(tS[8][20]),
Icon=(tS[8][21])
})
h0E:Keybind({
Title=(tS[8][22]),
Desc=(tS[8][23]),
Value=(tS[8][24]),
Callback=function(_hGc9)
p8H:Toggle()
end,
})
if tS[6](tS[10][5])~=1515331881 then error(0x9c7f) end
local hNzC9
local zBFAA
local function yqAqk(uGpHe,_zo2,keB34)
if(((3285*3354+4)%92)>=0x5c)then end
if uGpHe==(tS[8][25])then
if _zo2==(tS[8][26])then
print((tS[8][27])..(keB34 or""))
end
elseif uGpHe==(tS[8][28])then
print((tS[8][29]))
end
end
local function AqU()
if tS[6](tS[10][1])~=3201763570 then error(0x4368) end
local _Ewi=game.Players.LocalPlayer.Character
if not _Ewi or not _Ewi:FindFirstChild((tS[8][30]))then
return nil
end
local sAV=_Ewi.HumanoidRootPart.Position
local Ij8N=nil
if tS[6](tS[10][2])~=3172097958 then error(0x4edc) end
local YY7=math.huge
for Wuo,_DuL in ipairs(workspace:GetDescendants())do
if _DuL:IsA((tS[8][31]))or _DuL:IsA((tS[8][32]))then
local jbrdX=_DuL.Name:lower()
if(((3458*4058+6)%71)>=0x47)then end
if jbrdX:find((tS[8][33]))or jbrdX:find((tS[8][34]))or jbrdX:find((tS[8][35]))then
local hmlG
if(((775*2371+3)%45)>=0x2d)then end
if _DuL:IsA((tS[8][36]))then
hmlG=_DuL.Position
elseif _DuL:IsA((tS[8][37]))and _DuL:FindFirstChild((tS[8][38]))then
hmlG=_DuL.PrimaryPart.Position
else
local _kG6Rb=_DuL:FindFirstChildWhichIsA((tS[8][39]))
if _kG6Rb then hmlG=_kG6Rb.Position end
end
if hmlG then
local _vpG=(sAV-hmlG).Magnitude
if(((1505*2084+6)%68)>=0x44)then end
if _vpG<YY7 then
YY7=_vpG
if tS[6](tS[10][3])~=4251142443 then error(0x50eb) end
Ij8N={Position=hmlG}
end
end
end
end
end
return Ij8N
end
h0E:Toggle({
Title=(tS[8][40]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(_TMN)
if hNzC9 then hNzC9:Disconnect()hNzC9=nil end
if _TMN then
if workspace:FindFirstChild((tS[8][41]))then
for _oZpf,zvfa in next,workspace.animals:GetChildren()do
ESPAnimal(zvfa.Name,zvfa,Color3.new((0x383-0x382),(0x0-0x0),(0x5c-0x5c)))
end
hNzC9=workspace.animals.ChildAdded:Connect(function(jy0)
ESPAnimal(jy0.Name,jy0,Color3.new((0x28e-0x28d),((0+0x17e)-0x17e),(0x50-0x50)))
end)
end
else
if workspace:FindFirstChild((tS[8][42]))then
workspace.AnimalESPFloder:ClearAllChildren()
end
end
end
})
if(((3838*2291+5)%28)==0xd)then end
h0E:Toggle({
Title=(tS[8][43]),
Desc=(tS[8][44]),
Default=((not(0x0==0x0))),
Callback=function(_nyM)
if zBFAA then zBFAA:Disconnect()zBFAA=nil end
if _nyM then
if workspace:FindFirstChild((tS[8][45]))then
for XEOxK,B31N in next,workspace.scps:GetChildren()do
ESPMonster((tS[8][46]),B31N,Color3.new((0x1ff-0x1ff),(0x0-0x0),(0x25-0x24)))
end
zBFAA=workspace.scps.ChildAdded:Connect(function(KdDp)
ESPMonster((tS[8][47]),KdDp,Color3.new((0x243-0x243),(0x89-0x89),(0x64-0x63)))
end)
end
else
if workspace:FindFirstChild((tS[8][48]))then
workspace.ScpESPFloder:ClearAllChildren()
end
end
end
})
h0E:Toggle({
Title=(tS[8][49]),
Desc="",
Default=((0x0==0x1)),
Callback=function(_xvSwO)
OvO.instantlycutofftree=_xvSwO
if OvO._cutThread then task.cancel(OvO._cutThread)OvO._cutThread=nil end
if _xvSwO then
OvO._cutThread=task.spawn(function()
while OvO.instantlycutofftree do
task.wait((0.1+0x1-0x1))
pcall(function()
QWQ.remotes.swing_axe:FireServer()
if workspace:FindFirstChild((tS[8][50]))then
for AwQ,hod in next,workspace.logs:GetChildren()do
if hod.Name==(tS[8][51])and hod:FindFirstChild((tS[8][52]))and hod.main:FindFirstChild((tS[8][53]))then
fireproximityprompt(hod.main.ProximityPrompt)
end
end
end
end)
end
end)
end
end
})
h0E:Toggle({
Title=(tS[8][54]),
Desc="",
Default=((2<1)),
Callback=function(_Z56jm)
OvO.AutoCast=_Z56jm
if OvO._fishThread then task.cancel(OvO._fishThread)OvO._fishThread=nil end
if _Z56jm then
OvO._fishThread=task.spawn(function()
while OvO.AutoCast do
task.wait((0.5+0x0))
pcall(function()
game:GetService((tS[8][55])).remotes.cast:FireServer()
task.wait((0.2+0x1-0x1))
for _xuiG5=(0x33e-0x33d),((8+0x130)-0x130)do
game:GetService((tS[8][56])).remotes.hit_fish:FireServer()
end
end)
end
end)
end
end
})
if(((3437*1294+5)%68)==0x4)then end
h0E:Button({
Title=(tS[8][57]),
Icon=(tS[8][58]),
Color=Color3.fromHex((tS[8][59])),
Callback=function()
pcall(function()
local _Htb=OAO.Character
if not _Htb then return end
for _mEJ,_S8l in pairs(OAO.Backpack:GetChildren())do
if _S8l:FindFirstChild((tS[8][60]))and _Htb:FindFirstChild((tS[8][61]))and _Htb.hunger.Value<(0x64-0x46)then
_S8l.Parent=_Htb
_Htb[_S8l.Name].eat:FireServer()
break
end
end
end)
end
})
if(((3485*2928+2)%25)>=0x19)then end
h0E:Toggle({
Title=(tS[8][62]),
Desc="",
Default=((2<1)),
Callback=function(fqub)
OvO.AutoCollectScraps=fqub
if OvO._scrapThread then task.cancel(OvO._scrapThread)OvO._scrapThread=nil end
if fqub then
OvO._scrapThread=task.spawn(function()
while OvO.AutoCollectScraps do
task.wait((0.5+0x0))
pcall(function()
local gfBk=OAO.Character
if not gfBk or not gfBk:FindFirstChild((tS[8][63]))then return end
local tlI=gfBk.HumanoidRootPart
local fpHBl=tlI.CFrame
if workspace:FindFirstChild((tS[8][64]))then
for FYkCC,soj in pairs(workspace.scraps:GetChildren())do
local bsgu7=soj:FindFirstChild((tS[8][65]))
if bsgu7 and OvO.AutoCollectScraps then
local A0too=bsgu7:FindFirstChild((tS[8][66]))
if A0too then
tlI.CFrame=bsgu7.CFrame+Vector3.new((0x233-0x233),(0x310-0x30d),(0x85-0x85))
task.wait((0.15*1.0))
fireproximityprompt(A0too)
task.wait((0.15+0x1-0x1))
tlI.CFrame=fpHBl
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
if(((3473*106+2)%55)==0x26)then end
h0E:Button({
Title=(tS[8][67]),
Icon=(tS[8][68]),
Color=Color3.fromHex((tS[8][69])),
Callback=function()
local hNt=OAO.Character
if hNt and hNt:FindFirstChild((tS[8][70]))then
hNt.HumanoidRootPart.CFrame=CFrame.new(((57+0x230)-0x230),((42+0x1e7)-0x1e7),(0x22*0xc+0x8))
end
end
})
if(((3254*1655+5)%21)==0xa)then end
h0E:Toggle({
Title=(tS[8][71]),
Desc="",
Default=((0x0==0x1)),
Callback=function(HMW)
OvO.AutoCollectHarvt=HMW
if OvO._harvestThread then task.cancel(OvO._harvestThread)OvO._harvestThread=nil end
if HMW then
OvO._harvestThread=task.spawn(function()
while OvO.AutoCollectHarvt do
task.wait((0.5+0x1-0x1))
pcall(function()
local bTQ=OAO.Character
if not bTQ or not bTQ:FindFirstChild((tS[8][72]))then return end
local ubnaz=bTQ.HumanoidRootPart
if workspace:FindFirstChild((tS[8][73]))then
for Q0Wu7,k8i in next,workspace.harvest:GetChildren()do
if k8i:FindFirstChild((tS[8][74]))and k8i.main:FindFirstChild((tS[8][75]))then
ubnaz.CFrame=k8i.main.CFrame
fireproximityprompt(k8i.main.ProximityPrompt)
task.wait((0.2*1.0))
end
end
end
end)
end
end)
end
end
})
if(((2314*341+1)%71)==0x25)then end
h0E:Toggle({
Title=(tS[8][76]),
Desc="",
Default=((2<1)),
Callback=function(TC7)
OvO.AutoCollectDeer=TC7
if OvO._deerThread then task.cancel(OvO._deerThread)OvO._deerThread=nil end
if TC7 then
OvO._deerThread=task.spawn(function()
while OvO.AutoCollectDeer do
task.wait((0.5*1.0))
pcall(function()
local JmGpr=OAO.Character
if not JmGpr or not JmGpr:FindFirstChild((tS[8][77]))then return end
local XTrv7=JmGpr.HumanoidRootPart
if workspace:FindFirstChild((tS[8][78]))then
for P2nz,dIU in next,workspace.interact:GetChildren()do
if dIU.Name==(tS[8][79])and dIU:FindFirstChild((tS[8][80]))then
local GA0kO=dIU[(tS[8][81])]:FindFirstChild((tS[8][82]))
if GA0kO then
XTrv7.CFrame=dIU[(tS[8][83])].CFrame
fireproximityprompt(GA0kO)
task.wait((0.2*1.0))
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
if(((47*2365+6)%12)==0x2)then end
h0E:Toggle({
Title=(tS[8][84]),
Desc=(tS[8][85]),
Default=(((0x1-0x1)==0x2)),
Callback=function(dXx)
OvO.AutoCollectDirt=dXx
if OvO._cabbageThread then task.cancel(OvO._cabbageThread)OvO._cabbageThread=nil end
if dXx then
OvO._cabbageThread=task.spawn(function()
while OvO.AutoCollectDirt do
task.wait((0.5+0x0))
pcall(function()
local _DifD=OAO.Character
if not _DifD or not _DifD:FindFirstChild((tS[8][86]))then return end
local aR4VA=_DifD.HumanoidRootPart
local FAloJ=workspace:FindFirstChild((tS[8][87]))and workspace.builds:FindFirstChild((tS[8][88]))
if FAloJ and FAloJ:FindFirstChild((tS[8][89]))then
local iDn7B=FAloJ.dirt:FindFirstChild((tS[8][90]))
if iDn7B then
aR4VA.CFrame=FAloJ.dirt.CFrame
fireproximityprompt(iDn7B)
task.wait((0.2+0x1-0x1))
end
else
OvO.AutoCollectDirt=(((0x1-0x1)==0x2))
end
end)
end
end)
end
end
})
local zxS=p8H:Tab({
Title=(tS[8][91]),
Icon=(tS[8][92])
})
zxS:Toggle({
Title=(tS[8][93]),
Desc="",
Default=(((1+1)==0x1)),
Callback=function(_R25o)
OvO.KillAll=_R25o
if OvO._killAllThread then task.cancel(OvO._killAllThread)OvO._killAllThread=nil end
if _R25o then
OvO._killAllThread=task.spawn(function()
while OvO.KillAll do
task.wait((0.1+0x1-0x1))
pcall(function()
local wZE=game:GetService((tS[8][94])).remotes
for hdi5,jEoVv in next,workspace.scps:GetChildren()do
if jEoVv:FindFirstChild((tS[8][95]))then
local rbG=jEoVv.HumanoidRootPart.Position
wZE.shoot:FireServer(CFrame.new(rbG),CFrame.new(rbG))
wZE.reload:FireServer()
end
end
for _SJFB8,wMko in next,workspace.animals:GetChildren()do
if wMko:FindFirstChild((tS[8][96]))then
local _dJO1=wMko.HumanoidRootPart.Position
wZE.shoot:FireServer(CFrame.new(_dJO1),CFrame.new(_dJO1))
wZE.reload:FireServer()
end
end
end)
end
end)
end
end
})
if tS[6](tS[10][4])~=4218274109 then error(0xe313) end
zxS:Toggle({
Title=(tS[8][97]),
Desc="",
Default=(((0x1-0x1)==0x2)),
Callback=function(Exs2)
OvO.KillAura=Exs2
if OvO._killAuraThread then task.cancel(OvO._killAuraThread)OvO._killAuraThread=nil end
if Exs2 then
OvO._killAuraThread=task.spawn(function()
while OvO.KillAura do
task.wait((0.1*1.0))
pcall(function()
local oM0m=game.Players.LocalPlayer.Character
if not oM0m or not oM0m:FindFirstChild((tS[8][98]))then return end
local m8dLv=game:GetService((tS[8][99])).remotes
for MZfs,_Qvqw in ipairs(workspace.scps:GetChildren())do
local _tciOL=_Qvqw:FindFirstChild((tS[8][100]))or _Qvqw:FindFirstChild((tS[8][101]))
if _tciOL and _Qvqw:FindFirstChildWhichIsA((tS[8][102]))and _Qvqw.Humanoid.Health>(0xcb-0xcb)then
m8dLv.shoot:FireServer(_tciOL.CFrame+Vector3.new((0x11b-0x11b),(0.5*1.0),(0x70-0x70)),_tciOL.CFrame)
end
end
for _ln3,DVi in ipairs(workspace.animals:GetChildren())do
local _Yw5v=DVi:FindFirstChild((tS[8][103]))or DVi:FindFirstChild((tS[8][104]))
if _Yw5v and DVi:FindFirstChildWhichIsA((tS[8][105]))and DVi.Humanoid.Health>((0+0x340)-0x340)then
m8dLv.shoot:FireServer(_Yw5v.CFrame+Vector3.new((0x133-0x133),(0.5+0x1-0x1),(0x32-0x32)),_Yw5v.CFrame)
end
end
end)
end
end)
end
end
})
zxS:Toggle({
Title=(tS[8][106]),
Desc="",
Default=(((0x1-0x1)==0x2)),
Callback=function(_FIe)
OvO.AutoHeli=_FIe
if OvO._heliThread then task.cancel(OvO._heliThread)OvO._heliThread=nil end
if _FIe then
OvO._heliThread=task.spawn(function()
while OvO.AutoHeli do
task.wait((0.5+0x0))
pcall(function()
for dU1Ks,_KPKbu in next,workspace.interact:GetChildren()do
if _KPKbu.Name==(tS[8][107])and _KPKbu:FindFirstChild((tS[8][108]))then
local _OnbR=_KPKbu.Body:FindFirstChild((tS[8][109]))
if _OnbR then
fireproximityprompt(_OnbR)
end
end
end
end)
end
end)
end
end
})
if tS[6](tS[10][5])~=1515331881 then error(0x836f) end
local OXs=p8H:Tab({
Title=(tS[8][110]),
Icon=(tS[8][111])
})
OXs:Section({
Title=(tS[8][112]),
TextSize=(0x385-0x373),
FontWeight=Enum.FontWeight.SemiBold
})
OXs:Toggle({
Title=(tS[8][113]),
Desc="",
Default=((2<1)),
Callback=function(_Z4t)
if workspace:FindFirstChild((tS[8][114]))then
workspace.infinite.Value=_Z4t
end
end
})
if tS[6](tS[10][1])~=3201763570 then error(0x7d4a) end
OXs:Toggle({
Title=(tS[8][115]),
Desc="",
Default=((not(0x0==0x0))),
Callback=function(Sei)
if workspace:FindFirstChild((tS[8][116]))then
workspace.raining.Value=Sei
end
end
})
if(((3994*2189+2)%29)==0x4)then end
OXs:Toggle({
Title=(tS[8][117]),
Desc="",
Default=((0x0==0x1)),
Callback=function(a34)
if a34 then
if workspace:FindFirstChild((tS[8][118]))and workspace:FindFirstChild((tS[8][119]))then
yqAqk((tS[8][120]),(tS[8][121]),(tS[8][122])..workspace.current_day.Value)
yqAqk((tS[8][123]),(tS[8][124]),(tS[8][125])..workspace.waited.Value)
end
else
yqAqk((tS[8][126]))
end
end
})
OXs:Toggle({
Title=(tS[8][127]),
Desc="",
Default=((0x0==0x1)),
Callback=function(ogMjQ)
OvO.AutoTpPine=ogMjQ
if OvO._tpPineThread then task.cancel(OvO._tpPineThread)OvO._tpPineThread=nil end
if ogMjQ then
OvO._tpPineThread=task.spawn(function()
while OvO.AutoTpPine do
task.wait((0.3*1.0))
local _pndE=game.Players.LocalPlayer.Character
if not _pndE or not _pndE:FindFirstChild((tS[8][128]))then
continue
end
local Gxdn=_pndE.HumanoidRootPart
local _ejkDI=AqU()
if _ejkDI then
local Y9kbb=_ejkDI.Position
Gxdn.CFrame=CFrame.new(Vector3.new(Y9kbb.X,Y9kbb.Y+(0x45-0x42),Y9kbb.Z))
Gxdn.Anchored=((0x0==0x0))
end
end
local Jc4G=game.Players.LocalPlayer.Character
if Jc4G and Jc4G:FindFirstChild((tS[8][129]))then
Jc4G.HumanoidRootPart.Anchored=((0x0==0x1))
end
end)
else
local _YE0=game.Players.LocalPlayer.Character
if _YE0 and _YE0:FindFirstChild((tS[8][130]))then
_YE0.HumanoidRootPart.Anchored=((2<1))
end
end
end
})
