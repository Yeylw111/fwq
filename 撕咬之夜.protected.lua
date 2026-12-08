--[[ This file is protected by ylw ]]
local uuv={}
uuv[1],uuv[2],uuv[3]=string.byte,string.char,table.concat
uuv[4]=(function()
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
uuv[6]=function(s)
local h=0
for i=1,#s do h=(h*131+uuv[1](s,i))%0x100000000 end
return h%0x100000000
end
uuv[5]={}
do local t="DAeGfRqcVzsWYbXt" for i=1,#t do uuv[5][uuv[1](t,i)]=i-1 end end
uuv[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=uuv[2](uuv[4](uuv[5][uuv[1](s,i*2-1)]*16+uuv[5][uuv[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=uuv[2]((uuv[5][uuv[1](s,i*2-1)]*16+uuv[5][uuv[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=uuv[4](uuv[5][uuv[1](s,i*2-1)]*16+uuv[5][uuv[1](s,i*2)],(k*j)%256) o[j]=uuv[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=uuv[2]((uuv[5][uuv[1](s,i*2-1)]*16+uuv[5][uuv[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=uuv[2](uuv[4](uuv[5][uuv[1](s,i*2-1)]*16+uuv[5][uuv[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=uuv[5][uuv[1](s,i*2-1)]*16+uuv[5][uuv[1](s,i*2)] o[j]=uuv[2]((255-((e-(k+j*9)%256))%256)) end
end
return uuv[3](o)
end
uuv[8]={((uuv[7]("zzsDzWzezDRefeGbcWqRcqeVRYRzRtfXRqGXfYfRGeGseqebeceVAfAVAzYXtXDRtXWWXD",(0xca),4)) .. (uuv[7]("zqsRzGzzfXfzffGbGqGGcARtRWqGAsfXfqGbGWfRtYGRefececXGAYDWDXDXYzDsDzDD",(0xca),4))),((uuv[7]("RfDAefbXbYVsss",(0x6e),3))),((uuv[7]("AcDGDsDR",(0x89),2))),((uuv[7]("GWeYAtefRGff",(0x62),3))),((uuv[7]("AAAGYcqebRbfDR",(0xc1),3))),((uuv[7]("szWDWGWsWXXstYtzWXWRsWVszDVsYRVbzX",(0xdf),5)) .. (uuv[7]("sYXWzXstWfWYsfXcXVXbtDVVVYVzVfYAVG",(0xdf),5)) .. (uuv[7]("sDWGXVWVsVWqsDtzWAWzWXVqzqYcVqVtzV",(0xdf),5)) .. (uuv[7]("stXWsXscsYWcWqVzWbWGsVVYVzVcVsVssX",(0xdf),5)) .. (uuv[7]("tDtGtXtYtbXRXsXXXbXzXYbDbYYqzWVDzq",(0xdf),5))),((uuv[7]("RRctRzRG",(0x4),1))),((uuv[7]("qcRVfWGtGffYfbGV",(0x85),6))),((uuv[7]("GbXXtDXbbVtsXGtWtYtt",(0x3e),5))),((uuv[7]("qtDXAGAGDtAtXAtDYYbW",(0x2d),1))),((uuv[7]("zbVXzDVbsYzYzDzDzXztzGcf",(0xee),5))),((uuv[7]("VtsGsezsftVGVs",(0xb8),4))),((uuv[7]("GbRscXDY",(0x6c),5)) .. (uuv[7]("qWcYDffD",(0x6c),5)) .. (uuv[7]("cYGWftRe",(0x6c),5)) .. (uuv[7]("GbqqRzDG",(0x6c),5)) .. (uuv[7]("RRcc",(0x6c),5))),((uuv[7]("ffesGeAVeDDqeD",(0x3b),6))),((uuv[7]("GVczqbXDVDWGYVVDYbWqYftA",(0xd1),1))),((uuv[7]("DRcRDqDWAYRcff",(0x19),1))),((uuv[7]("qccsXbYzAfbsWftYzYzAXqVbWDbA",(0xe5),2))),((uuv[7]("DsGzDVtWGXtzXYeq",(0x16),4))),((uuv[7]("bRGWecRXqtceDq",(0xe9),1))),((uuv[7]("GttYqVWRzGAAXbGV",(0x6d),3)) .. (uuv[7]("GXYbAVfqzGAAXtes",(0x6d),3))),((uuv[7]("GWRzfbebGsfefAetefeA",(0x12),4))),((uuv[7]("fWttqeDctsVXsA",(0xa4),3))),((uuv[7]("RzcAcYcqRRfbfzfb",(0x89),5))),((uuv[7]("sGRXYbfztqVeVDXYtV",(0x8d),3))),((uuv[7]("DGqDteRfAVqYebsbtqzecRWD",(0xde),3))),((uuv[7]("sDzcztzzsRqbqWqbRffecVcsczcG",(0xf8),5))),((uuv[7]("AsAGAWeG",(0x6b),6))),((uuv[7]("bXqsGqVezYqzWqYezXDzsqReqXVz",(0xbc),3))),((uuv[7]("AXWRtVzfYeGtsAWzVettDqDz",(0x77),3))),((uuv[7]("fzGsGGAA",(0x2f),1))),((uuv[7]("qcsAGVReVY",(0x9d),2)) .. (uuv[7]("sRfcqsVteb",(0x9d),2)) .. (uuv[7]("RVqqzcqGRb",(0x9d),2)) .. (uuv[7]("GceWVY",(0x9d),2))),((uuv[7]("bWWeWb",(0xb1),1))),((uuv[7]("zRqRqfzGGtDsRszWeDcfWeXqXXzbYY",(0xa2),3))),((uuv[7]("XRYtbqYYYbYe",(0x48),2))),((uuv[7]("GVRAcbDDqzfW",(0xed),5))),((uuv[7]("ReRtVGGqADce",(0x82),2)) .. (uuv[7]("RAqDVeYYYeWA",(0x82),2)) .. (uuv[7]("YcAYAqqX",(0x82),2))),((uuv[7]("RbfeVXftezcc",(0x8b),2))),((uuv[7]("YYqYcYYDRqVW",(0x14),4))),((uuv[7]("WXXeXAVAtcYRVsbzYYzGbWXR",(0xac),5))),((uuv[7]("cWRbfYecARezGzGs",(0x9b),5))),((uuv[7]("AYfGRfXfVVWtXtWeWAtbzczW",(0xfb),5))),((uuv[7]("VYAsRsGRDf",(0xe0),6)) .. (uuv[7]("eVRGceDYqc",(0xe0),6)) .. (uuv[7]("qGqsAARfez",(0xe0),6)) .. (uuv[7]("cAAYRbGzDf",(0xe0),6)) .. (uuv[7]("Rq",(0xe0),6))),((uuv[7]("GbfGzDAq",(0xc2),3))),((uuv[7]("DRGfzfqebfcfbfzf",(0xe0),3))),((uuv[7]("cYsqztVYqfVYzDcVVA",(0xc5),4))),((uuv[7]("RXqzfARVeGGbeRGzActAXf",(0x1),1))),((uuv[7]("qzeqDcRbfAft",(0x80),1)) .. (uuv[7]("qVAeAcRAfXRt",(0x80),1)) .. (uuv[7]("qsDXAeReRbcf",(0x80),1))),((uuv[7]("DeAGDRDW",(0x26),5))),((uuv[7]("qbetbsXGXDRGfXRz",(0x2d),3))),((uuv[7]("sGzWzRVczAcccWqzqzcX",(0xbd),6))),((uuv[7]("sAWXWDstzXsssYcXVszqzG",(0xaa),4))),((uuv[7]("DctAszttYVeDGDzDsWYsscAeqGVbqb",(0x23),3))),((uuv[7]("RXcVVqVAqbcRcc",(0xdf),4))),((uuv[7]("WtXWbbzseXAs",(0x4b),1))),((uuv[7]("XfYtzYYtXzVD",(0x5d),6))),((uuv[7]("DYcAftDcqsfs",(0xf1),5))),((uuv[7]("DtsAsWttWzzG",(0xd5),4))),((uuv[7]("WDWGsWsDzfVtVccYzf",(0xd4),6))),((uuv[7]("bAtRtVYsYzYAYYYqYR",(0x4b),5))),((uuv[7]("VcGDAtqGzzYecXbRtz",(0xa7),3))),((uuv[7]("WVqsfVszfcff",(0x29),4))),((uuv[7]("ffAtqeesDefXtAXVGc",(0x4b),2))),((uuv[7]("VRVcYYcWVtWfceRWsfRAqYVs",(0x9f),2))),((uuv[7]("bRbbVesfWXqWzcseRD",(0x2d),6))),((uuv[7]("cGGezDfDefcVAADRqqDtAbfXAsAfGz",(0x4d),2))),((uuv[7]("tVAAGGDVzYseRVVYDR",(0x7b),3))),((uuv[7]("RbfbeV",(0xda),2))),((uuv[7]("tfzRsRXVzAzb",(0xed),4))),((uuv[7]("GVGfRq",(0x92),6))),((uuv[7]("fDqzqccVqXcWcWcbqz",(0x80),5))),((uuv[7]("XDYXAsstsRDcWtzsXXsYVebY",(0xed),2))),((uuv[7]("szYztAVbttesqzGYARRDftcAtbYe",(0x34),1)) .. (uuv[7]("scYqYGVbbqezqceqDeRecVqbtf",(0x34),1))),((uuv[7]("zDqAfqVAReeR",(0x4f),4))),((uuv[7]("WcbVtWWfYGXqVbzWbf",(0xe6),2))),((uuv[7]("cRAtGtfXAXGAfVAfDXRYDAAseRcXRR",(0x4d),5))),((uuv[7]("ebXqVWcfXzffbzYGAARttcesbGsVqc",(0xe9),3))),((uuv[7]("fzGRfeGGqz",(0xa2),1)) .. (uuv[7]("DcRfcGqfDs",(0xa2),1)) .. (uuv[7]("eXDGeYcVqs",(0xa2),1)) .. (uuv[7]("fsGzqAGGqt",(0xa2),1)) .. (uuv[7]("AR",(0xa2),1))),((uuv[7]("qVqqqRRbfzfXftAW",(0xcc),2)) .. (uuv[7]("cVqtRcGtRYRDfzeR",(0xcc),2))),((uuv[7]("eeRRXcGWeeYVXbteWDbWXYze",(0x73),6))),((uuv[7]("fseVAqeYRY",(0x95),1)) .. (uuv[7]("DsfzAefeGX",(0x95),1)) .. (uuv[7]("DGetRfcGqf",(0x95),1)) .. (uuv[7]("fWeXDG",(0x95),1))),((uuv[7]("zXfsVGVDGD",(0xe),6)) .. (uuv[7]("RfWAVWGzVW",(0xe),6)) .. (uuv[7]("WfVsfDzfVb",(0xe),6)) .. (uuv[7]("zqcVeX",(0xe),6))),((uuv[7]("bXAGVfWzRsXtcAzc",(0x13),3))),((uuv[7]("tfXtAAYGYDtYYWzDXcWqVVbG",(0xe6),2))),((uuv[7]("tYAqfftttRetqGWfsfzDzWVzqA",(0x12),2))),((uuv[7]("bXDbtGYR",(0xa1),6)) .. (uuv[7]("GDbRtzAR",(0xa1),6)) .. (uuv[7]("DzGfYbXX",(0xa1),6)) .. (uuv[7]("btGVeqYA",(0xa1),6)) .. (uuv[7]("tXDX",(0xa1),6))),((uuv[7]("VVGsAVczAcAfqVGWAsRXtDXY",(0x59),4))),((uuv[7]("fYAqXfAtDtYVAXtYsbbYXqzA",(0x70),6))),((uuv[7]("ebbXWbeDteWtADWeYVttYGYq",(0xb4),4))),((uuv[7]("fAGVfqeWcRceAeVYsqtzVcVD",(0x9a),1))),((uuv[7]("YGGDResfzVbYYbtbWqqeRRsD",(0xce),3))),((uuv[7]("bRcqqYYRVzcDWVRscDscqWqXzVGXGq",(0xc),4))),((uuv[7]("YRzqqqWGfXqzsfqVfAzqfDRsVqeYef",(0x1e),4))),((uuv[7]("tqsszztzVt",(0x88),5)) .. (uuv[7]("WYtesRWYtq",(0x88),5)) .. (uuv[7]("zGzcttVAzt",(0x88),5)) .. (uuv[7]("tcsYsG",(0x88),5))),((uuv[7]("ecbzXVAVYzXcDVbXYVtWsfYf",(0xb9),4))),((uuv[7]("fVRXXWfWzX",(0xc0),3)) .. (uuv[7]("RXDsYVbXsW",(0xc0),3)) .. (uuv[7]("YVzVeXYsRz",(0xc0),3)) .. (uuv[7]("qzcXbVfzsX",(0xc0),3)) .. (uuv[7]("VsGzAXVV",(0xc0),3))),((uuv[7]("XtbXXVXq",(0x59),4))),((uuv[7]("fefzfqfWGARzRqfs",(0x81),5))),((uuv[7]("WfsYsqzbWt",(0xfb),6))),((uuv[7]("VVffAqtbRVeeVDfYeXVqeGDs",(0x54),3))),((uuv[7]("beXYtzXqYYbVXfXA",(0x6b),4))),((uuv[7]("qzRWfYfffVGGeefq",(0x86),6)) .. (uuv[7]("RzReRsqeGRGAeVGY",(0x86),6))),((uuv[7]("WqsVzzzAzRVDqtzG",(0xd3),6))),((uuv[7]("XVsGszsGzVWXWfWAWG",(0xde),5))),((uuv[7]("WtXcXWWqYsbe",(0x7e),4)) .. (uuv[7]("XAXfbVstYbbG",(0x7e),4)) .. (uuv[7]("XtXqXDbGbcbV",(0x7e),4))),((uuv[7]("bzYcYbVssXWeVbzsqq",(0x8e),1)) .. (uuv[7]("bsYYbsWDsAWAVYzVcc",(0x8e),1))),((uuv[7]("WseWYVbs",(0x9f),3))),((uuv[7]("bccbeYbcYDcbYcfeAsqcVGfW",(0x25),3))),((uuv[7]("bsXsYAbVsVWYVzVz",(0x85),1)) .. (uuv[7]("YDtDYGYbzqWezezz",(0x85),1))),((uuv[7]("AYDXtttctWXqbRtz",(0x39),6)) .. (uuv[7]("DYDRDbARXVXfbWXt",(0x39),6))),((uuv[7]("YVYAWtWssXWq",(0x7e),4))),((uuv[7]("zWsGWfWbWAVbVYVY",(0xe8),5))),((uuv[7]("YRWcsVsDsfVtcXse",(0xe2),6))),((uuv[7]("XWXqXDbRYzXeWDsYsXsAzYVfVfcVzA",(0xd9),6))),((uuv[7]("AeXDcYcbDsbs",(0xfe),3)) .. (uuv[7]("DeWDXYsYGsWV",(0xfe),3)) .. (uuv[7]("WGADsXeYAsbz",(0xfe),3)))}
do
local ok3,b=pcall(function() return uuv[1]("A",1)==65 and uuv[2](66)=="B" and uuv[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xc6ce) end
end
uuv[10]={"18743ba04c59e98a","1b76fd9df4a33e340f8c0b29d","fb409e7276ab04","66e3fc96ef840"}
if uuv[6](uuv[10][1])~=1887372882 or uuv[6](uuv[10][2])~=2391403606 or uuv[6](uuv[10][3])~=470490891 or uuv[6](uuv[10][4])~=1412270499 then error(0x277c) end
uuv[11]=loadstring or load
local T6pe=(uuv[11])(game:HttpGet((uuv[8][1])))()
if uuv[6](uuv[10][1])~=1887372882 then error(0x5cd4) end
local _qLrN=T6pe:CreateWindow({
Title=(uuv[8][2]),
Icon=(uuv[8][3]),
Author=(uuv[8][4]),
Folder=(uuv[8][5]),
Background=(uuv[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset(((580+0x317)-0x317),(0x2b8-0xec)),
Transparency=(0.0+0x1-0x1),
Theme=(uuv[8][7]),
SideBarWidth=(0x3aa-0x2e2),
ScrollBarEnabled=((not(0x1==0x0))),
})
if(((3369*1606+2)%80)==0x35)then end
local d0P=_qLrN.UIElements.Main
if uuv[6](uuv[10][2])~=2391403606 then error(0xff03) end
if d0P then
local _l0NPt=Instance.new((uuv[8][8]))
if(((2494*3339+2)%87)==0x52)then end
_l0NPt.Name=(uuv[8][9])
if uuv[6](uuv[10][3])~=470490891 then error(0xf363) end
_l0NPt.Thickness=(1.5+0x1-0x1)
if(((3595*2907+6)%32)==0x1f)then end
_l0NPt.Color=Color3.fromRGB((0x17*0x2+0xe),(0x16*0x6+0x12),(0x4a*0x2+0x6b))
if(((235*2053+3)%97)==0x41)then end
_l0NPt.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local tEe=Instance.new((uuv[8][10]))
tEe.Name=(uuv[8][11])
tEe.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x1c6)-0x1c6),Color3.fromRGB((0xd48-0xc80),(0x26e-0x183),(0xaf5-0x9f6))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x20*0x3+0x18),(0x318-0x25a),(0x11*0x2+0xdd))),
ColorSequenceKeypoint.new((0.6+0x1-0x1),Color3.fromRGB((0x4*0x2+0x20),(0x3*0x2+0x7c),(0x1fe0-0x1ee1))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x1e0-0x1cc),(0x3d4-0x38e),(0x280-0x1b8))),
ColorSequenceKeypoint.new((0x15-0x14),Color3.fromRGB((0x108-0x100),(0x2*0x2+0x10),(0x190-0x154)))
})
tEe.Enabled=(((2-1)==0x1))
if uuv[6](uuv[10][4])~=1412270499 then error(0xf5d6) end
tEe.Offset=Vector2.new((0xcf-0xcf),((0+0x285)-0x285))
if uuv[6](uuv[10][1])~=1887372882 then error(0x9b03) end
_l0NPt.Parent=d0P
if(((233*1517+6)%88)==0x4d)then end
tEe.Parent=_l0NPt
if(((1007*3291+3)%82)>=0x52)then end
task.spawn(function()
local _YRDwh=(0x2*0x14+0x0)
while d0P and d0P.Parent do
task.wait((0.01+0x0))
tEe.Rotation=(tEe.Rotation+_YRDwh*(0.1+0x1-0x1))%(0x17e-0x16)
end
end)
end
if(((3596*222+1)%23)==0x0)then end
_qLrN:EditOpenButton({
Title=(uuv[8][12]),
Icon="",
CornerRadius=UDim.new((0x15b-0x15b),(0x3*0x2+0xa)),
StrokeThickness=((2+0x49)-0x49),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x35e)-0x35e),Color3.fromRGB((0x708-0x640),(0x12*0xd+0x1),(0x27d8-0x26d9))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x85-0x2b),(0x9f6-0x94c),(0xff0-0xef1))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x1fe-0x1e0),(0x28*0x2+0x1e),(0x6f9-0x5fa))),
ColorSequenceKeypoint.new((0x166-0x165),Color3.fromRGB((0x3c-0x32),(0x6*0x5+0x0),((80+0x67)-0x67)))
}),
Draggable=((0x0==0x0)),
})
_qLrN:Tag({
Title=(uuv[8][13]),
Color=Color3.fromHex((uuv[8][14]))
})
if(((1173*3356+6)%28)==0x4)then end
_qLrN:Tag({
Title=(uuv[8][15]),
Color=Color3.fromHex((uuv[8][16]))
})
if uuv[6](uuv[10][2])~=2391403606 then error(0x2a72) end
_qLrN:Tag({
Title=(uuv[8][17])..os.date((uuv[8][18])),
Color=Color3.fromHex((uuv[8][19]))
})
if uuv[6](uuv[10][3])~=470490891 then error(0xfc01) end
local xKft=game:GetService((uuv[8][20]))
if uuv[6](uuv[10][4])~=1412270499 then error(0xc83a) end
local _C6A=game:GetService((uuv[8][21]))
if uuv[6](uuv[10][1])~=1887372882 then error(0xb01a) end
local _Mtayw=game:GetService((uuv[8][22]))
local nOik=game:GetService((uuv[8][23]))
if(((1690*2484+2)%18)==0x4)then end
local hVi5=game:GetService((uuv[8][24]))
local _ema2=_Mtayw.LocalPlayer
local qmON=hVi5.CurrentCamera
local mNs4J=(0x7*0x2+0x1)
if uuv[6](uuv[10][2])~=2391403606 then error(0x8342) end
local jhKj=((not(0x0==0x0)))
if uuv[6](uuv[10][3])~=470490891 then error(0xac3e) end
local wBWYV=nil
local abCK=(((0x1-0x1)==0x2))
if(((3195*3312+4)%28)==0x17)then end
local _aCJ=((15+0x184)-0x184)
if(((614*1144+3)%81)==0x21)then end
local _cgp=((0x0==0x1))
local _tzC=((not(0x0==0x0)))
if(((3564*2925+2)%84)==0x15)then end
local FDW=nil
local XiD={conn=nil,lastPos=nil,teleported=((0x0==0x1)),debounce=(((1+1)==0x1))}
if uuv[6](uuv[10][4])~=1412270499 then error(0x73a2) end
local sg3=((30+0x75)-0x75)
local gtV=((not(0x0==0x0)))
local _xbP,Enn8
local _Yt02s=(uuv[8][25])
if uuv[6](uuv[10][1])~=1887372882 then error(0x935a) end
local tJq=""
if uuv[6](uuv[10][2])~=2391403606 then error(0xc636) end
local _LIYDr=nil
local JKsdq={}
local vjMa={survivors={},killers={},generators={},fuseboxes={},doors={}}
if uuv[6](uuv[10][3])~=470490891 then error(0xffa3) end
local jrA=(((2-1)==0x1))
if uuv[6](uuv[10][4])~=1412270499 then error(0xb7d0) end
local p1Kn=nil
if uuv[6](uuv[10][1])~=1887372882 then error(0xdc55) end
local _NC7=nil
if uuv[6](uuv[10][2])~=2391403606 then error(0x6633) end
local GULcv=nil
local Tu2o=hVi5:FindFirstChild((uuv[8][26]))
if not Tu2o then
Tu2o=Instance.new((uuv[8][27]))
if uuv[6](uuv[10][3])~=470490891 then error(0xeb67) end
Tu2o.Name=(uuv[8][28]);Tu2o.Size=Vector3.new((0x1f*0x1+0x13),((2+0x34f)-0x34f),((50+0xea)-0xea))
Tu2o.Position=Vector3.new((0x168-0x168),((1000+0x190)-0x190),(0xcf-0xcf));Tu2o.Anchored=((1<2))
if(((4032*2628+6)%92)>=0x5c)then end
Tu2o.CanCollide=((1<2));Tu2o.Material=Enum.Material.ForceField;Tu2o.Parent=hVi5
end
if uuv[6](uuv[10][4])~=1412270499 then error(0x8246) end
local _XBg9V=_qLrN:Tab({Title=(uuv[8][29]),Icon=(uuv[8][30])})
local LX9=_qLrN:Tab({Title=(uuv[8][31]),Icon=(uuv[8][32])})
local oAhy7=_qLrN:Tab({Title=(uuv[8][33]),Icon=(uuv[8][34])})
if uuv[6](uuv[10][1])~=1887372882 then error(0x7048) end
_qLrN:SelectTab((0x260-0x25f))
_XBg9V:Section({Title=(uuv[8][35])})
_XBg9V:Slider({
Title=(uuv[8][36]),
Value={Min=(0x33a-0x33a),Max=(0x2e9-0x2b7),Default=(0x6*0x2+0x3)},
Callback=function(ScK)mNs4J=ScK end
})
if(((266*540+3)%78)==0x46)then end
_XBg9V:Toggle({
Title=(uuv[8][37]),
Callback=function(BSj)jhKj=BSj end
})
if uuv[6](uuv[10][2])~=2391403606 then error(0x57ba) end
_XBg9V:Section({Title=(uuv[8][38])})
if(((2409*1474+1)%81)==0x35)then end
_XBg9V:Toggle({
Title=(uuv[8][39]),
Callback=function(_r3AC)
if _r3AC then
wBWYV=_C6A.Stepped:Connect(function()
if _ema2.Character then
for vo8lX,tPP in pairs(_ema2.Character:GetDescendants())do
if tPP:IsA((uuv[8][40]))then tPP.CanCollide=((not(0x0==0x0)))end
end
end
end)
elseif wBWYV then
wBWYV:Disconnect()
wBWYV=nil
end
end
})
_XBg9V:Section({Title=(uuv[8][41])})
if uuv[6](uuv[10][3])~=470490891 then error(0xc7ed) end
_XBg9V:Button({
Title=(uuv[8][42]),
Callback=function()
local _OBZgR=hVi5:FindFirstChild((uuv[8][43]))and hVi5.MAPS[(uuv[8][44])]:FindFirstChild((uuv[8][45]))
if _OBZgR and _ema2.Character then
local _WFL=_OBZgR:GetChildren()
if#_WFL>(0x6e-0x6e)and _WFL[(0x371-0x370)]:FindFirstChild((uuv[8][46]))then
_ema2.Character:MoveTo(_WFL[(0x1a1-0x1a0)].PrimaryPart.Position)
end
end
end
})
_XBg9V:Button({
Title=(uuv[8][47]),
Callback=function()
local PUzN=hVi5:FindFirstChild((uuv[8][48]))and hVi5.MAPS[(uuv[8][49])]:FindFirstChild((uuv[8][50]))
if PUzN and _ema2.Character then
local SxDE=PUzN:GetChildren()
if#SxDE>(0x5d-0x5d)and SxDE[((1+0x31e)-0x31e)]:FindFirstChild((uuv[8][51]))then
_ema2.Character:MoveTo(SxDE[((1+0x1d9)-0x1d9)].PrimaryPart.Position)
end
end
end
})
if(((1033*602+1)%33)>=0x21)then end
_XBg9V:Button({
Title=(uuv[8][52]),
Callback=function()
for _vbCMR,_kmW7g in pairs(hVi5:GetDescendants())do
if _kmW7g.Name==(uuv[8][53])and _ema2.Character then
_ema2.Character:MoveTo(_kmW7g.Position)
break
end
end
end
})
if uuv[6](uuv[10][4])~=1412270499 then error(0x303e) end
LX9:Section({Title=(uuv[8][54])})
LX9:Toggle({
Title=(uuv[8][55]),
Callback=function(eUD)
if eUD then
JKsdq={
Brightness=nOik.Brightness,
FogEnd=nOik.FogEnd,
ClockTime=nOik.ClockTime,
Ambient=nOik.Ambient
}
nOik.Brightness=((3+0x256)-0x256)
nOik.ClockTime=(0x2a2-0x294)
nOik.FogEnd=(0x5b71*0x2+0xcfbe)
nOik.GlobalShadows=(((1+1)==0x1))
nOik.Ambient=Color3.new((0x377-0x376),((1+0x22a)-0x22a),(0xe9-0xe8))
elseif JKsdq.Brightness then
nOik.Brightness=JKsdq.Brightness
nOik.FogEnd=JKsdq.FogEnd
nOik.ClockTime=JKsdq.ClockTime
nOik.Ambient=JKsdq.Ambient
end
end
})
LX9:Toggle({
Title=(uuv[8][56]),
Callback=function(MGWWw)_G.RemoveFog=MGWWw end
})
LX9:Section({Title=(uuv[8][57])})
if uuv[6](uuv[10][1])~=1887372882 then error(0x4645) end
local function YsX(D78B,AEp,RSu)
if not D78B then return end
if not D78B:FindFirstChild((uuv[8][58]))then
local Fy1l=Instance.new((uuv[8][59]),D78B)
if uuv[6](uuv[10][2])~=2391403606 then error(0x6fae) end
Fy1l.FillColor=AEp
if(((864*147+4)%80)==0x2e)then end
Fy1l.FillTransparency=(0.6+0x1-0x1)
if(((1321*102+4)%54)==0x16)then end
Fy1l.OutlineTransparency=(0x15a-0x15a)
end
end
if(((2086*3020+6)%63)==0x23)then end
LX9:Toggle({
Title=(uuv[8][60]),
Callback=function(_gcq)_G.ESPSurvivor=_gcq end
})
if(((176*3072+4)%70)==0xb)then end
LX9:Toggle({
Title=(uuv[8][61]),
Callback=function(BjD)_G.ESPKiller=BjD end
})
if(((3368*2718+5)%91)>=0x5b)then end
LX9:Toggle({
Title=(uuv[8][62]),
Callback=function(_u5g)_G.ESPGen=_u5g end
})
LX9:Toggle({
Title=(uuv[8][63]),
Callback=function(wI5A5)_G.ESPFuse=wI5A5 end
})
LX9:Toggle({
Title=(uuv[8][64]),
Callback=function(Wf2)_G.ESPDoor=Wf2 end
})
LX9:Section({Title=(uuv[8][65])})
if(((1259*3537+5)%61)==0xb)then end
LX9:Toggle({
Title=(uuv[8][66]),
Callback=function(ODznU)
if ODznU then
p1Kn=_C6A.RenderStepped:Connect(function()
if _ema2.PlayerGui:FindFirstChild((uuv[8][67]))then
pcall(function()
_ema2.PlayerGui.Gen.GeneratorMain.Event:FireServer(((0x0==0x0)))
end)
end
end)
elseif p1Kn then
p1Kn:Disconnect()
p1Kn=nil
end
end
})
if(((1525*3918+4)%23)==0x9)then end
LX9:Toggle({
Title=(uuv[8][68]),
Callback=function(jpB)
if jpB then
_NC7=_C6A.RenderStepped:Connect(function()
local fcW=_ema2.PlayerGui:FindFirstChild((uuv[8][69]))
if fcW and fcW:FindFirstChild((uuv[8][70]))then
fcW.Container.Frame.Position=UDim2.new((0.5+0x1-0x1),(0x367-0x367),(0.5+0x0),(0x83-0x83))
end
end)
elseif _NC7 then
_NC7:Disconnect()
_NC7=nil
end
end
})
LX9:Toggle({
Title=(uuv[8][71]),
Callback=function(LmYkP)_G.AutoEscape=LmYkP end
})
if(((264*1111+5)%33)==0x16)then end
LX9:Toggle({
Title=(uuv[8][72]),
Callback=function(TsJra)_G.AutoParry=TsJra end
})
if(((2256*3074+5)%34)>=0x22)then end
LX9:Section({Title=(uuv[8][73])})
LX9:Toggle({
Title=(uuv[8][74]),
Callback=function(giLz)_cgp=giLz end
})
LX9:Toggle({
Title=(uuv[8][75]),
Callback=function(vxkj)_tzC=vxkj end
})
if(((2727*3876+5)%14)==0x6)then end
LX9:Section({Title=(uuv[8][76])})
if(((1310*2549+1)%45)>=0x2d)then end
LX9:Toggle({
Title=(uuv[8][77]),
Callback=function(_KSJ)
local _nlDlY=_ema2.Character and _ema2.Character:FindFirstChild((uuv[8][78]))
if not _nlDlY then return end
if _KSJ then
FDW=_nlDlY.CFrame
_nlDlY.CFrame=Tu2o.CFrame+Vector3.new(((0+0xa2)-0xa2),(0x78-0x73),(0x213-0x213))
elseif FDW then
_nlDlY.CFrame=FDW
FDW=nil
end
end
})
LX9:Slider({
Title=(uuv[8][79]),
Value={Min=(0x9b-0x91),Max=((80+0x2c0)-0x2c0),Default=((30+0x31)-0x31)},
Callback=function(_emDb0)sg3=_emDb0 end
})
LX9:Toggle({
Title=(uuv[8][80]),
Callback=function(aeqE)_G.AntiDeath=aeqE end
})
if uuv[6](uuv[10][3])~=470490891 then error(0xb0df) end
LX9:Toggle({
Title=(uuv[8][81]),
Callback=function(ugk)
gtV=ugk
if not ugk and _ema2.Character then
qmON.CameraSubject=_ema2.Character:FindFirstChildOfClass((uuv[8][82]))
end
end
})
if uuv[6](uuv[10][4])~=1412270499 then error(0xcd32) end
oAhy7:Section({Title=(uuv[8][83])})
oAhy7:Slider({
Title=(uuv[8][84]),
Value={Min=(0x2d3-0x2d2),Max=(0x6*0x2+0x12),Default=(0x5*0x2+0x5)},
Callback=function(_GXW7)_aCJ=_GXW7 end
})
if(((2744*2202+3)%26)==0x14)then end
oAhy7:Toggle({
Title=(uuv[8][85]),
Callback=function(ndVF2)abCK=ndVF2 end
})
oAhy7:Section({Title=(uuv[8][86])})
oAhy7:Dropdown({
Title=(uuv[8][87]),
Values={(uuv[8][88]),(uuv[8][89])},
Value=(uuv[8][90]),
Callback=function(Zhe)_Yt02s=Zhe end
})
if uuv[6](uuv[10][1])~=1887372882 then error(0xabf4) end
oAhy7:Input({
Title=(uuv[8][91]),
Placeholder=(uuv[8][92]),
Callback=function(L1g)tJq=L1g end
})
oAhy7:Toggle({
Title=(uuv[8][93]),
Callback=function(_mb8sO)_G.TeleportKill=_mb8sO end
})
oAhy7:Section({Title=(uuv[8][94])})
if uuv[6](uuv[10][2])~=2391403606 then error(0xad3a) end
oAhy7:Button({
Title=(uuv[8][95]),
Callback=function()
local t9dn=hVi5:FindFirstChild((uuv[8][96]))and hVi5.MAPS[(uuv[8][97])]:FindFirstChild((uuv[8][98]))
if t9dn then t9dn:Destroy()end
end
})
oAhy7:Button({
Title=(uuv[8][99]),
Callback=function()
for _kHu,_wkMJA in pairs(hVi5:GetDescendants())do
if _wkMJA:IsA((uuv[8][100]))then _wkMJA.CastShadow=((2<1))end
end
nOik.GlobalShadows=(((0x1-0x1)==0x2))
end
})
_C6A.Heartbeat:Connect(function()
local Sx6=_ema2.Character
local Irl=Sx6 and Sx6:FindFirstChild((uuv[8][101]))
local Ufrj=Sx6 and Sx6:FindFirstChildOfClass((uuv[8][102]))
if not Sx6 or not Irl then return end
if jhKj then
Sx6:SetAttribute((uuv[8][103]),mNs4J)
end
if _G.AutoParry and hVi5:FindFirstChild((uuv[8][104]),((not(0x1==0x0))))then
local _PSnZ=hVi5:FindFirstChild((uuv[8][105]),((not(0x1==0x0))))
if _PSnZ and(_PSnZ.CFrame.Position-Irl.Position).Magnitude<=((8+0x27c)-0x27c)and jrA then
jrA=((not(0x0==0x0)))
local _fVB=Sx6:FindFirstChildOfClass((uuv[8][106]))
if _fVB then _fVB:Activate()end
task.delay((0.5+0x1-0x1),function()jrA=((1<2))end)
end
end
if _G.AntiDeath and Ufrj and Ufrj.Health<sg3 and not XiD.teleported then
XiD.teleported=((not(0x1==0x0)))
XiD.lastPos=Irl.CFrame
Irl.CFrame=Tu2o.CFrame+Vector3.new((0x24e-0x24e),(0x50-0x4b),((0+0x14c)-0x14c))
elseif _G.AntiDeath and Ufrj and Ufrj.Health>=((100+0x8d)-0x8d)and XiD.teleported then
Irl.CFrame=XiD.lastPos
XiD.teleported=(((0x1-0x1)==0x2))
end
if _G.TeleportKill then
local _Trvl=nil
if _Yt02s==(uuv[8][107])then
local lYI=math.huge
for qmzT,IIpJ in pairs(hVi5.PLAYERS.ALIVE:GetChildren())do
if IIpJ~=Sx6 and IIpJ:FindFirstChild((uuv[8][108]))then
local _fSm=(Irl.Position-IIpJ.HumanoidRootPart.Position).Magnitude
if _fSm<lYI then lYI=_fSm;_Trvl=IIpJ end
end
end
else
_Trvl=hVi5.PLAYERS.ALIVE:FindFirstChild(tJq)
end
if _Trvl and _Trvl:FindFirstChild((uuv[8][109]))then
Irl.CFrame=_Trvl.HumanoidRootPart.CFrame*CFrame.new((0x17c-0x17c),(0x262-0x262),(0x203-0x200))
end
end
if gtV then
local ntO=hVi5.PLAYERS:FindFirstChild((uuv[8][110]))
if ntO and#ntO:GetChildren()>(0x223-0x223)then
local _uiAg=ntO:GetChildren()[(0x207-0x206)]
if _uiAg:FindFirstChildOfClass((uuv[8][111]))then
qmON.CameraSubject=_uiAg:FindFirstChildOfClass((uuv[8][112]))
end
end
end
end)
hVi5.DescendantAdded:Connect(function(_whV)
task.wait((0.1+0x1-0x1))
if _whV:IsA((uuv[8][113]))then
if _cgp then _whV.HoldDuration=(0xd2-0xd2)end
if _tzC then _whV.MaxActivationDistance=(0x10*0x1+0x9)end
end
if _whV:IsA((uuv[8][114]))and abCK then
_whV.Size=Vector3.new(_aCJ,_aCJ,_aCJ)
end
end)
