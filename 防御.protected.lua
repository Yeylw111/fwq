--[[ This file is protected by ylw ]]
local l75={}
l75[1],l75[2],l75[3]=string.byte,string.char,table.concat
l75[4]=(function()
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
l75[6]=function(s)
local h=0
for i=1,#s do h=(h*131+l75[1](s,i))%0x100000000 end
return h%0x100000000
end
l75[5]={}
do local t="YVXRcetbAGzDWqsf" for i=1,#t do l75[5][l75[1](t,i)]=i-1 end end
l75[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=l75[2](l75[4](l75[5][l75[1](s,i*2-1)]*16+l75[5][l75[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=l75[2]((l75[5][l75[1](s,i*2-1)]*16+l75[5][l75[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=l75[4](l75[5][l75[1](s,i*2-1)]*16+l75[5][l75[1](s,i*2)],(k*j)%256) o[j]=l75[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=l75[2]((l75[5][l75[1](s,i*2-1)]*16+l75[5][l75[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=l75[2](l75[4](l75[5][l75[1](s,i*2-1)]*16+l75[5][l75[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=l75[5][l75[1](s,i*2-1)]*16+l75[5][l75[1](s,i*2)] o[j]=l75[2]((255-((e-(k+j*9)%256))%256)) end
end
return l75[3](o)
end
l75[8]={((l75[7]("bttqXqtfeXeWVXYDYfcVRbRcXqVz",(0xab),2)) .. (l75[7]("bDtDbRtttYcqeecVcAcRXGReXVXt",(0xab),2)) .. (l75[7]("RsRbRYtfeqtRcAReYcRDRtXRsbXt",(0xab),2)) .. (l75[7]("RWbGtReGeteXVXcfRDRRRGsfstsV",(0xab),2)) .. (l75[7]("bzbbtWVfeAcWRqcXfqReXGVzVf",(0xab),2))),((l75[7]("XWXfefVYYcffYf",(0x53),6))),((l75[7]("XWVeVtfX",(0x4c),1))),((l75[7]("DGWbzRteYqsD",(0xcd),3))),((l75[7]("tqGDsRqXVVYWsG",(0x2d),3))),((l75[7]("AeYtYfAWRYzXztYAXqszXbRVbAYDAsWVWe",(0x43),3)) .. (l75[7]("ecWXVDDWfVAXVRAqcAYDzXecqAezeWbcGe",(0x43),3)) .. (l75[7]("seXtRDeAeYtXfbWAqqszsXfcVGXDRDfVee",(0x43),3)) .. (l75[7]("AtbtfDeWzVWXGttAVqsqARsceGqzefbcze",(0x43),3)) .. (l75[7]("YeqtszcAfcYbqXWqVAGDctWVcWtfezfeeY",(0x43),3))),((l75[7]("qefesefV",(0xc7),5))),((l75[7]("YWVeYWVtVbYbYYYD",(0x2b),5))),((l75[7]("XYcecGRcVqRGRXXzXVVt",(0x1d),4))),((l75[7]("qsqVsXWYqszADYARGqbc",(0x7e),1))),((l75[7]("AqDYGWGRcctXbWcsesXVRfXz",(0xc2),1))),((l75[7]("tsAXAVbGXstXtG",(0xd9),4))),((l75[7]("RDsDWGXc",(0x37),2)) .. (l75[7]("fbRVsbss",(0x37),2)) .. (l75[7]("YGfzXzse",(0x37),2)) .. (l75[7]("RzYcfqXc",(0x37),2)) .. (l75[7]("ssWW",(0x37),2))),((l75[7]("RGtVYVYbbDVqeq",(0xd),1))),((l75[7]("RGsRfAXtfzqA",(0xab),4))),((l75[7]("sXAAGqzsDRRXRf",(0xb4),1))),((l75[7]("VRXtGGbeWYAttYzAcARqGXRGeWbq",(0x91),2))),((l75[7]("qWzeqXXbtAXeXstz",(0x7b),5))),((l75[7]("WtqYqWzqDcDVDe",(0xf1),5))),((l75[7]("qYWADcWVzXztAR",(0x2c),2))),((l75[7]("WfsqsVWVWsqtqeWRDADe",(0x7e),4))),((l75[7]("zqtbbetc",(0xfe),5)) .. (l75[7]("GttVtcbW",(0xfe),5)) .. (l75[7]("GzttetbW",(0xfe),5)) .. (l75[7]("GYbYtctf",(0xfe),5)) .. (l75[7]("Gz",(0xfe),5))),((l75[7]("DAbcGszGGcRVXDctWVWs",(0xcb),3))),((l75[7]("YGRsVtVXVXss",(0x3d),1))),((l75[7]("zVADbGtAcGebbqXYXWYR",(0xe4),1))),((l75[7]("bfbstt",(0xfb),2))),((l75[7]("DDDcGfGRGzAbts",(0x44),2))),((l75[7]("ctRqcGXqRXXWRR",(0x4e),6))),((l75[7]("YzfcfbfbstssfV",(0x63),4))),((l75[7]("betVbA",(0x7),5))),((l75[7]("VcVzRqfcYeXAWVfVVRsGqDfs",(0x17),2))),((l75[7]("eXbstAtWtqtb",(0xee),4))),((l75[7]("tYYAcsetVWcezGbbtztR",(0x27),3))),((l75[7]("qbqcDGWffbWqqVWfqsWY",(0x48),5))),((l75[7]("ztstAbcbDtqeAXDtzbetetztsbte",(0x50),3))),((l75[7]("VsVzVe",(0xb9),2))),((l75[7]("WbstqcWXGzGbDqGXGzGctc",(0x79),1))),((l75[7]("tbbRbzVVYt",(0x18),5))),((l75[7]("bRtftqteecRcfqcRccRtXAVDYY",(0xac),2))),((l75[7]("bcAVVzAbsYGf",(0xdb),3))),((l75[7]("XtYcVqsY",(0x57),1)) .. (l75[7]("VbVGVVff",(0x57),1)) .. (l75[7]("ccXXVtsc",(0x57),1)) .. (l75[7]("VYVtYDse",(0x57),1))),((l75[7]("ecDRfRGc",(0x40),3))),((l75[7]("DWDDDzAYWVWtDbzezXzzAX",(0x28),2))),((l75[7]("RAXsXWVcYffG",(0x9c),2))),((l75[7]("XeVeVzYcYYfsYzRcqbqfqAWYDzzfqX",(0xd),6))),((l75[7]("fzfDqAqeWY",(0x5),6))),((l75[7]("DtGWGGAbGzGVAeqzzscqcc",(0x71),5))),((l75[7]("qYqfWfAVAqfR",(0x78),1))),((l75[7]("sWVzYWYbYtYtfWzbqeWzDf",(0x51),4))),((l75[7]("GXftsW",(0xb5),1))),((l75[7]("DAWfqVDfDtWYtbGcztGsGfGR",(0x96),4))),((l75[7]("qRWRDXfcRc",(0x20),3))),((l75[7]("ebbbctcWeReqcAeGec",(0xc),5)) .. (l75[7]("bRtzYVbbcGcReqeecV",(0xc),5))),((l75[7]("bztqcD",(0x90),6))),((l75[7]("XbfesDfzWcWVzzsfAsAYGYtfbe",(0x67),1))),((l75[7]("ebVRbebY",(0xd),1))),((l75[7]("DsGRGWAtGWGAqfeYtWtstbtD",(0x75),5))),((l75[7]("sXfRss",(0x50),5))),((l75[7]("VXfsYXfcfXqYGtsAqsWXDfGD",(0x4c),2))),((l75[7]("eqecezccRDcReG",(0x93),6))),((l75[7]("GXzzzVGf",(0xb1),4))),((l75[7]("cGcWRfcb",(0x93),6))),((l75[7]("sfqWqGWV",(0x66),2))),((l75[7]("AWGAAfGt",(0xc3),4))),((l75[7]("sXztDVDY",(0xa9),1))),((l75[7]("YRcsRzctGXesXzbtsYWfRztbtXRsbG",(0x7c),3))),((l75[7]("XfWttsttYsXtYsWtzW",(0x28),3))),((l75[7]("zWYYebXzGVbcfDDscbbGzfYRRGYWtY",(0x65),3))),((l75[7]("bsAzGtGR",(0xcd),4))),((l75[7]("YsYDYDfzftfXsDWfWtfY",(0x29),6))),((l75[7]("ftWsWGzVzYzszczGzVzt",(0x5a),5))),((l75[7]("czXRGAcR",(0x67),3))),((l75[7]("qqqcqqDqWzDV",(0x1b),6)) .. (l75[7]("XVYqqzWWDADs",(0x1b),6)) .. (l75[7]("VDVbYAYeftfc",(0x1b),6)) .. (l75[7]("VtYWYefzsf",(0x1b),6))),((l75[7]("cDcscVcG",(0x95),6))),((l75[7]("VXAeRcbc",(0x31),3))),((l75[7]("czzRGAzX",(0xe7),3))),((l75[7]("GfAWAGbV",(0x16),2))),((l75[7]("cseVbYzRVXVeqeWe",(0x41),3))),((l75[7]("VtbYbzXAebAtetWXssbYtqzsDtVYRz",(0xb4),3))),((l75[7]("VsDAqtYsWYzVYYWVWWfYWVzq",(0xc5),4))),((l75[7]("RGXGVzVzVsVbYWYAfX",(0x88),2))),((l75[7]("VtVeVVYsfWsX",(0x89),2)) .. (l75[7]("XbffYGYRYDfV",(0x89),2)) .. (l75[7]("VVYWffYGff",(0x89),2))),((l75[7]("YRfDsbfcqeqGDt",(0x5f),2))),((l75[7]("YfYtfqYeYVfXfXsAWG",(0x6b),2))),((l75[7]("RGYDVWVDYRVfRAftstsAfq",(0xb4),5))),((l75[7]("DWzbzt",(0x66),5))),((l75[7]("XAeXWsDRGDGtfztYfstXbDct",(0x28),3))),((l75[7]("fAsffcff",(0xde),5))),((l75[7]("RzsDfefDWb",(0x6a),1))),((l75[7]("XYcARDXzRXXsXRVG",(0x23),4))),((l75[7]("DGstWVAssDfWGbsAWqGfscXAtbRWRR",(0x2e),5))),((l75[7]("sttsYtzW",(0x28),3))),((l75[7]("ftGXYszA",(0x2c),3))),((l75[7]("sbGVGRqRztbXWtbsetDbAVeX",(0xfd),4))),((l75[7]("WXDWGsWtDezeqXAtDq",(0x11),5)) .. (l75[7]("WYzqGAWGGDzRqXDeGs",(0x11),5))),((l75[7]("qtsAsVqqscDsWsWzWXWD",(0x77),4))),((l75[7]("GAARbfbbeDbetXezeeRb",(0xde),2))),((l75[7]("bbtARttqcfVDcVReYRcfXGsA",(0xc5),6))),((l75[7]("bbVVVVXstWeGYDbtAt",(0x92),1)) .. (l75[7]("bAVbVcXYccetYctqDR",(0x92),1))),((l75[7]("sfVARAfeWGXADfqVVYqVDbfW",(0xe),2))),((l75[7]("DbDVzcDA",(0xf8),6))),((l75[7]("eDbszARDebGRXbcXbqXzXWtA",(0x7c),2))),((l75[7]("bzVtDXRRVsDq",(0x33),3))),((l75[7]("DeGRWffRfAfXWsqefG",(0xa7),3))),((l75[7]("YqDzqDffDbWAcfeRee",(0xd4),4))),((l75[7]("YzbDAYAczXGtbRGYqt",(0xb2),3))),((l75[7]("fRGYAY",(0xa9),1))),((l75[7]("WRDVVt",(0x42),3))),((l75[7]("AcVDVY",(0x46),3))),((l75[7]("ffGcAc",(0xad),1)))}
l75[9]=function(M9T,_BFo,...)
local _ESl={}
local _G5d=0
local _RSQ={...}
local _FCU=1
while _FCU<=#M9T do
local _Ldn=M9T[_FCU]
if _Ldn==15 then _FCU=_FCU+1 _G5d=_G5d+1 _ESl[_G5d]=_BFo[M9T[_FCU]]
elseif _Ldn==1 then _FCU=_FCU+1 _G5d=_G5d+1 _ESl[_G5d]=_RSQ[M9T[_FCU]]
elseif _Ldn==9 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d]+_ESl[_G5d+1]
elseif _Ldn==2 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d]-_ESl[_G5d+1]
elseif _Ldn==6 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d]*_ESl[_G5d+1]
elseif _Ldn==7 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d]/_ESl[_G5d+1]
elseif _Ldn==19 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d]%_ESl[_G5d+1]
elseif _Ldn==17 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d]//_ESl[_G5d+1]
elseif _Ldn==12 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d]^_ESl[_G5d+1]
elseif _Ldn==11 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d].._ESl[_G5d+1]
elseif _Ldn==5 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d]==_ESl[_G5d+1]
elseif _Ldn==18 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d]~=_ESl[_G5d+1]
elseif _Ldn==14 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d]<_ESl[_G5d+1]
elseif _Ldn==3 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d]<=_ESl[_G5d+1]
elseif _Ldn==10 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d]>_ESl[_G5d+1]
elseif _Ldn==13 then _G5d=_G5d-1 _ESl[_G5d]=_ESl[_G5d]>=_ESl[_G5d+1]
elseif _Ldn==4 then _ESl[_G5d]=-_ESl[_G5d]
elseif _Ldn==16 then _ESl[_G5d]=not _ESl[_G5d]
elseif _Ldn==8 then _ESl[_G5d]=#_ESl[_G5d]
end
_FCU=_FCU+1
end
return _ESl[_G5d]
end
do
local ok3,b=pcall(function() return l75[1]("A",1)==65 and l75[2](66)=="B" and l75[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xd61e) end
end
l75[10]={"f8f61f13b031d827","6bbc63d04479f922c82ee34","910f47e66b9a4479c4670271133d","8320a42ddd7e785a2a4eb6771b"}
if l75[6](l75[10][1])~=2757796746 or l75[6](l75[10][2])~=1334907435 or l75[6](l75[10][3])~=819982265 or l75[6](l75[10][4])~=221652918 then error(0x857a) end
l75[11]=loadstring or load
local BHuh=(l75[11])(game:HttpGet((l75[8][1])))()
local _TWL=BHuh:CreateWindow({
Title=(l75[8][2]),
Icon=(l75[8][3]),
Author=(l75[8][4]),
Folder=(l75[8][5]),
Background=(l75[8][6]),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0x1fb8-0x1d74),(0xa8*0x2+0x7c)),
Transparency=(0.0*1.0),
Theme=(l75[8][7]),
SideBarWidth=(0x2e5-0x21d),
ScrollBarEnabled=(((2-1)==0x1)),
})
local _kEu76=_TWL.UIElements.Main
if _kEu76 then
local _va99P=Instance.new((l75[8][8]))
if l75[6](l75[10][1])~=2757796746 then error(0x79bb) end
_va99P.Name=(l75[8][9])
if l75[6](l75[10][2])~=1334907435 then error(0xefea) end
_va99P.Thickness=(1.5+0x1-0x1)
_va99P.Color=Color3.fromRGB((0x618-0x5dc),(0x9*0x10+0x6),(0x354-0x255))
if(((1292*2848+1)%73)==0x1a)then end
_va99P.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if l75[6](l75[10][3])~=819982265 then error(0x6ac4) end
local _iPn=Instance.new((l75[8][10]))
if l75[6](l75[10][4])~=221652918 then error(0xae45) end
_iPn.Name=(l75[8][11])
if(((3825*4074+1)%50)==0xf)then end
_iPn.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x201-0x201),Color3.fromRGB((0x1ba-0xf2),((235+0xcd)-0xcd),(0x50*0x2+0x5f))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB((0x258-0x1e0),(0x1b5-0xf7),(0x262-0x163))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x5*0x2+0x1e),(0xe*0x2+0x66),(0xe*0x12+0x3))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x3*0x6+0x2),(0x13*0x3+0xd),(0x1e*0x6+0x14))),
ColorSequenceKeypoint.new(((1+0xf5)-0xf5),Color3.fromRGB((0x120-0x118),(0x204-0x1f0),(0xe*0x2+0x20)))
})
_iPn.Enabled=(((2-1)==0x1))
_iPn.Offset=Vector2.new(((0+0x36b)-0x36b),(0x135-0x135))
_va99P.Parent=_kEu76
_iPn.Parent=_va99P
if(((2922*55+5)%39)>=0x27)then end
task.spawn(function()
local OmCRo=(0x2f1-0x2c9)
while _kEu76 and _kEu76.Parent do
task.wait((0.01*1.0))
_iPn.Rotation=(_iPn.Rotation+OmCRo*(0.1+0x0))%(0x3138-0x2fd0)
end
end)
end
_TWL:EditOpenButton({
Title=(l75[8][12]),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x4*0x4+0x0)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x180-0x180),Color3.fromRGB((0xf*0xd+0x5),(0x1f*0x7+0x12),(0xaf5-0x9f6))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x71-0x17),(0x53*0x2+0x4),(0x18*0x2+0xcf))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB(((30+0x343)-0x343),(0x326-0x2b8),(0x4c*0x2+0x67))),
ColorSequenceKeypoint.new((0x9-0x8),Color3.fromRGB((0x140-0x136),(0xf*0x2+0x0),(0x24*0x2+0x8)))
}),
Draggable=(((2-1)==0x1)),
})
if l75[6](l75[10][1])~=2757796746 then error(0x28cf) end
_TWL:Tag({
Title=(l75[8][13]),
Color=Color3.fromHex((l75[8][14]))
})
if(((2153*1242+1)%20)==0xd)then end
_TWL:Tag({
Title=(l75[8][15]),
Color=Color3.fromHex((l75[8][16]))
})
if l75[6](l75[10][2])~=1334907435 then error(0x2e5e) end
_TWL:Tag({
Title=(l75[8][17])..os.date((l75[8][18])),
Color=Color3.fromHex((l75[8][19]))
})
if(((457*2286+4)%43)==0x2a)then end
local G9W=game:GetService((l75[8][20]))
if l75[6](l75[10][3])~=819982265 then error(0x3b01) end
local _L4w=game:GetService((l75[8][21]))
local Ms8Rb=game:GetService((l75[8][22]))
local _A9dq=G9W.LocalPlayer
local _F5vuA=((0x0==0x0))
local Fb4QI=(0x2*0x1+0x1)
local _kUA2=(l75[8][23])
local _Ntg=((2<1))
if l75[6](l75[10][4])~=221652918 then error(0xd630) end
local UyC=((150+0x139)-0x139)
local L6L=Drawing.new((l75[8][24]))
L6L.Transparency=(0x1f6-0x1f5)
if(((220*3077+6)%49)==0x1f)then end
L6L.Thickness=((1+0x334)-0x334)
if l75[6](l75[10][1])~=2757796746 then error(0x3493) end
L6L.Color=Color3.fromRGB((0x24*0x7+0x3),(0x26d9-0x25da),(0x28*0x2+0xaf))
if l75[6](l75[10][2])~=1334907435 then error(0x9073) end
L6L.Filled=((2<1))
if(((49*2837+2)%45)>=0x2d)then end
L6L.Visible=((0x0==0x1))
local je4rJ={
[(l75[8][25])]={type=(l75[8][26]),color1=Color3.fromHex((l75[8][27])),color2=Color3.fromHex((l75[8][28]))}
}
if(((3628*94+2)%56)==0x2c)then end
local umQF={}
for XLUW4,_iZGKs in pairs(je4rJ)do
table.insert(umQF,XLUW4)
end
if(((3090*3196+4)%32)==0x16)then end
table.sort(umQF)
local function ZZe(OgEo,j4c6U)
local zp9=je4rJ[OgEo]
if(((362*4006+6)%51)>=0x33)then end
if zp9.type==(l75[8][29])then
local mgZB=(l75[9])({1,1,15,1,6,15,2,19},{(0.5*1.0),(0xa-0x9)},j4c6U)
return Color3.fromHSV(mgZB,((1+0x63)-0x63),((1+0x313)-0x313))
elseif zp9.type==(l75[8][30])then
local _nnwaa=(math.sin(j4c6U*(0x186-0x184))+(0x36c-0x36b))/((2+0x1f6)-0x1f6)
return zp9.color1:Lerp(zp9.color2,_nnwaa)
end
return Color3.new(((1+0x105)-0x105),(0x1bd-0x1bc),(0x137-0x136))
end
local _gseT=(l75[8][31])
local nDvj=Ms8Rb:WaitForChild((l75[8][32])):WaitForChild(_gseT,(0xc4-0xba))
local qKtx={
{Name=(l75[8][33]),WeaponName=(l75[8][34]),Normal=Vector3.new((0.9340000152587891+0x0),-(0.289000004529953+0x0),-(0.20800000429153442+0x1-0x1)),hS=(2.4494898319244385*1.0),Arg3=(0xd-0xc),Arg4=((2<1))},
{Name=(l75[8][35]),WeaponName=(l75[8][36]),Normal=Vector3.new((0.871999979019165*1.0),(0.47099998593330383+0x0),-(0.1379999965429306+0x1-0x1)),hS=(2.4494898319244385*1.0),Arg3=(0x1c-0x1b),Arg4=((2<1))},
{Name=(l75[8][37]),WeaponName=(l75[8][38]),Normal=Vector3.new((0.8489999771118164+0x1-0x1),(0.19699999690055847*1.0),(0.49000000953674316*1.0)),hS=(2.4494898319244385+0x0),Arg3=(0x366-0x365),Arg4=((2<1))},
{Name=(l75[8][39]),WeaponName=(l75[8][40]),Normal=Vector3.new((0.8669999837875366*1.0),-(0.029999999329447746+0x0),(0.49799999594688416+0x1-0x1)),hS=(0x42-0x3f),Arg3=(0x36f-0x36e),Arg4=(((1+1)==0x1))},
{Name=(l75[8][41]),WeaponName=(l75[8][42]),Normal=Vector3.new(-(0.847000002861023*1.0),(0.10000000149011612*1.0),-(0.5220000147819519+0x1-0x1)),hS=(0x10e-0x10b),Arg3=(0xc7-0xc6),Arg4=((not(0x1==0x0)))},
{Name=(l75[8][43]),WeaponName=(l75[8][44]),Normal=Vector3.new(-(0.6850000023841858*1.0),-(0.13199999928474426+0x1-0x1),(0.7170000076293945+0x1-0x1)),hS=(0x2*0x1+0x1),Arg3=(0x11c-0x11b),Arg4=((not(0x0==0x0)))},
{Name=(l75[8][45]),WeaponName=(l75[8][46]),Normal=Vector3.new((0.8970000147819519+0x1-0x1),(0.05400000140070915+0x1-0x1),-(0.4399999976158142*1.0)),hS=(2.4494898319244385*1.0),Arg3=(0x25-0x24),Arg4=((2<1))},
{Name=(l75[8][47]),WeaponName=(l75[8][48]),Normal=Vector3.new((0.4230000078678131+0x0),-(0.6269999742507935*1.0),-(0.6539999842643738+0x1-0x1)),hS=(2.4494898319244385*1.0),Arg3=((not(0x0==0x0))),Arg4=(((2-1)==0x1))},
{Name=(l75[8][49]),WeaponName=(l75[8][50]),Normal=Vector3.new((0.10499999672174454+0x0),-(0.11400000005960464*1.0),-(0.9879999756813049*1.0)),hS=(0x57-0x54),Arg3=(0x1f8-0x1f7),Arg4=(((1+1)==0x1))},
{Name=(l75[8][51]),WeaponName=(l75[8][52]),Normal=Vector3.new((0.8040000200271606+0x1-0x1),(0.5120000243186951+0x0),(0.30300000309944153+0x1-0x1)),hS=(0x2*0x1+0x1),Arg3=(0x31b-0x31a),Arg4=((0x0==0x1))},
{Name=(l75[8][53]),WeaponName=(l75[8][54]),Normal=Vector3.new(-(0.9660000205039978+0x0),-(0.2529999911785126+0x0),(0.061000000685453415+0x1-0x1)),hS=(2.4494898319244385+0x1-0x1),Arg3=(0x120-0x11f),Arg4=(((0x1+0x0)==0x1))},
{Name=(l75[8][55]),WeaponName=(l75[8][56]),Normal=Vector3.new((0.3529999852180481+0x0),-(0.1459999978542328*1.0),(0.9240000247955322+0x1-0x1)),hS=(0x4e-0x4b),Arg3=((1+0x199)-0x199),Arg4=(((0x1-0x1)==0x2))},
{Name=(l75[8][57]),WeaponName=(l75[8][58]),Normal=Vector3.new(-(0.5199999809265137+0x0),(0.007000000216066837*1.0),-(0.8539999723434448*1.0)),hS=((3+0x64)-0x64),Arg3=((1+0x1c2)-0x1c2),Arg4=((0x0==0x1)),Noscope=((not(0x1==0x0)))},
{Name=(l75[8][59]),WeaponName=(l75[8][60]),Normal=Vector3.new(-(0.32100000977516174+0x0),-(0.009999999776482582+0x0),(0.9470000267028809+0x0)),hS=((3+0x2e9)-0x2e9),Arg3=((1+0xee)-0xee),Arg4=(((0x1-0x1)==0x2))}
}
local OaHI={}
if(((3761*1794+4)%61)==0x22)then end
for lOeY,_SLj6 in ipairs(qKtx)do
table.insert(OaHI,_SLj6.Name)
end
local Xjtf=qKtx[(0x14b-0x14a)]
local tRxL=(l75[8][61])
local AalbQ=((not(0x0==0x0)))
if(((2161*2642+6)%37)==0x20)then end
local zXOs=((2<1))
if(((48*2945+2)%50)==0x5)then end
local pXY=(((0x1+0x0)==0x1))
if l75[6](l75[10][3])~=819982265 then error(0x747e) end
local _b5K=(0.2+0x0)
local _iTbKf=((not(0x0==0x0)))
if l75[6](l75[10][4])~=221652918 then error(0x8917) end
local function cFm1(FCSvG)
if not zXOs then return(((0x1-0x1)==0x2))end
if l75[6](l75[10][1])~=2757796746 then error(0x58b7) end
if FCSvG==_A9dq then return((0x0==0x0))end
local _dILV=((not(0x0==0x0)))
pcall(function()if _A9dq.Team and FCSvG.Team and _A9dq.Team==FCSvG.Team then _dILV=(((0x1+0x0)==0x1))end end)
if l75[6](l75[10][2])~=1334907435 then error(0xab71) end
if not _dILV then
pcall(function()if _A9dq:GetAttribute((l75[8][62]))and FCSvG:GetAttribute((l75[8][63]))and _A9dq:GetAttribute((l75[8][64]))==FCSvG:GetAttribute((l75[8][65]))then _dILV=(((0x1+0x0)==0x1))end end)
end
return _dILV
end
if l75[6](l75[10][3])~=819982265 then error(0xeee7) end
local function _K6QQ9(ob6q)
_iTbKf=(l75[9])({1,1,15,1,18},{nil},ob6q)and ob6q or _iTbKf
if l75[6](l75[10][4])~=221652918 then error(0x735d) end
for sC4,_DtQ in ipairs(G9W:GetPlayers())do
if _DtQ==_A9dq or not _DtQ.Character then continue end
local NvAR9=_DtQ.Character:FindFirstChild((l75[8][66]))
if(((3738*769+4)%17)>=0x11)then end
if _iTbKf and not cFm1(_DtQ)then
if not NvAR9 then
NvAR9=Instance.new((l75[8][67]))
if(((2301*3796+6)%47)>=0x2f)then end
NvAR9.Name=(l75[8][68])
NvAR9.FillColor=Color3.fromRGB((0xb*0x2+0xe9),(0x48*0x2+0x6f),(0x15*0xc+0x3))
NvAR9.OutlineColor=Color3.fromRGB((0x13ec-0x12ed),((255+0x294)-0x294),(0x13ec-0x12ed))
NvAR9.FillTransparency=(0.5*1.0)
NvAR9.Parent=_DtQ.Character
end
NvAR9.Enabled=(((0x1+0x0)==0x1))
else
if NvAR9 then NvAR9.Enabled=((0x0==0x1))end
end
end
end
local function _gaOF(wqvp,GBFo)
if l75[6](l75[10][1])~=2757796746 then error(0x1981) end
if not pXY then return end
local yyED=Instance.new((l75[8][69]))
yyED.Parent=workspace
yyED.Anchored=((not(0x1==0x0)))
if l75[6](l75[10][2])~=1334907435 then error(0x63f9) end
yyED.CanCollide=((0x0==0x1))
yyED.Transparency=((1+0x345)-0x345)
if(((809*805+5)%52)>=0x34)then end
yyED.Size=Vector3.new((0.1+0x1-0x1),(0.1+0x1-0x1),(0.1+0x0))
yyED.Position=wqvp
local _naS1X=Instance.new((l75[8][70]),yyED)
if l75[6](l75[10][3])~=819982265 then error(0x26c4) end
local _G81Tp=Instance.new((l75[8][71]),yyED)
if l75[6](l75[10][4])~=221652918 then error(0x30ff) end
_G81Tp.WorldPosition=GBFo
local _k65=Instance.new((l75[8][72]),yyED)
if(((3535*3700+3)%11)==0x0)then end
_k65.Attachment0=_naS1X
if l75[6](l75[10][1])~=2757796746 then error(0x4ae0) end
_k65.Attachment1=_G81Tp
_k65.Texture=(l75[8][73])
if l75[6](l75[10][2])~=1334907435 then error(0x3a08) end
_k65.Width0=(0.08*1.0)
if l75[6](l75[10][3])~=819982265 then error(0x61eb) end
_k65.Width1=(0.08*1.0)
_k65.LightEmission=(0x163-0x162)
if(((3796*1175+6)%75)==0x0)then end
_k65.FaceCamera=(((2-1)==0x1))
_k65.Color=ColorSequence.new(Color3.fromRGB(((255+0x2b3)-0x2b3),(0x11ee-0x10ef),((255+0x1eb)-0x1eb)))
if l75[6](l75[10][4])~=221652918 then error(0x35cc) end
_k65.Transparency=NumberSequence.new((0.3*1.0))
task.delay(_b5K,function()
yyED:Destroy()
end)
end
if l75[6](l75[10][1])~=2757796746 then error(0x24dc) end
local function XSz(x4a0)
if(((1017*3624+5)%67)==0x1f)then end
local GdI3=workspace.CurrentCamera
if(((3962*2634+1)%75)==0x3c)then end
local _kLcW=GdI3.CFrame.Position
local _G9C=x4a0.Position-_kLcW
if(((411*531+2)%22)==0x8)then end
local YNV0=RaycastParams.new()
YNV0.FilterDescendantsInstances={_A9dq.Character,workspace.CurrentCamera}
if(((3510*179+2)%26)==0xe)then end
YNV0.FilterType=Enum.RaycastFilterType.Exclude
if l75[6](l75[10][2])~=1334907435 then error(0x2b5b) end
local Jmd2l=workspace:Raycast(_kLcW,_G9C,YNV0)
if Jmd2l then
return Jmd2l.Instance:IsDescendantOf(x4a0.Parent)
end
if l75[6](l75[10][3])~=819982265 then error(0x6ce5) end
return((not(0x1==0x0)))
end
if(((218*1526+4)%57)>=0x39)then end
local MEhnN=((0x0==0x1))
local function LlrjT()
local pa67Y=nil
if l75[6](l75[10][4])~=221652918 then error(0xbc5a) end
local QQBA=math.huge
local _lLx=_A9dq.Character
if not _lLx or not _lLx.PrimaryPart then return nil end
if(((1290*1830+6)%70)==0x3c)then end
local tUHsw=workspace.CurrentCamera
for _P02e,_DVJ in ipairs(G9W:GetPlayers())do
if _DVJ~=_A9dq and _DVJ.Character then
local ZE2zz=(((1+1)==0x1))
if zXOs then
local tJff=((not(0x0==0x0)))
if l75[6](l75[10][1])~=2757796746 then error(0xa2cd) end
pcall(function()if _A9dq.Team and _DVJ.Team and _A9dq.Team==_DVJ.Team then tJff=((0x0==0x0))end end)
if not tJff then
pcall(function()if _A9dq:GetAttribute((l75[8][74]))and _DVJ:GetAttribute((l75[8][75]))and _A9dq:GetAttribute((l75[8][76]))==_DVJ:GetAttribute((l75[8][77]))then tJff=((not(0x1==0x0)))end end)
end
if(((1047*1715+1)%40)>=0x28)then end
if tJff then ZE2zz=((1<2))end
end
if ZE2zz then continue end
local _S8xD=_DVJ.Character:FindFirstChildOfClass((l75[8][78]))
local u662=_DVJ.Character:FindFirstChild(tRxL)
if _S8xD and _S8xD.Health>(0x1b0-0x1b0)and u662 then
if MEhnN and not XSz(u662)then continue end
if(((1118*1430+6)%97)==0x51)then end
local _pwy,gW4IT=tUHsw:WorldToViewportPoint(u662.Position)
if(((1752*1809+1)%52)>=0x34)then end
local iO2=(Vector2.new(_pwy.X,_pwy.Y)-Vector2.new(tUHsw.ViewportSize.X/(0x1d6-0x1d4),tUHsw.ViewportSize.Y/(0x2*0x1+0x0))).Magnitude
if gW4IT and(not _Ntg or iO2<=UyC)then
local _Vjteb=(u662.Position-_lLx.PrimaryPart.Position).Magnitude
if _Vjteb<QQBA then
QQBA=_Vjteb
pa67Y={Char=_DVJ.Character,Part=u662}
end
end
end
end
end
return pa67Y
end
local function pAO()
end
if l75[6](l75[10][2])~=1334907435 then error(0xb359) end
local R19=(((0x1-0x1)==0x2))
local RXe=(0.1+0x0)
_L4w.RenderStepped:Connect(function()
if R19 then
local vW5=LlrjT()
if vW5 and vW5.Part then
local zJcX=workspace.CurrentCamera
local xKk=vW5.Part.Position
local _jkV61=CFrame.lookAt(zJcX.CFrame.Position,xKk)
zJcX.CFrame=zJcX.CFrame:Lerp(_jkV61,RXe)
end
end
end)
local XJqU={
Main=_TWL:Section({Title=(l75[8][79]),Opened=((1<2))})
}
if l75[6](l75[10][3])~=819982265 then error(0x1256) end
local K2E={
Aimbot=XJqU.Main:Tab({Title=(l75[8][80]),Icon=(l75[8][81])})
}
local _iQp=game:GetService((l75[8][82]))
if l75[6](l75[10][4])~=221652918 then error(0xb9c3) end
local _KsDB=game:GetService((l75[8][83]))
if(((3197*2202+3)%54)==0x14)then end
local aJ6V=_KsDB.LocalPlayer
local _esqPP=game:GetService((l75[8][84]))
local _BuDt
for kuV,oq6h in pairs(_iQp.Events:GetChildren())do
if oq6h:IsA((l75[8][85]))and oq6h.Name:sub(((1+0x11e)-0x11e),((3+0x9)-0x9))==(l75[8][86])then
_BuDt=oq6h
break
end
end
if not _BuDt then warn((l75[8][87]))return end
local _mOi5=_iQp.Weapons[(l75[8][88])]
local function Qf0(_NTv,_uTBYT)
if l75[6](l75[10][1])~=2757796746 then error(0xe506) end
local _RbJVI=_uTBYT.Position-_NTv
if l75[6](l75[10][2])~=1334907435 then error(0xc5ac) end
local yLN=_RbJVI.Magnitude
local p2mJO=RaycastParams.new()
if(((1468*369+4)%15)>=0xf)then end
p2mJO.FilterType=Enum.RaycastFilterType.Exclude
if l75[6](l75[10][3])~=819982265 then error(0x4ec0) end
p2mJO.FilterDescendantsInstances={aJ6V.Character}
if l75[6](l75[10][4])~=221652918 then error(0xfef2) end
local iCd,_D2U4=_NTv,yLN
while _D2U4>(0x106-0x106)do
local BD8=_esqPP:Raycast(iCd,_RbJVI.Unit*_D2U4,p2mJO)
if l75[6](l75[10][1])~=2757796746 then error(0x3c7e) end
if not BD8 then return(((2-1)==0x1))end
if l75[6](l75[10][2])~=1334907435 then error(0x8972) end
local _JP7Iy=BD8.Instance:FindFirstAncestorOfClass((l75[8][89]))
if(((1052*3188+3)%20)==0x7)then end
if _JP7Iy and _JP7Iy:FindFirstChild((l75[8][90]))then return _JP7Iy~=aJ6V.Character end
iCd=BD8.Position+_RbJVI.Unit*(0.05*1.0)
if l75[6](l75[10][3])~=819982265 then error(0x36de) end
_D2U4=yLN-(iCd-_NTv).Magnitude
end
return(((0x1-0x1)==0x2))
end
if l75[6](l75[10][4])~=221652918 then error(0x4471) end
local _upY=((not(0x0==0x0)))
local uUf=nil
if(((1331*1754+3)%82)>=0x52)then end
K2E.Aimbot:Toggle({
Title=(l75[8][91]),
Desc="",
Value=((2<1)),
Callback=function(Z7y0m)
if Z7y0m then
if _upY then return end
_upY=(((2-1)==0x1))
uUf=task.spawn(function()
while _upY do
local tlj=aJ6V.Character
if tlj then
local dz1P=tlj:FindFirstChild((l75[8][92]))
if dz1P then
for eggK,_o3Mj in pairs(_esqPP.Players:GetChildren())do
if _o3Mj==tlj then continue end
local R1lxR=_o3Mj:FindFirstChild((l75[8][93]))
if R1lxR then
if Qf0(dz1P.Position,R1lxR)then
local _l6oQH=(R1lxR.Position-dz1P.Position).Unit
_BuDt:FireServer({
Normal=_l6oQH,
Hit=_o3Mj,
Position=R1lxR.Position,
Endposition=R1lxR.Position+_l6oQH*(0.3+0x0),
hS=(2.45*1.0),
Endnormal=(l75[9])({1,1,4},{},_l6oQH)
},_mOi5,nil,(((1+1)==0x1)),nil,nil,nil,nil)
task.wait((0.03+0x1-0x1))
end
end
end
end
end
task.wait()
end
end)
else
_upY=((not(0x0==0x0)))
if uUf then
task.cancel(uUf)
uUf=nil
end
end
end
})
K2E.Aimbot:Toggle({
Title=(l75[8][94]),
Value=(((0x1-0x1)==0x2)),
Callback=function(jo7z)
zXOs=jo7z
_K6QQ9()
end
})
K2E.Aimbot:Keybind({
Title=(l75[8][95]),
Desc=(l75[8][96]),
Value=(l75[8][97]),
Callback=function(jSm3G)
_TWL:Toggle()
end,
})
K2E.Aimbot:Toggle({
Title=(l75[8][98]),
Value=((1<2)),
Callback=function(JeK)
pXY=JeK
end
})
K2E.Aimbot:Slider({
Title=(l75[8][99]),
Value={Min=(0.05+0x1-0x1),Max=(0x7e-0x7d),Default=(0.2*1.0)},
Callback=function(hNT)
_b5K=hNT
end
})
if l75[6](l75[10][1])~=2757796746 then error(0x36dc) end
K2E.Aimbot:Input({
Title=(l75[8][100]),
Value=(l75[8][101]),
Callback=function(_OkQ)
if _OkQ~=""then
tRxL=_OkQ
end
end
})
if l75[6](l75[10][2])~=1334907435 then error(0x347e) end
K2E.Aimbot:Toggle({
Title=(l75[8][102]),
Value=((not(0x0==0x0))),
Callback=function(PM1W)
MEhnN=PM1W
end
})
K2E.Aimbot:Toggle({
Title=(l75[8][103]),
Value=((not(0x0==0x0))),
Callback=function(yOM)
R19=yOM
end
})
if(((2905*563+5)%16)>=0x10)then end
K2E.Aimbot:Slider({
Title=(l75[8][104]),
Value={Min=(0.01+0x0),Max=(0x300-0x2ff),Default=(0.1+0x1-0x1)},
Callback=function(zYlU5)
RXe=zYlU5
end
})
if(((1852*1484+5)%64)>=0x40)then end
K2E.Aimbot:Toggle({
Title=(l75[8][105]),
Value=(((0x1-0x1)==0x2)),
Callback=function(caVf)
_Ntg=caVf
L6L.Visible=caVf
end
})
K2E.Aimbot:Slider({
Title=(l75[8][106]),
Value={Min=((50+0x232)-0x232),Max=((500+0x247)-0x247),Default=(0x6*0x19+0x0)},
Callback=function(doJw)
UyC=doJw
L6L.Radius=doJw
end
})
_L4w.RenderStepped:Connect(function()
if _Ntg then
L6L.Position=Vector2.new(workspace.CurrentCamera.ViewportSize.X/((2+0x26d)-0x26d),workspace.CurrentCamera.ViewportSize.Y/((2+0x1d2)-0x1d2))
end
end)
local hQDD=_TWL:Section({Title=(l75[8][107]),Opened=((1<2))})
local tNvky=hQDD:Tab({Title=(l75[8][108]),Icon=(l75[8][109])})
tNvky:Toggle({
Title=(l75[8][110]),
Value=((0x0==0x1)),
Callback=function(_M1H6f)
_K6QQ9(_M1H6f)
end
})
G9W.PlayerAdded:Connect(function(wXdQ)
wXdQ.CharacterAdded:Connect(function()task.wait((0x32e-0x32d));_K6QQ9()end)
end)
task.spawn(function()
while((not(0x1==0x0)))do
task.wait((0x2*0x1+0x0))
if _iTbKf then _K6QQ9()end
end
end)
