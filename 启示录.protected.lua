--[[ This file is protected by ylw ]]
local ts={}
ts[1],ts[2],ts[3]=string.byte,string.char,table.concat
ts[4]=(function()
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
ts[6]=function(s)
local h=0
for i=1,#s do h=(h*131+ts[1](s,i))%0x100000000 end
return h%0x100000000
end
ts[5]={}
do local t="AtqcYXeGWsfzVRbD" for i=1,#t do ts[5][ts[1](t,i)]=i-1 end end
ts[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=ts[2](ts[4](ts[5][ts[1](s,i*2-1)]*16+ts[5][ts[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=ts[2]((ts[5][ts[1](s,i*2-1)]*16+ts[5][ts[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=ts[4](ts[5][ts[1](s,i*2-1)]*16+ts[5][ts[1](s,i*2)],(k*j)%256) o[j]=ts[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=ts[2]((ts[5][ts[1](s,i*2-1)]*16+ts[5][ts[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=ts[2](ts[4](ts[5][ts[1](s,i*2-1)]*16+ts[5][ts[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=ts[5][ts[1](s,i*2-1)]*16+ts[5][ts[1](s,i*2)] o[j]=ts[2]((255-((e-(k+j*9)%256))%256)) end
end
return ts[3](o)
end
ts[8]={((ts[7]("bqbbRfRDVRVYWYVefszceseqeesWWbWzWYGt",(0x2),2)) .. (ts[7]("bXRqftRWRcVAWYVczefefbftszWWsAGVWcGb",(0x2),2)) .. (ts[7]("bYRfRGRcscRAzVzYzfGAeGeqXRXeYDWbGVWq",(0x2),2)) .. (ts[7]("RDRVRtWYzRztfqfGeqsfWbGDWYcDGV",(0x2),2))),((ts[7]("WWGXcXGYGAeXYX",(0xf2),2))),((ts[7]("ezfDstAY",(0x53),3))),((ts[7]("ADqqVGzbzDzq",(0x94),3))),((ts[7]("cYbADzDsWVbAfc",(0x6b),1))),((ts[7]("WVWXWfGzeztDtRtAqzcAtqtzDXbDzYVYRz",(0xd7),1)) .. (ts[7]("WsRbfGebetYsYXAbGReWYstsbsbVDXWWVe",(0xd7),1)) .. (ts[7]("WXWeRtGsGRYcYttAqYcVAGtGDcfqDGVeRR",(0xd7),1)) .. (ts[7]("WfRbsGeeGsYqXGeAqWcetttRbVbqDzVcbz",(0xd7),1)) .. (ts[7]("RXVeVGcRqWtAAzAGGWeVXXYtzsfcbfVsRc",(0xd7),1))),((ts[7]("tVAYAAtY",(0x4b),1))),((ts[7]("etXqYXcsqbYeYGcq",(0x7f),6))),((ts[7]("AtDqbXRsVbbeVzzqzqRc",(0xd),6))),((ts[7]("bbWtsqsAWbsWeAGcYRYY",(0xae),1))),((ts[7]("YGeeXeteYeseqGDYXeRGVefY",(0x80),3))),((ts[7]("XtYXYfYAAsGXYf",(0x8d),5))),((ts[7]("XRcqsGcAeAcqDYteVt",(0xaf),3)) .. (ts[7]("zRsAzGstbARqeezYDt",(0xaf),3))),((ts[7]("eXWceRGseceDXs",(0xb9),4))),((ts[7]("cVXRGbYVqDezqVAeXY",(0x68),2))),((ts[7]("tVcfcXcAqztAAz",(0x2),4))),((ts[7]("cVetYVAGeVeXARGsYGtReAYbVGqA",(0xeb),5))),((ts[7]("feVszAWDRfbsDYzf",(0x76),1))),((ts[7]("ReVfVtzfzRzczD",(0xda),6))),((ts[7]("zWVDzDRqzsVtzR",(0x93),4))),((ts[7]("etcqqzqsqttz",(0x27),1)) .. (ts[7]("YYcYcfAWARAG",(0x27),1)) .. (ts[7]("YqqWqRcb",(0x27),1))),((ts[7]("XsXqYcqRqWqVcXttAttz",(0x65),6))),((ts[7]("etXfXcczqDqbtbtWqG",(0x76),6))),((ts[7]("fWsfWzWcWGGqetWX",(0xc5),6))),((ts[7]("XXbGDtYXDDRsccRcbcqGzRDq",(0x8f),4))),((ts[7]("efzDYq",(0x14),3))),((ts[7]("zGbzDGeRcXtsYstGXzcYYbXV",(0x51),1))),((ts[7]("czeqXzXeXcYRqeYYcDcD",(0x3),4))),((ts[7]("sbffWeWceDezGD",(0xc0),1))),((ts[7]("zqVebfcbcA",(0xe4),3))),((ts[7]("GcXXYYXDeRqtctcq",(0x17),5))),((ts[7]("AYqAtstXtYAVAXAtAW",(0x3f),4))),((ts[7]("DYfAfVVbWbff",(0xd),5)) .. (ts[7]("DXzczbVbfGzD",(0xd),5)) .. (ts[7]("DfftfDVAzXWY",(0xd),5))),((ts[7]("zGfcsWVqWqWAGGGzGXesXAXAGt",(0xab),6))),((ts[7]("eYXbeAeqYXYRqs",(0xcf),2))),((ts[7]("WGGsGtGXYV",(0xf8),2))),((ts[7]("cscAtWAAAbtXDVRe",(0x8d),2))),((ts[7]("VtVYzVztfXfAsWWRfX",(0xe5),6))),((ts[7]("GbtAtfebqWAqXbttqAYRAGtq",(0x66),4))),((ts[7]("GbeVeqXYeV",(0xb7),6))),((ts[7]("seWVGfeWGXXRGt",(0xbc),6))),((ts[7]("XzzqeRWYeR",(0xb9),3))),((ts[7]("VAbbbDVVbefqfqfs",(0x75),1))),((ts[7]("WVzWzsWcsYeVGXGGXW",(0xb7),1))),((ts[7]("GRqtqtXceDXcAzGVeAbbWssVRGfqDs",(0x87),1))),((ts[7]("efstWRWWGWWAXWGeeY",(0xd4),4))),((ts[7]("VbbeRqbcRXVGVt",(0x80),4))),((ts[7]("WWfGfDfzzR",(0x61),5))),((ts[7]("YXezGbGXYcGGezeW",(0x2),5))),((ts[7]("WeGcezeeeqXGYDYfqq",(0xd3),2))),((ts[7]("GXWXRYqcDDYfGffsqAWYeAVeWbfVYV",(0xd2),3))),((ts[7]("tzeXVcVfRGctsD",(0xb),3))),((ts[7]("GfXVYbYXXzXRXD",(0x13),5))),((ts[7]("bYzbbWWqbb",(0x3a),3))),((ts[7]("DzfGfAWXzRszGXeA",(0xac),1))),((ts[7]("WsGeebeseXXfXqYRqX",(0xd6),2))),((ts[7]("fWbqWqeVVb",(0xde),2)) .. (ts[7]("bffesVRXez",(0xde),2)) .. (ts[7]("zAsARzeDGW",(0xde),2)) .. (ts[7]("WfbtWAsAVz",(0xde),2)) .. (ts[7]("Wb",(0xde),2))),((ts[7]("eYGbGbeeGYefYeXRYRXXXe",(0xe7),4))),((ts[7]("DcbRbDDtRYRVzW",(0x5e),2))),((ts[7]("GAqXccAttR",(0x30),1))),((ts[7]("fqssWtesGGGbeXcD",(0xf6),2))),((ts[7]("GseeXbXsXXYfYqcRtX",(0xc6),2))),((ts[7]("YVAqXqXWbe",(0xc7),6)) .. (ts[7]("ARefcsDtYs",(0xc7),6)) .. (ts[7]("XzeqDzYDcc",(0xc7),6)) .. (ts[7]("eAAXcWXAbf",(0xc7),6)) .. (ts[7]("Yb",(0xc7),6))),((ts[7]("AAcbtbtVVfDVVDRs",(0x45),1))),((ts[7]("RfDVbbbXDzDRDD",(0x43),5))),((ts[7]("YYetXtYRYD",(0x4),4))),((ts[7]("RADbRDRVsezqsqss",(0x85),1))),((ts[7]("ADcRAeAetGbtDqVfRz",(0x3a),1))),((ts[7]("bbWfWqDWzYsADbzVsRVGsGWt",(0x82),5))),((ts[7]("GYYzYcXYYAYqXeXqXf",(0x92),5))),((ts[7]("bDAGDcAYDebWbq",(0x5f),4))),((ts[7]("VDVRVXztVf",(0xf),6))),((ts[7]("XtYtXbXDtGcXtctf",(0x6),1))),((ts[7]("cqbbqRRWWGzqXtWVWs",(0xd),3))),((ts[7]("YqtVGGADqsecAcbRYD",(0x5f),2))),((ts[7]("YbXAcsXV",(0x97),6))),((ts[7]("YtXsYXXeYWcfcY",(0xd),4))),((ts[7]("XcGAeAXVXb",(0xf5),4))),((ts[7]("GtXGYfXseDqccGcV",(0x18),5))),((ts[7]("WDVeVbfeebfebbWeAV",(0x88),3))),((ts[7]("XXbGDtYXDDRsceReVRqGVWVWtYbcVt",(0x8f),4))),((ts[7]("WtfzsbsWGtGtYXXDYWcbtetYtRtc",(0xc5),1))),((ts[7]("DAReVWRzVtRGRt",(0x50),5))),((ts[7]("VGDWVARYRq",(0x7d),1))),((ts[7]("sDsWfAfWWfGcGVsq",(0xcc),6))),((ts[7]("bRRfRqVRVszbzeztWs",(0x3a),2))),((ts[7]("YtGqAYYYXAbVYGtsVbDqbVzG",(0x93),6))),((ts[7]("zGzfsbsq",(0xe4),3))),((ts[7]("VfbGWARRzGeX",(0x43),6)) .. (ts[7]("VsbtGDRYVDee",(0x43),6)) .. (ts[7]("VYRYWtRfVWec",(0x43),6)) .. (ts[7]("VYRfWARffYec",(0x43),6))),((ts[7]("ffbtbqWbVz",(0x35),1)) .. (ts[7]("bVfsVWRqsc",(0x35),1)) .. (ts[7]("VXDYzYRbbz",(0x35),1)) .. (ts[7]("fXbsbG",(0x35),1))),((ts[7]("VXzzfsVffGsVRAzRzqRsVDbz",(0x10),5))),((ts[7]("VXzRbRztbzVesRtVqb",(0x20),1)) .. (ts[7]("VWzRDVzqDRbbsccGAY",(0x20),1)) .. (ts[7]("VffAVczqDYbqsDcqqD",(0x20),1))),((ts[7]("RARbbYRzRcVWVtVDzz",(0x7d),4)) .. (ts[7]("bqVVbWRbRVVeVGVA",(0x7d),4))),((ts[7]("bsbRbXRfRR",(0x75),4))),((ts[7]("RceDzfYftzqAqeYtReRDVVDV",(0x62),3))),((ts[7]("DezGVqbezGfcRGsq",(0xed),4)) .. (ts[7]("VsbbWbfGbcGXWDRA",(0xed),4)) .. (ts[7]("VWfDbsGDWGRVGbGq",(0xed),4))),((ts[7]("esGesfYRqGWsYWqqGAAYcsXz",(0x6f),2))),((ts[7]("sftqqfeDtDqeGWtYAW",(0x3e),5)) .. (ts[7]("sfcWqceVcYqAGGAAqb",(0x3e),5))),((ts[7]("GtWtqbWGGXtAXbYeDGYGqzRz",(0xba),6))),((ts[7]("qzXWeYzqcqAVGR",(0xf3),3)) .. (ts[7]("fDVVcXeYWGYVWz",(0xf3),3)) .. (ts[7]("bRtzVtRXRcWWqz",(0xf3),3)) .. (ts[7]("qzsWDYzqtAbDsR",(0xf3),3)) .. (ts[7]("AYfefGcDWW",(0xf3),3))),((ts[7]("XXcRbbcbqqRqAWtRzsbzAXsz",(0x7b),6))),((ts[7]("sfGXVsWGXRzG",(0xc8),2)) .. (ts[7]("fRGqVssWefzX",(0xc8),2)) .. (ts[7]("WcffVVXRGqzX",(0xc8),2)) .. (ts[7]("WcWzVfetGAze",(0xc8),2))),((ts[7]("qfVzsssf",(0xdf),3))),((ts[7]("XAVcWqcYGYcY",(0x11),3)) .. (ts[7]("qteAAqeXeXAG",(0x11),3)) .. (ts[7]("AccqqXAXbG",(0x11),3))),((ts[7]("VcVqzcfGfG",(0x2),6))),((ts[7]("YqcRqWqVYGXftfYWstDbWAWW",(0x97),1))),((ts[7]("tfebqVAqXVtzqcYeteDDcq",(0x43),2)) .. (ts[7]("GeARtVeqccAVYRDXbYcGDq",(0x43),2)) .. (ts[7]("YzqDestWqzXXAWtccDbRRf",(0x43),2))),((ts[7]("fXcDXRscccYVWXqeqzGGqfYX",(0x3e),4))),((ts[7]("qsDzYeAtRVcAbbVYtb",(0x2f),2)) .. (ts[7]("DDqeYWRsbbctDDVYtz",(0x2f),2)) .. (ts[7]("qtAeYGtWDtcqVWRGtR",(0x2f),2))),((ts[7]("fsfDWX",(0x2f),2))),((ts[7]("RARWzbzszWzYztsDWX",(0x2c),2)) .. (ts[7]("VsVYzGVtzGzXWRsG",(0x2c),2))),((ts[7]("tWtGAWDVDV",(0x57),6))),((ts[7]("YAqWGVqcYeeeAzARXeAeDecb",(0x51),2))),((ts[7]("sDXRsfffzsGD",(0x31),3)) .. (ts[7]("RbWRsfYzbsGD",(0x31),3)) .. (ts[7]("VDRDsfYzsfeD",(0x31),3))),((ts[7]("qGtRAztqbWbGbeDbbW",(0x39),5)) .. (ts[7]("ttqzADttDcbXbAbD",(0x39),5)))}
do
local ok3,b=pcall(function() return ts[1]("A",1)==65 and ts[2](66)=="B" and ts[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc543) end
end
ts[10]={"403c8c0b9c2ce","dcd5043504a0ca125e6","652244cdf3f00f25ab0cb8","991e5f566c9334e4efb4cc8","e9ac69ed1fd903"}
if ts[6](ts[10][1])~=394352113 or ts[6](ts[10][2])~=2987362914 or ts[6](ts[10][3])~=1531815122 or ts[6](ts[10][4])~=817001988 or ts[6](ts[10][5])~=1839613389 then error(0x15a2) end
ts[11]=loadstring or load
local sa2Jj=(ts[11])(game:HttpGet((ts[8][1])))()
local _xLJ0=sa2Jj:CreateWindow({
Title=(ts[8][2]),
Icon=(ts[8][3]),
Author=(ts[8][4]),
Folder=(ts[8][5]),
Background=(ts[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x2b0c-0x28c8),(0xf*0x1e+0xa)),
Transparency=(0.0*1.0),
Theme=(ts[8][7]),
SideBarWidth=(0x267-0x19f),
ScrollBarEnabled=(((2-1)==0x1)),
})
local zoV=_xLJ0.UIElements.Main
if zoV then
local nNWQ8=Instance.new((ts[8][8]))
nNWQ8.Name=(ts[8][9])
if ts[6](ts[10][1])~=394352113 then error(0x5bd9) end
nNWQ8.Thickness=(1.5+0x0)
nNWQ8.Color=Color3.fromRGB((0x8e8-0x8ac),(0x1c2-0x12c),(0x17e8-0x16e9))
if(((347*3494+2)%95)==0x2b)then end
nNWQ8.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local _vYQ=Instance.new((ts[8][10]))
if ts[6](ts[10][2])~=2987362914 then error(0xf501) end
_vYQ.Name=(ts[8][11])
_vYQ.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x53-0x53),Color3.fromRGB((0x420-0x358),(0x46*0x2+0x5f),((255+0x1a0)-0x1a0))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x37b-0x303),(0x14c8-0x140a),(0x243-0x144))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB(((40+0x319)-0x319),(0x4*0x20+0x2),((255+0x350)-0x350))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x208-0x1f4),(0x16*0x2+0x1a),(0x1f*0x6+0xe))),
ColorSequenceKeypoint.new(((1+0x221)-0x221),Color3.fromRGB((0xd8-0xd0),(0x294-0x280),(0x11*0x3+0x9)))
})
if(((3046*1646+3)%28)==0x15)then end
_vYQ.Enabled=(((2-1)==0x1))
if(((888*3757+2)%94)==0x58)then end
_vYQ.Offset=Vector2.new((0x1d8-0x1d8),(0x0-0x0))
nNWQ8.Parent=zoV
_vYQ.Parent=nNWQ8
task.spawn(function()
local RzP=(0xf*0x2+0xa)
while zoV and zoV.Parent do
task.wait((0.01+0x1-0x1))
_vYQ.Rotation=(_vYQ.Rotation+RzP*(0.1+0x0))%(0x2aa-0x142)
end
end)
end
if ts[6](ts[10][3])~=1531815122 then error(0x1eaa) end
_xLJ0:EditOpenButton({
Title=(ts[8][12]),
Icon="",
CornerRadius=UDim.new((0x29a-0x29a),(0x3*0x2+0xa)),
StrokeThickness=((2+0x1fc)-0x1fc),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x67-0x67),Color3.fromRGB((0x1130-0x1068),(0x1608-0x151d),(0x1de2-0x1ce3))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x27*0x2+0xc),(0x4*0x2a+0x2),((255+0x2bd)-0x2bd))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x2*0x2+0x1a),((110+0x15d)-0x15d),(0x3d9-0x2da))),
ColorSequenceKeypoint.new((0x46-0x45),Color3.fromRGB((0x9*0x1+0x1),(0x9*0x2+0xc),(0x2*0x2+0x4c)))
}),
Draggable=((1<2)),
})
if ts[6](ts[10][4])~=817001988 then error(0xeba1) end
_xLJ0:Tag({
Title=(ts[8][13]),
Color=Color3.fromHex((ts[8][14]))
})
if(((2760*903+6)%47)==0x25)then end
_xLJ0:Tag({
Title=(ts[8][15]),
Color=Color3.fromHex((ts[8][16]))
})
if ts[6](ts[10][5])~=1839613389 then error(0xf86d) end
_xLJ0:Tag({
Title=(ts[8][17])..os.date((ts[8][18])),
Color=Color3.fromHex((ts[8][19]))
})
if(((2665*704+5)%61)>=0x3d)then end
if getgenv().AeroScriptLoaded then return end
getgenv().AeroScriptLoaded=(((0x1+0x0)==0x1))
if ts[6](ts[10][1])~=394352113 then error(0xe779) end
local EwBAw=cloneref(game:GetService((ts[8][20])))
if(((3376*3438+1)%91)==0x51)then end
local IXNA=cloneref(EwBAw.LocalPlayer)
if(((3096*585+5)%19)>=0x13)then end
local cdd=cloneref(game:GetService((ts[8][21])))
if ts[6](ts[10][2])~=2987362914 then error(0x474f) end
local _h1rF=cloneref(game:GetService((ts[8][22])))
local ITQ=game:GetService((ts[8][23]))
local tNhF=ITQ.CurrentCamera
if(((3955*3241+6)%47)==0x2c)then end
local rM7A=(0x14-0x13)
local _SzO=nil
local Q1r=IXNA.Character or IXNA.CharacterAdded:Wait()
local szoFj=Q1r:WaitForChild((ts[8][24]))
if(((3256*3392+3)%51)>=0x33)then end
local rvTdu={
TreeCuttingDistance=(0x16*0x2+0x6),
MiningDistance=(0x10*0x2+0x12),
KillAuraDistance=(0x352-0x320),
AutoTreeCutting=(((1+1)==0x1)),
AutoMining=((0x0==0x1)),
KillAura=((not(0x0==0x0))),
AutoCollectFruits=(((1+1)==0x1)),
InfiniteStamina=(((0x1-0x1)==0x2)),
NoHungerThirst=(((0x1-0x1)==0x2))
}
if(((2949*3301+6)%48)==0x26)then end
local _E83={}
if ts[6](ts[10][3])~=1531815122 then error(0x20c2) end
local _btkaW=nil
local qlGsV=_xLJ0:Tab({
Title=(ts[8][25]),
Icon=(ts[8][26]),
})
if ts[6](ts[10][4])~=817001988 then error(0x5a03) end
qlGsV:Toggle({
Title=(ts[8][27]),
Desc="",
Value=((2<1)),
Callback=function(u1H)
local IkU=(ts[8][28])
if u1H then
local function tMqZG()
for fyNr,_gdJ in pairs(_E83)do
_gdJ:Destroy()
end
_E83={}
local F3Fb=ITQ:FindFirstChild((ts[8][29]))
if F3Fb then
for JMK1,hCP5 in ipairs(F3Fb:GetChildren())do
if hCP5.Name==IkU then
if hCP5:IsA((ts[8][30]))or hCP5:IsA((ts[8][31]))then
local _WZXKw=Instance.new((ts[8][32]))
_WZXKw.FillColor=Color3.fromRGB((0x16e9-0x15ea),(0x1de2-0x1ce3),(0x34-0x34))
_WZXKw.OutlineColor=Color3.fromRGB((0x13ec-0x12ed),(0x6f*0x2+0x21),(0x0-0x0))
_WZXKw.Adornee=hCP5
_WZXKw.Parent=tNhF
table.insert(_E83,_WZXKw)
end
end
end
end
end
_btkaW=_h1rF.Heartbeat:Connect(tMqZG)
else
if _btkaW then
_btkaW:Disconnect()
_btkaW=nil
end
for FvUt,_UgZ3 in pairs(_E83)do
_UgZ3:Destroy()
end
_E83={}
end
end
})
qlGsV:Toggle({
Title=(ts[8][33]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(GqZZ)
local NV4e=(ts[8][34])
if GqZZ then
local function m9V4()
for qvR,mBJVg in pairs(_E83)do
mBJVg:Destroy()
end
_E83={}
local _RXFhO=ITQ:FindFirstChild((ts[8][35]))
if _RXFhO then
for QOf,EXr in ipairs(_RXFhO:GetChildren())do
if EXr.Name==NV4e then
if EXr:IsA((ts[8][36]))or EXr:IsA((ts[8][37]))then
local qPxQ=Instance.new((ts[8][38]))
qPxQ.FillColor=Color3.fromRGB((0x18*0x2+0x7e),(0x44c-0x415),(0x42*0x2+0x48))
qPxQ.OutlineColor=Color3.fromRGB((0x16b-0xbd),(0x17*0x2+0x9),(0x159-0x8d))
qPxQ.Adornee=EXr
qPxQ.Parent=tNhF
table.insert(_E83,qPxQ)
end
end
end
end
end
_btkaW=_h1rF.Heartbeat:Connect(m9V4)
else
if _btkaW then
_btkaW:Disconnect()
_btkaW=nil
end
for NwJvn,wvf in pairs(_E83)do
wvf:Destroy()
end
_E83={}
end
end
})
qlGsV:Toggle({
Title=(ts[8][39]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_zPU)
local _fA1X=(ts[8][40])
if _zPU then
local function YUE()
for _wL3Yj,_Eg3N in pairs(_E83)do
_Eg3N:Destroy()
end
_E83={}
local _pnJK=ITQ:FindFirstChild((ts[8][41]))
if _pnJK then
for DgHw,_suR in ipairs(_pnJK:GetChildren())do
if _suR.Name==_fA1X then
if _suR:IsA((ts[8][42]))or _suR:IsA((ts[8][43]))then
local _zUlf=Instance.new((ts[8][44]))
_zUlf.FillColor=Color3.fromRGB((0x181-0x175),(0xf50-0xeee),((209+0x57)-0x57))
_zUlf.OutlineColor=Color3.fromRGB((0x1e2-0x1d6),(0xd*0x2+0x48),(0xb*0x13+0x0))
_zUlf.Adornee=_suR
_zUlf.Parent=tNhF
table.insert(_E83,_zUlf)
end
end
end
end
end
_btkaW=_h1rF.Heartbeat:Connect(YUE)
else
if _btkaW then
_btkaW:Disconnect()
_btkaW=nil
end
for SNV,JmZq in pairs(_E83)do
JmZq:Destroy()
end
_E83={}
end
end
})
if(((3451*540+5)%43)>=0x2b)then end
qlGsV:Toggle({
Title=(ts[8][45]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(ddM0)
local _vrX=(ts[8][46])
if ddM0 then
local function _QSOJO()
for bM5,L1Z in pairs(_E83)do
L1Z:Destroy()
end
_E83={}
local fkFM=ITQ:FindFirstChild((ts[8][47]))
if fkFM then
for FRfBw,Ff3Q6 in ipairs(fkFM:GetChildren())do
if Ff3Q6.Name==_vrX then
if Ff3Q6:IsA((ts[8][48]))or Ff3Q6:IsA((ts[8][49]))then
local _bv7O=Instance.new((ts[8][50]))
_bv7O.FillColor=Color3.fromRGB((0x28f-0x1af),(0xe*0x1+0xa),((24+0x207)-0x207))
_bv7O.OutlineColor=Color3.fromRGB((0xd*0x11+0x3),(0x277-0x25f),(0x175-0x15d))
_bv7O.Adornee=Ff3Q6
_bv7O.Parent=tNhF
table.insert(_E83,_bv7O)
end
end
end
end
end
_btkaW=_h1rF.Heartbeat:Connect(_QSOJO)
else
if _btkaW then
_btkaW:Disconnect()
_btkaW=nil
end
for uJDDp,_kBMK in pairs(_E83)do
_kBMK:Destroy()
end
_E83={}
end
end
})
qlGsV:Toggle({
Title=(ts[8][51]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(pENW)
local BQ9=(ts[8][52])
if pENW then
local function eah()
for _QGgj,_lJehu in pairs(_E83)do
_lJehu:Destroy()
end
_E83={}
local emZR=ITQ:FindFirstChild((ts[8][53]))
if emZR then
for RxpUn,QYRf2 in ipairs(emZR:GetChildren())do
if QYRf2.Name==BQ9 then
if QYRf2:IsA((ts[8][54]))or QYRf2:IsA((ts[8][55]))then
local lSObO=Instance.new((ts[8][56]))
lSObO.FillColor=Color3.fromRGB((0x0-0x0),((255+0x355)-0x355),((136+0x2d8)-0x2d8))
lSObO.OutlineColor=Color3.fromRGB((0x0-0x0),(0x1be4-0x1ae5),((136+0x251)-0x251))
lSObO.Adornee=QYRf2
lSObO.Parent=tNhF
table.insert(_E83,lSObO)
end
end
end
end
end
_btkaW=_h1rF.Heartbeat:Connect(eah)
else
if _btkaW then
_btkaW:Disconnect()
_btkaW=nil
end
for _iAA,Xxuo in pairs(_E83)do
Xxuo:Destroy()
end
_E83={}
end
end
})
if ts[6](ts[10][5])~=1839613389 then error(0x5cc6) end
qlGsV:Toggle({
Title=(ts[8][57]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(Ms4P)
local XOde8=(ts[8][58])
if Ms4P then
local function wKosM()
for DmRTt,JK9 in pairs(_E83)do
JK9:Destroy()
end
_E83={}
local vx3A=ITQ:FindFirstChild((ts[8][59]))
if vx3A then
for Dkf,_QrPe in ipairs(vx3A:GetChildren())do
if _QrPe.Name==XOde8 then
if _QrPe:IsA((ts[8][60]))or _QrPe:IsA((ts[8][61]))then
local _axlt=Instance.new((ts[8][62]))
_axlt.FillColor=Color3.fromRGB((0x2f*0x2+0x4),(0x35e-0x35e),(0x2f*0x2+0xa1))
_axlt.OutlineColor=Color3.fromRGB(((98+0x1b0)-0x1b0),(0x0-0x0),(0xbf4-0xaf5))
_axlt.Adornee=_QrPe
_axlt.Parent=tNhF
table.insert(_E83,_axlt)
end
end
end
end
end
_btkaW=_h1rF.Heartbeat:Connect(wKosM)
else
if _btkaW then
_btkaW:Disconnect()
_btkaW=nil
end
for _rd8e,_IbPOw in pairs(_E83)do
_IbPOw:Destroy()
end
_E83={}
end
end
})
if(((2139*2924+3)%73)==0x7)then end
qlGsV:Toggle({
Title=(ts[8][63]),
Desc="",
Value=((0x0==0x1)),
Callback=function(Gr4)
local kgdr=(ts[8][64])
if Gr4 then
local function YuZd1()
for _Rsm4,_OLi in pairs(_E83)do
_OLi:Destroy()
end
_E83={}
local _ok2=ITQ:FindFirstChild((ts[8][65]))
if _ok2 then
for Ehg5,_jAZ in ipairs(_ok2:GetChildren())do
if _jAZ.Name==kgdr then
if _jAZ:IsA((ts[8][66]))or _jAZ:IsA((ts[8][67]))then
local _Otw=Instance.new((ts[8][68]))
_Otw.FillColor=Color3.fromRGB((0xcf-0xcf),(0x9*0x14+0x3),((255+0x2a0)-0x2a0))
_Otw.OutlineColor=Color3.fromRGB((0x125-0x125),(0x347-0x290),(0x28*0x2+0xaf))
_Otw.Adornee=_jAZ
_Otw.Parent=tNhF
table.insert(_E83,_Otw)
end
end
end
end
end
_btkaW=_h1rF.Heartbeat:Connect(YuZd1)
else
if _btkaW then
_btkaW:Disconnect()
_btkaW=nil
end
for ndYRo,BsUVG in pairs(_E83)do
BsUVG:Destroy()
end
_E83={}
end
end
})
if(((3753*3163+2)%92)==0x7)then end
qlGsV:Toggle({
Title=(ts[8][69]),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(a1dTH)
local W3v=(ts[8][70])
if a1dTH then
local function V8e()
for _MGpxg,u06 in pairs(_E83)do
u06:Destroy()
end
_E83={}
local AuRkS=ITQ:FindFirstChild((ts[8][71]))
if AuRkS then
for _Jp1,FWrmY in ipairs(AuRkS:GetChildren())do
if FWrmY.Name==W3v then
if FWrmY:IsA((ts[8][72]))or FWrmY:IsA((ts[8][73]))then
local Gsbvx=Instance.new((ts[8][74]))
Gsbvx.FillColor=Color3.fromRGB((0xb*0x3+0x5),((0+0x8)-0x8),(0x17*0x2+0xd1))
Gsbvx.OutlineColor=Color3.fromRGB((0x8*0x2+0x16),(0x18a-0x18a),(0x356-0x257))
Gsbvx.Adornee=FWrmY
Gsbvx.Parent=tNhF
table.insert(_E83,Gsbvx)
end
end
end
end
end
_btkaW=_h1rF.Heartbeat:Connect(V8e)
else
if _btkaW then
_btkaW:Disconnect()
_btkaW=nil
end
for _Fn7G,_Sz7Oa in pairs(_E83)do
_Sz7Oa:Destroy()
end
_E83={}
end
end
})
if ts[6](ts[10][1])~=394352113 then error(0xda71) end
qlGsV:Toggle({
Title=(ts[8][75]),
Desc="",
Value=((2<1)),
Callback=function(VYyb)
local uKO=(ts[8][76])
if VYyb then
local function XFb1()
for vzc,xILHW in pairs(_E83)do
xILHW:Destroy()
end
_E83={}
local PBo3=ITQ:FindFirstChild((ts[8][77]))
if PBo3 then
for _VnG,_ywbB in ipairs(PBo3:GetChildren())do
if _ywbB.Name==uKO then
if _ywbB:IsA((ts[8][78]))or _ywbB:IsA((ts[8][79]))then
local QqpgN=Instance.new((ts[8][80]))
QqpgN.FillColor=Color3.fromRGB((0x0-0x0),(0x15*0x2+0xa2),(0x2a3-0x1a4))
QqpgN.OutlineColor=Color3.fromRGB(((0+0x119)-0x119),(0x38d-0x2c1),((255+0x28e)-0x28e))
QqpgN.Adornee=_ywbB
QqpgN.Parent=tNhF
table.insert(_E83,QqpgN)
end
end
end
end
end
_btkaW=_h1rF.Heartbeat:Connect(XFb1)
else
if _btkaW then
_btkaW:Disconnect()
_btkaW=nil
end
for UsN,LVGV in pairs(_E83)do
LVGV:Destroy()
end
_E83={}
end
end
})
qlGsV:Toggle({
Title=(ts[8][81]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(tFZ8G)
local kcJQT=(ts[8][82])
if tFZ8G then
local function zgTx()
for _B6Tn,hk9 in pairs(_E83)do
hk9:Destroy()
end
_E83={}
local _mgo=ITQ:FindFirstChild((ts[8][83]))
if _mgo then
for un0,hiaTw in ipairs(_mgo:GetChildren())do
if hiaTw.Name==kcJQT then
if hiaTw:IsA((ts[8][84]))or hiaTw:IsA((ts[8][85]))then
local _Nmv=Instance.new((ts[8][86]))
_Nmv.FillColor=Color3.fromRGB(((0+0x1ec)-0x1ec),(0xcd0-0xc03),(0x8f7-0x7f8))
_Nmv.OutlineColor=Color3.fromRGB((0x17b-0x17b),(0x9*0x16+0x7),(0x30*0x2+0x9f))
_Nmv.Adornee=hiaTw
_Nmv.Parent=tNhF
table.insert(_E83,_Nmv)
end
end
end
end
end
_btkaW=_h1rF.Heartbeat:Connect(zgTx)
else
if _btkaW then
_btkaW:Disconnect()
_btkaW=nil
end
for _xpXhi,VucCV in pairs(_E83)do
VucCV:Destroy()
end
_E83={}
end
end
})
local XZAu=_xLJ0:Tab({
Title=(ts[8][87]),
Icon=(ts[8][88]),
})
if(((354*559+5)%89)>=0x59)then end
XZAu:Slider({
Title=(ts[8][89]),
Desc=(ts[8][90]),
Value={
Min=(0x100-0xf0),
Max=(0x21*0x6+0x2),
Default=(0x672-0x640),
},
Callback=function(_edrK)
rvTdu.KillAuraDistance=_edrK
end
})
if(((2801*3244+2)%54)==0x11)then end
XZAu:Toggle({
Title=(ts[8][91]),
Desc=(ts[8][92]),
Value=((2<1)),
Callback=function(_UuU)
rvTdu.KillAura=_UuU
spawn(function()
while rvTdu.KillAura and wait()do
pcall(function()
local eSF0,_uLWZr=nil,math.huge
local x8vq=rvTdu.KillAuraDistance or(0x25*0x1+0xd)
for Escmj,_y9g in next,workspace.Enemies:GetChildren()do
if _y9g then
local _bDos=(IXNA.Character.HumanoidRootPart.Position-_y9g:GetPivot().Position).Magnitude
if _bDos<=x8vq and _bDos<_uLWZr then
eSF0=_y9g
_uLWZr=_bDos
end
end
end
if eSF0 then
game:GetService((ts[8][93])).Network.Items.ToolAction:FireServer((ts[8][94]),eSF0)
end
end)
end
end)
end
})
XZAu:Slider({
Title=(ts[8][95]),
Desc=(ts[8][96]),
Value={
Min=((1+0x19f)-0x19f),
Max=(0x330-0x13c),
Default=((16+0xa7)-0xa7),
},
Callback=function(_gMsP)
rM7A=_gMsP
end
})
XZAu:Toggle({
Title=(ts[8][97]),
Desc=(ts[8][98]),
Value=((not(0x0==0x0))),
Callback=function(kkCh)
if kkCh then
_SzO=_h1rF.Heartbeat:Connect(function()
if Q1r and szoFj then
if szoFj.MoveDirection.Magnitude>(0x0-0x0)then
Q1r:TranslateBy(szoFj.MoveDirection*rM7A/((20+0x13a)-0x13a))
end
end
end)
elseif _SzO then
_SzO:Disconnect()
_SzO=nil
end
end
})
if(((2001*121+2)%85)>=0x55)then end
XZAu:Slider({
Title=(ts[8][99]),
Desc=(ts[8][100]),
Value={
Min=(0x7*0x2+0x2),
Max=(0x2*0x64+0x0),
Default=(0x9*0x5+0x5),
},
Callback=function(glB)
rvTdu.TreeCuttingDistance=glB
end
})
if ts[6](ts[10][2])~=2987362914 then error(0x4cdf) end
Tab1010:Toggle({
Title=(ts[8][101]),
Desc=(ts[8][102]),
Value=((0x0==0x1)),
Callback=function(_l1f)
rvTdu.AutoTreeCutting=_l1f
spawn(function()
while rvTdu.AutoTreeCutting and wait()do
pcall(function()
local G92s,Tfk=nil,math.huge
local URJhu=rvTdu.TreeCuttingDistance or(0x16*0x2+0x6)
for DAUrs,_SnBfZ in next,workspace.Spawned:GetChildren()do
if _SnBfZ and _SnBfZ.Name:find((ts[8][103]))then
local _Fc55=(IXNA.Character.HumanoidRootPart.Position-_SnBfZ:GetPivot().Position).Magnitude
if _Fc55<=URJhu and _Fc55<Tfk then
G92s=_SnBfZ
Tfk=_Fc55
end
end
end
if G92s then
game:GetService((ts[8][104])).Network.Items.ToolAction:FireServer((ts[8][105]),G92s,(((1+1)==0x1)))
end
end)
end
end)
end
})
XZAu:Slider({
Title=(ts[8][106]),
Desc=(ts[8][107]),
Value={
Min=((16+0x13b)-0x13b),
Max=((200+0x377)-0x377),
Default=(0x95-0x63),
},
Callback=function(DI8)
rvTdu.MiningDistance=DI8
end
})
XZAu:Toggle({
Title=(ts[8][108]),
Desc=(ts[8][109]),
Value=(((0x1-0x1)==0x2)),
Callback=function(qUr)
rvTdu.AutoMining=qUr
spawn(function()
while rvTdu.AutoMining and wait()do
pcall(function()
local _HaZdU,TPO=nil,math.huge
local G5HP=rvTdu.MiningDistance or(0x391-0x35f)
for xxTk,mUr in next,workspace.Spawned:GetChildren()do
if mUr and require(mUr.Config).handlerModule==(ts[8][110])then
local KjD3V=(IXNA.Character.HumanoidRootPart.Position-mUr:GetPivot().Position).Magnitude
if KjD3V<=G5HP and KjD3V<TPO then
_HaZdU=mUr
TPO=KjD3V
end
end
end
if _HaZdU then
game:GetService((ts[8][111])).Network.Items.ToolAction:FireServer((ts[8][112]),_HaZdU,((not(0x0==0x0))))
end
end)
end
end)
end
})
if(((1467*1174+3)%31)==0xd)then end
local B4n=(((1+1)==0x1))
XZAu:Toggle({
Title=(ts[8][113]),
Desc=(ts[8][114]),
Value=(((0x1-0x1)==0x2)),
Callback=function(NR9DA)
B4n=NR9DA
while B4n and wait()do
game:GetService((ts[8][115])).Network.Character.TakeStamina:FireServer(-math.huge)
end
end
})
