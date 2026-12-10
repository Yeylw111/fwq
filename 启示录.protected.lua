--[[ This file is protected by ylw ]]
local IWq={}
IWq[1],IWq[2],IWq[3]=string.byte,string.char,table.concat
IWq[4]=(function()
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
IWq[6]=function(s)
local h=0
for i=1,#s do h=(h*131+IWq[1](s,i))%0x100000000 end
return h%0x100000000
end
IWq[5]={}
do local t="qXzsVGeftDWcYbAR" for i=1,#t do IWq[5][IWq[1](t,i)]=i-1 end end
IWq[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=IWq[2](IWq[4](IWq[5][IWq[1](s,i*2-1)]*16+IWq[5][IWq[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=IWq[2]((IWq[5][IWq[1](s,i*2-1)]*16+IWq[5][IWq[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=IWq[4](IWq[5][IWq[1](s,i*2-1)]*16+IWq[5][IWq[1](s,i*2)],(k*j)%256) o[j]=IWq[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=IWq[2]((IWq[5][IWq[1](s,i*2-1)]*16+IWq[5][IWq[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=IWq[2](IWq[4](IWq[5][IWq[1](s,i*2-1)]*16+IWq[5][IWq[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=IWq[5][IWq[1](s,i*2-1)]*16+IWq[5][IWq[1](s,i*2)] o[j]=IWq[2]((255-((e-(k+j*9)%256))%256)) end
end
return IWq[3](o)
end
IWq[8]={((IWq[7]("XGRzGeReceAzYfAebeVfeeRecezfbesfbfzebfteYfDeReAzRfXeWfRzfzWscfqfYfVfqe",(0x80),3)) .. (IWq[7]("VfqfVfezAeXeXeGeRzeeDeDebefzsfYeXebetefzsfAeGeWfRzGzRzDsXsDsffVeDfbe",(0x80),3))),((IWq[7]("ebDcAsbzXXqYAD",(0x2d),3))),((IWq[7]("bRbtYGYb",(0x91),4))),((IWq[7]("bbzGtcGfXDAX",(0xc7),3))),((IWq[7]("bfYbbYWVARtGtY",(0x8e),1))),((IWq[7]("WfWeWXWtWtAVYAYctqtsDDDtteDVbfDRDqeRzWGXeAfffbeszezczYqRVD",(0xe6),5)) .. (IWq[7]("WecscWRfWDcRDeYcDGtRtctsbYDADYDbDcfXzWeGeWeffRscfAfffYVfVe",(0xe6),5)) .. (IWq[7]("DqcecWWRcGcztAtGtscGbYYfYWYqYDYDYesWsXsbstsYztsWeffVfW",(0xe6),5))),((IWq[7]("sGVbGDVb",(0xa),4))),((IWq[7]("bebDYAbAYGWccWcc",(0x76),1))),((IWq[7]("XeqbXcXAbcAXbqYqbfWY",(0x47),1))),((IWq[7]("fseeGeGsVfsbVfXGXqXG",(0xb9),2))),((IWq[7]("bfbVbVYfYscbWsYGDAtGtGWe",(0xe0),6))),((IWq[7]("ebVXVAVYqbeDGe",(0xf),5))),((IWq[7]("ebefXbGfVqRRsRGXAe",(0xc4),6)) .. (IWq[7]("ecfbXcVXstqXztzfAf",(0xc4),6))),((IWq[7]("XczGqbXfRRqDbR",(0xb5),2))),((IWq[7]("tzztVzfGzbsAeVsfqW",(0x5e),4))),((IWq[7]("bcVsGVGDeWqDfe",(0xeb),1))),((IWq[7]("XAVsDzAXtAtfActfWGRRtAWtzGqz",(0xfc),5))),((IWq[7]("YcWzzGsqVRqzXDzb",(0xe1),1))),((IWq[7]("fWtWtVtctttsfc",(0xa4),4))),((IWq[7]("fYDstsDefbtGtX",(0xcf),4))),((IWq[7]("WetGDYtAceeY",(0x78),5)) .. (IWq[7]("tststbWRDWfq",(0x78),5)) .. (IWq[7]("tGDRDWDD",(0x78),5))),((IWq[7]("VAeYeqVqVbGGGVVzsfsV",(0xff),4))),((IWq[7]("zbzAWsGGbtsWqAsqXe",(0x63),3))),((IWq[7]("sbeGGtVfVRVcVqse",(0x6),4))),((IWq[7]("VeffqDVDGGRXVfXbbszszDcf",(0x98),6))),((IWq[7]("DVWstW",(0xcc),4))),((IWq[7]("YeRqqtWY",(0x8b),6)) .. (IWq[7]("RzYqqcqR",(0x8b),6)) .. (IWq[7]("RczqcfXs",(0x8b),6)) .. (IWq[7]("YDqARzWY",(0x8b),6)) .. (IWq[7]("RDqV",(0x8b),6))),((IWq[7]("sRXDXVXAqbzRXfAcAsRY",(0x35),5))),((IWq[7]("GXzXAAzRARVYcWXcqtAW",(0xcf),3))),((IWq[7]("zDccYGXDbsWbqfYccGRWcYcW",(0xbb),4))),((IWq[7]("zcGzVcVeVssbXesVzRzR",(0x13),4))),((IWq[7]("tsfDefGGezVWGA",(0xa9),6))),((IWq[7]("AeYXbGbXbc",(0xd4),5))),((IWq[7]("YRRcbVbXDXWRWDDY",(0x80),1))),((IWq[7]("GYftfXebeYeVGbGDeq",(0xe7),4))),((IWq[7]("sXAfsfsbYc",(0xac),6)) .. (IWq[7]("RqszssbGzA",(0xac),6)) .. (IWq[7]("VYVAbRzWze",(0xac),6)) .. (IWq[7]("XAzXYA",(0xac),6))),((IWq[7]("VefbecVAGWzqzqzbXGscRsAqYt",(0xf7),1))),((IWq[7]("teWtcWWDtRtXts",(0x69),5))),((IWq[7]("fGfsecGffq",(0xb5),6))),((IWq[7]("VftfGeAGbeXfbeVV",(0x60),3))),((IWq[7]("ccDRDADVDsecezeqfR",(0xf8),5))),((IWq[7]("bRXfftbVVXRRzzeDGzGbeeWD",(0x37),3))),((IWq[7]("cbtReffcVf",(0xe1),1))),((IWq[7]("tGfRtXtseeeAVW",(0xf0),2))),((IWq[7]("cVDsDcefeD",(0xfb),5))),((IWq[7]("AbbsYebbAcbRcscq",(0x56),5))),((IWq[7]("sGGXVWVeVGsbseszsD",(0xe),4))),((IWq[7]("VzVbRYXcszAXzszsYVXARVWWRWqqtA",(0x6f),6))),((IWq[7]("czbDbGbqYqYtWqcAWY",(0x8c),4))),((IWq[7]("zYRzsteRVVtcRs",(0xc6),3))),((IWq[7]("cfbVYVYqYz",(0x91),4))),((IWq[7]("GzVDsXXDzfzAXGAR",(0xa6),2))),((IWq[7]("AXYGYtbWbDbXbYbecG",(0x53),5))),((IWq[7]("DbtzYsDVebWAVXVYDcsXVctGzGqRfX",(0x81),2))),((IWq[7]("bezffVAefezfXV",(0x80),3))),((IWq[7]("RARVAzbqbbYGbD",(0x24),6))),((IWq[7]("ctDfDRDceb",(0xf9),5))),((IWq[7]("GffXfAecGXGbeDee",(0xe6),4))),((IWq[7]("GbfXfYfeVbVbVqVzGD",(0x89),5))),((IWq[7]("XWtqtzRztqczWtAfRftXAe",(0xe6),1)) .. (IWq[7]("fqAtDccGYXDqYYWDbzYX",(0xe6),1))),((IWq[7]("bDAsRcRsAXRfYcRzYqYWbs",(0x43),5))),((IWq[7]("ezfWeeffeDGcGG",(0xec),4))),((IWq[7]("RcXtqtqVqe",(0x4d),4))),((IWq[7]("AfecAAWXqeYccAfq",(0x54),3))),((IWq[7]("tDfeeVWzDqRAAYzWGW",(0xde),3))),((IWq[7]("fXYDDRGGWGWcsD",(0x1a),6)) .. (IWq[7]("bqeDcbWXVAWcfW",(0x1a),6)) .. (IWq[7]("bfcYeXDVWYVetW",(0x1a),6))),((IWq[7]("DRqcbVtssWceWqRA",(0xdb),3))),((IWq[7]("RDXXRbqAqqRzAY",(0x55),4))),((IWq[7]("fAseVAVetY",(0x58),3))),((IWq[7]("XfYXeWXfRAqDYzVA",(0x6a),3))),((IWq[7]("bYYtYDbsWVcYtGtftt",(0x87),1))),((IWq[7]("GzGVtqXezbebqGXRGDRDAsVG",(0x55),2))),((IWq[7]("zYAsAcAYRtRWRARWRz",(0x3e),5))),((IWq[7]("AVYWbYcfWbWsWb",(0x5a),5))),((IWq[7]("fXesGcGRse",(0xe2),2))),((IWq[7]("WctbDYDfWGDDtDtW",(0x73),5))),((IWq[7]("fceeRzcAqWReezzAbt",(0x5c),3))),((IWq[7]("eGXDzDGcefVcsbezGq",(0x7f),1))),((IWq[7]("tWWsWAcA",(0x63),5))),((IWq[7]("GReYcbqctccDAW",(0xdf),3))),((IWq[7]("XqzbXbXDXc",(0x38),4))),((IWq[7]("zRsYbttVezbqtYeD",(0x4d),3))),((IWq[7]("zcXDXWAzRcYbbebecR",(0x56),1))),((IWq[7]("essbqtGqVYADsRszYAzfRbcsqsqDDf",(0x78),6))),((IWq[7]("sAqVqXXfqAXAXWRqRfRXYDRcAzRY",(0x35),5))),((IWq[7]("zARqAzRXAfADAc",(0x3d),5))),((IWq[7]("ezGbGXGbGf",(0x16),5))),((IWq[7]("XzsYXDXzbVRqAYbR",(0x43),1))),((IWq[7]("ARbYbVYRYcYqctcstc",(0x3c),2))),((IWq[7]("bDRtRtWAARYbWWbtYWcqbtAs",(0x1d),5))),((IWq[7]("YAbsWzWz",(0x9c),1))),((IWq[7]("RWGsXGAtsRbzAtzW",(0x3d),2)) .. (IWq[7]("GWRXRsVtqtAqszYb",(0x3d),2)) .. (IWq[7]("zDqsVbAsqDsWRRbR",(0x3d),2))),((IWq[7]("DVGGeqtVGGVX",(0x4f),4)) .. (IWq[7]("DzscGbtzXRVA",(0x4f),4)) .. (IWq[7]("DVGAsRtVsAVA",(0x4f),4))),((IWq[7]("RWWtRAGtGtXAeWVteAVtGDWA",(0xc0),3))),((IWq[7]("ADtsWbARtfctRG",(0xff),5)) .. (IWq[7]("DGcRAztbceRetR",(0xff),5)) .. (IWq[7]("tXAYctDcAWtWDf",(0xff),5)) .. (IWq[7]("AfDXtcAAcfWW",(0xff),5))),((IWq[7]("sYVVzWzGzVzqXbqcRX",(0x98),2)) .. (IWq[7]("sGsqzszbzszXRDqs",(0x98),2))),((IWq[7]("YVYtYqcGct",(0x9a),4))),((IWq[7]("YVGefqcXtXetWGetseDVsAGt",(0x20),4))),((IWq[7]("ssqqzqzfAV",(0xc4),6)) .. (IWq[7]("qczYsfAAXA",(0xc4),6)) .. (IWq[7]("GXefRGzbVz",(0xc4),6)) .. (IWq[7]("fqqzstXcAf",(0xc4),6)) .. (IWq[7]("eqGqAAsR",(0xc4),6))),((IWq[7]("bbAWqAYXDcRbcYDeAVftWbYR",(0xe3),2))),((IWq[7]("DbVsGbDqst",(0x43),4)) .. (IWq[7]("eqDYzAVttD",(0x43),4)) .. (IWq[7]("fzGDDzetGz",(0x43),4)) .. (IWq[7]("DAVfef",(0x43),4))),((IWq[7]("qVXVYXXWqtWsRXbDtWbWcAeA",(0x4d),6))),((IWq[7]("zseqeRsseWfVsGefVDqsesVVqtGzftXAGc",(0xe4),5)) .. (IWq[7]("GWzDVcGqsXVWVXqfGfVVqXGcfzXGGsVs",(0xe4),5))),((IWq[7]("fWtzYXeXebWbefVzDeGVzWtV",(0x95),2))),((IWq[7]("ecAYqeWfWDYWAztVWAXAqqcz",(0x3c),3)) .. (IWq[7]("YDDAseGVVDbWfXbffAcYcXGz",(0x3c),3))),((IWq[7]("tcDqtqtb",(0xee),5))),((IWq[7]("fGtstDtqftebeefVeq",(0xd8),4)) .. (IWq[7]("tffXtbtstXeceYeG",(0xd8),4))),((IWq[7]("XGXVqGRDRD",(0x54),6))),((IWq[7]("qDWWWRRcWAYDAbcfDtbbDfWf",(0xd8),4))),((IWq[7]("zcetffzcfzfYsbGRfXscecVYqXeefcXfeY",(0xe0),5)) .. (IWq[7]("fYzXGsVtzDVzVDsReRfYqDGsfWqbVcVc",(0xe0),5))),((IWq[7]("RfWGtRYbWXtebfctWXbbWzRR",(0x8e),5))),((IWq[7]("AGXWzRYcRbXfWb",(0x8d),6)) .. (IWq[7]("zRbYRAzDYzAsqX",(0x8d),6)) .. (IWq[7]("VfztbzXRAtceXG",(0x8d),6)) .. (IWq[7]("qRXWYDAtRRWA",(0x8d),6))),((IWq[7]("WqtqDq",(0xf6),5))),((IWq[7]("VqVAGVVcVsstsXsRzc",(0xd),4)) .. (IWq[7]("GzsYGtVAVYsesfsq",(0xd),4))),((IWq[7]("AcRDYcYYbf",(0x7b),1))),((IWq[7]("ebqGbteeAsGRAsGWqzfRsfVD",(0x27),3))),((IWq[7]("VDqfGVsXecfGXRcqDt",(0xa0),1)) .. (IWq[7]("VtsbVtsXeAesXAWWtc",(0xa0),1))),((IWq[7]("sGqRXbXYXW",(0x32),5)) .. (IWq[7]("qVqcXDXGXf",(0x32),5)) .. (IWq[7]("sVXAqzqzXz",(0x32),5)) .. (IWq[7]("qqqR",(0x32),5)))}
do
local ok3,b=pcall(function() return IWq[1]("A",1)==65 and IWq[2](66)=="B" and IWq[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x1b92) end
end
IWq[10]={"1c02abe4e905a9ff2b","3eea3667a2ffd046","ed5135523a5bb01","b746005ea13e5d2dff79028a335","a11efe8437ff3d3dce6e","212263abd9dc983de933a"}
if IWq[6](IWq[10][1])~=957421833 or IWq[6](IWq[10][2])~=3062208497 or IWq[6](IWq[10][3])~=595330906 or IWq[6](IWq[10][4])~=3733011882 or IWq[6](IWq[10][5])~=1447036374 or IWq[6](IWq[10][6])~=3294299188 then error(0x280f) end
IWq[11]=loadstring or load
local NmnXS=(IWq[11])(game:HttpGet((IWq[8][1])))()
if(((62*1248+2)%40)>=0x28)then end
local gFIFf=NmnXS:CreateWindow({
Title=(IWq[8][2]),
Icon=(IWq[8][3]),
Author=(IWq[8][4]),
Folder=(IWq[8][5]),
Background=(IWq[8][6]),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset(((580+0x257)-0x257),(0x1f1-0x25)),
Transparency=(0.0*1.0),
Theme=(IWq[8][7]),
SideBarWidth=(0x27*0x5+0x5),
ScrollBarEnabled=((not(0x1==0x0))),
})
local ycO8Z=gFIFf.UIElements.Main
if ycO8Z then
local _Sl6M=Instance.new((IWq[8][8]))
if(((372*1211+5)%95)==0x48)then end
_Sl6M.Name=(IWq[8][9])
if IWq[6](IWq[10][1])~=957421833 then error(0x21cd) end
_Sl6M.Thickness=(1.5+0x0)
_Sl6M.Color=Color3.fromRGB((0x185-0x149),((150+0x17b)-0x17b),(0x5*0x33+0x0))
if(((3408*3289+5)%48)>=0x30)then end
_Sl6M.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((1503*2236+2)%69)==0x3)then end
local _zYCj7=Instance.new((IWq[8][10]))
_zYCj7.Name=(IWq[8][11])
if IWq[6](IWq[10][2])~=3062208497 then error(0xf17c) end
_zYCj7.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x32-0x32),Color3.fromRGB(((200+0xbe)-0xbe),((235+0x64)-0x64),(0x1d*0x8+0x17))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0x106-0x8e),(0xd5c-0xc9e),(0x1ce3-0x1be4))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x4*0xa+0x0),(0x155-0xd3),((255+0x1d7)-0x1d7))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x384-0x370),(0x83-0x3d),(0x4c*0x2+0x30))),
ColorSequenceKeypoint.new((0x277-0x276),Color3.fromRGB(((8+0x161)-0x161),(0xa0-0x8c),(0xf*0x2+0x1e)))
})
if(((1114*1206+1)%52)==0x27)then end
_zYCj7.Enabled=(((2-1)==0x1))
if(((3147*3870+2)%47)==0x1)then end
_zYCj7.Offset=Vector2.new((0x101-0x101),(0x96-0x96))
_Sl6M.Parent=ycO8Z
if(((2390*1617+2)%69)>=0x45)then end
_zYCj7.Parent=_Sl6M
if(((1127*2816+4)%61)>=0x3d)then end
task.spawn(function()
local vXgT=((40+0x38)-0x38)
while ycO8Z and ycO8Z.Parent do
task.wait((0.01*1.0))
_zYCj7.Rotation=(_zYCj7.Rotation+vXgT*(0.1+0x1-0x1))%(0x1bf-0x57)
end
end)
end
if(((671*3663+3)%84)==0x34)then end
gFIFf:EditOpenButton({
Title=(IWq[8][12]),
Icon="",
CornerRadius=UDim.new((0x382-0x382),((16+0x167)-0x167)),
StrokeThickness=(0x3c-0x3a),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1ea-0x1ea),Color3.fromRGB((0x1f40-0x1e78),(0x53*0x2+0x45),(0x298-0x199))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB(((90+0x27c)-0x27c),((170+0x182)-0x182),(0x1ae5-0x19e6))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB(((30+0x2d8)-0x2d8),(0x17*0x4+0x12),(0xbf4-0xaf5))),
ColorSequenceKeypoint.new((0x19f-0x19e),Color3.fromRGB((0x2*0x5+0x0),(0xe*0x2+0x2),(0x20a-0x1ba)))
}),
Draggable=((0x0==0x0)),
})
gFIFf:Tag({
Title=(IWq[8][13]),
Color=Color3.fromHex((IWq[8][14]))
})
if(((2592*380+4)%42)==0x1e)then end
gFIFf:Tag({
Title=(IWq[8][15]),
Color=Color3.fromHex((IWq[8][16]))
})
if IWq[6](IWq[10][3])~=595330906 then error(0x6ccc) end
gFIFf:Tag({
Title=(IWq[8][17])..os.date((IWq[8][18])),
Color=Color3.fromHex((IWq[8][19]))
})
if(((1042*165+1)%34)==0x11)then end
if getgenv().AeroScriptLoaded then return end
getgenv().AeroScriptLoaded=((1<2))
local hBit=cloneref(game:GetService((IWq[8][20])))
if(((79*596+6)%15)==0xe)then end
local oFHI=cloneref(hBit.LocalPlayer)
if(((1763*3528+4)%86)==0x48)then end
local xDZ=cloneref(game:GetService((IWq[8][21])))
if(((1044*734+6)%88)>=0x58)then end
local _PoPj=cloneref(game:GetService((IWq[8][22])))
local _mdW=game:GetService((IWq[8][23]))
local _LJeM=_mdW.CurrentCamera
if IWq[6](IWq[10][4])~=3733011882 then error(0x2d17) end
local pjcao=(0xe1-0xe0)
local _Ig5G=nil
if(((2872*402+2)%28)>=0x1c)then end
local _miy=oFHI.Character or oFHI.CharacterAdded:Wait()
local _wB0fJ=_miy:WaitForChild((IWq[8][24]))
local DN1={
TreeCuttingDistance=(0x103-0xd1),
MiningDistance=(0x107-0xd5),
KillAuraDistance=(0x10*0x2+0x12),
AutoTreeCutting=((2<1)),
AutoMining=((2<1)),
KillAura=(((0x1-0x1)==0x2)),
AutoCollectFruits=(((0x1-0x1)==0x2)),
InfiniteStamina=((not(0x0==0x0))),
NoHungerThirst=((2<1))
}
if(((359*3587+5)%51)==0x16)then end
local N0s1={}
local BRosy=nil
if(((325*361+4)%66)>=0x42)then end
local _xEE=gFIFf:Tab({
Title=(IWq[8][25]),
Icon=(IWq[8][26]),
})
if IWq[6](IWq[10][5])~=1447036374 then error(0x773e) end
_xEE:Keybind({
Title=(IWq[8][27]),
Desc=(IWq[8][28]),
Value=(IWq[8][29]),
Callback=function(nBC0)
gFIFf:Toggle()
end,
})
_xEE:Toggle({
Title=(IWq[8][30]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(aU7KE)
local _WfiH=(IWq[8][31])
if aU7KE then
local function _xyaG()
for NaL,_wrJgJ in pairs(N0s1)do
_wrJgJ:Destroy()
end
N0s1={}
local gFf=_mdW:FindFirstChild((IWq[8][32]))
if gFf then
for _FOD,x8I5 in ipairs(gFf:GetChildren())do
if x8I5.Name==_WfiH then
if x8I5:IsA((IWq[8][33]))or x8I5:IsA((IWq[8][34]))then
local _kygBw=Instance.new((IWq[8][35]))
_kygBw.FillColor=Color3.fromRGB((0x13e-0x3f),(0xef1-0xdf2),(0x1af-0x1af))
_kygBw.OutlineColor=Color3.fromRGB((0x210-0x111),(0x3*0x55+0x0),(0x0-0x0))
_kygBw.Adornee=x8I5
_kygBw.Parent=_LJeM
table.insert(N0s1,_kygBw)
end
end
end
end
end
BRosy=_PoPj.Heartbeat:Connect(_xyaG)
else
if BRosy then
BRosy:Disconnect()
BRosy=nil
end
for vYneJ,DApS in pairs(N0s1)do
DApS:Destroy()
end
N0s1={}
end
end
})
_xEE:Toggle({
Title=(IWq[8][36]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(vxK)
local _B83Fy=(IWq[8][37])
if vxK then
local function wTT()
for _FJ4Lp,Q8Ry in pairs(N0s1)do
Q8Ry:Destroy()
end
N0s1={}
local NOh=_mdW:FindFirstChild((IWq[8][38]))
if NOh then
for d1vt,v5lkc in ipairs(NOh:GetChildren())do
if v5lkc.Name==_B83Fy then
if v5lkc:IsA((IWq[8][39]))or v5lkc:IsA((IWq[8][40]))then
local _ttq=Instance.new((IWq[8][41]))
_ttq.FillColor=Color3.fromRGB((0x201-0x153),((55+0x1cf)-0x1cf),((204+0x2e4)-0x2e4))
_ttq.OutlineColor=Color3.fromRGB(((174+0x35c)-0x35c),(0xb*0x2+0x21),(0x26*0x5+0xe))
_ttq.Adornee=v5lkc
_ttq.Parent=_LJeM
table.insert(N0s1,_ttq)
end
end
end
end
end
BRosy=_PoPj.Heartbeat:Connect(wTT)
else
if BRosy then
BRosy:Disconnect()
BRosy=nil
end
for _hvH4t,AiS in pairs(N0s1)do
AiS:Destroy()
end
N0s1={}
end
end
})
_xEE:Toggle({
Title=(IWq[8][42]),
Desc="",
Value=((2<1)),
Callback=function(_AsL)
local bMf=(IWq[8][43])
if _AsL then
local function YsC()
for hmLjc,nLkLt in pairs(N0s1)do
nLkLt:Destroy()
end
N0s1={}
local _XCr7N=_mdW:FindFirstChild((IWq[8][44]))
if _XCr7N then
for sNM,WYBR in ipairs(_XCr7N:GetChildren())do
if WYBR.Name==bMf then
if WYBR:IsA((IWq[8][45]))or WYBR:IsA((IWq[8][46]))then
local _JL9z=Instance.new((IWq[8][47]))
_JL9z.FillColor=Color3.fromRGB((0x2*0x6+0x0),(0x10b-0xa9),((209+0x1c6)-0x1c6))
_JL9z.OutlineColor=Color3.fromRGB((0x2*0x2+0x8),((98+0x4)-0x4),(0x17*0x2+0xa3))
_JL9z.Adornee=WYBR
_JL9z.Parent=_LJeM
table.insert(N0s1,_JL9z)
end
end
end
end
end
BRosy=_PoPj.Heartbeat:Connect(YsC)
else
if BRosy then
BRosy:Disconnect()
BRosy=nil
end
for jXubt,aZb in pairs(N0s1)do
aZb:Destroy()
end
N0s1={}
end
end
})
if(((3435*1966+6)%31)==0x14)then end
_xEE:Toggle({
Title=(IWq[8][48]),
Desc="",
Value=((0x0==0x1)),
Callback=function(d1ME)
local wOG=(IWq[8][49])
if d1ME then
local function OW0()
for _vLEO,XVsu in pairs(N0s1)do
XVsu:Destroy()
end
N0s1={}
local _j3Cf=_mdW:FindFirstChild((IWq[8][50]))
if _j3Cf then
for Gsm,_N4LeD in ipairs(_j3Cf:GetChildren())do
if _N4LeD.Name==wOG then
if _N4LeD:IsA((IWq[8][51]))or _N4LeD:IsA((IWq[8][52]))then
local tOLO=Instance.new((IWq[8][53]))
tOLO.FillColor=Color3.fromRGB((0x26*0x2+0x94),(0x13*0x1+0x5),(0x138-0x120))
tOLO.OutlineColor=Color3.fromRGB(((224+0x2ce)-0x2ce),(0xb*0x2+0x2),(0x390-0x378))
tOLO.Adornee=_N4LeD
tOLO.Parent=_LJeM
table.insert(N0s1,tOLO)
end
end
end
end
end
BRosy=_PoPj.Heartbeat:Connect(OW0)
else
if BRosy then
BRosy:Disconnect()
BRosy=nil
end
for Oqa5N,wN1v3 in pairs(N0s1)do
wN1v3:Destroy()
end
N0s1={}
end
end
})
if(((1874*90+5)%26)==0x6)then end
_xEE:Toggle({
Title=(IWq[8][54]),
Desc="",
Value=((0x0==0x1)),
Callback=function(Upk)
local GkXM5=(IWq[8][55])
if Upk then
local function DeWSx()
for WMNuN,_gQPRs in pairs(N0s1)do
_gQPRs:Destroy()
end
N0s1={}
local _Nars=_mdW:FindFirstChild((IWq[8][56]))
if _Nars then
for ezX1i,nc2G in ipairs(_Nars:GetChildren())do
if nc2G.Name==GkXM5 then
if nc2G:IsA((IWq[8][57]))or nc2G:IsA((IWq[8][58]))then
local QVdv=Instance.new((IWq[8][59]))
QVdv.FillColor=Color3.fromRGB((0x16c-0x16c),(0x3b*0x2+0x89),((136+0x2ba)-0x2ba))
QVdv.OutlineColor=Color3.fromRGB((0x331-0x331),(0xbf4-0xaf5),(0x21*0x4+0x4))
QVdv.Adornee=nc2G
QVdv.Parent=_LJeM
table.insert(N0s1,QVdv)
end
end
end
end
end
BRosy=_PoPj.Heartbeat:Connect(DeWSx)
else
if BRosy then
BRosy:Disconnect()
BRosy=nil
end
for zwVy9,_rHo4 in pairs(N0s1)do
_rHo4:Destroy()
end
N0s1={}
end
end
})
_xEE:Toggle({
Title=(IWq[8][60]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(eueJ)
local FY6=(IWq[8][61])
if eueJ then
local function _nDh0()
for _LVP,_iozo8 in pairs(N0s1)do
_iozo8:Destroy()
end
N0s1={}
local KsCdT=_mdW:FindFirstChild((IWq[8][62]))
if KsCdT then
for _yHjE7,QQ1 in ipairs(KsCdT:GetChildren())do
if QQ1.Name==FY6 then
if QQ1:IsA((IWq[8][63]))or QQ1:IsA((IWq[8][64]))then
local _Mihp6=Instance.new((IWq[8][65]))
_Mihp6.FillColor=Color3.fromRGB(((98+0xc7)-0xc7),(0x118-0x118),(0x16c-0x6d))
_Mihp6.OutlineColor=Color3.fromRGB(((98+0x1d1)-0x1d1),((0+0x24a)-0x24a),(0x11*0x2+0xdd))
_Mihp6.Adornee=QQ1
_Mihp6.Parent=_LJeM
table.insert(N0s1,_Mihp6)
end
end
end
end
end
BRosy=_PoPj.Heartbeat:Connect(_nDh0)
else
if BRosy then
BRosy:Disconnect()
BRosy=nil
end
for _WVSd,VCOe in pairs(N0s1)do
VCOe:Destroy()
end
N0s1={}
end
end
})
_xEE:Toggle({
Title=(IWq[8][66]),
Desc="",
Value=((0x0==0x1)),
Callback=function(_xeQW)
local yVqvP=(IWq[8][67])
if _xeQW then
local function wuXWg()
for QhRN,dEQfF in pairs(N0s1)do
dEQfF:Destroy()
end
N0s1={}
local ECL=_mdW:FindFirstChild((IWq[8][68]))
if ECL then
for SFl,_aRPU in ipairs(ECL:GetChildren())do
if _aRPU.Name==yVqvP then
if _aRPU:IsA((IWq[8][69]))or _aRPU:IsA((IWq[8][70]))then
local _AQsJ=Instance.new((IWq[8][71]))
_AQsJ.FillColor=Color3.fromRGB((0x334-0x334),(0x50*0x2+0x17),(0x17*0xb+0x2))
_AQsJ.OutlineColor=Color3.fromRGB((0x121-0x121),(0x28*0x4+0x17),((255+0x1e3)-0x1e3))
_AQsJ.Adornee=_aRPU
_AQsJ.Parent=_LJeM
table.insert(N0s1,_AQsJ)
end
end
end
end
end
BRosy=_PoPj.Heartbeat:Connect(wuXWg)
else
if BRosy then
BRosy:Disconnect()
BRosy=nil
end
for Qn1LH,fSP0 in pairs(N0s1)do
fSP0:Destroy()
end
N0s1={}
end
end
})
if IWq[6](IWq[10][6])~=3294299188 then error(0x41d1) end
_xEE:Toggle({
Title=(IWq[8][72]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(KFfI)
local bUL=(IWq[8][73])
if KFfI then
local function QFqQJ()
for _U392,FRjAY in pairs(N0s1)do
FRjAY:Destroy()
end
N0s1={}
local mnL8=_mdW:FindFirstChild((IWq[8][74]))
if mnL8 then
for o4A,wHgc7 in ipairs(mnL8:GetChildren())do
if wHgc7.Name==bUL then
if wHgc7:IsA((IWq[8][75]))or wHgc7:IsA((IWq[8][76]))then
local _V4le=Instance.new((IWq[8][77]))
_V4le.FillColor=Color3.fromRGB((0x180-0x15a),(0x383-0x383),(0x1e*0x8+0xf))
_V4le.OutlineColor=Color3.fromRGB((0x2ae-0x288),((0+0x1de)-0x1de),(0x1d3-0xd4))
_V4le.Adornee=wHgc7
_V4le.Parent=_LJeM
table.insert(N0s1,_V4le)
end
end
end
end
end
BRosy=_PoPj.Heartbeat:Connect(QFqQJ)
else
if BRosy then
BRosy:Disconnect()
BRosy=nil
end
for ZAJV,OH7ZA in pairs(N0s1)do
OH7ZA:Destroy()
end
N0s1={}
end
end
})
_xEE:Toggle({
Title=(IWq[8][78]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(dMzfV)
local dI68=(IWq[8][79])
if dMzfV then
local function xLD67()
for Df7,hcgE4 in pairs(N0s1)do
hcgE4:Destroy()
end
N0s1={}
local _gbco=_mdW:FindFirstChild((IWq[8][80]))
if _gbco then
for _Ua2,sw0i in ipairs(_gbco:GetChildren())do
if sw0i.Name==dI68 then
if sw0i:IsA((IWq[8][81]))or sw0i:IsA((IWq[8][82]))then
local m41YZ=Instance.new((IWq[8][83]))
m41YZ.FillColor=Color3.fromRGB((0x22b-0x22b),(0xe8-0x1c),(0x17*0x2+0xd1))
m41YZ.OutlineColor=Color3.fromRGB((0x23a-0x23a),((204+0x257)-0x257),(0x3a8-0x2a9))
m41YZ.Adornee=sw0i
m41YZ.Parent=_LJeM
table.insert(N0s1,m41YZ)
end
end
end
end
end
BRosy=_PoPj.Heartbeat:Connect(xLD67)
else
if BRosy then
BRosy:Disconnect()
BRosy=nil
end
for R0y,hAV in pairs(N0s1)do
hAV:Destroy()
end
N0s1={}
end
end
})
_xEE:Toggle({
Title=(IWq[8][84]),
Desc="",
Value=((2<1)),
Callback=function(GtTQX)
local TilG=(IWq[8][85])
if GtTQX then
local function JzHb()
for _mLr,RZp in pairs(N0s1)do
RZp:Destroy()
end
N0s1={}
local psln=_mdW:FindFirstChild((IWq[8][86]))
if psln then
for eAz,rsX in ipairs(psln:GetChildren())do
if rsX.Name==TilG then
if rsX:IsA((IWq[8][87]))or rsX:IsA((IWq[8][88]))then
local _XAp=Instance.new((IWq[8][89]))
_XAp.FillColor=Color3.fromRGB((0x22c-0x22c),((205+0x70)-0x70),(0x1c*0x2+0xc7))
_XAp.OutlineColor=Color3.fromRGB((0x0-0x0),((205+0x9c)-0x9c),((255+0x198)-0x198))
_XAp.Adornee=rsX
_XAp.Parent=_LJeM
table.insert(N0s1,_XAp)
end
end
end
end
end
BRosy=_PoPj.Heartbeat:Connect(JzHb)
else
if BRosy then
BRosy:Disconnect()
BRosy=nil
end
for _IYC,_IcNU in pairs(N0s1)do
_IcNU:Destroy()
end
N0s1={}
end
end
})
local pzW=gFIFf:Tab({
Title=(IWq[8][90]),
Icon=(IWq[8][91]),
})
if(((3984*3841+3)%62)>=0x3e)then end
pzW:Slider({
Title=(IWq[8][92]),
Desc=(IWq[8][93]),
Value={
Min=(0x2*0x2+0xc),
Max=((200+0x2f3)-0x2f3),
Default=(0x11*0x2+0x10),
},
Callback=function(HTx)
DN1.KillAuraDistance=HTx
end
})
pzW:Toggle({
Title=(IWq[8][94]),
Desc=(IWq[8][95]),
Value=((2<1)),
Callback=function(_daX0)
DN1.KillAura=_daX0
spawn(function()
while DN1.KillAura and wait()do
pcall(function()
local _Jej,YnK=nil,math.huge
local wZw=DN1.KillAuraDistance or(0x64-0x32)
for _Iwkx,JYMv in next,workspace.Enemies:GetChildren()do
if JYMv then
local bWDy=(oFHI.Character.HumanoidRootPart.Position-JYMv:GetPivot().Position).Magnitude
if bWDy<=wZw and bWDy<YnK then
_Jej=JYMv
YnK=bWDy
end
end
end
if _Jej then
game:GetService((IWq[8][96])).Network.Items.ToolAction:FireServer((IWq[8][97]),_Jej)
end
end)
end
end)
end
})
pzW:Slider({
Title=(IWq[8][98]),
Desc=(IWq[8][99]),
Value={
Min=(0x1b-0x1a),
Max=(0x4e20-0x4c2c),
Default=(0xd*0x1+0x3),
},
Callback=function(u94MP)
pjcao=u94MP
end
})
pzW:Toggle({
Title=(IWq[8][100]),
Desc=(IWq[8][101]),
Value=(((1+1)==0x1)),
Callback=function(Pw2)
if Pw2 then
_Ig5G=_PoPj.Heartbeat:Connect(function()
if _miy and _wB0fJ then
if _wB0fJ.MoveDirection.Magnitude>(0x231-0x231)then
_miy:TranslateBy(_wB0fJ.MoveDirection*pjcao/(0x3c-0x28))
end
end
end)
elseif _Ig5G then
_Ig5G:Disconnect()
_Ig5G=nil
end
end
})
if IWq[6](IWq[10][1])~=957421833 then error(0xe518) end
pzW:Slider({
Title=(IWq[8][102]),
Desc=(IWq[8][103]),
Value={
Min=(0x100-0xf0),
Max=(0x3d5-0x30d),
Default=(0x10*0x2+0x12),
},
Callback=function(MYZ)
DN1.TreeCuttingDistance=MYZ
end
})
Tab1010:Toggle({
Title=(IWq[8][104]),
Desc=(IWq[8][105]),
Value=((0x0==0x1)),
Callback=function(fq8h)
DN1.AutoTreeCutting=fq8h
spawn(function()
while DN1.AutoTreeCutting and wait()do
pcall(function()
local _qD8O,_ZolVi=nil,math.huge
local _AEm0=DN1.TreeCuttingDistance or((50+0x1a4)-0x1a4)
for mIwwa,oSG in next,workspace.Spawned:GetChildren()do
if oSG and oSG.Name:find((IWq[8][106]))then
local _I7E=(oFHI.Character.HumanoidRootPart.Position-oSG:GetPivot().Position).Magnitude
if _I7E<=_AEm0 and _I7E<_ZolVi then
_qD8O=oSG
_ZolVi=_I7E
end
end
end
if _qD8O then
game:GetService((IWq[8][107])).Network.Items.ToolAction:FireServer((IWq[8][108]),_qD8O,((2<1)))
end
end)
end
end)
end
})
pzW:Slider({
Title=(IWq[8][109]),
Desc=(IWq[8][110]),
Value={
Min=(0x23d-0x22d),
Max=(0x17f-0xb7),
Default=(0x2ee-0x2bc),
},
Callback=function(lE5)
DN1.MiningDistance=lE5
end
})
pzW:Toggle({
Title=(IWq[8][111]),
Desc=(IWq[8][112]),
Value=((0x0==0x1)),
Callback=function(wiC)
DN1.AutoMining=wiC
spawn(function()
while DN1.AutoMining and wait()do
pcall(function()
local Bz9z,LekS=nil,math.huge
local qehyQ=DN1.MiningDistance or(0x44c-0x41a)
for MPx,Fq3 in next,workspace.Spawned:GetChildren()do
if Fq3 and require(Fq3.Config).handlerModule==(IWq[8][113])then
local _RZtI=(oFHI.Character.HumanoidRootPart.Position-Fq3:GetPivot().Position).Magnitude
if _RZtI<=qehyQ and _RZtI<LekS then
Bz9z=Fq3
LekS=_RZtI
end
end
end
if Bz9z then
game:GetService((IWq[8][114])).Network.Items.ToolAction:FireServer((IWq[8][115]),Bz9z,(((0x1-0x1)==0x2)))
end
end)
end
end)
end
})
if IWq[6](IWq[10][2])~=3062208497 then error(0x32a4) end
local VP14w=(((1+1)==0x1))
pzW:Toggle({
Title=(IWq[8][116]),
Desc=(IWq[8][117]),
Value=(((1+1)==0x1)),
Callback=function(_XoH)
VP14w=_XoH
while VP14w and wait()do
game:GetService((IWq[8][118])).Network.Character.TakeStamina:FireServer(-math.huge)
end
end
})
