--[[ This file is protected by ylw ]]
local WJt={}
WJt[1],WJt[2],WJt[3]=string.byte,string.char,table.concat
WJt[4]=(function()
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
WJt[6]=function(s)
local h=0
for i=1,#s do h=(h*131+WJt[1](s,i))%0x100000000 end
return h%0x100000000
end
WJt[5]={}
do local t="zYfbXcsqVGARtDWe" for i=1,#t do WJt[5][WJt[1](t,i)]=i-1 end end
WJt[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=WJt[2](WJt[4](WJt[5][WJt[1](s,i*2-1)]*16+WJt[5][WJt[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=WJt[2]((WJt[5][WJt[1](s,i*2-1)]*16+WJt[5][WJt[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=WJt[4](WJt[5][WJt[1](s,i*2-1)]*16+WJt[5][WJt[1](s,i*2)],(k*j)%256) o[j]=WJt[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=WJt[2]((WJt[5][WJt[1](s,i*2-1)]*16+WJt[5][WJt[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=WJt[2](WJt[4](WJt[5][WJt[1](s,i*2-1)]*16+WJt[5][WJt[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=WJt[5][WJt[1](s,i*2-1)]*16+WJt[5][WJt[1](s,i*2)] o[j]=WJt[2]((255-((e-(k+j*9)%256))%256)) end
end
return WJt[3](o)
end
WJt[8]={((WJt[7]("eAzYetebeYRbAbGWDttsDqVGRDRAtzAeRqGeADAsGbGRVq",(0x69),4)) .. (WJt[7]("zYeRetWVWtWDAfDfDGDfVeRXRRtARVRWqbsWsGsfcRcVGs",(0x69),4)) .. (WJt[7]("eqebeRRfWsDWDcDbDDGXtDRtReReqRRXAbAsAssYAfAYGV",(0x69),4))),((WJt[7]("VqqXbXqbsesXXX",(0xf1),2))),((WJt[7]("cqzfzeXR",(0x1c),3))),((WJt[7]("GfAXXsGAVVVW",(0xcb),4))),((WJt[7]("zzYXYbzRtzeXeR",(0x47),4))),((WJt[7]("bfqscWYWWbRsWRRWDfDfsWRRAbYqtRXezf",(0x84),3)) .. (WJt[7]("WbRfXAfWffGscWbRRqbbWRDWzbXsYGeAcf",(0x84),3)) .. (WJt[7]("cfcssAtAVbqsRAqWffDfARqWtfbqqWqeGf",(0x84),3)) .. (WJt[7]("bYzsAAtWqfDsDRDWWfDctAsWVftsYAeAsf",(0x84),3)) .. (WJt[7]("RfAsRRDAfqYbGeqRWqAbzeXRGqqbYeqRGq",(0x84),3))),((WJt[7]("zbbcYbzc",(0x3a),1))),((WJt[7]("qtqRqVqXseXqbsbR",(0xdf),2))),((WJt[7]("cfqYcecfYqfcftzXYbWz",(0x3),1))),((WJt[7]("GzqeqVGWVVVsVsqDVYVf",(0xc0),4))),((WJt[7]("WeDttsDbeWtWDWAsAtADAcRA",(0x55),5))),((WJt[7]("VVqcbcqXqzscXc",(0xf2),2))),((WJt[7]("sscqbtcX",(0x3a),3)) .. (WJt[7]("AfezcWbY",(0x3a),3)) .. (WJt[7]("VbXXfAXz",(0x3a),3)) .. (WJt[7]("GsfceecX",(0x3a),3)) .. (WJt[7]("WWDf",(0x3a),3))),((WJt[7]("zWqszsqzztqAzA",(0x95),5))),((WJt[7]("tqbWGetbzf",(0x6c),3)) .. (WJt[7]("VfXVeeAszs",(0x6c),3)) .. (WJt[7]("qXWGYADzfc",(0x6c),3)) .. (WJt[7]("RqeWbWGfbf",(0x6c),3)) .. (WJt[7]("Ws",(0x6c),3))),((WJt[7]("bscYzRWVtDAfDY",(0xe3),3))),((WJt[7]("sffGbfXRbfXcbbqccGYcGWAfYGYz",(0x7a),1))),((WJt[7]("WWtYAtRezsWDReXq",(0x15),3))),((WJt[7]("cVVtszAXGetRGs",(0xa4),3))),((WJt[7]("fWbtXzbDbGfzfszAfbYzYV",(0x23),4))),((WJt[7]("bcXtbtXebsbWbA",(0x16),4))),((WJt[7]("DGDDtbRWtftRRzGAGARX",(0xf2),6))),((WJt[7]("RADAtVRb",(0x8b),4)) .. (WJt[7]("DcDVDcDc",(0x8b),4)) .. (WJt[7]("DcRbtqte",(0x8b),4)) .. (WJt[7]("DXDqtRDb",(0x8b),4))),((WJt[7]("bsWqWceqtXDs",(0x6a),1))),((WJt[7]("fteVeVDXtqVXAVRs",(0x72),1)) .. (WJt[7]("YseAetDXtAVAAfRV",(0x72),1))),((WJt[7]("GqtVcAGAAsXf",(0x1f),6))),((WJt[7]("XsXtbcfeYWYG",(0x84),6))),((WJt[7]("DGDeWDVD",(0x31),1)) .. (WJt[7]("RADARDDG",(0x31),1)) .. (WJt[7]("RWAWDDDs",(0x31),1)) .. (WJt[7]("DGWYteVz",(0x31),1)) .. (WJt[7]("RYWV",(0x31),1))),((WJt[7]("AAGcGYVGsDVqqXstsqXG",(0xf0),2))),((WJt[7]("WGAYRfVAGRAesYqeXcXX",(0xae),1))),((WJt[7]("XcbqYGcbbbYXcGcsqbfYczXV",(0x55),5)) .. (WJt[7]("XRzXzVcbbbYXcsXYsDftqzqV",(0x55),5))),((WJt[7]("YcfXfAbqbXfsfX",(0x21),5))),((WJt[7]("Rq",(0x45),3))),((WJt[7]("AeADAcGYAA",(0xef),6))),((WJt[7]("GbAqRRRV",(0x60),5))),((WJt[7]("stDWzzbbcs",(0xa2),3))),((WJt[7]("fVfYfGbY",(0x79),6))),((WJt[7]("DVtAtftsGD",(0x49),2))),((WJt[7]("zWzqzeYq",(0x5f),6))),((WJt[7]("WeYfzXesez",(0x5b),4))),((WJt[7]("XDXsXWcsbcfYfsbc",(0x7a),6))),((WJt[7]("VRGGGDGAGsqDVbcRqRqV",(0xc6),4)) .. (WJt[7]("AAAXqVVqVeqDqWqqqe",(0xc6),4))),((WJt[7]("eG",(0xad),3))),((WJt[7]("efzzzseD",(0x5b),4)) .. (WJt[7]("zGeWeqzc",(0x5b),4)) .. (WJt[7]("zceeWGzc",(0x5b),4)) .. (WJt[7]("zezDeqeV",(0x5b),4)) .. (WJt[7]("zc",(0x5b),4))),((WJt[7]("eGfsfYzWYYzYzseADbWteVDYDDWGWs",(0x43),4))),((WJt[7]("cYXYqGzcsqcfWWGXAztsVeWe",(0xac),1))),((WJt[7]("tcWceWeqeqebests",(0x45),5))),((WJt[7]("sqqcqRqfsAce",(0xe6),4)) .. (WJt[7]("qsVXqzsAcXqz",(0xe6),4)) .. (WJt[7]("VXVfstsDss",(0xe6),4))),((WJt[7]("qDGGGRGbGRVcVDVesYsDqGqs",(0xc2),4))),((WJt[7]("GzVfqAqWcc",(0x1),2))),((WJt[7]("GXGVqeqbVRsRsAccXqce",(0xaa),6))),((WJt[7]("zzbczbYYWD",(0x40),1))),((WJt[7]("VbsYqbqGXD",(0xfc),2))),((WJt[7]("DzWAWttc",(0x75),1)) .. (WJt[7]("WRWteDDD",(0x75),1)) .. (WJt[7]("WqWRteDD",(0x75),1)) .. (WJt[7]("WDeDeDtW",(0x75),1)) .. (WJt[7]("Wq",(0x75),1))),((WJt[7]("bsfRXWYGfReDeRYz",(0x5c),6)) .. (WJt[7]("XYfRXqfbzRYYzYeX",(0x5c),6))),((WJt[7]("bcWDWqtYWe",(0xbe),5))),((WJt[7]("XcqesDXtXAXcXVcVXA",(0xa),5)) .. (WJt[7]("qbXGsGXecYXqXWXG",(0xa),5))),((WJt[7]("bffAfWYYfzztYe",(0x67),6))),((WJt[7]("fDfVfRAVzR",(0xaf),3))),((WJt[7]("bfYRYRYsYVWbeqDXWteRWWWzeY",(0xb7),5))),((WJt[7]("RbDGtRVYWDtf",(0xac),5)) .. (WJt[7]("RWtAteVYWAet",(0xac),5)) .. (WJt[7]("RDWeDtVtDAtt",(0xac),5))),((WJt[7]("YfYqzDzbYR",(0xad),5))),((WJt[7]("YXbWbebGbDbYzebDbbYqzz",(0xa2),5))),((WJt[7]("WbDeDGWt",(0x34),6))),((WJt[7]("zReqeGeRtt",(0x76),2))),((WJt[7]("tGDbtsAVAzRtRWGXsWqAqG",(0x8d),1))),((WJt[7]("YAzWzXWX",(0x8a),2))),((WJt[7]("GsRYVcVYVR",(0x6c),5))),((WJt[7]("qfqqqVXX",(0xf5),2)) .. (WJt[7]("qcqbqfsA",(0xf5),2)) .. (WJt[7]("VcqGqfXW",(0xf5),2)) .. (WJt[7]("VcqtsXXt",(0xf5),2))),((WJt[7]("zGzezXeWWXzWWXDGtcDGRYRcADGsRz",(0xf7),6))),((WJt[7]("GW",(0x51),5))),((WJt[7]("XDcfXAXcXtqAXWcWXzcD",(0x8d),5))),((WJt[7]("qD",(0xbf),3))),((WJt[7]("et",(0x18),6))),((WJt[7]("Gb",(0x51),3))),((WJt[7]("sf",(0xbd),4))),((WJt[7]("eG",(0x69),5))),((WJt[7]("qf",(0x30),3))),((WJt[7]("bVYfeXeDeqtV",(0x5d),1)) .. (WJt[7]("zRzbWYectDDe",(0x5d),1)) .. (WJt[7]("zczcWceseR",(0x5d),1))),((WJt[7]("fAGzbGYezcWDsXXAWbRVcb",(0x47),3))),((WJt[7]("eYzbDYDctDRsDz",(0x17),6))),((WJt[7]("GWVsGzVcqssAcDcesG",(0xb3),6)) .. (WJt[7]("GcVAVqsDsqcGqYcq",(0xb3),6))),((WJt[7]("YzetYzWVWtWXtDWq",(0x2e),6)) .. (WJt[7]("zfzceceYDeDVWtDb",(0x2e),6))),((WJt[7]("sbXRffbsYfbWzAWfeqWftYDqAqAq",(0x1f),1))),((WJt[7]("sccVXDfebGbXbVYXftYVYzYqWD",(0x97),2))),((WJt[7]("WRzGesef",(0x5f),4)) .. (WJt[7]("zWWAzfef",(0x5f),4)) .. (WJt[7]("eeWGeReA",(0x5f),4)) .. (WJt[7]("DezseWet",(0x5f),4)) .. (WJt[7]("zW",(0x5f),4))),((WJt[7]("eRffYRYGYzzXzWeADeeDWAWsWW",(0x43),4))),((WJt[7]("XfcXfffsYWzqfY",(0x68),6))),((WJt[7]("zqbDfRbfzV",(0xa9),5)) .. (WJt[7]("bsbGfebRzc",(0xa9),5)) .. (WJt[7]("zsftbXftzz",(0xa9),5)) .. (WJt[7]("bfbD",(0xa9),5))),((WJt[7]("sXVRVbqWqfsRqqczcWsRczctXG",(0xda),4))),((WJt[7]("GRADqRqeqqszqA",(0xc1),6))),((WJt[7]("RzXAsVGWbWcqVebffqVfczbV",(0x33),4))),((WJt[7]("fAefDDAcGD",(0x69),3))),((WJt[7]("YseDeDeezYWqDqDbtYRstW",(0x19),6))),((WJt[7]("sGbGfzfGfsffzDfqfYftbXbz",(0x9d),5))),((WJt[7]("YqfcfRff",(0x36),4)) .. (WJt[7]("fWfbYtfA",(0x36),4)) .. (WJt[7]("fAfXzWfA",(0x36),4)) .. (WJt[7]("bXbfYtYD",(0x36),4)) .. (WJt[7]("fA",(0x36),4))),((WJt[7]("cbXXXtYAXbbVeW",(0xb5),2))),((WJt[7]("fXXtsqfb",(0xdf),5)) .. (WJt[7]("cVszffqs",(0xdf),5)) .. (WJt[7]("qVfYXzqz",(0xdf),5)) .. (WJt[7]("fssWczfe",(0xdf),5)) .. (WJt[7]("XWsq",(0xdf),5))),((WJt[7]("tetWtXDYtWDttf",(0x4e),5))),((WJt[7]("GcAqRRRRAYWs",(0xe1),5)))}
WJt[9]=function(c3M,pG,...)
local yU={}
local xRt=0
local KsY={...}
local _kpe=1
while _kpe<=#c3M do
local chf=c3M[_kpe]
if chf==6 then _kpe=_kpe+1 xRt=xRt+1 yU[xRt]=pG[c3M[_kpe]]
elseif chf==14 then _kpe=_kpe+1 xRt=xRt+1 yU[xRt]=KsY[c3M[_kpe]]
elseif chf==5 then xRt=xRt-1 yU[xRt]=yU[xRt]+yU[xRt+1]
elseif chf==2 then xRt=xRt-1 yU[xRt]=yU[xRt]-yU[xRt+1]
elseif chf==17 then xRt=xRt-1 yU[xRt]=yU[xRt]*yU[xRt+1]
elseif chf==13 then xRt=xRt-1 yU[xRt]=yU[xRt]/yU[xRt+1]
elseif chf==1 then xRt=xRt-1 yU[xRt]=yU[xRt]%yU[xRt+1]
elseif chf==8 then xRt=xRt-1 yU[xRt]=yU[xRt]//yU[xRt+1]
elseif chf==18 then xRt=xRt-1 yU[xRt]=yU[xRt]^yU[xRt+1]
elseif chf==9 then xRt=xRt-1 yU[xRt]=yU[xRt]..yU[xRt+1]
elseif chf==4 then xRt=xRt-1 yU[xRt]=yU[xRt]==yU[xRt+1]
elseif chf==15 then xRt=xRt-1 yU[xRt]=yU[xRt]~=yU[xRt+1]
elseif chf==3 then xRt=xRt-1 yU[xRt]=yU[xRt]<yU[xRt+1]
elseif chf==19 then xRt=xRt-1 yU[xRt]=yU[xRt]<=yU[xRt+1]
elseif chf==11 then xRt=xRt-1 yU[xRt]=yU[xRt]>yU[xRt+1]
elseif chf==12 then xRt=xRt-1 yU[xRt]=yU[xRt]>=yU[xRt+1]
elseif chf==16 then yU[xRt]=-yU[xRt]
elseif chf==10 then yU[xRt]=not yU[xRt]
elseif chf==7 then yU[xRt]=#yU[xRt]
end
_kpe=_kpe+1
end
return yU[xRt]
end
do
local ok3,b=pcall(function() return WJt[1]("A",1)==65 and WJt[2](66)=="B" and WJt[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xdcc4) end
end
WJt[10]={"e8fed713d7fda42b7408","797f29b0366c7d3ee1907b9abf5","cbc824dd097aa8cc31","e4eaafd29711a49","1c672d1f53476e465"}
if WJt[6](WJt[10][1])~=1607809336 or WJt[6](WJt[10][2])~=2936535782 or WJt[6](WJt[10][3])~=2652102494 or WJt[6](WJt[10][4])~=2344689214 or WJt[6](WJt[10][5])~=1745382861 then error(0xecf1) end
WJt[11]=loadstring or load
local PgEMk=(WJt[11])(game:HttpGet((WJt[8][1])))()
if WJt[6](WJt[10][1])~=1607809336 then error(0xee30) end
local WWDUI=PgEMk:CreateWindow({
Title=(WJt[8][2]),
Icon=(WJt[8][3]),
Author=(WJt[8][4]),
Folder=(WJt[8][5]),
Background=(WJt[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset(((580+0x2f7)-0x2f7),(0x84*0x2+0xc4)),
Transparency=(0.0*1.0),
Theme=(WJt[8][7]),
SideBarWidth=(0x18*0x2+0x98),
ScrollBarEnabled=(((2-1)==0x1)),
})
local QQQg=WWDUI.UIElements.Main
if QQQg then
local ckB6M=Instance.new((WJt[8][8]))
if(((867*2152+2)%26)==0xf)then end
ckB6M.Name=(WJt[8][9])
ckB6M.Thickness=(1.5+0x1-0x1)
ckB6M.Color=Color3.fromRGB((0x4*0x2+0x34),((150+0x63)-0x63),(0x31c-0x21d))
if WJt[6](WJt[10][2])~=2936535782 then error(0xea97) end
ckB6M.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local Lf3H=Instance.new((WJt[8][10]))
Lf3H.Name=(WJt[8][11])
if(((1791*2337+1)%58)==0x9)then end
Lf3H.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x6c-0x6c),Color3.fromRGB((0x10d-0x45),((235+0x2ea)-0x2ea),(0x6f9-0x5fa))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x3b*0x2+0x2),(0x9*0x15+0x1),(0x73*0x2+0x19))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x6*0x2+0x1c),(0x3f1-0x36f),(0x45*0x2+0x75))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x13*0x1+0x1),(0xe*0x5+0x0),(0x3f*0x2+0x4a))),
ColorSequenceKeypoint.new((0x22a-0x229),Color3.fromRGB((0x10-0x8),(0x33c-0x328),(0x2ae-0x272)))
})
Lf3H.Enabled=(((2-1)==0x1))
Lf3H.Offset=Vector2.new((0x0-0x0),(0x2bb-0x2bb))
ckB6M.Parent=QQQg
if(((2491*3887+3)%73)==0x3b)then end
Lf3H.Parent=ckB6M
if(((3924*288+3)%89)==0x48)then end
task.spawn(function()
local _qiGg0=(0x4*0x2+0x20)
while QQQg and QQQg.Parent do
task.wait((0.01*1.0))
Lf3H.Rotation=(Lf3H.Rotation+_qiGg0*(0.1+0x1-0x1))%(0x295-0x12d)
end
end)
end
WWDUI:EditOpenButton({
Title=(WJt[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x4*0x2+0x8)),
StrokeThickness=(0x4-0x2),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x13d-0x13d),Color3.fromRGB(((200+0x48)-0x48),((235+0xaa)-0xaa),(0x113-0x14))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x8*0x2+0x4a),(0x17*0x7+0x9),((255+0x25c)-0x25c))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x1fe-0x1e0),(0x302-0x294),(0x133-0x34))),
ColorSequenceKeypoint.new((0x100-0xff),Color3.fromRGB((0xdc-0xd2),(0x9*0x2+0xc),(0x410-0x3c0)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if(((1669*1891+4)%31)==0x9)then end
WWDUI:Tag({
Title=(WJt[8][13]),
Color=Color3.fromHex((WJt[8][14]))
})
WWDUI:Tag({
Title=(WJt[8][15]),
Color=Color3.fromHex((WJt[8][16]))
})
WWDUI:Tag({
Title=(WJt[8][17])..os.date((WJt[8][18])),
Color=Color3.fromHex((WJt[8][19]))
})
local _f6R=game:GetService((WJt[8][20]))
if(((2411*779+5)%71)==0xc)then end
game:GetService((WJt[8][21])).LocalPlayer.Idled:connect(function()
_f6R:Button2Down(Vector2.new((0x0-0x0),(0xd5-0xd5)),workspace.CurrentCamera.CFrame)
wait(((1+0x2b3)-0x2b3))
_f6R:Button2Up(Vector2.new((0x2b1-0x2b1),(0x60-0x60)),workspace.CurrentCamera.CFrame)
end)
local myTjA=getrawmetatable(game)
if(((2625*1777+4)%21)>=0x15)then end
setreadonly(myTjA,(((1+1)==0x1)))
local wer=myTjA.__namecall
if(((3590*629+4)%42)==0x11)then end
myTjA.__namecall=newcclosure(function(JwG8,...)
local _a6m0={...}
if getnamecallmethod()==(WJt[8][22])and(JwG8.Name==(WJt[8][23])and rawget(...,(WJt[8][24]))==(WJt[8][25]))then
print(_a6m0)
_G.remotetable=...
end
return wer(JwG8,...)
end)
local jcNtv=WWDUI:Tab({Title=(WJt[8][26]),Icon=(WJt[8][27])})
jcNtv:Keybind({
Title=(WJt[8][28]),
Desc=(WJt[8][29]),
Value=(WJt[8][30]),
Callback=function(_rSScJ)
WWDUI:Toggle()
end,
})
jcNtv:Toggle({
Title=(WJt[8][31]),
Default=((2<1)),
Callback=function(_ZLW)
getfenv().test=_ZLW
if _ZLW then
task.spawn(function()
while getfenv().test do
wait()
local cEhDx,sgFbu,_OW2=pairs(workspace:GetChildren())
local function _o6UU()
local _mq7=game:GetService((WJt[8][32])).LocalPlayer.PlayerGui.Menu.Event.Frame.PrizeFrame.ProgressBar.Count.Text:split((WJt[8][33]))
return tonumber(_mq7[(0xf-0xe)])
end
while((1<2))do
local gBlm
_OW2,gBlm=cEhDx(sgFbu,_OW2)
if _OW2==nil then break end
if gBlm.ClassName==(WJt[8][34])and(not gBlm:FindFirstChild((WJt[8][35]))and(gBlm:FindFirstChild((WJt[8][36]))and(_o6UU()~=(0xc*0x1+0x0)and getfenv().test==((1<2)))))then
repeat
wait()
game.Players.LocalPlayer.Character:PivotTo(gBlm.WorldPivot)
until gBlm:FindFirstChild((WJt[8][37]))or getfenv().test==(((0x1-0x1)==0x2))
end
end
local BXQun,n8NJ,_ugrI=pairs(workspace:GetChildren())
while(((0x1+0x0)==0x1))do
local jf5
_ugrI,jf5=BXQun(n8NJ,_ugrI)
if _ugrI==nil then break end
if jf5.ClassName==(WJt[8][38])and(jf5:FindFirstChild((WJt[8][39]))and(jf5:FindFirstChild((WJt[8][40]))and(_o6UU()~=((12+0x24c)-0x24c)and getfenv().test==(((2-1)==0x1)))))then
game.Players.LocalPlayer.Character:PivotTo(jf5.WorldPivot)
local BSh=_o6UU()
local Rz4h,SDBb7,pJo=pairs(jf5:GetChildren())
local DOsGS=nil
while(((2-1)==0x1))do
local _oYASO
pJo,_oYASO=Rz4h(SDBb7,pJo)
if pJo==nil then break end
if _oYASO.ClassName==(WJt[8][41])then
if _oYASO.Transparency<(0.5*1.0)then
DOsGS=_oYASO
end
end
end
if DOsGS~=nil then
repeat
task.wait()
game.Players.LocalPlayer.Character:PivotTo(jf5.WorldPivot)
game:GetService((WJt[8][42])):SendKeyEvent(((not(0x1==0x0))),(WJt[8][43]),(((0x1-0x1)==0x2)),game)
until DOsGS.Transparency>(0.5+0x0)or getfenv().test==((2<1))
repeat
task.wait()
game:GetService((WJt[8][44])).Remotes.EventController.PerformAction:FireServer((WJt[8][45]),{})
until BSh~=_o6UU()
end
end
end
end
end)
end
end
})
if WJt[6](WJt[10][3])~=2652102494 then error(0xf52a) end
jcNtv:Toggle({
Title=(WJt[8][46]),
Default=((0x0==0x1)),
Callback=function(_uR4Tp)
getfenv().deliver=_uR4Tp
if _uR4Tp then
task.spawn(function()
while getfenv().deliver do
task.wait()
pcall(function()
if game.Players.LocalPlayer.Character:WaitForChild((WJt[8][47])).Sit==((2<1))then
wait((0x28-0x23))
getfenv().spawned=((not(0x0==0x0)))
end
end)
end
end)
task.spawn(function()
while getfenv().deliver do
wait()
pcall(function()
if game.Players.LocalPlayer.Character.Humanoid.Sit~=((0x0==0x0))then
if game.Players.LocalPlayer.Character.Humanoid.Sit==(((0x1-0x1)==0x2))and getfenv().spawned~=((1<2))then
if _G.remotetable then
game:GetService((WJt[8][48])).Remotes.DealershipCustomerController.JobRemoteHandler:FireServer(_G.remotetable)
end
getfenv().spawned=((0x0==0x0))
wait((0.1*1.0))
end
else
task.wait((0.1+0x0))
local Wx4d,jiZ,tfoLe=pairs(workspace.ActionTasksGames.Jobs:GetDescendants())
while((not(0x1==0x0)))do
local _iwxO
tfoLe,_iwxO=Wx4d(jiZ,tfoLe)
if tfoLe==nil then break end
if _iwxO.Name==(WJt[8][49])and _iwxO.Transparency~=((1+0x190)-0x190)then
getfenv().spawned=((0x0==0x1))
game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:PivotTo(_iwxO.CFrame)
game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:PivotTo(_iwxO.CFrame*CFrame.new(-((30+0xfb)-0xfb),(0x7*0x2+0x6),-((10+0x327)-0x327)))
game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:PivotTo(_iwxO.CFrame*CFrame.Angles((0x0-0x0),math.rad((0xdb6-0xd5c)),(0x231-0x231)))
local TDWMh,_UIf,nWvYq=pairs(game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:GetChildren())
while((0x0==0x0))do
local V6Z
nWvYq,V6Z=TDWMh(_UIf,nWvYq)
if nWvYq==nil then break end
if V6Z.ClassName==(WJt[8][50])and V6Z:GetAttribute((WJt[8][51]))then
local _zt14D,_tx8T,uAjU=pairs(workspace.ActionTasksGames.Jobs:GetChildren())
while(((0x1+0x0)==0x1))do
local gcX0
uAjU,gcX0=_zt14D(_tx8T,uAjU)
if uAjU==nil then break end
if gcX0.ClassName==(WJt[8][52])and gcX0:GetAttribute((WJt[8][53]))then
game:GetService((WJt[8][54])).Remotes.DealershipCustomerController.JobRemoteHandler:FireServer({
Action=(WJt[8][55]),
JobId=gcX0:GetAttribute((WJt[8][56]))
})
local E5b=game:GetService((WJt[8][57])).Remotes.DealershipCustomerController.JobRemoteHandler
local _jZHo=E5b.FireServer
local g2J={
JobId=game:GetService((WJt[8][58])).LocalPlayer.PlayerGui.MissionRewardStars:GetAttribute((WJt[8][59])),
Action=(WJt[8][60])
}
_jZHo(E5b,g2J)
end
end
end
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
jcNtv:Toggle({
Title=(WJt[8][61]),
Default=((0x0==0x1)),
Callback=function(_qJt4E)
getfenv().Customer=_qJt4E
if _qJt4E then
task.spawn(function()
while getfenv().Customer do
task.wait()
pcall(function()
_G.rat=nil
local TpK=nil
local qIA,cx3,jDZX=pairs((function()
local _Z7uo,HHm4,_ek9=pairs(workspace.Tycoons:GetDescendants())
while((0x0==0x0))do
local VgM
_ek9,VgM=_Z7uo(HHm4,_ek9)
if _ek9==nil then break end
if VgM.Name==(WJt[8][62])and(VgM.ClassName==(WJt[8][63])and(string.find(VgM.Parent.Name,(WJt[8][64]))and VgM.Value==game.Players.LocalPlayer.Name))or VgM.Name==(WJt[8][65])and(VgM.ClassName==(WJt[8][66])and(string.find(VgM.Parent.Name,(WJt[8][67]))and VgM.Value==game.Players.LocalPlayer.Name))then
TpK=VgM.Parent
end
end
return TpK
end)().Dealership:GetChildren())
local SQJd1=nil
while((0x0==0x0))do
local _m60
jDZX,_m60=qIA(cx3,jDZX)
if jDZX==nil then break end
if _m60.ClassName==(WJt[8][68])and _m60.PrimaryPart~=nil then
if _m60.PrimaryPart.Name==(WJt[8][69])then
SQJd1=_m60
end
end
end
local _mayo=SQJd1:GetAttribute((WJt[8][70])):split((WJt[8][71]))
local jh39x=tonumber(_mayo[(0xa-0x8)])
local QtR=game.Players.LocalPlayer.PlayerGui
local A9L=QtR.Menu
local dvzTR=QtR.Dialogue.CarSpec.Frame.Frame
local vRnlH,RkEa,OwC=pairs(A9L.Shop.Cars.Frame.Frame:GetDescendants())
while(((2-1)==0x1))do
local _qcq
OwC,_qcq=vRnlH(RkEa,OwC)
if OwC==nil then break end
if _qcq.Name==(WJt[8][72])and(tonumber(string.gsub(_qcq.Value,(WJt[8][73]),""):split((WJt[8][74]))[(0x2*0x1+0x0)])>tonumber(_mayo[(0x15-0x14)])and tonumber(string.gsub(_qcq.Value,(WJt[8][75]),""):split((WJt[8][76]))[(0x2ca-0x2c8)])<tonumber(_mayo[((2+0x145)-0x145)]))then
local _Lf91=tonumber(string.gsub(_qcq.Value,(WJt[8][77]),""):split((WJt[8][78]))[(0x2e8-0x2e6)])
if _Lf91<jh39x then
_G.rat=_qcq
jh39x=_Lf91
end
end
end
local _LKX=((1+0x196)-0x196)
local S5K=""
repeat
wait()
S5K=_G.rat.Parent.Name:split("")[_LKX]
_LKX=(WJt[9])({14,1,6,1,5},{((1+0x257)-0x257)},_LKX)
until tonumber(S5K)==nil
game:GetService((WJt[8][79])).Remotes.DealershipCustomerController.NPCHandler:FireServer({
Action=(WJt[8][80]),
OrderId=SQJd1:GetAttribute((WJt[8][81]))
})
wait()
local WX3Q=game:GetService((WJt[8][82])).Remotes.DealershipCustomerController.NPCHandler
local uC9=WX3Q.FireServer
local wMr0={}
local _m0F={
Springs=SQJd1:GetAttribute((WJt[8][83])),
Color=SQJd1:GetAttribute((WJt[8][84])),
Rims=SQJd1:GetAttribute((WJt[8][85])),
Car=S5K.._G.rat.Parent.Name:split(tostring(_G.rat.Parent.Name:split("")[_LKX-(0x1e3-0x1e2)]))[(0x246-0x244)],
RimColor=SQJd1:GetAttribute((WJt[8][86]))
}
wMr0.Specs=_m0F
wMr0.Action=(WJt[8][87])
wMr0.OrderId=SQJd1:GetAttribute((WJt[8][88]))
uC9(WX3Q,wMr0)
wait()
game:GetService((WJt[8][89])).Remotes.DealershipCustomerController.NPCHandler:FireServer({
Action=(WJt[8][90]),
OrderId=SQJd1:GetAttribute((WJt[8][91]))
})
repeat
wait()
until SQJd1.Parent==nil or getfenv().Customer==((not(0x0==0x0)))
end)
end
end)
end
end
})
jcNtv:Toggle({
Title=(WJt[8][92]),
Default=(((0x1-0x1)==0x2)),
Callback=function(SZm3)
getfenv().buyer=SZm3
if SZm3 then
task.spawn(function()
while getfenv().buyer do
task.wait()
local function nyJ()
local K0MVw=nil
local cmbq,nfnfA,BfEc=pairs(workspace.Tycoons:GetDescendants())
while(((0x1+0x0)==0x1))do
local Rpil
BfEc,Rpil=cmbq(nfnfA,BfEc)
if BfEc==nil then break end
if Rpil.Name==(WJt[8][93])and(Rpil.ClassName==(WJt[8][94])and Rpil.Value==game.Players.LocalPlayer.Name)then
K0MVw=Rpil.Parent
end
end
return K0MVw
end
pcall(function()
local bh3,_uMo5,kIty=pairs(nyJ().Dealership.Purchases:GetChildren())
while((1<2))do
local _VyNi9
kIty,_VyNi9=bh3(_uMo5,kIty)
if kIty==nil then break end
if getfenv().buyer==((0x0==0x0))and _VyNi9:FindFirstChild((WJt[8][95]))and _VyNi9.TycoonButton.Button.Transparency==(0x2f4-0x2f4)then
game:GetService((WJt[8][96])).Remotes.Build:FireServer((WJt[8][97]),_VyNi9.Name)
wait((0.3*1.0))
end
end
end)
end
end)
end
end
})
jcNtv:Toggle({
Title=(WJt[8][98]),
Default=(((1+1)==0x1)),
Callback=function(_RWb)
getfenv().annoy=_RWb
if getfenv().annoy then
getfenv().fun=game:GetService((WJt[8][99])).LocalPlayer.PlayerGui.ChildAdded:Connect(function(T4TCs)
if T4TCs.Name==(WJt[8][100])then
T4TCs:Destroy()
end
end)
else
if getfenv().fun then
getfenv().fun:Disconnect()
end
end
end
})
