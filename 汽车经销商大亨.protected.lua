--[[ This file is protected by ylw ]]
local Lz={}
Lz[1],Lz[2],Lz[3]=string.byte,string.char,table.concat
Lz[4]=(function()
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
Lz[6]=function(s)
local h=0
for i=1,#s do h=(h*131+Lz[1](s,i))%0x100000000 end
return h%0x100000000
end
Lz[5]={}
do local t="RtAqXDWGVbfcsYze" for i=1,#t do Lz[5][Lz[1](t,i)]=i-1 end end
Lz[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=Lz[2](Lz[4](Lz[5][Lz[1](s,i*2-1)]*16+Lz[5][Lz[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=Lz[2]((Lz[5][Lz[1](s,i*2-1)]*16+Lz[5][Lz[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=Lz[4](Lz[5][Lz[1](s,i*2-1)]*16+Lz[5][Lz[1](s,i*2)],(k*j)%256) o[j]=Lz[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=Lz[2]((Lz[5][Lz[1](s,i*2-1)]*16+Lz[5][Lz[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=Lz[2](Lz[4](Lz[5][Lz[1](s,i*2-1)]*16+Lz[5][Lz[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=Lz[5][Lz[1](s,i*2-1)]*16+Lz[5][Lz[1](s,i*2)] o[j]=Lz[2]((255-((e-(k+j*9)%256))%256)) end
end
return Lz[3](o)
end
Lz[8]={((Lz[7]("bGGVWYDWXRGfWAGDtDtDeWfResststffcfczbsVDWWWAGz",(0xf2),1)) .. (Lz[7]("bRWAWYXqDYqXWqqbRVtbfzYGezYtYbcDezzYYVYbAzqeWe",(0xf2),1)) .. (Lz[7]("bfWfWfRbDcADAsqztXDczszeeAsWbffefzcDVGYVGGWVWb",(0xf2),1))),((Lz[7]("YYetezescYebsW",(0x47),5))),((Lz[7]("sYcbsRcc",(0x3f),2))),((Lz[7]("WDXbbcVcbtfD",(0x83),3))),((Lz[7]("bfVWbbbcAfXzXt",(0xc9),1))),((Lz[7]("XGXVqYAWtRXfDAfDeRsYsDYWczcfscbtbRWtqWGeDWqbAtAYDWXDcRftetstYXfYzRfzVVVtAsWAGVXsXXWcqb",(0x22),1)) .. (Lz[7]("XfDYAYADXstYtszqebVcYVYqffceVRfYbcWqWzXVDeAeAsqzqVXDcWcGfYbVVReceGzVYssDqtAbqqDfDbAq",(0x22),1))),((Lz[7]("GeDeqqAe",(0x1c),5))),((Lz[7]("zcYfYeeceXzszqYV",(0x65),4))),((Lz[7]("fqVAVzWYXWDWDYDqAAqq",(0xd4),1))),((Lz[7]("bbbRftVtWtWbGqXADfqD",(0xbf),1))),((Lz[7]("VcfRcfcGbAffcfcfVVVtVbbz",(0xe3),5))),((Lz[7]("fbVYVAVVYtfYbA",(0x71),5))),((Lz[7]("eVYfsRVWctXWAefsbs",(0xf2),3)) .. (Lz[7]("tVGVzRAGqtfWcYRzfs",(0xf2),3))),((Lz[7]("sAsscXczfWcRVW",(0x5c),2))),((Lz[7]("GXAzttDtGcGDRG",(0x85),1)) .. (Lz[7]("AbtRXDAYXWqWGD",(0x85),1)) .. (Lz[7]("tXGfRVtzAAWbXV",(0x85),1))),((Lz[7]("WfDbAeDVXbGfqY",(0xf),3))),((Lz[7]("VGbfRYzbqXefYXtscsctRWfYYRet",(0x5),2))),((Lz[7]("qDXXRGtAAbGsGcRe",(0x3),1))),((Lz[7]("AXARtbtReYeGYc",(0xb1),2))),((Lz[7]("fYcccecscVbefDVbfAVebG",(0xa4),4))),((Lz[7]("zqefzfeYzXzszV",(0x68),4))),((Lz[7]("tzAARVRqRGtReDYeYeeb",(0x37),6))),((Lz[7]("XXGXXfWG",(0x1),1)) .. (Lz[7]("WcGWXGXt",(0x1),1)) .. (Lz[7]("WcDqXbDc",(0x1),1)) .. (Lz[7]("WfGGXYXG",(0x1),1))),((Lz[7]("sVczccfGfesV",(0x1),6))),((Lz[7]("tqGtYYeV",(0xcd),3)) .. (Lz[7]("eAqtYzVf",(0xcd),3)) .. (Lz[7]("tqqteYDc",(0xcd),3)) .. (Lz[7]("tAbtqzDf",(0xcd),3))),((Lz[7]("AezzXseszRqX",(0x48),2))),((Lz[7]("VsGDWfGfWeGY",(0x7e),5))),((Lz[7]("VWDYXYGs",(0x2),3)) .. (Lz[7]("sqDVtYXf",(0x2),3)) .. (Lz[7]("qqDzDfRf",(0x2),3)) .. (Lz[7]("DWGefzGs",(0x2),3)) .. (Lz[7]("qzef",(0x2),3))),((Lz[7]("efYsfDfGfVcfbzWfGWWb",(0x9b),1))),((Lz[7]("sbcXcRfVVsfWbqVcVWWV",(0xf),2))),((Lz[7]("zcVDfqYbGb",(0xf8),4)) .. (Lz[7]("fczXVYffYV",(0xf8),4)) .. (Lz[7]("bzVXYefVff",(0xf8),4)) .. (Lz[7]("zVVVftYYGA",(0xf8),4)) .. (Lz[7]("fczAcXff",(0xf8),4))),((Lz[7]("YqscsecAstfYsR",(0x8),6))),((Lz[7]("DW",(0xd4),4))),((Lz[7]("ztYqscsefW",(0x52),2))),((Lz[7]("eGeReVRR",(0x48),6))),((Lz[7]("VtfsVWbRWW",(0xc1),1))),((Lz[7]("VqqXGXcX",(0xb1),3))),((Lz[7]("sszteesYYb",(0x74),1))),((Lz[7]("ActeeqeR",(0x3c),5))),((Lz[7]("sDzRsfYXYf",(0x7d),1))),((Lz[7]("fVbGVsWXXbXGXtqX",(0xd8),1))),((Lz[7]("beftVXGsGDGDGe",(0xcd),6)) .. (Lz[7]("ffcDVDGcGGGRVs",(0xcd),6)) .. (Lz[7]("VGVcVRGYWG",(0xcd),6))),((Lz[7]("sX",(0x90),3))),((Lz[7]("GcVbVeVWGzGq",(0xd2),4)) .. (Lz[7]("VfbVVXGzWVVX",(0xd2),4)) .. (Lz[7]("bVbWVRVtGf",(0xd2),4))),((Lz[7]("zVYeYsYGYVYfYGYcVAfDcDbffsfAfG",(0x53),5))),((Lz[7]("GDDeAAVRGVRWqzDqzeAtqcYt",(0xb1),6))),((Lz[7]("qWDXzAVRfzYsRcAf",(0xae),3))),((Lz[7]("eXYWcRftcqVX",(0x99),1)) .. (Lz[7]("sGsGfDfbVbbq",(0x99),1)) .. (Lz[7]("sbstftffce",(0x99),1))),((Lz[7]("cRssszsWszcVsRsAbXfRfsfb",(0x8f),4))),((Lz[7]("DsGbWbWDWG",(0xec),4))),((Lz[7]("YGYcsAcWszfzfYbVVffA",(0xed),6))),((Lz[7]("GAWXDsWRqG",(0xe3),2))),((Lz[7]("GbDbDcGDDc",(0x98),5))),((Lz[7]("fcfVbWGs",(0x23),2)) .. (Lz[7]("cqbbbXbq",(0x23),2)) .. (Lz[7]("cqVcbDVe",(0x23),2)) .. (Lz[7]("fWbbfqbb",(0x23),2)) .. (Lz[7]("Ve",(0x23),2))),((Lz[7]("WsqGXbtctbAz",(0x7a),6)) .. (Lz[7]("qcXtqtAXtztq",(0x7a),6)) .. (Lz[7]("qcADXttY",(0x7a),6))),((Lz[7]("zzRzesYzeX",(0x57),4))),((Lz[7]("VVbWbsbqVcVRGbVGGq",(0xc5),4)) .. (Lz[7]("bfVXfRbWbXGzGeGV",(0xc5),4))),((Lz[7]("fYsXcXsGfzcWcA",(0x9e),4))),((Lz[7]("YXqsbVAAXz",(0xea),3))),((Lz[7]("RqzseXYDYzzVcYsDcfffftbDcV",(0xf3),6))),((Lz[7]("tVcXzWRRbW",(0x76),6)) .. (Lz[7]("cYzcesfAYW",(0x76),6)) .. (Lz[7]("zDzVffetet",(0x76),6)) .. (Lz[7]("zfsfbW",(0x76),6))),((Lz[7]("sfzYYeYtYb",(0x80),4))),((Lz[7]("fsGVWcXeDYAGtcqcRcRtzX",(0xf2),1))),((Lz[7]("AsAVAAqD",(0x7d),6))),((Lz[7]("bAcDfGbbft",(0xb8),4))),((Lz[7]("VGbRVRWzDsWWWWDfDsDGAe",(0xd5),2))),((Lz[7]("qRAsAWqW",(0x81),6))),((Lz[7]("cbcGfebccX",(0xf9),6))),((Lz[7]("zWfAfeeV",(0x7c),3)) .. (Lz[7]("cWzARzbf",(0x7c),3)) .. (Lz[7]("cGVARzDb",(0x7c),3)) .. (Lz[7]("cGDqzzGb",(0x7c),3))),((Lz[7]("VWczfccGfGVcfcccVAfWbAVzVfbDVG",(0xe3),5))),((Lz[7]("VY",(0xc0),6))),((Lz[7]("sVYtstfebYfDbsbcbYGX",(0x1d),2))),((Lz[7]("eR",(0x14),6))),((Lz[7]("es",(0xd1),2))),((Lz[7]("tq",(0x9e),5))),((Lz[7]("WY",(0x2f),3))),((Lz[7]("YR",(0x57),4))),((Lz[7]("zq",(0xb8),2))),((Lz[7]("cWcDctfzbsVA",(0x29),2)) .. (Lz[7]("sGbefbfqfcbt",(0x29),2)) .. (Lz[7]("ctfsbefbbe",(0x29),2))),((Lz[7]("AftczWeGzeYVeWcXcGVDbe",(0x5e),1))),((Lz[7]("XfAVXfqWAzqDRc",(0xb5),2))),((Lz[7]("WcWfWWWqDtqG",(0xde),2)) .. (Lz[7]("GsDXDzDVWRXW",(0xde),2)) .. (Lz[7]("WWWtDXDzDX",(0xde),2))),((Lz[7]("zzssGcYf",(0x2e),3)) .. (Lz[7]("zzVYWbRb",(0x2e),3)) .. (Lz[7]("beVYWbtV",(0x2e),3)) .. (Lz[7]("VeescfcV",(0x2e),3))),((Lz[7]("AbecsfeYqzqeDzRRqqAADAXDADeD",(0x1),3))),((Lz[7]("GAbRGYGbVtDYGDWDDzXVDfDbDf",(0xd8),4))),((Lz[7]("tAtVtqztzq",(0x50),1)) .. (Lz[7]("RztftAzGsq",(0x50),1)) .. (Lz[7]("qXRGqXzceY",(0x50),1)) .. (Lz[7]("qAtV",(0x50),1))),((Lz[7]("qDWztVfqDzVWctXfVXWeDVXAzz",(0xda),3))),((Lz[7]("tRzztReseXecYt",(0x7b),2))),((Lz[7]("eYGfRfRVVf",(0xaf),3)) .. (Lz[7]("AYzfXfXVbb",(0xaf),3)) .. (Lz[7]("GYbcectbbf",(0xaf),3)) .. (Lz[7]("RVYb",(0xaf),3))),((Lz[7]("AGXzXWXtqDAzqftqAtAztqteRs",(0x17),4))),((Lz[7]("RzqWAqAeqetbqG",(0x9f),5))),((Lz[7]("DtzcRbqeYeeVqRYqsVAqetYb",(0x92),4))),((Lz[7]("eDezbVAqYz",(0x2a),3))),((Lz[7]("eYbYAetzXAqRVqtAVXVDYX",(0xe1),3))),((Lz[7]("RXAXRbtRRcRDYXRAeseGzYzG",(0x4b),4))),((Lz[7]("DAWRWWDY",(0xfb),4)) .. (Lz[7]("WbDzDGWD",(0xfb),4)) .. (Lz[7]("WDDeXbWD",(0xfb),4)) .. (Lz[7]("WeWYDGDV",(0xfb),4)) .. (Lz[7]("WD",(0xfb),4))),((Lz[7]("GqXtXzGqXbADAz",(0x17),5))),((Lz[7]("tfVXcbse",(0xf2),1)) .. (Lz[7]("WWfVesbf",(0xf2),1)) .. (Lz[7]("XWzbbzbs",(0xf2),1)) .. (Lz[7]("tVfWVzsq",(0xf2),1)) .. (Lz[7]("GRfe",(0xf2),1))),((Lz[7]("WsWXDRDYqzXAte",(0xc8),2))),((Lz[7]("bzcVcXcXffWG",(0xad),4)))}
Lz[9]=function(xE,_ve,...)
local Ipy={}
local ntL=0
local JaO={...}
local _J7B=1
while _J7B<=#xE do
local LLv=xE[_J7B]
if LLv==12 then _J7B=_J7B+1 ntL=ntL+1 Ipy[ntL]=_ve[xE[_J7B]]
elseif LLv==5 then _J7B=_J7B+1 ntL=ntL+1 Ipy[ntL]=JaO[xE[_J7B]]
elseif LLv==16 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]+Ipy[ntL+1]
elseif LLv==7 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]-Ipy[ntL+1]
elseif LLv==10 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]*Ipy[ntL+1]
elseif LLv==18 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]/Ipy[ntL+1]
elseif LLv==19 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]%Ipy[ntL+1]
elseif LLv==11 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]//Ipy[ntL+1]
elseif LLv==14 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]^Ipy[ntL+1]
elseif LLv==3 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]..Ipy[ntL+1]
elseif LLv==8 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]==Ipy[ntL+1]
elseif LLv==9 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]~=Ipy[ntL+1]
elseif LLv==2 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]<Ipy[ntL+1]
elseif LLv==15 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]<=Ipy[ntL+1]
elseif LLv==6 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]>Ipy[ntL+1]
elseif LLv==17 then ntL=ntL-1 Ipy[ntL]=Ipy[ntL]>=Ipy[ntL+1]
elseif LLv==1 then Ipy[ntL]=-Ipy[ntL]
elseif LLv==4 then Ipy[ntL]=not Ipy[ntL]
elseif LLv==13 then Ipy[ntL]=#Ipy[ntL]
end
_J7B=_J7B+1
end
return Ipy[ntL]
end
do
local ok3,b=pcall(function() return Lz[1]("A",1)==65 and Lz[2](66)=="B" and Lz[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x98e0) end
end
Lz[10]={"17b6791efb7e690597025f09","e8c150f32585a2","f52358de1f510d3e44b965a5f9","404ba8012c5057230"}
if Lz[6](Lz[10][1])~=853234396 or Lz[6](Lz[10][2])~=441428866 or Lz[6](Lz[10][3])~=3053718164 or Lz[6](Lz[10][4])~=721704135 then error(0x4364) end
Lz[11]=loadstring or load
local _tPr=(Lz[11])(game:HttpGet((Lz[8][1])))()
local tkr9W=_tPr:CreateWindow({
Title=(Lz[8][2]),
Icon=(Lz[8][3]),
Author=(Lz[8][4]),
Folder=(Lz[8][5]),
Background=(Lz[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0x2d50-0x2b0c),(0x46f-0x2a3)),
Transparency=(0.0+0x1-0x1),
Theme=(Lz[8][7]),
SideBarWidth=((200+0x1c3)-0x1c3),
ScrollBarEnabled=((1<2)),
})
local _yO7o=tkr9W.UIElements.Main
if _yO7o then
local _FMi=Instance.new((Lz[8][8]))
_FMi.Name=(Lz[8][9])
_FMi.Thickness=(1.5+0x1-0x1)
if Lz[6](Lz[10][1])~=853234396 then error(0xe52d) end
_FMi.Color=Color3.fromRGB((0x744-0x708),((150+0x204)-0x204),(0x2f7-0x1f8))
_FMi.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2028*198+6)%66)==0xa)then end
local GGJzT=Instance.new((Lz[8][10]))
if Lz[6](Lz[10][2])~=441428866 then error(0x290c) end
GGJzT.Name=(Lz[8][11])
if Lz[6](Lz[10][3])~=3053718164 then error(0xbaae) end
GGJzT.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((200+0x155)-0x155),(0x67*0x2+0x1d),(0x1e*0x2+0xc3))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x1b5-0x13d),(0x15*0x9+0x1),(0xaf5-0x9f6))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x18*0x1+0x10),(0xa28-0x9a6),(0x422-0x323))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0xb4-0xa0),((70+0x9c)-0x9c),((200+0x3)-0x3))),
ColorSequenceKeypoint.new(((1+0xc7)-0xc7),Color3.fromRGB(((8+0x2e8)-0x2e8),(0x6*0x2+0x8),(0x3fc-0x3c0)))
})
GGJzT.Enabled=(((2-1)==0x1))
GGJzT.Offset=Vector2.new((0x294-0x294),(0x0-0x0))
_FMi.Parent=_yO7o
GGJzT.Parent=_FMi
task.spawn(function()
local kQz=((40+0x205)-0x205)
while _yO7o and _yO7o.Parent do
task.wait((0.01+0x0))
GGJzT.Rotation=(GGJzT.Rotation+kQz*(0.1*1.0))%(0x44*0x2+0xe0)
end
end)
end
if Lz[6](Lz[10][4])~=721704135 then error(0x6894) end
tkr9W:EditOpenButton({
Title=(Lz[8][12]),
Icon="",
CornerRadius=UDim.new((0x127-0x127),((16+0x28)-0x28)),
StrokeThickness=(0x22e-0x22c),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x35-0x35),Color3.fromRGB((0x1d9-0x111),(0x1347-0x125c),((255+0x1b)-0x1b))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x193-0x139),((170+0x27b)-0x27b),(0x336-0x237))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x24b-0x22d),(0x15*0x5+0x5),(0x7f*0x2+0x1))),
ColorSequenceKeypoint.new(((1+0x1b4)-0x1b4),Color3.fromRGB((0x3*0x2+0x4),(0x7*0x2+0x10),((80+0x6c)-0x6c)))
}),
Draggable=(((0x1+0x0)==0x1)),
})
if Lz[6](Lz[10][1])~=853234396 then error(0xd089) end
tkr9W:Tag({
Title=(Lz[8][13]),
Color=Color3.fromHex((Lz[8][14]))
})
tkr9W:Tag({
Title=(Lz[8][15]),
Color=Color3.fromHex((Lz[8][16]))
})
if(((3816*2442+5)%59)==0x2c)then end
tkr9W:Tag({
Title=(Lz[8][17])..os.date((Lz[8][18])),
Color=Color3.fromHex((Lz[8][19]))
})
local _PcRY=game:GetService((Lz[8][20]))
if Lz[6](Lz[10][2])~=441428866 then error(0x8a60) end
game:GetService((Lz[8][21])).LocalPlayer.Idled:connect(function()
_PcRY:Button2Down(Vector2.new(((0+0x220)-0x220),(0x221-0x221)),workspace.CurrentCamera.CFrame)
wait((0x176-0x175))
_PcRY:Button2Up(Vector2.new((0x302-0x302),(0xda-0xda)),workspace.CurrentCamera.CFrame)
end)
local _rzX=getrawmetatable(game)
setreadonly(_rzX,((0x0==0x1)))
if(((1948*3468+4)%35)==0x1a)then end
local _TYay=_rzX.__namecall
_rzX.__namecall=newcclosure(function(_oby,...)
local KrTr4={...}
if getnamecallmethod()==(Lz[8][22])and(_oby.Name==(Lz[8][23])and rawget(...,(Lz[8][24]))==(Lz[8][25]))then
print(KrTr4)
_G.remotetable=...
end
return _TYay(_oby,...)
end)
local _Cnw1=tkr9W:Tab({Title=(Lz[8][26]),Icon=(Lz[8][27])})
if Lz[6](Lz[10][3])~=3053718164 then error(0x1959) end
_Cnw1:Keybind({
Title=(Lz[8][28]),
Desc=(Lz[8][29]),
Value=(Lz[8][30]),
Callback=function(ogP)
tkr9W:Toggle()
end,
})
_Cnw1:Toggle({
Title=(Lz[8][31]),
Default=((not(0x0==0x0))),
Callback=function(_FahE)
getfenv().test=_FahE
if _FahE then
task.spawn(function()
while getfenv().test do
wait()
local ufDe,_qXkC,NsfHx=pairs(workspace:GetChildren())
local function _FJyB()
local JJ4Ig=game:GetService((Lz[8][32])).LocalPlayer.PlayerGui.Menu.Event.Frame.PrizeFrame.ProgressBar.Count.Text:split((Lz[8][33]))
return tonumber(JJ4Ig[(0x228-0x227)])
end
while(((0x1+0x0)==0x1))do
local boa
NsfHx,boa=ufDe(_qXkC,NsfHx)
if NsfHx==nil then break end
if boa.ClassName==(Lz[8][34])and(not boa:FindFirstChild((Lz[8][35]))and(boa:FindFirstChild((Lz[8][36]))and(_FJyB()~=(0x5*0x2+0x2)and getfenv().test==((not(0x1==0x0))))))then
repeat
wait()
game.Players.LocalPlayer.Character:PivotTo(boa.WorldPivot)
until boa:FindFirstChild((Lz[8][37]))or getfenv().test==((not(0x0==0x0)))
end
end
local KWQ8r,_GiDL,VTX=pairs(workspace:GetChildren())
while(((2-1)==0x1))do
local PmYw
VTX,PmYw=KWQ8r(_GiDL,VTX)
if VTX==nil then break end
if PmYw.ClassName==(Lz[8][38])and(PmYw:FindFirstChild((Lz[8][39]))and(PmYw:FindFirstChild((Lz[8][40]))and(_FJyB()~=((12+0x243)-0x243)and getfenv().test==(((0x1+0x0)==0x1)))))then
game.Players.LocalPlayer.Character:PivotTo(PmYw.WorldPivot)
local q8TSm=_FJyB()
local _pll,_cFF,sMC7L=pairs(PmYw:GetChildren())
local _QkIL=nil
while(((0x1+0x0)==0x1))do
local SKsY
sMC7L,SKsY=_pll(_cFF,sMC7L)
if sMC7L==nil then break end
if SKsY.ClassName==(Lz[8][41])then
if SKsY.Transparency<(0.5*1.0)then
_QkIL=SKsY
end
end
end
if _QkIL~=nil then
repeat
task.wait()
game.Players.LocalPlayer.Character:PivotTo(PmYw.WorldPivot)
game:GetService((Lz[8][42])):SendKeyEvent(((not(0x1==0x0))),(Lz[8][43]),((0x0==0x1)),game)
until _QkIL.Transparency>(0.5+0x1-0x1)or getfenv().test==(((0x1-0x1)==0x2))
repeat
task.wait()
game:GetService((Lz[8][44])).Remotes.EventController.PerformAction:FireServer((Lz[8][45]),{})
until q8TSm~=_FJyB()
end
end
end
end
end)
end
end
})
_Cnw1:Toggle({
Title=(Lz[8][46]),
Default=((2<1)),
Callback=function(oob)
getfenv().deliver=oob
if oob then
task.spawn(function()
while getfenv().deliver do
task.wait()
pcall(function()
if game.Players.LocalPlayer.Character:WaitForChild((Lz[8][47])).Sit==(((1+1)==0x1))then
wait((0x11c-0x117))
getfenv().spawned=((2<1))
end
end)
end
end)
task.spawn(function()
while getfenv().deliver do
wait()
pcall(function()
if game.Players.LocalPlayer.Character.Humanoid.Sit~=((not(0x1==0x0)))then
if game.Players.LocalPlayer.Character.Humanoid.Sit==((not(0x0==0x0)))and getfenv().spawned~=((0x0==0x0))then
if _G.remotetable then
game:GetService((Lz[8][48])).Remotes.DealershipCustomerController.JobRemoteHandler:FireServer(_G.remotetable)
end
getfenv().spawned=((not(0x1==0x0)))
wait((0.1*1.0))
end
else
task.wait((0.1*1.0))
local dAu1n,_LEtF,KhJY=pairs(workspace.ActionTasksGames.Jobs:GetDescendants())
while((0x0==0x0))do
local AlU
KhJY,AlU=dAu1n(_LEtF,KhJY)
if KhJY==nil then break end
if AlU.Name==(Lz[8][49])and AlU.Transparency~=(0x11c-0x11b)then
getfenv().spawned=((2<1))
game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:PivotTo(AlU.CFrame)
game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:PivotTo(AlU.CFrame*CFrame.new(-(0x96-0x78),(0x5*0x2+0xa),-(0x4*0x2+0x2)))
game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:PivotTo(AlU.CFrame*CFrame.Angles(((0+0x49)-0x49),math.rad((0xb4-0x5a)),(0x1fc-0x1fc)))
local _pF2,_IGt,RQUY=pairs(game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Parent:GetChildren())
while((not(0x1==0x0)))do
local _UnP
RQUY,_UnP=_pF2(_IGt,RQUY)
if RQUY==nil then break end
if _UnP.ClassName==(Lz[8][50])and _UnP:GetAttribute((Lz[8][51]))then
local rUw0O,uAgjF,ZtM3=pairs(workspace.ActionTasksGames.Jobs:GetChildren())
while((0x0==0x0))do
local BTf
ZtM3,BTf=rUw0O(uAgjF,ZtM3)
if ZtM3==nil then break end
if BTf.ClassName==(Lz[8][52])and BTf:GetAttribute((Lz[8][53]))then
game:GetService((Lz[8][54])).Remotes.DealershipCustomerController.JobRemoteHandler:FireServer({
Action=(Lz[8][55]),
JobId=BTf:GetAttribute((Lz[8][56]))
})
local SFtxt=game:GetService((Lz[8][57])).Remotes.DealershipCustomerController.JobRemoteHandler
local ixJ=SFtxt.FireServer
local sES={
JobId=game:GetService((Lz[8][58])).LocalPlayer.PlayerGui.MissionRewardStars:GetAttribute((Lz[8][59])),
Action=(Lz[8][60])
}
ixJ(SFtxt,sES)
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
_Cnw1:Toggle({
Title=(Lz[8][61]),
Default=(((1+1)==0x1)),
Callback=function(NZF)
getfenv().Customer=NZF
if NZF then
task.spawn(function()
while getfenv().Customer do
task.wait()
pcall(function()
_G.rat=nil
local FBbaO=nil
local L9eoj,_Cg1D,ulLYG=pairs((function()
local zfc,yRVb,u2X=pairs(workspace.Tycoons:GetDescendants())
while((1<2))do
local _qaDCP
u2X,_qaDCP=zfc(yRVb,u2X)
if u2X==nil then break end
if _qaDCP.Name==(Lz[8][62])and(_qaDCP.ClassName==(Lz[8][63])and(string.find(_qaDCP.Parent.Name,(Lz[8][64]))and _qaDCP.Value==game.Players.LocalPlayer.Name))or _qaDCP.Name==(Lz[8][65])and(_qaDCP.ClassName==(Lz[8][66])and(string.find(_qaDCP.Parent.Name,(Lz[8][67]))and _qaDCP.Value==game.Players.LocalPlayer.Name))then
FBbaO=_qaDCP.Parent
end
end
return FBbaO
end)().Dealership:GetChildren())
local UovdM=nil
while((not(0x1==0x0)))do
local KDXVt
ulLYG,KDXVt=L9eoj(_Cg1D,ulLYG)
if ulLYG==nil then break end
if KDXVt.ClassName==(Lz[8][68])and KDXVt.PrimaryPart~=nil then
if KDXVt.PrimaryPart.Name==(Lz[8][69])then
UovdM=KDXVt
end
end
end
local _tRw=UovdM:GetAttribute((Lz[8][70])):split((Lz[8][71]))
local _irucY=tonumber(_tRw[((2+0x20)-0x20)])
local iIY=game.Players.LocalPlayer.PlayerGui
local _k9khZ=iIY.Menu
local DmM=iIY.Dialogue.CarSpec.Frame.Frame
local V7Gei,I7Kn,_G19=pairs(_k9khZ.Shop.Cars.Frame.Frame:GetDescendants())
while((0x0==0x0))do
local cbA
_G19,cbA=V7Gei(I7Kn,_G19)
if _G19==nil then break end
if cbA.Name==(Lz[8][72])and(tonumber(string.gsub(cbA.Value,(Lz[8][73]),""):split((Lz[8][74]))[(0xf4-0xf2)])>tonumber(_tRw[(0x10d-0x10c)])and tonumber(string.gsub(cbA.Value,(Lz[8][75]),""):split((Lz[8][76]))[(0x2*0x1+0x0)])<tonumber(_tRw[(0x2*0x1+0x0)]))then
local WAD=tonumber(string.gsub(cbA.Value,(Lz[8][77]),""):split((Lz[8][78]))[(0x3e-0x3c)])
if WAD<_irucY then
_G.rat=cbA
_irucY=WAD
end
end
end
local XH37b=(0x280-0x27f)
local _Juh=""
repeat
wait()
_Juh=_G.rat.Parent.Name:split("")[XH37b]
XH37b=(Lz[9])({5,1,12,1,16},{((1+0x2ac)-0x2ac)},XH37b)
until tonumber(_Juh)==nil
game:GetService((Lz[8][79])).Remotes.DealershipCustomerController.NPCHandler:FireServer({
Action=(Lz[8][80]),
OrderId=UovdM:GetAttribute((Lz[8][81]))
})
wait()
local _APF=game:GetService((Lz[8][82])).Remotes.DealershipCustomerController.NPCHandler
local _zGeeg=_APF.FireServer
local _fER={}
local yNI={
Springs=UovdM:GetAttribute((Lz[8][83])),
Color=UovdM:GetAttribute((Lz[8][84])),
Rims=UovdM:GetAttribute((Lz[8][85])),
Car=_Juh.._G.rat.Parent.Name:split(tostring(_G.rat.Parent.Name:split("")[XH37b-(0x385-0x384)]))[(0x2a0-0x29e)],
RimColor=UovdM:GetAttribute((Lz[8][86]))
}
_fER.Specs=yNI
_fER.Action=(Lz[8][87])
_fER.OrderId=UovdM:GetAttribute((Lz[8][88]))
_zGeeg(_APF,_fER)
wait()
game:GetService((Lz[8][89])).Remotes.DealershipCustomerController.NPCHandler:FireServer({
Action=(Lz[8][90]),
OrderId=UovdM:GetAttribute((Lz[8][91]))
})
repeat
wait()
until UovdM.Parent==nil or getfenv().Customer==(((1+1)==0x1))
end)
end
end)
end
end
})
_Cnw1:Toggle({
Title=(Lz[8][92]),
Default=((0x0==0x1)),
Callback=function(_lMMl)
getfenv().buyer=_lMMl
if _lMMl then
task.spawn(function()
while getfenv().buyer do
task.wait()
local function voEeP()
local ZuHCP=nil
local hnmep,_V8L,gdh=pairs(workspace.Tycoons:GetDescendants())
while((0x0==0x0))do
local Ykz
gdh,Ykz=hnmep(_V8L,gdh)
if gdh==nil then break end
if Ykz.Name==(Lz[8][93])and(Ykz.ClassName==(Lz[8][94])and Ykz.Value==game.Players.LocalPlayer.Name)then
ZuHCP=Ykz.Parent
end
end
return ZuHCP
end
pcall(function()
local _u8kxI,x5azk,_N98q=pairs(voEeP().Dealership.Purchases:GetChildren())
while((not(0x1==0x0)))do
local TJO
_N98q,TJO=_u8kxI(x5azk,_N98q)
if _N98q==nil then break end
if getfenv().buyer==(((0x1+0x0)==0x1))and TJO:FindFirstChild((Lz[8][95]))and TJO.TycoonButton.Button.Transparency==((0+0x2c7)-0x2c7)then
game:GetService((Lz[8][96])).Remotes.Build:FireServer((Lz[8][97]),TJO.Name)
wait((0.3*1.0))
end
end
end)
end
end)
end
end
})
if(((2584*4021+4)%62)>=0x3e)then end
_Cnw1:Toggle({
Title=(Lz[8][98]),
Default=((not(0x0==0x0))),
Callback=function(_KgTtH)
getfenv().annoy=_KgTtH
if getfenv().annoy then
getfenv().fun=game:GetService((Lz[8][99])).LocalPlayer.PlayerGui.ChildAdded:Connect(function(eaqEH)
if eaqEH.Name==(Lz[8][100])then
eaqEH:Destroy()
end
end)
else
if getfenv().fun then
getfenv().fun:Disconnect()
end
end
end
})
