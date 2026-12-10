--[[ This file is protected by ylw ]]
local WF={}
WF[1],WF[2],WF[3]=string.byte,string.char,table.concat
WF[4]=(function()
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
WF[6]=function(s)
local h=0
for i=1,#s do h=(h*131+WF[1](s,i))%0x100000000 end
return h%0x100000000
end
WF[5]={}
do local t="zseVDYbfqcXGRtWA" for i=1,#t do WF[5][WF[1](t,i)]=i-1 end end
WF[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=WF[2](WF[4](WF[5][WF[1](s,i*2-1)]*16+WF[5][WF[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=WF[2]((WF[5][WF[1](s,i*2-1)]*16+WF[5][WF[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=WF[4](WF[5][WF[1](s,i*2-1)]*16+WF[5][WF[1](s,i*2)],(k*j)%256) o[j]=WF[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=WF[2]((WF[5][WF[1](s,i*2-1)]*16+WF[5][WF[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=WF[2](WF[4](WF[5][WF[1](s,i*2-1)]*16+WF[5][WF[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=WF[5][WF[1](s,i*2-1)]*16+WF[5][WF[1](s,i*2)] o[j]=WF[2]((255-((e-(k+j*9)%256))%256)) end
end
return WF[3](o)
end
WF[8]={((WF[7]("zAtWsYszAtRszzAVWVWGtWtqRYRtGcRzGGXsXtcccWqRqVDVqYbqfeeqeseYYfDtDXDVVz",(0xc1),2)) .. (WF[7]("eVezsYRqzsAYWbWGXbtWteRVRqqVRzXXXzctccYccbqefXqzVbeteqeVsRsYYDDeDqet",(0xc1),2))),((WF[7]("YffGDqDezffVDq",(0x8c),5))),((WF[7]("zXAbAtAq",(0x7c),2))),((WF[7]("eVVtbfVVesef",(0x1f),5))),((WF[7]("qsGYGXGzAcqYGX",(0x65),5))),((WF[7]("WRWAsGtWReRbGsGVXRtGteGWfRfbbcbzbV",(0xc3),6)) .. (WF[7]("WceVtXtARWRDAbWGWetcqXqRfbqsqDXYYW",(0xc3),6)) .. (WF[7]("AeAstRssRDRXRDGfXGtGqWceqXfDXWYtbX",(0xc3),6)) .. (WF[7]("ARWWWqtsRGRzXWXtXAXGcRcsqWfcfDXYYt",(0xc3),6)) .. (WF[7]("ADWDtcseAWARAeWftAteRqRVGAGzXDctcX",(0xc3),6))),((WF[7]("RWAteXtX",(0x9e),3))),((WF[7]("DGVXVAYGYDDRDVVq",(0x5),4))),((WF[7]("qVfDbfYGYzbqDtVDVDYY",(0x8f),6))),((WF[7]("cbcVcVqbqefRbeqDfcbD",(0xb1),6))),((WF[7]("eGsWzWzGAAAYAARtWDWtttXR",(0x63),2))),((WF[7]("XYcVbXfbVtfVYe",(0xdc),1))),((WF[7]("ssXXRzzDRfGD",(0xd0),4)) .. (WF[7]("szRXRqzsRYRq",(0xd0),4)) .. (WF[7]("sstWtczVXYGG",(0xd0),4))),((WF[7]("YffYYAbGYYbsDG",(0xc7),4))),((WF[7]("AesfVzsXsqsDRXsqsDztAGAAAVAGWX",(0x33),4))),((WF[7]("ssfczXsAezDVGz",(0x25),1))),((WF[7]("AqctGzRVXzXsRcXYqVtsXRqXfGbD",(0xd),5))),((WF[7]("sbDRVGAeVsezWGsb",(0x33),6))),((WF[7]("qGcGcYcRcccDqR",(0x93),4))),((WF[7]("AeRYXDWqfXfb",(0xed),4))),((WF[7]("cqWAGYsXfz",(0xf6),3))),((WF[7]("zbAtqtcR",(0xe2),3)) .. (WF[7]("DVAqttXX",(0xe2),3)) .. (WF[7]("GVAWcXWX",(0xe2),3)) .. (WF[7]("tbtAbWcR",(0xe2),3)) .. (WF[7]("AWsX",(0xe2),3))),((WF[7]("WXWAWVtGWfGtRzGqXtGG",(0x5),6))),((WF[7]("GARXAbceAtVGGbcezWbc",(0x4c),3))),((WF[7]("RVAYzAXY",(0x85),6)) .. (WF[7]("sDGcWWzV",(0x85),6)) .. (WF[7]("eezDXttf",(0x85),6)) .. (WF[7]("RsWDzDXD",(0x85),6)) .. (WF[7]("WVWW",(0x85),6))),((WF[7]("VbzbVfcbRY",(0xb0),3))),((WF[7]("zVAXsD",(0x4d),6))),((WF[7]("XzXGcYbqfGDRYWYc",(0xd5),1))),((WF[7]("YfecsXzAYWVsseeb",(0x2),3))),((WF[7]("DWbbDtDR",(0xf9),1)) .. (WF[7]("bqfRDcDc",(0xf9),1)) .. (WF[7]("YDfRDAYc",(0xf9),1)) .. (WF[7]("YbfeYeYc",(0xf9),1))),((WF[7]("VtsDYAsXAYDczfttVf",(0x48),2)) .. (WF[7]("VtscYAebsGDXWVAsVq",(0x48),2))),((WF[7]("GeqfccqecY",(0xf1),5))),((WF[7]("YXYsbG",(0xa4),6))),((WF[7]("fbbDfzbqbfYceVsG",(0xd2),2))),((WF[7]("zWzYWttYWVWXtsXG",(0x62),2))),((WF[7]("zYzXzGtf",(0x88),2)) .. (WF[7]("zqzbzYAt",(0x88),2)) .. (WF[7]("sqzRzYWs",(0x88),2)) .. (WF[7]("sqzAAftA",(0x88),2))),((WF[7]("fGefzfYA",(0x86),1)) .. (WF[7]("sczqDGeW",(0x86),1)) .. (WF[7]("eYDcVbVR",(0x86),1)) .. (WF[7]("AWRYRXtG",(0x86),1))),((WF[7]("VbeYsbszsA",(0x6e),6))),((WF[7]("RfGWtq",(0x11),6))),((WF[7]("bcfYezVYVW",(0x1e),1))),((WF[7]("sfszsqezzeWGADzX",(0x44),6))),((WF[7]("XRXDczcYcbbe",(0x13),2)) .. (WF[7]("GsXYcWfXqYqV",(0x13),2)) .. (WF[7]("XVcXqebX",(0x13),2))),((WF[7]("RDbzqqccDD",(0x22),6)) .. (WF[7]("bccGGYDGqA",(0x22),6)) .. (WF[7]("cqGsYbqGXz",(0x22),6)) .. (WF[7]("XbXDDY",(0x22),6))),((WF[7]("WVWzRWRGRztAttte",(0x4f),5))),((WF[7]("zWfcYsqXAVeRqbft",(0x59),3))),((WF[7]("YWYtYDVYeV",(0xda),2))),((WF[7]("zXDVYczV",(0x87),3)) .. (WF[7]("YXzVAqbs",(0x87),3)) .. (WF[7]("YGbVAqXe",(0x87),3)) .. (WF[7]("YGGesqqe",(0x87),3))),((WF[7]("zzsVsszbAc",(0x52),4))),((WF[7]("bcqfqe",(0xd3),4))),((WF[7]("qAGGcDcsYsbAbcYR",(0xc0),1))),((WF[7]("qzXYVAfDqDeVfAffzYDYezWA",(0xcb),6))),((WF[7]("bebGbVbA",(0x7f),5))),((WF[7]("RWADVGVe",(0xb6),3)) .. (WF[7]("cWGDcXYz",(0xb6),3)) .. (WF[7]("cAtDcXcV",(0xb6),3)) .. (WF[7]("cAzYfXGV",(0xb6),3))),((WF[7]("cVctcqbVbsfVDzYe",(0xce),1)) .. (WF[7]("qcqfcXfbYAftYGDe",(0xce),1))),((WF[7]("fGDVYDYtYset",(0x98),5)) .. (WF[7]("YXYebGYVYzVb",(0x98),5)) .. (WF[7]("bVYfDGDq",(0x98),5))),((WF[7]("qDWqRzqcRsRDczAzWRcbezeR",(0x30),5)) .. (WF[7]("qRtXWsqcRGWqcRAqAecsVtzt",(0x30),5))),((WF[7]("XqXRtsbAYARsfbqYXfDYVYcfbYeGfW",(0x92),2))),((WF[7]("DebzYDVDDsDcDqVbeGeq",(0xb),4))),((WF[7]("bYYtWGeGzbtY",(0xb1),6)) .. (WF[7]("DReAWADDVbtV",(0xb1),6)) .. (WF[7]("VzeAWAeeVDte",(0xb1),6))),((WF[7]("zbYXbczcfAYtszbqfY",(0x70),5)) .. (WF[7]("zbYbbAzcbDDRsRfqfe",(0x70),5)) .. (WF[7]("zDfRbtzGbsYGszYbDt",(0x70),5)) .. (WF[7]("zfYXDczYbAfVszfzDG",(0x70),5)) .. (WF[7]("zfYGDczcbbfAsVbWDe",(0x70),5))),((WF[7]("eWbGDDsqfW",(0xbd),1)) .. (WF[7]("DGVebsYcsf",(0xbd),1)) .. (WF[7]("DcfAzVfAYf",(0xbd),1)) .. (WF[7]("eAfcYe",(0xbd),1))),((WF[7]("tzAWRAGcActcbbzzsVDAzfDeVfYfbGsW",(0x28),1)) .. (WF[7]("XcRGXXtctAceVqzbfXeDsWesfAbqzADD",(0x28),1)) .. (WF[7]("cYXGRAttqRAWVVfDezzXYeDtYRVqftDs",(0x28),1))),((WF[7]("tsXfzscVqGWtctGetV",(0xe8),2)) .. (WF[7]("GzXzzeRecVWcXqGztf",(0xe8),2)) .. (WF[7]("ttRWAWGGccWGXXXWtV",(0xe8),2))),((WF[7]("AsXsqctqRtWRqsWsAzbWeqeVYbzebRVtYXYVWcqtcGReGRAsXcAfRD",(0x9),1)) .. (WF[7]("AecGGztcAeAtqsAXRzbesqeRYYeYDqVWbqYXWYXVXRRVqcRRXcWbRb",(0x9),1))),((WF[7]("eqqbfXtbsDVAGD",(0xea),3)) .. (WF[7]("sWAeqXXzeztWes",(0xea),3)) .. (WF[7]("btADRRsesYYXDz",(0xea),3)) .. (WF[7]("sqXbscWbebtRfD",(0xea),3)) .. (WF[7]("AcDeWzDWze",(0xea),3))),((WF[7]("zVcDGDtYGWVqYAcqAzeeqezbAcXRzWAAXbAeVfXz",(0xfe),3)) .. (WF[7]("qbfzYfczWqbcXXeReecDWfbbXWWXARbqAeVsGeAD",(0xfe),3)) .. (WF[7]("VezsXezbVGXRqAzRGbfzzDczGqYGqXbWAzbDsfDb",(0xfe),3))),((WF[7]("fcbfzRYDecADDWDbtDsDWAGW",(0x9a),6))),((WF[7]("VtVfeWetzD",(0x29),5))),((WF[7]("AseeDfWqWXVYttAqst",(0x32),2))),((WF[7]("ffVbzs",(0xdd),6))),((WF[7]("DWztDq",(0x9d),1))),((WF[7]("tYqbRe",(0x24),1))),((WF[7]("fDbfGs",(0xef),3))),((WF[7]("YseeWA",(0xcb),6))),((WF[7]("cqGfDW",(0x2b),6))),((WF[7]("AtXDcR",(0xb),5))),((WF[7]("WWqGGX",(0x84),5))),((WF[7]("cbqDecfsDbss",(0xed),6))),((WF[7]("RDRWfcXWRVYAGVGVDs",(0x22),6)) .. (WF[7]("WbtDfcRscbbsGYcVDD",(0x22),6))),((WF[7]("VARtztWqGf",(0x93),6)) .. (WF[7]("tczVebGRsX",(0x93),6)) .. (WF[7]("VbVbRDeDse",(0x93),6)) .. (WF[7]("eXRAsfWRGf",(0x93),6)) .. (WF[7]("zA",(0x93),6))),((WF[7]("VVtAWVeDRWGRsbRDXczDtq",(0xae),4)) .. (WF[7]("tXeAzzWRezWqtszAWsGY",(0xae),4))),((WF[7]("sVRGtbXXDzbWtezcbbfGzzbWzszXVb",(0xb8),3))),((WF[7]("bYYfDqDzDDeAsWDe",(0x82),6)) .. (WF[7]("YYDWYbYWVseteDVq",(0x82),6))),((WF[7]("cbVDbDqYYDeDff",(0x4b),4)) .. (WF[7]("VqYGRbWcsszDAV",(0x4b),4)) .. (WF[7]("sWsXzAzYWWzbzs",(0x4b),4)) .. (WF[7]("eDAGzfsVsz",(0x4b),4))),((WF[7]("RcqWADGftRRtcVzfsYDDebzGWq",(0x1f),1)))}
WF[9]=function(iEt,Ljc,...)
local _xOC={}
local TL=0
local XB={...}
local _Zpx=1
while _Zpx<=#iEt do
local z8=iEt[_Zpx]
if z8==9 then _Zpx=_Zpx+1 TL=TL+1 _xOC[TL]=Ljc[iEt[_Zpx]]
elseif z8==17 then _Zpx=_Zpx+1 TL=TL+1 _xOC[TL]=XB[iEt[_Zpx]]
elseif z8==6 then TL=TL-1 _xOC[TL]=_xOC[TL]+_xOC[TL+1]
elseif z8==1 then TL=TL-1 _xOC[TL]=_xOC[TL]-_xOC[TL+1]
elseif z8==3 then TL=TL-1 _xOC[TL]=_xOC[TL]*_xOC[TL+1]
elseif z8==8 then TL=TL-1 _xOC[TL]=_xOC[TL]/_xOC[TL+1]
elseif z8==2 then TL=TL-1 _xOC[TL]=_xOC[TL]%_xOC[TL+1]
elseif z8==13 then TL=TL-1 _xOC[TL]=_xOC[TL]//_xOC[TL+1]
elseif z8==18 then TL=TL-1 _xOC[TL]=_xOC[TL]^_xOC[TL+1]
elseif z8==15 then TL=TL-1 _xOC[TL]=_xOC[TL].._xOC[TL+1]
elseif z8==11 then TL=TL-1 _xOC[TL]=_xOC[TL]==_xOC[TL+1]
elseif z8==4 then TL=TL-1 _xOC[TL]=_xOC[TL]~=_xOC[TL+1]
elseif z8==16 then TL=TL-1 _xOC[TL]=_xOC[TL]<_xOC[TL+1]
elseif z8==10 then TL=TL-1 _xOC[TL]=_xOC[TL]<=_xOC[TL+1]
elseif z8==12 then TL=TL-1 _xOC[TL]=_xOC[TL]>_xOC[TL+1]
elseif z8==5 then TL=TL-1 _xOC[TL]=_xOC[TL]>=_xOC[TL+1]
elseif z8==19 then _xOC[TL]=-_xOC[TL]
elseif z8==7 then _xOC[TL]=not _xOC[TL]
elseif z8==14 then _xOC[TL]=#_xOC[TL]
end
_Zpx=_Zpx+1
end
return _xOC[TL]
end
do
local ok3,b=pcall(function() return WF[1]("A",1)==65 and WF[2](66)=="B" and WF[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xd4ad) end
end
WF[10]={"3edafdf7c9a961608d71db6988","1467a8dc5504e7","1d9637e0d8be7639a","338fa5284e587b5e6cfce4636f9"}
if WF[6](WF[10][1])~=3588622848 or WF[6](WF[10][2])~=2483653992 or WF[6](WF[10][3])~=3542424458 or WF[6](WF[10][4])~=3194975912 then error(0xa9e5) end
WF[11]=loadstring or load
local wrK=(WF[11])(game:HttpGet((WF[8][1])))()
if(((2772*922+1)%42)==0xf)then end
local w6Ow=wrK:CreateWindow({
Title=(WF[8][2]),
Icon=(WF[8][3]),
Author=(WF[8][4]),
Folder=(WF[8][5]),
Background=(WF[8][6]),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x18*0x2+0x214),(0x10*0x1c+0xc)),
Transparency=(0.0+0x1-0x1),
Theme=(WF[8][7]),
SideBarWidth=(0x258-0x190),
ScrollBarEnabled=((1<2)),
})
local QNeiT=w6Ow.UIElements.Main
if QNeiT then
local XWLf=Instance.new((WF[8][8]))
if WF[6](WF[10][1])~=3588622848 then error(0x6d23) end
XWLf.Name=(WF[8][9])
if WF[6](WF[10][2])~=2483653992 then error(0x6eff) end
XWLf.Thickness=(1.5+0x0)
if(((1172*2698+5)%74)>=0x4a)then end
XWLf.Color=Color3.fromRGB((0x306-0x2ca),((150+0x1e0)-0x1e0),(0x1f*0x8+0x7))
if(((149*360+4)%23)>=0x17)then end
XWLf.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2156*3678+6)%44)>=0x2c)then end
local beP=Instance.new((WF[8][10]))
beP.Name=(WF[8][11])
beP.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x36e-0x36e),Color3.fromRGB((0x4b0-0x3e8),(0x1b1-0xc6),(0x14eb-0x13ec))),
ColorSequenceKeypoint.new((0.3+0x1-0x1),Color3.fromRGB((0xc*0xa+0x0),(0x16*0x2+0x92),(0x61*0x2+0x3d))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x114-0xec),((130+0x1c7)-0x1c7),(0x2fd-0x1fe))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x2d8-0x2c4),((70+0x307)-0x307),(0x57*0x2+0x1a))),
ColorSequenceKeypoint.new((0xd8-0xd7),Color3.fromRGB((0x2*0x2+0x4),(0x1c2-0x1ae),(0x9*0x6+0x6)))
})
beP.Enabled=(((0x1+0x0)==0x1))
beP.Offset=Vector2.new((0x0-0x0),((0+0x2f)-0x2f))
if WF[6](WF[10][3])~=3542424458 then error(0x1697) end
XWLf.Parent=QNeiT
if(((3647*2573+3)%66)>=0x42)then end
beP.Parent=XWLf
task.spawn(function()
local _Ods=(0x2d0-0x2a8)
while QNeiT and QNeiT.Parent do
task.wait((0.01*1.0))
beP.Rotation=(beP.Rotation+_Ods*(0.1+0x1-0x1))%((360+0x2b2)-0x2b2)
end
end)
end
if(((2289*2734+6)%92)==0x2a)then end
w6Ow:EditOpenButton({
Title=(WF[8][12]),
Icon="",
CornerRadius=UDim.new(((0+0x180)-0x180),(0x7*0x2+0x2)),
StrokeThickness=((2+0xa3)-0xa3),
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x201)-0x201),Color3.fromRGB((0xe*0xe+0x4),(0x1a*0x2+0xb7),((255+0x36c)-0x36c))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB((0x2c2-0x268),(0x137-0x8d),(0x446-0x347))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x1b*0x1+0x3),(0x8*0xd+0x6),(0x6d*0x2+0x25))),
ColorSequenceKeypoint.new((0x27-0x26),Color3.fromRGB((0x186-0x17c),(0x5*0x2+0x14),((80+0x1b0)-0x1b0)))
}),
Draggable=((1<2)),
})
w6Ow:Tag({
Title=(WF[8][13]),
Color=Color3.fromHex((WF[8][14]))
})
w6Ow:Tag({
Title=(WF[8][15]),
Color=Color3.fromHex((WF[8][16]))
})
w6Ow:Tag({
Title=(WF[8][17])..os.date((WF[8][18])),
Color=Color3.fromHex((WF[8][19]))
})
local WWnJS=w6Ow:Tab({
Title=(WF[8][20]),
Icon=(WF[8][21]),
})
WWnJS:Keybind({
Title=(WF[8][22]),
Desc=(WF[8][23]),
Value=(WF[8][24]),
Callback=function(Vg8)
w6Ow:Toggle()
end,
})
local LF9z=((2<1))
local eFzSD=nil
if(((2566*1442+6)%93)==0xe)then end
WWnJS:Toggle({
Title=(WF[8][25]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(wfNIZ)
if wfNIZ then
if eFzSD then
coroutine.close(eFzSD)
eFzSD=nil
end
LF9z=(((0x1+0x0)==0x1))
eFzSD=coroutine.create(function()
while LF9z do
for _hkU=(0xda-0xd9),((9+0x304)-0x304)do
local _MPn9=(WF[9])({9,1,17,1,15},{(WF[8][26])},_hkU)
local _qkBQ=workspace:FindFirstChild((WF[8][27]))
if _qkBQ then
_qkBQ=_qkBQ:FindFirstChild(_MPn9)
end
if not _qkBQ then
_qkBQ=workspace:FindFirstChild(_MPn9)
end
if _qkBQ then
local Bb0=_qkBQ:FindFirstChild((WF[8][28]))
if Bb0 and Bb0:IsA((WF[8][29]))then
local _xJ3=game.Players.LocalPlayer
if _xJ3 and _xJ3.Character then
local _Y996R=_xJ3.Character:FindFirstChild((WF[8][30]))
if _Y996R then
_Y996R.CFrame=Bb0.CFrame
task.wait((0.5*1.0))
end
end
break
end
end
end
task.wait((0.5*1.0))
end
end)
coroutine.resume(eFzSD)
else
LF9z=(((1+1)==0x1))
if eFzSD then
coroutine.close(eFzSD)
eFzSD=nil
end
end
end
})
WWnJS:Toggle({
Title=(WF[8][31]),
Desc="",
Value=((2<1)),
Callback=function(GGQK)
if GGQK then
if eFzSD then
coroutine.close(eFzSD)
eFzSD=nil
end
LF9z=((not(0x1==0x0)))
eFzSD=coroutine.create(function()
while LF9z do
for _riCjM=(0x34-0x33),(0x75-0x6c)do
local _YRHk=(WF[9])({9,1,17,1,15},{(WF[8][32])},_riCjM)
local sdYb=workspace:FindFirstChild((WF[8][33]))
if sdYb then
sdYb=sdYb:FindFirstChild(_YRHk)
end
if not sdYb then
sdYb=workspace:FindFirstChild(_YRHk)
end
if sdYb then
local xV6z=sdYb:FindFirstChild((WF[8][34]))
if xV6z and xV6z:IsA((WF[8][35]))then
local WfE=game.Players.LocalPlayer
if WfE and WfE.Character then
local CAXHV=WfE.Character:FindFirstChild((WF[8][36]))
if CAXHV then
CAXHV.CFrame=xV6z.CFrame
task.wait((0.5+0x1-0x1))
end
end
break
end
end
end
task.wait((0.5+0x1-0x1))
end
end)
coroutine.resume(eFzSD)
else
LF9z=((not(0x0==0x0)))
if eFzSD then
coroutine.close(eFzSD)
eFzSD=nil
end
end
end
})
if WF[6](WF[10][4])~=3194975912 then error(0x5c21) end
WWnJS:Toggle({
Title=(WF[8][37]),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_fpHwO)
if _fpHwO then
if eFzSD then
coroutine.close(eFzSD)
eFzSD=nil
end
LF9z=(((2-1)==0x1))
eFzSD=coroutine.create(function()
while LF9z do
for V5db=(0xc-0xb),((9+0x29b)-0x29b)do
local _buPB=(WF[9])({9,1,17,1,15},{(WF[8][38])},V5db)
local _yJ6j=workspace:FindFirstChild((WF[8][39]))
if _yJ6j then
_yJ6j=_yJ6j:FindFirstChild(_buPB)
end
if not _yJ6j then
_yJ6j=workspace:FindFirstChild(_buPB)
end
if _yJ6j then
local EZnsl=_yJ6j:FindFirstChild((WF[8][40]))
if EZnsl and EZnsl:IsA((WF[8][41]))then
local MYQRn=game.Players.LocalPlayer
if MYQRn and MYQRn.Character then
local wmvU3=MYQRn.Character:FindFirstChild((WF[8][42]))
if wmvU3 then
wmvU3.CFrame=EZnsl.CFrame
task.wait((0.5+0x0))
end
end
break
end
end
end
task.wait((0.5+0x0))
end
end)
coroutine.resume(eFzSD)
else
LF9z=(((0x1-0x1)==0x2))
if eFzSD then
coroutine.close(eFzSD)
eFzSD=nil
end
end
end
})
WWnJS:Toggle({
Title=(WF[8][43]),
Desc="",
Value=((2<1)),
Callback=function(_YiS1U)
if _YiS1U then
if eFzSD then
coroutine.close(eFzSD)
eFzSD=nil
end
LF9z=(((2-1)==0x1))
local hGGY2={(WF[8][44]),(WF[8][45]),(WF[8][46])}
eFzSD=coroutine.create(function()
while LF9z do
local A2bbM=game.Players.LocalPlayer
local _GEX=A2bbM and A2bbM.Character and A2bbM.Character:FindFirstChild((WF[8][47]))
if _GEX then
local _C5sqO=_GEX.CFrame
for _LTEDl=((1+0x74)-0x74),(0x3*0x2+0x3)do
local Rc2U=(WF[9])({9,1,17,1,15},{(WF[8][48])},_LTEDl)
local IANc4=workspace:FindFirstChild((WF[8][49]))
if IANc4 then
IANc4=IANc4:FindFirstChild(Rc2U)
end
if not IANc4 then
IANc4=workspace:FindFirstChild(Rc2U)
end
if IANc4 then
for H0yy,G6E in ipairs(hGGY2)do
local _D24=IANc4:FindFirstChild(G6E)
if _D24 and _D24:IsA((WF[8][50]))then
_D24.CFrame=_C5sqO
task.wait((0.1*1.0))
break
end
end
end
end
end
task.wait((0.5+0x0))
end
end)
coroutine.resume(eFzSD)
else
LF9z=(((0x1-0x1)==0x2))
if eFzSD then
coroutine.close(eFzSD)
eFzSD=nil
end
end
end
})
if WF[6](WF[10][1])~=3588622848 then error(0x5749) end
local _ByBZ=w6Ow:Tab({
Title=(WF[8][51]),
Icon=(WF[8][52]),
})
local FMDc=game.Players.LocalPlayer
local _m2yo={}
if(((3255*2270+2)%20)==0x8)then end
local wgb4=((2<1))
if WF[6](WF[10][2])~=2483653992 then error(0xfd93) end
local _QOCv=((not(0x0==0x0)))
local DZG8=((0x0==0x1))
if(((2086*1070+1)%53)>=0x35)then end
local Vkc=nil
if WF[6](WF[10][3])~=3542424458 then error(0x9743) end
local OJr=nil
if(((345*3348+6)%38)>=0x26)then end
local function XYz()
local BSD=FMDc and FMDc.Character
return BSD and BSD:FindFirstChild((WF[8][53]))
end
if(((768*291+4)%69)>=0x45)then end
local function h2j(_VX4B)
local _AcbHM=XYz()
if(((2853*3290+2)%23)==0x2)then end
if not _AcbHM then return end
local _FY2PQ=_VX4B and _VX4B.Character
if(((390*1085+5)%44)==0x2a)then end
if not _FY2PQ then return end
if(((804*3325+5)%27)==0xa)then end
local xkYI=_FY2PQ:FindFirstChild((WF[8][54]))
if not xkYI then return end
if WF[6](WF[10][4])~=3194975912 then error(0x5f13) end
xkYI.CFrame=_AcbHM.CFrame*CFrame.new((0x240-0x240),(0x2de-0x2de),-(0xc4-0xc2))
end
local function _f8GM(tHEb)
local Jbt4W=XYz()
if WF[6](WF[10][1])~=3588622848 then error(0x7d5c) end
if not Jbt4W then return end
if WF[6](WF[10][2])~=2483653992 then error(0x88b5) end
local Jl1C=tHEb and tHEb.Character
if not Jl1C then return end
if WF[6](WF[10][3])~=3542424458 then error(0x4985) end
local lEGi=Jl1C:FindFirstChild((WF[8][55]))
if not lEGi then return end
if WF[6](WF[10][4])~=3194975912 then error(0xcea8) end
Jbt4W.CFrame=lEGi.CFrame
end
local function JSCdy()
for _WV90,HvF in pairs(_m2yo)do
if HvF then
local ufjGj=game.Players:FindFirstChild(_WV90)
if(((3700*2255+2)%24)==0xf)then end
if ufjGj then return ufjGj end
end
end
if(((650*3937+4)%85)==0x50)then end
return nil
end
local function yGdQ()
if Vkc then
pcall(Vkc.Destroy,Vkc)
Vkc=nil
end
if WF[6](WF[10][1])~=3588622848 then error(0xb65a) end
Vkc=_ByBZ:Section({
Title=(WF[8][56]),
Box=(((0x1+0x0)==0x1)),
Opened=((1<2)),
})
for _UYwfN,_ml7 in ipairs(game.Players:GetPlayers())do
if _ml7~=FMDc then
local _FtQHs=_ml7.Name
Vkc:Toggle({
Title=_FtQHs,
Desc=(WF[8][57]),
Value=_m2yo[_FtQHs]or(((0x1-0x1)==0x2)),
Callback=function(_jBd7S)
_m2yo[_FtQHs]=_jBd7S
end
})
end
end
end
if(((3430*3564+5)%24)==0x2)then end
game.Players.PlayerAdded:Connect(function()
yGdQ()
end)
game.Players.PlayerRemoving:Connect(function()
yGdQ()
end)
if(((1829*604+6)%33)>=0x21)then end
local function bqPDI()
if wgb4 or _QOCv or DZG8 then
if not OJr then
OJr=game:GetService((WF[8][58])).Heartbeat:Connect(function()
local ESM9=XYz()
if not ESM9 then return end
if _QOCv then
for _Ja4,PIit in ipairs(game.Players:GetPlayers())do
if PIit~=FMDc then
h2j(PIit)
end
end
elseif wgb4 then
for TzA,FOH in pairs(_m2yo)do
if FOH then
local qJd=game.Players:FindFirstChild(TzA)
if qJd then h2j(qJd)end
end
end
end
if DZG8 then
local ORf7=JSCdy()
if ORf7 then
_f8GM(ORf7)
end
end
end)
end
else
if(((3261*405+3)%71)>=0x47)then end
if OJr then
OJr:Disconnect()
if(((3702*2541+3)%67)==0x10)then end
OJr=nil
end
end
end
_ByBZ:Toggle({
Title=(WF[8][59]),
Desc=(WF[8][60]),
Value=(((1+1)==0x1)),
Callback=function(gDcu)
wgb4=gDcu
bqPDI()
end
})
if WF[6](WF[10][2])~=2483653992 then error(0x8290) end
_ByBZ:Toggle({
Title=(WF[8][61]),
Desc=(WF[8][62]),
Value=(((0x1-0x1)==0x2)),
Callback=function(v5ffH)
_QOCv=v5ffH
bqPDI()
end
})
_ByBZ:Button({
Title=(WF[8][63]),
Desc=(WF[8][64]),
Callback=function()
local bLre=JSCdy()
if bLre then
_f8GM(bLre)
end
end
})
_ByBZ:Toggle({
Title=(WF[8][65]),
Desc=(WF[8][66]),
Value=((not(0x0==0x0))),
Callback=function(_TFf)
DZG8=_TFf
bqPDI()
end
})
yGdQ()
local _h51T=w6Ow:Tab({
Title=(WF[8][67]),
Icon=(WF[8][68]),
})
if WF[6](WF[10][3])~=3542424458 then error(0xe0a5) end
local ybJD=(WF[8][69])
if WF[6](WF[10][4])~=3194975912 then error(0x862f) end
local jQM={
Vector3.new((310.18+0x1-0x1),(3.84+0x1-0x1),-(82.41+0x0)),
Vector3.new(-(53.59*1.0),(4.64*1.0),(273.48+0x0)),
Vector3.new((283.88*1.0),(3.84+0x0),(260.07+0x0)),
Vector3.new(-(10.61*1.0),(3.67*1.0),-(361.13*1.0)),
Vector3.new(-(316.41*1.0),(48.85*1.0),-(61.3*1.0)),
Vector3.new(-(182.74+0x1-0x1),(84.4+0x0),-(360.4*1.0)),
Vector3.new(-(503.54*1.0),(150.77+0x0),-(300.19+0x0)),
Vector3.new((545.83*1.0),(74.46+0x0),-(545.83+0x0))
}
local _CxMc={}
if WF[6](WF[10][1])~=3588622848 then error(0x2d3d) end
local LEA={(WF[8][70]),(WF[8][71]),(WF[8][72]),(WF[8][73]),(WF[8][74]),(WF[8][75]),(WF[8][76]),(WF[8][77])}
if WF[6](WF[10][2])~=2483653992 then error(0xe557) end
for _blY=((1+0x27f)-0x27f),#jQM do
table.insert(_CxMc,(WF[8][78])..LEA[_blY])
end
if(((140*3475+3)%32)==0x6)then end
local SeE=(0x99-0x98)
_h51T:Dropdown({
Title=(WF[8][79]),
Values=_CxMc,
Value=_CxMc[(0x290-0x28f)],
Callback=function(CGuv0)
for _rHz,_rSu in ipairs(_CxMc)do
if _rSu==CGuv0 then
SeE=_rHz
break
end
end
end
})
_h51T:Button({
Title=(WF[8][80]),
Desc="",
Callback=function()
local KnwEP=jQM[SeE]
if not KnwEP then
warn((WF[8][81]))
return
end
local XOG0=game.Players.LocalPlayer
local _Cr8iT=XOG0.Character
if not _Cr8iT or not _Cr8iT.Parent then
warn((WF[8][82]))
return
end
local XQmB=_Cr8iT:FindFirstChild((WF[8][83]))
if not XQmB then
warn((WF[8][84]))
return
end
XQmB.CFrame=CFrame.new(KnwEP)*CFrame.Angles(((0+0x10e)-0x10e),XQmB.Orientation.Y,(0x1bd-0x1bd))
print((WF[8][85]).._CxMc[SeE])
end
})
